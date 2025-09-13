//
//  ListView.swift
//  ToDo
//
//  Created by Goran Saric on 11.09.25.
//

import SwiftUI

struct ListView: View {
    
    @EnvironmentObject var viewModel: ListViewModel
    
        var body: some View {
        NavigationStack {
            ZStack{
                Color.secondary.opacity(0.1)
                    .ignoresSafeArea(.all)
                
                
                if viewModel.items.isEmpty{
                    ContentUnavailableView("No items to show", systemImage: "clipboard", description: Text("Add your first item"))
                } else {
                    List{
                        ForEach(viewModel.items){ item in
                            ListRowView(item: item)
                                .onTapGesture{
                                    withAnimation(.linear){
                                        viewModel.updateItem(item: item)
                                        
                                    }
                                }
                                .listRowBackground(Color.clear)
                            
                        }
                        
                        .onDelete(perform: viewModel.deleteItem)
                        .onMove(perform: viewModel.moveItem)
                    }
                    .listStyle(PlainListStyle())
                    .scrollContentBackground(.hidden)
                    
                    
                }
                
            }
            .navigationTitle(Text("My To Do List 📝"))
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    NavigationLink("Add", destination: AddView())
                }
                ToolbarItem(placement: .topBarLeading){
                    EditButton()
                    
                }
            }
        }
    }
    
}

#Preview {
   
        ListView()
    .environmentObject(ListViewModel())
        
    
    
}


