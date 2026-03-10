import Foundation

// MARK: - Prescription Misuse Substances

extension SubstanceDatabase {

    var prescriptionMisuseSubstances: [Substance] {
        [gabapentin, pregabalin, quetiapine, hydroxyzine, propranolol, clonidine]
    }

    private var gabapentin: Substance {
        Substance(
            id: SubstanceIDs.gabapentin,
            name: "Gabapentin",
            commonNames: ["Neurontin", "Gralise", "Gabapentin"],
            streetNames: ["Gabbies", "Johnnies", "Morontin"],
            category: .prescription,
            subcategory: "Gabapentinoid",
            description: "Gabapentin is an anticonvulsant increasingly misused for its sedative and euphoric effects at high doses. It binds to voltage-gated calcium channels and is often combined with opioids to enhance effects.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 27, max: 60, typical: 40)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 480, typicalMinutes: 420)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 300, maxMinutes: 420, typicalMinutes: 360),
                    notes: "Half-life 5-7 hours. Bioavailability decreases at higher doses (saturable absorption)."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 3, max: 3),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.6, maxLPerKg: 0.8),
                eliminationRoute: .renal,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .other,
                    action: .other,
                    description: "Binds to alpha-2-delta subunit of voltage-gated calcium channels, reducing neurotransmitter release"
                )
            ],
            neurotransmitters: [.glutamate, .gaba],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleV,
            dataQuality: .robust,
            warnings: [
                "RESPIRATORY DEPRESSION with opioids: FDA black box warning for combination.",
                "WITHDRAWAL: Dependence develops; withdrawal includes seizures.",
                "Often combined with opioids to enhance high — dangerous combination.",
                "Suicidal ideation risk (like all anticonvulsants).",
                "Dose must be reduced in kidney impairment.",
                "Staggered dosing (30+ minutes apart) increases absorption."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria (at high doses)",
                    "Relaxation",
                    "Anxiety reduction",
                    "Pain relief",
                    "Enhanced opioid effects"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Dizziness",
                    "Ataxia",
                    "Peripheral edema",
                    "Weight gain"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Insomnia",
                    "Nausea"
                ],
                overdoseSymptoms: [
                    "Respiratory depression (with opioids)",
                    "Extreme sedation",
                    "Coma"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.opioidBenzoInteraction
            ]
        )
    }

    private var pregabalin: Substance {
        Substance(
            id: SubstanceIDs.pregabalin,
            name: "Pregabalin",
            commonNames: ["Lyrica", "Pregabalin"],
            streetNames: ["Lyrica", "Budweiser", "Bud"],
            category: .prescription,
            subcategory: "Gabapentinoid",
            description: "Pregabalin is a gabapentinoid with higher potency and more predictable absorption than gabapentin. It has higher abuse potential and is Schedule V in the US.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 90, max: 90, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 90, typicalMinutes: 75)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 480, typicalMinutes: 420)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 300, maxMinutes: 420, typicalMinutes: 370),
                    notes: "Half-life 5-7 hours. Consistent bioavailability unlike gabapentin."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: VolumeRange(minLPerKg: 0.5, maxLPerKg: 0.5),
                eliminationRoute: .renal,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .other,
                    action: .other,
                    description: "Binds to alpha-2-delta subunit of voltage-gated calcium channels with higher affinity than gabapentin"
                )
            ],
            neurotransmitters: [.glutamate, .gaba],
            riskLevel: .high,
            legalStatus: .controlledScheduleV,
            dataQuality: .robust,
            warnings: [
                "HIGHER ABUSE POTENTIAL than gabapentin — more euphoric effects.",
                "RESPIRATORY DEPRESSION with opioids: FDA black box warning.",
                "SEVERE WITHDRAWAL: Can include seizures; requires medical taper.",
                "Often combined with opioids — major overdose contributor.",
                "Dose reduction required in kidney impairment.",
                "Suicidal ideation risk."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Relaxation",
                    "Anxiety reduction",
                    "Enhanced sociability",
                    "Pain relief"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Dizziness",
                    "Weight gain",
                    "Peripheral edema",
                    "Cognitive impairment"
                ],
                comedownEffects: [
                    "Anxiety",
                    "Insomnia",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Respiratory depression (with opioids)",
                    "Extreme sedation",
                    "Coma"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var quetiapine: Substance {
        Substance(
            id: SubstanceIDs.quetiapine,
            name: "Quetiapine",
            commonNames: ["Seroquel", "Quetiapine"],
            streetNames: ["Quell", "Susie-Q", "Baby heroin", "Q-ball"],
            category: .prescription,
            subcategory: "Atypical Antipsychotic",
            description: "Quetiapine is an atypical antipsychotic misused for its sedative effects. At low doses, antihistamine effects dominate, causing sedation without antipsychotic effects.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 9, max: 9, typical: 9)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 360, maxMinutes: 420, typicalMinutes: 390),
                    activeMetabolites: [
                        "Norquetiapine": TimeRange(minMinutes: 720, maxMinutes: 840, typicalMinutes: 780)
                    ],
                    notes: "Half-life ~6-7 hours for parent, 12-14 hours for active metabolite."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: ["Norquetiapine"],
                proteinBinding: PercentageRange(min: 83, max: 83),
                volumeOfDistribution: VolumeRange(minLPerKg: 10, maxLPerKg: 10),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .histamine,
                    action: .antagonist,
                    description: "Strong H1 antagonism causes sedation (primary effect at low doses)"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .antagonist,
                    description: "D2 antagonism (antipsychotic effect at higher doses)"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .antagonist,
                    description: "5-HT2A antagonism"
                )
            ],
            neurotransmitters: [.histamine, .dopamine, .serotonin],
            riskLevel: .moderate,
            legalStatus: .prescriptionOnly,
            dataQuality: .robust,
            warnings: [
                "METABOLIC EFFECTS: Weight gain, diabetes risk, lipid abnormalities with chronic use.",
                "QT PROLONGATION: Can cause dangerous heart rhythm changes.",
                "ORTHOSTATIC HYPOTENSION: Sudden drops in blood pressure.",
                "Combines poorly with alcohol and other sedatives.",
                "Often traded in jails/prisons as sleep aid.",
                "Extrapyramidal symptoms possible at higher doses."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Sedation",
                    "Sleep induction",
                    "Anxiety reduction",
                    "Calming"
                ],
                sideEffects: [
                    "Excessive sedation",
                    "Weight gain",
                    "Dry mouth",
                    "Constipation",
                    "Dizziness"
                ],
                comedownEffects: [
                    "Grogginess",
                    "Rebound insomnia"
                ],
                overdoseSymptoms: [
                    "Extreme sedation",
                    "Hypotension",
                    "QT prolongation",
                    "Seizures",
                    "Coma"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var hydroxyzine: Substance {
        Substance(
            id: SubstanceIDs.hydroxyzine,
            name: "Hydroxyzine",
            commonNames: ["Vistaril", "Atarax", "Hydroxyzine"],
            streetNames: [],
            category: .prescription,
            subcategory: "Antihistamine",
            description: "Hydroxyzine is a first-generation antihistamine with anxiolytic properties, sometimes used as a non-controlled alternative to benzodiazepines. It is occasionally misused for sedation.",
            routes: [.oral, .intramuscular],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 80, typical: 80)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .intramuscular: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 150)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 1200, maxMinutes: 1500, typicalMinutes: 1320),
                    activeMetabolites: [
                        "Cetirizine": TimeRange(minMinutes: 480, maxMinutes: 600, typicalMinutes: 540)
                    ],
                    notes: "Half-life 20-25 hours in adults. Metabolizes to cetirizine (Zyrtec)."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: ["Cetirizine"],
                proteinBinding: PercentageRange(min: 93, max: 93),
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .histamine,
                    action: .antagonist,
                    description: "H1 receptor antagonist causing sedation and anxiolysis"
                ),
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .antagonist,
                    description: "Anticholinergic effects"
                )
            ],
            neurotransmitters: [.histamine, .acetylcholine],
            riskLevel: .low,
            legalStatus: .prescriptionOnly,
            dataQuality: .robust,
            warnings: [
                "QT PROLONGATION: Risk of dangerous heart rhythm at high doses.",
                "ANTICHOLINERGIC EFFECTS: Dry mouth, urinary retention, confusion in elderly.",
                "Combines poorly with alcohol and other sedatives.",
                "Long half-life — next-day impairment possible.",
                "Not truly anxiolytic like benzos — less effective for panic."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Sedation",
                    "Mild anxiety reduction",
                    "Sleep induction",
                    "Itch relief"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Dry mouth",
                    "Headache",
                    "Constipation"
                ],
                comedownEffects: [
                    "Grogginess"
                ],
                overdoseSymptoms: [
                    "Extreme sedation",
                    "Seizures",
                    "QT prolongation",
                    "Anticholinergic toxicity"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var propranolol: Substance {
        Substance(
            id: SubstanceIDs.propranolol,
            name: "Propranolol",
            commonNames: ["Inderal", "Propranolol"],
            streetNames: [],
            category: .prescription,
            subcategory: "Beta-Blocker",
            description: "Propranolol is a non-selective beta-blocker used off-label for performance anxiety and sometimes misused to counteract stimulant side effects or anxiety.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 25, max: 35, typical: 30)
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
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                    notes: "Half-life 3-6 hours. High first-pass metabolism."
                ),
                metabolismPathway: [.cyp2d6, .cyp1a2],
                activeMetabolites: ["4-hydroxypropranolol"],
                proteinBinding: PercentageRange(min: 90, max: 95),
                volumeOfDistribution: VolumeRange(minLPerKg: 3.5, maxLPerKg: 5.6),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .adrenergic,
                    action: .antagonist,
                    description: "Non-selective beta-adrenergic receptor blocker"
                )
            ],
            neurotransmitters: [.norepinephrine],
            riskLevel: .low,
            legalStatus: .prescriptionOnly,
            dataQuality: .robust,
            warnings: [
                "DO NOT STOP ABRUPTLY after chronic use — can cause rebound hypertension.",
                "ASTHMA/COPD: Can trigger bronchospasm.",
                "DIABETES: May mask hypoglycemia symptoms.",
                "BRADYCARDIA: Can cause dangerously slow heart rate.",
                "Blocks physical anxiety symptoms but not psychological anxiety.",
                "Combining with stimulants may cause unopposed alpha stimulation."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Reduced physical anxiety symptoms",
                    "Slower heart rate",
                    "Reduced tremor",
                    "Performance anxiety relief"
                ],
                sideEffects: [
                    "Fatigue",
                    "Cold extremities",
                    "Bradycardia",
                    "Dizziness",
                    "GI upset"
                ],
                comedownEffects: [
                    "Possible rebound tachycardia"
                ],
                overdoseSymptoms: [
                    "Severe bradycardia",
                    "Hypotension",
                    "Heart failure",
                    "Bronchospasm",
                    "Seizures"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var clonidine: Substance {
        Substance(
            id: SubstanceIDs.clonidine,
            name: "Clonidine",
            commonNames: ["Catapres", "Kapvay", "Clonidine"],
            streetNames: ["C-pills"],
            category: .prescription,
            subcategory: "Alpha-2 Agonist",
            description: "Clonidine is an alpha-2 adrenergic agonist used for hypertension and ADHD, often used off-label for opioid withdrawal, anxiety, and insomnia. Occasionally misused for sedation.",
            routes: [.oral, .transdermal],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 70, max: 80, typical: 75),
                    .transdermal: BioavailabilityRange(min: 60, max: 60, typical: 60)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .transdermal: TimeRange(minMinutes: 1440, maxMinutes: 2880, typicalMinutes: 2160)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 480, maxMinutes: 840, typicalMinutes: 720),
                    notes: "Half-life 8-14 hours. Longer in renal impairment."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 20, max: 40),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.1, maxLPerKg: 2.1),
                eliminationRoute: .both,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .adrenergic,
                    action: .agonist,
                    description: "Alpha-2 adrenergic agonist, reduces sympathetic outflow from CNS"
                )
            ],
            neurotransmitters: [.norepinephrine],
            riskLevel: .moderate,
            legalStatus: .prescriptionOnly,
            dataQuality: .robust,
            warnings: [
                "REBOUND HYPERTENSION: Do NOT stop abruptly — can cause dangerous blood pressure spikes.",
                "HYPOTENSION: Can cause severe drops in blood pressure.",
                "Sedation is significant, especially initially.",
                "Useful for opioid withdrawal symptoms but doesn't treat underlying addiction.",
                "BRADYCARDIA: Can slow heart rate significantly.",
                "Potentiates sedatives and alcohol."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Sedation",
                    "Reduced anxiety",
                    "Opioid withdrawal relief",
                    "Blood pressure reduction",
                    "Improved sleep"
                ],
                sideEffects: [
                    "Drowsiness",
                    "Dry mouth",
                    "Dizziness",
                    "Constipation",
                    "Hypotension"
                ],
                comedownEffects: [
                    "Rebound anxiety",
                    "Rebound hypertension (if stopped abruptly)"
                ],
                overdoseSymptoms: [
                    "Severe hypotension",
                    "Bradycardia",
                    "Respiratory depression",
                    "Altered consciousness",
                    "Hypothermia"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
