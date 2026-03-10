import Foundation

// MARK: - Substance

struct Substance: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let commonNames: [String]
    let streetNames: [String]
    let category: SubstanceCategory
    let subcategory: String?
    let description: String
    let routes: [RouteOfAdministration]
    let pharmacokinetics: Pharmacokinetics
    let mechanisms: [MechanismOfAction]
    let neurotransmitters: [NeurotransmitterSystem]
    let riskLevel: RiskLevel
    let legalStatus: LegalStatus
    let dataQuality: DataQuality
    let warnings: [String]
    let effects: SubstanceEffects
    let citations: [Citation]

    init(
        id: UUID = UUID(),
        name: String,
        commonNames: [String] = [],
        streetNames: [String] = [],
        category: SubstanceCategory,
        subcategory: String? = nil,
        description: String,
        routes: [RouteOfAdministration],
        pharmacokinetics: Pharmacokinetics,
        mechanisms: [MechanismOfAction] = [],
        neurotransmitters: [NeurotransmitterSystem] = [],
        riskLevel: RiskLevel,
        legalStatus: LegalStatus,
        dataQuality: DataQuality = .robust,
        warnings: [String] = [],
        effects: SubstanceEffects = SubstanceEffects(),
        citations: [Citation] = []
    ) {
        self.id = id
        self.name = name
        self.commonNames = commonNames
        self.streetNames = streetNames
        self.category = category
        self.subcategory = subcategory
        self.description = description
        self.routes = routes
        self.pharmacokinetics = pharmacokinetics
        self.mechanisms = mechanisms
        self.neurotransmitters = neurotransmitters
        self.riskLevel = riskLevel
        self.legalStatus = legalStatus
        self.dataQuality = dataQuality
        self.warnings = warnings
        self.effects = effects
        self.citations = citations
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: Substance, rhs: Substance) -> Bool {
        lhs.id == rhs.id
    }

    var allNames: [String] {
        [name] + commonNames + streetNames
    }

    var hasLimitedData: Bool {
        dataQuality == .limited || dataQuality == .veryLimited
    }
}

// MARK: - Pharmacokinetics

struct Pharmacokinetics: Codable, Hashable {
    let bioavailabilityByRoute: [RouteOfAdministration: BioavailabilityRange]
    let onsetByRoute: [RouteOfAdministration: TimeRange]
    let peakByRoute: [RouteOfAdministration: TimeRange]
    let durationByRoute: [RouteOfAdministration: TimeRange]
    let halfLife: HalfLifeData
    let metabolismPathway: [CYP450Enzyme]
    let activeMetabolites: [String]
    let proteinBinding: PercentageRange?
    let volumeOfDistribution: VolumeRange?
    let eliminationRoute: EliminationRoute
    let lipophilicity: Lipophilicity?

    init(
        bioavailabilityByRoute: [RouteOfAdministration: BioavailabilityRange] = [:],
        onsetByRoute: [RouteOfAdministration: TimeRange] = [:],
        peakByRoute: [RouteOfAdministration: TimeRange] = [:],
        durationByRoute: [RouteOfAdministration: TimeRange] = [:],
        halfLife: HalfLifeData,
        metabolismPathway: [CYP450Enzyme] = [],
        activeMetabolites: [String] = [],
        proteinBinding: PercentageRange? = nil,
        volumeOfDistribution: VolumeRange? = nil,
        eliminationRoute: EliminationRoute = .hepatic,
        lipophilicity: Lipophilicity? = nil
    ) {
        self.bioavailabilityByRoute = bioavailabilityByRoute
        self.onsetByRoute = onsetByRoute
        self.peakByRoute = peakByRoute
        self.durationByRoute = durationByRoute
        self.halfLife = halfLife
        self.metabolismPathway = metabolismPathway
        self.activeMetabolites = activeMetabolites
        self.proteinBinding = proteinBinding
        self.volumeOfDistribution = volumeOfDistribution
        self.eliminationRoute = eliminationRoute
        self.lipophilicity = lipophilicity
    }
}

// MARK: - Supporting Types

struct BioavailabilityRange: Codable, Hashable {
    let min: Double // Percentage 0-100
    let max: Double
    let typical: Double?

    var displayString: String {
        if let typical = typical {
            return "\(Int(typical))% (range: \(Int(min))-\(Int(max))%)"
        }
        return "\(Int(min))-\(Int(max))%"
    }
}

struct TimeRange: Codable, Hashable {
    let minMinutes: Double
    let maxMinutes: Double
    let typicalMinutes: Double?

    var displayString: String {
        let formatter = { (minutes: Double) -> String in
            if minutes < 60 {
                return "\(Int(minutes)) min"
            } else if minutes < 1440 {
                let hours = minutes / 60
                if hours == Double(Int(hours)) {
                    return "\(Int(hours)) hr"
                }
                return String(format: "%.1f hr", hours)
            } else {
                let days = minutes / 1440
                return String(format: "%.1f days", days)
            }
        }

        if minMinutes == maxMinutes {
            return formatter(minMinutes)
        }

        return "\(formatter(minMinutes)) - \(formatter(maxMinutes))"
    }
}

struct HalfLifeData: Codable, Hashable {
    let parentCompound: TimeRange
    let activeMetabolites: [String: TimeRange]?
    let notes: String?

    init(
        parentCompound: TimeRange,
        activeMetabolites: [String: TimeRange]? = nil,
        notes: String? = nil
    ) {
        self.parentCompound = parentCompound
        self.activeMetabolites = activeMetabolites
        self.notes = notes
    }

    init(minHours: Double, maxHours: Double, notes: String? = nil) {
        self.parentCompound = TimeRange(minMinutes: minHours * 60, maxMinutes: maxHours * 60, typicalMinutes: nil)
        self.activeMetabolites = nil
        self.notes = notes
    }
}

struct PercentageRange: Codable, Hashable {
    let min: Double
    let max: Double

    var displayString: String {
        if min == max {
            return "\(Int(min))%"
        }
        return "\(Int(min))-\(Int(max))%"
    }
}

struct VolumeRange: Codable, Hashable {
    let minLPerKg: Double
    let maxLPerKg: Double

    var displayString: String {
        if minLPerKg == maxLPerKg {
            return String(format: "%.1f L/kg", minLPerKg)
        }
        return String(format: "%.1f-%.1f L/kg", minLPerKg, maxLPerKg)
    }
}

enum EliminationRoute: String, Codable {
    case hepatic = "Hepatic (Liver)"
    case renal = "Renal (Kidney)"
    case both = "Hepatic & Renal"
    case pulmonary = "Pulmonary (Lungs)"
    case mixed = "Mixed"
}

enum Lipophilicity: String, Codable {
    case low = "Low"
    case moderate = "Moderate"
    case high = "High"

    var description: String {
        switch self {
        case .low: return "Water-soluble; does not accumulate in fat tissue"
        case .moderate: return "Moderate fat solubility"
        case .high: return "Fat-soluble; accumulates in adipose tissue, prolonging detection and effects"
        }
    }
}

// MARK: - Mechanism of Action

struct MechanismOfAction: Codable, Hashable {
    let system: NeurotransmitterSystem
    let action: NeurotransmitterAction
    let description: String

    init(system: NeurotransmitterSystem, action: NeurotransmitterAction, description: String = "") {
        self.system = system
        self.action = action
        self.description = description
    }
}

enum NeurotransmitterAction: String, Codable {
    case agonist = "Agonist"
    case antagonist = "Antagonist"
    case partialAgonist = "Partial Agonist"
    case reuptakeInhibitor = "Reuptake Inhibitor"
    case releaser = "Releaser"
    case allostericModulator = "Allosteric Modulator"
    case enzymeInhibitor = "Enzyme Inhibitor"
    case receptorModulator = "Receptor Modulator"
    case other = "Other"
}

// MARK: - Substance Effects

struct SubstanceEffects: Codable, Hashable {
    let desiredEffects: [String]
    let sideEffects: [String]
    let comedownEffects: [String]
    let overdoseSymptoms: [String]

    init(
        desiredEffects: [String] = [],
        sideEffects: [String] = [],
        comedownEffects: [String] = [],
        overdoseSymptoms: [String] = []
    ) {
        self.desiredEffects = desiredEffects
        self.sideEffects = sideEffects
        self.comedownEffects = comedownEffects
        self.overdoseSymptoms = overdoseSymptoms
    }
}
