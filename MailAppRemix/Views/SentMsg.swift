//
//  WriteTest.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 21/04/26.
//

import SwiftUI

struct SentMsg: View {
    @Binding var sentMail: [Mail]
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Updated Just Now")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .foregroundColor(Color.gray)
                
                
                // list of mails
                ScrollView {
                    LazyVStack(spacing: 0) {
                        Section {
                            ForEach(sentMail, id: \.id) { mailS in
                                SentRow(mailS: mailS)
                                    .padding(.vertical, 8)
                            }
                        }
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .navigationTitle("Sent")
            .toolbar {
                // top toolbar
//                ToolbarItem(placement: .topBarLeading) {
//                    Button {
//                    } label: {
//                        Image(systemName: "sidebar.left")
//                    }
//                }
                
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
                        WriteMsg(sentMail: $sentMail)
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
    PreviewSentMsg()
}
private struct PreviewSentMsg: View {
    @State private var sentMail: [Mail] = []

    var body: some View {
        SentMsg(sentMail: $sentMail)
    }
}

