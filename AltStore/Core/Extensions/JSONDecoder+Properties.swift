//
//  JSONDecoder+Properties.swift
//  Harmony
//
//  Created by Riley Testut on 10/3/18.
//  Copyright © 2018 Riley Testut. All rights reserved.
//

import Foundation
import CoreData

public extension CodingUserInfoKey
{
    static let managedObjectContext = CodingUserInfoKey(rawValue: "managedObjectContext")!
    static let sourceURL = CodingUserInfoKey(rawValue: "sourceURL")!
}

public extension Foundation.JSONDecoder
{
    var managedObjectContext: NSManagedObjectContext? {
        get { self.userInfo[.managedObjectContext] as? NSManagedObjectContext }
        set { self.userInfo[.managedObjectContext] = newValue }
    }

    var sourceURL: URL? {
        get { self.userInfo[.sourceURL] as? URL }
        set { self.userInfo[.sourceURL] = newValue }
    }
}

public extension Decoder
{
    var managedObjectContext: NSManagedObjectContext? { self.userInfo[.managedObjectContext] as? NSManagedObjectContext }
    var sourceURL: URL? { self.userInfo[.sourceURL] as? URL }
}
