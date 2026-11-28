import SwiftUI

/// Horizontal landscape rainbow path displaying all 30 levels across 5 islands for ages 1-3.
struct LevelMapView: View {
    let progressManager: ProgressManager
    @ObservedObject var narrator: VoiceNarrator
    let onSelectLevel: (LevelDefinition) -> Void
    let onBackHome: () -> Void

    @State private var refreshToken = UUID()
    @State private var showParentSheet = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                RainbowPalette.skyGradient.ignoresSafeArea()

                VStack(spacing: 12) {
                    topBar

                    ScrollViewReader { proxy in
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 18) {
                                ForEach(IslandTheme.allCases) { island in
                                    islandSection(island, metrics: gridMetrics(for: geo.size))
                                }
                            }
                            .padding(.horizontal, 24)
                            .padding(.vertical, 6)
                            .frame(maxHeight: .infinity)
                        }
                        .onAppear {
                            let targetId = progressManager.highestUnlockedLevel
                            withAnimation {
                                proxy.scrollTo(targetId, anchor: .center)
                            }
                        }
                    }
                }
                .padding(.vertical, 10)
            }
            .id(refreshToken)
        }
        .sheet(isPresented: $showParentSheet) {
            parentToolsSheet
        }
    }

    private var topBar: some View {
        HStack(spacing: 14) {
            Button {
                narrator.playMatchChime()
                onBackHome()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    Text("年龄")
                }
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(Capsule().fill(Color.blue.opacity(0.8)))
            }
            .buttonStyle(GlossyToyButtonStyle())

            Text("1-3岁 · 彩虹护卫队 30 关")
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))

            Spacer()

            // Total stars earned pill
            HStack(spacing: 6) {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                Text("\(progressManager.totalStarsEarned) / 90")
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.28, green: 0.24, blue: 0.38))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Capsule().fill(Color.white.opacity(0.9)))
            .shadow(color: .black.opacity(0.08), radius: 4, y: 2)

            // Parent gate button (long-press 1.2s so toddlers don't open settings by mistake)
            Label("家长", systemImage: "gearshape.fill")
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .background(Capsule().fill(Color.white.opacity(0.75)))
                .onLongPressGesture(minimumDuration: 1.0) {
                    showParentSheet = true
                }
        }
        .padding(.horizontal, 24)
    }

    /// Islands are laid out vertically in rows of 2 so several islands fit on one iPad
    /// landscape screen (30 levels = 2 screens instead of 5 long swipes).
    private struct IslandGridMetrics {
        let tileHeight: CGFloat
        let rows: Int
    }

    private func gridMetrics(for size: CGSize) -> IslandGridMetrics {
        // ~96pt is spent on the island title, inner padding and row gaps.
        let available = max(240, size.height * 0.66)
        let rows = available >= 420 ? 3 : 2
        let tileHeight = max(96, (available - 96) / CGFloat(rows))
        return IslandGridMetrics(tileHeight: min(tileHeight, 190), rows: rows)
    }

    private func islandSection(_ island: IslandTheme, metrics: IslandGridMetrics) -> some View {
        let islandLevels = LevelCatalog.levels.filter { $0.island == island }
        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Circle()
                    .fill(island.swiftUIColor)
                    .frame(width: 14, height: 14)
                Text("第\(island.rawValue)岛 · \(island.title)")
                    .font(.system(size: 19, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.22, green: 0.22, blue: 0.36))
                    .lineLimit(1)
            }
            .padding(.horizontal, 12)

            LazyHGrid(
                rows: Array(repeating: GridItem(.flexible(), spacing: 14), count: metrics.rows),
                spacing: 14
            ) {
                ForEach(islandLevels) { level in
                    levelTile(level, tileHeight: metrics.tileHeight)
                        .id(level.id)
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color.white.opacity(0.72))
                    .overlay(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .stroke(island.swiftUIColor.opacity(0.45), lineWidth: 3)
                    )
            )
        }
    }

    private func levelTile(_ level: LevelDefinition, tileHeight: CGFloat) -> some View {
        let unlocked = progressManager.isLevelUnlocked(level.id)
        let stars = progressManager.stars(for: level.id)
        let isNextCurrent = (level.id == progressManager.highestUnlockedLevel)

        return Button {
            if unlocked {
                narrator.playMatchChime()
                onSelectLevel(level)
            } else {
                narrator.playSoftNudge()
                narrator.speak("先完成前面的关卡，就能解锁第\(level.id)关啦！")
            }
        } label: {
            VStack(spacing: 4) {
                ZStack {
                    Circle()
                        .fill(
                            unlocked
                                ? level.guardian.mainColor.opacity(0.22)
                                : Color.gray.opacity(0.14)
                        )
                        .frame(width: tileHeight * 0.50, height: tileHeight * 0.50)

                    if unlocked {
                        Text("\(level.id)")
                            .font(.system(size: tileHeight * 0.26, weight: .heavy, design: .rounded))
                            .foregroundStyle(level.guardian.capeSwiftUIColor)
                    } else {
                        Image(systemName: "lock.fill")
                            .font(.system(size: tileHeight * 0.22))
                            .foregroundStyle(.gray)
                    }
                }

                // Visual star badge row
                HStack(spacing: 3) {
                    ForEach(1...3, id: \.self) { starIndex in
                        Image(systemName: starIndex <= stars ? "star.fill" : "star")
                            .font(.system(size: 12))
                            .foregroundStyle(starIndex <= stars ? .yellow : .gray.opacity(0.35))
                    }
                }
            }
            .frame(width: tileHeight * 1.08, height: tileHeight)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(unlocked ? Color.white : Color.white.opacity(0.55))
                    .overlay(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .stroke(
                                isNextCurrent ? RainbowPalette.rainbowLinearGradient : LinearGradient(colors: [level.island.swiftUIColor.opacity(0.5)], startPoint: .top, endPoint: .bottom),
                                lineWidth: isNextCurrent ? 4 : 2
                            )
                    )
                    .shadow(color: unlocked ? level.guardian.mainColor.opacity(0.22) : .clear, radius: 6, y: 3)
            )
        }
        .buttonStyle(GlossyToyButtonStyle())
    }

    private var parentToolsSheet: some View {
        VStack(spacing: 20) {
            Text("家长管理工具")
                .font(.system(size: 24, weight: .heavy, design: .rounded))

            Toggle(
                "预览全部 30 个关卡（跳过逐关解锁）",
                isOn: Binding(
                    get: { progressManager.isParentPreviewAllEnabled },
                    set: { newValue in
                        progressManager.isParentPreviewAllEnabled = newValue
                        refreshToken = UUID()
                    }
                )
            )
            .padding()
            .background(RoundedRectangle(cornerRadius: 16).fill(Color.gray.opacity(0.1)))

            Button(role: .destructive) {
                progressManager.resetAllProgress()
                refreshToken = UUID()
                showParentSheet = false
            } label: {
                Text("重置所有通关进度")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)

            Button("关闭") {
                showParentSheet = false
            }
            .font(.system(size: 18, weight: .bold, design: .rounded))
        }
        .padding(32)
    }
}
