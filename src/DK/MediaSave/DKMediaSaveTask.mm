// ============================================================================
//  DKMediaSaveTask.mm
//  Subsystem : DK / MediaSave
//  Hierarchy : DKMediaSaveTask : NSObject
//  Layout    : Binary Class @ 0x889d00 | Instance Size: 120 bytes
//  Members   : 15 ivars, 15 properties, 43 methods, 64 helper/hook funcs
//  Pref Keys : DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled
//  Class Refs: AVAssetExportSession, AVMutableComposition, AVURLAsset, BDImageDecoderHeic, DITopDropCustomizeVC, DKMediaCandidate, DKMediaDownloader, DKMediaSaveHUD (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4e52b0..0x4e533c] // Refs: NSHashTable
DYVal hook_or_fn_0x4e52b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg1) goto label_0x4e5330;
    r1 = hook_or_fn_0x02fa7c(arg1, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(rootViewController));
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r4 = hook_or_fn_0x4e533c(r2, arg0, r3, arg3);

label_0x4e5330: ;
    return r4;
}

// [0x4e533c..0x4e5444]
DYVal hook_or_fn_0x4e533c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x4e5378;
    r1 = DYMsg(arg2, @selector(containsObject:), arg0);
    if ((r1 & 1)) goto label_0x4e5378;
    r2 = DYMsg(arg2, @selector(count));
    if (r2 <= 0x190) goto label_0x4e539c;

label_0x4e5378: ;
    if (stack_chk_guard != v8) goto label_0x4e5440;
    return 0;
    r3 = DYMsg(arg2, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x4e51d4(arg0, arg1, arg0);
    if (!r4) goto label_0x4e53b8;
    goto label_0x4e537c;
    r5 = DYMsg(arg0, @selector(childViewControllers));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x4e5410;

label_0x4e53d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4e53e4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4e533c((*DYVal(v8))[0], arg1, arg2);
    if (r8) goto label_0x4e5438;
    if ((0 + 1) < r6) goto label_0x4e53d8;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4e53d4;
    r10 = DYMsg(arg0, @selector(presentedViewController));
    r11 = hook_or_fn_0x4e533c(r10, arg1, arg2, &local_0x48);
    goto label_0x4e537c;

label_0x4e5440: ;

label_0x4e537c: ;
label_0x4e539c: ;
label_0x4e53b8: ;
label_0x4e53d8: ;
label_0x4e53e4: ;
label_0x4e5410: ;
label_0x4e5438: ;
    return (DYVal)DYVal();
}

// [0x4e61b8..0x4e65e8] // Refs: NSCharacterSet, NSFileManager, NSMutableArray
DYVal hook_or_fn_0x4e61b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x28, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v4, v8;
    if (!v4) goto label_0x4e61f8;
    return (arg0[0x30][0x10])(arg0[0x30], v4, 0, arg3);
    goto label_0x4e65c8;

label_0x4e61f8: ;
    r1 = DYMsg(arg1, @selector(pathExtension));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4e6228;
    r3 = DYMsg(arg1, @selector(pathExtension));
    goto label_0x4e6260;

label_0x4e6228: ;
    r4 = DYMsg(arg3, @selector(containsString:), @"audio_mp4");
    if ((r4 & 1)) goto label_0x4e625c;
    r5 = DYMsg(arg3, @selector(containsString:), @".m4a");
    r6 = DYMsg(arg0[0x20], @selector(suggestedName));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x4e6444;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/\\:?%*|\"<>\r\n\t");
    r9 = DYMsg(r6, @selector(componentsSeparatedByCharactersInSet:), r8);
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r11) goto label_0x4e635c;

label_0x4e62f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4e6308;
    r12 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4e6308: ;
    r13 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceCharacterSet));
    r14 = DYMsg(v8[0], @selector(stringByTrimmingCharactersInSet:), r13);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x4e6340;
    r16 = DYMsg(r10, @selector(addObject:), r14);
    if ((0 + 1) < r11) goto label_0x4e62fc;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r17) goto label_0x4e62f8;
    r18 = DYMsg(r10, @selector(componentsJoinedByString:), @" ");
    r19 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @". ");
    r20 = DYMsg(r18, @selector(stringByTrimmingCharactersInSet:), r19);
    r21 = DYMsg(r20, @selector(length));
    if (r21 < 61) goto label_0x4e640c;
    r22 = DYMsg(r20, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r23 = DYMsg(r20, @selector(substringWithRange:), r22);
    r24 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @". ");
    r25 = DYMsg(r23, @selector(stringByTrimmingCharactersInSet:), r24);

label_0x4e640c: ;
    r26 = DYMsg(r25, @selector(length));
    r27 = DYMsg(arg0[0x28], @selector(directory));
    r28 = DYMsg(((r26 == 0) ? DYVal(@"music" ) : DYVal(r25)), @selector(stringByAppendingPathExtension:), r10);
    r29 = DYMsg(r27, @selector(URLByAppendingPathComponent:), r28);
    r30 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r31 = DYMsg(r30, @selector(removeItemAtURL:error:), r29, 0);
    r32 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r33 = DYMsg(r32, @selector(moveItemAtURL:toURL:error:), arg1, r29, 0);
    if ((r33 & 1)) goto label_0x4e655c;
    r34 = DYMsg(arg0[0x28], @selector(directory));
    r35 = DYMsg(@"music", @selector(stringByAppendingPathExtension:), r10);
    r36 = DYMsg(r34, @selector(URLByAppendingPathComponent:), r35);
    r37 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r38 = DYMsg(r37, @selector(removeItemAtURL:error:), r36, 0);
    r39 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r40 = DYMsg(r39, @selector(moveItemAtURL:toURL:error:), arg1, r36, 0);
    r41 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28, arg1, r36);
    if (stack_chk_guard != &hook_or_fn_0x4e65e8) goto label_0x4e65e4;
    return arg1;

label_0x4e65e4: ;

label_0x4e625c: ;
label_0x4e6260: ;
label_0x4e62fc: ;
label_0x4e6340: ;
label_0x4e635c: ;
label_0x4e6444: ;
label_0x4e655c: ;
label_0x4e65c8: ;
    return (DYVal)DYVal();
}

// [0x4e65e8..0x4e6f6c] // Refs: UIAction, UIButton, UIColor, UIFont
DYVal hook_or_fn_0x4e65e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95;
    DYVal local_0x100, local_0x158, local_0x88, local_0xb8;
    DYVal v0, v2, v29, v3, v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(timer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(arg0[0x20], @selector(setTimer:), 0);
    r4 = DYMsg(arg0[0x20], @selector(hud));
    r5 = DYMsg(r4, @selector(showResult:title:subtitle:), 1, @"音频已下载", 0);
    r6 = DYMsg(arg0[0x20], @selector(windowScene));
    r7 = hook_or_fn_0x02fa7c(r6, v30, 1, @"音频已下载");
    if (!r7) goto label_0x4e676c;
    *(v29 - 0xa0) = /* weak */ arg0[0x20];
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r10 = DYMsg(r9, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(r9, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(r7, @selector(traitCollection));
    r14 = DYMsg(r13, @selector(userInterfaceStyle));
    r15 = DYMsg(r7, @selector(safeAreaInsets));
    r16 = DYMsg(r7, @selector(bounds));
    r17 = DYMsg(r7, @selector(bounds));
    r18 = DYMsg(r7, @selector(bounds));
    r19 = DYMsg(r7, @selector(bounds));
    r20 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d9 - d8) * 0.5), (d3 + 20), d2, 248));
    if (r14 != 2) goto label_0x4e67d0;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @"音频已下载");
    goto label_0x4e67ec;

label_0x4e676c: ;
    r22 = DYMsg(arg0[0x20], @selector(windowScene));
    r23 = hook_or_fn_0x4e2020(arg0[0x30], r22, &local_0x88);
    goto label_0x4e6f08;

label_0x4e67d0: ;
    r24 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x4e67ec: ;
    r25 = DYMsg(r20, @selector(setBackgroundColor:), v0);
    r26 = DYMsg(r20, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 24);
    r28 = DYMsg(r20, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r30 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(r20, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowColor:), r31);
    r34 = DYMsg(r20, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowOpacity:), r31);
    r36 = DYMsg(r20, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowRadius:), r31);
    r38 = DYMsg(r20, @selector(layer));
    r39 = DYMsg(r38, @selector(setShadowOffset:), r31);
    r40 = DYMsg(r9, @selector(addSubview:), r20);
    r41 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -36) * 0.5), 10, 36, 4));
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r20, v3);
    r43 = DYMsg(r41, @selector(setBackgroundColor:), r42);
    r44 = DYMsg(r41, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), 2);
    r46 = DYMsg(r20, @selector(addSubview:), r41);
    r47 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 24, (d8 + -40), 26));
    r48 = DYMsg(r47, @selector(setText:), @"音频已下载");
    r49 = DYMsg(r47, @selector(setTextAlignment:), 1);
    r50 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r51 = DYMsg(r47, @selector(setFont:), r50);
    if (r14 != 2) goto label_0x4e69e8;
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r50, v3);
    goto label_0x4e69fc;

label_0x4e69e8: ;
    r53 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x4e69fc: ;
    r54 = DYMsg(r47, @selector(setTextColor:), v0);
    r55 = DYMsg(r20, @selector(addSubview:), r47);
    r56 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r57 = DYMsg(r9, @selector(bounds));
    r58 = DYMsg(r56, @selector(setFrame:), CGRectMake(6.81691e-313, d1, d2, d3));
    r59 = DYMsg(r56, @selector(setAutoresizingMask:), 18);
    r60 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x158);
    r61 = DYMsg(r56, @selector(addAction:forControlEvents:), r60, 64);
    r62 = DYMsg(r9, @selector(insertSubview:belowSubview:), r56, r20);
    r63 = DYMsg(@[@"保存到语音包列表", @"系统分享", @"取消"], @selector(count));
    if (0 >= r63) goto label_0x4e6e44;
    r64 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r65 = DYMsg(r64, @selector(setFrame:), CGRectMake(18, 54, d2, 44));
    r66 = DYMsg(r64, @selector(layer));
    r67 = DYMsg(r66, @selector(setCornerRadius:), 13);
    r68 = DYMsg(r64, @selector(layer));
    r69 = DYMsg(r68, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r70 = DYMsg(@[@"保存到语音包列表", @"系统分享", @"取消"], @selector(objectAtIndexedSubscript:), 0);
    r71 = DYMsg(r64, @selector(setTitle:forState:), r70, 0);
    r72 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r70, 0);
    r73 = DYMsg(r64, @selector(titleLabel));
    r74 = DYMsg(r73, @selector(setFont:), r72);
    if (!0) goto label_0x4e6c84;
    if (r14 != 2) goto label_0x4e6c9c;
    r75 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r72, 0);
    goto label_0x4e6cb4;

label_0x4e6c84: ;
    if (r14 != 2) goto label_0x4e6d18;
    r76 = DYMsg(v0, @selector(whiteColor));
    goto label_0x4e6d30;

label_0x4e6c9c: ;
    r77 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r78 = DYMsg(r64, @selector(setBackgroundColor:), r77);
    if (r14 != 2) goto label_0x4e6ce4;
    r79 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r77, v3);
    goto label_0x4e6d04;
    r80 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r79, v3);

label_0x4e6d04: ;
    r81 = DYMsg(r64, @selector(setTitleColor:forState:), v2, 0);
    goto label_0x4e6d84;

label_0x4e6d18: ;
    r82 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r83 = DYMsg(r64, @selector(setBackgroundColor:), r82);
    if (r14 != 2) goto label_0x4e6d58;
    r84 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x4e6d70;
    r85 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x4e6d70: ;
    r86 = DYMsg(r64, @selector(setTitleColor:forState:), v2, 0);

label_0x4e6d84: ;
    r87 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x100);
    r88 = DYMsg(r64, @selector(addAction:forControlEvents:), r87, 64);
    r89 = DYMsg(r20, @selector(addSubview:), r64);
    goto label_0x4e6b88;

label_0x4e6e44: ;
    r90 = DYMsg(r7, @selector(addSubview:), r9);
    r91 = DYMsg(r7, @selector(bringSubviewToFront:), r9);
    r92 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0xb8, 0, v5, v6, v7, 0x5c0000);
    r93 = __Block_object_dispose((v29 - 0xc0), 8, 0x20000, &local_0xb8);
    return r7;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f5c;
    goto label_0x4e6f44;
    goto label_0x4e6f5c;
    goto label_0x4e6f44;
    goto label_0x4e6f44;

label_0x4e6f44: ;
    goto label_0x4e6f64;
    goto label_0x4e6f5c;
    goto label_0x4e6f60;

label_0x4e6f5c: ;
    r94 = __Block_object_dispose((v29 - 0xc0), 8);
    r95 = __Unwind_Resume(v0, 8);

label_0x4e6b88: ;
label_0x4e6cb4: ;
label_0x4e6ce4: ;
label_0x4e6d30: ;
label_0x4e6d58: ;
label_0x4e6f08: ;
label_0x4e6f60: ;
label_0x4e6f64: ;
    return (DYVal)DYVal();
}

// [0x4e6f6c..0x4e7038] // Refs: UIView
DYVal hook_or_fn_0x4e6f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6;
    if ((arg0[0x38][0x8][0x18] & 1)) goto label_0x4e702c;
    *(arg0[0x38][0x8] + 0x18) = 1;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x30, &local_0x0, v5, v6);
    return arg1;

label_0x4e702c: ;
    return (DYVal)DYVal();
}

// [0x4e7038..0x4e7098]
DYVal hook_or_fn_0x4e7038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v20, v21;
    r1 = (v20[0x10])(v20, &local_0x0, arg2, arg3);
    return v21;
}

// [0x4e7098..0x4e722c]
DYVal hook_or_fn_0x4e7098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x38, local_0x78, local_0x8;
    if (arg0[0x50] == 1) goto label_0x4e7148;
    if (arg0[0x50]) goto label_0x4e71b8;
    r1 = (arg0[0x38][0x10])(arg0[0x38], &local_0x78, arg2, arg3);
    goto label_0x4e7200;
    r2 = (arg0[0x38][0x10])(arg0[0x38], &local_0x38, arg2, arg3);
    goto label_0x4e7200;
    r3 = (arg0[0x38][0x10])(arg0[0x38], &local_0x8, arg2, arg3);

label_0x4e7200: ;
    return arg1;
    goto label_0x4e7220;
    r4 = __Unwind_Resume(arg1);

label_0x4e7148: ;
label_0x4e71b8: ;
label_0x4e7220: ;
    return (DYVal)DYVal();
}

// [0x4e722c..0x4e7260]
DYVal hook_or_fn_0x4e722c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d1 = 0.0, d2 = 0.0, d4 = 0.0;
    r1 = DYMsg(arg0[0x28], @selector(bounds));
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(((d2 - d4) * 0.5), d1, 0.5, arg0[0x40]));
}

// [0x4e7260..0x4e728c]
DYVal hook_or_fn_0x4e7260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(tag));
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e728c..0x4e751c] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled | Refs: NSFileManager, NSString, NSURL, NSUserDefaults
DYVal hook_or_fn_0x4e728c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v21;
    r1 = DYMsg(arg0, @selector(suggestedName));
    r2 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, v21, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4e74bc;
    r4 = DYMsg(v21, @selector(path));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x4e74bc;
    r6 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r7 = DYMsg(v21, @selector(path));
    r8 = DYMsg(r6, @selector(fileExistsAtPath:), r7);
    if (!r8) goto label_0x4e74bc;
    r9 = hook_or_fn_0x1e2e48(r6, r2, r7, arg3);
    r10 = DYMsg(r9, @selector(stringByAppendingPathComponent:), @"提取音频");
    r11 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r12 = DYMsg(r11, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r10, 1, 0, 0);
    r13 = DYMsg(r1, @selector(length));
    if (!r13) goto label_0x4e737c;
    goto label_0x4e73a0;

label_0x4e737c: ;
    r14 = DYMsg(v21, @selector(lastPathComponent));
    r15 = DYMsg(r14, @selector(stringByDeletingPathExtension));
    r16 = hook_or_fn_0x1e2ec4(r10, r15);
    r17 = DYMsg(v21, @selector(path));
    r18 = hook_or_fn_0x1e301c(r17, r16);
    if (!r18) goto label_0x4e74b0;
    r19 = DYMsg(r16, @selector(lastPathComponent));
    r20 = DYMsg(@"提取音频", @selector(stringByAppendingPathComponent:), r19);
    r21 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r22 = DYMsg(r21, @selector(setObject:forKey:), r20, @"DYInsPro_ActiveVoicePackRel_v2");
    r23 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r24 = DYMsg(r23, @selector(setBool:forKey:), 1, @"DYInsPro_VoicePackEnabled");
    r25 = DYMsg(r16, @selector(lastPathComponent));
    r26 = DYMsg(r25, @selector(stringByDeletingPathExtension));
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已保存到语音包「%@」");
    r28 = hook_or_fn_0x1f7510(r27, r16, @"已保存到语音包「%@」", @"DYInsPro_VoicePackEnabled");
    goto label_0x4e74f4;
    r29 = DYMsg(*(arg0 + 0x40), @selector(hud));
    r30 = DYMsg(r29, @selector(showResult:title:subtitle:), 3, @"保存语音包失败", 0);
    r31 = DYMsg(*(arg0 + 0x40), @selector(tag));
    return (*(arg0 + 0x40)[0x10])(*(arg0 + 0x40), 0, r31, @"保存语音包失败");
    return r31;

label_0x4e73a0: ;
label_0x4e74b0: ;
label_0x4e74bc: ;
label_0x4e74f4: ;
    return (DYVal)DYVal();
}

// [0x4e751c..0x4e7594]
DYVal hook_or_fn_0x4e751c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(*(arg0 + 0x38), @selector(windowScene));
    r2 = hook_or_fn_0x4e2020(arg0[0x20], r1, &local_0x0, arg3);
    return arg0[0x30];
}

// [0x4e7594..0x4e75c0]
DYVal hook_or_fn_0x4e7594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(tag));
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e75c0..0x4e75ec]
DYVal hook_or_fn_0x4e75c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(tag));
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e75ec..0x4e7618]
DYVal hook_or_fn_0x4e75ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(tag));
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e7618..0x4e7654]
DYVal hook_or_fn_0x4e7618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(frame));
    r2 = DYMsg(arg0[0x28], @selector(bounds));
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(20, (d3 + 20), d2, d3));
}

// [0x4e7654..0x4e7680]
DYVal hook_or_fn_0x4e7654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (!arg0[0x28]) goto label_0x4e7678;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x4e7678: ;
    return v0;
}

// [0x4e7680..0x4e7750]
DYVal hook_or_fn_0x4e7680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v30, v4;
    if (!v4) goto label_0x4e76b4;
    return (arg0[0x30][0x10])(arg0[0x30], v4, 0, v30);
    goto label_0x4e7740;

label_0x4e76b4: ;
    r1 = DYMsg(arg0[0x20], @selector(downloader));
    r2 = DYMsg(arg0[0x28], @selector(paired));
    r3 = DYMsg(r1, @selector(fetch:accept:validate:completion:), r2, 0, __global_block_0x4e794c, &local_0x0);
    return arg1;

label_0x4e7740: ;
    return (DYVal)DYVal();
}

// [0x4e7750..0x4e7758] // GlobalBlock struct @ 0x751118
DYVal __global_block_invoke_0x4e7750(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e7758(arg1, arg1, arg2, arg3);
}

// [0x4e7758..0x4e77d4] // Refs: NSString
DYVal hook_or_fn_0x4e7758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x4e1714(arg0, arg1, arg2, arg3);
    if ((r1 - 1) >= 5) goto label_0x4e7780;
    goto label_0x4e77c8;

label_0x4e7780: ;
    if (v8 > 6) goto label_0x4e779c;
    goto label_0x4e77a4;

label_0x4e779c: ;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"格式 %@ 无法存入相册");

label_0x4e77c8: ;
    return r2;

label_0x4e77a4: ;
    return (DYVal)DYVal();
}

// [0x4e77d4..0x4e794c] // Refs: NSString
DYVal hook_or_fn_0x4e77d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x40;
    DYVal v30, v4;
    if (!v4) goto label_0x4e7808;
    return (arg0[0x38][0x10])(arg0[0x38], v4, 0, v30);
    goto label_0x4e793c;

label_0x4e7808: ;
    r1 = DYMsg(arg0[0x20], @selector(tag));
    r2 = DYMsg(arg2, @selector(tag));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ + %@");
    r4 = DYMsg(r1, @selector(directory));
    r5 = DYCallSDK(dispatch_get_global_queue, 17, 0, @"%@ + %@");
    r6 = DYCallSDK(dispatch_async, r5, &local_0x40, @"%@ + %@");
    return arg1;

label_0x4e793c: ;
    return (DYVal)DYVal();
}

// [0x4e794c..0x4e7954] // GlobalBlock struct @ 0x751138
DYVal __global_block_invoke_0x4e794c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e7954(arg1, arg1, arg2, arg3);
}

// [0x4e7954..0x4e7b08] // Refs: AVURLAsset, NSString
DYVal hook_or_fn_0x4e7954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0xb;
    DYVal v0, v30;
    r1 = hook_or_fn_0x4e1714(arg0, v30, arg2, arg3);
    if (r1 != 7) goto label_0x4e7a54;
    r2 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), arg0, 0);
    r3 = DYMsg(r2, @selector(tracksWithMediaType:), DYVal(AVMediaTypeVideo));
    r4 = DYMsg(r3, @selector(firstObject));
    r5 = DYMsg(r4, @selector(formatDescriptions));
    r6 = DYMsg(r5, @selector(firstObject));
    if (!r6) goto label_0x4e7aa4;
    r7 = DYCallSDK(CMFormatDescriptionGetMediaSubType, r6, v30, DYVal(AVMediaTypeVideo), 0);
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), &local_0xb);
    r9 = DYMsg(@[@"avc1", @"hvc1", @"hev1"], @selector(containsObject:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    goto label_0x4e7ab0;

label_0x4e7a54: ;
    if ((v0 - 1) > 6) goto label_0x4e7a74;
    goto label_0x4e7a7c;

label_0x4e7a74: ;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"不是视频（%@）");
    goto label_0x4e7af4;

label_0x4e7aa4: ;
    if (!(0 & 1)) goto label_0x4e7acc;
    goto label_0x4e7af0;

label_0x4e7acc: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"编码 %@ 无法存入相册");

label_0x4e7af0: ;

label_0x4e7af4: ;
    return r11;

label_0x4e7a7c: ;
label_0x4e7ab0: ;
    return (DYVal)DYVal();
}

// [0x4e7b08..0x4e7c14] // Refs: PHAssetCreationRequest
DYVal hook_or_fn_0x4e7b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v30, v8;
    if (!arg3) goto label_0x4e7b48;
    return (arg0[0x10])(arg0, arg3, arg2, v30);
    r1 = DYMsg(objc_getClass("PHAssetCreationRequest"), @selector(supportsAssetResourceTypes:), @[@(9007199261271543), @(0x802680)]);
    if (!(r1 & 1)) goto label_0x4e7be0;
    r2 = hook_or_fn_0x4e1df4(&local_0x30, &local_0x0, @[@(9007199261271543), @(0x802680)], v30);
    goto label_0x4e7bf8;

label_0x4e7be0: ;
    r3 = (v8)(&local_0x0, @"系统不支持写入实况");
    return arg0[0x28];

label_0x4e7b48: ;
label_0x4e7bf8: ;
    return (DYVal)DYVal();
}

// [0x4e7c14..0x4e7c1c]
DYVal hook_or_fn_0x4e7c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, arg2, v8[0x10]);
}

// [0x4e7c1c..0x4e7de0] // Refs: AVURLAsset, NSString
DYVal hook_or_fn_0x4e7c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal v30, v4;
    if (!v4) goto label_0x4e7c54;
    r1 = (arg0[0x30][0x10])(arg0[0x30], v4, 0, v30);
    goto label_0x4e7dd4;

label_0x4e7c54: ;
    r2 = DYMsg(arg2, @selector(tag));
    r3 = hook_or_fn_0x4e7de8(arg1);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r5 = DYMsg(arg0[0x20], @selector(music));
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x4e7d88;
    r7 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), arg1, 0);
    r8 = DYMsg(r7, @selector(tracksWithMediaType:), DYVal(AVMediaTypeAudio));
    r9 = DYMsg(r8, @selector(count));
    if (r9) goto label_0x4e7d8c;
    r10 = DYMsg(arg0[0x28], @selector(downloader));
    r11 = DYMsg(arg0[0x20], @selector(music));
    r12 = DYMsg(r10, @selector(fetch:accept:validate:completion:), r11, 0, 0, &local_0x10);
    goto label_0x4e7dcc;
    r13 = hook_or_fn_0x4e1d70(arg1, &local_0x50, r11, 0);

label_0x4e7dcc: ;
    return arg1;

label_0x4e7d88: ;
label_0x4e7d8c: ;
label_0x4e7dd4: ;
    return (DYVal)DYVal();
}

// [0x4e7de0..0x4e7de8] // GlobalBlock struct @ 0x751038
DYVal __global_block_invoke_0x4e7de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e7954(arg1, arg1, arg2, arg3);
}

// [0x4e7de8..0x4e7e34] // Refs: NSByteCountFormatter
DYVal hook_or_fn_0x4e7de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(getResourceValue:forKey:error:), &local_0x8, DYVal(NSURLFileSizeKey), 0);
    r2 = DYMsg(0, @selector(longLongValue));
    r3 = DYMsg(objc_getClass("NSByteCountFormatter"), @selector(stringFromByteCount:countStyle:), r2, 0);
    return r3;
}

// [0x4e7e34..0x4e7e3c]
DYVal hook_or_fn_0x4e7e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, arg2, v8[0x10]);
}

// [0x4e7e3c..0x4e82a4] // Refs: AVAssetExportSession, AVMutableComposition, AVURLAsset, NSUUID
DYVal hook_or_fn_0x4e7e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x18, local_0x50, local_0x80, local_0xc0;
    DYVal v29, v30, v4, v8;
    if (!v4) goto label_0x4e7eb0;
    r1 = hook_or_fn_0x4e1d70(arg0[0x20], &local_0x50, v30, arg3);
    goto label_0x4e81d4;

label_0x4e7eb0: ;
    r2 = DYMsg(arg0[0x28][0x30], @selector(directory));
    r3 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r4 = DYMsg(r3, @selector(UUIDString));
    r5 = DYMsg(r4, @selector(stringByAppendingPathExtension:), @"mov");
    r6 = DYMsg(r2, @selector(URLByAppendingPathComponent:), r5);
    r7 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), arg0[0x28][0x20], 0);
    r8 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), arg1, 0);
    r9 = DYMsg(r7, @selector(tracksWithMediaType:), DYVal(AVMediaTypeVideo));
    r10 = DYMsg(r9, @selector(firstObject));
    r11 = DYMsg(r8, @selector(tracksWithMediaType:), DYVal(AVMediaTypeAudio));
    r12 = DYMsg(r11, @selector(firstObject));
    if (!r10) goto label_0x4e8030;
    if (!r12) goto label_0x4e8030;
    r13 = DYMsg(objc_getClass("AVMutableComposition"), @selector(composition));
    if (!r7) goto label_0x4e804c;
    r14 = DYMsg(r7, @selector(duration));
    goto label_0x4e8054;

label_0x4e8030: ;
    r15 = (v8)(&local_0x18, 0, @"缺少可合成的轨道");
    goto label_0x4e81ac;

label_0x4e804c: ;

label_0x4e8054: ;
    r16 = DYCallSDK(CMTimeRangeMake, &local_0xc0, &local_0x80);
    r17 = DYMsg(r13, @selector(addMutableTrackWithMediaType:preferredTrackID:), DYVal(AVMediaTypeVideo), 0);
    r18 = DYMsg(r13, @selector(addMutableTrackWithMediaType:preferredTrackID:), DYVal(AVMediaTypeAudio), 0);
    r19 = DYMsg(r17, @selector(insertTimeRange:ofTrack:atTime:error:), &local_0x80, r10, &local_0xc0, (v29 - 0xa8));
    if (!r7) goto label_0x4e80f8;
    r20 = DYMsg(r7, @selector(duration));
    if (!r8) goto label_0x4e8104;

label_0x4e80e8: ;
    r21 = DYMsg(r8, @selector(duration));
    goto label_0x4e810c;

label_0x4e80f8: ;
    if (r8) goto label_0x4e80e8;

label_0x4e8104: ;

label_0x4e810c: ;
    r22 = DYCallSDK(CMTimeMinimum, &local_0x80, &local_0xc0);
    if (r13) goto label_0x4e8170;
    r23 = DYCallSDK(CMTimeRangeMake, &local_0xc0, (v29 - 0xe0));
    r24 = DYMsg(r18, @selector(insertTimeRange:ofTrack:atTime:error:), &local_0x80, r12, &local_0xc0, (v29 - 0xe0));
    if (!r13) goto label_0x4e81e4;

label_0x4e8170: ;
    r25 = DYMsg(r13, @selector(localizedDescription));
    return (v8)(&local_0x18, 0, r25);
    return arg1;

label_0x4e81e4: ;
    r26 = DYMsg(r10, @selector(preferredTransform));
    r27 = DYMsg(r17, @selector(setPreferredTransform:), &local_0x80);
    r28 = DYMsg(objc_getClass("AVAssetExportSession"), @selector(exportSessionWithAsset:presetName:), r13, DYVal(AVAssetExportPresetPassthrough));
    r29 = DYMsg(r28, @selector(setOutputURL:), r6);
    r30 = DYMsg(r28, @selector(setOutputFileType:), DYVal(AVFileTypeQuickTimeMovie));
    r31 = DYMsg(r28, @selector(exportAsynchronouslyWithCompletionHandler:), &local_0x80);
    goto label_0x4e8194;

label_0x4e8194: ;
label_0x4e81ac: ;
label_0x4e81d4: ;
    return (DYVal)DYVal();
}

// [0x4e82a4..0x4e82ec]
DYVal hook_or_fn_0x4e82a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v20, v21;
    r1 = DYMsg(v21, @selector(stringByAppendingString:), @" 无音轨");
    return (v20[0x10])(v20, arg1, r1, arg3);
    return r1;
}

// [0x4e82ec..0x4e8368]
DYVal hook_or_fn_0x4e82ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (arg1) goto label_0x4e8310;
    r1 = hook_or_fn_0x4e1d70(arg0[0x20], &local_0x8, arg2, arg3);
    return arg1;

label_0x4e8310: ;
    return (DYVal)DYVal();
}

// [0x4e8368..0x4e83cc]
DYVal hook_or_fn_0x4e8368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v20, v8;
    r1 = DYMsg(arg0[0x20], @selector(stringByAppendingString:), ((v8 == 0) ? DYVal(@" 补音轨失败" ) : DYVal(@" 已补音轨")));
    return (v20[0x10])(v20, arg1, r1, arg3);
    return r1;
}

// [0x4e83cc..0x4e8420]
DYVal hook_or_fn_0x4e83cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0[0x20] != 1) goto label_0x4e8404;
    r1 = hook_or_fn_0x4e1a6c(arg1, arg1, arg2, arg3);
    goto label_0x4e8414;

label_0x4e8404: ;
    r2 = hook_or_fn_0x4e7758();

label_0x4e8414: ;
    return r2;
}

// [0x4e8420..0x4e9234] // Refs: BDImageDecoderHeic, NSArray, NSByteCountFormatter, NSDictionary
DYVal hook_or_fn_0x4e8420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r74, r75, r76, r77, r78, r79, r80, r81, r82;
    DYVal r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98;
    DYVal r99, r100, r101, r102, r103, r104, r105, r106, tmp33, tmp73;
    DYVal local_0x108, local_0x140, local_0x180, local_0x188, local_0x190, local_0x198, local_0x1a0, local_0x1a8, local_0x1b0, local_0x1b8, local_0x1c0;
    DYVal stack_chk_guard, v0, v29, v4, v8, v9, w8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(cancelled));
    if (!r1) goto label_0x4e8468;
    goto label_0x4e8518;

label_0x4e8468: ;
    if (!v4) goto label_0x4e84d4;
    if (arg0[0x38] != 1) goto label_0x4e8510;
    r2 = DYMsg(arg0[0x20], @selector(source));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] 网络 GIF 未取得，进入本地转换：%@");
    r4 = hook_or_fn_0x4e439c(r3, @"[%@] 网络 GIF 未取得，进入本地转换：%@");
    r5 = DYMsg(r2, @selector(downloadPhoto:preferGIF:done:), @"[%@] 网络 GIF 未取得，进入本地转换：%@", 0, arg0[0x30]);
    goto label_0x4e91ac;

label_0x4e84d4: ;
    r6 = hook_or_fn_0x4e1714(arg1);
    r7 = DYCallSDK(CGImageSourceCreateWithURL, arg1, 0);
    if (!r7) goto label_0x4e8520;
    r8 = DYCallSDK(CGImageSourceGetCount, r7, 0);
    r9 = DYCallSDK(CFRelease, r7, 0);
    goto label_0x4e8524;

label_0x4e8510: ;
    return (arg0[0x30][0x10])(arg0[0x30], v4, 0);
    goto label_0x4e91ac;

label_0x4e8520: ;

label_0x4e8524: ;
    if (r6 == 3) goto label_0x4e85e8;
    if (w8) goto label_0x4e85e8;
    if (r6 != 4) goto label_0x4e877c;
    r10 = DYMsg(DYVal(UTTypePNG), @selector(identifier));
    r11 = DYCallSDK(CGImageSourceCreateWithURL, arg1, 0);
    if (!r11) goto label_0x4e8870;
    r12 = DYCallSDK(CGImageSourceCreateImageAtIndex, r11, 0, 0);
    r13 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    if (!r12) goto label_0x4e8878;
    r14 = DYMsg(DYVal(UTTypePNG), @selector(identifier));
    r15 = DYCallSDK(CGImageDestinationCreateWithData, r13, r14, 1, 0);
    if (!r15) goto label_0x4e88c8;
    r16 = DYCallSDK(CGImageDestinationAddImage, r15, r12, 0, 0);
    r17 = DYCallSDK(CGImageDestinationFinalize, r15, r12, 0, 0);
    r18 = DYCallSDK(CFRelease, r15, r12, 0, 0);
    goto label_0x4e88cc;

label_0x4e85e8: ;
    r19 = DYMsg(DYVal(UTTypeGIF), @selector(identifier));
    if (r13 != 3) goto label_0x4e863c;
    r20 = hook_or_fn_0x4e1a6c(arg1);
    if (!(r20 & 1)) goto label_0x4e87d4;
    r21 = DYMsg(((r17 != 0) ? DYVal(r13 ) : DYVal(0))[0xda0], @selector(dataWithContentsOfURL:), arg1);
    goto label_0x4e87d8;

label_0x4e863c: ;
    r22 = DYCallSDK(CGImageSourceCreateWithURL, arg1, 0);
    if (!r22) goto label_0x4e8864;
    r23 = DYCallSDK(CGImageSourceGetCount, r22, 0);
    if (r23 < 2) goto label_0x4e87e0;
    r24 = hook_or_fn_0x4e1714(arg1, 0);
    if (r24 != 5) goto label_0x4e87e0;

label_0x4e86d0: ;
    if (0 == 5) goto label_0x4e8e90;
    if (!DYCallSDK(NSClassFromString, @"BDImageDecoderHeic")) goto label_0x4e8e6c;
    r25 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"BDImageDecoderHeic"), &local_0x1c0[0]);
    if (!r25) goto label_0x4e8e6c;
    r26 = DYCallSDK(method_getTypeEncoding, r25, &local_0x1c0[0]);
    r27 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r26);
    r28 = DYMsg(r27, @selector(numberOfArguments));
    if (r28 != (((0 - 3) >= -2) ? 2 : (2 + 1))) goto label_0x4e8e60;
    r29 = DYMsg(r27, @selector(methodReturnType));
    r30 = DYCallSDK(strcmp, r29, DYVal(0x750cc8)[0], r26);
    if (r30) goto label_0x4e8e60;
    if ((0 - 3) > -3) goto label_0x4e8770;
    r31 = DYMsg(r27, @selector(getArgumentTypeAtIndex:), 2);
    r32 = DYCallSDK(strcmp, r31, ((0 == 0) ? DYVal("@" ) : DYVal("Q")), 2);
    if (r32) goto label_0x4e8e60;
    goto label_0x4e86d0;

label_0x4e877c: ;
    tmp33 = ((DYCallSDK(NSClassFromString, @"BDImageDecoderHeic") == 1) ? UTTypeJPEG : ((DYCallSDK(NSClassFromString, @"BDImageDecoderHeic") == 2) ? UTTypePNG : UTTypeHEIC));
    r34 = DYMsg((*DYVal(tmp33)), @selector(identifier));
    r35 = DYMsg(r21[0xda0], @selector(dataWithContentsOfURL:), &local_0x1c0);
    goto label_0x4e8ef8;

label_0x4e87d4: ;

label_0x4e87d8: ;
    goto label_0x4e8ef8;

label_0x4e87e0: ;
    r36 = DYCallSDK(CGImageSourceCopyProperties, r22, 0);
    r37 = DYMsg(r36, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyWebPDictionary));
    r38 = DYMsg(r37, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyWebPLoopCount));
    if (!r38) goto label_0x4e8880;
    goto label_0x4e8930;

label_0x4e8864: ;
    goto label_0x4e8ef4;

label_0x4e8870: ;
    goto label_0x4e8ef8;

label_0x4e8878: ;
    goto label_0x4e88d0;

label_0x4e8880: ;
    r39 = DYMsg(r36, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyPNGDictionary));
    r40 = DYMsg(r39, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyAPNGLoopCount));
    if (!r40) goto label_0x4e88e8;
    goto label_0x4e8918;

label_0x4e88c8: ;
    r41 = DYCallSDK(CGImageRelease, r36);

label_0x4e88d0: ;
    r42 = DYCallSDK(CFRelease, r37);
    goto label_0x4e8ef8;

label_0x4e88e8: ;
    r43 = DYMsg(r36, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFDictionary));
    r44 = DYMsg(r43, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFLoopCount));
    r45 = DYMsg(r17[0xf08], @selector(data));
    if (!r17) goto label_0x4e89c8;
    r46 = DYMsg(arg0, @selector(identifier));
    r47 = DYCallSDK(CGImageDestinationCreateWithData, r45, r46, r17, 0);
    if (!r47) goto label_0x4e89c8;
    if (!(1 & 1)) goto label_0x4e89e4;
    goto label_0x4e8a00;
    r48 = DYCallSDK(CFRelease, r22, r46, r17, 0);
    goto label_0x4e8ee4;

label_0x4e89e4: ;
    r49 = DYMsg(v0, @selector(loopCount));
    r50 = DYMsg(v9[0xba0], @selector(numberWithUnsignedInteger:), r49);

label_0x4e8a00: ;
    r51 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a8, &local_0x1a0, 1);
    r52 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1b8, &local_0x1b0, 1);
    if ((1 & 1)) goto label_0x4e8a60;

label_0x4e8a60: ;
    r53 = DYCallSDK(CGImageDestinationSetProperties, r47, r52);

label_0x4e8ae4: ;
    if (0 == r52) goto label_0x4e8de4;
    if (!1) goto label_0x4e8ce8;
    r54 = DYCallSDK(CGImageSourceCreateImageAtIndex, 0, 0, 0);
    if (!r54) goto label_0x4e8e40;
    r55 = DYCallSDK(CGImageSourceCopyPropertiesAtIndex, 0, 0, 0);
    r56 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 3);
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 3);
    r58 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 3);
    r59 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r60 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x1c0, 16);
    if (!r60) goto label_0x4e8cc4;

label_0x4e8bf8: ;

label_0x4e8bfc: ;
    if ((*DYVal(v8)) == (*DYVal(kCGImagePropertyAPNGDelayTime))) goto label_0x4e8c0c;
    r61 = DYCallSDK(objc_enumerationMutation, r59);

label_0x4e8c0c: ;
    r62 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r63 = DYMsg(r55, @selector(objectForKeyedSubscript:), r62);
    r64 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r65 = DYMsg(r63, @selector(objectForKeyedSubscript:), r64);
    r66 = DYMsg(r65, @selector(doubleValue));
    if (d8 > 0.0) goto label_0x4e8c98;
    r67 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r68 = DYMsg(r63, @selector(objectForKeyedSubscript:), r67);
    r69 = DYMsg(r68, @selector(doubleValue));
    if (d8 > 0.0) goto label_0x4e8cc4;
    if ((0 + 1) < r60) goto label_0x4e8bfc;
    r70 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x1c0, 16);
    if (r70) goto label_0x4e8bf8;
    goto label_0x4e8d0c;

label_0x4e8ce8: ;
    r71 = DYMsg(r70, @selector(copyImageAtIndex:), r67);
    if (!r71) goto label_0x4e8e40;
    r72 = DYMsg(r70, @selector(frameDelayAtIndex:), r67);

label_0x4e8d0c: ;
    tmp73 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r75 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x188, &local_0x180, 1);
    r76 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x198, &local_0x190, 1);
    r77 = DYCallSDK(CGImageDestinationAddImage, r47, r71, r76, &local_0x190);
    r78 = DYCallSDK(CGImageRelease, r71, r71, r76, &local_0x190);
    goto label_0x4e8ae4;

label_0x4e8de4: ;
    r79 = DYCallSDK(CGImageDestinationFinalize, r47);
    r80 = DYCallSDK(CFRelease, r47);
    r81 = DYCallSDK(CFRelease, r63);
    if (!r79) goto label_0x4e8e84;
    r82 = DYCallSDK(CGImageSourceCreateWithData, r45, 0);
    r83 = hook_or_fn_0x4e1ad0(r45, 0);
    if (r83 != r75) goto label_0x4e8ec8;
    r84 = hook_or_fn_0x4e1c18(r82, r75);
    if (!r82) goto label_0x4e8e30;
    r85 = DYCallSDK(CFRelease, r82, r75);

label_0x4e8e30: ;
    if (!(r84 & 1)) goto label_0x4e91cc;
    goto label_0x4e91d0;

label_0x4e8e40: ;
    r86 = DYCallSDK(CFRelease, r47);
    r87 = DYCallSDK(CFRelease, r45);
    goto label_0x4e8ed8;

label_0x4e8e60: ;
    goto label_0x4e91dc;

label_0x4e8e6c: ;
    goto label_0x4e91f0;

label_0x4e8e84: ;
    goto label_0x4e8ed8;

label_0x4e8e90: ;
    r88 = DYMsg(DYVal(0)[0xda0], @selector(dataWithContentsOfURL:options:error:), &local_0x1c0, 1, 0);
    r89 = DYMsg(r88, @selector(length));
    if (!r89) goto label_0x4e91d8;
    r90 = DYMsg(DYMsg(r13, @selector(alloc)), @selector(initWithData:), r88);
    goto label_0x4e91dc;

label_0x4e8ec8: ;
    if (!r90) goto label_0x4e8ed4;
    r91 = DYCallSDK(CFRelease, r90);

label_0x4e8ed4: ;

label_0x4e8ed8: ;
    r92 = DYMsg(arg0[0x20], @selector(cancelled));
    if (!r92) goto label_0x4e8f18;
    return (arg0[0x30][0x10])(arg0[0x30], @"已取消", 0);
    goto label_0x4e91a0;
    r93 = DYMsg(0, @selector(length));
    if (!r93) goto label_0x4e8f3c;
    if (r13 == 3) goto label_0x4e8f6c;
    if (r13 != 4) goto label_0x4e8f78;
    goto label_0x4e8f9c;

label_0x4e8f3c: ;
    if ((r13 - 1) > 6) goto label_0x4e915c;
    goto label_0x4e9164;

label_0x4e8f6c: ;
    goto label_0x4e8f9c;

label_0x4e8f78: ;
    r94 = DYMsg(&local_0x1c0, @selector(isEqualToString:), @"com.compuserve.gif");

label_0x4e8f9c: ;
    r95 = DYMsg(arg2, @selector(tag));
    if (((*DYVal(kCGImagePropertyAPNGDelayTime)) - 1) > 6) goto label_0x4e8fe0;
    goto label_0x4e8fe8;

label_0x4e8fe0: ;
    r96 = hook_or_fn_0x4e7de8(objc_getClass("NSString"));
    r97 = DYMsg(0, @selector(length));
    r98 = DYMsg(objc_getClass("NSByteCountFormatter"), @selector(stringFromByteCount:countStyle:), r97, 0);
    r99 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@ → %@ %@ 输入%@ 输出%@");
    r100 = DYMsg(0, @selector(length));
    if (!r100) goto label_0x4e911c;
    r101 = hook_or_fn_0x4e1df4(&local_0x1c0, &local_0x108, @"%@ %@ → %@ %@ 输入%@ 输出%@", 0);
    goto label_0x4e9134;

label_0x4e911c: ;
    r102 = (v8)(&local_0x108, @"图片数据为空");

label_0x4e9134: ;
    goto label_0x4e91a0;

label_0x4e915c: ;
    r103 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本地转换失败（%@ 解码或图片编码失败）");
    return (DYVal(&local_0x108[0x10]))(&local_0x108, r103, 0);
    if (stack_chk_guard != &local_0x108[0x10]) goto label_0x4e9230;
    return &local_0x1c0;

label_0x4e91cc: ;

label_0x4e91d0: ;
    goto label_0x4e8edc;

label_0x4e91d8: ;

label_0x4e91dc: ;
    if (!0) goto label_0x4e9208;
    r104 = DYMsg(0, @selector(imageCount));
    if (r104 > 1) goto label_0x4e9218;
    r105 = DYCallSDK(CFRelease, 0);
    goto label_0x4e8ef0;

label_0x4e9218: ;
    r106 = DYMsg(0, @selector(imageCount));
    goto label_0x4e87f0;

label_0x4e9230: ;

label_0x4e8518: ;
label_0x4e8770: ;
label_0x4e87f0: ;
label_0x4e88cc: ;
label_0x4e8918: ;
label_0x4e8930: ;
label_0x4e89c8: ;
label_0x4e8c98: ;
label_0x4e8cc4: ;
label_0x4e8edc: ;
label_0x4e8ee4: ;
label_0x4e8ef0: ;
label_0x4e8ef4: ;
label_0x4e8ef8: ;
label_0x4e8f18: ;
label_0x4e8fe8: ;
label_0x4e9164: ;
label_0x4e91a0: ;
label_0x4e91ac: ;
label_0x4e91f0: ;
label_0x4e9208: ;
    return (DYVal)DYVal();
}

// [0x4e9234..0x4e92a4] // Refs: NSString
DYVal hook_or_fn_0x4e9234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg1) goto label_0x4e9280;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"相册写入失败（%@）：%@");
    goto label_0x4e9284;

label_0x4e9280: ;

label_0x4e9284: ;
    r2 = (arg0[0x30][0x10])(arg0[0x30], 0, arg0[0x28]);
    if (!arg1) goto label_0x4e9298;

label_0x4e9298: ;
    return arg1;
}

// [0x4e92a4..0x4e9428]
DYVal hook_or_fn_0x4e92a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(cancelled));
    if ((r1 & 1)) goto label_0x4e93c0;
    r2 = DYMsg(arg0[0x20], @selector(index));
    r3 = DYMsg(arg0[0x20], @selector(items));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x4e93c0;
    r5 = DYMsg(arg0[0x20], @selector(hud));
    r6 = DYMsg(arg0[0x20], @selector(progressTitle));
    r7 = DYMsg(arg0[0x20], @selector(progressFraction));
    r8 = DYMsg(r5, @selector(updateProgress:fraction:), r6, arg3);
    r9 = DYMsg(arg0[0x20], @selector(items));
    r10 = DYMsg(arg0[0x20], @selector(index));
    r11 = DYMsg(r9, @selector(objectAtIndexedSubscript:), r10);
    r12 = DYMsg(r11, @selector(kind));
    if (r12 > 4) goto label_0x4e9404;
    return ((0x4e93b0 + (DYVal(0x5c2417)[r12] << 2)))(r12, arg1, r10, arg3);
    r13 = DYMsg(arg0[0x20], @selector(savePhoto:done:), r11, &local_0x0);
    goto label_0x4e9404;

label_0x4e93c0: ;
    return DYMsg(arg0[0x20], @selector(finish));
    r14 = DYMsg(arg0[0x20], @selector(shareAudio:done:), r11, &local_0x0);
    goto label_0x4e9404;
    r15 = DYMsg(arg0[0x20], @selector(saveVideo:done:), r11, &local_0x0);
    goto label_0x4e9404;
    r16 = DYMsg(arg0[0x20], @selector(saveLivePhoto:done:), r11, &local_0x0);

label_0x4e9404: ;
    r17 = DYMsg(arg0[0x20], @selector(index));
    r18 = DYMsg(arg0[0x20], @selector(setFetchingIndex:), r17);
    return r11;
}

// [0x4e9428..0x4e94a0]
DYVal hook_or_fn_0x4e9428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x10;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, arg2, arg3);
    return arg1;
}

// [0x4e94a0..0x4e95b4] // Refs: NSString
DYVal hook_or_fn_0x4e94a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v20, v8;
    if (!v8) goto label_0x4e94dc;
    r1 = DYMsg(v20, @selector(failed));
    r2 = DYMsg(v20, @selector(setFailed:), (r1 + 1));
    r3 = DYMsg(r2, @selector(setLastError:), (r1 + 1));
    goto label_0x4e94e8;

label_0x4e94dc: ;
    r4 = DYMsg(v0, @selector(saved));
    r5 = DYMsg(v20, @selector(setSaved:), (r4 + 1));

label_0x4e94e8: ;
    r6 = DYMsg(arg0[0x28], @selector(source));
    r7 = DYMsg(arg0[0x30], @selector(kind));
    if (r7 > 4) goto label_0x4e9520;
    goto label_0x4e9528;

label_0x4e9520: ;
    if (!arg0[0x20]) goto label_0x4e9540;
    goto label_0x4e9558;

label_0x4e9540: ;

label_0x4e9558: ;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] %@ %@ %@");
    r9 = hook_or_fn_0x4e439c(r8, @"[%@] %@ %@ %@");
    r10 = DYMsg(arg0[0x28], @selector(index));
    r11 = DYMsg(arg0[0x28], @selector(setIndex:), (r10 + 1));
    return DYMsg(arg0[0x28], @selector(next));

label_0x4e9528: ;
    return (DYVal)DYVal();
}

// [0x4e95b4..0x4e95d4]
DYVal hook_or_fn_0x4e95b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(cancel));
    return *(arg0 + 0x20);
}

// [0x4e95d4..0x4e9644]
DYVal hook_or_fn_0x4e95d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(hud));
    r2 = DYMsg(*(arg0 + 0x20), @selector(progressTitle));
    r3 = DYMsg(*(arg0 + 0x20), @selector(progressFraction));
    r4 = DYMsg(r1, @selector(updateProgress:fraction:), r2, arg3);
    return *(arg0 + 0x20);
}

// [0x4e9644..0x4e9698]
DYVal hook_or_fn_0x4e9644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x20);
}

// [0x4e9698..0x4e972c]
DYVal hook_or_fn_0x4e9698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (arg0[0x28] != 1) goto label_0x4e96d0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(next));
    goto label_0x4e9720;

label_0x4e96d0: ;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setLastError:), @"需要允许抖音添加照片");
    r3 = DYMsg(*(arg0 + 0x20), @selector(items));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setFailed:), r4);
    r6 = DYMsg(*(arg0 + 0x20), @selector(finish));

label_0x4e9720: ;
    return *(arg0 + 0x20);
}

// [0x4e972c..0x4e98c0] // Refs: DKMediaSaveHUD, DKMediaSaveTask, NSString, NSThread
DYVal hook_or_fn_0x4e972c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4e9780;
    if (!g_data_0x88bd38) goto label_0x4e97c0;
    r2 = DYMsg(g_data_0x88bd38, @selector(hud));
    r3 = DYMsg(r2, @selector(nudge));
    goto label_0x4e98a4;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, v30);
    goto label_0x4e98a8;
    r5 = DYMsg(arg0, @selector(count));
    if (!r5) goto label_0x4e9838;
    r6 = DYMsg(objc_getClass("DKMediaSaveTask"), @selector(new));
    r7 = DYMsg(r6, @selector(setItems:), arg0);
    r8 = DYMsg(r6, @selector(setSource:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)));
    if (arg2) goto label_0x4e980c;
    r9 = hook_or_fn_0x031004(0, &local_0x8, ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), v30);
    r10 = DYMsg(r6, @selector(setWindowScene:), r9);
    if (arg2) goto label_0x4e981c;

label_0x4e981c: ;
    g_data_0x88bd38 = r6;
    r11 = DYMsg(r6, @selector(start));
    goto label_0x4e98a4;

label_0x4e9838: ;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] 没有可保存的内容");
    r13 = hook_or_fn_0x4e439c(r12, @"[%@] 没有可保存的内容");
    r14 = DYMsg(DYMsg(objc_getClass("DKMediaSaveHUD"), @selector(alloc)), @selector(initWithScene:windowScene:onCancel:), 0, arg2, 0);
    r15 = DYMsg(r14, @selector(showResult:title:subtitle:), 3, @"保存失败", @"没有可保存的内容");

label_0x4e98a4: ;

label_0x4e98a8: ;
    return arg0;

label_0x4e9780: ;
label_0x4e97c0: ;
label_0x4e980c: ;
    return (DYVal)DYVal();
}

// [0x4e98c0..0x4e98c4]
DYVal hook_or_fn_0x4e98c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4e972c(v8, arg1, arg0[0x30], arg3);
}

// [0x4e98c4..0x4e9990] // Refs: NSMutableArray
DYVal hook_or_fn_0x4e98c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4e9990(arg0, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4e9970;

label_0x4e9914: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4e9924;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4e99c8((*DYVal(v8))[0]);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x4e9958;
    r7 = DYMsg(r5, @selector(containsString:), @"watermark=1");
    if ((r7 & 1)) goto label_0x4e9958;
    r8 = DYMsg(r1, @selector(containsObject:), r5);
    if ((r8 & 1)) goto label_0x4e9958;
    r9 = DYMsg(r1, @selector(addObject:), r5);
    if ((0 + 1) < r3) goto label_0x4e9918;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x4e9914;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4e998c;
    return r1;

label_0x4e998c: ;

label_0x4e9918: ;
label_0x4e9924: ;
label_0x4e9958: ;
label_0x4e9970: ;
    return (DYVal)DYVal();
}

// [0x4e9990..0x4e99c8] // Refs: NSArray
DYVal hook_or_fn_0x4e9990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(0));
}

// [0x4e99c8..0x4e9a00] // Refs: NSString
DYVal hook_or_fn_0x4e99c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(0));
}

// [0x4e9a00..0x4e9ac0] // Refs: NSString
DYVal hook_or_fn_0x4e9a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"bytevc2", @"bytevc1", @"h264"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x4e9a98;

label_0x4e9a48: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4e9a58;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"bytevc2", @"bytevc1", @"h264"]);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"_%@_");
    r4 = DYMsg(arg0, @selector(containsString:), r3);
    if ((r4 & 1)) goto label_0x4e9aa0;
    if ((0 + 1) < r1) goto label_0x4e9a4c;
    r5 = DYMsg(@[@"bytevc2", @"bytevc1", @"h264"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r5) goto label_0x4e9a48;

label_0x4e9a98: ;
    goto label_0x4e9aa4;
    if (stack_chk_guard != v8) goto label_0x4e9abc;
    return 0;

label_0x4e9abc: ;

label_0x4e9a4c: ;
label_0x4e9a58: ;
label_0x4e9aa0: ;
label_0x4e9aa4: ;
    return (DYVal)DYVal();
}

// [0x4e9ac0..0x4e9bf0] // Refs: DKMediaCandidate, NSMutableArray, NSString
DYVal hook_or_fn_0x4e9ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4e9bf0(arg1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x4e9b3c;
    r4 = DYMsg(objc_getClass("DKMediaCandidate"), @selector(candidateWithURLs:tag:), r2, @"watermark_free");
    r5 = DYMsg(r1, @selector(addObject:), r4);

label_0x4e9b3c: ;
    r6 = hook_or_fn_0x4e9bf0(arg0);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x4e9bd8;
    r8 = DYMsg(r6, @selector(firstObject));
    r9 = hook_or_fn_0x4e9e38(r8);
    r10 = DYMsg(r9, @selector(pathExtension));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"url_list.%@");
    r12 = DYMsg(objc_getClass("DKMediaCandidate"), @selector(candidateWithURLs:tag:), r6, r11);
    r13 = DYMsg(r1, @selector(addObject:), r12);
    return r1;

label_0x4e9bd8: ;
    return (DYVal)DYVal();
}

// [0x4e9bf0..0x4e9e38] // Refs: NSMutableArray
DYVal hook_or_fn_0x4e9bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4e98c4(arg0, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r3) goto label_0x4e9ce4;

label_0x4e9c58: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4e9c68;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4e9c68: ;
    r5 = hook_or_fn_0x4e9e38(v8[0]);
    r6 = DYMsg(r5, @selector(hasSuffix:), @".image");
    if ((r6 & 1)) goto label_0x4e9c9c;
    r7 = DYMsg(v8[0], @selector(containsString:), @"dy-water");
    if (!(r7 & 1)) goto label_0x4e9cb0;
    if ((0 + 1) < r3) goto label_0x4e9c5c;
    goto label_0x4e9cd4;

label_0x4e9cb0: ;
    r8 = DYMsg(v8[0], @selector(containsString:), @"-download-webp");
    if ((r8 & 1)) goto label_0x4e9ca4;
    r9 = DYMsg(r1, @selector(addObject:), v8[0]);
    goto label_0x4e9ca4;

label_0x4e9cd4: ;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r10) goto label_0x4e9c58;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x4e9d04: ;
    if (0 == 4) goto label_0x4e9e14;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r12) goto label_0x4e9e08;

label_0x4e9d24: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4e9d34;
    r13 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4e9d34: ;
    r14 = hook_or_fn_0x4e9e38(v8[0]);
    r15 = DYMsg(r14, @selector(pathExtension));
    r16 = DYMsg(r15, @selector(isEqualToString:), @"jpeg");
    if ((r16 & 1)) goto label_0x4e9d7c;
    r17 = DYMsg(r15, @selector(isEqualToString:), @"jpg");
    if (!(r17 & 1)) goto label_0x4e9d84;

label_0x4e9d7c: ;
    goto label_0x4e9dc4;

label_0x4e9d84: ;
    r18 = DYMsg(r15, @selector(isEqualToString:), @"heic");
    if ((r18 & 1)) goto label_0x4e9dc0;
    r19 = DYMsg(r15, @selector(isEqualToString:), @"heif");
    if ((r19 & 1)) goto label_0x4e9dc0;
    r20 = DYMsg(r15, @selector(isEqualToString:), @"png");
    if (!(r20 & 1)) goto label_0x4e9de0;

label_0x4e9dc0: ;
    if (1 != 0) goto label_0x4e9dd4;
    r21 = DYMsg(r11, @selector(addObject:), v8[0]);
    if ((0 + 1) < r12) goto label_0x4e9d28;
    goto label_0x4e9dfc;

label_0x4e9de0: ;
    r22 = DYMsg(r15, @selector(isEqualToString:), @"webp");
    goto label_0x4e9dc4;
    r23 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r23) goto label_0x4e9d24;
    goto label_0x4e9d04;
    if (stack_chk_guard != 2) goto label_0x4e9e34;
    return r11;

label_0x4e9e34: ;

label_0x4e9c5c: ;
label_0x4e9c9c: ;
label_0x4e9ca4: ;
label_0x4e9ce4: ;
label_0x4e9d28: ;
label_0x4e9dc4: ;
label_0x4e9dd4: ;
label_0x4e9dfc: ;
label_0x4e9e08: ;
label_0x4e9e14: ;
    return (DYVal)DYVal();
}

// [0x4e9e38..0x4e9eac] // Refs: NSURL
DYVal hook_or_fn_0x4e9e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0);
    r2 = DYMsg(r1, @selector(path));
    r3 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(lowercaseString));
    return r3;
}

// [0x4e9eac..0x4e9f44] // Refs: DKMediaCandidate, NSArray
DYVal hook_or_fn_0x4e9eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x4e98c4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x4e9f20;
    r3 = DYMsg(objc_getClass("DKMediaCandidate"), @selector(candidateWithURLs:tag:), r1, arg1);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x4e9f24;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4e9f40;
    return NSArray0__struct;

label_0x4e9f40: ;

label_0x4e9f20: ;
label_0x4e9f24: ;
    return (DYVal)DYVal();
}

// [0x4e9f44..0x4ea4ec] // Refs: NSMutableArray, NSMutableSet, NSString
DYVal hook_or_fn_0x4e9f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x110, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"bitrates");
    r5 = hook_or_fn_0x4e9990(r4, v30, @"bitrates", arg3);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r6) goto label_0x4ea15c;

label_0x4ea044: ;

label_0x4ea048: ;
    if ((*DYVal(v8)) == g_data_0x4ea4ec) goto label_0x4ea058;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4ea058: ;
    r8 = hook_or_fn_0x4ea5a8(v8[0]);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"addr");
    r10 = hook_or_fn_0x4ea5a8(r9, @"addr");
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"codec");
    r12 = hook_or_fn_0x4ea5e0(r11, @"codec");
    if (r10 > 0) goto label_0x4ea13c;
    r13 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"key");
    r14 = hook_or_fn_0x4e99c8(r13, @"key");
    r15 = hook_or_fn_0x4e9a00(r14, @"key");
    r16 = DYMsg(r15, @selector(isEqualToString:), @"bytevc2");
    if ((r16 & 1)) goto label_0x4ea13c;
    r17 = DYMsg(r13, @selector(addObject:), r8);
    if ((0 + 1) < r6) goto label_0x4ea048;
    r18 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r18) goto label_0x4ea044;
    r19 = DYMsg((0 + 1), @selector(sortWithOptions:usingComparator:), 16, __global_block_0x4ea620);
    r20 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x110, 16);
    if (!r20) goto label_0x4ea2e8;

label_0x4ea198: ;

label_0x4ea19c: ;
    if ((*DYVal(v8)) == (*DYVal(r16))) goto label_0x4ea1ac;
    r21 = DYCallSDK(objc_enumerationMutation);

label_0x4ea1ac: ;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"addr");
    r23 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"codec");
    r24 = hook_or_fn_0x4ea5e0(r23, @"codec");
    r25 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"w");
    r26 = hook_or_fn_0x4ea5e0(r25, @"w");
    r27 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"h");
    r28 = hook_or_fn_0x4ea5e0(r27, @"h");
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"gear");
    r30 = hook_or_fn_0x4e99c8(r29, @"gear");
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %lldx%lld %@");
    return (DYVal(&local_0xe0[0x10]))(&local_0xe0, r22, r31);
    if ((0 + 1) < r20) goto label_0x4ea19c;
    r32 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x110, 16);
    if (r32) goto label_0x4ea198;
    r33 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"h264");
    r34 = hook_or_fn_0x4ea5a8(r33, r22, @"h264", &local_0x110);
    if (!r34) goto label_0x4ea398;
    r35 = DYMsg(r34, @selector(objectForKeyedSubscript:), @"w");
    r36 = hook_or_fn_0x4ea5e0(r35, r22, @"w", &local_0x110);
    r37 = DYMsg(r34, @selector(objectForKeyedSubscript:), @"h");
    r38 = hook_or_fn_0x4ea5e0(r37, r22, @"h", &local_0x110);
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"play_addr_h264 %lldx%lld");
    return (DYVal(&local_0xe0[0x10]))(&local_0xe0, r34, r39, &local_0x110);

label_0x4ea398: ;
    r40 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"play");
    r41 = hook_or_fn_0x4ea5a8(r40, @"play");
    r42 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"key");
    r43 = hook_or_fn_0x4e99c8(r42, @"key");
    r44 = hook_or_fn_0x4e9a00(r43, @"key");
    if (!r41) goto label_0x4ea4a4;
    r45 = DYMsg(r44, @selector(isEqualToString:), @"bytevc2");
    if ((r45 & 1)) goto label_0x4ea4a4;
    r46 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"w");
    r47 = hook_or_fn_0x4ea5e0(r46, @"w");
    r48 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"h");
    r49 = hook_or_fn_0x4ea5e0(r48, @"h");
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"play_addr %@ %lldx%lld");
    return (DYVal(&local_0xe0[0x10]))(&local_0xe0, r41, r50);
    if (stack_chk_guard != &local_0xe0[0x10]) goto label_0x4ea4e8;
    return r1;

label_0x4ea4e8: ;

label_0x4ea13c: ;
label_0x4ea15c: ;
label_0x4ea2e8: ;
label_0x4ea4a4: ;
    return (DYVal)DYVal();
}

// [0x4ea4ec..0x4ea5a8] // Refs: DKMediaCandidate
DYVal hook_or_fn_0x4ea4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"urls");
    r2 = hook_or_fn_0x4e98c4(r1, arg1, @"urls", arg3);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x4ea598;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(arg0[0x20], @selector(containsObject:), r4);
    if ((r5 & 1)) goto label_0x4ea598;
    r6 = DYMsg(r2, @selector(firstObject));
    r7 = DYMsg(arg0[0x20], @selector(addObject:), r6);
    r8 = DYMsg(objc_getClass("DKMediaCandidate"), @selector(candidateWithURLs:tag:), r2, arg2);
    r9 = DYMsg(arg0[0x28], @selector(addObject:), r8);
    return arg2;

label_0x4ea598: ;
    return (DYVal)DYVal();
}

// [0x4ea5a8..0x4ea5e0] // Refs: NSDictionary
DYVal hook_or_fn_0x4ea5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(0));
}

// [0x4ea5e0..0x4ea620]
DYVal hook_or_fn_0x4ea5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ea60c;
    r2 = DYMsg(arg0, @selector(longLongValue));
    goto label_0x4ea610;

label_0x4ea60c: ;
    return 0;

label_0x4ea610: ;
    return (DYVal)DYVal();
}

// [0x4ea620..0x4ea720] // GlobalBlock struct @ 0x751410
DYVal __global_block_invoke_0x4ea620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"addr");
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"gear");
    r3 = hook_or_fn_0x4ea720(r1, r2, @"gear", arg3);
    r4 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"addr");
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"gear");
    r6 = hook_or_fn_0x4ea720(r4, r5, @"gear", arg3);
    if (r3 != r6) goto label_0x4ea704;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"bitrate");
    r8 = hook_or_fn_0x4ea5e0(r7, r5, @"bitrate", arg3);
    r9 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"bitrate");
    r10 = hook_or_fn_0x4ea5e0(r9, r5, @"bitrate", arg3);
    goto label_0x4ea70c;

label_0x4ea704: ;
    return ((r10 > r8) ? -1 : (-1 + 1));

label_0x4ea70c: ;
    return (DYVal)DYVal();
}

// [0x4ea720..0x4ea7a8]
DYVal hook_or_fn_0x4ea720(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"w");
    r2 = hook_or_fn_0x4ea5e0(r1, arg1, @"w", arg3);
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"h");
    r4 = hook_or_fn_0x4ea5e0(r3, arg1, @"h", arg3);
    if (arg0 > 0) goto label_0x4ea798;
    r5 = hook_or_fn_0x4ea5e0(arg1, arg1, @"h", arg3);
    return arg0;

label_0x4ea798: ;
    return (DYVal)DYVal();
}

// [0x4ea7a8..0x4ea834]
DYVal hook_or_fn_0x4ea7a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"type");
    r2 = hook_or_fn_0x4ea5e0(r1, arg1, @"type", arg3);
    if (r2 != 0x44) goto label_0x4ea81c;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"images");
    r4 = hook_or_fn_0x4e9990(r3, arg1, @"images", arg3);
    r5 = DYMsg(r4, @selector(count));
    goto label_0x4ea820;

label_0x4ea81c: ;
    return 0;

label_0x4ea820: ;
    return (DYVal)DYVal();
}

// [0x4ea834..0x4ea998] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4ea834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"urls");
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"free");
    r3 = hook_or_fn_0x4e9ac0(r1, r2, @"free", arg3);
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clip");
    r5 = hook_or_fn_0x4ea5a8(r4, r2, @"clip", arg3);
    if (!r5) goto label_0x4ea8dc;
    r6 = hook_or_fn_0x4e9f44(r5, r2, @"clip", arg3);
    goto label_0x4ea8e0;
    r7 = NSArray0__struct.count;
    if (!r7) goto label_0x4ea91c;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clipType");
    r9 = hook_or_fn_0x4ea5e0(r8, r2, @"clipType", arg3);
    if (r9 != 4) goto label_0x4ea91c;
    goto label_0x4ea964;
    r10 = NSArray0__struct.count;
    if (!r10) goto label_0x4ea950;
    r11 = DYMsg(r3, @selector(count));
    if (!r11) goto label_0x4ea950;
    r12 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), 2, r3);
    r13 = DYMsg(r12, @selector(setPaired:), NSArray0__struct);
    goto label_0x4ea97c;
    r14 = DYMsg(r3, @selector(count));
    if (!r14) goto label_0x4ea978;

label_0x4ea964: ;
    r15 = DYMsg(v0, @selector(itemWithKind:primary:), v2, v3);
    goto label_0x4ea97c;

label_0x4ea978: ;
    return 0;

label_0x4ea8dc: ;
label_0x4ea8e0: ;
label_0x4ea91c: ;
label_0x4ea950: ;
label_0x4ea97c: ;
    return (DYVal)DYVal();
}

// [0x4ea998..0x4eab40] // Refs: NSMutableArray
DYVal hook_or_fn_0x4ea998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"images");
    r2 = hook_or_fn_0x4e9990(r1, arg1, @"images", arg3);
    r3 = hook_or_fn_0x4ea7a8(arg0, arg1, @"images", arg3);
    if (!r3) goto label_0x4eaa64;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!arg1) goto label_0x4eaa6c;
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x4eaa5c;

label_0x4eaa08: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4eaa18;
    r6 = DYCallSDK(objc_enumerationMutation, r2);
    r7 = hook_or_fn_0x4ea5a8((*DYVal(v8))[0]);
    r8 = hook_or_fn_0x4ea834(r7);
    if (!r8) goto label_0x4eaa44;
    r9 = DYMsg(r4, @selector(addObject:), r8);
    if ((0 + 1) < r5) goto label_0x4eaa0c;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x4eaa08;

label_0x4eaa5c: ;
    goto label_0x4eab1c;
    goto label_0x4eab20;
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"images");
    r12 = hook_or_fn_0x4e9990(r11, @"images");
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x4eaad4;
    r14 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"currentIndex");
    r15 = hook_or_fn_0x4ea5e0(r14, @"currentIndex");
    r16 = DYMsg(r2, @selector(objectAtIndexedSubscript:), (((((r15 > 1) ? r15 : (0 + 1)) < r13) ? ((r15 > 1) ? r15 : (0 + 1)) : r13) - 1));
    r17 = hook_or_fn_0x4ea5a8(r16, (((((r15 > 1) ? r15 : (0 + 1)) < r13) ? ((r15 > 1) ? r15 : (0 + 1)) : r13) - 1));
    r18 = hook_or_fn_0x4ea834(r17, (((((r15 > 1) ? r15 : (0 + 1)) < r13) ? ((r15 > 1) ? r15 : (0 + 1)) : r13) - 1));
    if (!r18) goto label_0x4eab18;
    r19 = DYMsg(NSArray0__struct, @selector(addObject:), r18);

label_0x4eab18: ;

label_0x4eab1c: ;
    if (stack_chk_guard != v8) goto label_0x4eab3c;
    return NSArray0__struct;

label_0x4eab3c: ;

label_0x4eaa0c: ;
label_0x4eaa18: ;
label_0x4eaa44: ;
label_0x4eaa64: ;
label_0x4eaa6c: ;
label_0x4eaad4: ;
label_0x4eab20: ;
    return (DYVal)DYVal();
}

// [0x4eab40..0x4ead04] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4eab40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = hook_or_fn_0x4ea7a8(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4eab68;
    goto label_0x4eacf4;

label_0x4eab68: ;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"video");
    r3 = hook_or_fn_0x4ea5a8(r2, @"video");
    if (!r3) goto label_0x4eabb0;
    r4 = hook_or_fn_0x4e9f44(r3, @"video");
    goto label_0x4eabb4;
    r5 = NSArray0__struct.count;
    if (!r5) goto label_0x4eac64;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"animated");
    r7 = DYMsg(r6, @selector(boolValue));
    if (!r7) goto label_0x4eac70;
    r8 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"cover");
    r9 = hook_or_fn_0x4ea5a8(r8, @"cover");
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"urls");
    r11 = hook_or_fn_0x4e9ac0(r10, 0, @"urls");
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x4eac6c;
    r13 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), 2, r11);
    r14 = DYMsg(r13, @selector(setPaired:), NSArray0__struct);
    goto label_0x4eace8;

label_0x4eac64: ;
    goto label_0x4eacec;
    r15 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), 0, NSArray0__struct);
    r16 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"music");
    r17 = hook_or_fn_0x4ea5a8(r16, @"music", NSArray0__struct);
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"urls");
    r19 = hook_or_fn_0x4e9eac(r18, @"music", @"urls", NSArray0__struct);
    r20 = DYMsg(r15, @selector(setMusic:), r19);
    return r15;

label_0x4eabb0: ;
label_0x4eabb4: ;
label_0x4eac6c: ;
label_0x4eac70: ;
label_0x4eace8: ;
label_0x4eacec: ;
label_0x4eacf4: ;
    return (DYVal)DYVal();
}

// [0x4ead04..0x4eadf4] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4ead04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x4ea7a8(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ead2c;
    goto label_0x4eade4;

label_0x4ead2c: ;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"video");
    r3 = hook_or_fn_0x4ea5a8(r2, @"video");
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"cover");
    r5 = hook_or_fn_0x4ea5a8(r4, @"cover");
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"urls");
    r7 = hook_or_fn_0x4e9ac0(r6, 0, @"urls");
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x4eaddc;
    r9 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), 1, r7);
    goto label_0x4eade0;

label_0x4eaddc: ;
    return 0;

label_0x4eade0: ;
label_0x4eade4: ;
    return (DYVal)DYVal();
}

// [0x4eadf4..0x4eaf10] // Refs: DKMediaSaveItem, NSString
DYVal hook_or_fn_0x4eadf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"music");
    r2 = hook_or_fn_0x4ea5a8(r1, arg1, @"music", arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"urls");
    r4 = hook_or_fn_0x4e9eac(r3, @"music", @"urls", arg3);
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x4eaed8;
    r6 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), 4, r4);
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"desc");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"desc", r4);
    if (!(r9 & 1)) goto label_0x4eaee0;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"desc");
    goto label_0x4eaee4;

label_0x4eaed8: ;
    goto label_0x4eaefc;

label_0x4eaee0: ;
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x4eaef8;
    r12 = DYMsg(0, @selector(setSuggestedName:), 0);
    return 0;

label_0x4eaee4: ;
label_0x4eaef8: ;
label_0x4eaefc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKMediaSaveTask

@implementation DKMediaSaveTask

// [0x4e5444..0x4e5934]
- (void)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x108, local_0x30, local_0x58, local_0x8, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = DYCallSDK(NSTemporaryDirectory, self, v30);
    r2 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r3 = DYMsg(r2, @selector(UUIDString));
    r4 = DYMsg(@"DYinsMediaDownload", @selector(stringByAppendingPathComponent:), r3);
    r5 = DYMsg(r1, @selector(stringByAppendingPathComponent:), r4);
    r6 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:isDirectory:), r5, 1);
    r7 = DYMsg(self, @selector(setDirectory:), r6);
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(self, @selector(directory));
    r10 = DYMsg(r8, @selector(createDirectoryAtURL:withIntermediateDirectories:attributes:error:), r9, 1, 0, 0);
    r11 = DYMsg(self, @selector(directory));
    r12 = DYMsg(DYMsg(objc_getClass("DKMediaDownloader"), @selector(alloc)), @selector(initWithDirectory:), r11);
    r13 = DYMsg(self, @selector(setDownloader:), r12);
    r14 = DYMsg(self, @selector(setFetchingIndex:), -1);
    r15 = DYMsg(self, @selector(setAudioOnly:), 1);
    r16 = DYMsg(self, @selector(items));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x108, 16);
    if (!r17) goto label_0x4e560c;

label_0x4e55b4: ;
    if ((*DYVal(v8)) == objc_getClass("DITopDropCustomizeVC")) goto label_0x4e55c4;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x4e55c4: ;
    r19 = DYMsg(self, @selector(audioOnly));
    if (!r19) goto label_0x4e55e8;
    r20 = DYMsg(v8[0], @selector(kind));
    goto label_0x4e55ec;

label_0x4e55e8: ;

label_0x4e55ec: ;
    r21 = DYMsg(self, @selector(setAudioOnly:), v2);
    if ((0 + 1) < r17) goto label_0x4e55b8;
    r22 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x108, 16);
    if (r22) goto label_0x4e55b4;
    r23 = DYMsg(self, @selector(items));
    r24 = DYMsg(r23, @selector(count));
    if (r24 < 2) goto label_0x4e56a0;
    r25 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe8), 16);
    if (!r25) goto label_0x4e5694;

label_0x4e5654: ;

label_0x4e5658: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4e5668;
    r26 = DYCallSDK(objc_enumerationMutation, r23);

label_0x4e5668: ;
    r27 = DYMsg(v8[0], @selector(kind));
    if (r27 != 1) goto label_0x4e56d8;
    if ((0 + 1) < r25) goto label_0x4e5658;
    r28 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe8), 16);
    if (r28) goto label_0x4e5654;
    goto label_0x4e56e8;

label_0x4e56a0: ;
    r29 = DYMsg(r23, @selector(firstObject));
    r30 = DYMsg(r29, @selector(kind));
    if ((r30 - 1) > 3) goto label_0x4e56e4;
    goto label_0x4e56e8;
    goto label_0x4e56e8;

label_0x4e56e4: ;
    r31 = DYMsg(self, @selector(setScene:), 0);
    *&local_0xc0 = /* weak */ self;
    r32 = DYMsg(self, @selector(scene));
    r33 = DYMsg(self, @selector(windowScene));
    r34 = DYMsg(DYMsg(objc_getClass("DKMediaSaveHUD"), @selector(alloc)), @selector(initWithScene:windowScene:onCancel:), r32, r33, &local_0x58);
    r35 = DYMsg(self, @selector(setHud:), r34);
    r36 = DYMsg(self, @selector(hud));
    r37 = DYMsg(self, @selector(progressTitle));
    r38 = DYMsg(self, @selector(progressFraction));
    r39 = DYMsg(r36, @selector(showProgress:fraction:), r37, r33);
    r40 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x30, &local_0x58);
    r41 = DYMsg(self, @selector(setTimer:), r40);
    r42 = DYMsg(self, @selector(audioOnly));
    if (!r42) goto label_0x4e5818;
    r43 = DYMsg(self, @selector(next));
    goto label_0x4e58bc;

label_0x4e5818: ;
    r44 = DYMsg(objc_getClass("PHPhotoLibrary"), @selector(authorizationStatusForAccessLevel:), 1);
    if ((r44 - 3) < 2) goto label_0x4e58a0;
    if (r44) goto label_0x4e58a0;
    r45 = DYMsg(objc_getClass("PHPhotoLibrary"), @selector(requestAuthorizationForAccessLevel:handler:), 1, (v29 - 0xe8));
    goto label_0x4e58b4;

label_0x4e58a0: ;
    r46 = (v8)(&local_0x8, (v8 < 2));
    if (stack_chk_guard != v8) goto label_0x4e58e0;
    return;

label_0x4e58e0: ;
    goto label_0x4e58f4;
    goto label_0x4e5920;
    goto label_0x4e5920;
    goto label_0x4e5924;
    goto label_0x4e5924;
    goto label_0x4e5930;
    r47 = __Unwind_Resume(&local_0xc0);

label_0x4e55b8: ;
label_0x4e560c: ;
label_0x4e5694: ;
label_0x4e56d8: ;
label_0x4e56e8: ;
label_0x4e58b4: ;
label_0x4e58bc: ;
label_0x4e58f4: ;
label_0x4e5920: ;
label_0x4e5924: ;
label_0x4e5930: ;
    return;
}

// [0x4e5934..0x4e59c8]
- (id)progressTitle {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(self, @selector(audioOnly));
    if (!(r1 & 1)) goto label_0x4e5960;
    goto label_0x4e59c0;

label_0x4e5960: ;
    r2 = DYMsg(self, @selector(items));
    r3 = DYMsg(r2, @selector(count));
    if (r3 >= 2) goto label_0x4e598c;
    goto label_0x4e59c0;

label_0x4e598c: ;
    r4 = DYMsg(self, @selector(index));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"正在保存 %lu/%lu");

label_0x4e59c0: ;
    return v0;
}

// [0x4e59c8..0x4e5a60]
- (double)progressFraction {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x4e5a54;
    r3 = DYMsg(self, @selector(fetchingIndex));
    r4 = DYMsg(self, @selector(index));
    if (r3 != r4) goto label_0x4e5a30;
    r5 = DYMsg(self, @selector(downloader));
    r6 = DYMsg(r5, @selector(fraction));
    r7 = DYMsg(self, @selector(index));
    goto label_0x4e5a58;

label_0x4e5a54: ;

label_0x4e5a58: ;
    return d0;

label_0x4e5a30: ;
    return (double)DYVal();
}

// [0x4e5a60..0x4e5acc]
- (id)successTitle {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(saved));
    if (r1 < 2) goto label_0x4e5a98;
    r2 = DYMsg(self, @selector(saved));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已保存 %lu 项");
    goto label_0x4e5ac4;

label_0x4e5a98: ;
    r4 = DYMsg(self, @selector(scene));
    if ((r4 - 1) > 4) goto label_0x4e5abc;
    goto label_0x4e5ac4;

label_0x4e5abc: ;

label_0x4e5ac4: ;
    return v0;
}

// [0x4e5acc..0x4e5b00]
- (void)cancel {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(setCancelled:), 1);
    r2 = DYMsg(self, @selector(downloader));
    r3 = DYMsg(r2, @selector(cancel));
    return;
}

// [0x4e5b00..0x4e5b2c]
- (void)next {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x4e5b2c..0x4e5b6c]
- (void)savePhoto:(id)savePhoto done:(id /* block */)done {
    DYVal r1, r2;
    r1 = DYMsg(savePhoto, @selector(kind));
    r2 = DYMsg(self, @selector(downloadPhoto:preferGIF:done:), savePhoto, (r1 == 3), done);
    return;
}

// [0x4e5b6c..0x4e5c80]
- (void)downloadPhoto:(id)downloadPhoto preferGIF:(BOOL)preferGIF done:(id /* block */)done {
    DYVal r1, r2, r3, r4, r6, tmp5;
    DYVal local_0x48, local_0x8;
    r1 = DYMsg(self, @selector(cancelled));
    if (!r1) goto label_0x4e5bb0;
    r2 = (done[0x10])(done, @"已取消", 0, preferGIF);
    goto label_0x4e5c70;

label_0x4e5bb0: ;
    r3 = DYMsg(self, @selector(downloader));
    r4 = DYMsg(downloadPhoto, @selector(primary));
    tmp5 = ((preferGIF != 0) ? DYVal(@"image/gif" ) : DYVal(@"image/heic,image/heif,image/webp,image/jpeg,image/*;q=0.8,*/*;q=0.5"));
    r6 = DYMsg(r3, @selector(fetch:accept:validate:completion:), r4, tmp5, &local_0x48, &local_0x8);
    return;

label_0x4e5c70: ;
    return;
}

// [0x4e5c80..0x4e5d1c]
- (void)saveVideo:(id)saveVideo done:(id /* block */)done {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(downloader));
    r2 = DYMsg(saveVideo, @selector(primary));
    r3 = DYMsg(r1, @selector(fetch:accept:validate:completion:), r2, 0, __global_block_0x4e7de0, &local_0x8);
    return;
}

// [0x4e5d1c..0x4e5dc0]
- (void)saveLivePhoto:(id)saveLivePhoto done:(id /* block */)done {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(downloader));
    r2 = DYMsg(saveLivePhoto, @selector(primary));
    r3 = DYMsg(r1, @selector(fetch:accept:validate:completion:), r2, @"image/heic,image/heif,image/webp,image/jpeg,image/*;q=0.8,*/*;q=0.5", __global_block_0x4e7750, &local_0x8);
    return;
}

// [0x4e5dc0..0x4e5e58]
- (void)shareAudio:(id)shareAudio done:(id /* block */)done {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(downloader));
    r2 = DYMsg(shareAudio, @selector(primary));
    r3 = DYMsg(r1, @selector(fetch:accept:validate:completion:), r2, 0, 0, &local_0x8);
    return;
}

// [0x4e5e58..0x4e6098]
- (void)finish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setTimer:), 0);
    r4 = DYMsg(self, @selector(downloader));
    r5 = DYMsg(r4, @selector(cancel));
    r6 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r7 = DYMsg(self, @selector(directory));
    r8 = DYMsg(r6, @selector(removeItemAtURL:error:), r7, 0);
    r9 = DYMsg(self, @selector(cancelled));
    if (!r9) goto label_0x4e5f00;
    r10 = DYMsg(self, @selector(saved));
    if (!r10) goto label_0x4e5f74;
    r11 = DYMsg(self, @selector(saved));
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已保存 %lu 项");
    goto label_0x4e5f78;

label_0x4e5f00: ;
    r13 = DYMsg(self, @selector(failed));
    if (!r13) goto label_0x4e5fd0;
    r14 = DYMsg(self, @selector(saved));
    if (!r14) goto label_0x4e6034;
    r15 = DYMsg(self, @selector(saved));
    r16 = DYMsg(self, @selector(failed));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已保存 %lu 项，失败 %lu 项");
    r18 = DYMsg(self, @selector(hud));
    r19 = DYMsg(self, @selector(lastError));
    r20 = DYMsg(r18, @selector(showResult:title:subtitle:), 3, r17, r19);
    goto label_0x4e5fb0;

label_0x4e5f74: ;

label_0x4e5f78: ;
    r21 = DYMsg(r19, @selector(hud));
    r22 = DYMsg(r19, @selector(audioOnly));
    r23 = DYMsg(r21, @selector(showResult:title:subtitle:), 2, ((r22 != 0) ? DYVal(@"已取消下载" ) : DYVal(@"已取消保存")), 0);

label_0x4e5fb0: ;

label_0x4e5fb4: ;

label_0x4e5fbc: ;
    g_data_0x88bd38 = 0;
    return;

label_0x4e5fd0: ;
    r24 = DYMsg(r19, @selector(audioOnly));
    if ((r24 & 1)) goto label_0x4e6014;
    r25 = DYMsg(r19, @selector(hud));
    r26 = DYMsg(r19, @selector(successTitle));
    r27 = DYMsg(r25, @selector(showResult:title:subtitle:), 1, r26, 0);
    r28 = DYMsg(r19, @selector(saved));
    if (!r28) goto label_0x4e5fbc;
    r29 = DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(new));
    r30 = DYMsg(r29, @selector(notificationOccurred:), 0);
    goto label_0x4e5fb8;

label_0x4e6034: ;
    r31 = DYMsg(r19, @selector(hud));
    r32 = DYMsg(r19, @selector(audioOnly));
    r33 = DYMsg(r19, @selector(lastError));
    r34 = DYMsg(r31, @selector(showResult:title:subtitle:), 3, ((r32 != 0) ? DYVal(@"下载失败" ) : DYVal(@"保存失败")), ((r33 == 0) ? DYVal(@"未知原因" ) : DYVal(r33)));
    goto label_0x4e5fb4;

label_0x4e5fb8: ;
label_0x4e6014: ;
    return;
}

// [0x4e6098..0x4e609c]
- (id)items {
    return self->_items;
}

// [0x4e609c..0x4e60a0]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x4e60a0..0x4e60a4]
- (id)source {
    return self->_source;
}

// [0x4e60a4..0x4e60a8]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x4e60a8..0x4e60ac]
- (id)directory {
    return self->_directory;
}

// [0x4e60ac..0x4e60c8]
- (void)setDirectory:(id)directory {
    self->_directory = directory;
    return;
}

// [0x4e60c8..0x4e60cc]
- (id)downloader {
    return self->_downloader;
}

// [0x4e60cc..0x4e60e8]
- (void)setDownloader:(id)downloader {
    self->_downloader = downloader;
    return;
}

// [0x4e60e8..0x4e60ec]
- (id)timer {
    return self->_timer;
}

// [0x4e60ec..0x4e6108]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x4e6108..0x4e610c]
- (NSUInteger)index {
    return self->_index;
}

// [0x4e610c..0x4e6110]
- (void)setIndex:(NSUInteger)index {
    self->_index = index;
    return;
}

// [0x4e6110..0x4e6114]
- (NSUInteger)saved {
    return self->_saved;
}

// [0x4e6114..0x4e6118]
- (void)setSaved:(NSUInteger)saved {
    self->_saved = saved;
    return;
}

// [0x4e6118..0x4e611c]
- (NSUInteger)failed {
    return self->_failed;
}

// [0x4e611c..0x4e6120]
- (void)setFailed:(NSUInteger)failed {
    self->_failed = failed;
    return;
}

// [0x4e6120..0x4e6124]
- (NSInteger)fetchingIndex {
    return self->_fetchingIndex;
}

// [0x4e6124..0x4e6128]
- (void)setFetchingIndex:(NSInteger)fetchingIndex {
    self->_fetchingIndex = fetchingIndex;
    return;
}

// [0x4e6128..0x4e612c]
- (id)lastError {
    return self->_lastError;
}

// [0x4e612c..0x4e6130]
- (void)setLastError:(id)lastError {
    self->_lastError = lastError;
    return;
}

// [0x4e6130..0x4e6138]
- (BOOL)cancelled {
    return self->_cancelled;
}

// [0x4e6138..0x4e613c]
- (void)setCancelled:(BOOL)cancelled {
    self->_cancelled = cancelled;
    return;
}

// [0x4e613c..0x4e6140]
- (BOOL)audioOnly {
    return self->_audioOnly;
}

// [0x4e6140..0x4e6144]
- (void)setAudioOnly:(BOOL)audioOnly {
    self->_audioOnly = audioOnly;
    return;
}

// [0x4e6144..0x4e6148]
- (NSInteger)scene {
    return self->_scene;
}

// [0x4e6148..0x4e614c]
- (void)setScene:(NSInteger)scene {
    self->_scene = scene;
    return;
}

// [0x4e614c..0x4e6160]
- (id)windowScene {
    return self->_windowScene;
}

// [0x4e6160..0x4e6164]
- (void)setWindowScene:(id)windowScene {
    self->_windowScene = windowScene;
    return;
}

// [0x4e6164..0x4e6168]
- (id)hud {
    return self->_hud;
}

// [0x4e6168..0x4e6184]
- (void)setHud:(id)hud {
    self->_hud = hud;
    return;
}


@end
