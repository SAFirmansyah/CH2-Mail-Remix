//
//  MailDetail.swift
//  MailAppRemix
//
//  Created by Kadek Belvanatha Gargita Satwikananda on 20/04/26.
//

import SwiftUI

struct MailDetail: View {
    @Binding var mailz: Mail
    
    var body: some View {
        let difference = mailz.replyDate.timeIntervalSince(.now)
        
        var replyColor: Color {
            return difference.isLess(than: 3600) ? .red : .secondary
        }
        
        var replyWeight: Font.Weight {
            return difference.isLess(than: 3600) ? .bold: .regular
        }
        
        VStack (alignment: .leading) {
            HStack (alignment: .top) {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Text(mailz.initial)
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                            .font(.subheadline)
                    )
                VStack (alignment: .leading){
                    Text(mailz.sender)
                        .fontWeight(.semibold)
                        .lineLimit(1)
                        .padding(.bottom, 5)
                    if (difference > 0) {
                        Text(mailz.timeToReply)
                            .fontWeight(replyWeight)
                            .foregroundColor(replyColor)
                    } else {
                        Text("Late by \(mailz.timeToReply)")
                            .fontWeight(replyWeight)
                            .foregroundColor(replyColor)
                    }
                }
                
                Spacer()
                
                Text(mailz.recieveDateFormatted)
                    .lineLimit(1)
                
                    .foregroundColor(.gray)
                    .font(.caption)
            }
            .padding(.horizontal, 20)
            Divider()
                .frame(width: 370)
                .padding(.bottom, 15)
                .padding (.leading, 15)
            
            Text(mailz.subject)
                .font (.title2)
                .fontWeight(.semibold)
                .padding(.horizontal,20)
                .padding(.bottom, 10)
            
            Text(mailz.content)
                .onAppear {
                    mailz.isRead = true
                }
                .padding(.horizontal,20)
            Spacer()
        }
        .padding(.top, 20)
    }
}

#Preview {
    MailDetail(
        mailz : .constant(
            Mail(sender: "SPPG", subject: "Motor Trail Listrik", receiveDate: Date(), replyDate: Date(), recipient: "PN", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc: "", isRead: false)
        )
    )
}
