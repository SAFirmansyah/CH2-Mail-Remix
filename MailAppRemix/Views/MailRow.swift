//
//  MailRow.swift
//  MailAppRemix
//
//  Created by Utari Dyani Laksmi on 05/04/26.
//

import SwiftUI

struct MailRow: View {
    
    var mailz: Mail
    
    var body: some View {
        VStack(spacing: 8) {
            HStack (spacing: 12) {
                if mailz.isRead == false {
                    Circle()
                        .foregroundStyle(Color.blue)
                        .frame(width: 8)
                } else {
                    Circle()
                        .foregroundStyle(Color.clear)
                        .frame(width: 8)
                }
                
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Text(mailz.initial)
                            .foregroundColor(.white)
                            .font(.subheadline)
                            .fontWeight(.bold)
                    )
                
                VStack (alignment: .leading) {
                    
                    HStack {
                        Text(mailz.sender)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        Text(mailz.timeToReply)
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        Spacer()
                        
                        HStack
                        {
                            Text(mailz.recieveDateFormatted)
                                .lineLimit(1)
                            Image(systemName: "chevron.right.circle")
                        }
                        .foregroundColor(.gray)
                        .font(.caption)
                    }
                    
                    
                    Text(mailz.subject)
                        .lineLimit(1)
                        .font(.subheadline)
                        .foregroundColor(.black)
                        .fontWeight(.medium)
                    
                    Text (mailz.content)
                        .lineLimit(2)
                        .font(.caption)
                        .foregroundColor(.gray)
                        .fontWeight(.light)
                }
            }
            .padding(.horizontal)
            
            Divider()
                .frame(width: 280)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 15)
        }
    }
}


#Preview {
    MailRow(
        mailz :
            Mail(sender: "SPPG", subject: "Motor Trail Listrik", receiveDate: Date(), replyDate: Date(), recipient: "PN", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc: "", isRead: false)
        )
}
