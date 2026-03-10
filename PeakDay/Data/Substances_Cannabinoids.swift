import Foundation

// MARK: - Cannabinoid Substances

extension SubstanceDatabase {

    var cannabinoidSubstances: [Substance] {
        [thcSmoked, thcEdible, cbd, hashish, syntheticCannabinoids, thcConcentrates]
    }

    private var thcSmoked: Substance {
        Substance(
            id: SubstanceIDs.thcSmoked,
            name: "THC (Smoked/Vaped)",
            commonNames: ["Cannabis", "Marijuana", "Weed", "Pot"],
            streetNames: ["Weed", "Pot", "Grass", "Bud", "Mary Jane", "Dope", "Ganja"],
            category: .cannabinoid,
            description: "Delta-9-tetrahydrocannabinol (THC) is the primary psychoactive compound in cannabis. When smoked or vaporized, it has rapid onset and shorter duration compared to oral administration.",
            routes: [.smoked, .vaporized],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 10, max: 35, typical: 25),
                    .vaporized: BioavailabilityRange(min: 20, max: 40, typical: 30)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 3),
                    .vaporized: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .vaporized: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    .vaporized: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    activeMetabolites: [
                        "11-OH-THC": TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                    ],
                    notes: "Terminal half-life for chronic users can be 5-13 days due to release from fat tissue."
                ),
                metabolismPathway: [.cyp2c9, .cyp3a4],
                activeMetabolites: ["11-OH-THC (more potent than parent)", "THC-COOH (inactive, long detection)"],
                proteinBinding: PercentageRange(min: 95, max: 99),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 10),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .endocannabinoid,
                    action: .agonist,
                    description: "Partial agonist at CB1 receptors (brain) and CB2 receptors (immune system)"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Indirectly increases dopamine in reward pathways via CB1 activation"
                )
            ],
            neurotransmitters: [.endocannabinoid, .dopamine, .gaba, .glutamate],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .robust,
            warnings: [
                "Combining THC with alcohol produces multiplicative impairment—not additive.",
                "High doses can cause acute anxiety, panic attacks, or transient psychosis.",
                "Impairs short-term memory, attention, and motor coordination.",
                "High lipophilicity means THC accumulates in fat tissue with repeated use.",
                "Smoke inhalation carries respiratory risks independent of THC effects."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria and relaxation",
                    "Altered sensory perception",
                    "Increased appetite",
                    "Creativity and introspection",
                    "Pain relief"
                ],
                sideEffects: [
                    "Dry mouth",
                    "Red eyes",
                    "Increased heart rate",
                    "Impaired short-term memory",
                    "Anxiety or paranoia (especially at high doses)",
                    "Impaired coordination"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Mild cognitive fog",
                    "Increased appetite"
                ],
                overdoseSymptoms: [
                    "Severe anxiety or panic",
                    "Paranoia",
                    "Rapid heart rate",
                    "Nausea and vomiting",
                    "Psychotic symptoms (rare, typically at very high doses)"
                ]
            ),
            citations: [
                Citations.thcPharmacokinetics,
                Citations.thcHalfLife,
                Citations.goodmanGilman
            ]
        )
    }

    private var thcEdible: Substance {
        Substance(
            id: SubstanceIDs.thcEdible,
            name: "THC (Oral/Edible)",
            commonNames: ["Edibles", "Cannabis edibles", "THC gummies"],
            streetNames: ["Edibles", "Gummies", "Space cakes", "Pot brownies"],
            category: .cannabinoid,
            description: "Orally consumed THC undergoes first-pass metabolism, converting to 11-OH-THC which is more potent and longer-lasting than smoked THC. Effects are delayed and harder to dose accurately.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 4, max: 20, typical: 10)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                    activeMetabolites: [
                        "11-OH-THC": TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360)
                    ],
                    notes: "11-OH-THC is approximately 2-3x more potent than THC and has longer duration of action when formed via oral route."
                ),
                metabolismPathway: [.cyp2c9, .cyp3a4],
                activeMetabolites: ["11-OH-THC (primary active metabolite)", "THC-COOH"],
                proteinBinding: PercentageRange(min: 95, max: 99),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 10),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .endocannabinoid,
                    action: .agonist,
                    description: "CB1/CB2 agonist, with 11-OH-THC providing more potent CB1 activation"
                )
            ],
            neurotransmitters: [.endocannabinoid, .dopamine],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .robust,
            warnings: [
                "DELAYED ONSET: Effects may take 1-2 hours. Do not re-dose too quickly.",
                "Much longer duration than smoked cannabis (6-12 hours).",
                "11-OH-THC is significantly more potent than inhaled THC—effects can be overwhelming.",
                "Food content in stomach affects absorption timing.",
                "Individual variation in first-pass metabolism creates unpredictable responses."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Strong euphoria and relaxation",
                    "Body-focused effects",
                    "Long-lasting relief",
                    "No respiratory exposure"
                ],
                sideEffects: [
                    "Intense intoxication if over-consumed",
                    "Anxiety and paranoia more common than smoked",
                    "Impaired coordination for extended period",
                    "Difficulty estimating dose"
                ],
                comedownEffects: [
                    "Prolonged fatigue ('weed hangover')",
                    "Cognitive fog",
                    "Sleep disruption possible"
                ],
                overdoseSymptoms: [
                    "Severe anxiety and panic",
                    "Paranoid ideation",
                    "Extreme sedation",
                    "Nausea and vomiting",
                    "Disorientation"
                ]
            ),
            citations: [
                Citations.thcPharmacokinetics,
                Citations.thcHalfLife
            ]
        )
    }

    private var cbd: Substance {
        Substance(
            id: SubstanceIDs.cbd,
            name: "CBD (Cannabidiol)",
            commonNames: ["CBD", "Hemp extract", "Cannabidiol"],
            streetNames: [],
            category: .cannabinoid,
            description: "Cannabidiol is a non-intoxicating cannabinoid with potential anxiolytic, anti-inflammatory, and anticonvulsant properties. Unlike THC, it does not produce euphoria or significant impairment.",
            routes: [.oral, .sublingual, .vaporized],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 6, max: 19, typical: 13),
                    .sublingual: BioavailabilityRange(min: 13, max: 35, typical: 20),
                    .vaporized: BioavailabilityRange(min: 31, max: 50, typical: 40)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60),
                    .sublingual: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                    .vaporized: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 5)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    .sublingual: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                    .vaporized: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 20)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 480, typicalMinutes: 420),
                    .sublingual: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300),
                    .vaporized: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 1080, maxMinutes: 2160, typicalMinutes: 1440),
                    notes: "Half-life is 18-32 hours. With chronic use, half-life extends to 2-5 days."
                ),
                metabolismPathway: [.cyp3a4, .cyp2c19],
                activeMetabolites: ["7-OH-CBD", "7-COOH-CBD"],
                proteinBinding: PercentageRange(min: 94, max: 99),
                volumeOfDistribution: VolumeRange(minLPerKg: 20, maxLPerKg: 42),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .endocannabinoid,
                    action: .antagonist,
                    description: "Negative allosteric modulator at CB1; may reduce some THC effects"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "Agonist at 5-HT1A receptors (potential anxiolytic mechanism)"
                )
            ],
            neurotransmitters: [.endocannabinoid, .serotonin, .adenosine],
            riskLevel: .low,
            legalStatus: .legal,
            dataQuality: .moderate,
            warnings: [
                "CBD inhibits CYP3A4 and CYP2C19—may increase levels of other medications.",
                "Can cause drowsiness, especially at higher doses.",
                "Quality and labeling accuracy of CBD products varies significantly.",
                "May interact with anticoagulants, antiepileptics, and other medications.",
                "Limited long-term safety data available."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Reduced anxiety",
                    "Relaxation without intoxication",
                    "Anti-inflammatory effects",
                    "Improved sleep (at higher doses)"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Dry mouth",
                    "Reduced appetite",
                    "Diarrhea (at high doses)",
                    "Drug interactions"
                ],
                comedownEffects: [],
                overdoseSymptoms: [
                    "Excessive sedation",
                    "Diarrhea",
                    "Changes in appetite"
                ]
            ),
            citations: [
                Citations.cbdReview,
                Citations.goodmanGilman
            ]
        )
    }

    private var hashish: Substance {
        Substance(
            id: SubstanceIDs.hashish,
            name: "Hashish",
            commonNames: ["Hash", "Hashish", "Charas", "Temple Ball"],
            streetNames: ["Hash", "Pressed", "Brick", "Moroccan", "Afghan", "Lebanese"],
            category: .cannabinoid,
            description: "Hashish is a concentrated cannabis resin containing higher THC levels than cannabis flower. Produced by collecting and compressing trichomes (resin glands) from cannabis plants.",
            routes: [.smoked, .vaporized, .oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 15, max: 40, typical: 30),
                    .vaporized: BioavailabilityRange(min: 25, max: 50, typical: 35),
                    .oral: BioavailabilityRange(min: 6, max: 20, typical: 12)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 10, typicalMinutes: 3),
                    .vaporized: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                    .vaporized: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 20),
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 200),
                    .vaporized: TimeRange(minMinutes: 90, maxMinutes: 240, typicalMinutes: 150),
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Due to higher concentration, effects may be more intense and prolonged than flower cannabis."
                ),
                metabolismPathway: [.cyp2c9, .cyp3a4],
                activeMetabolites: ["11-OH-THC", "THC-COOH"],
                proteinBinding: PercentageRange(min: 95, max: 99),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 10),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .endocannabinoid,
                    action: .agonist,
                    description: "Partial agonist at CB1 and CB2 receptors, with higher potency due to concentration"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Indirectly increases dopamine release in reward pathways"
                )
            ],
            neurotransmitters: [.endocannabinoid, .dopamine, .gaba, .glutamate],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .robust,
            warnings: [
                "Higher THC concentration than flower cannabis — start with smaller amounts.",
                "Effects may be more intense and anxiety-inducing for inexperienced users.",
                "Quality and purity vary significantly depending on source.",
                "Contaminants possible in unregulated products.",
                "Smoke inhalation carries respiratory risks."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense euphoria and relaxation",
                    "Strong body effects",
                    "Altered perception",
                    "Enhanced creativity"
                ],
                sideEffects: [
                    "Dry mouth",
                    "Red eyes",
                    "Increased heart rate",
                    "Anxiety or paranoia (more common due to potency)",
                    "Impaired coordination"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Cognitive fog",
                    "Increased appetite"
                ],
                overdoseSymptoms: [
                    "Severe anxiety or panic",
                    "Paranoia",
                    "Nausea and vomiting",
                    "Disorientation"
                ]
            ),
            citations: [
                Citations.thcPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var syntheticCannabinoids: Substance {
        Substance(
            id: SubstanceIDs.syntheticCannabinoids,
            name: "Synthetic Cannabinoids",
            commonNames: ["Spice", "K2", "Synthetic marijuana"],
            streetNames: ["Spice", "K2", "Black Mamba", "Fake weed", "Scooby Snax", "Joker", "Kush"],
            category: .cannabinoid,
            description: "Synthetic cannabinoids are lab-made chemicals sprayed on plant material. Unlike natural THC (partial CB1 agonist), most synthetics are FULL agonists with unpredictable and dangerous effects. Hundreds of different compounds exist with vastly different potencies.",
            routes: [.smoked, .vaporized],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 20, max: 60, typical: 40),
                    .vaporized: BioavailabilityRange(min: 30, max: 70, typical: 50)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                    .vaporized: TimeRange(minMinutes: 1, maxMinutes: 3, typicalMinutes: 1)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 15),
                    .vaporized: TimeRange(minMinutes: 5, maxMinutes: 20, typicalMinutes: 10)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 60, maxMinutes: 480, typicalMinutes: 180),
                    .vaporized: TimeRange(minMinutes: 60, maxMinutes: 480, typicalMinutes: 180)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 30, maxMinutes: 180, typicalMinutes: 90),
                    notes: "HIGHLY VARIABLE. Different synthetic cannabinoids have vastly different half-lives and potencies. Some compounds are 100-800x more potent than THC."
                ),
                metabolismPathway: [.cyp3a4, .cyp2c9],
                activeMetabolites: ["Variable - depends on specific compound"],
                proteinBinding: PercentageRange(min: 90, max: 99),
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .endocannabinoid,
                    action: .agonist,
                    description: "FULL agonist at CB1 receptors (unlike THC which is partial agonist) — this creates much stronger and more dangerous effects"
                )
            ],
            neurotransmitters: [.endocannabinoid, .dopamine, .serotonin],
            riskLevel: .veryHigh,
            legalStatus: .illegal,
            dataQuality: .veryLimited,
            warnings: [
                "⚠️ EXTREME DANGER: Effects are unpredictable and can be life-threatening.",
                "These are NOT 'synthetic marijuana' — they are completely different and far more dangerous.",
                "Full CB1 agonism can cause seizures, psychosis, kidney damage, and death.",
                "Potency varies wildly even within the same batch — 'hot spots' are common.",
                "No quality control — contamination with other dangerous substances is common.",
                "Withdrawal can be severe with repeated use.",
                "Cannot be detected on standard drug tests.",
                "Many documented fatalities."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria (inconsistent)",
                    "Relaxation (inconsistent)",
                    "Altered perception"
                ],
                sideEffects: [
                    "Severe anxiety and paranoia",
                    "Rapid heart rate",
                    "Elevated blood pressure",
                    "Nausea and vomiting",
                    "Confusion and disorientation",
                    "Tremors",
                    "Agitation"
                ],
                comedownEffects: [
                    "Severe depression",
                    "Anxiety",
                    "Insomnia",
                    "Cravings"
                ],
                overdoseSymptoms: [
                    "Seizures",
                    "Loss of consciousness",
                    "Psychosis",
                    "Extreme agitation",
                    "Heart attack",
                    "Stroke",
                    "Kidney failure",
                    "Death"
                ]
            ),
            citations: [
                Citations.syntheticCannabinoidReview,
                Citations.syntheticCannabinoidToxicity
            ]
        )
    }

    private var thcConcentrates: Substance {
        Substance(
            id: SubstanceIDs.thcConcentrates,
            name: "THC Concentrates / Dabs",
            commonNames: ["Dabs", "Wax", "Shatter", "Budder", "Live Resin", "Rosin"],
            streetNames: ["Dabs", "Wax", "Shatter", "BHO", "Oil", "Honey", "Sauce", "Diamonds"],
            category: .cannabinoid,
            description: "Cannabis concentrates contain 60-90%+ THC, compared to 15-25% in flower. Extracted using solvents (BHO, CO2) or mechanical processes (rosin). The extreme potency creates different risk profiles than flower cannabis.",
            routes: [.vaporized, .smoked],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .vaporized: BioavailabilityRange(min: 40, max: 70, typical: 55),
                    .smoked: BioavailabilityRange(min: 30, max: 50, typical: 40)
                ],
                onsetByRoute: [
                    .vaporized: TimeRange(minMinutes: 0, maxMinutes: 3, typicalMinutes: 1),
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
                ],
                peakByRoute: [
                    .vaporized: TimeRange(minMinutes: 5, maxMinutes: 20, typicalMinutes: 10),
                    .smoked: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 15)
                ],
                durationByRoute: [
                    .vaporized: TimeRange(minMinutes: 90, maxMinutes: 240, typicalMinutes: 150),
                    .smoked: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Same THC pharmacokinetics as flower, but much higher doses delivered rapidly lead to faster tolerance development."
                ),
                metabolismPathway: [.cyp2c9, .cyp3a4],
                activeMetabolites: ["11-OH-THC", "THC-COOH"],
                proteinBinding: PercentageRange(min: 95, max: 99),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 10),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .endocannabinoid,
                    action: .agonist,
                    description: "CB1/CB2 partial agonist — same mechanism as flower but at much higher effective doses"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Increased dopamine release proportional to dose"
                )
            ],
            neurotransmitters: [.endocannabinoid, .dopamine, .gaba, .glutamate],
            riskLevel: .high,
            legalStatus: .variesByJurisdiction,
            dataQuality: .moderate,
            warnings: [
                "60-90%+ THC concentration — extremely potent compared to flower (15-25%).",
                "Rapid tolerance development with regular use.",
                "Higher risk of cannabis use disorder than lower-potency products.",
                "More likely to trigger anxiety, paranoia, and acute psychosis.",
                "Residual solvents possible in poorly made extracts (BHO especially).",
                "High temperatures from dabbing may produce harmful compounds.",
                "Withdrawal symptoms more pronounced than with flower cannabis."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense, immediate euphoria",
                    "Strong body relaxation",
                    "Heightened sensory experience",
                    "Pain relief"
                ],
                sideEffects: [
                    "Overwhelming intoxication",
                    "Severe anxiety or panic attacks",
                    "Rapid heart rate",
                    "Dizziness",
                    "Coughing (from vapor)",
                    "Tolerance builds quickly"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Brain fog",
                    "Irritability",
                    "Sleep disturbance"
                ],
                overdoseSymptoms: [
                    "Severe panic attack",
                    "Paranoid delusions",
                    "Vomiting (cannabinoid hyperemesis)",
                    "Extreme sedation",
                    "Temporary psychosis"
                ]
            ),
            citations: [
                Citations.thcPharmacokinetics,
                Citations.cannabisConcentratesReview
            ]
        )
    }
}
