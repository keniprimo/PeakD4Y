import Foundation

// MARK: - Nicotine Substance Variants

extension SubstanceDatabase {

    var nicotineSubstances: [Substance] {
        [cigarettes, vapeNicotine, cigars, chewingTobacco, nicotinePouches]
    }

    private var cigarettes: Substance {
        Substance(
            id: SubstanceIDs.cigarettes,
            name: "Cigarettes",
            commonNames: ["Cigarettes", "Tobacco"],
            streetNames: ["Smokes", "Cigs", "Darts", "Stogies", "Cancer sticks"],
            category: .stimulant,
            subcategory: "Tobacco",
            description: "Cigarettes deliver nicotine via combustion of tobacco. They contain thousands of chemicals including carcinogens and are the leading cause of preventable death worldwide.",
            routes: [.smoked],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 20, max: 40, typical: 30)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.1, maxMinutes: 0.25, typicalMinutes: 0.15)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 40)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Nicotine half-life 1-3 hours. Cotinine used for testing has 14-21 hour half-life."
                ),
                metabolismPathway: [.cyp2a6],
                activeMetabolites: ["Cotinine (biomarker)"],
                proteinBinding: PercentageRange(min: 5, max: 5),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .agonist,
                    description: "Nicotinic acetylcholine receptor agonist"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Stimulates dopamine release in reward pathways"
                )
            ],
            neurotransmitters: [.acetylcholine, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "LEADING CAUSE OF PREVENTABLE DEATH: Causes cancer, heart disease, stroke, lung diseases.",
                "HIGHLY ADDICTIVE: Physical dependence develops rapidly.",
                "Smoke contains 7000+ chemicals, 70+ known carcinogens.",
                "Secondhand smoke harms others.",
                "CARDIOVASCULAR: Increases heart rate and blood pressure, promotes atherosclerosis.",
                "Pregnancy: Causes low birth weight, premature birth, SIDS."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Alertness",
                    "Relaxation (in tolerant users)",
                    "Stress relief (withdrawal relief)",
                    "Appetite suppression",
                    "Concentration"
                ],
                sideEffects: [
                    "Increased heart rate",
                    "Vasoconstriction",
                    "Cough",
                    "Bad breath",
                    "Stained teeth"
                ],
                comedownEffects: [
                    "Cravings",
                    "Irritability",
                    "Anxiety",
                    "Difficulty concentrating"
                ],
                overdoseSymptoms: [
                    "Severe nausea",
                    "Vomiting",
                    "Seizures",
                    "Cardiovascular collapse"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var vapeNicotine: Substance {
        Substance(
            id: SubstanceIDs.vapeNicotine,
            name: "Vape / E-Cigarettes",
            commonNames: ["Vape", "E-cigarettes", "JUUL", "Puff bars"],
            streetNames: ["Vape", "Hitting the vape", "JUULing", "Puffing"],
            category: .stimulant,
            subcategory: "Nicotine Salt",
            description: "E-cigarettes vaporize nicotine liquid (often nicotine salts) for inhalation. Modern devices can deliver high nicotine concentrations rapidly. Long-term health effects still being studied.",
            routes: [.vaporized],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .vaporized: BioavailabilityRange(min: 20, max: 50, typical: 35)
                ],
                onsetByRoute: [
                    .vaporized: TimeRange(minMinutes: 0.1, maxMinutes: 0.25, typicalMinutes: 0.15)
                ],
                peakByRoute: [
                    .vaporized: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                durationByRoute: [
                    .vaporized: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 40)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Same nicotine pharmacokinetics as cigarettes. Nicotine salts may deliver higher peaks."
                ),
                metabolismPathway: [.cyp2a6],
                activeMetabolites: ["Cotinine"],
                proteinBinding: PercentageRange(min: 5, max: 5),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .agonist,
                    description: "Nicotinic acetylcholine receptor agonist"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Stimulates dopamine release"
                )
            ],
            neurotransmitters: [.acetylcholine, .dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .moderate,
            warnings: [
                "NOT RISK-FREE: Contains nicotine, which is highly addictive.",
                "UNKNOWN LONG-TERM RISKS: Vaping hasn't existed long enough to know full health impacts.",
                "EVALI: Vaping-associated lung injury has caused hospitalizations and deaths (often linked to THC additives).",
                "Nicotine salt formulations can deliver very high nicotine doses.",
                "Youth epidemic: Designed to appeal to young people.",
                "Harmful during pregnancy."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Alertness",
                    "Relaxation",
                    "Stress relief",
                    "Appetite suppression",
                    "Flavored experience"
                ],
                sideEffects: [
                    "Throat irritation",
                    "Cough",
                    "Increased heart rate",
                    "Headache",
                    "Dizziness (high nicotine)"
                ],
                comedownEffects: [
                    "Cravings",
                    "Irritability",
                    "Difficulty concentrating"
                ],
                overdoseSymptoms: [
                    "Severe nausea",
                    "Vomiting",
                    "Seizures",
                    "Nicotine poisoning"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var cigars: Substance {
        Substance(
            id: SubstanceIDs.cigars,
            name: "Cigars",
            commonNames: ["Cigars", "Cigarillos", "Little cigars"],
            streetNames: ["Stogies", "Blunts (emptied for cannabis)"],
            category: .stimulant,
            subcategory: "Tobacco",
            description: "Cigars contain fermented tobacco wrapped in tobacco leaf. While often not inhaled, nicotine is absorbed through oral mucosa. Cigarillos and small cigars are often inhaled like cigarettes.",
            routes: [.smoked, .buccal],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 20, max: 40, typical: 30),
                    .buccal: BioavailabilityRange(min: 20, max: 40, typical: 30)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.5, maxMinutes: 2, typicalMinutes: 1),
                    .buccal: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Same nicotine pharmacokinetics. Large cigars contain much more tobacco than cigarettes."
                ),
                metabolismPathway: [.cyp2a6],
                activeMetabolites: ["Cotinine"],
                proteinBinding: PercentageRange(min: 5, max: 5),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .agonist,
                    description: "Nicotinic acetylcholine receptor agonist"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Stimulates dopamine release"
                )
            ],
            neurotransmitters: [.acetylcholine, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "NOT SAFER THAN CIGARETTES: Causes cancers of mouth, throat, esophagus, larynx.",
                "A single large cigar can contain as much tobacco as a pack of cigarettes.",
                "Inhaling cigar smoke poses same risks as cigarettes.",
                "Oral absorption still delivers nicotine and carcinogens.",
                "Cardiovascular risks even without inhalation.",
                "Often used as 'blunt wraps' for cannabis."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Relaxation",
                    "Social ritual",
                    "Mild nicotine effects",
                    "Taste experience"
                ],
                sideEffects: [
                    "Nausea (if too much)",
                    "Dizziness",
                    "Bad breath",
                    "Mouth irritation"
                ],
                comedownEffects: [
                    "Cravings",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Severe nausea",
                    "Vomiting",
                    "Nicotine poisoning"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var chewingTobacco: Substance {
        Substance(
            id: SubstanceIDs.chewingTobacco,
            name: "Chewing Tobacco / Dip",
            commonNames: ["Dip", "Chew", "Snuff", "Smokeless tobacco"],
            streetNames: ["Dip", "Chew", "Chaw", "Plug", "Lipper"],
            category: .stimulant,
            subcategory: "Smokeless Tobacco",
            description: "Smokeless tobacco (chewing tobacco, dip, snuff) delivers nicotine through oral mucosa absorption. It causes oral cancers and gum disease but avoids lung damage from smoking.",
            routes: [.buccal],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .buccal: BioavailabilityRange(min: 30, max: 50, typical: 40)
                ],
                onsetByRoute: [
                    .buccal: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .buccal: TimeRange(minMinutes: 20, maxMinutes: 40, typicalMinutes: 30)
                ],
                durationByRoute: [
                    .buccal: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Slower absorption than smoking but more sustained nicotine levels."
                ),
                metabolismPathway: [.cyp2a6],
                activeMetabolites: ["Cotinine"],
                proteinBinding: PercentageRange(min: 5, max: 5),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .agonist,
                    description: "Nicotinic acetylcholine receptor agonist"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Stimulates dopamine release"
                )
            ],
            neurotransmitters: [.acetylcholine, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "ORAL CANCER: Major risk factor for mouth, throat, and esophageal cancer.",
                "GUM DISEASE: Causes gum recession, tooth decay, and tooth loss.",
                "HIGHLY ADDICTIVE: Same nicotine addiction as cigarettes.",
                "Contains carcinogens (tobacco-specific nitrosamines).",
                "NOT A SAFE ALTERNATIVE to smoking.",
                "Cardiovascular risks remain."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Alertness",
                    "Relaxation",
                    "Sustained nicotine",
                    "No smoke inhalation",
                    "Discreet use"
                ],
                sideEffects: [
                    "Mouth sores",
                    "Gum recession",
                    "Increased salivation",
                    "Tooth discoloration",
                    "Bad breath"
                ],
                comedownEffects: [
                    "Cravings",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Severe nausea",
                    "Vomiting",
                    "Nicotine poisoning"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var nicotinePouches: Substance {
        Substance(
            id: SubstanceIDs.nicotinePouches,
            name: "Nicotine Pouches",
            commonNames: ["Zyn", "On!", "Velo", "Rogue", "Nicotine pouches"],
            streetNames: ["Zyns"],
            category: .stimulant,
            subcategory: "Tobacco-free Nicotine",
            description: "Nicotine pouches are tobacco-free products containing synthetic or extracted nicotine, placed between lip and gum. They avoid tobacco's carcinogens but still deliver addictive nicotine.",
            routes: [.buccal],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .buccal: BioavailabilityRange(min: 30, max: 50, typical: 40)
                ],
                onsetByRoute: [
                    .buccal: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .buccal: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                durationByRoute: [
                    .buccal: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Standard nicotine pharmacokinetics."
                ),
                metabolismPathway: [.cyp2a6],
                activeMetabolites: ["Cotinine"],
                proteinBinding: PercentageRange(min: 5, max: 5),
                volumeOfDistribution: VolumeRange(minLPerKg: 2.5, maxLPerKg: 3),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .agonist,
                    description: "Nicotinic acetylcholine receptor agonist"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Stimulates dopamine release"
                )
            ],
            neurotransmitters: [.acetylcholine, .dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .limited,
            warnings: [
                "HIGHLY ADDICTIVE: Same nicotine addiction potential as other products.",
                "NOT RISK-FREE: Cardiovascular effects of nicotine remain.",
                "LIMITED LONG-TERM DATA: Product category is relatively new.",
                "May cause gum irritation and recession.",
                "Appeal to youth due to flavors and discreteness.",
                "Harmful during pregnancy."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Alertness",
                    "Relaxation",
                    "No smoke or vapor",
                    "Discreet use",
                    "Flavored experience"
                ],
                sideEffects: [
                    "Gum irritation",
                    "Hiccups",
                    "Nausea (especially first-time users)",
                    "Increased heart rate"
                ],
                comedownEffects: [
                    "Cravings",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Severe nausea",
                    "Vomiting",
                    "Dizziness",
                    "Nicotine poisoning"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
