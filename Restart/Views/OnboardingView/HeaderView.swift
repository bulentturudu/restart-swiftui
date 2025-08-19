//
//  HeaderView.swift
//  Restart
//
//  Created by Bülent TÜRÜDÜ on 18.08.2025.
//
//  Bu component sadece üst kısımdaki başlık ve açıklama metninden sorumlu
//  Kendi içinde hiçbir etkileşim yok, sadece gösterim yapıyor
//

import SwiftUI

struct HeaderView: View {
    // MARK: - BINDING PROPERTIES

    // Ana view'den gelen animasyon durumu
    // @Binding: Bu değeri buradan değiştirebiliriz VE ana view'de de değişir
    // Yani iki yönlü bağlantı (parent ↔ child)
    @Binding var isAnimating: Bool

    // MARK: - LOCAL STATE

    // Bu yazı sadece bu component içinde kullanılır
    // Başlangıçta "Share." yazıyor
    @State private var textTitle: String = "Share."

    // MARK: - BODY

    var body: some View {
        VStack(spacing: 0) { // Dikey düzen, aralarında boşluk YOK

            // ANA BAŞLIK METNİ
            Text(textTitle)
                .font(.system(size: 60))      // 60 punto büyüklük
                .fontWeight(.heavy)           // En kalın font ağırlığı
                .foregroundColor(.white)      // Beyaz renk
                .transition(.opacity)         // Değişirken opacity geçişi yap
                .id(textTitle)               // Her textTitle değişiminde yeniden oluştur

            // ALT AÇIKLAMA METNİ
            Text("""
            It's not how much we give but
            how much love we put into giving.
            """)
                .font(.title3)               // Sistem tanımlı title3 boyutu
                .fontWeight(.light)          // İnce font
                .foregroundColor(.white)     // Beyaz renk
                .multilineTextAlignment(.center) // Çok satırlı metni ortala
                .padding(.horizontal, 10)    // Sağ-sol'dan 10pt iç boşluk
        }

        // MARK: - ANIMASYON EFEKTLERİ

        // Opaklık animasyonu: isAnimating true ise görünür (1), false ise şeffaf (0)
        .opacity(isAnimating ? 1 : 0)

        // Pozisyon animasyonu: isAnimating true ise normal konumda (0), false ise 40pt yukarıda
        .offset(y: isAnimating ? 0 : -40)

        // Animasyon tipi: 1 saniye süren, yavaş başlayıp hızlanan (easeOut)
        // value parametresi: isAnimating değeri değişince bu animasyon çalışır
        .animation(.easeOut(duration: 1), value: isAnimating)
    }
}

// MARK: - PREVIEW
struct HeaderView_Previews: PreviewProvider {
    static var previews: some View {
        // Preview için sabit bir binding oluşturuyoruz
        HeaderView(isAnimating: .constant(true)) // .constant(true) = her zaman true binding
            .background(Color.blue) // Arka plan mavi yapıyoruz ki metinler görünsün
            .previewLayout(.sizeThatFits) // İçeriğe göre boyutla
    }
}
