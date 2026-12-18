// ============================================================================
//  DIProVoiceHubVC.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProVoiceHubVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UIDocumentPickerDelegate, AVAudioPlayerDelegate>
//  Layout    : Binary Class @ 0x883720 | Instance Size: 112 bytes
//  Members   : 13 ivars, 17 properties, 61 methods, 25 helper/hook funcs
//  Pref Keys : DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoiceChangerEnabled, DYInsPro_VoiceChangerPitch, DYInsPro_VoiceChangerPreset, DYInsPro_VoiceChangerRate, DYInsPro_VoicePackEnabled, DYInsPro_VoicePackOneShot
//  Class Refs: AVAudioEngine, AVAudioFile, AVAudioPCMBuffer, AVAudioPlayer, AVAudioPlayerNode, AVAudioSession, AVAudioUnitDistortion, AVAudioUnitReverb (+33 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1de3b4..0x1de430] // Refs: NSFileManager
DYVal hook_or_fn_0x1de3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYins_SavedCommentAudio");
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    return r3;
}

// [0x1e29b8..0x1e2a5c] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e29b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(removeItemAtPath:error:), arg0[0x20], 0);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r5 = DYMsg(r4, @selector(isEqualToString:), arg0[0x28]);
    if (!r5) goto label_0x1e2a40;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(removeObjectForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r8 = DYMsg(*(arg0 + 0x30), @selector(reloadAllData));
    return (arg3[0x10])(arg3, 1, @"DYInsPro_ActiveVoicePackRel_v2", 0);
    return arg3;

label_0x1e2a40: ;
    return (DYVal)DYVal();
}

// [0x1e2a5c..0x1e2a8c]
DYVal hook_or_fn_0x1e2a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x30), @selector(promptMoveItemAtFullPath:rel:), arg2, arg3);
    return (arg3[0x10])(arg3, 1, arg2, arg3);
    return arg3;
}

// [0x1e2a8c..0x1e2ac0]
DYVal hook_or_fn_0x1e2a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(confirmDeleteFolder:), arg0[0x20]);
    return (arg3[0x10])(arg3, 1, arg0[0x20], arg3);
    return arg3;
}

// [0x1e2ac0..0x1e2af4]
DYVal hook_or_fn_0x1e2ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(promptRenameFolder:), arg0[0x20]);
    return (arg3[0x10])(arg3, 1, arg0[0x20], arg3);
    return arg3;
}

// [0x1e2af4..0x1e2b98] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e2af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(removeItemAtPath:error:), arg0[0x20], 0);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r5 = DYMsg(r4, @selector(isEqualToString:), arg0[0x28]);
    if (!r5) goto label_0x1e2b7c;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(removeObjectForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r8 = DYMsg(*(arg0 + 0x30), @selector(reloadAllData));
    return (arg3[0x10])(arg3, 1, @"DYInsPro_ActiveVoicePackRel_v2", 0);
    return arg3;

label_0x1e2b7c: ;
    return (DYVal)DYVal();
}

// [0x1e2b98..0x1e2bc8]
DYVal hook_or_fn_0x1e2b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x30), @selector(promptMoveItemAtFullPath:rel:), arg2, arg3);
    return (arg3[0x10])(arg3, 1, arg2, arg3);
    return arg3;
}

// [0x1e2bc8..0x1e2c14] // Refs: NSFileManager
DYVal hook_or_fn_0x1e2bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(removeItemAtPath:error:), arg0[0x20], 0);
    r3 = DYMsg(*(arg0 + 0x28), @selector(reloadAllData));
    return (arg3[0x10])(arg3, 1, arg0[0x20], 0);
    return arg3;
}

// [0x1e2c14..0x1e2d4c] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e2c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x1e2e48(arg3, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"评论收藏");
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r2, 1, 0, 0);
    r5 = DYMsg(arg0[0x20], @selector(stringByDeletingPathExtension));
    r6 = hook_or_fn_0x1e2ec4(r2, r5, r2, 1);
    r7 = hook_or_fn_0x1e301c(arg0[0x28], r6, r2, 1);
    if (!r7) goto label_0x1e2d34;
    r8 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r9 = DYMsg(r6, @selector(lastPathComponent));
    r10 = DYMsg(@"评论收藏", @selector(stringByAppendingPathComponent:), r9);
    r11 = DYMsg(r8, @selector(setObject:forKey:), r10, @"DYInsPro_ActiveVoicePackRel_v2");
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(setBool:forKey:), 1, @"DYInsPro_VoicePackEnabled");
    r14 = DYMsg(*(arg0 + 0x30), @selector(reloadAllData));
    r15 = hook_or_fn_0x1f7510(@"已加入语音包", r6, 1, @"DYInsPro_VoicePackEnabled");
    return (arg3[0x10])(arg3, 1, 1, @"DYInsPro_VoicePackEnabled");
    return arg3;

label_0x1e2d34: ;
    return (DYVal)DYVal();
}

// [0x1e2d4c..0x1e2e48] // Refs: NSArray, NSURL, UIActivityViewController
DYVal hook_or_fn_0x1e2d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    if (!*(arg0 + 0x28)) goto label_0x1e2e2c;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), arg0[0x20]);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r3 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r2, 0);
    r4 = DYMsg(r3, @selector(popoverPresentationController));
    if (!r4) goto label_0x1e2e18;
    r5 = DYMsg(*(arg0 + 0x28), @selector(view));
    r6 = DYMsg(r3, @selector(popoverPresentationController));
    r7 = DYMsg(r6, @selector(setSourceView:), r5);
    r8 = DYMsg(*(arg0 + 0x28), @selector(presentViewController:animated:completion:), r3, 1, 0);
    return (arg3[0x10])(arg3, 1, r3, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1e2e44;
    return arg3;

label_0x1e2e44: ;

label_0x1e2e18: ;
label_0x1e2e2c: ;
    return (DYVal)DYVal();
}

// [0x1e2e48..0x1e2ec4] // Refs: NSFileManager
DYVal hook_or_fn_0x1e2e48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYins_VoicePacks");
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    return r3;
}

// [0x1e2ec4..0x1e301c] // Refs: NSDate, NSFileManager, NSString
DYVal hook_or_fn_0x1e2ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = hook_or_fn_0x1e358c(arg1, @"语音", v30, arg3);
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r1, @selector(stringByAppendingPathExtension:), @"m4a");
    r4 = DYMsg(arg0, @selector(stringByAppendingPathComponent:), r3);
    r5 = DYMsg(r2, @selector(fileExistsAtPath:), r4);
    if (!r5) goto label_0x1e2fa4;

label_0x1e2f58: ;
    if (2 == 0x3e7) goto label_0x1e2fb0;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_%ld.m4a");
    r7 = DYMsg(arg0, @selector(stringByAppendingPathComponent:), r6);
    r8 = DYMsg(r2, @selector(fileExistsAtPath:), r7);
    if (!r8) goto label_0x1e2ffc;
    goto label_0x1e2f58;
    goto label_0x1e2ffc;
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r9, @selector(timeIntervalSince1970));
    r11 = DYMsg(r4, @selector(stringWithFormat:), @"%@_%.0.0f.m4a");
    r12 = DYMsg(arg0, @selector(stringByAppendingPathComponent:), r11);
    return r12;

label_0x1e2fa4: ;
label_0x1e2fb0: ;
label_0x1e2ffc: ;
    return (DYVal)DYVal();
}

// [0x1e301c..0x1e358c] // Refs: AVAudioFile, AVAudioPCMBuffer, NSDictionary, NSFileManager
DYVal hook_or_fn_0x1e301c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30, local_0x38, local_0x58;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1e314c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1e314c;
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(fileExistsAtPath:), arg0);
    if (!r4) goto label_0x1e314c;
    r5 = DYMsg(arg0, @selector(pathExtension));
    r6 = DYMsg(r5, @selector(lowercaseString));
    r7 = DYMsg(r6, @selector(isEqualToString:), @"m4a");
    if ((r7 & 1)) goto label_0x1e30b4;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"aac");
    if (!r8) goto label_0x1e3184;

label_0x1e30b4: ;
    r9 = DYMsg(arg1, @selector(stringByAppendingString:), @".di_cp.m4a");
    r10 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r11 = DYMsg(r10, @selector(removeItemAtPath:error:), r9, 0);
    r12 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r13 = DYMsg(r12, @selector(copyItemAtPath:toPath:error:), arg0, r9, 0);
    if (!r13) goto label_0x1e3178;
    r14 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r15 = DYMsg(r14, @selector(removeItemAtPath:error:), arg1, 0);
    r16 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r17 = DYMsg(r16, @selector(moveItemAtPath:toPath:error:), r9, arg1, 0);
    goto label_0x1e317c;

label_0x1e314c: ;
    if (stack_chk_guard != v8) goto label_0x1e3588;
    return 0;

label_0x1e3178: ;

label_0x1e317c: ;
    goto label_0x1e357c;
    r18 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), arg0);
    r19 = DYMsg(DYMsg(objc_getClass("AVAudioFile"), @selector(alloc)), @selector(initForReading:error:), r18, &local_0x30);
    if (0) goto label_0x1e3574;
    if (!r19) goto label_0x1e3574;
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x1e3250;
    r21 = DYMsg(arg1, @selector(stringByAppendingString:), @".di_enc.m4a");
    r22 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r23 = DYMsg(r22, @selector(removeItemAtPath:error:), r21, 0);
    r24 = DYMsg(r19, @selector(processingFormat));
    r25 = DYMsg(r24, @selector(sampleRate));
    if (d0 <= 0.0) goto label_0x1e325c;
    r26 = DYMsg(r19, @selector(processingFormat));
    r27 = DYMsg(r26, @selector(sampleRate));
    goto label_0x1e3264;

label_0x1e3250: ;
    goto label_0x1e3574;

label_0x1e325c: ;
    r28 = DYMsg(r19, @selector(processingFormat));
    r29 = DYMsg(r28, @selector(channelCount));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), ((r29 < 2) ? 1 : (1 + 1)));
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x38, 4);
    r33 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), 0);
    r34 = DYMsg(r19, @selector(processingFormat));
    r35 = DYMsg(r34, @selector(commonFormat));
    r36 = DYMsg(r19, @selector(processingFormat));
    r37 = DYMsg(r36, @selector(isInterleaved));
    r38 = DYMsg(DYMsg(objc_getClass("AVAudioFile"), @selector(alloc)), @selector(initForWriting:settings:commonFormat:interleaved:error:), r33, r32, r35, r37, &local_0x28);
    if (0) goto label_0x1e3478;
    if (!r38) goto label_0x1e3478;
    r39 = DYMsg(r19, @selector(processingFormat));
    r40 = DYMsg(DYMsg(objc_getClass("AVAudioPCMBuffer"), @selector(alloc)), @selector(initWithPCMFormat:frameCapacity:), r39, 0x2000);

label_0x1e33e0: ;
    r41 = DYMsg(r19, @selector(framePosition));
    r42 = DYMsg(r19, @selector(length));
    if (r41 >= r42) goto label_0x1e3484;
    r43 = DYMsg(r19, @selector(readIntoBuffer:error:), r40, &local_0x20);
    if (!r43) goto label_0x1e3480;
    r44 = DYMsg(r40, @selector(frameLength));
    if (!r44) goto label_0x1e3480;
    r45 = DYMsg(r38, @selector(writeFromBuffer:error:), r40, &local_0x18);
    if ((r45 & 1)) goto label_0x1e33e0;
    r46 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r47 = DYMsg(r46, @selector(removeItemAtPath:error:), 0, 0);
    goto label_0x1e355c;

label_0x1e3478: ;
    goto label_0x1e3568;

label_0x1e3480: ;
    r48 = DYMsg(r46[0xda8], @selector(defaultManager));
    r49 = DYMsg(r48, @selector(fileExistsAtPath:), 0);
    if (!(r49 & 1)) goto label_0x1e3538;
    r50 = DYMsg(r46[0xda8], @selector(defaultManager));
    r51 = DYMsg(r50, @selector(attributesOfItemAtPath:error:), 0, 0);
    r52 = DYMsg(r51, @selector(fileSize));
    if (r52 <= 0x7f) goto label_0x1e3540;
    r53 = DYMsg(r46[0xda8], @selector(defaultManager));
    r54 = DYMsg(r53, @selector(removeItemAtPath:error:), arg1, 0);
    r55 = DYMsg(r46[0xda8], @selector(defaultManager));
    r56 = DYMsg(r55, @selector(moveItemAtPath:toPath:error:), 0, arg1, 0);
    goto label_0x1e355c;

label_0x1e3540: ;
    r57 = DYMsg(r55[0xda8], @selector(defaultManager));
    r58 = DYMsg(r57, @selector(removeItemAtPath:error:), r56, 0);

label_0x1e357c: ;
    goto label_0x1e3150;

label_0x1e3588: ;

label_0x1e3150: ;
label_0x1e3184: ;
label_0x1e3264: ;
label_0x1e3484: ;
label_0x1e3538: ;
label_0x1e355c: ;
label_0x1e3568: ;
label_0x1e3574: ;
    return (DYVal)DYVal();
}

// [0x1e358c..0x1e36f0] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x1e358c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e35e0;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    goto label_0x1e35e8;

label_0x1e35e0: ;
    r5 = DYMsg(@"", @selector(length));
    if (!r5) goto label_0x1e36d0;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/\\:*?\"<>|\r\n");
    r7 = DYMsg(@"", @selector(componentsSeparatedByCharactersInSet:), r6);
    r8 = DYMsg(r7, @selector(componentsJoinedByString:), @"_");
    r9 = DYMsg(r8, @selector(hasPrefix:), @".");
    if (!r9) goto label_0x1e3668;
    r10 = DYMsg(r8, @selector(substringFromIndex:), 1);
    goto label_0x1e363c;

label_0x1e3668: ;
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r12 = DYMsg(r10, @selector(stringByTrimmingCharactersInSet:), r11);
    r13 = DYMsg(r12, @selector(length));
    if (r13 < 49) goto label_0x1e36b8;
    r14 = DYMsg(r12, @selector(substringToIndex:), 48);
    r15 = DYMsg(r14, @selector(length));
    goto label_0x1e36d8;
    return arg1;

label_0x1e35e8: ;
label_0x1e363c: ;
label_0x1e36b8: ;
label_0x1e36d0: ;
label_0x1e36d8: ;
    return (DYVal)DYVal();
}

// [0x1e36f0..0x1e3704]
DYVal hook_or_fn_0x1e36f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x1e3700;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x1e3700: ;
    return v0;
}

// [0x1e3704..0x1e3718]
DYVal hook_or_fn_0x1e3704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x1e3714;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x1e3714: ;
    return v0;
}

// [0x1e3718..0x1e37bc] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e3718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1e37a8;
    r4 = hook_or_fn_0x1e2e48(r3, arg1, @"DYInsPro_ActiveVoicePackRel_v2", arg3);
    r5 = DYMsg(r4, @selector(stringByAppendingPathComponent:), r2);
    r6 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r7 = DYMsg(r6, @selector(fileExistsAtPath:), r5);
    goto label_0x1e37ac;

label_0x1e37a8: ;
    return 0;

label_0x1e37ac: ;
    return (DYVal)DYVal();
}

// [0x1e37bc..0x1e3800] // Keys: DYInsPro_VoicePackEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e37bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e37f8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_VoicePackEnabled");

label_0x1e37f8: ;
    return v0;
}

// [0x1e3800..0x1e383c] // Keys: DYInsPro_VoicePackOneShot | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e3800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsPro_VoicePackOneShot");
    return r2;
}

// [0x1e383c..0x1e3880] // Keys: DYInsPro_VoiceChangerEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e383c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e3878;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_VoiceChangerEnabled");

label_0x1e3878: ;
    return v0;
}

// [0x1e3880..0x1e38e8] // Keys: DYInsPro_VoiceChangerPreset | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e3880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsPro_VoiceChangerPreset");
    if (!r2) goto label_0x1e38d4;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsPro_VoiceChangerPreset");
    goto label_0x1e38d8;

label_0x1e38d4: ;
    return 1;

label_0x1e38d8: ;
    return (DYVal)DYVal();
}

// [0x1e38e8..0x1e39b8] // Refs: AVURLAsset, NSFileManager, NSURL
DYVal hook_or_fn_0x1e38e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, tmp8;
    DYVal local_0x8;
    DYVal v30, v9;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1e39a8;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r2, @selector(fileExistsAtPath:), arg0);
    if (!r3) goto label_0x1e39a8;
    r4 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), arg0);
    r5 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), r4, 0);
    if (!r5) goto label_0x1e3970;
    r6 = DYMsg(r5, @selector(duration));
    goto label_0x1e3974;
    r7 = DYCallSDK(CMTimeGetSeconds, &local_0x8, v30, r4, 0);
    tmp8 = ((v9 != 0x7ff0000000000000) ? ((&local_0x8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    return arg0;

label_0x1e3970: ;
label_0x1e3974: ;
label_0x1e39a8: ;
    return (DYVal)DYVal();
}

// [0x1e39b8..0x1e3a38] // Keys: DYInsPro_VoiceChangerPitch | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e39b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsPro_VoiceChangerPitch");
    if (!r2) goto label_0x1e3a24;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsPro_VoiceChangerPitch");
    goto label_0x1e3a28;

label_0x1e3a24: ;
    return r1;

label_0x1e3a28: ;
    return (DYVal)DYVal();
}

// [0x1e3a38..0x1e3ac4] // Keys: DYInsPro_VoiceChangerRate | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e3a38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsPro_VoiceChangerRate");
    if (!r2) goto label_0x1e3ab0;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsPro_VoiceChangerRate");
    goto label_0x1e3ab4;

label_0x1e3ab0: ;
    return r1;

label_0x1e3ab4: ;
    return (DYVal)DYVal();
}

// [0x1e3ac4..0x1e4408] // Refs: AVAudioEngine, AVAudioFile, AVAudioPCMBuffer, AVAudioPlayerNode
DYVal hook_or_fn_0x1e3ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal local_0x60, local_0x68, local_0x70, local_0x78, local_0x80, local_0x88, local_0x90, local_0xb0;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d11 = 0.0, d12 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1e3be0;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1e3be0;
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(fileExistsAtPath:), arg0);
    if (!r4) goto label_0x1e3be0;
    r5 = hook_or_fn_0x1e3880(r3, arg1, arg0, arg3);
    if ((r5 - 1) > 5) goto label_0x1e3b70;

label_0x1e3b70: ;
    r6 = hook_or_fn_0x1e39b8();
    r7 = hook_or_fn_0x1e3a38(r6);
    if ((d8 * (d11 + d0)) <= d12) goto label_0x1e3c0c;
    if ((d8 + -1) <= 0.01.0f) goto label_0x1e3c0c;

label_0x1e3be0: ;
    if (stack_chk_guard != v8) goto label_0x1e4404;
    return 0;

label_0x1e3c0c: ;
    r8 = DYCallSDK(NSTemporaryDirectory);
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r9, @selector(timeIntervalSince1970));
    r11 = DYMsg(arg0, @selector(pathExtension));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x1e3c78;
    r13 = DYMsg(arg0, @selector(pathExtension));
    goto label_0x1e3c80;

label_0x1e3c78: ;

label_0x1e3c80: ;
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"di_vsrc_%.0.0f.%@");
    r15 = DYMsg(r8, @selector(stringByAppendingPathComponent:), r14);
    if (!r12) goto label_0x1e3cbc;
    r16 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r17 = DYMsg(r16, @selector(removeItemAtPath:error:), r15, 0);
    r18 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r19 = DYMsg(r18, @selector(copyItemAtPath:toPath:error:), arg0, r15, 0);
    if (!r19) goto label_0x1e3f98;
    r20 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r15);
    r21 = DYMsg(DYMsg(objc_getClass("AVAudioFile"), @selector(alloc)), @selector(initForReading:error:), r20, &local_0x88);
    if (0) goto label_0x1e3fa0;
    if (!r21) goto label_0x1e3fa0;
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x1e3fa0;
    r23 = DYMsg(objc_getClass("AVAudioEngine"), @selector(new));
    r24 = DYMsg(objc_getClass("AVAudioPlayerNode"), @selector(new));
    r25 = DYMsg(objc_getClass("AVAudioUnitTimePitch"), @selector(new));
    r26 = DYMsg(r25, @selector(setPitch:), r20);
    r27 = DYMsg(r25, @selector(setRate:), r20);
    r28 = DYMsg(objc_getClass("AVAudioUnitReverb"), @selector(new));
    r29 = DYMsg(r28, @selector(loadFactoryPreset:), 3);
    r30 = DYMsg(r28, @selector(setWetDryMix:), 3);
    r31 = DYMsg(objc_getClass("AVAudioUnitDistortion"), @selector(new));
    r32 = DYMsg(r31, @selector(loadFactoryPreset:), 20);
    r33 = DYMsg(r31, @selector(setWetDryMix:), 20);
    r34 = DYMsg(r23, @selector(attachNode:), r24);
    r35 = DYMsg(r23, @selector(attachNode:), r25);
    r36 = DYMsg(r23, @selector(attachNode:), r28);
    r37 = DYMsg(r23, @selector(attachNode:), r31);
    r38 = DYMsg(r21, @selector(processingFormat));
    r39 = DYMsg(r23, @selector(connect:to:format:), r24, r25, r38);
    r40 = DYMsg(r23, @selector(connect:to:format:), r25, r28, r38);
    r41 = DYMsg(r23, @selector(connect:to:format:), r28, r31, r38);
    r42 = DYMsg(r23, @selector(mainMixerNode));
    r43 = DYMsg(r23, @selector(connect:to:format:), r31, r42, r38);
    r44 = DYMsg(r24, @selector(scheduleFile:atTime:completionHandler:), r21, 0, 0);
    r45 = DYMsg(r23, @selector(enableManualRenderingMode:format:maximumFrameCount:error:), 0, r38, 0x1000, &local_0x80);
    if (!(r45 & 1)) goto label_0x1e3fc0;
    r46 = DYMsg(r23, @selector(startAndReturnError:), &local_0x78);
    if (!(r46 & 1)) goto label_0x1e3fe0;
    r47 = DYMsg(r24, @selector(play));
    r48 = DYCallSDK(NSTemporaryDirectory, r47, &local_0x78, r38);
    r49 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r50 = DYMsg(r49, @selector(timeIntervalSince1970));
    r51 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"di_vdst_%.0.0f.m4a");
    r52 = DYMsg(r48, @selector(stringByAppendingPathComponent:), r51);
    r53 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r54 = DYMsg(r53, @selector(removeItemAtPath:error:), r52, 0);
    r55 = DYMsg(r38, @selector(sampleRate));
    if ((d0 * d12) <= 0.0) goto label_0x1e4008;
    r56 = DYMsg(r38, @selector(sampleRate));
    goto label_0x1e4010;

label_0x1e3f98: ;
    goto label_0x1e4378;

label_0x1e3fa0: ;
    r57 = DYMsg(r52[0xda8], @selector(defaultManager));
    r58 = DYMsg(r57, @selector(removeItemAtPath:error:), r15, 0);
    goto label_0x1e436c;
    r59 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r60 = DYMsg(r59, @selector(removeItemAtPath:error:), r15, 0);
    goto label_0x1e4354;

label_0x1e3fe0: ;
    r61 = DYMsg(r52[0xda8], @selector(defaultManager));
    r62 = DYMsg(r61, @selector(removeItemAtPath:error:), r15, 0);
    goto label_0x1e4354;

label_0x1e4008: ;

label_0x1e4010: ;
    r63 = DYMsg(r61, @selector(channelCount));
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r65 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), ((r63 < 2) ? 1 : (1 + 1)));
    r66 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb0, &local_0x90, 4);
    r67 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r52);
    r68 = DYMsg(r23, @selector(manualRenderingFormat));
    r69 = DYMsg(r68, @selector(commonFormat));
    r70 = DYMsg(r23, @selector(manualRenderingFormat));
    r71 = DYMsg(r70, @selector(isInterleaved));
    r72 = DYMsg(DYMsg(objc_getClass("AVAudioFile"), @selector(alloc)), @selector(initForWriting:settings:commonFormat:interleaved:error:), r67, r66, r69, r71, &local_0x70);
    if (0) goto label_0x1e424c;
    if (!r72) goto label_0x1e424c;
    r73 = DYMsg(r23, @selector(manualRenderingFormat));
    r74 = DYMsg(r23, @selector(manualRenderingMaximumFrameCount));
    r75 = DYMsg(DYMsg(objc_getClass("AVAudioPCMBuffer"), @selector(alloc)), @selector(initWithPCMFormat:frameCapacity:), r73, r74);
    r76 = DYMsg(r21, @selector(length));

label_0x1e41d0: ;
    if (r63 <= 2) goto label_0x1e4274;
    r77 = DYMsg(r75, @selector(frameCapacity));
    r78 = DYMsg(r23, @selector(renderOffline:toBuffer:error:), ((r63 < 2) ? ((objc_getClass("TKKSChatBackingState") + 0x5c0000) - 0) : r77), r75, &local_0x68);
    if (r78) goto label_0x1e4260;
    r79 = DYMsg(r72, @selector(writeFromBuffer:error:), r75, &local_0x60);
    if (!r79) goto label_0x1e427c;
    r80 = DYMsg(r75, @selector(frameLength));
    goto label_0x1e41d0;

label_0x1e424c: ;
    r81 = DYMsg(r23, @selector(stop));
    goto label_0x1e4318;

label_0x1e4260: ;
    goto label_0x1e4280;

label_0x1e4274: ;
    goto label_0x1e4280;

label_0x1e427c: ;

label_0x1e4280: ;
    r82 = DYMsg(r24, @selector(stop));
    r83 = DYMsg(r23, @selector(stop));
    r84 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r85 = DYMsg(r84, @selector(removeItemAtPath:error:), r15, 0);
    if (!0) goto label_0x1e4308;
    r86 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r87 = DYMsg(r86, @selector(attributesOfItemAtPath:error:), r52, 0);
    r88 = DYMsg(r87, @selector(fileSize));
    if (r88 >= 0x80) goto label_0x1e4380;
    goto label_0x1e4314;

label_0x1e4308: ;

label_0x1e4314: ;

label_0x1e4318: ;

label_0x1e431c: ;
    r89 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r90 = DYMsg(r89, @selector(removeItemAtPath:error:), r52, 0);

label_0x1e4344: ;
    goto label_0x1e3be4;

label_0x1e4380: ;
    r91 = DYMsg(r23[0xda8], @selector(defaultManager));
    r92 = DYMsg(r91, @selector(removeItemAtPath:error:), arg1, 0);
    r93 = DYMsg(r23[0xda8], @selector(defaultManager));
    r94 = DYMsg(r93, @selector(moveItemAtPath:toPath:error:), @selector(iconOnlyMode), arg1, 0);
    if (!(r94 & 1)) goto label_0x1e43d4;
    goto label_0x1e4344;

label_0x1e43d4: ;
    r95 = DYMsg(r23[0xda8], @selector(defaultManager));
    r96 = DYMsg(r95, @selector(copyItemAtPath:toPath:error:), @selector(iconOnlyMode), arg1, 0);
    goto label_0x1e431c;

label_0x1e4404: ;

label_0x1e3be4: ;
label_0x1e3cbc: ;
label_0x1e3fc0: ;
label_0x1e4354: ;
label_0x1e436c: ;
label_0x1e4378: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProVoiceHubVC

@implementation DIProVoiceHubVC

// [0x1de430..0x1de45c]
- (BOOL)isFolderSubpage {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(currentFolder));
    r2 = DYMsg(r1, @selector(length));
    return (r2 != 0);
}

// [0x1de45c..0x1de510]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProVoiceHubVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(interactivePopGestureRecognizer));
    r6 = DYMsg(r5, @selector(setDelegate:), 0);
    r7 = DYMsg(self, @selector(navigationController));
    r8 = DYMsg(r7, @selector(interactivePopGestureRecognizer));
    r9 = DYMsg(r8, @selector(setEnabled:), 1);
    r10 = DYMsg(self, @selector(reloadAllData));
    return;
}

// [0x1de510..0x1df034]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal local_0xe8, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v29, v3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProVoiceHubVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(setTintColor:), r3);
    if (g_data_0x88bab0 != -1) goto label_0x1df018;

label_0x1de590: ;
    r6 = DYMsg(self, @selector(isFolderSubpage));
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), ((r6 != 0) ? DYVal(@"+ 导入" ) : DYVal(@"+ 添加")), self, (*((r6 != 0) ? @selector(onFolderImportTap) : @selector(onRightAdd))));
    self->_rightActionBtn = r7;
    r8 = DYMsg(self, @selector(packListOnlySheet));
    if (!r8) goto label_0x1de748;
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r11 = DYMsg(r9, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r13 = DYMsg(r12, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, self);
    r15 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r6 != 0) ? DYVal(@"chevron.left" ) : DYVal(@"xmark")), r14);
    r16 = DYMsg(r15, @selector(imageWithRenderingMode:), 2);
    r17 = DYMsg(r12, @selector(setImage:forState:), r16, 0);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r19 = DYMsg(r12, @selector(setTintColor:), r18);
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r21 = DYMsg(r12, @selector(setBackgroundColor:), r20);
    r22 = DYMsg(r12, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 15);
    r24 = DYMsg(r12, @selector(addTarget:action:forControlEvents:), self, @selector(onClose), 64);
    r25 = DYMsg(r9, @selector(addSubview:), r12);
    r26 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r27 = DYMsg(r26, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    if (!r6) goto label_0x1de768;
    r28 = DYMsg(self, @selector(currentFolder));
    goto label_0x1de790;

label_0x1de748: ;
    if (!r6) goto label_0x1deb60;
    r29 = DYMsg(self, @selector(currentFolder));
    goto label_0x1deb68;

label_0x1de768: ;
    r30 = DYMsg(v0, @selector(customSheetTitle));
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x1df008;
    r32 = DYMsg(self, @selector(customSheetTitle));

label_0x1de790: ;

label_0x1de794: ;
    r33 = DYMsg(r26, @selector(setText:), r32);
    if (!objc_getClass("DAITheme")) goto label_0x1de7a4;

label_0x1de7a4: ;
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r35 = DYMsg(r26, @selector(setFont:), r34);
    r36 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r37 = DYMsg(r26, @selector(setTextColor:), r36);
    r38 = DYMsg(r26, @selector(setTextAlignment:), 1);
    r39 = DYMsg(r9, @selector(addSubview:), r26);
    r40 = DYMsg(self->_rightActionBtn, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r41 = DYMsg(r9, @selector(addSubview:), self->_rightActionBtn);
    r42 = DYMsg(r12, @selector(leadingAnchor));
    r43 = DYMsg(r9, @selector(leadingAnchor));
    r44 = DYMsg(r42, @selector(constraintEqualToAnchor:constant:), r43, v3);
    r45 = DYMsg(r12, @selector(centerYAnchor));
    r46 = DYMsg(r9, @selector(centerYAnchor));
    r47 = DYMsg(r45, @selector(constraintEqualToAnchor:constant:), r46, v3);
    r48 = DYMsg(r12, @selector(widthAnchor));
    r49 = DYMsg(r48, @selector(constraintEqualToConstant:), r46);
    r50 = DYMsg(r12, @selector(heightAnchor));
    r51 = DYMsg(r50, @selector(constraintEqualToConstant:), r46);
    r52 = DYMsg(r26, @selector(centerXAnchor));
    r53 = DYMsg(r9, @selector(centerXAnchor));
    r54 = DYMsg(r52, @selector(constraintEqualToAnchor:), r53);
    r55 = DYMsg(r26, @selector(centerYAnchor));
    r56 = DYMsg(r12, @selector(centerYAnchor));
    r57 = DYMsg(r55, @selector(constraintEqualToAnchor:), r56);
    r58 = DYMsg(r26, @selector(leadingAnchor));
    r59 = DYMsg(r12, @selector(trailingAnchor));
    r60 = DYMsg(r58, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r59, v3);
    r61 = DYMsg(r26, @selector(trailingAnchor));
    r62 = DYMsg(self->_rightActionBtn, @selector(leadingAnchor));
    r63 = DYMsg(r61, @selector(constraintLessThanOrEqualToAnchor:constant:), r62, v3);
    r64 = DYMsg(self->_rightActionBtn, @selector(trailingAnchor));
    r65 = DYMsg(r9, @selector(trailingAnchor));
    r66 = DYMsg(r64, @selector(constraintEqualToAnchor:constant:), r65, v3);
    r67 = DYMsg(self->_rightActionBtn, @selector(centerYAnchor));
    r68 = DYMsg(r12, @selector(centerYAnchor));
    r69 = DYMsg(r67, @selector(constraintEqualToAnchor:), r68);
    r70 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 10);
    r71 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r70);
    self->_topBarView = r9;
    r72 = DYMsg(self, @selector(view));
    r73 = DYMsg(r72, @selector(addSubview:), self->_topBarView);
    goto label_0x1ded90;

label_0x1deb60: ;

label_0x1deb68: ;
    r74 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 1);
    r75 = DYMsg(r14, @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"评论语音中心", r74);
    self->_topBarView = r75;
    if (!r6) goto label_0x1debb4;

label_0x1debb4: ;
    r76 = DYMsg(self, @selector(view));
    r77 = DYMsg(r76, @selector(addSubview:), self->_topBarView);
    r78 = DYMsg(self->_topBarView, @selector(topAnchor));
    r79 = DYMsg(self, @selector(view));
    r80 = DYMsg(r79, @selector(topAnchor));
    r81 = DYMsg(r78, @selector(constraintEqualToAnchor:), r80);
    r82 = DYMsg(self->_topBarView, @selector(leadingAnchor));
    r83 = DYMsg(self, @selector(view));
    r84 = DYMsg(r83, @selector(leadingAnchor));
    r85 = DYMsg(r82, @selector(constraintEqualToAnchor:), r84);
    r86 = DYMsg(self->_topBarView, @selector(trailingAnchor));
    r87 = DYMsg(self, @selector(view));
    r88 = DYMsg(r87, @selector(trailingAnchor));
    r89 = DYMsg(r86, @selector(constraintEqualToAnchor:), r88);
    r90 = DYMsg(self->_topBarView, @selector(bottomAnchor));
    r91 = DYMsg(self, @selector(view));
    r92 = DYMsg(r91, @selector(safeAreaLayoutGuide));
    r93 = DYMsg(r92, @selector(topAnchor));
    r94 = DYMsg(r90, @selector(constraintEqualToAnchor:constant:), r93, v3);
    r95 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd8), 4);
    r96 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r95);
    r97 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"语音包列表", @"AI 变声", @"已保存语音"]);
    self->_tabSeg = r97;
    r98 = DYMsg(self, @selector(packListOnlySheet));
    if (!(self->_tabSeg & 1)) goto label_0x1deddc;
    goto label_0x1dedf4;

label_0x1deddc: ;
    r99 = DYMsg(self, @selector(initialTab));

label_0x1dedf4: ;
    r100 = DYMsg(self->_tabSeg, @selector(setSelectedSegmentIndex:), v2);
    r101 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r102 = DYMsg(self->_tabSeg, @selector(setBackgroundColor:), r101);
    r103 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r104 = DYMsg(self->_tabSeg, @selector(setSelectedSegmentTintColor:), r103);
    r105 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r106 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r103, v3);
    r107 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe8), (v29 - 0xf8), 2);
    r108 = DYMsg(self->_tabSeg, @selector(setTitleTextAttributes:forState:), r107, 0);
    r109 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r110 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r107, 0);
    r111 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xf8, &local_0xe8, 2);
    r112 = DYMsg(self->_tabSeg, @selector(setTitleTextAttributes:forState:), r111, 4);
    r113 = DYMsg(self->_tabSeg, @selector(addTarget:action:forControlEvents:), self, @selector(onTabChange), 0x1000);
    r114 = DYMsg(self, @selector(packListOnlySheet));
    r115 = DYMsg(self->_tabSeg, @selector(setHidden:), self);
    r116 = DYMsg(self, @selector(view));
    r117 = DYMsg(r116, @selector(addSubview:), self->_tabSeg);
    r118 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @selector(onTabChange));
    self->_tableView = r118;
    r119 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), self->_tableView);
    r120 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r121 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r122 = DYMsg(self->_tableView, @selector(setSectionFooterHeight:), self);
    r123 = DYMsg(self, @selector(view));
    r124 = DYMsg(r123, @selector(addSubview:), self->_tableView);
    r125 = DYMsg(self, @selector(view));
    r126 = DYMsg(r125, @selector(bringSubviewToFront:), self->_topBarView);
    r127 = DYMsg(self, @selector(reloadAllData));
    if (stack_chk_guard != 0) goto label_0x1df030;
    return;

label_0x1df008: ;
    goto label_0x1de794;

label_0x1df018: ;
    r128 = DYCallSDK(dispatch_once, 0x88bab0, __global_block_0x1e56f0);
    goto label_0x1de590;

label_0x1df030: ;

label_0x1ded90: ;
    return;
}

// [0x1df034..0x1df1bc]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProVoiceHubVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self, @selector(packListOnlySheet));
    r9 = DYMsg(self, @selector(topBarView));
    if (!r8) goto label_0x1df0e4;
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(0.0, 4, d2, 56));
    r11 = DYMsg(self, @selector(topBarView));
    r12 = DYMsg(r11, @selector(frame));
    r13 = DYCallSDK(CGRectGetMaxY, r12, @selector(viewDidLayoutSubviews));
    goto label_0x1df18c;
    r14 = DYMsg(r11, @selector(frame));
    r15 = DYCallSDK(CGRectGetMaxY, r14, @selector(viewDidLayoutSubviews));
    if (d10 <= 44) goto label_0x1df11c;
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(safeAreaInsets));

label_0x1df11c: ;
    r18 = DYMsg(self, @selector(isFolderSubpage));
    if (!r18) goto label_0x1df134;
    goto label_0x1df190;

label_0x1df134: ;
    r19 = DYMsg(self, @selector(tabSeg));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(16, 120, d2, 34));
    r21 = DYMsg(self, @selector(tabSeg));
    r22 = DYMsg(r21, @selector(frame));
    r23 = DYCallSDK(CGRectGetMaxY, r22);

label_0x1df190: ;
    r24 = DYMsg(self, @selector(tableView));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    return;

label_0x1df0e4: ;
label_0x1df18c: ;
    return;
}

// [0x1df1bc..0x1df1ec]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProVoiceHubVC")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(stopPlayback));
    return;
}

// [0x1df1ec..0x1df2d0]
- (void)onClose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x1df278;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x1df278;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    return;

label_0x1df278: ;
    r7 = DYMsg(r5, @selector(stopPlayback));
    r8 = DYMsg(r5, @selector(onPickAudioPath));
    r9 = DYMsg(r5, @selector(setOnPickAudioPath:), 0);
    r10 = DYMsg(r5, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);
    return;
}

// [0x1df2d0..0x1df328]
- (void)onTabChange {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(tabSeg));
    r2 = DYMsg(r1, @selector(selectedSegmentIndex));
    r3 = DYMsg(self, @selector(rightActionBtn));
    r4 = DYMsg(r3, @selector(setHidden:), (r2 != 0));
    DYMsg(self, @selector(reloadAllData));
    return;
}

// [0x1df328..0x1df468]
- (id)allRootFolderNames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50, local_0xf;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x1e2e48(v30);
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(r2, @selector(contentsOfDirectoryAtPath:error:), r1, 0);
    r5 = DYMsg(r4, @selector(sortedArrayUsingSelector:), @selector(localizedStandardCompare:));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r6) goto label_0x1df440;

label_0x1df3c4: ;
    if ((*DYVal(v8)) == @selector(liveBadgeGrad)) goto label_0x1df3d4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @".");
    if ((r8 & 1)) goto label_0x1df42c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"_");
    if ((r9 & 1)) goto label_0x1df42c;
    r10 = DYMsg(r1, @selector(stringByAppendingPathComponent:), (*DYVal(v8))[0]);
    r11 = DYMsg(r2, @selector(fileExistsAtPath:isDirectory:), r10, &local_0xf);
    if (0 != 1) goto label_0x1df42c;
    r12 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x1df3c8;
    r13 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x1df3c4;
    if (stack_chk_guard != 0) goto label_0x1df464;
    return r3;

label_0x1df464: ;

label_0x1df3c8: ;
label_0x1df3d4: ;
label_0x1df42c: ;
label_0x1df440: ;
    return (id)DYVal();
}

// [0x1df468..0x1df73c]
- (id)firstAvailablePackFullPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x110, local_0x190, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    r1 = hook_or_fn_0x1e2e48(self, v30);
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff"]);
    r4 = DYMsg(self, @selector(fileItems));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r5) goto label_0x1df548;

label_0x1df4fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1df50c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x1df50c: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"full");
    r8 = DYMsg(r7, @selector(length));
    if (r8) goto label_0x1df6e8;
    if ((0 + 1) < r5) goto label_0x1df500;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r9) goto label_0x1df4fc;
    r10 = DYMsg(self, @selector(allRootFolderNames));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (!r11) goto label_0x1df6e0;

label_0x1df588: ;

label_0x1df594: ;
    if ((*DYVal(v8)) == v9) goto label_0x1df5a4;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x1df5a4: ;
    r13 = DYMsg(r1, @selector(stringByAppendingPathComponent:), v8[0]);
    r14 = DYMsg(r2, @selector(contentsOfDirectoryAtPath:error:), r13, 0);
    r15 = DYMsg(r14, @selector(sortedArrayUsingSelector:), v8[0x280]);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r16) goto label_0x1df6a8;

label_0x1df608: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1df618;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x1df618: ;
    r18 = DYMsg(v8[0], @selector(hasPrefix:), @".");
    if ((r18 & 1)) goto label_0x1df660;
    r19 = DYMsg(v8[0], @selector(pathExtension));
    r20 = DYMsg(r19, @selector(lowercaseString));
    r21 = DYMsg(r3, @selector(containsObject:), r20);
    if (r21) goto label_0x1df684;
    if ((0 + 1) < r16) goto label_0x1df60c;
    r22 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r22) goto label_0x1df608;
    goto label_0x1df6ac;

label_0x1df684: ;
    r23 = DYMsg((0 + 1), @selector(stringByAppendingPathComponent:), v8[0]);
    goto label_0x1df6ac;

label_0x1df6a8: ;
    if (!1) goto label_0x1df708;
    if ((v8[0] + 1) < v8) goto label_0x1df594;
    r24 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (r24) goto label_0x1df588;

label_0x1df6e0: ;
    goto label_0x1df710;

label_0x1df6e8: ;
    r25 = DYMsg((v8[0] + 1), @selector(objectForKeyedSubscript:), @"full");
    goto label_0x1df710;

label_0x1df708: ;
    if (stack_chk_guard != v8) goto label_0x1df738;
    return r23;

label_0x1df738: ;

label_0x1df500: ;
label_0x1df548: ;
label_0x1df60c: ;
label_0x1df660: ;
label_0x1df6ac: ;
label_0x1df710: ;
    return (id)DYVal();
}

// [0x1df73c..0x1dfda8]
- (void)reloadAllData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x130, local_0x148, local_0x160, local_0x170, local_0x180, local_0x200, local_0x280, local_0x60, local_0xaf, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v23, v29, v8, v9;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    r2 = DYMsg(self, @selector(packListOnlySheet));
    if (!(v23 & 1)) goto label_0x1df778;
    goto label_0x1df794;

label_0x1df778: ;
    r3 = DYMsg(self, @selector(tabSeg));
    r4 = DYMsg(r3, @selector(selectedSegmentIndex));

label_0x1df794: ;
    r5 = DYMsg(self, @selector(rightActionBtn));
    r6 = DYMsg(r5, @selector(setHidden:), (r4 != 0));
    if ((v23 & 1)) goto label_0x1df7b4;

label_0x1df7b4: ;
    r7 = hook_or_fn_0x1e2e48();
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff"]);
    if (!(r1 & 1)) goto label_0x1df9c4;
    r10 = DYMsg(self, @selector(currentFolder));
    r11 = DYMsg(r7, @selector(stringByAppendingPathComponent:), r10);
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r13 = DYMsg(r8, @selector(contentsOfDirectoryAtPath:error:), r11, 0);
    r14 = DYMsg(r13, @selector(sortedArrayUsingSelector:), @selector(localizedStandardCompare:));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r15) goto label_0x1df9bc;

label_0x1df898: ;

label_0x1df89c: ;
    if ((*DYVal(v8)) == @selector(liveBadgeGrad)) goto label_0x1df8ac;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x1df8ac: ;
    r17 = DYMsg(v8[0], @selector(hasPrefix:), @".");
    if ((r17 & 1)) goto label_0x1df9a0;
    r18 = DYMsg(v8[0], @selector(pathExtension));
    r19 = DYMsg(r18, @selector(lowercaseString));
    r20 = DYMsg(r9, @selector(containsObject:), r19);
    if (!r20) goto label_0x1df9a0;
    r21 = DYMsg(r11, @selector(stringByAppendingPathComponent:), v8[0]);
    r22 = DYMsg(r21, @selector(currentFolder));
    r23 = DYMsg(r22, @selector(stringByAppendingPathComponent:), v8[0]);
    r24 = DYMsg(v8[0], @selector(stringByDeletingPathExtension));
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf8), &local_0x280, 3);
    r26 = DYMsg(r12, @selector(addObject:), r25);
    if ((0 + 1) < r15) goto label_0x1df89c;
    r27 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r27) goto label_0x1df898;
    goto label_0x1dfce4;

label_0x1df9c4: ;
    r28 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r29 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r30 = DYMsg(r24, @selector(contentsOfDirectoryAtPath:error:), r27, 0);
    r31 = DYMsg(r30, @selector(sortedArrayUsingSelector:), @selector(localizedStandardCompare:));
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x200, 16);
    if (!r32) goto label_0x1dfce0;

label_0x1dfa5c: ;

label_0x1dfa64: ;
    if ((*DYVal(v8)) == @selector(liveBadgeGrad)) goto label_0x1dfa80;
    r33 = DYCallSDK(objc_enumerationMutation, r31);

label_0x1dfa80: ;
    r34 = DYMsg(v8[v9], @selector(hasPrefix:), @".");
    if ((r34 & 1)) goto label_0x1dfcb8;
    r35 = DYMsg(v8[v9], @selector(hasPrefix:), @"_");
    if ((r35 & 1)) goto label_0x1dfcb8;
    r36 = DYMsg(r27, @selector(stringByAppendingPathComponent:), v8[v9]);
    r37 = DYMsg(r24, @selector(fileExistsAtPath:isDirectory:), r36, &local_0xaf);
    if (0 != 1) goto label_0x1dfb88;
    r38 = DYMsg(r24, @selector(contentsOfDirectoryAtPath:error:), r36, 0);
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x180, 16);
    if (!r39) goto label_0x1dfc2c;

label_0x1dfb08: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1dfb18;
    r40 = DYCallSDK(objc_enumerationMutation, r38);

label_0x1dfb18: ;
    r41 = DYMsg(v8[0], @selector(hasPrefix:), @".");
    if ((r41 & 1)) goto label_0x1dfb68;
    r42 = DYMsg(v8[0], @selector(pathExtension));
    r43 = DYMsg(r42, @selector(lowercaseString));
    r44 = DYMsg(r9, @selector(containsObject:), r43);
    if ((0 + 1) < r39) goto label_0x1dfb0c;
    r45 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x180, 16);
    if (r45) goto label_0x1dfb08;
    goto label_0x1dfc30;

label_0x1dfb88: ;
    r46 = DYMsg(r43, @selector(pathExtension));
    r47 = DYMsg(r46, @selector(lowercaseString));
    r48 = DYMsg(r9, @selector(containsObject:), r47);
    if (!r48) goto label_0x1dfca8;
    r49 = DYMsg(r43, @selector(stringByDeletingPathExtension));
    r50 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x148, &local_0x130, 3);
    r51 = DYMsg(r29, @selector(addObject:), r50);
    goto label_0x1dfc9c;

label_0x1dfc2c: ;

label_0x1dfc30: ;
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x170, &local_0x160, 2);
    r54 = DYMsg(r28, @selector(addObject:), r53);

label_0x1dfcb8: ;
    if ((v9 + 1) < r32) goto label_0x1dfa64;
    r55 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x200, 16);
    if (r55) goto label_0x1dfa5c;

label_0x1dfce0: ;

label_0x1dfce4: ;
    r56 = DYMsg(@selector(liveBadgeGrad), @selector(setFolderEntries:), r28);
    r57 = DYMsg(@selector(liveBadgeGrad), @selector(setFileItems:), r29);
    r58 = hook_or_fn_0x1de3b4(r28, r29);
    r59 = DYMsg(r53, @selector(contentsOfDirectoryAtPath:error:), r58, 0);
    r60 = DYMsg(r59, @selector(sortedArrayUsingComparator:), __global_block_0x1e56d4);
    r61 = DYMsg(@selector(liveBadgeGrad), @selector(setSavedFiles:), ((r60 == 0) ? DYVal(NSArray0__struct ) : DYVal(r60)));
    r62 = DYMsg(@selector(liveBadgeGrad), @selector(tableView));
    r63 = DYMsg(r62, @selector(reloadData));
    if (stack_chk_guard != NSArray0__struct) goto label_0x1dfda4;
    return;

label_0x1dfda4: ;

label_0x1df9a0: ;
label_0x1df9bc: ;
label_0x1dfb0c: ;
label_0x1dfb68: ;
label_0x1dfc9c: ;
label_0x1dfca8: ;
    return;
}

// [0x1dfda8..0x1dfde0]
- (void)stopPlayback {
    DYVal r1;
    r1 = DYMsg(g_data_0x88baa8, @selector(stop));
    g_data_0x88baa8 = 0;
    DYMsg(self, @selector(setPlayingPath:), 0);
    return;
}

// [0x1dfde0..0x1dff28]
- (void)playOrTogglePath:(id)playOrTogglePath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(self, @selector(playingPath));
    r2 = DYMsg(r1, @selector(isEqualToString:), playOrTogglePath);
    if (!r2) goto label_0x1dfe2c;
    r3 = DYMsg(g_data_0x88baa8, @selector(isPlaying));
    if (!r3) goto label_0x1dfe30;
    r4 = DYMsg(self, @selector(stopPlayback));
    goto label_0x1dfef4;
    r5 = DYMsg(self, @selector(stopPlayback));
    r6 = DYMsg(playOrTogglePath, @selector(length));
    if (!r6) goto label_0x1dff1c;
    r7 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r8 = DYMsg(r7, @selector(fileExistsAtPath:), playOrTogglePath);
    if (!r8) goto label_0x1dff1c;
    r9 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r10 = DYMsg(r9, @selector(setCategory:error:), DYVal(AVAudioSessionCategoryPlayback), 0);
    r11 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r12 = DYMsg(r11, @selector(setActive:error:), 1, 0);
    r13 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), playOrTogglePath);
    r14 = DYMsg(DYMsg(objc_getClass("AVAudioPlayer"), @selector(alloc)), @selector(initWithContentsOfURL:error:), r13, 0);
    g_data_0x88baa8 = r14;
    r15 = DYMsg(g_data_0x88baa8, @selector(setDelegate:), self);
    r16 = DYMsg(g_data_0x88baa8, @selector(play));
    if (!r16) goto label_0x1dff10;
    r17 = DYMsg(self, @selector(setPlayingPath:), playOrTogglePath);

label_0x1dfef4: ;
    r18 = DYMsg(self, @selector(tableView));
    r19 = DYMsg(r18, @selector(reloadData));
    goto label_0x1dff1c;

label_0x1dff10: ;
    r20 = hook_or_fn_0x1f7510(@"该音频格式无法试听");

label_0x1dff1c: ;
    return;

label_0x1dfe2c: ;
label_0x1dfe30: ;
    return;
}

// [0x1dff28..0x1dff5c]
- (void)audioPlayerDidFinishPlaying:(id)audioPlayerDidFinishPlaying successfully:(BOOL)successfully {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(setPlayingPath:), 0);
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    return;
}

// [0x1dff5c..0x1dff60]
- (void)onFolderImportTap {
    DYMsg(self, @selector(openAudioOrZipPicker));
    return;
}

// [0x1dff60..0x1e00d0]
- (void)onRightAdd {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x58, local_0x60, local_0x8;
    DYVal stack_chk_guard;
    *&local_0x58 = /* weak */ self;
    r1 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"导入音频 / ZIP 语音包", 0, &local_0x30);
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"新建文件夹", 1, &local_0x8);
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 3);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"folder.badge.plus", @"管理语音包", 0, r4);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1e00a8;
    return;

label_0x1e00a8: ;
    goto label_0x1e00bc;
    goto label_0x1e00cc;
    r6 = __Unwind_Resume(&local_0x58);

label_0x1e00bc: ;
label_0x1e00cc: ;
    return;
}

// [0x1e00d0..0x1e01c4]
- (void)promptCreateFolder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"新建文件夹", 0, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x1e567c);
    *&local_0x38 = /* weak */ self;
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"创建", 0, &local_0x8);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
    goto label_0x1e01b8;
    r8 = __Unwind_Resume(r1, &local_0x38, r1, 1);

label_0x1e01b8: ;
    return;
}

// [0x1e01c4..0x1e02f0]
- (void)promptRenameFolder:(id)promptRenameFolder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x40, local_0x48, local_0x8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"重命名文件夹", 0, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x48);
    *&local_0x40 = /* weak */ self;
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x8);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
    goto label_0x1e02e4;
    r8 = __Unwind_Resume(promptRenameFolder, &local_0x40, r1, 1);

label_0x1e02e4: ;
    return;
}

// [0x1e02f0..0x1e03c8]
- (void)confirmDeleteFolder:(id)confirmDeleteFolder {
    DYVal r1, r2, r3;
    DYVal local_0x18;
    DYVal v29;
    *(v29 - 0x38) = /* weak */ self;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"删除文件夹「%@」？");
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), self, @"trash", r1, @"该文件夹内的语音包也会一并删除", @"删除", @"取消", &hook_or_fn_0x1e52b4, 0x750ba8);
    return;
    goto label_0x1e03c0;
    r3 = __Unwind_Resume((&local_0x18 + 0x28), (v29 - 0x38), self, @"trash");

label_0x1e03c0: ;
    return;
}

// [0x1e03c8..0x1e0454]
- (void)openAudioOrZipPicker {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r2 = DYMsg(DYMsg(objc_getClass("UIDocumentPickerViewController"), @selector(alloc)), @selector(initForOpeningContentTypes:asCopy:), r1, 1);
    r3 = DYMsg(r2, @selector(setAllowsMultipleSelection:), 1);
    r4 = DYMsg(r2, @selector(setDelegate:), self);
    r5 = DYMsg(self, @selector(presentViewController:animated:completion:), r2, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1e0450;
    return;

label_0x1e0450: ;
    return;
}

// [0x1e0454..0x1e04fc]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(didPickDocumentsAtURLs, @selector(count));
    if (!r1) goto label_0x1e04f0;
    r2 = DYMsg(self, @selector(currentFolder));
    r3 = DYMsg(r2, @selector(copy));
    *(v29 - 0x28) = /* weak */ self;
    r4 = DYCallSDK(dispatch_get_global_queue, 25, 0, documentPicker, didPickDocumentsAtURLs);
    r5 = DYCallSDK(dispatch_async, r4, &local_0x0, documentPicker, didPickDocumentsAtURLs);
    return;

label_0x1e04f0: ;
    return;
}

// [0x1e04fc..0x1e07b8]
- (void)promptMoveItemAtFullPath:(id)promptMoveItemAtFullPath rel:(id)rel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50, local_0x90, local_0xc8, local_0xd0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(allRootFolderNames));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0xc8 = /* weak */ self;
    r3 = DYMsg(self, @selector(isFolderSubpage));
    if (!r3) goto label_0x1e05e4;
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"移到根目录", 1, &local_0x90);
    r5 = DYMsg(r2, @selector(addObject:), r4);
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r6) goto label_0x1e06d4;

label_0x1e0608: ;
    if ((*DYVal(v8)) == g_data_0x1e4408) goto label_0x1e0618;
    r7 = DYCallSDK(objc_enumerationMutation, r1);

label_0x1e0618: ;
    r8 = DYMsg(self, @selector(currentFolder));
    r9 = DYMsg(v8[0], @selector(isEqualToString:), r8);
    if ((r9 & 1)) goto label_0x1e06bc;
    r10 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), v8[0], 1, &local_0x10);
    r11 = DYMsg(r2, @selector(addObject:), r10);
    if ((0 + 1) < r6) goto label_0x1e060c;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r12) goto label_0x1e0608;
    r13 = DYMsg(r2, @selector(count));
    if (!r13) goto label_0x1e0738;
    r14 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r15 = DYMsg(r2, @selector(addObject:), r14);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"folder", @"移动到", 0, r2);
    goto label_0x1e0744;

label_0x1e0738: ;
    r17 = hook_or_fn_0x1f7510(@"请先新建目标文件夹");

label_0x1e0744: ;
    if (stack_chk_guard != v8) goto label_0x1e0778;
    return;

label_0x1e0778: ;
    goto label_0x1e07a0;
    goto label_0x1e07a4;
    goto label_0x1e07a0;
    goto label_0x1e07a0;
    goto label_0x1e07a4;

label_0x1e07a0: ;

label_0x1e07a4: ;
    goto label_0x1e07b4;
    r18 = __Unwind_Resume(&local_0xc8);

label_0x1e05e4: ;
label_0x1e060c: ;
label_0x1e06bc: ;
label_0x1e06d4: ;
label_0x1e07b4: ;
    return;
}

// [0x1e07b8..0x1e08c0]
- (void)previewVoiceChangerEffect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0;
    r1 = hook_or_fn_0x1e3718(self);
    if (!r1) goto label_0x1e07ec;
    goto label_0x1e0800;

label_0x1e07ec: ;
    r2 = DYMsg(self, @selector(firstAvailablePackFullPath));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1e0894;
    r4 = DYCallSDK(NSTemporaryDirectory, r3);
    r5 = DYMsg(r4, @selector(stringByAppendingPathComponent:), @"di_dsp_preview.m4a");
    r6 = hook_or_fn_0x1e3880(r4, @"di_dsp_preview.m4a");
    if (r6) goto label_0x1e0874;
    r7 = hook_or_fn_0x1e39b8(r6, @"di_dsp_preview.m4a");
    if (d0 <= 1) goto label_0x1e0874;
    r8 = hook_or_fn_0x1e3a38(r7, @"di_dsp_preview.m4a");
    if ((d0 + -1) <= 0.01.0f) goto label_0x1e0874;
    r9 = DYMsg(self, @selector(playOrTogglePath:), r2);
    goto label_0x1e08b0;
    r10 = hook_or_fn_0x1e3ac4(r2, r5, r2);
    if (!r10) goto label_0x1e08a4;
    r11 = DYMsg(self, @selector(playOrTogglePath:), r5);
    goto label_0x1e08ac;

label_0x1e0894: ;
    r12 = hook_or_fn_0x1f7510(@"请先导入至少一条语音包作为试听样例");
    goto label_0x1e08b4;

label_0x1e08a4: ;

label_0x1e08ac: ;
    r13 = hook_or_fn_0x1f7510();

label_0x1e08b4: ;
    return;

label_0x1e0800: ;
label_0x1e0874: ;
label_0x1e08b0: ;
    return;
}

// [0x1e08c0..0x1e09ac]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    if (!(r1 & 1)) goto label_0x1e08e4;

label_0x1e08dc: ;
    goto label_0x1e09a4;
    r2 = DYMsg(self, @selector(packListOnlySheet));
    if ((r2 & 1)) goto label_0x1e0910;
    r3 = DYMsg(self, @selector(tabSeg));
    r4 = DYMsg(r3, @selector(selectedSegmentIndex));
    if (r4 == 1) goto label_0x1e0998;
    if (r4) goto label_0x1e08dc;

label_0x1e0910: ;
    r5 = DYMsg(self, @selector(folderEntries));
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x1e0930;
    goto label_0x1e0950;

label_0x1e0930: ;
    r7 = DYMsg(self, @selector(fileItems));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x1e09a0;

label_0x1e0950: ;
    r9 = DYMsg(self, @selector(folderEntries));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(self, @selector(fileItems));
    r12 = DYMsg(r11, @selector(count));
    goto label_0x1e09a4;

label_0x1e0998: ;
    goto label_0x1e09a4;

label_0x1e09a0: ;

label_0x1e09a4: ;
    return v0;

label_0x1e08e4: ;
    return (NSInteger)DYVal();
}

// [0x1e09ac..0x1e0a34]
- (BOOL)isFolderSection:(NSInteger)isFolderSection {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    if (!(r1 & 1)) goto label_0x1e09d0;
    goto label_0x1e0a28;
    r2 = DYMsg(self, @selector(packListOnlySheet));
    if (!(r2 & 1)) goto label_0x1e09e0;
    goto label_0x1e09fc;

label_0x1e09e0: ;
    r3 = DYMsg(self, @selector(tabSeg));
    r4 = DYMsg(r3, @selector(selectedSegmentIndex));

label_0x1e09fc: ;
    if (isFolderSection != 1) goto label_0x1e0a28;
    if (!(r4 == 0)) goto label_0x1e0a28;
    r5 = DYMsg(self, @selector(folderEntries));
    r6 = DYMsg(r5, @selector(count));

label_0x1e0a28: ;
    return (r6 != 0);

label_0x1e09d0: ;
    return (BOOL)DYVal();
}

// [0x1e0a34..0x1e0b58]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    if (!r1) goto label_0x1e0aac;
    r2 = DYMsg(self, @selector(fileItems));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1e0b00;
    r4 = DYMsg(self, @selector(fileItems));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"语音包 (%lu)");
    goto label_0x1e0b04;
    r7 = DYMsg(r6, @selector(packListOnlySheet));
    if ((r7 & 1)) goto label_0x1e0ad8;
    r8 = DYMsg(r6, @selector(tabSeg));
    r9 = DYMsg(r8, @selector(selectedSegmentIndex));
    if (r9 == 1) goto label_0x1e0b20;
    if (r9) goto label_0x1e0b4c;

label_0x1e0ad8: ;
    if (!r2) goto label_0x1e0b14;
    r10 = DYMsg(r6, @selector(isFolderSection:), r2);
    goto label_0x1e0b08;

label_0x1e0b00: ;

label_0x1e0b08: ;
    return 0;

label_0x1e0b14: ;
    goto label_0x1e0b08;

label_0x1e0b20: ;
    goto label_0x1e0b08;

label_0x1e0b4c: ;
    goto label_0x1e0b08;

label_0x1e0aac: ;
label_0x1e0b04: ;
    return (id)DYVal();
}

// [0x1e0b58..0x1e0c24]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    if (!r1) goto label_0x1e0b9c;

label_0x1e0b74: ;
    r2 = DYMsg(self, @selector(fileItems));
    r3 = DYMsg(r2, @selector(count));

label_0x1e0b94: ;
    return v0;
    r4 = DYMsg(r2, @selector(packListOnlySheet));
    if ((r4 & 1)) goto label_0x1e0bc8;
    r5 = DYMsg(r2, @selector(tabSeg));
    r6 = DYMsg(r5, @selector(selectedSegmentIndex));
    if (r6 == 1) goto label_0x1e0c00;
    if (r6) goto label_0x1e0c10;

label_0x1e0bc8: ;
    if (!r3) goto label_0x1e0bf8;
    r7 = DYMsg(r2, @selector(isFolderSection:), r3);
    if (!r7) goto label_0x1e0b74;
    r8 = DYMsg(r2, @selector(folderEntries));
    r9 = DYMsg(r8, @selector(count));
    goto label_0x1e0b94;

label_0x1e0bf8: ;
    goto label_0x1e0b94;

label_0x1e0c00: ;
    goto label_0x1e0b94;

label_0x1e0c10: ;
    r10 = DYMsg(r8, @selector(savedFiles));
    goto label_0x1e0b84;

label_0x1e0b84: ;
label_0x1e0b9c: ;
    return (NSInteger)DYVal();
}

// [0x1e0c24..0x1e0d40] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled
- (void)onSwitchPackEnabled:(id)onSwitchPackEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(onSwitchPackEnabled, @selector(isOn));
    r3 = DYMsg(r1, @selector(setBool:forKey:), r2, @"DYInsPro_VoicePackEnabled");
    r4 = DYMsg(onSwitchPackEnabled, @selector(isOn));
    if (!r4) goto label_0x1e0d20;
    r5 = hook_or_fn_0x1e3718(onSwitchPackEnabled, r2, @"DYInsPro_VoicePackEnabled");
    r6 = DYMsg(r5, @selector(length));
    if (r6) goto label_0x1e0d20;
    r7 = DYMsg(self, @selector(fileItems));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x1e0d20;
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(self, @selector(fileItems));
    r11 = DYMsg(r10, @selector(firstObject));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"rel");
    r13 = DYMsg(r9, @selector(setObject:forKey:), r12, @"DYInsPro_ActiveVoicePackRel_v2");

label_0x1e0d20: ;
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(reloadData));
    return;
}

// [0x1e0d40..0x1e0d98] // Keys: DYInsPro_VoicePackOneShot
- (void)onSwitchOneShot:(id)onSwitchOneShot {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(onSwitchOneShot, @selector(isOn));
    r3 = DYMsg(r1, @selector(setBool:forKey:), r2, @"DYInsPro_VoicePackOneShot");
    return;
}

// [0x1e0d98..0x1e0e40] // Keys: DYInsPro_VoiceChangerEnabled, DYInsPro_VoiceChangerPreset
- (void)onSwitchChangerEnabled:(id)onSwitchChangerEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(onSwitchChangerEnabled, @selector(isOn));
    r3 = DYMsg(r1, @selector(setBool:forKey:), r2, @"DYInsPro_VoiceChangerEnabled");
    r4 = DYMsg(onSwitchChangerEnabled, @selector(isOn));
    if (!r4) goto label_0x1e0e20;
    r5 = hook_or_fn_0x1e3880(onSwitchChangerEnabled, r2, @"DYInsPro_VoiceChangerEnabled");
    if (r5) goto label_0x1e0e20;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(setInteger:forKey:), 1, @"DYInsPro_VoiceChangerPreset");

label_0x1e0e20: ;
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(reloadData));
    return;
}

// [0x1e0e40..0x1e0e7c]
- (void)onRowPlayTap:(id)onRowPlayTap {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, onRowPlayTap, "di_play_path", onRowPlayTap);
    r2 = DYMsg(self, @selector(playOrTogglePath:), r1);
    return;
}

// [0x1e0e7c..0x1e1208] // Keys: DYInsPro_ActiveVoicePackRel_v2
- (id)buildAudioCellForItem:(id)buildAudioCellForItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v0, v30;
    double d10 = 0.0, d9 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r1);
    r3 = DYMsg(buildAudioCellForItem, @selector(objectForKeyedSubscript:), @"rel");
    r4 = DYMsg(buildAudioCellForItem, @selector(objectForKeyedSubscript:), @"full");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r7 = DYMsg(r6, @selector(isEqualToString:), r3);
    r8 = DYMsg(self, @selector(playingPath));
    r9 = DYMsg(r8, @selector(isEqualToString:), r4);
    r10 = hook_or_fn_0x1e38e8(r4, v30, r4, 0);
    r11 = DYMsg(buildAudioCellForItem, @selector(objectForKeyedSubscript:), @"name");
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  %@");
    r13 = DYMsg(r1, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setText:), r12);
    r15 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r12, 0);
    r16 = DYMsg(r1, @selector(textLabel));
    r17 = DYMsg(r16, @selector(setFont:), r15);
    if (d9 <= 0.1) goto label_0x1e1070;
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.1.0f 秒%@");
    goto label_0x1e1080;

label_0x1e1070: ;

label_0x1e1080: ;
    r19 = DYMsg(r1, @selector(detailTextLabel));
    r20 = DYMsg(r19, @selector(setText:), ((r18 != 0) ? DYVal(@"已选中" ) : DYVal(0)));
    if (d9 <= d10) goto label_0x1e10a8;

label_0x1e10a8: ;
    r21 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake(0.0, 0.0, 56, 28));
    if (!r9) goto label_0x1e10e8;
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    goto label_0x1e10f4;

label_0x1e10e8: ;
    r24 = DYMsg(v0, @selector(monoSoftBg));
    r25 = DYMsg(r21, @selector(setBackgroundColor:), r24);
    if (!(r9 & 1)) goto label_0x1e1140;
    r26 = DYMsg(r21, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 14);
    r28 = DYMsg(r21, @selector(setTitle:forState:), @"停止", 0);
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    goto label_0x1e117c;

label_0x1e1140: ;
    r30 = DYMsg(r21, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 14);
    r32 = DYMsg(r21, @selector(setTitle:forState:), @"试听", 0);
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r34 = DYMsg(r21, @selector(setTitleColor:forState:), r33, 0);
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r33, 0);
    r36 = DYMsg(r21, @selector(titleLabel));
    r37 = DYMsg(r36, @selector(setFont:), r35);
    r38 = DYCallSDK(objc_setAssociatedObject, r21, "di_play_path", r4, 3);
    r39 = DYMsg(r21, @selector(addTarget:action:forControlEvents:), self, @selector(onRowPlayTap:), 64);
    r40 = DYMsg(r1, @selector(setAccessoryView:), r21);
    return r1;

label_0x1e10f4: ;
label_0x1e117c: ;
    return (id)DYVal();
}

// [0x1e1208..0x1e19d8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    if (!r1) goto label_0x1e1288;
    r2 = DYMsg(self, @selector(fileItems));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1e14ac;
    r4 = DYMsg(self, @selector(fileItems));
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(self, @selector(buildAudioCellForItem:), r6);
    goto label_0x1e15fc;

label_0x1e1288: ;
    r8 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r8);
    r10 = DYMsg(r7, @selector(packListOnlySheet));
    if ((r10 & 1)) goto label_0x1e12dc;
    r11 = DYMsg(r7, @selector(tabSeg));
    r12 = DYMsg(r11, @selector(selectedSegmentIndex));
    if (r12 == 1) goto label_0x1e1604;
    if (r12) goto label_0x1e1678;
    r13 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r13) goto label_0x1e1544;
    r14 = DYMsg(cellForRowAtIndexPath, @selector(section));
    r15 = DYMsg(r7, @selector(isFolderSection:), r14);
    if (!r15) goto label_0x1e15a4;
    r16 = DYMsg(r7, @selector(folderEntries));
    r17 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r18 = DYMsg(r16, @selector(objectAtIndexedSubscript:), r17);
    r19 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 1, 0);
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r19);
    r21 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, 0);
    r22 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"folder.fill", r21);
    r23 = DYMsg(r22, @selector(imageWithRenderingMode:), 2);
    r24 = DYMsg(r19, @selector(imageView));
    r25 = DYMsg(r24, @selector(setImage:), r23);
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r27 = DYMsg(r19, @selector(imageView));
    r28 = DYMsg(r27, @selector(setTintColor:), r26);
    r29 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"name");
    r30 = DYMsg(r19, @selector(textLabel));
    r31 = DYMsg(r30, @selector(setText:), r29);
    r32 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r29, r21);
    r33 = DYMsg(r19, @selector(textLabel));
    r34 = DYMsg(r33, @selector(setFont:), r32);
    r35 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"count");
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 条");
    r37 = DYMsg(r19, @selector(detailTextLabel));
    r38 = DYMsg(r37, @selector(setText:), r36);
    r39 = DYMsg(r19, @selector(setAccessoryType:), 1);
    goto label_0x1e15f8;

label_0x1e14ac: ;
    r40 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r41 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r40);
    r42 = DYMsg(r40, @selector(textLabel));
    r43 = DYMsg(r42, @selector(setText:), @"此文件夹为空");
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r45 = DYMsg(r40, @selector(textLabel));
    r46 = DYMsg(r45, @selector(setTextColor:), r44);
    r47 = DYMsg(r40, @selector(detailTextLabel));
    r48 = DYMsg(r47, @selector(setText:), @"点击此处或右上角「+ 导入」添加音频 / ZIP");
    goto label_0x1e19c4;
    r49 = DYMsg(r47, @selector(setSelectionStyle:), 0);
    r50 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r51 = DYMsg(r47, @selector(textLabel));
    if (!r50) goto label_0x1e1734;
    r52 = DYMsg(r51, @selector(setText:), @"发完一条自动复位");
    r53 = hook_or_fn_0x1e3800(r51, @"发完一条自动复位", 0);
    r54 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r53, r40, @selector(onSwitchOneShot:));
    r55 = DYMsg(r47, @selector(setAccessoryView:), r54);
    goto label_0x1e19b4;

label_0x1e15a4: ;
    r56 = DYMsg(r40, @selector(fileItems));
    r57 = DYMsg(r56, @selector(count));
    if (!r57) goto label_0x1e17a8;
    r58 = DYMsg(r40, @selector(fileItems));
    r59 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r60 = DYMsg(r58, @selector(objectAtIndexedSubscript:), r59);
    r61 = DYMsg(r40, @selector(buildAudioCellForItem:), r60);
    goto label_0x1e19c4;
    r62 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r62) goto label_0x1e181c;
    r63 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r63 != 1) goto label_0x1e18c8;
    r64 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r65 = DYMsg(@[@"原声", @"萝莉音", @"御姐音", @"大叔音", @"正太音", @"空灵回响", @"机械电音"], @selector(objectAtIndexedSubscript:), r64);
    r66 = DYMsg(r47, @selector(textLabel));
    r67 = DYMsg(r66, @selector(setText:), r65);
    r68 = hook_or_fn_0x1e3880(r65, r65);
    r69 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r70 = DYMsg(objc_getClass("DAITheme"), @selector(makeCheckBadgeSelected:), (r68 == r69));
    goto label_0x1e1868;

label_0x1e1678: ;
    r71 = DYMsg(objc_getClass("DAITheme"), @selector(savedFiles));
    r72 = DYMsg(r71, @selector(count));
    if (!r72) goto label_0x1e1874;
    r73 = DYMsg(objc_getClass("DAITheme"), @selector(savedFiles));
    r74 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r75 = DYMsg(r73, @selector(objectAtIndexedSubscript:), r74);
    r76 = hook_or_fn_0x1de3b4(r73, r74);
    r77 = DYMsg(r76, @selector(stringByAppendingPathComponent:), r75);
    r78 = DYMsg(objc_getClass("DAITheme"), @selector(playingPath));
    r79 = DYMsg(r78, @selector(isEqualToString:), r77);
    r80 = DYMsg(r75, @selector(stringByDeletingPathExtension));
    r81 = DYMsg(r47, @selector(textLabel));
    r82 = DYMsg(r81, @selector(setText:), r80);
    if (!(r79 & 1)) goto label_0x1e18f4;
    goto label_0x1e1924;

label_0x1e1734: ;
    r83 = DYMsg(r75, @selector(setText:), @"启用语音包直发");
    r84 = hook_or_fn_0x1e3718(r75, @"启用语音包直发");
    r85 = DYMsg(r84, @selector(length));
    if (!r85) goto label_0x1e1958;
    r86 = DYMsg(r84, @selector(lastPathComponent));
    r87 = DYMsg(r86, @selector(stringByDeletingPathExtension));
    r88 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前：%@");
    goto label_0x1e195c;

label_0x1e17a8: ;
    r89 = DYMsg(r47, @selector(textLabel));
    r90 = DYMsg(r89, @selector(setText:), @"暂无语音包");
    r91 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r92 = DYMsg(r47, @selector(textLabel));
    r93 = DYMsg(r92, @selector(setTextColor:), r91);
    r94 = DYMsg(r47, @selector(detailTextLabel));
    r95 = DYMsg(r94, @selector(setText:), @"点击右上角「+ 添加」新建文件夹或导入音频 / ZIP");
    goto label_0x1e18c0;
    r96 = DYMsg(r47, @selector(setSelectionStyle:), 0);
    r97 = DYMsg(r47, @selector(textLabel));
    r98 = DYMsg(r97, @selector(setText:), @"开启评论区 AI 录音变声");
    r99 = hook_or_fn_0x1e383c(r97, @"开启评论区 AI 录音变声");
    r100 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r99, r94, @selector(onSwitchChangerEnabled:));
    r101 = DYMsg(r47, @selector(setAccessoryView:), r100);
    goto label_0x1e18c0;

label_0x1e1874: ;
    r102 = DYMsg(r47, @selector(textLabel));
    r103 = DYMsg(r102, @selector(setText:), @"暂无已保存语音");
    r104 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r105 = DYMsg(r47, @selector(textLabel));
    r106 = DYMsg(r105, @selector(setTextColor:), r104);

label_0x1e18c0: ;
    goto label_0x1e19b8;

label_0x1e18c8: ;
    r107 = DYMsg(r47, @selector(textLabel));
    r108 = DYMsg(r107, @selector(setText:), @"试听当前变声效果");
    r109 = DYMsg(r47, @selector(setAccessoryType:), 1);
    goto label_0x1e19bc;

label_0x1e18f4: ;
    r110 = hook_or_fn_0x1e38e8(r85);
    r111 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.1.0f 秒");

label_0x1e1924: ;
    r112 = DYMsg(r47, @selector(detailTextLabel));
    r113 = DYMsg(r112, @selector(setText:), r111);
    if ((r107 & 1)) goto label_0x1e1944;
    r114 = DYMsg(r47, @selector(setAccessoryType:), 1);
    goto label_0x1e19c0;

label_0x1e1958: ;

label_0x1e195c: ;
    r115 = DYMsg(r47, @selector(detailTextLabel));
    r116 = DYMsg(r115, @selector(setText:), 0);
    if (!r85) goto label_0x1e1984;

label_0x1e1984: ;
    r117 = hook_or_fn_0x1e37bc();
    r118 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r117, r107, @selector(onSwitchPackEnabled:));
    r119 = DYMsg(r47, @selector(setAccessoryView:), r118);

label_0x1e19b4: ;

label_0x1e19b8: ;

label_0x1e19c0: ;
    return r47;

label_0x1e12dc: ;
label_0x1e1544: ;
label_0x1e15f8: ;
label_0x1e15fc: ;
label_0x1e1604: ;
label_0x1e181c: ;
label_0x1e1868: ;
label_0x1e1944: ;
label_0x1e19bc: ;
label_0x1e19c4: ;
    return (id)DYVal();
}

// [0x1e19d8..0x1e1ec8] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoiceChangerEnabled, DYInsPro_VoiceChangerPreset, DYInsPro_VoicePackEnabled
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x10, local_0x40;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(isFolderSubpage));
    if (!r2) goto label_0x1e1ad8;
    r3 = DYMsg(self, @selector(fileItems));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1e1bf8;
    r5 = DYMsg(self, @selector(fileItems));
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(self, @selector(onPickAudioPath));
    if (!r8) goto label_0x1e1cd4;
    r9 = DYMsg(self, @selector(stopPlayback));
    r10 = DYMsg(self, @selector(onPickAudioPath));
    r11 = DYMsg(self, @selector(setOnPickAudioPath:), 0);
    r12 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"full");
    r13 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x40);

label_0x1e1acc: ;
    goto label_0x1e1d84;

label_0x1e1ad8: ;
    r14 = DYMsg(self, @selector(packListOnlySheet));
    if (!(r14 & 1)) goto label_0x1e1bc8;
    r15 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r15 < 1) goto label_0x1e1d94;
    r16 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r17 = DYMsg(self, @selector(isFolderSection:), r16);
    if (!r17) goto label_0x1e1c04;
    r18 = DYMsg(self, @selector(folderEntries));
    r19 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r20 = DYMsg(r18, @selector(objectAtIndexedSubscript:), r19);
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"name");
    r22 = DYMsg(objc_getClass("DIProVoiceHubVC"), @selector(new));
    r23 = DYMsg(self, @selector(packListOnlySheet));
    r24 = DYMsg(r22, @selector(setPackListOnlySheet:), r23);
    r25 = DYMsg(r22, @selector(setCurrentFolder:), r21);
    r26 = DYMsg(self, @selector(customSheetTitle));
    r27 = DYMsg(r22, @selector(setCustomSheetTitle:), r26);
    r28 = DYMsg(self, @selector(onPickAudioPath));
    r29 = DYMsg(r22, @selector(setOnPickAudioPath:), r28);
    r30 = DYMsg(self, @selector(navigationController));
    if (!r30) goto label_0x1e1e9c;
    r31 = DYMsg(self, @selector(navigationController));
    r32 = DYMsg(r31, @selector(pushViewController:animated:), r22, 1);
    goto label_0x1e1d80;

label_0x1e1bc8: ;
    r33 = DYMsg(r31, @selector(tabSeg));
    r34 = DYMsg(r33, @selector(selectedSegmentIndex));
    if (r34 == 2) goto label_0x1e1e24;
    if (r34 == 1) goto label_0x1e1da0;
    if (!r34) goto label_0x1e1ae4;
    goto label_0x1e1d94;

label_0x1e1bf8: ;
    r35 = DYMsg(r31, @selector(openAudioOrZipPicker));
    goto label_0x1e1d94;

label_0x1e1c04: ;
    r36 = DYMsg(r31, @selector(fileItems));
    r37 = DYMsg(r36, @selector(count));
    if (!r37) goto label_0x1e1ea4;
    r38 = DYMsg(r31, @selector(fileItems));
    r39 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r40 = DYMsg(r38, @selector(objectAtIndexedSubscript:), r39);
    r41 = DYMsg(r31, @selector(onPickAudioPath));
    if (!r41) goto label_0x1e1cd4;
    r42 = DYMsg(r31, @selector(stopPlayback));
    r43 = DYMsg(r31, @selector(onPickAudioPath));
    r44 = DYMsg(r31, @selector(setOnPickAudioPath:), 0);
    r45 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"full");
    r46 = DYMsg(r31, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x10);
    goto label_0x1e1acc;
    r47 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r48 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"rel");
    r49 = DYMsg(r47, @selector(setObject:forKey:), r48, @"DYInsPro_ActiveVoicePackRel_v2");
    r50 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r51 = DYMsg(r50, @selector(setBool:forKey:), 1, @"DYInsPro_VoicePackEnabled");
    r52 = DYMsg(r31, @selector(tableView));
    r53 = DYMsg(r52, @selector(reloadData));
    r54 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"name");
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已选中「%@」");
    r56 = hook_or_fn_0x1f7510(r55, @"已选中「%@」", @"DYInsPro_VoicePackEnabled");

label_0x1e1d80: ;

label_0x1e1d84: ;

label_0x1e1d90: ;
    return;
    r57 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r57 != 1) goto label_0x1e1eb0;
    r58 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r59 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r60 = DYMsg(r58, @selector(setInteger:forKey:), r59, @"DYInsPro_VoiceChangerPreset");
    r61 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r61 < 1) goto label_0x1e1e08;
    r62 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r63 = DYMsg(r62, @selector(setBool:forKey:), 1, @"DYInsPro_VoiceChangerEnabled");

label_0x1e1e08: ;
    r64 = DYMsg(r55, @selector(tableView));
    r65 = DYMsg(r64, @selector(reloadData));
    goto label_0x1e1d90;

label_0x1e1e24: ;
    r66 = DYMsg(r64, @selector(savedFiles));
    r67 = DYMsg(r66, @selector(count));
    if (!r67) goto label_0x1e1d94;
    r68 = hook_or_fn_0x1de3b4(r66);
    r69 = DYMsg(r64, @selector(savedFiles));
    r70 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r71 = DYMsg(r69, @selector(objectAtIndexedSubscript:), r70);
    r72 = DYMsg(r68, @selector(stringByAppendingPathComponent:), r71);
    r73 = DYMsg(r64, @selector(playOrTogglePath:), r72);
    goto label_0x1e1d90;
    r74 = DYMsg(r72, @selector(presentViewController:animated:completion:), r69, 1, 0);
    goto label_0x1e1d88;

label_0x1e1ea4: ;
    r75 = DYMsg(r64, @selector(onRightAdd));
    goto label_0x1e1d94;
    r76 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r76 != 2) goto label_0x1e1d94;
    r77 = DYMsg(r64, @selector(previewVoiceChangerEffect));
    goto label_0x1e1d94;

label_0x1e1ae4: ;
label_0x1e1cd4: ;
label_0x1e1d88: ;
label_0x1e1d94: ;
label_0x1e1da0: ;
label_0x1e1e9c: ;
label_0x1e1eb0: ;
    return;
}

// [0x1e1ec8..0x1e2750]
- (id)tableView:(id)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(id)trailingSwipeActionsConfigurationForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x120, local_0x150, local_0x18, local_0x180, local_0x48, local_0x80, local_0xb0, local_0xe8;
    DYVal stack_chk_guard, v29, v8;
    *(v29 - 0xc0) = /* weak */ self;
    r1 = DYMsg(self, @selector(isFolderSubpage));
    if (!r1) goto label_0x1e20c4;
    r2 = DYMsg(self, @selector(fileItems));
    r3 = DYMsg(r2, @selector(count));
    if (((r3 == 0) & 1)) goto label_0x1e264c;
    r4 = DYMsg(self, @selector(fileItems));
    r5 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"full");
    r8 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"rel");
    r9 = DYMsg(objc_getClass("UIContextualAction"), @selector(contextualActionWithStyle:title:handler:), 1, @"删除", (v29 - 0xf8));
    r10 = DYMsg(objc_getClass("UIContextualAction"), @selector(contextualActionWithStyle:title:handler:), 0, @"移动", &local_0x180);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @"移动");
    r12 = DYMsg(r10, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r14 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r13);
    goto label_0x1e2644;

label_0x1e20c4: ;
    r15 = DYMsg(r6, @selector(packListOnlySheet));
    if ((r15 & 1)) goto label_0x1e2100;
    r16 = DYMsg(r6, @selector(tabSeg));
    r17 = DYMsg(r16, @selector(selectedSegmentIndex));
    if (r17 == 2) goto label_0x1e2420;
    if (r17) goto label_0x1e264c;
    r18 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(section));
    if (r18 < 1) goto label_0x1e264c;
    r19 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(section));
    r20 = DYMsg(r6, @selector(isFolderSection:), r19);
    if (!r20) goto label_0x1e2274;
    r21 = DYMsg(r6, @selector(folderEntries));
    r22 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(row));
    r23 = DYMsg(r21, @selector(objectAtIndexedSubscript:), r22);
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"name");
    r25 = DYMsg(r10[0x150], @selector(contextualActionWithStyle:title:handler:), 1, @"删除", &local_0x150);
    r26 = DYMsg(r10[0x150], @selector(contextualActionWithStyle:title:handler:), 0, @"重命名", &local_0x120);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @"重命名");
    r28 = DYMsg(r26, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 2);
    r30 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r29);
    goto label_0x1e2644;

label_0x1e2274: ;
    r31 = DYMsg(r24, @selector(fileItems));
    r32 = DYMsg(r31, @selector(count));
    if (((r32 == 0) & 1)) goto label_0x1e264c;
    r33 = DYMsg(r24, @selector(fileItems));
    r34 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(row));
    r35 = DYMsg(r33, @selector(objectAtIndexedSubscript:), r34);
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"full");
    r37 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"rel");
    r38 = DYMsg(r10[0x150], @selector(contextualActionWithStyle:title:handler:), 1, @"删除", &local_0xe8);
    r39 = DYMsg(r10[0x150], @selector(contextualActionWithStyle:title:handler:), 0, @"移动", &local_0xb0);
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @"移动");
    r41 = DYMsg(r39, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 2);
    r43 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r42);
    goto label_0x1e2644;

label_0x1e2420: ;
    r44 = DYMsg(r35, @selector(savedFiles));
    r45 = DYMsg(r44, @selector(count));
    if (((r45 == 0) & 1)) goto label_0x1e264c;
    r46 = DYMsg(r35, @selector(savedFiles));
    r47 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(row));
    r48 = DYMsg(r46, @selector(objectAtIndexedSubscript:), r47);
    r49 = hook_or_fn_0x1de3b4(r46, r47);
    r50 = DYMsg(r49, @selector(stringByAppendingPathComponent:), r48);
    r51 = DYMsg(r39[0x150], @selector(contextualActionWithStyle:title:handler:), 1, @"删除", &local_0x80);
    r52 = DYMsg(r39[0x150], @selector(contextualActionWithStyle:title:handler:), 0, @"入语音包", &local_0x48);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @"入语音包");
    r54 = DYMsg(r52, @selector(setBackgroundColor:), r53);
    r55 = DYMsg(r39[0x150], @selector(contextualActionWithStyle:title:handler:), 0, @"分享", &local_0x18);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @"分享");
    r57 = DYMsg(r55, @selector(setBackgroundColor:), r56);
    r58 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 3);
    r59 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r58);
    goto label_0x1e2650;

label_0x1e264c: ;
    if (stack_chk_guard != v8) goto label_0x1e2674;
    return 0;

label_0x1e2674: ;
    goto label_0x1e26d8;
    goto label_0x1e26ac;
    goto label_0x1e2740;
    goto label_0x1e26e8;
    goto label_0x1e2740;
    goto label_0x1e273c;
    goto label_0x1e273c;

label_0x1e26ac: ;
    goto label_0x1e26d8;
    goto label_0x1e2710;
    goto label_0x1e2740;
    goto label_0x1e273c;
    goto label_0x1e273c;
    goto label_0x1e273c;

label_0x1e26d8: ;
    goto label_0x1e2740;

label_0x1e26e8: ;
    goto label_0x1e2740;
    goto label_0x1e2728;
    goto label_0x1e2740;
    goto label_0x1e273c;
    goto label_0x1e273c;

label_0x1e2710: ;
    goto label_0x1e2740;
    goto label_0x1e273c;
    goto label_0x1e273c;

label_0x1e2728: ;
    goto label_0x1e2740;
    goto label_0x1e273c;

label_0x1e273c: ;
    goto label_0x1e274c;
    r60 = __Unwind_Resume((v29 - 0xc0));

label_0x1e2100: ;
label_0x1e2644: ;
label_0x1e2650: ;
label_0x1e2740: ;
label_0x1e274c: ;
    return (id)DYVal();
}

// [0x1e2750..0x1e275c]
- (NSInteger)initialTab {
    return self->_initialTab;
}

// [0x1e275c..0x1e2768]
- (void)setInitialTab:(NSInteger)initialTab {
    self->_initialTab = initialTab;
    return;
}

// [0x1e2768..0x1e2774]
- (BOOL)packListOnlySheet {
    return self->_packListOnlySheet;
}

// [0x1e2774..0x1e2780]
- (void)setPackListOnlySheet:(BOOL)packListOnlySheet {
    self->_packListOnlySheet = packListOnlySheet;
    return;
}

// [0x1e2780..0x1e278c]
- (id)currentFolder {
    return self->_currentFolder;
}

// [0x1e278c..0x1e2798]
- (void)setCurrentFolder:(id)currentFolder {
    self->_currentFolder = currentFolder;
    return;
}

// [0x1e2798..0x1e27a4]
- (id)customSheetTitle {
    return self->_customSheetTitle;
}

// [0x1e27a4..0x1e27b0]
- (void)setCustomSheetTitle:(id)customSheetTitle {
    self->_customSheetTitle = customSheetTitle;
    return;
}

// [0x1e27b0..0x1e27bc]
- (id /* block */)onPickAudioPath {
    return self->_onPickAudioPath;
}

// [0x1e27bc..0x1e27c8]
- (void)setOnPickAudioPath:(id /* block */)onPickAudioPath {
    self->_onPickAudioPath = onPickAudioPath;
    return;
}

// [0x1e27c8..0x1e27d4]
- (id)topBarView {
    return self->_topBarView;
}

// [0x1e27d4..0x1e2800]
- (void)setTopBarView:(id)topBarView {
    self->_topBarView = topBarView;
    return;
}

// [0x1e2800..0x1e280c]
- (id)tabSeg {
    return self->_tabSeg;
}

// [0x1e280c..0x1e2838]
- (void)setTabSeg:(id)tabSeg {
    self->_tabSeg = tabSeg;
    return;
}

// [0x1e2838..0x1e2844]
- (id)tableView {
    return self->_tableView;
}

// [0x1e2844..0x1e2870]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1e2870..0x1e287c]
- (id)folderEntries {
    return self->_folderEntries;
}

// [0x1e287c..0x1e28a8]
- (void)setFolderEntries:(id)folderEntries {
    self->_folderEntries = folderEntries;
    return;
}

// [0x1e28a8..0x1e28b4]
- (id)fileItems {
    return self->_fileItems;
}

// [0x1e28b4..0x1e28e0]
- (void)setFileItems:(id)fileItems {
    self->_fileItems = fileItems;
    return;
}

// [0x1e28e0..0x1e28ec]
- (id)savedFiles {
    return self->_savedFiles;
}

// [0x1e28ec..0x1e2918]
- (void)setSavedFiles:(id)savedFiles {
    self->_savedFiles = savedFiles;
    return;
}

// [0x1e2918..0x1e2924]
- (id)playingPath {
    return self->_playingPath;
}

// [0x1e2924..0x1e2930]
- (void)setPlayingPath:(id)playingPath {
    self->_playingPath = playingPath;
    return;
}

// [0x1e2930..0x1e293c]
- (id)rightActionBtn {
    return self->_rightActionBtn;
}

// [0x1e293c..0x1e2968]
- (void)setRightActionBtn:(id)rightActionBtn {
    self->_rightActionBtn = rightActionBtn;
    return;
}


@end
