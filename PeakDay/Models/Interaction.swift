import Foundation

// MARK: - Interaction

struct Interaction: Identifiable, Codable, Hashable {
    let id: UUID
    let substanceAID: UUID
    let substanceBID: UUID
    let interactionType: InteractionType
    let riskLevel: InteractionRisk
    let mechanism: String
    let effects: [String]
    let warnings: [String]
    let recommendations: [String]
    let citations: [Citation]

    init(
        id: UUID = UUID(),
        substanceAID: UUID,
        substanceBID: UUID,
        interactionType: InteractionType,
        riskLevel: InteractionRisk,
        mechanism: String,
        effects: [String] = [],
        warnings: [String] = [],
        recommendations: [String] = [],
        citations: [Citation] = []
    ) {
        self.id = id
        self.substanceAID = substanceAID
        self.substanceBID = substanceBID
        self.interactionType = interactionType
        self.riskLevel = riskLevel
        self.mechanism = mechanism
        self.effects = effects
        self.warnings = warnings
        self.recommendations = recommendations
        self.citations = citations
    }

    func involves(substanceID: UUID) -> Bool {
        substanceAID == substanceID || substanceBID == substanceID
    }

    func otherSubstance(from substanceID: UUID) -> UUID? {
        if substanceAID == substanceID { return substanceBID }
        if substanceBID == substanceID { return substanceAID }
        return nil
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: Interaction, rhs: Interaction) -> Bool {
        lhs.id == rhs.id
    }
}

// MARK: - Interaction Result

struct InteractionCheckResult: Identifiable {
    let id = UUID()
    let substances: [Substance]
    let interactions: [InteractionWithSubstances]
    let overallRisk: InteractionRisk
    let summaryWarnings: [String]

    var hasLifeThreateningRisk: Bool {
        overallRisk == .lifeThreatening
    }

    var hasDangerousRisk: Bool {
        overallRisk >= .dangerous
    }

    var hasHighRisk: Bool {
        overallRisk >= .high
    }
}

struct InteractionWithSubstances: Identifiable {
    let id: UUID
    let interaction: Interaction
    let substanceA: Substance
    let substanceB: Substance

    init(interaction: Interaction, substanceA: Substance, substanceB: Substance) {
        self.id = interaction.id
        self.interaction = interaction
        self.substanceA = substanceA
        self.substanceB = substanceB
    }
}

// MARK: - Interaction Category Templates

enum InteractionCategory {
    case cnsDepression
    case respiratoryDepression
    case serotoninSyndrome
    case cardiovascular
    case hepatotoxicity
    case qtProlongation
    case hyperthermia
    case metabolicInterference

    var description: String {
        switch self {
        case .cnsDepression:
            return "Combined CNS depression can cause excessive sedation, loss of coordination, impaired breathing, loss of consciousness, and death."
        case .respiratoryDepression:
            return "Combined respiratory depression can cause dangerously slow breathing, hypoxia, and death. This is a leading cause of overdose fatalities."
        case .serotoninSyndrome:
            return "Serotonin syndrome occurs when serotonin levels become dangerously high, causing agitation, hyperthermia, rapid heart rate, muscle rigidity, and potentially death."
        case .cardiovascular:
            return "Combined cardiovascular stress can cause dangerous increases in heart rate and blood pressure, arrhythmias, and cardiac events."
        case .hepatotoxicity:
            return "Combined liver toxicity can cause acute liver damage or failure."
        case .qtProlongation:
            return "QT prolongation can lead to dangerous heart arrhythmias including torsades de pointes, which can be fatal."
        case .hyperthermia:
            return "Combined effects can cause dangerous elevation in body temperature, leading to organ damage and death."
        case .metabolicInterference:
            return "One substance interferes with the metabolism of another, potentially increasing toxicity or reducing effectiveness."
        }
    }

    var emergencySymptoms: [String] {
        switch self {
        case .cnsDepression:
            return ["Unresponsive to stimulation", "Very slow or no breathing", "Blue lips or fingernails", "Pinpoint pupils", "Unable to wake person"]
        case .respiratoryDepression:
            return ["Breathing less than 8 times per minute", "Gasping or gurgling sounds", "Blue or gray skin color", "Unresponsive"]
        case .serotoninSyndrome:
            return ["Extremely high fever", "Seizures", "Muscle rigidity", "Rapid heart rate", "Loss of consciousness"]
        case .cardiovascular:
            return ["Chest pain", "Irregular heartbeat", "Difficulty breathing", "Severe headache", "Numbness on one side"]
        case .hepatotoxicity:
            return ["Severe abdominal pain", "Yellow skin or eyes", "Dark urine", "Confusion"]
        case .qtProlongation:
            return ["Fainting", "Seizures", "Irregular heartbeat", "Chest pain"]
        case .hyperthermia:
            return ["Body temperature over 103°F/39.4°C", "Confusion", "Muscle cramping", "Seizures", "Loss of consciousness"]
        case .metabolicInterference:
            return ["Unexpected intensity of effects", "Prolonged duration", "New or unusual symptoms"]
        }
    }
}
