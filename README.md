# HollyPalm - Shopify Storefront Integration

Bu proje, Shopify Storefront API kullanarak geliştirilmiş, modern state management yaklaşımlarını ve kullanıcı deneyimi (UX) pratiklerini barındıran bir mobil e-ticaret case çalışmasıdır.

## Mimari Yaklaşım ve Katmanlar
Projeyi Clean Architecture prensiplerine uygun olarak 4 ana katmana ayırdım:
- UI Layer: Widgetlar ve ekranlar (Atomic Design prensibiyle parçalanmış).
- State Management Layer: Riverpod Notifier yapısı ile iş mantığının yönetimi.
- Data Layer: Shopify API servisleri ve repository yapısı.
- Model Layer: API'den gelen verilerin (JSON) tip güvenli sınıflara dönüştürülmesi.

## Teknik Kararlar ve Stratejiler

### Riverpod ve State Yönetimi
- Single Source of Truth: Sepet ve ürün state'ini uygulama genelinde tek bir merkezden yöneterek veri tutarlılığını sağladım.
- Compile-time Safety: Çalışma zamanı hatalarını minimize etmek ve test edilebilirliği artırmak için tercih ettim.
# Daha önce de belirttiğim üzere, Riverpod'u daha önce profesyonel projelerimde derinlemesine kullanma fırsatım olmamıştı. Bu case sürecinde dokümantasyonu araştırarak mimariyi StateNotifier yapısı üzerine kurgulamaya çalıştım #.

### Optimistic UI ve Varyant Yönetimi
- Optimistic UI: Kullanıcı "Sepete Ekle" butonuna bastığında API cevabını beklemeden UI'ı güncelledim. API başarısız olursa state otomatik olarak bir önceki güvenli noktaya geri alınır.
- Sibling Yönetimi: Kullanıcı varyant değiştirdiğinde (renk, beden vb.) uygulama tekrar API'ye gitmek yerine mevcut state üzerinden görselleri, fiyatı ve stok durumunu anlık günceller.

### API Entegrasyon Stratejisi
- Minimum Veri Prensibi: GraphQL sorgularını sadece UI katmanının ihtiyaç duyduğu alanları (vendor, title, price, images) çekecek şekilde optimize ettim. Gereksiz fetch işlemlerinden kaçınarak performans kazanımı sağladım.
# Store şifresi iletilmediği için verileri web arayüzünden manuel doğrulama imkanım olmamıştır. API'den gelen verilerin (tek görsel vb.) kısıtlı olması ihtimaline karşı, mimariyi çoklu görsel ve zengin varyant setlerini karşılayacak şekilde dinamik hazırladım. #

## UX Kararları
- Floating Footer: "Sepete Ekle" butonu kaydırma hareketinden bağımsız olarak ekranın altına sabitlenmiştir.
- HTML Render: Ürün açıklamaları zengin metin formatında ve ExpansionTile yapısında sunulmuştur.

## Kurulum ve Çalıştırma
1. Projeyi klonlayın.
2. `flutter pub get` komutu ile bağımlılıkları yükleyin.
3. `flutter run` komutu ile uygulamayı başlatın.