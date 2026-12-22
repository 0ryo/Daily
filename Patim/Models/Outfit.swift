//
//  Outfit.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/12.
//

import Foundation

struct Outfit {
    let date: Date
    let tops: ClothingItem?
    let pants: ClothingItem?
    let outer: ClothingItem?
    let other: ClothingItem?
    
    init(date: Date, tops: ClothingItem?, pants: ClothingItem?, outer: ClothingItem?, other: ClothingItem?) {
        assert(tops == nil || tops?.category == .tops, "topsにはcategoryが.topsのアイテムだけを渡す")
        assert(pants == nil || pants?.category == .pants, "pantsにはcategoryが.topsのアイテムだけを渡す")
        assert(outer == nil || outer?.category == .outer, "outerにはcategoryが.topsのアイテムだけを渡す")
        assert(other == nil || other?.category == .other, "otherにはcategoryが.topsのアイテムだけを渡す")
        self.date = date
        self.tops = tops
        self.pants = pants
        self.outer = outer
        self.other = other
    }
}
