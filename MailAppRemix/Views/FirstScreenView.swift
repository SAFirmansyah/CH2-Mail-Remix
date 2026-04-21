//
//  FirstScreenView.swift
//  MailAppRemix
//
//  Created by Utari Dyani Laksmi on 05/04/26.
//

import SwiftUI
import SwiftData

struct FirstScreenView: View {
    

    private var mails: [Mail] = [
        Mail(sender: "Hilman Fauzi", initial: "HF", subject: "Tanda tangan Surat",receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 19, hour: 13).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 21, hour: 13).date ?? Date(), recipient: "Alfonso Stanlin", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        Mail(sender: "Salsabila Aurellia", initial: "SA", subject: "Revisi TA",receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 19, hour: 21, minute: 11).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 20, hour: 21, minute: 11).date ?? Date(), recipient: "Alfonso Stanlin", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
    ]
    @State private var draftMail = Mail(
        sender: "",
        initial: "",
        subject: "",
        receiveDate: Date(),
        replyDate: Date(),
        recipient: "",
        content: "",
        ccbc: "",
        isRead: false
    )
    
    //storage
    @State private var selectedCategory: TimeCategory = .today
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Updated Just Now")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .foregroundColor(Color.gray)
                
                
                // scroll view for categories
                Categories(selectedCategory: $selectedCategory)
                
                
                // list of mails
                ScrollView {
                    LazyVStack(spacing: 0) {
                        Section {



                            ForEach(mails.filter{$0.category == selectedCategory}, id: \.id) { maile in
                                MailRow(mailz: maile)
                                    .padding(.vertical, 8)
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
