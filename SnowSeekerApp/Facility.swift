//
//  Facility.swift
//  SnowSeekerApp
//
//  Created by Emircan Özer on 29.07.2024.
/*Bunu her tesisi temsil eden simgelerle değiştireceğiz ve kullanıcı bir tanesine dokunduğunda o tesisin açıklamasını içeren bir uyarı göstereceğiz.

Her zamanki gibi küçük başlayacağız, sonra yukarı çıkacağız. İlk olarak, "Konaklama" gibi tesis adlarını görüntülenebilecek bir simgeye dönüştürmenin bir yoluna ihtiyacımız var. Bu şu anda sadece ResortView'da gerçekleşecek olsa da, bu işlevsellik tam olarak projemizin başka yerlerinde mevcut olması gereken türden bir şey. Bu nedenle, tüm bu bilgileri bizim için tutmak için yeni bir yapı oluşturacağız.
 
 */



import Foundation
import SwiftUI


struct Facility: Identifiable {
    let id = UUID()
    var name: String
 
    private let icons = [
        "Accommodation": "house",
        "Beginners": "1.circle",
        "Cross-country": "map",
        "Eco-friendly": "leaf.arrow.circlepath",
        "Family": "person.3"
    ]
    
    private let descriptions = [
        "Accommodation": "This resort has popular on-site accommodation.",
        "Beginners": "This resort has lots of ski schools.",
        "Cross-country": "This resort has many cross-country ski routes.",
        "Eco-friendly": "This resort has won an award for environmental friendliness.",
        "Family": "This resort is popular with families."
    ]
    var description: String {
        if let message = descriptions[name] {
            message
        } else {
            fatalError("Unknown facility type: \(name)")
        }
    }

    var icon: some View {
        if let iconName = icons[name] {
            Image(systemName: iconName)
                .accessibilityLabel(name)
                .foregroundStyle(.secondary)
        } else {
            fatalError("Unknown facility type: \(name)")
        }
    }
}
