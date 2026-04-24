//
//  Mail.swift
//  MailAppRemix
//
//  Created by Satria Adi Firmansyah on 17/04/26.
//

import SwiftUI

extension Date {
    var hour: Int {
        Calendar.current.component(.hour, from: self)
    }
    
    var minute: Int {
        Calendar.current.component(.minute, from: self)
    }
    
    var totalMinutesSinceMidnight: Int {
            return (self.hour * 60) + self.minute
        }
}

struct Mail: Identifiable, Equatable{
    var id = UUID()
    //char
    var sender: String
    var initial: String{
        let targetName = sender.trimmingCharacters(in: .whitespaces).isEmpty ? recipient : sender
        let words = targetName.split(separator: " ")
        let initials = words.compactMap{$0.first?.uppercased()}
        
        return initials.prefix(2).joined()
    }
    var subject: String
    var receiveDate: Date
    var replyDate: Date
    var recipient: String
    var content: String
    var ccbc: String
    var isRead: Bool
    //func
    func openMail() {
        //TBD
    }
    // Formats date for emails received
    var recieveDateFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        formatter.doesRelativeDateFormatting = true
        return formatter.string(from: receiveDate)
    }
    // Countdown until demanded reply time
    var timeToReply: String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.day, .hour, .minute]
        formatter.unitsStyle = .abbreviated
        
        // Calculate the difference between now and the replyDate
        let result = formatter.string(from: Date.now, to: replyDate) ?? ""
        return result.hasPrefix("-") ? String(result.dropFirst()) : result
    }
    // Formatted reply date request to String
    var replyDateFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        formatter.doesRelativeDateFormatting = true
        return formatter.string(from: replyDate)
    }
    
    var category: TimeCategories {
        let calendar = Calendar.current
        
        // 1. Strip the exact time to strictly compare calendar dates
        let startOfToday = calendar.startOfDay(for: Date.now)
        let startOfReplyDate = calendar.startOfDay(for: replyDate)
        
        // 2. Calculate the difference in whole days
        let components = calendar.dateComponents([.day], from: startOfToday, to: startOfReplyDate)
        let dayDifference = components.day ?? 0
        
        // 3. Map the number of days to your enum
        switch dayDifference {
        case ..<0:
            // negative means it's already overdue)
            return .overdue
        case 0:
            return .today
        case 1:
            return .tomorrow
        case 2:
            return .twoDays
        case 3:
            return .threeDays
        default:
            // 3 days or anything further in the future caps at fiveDays
            return .moreThanThreeDays
        }
    }
}

