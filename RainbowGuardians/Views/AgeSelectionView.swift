import SwiftUI

/// Landscape home screen allowing selection of age group; only 1-3 is unlocked.
struct AgeSelectionView: View {
    @ObservedObject var narrator: VoiceNarrator
    let onSelectAgeOneToThree: () -> Void

    @State private var lockedShakeGroup: AgeGroup?
    @State private var lockedBannerMessage: String?

    var body: some View {
        GeometryReader { geo in
            ZStack {
                RainbowPalette.skyGradient.ignoresSafeArea()
                rainbowBackdrop(size: geo.size)

                VStack(spacing: geo.size.height * 0.03) {
                    headerBanner(size: geo.size)

                    Spacer(minLength: 4)

                    // 4 chunky side-by-side landscape age cards
                    HStack(spacing: max(14, geo.size.width * 0.022)) {
                        ForEach(AgeGroup.allCases) { group in
                            ageCard(for: group, size: geo.size)
                        }
                    }
                    .padding(.horizontal, max(20, geo.size.width * 0.04))

                    Spacer(minLength: 8)
                }
                .padding(.vertical, max(12, geo.size.height * 0.03))

                if let lockedBannerMessage {
                    VStack {
                        Spacer()
                        HStack(spacing: 10) {
                            Image(systemName: "lock.fill")
                                .foregroundStyle(.orange)
                            Text(lockedBannerMessage)
                                .font(.system(size: 19, weight: .bold, design: .rounded))
                                .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))
                        }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.95))
                                .shadow(color: .black.opacity(0.14), radius: 12, y: 4)
                        )
                        .padding(.bottom, 16)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
        }
        .onAppear {
            narrator.speak("欢迎来到彩虹城堡！小宝贝，选好年龄，我们一起出发吧！")
        }
    }

    private func rainbowBackdrop(size: CGSize) -> some View {
        ZStack {
            // Soft rainbow arch in upper sky
            ForEach(Array(RainbowPalette.rainbowSpectrum.enumerated()), id: \.offset) { idx, color in
                Circle()
                    .trim(from: 0.52, to: 0.98)
                    .stroke(color.opacity(0.28), style: StrokeStyle(lineWidth: 18, lineCap: .round))
                    .frame(
                        width: size.width * 0.86 - CGFloat(idx) * 28,
                        height: size.width * 0.86 - CGFloat(idx) * 28
                    )
                    .offset(y: size.height * 0.35)
            }

            // Fluffy decorative clouds
            HStack {
                cloudCluster.scaleEffect(1.1)
                Spacer()
                cloudCluster.scaleEffect(0.95)
            }
            .padding(.horizontal, 36)
            .offset(y: -size.height * 0.30)
        }
    }

    private var cloudCluster: some View {
        HStack(spacing: -18) {
            Circle().fill(Color.white.opacity(0.85)).frame(width: 54, height: 54)
            Circle().fill(Color.white.opacity(0.92)).frame(width: 72, height: 72).offset(y: -8)
            Circle().fill(Color.white.opacity(0.85)).frame(width: 52, height: 52)
        }
    }

    private func headerBanner(size: CGSize) -> some View {
        HStack(spacing: 16) {
            GuardianCharacterView(hero: .cyanWolf, size: min(92, size.height * 0.22))
            VStack(spacing: 4) {
                Text("🌈 彩虹护卫队")
                    .font(.system(size: min(38, size.height * 0.095), weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.pink, .orange, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                Text("选一个年龄城堡开始冒险吧")
                    .font(.system(size: min(18, size.height * 0.045), weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.30, green: 0.32, blue: 0.48))
            }
            GuardianCharacterView(hero: .yellowChick, size: min(92, size.height * 0.22))

            Spacer()

            Button {
                narrator.isMuted.toggle()
            } label: {
                Image(systemName: narrator.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 50, height: 50)
                    .background(Circle().fill(Color.blue.opacity(0.75)))
                    .shadow(color: .blue.opacity(0.28), radius: 6, y: 3)
            }
            .buttonStyle(GlossyToyButtonStyle())
        }
        .padding(.horizontal, max(24, size.width * 0.04))
    }

    private func ageCard(for group: AgeGroup, size: CGSize) -> some View {
        let cardHeight = min(size.height * 0.56, 280.0)
        let isUnlocked = group.isUnlocked
        let isShaking = lockedShakeGroup == group

        return Button {
            if isUnlocked {
                narrator.playMatchChime()
                narrator.speak(group.selectionVoicePrompt)
                onSelectAgeOneToThree()
            } else {
                narrator.playSoftNudge()
                narrator.speak(group.selectionVoicePrompt)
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
                RoundedRectangle(cornerRadius: 30, style: .continuous)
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
                        RoundedRectangle(cornerRadius: 30, style: .continuous)
                            .stroke(
                                isUnlocked
                                    ? AnyShapeStyle(RainbowPalette.rainbowLinearGradient)
                                    : AnyShapeStyle(Color.white.opacity(0.7)),
                                lineWidth: isUnlocked ? 5 : 2.5
                            )
                    )
                    .shadow(
                        color: isUnlocked ? Color.pink.opacity(0.28) : Color.black.opacity(0.08),
                        radius: isUnlocked ? 14 : 6,
                        y: isUnlocked ? 8 : 4
                    )

                VStack(spacing: 8) {
                    GuardianCharacterView(
                        hero: group.featuredGuardian,
                        size: min(132, cardHeight * 0.52)
                    )
                    // Locked cards stay crisp: a gentle grey wash plus a lock badge reads as
                    // "not yet open"; a heavy white veil just looked like a broken asset.
                    .grayscale(isUnlocked ? 0.0 : 0.78)
                    .opacity(isUnlocked ? 1.0 : 0.88)

                    Text(group.rawValue)
                        .font(.system(size: min(36, cardHeight * 0.16), weight: .heavy, design: .rounded))
                        .foregroundStyle(
                            isUnlocked
                                ? group.featuredGuardian.capeSwiftUIColor
                                : Color.gray.opacity(0.75)
                        )

                    HStack(spacing: 5) {
                        if !isUnlocked {
                            Image(systemName: "lock.fill")
                                .font(.system(size: 13, weight: .bold))
                        }
                        Text(group.subtitle)
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                    }
                    .foregroundStyle(isUnlocked ? .pink : .secondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(
                        Capsule().fill(isUnlocked ? Color.pink.opacity(0.12) : Color.gray.opacity(0.12))
                    )
                }
                .padding(10)

                if !isUnlocked {
                    VStack {
                        HStack {
                            Spacer()
                            Image(systemName: "lock.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(.orange, .white)
                                .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
                        }
                        Spacer()
                    }
                    .padding(12)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: cardHeight)
            .offset(x: isShaking ? -8 : 0)
            .animation(
                isShaking ? .easeInOut(duration: 0.08).repeatCount(4, autoreverses: true) : .default,
                value: isShaking
            )
        }
        .buttonStyle(GlossyToyButtonStyle())
    }
}
