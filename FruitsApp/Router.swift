//
//  Router.swift
//  FruitsApp
//
//  Created by hmoustafa on 20.12.25.
//

import Foundation
import SwiftUI
internal import Combine


enum Route: Hashable {
    case fruitDetail(Fruit)
    case cart
    case checkout
    case orderConfirmation(orderId: String)
}

enum AccountRoute: Hashable {
    case settings
    case profile(userId: Int)
}

class Router: ObservableObject {
    //@Published var path: [Router] = []
   @Published var path = NavigationPath() { //  NavigationPath is generic array
        didSet {
            print("This is the: \(path)")
        }
    }


    func navigate(_ route: Route) {
        path.append(route)
    }

    func back(_ route: Route) {
        if !path.isEmpty {
            path.removeLast()
        }
    }


    func popToHome() {
        if !path.isEmpty {
            //path = []
            path = NavigationPath()
        }
    }
}
