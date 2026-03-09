// son proje
//  ContentView.swift
//  SnowSeekerApp
// ilk olarak jsonumuz için bir dosya oluşturduk
//  Created by Emircan Özer on 28.07.2024.
// resim gösterimi : json da ülke ismi ile assetde ülke resim isimleri zaten aynı yazılmış bu yüzden image(resort.country) yaptığımızda image'e jsondan bir isim veriyoruz zaten bu isim de resimlerde olduğğu için gösterilebiliyor resim olarak

//navsplitview yapmamızın sebebi ekranı yana yatırdığımızda 2 ye bölünmüş olmasını görmek
import SwiftUI

struct ContentView: View {
    @State private var favorites = Favorites()
    @State private var searchText = ""
    //json verimizi temsil eden değişen
    let resorts: [Resort] = Bundle.main.decode("resorts.json")
    //search için filtreleme özelliği
    var filteredResorts: [Resort] {
        if searchText.isEmpty {
           resorts
        } else {
            resorts.filter { $0.name.localizedStandardContains(searchText) }
        }
    }
//liste filteredi verdik
    var body: some View {
        NavigationSplitView {
            List(filteredResorts) { resort in
                //navlinke değer verdik:listin değeri
                NavigationLink(value: resort) {
                    HStack {
                        Image(resort.country)
                        // ilk ikisi temel yapılması gereken
                            .resizable()
                            .scaledToFill()
                        //frame ile resim boyutunu ayarladık
                            .frame(width: 40, height: 25)
                            .clipShape(
                                .rect(cornerRadius: 5)
                            )
                        // overlay kullanımı : görünümün üzerine başka bir görünüm eklemek için kullanılan bir modifiyer yani üstte oluşturulan efektin üstüne overlay () ile istediğimiz bir efekt daha ekliyoruz 2 farklı katman gibi üst üste burada resimi koyup radius eklemişiz sonra overlay yapıp kenarlarına siyah çizgi ekledik.(2 katmanlı görntü)
                            .overlay(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(.black, lineWidth: 1)
                            )

                        VStack(alignment: .leading) {
                            Text(resort.name)
                                .font(.headline)
                            Text("\(resort.runs) runs")
                                .foregroundStyle(.secondary)
                        }
                        
                        if favorites.contains(resort) {
                            Spacer()
                            Image(systemName: "heart.fill")
                                .foregroundStyle(.red)
                        }
                    }
                }
            }
            .navigationTitle("Resorts")
            // navlinkin sayfaya gitmesini sağlıyorum
            .navigationDestination(for: Resort.self) { resort in
                ResortView(resort: resort)
            }
            .searchable(text: $searchText, prompt: "Search for a resort")
        } detail: { // yana yatırldığında bu sayfa çıkar solda ise yukarudaki yazılanlar bir sayfa olarak gelir
            WelcomeView()
        }
        .environment(favorites)
        
      
    }
}

#Preview {
    ContentView()
}
