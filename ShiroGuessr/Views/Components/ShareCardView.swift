import SwiftUI

/// Fixed-size card rendered to an image for sharing game results
struct ShareCardView: View {
    static let size = CGSize(width: 1200, height: 630)
    static let storeURL = "https://apps.apple.com/app/id6758566277"

    let gameState: GameState

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("白Guessr")
                .font(.custom("Outfit", size: 44).weight(.bold))
                .foregroundStyle(Color.mdPrimary)

            HStack(alignment: .firstTextBaseline, spacing: 16) {
                Text(ShareService.formatScore(gameState.totalScore))
                    .font(.custom("DMSerifDisplay-Regular", size: 128))
                    .foregroundStyle(Color.mdOnSurface)
                Text("/ 5,000")
                    .font(.custom("DMSerifDisplay-Regular", size: 44))
                    .foregroundStyle(Color.mdOnSurfaceVariant)
            }

            Spacer(minLength: 0)

            HStack(spacing: 24) {
                ForEach(gameState.rounds.indices, id: \.self) { index in
                    roundSwatch(gameState.rounds[index])
                }
            }

            Spacer(minLength: 0)

            Text(Self.storeURL)
                .font(.custom("JetBrainsMono-Regular", size: 24))
                .foregroundStyle(Color.mdOnSurfaceVariant)
        }
        .padding(.horizontal, 64)
        .padding(.vertical, 48)
        .frame(width: Self.size.width, height: Self.size.height, alignment: .leading)
        .background(Color.mdBackground)
    }

    /// Target (left) and guess (right) share one swatch so the seam shows how close the guess was
    private func roundSwatch(_ round: GameRound) -> some View {
        VStack(spacing: 12) {
            HStack(spacing: 0) {
                round.targetColor.toColor()
                (round.selectedColor?.toColor() ?? Color.mdSurface)
            }
            .frame(height: 150)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(Color.sampleBorder, lineWidth: 2)
            )

            Text("\(round.score ?? 0)")
                .font(.custom("JetBrainsMono-Regular", size: 28))
                .foregroundStyle(Color.mdPrimary)
        }
        .frame(maxWidth: .infinity)
    }
}
