//
//  SwiftUIView2.swift
//  ContactList
//
//  Created by Javier Fransiscus on 20/4/26.
//

import SwiftUI

struct ContactModel: Hashable, Identifiable {
    var id = UUID()
    var firstName: String
    var secondName: String
}

var darma: ContactModel = ContactModel(firstName: "Darma", secondName: "Par")
var richard = ContactModel(firstName: "Richard", secondName: "Cha Rizard")
var richard2 = ContactModel(firstName: "Richard2", secondName: "Snorlax")

struct SwiftUIView2: View {
    @State var contactList = [darma, richard, richard2]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach($contactList) { $x in
                    NavigationLink {
                        DetailView2(contactModel: $x)
                    } label: {
                        Text(x.firstName)
                    }
                }
            }
            
            NavigationLink {
                FormView(contactList: $contactList)
            } label: {
                Text("Create New Contact")
            }

        }
    }
}

#Preview {
    SwiftUIView2()
}

struct DetailView2: View {
    @Binding var contactModel: ContactModel
    var body: some View {
//        Text(isOn ? contactModel.firstName : "bro")
        Text(contactModel.firstName)
        Text(contactModel.secondName)
  
        
        
    }
}

struct FormView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var contactList: [ContactModel]
    @State var temporaryFirstName = ""
    @State var temporarySecondName = ""
    var body: some View {
        Text("Form View")
        TextField("First Name", text: $temporaryFirstName)
        TextField("Second Name", text: $temporarySecondName)
        Button("save") {
            contactList.append(ContactModel(firstName: temporaryFirstName, secondName: temporarySecondName))
            dismiss()
        }
    }
}
