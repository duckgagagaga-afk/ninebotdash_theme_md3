// Copyright (c) 2026 @duckgagagaga-afk
// SPDX-License-Identifier: GPL-3.0-only
// Embedded vector outlines extracted from Roboto Flex & Google Sans Flex (SIL Open Font License 1.1)

import Foundation

// @ninebot-theme
// id: md3_5inch
// version: 1.0.0
// minAppVersion: 1.7.0
// name: MD3 灵动五寸
// shortTag: MD3 五寸
// subtitle: 早8晚5深浅切换 · 环内实时挡位 · 原生波浪电量条
// description: 专为九号 5 寸仪表 (848×480) 打造的 Material Design 3 座舱主题：顶部 Native 状态栏恒定纯黑底色，08:00–16:59 自动日间浅色 / 17:00–07:59 自动夜间深色；内嵌 Roboto Flex 超粗车速数字、单胶囊实时挡位、滑动 kW 功率滚轮、Google Sans 单行胎压与 Android SquigglyProgress 等幅波浪电量条。
// author: @duckgagagaga-afk
// authorUrl: https://github.com/duckgagagaga-afk
// license: GPL-3.0-only
// appearance: dark
// brands: ninebot
// screens: 5inch
// tags: minimal, navigation
// entry: drawMd3ExpressiveTheme
// reactive: false
// navigation: true
// mapBackdrop: true
// continuousDynamic: false
// usesGear: true
// requiresNinebotBLE: false
// customWallpaper: false

private let MD3_FACE_SPEED = 0
private let MD3_FACE_GEAR = 1
private let MD3_FACE_UIBOLD = 2
private let MD3_FACE_UISUB = 3

private let MD3_ALIGN_LEFT = 0
private let MD3_ALIGN_CENTER = 1
private let MD3_ALIGN_RIGHT = 2

private struct Md3Tokens {
    let surface: DashColor
    let surfaceContainerHigh: DashColor
    let surfaceContainerActive: DashColor
    let onSurface: DashColor
    let onSurfaceVariant: DashColor
    let primary: DashColor
    let onPrimary: DashColor
    let primaryTrack: DashColor
    let secondaryContainer: DashColor
    let onSecondaryContainer: DashColor
    let regenAccent: DashColor
    let error: DashColor
}

private final class Md3RuntimeState {
    var initialized: Bool = false
    var drumKw: Double = 0.0
    var batWaveMix: Double = 0.0
    var waveAngle: Double = 0.0
    var gearPop: Double = 0.0
    var lastGearLabel: String = ""
}

private final class Md3GlyphBank {
    var speedPaths: [DashPath] = []
    var speedAdvs: [Double] = []
    var gearPaths: [DashPath] = []
    var gearAdvs: [Double] = []
    var uiBoldPaths: [DashPath] = []
    var uiBoldAdvs: [Double] = []
    var uiSubPaths: [DashPath] = []
    var uiSubAdvs: [Double] = []
    var pinIcon: DashPath = DashPath()
    var stopwatchIcon: DashPath = DashPath()
}

private func makeMd3LightTokens() -> Md3Tokens {
    return Md3Tokens(
        surface: rgba(251.0, 251.0, 252.0),
        surfaceContainerHigh: rgba(233.0, 236.0, 239.0),
        surfaceContainerActive: rgba(254.0, 254.0, 254.0),
        onSurface: rgba(25.0, 29.0, 31.0),
        onSurfaceVariant: rgba(64.0, 79.0, 89.0),
        primary: rgba(7.0, 107.0, 176.0),
        onPrimary: rgba(255.0, 255.0, 255.0),
        primaryTrack: rgba(213.0, 230.0, 241.0),
        secondaryContainer: rgba(209.0, 221.0, 240.0),
        onSecondaryContainer: rgba(20.0, 32.0, 51.0),
        regenAccent: rgba(0.0, 110.0, 61.0),
        error: rgba(186.0, 26.0, 26.0)
    )
}

private func makeMd3DarkTokens() -> Md3Tokens {
    return Md3Tokens(
        surface: rgba(17.0, 21.0, 24.0),
        surfaceContainerHigh: rgba(33.0, 42.0, 49.0),
        surfaceContainerActive: rgba(44.0, 58.0, 68.0),
        onSurface: rgba(238.0, 240.0, 242.0),
        onSurfaceVariant: rgba(189.0, 201.0, 209.0),
        primary: rgba(128.0, 200.0, 250.0),
        onPrimary: rgba(14.0, 40.0, 57.0),
        primaryTrack: rgba(37.0, 69.0, 90.0),
        secondaryContainer: rgba(32.0, 57.0, 96.0),
        onSecondaryContainer: rgba(227.0, 233.0, 242.0),
        regenAccent: rgba(74.0, 222.0, 128.0),
        error: rgba(255.0, 180.0, 171.0)
    )
}

private func makeMd3NavPalette() -> DashThemePalette {
    return DashThemePalette(
        isDark: true,
        bgPrimary: rgba(17.0, 21.0, 24.0),
        surfaceFill: rgba(33.0, 42.0, 49.0),
        surfaceStroke: rgba(146.0, 204.0, 255.0, 0.35),
        trackFill: rgba(255.0, 255.0, 255.0, 0.14),
        textPrimary: rgba(238.0, 240.0, 242.0),
        textSecondary: rgba(189.0, 201.0, 209.0),
        textMuted: rgba(140.0, 160.0, 184.0),
        accentPrimary: rgba(128.0, 200.0, 250.0),
        accentSecondary: rgba(74.0, 222.0, 128.0),
        accentWarn: rgba(255.0, 174.0, 42.0),
        accentDanger: rgba(255.0, 180.0, 171.0),
        accentRegen: rgba(74.0, 222.0, 128.0)
    )
}

private func md3BuildPinIcon() -> DashPath {
    let p = DashPath()
    p.moveTo(15.00, 2.50)
    p.quadTo(12.38, 2.50, 10.22, 3.78)
    p.quadTo(8.06, 5.06, 6.78, 7.22)
    p.quadTo(5.50, 9.38, 5.50, 12.00)
    p.quadTo(5.50, 14.06, 6.34, 16.11)
    p.quadTo(7.17, 18.16, 8.43, 20.01)
    p.quadTo(9.68, 21.86, 10.97, 23.34)
    p.quadTo(12.27, 24.82, 13.22, 25.74)
    p.quadTo(14.18, 26.66, 14.37, 26.83)
    p.quadTo(15.00, 27.37, 15.63, 26.83)
    p.quadTo(15.83, 26.66, 16.78, 25.74)
    p.quadTo(17.73, 24.82, 19.03, 23.34)
    p.quadTo(20.32, 21.86, 21.57, 20.01)
    p.quadTo(22.83, 18.16, 23.66, 16.11)
    p.quadTo(24.50, 14.05, 24.50, 12.00)
    p.quadTo(24.50, 9.38, 23.22, 7.22)
    p.quadTo(21.94, 5.06, 19.78, 3.78)
    p.quadTo(17.62, 2.50, 15.00, 2.50)
    p.close()
    p.moveTo(15.00, 15.60)
    p.quadTo(13.51, 15.60, 12.45, 14.55)
    p.quadTo(11.40, 13.49, 11.40, 12.00)
    p.quadTo(11.40, 10.51, 12.45, 9.45)
    p.quadTo(13.51, 8.40, 15.00, 8.40)
    p.quadTo(16.49, 8.40, 17.55, 9.45)
    p.quadTo(18.60, 10.51, 18.60, 12.00)
    p.quadTo(18.60, 13.49, 17.55, 14.55)
    p.quadTo(16.49, 15.60, 15.00, 15.60)
    p.close()
    return p
}

private func md3BuildStopwatchIcon() -> DashPath {
    let p = DashPath()
    p.moveTo(11.50, 2.20)
    p.lineTo(18.50, 2.20)
    p.quadTo(19.03, 2.20, 19.41, 2.59)
    p.quadTo(19.80, 2.97, 19.80, 3.50)
    p.quadTo(19.80, 4.03, 19.41, 4.41)
    p.quadTo(19.03, 4.80, 18.50, 4.80)
    p.lineTo(11.50, 4.80)
    p.quadTo(10.98, 4.80, 10.59, 4.41)
    p.quadTo(10.20, 4.03, 10.20, 3.50)
    p.quadTo(10.20, 2.97, 10.59, 2.59)
    p.quadTo(10.98, 2.20, 11.50, 2.20)
    p.close()
    p.moveTo(15.00, 6.20)
    p.quadTo(12.35, 6.20, 10.17, 7.50)
    p.quadTo(7.99, 8.79, 6.70, 10.97)
    p.quadTo(5.40, 13.15, 5.40, 15.80)
    p.quadTo(5.40, 18.45, 6.70, 20.63)
    p.quadTo(7.99, 22.81, 10.17, 24.10)
    p.quadTo(12.35, 25.40, 15.00, 25.40)
    p.quadTo(17.65, 25.40, 19.83, 24.10)
    p.quadTo(22.01, 22.81, 23.30, 20.63)
    p.quadTo(24.60, 18.45, 24.60, 15.80)
    p.quadTo(24.60, 14.22, 24.11, 12.76)
    p.quadTo(23.62, 11.30, 22.80, 10.10)
    p.lineTo(24.10, 8.80)
    p.quadTo(24.48, 8.43, 24.48, 7.90)
    p.quadTo(24.48, 7.38, 24.10, 7.00)
    p.quadTo(23.73, 6.62, 23.20, 6.62)
    p.quadTo(22.68, 6.62, 22.30, 7.00)
    p.lineTo(20.80, 8.50)
    p.quadTo(19.60, 7.45, 18.12, 6.82)
    p.quadTo(16.65, 6.20, 15.00, 6.20)
    p.close()
    p.moveTo(15.00, 9.10)
    p.quadTo(16.85, 9.10, 18.37, 10.00)
    p.quadTo(19.89, 10.91, 20.80, 12.43)
    p.quadTo(21.70, 13.95, 21.70, 15.80)
    p.quadTo(21.70, 17.65, 20.80, 19.17)
    p.quadTo(19.89, 20.69, 18.37, 21.60)
    p.quadTo(16.85, 22.50, 15.00, 22.50)
    p.quadTo(13.15, 22.50, 11.63, 21.60)
    p.quadTo(10.11, 20.69, 9.20, 19.17)
    p.quadTo(8.30, 17.65, 8.30, 15.80)
    p.quadTo(8.30, 13.95, 9.20, 12.43)
    p.quadTo(10.11, 10.91, 11.63, 10.00)
    p.quadTo(13.15, 9.10, 15.00, 9.10)
    p.close()
    p.moveTo(15.00, 11.20)
    p.quadTo(14.48, 11.20, 14.09, 11.59)
    p.quadTo(13.70, 11.98, 13.70, 12.50)
    p.lineTo(13.70, 16.10)
    p.quadTo(13.70, 16.77, 14.20, 17.10)
    p.lineTo(16.70, 18.90)
    p.quadTo(17.15, 19.20, 17.68, 19.12)
    p.quadTo(18.20, 19.05, 18.50, 18.60)
    p.quadTo(18.80, 18.15, 18.72, 17.62)
    p.quadTo(18.65, 17.10, 18.20, 16.80)
    p.lineTo(16.30, 15.40)
    p.lineTo(16.30, 12.50)
    p.quadTo(16.30, 11.98, 15.91, 11.59)
    p.quadTo(15.52, 11.20, 15.00, 11.20)
    p.close()
    return p
}

private func md3Path_Speed_0() -> DashPath {
    let p = DashPath()
    p.moveTo(15.17, -316.11)
    p.quadTo(15.17, -153.82, 110.82, -71.64)
    p.quadTo(206.48, 10.53, 380.55, 10.53)
    p.quadTo(538.52, 10.53, 641.83, -69.52)
    p.quadTo(745.15, -149.57, 745.15, -315.73)
    p.lineTo(745.15, -402.72)
    p.quadTo(745.15, -561.68, 648.18, -641.57)
    p.quadTo(551.21, -721.47, 380.55, -721.47)
    p.quadTo(208.43, -721.47, 111.80, -639.23)
    p.quadTo(15.17, -556.99, 15.17, -402.33)
    p.close()
    p.moveTo(307.54, -273.24)
    p.lineTo(307.54, -440.84)
    p.quadTo(307.54, -488.07, 325.70, -508.59)
    p.quadTo(343.85, -529.11, 380.55, -529.11)
    p.quadTo(416.57, -529.11, 435.35, -508.40)
    p.quadTo(454.14, -487.69, 454.14, -440.46)
    p.lineTo(454.14, -272.85)
    p.quadTo(454.14, -223.73, 435.74, -200.88)
    p.quadTo(417.34, -178.03, 380.55, -178.03)
    p.quadTo(343.09, -178.03, 325.31, -200.88)
    p.quadTo(307.54, -223.73, 307.54, -273.24)
    p.close()
    return p
}
private func md3Path_Speed_1() -> DashPath {
    let p = DashPath()
    p.moveTo(324.15, 0.00)
    p.lineTo(618.20, 0.00)
    p.lineTo(618.20, -708.05)
    p.lineTo(368.69, -708.05)
    p.lineTo(78.12, -624.06)
    p.lineTo(78.12, -391.26)
    p.lineTo(324.15, -460.12)
    p.close()
    return p
}
private func md3Path_Speed_2() -> DashPath {
    let p = DashPath()
    p.moveTo(25.65, 0.00)
    p.lineTo(726.93, 0.00)
    p.lineTo(726.93, -207.48)
    p.lineTo(469.43, -207.48)
    p.lineTo(575.95, -271.21)
    p.quadTo(630.09, -304.55, 668.01, -357.54)
    p.quadTo(705.92, -410.53, 705.54, -491.59)
    p.quadTo(704.56, -594.43, 623.57, -657.95)
    p.quadTo(542.58, -721.47, 370.82, -721.47)
    p.quadTo(211.50, -721.47, 118.67, -648.79)
    p.quadTo(25.84, -576.11, 25.84, -481.02)
    p.lineTo(25.84, -421.84)
    p.lineTo(319.63, -421.84)
    p.lineTo(319.63, -452.15)
    p.quadTo(319.63, -502.86, 331.51, -516.31)
    p.quadTo(343.39, -529.77, 368.06, -529.77)
    p.quadTo(387.71, -529.77, 399.99, -521.55)
    p.quadTo(412.27, -513.33, 412.08, -483.20)
    p.quadTo(412.27, -456.17, 396.64, -436.27)
    p.quadTo(381.00, -416.36, 357.49, -401.75)
    p.lineTo(25.65, -167.63)
    p.close()
    return p
}
private func md3Path_Speed_3() -> DashPath {
    let p = DashPath()
    p.moveTo(22.83, -223.81)
    p.quadTo(22.83, -111.33, 120.24, -50.40)
    p.quadTo(217.64, 10.53, 382.19, 10.53)
    p.quadTo(546.74, 10.53, 643.99, -54.94)
    p.quadTo(741.24, -120.41, 741.24, -214.36)
    p.quadTo(741.24, -281.84, 698.95, -321.53)
    p.quadTo(656.67, -361.22, 605.95, -372.56)
    p.lineTo(605.95, -374.51)
    p.quadTo(660.78, -398.93, 692.01, -436.77)
    p.quadTo(723.25, -474.61, 723.25, -523.93)
    p.quadTo(723.25, -611.82, 635.15, -666.64)
    p.quadTo(547.05, -721.47, 382.86, -721.47)
    p.quadTo(224.79, -721.47, 129.78, -660.78)
    p.quadTo(34.77, -600.10, 34.98, -486.33)
    p.lineTo(34.98, -445.10)
    p.lineTo(309.42, -445.10)
    p.lineTo(309.42, -476.56)
    p.quadTo(309.42, -502.95, 325.42, -518.55)
    p.quadTo(341.41, -534.16, 374.20, -534.16)
    p.quadTo(403.02, -534.16, 419.97, -524.17)
    p.quadTo(436.92, -514.18, 436.92, -487.30)
    p.quadTo(436.92, -459.51, 416.66, -447.08)
    p.quadTo(396.39, -434.65, 364.42, -434.65)
    p.lineTo(280.25, -434.65)
    p.lineTo(280.25, -293.87)
    p.lineTo(365.80, -293.87)
    p.quadTo(409.01, -293.87, 427.31, -282.01)
    p.quadTo(445.61, -270.15, 445.61, -237.48)
    p.quadTo(445.61, -199.81, 427.13, -188.63)
    p.quadTo(408.64, -177.46, 378.36, -177.46)
    p.quadTo(345.55, -177.46, 326.09, -190.97)
    p.quadTo(306.63, -204.48, 305.65, -235.35)
    p.lineTo(305.65, -282.65)
    p.lineTo(22.83, -282.65)
    p.close()
    return p
}
private func md3Path_Speed_4() -> DashPath {
    let p = DashPath()
    p.moveTo(381.05, 0.00)
    p.lineTo(643.85, 0.00)
    p.lineTo(643.85, -710.94)
    p.lineTo(415.56, -710.94)
    p.lineTo(23.20, -309.49)
    p.lineTo(23.20, -106.93)
    p.lineTo(738.27, -106.93)
    p.lineTo(738.27, -326.85)
    p.lineTo(519.04, -326.85)
    p.lineTo(505.37, -315.17)
    p.lineTo(296.42, -315.17)
    p.lineTo(391.72, -407.63)
    p.lineTo(395.62, -407.63)
    p.lineTo(395.62, -173.34)
    p.lineTo(381.05, -166.50)
    p.close()
    return p
}
private func md3Path_Speed_5() -> DashPath {
    let p = DashPath()
    p.moveTo(20.86, -229.52)
    p.quadTo(20.48, -114.97, 118.54, -52.22)
    p.quadTo(216.60, 10.53, 384.63, 10.53)
    p.quadTo(563.94, 10.53, 648.98, -64.69)
    p.quadTo(734.02, -139.91, 734.21, -260.06)
    p.quadTo(734.02, -370.87, 658.82, -430.12)
    p.quadTo(583.62, -489.37, 463.07, -489.37)
    p.quadTo(408.33, -489.37, 363.10, -480.83)
    p.quadTo(317.88, -472.28, 282.47, -458.40)
    p.lineTo(285.74, -502.81)
    p.lineTo(687.10, -498.06)
    p.lineTo(687.10, -710.94)
    p.lineTo(80.20, -710.94)
    p.lineTo(35.95, -322.74)
    p.lineTo(311.13, -283.46)
    p.quadTo(318.72, -299.56, 335.43, -309.03)
    p.quadTo(352.14, -318.50, 381.98, -318.50)
    p.quadTo(411.52, -318.50, 426.87, -306.25)
    p.quadTo(442.22, -293.99, 442.22, -251.18)
    p.quadTo(442.22, -205.80, 426.39, -191.82)
    p.quadTo(410.57, -177.84, 380.49, -177.84)
    p.quadTo(345.60, -177.84, 326.57, -191.88)
    p.quadTo(307.54, -205.91, 307.54, -239.29)
    p.lineTo(307.54, -273.58)
    p.lineTo(20.86, -274.77)
    p.close()
    return p
}
private func md3Path_Speed_6() -> DashPath {
    let p = DashPath()
    p.moveTo(22.93, -290.69)
    p.quadTo(22.93, -139.12, 120.21, -64.39)
    p.quadTo(217.50, 10.34, 380.64, 10.34)
    p.quadTo(536.05, 10.34, 640.21, -59.94)
    p.quadTo(744.38, -130.23, 744.38, -250.53)
    p.quadTo(744.76, -362.58, 679.42, -414.06)
    p.quadTo(614.08, -465.54, 507.33, -465.54)
    p.quadTo(427.97, -465.54, 356.89, -418.72)
    p.quadTo(285.81, -371.89, 285.81, -263.05)
    p.lineTo(312.86, -262.07)
    p.quadTo(312.86, -302.77, 331.74, -315.15)
    p.quadTo(350.61, -327.52, 386.76, -327.52)
    p.quadTo(423.68, -327.52, 438.52, -312.46)
    p.quadTo(453.36, -297.39, 453.36, -261.37)
    p.quadTo(453.36, -201.40, 435.13, -189.23)
    p.quadTo(416.90, -177.05, 383.17, -177.05)
    p.quadTo(350.89, -177.05, 332.37, -189.04)
    p.quadTo(313.84, -201.02, 313.84, -257.81)
    p.lineTo(313.84, -267.58)
    p.quadTo(313.84, -419.12, 382.94, -459.03)
    p.quadTo(452.03, -498.94, 601.59, -498.94)
    p.lineTo(651.39, -498.94)
    p.lineTo(651.39, -720.70)
    p.lineTo(590.04, -720.70)
    p.quadTo(310.56, -720.70, 166.74, -614.74)
    p.quadTo(22.93, -508.77, 22.93, -332.85)
    p.close()
    return p
}
private func md3Path_Speed_7() -> DashPath {
    let p = DashPath()
    p.moveTo(138.81, 0.00)
    p.lineTo(445.03, 0.00)
    p.lineTo(707.59, -497.74)
    p.lineTo(707.59, -710.94)
    p.lineTo(35.56, -710.94)
    p.lineTo(35.56, -485.63)
    p.lineTo(407.39, -485.63)
    p.close()
    return p
}
private func md3Path_Speed_8() -> DashPath {
    let p = DashPath()
    p.moveTo(23.98, -209.36)
    p.quadTo(23.98, -108.93, 118.35, -49.29)
    p.quadTo(212.71, 10.34, 381.21, 10.34)
    p.quadTo(547.91, 10.34, 642.46, -49.29)
    p.quadTo(737.02, -108.93, 737.02, -209.36)
    p.quadTo(737.02, -276.25, 691.98, -318.79)
    p.quadTo(646.94, -361.33, 599.24, -373.24)
    p.lineTo(599.24, -375.19)
    p.quadTo(654.08, -394.43, 685.11, -432.94)
    p.quadTo(716.14, -471.46, 716.14, -529.39)
    p.quadTo(716.14, -614.22, 629.43, -667.75)
    p.quadTo(542.72, -721.28, 381.21, -721.28)
    p.quadTo(217.79, -721.28, 131.32, -667.75)
    p.quadTo(44.85, -614.22, 44.85, -529.39)
    p.quadTo(44.85, -471.46, 76.08, -434.82)
    p.quadTo(107.31, -398.18, 163.48, -375.00)
    p.lineTo(163.48, -373.05)
    p.quadTo(115.78, -360.54, 69.88, -318.64)
    p.quadTo(23.98, -276.74, 23.98, -209.36)
    p.close()
    p.moveTo(318.54, -237.75)
    p.quadTo(318.54, -279.51, 333.57, -289.41)
    p.quadTo(348.60, -299.32, 381.70, -299.32)
    p.quadTo(414.31, -299.32, 428.58, -289.22)
    p.quadTo(442.84, -279.12, 442.84, -238.24)
    p.quadTo(442.84, -195.06, 427.03, -183.91)
    p.quadTo(411.23, -172.77, 380.72, -172.77)
    p.quadTo(350.71, -172.77, 334.63, -183.78)
    p.quadTo(318.54, -194.79, 318.54, -237.75)
    p.close()
    p.moveTo(321.69, -481.13)
    p.quadTo(321.69, -513.18, 337.73, -524.55)
    p.quadTo(353.77, -535.92, 380.72, -535.92)
    p.quadTo(407.78, -535.92, 422.86, -524.55)
    p.quadTo(437.95, -513.18, 437.95, -481.13)
    p.quadTo(437.95, -445.80, 425.60, -436.04)
    p.quadTo(413.25, -426.27, 380.72, -426.27)
    p.quadTo(349.67, -426.27, 335.68, -436.04)
    p.quadTo(321.69, -445.80, 321.69, -481.13)
    p.close()
    return p
}
private func md3Path_Speed_9() -> DashPath {
    let p = DashPath()
    p.moveTo(16.92, -460.22)
    p.quadTo(16.53, -349.14, 81.63, -295.39)
    p.quadTo(146.72, -241.64, 252.99, -241.64)
    p.quadTo(332.35, -241.64, 403.92, -288.66)
    p.quadTo(475.49, -335.68, 475.49, -444.52)
    p.lineTo(447.94, -444.13)
    p.quadTo(447.94, -405.28, 429.31, -392.32)
    p.quadTo(410.68, -379.37, 373.56, -379.37)
    p.quadTo(336.64, -379.37, 322.28, -395.01)
    p.quadTo(307.93, -410.66, 307.93, -449.37)
    p.quadTo(307.93, -506.86, 325.67, -519.13)
    p.quadTo(343.41, -531.40, 377.15, -531.40)
    p.quadTo(410.40, -531.40, 428.93, -519.08)
    p.quadTo(447.46, -506.76, 447.46, -452.93)
    p.lineTo(447.46, -438.63)
    p.quadTo(447.46, -286.60, 378.36, -246.15)
    p.quadTo(309.26, -205.70, 158.73, -206.29)
    p.lineTo(108.93, -206.29)
    p.lineTo(108.93, 11.13)
    p.lineTo(170.76, 11.13)
    p.quadTo(450.25, 10.93, 594.31, -95.28)
    p.quadTo(738.37, -201.49, 738.37, -377.89)
    p.lineTo(738.37, -420.06)
    p.quadTo(738.37, -571.62, 640.59, -646.36)
    p.quadTo(542.82, -721.09, 379.68, -721.09)
    p.quadTo(224.27, -721.09, 120.60, -650.80)
    p.quadTo(16.92, -580.52, 16.92, -460.22)
    p.close()
    return p
}
private func md3Path_Speed_10() -> DashPath {
    let p = DashPath()
    p.moveTo(32.11, -191.55)
    p.lineTo(432.76, -191.55)
    p.lineTo(432.76, -420.16)
    p.lineTo(32.11, -420.16)
    p.close()
    return p
}

private func md3Idx_Speed(_ ch: String) -> Int {
    switch ch {
    case "0": return 0
    case "1": return 1
    case "2": return 2
    case "3": return 3
    case "4": return 4
    case "5": return 5
    case "6": return 6
    case "7": return 7
    case "8": return 8
    case "9": return 9
    case "-": return 10
    case " ": return -2
    default: return -1
    }
}

private func md3Path_Gear_0() -> DashPath {
    let p = DashPath()
    p.moveTo(21.73, -360.90)
    p.quadTo(21.73, -175.84, 132.85, -82.08)
    p.quadTo(243.98, 11.68, 452.96, 11.68)
    p.quadTo(647.40, 11.68, 765.76, -78.31)
    p.quadTo(884.13, -168.31, 884.13, -359.94)
    p.lineTo(884.13, -366.29)
    p.quadTo(884.13, -548.88, 771.58, -635.75)
    p.quadTo(659.04, -722.62, 452.96, -722.62)
    p.quadTo(246.08, -722.62, 133.91, -633.63)
    p.quadTo(21.73, -544.65, 21.73, -365.41)
    p.close()
    p.moveTo(296.01, -354.90)
    p.lineTo(296.01, -372.15)
    p.quadTo(296.01, -463.92, 335.08, -501.81)
    p.quadTo(374.15, -539.70, 453.01, -539.70)
    p.quadTo(530.99, -539.70, 571.18, -501.37)
    p.quadTo(611.37, -463.04, 611.37, -371.28)
    p.lineTo(611.37, -353.94)
    p.quadTo(611.37, -256.19, 572.14, -211.65)
    p.quadTo(532.90, -167.11, 453.01, -167.11)
    p.quadTo(372.24, -167.11, 334.12, -211.65)
    p.quadTo(296.01, -256.19, 296.01, -354.90)
    p.close()
    return p
}
private func md3Path_Gear_1() -> DashPath {
    let p = DashPath()
    p.moveTo(405.83, 0.00)
    p.lineTo(680.26, 0.00)
    p.lineTo(680.26, -706.07)
    p.lineTo(448.33, -706.07)
    p.lineTo(122.33, -606.80)
    p.lineTo(122.33, -386.92)
    p.lineTo(405.83, -471.02)
    p.close()
    return p
}
private func md3Path_Gear_2() -> DashPath {
    let p = DashPath()
    p.moveTo(60.25, 0.00)
    p.lineTo(827.59, 0.00)
    p.lineTo(827.59, -171.62)
    p.lineTo(488.85, -171.62)
    p.lineTo(640.36, -257.36)
    p.quadTo(699.85, -290.41, 750.18, -343.14)
    p.quadTo(800.52, -395.87, 799.64, -483.07)
    p.quadTo(798.74, -583.54, 707.95, -653.08)
    p.quadTo(617.16, -722.62, 435.67, -722.62)
    p.quadTo(261.68, -722.62, 161.31, -646.42)
    p.quadTo(60.95, -570.22, 60.95, -459.46)
    p.lineTo(60.95, -431.77)
    p.lineTo(332.99, -431.77)
    p.lineTo(332.99, -457.74)
    p.quadTo(332.99, -508.22, 360.43, -525.07)
    p.quadTo(387.87, -541.92, 434.50, -541.92)
    p.quadTo(472.32, -541.92, 498.68, -529.64)
    p.quadTo(525.03, -517.37, 524.64, -480.99)
    p.quadTo(525.11, -450.21, 501.24, -426.56)
    p.quadTo(477.37, -402.90, 443.43, -382.50)
    p.lineTo(60.25, -147.28)
    p.close()
    return p
}
private func md3Path_Gear_3() -> DashPath {
    let p = DashPath()
    p.moveTo(47.70, -222.17)
    p.quadTo(47.70, -110.11, 157.07, -49.21)
    p.quadTo(266.44, 11.68, 455.36, 11.68)
    p.quadTo(644.05, 11.68, 750.39, -53.41)
    p.quadTo(856.73, -118.50, 856.73, -212.83)
    p.quadTo(856.73, -280.93, 803.50, -321.38)
    p.quadTo(750.27, -361.82, 679.75, -372.80)
    p.lineTo(679.75, -374.75)
    p.quadTo(746.10, -398.30, 789.14, -436.23)
    p.quadTo(832.18, -474.15, 832.18, -525.45)
    p.quadTo(832.18, -613.20, 733.89, -667.91)
    p.quadTo(635.59, -722.62, 450.18, -722.62)
    p.quadTo(272.51, -722.62, 169.13, -662.42)
    p.quadTo(65.75, -602.21, 64.89, -490.29)
    p.lineTo(64.89, -452.74)
    p.lineTo(320.90, -452.74)
    p.lineTo(320.90, -481.34)
    p.quadTo(320.90, -509.61, 354.19, -527.81)
    p.quadTo(387.49, -546.01, 446.46, -546.01)
    p.quadTo(499.69, -546.01, 531.77, -532.93)
    p.quadTo(563.86, -519.85, 563.86, -491.51)
    p.quadTo(563.86, -456.90, 523.65, -441.69)
    p.quadTo(483.44, -426.47, 422.79, -426.47)
    p.lineTo(330.86, -426.47)
    p.lineTo(330.86, -302.78)
    p.lineTo(423.71, -302.78)
    p.quadTo(502.93, -302.78, 538.99, -288.53)
    p.quadTo(575.05, -274.27, 575.05, -235.35)
    p.quadTo(575.05, -192.59, 538.49, -179.05)
    p.quadTo(501.93, -165.51, 446.58, -165.51)
    p.quadTo(388.00, -165.51, 350.48, -181.61)
    p.quadTo(312.96, -197.71, 312.06, -231.17)
    p.lineTo(312.06, -273.24)
    p.lineTo(47.70, -273.24)
    p.close()
    return p
}
private func md3Path_Gear_4() -> DashPath {
    let p = DashPath()
    p.moveTo(482.88, 0.00)
    p.lineTo(729.07, 0.00)
    p.lineTo(729.07, -710.94)
    p.lineTo(511.99, -710.94)
    p.lineTo(48.75, -307.56)
    p.lineTo(48.75, -111.82)
    p.lineTo(859.23, -111.82)
    p.lineTo(859.23, -318.76)
    p.lineTo(611.65, -318.76)
    p.lineTo(597.93, -305.42)
    p.lineTo(320.28, -305.42)
    p.lineTo(497.60, -464.47)
    p.lineTo(501.50, -464.47)
    p.lineTo(501.50, -175.37)
    p.lineTo(482.88, -168.54)
    p.close()
    return p
}
private func md3Path_Gear_5() -> DashPath {
    let p = DashPath()
    p.moveTo(49.11, -230.28)
    p.quadTo(48.23, -118.48, 153.13, -53.44)
    p.quadTo(258.03, 11.60, 459.81, 11.60)
    p.quadTo(667.28, 11.60, 759.55, -64.42)
    p.quadTo(851.82, -140.45, 852.30, -257.65)
    p.quadTo(851.90, -364.17, 767.24, -428.48)
    p.quadTo(682.58, -492.79, 531.92, -492.79)
    p.quadTo(452.18, -492.79, 396.80, -483.08)
    p.quadTo(341.43, -473.37, 304.97, -459.53)
    p.lineTo(314.04, -530.28)
    p.lineTo(788.65, -530.14)
    p.lineTo(788.65, -710.94)
    p.lineTo(126.08, -710.94)
    p.lineTo(75.62, -332.00)
    p.lineTo(320.28, -288.48)
    p.quadTo(337.51, -306.93, 369.76, -321.41)
    p.quadTo(402.01, -335.89, 459.29, -335.89)
    p.quadTo(517.04, -335.89, 547.97, -317.89)
    p.quadTo(578.89, -299.90, 578.89, -255.81)
    p.quadTo(578.89, -211.64, 547.13, -189.06)
    p.quadTo(515.36, -166.47, 458.43, -166.47)
    p.quadTo(393.71, -166.47, 353.65, -184.04)
    p.quadTo(313.59, -201.61, 313.59, -239.24)
    p.lineTo(313.59, -263.59)
    p.lineTo(49.11, -263.62)
    p.close()
    return p
}
private func md3Path_Gear_6() -> DashPath {
    let p = DashPath()
    p.moveTo(42.14, -300.40)
    p.quadTo(42.14, -141.43, 157.05, -65.12)
    p.quadTo(271.96, 11.20, 455.04, 11.20)
    p.quadTo(639.75, 11.20, 757.15, -60.41)
    p.quadTo(874.55, -132.03, 874.55, -245.69)
    p.quadTo(875.43, -360.48, 793.51, -411.66)
    p.quadTo(711.60, -462.85, 570.95, -462.85)
    p.quadTo(472.21, -462.85, 375.58, -411.20)
    p.quadTo(278.95, -359.56, 278.95, -229.14)
    p.lineTo(314.36, -228.25)
    p.quadTo(314.36, -299.54, 352.16, -319.85)
    p.quadTo(389.96, -340.15, 463.81, -340.15)
    p.quadTo(537.66, -340.15, 569.81, -321.35)
    p.quadTo(601.96, -302.55, 601.96, -254.93)
    p.quadTo(601.96, -206.74, 564.91, -186.36)
    p.quadTo(527.85, -165.97, 458.43, -165.97)
    p.quadTo(390.45, -165.97, 352.72, -187.25)
    p.quadTo(314.98, -208.52, 314.98, -261.31)
    p.lineTo(314.98, -271.08)
    p.quadTo(314.98, -426.03, 417.35, -475.53)
    p.quadTo(519.72, -525.03, 735.41, -525.03)
    p.lineTo(763.06, -525.03)
    p.lineTo(763.06, -720.70)
    p.lineTo(726.41, -720.70)
    p.quadTo(385.59, -720.70, 213.86, -608.60)
    p.quadTo(42.14, -496.50, 42.14, -315.00)
    p.close()
    return p
}
private func md3Path_Gear_7() -> DashPath {
    let p = DashPath()
    p.moveTo(189.13, 0.00)
    p.lineTo(470.48, 0.00)
    p.lineTo(816.50, -504.81)
    p.lineTo(816.50, -710.94)
    p.lineTo(67.14, -710.94)
    p.lineTo(67.14, -499.94)
    p.lineTo(535.85, -499.94)
    p.close()
    return p
}
private func md3Path_Gear_8() -> DashPath {
    let p = DashPath()
    p.moveTo(50.52, -215.55)
    p.quadTo(50.52, -105.06, 154.91, -46.93)
    p.quadTo(259.29, 11.20, 455.34, 11.20)
    p.quadTo(646.45, 11.20, 751.26, -46.93)
    p.quadTo(856.07, -105.06, 856.07, -215.55)
    p.quadTo(856.07, -283.01, 798.91, -321.83)
    p.quadTo(741.75, -360.65, 681.14, -372.76)
    p.lineTo(681.14, -374.72)
    p.quadTo(746.68, -393.83, 789.71, -429.98)
    p.quadTo(832.74, -466.14, 832.74, -537.36)
    p.quadTo(832.74, -617.37, 733.77, -669.75)
    p.quadTo(634.80, -722.14, 455.34, -722.14)
    p.quadTo(271.49, -722.14, 172.67, -669.98)
    p.quadTo(73.85, -617.83, 73.85, -537.36)
    p.quadTo(73.85, -466.46, 117.65, -430.40)
    p.quadTo(161.45, -394.34, 230.71, -374.16)
    p.lineTo(230.71, -372.20)
    p.quadTo(170.08, -360.05, 110.30, -321.69)
    p.quadTo(50.52, -283.34, 50.52, -215.55)
    p.close()
    p.moveTo(324.39, -236.59)
    p.quadTo(324.39, -276.52, 356.91, -289.33)
    p.quadTo(389.43, -302.14, 455.75, -302.14)
    p.quadTo(521.50, -302.14, 552.29, -288.89)
    p.quadTo(583.08, -275.64, 583.08, -237.00)
    p.quadTo(583.08, -192.75, 549.45, -177.01)
    p.quadTo(515.83, -161.27, 454.85, -161.27)
    p.quadTo(394.21, -161.27, 359.30, -176.46)
    p.quadTo(324.39, -191.64, 324.39, -236.59)
    p.close()
    p.moveTo(334.71, -487.62)
    p.quadTo(334.71, -520.18, 368.69, -533.88)
    p.quadTo(402.67, -547.57, 454.85, -547.57)
    p.quadTo(506.48, -547.57, 538.30, -533.71)
    p.quadTo(570.11, -519.86, 570.11, -487.62)
    p.quadTo(570.11, -447.92, 544.24, -435.62)
    p.quadTo(518.36, -423.31, 454.85, -423.31)
    p.quadTo(392.57, -423.31, 363.64, -435.62)
    p.quadTo(334.71, -447.92, 334.71, -487.62)
    p.close()
    return p
}
private func md3Path_Gear_9() -> DashPath {
    let p = DashPath()
    p.moveTo(31.91, -464.41)
    p.quadTo(31.03, -350.12, 112.78, -298.56)
    p.quadTo(194.53, -247.00, 334.91, -247.00)
    p.quadTo(433.65, -247.00, 530.58, -298.95)
    p.quadTo(627.51, -350.91, 627.51, -481.74)
    p.lineTo(591.88, -480.86)
    p.quadTo(591.88, -411.50, 554.19, -390.54)
    p.quadTo(516.50, -369.58, 442.05, -369.58)
    p.quadTo(368.20, -369.58, 336.35, -389.03)
    p.quadTo(304.50, -408.49, 304.50, -455.17)
    p.quadTo(304.50, -503.71, 341.26, -524.27)
    p.quadTo(378.01, -544.83, 447.44, -544.83)
    p.quadTo(516.01, -544.83, 553.82, -523.30)
    p.quadTo(591.64, -501.77, 591.64, -449.07)
    p.lineTo(591.64, -438.30)
    p.quadTo(591.64, -282.32, 489.19, -232.74)
    p.quadTo(386.74, -183.17, 170.45, -183.18)
    p.lineTo(142.80, -183.18)
    p.lineTo(142.80, 12.05)
    p.lineTo(179.73, 12.05)
    p.quadTo(520.54, 11.18, 692.43, -100.84)
    p.quadTo(864.32, -212.85, 864.32, -395.38)
    p.lineTo(864.32, -409.98)
    p.quadTo(864.32, -568.95, 749.11, -645.26)
    p.quadTo(633.91, -721.58, 450.83, -721.58)
    p.quadTo(266.11, -721.58, 149.01, -649.88)
    p.quadTo(31.91, -578.19, 31.91, -464.41)
    p.close()
    return p
}
private func md3Path_Gear_10() -> DashPath {
    let p = DashPath()
    p.moveTo(70.63, 0.00)
    p.lineTo(346.54, 0.00)
    p.lineTo(346.54, -145.85)
    p.lineTo(614.77, -145.85)
    p.quadTo(766.09, -145.85, 834.69, -222.82)
    p.quadTo(903.29, -299.78, 903.29, -427.30)
    p.quadTo(903.29, -563.08, 832.04, -637.01)
    p.quadTo(760.80, -710.94, 620.14, -710.94)
    p.lineTo(70.63, -710.94)
    p.close()
    p.moveTo(346.54, -325.15)
    p.lineTo(346.54, -517.20)
    p.lineTo(538.30, -517.20)
    p.quadTo(586.52, -517.21, 607.32, -494.10)
    p.quadTo(628.12, -470.99, 628.12, -421.43)
    p.quadTo(628.12, -374.40, 607.32, -349.77)
    p.quadTo(586.52, -325.15, 538.30, -325.15)
    p.close()
    return p
}
private func md3Path_Gear_11() -> DashPath {
    let p = DashPath()
    p.moveTo(-20.62, 0.00)
    p.lineTo(282.48, 0.00)
    p.lineTo(458.38, -390.96)
    p.quadTo(466.14, -405.79, 469.24, -412.47)
    p.quadTo(472.34, -419.14, 474.54, -425.28)
    p.lineTo(475.11, -425.28)
    p.quadTo(477.99, -419.62, 481.62, -412.71)
    p.quadTo(485.25, -405.79, 492.15, -391.44)
    p.lineTo(666.30, 0.00)
    p.lineTo(982.96, 0.00)
    p.lineTo(624.79, -714.85)
    p.lineTo(341.28, -714.85)
    p.close()
    p.moveTo(182.51, -104.60)
    p.lineTo(777.93, -104.60)
    p.lineTo(704.80, -278.37)
    p.lineTo(258.28, -278.37)
    p.close()
    return p
}
private func md3Path_Gear_12() -> DashPath {
    let p = DashPath()
    p.moveTo(70.63, 0.00)
    p.lineTo(795.51, 0.00)
    p.lineTo(795.51, -200.68)
    p.lineTo(327.84, -200.68)
    p.lineTo(327.84, -266.44)
    p.lineTo(747.25, -266.44)
    p.lineTo(747.25, -442.72)
    p.lineTo(327.84, -442.72)
    p.lineTo(327.84, -503.68)
    p.lineTo(786.15, -503.68)
    p.lineTo(786.15, -710.94)
    p.lineTo(70.63, -710.94)
    p.close()
    return p
}
private func md3Path_Gear_13() -> DashPath {
    let p = DashPath()
    p.moveTo(70.63, 0.00)
    p.lineTo(535.09, 0.00)
    p.quadTo(690.49, 0.00, 793.90, -90.45)
    p.quadTo(897.31, -180.91, 897.31, -354.43)
    p.lineTo(897.31, -365.71)
    p.quadTo(897.31, -541.63, 795.56, -626.29)
    p.quadTo(693.80, -710.94, 535.09, -710.94)
    p.lineTo(70.63, -710.94)
    p.close()
    p.moveTo(337.58, -185.37)
    p.lineTo(337.58, -518.99)
    p.lineTo(501.96, -518.99)
    p.quadTo(550.52, -518.10, 585.04, -483.66)
    p.quadTo(619.56, -449.22, 619.56, -363.85)
    p.lineTo(619.56, -350.89)
    p.quadTo(619.56, -262.68, 581.28, -224.02)
    p.quadTo(542.99, -185.37, 501.96, -185.37)
    p.close()
    return p
}
private func md3Path_Gear_14() -> DashPath {
    let p = DashPath()
    p.moveTo(14.81, -188.82)
    p.quadTo(20.48, -86.42, 133.70, -35.93)
    p.quadTo(246.93, 14.55, 448.50, 14.55)
    p.quadTo(649.72, 14.55, 755.26, -51.13)
    p.quadTo(860.79, -116.80, 860.79, -239.07)
    p.quadTo(860.79, -353.47, 777.47, -395.71)
    p.quadTo(694.15, -437.95, 521.20, -458.33)
    p.quadTo(342.19, -478.97, 315.40, -487.23)
    p.quadTo(288.62, -495.49, 288.62, -509.62)
    p.quadTo(288.62, -526.43, 316.82, -535.40)
    p.quadTo(345.01, -544.37, 420.19, -544.37)
    p.quadTo(517.19, -544.37, 547.68, -529.79)
    p.quadTo(578.17, -515.20, 582.80, -495.21)
    p.lineTo(585.59, -483.01)
    p.lineTo(829.30, -483.01)
    p.lineTo(827.39, -513.25)
    p.quadTo(819.81, -624.04, 716.63, -674.76)
    p.quadTo(613.44, -725.47, 414.88, -725.47)
    p.quadTo(223.22, -725.47, 123.60, -663.94)
    p.quadTo(23.97, -602.40, 23.97, -487.83)
    p.quadTo(23.97, -385.75, 104.88, -332.80)
    p.quadTo(185.80, -279.84, 369.26, -258.07)
    p.quadTo(533.22, -238.92, 565.28, -229.29)
    p.quadTo(597.35, -219.66, 597.35, -201.29)
    p.quadTo(597.35, -179.79, 564.09, -169.90)
    p.quadTo(530.84, -160.01, 442.58, -160.01)
    p.quadTo(346.55, -160.01, 308.08, -171.68)
    p.quadTo(269.60, -183.36, 262.68, -216.57)
    p.lineTo(259.41, -234.88)
    p.lineTo(12.42, -234.88)
    p.close()
    return p
}
private func md3Path_Gear_15() -> DashPath {
    let p = DashPath()
    p.moveTo(-19.56, 0.00)
    p.lineTo(258.73, 0.00)
    p.lineTo(484.00, -284.76)
    p.lineTo(542.32, -285.88)
    p.lineTo(883.77, -710.94)
    p.lineTo(607.73, -710.94)
    p.lineTo(383.60, -430.30)
    p.lineTo(327.37, -428.86)
    p.close()
    p.moveTo(-7.89, -710.94)
    p.lineTo(331.89, -289.66)
    p.lineTo(332.27, -289.03)
    p.lineTo(563.47, 0.00)
    p.lineTo(886.73, 0.00)
    p.lineTo(526.56, -440.02)
    p.lineTo(525.72, -440.73)
    p.lineTo(314.01, -710.94)
    p.close()
    return p
}
private func md3Path_Gear_16() -> DashPath {
    let p = DashPath()
    p.moveTo(13.70, -352.38)
    p.quadTo(13.70, -174.13, 145.90, -79.80)
    p.quadTo(278.09, 14.54, 514.54, 14.54)
    p.quadTo(748.83, 14.54, 861.62, -55.38)
    p.quadTo(974.42, -125.31, 988.07, -277.32)
    p.lineTo(990.78, -308.78)
    p.lineTo(717.30, -308.78)
    p.lineTo(713.71, -281.92)
    p.quadTo(705.95, -222.61, 659.42, -194.06)
    p.quadTo(612.88, -165.51, 519.21, -165.51)
    p.quadTo(420.88, -165.51, 365.90, -212.65)
    p.quadTo(310.92, -259.79, 310.92, -351.44)
    p.lineTo(310.92, -365.41)
    p.quadTo(310.92, -451.05, 365.51, -496.77)
    p.quadTo(420.11, -542.50, 520.01, -542.50)
    p.quadTo(610.98, -542.50, 656.15, -512.88)
    p.quadTo(701.33, -483.26, 712.03, -422.76)
    p.lineTo(715.94, -398.28)
    p.lineTo(990.78, -398.28)
    p.lineTo(987.27, -427.69)
    p.quadTo(968.75, -584.00, 856.02, -655.18)
    p.quadTo(743.30, -726.37, 511.82, -726.37)
    p.quadTo(290.34, -726.37, 152.02, -634.97)
    p.quadTo(13.70, -543.57, 13.70, -362.70)
    p.close()
    return p
}
private func md3Path_Gear_17() -> DashPath {
    let p = DashPath()
    p.moveTo(70.63, 0.00)
    p.lineTo(345.66, 0.00)
    p.lineTo(345.66, -247.27)
    p.lineTo(719.79, -247.27)
    p.lineTo(719.79, -424.86)
    p.lineTo(345.66, -424.86)
    p.lineTo(345.66, -503.68)
    p.lineTo(750.87, -503.68)
    p.lineTo(750.87, -710.94)
    p.lineTo(70.63, -710.94)
    p.close()
    return p
}
private func md3Path_Gear_18() -> DashPath {
    let p = DashPath()
    p.moveTo(13.70, -357.01)
    p.quadTo(13.70, -163.80, 157.28, -74.62)
    p.quadTo(300.85, 14.55, 506.54, 14.55)
    p.quadTo(698.82, 14.55, 813.05, -25.90)
    p.quadTo(927.29, -66.35, 981.67, -113.87)
    p.lineTo(981.67, -400.96)
    p.lineTo(507.81, -400.06)
    p.lineTo(507.81, -240.38)
    p.lineTo(721.65, -240.38)
    p.lineTo(721.65, -202.47)
    p.quadTo(700.88, -194.84, 650.85, -182.43)
    p.quadTo(600.81, -170.01, 512.52, -170.01)
    p.quadTo(418.37, -170.01, 360.18, -215.21)
    p.quadTo(301.98, -260.41, 301.98, -352.42)
    p.lineTo(301.98, -365.51)
    p.quadTo(301.98, -450.05, 361.16, -490.50)
    p.quadTo(420.33, -530.95, 516.38, -530.95)
    p.quadTo(595.25, -530.95, 645.89, -512.89)
    p.quadTo(696.54, -494.83, 706.03, -461.55)
    p.lineTo(707.47, -455.46)
    p.lineTo(963.73, -455.46)
    p.lineTo(961.06, -474.22)
    p.quadTo(944.41, -604.40, 833.86, -664.94)
    p.quadTo(723.30, -725.49, 528.92, -725.49)
    p.quadTo(308.48, -725.49, 161.09, -637.24)
    p.quadTo(13.70, -548.99, 13.70, -363.50)
    p.close()
    return p
}
private func md3Path_Gear_19() -> DashPath {
    let p = DashPath()
    p.moveTo(70.63, 0.00)
    p.lineTo(302.61, 0.00)
    p.lineTo(301.73, -361.13)
    p.quadTo(301.73, -363.03, 301.84, -365.67)
    p.quadTo(301.96, -368.30, 301.86, -373.16)
    p.lineTo(303.09, -373.16)
    p.quadTo(306.46, -366.59, 308.16, -363.56)
    p.quadTo(309.86, -360.54, 314.99, -354.98)
    p.lineTo(595.65, 0.00)
    p.lineTo(853.68, 0.00)
    p.lineTo(853.68, -710.94)
    p.lineTo(621.99, -710.94)
    p.lineTo(621.99, -385.52)
    p.quadTo(621.99, -374.28, 622.16, -368.62)
    p.quadTo(622.34, -362.96, 622.41, -352.04)
    p.lineTo(620.13, -352.04)
    p.quadTo(617.27, -356.62, 616.52, -358.63)
    p.quadTo(615.77, -360.64, 610.89, -366.37)
    p.lineTo(337.36, -710.94)
    p.lineTo(70.63, -710.94)
    p.close()
    return p
}
private func md3Path_Gear_20() -> DashPath {
    let p = DashPath()
    p.moveTo(70.63, 0.00)
    p.lineTo(346.54, 0.00)
    p.lineTo(346.54, -207.82)
    p.lineTo(631.64, -207.82)
    p.quadTo(757.82, -207.82, 826.47, -275.52)
    p.quadTo(895.11, -343.23, 895.11, -467.18)
    p.quadTo(895.11, -585.33, 828.11, -648.14)
    p.quadTo(761.12, -710.94, 635.22, -710.94)
    p.lineTo(70.63, -710.94)
    p.close()
    p.moveTo(346.54, -377.49)
    p.lineTo(346.54, -524.16)
    p.lineTo(559.13, -524.16)
    p.quadTo(586.27, -523.27, 600.63, -503.98)
    p.quadTo(614.99, -484.69, 614.99, -448.79)
    p.quadTo(614.99, -414.58, 600.87, -396.03)
    p.quadTo(586.75, -377.49, 559.13, -377.49)
    p.close()
    p.moveTo(648.15, 0.00)
    p.lineTo(948.35, 0.00)
    p.lineTo(721.47, -342.16)
    p.lineTo(480.46, -289.02)
    p.close()
    return p
}
private func md3Path_Gear_21() -> DashPath {
    let p = DashPath()
    p.moveTo(40.16, -195.51)
    p.lineTo(460.48, -195.51)
    p.lineTo(460.48, -417.84)
    p.lineTo(40.16, -417.84)
    p.close()
    return p
}

private func md3Idx_Gear(_ ch: String) -> Int {
    switch ch {
    case "0": return 0
    case "1": return 1
    case "2": return 2
    case "3": return 3
    case "4": return 4
    case "5": return 5
    case "6": return 6
    case "7": return 7
    case "8": return 8
    case "9": return 9
    case "P": return 10
    case "A": return 11
    case "E": return 12
    case "D": return 13
    case "S": return 14
    case "X": return 15
    case "C": return 16
    case "F": return 17
    case "G": return 18
    case "N": return 19
    case "R": return 20
    case "-": return 21
    case " ": return -2
    default: return -1
    }
}

private func md3Path_UiBold_0() -> DashPath {
    let p = DashPath()
    p.moveTo(319.50, 14.00)
    p.quadTo(188.17, 14.00, 107.92, -88.17)
    p.quadTo(27.67, -190.33, 27.67, -354.33)
    p.lineTo(27.67, -362.83)
    p.quadTo(27.67, -527.17, 108.08, -628.58)
    p.quadTo(188.50, -730.00, 319.50, -730.00)
    p.quadTo(450.83, -730.00, 531.75, -627.75)
    p.quadTo(612.67, -525.50, 612.67, -362.83)
    p.lineTo(612.67, -354.33)
    p.quadTo(612.67, -192.83, 532.17, -89.42)
    p.quadTo(451.67, 14.00, 319.50, 14.00)
    p.close()
    p.moveTo(320.33, -190.33)
    p.quadTo(357.00, -190.33, 374.75, -226.58)
    p.quadTo(392.50, -262.83, 392.50, -350.50)
    p.lineTo(392.50, -364.50)
    p.quadTo(392.50, -453.67, 374.08, -489.67)
    p.quadTo(355.67, -525.67, 319.50, -525.67)
    p.quadTo(285.00, -525.67, 266.58, -488.58)
    p.quadTo(248.17, -451.50, 248.17, -365.33)
    p.lineTo(248.17, -350.50)
    p.quadTo(248.17, -266.17, 266.17, -228.25)
    p.quadTo(284.17, -190.33, 320.33, -190.33)
    p.close()
    return p
}
private func md3Path_UiBold_1() -> DashPath {
    let p = DashPath()
    p.moveTo(363.08, 9.00)
    p.quadTo(329.21, 9.00, 305.02, -15.38)
    p.quadTo(280.83, -39.75, 280.83, -74.00)
    p.lineTo(280.83, -448.21)
    p.lineTo(280.83, -448.21)
    p.lineTo(280.83, -448.21)
    p.lineTo(280.83, -448.21)
    p.lineTo(210.75, -396.92)
    p.quadTo(188.88, -380.17, 161.63, -384.48)
    p.quadTo(134.38, -388.79, 118.75, -410.67)
    p.lineTo(92.33, -447.12)
    p.quadTo(76.08, -469.50, 80.83, -497.31)
    p.quadTo(85.58, -525.12, 108.33, -541.12)
    p.lineTo(324.50, -694.87)
    p.quadTo(345.50, -710.00, 360.06, -716.44)
    p.quadTo(374.63, -722.88, 391.00, -722.88)
    p.lineTo(427.79, -722.88)
    p.quadTo(459.54, -722.88, 479.86, -701.06)
    p.quadTo(500.17, -679.25, 500.17, -645.50)
    p.lineTo(500.17, -74.00)
    p.quadTo(500.17, -39.75, 475.98, -15.38)
    p.quadTo(451.79, 9.00, 417.92, 9.00)
    p.close()
    return p
}
private func md3Path_UiBold_2() -> DashPath {
    let p = DashPath()
    p.moveTo(126.38, 0.00)
    p.quadTo(93.62, 0.00, 70.56, -21.56)
    p.quadTo(47.50, -43.13, 47.50, -75.75)
    p.lineTo(47.50, -113.71)
    p.quadTo(47.50, -132.21, 54.87, -146.27)
    p.quadTo(62.25, -160.33, 73.62, -170.83)
    p.lineTo(237.33, -333.00)
    p.quadTo(285.50, -379.50, 313.92, -414.83)
    p.quadTo(342.33, -450.17, 342.33, -477.79)
    p.lineTo(342.33, -478.62)
    p.quadTo(342.33, -501.46, 329.02, -514.23)
    p.quadTo(315.71, -527.00, 293.17, -527.00)
    p.quadTo(272.83, -527.00, 257.50, -515.87)
    p.quadTo(242.17, -504.75, 226.75, -479.46)
    p.quadTo(211.63, -457.83, 187.38, -451.14)
    p.quadTo(163.13, -444.46, 137.63, -456.21)
    p.lineTo(96.12, -476.96)
    p.quadTo(70.25, -489.46, 61.50, -516.77)
    p.quadTo(52.75, -544.08, 67.25, -575.83)
    p.quadTo(99.79, -648.62, 165.81, -689.31)
    p.quadTo(231.83, -730.00, 321.29, -730.00)
    p.quadTo(437.21, -730.00, 504.19, -670.71)
    p.quadTo(571.17, -611.42, 571.17, -514.67)
    p.lineTo(571.17, -514.17)
    p.quadTo(571.17, -455.33, 543.83, -405.75)
    p.quadTo(516.50, -356.17, 455.33, -297.50)
    p.lineTo(346.50, -190.00)
    p.lineTo(346.50, -190.00)
    p.lineTo(347.50, -188.50)
    p.lineTo(347.50, -188.50)
    p.lineTo(524.08, -188.50)
    p.quadTo(553.21, -188.50, 574.27, -167.63)
    p.quadTo(595.33, -146.75, 595.33, -118.00)
    p.lineTo(595.33, -70.50)
    p.quadTo(595.33, -41.75, 574.27, -20.88)
    p.quadTo(553.21, 0.00, 524.08, 0.00)
    p.close()
    return p
}
private func md3Path_UiBold_3() -> DashPath {
    let p = DashPath()
    p.moveTo(314.83, 14.00)
    p.quadTo(236.83, 14.00, 182.79, -6.31)
    p.quadTo(128.75, -26.63, 96.75, -57.52)
    p.quadTo(64.75, -88.42, 48.67, -129.08)
    p.quadTo(36.29, -159.83, 48.54, -186.83)
    p.quadTo(60.79, -213.83, 85.04, -223.96)
    p.lineTo(129.42, -238.71)
    p.quadTo(153.42, -249.21, 177.10, -243.90)
    p.quadTo(200.79, -238.58, 214.17, -216.58)
    p.quadTo(222.04, -202.75, 231.35, -192.23)
    p.quadTo(240.67, -181.71, 254.83, -176.02)
    p.quadTo(269.00, -170.33, 293.37, -170.33)
    p.quadTo(324.04, -170.33, 342.79, -185.50)
    p.quadTo(361.54, -200.67, 361.54, -228.00)
    p.lineTo(361.54, -230.50)
    p.quadTo(361.54, -256.50, 341.79, -272.33)
    p.quadTo(322.04, -288.17, 284.42, -288.17)
    p.lineTo(257.33, -288.17)
    p.quadTo(234.21, -288.17, 218.33, -304.98)
    p.quadTo(202.46, -321.79, 202.46, -344.92)
    p.lineTo(202.46, -382.29)
    p.quadTo(202.46, -405.42, 218.52, -422.04)
    p.quadTo(234.58, -438.67, 257.96, -438.67)
    p.lineTo(283.25, -438.67)
    p.quadTo(317.54, -438.67, 334.12, -453.33)
    p.quadTo(350.71, -468.00, 350.71, -491.67)
    p.lineTo(350.71, -493.83)
    p.quadTo(350.71, -517.83, 335.12, -531.17)
    p.quadTo(319.54, -544.50, 292.71, -544.50)
    p.quadTo(273.63, -544.50, 260.94, -539.23)
    p.quadTo(248.25, -533.96, 239.42, -525.25)
    p.quadTo(230.58, -516.54, 221.88, -502.75)
    p.quadTo(208.38, -484.62, 184.69, -479.31)
    p.quadTo(161.00, -474.00, 137.50, -486.37)
    p.lineTo(98.46, -506.21)
    p.quadTo(74.83, -518.58, 66.52, -545.21)
    p.quadTo(58.21, -571.83, 74.58, -600.46)
    p.quadTo(94.87, -638.42, 127.71, -667.46)
    p.quadTo(160.54, -696.50, 207.54, -713.25)
    p.quadTo(254.54, -730.00, 322.38, -730.00)
    p.quadTo(426.71, -730.00, 492.79, -681.67)
    p.quadTo(558.88, -633.33, 558.88, -550.33)
    p.lineTo(558.88, -548.83)
    p.quadTo(558.88, -495.67, 531.29, -454.50)
    p.quadTo(503.71, -413.33, 451.71, -393.17)
    p.lineTo(451.71, -391.67)
    p.quadTo(514.17, -377.17, 550.67, -330.48)
    p.quadTo(587.17, -283.79, 587.17, -216.79)
    p.lineTo(587.17, -214.46)
    p.quadTo(587.17, -113.13, 515.00, -49.56)
    p.quadTo(442.83, 14.00, 314.83, 14.00)
    p.close()
    return p
}
private func md3Path_UiBold_4() -> DashPath {
    let p = DashPath()
    p.moveTo(406.33, 8.00)
    p.quadTo(375.33, 8.00, 353.33, -14.19)
    p.quadTo(331.33, -36.38, 331.33, -67.38)
    p.lineTo(331.33, -206.67)
    p.lineTo(340.50, -238.50)
    p.lineTo(340.50, -557.83)
    p.lineTo(340.50, -557.83)
    p.lineTo(419.33, -466.00)
    p.lineTo(338.67, -466.00)
    p.lineTo(338.67, -466.00)
    p.lineTo(223.17, -282.33)
    p.lineTo(223.17, -282.33)
    p.lineTo(223.17, -282.33)
    p.lineTo(223.17, -282.33)
    p.lineTo(410.33, -282.33)
    p.lineTo(458.50, -285.33)
    p.lineTo(544.67, -285.33)
    p.quadTo(572.17, -285.33, 591.60, -265.90)
    p.quadTo(611.04, -246.46, 611.04, -219.58)
    p.lineTo(611.04, -175.67)
    p.quadTo(611.04, -148.54, 591.60, -129.10)
    p.quadTo(572.17, -109.67, 544.67, -109.67)
    p.lineTo(105.83, -109.67)
    p.quadTo(69.08, -109.67, 44.46, -132.17)
    p.quadTo(19.83, -154.67, 19.83, -188.42)
    p.lineTo(19.83, -226.17)
    p.quadTo(19.83, -238.92, 23.71, -250.35)
    p.quadTo(27.58, -261.79, 35.58, -274.79)
    p.lineTo(294.71, -677.37)
    p.quadTo(307.71, -697.62, 330.40, -711.81)
    p.quadTo(353.08, -726.00, 380.08, -726.00)
    p.lineTo(432.75, -726.00)
    p.quadTo(475.38, -726.00, 503.19, -696.44)
    p.quadTo(531.00, -666.87, 531.00, -624.50)
    p.lineTo(531.00, -67.38)
    p.quadTo(531.00, -36.38, 508.81, -14.19)
    p.quadTo(486.63, 8.00, 456.25, 8.00)
    p.close()
    return p
}
private func md3Path_UiBold_5() -> DashPath {
    let p = DashPath()
    p.moveTo(313.67, 14.00)
    p.quadTo(243.42, 14.00, 192.33, -4.04)
    p.quadTo(141.25, -22.08, 107.52, -52.12)
    p.quadTo(73.79, -82.17, 55.37, -124.37)
    p.quadTo(41.12, -155.00, 52.44, -183.69)
    p.quadTo(63.75, -212.38, 90.25, -224.25)
    p.lineTo(134.00, -242.54)
    p.quadTo(160.50, -254.17, 184.94, -248.04)
    p.quadTo(209.38, -241.92, 221.63, -221.42)
    p.quadTo(230.88, -203.75, 241.29, -193.25)
    p.quadTo(251.71, -182.75, 267.21, -177.13)
    p.quadTo(282.71, -171.50, 303.96, -171.50)
    p.quadTo(335.62, -171.50, 355.31, -190.23)
    p.quadTo(375.00, -208.96, 375.00, -238.79)
    p.lineTo(375.00, -243.79)
    p.quadTo(375.00, -273.25, 355.92, -291.85)
    p.quadTo(336.83, -310.46, 306.17, -310.46)
    p.quadTo(290.17, -310.46, 279.23, -305.83)
    p.quadTo(268.29, -301.21, 257.67, -290.46)
    p.quadTo(242.79, -279.33, 219.10, -278.96)
    p.quadTo(195.42, -278.58, 171.92, -289.08)
    p.lineTo(129.88, -306.71)
    p.quadTo(105.87, -317.21, 90.25, -341.83)
    p.quadTo(74.62, -366.46, 78.75, -400.96)
    p.lineTo(105.21, -619.50)
    p.quadTo(110.21, -661.62, 140.83, -688.81)
    p.quadTo(171.46, -716.00, 213.71, -716.00)
    p.lineTo(488.04, -716.00)
    p.quadTo(517.17, -716.00, 538.04, -695.44)
    p.quadTo(558.92, -674.87, 558.92, -646.12)
    p.lineTo(558.92, -599.04)
    p.quadTo(558.92, -570.29, 538.04, -549.73)
    p.quadTo(517.17, -529.17, 488.04, -529.17)
    p.lineTo(263.17, -529.17)
    p.lineTo(250.00, -434.50)
    p.lineTo(250.00, -434.50)
    p.lineTo(251.50, -433.67)
    p.quadTo(272.83, -447.83, 302.00, -456.67)
    p.quadTo(331.17, -465.50, 372.17, -465.50)
    p.quadTo(469.17, -465.50, 531.00, -405.50)
    p.quadTo(592.83, -345.50, 592.83, -243.83)
    p.lineTo(592.83, -240.00)
    p.quadTo(592.83, -124.33, 515.25, -55.17)
    p.quadTo(437.67, 14.00, 313.67, 14.00)
    p.close()
    return p
}
private func md3Path_UiBold_6() -> DashPath {
    let p = DashPath()
    p.moveTo(318.13, 13.17)
    p.quadTo(193.29, 13.17, 115.81, -58.88)
    p.quadTo(38.33, -130.92, 38.33, -243.33)
    p.lineTo(38.33, -246.83)
    p.quadTo(38.33, -305.17, 64.50, -363.19)
    p.quadTo(90.67, -421.21, 151.33, -498.83)
    p.lineTo(299.12, -691.04)
    p.quadTo(320.00, -717.54, 351.19, -723.35)
    p.quadTo(382.37, -729.17, 409.50, -711.17)
    p.lineTo(453.21, -681.17)
    p.quadTo(481.71, -662.17, 486.77, -629.37)
    p.quadTo(491.83, -596.58, 468.83, -570.54)
    p.lineTo(390.67, -476.00)
    p.lineTo(390.67, -476.00)
    p.lineTo(391.17, -474.67)
    p.quadTo(395.33, -476.83, 401.25, -477.58)
    p.quadTo(407.17, -478.33, 413.50, -478.33)
    p.quadTo(496.33, -478.33, 549.50, -416.92)
    p.quadTo(602.67, -355.50, 602.67, -257.67)
    p.lineTo(602.67, -254.63)
    p.quadTo(602.67, -135.00, 523.23, -60.92)
    p.quadTo(443.79, 13.17, 318.13, 13.17)
    p.close()
    p.moveTo(321.67, -170.00)
    p.quadTo(354.83, -170.00, 376.50, -190.92)
    p.quadTo(398.17, -211.83, 398.17, -244.83)
    p.lineTo(398.17, -249.00)
    p.quadTo(398.17, -282.33, 376.67, -303.25)
    p.quadTo(355.17, -324.17, 321.83, -324.17)
    p.quadTo(287.50, -324.17, 265.67, -303.00)
    p.quadTo(243.83, -281.83, 243.83, -248.33)
    p.lineTo(243.83, -244.67)
    p.quadTo(243.83, -211.83, 266.08, -190.92)
    p.quadTo(288.33, -170.00, 321.67, -170.00)
    p.close()
    return p
}
private func md3Path_UiBold_7() -> DashPath {
    let p = DashPath()
    p.moveTo(179.38, -24.17)
    p.quadTo(148.87, -38.42, 138.06, -70.79)
    p.quadTo(127.25, -103.17, 143.12, -134.04)
    p.lineTo(346.83, -524.83)
    p.lineTo(346.83, -524.83)
    p.lineTo(346.67, -526.67)
    p.lineTo(346.67, -526.67)
    p.lineTo(132.00, -526.67)
    p.quadTo(102.25, -526.67, 81.06, -547.54)
    p.quadTo(59.87, -568.42, 59.87, -597.79)
    p.lineTo(59.87, -645.12)
    p.quadTo(59.87, -673.87, 81.06, -694.94)
    p.quadTo(102.25, -716.00, 132.00, -716.00)
    p.lineTo(492.29, -716.00)
    p.quadTo(535.17, -716.00, 562.98, -688.56)
    p.quadTo(590.79, -661.12, 590.79, -621.87)
    p.lineTo(590.79, -579.50)
    p.quadTo(590.79, -563.25, 586.60, -551.00)
    p.quadTo(582.42, -538.75, 577.04, -528.25)
    p.lineTo(337.08, -39.46)
    p.quadTo(322.21, -8.71, 290.40, 2.67)
    p.quadTo(258.58, 14.04, 228.46, 0.17)
    p.close()
    return p
}
private func md3Path_UiBold_8() -> DashPath {
    let p = DashPath()
    p.moveTo(320.83, 14.00)
    p.quadTo(194.00, 14.00, 115.25, -45.25)
    p.quadTo(36.50, -104.50, 36.50, -202.67)
    p.lineTo(36.50, -205.00)
    p.quadTo(36.50, -264.67, 67.50, -311.33)
    p.quadTo(98.50, -358.00, 155.00, -379.33)
    p.lineTo(155.00, -381.17)
    p.quadTo(118.17, -400.00, 93.25, -438.00)
    p.quadTo(68.33, -476.00, 68.33, -529.83)
    p.lineTo(68.33, -531.50)
    p.quadTo(68.33, -622.00, 135.92, -676.00)
    p.quadTo(203.50, -730.00, 321.17, -730.00)
    p.quadTo(438.50, -730.00, 505.25, -676.00)
    p.quadTo(572.00, -622.00, 572.00, -531.50)
    p.lineTo(572.00, -529.83)
    p.quadTo(572.00, -476.00, 546.92, -437.83)
    p.quadTo(521.83, -399.67, 484.83, -381.17)
    p.lineTo(484.83, -379.33)
    p.quadTo(541.67, -358.00, 572.92, -311.50)
    p.quadTo(604.17, -265.00, 604.17, -205.00)
    p.lineTo(604.17, -202.50)
    p.quadTo(604.17, -104.00, 526.08, -45.00)
    p.quadTo(448.00, 14.00, 320.83, 14.00)
    p.close()
    p.moveTo(320.33, -150.33)
    p.quadTo(353.33, -150.33, 374.75, -170.67)
    p.quadTo(396.17, -191.00, 396.17, -222.17)
    p.lineTo(396.17, -226.33)
    p.quadTo(396.17, -257.67, 374.75, -278.83)
    p.quadTo(353.33, -300.00, 320.33, -300.00)
    p.quadTo(287.50, -300.00, 266.00, -279.17)
    p.quadTo(244.50, -258.33, 244.50, -226.67)
    p.lineTo(244.50, -222.83)
    p.quadTo(244.50, -191.17, 265.75, -170.75)
    p.quadTo(287.00, -150.33, 320.33, -150.33)
    p.close()
    p.moveTo(320.33, -439.00)
    p.quadTo(349.17, -439.00, 367.33, -457.00)
    p.quadTo(385.50, -475.00, 385.50, -502.67)
    p.lineTo(385.50, -505.33)
    p.quadTo(385.50, -533.00, 367.42, -550.58)
    p.quadTo(349.33, -568.17, 320.33, -568.17)
    p.quadTo(291.83, -568.17, 273.33, -550.58)
    p.quadTo(254.83, -533.00, 254.83, -505.33)
    p.lineTo(254.83, -502.67)
    p.quadTo(254.83, -475.00, 273.17, -457.00)
    p.quadTo(291.50, -439.00, 320.33, -439.00)
    p.close()
    return p
}
private func md3Path_UiBold_9() -> DashPath {
    let p = DashPath()
    p.moveTo(322.04, -729.17)
    p.quadTo(446.88, -729.17, 524.19, -657.12)
    p.quadTo(601.50, -585.08, 601.50, -472.67)
    p.lineTo(601.50, -469.17)
    p.quadTo(601.50, -410.83, 575.33, -352.81)
    p.quadTo(549.17, -294.79, 488.50, -217.17)
    p.lineTo(341.04, -24.96)
    p.quadTo(320.17, 1.54, 288.98, 7.35)
    p.quadTo(257.79, 13.17, 230.67, -4.83)
    p.lineTo(187.12, -34.83)
    p.quadTo(158.62, -53.83, 153.31, -86.63)
    p.quadTo(148.00, -119.42, 171.50, -145.46)
    p.lineTo(249.17, -240.00)
    p.lineTo(249.17, -240.00)
    p.lineTo(248.67, -241.33)
    p.quadTo(244.50, -239.17, 238.58, -238.42)
    p.quadTo(232.67, -237.67, 227.17, -237.67)
    p.quadTo(144.00, -237.67, 90.83, -299.08)
    p.quadTo(37.67, -360.50, 37.67, -458.33)
    p.lineTo(37.67, -461.37)
    p.quadTo(37.67, -581.00, 116.85, -655.08)
    p.quadTo(196.04, -729.17, 322.04, -729.17)
    p.close()
    p.moveTo(318.67, -546.00)
    p.quadTo(285.50, -546.00, 263.58, -525.08)
    p.quadTo(241.67, -504.17, 241.67, -471.17)
    p.lineTo(241.67, -467.00)
    p.quadTo(241.67, -433.67, 263.42, -412.75)
    p.quadTo(285.17, -391.83, 318.50, -391.83)
    p.quadTo(352.33, -391.83, 374.17, -413.00)
    p.quadTo(396.00, -434.17, 396.00, -467.67)
    p.lineTo(396.00, -471.33)
    p.quadTo(396.00, -504.17, 373.75, -525.08)
    p.quadTo(351.50, -546.00, 318.67, -546.00)
    p.close()
    return p
}
private func md3Path_UiBold_10() -> DashPath {
    let p = DashPath()
    p.moveTo(160.67, 7.50)
    p.quadTo(107.50, 7.50, 72.67, -27.08)
    p.quadTo(37.83, -61.67, 37.83, -114.33)
    p.quadTo(37.83, -166.50, 72.67, -201.25)
    p.quadTo(107.50, -236.00, 160.67, -236.00)
    p.quadTo(213.00, -236.00, 247.83, -201.25)
    p.quadTo(282.67, -166.50, 282.67, -114.33)
    p.quadTo(282.67, -61.67, 247.83, -27.08)
    p.quadTo(213.00, 7.50, 160.67, 7.50)
    p.close()
    return p
}
private func md3Path_UiBold_11() -> DashPath {
    let p = DashPath()
    p.moveTo(54.25, -247.67)
    p.quadTo(26.25, -247.67, 6.50, -267.85)
    p.quadTo(-13.25, -288.04, -13.25, -316.42)
    p.lineTo(-13.25, -362.08)
    p.quadTo(-13.25, -390.46, 6.50, -410.65)
    p.quadTo(26.25, -430.83, 54.25, -430.83)
    p.lineTo(221.25, -430.83)
    p.quadTo(249.25, -430.83, 269.00, -410.65)
    p.quadTo(288.75, -390.46, 288.75, -362.08)
    p.lineTo(288.75, -316.42)
    p.quadTo(288.75, -288.04, 269.00, -267.85)
    p.quadTo(249.25, -247.67, 221.25, -247.67)
    p.close()
    return p
}
private func md3Path_UiBold_12() -> DashPath {
    let p = DashPath()
    p.moveTo(159.33, -394.50)
    p.quadTo(108.67, -394.50, 74.67, -428.00)
    p.quadTo(40.67, -461.50, 40.67, -512.50)
    p.quadTo(40.67, -563.83, 74.67, -597.33)
    p.quadTo(108.67, -630.83, 159.33, -630.83)
    p.quadTo(210.83, -630.83, 244.83, -597.33)
    p.quadTo(278.83, -563.83, 278.83, -512.50)
    p.quadTo(278.83, -461.50, 244.83, -428.00)
    p.quadTo(210.83, -394.50, 159.33, -394.50)
    p.close()
    p.moveTo(160.17, -87.67)
    p.quadTo(108.67, -87.67, 74.67, -121.33)
    p.quadTo(40.67, -155.00, 40.67, -205.67)
    p.quadTo(40.67, -257.00, 74.67, -290.50)
    p.quadTo(108.67, -324.00, 160.17, -324.00)
    p.quadTo(210.83, -324.00, 244.83, -290.50)
    p.quadTo(278.83, -257.00, 278.83, -205.67)
    p.quadTo(278.83, -155.00, 244.83, -121.33)
    p.quadTo(210.83, -87.67, 160.17, -87.67)
    p.close()
    return p
}
private func md3Path_UiBold_13() -> DashPath {
    let p = DashPath()
    p.moveTo(187.33, -363.17)
    p.quadTo(107.83, -363.17, 54.92, -415.75)
    p.quadTo(2.00, -468.33, 2.00, -545.17)
    p.lineTo(2.00, -547.50)
    p.quadTo(2.00, -624.83, 54.92, -677.17)
    p.quadTo(107.83, -729.50, 187.33, -729.50)
    p.quadTo(267.00, -729.50, 320.08, -677.17)
    p.quadTo(373.17, -624.83, 373.67, -547.50)
    p.lineTo(373.67, -545.17)
    p.quadTo(373.67, -468.33, 320.33, -415.75)
    p.quadTo(267.00, -363.17, 187.33, -363.17)
    p.close()
    p.moveTo(187.33, -484.50)
    p.quadTo(213.50, -484.50, 230.08, -501.17)
    p.quadTo(246.67, -517.83, 246.67, -544.00)
    p.lineTo(246.67, -548.83)
    p.quadTo(246.67, -575.00, 229.83, -591.83)
    p.quadTo(213.00, -608.67, 187.33, -608.67)
    p.quadTo(162.17, -608.67, 145.33, -591.58)
    p.quadTo(128.50, -574.50, 128.50, -548.83)
    p.lineTo(128.50, -544.00)
    p.quadTo(128.50, -518.50, 145.50, -501.50)
    p.quadTo(162.50, -484.50, 187.33, -484.50)
    p.close()
    p.moveTo(174.00, -120.42)
    p.quadTo(163.25, -108.54, 146.81, -107.60)
    p.quadTo(130.38, -106.67, 118.50, -117.67)
    p.lineTo(98.96, -134.42)
    p.quadTo(87.08, -145.42, 86.27, -161.98)
    p.quadTo(85.46, -178.54, 96.58, -190.42)
    p.lineTo(465.17, -595.83)
    p.quadTo(476.17, -607.33, 492.29, -608.65)
    p.quadTo(508.42, -609.96, 520.67, -599.46)
    p.lineTo(540.21, -582.42)
    p.quadTo(553.08, -571.42, 554.15, -554.73)
    p.quadTo(555.21, -538.04, 543.46, -525.54)
    p.close()
    p.moveTo(452.50, 14.00)
    p.quadTo(373.00, 14.00, 320.08, -38.58)
    p.quadTo(267.17, -91.17, 267.17, -168.00)
    p.lineTo(267.17, -170.33)
    p.quadTo(267.17, -247.67, 320.08, -300.00)
    p.quadTo(373.00, -352.33, 452.50, -352.33)
    p.quadTo(532.17, -352.33, 585.25, -300.00)
    p.quadTo(638.33, -247.67, 638.83, -170.33)
    p.lineTo(638.83, -168.00)
    p.quadTo(638.83, -91.17, 585.50, -38.58)
    p.quadTo(532.17, 14.00, 452.50, 14.00)
    p.close()
    p.moveTo(452.50, -107.33)
    p.quadTo(478.67, -107.33, 495.25, -124.00)
    p.quadTo(511.83, -140.67, 511.83, -166.83)
    p.lineTo(511.83, -171.67)
    p.quadTo(511.83, -197.83, 495.00, -214.67)
    p.quadTo(478.17, -231.50, 452.50, -231.50)
    p.quadTo(427.33, -231.50, 410.50, -214.42)
    p.quadTo(393.67, -197.33, 393.67, -171.67)
    p.lineTo(393.67, -166.83)
    p.quadTo(393.67, -141.33, 410.67, -124.33)
    p.quadTo(427.67, -107.33, 452.50, -107.33)
    p.close()
    return p
}
private func md3Path_UiBold_14() -> DashPath {
    let p = DashPath()
    p.moveTo(132.38, 9.88)
    p.quadTo(96.00, 9.88, 69.75, -16.56)
    p.quadTo(43.50, -43.00, 43.50, -80.00)
    p.lineTo(43.50, -627.50)
    p.quadTo(43.50, -663.50, 68.81, -689.75)
    p.quadTo(94.13, -716.00, 129.50, -716.00)
    p.lineTo(459.71, -716.00)
    p.quadTo(492.96, -716.00, 516.65, -692.44)
    p.quadTo(540.33, -668.87, 540.33, -636.12)
    p.lineTo(540.33, -582.37)
    p.quadTo(540.33, -549.62, 516.65, -526.06)
    p.quadTo(492.96, -502.50, 459.71, -502.50)
    p.lineTo(280.50, -502.50)
    p.lineTo(280.50, -80.00)
    p.quadTo(280.50, -43.00, 254.38, -16.56)
    p.quadTo(228.25, 9.88, 191.63, 9.88)
    p.close()
    p.moveTo(180.67, -230.67)
    p.lineTo(180.67, -417.50)
    p.lineTo(443.33, -417.50)
    p.quadTo(472.08, -417.50, 492.83, -396.94)
    p.quadTo(513.58, -376.37, 513.58, -347.62)
    p.lineTo(513.58, -300.54)
    p.quadTo(513.58, -271.79, 492.83, -251.23)
    p.quadTo(472.08, -230.67, 443.33, -230.67)
    p.close()
    return p
}
private func md3Path_UiBold_15() -> DashPath {
    let p = DashPath()
    p.moveTo(131.75, 9.63)
    p.quadTo(95.75, 9.63, 69.62, -16.69)
    p.quadTo(43.50, -43.00, 43.50, -80.00)
    p.lineTo(43.50, -618.87)
    p.quadTo(43.50, -658.50, 72.25, -687.25)
    p.quadTo(101.00, -716.00, 141.00, -716.00)
    p.lineTo(371.33, -716.00)
    p.quadTo(491.67, -716.00, 569.25, -651.00)
    p.quadTo(646.84, -586.00, 646.84, -472.33)
    p.lineTo(646.84, -470.83)
    p.quadTo(646.84, -370.83, 569.79, -305.25)
    p.quadTo(492.75, -239.67, 386.50, -239.67)
    p.lineTo(136.50, -239.67)
    p.lineTo(136.50, -396.50)
    p.lineTo(344.00, -396.50)
    p.quadTo(375.50, -396.50, 395.42, -414.00)
    p.quadTo(415.33, -431.50, 415.33, -462.67)
    p.lineTo(415.33, -464.67)
    p.quadTo(415.33, -493.33, 396.08, -511.25)
    p.quadTo(376.83, -529.17, 346.33, -529.17)
    p.lineTo(279.33, -529.17)
    p.lineTo(279.33, -80.00)
    p.quadTo(279.33, -43.00, 253.21, -16.69)
    p.quadTo(227.08, 9.63, 191.08, 9.63)
    p.close()
    p.moveTo(513.79, 9.00)
    p.quadTo(491.17, 9.00, 471.67, -3.00)
    p.quadTo(452.17, -15.00, 439.42, -34.75)
    p.lineTo(260.21, -314.46)
    p.lineTo(511.42, -320.29)
    p.lineTo(511.42, -320.29)
    p.lineTo(511.42, -320.29)
    p.lineTo(641.08, -124.88)
    p.quadTo(677.71, -77.50, 654.21, -34.25)
    p.quadTo(630.71, 9.00, 576.83, 9.00)
    p.close()
    return p
}
private func md3Path_UiBold_16() -> DashPath {
    let p = DashPath()
    p.moveTo(141.00, 0.00)
    p.quadTo(101.00, 0.00, 72.25, -28.75)
    p.quadTo(43.50, -57.50, 43.50, -97.50)
    p.lineTo(43.50, -618.87)
    p.quadTo(43.50, -658.50, 72.25, -687.25)
    p.quadTo(101.00, -716.00, 141.00, -716.00)
    p.lineTo(415.17, -716.00)
    p.quadTo(509.83, -716.00, 566.33, -664.33)
    p.quadTo(622.83, -612.67, 623.00, -533.33)
    p.lineTo(623.00, -532.00)
    p.quadTo(623.00, -470.83, 595.08, -430.83)
    p.quadTo(567.17, -390.83, 519.50, -370.67)
    p.lineTo(519.50, -369.50)
    p.quadTo(580.50, -353.67, 613.75, -309.17)
    p.quadTo(647.00, -264.67, 647.00, -200.17)
    p.lineTo(647.00, -198.83)
    p.quadTo(647.00, -116.00, 589.17, -58.00)
    p.quadTo(531.33, 0.00, 431.17, 0.00)
    p.close()
    p.moveTo(279.33, -169.67)
    p.lineTo(351.67, -169.67)
    p.quadTo(379.50, -169.67, 398.08, -185.83)
    p.quadTo(416.67, -202.00, 416.67, -229.67)
    p.lineTo(416.67, -231.33)
    p.quadTo(416.67, -259.50, 397.67, -275.25)
    p.quadTo(378.67, -291.00, 349.67, -291.00)
    p.lineTo(236.67, -291.00)
    p.lineTo(236.67, -427.83)
    p.lineTo(338.83, -427.83)
    p.quadTo(366.83, -427.83, 383.58, -443.92)
    p.quadTo(400.33, -460.00, 400.33, -485.00)
    p.lineTo(400.33, -486.17)
    p.quadTo(400.33, -511.33, 383.67, -527.33)
    p.quadTo(367.00, -543.33, 338.50, -543.33)
    p.lineTo(279.33, -543.33)
    p.close()
    return p
}
private func md3Path_UiBold_17() -> DashPath {
    let p = DashPath()
    p.moveTo(87.08, 8.63)
    p.quadTo(43.83, 8.63, 20.08, -24.63)
    p.quadTo(-3.67, -57.88, 13.96, -100.50)
    p.lineTo(235.29, -658.37)
    p.quadTo(248.79, -691.75, 273.42, -709.06)
    p.quadTo(298.04, -726.38, 332.04, -726.38)
    p.lineTo(383.83, -726.38)
    p.quadTo(419.08, -726.38, 442.77, -709.06)
    p.quadTo(466.46, -691.75, 480.58, -658.37)
    p.lineTo(698.00, -107.13)
    p.quadTo(717.13, -60.75, 694.00, -25.88)
    p.quadTo(670.88, 9.00, 624.75, 9.00)
    p.lineTo(563.63, 9.00)
    p.quadTo(534.25, 9.00, 511.37, -7.63)
    p.quadTo(488.50, -24.25, 478.87, -49.63)
    p.lineTo(371.92, -359.41)
    p.lineTo(354.54, -415.79)
    p.lineTo(353.04, -415.79)
    p.lineTo(335.17, -360.25)
    p.lineTo(223.04, -48.00)
    p.quadTo(214.42, -25.75, 192.29, -8.56)
    p.quadTo(170.17, 8.63, 144.54, 8.63)
    p.close()
    p.moveTo(127.04, -97.67)
    p.lineTo(179.04, -239.83)
    p.lineTo(526.21, -239.83)
    p.lineTo(580.04, -97.67)
    p.close()
    return p
}
private func md3Path_UiBold_18() -> DashPath {
    let p = DashPath()
    p.moveTo(226.42, -101.79)
    p.lineTo(194.67, -375.71)
    p.lineTo(194.67, -375.71)
    p.lineTo(194.67, -375.71)
    p.lineTo(439.29, -678.25)
    p.quadTo(457.79, -701.00, 477.10, -713.12)
    p.quadTo(496.42, -725.25, 521.29, -725.25)
    p.lineTo(590.00, -725.25)
    p.quadTo(642.13, -725.25, 664.75, -679.56)
    p.quadTo(687.38, -633.87, 648.50, -590.37)
    p.lineTo(421.46, -322.25)
    p.close()
    p.moveTo(129.88, 9.63)
    p.quadTo(94.50, 9.63, 69.00, -16.06)
    p.quadTo(43.50, -41.75, 43.50, -77.50)
    p.lineTo(43.50, -638.87)
    p.quadTo(43.50, -674.25, 69.00, -699.94)
    p.quadTo(94.50, -725.63, 129.88, -725.63)
    p.lineTo(186.88, -725.63)
    p.quadTo(222.00, -725.63, 247.50, -699.94)
    p.quadTo(273.00, -674.25, 273.00, -638.87)
    p.lineTo(273.00, -77.50)
    p.quadTo(273.00, -41.75, 247.69, -16.06)
    p.quadTo(222.38, 9.63, 186.88, 9.63)
    p.close()
    p.moveTo(544.29, 9.88)
    p.quadTo(516.29, 9.88, 496.23, -4.06)
    p.quadTo(476.17, -18.00, 460.54, -40.63)
    p.lineTo(276.46, -323.67)
    p.lineTo(441.46, -485.00)
    p.lineTo(672.08, -131.38)
    p.quadTo(710.34, -78.13, 686.52, -34.13)
    p.quadTo(662.71, 9.88, 612.08, 9.88)
    p.close()
    return p
}
private func md3Path_UiBold_19() -> DashPath {
    let p = DashPath()
    p.moveTo(131.75, 9.63)
    p.quadTo(95.75, 9.63, 69.62, -16.88)
    p.quadTo(43.50, -43.38, 43.50, -80.50)
    p.lineTo(43.50, -621.75)
    p.quadTo(43.50, -660.37, 70.81, -688.19)
    p.quadTo(98.13, -716.00, 135.63, -716.00)
    p.lineTo(369.83, -716.00)
    p.quadTo(493.50, -716.00, 567.42, -644.10)
    p.quadTo(641.33, -572.21, 641.33, -446.58)
    p.lineTo(641.33, -444.92)
    p.quadTo(641.33, -324.04, 565.67, -253.60)
    p.quadTo(490.00, -183.17, 370.83, -182.83)
    p.lineTo(179.33, -182.83)
    p.lineTo(179.33, -369.96)
    p.lineTo(341.83, -369.96)
    p.quadTo(373.92, -369.96, 393.96, -388.87)
    p.quadTo(414.00, -407.79, 414.00, -440.21)
    p.lineTo(414.00, -442.71)
    p.quadTo(414.00, -474.17, 393.75, -493.42)
    p.quadTo(373.50, -512.67, 341.67, -512.67)
    p.lineTo(279.33, -512.67)
    p.lineTo(279.33, -80.50)
    p.quadTo(279.33, -43.38, 253.21, -16.88)
    p.quadTo(227.08, 9.63, 190.71, 9.63)
    p.close()
    return p
}
private func md3Path_UiBold_20() -> DashPath {
    let p = DashPath()
    p.moveTo(540.29, 9.63)
    p.quadTo(503.92, 9.63, 477.79, -16.69)
    p.quadTo(451.67, -43.00, 451.67, -80.00)
    p.lineTo(451.67, -636.62)
    p.quadTo(451.67, -673.00, 477.79, -699.31)
    p.quadTo(503.92, -725.63, 540.29, -725.63)
    p.lineTo(599.58, -725.63)
    p.quadTo(635.58, -725.63, 661.71, -699.31)
    p.quadTo(687.83, -673.00, 687.83, -636.62)
    p.lineTo(687.83, -80.00)
    p.quadTo(687.83, -43.00, 661.71, -16.69)
    p.quadTo(635.58, 9.63, 599.58, 9.63)
    p.close()
    p.moveTo(131.75, 9.63)
    p.quadTo(95.75, 9.63, 69.62, -16.69)
    p.quadTo(43.50, -43.00, 43.50, -80.00)
    p.lineTo(43.50, -636.62)
    p.quadTo(43.50, -673.00, 69.62, -699.31)
    p.quadTo(95.75, -725.63, 131.75, -725.63)
    p.lineTo(191.08, -725.63)
    p.quadTo(227.08, -725.63, 253.21, -699.31)
    p.quadTo(279.33, -673.00, 279.33, -636.62)
    p.lineTo(279.33, -80.00)
    p.quadTo(279.33, -43.00, 253.21, -16.69)
    p.quadTo(227.08, 9.63, 191.08, 9.63)
    p.close()
    p.moveTo(163.67, -251.50)
    p.lineTo(163.67, -464.50)
    p.lineTo(567.83, -464.50)
    p.lineTo(567.83, -251.50)
    p.close()
    return p
}
private func md3Path_UiBold_21() -> DashPath {
    let p = DashPath()
    p.moveTo(266.79, 11.00)
    p.quadTo(233.04, 11.00, 205.54, -11.50)
    p.quadTo(178.04, -34.00, 168.17, -66.00)
    p.lineTo(8.58, -617.87)
    p.quadTo(-4.92, -661.25, 20.83, -693.12)
    p.quadTo(46.58, -725.00, 89.08, -725.00)
    p.lineTo(147.42, -725.00)
    p.quadTo(177.92, -725.00, 199.67, -705.94)
    p.quadTo(221.42, -686.87, 230.29, -659.12)
    p.lineTo(308.46, -378.04)
    p.lineTo(320.83, -329.67)
    p.lineTo(322.33, -329.67)
    p.lineTo(334.46, -378.67)
    p.lineTo(416.42, -660.12)
    p.quadTo(424.54, -689.25, 447.48, -706.87)
    p.quadTo(470.42, -724.50, 500.92, -724.50)
    p.lineTo(547.42, -724.50)
    p.quadTo(579.79, -724.50, 603.23, -706.25)
    p.quadTo(626.67, -688.00, 634.42, -657.62)
    p.lineTo(709.21, -379.50)
    p.lineTo(720.92, -331.34)
    p.lineTo(722.42, -331.34)
    p.lineTo(735.00, -379.50)
    p.lineTo(810.21, -659.62)
    p.quadTo(818.08, -687.50, 838.46, -705.94)
    p.quadTo(858.83, -724.38, 888.21, -724.38)
    p.lineTo(944.04, -724.38)
    p.quadTo(987.79, -724.38, 1011.67, -694.19)
    p.quadTo(1035.54, -664.00, 1023.29, -624.00)
    p.lineTo(862.84, -65.63)
    p.quadTo(852.96, -33.63, 825.83, -11.31)
    p.quadTo(798.71, 11.00, 760.96, 11.00)
    p.lineTo(707.71, 11.00)
    p.quadTo(674.58, 11.00, 647.27, -10.81)
    p.quadTo(619.96, -32.63, 610.71, -63.38)
    p.lineTo(525.92, -356.83)
    p.lineTo(515.25, -401.16)
    p.lineTo(513.75, -401.16)
    p.lineTo(502.58, -356.50)
    p.lineTo(417.63, -63.75)
    p.quadTo(408.75, -32.63, 380.94, -10.81)
    p.quadTo(353.13, 11.00, 319.75, 11.00)
    p.close()
    return p
}
private func md3Path_UiBold_22() -> DashPath {
    let p = DashPath()
    p.moveTo(126.75, 9.25)
    p.quadTo(92.88, 9.25, 68.19, -15.63)
    p.quadTo(43.50, -40.50, 52.50, -75.25)
    p.lineTo(52.50, -604.00)
    p.quadTo(52.50, -655.50, 88.06, -692.37)
    p.quadTo(123.63, -729.25, 166.08, -729.25)
    p.lineTo(235.96, -729.25)
    p.quadTo(273.21, -729.25, 305.59, -706.00)
    p.quadTo(337.96, -682.75, 350.96, -651.12)
    p.lineTo(493.33, -301.17)
    p.lineTo(493.33, -301.17)
    p.lineTo(494.83, -301.17)
    p.lineTo(494.83, -301.17)
    p.lineTo(633.79, -651.12)
    p.quadTo(646.17, -682.37, 678.10, -705.50)
    p.quadTo(710.04, -728.63, 746.67, -728.63)
    p.lineTo(814.96, -728.63)
    p.quadTo(864.59, -728.63, 899.21, -693.00)
    p.quadTo(933.84, -657.37, 933.84, -607.12)
    p.lineTo(933.84, -72.75)
    p.quadTo(933.84, -39.25, 910.09, -15.13)
    p.quadTo(886.34, 9.00, 853.09, 9.00)
    p.lineTo(798.75, 9.00)
    p.quadTo(765.50, 9.00, 741.75, -15.13)
    p.quadTo(718.00, -39.25, 718.00, -72.75)
    p.lineTo(718.00, -320.33)
    p.lineTo(719.17, -362.16)
    p.lineTo(718.17, -362.16)
    p.lineTo(718.17, -362.16)
    p.lineTo(594.67, -48.63)
    p.quadTo(585.67, -25.25, 562.73, -8.31)
    p.quadTo(539.79, 8.63, 512.42, 8.63)
    p.lineTo(470.58, 8.63)
    p.quadTo(443.58, 8.63, 420.46, -8.31)
    p.quadTo(397.33, -25.25, 388.33, -48.63)
    p.lineTo(266.17, -361.33)
    p.lineTo(266.17, -361.33)
    p.lineTo(264.33, -361.33)
    p.lineTo(265.83, -319.16)
    p.lineTo(265.83, -75.25)
    p.quadTo(265.83, -40.50, 241.15, -15.63)
    p.quadTo(216.46, 9.25, 182.33, 9.25)
    p.close()
    return p
}
private func md3Path_UiBold_23() -> DashPath {
    let p = DashPath()
    p.moveTo(132.75, 9.88)
    p.quadTo(94.75, 9.88, 69.12, -16.06)
    p.quadTo(43.50, -42.00, 43.50, -80.38)
    p.lineTo(43.50, -636.00)
    p.quadTo(43.50, -673.00, 69.81, -699.44)
    p.quadTo(96.13, -725.88, 132.75, -725.88)
    p.lineTo(191.79, -725.88)
    p.quadTo(228.42, -725.88, 254.54, -699.44)
    p.quadTo(280.67, -673.00, 280.67, -636.00)
    p.lineTo(280.67, -80.38)
    p.quadTo(280.67, -41.63, 255.23, -15.88)
    p.quadTo(229.79, 9.88, 192.04, 9.88)
    p.close()
    return p
}
private func md3Path_UiBold_24() -> DashPath {
    let p = DashPath()
    p.moveTo(127.00, 9.25)
    p.quadTo(92.88, 9.25, 68.19, -15.75)
    p.quadTo(43.50, -40.75, 52.50, -75.88)
    p.lineTo(52.50, -622.12)
    p.quadTo(52.50, -665.12, 82.19, -695.81)
    p.quadTo(111.88, -726.50, 145.46, -726.50)
    p.lineTo(201.25, -726.50)
    p.quadTo(229.50, -726.50, 254.13, -711.06)
    p.quadTo(278.75, -695.62, 292.00, -672.12)
    p.lineTo(459.83, -391.84)
    p.lineTo(459.83, -391.84)
    p.lineTo(461.17, -391.84)
    p.lineTo(459.67, -445.17)
    p.lineTo(459.67, -641.37)
    p.quadTo(459.67, -675.87, 484.35, -700.56)
    p.quadTo(509.04, -725.25, 543.17, -725.25)
    p.lineTo(598.50, -725.25)
    p.quadTo(632.63, -725.25, 657.31, -700.56)
    p.quadTo(682.00, -675.87, 682.00, -641.37)
    p.lineTo(682.00, -84.13)
    p.quadTo(682.00, -45.25, 655.56, -18.13)
    p.quadTo(629.13, 9.00, 591.25, 9.00)
    p.lineTo(542.25, 9.00)
    p.quadTo(517.62, 9.00, 496.50, -4.00)
    p.quadTo(475.37, -17.00, 464.37, -34.63)
    p.lineTo(266.17, -340.83)
    p.lineTo(266.17, -340.83)
    p.lineTo(264.33, -340.83)
    p.lineTo(265.83, -288.16)
    p.lineTo(265.83, -75.63)
    p.quadTo(265.83, -40.75, 241.33, -15.75)
    p.quadTo(216.83, 9.25, 182.58, 9.25)
    p.close()
    return p
}
private func md3Path_UiBold_25() -> DashPath {
    let p = DashPath()
    p.moveTo(296.58, -93.79)
    p.quadTo(268.33, -93.79, 248.08, -114.10)
    p.quadTo(227.83, -134.42, 227.83, -162.54)
    p.lineTo(227.83, -554.79)
    p.quadTo(227.83, -582.92, 247.96, -603.23)
    p.quadTo(268.08, -623.54, 296.58, -623.54)
    p.lineTo(342.42, -623.54)
    p.quadTo(370.67, -623.54, 390.92, -603.23)
    p.quadTo(411.17, -582.92, 411.17, -554.79)
    p.lineTo(411.17, -162.54)
    p.quadTo(411.17, -134.42, 390.92, -114.10)
    p.quadTo(370.67, -93.79, 342.42, -93.79)
    p.close()
    p.moveTo(125.75, -269.50)
    p.quadTo(97.62, -269.50, 77.87, -289.25)
    p.quadTo(58.12, -309.00, 58.12, -336.50)
    p.lineTo(58.12, -381.17)
    p.quadTo(58.12, -408.67, 77.87, -428.42)
    p.quadTo(97.62, -448.17, 125.75, -448.17)
    p.lineTo(514.58, -448.17)
    p.quadTo(542.71, -448.17, 562.46, -428.42)
    p.quadTo(582.21, -408.67, 582.21, -381.17)
    p.lineTo(582.21, -336.50)
    p.quadTo(582.21, -309.00, 562.46, -289.25)
    p.quadTo(542.71, -269.50, 514.58, -269.50)
    p.close()
    return p
}

private func md3Idx_UiBold(_ ch: String) -> Int {
    switch ch {
    case "0": return 0
    case "1": return 1
    case "2": return 2
    case "3": return 3
    case "4": return 4
    case "5": return 5
    case "6": return 6
    case "7": return 7
    case "8": return 8
    case "9": return 9
    case ".": return 10
    case "-": return 11
    case ":": return 12
    case "%": return 13
    case "F": return 14
    case "R": return 15
    case "B": return 16
    case "A": return 17
    case "K": return 18
    case "P": return 19
    case "H": return 20
    case "W": return 21
    case "M": return 22
    case "I": return 23
    case "N": return 24
    case "+": return 25
    case " ": return -2
    default: return -1
    }
}

private func md3Path_UiSub_0() -> DashPath {
    let p = DashPath()
    p.moveTo(317.70, 13.40)
    p.quadTo(190.17, 13.40, 112.32, -88.07)
    p.quadTo(34.47, -189.53, 34.47, -352.33)
    p.lineTo(34.47, -365.03)
    p.quadTo(34.47, -527.97, 112.38, -628.68)
    p.quadTo(190.30, -729.40, 317.70, -729.40)
    p.quadTo(445.23, -729.40, 523.65, -628.05)
    p.quadTo(602.07, -526.70, 602.07, -365.03)
    p.lineTo(602.07, -352.33)
    p.quadTo(602.07, -191.43, 523.97, -89.02)
    p.quadTo(445.87, 13.40, 317.70, 13.40)
    p.close()
    p.moveTo(318.33, -159.53)
    p.quadTo(366.00, -159.53, 390.95, -205.68)
    p.quadTo(415.90, -251.83, 415.90, -349.30)
    p.lineTo(415.90, -366.30)
    p.quadTo(415.90, -464.67, 390.38, -510.57)
    p.quadTo(364.87, -556.47, 317.70, -556.47)
    p.quadTo(271.80, -556.47, 246.28, -509.68)
    p.quadTo(220.77, -462.90, 220.77, -366.93)
    p.lineTo(220.77, -349.30)
    p.quadTo(220.77, -254.37, 245.97, -206.95)
    p.quadTo(271.17, -159.53, 318.33, -159.53)
    p.close()
    return p
}
private func md3Path_UiSub_1() -> DashPath {
    let p = DashPath()
    p.moveTo(361.98, 7.65)
    p.quadTo(333.36, 7.65, 313.00, -12.90)
    p.quadTo(292.63, -33.45, 292.63, -62.45)
    p.lineTo(292.63, -487.01)
    p.lineTo(292.63, -487.01)
    p.lineTo(292.63, -487.01)
    p.lineTo(292.63, -487.01)
    p.lineTo(197.85, -419.92)
    p.quadTo(178.97, -405.57, 155.47, -409.43)
    p.quadTo(131.97, -413.29, 118.75, -432.17)
    p.lineTo(96.18, -463.63)
    p.quadTo(82.48, -482.70, 86.63, -506.54)
    p.quadTo(90.78, -530.38, 110.23, -543.98)
    p.lineTo(331.70, -699.23)
    p.quadTo(348.65, -711.35, 360.66, -716.51)
    p.quadTo(372.67, -721.67, 386.20, -721.67)
    p.lineTo(416.89, -721.67)
    p.quadTo(443.54, -721.67, 460.55, -703.39)
    p.quadTo(477.57, -685.10, 477.57, -656.75)
    p.lineTo(477.57, -62.45)
    p.quadTo(477.57, -33.45, 457.20, -12.90)
    p.quadTo(436.84, 7.65, 408.22, 7.65)
    p.close()
    return p
}
private func md3Path_UiSub_2() -> DashPath {
    let p = DashPath()
    p.moveTo(124.72, 0.00)
    p.quadTo(95.88, 0.00, 75.74, -18.86)
    p.quadTo(55.60, -37.72, 55.60, -66.30)
    p.lineTo(55.60, -99.41)
    p.quadTo(55.60, -115.36, 61.93, -127.62)
    p.quadTo(68.25, -139.88, 77.98, -149.03)
    p.lineTo(261.13, -337.80)
    p.quadTo(311.30, -387.90, 337.82, -423.93)
    p.quadTo(364.33, -459.97, 364.33, -491.34)
    p.lineTo(364.33, -492.58)
    p.quadTo(364.33, -523.01, 345.55, -540.30)
    p.quadTo(326.76, -557.60, 295.62, -557.60)
    p.quadTo(267.98, -557.60, 248.42, -543.55)
    p.quadTo(228.87, -529.50, 211.15, -499.51)
    p.quadTo(198.12, -480.28, 177.17, -474.35)
    p.quadTo(156.22, -468.41, 134.32, -478.51)
    p.lineTo(98.68, -496.11)
    p.quadTo(76.40, -506.96, 69.08, -530.37)
    p.quadTo(61.75, -553.78, 74.30, -580.88)
    p.quadTo(106.29, -651.03, 169.26, -690.21)
    p.quadTo(232.23, -729.40, 317.44, -729.40)
    p.quadTo(427.86, -729.40, 492.41, -671.56)
    p.quadTo(556.97, -613.72, 556.97, -520.27)
    p.lineTo(556.97, -519.17)
    p.quadTo(556.97, -460.53, 529.23, -410.55)
    p.quadTo(501.50, -360.57, 440.13, -299.90)
    p.lineTo(306.90, -162.40)
    p.lineTo(306.90, -162.40)
    p.lineTo(307.90, -160.90)
    p.lineTo(307.90, -160.90)
    p.lineTo(519.53, -160.90)
    p.quadTo(544.46, -160.90, 562.45, -143.10)
    p.quadTo(580.43, -125.30, 580.43, -100.75)
    p.lineTo(580.43, -60.15)
    p.quadTo(580.43, -35.60, 562.45, -17.80)
    p.quadTo(544.46, 0.00, 519.53, 0.00)
    p.close()
    return p
}
private func md3Path_UiSub_3() -> DashPath {
    let p = DashPath()
    p.moveTo(312.83, 13.40)
    p.quadTo(239.03, 13.40, 187.64, -6.54)
    p.quadTo(136.25, -26.47, 104.55, -58.15)
    p.quadTo(72.85, -89.82, 56.22, -131.28)
    p.quadTo(45.64, -157.53, 55.94, -180.71)
    p.quadTo(66.24, -203.88, 87.19, -212.66)
    p.lineTo(124.97, -225.91)
    p.quadTo(145.82, -235.06, 166.43, -230.12)
    p.quadTo(187.04, -225.18, 198.47, -205.58)
    p.quadTo(208.14, -187.30, 220.00, -173.38)
    p.quadTo(231.87, -159.46, 249.53, -151.90)
    p.quadTo(267.20, -144.33, 295.93, -144.33)
    p.quadTo(334.59, -144.33, 358.44, -164.50)
    p.quadTo(382.29, -184.67, 382.29, -220.80)
    p.lineTo(382.29, -225.10)
    p.quadTo(382.29, -258.90, 357.74, -279.63)
    p.quadTo(333.19, -300.37, 286.72, -300.37)
    p.lineTo(254.58, -300.37)
    p.quadTo(234.31, -300.37, 220.31, -315.08)
    p.quadTo(206.31, -329.79, 206.31, -350.07)
    p.lineTo(206.31, -382.94)
    p.quadTo(206.31, -403.22, 220.50, -417.74)
    p.quadTo(234.68, -432.27, 255.06, -432.27)
    p.lineTo(284.75, -432.27)
    p.quadTo(325.69, -432.27, 346.88, -451.33)
    p.quadTo(368.06, -470.40, 368.06, -500.87)
    p.lineTo(368.06, -504.43)
    p.quadTo(368.06, -535.63, 347.88, -553.27)
    p.quadTo(327.69, -570.90, 293.86, -570.90)
    p.quadTo(271.07, -570.90, 255.61, -564.55)
    p.quadTo(240.15, -558.21, 229.04, -546.93)
    p.quadTo(217.93, -535.64, 207.47, -518.05)
    p.quadTo(195.77, -501.58, 175.16, -496.64)
    p.quadTo(154.55, -491.70, 134.35, -502.28)
    p.lineTo(100.66, -519.21)
    p.quadTo(80.18, -529.78, 72.92, -552.58)
    p.quadTo(65.66, -575.38, 79.63, -600.11)
    p.quadTo(99.68, -638.17, 131.48, -667.33)
    p.quadTo(163.29, -696.50, 208.19, -712.95)
    p.quadTo(253.09, -729.40, 317.12, -729.40)
    p.quadTo(417.66, -729.40, 481.14, -680.67)
    p.quadTo(544.62, -631.93, 544.62, -548.93)
    p.lineTo(544.62, -546.23)
    p.quadTo(544.62, -492.27, 516.94, -450.90)
    p.quadTo(489.26, -409.53, 437.86, -390.37)
    p.lineTo(437.86, -388.87)
    p.quadTo(499.37, -373.77, 535.87, -327.30)
    p.quadTo(572.37, -280.84, 572.37, -214.44)
    p.lineTo(572.37, -210.51)
    p.quadTo(572.37, -111.77, 503.00, -49.19)
    p.quadTo(433.63, 13.40, 312.83, 13.40)
    p.close()
    return p
}
private func md3Path_UiSub_4() -> DashPath {
    let p = DashPath()
    p.moveTo(409.88, 6.80)
    p.quadTo(383.53, 6.80, 364.83, -12.09)
    p.quadTo(346.13, -30.97, 346.13, -57.32)
    p.lineTo(346.13, -203.27)
    p.lineTo(353.10, -231.30)
    p.lineTo(353.10, -575.03)
    p.lineTo(353.10, -575.03)
    p.lineTo(422.13, -499.00)
    p.lineTo(351.47, -499.00)
    p.lineTo(351.47, -499.00)
    p.lineTo(204.17, -270.73)
    p.lineTo(204.17, -270.73)
    p.lineTo(204.17, -270.73)
    p.lineTo(204.17, -270.73)
    p.lineTo(413.73, -270.73)
    p.lineTo(454.90, -273.13)
    p.lineTo(543.52, -273.13)
    p.quadTo(567.12, -273.13, 583.78, -256.47)
    p.quadTo(600.44, -239.81, 600.44, -216.68)
    p.lineTo(600.44, -179.02)
    p.quadTo(600.44, -155.79, 583.78, -139.13)
    p.quadTo(567.12, -122.47, 543.52, -122.47)
    p.lineTo(101.58, -122.47)
    p.quadTo(70.23, -122.47, 49.36, -141.59)
    p.quadTo(28.48, -160.72, 28.48, -189.52)
    p.lineTo(28.48, -221.72)
    p.quadTo(28.48, -232.67, 31.83, -242.53)
    p.quadTo(35.18, -252.39, 41.98, -263.44)
    p.lineTo(314.46, -683.23)
    p.quadTo(325.51, -700.33, 344.82, -712.41)
    p.quadTo(364.13, -724.50, 387.08, -724.50)
    p.lineTo(432.15, -724.50)
    p.quadTo(468.32, -724.50, 492.16, -699.29)
    p.quadTo(516.00, -674.08, 516.00, -638.00)
    p.lineTo(516.00, -57.32)
    p.quadTo(516.00, -30.97, 497.11, -12.09)
    p.quadTo(478.22, 6.80, 452.35, 6.80)
    p.close()
    return p
}
private func md3Path_UiSub_5() -> DashPath {
    let p = DashPath()
    p.moveTo(313.87, 13.40)
    p.quadTo(245.72, 13.40, 196.03, -5.07)
    p.quadTo(146.35, -23.53, 112.80, -55.13)
    p.quadTo(79.24, -86.72, 61.23, -131.43)
    p.quadTo(49.23, -157.85, 59.04, -182.49)
    p.quadTo(68.85, -207.12, 91.60, -217.05)
    p.lineTo(129.20, -232.39)
    p.quadTo(151.95, -242.22, 173.09, -236.39)
    p.quadTo(194.22, -230.57, 204.52, -212.02)
    p.quadTo(214.82, -189.20, 227.84, -175.02)
    p.quadTo(240.86, -160.85, 260.26, -152.97)
    p.quadTo(279.66, -145.10, 306.61, -145.10)
    p.quadTo(347.48, -145.10, 373.54, -169.95)
    p.quadTo(399.60, -194.81, 399.60, -234.04)
    p.lineTo(399.60, -240.84)
    p.quadTo(399.60, -279.55, 374.12, -304.43)
    p.quadTo(348.63, -329.31, 308.17, -329.31)
    p.quadTo(286.47, -329.31, 270.95, -322.73)
    p.quadTo(255.44, -316.16, 240.47, -300.91)
    p.quadTo(227.09, -290.38, 206.03, -289.33)
    p.quadTo(184.97, -288.28, 164.32, -297.43)
    p.lineTo(128.07, -312.51)
    p.quadTo(106.78, -321.66, 93.33, -343.21)
    p.quadTo(79.88, -364.76, 83.55, -394.31)
    p.lineTo(113.41, -635.10)
    p.quadTo(117.66, -670.18, 143.41, -693.09)
    p.quadTo(169.16, -716.00, 204.51, -716.00)
    p.lineTo(486.89, -716.00)
    p.quadTo(511.82, -716.00, 529.62, -698.44)
    p.quadTo(547.42, -680.88, 547.42, -656.33)
    p.lineTo(547.42, -616.04)
    p.quadTo(547.42, -591.49, 529.62, -573.93)
    p.quadTo(511.82, -556.37, 486.89, -556.37)
    p.lineTo(248.97, -556.37)
    p.lineTo(231.40, -427.30)
    p.lineTo(231.40, -427.30)
    p.lineTo(232.90, -426.67)
    p.quadTo(255.23, -443.43, 286.40, -453.87)
    p.quadTo(317.57, -464.30, 360.37, -464.30)
    p.quadTo(457.97, -464.30, 520.80, -403.10)
    p.quadTo(583.63, -341.90, 583.63, -241.23)
    p.lineTo(583.63, -235.20)
    p.quadTo(583.63, -123.53, 508.35, -55.07)
    p.quadTo(433.07, 13.40, 313.87, 13.40)
    p.close()
    return p
}
private func md3Path_UiSub_6() -> DashPath {
    let p = DashPath()
    p.moveTo(317.37, 12.77)
    p.quadTo(198.74, 12.77, 124.44, -56.92)
    p.quadTo(50.13, -126.62, 50.13, -236.53)
    p.lineTo(50.13, -241.83)
    p.quadTo(50.13, -298.77, 74.70, -355.01)
    p.quadTo(99.27, -411.26, 155.93, -485.43)
    p.lineTo(312.33, -694.69)
    p.quadTo(329.90, -717.44, 356.44, -722.35)
    p.quadTo(382.98, -727.27, 405.75, -711.97)
    p.lineTo(442.81, -686.62)
    p.quadTo(466.81, -670.47, 470.97, -642.95)
    p.quadTo(475.13, -615.43, 456.03, -593.09)
    p.lineTo(357.27, -466.40)
    p.lineTo(357.27, -466.40)
    p.lineTo(357.77, -465.27)
    p.quadTo(364.53, -468.83, 374.25, -470.48)
    p.quadTo(383.97, -472.13, 394.30, -472.13)
    p.quadTo(478.13, -472.13, 533.30, -410.52)
    p.quadTo(588.47, -348.90, 588.47, -251.27)
    p.lineTo(588.47, -246.37)
    p.quadTo(588.47, -131.40, 512.25, -59.32)
    p.quadTo(436.04, 12.77, 317.37, 12.77)
    p.close()
    p.moveTo(320.07, -144.20)
    p.quadTo(360.63, -144.20, 387.60, -170.42)
    p.quadTo(414.57, -196.63, 414.57, -238.03)
    p.lineTo(414.57, -244.20)
    p.quadTo(414.57, -285.73, 387.97, -311.65)
    p.quadTo(361.37, -337.57, 320.43, -337.57)
    p.quadTo(277.90, -337.57, 251.17, -311.40)
    p.quadTo(224.43, -285.23, 224.43, -243.33)
    p.lineTo(224.43, -237.67)
    p.quadTo(224.43, -196.63, 252.08, -170.42)
    p.quadTo(279.73, -144.20, 320.07, -144.20)
    p.close()
    return p
}
private func md3Path_UiSub_7() -> DashPath {
    let p = DashPath()
    p.moveTo(174.87, -18.97)
    p.quadTo(149.18, -30.97, 140.01, -58.32)
    p.quadTo(130.85, -85.67, 144.18, -111.74)
    p.lineTo(374.23, -552.83)
    p.lineTo(374.23, -552.83)
    p.lineTo(373.87, -554.47)
    p.lineTo(373.87, -554.47)
    p.lineTo(127.80, -554.47)
    p.quadTo(102.40, -554.47, 84.36, -572.27)
    p.quadTo(66.33, -590.07, 66.33, -615.09)
    p.lineTo(66.33, -655.48)
    p.quadTo(66.33, -680.03, 84.36, -698.01)
    p.quadTo(102.40, -716.00, 127.80, -716.00)
    p.lineTo(495.49, -716.00)
    p.quadTo(532.22, -716.00, 556.05, -692.54)
    p.quadTo(579.89, -669.08, 579.89, -635.38)
    p.lineTo(579.89, -599.00)
    p.quadTo(579.89, -584.85, 576.30, -574.33)
    p.quadTo(572.72, -563.80, 568.09, -554.65)
    p.lineTo(307.63, -31.76)
    p.quadTo(295.16, -5.96, 268.37, 3.54)
    p.quadTo(241.58, 13.04, 216.26, 1.42)
    p.close()
    return p
}
private func md3Path_UiSub_8() -> DashPath {
    let p = DashPath()
    p.moveTo(318.83, 13.40)
    p.quadTo(198.20, 13.40, 122.75, -45.25)
    p.quadTo(47.30, -103.90, 47.30, -199.87)
    p.lineTo(47.30, -203.80)
    p.quadTo(47.30, -264.87, 79.50, -312.03)
    p.quadTo(111.70, -359.20, 168.20, -379.73)
    p.lineTo(168.20, -381.37)
    p.quadTo(129.17, -400.60, 103.75, -438.60)
    p.quadTo(78.33, -476.60, 78.33, -530.83)
    p.lineTo(78.33, -533.90)
    p.quadTo(78.33, -622.60, 143.32, -676.00)
    p.quadTo(208.30, -729.40, 318.97, -729.40)
    p.quadTo(429.50, -729.40, 493.85, -676.00)
    p.quadTo(558.20, -622.60, 558.20, -533.90)
    p.lineTo(558.20, -530.83)
    p.quadTo(558.20, -476.60, 532.42, -438.23)
    p.quadTo(506.63, -399.87, 467.83, -381.37)
    p.lineTo(467.83, -379.73)
    p.quadTo(524.47, -359.20, 556.92, -312.10)
    p.quadTo(589.37, -265.00, 589.37, -203.80)
    p.lineTo(589.37, -199.50)
    p.quadTo(589.37, -103.40, 514.48, -45.00)
    p.quadTo(439.60, 13.40, 318.83, 13.40)
    p.close()
    p.moveTo(318.33, -129.13)
    p.quadTo(359.73, -129.13, 386.15, -153.47)
    p.quadTo(412.57, -177.80, 412.57, -215.77)
    p.lineTo(412.57, -221.33)
    p.quadTo(412.57, -259.67, 386.15, -284.93)
    p.quadTo(359.73, -310.20, 318.33, -310.20)
    p.quadTo(277.30, -310.20, 250.70, -285.37)
    p.quadTo(224.10, -260.53, 224.10, -222.07)
    p.lineTo(224.10, -216.63)
    p.quadTo(224.10, -178.17, 250.45, -153.65)
    p.quadTo(276.80, -129.13, 318.33, -129.13)
    p.close()
    p.moveTo(318.33, -433.00)
    p.quadTo(354.17, -433.00, 376.13, -454.60)
    p.quadTo(398.10, -476.20, 398.10, -509.47)
    p.lineTo(398.10, -513.53)
    p.quadTo(398.10, -546.80, 376.02, -567.78)
    p.quadTo(353.93, -588.77, 318.33, -588.77)
    p.quadTo(283.23, -588.77, 260.83, -567.78)
    p.quadTo(238.43, -546.80, 238.43, -513.53)
    p.lineTo(238.43, -509.47)
    p.quadTo(238.43, -476.20, 260.47, -454.60)
    p.quadTo(282.50, -433.00, 318.33, -433.00)
    p.close()
    return p
}
private func md3Path_UiSub_9() -> DashPath {
    let p = DashPath()
    p.moveTo(318.79, -728.77)
    p.quadTo(437.42, -728.77, 511.66, -659.08)
    p.quadTo(585.90, -589.38, 585.90, -479.47)
    p.lineTo(585.90, -474.17)
    p.quadTo(585.90, -417.23, 561.33, -360.99)
    p.quadTo(536.77, -304.74, 480.10, -230.57)
    p.lineTo(323.84, -21.31)
    p.quadTo(306.27, 1.44, 279.73, 6.35)
    p.quadTo(253.19, 11.27, 230.42, -4.03)
    p.lineTo(193.73, -29.38)
    p.quadTo(169.73, -45.53, 165.31, -73.05)
    p.quadTo(160.90, -100.57, 180.50, -122.91)
    p.lineTo(278.77, -249.60)
    p.lineTo(278.77, -249.60)
    p.lineTo(278.27, -250.73)
    p.quadTo(271.50, -247.17, 261.78, -245.52)
    p.quadTo(252.07, -243.87, 242.37, -243.87)
    p.quadTo(158.40, -243.87, 103.23, -305.48)
    p.quadTo(48.07, -367.10, 48.07, -464.73)
    p.lineTo(48.07, -469.63)
    p.quadTo(48.07, -584.60, 124.03, -656.68)
    p.quadTo(199.99, -728.77, 318.79, -728.77)
    p.close()
    p.moveTo(316.47, -571.80)
    p.quadTo(275.90, -571.80, 248.68, -545.58)
    p.quadTo(221.47, -519.37, 221.47, -477.97)
    p.lineTo(221.47, -471.80)
    p.quadTo(221.47, -430.27, 248.32, -404.35)
    p.quadTo(275.17, -378.43, 316.10, -378.43)
    p.quadTo(358.13, -378.43, 384.87, -404.60)
    p.quadTo(411.60, -430.77, 411.60, -472.67)
    p.lineTo(411.60, -478.33)
    p.quadTo(411.60, -519.37, 383.95, -545.58)
    p.quadTo(356.30, -571.80, 316.47, -571.80)
    p.close()
    return p
}
private func md3Path_UiSub_10() -> DashPath {
    let p = DashPath()
    p.moveTo(159.67, 6.90)
    p.quadTo(112.90, 6.90, 82.17, -23.58)
    p.quadTo(51.43, -54.07, 51.43, -100.33)
    p.quadTo(51.43, -146.10, 82.17, -176.65)
    p.quadTo(112.90, -207.20, 159.67, -207.20)
    p.quadTo(205.80, -207.20, 236.53, -176.65)
    p.quadTo(267.27, -146.10, 267.27, -100.33)
    p.quadTo(267.27, -54.07, 236.53, -23.58)
    p.quadTo(205.80, 6.90, 159.67, 6.90)
    p.close()
    return p
}
private func md3Path_UiSub_11() -> DashPath {
    let p = DashPath()
    p.moveTo(48.10, -260.47)
    p.quadTo(24.30, -260.47, 7.40, -277.65)
    p.quadTo(-9.50, -294.84, -9.50, -319.02)
    p.lineTo(-9.50, -357.68)
    p.quadTo(-9.50, -381.86, 7.40, -399.05)
    p.quadTo(24.30, -416.23, 48.10, -416.23)
    p.lineTo(232.80, -416.23)
    p.quadTo(256.60, -416.23, 273.50, -399.05)
    p.quadTo(290.40, -381.86, 290.40, -357.68)
    p.lineTo(290.40, -319.02)
    p.quadTo(290.40, -294.84, 273.50, -277.65)
    p.quadTo(256.60, -260.47, 232.80, -260.47)
    p.close()
    return p
}
private func md3Path_UiSub_12() -> DashPath {
    let p = DashPath()
    p.moveTo(198.12, -115.64)
    p.lineTo(173.87, -350.46)
    p.lineTo(173.87, -350.46)
    p.lineTo(173.87, -350.46)
    p.lineTo(442.04, -685.15)
    p.quadTo(457.09, -703.70, 473.25, -713.73)
    p.quadTo(489.42, -723.75, 509.94, -723.75)
    p.lineTo(567.80, -723.75)
    p.quadTo(611.82, -723.75, 630.77, -685.34)
    p.quadTo(649.72, -646.93, 617.30, -610.18)
    p.lineTo(389.91, -337.55)
    p.close()
    p.moveTo(121.47, 8.12)
    p.quadTo(91.80, 8.12, 70.35, -13.51)
    p.quadTo(48.90, -35.15, 48.90, -65.20)
    p.lineTo(48.90, -651.18)
    p.quadTo(48.90, -680.85, 70.35, -702.49)
    p.quadTo(91.80, -724.12, 121.47, -724.12)
    p.lineTo(169.32, -724.12)
    p.quadTo(198.90, -724.12, 220.35, -702.49)
    p.quadTo(241.80, -680.85, 241.80, -651.18)
    p.lineTo(241.80, -65.20)
    p.quadTo(241.80, -35.15, 220.54, -13.51)
    p.quadTo(199.27, 8.12, 169.32, 8.12)
    p.close()
    p.moveTo(534.14, 8.22)
    p.quadTo(510.79, 8.22, 493.88, -3.31)
    p.quadTo(476.97, -14.85, 464.19, -33.57)
    p.lineTo(269.51, -336.47)
    p.lineTo(406.91, -474.80)
    p.lineTo(642.18, -109.92)
    p.quadTo(673.68, -65.67, 653.70, -28.72)
    p.quadTo(633.71, 8.22, 591.18, 8.22)
    p.close()
    return p
}
private func md3Path_UiSub_13() -> DashPath {
    let p = DashPath()
    p.moveTo(119.10, 7.75)
    p.quadTo(90.47, 7.75, 69.69, -13.22)
    p.quadTo(48.90, -34.20, 52.50, -63.40)
    p.lineTo(52.50, -621.25)
    p.quadTo(52.50, -664.80, 82.59, -695.98)
    p.quadTo(112.67, -727.15, 152.38, -727.15)
    p.lineTo(211.61, -727.15)
    p.quadTo(243.16, -727.15, 270.51, -707.50)
    p.quadTo(297.86, -687.85, 308.91, -661.03)
    p.lineTo(471.53, -257.57)
    p.lineTo(471.53, -257.57)
    p.lineTo(473.03, -257.57)
    p.lineTo(473.03, -257.57)
    p.lineTo(633.54, -661.03)
    p.quadTo(644.12, -687.48, 671.18, -707.08)
    p.quadTo(698.24, -726.67, 729.32, -726.67)
    p.lineTo(787.16, -726.67)
    p.quadTo(829.28, -726.67, 858.66, -696.45)
    p.quadTo(888.03, -666.23, 888.03, -623.63)
    p.lineTo(888.03, -61.50)
    p.quadTo(888.03, -33.25, 867.96, -12.80)
    p.quadTo(847.88, 7.65, 819.73, 7.65)
    p.lineTo(773.70, 7.65)
    p.quadTo(745.55, 7.65, 725.47, -12.80)
    p.quadTo(705.40, -33.25, 705.40, -61.50)
    p.lineTo(705.40, -368.13)
    p.lineTo(706.77, -415.17)
    p.lineTo(705.77, -415.17)
    p.lineTo(705.77, -415.17)
    p.lineTo(557.82, -41.27)
    p.quadTo(550.17, -21.35, 530.75, -7.04)
    p.quadTo(511.34, 7.27, 488.02, 7.27)
    p.lineTo(452.38, 7.27)
    p.quadTo(429.43, 7.27, 409.83, -7.04)
    p.quadTo(390.23, -21.35, 382.58, -41.27)
    p.lineTo(236.37, -413.33)
    p.lineTo(236.37, -413.33)
    p.lineTo(234.73, -413.33)
    p.lineTo(236.23, -366.17)
    p.lineTo(236.23, -63.40)
    p.quadTo(236.23, -34.20, 215.45, -13.22)
    p.quadTo(194.66, 7.75, 165.93, 7.75)
    p.close()
    return p
}
private func md3Path_UiSub_14() -> DashPath {
    let p = DashPath()
    p.moveTo(123.75, 8.22)
    p.quadTo(91.90, 8.22, 70.40, -13.51)
    p.quadTo(48.90, -35.25, 48.90, -67.47)
    p.lineTo(48.90, -648.90)
    p.quadTo(48.90, -679.90, 71.01, -702.06)
    p.quadTo(93.12, -724.22, 123.75, -724.22)
    p.lineTo(173.39, -724.22)
    p.quadTo(204.02, -724.22, 225.94, -702.06)
    p.quadTo(247.87, -679.90, 247.87, -648.90)
    p.lineTo(247.87, -67.47)
    p.quadTo(247.87, -34.87, 226.55, -13.32)
    p.quadTo(205.24, 8.22, 173.49, 8.22)
    p.close()
    return p
}
private func md3Path_UiSub_15() -> DashPath {
    let p = DashPath()
    p.moveTo(119.20, 7.75)
    p.quadTo(90.47, 7.75, 69.69, -13.27)
    p.quadTo(48.90, -34.30, 52.50, -63.87)
    p.lineTo(52.50, -636.38)
    p.quadTo(52.50, -672.93, 77.76, -699.04)
    p.quadTo(103.02, -725.15, 135.36, -725.15)
    p.lineTo(182.95, -725.15)
    p.quadTo(206.85, -725.15, 227.72, -712.11)
    p.quadTo(248.60, -699.08, 259.75, -679.33)
    p.lineTo(471.63, -332.83)
    p.lineTo(471.63, -332.83)
    p.lineTo(472.77, -332.83)
    p.lineTo(471.27, -401.57)
    p.lineTo(471.27, -653.08)
    p.quadTo(471.27, -682.18, 492.05, -702.96)
    p.quadTo(512.84, -723.75, 541.57, -723.75)
    p.lineTo(588.30, -723.75)
    p.quadTo(617.02, -723.75, 637.81, -702.96)
    p.quadTo(658.60, -682.18, 658.60, -653.08)
    p.lineTo(658.60, -71.22)
    p.quadTo(658.60, -38.35, 636.21, -15.35)
    p.quadTo(613.82, 7.65, 581.80, 7.65)
    p.lineTo(540.30, 7.65)
    p.quadTo(519.43, 7.65, 501.53, -3.40)
    p.quadTo(483.63, -14.45, 474.28, -29.37)
    p.lineTo(236.37, -399.43)
    p.lineTo(236.37, -399.43)
    p.lineTo(234.73, -399.43)
    p.lineTo(236.23, -331.57)
    p.lineTo(236.23, -63.77)
    p.quadTo(236.23, -34.30, 215.63, -13.27)
    p.quadTo(195.03, 7.75, 166.03, 7.75)
    p.close()
    return p
}
private func md3Path_UiSub_16() -> DashPath {
    let p = DashPath()
    p.moveTo(298.03, -104.04)
    p.quadTo(273.68, -104.04, 256.36, -121.50)
    p.quadTo(239.03, -138.97, 239.03, -163.04)
    p.lineTo(239.03, -552.89)
    p.quadTo(239.03, -576.97, 256.31, -594.43)
    p.quadTo(273.58, -611.89, 298.03, -611.89)
    p.lineTo(337.37, -611.89)
    p.quadTo(361.72, -611.89, 379.04, -594.43)
    p.quadTo(396.37, -576.97, 396.37, -552.89)
    p.lineTo(396.37, -163.04)
    p.quadTo(396.37, -138.97, 379.04, -121.50)
    p.quadTo(361.72, -104.04, 337.37, -104.04)
    p.close()
    p.moveTo(124.85, -281.50)
    p.quadTo(100.78, -281.50, 83.88, -298.40)
    p.quadTo(66.98, -315.30, 66.98, -338.90)
    p.lineTo(66.98, -377.17)
    p.quadTo(66.98, -400.77, 83.88, -417.67)
    p.quadTo(100.78, -434.57, 124.85, -434.57)
    p.lineTo(511.68, -434.57)
    p.quadTo(535.76, -434.57, 552.66, -417.67)
    p.quadTo(569.56, -400.77, 569.56, -377.17)
    p.lineTo(569.56, -338.90)
    p.quadTo(569.56, -315.30, 552.66, -298.40)
    p.quadTo(535.76, -281.50, 511.68, -281.50)
    p.close()
    return p
}

private func md3Idx_UiSub(_ ch: String) -> Int {
    switch ch {
    case "0": return 0
    case "1": return 1
    case "2": return 2
    case "3": return 3
    case "4": return 4
    case "5": return 5
    case "6": return 6
    case "7": return 7
    case "8": return 8
    case "9": return 9
    case ".": return 10
    case "-": return 11
    case "K": return 12
    case "M": return 13
    case "I": return 14
    case "N": return 15
    case "+": return 16
    case " ": return -2
    default: return -1
    }
}

private func buildMd3GlyphBank() -> Md3GlyphBank {
    let b = Md3GlyphBank()
    var speedP: [DashPath] = []
    var speedA: [Double] = []
    speedP.append(md3Path_Speed_0())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_1())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_2())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_3())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_4())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_5())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_6())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_7())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_8())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_9())
    speedA.append(760.25)
    speedP.append(md3Path_Speed_10())
    speedA.append(464.36)
    b.speedPaths = speedP
    b.speedAdvs = speedA
    var gearP: [DashPath] = []
    var gearA: [Double] = []
    gearP.append(md3Path_Gear_0())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_1())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_2())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_3())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_4())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_5())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_6())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_7())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_8())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_9())
    gearA.append(905.76)
    gearP.append(md3Path_Gear_10())
    gearA.append(917.97)
    gearP.append(md3Path_Gear_11())
    gearA.append(961.91)
    gearP.append(md3Path_Gear_12())
    gearA.append(847.17)
    gearP.append(md3Path_Gear_13())
    gearA.append(910.64)
    gearP.append(md3Path_Gear_14())
    gearA.append(872.56)
    gearP.append(md3Path_Gear_15())
    gearA.append(866.70)
    gearP.append(md3Path_Gear_16())
    gearA.append(1001.95)
    gearP.append(md3Path_Gear_17())
    gearA.append(758.79)
    gearP.append(md3Path_Gear_18())
    gearA.append(988.28)
    gearP.append(md3Path_Gear_19())
    gearA.append(923.83)
    gearP.append(md3Path_Gear_20())
    gearA.append(952.64)
    gearP.append(md3Path_Gear_21())
    gearA.append(499.51)
    b.gearPaths = gearP
    b.gearAdvs = gearA
    var uiBoldP: [DashPath] = []
    var uiBoldA: [Double] = []
    uiBoldP.append(md3Path_UiBold_0())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_1())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_2())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_3())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_4())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_5())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_6())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_7())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_8())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_9())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_10())
    uiBoldA.append(320.00)
    uiBoldP.append(md3Path_UiBold_11())
    uiBoldA.append(275.50)
    uiBoldP.append(md3Path_UiBold_12())
    uiBoldA.append(320.00)
    uiBoldP.append(md3Path_UiBold_13())
    uiBoldA.append(640.50)
    uiBoldP.append(md3Path_UiBold_14())
    uiBoldA.append(555.50)
    uiBoldP.append(md3Path_UiBold_15())
    uiBoldA.append(683.00)
    uiBoldP.append(md3Path_UiBold_16())
    uiBoldA.append(663.00)
    uiBoldP.append(md3Path_UiBold_17())
    uiBoldA.append(713.50)
    uiBoldP.append(md3Path_UiBold_18())
    uiBoldA.append(710.50)
    uiBoldP.append(md3Path_UiBold_19())
    uiBoldA.append(652.00)
    uiBoldP.append(md3Path_UiBold_20())
    uiBoldA.append(731.50)
    uiBoldP.append(md3Path_UiBold_21())
    uiBoldA.append(1031.50)
    uiBoldP.append(md3Path_UiBold_22())
    uiBoldA.append(977.50)
    uiBoldP.append(md3Path_UiBold_23())
    uiBoldA.append(324.00)
    uiBoldP.append(md3Path_UiBold_24())
    uiBoldA.append(725.50)
    uiBoldP.append(md3Path_UiBold_25())
    uiBoldA.append(640.50)
    b.uiBoldPaths = uiBoldP
    b.uiBoldAdvs = uiBoldA
    var uiSubP: [DashPath] = []
    var uiSubA: [Double] = []
    uiSubP.append(md3Path_UiSub_0())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_1())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_2())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_3())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_4())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_5())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_6())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_7())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_8())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_9())
    uiSubA.append(636.50)
    uiSubP.append(md3Path_UiSub_10())
    uiSubA.append(318.00)
    uiSubP.append(md3Path_UiSub_11())
    uiSubA.append(281.00)
    uiSubP.append(md3Path_UiSub_12())
    uiSubA.append(678.50)
    uiSubP.append(md3Path_UiSub_13())
    uiSubA.append(937.00)
    uiSubP.append(md3Path_UiSub_14())
    uiSubA.append(297.00)
    uiSubP.append(md3Path_UiSub_15())
    uiSubA.append(707.50)
    uiSubP.append(md3Path_UiSub_16())
    uiSubA.append(636.50)
    b.uiSubPaths = uiSubP
    b.uiSubAdvs = uiSubA
    b.pinIcon = md3BuildPinIcon()
    b.stopwatchIcon = md3BuildStopwatchIcon()
    return b
}

private let gMd3State = Md3RuntimeState()
private let gMd3Glyphs = buildMd3GlyphBank()
private let gMd3LightTok = makeMd3LightTokens()
private let gMd3DarkTok = makeMd3DarkTokens()
private let gMd3NavPal = makeMd3NavPalette()

private func md3GlyphIndex(_ face: Int, _ ch: String) -> Int {
    if face == MD3_FACE_SPEED { return md3Idx_Speed(ch) }
    if face == MD3_FACE_GEAR { return md3Idx_Gear(ch) }
    if face == MD3_FACE_UIBOLD { return md3Idx_UiBold(ch) }
    return md3Idx_UiSub(ch)
}

private func md3SpaceAdv(_ face: Int) -> Double {
    if face == MD3_FACE_SPEED { return 330.08 }
    if face == MD3_FACE_GEAR { return 368.16 }
    if face == MD3_FACE_UIBOLD { return 320.00 }
    return 318.00
}

private func md3CapCenter(_ face: Int) -> Double {
    if face == MD3_FACE_SPEED { return 355.50 }
    if face == MD3_FACE_GEAR { return 355.50 }
    if face == MD3_FACE_UIBOLD { return 358.00 }
    return 358.00
}

private func md3GlyphAdv(_ face: Int, _ idx: Int) -> Double {
    if idx == -2 { return md3SpaceAdv(face) }
    if idx < 0 { return 0.0 }
    if face == MD3_FACE_SPEED { return gMd3Glyphs.speedAdvs[idx] }
    if face == MD3_FACE_GEAR { return gMd3Glyphs.gearAdvs[idx] }
    if face == MD3_FACE_UIBOLD { return gMd3Glyphs.uiBoldAdvs[idx] }
    return gMd3Glyphs.uiSubAdvs[idx]
}

private func md3GlyphPath(_ face: Int, _ idx: Int) -> DashPath {
    if face == MD3_FACE_SPEED { return gMd3Glyphs.speedPaths[idx] }
    if face == MD3_FACE_GEAR { return gMd3Glyphs.gearPaths[idx] }
    if face == MD3_FACE_UIBOLD { return gMd3Glyphs.uiBoldPaths[idx] }
    return gMd3Glyphs.uiSubPaths[idx]
}

private func measureMd3Text(_ face: Int, _ text: String, _ size: Double, _ tracking: Double) -> Double {
    let sc = size / 1000.0
    var total = 0.0
    var count = 0
    for rawCh in text {
        let ch = "\(rawCh)"
        let idx = md3GlyphIndex(face, ch)
        if idx != -1 {
            if count > 0 {
                total += tracking
            }
            total += md3GlyphAdv(face, idx) * sc
            count += 1
        }
    }
    return total
}

private func drawMd3Text(
    _ canvas: DashCanvas,
    _ face: Int,
    _ text: String,
    _ x: Double,
    _ y: Double,
    _ size: Double,
    _ color: DashColor,
    _ align: Int,
    _ tracking: Double,
    _ centralBaseline: Bool,
    _ scaleY: Double
) {
    if color.a <= 0.004 || strLen(text) <= 0 { return }
    let sc = size / 1000.0
    let totalW = (align == MD3_ALIGN_LEFT) ? 0.0 : measureMd3Text(face, text, size, tracking)
    var penX = x
    if align == MD3_ALIGN_CENTER {
        penX = x - totalW * 0.5
    } else if align == MD3_ALIGN_RIGHT {
        penX = x - totalW
    }
    let baseY = centralBaseline ? (y + md3CapCenter(face) * sc) : y

    for rawCh in text {
        let ch = "\(rawCh)"
        let idx = md3GlyphIndex(face, ch)
        if idx == -2 {
            penX += md3SpaceAdv(face) * sc + tracking
        } else if idx >= 0 {
            canvas.save()
            canvas.translate(dx: penX, dy: baseY)
            canvas.scale(sx: sc, sy: sc * scaleY)
            canvas.fillPath(path: md3GlyphPath(face, idx), color: color)
            canvas.restore()
            penX += md3GlyphAdv(face, idx) * sc + tracking
        }
    }
}

private func md3DigitValue(_ ch: String) -> Int {
    switch ch {
    case "0": return 0
    case "1": return 1
    case "2": return 2
    case "3": return 3
    case "4": return 4
    case "5": return 5
    case "6": return 6
    case "7": return 7
    case "8": return 8
    case "9": return 9
    default: return -1
    }
}

private func md3ClockHour(_ clockText: String) -> Int {
    var acc = 0
    var count = 0
    for rawCh in clockText {
        let ch = "\(rawCh)"
        if ch == ":" {
            break
        }
        let d = md3DigitValue(ch)
        if d >= 0 {
            acc = acc * 10 + d
            count += 1
            if count >= 2 { break }
        }
    }
    if count > 0 && acc >= 0 && acc <= 23 {
        return acc
    }
    return 12
}

private func md3UpperAsciiChar(_ ch: String) -> String {
    switch ch {
    case "a": return "A"
    case "b": return "B"
    case "c": return "C"
    case "d": return "D"
    case "e": return "E"
    case "f": return "F"
    case "g": return "G"
    case "n": return "N"
    case "p": return "P"
    case "r": return "R"
    case "s": return "S"
    case "x": return "X"
    default: return ch
    }
}

private func md3NormalizeGear(_ raw: String) -> String {
    var out = ""
    for rawCh in raw {
        let ch = md3UpperAsciiChar("\(rawCh)")
        if md3Idx_Gear(ch) >= 0 {
            out = out + ch
        }
    }
    return out
}

public func drawMd3ExpressiveTheme(
    canvas: DashCanvas,
    powerFX: PowerFXState,
    reactiveFX: ReactiveThemeState,
    s: TelemetrySnapshot
) {
    let ctx = beginReactiveThemeFrame(
        themeKey: "md3_5inch",
        canvas: canvas,
        state: reactiveFX,
        powerFX: powerFX,
        s: s
    )
    let stage = resolveResponsiveStage(ctx: ctx, policy: UpperLayoutPolicy.swapUpperLeftWidget)
    let sp = ctx.screen

    let clockStr = snapshotClockText(s)
    let hour = md3ClockHour(clockStr)
    let isDark = hour >= 17 || hour < 8
    let tok = isDark ? gMd3DarkTok : gMd3LightTok

    // 0. Base MD3 surface + permanent solid-black Ninebot native top status bar (`y = 0..44`)
    canvas.fillRect(
        rect: DashRect(x: 0.0, y: 0.0, width: sp.width, height: sp.height),
        color: tok.surface
    )
    let topBarH = sp.topInset > 0.0 ? sp.topInset : 44.0
    canvas.fillRect(
        rect: DashRect(x: 0.0, y: 0.0, width: sp.width, height: topBarH),
        color: rgba(0.0, 0.0, 0.0)
    )

    canvas.save()
    canvas.clipOutKeepouts()

    // Uniform scale guard if rendered on non-848x480 aspect target
    let uScale = dMin(sp.width / 848.0, sp.height / 480.0)
    let offX = (sp.width - 848.0 * uScale) * 0.5
    let offY = (sp.height - 480.0 * uScale) * 0.5
    let needsScale = dAbs(uScale - 1.0) > 0.002 || dAbs(offX) > 0.5 || dAbs(offY) > 0.5
    if needsScale {
        canvas.save()
        canvas.translate(dx: offX, dy: offY)
        canvas.scale(sx: uScale, sy: uScale)
    }

    let dt = (ctx.fx.dt > 0.0 && ctx.fx.dt < 0.5) ? ctx.fx.dt : 0.033
    let bat = resolveBatteryPresentation(s: s)

    // Resolve power reading
    var rawWatts = 0.0
    var hasLivePower = false
    if let vw = s.vehiclePowerWatts {
        rawWatts = vw
        hasLivePower = true
    } else if let pw = ctx.power.watts {
        rawWatts = pw
        hasLivePower = true
    }
    let targetKw = dClamp(rawWatts / 1000.0, -2.0, 9.9)

    // Battery state & wave rule: > +1000 W AND battery >= 30%
    var batPctVal = 0
    var hasBatPct = false
    if let p = bat.percent {
        batPctVal = iClamp(p, 0, 100)
        hasBatPct = true
    }
    let batFrac = hasBatPct ? dClamp(toDouble(batPctVal) / 100.0, 0.0, 1.0) : 0.0
    let lowBat = hasBatPct && batPctVal <= 15
    let waveAllowed = !hasBatPct || batPctVal >= 30
    let shouldWave = hasLivePower && rawWatts > 1000.0 && waveAllowed
    let targetWaveMix = shouldWave ? 1.0 : 0.0

    // Resolve single active gear inside upper speed ring (`P` when locked park; active gear when unlocked)
    var gearLabel = ""
    let isLockedPark = s.vehicleMainPowerOn == false && s.speedKmh < 0.5
    if isLockedPark {
        gearLabel = "P"
    } else {
        let candidateRaw = strLen(ctx.fx.activeGearLabel) > 0
            ? ctx.fx.activeGearLabel
            : (ctx.effectiveGear.hasData ? ctx.effectiveGear.label : "")
        if strLen(candidateRaw) > 0 {
            gearLabel = md3NormalizeGear(candidateRaw)
        }
    }

    if !gMd3State.initialized || ctx.fx.didSnap {
        gMd3State.initialized = true
        gMd3State.drumKw = targetKw
        gMd3State.batWaveMix = targetWaveMix
        gMd3State.gearPop = 0.0
        gMd3State.lastGearLabel = gearLabel
    } else {
        gMd3State.drumKw = reactiveExpEase(gMd3State.drumKw, targetKw, dt, 0.09)
        gMd3State.batWaveMix = reactiveExpEase(gMd3State.batWaveMix, targetWaveMix, dt, 0.10)
        if gMd3State.batWaveMix > 0.005 {
            gMd3State.waveAngle += dt * 2.8
            if gMd3State.waveAngle > 2.0 * DASH_PI {
                gMd3State.waveAngle -= 2.0 * DASH_PI
            }
        }
        if gearLabel != gMd3State.lastGearLabel {
            gMd3State.lastGearLabel = gearLabel
            gMd3State.gearPop = strLen(gearLabel) > 0 ? 1.0 : 0.0
        } else if gMd3State.gearPop > 0.0 {
            gMd3State.gearPop = dMax(0.0, gMd3State.gearPop - dt * 5.0)
        }
    }

    // 1. LEFT COLUMN: Navigation card <-> Time Pill + Sliding Power Drum
    if stage.navSlot.isVisible {
        let navSlot = SlotPlacement(
            rect: DashRect(x: 18.0, y: 56.0, width: 208.0, height: 354.0),
            alpha: stage.navSlot.alpha,
            scale: stage.navSlot.scale
        )
        drawNavViewportWidget(
            canvas: canvas,
            slot: navSlot,
            slideOffsetX: stage.navSlideOffsetX,
            ctx: ctx,
            pal: gMd3NavPal,
            frameStyle: NavFrameStyle.sportBezel
        )
    }

    if stage.upperAltSlot.isVisible {
        let altA = dClamp(stage.upperAltSlot.alpha, 0.0, 1.0)

        // 1A. Top-left flattened MD3 clock stadium pill (`18, 56, 208, 66, rx=33`)
        canvas.drawSolidCard(
            rect: DashRect(x: 18.0, y: 56.0, width: 208.0, height: 66.0),
            fill: withAlpha(tok.primary, altA),
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: 33.0
        )
        drawMd3Text(
            canvas, MD3_FACE_UIBOLD, clockStr,
            122.0, 106.0, 46.0,
            withAlpha(tok.onPrimary, altA),
            MD3_ALIGN_CENTER, 1.0, false, 1.0
        )

        // 1B. Middle-left sliding 0.1 kW Time-Picker Power Drum (`18, 132, 208, 248, rx=32`)
        canvas.drawSolidCard(
            rect: DashRect(x: 18.0, y: 132.0, width: 208.0, height: 248.0),
            fill: withAlpha(tok.surfaceContainerHigh, altA),
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: 32.0
        )
        canvas.drawSolidCard(
            rect: DashRect(x: 28.0, y: 215.0, width: 188.0, height: 82.0),
            fill: withAlpha(tok.surfaceContainerActive, altA),
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: 22.0
        )

        let drumClip = DashPath()
        drumClip.addRoundedRect(DashRect(x: 18.0, y: 132.0, width: 208.0, height: 248.0), 32.0)
        canvas.save()
        canvas.clipPath(path: drumClip, evenOdd: false)

        let stepFloat = dClamp(gMd3State.drumKw * 10.0, -20.0, 99.0)
        let centerIdx = roundInt(stepFloat)
        let frac = stepFloat - toDouble(centerIdx)
        let rowSpacing = 74.0
        let drumCenterY = 256.0

        for idx in 0..<7 {
            let offset = idx - 3
            let stepVal = centerIdx + offset
            if stepVal >= -20 && stepVal <= 99 {
                let dy = (toDouble(offset) - frac) * rowSpacing
                let dist = dMin(2.2, dAbs(dy) / rowSpacing)
                let rowY = drumCenterY + dy + 2.0
                let fSize = 66.0 - dMin(1.0, dist) * 28.0
                let scaleY = 1.0 - dMin(1.5, dist) * 0.14
                let rowAlpha = dMax(0.05, 1.0 - dist * 0.56) * altA
                let isCenter = dAbs(dy) < 24.0
                let isRegen = stepVal < 0
                let kwStr = stepVal == 0 ? "0.0" : fmt1(toDouble(stepVal) * 0.1)
                let face = isCenter ? MD3_FACE_UIBOLD : MD3_FACE_UISUB
                let txtBaseCol = isRegen ? tok.regenAccent : (isCenter ? tok.onSurface : tok.onSurfaceVariant)
                drawMd3Text(
                    canvas, face, kwStr,
                    122.0, rowY, fSize,
                    withAlpha(txtBaseCol, rowAlpha),
                    MD3_ALIGN_CENTER, 0.0, true, scaleY
                )
            }
        }

        // Top & bottom picker depth fade masks
        canvas.fillLinearGradient(
            rect: DashRect(x: 18.0, y: 132.0, width: 208.0, height: 68.0),
            x1: 18.0, y1: 132.0, x2: 18.0, y2: 200.0,
            colors: [withAlpha(tok.surfaceContainerHigh, 0.96 * altA), withAlpha(tok.surfaceContainerHigh, 0.0)],
            locations: [0.0, 1.0]
        )
        canvas.fillLinearGradient(
            rect: DashRect(x: 18.0, y: 312.0, width: 208.0, height: 68.0),
            x1: 18.0, y1: 312.0, x2: 18.0, y2: 380.0,
            colors: [withAlpha(tok.surfaceContainerHigh, 0.0), withAlpha(tok.surfaceContainerHigh, 0.96 * altA)],
            locations: [0.0, 1.0]
        )
        canvas.restore()

        // Top & bottom subtle grabber ticks + KW caption
        canvas.drawSolidCard(
            rect: DashRect(x: 106.0, y: 140.0, width: 32.0, height: 3.5),
            fill: withAlpha(tok.onSurfaceVariant, 0.28 * altA),
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: 1.75
        )
        canvas.drawSolidCard(
            rect: DashRect(x: 106.0, y: 368.5, width: 32.0, height: 3.5),
            fill: withAlpha(tok.onSurfaceVariant, 0.28 * altA),
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: 1.75
        )
        drawMd3Text(
            canvas, MD3_FACE_UIBOLD, "KW",
            122.0, 410.0, 30.0,
            withAlpha(tok.onSurfaceVariant, altA),
            MD3_ALIGN_CENTER, 2.5, false, 1.0
        )
    }

    // 2. ENLARGED CENTER HERO: Static 28px Speed Ring + Inner Single Gear Capsule + Giant Roboto Flex Speed
    let ringCx = 421.0
    let ringCy = 232.0
    let ringWidth = 28.0
    let ringR = 178.0 - ringWidth * 0.5
    let maxScale = dMax(25.0, s.maxScaleKmh)
    let speedFrac = dClamp(dMax(0.0, s.speedKmh) / maxScale, 0.0, 1.0)
    let startDeg = -90.0
    let totalSweep = speedFrac * 360.0
    let gapDeg = ((ringWidth + 10.0) / ringR) * (180.0 / DASH_PI)

    if speedFrac <= 0.004 {
        canvas.drawArc(
            cx: ringCx, cy: ringCy, radius: ringR,
            startDeg: startDeg, endDeg: startDeg + 359.5,
            color: tok.primaryTrack, lineWidth: ringWidth, cap: DashLineCap.round
        )
    } else if speedFrac >= 0.985 {
        canvas.drawArc(
            cx: ringCx, cy: ringCy, radius: ringR,
            startDeg: startDeg, endDeg: startDeg + 359.6,
            color: tok.primary, lineWidth: ringWidth, cap: DashLineCap.round
        )
    } else {
        let activeEnd = startDeg + dMax(2.0, totalSweep)
        let trackStart = activeEnd + gapDeg
        let trackEnd = startDeg + 360.0 - gapDeg
        canvas.drawArc(
            cx: ringCx, cy: ringCy, radius: ringR,
            startDeg: startDeg, endDeg: activeEnd,
            color: tok.primary, lineWidth: ringWidth, cap: DashLineCap.round
        )
        if trackEnd > trackStart + 2.0 {
            canvas.drawArc(
                cx: ringCx, cy: ringCy, radius: ringR,
                startDeg: trackStart, endDeg: trackEnd,
                color: tok.primaryTrack, lineWidth: ringWidth, cap: DashLineCap.round
            )
        }
    }

    // Single Current Gear Capsule inside upper Speed Ring (`421, 132`)
    if strLen(gearLabel) > 0 {
        let isPark = gearLabel == "P"
        let popScale = 1.0 + 0.08 * dSin(gMd3State.gearPop * DASH_PI)
        let pillW = (strLen(gearLabel) >= 2 ? 98.0 : 74.0) * popScale
        let pillH = 42.0 * popScale
        let fontSz = (strLen(gearLabel) >= 2 ? 25.0 : 27.0) * popScale
        let gFill = isPark ? tok.primary : tok.secondaryContainer
        let gTextCol = isPark ? tok.onPrimary : tok.onSecondaryContainer

        canvas.drawSolidCard(
            rect: DashRect(x: 421.0 - pillW * 0.5, y: 132.0 - pillH * 0.5, width: pillW, height: pillH),
            fill: gFill,
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: pillH * 0.5
        )
        drawMd3Text(
            canvas, MD3_FACE_GEAR, gearLabel,
            421.0, 132.0, fontSz,
            gTextCol,
            MD3_ALIGN_CENTER, 0.0, true, 1.0
        )
    }

    // Giant Roboto Flex Speed Digits + KPH
    let spdInt = roundInt(dMax(0.0, s.speedKmh))
    let spdSize = spdInt >= 100 ? 110.0 : 168.0
    let spdBaseY = spdInt >= 100 ? 278.0 : 294.0
    drawMd3Text(
        canvas, MD3_FACE_SPEED, "\(spdInt)",
        421.0, spdBaseY, spdSize,
        tok.onSurface,
        MD3_ALIGN_CENTER, 0.0, false, 1.0
    )
    drawMd3Text(
        canvas, MD3_FACE_UIBOLD, "KPH",
        421.0, 338.0, 33.0,
        tok.onSurfaceVariant,
        MD3_ALIGN_CENTER, 2.5, false, 1.0
    )

    // 3. LOWER SINGLE-LINE TPMS (`y = 424.0`, no temperature, Google Sans Flex)
    let tp = ctx.effectiveTires
    if tp.hasSamples {
        if let fp = tp.frontPressureBar {
            let fAlert = fp < 1.8 || fp > 3.2
            drawMd3Text(
                canvas, MD3_FACE_UIBOLD, "F \(fmt1(fp)) BAR",
                286.0, 424.0, 24.0,
                fAlert ? tok.error : tok.onSurface,
                MD3_ALIGN_CENTER, 0.4, false, 1.0
            )
        }
        if let rp = tp.rearPressureBar {
            let rAlert = rp < 1.8 || rp > 3.2
            drawMd3Text(
                canvas, MD3_FACE_UIBOLD, "R \(fmt1(rp)) BAR",
                556.0, 424.0, 24.0,
                rAlert ? tok.error : tok.onSurface,
                MD3_ALIGN_CENTER, 0.4, false, 1.0
            )
        }
    }

    // 4. LOWER-RIGHT MD3 TONAL PILLS (`x=616, w=216, h=60, rx=22`)
    // 4A. Trip Distance (`y=278`, location pin icon)
    canvas.drawSolidCard(
        rect: DashRect(x: 616.0, y: 278.0, width: 216.0, height: 60.0),
        fill: tok.secondaryContainer,
        stroke: rgba(0.0, 0.0, 0.0, 0.0),
        radius: 22.0
    )
    canvas.save()
    canvas.translate(dx: 632.0, dy: 293.0)
    canvas.fillPath(path: gMd3Glyphs.pinIcon, color: tok.onSecondaryContainer)
    canvas.restore()
    drawMd3Text(
        canvas, MD3_FACE_UIBOLD, fmt1(dMax(0.0, s.displayedTripDistanceKm)),
        768.0, 309.0, 36.0,
        tok.onSecondaryContainer,
        MD3_ALIGN_RIGHT, 0.0, true, 1.0
    )
    drawMd3Text(
        canvas, MD3_FACE_UISUB, "KM",
        774.0, 313.0, 21.0,
        tok.onSecondaryContainer,
        MD3_ALIGN_LEFT, 0.0, true, 1.0
    )

    // 4B. Trip Duration (`y=350`, stopwatch icon)
    canvas.drawSolidCard(
        rect: DashRect(x: 616.0, y: 350.0, width: 216.0, height: 60.0),
        fill: tok.secondaryContainer,
        stroke: rgba(0.0, 0.0, 0.0, 0.0),
        radius: 22.0
    )
    canvas.save()
    canvas.translate(dx: 632.0, dy: 365.0)
    canvas.fillPath(path: gMd3Glyphs.stopwatchIcon, color: tok.onSecondaryContainer)
    canvas.restore()
    let tripMins = floorInt(dMax(0.0, s.displayedTripDurationSec) / 60.0)
    drawMd3Text(
        canvas, MD3_FACE_UIBOLD, "\(tripMins)",
        762.0, 381.0, 36.0,
        tok.onSecondaryContainer,
        MD3_ALIGN_RIGHT, 0.0, true, 1.0
    )
    drawMd3Text(
        canvas, MD3_FACE_UISUB, "MIN",
        768.0, 385.0, 21.0,
        tok.onSecondaryContainer,
        MD3_ALIGN_LEFT, 0.0, true, 1.0
    )

    // 5. BOTTOM BAR (`yBar = 454.0`): Remaining Range + Android SquigglyProgress + Battery %
    var rangeStr = "--"
    if let rng = s.vehicleRangeKm {
        if rng >= 0.0 {
            rangeStr = "\(roundInt(rng))"
        }
    }
    let rangeW = measureMd3Text(MD3_FACE_UIBOLD, rangeStr, 44.0, 0.0)
    drawMd3Text(
        canvas, MD3_FACE_UIBOLD, rangeStr,
        18.0, 454.0, 44.0,
        tok.onSurface,
        MD3_ALIGN_LEFT, 0.0, true, 1.0
    )
    drawMd3Text(
        canvas, MD3_FACE_UIBOLD, "KM",
        18.0 + rangeW + 5.0, 458.0, 23.0,
        tok.onSurface,
        MD3_ALIGN_LEFT, 0.0, true, 1.0
    )

    let batStr = hasBatPct ? "\(batPctVal)%" : "--%"
    let batTextCol = lowBat ? tok.error : (hasBatPct ? tok.onSurface : tok.onSurfaceVariant)
    drawMd3Text(
        canvas, MD3_FACE_UIBOLD, batStr,
        830.0, 454.0, 44.0,
        batTextCol,
        MD3_ALIGN_RIGHT, 0.0, true, 1.0
    )

    // Battery Progress Bar (`Wb = 12px`, `wavelength = 54px`, `amplitude = 6.5px`)
    let barStrokeW = 12.0
    let xStart = 164.0 + barStrokeW * 0.5
    let xEnd = 694.0 - barStrokeW * 0.5
    let yBar = 454.0
    let thumbX = xStart + (xEnd - xStart) * batFrac
    let barActiveCol = lowBat ? tok.error : tok.primary

    if !hasBatPct {
        canvas.drawLine(
            x1: xStart, y1: yBar, x2: xEnd, y2: yBar,
            color: tok.primaryTrack, width: barStrokeW, cap: DashLineCap.round
        )
    } else {
        if batFrac < 0.995 {
            canvas.drawLine(
                x1: thumbX, y1: yBar, x2: xEnd, y2: yBar,
                color: tok.primaryTrack, width: barStrokeW, cap: DashLineCap.round
            )
        }

        if batFrac > 0.005 {
            let amp = 6.5 * gMd3State.batWaveMix
            if amp <= 0.05 {
                canvas.drawLine(
                    x1: xStart, y1: yBar, x2: thumbX, y2: yBar,
                    color: barActiveCol, width: barStrokeW, cap: DashLineCap.round
                )
            } else {
                let clipW = dMax(0.0, thumbX - 150.0)
                if clipW > 0.5 {
                    canvas.save()
                    canvas.clipRect(rect: DashRect(x: 150.0, y: 425.0, width: clipW, height: 58.0))
                    let sampleEnd = dMin(xEnd + 6.0, thumbX + 6.0)
                    let span = sampleEnd - xStart
                    let steps = iMax(20, ceilInt(span / 2.5))
                    let wl = 54.0
                    let wp = DashPath()
                    for i in 0...steps {
                        let x = xStart + (span * toDouble(i)) / toDouble(steps)
                        let theta = ((x - xStart) / wl) * 2.0 * DASH_PI - gMd3State.waveAngle
                        let py = yBar - amp * dCos(theta)
                        if i == 0 {
                            wp.moveTo(x, py)
                        } else {
                            wp.lineTo(x, py)
                        }
                    }
                    canvas.strokePath(
                        path: wp,
                        color: barActiveCol,
                        lineWidth: barStrokeW,
                        cap: DashLineCap.round,
                        join: DashLineJoin.round,
                        dash: nil
                    )
                    canvas.restore()
                }
            }
        }

        // Vertical rounded capsule thumb `|`
        canvas.drawSolidCard(
            rect: DashRect(x: thumbX - 6.5, y: yBar - 20.5, width: 13.0, height: 41.0),
            fill: barActiveCol,
            stroke: rgba(0.0, 0.0, 0.0, 0.0),
            radius: 6.5
        )
    }

    if needsScale {
        canvas.restore()
    }
    canvas.restore()
}

