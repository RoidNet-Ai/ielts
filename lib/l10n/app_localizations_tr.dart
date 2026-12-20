// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'IELTS Band Yolculuğu';

  @override
  String get back => 'Geri';

  @override
  String get bookmark => 'Yer imlerine ekle';

  @override
  String get bookmarked => 'Yer imlerinde';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get checkAnswer => 'Kontrol et';

  @override
  String get classA => 'Kelimeler';

  @override
  String get classADesc => 'Band odaklı kelime listeleri';

  @override
  String get classB => 'Okuma';

  @override
  String get classBDesc => 'Süreli metinler ve sorular';

  @override
  String get classC => 'Dinleme ve Dilbilgisi';

  @override
  String get classCDesc => 'Transkript görevleri ve dil kullanımı';

  @override
  String get close => 'Kapat';

  @override
  String get comingSoon => 'Çok yakında';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get continueBtn => 'Devam et';

  @override
  String get correctAnswer => 'Doğru';

  @override
  String get ctaContinue => 'Devam et';

  @override
  String get ctaTrial => 'Ücretsiz denemeyi başlat';

  @override
  String get customAppPitch => 'İşletmeniz için özel bir mobil uygulama isteyin';

  @override
  String get dateSub => 'Çalışma temponuzu buna göre ayarlıyoruz.';

  @override
  String get dateTitle => 'Sınavınız ne zaman?';

  @override
  String get date_later => '1-3 ay içinde';

  @override
  String get date_month => 'Bir ay içinde';

  @override
  String get date_none => 'Henüz tarih yok';

  @override
  String get date_soon => '2 hafta içinde';

  @override
  String get developedBy => 'RoidNet tarafından geliştirildi';

  @override
  String get disclaimerAccept => 'Anladım';

  @override
  String get disclaimerBody => 'IELTS Band Yolculuğu, RoidNet tarafından IELTS sınavı tarzında yazılmış özgün pratik soruları içerir. Bunlar resmi IELTS soruları DEĞİLDİR. IELTS; British Council, IDP: IELTS Australia ve Cambridge English kuruluşlarının tescilli markasıdır ve bu kuruluşlar bu uygulamayı desteklemez ve bu uygulamayla bağlantılı değildir. Sınav formatı ayrıntıları değişebilir; güvenmeden önce güncel formatı her zaman ielts.org adresinden doğrulayın. Dinleme görevleri yazılı transkript kullanır; kayıtlı ses dosyası yoktur. Cihazınızın sesi soruları sesli okuyabilir.';

  @override
  String get disclaimerTitle => 'Hakkında ve sorumluluk reddi';

  @override
  String get done => 'Bitti';

  @override
  String doneN(String n) {
    return '$n tamamlandı';
  }

  @override
  String get emptyCategoryBody => 'Bu kategorinin soruları yazılıyor ve bir güncellemeyle eklenecek.';

  @override
  String get endSession => 'Oturumu bitir';

  @override
  String get examAllMixed => 'Tüm kategoriler karışık';

  @override
  String examMinutes(String n) {
    return '~$n dk';
  }

  @override
  String examQuestions(String n) {
    return '$n soru';
  }

  @override
  String get examStart => 'Sınavı başlat';

  @override
  String get examSubtitle => 'Süreli, sona kadar geri bildirim yok. Ücretsiz plan açık sorularınızı kullanır.';

  @override
  String get examSuffix => 'sınavı';

  @override
  String get examTitle => 'Deneme sınavı kapısı';

  @override
  String get explanation => 'Açıklama';

  @override
  String get finishQuiz => 'Bitir';

  @override
  String goalPlan(String n, String total, String days) {
    return 'Günde $n soru çözerek $total sorunun tamamını yaklaşık $days günde bitirirsiniz.';
  }

  @override
  String get goalSub => 'Küçük bir günlük alışkanlık, son dakika telaşından daha iyi sonuç verir.';

  @override
  String get goalTitle => 'Günlük hedef seçin';

  @override
  String get homeCategories => 'Beceri rotanız';

  @override
  String get homeContinue => 'Devam et';

  @override
  String get homeDailyGoal => 'Günlük hedef';

  @override
  String homeDailyProgress(String done, String goal) {
    return 'Bugün $done / $goal';
  }

  @override
  String get homeGreeting => 'Dil yolculuğunuz';

  @override
  String homeOfBank(String done, String total) {
    return '$total sorudan $done tanesi yanıtlandı';
  }

  @override
  String get homeOfBankNone => 'Henüz soru çözülmedi';

  @override
  String get homePassChance => 'Band hazırlık tahmini';

  @override
  String get homePassChanceNeed => 'Hazırlığınızı görmek için 20 soru yanıtlayın';

  @override
  String get homePassChanceNote => 'Doğruluk oranınıza ve soru bankasının ne kadarını bitirdiğinize göre hesaplanır. Bir tahmindir, kesin öngörü değildir.';

  @override
  String get homeQuickBookmarks => 'Yer imleri';

  @override
  String get homeQuickDaily => 'Günün sorusu';

  @override
  String get homeQuickExam => 'Sınav simülatörü';

  @override
  String get homeQuickMissed => 'Yanlış yapılanlar';

  @override
  String get homeQuickSearch => 'Ara';

  @override
  String get homeReadiness => 'Yolculuk ilerlemesi';

  @override
  String homeStreak(String n) {
    return '$n günlük seri';
  }

  @override
  String get keepGoing => 'Böyle devam edin';

  @override
  String get langSystem => 'Cihaz dili';

  @override
  String get legalOneOff => 'Mağaza hesabınıza yansıtılan tek seferlik ödemedir. Yenilenmez.';

  @override
  String get legalSub => 'Haftalık, aylık ve yıllık planlar, siz iptal edene kadar gösterilen fiyat üzerinden otomatik yenilenir. Ödeme mağaza hesabınızdan tahsil edilir. Ücretsiz deneme içeriyorsa, deneme bitmeden iptal etmediğiniz sürece deneme sonunda ücret alınır. Mağaza, onaylamadan önce deneme süresini ve tahsilat tarihini gösterir. Mağaza hesabı ayarlarınızdan istediğiniz zaman yönetebilir veya iptal edebilirsiniz.';

  @override
  String get nextQuestion => 'Sonraki';

  @override
  String get ok => 'Tamam';

  @override
  String get onboardingClass => 'Odak becerisi';

  @override
  String get onboardingDone => 'Planımı oluştur';

  @override
  String get onboardingEndorsements => 'Tavsiyeler';

  @override
  String get onboardingSubtitle => 'En çok önem verdiğiniz beceriyi seçin. Çalışma planınızı ona göre sıralayacağız.';

  @override
  String get onboardingTitle => 'Neye hazırlanıyorsunuz?';

  @override
  String get paywallB1 => 'Her bölümde tüm sorular, kilit yok';

  @override
  String get paywallB2 => 'Sınırsız deneme sınavı ve zayıf alan alıştırması';

  @override
  String get paywallB3 => 'Hiç reklam yok';

  @override
  String get paywallB4 => 'Her şey çevrimdışı çalışır';

  @override
  String get paywallLimitTitle => 'Bu kısım ücretsiz planda kilitli';

  @override
  String get paywallResultTitle => 'Bir sonraki deneme sınavına hazır mısınız?';

  @override
  String get paywallSub => 'Ücretsiz plan her becerinin %35ini açar. Pro her istasyonu açar ve reklamları kaldırır.';

  @override
  String get paywallTitle => 'Rotanın tamamını açın';

  @override
  String perMonth(String price) {
    return 'ayda $price';
  }

  @override
  String perWeek(String price) {
    return 'haftada $price';
  }

  @override
  String get planLifetimeNote => 'Tek ödeme, sonsuza dek sizin';

  @override
  String get planRecommended => 'Önerilen';

  @override
  String get planRenewsMonthly => 'İptal edilene kadar her ay yenilenir';

  @override
  String get planRenewsWeekly => 'İptal edilene kadar her hafta yenilenir';

  @override
  String get plan_pro_lifetime => 'Ömür boyu';

  @override
  String get plan_pro_monthly => 'Aylık';

  @override
  String get plan_pro_weekly => 'Haftalık';

  @override
  String get plan_pro_yearly => 'Yıllık';

  @override
  String get plansUnavailable => 'Planlar yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get practiceAll => 'Tüm sorular';

  @override
  String get practiceMissed => 'Daha önce yanlış yapılanlar';

  @override
  String get practiceStart => 'Pratiği başlat';

  @override
  String practiceTileSub(String n, String a, String m) {
    return '$n soru · $a/$n tamamlandı · $m yanlış';
  }

  @override
  String get practiceTitle => 'Beceri istasyonları';

  @override
  String get practiceUnseen => 'Yalnızca görülmeyenler';

  @override
  String get pressBackAgain => 'Çıkmak için tekrar geriye basın';

  @override
  String get proActive => 'Pro etkin';

  @override
  String get proUpgrade => 'Pro sürüme yükselt';

  @override
  String get purchaseFailed => 'Satın alma tamamlanamadı. Ücret alınmadı.';

  @override
  String questionOf(String current, String total) {
    return 'Soru $current / $total';
  }

  @override
  String questionsCount(String n) {
    return '$n soru';
  }

  @override
  String get questionsEnglishNote => 'Sorular gerçek sınavdaki gibi İngilizcedir. Açıklamalar Türkçe olarak da mevcuttur.';

  @override
  String get quitQuiz => 'Oturum bitirilsin mi?';

  @override
  String get quitQuizBody => 'Bu oturumdaki ilerlemeniz kaybolacak.';

  @override
  String get readAloud => 'Sesli oku';

  @override
  String reminderAt(String t) {
    return 'Her gün $t saatinde';
  }

  @override
  String get reminderBody => 'Bugün birkaç IELTS sorusu serinizi canlı tutar.';

  @override
  String get reminderDenied => 'Bildirimler engellendi. Hatırlatıcıları kullanmak için sistem ayarlarından izin verin.';

  @override
  String get reminderOff => 'Kapalı';

  @override
  String get reminderSetting => 'Günlük çalışma hatırlatıcısı';

  @override
  String get reminderTitle => 'Çalışma zamanı';

  @override
  String get restoreNone => 'Geri yüklenecek satın alma bulunamadı';

  @override
  String get restoreOk => 'Satın almalar geri yüklendi';

  @override
  String get restorePurchases => 'Satın almaları geri yükle';

  @override
  String get resultsBackHome => 'Ana sayfaya dön';

  @override
  String get resultsFailed => 'Pratik yapmaya devam edin';

  @override
  String get resultsNewSession => 'Yeni oturum';

  @override
  String get resultsPassed => 'İyi ilerleme';

  @override
  String resultsPct(String pct) {
    return '%$pct';
  }

  @override
  String get resultsRetryMissed => 'Yanlışları tekrar dene';

  @override
  String get resultsReview => 'Cevapları incele';

  @override
  String resultsScore(String correct, String total) {
    return '$correct / $total doğru';
  }

  @override
  String resultsTime(String time) {
    return 'Kullanılan süre: $time';
  }

  @override
  String get retry => 'Tekrar dene';

  @override
  String get reviewBookmarks => 'Yer imlerine eklenenler';

  @override
  String get reviewCleared => 'Art arda iki doğru cevaptan sonra yanlış listesinden çıkarıldı';

  @override
  String get reviewEmptyBookmarks => 'Henüz yer imi yok. Herhangi bir sorudaki yer imi simgesine dokunun.';

  @override
  String get reviewEmptyMissed => 'Yanlış yapılan soru yok. Güzel iş.';

  @override
  String get reviewMissed => 'Yanlış yapılan sorular';

  @override
  String get sampleTag => 'Örnek';

  @override
  String get searchEmpty => 'Eşleşme yok. Başka bir kelime deneyin.';

  @override
  String get searchHint => 'Soru, konu, kural ara...';

  @override
  String get seeAll => 'Tümünü gör';

  @override
  String get settingsAbout => 'Hakkında ve sorumluluk reddi';

  @override
  String get settingsDailyGoal => 'Günlük hedef';

  @override
  String settingsDailyGoalSub(String n) {
    return 'Günde $n soru';
  }

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsPrivacy => 'Gizlilik';

  @override
  String get settingsPrivacyBody => 'Sorular, cevaplar ve ilerleme telefonunuzda saklanır ve yüklenmez. Hesap gerekmez. Uygulama, Google AdMob aracılığıyla reklam gösterir; AdMob cihaz tanımlayıcılarını ve izin verdiğinizde kişiselleştirilmiş reklamları kullanabilir. Bazı bölgelerde sorulduğunda reklam tercihlerinizi değiştirebilirsiniz. Satın almalar uygulama mağazası ve RevenueCat tarafından işlenir; ödeme bilgilerinizi görmeyiz.';

  @override
  String get settingsRate => 'Uygulamayı puanla';

  @override
  String get settingsReset => 'Tüm ilerlemeyi sıfırla';

  @override
  String get settingsResetConfirm => 'Bu işlem her cevabı, seriyi ve sınav sonucunu siler. Emin misiniz?';

  @override
  String get settingsResetYes => 'Her şeyi sıfırla';

  @override
  String get settingsShare => 'Bu uygulamayı paylaş';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get smartChallenge => 'Meydan okuma';

  @override
  String get smartChallengeBadge => 'Meydan okuma rozeti kazanıldı: iki kez %90+';

  @override
  String get smartChallengeSub => 'Zayıf noktalarınızdan 20 süreli soru';

  @override
  String get smartDiagnostic => 'Seviye tespit sınavı';

  @override
  String get smartDiagnosticSub => '30 karışık soru, süreli, sonuna kadar geri bildirim yok';

  @override
  String get smartEmpty => 'Henüz burada bir şey yok. Önce birkaç soru yanıtlayın.';

  @override
  String get smartHard => 'Zor sorular';

  @override
  String get smartHardSub => 'En sık yanlış yaptığınız sorular';

  @override
  String get smartModes => 'Rotada kısayollar';

  @override
  String get smartRandom => 'Rastgele 20';

  @override
  String get smartRandomSub => 'Her kategoriden karışık sorular';

  @override
  String get smartSaved => 'Kaydedilen sorular';

  @override
  String get smartSavedSub => 'Yer imleriniz';

  @override
  String get sourceLabel => 'Kaynak';

  @override
  String get statsAccuracy => 'Doğruluk';

  @override
  String get statsAnswered => 'Yanıtlanan';

  @override
  String get statsBestCategory => 'En güçlü konu';

  @override
  String get statsByCategory => 'Kategoriye göre doğruluk';

  @override
  String get statsExams => 'Sınav geçmişi';

  @override
  String get statsFailed => 'Kaldı';

  @override
  String get statsNoExams => 'Henüz sınav yapılmadı.';

  @override
  String get statsPassed => 'Geçti';

  @override
  String get statsTitle => 'İstatistikleriniz';

  @override
  String get statsWorstCategory => 'Geliştirilmesi gereken';

  @override
  String get suffixMissed => 'yanlış';

  @override
  String get suffixNew => 'yeni';

  @override
  String get tabExam => 'Sınav';

  @override
  String get tabHome => 'Yolculuk';

  @override
  String get tabPractice => 'Pratik';

  @override
  String get tabReview => 'Tekrar';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get tabStats => 'İstatistik';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeSystem => 'Sistem';

  @override
  String timeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get translatedNote => 'Uygulama ve açıklamalar Türkçeye çevrilmiştir. Sorular ve cevap seçenekleri gerçek sınavdaki gibi İngilizce kalır.';

  @override
  String version(String v) {
    return 'Sürüm $v';
  }

  @override
  String get website => 'Web sitesi';

  @override
  String get welcomeB1 => 'Dinleme, Okuma, Yazma ve Konuşma istasyonları';

  @override
  String get welcomeB2 => 'Temeliniz için kelime ve dilbilgisi';

  @override
  String get welcomeB3 => 'Özgün pratik soruları, açıklamalarıyla';

  @override
  String get welcomeOffer => 'Tek seferlik hoş geldin teklifi';

  @override
  String get welcomeSub => 'Dört beceri, tek rota. Kısa adımlar, net ilerleme, her soruda açıklama.';

  @override
  String get welcomeTitle => 'Dil yolculuğunuza başlayın';

  @override
  String get wrongAnswer => 'Yanlış';

  @override
  String get tagline => 'Türkçe açıklamalı IELTS pratiği: band bazlı kelimeler, okuma, dinleme, dilbilgisi.';

  @override
  String get cat_vocabulary => 'Kelime Bilgisi';

  @override
  String get cat_reading => 'Okuma';

  @override
  String get cat_grammar => 'Dilbilgisi ve Kullanım';

  @override
  String get cat_listening => 'Dinleme';

  @override
  String get cat_writing => 'Yazma';

  @override
  String get cat_speaking => 'Konuşma';

  @override
  String get bandTitle => 'Band puanı hesaplayıcı';

  @override
  String get bandSub => 'IELTS\'in hesapladığı gibi genel bandı görmek için dört bölüm bandınızı seçin.';

  @override
  String get bandListening => 'Dinleme';

  @override
  String get bandReading => 'Okuma';

  @override
  String get bandWriting => 'Yazma';

  @override
  String get bandSpeaking => 'Konuşma';

  @override
  String get bandResult => 'Tahmini genel band';

  @override
  String get bandFooter => 'Genel band = dört bölümün ortalaması, en yakın yarım banda yuvarlanır (ortalama .25 ile bitiyorsa .5 banda, .75 ile bitiyorsa bir üst tam banda yuvarlanır). Kaynak: ielts.org. Bu bir tahmindir, resmi sonuç değildir.';

  @override
  String get bandEntryTitle => 'Band puanı hesaplayıcı';

  @override
  String get bandEntrySub => 'Dört bölümden genel bandınızı hesaplayın';

  @override
  String freeOfTotal(String free, String total) {
    return 'Ücretsiz: $total sorudan $free';
  }

  @override
  String lockedCount(String n) {
    return '$n kilitli';
  }

  @override
  String get watchAdUnlock => 'Video izle, +10 soru aç';

  @override
  String get watchAdUnlockCat => 'Video izle, bu bölümde +10 aç';

  @override
  String get unlockAllPro => 'Pro ile hepsini aç';

  @override
  String get rewardedThanks => 'Tamam. +10 soru açıldı.';

  @override
  String get rewardedFailed => 'Video bitmedi. Hiçbir şey açılmadı. Tekrar dene.';

  @override
  String get adLabel => 'Reklam';

  @override
  String get discountTitle => 'Yolculuğunuz için özel fiyat';

  @override
  String get discountSub => 'Aynı Pro, daha düşük fiyat. Bu teklifi bir kez görürsünüz.';

  @override
  String get plan_pro_yearly_discount => 'Yıllık - özel fiyat';

  @override
  String get plan_pro_lifetime_discount => 'Ömür boyu - özel fiyat';

  @override
  String get targetBandTitle => 'Hangi bandı istiyorsunuz?';

  @override
  String get targetBandSub => 'Bir hedef seçin. Sonra değiştirebilirsiniz.';

  @override
  String get freePlanNote => 'Ücretsiz plan: her bölümün %35\'i açık. Bir bölümde +10 açmak için video izleyin.';

  @override
  String get searchLocked => 'Ücretsiz planda kilitli';

  @override
  String get allOpenPro => 'Pro: her şey açık';

  @override
  String openCount(String n) {
    return '$n açık';
  }

  @override
  String get settingsRateSub => 'Uygulama size yardım ediyorsa diğer öğrencilere söyleyin';

  @override
  String get roidnetRate => 'Uygulamayı değerlendir';

  @override
  String get roidnetFeedback => 'Geri bildirim gönder';

  @override
  String get roidnetShare => 'Uygulamayı paylaş';

  @override
  String get roidnetShareText => 'Bu uygulamayı dene:';

  @override
  String get roidnetApps => 'RoidNet uygulamaları';

  @override
  String get roidnetChannel => 'Uygulama kanalımız (WhatsApp)';

  @override
  String get roidnetPrivacy => 'Gizlilik Politikası';

  @override
  String get roidnetTerms => 'Kullanım Koşulları';

  @override
  String get roidnetDev => 'Geliştirici: RoidNet';

  @override
  String get roidnetContact => 'WhatsApp ile bize ulaşın';

  @override
  String get roidnetWebsite => 'Web sitesi';

  @override
  String get roidnetVersion => 'Sürüm';

  @override
  String get journeySub => 'Rotayı izleyin: dinleyin, okuyun, yazın, konuşun. Her seferinde küçük bir adım.';

  @override
  String get baseTitle => 'Temelinizi kurun';

  @override
  String get dailyTicket => 'Bugün rotanızda';

  @override
  String freeOpenOf(String open, String total) {
    return 'Ücretsiz açık: $total sorudan $open tanesi';
  }

  @override
  String get independentNote => 'Bağımsız pratik uygulaması. IELTS, British Council, IDP veya Cambridge English ile bağlantılı değildir.';

  @override
  String get readAloudFailed => 'Cihazınız bunu sesli okuyamadı. Metni kendiniz okuyabilirsiniz.';

  @override
  String targetBandLabel(String band) {
    return 'Hedef Band $band';
  }

  @override
  String get catSub_listening => 'Transkript görevleri + cihaz sesi';

  @override
  String get catSub_reading => 'Kısa metinler, net sorular';

  @override
  String get catSub_writing => 'Görev 1 ve Görev 2, adım adım';

  @override
  String get catSub_speaking => 'Bölüm 1-3, basit cevaplar';

  @override
  String get catSub_vocabulary => 'Band bazlı kelimeler';

  @override
  String get catSub_grammar => 'Basit kurallar, net örnekler';

  @override
  String get stationOpen => 'İstasyonu aç';

  @override
  String journeyDoneToday(String done, String goal, String streak) {
    return 'Bugün $done / $goal · $streak günlük seri';
  }

  @override
  String journeyDoneTodayNone(Object done, Object goal) {
    return 'Bugün $done / $goal';
  }
}
