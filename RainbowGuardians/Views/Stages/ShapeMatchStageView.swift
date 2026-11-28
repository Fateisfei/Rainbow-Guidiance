import SwiftUI

/// Zero-text shape matching stage: tap a glowing shape and tap/place it into its matching dashed slot.
struct ShapeMatchStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onComplete: () -> Void

    @State private var matchedShapes: Set<ShapeKind> = []
    @State private var selectedShape: ShapeKind?
    @State private var shakeShape: ShapeKind?
    @State private var trayShapes: [ShapeKind] = []

    var body: some View {
        VStack(spacing: 22) {
            // Top target slots row
            HStack(spacing: 32) {
                ForEach(level.targetShapes) { shape in
                    let isMatched = matchedShapes.contains(shape)
                    Button {
                        handleSlotTap(targetShape: shape)
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 28, style: .continuous)
                                .fill(Color.white.opacity(0.84))
                                .frame(width: 146, height: 132)
                                .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

                            if isMatched {
                                ShapeBadgeView(shape: shape, size: 92)
                                    .transition(.scale.combined(with: .opacity))
                            } else {
                                ShapeBadgeView(
                                    shape: shape,
                                    size: 92,
                                    isSlotPlaceholder: true,
                                    isHighlighted: selectedShape == shape
                                )
                            }
                        }
                    }
                    .buttonStyle(GlossyToyButtonStyle())
                    .disabled(isMatched)
                }
            }
            .padding(.top, 8)

            // Visual arrow cue when a single shape is selected
            HStack(spacing: 8) {
                Image(systemName: "hand.point.up.left.fill")
                    .foregroundStyle(.orange)
                Text(selectedShape == nil ? "先点下面的图形，再点上面一样的框框！" : "真棒！点上面一样的\(selectedShape!.chineseName)框框吧！")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.28, green: 0.26, blue: 0.42))
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 8)
            .background(Capsule().fill(Color.white.opacity(0.75)))

            // Bottom draggable/tappable shape pieces
            HStack(spacing: 28) {
                ForEach(trayShapes) { shape in
                    let isPlaced = matchedShapes.contains(shape)
                    let isSelected = selectedShape == shape
                    Button {
                        handleTrayShapeTap(shape)
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 26, style: .continuous)
                                .fill(isSelected ? Color.yellow.opacity(0.32) : Color.white.opacity(0.95))
                                .frame(width: 136, height: 120)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                                        .stroke(isSelected ? Color.orange : Color.white, lineWidth: isSelected ? 5 : 2)
                                )
                                .shadow(color: shape.swiftUIColor.opacity(0.28), radius: 8, y: 5)

                            ShapeBadgeView(shape: shape, size: 84)
                        }
                        .opacity(isPlaced ? 0.20 : 1.0)
                        .scaleEffect(isSelected ? 1.08 : 1.0)
                        .offset(x: shakeShape == shape ? -8 : 0)
                        .animation(
                            shakeShape == shape ? .easeInOut(duration: 0.08).repeatCount(3, autoreverses: true) : .spring(),
                            value: shakeShape
                        )
                    }
                    .buttonStyle(GlossyToyButtonStyle())
                    .disabled(isPlaced)
                }
            }
        }
        .onAppear {
            if trayShapes.isEmpty {
                let all = level.targetShapes + level.distractorShapes
                trayShapes = all.shuffled()
                // Auto-select the first unplaced shape when only 1 target exists for ultra-easy toddler entry
                if level.targetShapes.count == 1 {
                    selectedShape = level.targetShapes.first
                }
            }
        }
    }

    private func handleTrayShapeTap(_ shape: ShapeKind) {
        if level.targetShapes.count == 1 && level.targetShapes.contains(shape) {
            completeMatch(for: shape)
            return
        }
        selectedShape = shape
        narrator.playCountPop(step: 1)
        narrator.speak("这是\(shape.chineseName)哦")
    }

    private func handleSlotTap(targetShape: ShapeKind) {
        // If nothing is selected yet, gently prompt; if single shape matches, allow direct tap
        guard let picked = selectedShape else {
            narrator.speak("先轻轻点一下下面的\(targetShape.chineseName)吧！")
            return
        }

        if picked == targetShape {
            completeMatch(for: targetShape)
        } else {
            narrator.playSoftNudge()
            narrator.speak("这个是\(targetShape.chineseName)，再找一找和它一样的形状哦！")
            shakeShape = picked
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                shakeShape = nil
            }
        }
    }

    private func completeMatch(for shape: ShapeKind) {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            matchedShapes.insert(shape)
            selectedShape = nil
        }
        narrator.playMatchChime()
        if matchedShapes.count == level.targetShapes.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                onComplete()
            }
        }
    }
}
