//
//  CAAutoCompleteObject
//  Chandan_Controls
//
//  Created by Singh, Chandan F. on 16/05/16.
//  Copyright © 2016 Chandan SIngh. All rights reserved.
//

import Foundation

public struct CAAutoCompleteObject: Identifiable {
    public let id: Int
    public var objName: String
    public var objID: Int
    public var isSelectable: Bool
    public var isDefaultSelected: Bool

    public init(objName: String, objID: Int) {
        self.objName = objName
        self.objID = objID
        self.id = objID
        self.isSelectable = true
        self.isDefaultSelected = false
    }
}
