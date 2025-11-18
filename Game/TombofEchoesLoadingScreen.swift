import SwiftUI

/// Loading overlay inspired by the retro hero screen while keeping the overall white shell.
struct TombofEchoesLoadingOverlay: View {
  let progress: Double
  private var progressPercentage: Int { Int(progress * 100) }

  var body: some View {
    ZStack(alignment: .bottom) {
      LinearGradient(colors: [Color.black, Color(red: 0.07, green: 0.09, blue: 0.12)], startPoint: .topLeading, endPoint: .bottomTrailing)
        .ignoresSafeArea()

      ZStack {
        Circle()
          .fill(LinearGradient(colors: [Color.purple.opacity(0.15), Color.clear], startPoint: .top, endPoint: .bottom))
          .frame(width: 420, height: 420)
          .blur(radius: 60)
          .offset(x: -120, y: -180)

        Circle()
          .fill(LinearGradient(colors: [Color.cyan.opacity(0.18), Color.clear], startPoint: .bottomLeading, endPoint: .topTrailing))
          .frame(width: 360, height: 360)
          .blur(radius: 60)
          .offset(x: 140, y: -60)
      }
      .allowsHitTesting(false)

      VStack(spacing: 28) {
        Spacer(minLength: 40)

        Image("loading-logo")
          .resizable()
          .interpolation(.none)
          .scaledToFit()
          .frame(width: 200)
          .shadow(color: .white.opacity(0.15), radius: 12, y: 0)
          .accessibilityHidden(true)

        TombofEchoesHeroDisplay()

        TombofEchoesLoadingCard(progress: progress, progressPercentage: progressPercentage)

        Spacer(minLength: 30)
      }
      .padding(.horizontal, 32)

      TombofEchoesGroundStripe()
    }
  }
}

/// Pixelated hero pulled from the sprite sheet to mimic the in-game intro.
private struct TombofEchoesHeroDisplay: View {
  var body: some View {
    ZStack {
      Circle()
        .fill(LinearGradient(colors: [Color.purple.opacity(0.25), Color.blue.opacity(0.12)], startPoint: .topLeading, endPoint: .bottomTrailing))
        .frame(width: 220, height: 220)
        .blur(radius: 25)
        .opacity(0.9)

      Image("theplayer-sheet0")
        .resizable()
        .interpolation(.none)
        .scaledToFit()
        .frame(width: 180)
        .shadow(color: Color.white.opacity(0.25), radius: 10)
    }
  }
}

/// White card that contains loading text and a slim progress bar.
private struct TombofEchoesLoadingCard: View {
  let progress: Double
  let progressPercentage: Int

  var body: some View {
    VStack(spacing: 16) {
      Text("Loading world…")
        .font(.system(size: 18, weight: .semibold, design: .rounded))
        .foregroundStyle(Color.white.opacity(0.9))

      ZStack {
        TombofEchoesProgressBar(progress: progress)
          .frame(width: 140, height: 140)

        Text("\(progressPercentage)%")
          .font(.system(size: 16, weight: .medium, design: .rounded))
          .foregroundStyle(Color.white.opacity(0.8))
      }
      .padding(.top, 2)
    }
    .padding(.vertical, 22)
    .padding(.horizontal, 24)
    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    .overlay(
      RoundedRectangle(cornerRadius: 20, style: .continuous)
        .stroke(LinearGradient(colors: [Color.white.opacity(0.22), Color.white.opacity(0.05)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1)
    )
    .shadow(color: Color.black.opacity(0.45), radius: 30, y: 10)
  }
}

/// Simple black progress bar to fit the flat UI language.
private struct TombofEchoesProgressBar: View {
  let progress: Double

  var body: some View {
    GeometryReader { proxy in
      let size = min(proxy.size.width, proxy.size.height)
      let line: CGFloat = 10
      ZStack {
        Circle()
          .stroke(style: StrokeStyle(lineWidth: line, lineCap: .round))
          .foregroundStyle(Color.white.opacity(0.15))

        Circle()
          .trim(from: 0, to: CGFloat(max(0.02, min(1.0, progress))))
          .stroke(
            AngularGradient(gradient: Gradient(colors: [Color.cyan, Color.blue, Color.purple, Color.cyan]), center: .center),
            style: StrokeStyle(lineWidth: line, lineCap: .round)
          )
          .rotationEffect(.degrees(-90))
          .animation(.easeInOut(duration: 0.25), value: progress)

        Circle()
          .stroke(style: StrokeStyle(lineWidth: 1))
          .foregroundStyle(Color.white.opacity(0.08))
          .frame(width: size - 2, height: size - 2)
      }
    }
  }
}

/// Tiled sand strip that anchors the composition and references the in-game floor texture.
private struct TombofEchoesGroundStripe: View {
  var body: some View {
    GeometryReader { geometry in
      RoundedRectangle(cornerRadius: 0)
        .fill(LinearGradient(colors: [Color.clear, Color.white.opacity(0.08)], startPoint: .top, endPoint: .bottom))
        .frame(width: geometry.size.width)
        .frame(height: 80)
        .overlay(
          LinearGradient(colors: [Color.cyan.opacity(0.25), Color.purple.opacity(0.25)], startPoint: .leading, endPoint: .trailing)
            .blur(radius: 24)
            .opacity(0.6)
        )
    }
    .frame(height: 80)
  }
}

// MARK: - Previews

#if canImport(SwiftUI)
  import SwiftUI
#endif

// Use availability to keep using the modern #Preview API on iOS 17+ and provide a fallback for older versions
@available(iOS 17.0, *)
#Preview("Vertical") {
  TombofEchoesLoadingOverlay(progress: 0.2)
}

@available(iOS 17.0, *)
#Preview("Horizontal", traits: .landscapeRight) {
  TombofEchoesLoadingOverlay(progress: 0.2)
}

// Fallback previews for iOS < 17
struct TombofEchoesLoadingOverlay_Previews: PreviewProvider {
  static var previews: some View {
    Group {
      TombofEchoesLoadingOverlay(progress: 0.2)
        .previewDisplayName("Vertical (Legacy)")

      TombofEchoesLoadingOverlay(progress: 0.2)
        .previewDisplayName("Horizontal (Legacy)")
        .previewLayout(.fixed(width: 812, height: 375))  // Simulate landscape on older previews
    }
  }
}
