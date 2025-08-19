//
//  FooterView.swift
//  Restart
//
//  Created by Bülent TÜRÜDÜ on 18.08.2025.
//
//
//  FooterView.swift - Alt Kısım Buton Component'i
//  Views/Components/OnboardingView/FooterView.swift
//
//  Bu component:
//  1. Sürüklenebilir buton sistemi oluşturur
//  2. Buton arkaplan katmanlarını yönetir
//  3. Sürükleme etkileşimini handle eder
//  4. Haptic feedback verir
//  5. Ses çalar
//  6. Onboarding'den çıkış yapar
//

import SwiftUI

struct FooterView: View {
    // MARK: - BINDING PROPERTIES

    // Ana view'den gelen değerler (iki yönlü bağlantı)
    @Binding var isAnimating: Bool  // Animasyon durumu
    @Binding var isOnboardingViewActive: Bool  // Onboarding aktif mi? (sayfa geçişi için)

    // MARK: - LOCAL STATE PROPERTIES

    // Butonun toplam genişliği = ekran genişliği - 80pt (sağ-sol margin)
    @State private var buttonWidth: Double = UIScreen.main.bounds.width - 80

    // Sürüklenebilir dairenin ne kadar sürüklendiği (0 = başlangıç konumu)
    @State private var buttonOffset: CGFloat = 0

    // MARK: - HAPTIC FEEDBACK

    // Titreşim feedback'i için sistem objesi
    // UINotificationFeedbackGenerator = başarı/hata/uyarı titreşimleri yapabilir
    let hapticFeedback = UINotificationFeedbackGenerator()

    // MARK: - BODY

    var body: some View {
        ZStack {  // Buton katmanlarını üst üste yerleştir

            // MARK: - ARKAPLAN KATMANLARI

            // 1. DIŞ ARKAPLAN (En geniş katman)
            Capsule()  // Oval şekil
                .fill(Color.white.opacity(0.2))  // %20 şeffaf beyaz dolgu

            // 2. İÇ ARKAPLAN (Biraz daha küçük)
            Capsule()
                .fill(Color.white.opacity(0.2))  // Aynı renk
                .padding(8)  // 8pt iç boşluk (küçülür)

            // MARK: - CALL-TO-ACTION METNİ

            // "Get Started" yazısı (sabit konumda)
            Text("Get Started")
                .font(.system(.title3, design: .rounded))  // Yuvarlak tasarım, title3 boyutu
                .fontWeight(.bold)  // Kalın yazı
                .foregroundColor(.white)  // Beyaz renk
                .offset(x: 20)  // 20pt sağa kaydır

            // MARK: - DİNAMİK DOLGU KATMANI

            // Bu katman sürüklendikçe genişler (progress bar gibi)
            HStack {
                Capsule()
                    .fill(Color("ColorRed"))  // Kırmızı renk (Assets'ten)
                    // Genişlik = sürüklenme miktarı + 80 (minimum genişlik)
                    .frame(width: buttonOffset + 80)

                Spacer()  // Geri kalan alanı boş bırak
            }

            // MARK: - SÜRÜKLENEBİLİR DAİRE

            HStack {
                // Özel DraggableCircle component'ini kullan
                DraggableCircle(buttonOffset: $buttonOffset)
                    .gesture(createDragGesture())  // Sürükleme gesture'ını ekle

                Spacer()  // Geri kalan alanı boş bırak (daire sola hizalansın)
            }
        }

        // MARK: - CONTAINER PROPERTIES

        // Butun container'ının boyutu ve konumu
        .frame(width: buttonWidth, height: 80, alignment: .center)  // Sabit boyut
        .padding()  // Dış boşluk

        // MARK: - ANIMASYON EFEKTLERİ

        .opacity(isAnimating ? 1 : 0)  // Animasyon durumuna göre görünürlük
        .offset(y: isAnimating ? 0 : 40)  // Animasyonsuz iken 40pt aşağıda
        .animation(.easeOut(duration: 1), value: isAnimating)  // 1 saniye yumuşak geçiş
    }

    // MARK: - HELPER FUNCTIONS

    /// Sürükleme gesture'ını oluşturan fonksiyon
    /// Return type: "some Gesture" = herhangi bir gesture türü
    private func createDragGesture() -> some Gesture {
        DragGesture()

            // SÜRÜKLEME DEVAM EDİYORKEN
            .onChanged { gesture in
                // SADECE SAĞA SÜRÜKLEME + SINIR KONTROLÜ
                // Şartlar:
                // 1. gesture.translation.width > 0  (sadece sağa)
                // 2. buttonOffset <= buttonWidth - 80  (maksimum sınır)
                if gesture.translation.width > 0 && buttonOffset <= buttonWidth - 80 {
                    buttonOffset = gesture.translation.width  // Sürükleme miktarını kaydet
                }
            }

            // SÜRÜKLEME BİTTİĞİNDE
            .onEnded { _ in  // _ = gesture info'yu kullanmıyoruz

                // ANIMASYONLU GEÇİŞ
                withAnimation(Animation.easeOut(duration: 0.4)) {  // 0.4 saniye yumuşak

                    // BAŞARI KONTROLÜ: Butonun yarısından fazla sürüklendi mi?
                    if buttonOffset > buttonWidth / 2 {

                        // ✅ BAŞARILI SÜRÜKLEME

                        // 1. Başarı titreşimi
                        hapticFeedback.notificationOccurred(.success)

                        // 2. Başarı sesi çal (playSound fonksiyonu başka yerde tanımlı)
                        playSound(sound: "chimeup", type: "mp3")

                        // 3. Butonu sonuna kadar kaydır
                        buttonOffset = buttonWidth - 80

                        // 4. Onboarding'i kapat (ana sayfaya geç)
                        isOnboardingViewActive = false

                    } else {

                        // ❌ YETERSİZ SÜRÜKLEME

                        // 1. Uyarı titreşimi
                        hapticFeedback.notificationOccurred(.warning)

                        // 2. Butonu başlangıç konumuna döndür
                        buttonOffset = 0
                    }
                }
            }
    }
}

// MARK: - DRAGGABLE CIRCLE COMPONENT

/// Sürüklenebilir daire component'i
/// Bu küçük component sadece görsel tasarımdan sorumlu
struct DraggableCircle: View {
    // Ana butondan gelen offset değeri
    @Binding var buttonOffset: CGFloat

    var body: some View {
        ZStack {  // Çember katmanları

            // 1. Ana kırmızı çember (arka plan)
            Circle()
                .fill(Color("ColorRed"))  // Assets'ten kırmızı renk

            // 2. Gölge efekti çemberi
            Circle()
                .fill(.black.opacity(0.15))  // %15 şeffaf siyah
                .padding(8)  // 8pt küçült (gölge efekti)

            // 3. Ok işareti ikonu
            Image(systemName: "chevron.right.2")  // SF Symbols'den çift ok
                .font(.system(size: 24, weight: .bold))  // 24pt, kalın
        }
        .foregroundColor(.white)  // Tüm içerik beyaz
        .frame(width: 80, height: 80, alignment: .center)  // 80x80 boyut
        .offset(x: buttonOffset)  // X ekseni boyunca hareket
    }
}

// MARK: - PREVIEWS

// Ana FooterView preview'ü
struct FooterView_Previews: PreviewProvider {
    static var previews: some View {
        FooterView(
            isAnimating: .constant(true),  // Her zaman animasyonlu
            isOnboardingViewActive: .constant(true)  // Onboarding aktif
        )
        .background(Color.blue)  // Mavi arka plan (kontras için)
        .previewLayout(.sizeThatFits)  // İçeriğe göre boyutla
    }
}

// DraggableCircle preview'ü
struct DraggableCircle_Previews: PreviewProvider {
    static var previews: some View {
        DraggableCircle(buttonOffset: .constant(0))  // Sıfır offset ile
            .previewLayout(.sizeThatFits)
    }
}
