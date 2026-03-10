import Foundation

// MARK: - Nootropic Substances

extension SubstanceDatabase {

    var nootropicSubstances: [Substance] {
        [piracetam, aniracetam, noopept, lionsMane, ashwagandha, microdoseLSD, microdosePsilocybin]
    }

    private var piracetam: Substance {
        Substance(
            id: SubstanceIDs.piracetam,
            name: "Piracetam",
            commonNames: ["Piracetam", "Nootropil"],
            streetNames: [],
            category: .nootropic,
            subcategory: "Racetam",
            description: "Piracetam is the original racetam nootropic, developed in the 1960s. It modulates AMPA receptors and may enhance membrane fluidity. Evidence for cognitive enhancement in healthy individuals is limited.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 95, max: 100, typical: 98)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 90, typicalMinutes: 75)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300),
                    notes: "Half-life 4-6 hours. Not metabolized — excreted unchanged in urine."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: VolumeRange(minLPerKg: 0.6, maxLPerKg: 0.6),
                eliminationRoute: .renal,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .allostericModulator,
                    description: "Positive allosteric modulator of AMPA receptors"
                ),
                MechanismOfAction(
                    system: .acetylcholine,
                    action: .other,
                    description: "May enhance cholinergic function indirectly"
                )
            ],
            neurotransmitters: [.glutamate, .acetylcholine],
            riskLevel: .low,
            legalStatus: .unscheduled,
            dataQuality: .moderate,
            warnings: [
                "LIMITED EVIDENCE: Benefits in healthy individuals not well-established.",
                "May cause headaches if taken without choline source.",
                "High doses required (2-4g typical) compared to other racetams.",
                "Not FDA-approved in US; prescription in some countries.",
                "Anticoagulant effects possible — caution with blood thinners."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Enhanced memory (claimed)",
                    "Improved focus",
                    "Verbal fluency",
                    "Mental clarity"
                ],
                sideEffects: [
                    "Headache (common without choline)",
                    "Insomnia",
                    "Anxiety",
                    "GI upset"
                ],
                comedownEffects: [
                    "Mild fatigue"
                ],
                overdoseSymptoms: [
                    "No serious overdose symptoms reported",
                    "Possible anxiety and insomnia"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var aniracetam: Substance {
        Substance(
            id: SubstanceIDs.aniracetam,
            name: "Aniracetam",
            commonNames: ["Aniracetam", "Draganon", "Ampamet"],
            streetNames: [],
            category: .nootropic,
            subcategory: "Racetam",
            description: "Aniracetam is a fat-soluble racetam often claimed to have anxiolytic effects in addition to cognitive enhancement. It has higher potency than piracetam but shorter duration.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 8, max: 15, typical: 10)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 45, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 60, maxMinutes: 150, typicalMinutes: 90),
                    notes: "Very short half-life (1-2.5 hours). Must take with fat for absorption."
                ),
                metabolismPathway: [],
                activeMetabolites: ["N-anisoyl-GABA", "p-anisic acid"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .high
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .allostericModulator,
                    description: "AMPA receptor positive modulator"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .agonist,
                    description: "May affect dopaminergic transmission"
                )
            ],
            neurotransmitters: [.glutamate, .dopamine, .acetylcholine],
            riskLevel: .low,
            legalStatus: .unscheduled,
            dataQuality: .limited,
            warnings: [
                "LOW BIOAVAILABILITY: Must take with fat/lipid source.",
                "Short duration — multiple doses per day often needed.",
                "Limited evidence in healthy humans.",
                "May cause headaches without choline supplementation.",
                "Possible interactions with other medications unclear."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Reduced anxiety (claimed)",
                    "Enhanced creativity",
                    "Improved verbal fluency",
                    "Memory enhancement"
                ],
                sideEffects: [
                    "Headache",
                    "Anxiety (paradoxically in some)",
                    "Insomnia",
                    "GI upset"
                ],
                comedownEffects: [
                    "Return to baseline"
                ],
                overdoseSymptoms: [
                    "No serious overdose symptoms reported"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var noopept: Substance {
        Substance(
            id: SubstanceIDs.noopept,
            name: "Noopept",
            commonNames: ["Noopept", "N-phenylacetyl-L-prolylglycine ethyl ester", "GVS-111"],
            streetNames: [],
            category: .nootropic,
            subcategory: "Peptide-derived",
            description: "Noopept is a synthetic peptide-derived nootropic developed in Russia. It is 1000x more potent than piracetam by weight and may have neuroprotective properties.",
            routes: [.oral, .sublingual, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 10, max: 20, typical: 15),
                    .sublingual: BioavailabilityRange(min: 20, max: 40, typical: 30),
                    .insufflated: BioavailabilityRange(min: 30, max: 50, typical: 40)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .sublingual: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10),
                    .insufflated: TimeRange(minMinutes: 2, maxMinutes: 10, typicalMinutes: 5)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    notes: "Very short half-life. Rapidly converted to cycloprolylglycine (active)."
                ),
                metabolismPathway: [],
                activeMetabolites: ["Cycloprolylglycine"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .glutamate,
                    action: .allostericModulator,
                    description: "Modulates AMPA and NMDA receptors"
                ),
                MechanismOfAction(
                    system: .other,
                    action: .other,
                    description: "Increases NGF and BDNF expression (neuroprotective)"
                )
            ],
            neurotransmitters: [.glutamate, .acetylcholine],
            riskLevel: .low,
            legalStatus: .unscheduled,
            dataQuality: .limited,
            warnings: [
                "LIMITED RESEARCH: Most studies are from Russia; limited Western data.",
                "Very low doses (10-30mg) — easy to overdose if not careful.",
                "May cause irritability at higher doses.",
                "Long-term safety not established.",
                "Quality varies between suppliers."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Enhanced memory",
                    "Improved focus",
                    "Mental clarity",
                    "Neuroprotection (claimed)"
                ],
                sideEffects: [
                    "Irritability",
                    "Headache",
                    "Insomnia",
                    "Brain fog (paradoxically in some)"
                ],
                comedownEffects: [
                    "Mild fatigue"
                ],
                overdoseSymptoms: [
                    "Irritability",
                    "Overstimulation"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var lionsMane: Substance {
        Substance(
            id: SubstanceIDs.lionsMane,
            name: "Lion's Mane Mushroom",
            commonNames: ["Lion's Mane", "Hericium erinaceus", "Yamabushitake"],
            streetNames: [],
            category: .nootropic,
            subcategory: "Natural/Fungal",
            description: "Lion's Mane is an edible mushroom containing hericenones and erinacines that may stimulate nerve growth factor (NGF) production. Used traditionally in East Asia for cognitive and nerve health.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 30, max: 60, typical: 45)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 360, typicalMinutes: 240)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                    notes: "Effects may accumulate over weeks of supplementation. Full benefits require consistent use."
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
                    system: .other,
                    action: .other,
                    description: "Stimulates NGF (nerve growth factor) and BDNF production"
                )
            ],
            neurotransmitters: [],
            riskLevel: .low,
            legalStatus: .legal,
            dataQuality: .limited,
            warnings: [
                "LIMITED CLINICAL DATA: Most evidence is from animal studies.",
                "Effects develop over weeks — not acute cognitive enhancement.",
                "Quality varies significantly between products.",
                "May affect blood clotting — caution before surgery.",
                "Possible allergic reactions in mushroom-sensitive individuals."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Improved memory (over time)",
                    "Nerve regeneration support",
                    "Reduced anxiety (some studies)",
                    "Cognitive protection"
                ],
                sideEffects: [
                    "GI discomfort",
                    "Itchy skin (rare)",
                    "Allergic reaction (rare)"
                ],
                comedownEffects: [
                    "None typically reported"
                ],
                overdoseSymptoms: [
                    "GI upset",
                    "Allergic reaction"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var ashwagandha: Substance {
        Substance(
            id: SubstanceIDs.ashwagandha,
            name: "Ashwagandha",
            commonNames: ["Ashwagandha", "Withania somnifera", "Indian Ginseng", "KSM-66"],
            streetNames: [],
            category: .nootropic,
            subcategory: "Adaptogen",
            description: "Ashwagandha is an Ayurvedic adaptogenic herb used for stress reduction and general wellness. It contains withanolides that may modulate cortisol levels and have anxiolytic effects.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 30, max: 50, typical: 40)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480),
                    notes: "Effects accumulate over weeks. Full benefits seen after 2-4 weeks of daily use."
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
                    system: .gaba,
                    action: .allostericModulator,
                    description: "GABAergic activity may contribute to anxiolytic effects"
                ),
                MechanismOfAction(
                    system: .other,
                    action: .other,
                    description: "May reduce cortisol levels through HPA axis modulation"
                )
            ],
            neurotransmitters: [.gaba, .serotonin],
            riskLevel: .low,
            legalStatus: .legal,
            dataQuality: .moderate,
            warnings: [
                "THYROID EFFECTS: Can increase thyroid hormone levels — caution with thyroid conditions.",
                "PREGNANCY: Not recommended during pregnancy.",
                "May enhance sedative effects of other substances.",
                "Nightshade family — avoid if nightshade sensitivity.",
                "Rare liver injury cases reported — monitor liver function.",
                "Quality varies between products and extracts."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Stress reduction",
                    "Reduced anxiety",
                    "Improved sleep",
                    "Enhanced physical performance",
                    "Cortisol reduction"
                ],
                sideEffects: [
                    "Drowsiness",
                    "GI upset",
                    "Headache",
                    "Thyroid changes"
                ],
                comedownEffects: [
                    "None typically reported"
                ],
                overdoseSymptoms: [
                    "GI distress",
                    "Excessive sedation"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var microdoseLSD: Substance {
        Substance(
            id: SubstanceIDs.microdoseLSD,
            name: "Microdose LSD",
            commonNames: ["LSD microdose", "Sub-perceptual LSD"],
            streetNames: ["Microdose", "MD"],
            category: .nootropic,
            subcategory: "Psychedelic Microdose",
            description: "Microdosing LSD involves taking sub-perceptual doses (5-20 micrograms, ~1/10th of a typical dose) to potentially enhance creativity and mood without hallucinogenic effects. Evidence is preliminary.",
            routes: [.oral, .sublingual],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 70, max: 100, typical: 85),
                    .sublingual: BioavailabilityRange(min: 70, max: 100, typical: 85)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 45),
                    .sublingual: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 330, typicalMinutes: 210),
                    notes: "Same pharmacokinetics as full-dose LSD, just at sub-threshold levels."
                ),
                metabolismPathway: [.cyp3a4, .cyp2d6],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 80, max: 80),
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "Sub-threshold 5-HT2A receptor activation"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .veryLimited,
            warnings: [
                "⚠️ ILLEGAL: LSD is Schedule I regardless of dose.",
                "LIMITED EVIDENCE: Most benefits may be placebo effect per recent controlled studies.",
                "Tolerance develops rapidly — typical protocols use 1 day on, 2-3 days off.",
                "Dosing is imprecise with street LSD — volumetric dilution required.",
                "May worsen anxiety in some individuals.",
                "Can still trigger underlying psychiatric conditions.",
                "Effects may accumulate with regular use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Enhanced creativity",
                    "Improved mood",
                    "Increased focus",
                    "Enhanced connection",
                    "Subtle energy boost"
                ],
                sideEffects: [
                    "Anxiety",
                    "Restlessness",
                    "Difficulty sleeping (if taken late)",
                    "Temperature sensitivity"
                ],
                comedownEffects: [
                    "Mild fatigue"
                ],
                overdoseSymptoms: [
                    "Perceptual changes (dose too high)",
                    "Anxiety",
                    "Impaired function"
                ]
            ),
            citations: [
                Citations.lsdPharmacokinetics
            ]
        )
    }

    private var microdosePsilocybin: Substance {
        Substance(
            id: SubstanceIDs.microdosePsilocybin,
            name: "Microdose Psilocybin",
            commonNames: ["Psilocybin microdose", "Microdose mushrooms"],
            streetNames: ["Microdose", "MD"],
            category: .nootropic,
            subcategory: "Psychedelic Microdose",
            description: "Microdosing psilocybin involves taking sub-perceptual doses (0.1-0.3g dried mushrooms, ~1/10th of typical dose). Used for mood enhancement and creativity, but evidence is primarily anecdotal.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 50, max: 75, typical: 60)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 100, maxMinutes: 180, typicalMinutes: 160),
                    notes: "Same conversion to psilocin as full dose, just at sub-threshold levels."
                ),
                metabolismPathway: [],
                activeMetabolites: ["Psilocin"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .both,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "Sub-threshold 5-HT2A receptor activity via psilocin"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .veryLimited,
            warnings: [
                "ILLEGAL: Psilocybin is Schedule I in most jurisdictions.",
                "LIMITED EVIDENCE: Controlled studies show most benefits may be placebo.",
                "Potency varies greatly between mushroom species and batches.",
                "Tolerance develops — typical protocols use 1 day on, 2-3 days off.",
                "Dosing inconsistent without lab analysis.",
                "May worsen anxiety in some individuals."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Improved mood",
                    "Enhanced creativity",
                    "Increased mindfulness",
                    "Emotional openness",
                    "Subtle energy"
                ],
                sideEffects: [
                    "Mild nausea",
                    "Anxiety",
                    "Restlessness",
                    "Difficulty concentrating (if dose too high)"
                ],
                comedownEffects: [
                    "Mild fatigue"
                ],
                overdoseSymptoms: [
                    "Visual effects (dose too high)",
                    "Anxiety",
                    "Impaired function"
                ]
            ),
            citations: [
                Citations.psilocybinPharmacokinetics
            ]
        )
    }
}
