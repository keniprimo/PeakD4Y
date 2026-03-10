import Foundation

// MARK: - Stimulant Substances

extension SubstanceDatabase {

    var stimulantSubstances: [Substance] {
        [caffeine, caffeineHighDose, cocaine, crackCocaine, amphetamine, methamphetamineSubstance, adderall, methylphenidate, modafinil, ephedrine, khat]
    }

    private var caffeine: Substance {
        Substance(
            id: SubstanceIDs.caffeine,
            name: "Caffeine",
            commonNames: ["Coffee", "Energy drinks", "Tea"],
            streetNames: [],
            category: .stimulant,
            description: "Caffeine is the world's most widely consumed psychoactive substance. It works primarily by blocking adenosine receptors, which promotes wakefulness and alertness.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 99, max: 100, typical: 99)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                    notes: "Half-life ranges from 3-7 hours. Smoking decreases half-life; pregnancy and oral contraceptives increase it."
                ),
                metabolismPathway: [.cyp1a2],
                activeMetabolites: ["Paraxanthine", "Theobromine", "Theophylline"],
                proteinBinding: PercentageRange(min: 25, max: 36),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.5, maxLPerKg: 0.7),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .adenosine,
                    action: .antagonist,
                    description: "Blocks adenosine A1 and A2A receptors, preventing drowsiness"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Indirectly increases dopamine by blocking adenosine's inhibitory effects"
                )
            ],
            neurotransmitters: [.adenosine, .dopamine, .norepinephrine],
            riskLevel: .low,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "High doses (>400mg) can cause anxiety, insomnia, and cardiac arrhythmias.",
                "Tolerance develops rapidly with daily use.",
                "Withdrawal symptoms include headache, fatigue, and irritability.",
                "Can interfere with sleep if consumed within 6 hours of bedtime.",
                "May exacerbate anxiety disorders."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Increased alertness and wakefulness",
                    "Improved concentration",
                    "Reduced fatigue",
                    "Enhanced physical performance"
                ],
                sideEffects: [
                    "Increased heart rate",
                    "Anxiety and jitteriness",
                    "Insomnia",
                    "Frequent urination",
                    "Stomach upset"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Headache",
                    "Irritability",
                    "Difficulty concentrating"
                ],
                overdoseSymptoms: [
                    "Severe anxiety",
                    "Rapid heartbeat",
                    "Seizures",
                    "Vomiting"
                ]
            ),
            citations: [
                Citations.caffeinePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var cocaine: Substance {
        Substance(
            id: SubstanceIDs.cocaine,
            name: "Cocaine",
            commonNames: ["Coke", "Blow"],
            streetNames: ["Coke", "Blow", "Snow", "Powder", "Yayo", "White"],
            category: .stimulant,
            description: "Cocaine is a powerful CNS stimulant that blocks reuptake of dopamine, norepinephrine, and serotonin. It has high abuse potential and significant cardiovascular risks.",
            routes: [.insufflated, .smoked, .intravenous],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .insufflated: BioavailabilityRange(min: 25, max: 94, typical: 60),
                    .smoked: BioavailabilityRange(min: 57, max: 70, typical: 65),
                    .intravenous: BioavailabilityRange(min: 100, max: 100, typical: 100)
                ],
                onsetByRoute: [
                    .insufflated: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 3),
                    .smoked: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25),
                    .intravenous: TimeRange(minMinutes: 0.25, maxMinutes: 0.5, typicalMinutes: 0.3)
                ],
                peakByRoute: [
                    .insufflated: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 3),
                    .intravenous: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 3)
                ],
                durationByRoute: [
                    .insufflated: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 45),
                    .smoked: TimeRange(minMinutes: 5, maxMinutes: 20, typicalMinutes: 10),
                    .intravenous: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 40, maxMinutes: 90, typicalMinutes: 60),
                    activeMetabolites: [
                        "Cocaethylene (with alcohol)": TimeRange(minMinutes: 300, maxMinutes: 360, typicalMinutes: 330)
                    ],
                    notes: "When combined with alcohol, cocaethylene is formed with a half-life of 5-6 hours and increased cardiotoxicity."
                ),
                metabolismPathway: [],
                activeMetabolites: ["Cocaethylene (when combined with alcohol)"],
                proteinBinding: PercentageRange(min: 90, max: 92),
                volumeOfDistribution: VolumeRange(minLPerKg: 1.5, maxLPerKg: 2),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Blocks dopamine transporter (DAT), dramatically increasing synaptic dopamine"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .reuptakeInhibitor,
                    description: "Blocks norepinephrine transporter (NET), causing sympathetic activation"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .reuptakeInhibitor,
                    description: "Blocks serotonin transporter (SERT)"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine, .serotonin],
            riskLevel: .high,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "HIGH CARDIOVASCULAR RISK: Can cause heart attack, stroke, and sudden death even in healthy individuals.",
                "COCAINE + ALCOHOL: Forms cocaethylene, which is more cardiotoxic and has longer duration.",
                "Highly addictive with rapid tolerance development.",
                "Short duration often leads to compulsive re-dosing.",
                "Risk of seizures, especially with high doses or prolonged use."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense euphoria",
                    "Increased energy and alertness",
                    "Confidence and talkativeness",
                    "Reduced fatigue"
                ],
                sideEffects: [
                    "Increased heart rate and blood pressure",
                    "Dilated pupils",
                    "Decreased appetite",
                    "Anxiety and paranoia",
                    "Teeth grinding",
                    "Nasal damage (insufflated)"
                ],
                comedownEffects: [
                    "Depression",
                    "Fatigue and exhaustion",
                    "Intense cravings",
                    "Irritability",
                    "Anxiety"
                ],
                overdoseSymptoms: [
                    "Chest pain",
                    "Seizures",
                    "Severe hypertension",
                    "Hyperthermia",
                    "Heart attack",
                    "Stroke",
                    "Death"
                ]
            ),
            citations: [
                Citations.cocainePharmacokinetics,
                Citations.cocaethylene,
                Citations.goodmanGilman
            ]
        )
    }

    private var amphetamine: Substance {
        Substance(
            id: SubstanceIDs.amphetamine,
            name: "Amphetamine",
            commonNames: ["Adderall", "Speed", "Amphetamine salts"],
            streetNames: ["Speed", "Addy", "Uppers", "Pep pills"],
            category: .stimulant,
            description: "Amphetamine is a CNS stimulant that increases release of dopamine and norepinephrine. It is prescribed for ADHD and narcolepsy but has significant abuse potential.",
            routes: [.oral, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 75, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 360, maxMinutes: 720, typicalMinutes: 480)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 540, maxMinutes: 840, typicalMinutes: 660),
                    notes: "Half-life is 9-14 hours for adults. Urinary pH significantly affects elimination: acidic urine speeds elimination, alkaline slows it."
                ),
                metabolismPathway: [.cyp2d6],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 15, max: 40),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 5),
                eliminationRoute: .both,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Enters neurons via DAT and reverses transporter, releasing dopamine into synapse"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine via NET reversal"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine, .serotonin],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "Cardiovascular risks: increased heart rate and blood pressure.",
                "CYP2D6 poor metabolizers may have increased effects and toxicity.",
                "Can trigger or worsen anxiety and psychosis.",
                "Physical dependence develops with chronic use.",
                "Interferes with sleep architecture even when taken early in the day."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Increased focus and concentration",
                    "Enhanced motivation",
                    "Reduced fatigue",
                    "Improved task performance",
                    "Euphoria (at higher doses)"
                ],
                sideEffects: [
                    "Decreased appetite",
                    "Insomnia",
                    "Increased heart rate",
                    "Dry mouth",
                    "Anxiety",
                    "Irritability"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Depression",
                    "Increased appetite",
                    "Difficulty concentrating",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Severe agitation",
                    "Hyperthermia",
                    "Seizures",
                    "Cardiovascular collapse",
                    "Psychosis"
                ]
            ),
            citations: [
                Citations.amphetaminePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var mdma: Substance {
        Substance(
            id: SubstanceIDs.mdma,
            name: "MDMA",
            commonNames: ["Ecstasy", "Molly", "E", "X"],
            streetNames: ["Molly", "Ecstasy", "E", "X", "XTC", "Beans", "Rolls"],
            category: .empathogen,
            subcategory: "Stimulant-Empathogen",
            description: "MDMA (3,4-methylenedioxymethamphetamine) is a psychoactive drug with stimulant and empathogenic properties. It primarily releases serotonin, causing intense emotional effects.",
            routes: [.oral, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 60, max: 80, typical: 70)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 360, maxMinutes: 540, typicalMinutes: 480),
                    activeMetabolites: [
                        "MDA": TimeRange(minMinutes: 600, maxMinutes: 720, typicalMinutes: 660)
                    ],
                    notes: "MDMA shows nonlinear pharmacokinetics—blood levels increase disproportionately with dose."
                ),
                metabolismPathway: [.cyp2d6, .cyp3a4],
                activeMetabolites: ["MDA (hallucinogenic metabolite)"],
                proteinBinding: PercentageRange(min: 34, max: 40),
                volumeOfDistribution: VolumeRange(minLPerKg: 5, maxLPerKg: 8),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .serotonin,
                    action: .releaser,
                    description: "Massive release of serotonin (5-HT) via SERT reversal—primary mechanism"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Releases dopamine via DAT reversal"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine via NET reversal"
                )
            ],
            neurotransmitters: [.serotonin, .dopamine, .norepinephrine],
            riskLevel: .high,
            legalStatus: .controlledScheduleI,
            dataQuality: .robust,
            warnings: [
                "SEROTONIN SYNDROME RISK: Do NOT combine with MAOIs, SSRIs, or other serotonergics. This can be fatal.",
                "Hyperthermia and dehydration are serious risks, especially in hot environments.",
                "Hyponatremia (water intoxication) can occur from excessive water intake.",
                "CYP2D6 poor metabolizers have increased toxicity risk.",
                "Neurotoxicity concerns with repeated or high-dose use.",
                "Significant comedown ('suicide Tuesday') due to serotonin depletion."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense euphoria and emotional openness",
                    "Feelings of empathy and connection",
                    "Enhanced sensory perception",
                    "Increased energy",
                    "Reduced anxiety and fear"
                ],
                sideEffects: [
                    "Teeth grinding (bruxism)",
                    "Elevated body temperature",
                    "Increased heart rate and blood pressure",
                    "Nausea",
                    "Dilated pupils",
                    "Jaw tension"
                ],
                comedownEffects: [
                    "Depression (can be severe)",
                    "Anxiety",
                    "Fatigue",
                    "Difficulty concentrating",
                    "Irritability",
                    "Sleep disturbances"
                ],
                overdoseSymptoms: [
                    "Severe hyperthermia (>40°C/104°F)",
                    "Seizures",
                    "Loss of consciousness",
                    "Hyponatremia",
                    "Serotonin syndrome",
                    "Multi-organ failure"
                ]
            ),
            citations: [
                Citations.mdmaPharmacokinetics,
                Citations.serotoninSyndrome,
                Citations.goodmanGilman
            ]
        )
    }

    private var methylphenidate: Substance {
        Substance(
            id: SubstanceIDs.methylphenidate,
            name: "Methylphenidate",
            commonNames: ["Ritalin", "Concerta", "Methylin"],
            streetNames: ["Ritalin", "Vitamin R", "Kiddie coke", "Study drug"],
            category: .stimulant,
            description: "Methylphenidate is a CNS stimulant prescribed for ADHD and narcolepsy. It primarily blocks dopamine and norepinephrine reuptake, unlike amphetamine which causes release.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 11, max: 52, typical: 30)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 20, maxMinutes: 60, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 120, maxMinutes: 180, typicalMinutes: 150),
                    notes: "Short half-life of 2-3 hours for immediate release. Extended-release formulations have longer duration but similar half-life."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 10, max: 33),
                volumeOfDistribution: VolumeRange(minLPerKg: 2, maxLPerKg: 3),
                eliminationRoute: .renal,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Blocks dopamine transporter (DAT), increasing synaptic dopamine"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .reuptakeInhibitor,
                    description: "Blocks norepinephrine transporter (NET)"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "Cardiovascular monitoring recommended, especially in those with heart conditions.",
                "Can worsen anxiety, tics, and psychotic symptoms.",
                "Growth suppression reported in children with long-term use.",
                "Abuse potential, especially when crushed and insufflated.",
                "Should not be combined with MAOIs."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Improved focus and concentration",
                    "Reduced impulsivity",
                    "Increased motivation",
                    "Enhanced cognitive performance"
                ],
                sideEffects: [
                    "Decreased appetite",
                    "Insomnia",
                    "Headache",
                    "Increased heart rate",
                    "Nervousness",
                    "Stomach pain"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Irritability",
                    "Rebound ADHD symptoms"
                ],
                overdoseSymptoms: [
                    "Agitation",
                    "Tremors",
                    "Seizures",
                    "Cardiac arrhythmias",
                    "Hyperthermia"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.stahls
            ]
        )
    }

    private var caffeineHighDose: Substance {
        Substance(
            id: SubstanceIDs.caffeineHighDose,
            name: "Caffeine (High Dose)",
            commonNames: ["Energy drinks", "Caffeine pills", "Pre-workout"],
            streetNames: ["Caffeine pills", "Stay-awake pills", "No-doz"],
            category: .stimulant,
            description: "High-dose caffeine (300-600mg+) from energy drinks, caffeine pills, or pre-workout supplements. While caffeine is generally safe, high doses carry significant risks including cardiac arrhythmias and seizures.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 99, max: 100, typical: 99)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 120, typicalMinutes: 60)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 300, maxMinutes: 600, typicalMinutes: 420)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 420, typicalMinutes: 300),
                    notes: "At high doses, caffeine metabolism may become saturated, extending half-life."
                ),
                metabolismPathway: [.cyp1a2],
                activeMetabolites: ["Paraxanthine", "Theobromine", "Theophylline"],
                proteinBinding: PercentageRange(min: 25, max: 36),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.5, maxLPerKg: 0.7),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .adenosine,
                    action: .antagonist,
                    description: "Blocks adenosine receptors, preventing drowsiness"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Increases dopamine indirectly"
                )
            ],
            neurotransmitters: [.adenosine, .dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "Doses >400mg can cause serious cardiovascular effects.",
                "Energy drinks often contain other stimulants (taurine, guarana) that compound effects.",
                "NEVER combine with alcohol — masks sedation while not reducing impairment.",
                "Can trigger panic attacks in susceptible individuals.",
                "Caffeine toxicity starts around 1200mg; lethal dose ~10g."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense alertness",
                    "Enhanced physical performance",
                    "Reduced fatigue"
                ],
                sideEffects: [
                    "Severe anxiety and jitteriness",
                    "Rapid heartbeat",
                    "Insomnia",
                    "Tremors",
                    "Nausea"
                ],
                comedownEffects: [
                    "Severe fatigue",
                    "Headache",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Cardiac arrhythmias",
                    "Seizures",
                    "Vomiting",
                    "Severe anxiety",
                    "Death (at very high doses)"
                ]
            ),
            citations: [
                Citations.caffeinePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var crackCocaine: Substance {
        Substance(
            id: SubstanceIDs.crackCocaine,
            name: "Crack Cocaine",
            commonNames: ["Crack", "Rock", "Freebase cocaine"],
            streetNames: ["Crack", "Rock", "Hard", "Base", "Sugar block", "Cookies"],
            category: .stimulant,
            description: "Crack is the freebase form of cocaine, processed to be smokable. The rapid onset and intense but brief high makes it extremely addictive. Same active compound as powder cocaine but with much faster kinetics.",
            routes: [.smoked],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 57, max: 70, typical: 65)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.1, maxMinutes: 0.3, typicalMinutes: 0.15)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 3, typicalMinutes: 2)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 40, maxMinutes: 90, typicalMinutes: 60),
                    notes: "Very short duration leads to compulsive re-dosing. Same cocaine molecule as powder."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 90, max: 92),
                volumeOfDistribution: VolumeRange(minLPerKg: 1.5, maxLPerKg: 2),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Blocks DAT, causing massive dopamine surge"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .reuptakeInhibitor,
                    description: "Blocks NET, causing sympathetic activation"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine, .serotonin],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "⚠️ EXTREMELY ADDICTIVE: The rapid onset and short duration make crack one of the most addictive drugs.",
                "HIGH CARDIOVASCULAR RISK: Heart attack and stroke can occur even in healthy, young users.",
                "Compulsive re-dosing is nearly universal — binges can last hours to days.",
                "Severe lung damage from smoking ('crack lung').",
                "Rapid tolerance development requires increasing doses.",
                "Profound psychological dependence develops quickly."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense, immediate euphoria ('rush')",
                    "Extreme confidence",
                    "Heightened alertness"
                ],
                sideEffects: [
                    "Rapid heartbeat",
                    "Elevated blood pressure",
                    "Paranoia",
                    "Agitation",
                    "Burns to lips/mouth"
                ],
                comedownEffects: [
                    "Severe depression ('crash')",
                    "Intense cravings",
                    "Exhaustion",
                    "Paranoia"
                ],
                overdoseSymptoms: [
                    "Heart attack",
                    "Stroke",
                    "Seizures",
                    "Respiratory failure",
                    "Death"
                ]
            ),
            citations: [
                Citations.cocainePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var methamphetamineSubstance: Substance {
        Substance(
            id: SubstanceIDs.methamphetamine,
            name: "Methamphetamine",
            commonNames: ["Meth", "Crystal meth", "Ice"],
            streetNames: ["Meth", "Crystal", "Ice", "Glass", "Tina", "Speed", "Crank", "Chalk"],
            category: .stimulant,
            description: "Methamphetamine is a potent CNS stimulant with high abuse potential. It releases massive amounts of dopamine and has neurotoxic effects. Much longer-acting than cocaine.",
            routes: [.smoked, .insufflated, .oral, .intravenous],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .smoked: BioavailabilityRange(min: 70, max: 90, typical: 80),
                    .insufflated: BioavailabilityRange(min: 75, max: 90, typical: 80),
                    .oral: BioavailabilityRange(min: 62, max: 70, typical: 67),
                    .intravenous: BioavailabilityRange(min: 100, max: 100, typical: 100)
                ],
                onsetByRoute: [
                    .smoked: TimeRange(minMinutes: 0.1, maxMinutes: 0.5, typicalMinutes: 0.25),
                    .insufflated: TimeRange(minMinutes: 3, maxMinutes: 5, typicalMinutes: 4),
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .intravenous: TimeRange(minMinutes: 0.1, maxMinutes: 0.25, typicalMinutes: 0.15)
                ],
                peakByRoute: [
                    .smoked: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 3),
                    .insufflated: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20),
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    .intravenous: TimeRange(minMinutes: 1, maxMinutes: 5, typicalMinutes: 2)
                ],
                durationByRoute: [
                    .smoked: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    .insufflated: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720),
                    .oral: TimeRange(minMinutes: 600, maxMinutes: 1440, typicalMinutes: 960),
                    .intravenous: TimeRange(minMinutes: 480, maxMinutes: 1440, typicalMinutes: 720)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 540, maxMinutes: 900, typicalMinutes: 720),
                    notes: "Long half-life of 9-15 hours. Effects can persist for 12+ hours."
                ),
                metabolismPathway: [.cyp2d6],
                activeMetabolites: ["Amphetamine"],
                proteinBinding: PercentageRange(min: 10, max: 20),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 7),
                eliminationRoute: .both,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Massive dopamine release via DAT reversal — 10x more than cocaine"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine via NET"
                ),
                MechanismOfAction(
                    system: .serotonin,
                    action: .releaser,
                    description: "Releases serotonin via SERT"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine, .serotonin],
            riskLevel: .veryHigh,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "⚠️ HIGHLY NEUROTOXIC: Causes permanent damage to dopamine neurons.",
                "⚠️ EXTREMELY ADDICTIVE: Among the most addictive substances known.",
                "Long duration (8-24 hours) leads to severe sleep deprivation.",
                "High cardiovascular risk: heart attack, stroke, aortic dissection.",
                "Psychosis common with repeated use ('meth psychosis').",
                "'Meth mouth' — severe dental destruction.",
                "Skin picking and sores common.",
                "IV use carries additional HIV/Hepatitis risk."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Intense euphoria",
                    "Extreme energy and wakefulness",
                    "Confidence",
                    "Hypersexuality (common)"
                ],
                sideEffects: [
                    "Severe insomnia",
                    "Loss of appetite",
                    "Rapid heartbeat",
                    "Elevated body temperature",
                    "Paranoia",
                    "Teeth grinding"
                ],
                comedownEffects: [
                    "Severe depression",
                    "Extreme fatigue",
                    "Intense cravings",
                    "Psychosis",
                    "Suicidal ideation"
                ],
                overdoseSymptoms: [
                    "Hyperthermia",
                    "Seizures",
                    "Heart attack",
                    "Stroke",
                    "Multi-organ failure",
                    "Death"
                ]
            ),
            citations: [
                Citations.amphetaminePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var adderall: Substance {
        Substance(
            id: SubstanceIDs.adderall,
            name: "Adderall",
            commonNames: ["Adderall", "Adderall XR", "Mixed amphetamine salts"],
            streetNames: ["Addy", "Study buddies", "Speed", "Uppers"],
            category: .stimulant,
            description: "Adderall is a prescription stimulant containing mixed amphetamine salts (75% dextroamphetamine, 25% levoamphetamine). Prescribed for ADHD and narcolepsy, but widely misused as a cognitive enhancer.",
            routes: [.oral, .insufflated],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 75, max: 100, typical: 90),
                    .insufflated: BioavailabilityRange(min: 75, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 60, typicalMinutes: 45),
                    .insufflated: TimeRange(minMinutes: 5, maxMinutes: 15, typicalMinutes: 10)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180),
                    .insufflated: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 300, maxMinutes: 720, typicalMinutes: 480),
                    .insufflated: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 540, maxMinutes: 780, typicalMinutes: 660),
                    notes: "XR formulations have longer duration but same half-life."
                ),
                metabolismPathway: [.cyp2d6],
                activeMetabolites: [],
                proteinBinding: PercentageRange(min: 15, max: 40),
                volumeOfDistribution: VolumeRange(minLPerKg: 3, maxLPerKg: 5),
                eliminationRoute: .both,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Releases dopamine via DAT reversal"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine via NET"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .controlledScheduleII,
            dataQuality: .robust,
            warnings: [
                "Prescription medication — non-medical use carries legal and health risks.",
                "Cardiovascular effects: increased heart rate and blood pressure.",
                "Can trigger anxiety, panic, and psychosis.",
                "Dependence develops with chronic use.",
                "Crushing XR beads defeats extended release — dangerous."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Improved focus and concentration",
                    "Increased motivation",
                    "Reduced fatigue",
                    "Enhanced productivity"
                ],
                sideEffects: [
                    "Decreased appetite",
                    "Insomnia",
                    "Dry mouth",
                    "Anxiety",
                    "Increased heart rate"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Depression",
                    "Irritability",
                    "Increased appetite"
                ],
                overdoseSymptoms: [
                    "Hyperthermia",
                    "Seizures",
                    "Cardiac arrhythmias",
                    "Psychosis"
                ]
            ),
            citations: [
                Citations.amphetaminePharmacokinetics,
                Citations.goodmanGilman
            ]
        )
    }

    private var modafinil: Substance {
        Substance(
            id: SubstanceIDs.modafinil,
            name: "Modafinil",
            commonNames: ["Provigil", "Modalert", "Modafinil"],
            streetNames: ["Moda", "Smart drug", "Study drug"],
            category: .stimulant,
            subcategory: "Eugeroic (wakefulness-promoting)",
            description: "Modafinil is a wakefulness-promoting agent prescribed for narcolepsy and shift work disorder. Mechanism differs from traditional stimulants — less abuse potential but still Schedule IV controlled.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 120, maxMinutes: 240, typicalMinutes: 180)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 720, maxMinutes: 1080, typicalMinutes: 900)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 720, maxMinutes: 900, typicalMinutes: 810),
                    notes: "Half-life approximately 12-15 hours. Take early in day to avoid insomnia."
                ),
                metabolismPathway: [.cyp3a4],
                activeMetabolites: ["Modafinil sulfone (inactive)"],
                proteinBinding: PercentageRange(min: 60, max: 62),
                volumeOfDistribution: VolumeRange(minLPerKg: 0.8, maxLPerKg: 0.9),
                eliminationRoute: .hepatic,
                lipophilicity: .moderate
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .reuptakeInhibitor,
                    description: "Weak DAT inhibition — less euphoria than amphetamines"
                ),
                MechanismOfAction(
                    system: .histamine,
                    action: .releaser,
                    description: "Increases histamine release, promoting wakefulness"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Increases norepinephrine in hypothalamus"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine, .histamine],
            riskLevel: .low,
            legalStatus: .controlledScheduleIV,
            dataQuality: .robust,
            warnings: [
                "Rare but serious skin reactions (Stevens-Johnson syndrome) — stop if rash develops.",
                "Reduces effectiveness of hormonal contraceptives.",
                "Can interact with many medications via CYP3A4.",
                "May worsen anxiety in susceptible individuals.",
                "Long duration can cause insomnia if taken too late."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Sustained wakefulness",
                    "Improved focus",
                    "Reduced fatigue",
                    "Enhanced cognitive function"
                ],
                sideEffects: [
                    "Headache (most common)",
                    "Nausea",
                    "Anxiety",
                    "Insomnia",
                    "Dry mouth"
                ],
                comedownEffects: [
                    "Mild fatigue",
                    "Return of sleepiness"
                ],
                overdoseSymptoms: [
                    "Agitation",
                    "Insomnia",
                    "Tachycardia",
                    "Hypertension"
                ]
            ),
            citations: [
                Citations.goodmanGilman,
                Citations.stahls
            ]
        )
    }

    private var ephedrine: Substance {
        Substance(
            id: SubstanceIDs.ephedrine,
            name: "Ephedrine",
            commonNames: ["Ephedra", "Ma huang", "Bronchial asthma medication"],
            streetNames: ["Ephedra", "Herbal ecstasy"],
            category: .stimulant,
            description: "Ephedrine is a sympathomimetic amine found in Ephedra plants. Previously common in weight loss supplements; now regulated due to cardiovascular risks. Methamphetamine precursor.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 95, typical: 88)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 300)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 300),
                    notes: "Half-life 3-6 hours."
                ),
                metabolismPathway: [],
                activeMetabolites: [],
                proteinBinding: nil,
                volumeOfDistribution: VolumeRange(minLPerKg: 2, maxLPerKg: 3),
                eliminationRoute: .renal,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine from nerve terminals"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Weak dopamine release"
                )
            ],
            neurotransmitters: [.norepinephrine, .dopamine],
            riskLevel: .high,
            legalStatus: .prescriptionOnly,
            dataQuality: .robust,
            warnings: [
                "Cardiovascular risks: heart attack, stroke, sudden death.",
                "Banned in many dietary supplements due to deaths.",
                "Can cause severe hypertension.",
                "Dangerous with MAOIs — hypertensive crisis.",
                "Methamphetamine precursor — purchase restricted."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Increased energy",
                    "Appetite suppression",
                    "Bronchodilation",
                    "Mental alertness"
                ],
                sideEffects: [
                    "Increased heart rate",
                    "Elevated blood pressure",
                    "Anxiety",
                    "Insomnia",
                    "Tremors"
                ],
                comedownEffects: [
                    "Fatigue",
                    "Headache"
                ],
                overdoseSymptoms: [
                    "Severe hypertension",
                    "Heart attack",
                    "Stroke",
                    "Seizures"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }

    private var khat: Substance {
        Substance(
            id: SubstanceIDs.khat,
            name: "Khat",
            commonNames: ["Khat", "Qat", "Chat"],
            streetNames: ["Khat", "Qat", "Miraa", "Tohai"],
            category: .stimulant,
            description: "Khat is a plant containing cathinone and cathine, stimulants that are chewed for their amphetamine-like effects. Traditional use in East Africa and Arabian Peninsula.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 50, max: 80, typical: 65)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 30, typicalMinutes: 20)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 90, maxMinutes: 180, typicalMinutes: 120),
                    notes: "Cathinone rapidly degrades to cathine after harvest."
                ),
                metabolismPathway: [.cyp2d6],
                activeMetabolites: ["Cathine", "Norephedrine"],
                proteinBinding: nil,
                volumeOfDistribution: nil,
                eliminationRoute: .renal,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Cathinone releases dopamine via DAT reversal"
                ),
                MechanismOfAction(
                    system: .norepinephrine,
                    action: .releaser,
                    description: "Releases norepinephrine"
                )
            ],
            neurotransmitters: [.dopamine, .norepinephrine],
            riskLevel: .moderate,
            legalStatus: .variesByJurisdiction,
            dataQuality: .moderate,
            warnings: [
                "Cardiovascular effects: increased heart rate and blood pressure.",
                "Can cause insomnia and anxiety.",
                "Chronic use associated with oral health problems.",
                "Psychological dependence develops with regular use.",
                "Legal status varies widely by country."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Euphoria",
                    "Increased energy",
                    "Talkativeness",
                    "Reduced appetite"
                ],
                sideEffects: [
                    "Insomnia",
                    "Constipation",
                    "Dry mouth",
                    "Anxiety",
                    "Dental problems"
                ],
                comedownEffects: [
                    "Depression",
                    "Fatigue",
                    "Irritability"
                ],
                overdoseSymptoms: [
                    "Severe anxiety",
                    "Psychosis",
                    "Cardiovascular problems"
                ]
            ),
            citations: [
                Citations.goodmanGilman
            ]
        )
    }
}
