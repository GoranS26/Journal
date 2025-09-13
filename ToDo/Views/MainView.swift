//
//  DashboardView.swift
//  ToDo
//
//  Created by Goran Saric on 13.09.25.
//

import SwiftUI

struct MainView: View {
    
    @EnvironmentObject var viewModel: ListViewModel
    
    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "house") {
                NavigationStack{
                    DashboardView()
                }
            }
            Tab("List", systemImage: "checklist"){
                NavigationStack {
                    ListView()
                }
            }
            Tab("Notes", systemImage: "note.text"){
                    NavigationStack   {
                        NotesView()
                }
            }
            Tab("Settings", systemImage: "gear"){
                NavigationStack{
                    SettingsView()
                }
            }
            
        }
        .tint(.black)
    }
}

#Preview {
    MainView()
        .environmentObject(ListViewModel())
}
