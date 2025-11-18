import Foundation
import SwiftUI

struct TombofEchoesEntryScreen: View {
  @StateObject private var loader: TombofEchoesWebLoader

  init(loader: TombofEchoesWebLoader) {
    _loader = StateObject(wrappedValue: loader)
  }

  var body: some View {
    ZStack {
      TombofEchoesWebViewBox(loader: loader)
        .opacity(loader.state == .finished ? 1 : 0.5)
      switch loader.state {
      case .progressing(let percent):
        TombofEchoesProgressIndicator(value: percent)
      case .failure(let err):
        TombofEchoesErrorIndicator(err: err)  // err теперь String
      case .noConnection:
        TombofEchoesOfflineIndicator()
      default:
        EmptyView()
      }
    }
  }
}

private struct TombofEchoesProgressIndicator: View {
  let value: Double
  var body: some View {
    GeometryReader { geo in
      TombofEchoesLoadingOverlay(progress: value)
        .frame(width: geo.size.width, height: geo.size.height)
        .background(Color.white)
    }
  }
}

private struct TombofEchoesErrorIndicator: View {
  let err: String  // было Error, стало String
  var body: some View {
    Text("Ошибка: \(err)").foregroundColor(.red)
  }
}

private struct TombofEchoesOfflineIndicator: View {
  var body: some View {
    Text("Нет соединения").foregroundColor(.gray)
  }
}
