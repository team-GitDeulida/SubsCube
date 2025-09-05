//
//  RootViewSwitcher.swift
//  SubsCube
//
//  Created by 김동현 on 9/5/25.
//

import SwiftUI

struct RootViewSwitcher: View {
    
    @State private var isReady = false
    @AppStorage("firstLaunch") private var firstLaunch: Bool = true
    
    enum RootScene {
        case launch
        case onboarding
        case home
    }
    
    private var rootScene: RootScene {
        if !isReady { .launch }
        else { firstLaunch ? .onboarding : .home }
    }
    
    var body: some View {
        Group {
            switch rootScene {
            case .launch:
                LaunchView()
                    .task {
                        await DIContainer.config()
                        try? await Task.sleep(for: .seconds(1))
                        await MainActor.run { self.isReady = true }
                    }
            case .onboarding:
                OnboadringView()
            case .home:
                HomeView()
            }
        }
        .animation(.linear(duration: 0.3), value: rootScene)
    }
}

