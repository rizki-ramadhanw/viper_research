//
//  viper_researchApp.swift
//  viper_research
//
//  Created by Rizki Ramadhan Wira Saputra on 02/12/25.
//

import SwiftUI

var appLaunchStartTime : CFAbsoluteTime = 0

@main
struct viper_researchApp: App {
    
    init() {
        appLaunchStartTime = CFAbsoluteTimeGetCurrent()
    }
    
    var body: some Scene {
        WindowGroup {
            TaskRouter.createModule()
        }
    }
}
