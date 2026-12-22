import SwiftUI
import UIKit

@main
struct AuroraStoreApp: App {
    @State private var showCreatorSplash = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                CatalogView()
                    .opacity(showCreatorSplash ? 0 : 1)

                if showCreatorSplash {
                    CreatorSplashView()
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .task {
                try? await Task.sleep(for: .seconds(2.2))
                withAnimation(.easeInOut(duration: 0.35)) {
                    showCreatorSplash = false
                }
            }
        }
    }
}

private struct CreatorSplashView: View {
    @State private var pulse = false

    var body: some View {
        ZStack {
            Color(uiColor: .systemBackground).ignoresSafeArea()
            VStack(spacing: 0) {
                Text("AURORASTORE")
                    .font(.system(size: 30, weight: .heavy, design: .rounded))
                    .tracking(2)
                    .foregroundStyle(Color.accentColor)

                Text("Preparando tu catálogo de aplicaciones")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 10)

                ProgressView()
                    .scaleEffect(1.15)
                    .padding(.top, 30)
                    .padding(.bottom, 30)

                VStack(spacing: 7) {
                    Text("CREADOR DEL PROYECTO")
                        .font(.caption2.weight(.semibold))
                        .tracking(1.1)
                        .foregroundStyle(.secondary)
                    Text("XODOS-blip")
                        .font(.title2.bold())
                    Text("Raúlersito · Raúl Parra")
                        .font(.subheadline)
                    Text("Creador del proyecto y responsable de compilación")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 2)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
                .frame(maxWidth: 330)
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .strokeBorder(Color.primary.opacity(0.07), lineWidth: 1)
                }
            }
            .padding(28)
            .scaleEffect(pulse ? 1.0 : 0.97)
            .onAppear {
                withAnimation(.easeInOut(duration: 1.1).repeatForever(autoreverses: true)) {
                    pulse = true
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}
