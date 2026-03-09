//
//  Bundle-Decodable.swift
//  SnowSeekerApp
//
//  Created by Emircan Özer on 28.07.2024.
//JSON verilerini bir Swift modeline dönüştürmek için decode işlemi yapılır. Bu, genellikle JSON verilerini bir API'den veya yerel bir dosyadan aldığınızda kullanılır.

//Swift modellerini JSON verilerine dönüştürmek için encode işlemi yapılır. Bu, genellikle verileri bir API'ye göndermek veya yerel olarak saklamak istediğinizde kullanılır. yani biz encode yapmamıza gerek kalmadan decode yaptık (encode neden yapılır: sunuculara girilen verileri göndermek,veya girilen verileri kaydetmek gibi)

import Foundation


extension Bundle {
    func decode<T: Decodable>(_ file: String) -> T {
        guard let url = self.url(forResource: file, withExtension: nil) else {
            fatalError("Failed to locate \(file) in bundle.")
        }

        guard let data = try? Data(contentsOf: url) else {
            fatalError("Failed to load \(file) from bundle.")
        }

        let decoder = JSONDecoder()

        do {
            return try decoder.decode(T.self, from: data)
        } catch DecodingError.keyNotFound(let key, let context) {
            fatalError("Failed to decode \(file) from bundle due to missing key '\(key.stringValue)' – \(context.debugDescription)")
        } catch DecodingError.typeMismatch(_, let context) {
            fatalError("Failed to decode \(file) from bundle due to type mismatch – \(context.debugDescription)")
        } catch DecodingError.valueNotFound(let type, let context) {
            fatalError("Failed to decode \(file) from bundle due to missing \(type) value – \(context.debugDescription)")
        } catch DecodingError.dataCorrupted(_) {
            fatalError("Failed to decode \(file) from bundle because it appears to be invalid JSON.")
        } catch {
            fatalError("Failed to decode \(file) from bundle: \(error.localizedDescription)")
        }
    }
}
