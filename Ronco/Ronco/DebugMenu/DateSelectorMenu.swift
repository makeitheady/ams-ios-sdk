//
//  DateSelectorMenu.swift
//  Pods-Ronco_Example
//
//  Created by Jonathan Samudio on 11/7/17.
//

import Yoshi

/// A date selector menu item to be displayed in Yoshi.
public final class DateSelectorMenu: YoshiDateSelectorMenu {
    
    public var title: String
    public var subtitle: String?
    public var selectedDate: Date
    public var didUpdateDate: (_ dateSelected: Date) -> Void
    
    init(title: String,
         subtitle: String? = nil,
         selectedDate: Date = Date(),
         didUpdateDate: @escaping (Date) -> Void) {
        self.title = title
        self.subtitle = subtitle
        self.selectedDate = selectedDate
        self.didUpdateDate = didUpdateDate
    }
}
