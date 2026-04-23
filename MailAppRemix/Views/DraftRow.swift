//
//  DraftRow.swift
//  MailAppRemix
//
//  Created by Kadek Belvanatha Gargita Satwikananda on 23/04/26.
//

import SwiftUI

struct DraftRow: View {
    
    var mailS: Mail
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack (spacing: 12) {
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Text(mailS.initial)
                            .foregroundColor(.white)
                            .font(.subheadline)
                            .fontWeight(.bold)
                    )
                
                VStack (alignment: .leading) {
                    
                    HStack {
                        Text(mailS.recipient)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        
                        Spacer()
                        
                        HStack
                        {
                            Text("(draft)")
                                .foregroundColor(.red)
                            Image(systemName: "chevron.right.circle")
                        }
                        .foregroundColor(.gray)
                        .font(.caption)
                    }
                    
                    
                    Text(mailS.subject)
                        .lineLimit(1)
                        .font(.subheadline)
                        .foregroundColor(.black)
                        .fontWeight(.medium)
                    
                    Text (mailS.content)
                        .lineLimit(2)
                        .font(.caption)
                        .foregroundColor(.gray)
                        .fontWeight(.light)
                }
                
            }
            .padding(.horizontal)
            Divider()
                .frame(width: 300)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 15)
        }
    }
}


#Preview {
    DraftRow(
        mailS :
            Mail(sender: "SPPG", subject: "Motor Trail Listrik", receiveDate: Date(), replyDate: Date(), recipient: "MBG", content: "🇯🇵Japan is turning footsteps into electricity! Using piezoelectric tiles, every step you take generates a small amount of energy. Millions of steps together can power LED lights and displays in busy places like Shibuya Station. A brilliant way to create a sustainable and smart city.", ccbc: "", isRead: false)
    )
}
