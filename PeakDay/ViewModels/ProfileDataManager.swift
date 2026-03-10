import Foundation
import SwiftData
import SwiftUI

// MARK: - Profile Data Manager

@Observable
final class ProfileDataManager {
    private var modelContext: ModelContext?
    private(set) var profile: UserProfile?

    init() {}

    func configure(with modelContext: ModelContext) {
        self.modelContext = modelContext
        loadOrCreateProfile()
    }

    // MARK: - Profile Loading

    private func loadOrCreateProfile() {
        guard let modelContext = modelContext else { return }

        let descriptor = FetchDescriptor<UserProfile>()
        do {
            let profiles = try modelContext.fetch(descriptor)
            if let existingProfile = profiles.first {
                profile = existingProfile
            } else {
                let newProfile = UserProfile()
                modelContext.insert(newProfile)
                try modelContext.save()
                profile = newProfile
            }
        } catch {
            print("Error loading profile: \(error)")
            let newProfile = UserProfile()
            modelContext.insert(newProfile)
            profile = newProfile
        }
    }

    // MARK: - Save

    func save() {
        guard let modelContext = modelContext else { return }
        profile?.updatedAt = Date()
        do {
            try modelContext.save()
        } catch {
            print("Error saving profile: \(error)")
        }
    }

    // MARK: - Reset All Data

    func resetAllData() {
        profile?.resetAllData()
        save()
    }

    // MARK: - Profile Warnings

    func getMedicationWarnings(for substanceCategory: SubstanceCategory) -> [ProfileWarning] {
        guard let profile = profile else { return [] }
        var warnings: [ProfileWarning] = []

        // SSRI warnings
        if profile.hasSSRI {
            if substanceCategory == .empathogen || substanceCategory == .psychedelic {
                warnings.append(ProfileWarning(
                    severity: .critical,
                    title: "SSRI + \(substanceCategory.rawValue)",
                    message: "SSRIs can cause serotonin syndrome when combined with MDMA or psychedelics. This is a medical emergency.",
                    recommendation: "Do not combine. If already combined, seek medical attention for any symptoms."
                ))
            }
        }

        // MAOI warnings
        if profile.hasMAOI {
            if substanceCategory == .stimulant || substanceCategory == .empathogen {
                warnings.append(ProfileWarning(
                    severity: .lethal,
                    title: "MAOI + \(substanceCategory.rawValue)",
                    message: "MAOIs have potentially LETHAL interactions with stimulants and empathogens.",
                    recommendation: "Do not combine under any circumstances."
                ))
            }
        }

        // SNRI warnings
        if profile.hasSNRI {
            if substanceCategory == .empathogen || substanceCategory == .psychedelic {
                warnings.append(ProfileWarning(
                    severity: .critical,
                    title: "SNRI + \(substanceCategory.rawValue)",
                    message: "SNRIs increase serotonin syndrome risk with MDMA and psychedelics.",
                    recommendation: "Do not combine."
                ))
            }
        }

        // Opioid warnings
        if profile.hasOpioid {
            if substanceCategory == .opioid || substanceCategory == .depressant || substanceCategory == .benzodiazepine {
                warnings.append(ProfileWarning(
                    severity: .critical,
                    title: "Opioid Medication + \(substanceCategory.rawValue)",
                    message: "Combining opioids with other depressants causes respiratory depression.",
                    recommendation: "Do not combine. Risk of overdose death."
                ))
            }
        }

        // Benzodiazepine warnings
        if profile.hasBenzodiazepine {
            if substanceCategory == .opioid || substanceCategory == .depressant {
                warnings.append(ProfileWarning(
                    severity: .critical,
                    title: "Benzodiazepine + \(substanceCategory.rawValue)",
                    message: "Benzodiazepines combined with opioids or depressants cause respiratory depression.",
                    recommendation: "Do not combine. High risk of overdose."
                ))
            }
        }

        // Heart medication warnings
        if profile.hasHeartMedication {
            if substanceCategory == .stimulant {
                warnings.append(ProfileWarning(
                    severity: .high,
                    title: "Heart Medication + Stimulants",
                    message: "Stimulants increase cardiac strain and may interfere with heart medications.",
                    recommendation: "Consult healthcare provider. High cardiovascular risk."
                ))
            }
        }

        // Blood pressure medication warnings
        if profile.hasBloodPressureMedication {
            if substanceCategory == .stimulant {
                warnings.append(ProfileWarning(
                    severity: .high,
                    title: "Blood Pressure Medication + Stimulants",
                    message: "Stimulants can dangerously increase blood pressure despite medication.",
                    recommendation: "Avoid stimulants or consult healthcare provider."
                ))
            }
        }

        // Lithium warnings
        if profile.hasLithium {
            if substanceCategory == .stimulant || substanceCategory == .empathogen {
                warnings.append(ProfileWarning(
                    severity: .high,
                    title: "Lithium + \(substanceCategory.rawValue)",
                    message: "Stimulants and MDMA can increase lithium toxicity risk.",
                    recommendation: "Monitor hydration carefully. Consider avoiding combination."
                ))
            }
        }

        return warnings
    }

    func getMentalHealthWarnings(for substanceCategory: SubstanceCategory) -> [ProfileWarning] {
        guard let profile = profile,
              let conditions = profile.mentalHealthConditions else { return [] }
        var warnings: [ProfileWarning] = []

        for condition in conditions {
            switch condition {
            case .schizophrenia:
                if substanceCategory == .psychedelic || substanceCategory == .cannabinoid || substanceCategory == .stimulant {
                    warnings.append(ProfileWarning(
                        severity: .high,
                        title: "Psychotic Disorder + \(substanceCategory.rawValue)",
                        message: "High risk of triggering or worsening psychotic symptoms.",
                        recommendation: "Avoid use. Consult mental health provider."
                    ))
                }

            case .bipolar:
                if substanceCategory == .stimulant || substanceCategory == .psychedelic {
                    warnings.append(ProfileWarning(
                        severity: .moderate,
                        title: "Bipolar Disorder + \(substanceCategory.rawValue)",
                        message: "Risk of triggering manic or depressive episodes.",
                        recommendation: "Exercise extreme caution. Consider avoiding entirely."
                    ))
                }

            case .anxiety:
                if substanceCategory == .stimulant || substanceCategory == .psychedelic {
                    warnings.append(ProfileWarning(
                        severity: .low,
                        title: "Anxiety Disorder + \(substanceCategory.rawValue)",
                        message: "May exacerbate anxiety symptoms.",
                        recommendation: "Ensure safe environment. Start with lower amounts if proceeding."
                    ))
                }

            case .eatingDisorder:
                if substanceCategory == .stimulant {
                    warnings.append(ProfileWarning(
                        severity: .moderate,
                        title: "Eating Disorder + Stimulants",
                        message: "Stimulants suppress appetite and may worsen disordered eating patterns.",
                        recommendation: "Consider avoiding stimulants."
                    ))
                }

            case .substanceUseDisorder:
                warnings.append(ProfileWarning(
                    severity: .moderate,
                    title: "Substance Use History",
                    message: "Higher risk of developing problematic use patterns.",
                    recommendation: "Consider harm reduction strategies carefully. Have support available."
                ))

            default:
                break
            }
        }

        return warnings
    }

    func getLifestyleWarnings() -> [ProfileWarning] {
        guard let profile = profile else { return [] }
        var warnings: [ProfileWarning] = []

        // Liver condition warnings
        if let liver = profile.liverCondition, liver.warningLevel >= 2 {
            warnings.append(ProfileWarning(
                severity: liver == .cirrhosis ? .high : .moderate,
                title: "Liver Condition",
                message: liver.effectNote,
                recommendation: "Substances may have prolonged effects. Use extra caution with hepatotoxic substances."
            ))
        }

        // Sleep deprivation
        if let sleepHours = profile.averageSleepHours, sleepHours < 6 {
            warnings.append(ProfileWarning(
                severity: .low,
                title: "Sleep Deprivation",
                message: "Insufficient sleep may intensify negative effects and prolong recovery.",
                recommendation: "Ensure adequate rest before and after use."
            ))
        }

        // High stress
        if profile.stressLevel == .high || profile.stressLevel == .extreme {
            warnings.append(ProfileWarning(
                severity: .low,
                title: "High Stress Level",
                message: profile.stressLevel?.note ?? "High stress may worsen experiences.",
                recommendation: "Consider set and setting carefully. May want to postpone use."
            ))
        }

        // Dehydration
        if profile.hydrationLevel == .poor {
            warnings.append(ProfileWarning(
                severity: .low,
                title: "Dehydration Risk",
                message: "Dehydration increases risks, especially with stimulants and MDMA.",
                recommendation: "Hydrate before, during, and after use."
            ))
        }

        return warnings
    }

    // MARK: - Calculation Modifiers

    func getDurationMultiplier() -> Double {
        guard let profile = profile else { return 1.0 }
        var multiplier = 1.0

        // Liver condition affects duration
        if let liver = profile.liverCondition {
            multiplier *= liver.durationMultiplier
        }

        // Metabolism speed affects duration
        if let metabolism = profile.metabolismSpeed {
            multiplier *= metabolism.durationMultiplier
        }

        // Age affects duration (older = longer)
        if let ageRange = profile.ageRange {
            switch ageRange {
            case .over65: multiplier *= 1.3
            case .age56to65: multiplier *= 1.15
            case .age46to55: multiplier *= 1.05
            default: break
            }
        }

        return multiplier
    }

    func getToleranceMultiplier(for category: SubstanceCategory) -> Double {
        guard let profile = profile,
              let tolerances = profile.substanceTolerances else { return 1.0 }

        // Map substance category to tolerance category
        let toleranceCategory: ToleranceCategory? = {
            switch category {
            case .alcohol: return .alcohol
            case .cannabinoid: return .cannabis
            case .stimulant: return .stimulants
            case .opioid: return .opioids
            case .benzodiazepine: return .benzodiazepines
            case .psychedelic: return .psychedelics
            case .dissociative: return .dissociatives
            case .empathogen: return .mdmaEmpathogens
            case .nootropic: return .caffeine
            default: return nil
            }
        }()

        guard let toleranceCat = toleranceCategory,
              let tolerance = tolerances.first(where: { $0.category == toleranceCat }) else {
            return 1.0
        }

        return tolerance.toleranceLevel.effectMultiplier
    }

    func getRecoveryMultiplier() -> Double {
        guard let profile = profile else { return 1.0 }
        var multiplier = 1.0

        // Stress affects recovery
        if let stress = profile.stressLevel {
            multiplier *= stress.recoveryMultiplier
        }

        // Sleep quality affects recovery
        if let sleepHours = profile.averageSleepHours {
            if sleepHours < 6 {
                multiplier *= 1.3
            } else if sleepHours < 7 {
                multiplier *= 1.1
            }
        }

        // Insomnia affects recovery
        if profile.hasInsomnia == true {
            multiplier *= 1.15
        }

        return multiplier
    }
}

// MARK: - Profile Warning

struct ProfileWarning: Identifiable {
    let id = UUID()
    let severity: WarningSeverity
    let title: String
    let message: String
    let recommendation: String

    enum WarningSeverity: String, Comparable {
        case lethal = "LETHAL"
        case critical = "CRITICAL"
        case high = "HIGH"
        case moderate = "MODERATE"
        case low = "LOW"

        var color: Color {
            switch self {
            case .lethal: return .red
            case .critical: return .red
            case .high: return .orange
            case .moderate: return .yellow
            case .low: return .blue
            }
        }

        var order: Int {
            switch self {
            case .lethal: return 5
            case .critical: return 4
            case .high: return 3
            case .moderate: return 2
            case .low: return 1
            }
        }

        static func < (lhs: WarningSeverity, rhs: WarningSeverity) -> Bool {
            lhs.order < rhs.order
        }
    }
}
