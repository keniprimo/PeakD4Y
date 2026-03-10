import Foundation

// MARK: - Substance-Specific Dose Input Protocol

protocol SubstanceDoseInput {
    var totalStandardUnits: Double { get }
    var displayDescription: String { get }
    var substanceCategory: SubstanceCategory { get }
}

// MARK: - Alcohol Input

struct AlcoholDoseInput: SubstanceDoseInput {
    var drinkType: AlcoholDrinkType
    var items: [AlcoholItem]

    var substanceCategory: SubstanceCategory { .alcohol }

    var totalStandardUnits: Double {
        items.reduce(0) { $0 + $1.standardUnits }
    }

    var displayDescription: String {
        let units = totalStandardUnits
        if units == floor(units) {
            return "\(Int(units)) units"
        }
        return String(format: "%.1f units", units)
    }

    init(drinkType: AlcoholDrinkType = .beer) {
        self.drinkType = drinkType
        // Default to 1 item of the first type for the selected drink category
        let defaultType = AlcoholItemType.items(for: drinkType).first ?? .lager
        self.items = [AlcoholItem(type: defaultType, quantity: 1)]
    }
}

enum AlcoholDrinkType: String, CaseIterable, Identifiable {
    case beer = "Beer"
    case wine = "Wine"
    case spirits = "Spirits"
    case shots = "Shots"
    case cocktails = "Cocktails"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .beer: return "mug.fill"
        case .wine: return "wineglass.fill"
        case .spirits: return "waterbottle.fill"
        case .shots: return "drop.fill"
        case .cocktails: return "wineglass"
        }
    }
}

struct AlcoholItem: Identifiable, Hashable {
    let id: UUID
    var type: AlcoholItemType
    var quantity: Int
    var size: AlcoholSize?
    var abv: Double

    var standardUnits: Double {
        let volumeMl = size?.volumeMl ?? type.defaultVolumeMl
        // Standard unit = (volume in ml * ABV%) / 1000
        return (Double(quantity) * volumeMl * abv) / 1000.0
    }

    init(id: UUID = UUID(), type: AlcoholItemType, quantity: Int = 1, size: AlcoholSize? = nil, abv: Double? = nil) {
        self.id = id
        self.type = type
        self.quantity = quantity
        self.size = size
        self.abv = abv ?? type.defaultABV
    }
}

enum AlcoholItemType: String, CaseIterable, Identifiable {
    // Beer
    case lager = "Lager"
    case ipa = "IPA"
    case stout = "Stout"
    case paleAle = "Pale Ale"
    case wheat = "Wheat Beer"
    case pilsner = "Pilsner"

    // Wine
    case redWine = "Red Wine"
    case whiteWine = "White Wine"
    case roseWine = "Rosé"
    case sparklingWine = "Sparkling"
    case prosecco = "Prosecco"
    case champagne = "Champagne"

    // Spirits
    case vodka = "Vodka"
    case whisky = "Whisky"
    case rum = "Rum"
    case gin = "Gin"
    case tequila = "Tequila"
    case brandy = "Brandy"

    // Shots
    case shotVodka = "Vodka Shot"
    case shotTequila = "Tequila Shot"
    case shotWhisky = "Whisky Shot"
    case sambuca = "Sambuca"
    case jagermeister = "Jägermeister"
    case fireball = "Fireball"
    case tequilaRose = "Tequila Rose"

    // Cocktails
    case margarita = "Margarita"
    case mojito = "Mojito"
    case espressoMartini = "Espresso Martini"
    case negroni = "Negroni"
    case pinaColada = "Piña Colada"
    case longIsland = "Long Island Iced Tea"
    case cosmopolitan = "Cosmopolitan"
    case oldFashioned = "Old Fashioned"
    case whiskeySour = "Whiskey Sour"
    case moscowMule = "Moscow Mule"
    case daiquiri = "Daiquiri"
    case martini = "Martini"

    var id: String { rawValue }

    var category: AlcoholDrinkType {
        switch self {
        case .lager, .ipa, .stout, .paleAle, .wheat, .pilsner:
            return .beer
        case .redWine, .whiteWine, .roseWine, .sparklingWine, .prosecco, .champagne:
            return .wine
        case .vodka, .whisky, .rum, .gin, .tequila, .brandy:
            return .spirits
        case .shotVodka, .shotTequila, .shotWhisky, .sambuca, .jagermeister, .fireball, .tequilaRose:
            return .shots
        case .margarita, .mojito, .espressoMartini, .negroni, .pinaColada, .longIsland, .cosmopolitan, .oldFashioned, .whiskeySour, .moscowMule, .daiquiri, .martini:
            return .cocktails
        }
    }

    var defaultABV: Double {
        switch self {
        // Beer (4-8%)
        case .lager: return 4.5
        case .ipa: return 6.0
        case .stout: return 5.0
        case .paleAle: return 5.5
        case .wheat: return 5.0
        case .pilsner: return 4.5
        // Wine (11-14%)
        case .redWine: return 13.5
        case .whiteWine: return 12.5
        case .roseWine: return 12.0
        case .sparklingWine: return 12.0
        case .prosecco: return 11.0
        case .champagne: return 12.5
        // Spirits (40%)
        case .vodka, .whisky, .rum, .gin, .tequila, .brandy: return 40.0
        // Shots
        case .shotVodka, .shotTequila, .shotWhisky: return 40.0
        case .sambuca: return 38.0
        case .jagermeister: return 35.0
        case .fireball: return 33.0
        case .tequilaRose: return 17.0
        // Cocktails (average alcohol content)
        case .margarita: return 13.0
        case .mojito: return 10.0
        case .espressoMartini: return 18.0
        case .negroni: return 24.0
        case .pinaColada: return 12.0
        case .longIsland: return 22.0
        case .cosmopolitan: return 15.0
        case .oldFashioned: return 32.0
        case .whiskeySour: return 15.0
        case .moscowMule: return 12.0
        case .daiquiri: return 14.0
        case .martini: return 28.0
        }
    }

    var defaultVolumeMl: Double {
        switch category {
        case .beer: return 330
        case .wine: return 175
        case .spirits: return 25
        case .shots: return 25
        case .cocktails: return 200
        }
    }

    static func items(for category: AlcoholDrinkType) -> [AlcoholItemType] {
        AlcoholItemType.allCases.filter { $0.category == category }
    }
}

enum AlcoholSize: String, CaseIterable, Identifiable {
    // Beer sizes
    case small330 = "330ml"
    case pint500 = "500ml / Pint"
    case largePint568 = "568ml (UK Pint)"

    // Wine sizes
    case smallGlass125 = "Small (125ml)"
    case standardGlass175 = "Standard (175ml)"
    case largeGlass250 = "Large (250ml)"
    case bottle750 = "Bottle (750ml)"

    // Spirit measures
    case single25 = "Single (25ml)"
    case double50 = "Double (50ml)"
    case triple75 = "Triple (75ml)"

    var id: String { rawValue }

    var volumeMl: Double {
        switch self {
        case .small330: return 330
        case .pint500: return 500
        case .largePint568: return 568
        case .smallGlass125: return 125
        case .standardGlass175: return 175
        case .largeGlass250: return 250
        case .bottle750: return 750
        case .single25: return 25
        case .double50: return 50
        case .triple75: return 75
        }
    }

    static func sizes(for category: AlcoholDrinkType) -> [AlcoholSize] {
        switch category {
        case .beer:
            return [.small330, .pint500, .largePint568]
        case .wine:
            return [.smallGlass125, .standardGlass175, .largeGlass250, .bottle750]
        case .spirits:
            return [.single25, .double50, .triple75]
        case .shots:
            return [.single25, .double50]
        case .cocktails:
            return [] // Cocktails use standard serving
        }
    }
}

// MARK: - Cannabis Input

struct CannabisDoseInput: SubstanceDoseInput {
    var method: CannabisMethod
    var quantity: Double
    var size: CannabisSize?
    var thcMg: Double?

    var substanceCategory: SubstanceCategory { .cannabinoid }

    var totalStandardUnits: Double {
        switch method {
        case .joint, .blunt:
            let sizeMultiplier = size?.multiplier ?? 1.0
            return quantity * sizeMultiplier
        case .bong:
            return quantity * 0.5 // Bong hits are more efficient
        case .vape:
            return quantity * 0.1 // Puffs
        case .edible:
            return (thcMg ?? 10) / 10.0 // 10mg = 1 standard dose
        case .oilTincture:
            return (thcMg ?? 10) / 10.0
        }
    }

    var displayDescription: String {
        switch method {
        case .joint, .blunt:
            let sizeStr = size?.rawValue ?? "standard"
            return "\(Int(quantity)) \(sizeStr) \(method.rawValue.lowercased())\(quantity > 1 ? "s" : "")"
        case .bong:
            return "\(Int(quantity)) bong hit\(quantity > 1 ? "s" : "")"
        case .vape:
            return "\(Int(quantity)) puff\(quantity > 1 ? "s" : "")"
        case .edible, .oilTincture:
            return "\(Int(thcMg ?? 0))mg THC"
        }
    }

    init(method: CannabisMethod = .joint) {
        self.method = method
        self.quantity = 1
        self.size = .standard
        self.thcMg = 10
    }
}

enum CannabisMethod: String, CaseIterable, Identifiable {
    case joint = "Joint"
    case blunt = "Blunt"
    case bong = "Bong"
    case vape = "Vape"
    case edible = "Edible"
    case oilTincture = "Oil/Tincture"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .joint, .blunt: return "flame.fill"
        case .bong: return "bubbles.and.sparkles.fill"
        case .vape: return "smoke.fill"
        case .edible: return "birthday.cake.fill"
        case .oilTincture: return "drop.fill"
        }
    }

    var usesThcMg: Bool {
        self == .edible || self == .oilTincture
    }

    var usesSizeSelector: Bool {
        self == .joint || self == .blunt
    }
}

enum CannabisSize: String, CaseIterable, Identifiable {
    case small = "Small"
    case standard = "Standard"
    case large = "Large"

    var id: String { rawValue }

    var multiplier: Double {
        switch self {
        case .small: return 0.5
        case .standard: return 1.0
        case .large: return 1.5
        }
    }
}

// MARK: - MDMA / Pills Input

struct MDMADoseInput: SubstanceDoseInput {
    var inputType: MDMAInputType
    var pills: Int
    var mgDose: Double
    var hasRedose: Bool
    var redoseMg: Double
    var redoseTime: Date?

    var substanceCategory: SubstanceCategory { .empathogen }

    var totalStandardUnits: Double {
        var total: Double
        switch inputType {
        case .pills:
            total = Double(pills) * 100 // Assume average pill = 100mg
        case .crystalMg:
            total = mgDose
        }
        if hasRedose {
            total += redoseMg
        }
        return total / 100.0 // 100mg = 1 standard unit
    }

    var displayDescription: String {
        var desc: String
        switch inputType {
        case .pills:
            desc = "\(pills) pill\(pills > 1 ? "s" : "")"
        case .crystalMg:
            desc = "\(Int(mgDose))mg"
        }
        if hasRedose {
            desc += " + \(Int(redoseMg))mg redose"
        }
        return desc
    }

    init() {
        self.inputType = .pills
        self.pills = 1
        self.mgDose = 100
        self.hasRedose = false
        self.redoseMg = 50
        self.redoseTime = nil
    }
}

enum MDMAInputType: String, CaseIterable, Identifiable {
    case pills = "Pills"
    case crystalMg = "Crystal (mg)"

    var id: String { rawValue }
}

// MARK: - Cocaine Input

struct CocaineDoseInput: SubstanceDoseInput {
    var inputType: CocaineInputType
    var lines: Int
    var lineSize: CocaineLineSize
    var grams: Double
    var method: CocaineMethod

    var substanceCategory: SubstanceCategory { .stimulant }

    var totalStandardUnits: Double {
        switch inputType {
        case .lines:
            return Double(lines) * lineSize.mgEstimate / 50.0 // 50mg = 1 line
        case .grams:
            return grams * 20 // 1g = ~20 lines
        }
    }

    var displayDescription: String {
        switch inputType {
        case .lines:
            return "\(lines) \(lineSize.rawValue.lowercased()) line\(lines > 1 ? "s" : "")"
        case .grams:
            if grams == floor(grams) {
                return "\(Int(grams))g"
            }
            return String(format: "%.1fg", grams)
        }
    }

    init() {
        self.inputType = .lines
        self.lines = 1
        self.lineSize = .medium
        self.grams = 0.5
        self.method = .snorted
    }
}

enum CocaineInputType: String, CaseIterable, Identifiable {
    case lines = "Lines"
    case grams = "Grams"

    var id: String { rawValue }
}

enum CocaineLineSize: String, CaseIterable, Identifiable {
    case small = "Small"
    case medium = "Medium"
    case large = "Large"

    var id: String { rawValue }

    var mgEstimate: Double {
        switch self {
        case .small: return 30
        case .medium: return 50
        case .large: return 80
        }
    }
}

enum CocaineMethod: String, CaseIterable, Identifiable {
    case snorted = "Snorted"
    case smoked = "Smoked (Crack)"

    var id: String { rawValue }

    var showCrackWarning: Bool {
        self == .smoked
    }
}

// MARK: - Ketamine Input

struct KetamineDoseInput: SubstanceDoseInput {
    var inputType: KetamineInputType
    var bumps: Int
    var mg: Double
    var method: KetamineMethod

    var substanceCategory: SubstanceCategory { .dissociative }

    var totalStandardUnits: Double {
        switch inputType {
        case .bumps:
            return Double(bumps) * 30 / 50.0 // Bump ~30mg, standard = 50mg
        case .mg:
            return mg / 50.0
        }
    }

    var displayDescription: String {
        switch inputType {
        case .bumps:
            return "\(bumps) bump\(bumps > 1 ? "s" : "")"
        case .mg:
            return "\(Int(mg))mg"
        }
    }

    init() {
        self.inputType = .bumps
        self.bumps = 1
        self.mg = 50
        self.method = .snorted
    }
}

enum KetamineInputType: String, CaseIterable, Identifiable {
    case bumps = "Bumps"
    case mg = "Milligrams"

    var id: String { rawValue }
}

enum KetamineMethod: String, CaseIterable, Identifiable {
    case snorted = "Snorted"
    case intramuscular = "IM Injection"
    case oral = "Oral"

    var id: String { rawValue }

    var showIMWarning: Bool {
        self == .intramuscular
    }
}

// MARK: - Psychedelics Input

struct PsychedelicsDoseInput: SubstanceDoseInput {
    var type: PsychedelicType
    var lsdTabs: Int
    var lsdUg: Double?
    var mushroomGrams: Double
    var dmtMg: Double
    var dmtMethod: DMTMethod

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        switch type {
        case .lsd:
            let ugPerTab = lsdUg ?? 100
            return Double(lsdTabs) * ugPerTab / 100.0
        case .mushrooms:
            return mushroomGrams / 2.0 // 2g dried = standard dose
        case .dmt:
            return dmtMg / 40.0 // 40mg = breakthrough
        }
    }

    var displayDescription: String {
        switch type {
        case .lsd:
            var desc = "\(lsdTabs) tab\(lsdTabs > 1 ? "s" : "")"
            if let ug = lsdUg {
                desc += " (~\(Int(ug))μg each)"
            }
            return desc
        case .mushrooms:
            if mushroomGrams == floor(mushroomGrams) {
                return "\(Int(mushroomGrams))g dried"
            }
            return String(format: "%.1fg dried", mushroomGrams)
        case .dmt:
            return "\(Int(dmtMg))mg (\(dmtMethod.rawValue))"
        }
    }

    init(type: PsychedelicType = .lsd) {
        self.type = type
        self.lsdTabs = 1
        self.lsdUg = nil
        self.mushroomGrams = 2.0
        self.dmtMg = 30
        self.dmtMethod = .vaped
    }
}

enum PsychedelicType: String, CaseIterable, Identifiable {
    case lsd = "LSD"
    case mushrooms = "Mushrooms"
    case dmt = "DMT"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .lsd: return "sparkles"
        case .mushrooms: return "leaf.fill"
        case .dmt: return "bolt.fill"
        }
    }
}

enum DMTMethod: String, CaseIterable, Identifiable {
    case smoked = "Smoked"
    case vaped = "Vaped"
    case ayahuasca = "Ayahuasca"

    var id: String { rawValue }
}

// MARK: - Stimulants Input (Amphetamines)

struct StimulantDoseInput: SubstanceDoseInput {
    var type: StimulantType
    var mg: Double
    var method: StimulantMethod

    var substanceCategory: SubstanceCategory { .stimulant }

    var totalStandardUnits: Double {
        switch type {
        case .adderall, .dexedrine:
            return mg / 20.0 // 20mg = standard therapeutic dose
        case .ritalin:
            return mg / 20.0
        case .methamphetamine:
            return mg / 20.0
        case .amphetamineSulfate:
            return mg / 20.0
        }
    }

    var displayDescription: String {
        return "\(Int(mg))mg \(type.shortName)"
    }

    init(type: StimulantType = .adderall) {
        self.type = type
        self.mg = 20
        self.method = .oral
    }
}

enum StimulantType: String, CaseIterable, Identifiable {
    case adderall = "Adderall"
    case dexedrine = "Dexedrine"
    case ritalin = "Ritalin"
    case methamphetamine = "Methamphetamine"
    case amphetamineSulfate = "Amphetamine Sulfate (Speed)"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .adderall: return "Adderall"
        case .dexedrine: return "Dex"
        case .ritalin: return "Ritalin"
        case .methamphetamine: return "Meth"
        case .amphetamineSulfate: return "Speed"
        }
    }
}

enum StimulantMethod: String, CaseIterable, Identifiable {
    case oral = "Oral"
    case snorted = "Snorted"
    case smoked = "Smoked"

    var id: String { rawValue }
}

// MARK: - Opioids Input

struct OpioidDoseInput: SubstanceDoseInput {
    var type: OpioidType
    var mg: Double
    var pills: Int
    var method: OpioidMethod

    var substanceCategory: SubstanceCategory { .opioid }

    var totalStandardUnits: Double {
        if type.usesPills {
            return Double(pills) * type.mgPerPill / type.standardDoseMg
        }
        return mg / type.standardDoseMg
    }

    var displayDescription: String {
        if type.usesPills {
            return "\(pills) \(type.rawValue) pill\(pills > 1 ? "s" : "")"
        }
        return "\(Int(mg))mg \(type.shortName)"
    }

    var showIVWarning: Bool {
        method == .intravenous
    }

    init(type: OpioidType = .codeine) {
        self.type = type
        self.mg = type.standardDoseMg
        self.pills = 1
        self.method = .oral
    }
}

enum OpioidType: String, CaseIterable, Identifiable {
    case codeine = "Codeine"
    case tramadol = "Tramadol"
    case oxycodone = "Oxycodone"
    case hydrocodone = "Hydrocodone"
    case morphine = "Morphine"
    case heroin = "Heroin"
    case fentanyl = "Fentanyl"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .codeine: return "Codeine"
        case .tramadol: return "Tramadol"
        case .oxycodone: return "Oxy"
        case .hydrocodone: return "Hydro"
        case .morphine: return "Morphine"
        case .heroin: return "Heroin"
        case .fentanyl: return "Fentanyl"
        }
    }

    var usesPills: Bool {
        switch self {
        case .codeine, .tramadol, .oxycodone, .hydrocodone:
            return true
        default:
            return false
        }
    }

    var mgPerPill: Double {
        switch self {
        case .codeine: return 30
        case .tramadol: return 50
        case .oxycodone: return 10
        case .hydrocodone: return 10
        default: return 10
        }
    }

    var standardDoseMg: Double {
        switch self {
        case .codeine: return 60
        case .tramadol: return 100
        case .oxycodone: return 15
        case .hydrocodone: return 15
        case .morphine: return 30
        case .heroin: return 20
        case .fentanyl: return 0.1 // 100 micrograms
        }
    }
}

enum OpioidMethod: String, CaseIterable, Identifiable {
    case oral = "Oral"
    case snorted = "Snorted"
    case smoked = "Smoked"
    case intravenous = "IV Injection"

    var id: String { rawValue }
}

// MARK: - Nicotine Input

struct NicotineDoseInput: SubstanceDoseInput {
    var method: NicotineMethod
    var cigarettes: Int
    var vapePuffs: Int
    var vapeSessionMinutes: Int
    var pouchMg: Double
    var pouches: Int

    var substanceCategory: SubstanceCategory { .stimulant }

    var totalStandardUnits: Double {
        switch method {
        case .cigarettes:
            return Double(cigarettes) // 1 cigarette = 1 unit
        case .vape:
            return Double(vapePuffs) / 15.0 // ~15 puffs = 1 cigarette equivalent
        case .pouches:
            return Double(pouches) * pouchMg / 8.0 // 8mg pouch = 1 unit
        }
    }

    var displayDescription: String {
        switch method {
        case .cigarettes:
            return "\(cigarettes) cigarette\(cigarettes > 1 ? "s" : "")"
        case .vape:
            if vapeSessionMinutes > 0 {
                return "\(vapeSessionMinutes) min vaping"
            }
            return "\(vapePuffs) puffs"
        case .pouches:
            return "\(pouches) x \(Int(pouchMg))mg pouch\(pouches > 1 ? "es" : "")"
        }
    }

    init(method: NicotineMethod = .cigarettes) {
        self.method = method
        self.cigarettes = 1
        self.vapePuffs = 15
        self.vapeSessionMinutes = 0
        self.pouchMg = 8
        self.pouches = 1
    }
}

enum NicotineMethod: String, CaseIterable, Identifiable {
    case cigarettes = "Cigarettes"
    case vape = "Vape"
    case pouches = "Nicotine Pouches"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .cigarettes: return "flame.fill"
        case .vape: return "smoke.fill"
        case .pouches: return "pills.fill"
        }
    }
}

// MARK: - Benzodiazepines Input

struct BenzodiazepineDoseInput: SubstanceDoseInput {
    var type: BenzodiazepineType
    var mg: Double
    var pills: Int

    var substanceCategory: SubstanceCategory { .benzodiazepine }

    var totalStandardUnits: Double {
        // Convert to diazepam equivalents
        return mg / type.diazepamEquivalent
    }

    var displayDescription: String {
        if mg == floor(mg) {
            return "\(Int(mg))mg \(type.shortName)"
        }
        return String(format: "%.2fmg %@", mg, type.shortName)
    }

    init(type: BenzodiazepineType = .alprazolam) {
        self.type = type
        self.mg = type.typicalDose
        self.pills = 1
    }
}

enum BenzodiazepineType: String, CaseIterable, Identifiable {
    case alprazolam = "Alprazolam (Xanax)"
    case diazepam = "Diazepam (Valium)"
    case clonazepam = "Clonazepam (Klonopin)"
    case lorazepam = "Lorazepam (Ativan)"
    case temazepam = "Temazepam (Restoril)"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .alprazolam: return "Xanax"
        case .diazepam: return "Valium"
        case .clonazepam: return "Klonopin"
        case .lorazepam: return "Ativan"
        case .temazepam: return "Restoril"
        }
    }

    // Approximate equivalence to 10mg diazepam
    var diazepamEquivalent: Double {
        switch self {
        case .alprazolam: return 0.5
        case .diazepam: return 10
        case .clonazepam: return 0.5
        case .lorazepam: return 1.0
        case .temazepam: return 20
        }
    }

    var typicalDose: Double {
        switch self {
        case .alprazolam: return 0.5
        case .diazepam: return 10
        case .clonazepam: return 0.5
        case .lorazepam: return 1.0
        case .temazepam: return 20
        }
    }
}

// MARK: - THC Edible Input (mg-only, no smoking options)

struct THCEdibleDoseInput: SubstanceDoseInput {
    var thcMg: Double
    var cbdMg: Double

    var substanceCategory: SubstanceCategory { .cannabinoid }

    var totalStandardUnits: Double {
        thcMg / 10.0 // 10mg = 1 standard dose
    }

    var displayDescription: String {
        var desc = "\(Int(thcMg))mg THC"
        if cbdMg > 0 {
            desc += " + \(Int(cbdMg))mg CBD"
        }
        return desc
    }

    init() {
        self.thcMg = 10
        self.cbdMg = 0
    }
}

// MARK: - THC Smoked Input (smoking methods only)

struct THCSmokedDoseInput: SubstanceDoseInput {
    var method: THCSmokedMethod
    var quantity: Double
    var size: CannabisSize?

    var substanceCategory: SubstanceCategory { .cannabinoid }

    var totalStandardUnits: Double {
        switch method {
        case .joint, .blunt:
            let sizeMultiplier = size?.multiplier ?? 1.0
            return quantity * sizeMultiplier
        case .bong:
            return quantity * 0.5
        case .pipe:
            return quantity * 0.3
        case .vape:
            return quantity * 0.1
        }
    }

    var displayDescription: String {
        switch method {
        case .joint, .blunt:
            let sizeStr = size?.rawValue ?? "standard"
            return "\(Int(quantity)) \(sizeStr) \(method.rawValue.lowercased())\(quantity > 1 ? "s" : "")"
        case .bong:
            return "\(Int(quantity)) bong hit\(quantity > 1 ? "s" : "")"
        case .pipe:
            return "\(Int(quantity)) bowl\(quantity > 1 ? "s" : "")"
        case .vape:
            return "\(Int(quantity)) puff\(quantity > 1 ? "s" : "")"
        }
    }

    init(method: THCSmokedMethod = .joint) {
        self.method = method
        self.quantity = 1
        self.size = .standard
    }
}

enum THCSmokedMethod: String, CaseIterable, Identifiable {
    case joint = "Joint"
    case blunt = "Blunt"
    case bong = "Bong"
    case pipe = "Pipe"
    case vape = "Vape"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .joint, .blunt, .pipe: return "flame.fill"
        case .bong: return "bubbles.and.sparkles.fill"
        case .vape: return "smoke.fill"
        }
    }
}

// MARK: - THC Concentrate Input

struct THCConcentrateDoseInput: SubstanceDoseInput {
    var method: ConcentrateMethod
    var hits: Int
    var size: ConcentrateHitSize

    var substanceCategory: SubstanceCategory { .cannabinoid }

    var totalStandardUnits: Double {
        Double(hits) * size.multiplier
    }

    var displayDescription: String {
        return "\(hits) \(size.rawValue.lowercased()) \(method.rawValue.lowercased()) hit\(hits > 1 ? "s" : "")"
    }

    init() {
        self.method = .dab
        self.hits = 1
        self.size = .medium
    }
}

enum ConcentrateMethod: String, CaseIterable, Identifiable {
    case dab = "Dab"
    case vape = "Vape Pen"

    var id: String { rawValue }
}

enum ConcentrateHitSize: String, CaseIterable, Identifiable {
    case small = "Small"
    case medium = "Medium"
    case large = "Large"

    var id: String { rawValue }

    var multiplier: Double {
        switch self {
        case .small: return 0.5
        case .medium: return 1.0
        case .large: return 2.0
        }
    }
}

// MARK: - LSD Specific Input

struct LSDDoseInput: SubstanceDoseInput {
    var tabs: Int
    var ugPerTab: Double?

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        let ug = ugPerTab ?? 100
        return Double(tabs) * ug / 100.0
    }

    var displayDescription: String {
        var desc = "\(tabs) tab\(tabs > 1 ? "s" : "")"
        if let ug = ugPerTab {
            desc += " (~\(Int(ug))μg each)"
        }
        return desc
    }

    init() {
        self.tabs = 1
        self.ugPerTab = nil
    }
}

// MARK: - Mushroom Specific Input

struct MushroomDoseInput: SubstanceDoseInput {
    var grams: Double
    var type: MushroomType

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        grams / type.standardDoseGrams
    }

    var displayDescription: String {
        if grams == floor(grams) {
            return "\(Int(grams))g dried \(type.shortName)"
        }
        return String(format: "%.1fg dried %@", grams, type.shortName)
    }

    init() {
        self.grams = 2.0
        self.type = .cubes
    }
}

enum MushroomType: String, CaseIterable, Identifiable {
    case cubes = "Psilocybe Cubensis"
    case liberty = "Liberty Caps"
    case truffles = "Truffles"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .cubes: return "cubes"
        case .liberty: return "liberty caps"
        case .truffles: return "truffles"
        }
    }

    var standardDoseGrams: Double {
        switch self {
        case .cubes: return 2.0
        case .liberty: return 1.5
        case .truffles: return 10.0
        }
    }
}

// MARK: - DMT Specific Input

struct DMTDoseInput: SubstanceDoseInput {
    var mg: Double
    var method: DMTMethod

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        mg / 40.0 // 40mg = breakthrough
    }

    var displayDescription: String {
        return "\(Int(mg))mg (\(method.rawValue))"
    }

    init() {
        self.mg = 30
        self.method = .vaped
    }
}

// MARK: - Generic Psychedelic mg Input (for 2C-B, NBOMe, Mescaline, etc.)

struct PsychedelicMgDoseInput: SubstanceDoseInput {
    var mg: Double
    var substanceName: String

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        mg / 20.0 // Rough approximation
    }

    var displayDescription: String {
        if mg == floor(mg) {
            return "\(Int(mg))mg"
        }
        return String(format: "%.1fmg", mg)
    }

    init(substanceName: String = "", defaultMg: Double = 20) {
        self.substanceName = substanceName
        self.mg = defaultMg
    }
}

// MARK: - Ayahuasca Dose Input

struct AyahuascaDoseInput: SubstanceDoseInput {
    var doses: Int
    var strength: AyahuascaStrength

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        Double(doses) * strength.multiplier
    }

    var displayDescription: String {
        return "\(doses) \(strength.rawValue.lowercased()) dose\(doses > 1 ? "s" : "")"
    }

    init() {
        self.doses = 1
        self.strength = .standard
    }
}

enum AyahuascaStrength: String, CaseIterable, Identifiable {
    case light = "Light"
    case standard = "Standard"
    case strong = "Strong"

    var id: String { rawValue }

    var multiplier: Double {
        switch self {
        case .light: return 0.5
        case .standard: return 1.0
        case .strong: return 1.5
        }
    }
}

// MARK: - Salvia Dose Input

struct SalviaDoseInput: SubstanceDoseInput {
    var hits: Int
    var extract: SalviaExtract

    var substanceCategory: SubstanceCategory { .psychedelic }

    var totalStandardUnits: Double {
        Double(hits) * extract.multiplier
    }

    var displayDescription: String {
        return "\(hits) hit\(hits > 1 ? "s" : "") of \(extract.rawValue)"
    }

    init() {
        self.hits = 1
        self.extract = .standard
    }
}

enum SalviaExtract: String, CaseIterable, Identifiable {
    case leaf = "Plain Leaf"
    case standard = "5x-10x"
    case strong = "20x-40x"
    case extreme = "60x+"

    var id: String { rawValue }

    var multiplier: Double {
        switch self {
        case .leaf: return 0.25
        case .standard: return 1.0
        case .strong: return 2.0
        case .extreme: return 4.0
        }
    }
}

// MARK: - DXM Dose Input

struct DXMDoseInput: SubstanceDoseInput {
    var mg: Double
    var form: DXMForm

    var substanceCategory: SubstanceCategory { .dissociative }

    var totalStandardUnits: Double {
        mg / 200.0 // 200mg ~ moderate dose
    }

    var displayDescription: String {
        return "\(Int(mg))mg \(form.rawValue)"
    }

    init() {
        self.mg = 200
        self.form = .syrup
    }
}

enum DXMForm: String, CaseIterable, Identifiable {
    case syrup = "Syrup"
    case gelcaps = "Gel Caps"
    case powder = "Powder"

    var id: String { rawValue }
}

// MARK: - Nitrous Oxide Dose Input

struct NitrousOxideDoseInput: SubstanceDoseInput {
    var chargers: Int

    var substanceCategory: SubstanceCategory { .dissociative }

    var totalStandardUnits: Double {
        Double(chargers)
    }

    var displayDescription: String {
        return "\(chargers) charger\(chargers > 1 ? "s" : "")"
    }

    init() {
        self.chargers = 1
    }
}

// MARK: - Poppers (Amyl Nitrite) Dose Input

struct PoppersDoseInput: SubstanceDoseInput {
    var hits: Int

    var substanceCategory: SubstanceCategory { .inhalant }

    var totalStandardUnits: Double {
        Double(hits) / 3.0 // 3 hits = 1 unit
    }

    var displayDescription: String {
        return "\(hits) hit\(hits > 1 ? "s" : "")"
    }

    init() {
        self.hits = 3
    }
}

// MARK: - Unified Dose Input

enum SubstanceSpecificDose {
    case alcohol(AlcoholDoseInput)
    case cannabis(CannabisDoseInput)
    case thcEdible(THCEdibleDoseInput)
    case thcSmoked(THCSmokedDoseInput)
    case thcConcentrate(THCConcentrateDoseInput)
    case mdma(MDMADoseInput)
    case cocaine(CocaineDoseInput)
    case ketamine(KetamineDoseInput)
    case psychedelics(PsychedelicsDoseInput)
    case lsd(LSDDoseInput)
    case mushroom(MushroomDoseInput)
    case dmt(DMTDoseInput)
    case psychedelicMg(PsychedelicMgDoseInput)
    case ayahuasca(AyahuascaDoseInput)
    case salvia(SalviaDoseInput)
    case dxm(DXMDoseInput)
    case nitrousOxide(NitrousOxideDoseInput)
    case poppers(PoppersDoseInput)
    case stimulant(StimulantDoseInput)
    case opioid(OpioidDoseInput)
    case nicotine(NicotineDoseInput)
    case benzodiazepine(BenzodiazepineDoseInput)
    case generic(GenericDoseInput)

    var displayDescription: String {
        switch self {
        case .alcohol(let input): return input.displayDescription
        case .cannabis(let input): return input.displayDescription
        case .thcEdible(let input): return input.displayDescription
        case .thcSmoked(let input): return input.displayDescription
        case .thcConcentrate(let input): return input.displayDescription
        case .mdma(let input): return input.displayDescription
        case .cocaine(let input): return input.displayDescription
        case .ketamine(let input): return input.displayDescription
        case .psychedelics(let input): return input.displayDescription
        case .lsd(let input): return input.displayDescription
        case .mushroom(let input): return input.displayDescription
        case .dmt(let input): return input.displayDescription
        case .psychedelicMg(let input): return input.displayDescription
        case .ayahuasca(let input): return input.displayDescription
        case .salvia(let input): return input.displayDescription
        case .dxm(let input): return input.displayDescription
        case .nitrousOxide(let input): return input.displayDescription
        case .poppers(let input): return input.displayDescription
        case .stimulant(let input): return input.displayDescription
        case .opioid(let input): return input.displayDescription
        case .nicotine(let input): return input.displayDescription
        case .benzodiazepine(let input): return input.displayDescription
        case .generic(let input): return input.displayDescription
        }
    }

    var standardUnits: Double {
        switch self {
        case .alcohol(let input): return input.totalStandardUnits
        case .cannabis(let input): return input.totalStandardUnits
        case .thcEdible(let input): return input.totalStandardUnits
        case .thcSmoked(let input): return input.totalStandardUnits
        case .thcConcentrate(let input): return input.totalStandardUnits
        case .mdma(let input): return input.totalStandardUnits
        case .cocaine(let input): return input.totalStandardUnits
        case .ketamine(let input): return input.totalStandardUnits
        case .psychedelics(let input): return input.totalStandardUnits
        case .lsd(let input): return input.totalStandardUnits
        case .mushroom(let input): return input.totalStandardUnits
        case .dmt(let input): return input.totalStandardUnits
        case .psychedelicMg(let input): return input.totalStandardUnits
        case .ayahuasca(let input): return input.totalStandardUnits
        case .salvia(let input): return input.totalStandardUnits
        case .dxm(let input): return input.totalStandardUnits
        case .nitrousOxide(let input): return input.totalStandardUnits
        case .poppers(let input): return input.totalStandardUnits
        case .stimulant(let input): return input.totalStandardUnits
        case .opioid(let input): return input.totalStandardUnits
        case .nicotine(let input): return input.totalStandardUnits
        case .benzodiazepine(let input): return input.totalStandardUnits
        case .generic(let input): return input.totalStandardUnits
        }
    }

    // MARK: - Substance-Specific Input Assignment

    static func defaultInput(for substance: Substance) -> SubstanceSpecificDose {
        let id = substance.id

        // Cannabinoids - route-specific inputs
        if id == SubstanceIDs.thcEdible {
            return .thcEdible(THCEdibleDoseInput())
        }
        if id == SubstanceIDs.thcSmoked {
            return .thcSmoked(THCSmokedDoseInput())
        }
        if id == SubstanceIDs.thcConcentrates {
            return .thcConcentrate(THCConcentrateDoseInput())
        }
        if id == SubstanceIDs.hashish {
            return .thcSmoked(THCSmokedDoseInput())
        }
        if id == SubstanceIDs.cbd {
            return .thcEdible(THCEdibleDoseInput())
        }
        if id == SubstanceIDs.syntheticCannabinoids {
            return .thcSmoked(THCSmokedDoseInput())
        }

        // Psychedelics - substance-specific inputs
        if id == SubstanceIDs.lsd || id == SubstanceIDs.microdoseLSD {
            return .lsd(LSDDoseInput())
        }
        if id == SubstanceIDs.psilocybin || id == SubstanceIDs.microdosePsilocybin {
            return .mushroom(MushroomDoseInput())
        }
        if id == SubstanceIDs.dmt {
            return .dmt(DMTDoseInput())
        }
        if id == SubstanceIDs.ayahuasca {
            return .ayahuasca(AyahuascaDoseInput())
        }
        if id == SubstanceIDs.mescaline {
            return .psychedelicMg(PsychedelicMgDoseInput(substanceName: "Mescaline", defaultMg: 200))
        }
        if id == SubstanceIDs.twoCB {
            return .psychedelicMg(PsychedelicMgDoseInput(substanceName: "2C-B", defaultMg: 20))
        }
        if id == SubstanceIDs.twoCE {
            return .psychedelicMg(PsychedelicMgDoseInput(substanceName: "2C-E", defaultMg: 15))
        }
        if id == SubstanceIDs.nbome {
            return .psychedelicMg(PsychedelicMgDoseInput(substanceName: "NBOMe", defaultMg: 0.5))
        }
        if id == SubstanceIDs.dox {
            return .psychedelicMg(PsychedelicMgDoseInput(substanceName: "DOx", defaultMg: 2.5))
        }
        if id == SubstanceIDs.salviaDivinorum {
            return .salvia(SalviaDoseInput())
        }

        // Dissociatives - substance-specific inputs
        if id == SubstanceIDs.ketamine || id == SubstanceIDs.mxe {
            return .ketamine(KetamineDoseInput())
        }
        if id == SubstanceIDs.dxm {
            return .dxm(DXMDoseInput())
        }
        if id == SubstanceIDs.nitrousOxide {
            return .nitrousOxide(NitrousOxideDoseInput())
        }
        if id == SubstanceIDs.pcp {
            return .psychedelicMg(PsychedelicMgDoseInput(substanceName: "PCP", defaultMg: 5))
        }

        // Inhalants
        if id == SubstanceIDs.amylNitrite {
            return .poppers(PoppersDoseInput())
        }

        // Stimulants - specific handling
        if id == SubstanceIDs.cocaine {
            return .cocaine(CocaineDoseInput())
        }
        if id == SubstanceIDs.crackCocaine {
            var input = CocaineDoseInput()
            input.method = .smoked
            return .cocaine(input)
        }
        if id == SubstanceIDs.mdma {
            return .mdma(MDMADoseInput())
        }

        // Empathogens
        if id == SubstanceIDs.mda {
            return .mdma(MDMADoseInput())
        }
        if id == SubstanceIDs.sixApb {
            return .mdma(MDMADoseInput())
        }

        // Opioids - specific handling (pre-select the correct type)
        if id == SubstanceIDs.heroin {
            return .opioid(OpioidDoseInput(type: .heroin))
        }
        if id == SubstanceIDs.oxycodone {
            return .opioid(OpioidDoseInput(type: .oxycodone))
        }
        if id == SubstanceIDs.fentanyl {
            return .opioid(OpioidDoseInput(type: .fentanyl))
        }
        if id == SubstanceIDs.codeine {
            return .opioid(OpioidDoseInput(type: .codeine))
        }
        if id == SubstanceIDs.tramadol {
            return .opioid(OpioidDoseInput(type: .tramadol))
        }
        if id == SubstanceIDs.morphine {
            return .opioid(OpioidDoseInput(type: .morphine))
        }
        if id == SubstanceIDs.hydrocodone {
            return .opioid(OpioidDoseInput(type: .hydrocodone))
        }

        // Benzodiazepines - specific handling (pre-select the correct type)
        if id == SubstanceIDs.alprazolam {
            return .benzodiazepine(BenzodiazepineDoseInput(type: .alprazolam))
        }
        if id == SubstanceIDs.diazepam {
            return .benzodiazepine(BenzodiazepineDoseInput(type: .diazepam))
        }
        if id == SubstanceIDs.clonazepam {
            return .benzodiazepine(BenzodiazepineDoseInput(type: .clonazepam))
        }
        if id == SubstanceIDs.lorazepam {
            return .benzodiazepine(BenzodiazepineDoseInput(type: .lorazepam))
        }

        // Stimulants - specific handling (pre-select the correct type)
        if id == SubstanceIDs.adderall {
            return .stimulant(StimulantDoseInput(type: .adderall))
        }
        if id == SubstanceIDs.methamphetamine {
            return .stimulant(StimulantDoseInput(type: .methamphetamine))
        }
        if id == SubstanceIDs.amphetamine {
            return .stimulant(StimulantDoseInput(type: .amphetamineSulfate))
        }

        // Nicotine - specific handling
        if id == SubstanceIDs.cigarettes || id == SubstanceIDs.cigars || id == SubstanceIDs.chewingTobacco {
            return .nicotine(NicotineDoseInput(method: .cigarettes))
        }
        if id == SubstanceIDs.vapeNicotine {
            return .nicotine(NicotineDoseInput(method: .vape))
        }
        if id == SubstanceIDs.nicotinePouches {
            return .nicotine(NicotineDoseInput(method: .pouches))
        }

        // Fall back to category-based defaults
        return defaultInput(for: substance.category)
    }

    static func defaultInput(for category: SubstanceCategory) -> SubstanceSpecificDose {
        switch category {
        case .alcohol:
            return .alcohol(AlcoholDoseInput())
        case .cannabinoid:
            return .cannabis(CannabisDoseInput())
        case .empathogen:
            return .mdma(MDMADoseInput())
        case .stimulant:
            return .stimulant(StimulantDoseInput())
        case .opioid:
            return .opioid(OpioidDoseInput())
        case .benzodiazepine:
            return .benzodiazepine(BenzodiazepineDoseInput())
        case .psychedelic:
            return .psychedelics(PsychedelicsDoseInput())
        case .dissociative:
            return .ketamine(KetamineDoseInput())
        default:
            return .generic(GenericDoseInput())
        }
    }
}

struct GenericDoseInput: SubstanceDoseInput {
    var amount: Double
    var unit: DoseUnit

    var substanceCategory: SubstanceCategory { .prescription }

    var totalStandardUnits: Double {
        return amount
    }

    var displayDescription: String {
        if amount == floor(amount) {
            return "\(Int(amount)) \(unit.abbreviation)"
        }
        return String(format: "%.1f %@", amount, unit.abbreviation)
    }

    init() {
        self.amount = 0
        self.unit = .milligrams
    }
}
