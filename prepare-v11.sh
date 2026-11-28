#!/bin/bash
set -e
mkdir -p DynamicNotch.xcodeproj
cat > DynamicNotch.xcodeproj/project.pbxproj <<'PROJECT_V3'
// !$*UTF8*$!
{
	archiveVersion = 1;
	classes = {
	};
	objectVersion = 56;
	objects = {

/* Begin PBXBuildFile section */
		A1000001 /* DynamicNotch.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000001; };
		A1000002 /* CoreServices.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000002; };
		A1000003 /* DynamicNotchLogger.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000003; };
		A1000004 /* PersistenceManager.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000004; };
		A1000005 /* DeviceIdentifier.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000005; };
		A1000006 /* NotchStateMachine.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000006; };
		A1000007 /* NotchGeometry.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000007; };
		A1000008 /* EventRouter.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000008; };
		A1000009 /* NotchWindow.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000009; };
		A1000010 /* NotchViewController.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000010; };
		A1000011 /* DynamicNotchTests.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000011; };
		A1000012 /* main.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000012; };
		A1000013 /* AppDelegate.swift in Sources */ = {isa = PBXBuildFile; fileRef = A2000013; };
/* End PBXBuildFile section */

/* Begin PBXFileReference section */
		A2000001 /* DynamicNotch.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DynamicNotch.swift; sourceTree = "<group>"; };
		A2000002 /* CoreServices.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = CoreServices.swift; sourceTree = "<group>"; };
		A2000003 /* DynamicNotchLogger.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DynamicNotchLogger.swift; sourceTree = "<group>"; };
		A2000004 /* PersistenceManager.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = PersistenceManager.swift; sourceTree = "<group>"; };
		A2000005 /* DeviceIdentifier.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DeviceIdentifier.swift; sourceTree = "<group>"; };
		A2000006 /* NotchStateMachine.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "StateMachine/NotchStateMachine.swift"; sourceTree = "<group>"; };
		A2000007 /* NotchGeometry.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "Geometry/NotchGeometry.swift"; sourceTree = "<group>"; };
		A2000008 /* EventRouter.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = "EventRouter/EventRouter.swift"; sourceTree = "<group>"; };
		A2000009 /* NotchWindow.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = NotchWindow.swift; sourceTree = "<group>"; };
		A2000010 /* NotchViewController.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = NotchViewController.swift; sourceTree = "<group>"; };
		A2000011 /* DynamicNotchTests.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DynamicNotchTests.swift; sourceTree = "<group>"; };
		A2000012 /* main.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = main.swift; sourceTree = "<group>"; };
		A2000013 /* AppDelegate.swift */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = DynamicNotchV3.swift; sourceTree = SOURCE_ROOT; };
		A3000001 /* DynamicNotch.app */ = {isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = DynamicNotch.app; sourceTree = BUILT_PRODUCTS_DIR; };
		A3000002 /* DynamicNotchTests.xctest */ = {isa = PBXFileReference; explicitFileType = wrapper.cfbundle; includeInIndex = 0; path = DynamicNotchTests.xctest; sourceTree = BUILT_PRODUCTS_DIR; };
/* End PBXFileReference section */

/* Begin PBXFrameworksBuildPhase section */
		A4000001 /* Frameworks */ = {
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
		A4000002 /* Frameworks */ = {
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXFrameworksBuildPhase section */

/* Begin PBXGroup section */
		A5000001 = {
			isa = PBXGroup;
			children = (
				A5000002 /* src */,
				A5000006 /* tests */,
				A5000007 /* Products */,
			);
			sourceTree = "<group>";
		};
		A5000002 /* src */ = {
			isa = PBXGroup;
			children = (
				A5000008 /* App */,
				A2000001 /* DynamicNotch.swift */,
				A5000003 /* Core */,
				A5000004 /* Capability */,
				A5000005 /* UI */,
				A2000006 /* NotchStateMachine.swift */,
				A2000007 /* NotchGeometry.swift */,
				A2000008 /* EventRouter.swift */,
			);
			path = src;
			sourceTree = "<group>";
		};
		A5000003 /* Core */ = {
			isa = PBXGroup;
			children = (
				A2000002 /* CoreServices.swift */,
				A2000003 /* DynamicNotchLogger.swift */,
				A2000004 /* PersistenceManager.swift */,
			);
			path = Core;
			sourceTree = "<group>";
		};
		A5000004 /* Capability */ = {
			isa = PBXGroup;
			children = (
				A2000005 /* DeviceIdentifier.swift */,
			);
			path = Capability;
			sourceTree = "<group>";
		};
		A5000005 /* UI */ = {
			isa = PBXGroup;
			children = (
				A2000009 /* NotchWindow.swift */,
				A2000010 /* NotchViewController.swift */,
			);
			path = UI;
			sourceTree = "<group>";
		};
		A5000008 /* App */ = {
			isa = PBXGroup;
			children = (
				A2000012 /* main.swift */,
				A2000013 /* AppDelegate.swift */,
			);
			path = App;
			sourceTree = "<group>";
		};
		A5000006 /* tests */ = {
			isa = PBXGroup;
			children = (
				A2000011 /* DynamicNotchTests.swift */,
			);
			path = tests;
			sourceTree = "<group>";
		};
		A5000007 /* Products */ = {
			isa = PBXGroup;
			children = (
				A3000001 /* DynamicNotch.app */,
				A3000002 /* DynamicNotchTests.xctest */,
			);
			name = Products;
			sourceTree = "<group>";
		};
/* End PBXGroup section */

/* Begin PBXNativeTarget section */
		A6000001 /* DynamicNotch */ = {
			isa = PBXNativeTarget;
			buildConfigurationList = A8000003 /* Build configuration list for PBXNativeTarget "DynamicNotch" */;
			buildPhases = (
				A7000001 /* Sources */,
				A4000001 /* Frameworks */,
				A9000001 /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
			);
			name = DynamicNotch;
			productName = DynamicNotch;
			productReference = A3000001 /* DynamicNotch.app */;
			productType = "com.apple.product-type.application";
		};
		A6000002 /* DynamicNotchTests */ = {
			isa = PBXNativeTarget;
			buildConfigurationList = A8000004 /* Build configuration list for PBXNativeTarget "DynamicNotchTests" */;
			buildPhases = (
				A7000002 /* Sources */,
				A4000002 /* Frameworks */,
				A9000002 /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
				A6000003 /* PBXTargetDependency */,
			);
			name = DynamicNotchTests;
			productName = DynamicNotchTests;
			productReference = A3000002 /* DynamicNotchTests.xctest */;
			productType = "com.apple.product-type.bundle.unit-test";
		};
/* End PBXNativeTarget section */

/* Begin PBXProject section */
		A6000004 /* Project object */ = {
			isa = PBXProject;
			attributes = {
				BuildIndependentTargetsInParallel = 1;
				LastSwiftUpdateCheck = 1500;
				LastUpgradeCheck = 1500;
				TargetAttributes = {
					A6000001 = {
						CreatedOnToolsVersion = 15.0;
					};
					A6000002 = {
						CreatedOnToolsVersion = 15.0;
						TestTargetID = A6000001;
					};
				};
			};
			buildConfigurationList = A8000001 /* Build configuration list for PBXProject "DynamicNotch" */;
			compatibilityVersion = "Xcode 14.0";
			developmentRegion = en;
			hasScannedForEncodings = 0;
			knownRegions = (
				en,
				Base,
			);
			mainGroup = A5000001;
			productRefGroup = A5000007 /* Products */;
			projectDirPath = "";
			projectRoot = "";
			targets = (
				A6000001 /* DynamicNotch */,
				A6000002 /* DynamicNotchTests */,
			);
		};
/* End PBXProject section */

/* Begin PBXResourcesBuildPhase section */
		A9000001 /* Resources */ = {
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
		A9000002 /* Resources */ = {
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXResourcesBuildPhase section */

/* Begin PBXSourcesBuildPhase section */
		A7000001 /* Sources */ = {
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				A1000013 /* AppDelegate.swift in Sources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
		A7000002 /* Sources */ = {
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				A1000011 /* DynamicNotchTests.swift in Sources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
/* End PBXSourcesBuildPhase section */

/* Begin PBXTargetDependency section */
		A6000003 /* PBXTargetDependency */ = {
			isa = PBXTargetDependency;
			target = A6000001 /* DynamicNotch */;
			targetProxy = A6000005 /* PBXContainerItemProxy */;
		};
/* End PBXTargetDependency section */

/* Begin PBXContainerItemProxy section */
		A6000005 /* PBXContainerItemProxy */ = {
			isa = PBXContainerItemProxy;
			containerPortal = A6000004 /* Project object */;
			proxyType = 1;
			remoteGlobalIDString = A6000001;
			remoteInfo = DynamicNotch;
		};
/* End PBXContainerItemProxy section */

/* Begin XCBuildConfiguration section */
		A8000005 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++20";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				CLANG_ENABLE_OBJC_WEAK = YES;
				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
				CLANG_WARN_BOOL_CONVERSION = YES;
				CLANG_WARN_COMMA = YES;
				CLANG_WARN_CONSTANT_CONVERSION = YES;
				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
				CLANG_WARN_EMPTY_BODY = YES;
				CLANG_WARN_ENUM_CONVERSION = YES;
				CLANG_WARN_INFINITE_RECURSION = YES;
				CLANG_WARN_INT_CONVERSION = YES;
				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
				CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES;
				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
				CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES;
				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
				CLANG_WARN_STRICT_PROTOTYPES = YES;
				CLANG_WARN_SUSPICIOUS_MOVE = YES;
				CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE;
				CLANG_WARN_UNREACHABLE_CODE = YES;
				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = dwarf;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				ENABLE_TESTABILITY = YES;
				ENABLE_USER_SCRIPT_SANDBOXING = YES;
				GCC_C_LANGUAGE_STANDARD = gnu17;
				GCC_DYNAMIC_NO_PIC = NO;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_OPTIMIZATION_LEVEL = 0;
				GCC_PREPROCESSOR_DEFINITIONS = (
					"DEBUG=1",
					"$(inherited)",
				);
				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
				GCC_WARN_UNDECLARED_SELECTOR = YES;
				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
				GCC_WARN_UNUSED_FUNCTION = YES;
				GCC_WARN_UNUSED_VARIABLE = YES;
				IPHONEOS_DEPLOYMENT_TARGET = 17.0;
				LOCALIZATION_PREFERS_STRING_CATALOGS = YES;
				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
				MTL_FAST_MATH = YES;
				ONLY_ACTIVE_ARCH = YES;
				SDKROOT = iphoneos;
				SWIFT_ACTIVE_COMPILATION_CONDITIONS = "DEBUG $(inherited)";
				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
			};
			name = Debug;
		};
		A8000006 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++20";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				CLANG_ENABLE_OBJC_WEAK = YES;
				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
				CLANG_WARN_BOOL_CONVERSION = YES;
				CLANG_WARN_COMMA = YES;
				CLANG_WARN_CONSTANT_CONVERSION = YES;
				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
				CLANG_WARN_EMPTY_BODY = YES;
				CLANG_WARN_ENUM_CONVERSION = YES;
				CLANG_WARN_INFINITE_RECURSION = YES;
				CLANG_WARN_INT_CONVERSION = YES;
				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
				CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES;
				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
				CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES;
				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
				CLANG_WARN_STRICT_PROTOTYPES = YES;
				CLANG_WARN_SUSPICIOUS_MOVE = YES;
				CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE;
				CLANG_WARN_UNREACHABLE_CODE = YES;
				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
				ENABLE_NS_ASSERTIONS = NO;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				ENABLE_USER_SCRIPT_SANDBOXING = YES;
				GCC_C_LANGUAGE_STANDARD = gnu17;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
				GCC_WARN_UNDECLARED_SELECTOR = YES;
				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
				GCC_WARN_UNUSED_FUNCTION = YES;
				GCC_WARN_UNUSED_VARIABLE = YES;
				IPHONEOS_DEPLOYMENT_TARGET = 17.0;
				LOCALIZATION_PREFERS_STRING_CATALOGS = YES;
				MTL_ENABLE_DEBUG_INFO = NO;
				MTL_FAST_MATH = YES;
				SDKROOT = iphoneos;
				SWIFT_COMPILATION_MODE = wholemodule;
				VALIDATE_PRODUCT = YES;
			};
			name = Release;
		};
		A8000007 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_KEY_CFBundleDisplayName = "Dynamic Notch";
				INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
				INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES;
				INFOPLIST_KEY_UILaunchScreen_Generation = YES;
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.dynamicnotch.app;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
			};
			name = Debug;
		};
		A8000008 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_KEY_CFBundleDisplayName = "Dynamic Notch";
				INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES;
				INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents = YES;
				INFOPLIST_KEY_UILaunchScreen_Generation = YES;
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad = "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone = "UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight";
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.dynamicnotch.app;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
			};
			name = Release;
		};
		A8000009 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				BUNDLE_LOADER = "$(TEST_HOST)";
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				GENERATE_INFOPLIST_FILE = YES;
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.dynamicnotch.tests;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = NO;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
				TEST_HOST = "$(BUILT_PRODUCTS_DIR)/DynamicNotch.app/DynamicNotch";
			};
			name = Debug;
		};
		A8000010 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				BUNDLE_LOADER = "$(TEST_HOST)";
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				GENERATE_INFOPLIST_FILE = YES;
				MARKETING_VERSION = 1.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.dynamicnotch.tests;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_EMIT_LOC_STRINGS = NO;
				SWIFT_VERSION = 5.0;
				TARGETED_DEVICE_FAMILY = "1,2";
				TEST_HOST = "$(BUILT_PRODUCTS_DIR)/DynamicNotch.app/DynamicNotch";
			};
			name = Release;
		};
/* End XCBuildConfiguration section */

/* Begin XCConfigurationList section */
		A8000001 /* Build configuration list for PBXProject "DynamicNotch" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				A8000005 /* Debug */,
				A8000006 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
		A8000003 /* Build configuration list for PBXNativeTarget "DynamicNotch" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				A8000007 /* Debug */,
				A8000008 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
		A8000004 /* Build configuration list for PBXNativeTarget "DynamicNotchTests" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				A8000009 /* Debug */,
				A8000010 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
/* End XCConfigurationList section */
	};
	rootObject = A6000004 /* Project object */;
}
PROJECT_V3
cat > DynamicNotchV3.swift <<'SWIFT_V3'
import SwiftUI
import Combine
import UIKit
import AVFoundation
import AVKit
import LocalAuthentication
import CallKit
import UniformTypeIdentifiers
import MediaPlayer
import UserNotifications

// Separate geometry and content timing. Values tuned for an Apple-like feel,
// not extracted from SpringBoard. The physical notch remains top-anchored.
private let mainNotchSpring = Animation.spring(duration: 0.48, bounce: 0.23)
private let notchCollapseSpring = Animation.spring(duration: 0.42, bounce: 0.10)
private let islandContentFade = AnyTransition.asymmetric(
    insertion: .opacity.combined(with: .scale(scale: 0.96, anchor: .top))
        .animation(.easeInOut(duration: 0.24).delay(0.07)),
    removal: .opacity.animation(.easeOut(duration: 0.15))
)

struct IslandEvent: Equatable {
    var title: String
    var subtitle: String
    var icon: String
    var trailing: String
    var tint: Color
    var kind: Kind
    var demo = false
    enum Kind: String { case charging, timer, music, call, audio, face, torch, mute, record, route, transfer, hotspot, wallet, activity, focus, volume, sport, lock }
}

final class IslandModel: NSObject, ObservableObject, CXCallObserverDelegate {
    @Published var current: IslandEvent?
    @Published var expanded = false
    @Published var lockOpened = false
    @Published var facePending = false
    @Published var faceSequenceID = UUID()
    private var authentication: LAContext?
    @Published var now = Date()
    @Published var timerEnd: Date?
    @Published var pausedTimer: TimeInterval?
    @Published var playing = false
    @Published var track = ""
    @Published var artist = ""
    @Published var artwork: UIImage?
    @Published var showPlayer = false
    @Published var audioLevel: CGFloat = 0.3
    @Published var demoPlaying = true
    @Published var demoTimerPaused = false
    private var demoTimerStart = Date()
    private var demoTimerLeft: TimeInterval = 112
    private var playlist: [URL] = []
    private var trackIndex = 0
    var hasTracks: Bool { !playlist.isEmpty }
    var duration: TimeInterval { player?.duration ?? 0 }
    var demoTimerRemaining: TimeInterval { max(0, demoTimerLeft - (demoTimerPaused ? 0 : now.timeIntervalSince(demoTimerStart))) }
    var timerDisplay: String { current?.demo == true ? clock(demoTimerRemaining) : clock(remaining) }
    var musicColor: Color {
        guard let image = artwork, let cg = image.cgImage else { return .white }
        var pixel = [UInt8](repeating: 0, count: 4)
        let color: Color = pixel.withUnsafeMutableBytes { raw in
            guard let context = CGContext(data: raw.baseAddress, width: 1, height: 1, bitsPerComponent: 8, bytesPerRow: 4, space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return .white }
            context.draw(cg, in: CGRect(x: 0, y: 0, width: 1, height: 1))
            let v = raw.bindMemory(to: UInt8.self)
            return Color(red: 0.35 + Double(v[0])/255*0.65, green: 0.35 + Double(v[1])/255*0.65, blue: 0.35 + Double(v[2])/255*0.65)
        }
        return color
    }
    @Published var recording = false
    @Published var torch = false
    @Published var torchLevel: Float = 0.75
    @Published var demoTorchLevel: Float = 0.75
    @Published var message = ""
    @Published var timerMinutes = 15
    private var player: AVAudioPlayer?
    private var recorder: AVAudioRecorder?
    private var recordingStart: Date?
    private var callStart: Date?
    private var activeCall = false
    private var pulse: Timer?
    private var expiry: DispatchWorkItem?
    private var expiryID = UUID()
    @Published var demoTrackIndex = 0
    @Published var demoProgress: Double = 170.0 / 221.0
    let demoTracks = [("Entropy", "Beach Bunny"), ("Faixa 2", "Prévia"), ("Faixa 3", "Prévia")]
    func demoSkip(_ delta: Int) { demoTrackIndex = (demoTrackIndex + delta + demoTracks.count) % demoTracks.count; demoProgress = 0; demoPlaying = true }
    private var interruptedEvent: IslandEvent?
    var hideStatusBar: Bool { current != nil }
    private let callObserver = CXCallObserver()
    private var observers: [NSObjectProtocol] = []
    private var lastBattery: UIDevice.BatteryState = .unknown
    private var lastRoute = ""
    private var audioSessionConfigured = false
    private var musicDuration: TimeInterval { player?.duration ?? 0 }
    var remaining: TimeInterval { max(0, pausedTimer ?? timerEnd?.timeIntervalSince(now) ?? 0) }
    var musicTime: TimeInterval { player?.currentTime ?? 0 }
    var musicProgress: Double { musicDuration > 0 ? min(1, max(0, musicTime / musicDuration)) : 0 }
    var timerProgress: Double { min(1, max(0, remaining / Double(max(1, timerMinutes) * 60))) }
    var battery: String { let level = UIDevice.current.batteryLevel; return level < 0 ? "—" : "\(Int(level * 100))%" }
    func clock(_ seconds: TimeInterval) -> String { let s = max(0, Int(seconds.rounded(.up))); return String(format: "%02d:%02d", s / 60, s % 60) }
    var recordingTime: String { clock(recordingStart.map { now.timeIntervalSince($0) } ?? 0) }
    var callTime: String { clock(callStart.map { now.timeIntervalSince($0) } ?? 0) }
    var activeLabel: String {
        guard let e = current else { return "" }
        if e.demo { return e.kind == .timer ? timerDisplay : e.trailing }
        switch e.kind {
        case .timer: return clock(remaining)
        case .charging: return battery
        case .call: return callTime
        case .record: return recordingTime
        default: return e.trailing
        }
    }
    override init() {
        super.init()
        UIDevice.current.isBatteryMonitoringEnabled = true
        lastBattery = UIDevice.current.batteryState
        lastRoute = AVAudioSession.sharedInstance().currentRoute.outputs.map(\.portName).joined(separator: ", ")
        callObserver.setDelegate(self, queue: .main)
        let nc = NotificationCenter.default
        observers.append(nc.addObserver(forName: UIDevice.batteryStateDidChangeNotification, object: nil, queue: .main) { [weak self] _ in self?.batteryChanged() })
        observers.append(nc.addObserver(forName: AVAudioSession.routeChangeNotification, object: nil, queue: .main) { [weak self] _ in self?.routeChanged() })
        observers.append(nc.addObserver(forName: UIApplication.willEnterForegroundNotification, object: nil, queue: .main) { [weak self] _ in self?.tick() })
        pulse = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { [weak self] _ in self?.tick() }
        setupRemoteCommands()
        if lastBattery == .charging || lastBattery == .full { charging() }
    }
    deinit { pulse?.invalidate(); expiry?.cancel(); observers.forEach { NotificationCenter.default.removeObserver($0) } }
    func present(_ event: IslandEvent, seconds: Double? = nil, open: Bool = false) {
        let momentary = [.charging, .mute, .audio, .transfer, .wallet, .focus, .volume, .hotspot].contains(event.kind)
        let duration: Double? = momentary ? 3.0 : seconds.map { $0 >= 3 ? 3.0 : $0 }
        if duration != nil {
            if expiry == nil, let old = current, old.kind != .charging, old.kind != .mute, old.kind != .face, old.kind != .lock {
                interruptedEvent = old
            }
        } else {
            interruptedEvent = nil
        }
        expiry?.cancel(); expiry = nil
        let token = UUID(); expiryID = token
        withAnimation(mainNotchSpring) {
            if event.kind == .face { faceSequenceID = UUID() }
            current = event; expanded = ([.charging, .mute, .audio].contains(event.kind)) ? false : open
        }
        if let duration {
            let job = DispatchWorkItem { [weak self] in
                guard let self, self.expiryID == token else { return }
                self.restore()
            }
            expiry = job
            DispatchQueue.main.asyncAfter(deadline: .now() + duration, execute: job)
        }
    }
    func restore() {
        expiry?.cancel(); expiry = nil; expiryID = UUID()
        let previous = interruptedEvent; interruptedEvent = nil
        if let previous, previous.demo && [.music, .timer, .torch, .record, .call].contains(previous.kind) {
            present(previous); return
        }
        if activeCall { present(.init(title: "Chamada", subtitle: "Em andamento", icon: "phone.fill", trailing: "", tint: .green, kind: .call)) }
        else if recording { present(.init(title: "Gravando", subtitle: "Gravador do app", icon: "waveform", trailing: "", tint: .red, kind: .record)) }
        else if timerEnd != nil || pausedTimer != nil { showTimer() }
        else if player != nil { showMusic() }
        else if torch { present(.init(title: "Lanterna", subtitle: "Ligada", icon: "flashlight.on.fill", trailing: "", tint: .white, kind: .torch)) }
        else { withAnimation(notchCollapseSpring) { current = nil; expanded = false } }
    }
    func toggleExpansion() {
        guard let kind = current?.kind, kind != .charging, kind != .mute else { return }
        withAnimation(expanded ? notchCollapseSpring : mainNotchSpring) { expanded.toggle() }
        UISelectionFeedbackGenerator().selectionChanged()
    }
    func tick() {
        now = Date()
        if current?.demo == true && current?.kind == .music && demoPlaying { demoProgress = min(1, demoProgress + 0.25/221) }
        if let player, player.isPlaying { player.updateMeters(); audioLevel = CGFloat(max(0.08, min(1, (player.averagePower(forChannel: 0) + 50) / 50))) }
        if let end = timerEnd, end <= now { timerEnd = nil; pausedTimer = nil; present(.init(title: "Timer concluído", subtitle: "Tempo esgotado", icon: "timer", trailing: "00:00", tint: .orange, kind: .timer), seconds: 3, open: true) }
        if playing && player?.isPlaying != true {
            if let player, player.currentTime >= player.duration - 0.3, trackIndex + 1 < playlist.count { changeTrack(1) }
            else { playing = false; updateNowPlaying() }
        }
    }
    private func charging() { present(.init(title: "Carregando", subtitle: "Bateria do iPhone", icon: "bolt.circle.fill", trailing: battery, tint: .green, kind: .charging), seconds: 3) }
    private func batteryChanged() { let s = UIDevice.current.batteryState; defer { lastBattery = s }; if s != lastBattery { if s == .charging || s == .full { charging() } else if current?.kind == .charging && current?.demo == false { restore() } } }
    func showTimer() { present(.init(title: "Timer", subtitle: pausedTimer == nil ? "Em andamento" : "Pausado", icon: "timer", trailing: "", tint: .orange, kind: .timer)) }
    func startTimer() { pausedTimer = nil; timerEnd = Date().addingTimeInterval(Double(timerMinutes * 60)); now = Date(); showTimer(); scheduleAlert() }
    func pauseTimer() { if let end = timerEnd { pausedTimer = max(0, end.timeIntervalSinceNow); timerEnd = nil; UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["island-timer"]) } else if let paused = pausedTimer { timerEnd = Date().addingTimeInterval(paused); pausedTimer = nil; scheduleAlert() }; showTimer() }
    func stopTimer() { timerEnd = nil; pausedTimer = nil; UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["island-timer"]); restore() }
    private func scheduleAlert() { guard let end = timerEnd else { return }; UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { allowed, _ in guard allowed else { return }; let content = UNMutableNotificationContent(); content.title = "Timer concluído"; content.sound = .default; let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(1, end.timeIntervalSinceNow), repeats: false); UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: "island-timer", content: content, trigger: trigger)) } }
    private func configureAudio(_ category: AVAudioSession.Category) throws { let session = AVAudioSession.sharedInstance(); try session.setCategory(category); try session.setActive(true); audioSessionConfigured = true }
    func loadMusic(_ urls: [URL]) {
        guard !recording else { message = "Encerre a gravação primeiro."; return }
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        do {
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            var copies: [URL] = []
            for (index, url) in urls.enumerated() {
                let access = url.startAccessingSecurityScopedResource()
                defer { if access { url.stopAccessingSecurityScopedResource() } }
                let sub = folder.appendingPathComponent(String(index), isDirectory: true)
                try FileManager.default.createDirectory(at: sub, withIntermediateDirectories: true)
                let dest = sub.appendingPathComponent(url.lastPathComponent)
                try FileManager.default.copyItem(at: url, to: dest)
                copies.append(dest)
            }
            guard !copies.isEmpty else { return }
            player?.stop(); playlist = copies; trackIndex = 0; playTrack()
        } catch { message = error.localizedDescription }
    }
    private func playTrack() {
        guard playlist.indices.contains(trackIndex) else { return }
        let url = playlist[trackIndex]
        do {
            try configureAudio(.playback)
            let next = try AVAudioPlayer(contentsOf: url)
            player?.stop(); player = next
            track = url.deletingPathExtension().lastPathComponent; artist = ""; artwork = nil
            let asset = AVURLAsset(url: url)
            for item in asset.commonMetadata {
                switch item.commonKey {
                case .commonKeyTitle: if let title = item.stringValue, !title.isEmpty { track = title }
                case .commonKeyArtist: artist = item.stringValue ?? ""
                case .commonKeyArtwork: if let data = item.dataValue { artwork = UIImage(data: data) }
                default: break
                }
            }
            next.isMeteringEnabled = true; next.prepareToPlay(); playing = next.play()
            showMusic(); updateNowPlaying()
        } catch { message = "Não foi possível abrir o áudio: \(error.localizedDescription)" }
    }
    func showMusic() { present(.init(title: track.isEmpty ? "Música" : track, subtitle: artist.isEmpty ? "Áudio local" : artist, icon: "music.note", trailing: "", tint: .white, kind: .music)) }
    func setPlaying(_ value: Bool) {
        guard let player else { return }
        if value { playing = player.play() } else { player.pause(); playing = false }
        updateNowPlaying()
    }
    func toggleMusic() { setPlaying(!playing) }
    func changeTrack(_ delta: Int) {
        guard !playlist.isEmpty else { return }
        if delta < 0 && musicTime > 3 { seek(-musicTime); return }
        let keepExpanded = expanded
        trackIndex = (trackIndex + delta + playlist.count) % playlist.count
        playTrack(); withAnimation(mainNotchSpring) { expanded = keepExpanded }
    }
    func seek(_ delta: Double) { guard let player else { return }; player.currentTime = min(player.duration, max(0, player.currentTime + delta)); updateNowPlaying() }
    func seekFraction(_ fraction: Double) { guard let player else { return }; player.currentTime = player.duration * min(1, max(0, fraction)); updateNowPlaying() }
    private func updateNowPlaying() {
        guard player != nil else { return }
        var info: [String: Any] = [MPMediaItemPropertyTitle: track, MPMediaItemPropertyArtist: artist, MPMediaItemPropertyPlaybackDuration: duration, MPNowPlayingInfoPropertyElapsedPlaybackTime: musicTime, MPNowPlayingInfoPropertyPlaybackRate: playing ? 1.0 : 0.0]
        if let image = artwork { info[MPMediaItemPropertyArtwork] = MPMediaItemArtwork(boundsSize: image.size) { _ in image } }
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }
    private func setupRemoteCommands() {
        let remote = MPRemoteCommandCenter.shared()
        remote.playCommand.addTarget { [weak self] _ in DispatchQueue.main.async { self?.setPlaying(true) }; return .success }
        remote.pauseCommand.addTarget { [weak self] _ in DispatchQueue.main.async { self?.setPlaying(false) }; return .success }
        remote.togglePlayPauseCommand.addTarget { [weak self] _ in DispatchQueue.main.async { self?.toggleMusic() }; return .success }
        remote.nextTrackCommand.addTarget { [weak self] _ in DispatchQueue.main.async { self?.changeTrack(1) }; return .success }
        remote.previousTrackCommand.addTarget { [weak self] _ in DispatchQueue.main.async { self?.changeTrack(-1) }; return .success }
        remote.changePlaybackPositionCommand.addTarget { [weak self] event in
            guard let event = event as? MPChangePlaybackPositionCommandEvent else { return .commandFailed }
            DispatchQueue.main.async { if let self, self.duration > 0 { self.seekFraction(event.positionTime / self.duration) } }; return .success
        }
    }
    func expandIsland() {
        guard let kind = current?.kind, ![.charging, .mute, .audio, .face, .lock, .wallet].contains(kind) else { return }
        withAnimation(mainNotchSpring) { expanded = true }
        UISelectionFeedbackGenerator().selectionChanged()
    }
    func tapIsland() {
        guard let event = current else { return }
        if [.charging, .mute, .audio, .face, .lock, .wallet].contains(event.kind) { return }
        if event.kind == .music && !expanded { showPlayer = true }
        else { toggleExpansion() }
    }
    func toggleDemoTimer() {
        if demoTimerPaused { demoTimerStart = Date(); demoTimerPaused = false }
        else { demoTimerLeft = demoTimerRemaining; demoTimerPaused = true }
    }
    func setTorchLevel(_ value: Float) {
        guard let device = AVCaptureDevice.default(for: .video), device.hasTorch else {
            message = "Lanterna indisponível."; return
        }
        do {
            try device.lockForConfiguration()
            defer { device.unlockForConfiguration() }
            if value <= 0 {
                device.torchMode = .off
                torch = false
                restore()
            } else {
                guard device.isTorchAvailable else { message = "Lanterna temporariamente indisponível."; return }
                let level = min(1, max(0.01, value))
                try device.setTorchModeOn(level: min(level, AVCaptureDevice.maxAvailableTorchLevel))
                torchLevel = level
                torch = device.torchMode == .on
            }
        } catch { message = error.localizedDescription }
    }
    func toggleTorch() {
        if torch { setTorchLevel(0); return }
        setTorchLevel(torchLevel)
        if torch {
            present(.init(title: "Lanterna", subtitle: "Ligada", icon: "flashlight.on.fill", trailing: "", tint: .white, kind: .torch), open: true)
        }
    }
    func authenticate(lockStyle: Bool = false) {
        guard authentication == nil else { return }
        let ctx = LAContext()
        var error: NSError?
        guard ctx.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            message = error?.localizedDescription ?? "Biometria indisponível"; return
        }
        authentication = ctx
        lockOpened = false; facePending = true
        let kind: IslandEvent.Kind = lockStyle ? .lock : .face
        present(.init(title: "Face ID", subtitle: "Autenticando no app", icon: "faceid", trailing: "", tint: .white, kind: kind), open: !lockStyle)
        ctx.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Autenticar no Dynamic Notch") { [weak self] success, _ in
            DispatchQueue.main.async {
                guard let self else { return }
                self.authentication = nil; self.facePending = false
                withAnimation(mainNotchSpring) { self.lockOpened = success }
                self.present(.init(title: success ? "Face ID" : "Não autenticado", subtitle: success ? "Autenticação concluída" : "Tente novamente", icon: success ? "lock.open.fill" : "lock.fill", trailing: "", tint: success ? .green : .red, kind: kind), seconds: lockStyle ? 0.50 : 1.15, open: !lockStyle)
            }
        }
    }
    func previewLock() {
        guard authentication == nil else { return }
        lockOpened = false
        present(.init(title: "Cadeado", subtitle: "Prévia da tela bloqueada", icon: "lock.fill", trailing: "", tint: .white, kind: .lock, demo: true))
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.22) { [weak self] in
            guard let self, self.current?.kind == .lock, self.current?.demo == true else { return }
            withAnimation(mainNotchSpring) { self.lockOpened = true }
            self.present(.init(title: "Desbloqueado", subtitle: "Prévia", icon: "lock.open.fill", trailing: "", tint: .white, kind: .lock, demo: true), seconds: 0.50)
        }
    }
    func toggleRecording() { if recording { recorder?.stop(); recorder = nil; recording = false; recordingStart = nil; if audioSessionConfigured { try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation) }; restore(); return }; guard !playing else { message = "Pause a música antes de gravar."; return }; AVAudioApplication.requestRecordPermission { [weak self] allowed in DispatchQueue.main.async { guard let self = self else { return }; guard allowed else { self.message = "Permissão de microfone negada."; return }; do { try self.configureAudio(.record); let url = FileManager.default.temporaryDirectory.appendingPathComponent("notch-\(UUID().uuidString).m4a"); self.recorder = try AVAudioRecorder(url: url, settings: [AVFormatIDKey: kAudioFormatMPEG4AAC, AVSampleRateKey: 44100, AVNumberOfChannelsKey: 1]); guard self.recorder?.record() == true else { self.message = "Não foi possível gravar."; return }; self.recordingStart = Date(); self.recording = true; self.restore() } catch { self.message = error.localizedDescription } } } }
    private func routeChanged() { let route = AVAudioSession.sharedInstance().currentRoute.outputs; let name = route.map(\.portName).joined(separator: ", "); guard name != lastRoute else { return }; lastRoute = name; if route.contains(where: { [.bluetoothA2DP, .bluetoothHFP, .bluetoothLE, .headphones].contains($0.portType) }) { present(.init(title: name, subtitle: "Saída de áudio conectada", icon: name.localizedCaseInsensitiveContains("AirPods") ? "airpodspro" : "headphones", trailing: "", tint: .white, kind: .audio), seconds: 3, open: false) } }
    func callObserver(_ callObserver: CXCallObserver, callChanged call: CXCall) { let active = callObserver.calls.contains { $0.hasConnected && !$0.hasEnded }; if active && !activeCall { callStart = Date() }; activeCall = active; if !active { callStart = nil }; if active || current?.kind == .call { restore() } }
    func previewRing() { present(.init(title: "Toque", subtitle: "Modo silencioso desativado", icon: "bell.fill", trailing: "", tint: .white, kind: .mute, demo: true), seconds: 3) }
    func preview(_ kind: IslandEvent.Kind) {
        if kind == .timer { demoTimerStart = Date(); demoTimerLeft = 112; demoTimerPaused = false }
        if kind == .music { demoPlaying = true; demoTrackIndex = 0; demoProgress = 170.0 / 221.0 }
        if kind == .torch { demoTorchLevel = 0.75 }
        let data: (String, String, String, String, Color); switch kind {
        case .charging: data = ("Carregando", "Bateria", "battery.100percent", "91%", .green)
        case .mute: data = ("Silencioso", "Modo silencioso ativado", "bell.slash.fill", "", .red)
        case .timer: data = ("Timer", "Em andamento", "timer", "14:59", .orange)
        case .music: data = ("Entropy", "Beach Bunny", "music.note", "", .white)
        case .call: data = ("Contato", "celular • Prévia", "phone.fill", "00:15", .green)
        case .audio: data = ("AirPods", "Conectados", "airpodspro", "100%", .green)
        case .face: data = ("Face ID", "Autenticado", "faceid", "", .green)
        case .torch: data = ("Lanterna", "Ligada", "flashlight.on.fill", "", .white)
        case .record: data = ("Gravação", "Em andamento", "waveform", "00:24", .red)
        case .route: data = ("Vire à direita", "Em 200 metros", "arrow.turn.up.right", "200 m", .blue)
        case .transfer: data = ("AirDrop", "Enviando arquivo", "airdrop", "75%", .blue)
        case .hotspot: data = ("Acesso pessoal", "Conectado", "personalhotspot", "1", .green)
        case .wallet: data = ("Apple Pay", "Demonstração visual", "faceid", "", .green)
        case .activity: data = ("Atividade ao vivo", "Pedido em andamento", "bag.fill", "12 min", .white)
        case .focus: data = ("Não Perturbe", "Foco ativado", "moon.fill", "", .purple)
        case .volume: data = ("Volume", "Saída de áudio", "speaker.wave.2.fill", "60%", .white)
        case .sport: data = ("Placar", "Partida em andamento", "sportscourt.fill", "2–1", .white)
        case .lock: previewLock(); return
        }; present(.init(title: data.0, subtitle: data.1, icon: data.2, trailing: data.3, tint: data.4, kind: kind, demo: true), seconds: kind == .face ? 1.15 : nil, open: kind == .face || kind == .call || kind == .torch || kind == .wallet) }
}

struct TopNotch: Shape {
    var radius: CGFloat
    func path(in rect: CGRect) -> Path { let r = min(radius, rect.width / 2, rect.height); var p = Path(); p.move(to: .zero); p.addLine(to: CGPoint(x: rect.maxX, y: 0)); p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - r)); p.addQuadCurve(to: CGPoint(x: rect.maxX-r, y: rect.maxY), control: CGPoint(x: rect.maxX, y: rect.maxY)); p.addLine(to: CGPoint(x: r, y: rect.maxY)); p.addQuadCurve(to: CGPoint(x: 0, y: rect.maxY-r), control: CGPoint(x: 0, y: rect.maxY)); p.closeSubpath(); return p }
    var animatableData: CGFloat { get { radius } set { radius = newValue } }
}
struct Waveform: View {
    let color: Color; let running: Bool; let date: Date
    var strength: CGFloat = 0.8
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30, paused: !running)) { time in
            HStack(spacing: 2) {
                ForEach(0..<5) { i in
                    let phase = time.date.timeIntervalSinceReferenceDate * 10 + Double(i) * 1.15
                    Capsule().fill(color).frame(width: 2.5, height: running ? 3 + 18 * strength * CGFloat(abs(sin(phase))) : 2.5)
                }
            }.frame(height: 23)
        }
    }
}
struct AlbumTile: View {
    var image: UIImage?; var size: CGFloat
    var body: some View {
        Group {
            if let image { Image(uiImage: image).resizable().scaledToFill() }
            else { ZStack { LinearGradient(colors: [.indigo, .purple, .black], startPoint: .topLeading, endPoint: .bottomTrailing); Image(systemName: "music.note").font(.system(size: size * 0.48, weight: .semibold)).foregroundStyle(.white) } }
        }.frame(width: size, height: size).clipShape(RoundedRectangle(cornerRadius: size * 0.18))
    }
}
// Exact vector coordinates from the supplied Figma SVG (80 x 80).
// The recording establishes approximate timing; no native lock-screen UI is replaced.
struct FigmaFaceTrace: Shape {
    let part: Int
    func path(in rect: CGRect) -> Path {
        let scale = min(rect.width, rect.height) / 80
        let origin = CGPoint(x: rect.midX - 40 * scale, y: rect.midY - 40 * scale)
        func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: origin.x + x * scale, y: origin.y + y * scale)
        }
        var p = Path()
        switch part {
        case 0:
            p.move(to: pt(40, 22.5))
            p.addCurve(to: pt(57.5, 40), control1: pt(49.665, 22.5), control2: pt(57.5, 30.335))
            p.addCurve(to: pt(40, 57.5), control1: pt(57.5, 49.665), control2: pt(49.665, 57.5))
            p.addCurve(to: pt(22.5, 40), control1: pt(30.335, 57.5), control2: pt(22.5, 49.665))
            p.addCurve(to: pt(39.99, 22.5), control1: pt(22.5, 30.335), control2: pt(30.335, 22.5))
        case 1:
            p.move(to: pt(33.5, 34.3)); p.addLine(to: pt(33.5, 37.5))
        case 2:
            p.move(to: pt(46.5, 34.3)); p.addLine(to: pt(46.5, 37.5))
        case 3:
            p.move(to: pt(40.7, 33.5)); p.addLine(to: pt(40.7, 39.6))
            p.addCurve(to: pt(38.9, 41.1), control1: pt(40.7, 40.6), control2: pt(40.1, 41.1))
        default:
            p.move(to: pt(34.6, 45))
            p.addCurve(to: pt(45.4, 45), control1: pt(38.2, 47.8667), control2: pt(41.8, 47.8667))
        }
        return p
    }
}
struct FaceGlyph: View {
    var success: Bool
    var pending: Bool = false
    let size: CGFloat
    @State private var started = Date()
    private let green = Color(red: 69.0/255, green: 1, blue: 110.0/255)
    private func fraction(_ t: Double, _ a: Double, _ b: Double) -> CGFloat {
        CGFloat(max(0, min(1, (t-a)/(b-a))))
    }
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0/60, paused: pending)) { context in
            let t = max(0, context.date.timeIntervalSince(started))
            let alpha = Double(1 - fraction(t, 0.83, 1.05))
            if pending {
                // Wait for the genuine LocalAuthentication result. No fake success.
                RecognitionOrb().frame(width: size * 0.46, height: size * 0.46)
            } else if success {
                ZStack {
                    FigmaFaceTrace(part: 0).trim(from: 0, to: fraction(t, 0.04, 0.47))
                        .stroke(green, style: StrokeStyle(lineWidth: 2.5*size/80, lineCap: .round, lineJoin: .round))
                    FigmaFaceTrace(part: 1).trim(from: 0, to: fraction(t, 0.15, 0.26))
                        .stroke(green, style: StrokeStyle(lineWidth: 2.2*size/80, lineCap: .round, lineJoin: .round))
                    FigmaFaceTrace(part: 2).trim(from: 0, to: fraction(t, 0.20, 0.31))
                        .stroke(green, style: StrokeStyle(lineWidth: 2.2*size/80, lineCap: .round, lineJoin: .round))
                    FigmaFaceTrace(part: 3).trim(from: 0, to: fraction(t, 0.26, 0.41))
                        .stroke(green, style: StrokeStyle(lineWidth: 2.2*size/80, lineCap: .round, lineJoin: .round))
                    FigmaFaceTrace(part: 4).trim(from: 0, to: fraction(t, 0.37, 0.55))
                        .stroke(green, style: StrokeStyle(lineWidth: 2.2*size/80, lineCap: .round, lineJoin: .round))
                }.frame(width: size, height: size).opacity(alpha)
            } else {
                Image(systemName: "xmark.circle").font(.system(size: size*0.42, weight: .regular))
                    .foregroundStyle(.red).frame(width: size, height: size).opacity(alpha)
            }
        }.frame(width: size, height: size)
    }
}
// Single morphing silhouette, with a shoulder covering the iPhone 11 physical notch.
struct NotchMorph: Shape {
    var radius: CGFloat
    var faceAmount: CGFloat
    var animatableData: AnimatablePair<CGFloat, CGFloat> {
        get { AnimatablePair(radius, faceAmount) }
        set { radius = newValue.first; faceAmount = newValue.second }
    }
    func path(in rect: CGRect) -> Path {
        let f = max(0, min(1, faceAmount))
        let w = rect.width, h = rect.height
        let inset = max(0, (w-150)/2)*f
        let shoulderStart = min(29, h*0.35)*f
        let shoulderEnd = min(48, h*0.48)*f
        let r = max(0, min(radius, (w-2*inset)/2, h-shoulderEnd))
        var p = Path()
        p.move(to: .zero); p.addLine(to: CGPoint(x: w, y: 0))
        p.addLine(to: CGPoint(x: w, y: shoulderStart))
        p.addCurve(to: CGPoint(x: w-inset, y: shoulderEnd), control1: CGPoint(x: w, y: shoulderEnd), control2: CGPoint(x: w-inset, y: shoulderStart))
        p.addLine(to: CGPoint(x: w-inset, y: h-r))
        p.addQuadCurve(to: CGPoint(x: w-inset-r, y: h), control: CGPoint(x: w-inset, y: h))
        p.addLine(to: CGPoint(x: inset+r, y: h))
        p.addQuadCurve(to: CGPoint(x: inset, y: h-r), control: CGPoint(x: inset, y: h))
        p.addLine(to: CGPoint(x: inset, y: shoulderEnd))
        p.addCurve(to: CGPoint(x: 0, y: shoulderStart), control1: CGPoint(x: inset, y: shoulderStart), control2: CGPoint(x: 0, y: shoulderEnd))
        p.closeSubpath(); return p
    }
}
struct BeamShape: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: r.midX - 9, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.minX, y: r.minY + r.height * 0.22), control: CGPoint(x: r.midX - r.width * 0.24, y: r.height * 0.40))
        p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.minY + r.height * 0.22), control: CGPoint(x: r.midX, y: -r.height * 0.12))
        p.addQuadCurve(to: CGPoint(x: r.midX + 9, y: r.maxY), control: CGPoint(x: r.midX + r.width * 0.24, y: r.height * 0.40))
        p.closeSubpath(); return p
    }
}
struct TorchPanel: View {
    @ObservedObject var m: IslandModel
    let demo: Bool
    private var level: Float { demo ? m.demoTorchLevel : (m.torch ? m.torchLevel : 0) }
    private func update(_ value: Float) {
        let v = min(1, max(0.05, value))
        guard abs(v - level) > 0.035 else { return }
        if demo { m.demoTorchLevel = v } else { m.setTorchLevel(v) }
    }
    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            let h = g.size.height
            let l = CGFloat(level)
            ZStack {
                RadialGradient(colors: [Color(red: 0.28, green: 0.31, blue: 0.48).opacity(Double(l) * 0.55), .black], center: UnitPoint(x: 0.5, y: 0.68), startRadius: 6, endRadius: w * 0.48)
                BeamShape().fill(LinearGradient(colors: [.clear, Color(red: 0.62, green: 0.66, blue: 0.88).opacity(Double(l) * 0.8)], startPoint: .top, endPoint: .bottom))
                    .frame(width: w * (0.30 + 0.34*l), height: h * (0.24 + 0.26*l)).blur(radius: 13).position(x: w/2, y: h * 0.60 - h * (0.24 + 0.26*l)/2)
                Path { path in
                    path.move(to: CGPoint(x: w*0.16, y: h*0.32))
                    path.addQuadCurve(to: CGPoint(x: w*0.84, y: h*0.32), control: CGPoint(x: w*0.50, y: h*0.04))
                }.stroke(.white.opacity(0.42), style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [0.5, 6]))
                Path { path in
                    let y = h*(0.55 - 0.15*l)
                    path.move(to: CGPoint(x: w*0.29, y: y))
                    path.addQuadCurve(to: CGPoint(x: w*0.71, y: y), control: CGPoint(x: w*0.50, y: y-h*0.16))
                }.stroke(Color(red: 0.72, green: 0.74, blue: 0.86), style: StrokeStyle(lineWidth: 1.8, lineCap: .round))
                Image(systemName: "sun.max").font(.system(size: 17, weight: .light)).foregroundStyle(.white.opacity(0.66)).position(x: w*0.77, y: h*0.54)
                Button {
                    if demo { m.demoTorchLevel = level > 0 ? 0 : 0.75 } else { m.toggleTorch() }
                } label: {
                    Image(systemName: level > 0 ? "flashlight.on.fill" : "flashlight.off.fill")
                        .font(.system(size: 48, weight: .regular)).foregroundStyle(level > 0 ? Color(red: 0.74, green: 0.76, blue: 0.90) : .gray)
                        .shadow(color: .white.opacity(Double(l)*0.4), radius: 17).frame(width: 66, height: 78)
                }.buttonStyle(.plain).position(x: w/2, y: h*0.76).accessibilityLabel("Ligar ou desligar lanterna")
            }.contentShape(Rectangle()).gesture(DragGesture(minimumDistance: 6).onChanged { v in
                update(Float(1 - (v.location.y - h*0.13) / max(1, h*0.57)))
            }).animation(.easeOut(duration: 0.18), value: level)
        }.frame(height: 265).accessibilityLabel("Intensidade da lanterna").accessibilityValue("\(Int(level*100)) por cento").accessibilityAdjustableAction { direction in
            switch direction { case .increment: update(level+0.15); case .decrement: update(level-0.15); @unknown default: break }
        }
    }
}
private let demoAlbumV10: UIImage? = Data(base64Encoded: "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").flatMap { UIImage(data: $0) }
private let demoWaveV10 = Color(red: 0.76, green: 0.43, blue: 0.75)
struct AudioRoutePicker: UIViewRepresentable {
    func makeUIView(context: Context) -> AVRoutePickerView {
        let v = AVRoutePickerView()
        v.tintColor = .white; v.activeTintColor = .systemBlue
        v.backgroundColor = .clear
        return v
    }
    func updateUIView(_ uiView: AVRoutePickerView, context: Context) {}
}
struct MusicPanel: View {
    @ObservedObject var m: IslandModel
    let event: IslandEvent
    var includeHeader = true
    var body: some View {
        VStack(spacing: 8) {
            if includeHeader {
                HStack(spacing: 12) {
                    AlbumTile(image: event.demo ? demoAlbumV10 : m.artwork, size: 54)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(event.demo ? m.demoTracks[m.demoTrackIndex].0 : event.title).font(.system(size: 15, weight: .semibold)).lineLimit(1)
                        Text(event.demo ? m.demoTracks[m.demoTrackIndex].1 : event.subtitle).font(.system(size: 13)).foregroundStyle(.gray).lineLimit(1)
                    }
                    Spacer(minLength: 4)
                    Waveform(color: event.demo ? demoWaveV10 : m.musicColor, running: event.demo ? m.demoPlaying : m.playing, date: m.now, strength: event.demo ? 0.8 : m.audioLevel)
                }
            }
            HStack(spacing: 8) {
                Text(event.demo ? m.clock(m.demoProgress*221) : m.clock(m.musicTime)).font(.system(size: 10)).monospacedDigit().foregroundStyle(.gray)
                GeometryReader { g in
                    ZStack(alignment: .leading) {
                        Capsule().fill(.white.opacity(0.24))
                        Capsule().fill(.white).frame(width: g.size.width * CGFloat(event.demo ? m.demoProgress : m.musicProgress))
                    }.frame(height: 4).frame(maxHeight: .infinity).contentShape(Rectangle()).gesture(DragGesture(minimumDistance: 0).onChanged { value in
                        let f = Double(value.location.x / max(g.size.width, 1))
                        if event.demo { m.demoProgress = min(1, max(0, f)) } else { m.seekFraction(f) }
                    })
                }.frame(height: 22)
                Text(event.demo ? "−" + m.clock((1-m.demoProgress)*221) : "−" + m.clock(max(0, m.duration-m.musicTime))).font(.system(size: 10)).monospacedDigit().foregroundStyle(.gray)
            }
            HStack(spacing: 0) {
                Spacer(minLength: 0)
                Button { if event.demo { m.demoSkip(-1) } else { m.changeTrack(-1) } } label: { Image(systemName: "backward.fill").frame(width: 56, height: 44) }
                Spacer(minLength: 0)
                Button { if event.demo { m.demoPlaying.toggle() } else { m.toggleMusic() } } label: { Image(systemName: (event.demo ? m.demoPlaying : m.playing) ? "pause.fill" : "play.fill").frame(width: 56, height: 44) }
                Spacer(minLength: 0)
                Button { if event.demo { m.demoSkip(1) } else { m.changeTrack(1) } } label: { Image(systemName: "forward.fill").frame(width: 56, height: 44) }
                Spacer(minLength: 0)
                AudioRoutePicker().frame(width: 36, height: 36).accessibilityLabel("Saída de áudio")
            }.font(.system(size: 25, weight: .semibold)).buttonStyle(.plain)
        }.foregroundStyle(.white)
    }
}
struct PlayerSheet: View {
    @ObservedObject var m: IslandModel
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 24) {
            HStack { Text("Reproduzindo").font(.headline); Spacer(); Button("Fechar") { dismiss() } }
            AlbumTile(image: m.current?.demo == true ? nil : m.artwork, size: 200)
            if let event = m.current, event.kind == .music { MusicPanel(m: m, event: event) }
            if m.current?.demo == true { Text("Prévia visual do player").font(.caption).foregroundStyle(.secondary) }
            Spacer()
        }.padding(24).presentationDetents([.medium, .large]).preferredColorScheme(.dark)
    }
}
// In-app recognition / Apple Pay visual preview. No payment is performed.
struct RecognitionOrb: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60)) { context in
            let t = context.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 12)
            GeometryReader { g in
                let d = min(g.size.width, g.size.height)
                ZStack {
                    Circle().fill(Color.green.opacity(0.08)).blur(radius: 9)
                    ForEach(0..<7) { i in
                        let phase = t * 2.0 + Double(i) * 0.46
                        Ellipse()
                            .stroke(Color(red: 0.24, green: 1.0, blue: 0.48).opacity(0.27 + Double(i) * 0.075), lineWidth: 1.3)
                            .frame(width: d * CGFloat(0.55 + 0.27 * abs(sin(phase))), height: d * 0.88)
                            .rotationEffect(.degrees(phase * 39 + Double(i) * 17))
                    }
                    Circle().stroke(Color.green.opacity(0.28), lineWidth: 1).frame(width: d * 0.92, height: d * 0.92)
                }.frame(width: g.size.width, height: g.size.height)
            }
        }.accessibilityHidden(true)
    }
}
struct ChargeBattery: View {
    let level: CGFloat?
    var body: some View {
        HStack(spacing: 2) {
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 4).fill(.white.opacity(0.20))
                RoundedRectangle(cornerRadius: 4).strokeBorder(.white.opacity(0.24), lineWidth: 0.75)
                if let level {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(LinearGradient(colors: [Color(red: 0.24, green: 1, blue: 0.32), Color(red: 0.17, green: 0.84, blue: 0.31)], startPoint: .leading, endPoint: .trailing))
                        .frame(width: max(0, min(1, level)) * 24, height: 12)
                        .padding(.leading, 1.5)
                }
            }.frame(width: 27, height: 15)
            Capsule().fill(.white.opacity(0.45)).frame(width: 2, height: 6)
        }.accessibilityHidden(true)
    }
}
struct AudioConnectionRing: View {
    let demo: Bool
    var body: some View {
        ZStack {
            Circle().stroke(Color.green.opacity(0.2), lineWidth: 2)
            Circle().trim(from: 0, to: demo ? 0.96 : 1.0)
                .stroke(Color(red: 0.21, green: 0.91, blue: 0.37), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }.frame(width: 19, height: 19)
        .accessibilityLabel(demo ? "Prévia de bateria" : "Áudio conectado")
    }
}

struct NotchView: View {
    @ObservedObject var m: IslandModel
    let screenWidth: CGFloat
    let top: CGFloat
    let physicalWidth: CGFloat
    let physicalHeight: CGFloat
    private var batterySymbol: String {
        let level = UIDevice.current.batteryLevel
        switch level {
        case 0.75...1: return "battery.100percent"
        case 0.5..<0.75: return "battery.75percent"
        case 0.25..<0.5: return "battery.50percent"
        default: return "battery.25percent"
        }
    }
    private func roundButton(_ symbol: String, tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) { Image(systemName: symbol).font(.system(size: 16, weight: .semibold)).foregroundStyle(.white).frame(width: 34, height: 34).background(tint, in: Circle()) }.buttonStyle(.plain)
    }
    @ViewBuilder private func leading(_ e: IslandEvent, width: CGFloat) -> some View {
        switch e.kind {
        case .music: AlbumTile(image: e.demo ? demoAlbumV10 : m.artwork, size: 23)
        case .charging:
            Text("Carregando").font(.system(size: 13, weight: .medium)).foregroundStyle(.white)
                .lineLimit(1).minimumScaleFactor(0.63).frame(maxWidth: .infinity, alignment: .leading)
        case .audio:
            Image(systemName: e.icon).font(.system(size: 21, weight: .regular)).foregroundStyle(.white)
        case .mute: Image(systemName: e.icon).font(.system(size: 19, weight: .medium)).foregroundStyle(e.tint)
        case .call: HStack(spacing: 3) { Image(systemName: "phone.fill").font(.system(size: 10)); Text(m.activeLabel).font(.system(size: 10, weight: .medium)).monospacedDigit().minimumScaleFactor(0.65) }.foregroundStyle(.green).lineLimit(1)
        case .record: Waveform(color: .red, running: true, date: m.now)
        default: Image(systemName: e.icon).font(.system(size: 17, weight: .medium)).foregroundStyle(e.tint)
        }
    }
    @ViewBuilder private func trailing(_ e: IslandEvent) -> some View {
        switch e.kind {
        case .music: Waveform(color: e.demo ? demoWaveV10 : m.musicColor, running: e.demo ? m.demoPlaying : m.playing, date: m.now, strength: e.demo ? 0.8 : m.audioLevel)
        case .call: Waveform(color: .green, running: true, date: m.now)
        case .charging:
            HStack(spacing: 4) {
                Text(m.activeLabel).font(.system(size: 13, weight: .semibold)).monospacedDigit()
                    .lineLimit(1).minimumScaleFactor(0.65).foregroundStyle(Color(red: 0.25, green: 1, blue: 0.42))
                ChargeBattery(level: e.demo ? 0.91 : (UIDevice.current.batteryLevel < 0 ? nil : CGFloat(UIDevice.current.batteryLevel)))
            }.frame(maxWidth: .infinity, alignment: .trailing)
        case .audio: AudioConnectionRing(demo: e.demo)
        case .mute: Text(e.tint == .red ? "Silencioso" : "Toque").font(.system(size: 12, weight: .medium)).foregroundStyle(e.tint).lineLimit(1).minimumScaleFactor(0.65)
        default: Text(m.activeLabel).font(.system(size: 12, weight: .medium)).monospacedDigit().foregroundStyle(e.tint).lineLimit(1).minimumScaleFactor(0.65)
        }
    }
    @ViewBuilder private func panel(_ e: IslandEvent) -> some View {
        switch e.kind {
        case .music: MusicPanel(m: m, event: e)
        case .torch: TorchPanel(m: m, demo: e.demo)
        case .timer:
            HStack(spacing: 8) {
                let paused = e.demo ? m.demoTimerPaused : m.pausedTimer != nil
                roundButton(paused ? "play.fill" : "pause.fill", tint: .orange.opacity(0.35)) { if e.demo { m.toggleDemoTimer() } else { m.pauseTimer() } }
                roundButton("xmark", tint: .white.opacity(0.14)) { if e.demo { m.restore() } else { m.stopTimer() } }
                Spacer(minLength: 2)
                VStack(alignment: .trailing, spacing: 0) { Text(m.timerDisplay).font(.system(size: 35, weight: .light)).monospacedDigit().lineLimit(1).minimumScaleFactor(0.65); Text("Timer").font(.system(size: 11)) }.foregroundStyle(.orange)
            }
        case .call:
            HStack(spacing: 8) {
                ZStack {
                    Circle().fill(Color(red: 0.28, green: 0.29, blue: 0.33))
                    Image(systemName: "person.fill").font(.system(size: 18, weight: .medium)).foregroundStyle(.white.opacity(0.85))
                }.frame(width: 34, height: 34)
                VStack(alignment: .leading, spacing: 2) {
                    Text(e.demo ? "celular" : "Chamada ativa").font(.system(size: 10)).foregroundStyle(.gray)
                    Text(e.title).font(.system(size: 14, weight: .semibold)).lineLimit(1)
                }
                Spacer(minLength: 1)
                if e.demo { roundButton("phone.down.fill", tint: .red) { m.restore() }; roundButton("phone.fill", tint: .green) { m.toggleExpansion() } }
                else { Text(m.callTime).font(.system(size: 17)).monospacedDigit().foregroundStyle(.green) }
            }.foregroundStyle(.white)
        case .charging:
            HStack { Text("Carregando").font(.system(size: 16, weight: .medium)); Spacer(); Text(m.activeLabel).font(.system(size: 17, weight: .semibold)).foregroundStyle(.green); Image(systemName: e.demo ? "battery.75percent" : batterySymbol).font(.system(size: 28)).foregroundStyle(.green) }.foregroundStyle(.white)
        case .audio:
            HStack { Image(systemName: e.demo ? "airpodspro" : e.icon).font(.system(size: 38)); VStack(alignment: .leading) { Text(e.title).font(.headline).lineLimit(1); Text(e.subtitle).font(.caption).foregroundStyle(.gray) }; Spacer(); if e.demo { Text(e.trailing).foregroundStyle(.green).font(.headline) } }.foregroundStyle(.white)
        default:
            HStack(spacing: 12) { Image(systemName: e.icon).font(.system(size: 30)).foregroundStyle(e.tint); VStack(alignment: .leading) { Text(e.title).font(.system(size: 15, weight: .semibold)); Text(e.subtitle).font(.system(size: 12)).foregroundStyle(.gray) }; Spacer(); Text(m.activeLabel).font(.system(size: 15)).foregroundStyle(e.tint) }.foregroundStyle(.white)
        }
    }
    var body: some View {
        // Physical notch calibration is independent of the changing status-bar safe area.
        let normal = min(screenWidth - 16, physicalWidth)
        let baseHeight = physicalHeight
        let kind = m.current?.kind
        let face = kind == .face
        let lock = kind == .lock
        let wallet = kind == .wallet
        let momentary = kind == .charging || kind == .mute || kind == .audio
        let opened = (m.expanded && !momentary && !lock) || face || wallet
        let torchPanel = kind == .torch && opened
        let available = max(0, screenWidth - 16 - normal)
        let wings = min(available / 2, kind == .charging ? 92 : (momentary ? 76 : 54))
        let lockWing = min(45, available / 2)
        let compact = normal + wings * 2
        let expandedWidth = torchPanel ? min(screenWidth - 16, max(normal, 258)) : screenWidth - 20
        let width = m.current == nil ? normal : ((face || wallet) ? normal : (lock ? normal + 2 * lockWing : (opened ? expandedWidth : compact)))
        let h: CGFloat = m.current == nil ? baseHeight : ((face || wallet) ? max(normal, top + 100) : (opened ? top + (torchPanel ? 282 : (kind == .music ? 140 : (kind == .call ? 53 : 76))) : max(baseHeight + 8, 42)))
        let radius: CGFloat = (face || wallet) ? normal * 0.30 : (torchPanel ? 42 : (opened ? 30 : 12))
        ZStack(alignment: .top) {
            // One continuous shape for every state, anchored at the top.
            TopNotch(radius: radius).fill(.black)
            if let e = m.current {
                if face {
                    FaceGlyph(success: e.demo || e.tint == .green, pending: m.facePending && !e.demo, size: normal)
                        .id(m.faceSequenceID)
                        .position(x: width / 2, y: h / 2 + 8)
                        .onTapGesture { if !m.facePending { m.restore() } }
                } else if wallet {
                    RecognitionOrb().frame(width: normal * 0.43, height: normal * 0.43)
                        .position(x: width / 2, y: h / 2 + 8)
                        .transition(islandContentFade)
                        .accessibilityLabel("Prévia de reconhecimento para Apple Pay")
                } else if lock {
                    HStack(spacing: 0) {
                        Image(systemName: m.lockOpened ? "lock.open.fill" : "lock.fill")
                            .font(.system(size: 14, weight: .semibold)).foregroundStyle(.white)
                            .contentTransition(.symbolEffect(.replace))
                            .frame(width: lockWing, height: h)
                        Color.clear.frame(width: normal, height: h)
                        Color.clear.frame(width: lockWing, height: h)
                    }.frame(width: width, height: h)
                } else if e.kind == .music {
                    // Artwork and waveform remain the same views throughout the morph.
                    let coverSize: CGFloat = opened ? 54 : 23
                    let rowY: CGFloat = opened ? top + 27 : h/2
                    let coverX: CGFloat = opened ? 19 + coverSize/2 : wings/2
                    let waveX: CGFloat = opened ? width - 31 : width - wings/2
                    AlbumTile(image: e.demo ? demoAlbumV10 : m.artwork, size: coverSize)
                        .position(x: coverX, y: rowY)
                        .allowsHitTesting(false)
                        .transition(islandContentFade)
                    Waveform(color: e.demo ? demoWaveV10 : m.musicColor, running: e.demo ? m.demoPlaying : m.playing, date: m.now, strength: e.demo ? 0.8 : m.audioLevel)
                        .position(x: waveX, y: rowY)
                        .allowsHitTesting(false)
                        .transition(islandContentFade)
                    if opened {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(e.demo ? m.demoTracks[m.demoTrackIndex].0 : e.title).font(.system(size: 15, weight: .semibold)).lineLimit(1)
                            Text(e.demo ? m.demoTracks[m.demoTrackIndex].1 : e.subtitle).font(.system(size: 13)).foregroundStyle(.gray).lineLimit(1)
                        }.foregroundStyle(.white)
                            .frame(width: max(1, width - 155), alignment: .leading)
                            .position(x: 85 + max(1, width - 155)/2, y: rowY)
                            .transition(islandContentFade)
                        MusicPanel(m: m, event: e, includeHeader: false)
                            .padding(.horizontal, 19)
                            .frame(width: width, height: 84, alignment: .top)
                            .position(x: width/2, y: top + 96)
                            .transition(islandContentFade)
                        Color.clear.frame(width: width, height: top).contentShape(Rectangle())
                            .onTapGesture { m.toggleExpansion() }
                    } else {
                        Rectangle().fill(.clear).contentShape(Rectangle())
                            .gesture(LongPressGesture(minimumDuration: 0.25, maximumDistance: 25)
                                .exclusively(before: TapGesture()).onEnded { result in
                                    switch result {
                                    case .first: m.expandIsland()
                                    case .second: m.tapIsland()
                                    }
                                })
                            .accessibilityAction(named: Text("Expandir controles")) { m.expandIsland() }
                            .accessibilityAction { m.tapIsland() }
                    }
                } else if opened {
                    // Every control belongs to this same island. No additional sheet on hold.
                    VStack(spacing: 0) {
                        Color.clear.frame(height: top).contentShape(Rectangle())
                            .onTapGesture { m.toggleExpansion() }
                        panel(e)
                            .padding(.horizontal, torchPanel ? 4 : 16)
                        Spacer(minLength: 0)
                    }
                    .frame(width: width, height: h, alignment: .top)
                    .transition(islandContentFade)
                } else {
                    HStack(spacing: 0) {
                        leading(e, width: wings)
                            .frame(width: max(0, wings - 6), height: h)
                            .padding(.leading, 6)
                        Color.clear.frame(width: normal, height: h)
                        trailing(e)
                            .frame(width: max(0, wings - 6), height: h)
                            .padding(.trailing, 6)
                    }
                    .frame(width: compact, height: h)
                    .allowsHitTesting(false)
                    .id(e.kind.rawValue)
                    .transition(islandContentFade)
                    // Explicit hit surface includes the visible wings and lower edge.
                    if !momentary {
                        Rectangle().fill(.clear)
                            .contentShape(Rectangle())
                            .gesture(LongPressGesture(minimumDuration: 0.25, maximumDistance: 20)
                                .exclusively(before: TapGesture()).onEnded { result in
                                    switch result {
                                    case .first: m.expandIsland()
                                    case .second: m.tapIsland()
                                    }
                                })
                            .accessibilityAction(named: Text("Expandir controles")) { m.expandIsland() }
                            .accessibilityAction { m.tapIsland() }
                    }
                }
            }
        }
        .frame(width: width, height: h, alignment: .top)
        .accessibilityLabel(m.current?.title ?? "Notch")
        .accessibilityHint("Toque para abrir. Segure para expandir os controles.")
    }
}

struct ContentView: View {
    @ObservedObject var m: IslandModel
    @State private var picker = false
    @AppStorage("notchWidthV3") private var notchWidth = 209.0
    @AppStorage("notchHeightV10") private var notchHeight = 34.0
    @AppStorage("notchOffsetXV10") private var notchOffsetX = 0.0
    @AppStorage("notchOffsetYV10") private var notchOffsetY = 0.0
    private let demos: [(String, IslandEvent.Kind)] = [("Carregamento", .charging), ("Silencioso", .mute), ("Timer", .timer), ("Música", .music), ("Chamada", .call), ("AirPods", .audio), ("Face ID", .face), ("Lanterna", .torch), ("Gravação", .record), ("Mapas", .route), ("AirDrop", .transfer), ("Acesso pessoal", .hotspot), ("Apple Pay", .wallet), ("Pedido", .activity), ("Foco", .focus), ("Volume", .volume), ("Esportes", .sport)]
    var body: some View { GeometryReader { g in
        let top: CGFloat = max(48, CGFloat(notchHeight) + 8)
        ZStack(alignment: .top) {
            Color(red: 0.055, green: 0.06, blue: 0.075).ignoresSafeArea()
            ScrollView { VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 5) { Text("Dynamic Notch").font(.system(size: 32, weight: .bold)); Text("V11 • Música, lanterna e Face ID • iPhone 11").foregroundStyle(.secondary); Text("Toque na música para abrir o player. Segure para expandir. As prévias não alteram o sistema.").font(.footnote).foregroundStyle(.secondary) }
                VStack(alignment: .leading, spacing: 12) { Text("Ajuste do notch").font(.headline); HStack { Text("Largura física"); Spacer(); Text("\(Int(notchWidth)) pt").monospacedDigit() }; Slider(value: $notchWidth, in: 180...235, step: 1); HStack { Text("Altura física"); Spacer(); Text("\(Int(notchHeight)) pt").monospacedDigit() }; Slider(value: $notchHeight, in: 27...45, step: 1); HStack { Text("Centro horizontal"); Spacer(); Text("\(Int(notchOffsetX)) pt") }; Slider(value: $notchOffsetX, in: -8...8, step: 1); HStack { Text("Posição vertical"); Spacer(); Text("\(Int(notchOffsetY)) pt") }; Slider(value: $notchOffsetY, in: -6...6, step: 1); Button("Restaurar padrão") { notchWidth = 209; notchHeight = 34; notchOffsetX = 0; notchOffsetY = 0 }; Text("Ajuste até o preto acompanhar a câmera do seu aparelho.").font(.caption).foregroundStyle(.secondary) }.padding(16).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 20))
                Text("Funções reais do app").font(.title3.bold())
                VStack(alignment: .leading, spacing: 12) { Stepper("Timer: \(m.timerMinutes) min", value: $m.timerMinutes, in: 1...120); HStack { Button("Iniciar timer") { m.startTimer() }; Spacer(); if m.timerEnd != nil || m.pausedTimer != nil { Button("Cancelar") { m.stopTimer() } } }; Divider(); Button { picker = true } label: { Label("Importar músicas locais", systemImage: "music.note") }; Button { m.toggleTorch() } label: { Label(m.torch ? "Desligar lanterna" : "Ligar lanterna", systemImage: "flashlight.on.fill") }; Button { m.authenticate() } label: { Label("Testar Face ID", systemImage: "faceid") }; Button { m.authenticate(lockStyle: true) } label: { Label("Face ID com cadeado lateral", systemImage: "lock.open") }; Button { m.previewLock() } label: { Label("Prévia do desbloqueio", systemImage: "lock") }; Button { m.toggleRecording() } label: { Label(m.recording ? "Parar gravação" : "Gravar áudio", systemImage: "mic.fill") }; Text("Bateria, chamadas ativas e mudanças de saída de áudio são observadas enquanto o app está ativo.").font(.caption).foregroundStyle(.secondary) }.padding(16).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 20))
                Text("Prévias de animação").font(.title3.bold()); if m.current?.demo == true { Text("Prévia ativa: \(m.current?.title ?? "")").font(.caption.bold()).foregroundStyle(.orange) }; Text("Demonstrações visuais, não eventos reais de outros apps.").font(.caption).foregroundStyle(.secondary)
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) { ForEach(demos.indices, id: \.self) { index in Button { m.preview(demos[index].1) } label: { Text(demos[index].0).font(.system(size: 14, weight: .medium)).frame(maxWidth: .infinity, minHeight: 46).background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 13)) }.buttonStyle(.plain) } }; Button("Prévia: voltar ao toque") { m.previewRing() }; if m.current?.kind == .music { Button(m.expanded ? "Recolher controles" : "Testar atalho da música") { if m.expanded { m.toggleExpansion() } else { m.expandIsland() } } }; Button("Fechar prévia") { m.restore() }; Text("Sem jailbreak, sem MobileGestalt e sem alterações no iOS. O app não lê notificações de terceiros.").font(.footnote).foregroundStyle(.secondary)
            }.padding(20).padding(.top, top + 22).padding(.bottom, 30) }
            if m.expanded && m.current?.kind == .music {
                Color.clear.contentShape(Rectangle()).onTapGesture { m.toggleExpansion() }.zIndex(0.5)
            }
            NotchView(m: m, screenWidth: g.size.width, top: top, physicalWidth: CGFloat(notchWidth), physicalHeight: CGFloat(notchHeight))
                .offset(x: CGFloat(notchOffsetX), y: CGFloat(notchOffsetY))
                .zIndex(1)
        }
    }.ignoresSafeArea(edges: .top).statusBarHidden(m.hideStatusBar).preferredColorScheme(.dark).sheet(isPresented: $m.showPlayer) { PlayerSheet(m: m) }.onReceive(NotificationCenter.default.publisher(for: UIApplication.didEnterBackgroundNotification)) { _ in if m.torch { m.toggleTorch() }; if m.recording { m.toggleRecording() } }.fileImporter(isPresented: $picker, allowedContentTypes: [.audio], allowsMultipleSelection: true) { result in switch result { case .success(let urls): m.loadMusic(urls); case .failure(let error): m.message = error.localizedDescription } }.alert("Dynamic Notch", isPresented: Binding(get: { !m.message.isEmpty }, set: { if !$0 { m.message = "" } })) { Button("OK") { m.message = "" } } message: { Text(m.message) } }
}

// The hosting controller owns the real in-app status bar. No system modification.
final class NotchHostingController: UIHostingController<ContentView> {
    private var hideBar = false
    private var statusSubscription: AnyCancellable?

    init(model: IslandModel) {
        hideBar = model.hideStatusBar
        super.init(rootView: ContentView(m: model))
        statusSubscription = Publishers.CombineLatest(model.$expanded, model.$current)
            .map { expanded, event in
                event != nil
            }
            .removeDuplicates()
            .sink { [weak self] hidden in
                DispatchQueue.main.async {
                    guard let self else { return }
                    self.hideBar = hidden
                    UIView.animate(withDuration: 0.25) { self.setNeedsStatusBarAppearanceUpdate() }
                }
            }
    }
    @objc required dynamic init?(coder aDecoder: NSCoder) { fatalError("init(coder:) not supported") }
    override var prefersStatusBarHidden: Bool { hideBar }
    override var preferredStatusBarUpdateAnimation: UIStatusBarAnimation { .fade }
    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
}

final class NotchSceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: scene)
        window.rootViewController = NotchHostingController(model: IslandModel())
        window.overrideUserInterfaceStyle = .dark
        self.window = window
        window.makeKeyAndVisible()
    }
}

@main final class DynamicNotchV11App: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: "Dynamic Notch", sessionRole: connectingSceneSession.role)
        configuration.sceneClass = UIWindowScene.self
        configuration.delegateClass = NotchSceneDelegate.self
        return configuration
    }
}
SWIFT_V3
plutil -lint DynamicNotch.xcodeproj/project.pbxproj
xcrun swiftc -frontend -parse DynamicNotchV3.swift
