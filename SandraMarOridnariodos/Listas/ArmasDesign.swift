import SwiftUI

struct ArmasDesign: View {
    var imageURL: String
    var name: String
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.black)
                .frame(width: 300, height: 70)
                .overlay(
                    Rectangle()
                        .stroke(Color.white, lineWidth: 4)
                )

            HStack(spacing: 30) {

                AsyncImage(url: URL(string: imageURL)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 8))

                Text(name)
                    .foregroundColor(.white)
                    .font(.system(size: 20, weight: .bold))
            }
        }
    }
}

#Preview {
    ArmasDesign(
        imageURL: "https://www.demonslayer-api.com/api/v1/characters/images/2.webp",
        name: "Nezuko"
    )
}
