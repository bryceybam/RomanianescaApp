import SwiftUI
import WebKit

@main
struct RomanianescaApp: App {
    var body: some Scene {
        WindowGroup { CourseView().ignoresSafeArea(.container, edges: .bottom) }
    }
}

struct CourseView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let view = WKWebView()
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            view.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return view
    }
    func updateUIView(_ view: WKWebView, context: Context) {}
}
