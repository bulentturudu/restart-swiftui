//
//  HomeView.swift
//  Restart
//
//  Created by Bülent TÜRÜDÜ on 18.08.2025.
//

import SwiftUI

struct HomeView: View {
    // MARK: - PROPERTIES

    // Onboarding durumu - cihazda saklanır (AppStorage)
    @AppStorage("onboarding") var isOnboardingViewActive: Bool = true

    // Animasyon durumu - sadece bu view içinde kullanılır (@State)
    @State private var isAnimating: Bool = false

    // MARK: - MAIN BODY

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            headerSection  // Üst kısım: Animasyonlu karakter
            centerSection  // Orta kısım: Motivasyon metni

            Spacer()
            footerSection  // Alt kısım: Restart butonu
        }
        .onAppear(perform: startAnimation)  // Ayrı fonksiyona taşıdık
    }

    // MARK: - VIEW COMPONENTS
    // Bu bölümler computed properties olarak tanımlandı
    // Computed property = her çağrıldığında hesaplanan, @State gibi saklanmayan değerler

    /// Üst kısım: Animasyonlu karakter ve çember grubu
    /// Bu bölüm sürekli hareket eden bir karakter gösterir
    private var headerSection: some View {
        ZStack {  // Katmanları üst üste yerleştir

            // ARKAPLAN ÇEMBER GRUPLARI
            CircleGroupView(
                ShapeColor: .gray,  // Gri renk
                ShapeOpacity: 0.1  // %10 şeffaflık
            )

            // ANA KARAKTER RESMİ
            Image("character-2")  // Assets'teki ikinci karakter
                .resizable()  // Yeniden boyutlandırılabilir
                .scaledToFit()  // En-boy oranını koru
                .padding()  // Çevresinde boşluk

                // YUKARı-AŞAĞI HAREKET ANİMASYONU
                // isAnimating true ise 35pt aşağı, false ise 35pt yukarı
                .offset(y: isAnimating ? 35 : -35)

                // ANİMASYON AYARLARI
                .animation(
                    Animation
                        .easeInOut(duration: 4)  // 4 saniyede yumuşak gidiş-geliş
                        .repeatForever(),  // Sonsuz tekrar et
                    value: isAnimating  // isAnimating değişince tetikle
                )
        }
    }

    /// Orta kısım: Motivasyon metni
    /// Bu bölüm sabit metin gösterir, animasyon yok
    private var centerSection: some View {
        Text("The time that leads to mastery is dependent on the intensity of our focus.")
            .font(.title3)  // Orta büyüklük
            .fontWeight(.light)  // İnce yazı tipi
            .foregroundColor(.secondary)  // İkincil renk (sistem tarafından belirlenir)
            .multilineTextAlignment(.center)  // Çoklu satırı ortala
            .padding()  // Çevresinde boşluk
    }

    /// Alt kısım: Restart butonu
    /// Bu bölüm onboarding'e geri dönüş butonunu içerir
    private var footerSection: some View {
        Button(action: restartOnboarding) {  // Ayrı fonksiyona taşıdık

            // BUTON İÇERİĞİ
            HStack {  // Yatay düzen (icon + text)
                Image(systemName: "arrow.triangle.2.circlepath.circle.fill")  // SF Symbols restart ikonu
                    .imageScale(.large)  // Büyük ikon boyutu

                Text("Restart")
                    .font(.system(.title3, design: .rounded))  // Yuvarlak tasarım
                    .fontWeight(.bold)  // Kalın yazı
            }
        }

        // BUTON STİL AYARLARI
        .buttonStyle(.borderedProminent)  // Belirgin kenarlık stili
        .buttonBorderShape(.capsule)  // Oval şekil
        .controlSize(.large)  // Büyük boyut
    }

    // MARK: - HELPER FUNCTIONS
    // Bu fonksiyonlar view'i temiz tutmak için ayrı yazıldı

    /// Animasyonu başlatan fonksiyon
    /// 0.5 saniye gecikme ile animasyonu aktif eder
    private func startAnimation() {
        // DispatchQueue.main.asyncAfter: Ana UI thread'de belirli süre sonra çalıştır
        // Bu yaklaşım view tam yüklendikten sonra animasyonun başlamasını sağlar
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            isAnimating = true  // Animasyonu aktif et
        }
    }

    /// Onboarding'i yeniden başlatan fonksiyon
    /// Ses çalar ve onboarding sayfasına döner
    private func restartOnboarding() {
        withAnimation {  // Animasyonlu geçiş
            // Başarı sesi çal (playSound fonksiyonu başka yerde tanımlı)
            playSound(sound: "success", type: "m4a")

            // Onboarding sayfasını aktif et (ContentView bu değişikliği algılar)
            isOnboardingViewActive = true
        }
    }
}

// MARK: - PREVIEW
#Preview {
    HomeView()
}
