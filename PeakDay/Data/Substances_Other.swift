import Foundation

// MARK: - Dissociative and Other Substances

extension SubstanceDatabase {

    var dissociativeSubstances: [Substance] {
        [ketamine, dxm, nitrousOxide, pcp, mxe]
    }

    var otherSubstances: [Substance] {
        // Note: Individual nicotine products (cigarettes, vapes, etc.) are in Substances_Nicotine.swift
        // Other miscellaneous substances can be added here
        []
    }

    private var ketamine: Substance {
        Substance(
            id: SubstanceIDs.ketamine,
            name: "Ketamine",
            commonNames: ["Ketamine", "Special K", "K"],
            streetNames: ["K", "Special K", "Ket", "Kit Kat", "Vitamin K"],
            category: .dissociative,
            description: "Ketamine is a dissociative anesthetic that blocks NMDA glutamate receptors. It produces a unique state of dissociation from body and environment. Recently approved for treatment-resistant depression (esketamine).",
            routes: [.insufflated, .intramuscular, .intravenous, .oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .insufflated: BioavailabilityRange(min: 25, max: 50, typical: 35),
                    .intramuscular: BioavailabilityRange(min: 93, max: 93, typical: 93),
                    .intravenous: BioavailabilityRange(min: 100, max: 100, typical: 100),
                    .oral: BioavailabilityRange(min: 16, max: 29, typical: 20)
                ],
                onsetByRoute: [
                    .insufflated: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 7),
                    .intramuscular: TimeRange(minMinutes: 3, maxMinutes: 5, typicalMinutes: 4),
                    .intravenous: TimeRange(minMinutes: 0.5, maxMinutes: 1, typicalMinutes: 0.75),
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .insufflated: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .intramuscular: TimeRange(minMinutes: 20, maxMinutes: 30, typicalMinutes: 25),
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                durationByRoute: [
                    .insufflated: TimeRange(minMinutes: 45, maxMinutes: 90, typicalMinutes: 60),
                    .intramuscular: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 150),
                    activeMetabolites: [
                        "Norketamine": TimeRange(minMinutes: 300, maxMinutes: 720, typicalMinutes: 480)
                    ],
                    notes: "Half-life is 2-3 hours for ketamine, 5-12 hours for norketamine metabolite which has ~30% activity."
                ),
                metabolismPathway: [.cyp3a4, .cyp2b6],
                activeMetabolites: ["Norketamine (1/3 potency of parent)"],
                proteinBinding: PercentageRange(min: 20, max: 50),
                volumeOfDistribution: VolumeRange(minLPerKg: 2, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "Non-competitive antagonist at NMDA glutamate receptors (primary mechanism)"
                ),
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Weak agonist at opioid receptors (contributes to analgesia)"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Weak dopamine reuptake inhibition"
                )
            ],
            neurotransmitters: [.glutamate, .dopamine, .opioidSystem],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleIII,
            dataQuality: .robust,
            warnings: [
                "KETAMINE + ALCOHOL OR OTHER DEPRESSANTS: Increases risk of respiratory depression and vomiting while unconscious.",
                "K-HOLE: High doses cause complete dissociation—user may be unable to move or respond.",
                "Aspiration risk if vomiting while dissociated.",
                "Chronic use causes severe bladder damage (ketamine cystitis) and cognitive impairment.",
                "Increases heart rate and blood pressure—caution with cardiovascular conditions.",
                "Tolerance develops rapidly with frequent use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Dissociation from body",
                    "Pain relief",
                    "Euphoria",
                    "Visual distortions",
                    "Antidepressant effects (emerging use)"
                ],
                sideEffects: [
                    "Impaired coordination",
                    "Slurred speech",
                    "Nausea",
                    "Increased heart rate",
                    "Confusion",
                    "Amnesia"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Cognitive fog",
                    "Depression (with chronic use)"
                ],
                overdoseSymptoms: [
                    "Complete unresponsiveness (K-hole)",
                    "Vomiting",
                    "Respiratory depression (especially with other depressants)",
                    "Cardiovascular complications"
                ]
            ),
            citations: [
                Citations.ketaminePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var dxm: Substance {
        Substance(
            id: SubstanceIDs.dxm,
            name: "DXM (Dextromethorphan)",
            commonNames: ["DXM", "Dextromethorphan", "Robitussin"],
            streetNames: ["Robo", "Dex", "Skittles", "Triple C", "Robotripping"],
            category: .dissociative,
            description: "DXM is an over-the-counter cough suppressant that at high doses produces dissociative effects. It acts on multiple receptor systems and has complex pharmacology dependent on CYP2D6 metabolism.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 11, max: 100, typical: 50)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    activeMetabolites: [
                        "Dextrorphan": TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                    ],
                    notes: "CYP2D6 converts DXM to dextrorphan (primary NMDA antagonist). Poor metabolizers experience longer, more intense effects from DXM itself."
                ),
                metabolismPathway: [.cyp2d6, .cyp3a4],
                activeMetabolites: ["Dextrorphan (primary active metabolite, NMDA antagonist)"],
                proteinBinding: nil,
                volumeOfDistribution: VolumeRange(minLPerKg: 5, maxLPerKg: 6),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "NMDA receptor antagonist (primarily via dextrorphan metabolite)"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .reuptakeInhibitor,
                    description: "Serotonin reuptake inhibitor—creates serotonin syndrome risk"
                ),
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .agonist,
                    description: "Sigma-1 receptor agonist"
                )
            ],
            neurotransmitters: [.glutamate, .serotonin, .opioidSystem],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "SEROTONIN SYNDROME: DXM + SSRIs, MAOIs, or other serotonergics can cause potentially fatal serotonin syndrome.",
                "CYP2D6 POOR METABOLIZERS: Experience much stronger effects; 5-10% of Caucasians are poor metabolizers.",
                "OTC PRODUCTS CONTAIN OTHER INGREDIENTS: Acetaminophen causes liver failure; guaifenesin causes nausea; antihistamines compound CNS depression.",
                "USE ONLY PRODUCTS CONTAINING DXM AS SOLE ACTIVE INGREDIENT.",
                "Four 'plateaus' of effects at increasing doses; higher plateaus involve complete dissociation.",
                "Can cause hyperthermia and serotonin-like toxicity at high doses."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Dissociation",
                    "Visual disturbances",
                    "Music enhancement",
                    "Introspection"
                ],
                sideEffects: [
                    "Nausea and vomiting",
                    "Itching (histamine release)",
                    "Impaired coordination",
                    "Sweating",
                    "Rapid heart rate",
                    "Confusion"
                ],
                comedownEffects: [
                    "Fatigue",
                    "'Afterglow' or extended cognitive effects",
                    "GI discomfort"
                ],
                overdoseSymptoms: [
                    "Serotonin syndrome symptoms",
                    "Seizures",
                    "Respiratory depression",
                    "Extreme confusion",
                    "Hyperthermia",
                    "Coma"
                ]
            ),
            citations: [
                Citations.serotoninSyndrome,
                Citations.goodmanGilman
            ]
        )
    }

    private var nitrousOxide: Substance {
        Substance(
            id: SubstanceIDs.nitrousOxide,
            name: "Nitrous Oxide",
            commonNames: ["Nitrous", "Laughing gas", "N2O"],
            streetNames: ["Whippets", "Hippy crack", "Nos", "Balloons"],
            category: .dissociative,
            description: "Nitrous oxide is a dissociative anesthetic with very rapid onset and offset. It works through NMDA antagonism and GABA modulation. Commonly abused via whipped cream chargers.",
            routes: [.inhaled],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .inhaled: BioavailabilityRange(min: 100, max: 100, typical: 100)
                ],
                onsetByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25)
                ],
                peakByRoute: [
                    .inhaled: TimeRange(minMinutes: 0.5, maxMinutes: 1, typicalMinutes: 0.5)
                ],
                durationByRoute: [
                    .inhaled: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 3, maxMinutes: 5, typicalMinutes: 5),
                    notes: "Extremely rapid elimination through exhalation. Not metabolized—eliminated unchanged."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .pulmonary,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "NMDA receptor antagonist"
                ),
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Positive modulation of GABA-A receptors"
                ),
                MechanismOfAction(
                    system: .opioidSystem,
                    action: .releaser,
                    description: "Stimulates endogenous opioid release"
                )
            ],
            neurotransmitters: [.glutamate, .gaba, .opioidSystem],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "ASPHYXIATION RISK: Never inhale from pressurized source directly; never use plastic bag over head.",
                "VITAMIN B12 DEPLETION: Chronic use inactivates B12, causing potentially irreversible nerve damage.",
                "Never use while standing—sudden loss of consciousness can cause falls.",
                "Frostbite risk from cold gas directly from charger.",
                "Hypoxia (oxygen deprivation) occurs if not mixed with adequate oxygen.",
                "Combining with other depressants increases risks."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Dissociation",
                    "Sound distortion",
                    "Tingling sensations",
                    "Brief but intense high"
                ],
                sideEffects: [
                    "Dizziness",
                    "Loss of coordination",
                    "Nausea",
                    "Headache",
                    "Tingling in extremities"
                ],
                comedownEffects: [
                    "Rapid return to baseline",
                    "Headache (with heavy use)"
                ],
                overdoseSymptoms: [
                    "Loss of consciousness",
                    "Hypoxia (blue lips)",
                    "Falls and trauma",
                    "Death from asphyxiation"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var pcp: Substance {
        Substance(
            id: SubstanceIDs.pcp,
            name: "PCP",
            commonNames: ["PCP", "Phencyclidine", "Angel Dust"],
            streetNames: ["Angel Dust", "Wet", "Sherm", "Love Boat", "Hog", "Embalming Fluid"],
            category: .dissociative,
            description: "PCP (phencyclidine) is a powerful dissociative anesthetic originally developed for surgical use. It produces profound dissociation, analgesia, and behavioral effects. Known for unpredictable and sometimes violent reactions.",
            routes: [.smoked, .oral, .insufflated, .intramuscular],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 25, max: 50, typical: 40),
                    .oral: BioavailabilityRange(min: 50, max: 90, typical: 70),
                    .insufflated: BioavailabilityRange(min: 70, max: 90, typical: 80)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 2, maxMinutes: 5, typicalMinutes: 3),
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .insufflated: TimeRange(minMinutes: 3, maxMinutes: 10, typicalMinutes: 5)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360),
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 420, maxMinutes: 1260, typicalMinutes: 720),
                    notes: "Very long half-life (7-21+ hours). Highly lipophilic—stores in fat tissue, can release days later."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 65, max: 65),
                volumeOfDistribution: VolumeRange(minLPerKg: 6, maxLPerKg: 6),
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "Non-competitive NMDA receptor antagonist (primary mechanism)"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Dopamine reuptake inhibition (contributes to agitation)"
                ),
                MechanismOfAction(
                    system: .sigma,
                    action: .agonist,
                    description: "Sigma receptor agonist"
                )
            ],
            neurotransmitters: [.glutamate, .dopamine, .acetylcholine],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "🚨 UNPREDICTABLE EFFECTS: Commonly causes agitation, aggression, and bizarre behavior.",
                "🚨 SUPERHUMAN STRENGTH PERCEPTION: Users may injure themselves or others without feeling pain.",
                "VERY LONG DURATION: Effects can last 4-8+ hours; residual effects for days.",
                "Psychotic symptoms can persist for weeks after use.",
                "ANALGESIA: Users cannot feel injuries they sustain.",
                "Frequently causes hyperthermia and rhabdomyolysis.",
                "Often adulterated with other substances or applied to plant material.",
                "Interaction with other substances is extremely dangerous."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Dissociation",
                    "Euphoria (some users)",
                    "Numbness",
                    "Altered perception"
                ],
                sideEffects: [
                    "Agitation",
                    "Nystagmus (characteristic eye movement)",
                    "Elevated blood pressure",
                    "Elevated heart rate",
                    "Rigid muscles",
                    "Sweating"
                ],
                comedownEffects: [
                    "Extended confusion (days)",
                    "Depression",
                    "Memory problems",
                    "Flashbacks"
                ],
                overdoseSymptoms: [
                    "Seizures",
                    "Coma",
                    "Hyperthermia",
                    "Rhabdomyolysis",
                    "Respiratory depression",
                    "Hypertensive crisis",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var mxe: Substance {
        Substance(
            id: SubstanceIDs.mxe,
            name: "MXE",
            commonNames: ["MXE", "Methoxetamine"],
            streetNames: ["Mexxy", "M-ket", "Roflcoptr", "Special M"],
            category: .dissociative,
            subcategory: "Research Chemical",
            description: "MXE (methoxetamine) is a designer dissociative structurally related to ketamine and PCP. It has longer duration than ketamine and reportedly less bladder toxicity, though this is not proven.",
            routes: [.insufflated, .oral, .sublingual],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .insufflated: BioavailabilityRange(min: 60, max: 80, typical: 70),
                    .oral: BioavailabilityRange(min: 40, max: 60, typical: 50),
                    .sublingual: BioavailabilityRange(min: 50, max: 70, typical: 60)
                ],
                onsetByRoute: [
                    .insufflated: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10),
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 30),
                    .sublingual: TimeRange(minMinutes: 10, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .insufflated: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .insufflated: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240),
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 270),
                    notes: "Longer duration than ketamine. Limited pharmacokinetic data available."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "NMDA receptor antagonist (higher affinity than ketamine)"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .reuptakeInhibitor,
                    description: "Serotonin reuptake inhibitor — creates serotonin syndrome risk"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Dopamine reuptake inhibitor"
                )
            ],
            neurotransmitters: [.glutamate, .serotonin, .dopamine],
            riskLevel: .high,
            legalStatus: .controlledScheduleI,
            dataQuality: .veryLimited,
            warnings: [
                "⚠️ VERY LIMITED DATA: Research chemical with minimal human safety data.",
                "SEROTONIN SYNDROME RISK: Do NOT combine with SSRIs, MAOIs, or MDMA.",
                "Longer duration than ketamine — harder to manage adverse reactions.",
                "'M-hole' is more difficult to navigate than 'K-hole'.",
                "Potency varies significantly between batches.",
                "Mania-like states reported in some users.",
                "Compulsive redosing common.",
                "Cerebellar toxicity suspected with chronic use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Dissociation",
                    "Euphoria",
                    "Introspection",
                    "Visual effects",
                    "Warm body feeling"
                ],
                sideEffects: [
                    "Impaired coordination",
                    "Nausea",
                    "Confusion",
                    "Elevated heart rate",
                    "Mania-like symptoms"
                ],
                comedownEffects: [
                    "Extended cognitive fog",
                    "Fatigue",
                    "Depression"
                ],
                overdoseSymptoms: [
                    "Complete unresponsiveness",
                    "Serotonin syndrome (with serotonergics)",
                    "Respiratory depression",
                    "Cardiovascular complications"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.serotoninSyndrome
            ]
        )
    }

    private var nicotine: Substance {
        Substance(
            id: SubstanceIDs.nicotine,
            name: "Nicotine",
            commonNames: ["Nicotine", "Cigarettes", "Vape"],
            streetNames: ["Smokes", "Cigs", "Darts", "Vape"],
            category: .stimulant,
            description: "Nicotine is a highly addictive stimulant found in tobacco. It acts on nicotinic acetylcholine receptors and causes both stimulant and relaxant effects depending on dose and tolerance.",
            routes: [.smoked, .vaporized, .transdermal, .oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 20, max: 40, typical: 30),
                    .vaporized: BioavailabilityRange(min: 20, max: 50, typical: 35),
                    .transdermal: BioavailabilityRange(min: 75, max: 100, typical: 82),
                    .oral: BioavailabilityRange(min: 20, max: 45, typical: 30)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.1, maxMinutes: 0.25, typicalMinutes: 0.15),
                    .vaporized: TimeRange(minMinutes: 0.1, maxMinutes: 0.25, typicalMinutes: 0.15),
                    .transdermal: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15),
                    .transdermal: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 40),
                    .transdermal: TimeRange(minMinutes: 1440, maxMinutes: 1440, typicalMinutes: 1440)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    activeMetabolites: [
                        "Cotinine": TimeRange(minMinutes: 840, maxMinutes: 1260, typicalMinutes: 1080)
                    ],
                    notes: "Nicotine half-life is 1-3 hours. Cotinine (used for drug testing) has half-life of 14-21 hours."
                ),
                metabolismPathway: [.cyp2a6],
                activeMetabolites: ["Cotinine (minor activity, biomarker)"],
                proteinBinding: PercentageRange(min: 5, max: 5),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .agonist,
                    description: "Agonist at nicotinic acetylcholine receptors (nAChRs)"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Stimulates dopamine release in reward pathways via nAChR activation"
                )
            ],
            neurotransmitters: [.acetylcholine, .dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "HIGHLY ADDICTIVE: Physical dependence develops rapidly.",
                "Smoking delivers nicotine with thousands of other harmful chemicals.",
                "Cardiovascular effects: increases heart rate and blood pressure.",
                "CYP2A6 variations affect metabolism—slow metabolizers smoke less.",
                "Vaping is not risk-free; long-term effects still being studied.",
                "Withdrawal symptoms include irritability, anxiety, difficulty concentrating."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Alertness",
                    "Relaxation (in tolerant users)",
                    "Concentration improvement",
                    "Appetite suppression",
                    "Stress relief (withdrawal relief)"
                ],
                sideEffects: [
                    "Increased heart rate",
                    "Dizziness (non-tolerant)",
                    "Nausea (non-tolerant)",
                    "Vasoconstriction"
                ],
                comedownEffects: [
                    "Cravings",
                    "Irritability",
                    "Difficulty concentrating"
                ],
                overdoseSymptoms: [
                    "Severe nausea and vomiting",
                    "Seizures",
                    "Respiratory failure",
                    "Cardiovascular collapse"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
