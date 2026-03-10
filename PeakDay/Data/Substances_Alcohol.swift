import Foundation

// MARK: - Alcohol Substances

extension SubstanceDatabase {

    var alcoholSubstances: [Substance] {
        [ethanol]
    }

    private var ethanol: Substance {
        Substance(
            id: SubstanceIDs.ethanol,
            name: "Ethanol (Alcohol)",
            commonNames: ["Alcohol", "Booze", "Drinks"],
            streetNames: ["Booze", "Sauce", "Hooch", "Liquid courage"],
            category: .alcohol,
            description: "Ethanol is a central nervous system depressant that affects GABA and glutamate neurotransmitter systems. It is the most widely used psychoactive substance globally.",
            routes: [.oral],
            pharmacokinetics: Pharmacokinetics(
                bioavailabilityByRoute: [
                    .oral: BioavailabilityRange(min: 80, max: 100, typical: 90)
                ],
                onsetByRoute: [
                    .oral: TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
                ],
                peakByRoute: [
                    .oral: TimeRange(minMinutes: 30, maxMinutes: 90, typicalMinutes: 60)
                ],
                durationByRoute: [
                    .oral: TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)
                ],
                halfLife: HalfLifeData(
                    parentCompound: TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
                    notes: "Alcohol follows zero-order kinetics at typical doses. The body metabolizes approximately 7-10g (one standard drink) per hour, not a percentage of remaining alcohol."
                ),
                metabolismPathway: [.cyp2e1],
                activeMetabolites: ["Acetaldehyde (toxic intermediate)", "Acetate"],
                proteinBinding: nil,
                volumeOfDistribution: VolumeRange(minLPerKg: 0.5, maxLPerKg: 0.7),
                eliminationRoute: .hepatic,
                lipophilicity: .low
            ),
            mechanisms: [
                MechanismOfAction(
                    system: .gaba,
                    action: .allostericModulator,
                    description: "Enhances GABA-A receptor activity, increasing inhibitory neurotransmission"
                ),
                MechanismOfAction(
                    system: .glutamate,
                    action: .antagonist,
                    description: "Inhibits NMDA glutamate receptors, reducing excitatory neurotransmission"
                ),
                MechanismOfAction(
                    system: .dopamine,
                    action: .releaser,
                    description: "Increases dopamine release in the nucleus accumbens (reward pathway)"
                )
            ],
            neurotransmitters: [.gaba, .glutamate, .dopamine, .serotonin],
            riskLevel: .moderate,
            legalStatus: .legal,
            dataQuality: .robust,
            warnings: [
                "Alcohol is a CNS depressant. Combining with other depressants (opioids, benzodiazepines, GHB) dramatically increases risk of fatal respiratory depression.",
                "Women metabolize alcohol more slowly due to lower levels of alcohol dehydrogenase (ADH) enzyme.",
                "Individuals with ALDH2 deficiency (common in East Asian populations) experience toxic acetaldehyde accumulation.",
                "Chronic use causes physical dependence. Alcohol withdrawal can be life-threatening and requires medical supervision.",
                "Impairs judgment, coordination, and reaction time at all doses."
            ],
            effects: SubstanceEffects(
                desiredEffects: [
                    "Relaxation and reduced anxiety",
                    "Social disinhibition",
                    "Euphoria (at lower doses)",
                    "Sedation"
                ],
                sideEffects: [
                    "Impaired coordination and motor control",
                    "Slurred speech",
                    "Impaired judgment",
                    "Nausea and vomiting",
                    "Memory impairment (blackouts at high doses)",
                    "Dehydration"
                ],
                comedownEffects: [
                    "Headache",
                    "Nausea",
                    "Fatigue",
                    "Anxiety (rebound)",
                    "Dehydration",
                    "Sleep disturbance (REM rebound)"
                ],
                overdoseSymptoms: [
                    "Confusion and stupor",
                    "Vomiting while unconscious (aspiration risk)",
                    "Seizures",
                    "Slow or irregular breathing",
                    "Hypothermia",
                    "Loss of consciousness",
                    "Death from respiratory depression"
                ]
            ),
            citations: [
                Citations.alcoholPharmacokinetics,
                Citations.alcoholMetabolismGender,
                Citations.alcoholADH,
                Citations.alcoholSleep,
                Citations.goodmanGilman
            ]
        )
    }
}
