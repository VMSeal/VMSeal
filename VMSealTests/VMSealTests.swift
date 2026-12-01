//
//  +---------------------------------------------------------+
//  | Copyright (c) 2026 Axel H. Karlsson and contributors.   |
//  |                                                         |
//  | This file is licenced under the BSD 3-clause licence;   |
//  | see the LICENSE file in the project's source directory. |
//  +---------------------------------------------------------+
//
//  VMSealTests.swift
//  VMSeal
//
//  Created by Axel H. Karlsson on 2026-12-01.
//

import Testing
import Foundation
@testable import VMSeal

struct VMSealTests {
    struct UtilityTests {
        @Test func bytesFromHumanReadable() {
            #expect(
                ByteUnit.HumanReadable.from(
                    42_008,
                    in: .KiB
                ) == "41 KiB"
            )
            
            #expect(
                ByteUnit.HumanReadable.from(
                    193_843,
                    in: .MiB
                ) == "0 MiB"
            )
            
            #expect(
                ByteUnit.HumanReadable.from(
                    1_073_741_824,
                    in: .GiB
                ) == "1 GiB"
            )
        }
        
        @Test func diskUtilTruncate() throws {
            let tmpDisk = FileManager.default.temporaryDirectory
                .appendingPathComponent(UUID().uuidString)
            
            let expectedSize: Double = 1234 // bytes
            let expectedSizeAsUInt64 = UInt64(exactly: expectedSize.rounded())
           
            // -- ACTUAL TEST --
            try DiskUtil.truncate(at: tmpDisk, size: expectedSize)
            // -----------------
            
            let attributes = try FileManager.default.attributesOfItem(atPath: tmpDisk.path())
            let fileSize = attributes[FileAttributeKey.size] as! UInt64
            
            #expect(fileSize == expectedSizeAsUInt64)
            
            try? FileManager.default.removeItem(at: tmpDisk)
        }
        
        @Test func json() throws {
            struct ExampleJSON: Codable {
                let name: String
                let age: Int
            }
            
            let example = ExampleJSON(name: "Foo Bar", age: 42)
            
            let encoded = try JSON.encode(from: example)
            let _: ExampleJSON = try JSON.decode(from: encoded)
        }
        
        @Test func sha256sum() throws {
            let input = "hello world"
            let expectedDigest = "b94d27b9934d3e08a52e52d7da7dabfac484efe37a5380ee9088f7ace2efcde9"
            
            #expect(SHA256Sum(from: input).digest == expectedDigest)
        }
    }
    
    struct ExtensionsTests {
        struct DoubleTests {
            @Test func byteUnitConversions() {
                #expect(Double(42).KiB == 43_008)
                #expect(Double(42).MiB == 44_040_192)
                #expect(Double(42).GiB == 45_097_156_608)
            }
            
            @Test func asInt() {
                #expect(Double(1.42).asInt == 1)
            }
        }
    }
}

extension VMSealTests {
    @MainActor
    struct VMTests {
        @Test func initialiser() async throws {
            
            let expectedDiskSizeInBytes = 1.GiB
            let expectedMemoryInBytes = 1.GiB
            let expectedCPUCount = 1
            let expectedName = "A VM for testing purposes"
            
            let configuration = VM.Configuration(
                diskSizeInBytes: expectedDiskSizeInBytes,
                memoryInBytes: expectedMemoryInBytes,
                vCPUs: expectedCPUCount,
                name: expectedName
            )
            
            let vm = VM(config: configuration)
            
            #expect(vm.config.diskSizeInBytes == expectedDiskSizeInBytes)
            #expect(vm.config.memoryInBytes == expectedMemoryInBytes)
            #expect(vm.config.vCPUs == expectedCPUCount)
            #expect(vm.config.name == expectedName)
            
            // This is to rule out certain regressions in the coordination logic
            // when running a VM which coordinates with the guest.
            #expect(vm.config.isFirstBoot == true)
        }
    }
}
