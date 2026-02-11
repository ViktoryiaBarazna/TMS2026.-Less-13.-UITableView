//
//  FilmCellModel.swift
//  Less 13. UITable HomeWork
//
//  Created by Виктория Дисбаланс on 11.02.26.
//

import UIKit

struct FilmCellModel {
    let imageName: String?        // для реальной картинки
    let systemImageName: String?  // системная иконка, если нет реальной картинки
    let name: String
    let genre: String
    let year: String
    let country: String
    let duration: String
    let description: String
    let rating: String
    let isGoodQuality: Bool
    var isFavorite: Bool = false
}


