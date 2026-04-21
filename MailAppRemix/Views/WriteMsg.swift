//
//  WriteMsg.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 17/04/26.
//

import SwiftUI
import SwiftData

struct WriteMsg: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var sentMail: [Mail]
    
    @State private var mailw = Mail(
        sender: "", subject: "", receiveDate: Date(), replyDate: Date(),
            recipient: "", content: "", ccbc: "", isRead: false
        )
    
    var body: some View {
        Form {
            Section (){
                TextField("To: ", text: $mailw.recipient)
                TextField("Cc/Bcc: ", text: $mailw.ccbc)
                TextField("Subject:", text: $mailw.subject)
                DatePicker(selection: $mailw.replyDate, displayedComponents: [.date]) {
                    Text("Reply by")
                }
            }
            Section(header: Text("Content")){
                TextEditor(text: $mailw.content)
                    .frame(height: 300, alignment: .topLeading)
                    .cornerRadius(10)
            }
        }
        
        .frame(maxHeight: .infinity, alignment: .top)
        .navigationTitle("New Message")
        .toolbar(content: {
            // to separate the buttons, use toolbar spacer
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    sentMail.append(mailw)
                    dismiss()
                } label:{
                    Image(systemName: "paperplane")
                }
            }
            
            // bottom toolbar
            ToolbarItem(placement: .bottomBar) {
                Button {
                } label: {
                    Image(systemName: "textformat")
                }
            }
            ToolbarItem(placement: .bottomBar) {
                Button {
                } label: {
                    Image(systemName: "paperclip")
                }
            }
            ToolbarItem(placement: .bottomBar) {
                Button {
                } label: {
                    Image(systemName: "arrow.up.document")
                }
            }
            ToolbarItem(placement: .bottomBar) {
                Button {
                } label: {
                    Image(systemName: "photo.badge.plus")
                }
            }
        })
    }
}

#Preview {
    WriteMsg(
        sentMail: .constant([
            Mail(
                sender: "",
                subject: "Tanda tangan Surat",
                receiveDate: Date(), replyDate: Date(),
                recipient: "Hilman Fauzi",
                content: "Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.",
                ccbc: "",
                isRead: false
            )
        ])
    )
}
