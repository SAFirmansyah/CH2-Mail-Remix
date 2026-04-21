//
//  Sidebar.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 17/04/26.
//

import SwiftUI

import SwiftUI

struct ModularSidebarView: View {
    let menuItems = [
        ("Inbox", "tray.fill", 2),
        ("Flagged", "flag.fill", 0),
        ("VIP", "star.fill", 0),
        ("Sent", "paperplane.fill", 0),
        ("Scheduled", "clock.fill", 0),
        ("Drafts", "doc.text.fill", 2),
        ("Trash", "trash.fill", 0)
    ]
    
    @Binding var isVisible: Bool
        
    @Binding var sentMail: [Mail]
    
    var body: some View {
        VStack {
            HStack {
                Text("Mail")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                Spacer()
                Button(action: {
                    withAnimation { isVisible = false }
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.gray)
                        .font(.title2)
                }
            }
            .padding()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    
                    ForEach(menuItems, id: \.0) { name, icon, count in
                        NavigationLink{
                            Group{
                                switch name {
                                case "Sent":
                                    SentMsg(sentMail: $sentMail)
                                default:
                                    Text("\(name) is just a Gimmick Button\n The only functional one is Sent")
                                }
                            }
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: icon)
                                    .font(.system(size: 20))
                                    .foregroundStyle(.blue)
                                Text(name)
                                Spacer()
                                if count > 0 {
                                    Text("\(count)")
                                        .foregroundStyle(.secondary)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color(.systemGray6))
                                        .cornerRadius(10)
                                }
                            }
                            .padding(.vertical, 8)
                            .contentShape(Rectangle())
                        }
                        .simultaneousGesture(TapGesture().onEnded {
                            withAnimation { isVisible = false }
                        })
                        .buttonStyle(.plain)
                    }
                    
                }
                .padding()
            }
        }
        .frame(width: 280)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.15), radius: 10, x: 5, y: 5)
    }
}
