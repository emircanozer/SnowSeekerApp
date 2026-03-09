//ilk olarak bu dosyayı oluşturuyoruz
//  Resort.swift
//  SnowSeekerApp
//jssonumuzu temsil eden dosya bu 
//  Created by Emircan Özer on 28.07.2024.
// codable ve hashable ye uygun olması gerekiyor jsonu incelediğimizde zaten görüyoruz  nasıl tanımlandığını değişlenlerin
//JSON verilerini bir Swift modeline dönüştürmek için decode işlemi yapılır. Bu, genellikle JSON verilerini bir API'den veya yerel bir dosyadan aldığınızda kullanılır.

//Swift modellerini JSON verilerine dönüştürmek için encode işlemi yapılır. Bu, genellikle verileri bir API'ye göndermek veya yerel olarak saklamak istediğinizde kullanılır. yani biz encode yapmamıza gerek kalmadan decode yaptık (encode neden yapılır: sunuculara girilen verileri göndermek,veya girilen verileri kaydetmek gibi

import Foundation

struct Resort: Codable, Hashable, Identifiable {
    var id: String
    var name: String
    var country: String
    var description: String
    var imageCredit: String
    var price: Int
    var size: Int
    var snowDepth: Int
    var elevation: Int
    var runs: Int
    var facilities: [String]
    
    var facilityTypes: [Facility] {
        facilities.map(Facility.init)
    }
    
    //dosya ismini vererek decode ederiz gelen verileri bunda saklarız gelen veriler Resort tipinde arraye dönüşür
    static let allResorts: [Resort] = Bundle.main.decode("resorts.json")
    // oluşan  arrayin ilk ögesini örnek olarak kullanır example
    static let example = allResorts[0]

}
