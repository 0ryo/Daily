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
        assert(tops?.category == .tops, "topsにはcategoryが.topsのアイテムだけを渡す")
        assert(pants?.category == .pants, "topsにはcategoryが.topsのアイテムだけを渡す")
        assert(outer?.category == .outer, "topsにはcategoryが.topsのアイテムだけを渡す")
        assert(other?.category == .other, "topsにはcategoryが.topsのアイテムだけを渡す")
        self.date = date
        self.tops = tops
        self.pants = pants
        self.outer = outer
        self.other = other
    }
}
