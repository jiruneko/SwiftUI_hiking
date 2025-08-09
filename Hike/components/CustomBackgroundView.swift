import SwiftUI

struct CustomBackgroundView: View {
    var body: some View {
        ZStack {
            // 一番下：全体グラデ
            LinearGradient(
                colors: [
                    .customGreenLight,
                    .customGrayMedium
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            // 中間：うっすら明るさ
            Color("ColorGreenLight")
                .opacity(0.85)
                .offset(y: 3)

            // 最前面：落ち影
            Color("ColorGreenDark")
                .offset(y: 12)
        }
        .clipShape(RoundedRectangle(cornerRadius: 40, style: .continuous))
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    CustomBackgroundView()
        .padding()
}
