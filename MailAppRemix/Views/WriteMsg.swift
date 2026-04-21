//
//  WriteMsg.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 17/04/26.
//

import SwiftUI
import SwiftData

struct WriteMsg: View {
    
    @Binding var mailw: Mail
    
    var body: some View {
        NavigationView {
            GeometryReader { proxy in
                Form {
                    TextField("To: ", text: .constant(mailw.recipient))
                    TextField("Cc/Bcc: ", text: .constant(mailw.ccbc))
                    TextField("Subject:", text: .constant(mailw.subject))
                    DatePicker(selection: .constant(mailw.replyDate)) {
                        Text("Reply by")
                    }
                    TextField("Content: ", text: .constant(mailw.content), axis: .vertical)
                        .frame(height: max(proxy.size.height / 2, 300), alignment: .topLeading)
                        .cornerRadius(10)
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .navigationTitle("New Message")
            .toolbar {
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
                ToolbarSpacer(.fixed, placement: .bottomBar)
                ToolbarItem(placement: .bottomBar) {
                    Button {
                    } label: {
                        Image(systemName: "paperplane")
                    }
                }
                ToolbarItem(placement: .bottomBar) {
                    Button {
                    } label: {
                        Image(systemName: "calendar")
                    }
                }
            }
        }
    }
}

#Preview {
    WriteMsg(
        mailw: .constant(
            Mail(
                sender: "",
                initial: "HF", subject: "Tanda tangan Surat",
                receiveDate: Date(), replyDate: Date(),
                recipient: "Hilman Fauzi",
                content: "Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.",
                ccbc: "",
                isRead: false
            )
        )
    )
}
