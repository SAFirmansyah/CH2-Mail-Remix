//
//  DraftsView.swift
//  MailAppRemix
//
//  Created by Kadek Belvanatha Gargita Satwikananda on 23/04/26.
//

import SwiftUI

struct DraftsView: View {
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
                            ForEach(Array(draftMail.enumerated()), id: \.element.id) { draftIndex, mail in
                                NavigationLink {
                                    WriteMsg(
                                        sentMail: $sentMail,
                                        draftMail: $draftMail,
                                        editingDraft: mail,
                                        index: draftIndex
                                    )
                                } label: {
                                    DraftRow(mailS: mail)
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
            .navigationTitle("Drafts")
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
    PreviewDraftsView()
}
private struct PreviewDraftsView: View {
    @State private var sentMail: [Mail] = []
    @State private var draftMail: [Mail] = []

    var body: some View {
        DraftsView(sentMail: $sentMail, draftMail: $draftMail)
    }
}

