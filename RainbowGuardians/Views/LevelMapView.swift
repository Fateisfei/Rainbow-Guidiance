import SwiftUI

/// Horizontal landscape rainbow path: 1-3 岁按 5 座岛分组，4-6 岁按单元分组，
/// 6-12 岁按教材年级册分组，全部由 `LevelRoadmap` 决定。
struct LevelMapView: View {
    let subject: Subject
    let ageGroup: AgeGroup
    let progressManager: ProgressManager
    @ObservedObject var narrator: VoiceNarrator
    let onSelectLevel: (LevelDefinition) -> Void
    let onBackHome: () -> Void

    @State private var refreshToken = UUID()
    @State private var showParentSheet = false
    @State private var showRestartConfirm = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                RainbowPalette.skyGradient.ignoresSafeArea()

                VStack(spacing: 12) {
                    topBar

                    ScrollViewReader { proxy in
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 18) {
                                ForEach(Array(groups.enumerated()), id: \.element.id) { index, group in
                                    islandSection(group, index: index, metrics: gridMetrics(for: geo.size))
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
        .overlay {
            if showRestartConfirm {
                restartConfirmOverlay
            }
        }
        .sheet(isPresented: $showParentSheet) {
            parentToolsSheet
        }
    }

    /// In-app confirmation card: bigger touch targets and a far clearer "this erases
    /// everything" message than the small system alert, which also re-laid out the map.
    /// Scales down on short iPhone landscape so the action buttons stay fully visible.
    private var restartConfirmOverlay: some View {
        GeometryReader { geo in
            let compact = LandscapeChrome.isCompactHeight(geo.size.height)
            let scale = LandscapeChrome.fitScale(
                contentHeight: compact ? 360 : 420,
                in: geo.size.height,
                floor: 0.7
            )

            ZStack {
                Color.black.opacity(0.38)
                    .ignoresSafeArea()
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation(.easeOut(duration: 0.18)) { showRestartConfirm = false }
                    }

                VStack(spacing: compact ? 10 : 16) {
                    Image(systemName: "arrow.counterclockwise.circle.fill")
                        .font(.system(size: compact ? 36 : 46))
                        .foregroundStyle(Color(red: 0.94, green: 0.55, blue: 0.28))

                    Text("确定要重新开始吗？")
                        .font(.system(size: compact ? 24 : 30, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))
                        .multilineTextAlignment(.center)
                        .minimumScaleFactor(0.8)

                    Text("重新开始会清除宝宝现在所有的过关记录和星星，彩虹护卫队要回到第 1 关重新出发。清空后没办法找回哦。")
                        .font(.system(size: compact ? 15 : 19, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color(red: 0.34, green: 0.32, blue: 0.46))
                        .multilineTextAlignment(.center)
                        .lineSpacing(compact ? 2 : 3)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: min(460, geo.size.width - 80))

                    HStack(spacing: compact ? 12 : 18) {
                        Button {
                            withAnimation(.easeOut(duration: 0.18)) {
                                showRestartConfirm = false
                            }
                            narrator.speakMapContinue()
                        } label: {
                            Text("再想想")
                                .font(.system(size: compact ? 18 : 22, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(minWidth: compact ? 120 : 170, minHeight: compact ? 48 : 60)
                                .padding(.horizontal, 12)
                                .background(Capsule().fill(Color.blue.opacity(0.85)))
                                .shadow(color: .blue.opacity(0.3), radius: 8, y: 4)
                        }
                        .buttonStyle(GlossyToyButtonStyle())

                        Button {
                            withAnimation(.easeOut(duration: 0.18)) {
                                showRestartConfirm = false
                            }
                            restartFromScratch()
                        } label: {
                            Text("清空记录，从头开始")
                                .font(.system(size: compact ? 16 : 22, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(minWidth: compact ? 160 : 250, minHeight: compact ? 48 : 60)
                                .padding(.horizontal, 12)
                                .background(Capsule().fill(Color(red: 0.93, green: 0.42, blue: 0.36)))
                                .shadow(color: Color(red: 0.93, green: 0.42, blue: 0.36).opacity(0.32), radius: 8, y: 4)
                        }
                        .buttonStyle(GlossyToyButtonStyle())
                    }
                    .padding(.top, 4)
                }
                .padding(.horizontal, compact ? 24 : 44)
                .padding(.vertical, compact ? 20 : 34)
                .background(
                    RoundedRectangle(cornerRadius: compact ? 28 : 36, style: .continuous)
                        .fill(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: compact ? 28 : 36, style: .continuous)
                                .stroke(RainbowPalette.rainbowLinearGradient, lineWidth: compact ? 4 : 5)
                        )
                        .shadow(color: .black.opacity(0.22), radius: 26, y: 12)
                )
                .scaleEffect(scale, anchor: .center)
                .frame(maxWidth: min(620, geo.size.width - 24))
                .padding(.horizontal, 12)
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .transition(.opacity)
    }

    private func restartFromScratch() {
        narrator.stopSpeaking()
        progressManager.resetAllProgress()
        refreshToken = UUID()
        narrator.playSoftNudge()
        narrator.speakMapRestart()
    }

    private var topBar: some View {
        GeometryReader { geo in
            let compact = LandscapeChrome.isCompactDevice || geo.size.width < 780

            HStack(spacing: compact ? 8 : 14) {
                Button {
                    narrator.playMatchChime()
                    onBackHome()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                        if !compact { Text("首页") }
                    }
                    .font(.system(size: compact ? 16 : 18, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, compact ? 12 : 18)
                    .padding(.vertical, compact ? 8 : 10)
                    .background(Capsule().fill(Color.blue.opacity(0.8)))
                }
                .buttonStyle(GlossyToyButtonStyle())
                .accessibilityLabel("首页")

                VStack(alignment: .leading, spacing: 2) {
                    Text("\(subject.title) · \(ageGroup.rawValue)岁 · \(progressManager.totalLevels) 关")
                        .font(.system(size: compact ? 16 : 22, weight: .heavy, design: .rounded))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                    if !compact {
                        Text(ageGroup.trackDescription(for: subject))
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }
                .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))

                Spacer(minLength: 4)

                HStack(spacing: 6) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text("\(progressManager.totalStarsEarned) / \(progressManager.totalLevels * 3)")
                        .font(.system(size: compact ? 14 : 18, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.28, green: 0.24, blue: 0.38))
                        .lineLimit(1)
                }
                .padding(.horizontal, compact ? 10 : 16)
                .padding(.vertical, compact ? 6 : 8)
                .background(Capsule().fill(Color.white.opacity(0.9)))
                .shadow(color: .black.opacity(0.08), radius: 4, y: 2)

                Button {
                    narrator.playSoftNudge()
                    narrator.speakMapConfirm()
                    showRestartConfirm = true
                } label: {
                    Label(compact ? "重来" : "重新开始", systemImage: "arrow.counterclockwise")
                        .font(.system(size: compact ? 13 : 15, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.78, green: 0.32, blue: 0.24))
                        .padding(.horizontal, compact ? 10 : 14)
                        .padding(.vertical, compact ? 7 : 9)
                        .background(Capsule().fill(Color.white.opacity(0.9)))
                        .overlay(
                            Capsule().stroke(Color(red: 0.95, green: 0.72, blue: 0.66), lineWidth: 1.5)
                        )
                }
                .buttonStyle(GlossyToyButtonStyle())
                .accessibilityHint("会清除所有过关记录并回到第1关，需要再次确认")

                Group {
                    if compact {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 14, weight: .bold))
                    } else {
                        Label("家长", systemImage: "gearshape.fill")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                    }
                }
                .foregroundStyle(.secondary)
                .padding(.horizontal, compact ? 10 : 14)
                .padding(.vertical, compact ? 7 : 9)
                .background(Capsule().fill(Color.white.opacity(0.75)))
                .accessibilityLabel("家长")
                .onLongPressGesture(minimumDuration: 1.0) {
                    showParentSheet = true
                }
            }
            .padding(.horizontal, compact ? 12 : 24)
            .frame(width: geo.size.width, height: geo.size.height, alignment: .center)
        }
        .frame(height: 56)
    }

    /// Islands are laid out vertically in rows of 2 so several islands fit on one iPad
    /// landscape screen (30 levels = 2 screens instead of 5 long swipes).
    private struct IslandGridMetrics {
        let tileHeight: CGFloat
        let rows: Int
    }

    private func gridMetrics(for size: CGSize) -> IslandGridMetrics {
        // Reserve top bar + paddings; remaining height drives tile size so iPhone
        // landscape does not clip the bottom row of level tiles.
        let reservedChrome: CGFloat = LandscapeChrome.isCompactDevice ? 72 : 96
        let available = max(180, size.height - reservedChrome)
        let rows = available >= 420 ? 3 : 2
        let tileHeight = max(LandscapeChrome.isCompactDevice ? 78 : 96, (available - 72) / CGFloat(rows))
        return IslandGridMetrics(tileHeight: min(tileHeight, 190), rows: rows)
    }

    private var groups: [LevelGroup] { LevelRoadmap.groups(for: ageGroup, subject: subject) }

    private func islandSection(_ group: LevelGroup, index: Int, metrics: IslandGridMetrics) -> some View {
        let groupLevels = group.levels
        return VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Circle()
                    .fill(Color(red: group.accentColor.red, green: group.accentColor.green, blue: group.accentColor.blue))
                    .frame(width: 14, height: 14)
                VStack(alignment: .leading, spacing: 2) {
                    Text(ageGroup == .oneToThree && subject == .mathematics ? "第\(index + 1)岛 · \(group.title)" : group.title)
                        .font(.system(size: 19, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.22, green: 0.22, blue: 0.36))
                        .lineLimit(1)
                    Text(group.subtitle)
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            .padding(.horizontal, 12)

            LazyHGrid(
                rows: Array(repeating: GridItem(.flexible(), spacing: 14), count: metrics.rows),
                spacing: 14
            ) {
                ForEach(groupLevels) { level in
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
                            .stroke(Color(red: group.accentColor.red, green: group.accentColor.green, blue: group.accentColor.blue).opacity(0.45), lineWidth: 3)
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
                narrator.speakLockedLevel(level.id, spokenOrdinal: LevelRoadmap.ordinal(of: level, subject: subject))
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
                        Text("\(LevelRoadmap.ordinal(of: level, subject: subject))")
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
                "预览全部 \(progressManager.totalLevels) 个关卡（跳过逐关解锁）",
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

            // Same guarded flow as the map button: close the sheet, then ask again
            Button(role: .destructive) {
                showParentSheet = false
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                    showRestartConfirm = true
                }
            } label: {
                Text("清空记录，从第 1 关重来")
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
