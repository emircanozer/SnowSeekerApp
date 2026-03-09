//
//  Favorites.swift
//  SnowSeekerApp
//
//  Created by Emircan Özer on 29.07.2024.
//
/*
 Kullanıcının beğendiği bir dizi tesis kimliğine sahip yeni bir Favoriler sınıfı oluşturma.
 Verileri manipüle eden add(), remove() ve contains() yöntemlerini verirken, aynı zamanda herhangi bir değişikliği UserDefaults'a kaydeder.
 Sık Kullanılanlar sınıfının bir örneğini ortama enjekte etmek.
 Uygun yöntemleri çağırmak için bazı yeni kullanıcı arabirimi ekleme.
 Swift'in setleri zaten bir öğeyi eklemek, kaldırmak ve kontrol etmek için yöntemler içeriyor, ancak bunların etrafına kendi yöntemlerimizi ekleyeceğiz, bir save() yöntemi çağırabiliriz, böylece kullanıcının değişiklikleri kalıcı olur. Bu da, özel erişim kontrolünü kullanarak favoriler kümesini işaretleyebileceğimiz anlamına gelir, böylece yanlışlıkla yöntemlerimizi atlayamayız ve kaydetmeyi kaçıramayız.
 */

import Foundation
import SwiftUI

@Observable
class Favorites {
    // the actual resorts the user has favorited
    private var resorts: Set<String>

    // the key we're using to read/write in UserDefaults
    private let key = "Favorites"

    init() {
        // load our saved data

        // still here? Use an empty array
        resorts = []
    }

    // returns true if our set contains this resort
    func contains(_ resort: Resort) -> Bool {
        resorts.contains(resort.id)
    }

    // adds the resort to our set and saves the change
    func add(_ resort: Resort) {
        resorts.insert(resort.id)
        save()
    }

    // removes the resort from our set and saves the change
    func remove(_ resort: Resort) {
        resorts.remove(resort.id)
        save()
    }

    func save() {
        // write out our data
    }
}
