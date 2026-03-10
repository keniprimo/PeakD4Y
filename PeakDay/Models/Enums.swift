import Foundation

// MARK: - Substance Categories

enum SubstanceCategory: String, Codable, CaseIterable, Identifiable {
    case alcohol = "Alcohol"
    case cannabinoid = "Cannabinoid"
    case stimulant = "Stimulant"
    case depressant = "Depressant"
    case opioid = "Opioid"
    case benzodiazepine = "Benzodiazepine"
    case psychedelic = "Psychedelic"
    case dissociative = "Dissociative"
    case inhalant = "Inhalant"
    case empathogen = "Empathogen"
    case researchChemical = "Research Chemical"
    case anabolic = "Anabolic/Performance"
    case peptide = "Peptide"
    case nootropic = "Nootropic"
    case prescription = "Prescription"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .alcohol: return "drop.fill"
        case .cannabinoid: return "leaf.fill"
        case .stimulant: return "bolt.fill"
        case .depressant: return "moon.fill"
        case .opioid: return "pills.fill"
        case .benzodiazepine: return "pill.fill"
        case .psychedelic: return "sparkles"
        case .dissociative: return "waveform"
        case .inhalant: return "wind"
        case .empathogen: return "heart.fill"
        case .researchChemical: return "flask.fill"
        case .anabolic: return "figure.strengthtraining.traditional"
        case .peptide: return "atom"
        case .nootropic: return "brain.head.profile"
        case .prescription: return "cross.case.fill"
        }
    }

    var color: String {
        switch self {
        case .alcohol: return "amber"
        case .cannabinoid: return "green"
        case .stimulant: return "orange"
        case .depressant: return "purple"
        case .opioid: return "red"
        case .benzodiazepine: return "indigo"
        case .psychedelic: return "pink"
        case .dissociative: return "cyan"
        case .inhalant: return "gray"
        case .empathogen: return "magenta"
        case .researchChemical: return "yellow"
        case .anabolic: return "blue"
        case .peptide: return "teal"
        case .nootropic: return "mint"
        case .prescription: return "white"
        }
    }
}

// MARK: - Routes of Administration

enum RouteOfAdministration: String, Codable, CaseIterable, Identifiable {
    case oral = "Oral"
    case sublingual = "Sublingual"
    case insufflated = "Insufflated (Snorted)"
    case smoked = "Smoked"
    case vaporized = "Vaporized"
    case intravenous = "Intravenous (IV)"
    case intramuscular = "Intramuscular (IM)"
    case subcutaneous = "Subcutaneous"
    case transdermal = "Transdermal (Patch)"
    case rectal = "Rectal"
    case buccal = "Buccal"
    case inhaled = "Inhaled"

    var id: String { rawValue }

    var abbreviation: String {
        switch self {
        case .oral: return "PO"
        case .sublingual: return "SL"
        case .insufflated: return "IN"
        case .smoked: return "SM"
        case .vaporized: return "VAP"
        case .intravenous: return "IV"
        case .intramuscular: return "IM"
        case .subcutaneous: return "SC"
        case .transdermal: return "TD"
        case .rectal: return "PR"
        case .buccal: return "BUC"
        case .inhaled: return "INH"
        }
    }
}

// MARK: - Risk Levels

enum RiskLevel: String, Codable, CaseIterable, Comparable {
    case low = "Low"
    case moderate = "Moderate"
    case high = "High"
    case veryHigh = "Very High"
    case extreme = "Extreme"

    var sortOrder: Int {
        switch self {
        case .low: return 0
        case .moderate: return 1
        case .high: return 2
        case .veryHigh: return 3
        case .extreme: return 4
        }
    }

    static func < (lhs: RiskLevel, rhs: RiskLevel) -> Bool {
        lhs.sortOrder < rhs.sortOrder
    }

    var colorName: String {
        switch self {
        case .low: return "green"
        case .moderate: return "yellow"
        case .high: return "orange"
        case .veryHigh: return "red"
        case .extreme: return "darkRed"
        }
    }

    var requiresWarningBanner: Bool {
        self == .veryHigh || self == .extreme
    }
}

// MARK: - Interaction Risk

enum InteractionRisk: String, Codable, CaseIterable, Comparable {
    case synergistic = "Synergistic"
    case low = "Low Risk"
    case moderate = "Moderate Risk"
    case high = "High Risk"
    case dangerous = "Dangerous"
    case lifeThreatening = "Life-Threatening"

    var sortOrder: Int {
        switch self {
        case .synergistic: return 0
        case .low: return 1
        case .moderate: return 2
        case .high: return 3
        case .dangerous: return 4
        case .lifeThreatening: return 5
        }
    }

    static func < (lhs: InteractionRisk, rhs: InteractionRisk) -> Bool {
        lhs.sortOrder < rhs.sortOrder
    }

    var colorName: String {
        switch self {
        case .synergistic: return "blue"
        case .low: return "green"
        case .moderate: return "yellow"
        case .high: return "orange"
        case .dangerous: return "red"
        case .lifeThreatening: return "darkRed"
        }
    }

    var description: String {
        switch self {
        case .synergistic:
            return "These substances may have synergistic effects. Exercise caution."
        case .low:
            return "Low risk of negative interaction. Standard precautions apply."
        case .moderate:
            return "Moderate interaction risk. Effects may be altered or intensified."
        case .high:
            return "High risk of significant negative interaction. Avoid combining."
        case .dangerous:
            return "Dangerous combination. Serious adverse effects likely."
        case .lifeThreatening:
            return "LIFE-THREATENING COMBINATION. This can be fatal."
        }
    }
}

// MARK: - Interaction Type

enum InteractionType: String, Codable {
    case pharmacokinetic = "Pharmacokinetic"
    case pharmacodynamic = "Pharmacodynamic"
    case both = "Both"

    var description: String {
        switch self {
        case .pharmacokinetic:
            return "Affects how the body processes the substances (absorption, metabolism, elimination)"
        case .pharmacodynamic:
            return "Affects how the substances act on the body (receptor interactions, effects)"
        case .both:
            return "Affects both processing and action of the substances"
        }
    }
}

// MARK: - Data Quality

enum DataQuality: String, Codable, CaseIterable {
    case robust = "Robust"
    case moderate = "Moderate"
    case limited = "Limited"
    case veryLimited = "Very Limited"

    var description: String {
        switch self {
        case .robust:
            return "Extensive peer-reviewed research available"
        case .moderate:
            return "Adequate research with some gaps"
        case .limited:
            return "Limited human studies available"
        case .veryLimited:
            return "Minimal human data — primarily animal studies or case reports"
        }
    }

    var warningText: String? {
        switch self {
        case .robust, .moderate:
            return nil
        case .limited:
            return "Limited research data available. Exercise additional caution."
        case .veryLimited:
            return "VERY LIMITED DATA: Pharmacokinetic parameters are estimates based on limited studies. Exercise extreme caution."
        }
    }
}

// MARK: - Legal Status

enum LegalStatus: String, Codable {
    case legal = "Legal"
    case prescriptionOnly = "Prescription Only"
    case controlledScheduleI = "Schedule I (US)"
    case controlledScheduleII = "Schedule II (US)"
    case controlledScheduleIII = "Schedule III (US)"
    case controlledScheduleIV = "Schedule IV (US)"
    case controlledScheduleV = "Schedule V (US)"
    case unscheduled = "Unscheduled"
    case variesByJurisdiction = "Varies by Jurisdiction"
    case illegal = "Illegal"
    case grayArea = "Legal Gray Area"

    var isControlled: Bool {
        switch self {
        case .controlledScheduleI, .controlledScheduleII, .controlledScheduleIII,
             .controlledScheduleIV, .controlledScheduleV, .illegal:
            return true
        default:
            return false
        }
    }
}

// MARK: - Neurotransmitter Systems

enum NeurotransmitterSystem: String, Codable, CaseIterable, Identifiable {
    case dopamine = "Dopamine"
    case serotonin = "Serotonin"
    case norepinephrine = "Norepinephrine"
    case gaba = "GABA"
    case glutamate = "Glutamate"
    case acetylcholine = "Acetylcholine"
    case endocannabinoid = "Endocannabinoid"
    case opioidSystem = "Opioid System"
    case histamine = "Histamine"
    case adenosine = "Adenosine"
    case sigma = "Sigma Receptors"
    case adrenergic = "Adrenergic"
    case opioid = "Opioid"
    case other = "Other"

    var id: String { rawValue }

    var description: String {
        switch self {
        case .dopamine:
            return "Involved in reward, motivation, pleasure, and motor control"
        case .serotonin:
            return "Regulates mood, appetite, sleep, and cognition"
        case .norepinephrine:
            return "Controls alertness, arousal, and stress response"
        case .gaba:
            return "Primary inhibitory neurotransmitter; reduces neural excitability"
        case .glutamate:
            return "Primary excitatory neurotransmitter; involved in learning and memory"
        case .acetylcholine:
            return "Involved in muscle control, attention, and memory"
        case .endocannabinoid:
            return "Regulates mood, pain, appetite, and immune function"
        case .opioidSystem:
            return "Modulates pain perception, reward, and respiratory function"
        case .histamine:
            return "Involved in wakefulness, appetite, and immune response"
        case .adenosine:
            return "Promotes sleep and suppresses arousal"
        case .sigma:
            return "Modulates glutamate, involved in psychosis and neuroprotection"
        case .adrenergic:
            return "Controls cardiovascular function and stress response"
        case .opioid:
            return "Modulates pain perception and reward"
        case .other:
            return "Other receptor systems"
        }
    }
}

// MARK: - CYP450 Enzymes

enum CYP450Enzyme: String, Codable, CaseIterable, Identifiable {
    case cyp1a2 = "CYP1A2"
    case cyp2a6 = "CYP2A6"
    case cyp2b6 = "CYP2B6"
    case cyp2c9 = "CYP2C9"
    case cyp2c19 = "CYP2C19"
    case cyp2d6 = "CYP2D6"
    case cyp2e1 = "CYP2E1"
    case cyp3a4 = "CYP3A4"

    var id: String { rawValue }

    var description: String {
        switch self {
        case .cyp1a2:
            return "Metabolizes caffeine, theophylline, some antidepressants"
        case .cyp2a6:
            return "Metabolizes nicotine, cotinine, some nitrosamines"
        case .cyp2b6:
            return "Metabolizes ketamine, methadone, bupropion"
        case .cyp2c9:
            return "Metabolizes THC, NSAIDs, some anticoagulants"
        case .cyp2c19:
            return "Metabolizes benzodiazepines, some antidepressants"
        case .cyp2d6:
            return "Metabolizes codeine, tramadol, MDMA, amphetamines"
        case .cyp2e1:
            return "Metabolizes ethanol, acetaminophen"
        case .cyp3a4:
            return "Major enzyme; metabolizes ~50% of all drugs"
        }
    }

    var geneticVariants: String {
        switch self {
        case .cyp2d6:
            return "Significant population variation: poor metabolizers (5-10% Caucasians), ultrarapid metabolizers (1-2%)"
        case .cyp2c19:
            return "Poor metabolizers more common in Asian populations (15-20%)"
        case .cyp2a6:
            return "Slow metabolizers smoke fewer cigarettes; variation common in Asian populations"
        default:
            return "Some genetic variation exists"
        }
    }
}
