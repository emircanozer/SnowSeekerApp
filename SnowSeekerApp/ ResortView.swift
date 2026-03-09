//
//   ResortView.swift
//  SnowSeekerApp
// sayfalarda bekleyen resort değişkenine sürekli o sayfadaki resort değişkenini koyuyorum yani yeni sayfalara geçişte ototmatik olarak yeni sayfanın bekleyen resort değişkenine şu anki sayfanın resortunu yolluyorum
// let resort: Resort tüm sayfalarda var bu ,bunu yolluyorum
//  Created by Emircan Özer on 28.07.2024.
//

import SwiftUI

struct ResortView: View {
    let resort: Resort
    @Environment(Favorites.self) var favorites
    @State private var selectedFacility: Facility?
    @State private var showingFacility = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Image(decorative: resort.id)
                    .resizable()
                    .scaledToFit()
                
                HStack {
                    ResortDetailsView(resort: resort)
                    SkiDetailsView(resort: resort)
                }
                .padding(.vertical)
                .background(.primary.opacity(0.1))

                Group {
                    Text(resort.description)
                        .padding(.vertical)
                    
                    Text("Facilities")
                        .font(.headline)
                    
                    //.format sayesinde arrayimizdeki(jsondaki) verileri listin tipi and ile ayırıp yazdırdık sonra değiştirdik bunu yazdık ikon oluşturduk
                    HStack {
                        ForEach(resort.facilityTypes) { facility in
                            Button {
                                selectedFacility = facility
                                showingFacility = true
                            } label: {
                                facility.icon
                                    .font(.title)
                            }
                        }
                        .padding(.vertical)
                    }
                }
                .padding(.horizontal)
                
                Button(favorites.contains(resort) ? "Remove from Favorites" : "Add to Favorites") {
                    if favorites.contains(resort) {
                        favorites.remove(resort)
                    } else {
                        favorites.add(resort)
                    }
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
        }
        .navigationTitle("\(resort.name), \(resort.country)")
        .navigationBarTitleDisplayMode(.inline)
        .alert(selectedFacility?.name ?? "More information", isPresented: $showingFacility, presenting: selectedFacility) { _ in
        } message: { facility in
            Text(facility.description)
        }
    }
}

#Preview {
    ResortView(resort:.example)
        .environment(Favorites())
}


//preview da ResortView(resort:.example) böyle yazmamızın sebebi sayfada halihazırda bir değişkenimiz var resort ve bu değişken previewde bir şey bekliyor buna bir karşılık vermezsek sağ tarafta ekranda göremeyiz biz de örnek olarak yatpığmız example i burada veriyoruz ki görelim değişiklikleri Resort dosyasında static olarak tanımlamıştık exampleyi
