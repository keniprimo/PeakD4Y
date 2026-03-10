import Foundation

// MARK: - Psychedelic Substances

extension SubstanceDatabase {

    var psychedelicSubstances: [Substance] {
        [lsd, psilocybin, dmt, ayahuasca, mescaline, twoCB, twoCE, doxSeries, salviaDivinorum, nbome]
    }

    private var lsd: Substance {
        Substance(
            id: SubstanceIDs.lsd,
            name: "LSD",
            commonNames: ["LSD", "Lysergic acid diethylamide", "Acid"],
            streetNames: ["Acid", "Tabs", "Blotter", "Lucy", "Doses", "Microdots"],
            category: .psychedelic,
            description: "LSD is a potent serotonergic psychedelic that produces profound alterations in perception, thought, and mood. Effects are primarily mediated through 5-HT2A receptor agonism.",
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
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 330, typicalMinutes: 210),
                    notes: "Half-life is approximately 3-5.5 hours, but effects persist much longer due to receptor binding kinetics."
                ),
                metabolismPathway: [.cyp3a4, .cyp2d6],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 80, max: 80),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.28, maxLPerKg: 0.28),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "Partial agonist at 5-HT2A receptors (primary psychedelic effect) and multiple other serotonin subtypes"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .agonist,
                    description: "Weak agonist at D2 receptors"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .robust,
            warnings: [
                "SET AND SETTING: Psychological state and environment profoundly affect the experience.",
                "CAN TRIGGER LATENT PSYCHIATRIC CONDITIONS: Particularly in those predisposed to psychosis or schizophrenia.",
                "HPPD: Hallucinogen persisting perception disorder can occur (persistent visual disturbances).",
                "Duration is very long (8-12 hours)—cannot be stopped once started.",
                "Challenging experiences ('bad trips') can be intensely distressing.",
                "Physically very safe at typical doses; no known lethal dose in humans."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Visual and auditory hallucinations",
                    "Altered perception of time and space",
                    "Profound introspection",
                    "Emotional intensification",
                    "Sense of unity/connectedness",
                    "Enhanced creativity"
                ],
                sideEffects: [
                    "Dilated pupils",
                    "Increased heart rate",
                    "Jaw tension",
                    "Nausea",
                    "Temperature fluctuations",
                    "Difficulty sleeping"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Difficulty sleeping",
                    "Residual visual effects",
                    "Integration period (days to weeks)"
                ],
                overdoseSymptoms: [
                    "Intense psychological distress",
                    "Panic",
                    "Psychotic-like symptoms",
                    "Dangerous behavior (rarely)"
                ]
            ),
            citations: [
                Citations.lsdPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var psilocybin: Substance {
        Substance(
            id: SubstanceIDs.psilocybin,
            name: "Psilocybin / Psilocin",
            commonNames: ["Magic mushrooms", "Psilocybin", "Shrooms"],
            streetNames: ["Shrooms", "Mushies", "Caps", "Boomers", "Magic mushrooms"],
            category: .psychedelic,
            description: "Psilocybin is a prodrug that is rapidly converted to psilocin, the active compound. Psilocin is a serotonergic psychedelic with effects similar to LSD but typically shorter in duration.",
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
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 100, maxMinutes: 180, typicalMinutes: 160),
                    notes: "Psilocybin is rapidly dephosphorylated to psilocin. Psilocin half-life is approximately 2.5-3 hours."
                ),
                metabolismPathway: [],
                activeMetabolites: ["Psilocin (active form)"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .both,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "Psilocin is a partial agonist at 5-HT2A receptors (primary) and 5-HT2C, 5-HT1A receptors"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .robust,
            warnings: [
                "SET AND SETTING: Environment and mental state strongly influence the experience.",
                "SPECIES VARIATION: Different mushroom species have different potency—dosing is unpredictable with wild specimens.",
                "Can trigger latent psychiatric conditions in predisposed individuals.",
                "Nausea common during onset.",
                "Currently being researched for depression and end-of-life anxiety.",
                "Physically safe; no known lethal dose."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Visual hallucinations",
                    "Emotional openness",
                    "Introspection",
                    "Sense of meaning/significance",
                    "Connection to nature",
                    "Altered time perception"
                ],
                sideEffects: [
                    "Nausea",
                    "Dilated pupils",
                    "Increased heart rate",
                    "Anxiety during come-up",
                    "Confusion",
                    "Difficulty with complex tasks"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Afterglow (positive mood for days)",
                    "Increased emotional sensitivity"
                ],
                overdoseSymptoms: [
                    "Intense psychological distress",
                    "Panic",
                    "Temporary psychotic features"
                ]
            ),
            citations: [
                Citations.psilocybinPharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var dmt: Substance {
        Substance(
            id: SubstanceIDs.dmt,
            name: "DMT",
            commonNames: ["DMT", "N,N-Dimethyltryptamine"],
            streetNames: ["Dimitri", "The Spirit Molecule", "Businessman's trip"],
            category: .psychedelic,
            description: "DMT is a powerful short-acting psychedelic. When smoked, effects are intense but brief (15-30 minutes). Orally active only when combined with MAOIs (as in ayahuasca).",
            routes: [.smoked, .oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 50, max: 100, typical: 75),
                    .oral: BioavailabilityRange(min: 0, max: 5, typical: 0)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.25, maxMinutes: 1, typicalMinutes: 0.5),
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 3, maxMinutes: 8, typicalMinutes: 5),
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 25),
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15),
                    notes: "Very short half-life (~15 minutes). Rapidly metabolized by MAO enzymes, which is why oral DMT requires MAOI co-administration."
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
                    system: .serotonin,
                    action: .agonist,
                    description: "Agonist at 5-HT2A receptors (primary psychedelic effect) and sigma-1 receptors"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "EXTREMELY RAPID ONSET: Effects begin within seconds when smoked—be in safe position.",
                "ORAL DMT + MAOIs (AYAHUASCA): This combination creates serotonin syndrome risk with other serotonergics.",
                "Intensity can be overwhelming; breakthrough experiences are common at full doses.",
                "Set and setting critical despite short duration.",
                "Smoke is harsh; vaporizing is easier on lungs.",
                "DMT is endogenous (naturally produced in human body) but function unknown."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense visual hallucinations",
                    "Breakthrough experiences",
                    "Encounters with entities (commonly reported)",
                    "Profound alterations in consciousness",
                    "Sense of traveling to other dimensions"
                ],
                sideEffects: [
                    "Rapid heart rate",
                    "Increased blood pressure",
                    "Intense fear (sometimes)",
                    "Disorientation",
                    "Difficulty breathing (smoked)"
                ],
                comedownEffects: [
                    "Rapid return to baseline (smoked)",
                    "Afterglow",
                    "Integration challenges"
                ],
                overdoseSymptoms: [
                    "Overwhelming psychological experience",
                    "Temporary psychotic symptoms"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var ayahuasca: Substance {
        Substance(
            id: SubstanceIDs.ayahuasca,
            name: "Ayahuasca",
            commonNames: ["Ayahuasca", "Yagé", "La Purga"],
            streetNames: ["Aya", "Yagé", "The Vine", "La Medicina"],
            category: .psychedelic,
            description: "Ayahuasca is a traditional Amazonian brew combining DMT-containing plants with MAOI-containing plants. The MAOI allows oral DMT activity, producing a 4-6 hour psychedelic experience.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 50, max: 70, typical: 60)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Duration extended by MAOIs in the brew. DMT half-life increased from minutes to hours."
                ),
                metabolismPathway: [],
                activeMetabolites: ["DMT", "Harmine", "Harmaline", "Tetrahydroharmine"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "DMT acts as 5-HT2A agonist; harmala alkaloids are MAO-A inhibitors"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .high,
            legalStatus: .variesByJurisdiction,
            dataQuality: .moderate,
            warnings: [
                "⚠️ CONTAINS MAOIs: DANGEROUS with many medications and foods.",
                "SEROTONIN SYNDROME RISK: Do NOT combine with SSRIs, SNRIs, stimulants, or other serotonergics.",
                "TYRAMINE RISK: Avoid aged cheeses, cured meats, fermented foods before/after use.",
                "Purging (vomiting, diarrhea) is common and considered part of the experience.",
                "Requires dietary preparation (often 2+ weeks) for safety.",
                "Traditional use is in ceremonial contexts with experienced facilitators.",
                "Cardiac effects possible — may not be safe for those with heart conditions."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Profound visions",
                    "Emotional catharsis",
                    "Spiritual experiences",
                    "Personal insights",
                    "Connection to nature",
                    "Sense of meaning"
                ],
                sideEffects: [
                    "Vomiting (very common)",
                    "Diarrhea",
                    "Elevated heart rate",
                    "Nausea",
                    "Anxiety",
                    "Sweating"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Emotional sensitivity",
                    "Integration period",
                    "Afterglow"
                ],
                overdoseSymptoms: [
                    "Severe serotonin syndrome (with contraindicated substances)",
                    "Hypertensive crisis (with tyramine)",
                    "Intense psychological distress"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.serotoninSyndrome
            ]
        )
    }

    private var mescaline: Substance {
        Substance(
            id: SubstanceIDs.mescaline,
            name: "Mescaline",
            commonNames: ["Mescaline", "Peyote", "San Pedro"],
            streetNames: ["Mesc", "Buttons", "Cactus", "Peyote"],
            category: .psychedelic,
            description: "Mescaline is a naturally occurring psychedelic found in peyote, San Pedro, and other cacti. It produces a long-duration (8-12 hour) experience with both visual and empathogenic qualities.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 45, maxMinutes: 120, typicalMinutes: 60)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 300, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 480, maxMinutes: 720, typicalMinutes: 600)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 300, maxMinutes: 420, typicalMinutes: 360),
                    notes: "Long half-life of approximately 6 hours. Effects persist for 8-12 hours."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .renal,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .agonist,
                    description: "Agonist at 5-HT2A, 5-HT2B, and 5-HT2C receptors"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "VERY LONG DURATION: 8-12 hours — plan accordingly.",
                "Nausea is extremely common with cactus preparations.",
                "Set and setting are critical for the experience.",
                "Can trigger latent psychiatric conditions.",
                "Peyote is a sacrament for Native American Church — cultural sensitivity important.",
                "Cacti contain other alkaloids that may contribute to effects.",
                "5-HT2B agonism — potential cardiac concerns with frequent use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Visual hallucinations",
                    "Color enhancement",
                    "Empathogenic feelings",
                    "Sense of connection",
                    "Introspection",
                    "Euphoria"
                ],
                sideEffects: [
                    "Severe nausea (especially with cactus)",
                    "Vomiting",
                    "Stomach discomfort",
                    "Anxiety during onset",
                    "Dilated pupils",
                    "Increased heart rate"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Difficulty sleeping",
                    "Afterglow",
                    "Emotional sensitivity"
                ],
                overdoseSymptoms: [
                    "Severe psychological distress",
                    "Panic",
                    "Psychotic features"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var twoCB: Substance {
        Substance(
            id: SubstanceIDs.twoCB,
            name: "2C-B",
            commonNames: ["2C-B", "2-CB"],
            streetNames: ["Nexus", "Bees", "Venus", "Bromo", "Pink cocaine (sometimes)"],
            category: .psychedelic,
            subcategory: "Phenethylamine",
            description: "2C-B is a synthetic psychedelic phenethylamine with both visual and mild empathogenic properties. Effects are dose-dependent: low doses are more stimulant, higher doses are more psychedelic.",
            routes: [.oral, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 60, max: 80, typical: 70),
                    .insufflated: BioavailabilityRange(min: 70, max: 90, typical: 80)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 45, maxMinutes: 90, typicalMinutes: 60),
                    .insufflated: TimeRange(minMinutes: 5, maxMinutes: 20, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 90, maxMinutes: 150, typicalMinutes: 120),
                    .insufflated: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 240, maxMinutes: 360, typicalMinutes: 300),
                    .insufflated: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 150),
                    notes: "Moderate duration compared to other psychedelics. Half-life approximately 2-3 hours."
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
                    system: .serotonin,
                    action: .agonist,
                    description: "Partial agonist at 5-HT2A and 5-HT2C receptors"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleI,
            dataQuality: .moderate,
            warnings: [
                "DOSE IS CRITICAL: Effects scale steeply with dose (10-25mg typical).",
                "Intranasal administration is EXTREMELY PAINFUL — causes intense burning.",
                "Can cause nausea, especially during onset.",
                "May trigger latent psychiatric conditions.",
                "Often adulterated when sold as 'pink cocaine' — test your substances.",
                "Sexual effects common — consent practices important.",
                "Not the same as NBOMe — but sometimes sold as 2C-B when it's actually NBOMe."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Visual hallucinations",
                    "Color enhancement",
                    "Mild empathogenic effects",
                    "Enhanced tactile sensation",
                    "Euphoria",
                    "Music enhancement"
                ],
                sideEffects: [
                    "Nausea",
                    "Gastrointestinal discomfort",
                    "Anxiety",
                    "Jaw tension",
                    "Temperature fluctuations",
                    "Dilated pupils"
                ],
                comedownEffects: [
                    "Mild fatigue",
                    "Residual visual effects",
                    "Difficulty sleeping"
                ],
                overdoseSymptoms: [
                    "Intense psychological distress",
                    "Overwhelming visuals",
                    "Panic",
                    "Nausea and vomiting"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var twoCE: Substance {
        Substance(
            id: SubstanceIDs.twoCE,
            name: "2C-E",
            commonNames: ["2C-E", "2-CE"],
            streetNames: ["Europa", "Aquarust"],
            category: .psychedelic,
            subcategory: "Phenethylamine",
            description: "2C-E is a synthetic psychedelic phenethylamine known for deep, analytical experiences. Often considered more introspective and less recreational than 2C-B, with longer duration.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 60, max: 80, typical: 70)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 150)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 600, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 300, typicalMinutes: 240),
                    notes: "Longer duration than 2C-B (6-10 hours vs 4-6 hours). More analytical effects."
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
                    system: .serotonin,
                    action: .agonist,
                    description: "Agonist at 5-HT2A receptors"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .high,
            legalStatus: .controlledScheduleI,
            dataQuality: .limited,
            warnings: [
                "⚠️ LIMITED RESEARCH: Less studied than 2C-B — unknown risks.",
                "LONG DURATION: 6-10 hours — plan accordingly.",
                "Strong body load reported (uncomfortable physical sensations).",
                "More challenging headspace than 2C-B.",
                "Dose is critical — narrow margin between threshold and strong effects.",
                "Deaths have been reported with very high doses.",
                "Intranasal administration extremely painful and not recommended."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Deep introspection",
                    "Visual hallucinations",
                    "Analytical thinking",
                    "Synesthesia",
                    "Enhanced pattern recognition"
                ],
                sideEffects: [
                    "Strong body load",
                    "Nausea",
                    "Muscle tension",
                    "Anxiety",
                    "Gastrointestinal discomfort"
                ],
                comedownEffects: [
                    "Extended fatigue",
                    "Difficulty sleeping",
                    "Emotional sensitivity"
                ],
                overdoseSymptoms: [
                    "Severe psychological distress",
                    "Seizures (at very high doses)",
                    "Dangerous behavior"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var doxSeries: Substance {
        Substance(
            id: SubstanceIDs.dox,
            name: "DOx Series",
            commonNames: ["DOx", "DOM", "DOB", "DOC", "DOI"],
            streetNames: ["STP (DOM)", "Amp tabs"],
            category: .psychedelic,
            subcategory: "Amphetamine Psychedelic",
            description: "The DOx series are substituted amphetamines with psychedelic effects. They are characterized by EXTREMELY long durations (12-30 hours) and stimulant properties. DOM, DOB, DOC, and DOI are the most common.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 480, typicalMinutes: 300)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 720, maxMinutes: 1800, typicalMinutes: 1080)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 600, maxMinutes: 1200, typicalMinutes: 900),
                    notes: "EXTREMELY long half-life. Effects can last 12-30 hours depending on compound."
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
                    system: .serotonin,
                    action: .agonist,
                    description: "Agonist at 5-HT2A receptors with amphetamine structure"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .controlledScheduleI,
            dataQuality: .limited,
            warnings: [
                "⚠️ EXTREMELY LONG DURATION: 12-30 hours — this is NOT LSD.",
                "SLOW ONSET: 1-3 hours — do NOT re-dose thinking it's not working.",
                "Often sold as LSD on blotter — TEST YOUR SUBSTANCES.",
                "Stimulant effects can cause cardiovascular stress.",
                "Very difficult to abort once started.",
                "Vasoconstriction can be significant — dangerous for those with circulation issues.",
                "Deaths have occurred from misidentification and re-dosing."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Visual hallucinations",
                    "Stimulation",
                    "Enhanced sensory perception",
                    "Introspection"
                ],
                sideEffects: [
                    "Vasoconstriction",
                    "Elevated blood pressure",
                    "Elevated heart rate",
                    "Insomnia (extreme)",
                    "Muscle tension",
                    "Jaw clenching"
                ],
                comedownEffects: [
                    "Extreme exhaustion",
                    "Extended recovery period",
                    "Difficulty sleeping (persists)"
                ],
                overdoseSymptoms: [
                    "Cardiovascular emergency",
                    "Seizures",
                    "Hyperthermia",
                    "Severe psychological distress"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var salviaDivinorum: Substance {
        Substance(
            id: SubstanceIDs.salviaDivinorum,
            name: "Salvia divinorum",
            commonNames: ["Salvia", "Salvinorin A"],
            streetNames: ["Sally", "Sally-D", "Diviner's Sage", "Magic Mint"],
            category: .psychedelic,
            subcategory: "Atypical",
            description: "Salvia divinorum is a plant containing salvinorin A, a potent kappa-opioid receptor agonist. Unlike classical psychedelics, it works on opioid receptors rather than serotonin. Effects are intense but brief when smoked.",
            routes: [.smoked, .sublingual],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 60, max: 90, typical: 75),
                    .sublingual: BioavailabilityRange(min: 10, max: 30, typical: 20)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.5, maxMinutes: 1, typicalMinutes: 0.5),
                    .sublingual: TimeRange(minMinutes: 10, maxMinutes: 20, typicalMinutes: 15)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2),
                    .sublingual: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 5, maxMinutes: 30, typicalMinutes: 15),
                    .sublingual: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    notes: "Very short duration when smoked. Salvinorin A is rapidly metabolized."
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
                    system: .opioid,
                    action: .agonist,
                    description: "Potent kappa-opioid receptor (KOR) agonist — NOT a serotonergic psychedelic"
                )
            ],
            neurotransmitters: [],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .moderate,
            warnings: [
                "UNIQUE MECHANISM: Works on kappa-opioid receptors, NOT serotonin. Experience is very different from LSD/mushrooms.",
                "RAPID ONSET: Effects begin within seconds when smoked — MUST have a sitter.",
                "Often causes COMPLETE DISSOCIATION from reality.",
                "Users often cannot move or speak during peak effects.",
                "Experiences are often described as strange, alien, or uncomfortable rather than enjoyable.",
                "SITTER REQUIRED: Users may move unpredictably while unaware of surroundings.",
                "Not associated with addiction or physical dependence."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Bizarre perceptual changes",
                    "Dissociation",
                    "Unique visions",
                    "Entity encounters",
                    "Dimensional shifts"
                ],
                sideEffects: [
                    "Complete disorientation",
                    "Inability to move/speak",
                    "Sweating",
                    "Dizziness",
                    "Dysphoria (common)"
                ],
                comedownEffects: [
                    "Rapid return to baseline",
                    "Confusion",
                    "Difficulty integrating experience"
                ],
                overdoseSymptoms: [
                    "Extreme disorientation",
                    "Injury from uncontrolled movement"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var nbome: Substance {
        Substance(
            id: SubstanceIDs.nbome,
            name: "NBOMe Series",
            commonNames: ["NBOMe", "25I-NBOMe", "25C-NBOMe", "25B-NBOMe"],
            streetNames: ["N-Bomb", "Smiles", "25i", "Solaris", "Wizard"],
            category: .psychedelic,
            subcategory: "Research Chemical",
            description: "NBOMe compounds are synthetic phenethylamines with extremely high 5-HT2A receptor affinity. They are frequently sold as LSD but are MUCH MORE DANGEROUS with multiple confirmed deaths at recreational doses.",
            routes: [.sublingual, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .sublingual: BioavailabilityRange(min: 30, max: 60, typical: 45),
                    .insufflated: BioavailabilityRange(min: 50, max: 80, typical: 65)
                ],
                onsetByRoute: [
                    .sublingual: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30),
                    .insufflated: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .sublingual: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120),
                    .insufflated: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60)
                ],
                durationByRoute: [
                    .sublingual: TimeRange(minMinutes: 300, maxMinutes: 600, typicalMinutes: 420),
                    .insufflated: TimeRange(minMinutes: 240, maxMinutes: 480, typicalMinutes: 360)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    notes: "Duration typically 5-10 hours. Unknown metabolic pathway."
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
                    system: .serotonin,
                    action: .agonist,
                    description: "Extremely potent 5-HT2A full agonist (not partial like LSD)"
                )
            ],
            neurotransmitters: [.serotonin],
            riskLevel: .extreme,
            legalStatus: .controlledScheduleI,
            dataQuality: .limited,
            warnings: [
                "🚨 EXTREME DANGER: Multiple deaths at recreational doses — this is NOT LSD.",
                "🚨 FREQUENTLY SOLD AS LSD: Blotter that tastes bitter or numbs mouth is likely NBOMe.",
                "LSD IS TASTELESS — if it's bitter, spit it out.",
                "NO ESTABLISHED SAFE DOSE: Lethal dose varies unpredictably between individuals.",
                "NOT orally active — must be absorbed through mucous membranes.",
                "Causes severe vasoconstriction — can lead to organ damage.",
                "Seizures common at higher doses.",
                "CANNOT BE ABORTED — effects must run their course.",
                "If suspected NBOMe exposure with symptoms: SEEK EMERGENCY CARE."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Visual hallucinations",
                    "Euphoria",
                    "Stimulation"
                ],
                sideEffects: [
                    "Severe vasoconstriction",
                    "Elevated heart rate",
                    "Elevated blood pressure",
                    "Muscle tension",
                    "Paranoia",
                    "Confusion"
                ],
                comedownEffects: [
                    "Exhaustion",
                    "Depression",
                    "Anxiety",
                    "Residual effects"
                ],
                overdoseSymptoms: [
                    "Seizures",
                    "Cardiac arrest",
                    "Respiratory failure",
                    "Hyperthermia",
                    "Rhabdomyolysis",
                    "Organ failure",
                    "DEATH"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
