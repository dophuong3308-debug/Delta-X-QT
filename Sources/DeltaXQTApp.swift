import SwiftUI
import UIKit

@main
struct DeltaXQTApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var copied = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.04, green: 0.06, blue: 0.13),
                             Color(red: 0.12, green: 0.08, blue: 0.25)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 22) {
                        VStack(spacing: 10) {
                            Image(systemName: "bolt.shield.fill")
                                .font(.system(size: 48, weight: .semibold))
                                .foregroundStyle(.cyan)
                            Text("DELTA X QT (V2.750)")
                                .minimumScaleFactor(0.7)
                                .font(.system(size: 27, weight: .black, design: .rounded))
                                .tracking(1.4)
                                .foregroundStyle(.white)
                            Text("VERSION 1.6.7 • iOS 18+")
                                .font(.caption.weight(.semibold))
                                .tracking(1.2)
                                .foregroundStyle(.white.opacity(0.7))
                        }
                        .padding(.top, 28)

                        VStack(alignment: .leading, spacing: 12) {
                            Label("Project overview", systemImage: "info.circle.fill")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text("Delta X QT is an independent companion interface for Roblox users. It provides project information and quick access to official Roblox resources.")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.82))
                        }
                        .padding(18)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 18))

                        Link(destination: URL(string: "https://www.roblox.com")!) {
                            Label("Open official Roblox website", systemImage: "safari.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.cyan, in: RoundedRectangle(cornerRadius: 14))
                                .foregroundStyle(.black)
                        }

                        Button {
                            UIPasteboard.general.string = "DELTA X QT (V2.750) — Version 1.6.7"
                            copied = true
                        } label: {
                            Label(copied ? "Copied" : "Copy project name",
                                  systemImage: copied ? "checkmark.circle.fill" : "doc.on.doc")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
                                .foregroundStyle(.white)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Compatibility")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text("Designed for iPhone and iPad running iOS 18 or later.")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.8))
                            Text("Independent project. Not affiliated with or endorsed by Roblox Corporation. No game exploits, unauthorized modifications, or anti-cheat bypass features are included.")
                                .font(.footnote)
                                .foregroundStyle(.white.opacity(0.65))
                        }
                        .padding(18)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 18))
                    }
                    .padding()
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }
}
