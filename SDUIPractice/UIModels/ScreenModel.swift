//
//  ScreenModel.swift
//  SDUIPractice
//
//  Created by Yashwant Sheshkar on 16/09/25.
//

import Foundation

enum ComponentType: String, Decodable {
    case featuredImage
}

struct ComponentModel: Decodable {
    let type: ComponentType
    let data: [String: String]
}

struct ScreenModel: Decodable {
    let pageTitle: String
    let compoents: [ComponentModel]
}
