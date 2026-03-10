import Foundation

// MARK: - Benzodiazepine Substances

extension SubstanceDatabase {

    var benzodiazepineSubstances: [Substance] {
        [alprazolam, diazepam, clonazepam, lorazepam, clonazolam]
    }

    var depressantSubstances: [Substance] {
        [ghb, gbl, zolpidem, barbiturates, methaqualone]
    }

    private var alprazolam: Substance {
        Substance(
            id: SubstanceIDs.alprazolam,
            name: "Alprazolam",
            commonNames: ["Xanax", "Alprazolam"],
            streetNames: ["Xans", "Bars", "Zannies", "Ladders", "Sticks"],
            category: .benzodiazepine,
            description: "Alprazolam is a short-acting, high-potency benzodiazepine commonly prescribed for anxiety and panic disorders. It has high abuse potential and severe withdrawal syndrome.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 540, maxMinutes: 900, typicalMinutes: 690),
                    notes: "Half-life is 9-15 hours (average 11.2 hours). Older adults and those with liver disease have prolonged half-life."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: ["α-hydroxyalprazolam (minor activity)"],
                proteinBinding: PercentageRange(min: 70, max: 80),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.9, maxLPerKg: 1.3),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Positive allosteric modulator at GABA-A receptors, enhancing chloride channel opening"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .high,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "LIFE-THREATENING WITHDRAWAL: Benzodiazepine withdrawal can cause seizures and death. Never stop abruptly after regular use.",
                "DO NOT COMBINE with opioids, alcohol, or other CNS depressants—leading cause of overdose deaths.",
                "High potency and short duration promote compulsive re-dosing and dependence.",
                "CYP3A4 inhibitors (grapefruit, ketoconazole, etc.) can dramatically increase levels.",
                "Causes anterograde amnesia (blackouts) especially when combined with alcohol.",
                "Tolerance develops rapidly; cross-tolerance with alcohol."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Rapid anxiety relief",
                    "Muscle relaxation",
                    "Sedation",
                    "Panic attack relief"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Memory impairment",
                    "Impaired coordination",
                    "Slurred speech",
                    "Disinhibition",
                    "Depression"
                ],
                comedownEffects: [
                    "Rebound anxiety",
                    "Insomnia",
                    "Irritability",
                    "Tremor"
                ],
                overdoseSymptoms: [
                    "Profound sedation",
                    "Confusion",
                    "Impaired coordination",
                    "Respiratory depression (especially with other depressants)",
                    "Coma"
                ]
            ),
            citations: [
                Citations.benzoPharmacokinetics,
                Citations.opioidBenzoInteraction,
                Citations.goodmanGilman
            ]
        )
    }

    private var diazepam: Substance {
        Substance(
            id: SubstanceIDs.diazepam,
            name: "Diazepam",
            commonNames: ["Valium", "Diazepam"],
            streetNames: ["Vals", "Vallies", "Blues", "V's"],
            category: .benzodiazepine,
            description: "Diazepam is a long-acting benzodiazepine with active metabolites that extend its duration. It is used for anxiety, seizures, muscle spasms, and alcohol withdrawal.",
            routes: [.oral, .intravenous, .rectal],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 93, max: 100, typical: 98),
                    .rectal: BioavailabilityRange(min: 80, max: 90, typical: 85)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30),
                    .intravenous: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 1200, maxMinutes: 2880, typicalMinutes: 1800),
                    activeMetabolites: [
                        "Nordiazepam": TimeRange(minMinutes: 2400, maxMinutes: 6000, typicalMinutes: 3600),
                        "Temazepam": TimeRange(minMinutes: 480, maxMinutes: 960, typicalMinutes: 660)
                    ],
                    notes: "Very long half-life (20-48 hours for parent, up to 100 hours for nordiazepam). Accumulates with repeated dosing."
                ),
                metabolismPathway: [.cyp3a4, .cyp2c19],
                activeMetabolites: ["Nordiazepam (very long half-life)", "Temazepam", "Oxazepam"],
                proteinBinding: PercentageRange(min: 96, max: 99),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.8, maxLPerKg: 1.4),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Positive allosteric modulator at GABA-A receptors"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .high,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "VERY LONG DURATION: Active metabolites mean effects and impairment persist for days.",
                "DO NOT COMBINE with opioids, alcohol, or other CNS depressants.",
                "Accumulates in body with repeated dosing—risk of oversedation in elderly.",
                "Withdrawal requires slow medical taper over weeks to months.",
                "High lipophilicity means accumulation in fat tissue."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Anxiety relief",
                    "Muscle relaxation",
                    "Sedation",
                    "Anticonvulsant"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Muscle weakness",
                    "Impaired coordination",
                    "Memory impairment",
                    "Confusion"
                ],
                comedownEffects: [
                    "Rebound anxiety",
                    "Insomnia",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Extreme sedation",
                    "Confusion",
                    "Respiratory depression",
                    "Coma"
                ]
            ),
            citations: [
                Citations.benzoPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var clonazepam: Substance {
        Substance(
            id: SubstanceIDs.clonazepam,
            name: "Clonazepam",
            commonNames: ["Klonopin", "Clonazepam", "Rivotril"],
            streetNames: ["K-pins", "Klons", "K"],
            category: .benzodiazepine,
            description: "Clonazepam is a long-acting, high-potency benzodiazepine used for seizures and panic disorder. Its long half-life reduces interdose withdrawal but prolongs impairment.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 84, max: 98, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 960)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 1080, maxMinutes: 3000, typicalMinutes: 2100),
                    notes: "Long half-life of 18-50 hours (average 35 hours). No significant active metabolites."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 82, max: 86),
                volumeOfDistribution: VolumeRange(minLPerKg: 1.5, maxLPerKg: 4.4),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "High-affinity positive allosteric modulator at GABA-A receptors"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .high,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "SEVERE WITHDRAWAL RISK: Long half-life means delayed but prolonged withdrawal syndrome.",
                "DO NOT COMBINE with opioids, alcohol, or other CNS depressants.",
                "High potency means small doses have significant effects.",
                "Tapering should be done over months under medical supervision.",
                "Impairment may persist for 24+ hours after a single dose."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Long-lasting anxiety relief",
                    "Anticonvulsant",
                    "Muscle relaxation",
                    "Sedation"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Cognitive impairment",
                    "Depression",
                    "Coordination problems",
                    "Memory issues"
                ],
                comedownEffects: [
                    "Delayed rebound anxiety",
                    "Insomnia",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Profound sedation",
                    "Respiratory depression",
                    "Coma"
                ]
            ),
            citations: [
                Citations.benzoPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var lorazepam: Substance {
        Substance(
            id: SubstanceIDs.lorazepam,
            name: "Lorazepam",
            commonNames: ["Ativan", "Lorazepam"],
            streetNames: ["Ativan", "Candy", "Downers"],
            category: .benzodiazepine,
            description: "Lorazepam is an intermediate-acting benzodiazepine commonly used for anxiety, insomnia, and acute seizures. It has no active metabolites, making it useful in liver impairment.",
            routes: [.oral, .intravenous, .intramuscular],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 85, max: 95, typical: 90),
                    .intramuscular: BioavailabilityRange(min: 90, max: 100, typical: 95)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .intravenous: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                    .intramuscular: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 120),
                    .intramuscular: TimeRange(minMinutes: 60, maxMinutes: 90, typicalMinutes: 75)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 480, typicalMinutes: 420)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 600, maxMinutes: 1080, typicalMinutes: 720),
                    notes: "Half-life 10-18 hours. No active metabolites — preferred in liver impairment."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 85, max: 91),
                volumeOfDistribution: VolumeRange(minLPerKg: 1.0, maxLPerKg: 1.3),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Positive allosteric modulator at GABA-A receptors"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .high,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "SEVERE WITHDRAWAL RISK: Do NOT stop abruptly after regular use — can cause seizures.",
                "DO NOT COMBINE with opioids, alcohol, or other CNS depressants.",
                "High potency benzodiazepine — significant effects at low doses.",
                "Causes anterograde amnesia.",
                "Can cause paradoxical reactions (agitation, aggression)."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Anxiety relief",
                    "Sedation",
                    "Muscle relaxation",
                    "Anticonvulsant"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Confusion",
                    "Memory impairment",
                    "Weakness",
                    "Unsteadiness"
                ],
                comedownEffects: [
                    "Rebound anxiety",
                    "Insomnia",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Profound sedation",
                    "Respiratory depression",
                    "Hypotension",
                    "Coma"
                ]
            ),
            citations: [
                Citations.benzoPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var clonazolam: Substance {
        Substance(
            id: SubstanceIDs.clonazolam,
            name: "Clonazolam",
            commonNames: ["Clonazolam", "Clon"],
            streetNames: ["C-lam", "Clam"],
            category: .benzodiazepine,
            subcategory: "Designer Benzodiazepine",
            description: "Clonazolam is an extremely potent designer benzodiazepine, active at microgram doses. It was never approved for medical use and has caused numerous hospitalizations and deaths due to its extreme potency.",
            routes: [.oral, .sublingual],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90),
                    .sublingual: BioavailabilityRange(min: 85, max: 100, typical: 92)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 30),
                    .sublingual: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 540),
                    notes: "Limited pharmacokinetic data. Half-life estimated 6-12 hours."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Extremely potent positive allosteric modulator at GABA-A receptors"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .extreme,
            legalStatus: .variesByJurisdiction,
            dataQuality: .veryLimited,
            warnings: [
                "🚨 EXTREME DANGER: Active at MICROGRAM doses (0.1-0.5mg). Regular benzos are dosed in milligrams.",
                "🚨 BLACKOUTS ARE COMMON even at 'normal' doses.",
                "🚨 RAPID SEVERE DEPENDENCE: Withdrawal can occur after just days of use.",
                "DO NOT COMBINE with ANY other CNS depressant — death is likely.",
                "Tolerance develops extremely rapidly.",
                "Volumetric dosing required — cannot be measured without precision equipment.",
                "Many hospitalizations and deaths have been reported.",
                "NOT detected on standard drug tests."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Extreme anxiety relief",
                    "Sedation",
                    "Muscle relaxation",
                    "Euphoria (some users)"
                ],
                sideEffects: [
                    "Complete amnesia (blackouts)",
                    "Severe disinhibition",
                    "Extreme drowsiness",
                    "Ataxia (loss of coordination)",
                    "Slurred speech"
                ],
                comedownEffects: [
                    "Severe rebound anxiety",
                    "Insomnia",
                    "Tremors",
                    "Rapid dependence development"
                ],
                overdoseSymptoms: [
                    "Respiratory depression",
                    "Coma",
                    "Aspiration",
                    "Cardiovascular collapse",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.benzoPharmacokinetics
            ]
        )
    }

    private var ghb: Substance {
        Substance(
            id: SubstanceIDs.ghb,
            name: "GHB",
            commonNames: ["GHB", "Gamma-hydroxybutyrate", "Xyrem"],
            streetNames: ["G", "Liquid ecstasy", "Fantasy", "Grievous bodily harm", "Liquid X"],
            category: .depressant,
            description: "GHB is a CNS depressant that acts on GABA-B receptors and GHB receptors. It has a narrow margin between recreational and dangerous doses, and is notorious as a date rape drug.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 25, max: 65, typical: 45)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 25, maxMinutes: 45, typicalMinutes: 35)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 30),
                    notes: "Very short half-life (20-60 minutes) with zero-order kinetics at high doses. Effects end abruptly."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: VolumeRange(minLPerKg: 0.4, maxLPerKg: 0.6),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .agonist,
                    description: "Agonist at GABA-B receptors (primary sedative effect) and specific GHB receptors"
                )
            ],
            neurotransmitters: [.gaba, .dopamine],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "EXTREMELY NARROW SAFETY MARGIN: The difference between a recreational dose and a dangerous dose is very small.",
                "GHB + ALCOHOL IS POTENTIALLY LETHAL: Profound CNS/respiratory depression occurs.",
                "Unconsciousness can occur rapidly and unexpectedly.",
                "Associated with drug-facilitated sexual assault.",
                "Severe physical dependence develops with regular use; withdrawal can be life-threatening.",
                "Concentration varies in liquid form, making dosing unpredictable."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Relaxation",
                    "Increased sociability",
                    "Disinhibition"
                ],
                sideEffects: [
                    "Nausea",
                    "Dizziness",
                    "Drowsiness",
                    "Confusion",
                    "Amnesia"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Insomnia",
                    "Tremors"
                ],
                overdoseSymptoms: [
                    "Sudden unconsciousness",
                    "Vomiting while unconscious",
                    "Respiratory depression",
                    "Seizures",
                    "Coma",
                    "Death"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.cnsDepressionInteraction
            ]
        )
    }

    private var zolpidem: Substance {
        Substance(
            id: SubstanceIDs.zolpidem,
            name: "Zolpidem",
            commonNames: ["Ambien", "Zolpidem", "Stilnox"],
            streetNames: ["Ambien", "A-minus", "Zombie pills"],
            category: .depressant,
            subcategory: "Z-drug (non-benzodiazepine hypnotic)",
            description: "Zolpidem is a non-benzodiazepine hypnotic that acts selectively on GABA-A receptors containing the α1 subunit. It is prescribed for insomnia but can cause complex sleep behaviors.",
            routes: [.oral, .sublingual],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 70, max: 70, typical: 70),
                    .sublingual: BioavailabilityRange(min: 70, max: 90, typical: 80)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .sublingual: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 150, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 480, typicalMinutes: 420)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 150),
                    notes: "Short half-life of 2-3 hours. Women have higher blood levels and FDA recommends lower doses for women."
                ),
                metabolismPathway: [.cyp3a4, .cyp1a2],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 92, max: 92),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.5, maxLPerKg: 0.7),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Selective positive modulator at GABA-A receptors containing α1 subunit (sedation/amnesia)"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "COMPLEX SLEEP BEHAVIORS: Sleepwalking, sleep-driving, sleep-eating, and other activities while not fully awake have been reported.",
                "AMNESIA: Can cause anterograde amnesia, especially if not taken immediately before bed.",
                "Higher blood levels in women—FDA recommends 5mg for women vs 10mg for men.",
                "DO NOT COMBINE with alcohol or other CNS depressants.",
                "Should only be taken when able to get 7-8 hours of sleep.",
                "Can cause next-day impairment."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Rapid sleep onset",
                    "Improved sleep maintenance",
                    "Relaxation"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Dizziness",
                    "Headache",
                    "Amnesia",
                    "Complex sleep behaviors",
                    "Next-day impairment"
                ],
                comedownEffects: [
                    "Rebound insomnia",
                    "Anxiety"
                ],
                overdoseSymptoms: [
                    "Excessive sedation",
                    "Respiratory depression",
                    "Coma"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var gbl: Substance {
        Substance(
            id: SubstanceIDs.gbl,
            name: "GBL",
            commonNames: ["GBL", "Gamma-butyrolactone"],
            streetNames: ["G", "Liquid G", "Blue nitro", "Renewtrient"],
            category: .depressant,
            description: "GBL (gamma-butyrolactone) is a prodrug that is rapidly converted to GHB in the body. It is more potent and faster-acting than GHB itself due to rapid absorption.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 90, max: 100, typical: 95)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 5, maxMinutes: 20, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 45, typicalMinutes: 30)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10),
                    notes: "GBL rapidly converts to GHB. GHB half-life is 20-60 minutes."
                ),
                metabolismPathway: [],
                activeMetabolites: ["GHB (active compound)"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .agonist,
                    description: "Converts to GHB which acts on GABA-B and GHB receptors"
                )
            ],
            neurotransmitters: [.gaba, .dopamine],
            riskLevel: .extreme,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "🚨 MORE DANGEROUS THAN GHB: Faster absorption means dose hits harder and faster.",
                "🚨 GBL + ALCOHOL IS POTENTIALLY LETHAL.",
                "EXTREMELY NARROW SAFETY MARGIN — recreational dose is very close to dangerous dose.",
                "Industrial solvent — highly caustic, can cause chemical burns to mouth/throat.",
                "Can cause sudden unconsciousness.",
                "Severe physical dependence develops quickly; withdrawal is life-threatening.",
                "Dosing is even more unpredictable than GHB."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Relaxation",
                    "Disinhibition",
                    "Increased sociability"
                ],
                sideEffects: [
                    "Chemical burns (mouth/throat)",
                    "Nausea",
                    "Dizziness",
                    "Drowsiness",
                    "Confusion"
                ],
                comedownEffects: [
                    "Severe anxiety",
                    "Insomnia",
                    "Tremors"
                ],
                overdoseSymptoms: [
                    "Sudden unconsciousness",
                    "Vomiting while unconscious",
                    "Respiratory depression",
                    "Seizures",
                    "Coma",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.cnsDepressionInteraction
            ]
        )
    }

    private var barbiturates: Substance {
        Substance(
            id: SubstanceIDs.barbiturates,
            name: "Barbiturates",
            commonNames: ["Phenobarbital", "Secobarbital", "Pentobarbital", "Amobarbital"],
            streetNames: ["Barbs", "Downers", "Reds", "Yellow jackets", "Blue heavens", "Goofballs"],
            category: .depressant,
            subcategory: "Barbiturate",
            description: "Barbiturates are CNS depressants that act directly on GABA-A receptors (not just modulating like benzos). They have a very narrow therapeutic index and have largely been replaced by benzodiazepines due to overdose risk.",
            routes: [.oral, .intravenous],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 60, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 240, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 720, typicalMinutes: 360)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 960, maxMinutes: 7200, typicalMinutes: 2880),
                    notes: "Half-life varies widely by compound: secobarbital ~28 hours, phenobarbital 53-118 hours."
                ),
                metabolismPathway: [.cyp3a4, .cyp2c9],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 45, max: 60),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.5, maxLPerKg: 1.0),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .agonist,
                    description: "Direct GABA-A receptor agonist (opens chloride channel directly, unlike benzos which only enhance GABA binding)"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .extreme,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "🚨 EXTREMELY NARROW THERAPEUTIC INDEX: Overdose is very easy and often fatal.",
                "🚨 NO ANTIDOTE: Unlike benzodiazepines, flumazenil does NOT reverse barbiturate overdose.",
                "SEVERE WITHDRAWAL: Can cause seizures, psychosis, and death. Requires medical detox.",
                "DO NOT COMBINE with ANY other CNS depressant.",
                "Respiratory depression occurs at doses only slightly above therapeutic.",
                "Enzyme inducer — decreases effectiveness of many other medications.",
                "Largely obsolete due to safety concerns — if encountered, may be diverted or counterfeit."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Sedation",
                    "Anxiety relief",
                    "Euphoria",
                    "Sleep induction"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Confusion",
                    "Impaired coordination",
                    "Slurred speech",
                    "Respiratory depression"
                ],
                comedownEffects: [
                    "Severe rebound anxiety",
                    "Insomnia",
                    "Tremors",
                    "Seizure risk"
                ],
                overdoseSymptoms: [
                    "Respiratory arrest",
                    "Cardiovascular collapse",
                    "Coma",
                    "Hypothermia",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.cnsDepressionInteraction
            ]
        )
    }

    private var methaqualone: Substance {
        Substance(
            id: SubstanceIDs.methaqualone,
            name: "Methaqualone",
            commonNames: ["Quaalude", "Methaqualone", "Mandrax"],
            streetNames: ["Ludes", "Quaaludes", "714s", "Disco biscuits", "Mandrax"],
            category: .depressant,
            subcategory: "Quinazolinone",
            description: "Methaqualone was a sedative-hypnotic popular in the 1970s before being banned due to abuse and overdose deaths. It acts on GABA-A receptors. Still available in some countries as Mandrax.",
            routes: [.oral, .smoked],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90),
                    .smoked: BioavailabilityRange(min: 40, max: 70, typical: 55)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                    .smoked: TimeRange(minMinutes: 2, maxMinutes: 10, typicalMinutes: 5)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 600, maxMinutes: 2400, typicalMinutes: 1200),
                    notes: "Half-life 10-40 hours. Highly variable."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 70, max: 90),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.4, maxLPerKg: 6.4),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Positive allosteric modulator at GABA-A receptors"
                )
            ],
            neurotransmitters: [.gaba],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "🚨 EXTREMELY RARE: Almost all 'Quaaludes' sold today are counterfeit and contain unknown substances.",
                "High abuse potential — euphoric effects made it popular for recreational use.",
                "Narrow safety margin between recreational and dangerous doses.",
                "DO NOT COMBINE with alcohol or other depressants.",
                "Severe physical dependence possible; withdrawal requires medical supervision.",
                "Mandrax (still available in South Africa) is often smoked, adding respiratory risks."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Relaxation",
                    "Disinhibition",
                    "Sedation",
                    "Muscle relaxation"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Impaired coordination",
                    "Slurred speech",
                    "Nausea",
                    "Paresthesia (tingling)"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Depression",
                    "Anxiety",
                    "Insomnia"
                ],
                overdoseSymptoms: [
                    "Respiratory depression",
                    "Cardiovascular collapse",
                    "Seizures",
                    "Coma",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
