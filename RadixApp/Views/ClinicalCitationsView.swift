import SwiftUI

// MARK: - Peer-Reviewed Clinical Citations & Evidence Repository
// Satisfies Apple App Store Review Guideline 1.4.1 (Medical Information Citations & Source Links)

public struct ClinicalCitation: Identifiable, Hashable {
    public let id: String
    public let category: String
    public let shortLabel: String
    public let title: String
    public let authors: String
    public let journal: String
    public let year: String
    public let pmid: String
    public let urlString: String
    
    public var url: URL? { URL(string: urlString) }
}

public enum ClinicalCitationsCatalog {
    public static let btfTBI = ClinicalCitation(
        id: "btf_tbi_4th",
        category: "Traumatic Brain Injury & ICP",
        shortLabel: "BTF Severe TBI Guidelines (4th Ed.)",
        title: "Guidelines for the Management of Severe Traumatic Brain Injury, Fourth Edition",
        authors: "Carney N, Totten AM, O'Reilly C, Ullman JS, Hawryluk GWJ, Bell MJ, et al.",
        journal: "Neurosurgery 80(1):6-15",
        year: "2017",
        pmid: "27654000",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/27654000/"
    )
    
    public static let btfSurgicalTBI = ClinicalCitation(
        id: "btf_surgical_tbi",
        category: "Traumatic Brain Injury & ICP",
        shortLabel: "BTF Surgical Management of TBI (EDH/SDH/ICH)",
        title: "Surgical Management of Traumatic Brain Injury (Epidural, Subdural, Parenchymal & Posterior Fossa Mass Lesions)",
        authors: "Bullock MR, Chesnut R, Ghajar J, Gordon D, Hartl R, Newell DW, et al.",
        journal: "Neurosurgery 58(3 Suppl):S2-1-S2-62",
        year: "2006",
        pmid: "16540746",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/16540746/"
    )
    
    public static let hemphillICH = ClinicalCitation(
        id: "hemphill_ich",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "Hemphill ICH Score",
        title: "The ICH Score: A Simple, Reliable Grading Scale for Intracerebral Hemorrhage",
        authors: "Hemphill JC 3rd, Bonovich DC, Besmertis L, Manley GT, Johnston SC",
        journal: "Stroke 32(4):891-897",
        year: "2001",
        pmid: "11283388",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/11283388/"
    )
    
    public static let ahaICH = ClinicalCitation(
        id: "aha_ich_2022",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "AHA/ASA Spontaneous ICH Guideline",
        title: "2022 Guideline for the Management of Patients With Spontaneous Intracerebral Hemorrhage",
        authors: "Greenberg SM, Ziai WC, Cordonnier C, Dowlatshahi D, Francis B, Goldstein JN, et al.",
        journal: "Stroke 53(7):e282-e361",
        year: "2022",
        pmid: "35579034",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/35579034/"
    )
    
    public static let huntHess = ClinicalCitation(
        id: "hunt_hess",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "Hunt & Hess SAH Scale",
        title: "Surgical Risk as Related to Time of Intervention in the Repair of Intracranial Aneurysms",
        authors: "Hunt WE, Hess RM",
        journal: "J Neurosurg 28(1):14-20",
        year: "1968",
        pmid: "5635959",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/5635959/"
    )
    
    public static let wfnsSAH = ClinicalCitation(
        id: "wfns_sah",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "WFNS SAH Grading Scale",
        title: "A Universal Subarachnoid Hemorrhage Scale: Report of a Committee of the World Federation of Neurosurgical Societies",
        authors: "Teasdale GM, Drake CG, Hunt W, Kassell N, Sano K, Pertuiset B, De Villiers JC",
        journal: "J Neurol Neurosurg Psychiatry 51(11):1457",
        year: "1988",
        pmid: "3236027",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/3236027/"
    )
    
    public static let modifiedFisher = ClinicalCitation(
        id: "modified_fisher",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "Claassen Modified Fisher Scale",
        title: "Effect of Cisternal and Ventricular Blood on Risk of Delayed Cerebral Ischemia After Subarachnoid Hemorrhage",
        authors: "Claassen J, Bernardini GL, Kreiter K, Bates J, Du YE, Copeland D, et al.",
        journal: "Stroke 32(9):2012-2020",
        year: "2001",
        pmid: "11546890",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/11546890/"
    )
    
    public static let ahaSAH = ClinicalCitation(
        id: "aha_sah_2023",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "AHA/ASA Aneurysmal SAH Guideline",
        title: "2023 Guideline for the Management of Patients With Aneurysmal Subarachnoid Hemorrhage",
        authors: "Hoh BL, Ko NU, Amin-Hanjani S, Chou SH, Cruz-Flores S, Dangayach NS, et al.",
        journal: "Stroke 54(7):e314-e370",
        year: "2023",
        pmid: "37212182",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/37212182/"
    )
    
    public static let spetzlerMartin = ClinicalCitation(
        id: "spetzler_martin",
        category: "Cerebrovascular & Hemorrhage",
        shortLabel: "Spetzler-Martin AVM Grading",
        title: "A Proposed Grading System for Arteriovenous Malformations",
        authors: "Spetzler RF, Martin NA",
        journal: "J Neurosurg 65(4):476-483",
        year: "1986",
        pmid: "3760956",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/3760956/"
    )
    
    public static let vaccaroTLICS = ClinicalCitation(
        id: "vaccaro_tlics",
        category: "Spine Trauma & Oncology",
        shortLabel: "Vaccaro TLICS Score",
        title: "A New Classification of Thoracolumbar Injuries: The Importance of Injury Morphology, the Integrity of the Posterior Ligamentous Complex, and Neurologic Status",
        authors: "Vaccaro AR, Lehman RA Jr, Hurlbert RJ, Anderson PA, Harris M, Hedlund R, et al.",
        journal: "Spine 30(20):2325-2333",
        year: "2005",
        pmid: "16227897",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/16227897/"
    )
    
    public static let vaccaroSLIC = ClinicalCitation(
        id: "vaccaro_slic",
        category: "Spine Trauma & Oncology",
        shortLabel: "Vaccaro SLIC Score",
        title: "The Subaxial Cervical Spine Injury Classification System: A Novel Approach to Recognize the Importance of Morphology, Neurology, and Integrity of the Disco-Ligamentous Complex",
        authors: "Vaccaro AR, Hulbert RJ, Patel AA, Fisher C, Dvorak M, Lehman RA Jr, et al.",
        journal: "Spine 32(21):2365-2374",
        year: "2007",
        pmid: "17906580",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/17906580/"
    )
    
    public static let fisherSINS = ClinicalCitation(
        id: "fisher_sins",
        category: "Spine Trauma & Oncology",
        shortLabel: "Fisher SINS Score",
        title: "A Novel Classification System for Spinal Instability in Neoplastic Disease: An Evidence-Based Approach and Expert Consensus From the Spine Oncology Study Group",
        authors: "Fisher CG, DiPaola CP, Ryken TC, Bilsky MH, Shaffrey CI, Berven SH, et al.",
        journal: "Spine 35(22):E1221-E1229",
        year: "2010",
        pmid: "20562730",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/20562730/"
    )
    
    public static let aansSpine = ClinicalCitation(
        id: "aans_spine",
        category: "Spine Trauma & Oncology",
        shortLabel: "AANS/CNS Acute Cervical Spine Guidelines",
        title: "Guidelines for the Management of Acute Cervical Spine and Spinal Cord Injuries: 2013 Update",
        authors: "Walters BC, Hadley MN, Hurlbert RJ, Aarabi B, Dhall SS, Gelb DE, et al.",
        journal: "Neurosurgery 60(Suppl 1):82-91",
        year: "2013",
        pmid: "23839357",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/23839357/"
    )
    
    public static let ncsOsmotherapy = ClinicalCitation(
        id: "ncs_osmotherapy",
        category: "Neurocritical Care & Procedures",
        shortLabel: "NCS Cerebral Edema & Osmotherapy Guidelines",
        title: "Guidelines for the Acute Treatment of Cerebral Edema in Neurocritical Care Patients",
        authors: "Cook AM, Morgan Jones G, Hawryluk GWJ, Mailloux P, McLaughlin D, Papangelou A, et al.",
        journal: "Neurocrit Care 32(3):647-666",
        year: "2020",
        pmid: "32227294",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/32227294/"
    )
    
    public static let ncsReversal = ClinicalCitation(
        id: "ncs_reversal",
        category: "Neurocritical Care & Procedures",
        shortLabel: "NCS/SCCM Antithrombotic Reversal Guideline",
        title: "Guideline for Reversal of Antithrombotics in Intracranial Hemorrhage",
        authors: "Frontera JA, Lewin JJ 3rd, Rabinstein AA, Aisiku IP, Alexandrov AW, Cook AM, et al.",
        journal: "Neurocrit Care 24(1):6-46",
        year: "2016",
        pmid: "26714677",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/26714677/"
    )
    
    public static let ncsEVD = ClinicalCitation(
        id: "ncs_evd",
        category: "Neurocritical Care & Procedures",
        shortLabel: "NCS EVD Insertion & Management Consensus",
        title: "The Insertion and Management of External Ventricular Drains: An Evidence-Based Consensus Statement",
        authors: "Fried HI, Nathan BR, Rowe AS, Zabramski JM, Andaluz N, Bhimraj A, et al.",
        journal: "Neurocrit Care 24(1):61-81",
        year: "2016",
        pmid: "26738503",
        urlString: "https://pubmed.ncbi.nlm.nih.gov/26738503/"
    )
    
    public static let all: [ClinicalCitation] = [
        btfTBI, btfSurgicalTBI,
        hemphillICH, ahaICH, huntHess, wfnsSAH, modifiedFisher, ahaSAH, spetzlerMartin,
        vaccaroTLICS, vaccaroSLIC, fisherSINS, aansSpine,
        ncsOsmotherapy, ncsReversal, ncsEVD
    ]
    
    public static func citations(forCalculator id: String) -> [ClinicalCitation] {
        switch id {
        case "cpp": return [btfTBI, ncsOsmotherapy]
        case "ich": return [hemphillICH, ahaICH]
        case "sah": return [huntHess, wfnsSAH, modifiedFisher, ahaSAH]
        case "avm": return [spetzlerMartin]
        case "tlics": return [vaccaroTLICS]
        case "slic": return [vaccaroSLIC, aansSpine]
        case "sins": return [fisherSINS]
        case "osmo": return [ncsOsmotherapy, btfTBI]
        default: return [btfTBI]
        }
    }
}

// MARK: - Inline Citation Card (Embedded directly in Calculators, Crisis, ER Consults & Bedside)
public struct InlineCitationCard: View {
    public let citations: [ClinicalCitation]
    public var lightSurface: Bool = false
    @State private var isShowingAllCitations = false
    
    public init(citations: [ClinicalCitation], lightSurface: Bool = false) {
        self.citations = citations
        self.lightSurface = lightSurface
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "book.closed.fill")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(lightSurface ? Color.indigo : ObsidianTheme.neonCyan)
                    Text("PEER-REVIEWED SOURCES & CITATIONS")
                        .font(.system(size: 10, weight: .black))
                        .tracking(1.2)
                        .foregroundColor(lightSurface ? Color.indigo : ObsidianTheme.neonCyan)
                }
                Spacer()
                Button(action: {
                    isShowingAllCitations = true
                }) {
                    Text("All 16 Sources")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(lightSurface ? Color.indigo : ObsidianTheme.neonCyan)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background((lightSurface ? Color.indigo : ObsidianTheme.neonCyan).opacity(0.14))
                        .clipShape(Capsule())
                }
            }
            
            ForEach(citations) { citation in
                VStack(alignment: .leading, spacing: 4) {
                    Text(citation.shortLabel)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(lightSurface ? Color(red: 0.1, green: 0.12, blue: 0.18) : ObsidianTheme.textPrimary)
                    
                    Text("\(citation.authors) \(citation.journal) (\(citation.year)). PMID: \(citation.pmid)")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(lightSurface ? Color.secondary : ObsidianTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    if let url = citation.url {
                        Link(destination: url) {
                            HStack(spacing: 4) {
                                Image(systemName: "arrow.up.right.square.fill")
                                    .font(.system(size: 10))
                                Text("View PubMed Source (PMID \(citation.pmid))")
                                    .font(.system(size: 10, weight: .bold))
                            }
                            .foregroundColor(lightSurface ? Color.blue : ObsidianTheme.neonCyan)
                        }
                        .padding(.top, 2)
                    }
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(lightSurface ? Color.black.opacity(0.04) : Color.white.opacity(0.04))
                .cornerRadius(10)
            }
        }
        .padding(14)
        .background(lightSurface ? Color.white : ObsidianTheme.surfaceGlass)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(lightSurface ? Color.indigo.opacity(0.18) : ObsidianTheme.neonCyan.opacity(0.25), lineWidth: 1)
        )
        .sheet(isPresented: $isShowingAllCitations) {
            ClinicalCitationsSheet()
        }
    }
}

// MARK: - Full Clinical Citations & Medical Disclaimer Sheet
public struct ClinicalCitationsSheet: View {
    @Environment(\.dismiss) var dismiss
    
    private let categories = [
        "Traumatic Brain Injury & ICP",
        "Cerebrovascular & Hemorrhage",
        "Spine Trauma & Oncology",
        "Neurocritical Care & Procedures"
    ]
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    // Header Disclaimer
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 20))
                                .foregroundColor(ObsidianTheme.neonCyan)
                            Text("Evidence-Based Clinical Sources")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(ObsidianTheme.textPrimary)
                        }
                        Text("All calculations, operative thresholds, emergency protocols, and dosing formulas in NeuroCall are derived from peer-reviewed medical literature and society guidelines listed below. Tap any citation to open the primary PubMed source.")
                            .font(.system(size: 12))
                            .foregroundColor(ObsidianTheme.textSecondary)
                        Text("Clinical Reference Disclaimer: NeuroCall is an educational and bedside reference aid for healthcare professionals and does not replace independent clinical judgment or institutional protocols.")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(ObsidianTheme.neonAmber)
                            .padding(.top, 2)
                    }
                    .padding(14)
                    .background(ObsidianTheme.surfaceGlass)
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.neonCyan.opacity(0.3), lineWidth: 1))
                    
                    ForEach(categories, id: \.self) { category in
                        VStack(alignment: .leading, spacing: 10) {
                            Text(category.uppercased())
                                .font(.system(size: 11, weight: .black))
                                .tracking(1.4)
                                .foregroundColor(ObsidianTheme.neonCyan)
                                .padding(.top, 4)
                            
                            ForEach(ClinicalCitationsCatalog.all.filter { $0.category == category }) { item in
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(item.shortLabel)
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(ObsidianTheme.textPrimary)
                                    Text(item.title)
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(ObsidianTheme.textSecondary)
                                    Text("\(item.authors) • \(item.journal) (\(item.year))")
                                        .font(.system(size: 10))
                                        .foregroundColor(ObsidianTheme.textTertiary)
                                    
                                    if let url = item.url {
                                        Link(destination: url) {
                                            HStack(spacing: 5) {
                                                Image(systemName: "link")
                                                    .font(.system(size: 10, weight: .bold))
                                                Text("PubMed PMID \(item.pmid)")
                                                    .font(.system(size: 11, weight: .bold))
                                                Image(systemName: "arrow.up.right")
                                                    .font(.system(size: 9, weight: .bold))
                                            }
                                            .foregroundColor(ObsidianTheme.neonCyan)
                                            .padding(.top, 2)
                                        }
                                    }
                                }
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(ObsidianTheme.surfaceGlass)
                                .cornerRadius(12)
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
                            }
                        }
                    }
                }
                .padding()
            }
            .background(ObsidianTheme.surfaceVoid)
            .navigationTitle("Clinical Sources & Citations")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(ObsidianTheme.neonCyan)
                }
            }
        }
    }
}
