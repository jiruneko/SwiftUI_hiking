import SwiftUI

struct CardView: View {
    var body: some View {
        ZStack {
            // 背景
            CustomBackgroundView()
            
            VStack {
                // タイトル
                Text("Hiking")
                    .fontWeight(.black)
                    .font(.system(size: 52))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.customGrayLight, .customGrayMedium],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                
                // タイトル下の Hiking アイコンボタン
                Button {
                    print("Hiking button pressed")
                } label: {
                    CustomButtonView()
                }
                .padding(.bottom, 10)
                
                Spacer()
                
                // 中央の丸＋画像
                VStack(spacing: 20) {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color("ColorIndigoMedium"),
                                    Color("ColorSalmonLight")
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 256, height: 256)
                        .shadow(radius: 8)
                        .overlay(
                            Image("image-1")
                                .resizable()
                                .scaledToFit()
                                .padding(30)
                        )
                    
                    // 画像の下の Explore ボタン
                    Button {
                        print("Explore button pressed")
                    } label: {
                        Text("Explore")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.accentColor)
                            )
                    }
                }
                
                Spacer()
                
                // 説明文
                Text("Fun and enjoyable outdoor activity for friends and families.")
                    .multilineTextAlignment(.center)
                    .italic()
                    .foregroundColor(.customGrayMedium)
                    .padding(.horizontal, 20)
            }
            .frame(width: 320, height: 570)
            .padding()
        }
    }
}

#Preview {
    CardView()
        .padding()
}
