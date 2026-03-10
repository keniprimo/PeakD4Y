import Foundation

// MARK: - Citation

struct Citation: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let authors: [String]
    let journal: String?
    let year: Int
    let pubmedID: String?
    let doi: String?
    let url: String?
    let accessDate: Date?

    init(
        id: UUID = UUID(),
        title: String,
        authors: [String] = [],
        journal: String? = nil,
        year: Int,
        pubmedID: String? = nil,
        doi: String? = nil,
        url: String? = nil,
        accessDate: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.authors = authors
        self.journal = journal
        self.year = year
        self.pubmedID = pubmedID
        self.doi = doi
        self.url = url
        self.accessDate = accessDate
    }

    var pubmedURL: URL? {
        guard let pmid = pubmedID else { return nil }
        return URL(string: "https://pubmed.ncbi.nlm.nih.gov/\(pmid)/")
    }

    var doiURL: URL? {
        guard let doi = doi else { return nil }
        return URL(string: "https://doi.org/\(doi)")
    }

    var bestURL: URL? {
        if let pubmed = pubmedURL { return pubmed }
        if let doi = doiURL { return doi }
        if let urlString = url { return URL(string: urlString) }
        return nil
    }

    var formattedCitation: String {
        var parts: [String] = []

        if !authors.isEmpty {
            let authorString = authors.count > 3
                ? "\(authors[0]) et al."
                : authors.joined(separator: ", ")
            parts.append(authorString)
        }

        parts.append("(\(year))")
        parts.append(title)

        if let journal = journal {
            parts.append(journal)
        }

        if let pmid = pubmedID {
            parts.append("PMID: \(pmid)")
        } else if let doi = doi {
            parts.append("DOI: \(doi)")
        }

        return parts.joined(separator: ". ")
    }

    var shortCitation: String {
        if let firstAuthor = authors.first {
            return "\(firstAuthor.components(separatedBy: " ").last ?? firstAuthor) et al., \(year)"
        }
        return "\(year)"
    }
}

// MARK: - Citation Type

enum CitationType: String, Codable {
    case peerReviewed = "Peer-Reviewed"
    case governmentReport = "Government Report"
    case clinicalGuideline = "Clinical Guideline"
    case metaAnalysis = "Meta-Analysis"
    case caseReport = "Case Report"
    case textbook = "Textbook"
    case drugMonograph = "Drug Monograph"
    case who = "WHO Document"
    case fda = "FDA Document"
}

// MARK: - Predefined Citations

struct Citations {

    // MARK: - General Pharmacology References

    static let goodmanGilman = Citation(
        title: "Goodman & Gilman's: The Pharmacological Basis of Therapeutics",
        authors: ["Brunton LL", "Hilal-Dandan R", "Knollmann BC"],
        journal: "McGraw-Hill Education",
        year: 2023,
        url: "https://accessmedicine.mhmedical.com/book.aspx?bookID=2189"
    )

    static let stahls = Citation(
        title: "Stahl's Essential Psychopharmacology",
        authors: ["Stahl SM"],
        journal: "Cambridge University Press",
        year: 2021,
        doi: "10.1017/9781108975292"
    )

    // MARK: - Alcohol

    static let alcoholPharmacokinetics = Citation(
        title: "Clinical Pharmacokinetics of Ethanol",
        authors: ["Holford NH"],
        journal: "Clinical Pharmacokinetics",
        year: 1987,
        pubmedID: "3319346",
        doi: "10.2165/00003088-198713060-00001"
    )

    static let alcoholMetabolismGender = Citation(
        title: "Gender differences in alcohol metabolism",
        authors: ["Frezza M", "di Padova C", "Pozzato G", "Terpin M", "Baraona E", "Lieber CS"],
        journal: "New England Journal of Medicine",
        year: 1990,
        pubmedID: "2300096",
        doi: "10.1056/NEJM199001113220205"
    )

    static let alcoholADH = Citation(
        title: "Alcohol dehydrogenase and aldehyde dehydrogenase polymorphisms and alcoholism",
        authors: ["Edenberg HJ"],
        journal: "Hepatology",
        year: 2007,
        pubmedID: "17567829",
        doi: "10.1002/hep.21424"
    )

    // MARK: - Cannabinoids

    static let thcPharmacokinetics = Citation(
        title: "Human Cannabinoid Pharmacokinetics",
        authors: ["Huestis MA"],
        journal: "Chemistry & Biodiversity",
        year: 2007,
        pubmedID: "17712814",
        doi: "10.1002/cbdv.200790152"
    )

    static let thcHalfLife = Citation(
        title: "Plasma concentrations of delta9-tetrahydrocannabinol and its metabolites",
        authors: ["Wall ME", "Sadler BM", "Brine D", "Taylor H", "Perez-Reyes M"],
        journal: "Clinical Pharmacology & Therapeutics",
        year: 1983,
        pubmedID: "6309462"
    )

    static let cbdReview = Citation(
        title: "Cannabidiol: Pharmacology and potential therapeutic role in epilepsy and other neuropsychiatric disorders",
        authors: ["Devinsky O", "Cilio MR", "Cross H", "Fernandez-Ruiz J", "French J", "Hill C"],
        journal: "Epilepsia",
        year: 2014,
        pubmedID: "24854329",
        doi: "10.1111/epi.12631"
    )

    static let syntheticCannabinoidReview = Citation(
        title: "Synthetic cannabinoids: epidemiology, pharmacodynamics, and clinical implications",
        authors: ["Castaneto MS", "Gorelick DA", "Desrosiers NA", "Hartman RL", "Pirard S", "Huestis MA"],
        journal: "Drug and Alcohol Dependence",
        year: 2014,
        pubmedID: "24985569",
        doi: "10.1016/j.drugalcdep.2014.06.017"
    )

    static let syntheticCannabinoidToxicity = Citation(
        title: "Synthetic cannabinoid-related illnesses and deaths",
        authors: ["Trecki J", "Gerona RR", "Schwartz MD"],
        journal: "New England Journal of Medicine",
        year: 2015,
        pubmedID: "26154785",
        doi: "10.1056/NEJMp1505328"
    )

    static let cannabisConcentratesReview = Citation(
        title: "High-potency cannabis and incident psychosis",
        authors: ["Di Forti M", "Quattrone D", "Freeman TP", "Tripoli G", "Gayer-Anderson C", "Quigley H"],
        journal: "The Lancet Psychiatry",
        year: 2019,
        pubmedID: "30902669",
        doi: "10.1016/S2215-0366(19)30048-3"
    )

    // MARK: - Stimulants

    static let caffeinePharmacokinetics = Citation(
        title: "Pharmacokinetics of Caffeine",
        authors: ["Arnaud MJ"],
        journal: "Progress in Drug Research",
        year: 1987,
        pubmedID: "3332537"
    )

    static let amphetaminePharmacokinetics = Citation(
        title: "Clinical pharmacokinetics of amphetamines",
        authors: ["de la Torre R", "Farré M", "Navarro M", "Pacifici R", "Zuccaro P", "Pichini S"],
        journal: "Clinical Pharmacokinetics",
        year: 2004,
        pubmedID: "15139794",
        doi: "10.2165/00003088-200443030-00001"
    )

    static let cocainePharmacokinetics = Citation(
        title: "Pharmacokinetics and Pharmacodynamics of Cocaine",
        authors: ["Cone EJ"],
        journal: "Journal of Analytical Toxicology",
        year: 1995,
        pubmedID: "8926739"
    )

    static let cocaethylene = Citation(
        title: "Cocaethylene: when cocaine and alcohol are taken together",
        authors: ["Harris DS", "Everhart ET", "Mendelson J", "Jones RT"],
        journal: "Forensic Science International",
        year: 2003,
        pubmedID: "14609493",
        doi: "10.1016/S0379-0738(03)00199-4"
    )

    static let mdmaPharmacokinetics = Citation(
        title: "Clinical pharmacology of 3,4-methylenedioxymethamphetamine (MDMA, 'ecstasy')",
        authors: ["de la Torre R", "Farré M", "Roset PN", "Pizarro N", "Abanades S", "Segura M"],
        journal: "Therapeutic Drug Monitoring",
        year: 2004,
        pubmedID: "15385835",
        doi: "10.1097/00007691-200408000-00009"
    )

    // MARK: - Opioids

    static let opioidPharmacokinetics = Citation(
        title: "Clinical pharmacokinetics of opioids",
        authors: ["Smith HS"],
        journal: "Journal of Pain Research",
        year: 2011,
        pubmedID: "21559351",
        doi: "10.2147/JPR.S12111"
    )

    static let fentanylReview = Citation(
        title: "Fentanyl Pharmacology and Pharmacokinetics",
        authors: ["Peng PW", "Sandler AN"],
        journal: "Anesthesiology",
        year: 1999,
        pubmedID: "10200399"
    )

    static let opioidBenzoInteraction = Citation(
        title: "Concurrent use of opioids and benzodiazepines: evaluation of risks",
        authors: ["Jones CM", "McAninch JK"],
        journal: "Drug and Alcohol Dependence",
        year: 2015,
        pubmedID: "26118929",
        doi: "10.1016/j.drugalcdep.2015.05.020"
    )

    // MARK: - Benzodiazepines

    static let benzoPharmacokinetics = Citation(
        title: "Clinical pharmacokinetics of benzodiazepines",
        authors: ["Greenblatt DJ", "Shader RI", "Divoll M", "Harmatz JS"],
        journal: "Clinical Pharmacokinetics",
        year: 1983,
        pubmedID: "6133655"
    )

    // MARK: - Psychedelics

    static let lsdPharmacokinetics = Citation(
        title: "Pharmacokinetics and concentration-effect relationship of oral LSD in humans",
        authors: ["Dolder PC", "Schmid Y", "Haschke M", "Rentsch KM", "Liechti ME"],
        journal: "International Journal of Neuropsychopharmacology",
        year: 2015,
        pubmedID: "26311332",
        doi: "10.1093/ijnp/pyv072"
    )

    static let psilocybinPharmacokinetics = Citation(
        title: "Pharmacokinetics of psilocybin in healthy humans",
        authors: ["Brown RT", "Nicholas CR", "Cozzi NV", "Gassman MC", "Cooper KM", "Muller D"],
        journal: "Clinical Pharmacokinetics",
        year: 2017,
        pubmedID: "28353056",
        doi: "10.1007/s40262-017-0540-6"
    )

    // MARK: - Dissociatives

    static let ketaminePharmacokinetics = Citation(
        title: "Ketamine: pharmacology, effects, and use",
        authors: ["Mion G", "Villevieille T"],
        journal: "Annales Françaises d'Anesthésie et de Réanimation",
        year: 2013,
        pubmedID: "23916991",
        doi: "10.1016/j.annfar.2013.07.002"
    )

    // MARK: - Drug Interactions

    static let serotoninSyndrome = Citation(
        title: "The serotonin syndrome",
        authors: ["Boyer EW", "Shannon M"],
        journal: "New England Journal of Medicine",
        year: 2005,
        pubmedID: "15784664",
        doi: "10.1056/NEJMra041867"
    )

    static let cnsDepressionInteraction = Citation(
        title: "CNS depressant drug interactions",
        authors: ["Moxley E", "Colwell B", "Pandey RS"],
        journal: "American Family Physician",
        year: 2020,
        pubmedID: "32293842"
    )

    // MARK: - Sleep

    static let sleepArchitecture = Citation(
        title: "Why We Sleep: Unlocking the Power of Sleep and Dreams",
        authors: ["Walker MP"],
        journal: "Scribner",
        year: 2017,
        url: "https://www.simonandschuster.com/books/Why-We-Sleep/Matthew-Walker/9781501144325"
    )

    static let alcoholSleep = Citation(
        title: "Alcohol and sleep: a systematic review of clinical research",
        authors: ["Thakkar MM", "Sharma R", "Sahota P"],
        journal: "Alcohol Research: Current Reviews",
        year: 2015,
        pubmedID: "26259090"
    )

    // MARK: - FDA Documents

    static let fdaDrugInteractions = Citation(
        title: "Drug Development and Drug Interactions: Table of Substrates, Inhibitors and Inducers",
        authors: ["FDA"],
        journal: "U.S. Food and Drug Administration",
        year: 2023,
        url: "https://www.fda.gov/drugs/drug-interactions-labeling/drug-development-and-drug-interactions-table-substrates-inhibitors-and-inducers"
    )
}
