// ============================================================================
//  DIProAudioBannerTarget.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProAudioBannerTarget : NSObject
//  Layout    : Binary Class @ 0x8836f8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 7 methods, 45 helper/hook funcs
//  Pref Keys : DYInsPro_VoiceEmojiEnabled
//  Class Refs: AVAudioFile, AVAudioPCMBuffer, AVURLAsset, AWECommentAudioUploadManager, AWEDPlayerViewController_Merge, AWEIMFileUploaderContext, AWEIMUploadFileController, DAIInsDialogAction (+29 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1d9ce8..0x1d9d20]
DYVal hook_or_fn_0x1d9ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x20][0x8][0x18]) goto label_0x1d9d08;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x1d9d08: ;
    (*DYVal(0x88ba88)) = /* weak */ arg1;
    return arg1;
}

// [0x1d9d20..0x1da0c4] // Keys: DYInsPro_VoiceEmojiEnabled | Refs: DAIInsDialogAction, DAITheme, NSArray, NSUserDefaults
DYVal hook_or_fn_0x1d9d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x30, local_0x78, local_0x80, local_0xc8, local_0xe0;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x3812a4(arg3, arg1, arg2, arg3);
    if (!r1) goto label_0x1d9e4c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_VoiceEmojiEnabled");
    if (!(r3 & 1)) goto label_0x1d9e4c;
    r4 = DYMsg(@[@"p_emoticonModelAtIndexPath:", @"emoticonModelAtIndexPath:", @"modelAtIndexPath:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xe0, 16);
    if (!r4) goto label_0x1d9e10;

label_0x1d9da0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d9db0;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"p_emoticonModelAtIndexPath:", @"emoticonModelAtIndexPath:", @"modelAtIndexPath:"]);

label_0x1d9db0: ;
    r6 = DYCallSDK(NSSelectorFromString, v8[0]);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg1, r6);
    if (!(r7 & 1)) goto label_0x1d9ddc;
    r8 = DYMsg(arg1, r6, arg3);
    if (r8) goto label_0x1d9ebc;
    if ((0 + 1) < r4) goto label_0x1d9da4;
    goto label_0x1d9dfc;
    if (r6 != 1) goto label_0x1da0c0;
    r9 = DYCallSDK(objc_begin_catch, r8, r6, arg3);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg3);
    goto label_0x1d9ddc;

label_0x1d9dfc: ;
    r11 = DYMsg(@[@"p_emoticonModelAtIndexPath:", @"emoticonModelAtIndexPath:", @"modelAtIndexPath:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xe0, 16);
    if (r11) goto label_0x1d9da0;
    r12 = DYMsg(arg2, @selector(cellForItemAtIndexPath:), arg3);
    r13 = hook_or_fn_0x1da0c4(r12, @"emoticonModel", arg3, &local_0xe0);
    if (!r13) goto label_0x1d9e5c;
    goto label_0x1d9eb0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1da064;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1da064;

label_0x1d9e5c: ;
    r14 = hook_or_fn_0x1da0c4(r12, @"cellViewModel");
    if (!r14) goto label_0x1d9e88;
    goto label_0x1d9eac;

label_0x1d9e88: ;
    r15 = hook_or_fn_0x1da0c4(r12, @"emoticonCellViewModel");
    if (!r15) goto label_0x1da080;

label_0x1d9ebc: ;
    r16 = hook_or_fn_0x1da130();
    if (!r16) goto label_0x1da04c;
    *&local_0x78 = /* weak */ arg1;
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"默认发送", 0, &local_0x30);
    r18 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"语音包发送", 1, &local_0x0);
    r19 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc8, 3);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r16, @"face.smiling", @"发送表情方式", @"选择默认发送，或附带语音包以抖音原生语音表情包样式发出", r20);
    goto label_0x1da05c;
    if (!r17[0x20][0x8][0x18]) goto label_0x1da05c;
    return (r17[0x20][0x8][0x18])(arg1, r17[0x28], arg2, arg3);
    if (stack_chk_guard != r17[0x20][0x8][0x18]) goto label_0x1da094;
    return arg1;
    if (!r17[0x20][0x8][0x18]) goto label_0x1da064;
    return (r17[0x20][0x8][0x18])(arg1, r17[0x28], arg2, arg3);
    goto label_0x1da064;

label_0x1da094: ;
    goto label_0x1da0ac;

label_0x1da0ac: ;
    goto label_0x1da0c0;
    r22 = __Unwind_Resume(&local_0x78);

label_0x1d9da4: ;
label_0x1d9ddc: ;
label_0x1d9e10: ;
label_0x1d9e4c: ;
label_0x1d9eac: ;
label_0x1d9eb0: ;
label_0x1da04c: ;
label_0x1da05c: ;
label_0x1da064: ;
label_0x1da080: ;
label_0x1da0c0: ;
    return (DYVal)DYVal();
}

// [0x1da0c4..0x1da130]
DYVal hook_or_fn_0x1da0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1da118;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1da118;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1da118;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1da11c;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1da118: ;
    return 0;

label_0x1da11c: ;
    return (DYVal)DYVal();
}

// [0x1da130..0x1da2e8] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x1da130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r3) goto label_0x1da27c;

label_0x1da194: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1da1a4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x1da1a4: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x1da260;
    r7 = DYMsg(v8[0], @selector(activationState));
    if (r7) goto label_0x1da260;
    r8 = DYMsg(v8[0], @selector(windows));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r9) goto label_0x1da234;

label_0x1da1e8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1da1f8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x1da1f8: ;
    r11 = DYMsg(v8[0], @selector(isKeyWindow));
    if (r11) goto label_0x1da220;
    if ((0 + 1) < r9) goto label_0x1da1ec;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r12) goto label_0x1da1e8;
    goto label_0x1da22c;

label_0x1da22c: ;
    if (v8[0]) goto label_0x1da260;
    r13 = DYMsg(v8[0], @selector(windows));
    r14 = DYMsg(r13, @selector(firstObject));
    if ((0 + 1) < r3) goto label_0x1da198;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r15) goto label_0x1da194;
    goto label_0x1da280;

label_0x1da27c: ;
    r16 = DYMsg(0, @selector(rootViewController));

label_0x1da298: ;
    r17 = DYMsg(r16, @selector(presentedViewController));
    if (!r17) goto label_0x1da2cc;
    r18 = DYMsg(r16, @selector(presentedViewController));
    goto label_0x1da298;
    if (stack_chk_guard != v8) goto label_0x1da2e4;
    return r18;

label_0x1da2e4: ;

label_0x1da198: ;
label_0x1da1ec: ;
label_0x1da220: ;
label_0x1da234: ;
label_0x1da260: ;
label_0x1da280: ;
label_0x1da2cc: ;
    return (DYVal)DYVal();
}

// [0x1da2e8..0x1da344]
DYVal hook_or_fn_0x1da2e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x38)) goto label_0x1da33c;
    if (!arg0[0x30][0x8][0x18]) goto label_0x1da33c;
    r1 = (arg0[0x30][0x8][0x18])(*(arg0 + 0x38), arg0[0x40], arg2, arg3);
    return *(arg0 + 0x38);

label_0x1da33c: ;
    return v0;
}

// [0x1da344..0x1da3f4]
DYVal hook_or_fn_0x1da344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x1da130(arg0, v30, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x38, arg2, arg3);
    return (&local_0x8 + 0x28);
}

// [0x1da3f4..0x1db9d4] // Refs: AVAudioFile, AVAudioPCMBuffer, AVURLAsset, AWEIMFileUploaderContext
DYVal hook_or_fn_0x1da3f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, tmp62;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2c0, local_0x300, local_0x348, local_0x380, local_0x3b0;
    DYVal local_0x3f8, local_0x4e0, local_0x500, local_0x580, local_0x600, local_0x680, local_0x700, local_0x780, local_0x800, local_0x880, local_0x900, local_0xa0;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8, v9;
    double d0 = 0.0;
    if (arg1 != 2) goto label_0x1da580;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1da580;
    r2 = DYCallSDK(NSTemporaryDirectory, r1, arg1, arg2, v30);
    r3 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r4 = DYMsg(r3, @selector(UUIDString));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"dyins_vemoji_%@.m4a");
    r6 = DYMsg(r2, @selector(stringByAppendingPathComponent:), r5);
    r7 = DYMsg(arg2, @selector(length));
    if (!r7) goto label_0x1da564;
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x1da564;
    r9 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r10 = DYMsg(r9, @selector(fileExistsAtPath:), arg2);
    if (!r10) goto label_0x1da564;
    r11 = DYMsg(arg2, @selector(pathExtension));
    r12 = DYMsg(r11, @selector(lowercaseString));
    r13 = DYMsg(r12, @selector(isEqualToString:), @"m4a");
    if ((r13 & 1)) goto label_0x1da524;
    r14 = DYMsg(r12, @selector(isEqualToString:), @"aac");
    if (!r14) goto label_0x1da598;

label_0x1da524: ;
    r15 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r16 = DYMsg(r15, @selector(removeItemAtPath:error:), r6, 0);
    r17 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r18 = DYMsg(r17, @selector(copyItemAtPath:toPath:error:), arg2, r6, 0);
    goto label_0x1da8c4;

label_0x1da56c: ;
    r19 = hook_or_fn_0x1f7510(@"语音包转码失败");
    if (stack_chk_guard != v8) goto label_0x1db9a8;
    return arg2;

label_0x1da598: ;
    r20 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), arg2);
    r21 = DYMsg(DYMsg(objc_getClass("AVAudioFile"), @selector(alloc)), @selector(initForReading:error:), r20, &local_0x880);
    if (0) goto label_0x1da8bc;
    if (!r21) goto label_0x1da8bc;
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x1da654;
    r23 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r24 = DYMsg(r23, @selector(removeItemAtPath:error:), r20, 0);
    r25 = DYMsg(r21, @selector(processingFormat));
    r26 = DYMsg(r25, @selector(sampleRate));
    if (d0 <= 0.0) goto label_0x1da660;
    r27 = DYMsg(r21, @selector(processingFormat));
    r28 = DYMsg(r27, @selector(sampleRate));
    goto label_0x1da668;

label_0x1da654: ;
    goto label_0x1da8bc;

label_0x1da660: ;
    r29 = DYMsg(r21, @selector(processingFormat));
    r30 = DYMsg(r29, @selector(channelCount));
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), ((r30 < 2) ? 1 : (1 + 1)));
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x900, 4);
    r34 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), (v29 - 0xf0));
    r35 = DYMsg(r21, @selector(processingFormat));
    r36 = DYMsg(r35, @selector(commonFormat));
    r37 = DYMsg(r21, @selector(processingFormat));
    r38 = DYMsg(r37, @selector(isInterleaved));
    r39 = DYMsg(DYMsg(objc_getClass("AVAudioFile"), @selector(alloc)), @selector(initForWriting:settings:commonFormat:interleaved:error:), r34, r33, r36, r38, &local_0x800);
    if (0) goto label_0x1da8b4;
    if (!r39) goto label_0x1da8b4;
    r40 = DYMsg(r21, @selector(processingFormat));
    r41 = DYMsg(DYMsg(objc_getClass("AVAudioPCMBuffer"), @selector(alloc)), @selector(initWithPCMFormat:frameCapacity:), r40, 0x2000);

label_0x1da810: ;
    r42 = DYMsg(r21, @selector(framePosition));
    r43 = DYMsg(r21, @selector(length));
    if (r42 >= r43) goto label_0x1da888;
    r44 = DYMsg(r21, @selector(readIntoBuffer:error:), r41, &local_0x780);
    if (!r44) goto label_0x1da884;
    r45 = DYMsg(r41, @selector(frameLength));
    if (!r45) goto label_0x1da884;
    r46 = DYMsg(r39, @selector(writeFromBuffer:error:), r41, &local_0x700);
    if ((r46 & 1)) goto label_0x1da810;
    goto label_0x1da8b0;

label_0x1da884: ;
    r47 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r48 = DYMsg(r47, @selector(fileExistsAtPath:), v2);
    if (!r48) goto label_0x1da56c;
    r49 = hook_or_fn_0x1dbbc0(*(arg0 + 0x28));
    if (!r49) goto label_0x1da8fc;
    goto label_0x1da92c;

label_0x1da8fc: ;
    r50 = hook_or_fn_0x1dbbc0((*DYVal(0x88ba88)));
    r51 = DYMsg(r50, @selector(length));
    if (!r51) goto label_0x1da9d8;
    r52 = DYMsg(r51, @selector(length));
    if (!r52) goto label_0x1da9d8;
    r53 = hook_or_fn_0x1f7510(@"正在发送语音表情包...");
    r54 = DYMsg(r50, @selector(length));
    if (!r54) goto label_0x1daa28;
    r55 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r56 = DYMsg(r55, @selector(fileExistsAtPath:), v2);
    if (!r56) goto label_0x1daa28;
    r57 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), v2);
    r58 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), r57, 0);
    if (!r58) goto label_0x1da9e8;
    r59 = DYMsg(r58, @selector(duration));
    goto label_0x1da9f0;

label_0x1da9d8: ;
    r60 = hook_or_fn_0x1f7510(@"当前会话不可用");
    goto label_0x1db994;

label_0x1da9e8: ;

label_0x1da9f0: ;
    r61 = DYCallSDK(CMTimeGetSeconds, (v29 - 0xf0));
    tmp62 = ((v9 != 0x7ff0000000000000) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    r63 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r58);
    r64 = DYMsg(r63, @selector(length));
    if (!r64) goto label_0x1daabc;
    r65 = DYMsg(r63, @selector(bytes));
    r66 = DYMsg(r63, @selector(length));
    r67 = DYCallSDK(CC_MD5, r65, r66, (v29 - 0xf0));
    r68 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithCapacity:), 32);

label_0x1daa9c: ;
    if (0 == 16) goto label_0x1daac8;
    r69 = DYMsg(r68, @selector(appendFormat:), @"%02x");
    goto label_0x1daa9c;

label_0x1daabc: ;
    if (!arg0[0x20]) goto label_0x1dab54;
    r70 = hook_or_fn_0x1da0c4(arg0[0x20], @"emoticonModel");
    if (r70) goto label_0x1dab10;
    r71 = hook_or_fn_0x1da0c4(arg0[0x20], @"model");
    if (!r71) goto label_0x1dab60;
    if (r71 == @"") goto label_0x1dab88;
    r72 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    goto label_0x1dabac;

label_0x1dab54: ;
    goto label_0x1dabb4;

label_0x1dab60: ;
    r73 = hook_or_fn_0x1da0c4(arg0[0x20], @"giphyObject");
    if (r73) goto label_0x1dab1c;

label_0x1dab88: ;
    r74 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 1);

label_0x1dabb4: ;
    r75 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x300, &local_0x900, 16);
    if (!r75) goto label_0x1db390;

label_0x1dac0c: ;

label_0x1dac10: ;
    if ((*DYVal(v8)) == (*DYVal(r75))) goto label_0x1dac20;
    r76 = DYCallSDK(objc_enumerationMutation, r74);

label_0x1dac20: ;
    r77 = DYMsg(@"", @selector(length));
    if (!r77) goto label_0x1dacf4;

label_0x1dac38: ;
    if (v8 != 0x64) goto label_0x1dae1c;
    r78 = DYMsg(@[@"width", @"imageWidth", @"originWidth"], @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x800, 16);
    if (!r78) goto label_0x1dace8;

label_0x1dac6c: ;

label_0x1dac78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dac90;
    r79 = DYCallSDK(objc_enumerationMutation, @[@"width", @"imageWidth", @"originWidth"]);

label_0x1dac90: ;
    r80 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r81 = DYCallSDK(objc_opt_respondsToSelector, r80, @selector(integerValue));
    if (!(r81 & 1)) goto label_0x1dacc0;
    r82 = DYMsg(r80, @selector(integerValue));
    if (r82 >= 1) goto label_0x1dae10;
    if ((0 + 1) < r78) goto label_0x1dac78;
    r83 = DYMsg(@[@"width", @"imageWidth", @"originWidth"], @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x800, 16);
    if (r83) goto label_0x1dac6c;

label_0x1dace8: ;
    goto label_0x1dae1c;
    r84 = DYMsg(@[@"imageID", @"imageId", @"uri", @"identifier", @"stickerID", @"emoticonID", @"originUniqueId", @"uniqueId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x880, 16);
    if (!r84) goto label_0x1dac38;

label_0x1dad1c: ;

label_0x1dad20: ;
    if ((*DYVal(v8)) == (*100)) goto label_0x1dad38;
    r85 = DYCallSDK(objc_enumerationMutation, @[@"imageID", @"imageId", @"uri", @"identifier", @"stickerID", @"emoticonID", @"originUniqueId", @"uniqueId"]);

label_0x1dad38: ;
    r86 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r87 = DYMsg(objc_getClass("NSString"), @selector(class));
    r88 = DYCallSDK(objc_opt_isKindOfClass, r86, r87);
    if ((r88 & 1)) goto label_0x1dada4;
    r89 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r90 = DYCallSDK(objc_opt_isKindOfClass, r86, r89);
    if (!(r90 & 1)) goto label_0x1dada0;
    r91 = DYMsg(r86, @selector(stringValue));
    goto label_0x1dada8;

label_0x1dada0: ;
    r92 = DYMsg(0, @selector(length));
    if (!r92) goto label_0x1dadc4;
    r93 = DYMsg(0, @selector(isEqualToString:), @"0");
    if (!(r93 & 1)) goto label_0x1dadcc;

label_0x1dadc4: ;
    goto label_0x1daddc;
    if (!0) goto label_0x1dac38;
    if ((0 + 1) < r84) goto label_0x1dad20;
    r94 = DYMsg(@[@"imageID", @"imageId", @"uri", @"identifier", @"stickerID", @"emoticonID", @"originUniqueId", @"uniqueId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x880, 16);
    if (r94) goto label_0x1dad1c;
    goto label_0x1dac38;
    r95 = DYMsg((0 + 1), @selector(integerValue));

label_0x1dae1c: ;
    if (v8 != 0x64) goto label_0x1daee4;
    r96 = DYMsg(@[@"height", @"imageHeight", @"originHeight"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x780, 16);
    if (!r96) goto label_0x1daecc;

label_0x1dae50: ;

label_0x1dae5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dae74;
    r97 = DYCallSDK(objc_enumerationMutation, @[@"height", @"imageHeight", @"originHeight"]);

label_0x1dae74: ;
    r98 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r99 = DYCallSDK(objc_opt_respondsToSelector, r98, @selector(integerValue));
    if (!(r99 & 1)) goto label_0x1daea4;
    r100 = DYMsg(r98, @selector(integerValue));
    if (r100 >= 1) goto label_0x1daed8;
    if ((0 + 1) < r96) goto label_0x1dae5c;
    r101 = DYMsg(@[@"height", @"imageHeight", @"originHeight"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x780, 16);
    if (r101) goto label_0x1dae50;

label_0x1daecc: ;
    goto label_0x1daee4;
    r102 = DYMsg(r98, @selector(integerValue));
    r103 = DYMsg(@"", @selector(length));
    if (r103) goto label_0x1db20c;
    r104 = DYMsg(@[@"animateURL", @"originURL", @"staticURL", @"displayURL", @"thumbnailURL", @"giphyURL", @"imageURL", @"urlModel", @"url", @"remoteURL", @"animateUrl", @"staticUrl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x700, 16);
    if (!r104) goto label_0x1db20c;

label_0x1daf18: ;

label_0x1daf1c: ;
    if ((*DYVal(v8)) == (*DYVal(r104))) goto label_0x1daf34;
    r105 = DYCallSDK(objc_enumerationMutation, @[@"animateURL", @"originURL", @"staticURL", @"displayURL", @"thumbnailURL", @"giphyURL", @"imageURL", @"urlModel", @"url", @"remoteURL", @"animateUrl", @"staticUrl"]);

label_0x1daf34: ;
    r106 = hook_or_fn_0x1da0c4(v8[v9]);
    if (!r106) goto label_0x1db1a8;
    r107 = DYMsg(objc_getClass("NSString"), @selector(class));
    r108 = DYCallSDK(objc_opt_isKindOfClass, r106, r107);
    if (!(r108 & 1)) goto label_0x1daf7c;
    r109 = DYMsg(r106, @selector(hasPrefix:), @"http");
    if (r109) goto label_0x1db1e8;
    r110 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r111 = DYCallSDK(objc_opt_isKindOfClass, r106, r110, @"http");
    if (!(r111 & 1)) goto label_0x1dafd4;
    r112 = DYMsg(r106, @selector(absoluteString));
    r113 = DYMsg(r112, @selector(length));
    if (((r113 == 0) & 1)) goto label_0x1dafd4;
    r114 = DYMsg(r106, @selector(absoluteString));
    r115 = DYMsg(r114, @selector(hasPrefix:), @"http");
    if (r115) goto label_0x1db1f4;
    r116 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"url_list"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x680, 16);
    if (!r116) goto label_0x1db11c;

label_0x1daffc: ;

label_0x1db000: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1db018;
    r117 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"url_list"]);

label_0x1db018: ;
    r118 = hook_or_fn_0x1da0c4(r106, v8[0]);
    r119 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r120 = DYCallSDK(objc_opt_isKindOfClass, r118, r119);
    if (!(r120 & 1)) goto label_0x1db0cc;
    r121 = DYMsg(r118, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x600, 16);
    if (!r121) goto label_0x1db0c4;

label_0x1db06c: ;

label_0x1db070: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1db080;
    r122 = DYCallSDK(objc_enumerationMutation, r118);

label_0x1db080: ;
    r123 = DYMsg(objc_getClass("NSString"), @selector(class));
    r124 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r123);
    if (!(r124 & 1)) goto label_0x1db0a8;
    r125 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if (r125) goto label_0x1db0d4;
    if ((0 + 1) < r121) goto label_0x1db070;
    r126 = DYMsg(r118, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x600, 16);
    if (r126) goto label_0x1db06c;

label_0x1db0c4: ;
    goto label_0x1db0dc;

label_0x1db0cc: ;
    goto label_0x1db0e4;
    r127 = DYMsg(@"", @selector(length));
    if (!(r127 == 0)) goto label_0x1db11c;
    if ((0 + 1) < r116) goto label_0x1db000;
    r128 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"url_list"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x680, 16);
    if (r128) goto label_0x1daffc;
    r129 = DYMsg(0, @selector(length));
    if (r129) goto label_0x1db1a0;
    r130 = hook_or_fn_0x1da0c4(r106, @"URI", &local_0x1c0, &local_0x680);
    if (!r130) goto label_0x1db150;
    goto label_0x1db170;

label_0x1db150: ;
    r131 = hook_or_fn_0x1da0c4(r106, @"uri");
    r132 = DYMsg(objc_getClass("NSString"), @selector(class));
    r133 = DYCallSDK(objc_opt_isKindOfClass, r131, r132);
    if (!(r133 & 1)) goto label_0x1db19c;
    r134 = DYMsg(r131, @selector(length));
    if (!r134) goto label_0x1db19c;
    r135 = DYMsg(@"", @selector(length));
    if (r135) goto label_0x1db208;
    if ((0 + 1) < r104) goto label_0x1daf1c;
    r136 = DYMsg(@[@"animateURL", @"originURL", @"staticURL", @"displayURL", @"thumbnailURL", @"giphyURL", @"imageURL", @"urlModel", @"url", @"remoteURL", @"animateUrl", @"staticUrl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x700, 16);
    if (r136) goto label_0x1daf18;
    goto label_0x1db20c;
    goto label_0x1db200;

label_0x1db200: ;
    r137 = DYMsg(r106, @selector(length));
    if (!r137) goto label_0x1db230;

label_0x1db214: ;
    if ((0 + 1) < r75) goto label_0x1dac10;
    goto label_0x1db374;
    r138 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"animateURLList", @"staticURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x580, 16);
    if (!r138) goto label_0x1db214;

label_0x1db254: ;

label_0x1db258: ;
    if ((*DYVal(v8)) == (*DYVal(r75))) goto label_0x1db270;
    r139 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"animateURLList", @"staticURLList"]);

label_0x1db270: ;
    r140 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r141 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r142 = DYCallSDK(objc_opt_isKindOfClass, r140, r141);
    if (!(r142 & 1)) goto label_0x1db320;
    r143 = DYMsg(r140, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x500, 16);
    if (!r143) goto label_0x1db318;

label_0x1db2c0: ;

label_0x1db2c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1db2d4;
    r144 = DYCallSDK(objc_enumerationMutation, r140);

label_0x1db2d4: ;
    r145 = DYMsg(objc_getClass("NSString"), @selector(class));
    r146 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r145);
    if (!(r146 & 1)) goto label_0x1db2fc;
    r147 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if (r147) goto label_0x1db328;
    if ((0 + 1) < r143) goto label_0x1db2c4;
    r148 = DYMsg(r140, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x500, 16);
    if (r148) goto label_0x1db2c0;

label_0x1db318: ;
    goto label_0x1db330;

label_0x1db320: ;
    goto label_0x1db338;
    r149 = DYMsg(r106, @selector(length));
    if (!(r149 == 0)) goto label_0x1db214;
    if ((0 + 1) < r138) goto label_0x1db258;
    r150 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"animateURLList", @"staticURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x580, 16);
    if (r150) goto label_0x1db254;
    goto label_0x1db214;

label_0x1db374: ;
    r151 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x300, &local_0x900, 16);
    if (r151) goto label_0x1dac0c;
    goto label_0x1db3b0;

label_0x1db390: ;
    r152 = DYMsg(@"", @selector(length));
    if (!r152) goto label_0x1db86c;
    r153 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r154 = DYMsg(r153, @selector(fileExistsAtPath:), v2);
    if (!(r154 & 1)) goto label_0x1db86c;
    r155 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r156 = DYMsg(r155, @selector(UUIDString));
    r157 = DYMsg(r156, @selector(lowercaseString));
    r158 = DYCallSDK(NSTemporaryDirectory, r155);
    r159 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.mpeg");
    r160 = DYMsg(r158, @selector(stringByAppendingPathComponent:), r159);
    r161 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r162 = DYMsg(r161, @selector(removeItemAtPath:error:), r160, 0);
    r163 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r164 = DYMsg(r163, @selector(copyItemAtPath:toPath:error:), r160, r160, 0);
    r165 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"douyin-user-audio-file/%@.mpeg");
    if (!DYCallSDK(NSClassFromString, @"AWEIMFileUploaderContext")) goto label_0x1db85c;
    r166 = DYCallSDK(NSSelectorFromString, @"uploadAttachmentWithContext:", @"douyin-user-audio-file/%@.mpeg", r160);
    r167 = DYMsg(@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3b0, (v29 - 0xf0), 16);
    if (!r167) goto label_0x1db85c;

label_0x1db6d8: ;

label_0x1db6e0: ;
    if ((*DYVal(v8)) == g_data_0x1dcac0) goto label_0x1db6f8;
    r168 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"]);

label_0x1db6f8: ;
    r169 = hook_or_fn_0x1dcc90(DYCallSDK(NSClassFromString, v8[0]));
    if (!r169) goto label_0x1db830;
    r170 = DYCallSDK(objc_opt_respondsToSelector, r169, r166);
    if (!(r170 & 1)) goto label_0x1db830;
    r171 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMFileUploaderContext"), @selector(new));
    r172 = hook_or_fn_0x1dcd50(r171, @"setUseFileStream:", @"useFileStream", kCFBooleanTrue);
    r173 = hook_or_fn_0x1dcd50(r171, @"setFilePath:", @"filePath", ((r164 != 0) ? r160 : @selector(iconOnlyMode)));
    r174 = hook_or_fn_0x1dcd50(r171, @"setFileType:", @"fileType", @(9007199261256542));
    r175 = hook_or_fn_0x1dcd50(r171, @"setFileID:", @"fileID", r165);
    r176 = hook_or_fn_0x1dcd50(r171, @"setProgressBlock:", @"progressBlock", __global_block_0x1dd4e0);
    r177 = hook_or_fn_0x1dcd50(r171, @"setCompletionBlock:", @"completionBlock", &local_0x348);
    r178 = DYMsg(r169, r166, r171);
    goto label_0x1db8a4;
    goto label_0x1db820;
    r179 = __Block_object_dispose(&local_0x380, 8, r171, &local_0x348);

label_0x1db820: ;
    if (r166 != 1) goto label_0x1db9c4;
    r180 = DYCallSDK(objc_begin_catch, r178);
    r181 = DYCallSDK(objc_end_catch, r180);
    if ((0 + 1) < v0) goto label_0x1db6e0;
    r182 = DYMsg(@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3b0, (v29 - 0xf0), 16);
    if (r182) goto label_0x1db6d8;

label_0x1db85c: ;
    r183 = (DYVal(&local_0x3f8[0x10]))(&local_0x3f8);
    goto label_0x1db8d0;

label_0x1db86c: ;
    r184 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DIProChatVoice", -1, 0);
    return (objc_getClass("TKKSChatBackingState"))(&local_0xa0, 0, 0, r184);
    goto label_0x1db948;
    r185 = __Block_object_dispose(&local_0x380, 8, 0, r184);
    r186 = __Block_object_dispose(&local_0x4e0, 8, 0, r184);
    goto label_0x1da578;

label_0x1db9a8: ;
    goto label_0x1db9c0;
    goto label_0x1db9c0;
    goto label_0x1db9c0;
    goto label_0x1db9c0;
    goto label_0x1db9c0;

label_0x1db9c0: ;
    r187 = __Block_object_dispose(&local_0x4e0, 8);
    goto label_0x1db9d0;
    r188 = __Unwind_Resume(r187, 8);

label_0x1da564: ;
label_0x1da578: ;
label_0x1da580: ;
label_0x1da668: ;
label_0x1da888: ;
label_0x1da8b0: ;
label_0x1da8b4: ;
label_0x1da8bc: ;
label_0x1da8c4: ;
label_0x1da92c: ;
label_0x1daa28: ;
label_0x1daac8: ;
label_0x1dab10: ;
label_0x1dab1c: ;
label_0x1dabac: ;
label_0x1dacc0: ;
label_0x1dacf4: ;
label_0x1dada4: ;
label_0x1dada8: ;
label_0x1dadcc: ;
label_0x1daddc: ;
label_0x1dae10: ;
label_0x1daea4: ;
label_0x1daed8: ;
label_0x1daee4: ;
label_0x1daf7c: ;
label_0x1dafd4: ;
label_0x1db0a8: ;
label_0x1db0d4: ;
label_0x1db0dc: ;
label_0x1db0e4: ;
label_0x1db11c: ;
label_0x1db170: ;
label_0x1db19c: ;
label_0x1db1a0: ;
label_0x1db1a8: ;
label_0x1db1e8: ;
label_0x1db1f4: ;
label_0x1db208: ;
label_0x1db20c: ;
label_0x1db230: ;
label_0x1db2fc: ;
label_0x1db328: ;
label_0x1db330: ;
label_0x1db338: ;
label_0x1db3b0: ;
label_0x1db830: ;
label_0x1db8a4: ;
label_0x1db8d0: ;
label_0x1db948: ;
label_0x1db994: ;
label_0x1db9c4: ;
label_0x1db9d0: ;
    return (DYVal)DYVal();
}

// [0x1db9d4..0x1dbb74] // Refs: DIProVoiceHubVC, NSArray, UINavigationController, UISheetPresentationControllerDetent
DYVal hook_or_fn_0x1db9d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard, v0, v20, v21;
    if (!arg0[0x20]) goto label_0x1dbb3c;
    r1 = DYMsg(objc_getClass("DIProVoiceHubVC"), @selector(new));
    r2 = DYMsg(r1, @selector(setInitialTab:), 0);
    r3 = DYMsg(r1, @selector(setPackListOnlySheet:), 1);
    r4 = DYMsg(v20, @selector(length));
    r5 = DYMsg(r1, @selector(setCustomSheetTitle:), ((r4 == 0) ? DYVal(@"语音包列表" ) : DYVal(v20)));
    r6 = DYMsg(r1, @selector(setOnPickAudioPath:), &local_0x0);
    r7 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r8 = DYMsg(r7, @selector(setNavigationBarHidden:), 1);
    r9 = DYMsg(r7, @selector(setModalPresentationStyle:), 1);
    r10 = hook_or_fn_0x038560(r9, 15, 0, 0);
    if (!r10) goto label_0x1dbb08;
    r11 = DYMsg(r7, @selector(sheetPresentationController));
    if (!r11) goto label_0x1dbb04;
    r12 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(mediumDetent));
    r13 = DYMsg(objc_getClass("UISheetPresentationControllerDetent"), @selector(largeDetent));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r15 = DYMsg(r11, @selector(setDetents:), r14);
    r16 = DYMsg(r11, @selector(setPrefersGrabberVisible:), 1);
    r17 = DYMsg(r11, @selector(setPreferredCornerRadius:), 1);

label_0x1dbb08: ;
    r18 = DYMsg(arg0[0x20], @selector(presentViewController:animated:completion:), r7, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1dbb70;
    return v21;

label_0x1dbb3c: ;
    if (!v0[0x30]) goto label_0x1dbb2c;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1dbb70;
    return (v0[0x30][0x10])(v0[0x30], 0, 0, v0[0x30][0x10]);

label_0x1dbb70: ;

label_0x1dbb04: ;
label_0x1dbb2c: ;
    return (DYVal)DYVal();
}

// [0x1dbb74..0x1dbbc0]
DYVal hook_or_fn_0x1dbb74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v9;
    if (!arg0[0x20]) goto label_0x1dbbb4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1dbbac;
    goto label_0x1dbbb0;

label_0x1dbbb0: ;
    r2 = (v9)();

label_0x1dbbb4: ;
    return arg1;

label_0x1dbbac: ;
    return (DYVal)DYVal();
}

// [0x1dbbc0..0x1dbfb0] // Refs: NSString, UIResponder, UIViewController
DYVal hook_or_fn_0x1dbbc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x10, local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x1dbf78;
    r1 = DYMsg(@[@"conversationID", @"conversationId", @"conId", @"sessionID", @"sessionId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1dbc68;

label_0x1dbc0c: ;

label_0x1dbc10: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1dbc20;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"conversationID", @"conversationId", @"conId", @"sessionID", @"sessionId"]);

label_0x1dbc20: ;
    r3 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x1dbc4c;
    r6 = DYMsg(r3, @selector(length));
    if (r6) goto label_0x1dbf88;
    if ((0 + 1) < r1) goto label_0x1dbc10;
    r7 = DYMsg(@[@"conversationID", @"conversationId", @"conId", @"sessionID", @"sessionId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (r7) goto label_0x1dbc0c;
    r8 = DYMsg(@[@"conversation", @"context", @"viewModel", @"messageBaseViewController", @"parentViewController", @"delegate"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r8) goto label_0x1dbd60;

label_0x1dbc90: ;

label_0x1dbc94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dbcac;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"conversation", @"context", @"viewModel", @"messageBaseViewController", @"parentViewController", @"delegate"]);

label_0x1dbcac: ;
    r10 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    if (r10 == 0) goto label_0x1dbd3c;
    r11 = DYMsg(@[@"conversationID", @"conversationId", @"identifier", @"conId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r11) goto label_0x1dbd3c;

label_0x1dbce4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dbcf4;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"conversationID", @"conversationId", @"identifier", @"conId"]);

label_0x1dbcf4: ;
    r13 = hook_or_fn_0x1da0c4(r10, v8[0]);
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x1dbd20;
    r16 = DYMsg(r13, @selector(length));
    if (r16) goto label_0x1dbf84;
    if ((0 + 1) < r11) goto label_0x1dbce8;
    r17 = DYMsg(@[@"conversationID", @"conversationId", @"identifier", @"conId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r17) goto label_0x1dbce4;
    if ((0 + 1) < r8) goto label_0x1dbc94;
    r18 = DYMsg(@[@"conversation", @"context", @"viewModel", @"messageBaseViewController", @"parentViewController", @"delegate"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r18) goto label_0x1dbc90;

label_0x1dbd60: ;
    r19 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, arg0, r19);
    if (!(r20 & 1)) goto label_0x1dbf78;
    r21 = DYMsg(arg0, @selector(nextResponder));
    if (!r21) goto label_0x1dbf70;

label_0x1dbda0: ;
    if (0 > 15) goto label_0x1dbf70;
    r22 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x1dbf50;
    r24 = DYMsg(r21, @selector(class));
    r25 = DYCallSDK(NSStringFromClass, r24, r22);
    r26 = DYMsg(r25, @selector(containsString:), @"IMMessage");
    if ((r26 & 1)) goto label_0x1dbdfc;
    r27 = DYMsg(r25, @selector(containsString:), @"IMInput");
    if ((r27 & 1)) goto label_0x1dbdfc;
    r28 = DYMsg(r25, @selector(containsString:), @"Chat");
    if (!(r28 & 1)) goto label_0x1dbf4c;

label_0x1dbdfc: ;
    r29 = DYMsg(@[@"conversationID", @"conversationId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (!r29) goto label_0x1dbe70;

label_0x1dbe18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dbe28;
    r30 = DYCallSDK(objc_enumerationMutation, @[@"conversationID", @"conversationId"]);

label_0x1dbe28: ;
    r31 = hook_or_fn_0x1da0c4(r21, v8[0]);
    r32 = DYMsg(objc_getClass("NSString"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32);
    if (!(r33 & 1)) goto label_0x1dbe54;
    r34 = DYMsg(r31, @selector(length));
    if (r34) goto label_0x1dbf80;
    if ((0 + 1) < r29) goto label_0x1dbe1c;
    r35 = DYMsg(@[@"conversationID", @"conversationId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (r35) goto label_0x1dbe18;

label_0x1dbe70: ;
    r36 = hook_or_fn_0x1da0c4(r21, @"conversation");
    r37 = DYMsg(@[@"conversationID", @"conversationId", @"identifier"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (!r37) goto label_0x1dbf34;

label_0x1dbeac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dbec4;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"conversationID", @"conversationId", @"identifier"]);
    r39 = hook_or_fn_0x1da0c4(r36, (*DYVal(v8))[0]);
    r40 = DYMsg(objc_getClass("NSString"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x1dbef4;
    r42 = DYMsg(r39, @selector(length));
    if (r42) goto label_0x1dbf20;
    if ((0 + 1) < r37) goto label_0x1dbeb0;
    r43 = DYMsg(@[@"conversationID", @"conversationId", @"identifier"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (r43) goto label_0x1dbeac;
    goto label_0x1dbf28;

label_0x1dbf20: ;

label_0x1dbf28: ;
    goto label_0x1dbf38;

label_0x1dbf34: ;
    if (!1) goto label_0x1dbfa4;
    goto label_0x1dbf50;

label_0x1dbf50: ;
    r44 = DYMsg(r21, @selector(nextResponder));
    if (r44) goto label_0x1dbda0;

label_0x1dbf70: ;
    goto label_0x1dbf84;

label_0x1dbf78: ;
    goto label_0x1dbf88;
    if (stack_chk_guard != v8) goto label_0x1dbfac;
    return 0;

label_0x1dbfa4: ;
    goto label_0x1dbf84;

label_0x1dbfac: ;

label_0x1dbc4c: ;
label_0x1dbc68: ;
label_0x1dbce8: ;
label_0x1dbd20: ;
label_0x1dbd3c: ;
label_0x1dbe1c: ;
label_0x1dbe54: ;
label_0x1dbeb0: ;
label_0x1dbec4: ;
label_0x1dbef4: ;
label_0x1dbf38: ;
label_0x1dbf4c: ;
label_0x1dbf80: ;
label_0x1dbf84: ;
label_0x1dbf88: ;
    return (DYVal)DYVal();
}

// [0x1dbfb0..0x1dc6c0] // Refs: IESIMMessageSender, IESIMSendMessageModel, NSArray, NSDictionary
DYVal hook_or_fn_0x1dbfb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x248, local_0x30, local_0x78, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v29, v8, w1;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1dbff4;
    if (!arg3) goto label_0x1dc000;

label_0x1dbfe8: ;
    goto label_0x1dc07c;
    r2 = DYMsg(arg2, @selector(length));
    if (arg3) goto label_0x1dbfe8;
    if (!r2) goto label_0x1dbfe8;

label_0x1dc000: ;
    if (!DYCallSDK(NSClassFromString, @"IESIMSendMessageModel")) goto label_0x1dc074;
    if (!DYCallSDK(NSClassFromString, @"IESIMMessageSender")) goto label_0x1dc074;
    r3 = DYCallSDK(NSSelectorFromString, @"initWithConversationId:");
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMSendMessageModel"), @selector(instancesRespondToSelector:), r3);
    if (!r4) goto label_0x1dc084;
    r5 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"IESIMSendMessageModel"), @selector(alloc)), r3, arg0[0x20]);
    if (r5) goto label_0x1dc090;

label_0x1dc064: ;
    r6 = hook_or_fn_0x1f7510(@"无法创建原生语音表情消息");
    goto label_0x1dc61c;

label_0x1dc074: ;

label_0x1dc07c: ;
    r7 = hook_or_fn_0x1f7510();
    goto label_0x1dc620;
    r8 = DYMsg(r5, @selector(new));
    if (!r8) goto label_0x1dc064;

label_0x1dc090: ;
    r9 = DYMsg(arg0[0x28], @selector(length));
    if (!r9) goto label_0x1dc0bc;
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    goto label_0x1dc0c4;

label_0x1dc0bc: ;

label_0x1dc0c4: ;
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x88), 2);
    r12 = DYMsg(arg0[0x38], @selector(pathExtension));
    r13 = DYMsg(r12, @selector(uppercaseString));
    r14 = DYMsg(r13, @selector(isEqualToString:), @"MP3");
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg0[0x48]);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg0[0x50]);
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg0[0x58]);
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x248, &local_0xf8, 42);
    r19 = DYMsg(r18, @selector(mutableCopy));
    r20 = DYMsg(arg2, @selector(length));
    if (!r20) goto label_0x1dc4b0;
    r21 = DYMsg(r19, @selector(setObject:forKeyedSubscript:), arg2, @"resource_id");

label_0x1dc4b0: ;
    r22 = DYCallSDK(NSSelectorFromString, @"setMessageType:");
    r23 = DYCallSDK(objc_opt_respondsToSelector, r8, r22);
    if (!(r23 & 1)) goto label_0x1dc4d0;
    r24 = DYMsg(r8, r22, 5);

label_0x1dc4d0: ;
    r25 = DYCallSDK(NSSelectorFromString, @"setMessageContentDict:");
    r26 = DYCallSDK(objc_opt_respondsToSelector, r8, r25);
    if (!(r26 & 1)) goto label_0x1dc4f0;
    r27 = DYMsg(r8, r25, r19);

label_0x1dc4f0: ;
    r28 = DYCallSDK(NSSelectorFromString, @"setLocalExt:");
    r29 = DYCallSDK(objc_opt_respondsToSelector, r8, r28);
    if (!(r29 & 1)) goto label_0x1dc514;
    r30 = DYMsg(r8, r28, @{@"kAWEIMAudioEmojiAutoPlayLocalFlag": @"1"});
    r31 = DYMsg(@[@"sharedInstance", @"sharedSender", @"defaultSender"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r31) goto label_0x1dc594;

label_0x1dc53c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dc54c;
    r32 = DYCallSDK(objc_enumerationMutation, @[@"sharedInstance", @"sharedSender", @"defaultSender"]);

label_0x1dc54c: ;
    r33 = DYCallSDK(NSSelectorFromString, v8[0]);
    r34 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"IESIMMessageSender"), r33);
    if (!(r34 & 1)) goto label_0x1dc57c;
    r35 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMMessageSender"), r33, v2);
    if (r35) goto label_0x1dc59c;
    if ((0 + 1) < r31) goto label_0x1dc540;
    r36 = DYMsg(@[@"sharedInstance", @"sharedSender", @"defaultSender"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r36) goto label_0x1dc53c;
    r37 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMMessageSender"), @selector(new));

label_0x1dc59c: ;
    r38 = DYCallSDK(NSSelectorFromString, @"asyncSendMessage:completion:");
    r39 = DYCallSDK(NSSelectorFromString, @"sendMessage:");
    r40 = DYCallSDK(objc_opt_respondsToSelector, r37, r38);
    if (!(r40 & 1)) goto label_0x1dc5dc;
    r41 = DYMsg(r37, r38, r8);
    goto label_0x1dc604;
    r42 = DYCallSDK(objc_opt_respondsToSelector, r37, r39, r8, __global_block_0x1dd7c4);
    if (!(r42 & 1)) goto label_0x1dc5f8;
    r43 = DYMsg(r37, r39, r8);
    goto label_0x1dc600;

label_0x1dc5f8: ;

label_0x1dc600: ;
    r44 = hook_or_fn_0x1f7510();
    if (stack_chk_guard != v8) goto label_0x1dc640;
    return arg1;

label_0x1dc640: ;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    goto label_0x1dc688;
    if (w1 != 1) goto label_0x1dc6bc;
    r45 = DYCallSDK(objc_begin_catch, v0);
    r46 = hook_or_fn_0x1f7510(@"原生语音表情发送失败");
    r47 = DYCallSDK(objc_end_catch, r45);
    goto label_0x1dc620;
    r48 = DYCallSDK(objc_end_catch, r47);
    goto label_0x1dc6bc;
    r49 = __Unwind_Resume(r48);

label_0x1dbff4: ;
label_0x1dc084: ;
label_0x1dc514: ;
label_0x1dc540: ;
label_0x1dc57c: ;
label_0x1dc594: ;
label_0x1dc5dc: ;
label_0x1dc604: ;
label_0x1dc61c: ;
label_0x1dc620: ;
label_0x1dc688: ;
label_0x1dc6bc: ;
    return (DYVal)DYVal();
}

// [0x1dc6c0..0x1dc77c] // Refs: NSFileManager
DYVal hook_or_fn_0x1dc6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if ((arg0[0x30][0x8][0x18] & 1)) goto label_0x1dc768;
    *(arg0[0x30][0x8] + 0x18) = 1;
    if (arg0[0x38] != 1) goto label_0x1dc720;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(removeItemAtPath:error:), arg0[0x20], 0);
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg0[0x20], 0);
    return arg1;

label_0x1dc720: ;
label_0x1dc768: ;
    return (DYVal)DYVal();
}

// [0x1dc77c..0x1dc8bc] // Refs: AWECommentAudioUploadManager, NSError
DYVal hook_or_fn_0x1dc77c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x1dcc90(DYCallSDK(NSClassFromString, @"AWECommentAudioUploadManager"), v30, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"AWECommentAudioUploadManager")) goto label_0x1dc7c4;
    if (r1) goto label_0x1dc7c4;
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWECommentAudioUploadManager"), @selector(new));

label_0x1dc7c4: ;
    r3 = DYCallSDK(NSSelectorFromString, @"uploadAudioWithFilePath:completion:");
    if (!r2) goto label_0x1dc858;
    r4 = DYCallSDK(objc_opt_respondsToSelector, r2, r3);
    if (!(r4 & 1)) goto label_0x1dc858;
    r5 = DYMsg(r2, r3, arg0[0x20]);
    goto label_0x1dc890;
    if (r3 != 1) goto label_0x1dc8b8;
    r6 = DYCallSDK(objc_begin_catch, r2, r3, arg0[0x20], &local_0x0);
    r7 = DYCallSDK(objc_end_catch, r6, r3, arg0[0x20], &local_0x0);

label_0x1dc858: ;
    r8 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DIProChatVoice", -2, 0);
    return (r2[0x28][0x10])(r2[0x28], 0, 0, r8);
    return r2;
    if (0 != 1) goto label_0x1dc8b8;
    r9 = DYCallSDK(objc_begin_catch, r2, 0, 0, r8);
    r10 = DYCallSDK(objc_end_catch, r9, 0, 0, r8);
    goto label_0x1dc7c4;

label_0x1dc8b8: ;
    r11 = __Unwind_Resume();

label_0x1dc890: ;
    return (DYVal)DYVal();
}

// [0x1dc8bc..0x1dcac0] // Refs: NSURL
DYVal hook_or_fn_0x1dc8bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8, w1;
    r1 = DYMsg(@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (!r1) goto label_0x1dca74;

label_0x1dc904: ;

label_0x1dc908: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1dc920;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"]);
    r3 = hook_or_fn_0x1dcc90(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]));
    if (!r3) goto label_0x1dca54;
    r4 = DYMsg(@[@"uploadAudioFileWithPath:completion:", @"uploadAudioFile:completion:", @"uploadAudioFileWithURL:completion:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r4) goto label_0x1dca50;

label_0x1dc960: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x1dc97c;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"uploadAudioFileWithPath:completion:", @"uploadAudioFile:completion:", @"uploadAudioFileWithURL:completion:"]);

label_0x1dc97c: ;
    r6 = DYCallSDK(NSSelectorFromString, v8[0]);
    r7 = DYCallSDK(objc_opt_respondsToSelector, r3, r6);
    if (!(r7 & 1)) goto label_0x1dca30;
    r8 = DYMsg(v8[0], @selector(containsString:), @"URL");
    if (!r8) goto label_0x1dc9c4;
    r9 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), arg0[0x20]);
    goto label_0x1dc9cc;

label_0x1dc9c4: ;
    r10 = DYMsg(r3, r6, arg0[0x20]);
    goto label_0x1dca84;
    goto label_0x1dca20;

label_0x1dca20: ;
    if (w1 != 1) goto label_0x1dcabc;
    r11 = DYCallSDK(objc_begin_catch);
    r12 = DYCallSDK(objc_end_catch, r11);
    if ((0 + 1) < r4) goto label_0x1dc964;
    r13 = DYMsg(@[@"uploadAudioFileWithPath:completion:", @"uploadAudioFile:completion:", @"uploadAudioFileWithURL:completion:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r13) goto label_0x1dc960;
    if ((0 + 1) < r1) goto label_0x1dc908;
    r14 = DYMsg(@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (r14) goto label_0x1dc904;

label_0x1dca74: ;
    r15 = (arg0[0x30][0x10])(arg0[0x30]);
    goto label_0x1dcaa4;
    if (stack_chk_guard != arg0[0x30][0x10]) goto label_0x1dcab8;
    return r3;

label_0x1dcab8: ;

label_0x1dcabc: ;
    r16 = __Unwind_Resume();

label_0x1dc920: ;
label_0x1dc964: ;
label_0x1dc9cc: ;
label_0x1dca30: ;
label_0x1dca50: ;
label_0x1dca54: ;
label_0x1dca84: ;
label_0x1dcaa4: ;
    return (DYVal)DYVal();
}

// [0x1dcac0..0x1dcc90] // Refs: AWEIMFileUploaderContext, AWEIMUploadFileController
DYVal hook_or_fn_0x1dcac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x40, local_0x8;
    DYVal v0, v1;
    if (!DYCallSDK(NSClassFromString, @"AWEIMUploadFileController")) goto label_0x1dcc4c;
    if (!DYCallSDK(NSClassFromString, @"AWEIMFileUploaderContext")) goto label_0x1dcc4c;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMFileUploaderContext"), @selector(new));
    r2 = hook_or_fn_0x1dcd50(r1, @"setUseFileStream:", @"useFileStream", kCFBooleanTrue);
    r3 = hook_or_fn_0x1dcd50(r1, @"setFilePath:", @"filePath", arg0[0x20]);
    r4 = hook_or_fn_0x1dcd50(r1, @"setFileType:", @"fileType", @(9007199261256542));
    r5 = hook_or_fn_0x1dcd50(r1, @"setFileID:", @"fileID", arg0[0x28]);
    r6 = hook_or_fn_0x1dcd50(r1, @"setUploadURL:", @"uploadURL", @"https://aweme.snssdk.com/aweme/v1/upload/file/");
    r7 = hook_or_fn_0x1dcd50(r1, @"setHeaders:", @"headers", @{@"x-tt-request-tag": @"t=1;n=0"});
    r8 = hook_or_fn_0x1dcd50(r1, @"setProgressBlock:", @"progressBlock", __global_block_0x1dd5dc);
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMUploadFileController"), @selector(new));
    r10 = hook_or_fn_0x1dcd50(r1, @"setCompletionBlock:", @"completionBlock", &local_0x8);
    r11 = DYCallSDK(NSSelectorFromString, @"uploadWithContext:", @"setCompletionBlock:", @"completionBlock", &local_0x8);
    r12 = DYCallSDK(objc_opt_respondsToSelector, r9, r11, @"completionBlock", &local_0x8);
    if (!(r12 & 1)) goto label_0x1dcc2c;
    r13 = DYCallSDK(objc_setAssociatedObject, r9, "di_keep_ctx", r1, 1);
    r14 = DYMsg(r9, r11, r1);
    r15 = __Block_object_dispose(&local_0x40, 8, r1, 1);
    if ((r12 & 1)) goto label_0x1dcc54;

label_0x1dcc4c: ;
    return (arg0[0x38][0x10])(arg0[0x38]);

label_0x1dcc54: ;
    return v0;
    goto label_0x1dcc64;
    goto label_0x1dcc70;
    r16 = __Block_object_dispose(&local_0x40, 8);
    goto label_0x1dcc74;

label_0x1dcc74: ;
    if (8 != 1) goto label_0x1dcc8c;
    r17 = DYCallSDK(objc_begin_catch, r16);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x1dcc4c;

label_0x1dcc8c: ;
    r19 = __Unwind_Resume();

label_0x1dcc2c: ;
label_0x1dcc64: ;
label_0x1dcc70: ;
    return (DYVal)DYVal();
}

// [0x1dcc90..0x1dcd50]
DYVal hook_or_fn_0x1dcc90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    if (!arg0) goto label_0x1dcd38;
    r1 = DYMsg(@[@"sharedInstance", @"sharedManager", @"defaultManager", @"sharedUploader"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1dcd34;

label_0x1dccd4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1dcce4;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"sharedInstance", @"sharedManager", @"defaultManager", @"sharedUploader"]);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x1dcd08;
    r5 = DYMsg(arg0, r3, v2);
    if (r5) goto label_0x1dcd38;
    if ((0 + 1) < r1) goto label_0x1dccd8;
    goto label_0x1dcd28;
    if (r3 != 1) goto label_0x1dcd4c;
    r6 = DYCallSDK(objc_begin_catch, r5, r3);
    r7 = DYCallSDK(objc_end_catch, r6, r3);
    goto label_0x1dcd08;
    r8 = DYMsg(@[@"sharedInstance", @"sharedManager", @"defaultManager", @"sharedUploader"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x1dccd4;

label_0x1dcd34: ;
    if (stack_chk_guard != v8) goto label_0x1dcd48;
    return 0;

label_0x1dcd48: ;

label_0x1dcd4c: ;
    r9 = __Unwind_Resume();

label_0x1dccd8: ;
label_0x1dcce4: ;
label_0x1dcd08: ;
label_0x1dcd28: ;
label_0x1dcd38: ;
    return (DYVal)DYVal();
}

// [0x1dcd50..0x1dcdc0]
DYVal hook_or_fn_0x1dcd50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1dcd90;
    if (!arg3) goto label_0x1dcd90;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1dcd90;
    r3 = DYMsg(arg0, @selector(setValue:forKey:), arg3, arg2);
    return arg0;
    if (r1 != 1) goto label_0x1dcdbc;
    r4 = DYCallSDK(objc_begin_catch, arg0, r1, arg3, arg2);
    r5 = DYCallSDK(objc_end_catch, r4, r1, arg3, arg2);
    goto label_0x1dcd90;

label_0x1dcdbc: ;
    r6 = __Unwind_Resume();

label_0x1dcd90: ;
    return (DYVal)DYVal();
}

// [0x1dcdc0..0x1dcdc4]
DYVal hook_or_fn_0x1dcdc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x1dcdc4..0x1dcdc8]
DYVal hook_or_fn_0x1dcdc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1dcdc8..0x1dce9c] // Refs: NSError
DYVal hook_or_fn_0x1dcdc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    DYVal v30;
    *(arg0[0x30][0x8] + 0x28) = 0;
    r1 = hook_or_fn_0x1dce9c(arg1, &local_0x18, &local_0x10, v30);
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1dce48;
    r3 = DYMsg(arg1, @selector(length));
    if (r3) goto label_0x1dce20;
    r4 = DYMsg(arg0[0x30][0x8][0x28], @selector(length));
    if (!r4) goto label_0x1dce90;

label_0x1dce20: ;
    r5 = (arg0[0x20][0x10])(arg0[0x20], arg1, arg0[0x30][0x8][0x28], 0);
    return arg2;
    r6 = DYMsg(arg0[0x30][0x8][0x28], @selector(length));
    if (!arg2) goto label_0x1dce10;
    if (r6) goto label_0x1dce10;
    r7 = DYMsg(objc_getClass("NSError"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg2, r7, arg0[0x30][0x8][0x28], 0);
    if ((r8 & 1)) goto label_0x1dce10;
    r9 = hook_or_fn_0x1dce9c(arg2, &local_0x8, &local_0x0, 0);
    goto label_0x1dce10;

label_0x1dce90: ;
    return (arg0[0x28][0x10])(arg0[0x28]);
    goto label_0x1dce34;

label_0x1dce10: ;
label_0x1dce34: ;
label_0x1dce48: ;
    return (DYVal)DYVal();
}

// [0x1dce9c..0x1dd4e0] // Refs: NSArray, NSDictionary, NSString, NSURL
DYVal hook_or_fn_0x1dce9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1dd4c4;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1dcef4;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"http");
    if (!(r3 & 1)) goto label_0x1dcf38;
    goto label_0x1dcf54;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, @"http", v30);
    if (!(r5 & 1)) goto label_0x1dcf64;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"url");
    if (!r6) goto label_0x1dd020;
    goto label_0x1dd254;
    r7 = DYMsg(arg0, @selector(length));
    if (r7 < 6) goto label_0x1dd498;
    goto label_0x1dd498;

label_0x1dcf64: ;
    r8 = DYMsg(@[@"resourceURL", @"url", @"voiceURL", @"audioURL", @"remoteURL"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r8) goto label_0x1dd078;

label_0x1dcf94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dcfa4;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"resourceURL", @"url", @"voiceURL", @"audioURL", @"remoteURL"]);

label_0x1dcfa4: ;
    r10 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x1dcfd4;
    r13 = DYMsg(r10, @selector(length));
    if (r13) goto label_0x1dd050;

label_0x1dcfd4: ;
    r14 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r10, r14);
    if (!(r15 & 1)) goto label_0x1dd000;
    r16 = DYMsg(r10, @selector(absoluteString));
    r17 = DYMsg(r16, @selector(length));
    if (r17) goto label_0x1dd05c;
    if ((0 + 1) < r8) goto label_0x1dcf98;
    r18 = DYMsg(@[@"resourceURL", @"url", @"voiceURL", @"audioURL", @"remoteURL"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r18) goto label_0x1dcf94;
    goto label_0x1dd078;

label_0x1dd020: ;
    r19 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"resourceURL");
    if (!r19) goto label_0x1dd1d0;
    goto label_0x1dd250;
    goto label_0x1dd070;

label_0x1dd05c: ;
    r20 = DYMsg(r19, @selector(absoluteString));
    if (r20) goto label_0x1dd138;
    r21 = DYMsg(@[@"urls", @"urlList", @"originURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r21) goto label_0x1dd12c;

label_0x1dd0a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dd0b0;
    r22 = DYCallSDK(objc_enumerationMutation, @[@"urls", @"urlList", @"originURLList"]);

label_0x1dd0b0: ;
    r23 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x1dd110;
    r26 = DYMsg(r23, @selector(count));
    if (!r26) goto label_0x1dd110;
    r27 = DYMsg(r23, @selector(firstObject));
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x1dd10c;
    r30 = DYMsg(r27, @selector(length));
    if (r30) goto label_0x1dd134;
    if ((0 + 1) < r21) goto label_0x1dd0a4;
    r31 = DYMsg(@[@"urls", @"urlList", @"originURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r31) goto label_0x1dd0a0;

label_0x1dd12c: ;
    goto label_0x1dd138;
    r32 = DYMsg(@[@"fileID", @"fileId", @"uri", @"oid", @"skey", @"vid", @"resourceID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r32) goto label_0x1dd1c0;

label_0x1dd160: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1dd170;
    r33 = DYCallSDK(objc_enumerationMutation, @[@"fileID", @"fileId", @"uri", @"oid", @"skey", @"vid", @"resourceID"]);
    r34 = hook_or_fn_0x1da0c4(arg0, (*DYVal(v8))[0]);
    r35 = DYMsg(objc_getClass("NSString"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35);
    if (!(r36 & 1)) goto label_0x1dd19c;
    r37 = DYMsg(r34, @selector(length));
    if (r37) goto label_0x1dd1c8;
    if ((0 + 1) < r32) goto label_0x1dd164;
    r38 = DYMsg(@[@"fileID", @"fileId", @"uri", @"oid", @"skey", @"vid", @"resourceID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r38) goto label_0x1dd160;
    goto label_0x1dd1c8;

label_0x1dd1c0: ;

label_0x1dd1c8: ;
    goto label_0x1dd49c;

label_0x1dd1d0: ;
    r39 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"voice_url");
    if (!r39) goto label_0x1dd200;
    goto label_0x1dd24c;

label_0x1dd200: ;
    r40 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"audioURL");
    if (!r40) goto label_0x1dd22c;
    goto label_0x1dd248;

label_0x1dd22c: ;
    r41 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"remoteURL");
    r42 = DYMsg(objc_getClass("NSString"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r41, r42, @"remoteURL");
    if (!(r43 & 1)) goto label_0x1dd278;
    r44 = DYMsg(r41, @selector(length));
    if (!r44) goto label_0x1dd278;
    if (r41) goto label_0x1dd350;

label_0x1dd278: ;
    r45 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"url_list");
    if (!r45) goto label_0x1dd2a4;
    goto label_0x1dd2f0;

label_0x1dd2a4: ;
    r46 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"urlList");
    if (!r46) goto label_0x1dd2d0;
    goto label_0x1dd2ec;

label_0x1dd2d0: ;
    r47 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"urls");
    r48 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48, @"urls");
    if (!(r49 & 1)) goto label_0x1dd348;
    r50 = DYMsg(r47, @selector(count));
    if (!r50) goto label_0x1dd348;
    r51 = DYMsg(r47, @selector(firstObject));
    r52 = DYMsg(objc_getClass("NSString"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r51, r52, @"urls");
    if (!(r53 & 1)) goto label_0x1dd348;
    r54 = DYMsg(r47, @selector(firstObject));
    goto label_0x1dd34c;

label_0x1dd348: ;

label_0x1dd350: ;
    r55 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"fileID");
    if (!r55) goto label_0x1dd37c;
    goto label_0x1dd464;

label_0x1dd37c: ;
    r56 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"file_id");
    if (!r56) goto label_0x1dd3a8;
    goto label_0x1dd460;

label_0x1dd3a8: ;
    r57 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uri");
    if (!r57) goto label_0x1dd3d8;
    goto label_0x1dd458;

label_0x1dd3d8: ;
    r58 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"oid");
    if (!r58) goto label_0x1dd400;
    goto label_0x1dd454;

label_0x1dd400: ;
    r59 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"vid");
    if (!r59) goto label_0x1dd42c;
    goto label_0x1dd44c;

label_0x1dd42c: ;
    r60 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"resource_id");

label_0x1dd44c: ;

label_0x1dd454: ;
    r61 = DYMsg(objc_getClass("NSString"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, r60, r61);
    if (!(r62 & 1)) goto label_0x1dd488;
    r63 = DYMsg(r60, @selector(length));
    if (!r63) goto label_0x1dd488;
    goto label_0x1dd48c;

label_0x1dd488: ;
    r64 = DYMsg(0, @selector(length));
    if (!r64) goto label_0x1dd4ac;
    g_data_0x7f9bf0 = 0;
    r65 = DYMsg(0, @selector(length));
    if (!r65) goto label_0x1dd4bc;
    g_data_0x878000 = 0;
    if (stack_chk_guard != v8) goto label_0x1dd4dc;
    return arg0;

label_0x1dd4dc: ;

label_0x1dcef4: ;
label_0x1dcf38: ;
label_0x1dcf54: ;
label_0x1dcf98: ;
label_0x1dd000: ;
label_0x1dd050: ;
label_0x1dd070: ;
label_0x1dd078: ;
label_0x1dd0a4: ;
label_0x1dd10c: ;
label_0x1dd110: ;
label_0x1dd134: ;
label_0x1dd138: ;
label_0x1dd164: ;
label_0x1dd170: ;
label_0x1dd19c: ;
label_0x1dd248: ;
label_0x1dd24c: ;
label_0x1dd250: ;
label_0x1dd254: ;
label_0x1dd2ec: ;
label_0x1dd2f0: ;
label_0x1dd34c: ;
label_0x1dd458: ;
label_0x1dd460: ;
label_0x1dd464: ;
label_0x1dd48c: ;
label_0x1dd498: ;
label_0x1dd49c: ;
label_0x1dd4ac: ;
label_0x1dd4bc: ;
label_0x1dd4c4: ;
    return (DYVal)DYVal();
}

// [0x1dd4e0..0x1dd4e4] // GlobalBlock struct @ 0x741aa8
DYVal __global_block_invoke_0x1dd4e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x1dd4e4..0x1dd508]
DYVal hook_or_fn_0x1dd4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
}

// [0x1dd508..0x1dd5dc] // Refs: NSError
DYVal hook_or_fn_0x1dd508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    DYVal v30;
    *(arg0[0x30][0x8] + 0x28) = 0;
    r1 = hook_or_fn_0x1dce9c(arg1, &local_0x18, &local_0x10, v30);
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1dd588;
    r3 = DYMsg(arg1, @selector(length));
    if (r3) goto label_0x1dd560;
    r4 = DYMsg(arg0[0x30][0x8][0x28], @selector(length));
    if (!r4) goto label_0x1dd5d0;

label_0x1dd560: ;
    r5 = (arg0[0x20][0x10])(arg0[0x20], arg1, arg0[0x30][0x8][0x28], 0);
    return arg2;
    r6 = DYMsg(arg0[0x30][0x8][0x28], @selector(length));
    if (!arg2) goto label_0x1dd550;
    if (r6) goto label_0x1dd550;
    r7 = DYMsg(objc_getClass("NSError"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg2, r7, arg0[0x30][0x8][0x28], 0);
    if ((r8 & 1)) goto label_0x1dd550;
    r9 = hook_or_fn_0x1dce9c(arg2, &local_0x8, &local_0x0, 0);
    goto label_0x1dd550;

label_0x1dd5d0: ;
    return (arg0[0x28][0x10])(arg0[0x28]);
    goto label_0x1dd574;

label_0x1dd550: ;
label_0x1dd574: ;
label_0x1dd588: ;
    return (DYVal)DYVal();
}

// [0x1dd5dc..0x1dd5e0] // GlobalBlock struct @ 0x741a28
DYVal __global_block_invoke_0x1dd5dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x1dd5e0..0x1dd608]
DYVal hook_or_fn_0x1dd5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
}

// [0x1dd608..0x1dd67c]
DYVal hook_or_fn_0x1dd608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x8;
    DYVal v19, v21;
    r1 = hook_or_fn_0x1dce9c(arg1, &local_0x8, &local_0x0, arg3);
    r2 = DYMsg(v19, @selector(length));
    if (r2) goto label_0x1dd654;
    r3 = DYMsg(v21, @selector(length));
    if (!r3) goto label_0x1dd670;
    r4 = (arg0[0x20][0x10])(arg0[0x20], v19, v21, 0);
    return v19;

label_0x1dd670: ;
    return (arg0[0x28][0x10])(arg0[0x28]);
    goto label_0x1dd660;

label_0x1dd654: ;
label_0x1dd660: ;
    return (DYVal)DYVal();
}

// [0x1dd67c..0x1dd7a4] // Refs: NSError
DYVal hook_or_fn_0x1dd67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    DYVal cond, v21, v30;
    r1 = hook_or_fn_0x1dce9c(arg1, &local_0x18, &local_0x10, v30);
    r2 = DYMsg(v21, @selector(length));
    if (!r2) goto label_0x1dd70c;

label_0x1dd6c0: ;
    r3 = DYMsg(objc_getClass("NSError"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3);
    r5 = DYMsg(v21, @selector(length));
    if (r5) goto label_0x1dd6e0;
    r6 = DYMsg(arg1, @selector(length));
    if (!r6) goto label_0x1dd758;

label_0x1dd6e0: ;
    r7 = (arg0[0x28][0x10])(arg0[0x28], v21, arg1, 0);
    return arg2;
    r8 = DYMsg(arg1, @selector(length));
    if (!arg2) goto label_0x1dd6c0;
    if (r8) goto label_0x1dd6c0;
    r9 = DYMsg(objc_getClass("NSError"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg2, r9, arg1, 0);
    if ((r10 & 1)) goto label_0x1dd6c0;
    r11 = hook_or_fn_0x1dce9c(arg2, &local_0x8, &local_0x0, 0);
    goto label_0x1dd6c0;

label_0x1dd758: ;
    if (((cond != 0) ? DYVal(arg2 ) : DYVal(0))) goto label_0x1dd788;
    r12 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DIProChatVoice", -4, 0);
    r13 = (arg0[0x28][0x10])(arg0[0x28], 0, 0, r12);
    if (((cond != 0) ? DYVal(arg2 ) : DYVal(0))) goto label_0x1dd6f4;
    goto label_0x1dd6f4;

label_0x1dd6f4: ;
label_0x1dd70c: ;
label_0x1dd788: ;
    return (DYVal)DYVal();
}

// [0x1dd7a4..0x1dd7c4]
DYVal hook_or_fn_0x1dd7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x38]) goto label_0x1dd7c0;
    return (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg0[0x30]);

label_0x1dd7c0: ;
    return v0;
}

// [0x1dd7c4..0x1dd7e0] // GlobalBlock struct @ 0x741948
DYVal __global_block_invoke_0x1dd7c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1f7510(((arg2 == 0) ? DYVal(@"语音表情包已发送" ) : DYVal(@"语音表情包发送失败")), arg1, arg2, arg3);
}

// [0x1dd7e0..0x1dd844] // GlobalBlock struct @ 0x7417e8 | Keys: DYInsPro_VoiceEmojiEnabled
DYVal __global_block_invoke_0x1dd7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_VoiceEmojiEnabled", @"发送语音表情包", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1dd844, 0, arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x1dd844, 0, arg3);
    return r1;
}

// [0x1dd844..0x1dd848] // GlobalBlock struct @ 0x741808
DYVal __global_block_invoke_0x1dd844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1dd960..0x1dda08] // Refs: UIColor
DYVal hook_or_fn_0x1dd960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    if (!arg2) goto label_0x1dd9f0;
    if (!g_data_0x88be1d) goto label_0x1dd9f0;
    r1 = DYMsg(arg2, @selector(CGColor));
    r2 = DYCallSDK(CGColorGetAlpha, r1, arg1, arg2, arg3);
    if (d0 < 0.99) goto label_0x1dd9f0;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be1e, arg2, arg3);
    if (!r3) goto label_0x1dd9f0;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be1e, arg2, 1);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    return (g_data_0x88db70)(arg0, arg1, r5, 1);
    goto label_0x1dd9fc;

label_0x1dd9f0: ;
    return (g_data_0x88db70)(arg0, arg1, arg2);

label_0x1dd9fc: ;
    return arg2;
}

// [0x1dda08..0x1ddbe0] // Refs: NSNull, UIColor
DYVal hook_or_fn_0x1dda08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = (g_data_0x88db80)(arg0, arg1, arg2, v30);
    (*DYVal(0x88db50)) = /* weak */ arg0;
    r2 = hook_or_fn_0x020734(arg0, arg0, arg2, v30);
    if (!r2) goto label_0x1ddbd4;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be1f, arg2, v30);
    if (r3) goto label_0x1ddbd4;
    r4 = DYMsg(arg0, @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(superview));
    r6 = DYMsg(r5, @selector(superview));
    r7 = DYMsg(arg0, @selector(navigationController));
    r8 = DYMsg(r7, @selector(viewControllers));
    r9 = DYMsg(r8, @selector(indexOfObject:), arg0);
    if (!r9) goto label_0x1ddaec;
    if (r9 == 9223372036854775807) goto label_0x1ddaec;
    r10 = DYMsg(r8, @selector(objectAtIndexedSubscript:), (r9 - 1));
    if (!r9) goto label_0x1ddb00;
    if (r9 == 9223372036854775807) goto label_0x1ddb00;
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    if (!r6) goto label_0x1ddbc4;
    if (!r11) goto label_0x1ddbc4;
    r12 = DYMsg(r11, @selector(superview));
    if (r12) goto label_0x1ddbc4;
    r13 = DYMsg(r6, @selector(insertSubview:belowSubview:), r11, r5);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be1f, r11, 1);
    r15 = DYMsg(r4, @selector(backgroundColor));
    if (r15) goto label_0x1ddb78;
    r16 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r17 = DYCallSDK(objc_setAssociatedObject, r4, 0x88be1e, r16, 1);
    if (r15) goto label_0x1ddb90;
    r18 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r19 = DYMsg(r4, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(r4, @selector(setOpaque:), 0);
    g_data_0x88be1d = 1;

label_0x1ddbd4: ;
    return arg0;

label_0x1ddaec: ;
label_0x1ddb00: ;
label_0x1ddb78: ;
label_0x1ddb90: ;
label_0x1ddbc4: ;
    return (DYVal)DYVal();
}

// [0x1ddbe0..0x1ddd08] // Refs: NSNull
DYVal hook_or_fn_0x1ddbe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2, v30;
    (*DYVal(0x88db50)) = /* weak */ 0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be1f, arg2, v30);
    if (!r1) goto label_0x1ddce0;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYCallSDK(objc_getAssociatedObject, r2, 0x88be1d, arg2, v30);
    if (!r3) goto label_0x1ddccc;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r5 = DYMsg(r2, @selector(setBackgroundColor:), ((r3 == r4) ? DYVal(0 ) : DYVal(r3)));
    if (r3 == r4) goto label_0x1ddcb0;
    r6 = DYMsg(r3, @selector(CGColor));
    r7 = DYCallSDK(CGColorGetAlpha, r6, 0x88be1d, ((r3 == r4) ? DYVal(0 ) : DYVal(r3)), v30);
    goto label_0x1ddcb4;

label_0x1ddcb0: ;

label_0x1ddcb4: ;
    r8 = DYMsg(r2, @selector(setOpaque:), v2);
    r9 = DYCallSDK(objc_setAssociatedObject, r2, 0x88be1e, 0, 1);
    r10 = DYMsg(r1, @selector(removeFromSuperview));
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be1f, 0, 1);
    return (g_data_0x88db88)(arg0, arg1, arg2, g_data_0x88db88);

label_0x1ddccc: ;
label_0x1ddce0: ;
    return (DYVal)DYVal();
}

// [0x1ddd08..0x1ddd50]
DYVal hook_or_fn_0x1ddd08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x020734(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1ddd3c;
    g_data_0x88db58 = (g_data_0x88db58 + 1);
    return 0;

label_0x1ddd3c: ;
    return (g_data_0x88db98)(arg0, arg1, g_data_0x88db98);
}

// [0x1ddd50..0x1dddf4] // Refs: AWEDPlayerViewController_Merge
DYVal hook_or_fn_0x1ddd50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = (g_data_0x88dba8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x020734(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1dddec;
    r3 = hook_or_fn_0x1dde38(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x1dddec;
    r4 = DYMsg(arg0, @selector(parentViewController));
    if (g_data_0x88dbc0) goto label_0x1dddb0;
    g_data_0x88dbc0 = DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge");
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);
    if (!(r5 & 1)) goto label_0x1ddde8;
    *&local_0x28 = /* weak */ r4;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x1dddec: ;
    return v0;

label_0x1dddb0: ;
label_0x1ddde8: ;
    return (DYVal)DYVal();
}

// [0x1dddf4..0x1dde38]
DYVal hook_or_fn_0x1dddf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x020734(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1dde24;
    r2 = hook_or_fn_0x1dde38(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1dde24;
    g_data_0x88db60 = (g_data_0x88db60 + 1);

label_0x1dde24: ;
    return (g_data_0x88dbb8)(arg0, arg1, g_data_0x88dbb8);
}

// [0x1dde38..0x1dde60]
DYVal hook_or_fn_0x1dde38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((*DYVal(0x88db50)) != 0);
}

// [0x1dde60..0x1ddf04]
DYVal hook_or_fn_0x1dde60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x1ddef8;
    r1 = hook_or_fn_0x1dde38(*(arg0 + 0x20), arg1, arg2, arg3);
    if (!r1) goto label_0x1ddef8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isPlaying));
    if ((r2 & 1)) goto label_0x1ddef8;
    g_data_0x88baa0 = (g_data_0x88baa0 + 1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(shouldPreventPlay));
    r4 = DYMsg(*(arg0 + 0x20), @selector(videoShouldPlay));
    r5 = DYMsg(*(arg0 + 0x20), @selector(play));
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return *(arg0 + 0x20);

label_0x1ddef8: ;
    return (DYVal)DYVal();
}

// [0x1ddf04..0x1ddf98] // Refs: NSString
DYVal hook_or_fn_0x1ddf04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isPlaying));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"shouldPreventPlay=%@ videoShouldPlay=%@ play 后 isPlaying=%@");
    g_data_0x88ba98 = r2;
    return *(arg0 + 0x20);
}

// [0x1de16c..0x1de1fc] // Refs: UIView
DYVal hook_or_fn_0x1de16c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    if (!g_data_0x88dbd8) goto label_0x1de1f4;
    g_data_0x88dbd8 = 0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);

label_0x1de1f4: ;
    return v0;
}

// [0x1de1fc..0x1de200]
DYVal hook_or_fn_0x1de1fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
}

// [0x1de200..0x1de204]
DYVal hook_or_fn_0x1de200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x1de204..0x1de3b4] // Refs: NSDate, NSDateFormatter, NSFileManager, NSString
DYVal hook_or_fn_0x1de204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg1) goto label_0x1de274;
    if (arg3) goto label_0x1de274;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r2 = DYMsg(r1, @selector(setDateFormat:), @"MMdd_HHmmss");
    r3 = DYMsg(arg0[0x20], @selector(pathExtension));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x1de284;
    r5 = DYMsg(arg0[0x20], @selector(pathExtension));
    goto label_0x1de28c;

label_0x1de274: ;
    r6 = hook_or_fn_0x1f7510(@"保存语音失败，请稍后重试");
    goto label_0x1de3a8;

label_0x1de284: ;
    r7 = DYMsg(@"m4a", @selector(length));
    if (r7 < 6) goto label_0x1de2a8;

label_0x1de2a8: ;
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r1, @selector(stringFromDate:), r8);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_%@.%@");
    r11 = hook_or_fn_0x1de3b4(r8, @"%@_%@.%@");
    r12 = DYMsg(r11, @selector(stringByAppendingPathComponent:), r10);
    r13 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r14 = DYMsg(r13, @selector(removeItemAtPath:error:), r12, 0);
    r15 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r16 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r12);
    r17 = DYMsg(r15, @selector(moveItemAtURL:toURL:error:), arg1, r16, 0);
    r18 = hook_or_fn_0x1f7510(((r17 != 0) ? DYVal(@"已保存语音，点评论区右上角波形可试听或入语音包" ) : DYVal(@"写入语音文件失败")), arg1, r16);

label_0x1de3a8: ;
    return arg1;

label_0x1de28c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProAudioBannerTarget

@implementation DIProAudioBannerTarget

// [0x1ddf98..0x1de13c]
- (void)onSaveTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x1de16c(self, v30);
    r2 = DYMsg(self, @selector(urlStr));
    r3 = DYMsg(self, @selector(author));
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x1de118;
    r5 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r2);
    if (!r5) goto label_0x1de110;
    r6 = hook_or_fn_0x1f7510(@"正在保存评论区语音...", v30, r2);
    r7 = DYMsg(r3, @selector(length));
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/\\:?%*|\"<>\n\r ");
    r9 = DYMsg(((r7 == 0) ? DYVal(@"语音" ) : DYVal(r3)), @selector(componentsSeparatedByCharactersInSet:), r8);
    r10 = DYMsg(r9, @selector(componentsJoinedByString:), @"");
    r11 = DYMsg(r10, @selector(length));
    if (r11 < 13) goto label_0x1de09c;
    r12 = DYMsg(r10, @selector(substringToIndex:), 12);

label_0x1de09c: ;
    r13 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r14 = DYMsg(r13, @selector(downloadTaskWithURL:completionHandler:), r5, &local_0x0);
    r15 = DYMsg(r14, @selector(resume));
    goto label_0x1de124;

label_0x1de118: ;
    r16 = hook_or_fn_0x1f7510(@"请先点播该条语音一次再长按保存");
    return;

label_0x1de110: ;
label_0x1de124: ;
    return;
}

// [0x1de13c..0x1de140]
- (void)onCloseTap {
    hook_or_fn_0x1de16c(self);
    return;
}

// [0x1de140..0x1de144]
- (id)urlStr {
    return self->_urlStr;
}

// [0x1de144..0x1de148]
- (void)setUrlStr:(id)urlStr {
    self->_urlStr = urlStr;
    return;
}

// [0x1de148..0x1de14c]
- (id)author {
    return self->_author;
}

// [0x1de14c..0x1de150]
- (void)setAuthor:(id)author {
    self->_author = author;
    return;
}


@end
