import Foundation

// MARK: - Interaction Matrix

final class InteractionMatrix {
    static let shared = InteractionMatrix()

    private(set) var interactions: [Interaction] = []

    private init() {
        loadAllInteractions()
    }

    func findInteraction(substanceA: UUID, substanceB: UUID) -> Interaction? {
        interactions.first { interaction in
            (interaction.substanceAID == substanceA && interaction.substanceBID == substanceB) ||
            (interaction.substanceAID == substanceB && interaction.substanceBID == substanceA)
        }
    }

    func findInteractions(for substanceID: UUID) -> [Interaction] {
        interactions.filter { $0.involves(substanceID: substanceID) }
    }

    func checkCombination(substanceIDs: [UUID]) -> InteractionCheckResult {
        var foundInteractions: [InteractionWithSubstances] = []
        var maxRisk: InteractionRisk = .low
        var summaryWarnings: Set<String> = []

        let database = SubstanceDatabase.shared

        for i in 0..<substanceIDs.count {
            for j in (i+1)..<substanceIDs.count {
                if let interaction = findInteraction(substanceA: substanceIDs[i], substanceB: substanceIDs[j]),
                   let substanceA = database.substance(byID: substanceIDs[i]),
                   let substanceB = database.substance(byID: substanceIDs[j]) {

                    foundInteractions.append(InteractionWithSubstances(
                        interaction: interaction,
                        substanceA: substanceA,
                        substanceB: substanceB
                    ))

                    if interaction.riskLevel > maxRisk {
                        maxRisk = interaction.riskLevel
                    }

                    interaction.warnings.forEach { summaryWarnings.insert($0) }
                }
            }
        }

        let substances = substanceIDs.compactMap { database.substance(byID: $0) }

        return InteractionCheckResult(
            substances: substances,
            interactions: foundInteractions,
            overallRisk: maxRisk,
            summaryWarnings: Array(summaryWarnings)
        )
    }

    private func loadAllInteractions() {
        interactions = [
            // MARK: - LIFE-THREATENING Combinations

            // Alcohol + Opioids
            Interaction(
                substanceAID: SubstanceIDs.ethanol,
                substanceBID: SubstanceIDs.heroin,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both alcohol and opioids cause respiratory depression through different mechanisms. Alcohol enhances GABA activity while opioids directly suppress the brainstem respiratory center. Together, these effects are synergistic, not additive—meaning the combined respiratory depression is greater than the sum of each alone.",
                effects: [
                    "Profound respiratory depression",
                    "Loss of consciousness",
                    "Aspiration of vomit",
                    "Hypoxia and brain damage",
                    "Death"
                ],
                warnings: [
                    "This combination is a leading cause of overdose death.",
                    "Even small amounts of alcohol can be dangerous with opioids.",
                    "Tolerance to euphoria develops faster than tolerance to respiratory depression."
                ],
                recommendations: [
                    "Never combine these substances.",
                    "If someone is unresponsive after using both, call emergency services immediately.",
                    "Naloxone can reverse opioid effects but not alcohol effects."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.cnsDepressionInteraction]
            ),

            Interaction(
                substanceAID: SubstanceIDs.ethanol,
                substanceBID: SubstanceIDs.oxycodone,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both substances cause CNS and respiratory depression. Alcohol may also affect oxycodone metabolism, potentially increasing blood levels. The combination greatly increases risk of fatal respiratory depression.",
                effects: [
                    "Severe respiratory depression",
                    "Extreme sedation",
                    "Loss of consciousness",
                    "Death"
                ],
                warnings: [
                    "Prescription opioid + alcohol is one of the most common causes of accidental overdose.",
                    "Do not drink any alcohol while taking opioid medications."
                ],
                recommendations: [
                    "Avoid all alcohol when taking opioid medications.",
                    "Inform prescribers about alcohol use."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.cnsDepressionInteraction]
            ),

            Interaction(
                substanceAID: SubstanceIDs.ethanol,
                substanceBID: SubstanceIDs.fentanyl,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Fentanyl is extremely potent, and even tiny amounts combined with alcohol can cause fatal respiratory depression. The margin between a recreational dose and a lethal dose is extremely narrow.",
                effects: [
                    "Rapid onset of respiratory depression",
                    "Loss of consciousness",
                    "Death within minutes"
                ],
                warnings: [
                    "EXTREMELY DANGEROUS: Fentanyl doses are measured in micrograms.",
                    "Alcohol accelerates and intensifies fentanyl's effects."
                ],
                recommendations: [
                    "Never combine under any circumstances.",
                    "Multiple doses of naloxone may be required to reverse fentanyl."
                ],
                citations: [Citations.fentanylReview, Citations.cnsDepressionInteraction]
            ),

            // Alcohol + Benzodiazepines
            Interaction(
                substanceAID: SubstanceIDs.ethanol,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both substances enhance GABA-A receptor activity, causing synergistic CNS depression. Alcohol also inhibits CYP3A4, potentially increasing alprazolam blood levels. This combination is particularly dangerous because both cause amnesia, leading users to forget how much they've taken.",
                effects: [
                    "Severe CNS depression",
                    "Respiratory depression",
                    "Complete amnesia (blackout)",
                    "Loss of consciousness",
                    "Aspiration and death"
                ],
                warnings: [
                    "Blackouts make it impossible to remember taking additional doses.",
                    "Falls and accidents are extremely common.",
                    "This combination is frequently lethal."
                ],
                recommendations: [
                    "Never combine alcohol and benzodiazepines.",
                    "If prescribed benzodiazepines, abstain completely from alcohol."
                ],
                citations: [Citations.cnsDepressionInteraction, Citations.benzoPharmacokinetics]
            ),

            Interaction(
                substanceAID: SubstanceIDs.ethanol,
                substanceBID: SubstanceIDs.diazepam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Synergistic GABA-A enhancement causes profound CNS depression. Diazepam's very long half-life (and its active metabolites) means the danger period extends for days.",
                effects: [
                    "Prolonged severe sedation",
                    "Respiratory depression",
                    "Coma"
                ],
                warnings: [
                    "Effects can persist for days due to diazepam's long-acting metabolites.",
                    "Do not assume you're safe the next day."
                ],
                recommendations: [
                    "Avoid alcohol entirely when taking diazepam."
                ],
                citations: [Citations.cnsDepressionInteraction, Citations.benzoPharmacokinetics]
            ),

            // Alcohol + GHB
            Interaction(
                substanceAID: SubstanceIDs.ethanol,
                substanceBID: SubstanceIDs.ghb,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both act on GABA receptors (alcohol on GABA-A, GHB on GABA-B). The combination causes profound and unpredictable CNS depression. GHB's steep dose-response curve becomes even steeper with alcohol present.",
                effects: [
                    "Sudden unconsciousness",
                    "Vomiting while unconscious (aspiration)",
                    "Respiratory arrest",
                    "Death"
                ],
                warnings: [
                    "EXTREMELY DANGEROUS even at low doses of each.",
                    "GHB alone has a narrow safety margin; alcohol makes it nearly nonexistent.",
                    "Effects can be delayed and then hit suddenly."
                ],
                recommendations: [
                    "Never combine under any circumstances.",
                    "GHB + alcohol is one of the most dangerous drug combinations."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Opioids + Benzodiazepines
            Interaction(
                substanceAID: SubstanceIDs.heroin,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Opioids suppress the brainstem respiratory center while benzodiazepines reduce the brain's response to rising CO2 levels. Together, they eliminate the body's primary mechanisms for maintaining breathing.",
                effects: [
                    "Fatal respiratory depression",
                    "Loss of consciousness",
                    "Death"
                ],
                warnings: [
                    "This combination is responsible for a large proportion of overdose deaths.",
                    "The FDA has issued black box warnings about this combination.",
                    "Street heroin often contains fentanyl, making this even more dangerous."
                ],
                recommendations: [
                    "Never combine opioids and benzodiazepines.",
                    "If prescribed both, discuss alternatives with your physician."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            Interaction(
                substanceAID: SubstanceIDs.oxycodone,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Synergistic respiratory depression from combined opioid and benzodiazepine mechanisms. This is one of the most commonly co-prescribed dangerous combinations.",
                effects: [
                    "Respiratory depression",
                    "Extreme sedation",
                    "Overdose death"
                ],
                warnings: [
                    "FDA black box warning exists for this combination.",
                    "Even at prescribed doses, this combination can be fatal."
                ],
                recommendations: [
                    "Avoid if possible; if medically necessary, use lowest doses and close monitoring."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            Interaction(
                substanceAID: SubstanceIDs.fentanyl,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Fentanyl's extreme potency combined with benzodiazepine respiratory effects creates an extremely narrow margin before fatal overdose.",
                effects: [
                    "Rapid respiratory arrest",
                    "Death within minutes"
                ],
                warnings: [
                    "EXTREMELY HIGH LETHALITY.",
                    "Counterfeit pills may contain fentanyl—never combine benzodiazepines with any opioid of uncertain origin."
                ],
                recommendations: [
                    "Never combine under any circumstances."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.fentanylReview]
            ),

            // MARK: - DANGEROUS Combinations

            // MDMA + MAOIs/SSRIs (Serotonin Syndrome)
            Interaction(
                substanceAID: SubstanceIDs.mdma,
                substanceBID: SubstanceIDs.tramadol,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Both MDMA and tramadol increase serotonin levels. MDMA causes massive serotonin release while tramadol inhibits reuptake. The combination can cause serotonin syndrome, a potentially fatal condition.",
                effects: [
                    "Serotonin syndrome",
                    "Hyperthermia",
                    "Seizures",
                    "Muscle rigidity",
                    "Autonomic instability"
                ],
                warnings: [
                    "Serotonin syndrome can be fatal.",
                    "Symptoms can develop rapidly and progress quickly.",
                    "Tramadol also lowers seizure threshold."
                ],
                recommendations: [
                    "Never combine MDMA with any serotonergic medication.",
                    "Wait at least 2 weeks after stopping SSRIs before using MDMA (longer for fluoxetine)."
                ],
                citations: [Citations.serotoninSyndrome, Citations.mdmaPharmacokinetics]
            ),

            // Cocaine + Alcohol (Cocaethylene)
            Interaction(
                substanceAID: SubstanceIDs.cocaine,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacokinetic,
                riskLevel: .dangerous,
                mechanism: "When cocaine and alcohol are consumed together, the liver produces cocaethylene, a unique metabolite that doesn't form with either substance alone. Cocaethylene has a longer half-life than cocaine and is more cardiotoxic.",
                effects: [
                    "Prolonged stimulant effects (cocaethylene half-life: 5+ hours vs cocaine: 1 hour)",
                    "Increased cardiotoxicity",
                    "Higher risk of sudden cardiac death",
                    "Increased impulsivity and risk-taking"
                ],
                warnings: [
                    "Cocaethylene is more toxic to the heart than cocaine alone.",
                    "Effects last much longer, leading to prolonged cardiovascular stress.",
                    "This is one of the most common dangerous drug combinations."
                ],
                recommendations: [
                    "Avoid combining cocaine and alcohol.",
                    "The combination feels 'better' but is significantly more dangerous."
                ],
                citations: [Citations.cocaethylene, Citations.cocainePharmacokinetics]
            ),

            // THC + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.thcSmoked,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Alcohol increases THC absorption and blood levels. THC can mask some effects of alcohol intoxication while alcohol intensifies THC's psychoactive effects. The combination causes multiplicative impairment—not additive.",
                effects: [
                    "Dramatically increased impairment",
                    "Severe nausea and vomiting ('greening out')",
                    "Pronounced cognitive dysfunction",
                    "Memory blackouts",
                    "Extreme dizziness"
                ],
                warnings: [
                    "Impairment is multiplicative, not additive.",
                    "'Greening out' (severe nausea, sweating, pallor) is common.",
                    "Order matters: alcohol before cannabis typically causes more severe effects."
                ],
                recommendations: [
                    "If combining, use much less of each substance than you would alone.",
                    "Do not drive or operate machinery."
                ],
                citations: [Citations.thcPharmacokinetics, Citations.alcoholPharmacokinetics]
            ),

            // Stimulants + Depressants (Masking)
            Interaction(
                substanceAID: SubstanceIDs.cocaine,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Stimulants mask the sedating effects of depressants, allowing users to take dangerous amounts without feeling impaired. When the stimulant wears off, the full depressant effect can emerge suddenly, causing respiratory depression.",
                effects: [
                    "Masked impairment leading to overdose",
                    "Delayed respiratory depression when stimulant wears off",
                    "Cardiovascular stress",
                    "Unpredictable effects"
                ],
                warnings: [
                    "The stimulant wears off faster than the depressant.",
                    "Users may take more depressant than they realize because they 'don't feel it.'",
                    "Cardiac strain from opposing effects on heart."
                ],
                recommendations: [
                    "Avoid combining stimulants and depressants.",
                    "If combination occurred, monitor carefully as stimulant wears off."
                ],
                citations: [Citations.cnsDepressionInteraction, Citations.cocainePharmacokinetics]
            ),

            // MARK: - MODERATE Risk Combinations

            // Caffeine + Amphetamine
            Interaction(
                substanceAID: SubstanceIDs.caffeine,
                substanceBID: SubstanceIDs.amphetamine,
                interactionType: .pharmacodynamic,
                riskLevel: .moderate,
                mechanism: "Both substances increase norepinephrine and have sympathomimetic effects. The combination can cause excessive cardiovascular stimulation and increased anxiety.",
                effects: [
                    "Increased heart rate and blood pressure",
                    "Anxiety and jitteriness",
                    "Insomnia",
                    "Potential cardiac stress"
                ],
                warnings: [
                    "Moderate caffeine may be tolerable, but high doses are risky.",
                    "Both substances affect sleep—combination worsens insomnia."
                ],
                recommendations: [
                    "Limit caffeine intake when taking amphetamines.",
                    "Monitor for excessive anxiety or cardiac symptoms."
                ],
                citations: [Citations.caffeinePharmacokinetics, Citations.amphetaminePharmacokinetics]
            ),

            // Cannabis + Psychedelics
            Interaction(
                substanceAID: SubstanceIDs.thcSmoked,
                substanceBID: SubstanceIDs.psilocybin,
                interactionType: .pharmacodynamic,
                riskLevel: .moderate,
                mechanism: "Cannabis can intensify and alter psychedelic experiences unpredictably. THC may increase anxiety, paranoia, and confusion during a psychedelic experience.",
                effects: [
                    "Intensified psychedelic effects",
                    "Increased risk of anxiety or panic",
                    "Unpredictable alteration of experience",
                    "Extended duration"
                ],
                warnings: [
                    "Effects can be unpredictable even for experienced users.",
                    "Can trigger challenging psychological experiences.",
                    "Wait until experienced with psychedelics alone before adding cannabis."
                ],
                recommendations: [
                    "If combining, use cannabis after the peak of the psychedelic.",
                    "Use much less cannabis than usual."
                ],
                citations: [Citations.psilocybinPharmacokinetics, Citations.thcPharmacokinetics]
            ),

            // Ketamine + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.ketamine,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Both cause CNS depression and impair coordination. The combination greatly increases risk of vomiting while dissociated (aspiration risk) and respiratory depression.",
                effects: [
                    "Profound disorientation",
                    "Increased vomiting risk",
                    "Aspiration pneumonia risk",
                    "Respiratory depression"
                ],
                warnings: [
                    "Vomiting while in a K-hole with alcohol is extremely dangerous.",
                    "Cannot protect airway while dissociated."
                ],
                recommendations: [
                    "Avoid combining.",
                    "If exposure occurs, place in recovery position and monitor breathing."
                ],
                citations: [Citations.ketaminePharmacokinetics, Citations.cnsDepressionInteraction]
            ),

            // DXM + SSRIs/Serotonergics
            Interaction(
                substanceAID: SubstanceIDs.dxm,
                substanceBID: SubstanceIDs.tramadol,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "DXM is a serotonin reuptake inhibitor. Combining with other serotonergics can cause serotonin syndrome. DXM also lowers seizure threshold.",
                effects: [
                    "Serotonin syndrome",
                    "Seizures (both lower threshold)",
                    "Hyperthermia",
                    "Death"
                ],
                warnings: [
                    "DXM is found in OTC medications—people may not realize they're taking it.",
                    "Serotonin syndrome can develop rapidly."
                ],
                recommendations: [
                    "Never combine DXM with any serotonergic medication.",
                    "Check all medication ingredients for DXM."
                ],
                citations: [Citations.serotoninSyndrome]
            ),

            // MARK: - NEW SUBSTANCE INTERACTIONS

            // Morphine + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.morphine,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Morphine and alcohol both cause respiratory depression through different mechanisms. The combination is synergistic, causing profound respiratory suppression that can be fatal.",
                effects: [
                    "Severe respiratory depression",
                    "Loss of consciousness",
                    "Aspiration risk",
                    "Death"
                ],
                warnings: [
                    "This combination is frequently lethal.",
                    "Even therapeutic doses of morphine become dangerous with alcohol."
                ],
                recommendations: [
                    "Never combine morphine with alcohol.",
                    "If prescribed morphine, abstain from alcohol completely."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.cnsDepressionInteraction]
            ),

            // Morphine + Benzodiazepines
            Interaction(
                substanceAID: SubstanceIDs.morphine,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both substances cause respiratory depression. Morphine suppresses the brainstem respiratory center while benzodiazepines reduce the brain's response to CO2 buildup.",
                effects: [
                    "Fatal respiratory depression",
                    "Profound sedation",
                    "Death"
                ],
                warnings: [
                    "FDA black box warning exists for this combination.",
                    "Even prescribed doses can be fatal when combined."
                ],
                recommendations: [
                    "Avoid combining opioids and benzodiazepines whenever possible."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            // Hydrocodone + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.hydrocodone,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Hydrocodone is commonly prescribed and often combined with alcohol unknowingly. Both cause CNS and respiratory depression with synergistic effects.",
                effects: [
                    "Respiratory depression",
                    "Severe sedation",
                    "Loss of consciousness",
                    "Death"
                ],
                warnings: [
                    "Hydrocodone (Vicodin, Norco) is one of the most commonly prescribed opioids.",
                    "Social drinking while on hydrocodone is extremely dangerous."
                ],
                recommendations: [
                    "No alcohol while taking hydrocodone.",
                    "Wait until opioid is fully cleared before drinking."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.cnsDepressionInteraction]
            ),

            // Hydrocodone + Benzodiazepines
            Interaction(
                substanceAID: SubstanceIDs.hydrocodone,
                substanceBID: SubstanceIDs.diazepam,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Synergistic respiratory depression from combined opioid and benzodiazepine mechanisms. This is a common co-prescribed combination with high fatality risk.",
                effects: [
                    "Respiratory depression",
                    "Overdose death"
                ],
                warnings: [
                    "This combination accounts for many accidental overdose deaths."
                ],
                recommendations: [
                    "Avoid this combination; discuss alternatives with prescriber."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            // Kratom + Opioids
            Interaction(
                substanceAID: SubstanceIDs.kratom,
                substanceBID: SubstanceIDs.oxycodone,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Kratom contains opioid receptor agonists. Combining with pharmaceutical opioids causes additive respiratory depression and increases overdose risk.",
                effects: [
                    "Additive respiratory depression",
                    "Increased sedation",
                    "Overdose risk"
                ],
                warnings: [
                    "Kratom is often mistakenly believed to be 'safe' because it's 'natural.'",
                    "Deaths have occurred from kratom + opioid combinations."
                ],
                recommendations: [
                    "Do not combine kratom with any opioids.",
                    "If using kratom for opioid withdrawal, do not use other opioids simultaneously."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Kratom + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.kratom,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Both substances cause CNS depression. Kratom's opioid-like effects combined with alcohol can cause significant respiratory and cardiovascular depression.",
                effects: [
                    "Increased sedation",
                    "Respiratory depression",
                    "Nausea and vomiting",
                    "Impaired coordination"
                ],
                warnings: [
                    "Kratom + alcohol has caused fatalities.",
                    "Effects are unpredictable due to variable kratom potency."
                ],
                recommendations: [
                    "Avoid combining kratom with alcohol."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Buprenorphine + Benzodiazepines
            Interaction(
                substanceAID: SubstanceIDs.buprenorphine,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "While buprenorphine has a ceiling effect for respiratory depression alone, combining with benzodiazepines removes this ceiling and significantly increases overdose risk.",
                effects: [
                    "Loss of buprenorphine's safety ceiling",
                    "Respiratory depression",
                    "Overdose"
                ],
                warnings: [
                    "Many buprenorphine overdose deaths involve benzodiazepines.",
                    "Even on maintenance therapy, benzodiazepines are dangerous."
                ],
                recommendations: [
                    "Avoid benzodiazepines while on buprenorphine maintenance.",
                    "If prescribed both, use lowest possible doses with monitoring."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            // GBL + Alcohol (same danger as GHB)
            Interaction(
                substanceAID: SubstanceIDs.gbl,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "GBL converts to GHB in the body. Both GHB and alcohol affect GABA receptors, causing synergistic and unpredictable CNS depression. GBL's faster absorption makes timing effects more difficult.",
                effects: [
                    "Sudden unconsciousness",
                    "Respiratory arrest",
                    "Aspiration",
                    "Death"
                ],
                warnings: [
                    "GBL is converted to GHB—same dangers apply.",
                    "GBL may hit faster than GHB, making it even more dangerous with alcohol.",
                    "EXTREMELY DANGEROUS even at low doses."
                ],
                recommendations: [
                    "Never combine GBL with alcohol under any circumstances."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Clonazolam + Alcohol (designer benzo - extra dangerous)
            Interaction(
                substanceAID: SubstanceIDs.clonazolam,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Clonazolam is an extremely potent designer benzodiazepine, active in microgram doses. Combined with alcohol, profound CNS depression occurs rapidly.",
                effects: [
                    "Severe CNS depression",
                    "Complete blackout",
                    "Respiratory depression",
                    "Death"
                ],
                warnings: [
                    "Clonazolam is active at 100-250 micrograms—extremely potent.",
                    "Blackouts are nearly guaranteed with alcohol.",
                    "Dosing errors are easy and fatal."
                ],
                recommendations: [
                    "Never combine designer benzodiazepines with alcohol.",
                    "Clonazolam is not approved for medical use anywhere."
                ],
                citations: [Citations.cnsDepressionInteraction, Citations.benzoPharmacokinetics]
            ),

            // Clonazolam + Opioids
            Interaction(
                substanceAID: SubstanceIDs.clonazolam,
                substanceBID: SubstanceIDs.heroin,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Designer benzodiazepines combined with opioids have contributed to numerous overdose deaths. Clonazolam's high potency makes accidental overdose especially likely.",
                effects: [
                    "Rapid respiratory failure",
                    "Death"
                ],
                warnings: [
                    "This combination has caused many deaths.",
                    "Designer benzos are often found in counterfeit pills."
                ],
                recommendations: [
                    "Never combine."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            // Barbiturates + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.barbiturates,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both barbiturates and alcohol enhance GABA activity. Unlike benzodiazepines, barbiturates directly open chloride channels at high doses. This combination causes profound and unpredictable CNS depression.",
                effects: [
                    "Severe respiratory depression",
                    "Cardiovascular collapse",
                    "Coma",
                    "Death"
                ],
                warnings: [
                    "Barbiturates have a very narrow therapeutic window.",
                    "This combination was historically a common method of suicide.",
                    "No specific antidote exists."
                ],
                recommendations: [
                    "Never combine barbiturates with alcohol."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Barbiturates + Opioids
            Interaction(
                substanceAID: SubstanceIDs.barbiturates,
                substanceBID: SubstanceIDs.oxycodone,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Both cause respiratory depression through different mechanisms. Barbiturates' direct GABA action combined with opioid brainstem suppression is particularly dangerous.",
                effects: [
                    "Fatal respiratory depression"
                ],
                warnings: [
                    "This combination is extremely lethal."
                ],
                recommendations: [
                    "Never combine."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.cnsDepressionInteraction]
            ),

            // PCP + Stimulants
            Interaction(
                substanceAID: SubstanceIDs.pcp,
                substanceBID: SubstanceIDs.cocaine,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "PCP causes dopamine release and reuptake inhibition. Adding stimulants like cocaine dramatically increases cardiovascular strain and psychosis risk.",
                effects: [
                    "Severe hypertension",
                    "Tachycardia",
                    "Hyperthermia",
                    "Acute psychosis",
                    "Violent behavior",
                    "Stroke"
                ],
                warnings: [
                    "Extreme cardiovascular danger.",
                    "High risk of psychotic episode with violence."
                ],
                recommendations: [
                    "Never combine PCP with stimulants."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // PCP + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.pcp,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Alcohol may intensify PCP's dissociative and disinhibiting effects unpredictably. Both impair coordination dramatically.",
                effects: [
                    "Extreme disorientation",
                    "Unpredictable behavior",
                    "Loss of pain perception with injury risk",
                    "Respiratory depression"
                ],
                warnings: [
                    "Behavior becomes extremely unpredictable.",
                    "Users may not recognize injuries due to PCP's anesthetic effects."
                ],
                recommendations: [
                    "Avoid combining."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // MXE + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.mxe,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "MXE is a potent dissociative with longer duration than ketamine. Combined with alcohol, respiratory depression and aspiration risk increase significantly.",
                effects: [
                    "Prolonged dissociation",
                    "Respiratory depression",
                    "Aspiration risk",
                    "Memory blackout"
                ],
                warnings: [
                    "MXE's long duration (3-5 hours) means danger period is extended.",
                    "Cannot protect airway while dissociated."
                ],
                recommendations: [
                    "Avoid combining MXE with alcohol."
                ],
                citations: [Citations.ketaminePharmacokinetics, Citations.cnsDepressionInteraction]
            ),

            // Ayahuasca + Stimulants (MAOI interaction)
            Interaction(
                substanceAID: SubstanceIDs.ayahuasca,
                substanceBID: SubstanceIDs.cocaine,
                interactionType: .pharmacokinetic,
                riskLevel: .lifeThreatening,
                mechanism: "Ayahuasca contains MAOIs (harmine, harmaline) which prevent breakdown of monoamines. Cocaine's dopamine and norepinephrine effects become dangerously potentiated, causing hypertensive crisis.",
                effects: [
                    "Hypertensive crisis",
                    "Stroke",
                    "Cardiac arrhythmia",
                    "Hyperthermia",
                    "Death"
                ],
                warnings: [
                    "MAOIs in ayahuasca persist for 24+ hours.",
                    "ANY stimulant is extremely dangerous with ayahuasca."
                ],
                recommendations: [
                    "No stimulants for at least 24 hours before or after ayahuasca.",
                    "This includes caffeine, amphetamines, cocaine, MDMA."
                ],
                citations: [Citations.serotoninSyndrome]
            ),

            // Ayahuasca + MDMA (Serotonin Syndrome)
            Interaction(
                substanceAID: SubstanceIDs.ayahuasca,
                substanceBID: SubstanceIDs.mdma,
                interactionType: .pharmacokinetic,
                riskLevel: .lifeThreatening,
                mechanism: "Ayahuasca's MAOIs prevent serotonin breakdown while MDMA causes massive serotonin release. This combination causes severe serotonin syndrome, which can be fatal.",
                effects: [
                    "Severe serotonin syndrome",
                    "Hyperthermia (body temperature >41°C)",
                    "Seizures",
                    "Muscle rigidity",
                    "Multi-organ failure",
                    "Death"
                ],
                warnings: [
                    "This is one of the most dangerous drug combinations possible.",
                    "Serotonin syndrome can progress to death within hours.",
                    "MAOI effects persist 24+ hours after ayahuasca."
                ],
                recommendations: [
                    "NEVER combine MDMA with ayahuasca.",
                    "Wait at least 24-48 hours after ayahuasca before any serotonergic."
                ],
                citations: [Citations.serotoninSyndrome, Citations.mdmaPharmacokinetics]
            ),

            // NBOMe + Any Stimulant
            Interaction(
                substanceAID: SubstanceIDs.nbome,
                substanceBID: SubstanceIDs.cocaine,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "NBOMe compounds cause intense vasoconstriction and cardiovascular stress on their own. Adding stimulants dramatically increases risk of cardiac events and stroke.",
                effects: [
                    "Severe vasoconstriction",
                    "Hypertensive crisis",
                    "Cardiac arrest",
                    "Stroke",
                    "Seizures",
                    "Death"
                ],
                warnings: [
                    "NBOMe alone has caused numerous deaths.",
                    "Adding ANY stimulant is extremely dangerous.",
                    "NBOMe is often sold as LSD—may not know you have it."
                ],
                recommendations: [
                    "Never combine NBOMe with stimulants.",
                    "Test substances before use—NBOMe is bitter/numbing (LSD is not)."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // NBOMe + Cannabis
            Interaction(
                substanceAID: SubstanceIDs.nbome,
                substanceBID: SubstanceIDs.thcSmoked,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Cannabis can intensify NBOMe's unpredictable effects and increase cardiovascular strain. It may also worsen anxiety and panic reactions.",
                effects: [
                    "Intensified cardiovascular strain",
                    "Severe anxiety/panic",
                    "Prolonged intense experience",
                    "Increased seizure risk"
                ],
                warnings: [
                    "NBOMe effects are already unpredictable and dangerous.",
                    "Cannabis intensification can push experience into medical emergency."
                ],
                recommendations: [
                    "Do not combine any substance with NBOMe."
                ],
                citations: [Citations.thcPharmacokinetics]
            ),

            // Gabapentin + Opioids
            Interaction(
                substanceAID: SubstanceIDs.gabapentin,
                substanceBID: SubstanceIDs.oxycodone,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Gabapentin enhances opioid-induced respiratory depression. This combination has emerged as a significant cause of overdose deaths in recent years.",
                effects: [
                    "Enhanced respiratory depression",
                    "Increased sedation",
                    "Overdose risk"
                ],
                warnings: [
                    "FDA warning issued for gabapentinoid + opioid combination.",
                    "This combination has contributed to rising overdose deaths."
                ],
                recommendations: [
                    "Avoid combining gabapentinoids with opioids.",
                    "If medically necessary, use lowest doses with monitoring."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            // Gabapentin + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.gabapentin,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Both substances cause CNS depression. Gabapentin may also affect alcohol absorption and enhance its effects.",
                effects: [
                    "Increased sedation",
                    "Respiratory depression",
                    "Dizziness and falls",
                    "Memory impairment"
                ],
                warnings: [
                    "Even moderate alcohol use with gabapentin increases risks.",
                    "Effects may be stronger than expected."
                ],
                recommendations: [
                    "Avoid or minimize alcohol while taking gabapentin."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Pregabalin + Opioids
            Interaction(
                substanceAID: SubstanceIDs.pregabalin,
                substanceBID: SubstanceIDs.oxycodone,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Pregabalin potentiates opioid respiratory depression more than gabapentin. This combination significantly increases overdose risk.",
                effects: [
                    "Significant respiratory depression",
                    "Enhanced sedation",
                    "Overdose"
                ],
                warnings: [
                    "Pregabalin + opioid deaths have increased dramatically.",
                    "Risk is higher than with gabapentin."
                ],
                recommendations: [
                    "Avoid combining pregabalin with opioids."
                ],
                citations: [Citations.opioidBenzoInteraction]
            ),

            // Amyl Nitrite (Poppers) + Sildenafil/PDE5 inhibitors - approximating with stimulant
            Interaction(
                substanceAID: SubstanceIDs.amylNitrite,
                substanceBID: SubstanceIDs.cocaine,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Poppers cause vasodilation and blood pressure drop. Cocaine causes vasoconstriction and blood pressure spike. This push-pull on the cardiovascular system is extremely stressful.",
                effects: [
                    "Severe blood pressure fluctuations",
                    "Cardiac arrhythmia",
                    "Stroke",
                    "Heart attack"
                ],
                warnings: [
                    "Cardiovascular system under extreme stress.",
                    "May trigger cardiac events."
                ],
                recommendations: [
                    "Never combine poppers with stimulants."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Solvents + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.solvents,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Volatile solvents sensitize the heart to catecholamines and cause CNS depression. Adding alcohol increases CNS depression and cardiac risks dramatically.",
                effects: [
                    "Sudden Sniffing Death Syndrome",
                    "Cardiac arrhythmia",
                    "Respiratory depression",
                    "Death"
                ],
                warnings: [
                    "Solvents can cause sudden death even on first use.",
                    "Adding alcohol dramatically increases all risks."
                ],
                recommendations: [
                    "Never combine inhalants with any other substance."
                ],
                citations: [Citations.cnsDepressionInteraction]
            ),

            // Methamphetamine + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.methamphetamine,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Methamphetamine masks alcohol's sedating effects, leading users to drink more. The cardiovascular system experiences stress from both substances simultaneously.",
                effects: [
                    "Masked alcohol intoxication leading to alcohol poisoning",
                    "Cardiovascular strain",
                    "Dehydration",
                    "Hyperthermia"
                ],
                warnings: [
                    "Users may drink far more than they realize.",
                    "When meth wears off, full alcohol intoxication emerges suddenly."
                ],
                recommendations: [
                    "Avoid combining stimulants with alcohol."
                ],
                citations: [Citations.amphetaminePharmacokinetics, Citations.alcoholPharmacokinetics]
            ),

            // Methamphetamine + Benzodiazepines
            Interaction(
                substanceAID: SubstanceIDs.methamphetamine,
                substanceBID: SubstanceIDs.alprazolam,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "Stimulants mask depressant effects, leading to higher doses of each. When the stimulant wears off, depressant effects emerge full force, risking respiratory depression.",
                effects: [
                    "Masked depressant effects",
                    "Delayed respiratory depression",
                    "Cardiovascular strain",
                    "Unpredictable effects"
                ],
                warnings: [
                    "The benzodiazepine will outlast the meth—danger emerges as meth wears off."
                ],
                recommendations: [
                    "Avoid combining stimulants and depressants."
                ],
                citations: [Citations.amphetaminePharmacokinetics, Citations.benzoPharmacokinetics]
            ),

            // Synthetic Cannabinoids + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.syntheticCannabinoids,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Synthetic cannabinoids are extremely potent and unpredictable. Adding alcohol increases CNS depression and cardiovascular risks significantly.",
                effects: [
                    "Severe sedation",
                    "Respiratory depression",
                    "Cardiovascular events",
                    "Seizures",
                    "Psychosis"
                ],
                warnings: [
                    "Synthetic cannabinoids are NOT like natural cannabis.",
                    "Effects are extremely unpredictable and potent.",
                    "Many deaths have occurred from synthetics alone."
                ],
                recommendations: [
                    "Avoid synthetic cannabinoids entirely.",
                    "Never combine with alcohol or any other substance."
                ],
                citations: [Citations.thcPharmacokinetics, Citations.cnsDepressionInteraction]
            ),

            // MDA + MDMA (neurotoxicity)
            Interaction(
                substanceAID: SubstanceIDs.mda,
                substanceBID: SubstanceIDs.mdma,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "Both substances cause significant serotonin release and neurotoxicity. Combining them increases strain on serotonin systems and dramatically increases neurotoxic potential.",
                effects: [
                    "Excessive serotonin release",
                    "Hyperthermia",
                    "Increased neurotoxicity",
                    "Severe comedown"
                ],
                warnings: [
                    "MDA is more neurotoxic than MDMA.",
                    "Combining multiplies neurotoxic effects.",
                    "Extended recovery period required."
                ],
                recommendations: [
                    "Never combine multiple entactogens.",
                    "If MDA is present in MDMA, effects will be more neurotoxic."
                ],
                citations: [Citations.mdmaPharmacokinetics, Citations.serotoninSyndrome]
            ),

            // 2C-B + MAOIs
            Interaction(
                substanceAID: SubstanceIDs.twoCB,
                substanceBID: SubstanceIDs.ayahuasca,
                interactionType: .pharmacokinetic,
                riskLevel: .dangerous,
                mechanism: "2C-B is a phenethylamine that may be affected by MAO inhibition. MAOIs in ayahuasca could potentiate and extend 2C-B's effects unpredictably.",
                effects: [
                    "Prolonged and intensified effects",
                    "Increased cardiovascular strain",
                    "Unpredictable duration and intensity"
                ],
                warnings: [
                    "Phenethylamine psychedelics may interact with MAOIs.",
                    "Effects could be much longer and stronger than expected."
                ],
                recommendations: [
                    "Do not combine 2C-x compounds with MAOIs or ayahuasca."
                ],
                citations: [Citations.serotoninSyndrome]
            ),

            // DOx + Stimulants
            Interaction(
                substanceAID: SubstanceIDs.dox,
                substanceBID: SubstanceIDs.amphetamine,
                interactionType: .pharmacodynamic,
                riskLevel: .dangerous,
                mechanism: "DOx compounds already have significant stimulant effects and very long duration (16-30 hours). Adding stimulants increases cardiovascular strain over an extremely long period.",
                effects: [
                    "Severe cardiovascular strain for many hours",
                    "Hyperthermia",
                    "Vasoconstriction",
                    "Anxiety and panic"
                ],
                warnings: [
                    "DOx effects last 16-30 hours.",
                    "Cardiovascular strain is sustained for entire duration.",
                    "Adding stimulants is extremely dangerous."
                ],
                recommendations: [
                    "Never combine DOx compounds with stimulants."
                ],
                citations: [Citations.amphetaminePharmacokinetics]
            ),

            // Lorazepam + Opioids
            Interaction(
                substanceAID: SubstanceIDs.lorazepam,
                substanceBID: SubstanceIDs.fentanyl,
                interactionType: .pharmacodynamic,
                riskLevel: .lifeThreatening,
                mechanism: "Lorazepam is commonly used in medical settings and frequently co-prescribed with opioids. The combination causes synergistic respiratory depression.",
                effects: [
                    "Respiratory depression",
                    "Sedation",
                    "Overdose death"
                ],
                warnings: [
                    "Hospital-strength combination—very dangerous outside medical supervision.",
                    "Even with monitoring, this combination carries significant risk."
                ],
                recommendations: [
                    "Only combine under direct medical supervision with monitoring equipment."
                ],
                citations: [Citations.opioidBenzoInteraction, Citations.fentanylReview]
            ),

            // 6-APB + Alcohol
            Interaction(
                substanceAID: SubstanceIDs.sixApb,
                substanceBID: SubstanceIDs.ethanol,
                interactionType: .pharmacodynamic,
                riskLevel: .high,
                mechanism: "6-APB is a long-acting empathogen-entactogen. Alcohol may mask awareness of 6-APB's effects and increase dehydration and cardiac strain.",
                effects: [
                    "Increased dehydration",
                    "Cardiovascular strain",
                    "Impaired temperature regulation",
                    "Unpredictable behavior"
                ],
                warnings: [
                    "6-APB lasts 6-10 hours—alcohol effects compound over time.",
                    "Both cause dehydration and temperature dysregulation."
                ],
                recommendations: [
                    "Avoid alcohol with 6-APB or any empathogen."
                ],
                citations: [Citations.mdmaPharmacokinetics, Citations.alcoholPharmacokinetics]
            )
        ]
    }
}
