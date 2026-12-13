import SwiftUI

/// Landscape home screen allowing selection of age group（1-3 / 4-6 / 6-12 已开放）。
///
/// Layout is height-first: header + subject switcher take what they need, age cards
/// fill the remaining space. Fixed `height * 0.48` cards used to overflow iPhone
/// landscape and clip the bottom of every age tile.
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
            let compact = LandscapeChrome.isCompactHeight(geo.size.height)
            let veryCompact = LandscapeChrome.isVeryCompactHeight(geo.size.height)
            let sideInset = max(
                16,
                max(geo.safeAreaInsets.leading, geo.safeAreaInsets.trailing, geo.size.width * 0.03)
            )
            let topInset = max(compact ? 6 : 10, geo.safeAreaInsets.top)
            let bottomInset = max(compact ? 6 : 10, geo.safeAreaInsets.bottom)

            ZStack {
                RainbowPalette.skyGradient.ignoresSafeArea()
                rainbowBackdrop(size: geo.size, compact: compact)

                VStack(spacing: compact ? 6 : 10) {
                    headerBanner(size: geo.size, compact: compact, veryCompact: veryCompact)
                    subjectSwitcher(size: geo.size, compact: compact)

                    ageCardsRow(size: geo.size, compact: compact, veryCompact: veryCompact)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .padding(.horizontal, sideInset)
                .padding(.top, topInset)
                .padding(.bottom, bottomInset)

                if let lockedBannerMessage {
                    VStack {
                        Spacer(minLength: 0)
                        HStack(spacing: 10) {
                            Image(systemName: "lock.fill")
                                .foregroundStyle(.orange)
                            Text(lockedBannerMessage)
                                .font(.system(size: compact ? 15 : 19, weight: .bold, design: .rounded))
                                .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))
                                .lineLimit(2)
                                .minimumScaleFactor(0.85)
                        }
                        .padding(.horizontal, compact ? 16 : 24)
                        .padding(.vertical, compact ? 8 : 12)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.95))
                                .shadow(color: .black.opacity(0.14), radius: 12, y: 4)
                        )
                        .padding(.horizontal, sideInset)
                        .padding(.bottom, max(8, bottomInset))
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
        }
        .onAppear {
            narrator.speakWelcome()
        }
        .onChange(of: selectedSubject) { _, subject in
            narrator.speak("已切换到\(subject.title)。\(subject.homeSubtitle)。")
        }
    }

    private func rainbowBackdrop(size: CGSize, compact: Bool) -> some View {
        ZStack {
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
        .allowsHitTesting(false)
    }

    private var cloudCluster: some View {
        HStack(spacing: -18) {
            Circle().fill(Color.white.opacity(0.85)).frame(width: 54, height: 54)
            Circle().fill(Color.white.opacity(0.92)).frame(width: 72, height: 72).offset(y: -8)
            Circle().fill(Color.white.opacity(0.85)).frame(width: 52, height: 52)
        }
    }

    private func headerBanner(size: CGSize, compact: Bool, veryCompact: Bool) -> some View {
        let heroSize: CGFloat = {
            if veryCompact { return min(52, size.height * 0.13) }
            if compact { return min(68, size.height * 0.16) }
            return min(92, size.height * 0.22)
        }()
        let titleSize: CGFloat = {
            if veryCompact { return min(24, size.height * 0.065) }
            if compact { return min(30, size.height * 0.075) }
            return min(38, size.height * 0.095)
        }()
        let subtitleSize: CGFloat = compact ? min(14, size.height * 0.036) : min(18, size.height * 0.045)

        return HStack(spacing: compact ? 10 : 16) {
            if !veryCompact {
                GuardianCharacterView(hero: .cyanWolf, size: heroSize)
            }
            VStack(spacing: compact ? 2 : 4) {
                Text("🌈 彩虹护卫队")
                    .font(.system(size: titleSize, weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.pink, .orange, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Text("\(selectedSubject.homeSubtitle) · 选一个年龄城堡")
                    .font(.system(size: subtitleSize, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.30, green: 0.32, blue: 0.48))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
            if !veryCompact {
                GuardianCharacterView(hero: .yellowChick, size: heroSize)
            }

            Button {
                narrator.playMatchChime()
                onOpenCollection()
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "gift.fill")
                    if !veryCompact {
                        Text("收藏")
                    }
                }
                .font(.system(size: compact ? 15 : 17, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, veryCompact ? 0 : (compact ? 10 : 14))
                .frame(minWidth: compact ? 42 : 50, minHeight: compact ? 42 : 50)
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
                    .font(.system(size: compact ? 18 : 22, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: compact ? 42 : 50, height: compact ? 42 : 50)
                    .background(Circle().fill(Color.blue.opacity(0.75)))
                    .shadow(color: .blue.opacity(0.28), radius: 6, y: 3)
            }
            .buttonStyle(GlossyToyButtonStyle())
        }
    }

    private func subjectSwitcher(size: CGSize, compact: Bool) -> some View {
        let buttonWidth = min(compact ? 180 : 220, max(150, (size.width - 80) / 2 - 8))
        let buttonHeight: CGFloat = compact ? 46 : 58

        return HStack(spacing: compact ? 8 : 10) {
            ForEach(Subject.allCases) { subject in
                let isSelected = selectedSubject == subject
                Button {
                    selectedSubject = subject
                    narrator.playMatchChime()
                } label: {
                    HStack(spacing: compact ? 6 : 9) {
                        Image(systemName: subject.systemImage)
                            .font(.system(size: compact ? 17 : 21, weight: .heavy))
                        VStack(alignment: .leading, spacing: 1) {
                            Text(subject.title)
                                .font(.system(size: compact ? 18 : 22, weight: .heavy, design: .rounded))
                            Text(subject == .mathematics ? "数感与思维" : "拼音与汉字")
                                .font(.system(size: compact ? 10 : 11, weight: .bold, design: .rounded))
                                .opacity(0.82)
                                .lineLimit(1)
                        }
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: compact ? 15 : 18, weight: .bold))
                        }
                    }
                    .foregroundStyle(isSelected ? .white : Color(red: 0.30, green: 0.30, blue: 0.46))
                    .padding(.horizontal, 12)
                    .frame(width: buttonWidth, height: buttonHeight)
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
    }

    private func ageCardsRow(size: CGSize, compact: Bool, veryCompact: Bool) -> some View {
        HStack(spacing: compact ? 10 : max(14, size.width * 0.022)) {
            ForEach(AgeGroup.allCases) { group in
                ageCard(for: group, compact: compact, veryCompact: veryCompact)
            }
        }
    }

    private func ageCard(for group: AgeGroup, compact: Bool, veryCompact: Bool) -> some View {
        let isUnlocked = group.isUnlocked
        let isShaking = lockedShakeGroup == group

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
            GeometryReader { cardGeo in
                let cardHeight = cardGeo.size.height
                let heroSize = min(
                    veryCompact ? 72 : (compact ? 96 : 132),
                    max(48, cardHeight * (veryCompact ? 0.42 : 0.48))
                )
                let ageFont = min(veryCompact ? 22 : (compact ? 28 : 36), max(16, cardHeight * 0.14))
                let subtitleFont: CGFloat = veryCompact ? 11 : (compact ? 12 : 14)

                ZStack {
                    RoundedRectangle(cornerRadius: compact ? 22 : 30, style: .continuous)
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
                            RoundedRectangle(cornerRadius: compact ? 22 : 30, style: .continuous)
                                .stroke(
                                    isUnlocked
                                        ? AnyShapeStyle(RainbowPalette.rainbowLinearGradient)
                                        : AnyShapeStyle(Color.white.opacity(0.7)),
                                    lineWidth: isUnlocked ? (compact ? 3.5 : 5) : 2.5
                                )
                        )
                        .shadow(
                            color: isUnlocked ? Color.pink.opacity(0.28) : Color.black.opacity(0.08),
                            radius: isUnlocked ? 14 : 6,
                            y: isUnlocked ? 8 : 4
                        )

                    VStack(spacing: veryCompact ? 3 : (compact ? 5 : 8)) {
                        GuardianCharacterView(
                            hero: group.featuredGuardian,
                            size: heroSize
                        )
                        .grayscale(isUnlocked ? 0.0 : 0.78)
                        .opacity(isUnlocked ? 1.0 : 0.88)

                        Text(group.rawValue)
                            .font(.system(size: ageFont, weight: .heavy, design: .rounded))
                            .foregroundStyle(
                                isUnlocked
                                    ? group.featuredGuardian.capeSwiftUIColor
                                    : Color.gray.opacity(0.75)
                            )
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)

                        HStack(spacing: 4) {
                            if !isUnlocked {
                                Image(systemName: "lock.fill")
                                    .font(.system(size: subtitleFont - 1, weight: .bold))
                            }
                            Text(group.subtitle(for: selectedSubject))
                                .font(.system(size: subtitleFont, weight: .bold, design: .rounded))
                                .lineLimit(1)
                                .minimumScaleFactor(0.7)
                        }
                        .foregroundStyle(isUnlocked ? .pink : .secondary)
                        .padding(.horizontal, compact ? 8 : 12)
                        .padding(.vertical, compact ? 2 : 4)
                        .background(
                            Capsule().fill(isUnlocked ? Color.pink.opacity(0.12) : Color.gray.opacity(0.12))
                        )
                    }
                    .padding(compact ? 6 : 10)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                    if !isUnlocked {
                        VStack {
                            HStack {
                                Spacer(minLength: 0)
                                Image(systemName: "lock.circle.fill")
                                    .font(.system(size: compact ? 26 : 36))
                                    .foregroundStyle(.orange, .white)
                                    .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(compact ? 8 : 12)
                    }
                }
                .offset(x: isShaking ? -8 : 0)
                .animation(
                    isShaking ? .easeInOut(duration: 0.08).repeatCount(4, autoreverses: true) : .default,
                    value: isShaking
                )
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .buttonStyle(GlossyToyButtonStyle())
    }
}
