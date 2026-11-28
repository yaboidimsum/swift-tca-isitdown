//
//  SiteCheckFeature.swift
//  swift-tca-isitdown
//
//  Created by Dimas Prihady Setyawan on 07/10/26.
//

import ComposableArchitecture

@Reducer
struct SiteCheckFeature {
    @ObservableState
    // State
    struct State: Equatable {
        var urlString: String = "https://apple.com"
        var status: SiteStatus = .idle
    }
    
    // Action
    enum Action: Equatable {
        case urlStringChanged(String)
        case checkButtonTapped
        case checkResponseReceived(Int)
        case checkFailed(String)
    }
    
    // Reducer
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case let .urlStringChanged(newUrl):
                state.urlString = newUrl
                state.status = .idle
                return .none
            
            case .checkButtonTapped:
                state.status = .checking
                return .none
                
            case let .checkResponseReceived(code):
                state.status = .online(statusCode: code)
                return .none
                
            case let .checkFailed(message):
                state.status = .offline(message: message)
                return .none
            }
        }
    }
}
