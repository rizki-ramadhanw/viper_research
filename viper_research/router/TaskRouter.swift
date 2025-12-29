//
//  TaskRouter.swift
//  viper_research
//
//  Created by Rizki Ramadhan Wira Saputra on 02/12/25.
//

import Foundation
import SwiftUI
import Combine

class TaskRouter {
    static func createModule() -> some View {
        let presenter = TaskPresenter()
        let interactor = TaskInteractor()
        let router = TaskRouter()
        let view = MainPage(presenter: presenter)
        
        presenter.interactor = interactor
        presenter.router = router
        interactor.output = presenter
        
        return view
    }
}
