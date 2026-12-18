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
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 stringByAppendingPathComponent:@"DYins_SavedCommentAudio"];
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 createDirectoryAtPath:r3 withIntermediateDirectories:1 attributes:0 error:0];
    return r3;
}

// [0x1e29b8..0x1e2a5c] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e29b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 removeItemAtPath:arg0[0x20] error:0];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 stringForKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r5 = [(id)r4 isEqualToString:arg0[0x28]];
    if (!r5) goto label_0x1e2a40;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 removeObjectForKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r8 = [(id)*(arg0 + 0x30) reloadAllData];
    return (arg3[0x10])(arg3, 1, @"DYInsPro_ActiveVoicePackRel_v2", 0);
    return arg3;

label_0x1e2a40: ;
    return (DYVal)DYVal();
}

// [0x1e2a5c..0x1e2a8c]
DYVal hook_or_fn_0x1e2a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x30) promptMoveItemAtFullPath:arg2 rel:arg3];
    return (arg3[0x10])(arg3, 1, arg2, arg3);
    return arg3;
}

// [0x1e2a8c..0x1e2ac0]
DYVal hook_or_fn_0x1e2a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) confirmDeleteFolder:arg0[0x20]];
    return (arg3[0x10])(arg3, 1, arg0[0x20], arg3);
    return arg3;
}

// [0x1e2ac0..0x1e2af4]
DYVal hook_or_fn_0x1e2ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) promptRenameFolder:arg0[0x20]];
    return (arg3[0x10])(arg3, 1, arg0[0x20], arg3);
    return arg3;
}

// [0x1e2af4..0x1e2b98] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e2af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 removeItemAtPath:arg0[0x20] error:0];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 stringForKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r5 = [(id)r4 isEqualToString:arg0[0x28]];
    if (!r5) goto label_0x1e2b7c;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 removeObjectForKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r8 = [(id)*(arg0 + 0x30) reloadAllData];
    return (arg3[0x10])(arg3, 1, @"DYInsPro_ActiveVoicePackRel_v2", 0);
    return arg3;

label_0x1e2b7c: ;
    return (DYVal)DYVal();
}

// [0x1e2b98..0x1e2bc8]
DYVal hook_or_fn_0x1e2b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x30) promptMoveItemAtFullPath:arg2 rel:arg3];
    return (arg3[0x10])(arg3, 1, arg2, arg3);
    return arg3;
}

// [0x1e2bc8..0x1e2c14] // Refs: NSFileManager
DYVal hook_or_fn_0x1e2bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 removeItemAtPath:arg0[0x20] error:0];
    r3 = [(id)*(arg0 + 0x28) reloadAllData];
    return (arg3[0x10])(arg3, 1, arg0[0x20], 0);
    return arg3;
}

// [0x1e2c14..0x1e2d4c] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e2c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x1e2e48(arg3, v30, arg2, arg3);
    r2 = [(id)r1 stringByAppendingPathComponent:@"评论收藏"];
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 createDirectoryAtPath:r2 withIntermediateDirectories:1 attributes:0 error:0];
    r5 = [arg0[0x20] stringByDeletingPathExtension];
    r6 = hook_or_fn_0x1e2ec4(r2, r5, r2, 1);
    r7 = hook_or_fn_0x1e301c(arg0[0x28], r6, r2, 1);
    if (!r7) goto label_0x1e2d34;
    r8 = NSUserDefaults.standardUserDefaults;
    r9 = [(id)r6 lastPathComponent];
    r10 = [@"评论收藏" stringByAppendingPathComponent:r9];
    r11 = [(id)r8 setObject:r10 forKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r12 = NSUserDefaults.standardUserDefaults;
    r13 = [(id)r12 setBool:1 forKey:@"DYInsPro_VoicePackEnabled"];
    r14 = [(id)*(arg0 + 0x30) reloadAllData];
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
    r1 = [NSURL fileURLWithPath:arg0[0x20]];
    r2 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r3 = [[UIActivityViewController alloc] initWithActivityItems:r2 applicationActivities:0];
    r4 = [(id)r3 popoverPresentationController];
    if (!r4) goto label_0x1e2e18;
    r5 = [(id)*(arg0 + 0x28) view];
    r6 = [(id)r3 popoverPresentationController];
    r7 = [(id)r6 setSourceView:r5];
    r8 = [(id)*(arg0 + 0x28) presentViewController:r3 animated:1 completion:0];
    return (arg3[0x10])(arg3, 1, r3, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1e2e44;
    return arg3;

label_0x1e2e44: ;

label_0x1e2e18: ;
label_0x1e2e2c: ;
    return (DYVal)DYVal();
}

// [0x1e2e48..0x1e2ec4] // Refs: NSFileManager
DYVal hook_or_fn_0x1e2e48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 stringByAppendingPathComponent:@"DYins_VoicePacks"];
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 createDirectoryAtPath:r3 withIntermediateDirectories:1 attributes:0 error:0];
    return r3;
}

// [0x1e2ec4..0x1e301c] // Refs: NSDate, NSFileManager, NSString
DYVal hook_or_fn_0x1e2ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = hook_or_fn_0x1e358c(arg1, @"语音", v30, arg3);
    r2 = [NSFileManager defaultManager];
    r3 = [(id)r1 stringByAppendingPathExtension:@"m4a"];
    r4 = [(id)arg0 stringByAppendingPathComponent:r3];
    r5 = [(id)r2 fileExistsAtPath:r4];
    if (!r5) goto label_0x1e2fa4;

label_0x1e2f58: ;
    if (2 == 0x3e7) goto label_0x1e2fb0;
    r6 = [NSString stringWithFormat:@"%@_%ld.m4a"];
    r7 = [(id)arg0 stringByAppendingPathComponent:r6];
    r8 = [(id)r2 fileExistsAtPath:r7];
    if (!r8) goto label_0x1e2ffc;
    goto label_0x1e2f58;
    goto label_0x1e2ffc;
    r9 = [NSDate date];
    r10 = [(id)r9 timeIntervalSince1970];
    r11 = [(id)r4 stringWithFormat:@"%@_%.0f.m4a"];
    r12 = [(id)arg0 stringByAppendingPathComponent:r11];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1e314c;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x1e314c;
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 fileExistsAtPath:arg0];
    if (!r4) goto label_0x1e314c;
    r5 = [(id)arg0 pathExtension];
    r6 = [(id)r5 lowercaseString];
    r7 = [(id)r6 isEqualToString:@"m4a"];
    if ((r7 & 1)) goto label_0x1e30b4;
    r8 = [(id)r6 isEqualToString:@"aac"];
    if (!r8) goto label_0x1e3184;

label_0x1e30b4: ;
    r9 = [(id)arg1 stringByAppendingString:@".di_cp.m4a"];
    r10 = [NSFileManager defaultManager];
    r11 = [(id)r10 removeItemAtPath:r9 error:0];
    r12 = [NSFileManager defaultManager];
    r13 = [(id)r12 copyItemAtPath:arg0 toPath:r9 error:0];
    if (!r13) goto label_0x1e3178;
    r14 = [NSFileManager defaultManager];
    r15 = [(id)r14 removeItemAtPath:arg1 error:0];
    r16 = [NSFileManager defaultManager];
    r17 = [(id)r16 moveItemAtPath:r9 toPath:arg1 error:0];
    goto label_0x1e317c;

label_0x1e314c: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e3588;
    return 0;

label_0x1e3178: ;

label_0x1e317c: ;
    goto label_0x1e357c;
    r18 = [NSURL fileURLWithPath:arg0];
    r19 = [[AVAudioFile alloc] initForReading:r18 error:&local_0x30];
    if (0) goto label_0x1e3574;
    if (!r19) goto label_0x1e3574;
    r20 = [(id)r19 length];
    if (!r20) goto label_0x1e3250;
    r21 = [(id)arg1 stringByAppendingString:@".di_enc.m4a"];
    r22 = [NSFileManager defaultManager];
    r23 = [(id)r22 removeItemAtPath:r21 error:0];
    r24 = [(id)r19 processingFormat];
    r25 = [(id)r24 sampleRate];
    if (d0 <= 0.0) goto label_0x1e325c;
    r26 = [(id)r19 processingFormat];
    r27 = [(id)r26 sampleRate];
    goto label_0x1e3264;

label_0x1e3250: ;
    goto label_0x1e3574;

label_0x1e325c: ;
    r28 = [(id)r19 processingFormat];
    r29 = [(id)r28 channelCount];
    r30 = [NSNumber numberWithDouble:d0];
    r31 = [NSNumber numberWithUnsignedInt:((r29 < 2) ? 1 : (1 + 1))];
    r32 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x38 count:4];
    r33 = [NSURL fileURLWithPath:0];
    r34 = [(id)r19 processingFormat];
    r35 = [(id)r34 commonFormat];
    r36 = [(id)r19 processingFormat];
    r37 = [(id)r36 isInterleaved];
    r38 = [[AVAudioFile alloc] initForWriting:r33 settings:r32 commonFormat:r35 interleaved:r37 error:&local_0x28];
    if (0) goto label_0x1e3478;
    if (!r38) goto label_0x1e3478;
    r39 = [(id)r19 processingFormat];
    r40 = [[AVAudioPCMBuffer alloc] initWithPCMFormat:r39 frameCapacity:0x2000];

label_0x1e33e0: ;
    r41 = [(id)r19 framePosition];
    r42 = [(id)r19 length];
    if (r41 >= r42) goto label_0x1e3484;
    r43 = [(id)r19 readIntoBuffer:r40 error:&local_0x20];
    if (!r43) goto label_0x1e3480;
    r44 = [(id)r40 frameLength];
    if (!r44) goto label_0x1e3480;
    r45 = [(id)r38 writeFromBuffer:r40 error:&local_0x18];
    if ((r45 & 1)) goto label_0x1e33e0;
    r46 = [NSFileManager defaultManager];
    r47 = [(id)r46 removeItemAtPath:0 error:0];
    goto label_0x1e355c;

label_0x1e3478: ;
    goto label_0x1e3568;

label_0x1e3480: ;
    r48 = [r46[0xda8] defaultManager];
    r49 = [(id)r48 fileExistsAtPath:0];
    if (!(r49 & 1)) goto label_0x1e3538;
    r50 = [r46[0xda8] defaultManager];
    r51 = [(id)r50 attributesOfItemAtPath:0 error:0];
    r52 = [(id)r51 fileSize];
    if (r52 ls 0x7f) goto label_0x1e3540;
    r53 = [r46[0xda8] defaultManager];
    r54 = [(id)r53 removeItemAtPath:arg1 error:0];
    r55 = [r46[0xda8] defaultManager];
    r56 = [(id)r55 moveItemAtPath:0 toPath:arg1 error:0];
    goto label_0x1e355c;

label_0x1e3540: ;
    r57 = [r55[0xda8] defaultManager];
    r58 = [(id)r57 removeItemAtPath:r56 error:0];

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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e35e0;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    goto label_0x1e35e8;

label_0x1e35e0: ;
    r5 = [@"" length];
    if (!r5) goto label_0x1e36d0;
    r6 = [NSCharacterSet characterSetWithCharactersInString:@"/\\:*?\"<>|\r\n"];
    r7 = [@"" componentsSeparatedByCharactersInSet:r6];
    r8 = [(id)r7 componentsJoinedByString:@"_"];
    r9 = [(id)r8 hasPrefix:@"."];
    if (!r9) goto label_0x1e3668;
    r10 = [(id)r8 substringFromIndex:1];
    goto label_0x1e363c;

label_0x1e3668: ;
    r11 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r12 = [(id)r10 stringByTrimmingCharactersInSet:r11];
    r13 = [(id)r12 length];
    if (r13 < 49) goto label_0x1e36b8;
    r14 = [(id)r12 substringToIndex:48];
    r15 = [(id)r14 length];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1e37a8;
    r4 = hook_or_fn_0x1e2e48(r3, arg1, @"DYInsPro_ActiveVoicePackRel_v2", arg3);
    r5 = [(id)r4 stringByAppendingPathComponent:r2];
    r6 = [NSFileManager defaultManager];
    r7 = [(id)r6 fileExistsAtPath:r5];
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
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsPro_VoicePackEnabled"];

label_0x1e37f8: ;
    return v0;
}

// [0x1e3800..0x1e383c] // Keys: DYInsPro_VoicePackOneShot | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e3800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsPro_VoicePackOneShot"];
    return r2;
}

// [0x1e383c..0x1e3880] // Keys: DYInsPro_VoiceChangerEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e383c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e3878;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsPro_VoiceChangerEnabled"];

label_0x1e3878: ;
    return v0;
}

// [0x1e3880..0x1e38e8] // Keys: DYInsPro_VoiceChangerPreset | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e3880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsPro_VoiceChangerPreset"];
    if (!r2) goto label_0x1e38d4;
    r3 = [(id)r1 integerForKey:@"DYInsPro_VoiceChangerPreset"];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1e39a8;
    r2 = [NSFileManager defaultManager];
    r3 = [(id)r2 fileExistsAtPath:arg0];
    if (!r3) goto label_0x1e39a8;
    r4 = [NSURL fileURLWithPath:arg0];
    r5 = [AVURLAsset URLAssetWithURL:r4 options:0];
    if (!r5) goto label_0x1e3970;
    r6 = [(id)r5 duration];
    goto label_0x1e3974;
    r7 = DY_SDK_CALL(CMTimeGetSeconds, &local_0x8, v30, r4, 0);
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsPro_VoiceChangerPitch"];
    if (!r2) goto label_0x1e3a24;
    r3 = [(id)r1 integerForKey:@"DYInsPro_VoiceChangerPitch"];
    goto label_0x1e3a28;

label_0x1e3a24: ;
    return r1;

label_0x1e3a28: ;
    return (DYVal)DYVal();
}

// [0x1e3a38..0x1e3ac4] // Keys: DYInsPro_VoiceChangerRate | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e3a38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsPro_VoiceChangerRate"];
    if (!r2) goto label_0x1e3ab0;
    r3 = [(id)r1 integerForKey:@"DYInsPro_VoiceChangerRate"];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1e3be0;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x1e3be0;
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 fileExistsAtPath:arg0];
    if (!r4) goto label_0x1e3be0;
    r5 = hook_or_fn_0x1e3880(r3, arg1, arg0, arg3);
    if ((r5 - 1) hi 5) goto label_0x1e3b70;

label_0x1e3b70: ;
    r6 = hook_or_fn_0x1e39b8();
    r7 = hook_or_fn_0x1e3a38(r6);
    if ((d8 * (d11 + d0)) <= d12) goto label_0x1e3c0c;
    if ((d8 + -1) <= 0.01f) goto label_0x1e3c0c;

label_0x1e3be0: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e4404;
    return 0;

label_0x1e3c0c: ;
    r8 = DY_SDK_CALL(NSTemporaryDirectory);
    r9 = [NSDate date];
    r10 = [(id)r9 timeIntervalSince1970];
    r11 = [(id)arg0 pathExtension];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x1e3c78;
    r13 = [(id)arg0 pathExtension];
    goto label_0x1e3c80;

label_0x1e3c78: ;

label_0x1e3c80: ;
    r14 = [NSString stringWithFormat:@"di_vsrc_%.0f.%@"];
    r15 = [(id)r8 stringByAppendingPathComponent:r14];
    if (!r12) goto label_0x1e3cbc;
    r16 = [NSFileManager defaultManager];
    r17 = [(id)r16 removeItemAtPath:r15 error:0];
    r18 = [NSFileManager defaultManager];
    r19 = [(id)r18 copyItemAtPath:arg0 toPath:r15 error:0];
    if (!r19) goto label_0x1e3f98;
    r20 = [NSURL fileURLWithPath:r15];
    r21 = [[AVAudioFile alloc] initForReading:r20 error:&local_0x88];
    if (0) goto label_0x1e3fa0;
    if (!r21) goto label_0x1e3fa0;
    r22 = [(id)r21 length];
    if (!r22) goto label_0x1e3fa0;
    r23 = [AVAudioEngine new];
    r24 = [AVAudioPlayerNode new];
    r25 = [AVAudioUnitTimePitch new];
    r26 = [(id)r25 setPitch:r20];
    r27 = [(id)r25 setRate:r20];
    r28 = [AVAudioUnitReverb new];
    r29 = [(id)r28 loadFactoryPreset:3];
    r30 = [(id)r28 setWetDryMix:3];
    r31 = [AVAudioUnitDistortion new];
    r32 = [(id)r31 loadFactoryPreset:20];
    r33 = [(id)r31 setWetDryMix:20];
    r34 = [(id)r23 attachNode:r24];
    r35 = [(id)r23 attachNode:r25];
    r36 = [(id)r23 attachNode:r28];
    r37 = [(id)r23 attachNode:r31];
    r38 = [(id)r21 processingFormat];
    r39 = [(id)r23 connect:r24 to:r25 format:r38];
    r40 = [(id)r23 connect:r25 to:r28 format:r38];
    r41 = [(id)r23 connect:r28 to:r31 format:r38];
    r42 = [(id)r23 mainMixerNode];
    r43 = [(id)r23 connect:r31 to:r42 format:r38];
    r44 = [(id)r24 scheduleFile:r21 atTime:0 completionHandler:0];
    r45 = [(id)r23 enableManualRenderingMode:0 format:r38 maximumFrameCount:0x1000 error:&local_0x80];
    if (!(r45 & 1)) goto label_0x1e3fc0;
    r46 = [(id)r23 startAndReturnError:&local_0x78];
    if (!(r46 & 1)) goto label_0x1e3fe0;
    r47 = [(id)r24 play];
    r48 = DY_SDK_CALL(NSTemporaryDirectory, r47, &local_0x78, r38);
    r49 = [NSDate date];
    r50 = [(id)r49 timeIntervalSince1970];
    r51 = [NSString stringWithFormat:@"di_vdst_%.0f.m4a"];
    r52 = [(id)r48 stringByAppendingPathComponent:r51];
    r53 = [NSFileManager defaultManager];
    r54 = [(id)r53 removeItemAtPath:r52 error:0];
    r55 = [(id)r38 sampleRate];
    if ((d0 * d12) <= 0.0) goto label_0x1e4008;
    r56 = [(id)r38 sampleRate];
    goto label_0x1e4010;

label_0x1e3f98: ;
    goto label_0x1e4378;

label_0x1e3fa0: ;
    r57 = [r52[0xda8] defaultManager];
    r58 = [(id)r57 removeItemAtPath:r15 error:0];
    goto label_0x1e436c;
    r59 = [NSFileManager defaultManager];
    r60 = [(id)r59 removeItemAtPath:r15 error:0];
    goto label_0x1e4354;

label_0x1e3fe0: ;
    r61 = [r52[0xda8] defaultManager];
    r62 = [(id)r61 removeItemAtPath:r15 error:0];
    goto label_0x1e4354;

label_0x1e4008: ;

label_0x1e4010: ;
    r63 = [(id)r61 channelCount];
    r64 = [NSNumber numberWithDouble:d0];
    r65 = [NSNumber numberWithUnsignedInt:((r63 < 2) ? 1 : (1 + 1))];
    r66 = [NSDictionary dictionaryWithObjects:&local_0xb0 forKeys:&local_0x90 count:4];
    r67 = [NSURL fileURLWithPath:r52];
    r68 = [(id)r23 manualRenderingFormat];
    r69 = [(id)r68 commonFormat];
    r70 = [(id)r23 manualRenderingFormat];
    r71 = [(id)r70 isInterleaved];
    r72 = [[AVAudioFile alloc] initForWriting:r67 settings:r66 commonFormat:r69 interleaved:r71 error:&local_0x70];
    if (0) goto label_0x1e424c;
    if (!r72) goto label_0x1e424c;
    r73 = [(id)r23 manualRenderingFormat];
    r74 = [(id)r23 manualRenderingMaximumFrameCount];
    r75 = [[AVAudioPCMBuffer alloc] initWithPCMFormat:r73 frameCapacity:r74];
    r76 = [(id)r21 length];

label_0x1e41d0: ;
    if (r63 <= 2) goto label_0x1e4274;
    r77 = [(id)r75 frameCapacity];
    r78 = [(id)r23 renderOffline:((r63 < 2) ? ((TKKSChatBackingState + 0x5c0000) - 0) : r77) toBuffer:r75 error:&local_0x68];
    if (r78) goto label_0x1e4260;
    r79 = [(id)r72 writeFromBuffer:r75 error:&local_0x60];
    if (!r79) goto label_0x1e427c;
    r80 = [(id)r75 frameLength];
    goto label_0x1e41d0;

label_0x1e424c: ;
    r81 = [(id)r23 stop];
    goto label_0x1e4318;

label_0x1e4260: ;
    goto label_0x1e4280;

label_0x1e4274: ;
    goto label_0x1e4280;

label_0x1e427c: ;

label_0x1e4280: ;
    r82 = [(id)r24 stop];
    r83 = [(id)r23 stop];
    r84 = [NSFileManager defaultManager];
    r85 = [(id)r84 removeItemAtPath:r15 error:0];
    if (!0) goto label_0x1e4308;
    r86 = [NSFileManager defaultManager];
    r87 = [(id)r86 attributesOfItemAtPath:r52 error:0];
    r88 = [(id)r87 fileSize];
    if (r88 >= 0x80) goto label_0x1e4380;
    goto label_0x1e4314;

label_0x1e4308: ;

label_0x1e4314: ;

label_0x1e4318: ;

label_0x1e431c: ;
    r89 = [NSFileManager defaultManager];
    r90 = [(id)r89 removeItemAtPath:r52 error:0];

label_0x1e4344: ;
    goto label_0x1e3be4;

label_0x1e4380: ;
    r91 = [r23[0xda8] defaultManager];
    r92 = [(id)r91 removeItemAtPath:arg1 error:0];
    r93 = [r23[0xda8] defaultManager];
    r94 = [(id)r93 moveItemAtPath:@selector(iconOnlyMode) toPath:arg1 error:0];
    if (!(r94 & 1)) goto label_0x1e43d4;
    goto label_0x1e4344;

label_0x1e43d4: ;
    r95 = [r23[0xda8] defaultManager];
    r96 = [(id)r95 copyItemAtPath:@selector(iconOnlyMode) toPath:arg1 error:0];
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
    r1 = [self currentFolder];
    r2 = [(id)r1 length];
    return (r2 != 0);
}

// [0x1de45c..0x1de510]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self navigationController];
    r5 = [(id)r4 interactivePopGestureRecognizer];
    r6 = [(id)r5 setDelegate:0];
    r7 = [self navigationController];
    r8 = [(id)r7 interactivePopGestureRecognizer];
    r9 = [(id)r8 setEnabled:1];
    r10 = [self reloadAllData];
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme applyAmberStyleToViewController:self];
    r3 = [DAITheme primaryText];
    r4 = [self view];
    r5 = [(id)r4 setTintColor:r3];
    if (g_data_0x88bab0 != -1) goto label_0x1df018;

label_0x1de590: ;
    r6 = [self isFolderSubpage];
    r7 = [DAITheme makeTopBarPillButtonWithTitle:((r6 != 0) ? @"+ 导入" : @"+ 添加") target:self action:(*((r6 != 0) ? @selector(onFolderImportTap) : @selector(onRightAdd)))];
    self->_rightActionBtn = r7;
    r8 = [self packListOnlySheet];
    if (!r8) goto label_0x1de748;
    r9 = [UIView new];
    r10 = [DAITheme canvasBg];
    r11 = [(id)r9 setBackgroundColor:r10];
    r12 = [UIButton buttonWithType:1];
    r13 = [(id)r12 setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:self];
    r15 = [UIImage systemImageNamed:((r6 != 0) ? @"chevron.left" : @"xmark") withConfiguration:r14];
    r16 = [(id)r15 imageWithRenderingMode:2];
    r17 = [(id)r12 setImage:r16 forState:0];
    r18 = [DAITheme primaryText];
    r19 = [(id)r12 setTintColor:r18];
    r20 = [DAITheme monoSoftBg];
    r21 = [(id)r12 setBackgroundColor:r20];
    r22 = [(id)r12 layer];
    r23 = [(id)r22 setCornerRadius:15];
    r24 = [(id)r12 addTarget:self action:@selector(onClose) forControlEvents:64];
    r25 = [(id)r9 addSubview:r12];
    r26 = [UILabel new];
    r27 = [(id)r26 setTranslatesAutoresizingMaskIntoConstraints:0];
    if (!r6) goto label_0x1de768;
    r28 = [self currentFolder];
    goto label_0x1de790;

label_0x1de748: ;
    if (!r6) goto label_0x1deb60;
    r29 = [self currentFolder];
    goto label_0x1deb68;

label_0x1de768: ;
    r30 = [(id)v0 customSheetTitle];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x1df008;
    r32 = [self customSheetTitle];

label_0x1de790: ;

label_0x1de794: ;
    r33 = [(id)r26 setText:r32];
    if (!DAITheme) goto label_0x1de7a4;

label_0x1de7a4: ;
    r34 = [UIFont systemFontOfSize:v2 weight:v3];
    r35 = [(id)r26 setFont:r34];
    r36 = [DAITheme primaryText];
    r37 = [(id)r26 setTextColor:r36];
    r38 = [(id)r26 setTextAlignment:1];
    r39 = [(id)r9 addSubview:r26];
    r40 = [self->_rightActionBtn setTranslatesAutoresizingMaskIntoConstraints:0];
    r41 = [(id)r9 addSubview:self->_rightActionBtn];
    r42 = [(id)r12 leadingAnchor];
    r43 = [(id)r9 leadingAnchor];
    r44 = [(id)r42 constraintEqualToAnchor:r43 constant:v3];
    r45 = [(id)r12 centerYAnchor];
    r46 = [(id)r9 centerYAnchor];
    r47 = [(id)r45 constraintEqualToAnchor:r46 constant:v3];
    r48 = [(id)r12 widthAnchor];
    r49 = [(id)r48 constraintEqualToConstant:r46];
    r50 = [(id)r12 heightAnchor];
    r51 = [(id)r50 constraintEqualToConstant:r46];
    r52 = [(id)r26 centerXAnchor];
    r53 = [(id)r9 centerXAnchor];
    r54 = [(id)r52 constraintEqualToAnchor:r53];
    r55 = [(id)r26 centerYAnchor];
    r56 = [(id)r12 centerYAnchor];
    r57 = [(id)r55 constraintEqualToAnchor:r56];
    r58 = [(id)r26 leadingAnchor];
    r59 = [(id)r12 trailingAnchor];
    r60 = [(id)r58 constraintGreaterThanOrEqualToAnchor:r59 constant:v3];
    r61 = [(id)r26 trailingAnchor];
    r62 = [self->_rightActionBtn leadingAnchor];
    r63 = [(id)r61 constraintLessThanOrEqualToAnchor:r62 constant:v3];
    r64 = [self->_rightActionBtn trailingAnchor];
    r65 = [(id)r9 trailingAnchor];
    r66 = [(id)r64 constraintEqualToAnchor:r65 constant:v3];
    r67 = [self->_rightActionBtn centerYAnchor];
    r68 = [(id)r12 centerYAnchor];
    r69 = [(id)r67 constraintEqualToAnchor:r68];
    r70 = [NSArray arrayWithObjects:(v29 - 0xb0) count:10];
    r71 = [NSLayoutConstraint activateConstraints:r70];
    self->_topBarView = r9;
    r72 = [self view];
    r73 = [(id)r72 addSubview:self->_topBarView];
    goto label_0x1ded90;

label_0x1deb60: ;

label_0x1deb68: ;
    r74 = [NSArray arrayWithObjects:(v29 - 0xb8) count:1];
    r75 = [(id)r14 buildDYinsTopBarForViewController:self title:@"评论语音中心" rightButtons:r74];
    self->_topBarView = r75;
    if (!r6) goto label_0x1debb4;

label_0x1debb4: ;
    r76 = [self view];
    r77 = [(id)r76 addSubview:self->_topBarView];
    r78 = [self->_topBarView topAnchor];
    r79 = [self view];
    r80 = [(id)r79 topAnchor];
    r81 = [(id)r78 constraintEqualToAnchor:r80];
    r82 = [self->_topBarView leadingAnchor];
    r83 = [self view];
    r84 = [(id)r83 leadingAnchor];
    r85 = [(id)r82 constraintEqualToAnchor:r84];
    r86 = [self->_topBarView trailingAnchor];
    r87 = [self view];
    r88 = [(id)r87 trailingAnchor];
    r89 = [(id)r86 constraintEqualToAnchor:r88];
    r90 = [self->_topBarView bottomAnchor];
    r91 = [self view];
    r92 = [(id)r91 safeAreaLayoutGuide];
    r93 = [(id)r92 topAnchor];
    r94 = [(id)r90 constraintEqualToAnchor:r93 constant:v3];
    r95 = [NSArray arrayWithObjects:(v29 - 0xd8) count:4];
    r96 = [NSLayoutConstraint activateConstraints:r95];
    r97 = [[UISegmentedControl alloc] initWithItems:@[@"语音包列表", @"AI 变声", @"已保存语音"]];
    self->_tabSeg = r97;
    r98 = [self packListOnlySheet];
    if (!(self->_tabSeg & 1)) goto label_0x1deddc;
    goto label_0x1dedf4;

label_0x1deddc: ;
    r99 = [self initialTab];

label_0x1dedf4: ;
    r100 = [self->_tabSeg setSelectedSegmentIndex:v2];
    r101 = [DAITheme monoSoftBg];
    r102 = [self->_tabSeg setBackgroundColor:r101];
    r103 = [DAITheme monoAccentBg];
    r104 = [self->_tabSeg setSelectedSegmentTintColor:r103];
    r105 = [DAITheme secondaryText];
    r106 = [UIFont systemFontOfSize:r103 weight:v3];
    r107 = [NSDictionary dictionaryWithObjects:(v29 - 0xe8) forKeys:(v29 - 0xf8) count:2];
    r108 = [self->_tabSeg setTitleTextAttributes:r107 forState:0];
    r109 = [DAITheme monoAccentFg];
    r110 = [UIFont systemFontOfSize:r107 weight:0];
    r111 = [NSDictionary dictionaryWithObjects:&local_0xf8 forKeys:&local_0xe8 count:2];
    r112 = [self->_tabSeg setTitleTextAttributes:r111 forState:4];
    r113 = [self->_tabSeg addTarget:self action:@selector(onTabChange) forControlEvents:0x1000];
    r114 = [self packListOnlySheet];
    r115 = [self->_tabSeg setHidden:self];
    r116 = [self view];
    r117 = [(id)r116 addSubview:self->_tabSeg];
    r118 = [[UITableView alloc] initWithFrame:2 style:@selector(onTabChange)];
    self->_tableView = r118;
    r119 = [DAITheme applyAmberStyleToTableView:self->_tableView];
    r120 = [self->_tableView setDataSource:self];
    r121 = [self->_tableView setDelegate:self];
    r122 = [self->_tableView setSectionFooterHeight:self];
    r123 = [self view];
    r124 = [(id)r123 addSubview:self->_tableView];
    r125 = [self view];
    r126 = [(id)r125 bringSubviewToFront:self->_topBarView];
    r127 = [self reloadAllData];
    if ((*stack_chk_guard) != 0) goto label_0x1df030;
    return;

label_0x1df008: ;
    goto label_0x1de794;

label_0x1df018: ;
    r128 = DY_SDK_CALL(dispatch_once, 0x88bab0, __global_block_0x1e56f0);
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
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = [self packListOnlySheet];
    r9 = [self topBarView];
    if (!r8) goto label_0x1df0e4;
    r10 = [(id)r9 setFrame:CGRectMake(0.0, 4, d2, 56)];
    r11 = [self topBarView];
    r12 = [(id)r11 frame];
    r13 = DY_SDK_CALL(CGRectGetMaxY, r12, @selector(viewDidLayoutSubviews));
    goto label_0x1df18c;
    r14 = [(id)r11 frame];
    r15 = DY_SDK_CALL(CGRectGetMaxY, r14, @selector(viewDidLayoutSubviews));
    if (d10 <= 44) goto label_0x1df11c;
    r16 = [self view];
    r17 = [(id)r16 safeAreaInsets];

label_0x1df11c: ;
    r18 = [self isFolderSubpage];
    if (!r18) goto label_0x1df134;
    goto label_0x1df190;

label_0x1df134: ;
    r19 = [self tabSeg];
    r20 = [(id)r19 setFrame:CGRectMake(16, 120, d2, 34)];
    r21 = [self tabSeg];
    r22 = [(id)r21 frame];
    r23 = DY_SDK_CALL(CGRectGetMaxY, r22);

label_0x1df190: ;
    r24 = [self tableView];
    r25 = [(id)r24 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    return;

label_0x1df0e4: ;
label_0x1df18c: ;
    return;
}

// [0x1df1bc..0x1df1ec]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self stopPlayback];
    return;
}

// [0x1df1ec..0x1df2d0]
- (void)onClose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = [self navigationController];
    if (!r1) goto label_0x1df278;
    r2 = [self navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x1df278;
    r5 = [self navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    return;

label_0x1df278: ;
    r7 = [(id)r5 stopPlayback];
    r8 = [(id)r5 onPickAudioPath];
    r9 = [(id)r5 setOnPickAudioPath:0];
    r10 = [(id)r5 dismissViewControllerAnimated:1 completion:&local_0x8];
    return;
}

// [0x1df2d0..0x1df328]
- (void)onTabChange {
    DYVal r1, r2, r3, r4;
    r1 = [self tabSeg];
    r2 = [(id)r1 selectedSegmentIndex];
    r3 = [self rightActionBtn];
    r4 = [(id)r3 setHidden:(r2 != 0)];
    [self reloadAllData];
    return;
}

// [0x1df328..0x1df468]
- (id)allRootFolderNames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50, local_0xf;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x1e2e48(v30);
    r2 = [NSFileManager defaultManager];
    r3 = [NSMutableArray array];
    r4 = [(id)r2 contentsOfDirectoryAtPath:r1 error:0];
    r5 = [(id)r4 sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r6) goto label_0x1df440;

label_0x1df3c4: ;
    if ((*v8) == @selector(liveBadgeGrad)) goto label_0x1df3d4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] hasPrefix:@"."];
    if ((r8 & 1)) goto label_0x1df42c;
    r9 = [(*v8)[0] hasPrefix:@"_"];
    if ((r9 & 1)) goto label_0x1df42c;
    r10 = [(id)r1 stringByAppendingPathComponent:(*v8)[0]];
    r11 = [(id)r2 fileExistsAtPath:r10 isDirectory:&local_0xf];
    if (0 != 1) goto label_0x1df42c;
    r12 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x1df3c8;
    r13 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x1df3c4;
    if ((*stack_chk_guard) != 0) goto label_0x1df464;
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
    r2 = [NSFileManager defaultManager];
    r3 = [NSSet setWithArray:@[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff"]];
    r4 = [self fileItems];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x1df548;

label_0x1df4fc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1df50c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x1df50c: ;
    r7 = [v8[0] objectForKeyedSubscript:@"full"];
    r8 = [(id)r7 length];
    if (r8) goto label_0x1df6e8;
    if ((0 + 1) < r5) goto label_0x1df500;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r9) goto label_0x1df4fc;
    r10 = [self allRootFolderNames];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (!r11) goto label_0x1df6e0;

label_0x1df588: ;

label_0x1df594: ;
    if ((*v8) == v9) goto label_0x1df5a4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x1df5a4: ;
    r13 = [(id)r1 stringByAppendingPathComponent:v8[0]];
    r14 = [(id)r2 contentsOfDirectoryAtPath:r13 error:0];
    r15 = [(id)r14 sortedArrayUsingSelector:v8[0x280]];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r16) goto label_0x1df6a8;

label_0x1df608: ;
    if ((*v8) == (*v8)) goto label_0x1df618;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x1df618: ;
    r18 = [v8[0] hasPrefix:@"."];
    if ((r18 & 1)) goto label_0x1df660;
    r19 = [v8[0] pathExtension];
    r20 = [(id)r19 lowercaseString];
    r21 = [(id)r3 containsObject:r20];
    if (r21) goto label_0x1df684;
    if ((0 + 1) < r16) goto label_0x1df60c;
    r22 = [(id)r15 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r22) goto label_0x1df608;
    goto label_0x1df6ac;

label_0x1df684: ;
    r23 = [(0 + 1) stringByAppendingPathComponent:v8[0]];
    goto label_0x1df6ac;

label_0x1df6a8: ;
    if (!1) goto label_0x1df708;
    if ((v8[0] + 1) < v8) goto label_0x1df594;
    r24 = [(id)r15 countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (r24) goto label_0x1df588;

label_0x1df6e0: ;
    goto label_0x1df710;

label_0x1df6e8: ;
    r25 = [(v8[0] + 1) objectForKeyedSubscript:@"full"];
    goto label_0x1df710;

label_0x1df708: ;
    if ((*stack_chk_guard) != v8) goto label_0x1df738;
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
    r1 = [self isFolderSubpage];
    r2 = [self packListOnlySheet];
    if (!(v23 & 1)) goto label_0x1df778;
    goto label_0x1df794;

label_0x1df778: ;
    r3 = [self tabSeg];
    r4 = [(id)r3 selectedSegmentIndex];

label_0x1df794: ;
    r5 = [self rightActionBtn];
    r6 = [(id)r5 setHidden:(r4 != 0)];
    if ((v23 & 1)) goto label_0x1df7b4;

label_0x1df7b4: ;
    r7 = hook_or_fn_0x1e2e48();
    r8 = [NSFileManager defaultManager];
    r9 = [NSSet setWithArray:@[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff"]];
    if (!(r1 & 1)) goto label_0x1df9c4;
    r10 = [self currentFolder];
    r11 = [(id)r7 stringByAppendingPathComponent:r10];
    r12 = [NSMutableArray array];
    r13 = [(id)r8 contentsOfDirectoryAtPath:r11 error:0];
    r14 = [(id)r13 sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r15) goto label_0x1df9bc;

label_0x1df898: ;

label_0x1df89c: ;
    if ((*v8) == @selector(liveBadgeGrad)) goto label_0x1df8ac;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x1df8ac: ;
    r17 = [v8[0] hasPrefix:@"."];
    if ((r17 & 1)) goto label_0x1df9a0;
    r18 = [v8[0] pathExtension];
    r19 = [(id)r18 lowercaseString];
    r20 = [(id)r9 containsObject:r19];
    if (!r20) goto label_0x1df9a0;
    r21 = [(id)r11 stringByAppendingPathComponent:v8[0]];
    r22 = [(id)r21 currentFolder];
    r23 = [(id)r22 stringByAppendingPathComponent:v8[0]];
    r24 = [v8[0] stringByDeletingPathExtension];
    r25 = [NSDictionary dictionaryWithObjects:(v29 - 0xf8) forKeys:&local_0x280 count:3];
    r26 = [(id)r12 addObject:r25];
    if ((0 + 1) < r15) goto label_0x1df89c;
    r27 = [(id)r14 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r27) goto label_0x1df898;
    goto label_0x1dfce4;

label_0x1df9c4: ;
    r28 = [NSMutableArray array];
    r29 = [NSMutableArray array];
    r30 = [(id)r24 contentsOfDirectoryAtPath:r27 error:0];
    r31 = [(id)r30 sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    r32 = [(id)r31 countByEnumeratingWithState:&local_0xb0 objects:&local_0x200 count:16];
    if (!r32) goto label_0x1dfce0;

label_0x1dfa5c: ;

label_0x1dfa64: ;
    if ((*v8) == @selector(liveBadgeGrad)) goto label_0x1dfa80;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);

label_0x1dfa80: ;
    r34 = [v8[v9] hasPrefix:@"."];
    if ((r34 & 1)) goto label_0x1dfcb8;
    r35 = [v8[v9] hasPrefix:@"_"];
    if ((r35 & 1)) goto label_0x1dfcb8;
    r36 = [(id)r27 stringByAppendingPathComponent:v8[v9]];
    r37 = [(id)r24 fileExistsAtPath:r36 isDirectory:&local_0xaf];
    if (0 != 1) goto label_0x1dfb88;
    r38 = [(id)r24 contentsOfDirectoryAtPath:r36 error:0];
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x60 objects:&local_0x180 count:16];
    if (!r39) goto label_0x1dfc2c;

label_0x1dfb08: ;
    if ((*v8) == (*0)) goto label_0x1dfb18;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x1dfb18: ;
    r41 = [v8[0] hasPrefix:@"."];
    if ((r41 & 1)) goto label_0x1dfb68;
    r42 = [v8[0] pathExtension];
    r43 = [(id)r42 lowercaseString];
    r44 = [(id)r9 containsObject:r43];
    if ((0 + 1) < r39) goto label_0x1dfb0c;
    r45 = [(id)r38 countByEnumeratingWithState:&local_0x60 objects:&local_0x180 count:16];
    if (r45) goto label_0x1dfb08;
    goto label_0x1dfc30;

label_0x1dfb88: ;
    r46 = [(id)r43 pathExtension];
    r47 = [(id)r46 lowercaseString];
    r48 = [(id)r9 containsObject:r47];
    if (!r48) goto label_0x1dfca8;
    r49 = [(id)r43 stringByDeletingPathExtension];
    r50 = [NSDictionary dictionaryWithObjects:&local_0x148 forKeys:&local_0x130 count:3];
    r51 = [(id)r29 addObject:r50];
    goto label_0x1dfc9c;

label_0x1dfc2c: ;

label_0x1dfc30: ;
    r52 = [NSNumber numberWithInteger:0];
    r53 = [NSDictionary dictionaryWithObjects:&local_0x170 forKeys:&local_0x160 count:2];
    r54 = [(id)r28 addObject:r53];

label_0x1dfcb8: ;
    if ((v9 + 1) < r32) goto label_0x1dfa64;
    r55 = [(id)r31 countByEnumeratingWithState:&local_0xb0 objects:&local_0x200 count:16];
    if (r55) goto label_0x1dfa5c;

label_0x1dfce0: ;

label_0x1dfce4: ;
    r56 = [@selector(liveBadgeGrad) setFolderEntries:r28];
    r57 = [@selector(liveBadgeGrad) setFileItems:r29];
    r58 = hook_or_fn_0x1de3b4(r28, r29);
    r59 = [(id)r53 contentsOfDirectoryAtPath:r58 error:0];
    r60 = [(id)r59 sortedArrayUsingComparator:__global_block_0x1e56d4];
    r61 = [@selector(liveBadgeGrad) setSavedFiles:((r60 == 0) ? NSArray0__struct : r60)];
    r62 = [@selector(liveBadgeGrad) tableView];
    r63 = [(id)r62 reloadData];
    if ((*stack_chk_guard) != NSArray0__struct) goto label_0x1dfda4;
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
    r1 = [(id)g_data_0x88baa8 stop];
    g_data_0x88baa8 = 0;
    [self setPlayingPath:0];
    return;
}

// [0x1dfde0..0x1dff28]
- (void)playOrTogglePath:(id)playOrTogglePath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [self playingPath];
    r2 = [(id)r1 isEqualToString:playOrTogglePath];
    if (!r2) goto label_0x1dfe2c;
    r3 = [(id)g_data_0x88baa8 isPlaying];
    if (!r3) goto label_0x1dfe30;
    r4 = [self stopPlayback];
    goto label_0x1dfef4;
    r5 = [self stopPlayback];
    r6 = playOrTogglePath.length;
    if (!r6) goto label_0x1dff1c;
    r7 = [NSFileManager defaultManager];
    r8 = [(id)r7 fileExistsAtPath:playOrTogglePath];
    if (!r8) goto label_0x1dff1c;
    r9 = [AVAudioSession sharedInstance];
    r10 = [(id)r9 setCategory:(*AVAudioSessionCategoryPlayback) error:0];
    r11 = [AVAudioSession sharedInstance];
    r12 = [(id)r11 setActive:1 error:0];
    r13 = [NSURL fileURLWithPath:playOrTogglePath];
    r14 = [[AVAudioPlayer alloc] initWithContentsOfURL:r13 error:0];
    g_data_0x88baa8 = r14;
    r15 = [(id)g_data_0x88baa8 setDelegate:self];
    r16 = [(id)g_data_0x88baa8 play];
    if (!r16) goto label_0x1dff10;
    r17 = [self setPlayingPath:playOrTogglePath];

label_0x1dfef4: ;
    r18 = [self tableView];
    r19 = [(id)r18 reloadData];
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
    r1 = [self setPlayingPath:0];
    r2 = [self tableView];
    r3 = [(id)r2 reloadData];
    return;
}

// [0x1dff5c..0x1dff60]
- (void)onFolderImportTap {
    [self openAudioOrZipPicker];
    return;
}

// [0x1dff60..0x1e00d0]
- (void)onRightAdd {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x58, local_0x60, local_0x8;
    DYVal stack_chk_guard;
    *&local_0x58 = /* weak */ self;
    r1 = [DAIInsDialogAction actionWithTitle:@"导入音频 / ZIP 语音包" style:0 handler:&local_0x30];
    r2 = [DAIInsDialogAction actionWithTitle:@"新建文件夹" style:1 handler:&local_0x8];
    r3 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r4 = [NSArray arrayWithObjects:&local_0x60 count:3];
    r5 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"folder.badge.plus" title:@"管理语音包" message:0 actions:r4];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1e00a8;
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
    r1 = [UIAlertController alertControllerWithTitle:@"新建文件夹" message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x1e567c];
    *&local_0x38 = /* weak */ self;
    r3 = [UIAlertAction actionWithTitle:@"创建" style:0 handler:&local_0x8];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r6 = [(id)r1 addAction:r5];
    r7 = [self presentViewController:r1 animated:1 completion:0];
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
    r1 = [UIAlertController alertControllerWithTitle:@"重命名文件夹" message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x48];
    *&local_0x40 = /* weak */ self;
    r3 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x8];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r6 = [(id)r1 addAction:r5];
    r7 = [self presentViewController:r1 animated:1 completion:0];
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
    r1 = [NSString stringWithFormat:@"删除文件夹「%@」？"];
    r2 = [DAITheme presentInsDialogFromViewController:self symbolName:@"trash" title:r1 message:@"该文件夹内的语音包也会一并删除" primaryButtonTitle:@"删除" secondaryButtonTitle:@"取消" onPrimary:&hook_or_fn_0x1e52b4 onSecondary:0x750ba8];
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
    r1 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r2 = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:r1 asCopy:1];
    r3 = [(id)r2 setAllowsMultipleSelection:1];
    r4 = [(id)r2 setDelegate:self];
    r5 = [self presentViewController:r2 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1e0450;
    return;

label_0x1e0450: ;
    return;
}

// [0x1e0454..0x1e04fc]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = didPickDocumentsAtURLs.count;
    if (!r1) goto label_0x1e04f0;
    r2 = [self currentFolder];
    r3 = [(id)r2 copy];
    *(v29 - 0x28) = /* weak */ self;
    r4 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, documentPicker, didPickDocumentsAtURLs);
    r5 = DY_SDK_CALL(dispatch_async, r4, &local_0x0, documentPicker, didPickDocumentsAtURLs);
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
    r1 = [self allRootFolderNames];
    r2 = [NSMutableArray array];
    *&local_0xc8 = /* weak */ self;
    r3 = [self isFolderSubpage];
    if (!r3) goto label_0x1e05e4;
    r4 = [DAIInsDialogAction actionWithTitle:@"移到根目录" style:1 handler:&local_0x90];
    r5 = [(id)r2 addObject:r4];
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r6) goto label_0x1e06d4;

label_0x1e0608: ;
    if ((*v8) == g_data_0x1e4408) goto label_0x1e0618;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x1e0618: ;
    r8 = [self currentFolder];
    r9 = [v8[0] isEqualToString:r8];
    if ((r9 & 1)) goto label_0x1e06bc;
    r10 = [DAIInsDialogAction actionWithTitle:v8[0] style:1 handler:&local_0x10];
    r11 = [(id)r2 addObject:r10];
    if ((0 + 1) < r6) goto label_0x1e060c;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r12) goto label_0x1e0608;
    r13 = [(id)r2 count];
    if (!r13) goto label_0x1e0738;
    r14 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r15 = [(id)r2 addObject:r14];
    r16 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"folder" title:@"移动到" message:0 actions:r2];
    goto label_0x1e0744;

label_0x1e0738: ;
    r17 = hook_or_fn_0x1f7510(@"请先新建目标文件夹");

label_0x1e0744: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e0778;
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
    r2 = [self firstAvailablePackFullPath];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1e0894;
    r4 = DY_SDK_CALL(NSTemporaryDirectory, r3);
    r5 = [(id)r4 stringByAppendingPathComponent:@"di_dsp_preview.m4a"];
    r6 = hook_or_fn_0x1e3880(r4, @"di_dsp_preview.m4a");
    if (r6) goto label_0x1e0874;
    r7 = hook_or_fn_0x1e39b8(r6, @"di_dsp_preview.m4a");
    if (d0 <= 1) goto label_0x1e0874;
    r8 = hook_or_fn_0x1e3a38(r7, @"di_dsp_preview.m4a");
    if ((d0 + -1) <= 0.01f) goto label_0x1e0874;
    r9 = [self playOrTogglePath:r2];
    goto label_0x1e08b0;
    r10 = hook_or_fn_0x1e3ac4(r2, r5, r2);
    if (!r10) goto label_0x1e08a4;
    r11 = [self playOrTogglePath:r5];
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
    r1 = [self isFolderSubpage];
    if (!(r1 & 1)) goto label_0x1e08e4;

label_0x1e08dc: ;
    goto label_0x1e09a4;
    r2 = [self packListOnlySheet];
    if ((r2 & 1)) goto label_0x1e0910;
    r3 = [self tabSeg];
    r4 = [(id)r3 selectedSegmentIndex];
    if (r4 == 1) goto label_0x1e0998;
    if (r4) goto label_0x1e08dc;

label_0x1e0910: ;
    r5 = [self folderEntries];
    r6 = [(id)r5 count];
    if (!r6) goto label_0x1e0930;
    goto label_0x1e0950;

label_0x1e0930: ;
    r7 = [self fileItems];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x1e09a0;

label_0x1e0950: ;
    r9 = [self folderEntries];
    r10 = [(id)r9 count];
    r11 = [self fileItems];
    r12 = [(id)r11 count];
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
    r1 = [self isFolderSubpage];
    if (!(r1 & 1)) goto label_0x1e09d0;
    goto label_0x1e0a28;
    r2 = [self packListOnlySheet];
    if (!(r2 & 1)) goto label_0x1e09e0;
    goto label_0x1e09fc;

label_0x1e09e0: ;
    r3 = [self tabSeg];
    r4 = [(id)r3 selectedSegmentIndex];

label_0x1e09fc: ;
    if (isFolderSection != 1) goto label_0x1e0a28;
    if (!(r4 == 0)) goto label_0x1e0a28;
    r5 = [self folderEntries];
    r6 = [(id)r5 count];

label_0x1e0a28: ;
    return (r6 != 0);

label_0x1e09d0: ;
    return (BOOL)DYVal();
}

// [0x1e0a34..0x1e0b58]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self isFolderSubpage];
    if (!r1) goto label_0x1e0aac;
    r2 = [self fileItems];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1e0b00;
    r4 = [self fileItems];
    r5 = [(id)r4 count];
    r6 = [NSString stringWithFormat:@"语音包 (%lu)"];
    goto label_0x1e0b04;
    r7 = [(id)r6 packListOnlySheet];
    if ((r7 & 1)) goto label_0x1e0ad8;
    r8 = [(id)r6 tabSeg];
    r9 = [(id)r8 selectedSegmentIndex];
    if (r9 == 1) goto label_0x1e0b20;
    if (r9) goto label_0x1e0b4c;

label_0x1e0ad8: ;
    if (!r2) goto label_0x1e0b14;
    r10 = [(id)r6 isFolderSection:r2];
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
    r1 = [self isFolderSubpage];
    if (!r1) goto label_0x1e0b9c;

label_0x1e0b74: ;
    r2 = [self fileItems];
    r3 = [(id)r2 count];

label_0x1e0b94: ;
    return v0;
    r4 = [(id)r2 packListOnlySheet];
    if ((r4 & 1)) goto label_0x1e0bc8;
    r5 = [(id)r2 tabSeg];
    r6 = [(id)r5 selectedSegmentIndex];
    if (r6 == 1) goto label_0x1e0c00;
    if (r6) goto label_0x1e0c10;

label_0x1e0bc8: ;
    if (!r3) goto label_0x1e0bf8;
    r7 = [(id)r2 isFolderSection:r3];
    if (!r7) goto label_0x1e0b74;
    r8 = [(id)r2 folderEntries];
    r9 = [(id)r8 count];
    goto label_0x1e0b94;

label_0x1e0bf8: ;
    goto label_0x1e0b94;

label_0x1e0c00: ;
    goto label_0x1e0b94;

label_0x1e0c10: ;
    r10 = [(id)r8 savedFiles];
    goto label_0x1e0b84;

label_0x1e0b84: ;
label_0x1e0b9c: ;
    return (NSInteger)DYVal();
}

// [0x1e0c24..0x1e0d40] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled
- (void)onSwitchPackEnabled:(id)onSwitchPackEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [onSwitchPackEnabled isOn];
    r3 = [(id)r1 setBool:r2 forKey:@"DYInsPro_VoicePackEnabled"];
    r4 = [onSwitchPackEnabled isOn];
    if (!r4) goto label_0x1e0d20;
    r5 = hook_or_fn_0x1e3718(onSwitchPackEnabled, r2, @"DYInsPro_VoicePackEnabled");
    r6 = [(id)r5 length];
    if (r6) goto label_0x1e0d20;
    r7 = [self fileItems];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x1e0d20;
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [self fileItems];
    r11 = [(id)r10 firstObject];
    r12 = [(id)r11 objectForKeyedSubscript:@"rel"];
    r13 = [(id)r9 setObject:r12 forKey:@"DYInsPro_ActiveVoicePackRel_v2"];

label_0x1e0d20: ;
    r14 = [self tableView];
    r15 = [(id)r14 reloadData];
    return;
}

// [0x1e0d40..0x1e0d98] // Keys: DYInsPro_VoicePackOneShot
- (void)onSwitchOneShot:(id)onSwitchOneShot {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [onSwitchOneShot isOn];
    r3 = [(id)r1 setBool:r2 forKey:@"DYInsPro_VoicePackOneShot"];
    return;
}

// [0x1e0d98..0x1e0e40] // Keys: DYInsPro_VoiceChangerEnabled, DYInsPro_VoiceChangerPreset
- (void)onSwitchChangerEnabled:(id)onSwitchChangerEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [onSwitchChangerEnabled isOn];
    r3 = [(id)r1 setBool:r2 forKey:@"DYInsPro_VoiceChangerEnabled"];
    r4 = [onSwitchChangerEnabled isOn];
    if (!r4) goto label_0x1e0e20;
    r5 = hook_or_fn_0x1e3880(onSwitchChangerEnabled, r2, @"DYInsPro_VoiceChangerEnabled");
    if (r5) goto label_0x1e0e20;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 setInteger:1 forKey:@"DYInsPro_VoiceChangerPreset"];

label_0x1e0e20: ;
    r8 = [self tableView];
    r9 = [(id)r8 reloadData];
    return;
}

// [0x1e0e40..0x1e0e7c]
- (void)onRowPlayTap:(id)onRowPlayTap {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, onRowPlayTap, "di_play_path", onRowPlayTap);
    r2 = [self playOrTogglePath:r1];
    return;
}

// [0x1e0e7c..0x1e1208] // Keys: DYInsPro_ActiveVoicePackRel_v2
- (id)buildAudioCellForItem:(id)buildAudioCellForItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v0, v30;
    double d10 = 0.0, d9 = 0.0;
    r1 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r2 = [DAITheme styleCell:r1];
    r3 = [buildAudioCellForItem objectForKeyedSubscript:@"rel"];
    r4 = [buildAudioCellForItem objectForKeyedSubscript:@"full"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 stringForKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r7 = [(id)r6 isEqualToString:r3];
    r8 = [self playingPath];
    r9 = [(id)r8 isEqualToString:r4];
    r10 = hook_or_fn_0x1e38e8(r4, v30, r4, 0);
    r11 = [buildAudioCellForItem objectForKeyedSubscript:@"name"];
    r12 = [NSString stringWithFormat:@"%@  %@"];
    r13 = [(id)r1 textLabel];
    r14 = [(id)r13 setText:r12];
    r15 = [UIFont systemFontOfSize:r12 weight:0];
    r16 = [(id)r1 textLabel];
    r17 = [(id)r16 setFont:r15];
    if (d9 <= 0.1) goto label_0x1e1070;
    r18 = [NSString stringWithFormat:@"%.1f 秒%@"];
    goto label_0x1e1080;

label_0x1e1070: ;

label_0x1e1080: ;
    r19 = [(id)r1 detailTextLabel];
    r20 = [(id)r19 setText:((r18 != 0) ? @"已选中" : 0)];
    if (d9 <= d10) goto label_0x1e10a8;

label_0x1e10a8: ;
    r21 = [UIButton buttonWithType:1];
    r22 = [(id)r21 setFrame:CGRectMake(0.0, 0.0, 56, 28)];
    if (!r9) goto label_0x1e10e8;
    r23 = [DAITheme monoAccentBg];
    goto label_0x1e10f4;

label_0x1e10e8: ;
    r24 = [(id)v0 monoSoftBg];
    r25 = [(id)r21 setBackgroundColor:r24];
    if (!(r9 & 1)) goto label_0x1e1140;
    r26 = [(id)r21 layer];
    r27 = [(id)r26 setCornerRadius:14];
    r28 = [(id)r21 setTitle:@"停止" forState:0];
    r29 = [DAITheme monoAccentFg];
    goto label_0x1e117c;

label_0x1e1140: ;
    r30 = [(id)r21 layer];
    r31 = [(id)r30 setCornerRadius:14];
    r32 = [(id)r21 setTitle:@"试听" forState:0];
    r33 = [DAITheme primaryText];
    r34 = [(id)r21 setTitleColor:r33 forState:0];
    r35 = [UIFont systemFontOfSize:r33 weight:0];
    r36 = [(id)r21 titleLabel];
    r37 = [(id)r36 setFont:r35];
    r38 = DY_SDK_CALL(objc_setAssociatedObject, r21, "di_play_path", r4, 3);
    r39 = [(id)r21 addTarget:self action:@selector(onRowPlayTap:) forControlEvents:64];
    r40 = [(id)r1 setAccessoryView:r21];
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
    r1 = [self isFolderSubpage];
    if (!r1) goto label_0x1e1288;
    r2 = [self fileItems];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1e14ac;
    r4 = [self fileItems];
    r5 = [cellForRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [self buildAudioCellForItem:r6];
    goto label_0x1e15fc;

label_0x1e1288: ;
    r8 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r9 = [DAITheme styleCell:r8];
    r10 = [(id)r7 packListOnlySheet];
    if ((r10 & 1)) goto label_0x1e12dc;
    r11 = [(id)r7 tabSeg];
    r12 = [(id)r11 selectedSegmentIndex];
    if (r12 == 1) goto label_0x1e1604;
    if (r12) goto label_0x1e1678;
    r13 = [cellForRowAtIndexPath section];
    if (!r13) goto label_0x1e1544;
    r14 = [cellForRowAtIndexPath section];
    r15 = [(id)r7 isFolderSection:r14];
    if (!r15) goto label_0x1e15a4;
    r16 = [(id)r7 folderEntries];
    r17 = [cellForRowAtIndexPath row];
    r18 = [(id)r16 objectAtIndexedSubscript:r17];
    r19 = [[UITableViewCell alloc] initWithStyle:1 reuseIdentifier:0];
    r20 = [DAITheme styleCell:r19];
    r21 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:0];
    r22 = [UIImage systemImageNamed:@"folder.fill" withConfiguration:r21];
    r23 = [(id)r22 imageWithRenderingMode:2];
    r24 = [(id)r19 imageView];
    r25 = [(id)r24 setImage:r23];
    r26 = [DAITheme primaryText];
    r27 = [(id)r19 imageView];
    r28 = [(id)r27 setTintColor:r26];
    r29 = [(id)r18 objectForKeyedSubscript:@"name"];
    r30 = [(id)r19 textLabel];
    r31 = [(id)r30 setText:r29];
    r32 = [UIFont systemFontOfSize:r29 weight:r21];
    r33 = [(id)r19 textLabel];
    r34 = [(id)r33 setFont:r32];
    r35 = [(id)r18 objectForKeyedSubscript:@"count"];
    r36 = [NSString stringWithFormat:@"%@ 条"];
    r37 = [(id)r19 detailTextLabel];
    r38 = [(id)r37 setText:r36];
    r39 = [(id)r19 setAccessoryType:1];
    goto label_0x1e15f8;

label_0x1e14ac: ;
    r40 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r41 = [DAITheme styleCell:r40];
    r42 = [(id)r40 textLabel];
    r43 = [(id)r42 setText:@"此文件夹为空"];
    r44 = [DAITheme secondaryText];
    r45 = [(id)r40 textLabel];
    r46 = [(id)r45 setTextColor:r44];
    r47 = [(id)r40 detailTextLabel];
    r48 = [(id)r47 setText:@"点击此处或右上角「+ 导入」添加音频 / ZIP"];
    goto label_0x1e19c4;
    r49 = [(id)r47 setSelectionStyle:0];
    r50 = [cellForRowAtIndexPath row];
    r51 = [(id)r47 textLabel];
    if (!r50) goto label_0x1e1734;
    r52 = [(id)r51 setText:@"发完一条自动复位"];
    r53 = hook_or_fn_0x1e3800(r51, @"发完一条自动复位", 0);
    r54 = [DAITheme amberSwitchOn:r53 target:r40 action:@selector(onSwitchOneShot:)];
    r55 = [(id)r47 setAccessoryView:r54];
    goto label_0x1e19b4;

label_0x1e15a4: ;
    r56 = [(id)r40 fileItems];
    r57 = [(id)r56 count];
    if (!r57) goto label_0x1e17a8;
    r58 = [(id)r40 fileItems];
    r59 = [cellForRowAtIndexPath row];
    r60 = [(id)r58 objectAtIndexedSubscript:r59];
    r61 = [(id)r40 buildAudioCellForItem:r60];
    goto label_0x1e19c4;
    r62 = [cellForRowAtIndexPath section];
    if (!r62) goto label_0x1e181c;
    r63 = [cellForRowAtIndexPath section];
    if (r63 != 1) goto label_0x1e18c8;
    r64 = [cellForRowAtIndexPath row];
    r65 = [@[@"原声", @"萝莉音", @"御姐音", @"大叔音", @"正太音", @"空灵回响", @"机械电音"] objectAtIndexedSubscript:r64];
    r66 = [(id)r47 textLabel];
    r67 = [(id)r66 setText:r65];
    r68 = hook_or_fn_0x1e3880(r65, r65);
    r69 = [cellForRowAtIndexPath row];
    r70 = [DAITheme makeCheckBadgeSelected:(r68 == r69)];
    goto label_0x1e1868;

label_0x1e1678: ;
    r71 = [DAITheme savedFiles];
    r72 = [(id)r71 count];
    if (!r72) goto label_0x1e1874;
    r73 = [DAITheme savedFiles];
    r74 = [cellForRowAtIndexPath row];
    r75 = [(id)r73 objectAtIndexedSubscript:r74];
    r76 = hook_or_fn_0x1de3b4(r73, r74);
    r77 = [(id)r76 stringByAppendingPathComponent:r75];
    r78 = [DAITheme playingPath];
    r79 = [(id)r78 isEqualToString:r77];
    r80 = [(id)r75 stringByDeletingPathExtension];
    r81 = [(id)r47 textLabel];
    r82 = [(id)r81 setText:r80];
    if (!(r79 & 1)) goto label_0x1e18f4;
    goto label_0x1e1924;

label_0x1e1734: ;
    r83 = [(id)r75 setText:@"启用语音包直发"];
    r84 = hook_or_fn_0x1e3718(r75, @"启用语音包直发");
    r85 = [(id)r84 length];
    if (!r85) goto label_0x1e1958;
    r86 = [(id)r84 lastPathComponent];
    r87 = [(id)r86 stringByDeletingPathExtension];
    r88 = [NSString stringWithFormat:@"当前：%@"];
    goto label_0x1e195c;

label_0x1e17a8: ;
    r89 = [(id)r47 textLabel];
    r90 = [(id)r89 setText:@"暂无语音包"];
    r91 = [DAITheme secondaryText];
    r92 = [(id)r47 textLabel];
    r93 = [(id)r92 setTextColor:r91];
    r94 = [(id)r47 detailTextLabel];
    r95 = [(id)r94 setText:@"点击右上角「+ 添加」新建文件夹或导入音频 / ZIP"];
    goto label_0x1e18c0;
    r96 = [(id)r47 setSelectionStyle:0];
    r97 = [(id)r47 textLabel];
    r98 = [(id)r97 setText:@"开启评论区 AI 录音变声"];
    r99 = hook_or_fn_0x1e383c(r97, @"开启评论区 AI 录音变声");
    r100 = [DAITheme amberSwitchOn:r99 target:r94 action:@selector(onSwitchChangerEnabled:)];
    r101 = [(id)r47 setAccessoryView:r100];
    goto label_0x1e18c0;

label_0x1e1874: ;
    r102 = [(id)r47 textLabel];
    r103 = [(id)r102 setText:@"暂无已保存语音"];
    r104 = [DAITheme secondaryText];
    r105 = [(id)r47 textLabel];
    r106 = [(id)r105 setTextColor:r104];

label_0x1e18c0: ;
    goto label_0x1e19b8;

label_0x1e18c8: ;
    r107 = [(id)r47 textLabel];
    r108 = [(id)r107 setText:@"试听当前变声效果"];
    r109 = [(id)r47 setAccessoryType:1];
    goto label_0x1e19bc;

label_0x1e18f4: ;
    r110 = hook_or_fn_0x1e38e8(r85);
    r111 = [NSString stringWithFormat:@"%.1f 秒"];

label_0x1e1924: ;
    r112 = [(id)r47 detailTextLabel];
    r113 = [(id)r112 setText:r111];
    if ((r107 & 1)) goto label_0x1e1944;
    r114 = [(id)r47 setAccessoryType:1];
    goto label_0x1e19c0;

label_0x1e1958: ;

label_0x1e195c: ;
    r115 = [(id)r47 detailTextLabel];
    r116 = [(id)r115 setText:0];
    if (!r85) goto label_0x1e1984;

label_0x1e1984: ;
    r117 = hook_or_fn_0x1e37bc();
    r118 = [DAITheme amberSwitchOn:r117 target:r107 action:@selector(onSwitchPackEnabled:)];
    r119 = [(id)r47 setAccessoryView:r118];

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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self isFolderSubpage];
    if (!r2) goto label_0x1e1ad8;
    r3 = [self fileItems];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x1e1bf8;
    r5 = [self fileItems];
    r6 = [didSelectRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [self onPickAudioPath];
    if (!r8) goto label_0x1e1cd4;
    r9 = [self stopPlayback];
    r10 = [self onPickAudioPath];
    r11 = [self setOnPickAudioPath:0];
    r12 = [(id)r7 objectForKeyedSubscript:@"full"];
    r13 = [self dismissViewControllerAnimated:1 completion:&local_0x40];

label_0x1e1acc: ;
    goto label_0x1e1d84;

label_0x1e1ad8: ;
    r14 = [self packListOnlySheet];
    if (!(r14 & 1)) goto label_0x1e1bc8;
    r15 = [didSelectRowAtIndexPath section];
    if (r15 < 1) goto label_0x1e1d94;
    r16 = [didSelectRowAtIndexPath section];
    r17 = [self isFolderSection:r16];
    if (!r17) goto label_0x1e1c04;
    r18 = [self folderEntries];
    r19 = [didSelectRowAtIndexPath row];
    r20 = [(id)r18 objectAtIndexedSubscript:r19];
    r21 = [(id)r20 objectForKeyedSubscript:@"name"];
    r22 = [DIProVoiceHubVC new];
    r23 = [self packListOnlySheet];
    r24 = [(id)r22 setPackListOnlySheet:r23];
    r25 = [(id)r22 setCurrentFolder:r21];
    r26 = [self customSheetTitle];
    r27 = [(id)r22 setCustomSheetTitle:r26];
    r28 = [self onPickAudioPath];
    r29 = [(id)r22 setOnPickAudioPath:r28];
    r30 = [self navigationController];
    if (!r30) goto label_0x1e1e9c;
    r31 = [self navigationController];
    r32 = [(id)r31 pushViewController:r22 animated:1];
    goto label_0x1e1d80;

label_0x1e1bc8: ;
    r33 = [(id)r31 tabSeg];
    r34 = [(id)r33 selectedSegmentIndex];
    if (r34 == 2) goto label_0x1e1e24;
    if (r34 == 1) goto label_0x1e1da0;
    if (!r34) goto label_0x1e1ae4;
    goto label_0x1e1d94;

label_0x1e1bf8: ;
    r35 = [(id)r31 openAudioOrZipPicker];
    goto label_0x1e1d94;

label_0x1e1c04: ;
    r36 = [(id)r31 fileItems];
    r37 = [(id)r36 count];
    if (!r37) goto label_0x1e1ea4;
    r38 = [(id)r31 fileItems];
    r39 = [didSelectRowAtIndexPath row];
    r40 = [(id)r38 objectAtIndexedSubscript:r39];
    r41 = [(id)r31 onPickAudioPath];
    if (!r41) goto label_0x1e1cd4;
    r42 = [(id)r31 stopPlayback];
    r43 = [(id)r31 onPickAudioPath];
    r44 = [(id)r31 setOnPickAudioPath:0];
    r45 = [(id)r40 objectForKeyedSubscript:@"full"];
    r46 = [(id)r31 dismissViewControllerAnimated:1 completion:&local_0x10];
    goto label_0x1e1acc;
    r47 = NSUserDefaults.standardUserDefaults;
    r48 = [(id)r40 objectForKeyedSubscript:@"rel"];
    r49 = [(id)r47 setObject:r48 forKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r50 = NSUserDefaults.standardUserDefaults;
    r51 = [(id)r50 setBool:1 forKey:@"DYInsPro_VoicePackEnabled"];
    r52 = [(id)r31 tableView];
    r53 = [(id)r52 reloadData];
    r54 = [(id)r40 objectForKeyedSubscript:@"name"];
    r55 = [NSString stringWithFormat:@"已选中「%@」"];
    r56 = hook_or_fn_0x1f7510(r55, @"已选中「%@」", @"DYInsPro_VoicePackEnabled");

label_0x1e1d80: ;

label_0x1e1d84: ;

label_0x1e1d90: ;
    return;
    r57 = [didSelectRowAtIndexPath section];
    if (r57 != 1) goto label_0x1e1eb0;
    r58 = NSUserDefaults.standardUserDefaults;
    r59 = [didSelectRowAtIndexPath row];
    r60 = [(id)r58 setInteger:r59 forKey:@"DYInsPro_VoiceChangerPreset"];
    r61 = [didSelectRowAtIndexPath row];
    if (r61 < 1) goto label_0x1e1e08;
    r62 = NSUserDefaults.standardUserDefaults;
    r63 = [(id)r62 setBool:1 forKey:@"DYInsPro_VoiceChangerEnabled"];

label_0x1e1e08: ;
    r64 = [(id)r55 tableView];
    r65 = [(id)r64 reloadData];
    goto label_0x1e1d90;

label_0x1e1e24: ;
    r66 = [(id)r64 savedFiles];
    r67 = [(id)r66 count];
    if (!r67) goto label_0x1e1d94;
    r68 = hook_or_fn_0x1de3b4(r66);
    r69 = [(id)r64 savedFiles];
    r70 = [didSelectRowAtIndexPath row];
    r71 = [(id)r69 objectAtIndexedSubscript:r70];
    r72 = [(id)r68 stringByAppendingPathComponent:r71];
    r73 = [(id)r64 playOrTogglePath:r72];
    goto label_0x1e1d90;
    r74 = [(id)r72 presentViewController:r69 animated:1 completion:0];
    goto label_0x1e1d88;

label_0x1e1ea4: ;
    r75 = [(id)r64 onRightAdd];
    goto label_0x1e1d94;
    r76 = [didSelectRowAtIndexPath section];
    if (r76 != 2) goto label_0x1e1d94;
    r77 = [(id)r64 previewVoiceChangerEffect];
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
    r1 = [self isFolderSubpage];
    if (!r1) goto label_0x1e20c4;
    r2 = [self fileItems];
    r3 = [(id)r2 count];
    if (((r3 == 0) & 1)) goto label_0x1e264c;
    r4 = [self fileItems];
    r5 = [trailingSwipeActionsConfigurationForRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [(id)r6 objectForKeyedSubscript:@"full"];
    r8 = [(id)r6 objectForKeyedSubscript:@"rel"];
    r9 = [UIContextualAction contextualActionWithStyle:1 title:@"删除" handler:(v29 - 0xf8)];
    r10 = [UIContextualAction contextualActionWithStyle:0 title:@"移动" handler:&local_0x180];
    r11 = [UIColor colorWithWhite:0 alpha:@"移动"];
    r12 = [(id)r10 setBackgroundColor:r11];
    r13 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r14 = [UISwipeActionsConfiguration configurationWithActions:r13];
    goto label_0x1e2644;

label_0x1e20c4: ;
    r15 = [(id)r6 packListOnlySheet];
    if ((r15 & 1)) goto label_0x1e2100;
    r16 = [(id)r6 tabSeg];
    r17 = [(id)r16 selectedSegmentIndex];
    if (r17 == 2) goto label_0x1e2420;
    if (r17) goto label_0x1e264c;
    r18 = [trailingSwipeActionsConfigurationForRowAtIndexPath section];
    if (r18 < 1) goto label_0x1e264c;
    r19 = [trailingSwipeActionsConfigurationForRowAtIndexPath section];
    r20 = [(id)r6 isFolderSection:r19];
    if (!r20) goto label_0x1e2274;
    r21 = [(id)r6 folderEntries];
    r22 = [trailingSwipeActionsConfigurationForRowAtIndexPath row];
    r23 = [(id)r21 objectAtIndexedSubscript:r22];
    r24 = [(id)r23 objectForKeyedSubscript:@"name"];
    r25 = [r10[0x150] contextualActionWithStyle:1 title:@"删除" handler:&local_0x150];
    r26 = [r10[0x150] contextualActionWithStyle:0 title:@"重命名" handler:&local_0x120];
    r27 = [UIColor colorWithWhite:0 alpha:@"重命名"];
    r28 = [(id)r26 setBackgroundColor:r27];
    r29 = [NSArray arrayWithObjects:(v29 - 0x90) count:2];
    r30 = [UISwipeActionsConfiguration configurationWithActions:r29];
    goto label_0x1e2644;

label_0x1e2274: ;
    r31 = [(id)r24 fileItems];
    r32 = [(id)r31 count];
    if (((r32 == 0) & 1)) goto label_0x1e264c;
    r33 = [(id)r24 fileItems];
    r34 = [trailingSwipeActionsConfigurationForRowAtIndexPath row];
    r35 = [(id)r33 objectAtIndexedSubscript:r34];
    r36 = [(id)r35 objectForKeyedSubscript:@"full"];
    r37 = [(id)r35 objectForKeyedSubscript:@"rel"];
    r38 = [r10[0x150] contextualActionWithStyle:1 title:@"删除" handler:&local_0xe8];
    r39 = [r10[0x150] contextualActionWithStyle:0 title:@"移动" handler:&local_0xb0];
    r40 = [UIColor colorWithWhite:0 alpha:@"移动"];
    r41 = [(id)r39 setBackgroundColor:r40];
    r42 = [NSArray arrayWithObjects:(v29 - 0xa0) count:2];
    r43 = [UISwipeActionsConfiguration configurationWithActions:r42];
    goto label_0x1e2644;

label_0x1e2420: ;
    r44 = [(id)r35 savedFiles];
    r45 = [(id)r44 count];
    if (((r45 == 0) & 1)) goto label_0x1e264c;
    r46 = [(id)r35 savedFiles];
    r47 = [trailingSwipeActionsConfigurationForRowAtIndexPath row];
    r48 = [(id)r46 objectAtIndexedSubscript:r47];
    r49 = hook_or_fn_0x1de3b4(r46, r47);
    r50 = [(id)r49 stringByAppendingPathComponent:r48];
    r51 = [r39[0x150] contextualActionWithStyle:1 title:@"删除" handler:&local_0x80];
    r52 = [r39[0x150] contextualActionWithStyle:0 title:@"入语音包" handler:&local_0x48];
    r53 = [UIColor colorWithWhite:0 alpha:@"入语音包"];
    r54 = [(id)r52 setBackgroundColor:r53];
    r55 = [r39[0x150] contextualActionWithStyle:0 title:@"分享" handler:&local_0x18];
    r56 = [UIColor colorWithWhite:0 alpha:@"分享"];
    r57 = [(id)r55 setBackgroundColor:r56];
    r58 = [NSArray arrayWithObjects:(v29 - 0xb8) count:3];
    r59 = [UISwipeActionsConfiguration configurationWithActions:r58];
    goto label_0x1e2650;

label_0x1e264c: ;
    if ((*stack_chk_guard) != v8) goto label_0x1e2674;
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

// [0x1e2968..0x1e29b8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
