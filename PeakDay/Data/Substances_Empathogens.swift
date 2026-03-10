import Foundation

// MARK: - Empathogen Substances

extension SubstanceDatabase {

    var empathogenSubstances: [Substance] {
        [mda, mdea, sixApb]
    }

    private var mda: Substance {
        Substance(
            id: SubstanceIDs.mda,
            name: "MDA",
            commonNames: ["MDA", "Sally", "Sass"],
            streetNames: ["Sally", "Sass", "Sassafras", "Love drug"],
            category: .empathogen,
            description: "MDA (3,4-methylenedioxyamphetamine) is the parent compound of MDMA with stronger psychedelic effects. It is more neurotoxic than MDMA and has a longer duration of action.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 60, max: 80, typical: 70)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 150, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 540, maxMinutes: 720, typicalMinutes: 660),
                    notes: "Longer duration than MDMA (6-10 hours vs 3-5 hours). More hallucinogenic."
                ),
                metabolismPathway: [.cyp2d6, .cyp3a4],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .releaser,
                    description: "Releases serotonin via SERT reversal"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Releases dopamine via DAT"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "MORE NEUROTOXIC than MDMA — greater risk of serotonin neuron damage.",
                "SEROTONIN SYNDROME RISK: Do NOT combine with MAOIs, SSRIs, or other serotonergics.",
                "Longer duration means prolonged physiological stress.",
                "Stronger psychedelic effects can cause disorientation.",
                "Often sold as MDMA — test your substances.",
                "Higher body temperature increase than MDMA."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria and empathy",
                    "Psychedelic visual effects",
                    "Emotional openness",
                    "Increased energy"
                ],
                sideEffects: [
                    "Elevated body temperature",
                    "Teeth grinding",
                    "Nausea",
                    "Muscle tension",
                    "Visual disturbances"
                ],
                comedownEffects: [
                    "Severe depression",
                    "Fatigue",
                    "Anxiety",
                    "Cognitive impairment"
                ],
                overdoseSymptoms: [
                    "Hyperthermia",
                    "Seizures",
                    "Serotonin syndrome",
                    "Multi-organ failure"
                ]
            ),
            citations: [
                Citations.mdmaPharmacokinetics,
                Citations.serotoninSyndrome
            ]
        )
    }

    private var mdea: Substance {
        Substance(
            id: SubstanceIDs.mdea,
            name: "MDEA",
            commonNames: ["MDEA", "Eve", "MDE"],
            streetNames: ["Eve", "MDE"],
            category: .empathogen,
            description: "MDEA (3,4-methylenedioxy-N-ethylamphetamine) is an empathogen similar to MDMA but with weaker effects and shorter duration. Sometimes found as an adulterant in MDMA.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 50, max: 70, typical: 60)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 300, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 300, maxMinutes: 420, typicalMinutes: 360),
                    notes: "Shorter duration than MDMA."
                ),
                metabolismPathway: [.cyp2d6],
                activeMetabolites: ["MDA"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .releaser,
                    description: "Releases serotonin, weaker than MDMA"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Weak dopamine release"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .controlledScheduleI,
            dataQuality: .limited,
            warnings: [
                "SEROTONIN SYNDROME RISK with serotonergic medications.",
                "Less studied than MDMA — potential unknown risks.",
                "Metabolizes to MDA (neurotoxic).",
                "Often sold as MDMA.",
                "Hyperthermia risk."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Mild euphoria",
                    "Emotional openness",
                    "Relaxation"
                ],
                sideEffects: [
                    "Elevated body temperature",
                    "Nausea",
                    "Anxiety",
                    "Jaw tension"
                ],
                comedownEffects: [
                    "Depression",
                    "Fatigue",
                    "Anxiety"
                ],
                overdoseSymptoms: [
                    "Hyperthermia",
                    "Seizures",
                    "Serotonin syndrome"
                ]
            ),
            citations: [
                Citations.mdmaPharmacokinetics
            ]
        )
    }

    private var sixApb: Substance {
        Substance(
            id: SubstanceIDs.sixApb,
            name: "6-APB",
            commonNames: ["6-APB", "Benzofury"],
            streetNames: ["Benzofury", "Benzo fury", "6-APB"],
            category: .empathogen,
            subcategory: "Research Chemical",
            description: "6-APB (6-(2-aminopropyl)benzofuran) is a synthetic empathogen with effects similar to MDMA but longer duration (8-14 hours). A benzofuran analog of MDA.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 50, max: 80, typical: 65)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 45, maxMinutes: 120, typicalMinutes: 75)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 480, maxMinutes: 840, typicalMinutes: 600)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480),
                    notes: "Very long duration (8-14 hours). Slow onset can lead to accidental re-dosing."
                ),
                metabolismPathway: [.cyp2d6],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .releaser,
                    description: "Releases serotonin via SERT reversal"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Releases dopamine"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .variesByJurisdiction,
            dataQuality: .veryLimited,
            warnings: [
                "⚠️ VERY LIMITED DATA: Research chemical with minimal human safety data.",
                "SLOW ONSET (1-2 hours) — do NOT re-dose too quickly.",
                "VERY LONG DURATION (8-14 hours) — prolonged cardiovascular stress.",
                "SEROTONIN SYNDROME RISK with serotonergic medications.",
                "Different batches may contain different isomers with varying potency.",
                "5-HT2B agonism may cause heart valve damage with chronic use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Empathy and emotional connection",
                    "Visual effects (more than MDMA)",
                    "Music enhancement"
                ],
                sideEffects: [
                    "Elevated body temperature",
                    "Nausea (especially on come-up)",
                    "Jaw tension",
                    "Anxiety",
                    "Insomnia"
                ],
                comedownEffects: [
                    "Depression",
                    "Extreme fatigue",
                    "Anxiety",
                    "Sleep disturbances"
                ],
                overdoseSymptoms: [
                    "Hyperthermia",
                    "Seizures",
                    "Serotonin syndrome",
                    "Cardiovascular emergency"
                ]
            ),
            citations: [
                Citations.mdmaPharmacokinetics,
                Citations.serotoninSyndrome
            ]
        )
    }
}
