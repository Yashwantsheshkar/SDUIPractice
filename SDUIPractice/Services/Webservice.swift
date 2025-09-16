//
//  Webservice.swift
//  SDUIPractice
//
//  Created by Yashwant Sheshkar on 15/09/25.
//

import Foundation


class Webservice {
    
    enum NetworkError: Error {
        case invalidURL
        case invalidServerResponse
       
    }
    
    func load(resource: String) async throws {
        
        guard let url = URL(string: resource) else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpsResponse = response as? HTTPURLResponse,
              httpsResponse.statusCode == 200 else {
                throw NetworkError.invalidServerResponse
        }
        
        JSONDecoder.decode(ScreenModel.self, from: data)
    }
}
