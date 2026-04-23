//
//  WriteTest.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 21/04/26.
//

import SwiftUI

struct SentMsg: View {
    @Binding var sentMail: [Mail]
    @Binding var draftMail: [Mail]
    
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
                            ForEach($sentMail, id: \.id) { $mailS in
                                NavigationLink {
                                    SentDetail(mailS: $mailS)
                                } label: {
                                    SentRow(mailS: mailS)
                                        .padding(.vertical, 8)
                                        .foregroundColor(.black)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .navigationTitle("Sent")
            .toolbar {
                // top toolbar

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
        }
    }
}

#Preview {
    PreviewSentMsg()
}
private struct PreviewSentMsg: View {
    @State private var sentMail: [Mail] = []
    @State private var draftMail: [Mail] = []

    var body: some View {
        SentMsg(sentMail: $sentMail, draftMail: $draftMail)
    }
}

