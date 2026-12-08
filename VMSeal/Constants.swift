//
//  +---------------------------------------------------------+
//  | Copyright (c) 2026 Axel H. Karlsson and contributors.   |
//  |                                                         |
//  | This file is licenced under the BSD 3-clause licence;   |
//  | see the LICENSE file in the project's source directory. |
//  +---------------------------------------------------------+
//
//  Constants.swift
//  VMSeal
//
//  Created by Axel H. Karlsson on 2026-11-21.
//

import Foundation

enum Sheet: String, Identifiable {
    case newVM
    case editVM
    case installer
    
    var id: String {
        self.rawValue
    }
}

enum Constant {
    static var source: Installer.Source = Installer.Source(
        iso: URL(string: "https://images.vmseal.org/vmseal.iso")!,
        checksum: SHA256Sum("8849bec4eb06da58ce9320641fe0c6870a396ee434b44e6bfda76d215d8f9789"),
        filename: "vmseal.iso"
    )
}
