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
    
    var editingIndex: Int?
    
    @Binding var sentMail: [Mail]
    @Binding var draftMail: [Mail]
    
    @State var isSent: Bool = false
    @State private var mailw = Mail(
        sender: "", subject: "", receiveDate: Date(), replyDate: Date(),
            recipient: "", content: "", ccbc: "", isRead: false
        )
    
    // Custom init to handle both "New" and "Edit Draft"
        init(sentMail: Binding<[Mail]>, draftMail: Binding<[Mail]>, editingDraft: Mail? = nil, index: Int? = nil) {
            self._sentMail = sentMail
            self._draftMail = draftMail
            self.editingIndex = index
            
            // If a draft is passed, use it. Otherwise, create a blank one.
            if let draft = editingDraft {
                _mailw = State(initialValue: draft)
            } else {
                _mailw = State(initialValue: Mail(
                    sender: "", subject: "", receiveDate: Date(), replyDate: Date(),
                    recipient: "", content: "", ccbc: "", isRead: false
                ))
            }
        }
    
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
        .navigationTitle(editingIndex == nil ? "New Message" : "Edit Draft")
        .onDisappear{
            saveOrUpdateDraft()
        }
        .toolbar(content: {
            // to separate the buttons, use toolbar spacer
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    isSent = true
                    if let index = editingIndex {
                        draftMail.remove(at: index)
                    }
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
    
    func saveOrUpdateDraft() {
        guard !isSent else { return }
        
        let isNotEmpty = !mailw.recipient.isEmpty || !mailw.subject.isEmpty || mailw.content != ""
        
        if isNotEmpty {
            if let index = editingIndex {
                draftMail[index] = mailw
            } else {
                draftMail.append(mailw)
            }
        }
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
        ]),
        draftMail: .constant([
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
