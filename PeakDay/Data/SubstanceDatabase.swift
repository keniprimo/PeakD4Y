import Foundation

// MARK: - Substance Database

final class SubstanceDatabase {
    static let shared = SubstanceDatabase()

    private(set) var substances: [Substance] = []
    private var substancesByID: [UUID: Substance] = [:]

    private init() {
        loadAllSubstances()
        buildIndex()
    }

    private func buildIndex() {
        substancesByID = Dictionary(uniqueKeysWithValues: substances.map { ($0.id, $0) })
    }

    func substance(byID id: UUID) -> Substance? {
        substancesByID[id]
    }

    func substances(inCategory category: SubstanceCategory) -> [Substance] {
        substances.filter { $0.category == category }
    }

    func search(query: String) -> [Substance] {
        let lowercased = query.lowercased()
        return substances.filter { substance in
            substance.allNames.contains { $0.lowercased().contains(lowercased) }
        }
    }

    private func loadAllSubstances() {
        substances = []
        substances.append(contentsOf: alcoholSubstances)
        substances.append(contentsOf: cannabinoidSubstances)
        substances.append(contentsOf: stimulantSubstances)
        substances.append(contentsOf: empathogenSubstances)
        substances.append(contentsOf: opioidSubstances)
        substances.append(contentsOf: benzodiazepineSubstances)
        substances.append(contentsOf: depressantSubstances)
        substances.append(contentsOf: psychedelicSubstances)
        substances.append(contentsOf: dissociativeSubstances)
        substances.append(contentsOf: inhalantSubstances)
        substances.append(contentsOf: nootropicSubstances)
        substances.append(contentsOf: prescriptionMisuseSubstances)
        substances.append(contentsOf: nicotineSubstances)
        substances.append(contentsOf: otherSubstances)
    }
}

// MARK: - Substance IDs (for interaction matrix)

struct SubstanceIDs {
    // Alcohol
    static let ethanol = UUID(uuidString: "00000001-0001-0001-0001-000000000001")!

    // Cannabinoids
    static let thcSmoked = UUID(uuidString: "00000002-0001-0001-0001-000000000001")!
    static let thcEdible = UUID(uuidString: "00000002-0002-0001-0001-000000000001")!
    static let cbd = UUID(uuidString: "00000002-0003-0001-0001-000000000001")!
    static let hashish = UUID(uuidString: "00000002-0004-0001-0001-000000000001")!
    static let syntheticCannabinoids = UUID(uuidString: "00000002-0005-0001-0001-000000000001")!
    static let thcConcentrates = UUID(uuidString: "00000002-0006-0001-0001-000000000001")!

    // Stimulants
    static let caffeine = UUID(uuidString: "00000003-0001-0001-0001-000000000001")!
    static let nicotine = UUID(uuidString: "00000003-0002-0001-0001-000000000001")!
    static let cocaine = UUID(uuidString: "00000003-0003-0001-0001-000000000001")!
    static let amphetamine = UUID(uuidString: "00000003-0004-0001-0001-000000000001")!
    static let methamphetamine = UUID(uuidString: "00000003-0005-0001-0001-000000000001")!
    static let mdma = UUID(uuidString: "00000003-0006-0001-0001-000000000001")!
    static let methylphenidate = UUID(uuidString: "00000003-0007-0001-0001-000000000001")!
    static let crackCocaine = UUID(uuidString: "00000003-0008-0001-0001-000000000001")!
    static let adderall = UUID(uuidString: "00000003-0009-0001-0001-000000000001")!
    static let modafinil = UUID(uuidString: "00000003-0010-0001-0001-000000000001")!
    static let ephedrine = UUID(uuidString: "00000003-0011-0001-0001-000000000001")!
    static let khat = UUID(uuidString: "00000003-0012-0001-0001-000000000001")!
    static let caffeineHighDose = UUID(uuidString: "00000003-0013-0001-0001-000000000001")!

    // Empathogens
    static let mda = UUID(uuidString: "00000003-0014-0001-0001-000000000001")!
    static let mdea = UUID(uuidString: "00000003-0015-0001-0001-000000000001")!
    static let sixApb = UUID(uuidString: "00000003-0016-0001-0001-000000000001")!

    // Opioids
    static let heroin = UUID(uuidString: "00000004-0001-0001-0001-000000000001")!
    static let oxycodone = UUID(uuidString: "00000004-0002-0001-0001-000000000001")!
    static let fentanyl = UUID(uuidString: "00000004-0003-0001-0001-000000000001")!
    static let codeine = UUID(uuidString: "00000004-0004-0001-0001-000000000001")!
    static let tramadol = UUID(uuidString: "00000004-0005-0001-0001-000000000001")!
    static let morphine = UUID(uuidString: "00000004-0006-0001-0001-000000000001")!
    static let hydrocodone = UUID(uuidString: "00000004-0007-0001-0001-000000000001")!
    static let kratom = UUID(uuidString: "00000004-0008-0001-0001-000000000001")!
    static let buprenorphine = UUID(uuidString: "00000004-0009-0001-0001-000000000001")!

    // Benzodiazepines
    static let alprazolam = UUID(uuidString: "00000005-0001-0001-0001-000000000001")!
    static let diazepam = UUID(uuidString: "00000005-0002-0001-0001-000000000001")!
    static let clonazepam = UUID(uuidString: "00000005-0003-0001-0001-000000000001")!
    static let lorazepam = UUID(uuidString: "00000005-0004-0001-0001-000000000001")!
    static let clonazolam = UUID(uuidString: "00000005-0005-0001-0001-000000000001")!

    // Depressants
    static let ghb = UUID(uuidString: "00000006-0001-0001-0001-000000000001")!
    static let zolpidem = UUID(uuidString: "00000006-0002-0001-0001-000000000001")!
    static let gbl = UUID(uuidString: "00000006-0003-0001-0001-000000000001")!
    static let barbiturates = UUID(uuidString: "00000006-0004-0001-0001-000000000001")!
    static let methaqualone = UUID(uuidString: "00000006-0005-0001-0001-000000000001")!

    // Psychedelics
    static let lsd = UUID(uuidString: "00000007-0001-0001-0001-000000000001")!
    static let psilocybin = UUID(uuidString: "00000007-0002-0001-0001-000000000001")!
    static let dmt = UUID(uuidString: "00000007-0003-0001-0001-000000000001")!
    static let ayahuasca = UUID(uuidString: "00000007-0004-0001-0001-000000000001")!
    static let mescaline = UUID(uuidString: "00000007-0005-0001-0001-000000000001")!
    static let twoCB = UUID(uuidString: "00000007-0006-0001-0001-000000000001")!
    static let twoCE = UUID(uuidString: "00000007-0007-0001-0001-000000000001")!
    static let dox = UUID(uuidString: "00000007-0008-0001-0001-000000000001")!
    static let salviaDivinorum = UUID(uuidString: "00000007-0009-0001-0001-000000000001")!
    static let nbome = UUID(uuidString: "00000007-0010-0001-0001-000000000001")!

    // Dissociatives
    static let ketamine = UUID(uuidString: "00000008-0001-0001-0001-000000000001")!
    static let dxm = UUID(uuidString: "00000008-0002-0001-0001-000000000001")!
    static let nitrousOxide = UUID(uuidString: "00000008-0003-0001-0001-000000000001")!
    static let pcp = UUID(uuidString: "00000008-0004-0001-0001-000000000001")!
    static let mxe = UUID(uuidString: "00000008-0005-0001-0001-000000000001")!

    // Inhalants
    static let amylNitrite = UUID(uuidString: "00000009-0001-0001-0001-000000000001")!
    static let solvents = UUID(uuidString: "00000009-0002-0001-0001-000000000001")!
    static let aerosols = UUID(uuidString: "00000009-0003-0001-0001-000000000001")!

    // Nootropics
    static let piracetam = UUID(uuidString: "00000010-0001-0001-0001-000000000001")!
    static let aniracetam = UUID(uuidString: "00000010-0002-0001-0001-000000000001")!
    static let noopept = UUID(uuidString: "00000010-0003-0001-0001-000000000001")!
    static let lionsMane = UUID(uuidString: "00000010-0004-0001-0001-000000000001")!
    static let ashwagandha = UUID(uuidString: "00000010-0005-0001-0001-000000000001")!
    static let microdoseLSD = UUID(uuidString: "00000010-0006-0001-0001-000000000001")!
    static let microdosePsilocybin = UUID(uuidString: "00000010-0007-0001-0001-000000000001")!

    // Prescription Misuse
    static let gabapentin = UUID(uuidString: "00000011-0001-0001-0001-000000000001")!
    static let pregabalin = UUID(uuidString: "00000011-0002-0001-0001-000000000001")!
    static let quetiapine = UUID(uuidString: "00000011-0003-0001-0001-000000000001")!
    static let hydroxyzine = UUID(uuidString: "00000011-0004-0001-0001-000000000001")!
    static let propranolol = UUID(uuidString: "00000011-0005-0001-0001-000000000001")!
    static let clonidine = UUID(uuidString: "00000011-0006-0001-0001-000000000001")!

    // Nicotine variants
    static let cigarettes = UUID(uuidString: "00000012-0001-0001-0001-000000000001")!
    static let vapeNicotine = UUID(uuidString: "00000012-0002-0001-0001-000000000001")!
    static let cigars = UUID(uuidString: "00000012-0003-0001-0001-000000000001")!
    static let chewingTobacco = UUID(uuidString: "00000012-0004-0001-0001-000000000001")!
    static let nicotinePouches = UUID(uuidString: "00000012-0005-0001-0001-000000000001")!
}
