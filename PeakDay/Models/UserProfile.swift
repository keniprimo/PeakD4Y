import Foundation
import SwiftData

// MARK: - User Profile (SwiftData Model)

@Model
final class UserProfile {
    var id: UUID
    var createdAt: Date
    var updatedAt: Date

    // MARK: - Body & Physiology
    var age: Int?
    var biologicalSex: BiologicalSex?
    var heightCm: Double?
    var weightKg: Double?
    var bodyComposition: BodyComposition?

    // MARK: - Liver & Metabolism
    var liverCondition: LiverCondition?
    var metabolismSpeed: MetabolismSpeed?
    var regularAlcoholUse: Bool?
    var regularTobaccoUse: Bool?

    // MARK: - Mental Health
    var mentalHealthConditions: [MentalHealthCondition]?
    var psychiatricMedications: [PsychiatricMedication]?
    var hasNoMentalHealthConditions: Bool?
    var hasNoPsychiatricMedications: Bool?

    // MARK: - Current Medications
    var currentMedications: [CurrentMedication]?
    var hasNoCurrentMedications: Bool?

    // MARK: - Sleep
    var averageSleepHours: Double?
    var hasInsomnia: Bool?
    var sleepSchedule: SleepSchedule?

    // MARK: - Substance History & Tolerance
    var substanceTolerances: [SubstanceTolerance]?
    var hasNoSubstanceHistory: Bool?

    // MARK: - Exercise & Lifestyle
    var exerciseFrequency: ExerciseFrequency?
    var hydrationLevel: HydrationLevel?
    var dietQuality: DietQuality?
    var stressLevel: StressLevel?

    // MARK: - Allergies & Sensitivities
    var allergiesNotes: String?
    var sensitivitiesNotes: String?
    var hasNoAllergies: Bool?
    var hasNoSensitivities: Bool?

    // MARK: - Settings
    var hasCompletedOnboarding: Bool
    var prefersDarkMode: Bool
    var notificationsEnabled: Bool

    // MARK: - Privacy
    var useFaceID: Bool

    init(
        id: UUID = UUID(),
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        age: Int? = nil,
        biologicalSex: BiologicalSex? = nil,
        heightCm: Double? = nil,
        weightKg: Double? = nil,
        bodyComposition: BodyComposition? = nil,
        liverCondition: LiverCondition? = nil,
        metabolismSpeed: MetabolismSpeed? = nil,
        regularAlcoholUse: Bool? = nil,
        regularTobaccoUse: Bool? = nil,
        mentalHealthConditions: [MentalHealthCondition]? = nil,
        psychiatricMedications: [PsychiatricMedication]? = nil,
        hasNoMentalHealthConditions: Bool? = nil,
        hasNoPsychiatricMedications: Bool? = nil,
        currentMedications: [CurrentMedication]? = nil,
        hasNoCurrentMedications: Bool? = nil,
        averageSleepHours: Double? = nil,
        hasInsomnia: Bool? = nil,
        sleepSchedule: SleepSchedule? = nil,
        substanceTolerances: [SubstanceTolerance]? = nil,
        hasNoSubstanceHistory: Bool? = nil,
        exerciseFrequency: ExerciseFrequency? = nil,
        hydrationLevel: HydrationLevel? = nil,
        dietQuality: DietQuality? = nil,
        stressLevel: StressLevel? = nil,
        allergiesNotes: String? = nil,
        sensitivitiesNotes: String? = nil,
        hasNoAllergies: Bool? = nil,
        hasNoSensitivities: Bool? = nil,
        hasCompletedOnboarding: Bool = false,
        prefersDarkMode: Bool = true,
        notificationsEnabled: Bool = false,
        useFaceID: Bool = false
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.age = age
        self.biologicalSex = biologicalSex
        self.heightCm = heightCm
        self.weightKg = weightKg
        self.bodyComposition = bodyComposition
        self.liverCondition = liverCondition
        self.metabolismSpeed = metabolismSpeed
        self.regularAlcoholUse = regularAlcoholUse
        self.regularTobaccoUse = regularTobaccoUse
        self.mentalHealthConditions = mentalHealthConditions
        self.psychiatricMedications = psychiatricMedications
        self.hasNoMentalHealthConditions = hasNoMentalHealthConditions
        self.hasNoPsychiatricMedications = hasNoPsychiatricMedications
        self.currentMedications = currentMedications
        self.hasNoCurrentMedications = hasNoCurrentMedications
        self.averageSleepHours = averageSleepHours
        self.hasInsomnia = hasInsomnia
        self.sleepSchedule = sleepSchedule
        self.substanceTolerances = substanceTolerances
        self.hasNoSubstanceHistory = hasNoSubstanceHistory
        self.exerciseFrequency = exerciseFrequency
        self.hydrationLevel = hydrationLevel
        self.dietQuality = dietQuality
        self.stressLevel = stressLevel
        self.allergiesNotes = allergiesNotes
        self.sensitivitiesNotes = sensitivitiesNotes
        self.hasNoAllergies = hasNoAllergies
        self.hasNoSensitivities = hasNoSensitivities
        self.hasCompletedOnboarding = hasCompletedOnboarding
        self.prefersDarkMode = prefersDarkMode
        self.notificationsEnabled = notificationsEnabled
        self.useFaceID = useFaceID
    }

    // MARK: - Computed Properties

    var profileCompleteness: Double {
        var filledFields = 0
        var totalFields = 0

        // Body & Physiology (5 fields)
        totalFields += 5
        if age != nil { filledFields += 1 }
        if biologicalSex != nil { filledFields += 1 }
        if heightCm != nil { filledFields += 1 }
        if weightKg != nil { filledFields += 1 }
        if bodyComposition != nil { filledFields += 1 }

        // Liver & Metabolism (4 fields)
        totalFields += 4
        if liverCondition != nil { filledFields += 1 }
        if metabolismSpeed != nil { filledFields += 1 }
        if regularAlcoholUse != nil { filledFields += 1 }
        if regularTobaccoUse != nil { filledFields += 1 }

        // Mental Health (2 fields)
        totalFields += 2
        if hasNoMentalHealthConditions == true || (mentalHealthConditions != nil && !mentalHealthConditions!.isEmpty) { filledFields += 1 }
        if hasNoPsychiatricMedications == true || (psychiatricMedications != nil && !psychiatricMedications!.isEmpty) { filledFields += 1 }

        // Current Medications (1 field)
        totalFields += 1
        if hasNoCurrentMedications == true || (currentMedications != nil && !currentMedications!.isEmpty) { filledFields += 1 }

        // Sleep (3 fields)
        totalFields += 3
        if averageSleepHours != nil { filledFields += 1 }
        if hasInsomnia != nil { filledFields += 1 }
        if sleepSchedule != nil { filledFields += 1 }

        // Substance Tolerance (1 field)
        totalFields += 1
        if hasNoSubstanceHistory == true || (substanceTolerances != nil && !substanceTolerances!.isEmpty) { filledFields += 1 }

        // Exercise & Lifestyle (4 fields)
        totalFields += 4
        if exerciseFrequency != nil { filledFields += 1 }
        if hydrationLevel != nil { filledFields += 1 }
        if dietQuality != nil { filledFields += 1 }
        if stressLevel != nil { filledFields += 1 }

        // Allergies & Sensitivities (2 fields)
        totalFields += 2
        if hasNoAllergies == true || (allergiesNotes != nil && !allergiesNotes!.isEmpty) { filledFields += 1 }
        if hasNoSensitivities == true || (sensitivitiesNotes != nil && !sensitivitiesNotes!.isEmpty) { filledFields += 1 }

        return totalFields > 0 ? Double(filledFields) / Double(totalFields) : 0
    }

    var completenessPercentage: Int {
        Int(profileCompleteness * 100)
    }

    var ageRange: AgeRange? {
        guard let age = age else { return nil }
        switch age {
        case ..<18: return .under18
        case 18..<26: return .age18to25
        case 26..<36: return .age26to35
        case 36..<46: return .age36to45
        case 46..<56: return .age46to55
        case 56..<66: return .age56to65
        default: return .over65
        }
    }

    var bmi: Double? {
        guard let weight = weightKg, let height = heightCm, height > 0 else { return nil }
        let heightM = height / 100.0
        return weight / (heightM * heightM)
    }

    // MARK: - Interaction Warnings

    var hasSSRI: Bool {
        psychiatricMedications?.contains(where: { $0.category == .ssri }) ?? false
    }

    var hasMAOI: Bool {
        psychiatricMedications?.contains(where: { $0.category == .maoi }) ?? false
    }

    var hasSNRI: Bool {
        psychiatricMedications?.contains(where: { $0.category == .snri }) ?? false
    }

    var hasAntipsychotic: Bool {
        psychiatricMedications?.contains(where: { $0.category == .antipsychotic }) ?? false
    }

    var hasBenzodiazepine: Bool {
        psychiatricMedications?.contains(where: { $0.category == .benzodiazepine }) ?? false
        || currentMedications?.contains(where: { $0.category == .benzodiazepine }) ?? false
    }

    var hasOpioid: Bool {
        currentMedications?.contains(where: { $0.category == .opioidPainMed }) ?? false
    }

    var hasLithium: Bool {
        psychiatricMedications?.contains(where: { $0.category == .moodStabilizer }) ?? false
    }

    var hasHeartMedication: Bool {
        currentMedications?.contains(where: { $0.category == .heartMedication }) ?? false
    }

    var hasBloodPressureMedication: Bool {
        currentMedications?.contains(where: { $0.category == .bloodPressure }) ?? false
    }

    var hasDiabetesMedication: Bool {
        currentMedications?.contains(where: { $0.category == .diabetesMedication }) ?? false
    }

    // MARK: - Reset

    func resetAllData() {
        age = nil
        biologicalSex = nil
        heightCm = nil
        weightKg = nil
        bodyComposition = nil
        liverCondition = nil
        metabolismSpeed = nil
        regularAlcoholUse = nil
        regularTobaccoUse = nil
        mentalHealthConditions = nil
        psychiatricMedications = nil
        hasNoMentalHealthConditions = nil
        hasNoPsychiatricMedications = nil
        currentMedications = nil
        hasNoCurrentMedications = nil
        averageSleepHours = nil
        hasInsomnia = nil
        sleepSchedule = nil
        substanceTolerances = nil
        hasNoSubstanceHistory = nil
        exerciseFrequency = nil
        hydrationLevel = nil
        dietQuality = nil
        stressLevel = nil
        allergiesNotes = nil
        sensitivitiesNotes = nil
        hasNoAllergies = nil
        hasNoSensitivities = nil
        updatedAt = Date()
    }
}

// MARK: - Supporting Enums

enum AgeRange: String, Codable, CaseIterable {
    case under18 = "Under 18"
    case age18to25 = "18-25"
    case age26to35 = "26-35"
    case age36to45 = "36-45"
    case age46to55 = "46-55"
    case age56to65 = "56-65"
    case over65 = "Over 65"

    var description: String {
        rawValue
    }

    var metabolismNote: String {
        switch self {
        case .under18:
            return "Metabolism varies significantly during development. Many substances have not been studied in this age group."
        case .age18to25:
            return "Generally peak metabolic efficiency."
        case .age26to35:
            return "Adult metabolic baseline."
        case .age36to45:
            return "Subtle decreases in some enzyme activity may occur."
        case .age46to55:
            return "Liver enzyme activity may begin to decline."
        case .age56to65:
            return "Metabolic changes may affect substance processing. Consider consulting healthcare provider."
        case .over65:
            return "Significant changes in metabolism common. Many substances may have prolonged effects."
        }
    }
}

enum BiologicalSex: String, Codable, CaseIterable {
    case male = "Male"
    case female = "Female"
    case other = "Other/Prefer not to say"

    var description: String {
        rawValue
    }

    var metabolismNote: String? {
        switch self {
        case .male:
            return nil
        case .female:
            return "Some substances (particularly alcohol) are metabolized differently due to differences in body composition and enzyme levels."
        case .other:
            return "Individual variation in metabolism exists regardless of biological sex."
        }
    }
}

enum BodyComposition: String, Codable, CaseIterable {
    case low = "Low body fat"
    case average = "Average"
    case high = "Higher body fat"
    case athletic = "Athletic/Muscular"

    var description: String {
        rawValue
    }

    var effectNote: String {
        switch self {
        case .low:
            return "Lower body fat may result in faster onset and potentially more intense effects for some substances."
        case .average:
            return "Standard distribution expected for most substances."
        case .high:
            return "Higher body fat may extend duration for fat-soluble substances (e.g., THC) and affect distribution."
        case .athletic:
            return "Higher muscle mass may affect distribution volume; increased metabolism may process some substances faster."
        }
    }
}

// MARK: - Liver & Metabolism

enum LiverCondition: String, Codable, CaseIterable {
    case healthy = "Healthy"
    case fattyLiver = "Fatty liver"
    case hepatitis = "Hepatitis (current/past)"
    case cirrhosis = "Cirrhosis"
    case other = "Other liver condition"

    var description: String {
        rawValue
    }

    var warningLevel: Int {
        switch self {
        case .healthy: return 0
        case .fattyLiver: return 1
        case .hepatitis: return 2
        case .cirrhosis: return 3
        case .other: return 2
        }
    }

    var effectNote: String {
        switch self {
        case .healthy:
            return "Normal liver function expected."
        case .fattyLiver:
            return "May have reduced metabolic capacity. Some substances may take longer to process."
        case .hepatitis:
            return "Liver inflammation can significantly affect drug metabolism. Consult healthcare provider."
        case .cirrhosis:
            return "Severely impaired liver function. Many substances may be dangerous. Consult healthcare provider."
        case .other:
            return "Liver conditions can significantly affect how substances are processed. Consult healthcare provider."
        }
    }

    var durationMultiplier: Double {
        switch self {
        case .healthy: return 1.0
        case .fattyLiver: return 1.2
        case .hepatitis: return 1.4
        case .cirrhosis: return 1.8
        case .other: return 1.3
        }
    }
}

enum MetabolismSpeed: String, Codable, CaseIterable {
    case fast = "Fast"
    case average = "Average"
    case slow = "Slow"
    case unknown = "Not sure"

    var description: String {
        rawValue
    }

    var effectNote: String {
        switch self {
        case .fast:
            return "May experience faster onset but shorter duration. May need to be more cautious with redosing."
        case .average:
            return "Standard timing expected for most substances."
        case .slow:
            return "May experience delayed onset and longer duration. Wait longer before considering redosing."
        case .unknown:
            return "If uncertain, assume average metabolism and start with lower amounts."
        }
    }

    var durationMultiplier: Double {
        switch self {
        case .fast: return 0.85
        case .average: return 1.0
        case .slow: return 1.2
        case .unknown: return 1.0
        }
    }
}

// MARK: - Mental Health

enum MentalHealthCondition: String, Codable, CaseIterable, Identifiable {
    case anxiety = "Anxiety disorder"
    case depression = "Depression"
    case bipolar = "Bipolar disorder"
    case schizophrenia = "Schizophrenia/Psychotic disorder"
    case ptsd = "PTSD"
    case ocd = "OCD"
    case adhd = "ADHD"
    case eatingDisorder = "Eating disorder"
    case substanceUseDisorder = "Substance use disorder (past/current)"
    case bpd = "Borderline personality disorder"
    case other = "Other"

    var id: String { rawValue }

    var description: String {
        rawValue
    }

    var warningNote: String {
        switch self {
        case .anxiety:
            return "Stimulants and psychedelics may exacerbate anxiety. Consider set and setting carefully."
        case .depression:
            return "Some substances may worsen depression, especially during comedown periods."
        case .bipolar:
            return "Stimulants and psychedelics carry risk of triggering manic episodes. SSRI interactions are critical if medicated."
        case .schizophrenia:
            return "Psychedelics, cannabis, and stimulants may trigger or worsen psychotic symptoms. High risk."
        case .ptsd:
            return "Psychedelics may surface traumatic memories. Ensure safe environment and support."
        case .ocd:
            return "Some substances may temporarily worsen obsessive symptoms."
        case .adhd:
            return "May affect response to stimulants. Consider medication interactions."
        case .eatingDisorder:
            return "Stimulants (appetite suppressants) may worsen disordered eating patterns."
        case .substanceUseDisorder:
            return "Higher risk of problematic use patterns. Consider harm reduction strategies carefully."
        case .bpd:
            return "Emotional dysregulation may be exacerbated. Ensure stable environment."
        case .other:
            return "Consider how your condition may interact with substance effects."
        }
    }
}

// MARK: - Psychiatric Medications

struct PsychiatricMedication: Codable, Hashable, Identifiable {
    var id: UUID
    var name: String
    var category: PsychiatricMedicationCategory

    init(id: UUID = UUID(), name: String = "", category: PsychiatricMedicationCategory) {
        self.id = id
        self.name = name
        self.category = category
    }
}

enum PsychiatricMedicationCategory: String, Codable, CaseIterable, Identifiable {
    case ssri = "SSRI (e.g., Prozac, Zoloft, Lexapro)"
    case snri = "SNRI (e.g., Effexor, Cymbalta)"
    case maoi = "MAOI (e.g., Nardil, Parnate)"
    case tca = "Tricyclic antidepressant"
    case antipsychotic = "Antipsychotic (e.g., Seroquel, Abilify)"
    case moodStabilizer = "Mood stabilizer (e.g., Lithium, Lamictal)"
    case benzodiazepine = "Benzodiazepine (e.g., Xanax, Klonopin)"
    case stimulant = "Stimulant (e.g., Adderall, Ritalin)"
    case sleepMed = "Sleep medication (e.g., Ambien)"
    case other = "Other psychiatric medication"

    var id: String { rawValue }

    var description: String {
        rawValue
    }

    var interactionWarning: String {
        switch self {
        case .ssri:
            return "CRITICAL: SSRIs + MDMA/psychedelics = serotonin syndrome risk. SSRIs may also reduce effects."
        case .snri:
            return "CRITICAL: SNRIs + MDMA/psychedelics = serotonin syndrome risk."
        case .maoi:
            return "CRITICAL: MAOIs have LETHAL interactions with many substances including MDMA, stimulants, and some foods."
        case .tca:
            return "Tricyclics interact with many substances. Cardiac and serotonin risks with stimulants."
        case .antipsychotic:
            return "May reduce effects of psychedelics. Watch for excessive sedation with depressants."
        case .moodStabilizer:
            return "Lithium + MDMA/stimulants = increased toxicity risk. Monitor hydration carefully."
        case .benzodiazepine:
            return "Dangerous with opioids and alcohol (respiratory depression). May reduce stimulant effects."
        case .stimulant:
            return "Additional stimulants increase cardiovascular strain. Avoid combining."
        case .sleepMed:
            return "Dangerous with alcohol and opioids. CNS depression risk."
        case .other:
            return "Research specific interactions for your medication."
        }
    }

    var severeInteractionRisk: Bool {
        switch self {
        case .maoi: return true
        case .ssri: return true
        case .snri: return true
        default: return false
        }
    }
}

// MARK: - Current Medications

struct CurrentMedication: Codable, Hashable, Identifiable {
    var id: UUID
    var name: String
    var category: CurrentMedicationCategory

    init(id: UUID = UUID(), name: String = "", category: CurrentMedicationCategory) {
        self.id = id
        self.name = name
        self.category = category
    }
}

enum CurrentMedicationCategory: String, Codable, CaseIterable, Identifiable {
    case bloodPressure = "Blood pressure medication"
    case heartMedication = "Heart medication"
    case diabetesMedication = "Diabetes medication"
    case bloodThinner = "Blood thinner"
    case antibiotic = "Antibiotic"
    case antifungal = "Antifungal"
    case opioidPainMed = "Opioid pain medication"
    case nsaid = "NSAID (ibuprofen, etc.)"
    case benzodiazepine = "Benzodiazepine"
    case immunosuppressant = "Immunosuppressant"
    case hivMedication = "HIV medication"
    case hormones = "Hormones/HRT"
    case thyroid = "Thyroid medication"
    case other = "Other"

    var id: String { rawValue }

    var description: String {
        rawValue
    }

    var interactionNote: String {
        switch self {
        case .bloodPressure:
            return "Stimulants may dangerously increase blood pressure. Depressants may cause excessive drops."
        case .heartMedication:
            return "Stimulants increase cardiac strain. Consult healthcare provider before any substance use."
        case .diabetesMedication:
            return "Alcohol affects blood sugar. Monitor levels carefully."
        case .bloodThinner:
            return "Alcohol and some supplements may increase bleeding risk."
        case .antibiotic:
            return "Some antibiotics have severe reactions with alcohol (metronidazole). Check specific medication."
        case .antifungal:
            return "May affect metabolism of many substances through CYP450 interactions."
        case .opioidPainMed:
            return "CRITICAL: Do not combine with other opioids, benzodiazepines, or alcohol. Respiratory depression risk."
        case .nsaid:
            return "Alcohol increases stomach bleeding risk."
        case .benzodiazepine:
            return "CRITICAL: Dangerous with opioids and alcohol. Respiratory depression risk."
        case .immunosuppressant:
            return "May be affected by various substances. Consult healthcare provider."
        case .hivMedication:
            return "Complex CYP450 interactions with many substances. Research specific combinations."
        case .hormones:
            return "Some substances may affect hormone levels or medication efficacy."
        case .thyroid:
            return "Stimulants may exacerbate thyroid symptoms."
        case .other:
            return "Research specific interactions for your medication."
        }
    }
}

// MARK: - Sleep

enum SleepSchedule: String, Codable, CaseIterable {
    case regular = "Regular (consistent bedtime)"
    case irregular = "Irregular"
    case nightShift = "Night shift worker"
    case varies = "Varies significantly"

    var description: String {
        rawValue
    }

    var effectNote: String {
        switch self {
        case .regular:
            return "Consistent sleep supports better recovery from substance effects."
        case .irregular:
            return "Irregular sleep may prolong recovery and affect next-day effects."
        case .nightShift:
            return "Circadian disruption may affect substance metabolism and recovery."
        case .varies:
            return "Variable sleep patterns may lead to unpredictable responses."
        }
    }
}

// MARK: - Substance Tolerance

struct SubstanceTolerance: Codable, Hashable, Identifiable {
    var id: UUID
    var category: ToleranceCategory
    var frequency: UseFrequency
    var lastUse: LastUseTimeframe?

    init(id: UUID = UUID(), category: ToleranceCategory, frequency: UseFrequency, lastUse: LastUseTimeframe? = nil) {
        self.id = id
        self.category = category
        self.frequency = frequency
        self.lastUse = lastUse
    }

    var toleranceLevel: ToleranceLevel {
        switch frequency {
        case .never: return .none
        case .triedOnce: return .none
        case .occasionallyYearly: return .minimal
        case .monthlyOrLess: return .low
        case .weekly: return .moderate
        case .severalTimesWeek: return .high
        case .daily: return .high
        }
    }
}

enum ToleranceCategory: String, Codable, CaseIterable, Identifiable {
    case alcohol = "Alcohol"
    case cannabis = "Cannabis"
    case stimulants = "Stimulants"
    case opioids = "Opioids"
    case benzodiazepines = "Benzodiazepines"
    case psychedelics = "Psychedelics"
    case dissociatives = "Dissociatives"
    case mdmaEmpathogens = "MDMA/Empathogens"
    case nicotine = "Nicotine"
    case caffeine = "Caffeine"

    var id: String { rawValue }

    var description: String {
        rawValue
    }
}

enum UseFrequency: String, Codable, CaseIterable {
    case never = "Never used"
    case triedOnce = "Tried once or twice"
    case occasionallyYearly = "A few times per year"
    case monthlyOrLess = "Monthly or less"
    case weekly = "Weekly"
    case severalTimesWeek = "Several times per week"
    case daily = "Daily"

    var description: String {
        rawValue
    }
}

enum LastUseTimeframe: String, Codable, CaseIterable {
    case within24Hours = "Within 24 hours"
    case within1Week = "Within past week"
    case within1Month = "Within past month"
    case within3Months = "Within past 3 months"
    case within1Year = "Within past year"
    case overYear = "Over a year ago"

    var description: String {
        rawValue
    }
}

enum ToleranceLevel: String, Codable {
    case none = "No tolerance"
    case minimal = "Minimal"
    case low = "Low"
    case moderate = "Moderate"
    case high = "High"

    var effectMultiplier: Double {
        switch self {
        case .none: return 1.0
        case .minimal: return 0.95
        case .low: return 0.85
        case .moderate: return 0.7
        case .high: return 0.5
        }
    }

    var durationMultiplier: Double {
        switch self {
        case .none: return 1.0
        case .minimal: return 1.0
        case .low: return 0.95
        case .moderate: return 0.9
        case .high: return 0.8
        }
    }

    var note: String {
        switch self {
        case .none:
            return "No tolerance - expect full effects at standard doses."
        case .minimal:
            return "Minimal tolerance - effects may be slightly reduced."
        case .low:
            return "Low tolerance - some reduction in effects expected."
        case .moderate:
            return "Moderate tolerance - significant reduction in effects. Avoid increasing dose due to increased risk."
        case .high:
            return "High tolerance - substantially reduced effects. Increasing dose carries significant risk."
        }
    }
}

// MARK: - Exercise & Lifestyle

enum ExerciseFrequency: String, Codable, CaseIterable {
    case sedentary = "Sedentary (little exercise)"
    case light = "Light (1-2 times/week)"
    case moderate = "Moderate (3-4 times/week)"
    case active = "Active (5+ times/week)"
    case veryActive = "Very active (daily intense)"

    var description: String {
        rawValue
    }

    var metabolismNote: String {
        switch self {
        case .sedentary:
            return "Lower overall metabolic rate may slow processing."
        case .light:
            return "Standard metabolic baseline."
        case .moderate:
            return "Good cardiovascular health supports recovery."
        case .active:
            return "Elevated metabolism may process substances faster."
        case .veryActive:
            return "Higher metabolic rate. Be aware of cardiovascular strain with stimulants."
        }
    }
}

enum HydrationLevel: String, Codable, CaseIterable {
    case poor = "Often dehydrated"
    case moderate = "Moderate"
    case good = "Well hydrated"

    var description: String {
        rawValue
    }

    var note: String {
        switch self {
        case .poor:
            return "Dehydration increases risk with many substances, especially stimulants and MDMA."
        case .moderate:
            return "Maintain hydration, especially with stimulants."
        case .good:
            return "Good hydration supports safer substance processing."
        }
    }
}

enum DietQuality: String, Codable, CaseIterable {
    case poor = "Poor/Irregular"
    case average = "Average"
    case good = "Healthy/Balanced"

    var description: String {
        rawValue
    }

    var note: String {
        switch self {
        case .poor:
            return "Nutritional deficiencies may affect recovery and mood regulation."
        case .average:
            return "Standard nutritional baseline."
        case .good:
            return "Good nutrition supports faster recovery and stable mood."
        }
    }
}

enum StressLevel: String, Codable, CaseIterable {
    case low = "Low"
    case moderate = "Moderate"
    case high = "High"
    case extreme = "Extreme/Chronic"

    var description: String {
        rawValue
    }

    var note: String {
        switch self {
        case .low:
            return "Low stress supports positive experiences and recovery."
        case .moderate:
            return "Be mindful of set and setting."
        case .high:
            return "High stress increases risk of negative experiences, especially with psychedelics."
        case .extreme:
            return "Chronic stress may worsen comedowns and increase risk of problematic use patterns."
        }
    }

    var recoveryMultiplier: Double {
        switch self {
        case .low: return 1.0
        case .moderate: return 1.1
        case .high: return 1.25
        case .extreme: return 1.4
        }
    }
}
