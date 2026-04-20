//
//  FirstScreenView.swift
//  MailAppRemix
//
//  Created by Utari Dyani Laksmi on 05/04/26.
//

import SwiftUI
import SwiftData

struct FirstScreenView: View {
    
    @State private var mails: [Mail] = [
        Mail(sender: "Hilman Fauzi", subject: "Tanda tangan Surat",date: Date(), recipient: "Alfonso Stanlin", initial: "HF", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: true),
        Mail(sender: "Salsabila Aurellia", subject: "Revisi TA",date: Date(), recipient: "Satria Adi", initial: "SA", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc: "", isRead: false),
        Mail(sender: "Hilman Fauzi", subject: "Revisi Proposal Innnovillage", date: Date(), recipient: "Alfonso Stanlin", initial: "HF", content:"🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc: "", isRead: false)
    ]
    @State private var draftMail = Mail(
        sender: "",
        subject: "",
        date: Date(),
        recipient: "",
        initial: "",
        content: "",
        ccbc: "",
        isRead: false
    )
    
    //storage
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Updated Just Now")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .foregroundColor(Color.gray)
                
                
                // scroll view for categories
                Categories()
                
                
                // list of mails
                ScrollView {
                    LazyVStack(spacing: 0) {
                        Section {
                            ForEach($mails, id: \.id) { $maile in
                                NavigationLink {
                                    MailDetail(mailz: $maile)
                                } label: { MailRow(mailz: $maile)
                                        .padding(.vertical, 8)
                                        .foregroundColor(Color.black)
                                }
                            }
                            
                        } //header: {
//                            Text("Older Messages")
//                                .font(.subheadline)
//                                .foregroundColor(.secondary)
//                                .frame(maxWidth: .infinity, alignment: .leading)
//                                .padding(.horizontal)
//                                .padding(.top, 8)
//                        }
                    }
                }
                
                
                
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .navigationTitle("Inbox")
            .toolbar {
                // top toolbar
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                    } label: {
                        Image(systemName: "sidebar.left")
                    }
                }
                
                // to separate the buttons, use toolbar spacer
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Select") {
                        //TBD
                    }
                }
                ToolbarSpacer(.fixed, placement: .topBarTrailing)
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        //TBD
                    } label: {
                        Image(systemName: "person.circle")
                    }
                }
                
                
                // bottom toolbar
                DefaultToolbarItem(kind: .search, placement: .bottomBar)
                ToolbarSpacer(.flexible, placement: .bottomBar)
                ToolbarItem(placement: .bottomBar) {
                    NavigationLink{
                        WriteMsg(mailw: $draftMail)
                    } label:{
                        Image(systemName:"square.and.pencil")
                    }
                }
            }
            .searchable(text: .constant(""), prompt: "Search" )
        }
    }
}


#Preview {
    FirstScreenView()
}
