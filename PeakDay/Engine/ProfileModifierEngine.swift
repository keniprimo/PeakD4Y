import Foundation

// MARK: - Profile Modifier Engine
/// Comprehensive engine that applies all user profile factors to substance calculations.
/// Every profile field should meaningfully influence the output.

final class ProfileModifierEngine {
    static let shared = ProfileModifierEngine()

    private init() {}

    // MARK: - Main Entry Point

    /// Calculate all profile-based modifiers for given substances
    func calculateModifiers(
        profile: UserProfile,
        substances: [Substance],
        entries: [SessionEntry]
    ) -> ComprehensiveProfileModifiers {

        var modifiers = ComprehensiveProfileModifiers()

        // Apply each profile section
        applyBodyModifiers(profile: profile, substances: substances, entries: entries, modifiers: &modifiers)
        applyAgeModifiers(profile: profile, substances: substances, modifiers: &modifiers)
        applyMetabolismModifiers(profile: profile, substances: substances, modifiers: &modifiers)
        applyToleranceModifiers(profile: profile, substances: substances, modifiers: &modifiers)
        applyPsychiatricMedicationWarnings(profile: profile, substances: substances, modifiers: &modifiers)
        applyMentalHealthWarnings(profile: profile, substances: substances, modifiers: &modifiers)
        applySleepModifiers(profile: profile, substances: substances, modifiers: &modifiers)
        applyStressModifiers(profile: profile, substances: substances, modifiers: &modifiers)
        applyHydrationExerciseModifiers(profile: profile, substances: substances, modifiers: &modifiers)
        applyCurrentMedicationWarnings(profile: profile, substances: substances, modifiers: &modifiers)

        return modifiers
    }

    // MARK: - Body Modifiers (Weight, Sex, Body Composition)

    private func applyBodyModifiers(
        profile: UserProfile,
        substances: [Substance],
        entries: [SessionEntry],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        guard let weight = profile.weightKg else { return }

        let sex = profile.biologicalSex
        let bodyComp = profile.bodyComposition

        for substance in substances {
            // ALCOHOL - Widmark formula approximation
            if substance.category == .alcohol {
                applyAlcoholModifiers(
                    weight: weight,
                    sex: sex,
                    bodyComp: bodyComp,
                    modifiers: &modifiers
                )
            }

            // Weight-based intensity scaling for other substances
            let weightModifier = calculateWeightIntensityModifier(
                weight: weight,
                sex: sex,
                bodyComp: bodyComp,
                category: substance.category
            )

            if weightModifier != 1.0 {
                modifiers.intensityMultiplier *= weightModifier

                if weight < 55 {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .body,
                        title: "Lower Body Weight",
                        message: "At \(Int(weight))kg, you may experience \(Int((1 - weightModifier) * -100))% more intense effects than average. Consider starting with lower doses.",
                        substanceSpecific: substance.name
                    ))
                } else if weight > 100 {
                    modifiers.notes.append("Higher body weight may slightly reduce intensity of \(substance.name) effects.")
                }
            }

            // Sex-specific notes
            if sex == .female {
                if substance.category == .alcohol {
                    // Already handled in alcohol modifiers
                } else if substance.category == .stimulant || substance.category == .empathogen {
                    modifiers.notes.append("Research suggests females may have different subjective responses to \(substance.category.rawValue.lowercased())s, though metabolism rates are similar.")
                }
            }

            // Body composition effects
            if let comp = bodyComp {
                switch comp {
                case .high:
                    if substance.category == .cannabinoid {
                        modifiers.durationMultiplier *= 1.2
                        modifiers.notes.append("THC is fat-soluble. Higher body fat may extend detection time and duration of effects.")
                    }
                case .athletic:
                    modifiers.durationMultiplier *= 0.95
                    modifiers.notes.append("Higher muscle mass and metabolic rate may slightly reduce duration.")
                case .low:
                    modifiers.intensityMultiplier *= 1.1
                    modifiers.notes.append("Lower body fat may result in faster onset and more intense initial effects.")
                default:
                    break
                }
            }
        }
    }

    private func applyAlcoholModifiers(
        weight: Double,
        sex: BiologicalSex?,
        bodyComp: BodyComposition?,
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        // Widmark formula body water ratio approximation
        // Males: ~0.68 body water ratio
        // Females: ~0.55 body water ratio (higher BAC per unit)

        let bodyWaterRatio: Double
        switch sex {
        case .female:
            bodyWaterRatio = 0.55
            modifiers.warnings.append(ProfileWarningItem(
                severity: .moderate,
                category: .body,
                title: "Sex-Based Alcohol Metabolism",
                message: "Females typically have lower body water ratios, resulting in ~20-25% higher BAC per drink compared to males of the same weight.",
                substanceSpecific: "Alcohol"
            ))
        case .male:
            bodyWaterRatio = 0.68
        default:
            bodyWaterRatio = 0.615 // Average
        }

        // Weight affects BAC significantly
        // Reference: 70kg person
        let weightRatio = 70.0 / weight
        let effectiveIntensityMultiplier = weightRatio * (0.615 / bodyWaterRatio)

        modifiers.alcoholBACAdjustment = effectiveIntensityMultiplier

        if effectiveIntensityMultiplier > 1.2 {
            modifiers.warnings.append(ProfileWarningItem(
                severity: .moderate,
                category: .body,
                title: "Higher BAC Expected",
                message: "Based on your weight (\(Int(weight))kg) and biological factors, you'll likely reach ~\(Int(effectiveIntensityMultiplier * 100 - 100))% higher BAC per drink than a 70kg male.",
                substanceSpecific: "Alcohol"
            ))
        } else if effectiveIntensityMultiplier < 0.85 {
            modifiers.notes.append("Your higher body weight means lower BAC per drink, but liver processing rate remains constant.")
        }
    }

    private func calculateWeightIntensityModifier(
        weight: Double,
        sex: BiologicalSex?,
        bodyComp: BodyComposition?,
        category: SubstanceCategory
    ) -> Double {
        // Reference weight: 70kg
        // Lighter = more intense, heavier = less intense
        // Effect varies by substance type

        let referenceWeight = 70.0
        let weightRatio = referenceWeight / weight

        // Different substance categories have different weight-dose relationships
        switch category {
        case .psychedelic, .empathogen, .stimulant:
            // Moderate weight scaling (~50% effect)
            return 1.0 + (weightRatio - 1.0) * 0.5
        case .opioid, .benzodiazepine, .depressant:
            // Strong weight scaling - safety critical
            return 1.0 + (weightRatio - 1.0) * 0.7
        case .cannabinoid:
            // Weak weight scaling (more dependent on tolerance)
            return 1.0 + (weightRatio - 1.0) * 0.3
        default:
            return 1.0 + (weightRatio - 1.0) * 0.4
        }
    }

    // MARK: - Age Modifiers

    private func applyAgeModifiers(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        guard let age = profile.age else { return }

        // Young users (18-25): Increased sensitivity, neurotoxicity concerns
        if age >= 18 && age <= 25 {
            for substance in substances {
                if substance.category == .psychedelic {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .age,
                        title: "Young Brain & Psychedelics",
                        message: "The brain continues developing until ~25. Psychedelic use during this period may have different effects than in older adults. Set and setting are especially important.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.intensityMultiplier *= 1.1 // Increased sensitivity
                }

                if substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .age,
                        title: "MDMA Neurotoxicity Risk",
                        message: "Research suggests the developing brain (under 25) may be more susceptible to MDMA's neurotoxic effects. Extended breaks between uses are especially important.",
                        substanceSpecific: substance.name
                    ))
                }

                if substance.category == .cannabinoid {
                    modifiers.notes.append("Regular cannabis use before age 25 may affect brain development. Consider limiting frequency.")
                }
            }
        }

        // Older users (40+): Slower metabolism, cardiovascular concerns
        if age >= 40 {
            // Duration extension
            let ageMultiplier = 1.0 + (Double(age - 40) * 0.005) // +0.5% per year over 40
            modifiers.durationMultiplier *= min(ageMultiplier, 1.3) // Cap at 30%

            if age >= 40 {
                modifiers.notes.append("Age \(age): Metabolism typically slows with age, potentially extending duration by \(Int((ageMultiplier - 1) * 100))%.")
            }

            for substance in substances {
                if substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: age >= 50 ? .high : .moderate,
                        category: .age,
                        title: "Cardiovascular Risk - Age \(age)",
                        message: "Cardiovascular risk from stimulants increases significantly with age. Blood pressure and heart rate effects may be more pronounced.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.cardiovascularRiskEscalation = true
                }

                if substance.category == .psychedelic && age >= 50 {
                    modifiers.notes.append("Older users often report needing lower doses of psychedelics for equivalent effects.")
                    modifiers.intensityMultiplier *= 1.15
                }
            }
        }

        // Very old (65+)
        if age >= 65 {
            modifiers.durationMultiplier *= 1.3
            modifiers.recoveryMultiplier *= 1.4

            modifiers.warnings.append(ProfileWarningItem(
                severity: .high,
                category: .age,
                title: "Age 65+ Considerations",
                message: "Liver and kidney function typically decline with age, significantly extending how long substances remain active. Start with much lower doses and expect longer recovery times.",
                substanceSpecific: nil
            ))

            for substance in substances {
                if substance.category == .depressant || substance.category == .opioid || substance.category == .benzodiazepine {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .age,
                        title: "High-Risk Combination",
                        message: "\(substance.category.rawValue)s pose significantly elevated risks for users over 65, including respiratory depression, falls, and cognitive impairment.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }
    }

    // MARK: - Metabolism & Liver Modifiers

    private func applyMetabolismModifiers(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        // Metabolism speed
        if let metabolism = profile.metabolismSpeed {
            switch metabolism {
            case .fast:
                modifiers.durationMultiplier *= 0.80 // 20% shorter
                modifiers.onsetMultiplier *= 0.85 // Faster onset
                modifiers.notes.append("Fast metabolism: Expect ~20% shorter duration. Be cautious with redosing - effects may feel weaker but clear faster.")
            case .slow:
                modifiers.durationMultiplier *= 1.25 // 25% longer
                modifiers.onsetMultiplier *= 1.2 // Slower onset
                modifiers.intensityMultiplier *= 1.1 // Slightly more intense come-up
                modifiers.warnings.append(ProfileWarningItem(
                    severity: .moderate,
                    category: .metabolism,
                    title: "Slow Metabolism",
                    message: "Effects may take 20% longer to onset and last 25% longer. Wait significantly longer before considering any redose.",
                    substanceSpecific: nil
                ))
            case .average, .unknown:
                break
            }
        }

        // Liver condition - critical for many substances
        if let liver = profile.liverCondition {
            switch liver {
            case .healthy:
                break
            case .fattyLiver:
                modifiers.durationMultiplier *= 1.2
                modifiers.notes.append("Fatty liver may slow metabolism of some substances by ~20%.")
            case .hepatitis:
                modifiers.durationMultiplier *= 1.4
                modifiers.recoveryMultiplier *= 1.3
                for substance in substances {
                    if substance.category == .alcohol {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .liver,
                            title: "Hepatitis + Alcohol",
                            message: "Alcohol consumption with hepatitis significantly accelerates liver damage. This combination is strongly discouraged.",
                            substanceSpecific: "Alcohol"
                        ))
                        modifiers.riskEscalations.append(RiskEscalation(
                            substance: "Alcohol",
                            originalRisk: .moderate,
                            escalatedRisk: .veryHigh,
                            reason: "Hepatitis"
                        ))
                    }
                    if substance.category == .opioid || substance.category == .benzodiazepine {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .liver,
                            title: "Liver Condition Warning",
                            message: "\(substance.name) is metabolized by the liver. Your condition may result in significantly prolonged effects and higher peak concentrations.",
                            substanceSpecific: substance.name
                        ))
                    }
                }
            case .cirrhosis:
                modifiers.durationMultiplier *= 1.8
                modifiers.intensityMultiplier *= 1.3
                modifiers.recoveryMultiplier *= 1.6

                modifiers.warnings.append(ProfileWarningItem(
                    severity: .critical,
                    category: .liver,
                    title: "Cirrhosis - Severely Impaired Metabolism",
                    message: "Cirrhosis dramatically affects how your body processes substances. Many substances are significantly more dangerous. Consult a healthcare provider.",
                    substanceSpecific: nil
                ))

                for substance in substances {
                    if substance.category == .alcohol {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .lethal,
                            category: .liver,
                            title: "LIFE-THREATENING: Alcohol + Cirrhosis",
                            message: "Alcohol consumption with cirrhosis is extremely dangerous and can cause acute decompensation, coma, or death.",
                            substanceSpecific: "Alcohol"
                        ))
                    }
                    // Escalate risk for hepatotoxic substances
                    modifiers.riskEscalations.append(RiskEscalation(
                        substance: substance.name,
                        originalRisk: .moderate,
                        escalatedRisk: .veryHigh,
                        reason: "Cirrhosis"
                    ))
                }
            case .other:
                modifiers.durationMultiplier *= 1.3
                modifiers.warnings.append(ProfileWarningItem(
                    severity: .moderate,
                    category: .liver,
                    title: "Liver Condition",
                    message: "Your liver condition may affect substance metabolism. Effects may last longer and be more intense.",
                    substanceSpecific: nil
                ))
            }
        }
    }

    // MARK: - Tolerance Modifiers

    private func applyToleranceModifiers(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        guard let tolerances = profile.substanceTolerances else {
            // No tolerance history = potentially first-time user warnings
            for substance in substances {
                if substance.category == .psychedelic {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .tolerance,
                        title: "First-Time Psychedelic Sensitivity",
                        message: "Without prior psychedelic experience, you may be significantly more sensitive. Start with a low dose (50-75% of 'standard') and ensure a safe setting with a trusted sitter.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.intensityMultiplier *= 1.2 // First-timers often more sensitive
                }
                if substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .tolerance,
                        title: "First MDMA Experience",
                        message: "First-time MDMA experiences are often particularly intense. Start with 75-100mg maximum. Effects may be stronger than expected.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.intensityMultiplier *= 1.15
                }
            }
            return
        }

        for substance in substances {
            let toleranceCategory = mapSubstanceCategoryToTolerance(substance.category)
            guard let category = toleranceCategory,
                  let tolerance = tolerances.first(where: { $0.category == category }) else {
                continue
            }

            let level = tolerance.toleranceLevel

            switch level {
            case .none, .minimal:
                // Similar to no tolerance
                if substance.category == .psychedelic || substance.category == .empathogen {
                    modifiers.notes.append("Low/no tolerance to \(substance.category.rawValue.lowercased())s - expect full effect intensity.")
                }

            case .low:
                modifiers.intensityMultiplier *= 0.9
                modifiers.notes.append("Low tolerance to \(category.rawValue): Effects may be ~10% reduced.")

            case .moderate:
                modifiers.intensityMultiplier *= 0.75
                modifiers.durationMultiplier *= 0.95
                modifiers.notes.append("Moderate \(category.rawValue) tolerance: Effects likely 25% reduced. Avoid dose escalation - increases risk significantly.")

            case .high:
                modifiers.intensityMultiplier *= 0.55
                modifiers.durationMultiplier *= 0.9

                // High tolerance warnings
                modifiers.warnings.append(ProfileWarningItem(
                    severity: .moderate,
                    category: .tolerance,
                    title: "High Tolerance Warning",
                    message: "Your high \(category.rawValue) tolerance means effects will be ~45% reduced. DO NOT compensate by increasing dose - this dramatically increases overdose risk, organ damage, and dependency.",
                    substanceSpecific: substance.name
                ))

                // Category-specific high tolerance warnings
                switch category {
                case .alcohol:
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .tolerance,
                        title: "Daily Alcohol Use - Long-term Damage",
                        message: "High alcohol tolerance indicates regular heavy use. Liver damage, dependency, and withdrawal risk are significantly elevated. Consider harm reduction or treatment resources.",
                        substanceSpecific: "Alcohol"
                    ))

                case .stimulants:
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .tolerance,
                        title: "Stimulant Tolerance - Cardiovascular Risk",
                        message: "Regular stimulant use increases cardiovascular strain even when subjective effects feel reduced. Heart and blood vessel damage accumulates regardless of tolerance.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.cardiovascularRiskEscalation = true

                case .opioids:
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .tolerance,
                        title: "Opioid Tolerance - Overdose Risk",
                        message: "High opioid tolerance is dangerous. If you take a break and return, your tolerance drops faster than you expect. Most overdoses occur in experienced users after a break.",
                        substanceSpecific: substance.name
                    ))

                case .benzodiazepines:
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .tolerance,
                        title: "Benzodiazepine Dependence Risk",
                        message: "High benzodiazepine tolerance indicates potential physical dependence. Stopping abruptly can cause life-threatening seizures. Seek medical guidance for tapering.",
                        substanceSpecific: substance.name
                    ))

                default:
                    break
                }
            }
        }
    }

    private func mapSubstanceCategoryToTolerance(_ category: SubstanceCategory) -> ToleranceCategory? {
        switch category {
        case .alcohol: return .alcohol
        case .cannabinoid: return .cannabis
        case .stimulant: return .stimulants
        case .opioid: return .opioids
        case .benzodiazepine: return .benzodiazepines
        case .psychedelic: return .psychedelics
        case .dissociative: return .dissociatives
        case .empathogen: return .mdmaEmpathogens
        case .nootropic: return .caffeine
        default: return nil
        }
    }

    // MARK: - Psychiatric Medication Warnings (SAFETY CRITICAL)

    private func applyPsychiatricMedicationWarnings(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        // SSRI Interactions
        if profile.hasSSRI {
            for substance in substances {
                if substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .lethal,
                        category: .medication,
                        title: "SEROTONIN SYNDROME RISK: SSRI + \(substance.name.uppercased())",
                        message: "Combining SSRIs with MDMA/empathogens can cause serotonin syndrome - a potentially FATAL condition. Symptoms include hyperthermia, seizures, and cardiovascular collapse. DO NOT COMBINE.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.riskEscalations.append(RiskEscalation(
                        substance: substance.name,
                        originalRisk: .moderate,
                        escalatedRisk: .extreme,
                        reason: "SSRI interaction - serotonin syndrome"
                    ))
                }

                if substance.category == .psychedelic {
                    // Check if it's serotonergic
                    if substance.neurotransmitters.contains(.serotonin) ||
                       substance.name.lowercased().contains("lsd") ||
                       substance.name.lowercased().contains("psilocybin") ||
                       substance.name.lowercased().contains("2c-") ||
                       substance.name.lowercased().contains("dmt") {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .medication,
                            title: "SSRI + \(substance.name) Interaction",
                            message: "SSRIs significantly reduce psychedelic effects AND increase serotonin syndrome risk. The combination is unpredictable and potentially dangerous. Most users report greatly diminished effects.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.intensityMultiplier *= 0.4 // SSRIs dramatically reduce psychedelic effects
                    }
                }

                // Tramadol + SSRI
                if substance.name.lowercased().contains("tramadol") {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .medication,
                        title: "SSRI + Tramadol - Serotonin Syndrome",
                        message: "Tramadol has serotonergic activity. Combined with SSRIs, this significantly increases serotonin syndrome risk.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }

        // SNRI Interactions (similar to SSRI but often more severe)
        if profile.hasSNRI {
            for substance in substances {
                if substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .lethal,
                        category: .medication,
                        title: "SEROTONIN SYNDROME: SNRI + \(substance.name.uppercased())",
                        message: "SNRIs + MDMA is a LIFE-THREATENING combination. SNRIs affect both serotonin and norepinephrine, making this interaction potentially more severe than with SSRIs. DO NOT COMBINE.",
                        substanceSpecific: substance.name
                    ))
                }

                if substance.category == .psychedelic && substance.neurotransmitters.contains(.serotonin) {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .medication,
                        title: "SNRI + Psychedelic Warning",
                        message: "SNRIs will significantly reduce psychedelic effects and increase serotonin-related risks.",
                        substanceSpecific: substance.name
                    ))
                }

                if substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .medication,
                        title: "SNRI + Stimulant Interaction",
                        message: "SNRIs affect norepinephrine. Combined with stimulants, this can cause dangerous blood pressure and heart rate increases.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.cardiovascularRiskEscalation = true
                }
            }
        }

        // MAOI Interactions (MOST DANGEROUS)
        if profile.hasMAOI {
            modifiers.warnings.append(ProfileWarningItem(
                severity: .lethal,
                category: .medication,
                title: "MAOI DETECTED - MULTIPLE LETHAL INTERACTIONS",
                message: "MAOIs have FATAL interactions with many substances including MDMA, amphetamines, cocaine, certain foods, and many medications. This is one of the most dangerous drug interactions.",
                substanceSpecific: nil
            ))

            for substance in substances {
                if substance.category == .empathogen || substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .lethal,
                        category: .medication,
                        title: "MAOI + \(substance.name) = POTENTIALLY FATAL",
                        message: "This combination causes hypertensive crisis and/or serotonin syndrome. Deaths have occurred. There is NO safe way to combine these.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.riskEscalations.append(RiskEscalation(
                        substance: substance.name,
                        originalRisk: .moderate,
                        escalatedRisk: .extreme,
                        reason: "MAOI - lethal interaction"
                    ))
                }

                if substance.category == .opioid {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .lethal,
                        category: .medication,
                        title: "MAOI + Opioid - Life-Threatening",
                        message: "MAOIs dramatically potentiate opioids, causing respiratory depression and cardiovascular collapse at otherwise safe doses.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }

        // Antipsychotic Interactions
        if profile.hasAntipsychotic {
            for substance in substances {
                if substance.category == .psychedelic {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .medication,
                        title: "Antipsychotic + Psychedelic",
                        message: "Antipsychotics block serotonin and dopamine receptors, typically eliminating or severely reducing psychedelic effects. The combination may cause unpredictable effects.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.intensityMultiplier *= 0.3 // Dramatically reduced
                }

                if substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .medication,
                        title: "Antipsychotic + Stimulant",
                        message: "Stimulants may counteract antipsychotic effects and worsen symptoms the medication is treating. Additionally, some antipsychotics affect heart rhythm.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }

        // Benzodiazepine Interactions
        if profile.hasBenzodiazepine {
            for substance in substances {
                if substance.category == .opioid {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .lethal,
                        category: .medication,
                        title: "BENZODIAZEPINE + OPIOID = RESPIRATORY DEPRESSION",
                        message: "This is one of the most common lethal drug combinations. Both depress breathing. Even at usual doses, the combination can stop your breathing during sleep.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.riskEscalations.append(RiskEscalation(
                        substance: substance.name,
                        originalRisk: .high,
                        escalatedRisk: .extreme,
                        reason: "Benzodiazepine + opioid respiratory depression"
                    ))
                }

                if substance.category == .alcohol {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .medication,
                        title: "Benzodiazepine + Alcohol - CNS Depression",
                        message: "Alcohol dramatically potentiates benzodiazepine effects. This combination causes severe impairment, respiratory depression, and blackouts at lower doses than either alone.",
                        substanceSpecific: "Alcohol"
                    ))
                }

                if substance.category == .depressant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .medication,
                        title: "Multiple CNS Depressants",
                        message: "Adding another depressant to benzodiazepines compounds respiratory and cardiovascular depression risks.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }

        // Lithium Interactions
        if profile.hasLithium {
            for substance in substances {
                if substance.category == .stimulant || substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .medication,
                        title: "Lithium + \(substance.category.rawValue)",
                        message: "Stimulants and MDMA cause dehydration and affect lithium levels. This can lead to lithium toxicity, which is dangerous. Monitor hydration extremely carefully and watch for toxicity signs (tremor, confusion, vomiting).",
                        substanceSpecific: substance.name
                    ))
                }

                if substance.category == .psychedelic {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .medication,
                        title: "Lithium + Psychedelics",
                        message: "Case reports suggest lithium may increase seizure risk with psychedelics, particularly LSD. This combination is not well-studied but carries significant risk.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }

        // TCA (Tricyclic Antidepressant) Interactions
        if let meds = profile.psychiatricMedications,
           meds.contains(where: { $0.category == .tca }) {
            for substance in substances {
                if substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .medication,
                        title: "TCA + Stimulant - Cardiac Risk",
                        message: "Tricyclic antidepressants affect heart rhythm. Combined with stimulants, this increases arrhythmia risk significantly.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.cardiovascularRiskEscalation = true
                }

                if substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .critical,
                        category: .medication,
                        title: "TCA + MDMA - Serotonin & Cardiac",
                        message: "TCAs affect serotonin and heart rhythm. Combined with MDMA, both serotonin syndrome and cardiac arrhythmia risks are elevated.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }
    }

    // MARK: - Mental Health Condition Warnings

    private func applyMentalHealthWarnings(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        guard let conditions = profile.mentalHealthConditions else { return }

        for condition in conditions {
            for substance in substances {
                switch condition {
                case .schizophrenia:
                    if substance.category == .psychedelic {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .mentalHealth,
                            title: "PSYCHOSIS HISTORY + PSYCHEDELICS - HIGH RISK",
                            message: "Psychedelics can trigger or significantly worsen psychotic episodes in those with schizophrenia/psychosis history. This risk persists even if you're currently stable. Many experts consider this an absolute contraindication.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.riskEscalations.append(RiskEscalation(
                            substance: substance.name,
                            originalRisk: .moderate,
                            escalatedRisk: .veryHigh,
                            reason: "Psychosis history"
                        ))
                    }

                    if substance.category == .cannabinoid {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .mentalHealth,
                            title: "Psychosis History + Cannabis",
                            message: "Cannabis use is strongly associated with triggering psychotic episodes in those with psychosis history, especially high-THC strains. This risk is well-documented.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .mentalHealth,
                            title: "Psychosis History + Stimulants",
                            message: "Stimulants can induce psychosis even in people without history. With schizophrenia/psychosis history, this risk is dramatically elevated.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .bipolar:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .mentalHealth,
                            title: "Bipolar + Stimulants - Mania Risk",
                            message: "Stimulants can trigger manic episodes in bipolar disorder. This includes 'just caffeine' at high doses. The resulting mania can last days to weeks after the drug clears.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .psychedelic || substance.category == .empathogen {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .mentalHealth,
                            title: "Bipolar + \(substance.category.rawValue)",
                            message: "Psychedelics and MDMA can trigger manic or depressive episodes in bipolar disorder. The mood destabilization may persist long after effects wear off.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .depressant || substance.category == .alcohol {
                        modifiers.notes.append("Depressants may worsen depressive phases of bipolar disorder and interfere with mood stabilizing medications.")
                    }

                case .anxiety:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .mentalHealth,
                            title: "Anxiety + Stimulants",
                            message: "Stimulants often significantly worsen anxiety. Physical symptoms (racing heart, sweating) may trigger panic attacks. Consider this before use.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.intensityMultiplier *= 1.2 // Anxiety can amplify negative effects
                    }

                    if substance.category == .psychedelic {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .mentalHealth,
                            title: "Anxiety + Psychedelics",
                            message: "Pre-existing anxiety increases 'bad trip' risk. Psychedelics amplify your mental state. Ensure low stress, safe setting, trusted company, and consider a lower dose.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .cannabinoid {
                        modifiers.notes.append("Cannabis affects anxiety unpredictably - it can either help or worsen it. High-THC strains more likely to increase anxiety.")
                    }

                case .ptsd:
                    if substance.category == .psychedelic || substance.category == .empathogen {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .mentalHealth,
                            title: "PTSD + \(substance.category.rawValue)",
                            message: "While some research suggests therapeutic potential, unsupervised use carries risk of re-traumatization, severe anxiety, or dissociative episodes. Therapeutic contexts include professional support, preparation, and integration.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .dissociative {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .mentalHealth,
                            title: "PTSD + Dissociatives",
                            message: "Dissociatives may worsen PTSD-related dissociation or trigger flashbacks. This combination requires extreme caution.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .eatingDisorder:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .mentalHealth,
                            title: "Eating Disorder + Stimulant Appetite Suppression",
                            message: "Stimulants suppress appetite - this directly feeds disordered eating patterns. Regular use can significantly worsen your eating disorder and physical health.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .empathogen {
                        modifiers.notes.append("MDMA suppresses appetite and can lead to dehydration, which may interact poorly with eating disorder physiology.")
                    }

                case .substanceUseDisorder:
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .mentalHealth,
                        title: "Substance Use Disorder History",
                        message: "Given your history, you have elevated risk for developing problematic use patterns with any substance. Consider whether use serves you, set strict limits, and have accountability.",
                        substanceSpecific: substance.name
                    ))

                case .bpd:
                    if substance.category == .psychedelic || substance.category == .empathogen {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .mentalHealth,
                            title: "BPD + Emotionally Intense Substances",
                            message: "Substances that intensify emotions can be destabilizing with BPD. Ensure a stable emotional baseline before considering use and have strong support available.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .ocd:
                    if substance.category == .psychedelic {
                        modifiers.notes.append("Some people with OCD report psychedelics temporarily worsen obsessive symptoms, while others report relief. Unpredictable.")
                    }

                case .adhd:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .mentalHealth,
                            title: "ADHD + Additional Stimulants",
                            message: "If you take ADHD medication, additional stimulants compound cardiovascular effects. If unmedicated, stimulants may feel different than for neurotypical users.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .depression:
                    if substance.category == .depressant || substance.category == .alcohol {
                        modifiers.notes.append("Depressants often worsen depression, especially during comedown phases. Alcohol is particularly detrimental to depression.")
                    }

                    if substance.category == .stimulant || substance.category == .empathogen {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .mentalHealth,
                            title: "Depression + Comedown Risk",
                            message: "Stimulants and MDMA can worsen depression during comedown, sometimes for days. Ensure you have support and coping strategies for the days following use.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .other:
                    break
                }
            }
        }
    }

    // MARK: - Sleep Profile Modifiers

    private func applySleepModifiers(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        // Sleep hours
        if let sleepHours = profile.averageSleepHours {
            if sleepHours < 6 {
                modifiers.recoveryMultiplier *= 1.35
                modifiers.intensityMultiplier *= 1.15

                modifiers.warnings.append(ProfileWarningItem(
                    severity: .moderate,
                    category: .sleep,
                    title: "Sleep Deprivation",
                    message: "Averaging less than 6 hours sleep significantly affects how you process substances. Expect more intense effects, longer recovery, and worse comedowns.",
                    substanceSpecific: nil
                ))

                modifiers.sleepImpactCompounding = true
                modifiers.notes.append("Your existing sleep difficulties mean substance-related sleep disruption will compound - expect greater impact than typical.")

                for substance in substances {
                    if substance.category == .psychedelic {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .sleep,
                            title: "Sleep Deprivation + Psychedelics",
                            message: "Sleep deprivation already affects perception and cognition. Psychedelics will intensify these effects and increase difficult experience risk.",
                            substanceSpecific: substance.name
                        ))
                    }
                }
            }
        }

        // Insomnia
        if profile.hasInsomnia == true {
            modifiers.recoveryMultiplier *= 1.2
            modifiers.sleepImpactCompounding = true

            for substance in substances {
                if substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .sleep,
                        title: "Insomnia + Stimulants",
                        message: "With existing insomnia, stimulants will significantly worsen sleep problems. Even morning use can affect sleep that night.",
                        substanceSpecific: substance.name
                    ))
                }
            }
        }

        // Sleep schedule
        if let schedule = profile.sleepSchedule {
            switch schedule {
            case .nightShift, .irregular, .varies:
                modifiers.notes.append("Irregular sleep patterns affect circadian rhythm and may alter substance responses unpredictably.")

                for substance in substances {
                    if substance.category == .psychedelic || substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .low,
                            category: .sleep,
                            title: "Circadian Disruption Note",
                            message: "Irregular sleep/shift work disrupts circadian rhythm, which can affect \(substance.category.rawValue.lowercased()) sensitivity and recovery.",
                            substanceSpecific: substance.name
                        ))
                    }
                }
            case .regular:
                break
            }
        }
    }

    // MARK: - Stress Level Modifiers

    private func applyStressModifiers(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        guard let stress = profile.stressLevel else { return }

        switch stress {
        case .high, .extreme:
            modifiers.recoveryMultiplier *= stress.recoveryMultiplier

            for substance in substances {
                if substance.category == .psychedelic {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: stress == .extreme ? .high : .moderate,
                        category: .stress,
                        title: "\(stress.rawValue) Stress + Psychedelics",
                        message: "Psychedelics amplify your mental state. With \(stress.rawValue.lowercased()) stress, the risk of anxiety, paranoia, and difficult experiences increases significantly. Consider postponing until stress is lower.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.intensityMultiplier *= 1.1 // Stress intensifies negative aspects
                }

                if substance.category == .stimulant {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .stress,
                        title: "High Stress + Stimulants",
                        message: "Stimulants on top of high stress compounds anxiety, increases cardiovascular strain, and often feels worse subjectively.",
                        substanceSpecific: substance.name
                    ))
                }

                if substance.category == .empathogen {
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .stress,
                        title: "Chronic Stress + MDMA Recovery",
                        message: "Chronic stress depletes serotonin reserves. MDMA comedowns may be significantly worse, and serotonin recovery takes longer under chronic stress.",
                        substanceSpecific: substance.name
                    ))
                    modifiers.recoveryMultiplier *= 1.2 // Additional MDMA-specific recovery penalty
                }
            }

        case .moderate:
            modifiers.notes.append("Moderate stress noted - be mindful of set and setting.")

        case .low:
            modifiers.notes.append("Low stress baseline is favorable for substance experiences.")
        }
    }

    // MARK: - Hydration & Exercise Modifiers

    private func applyHydrationExerciseModifiers(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        // Hydration
        if let hydration = profile.hydrationLevel {
            switch hydration {
            case .poor:
                for substance in substances {
                    if substance.category == .empathogen {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .hydration,
                            title: "Dehydration + MDMA - DANGEROUS",
                            message: "MDMA causes hyperthermia and sweating. Combined with poor hydration, this dramatically increases heat stroke and organ damage risk. Hydrate well BEFORE use.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.temperatureRiskEscalation = true
                    }

                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .hydration,
                            title: "Dehydration + Stimulants",
                            message: "Stimulants increase body temperature and cardiovascular strain. Dehydration compounds these effects and increases risk of adverse events.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.cardiovascularRiskEscalation = true
                    }

                    if substance.category == .alcohol {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .hydration,
                            title: "Dehydration + Alcohol",
                            message: "Alcohol is a diuretic that worsens dehydration. Starting dehydrated will make hangover significantly worse and increases health risks.",
                            substanceSpecific: "Alcohol"
                        ))
                    }
                }

            case .moderate:
                modifiers.notes.append("Ensure adequate hydration before and during substance use.")

            case .good:
                break
            }
        }

        // Exercise frequency
        if let exercise = profile.exerciseFrequency {
            switch exercise {
            case .veryActive, .active:
                modifiers.durationMultiplier *= 0.95 // Slightly faster clearance
                modifiers.notes.append("Active lifestyle may slightly accelerate substance metabolism.")

                // But note cardiovascular baseline is better
                for substance in substances where substance.category == .stimulant {
                    modifiers.notes.append("Good cardiovascular fitness provides some buffer for stimulant cardiovascular effects, but risk isn't eliminated.")
                }

            case .sedentary:
                for substance in substances {
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .lifestyle,
                            title: "Sedentary Lifestyle + Stimulants",
                            message: "A sedentary lifestyle often correlates with reduced cardiovascular fitness. Stimulants place additional strain on an already less-conditioned system.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.cardiovascularRiskEscalation = true
                    }
                }

            default:
                break
            }
        }
    }

    // MARK: - Current (Non-Psychiatric) Medication Warnings

    private func applyCurrentMedicationWarnings(
        profile: UserProfile,
        substances: [Substance],
        modifiers: inout ComprehensiveProfileModifiers
    ) {
        guard let medications = profile.currentMedications else { return }

        for medication in medications {
            for substance in substances {
                switch medication.category {
                case .bloodPressure:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .medication,
                            title: "Blood Pressure Medication + Stimulants",
                            message: "Stimulants can dangerously override blood pressure medication effects, causing severe hypertension. This is a serious medical risk.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.cardiovascularRiskEscalation = true
                        modifiers.riskEscalations.append(RiskEscalation(
                            substance: substance.name,
                            originalRisk: .moderate,
                            escalatedRisk: .veryHigh,
                            reason: "Blood pressure medication interaction"
                        ))
                    }

                    if substance.category == .depressant || substance.category == .opioid {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .medication,
                            title: "Blood Pressure Meds + Depressants",
                            message: "CNS depressants can cause dangerous drops in blood pressure when combined with antihypertensives. Monitor for dizziness, fainting.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .heartMedication:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .medication,
                            title: "Heart Medication + Stimulants - DANGEROUS",
                            message: "If you take heart medication, stimulants pose significantly elevated cardiovascular risk. This includes arrhythmia, heart attack, and stroke risk.",
                            substanceSpecific: substance.name
                        ))
                        modifiers.cardiovascularRiskEscalation = true
                    }

                    if substance.category == .empathogen {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .medication,
                            title: "Heart Medication + MDMA",
                            message: "MDMA significantly increases heart rate and blood pressure. With heart conditions requiring medication, this poses serious risk.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .diabetesMedication:
                    if substance.category == .alcohol {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .medication,
                            title: "Diabetes Medication + Alcohol - Hypoglycemia Risk",
                            message: "Alcohol affects blood sugar and can cause severe hypoglycemia when combined with diabetes medications. Monitor blood sugar carefully and have fast-acting glucose available.",
                            substanceSpecific: "Alcohol"
                        ))
                    }

                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .medication,
                            title: "Diabetes + Stimulants",
                            message: "Stimulants affect appetite and can disrupt eating schedules, impacting blood sugar control.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .bloodThinner:
                    if substance.category == .alcohol {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .high,
                            category: .medication,
                            title: "Blood Thinner + Alcohol - Bleeding Risk",
                            message: "Alcohol potentiates blood thinner effects, significantly increasing bleeding risk including internal bleeding. Even minor injuries may bleed excessively.",
                            substanceSpecific: "Alcohol"
                        ))
                    }

                case .antibiotic:
                    if substance.category == .alcohol {
                        // Check for specific dangerous antibiotics
                        let dangerousAntibiotics = ["metronidazole", "tinidazole", "flagyl", "secnidazole"]
                        let medNameLower = medication.name.lowercased()

                        if dangerousAntibiotics.contains(where: { medNameLower.contains($0) }) || medication.name.isEmpty {
                            modifiers.warnings.append(ProfileWarningItem(
                                severity: .critical,
                                category: .medication,
                                title: "Antibiotic + Alcohol - Severe Reaction",
                                message: "Metronidazole-type antibiotics cause severe reactions with alcohol including vomiting, flushing, rapid heartbeat, and difficulty breathing. Avoid ALL alcohol during treatment and for 48+ hours after.",
                                substanceSpecific: "Alcohol"
                            ))
                        } else {
                            modifiers.warnings.append(ProfileWarningItem(
                                severity: .moderate,
                                category: .medication,
                                title: "Antibiotic + Alcohol",
                                message: "Alcohol can reduce antibiotic effectiveness and worsen side effects. Check your specific antibiotic for interaction severity.",
                                substanceSpecific: "Alcohol"
                            ))
                        }
                    }

                case .antifungal:
                    // Antifungals often inhibit CYP450 enzymes
                    modifiers.durationMultiplier *= 1.2
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .medication,
                        title: "Antifungal - CYP450 Interaction",
                        message: "Many antifungals inhibit liver enzymes that metabolize other substances. This may prolong effects of \(substance.name) and increase intensity.",
                        substanceSpecific: substance.name
                    ))

                case .opioidPainMed:
                    if substance.category == .opioid {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .lethal,
                            category: .medication,
                            title: "OPIOID + OPIOID - OVERDOSE RISK",
                            message: "Adding opioids on top of opioid medication is extremely dangerous. Respiratory depression compounds rapidly. Overdose can occur at otherwise safe doses.",
                            substanceSpecific: substance.name
                        ))
                    }

                    if substance.category == .depressant || substance.category == .alcohol || substance.category == .benzodiazepine {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .medication,
                            title: "Opioid Medication + CNS Depressant",
                            message: "Adding any CNS depressant to existing opioid medication dramatically increases respiratory depression risk. This is a leading cause of drug overdose deaths.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .nsaid:
                    if substance.category == .alcohol {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .medication,
                            title: "NSAID + Alcohol - GI Bleeding Risk",
                            message: "NSAIDs irritate the stomach lining. Alcohol compounds this effect, significantly increasing risk of GI bleeding and ulcers.",
                            substanceSpecific: "Alcohol"
                        ))
                    }

                case .immunosuppressant:
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .moderate,
                        category: .medication,
                        title: "Immunosuppressant Note",
                        message: "Immunosuppressants have complex drug interactions. Substance effects may be altered and infection risk should be considered.",
                        substanceSpecific: substance.name
                    ))

                case .hivMedication:
                    // Many HIV meds have strong CYP450 interactions
                    modifiers.durationMultiplier *= 1.3
                    modifiers.intensityMultiplier *= 1.2
                    modifiers.warnings.append(ProfileWarningItem(
                        severity: .high,
                        category: .medication,
                        title: "HIV Medication Interactions",
                        message: "Many HIV medications (especially protease inhibitors like ritonavir) dramatically affect how other drugs are metabolized. \(substance.name) may be significantly more intense and longer-lasting. Research your specific HIV medication interactions.",
                        substanceSpecific: substance.name
                    ))

                    if substance.category == .empathogen || substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .critical,
                            category: .medication,
                            title: "HIV Meds + MDMA/Stimulants - DANGEROUS",
                            message: "Ritonavir and similar HIV medications can increase MDMA/stimulant blood levels 2-10x. There are documented fatalities. Use extreme caution with dramatically reduced doses, if at all.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .hormones:
                    modifiers.notes.append("Hormone therapy may affect how substances are processed. Limited research exists on interactions.")

                case .thyroid:
                    if substance.category == .stimulant {
                        modifiers.warnings.append(ProfileWarningItem(
                            severity: .moderate,
                            category: .medication,
                            title: "Thyroid Medication + Stimulants",
                            message: "If you have hyperthyroidism or take thyroid hormone, stimulants may exacerbate symptoms like rapid heartbeat, anxiety, and tremor.",
                            substanceSpecific: substance.name
                        ))
                    }

                case .benzodiazepine:
                    // Handled in psychiatric medications section
                    break

                case .other:
                    modifiers.notes.append("You have an unspecified medication. Research interactions with \(substance.name) specifically.")
                }
            }
        }
    }
}

// MARK: - Comprehensive Profile Modifiers

struct ComprehensiveProfileModifiers {
    // Multipliers (1.0 = no change)
    var intensityMultiplier: Double = 1.0
    var durationMultiplier: Double = 1.0
    var onsetMultiplier: Double = 1.0
    var recoveryMultiplier: Double = 1.0

    // Alcohol-specific (Widmark adjustment)
    var alcoholBACAdjustment: Double = 1.0

    // Risk escalations
    var riskEscalations: [RiskEscalation] = []
    var cardiovascularRiskEscalation: Bool = false
    var temperatureRiskEscalation: Bool = false
    var sleepImpactCompounding: Bool = false

    // Warnings (sorted by severity)
    var warnings: [ProfileWarningItem] = []

    // Informational notes (lower priority)
    var notes: [String] = []

    // Computed properties
    var hasSignificantModifications: Bool {
        intensityMultiplier < 0.8 || intensityMultiplier > 1.2 ||
        durationMultiplier < 0.85 || durationMultiplier > 1.2 ||
        !warnings.isEmpty
    }

    var sortedWarnings: [ProfileWarningItem] {
        warnings.sorted { $0.severity.order > $1.severity.order }
    }

    var criticalWarnings: [ProfileWarningItem] {
        warnings.filter { $0.severity == .lethal || $0.severity == .critical }
    }

    var intensityDescription: String? {
        guard intensityMultiplier != 1.0 else { return nil }
        let percentage = Int((intensityMultiplier - 1) * 100)
        if percentage > 0 {
            return "Effects may be ~\(percentage)% more intense based on your profile"
        } else {
            return "Effects may be ~\(abs(percentage))% less intense based on your profile"
        }
    }

    var durationDescription: String? {
        guard durationMultiplier != 1.0 else { return nil }
        let percentage = Int((durationMultiplier - 1) * 100)
        if percentage > 0 {
            return "Duration may be ~\(percentage)% longer based on your profile"
        } else {
            return "Duration may be ~\(abs(percentage))% shorter based on your profile"
        }
    }
}

// MARK: - Profile Warning Item

struct ProfileWarningItem: Identifiable {
    let id = UUID()
    let severity: ProfileWarningSeverity
    let category: ProfileWarningCategory
    let title: String
    let message: String
    let substanceSpecific: String?

    init(severity: ProfileWarningSeverity, category: ProfileWarningCategory, title: String, message: String, substanceSpecific: String? = nil) {
        self.severity = severity
        self.category = category
        self.title = title
        self.message = message
        self.substanceSpecific = substanceSpecific
    }
}

enum ProfileWarningSeverity: String, CaseIterable {
    case lethal = "LETHAL"
    case critical = "CRITICAL"
    case high = "HIGH"
    case moderate = "MODERATE"
    case low = "LOW"

    var order: Int {
        switch self {
        case .lethal: return 5
        case .critical: return 4
        case .high: return 3
        case .moderate: return 2
        case .low: return 1
        }
    }

    var colorName: String {
        switch self {
        case .lethal: return "darkRed"
        case .critical: return "red"
        case .high: return "orange"
        case .moderate: return "yellow"
        case .low: return "blue"
        }
    }
}

enum ProfileWarningCategory: String, CaseIterable {
    case medication = "Medication"
    case mentalHealth = "Mental Health"
    case body = "Body"
    case age = "Age"
    case metabolism = "Metabolism"
    case liver = "Liver"
    case tolerance = "Tolerance"
    case sleep = "Sleep"
    case stress = "Stress"
    case hydration = "Hydration"
    case lifestyle = "Lifestyle"
}

// MARK: - Risk Escalation

struct RiskEscalation: Identifiable {
    let id = UUID()
    let substance: String
    let originalRisk: RiskLevel
    let escalatedRisk: RiskLevel
    let reason: String
}
