//
//  ToDoApp.swift
//  ToDo
//
//  Created by Goran Saric on 11.09.25.
//

import SwiftUI

@main
struct ToDoApp: App {
    
    @State var listViewModel: ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                ListView()
            }
            .environment(listViewModel)
        }
    }
}
