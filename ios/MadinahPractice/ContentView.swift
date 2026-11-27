import SwiftUI
import WebKit

/// Practice wrapper: one full-screen web view that loads the Madinah Market
/// website. Built unsigned in GitHub Actions and run in the iPhone Simulator
/// for a preview screenshot — practice only, not for the App Store.
struct ContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://www.taqwaacenter.com")!)
            .ignoresSafeArea()
    }
}

struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
