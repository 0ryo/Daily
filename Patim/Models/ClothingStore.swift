//
//  ClothingStore.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/09.
//
import Foundation

class ClothingStore {
    private(set) var clothes: [ClothingItem] = []
    private let fileURL = URL.documentsDirectory.appendingPathComponent("clothes.json")
    
    private let initialClothes: [ClothingItem] = [
        ClothingItem(name: "白Tシャツ", brand: "UNIQLO", category: .tops, isReusableBeforeWash: false),
        ClothingItem(name: "デニム", brand: "Levi's", category: .pants, isReusableBeforeWash: true),
        ClothingItem(name: "ニット", brand: "Cornier", category: .tops, isReusableBeforeWash: true),
        ClothingItem(name: "MA-1", brand: "Entire Studios", category: .outer, isReusableBeforeWash: true),
        ClothingItem(name: "靴下", brand: "UNIQLO", category: .other, isReusableBeforeWash: false),
    ].compactMap{ $0 }
    
    func load() throws {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            clothes.append(contentsOf: initialClothes)
            return
        }
        
        let data = try Data(contentsOf: fileURL)
        clothes = try JSONDecoder().decode([ClothingItem].self, from: data)
    }
    
    func append(_ item: ClothingItem) throws {
        let newClothes = self.clothes + [item]
        try update(to: newClothes)
    }
    
    func remove(_ index: Int) throws {
        var newClothes = clothes
        newClothes.remove(at: index)
        try update(to: newClothes)
    }
    
    func replace(at index: Int, with item: ClothingItem) throws {
        var newClothes = clothes
        newClothes[index] = item
        try update(to: newClothes)
    }
    
    func update(to clothes: [ClothingItem]) throws {
        let data = try JSONEncoder().encode(clothes)
        try data.write(to: fileURL, options: .atomic)
        self.clothes = clothes
    }
}
