//
//  OutfitStore.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/12.
//
import Foundation

final class OutfitStore {
    private(set) var outfits: [Outfit] = initialOutfits
    
    var outfitsNewestFirst: [Outfit] {
        outfits.sorted { $0.date > $1.date }
    }
    
    private static let initialOutfits: [Outfit] = [
        DateComponents(year: 2026, month: 12, day: 10),
        DateComponents(year: 2026, month: 12, day: 9),
        DateComponents(year: 2026, month: 12, day: 11),
    ]
    .compactMap { Calendar.current.date(from: $0) }
    .map{ Outfit(date: $0, tops: nil, pants: nil, outer: nil, other: nil) }
    
    func append(_ outfit: Outfit) {
        outfits.append(outfit)
    }
}
