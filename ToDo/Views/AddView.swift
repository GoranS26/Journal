//
//  AddView.swift
//  ToDo
//
//  Created by Goran Saric on 11.09.25.
//

import SwiftUI

struct AddView: View {
    
   
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var listViewModel: ListViewModel
    @State var alerTitle: String = ""
    @State var showAlert: Bool = false
    @State var textFieldString: String = ""
    
    var body: some View {
        NavigationStack {
            ScrollView{
                VStack {
                    TextField("Type something here...", text: $textFieldString)
                        .textFieldModifier()
                    
                    Button {
                        saveButtonPressed()
                    } label: {
                        Text("Save".uppercased())
                            .buttonStyleModifier()
                    }
                    
                }
                .padding(15)
            }
            .navigationTitle(Text("Add an Item ✏"))
            .alert(isPresented: $showAlert, content: getAlert)
        }
    }
    func saveButtonPressed(){
        if textLenght() {
            listViewModel.addItem(title: textFieldString)
            dismiss()
        }
    }
    
    func textLenght() -> Bool {
        if textFieldString.isEmpty || textFieldString.count < 3 {
            alerTitle = "Please enter a text with more than 3 characters!😏"
            showAlert.toggle()
            return false
        }
        return true
    }
    
    func getAlert() -> Alert {
        return Alert(title: Text(alerTitle))
    }
}

#Preview {
        AddView()
    .environmentObject(ListViewModel())
  
}



struct TextFieldModifier: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .padding(.horizontal)
            .frame(height: 50)
            .background(Color.secondary.opacity(0.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}


extension View {
    
    func textFieldModifier() -> some View {
        modifier(TextFieldModifier())
    }
    
}

struct ButtonStyleModifier: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.white)
            .font(.headline)
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}


extension View {
    
    func buttonStyleModifier() -> some View {
        modifier(ButtonStyleModifier())
    }
    
}
