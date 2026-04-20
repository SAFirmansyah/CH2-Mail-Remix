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
                    TextEditor(text: .constant(mailw.content))
                        .frame(height: max(proxy.size.height / 2, 300))
                        .cornerRadius(10)
                    Spacer()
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
            }
        }
    }
}

#Preview {
    WriteMsg(
        mailw: .constant(
            Mail(
                sender: "",
                subject: "Tanda tangan Surat",
                date: Date(),
                recipient: "Hilman Fauzi",
                initial: "HF",
                content: "Selamat pagi pak Hilman, 🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.",
                ccbc: "",
                isRead: false
            )
        )
    )
}
