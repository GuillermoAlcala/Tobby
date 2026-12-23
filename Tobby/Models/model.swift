//
//  model.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 17/12/26.
//

import Foundation
import SwiftData

@Model
final class ModelRowDog{
    var id = UUID()
    var name: String
    var breed: String
    var birthDate: Date
    var sex: String
    var weight: Double
    var size: String
    var color: String
    
    @Attribute(.externalStorage)
    var photoData: Data?
    
    init(id: UUID = UUID(), name: String, breed: String, birthDate: Date, sex: String, weight: Double, size: String, color: String, photoData: Data? = nil) {
        self.id = id
        self.name = name
        self.breed = breed
        self.birthDate = birthDate
        self.sex = sex
        self.weight = weight
        self.size = size
        self.color = color
        self.photoData = photoData
    }
}
