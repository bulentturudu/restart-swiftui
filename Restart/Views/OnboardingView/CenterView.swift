//
//  CenterView.swift
//  Restart
//
//  Created by Bülent TÜRÜDÜ on 18.08.2025.
//

//
//  CenterView.swift - Orta Kısım (Resim ve Etkileşim) Component'i
//  Views/Components/OnboardingView/CenterView.swift
//
//  Bu component:
//  1. Arka plan çember gruplarını gösterir
//  2. Ana karakter resmini gösterir
//  3. Sürükleme (drag) etkileşimini yönetir
//  4. Alt kısımda ok işaretini gösterir
//

import SwiftUI

struct CenterView: View {
    // MARK: - BINDING PROPERTIES

    // Ana view'den gelen animasyon durumu
    @Binding var isAnimating: Bool

    // MARK: - LOCAL STATE PROPERTIES

    // Resmin sürükleme hareketi için koordinat tutucu
    // CGSize = width(genişlik) + height(yükseklik) içeren yapı
    // .zero = width:0, height:0 anlamında
    @State private var imageOffset: CGSize = .zero

    // Alt okun görünürlük opaklığı (0.0 = şeffaf, 1.0 = tam opak)
    @State private var indicatorOpacity: Double = 1.0

    // Sürüklerken değişecek başlık metni (şimdilik kullanılmıyor ama hazır)
    @State private var textTitle: String = "Share."

    // MARK: - BODY

    var body: some View {
        ZStack {  // Katmanları üst üste koy

            // ARKA PLAN ÇEMBER GRUPLARI KATMANI
            CircleGroupView(ShapeColor: .white, ShapeOpacity: 0.2)  // Beyaz, %20 şeffaf çemberler
                // Resim ters yöne hareket ettiğinde çemberler de ters yönde hareket etsin (paralaks efekti)
                .offset(x: imageOffset.width * -1)  // -1 ile çarparak ters yön

                // Hareket hızına göre blur efekti: hızlı hareket = daha bulanık
                // abs() = mutlak değer (negatif değerleri pozitif yapar)
                .blur(radius: abs(imageOffset.width / 5))

                // imageOffset değiştiğinde 1 saniyede yumuşak geçiş
                .animation(.easeOut(duration: 1), value: imageOffset)

            // ANA KARAKTER RESMİ KATMANI
            Image("character-1")  // Assets'teki resim adı
                .resizable()  // Yeniden boyutlandırılabilir yap
                .scaledToFit()  // En-boy oranını koru, alana sığdır

                // Animasyon durumuna göre görünürlük
                .opacity(isAnimating ? 1 : 0)

                // 0.5 saniyede opacity geçişi
                .animation(.easeOut(duration: 0.5), value: isAnimating)

                // Sürükleme hareketini resme uygula (1.2 ile çarparak daha hızlı hareket ettir)
                .offset(x: imageOffset.width * 1.2, y: 0)

                // Sürükleme mesafesine göre döndürme efekti
                // 20'ye bölerek döndürme açısını küçült (çok hızlı dönmesin)
                .rotationEffect(.degrees(Double(imageOffset.width / 20)))

                // SÜRÜKLEME GESTUREs
                .gesture(createDragGesture())  // Aşağıda tanımlı fonksiyonu çağır

                // imageOffset değiştiğinde 1 saniyede yumuşak hareket
                .animation(.easeOut(duration: 1), value: imageOffset)
        }

        // MARK: - ALT GÖSTERGE OKU
        // .overlay = ana içerik üzerine başka bir şey ekler
        .overlay(
            Image(systemName: "arrow.left.and.right.circle")  // SF Symbols'den ok ikonu
                .font(.system(size: 44, weight: .ultraLight))  // 44pt, çok ince
                .foregroundColor(.white)  // Beyaz renk
                .offset(y: 20)  // 20pt aşağı kaydır

                // Animasyon durumuna göre görünürlük
                .opacity(isAnimating ? 1 : 0)

                // 2 saniye gecikmeli animasyon (önce diğer animasyonlar bitsin)
                .animation(.easeOut(duration: 1).delay(2), value: isAnimating)

                // Sürükleme sırasında gizlenmesi için ayrı opacity
                .opacity(indicatorOpacity),

            alignment: .bottom  // Bu overlay'i alt kısma hizala
        )
    }

    // MARK: - HELPER FUNCTIONS (Yardımcı Fonksiyonlar)

    /// Sürükleme gesture'ını oluşturan fonksiyon
    /// Bu fonksiyon gesture'ı return eder, body içinde kullanılır
    private func createDragGesture() -> some Gesture {
        DragGesture()  // Sürükleme gesture'ı oluştur

            // SÜRÜKLEME DEVAM EDİYORKEN (.onChanged)
            .onChanged { gesture in
                // gesture.translation = sürüklemeye başladığı noktadan şimdiki noktaya kadar olan mesafe

                // SINIR KONTROLÜ: Sadece 150pt'lik mesafeye kadar sürüklenebilsin
                if abs(imageOffset.width) <= 150 {
                    imageOffset = gesture.translation  // Sürükleme mesafesini state'e aktar

                    // GÖRSEL GERİBİLDİRİM: Sürüklerken ok gizlensin ve metin değişsin
                    withAnimation(.linear(duration: 0.25)) {  // 0.25 saniyede linear geçiş
                        indicatorOpacity = 0  // Oku gizle
                        textTitle = "Give."  // Metni değiştir (şimdilik görünmüyor ama hazır)
                    }
                }
            }

            // SÜRÜKLEME BİTTİĞİNDE (.onEnded)
            .onEnded { _ in  // _ = gesture parametresini kullanmıyoruz demek

                // SIFıRLAMA: Resmi başlangıç konumuna döndür
                imageOffset = .zero  // width:0, height:0

                // GÖRSELLERİ ESKİ HALİNE DÖNDÜR
                withAnimation(.linear(duration: 0.25)) {
                    indicatorOpacity = 1  // Oku tekrar görünür yap
                    textTitle = "Share."  // Metni eski haline döndür
                }
            }
    }
}

// MARK: - PREVIEW
struct CenterView_Previews: PreviewProvider {
    static var previews: some View {
        CenterView(isAnimating: .constant(true))  // Her zaman animasyonlu göster
            .background(Color.blue)  // Arka plan mavi
            .previewLayout(.sizeThatFits)  // İçeriğe göre boyutla
    }
}
