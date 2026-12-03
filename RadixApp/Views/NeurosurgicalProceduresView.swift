import SwiftUI

// MARK: - Bedside Procedural Atlas & Hardware Suite
// Synthesized from Greenberg Handbook of Neurosurgery, Ellenbogen Principles of Neurosurgery,
// and Brain Trauma Foundation (BTF) Bedside Hardware Standards.
// Designed with Apple Pro-Tier Obsidian Dark Theme, authentic high-definition anatomical schematics,
// smooth pinch-to-zoom inspection, step-by-step trajectory guidance, contraindications, and emergency troubleshooting.

public struct NeurosurgicalProceduresView: View {
    @State private var selectedProcedure = "evd"
    
    struct ProcedureItem: Identifiable {
        let id: String
        let title: String
        let subtitle: String
        let icon: String
        let accentColor: Color
    }
    
    let procedures: [ProcedureItem] = [
        ProcedureItem(id: "evd", title: "Kocher's EVD", subtitle: "Frontal Ventriculostomy", icon: "cross.fill", accentColor: ObsidianTheme.neonCyan),
        ProcedureItem(id: "camino_bolt", title: "Camino Bolt & ICP Waves", subtitle: "Parenchymal Probe & Lundberg", icon: "waveform.path.ecg", accentColor: Color.orange),
        ProcedureItem(id: "lumbar_puncture", title: "Lumbar Puncture (LP)", subtitle: "L3-L4 / L4-L5 Manometry", icon: "gauge.with.needle.fill", accentColor: Color.teal),
        ProcedureItem(id: "lumbar_drain", title: "Continuous Lumbar Drain", subtitle: "Tuohy Subarachnoid Diversion", icon: "arrow.down.to.line.compact", accentColor: Color.cyan),
        ProcedureItem(id: "art_line", title: "Radial Arterial Line", subtitle: "Modified Seldinger Cannulation", icon: "heart.pulse.fill", accentColor: Color.red),
        ProcedureItem(id: "cvc_line", title: "Ultrasound IJV CVC", subtitle: "Sedillot's Triangle Access", icon: "point.topleft.down.to.point.bottomright.curvepath.fill", accentColor: Color.purple)
    ]
    
    public init() {}
    
    private func selectAdjacent(direction: Int) {
        guard let idx = procedures.firstIndex(where: { $0.id == selectedProcedure }) else { return }
        let nextIdx = (idx + direction + procedures.count) % procedures.count
        HapticManager.impact(style: .light)
        withAnimation(.easeInOut(duration: 0.22)) {
            selectedProcedure = procedures[nextIdx].id
        }
    }
    
    public var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Header
                headerView
                
                // Horizontal Procedure Selector Pills
                procedureSelectorBar
                
                // Quick Prev / Next Procedure Stepper Bar
                procedureNavBar
                
                // Active Procedure Detail Card (Swipe left/right anywhere on card)
                Group {
                    switch selectedProcedure {
                    case "evd":
                        EVDDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    case "camino_bolt":
                        CaminoBoltDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    case "lumbar_puncture":
                        LumbarPunctureDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    case "lumbar_drain":
                        LumbarDrainDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    case "art_line":
                        RadialArterialLineDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    case "cvc_line":
                        InternalJugularCVCDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    default:
                        EVDDetailCard(onSwipeNext: { selectAdjacent(direction: 1) }, onSwipePrevious: { selectAdjacent(direction: -1) })
                    }
                }
                .contentShape(Rectangle())
                .simultaneousGesture(
                    DragGesture(minimumDistance: 24)
                        .onEnded { value in
                            let dx = value.translation.width
                            let dy = value.translation.height
                            if abs(dx) > 36 && abs(dx) > abs(dy) * 1.4 {
                                if dx < 0 {
                                    selectAdjacent(direction: 1)
                                } else {
                                    selectAdjacent(direction: -1)
                                }
                            }
                        }
                )
                
                // Peer-Reviewed Clinical Citations (Guideline 1.4.1)
                InlineCitationCard(
                    citations: [
                        ClinicalCitationsCatalog.ncsEVD,
                        ClinicalCitationsCatalog.btfTBI
                    ]
                )
                .padding(.horizontal)
                
                Spacer(minLength: 32)
            }
            .padding(.top, 8)
        }
        .background(ObsidianTheme.surfaceVoid)
    }
    
    // MARK: - Header
    private var headerView: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 6) {
                Circle().fill(ObsidianTheme.neonCyan).frame(width: 8, height: 8)
                Text("BEDSIDE PROCEDURAL ATLAS & HARDWARE")
                    .font(.system(size: 10, weight: .black))
                    .tracking(1.8)
                    .foregroundColor(ObsidianTheme.neonCyan)
            }
            Text("Frontline Neurosurgical Procedures")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(ObsidianTheme.textPrimary)
            Text("High-definition anatomical schematics, trajectory rules, transducer leveling, and emergency troubleshooting.")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(ObsidianTheme.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal)
    }
    
    // MARK: - Selector Bar
    private var procedureSelectorBar: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(procedures) { proc in
                        Button(action: {
                            HapticManager.impact(style: .light)
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedProcedure = proc.id
                            }
                        }) {
                            HStack(spacing: 6) {
                                Image(systemName: proc.icon)
                                    .font(.system(size: 11, weight: .bold))
                                Text(proc.title)
                                    .font(.system(size: 11, weight: .bold))
                            }
                            .padding(.vertical, 8)
                            .padding(.horizontal, 12)
                            .background(selectedProcedure == proc.id ? proc.accentColor : ObsidianTheme.surfaceGlass)
                            .foregroundColor(selectedProcedure == proc.id ? (proc.accentColor == ObsidianTheme.neonCyan ? .black : .white) : ObsidianTheme.textSecondary)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(selectedProcedure == proc.id ? proc.accentColor : ObsidianTheme.borderSubtle, lineWidth: 1)
                            )
                        }
                        .id(proc.id)
                    }
                }
                .padding(.horizontal)
            }
            .onChange(of: selectedProcedure) { newId in
                withAnimation(.easeInOut(duration: 0.2)) {
                    proxy.scrollTo(newId, anchor: .center)
                }
            }
        }
    }
    
    // MARK: - Quick Prev / Next Stepper Bar
    private var procedureNavBar: some View {
        let currentIdx = (procedures.firstIndex(where: { $0.id == selectedProcedure }) ?? 0) + 1
        return HStack(spacing: 10) {
            Button(action: { selectAdjacent(direction: -1) }) {
                HStack(spacing: 4) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 11, weight: .black))
                    Text("PREV")
                        .font(.system(size: 10, weight: .black))
                }
                .foregroundColor(ObsidianTheme.neonCyan)
                .frame(maxWidth: .infinity)
                .frame(height: 36)
                .background(ObsidianTheme.surfaceElevated)
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(ObsidianTheme.neonCyan.opacity(0.35), lineWidth: 1))
            }
            
            Text("PROCEDURE \(currentIdx) OF \(procedures.count)")
                .font(.system(size: 10, weight: .black, design: .monospaced))
                .foregroundColor(ObsidianTheme.textSecondary)
                .frame(width: 130)
            
            Button(action: { selectAdjacent(direction: 1) }) {
                HStack(spacing: 4) {
                    Text("NEXT")
                        .font(.system(size: 10, weight: .black))
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11, weight: .black))
                }
                .foregroundColor(ObsidianTheme.neonCyan)
                .frame(maxWidth: .infinity)
                .frame(height: 36)
                .background(ObsidianTheme.surfaceElevated)
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(ObsidianTheme.neonCyan.opacity(0.35), lineWidth: 1))
            }
        }
        .padding(.horizontal)
    }
}

// MARK: - 1. EVD Kocher's Point Card
struct EVDDetailCard: View {
    var onSwipeNext: (() -> Void)? = nil
    var onSwipePrevious: (() -> Void)? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // High-Definition Schematic with Pinch-to-Zoom
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "hand.draw.fill")
                        .foregroundColor(ObsidianTheme.neonCyan)
                        .font(.system(size: 10))
                    Text("KOCHER'S POINT VENTRICULOSTOMY TRAJECTORY")
                        .font(.system(size: 10, weight: .heavy, design: .monospaced))
                        .foregroundColor(ObsidianTheme.neonCyan)
                    Spacer()
                    Text("Pinch to Zoom (1x - 5x)")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ObsidianTheme.textMuted)
                }
                .padding(.horizontal, 4)
                
                ZoomablePlateImageView(imageName: "plate_bedside_evd", contentHeight: 250, onSwipeNext: onSwipeNext, onSwipePrevious: onSwipePrevious, panelLabel: "Kocher's EVD")
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            }
            .padding(.horizontal)
            
            // Golden Trajectory Rules
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "compass.drawing")
                        .foregroundColor(ObsidianTheme.neonCyan)
                    Text("THE 3 GOLDEN TRAJECTORY RULES")
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(ObsidianTheme.neonCyan)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    TrajectoryStepRow(number: "1", title: "Burr Hole Entry", detail: "**1 cm anterior to coronal suture**, **2.5 - 3.0 cm lateral to sagittal midline** (mid-pupillary line).")
                    TrajectoryStepRow(number: "2", title: "Coronal Plane Target", detail: "Aimed strictly toward the **Ipsilateral Medial Canthus** (inner eye corner).")
                    TrajectoryStepRow(number: "3", title: "Sagittal Plane Target", detail: "Perpendicular to skull curvature, aimed toward the **External Auditory Meatus (Tragus)**.")
                    TrajectoryStepRow(number: "4", title: "Depth Warning Limit", detail: "CSF flash typically at **4.5 - 5.0 cm** (Foramen of Monro). **NEVER advance beyond 6.0 cm** from outer skull cortex!")
                }
            }
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
            
            // Leveling & Troubleshooting
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.yellow)
                    Text("TRANSDUCER LEVELING & TROUBLESHOOTING")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.yellow)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("• **Zero Reference Point:** Level transducer chamber to the **External Auditory Meatus (Tragus)** (Foramen of Monro proxy).")
                        .font(.system(size: 11))
                        .foregroundColor(ObsidianTheme.textPrimary)
                    Text("• **Dampened Waveform / No Flow:** 1) Briefly lower drip chamber below head; 2) Confirm stopcock positions; 3) Check tubing for air or blood clots; 4) Flush **ONLY AWAY FROM HEAD**; **NEVER flush forcefully toward brain parenchyma!**")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(Color.red.opacity(0.9))
                }
            }
            .padding()
            .background(Color.yellow.opacity(0.06))
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.yellow.opacity(0.3), lineWidth: 1))
            .padding(.horizontal)
        }
    }
}

// MARK: - 2. Camino Bolt & ICP Waveforms Card
struct CaminoBoltDetailCard: View {
    var onSwipeNext: (() -> Void)? = nil
    var onSwipePrevious: (() -> Void)? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // High-Definition Schematic with Pinch-to-Zoom
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "hand.draw.fill")
                        .foregroundColor(.orange)
                        .font(.system(size: 10))
                    Text("CAMINO BOLT PLACEMENT & WAVEFORM ATLAS")
                        .font(.system(size: 10, weight: .heavy, design: .monospaced))
                        .foregroundColor(.orange)
                    Spacer()
                    Text("Pinch to Zoom (1x - 5x)")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ObsidianTheme.textMuted)
                }
                .padding(.horizontal, 4)
                
                ZoomablePlateImageView(imageName: "plate_bedside_camino_bolt", contentHeight: 250, onSwipeNext: onSwipeNext, onSwipePrevious: onSwipePrevious, panelLabel: "Camino Bolt & ICP")
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            }
            .padding(.horizontal)
            
            // Lundberg Wave Classifications
            VStack(alignment: .leading, spacing: 10) {
                Text("LUNDBERG WAVE PATTERN RECOGNITION")
                    .font(.system(size: 11, weight: .black))
                    .foregroundColor(ObsidianTheme.neonCyan)
                
                LundbergWaveRow(wave: "A (Plateau)", range: "50 - 100 mmHg (5 - 20 min)", meaning: "CRITICAL: Terminal intracranial decompensation. Immediate hyperosmolar or surgical rescue required!", color: .red)
                LundbergWaveRow(wave: "B (Oscillatory)", range: "Up to 50 mmHg (0.5 - 2 min)", meaning: "Cerebral vasospasm, unstable compliance, or Cheyne-Stokes respiration.", color: .orange)
                LundbergWaveRow(wave: "C (Rhythmic)", range: "Low amplitude (4 - 8 / min)", meaning: "Benign physiological Traube-Hering vasomotor fluctuations.", color: .green)
            }
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
            
            // Bolt Insertion Technique
            VStack(alignment: .leading, spacing: 8) {
                Text("Bolt Insertion Protocol:")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(ObsidianTheme.textPrimary)
                Text("1. Drill perpendicular to skull with safety collar set to **1.0 cm**.")
                    .font(.system(size: 11))
                Text("2. Perforate dura with 18G needle; screw skull bolt snugly into bone.")
                    .font(.system(size: 11))
                Text("3. Advance fiberoptic probe **1.5 to 2.0 cm into white matter**; zero sensor prior to parenchymal insertion per manufacturer protocol.")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(ObsidianTheme.neonCyan)
            }
            .foregroundColor(ObsidianTheme.textSecondary)
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
        }
    }
}

// MARK: - 3. Lumbar Puncture Card
struct LumbarPunctureDetailCard: View {
    var onSwipeNext: (() -> Void)? = nil
    var onSwipePrevious: (() -> Void)? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // High-Definition Schematic with Pinch-to-Zoom
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "hand.draw.fill")
                        .foregroundColor(.teal)
                        .font(.system(size: 10))
                    Text("LUMBAR PUNCTURE ANATOMY & MANOMETRY")
                        .font(.system(size: 10, weight: .heavy, design: .monospaced))
                        .foregroundColor(.teal)
                    Spacer()
                    Text("Pinch to Zoom (1x - 5x)")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ObsidianTheme.textMuted)
                }
                .padding(.horizontal, 4)
                
                ZoomablePlateImageView(imageName: "plate_bedside_lumbar_puncture", contentHeight: 250, onSwipeNext: onSwipeNext, onSwipePrevious: onSwipePrevious, panelLabel: "Lumbar Puncture")
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "gauge.with.needle.fill")
                        .foregroundColor(.teal)
                    Text("PROCEDURAL STEPS & OPENING PRESSURE")
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(.teal)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    TrajectoryStepRow(number: "1", title: "Interspace Localization", detail: "Palpate superior iliac crests (Tuffier's line) identifying **L4 spinous process**. Target **L3-L4** or **L4-L5** interspace.")
                    TrajectoryStepRow(number: "2", title: "Needle Trajectory & Bevel", detail: "Aim 20G or 22G Quincke needle **10-15 degrees cephalad** toward the umbilicus. Bevel facing **sagittal / lateral** to separate rather than cut longitudinal dural fibers.")
                    TrajectoryStepRow(number: "3", title: "Opening Pressure Manometry", detail: "Legs must be **relaxed / straightened** before reading manometer. Normal OP: **10 - 20 cm H2O** (elevated if > 25 cm H2O).")
                }
            }
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
            
            // Contraindications Alert
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "xmark.octagon.fill")
                        .foregroundColor(.red)
                    Text("ABSOLUTE CONTRAINDICATIONS")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.red)
                }
                Text("• Intracranial mass lesion with midline shift or effaced basilar cisterns (Brain herniation risk!)")
                    .font(.system(size: 11))
                Text("• Severe coagulopathy: Platelets < 50k, INR > 1.4 (Spinal epidural hematoma risk)")
                    .font(.system(size: 11))
                Text("• Cellulitis or skin infection over intended needle puncture site")
                    .font(.system(size: 11))
            }
            .foregroundColor(ObsidianTheme.textPrimary)
            .padding()
            .background(Color.red.opacity(0.08))
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.red.opacity(0.3), lineWidth: 1))
            .padding(.horizontal)
        }
    }
}

// MARK: - 4. Lumbar Drain Card
struct LumbarDrainDetailCard: View {
    var onSwipeNext: (() -> Void)? = nil
    var onSwipePrevious: (() -> Void)? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // High-Definition Schematic with Pinch-to-Zoom
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "hand.draw.fill")
                        .foregroundColor(.cyan)
                        .font(.system(size: 10))
                    Text("CONTINUOUS LUMBAR DRAIN MANAGEMENT")
                        .font(.system(size: 10, weight: .heavy, design: .monospaced))
                        .foregroundColor(.cyan)
                    Spacer()
                    Text("Pinch to Zoom (1x - 5x)")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ObsidianTheme.textMuted)
                }
                .padding(.horizontal, 4)
                
                ZoomablePlateImageView(imageName: "plate_bedside_lumbar_drain", contentHeight: 250, onSwipeNext: onSwipeNext, onSwipePrevious: onSwipePrevious, panelLabel: "Lumbar Drain")
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "arrow.down.to.line.compact")
                        .foregroundColor(.cyan)
                    Text("TUOHY INSERTION & LEVELING")
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(.cyan)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    TrajectoryStepRow(number: "1", title: "Tuohy Needle Entry", detail: "14G Tuohy curved-tip needle entered at **L3-L4** with curve oriented cephalad.")
                    TrajectoryStepRow(number: "2", title: "Catheter Insertion", detail: "Thread subarachnoid catheter **8 - 10 cm beyond needle tip**. **NEVER pull catheter backward through needle** (shearing hazard).")
                    TrajectoryStepRow(number: "3", title: "Target Hourly Drainage", detail: "Maintain rate at **5 - 10 mL/hr** (never exceed 15-20 mL/hr). Level chamber to shoulder in lateral decubitus.")
                }
            }
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
            
            // Over-Drainage Warning
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "exclamationmark.octagon.fill")
                        .foregroundColor(.orange)
                    Text("OVER-DRAINAGE TRAPPING & SAG")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.orange)
                }
                Text("Excessive CSF output leads to transtentorial brain sagging, tonsillar herniation, and subdural hematomas from bridging vein avulsion. Clamp drain immediately if patient reports severe headache or shows pupillary changes.")
                    .font(.system(size: 11))
                    .foregroundColor(ObsidianTheme.textSecondary)
            }
            .padding()
            .background(Color.orange.opacity(0.08))
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.orange.opacity(0.3), lineWidth: 1))
            .padding(.horizontal)
        }
    }
}

// MARK: - 5. Radial Arterial Line Card
struct RadialArterialLineDetailCard: View {
    var onSwipeNext: (() -> Void)? = nil
    var onSwipePrevious: (() -> Void)? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // High-Definition Schematic with Pinch-to-Zoom
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "hand.draw.fill")
                        .foregroundColor(.red)
                        .font(.system(size: 10))
                    Text("RADIAL ARTERIAL LINE CANNULATION")
                        .font(.system(size: 10, weight: .heavy, design: .monospaced))
                        .foregroundColor(.red)
                    Spacer()
                    Text("Pinch to Zoom (1x - 5x)")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ObsidianTheme.textMuted)
                }
                .padding(.horizontal, 4)
                
                ZoomablePlateImageView(imageName: "plate_bedside_art_line", contentHeight: 250, onSwipeNext: onSwipeNext, onSwipePrevious: onSwipePrevious, panelLabel: "Radial Art Line")
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "heart.pulse.fill")
                        .foregroundColor(.red)
                    Text("PLACEMENT TECHNIQUE & LEVELING")
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(.red)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    TrajectoryStepRow(number: "1", title: "Wrist Positioning & Collateral Flow", detail: "Dorsiflex wrist 30-45 degrees with roll underneath. Palpate radial pulse 1-2 cm proximal to flexor crease.")
                    TrajectoryStepRow(number: "2", title: "Modified Seldinger / Angiocath", detail: "Enter skin at **30-45 degree angle**. Upon bright pulsatile flash, drop needle to **10-15 degrees**, advance 1 mm, and slide catheter over wire/needle.")
                    TrajectoryStepRow(number: "3", title: "Transducer Leveling & Phlebostatic Axis", detail: "Level pressure transducer to the **Phlebostatic Axis** (4th intercostal space, mid-axillary line) for systemic MAP or to **Tragus** for cerebral perfusion calculation.")
                }
            }
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
        }
    }
}

// MARK: - 6. Internal Jugular CVC Card
struct InternalJugularCVCDetailCard: View {
    var onSwipeNext: (() -> Void)? = nil
    var onSwipePrevious: (() -> Void)? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // High-Definition Schematic with Pinch-to-Zoom
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Image(systemName: "hand.draw.fill")
                        .foregroundColor(.purple)
                        .font(.system(size: 10))
                    Text("ULTRASOUND-GUIDED RIGHT IJV CENTRAL LINE")
                        .font(.system(size: 10, weight: .heavy, design: .monospaced))
                        .foregroundColor(.purple)
                    Spacer()
                    Text("Pinch to Zoom (1x - 5x)")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(ObsidianTheme.textMuted)
                }
                .padding(.horizontal, 4)
                
                ZoomablePlateImageView(imageName: "plate_bedside_cvc_line", contentHeight: 250, onSwipeNext: onSwipeNext, onSwipePrevious: onSwipePrevious, panelLabel: "Ultrasound CVC")
                    .cornerRadius(14)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "point.topleft.down.to.point.bottomright.curvepath.fill")
                        .foregroundColor(.purple)
                    Text("SEDILLOT'S TRIANGLE & ULTRASOUND")
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(.purple)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    TrajectoryStepRow(number: "1", title: "Sedillot's Triangle & Probe Placement", detail: "Between sternal and clavicular heads of SCM. Place high-frequency linear ultrasound probe with marker pointing to operator's left.")
                    TrajectoryStepRow(number: "2", title: "Vein vs Artery Confirmation", detail: "IJV is compressible, non-pulsatile, and expands with Trendelenburg / Valsalva. Carotid artery is medial, pulsatile, and thick-walled.")
                    TrajectoryStepRow(number: "3", title: "Seldinger Technique & Wire Control", detail: "Direct needle in-plane or out-of-plane into vein under direct visual guidance. Confirm dark non-pulsatile venous blood. Advance J-wire smoothly to 20 cm. **NEVER force wire against resistance!**")
                }
            }
            .padding()
            .background(ObsidianTheme.surfaceGlass)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(ObsidianTheme.borderSubtle, lineWidth: 1))
            .padding(.horizontal)
        }
    }
}

// MARK: - Shared Helper Components
struct TrajectoryStepRow: View {
    let number: String
    let title: String
    let detail: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text(number)
                .font(.system(size: 10, weight: .black))
                .foregroundColor(.black)
                .frame(width: 18, height: 18)
                .background(ObsidianTheme.neonCyan)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(ObsidianTheme.textPrimary)
                Text(LocalizedStringKey(detail))
                    .font(.system(size: 11))
                    .foregroundColor(ObsidianTheme.textSecondary)
            }
        }
    }
}

struct LundbergWaveRow: View {
    let wave: String
    let range: String
    let meaning: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text("Wave \(wave)")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(color)
                Spacer()
                Text(range)
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .foregroundColor(ObsidianTheme.textMuted)
            }
            Text(meaning)
                .font(.system(size: 10))
                .foregroundColor(ObsidianTheme.textSecondary)
        }
        .padding(.vertical, 3)
    }
}
