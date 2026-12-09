//
//  ClothingStore.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/09.
//
import Foundation

class ClothingStore {
    private(set) var clothes: [ClothingItem] = [
        ClothingItem(name: "白Tシャツ", brand: "UNIQLO", category: .tops, isReusableBeforeWash: false),
        ClothingItem(name: "デニム", brand: "Levi's", category: .pants, isReusableBeforeWash: true),
        ClothingItem(name: "ニット", brand: "Cornier", category: .tops, isReusableBeforeWash: true),
        ClothingItem(name: "MA-1", brand: "Entire Studios", category: .outer, isReusableBeforeWash: true),
        ClothingItem(name: "靴下", brand: "UNIQLO", category: .other, isReusableBeforeWash: false),
    ].compactMap{ $0 }
    
    func append(_ item: ClothingItem) {
        clothes.append(item)
    }
    
    func remove(_ index: Int) {
        clothes.remove(at: index)
    }
    
    func replace(at index: Int, with item: ClothingItem) {
        clothes[index] = item
    }
}
