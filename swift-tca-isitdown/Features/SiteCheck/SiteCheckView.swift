//
//  SiteCheckView.swift
//  swift-tca-isitdown
//
//  Created by Dimas Prihady Setyawan on 07/10/26.
//

import SwiftUI
import ComposableArchitecture

struct SiteCheckView: View {
    @Bindable var store: StoreOf<SiteCheckFeature>
    
    var body: some View {
        VStack(spacing:20){
            // 1. Two-way bound text field
            TextField("Enter a website URL",text: $store.urlString.sending(\.urlStringChanged))
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            
            
            // 2. Dynamic Status Display
            switch store.status{
            case .idle:
                Text("Ready to check").foregroundStyle(.secondary)
            
            case .checking:
                ProgressView("Checking Availability")
            
            case let .online(code):
                Label("Online (HTTP \(code))", systemImage: "checkmark.circle.fill")
                          .foregroundStyle(.green)
                
            case let .offline(errorMsg):
                Label("Offline: \(errorMsg)", systemImage: "xmark.circle.fill")
                          .foregroundStyle(.red)
            }
            
            Button("Check Now"){
                store.send(.checkButtonTapped)
            }.buttonStyle(.borderedProminent)
                .disabled(store.status == .checking)
            
        }
        .padding()
    }
}

#Preview {
    SiteCheckView(
        store: Store(initialState: SiteCheckFeature.State()) {
            SiteCheckFeature()
        }
    )
}
