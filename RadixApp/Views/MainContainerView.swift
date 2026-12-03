import SwiftUI

public struct MainContainerView: View {
    @State private var selectedTab: Int
    @State private var isShowingCitations = false
    
    public init() {
        let args = ProcessInfo.processInfo.arguments
        if let idx = args.firstIndex(of: "-initialTab"), idx + 1 < args.count, let tab = Int(args[idx + 1]) {
            _selectedTab = State(initialValue: tab)
        } else {
            _selectedTab = State(initialValue: 0)
        }
    }
    
    private var sourcesToolbarButton: some View {
        Button(action: {
            HapticManager.impact(style: .light)
            isShowingCitations = true
        }) {
            HStack(spacing: 4) {
                Image(systemName: "book.closed.fill")
                    .font(.system(size: 12, weight: .bold))
                Text("Sources")
                    .font(.system(size: 12, weight: .bold))
            }
            .foregroundColor(ObsidianTheme.neonCyan)
        }
    }
    
    public var body: some View {
        TabView(selection: $selectedTab) {
            // Tab 1: 2 AM Crisis Triage & Red Flag Emergencies (Landing Page)
            NavigationStack {
                EmergencyProtocolsView()
                    .navigationTitle("2 AM Crisis")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            sourcesToolbarButton
                        }
                    }
            }
            .tabItem {
                Label("2 AM Crisis", systemImage: "cross.case.fill")
            }
            .tag(0)
            
            // Tab 2: Frontline ER Neurosurgical Consults Suite (Cranial & Spinal)
            NavigationStack {
                ERConsultsView()
                    .navigationTitle("ER Consults")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            sourcesToolbarButton
                        }
                    }
            }
            .tabItem {
                Label("ER Consults", systemImage: "stethoscope.circle.fill")
            }
            .tag(1)
            
            // Tab 3: Procedural Atlas & Bedside Hardware (Kocher's EVD, Camino Bolt, Lumbar Drain)
            NavigationStack {
                NeurosurgicalProceduresView()
                    .navigationTitle("Bedside")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            sourcesToolbarButton
                        }
                    }
            }
            .tabItem {
                Label("Bedside", systemImage: "target")
            }
            .tag(2)
            
            // Tab 4: Clinical Grading, Evidence Scores & Dosing Calculators Hub
            NavigationStack {
                NeurosurgeryCalculatorsView()
                    .navigationTitle("Calculators")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            sourcesToolbarButton
                        }
                    }
            }
            .tabItem {
                Label("Calculators", systemImage: "function")
            }
            .tag(3)
            
            // Tab 5: Surgical Anatomy & Atlas (Craniotomies, Operative Corridors, Spine Anatomy)
            NavigationStack {
                PhotorealisticSurgicalAtlasView()
                    .navigationTitle("Surgical Anatomy & Atlas")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            sourcesToolbarButton
                        }
                    }
            }
            .tabItem {
                Label("Surgical Anatomy & Atlas", systemImage: "book.pages.fill")
            }
            .tag(4)
        }
        .tint(ObsidianTheme.neonCyan)
        .onChange(of: selectedTab) { _ in
            HapticManager.impact(style: .light)
        }
        .sheet(isPresented: $isShowingCitations) {
            ClinicalCitationsSheet()
        }
    }
}
