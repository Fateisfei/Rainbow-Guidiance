import SwiftUI

/// Landscape home screen allowing selection of age group（1-3 / 4-6 / 6-12 已开放）。
///
/// `AgeSelectionLayout` splits the safe-area canvas so the header, subject switcher,
/// and every age card stay fully on screen. The rainbow arches are wider than an
/// iPhone is tall; they stay in the background so they cannot stretch the stack
/// and shove the cards off the bottom.
struct AgeSelectionView: View {
    @Binding var selectedSubject: Subject
    @ObservedObject var narrator: VoiceNarrator
    let toyCollection: ToyCollection
    let onOpenCollection: () -> Void
    let onSelectAge: (AgeGroup) -> Void

    @State private var lockedShakeGroup: AgeGroup?
    @State private var lockedBannerMessage: String?

    var body: some View {
        GeometryReader { geo in
            // geo.size is already inside the safe area. Adding those insets again
            // pushed the castles toward the home indicator and off the trailing edge.
            let layout = AgeSelectionLayout(
                width: Double(geo.size.width),
                height: Double(geo.size.height)
            )

            ZStack(alignment: .top) {
                VStack(spacing: pt(layout.sectionSpacing)) {
                    headerBanner(layout: layout)
                    subjectSwitcher(layout: layout)
                    ageCardsGrid(layout: layout)
                }
                .padding(.horizontal, pt(layout.sideInset))
                .padding(.top, pt(layout.topInset))
                .padding(.bottom, pt(layout.bottomInset))
                .frame(width: geo.size.width, height: geo.size.height, alignment: .top)

                if let lockedBannerMessage {
                    VStack {
                        Spacer(minLength: 0)
                        HStack(spacing: 10) {
                            Image(systemName: "lock.fill")
                                .foregroundStyle(.orange)
                            Text(lockedBannerMessage)
                                .font(.system(size: layout.isPhone ? 15 : 19, weight: .bold, design: .rounded))
                                .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))
                                .lineLimit(2)
                                .minimumScaleFactor(0.85)
                        }
                        .padding(.horizontal, layout.isPhone ? 16 : 24)
                        .padding(.vertical, layout.isPhone ? 8 : 12)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.95))
                                .shadow(color: .black.opacity(0.14), radius: 12, y: 4)
                        )
                        .padding(.horizontal, pt(layout.sideInset))
                        .padding(.bottom, max(8, pt(layout.bottomInset)))
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .top)
            .background {
                ZStack {
                    RainbowPalette.skyGradient
                    rainbowBackdrop(size: geo.size, layout: layout)
                }
                .ignoresSafeArea()
                .allowsHitTesting(false)
            }
        }
        .onAppear {
            narrator.speakWelcome()
        }
        .onChange(of: selectedSubject) { _, subject in
            narrator.speak("已切换到\(subject.title)。\(subject.homeSubtitle)。")
        }
    }

    private func rainbowBackdrop(size: CGSize, layout: AgeSelectionLayout) -> some View {
        let compact = layout.isPhone
        return ZStack {
            ForEach(Array(RainbowPalette.rainbowSpectrum.enumerated()), id: \.offset) { idx, color in
                Circle()
                    .trim(from: 0.52, to: 0.98)
                    .stroke(color.opacity(compact ? 0.20 : 0.28), style: StrokeStyle(lineWidth: compact ? 12 : 18, lineCap: .round))
                    .frame(
                        width: size.width * 0.86 - CGFloat(idx) * (compact ? 18 : 28),
                        height: size.width * 0.86 - CGFloat(idx) * (compact ? 18 : 28)
                    )
                    .offset(y: size.height * 0.38)
            }

            HStack {
                cloudCluster.scaleEffect(compact ? 0.75 : 1.1)
                Spacer()
                cloudCluster.scaleEffect(compact ? 0.65 : 0.95)
            }
            .padding(.horizontal, compact ? 20 : 36)
            .offset(y: -size.height * 0.30)
            .opacity(compact ? 0.7 : 1)
        }
        // Circles are sized from the long edge, so their layout box is taller than an
        // iPhone landscape screen. Clip to the canvas or the ZStack grows and centers
        // the age cards, leaving a gap above them and cutting off their bottoms.
        .frame(width: size.width, height: size.height)
        .clipped()
        .allowsHitTesting(false)
    }

    private var cloudCluster: some View {
        HStack(spacing: -18) {
            Circle().fill(Color.white.opacity(0.85)).frame(width: 54, height: 54)
            Circle().fill(Color.white.opacity(0.92)).frame(width: 72, height: 72).offset(y: -8)
            Circle().fill(Color.white.opacity(0.85)).frame(width: 52, height: 52)
        }
    }

    private func headerBanner(layout: AgeSelectionLayout) -> some View {
        HStack(spacing: pt(layout.isPhone ? 10 : 16)) {
            if layout.showsHeaderHeroes {
                GuardianCharacterView(hero: .pinkBunny, size: pt(layout.headerHeroSize))
            }
            VStack(spacing: pt(layout.titleSpacing)) {
                Text("🌈 彩虹护卫队")
                    .font(.system(size: pt(layout.titleSize), weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.pink, .orange, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                Text("\(selectedSubject.homeSubtitle) · 选一个年龄城堡")
                    .font(.system(size: pt(layout.subtitleSize), weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.30, green: 0.32, blue: 0.48))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .frame(maxWidth: .infinity)
            if layout.showsHeaderHeroes {
                GuardianCharacterView(hero: .orangeMonkey, size: pt(layout.headerHeroSize))
            }

            Button {
                narrator.playMatchChime()
                onOpenCollection()
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "gift.fill")
                    if !layout.isVeryShort {
                        Text("收藏")
                    }
                }
                .font(.system(size: layout.isPhone ? 15 : 17, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, layout.isVeryShort ? 0 : (layout.isPhone ? 10 : 14))
                .frame(minWidth: layout.isPhone ? 42 : 50, minHeight: layout.isPhone ? 42 : 50)
                .background(Capsule().fill(Color.pink.opacity(0.86)))
                .overlay(alignment: .topTrailing) {
                    if toyCollection.ownedCount > 0 {
                        Text("\(toyCollection.ownedCount)")
                            .font(.system(size: 11, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1)
                            .background(Capsule().fill(Color.orange))
                            .offset(x: 6, y: -6)
                    }
                }
            }
            .buttonStyle(GlossyToyButtonStyle())
            .accessibilityLabel("玩具收藏，已获得 \(toyCollection.ownedCount) 个")

            Button {
                narrator.isMuted.toggle()
            } label: {
                Image(systemName: narrator.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                    .font(.system(size: min(22, pt(layout.muteButtonSize) * 0.48), weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: pt(layout.muteButtonSize), height: pt(layout.muteButtonSize))
                    .background(Circle().fill(Color.blue.opacity(0.75)))
                    .shadow(color: .blue.opacity(0.28), radius: 6, y: 3)
            }
            .buttonStyle(GlossyToyButtonStyle())
        }
        .frame(height: pt(layout.headerHeight))
    }

    private func subjectSwitcher(layout: AgeSelectionLayout) -> some View {
        HStack(spacing: pt(layout.switcherSpacing)) {
            ForEach(Subject.allCases) { subject in
                let isSelected = selectedSubject == subject
                Button {
                    selectedSubject = subject
                    narrator.playMatchChime()
                } label: {
                    HStack(spacing: layout.isPhone ? 6 : 9) {
                        Image(systemName: subject.systemImage)
                            .font(.system(size: pt(min(layout.switcherTitleSize + 2, layout.switcherHeight * 0.46)), weight: .heavy))
                        VStack(alignment: .leading, spacing: 1) {
                            Text(subject.title)
                                .font(.system(size: pt(layout.switcherTitleSize), weight: .heavy, design: .rounded))
                            Text(subject == .mathematics ? "数感与思维" : "拼音与汉字")
                                .font(.system(size: pt(layout.switcherCaptionSize), weight: .bold, design: .rounded))
                                .opacity(0.82)
                                .lineLimit(1)
                                .minimumScaleFactor(0.7)
                        }
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: pt(min(18, layout.switcherTitleSize)), weight: .bold))
                        }
                    }
                    .foregroundStyle(isSelected ? .white : Color(red: 0.30, green: 0.30, blue: 0.46))
                    .padding(.horizontal, 10)
                    .frame(width: pt(layout.switcherButtonWidth), height: pt(layout.switcherHeight))
                    .background(
                        Capsule()
                            .fill(
                                isSelected
                                    ? (subject == .chinese ? Color.pink : Color.blue)
                                    : Color.white.opacity(0.88)
                            )
                            .shadow(color: isSelected ? .black.opacity(0.14) : .clear, radius: 7, y: 3)
                    )
                    .overlay(
                        Capsule().stroke(Color.white.opacity(isSelected ? 0.8 : 0.35), lineWidth: 2)
                    )
                }
                .buttonStyle(GlossyToyButtonStyle())
                .accessibilityLabel("切换到\(subject.title)")
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: pt(layout.switcherHeight))
    }

    private func ageCardsGrid(layout: AgeSelectionLayout) -> some View {
        let groups = Array(AgeGroup.allCases)
        let columns = max(layout.columns, 1)
        let rowGroups: [[AgeGroup]] = stride(from: 0, to: groups.count, by: columns).map { index in
            Array(groups[index..<min(index + columns, groups.count)])
        }

        return VStack(spacing: pt(layout.cardSpacing)) {
            ForEach(Array(rowGroups.enumerated()), id: \.offset) { _, row in
                HStack(spacing: pt(layout.cardSpacing)) {
                    ForEach(row) { group in
                        ageCard(for: group, layout: layout)
                    }
                }
                .frame(maxHeight: .infinity)
            }
        }
        .frame(height: pt(layout.cardRowHeight))
    }

    /// 四个年龄入口各展示一位公主。字色跟这张卡上的立绘走，避免 6–12 和 12+ 立绘、斗篷色来自两个角色。
    private func featuredGuardian(for group: AgeGroup) -> GuardianHero {
        switch group {
        case .oneToThree: return .pinkBunny
        case .fourToSix: return .cyanWolf
        case .sixToTwelve: return .greenLamb
        case .twelvePlus: return .orangeMonkey
        }
    }

    private func ageCard(for group: AgeGroup, layout: AgeSelectionLayout) -> some View {
        let isUnlocked = group.isUnlocked
        let isShaking = lockedShakeGroup == group
        let corner = pt(layout.cardCornerRadius)

        return Button {
            if isUnlocked {
                narrator.playMatchChime()
                if selectedSubject == .chinese {
                    narrator.speak(group.selectionVoicePrompt(for: .chinese))
                } else {
                    narrator.speakAgePrompt(unlocked: true)
                }
                onSelectAge(group)
            } else {
                narrator.playSoftNudge()
                narrator.speakAgePrompt(unlocked: false)
                withAnimation(.default) {
                    lockedShakeGroup = group
                    lockedBannerMessage = "\(group.rawValue) 岁暂时未开放，先来玩 1-3 岁吧！"
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
                    lockedShakeGroup = nil
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.6) {
                    withAnimation {
                        lockedBannerMessage = nil
                    }
                }
            }
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: corner, style: .continuous)
                    .fill(
                        isUnlocked
                            ? LinearGradient(
                                colors: [Color.white, Color(red: 1.0, green: 0.95, blue: 0.98)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                            : LinearGradient(
                                colors: [Color.white.opacity(0.88), Color(red: 0.93, green: 0.95, blue: 0.98).opacity(0.92)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: corner, style: .continuous)
                            .stroke(
                                isUnlocked
                                    ? AnyShapeStyle(RainbowPalette.rainbowLinearGradient)
                                    : AnyShapeStyle(Color.white.opacity(0.7)),
                                lineWidth: isUnlocked ? (layout.isPhone ? 3.5 : 5) : 2.5
                            )
                    )
                    .shadow(
                        color: isUnlocked ? Color.pink.opacity(0.28) : Color.black.opacity(0.08),
                        radius: isUnlocked ? 14 : 6,
                        y: isUnlocked ? 8 : 4
                    )

                VStack(spacing: pt(layout.cardContentSpacing)) {
                    if layout.cardHeroSize >= 1 {
                        GuardianCharacterView(
                            hero: featuredGuardian(for: group),
                            size: pt(layout.cardHeroSize)
                        )
                        .grayscale(isUnlocked ? 0.0 : 0.78)
                        .opacity(isUnlocked ? 1.0 : 0.88)
                    }

                    Text(group.rawValue)
                        .font(.system(size: pt(layout.cardAgeFont), weight: .heavy, design: .rounded))
                        .foregroundStyle(
                            isUnlocked
                                ? featuredGuardian(for: group).capeSwiftUIColor
                                : Color.gray.opacity(0.75)
                        )
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)

                    HStack(spacing: 4) {
                        if !isUnlocked {
                            Image(systemName: "lock.fill")
                                .font(.system(size: max(9, pt(layout.cardSubtitleFont) - 1), weight: .bold))
                        }
                        Text(group.subtitle(for: selectedSubject))
                            .font(.system(size: pt(layout.cardSubtitleFont), weight: .bold, design: .rounded))
                            .lineLimit(1)
                            .minimumScaleFactor(0.55)
                    }
                    .foregroundStyle(isUnlocked ? .pink : .secondary)
                    .padding(.horizontal, layout.isPhone ? 8 : 12)
                    .padding(.vertical, pt(layout.cardCapsuleVertical))
                    .background(
                        Capsule().fill(isUnlocked ? Color.pink.opacity(0.12) : Color.gray.opacity(0.12))
                    )
                }
                .padding(pt(layout.cardPadding))
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                if !isUnlocked {
                    VStack {
                        HStack {
                            Spacer(minLength: 0)
                            Image(systemName: "lock.circle.fill")
                                .font(.system(size: layout.isPhone ? 26 : 36))
                                .foregroundStyle(.orange, .white)
                                .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
                        }
                        Spacer(minLength: 0)
                    }
                    .padding(layout.isPhone ? 8 : 12)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(RoundedRectangle(cornerRadius: corner, style: .continuous))
            .offset(x: isShaking ? -8 : 0)
            .animation(
                isShaking ? .easeInOut(duration: 0.08).repeatCount(4, autoreverses: true) : .default,
                value: isShaking
            )
        }
        .buttonStyle(GlossyToyButtonStyle())
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private func pt(_ value: Double) -> CGFloat {
    CGFloat(value)
}
