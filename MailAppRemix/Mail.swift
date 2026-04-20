//
//  Mail.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 17/04/26.
//

import SwiftUI

struct Mail{
    var id = UUID()
    //char
    var sender: String
    var initial: String
    var subject: String
    var date: Date
    var recipient: String
    var content: String
    var ccbc: String
    var isRead: Bool
    
    init(sender: String, subject: String, date: Date, recipient: String, initial: String, content: String, ccbc: String, isRead: Bool) {
        self.sender = sender
        self.initial = initial
        self.subject = subject
        self.date = date
        self.recipient = recipient
        self.content = content
        self.ccbc = ccbc
        self.isRead = isRead
    }
    //func
    func openMail() {
        //TBD
    }
}
