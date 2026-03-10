import Foundation

// MARK: - Opioid Substances

extension SubstanceDatabase {

    var opioidSubstances: [Substance] {
        [heroin, oxycodone, fentanyl, codeine, tramadol, morphine, hydrocodone, kratom, buprenorphine]
    }

    private var heroin: Substance {
        Substance(
            id: SubstanceIDs.heroin,
            name: "Heroin (Diacetylmorphine)",
            commonNames: ["Heroin", "Diacetylmorphine"],
            streetNames: ["H", "Smack", "Horse", "Junk", "Dope", "Brown"],
            category: .opioid,
            description: "Heroin is a highly addictive opioid that rapidly crosses the blood-brain barrier. It is converted to morphine in the body and produces intense euphoria followed by sedation.",
            routes: [.intravenous, .smoked, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .intravenous: BioavailabilityRange(min: 100, max: 100, typical: 100),
                    .smoked: BioavailabilityRange(min: 35, max: 70, typical: 50),
                    .insufflated: BioavailabilityRange(min: 35, max: 50, typical: 44)
                ],
                onsetByRoute: [
                    .intravenous: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25),
                    .smoked: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25),
                    .insufflated: TimeRange(minMinutes: 3, maxMinutes: 10, typicalMinutes: 5)
                ],
                peakByRoute: [
                    .intravenous: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 3),
                    .insufflated: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 15)
                ],
                durationByRoute: [
                    .intravenous: TimeRange(minMinutes: 180, maxMinutes: 300, typicalMinutes: 240),
                    .smoked: TimeRange(minMinutes: 180, maxMinutes: 300, typicalMinutes: 240),
                    .insufflated: TimeRange(minMinutes: 180, maxMinutes: 300, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 2, maxMinutes: 6, typicalMinutes: 3),
                    activeMetabolites: [
                        "6-MAM": TimeRange(minMinutes: 6, maxMinutes: 25, typicalMinutes: 15),
                        "Morphine": TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                    ],
                    notes: "Heroin itself has very short half-life (2-6 min). Effects are from metabolites, primarily morphine."
                ),
                metabolismPathway: [],
                activeMetabolites: ["6-MAM (6-monoacetylmorphine)", "Morphine (primary active metabolite)"],
                proteinBinding: PercentageRange(min: 35, max: 40),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 5),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Full agonist at mu-opioid receptors, causing analgesia, euphoria, and respiratory depression"
                )
            ],
            neurotransmitters: [.opioidSystem, .dopamine],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleI,
            dataQuality: .robust,
            warnings: [
                "EXTREMELY HIGH OVERDOSE RISK: Respiratory depression can be fatal.",
                "FENTANYL CONTAMINATION: Street heroin frequently contains fentanyl, dramatically increasing overdose risk.",
                "NEVER COMBINE WITH: Alcohol, benzodiazepines, or other CNS depressants—this is a leading cause of overdose death.",
                "Highly physically addictive—withdrawal is severe but rarely fatal.",
                "Tolerance to euphoria develops faster than tolerance to respiratory depression.",
                "IV use carries risk of HIV, hepatitis, and bacterial infections."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense euphoria ('rush')",
                    "Pain relief",
                    "Deep relaxation",
                    "Warmth and contentment"
                ],
                sideEffects: [
                    "Nausea and vomiting",
                    "Extreme drowsiness ('nodding')",
                    "Constipation",
                    "Itching",
                    "Constricted pupils"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Restlessness",
                    "Muscle aches",
                    "Insomnia",
                    "Intense cravings"
                ],
                overdoseSymptoms: [
                    "Pinpoint pupils",
                    "Unconsciousness",
                    "Slow, shallow breathing (<12/min)",
                    "Blue lips and fingernails",
                    "Gurgling/choking sounds",
                    "No response to stimulation",
                    "Death from respiratory arrest"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var oxycodone: Substance {
        Substance(
            id: SubstanceIDs.oxycodone,
            name: "Oxycodone",
            commonNames: ["OxyContin", "Percocet", "Roxicodone"],
            streetNames: ["Oxy", "OC", "Percs", "Hillbilly heroin"],
            category: .opioid,
            description: "Oxycodone is a semi-synthetic opioid prescribed for moderate to severe pain. It has high abuse potential and significant respiratory depression risk.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 60, max: 87, typical: 75)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 90, typicalMinutes: 75)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 270)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 330, typicalMinutes: 210),
                    notes: "Half-life is 3-5.5 hours. Extended-release formulations have similar half-life but prolonged absorption."
                ),
                metabolismPathway: [.cyp3a4, .cyp2d6],
                activeMetabolites: ["Oxymorphone (more potent)", "Noroxycodone"],
                proteinBinding: PercentageRange(min: 38, max: 45),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.6, maxLPerKg: 3.6),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Full agonist at mu-opioid receptors"
                )
            ],
            neurotransmitters: [.opioidSystem, .dopamine],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "HIGH OVERDOSE RISK: Respiratory depression can be fatal.",
                "DO NOT COMBINE with alcohol, benzodiazepines, or other CNS depressants.",
                "CYP2D6 ultra-rapid metabolizers produce more oxymorphone—increased overdose risk.",
                "CYP3A4 inhibitors (grapefruit, some medications) can increase oxycodone levels.",
                "Highly addictive—physical dependence develops with regular use.",
                "Crushing extended-release formulations eliminates time-release, causing dangerous peak levels."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Pain relief",
                    "Euphoria",
                    "Relaxation",
                    "Reduced anxiety"
                ],
                sideEffects: [
                    "Nausea",
                    "Constipation",
                    "Drowsiness",
                    "Dizziness",
                    "Itching"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Irritability",
                    "Muscle aches",
                    "Insomnia"
                ],
                overdoseSymptoms: [
                    "Pinpoint pupils",
                    "Extreme drowsiness",
                    "Slow or stopped breathing",
                    "Cold, clammy skin",
                    "Loss of consciousness",
                    "Death"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var fentanyl: Substance {
        Substance(
            id: SubstanceIDs.fentanyl,
            name: "Fentanyl",
            commonNames: ["Fentanyl", "Fentanyl patch", "Duragesic"],
            streetNames: ["China white", "Apache", "Dance fever", "Murder 8"],
            category: .opioid,
            description: "Fentanyl is a synthetic opioid approximately 50-100x more potent than morphine. It has legitimate medical uses but is responsible for the majority of opioid overdose deaths.",
            routes: [.transdermal, .intravenous, .buccal, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .transdermal: BioavailabilityRange(min: 90, max: 100, typical: 92),
                    .intravenous: BioavailabilityRange(min: 100, max: 100, typical: 100),
                    .buccal: BioavailabilityRange(min: 50, max: 65, typical: 55)
                ],
                onsetByRoute: [
                    .transdermal: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080),
                    .intravenous: TimeRange(minMinutes: 0.5, maxMinutes: 2, typicalMinutes: 1),
                    .buccal: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .transdermal: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160),
                    .intravenous: TimeRange(minMinutes: 3, maxMinutes: 5, typicalMinutes: 4),
                    .buccal: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                durationByRoute: [
                    .transdermal: TimeRange(minMinutes: 4320, maxMinutes: 4320, typicalMinutes: 4320),
                    .intravenous: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .buccal: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 720, typicalMinutes: 420),
                    notes: "Terminal half-life is 3-12 hours IV, but can be up to 27 hours with transdermal due to depot effect in skin."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: ["Norfentanyl (inactive)"],
                proteinBinding: PercentageRange(min: 80, max: 86),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 8),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Highly potent full agonist at mu-opioid receptors"
                )
            ],
            neurotransmitters: [.opioidSystem],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "EXTREMELY HIGH LETHALITY: Fentanyl is 50-100x more potent than morphine. Overdose doses are measured in micrograms.",
                "LEADING CAUSE OF OVERDOSE DEATHS: Present in counterfeit pills and adulterated street drugs.",
                "Rapid onset means overdose can occur within minutes.",
                "NEVER COMBINE with any other CNS depressant.",
                "Naloxone may require multiple doses due to fentanyl's high receptor affinity.",
                "Transdermal patches can release fatal doses if cut, heated, or misused."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Powerful analgesia",
                    "Euphoria",
                    "Relaxation"
                ],
                sideEffects: [
                    "Nausea",
                    "Severe constipation",
                    "Confusion",
                    "Drowsiness",
                    "Respiratory depression"
                ],
                comedownEffects: [
                    "Severe withdrawal symptoms",
                    "Anxiety",
                    "Muscle pain",
                    "Insomnia"
                ],
                overdoseSymptoms: [
                    "Pinpoint pupils",
                    "Immediate unconsciousness",
                    "Stopped or very slow breathing",
                    "Blue/gray skin",
                    "Limpness",
                    "Death within minutes"
                ]
            ),
            citations: [
                Citations.fentanylReview,
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var codeine: Substance {
        Substance(
            id: SubstanceIDs.codeine,
            name: "Codeine",
            commonNames: ["Codeine", "Tylenol with Codeine"],
            streetNames: ["Lean", "Purple drank", "Sizzurp", "T3s"],
            category: .opioid,
            description: "Codeine is a weak opioid prodrug that requires conversion to morphine by CYP2D6. It is commonly combined with acetaminophen for pain relief or with promethazine in cough syrups.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 53, max: 93, typical: 70)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 240, typicalMinutes: 210),
                    activeMetabolites: [
                        "Morphine": TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                    ],
                    notes: "About 5-10% of codeine is converted to morphine by CYP2D6. Poor metabolizers get minimal effect; ultra-rapid metabolizers may overdose."
                ),
                metabolismPathway: [.cyp2d6, .cyp3a4],
                activeMetabolites: ["Morphine (via CYP2D6)", "Codeine-6-glucuronide"],
                proteinBinding: PercentageRange(min: 7, max: 25),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 6),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Prodrug; effects are primarily from morphine metabolite at mu-opioid receptors"
                )
            ],
            neurotransmitters: [.opioidSystem],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "CYP2D6 VARIABILITY: Poor metabolizers get no benefit; ultra-rapid metabolizers (1-2% of population) can overdose on normal doses.",
                "Not recommended for children due to unpredictable metabolism.",
                "Combining with promethazine (lean) increases CNS depression and overdose risk.",
                "Products with acetaminophen carry liver toxicity risk at high doses.",
                "Can cause respiratory depression, especially in CYP2D6 ultra-rapid metabolizers."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Mild pain relief",
                    "Cough suppression",
                    "Mild euphoria",
                    "Relaxation"
                ],
                sideEffects: [
                    "Nausea",
                    "Constipation",
                    "Drowsiness",
                    "Dizziness",
                    "Itching"
                ],
                comedownEffects: [
                    "Mild anxiety",
                    "Sleep disturbance"
                ],
                overdoseSymptoms: [
                    "Extreme drowsiness",
                    "Slow breathing",
                    "Pinpoint pupils",
                    "Cold, clammy skin",
                    "Loss of consciousness"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var tramadol: Substance {
        Substance(
            id: SubstanceIDs.tramadol,
            name: "Tramadol",
            commonNames: ["Ultram", "Tramadol"],
            streetNames: ["Trammies", "Ultras", "Chill pills"],
            category: .opioid,
            description: "Tramadol is an atypical opioid with dual mechanism: weak mu-opioid agonism plus serotonin/norepinephrine reuptake inhibition. This creates unique risks including seizures and serotonin syndrome.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 68, max: 75, typical: 70)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 540, typicalMinutes: 420)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 300, maxMinutes: 420, typicalMinutes: 360),
                    activeMetabolites: [
                        "O-desmethyltramadol (M1)": TimeRange(minMinutes: 420, maxMinutes: 540, typicalMinutes: 480)
                    ],
                    notes: "M1 metabolite is 200x more potent at mu receptors than parent and is formed by CYP2D6."
                ),
                metabolismPathway: [.cyp2d6, .cyp3a4],
                activeMetabolites: ["O-desmethyltramadol (M1) - more potent opioid activity"],
                proteinBinding: PercentageRange(min: 20, max: 20),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .both,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Weak mu-opioid agonist; M1 metabolite has stronger opioid activity"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .reuptakeInhibitor,
                    description: "Inhibits serotonin reuptake—contributes to analgesia but creates serotonin syndrome risk"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .reuptakeInhibitor,
                    description: "Inhibits norepinephrine reuptake"
                )
            ],
            neurotransmitters: [.opioidSystem, .serotonin, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "SEIZURE RISK: Tramadol lowers seizure threshold. Risk increases with high doses, history of seizures, or combinations.",
                "SEROTONIN SYNDROME: Do NOT combine with SSRIs, SNRIs, MAOIs, or other serotonergics.",
                "CYP2D6 ultra-rapid metabolizers produce excessive M1, increasing overdose risk.",
                "CYP2D6 poor metabolizers get reduced analgesia.",
                "Can cause respiratory depression, especially when combined with other CNS depressants."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Pain relief",
                    "Mild euphoria",
                    "Relaxation",
                    "Mood elevation"
                ],
                sideEffects: [
                    "Nausea",
                    "Dizziness",
                    "Constipation",
                    "Headache",
                    "Drowsiness",
                    "Sweating"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Depression",
                    "Sleep disturbance"
                ],
                overdoseSymptoms: [
                    "Seizures",
                    "Respiratory depression",
                    "Serotonin syndrome symptoms",
                    "Cardiovascular collapse"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.serotoninSyndrome,
                Citations.goodmanGilman
            ]
        )
    }

    private var morphine: Substance {
        Substance(
            id: SubstanceIDs.morphine,
            name: "Morphine",
            commonNames: ["Morphine", "MS Contin", "Roxanol"],
            streetNames: ["M", "Miss Emma", "Monkey", "White stuff", "Dreamer"],
            category: .opioid,
            description: "Morphine is the prototypical opioid against which all others are compared. It is the primary active metabolite of heroin and codeine, and remains widely used for severe pain.",
            routes: [.oral, .intravenous, .intramuscular, .subcutaneous],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 20, max: 40, typical: 30),
                    .intravenous: BioavailabilityRange(min: 100, max: 100, typical: 100),
                    .intramuscular: BioavailabilityRange(min: 100, max: 100, typical: 100)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .intravenous: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 3)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 90, typicalMinutes: 75),
                    .intravenous: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300),
                    .intravenous: TimeRange(minMinutes: 180, maxMinutes: 300, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    activeMetabolites: [
                        "M6G": TimeRange(minMinutes: 120, maxMinutes: 420, typicalMinutes: 240)
                    ],
                    notes: "Half-life 2-4 hours. M6G (morphine-6-glucuronide) is active and accumulates in renal impairment."
                ),
                metabolismPathway: [],
                activeMetabolites: ["M6G (morphine-6-glucuronide) - more potent than parent", "M3G (inactive)"],
                proteinBinding: PercentageRange(min: 30, max: 40),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 5),
                eliminationRoute: .both,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Full agonist at mu-opioid receptors (primary), also active at kappa and delta receptors"
                )
            ],
            neurotransmitters: [.opioidSystem, .dopamine],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "HIGH OVERDOSE RISK: Respiratory depression can be fatal.",
                "DO NOT COMBINE with alcohol, benzodiazepines, or other CNS depressants.",
                "M6G accumulates in renal impairment — dose reduction required.",
                "Low oral bioavailability (20-40%) — IV doses are much lower than oral doses.",
                "Histamine release can cause itching, flushing, and bronchospasm.",
                "Physical dependence develops with regular use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Powerful pain relief",
                    "Euphoria",
                    "Deep relaxation",
                    "Reduced anxiety"
                ],
                sideEffects: [
                    "Nausea and vomiting",
                    "Constipation",
                    "Itching",
                    "Drowsiness",
                    "Respiratory depression"
                ],
                comedownEffects: [
                    "Withdrawal symptoms",
                    "Anxiety",
                    "Muscle aches",
                    "Insomnia"
                ],
                overdoseSymptoms: [
                    "Pinpoint pupils",
                    "Unconsciousness",
                    "Slow/stopped breathing",
                    "Blue lips",
                    "Death"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var hydrocodone: Substance {
        Substance(
            id: SubstanceIDs.hydrocodone,
            name: "Hydrocodone",
            commonNames: ["Vicodin", "Norco", "Lortab", "Zohydro"],
            streetNames: ["Vikes", "Hydros", "Watson 387", "Norcos"],
            category: .opioid,
            description: "Hydrocodone is a semi-synthetic opioid commonly combined with acetaminophen. It is one of the most prescribed opioids in the US and a major contributor to opioid addiction.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 70, max: 100, typical: 85)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 40, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 90, typicalMinutes: 75)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 210, maxMinutes: 270, typicalMinutes: 240),
                    notes: "Half-life approximately 3.8-4.5 hours. CYP2D6 converts to hydromorphone (active)."
                ),
                metabolismPathway: [.cyp2d6, .cyp3a4],
                activeMetabolites: ["Hydromorphone (via CYP2D6, more potent)", "Norhydrocodone"],
                proteinBinding: PercentageRange(min: 25, max: 50),
                volumeOfDistribution: VolumeRange(minLPerKg: 3.3, maxLPerKg: 4.7),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Full agonist at mu-opioid receptors"
                )
            ],
            neurotransmitters: [.opioidSystem, .dopamine],
            riskLevel: .high,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "HIGH OVERDOSE RISK with CNS depressants.",
                "ACETAMINOPHEN TOXICITY: Products with APAP can cause liver failure if exceeding 3-4g/day.",
                "CYP2D6 ultra-rapid metabolizers produce more hydromorphone — increased risk.",
                "High abuse potential — gateway to heroin for many users.",
                "Physical dependence develops rapidly."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Pain relief",
                    "Euphoria",
                    "Relaxation",
                    "Anxiety reduction"
                ],
                sideEffects: [
                    "Nausea",
                    "Constipation",
                    "Drowsiness",
                    "Dizziness",
                    "Itching"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Irritability",
                    "Muscle aches",
                    "Insomnia"
                ],
                overdoseSymptoms: [
                    "Pinpoint pupils",
                    "Extreme drowsiness",
                    "Slow breathing",
                    "Loss of consciousness",
                    "Death"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var kratom: Substance {
        Substance(
            id: SubstanceIDs.kratom,
            name: "Kratom",
            commonNames: ["Kratom", "Mitragyna speciosa"],
            streetNames: ["Kratom", "Ketum", "Biak", "Thang"],
            category: .opioid,
            subcategory: "Atypical Opioid",
            description: "Kratom is a plant containing mitragynine and 7-hydroxymitragynine, which act on opioid receptors. At low doses it is stimulating; at higher doses it produces opioid-like effects. Legal status varies.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 20, max: 40, typical: 30)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 540, typicalMinutes: 360),
                    notes: "Mitragynine half-life approximately 3-9 hours. 7-hydroxymitragynine is more potent but less abundant."
                ),
                metabolismPathway: [.cyp3a4, .cyp2d6],
                activeMetabolites: ["7-hydroxymitragynine (13x more potent at mu receptors)"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Partial agonist at mu-opioid receptors (7-hydroxymitragynine is more potent)"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .antagonist,
                    description: "Antagonist at 5-HT2A receptors"
                ),
                MechanismOfAction(
                    system: .adrenergic,
                    action: .agonist,
                    description: "Alpha-2 adrenergic agonist (contributes to stimulant effects at low doses)"
                )
            ],
            neurotransmitters: [.opioidSystem, .serotonin, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .limited,
            warnings: [
                "⚠️ LIMITED RESEARCH: Long-term safety data is lacking.",
                "DOSE-DEPENDENT EFFECTS: Low doses = stimulant, high doses = opioid-like sedation.",
                "PHYSICAL DEPENDENCE develops with regular use — withdrawal is opioid-like.",
                "CONTAMINATION RISK: Unregulated products may contain adulterants or pathogens.",
                "Combining with other CNS depressants increases overdose risk.",
                "Some deaths reported, often involving other substances.",
                "CYP enzyme interactions possible with medications."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Pain relief",
                    "Mild euphoria",
                    "Energy (low doses)",
                    "Relaxation (higher doses)",
                    "Opioid withdrawal relief"
                ],
                sideEffects: [
                    "Nausea",
                    "Constipation",
                    "Dizziness",
                    "Sweating",
                    "Dry mouth"
                ],
                comedownEffects: [
                    "Irritability",
                    "Anxiety",
                    "Muscle aches",
                    "Insomnia"
                ],
                overdoseSymptoms: [
                    "Severe nausea and vomiting",
                    "Seizures (reported)",
                    "Respiratory depression (rare but possible)",
                    "Liver toxicity (with chronic use)"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var buprenorphine: Substance {
        Substance(
            id: SubstanceIDs.buprenorphine,
            name: "Buprenorphine",
            commonNames: ["Suboxone", "Subutex", "Buprenex", "Sublocade"],
            streetNames: ["Subs", "Bupe", "Strips", "Subbies"],
            category: .opioid,
            subcategory: "Partial Agonist",
            description: "Buprenorphine is a partial mu-opioid agonist and kappa antagonist used for opioid use disorder treatment and pain management. Its ceiling effect on respiratory depression makes overdose less likely than with full agonists.",
            routes: [.sublingual, .buccal, .transdermal, .intramuscular],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .sublingual: BioavailabilityRange(min: 30, max: 55, typical: 45),
                    .buccal: BioavailabilityRange(min: 46, max: 65, typical: 55),
                    .transdermal: BioavailabilityRange(min: 15, max: 15, typical: 15)
                ],
                onsetByRoute: [
                    .sublingual: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .transdermal: TimeRange(minMinutes: 720, maxMinutes: 1440, typicalMinutes: 1080)
                ],
                peakByRoute: [
                    .sublingual: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .sublingual: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 1440, maxMinutes: 2640, typicalMinutes: 2160),
                    notes: "Very long half-life (24-44 hours) allows once-daily dosing. High receptor affinity."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: ["Norbuprenorphine (active but lower potency)"],
                proteinBinding: PercentageRange(min: 96, max: 96),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.8, maxLPerKg: 5.3),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .partialAgonist,
                    description: "Partial agonist at mu-opioid receptors with ceiling effect; antagonist at kappa receptors"
                )
            ],
            neurotransmitters: [.opioidSystem],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleIII,
            dataQuality: .robust,
            warnings: [
                "PRECIPITATED WITHDRAWAL: If taken while other opioids are still active, can cause immediate severe withdrawal.",
                "Wait until in moderate withdrawal before starting buprenorphine.",
                "CEILING EFFECT provides some overdose protection, but combining with CNS depressants still dangerous.",
                "Suboxone contains naloxone to deter injection — IV use causes withdrawal.",
                "Diversion is common; proper medical supervision is important.",
                "Long half-life means missing doses doesn't cause immediate withdrawal."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Opioid withdrawal prevention",
                    "Craving reduction",
                    "Pain relief",
                    "Mild euphoria (ceiling effect)"
                ],
                sideEffects: [
                    "Constipation",
                    "Nausea",
                    "Headache",
                    "Sweating",
                    "Insomnia"
                ],
                comedownEffects: [
                    "Prolonged withdrawal (due to long half-life)",
                    "Anxiety",
                    "Muscle aches"
                ],
                overdoseSymptoms: [
                    "Respiratory depression (less than full agonists)",
                    "Sedation",
                    "Confusion",
                    "Small pupils"
                ]
            ),
            citations: [
                Citations.opioidPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }
}
