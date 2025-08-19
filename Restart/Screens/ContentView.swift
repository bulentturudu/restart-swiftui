//
//  ContentView.swift
//  Restart
//
//  Created by Bülent TÜRÜDÜ on 4.08.2025.
//

import SwiftUI

// MARK: - [+] BEGIN: ContentView
struct ContentView: View {
    // MARK: - [+] BEGIN: AppStorage property
    /// Kullanıcının onboarding ekranını görüp görmediğini tutar.
    /// true ise onboarding ekranı gösterilir, false ise ana ekran.
    @AppStorage("onboarding") var isOnboardingViewActive: Bool = true
    //-- [-] END: AppStorage property

    var body: some View {
        ZStack {
            // MARK: - [+] BEGIN: Koşullu ekran gösterimi
            // isOnboardingViewActive true ise onboarding ekranı gösterilir,
            // değilse ana ekran gösterilir.
            if isOnboardingViewActive {
                OnboardingView()
            } else {
                HomeView()
            }
            //-- [-] END: Koşullu ekran gösterimi
        }
    }
}
//-- [-] END: ContentView

// MARK: - [+] BEGIN: Preview
#Preview {
    ContentView()
}
//-- [-] END: Preview

