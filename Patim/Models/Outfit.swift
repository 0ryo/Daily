//
//  Outfit.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/12.
//

import Foundation

struct Outfit {
    let date: Date
    let tops: [ClothingItem]?
    let pants: [ClothingItem]?
    let outer: [ClothingItem]?
    let other: [ClothingItem]?
    
    init(date: Date, tops: [ClothingItem]?, pants: [ClothingItem]?, outer: [ClothingItem]?, other: [ClothingItem]?) {
        assert(tops == nil || tops?.allSatisfy{ $0.category == .tops } ?? false, "topsにはcategoryが.topsのアイテムだけを渡す")
        assert(pants == nil || pants?.allSatisfy{ $0.category == .pants } ?? false, "pantsにはcategoryが.pantsのアイテムだけを渡す")
        assert(outer == nil || outer?.allSatisfy{ $0.category == .outer } ?? false, "outerにはcategoryが.outerのアイテムだけを渡す")
        assert(other == nil || other?.allSatisfy{ $0.category == .other } ?? false, "otherにはcategoryが.otherのアイテムだけを渡す")
        self.date = date
        self.tops = tops
        self.pants = pants
        self.outer = outer
        self.other = other
    }
}
