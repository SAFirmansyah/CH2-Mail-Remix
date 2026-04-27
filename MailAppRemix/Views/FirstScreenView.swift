//
//  FirstScreenView.swift
//  MailAppRemix
//
//  Created by Utari Dyani Laksmi on 05/04/26.
//

import SwiftUI

struct FirstScreenView: View {
    
    @State private var mails: [Mail] = [
        Mail(sender: "Salsabila Aurellia", subject: "Revisi TA", receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 20, hour: 21, minute: 11).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 21, hour: 21, minute: 11).date ?? Date(), recipient: "Alfonso Stanlin", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        Mail(sender: "Hans Alexander", subject: "Here's my formula to complete the Unified Field Theory", receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 20, hour: 21, minute: 11).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 24, hour: 21, minute: 11).date ?? Date(), recipient: "Albert Einstein", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        Mail(sender: "Albert Einstein", subject: "Your formula has been approved",receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 19).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 25, hour: 10).date ?? Date(), recipient: "Hans Alexander", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        Mail(sender: "Max Planck", subject: "Your formula has been approved", receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 19).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 26, hour: 10).date ?? Date(), recipient: "Hans Alexander", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        Mail(sender: "Belvanatha Gargita", subject: "Tanda tangan Surat", receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 19).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 27, hour: 11, minute: 30).date ?? Date(), recipient: "Alfonso Stanlin", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        Mail(sender: "Satria Adi Firmansyah", subject: "Tanda tangan Surat", receiveDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 19).date ?? Date(), replyDate: DateComponents(calendar: .current, timeZone: TimeZone(secondsFromGMT: 28800), year: 2026, month: 4, day: 27, hour: 11, minute: 25).date ?? Date(), recipient: "Alfonso Stanlin", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc:"", isRead: false),
        
    ]
    
    //storage
    @State private var selectedCategory: TimeCategories = .today
    @State var sentMail: [Mail] = []
    @State var draftMail: [Mail] = []
    @State private var isShowingSidebar: Bool = false
    
    var unreadCount: Int{
        mails.filter{$0.isRead == false}.count
    }
    
    var draftCount: Int{
        draftMail.count
    }
    
    var body: some View {
        
        NavigationStack {
            ZStack(alignment: .topLeading) {
                VStack(alignment: .leading) {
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
                                ForEach($mails, id: \.id) { $maile in
                                    if maile.category == selectedCategory {
                                        NavigationLink {
                                            MailDetail(mailz: $maile)
                                        } label: {
                                            MailRow(mailz: maile)
                                                .padding(.vertical, 8)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                    }
                    .onAppear {
                        mails.sort { $0.replyDate.totalMinutesSinceMidnight < $1.replyDate.totalMinutesSinceMidnight }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(maxHeight: .infinity, alignment: .top)
                .navigationTitle("Inbox")
                .toolbar {
                    
                    // top toolbar
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                                isShowingSidebar.toggle()
                            }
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
                            WriteMsg(sentMail: $sentMail, draftMail: $draftMail)
                        } label:{
                            Image(systemName:"square.and.pencil")
                        }
                    }
                }
                .searchable(text: .constant(""), prompt: "Search" )
                
                if isShowingSidebar {
                    Color.black.opacity(0.1)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation { isShowingSidebar = false }
                        }
                        .zIndex(0.5)
                }
                //sidebar logic
                if isShowingSidebar {
                    ModularSidebarView(unreadCount: unreadCount, draftCount: draftCount, isVisible: $isShowingSidebar, sentMail: $sentMail, draftMail: $draftMail)
                        .transition(.move(edge: .leading))
                        .zIndex(1)
                        .ignoresSafeArea(edges: .bottom)
                }
            }
        }
    }
}

#Preview {
    FirstScreenView()
}
