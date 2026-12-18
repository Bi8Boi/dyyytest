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
    *0x88ba88 = /* weak */ arg1;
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
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsPro_VoiceEmojiEnabled"];
    if (!(r3 & 1)) goto label_0x1d9e4c;
    r4 = [@[@"p_emoticonModelAtIndexPath:", @"emoticonModelAtIndexPath:", @"modelAtIndexPath:"] countByEnumeratingWithState:&local_0x80 objects:&local_0xe0 count:16];
    if (!r4) goto label_0x1d9e10;

label_0x1d9da0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1d9db0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"p_emoticonModelAtIndexPath:", @"emoticonModelAtIndexPath:", @"modelAtIndexPath:"]);

label_0x1d9db0: ;
    r6 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg1, r6);
    if (!(r7 & 1)) goto label_0x1d9ddc;
    r8 = objc_msgSend(arg1, r6, arg3);
    if (r8) goto label_0x1d9ebc;
    if ((0 + 1) < r4) goto label_0x1d9da4;
    goto label_0x1d9dfc;
    if (r6 != 1) goto label_0x1da0c0;
    r9 = DY_SDK_CALL(objc_begin_catch, r8, r6, arg3);
    r10 = DY_SDK_CALL(objc_end_catch, r9, r6, arg3);
    goto label_0x1d9ddc;

label_0x1d9dfc: ;
    r11 = [@[@"p_emoticonModelAtIndexPath:", @"emoticonModelAtIndexPath:", @"modelAtIndexPath:"] countByEnumeratingWithState:&local_0x80 objects:&local_0xe0 count:16];
    if (r11) goto label_0x1d9da0;
    r12 = [(id)arg2 cellForItemAtIndexPath:arg3];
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
    r17 = [DAIInsDialogAction actionWithTitle:@"默认发送" style:0 handler:&local_0x30];
    r18 = [DAIInsDialogAction actionWithTitle:@"语音包发送" style:1 handler:&local_0x0];
    r19 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r20 = [NSArray arrayWithObjects:&local_0xc8 count:3];
    r21 = [DAITheme presentInsActionsDialogFromViewController:r16 symbolName:@"face.smiling" title:@"发送表情方式" message:@"选择默认发送，或附带语音包以抖音原生语音表情包样式发出" actions:r20];
    goto label_0x1da05c;
    if (!r17[0x20][0x8][0x18]) goto label_0x1da05c;
    return (r17[0x20][0x8][0x18])(arg1, r17[0x28], arg2, arg3);
    if ((*stack_chk_guard) != r17[0x20][0x8][0x18]) goto label_0x1da094;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1da118;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1da118;
    r4 = [(id)arg0 valueForKey:arg1];
    goto label_0x1da11c;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);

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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x1da27c;

label_0x1da194: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1da1a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x1da1a4: ;
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x1da260;
    r7 = [v8[0] activationState];
    if (r7) goto label_0x1da260;
    r8 = [v8[0] windows];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r9) goto label_0x1da234;

label_0x1da1e8: ;
    if ((*v8) == (*v8)) goto label_0x1da1f8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x1da1f8: ;
    r11 = [v8[0] isKeyWindow];
    if (r11) goto label_0x1da220;
    if ((0 + 1) < r9) goto label_0x1da1ec;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r12) goto label_0x1da1e8;
    goto label_0x1da22c;

label_0x1da22c: ;
    if (v8[0]) goto label_0x1da260;
    r13 = [v8[0] windows];
    r14 = [(id)r13 firstObject];
    if ((0 + 1) < r3) goto label_0x1da198;
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x1da194;
    goto label_0x1da280;

label_0x1da27c: ;
    r16 = [0 rootViewController];

label_0x1da298: ;
    r17 = [(id)r16 presentedViewController];
    if (!r17) goto label_0x1da2cc;
    r18 = [(id)r16 presentedViewController];
    goto label_0x1da298;
    if ((*stack_chk_guard) != v8) goto label_0x1da2e4;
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
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x38, arg2, arg3);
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
    r1 = [(id)arg2 length];
    if (!r1) goto label_0x1da580;
    r2 = DY_SDK_CALL(NSTemporaryDirectory, r1, arg1, arg2, v30);
    r3 = [NSUUID UUID];
    r4 = [(id)r3 UUIDString];
    r5 = [NSString stringWithFormat:@"dyins_vemoji_%@.m4a"];
    r6 = [(id)r2 stringByAppendingPathComponent:r5];
    r7 = [(id)arg2 length];
    if (!r7) goto label_0x1da564;
    r8 = [(id)r6 length];
    if (!r8) goto label_0x1da564;
    r9 = [NSFileManager defaultManager];
    r10 = [(id)r9 fileExistsAtPath:arg2];
    if (!r10) goto label_0x1da564;
    r11 = [(id)arg2 pathExtension];
    r12 = [(id)r11 lowercaseString];
    r13 = [(id)r12 isEqualToString:@"m4a"];
    if ((r13 & 1)) goto label_0x1da524;
    r14 = [(id)r12 isEqualToString:@"aac"];
    if (!r14) goto label_0x1da598;

label_0x1da524: ;
    r15 = [NSFileManager defaultManager];
    r16 = [(id)r15 removeItemAtPath:r6 error:0];
    r17 = [NSFileManager defaultManager];
    r18 = [(id)r17 copyItemAtPath:arg2 toPath:r6 error:0];
    goto label_0x1da8c4;

label_0x1da56c: ;
    r19 = hook_or_fn_0x1f7510(@"语音包转码失败");
    if ((*stack_chk_guard) != v8) goto label_0x1db9a8;
    return arg2;

label_0x1da598: ;
    r20 = [NSURL fileURLWithPath:arg2];
    r21 = [[AVAudioFile alloc] initForReading:r20 error:&local_0x880];
    if (0) goto label_0x1da8bc;
    if (!r21) goto label_0x1da8bc;
    r22 = [(id)r21 length];
    if (!r22) goto label_0x1da654;
    r23 = [NSFileManager defaultManager];
    r24 = [(id)r23 removeItemAtPath:r20 error:0];
    r25 = [(id)r21 processingFormat];
    r26 = [(id)r25 sampleRate];
    if (d0 <= 0.0) goto label_0x1da660;
    r27 = [(id)r21 processingFormat];
    r28 = [(id)r27 sampleRate];
    goto label_0x1da668;

label_0x1da654: ;
    goto label_0x1da8bc;

label_0x1da660: ;
    r29 = [(id)r21 processingFormat];
    r30 = [(id)r29 channelCount];
    r31 = [NSNumber numberWithDouble:d0];
    r32 = [NSNumber numberWithUnsignedInt:((r30 < 2) ? 1 : (1 + 1))];
    r33 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:&local_0x900 count:4];
    r34 = [NSURL fileURLWithPath:(v29 - 0xf0)];
    r35 = [(id)r21 processingFormat];
    r36 = [(id)r35 commonFormat];
    r37 = [(id)r21 processingFormat];
    r38 = [(id)r37 isInterleaved];
    r39 = [[AVAudioFile alloc] initForWriting:r34 settings:r33 commonFormat:r36 interleaved:r38 error:&local_0x800];
    if (0) goto label_0x1da8b4;
    if (!r39) goto label_0x1da8b4;
    r40 = [(id)r21 processingFormat];
    r41 = [[AVAudioPCMBuffer alloc] initWithPCMFormat:r40 frameCapacity:0x2000];

label_0x1da810: ;
    r42 = [(id)r21 framePosition];
    r43 = [(id)r21 length];
    if (r42 >= r43) goto label_0x1da888;
    r44 = [(id)r21 readIntoBuffer:r41 error:&local_0x780];
    if (!r44) goto label_0x1da884;
    r45 = [(id)r41 frameLength];
    if (!r45) goto label_0x1da884;
    r46 = [(id)r39 writeFromBuffer:r41 error:&local_0x700];
    if ((r46 & 1)) goto label_0x1da810;
    goto label_0x1da8b0;

label_0x1da884: ;
    r47 = [NSFileManager defaultManager];
    r48 = [(id)r47 fileExistsAtPath:v2];
    if (!r48) goto label_0x1da56c;
    r49 = hook_or_fn_0x1dbbc0(*(arg0 + 0x28));
    if (!r49) goto label_0x1da8fc;
    goto label_0x1da92c;

label_0x1da8fc: ;
    r50 = hook_or_fn_0x1dbbc0(*0x88ba88);
    r51 = [(id)r50 length];
    if (!r51) goto label_0x1da9d8;
    r52 = [(id)r51 length];
    if (!r52) goto label_0x1da9d8;
    r53 = hook_or_fn_0x1f7510(@"正在发送语音表情包...");
    r54 = [(id)r50 length];
    if (!r54) goto label_0x1daa28;
    r55 = [NSFileManager defaultManager];
    r56 = [(id)r55 fileExistsAtPath:v2];
    if (!r56) goto label_0x1daa28;
    r57 = [NSURL fileURLWithPath:v2];
    r58 = [AVURLAsset URLAssetWithURL:r57 options:0];
    if (!r58) goto label_0x1da9e8;
    r59 = [(id)r58 duration];
    goto label_0x1da9f0;

label_0x1da9d8: ;
    r60 = hook_or_fn_0x1f7510(@"当前会话不可用");
    goto label_0x1db994;

label_0x1da9e8: ;

label_0x1da9f0: ;
    r61 = DY_SDK_CALL(CMTimeGetSeconds, (v29 - 0xf0));
    tmp62 = ((v9 != 0x7ff0000000000000) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    r63 = [NSData dataWithContentsOfFile:r58];
    r64 = [(id)r63 length];
    if (!r64) goto label_0x1daabc;
    r65 = [(id)r63 bytes];
    r66 = [(id)r63 length];
    r67 = DY_SDK_CALL(CC_MD5, r65, r66, (v29 - 0xf0));
    r68 = [NSMutableString stringWithCapacity:32];

label_0x1daa9c: ;
    if (0 == 16) goto label_0x1daac8;
    r69 = [(id)r68 appendFormat:@"%02x"];
    goto label_0x1daa9c;

label_0x1daabc: ;
    if (!arg0[0x20]) goto label_0x1dab54;
    r70 = hook_or_fn_0x1da0c4(arg0[0x20], @"emoticonModel");
    if (r70) goto label_0x1dab10;
    r71 = hook_or_fn_0x1da0c4(arg0[0x20], @"model");
    if (!r71) goto label_0x1dab60;
    if (r71 == @"") goto label_0x1dab88;
    r72 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    goto label_0x1dabac;

label_0x1dab54: ;
    goto label_0x1dabb4;

label_0x1dab60: ;
    r73 = hook_or_fn_0x1da0c4(arg0[0x20], @"giphyObject");
    if (r73) goto label_0x1dab1c;

label_0x1dab88: ;
    r74 = [NSArray arrayWithObjects:(v29 - 0x100) count:1];

label_0x1dabb4: ;
    r75 = [(id)r74 countByEnumeratingWithState:&local_0x300 objects:&local_0x900 count:16];
    if (!r75) goto label_0x1db390;

label_0x1dac0c: ;

label_0x1dac10: ;
    if ((*v8) == (*r75)) goto label_0x1dac20;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r74);

label_0x1dac20: ;
    r77 = [@"" length];
    if (!r77) goto label_0x1dacf4;

label_0x1dac38: ;
    if (v8 != 0x64) goto label_0x1dae1c;
    r78 = [@[@"width", @"imageWidth", @"originWidth"] countByEnumeratingWithState:&local_0x280 objects:&local_0x800 count:16];
    if (!r78) goto label_0x1dace8;

label_0x1dac6c: ;

label_0x1dac78: ;
    if ((*v8) == (*v8)) goto label_0x1dac90;
    r79 = DY_SDK_CALL(objc_enumerationMutation, @[@"width", @"imageWidth", @"originWidth"]);

label_0x1dac90: ;
    r80 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r81 = DY_SDK_CALL(objc_opt_respondsToSelector, r80, @selector(integerValue));
    if (!(r81 & 1)) goto label_0x1dacc0;
    r82 = [(id)r80 integerValue];
    if (r82 >= 1) goto label_0x1dae10;
    if ((0 + 1) < r78) goto label_0x1dac78;
    r83 = [@[@"width", @"imageWidth", @"originWidth"] countByEnumeratingWithState:&local_0x280 objects:&local_0x800 count:16];
    if (r83) goto label_0x1dac6c;

label_0x1dace8: ;
    goto label_0x1dae1c;
    r84 = [@[@"imageID", @"imageId", @"uri", @"identifier", @"stickerID", @"emoticonID", @"originUniqueId", @"uniqueId"] countByEnumeratingWithState:&local_0x2c0 objects:&local_0x880 count:16];
    if (!r84) goto label_0x1dac38;

label_0x1dad1c: ;

label_0x1dad20: ;
    if ((*v8) == (*100)) goto label_0x1dad38;
    r85 = DY_SDK_CALL(objc_enumerationMutation, @[@"imageID", @"imageId", @"uri", @"identifier", @"stickerID", @"emoticonID", @"originUniqueId", @"uniqueId"]);

label_0x1dad38: ;
    r86 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r87 = [NSString class];
    r88 = DY_SDK_CALL(objc_opt_isKindOfClass, r86, r87);
    if ((r88 & 1)) goto label_0x1dada4;
    r89 = [NSNumber class];
    r90 = DY_SDK_CALL(objc_opt_isKindOfClass, r86, r89);
    if (!(r90 & 1)) goto label_0x1dada0;
    r91 = [(id)r86 stringValue];
    goto label_0x1dada8;

label_0x1dada0: ;
    r92 = [0 length];
    if (!r92) goto label_0x1dadc4;
    r93 = [0 isEqualToString:@"0"];
    if (!(r93 & 1)) goto label_0x1dadcc;

label_0x1dadc4: ;
    goto label_0x1daddc;
    if (!0) goto label_0x1dac38;
    if ((0 + 1) < r84) goto label_0x1dad20;
    r94 = [@[@"imageID", @"imageId", @"uri", @"identifier", @"stickerID", @"emoticonID", @"originUniqueId", @"uniqueId"] countByEnumeratingWithState:&local_0x2c0 objects:&local_0x880 count:16];
    if (r94) goto label_0x1dad1c;
    goto label_0x1dac38;
    r95 = [(0 + 1) integerValue];

label_0x1dae1c: ;
    if (v8 != 0x64) goto label_0x1daee4;
    r96 = [@[@"height", @"imageHeight", @"originHeight"] countByEnumeratingWithState:&local_0x240 objects:&local_0x780 count:16];
    if (!r96) goto label_0x1daecc;

label_0x1dae50: ;

label_0x1dae5c: ;
    if ((*v8) == (*v8)) goto label_0x1dae74;
    r97 = DY_SDK_CALL(objc_enumerationMutation, @[@"height", @"imageHeight", @"originHeight"]);

label_0x1dae74: ;
    r98 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r99 = DY_SDK_CALL(objc_opt_respondsToSelector, r98, @selector(integerValue));
    if (!(r99 & 1)) goto label_0x1daea4;
    r100 = [(id)r98 integerValue];
    if (r100 >= 1) goto label_0x1daed8;
    if ((0 + 1) < r96) goto label_0x1dae5c;
    r101 = [@[@"height", @"imageHeight", @"originHeight"] countByEnumeratingWithState:&local_0x240 objects:&local_0x780 count:16];
    if (r101) goto label_0x1dae50;

label_0x1daecc: ;
    goto label_0x1daee4;
    r102 = [(id)r98 integerValue];
    r103 = [@"" length];
    if (r103) goto label_0x1db20c;
    r104 = [@[@"animateURL", @"originURL", @"staticURL", @"displayURL", @"thumbnailURL", @"giphyURL", @"imageURL", @"urlModel", @"url", @"remoteURL", @"animateUrl", @"staticUrl"] countByEnumeratingWithState:&local_0x200 objects:&local_0x700 count:16];
    if (!r104) goto label_0x1db20c;

label_0x1daf18: ;

label_0x1daf1c: ;
    if ((*v8) == (*r104)) goto label_0x1daf34;
    r105 = DY_SDK_CALL(objc_enumerationMutation, @[@"animateURL", @"originURL", @"staticURL", @"displayURL", @"thumbnailURL", @"giphyURL", @"imageURL", @"urlModel", @"url", @"remoteURL", @"animateUrl", @"staticUrl"]);

label_0x1daf34: ;
    r106 = hook_or_fn_0x1da0c4(v8[v9]);
    if (!r106) goto label_0x1db1a8;
    r107 = [NSString class];
    r108 = DY_SDK_CALL(objc_opt_isKindOfClass, r106, r107);
    if (!(r108 & 1)) goto label_0x1daf7c;
    r109 = [(id)r106 hasPrefix:@"http"];
    if (r109) goto label_0x1db1e8;
    r110 = [NSURL class];
    r111 = DY_SDK_CALL(objc_opt_isKindOfClass, r106, r110, @"http");
    if (!(r111 & 1)) goto label_0x1dafd4;
    r112 = [(id)r106 absoluteString];
    r113 = [(id)r112 length];
    if (((r113 == 0) & 1)) goto label_0x1dafd4;
    r114 = [(id)r106 absoluteString];
    r115 = [(id)r114 hasPrefix:@"http"];
    if (r115) goto label_0x1db1f4;
    r116 = [@[@"originURLList", @"URLList", @"urlList", @"url_list"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x680 count:16];
    if (!r116) goto label_0x1db11c;

label_0x1daffc: ;

label_0x1db000: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1db018;
    r117 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"url_list"]);

label_0x1db018: ;
    r118 = hook_or_fn_0x1da0c4(r106, v8[0]);
    r119 = [NSArray class];
    r120 = DY_SDK_CALL(objc_opt_isKindOfClass, r118, r119);
    if (!(r120 & 1)) goto label_0x1db0cc;
    r121 = [(id)r118 countByEnumeratingWithState:&local_0x180 objects:&local_0x600 count:16];
    if (!r121) goto label_0x1db0c4;

label_0x1db06c: ;

label_0x1db070: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1db080;
    r122 = DY_SDK_CALL(objc_enumerationMutation, r118);

label_0x1db080: ;
    r123 = [NSString class];
    r124 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r123);
    if (!(r124 & 1)) goto label_0x1db0a8;
    r125 = [v8[0] hasPrefix:@"http"];
    if (r125) goto label_0x1db0d4;
    if ((0 + 1) < r121) goto label_0x1db070;
    r126 = [(id)r118 countByEnumeratingWithState:&local_0x180 objects:&local_0x600 count:16];
    if (r126) goto label_0x1db06c;

label_0x1db0c4: ;
    goto label_0x1db0dc;

label_0x1db0cc: ;
    goto label_0x1db0e4;
    r127 = [@"" length];
    if (!(r127 == 0)) goto label_0x1db11c;
    if ((0 + 1) < r116) goto label_0x1db000;
    r128 = [@[@"originURLList", @"URLList", @"urlList", @"url_list"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x680 count:16];
    if (r128) goto label_0x1daffc;
    r129 = [0 length];
    if (r129) goto label_0x1db1a0;
    r130 = hook_or_fn_0x1da0c4(r106, @"URI", &local_0x1c0, &local_0x680);
    if (!r130) goto label_0x1db150;
    goto label_0x1db170;

label_0x1db150: ;
    r131 = hook_or_fn_0x1da0c4(r106, @"uri");
    r132 = [NSString class];
    r133 = DY_SDK_CALL(objc_opt_isKindOfClass, r131, r132);
    if (!(r133 & 1)) goto label_0x1db19c;
    r134 = [(id)r131 length];
    if (!r134) goto label_0x1db19c;
    r135 = [@"" length];
    if (r135) goto label_0x1db208;
    if ((0 + 1) < r104) goto label_0x1daf1c;
    r136 = [@[@"animateURL", @"originURL", @"staticURL", @"displayURL", @"thumbnailURL", @"giphyURL", @"imageURL", @"urlModel", @"url", @"remoteURL", @"animateUrl", @"staticUrl"] countByEnumeratingWithState:&local_0x200 objects:&local_0x700 count:16];
    if (r136) goto label_0x1daf18;
    goto label_0x1db20c;
    goto label_0x1db200;

label_0x1db200: ;
    r137 = [(id)r106 length];
    if (!r137) goto label_0x1db230;

label_0x1db214: ;
    if ((0 + 1) < r75) goto label_0x1dac10;
    goto label_0x1db374;
    r138 = [@[@"originURLList", @"URLList", @"urlList", @"animateURLList", @"staticURLList"] countByEnumeratingWithState:&local_0x140 objects:&local_0x580 count:16];
    if (!r138) goto label_0x1db214;

label_0x1db254: ;

label_0x1db258: ;
    if ((*v8) == (*r75)) goto label_0x1db270;
    r139 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"animateURLList", @"staticURLList"]);

label_0x1db270: ;
    r140 = hook_or_fn_0x1da0c4(v8[0], v8[0]);
    r141 = [NSArray class];
    r142 = DY_SDK_CALL(objc_opt_isKindOfClass, r140, r141);
    if (!(r142 & 1)) goto label_0x1db320;
    r143 = [(id)r140 countByEnumeratingWithState:&local_0x100 objects:&local_0x500 count:16];
    if (!r143) goto label_0x1db318;

label_0x1db2c0: ;

label_0x1db2c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1db2d4;
    r144 = DY_SDK_CALL(objc_enumerationMutation, r140);

label_0x1db2d4: ;
    r145 = [NSString class];
    r146 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r145);
    if (!(r146 & 1)) goto label_0x1db2fc;
    r147 = [v8[0] hasPrefix:@"http"];
    if (r147) goto label_0x1db328;
    if ((0 + 1) < r143) goto label_0x1db2c4;
    r148 = [(id)r140 countByEnumeratingWithState:&local_0x100 objects:&local_0x500 count:16];
    if (r148) goto label_0x1db2c0;

label_0x1db318: ;
    goto label_0x1db330;

label_0x1db320: ;
    goto label_0x1db338;
    r149 = [(id)r106 length];
    if (!(r149 == 0)) goto label_0x1db214;
    if ((0 + 1) < r138) goto label_0x1db258;
    r150 = [@[@"originURLList", @"URLList", @"urlList", @"animateURLList", @"staticURLList"] countByEnumeratingWithState:&local_0x140 objects:&local_0x580 count:16];
    if (r150) goto label_0x1db254;
    goto label_0x1db214;

label_0x1db374: ;
    r151 = [(id)r74 countByEnumeratingWithState:&local_0x300 objects:&local_0x900 count:16];
    if (r151) goto label_0x1dac0c;
    goto label_0x1db3b0;

label_0x1db390: ;
    r152 = [@"" length];
    if (!r152) goto label_0x1db86c;
    r153 = [NSFileManager defaultManager];
    r154 = [(id)r153 fileExistsAtPath:v2];
    if (!(r154 & 1)) goto label_0x1db86c;
    r155 = [NSUUID UUID];
    r156 = [(id)r155 UUIDString];
    r157 = [(id)r156 lowercaseString];
    r158 = DY_SDK_CALL(NSTemporaryDirectory, r155);
    r159 = [NSString stringWithFormat:@"%@.mpeg"];
    r160 = [(id)r158 stringByAppendingPathComponent:r159];
    r161 = [NSFileManager defaultManager];
    r162 = [(id)r161 removeItemAtPath:r160 error:0];
    r163 = [NSFileManager defaultManager];
    r164 = [(id)r163 copyItemAtPath:r160 toPath:r160 error:0];
    r165 = [NSString stringWithFormat:@"douyin-user-audio-file/%@.mpeg"];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMFileUploaderContext")) goto label_0x1db85c;
    r166 = DY_SDK_CALL(NSSelectorFromString, @"uploadAttachmentWithContext:", @"douyin-user-audio-file/%@.mpeg", r160);
    r167 = [@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"] countByEnumeratingWithState:&local_0x3b0 objects:(v29 - 0xf0) count:16];
    if (!r167) goto label_0x1db85c;

label_0x1db6d8: ;

label_0x1db6e0: ;
    if ((*v8) == g_data_0x1dcac0) goto label_0x1db6f8;
    r168 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"]);

label_0x1db6f8: ;
    r169 = hook_or_fn_0x1dcc90(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r169) goto label_0x1db830;
    r170 = DY_SDK_CALL(objc_opt_respondsToSelector, r169, r166);
    if (!(r170 & 1)) goto label_0x1db830;
    r171 = [DY_SDK_CALL(NSClassFromString, @"AWEIMFileUploaderContext") new];
    r172 = hook_or_fn_0x1dcd50(r171, @"setUseFileStream:", @"useFileStream", kCFBooleanTrue);
    r173 = hook_or_fn_0x1dcd50(r171, @"setFilePath:", @"filePath", ((r164 != 0) ? r160 : @selector(iconOnlyMode)));
    r174 = hook_or_fn_0x1dcd50(r171, @"setFileType:", @"fileType", @(9007199261256542));
    r175 = hook_or_fn_0x1dcd50(r171, @"setFileID:", @"fileID", r165);
    r176 = hook_or_fn_0x1dcd50(r171, @"setProgressBlock:", @"progressBlock", __global_block_0x1dd4e0);
    r177 = hook_or_fn_0x1dcd50(r171, @"setCompletionBlock:", @"completionBlock", &local_0x348);
    r178 = objc_msgSend(r169, r166, r171);
    goto label_0x1db8a4;
    goto label_0x1db820;
    r179 = __Block_object_dispose(&local_0x380, 8, r171, &local_0x348);

label_0x1db820: ;
    if (r166 != 1) goto label_0x1db9c4;
    r180 = DY_SDK_CALL(objc_begin_catch, r178);
    r181 = DY_SDK_CALL(objc_end_catch, r180);
    if ((0 + 1) < v0) goto label_0x1db6e0;
    r182 = [@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"] countByEnumeratingWithState:&local_0x3b0 objects:(v29 - 0xf0) count:16];
    if (r182) goto label_0x1db6d8;

label_0x1db85c: ;
    r183 = (&local_0x3f8[0x10])(&local_0x3f8);
    goto label_0x1db8d0;

label_0x1db86c: ;
    r184 = [NSError errorWithDomain:@"DIProChatVoice" code:-1 userInfo:0];
    return (TKKSChatBackingState)(&local_0xa0, 0, 0, r184);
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
    r1 = [DIProVoiceHubVC new];
    r2 = [(id)r1 setInitialTab:0];
    r3 = [(id)r1 setPackListOnlySheet:1];
    r4 = [(id)v20 length];
    r5 = [(id)r1 setCustomSheetTitle:((r4 == 0) ? @"语音包列表" : v20)];
    r6 = [(id)r1 setOnPickAudioPath:&local_0x0];
    r7 = [[UINavigationController alloc] initWithRootViewController:r1];
    r8 = [(id)r7 setNavigationBarHidden:1];
    r9 = [(id)r7 setModalPresentationStyle:1];
    r10 = hook_or_fn_0x038560(r9, 15, 0, 0);
    if (!r10) goto label_0x1dbb08;
    r11 = [(id)r7 sheetPresentationController];
    if (!r11) goto label_0x1dbb04;
    r12 = [UISheetPresentationControllerDetent mediumDetent];
    r13 = [UISheetPresentationControllerDetent largeDetent];
    r14 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r15 = [(id)r11 setDetents:r14];
    r16 = [(id)r11 setPrefersGrabberVisible:1];
    r17 = [(id)r11 setPreferredCornerRadius:1];

label_0x1dbb08: ;
    r18 = [arg0[0x20] presentViewController:r7 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1dbb70;
    return v21;

label_0x1dbb3c: ;
    if (!v0[0x30]) goto label_0x1dbb2c;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1dbb70;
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
    r1 = [(id)arg1 length];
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
    r1 = [@[@"conversationID", @"conversationId", @"conId", @"sessionID", @"sessionId"] countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x1dbc68;

label_0x1dbc0c: ;

label_0x1dbc10: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1dbc20;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationID", @"conversationId", @"conId", @"sessionID", @"sessionId"]);

label_0x1dbc20: ;
    r3 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x1dbc4c;
    r6 = [(id)r3 length];
    if (r6) goto label_0x1dbf88;
    if ((0 + 1) < r1) goto label_0x1dbc10;
    r7 = [@[@"conversationID", @"conversationId", @"conId", @"sessionID", @"sessionId"] countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (r7) goto label_0x1dbc0c;
    r8 = [@[@"conversation", @"context", @"viewModel", @"messageBaseViewController", @"parentViewController", @"delegate"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (!r8) goto label_0x1dbd60;

label_0x1dbc90: ;

label_0x1dbc94: ;
    if ((*v8) == (*v8)) goto label_0x1dbcac;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversation", @"context", @"viewModel", @"messageBaseViewController", @"parentViewController", @"delegate"]);

label_0x1dbcac: ;
    r10 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    if (r10 == 0) goto label_0x1dbd3c;
    r11 = [@[@"conversationID", @"conversationId", @"identifier", @"conId"] countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (!r11) goto label_0x1dbd3c;

label_0x1dbce4: ;
    if ((*v8) == (*v8)) goto label_0x1dbcf4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationID", @"conversationId", @"identifier", @"conId"]);

label_0x1dbcf4: ;
    r13 = hook_or_fn_0x1da0c4(r10, v8[0]);
    r14 = [NSString class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x1dbd20;
    r16 = [(id)r13 length];
    if (r16) goto label_0x1dbf84;
    if ((0 + 1) < r11) goto label_0x1dbce8;
    r17 = [@[@"conversationID", @"conversationId", @"identifier", @"conId"] countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (r17) goto label_0x1dbce4;
    if ((0 + 1) < r8) goto label_0x1dbc94;
    r18 = [@[@"conversation", @"context", @"viewModel", @"messageBaseViewController", @"parentViewController", @"delegate"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (r18) goto label_0x1dbc90;

label_0x1dbd60: ;
    r19 = [UIResponder class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r19);
    if (!(r20 & 1)) goto label_0x1dbf78;
    r21 = [(id)arg0 nextResponder];
    if (!r21) goto label_0x1dbf70;

label_0x1dbda0: ;
    if (0 hi 15) goto label_0x1dbf70;
    r22 = [UIViewController class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x1dbf50;
    r24 = [(id)r21 class];
    r25 = DY_SDK_CALL(NSStringFromClass, r24, r22);
    r26 = [(id)r25 containsString:@"IMMessage"];
    if ((r26 & 1)) goto label_0x1dbdfc;
    r27 = [(id)r25 containsString:@"IMInput"];
    if ((r27 & 1)) goto label_0x1dbdfc;
    r28 = [(id)r25 containsString:@"Chat"];
    if (!(r28 & 1)) goto label_0x1dbf4c;

label_0x1dbdfc: ;
    r29 = [@[@"conversationID", @"conversationId"] countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (!r29) goto label_0x1dbe70;

label_0x1dbe18: ;
    if ((*v8) == (*v8)) goto label_0x1dbe28;
    r30 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationID", @"conversationId"]);

label_0x1dbe28: ;
    r31 = hook_or_fn_0x1da0c4(r21, v8[0]);
    r32 = [NSString class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r32);
    if (!(r33 & 1)) goto label_0x1dbe54;
    r34 = [(id)r31 length];
    if (r34) goto label_0x1dbf80;
    if ((0 + 1) < r29) goto label_0x1dbe1c;
    r35 = [@[@"conversationID", @"conversationId"] countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (r35) goto label_0x1dbe18;

label_0x1dbe70: ;
    r36 = hook_or_fn_0x1da0c4(r21, @"conversation");
    r37 = [@[@"conversationID", @"conversationId", @"identifier"] countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (!r37) goto label_0x1dbf34;

label_0x1dbeac: ;
    if ((*v8) == (*v8)) goto label_0x1dbec4;
    r38 = DY_SDK_CALL(objc_enumerationMutation, @[@"conversationID", @"conversationId", @"identifier"]);
    r39 = hook_or_fn_0x1da0c4(r36, (*v8)[0]);
    r40 = [NSString class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x1dbef4;
    r42 = [(id)r39 length];
    if (r42) goto label_0x1dbf20;
    if ((0 + 1) < r37) goto label_0x1dbeb0;
    r43 = [@[@"conversationID", @"conversationId", @"identifier"] countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (r43) goto label_0x1dbeac;
    goto label_0x1dbf28;

label_0x1dbf20: ;

label_0x1dbf28: ;
    goto label_0x1dbf38;

label_0x1dbf34: ;
    if (!1) goto label_0x1dbfa4;
    goto label_0x1dbf50;

label_0x1dbf50: ;
    r44 = [(id)r21 nextResponder];
    if (r44) goto label_0x1dbda0;

label_0x1dbf70: ;
    goto label_0x1dbf84;

label_0x1dbf78: ;
    goto label_0x1dbf88;
    if ((*stack_chk_guard) != v8) goto label_0x1dbfac;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1dbff4;
    if (!arg3) goto label_0x1dc000;

label_0x1dbfe8: ;
    goto label_0x1dc07c;
    r2 = [(id)arg2 length];
    if (arg3) goto label_0x1dbfe8;
    if (!r2) goto label_0x1dbfe8;

label_0x1dc000: ;
    if (!DY_SDK_CALL(NSClassFromString, @"IESIMSendMessageModel")) goto label_0x1dc074;
    if (!DY_SDK_CALL(NSClassFromString, @"IESIMMessageSender")) goto label_0x1dc074;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"initWithConversationId:");
    r4 = [DY_SDK_CALL(NSClassFromString, @"IESIMSendMessageModel") instancesRespondToSelector:r3];
    if (!r4) goto label_0x1dc084;
    r5 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"IESIMSendMessageModel") alloc], r3, arg0[0x20]);
    if (r5) goto label_0x1dc090;

label_0x1dc064: ;
    r6 = hook_or_fn_0x1f7510(@"无法创建原生语音表情消息");
    goto label_0x1dc61c;

label_0x1dc074: ;

label_0x1dc07c: ;
    r7 = hook_or_fn_0x1f7510();
    goto label_0x1dc620;
    r8 = [(id)r5 new];
    if (!r8) goto label_0x1dc064;

label_0x1dc090: ;
    r9 = [arg0[0x28] length];
    if (!r9) goto label_0x1dc0bc;
    r10 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    goto label_0x1dc0c4;

label_0x1dc0bc: ;

label_0x1dc0c4: ;
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x88) count:2];
    r12 = [arg0[0x38] pathExtension];
    r13 = [(id)r12 uppercaseString];
    r14 = [(id)r13 isEqualToString:@"MP3"];
    r15 = [NSNumber numberWithInteger:arg0[0x48]];
    r16 = [NSNumber numberWithInteger:arg0[0x50]];
    r17 = [NSNumber numberWithInteger:arg0[0x58]];
    r18 = [NSDictionary dictionaryWithObjects:&local_0x248 forKeys:&local_0xf8 count:42];
    r19 = [(id)r18 mutableCopy];
    r20 = [(id)arg2 length];
    if (!r20) goto label_0x1dc4b0;
    r21 = [(id)r19 setObject:arg2 forKeyedSubscript:@"resource_id"];

label_0x1dc4b0: ;
    r22 = DY_SDK_CALL(NSSelectorFromString, @"setMessageType:");
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r22);
    if (!(r23 & 1)) goto label_0x1dc4d0;
    r24 = objc_msgSend(r8, r22, 5);

label_0x1dc4d0: ;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"setMessageContentDict:");
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r25);
    if (!(r26 & 1)) goto label_0x1dc4f0;
    r27 = objc_msgSend(r8, r25, r19);

label_0x1dc4f0: ;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"setLocalExt:");
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r28);
    if (!(r29 & 1)) goto label_0x1dc514;
    r30 = objc_msgSend(r8, r28, @{@"kAWEIMAudioEmojiAutoPlayLocalFlag": @"1"});
    r31 = [@[@"sharedInstance", @"sharedSender", @"defaultSender"] countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r31) goto label_0x1dc594;

label_0x1dc53c: ;
    if ((*v8) == (*v8)) goto label_0x1dc54c;
    r32 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedInstance", @"sharedSender", @"defaultSender"]);

label_0x1dc54c: ;
    r33 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r34 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"IESIMMessageSender"), r33);
    if (!(r34 & 1)) goto label_0x1dc57c;
    r35 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"IESIMMessageSender"), r33, v2);
    if (r35) goto label_0x1dc59c;
    if ((0 + 1) < r31) goto label_0x1dc540;
    r36 = [@[@"sharedInstance", @"sharedSender", @"defaultSender"] countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r36) goto label_0x1dc53c;
    r37 = [DY_SDK_CALL(NSClassFromString, @"IESIMMessageSender") new];

label_0x1dc59c: ;
    r38 = DY_SDK_CALL(NSSelectorFromString, @"asyncSendMessage:completion:");
    r39 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:");
    r40 = DY_SDK_CALL(objc_opt_respondsToSelector, r37, r38);
    if (!(r40 & 1)) goto label_0x1dc5dc;
    r41 = objc_msgSend(r37, r38, r8);
    goto label_0x1dc604;
    r42 = DY_SDK_CALL(objc_opt_respondsToSelector, r37, r39, r8, __global_block_0x1dd7c4);
    if (!(r42 & 1)) goto label_0x1dc5f8;
    r43 = objc_msgSend(r37, r39, r8);
    goto label_0x1dc600;

label_0x1dc5f8: ;

label_0x1dc600: ;
    r44 = hook_or_fn_0x1f7510();
    if ((*stack_chk_guard) != v8) goto label_0x1dc640;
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
    r45 = DY_SDK_CALL(objc_begin_catch, v0);
    r46 = hook_or_fn_0x1f7510(@"原生语音表情发送失败");
    r47 = DY_SDK_CALL(objc_end_catch, r45);
    goto label_0x1dc620;
    r48 = DY_SDK_CALL(objc_end_catch, r47);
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
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 removeItemAtPath:arg0[0x20] error:0];
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg0[0x20], 0);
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
    r1 = hook_or_fn_0x1dcc90(DY_SDK_CALL(NSClassFromString, @"AWECommentAudioUploadManager"), v30, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentAudioUploadManager")) goto label_0x1dc7c4;
    if (r1) goto label_0x1dc7c4;
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWECommentAudioUploadManager") new];

label_0x1dc7c4: ;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"uploadAudioWithFilePath:completion:");
    if (!r2) goto label_0x1dc858;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3);
    if (!(r4 & 1)) goto label_0x1dc858;
    r5 = objc_msgSend(r2, r3, arg0[0x20]);
    goto label_0x1dc890;
    if (r3 != 1) goto label_0x1dc8b8;
    r6 = DY_SDK_CALL(objc_begin_catch, r2, r3, arg0[0x20], &local_0x0);
    r7 = DY_SDK_CALL(objc_end_catch, r6, r3, arg0[0x20], &local_0x0);

label_0x1dc858: ;
    r8 = [NSError errorWithDomain:@"DIProChatVoice" code:-2 userInfo:0];
    return (r2[0x28][0x10])(r2[0x28], 0, 0, r8);
    return r2;
    if (0 != 1) goto label_0x1dc8b8;
    r9 = DY_SDK_CALL(objc_begin_catch, r2, 0, 0, r8);
    r10 = DY_SDK_CALL(objc_end_catch, r9, 0, 0, r8);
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
    r1 = [@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"] countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (!r1) goto label_0x1dca74;

label_0x1dc904: ;

label_0x1dc908: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1dc920;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"]);
    r3 = hook_or_fn_0x1dcc90(DY_SDK_CALL(NSClassFromString, (*v8)[0]));
    if (!r3) goto label_0x1dca54;
    r4 = [@[@"uploadAudioFileWithPath:completion:", @"uploadAudioFile:completion:", @"uploadAudioFileWithURL:completion:"] countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r4) goto label_0x1dca50;

label_0x1dc960: ;
    if ((*v8) == (*(*v8))) goto label_0x1dc97c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"uploadAudioFileWithPath:completion:", @"uploadAudioFile:completion:", @"uploadAudioFileWithURL:completion:"]);

label_0x1dc97c: ;
    r6 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r6);
    if (!(r7 & 1)) goto label_0x1dca30;
    r8 = [v8[0] containsString:@"URL"];
    if (!r8) goto label_0x1dc9c4;
    r9 = [NSURL fileURLWithPath:arg0[0x20]];
    goto label_0x1dc9cc;

label_0x1dc9c4: ;
    r10 = objc_msgSend(r3, r6, arg0[0x20]);
    goto label_0x1dca84;
    goto label_0x1dca20;

label_0x1dca20: ;
    if (w1 != 1) goto label_0x1dcabc;
    r11 = DY_SDK_CALL(objc_begin_catch);
    r12 = DY_SDK_CALL(objc_end_catch, r11);
    if ((0 + 1) < r4) goto label_0x1dc964;
    r13 = [@[@"uploadAudioFileWithPath:completion:", @"uploadAudioFile:completion:", @"uploadAudioFileWithURL:completion:"] countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r13) goto label_0x1dc960;
    if ((0 + 1) < r1) goto label_0x1dc908;
    r14 = [@[@"AWEIMMessageAttachmentUploadOptManager", @"AWEIMMessageAttachmentUploadManager"] countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (r14) goto label_0x1dc904;

label_0x1dca74: ;
    r15 = (arg0[0x30][0x10])(arg0[0x30]);
    goto label_0x1dcaa4;
    if ((*stack_chk_guard) != arg0[0x30][0x10]) goto label_0x1dcab8;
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMUploadFileController")) goto label_0x1dcc4c;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMFileUploaderContext")) goto label_0x1dcc4c;
    r1 = [DY_SDK_CALL(NSClassFromString, @"AWEIMFileUploaderContext") new];
    r2 = hook_or_fn_0x1dcd50(r1, @"setUseFileStream:", @"useFileStream", kCFBooleanTrue);
    r3 = hook_or_fn_0x1dcd50(r1, @"setFilePath:", @"filePath", arg0[0x20]);
    r4 = hook_or_fn_0x1dcd50(r1, @"setFileType:", @"fileType", @(9007199261256542));
    r5 = hook_or_fn_0x1dcd50(r1, @"setFileID:", @"fileID", arg0[0x28]);
    r6 = hook_or_fn_0x1dcd50(r1, @"setUploadURL:", @"uploadURL", @"https://aweme.snssdk.com/aweme/v1/upload/file/");
    r7 = hook_or_fn_0x1dcd50(r1, @"setHeaders:", @"headers", @{@"x-tt-request-tag": @"t=1;n=0"});
    r8 = hook_or_fn_0x1dcd50(r1, @"setProgressBlock:", @"progressBlock", __global_block_0x1dd5dc);
    r9 = [DY_SDK_CALL(NSClassFromString, @"AWEIMUploadFileController") new];
    r10 = hook_or_fn_0x1dcd50(r1, @"setCompletionBlock:", @"completionBlock", &local_0x8);
    r11 = DY_SDK_CALL(NSSelectorFromString, @"uploadWithContext:", @"setCompletionBlock:", @"completionBlock", &local_0x8);
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r11, @"completionBlock", &local_0x8);
    if (!(r12 & 1)) goto label_0x1dcc2c;
    r13 = DY_SDK_CALL(objc_setAssociatedObject, r9, "di_keep_ctx", r1, 1);
    r14 = objc_msgSend(r9, r11, r1);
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
    r17 = DY_SDK_CALL(objc_begin_catch, r16);
    r18 = DY_SDK_CALL(objc_end_catch, r17);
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
    r1 = [@[@"sharedInstance", @"sharedManager", @"defaultManager", @"sharedUploader"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1dcd34;

label_0x1dccd4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1dcce4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedInstance", @"sharedManager", @"defaultManager", @"sharedUploader"]);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x1dcd08;
    r5 = objc_msgSend(arg0, r3, v2);
    if (r5) goto label_0x1dcd38;
    if ((0 + 1) < r1) goto label_0x1dccd8;
    goto label_0x1dcd28;
    if (r3 != 1) goto label_0x1dcd4c;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, r3);
    r7 = DY_SDK_CALL(objc_end_catch, r6, r3);
    goto label_0x1dcd08;
    r8 = [@[@"sharedInstance", @"sharedManager", @"defaultManager", @"sharedUploader"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x1dccd4;

label_0x1dcd34: ;
    if ((*stack_chk_guard) != v8) goto label_0x1dcd48;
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
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1dcd90;
    r3 = [(id)arg0 setValue:arg3 forKey:arg2];
    return arg0;
    if (r1 != 1) goto label_0x1dcdbc;
    r4 = DY_SDK_CALL(objc_begin_catch, arg0, r1, arg3, arg2);
    r5 = DY_SDK_CALL(objc_end_catch, r4, r1, arg3, arg2);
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
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x1dce48;
    r3 = [(id)arg1 length];
    if (r3) goto label_0x1dce20;
    r4 = [arg0[0x30][0x8][0x28] length];
    if (!r4) goto label_0x1dce90;

label_0x1dce20: ;
    r5 = (arg0[0x20][0x10])(arg0[0x20], arg1, arg0[0x30][0x8][0x28], 0);
    return arg2;
    r6 = [arg0[0x30][0x8][0x28] length];
    if (!arg2) goto label_0x1dce10;
    if (r6) goto label_0x1dce10;
    r7 = [NSError class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r7, arg0[0x30][0x8][0x28], 0);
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1dcef4;
    r3 = [(id)arg0 hasPrefix:@"http"];
    if (!(r3 & 1)) goto label_0x1dcf38;
    goto label_0x1dcf54;
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, @"http", v30);
    if (!(r5 & 1)) goto label_0x1dcf64;
    r6 = [(id)arg0 objectForKeyedSubscript:@"url"];
    if (!r6) goto label_0x1dd020;
    goto label_0x1dd254;
    r7 = [(id)arg0 length];
    if (r7 < 6) goto label_0x1dd498;
    goto label_0x1dd498;

label_0x1dcf64: ;
    r8 = [@[@"resourceURL", @"url", @"voiceURL", @"audioURL", @"remoteURL"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x1dd078;

label_0x1dcf94: ;
    if ((*v8) == (*v8)) goto label_0x1dcfa4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"resourceURL", @"url", @"voiceURL", @"audioURL", @"remoteURL"]);

label_0x1dcfa4: ;
    r10 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x1dcfd4;
    r13 = [(id)r10 length];
    if (r13) goto label_0x1dd050;

label_0x1dcfd4: ;
    r14 = [NSURL class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r14);
    if (!(r15 & 1)) goto label_0x1dd000;
    r16 = [(id)r10 absoluteString];
    r17 = [(id)r16 length];
    if (r17) goto label_0x1dd05c;
    if ((0 + 1) < r8) goto label_0x1dcf98;
    r18 = [@[@"resourceURL", @"url", @"voiceURL", @"audioURL", @"remoteURL"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r18) goto label_0x1dcf94;
    goto label_0x1dd078;

label_0x1dd020: ;
    r19 = [(id)arg0 objectForKeyedSubscript:@"resourceURL"];
    if (!r19) goto label_0x1dd1d0;
    goto label_0x1dd250;
    goto label_0x1dd070;

label_0x1dd05c: ;
    r20 = [(id)r19 absoluteString];
    if (r20) goto label_0x1dd138;
    r21 = [@[@"urls", @"urlList", @"originURLList"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r21) goto label_0x1dd12c;

label_0x1dd0a0: ;
    if ((*v8) == (*v8)) goto label_0x1dd0b0;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"urls", @"urlList", @"originURLList"]);

label_0x1dd0b0: ;
    r23 = hook_or_fn_0x1da0c4(arg0, v8[0]);
    r24 = [NSArray class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x1dd110;
    r26 = [(id)r23 count];
    if (!r26) goto label_0x1dd110;
    r27 = [(id)r23 firstObject];
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x1dd10c;
    r30 = [(id)r27 length];
    if (r30) goto label_0x1dd134;
    if ((0 + 1) < r21) goto label_0x1dd0a4;
    r31 = [@[@"urls", @"urlList", @"originURLList"] countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r31) goto label_0x1dd0a0;

label_0x1dd12c: ;
    goto label_0x1dd138;
    r32 = [@[@"fileID", @"fileId", @"uri", @"oid", @"skey", @"vid", @"resourceID"] countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r32) goto label_0x1dd1c0;

label_0x1dd160: ;
    if ((*v8) == (*v8)) goto label_0x1dd170;
    r33 = DY_SDK_CALL(objc_enumerationMutation, @[@"fileID", @"fileId", @"uri", @"oid", @"skey", @"vid", @"resourceID"]);
    r34 = hook_or_fn_0x1da0c4(arg0, (*v8)[0]);
    r35 = [NSString class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35);
    if (!(r36 & 1)) goto label_0x1dd19c;
    r37 = [(id)r34 length];
    if (r37) goto label_0x1dd1c8;
    if ((0 + 1) < r32) goto label_0x1dd164;
    r38 = [@[@"fileID", @"fileId", @"uri", @"oid", @"skey", @"vid", @"resourceID"] countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r38) goto label_0x1dd160;
    goto label_0x1dd1c8;

label_0x1dd1c0: ;

label_0x1dd1c8: ;
    goto label_0x1dd49c;

label_0x1dd1d0: ;
    r39 = [(id)arg0 objectForKeyedSubscript:@"voice_url"];
    if (!r39) goto label_0x1dd200;
    goto label_0x1dd24c;

label_0x1dd200: ;
    r40 = [(id)arg0 objectForKeyedSubscript:@"audioURL"];
    if (!r40) goto label_0x1dd22c;
    goto label_0x1dd248;

label_0x1dd22c: ;
    r41 = [(id)arg0 objectForKeyedSubscript:@"remoteURL"];
    r42 = [NSString class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r42, @"remoteURL");
    if (!(r43 & 1)) goto label_0x1dd278;
    r44 = [(id)r41 length];
    if (!r44) goto label_0x1dd278;
    if (r41) goto label_0x1dd350;

label_0x1dd278: ;
    r45 = [(id)arg0 objectForKeyedSubscript:@"url_list"];
    if (!r45) goto label_0x1dd2a4;
    goto label_0x1dd2f0;

label_0x1dd2a4: ;
    r46 = [(id)arg0 objectForKeyedSubscript:@"urlList"];
    if (!r46) goto label_0x1dd2d0;
    goto label_0x1dd2ec;

label_0x1dd2d0: ;
    r47 = [(id)arg0 objectForKeyedSubscript:@"urls"];
    r48 = [NSArray class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r48, @"urls");
    if (!(r49 & 1)) goto label_0x1dd348;
    r50 = [(id)r47 count];
    if (!r50) goto label_0x1dd348;
    r51 = [(id)r47 firstObject];
    r52 = [NSString class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r52, @"urls");
    if (!(r53 & 1)) goto label_0x1dd348;
    r54 = [(id)r47 firstObject];
    goto label_0x1dd34c;

label_0x1dd348: ;

label_0x1dd350: ;
    r55 = [(id)arg0 objectForKeyedSubscript:@"fileID"];
    if (!r55) goto label_0x1dd37c;
    goto label_0x1dd464;

label_0x1dd37c: ;
    r56 = [(id)arg0 objectForKeyedSubscript:@"file_id"];
    if (!r56) goto label_0x1dd3a8;
    goto label_0x1dd460;

label_0x1dd3a8: ;
    r57 = [(id)arg0 objectForKeyedSubscript:@"uri"];
    if (!r57) goto label_0x1dd3d8;
    goto label_0x1dd458;

label_0x1dd3d8: ;
    r58 = [(id)arg0 objectForKeyedSubscript:@"oid"];
    if (!r58) goto label_0x1dd400;
    goto label_0x1dd454;

label_0x1dd400: ;
    r59 = [(id)arg0 objectForKeyedSubscript:@"vid"];
    if (!r59) goto label_0x1dd42c;
    goto label_0x1dd44c;

label_0x1dd42c: ;
    r60 = [(id)arg0 objectForKeyedSubscript:@"resource_id"];

label_0x1dd44c: ;

label_0x1dd454: ;
    r61 = [NSString class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, r60, r61);
    if (!(r62 & 1)) goto label_0x1dd488;
    r63 = [(id)r60 length];
    if (!r63) goto label_0x1dd488;
    goto label_0x1dd48c;

label_0x1dd488: ;
    r64 = [0 length];
    if (!r64) goto label_0x1dd4ac;
    g_data_0x7f9bf0 = 0;
    r65 = [0 length];
    if (!r65) goto label_0x1dd4bc;
    g_data_0x878000 = 0;
    if ((*stack_chk_guard) != v8) goto label_0x1dd4dc;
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
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x1dd588;
    r3 = [(id)arg1 length];
    if (r3) goto label_0x1dd560;
    r4 = [arg0[0x30][0x8][0x28] length];
    if (!r4) goto label_0x1dd5d0;

label_0x1dd560: ;
    r5 = (arg0[0x20][0x10])(arg0[0x20], arg1, arg0[0x30][0x8][0x28], 0);
    return arg2;
    r6 = [arg0[0x30][0x8][0x28] length];
    if (!arg2) goto label_0x1dd550;
    if (r6) goto label_0x1dd550;
    r7 = [NSError class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r7, arg0[0x30][0x8][0x28], 0);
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
    r2 = [(id)v19 length];
    if (r2) goto label_0x1dd654;
    r3 = [(id)v21 length];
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
    r2 = [(id)v21 length];
    if (!r2) goto label_0x1dd70c;

label_0x1dd6c0: ;
    r3 = [NSError class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3);
    r5 = [(id)v21 length];
    if (r5) goto label_0x1dd6e0;
    r6 = [(id)arg1 length];
    if (!r6) goto label_0x1dd758;

label_0x1dd6e0: ;
    r7 = (arg0[0x28][0x10])(arg0[0x28], v21, arg1, 0);
    return arg2;
    r8 = [(id)arg1 length];
    if (!arg2) goto label_0x1dd6c0;
    if (r8) goto label_0x1dd6c0;
    r9 = [NSError class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r9, arg1, 0);
    if ((r10 & 1)) goto label_0x1dd6c0;
    r11 = hook_or_fn_0x1dce9c(arg2, &local_0x8, &local_0x0, 0);
    goto label_0x1dd6c0;

label_0x1dd758: ;
    if (((cond != 0) ? arg2 : 0)) goto label_0x1dd788;
    r12 = [NSError errorWithDomain:@"DIProChatVoice" code:-4 userInfo:0];
    r13 = (arg0[0x28][0x10])(arg0[0x28], 0, 0, r12);
    if (((cond != 0) ? arg2 : 0)) goto label_0x1dd6f4;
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
    return hook_or_fn_0x1f7510(((arg2 == 0) ? @"语音表情包已发送" : @"语音表情包发送失败"), arg1, arg2, arg3);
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
    r1 = [(id)arg2 CGColor];
    r2 = DY_SDK_CALL(CGColorGetAlpha, r1, arg1, arg2, arg3);
    if (d0 < 0.99) goto label_0x1dd9f0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be1e, arg2, arg3);
    if (!r3) goto label_0x1dd9f0;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be1e, arg2, 1);
    r5 = [UIColor clearColor];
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
    *0x88db50 = /* weak */ arg0;
    r2 = hook_or_fn_0x020734(arg0, arg0, arg2, v30);
    if (!r2) goto label_0x1ddbd4;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be1f, arg2, v30);
    if (r3) goto label_0x1ddbd4;
    r4 = [(id)arg0 viewIfLoaded];
    r5 = [(id)r4 superview];
    r6 = [(id)r5 superview];
    r7 = [(id)arg0 navigationController];
    r8 = [(id)r7 viewControllers];
    r9 = [(id)r8 indexOfObject:arg0];
    if (!r9) goto label_0x1ddaec;
    if (r9 == 9223372036854775807) goto label_0x1ddaec;
    r10 = [(id)r8 objectAtIndexedSubscript:(r9 - 1)];
    if (!r9) goto label_0x1ddb00;
    if (r9 == 9223372036854775807) goto label_0x1ddb00;
    r11 = [(id)r10 viewIfLoaded];
    if (!r6) goto label_0x1ddbc4;
    if (!r11) goto label_0x1ddbc4;
    r12 = [(id)r11 superview];
    if (r12) goto label_0x1ddbc4;
    r13 = [(id)r6 insertSubview:r11 belowSubview:r5];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be1f, r11, 1);
    r15 = [(id)r4 backgroundColor];
    if (r15) goto label_0x1ddb78;
    r16 = [NSNull null];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88be1e, r16, 1);
    if (r15) goto label_0x1ddb90;
    r18 = [UIColor clearColor];
    r19 = [(id)r4 setBackgroundColor:r18];
    r20 = [(id)r4 setOpaque:0];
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
    *0x88db50 = /* weak */ 0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be1f, arg2, v30);
    if (!r1) goto label_0x1ddce0;
    r2 = [(id)arg0 viewIfLoaded];
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, 0x88be1d, arg2, v30);
    if (!r3) goto label_0x1ddccc;
    r4 = [NSNull null];
    r5 = [(id)r2 setBackgroundColor:((r3 == r4) ? 0 : r3)];
    if (r3 == r4) goto label_0x1ddcb0;
    r6 = [(id)r3 CGColor];
    r7 = DY_SDK_CALL(CGColorGetAlpha, r6, 0x88be1d, ((r3 == r4) ? 0 : r3), v30);
    goto label_0x1ddcb4;

label_0x1ddcb0: ;

label_0x1ddcb4: ;
    r8 = [(id)r2 setOpaque:v2];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, r2, 0x88be1e, 0, 1);
    r10 = [(id)r1 removeFromSuperview];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be1f, 0, 1);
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
    r4 = [(id)arg0 parentViewController];
    if (g_data_0x88dbc0) goto label_0x1dddb0;
    g_data_0x88dbc0 = DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge");
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);
    if (!(r5 & 1)) goto label_0x1ddde8;
    *&local_0x28 = /* weak */ r4;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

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
    return (*0x88db50 != 0);
}

// [0x1dde60..0x1ddf04]
DYVal hook_or_fn_0x1dde60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x1ddef8;
    r1 = hook_or_fn_0x1dde38(*(arg0 + 0x20), arg1, arg2, arg3);
    if (!r1) goto label_0x1ddef8;
    r2 = [(id)*(arg0 + 0x20) isPlaying];
    if ((r2 & 1)) goto label_0x1ddef8;
    g_data_0x88baa0 = (g_data_0x88baa0 + 1);
    r3 = [(id)*(arg0 + 0x20) shouldPreventPlay];
    r4 = [(id)*(arg0 + 0x20) videoShouldPlay];
    r5 = [(id)*(arg0 + 0x20) play];
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return *(arg0 + 0x20);

label_0x1ddef8: ;
    return (DYVal)DYVal();
}

// [0x1ddf04..0x1ddf98] // Refs: NSString
DYVal hook_or_fn_0x1ddf04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) isPlaying];
    r2 = [NSString stringWithFormat:@"shouldPreventPlay=%@ videoShouldPlay=%@ play 后 isPlaying=%@"];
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
    r1 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];

label_0x1de1f4: ;
    return v0;
}

// [0x1de1fc..0x1de200]
DYVal hook_or_fn_0x1de1fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setAlpha:0.0];
}

// [0x1de200..0x1de204]
DYVal hook_or_fn_0x1de200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x1de204..0x1de3b4] // Refs: NSDate, NSDateFormatter, NSFileManager, NSString
DYVal hook_or_fn_0x1de204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg1) goto label_0x1de274;
    if (arg3) goto label_0x1de274;
    r1 = [NSDateFormatter new];
    r2 = [(id)r1 setDateFormat:@"MMdd_HHmmss"];
    r3 = [arg0[0x20] pathExtension];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x1de284;
    r5 = [arg0[0x20] pathExtension];
    goto label_0x1de28c;

label_0x1de274: ;
    r6 = hook_or_fn_0x1f7510(@"保存语音失败，请稍后重试");
    goto label_0x1de3a8;

label_0x1de284: ;
    r7 = [@"m4a" length];
    if (r7 < 6) goto label_0x1de2a8;

label_0x1de2a8: ;
    r8 = [NSDate date];
    r9 = [(id)r1 stringFromDate:r8];
    r10 = [NSString stringWithFormat:@"%@_%@.%@"];
    r11 = hook_or_fn_0x1de3b4(r8, @"%@_%@.%@");
    r12 = [(id)r11 stringByAppendingPathComponent:r10];
    r13 = [NSFileManager defaultManager];
    r14 = [(id)r13 removeItemAtPath:r12 error:0];
    r15 = [NSFileManager defaultManager];
    r16 = [NSURL fileURLWithPath:r12];
    r17 = [(id)r15 moveItemAtURL:arg1 toURL:r16 error:0];
    r18 = hook_or_fn_0x1f7510(((r17 != 0) ? @"已保存语音，点评论区右上角波形可试听或入语音包" : @"写入语音文件失败"), arg1, r16);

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
    r2 = [self urlStr];
    r3 = [self author];
    r4 = [(id)r2 length];
    if (!r4) goto label_0x1de118;
    r5 = [NSURL URLWithString:r2];
    if (!r5) goto label_0x1de110;
    r6 = hook_or_fn_0x1f7510(@"正在保存评论区语音...", v30, r2);
    r7 = [(id)r3 length];
    r8 = [NSCharacterSet characterSetWithCharactersInString:@"/\\:?%*|\"<>\n\r "];
    r9 = [((r7 == 0) ? @"语音" : r3) componentsSeparatedByCharactersInSet:r8];
    r10 = [(id)r9 componentsJoinedByString:@""];
    r11 = [(id)r10 length];
    if (r11 < 13) goto label_0x1de09c;
    r12 = [(id)r10 substringToIndex:12];

label_0x1de09c: ;
    r13 = [NSURLSession sharedSession];
    r14 = [(id)r13 downloadTaskWithURL:r5 completionHandler:&local_0x0];
    r15 = [(id)r14 resume];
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

// [0x1de150..0x1de16c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
