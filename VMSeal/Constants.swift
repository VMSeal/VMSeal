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

struct ActionState {
    var active: Bool
    var target: VM?
}

enum Constant {
    static var source: Installer.Source = Installer.Source(
        iso: URL(string: "https://images.vmseal.org/vmseal.iso")!,
        checksum: SHA256Sum("aa02f9c65b8ce5fdc8d389b425b29ef8324550c42fae1e071e8e4c8e09b1307b"),
        filename: "vmseal.iso"
    )
}
