////
////  MailDetail.swift
////  MailAppRemix
////
////  Created by Kadek Belvanatha Gargita Satwikananda on 20/04/26.
////
//
//import SwiftUI
//
//struct MailDetail: View {
//    @Binding var mailz: Mail
//    
//    var body: some View {
//        Text("Your Mail has been read")
//            .onAppear {
//                mailz.isRead = true
//            }
//    }
//}
//
//#Preview {
//    MailDetail(
//        mailz : .constant(
//            Mail(sender: "SPPG", subject: "Motor Trail Listrik", date: Date(), recipient: "PN", initial: "SP", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc: "", isRead: false)
//        )
//    )
//}
