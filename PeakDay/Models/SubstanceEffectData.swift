import Foundation

// MARK: - Extended Substance Effect Data

struct SubstanceEffectData: Codable {
    let substanceID: UUID
    let sleepImpact: SleepImpact
    let cognitiveImpact: CognitiveImpact
    let longTermEffects: LongTermEffects
    let bodyTimeline: BodyTimeline
    let defaultDoseUnit: DoseUnit
    let typicalDoseRange: DoseRange?

    init(
        substanceID: UUID,
        sleepImpact: SleepImpact = SleepImpact(),
        cognitiveImpact: CognitiveImpact = CognitiveImpact(),
        longTermEffects: LongTermEffects = LongTermEffects(),
        bodyTimeline: BodyTimeline = BodyTimeline(),
        defaultDoseUnit: DoseUnit = .milligrams,
        typicalDoseRange: DoseRange? = nil
    ) {
        self.substanceID = substanceID
        self.sleepImpact = sleepImpact
        self.cognitiveImpact = cognitiveImpact
        self.longTermEffects = longTermEffects
        self.bodyTimeline = bodyTimeline
        self.defaultDoseUnit = defaultDoseUnit
        self.typicalDoseRange = typicalDoseRange
    }
}

struct DoseRange: Codable {
    let threshold: Double?
    let light: ClosedRange<Double>?
    let common: ClosedRange<Double>?
    let strong: ClosedRange<Double>?
    let heavy: Double?
    let unit: DoseUnit
}

// MARK: - Effect Data Database

final class EffectDataDatabase {
    static let shared = EffectDataDatabase()

    private var effectData: [UUID: SubstanceEffectData] = [:]

    private init() {
        loadAllEffectData()
    }

    func data(for substanceID: UUID) -> SubstanceEffectData? {
        effectData[substanceID]
    }

    private func loadAllEffectData() {
        // MARK: - Alcohol
        effectData[SubstanceIDs.ethanol] = SubstanceEffectData(
            substanceID: SubstanceIDs.ethanol,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 50),
                remSuppression: PercentageRange(min: 20, max: 40),
                deepSleepImpact: PercentageRange(min: 10, max: 30),
                onsetDelayMinutes: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                totalSleepReduction: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                reboundEffects: [
                    "REM rebound on night 2-3 (vivid dreams, disrupted sleep)",
                    "Early morning awakening as alcohol metabolizes",
                    "Increased sleep fragmentation"
                ],
                recoveryNights: 2,
                notes: "Alcohol initially sedates but disrupts sleep architecture. REM sleep is suppressed early, then rebounds causing restless sleep in second half of night."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                affectedDomains: [
                    CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Impaired decision-making and risk assessment"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .significant, description: "Slowed response to stimuli"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Balance and coordination impaired"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .moderate, description: "Difficulty holding information"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Reduced focus")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480),
                notes: "Hangover cognitive impairment can persist 12+ hours after last drink"
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Benzodiazepines", "Barbiturates", "GHB"],
                    notes: "Metabolic and functional tolerance develop. Cross-tolerance with other GABAergics."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Tremors", "Anxiety", "Sweating", "Nausea", "Seizures", "Delirium tremens"],
                    withdrawalOnset: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 480),
                    withdrawalDuration: TimeRange(minMinutes: 2880, maxMinutes: 10080, typicalMinutes: 5760),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: [
                    "Chronic use damages hippocampus (memory)",
                    "Prefrontal cortex impairment (decision-making)",
                    "Cerebellar damage (coordination)",
                    "Wernicke-Korsakoff syndrome risk with B1 deficiency"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 2,
                    fullRecoveryMonths: 6,
                    notes: "GABA system recovers over weeks; structural brain changes may take months to years"
                ),
                chronicUseWarnings: [
                    "Liver damage (fatty liver → hepatitis → cirrhosis)",
                    "Increased cancer risk (mouth, throat, liver, breast)",
                    "Cardiovascular disease",
                    "Immune system suppression"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                cardiovascularStressPeak: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                temperatureRisks: ["Vasodilation causes heat loss despite feeling warm", "Hypothermia risk in cold environments"],
                hydrationConcerns: ["Diuretic effect increases urination", "Dehydration contributes to hangover", "Electrolyte imbalance possible"],
                comedownSymptoms: ["Headache", "Nausea", "Fatigue", "Thirst", "Light sensitivity", "Anxiety"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 240, maxMinutes: 1440, typicalMinutes: 720)
            ),
            defaultDoseUnit: .drinks,
            typicalDoseRange: DoseRange(
                threshold: 0.5,
                light: 1...2,
                common: 2...4,
                strong: 4...6,
                heavy: 6,
                unit: .drinks
            )
        )

        // MARK: - THC (Smoked)
        effectData[SubstanceIDs.thcSmoked] = SubstanceEffectData(
            substanceID: SubstanceIDs.thcSmoked,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 15, max: 35),
                deepSleepImpact: PercentageRange(min: -10, max: 15), // Can increase initially
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 15, typicalMinutes: -15), // Often helps sleep onset
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: [
                    "REM rebound with vivid dreams upon cessation",
                    "Insomnia common during tolerance breaks",
                    "Sleep architecture normalizes over 1-2 weeks"
                ],
                recoveryNights: 7,
                notes: "Cannabis initially aids sleep onset but suppresses REM. Chronic users may become dependent on it for sleep."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .significant, description: "Short-term memory significantly impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Focus can be enhanced or impaired depending on task"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed responses"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Fine motor skills affected")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 240),
                notes: "Cognitive effects vary by strain and individual. Residual impairment can last 24+ hours in heavy users."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: [],
                    notes: "Tolerance develops to most effects with regular use. Typically resets after 2-4 weeks abstinence."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Irritability", "Sleep difficulties", "Decreased appetite", "Anxiety", "Vivid dreams"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "Adolescent use may affect brain development",
                    "Heavy chronic use associated with subtle cognitive changes",
                    "Most effects reversible with abstinence"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 3,
                    notes: "CB1 receptor density normalizes over 4 weeks of abstinence"
                ),
                chronicUseWarnings: [
                    "Cannabis use disorder affects ~9% of users",
                    "May trigger or worsen anxiety disorders",
                    "Rare: Cannabinoid hyperemesis syndrome with heavy use"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                cardiovascularStressPeak: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                temperatureRisks: [],
                hydrationConcerns: ["Dry mouth (cottonmouth)", "Stay hydrated but no urgent concerns"],
                comedownSymptoms: ["Fatigue", "Mild cognitive fog", "Increased appetite"],
                comedownOnset: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                comedownDuration: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
            ),
            defaultDoseUnit: .puffs,
            typicalDoseRange: nil
        )

        // MARK: - Cocaine
        effectData[SubstanceIDs.cocaine] = SubstanceEffectData(
            substanceID: SubstanceIDs.cocaine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 40, max: 80),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 30, max: 70),
                onsetDelayMinutes: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 240),
                totalSleepReduction: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 300),
                reboundEffects: [
                    "Hypersomnia during crash (excessive sleep)",
                    "Sleep architecture disruption for 2-3 days",
                    "Vivid dreams during recovery"
                ],
                recoveryNights: 3,
                notes: "Cocaine profoundly disrupts sleep. The crash often involves extended sleep periods but poor quality."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                affectedDomains: [
                    CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Grandiosity and impaired risk assessment"),
                    CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .significant, description: "Mood instability, irritability")
                ],
                crashOnset: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 90),
                crashDuration: TimeRange(minMinutes: 480, maxMinutes: 2880, typicalMinutes: 1440),
                fogDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                notes: "Cocaine crash involves severe dopamine depletion. Depression and anhedonia common for 1-3 days."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Amphetamines", "Other stimulants"],
                    notes: "Rapid tolerance to euphoria leads to dose escalation. Sensitization to anxiety/paranoia can also occur."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Intense cravings", "Depression", "Fatigue", "Increased appetite", "Anhedonia", "Suicidal ideation possible"],
                    withdrawalOnset: TimeRange(minMinutes: 60, maxMinutes: 1440, typicalMinutes: 360),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 30240, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "Dopamine system dysregulation",
                    "Reduced grey matter in prefrontal cortex",
                    "Increased stroke and seizure risk",
                    "Cognitive deficits in attention and memory"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 12,
                    fullRecoveryMonths: 12,
                    notes: "Dopamine system takes months to normalize. Cravings can persist for years."
                ),
                chronicUseWarnings: [
                    "High cardiovascular risk (heart attack, stroke)",
                    "Nasal septum damage (insufflated)",
                    "Severe psychological dependence",
                    "Financial and social consequences"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 20),
                cardiovascularStressPeak: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                temperatureRisks: ["Hyperthermia possible", "Increased sweating"],
                hydrationConcerns: ["Often forget to hydrate during use", "Dehydration exacerbates crash"],
                comedownSymptoms: ["Depression", "Fatigue", "Anxiety", "Irritability", "Cravings", "Hunger"],
                comedownOnset: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 45),
                comedownDuration: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 10,
                light: 20...50,
                common: 50...100,
                strong: 100...150,
                heavy: 150,
                unit: .milligrams
            )
        )

        // MARK: - MDMA
        effectData[SubstanceIDs.mdma] = SubstanceEffectData(
            substanceID: SubstanceIDs.mdma,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 50, max: 90),
                remSuppression: PercentageRange(min: 40, max: 70),
                deepSleepImpact: PercentageRange(min: 30, max: 60),
                onsetDelayMinutes: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                totalSleepReduction: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 360),
                reboundEffects: [
                    "Sleep may be impossible for 6-8 hours after use",
                    "When sleep comes, it's often poor quality",
                    "Sleep disturbances for 2-4 days ('suicide Tuesday')"
                ],
                recoveryNights: 4,
                notes: "Serotonin depletion significantly impacts sleep. The first night is often sleepless; subsequent nights may involve hypersomnia with poor quality."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Judgment", impairmentLevel: .moderate, description: "Increased trust and openness"),
                    CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .significant, description: "Intensified emotions, then depletion")
                ],
                crashOnset: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                crashDuration: TimeRange(minMinutes: 1440, maxMinutes: 5760, typicalMinutes: 2880),
                fogDuration: TimeRange(minMinutes: 2880, maxMinutes: 10080, typicalMinutes: 5760),
                notes: "'Suicide Tuesday' refers to the mid-week depression from serotonin depletion. Cognitive fog can last a week."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["MDA", "Other empathogens"],
                    notes: "The 'magic' reportedly diminishes with frequent use. 3-month rule commonly advised between uses."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Depression", "Anxiety", "Fatigue", "Difficulty concentrating", "Anhedonia"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 2880, maxMinutes: 10080, typicalMinutes: 5760),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "Serotonin axon damage possible with heavy/frequent use",
                    "Memory impairment reported in heavy users",
                    "Most effects appear reversible with abstinence"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 6,
                    fullRecoveryMonths: 3,
                    notes: "Serotonin stores replenish over 4-6 weeks. Full receptor recovery may take longer."
                ),
                chronicUseWarnings: [
                    "Neurotoxicity concerns with frequent use",
                    "Serotonin syndrome risk with other serotonergics",
                    "Hyperthermia and dehydration risks",
                    "Cardiovascular strain"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                temperatureRisks: [
                    "Hyperthermia is a serious risk, especially in hot environments",
                    "Body temperature can rise to dangerous levels",
                    "Stay cool and take breaks from dancing"
                ],
                hydrationConcerns: [
                    "Dehydration risk from sweating and activity",
                    "BUT: Hyponatremia (water intoxication) from over-drinking water is also a risk",
                    "Moderate water intake: ~500mL per hour of activity"
                ],
                comedownSymptoms: ["Depression", "Fatigue", "Jaw soreness", "Muscle aches", "Low mood", "Anxiety"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 1440, maxMinutes: 5760, typicalMinutes: 2880)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 30,
                light: 40...75,
                common: 75...125,
                strong: 125...175,
                heavy: 175,
                unit: .milligrams
            )
        )

        // MARK: - Alprazolam (Xanax)
        effectData[SubstanceIDs.alprazolam] = SubstanceEffectData(
            substanceID: SubstanceIDs.alprazolam,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 20, max: 40),
                deepSleepImpact: PercentageRange(min: 15, max: 35),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                reboundEffects: [
                    "Severe rebound insomnia upon discontinuation",
                    "REM rebound with nightmares",
                    "May take weeks to months to normalize"
                ],
                recoveryNights: 14,
                notes: "Benzodiazepines reduce time to sleep onset but suppress restorative sleep stages. Rebound insomnia is common."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .significant, description: "Anterograde amnesia common"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired balance and coordination"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .significant, description: "Slowed responses"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .moderate, description: "Disinhibition")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                notes: "Memory blackouts can occur, especially with alcohol. Residual impairment next day."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All benzodiazepines", "Alcohol", "Barbiturates", "Z-drugs"],
                    notes: "Tolerance develops to sedative and anti-anxiety effects. Dose escalation common."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Rebound anxiety", "Insomnia", "Tremors", "Sweating", "Seizures", "Psychosis", "Death (rare)"],
                    withdrawalOnset: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 10080, maxMinutes: 43200, typicalMinutes: 20160),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: [
                    "GABA receptor downregulation",
                    "Long-term cognitive impairment possible",
                    "Increased dementia risk in elderly (controversial)"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 24,
                    fullRecoveryMonths: 12,
                    notes: "GABA system recovery is slow. Protracted withdrawal can last months."
                ),
                chronicUseWarnings: [
                    "NEVER stop abruptly - can cause seizures and death",
                    "Taper must be medically supervised",
                    "Falls and accidents in elderly",
                    "Paradoxical reactions possible (increased anxiety, aggression)"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Rebound anxiety", "Irritability", "Sleep disturbance"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 0.125,
                light: 0.25...0.5,
                common: 0.5...1.5,
                strong: 1.5...2,
                heavy: 2,
                unit: .milligrams
            )
        )

        // MARK: - Caffeine
        effectData[SubstanceIDs.caffeine] = SubstanceEffectData(
            substanceID: SubstanceIDs.caffeine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 40),
                remSuppression: PercentageRange(min: 5, max: 20),
                deepSleepImpact: PercentageRange(min: 10, max: 30),
                onsetDelayMinutes: TimeRange(minMinutes: 30, maxMinutes: 180, typicalMinutes: 60),
                totalSleepReduction: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                reboundEffects: [
                    "Regular users experience withdrawal fatigue",
                    "Sleep improves within a week of cessation"
                ],
                recoveryNights: 3,
                notes: "Caffeine has a half-life of 5-6 hours. Consuming after noon can impact sleep. Adenosine receptor upregulation with chronic use."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                affectedDomains: [],
                crashOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                crashDuration: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                fogDuration: nil,
                notes: "Caffeine typically enhances cognition acutely. Crash involves fatigue as adenosine floods receptors."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: [],
                    notes: "Significant tolerance develops within days of daily use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Headache", "Fatigue", "Difficulty concentrating", "Irritability", "Depressed mood"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                    withdrawalDuration: TimeRange(minMinutes: 2880, maxMinutes: 10080, typicalMinutes: 5760),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 2,
                    fullRecoveryMonths: nil,
                    notes: "Adenosine receptor density normalizes within 1-2 weeks"
                ),
                chronicUseWarnings: [
                    "Can exacerbate anxiety disorders",
                    "May contribute to cardiovascular issues at very high doses",
                    "Sleep disruption affects overall health"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                cardiovascularStressPeak: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                temperatureRisks: [],
                hydrationConcerns: ["Mild diuretic effect", "Stay hydrated but no urgent concerns"],
                comedownSymptoms: ["Fatigue", "Decreased alertness", "Headache (in dependent users)"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 10,
                light: 20...100,
                common: 100...200,
                strong: 200...400,
                heavy: 400,
                unit: .milligrams
            )
        )

        // MARK: - THC (Edible)
        effectData[SubstanceIDs.thcEdible] = SubstanceEffectData(
            substanceID: SubstanceIDs.thcEdible,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 35),
                remSuppression: PercentageRange(min: 20, max: 40),
                deepSleepImpact: PercentageRange(min: -10, max: 20),
                onsetDelayMinutes: TimeRange(minMinutes: -60, maxMinutes: 30, typicalMinutes: -30),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 90, typicalMinutes: 45),
                reboundEffects: [
                    "REM rebound with vivid dreams upon cessation",
                    "May sleep longer but feel less rested",
                    "Effects can persist into next day"
                ],
                recoveryNights: 7,
                notes: "Edibles have longer duration. Effects on sleep can last 8-12 hours."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .significant, description: "Short-term memory significantly impaired"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed responses"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Fine motor skills affected")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                notes: "Edibles produce stronger, longer-lasting effects. Residual impairment can last 24+ hours."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Smoked cannabis"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Irritability", "Sleep difficulties", "Decreased appetite"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Same as smoked cannabis"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 2,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["Same risks as smoked cannabis"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                temperatureRisks: [],
                hydrationConcerns: ["Dry mouth", "Stay hydrated"],
                comedownSymptoms: ["Fatigue", "Mild cognitive fog", "Increased appetite"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 2,
                light: 2.5...5,
                common: 5...15,
                strong: 15...30,
                heavy: 30,
                unit: .milligrams
            )
        )

        // MARK: - Nicotine
        effectData[SubstanceIDs.nicotine] = SubstanceEffectData(
            substanceID: SubstanceIDs.nicotine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 5, max: 20),
                remSuppression: PercentageRange(min: 5, max: 15),
                deepSleepImpact: PercentageRange(min: 5, max: 15),
                onsetDelayMinutes: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                totalSleepReduction: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Withdrawal cravings can disrupt sleep", "Sleep improves after quitting"],
                recoveryNights: 7,
                notes: "Nicotine is a stimulant. Using before bed can delay sleep onset."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                affectedDomains: [],
                crashOnset: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                crashDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                fogDuration: nil,
                notes: "Nicotine typically enhances focus acutely. Withdrawal causes cognitive impairment."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: [],
                    notes: "Tolerance develops rapidly. First cigarette of day feels strongest."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Irritability", "Anxiety", "Difficulty concentrating", "Cravings", "Increased appetite"],
                    withdrawalOnset: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 240),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Chronic use alters reward pathways", "Acetylcholine receptor changes"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 3,
                    notes: "Cravings can persist for months"
                ),
                chronicUseWarnings: [
                    "Cardiovascular disease risk",
                    "Cancer risk (especially with smoking)",
                    "Highly addictive"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10),
                cardiovascularStressPeak: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Cravings", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                comedownDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - Amphetamine
        effectData[SubstanceIDs.amphetamine] = SubstanceEffectData(
            substanceID: SubstanceIDs.amphetamine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 40, max: 80),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 30, max: 70),
                onsetDelayMinutes: TimeRange(minMinutes: 180, maxMinutes: 720, typicalMinutes: 360),
                totalSleepReduction: TimeRange(minMinutes: 180, maxMinutes: 600, typicalMinutes: 360),
                reboundEffects: [
                    "Hypersomnia during crash",
                    "Sleep architecture disruption for 2-3 days"
                ],
                recoveryNights: 3,
                notes: "Amphetamines significantly disrupt sleep. Do not use after midday if sleep is a priority."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Executive Function", impairmentLevel: .mild, description: "May be enhanced at therapeutic doses"),
                    CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .moderate, description: "Irritability, mood swings")
                ],
                crashOnset: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480),
                crashDuration: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                fogDuration: TimeRange(minMinutes: 480, maxMinutes: 2880, typicalMinutes: 1440),
                notes: "Crash involves fatigue and difficulty concentrating as dopamine depletes."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Methamphetamine", "Other stimulants"],
                    notes: "Tolerance develops to euphoric effects faster than therapeutic effects."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Fatigue", "Depression", "Increased appetite", "Cognitive difficulties", "Cravings"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "Dopamine system dysregulation with chronic use",
                    "Possible neurotoxicity at high doses"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 8,
                    fullRecoveryMonths: 6
                ),
                chronicUseWarnings: [
                    "Cardiovascular strain",
                    "Psychological dependence",
                    "Weight loss and nutritional deficiencies"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: TimeRange(minMinutes: 30, maxMinutes: 180, typicalMinutes: 90),
                temperatureRisks: ["Hyperthermia possible at high doses"],
                hydrationConcerns: ["May suppress thirst", "Remember to hydrate"],
                comedownSymptoms: ["Fatigue", "Depression", "Irritability", "Increased appetite"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 600, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 5...15,
                common: 15...30,
                strong: 30...50,
                heavy: 50,
                unit: .milligrams
            )
        )

        // MARK: - Methamphetamine
        effectData[SubstanceIDs.methamphetamine] = SubstanceEffectData(
            substanceID: SubstanceIDs.methamphetamine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 60, max: 100),
                remSuppression: PercentageRange(min: 50, max: 90),
                deepSleepImpact: PercentageRange(min: 50, max: 90),
                onsetDelayMinutes: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                totalSleepReduction: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                reboundEffects: [
                    "Extended sleep periods (12-24+ hours) during crash",
                    "Sleep pattern disruption for days"
                ],
                recoveryNights: 5,
                notes: "Methamphetamine can prevent sleep for 24+ hours. Crash involves extended sleep."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                affectedDomains: [
                    CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Severely impaired risk assessment"),
                    CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .severe, description: "Paranoia, aggression possible")
                ],
                crashOnset: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                crashDuration: TimeRange(minMinutes: 1440, maxMinutes: 5760, typicalMinutes: 2880),
                fogDuration: TimeRange(minMinutes: 2880, maxMinutes: 10080, typicalMinutes: 5760),
                notes: "Severe crash with profound depression and anhedonia."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .veryRapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Amphetamines", "Other stimulants"],
                    notes: "Rapid tolerance leads to dose escalation and binge use patterns."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Severe depression", "Fatigue", "Psychosis risk", "Suicidal ideation", "Intense cravings"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 43200, typicalMinutes: 21600),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: [
                    "Neurotoxicity - damages dopamine and serotonin neurons",
                    "Grey matter loss",
                    "Memory and cognitive impairment",
                    "Increased stroke risk"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 52,
                    fullRecoveryMonths: 24,
                    notes: "Brain recovery can take 1-2 years. Some damage may be permanent."
                ),
                chronicUseWarnings: [
                    "Severe neurotoxicity",
                    "Cardiovascular damage",
                    "Dental problems ('meth mouth')",
                    "Psychosis risk",
                    "Skin problems"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 180, typicalMinutes: 60),
                cardiovascularStressPeak: TimeRange(minMinutes: 30, maxMinutes: 300, typicalMinutes: 120),
                temperatureRisks: ["Significant hyperthermia risk", "Can be life-threatening"],
                hydrationConcerns: ["Severe dehydration risk", "Must consciously hydrate"],
                comedownSymptoms: ["Severe depression", "Extreme fatigue", "Paranoia", "Cravings"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                comedownDuration: TimeRange(minMinutes: 1440, maxMinutes: 5760, typicalMinutes: 2880)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 5...15,
                common: 15...30,
                strong: 30...60,
                heavy: 60,
                unit: .milligrams
            )
        )

        // MARK: - Ketamine
        effectData[SubstanceIDs.ketamine] = SubstanceEffectData(
            substanceID: SubstanceIDs.ketamine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 10, max: 25),
                deepSleepImpact: PercentageRange(min: 5, max: 20),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 60, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Vivid dreams possible", "Sleep typically normalizes quickly"],
                recoveryNights: 1,
                notes: "Ketamine has a short duration. Sleep effects are usually minimal if used earlier in the day."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Significant impairment during effects"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .severe, description: "Severely slowed"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .significant, description: "Dissociative amnesia possible")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                notes: "Effects are intense but short-lived. Afterglow often reported."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["DXM", "PCP", "Nitrous oxide"],
                    notes: "Tolerance develops rapidly with frequent use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Cravings", "Anxiety", "Depression"],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "Bladder damage with chronic heavy use (ketamine cystitis)",
                    "Cognitive impairment with chronic use"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 2,
                    fullRecoveryMonths: 1
                ),
                chronicUseWarnings: [
                    "Bladder and urinary tract damage",
                    "Cognitive impairment",
                    "K-cramps (abdominal pain)"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                cardiovascularStressPeak: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 20),
                temperatureRisks: [],
                hydrationConcerns: ["May not notice thirst while dissociated"],
                comedownSymptoms: ["Mild fatigue", "Potential nausea"],
                comedownOnset: TimeRange(minMinutes: 45, maxMinutes: 120, typicalMinutes: 60),
                comedownDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 10,
                light: 15...30,
                common: 30...75,
                strong: 75...150,
                heavy: 150,
                unit: .milligrams
            )
        )

        // MARK: - LSD
        effectData[SubstanceIDs.lsd] = SubstanceEffectData(
            substanceID: SubstanceIDs.lsd,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 70),
                remSuppression: PercentageRange(min: 20, max: 50),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480),
                totalSleepReduction: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                reboundEffects: ["Sleep may be impossible during effects", "Sleep typically normalizes next day"],
                recoveryNights: 1,
                notes: "LSD lasts 8-12 hours. Sleep is usually impossible during the experience."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600),
                affectedDomains: [
                    CognitiveDomain(name: "Attention", impairmentLevel: .significant, description: "Altered attention and perception"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Reality testing impaired")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 240),
                notes: "No typical 'crash' - afterglow often positive. Integration period common."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .veryRapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Psilocybin", "Mescaline", "Other serotonergic psychedelics"],
                    notes: "Tolerance develops almost immediately. Requires 1-2 weeks to reset."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "HPPD (persistent visual changes) rare but possible",
                    "No known neurotoxicity"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 1,
                    fullRecoveryMonths: nil
                ),
                chronicUseWarnings: [
                    "HPPD risk with very frequent use",
                    "Can trigger psychosis in predisposed individuals",
                    "Set and setting critical for safety"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                temperatureRisks: ["May not accurately perceive body temperature"],
                hydrationConcerns: ["Remember to hydrate", "May forget basic needs"],
                comedownSymptoms: ["Fatigue", "Philosophical contemplation", "Emotional processing"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .micrograms,
            typicalDoseRange: DoseRange(
                threshold: 15,
                light: 25...75,
                common: 75...150,
                strong: 150...300,
                heavy: 300,
                unit: .micrograms
            )
        )

        // MARK: - Psilocybin
        effectData[SubstanceIDs.psilocybin] = SubstanceEffectData(
            substanceID: SubstanceIDs.psilocybin,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 50),
                remSuppression: PercentageRange(min: 15, max: 40),
                deepSleepImpact: PercentageRange(min: 15, max: 35),
                onsetDelayMinutes: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240),
                totalSleepReduction: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Sleep may be restful after experience", "Often feel refreshed next day"],
                recoveryNights: 1,
                notes: "Shorter duration than LSD (4-6 hours). Sleep usually possible within 6-8 hours."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 420, typicalMinutes: 300),
                affectedDomains: [
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Altered perception and attention"),
                    CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .significant, description: "Intense emotional experiences")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                notes: "Afterglow often positive. Many report improved mood for days to weeks."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .veryRapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["LSD", "Other serotonergic psychedelics"],
                    notes: "Rapid tolerance, resets in 1-2 weeks."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["No known neurotoxicity", "May promote neuroplasticity"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 1,
                    fullRecoveryMonths: nil
                ),
                chronicUseWarnings: [
                    "Can trigger psychosis in predisposed individuals",
                    "Set and setting critical"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                temperatureRisks: [],
                hydrationConcerns: ["Stay hydrated", "May experience nausea on come-up"],
                comedownSymptoms: ["Fatigue", "Contemplative mood", "Emotional sensitivity"],
                comedownOnset: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                comedownDuration: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
            ),
            defaultDoseUnit: .grams,
            typicalDoseRange: DoseRange(
                threshold: 0.25,
                light: 0.5...1.0,
                common: 1.0...2.5,
                strong: 2.5...5.0,
                heavy: 5.0,
                unit: .grams
            )
        )

        // MARK: - Heroin
        effectData[SubstanceIDs.heroin] = SubstanceEffectData(
            substanceID: SubstanceIDs.heroin,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 60),
                remSuppression: PercentageRange(min: 40, max: 70),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["REM rebound during withdrawal", "Severe insomnia in withdrawal"],
                recoveryNights: 14,
                notes: "Opioids sedate but reduce sleep quality. Withdrawal causes severe sleep disruption."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .severe, description: "Severely slowed"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Coordination impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .significant, description: "Nodding, difficulty focusing")
                ],
                crashOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Cognitive impairment persists. Withdrawal brings its own cognitive effects."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Tolerance develops rapidly, leading to dose escalation."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Severe body aches", "Diarrhea", "Vomiting", "Restless legs", "Insomnia", "Anxiety", "Intense cravings"],
                    withdrawalOnset: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 14400, typicalMinutes: 10080),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: [
                    "Opioid receptor downregulation",
                    "Altered pain processing",
                    "Changes to reward system"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 26,
                    fullRecoveryMonths: 12,
                    notes: "PAWS can last months. MAT often recommended."
                ),
                chronicUseWarnings: [
                    "Extremely high overdose risk",
                    "IV use risks: infection, HIV, hepatitis",
                    "Fentanyl contamination risk",
                    "Complete lifestyle destruction"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation common"],
                comedownSymptoms: ["Fatigue", "Irritability", "Beginning of withdrawal"],
                comedownOnset: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                comedownDuration: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - Oxycodone
        effectData[SubstanceIDs.oxycodone] = SubstanceEffectData(
            substanceID: SubstanceIDs.oxycodone,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 25, max: 50),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 15, max: 40),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Same as other opioids"],
                recoveryNights: 10,
                notes: "Prescription opioid with same sleep effects as other opioids."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .significant, description: "Slowed responses"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired coordination"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Reduced focus")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Do not drive or operate machinery."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Same tolerance profile as other opioids."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Same as other opioids"],
                    withdrawalOnset: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 14400, typicalMinutes: 10080),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Same as other opioids"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 26,
                    fullRecoveryMonths: 12
                ),
                chronicUseWarnings: [
                    "Overdose risk",
                    "Addiction risk",
                    "Gateway to heroin for some"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation common"],
                comedownSymptoms: ["Fatigue", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 2.5,
                light: 5...10,
                common: 10...20,
                strong: 20...40,
                heavy: 40,
                unit: .milligrams
            )
        )

        // MARK: - Diazepam (Valium)
        effectData[SubstanceIDs.diazepam] = SubstanceEffectData(
            substanceID: SubstanceIDs.diazepam,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 15, max: 35),
                deepSleepImpact: PercentageRange(min: 10, max: 30),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                reboundEffects: ["Same as alprazolam but longer-acting"],
                recoveryNights: 21,
                notes: "Long half-life (20-100 hours). Active metabolites prolong effects."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .moderate, description: "Memory impairment"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired coordination"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .significant, description: "Slowed responses")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                notes: "Long-acting. Residual impairment can last into next day."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All benzodiazepines", "Alcohol"],
                    notes: "Same profile as other benzodiazepines."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Same as alprazolam but slower onset"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 7200, typicalMinutes: 2880),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 60480, typicalMinutes: 30240),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Same as other benzodiazepines"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 14,
                    neurochemicalRecoveryWeeks: 52,
                    fullRecoveryMonths: 24
                ),
                chronicUseWarnings: ["Same as other benzodiazepines"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Rebound anxiety (milder than short-acting benzos)"],
                comedownOnset: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                comedownDuration: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 2,
                light: 2.5...5,
                common: 5...15,
                strong: 15...30,
                heavy: 30,
                unit: .milligrams
            )
        )

        // MARK: - GHB
        effectData[SubstanceIDs.ghb] = SubstanceEffectData(
            substanceID: SubstanceIDs.ghb,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 50),
                remSuppression: PercentageRange(min: 10, max: 30),
                deepSleepImpact: PercentageRange(min: -30, max: 10), // Can increase deep sleep
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                reboundEffects: ["Rebound insomnia with regular use", "Sleep architecture disruption"],
                recoveryNights: 7,
                notes: "GHB increases deep sleep but disrupts architecture. Used medically for narcolepsy."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Severe impairment"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Disinhibition"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .significant, description: "Amnesia possible")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                notes: "Effects are dose-sensitive. Small dose increases can cause unconsciousness."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Alcohol", "Benzodiazepines"],
                    notes: "Rapid tolerance with frequent use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Severe anxiety", "Tremors", "Psychosis", "Seizures", "Delirium"],
                    withdrawalOnset: TimeRange(minMinutes: 60, maxMinutes: 360, typicalMinutes: 120),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["GABA system changes", "Withdrawal can cause brain damage"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 14,
                    neurochemicalRecoveryWeeks: 8,
                    fullRecoveryMonths: 6
                ),
                chronicUseWarnings: [
                    "EXTREMELY dangerous with alcohol",
                    "Narrow dose-response curve",
                    "Around-the-clock dosing with dependence",
                    "Withdrawal can be fatal"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["May vomit - choking risk if unconscious"],
                comedownSymptoms: ["Mild fatigue", "Potential headache"],
                comedownOnset: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                comedownDuration: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
            ),
            defaultDoseUnit: .grams,
            typicalDoseRange: DoseRange(
                threshold: 0.5,
                light: 0.5...1.0,
                common: 1.0...2.0,
                strong: 2.0...3.0,
                heavy: 3.0,
                unit: .grams
            )
        )

        // MARK: - DMT
        effectData[SubstanceIDs.dmt] = SubstanceEffectData(
            substanceID: SubstanceIDs.dmt,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 10, max: 25),
                deepSleepImpact: PercentageRange(min: 5, max: 20),
                onsetDelayMinutes: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                totalSleepReduction: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                reboundEffects: ["Sleep often normal after short duration"],
                recoveryNights: 1,
                notes: "Very short duration (15-30 min smoked). Minimal sleep impact if used during day."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                affectedDomains: [
                    CognitiveDomain(name: "Attention", impairmentLevel: .severe, description: "Complete dissociation from reality"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .severe, description: "Reality testing suspended")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                notes: "Short but intensely disorienting. Integration period helpful."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .none,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: [],
                    notes: "DMT shows little to no tolerance buildup."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["No known neurotoxicity", "Endogenous neurotransmitter"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 1,
                    fullRecoveryMonths: nil
                ),
                chronicUseWarnings: ["Can trigger psychosis in predisposed individuals"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10),
                cardiovascularStressPeak: TimeRange(minMinutes: 2, maxMinutes: 10, typicalMinutes: 5),
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Contemplative state", "Mild fatigue"],
                comedownOnset: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                comedownDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...20,
                common: 20...40,
                strong: 40...60,
                heavy: 60,
                unit: .milligrams
            )
        )

        // MARK: - Nitrous Oxide
        effectData[SubstanceIDs.nitrousOxide] = SubstanceEffectData(
            substanceID: SubstanceIDs.nitrousOxide,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 0, max: 10),
                remSuppression: PercentageRange(min: 0, max: 5),
                deepSleepImpact: PercentageRange(min: 0, max: 5),
                onsetDelayMinutes: TimeRange(minMinutes: 0, maxMinutes: 15, typicalMinutes: 5),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 10),
                reboundEffects: [],
                recoveryNights: 1,
                notes: "Very short duration. Minimal sleep impact."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Brief impairment"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Brief dissociation")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: nil,
                notes: "Effects clear within minutes. Full recovery rapid."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .none,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: [],
                    notes: "No significant tolerance develops."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "B12 depletion with heavy/chronic use",
                    "Nerve damage possible (subacute combined degeneration)"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 1,
                    neurochemicalRecoveryWeeks: 1,
                    fullRecoveryMonths: nil
                ),
                chronicUseWarnings: [
                    "B12 deficiency with regular use",
                    "Nerve damage (numbness, tingling)",
                    "Frostbite risk from compressed gas",
                    "Oxygen deprivation risk"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 0.5, maxMinutes: 2, typicalMinutes: 1),
                cardiovascularStressPeak: nil,
                temperatureRisks: ["Frostbite from compressed gas containers"],
                hydrationConcerns: [],
                comedownSymptoms: ["Brief dizziness", "Rapid return to normal"],
                comedownOnset: TimeRange(minMinutes: 1, maxMinutes: 3, typicalMinutes: 2),
                comedownDuration: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
            ),
            defaultDoseUnit: .hits,
            typicalDoseRange: nil
        )

        // MARK: - Morphine
        effectData[SubstanceIDs.morphine] = SubstanceEffectData(
            substanceID: SubstanceIDs.morphine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 60),
                remSuppression: PercentageRange(min: 40, max: 70),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["REM rebound during withdrawal", "Severe insomnia in withdrawal"],
                recoveryNights: 14,
                notes: "Same profile as other opioids. Sedates but reduces sleep quality."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .severe, description: "Severely slowed"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Coordination impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .significant, description: "Difficulty focusing")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Do not drive or operate machinery."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Prototype opioid. Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Severe body aches", "Diarrhea", "Vomiting", "Restless legs", "Insomnia", "Anxiety"],
                    withdrawalOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 14400, typicalMinutes: 10080),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Opioid receptor changes", "Pain sensitization possible"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 26,
                    fullRecoveryMonths: 12
                ),
                chronicUseWarnings: ["Overdose risk", "Physical dependence", "Constipation"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation common"],
                comedownSymptoms: ["Fatigue", "Irritability", "Early withdrawal symptoms"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - Hydrocodone
        effectData[SubstanceIDs.hydrocodone] = SubstanceEffectData(
            substanceID: SubstanceIDs.hydrocodone,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 25, max: 50),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 15, max: 40),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Same as other opioids"],
                recoveryNights: 10,
                notes: "Common prescription opioid. Same sleep profile as other opioids."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .significant, description: "Slowed responses"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Reduced focus")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Do not drive or operate machinery."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Same tolerance profile as other opioids."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Same as other opioids"],
                    withdrawalOnset: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 14400, typicalMinutes: 10080),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Same as other opioids"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 26,
                    fullRecoveryMonths: 12
                ),
                chronicUseWarnings: ["Overdose risk", "Addiction potential", "Acetaminophen toxicity risk (combination products)"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation common"],
                comedownSymptoms: ["Fatigue", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 2.5,
                light: 5...10,
                common: 10...20,
                strong: 20...30,
                heavy: 30,
                unit: .milligrams
            )
        )

        // MARK: - Kratom
        effectData[SubstanceIDs.kratom] = SubstanceEffectData(
            substanceID: SubstanceIDs.kratom,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 40),
                remSuppression: PercentageRange(min: 20, max: 50),
                deepSleepImpact: PercentageRange(min: 10, max: 35),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 30, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Insomnia during withdrawal", "REM rebound"],
                recoveryNights: 7,
                notes: "Opioid-like sleep effects at higher doses. Stimulating at low doses may delay sleep."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "At higher doses"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .mild, description: "May enhance at low doses, impair at high doses")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                notes: "Dose-dependent: low doses stimulating, high doses sedating."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Opioids"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Muscle aches", "Irritability", "Insomnia", "Runny nose", "Diarrhea"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Opioid receptor effects", "Limited long-term data"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 5,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 2
                ),
                chronicUseWarnings: [
                    "Physical dependence develops",
                    "Contamination risk with unregulated products",
                    "Liver toxicity reported in some cases"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation possible", "May cause nausea"],
                comedownSymptoms: ["Fatigue", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .grams,
            typicalDoseRange: DoseRange(
                threshold: 1,
                light: 1...2,
                common: 2...5,
                strong: 5...8,
                heavy: 8,
                unit: .grams
            )
        )

        // MARK: - Fentanyl
        effectData[SubstanceIDs.fentanyl] = SubstanceEffectData(
            substanceID: SubstanceIDs.fentanyl,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 40, max: 70),
                remSuppression: PercentageRange(min: 50, max: 80),
                deepSleepImpact: PercentageRange(min: 30, max: 60),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Severe insomnia in withdrawal"],
                recoveryNights: 14,
                notes: "Extremely potent opioid. Same sleep suppression as other opioids."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .severe, description: "Severely slowed"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Severely impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .severe, description: "Nodding, unconsciousness possible")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 180),
                notes: "Rapid onset and offset. Multiple doses of naloxone may be required."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .veryRapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Extremely rapid tolerance development."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Rapid onset severe withdrawal", "All opioid withdrawal symptoms"],
                    withdrawalOnset: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Rapid opioid receptor changes", "Severe dependence"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 5,
                    neurochemicalRecoveryWeeks: 26,
                    fullRecoveryMonths: 12
                ),
                chronicUseWarnings: [
                    "LEADING CAUSE OF OVERDOSE DEATHS",
                    "Active in MICROGRAMS",
                    "Multiple naloxone doses often required"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 2, maxMinutes: 15, typicalMinutes: 5),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation"],
                comedownSymptoms: ["Rapid onset withdrawal possible", "Fatigue"],
                comedownOnset: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .micrograms,
            typicalDoseRange: nil
        )

        // MARK: - PCP
        effectData[SubstanceIDs.pcp] = SubstanceEffectData(
            substanceID: SubstanceIDs.pcp,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 50, max: 90),
                remSuppression: PercentageRange(min: 40, max: 70),
                deepSleepImpact: PercentageRange(min: 40, max: 70),
                onsetDelayMinutes: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480),
                totalSleepReduction: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 480),
                reboundEffects: ["Extended recovery sleep needed", "Sleep disruption for days"],
                recoveryNights: 5,
                notes: "Very long duration (4-8+ hours). Sleep often impossible during effects."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Judgment", impairmentLevel: .severe, description: "Severely impaired, dangerous behavior"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Uncoordinated, may feel invincible"),
                    CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .severe, description: "Unpredictable, aggressive behavior")
                ],
                crashOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                crashDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                fogDuration: TimeRange(minMinutes: 2880, maxMinutes: 10080, typicalMinutes: 5760),
                notes: "Effects extremely unpredictable. Residual confusion for days."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Ketamine", "Other dissociatives"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Depression", "Cravings", "Memory problems", "Anxiety"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [
                    "Persistent cognitive deficits",
                    "Psychosis risk",
                    "Memory impairment"
                ],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 8,
                    fullRecoveryMonths: 6
                ),
                chronicUseWarnings: [
                    "Psychosis that can persist for weeks",
                    "Violent/unpredictable behavior",
                    "Severe cognitive impairment"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                cardiovascularStressPeak: TimeRange(minMinutes: 15, maxMinutes: 120, typicalMinutes: 60),
                temperatureRisks: ["Hyperthermia possible", "May not perceive injuries"],
                hydrationConcerns: ["May forget to hydrate"],
                comedownSymptoms: ["Extended confusion", "Depression", "Fatigue"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - Clonazolam
        effectData[SubstanceIDs.clonazolam] = SubstanceEffectData(
            substanceID: SubstanceIDs.clonazolam,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 50),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                reboundEffects: ["SEVERE rebound insomnia", "Rapid dependence"],
                recoveryNights: 21,
                notes: "Extremely potent designer benzo. Severe rebound possible after even short use."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .severe, description: "Complete blackouts common"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Severely impaired"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .severe, description: "Extreme disinhibition")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                notes: "BLACKOUTS NEARLY GUARANTEED. Active at microgram doses."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .veryRapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All benzodiazepines"],
                    notes: "Extremely rapid tolerance development."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Seizures", "Psychosis", "Severe rebound anxiety", "Death possible"],
                    withdrawalOnset: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 60480, typicalMinutes: 30240),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Severe GABA downregulation", "Cognitive impairment"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 14,
                    neurochemicalRecoveryWeeks: 52,
                    fullRecoveryMonths: 24
                ),
                chronicUseWarnings: [
                    "DEPENDENCE CAN DEVELOP IN DAYS",
                    "NEVER stop abruptly - seizures and death possible",
                    "Active at MICROGRAM doses"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Severe rebound anxiety", "Insomnia", "Tremors"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440)
            ),
            defaultDoseUnit: .micrograms,
            typicalDoseRange: DoseRange(
                threshold: 50,
                light: 75...150,
                common: 150...300,
                strong: 300...500,
                heavy: 500,
                unit: .micrograms
            )
        )

        // MARK: - Gabapentin
        effectData[SubstanceIDs.gabapentin] = SubstanceEffectData(
            substanceID: SubstanceIDs.gabapentin,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: -10, max: 20),
                remSuppression: PercentageRange(min: 5, max: 20),
                deepSleepImpact: PercentageRange(min: -15, max: 10),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                reboundEffects: ["Rebound insomnia with regular use"],
                recoveryNights: 5,
                notes: "Often prescribed for sleep. May increase deep sleep acutely."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Dizziness, unsteadiness"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .mild, description: "Mild impairment")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240),
                notes: "Effects increase at higher doses."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Pregabalin"],
                    notes: "Tolerance develops with regular high-dose use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Anxiety", "Insomnia", "Nausea", "Sweating", "Seizures (rare)"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Calcium channel effects"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 5,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 2
                ),
                chronicUseWarnings: [
                    "FDA warning about respiratory depression with opioids",
                    "Physical dependence possible",
                    "Taper recommended when discontinuing"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Mild fatigue"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 100,
                light: 300...600,
                common: 600...1200,
                strong: 1200...2400,
                heavy: 2400,
                unit: .milligrams
            )
        )

        // MARK: - Pregabalin
        effectData[SubstanceIDs.pregabalin] = SubstanceEffectData(
            substanceID: SubstanceIDs.pregabalin,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: -15, max: 20),
                remSuppression: PercentageRange(min: 5, max: 25),
                deepSleepImpact: PercentageRange(min: -20, max: 10),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 10),
                reboundEffects: ["Severe rebound insomnia"],
                recoveryNights: 7,
                notes: "More potent than gabapentin. Higher abuse potential."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Dizziness, ataxia"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Cognitive slowing"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .mild, description: "Mild impairment")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Schedule V controlled substance. Higher euphoric potential than gabapentin."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Gabapentin"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Anxiety", "Insomnia", "Nausea", "Headache", "Seizures (rare)", "Sweating"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Calcium channel effects"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 6,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: [
                    "Schedule V - recognized abuse potential",
                    "FDA warning about respiratory depression with opioids",
                    "Taper required when discontinuing"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 90),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Mild fatigue", "Potential rebound anxiety"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 25,
                light: 75...150,
                common: 150...300,
                strong: 300...600,
                heavy: 600,
                unit: .milligrams
            )
        )

        // MARK: - Buprenorphine
        effectData[SubstanceIDs.buprenorphine] = SubstanceEffectData(
            substanceID: SubstanceIDs.buprenorphine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 40),
                remSuppression: PercentageRange(min: 20, max: 50),
                deepSleepImpact: PercentageRange(min: 10, max: 35),
                onsetDelayMinutes: TimeRange(minMinutes: -15, maxMinutes: 15, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Prolonged withdrawal insomnia due to long half-life"],
                recoveryNights: 21,
                notes: "Long half-life means stable blood levels. Sleep effects less variable than short-acting opioids."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed responses"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Mild impairment")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Ceiling effect means more predictable impairment than full agonists."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Partial agonist with ceiling effect. Used for maintenance therapy."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Prolonged mild-moderate opioid withdrawal symptoms"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 43200, typicalMinutes: 21600),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Opioid receptor changes", "Generally safer than full agonists"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 14,
                    neurochemicalRecoveryWeeks: 16,
                    fullRecoveryMonths: 6
                ),
                chronicUseWarnings: [
                    "Ceiling effect provides some overdose protection",
                    "Still dangerous with benzodiazepines",
                    "Long tapering required"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation possible"],
                comedownSymptoms: ["Gradual due to long half-life"],
                comedownOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                comedownDuration: TimeRange(minMinutes: 720, maxMinutes: 2880, typicalMinutes: 1440)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 0.5,
                light: 1...2,
                common: 2...8,
                strong: 8...16,
                heavy: 16,
                unit: .milligrams
            )
        )

        // MARK: - Lorazepam
        effectData[SubstanceIDs.lorazepam] = SubstanceEffectData(
            substanceID: SubstanceIDs.lorazepam,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 35),
                remSuppression: PercentageRange(min: 20, max: 40),
                deepSleepImpact: PercentageRange(min: 15, max: 35),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                reboundEffects: ["Rebound insomnia", "Rebound anxiety"],
                recoveryNights: 10,
                notes: "Intermediate-acting benzo. Less next-day impairment than diazepam."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 300, maxMinutes: 540, typicalMinutes: 420),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .significant, description: "Amnesia common"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 300, maxMinutes: 600, typicalMinutes: 420),
                notes: "No active metabolites - preferred in liver impairment."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All benzodiazepines", "Alcohol"],
                    notes: "Same tolerance profile as other benzos."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Anxiety", "Insomnia", "Tremors", "Seizures", "Psychosis"],
                    withdrawalOnset: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 10080, maxMinutes: 30240, typicalMinutes: 20160),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["GABA receptor changes"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 24,
                    fullRecoveryMonths: 12
                ),
                chronicUseWarnings: ["Same as other benzodiazepines"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Rebound anxiety", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 0.25,
                light: 0.5...1,
                common: 1...2,
                strong: 2...4,
                heavy: 4,
                unit: .milligrams
            )
        )

        // MARK: - Codeine
        effectData[SubstanceIDs.codeine] = SubstanceEffectData(
            substanceID: SubstanceIDs.codeine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 40),
                remSuppression: PercentageRange(min: 20, max: 45),
                deepSleepImpact: PercentageRange(min: 10, max: 30),
                onsetDelayMinutes: TimeRange(minMinutes: -20, maxMinutes: 10, typicalMinutes: -10),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 45, typicalMinutes: 20),
                reboundEffects: ["Same as other opioids"],
                recoveryNights: 7,
                notes: "Weak opioid. Prodrug converted to morphine by CYP2D6."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Mildly impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .mild, description: "May impair focus")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                notes: "CYP2D6 ultra-rapid metabolizers may experience stronger effects."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All opioids"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Mild opioid withdrawal symptoms"],
                    withdrawalOnset: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Opioid receptor effects"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 5,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 2
                ),
                chronicUseWarnings: ["Dependence possible", "Gateway to stronger opioids"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation possible"],
                comedownSymptoms: ["Mild fatigue"],
                comedownOnset: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 15,
                light: 30...60,
                common: 60...120,
                strong: 120...200,
                heavy: 200,
                unit: .milligrams
            )
        )

        // MARK: - Tramadol
        effectData[SubstanceIDs.tramadol] = SubstanceEffectData(
            substanceID: SubstanceIDs.tramadol,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 45),
                remSuppression: PercentageRange(min: 25, max: 50),
                deepSleepImpact: PercentageRange(min: 15, max: 40),
                onsetDelayMinutes: TimeRange(minMinutes: -20, maxMinutes: 20, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["REM rebound", "Insomnia during withdrawal"],
                recoveryNights: 10,
                notes: "Opioid + SNRI effects. Unique withdrawal profile."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                affectedDomains: [
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Impaired"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "May impair focus")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                notes: "SNRI activity adds antidepressant-like effects but also withdrawal complexity."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Opioids"],
                    notes: "Tolerance develops to both opioid and SNRI effects."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Opioid + SSRI withdrawal symptoms", "Flu-like symptoms", "Anxiety", "Brain zaps"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Opioid + serotonin effects", "Seizure threshold lowering"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 8,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: [
                    "SEROTONIN SYNDROME RISK with other serotonergics",
                    "LOWERS SEIZURE THRESHOLD",
                    "More complex withdrawal than pure opioids"
                ]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: ["Constipation", "Nausea common"],
                comedownSymptoms: ["Fatigue", "Nausea"],
                comedownOnset: TimeRange(minMinutes: 300, maxMinutes: 540, typicalMinutes: 420),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 25,
                light: 50...100,
                common: 100...200,
                strong: 200...300,
                heavy: 300,
                unit: .milligrams
            )
        )

        // MARK: - Clonazepam
        effectData[SubstanceIDs.clonazepam] = SubstanceEffectData(
            substanceID: SubstanceIDs.clonazepam,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 15, max: 35),
                deepSleepImpact: PercentageRange(min: 10, max: 30),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                reboundEffects: ["Rebound insomnia", "Rebound anxiety"],
                recoveryNights: 14,
                notes: "Long-acting benzodiazepine. Often used for seizure disorders."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .moderate, description: "Memory impairment"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired coordination"),
                    CognitiveDomain(name: "Reaction Time", impairmentLevel: .moderate, description: "Slowed responses")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 540),
                notes: "Longer half-life means more consistent effect but slower clearance."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["All benzodiazepines", "Alcohol"],
                    notes: "Same tolerance profile as other benzos."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Same as other benzodiazepines"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 43200, typicalMinutes: 28800),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["GABA receptor changes"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 10,
                    neurochemicalRecoveryWeeks: 36,
                    fullRecoveryMonths: 18
                ),
                chronicUseWarnings: ["Same as other benzodiazepines", "Very slow taper required"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Gradual rebound anxiety"],
                comedownOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                comedownDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 0.125,
                light: 0.25...0.5,
                common: 0.5...1.0,
                strong: 1.0...2.0,
                heavy: 2.0,
                unit: .milligrams
            )
        )

        // MARK: - CBD
        effectData[SubstanceIDs.cbd] = SubstanceEffectData(
            substanceID: SubstanceIDs.cbd,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: -10, max: 5),
                remSuppression: PercentageRange(min: 0, max: 5),
                deepSleepImpact: PercentageRange(min: -10, max: 0),
                onsetDelayMinutes: TimeRange(minMinutes: -15, maxMinutes: 15, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                reboundEffects: [],
                recoveryNights: 0,
                notes: "CBD may slightly improve sleep quality for some users. Non-intoxicating."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                affectedDomains: [
                    CognitiveDomain(name: "Alertness", impairmentLevel: .mild, description: "May cause mild drowsiness at high doses")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: nil,
                notes: "Minimal cognitive impairment. May reduce anxiety-related impairment."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .none,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: [],
                    notes: "No significant tolerance develops."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 0, neurochemicalRecoveryWeeks: 0, fullRecoveryMonths: 0),
                chronicUseWarnings: ["May interact with other medications via CYP enzymes"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: [],
                comedownOnset: nil,
                comedownDuration: nil
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...25,
                common: 25...50,
                strong: 50...100,
                heavy: 150,
                unit: .milligrams
            )
        )

        // MARK: - Hashish
        effectData[SubstanceIDs.hashish] = SubstanceEffectData(
            substanceID: SubstanceIDs.hashish,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 35),
                remSuppression: PercentageRange(min: 25, max: 50),
                deepSleepImpact: PercentageRange(min: 10, max: 30),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 0, typicalMinutes: -15),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["REM rebound with vivid dreams", "Sleep onset difficulty"],
                recoveryNights: 7,
                notes: "Higher potency than flower—more pronounced sleep effects and rebound."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 200),
                affectedDomains: [
                    CognitiveDomain(name: "Short-term Memory", impairmentLevel: .significant, description: "Significant memory impairment due to higher THC"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .moderate, description: "Difficulty maintaining focus"),
                    CognitiveDomain(name: "Processing Speed", impairmentLevel: .moderate, description: "Slowed cognitive processing"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .moderate, description: "Impaired coordination")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                notes: "Stronger effects than flower due to concentration. More likely to cause anxiety."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["THC", "Cannabis flower", "Concentrates"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Irritability", "Sleep difficulties", "Decreased appetite", "Anxiety"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["CB1 receptor downregulation with chronic use"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 2
                ),
                chronicUseWarnings: ["Higher potency increases cannabis use disorder risk"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                cardiovascularStressPeak: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 20),
                temperatureRisks: [],
                hydrationConcerns: ["Dry mouth common"],
                comedownSymptoms: ["Fatigue", "Increased appetite", "Brain fog"],
                comedownOnset: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 25,
                light: 50...100,
                common: 100...200,
                strong: 200...400,
                heavy: 500,
                unit: .milligrams
            )
        )

        // MARK: - Synthetic Cannabinoids
        effectData[SubstanceIDs.syntheticCannabinoids] = SubstanceEffectData(
            substanceID: SubstanceIDs.syntheticCannabinoids,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 80),
                remSuppression: PercentageRange(min: 40, max: 90),
                deepSleepImpact: PercentageRange(min: 30, max: 70),
                onsetDelayMinutes: TimeRange(minMinutes: -60, maxMinutes: 60, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: 60, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Severe insomnia", "Nightmares", "Night sweats"],
                recoveryNights: 21,
                notes: "UNPREDICTABLE. Full agonism causes severe sleep disruption. Effects vary by compound."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 60, maxMinutes: 480, typicalMinutes: 180),
                affectedDomains: [
                    CognitiveDomain(name: "Memory", impairmentLevel: .severe, description: "Complete memory blackouts possible"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .severe, description: "Severely impaired decision-making"),
                    CognitiveDomain(name: "Coordination", impairmentLevel: .severe, description: "Loss of motor control"),
                    CognitiveDomain(name: "Reality Testing", impairmentLevel: .severe, description: "Psychotic symptoms possible")
                ],
                crashOnset: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                crashDuration: TimeRange(minMinutes: 180, maxMinutes: 720, typicalMinutes: 360),
                fogDuration: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                notes: "EXTREME DANGER. Unpredictable effects. Psychosis, seizures common. NOT like cannabis."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Other synthetic cannabinoids"],
                    notes: "Rapid tolerance with severe withdrawal."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .high,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .severe,
                    withdrawalSymptoms: ["Severe anxiety", "Psychosis", "Seizures", "Nausea/vomiting", "Insomnia", "Tremors"],
                    withdrawalOnset: TimeRange(minMinutes: 360, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["Seizures", "Stroke", "Permanent cognitive damage reported", "Psychosis"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 14,
                    neurochemicalRecoveryWeeks: 12,
                    fullRecoveryMonths: 6
                ),
                chronicUseWarnings: ["Fatalities reported", "Permanent damage possible", "Severe withdrawal"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                cardiovascularStressPeak: TimeRange(minMinutes: 5, maxMinutes: 60, typicalMinutes: 20),
                temperatureRisks: ["Hyperthermia possible"],
                hydrationConcerns: ["Severe dehydration risk"],
                comedownSymptoms: ["Severe anxiety", "Paranoia", "Depression", "Physical pain"],
                comedownOnset: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                comedownDuration: TimeRange(minMinutes: 240, maxMinutes: 1440, typicalMinutes: 480)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - THC Concentrates
        effectData[SubstanceIDs.thcConcentrates] = SubstanceEffectData(
            substanceID: SubstanceIDs.thcConcentrates,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 45),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 15, max: 35),
                onsetDelayMinutes: TimeRange(minMinutes: -45, maxMinutes: 0, typicalMinutes: -20),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 90, typicalMinutes: 45),
                reboundEffects: ["Significant REM rebound", "Vivid dreams/nightmares", "Sleep onset difficulty"],
                recoveryNights: 10,
                notes: "60-90% THC. Much stronger sleep disruption than flower. Rapid tolerance development."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 90, maxMinutes: 300, typicalMinutes: 150),
                affectedDomains: [
                    CognitiveDomain(name: "Short-term Memory", impairmentLevel: .severe, description: "Profound memory impairment at high doses"),
                    CognitiveDomain(name: "Attention", impairmentLevel: .significant, description: "Significant attention deficits"),
                    CognitiveDomain(name: "Processing Speed", impairmentLevel: .moderate, description: "Slowed cognition"),
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Impaired coordination")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Very high potency. Higher anxiety and psychosis risk. Rapid tolerance."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["THC", "Cannabis flower", "Hashish"],
                    notes: "Very rapid tolerance development. May need flower tolerance breaks."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Significant irritability", "Sleep difficulties", "Decreased appetite", "Anxiety", "Restlessness"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160),
                    withdrawalDuration: TimeRange(minMinutes: 10080, maxMinutes: 30240, typicalMinutes: 20160),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["More pronounced CB1 downregulation", "Higher cannabis use disorder risk"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 10,
                    neurochemicalRecoveryWeeks: 6,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["Higher CUD risk than flower", "Pronounced withdrawal", "Cannabinoid hyperemesis syndrome risk"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 5, maxMinutes: 20, typicalMinutes: 10),
                cardiovascularStressPeak: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                temperatureRisks: [],
                hydrationConcerns: ["Dry mouth", "Coughing from vapor"],
                comedownSymptoms: ["Fatigue", "Brain fog", "Hunger", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...25,
                common: 25...50,
                strong: 50...100,
                heavy: 150,
                unit: .milligrams
            )
        )

        // MARK: - MDA
        effectData[SubstanceIDs.mda] = SubstanceEffectData(
            substanceID: SubstanceIDs.mda,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 50, max: 80),
                remSuppression: PercentageRange(min: 60, max: 90),
                deepSleepImpact: PercentageRange(min: 40, max: 70),
                onsetDelayMinutes: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                totalSleepReduction: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                reboundEffects: ["Severe insomnia for 1-2 nights", "Disrupted sleep architecture for days"],
                recoveryNights: 5,
                notes: "MORE NEUROTOXIC than MDMA. Longer duration means more sleep disruption."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Memory", impairmentLevel: .significant, description: "Memory impairment during and after"),
                    CognitiveDomain(name: "Verbal Fluency", impairmentLevel: .moderate, description: "Word-finding difficulties"),
                    CognitiveDomain(name: "Processing Speed", impairmentLevel: .moderate, description: "Slowed cognition")
                ],
                crashOnset: TimeRange(minMinutes: 360, maxMinutes: 540, typicalMinutes: 420),
                crashDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                fogDuration: TimeRange(minMinutes: 2880, maxMinutes: 7200, typicalMinutes: 4320),
                notes: "More psychedelic than MDMA. Longer 'Tuesday blues'. Greater neurotoxicity."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["MDMA", "Serotonin releasers"],
                    notes: "Same tolerance pattern as MDMA. Cross-tolerant."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Depression", "Anxiety", "Fatigue", "Anhedonia"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["More neurotoxic than MDMA", "Serotonin system damage with repeated use"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 5,
                    neurochemicalRecoveryWeeks: 8,
                    fullRecoveryMonths: 4
                ),
                chronicUseWarnings: ["Greater neurotoxicity than MDMA", "Wait 3+ months between uses"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                temperatureRisks: ["Hyperthermia risk—more pronounced than MDMA"],
                hydrationConcerns: ["Dehydration risk", "Hyponatremia if over-hydrating"],
                comedownSymptoms: ["Depression", "Fatigue", "Jaw tension", "Body aches"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 540, typicalMinutes: 420),
                comedownDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 30,
                light: 50...80,
                common: 80...120,
                strong: 120...160,
                heavy: 180,
                unit: .milligrams
            )
        )

        // MARK: - 6-APB
        effectData[SubstanceIDs.sixApb] = SubstanceEffectData(
            substanceID: SubstanceIDs.sixApb,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 50, max: 85),
                remSuppression: PercentageRange(min: 60, max: 95),
                deepSleepImpact: PercentageRange(min: 45, max: 75),
                onsetDelayMinutes: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                totalSleepReduction: TimeRange(minMinutes: 300, maxMinutes: 540, typicalMinutes: 420),
                reboundEffects: ["Severe insomnia", "Sleep impossible for 8+ hours after dose"],
                recoveryNights: 4,
                notes: "Very long duration (6-10 hours). May be impossible to sleep for 12+ hours after dosing."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 540),
                affectedDomains: [
                    CognitiveDomain(name: "Memory", impairmentLevel: .moderate, description: "Memory impairment during experience"),
                    CognitiveDomain(name: "Time Perception", impairmentLevel: .significant, description: "Distorted time sense"),
                    CognitiveDomain(name: "Motor Control", impairmentLevel: .moderate, description: "Impaired fine motor control")
                ],
                crashOnset: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600),
                crashDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880),
                fogDuration: TimeRange(minMinutes: 2880, maxMinutes: 5760, typicalMinutes: 4320),
                notes: "Long-acting empathogen. Extended comedown period."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["MDMA", "MDA", "Other empathogens"],
                    notes: "Cross-tolerance with MDMA and related compounds."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Depression", "Fatigue", "Anhedonia", "Anxiety"],
                    withdrawalOnset: TimeRange(minMinutes: 1080, maxMinutes: 1800, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Potential serotonergic neurotoxicity—less researched than MDMA"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 4,
                    neurochemicalRecoveryWeeks: 6,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["Limited research on long-term effects", "Wait 2-3 months between uses"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 210),
                cardiovascularStressPeak: TimeRange(minMinutes: 90, maxMinutes: 240, typicalMinutes: 150),
                temperatureRisks: ["Hyperthermia risk over extended duration"],
                hydrationConcerns: ["Extended dehydration risk", "Sustained stimulation"],
                comedownSymptoms: ["Depression", "Fatigue", "Muscle tension", "Headache"],
                comedownOnset: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600),
                comedownDuration: TimeRange(minMinutes: 1440, maxMinutes: 4320, typicalMinutes: 2880)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 30,
                light: 50...80,
                common: 80...120,
                strong: 120...150,
                heavy: 175,
                unit: .milligrams
            )
        )

        // MARK: - DXM
        effectData[SubstanceIDs.dxm] = SubstanceEffectData(
            substanceID: SubstanceIDs.dxm,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 70),
                remSuppression: PercentageRange(min: 40, max: 80),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                totalSleepReduction: TimeRange(minMinutes: 60, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Disrupted sleep patterns", "Vivid dreams"],
                recoveryNights: 3,
                notes: "Dose-dependent. Higher 'plateaus' cause more sleep disruption."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 600, typicalMinutes: 420),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "'Robo-walk' - severely impaired movement"),
                    CognitiveDomain(name: "Memory", impairmentLevel: .significant, description: "Memory blackouts at high doses"),
                    CognitiveDomain(name: "Speech", impairmentLevel: .significant, description: "Slurred speech"),
                    CognitiveDomain(name: "Time Perception", impairmentLevel: .severe, description: "Severe time distortion")
                ],
                crashOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                crashDuration: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                fogDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                notes: "Dose-dependent plateaus. 'Afterglow' period next day. Check for active ingredients."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Ketamine", "Other NMDA antagonists"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Dysphoria", "Cravings", "Insomnia", "Cognitive fog"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 14400, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["NMDA antagonism effects", "Serotonin effects"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 2,
                    fullRecoveryMonths: 1
                ),
                chronicUseWarnings: ["Serotonin syndrome risk with other meds", "Check product ingredients", "Week per plateau rule"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                temperatureRisks: ["Hyperthermia at high doses"],
                hydrationConcerns: ["Nausea common", "Vomiting possible"],
                comedownSymptoms: ["Fatigue", "Cognitive fog", "Diarrhea (from additives)", "Nausea"],
                comedownOnset: TimeRange(minMinutes: 300, maxMinutes: 540, typicalMinutes: 420),
                comedownDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 75,
                light: 100...200,
                common: 200...400,
                strong: 400...700,
                heavy: 900,
                unit: .milligrams
            )
        )

        // MARK: - MXE
        effectData[SubstanceIDs.mxe] = SubstanceEffectData(
            substanceID: SubstanceIDs.mxe,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 40, max: 70),
                remSuppression: PercentageRange(min: 50, max: 80),
                deepSleepImpact: PercentageRange(min: 30, max: 60),
                onsetDelayMinutes: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                totalSleepReduction: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Sleep disruption", "Unusual dreams"],
                recoveryNights: 3,
                notes: "Longer duration than ketamine (3-5 hours). Sleep disruption extends accordingly."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Coordination", impairmentLevel: .severe, description: "Severe impairment, falls common"),
                    CognitiveDomain(name: "Spatial Awareness", impairmentLevel: .severe, description: "Complete loss of spatial sense at high doses"),
                    CognitiveDomain(name: "Memory", impairmentLevel: .significant, description: "Memory holes"),
                    CognitiveDomain(name: "Speech", impairmentLevel: .significant, description: "Slurred, confused speech")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 540),
                notes: "More potent than ketamine. Longer duration. Anti-depressant aftereffects reported."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Ketamine", "PCP", "DXM"],
                    notes: "Cross-tolerance with other dissociatives."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Cravings", "Anhedonia", "Cognitive difficulties"],
                    withdrawalOnset: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["NMDA antagonism", "Potential for Olney's lesions with heavy use"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 2,
                    neurochemicalRecoveryWeeks: 2,
                    fullRecoveryMonths: 1
                ),
                chronicUseWarnings: ["Bladder toxicity possible", "Mania reported", "Limited research"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 45, maxMinutes: 120, typicalMinutes: 75),
                cardiovascularStressPeak: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Residual dissociation", "Fatigue"],
                comedownOnset: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...25,
                common: 25...50,
                strong: 50...100,
                heavy: 125,
                unit: .milligrams
            )
        )

        // MARK: - Ayahuasca
        effectData[SubstanceIDs.ayahuasca] = SubstanceEffectData(
            substanceID: SubstanceIDs.ayahuasca,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 40, max: 70),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                totalSleepReduction: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Vivid dreams common", "Integration dreams"],
                recoveryNights: 2,
                notes: "Duration 4-8 hours. Sleep often possible after effects subside. Vivid dreams common."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 600, typicalMinutes: 420),
                affectedDomains: [
                    CognitiveDomain(name: "Reality Testing", impairmentLevel: .severe, description: "Complete alteration of perception"),
                    CognitiveDomain(name: "Time Perception", impairmentLevel: .severe, description: "Time ceases to have normal meaning"),
                    CognitiveDomain(name: "Motor Control", impairmentLevel: .moderate, description: "Impaired but usually functional"),
                    CognitiveDomain(name: "Verbal Ability", impairmentLevel: .moderate, description: "Difficulty communicating")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                notes: "Contains DMT + MAOIs. MAOI effects persist 24+ hours. Integration period follows."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .slow,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["DMT", "LSD", "Psilocybin"],
                    notes: "Rapid acute tolerance. Cross-tolerance with other psychedelics."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 1, neurochemicalRecoveryWeeks: 1, fullRecoveryMonths: 0),
                chronicUseWarnings: ["MAOI diet restrictions critical", "No serotonergics for 24h", "Set and setting crucial"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 150, typicalMinutes: 100),
                temperatureRisks: [],
                hydrationConcerns: ["Purging (vomiting) common", "Dehydration from purging"],
                comedownSymptoms: ["Fatigue", "Emotional sensitivity", "Integration period"],
                comedownOnset: TimeRange(minMinutes: 300, maxMinutes: 480, typicalMinutes: 360),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - Mescaline
        effectData[SubstanceIDs.mescaline] = SubstanceEffectData(
            substanceID: SubstanceIDs.mescaline,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 50, max: 80),
                remSuppression: PercentageRange(min: 50, max: 80),
                deepSleepImpact: PercentageRange(min: 40, max: 70),
                onsetDelayMinutes: TimeRange(minMinutes: 600, maxMinutes: 900, typicalMinutes: 720),
                totalSleepReduction: TimeRange(minMinutes: 300, maxMinutes: 540, typicalMinutes: 420),
                reboundEffects: ["Difficulty sleeping for 12+ hours", "Vivid dreams after"],
                recoveryNights: 2,
                notes: "Very long duration (8-14 hours). Sleep impossible during experience."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 480, maxMinutes: 840, typicalMinutes: 660),
                affectedDomains: [
                    CognitiveDomain(name: "Visual Processing", impairmentLevel: .severe, description: "Intense visual alterations"),
                    CognitiveDomain(name: "Time Perception", impairmentLevel: .severe, description: "Profound time distortion"),
                    CognitiveDomain(name: "Emotional Processing", impairmentLevel: .significant, description: "Heightened emotions"),
                    CognitiveDomain(name: "Abstract Thinking", impairmentLevel: .moderate, description: "Altered thought patterns")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                notes: "Very long duration. Gentle, 'earthy' character. Nausea common at onset."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["LSD", "Psilocybin", "Other psychedelics"],
                    notes: "Rapid acute tolerance. Wait 1-2 weeks between uses."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 1, neurochemicalRecoveryWeeks: 1, fullRecoveryMonths: 0),
                chronicUseWarnings: ["Long duration requires planning", "Nausea management important"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                cardiovascularStressPeak: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                temperatureRisks: [],
                hydrationConcerns: ["Nausea and vomiting common early", "Stay hydrated"],
                comedownSymptoms: ["Fatigue", "Gentle decline", "Introspection"],
                comedownOnset: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 50,
                light: 100...200,
                common: 200...300,
                strong: 300...500,
                heavy: 600,
                unit: .milligrams
            )
        )

        // MARK: - 2C-B
        effectData[SubstanceIDs.twoCB] = SubstanceEffectData(
            substanceID: SubstanceIDs.twoCB,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 60),
                remSuppression: PercentageRange(min: 30, max: 60),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: 240, maxMinutes: 420, typicalMinutes: 300),
                totalSleepReduction: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Mild difficulty falling asleep"],
                recoveryNights: 1,
                notes: "Shorter duration than other psychedelics (4-6 hours). Sleep usually possible after."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 240, maxMinutes: 420, typicalMinutes: 330),
                affectedDomains: [
                    CognitiveDomain(name: "Visual Processing", impairmentLevel: .moderate, description: "Visual enhancements and distortions"),
                    CognitiveDomain(name: "Tactile Perception", impairmentLevel: .moderate, description: "Enhanced body sensations"),
                    CognitiveDomain(name: "Emotional Processing", impairmentLevel: .moderate, description: "Enhanced emotional awareness")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                notes: "Often described as 'manageable' psychedelic. Empathogenic at lower doses."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Other phenethylamines", "LSD", "Psilocybin"],
                    notes: "Rapid acute tolerance. Wait 1-2 weeks."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 1, neurochemicalRecoveryWeeks: 1, fullRecoveryMonths: 0),
                chronicUseWarnings: ["Dose-response curve is steep", "Small dose changes = big effect changes"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 150, typicalMinutes: 90),
                cardiovascularStressPeak: TimeRange(minMinutes: 45, maxMinutes: 120, typicalMinutes: 75),
                temperatureRisks: [],
                hydrationConcerns: ["Nausea at onset common"],
                comedownSymptoms: ["Mild fatigue", "Gentle return to baseline"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300),
                comedownDuration: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...15,
                common: 15...25,
                strong: 25...35,
                heavy: 45,
                unit: .milligrams
            )
        )

        // MARK: - Amyl Nitrite (Poppers)
        effectData[SubstanceIDs.amylNitrite] = SubstanceEffectData(
            substanceID: SubstanceIDs.amylNitrite,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 5, max: 20),
                remSuppression: PercentageRange(min: 0, max: 10),
                deepSleepImpact: PercentageRange(min: 0, max: 10),
                onsetDelayMinutes: TimeRange(minMinutes: 0, maxMinutes: 15, typicalMinutes: 5),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 10),
                reboundEffects: ["Headache may interfere with sleep"],
                recoveryNights: 0,
                notes: "Very short duration (30 seconds to 5 minutes). Minimal direct sleep impact."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 3),
                affectedDomains: [
                    CognitiveDomain(name: "Coordination", impairmentLevel: .moderate, description: "Brief loss of coordination"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .mild, description: "Brief impairment"),
                    CognitiveDomain(name: "Blood Pressure", impairmentLevel: .significant, description: "Rapid drop in blood pressure")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                notes: "Very brief effects. Headache common. NEVER combine with PDE5 inhibitors (Viagra etc.)."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .slow,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Other nitrites"],
                    notes: "Rapid acute tolerance develops within minutes."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 1, neurochemicalRecoveryWeeks: 1, fullRecoveryMonths: 0),
                chronicUseWarnings: ["Eye damage possible (maculopathy)", "Methemoglobinemia risk with heavy use"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 0, maxMinutes: 2, typicalMinutes: 1),
                cardiovascularStressPeak: TimeRange(minMinutes: 0, maxMinutes: 2, typicalMinutes: 1),
                temperatureRisks: ["Flushing and warmth sensation"],
                hydrationConcerns: [],
                comedownSymptoms: ["Headache", "Dizziness"],
                comedownOnset: TimeRange(minMinutes: 2, maxMinutes: 10, typicalMinutes: 5),
                comedownDuration: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30)
            ),
            defaultDoseUnit: .hits,
            typicalDoseRange: nil
        )

        // MARK: - GBL
        effectData[SubstanceIDs.gbl] = SubstanceEffectData(
            substanceID: SubstanceIDs.gbl,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 30, max: 60),
                remSuppression: PercentageRange(min: 40, max: 70),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: 30, typicalMinutes: 0),
                totalSleepReduction: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                reboundEffects: ["Early awakening", "Sleep fragmentation with repeated doses"],
                recoveryNights: 3,
                notes: "Converts to GHB. Faster onset than GHB. Same sleep disruption patterns."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 90, maxMinutes: 240, typicalMinutes: 150),
                affectedDomains: [
                    CognitiveDomain(name: "Motor Control", impairmentLevel: .severe, description: "Severe impairment, falls common"),
                    CognitiveDomain(name: "Memory", impairmentLevel: .severe, description: "Blackouts common"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .severe, description: "Severely impaired decision-making"),
                    CognitiveDomain(name: "Consciousness", impairmentLevel: .severe, description: "Sudden unconsciousness possible")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 180),
                notes: "EXTREME DANGER with alcohol. Converts to GHB in body. Faster, more caustic than GHB."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["GHB", "Alcohol", "Benzodiazepines"],
                    notes: "Same tolerance/dependence profile as GHB."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .lifeThreatening,
                    withdrawalSymptoms: ["Seizures", "Delirium", "Psychosis", "Tremors", "Anxiety", "Insomnia"],
                    withdrawalOnset: TimeRange(minMinutes: 60, maxMinutes: 360, typicalMinutes: 180),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["GABA-B receptor changes", "Severe rebound excitability"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 14,
                    neurochemicalRecoveryWeeks: 8,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["Severe physical dependence develops rapidly", "Withdrawal can be fatal"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 40),
                cardiovascularStressPeak: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                temperatureRisks: [],
                hydrationConcerns: ["May cause nausea"],
                comedownSymptoms: ["Rebound anxiety", "Sleep disruption"],
                comedownOnset: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
            ),
            defaultDoseUnit: .milliliters,
            typicalDoseRange: DoseRange(
                threshold: 0.3,
                light: 0.5...0.8,
                common: 0.8...1.5,
                strong: 1.5...2.5,
                heavy: 3.0,
                unit: .milliliters
            )
        )

        // MARK: - Modafinil
        effectData[SubstanceIDs.modafinil] = SubstanceEffectData(
            substanceID: SubstanceIDs.modafinil,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 50),
                remSuppression: PercentageRange(min: 10, max: 30),
                deepSleepImpact: PercentageRange(min: 15, max: 40),
                onsetDelayMinutes: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 300),
                totalSleepReduction: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                reboundEffects: ["Sleep rebound when stopping after regular use"],
                recoveryNights: 2,
                notes: "Long half-life (12-15 hours). Take early in day. Avoid afternoon dosing."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                affectedDomains: [
                    CognitiveDomain(name: "Alertness", impairmentLevel: .none, description: "Increased wakefulness"),
                    CognitiveDomain(name: "Focus", impairmentLevel: .none, description: "Improved sustained attention"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .none, description: "Slight improvement")
                ],
                crashOnset: TimeRange(minMinutes: 600, maxMinutes: 900, typicalMinutes: 720),
                crashDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                fogDuration: nil,
                notes: "Promotes wakefulness without classic stimulant effects. Mild crash compared to amphetamines."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .slow,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Armodafinil"],
                    notes: "Tolerance develops slowly if at all."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Fatigue", "Sleepiness", "Mild depression"],
                    withdrawalOnset: TimeRange(minMinutes: 2880, maxMinutes: 4320, typicalMinutes: 3600),
                    withdrawalDuration: TimeRange(minMinutes: 2880, maxMinutes: 7200, typicalMinutes: 4320),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 1, neurochemicalRecoveryWeeks: 1, fullRecoveryMonths: 0),
                chronicUseWarnings: ["May mask sleep deprivation", "Rare but serious skin reactions (SJS)"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                cardiovascularStressPeak: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                temperatureRisks: [],
                hydrationConcerns: ["May reduce appetite", "Headache if dehydrated"],
                comedownSymptoms: ["Fatigue", "Reduced motivation"],
                comedownOnset: TimeRange(minMinutes: 600, maxMinutes: 900, typicalMinutes: 720),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 50,
                light: 50...100,
                common: 100...200,
                strong: 200...400,
                heavy: 400,
                unit: .milligrams
            )
        )

        // MARK: - Methylphenidate (Ritalin)
        effectData[SubstanceIDs.methylphenidate] = SubstanceEffectData(
            substanceID: SubstanceIDs.methylphenidate,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 20, max: 50),
                remSuppression: PercentageRange(min: 15, max: 40),
                deepSleepImpact: PercentageRange(min: 15, max: 40),
                onsetDelayMinutes: TimeRange(minMinutes: 90, maxMinutes: 300, typicalMinutes: 180),
                totalSleepReduction: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                reboundEffects: ["Rebound fatigue", "Sleep onset difficulty"],
                recoveryNights: 2,
                notes: "Shorter half-life than amphetamines. Take early in day to minimize sleep impact."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                affectedDomains: [
                    CognitiveDomain(name: "Focus", impairmentLevel: .none, description: "Improved sustained attention"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .none, description: "May improve working memory"),
                    CognitiveDomain(name: "Processing Speed", impairmentLevel: .none, description: "Faster processing")
                ],
                crashOnset: TimeRange(minMinutes: 240, maxMinutes: 420, typicalMinutes: 300),
                crashDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180),
                fogDuration: nil,
                notes: "Dopamine and norepinephrine reuptake inhibitor. Therapeutic effects improve cognition."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .slow,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Amphetamines"],
                    notes: "Therapeutic tolerance develops slowly; euphoric tolerance faster."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .mild,
                    withdrawalSymptoms: ["Fatigue", "Depression", "Increased appetite", "Sleep changes"],
                    withdrawalOnset: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                    withdrawalDuration: TimeRange(minMinutes: 4320, maxMinutes: 10080, typicalMinutes: 7200),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Dopamine transporter changes with chronic use"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 2
                ),
                chronicUseWarnings: ["Cardiovascular monitoring recommended", "Growth concerns in children"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                temperatureRisks: [],
                hydrationConcerns: ["Reduced appetite", "May forget to eat/drink"],
                comedownSymptoms: ["Fatigue", "Irritability", "Hunger"],
                comedownOnset: TimeRange(minMinutes: 240, maxMinutes: 420, typicalMinutes: 300),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...20,
                common: 20...40,
                strong: 40...60,
                heavy: 80,
                unit: .milligrams
            )
        )

        // MARK: - Adderall (Mixed Amphetamine Salts)
        effectData[SubstanceIDs.adderall] = SubstanceEffectData(
            substanceID: SubstanceIDs.adderall,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 25, max: 60),
                remSuppression: PercentageRange(min: 20, max: 50),
                deepSleepImpact: PercentageRange(min: 20, max: 50),
                onsetDelayMinutes: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                totalSleepReduction: TimeRange(minMinutes: 90, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Rebound hypersomnia", "Fatigue"],
                recoveryNights: 3,
                notes: "Mixed amphetamine salts with longer duration than IR. Take early in day."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                affectedDomains: [
                    CognitiveDomain(name: "Focus", impairmentLevel: .none, description: "Significantly improved focus"),
                    CognitiveDomain(name: "Working Memory", impairmentLevel: .none, description: "Enhanced working memory"),
                    CognitiveDomain(name: "Motivation", impairmentLevel: .none, description: "Increased motivation")
                ],
                crashOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                crashDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300),
                fogDuration: nil,
                notes: "Therapeutic doses improve ADHD symptoms. Higher doses may cause jitteriness."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Methamphetamine", "Methylphenidate"],
                    notes: "Euphoric tolerance develops faster than therapeutic tolerance."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .moderate,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Fatigue", "Depression", "Increased appetite", "Anhedonia", "Sleep disturbance"],
                    withdrawalOnset: TimeRange(minMinutes: 1080, maxMinutes: 2160, typicalMinutes: 1440),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Dopamine system changes at high doses"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 5,
                    neurochemicalRecoveryWeeks: 6,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["Cardiovascular monitoring", "Potential for dependence if misused"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                cardiovascularStressPeak: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                temperatureRisks: [],
                hydrationConcerns: ["Appetite suppression", "Dehydration risk"],
                comedownSymptoms: ["Fatigue", "Irritability", "Hunger", "Depression"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 5,
                light: 10...20,
                common: 20...40,
                strong: 40...60,
                heavy: 80,
                unit: .milligrams
            )
        )

        // MARK: - Crack Cocaine
        effectData[SubstanceIDs.crackCocaine] = SubstanceEffectData(
            substanceID: SubstanceIDs.crackCocaine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 40, max: 80),
                remSuppression: PercentageRange(min: 35, max: 70),
                deepSleepImpact: PercentageRange(min: 30, max: 65),
                onsetDelayMinutes: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                totalSleepReduction: TimeRange(minMinutes: 60, maxMinutes: 300, typicalMinutes: 180),
                reboundEffects: ["Severe crash-induced sleep", "Nightmares"],
                recoveryNights: 5,
                notes: "Faster onset, shorter duration than powder cocaine. More compulsive redosing."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                affectedDomains: [
                    CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Severely impaired judgment"),
                    CognitiveDomain(name: "Impulse Control", impairmentLevel: .severe, description: "Compulsive redosing"),
                    CognitiveDomain(name: "Risk Assessment", impairmentLevel: .severe, description: "Disregard for consequences")
                ],
                crashOnset: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                crashDuration: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 240),
                fogDuration: TimeRange(minMinutes: 180, maxMinutes: 720, typicalMinutes: 360),
                notes: "Extremely short high (5-15 min) leads to compulsive use. Severe crash."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["Powder cocaine", "Other stimulants"],
                    notes: "Rapid tolerance develops within a binge session."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Severe cravings", "Depression", "Anhedonia", "Fatigue", "Irritability"],
                    withdrawalOnset: TimeRange(minMinutes: 60, maxMinutes: 360, typicalMinutes: 180),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 30240, typicalMinutes: 14400),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Dopamine system damage", "Reward circuit changes", "Cardiovascular damage"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 12,
                    fullRecoveryMonths: 6
                ),
                chronicUseWarnings: ["EXTREMELY ADDICTIVE", "Lung damage from smoking", "Cardiovascular damage"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                cardiovascularStressPeak: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 5),
                temperatureRisks: ["Hyperthermia with binging"],
                hydrationConcerns: ["Severe dehydration with binging"],
                comedownSymptoms: ["Severe depression", "Intense cravings", "Fatigue", "Paranoia"],
                comedownOnset: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 15),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 480, typicalMinutes: 240)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 10,
                light: 20...50,
                common: 50...100,
                strong: 100...200,
                heavy: 250,
                unit: .milligrams
            )
        )

        // MARK: - Zolpidem (Ambien)
        effectData[SubstanceIDs.zolpidem] = SubstanceEffectData(
            substanceID: SubstanceIDs.zolpidem,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 5, max: 20),
                remSuppression: PercentageRange(min: 5, max: 15),
                deepSleepImpact: PercentageRange(min: 0, max: 15),
                onsetDelayMinutes: TimeRange(minMinutes: -30, maxMinutes: -10, typicalMinutes: -20),
                totalSleepReduction: TimeRange(minMinutes: 0, maxMinutes: 30, typicalMinutes: 15),
                reboundEffects: ["Rebound insomnia after stopping", "Dependence insomnia"],
                recoveryNights: 7,
                notes: "Designed as sleep aid. Less sleep architecture disruption than benzos but still present."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Memory", impairmentLevel: .significant, description: "Amnesia for events while on drug"),
                    CognitiveDomain(name: "Coordination", impairmentLevel: .significant, description: "Impaired walking, falls"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .moderate, description: "Impaired decision-making")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 300, maxMinutes: 600, typicalMinutes: 420),
                notes: "Complex sleep behaviors possible (sleepwalking, sleep-eating). Amnesia common."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .moderate,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: ["Benzodiazepines", "Other Z-drugs"],
                    notes: "Tolerance develops with regular use."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .moderate,
                    psychologicalDependence: .high,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Rebound insomnia", "Anxiety", "Tremors", "Sweating"],
                    withdrawalOnset: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    withdrawalDuration: TimeRange(minMinutes: 7200, maxMinutes: 21600, typicalMinutes: 14400),
                    medicalDetoxRecommended: true
                ),
                neurologicalImpact: ["GABA-A receptor changes"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 7,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 2
                ),
                chronicUseWarnings: ["Complex sleep behaviors", "Falls risk in elderly", "Dependence risk"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                cardiovascularStressPeak: nil,
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Morning grogginess", "Amnesia for night events"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 540, typicalMinutes: 420),
                comedownDuration: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: DoseRange(
                threshold: 2.5,
                light: 5...5,
                common: 5...10,
                strong: 10...15,
                heavy: 20,
                unit: .milligrams
            )
        )

        // MARK: - Cigarettes
        effectData[SubstanceIDs.cigarettes] = SubstanceEffectData(
            substanceID: SubstanceIDs.cigarettes,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 35),
                remSuppression: PercentageRange(min: 10, max: 25),
                deepSleepImpact: PercentageRange(min: 10, max: 25),
                onsetDelayMinutes: TimeRange(minMinutes: 10, maxMinutes: 45, typicalMinutes: 20),
                totalSleepReduction: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Nocturnal cravings disrupt sleep", "Early morning awakening"],
                recoveryNights: 14,
                notes: "Nicotine is a stimulant. Withdrawal overnight disrupts sleep in dependent users."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                affectedDomains: [
                    CognitiveDomain(name: "Attention", impairmentLevel: .none, description: "Brief improvement in attention"),
                    CognitiveDomain(name: "Alertness", impairmentLevel: .none, description: "Increased alertness")
                ],
                crashOnset: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                crashDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                fogDuration: nil,
                notes: "Effects last 30-60 minutes. Withdrawal impairs cognition in dependent users."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["All nicotine products"],
                    notes: "Rapid tolerance development. First cigarette of day is strongest."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Irritability", "Anxiety", "Difficulty concentrating", "Increased appetite", "Cravings"],
                    withdrawalOnset: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 43200, typicalMinutes: 28800),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Nicotinic receptor upregulation"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["LUNG CANCER", "COPD", "Heart disease", "Stroke", "Highly addictive"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                cardiovascularStressPeak: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 5),
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Cravings", "Irritability", "Restlessness"],
                comedownOnset: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                comedownDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
            ),
            defaultDoseUnit: .units,
            typicalDoseRange: nil
        )

        // MARK: - Vape Nicotine
        effectData[SubstanceIDs.vapeNicotine] = SubstanceEffectData(
            substanceID: SubstanceIDs.vapeNicotine,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 15, max: 35),
                remSuppression: PercentageRange(min: 10, max: 25),
                deepSleepImpact: PercentageRange(min: 10, max: 25),
                onsetDelayMinutes: TimeRange(minMinutes: 10, maxMinutes: 45, typicalMinutes: 20),
                totalSleepReduction: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: ["Nocturnal cravings", "Sleep fragmentation"],
                recoveryNights: 14,
                notes: "Same nicotine effects as cigarettes. Higher nicotine concentrations in some products."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                affectedDomains: [
                    CognitiveDomain(name: "Attention", impairmentLevel: .none, description: "Brief improvement"),
                    CognitiveDomain(name: "Alertness", impairmentLevel: .none, description: "Increased alertness")
                ],
                crashOnset: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                crashDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60),
                fogDuration: nil,
                notes: "Higher nicotine concentrations may lead to stronger effects and faster dependence."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["All nicotine products"],
                    notes: "Same tolerance profile as cigarettes."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .veryHigh,
                    psychologicalDependence: .veryHigh,
                    withdrawalSeverity: .moderate,
                    withdrawalSymptoms: ["Irritability", "Anxiety", "Cravings", "Difficulty concentrating"],
                    withdrawalOnset: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120),
                    withdrawalDuration: TimeRange(minMinutes: 14400, maxMinutes: 43200, typicalMinutes: 28800),
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Nicotinic receptor changes"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 4,
                    fullRecoveryMonths: 3
                ),
                chronicUseWarnings: ["Highly addictive", "Long-term lung effects unknown", "Nicotine cardiovascular effects"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                cardiovascularStressPeak: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 5),
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Cravings", "Irritability"],
                comedownOnset: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                comedownDuration: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
            ),
            defaultDoseUnit: .puffs,
            typicalDoseRange: nil
        )

        // MARK: - Salvia Divinorum
        effectData[SubstanceIDs.salviaDivinorum] = SubstanceEffectData(
            substanceID: SubstanceIDs.salviaDivinorum,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 10, max: 30),
                remSuppression: PercentageRange(min: 10, max: 25),
                deepSleepImpact: PercentageRange(min: 5, max: 20),
                onsetDelayMinutes: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                totalSleepReduction: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                reboundEffects: [],
                recoveryNights: 1,
                notes: "Very short duration (5-30 min). Minimal lasting sleep impact."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 5, maxMinutes: 60, typicalMinutes: 30),
                affectedDomains: [
                    CognitiveDomain(name: "Reality Testing", impairmentLevel: .severe, description: "Complete dissociation from reality"),
                    CognitiveDomain(name: "Motor Control", impairmentLevel: .severe, description: "Loss of motor control"),
                    CognitiveDomain(name: "Spatial Orientation", impairmentLevel: .severe, description: "Complete spatial disorientation"),
                    CognitiveDomain(name: "Time Perception", impairmentLevel: .severe, description: "Time ceases to exist")
                ],
                crashOnset: nil,
                crashDuration: nil,
                fogDuration: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                notes: "INTENSE but very brief. Kappa opioid agonist—unlike other psychedelics. Can be dysphoric."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .slow,
                    acuteTolerancePossible: false,
                    crossToleranceSubstances: [],
                    notes: "No significant cross-tolerance with serotonergic psychedelics."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: [],
                recoveryTimeline: RecoveryTimeline(acuteRecoveryDays: 1, neurochemicalRecoveryWeeks: 1, fullRecoveryMonths: 0),
                chronicUseWarnings: ["Often dysphoric/unpleasant", "Physical danger during experience", "Sitter required"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                cardiovascularStressPeak: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                temperatureRisks: [],
                hydrationConcerns: [],
                comedownSymptoms: ["Mild confusion", "Sweating"],
                comedownOnset: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10),
                comedownDuration: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30)
            ),
            defaultDoseUnit: .milligrams,
            typicalDoseRange: nil
        )

        // MARK: - NBOMe
        effectData[SubstanceIDs.nbome] = SubstanceEffectData(
            substanceID: SubstanceIDs.nbome,
            sleepImpact: SleepImpact(
                qualityReduction: PercentageRange(min: 50, max: 90),
                remSuppression: PercentageRange(min: 50, max: 85),
                deepSleepImpact: PercentageRange(min: 40, max: 75),
                onsetDelayMinutes: TimeRange(minMinutes: 300, maxMinutes: 600, typicalMinutes: 420),
                totalSleepReduction: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                reboundEffects: ["Sleep impossible for 8+ hours", "Exhaustion after"],
                recoveryNights: 3,
                notes: "DANGEROUS substance. Long duration. Sleep impossible during effects."
            ),
            cognitiveImpact: CognitiveImpact(
                acuteImpairmentHours: TimeRange(minMinutes: 300, maxMinutes: 720, typicalMinutes: 480),
                affectedDomains: [
                    CognitiveDomain(name: "Reality Testing", impairmentLevel: .severe, description: "Intense hallucinations"),
                    CognitiveDomain(name: "Judgment", impairmentLevel: .severe, description: "Severely impaired"),
                    CognitiveDomain(name: "Cardiovascular", impairmentLevel: .severe, description: "Dangerous vasoconstriction")
                ],
                crashOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                crashDuration: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                fogDuration: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                notes: "DANGEROUS. Has caused many deaths. Not safe. Often sold as LSD."
            ),
            longTermEffects: LongTermEffects(
                toleranceBuildup: ToleranceProfile(
                    developmentRate: .rapid,
                    acuteTolerancePossible: true,
                    crossToleranceSubstances: ["LSD", "Psilocybin"],
                    notes: "Cross-tolerance with serotonergic psychedelics."
                ),
                dependenceRisk: DependenceRisk(
                    physicalDependence: .low,
                    psychologicalDependence: .low,
                    withdrawalSeverity: .none,
                    withdrawalSymptoms: [],
                    withdrawalOnset: nil,
                    withdrawalDuration: nil,
                    medicalDetoxRecommended: false
                ),
                neurologicalImpact: ["Seizures reported", "HPPD possible"],
                recoveryTimeline: RecoveryTimeline(
                    acuteRecoveryDays: 3,
                    neurochemicalRecoveryWeeks: 2,
                    fullRecoveryMonths: 1
                ),
                chronicUseWarnings: ["HAS CAUSED DEATHS", "Seizure risk", "Cardiovascular toxicity", "DO NOT USE"]
            ),
            bodyTimeline: BodyTimeline(
                peakPhysicalEffects: TimeRange(minMinutes: 90, maxMinutes: 240, typicalMinutes: 150),
                cardiovascularStressPeak: TimeRange(minMinutes: 60, maxMinutes: 300, typicalMinutes: 180),
                temperatureRisks: ["Hyperthermia risk"],
                hydrationConcerns: ["Dehydration risk"],
                comedownSymptoms: ["Exhaustion", "Muscle tension", "Headache"],
                comedownOnset: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                comedownDuration: TimeRange(minMinutes: 300, maxMinutes: 720, typicalMinutes: 480)
            ),
            defaultDoseUnit: .micrograms,
            typicalDoseRange: nil
        )
    }
}
