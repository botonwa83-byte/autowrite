import SwiftUI

enum AppTheme {
    static let accent = Color(red: 0.12, green: 0.38, blue: 0.48)
    static let ink = Color(red: 0.10, green: 0.13, blue: 0.15)
    static let canvas = Color(uiColor: .systemGroupedBackground)
    static let secondary = Color(uiColor: .secondaryLabel)

    static func titleFont(size: CGFloat = 28) -> Font {
        .system(size: size, weight: .bold, design: .rounded)
    }

    /// 大屏下内容列的最大可读宽度：折叠 iPhone 展开态与 iPad 均按此居中。
    static let contentColumnMaxWidth: CGFloat = 760
}

/// 折叠 iPhone 开合双模适配：折叠态（宽度 compact）保持原生全屏布局；
/// 展开态与 iPad（宽度 regular）把表单/列表限宽居中以便阅读，
/// 两侧用与 List/Form 相同的分组背景色铺满，视觉上依旧整屏无缝。
struct AdaptiveContentColumn: ViewModifier {
    @Environment(\.horizontalSizeClass) private var sizeClass

    func body(content: Content) -> some View {
        if sizeClass == .regular {
            content
                .frame(maxWidth: AppTheme.contentColumnMaxWidth)
                .frame(maxWidth: .infinity)
                .background(AppTheme.canvas.ignoresSafeArea())
        } else {
            content
        }
    }
}

extension View {
    /// 大屏（折叠展开 / iPad）限宽居中，折叠态与普通 iPhone 不受影响。
    func adaptiveContentColumn() -> some View { modifier(AdaptiveContentColumn()) }
}

