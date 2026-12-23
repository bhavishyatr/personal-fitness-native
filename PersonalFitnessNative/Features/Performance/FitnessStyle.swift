import SwiftUI

// Shared visual language for the performance experience. Colors identify activity,
// never whether a workout was good or bad.
enum FitnessStyle {
    static let accent = Color(red: 0.39, green: 0.30, blue: 0.91)
    static let violet = Color(red: 0.43, green: 0.29, blue: 0.89)
    static let teal = Color(red: 0.00, green: 0.48, blue: 0.46)
    static let coral = Color(red: 0.75, green: 0.22, blue: 0.33)
    static let blue = Color(red: 0.17, green: 0.38, blue: 0.85)
}

extension ActivityKind {
    var fitnessColor: Color {
        switch self {
        case .running: FitnessStyle.coral
        case .strength: FitnessStyle.violet
        case .walking, .hiking: FitnessStyle.teal
        case .cycling, .swimming: FitnessStyle.blue
        case .rowing: .indigo
        case .yoga, .pilates: Color(red: 0.61, green: 0.24, blue: 0.64)
        case .hiit: Color(red: 0.76, green: 0.36, blue: 0.08)
        case .badminton: Color(red: 0.28, green: 0.52, blue: 0.15)
        case .other: .gray
        }
    }
}

struct FitnessCanvas<Content: View>: View {
    @ViewBuilder let content: Content
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 22) {
                content
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
    }
}

struct FitnessPanel<Content: View>: View {
    let title: String?
    @ViewBuilder let content: Content
    init(_ title: String? = nil, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            if let title {
                Text(title).font(.title3.weight(.bold)).accessibilityAddTraits(.isHeader)
            }
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 24))
    }
}

struct FitnessHero<Content: View>: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    @ViewBuilder let content: Content
    init(title: String, subtitle: String, icon: String, color: Color, @ViewBuilder content: () -> Content) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.color = color
        self.content = content()
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: icon)
                .font(.title2.weight(.semibold))
                .padding(12)
                .background(.white.opacity(0.18), in: Circle())
                .accessibilityHidden(true)
            Text(title).font(.system(.largeTitle, design: .rounded, weight: .bold))
                .accessibilityAddTraits(.isHeader)
            Text(subtitle).font(.subheadline).foregroundStyle(.white)
            content
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background {
            RoundedRectangle(cornerRadius: 30)
                .fill(LinearGradient(colors: [color, Color(red: 0.13, green: 0.13, blue: 0.33)], startPoint: .topLeading, endPoint: .bottomTrailing))
                .overlay(alignment: .topTrailing) {
                    Circle().stroke(.white.opacity(0.13), lineWidth: 24)
                        .frame(width: 150, height: 150).offset(x: 36, y: -40)
                }
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .accessibilityHidden(true)
        }
    }
}

struct FitnessMetric: View {
    let title: String
    let value: String
    let icon: String
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon).font(.subheadline).accessibilityHidden(true)
            Text(value).font(.system(.title2, design: .rounded, weight: .bold))
                .monospacedDigit().fixedSize(horizontal: false, vertical: true)
            Text(title).font(.caption).fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.white.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }
}

struct FitnessTile: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: icon).font(.title2.weight(.semibold))
                    .frame(width: 44, height: 44)
                    .background(color.opacity(0.16), in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.primary)
                    .accessibilityHidden(true)
                Spacer(minLength: 0)
                Image(systemName: "arrow.up.right").font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary).accessibilityHidden(true)
            }
            Text(title).font(.headline).foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Text(subtitle).font(.caption).foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, minHeight: 110, alignment: .topLeading)
        .padding(15)
        .background {
            RoundedRectangle(cornerRadius: 22).fill(Color(uiColor: .secondarySystemGroupedBackground))
            RoundedRectangle(cornerRadius: 22).fill(color.opacity(0.09))
        }
        .overlay {
            RoundedRectangle(cornerRadius: 22).strokeBorder(color.opacity(0.23), lineWidth: 1)
        }
        .contentShape(RoundedRectangle(cornerRadius: 22))
        .accessibilityElement(children: .combine)
    }
}
