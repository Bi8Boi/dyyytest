// ============================================================================
//  DIProCommentWaveBtn.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProCommentWaveBtn : UIButton
//  Layout    : Binary Class @ 0x883798 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 28 helper/hook funcs
//  Pref Keys : DYInsPro_ActiveVoicePackRel_v2, DYInsPro_SaveCommentAudio, DYInsPro_VoicePackEnabled
//  Class Refs: DIProVoiceHubVC, NSArray, NSData, NSDictionary, NSFileManager, NSJSONSerialization, NSMutableArray, NSMutableData (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1e4408..0x1e4544] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e4408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = hook_or_fn_0x1e2e48(arg0, v30, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(lastPathComponent));
    r3 = DYMsg(r2, @selector(stringByDeletingPathExtension));
    r4 = hook_or_fn_0x1e2ec4(r1, ((r3 == 0) ? DYVal(@"语音" ) : DYVal(r3)), arg2, arg3);
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(moveItemAtPath:toPath:error:), arg0[0x20], r4, 0);
    if (!r6) goto label_0x1e4530;
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r9 = DYMsg(r8, @selector(isEqualToString:), arg0[0x28]);
    if (!r9) goto label_0x1e4518;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r4, @selector(lastPathComponent));
    r12 = DYMsg(r10, @selector(setObject:forKey:), r11, @"DYInsPro_ActiveVoicePackRel_v2");
    r13 = DYMsg(*(arg0 + 0x30), @selector(reloadAllData));
    r14 = hook_or_fn_0x1f7510(@"已移至根目录", ((r3 == 0) ? DYVal(@"语音" ) : DYVal(r3)), r11, @"DYInsPro_ActiveVoicePackRel_v2");
    return r1;

label_0x1e4518: ;
label_0x1e4530: ;
    return (DYVal)DYVal();
}

// [0x1e4544..0x1e46e0] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSString, NSUserDefaults
DYVal hook_or_fn_0x1e4544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = hook_or_fn_0x1e2e48(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r2, 1, 0, 0);
    r5 = DYMsg(arg0[0x28], @selector(lastPathComponent));
    r6 = DYMsg(r5, @selector(stringByDeletingPathExtension));
    r7 = hook_or_fn_0x1e2ec4(r2, ((r6 == 0) ? DYVal(@"语音" ) : DYVal(r6)), r2, 1);
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(r8, @selector(moveItemAtPath:toPath:error:), arg0[0x28], r7, 0);
    if (!r9) goto label_0x1e46cc;
    r10 = DYMsg(r7, @selector(lastPathComponent));
    r11 = DYMsg(arg0[0x20], @selector(stringByAppendingPathComponent:), r10);
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r14 = DYMsg(r13, @selector(isEqualToString:), arg0[0x30]);
    if (!r14) goto label_0x1e4694;
    r15 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r16 = DYMsg(r15, @selector(setObject:forKey:), r11, @"DYInsPro_ActiveVoicePackRel_v2");
    r17 = DYMsg(*(arg0 + 0x38), @selector(reloadAllData));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已移至「%@」");
    r19 = hook_or_fn_0x1f7510(r18, ((r6 == 0) ? DYVal(@"语音" ) : DYVal(r6)), @"已移至「%@」", @"DYInsPro_ActiveVoicePackRel_v2");
    return r2;

label_0x1e4694: ;
label_0x1e46cc: ;
    return (DYVal)DYVal();
}

// [0x1e46e0..0x1e51f0] // Refs: NSData, NSFileManager, NSMutableData, NSSet
DYVal hook_or_fn_0x1e46e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88;
    DYVal local_0x130, local_0x170, local_0x1e0, local_0x260, local_0xf8;
    DYVal stack_chk_guard, v0, v12, v13, v30, v8, v9, w11;
    r1 = (chkstk_darwin)(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x1e2e48(r1, v30, arg2, arg3);
    r3 = DYMsg(r1[0x20], @selector(length));
    if (!r3) goto label_0x1e474c;
    r4 = DYMsg(r2, @selector(stringByAppendingPathComponent:), r1[0x20]);
    goto label_0x1e4754;
    r5 = DYMsg(r1[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x1e0, 16);
    if (!r5) goto label_0x1e5164;

label_0x1e4790: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1e47a8;
    r6 = DYCallSDK(objc_enumerationMutation, r1[0x28]);

label_0x1e47a8: ;
    r7 = DYMsg(v8[0], @selector(pathExtension));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"zip");
    if (!r9) goto label_0x1e483c;
    r10 = DYMsg(v8[0], @selector(path));
    r11 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:options:error:), r10, 1, 0);
    r12 = DYMsg(r11, @selector(length));
    if (r12 >= 22) goto label_0x1e4928;
    goto label_0x1e49c8;

label_0x1e483c: ;
    r13 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r14 = DYMsg(r13, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r2, 1, 0, 0);
    r15 = DYMsg(r1[0x20], @selector(lastPathComponent));
    r16 = DYMsg(r15, @selector(stringByDeletingPathExtension));
    r17 = hook_or_fn_0x1e2ec4(r2, ((r16 == 0) ? DYVal(@"语音" ) : DYVal(r16)), r2, 1);
    r18 = DYMsg(r1[0x20], @selector(path));
    r19 = hook_or_fn_0x1e301c(r18, r17, r2, 1);
    if (!r19) goto label_0x1e4978;
    r20 = DYMsg(r1[0x20], @selector(length));
    if (!r20) goto label_0x1e4a0c;
    r21 = DYMsg(r17, @selector(lastPathComponent));
    r22 = DYMsg(r1[0x20], @selector(stringByAppendingPathComponent:), r21);
    goto label_0x1e4a24;

label_0x1e4928: ;
    r23 = DYMsg(r8, @selector(bytes));
    r24 = DYMsg(r8, @selector(length));

label_0x1e495c: ;
    if (r23[v8] == w11) goto label_0x1e498c;
    if (!v9) goto label_0x1e49bc;
    goto label_0x1e495c;

label_0x1e4978: ;
    goto label_0x1e4a54;

label_0x1e498c: ;
    if (v8 == -1) goto label_0x1e49bc;
    if ((0 + v9) <= v0) goto label_0x1e4a70;
    goto label_0x1e49c8;

label_0x1e49bc: ;
    r25 = DYMsg(0, @selector(length));
    if (!r25) goto label_0x1e4a04;
    goto label_0x1e4a54;

label_0x1e4a04: ;
    goto label_0x1e4a5c;

label_0x1e4a0c: ;
    r26 = DYMsg(r20, @selector(lastPathComponent));

label_0x1e4a24: ;
    if (!r20) goto label_0x1e4a44;

label_0x1e4a44: ;
    if ((0 + 1) < 0) goto label_0x1e4798;
    goto label_0x1e5148;

label_0x1e4a70: ;
    r27 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff", @"ogg"]);
    r28 = DYMsg(r20, @selector(lastPathComponent));
    r29 = DYMsg(r28, @selector(stringByDeletingPathExtension));
    r30 = hook_or_fn_0x1e358c(r29, @"导入语音包", @[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff", @"ogg"]);
    r31 = hook_or_fn_0x1e2e48(r28, @"导入语音包", @[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff", @"ogg"]);
    r32 = DYCallSDK(NSTemporaryDirectory, r31, @"导入语音包", @[@"m4a", @"mp3", @"wav", @"aac", @"caf", @"flac", @"aiff", @"ogg"]);
    r33 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r34 = DYMsg(r33, @selector(UUIDString));
    r35 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"di_zip_%@");
    r36 = DYMsg(r32, @selector(stringByAppendingPathComponent:), r35);
    r37 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r38 = DYMsg(r37, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r36, 1, 0, 0);

label_0x1e4ba8: ;
    if (v13 > v8) goto label_0x1e5114;
    if ((*(0 + r26)) != 0x2014b50) goto label_0x1e5114;
    if ((((r26 + 0x2e) + (0 + r26)[0x1c]) + ((0 + r26)[0x1e] + (0 + r26)[0x20])) > v12) goto label_0x1e5114;
    if (!(0 + r26)[0x1c]) goto label_0x1e4c48;
    r39 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytes:length:), ((0 + r26) + 0x2e), (0 + r26)[0x1c]);
    r40 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r39, 4);
    r41 = DYMsg(r40, @selector(length));
    if (!r41) goto label_0x1e4c50;
    goto label_0x1e4ca4;

label_0x1e4c48: ;
    goto label_0x1e4cb0;

label_0x1e4c50: ;
    if (((0 >> 3) & 1)) goto label_0x1e4c8c;
    r42 = DYCallSDK(CFStringConvertEncodingToNSStringEncoding, 0x632);
    r43 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r39, r42);
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x1e4c88;
    goto label_0x1e4ca4;

label_0x1e4c88: ;
    r45 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r39, 5);
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x1e4eb4;
    r47 = DYMsg(r45, @selector(hasSuffix:), @"/");
    if ((r47 & 1)) goto label_0x1e4eb4;
    r48 = DYMsg(r45, @selector(containsString:), @"__MACOSX/");
    if ((r48 & 1)) goto label_0x1e4eb4;
    r49 = DYMsg(r45, @selector(containsString:), @"..");
    if ((r49 & 1)) goto label_0x1e4eb4;
    r50 = DYMsg(r45, @selector(lastPathComponent));
    r51 = DYMsg(r50, @selector(length));
    if (!r51) goto label_0x1e4eb0;
    r52 = DYMsg(r50, @selector(hasPrefix:), @".");
    if ((r52 & 1)) goto label_0x1e4eb0;
    r53 = DYMsg(r50, @selector(pathExtension));
    r54 = DYMsg(r53, @selector(lowercaseString));
    r55 = DYMsg(r27, @selector(containsObject:), r54);
    if (!r55) goto label_0x1e4ea8;
    if (@selector(iconOnlyMode)) goto label_0x1e4eac;
    if ((v9 + 0x1e) > v12) goto label_0x1e4eac;
    if ((*(0 + v9)) != 0x4034b50) goto label_0x1e4eac;
    if (((((0 + v9)[0x1a] + (v9 + 0x1e)) + (0 + v9)[0x1c]) + r36) > v12) goto label_0x1e4eac;
    if (!(0 + r26)[0xa]) goto label_0x1e4ec4;
    if (!r36) goto label_0x1e4ee8;
    r56 = DYCallSDK(inflateInit2_, &local_0x170, -15, "1.2.12", 112);
    if (r56) goto label_0x1e4eec;
    r57 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), (((0x4034b50 - 1) < 67108863) ? 0x4034b50 : ((r36 < 0x10000) ? DYVal(r36 ) : DYVal(0x10000))));

label_0x1e4e2c: ;
    if (0) goto label_0x1e4e84;
    r58 = DYCallSDK(inflate, &local_0x170, 0);
    if (0x8000 == 0x8000) goto label_0x1e4e6c;
    r59 = DYMsg(r57, @selector(appendBytes:length:), &local_0x260, (0x8000 - 0x8000));
    r60 = DYMsg(r57, @selector(length));
    if (r60 < 0x4000001) goto label_0x1e4e2c;

label_0x1e4e84: ;
    r61 = DYCallSDK(inflateEnd, &local_0x170);
    goto label_0x1e4eec;

label_0x1e4ea8: ;
    goto label_0x1e4ba8;

label_0x1e4ec4: ;
    r62 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytes:length:), (0 + v8), r36);
    goto label_0x1e4eec;

label_0x1e4ee8: ;

label_0x1e4eec: ;
    r63 = DYMsg(v8, @selector(length));
    if (r63 < 0x80) goto label_0x1e510c;
    r64 = DYMsg(0, @selector(length));
    if (!r64) goto label_0x1e4f28;
    r65 = hook_or_fn_0x1e358c(0, r30);
    goto label_0x1e4f2c;

label_0x1e4f28: ;
    r66 = DYMsg(0, @selector(length));
    if (r66) goto label_0x1e4fec;
    r67 = DYMsg(r45, @selector(componentsSeparatedByString:), @"/");
    r68 = DYMsg(r67, @selector(count));
    if (r68 < 2) goto label_0x1e4fdc;
    r69 = DYMsg(r67, @selector(firstObject));
    r70 = DYMsg(r69, @selector(length));
    if (!r70) goto label_0x1e4fd8;
    r71 = DYMsg(r67, @selector(firstObject));
    r72 = DYMsg(r71, @selector(hasPrefix:), @".");
    if ((r72 & 1)) goto label_0x1e4fdc;
    r73 = DYMsg(r67, @selector(firstObject));
    r74 = hook_or_fn_0x1e358c(r73, r30, @".");
    goto label_0x1e4fe4;

label_0x1e4fdc: ;

label_0x1e4fec: ;
    r75 = DYMsg(r31, @selector(stringByAppendingPathComponent:), r30);
    r76 = DYMsg(r37, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r75, 1, 0, 0);
    r77 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld.%@");
    r78 = DYMsg(r36, @selector(stringByAppendingPathComponent:), r77);
    r79 = DYMsg(v8, @selector(writeToFile:atomically:), r78, 1);
    if (!r79) goto label_0x1e50f8;
    r80 = DYMsg(r50, @selector(stringByDeletingPathExtension));
    r81 = hook_or_fn_0x1e2ec4(r75, r80, r78, 1);
    r82 = hook_or_fn_0x1e301c(r78, r81, r78, 1);
    if (!r82) goto label_0x1e50e4;
    r83 = DYMsg(r81, @selector(lastPathComponent));
    r84 = DYMsg(r30, @selector(stringByAppendingPathComponent:), r83);

label_0x1e50e4: ;
    r85 = DYMsg(r37, @selector(removeItemAtPath:error:), r78, 0);
    goto label_0x1e50fc;

label_0x1e50f8: ;
    goto label_0x1e4eac;
    r86 = DYMsg(r37, @selector(removeItemAtPath:error:), r36, 0);
    goto label_0x1e49c8;

label_0x1e5148: ;
    r87 = DYMsg(r1[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x1e0, 16);
    if (r87) goto label_0x1e4790;
    goto label_0x1e516c;

label_0x1e5164: ;
    r88 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xf8);
    if (stack_chk_guard != 0) goto label_0x1e51ec;
    return r2;

label_0x1e51ec: ;

label_0x1e474c: ;
label_0x1e4754: ;
label_0x1e4798: ;
label_0x1e49c8: ;
label_0x1e4a54: ;
label_0x1e4a5c: ;
label_0x1e4c8c: ;
label_0x1e4ca4: ;
label_0x1e4cb0: ;
label_0x1e4e6c: ;
label_0x1e4eac: ;
label_0x1e4eb0: ;
label_0x1e4eb4: ;
label_0x1e4f2c: ;
label_0x1e4fd8: ;
label_0x1e4fe4: ;
label_0x1e50fc: ;
label_0x1e510c: ;
label_0x1e5114: ;
label_0x1e516c: ;
    return (DYVal)DYVal();
}

// [0x1e51f0..0x1e52b4] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x1e51f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x1e524c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg0[0x20], @"DYInsPro_ActiveVoicePackRel_v2");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(setBool:forKey:), 1, @"DYInsPro_VoicePackEnabled");
    r6 = DYMsg(*(arg0 + 0x28), @selector(reloadAllData));
    if (arg0[0x30] < 1) goto label_0x1e5288;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已导入 %ld 条语音包");
    goto label_0x1e5290;

label_0x1e5288: ;

label_0x1e5290: ;
    r8 = hook_or_fn_0x1f7510(@"未找到可导入的音频文件");
    if (arg0[0x30] < 1) goto label_0x1e52ac;
    return @"未找到可导入的音频文件";

label_0x1e52ac: ;
    return v0;

label_0x1e524c: ;
    return (DYVal)DYVal();
}

// [0x1e52b4..0x1e538c] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e52b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x1e2e48(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), arg0[0x20]);
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(removeItemAtPath:error:), r2, 0);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r7 = DYMsg(arg0[0x20], @selector(stringByAppendingString:), @"/");
    r8 = DYMsg(r6, @selector(hasPrefix:), r7);
    if (!r8) goto label_0x1e5370;
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(removeObjectForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r11 = DYMsg(*(arg0 + 0x28), @selector(reloadAllData));
    return r2;

label_0x1e5370: ;
    return (DYVal)DYVal();
}

// [0x1e538c..0x1e53b8]
DYVal hook_or_fn_0x1e538c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setText:), arg0[0x20]);
    r2 = DYMsg(arg1, @selector(setPlaceholder:), @"输入新名称");
    return arg1;
}

// [0x1e53b8..0x1e5580] // Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal hook_or_fn_0x1e53b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = hook_or_fn_0x1e358c(r3, @"", arg2, arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1e5574;
    r6 = DYMsg(r4, @selector(isEqualToString:), arg0[0x28]);
    if ((r6 & 1)) goto label_0x1e5574;
    r7 = hook_or_fn_0x1e2e48(r6, @"", arg0[0x28], arg3);
    r8 = DYMsg(r7, @selector(stringByAppendingPathComponent:), arg0[0x28]);
    r9 = DYMsg(r7, @selector(stringByAppendingPathComponent:), r4);
    r10 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r11 = DYMsg(r10, @selector(fileExistsAtPath:), r9);
    if (!r11) goto label_0x1e5498;
    r12 = hook_or_fn_0x1f7510(@"已存在同名文件夹", @"", r9, arg3);
    goto label_0x1e5568;

label_0x1e5498: ;
    r13 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r14 = DYMsg(r13, @selector(moveItemAtPath:toPath:error:), r8, r9, 0);
    if (!r14) goto label_0x1e5568;
    r15 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r16 = DYMsg(r15, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r17 = DYMsg(arg0[0x28], @selector(stringByAppendingString:), @"/");
    r18 = DYMsg(r16, @selector(hasPrefix:), r17);
    if (!r18) goto label_0x1e5554;
    r19 = DYMsg(r17, @selector(length));
    r20 = DYMsg(r16, @selector(substringFromIndex:), r19);
    r21 = DYMsg(r4, @selector(stringByAppendingPathComponent:), r20);
    r22 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r23 = DYMsg(r22, @selector(setObject:forKey:), r21, @"DYInsPro_ActiveVoicePackRel_v2");
    r24 = DYMsg(*(arg0 + 0x30), @selector(reloadAllData));

label_0x1e5574: ;
    return r4;

label_0x1e5554: ;
label_0x1e5568: ;
    return (DYVal)DYVal();
}

// [0x1e5580..0x1e567c] // Refs: NSFileManager, NSString
DYVal hook_or_fn_0x1e5580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = hook_or_fn_0x1e358c(r3, @"", arg2, arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1e5664;
    r6 = hook_or_fn_0x1e2e48(r5, @"", arg2, arg3);
    r7 = DYMsg(r6, @selector(stringByAppendingPathComponent:), r4);
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(r8, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r7, 1, 0, 0);
    r10 = DYMsg(*(arg0 + 0x28), @selector(reloadAllData));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已创建文件夹「%@」");
    r12 = hook_or_fn_0x1f7510(r11, @"", @"已创建文件夹「%@」", 1);
    goto label_0x1e5670;

label_0x1e5664: ;
    r13 = hook_or_fn_0x1f7510(@"请输入有效的文件夹名称");

label_0x1e5670: ;
    return r4;
}

// [0x1e567c..0x1e568c] // GlobalBlock struct @ 0x741b08
DYVal __global_block_invoke_0x1e567c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg1, @selector(setPlaceholder:), @"输入文件夹名称");
}

// [0x1e568c..0x1e56b0]
DYVal hook_or_fn_0x1e568c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(openAudioOrZipPicker));
    return *(arg0 + 0x20);
}

// [0x1e56b0..0x1e56d4]
DYVal hook_or_fn_0x1e56b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(promptCreateFolder));
    return *(arg0 + 0x20);
}

// [0x1e56d4..0x1e56e0] // GlobalBlock struct @ 0x741ae8
DYVal __global_block_invoke_0x1e56d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg2, @selector(compare:), arg1);
}

// [0x1e56e0..0x1e56f0]
DYVal hook_or_fn_0x1e56e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1e56ec;
    return (arg0[0x20][0x10])(arg0[0x20], 0, arg0[0x20][0x10], arg3);

label_0x1e56ec: ;
    return v0;
}

// [0x1e56f0..0x1e584c] // GlobalBlock struct @ 0x741d48 | Keys: DYInsPro_ActiveVoicePackRel_v2 | Refs: NSFileManager, NSUserDefaults
DYVal __global_block_invoke_0x1e56f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = hook_or_fn_0x1e2e48(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"内置常用");
    r4 = DYMsg(r1, @selector(fileExistsAtPath:), r3);
    if (!r4) goto label_0x1e57d4;
    r5 = DYMsg(@[@"哈哈哈哈笑死我了.m4a", @"66666太秀了.m4a", @"真的假的呀.m4a", @"兄弟说得太对了.m4a", @"这也太离谱了.m4a", @"求个BGM谢谢.m4a"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x1e57b0;

label_0x1e5770: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1e5780;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"哈哈哈哈笑死我了.m4a", @"66666太秀了.m4a", @"真的假的呀.m4a", @"兄弟说得太对了.m4a", @"这也太离谱了.m4a", @"求个BGM谢谢.m4a"]);
    r7 = DYMsg(r3, @selector(stringByAppendingPathComponent:), (*DYVal(v8))[0]);
    r8 = DYMsg(r1, @selector(removeItemAtPath:error:), r7, 0);
    if ((0 + 1) < r5) goto label_0x1e5774;
    r9 = DYMsg(@[@"哈哈哈哈笑死我了.m4a", @"66666太秀了.m4a", @"真的假的呀.m4a", @"兄弟说得太对了.m4a", @"这也太离谱了.m4a", @"求个BGM谢谢.m4a"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x1e5770;
    r10 = DYMsg(r1, @selector(contentsOfDirectoryAtPath:error:), r3, 0);
    r11 = DYMsg(r10, @selector(count));
    if (r11) goto label_0x1e57d0;
    r12 = DYMsg(r1, @selector(removeItemAtPath:error:), r3, 0);

label_0x1e57d4: ;
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(stringForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    r15 = DYMsg(r14, @selector(hasPrefix:), @"内置常用/");
    if (!r15) goto label_0x1e582c;
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r16, @selector(removeObjectForKey:), @"DYInsPro_ActiveVoicePackRel_v2");
    if (stack_chk_guard != v8) goto label_0x1e5848;
    return r1;

label_0x1e5848: ;

label_0x1e5774: ;
label_0x1e5780: ;
label_0x1e57b0: ;
label_0x1e57d0: ;
label_0x1e582c: ;
    return (DYVal)DYVal();
}

// [0x1e5c3c..0x1e5c80] // Keys: DYInsPro_SaveCommentAudio | Refs: NSUserDefaults
DYVal hook_or_fn_0x1e5c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e5c78;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_SaveCommentAudio");

label_0x1e5c78: ;
    return v0;
}

// [0x1e5c80..0x1e5ca8]
DYVal hook_or_fn_0x1e5c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bab8 != -1) goto label_0x1e5c94;
    return arg0;

label_0x1e5c94: ;
    return DYCallSDK(dispatch_once, 0x88bab8, __global_block_0x1e726c);
}

// [0x1e5ca8..0x1e5d08] // Refs: NSString
DYVal hook_or_fn_0x1e5ca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1e5ce0;
    r3 = hook_or_fn_0x1e6558(arg2, 0, arg2, arg3);

label_0x1e5ce0: ;
    r4 = (g_data_0x88dbf8)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x1e5d08..0x1e5d58] // Refs: NSString
DYVal hook_or_fn_0x1e5d08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1e5d38;
    r3 = hook_or_fn_0x1e6558(arg2, 0, arg2, arg3);

label_0x1e5d38: ;
    r4 = (g_data_0x88dc00)(arg0, arg1, arg2);
    return arg2;
}

// [0x1e5d58..0x1e605c] // Refs: NSString
DYVal hook_or_fn_0x1e5d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0;
    DYVal cond;
    r1 = (g_data_0x88dc10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1e5c3c(r1, arg1, arg2, arg3);
    if (!arg2) goto label_0x1e6050;
    if (!r2) goto label_0x1e6050;
    r3 = hook_or_fn_0x1e64fc(arg2, @"selectdComment", arg2, arg3);
    if (!r3) goto label_0x1e5dc0;
    goto label_0x1e5de0;

label_0x1e5dc0: ;
    r4 = hook_or_fn_0x1e64fc(arg2, @"selectedComment");
    if (!r4) goto label_0x1e604c;

label_0x1e5de0: ;
    r5 = hook_or_fn_0x1e64fc(r4, @"audioModel");
    if (!r5) goto label_0x1e604c;
    r6 = hook_or_fn_0x1e64fc(r4, @"audioModel");
    if (!r6) goto label_0x1e5e50;
    r7 = hook_or_fn_0x1e64fc(r6, @"vID");
    if (!r7) goto label_0x1e5e58;
    goto label_0x1e5e74;

label_0x1e5e50: ;
    goto label_0x1e5f94;

label_0x1e5e58: ;
    r8 = hook_or_fn_0x1e64fc(r6, @"vid");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    r11 = hook_or_fn_0x1e64fc(r6, @"content");
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x1e5ec4;
    r14 = hook_or_fn_0x1e6558(r11, ((cond != 0) ? DYVal(r8 ) : DYVal(@"")));
    r15 = DYMsg(((cond != 0) ? DYVal(r8 ) : DYVal(@"")), @selector(length));
    if (!r15) goto label_0x1e5f0c;
    r16 = DYMsg(g_data_0x88dbc8, @selector(objectForKeyedSubscript:), ((cond != 0) ? DYVal(r8 ) : DYVal(@"")));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x1e5f0c;
    r18 = DYMsg(g_data_0x88dbc8, @selector(objectForKeyedSubscript:), ((cond != 0) ? DYVal(r8 ) : DYVal(@"")));
    goto label_0x1e5f88;

label_0x1e5f0c: ;
    r19 = hook_or_fn_0x1e64fc(r6, @"audioFilePath");
    if (!r19) goto label_0x1e5f38;
    goto label_0x1e5f54;

label_0x1e5f38: ;
    r20 = hook_or_fn_0x1e64fc(r6, @"url");
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x1e5f78;
    r23 = DYMsg(r20, @selector(hasPrefix:), @"http");
    if ((r23 & 1)) goto label_0x1e5f80;

label_0x1e5f78: ;
    r24 = hook_or_fn_0x1e64fc(r4, @"author");
    r25 = hook_or_fn_0x1e64fc(r24, @"nickname");
    r26 = DYMsg(objc_getClass("NSString"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x1e5ff8;
    r28 = hook_or_fn_0x1e64fc(r24, @"nickname");
    goto label_0x1e6000;

label_0x1e5ff8: ;
    r29 = DYCallSDK(dispatch_time, 0, 0x14dc9380);
    r30 = DYCallSDK(dispatch_after, r29, dispatch_main_q, &local_0x0);
    return arg2;

label_0x1e5e74: ;
label_0x1e5ec4: ;
label_0x1e5f54: ;
label_0x1e5f80: ;
label_0x1e5f88: ;
label_0x1e5f94: ;
label_0x1e6000: ;
label_0x1e604c: ;
label_0x1e6050: ;
    return (DYVal)DYVal();
}

// [0x1e605c..0x1e60a8]
DYVal hook_or_fn_0x1e605c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg3) goto label_0x1e608c;
    g_data_0x88be20 = 0;
    r1 = DYMsg(g_data_0x88dbe8, @selector(removeAllObjects));

label_0x1e608c: ;
    return (g_data_0x88dc20)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x1e60a8..0x1e60c0]
DYVal hook_or_fn_0x1e60a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88be20 = 1;
    return (g_data_0x88dc28)(arg0, arg1, g_data_0x88dc28, arg3);
}

// [0x1e60c0..0x1e611c]
DYVal hook_or_fn_0x1e60c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x88dc30)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1e6110;
    if ((g_data_0x88be20 & 1)) goto label_0x1e6110;
    r2 = hook_or_fn_0x1e37bc(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x1e610c;
    r3 = hook_or_fn_0x1e383c(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x1e6110;
    r4 = hook_or_fn_0x1e3880(r3, arg1, arg2, arg3);
    if (r4 < 1) goto label_0x1e6110;
    r5 = hook_or_fn_0x1e6324(arg2, arg1, arg2, arg3);

label_0x1e6110: ;
    return arg2;

label_0x1e610c: ;
    return (DYVal)DYVal();
}

// [0x1e611c..0x1e625c] // Refs: NSString, NSURL
DYVal hook_or_fn_0x1e611c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v4;
    if (!arg3) goto label_0x1e623c;
    if ((g_data_0x88be20 & 1)) goto label_0x1e623c;
    r1 = hook_or_fn_0x1e37bc(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1e6168;
    r2 = hook_or_fn_0x1e383c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1e623c;
    r3 = hook_or_fn_0x1e3880(r2, arg1, arg2, arg3);
    if (r3 < 1) goto label_0x1e623c;

label_0x1e6168: ;
    r4 = hook_or_fn_0x1e64fc(arg0, @"audioFilePath");
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x1e61b0;
    r7 = hook_or_fn_0x1e64fc(arg0, @"audioFilePath");
    goto label_0x1e61b4;

label_0x1e61b0: ;
    r8 = DYMsg(0, @selector(length));
    if (r8) goto label_0x1e6230;
    r9 = hook_or_fn_0x1e64fc(arg0, @"recorder");
    r10 = hook_or_fn_0x1e64fc(((r9 == 0) ? DYVal(arg2 ) : DYVal(r9)), @"url");
    r11 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x1e622c;
    r13 = DYMsg(r10, @selector(path));

label_0x1e6230: ;
    r14 = hook_or_fn_0x1e6324(r13);

label_0x1e623c: ;
    return (g_data_0x88dc38)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1e61b4: ;
label_0x1e622c: ;
    return (DYVal)DYVal();
}

// [0x1e625c..0x1e62bc] // Refs: NSString
DYVal hook_or_fn_0x1e625c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1e62a4;
    if ((g_data_0x88be20 & 1)) goto label_0x1e62a4;
    r3 = hook_or_fn_0x1e37bc(r2, r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x1e62a0;
    r4 = hook_or_fn_0x1e383c(r3, r1, arg2, arg3);
    if (!r4) goto label_0x1e62a4;
    r5 = hook_or_fn_0x1e3880(r4, r1, arg2, arg3);
    if (r5 < 1) goto label_0x1e62a4;
    r6 = hook_or_fn_0x1e6324(arg2, r1, arg2, arg3);

label_0x1e62a4: ;
    return (g_data_0x88dc48)(arg0, arg1, arg2);
    return arg2;

label_0x1e62a0: ;
    return (DYVal)DYVal();
}

// [0x1e62bc..0x1e6324] // Refs: NSString
DYVal hook_or_fn_0x1e62bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1e6308;
    if ((g_data_0x88be20 & 1)) goto label_0x1e6308;
    r3 = hook_or_fn_0x1e37bc(r2, r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x1e6304;
    r4 = hook_or_fn_0x1e383c(r3, r1, arg2, arg3);
    if (!r4) goto label_0x1e6308;
    r5 = hook_or_fn_0x1e3880(r4, r1, arg2, arg3);
    if (r5 < 1) goto label_0x1e6308;
    r6 = hook_or_fn_0x1e6324(arg2, r1, arg2, arg3);

label_0x1e6308: ;
    return (g_data_0x88dc50)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1e6304: ;
    return (DYVal)DYVal();
}

// [0x1e6324..0x1e64fc] // Keys: DYInsPro_VoicePackEnabled | Refs: NSFileManager, NSMutableSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x1e6324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1e64f0;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r2, @selector(fileExistsAtPath:), arg0);
    if (!r3) goto label_0x1e64f0;
    if (g_data_0x88dbe8) goto label_0x1e6394;
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88dbe8 = r4;
    r5 = DYMsg(g_data_0x88dbe8, @selector(containsObject:), arg0);
    if ((r5 & 1)) goto label_0x1e64f0;
    r6 = hook_or_fn_0x1e37bc(r5, v30, arg0, arg3);
    if (!r6) goto label_0x1e6468;
    r7 = hook_or_fn_0x1e3718(r6, v30, arg0, arg3);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1e6458;
    r9 = hook_or_fn_0x1e301c(r7, arg0, arg0, arg3);
    if (!r9) goto label_0x1e6464;
    r10 = DYMsg(g_data_0x88dbe8, @selector(addObject:), arg0);
    r11 = hook_or_fn_0x1e3800(r10, arg0, arg0, arg3);
    if (!r11) goto label_0x1e63f8;
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(setBool:forKey:), 0, @"DYInsPro_VoicePackEnabled");

label_0x1e63f8: ;
    r14 = DYMsg(r7, @selector(lastPathComponent));
    r15 = DYMsg(r14, @selector(stringByDeletingPathExtension));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已直发语音包：%@");
    r17 = hook_or_fn_0x1f7510(r16, @"已直发语音包：%@");
    goto label_0x1e64dc;

label_0x1e6458: ;
    r18 = hook_or_fn_0x1f7510(@"未选中任何语音包，已发原声");

label_0x1e6468: ;
    r19 = hook_or_fn_0x1e383c();
    if (!r19) goto label_0x1e64f0;
    r20 = hook_or_fn_0x1e3880(r19);
    if (r20 < 1) goto label_0x1e64f0;
    r21 = hook_or_fn_0x1e3ac4(arg0, arg0);
    if (!r21) goto label_0x1e64e4;
    r22 = DYMsg(r16[0xbe8], @selector(addObject:), arg0);
    r23 = hook_or_fn_0x1e3880(r22, arg0, arg0);
    r24 = DYMsg(@[@"原声", @"萝莉音", @"御姐音", @"大叔音", @"正太音", @"空灵回响", @"机械电音"], @selector(objectAtIndexedSubscript:), r23);
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已完成 AI 变声（%@）");
    r26 = hook_or_fn_0x1f7510(r25, arg0, @"已完成 AI 变声（%@）");

label_0x1e64dc: ;
    goto label_0x1e64f0;

label_0x1e64e4: ;
    r27 = hook_or_fn_0x1f7510(@"变声处理失败，已保留原声发送");

label_0x1e64f0: ;
    return arg0;

label_0x1e6394: ;
label_0x1e6464: ;
    return (DYVal)DYVal();
}

// [0x1e64fc..0x1e6558]
DYVal hook_or_fn_0x1e64fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x1e6540;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1e6540;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1e6544;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x1e6540: ;
    return 0;

label_0x1e6544: ;
    return (DYVal)DYVal();
}

// [0x1e6558..0x1e6a24] // Refs: NSArray, NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x1e6558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x110, local_0x190, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1e6a04;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 < 10) goto label_0x1e6a04;
    r4 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    if (!r4) goto label_0x1e6a00;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r4, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x1e69fc;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"vid");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"vid", 0);
    if (!(r10 & 1)) goto label_0x1e6634;
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"vid");
    goto label_0x1e668c;

label_0x1e6634: ;
    r12 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"video_id");
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"video_id");
    if (!(r14 & 1)) goto label_0x1e6680;
    r15 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"video_id");
    goto label_0x1e6688;
    r16 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"video_list");
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r16, r18, @"video_list");
    if (!(r19 & 1)) goto label_0x1e66e0;
    r20 = DYMsg(r17, @selector(addObjectsFromArray:), r16);
    goto label_0x1e6710;

label_0x1e66e0: ;
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r16, r21);
    if (!(r22 & 1)) goto label_0x1e6710;
    r23 = DYMsg(r16, @selector(allValues));
    r24 = DYMsg(r17, @selector(addObjectsFromArray:), r23);

label_0x1e6710: ;
    r25 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r25) goto label_0x1e68c4;

label_0x1e674c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1e675c;
    r26 = DYCallSDK(objc_enumerationMutation, r17);

label_0x1e675c: ;
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r27);
    if (!(r28 & 1)) goto label_0x1e68a4;
    r29 = DYMsg(@[@"main_url", @"backup_url_1", @"backup_url", @"url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (!r29) goto label_0x1e688c;

label_0x1e6790: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1e67a0;
    r30 = DYCallSDK(objc_enumerationMutation, @[@"main_url", @"backup_url_1", @"backup_url", @"url"]);

label_0x1e67a0: ;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r32 = DYMsg(objc_getClass("NSString"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32, v8[0]);
    if (!(r33 & 1)) goto label_0x1e67fc;
    r34 = DYMsg(r31, @selector(length));
    if (r34 < 9) goto label_0x1e67fc;
    r35 = DYMsg(r31, @selector(hasPrefix:), @"http");
    if (!r35) goto label_0x1e6804;
    goto label_0x1e6864;
    goto label_0x1e6874;

label_0x1e6804: ;
    r36 = DYMsg(DYMsg(objc_getClass("NSData"), @selector(alloc)), @selector(initWithBase64EncodedString:options:), r31, 1);
    if (!r36) goto label_0x1e6838;
    r37 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r36, 4);
    goto label_0x1e683c;

label_0x1e6838: ;

label_0x1e683c: ;
    r38 = DYMsg(0, @selector(hasPrefix:), @"http");
    if (!r38) goto label_0x1e6858;

label_0x1e6858: ;
    if (!r38) goto label_0x1e688c;
    if ((0 + 1) < r29) goto label_0x1e6794;
    r39 = DYMsg(@[@"main_url", @"backup_url_1", @"backup_url", @"url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (r39) goto label_0x1e6790;
    r40 = DYMsg(0, @selector(length));
    if (r40) goto label_0x1e68c4;

label_0x1e68a4: ;
    if ((v8[0] + 1) < v8) goto label_0x1e6750;
    r41 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r41) goto label_0x1e674c;
    r42 = DYMsg(0, @selector(length));
    if (!r42) goto label_0x1e68e0;
    goto label_0x1e6988;
    r43 = DYMsg(@[@"main_url", @"url", @"audio_url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r43) goto label_0x1e6984;

label_0x1e6910: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1e6920;
    r44 = DYCallSDK(objc_enumerationMutation, @[@"main_url", @"url", @"audio_url"]);

label_0x1e6920: ;
    r45 = DYMsg(r5, @selector(objectForKeyedSubscript:), v8[0]);
    r46 = DYMsg(objc_getClass("NSString"), @selector(class));
    r47 = DYCallSDK(objc_opt_isKindOfClass, r45, r46, v8[0]);
    if (!(r47 & 1)) goto label_0x1e6954;
    r48 = DYMsg(r45, @selector(hasPrefix:), @"http");
    if (r48) goto label_0x1e6978;
    if ((0 + 1) < r43) goto label_0x1e6914;
    r49 = DYMsg(@[@"main_url", @"url", @"audio_url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r49) goto label_0x1e6910;
    goto label_0x1e697c;

label_0x1e697c: ;
    goto label_0x1e6988;

label_0x1e6984: ;
    r50 = DYMsg(0, @selector(length));
    if (!r50) goto label_0x1e69e4;
    if (g_data_0x88dbc8) goto label_0x1e69c0;
    r51 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88dbc8 = r51;
    r52 = DYMsg((0 + 1), @selector(length));
    if (!r52) goto label_0x1e69d0;
    r53 = DYMsg(g_data_0x88dbc8, @selector(setObject:forKeyedSubscript:), 0, (0 + 1));
    g_data_0x88dbd0 = 0;
    if (stack_chk_guard != 0x88d000) goto label_0x1e6a20;
    return 0;

label_0x1e6a20: ;

label_0x1e6680: ;
label_0x1e6688: ;
label_0x1e668c: ;
label_0x1e6750: ;
label_0x1e6794: ;
label_0x1e67fc: ;
label_0x1e6864: ;
label_0x1e6874: ;
label_0x1e688c: ;
label_0x1e68c4: ;
label_0x1e68e0: ;
label_0x1e6914: ;
label_0x1e6954: ;
label_0x1e6978: ;
label_0x1e6988: ;
label_0x1e69c0: ;
label_0x1e69d0: ;
label_0x1e69e4: ;
label_0x1e69fc: ;
label_0x1e6a00: ;
label_0x1e6a04: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProCommentWaveBtn

@implementation DIProCommentWaveBtn

// [0x1e584c..0x1e5a00]
- (void)onWaveTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal stack_chk_guard;

label_0x1e5868: ;
    if (!self) goto label_0x1e58a0;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self, r1);
    if ((r2 & 1)) goto label_0x1e58bc;
    r3 = DYMsg(self, @selector(nextResponder));
    goto label_0x1e5868;

label_0x1e58a0: ;
    r4 = hook_or_fn_0x1f79ac();
    if (!r4) goto label_0x1e59cc;
    goto label_0x1e58c8;
    r5 = DYMsg(objc_getClass("DIProVoiceHubVC"), @selector(new));
    r6 = DYMsg(r5, @selector(setInitialTab:), 0);
    r7 = DYMsg(r5, @selector(setPackListOnlySheet:), 1);
    r8 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r5);
    r9 = DYMsg(r8, @selector(setNavigationBarHidden:), 1);
    r10 = DYMsg(r8, @selector(setModalPresentationStyle:), 1);
    r11 = hook_or_fn_0x038560(r10, 15, 0, 0);
    if (!r11) goto label_0x1e5994;
    r12 = DYMsg(r8, @selector(sheetPresentationController));
    if (!r12) goto label_0x1e5990;
    r13 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(mediumDetent));
    r14 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(largeDetent));
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r16 = DYMsg(r12, @selector(setDetents:), r15);
    r17 = DYMsg(r12, @selector(setPrefersGrabberVisible:), 1);
    r18 = DYMsg(r12, @selector(setPreferredCornerRadius:), 1);
    r19 = DYMsg(0, @selector(presentViewController:animated:completion:), r8, 1, 0);
    if (!(self == 0)) goto label_0x1e59b4;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1e59fc;
    return;

label_0x1e59cc: ;
    r20 = hook_or_fn_0x1f79ac();
    if (!r20) goto label_0x1e59f0;
    goto label_0x1e58d0;

label_0x1e59f0: ;
    goto label_0x1e59b0;

label_0x1e59fc: ;

label_0x1e58bc: ;
label_0x1e58c8: ;
label_0x1e58d0: ;
label_0x1e5990: ;
label_0x1e5994: ;
label_0x1e59b0: ;
label_0x1e59b4: ;
    return;
}

@end
