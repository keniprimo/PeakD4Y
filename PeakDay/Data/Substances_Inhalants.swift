import Foundation

// MARK: - Inhalant Substances

extension SubstanceDatabase {

    var inhalantSubstances: [Substance] {
        [amylNitrite, solvents, aerosols]
    }

    private var amylNitrite: Substance {
        Substance(
            id: SubstanceIDs.amylNitrite,
            name: "Alkyl Nitrites (Poppers)",
            commonNames: ["Poppers", "Amyl nitrite", "Isobutyl nitrite", "Rush", "Jungle Juice"],
            streetNames: ["Poppers", "Rush", "Jungle Juice", "Liquid Gold", "Snappers"],
            category: .inhalant,
            description: "Alkyl nitrites (poppers) are volatile liquids inhaled for their vasodilating effects. They relax smooth muscle throughout the body, including the anal sphincter, making them popular in sexual contexts.",
            routes: [.inhaled],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .inhaled: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25)
                ],
                peakByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.5, maxMinutes: 2, typicalMinutes: 1)
                ],
                durationByRoute: [
                    .inhaled: TimeRange(minMinutes: 2, maxMinutes: 5, typicalMinutes: 3)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                    notes: "Very short duration. Rapidly metabolized in blood and liver."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .other,
                    action: .other,
                    description: "Releases nitric oxide, causing vasodilation and smooth muscle relaxation"
                )
            ],
            neurotransmitters: [],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .moderate,
            warnings: [
                "DO NOT COMBINE WITH PDE5 INHIBITORS (Viagra, Cialis): Can cause life-threatening drop in blood pressure.",
                "FLAMMABLE: Keep away from flames and heat sources.",
                "Chemical burns if liquid contacts skin or mucous membranes.",
                "Can cause severe headache and facial flushing.",
                "May cause maculopathy (eye damage) with heavy chronic use.",
                "Associated with risky sexual behavior and increased HIV transmission risk.",
                "Methemoglobinemia possible with heavy use (blood can't carry oxygen)."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Head rush",
                    "Warmth and flushing",
                    "Muscle relaxation",
                    "Enhanced sexual pleasure",
                    "Brief euphoria"
                ],
                sideEffects: [
                    "Severe headache",
                    "Dizziness",
                    "Facial flushing",
                    "Increased heart rate",
                    "Nausea"
                ],
                comedownEffects: [
                    "Headache",
                    "Dizziness"
                ],
                overdoseSymptoms: [
                    "Severe hypotension",
                    "Methemoglobinemia (blue skin)",
                    "Loss of consciousness",
                    "Cardiac arrhythmia"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var solvents: Substance {
        Substance(
            id: SubstanceIDs.solvents,
            name: "Volatile Solvents",
            commonNames: ["Solvents", "Toluene", "Gasoline", "Paint thinner", "Glue"],
            streetNames: ["Huff", "Sniff", "Glue", "Rush"],
            category: .inhalant,
            subcategory: "Volatile Solvent",
            description: "Volatile solvents (toluene, gasoline, paint thinner, rubber cement) are CNS depressants that produce rapid intoxication. They are extremely dangerous with high risk of sudden death and permanent organ damage.",
            routes: [.inhaled],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .inhaled: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25)
                ],
                peakByRoute: [
                    .inhaled: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
                ],
                durationByRoute: [
                    .inhaled: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 480, typicalMinutes: 180),
                    notes: "Lipophilic — accumulates in fatty tissue including brain. Elimination can take hours to days."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .both,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Positive modulation of GABA-A receptors (depressant effects)"
                ),
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "NMDA receptor antagonism"
                )
            ],
            neurotransmitters: [.gaba, .glutamate],
            riskLevel: .extreme,
            legalStatus: .legal,
            dataQuality: .moderate,
            warnings: [
                "🚨 SUDDEN SNIFFING DEATH SYNDROME: Can cause fatal cardiac arrhythmia on first use.",
                "🚨 PERMANENT BRAIN DAMAGE: Even short-term use can destroy white matter.",
                "🚨 ORGAN DAMAGE: Liver, kidney, heart, and lung damage.",
                "Hearing loss is common with chronic use.",
                "Lead encephalopathy possible with leaded gasoline.",
                "Peripheral neuropathy (nerve damage) with chronic use.",
                "Highly flammable — fire and explosion risk.",
                "Asphyxiation risk with bagging."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Dizziness",
                    "Disinhibition",
                    "Hallucinations (at high concentrations)"
                ],
                sideEffects: [
                    "Headache",
                    "Nausea and vomiting",
                    "Slurred speech",
                    "Loss of coordination",
                    "Confusion"
                ],
                comedownEffects: [
                    "Severe headache",
                    "Nausea",
                    "Fatigue"
                ],
                overdoseSymptoms: [
                    "Sudden cardiac arrest",
                    "Seizures",
                    "Respiratory arrest",
                    "Coma",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var aerosols: Substance {
        Substance(
            id: SubstanceIDs.aerosols,
            name: "Aerosol Propellants",
            commonNames: ["Aerosols", "Air duster", "Computer duster", "Spray paint"],
            streetNames: ["Dusting", "Air blasting", "Dustoff"],
            category: .inhalant,
            subcategory: "Aerosol",
            description: "Aerosol propellants (difluoroethane in air dusters, various hydrocarbons in spray paints) are CNS depressants. Air duster abuse (dusting) is particularly dangerous due to cardiac sensitization.",
            routes: [.inhaled],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .inhaled: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.1, maxMinutes: 0.25, typicalMinutes: 0.15)
                ],
                peakByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.5, maxMinutes: 2, typicalMinutes: 1)
                ],
                durationByRoute: [
                    .inhaled: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 30, maxMinutes: 180, typicalMinutes: 60),
                    notes: "Rapidly eliminated through exhalation. Some accumulation in adipose tissue."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .pulmonary,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Enhancement of GABA-A receptor function"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .extreme,
            legalStatus: .legal,
            dataQuality: .moderate,
            warnings: [
                "🚨 SUDDEN SNIFFING DEATH: Cardiac sensitization to catecholamines — can cause fatal arrhythmia instantly.",
                "🚨 FROSTBITE: Spraying directly into mouth can freeze throat and lungs.",
                "🚨 ASPHYXIATION: Displaces oxygen, especially in enclosed spaces.",
                "Even first-time users can die from cardiac arrest.",
                "No antidote — death can occur within minutes.",
                "Bitterant added to deterrent doesn't prevent abuse.",
                "Extremely popular among youth due to accessibility."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Brief euphoria",
                    "Dizziness",
                    "Dissociation",
                    "Hallucinations"
                ],
                sideEffects: [
                    "Disorientation",
                    "Slurred speech",
                    "Impaired coordination",
                    "Nausea",
                    "Frostbite injuries"
                ],
                comedownEffects: [
                    "Headache",
                    "Nausea",
                    "Disorientation"
                ],
                overdoseSymptoms: [
                    "Sudden cardiac arrest",
                    "Loss of consciousness",
                    "Respiratory arrest",
                    "Seizures",
                    "DEATH (often instant)"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
