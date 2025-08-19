    //
    //  AudioPlayer.swift
    //  Restart
    //
    //  Created by Bülent TÜRÜDÜ on 18.08.2025.
    //

    // MARK: - [+] BEGIN: Kütüphanelerin İçe Aktarılması
    import Foundation  // Temel Swift fonksiyonları ve veri tipleri için gerekli
    import AVFoundation  // Ses ve video oynatma işlemleri için gerekli framework
    //-- [-] END: Kütüphanelerin İçe Aktarılması

    // MARK: - [+] BEGIN: Global Değişken Tanımı
    var audioPlayer: AVAudioPlayer?  // Ses dosyasını oynatmak için AVAudioPlayer nesnesi, opsiyonel çünkü başlangıçta nil olabilir
    //-- [-] END: Global Değişken Tanımı

    // MARK: - [+] BEGIN: playSound Fonksiyonu Tanımı
    func playSound(sound: String, type: String) {
        // Ses dosyasının yolunu bulmaya çalışıyoruz.
        // Bundle.main.path(forResource:ofType:) fonksiyonu, uygulama paketinde belirtilen isimde ve türdeki dosyanın yolunu döner.
        // Eğer dosya bulunursa path değişkeni nil olmaz ve if bloğu çalışır.
        if let path = Bundle.main.path(forResource: sound, ofType: type) {

            // Do-catch bloğu, hata fırlatabilecek işlemleri güvenli şekilde yapmamızı sağlar.
            // Burada AVAudioPlayer nesnesi oluşturulurken hata çıkabilir, bu yüzden try kullanılır.
            do {
                // URL nesnesi oluşturuluyor, çünkü AVAudioPlayer URL tipinde dosya konumu bekler.
                // URL(fileURLWithPath:) fonksiyonu, dosya yolunu URL formatına çevirir.
                audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))

                // Ses dosyasını oynatmaya başlatır.
                // play() fonksiyonu çağrıldığında ses çalmaya başlar.
                audioPlayer?.play()
            } catch {
                // Eğer AVAudioPlayer oluşturulurken veya play() çağrılırken bir hata oluşursa,
                // catch bloğu çalışır ve hata mesajı konsola yazılır.
                print("Could not play the sound file.")
            }

        }
    }
    //-- [-] END: playSound Fonksiyonu Tanımı
