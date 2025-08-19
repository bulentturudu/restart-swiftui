//
//  OnboardingView.swift - Ana Koordinatör Dosya
//  Screens/OnboardingView.swift
//
//  Bu dosya sadece diğer component'leri organize eder
//  Artık tek başına hiçbir UI elementi çizmez, sadece düzenler
//

import SwiftUI

struct OnboardingView: View {
    // MARK: - STATE YÖNETİMİ

    // AppStorage: Kullanıcının onboarding'i tamamlayıp tamamlamadığını hatırlar
    // Bu değer cihazda saklanır, app kapanıp açılsa bile hatırlanır
    @AppStorage("onboarding") var isOnboardingViewActive: Bool = true

    // Bu state tüm component'lere animasyon durumunu bildirir
    // @State: Sadece bu View içinde kullanılan, değişebilen bir değer
    @State private var isAnimating: Bool = false

    // MARK: - BODY (ANA GÖRÜNÜM)

    var body: some View {
        ZStack {  // ZStack: Elemanları üst üste koyar (katman mantığı)

            // ARKA PLAN RENK KATMANI
            Color("ColorBlue")  // Assets'te tanımlı mavi renk
                .ignoresSafeArea(.all, edges: .all)  // Tüm güvenli alanları görmezden gel (tam ekran)

            // ANA İÇERİK KATMANI
            VStack(spacing: 20) {  // VStack: Elemanları dikey olarak sıralar, aralarında 20pt boşluk

                Spacer()  // Esnek boşluk - üstteki boşluğu otomatik ayarlar

                // HEADER COMPONENT'İ
                // Binding ile isAnimating değerini HeaderView'e bağlıyoruz
                // $ işareti: Binding (iki yönlü bağlantı) yapar
                HeaderView(isAnimating: $isAnimating)

                // CENTER COMPONENT'İ
                // Bu component resim ve etkileşimleri içerir
                CenterView(isAnimating: $isAnimating)

                Spacer()  // Alt kısım için esnek boşluk

                // FOOTER COMPONENT'İ (BUTON KISMI)
                // İki binding gönderiyoruz: animasyon durumu + onboarding durumu
                FooterView(
                    isAnimating: $isAnimating,  // Animasyon kontrolü için
                    isOnboardingViewActive: $isOnboardingViewActive  // Sayfa geçişi için
                )
            }
        }
        // MARK: - LIFECYCLE EVENTS
        .onAppear {  // View ekranda görününce çalışır
            isAnimating = true  // Animasyonu başlat
        }
        .preferredColorScheme(.dark)  // Koyu tema zorunlu kıl
    }
}

// MARK: - PREVIEW (Sadece Xcode'da görüntüleme için)
struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView()
    }
}
