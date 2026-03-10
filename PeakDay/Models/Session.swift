import Foundation

// MARK: - Session Entry

struct SessionEntry: Identifiable, Codable {
    let id: UUID
    let substanceID: UUID
    let dose: Dose
    let consumedAt: Date
    let route: RouteOfAdministration

    init(
        id: UUID = UUID(),
        substanceID: UUID,
        dose: Dose,
        consumedAt: Date = Date(),
        route: RouteOfAdministration
    ) {
        self.id = id
        self.substanceID = substanceID
        self.dose = dose
        self.consumedAt = consumedAt
        self.route = route
    }
}

// MARK: - Dose

struct Dose: Codable, Hashable {
    let value: Double
    let unit: DoseUnit

    var displayString: String {
        if value == floor(value) {
            return "\(Int(value)) \(unit.abbreviation)"
        }
        return String(format: "%.1f %@", value, unit.abbreviation)
    }
}

enum DoseUnit: String, Codable, CaseIterable {
    case milligrams = "mg"
    case grams = "g"
    case micrograms = "μg"
    case milliliters = "mL"
    case units = "units"
    case drinks = "drinks"
    case puffs = "puffs"
    case hits = "hits"

    var abbreviation: String { rawValue }

    var fullName: String {
        switch self {
        case .milligrams: return "Milligrams"
        case .grams: return "Grams"
        case .micrograms: return "Micrograms"
        case .milliliters: return "Milliliters"
        case .units: return "Units"
        case .drinks: return "Standard Drinks"
        case .puffs: return "Puffs"
        case .hits: return "Hits"
        }
    }
}

// MARK: - Effect Phase

enum EffectPhase: String {
    case onset = "Onset"
    case comeUp = "Coming Up"
    case peak = "Peak"
    case plateau = "Plateau"
    case comeDown = "Coming Down"
    case afterEffects = "After Effects"
    case baseline = "Baseline"

    var description: String {
        switch self {
        case .onset: return "Effects beginning to manifest"
        case .comeUp: return "Effects intensifying"
        case .peak: return "Maximum effect intensity"
        case .plateau: return "Sustained effects"
        case .comeDown: return "Effects diminishing"
        case .afterEffects: return "Residual effects and recovery"
        case .baseline: return "Returned to baseline state"
        }
    }

    var icon: String {
        switch self {
        case .onset: return "arrow.up.right"
        case .comeUp: return "arrow.up"
        case .peak: return "arrow.up.circle.fill"
        case .plateau: return "equal"
        case .comeDown: return "arrow.down"
        case .afterEffects: return "arrow.down.right"
        case .baseline: return "checkmark.circle"
        }
    }
}

// MARK: - Sleep Impact

struct SleepImpact: Codable {
    let qualityReduction: PercentageRange      // How much sleep quality is reduced
    let remSuppression: PercentageRange        // REM sleep reduction
    let deepSleepImpact: PercentageRange       // Deep/slow-wave sleep change
    let onsetDelayMinutes: TimeRange           // How much longer to fall asleep
    let totalSleepReduction: TimeRange         // Hours of sleep lost
    let reboundEffects: [String]               // Effects on subsequent nights
    let recoveryNights: Int                    // Nights to return to normal
    let notes: String?

    init(
        qualityReduction: PercentageRange = PercentageRange(min: 0, max: 0),
        remSuppression: PercentageRange = PercentageRange(min: 0, max: 0),
        deepSleepImpact: PercentageRange = PercentageRange(min: 0, max: 0),
        onsetDelayMinutes: TimeRange = TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
        totalSleepReduction: TimeRange = TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
        reboundEffects: [String] = [],
        recoveryNights: Int = 1,
        notes: String? = nil
    ) {
        self.qualityReduction = qualityReduction
        self.remSuppression = remSuppression
        self.deepSleepImpact = deepSleepImpact
        self.onsetDelayMinutes = onsetDelayMinutes
        self.totalSleepReduction = totalSleepReduction
        self.reboundEffects = reboundEffects
        self.recoveryNights = recoveryNights
        self.notes = notes
    }
}

// MARK: - Cognitive Impact

struct CognitiveImpact: Codable {
    let acuteImpairmentHours: TimeRange        // Duration of cognitive impairment
    let affectedDomains: [CognitiveDomain]     // Which cognitive areas affected
    let crashOnset: TimeRange?                 // When rebound/crash starts
    let crashDuration: TimeRange?              // How long crash lasts
    let fogDuration: TimeRange?                // Duration of cognitive fog
    let notes: String?

    init(
        acuteImpairmentHours: TimeRange = TimeRange(minMinutes: 0, maxMinutes: 0, typicalMinutes: 0),
        affectedDomains: [CognitiveDomain] = [],
        crashOnset: TimeRange? = nil,
        crashDuration: TimeRange? = nil,
        fogDuration: TimeRange? = nil,
        notes: String? = nil
    ) {
        self.acuteImpairmentHours = acuteImpairmentHours
        self.affectedDomains = affectedDomains
        self.crashOnset = crashOnset
        self.crashDuration = crashDuration
        self.fogDuration = fogDuration
        self.notes = notes
    }
}

struct CognitiveDomain: Codable, Identifiable, Hashable {
    let id: UUID
    let name: String
    let impairmentLevel: ImpairmentLevel
    let description: String

    init(id: UUID = UUID(), name: String, impairmentLevel: ImpairmentLevel, description: String = "") {
        self.id = id
        self.name = name
        self.impairmentLevel = impairmentLevel
        self.description = description
    }

    static let workingMemory = CognitiveDomain(name: "Working Memory", impairmentLevel: .moderate, description: "Ability to hold and manipulate information")
    static let reactionTime = CognitiveDomain(name: "Reaction Time", impairmentLevel: .significant, description: "Speed of response to stimuli")
    static let executiveFunction = CognitiveDomain(name: "Executive Function", impairmentLevel: .moderate, description: "Planning, decision-making, impulse control")
    static let attention = CognitiveDomain(name: "Attention", impairmentLevel: .significant, description: "Ability to focus and concentrate")
    static let motorCoordination = CognitiveDomain(name: "Motor Coordination", impairmentLevel: .significant, description: "Physical coordination and balance")
    static let emotionalRegulation = CognitiveDomain(name: "Emotional Regulation", impairmentLevel: .moderate, description: "Ability to manage emotional responses")
    static let judgment = CognitiveDomain(name: "Judgment", impairmentLevel: .significant, description: "Decision-making and risk assessment")
    static let verbalFluency = CognitiveDomain(name: "Verbal Fluency", impairmentLevel: .mild, description: "Speech production and word finding")
}

enum ImpairmentLevel: String, Codable {
    case none = "None"
    case mild = "Mild"
    case moderate = "Moderate"
    case significant = "Significant"
    case severe = "Severe"

    var colorName: String {
        switch self {
        case .none: return "green"
        case .mild: return "yellow"
        case .moderate: return "orange"
        case .significant: return "red"
        case .severe: return "darkRed"
        }
    }
}

// MARK: - Long-Term Effects

struct LongTermEffects: Codable {
    let toleranceBuildup: ToleranceProfile
    let dependenceRisk: DependenceRisk
    let neurologicalImpact: [String]
    let recoveryTimeline: RecoveryTimeline
    let chronicUseWarnings: [String]

    init(
        toleranceBuildup: ToleranceProfile = ToleranceProfile(),
        dependenceRisk: DependenceRisk = DependenceRisk(),
        neurologicalImpact: [String] = [],
        recoveryTimeline: RecoveryTimeline = RecoveryTimeline(),
        chronicUseWarnings: [String] = []
    ) {
        self.toleranceBuildup = toleranceBuildup
        self.dependenceRisk = dependenceRisk
        self.neurologicalImpact = neurologicalImpact
        self.recoveryTimeline = recoveryTimeline
        self.chronicUseWarnings = chronicUseWarnings
    }
}

struct ToleranceProfile: Codable {
    let developmentRate: ToleranceRate
    let acuteTolerancePossible: Bool           // Can you develop tolerance in single session?
    let crossToleranceSubstances: [String]     // Other substances with cross-tolerance
    let notes: String?

    init(
        developmentRate: ToleranceRate = .slow,
        acuteTolerancePossible: Bool = false,
        crossToleranceSubstances: [String] = [],
        notes: String? = nil
    ) {
        self.developmentRate = developmentRate
        self.acuteTolerancePossible = acuteTolerancePossible
        self.crossToleranceSubstances = crossToleranceSubstances
        self.notes = notes
    }
}

enum ToleranceRate: String, Codable {
    case none = "None"
    case slow = "Slow"
    case moderate = "Moderate"
    case rapid = "Rapid"
    case veryRapid = "Very Rapid"

    var description: String {
        switch self {
        case .none: return "Tolerance does not typically develop"
        case .slow: return "Tolerance develops slowly over weeks to months"
        case .moderate: return "Tolerance develops with regular use over days to weeks"
        case .rapid: return "Tolerance develops quickly, often within days"
        case .veryRapid: return "Acute tolerance can develop within a single session"
        }
    }
}

struct DependenceRisk: Codable {
    let physicalDependence: RiskLevel
    let psychologicalDependence: RiskLevel
    let withdrawalSeverity: WithdrawalSeverity
    let withdrawalSymptoms: [String]
    let withdrawalOnset: TimeRange?
    let withdrawalDuration: TimeRange?
    let medicalDetoxRecommended: Bool

    init(
        physicalDependence: RiskLevel = .low,
        psychologicalDependence: RiskLevel = .low,
        withdrawalSeverity: WithdrawalSeverity = .mild,
        withdrawalSymptoms: [String] = [],
        withdrawalOnset: TimeRange? = nil,
        withdrawalDuration: TimeRange? = nil,
        medicalDetoxRecommended: Bool = false
    ) {
        self.physicalDependence = physicalDependence
        self.psychologicalDependence = psychologicalDependence
        self.withdrawalSeverity = withdrawalSeverity
        self.withdrawalSymptoms = withdrawalSymptoms
        self.withdrawalOnset = withdrawalOnset
        self.withdrawalDuration = withdrawalDuration
        self.medicalDetoxRecommended = medicalDetoxRecommended
    }
}

enum WithdrawalSeverity: String, Codable {
    case none = "None"
    case mild = "Mild"
    case moderate = "Moderate"
    case severe = "Severe"
    case lifeThreatening = "Potentially Life-Threatening"

    var requiresMedicalSupervision: Bool {
        self == .severe || self == .lifeThreatening
    }
}

struct RecoveryTimeline: Codable {
    let acuteRecoveryDays: Int                 // Days for acute effects to resolve
    let neurochemicalRecoveryWeeks: Int        // Weeks for neurotransmitter normalization
    let fullRecoveryMonths: Int?               // Months for complete recovery (if applicable)
    let notes: String?

    init(
        acuteRecoveryDays: Int = 1,
        neurochemicalRecoveryWeeks: Int = 1,
        fullRecoveryMonths: Int? = nil,
        notes: String? = nil
    ) {
        self.acuteRecoveryDays = acuteRecoveryDays
        self.neurochemicalRecoveryWeeks = neurochemicalRecoveryWeeks
        self.fullRecoveryMonths = fullRecoveryMonths
        self.notes = notes
    }
}

// MARK: - Body Timeline

struct BodyTimeline: Codable {
    let peakPhysicalEffects: TimeRange
    let cardiovascularStressPeak: TimeRange?
    let temperatureRisks: [String]
    let hydrationConcerns: [String]
    let comedownSymptoms: [String]
    let comedownOnset: TimeRange?
    let comedownDuration: TimeRange?

    init(
        peakPhysicalEffects: TimeRange = TimeRange(minMinutes: 60, maxMinutes: 120, typicalMinutes: 90),
        cardiovascularStressPeak: TimeRange? = nil,
        temperatureRisks: [String] = [],
        hydrationConcerns: [String] = [],
        comedownSymptoms: [String] = [],
        comedownOnset: TimeRange? = nil,
        comedownDuration: TimeRange? = nil
    ) {
        self.peakPhysicalEffects = peakPhysicalEffects
        self.cardiovascularStressPeak = cardiovascularStressPeak
        self.temperatureRisks = temperatureRisks
        self.hydrationConcerns = hydrationConcerns
        self.comedownSymptoms = comedownSymptoms
        self.comedownOnset = comedownOnset
        self.comedownDuration = comedownDuration
    }
}

// MARK: - Calculated Effects Result

struct CalculatedEffects: Identifiable {
    let id = UUID()
    let entries: [SessionEntry]
    let substances: [Substance]
    let currentPhase: EffectPhase
    let phaseEndTime: Date?

    // Timeline
    let peakWindow: DateInterval?
    let comedownWindow: DateInterval?
    let afterEffectsEnd: Date?

    // Multi-substance session timeline (for visual display)
    var sessionTimeline: SessionTimeline?

    // Categories
    let sleepImpact: AggregateSleepImpact
    let neurochemistry: NeurochemistryProfile
    let cognitiveImpact: AggregateCognitiveImpact
    let longTermRisks: AggregateLongTermRisks
    let bodyTimeline: AggregateBodyTimeline
    let interactions: [InteractionWithSubstances]

    // Warnings
    let criticalWarnings: [String]
    let combinationRisk: InteractionRisk?

    // Profile-based personalization (legacy)
    var profileWarnings: [String] = []
    var profileModifiers: ProfileModifiers?

    // Comprehensive profile modifiers (new)
    var comprehensiveModifiers: ComprehensiveProfileModifiers?

    // Computed properties for profile-based adjustments
    var adjustedPeakWindow: DateInterval? {
        guard let peak = peakWindow,
              let mods = comprehensiveModifiers else { return peakWindow }

        let durationMultiplier = mods.durationMultiplier
        let adjustedDuration = peak.duration * durationMultiplier
        return DateInterval(start: peak.start, duration: adjustedDuration)
    }

    var adjustedComedownWindow: DateInterval? {
        guard let comedown = comedownWindow,
              let mods = comprehensiveModifiers else { return comedownWindow }

        let durationMultiplier = mods.durationMultiplier
        let adjustedDuration = comedown.duration * durationMultiplier
        let adjustedStart = comedown.start.addingTimeInterval((durationMultiplier - 1) * (peakWindow?.duration ?? 0))
        return DateInterval(start: adjustedStart, duration: adjustedDuration)
    }

    var adjustedAfterEffectsEnd: Date? {
        guard let end = afterEffectsEnd,
              let firstEntry = entries.first,
              let mods = comprehensiveModifiers else { return afterEffectsEnd }

        let totalDuration = end.timeIntervalSince(firstEntry.consumedAt)
        let adjustedDuration = totalDuration * mods.durationMultiplier
        return firstEntry.consumedAt.addingTimeInterval(adjustedDuration)
    }

    // All warnings combined and sorted by severity
    var allProfileWarnings: [ProfileWarningItem] {
        comprehensiveModifiers?.sortedWarnings ?? []
    }

    var hasCriticalProfileWarnings: Bool {
        !(comprehensiveModifiers?.criticalWarnings.isEmpty ?? true)
    }

    var hasLethalWarnings: Bool {
        comprehensiveModifiers?.warnings.contains(where: { $0.severity == .lethal }) ?? false
    }
}

// MARK: - Profile Modifiers

struct ProfileModifiers {
    let durationMultiplier: Double
    let toleranceNote: String?
    let recoveryMultiplier: Double

    var hasDurationModification: Bool {
        durationMultiplier != 1.0
    }

    var hasRecoveryModification: Bool {
        recoveryMultiplier != 1.0
    }

    var durationModificationDescription: String? {
        guard hasDurationModification else { return nil }
        let percentage = Int((durationMultiplier - 1) * 100)
        if percentage > 0 {
            return "Duration may be \(percentage)% longer based on your profile"
        } else {
            return "Duration may be \(abs(percentage))% shorter based on your profile"
        }
    }

    var recoveryModificationDescription: String? {
        guard hasRecoveryModification else { return nil }
        let percentage = Int((recoveryMultiplier - 1) * 100)
        if percentage > 0 {
            return "Recovery may be \(percentage)% longer based on your profile"
        }
        return nil
    }
}

struct AggregateSleepImpact {
    let qualityReductionPercent: ClosedRange<Int>
    let remSuppressionPercent: ClosedRange<Int>
    let onsetDelayDescription: String
    let affectedHours: ClosedRange<Int>
    let reboundEffects: [String]
    let recoveryNights: Int
    let summary: String
}

struct NeurochemistryProfile {
    let affectedSystems: [(system: NeurotransmitterSystem, action: String, description: String)]
    let reboundExpected: Bool
    let reboundOnset: String?
    let reboundDuration: String?
    let depletionRisk: [String]
}

struct AggregateCognitiveImpact {
    let impairmentDuration: String
    let affectedDomains: [CognitiveDomain]
    let crashExpected: Bool
    let crashWindow: String?
    let fogDuration: String?
}

struct AggregateLongTermRisks {
    let toleranceRate: ToleranceRate
    let dependenceRisk: RiskLevel
    let withdrawalSeverity: WithdrawalSeverity
    let neurologicalConcerns: [String]
    let recoveryTimeline: String
}

struct AggregateBodyTimeline {
    let currentPhase: String
    let peakWindow: String
    let cardiovascularPeak: String?
    let temperatureRisks: [String]
    let hydrationNotes: [String]
    let comedownExpected: String?
    let comedownSymptoms: [String]
}
