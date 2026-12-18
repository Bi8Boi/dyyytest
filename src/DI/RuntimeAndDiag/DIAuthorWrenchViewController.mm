// ============================================================================
//  DIAuthorWrenchViewController.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIAuthorWrenchViewController : UIViewController
//  Layout    : Binary Class @ 0x8870f0 | Instance Size: 56 bytes
//  Members   : 8 ivars, 8 properties, 28 methods, 31 helper/hook funcs
//  Class Refs: DIAuthorWrenchOverlayView, DIWrenchCaptureContext, NSArray, NSBundle, NSCharacterSet, NSData, NSDate, NSDictionary (+37 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3768b8..0x376960]
DYVal hook_or_fn_0x3768b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x379d1c(v30, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x376920;

label_0x3768f0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x376900;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if ((r4 & 1)) goto label_0x37693c;
    if ((0 + 1) < r2) goto label_0x3768f4;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x3768f0;
    r6 = DYMsg(r1, @selector(firstObject));
    goto label_0x376944;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x37695c;
    return r6;

label_0x37695c: ;

label_0x3768f4: ;
label_0x376900: ;
label_0x376920: ;
label_0x37693c: ;
label_0x376944: ;
    return (DYVal)DYVal();
}

// [0x376960..0x377770] // Refs: DIWrenchCaptureContext, NSArray, NSBundle, NSData
DYVal hook_or_fn_0x376960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132;
    DYVal local_0x120, local_0x168, local_0x1a8, local_0x1e8, local_0x1f8, local_0x208, local_0x228, local_0x248, local_0x278, local_0x2a8, local_0x328, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v3, v30, v8;
    r1 = DYMsg(objc_getClass("DIWrenchCaptureContext"), @selector(new));
    r2 = DYMsg(r1, @selector(setCaptureTag:), ((arg2 == 0) ? DYVal(@"page" ) : DYVal(arg2)));
    r3 = hook_or_fn_0x379d1c(r2, arg1, ((arg2 == 0) ? DYVal(@"page" ) : DYVal(arg2)), v30);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r10 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r11 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r12 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r13 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r14 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a8, 16);
    if (!r14) goto label_0x376d74;

label_0x376acc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x376ae0;
    r15 = DYCallSDK(objc_enumerationMutation, r3);

label_0x376ae0: ;
    r16 = hook_or_fn_0x379e80(v8[0]);
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r18 = DYMsg(v8[0], @selector(frame));
    r19 = hook_or_fn_0x379eb0(r18, @"%p");
    r20 = DYMsg(v8[0], @selector(windowLevel));
    r21 = hook_or_fn_0x379fcc(r20, @"%p");
    r22 = DYMsg(v8[0], @selector(isKeyWindow));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r22);
    r24 = DYMsg(v8[0], @selector(rootViewController));
    if (!r24) goto label_0x376c00;
    r25 = DYMsg(v8[0], @selector(rootViewController));
    r26 = hook_or_fn_0x379e80(r25, r22);
    goto label_0x376c04;

label_0x376c04: ;
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x278, &local_0x248, 6);
    r28 = DYMsg(r4, @selector(addObject:), r27);
    if (!r24) goto label_0x376c40;
    r29 = hook_or_fn_0x379ff0(v8[0], 0, r27, &local_0x248);
    r30 = DYMsg(r5, @selector(addObject:), r29);
    r31 = hook_or_fn_0x37a380(v8[0], 0, r9, &local_0x248);
    r32 = hook_or_fn_0x37a8ec(v8[0], r13, r9, &local_0x248);
    r33 = DYMsg(v8[0], @selector(rootViewController));
    r34 = hook_or_fn_0x37a99c(r33, r13, r12, &local_0x248);
    r35 = DYMsg(v8[0], @selector(rootViewController));
    if (!r35) goto label_0x376d50;
    r36 = hook_or_fn_0x379e80(v8[0], r13, r12, &local_0x248);
    r37 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r38 = DYMsg(r10, @selector(appendFormat:), @"Window %@ %@\n");
    r39 = DYMsg(v8[0], @selector(rootViewController));
    r40 = hook_or_fn_0x37aaa4(r39, 1, r10, r11);

label_0x376d50: ;
    if ((0 + 1) < r14) goto label_0x376ad0;
    r41 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a8, 16);
    if (r41) goto label_0x376acc;
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!arg1) goto label_0x376df0;

label_0x376da4: ;
    if (0 >= 0x64) goto label_0x376df0;
    r43 = hook_or_fn_0x37b0bc(arg1, 0, (0 == 0));
    r44 = DYMsg(r42, @selector(addObject:), r43);
    r45 = DYMsg(arg1, @selector(superview));
    if (r45) goto label_0x376da4;

label_0x376df0: ;
    r46 = hook_or_fn_0x37af88(arg1);
    r47 = hook_or_fn_0x37b00c(r46);
    if (!arg1) goto label_0x376e58;
    r48 = hook_or_fn_0x37b0bc(arg1, 0, 1);
    goto label_0x376e5c;

label_0x376e5c: ;
    if (!r46) goto label_0x376ee4;
    r49 = hook_or_fn_0x379e80(r46);
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r51 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1f8, &local_0x1e8, 2);
    goto label_0x376ee8;

label_0x376ee4: ;

label_0x376ee8: ;
    r52 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x228, &local_0x208, 4);
    r53 = DYMsg(r1, @selector(setSelectedViewJSON:), r52);
    if (!r46) goto label_0x376f38;

label_0x376f38: ;
    if (!arg1) goto label_0x376f44;
    r54 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r55 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r56 = hook_or_fn_0x37c30c(r55);
    r57 = DYMsg(r1, @selector(captureTag));
    r58 = DYMsg(r54, @selector(bundleIdentifier));
    r59 = DYMsg(r54, @selector(infoDictionary));
    r60 = DYMsg(r59, @selector(objectForKeyedSubscript:), @"CFBundleShortVersionString");
    r61 = DYMsg(r54, @selector(infoDictionary));
    r62 = DYMsg(r61, @selector(objectForKeyedSubscript:), DYVal(kCFBundleVersionKey));
    r63 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r64 = DYMsg(r63, @selector(systemVersion));
    r65 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r66 = DYMsg(r65, @selector(bounds));
    r67 = hook_or_fn_0x379eb0(r66, DYVal(kCFBundleVersionKey));
    r68 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a8, &local_0x168, 8);
    r69 = DYMsg(r1, @selector(setMetadata:), r68);
    r70 = DYMsg(r1, @selector(setWindowsJSON:), r4);
    r71 = DYMsg(r1, @selector(setViewTreeJSON:), r5);
    r72 = DYMsg(r1, @selector(setViewTreeText:), r9);
    r73 = DYMsg(r1, @selector(setViewControllersText:), r10);
    r74 = DYMsg(r1, @selector(setLayersJSON:), r6);
    r75 = DYMsg(r13, @selector(allObjects));
    r76 = DYMsg(r1, @selector(setPageClassNames:), r75);
    r77 = hook_or_fn_0x379d1c(arg0, r75, &local_0x168);
    r78 = DYMsg(r77, @selector(sortedArrayUsingComparator:), __global_block_0x37fcb8);
    r79 = DYMsg(r78, @selector(count));
    if (r79) goto label_0x377218;
    r80 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x328, 1);
    r81 = DYMsg(arg0, @selector(bounds));
    r82 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 0, &local_0x328, 1);
    r83 = DYMsg(r80, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf0), 16);
    if (!r83) goto label_0x3772a4;

label_0x377240: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x377250;
    r84 = DYCallSDK(objc_enumerationMutation, r80);

label_0x377250: ;
    r85 = DYMsg(v8[0], @selector(bounds));
    r86 = DYMsg(v8[0], @selector(drawViewHierarchyInRect:afterScreenUpdates:), 0, v3);
    if ((r86 & 1)) goto label_0x37728c;
    r87 = DYMsg(v8[0], @selector(layer));
    r88 = DYCallSDK(UIGraphicsGetCurrentContext, r87, 0);
    r89 = DYMsg(r87, @selector(renderInContext:), r88);
    if ((0 + 1) < r83) goto label_0x377244;
    r90 = DYMsg(r80, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf0), 16);
    if (r90) goto label_0x377240;
    r91 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext, r80, &local_0x120, (v29 - 0xf0));
    r92 = DYCallSDK(UIGraphicsEndImageContext, r91, &local_0x120, (v29 - 0xf0));
    if (!r91) goto label_0x3772d4;
    r93 = DYCallSDK(UIImagePNGRepresentation, r91, &local_0x120, (v29 - 0xf0));
    goto label_0x3772e4;
    r94 = DYMsg(objc_getClass("NSData"), @selector(data));

label_0x3772e4: ;
    r95 = DYMsg(r1, @selector(setScreenshotPNG:), v0);
    r96 = hook_or_fn_0x37329c(v0, v0);
    r97 = DYMsg(r1, @selector(setDyinsDiagnosticsJSON:), ((r96 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r96)));
    r98 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r99 = DYMsg(r98, @selector(appendFormat:), @"===== DYins 作者排障全栈探针 (v%@) =====\n");
    r100 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r101 = DYMsg(r98, @selector(appendFormat:), @"时间: %@\n");
    r102 = hook_or_fn_0x3812a4(r100, @"时间: %@\n");
    r103 = hook_or_fn_0x380e08(r102, @"时间: %@\n");
    r104 = hook_or_fn_0x47c758(r103, @"时间: %@\n");
    r105 = DYMsg(r98, @selector(appendFormat:), @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r106 = hook_or_fn_0x3812a4(r104, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r107 = hook_or_fn_0x45c7b8(r106, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r108 = hook_or_fn_0x45b3a4(r107, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r109 = hook_or_fn_0x4590c8(r108, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r110 = hook_or_fn_0x4509b4(r109, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r111 = hook_or_fn_0x45cbb0(r110, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r112 = DYMsg(r98, @selector(appendFormat:), @"Ins总开关=%d 首页=%d 底栏=%d 顶栏=%d Reels=%d 评论=%d\n\n");
    r113 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf0), 16);
    if (!r113) goto label_0x377500;

label_0x377434: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x377444;
    r114 = DYCallSDK(objc_enumerationMutation, r3);
    r115 = hook_or_fn_0x37c370((*DYVal(v8))[0]);
    if (r115) goto label_0x377480;
    if ((0 + 1) < r113) goto label_0x377438;
    r116 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf0), 16);
    if (r116) goto label_0x377434;
    goto label_0x377514;

label_0x377480: ;
    r117 = hook_or_fn_0x379e80(v0);
    r118 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r119 = DYMsg(v0, @selector(frame));
    r120 = DYCallSDK(NSStringFromCGRect, r119, @"%p");
    r121 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@ frame=%@");
    goto label_0x377514;

label_0x377500: ;
    r122 = DYMsg(r98, @selector(appendFormat:), @"----- 交互与转场现场 -----\nfirstResponder: %@\n");
    if ((1 & 1)) goto label_0x37753c;

label_0x37753c: ;
    r123 = DYMsg(r8, @selector(count));
    r124 = DYMsg(r8, @selector(count));
    if (!r124) goto label_0x377574;
    r125 = DYMsg(r8, @selector(componentsJoinedByString:), @" | ");
    goto label_0x37757c;

label_0x377574: ;

label_0x37757c: ;
    r126 = DYMsg(r98, @selector(appendFormat:), @"活跃转场(%lu): %@\n");
    if (!r124) goto label_0x37759c;
    r127 = DYMsg(r7, @selector(count));
    r128 = DYMsg(r7, @selector(count));
    if (!r128) goto label_0x3775cc;
    r129 = DYMsg(r7, @selector(componentsJoinedByString:), @" | ");
    goto label_0x3775d4;

label_0x3775cc: ;

label_0x3775d4: ;
    r130 = DYMsg(r98, @selector(appendFormat:), @"活跃手势(%lu): %@\n\n");
    if (!r128) goto label_0x3775ec;
    r131 = (DYVal(&local_0x328[0x10]))(&local_0x328, @"文案与昵称外观 (InfoAppearance)", __global_block_0x37f9a8);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"底栏背景 (TabBarBackdrop)", __global_block_0x37f79c);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"底栏页面沉浸 (TabBarPageImmersion)", __global_block_0x37f430);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"长按菜单与玻璃 (LongPressMenu / FeedMenuGlass)", __global_block_0x37f334);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"评论区顶部净化 (CommentHeader)", __global_block_0x37ef38);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"播放页净化 (PlaybackClean)", __global_block_0x37e4cc);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"弹幕色彩 (DanmakuColor)", __global_block_0x37dfbc);
    return (DYVal(&local_0x328[0x10]))(&local_0x328, @"消息与主页净化 (MessageClean / ProfileClean)", __global_block_0x37c524);
    r132 = DYMsg(r1, @selector(setDyinsProbesText:), r98);
    if (stack_chk_guard != &local_0x328[0x10]) goto label_0x37776c;
    return r1;

label_0x37776c: ;

label_0x376ad0: ;
label_0x376c00: ;
label_0x376c40: ;
label_0x376d74: ;
label_0x376e58: ;
label_0x376f44: ;
label_0x377218: ;
label_0x377244: ;
label_0x37728c: ;
label_0x3772a4: ;
label_0x3772d4: ;
label_0x377438: ;
label_0x377444: ;
label_0x377514: ;
label_0x37759c: ;
label_0x3775ec: ;
    return (DYVal)DYVal();
}

// [0x377770..0x3777e4]
DYVal hook_or_fn_0x377770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_get_global_queue, 25, 0, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, r1, &local_0x8, arg2, arg3);
    return arg0[0x20];
}

// [0x3777e4..0x3778c4]
DYVal hook_or_fn_0x3777e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x58, local_0x60, local_0x68;
    DYVal v19;
    r1 = hook_or_fn_0x377910(v19, &local_0x68, &local_0x60, &local_0x58);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, &local_0x60, &local_0x58);
    return v19;
}

// [0x3778c4..0x377910]
DYVal hook_or_fn_0x3778c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x377910..0x3791dc] // Refs: NSBundle, NSCharacterSet, NSData, NSDate
DYVal hook_or_fn_0x377910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261;
    DYVal local_0x120, local_0x150, local_0x178, local_0x1bf, local_0x1c0, local_0x200, local_0x208, local_0x20c, local_0x20e, local_0x210, local_0x212, local_0x214;
    DYVal local_0x216, local_0x218, local_0x21c, local_0x220, local_0x226, local_0x228, local_0x22a, local_0x22c, local_0x22e, local_0x230, local_0x234, local_0x238;
    DYVal local_0x240, local_0x278, local_0x2b0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v8, w1, w8;
    r1 = DYMsg(arg0, @selector(captureTag));
    r2 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r3 = DYMsg(r2, @selector(bundleIdentifier));
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r4, @selector(timeIntervalSince1970));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYins-Debug-%@-%@-%lld");
    r7 = DYCallSDK(NSTemporaryDirectory, r1, arg1, @"DYins-Debug-%@-%@-%lld", arg3);
    r8 = DYMsg(r7, @selector(stringByAppendingPathComponent:), r6);
    r9 = DYMsg(r6, @selector(stringByAppendingString:), @".zip");
    r10 = DYMsg(r7, @selector(stringByAppendingPathComponent:), r9);
    r11 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r12 = DYMsg(r11, @selector(removeItemAtPath:error:), r8, 0);
    r13 = DYMsg(r11, @selector(removeItemAtPath:error:), r10, 0);
    r14 = DYMsg(r11, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r8, 1, 0, arg3);
    if (!r14) goto label_0x378f54;
    *arg2 = r8;
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = (&hook_or_fn_0x3795d8)(arg1, @"写入截图与页面结构...", r8, 1);
    r18 = DYMsg(arg0, @selector(metadata));
    r19 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"generatedAt");
    r20 = DYMsg(arg0, @selector(captureTag));
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYins Author Debug Export (v%@)\nGenerated: %@\nMode: %@\n\nContents:\n- ui/screenshot.png         当前多窗口合成截图\n- page/view-tree.txt/.json  完整视图树（含 transform/zPosition/手势/文本）\n- page/view-controllers.txt 完整 VC 树（含导航栈全链路与转场态）\n- page/selected-view.json   点选目标元素详情（含 Target-Action/手势/约束/祖先链）\n- page/layers.json          objc_getClass("CALayer") 树\n- page/classes/*.h          本页全部类运行时头文件\n- dyins/diagnostics.json    DYins 全量配置、模块快照、主线程卡顿栈、最近 300 条事件\n- dyins/probes.txt          各模块实时探针与活跃手势/转场状态\n");
    r22 = (@"1.1.8")(&local_0x150, @"README.txt", r21, 1);
    r23 = DYMsg(arg0, @selector(screenshotPNG));
    return (@"1.1.8")(&local_0x178, @"ui/screenshot.png", r23, 1);
    r24 = DYMsg(arg0, @selector(windowsJSON));
    return (@"1.1.8")(&local_0x120, @"page/windows.json", r24, 1);
    r25 = DYMsg(arg0, @selector(viewTreeText));
    return ((*&local_0x150))(&local_0x150, @"page/view-tree.txt", r25, 1);
    r26 = DYMsg(arg0, @selector(viewTreeJSON));
    return ((*&local_0x150))(&local_0x120, @"page/view-tree.json", r26, 1);
    r27 = DYMsg(arg0, @selector(selectedViewJSON));
    return ((*&local_0x150))(&local_0x120, @"page/selected-view.json", r27, 1);
    r28 = DYMsg(arg0, @selector(viewControllersText));
    return ((*&local_0x150))(&local_0x150, @"page/view-controllers.txt", r28, 1);
    r29 = DYMsg(arg0, @selector(layersJSON));
    return ((*&local_0x150))(&local_0x120, @"page/layers.json", r29, 1);
    r30 = ((*DYVal(arg1)))(arg1, @"写入 DYins 排障探针与诊断...", r29, 1);
    r31 = DYMsg(arg0, @selector(dyinsDiagnosticsJSON));
    return ((*DYVal(arg1)))(&local_0x120, @"dyins/diagnostics.json", r31, 1);
    r32 = DYMsg(arg0, @selector(dyinsProbesText));
    return ((*&local_0x150))(&local_0x150, @"dyins/probes.txt", r32, 1);
    r33 = ((*DYVal(arg1)))(arg1, @"导出本页类头文件...", r32, 1);
    r34 = DYMsg(arg0, @selector(pageClassNames));
    r35 = DYMsg(r34, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2b0, 16);
    if (!r36) goto label_0x378730;

label_0x377e1c: ;
    if ((*DYVal(v8)) == (*DYVal(r36))) goto label_0x377e30;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x377e30: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x377ec0;
    r38 = hook_or_fn_0x3796b0(DYCallSDK(NSClassFromString, v8[0]));
    if (!r38) goto label_0x378540;
    r39 = DYCallSDK(NSStringFromClass, DYCallSDK(NSClassFromString, v8[0]));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x377ec8;
    r41 = DYCallSDK(class_getImageName, DYCallSDK(NSClassFromString, v8[0]));
    if (!r41) goto label_0x377ed0;
    r42 = hook_or_fn_0x379738(r41);
    r43 = DYMsg(r42, @selector(lastPathComponent));
    goto label_0x377ed8;

label_0x377ec0: ;
    goto label_0x378548;

label_0x377ec8: ;
    goto label_0x377f50;

label_0x377ed0: ;

label_0x377ed8: ;
    r44 = DYMsg(r39, @selector(hasPrefix:), @"_Tt");
    if ((r44 & 1)) goto label_0x377f28;
    r45 = DYMsg(r39, @selector(containsString:), @".");
    if ((r45 & 1)) goto label_0x377f28;
    r46 = DYMsg(r39, @selector(containsString:), @"<");
    if ((r46 & 1)) goto label_0x377f28;
    r47 = DYMsg(r39, @selector(containsString:), @"`");
    if (!r47) goto label_0x377f58;
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"// Runtime Swift/Internal class: %@\n// Image: %@\n");
    goto label_0x378544;
    r49 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, v8[0]), @"// Runtime Swift/Internal class: %@\n// Image: %@\n");
    if (!r49) goto label_0x377f78;
    r50 = DYCallSDK(NSStringFromClass, r49, @"// Runtime Swift/Internal class: %@\n// Image: %@\n");
    goto label_0x377f84;

label_0x377f78: ;
    r51 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r52 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r53 = DYMsg(r52, @selector(bundleIdentifier));
    r54 = DYMsg(r51, @selector(appendFormat:), @"// Dumped by DYins Author Inspector (v%@)\n// Bundle: %@\n// Image: %@\n\n#import <Foundation/Foundation.h>\n#import <UIKit/UIKit.h>\n\n");
    r55 = DYCallSDK(class_copyProtocolList, DYCallSDK(NSClassFromString, v8[0]), (v29 - 0xf0), @"// Dumped by DYins Author Inspector (v%@)\n// Bundle: %@\n// Image: %@\n\n#import <Foundation/Foundation.h>\n#import <UIKit/UIKit.h>\n\n");
    r56 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x37801c: ;
    if (0 >= v8) goto label_0x378054;
    r57 = DYCallSDK(protocol_getName, r55[0]);
    if (!r57) goto label_0x37804c;
    r58 = hook_or_fn_0x379738(r57);
    r59 = DYMsg(r56, @selector(addObject:), r58);

label_0x37804c: ;
    goto label_0x37801c;
    r60 = DYCallSDK(free, r55);
    r61 = DYMsg(r56, @selector(count));
    if (!r61) goto label_0x3780a4;
    r62 = DYMsg(r56, @selector(componentsJoinedByString:), @", ");
    r63 = DYMsg(r51, @selector(appendFormat:), @"@interface %@ : %@ <%@>\n\n");
    goto label_0x3780c0;

label_0x3780a4: ;
    r64 = DYMsg(r51, @selector(appendFormat:), @"@interface %@ : %@\n\n");

label_0x3780c0: ;
    r65 = DYCallSDK(class_copyIvarList, DYCallSDK(NSClassFromString, v8[0]), &local_0x1c0);
    if (!0) goto label_0x3780ec;
    r66 = DYMsg(r51, @selector(appendString:), @"{\n");

label_0x3780ec: ;

label_0x3780f0: ;
    if (0 >= 0) goto label_0x378158;
    r67 = DYCallSDK(ivar_getName, r65[0]);
    r68 = DYCallSDK(ivar_getTypeEncoding, r65[0]);
    if (!r67) goto label_0x378150;
    r69 = hook_or_fn_0x3797bc(r68);
    r70 = hook_or_fn_0x379738(r67);
    r71 = DYMsg(r51, @selector(appendFormat:), @"    %@ %@;\n");

label_0x378150: ;
    goto label_0x3780f0;

label_0x378158: ;
    if (!w8) goto label_0x37816c;
    r72 = DYMsg(r51, @selector(appendString:), @"}\n\n");
    r73 = DYCallSDK(free, r65, @"}\n\n");
    r74 = DYCallSDK(class_copyPropertyList, DYCallSDK(NSClassFromString, v8[0]), &local_0x238, @"}\n\n");
    if (!0) goto label_0x37819c;
    r75 = DYMsg(r51, @selector(appendString:), @"#pragma mark - Properties\n\n");

label_0x37819c: ;

label_0x3781a0: ;
    if (0 >= 0) goto label_0x3783e8;
    r76 = DYCallSDK(property_getName, r74[0]);
    if (!r76) goto label_0x3781f0;
    r77 = hook_or_fn_0x379738(r76);
    r78 = DYCallSDK(property_getAttributes, r74[0]);
    if (!r78) goto label_0x3781f8;
    r79 = hook_or_fn_0x379738(r78);
    goto label_0x378200;

label_0x3781f0: ;
    goto label_0x3783cc;

label_0x3781f8: ;

label_0x378200: ;
    r80 = DYMsg(@"", @selector(hasPrefix:), @"T");
    if (!r80) goto label_0x378294;
    r81 = DYMsg(@"", @selector(substringFromIndex:), 1);
    r82 = DYMsg(r81, @selector(componentsSeparatedByString:), @",");
    r83 = DYMsg(r82, @selector(firstObject));
    r84 = DYMsg(((r83 == 0) ? DYVal(@"@" ) : DYVal(r83)), @selector(UTF8String));
    r85 = hook_or_fn_0x3797bc(r84, @",");
    r86 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r87 = DYMsg(@"", @selector(containsString:), @",N");
    r88 = DYMsg(r86, @selector(addObject:), ((r87 != 0) ? DYVal(@"nonatomic" ) : DYVal(@"atomic")));
    r89 = DYMsg(@"", @selector(containsString:), @",R");
    if (!r89) goto label_0x3782f4;
    r90 = DYMsg(r86, @selector(addObject:), @"readonly");

label_0x3782f4: ;
    r91 = DYMsg(@"", @selector(containsString:), @",C");
    if ((r91 & 1)) goto label_0x378370;
    r92 = DYMsg(@"", @selector(containsString:), @",W");
    if ((r92 & 1)) goto label_0x378370;
    r93 = DYMsg(r85, @selector(containsString:), @"*");
    if ((r93 & 1)) goto label_0x378370;
    r94 = DYMsg(r85, @selector(isEqualToString:), @"id");
    r95 = DYMsg(r86, @selector(addObject:), ((r94 != 0) ? DYVal(@"strong" ) : DYVal(@"assign")));
    r96 = DYMsg(r86, @selector(componentsJoinedByString:), @", ");
    r97 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"@property (%@) %@ %@;");
    r98 = DYMsg(r97, @selector(length));
    if (!r98) goto label_0x3783dc;
    r99 = DYMsg(r51, @selector(appendFormat:), @"%@\n");
    goto label_0x3781a0;

label_0x3783e8: ;
    r100 = DYCallSDK(free, r74);
    r101 = DYCallSDK(class_copyMethodList, DYCallSDK(NSClassFromString, v8[0]), &local_0x200);
    if (!0) goto label_0x378418;
    r102 = DYMsg(r51, @selector(appendString:), @"\n#pragma mark - Instance Methods\n\n");

label_0x378418: ;

label_0x37841c: ;
    if (0 >= 0) goto label_0x378458;
    r103 = hook_or_fn_0x3799fc(r101[0], 0);
    r104 = DYMsg(r103, @selector(length));
    if (!r104) goto label_0x37844c;
    r105 = DYMsg(r51, @selector(appendFormat:), @"%@\n");
    goto label_0x37841c;
    r106 = DYCallSDK(free, r101, 0, @"%@\n");
    r107 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, v8[0]), 0, @"%@\n");
    r108 = DYCallSDK(class_copyMethodList, r107, &local_0x234, @"%@\n");
    if (!0) goto label_0x378488;
    r109 = DYMsg(r51, @selector(appendString:), @"\n#pragma mark - Class Methods\n\n");

label_0x378488: ;

label_0x37848c: ;
    if (0 >= 0) goto label_0x3784c8;
    r110 = hook_or_fn_0x3799fc(r108[0], 1);
    r111 = DYMsg(r110, @selector(length));
    if (!r111) goto label_0x3784bc;
    r112 = DYMsg(r51, @selector(appendFormat:), @"%@\n");
    goto label_0x37848c;
    r113 = DYCallSDK(free, r108, 1, @"%@\n");
    r114 = DYMsg(r51, @selector(appendString:), @"\n@end\n");
    goto label_0x377f4c;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    goto label_0x378530;
    if (1 != 1) goto label_0x3791d8;
    r115 = DYCallSDK(objc_begin_catch, @"NSObject", 1, @"\n@end\n");
    r116 = DYCallSDK(objc_end_catch, r115, 1, @"\n@end\n");

label_0x378540: ;

label_0x378544: ;
    r117 = DYMsg(0, @selector(length));
    if (!r117) goto label_0x378700;
    r118 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/\\?%*|\"<>:");
    r119 = DYMsg(((v8[0] == 0) ? DYVal(@"Unknown" ) : DYVal(v8[0])), @selector(componentsSeparatedByCharactersInSet:), r118);
    r120 = DYMsg(r119, @selector(componentsJoinedByString:), @"_");
    r121 = DYMsg(r120, @selector(length));
    if (r121 < 0x97) goto label_0x3785d8;
    r122 = DYMsg(r120, @selector(substringToIndex:), 150);

label_0x3785d8: ;
    r123 = DYMsg(((v8[0] == 0) ? DYVal(@"" ) : DYVal(v8[0])), @selector(dataUsingEncoding:), 4);
    if (!r123) goto label_0x37860c;
    goto label_0x378620;
    r124 = DYMsg(objc_getClass("NSData"), @selector(data));
    r125 = DYMsg(r124, @selector(bytes));
    r126 = DYMsg(r124, @selector(length));
    if (0 >= r126) goto label_0x378664;
    goto label_0x378644;

label_0x378664: ;
    r127 = DYMsg(r122, @selector(length));
    r128 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@-%08llx");
    r129 = DYMsg(r128, @selector(stringByAppendingString:), @".h");
    r130 = DYMsg(@"page/classes", @selector(stringByAppendingPathComponent:), r129);
    r131 = (DYVal(&local_0x150[0x10]))(&local_0x150, r130, 0);
    if ((0 + 1) < r36) goto label_0x377e20;
    r132 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2b0, 16);
    if (r132) goto label_0x377e1c;
    r133 = DYMsg(arg0, @selector(captureTag));
    r134 = DYMsg(arg0, @selector(metadata));
    r135 = DYMsg(r15, @selector(count));
    r136 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r135);
    r137 = DYMsg(r16, @selector(count));
    r138 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r137);
    r139 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x278, &local_0x240, 7);
    return (DYVal(&local_0x120[0x10]))(&local_0x120, @"manifest.json", r139, &local_0x240);
    r140 = (arg1[0x10])(arg1, @"正在打包 ZIP...", r139, &local_0x240);
    r141 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r142 = DYMsg(r10, @selector(stringByDeletingLastPathComponent));
    r143 = DYMsg(r142, @selector(length));
    if (!r143) goto label_0x378910;
    r144 = DYMsg(r141, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r142, 1, 0, &local_0x200);
    if (!(((0 != 0) ? r144 : (0 + 1)) & 1)) goto label_0x378ed8;

label_0x378910: ;
    r145 = DYMsg(r141, @selector(removeItemAtPath:error:), r10, 0);
    r146 = DYMsg(objc_getClass("NSData"), @selector(data));
    r147 = DYMsg(r141, @selector(createFileAtPath:contents:attributes:), r10, r146, 0);
    if (!(r147 & 1)) goto label_0x378eb4;
    r148 = DYMsg(objc_getClass("NSFileHandle"), @selector(fileHandleForWritingAtPath:), r10);
    if (!r148) goto label_0x378fa8;
    r149 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    r150 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r151 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xf0), 16);
    if (!r151) goto label_0x378fe4;

label_0x3789c0: ;

label_0x3789c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3789d4;
    r152 = DYCallSDK(objc_enumerationMutation, r15);

label_0x3789d4: ;
    r153 = DYMsg(r141, @selector(fileExistsAtPath:isDirectory:), v8[0], &local_0x1bf);
    if (!r153) goto label_0x378a44;
    if ((0 & 1)) goto label_0x378a44;
    r154 = DYMsg(r8, @selector(stringByAppendingString:), @"/");
    r155 = DYMsg(v8[0], @selector(hasPrefix:), r154);
    if (!r155) goto label_0x378a98;
    r156 = DYMsg(r154, @selector(length));
    r157 = DYMsg(v8[0], @selector(substringFromIndex:), r156);
    goto label_0x378ac0;

label_0x378a44: ;
    r158 = DYMsg(v8[0], @selector(lastPathComponent));
    r159 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"源文件缺失: %@");
    r160 = hook_or_fn_0x379bd8(-3, r159, @"源文件缺失: %@");
    goto label_0x378b74;

label_0x378a98: ;
    r161 = DYMsg(r159, @selector(lastPathComponent));
    r162 = DYMsg(r150, @selector(containsObject:), ((r161 == 0) ? DYVal(@"file" ) : DYVal(r161)));
    if (!(r162 & 1)) goto label_0x378adc;
    goto label_0x378b78;

label_0x378adc: ;
    r163 = DYMsg(r150, @selector(addObject:), ((r161 == 0) ? DYVal(@"file" ) : DYVal(r161)));
    r164 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r159);
    r165 = DYMsg(((r161 == 0) ? DYVal(@"file" ) : DYVal(r161)), @selector(dataUsingEncoding:), 4);
    if (!r164) goto label_0x378b34;
    r166 = DYMsg(r165, @selector(length));
    if (!r166) goto label_0x378b34;
    r167 = DYMsg(r165, @selector(length));
    if (@selector(iconOnlyMode)) goto label_0x378b34;
    r168 = DYMsg(r164, @selector(length));
    if (!@selector(iconOnlyMode)) goto label_0x378b94;
    r169 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"不支持的 ZIP 条目: %@");
    r170 = hook_or_fn_0x379bd8(-4, r169, @"不支持的 ZIP 条目: %@");

label_0x378b68: ;
    if (v0) goto label_0x378f88;
    if ((0 + 1) < r151) goto label_0x3789c4;
    goto label_0x378e9c;
    r171 = DYMsg(r164, @selector(length));
    r172 = DYMsg(r164, @selector(bytes));
    r173 = DYMsg(r164, @selector(length));
    r174 = DYCallSDK(crc32, 0, r172, r173);
    r175 = DYMsg(r165, @selector(length));
    r176 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), (r175 + 0x1e));
    r177 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 4);
    r178 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r179 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r180 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r181 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r182 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r183 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 4);
    r184 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 4);
    r185 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 4);
    r186 = DYMsg(r165, @selector(length));
    r187 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r188 = DYMsg(r176, @selector(appendBytes:length:), &local_0x238, 2);
    r189 = DYMsg(r176, @selector(appendData:), r165);
    r190 = DYMsg(r176, @selector(length));
    r191 = DYMsg(r164, @selector(length));
    if ((r191 + r190) <= 0) goto label_0x378cc0;
    r192 = hook_or_fn_0x379bd8(-8, @"ZIP32 偏移溢出", r165, 2);
    goto label_0x378b68;

label_0x378cc0: ;
    r193 = DYMsg(r148, @selector(writeData:), r176);
    r194 = DYMsg(r148, @selector(writeData:), r164);
    r195 = DYMsg(r165, @selector(length));
    r196 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), (r195 + 0x2e));
    r197 = DYMsg(r196, @selector(appendBytes:length:), &local_0x208, 4);
    r198 = DYMsg(r196, @selector(appendBytes:length:), &local_0x20c, 2);
    r199 = DYMsg(r196, @selector(appendBytes:length:), &local_0x20e, 2);
    r200 = DYMsg(r196, @selector(appendBytes:length:), &local_0x210, 2);
    r201 = DYMsg(r196, @selector(appendBytes:length:), &local_0x212, 2);
    r202 = DYMsg(r196, @selector(appendBytes:length:), &local_0x214, 2);
    r203 = DYMsg(r196, @selector(appendBytes:length:), &local_0x216, 2);
    r204 = DYMsg(r196, @selector(appendBytes:length:), &local_0x218, 4);
    r205 = DYMsg(r196, @selector(appendBytes:length:), &local_0x21c, 4);
    r206 = DYMsg(r196, @selector(appendBytes:length:), &local_0x220, 4);
    r207 = DYMsg(r165, @selector(length));
    r208 = DYMsg(r196, @selector(appendBytes:length:), &local_0x226, 2);
    r209 = DYMsg(r196, @selector(appendBytes:length:), &local_0x228, 2);
    r210 = DYMsg(r196, @selector(appendBytes:length:), &local_0x22a, 2);
    r211 = DYMsg(r196, @selector(appendBytes:length:), &local_0x22c, 2);
    r212 = DYMsg(r196, @selector(appendBytes:length:), &local_0x22e, 2);
    r213 = DYMsg(r196, @selector(appendBytes:length:), &local_0x230, 4);
    r214 = DYMsg(r196, @selector(appendBytes:length:), &local_0x234, 4);
    r215 = DYMsg(r196, @selector(appendData:), r165);
    r216 = DYMsg(r149, @selector(appendData:), r196);
    r217 = DYMsg(r176, @selector(length));
    r218 = DYMsg(r164, @selector(length));
    goto label_0x378b6c;
    if (w1 != 1) goto label_0x3791d8;
    r219 = DYCallSDK(objc_begin_catch, r218, r196, 4);
    r220 = DYMsg(r219, @selector(reason));
    r221 = hook_or_fn_0x379bd8(-5, ((r220 == 0) ? DYVal(@"ZIP 写入异常" ) : DYVal(r220)), r196, 4);
    r222 = DYCallSDK(objc_end_catch, r219, ((r220 == 0) ? DYVal(@"ZIP 写入异常" ) : DYVal(r220)), r196, 4);
    goto label_0x378b6c;

label_0x378e9c: ;
    r223 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xf0), 16);
    if (r223) goto label_0x3789c0;
    goto label_0x378fec;

label_0x378eb4: ;
    r224 = hook_or_fn_0x379bd8(-1, @"无法创建 ZIP 文件");
    *arg3 = r224;
    goto label_0x378ee8;
    *arg3 = r164;

label_0x378efc: ;
    if (stack_chk_guard != v8) goto label_0x379168;
    return 0;
    r225 = DYMsg(r148, @selector(closeFile));
    *arg3 = r221;

label_0x378fa0: ;
    goto label_0x379124;

label_0x378fa8: ;
    r226 = hook_or_fn_0x379bd8(-2, @"无法打开 ZIP 写入句柄");
    *arg3 = r226;
    goto label_0x378efc;

label_0x378fe4: ;
    r227 = DYMsg(r15, @selector(writeData:), v2);
    r228 = DYMsg(r149, @selector(length));
    r229 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    if (0 < 0xffff) goto label_0x3790c4;
    r230 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r231 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 8);
    r232 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r233 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r234 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r235 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r236 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 8);
    r237 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 8);
    r238 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 8);
    r239 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 8);
    r240 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r241 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r242 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 8);
    r243 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);

label_0x3790c4: ;
    r244 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r245 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r246 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r247 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r248 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r249 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r250 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 4);
    r251 = DYMsg(r229, @selector(appendBytes:length:), &local_0x238, 2);
    r252 = DYMsg(r148, @selector(writeData:), r229);
    r253 = DYMsg(r148, @selector(closeFile));
    if (!1) goto label_0x378efc;
    r254 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r10);
    goto label_0x378f00;

label_0x379168: ;
    r255 = DYCallSDK(objc_end_catch);
    goto label_0x3791d8;
    if (w1 != 1) goto label_0x3791d8;
    r256 = DYCallSDK(objc_begin_catch, r255);
    r257 = DYMsg(r148, @selector(closeFile));
    r258 = DYMsg(r256, @selector(reason));
    r259 = hook_or_fn_0x379bd8(-6, ((r258 == 0) ? DYVal(@"ZIP 目录尾写入异常" ) : DYVal(r258)));
    *arg3 = r259;
    r260 = DYCallSDK(objc_end_catch, r256, ((r258 == 0) ? DYVal(@"ZIP 目录尾写入异常" ) : DYVal(r258)));
    goto label_0x378fa0;
    goto label_0x37916c;
    r261 = __Unwind_Resume(r260, ((r258 == 0) ? DYVal(@"ZIP 目录尾写入异常" ) : DYVal(r258)));

label_0x377e20: ;
label_0x377f28: ;
label_0x377f4c: ;
label_0x377f50: ;
label_0x377f58: ;
label_0x377f84: ;
label_0x378054: ;
label_0x37816c: ;
label_0x378294: ;
label_0x378370: ;
label_0x3783cc: ;
label_0x3783dc: ;
label_0x37844c: ;
label_0x378458: ;
label_0x3784bc: ;
label_0x3784c8: ;
label_0x378530: ;
label_0x378548: ;
label_0x37860c: ;
label_0x378620: ;
label_0x378644: ;
label_0x378700: ;
label_0x378730: ;
label_0x378ac0: ;
label_0x378b34: ;
label_0x378b6c: ;
label_0x378b74: ;
label_0x378b78: ;
label_0x378b94: ;
label_0x378ed8: ;
label_0x378ee8: ;
label_0x378f00: ;
label_0x378f54: ;
label_0x378f88: ;
label_0x378fec: ;
label_0x379124: ;
label_0x37916c: ;
label_0x3791d8: ;
    return (DYVal)DYVal();
}

// [0x3791dc..0x379258]
DYVal hook_or_fn_0x3791dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v20, v21;
    r1 = DYMsg(arg0[0x20], @selector(setExportBusy:), 0);
    r2 = DYMsg(v20, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return v21;
}

// [0x379258..0x379418] // Refs: NSArray, UIActivityViewController, UIAlertAction, UIAlertController
DYVal hook_or_fn_0x379258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x30;
    DYVal stack_chk_guard;
    if (!arg0[0x20]) goto label_0x379388;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 1);
    r2 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r1, 0);
    r3 = DYMsg(r2, @selector(popoverPresentationController));
    if (!r3) goto label_0x379318;
    r4 = DYMsg(arg0[0x30], @selector(wrenchBtn));
    r5 = DYMsg(r2, @selector(popoverPresentationController));
    r6 = DYMsg(r5, @selector(setSourceView:), r4);
    r7 = DYMsg(arg0[0x30], @selector(wrenchBtn));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(r2, @selector(popoverPresentationController));
    r10 = DYMsg(r9, @selector(setSourceRect:), r4);
    r11 = DYMsg(r2, @selector(setCompletionWithItemsHandler:), &local_0x0);
    r12 = DYMsg(arg0[0x30], @selector(presentViewController:animated:completion:), r2, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x379414;
    return r2;

label_0x379388: ;
    r13 = DYMsg(arg0[0x28], @selector(localizedDescription));
    r14 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"采集失败", ((r13 == 0) ? DYVal(@"ZIP 生成失败" ) : DYVal(r13)), 1);
    r15 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"确定", 1, 0);
    r16 = DYMsg(r14, @selector(addAction:), r15);
    r17 = DYMsg(arg0[0x30], @selector(presentViewController:animated:completion:), r14, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x379414;
    return r14;

label_0x379414: ;

label_0x379318: ;
    return (DYVal)DYVal();
}

// [0x379418..0x379470] // Refs: NSFileManager
DYVal hook_or_fn_0x379418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x37944c;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r2, @selector(removeItemAtPath:error:), arg0[0x20], 0);

label_0x37944c: ;
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(removeItemAtURL:error:), arg0[0x28], 0);
    return r4;
}

// [0x379470..0x379584] // Refs: NSDictionary
DYVal hook_or_fn_0x379470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x379568;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (stack_chk_guard > 0x7c) goto label_0x379568;
    r2 = DYMsg(arg0[0x28], @selector(stringByAppendingPathComponent:), arg1);
    r3 = DYMsg(r2, @selector(stringByDeletingLastPathComponent));
    r4 = DYMsg(arg0[0x30], @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    r5 = DYMsg(arg2, @selector(writeToFile:options:error:), r2, 1, &local_0x0);
    if (!r5) goto label_0x37950c;
    r6 = DYMsg(arg0[0x20], @selector(addObject:), r2);
    goto label_0x379560;

label_0x37950c: ;
    r7 = DYMsg(0, @selector(localizedDescription));
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r9 = DYMsg(arg0[0x38], @selector(addObject:), r8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x379580;
    return arg1;

label_0x379580: ;

label_0x379560: ;
label_0x379568: ;
    return (DYVal)DYVal();
}

// [0x379584..0x3795d8]
DYVal hook_or_fn_0x379584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)), @selector(dataUsingEncoding:), 4);
    return (arg0[0x20][0x10])(arg0[0x20], arg1, r1, arg3);
    return r1;
}

// [0x3795d8..0x3796b0] // Refs: NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3795d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), ((arg2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg2)), 3, &local_0x0);
    if (!r1) goto label_0x37963c;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, r1, 3);
    goto label_0x379690;

label_0x37963c: ;
    r2 = DYMsg(0, @selector(localizedDescription));
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r4 = DYMsg(arg0[0x20], @selector(addObject:), r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3796ac;
    return arg1;

label_0x3796ac: ;

label_0x379690: ;
    return (DYVal)DYVal();
}

// [0x3796b0..0x379738]
DYVal hook_or_fn_0x3796b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (g_data_0x88ef68 != -1) goto label_0x379720;

label_0x3796d0: ;
    if (!g_data_0x88ef50) goto label_0x3796f0;
    r1 = DYCallSDK(CFSetContainsValue, g_data_0x88ef50, arg0);
    if (!r1) goto label_0x3796f0;
    goto label_0x379718;
    r2 = DYCallSDK(class_getSuperclass, arg0, arg0);
    if (!r2) goto label_0x379700;
    goto label_0x379718;

label_0x379700: ;

label_0x379718: ;
    return v0;

label_0x379720: ;
    r3 = DYCallSDK(dispatch_once, 0x88ef68, __global_block_0x379c74);
    goto label_0x3796d0;

label_0x3796f0: ;
    return (DYVal)DYVal();
}

// [0x379738..0x3797bc] // Refs: NSString
DYVal hook_or_fn_0x379738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), arg0);
    if (!r1) goto label_0x379778;
    goto label_0x3797ac;

label_0x379778: ;
    r2 = DYCallSDK(strnlen, r1, 0x1000);
    r3 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithBytes:length:encoding:), r1, r2, 5);
    return ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));

label_0x3797ac: ;
    return (DYVal)DYVal();
}

// [0x3797bc..0x3799fc] // Refs: NSString
DYVal hook_or_fn_0x3797bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v8;
    if (!arg0) goto label_0x37986c;
    r1 = hook_or_fn_0x379738(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x379924;
    r3 = DYMsg(r1, @selector(hasPrefix:), @"@\"");
    if (!r3) goto label_0x37987c;
    r4 = DYMsg(r1, @selector(rangeOfString:), @"\"");
    r5 = DYMsg(r1, @selector(rangeOfString:options:), @"\"", 4);
    if (r4 <= 9223372036854775807) goto label_0x37987c;
    r6 = DYMsg(r1, @selector(substringWithRange:), (r4 + 1));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x379878;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ *");
    goto label_0x37992c;

label_0x37986c: ;
    goto label_0x379930;
    r9 = DYMsg(r1, @selector(characterAtIndex:), 0);
    if ((r9 - 0x63) <= 19) goto label_0x3798f8;
    if (r9 == 0x7b) goto label_0x3799a8;
    if (r9 == 42) goto label_0x379990;
    if (r9 == 58) goto label_0x3799e4;
    if (r9 == 0x42) goto label_0x3799b4;
    if (r9 == 0x43) goto label_0x3799f0;
    if (r9 == 0x49) goto label_0x3799c0;
    if (r9 == 0x4c) goto label_0x3799d8;
    if (r9 == 0x51) goto label_0x3799cc;
    if (r9 == 0x53) goto label_0x37999c;
    if (r9 == 0x5b) goto label_0x37993c;
    if (r9 == 0x5e) goto label_0x37993c;
    if (r9 != 35) goto label_0x379924;
    goto label_0x37992c;

label_0x3798f8: ;
    return ((0x379918 + (DYVal(0x5c235b)[v8] << 2)))();
    goto label_0x37992c;

label_0x379924: ;

label_0x379930: ;
    return @"id";

label_0x37993c: ;
    goto label_0x37992c;
    goto label_0x37992c;
    goto label_0x37992c;
    goto label_0x37992c;
    goto label_0x37992c;
    goto label_0x37992c;
    goto label_0x37992c;

label_0x379990: ;
    goto label_0x37992c;

label_0x37999c: ;
    goto label_0x37992c;

label_0x3799a8: ;
    goto label_0x37992c;

label_0x3799b4: ;
    goto label_0x37992c;

label_0x3799c0: ;
    goto label_0x37992c;

label_0x3799cc: ;
    goto label_0x37992c;

label_0x3799d8: ;
    goto label_0x37992c;

label_0x3799e4: ;
    goto label_0x37992c;

label_0x3799f0: ;
    goto label_0x37992c;

label_0x379878: ;
label_0x37987c: ;
label_0x37992c: ;
    return (DYVal)DYVal();
}

// [0x3799fc..0x379bd8] // Refs: NSMutableString, NSString
DYVal hook_or_fn_0x3799fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = DYCallSDK(method_getName, arg0, arg1, v30, arg3);
    if (!r1) goto label_0x379b64;
    r2 = DYCallSDK(method_copyReturnType, arg0, arg1, v30, arg3);
    r3 = hook_or_fn_0x3797bc(r2, arg1, v30, arg3);
    r4 = DYCallSDK(free, r2, arg1, v30, arg3);
    r5 = DYCallSDK(NSStringFromSelector, r1, arg1, v30, arg3);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x379b6c;
    r7 = DYCallSDK(method_getNumberOfArguments, arg0, arg1, v30, arg3);
    r8 = DYMsg(r5, @selector(containsString:), @":");
    if (!r8) goto label_0x379b74;
    if (r7 <= 2) goto label_0x379b74;
    r9 = DYMsg(r5, @selector(componentsSeparatedByString:), @":");
    r10 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%c (%@)");
    r11 = DYMsg(r9, @selector(count));
    if (0 >= (r11 - 1)) goto label_0x379bac;
    r12 = DYCallSDK(method_copyArgumentType, arg0, (0 + 2), @"%c (%@)", arg3);
    r13 = hook_or_fn_0x3797bc(r12, (0 + 2), @"%c (%@)", arg3);
    r14 = DYCallSDK(free, r12, (0 + 2), @"%c (%@)", arg3);
    r15 = DYMsg(r9, @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(r15, @selector(length));
    r17 = DYMsg(r10, @selector(appendFormat:), @"%@%@:(%@)arg%lu");
    goto label_0x379ae0;

label_0x379b64: ;
    goto label_0x379bcc;

label_0x379b6c: ;
    goto label_0x379bc4;
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%c (%@)%@;");
    goto label_0x379bc4;

label_0x379bac: ;
    r19 = DYMsg(r18, @selector(appendString:), @";");

label_0x379bcc: ;
    return r18;

label_0x379ae0: ;
label_0x379b74: ;
label_0x379bc4: ;
    return (DYVal)DYVal();
}

// [0x379bd8..0x379c74] // Refs: NSDictionary, NSError
DYVal hook_or_fn_0x379bd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"com.dyins.author-wrench", arg0, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x379c70;
    return r2;

label_0x379c70: ;
    return (DYVal)DYVal();
}

// [0x379c74..0x379d14] // GlobalBlock struct @ 0x748910 | Refs: NSObject, NSProxy
DYVal __global_block_invoke_0x379c74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(class));
    g_data_0x88ef58 = r1;
    r2 = DYMsg(objc_getClass("NSProxy"), @selector(class));
    g_data_0x88ef60 = r2;
    r3 = DYCallSDK(malloc, 152, arg1, arg2, arg3);

label_0x379cc4: ;
    if (0 == 0x98) goto label_0x379ce8;
    if (!DYCallSDK(objc_getClass, DYVal(0x748930)[0])) goto label_0x379ce0;
    r3[0] = DYCallSDK(objc_getClass, DYVal(0x748930)[0]);

label_0x379ce0: ;
    goto label_0x379cc4;
    r4 = DYCallSDK(CFSetCreate, DYVal(kCFAllocatorDefault), r3, (0 + 1), 0);
    g_data_0x88ef50 = r4;
    return DYCallSDK(free, r3, r3, (0 + 1), 0);

label_0x379ce8: ;
    return (DYVal)DYVal();
}

// [0x379d14..0x379d1c]
DYVal hook_or_fn_0x379d14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setMessage:), arg2);
}

// [0x379d1c..0x379e80] // Refs: NSMutableArray, UIApplication, UIWindowScene
DYVal hook_or_fn_0x379d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(connectedScenes));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r4) goto label_0x379e60;

label_0x379d9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x379dac;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x379e44;
    r8 = DYMsg((*DYVal(v8))[0], @selector(activationState));
    if (r8) goto label_0x379e44;
    r9 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r10) goto label_0x379e3c;

label_0x379de8: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x379df8;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x379df8: ;
    if (!v8[0]) goto label_0x379e28;
    r12 = hook_or_fn_0x37fe94(v8[0]);
    if ((r12 & 1)) goto label_0x379e28;
    r13 = DYMsg(v8[0], @selector(isHidden));
    if ((r13 & 1)) goto label_0x379e28;
    r14 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x379e28;
    r15 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r10) goto label_0x379dec;
    r16 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r16) goto label_0x379de8;
    if ((0 + 1) < r4) goto label_0x379da0;
    r17 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r17) goto label_0x379d9c;
    if (stack_chk_guard != v8) goto label_0x379e7c;
    return r1;

label_0x379e7c: ;

label_0x379da0: ;
label_0x379dac: ;
label_0x379dec: ;
label_0x379e28: ;
label_0x379e3c: ;
label_0x379e44: ;
label_0x379e60: ;
    return (DYVal)DYVal();
}

// [0x379e80..0x379eb0]
DYVal hook_or_fn_0x379e80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x379ea4;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    return r2;

label_0x379ea4: ;
    return @"";
}

// [0x379eb0..0x379fcc] // Refs: NSDictionary
DYVal hook_or_fn_0x379eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x379fcc(v30, arg1, arg2, arg3);
    r2 = hook_or_fn_0x379fcc(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x379fcc(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x379fcc(r3, arg1, arg2, arg3);
    r5 = DYCallSDK(NSStringFromCGRect, r4, arg1, arg2, arg3);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x8, 5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x379fc8;
    return r6;

label_0x379fc8: ;
    return (DYVal)DYVal();
}

// [0x379fcc..0x379ff0] // Refs: NSNumber
DYVal hook_or_fn_0x379fcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0;
    return DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
}

// [0x379ff0..0x37a380] // Refs: NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x379ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x170, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x37b0bc(arg0, arg1, 0, arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"class");
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"address");
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"layer");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x90), 3);
    r6 = DYMsg(arg2, @selector(addObject:), r5);
    r7 = DYMsg(arg0, @selector(gestureRecognizers));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (!r8) goto label_0x37a280;

label_0x37a120: ;

label_0x37a124: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37a134;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x37a134: ;
    r10 = DYMsg(v8[0], @selector(state));
    if (r10 == 1) goto label_0x37a154;
    r11 = DYMsg(v8[0], @selector(state));
    if (r11 != 2) goto label_0x37a260;

label_0x37a154: ;
    r12 = hook_or_fn_0x379e80(v8[0]);
    r13 = DYMsg(v8[0], @selector(state));
    if (r13 > 5) goto label_0x37a18c;
    r14 = hook_or_fn_0x379e80(arg0);
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r16 = DYMsg(v8[0], @selector(delegate));
    if (!r16) goto label_0x37a204;
    r17 = DYMsg(v8[0], @selector(delegate));
    r18 = hook_or_fn_0x379e80(r17, @"%p");
    goto label_0x37a20c;

label_0x37a204: ;

label_0x37a20c: ;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ [%@] on %@ %@ (delegate=%@)");
    r20 = DYMsg(arg3, @selector(addObject:), r19);
    if (!r16) goto label_0x37a248;

label_0x37a260: ;
    if ((0 + 1) < r8) goto label_0x37a124;
    r21 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (r21) goto label_0x37a120;
    r22 = DYMsg(arg0, @selector(subviews));
    r23 = DYMsg(r22, @selector(count));
    r24 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r23);
    r25 = DYMsg(arg0, @selector(subviews));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (!r26) goto label_0x37a33c;

label_0x37a2ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37a2fc;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x37a2fc: ;
    r28 = hook_or_fn_0x379ff0(v8[0], (arg1 + 1), arg2, arg3);
    r29 = DYMsg(r24, @selector(addObject:), r28);
    if ((0 + 1) < r26) goto label_0x37a2f0;
    r30 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (r30) goto label_0x37a2ec;
    r31 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r24, @"children");
    if (stack_chk_guard != v8) goto label_0x37a37c;
    return r1;

label_0x37a37c: ;

label_0x37a18c: ;
label_0x37a248: ;
label_0x37a280: ;
label_0x37a2f0: ;
label_0x37a33c: ;
    return (DYVal)DYVal();
}

// [0x37a380..0x37a8ec] // Refs: NSCharacterSet, NSMutableString, NSString, UIButton
DYVal hook_or_fn_0x37a380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x130, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithCapacity:), arg2);
    if (!arg1) goto label_0x37a3dc;
    r2 = DYMsg(r1, @selector(appendString:), @"  ");
    if ((arg1 - 1)) goto label_0x37a3cc;

label_0x37a3dc: ;
    r3 = hook_or_fn_0x37af88(arg0);
    if (!arg0) goto label_0x37a400;
    r4 = DYMsg(arg0, @selector(transform));
    goto label_0x37a408;

label_0x37a408: ;
    r5 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x130);
    if (!(r5 & 1)) goto label_0x37a434;
    goto label_0x37a464;

label_0x37a434: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" tf=(%.2.0f,%.2.0f,tx=%.1.0f,ty=%.1.0f)");

label_0x37a464: ;
    r7 = DYMsg(arg0, @selector(layer));
    r8 = DYMsg(r7, @selector(zPosition));
    if (d0 <= 0.01) goto label_0x37a4d4;
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(zPosition));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" z=%.1.0f");
    goto label_0x37a4dc;
    r12 = DYMsg(arg0, @selector(gestureRecognizers));
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x37a538;
    r14 = DYMsg(arg0, @selector(gestureRecognizers));
    r15 = DYMsg(r14, @selector(count));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" ges=%lu");
    goto label_0x37a540;
    r17 = hook_or_fn_0x379e80(arg0, @" ges=%lu");
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r19 = DYMsg(arg0, @selector(frame));
    r20 = DYCallSDK(NSStringFromCGRect, r19, @"%p");
    r21 = DYMsg(arg0, @selector(bounds));
    r22 = DYCallSDK(NSStringFromCGRect, r21, @"%p");
    if (!r3) goto label_0x37a5d4;
    r23 = hook_or_fn_0x379e80(r3, @"%p");
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    goto label_0x37a5e0;

label_0x37a5d4: ;
    r25 = DYMsg(arg0, @selector(isHidden));
    r26 = DYMsg(arg0, @selector(alpha));
    r27 = DYMsg(arg0, @selector(clipsToBounds));
    r28 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    r29 = DYMsg(arg0, @selector(layer));
    r30 = hook_or_fn_0x379e80(r29);
    r31 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, arg0, r31);
    if (!(r32 & 1)) goto label_0x37a664;
    r33 = DYMsg(arg0, @selector(text));
    if (!r33) goto label_0x37a698;
    goto label_0x37a6cc;

label_0x37a664: ;
    r34 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, arg0, r34);
    if (!(r35 & 1)) goto label_0x37a690;
    r36 = DYMsg(arg0, @selector(currentTitle));
    goto label_0x37a6d0;

label_0x37a690: ;
    goto label_0x37a6d0;

label_0x37a698: ;
    r37 = DYMsg(arg0, @selector(attributedText));
    r38 = DYMsg(r37, @selector(string));
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x37a7b4;
    r40 = DYMsg(r38, @selector(stringByReplacingOccurrencesOfString:withString:), @"\n", @" ");
    r41 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r42 = DYMsg(r40, @selector(stringByTrimmingCharactersInSet:), r41);
    r43 = DYMsg(r42, @selector(length));
    if (r43 < 29) goto label_0x37a780;
    r44 = DYMsg(r42, @selector(substringToIndex:), 28);
    r45 = DYMsg(r44, @selector(stringByAppendingString:), @"...");

label_0x37a780: ;
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" text=\"%@\"");
    goto label_0x37a7c0;

label_0x37a7b4: ;
    r47 = DYMsg(arg2, @selector(appendFormat:), @"%@%@ %@ frame=%@ bounds=%@ vc=%@ %@ hidden=%d alpha=%.3.0f clips=%d user=%d layer=%@%@%@%@%@\n");
    if (!r3) goto label_0x37a834;
    r48 = DYMsg(arg0, @selector(subviews));
    r49 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (!r49) goto label_0x37a8b4;

label_0x37a874: ;

label_0x37a878: ;
    if ((*DYVal(v8)) == (*DYVal(r6))) goto label_0x37a888;
    r50 = DYCallSDK(objc_enumerationMutation, r48);

label_0x37a888: ;
    r51 = hook_or_fn_0x37a380(v8[0], (arg1 + 1), arg2);
    if ((0 + 1) < r49) goto label_0x37a878;
    r52 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (r52) goto label_0x37a874;
    if (stack_chk_guard != v8) goto label_0x37a8e8;
    return arg0;

label_0x37a8e8: ;

label_0x37a3cc: ;
label_0x37a400: ;
label_0x37a4d4: ;
label_0x37a4dc: ;
label_0x37a538: ;
label_0x37a540: ;
label_0x37a5e0: ;
label_0x37a6cc: ;
label_0x37a6d0: ;
label_0x37a7c0: ;
label_0x37a834: ;
label_0x37a8b4: ;
    return (DYVal)DYVal();
}

// [0x37a8ec..0x37a99c]
DYVal hook_or_fn_0x37a8ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x37a980;
    r1 = DYCallSDK(object_getClass, arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x37fdac(r1, arg1, v30, arg3);
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYCallSDK(object_getClass, r3, arg1, v30, arg3);
    r5 = hook_or_fn_0x37fdac(r4, arg1, v30, arg3);
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x37a97c;

label_0x37a950: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x37a960;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x37a8ec((*DYVal(v8))[0], arg1);
    if ((0 + 1) < r7) goto label_0x37a954;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x37a950;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x37a998;
    return arg0;

label_0x37a998: ;

label_0x37a954: ;
label_0x37a960: ;
label_0x37a97c: ;
label_0x37a980: ;
    return (DYVal)DYVal();
}

// [0x37a99c..0x37aaa4]
DYVal hook_or_fn_0x37a99c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x37aa84;
    r1 = DYMsg(arg2, @selector(containsObject:), arg0);
    if ((r1 & 1)) goto label_0x37aa84;
    r2 = DYMsg(arg2, @selector(addObject:), arg0);
    r3 = DYCallSDK(object_getClass, arg0, arg1, arg0, v30);
    r4 = hook_or_fn_0x37fdac(r3, arg1, arg0, v30);
    r5 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r5) goto label_0x37a9fc;
    r6 = DYMsg(arg0, @selector(view));
    r7 = DYCallSDK(object_getClass, r6, arg1, arg0, v30);
    r8 = hook_or_fn_0x37fdac(r7, arg1, arg0, v30);
    r9 = DYMsg(arg0, @selector(childViewControllers));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x37aa48;

label_0x37aa18: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x37aa28;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x37a99c((*DYVal(v8))[0], arg1, arg2);
    if ((0 + 1) < r10) goto label_0x37aa1c;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x37aa18;
    r14 = DYMsg(arg0, @selector(presentedViewController));
    if (!r14) goto label_0x37aa84;
    r15 = DYMsg(arg0, @selector(presentedViewController));
    r16 = hook_or_fn_0x37a99c(r15, arg1, arg2, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x37aaa0;
    return arg0;

label_0x37aaa0: ;

label_0x37a9fc: ;
label_0x37aa1c: ;
label_0x37aa28: ;
label_0x37aa48: ;
label_0x37aa84: ;
    return (DYVal)DYVal();
}

// [0x37aaa4..0x37af88] // Refs: NSMutableArray, NSMutableString, NSString, TKKSChatBackingState
DYVal hook_or_fn_0x37aaa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x100, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v4, v8;
    if (!arg0) goto label_0x37af60;
    r1 = DYMsg(arg3, @selector(containsObject:), arg0);
    if ((r1 & 1)) goto label_0x37af60;
    r2 = DYMsg(arg3, @selector(addObject:), arg0);
    r3 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithCapacity:), arg0);
    if (!arg1) goto label_0x37ab1c;
    r4 = DYMsg(r3, @selector(appendString:), @"  ");
    if ((arg1 - 1)) goto label_0x37ab0c;
    r5 = DYMsg(arg0, @selector(isViewLoaded));
    if (!(r5 & 1)) goto label_0x37ab44;
    r6 = DYMsg(arg0, @selector(view));
    goto label_0x37ab48;

label_0x37ab44: ;

label_0x37ab48: ;
    r7 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r7) goto label_0x37ac28;
    r8 = hook_or_fn_0x379e80(arg0);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r10 = DYMsg(arg0, @selector(transitionCoordinator));
    r11 = DYMsg(r10, @selector(isInteractive));
    r12 = DYMsg(arg0, @selector(transitionCoordinator));
    r13 = DYMsg(r12, @selector(isAnimated));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@ (interactive=%d animated=%d)");
    r15 = DYMsg(v4, @selector(addObject:), r14);

label_0x37ac28: ;
    r16 = hook_or_fn_0x379e80(arg0);
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r18 = hook_or_fn_0x379e80(r10, @"%p");
    if (!r10) goto label_0x37acc4;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r20 = DYMsg(r10, @selector(frame));
    r21 = DYCallSDK(NSStringFromCGRect, r20, @"%p");
    goto label_0x37acd0;

label_0x37acc4: ;

label_0x37acd0: ;
    r22 = DYMsg(arg0, @selector(modalPresentationStyle));
    r23 = DYMsg(arg2, @selector(appendFormat:), @"%@%@ %@ loaded=%@ view=%@ %@ frame=%@ modal=%ld%@\n");
    if (!r10) goto label_0x37ad20;
    r24 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, arg0, r24, @"%@%@ %@ loaded=%@ view=%@ %@ frame=%@ modal=%ld%@\n");
    if (!(r25 & 1)) goto label_0x37ae38;
    r26 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r27 = DYMsg(arg0, @selector(viewControllers));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r28) goto label_0x37add4;

label_0x37ad88: ;

label_0x37ad8c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37ad9c;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x37ad9c: ;
    r30 = hook_or_fn_0x379e80(v8[0]);
    r31 = DYMsg(r26, @selector(addObject:), r30);
    if ((0 + 1) < r28) goto label_0x37ad8c;
    r32 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r32) goto label_0x37ad88;
    r33 = DYMsg(arg0, @selector(viewControllers));
    r34 = DYMsg(r33, @selector(count));
    r35 = DYMsg(r26, @selector(componentsJoinedByString:), @" -> ");
    r36 = DYMsg(arg2, @selector(appendFormat:), @"%@  nav.count=%lu stack=[%@]\n");

label_0x37ae38: ;
    r37 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, arg0, r37);
    if (!(r38 & 1)) goto label_0x37ae9c;
    r39 = DYMsg(arg0, @selector(selectedIndex));
    r40 = DYMsg(arg0, @selector(selectedViewController));
    r41 = hook_or_fn_0x379e80(r40, r37);
    r42 = DYMsg(arg2, @selector(appendFormat:), @"%@  tab.selectedIndex=%lu selected=%@\n");
    r43 = DYMsg(arg0, @selector(childViewControllers));
    r44 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x100, 16);
    if (!r44) goto label_0x37af04;

label_0x37aec8: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x37aed8;
    r45 = DYCallSDK(objc_enumerationMutation, r43);
    r46 = hook_or_fn_0x37aaa4((*DYVal(v8))[0], (arg1 + 1), arg2, arg3);
    if ((0 + 1) < r44) goto label_0x37aecc;
    r47 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x100, 16);
    if (r47) goto label_0x37aec8;
    r48 = DYMsg(arg0, @selector(presentedViewController));
    if (!r48) goto label_0x37af58;
    r49 = DYMsg(arg2, @selector(appendFormat:), @"%@  presented:\n");
    r50 = DYMsg(arg0, @selector(presentedViewController));
    r51 = hook_or_fn_0x37aaa4(r50, (arg1 + 1), arg2, arg3);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x37af84;
    return arg0;

label_0x37af84: ;

label_0x37ab0c: ;
label_0x37ab1c: ;
label_0x37ad20: ;
label_0x37add4: ;
label_0x37ae9c: ;
label_0x37aecc: ;
label_0x37aed8: ;
label_0x37af04: ;
label_0x37af58: ;
label_0x37af60: ;
    return (DYVal)DYVal();
}

// [0x37af88..0x37b00c] // Refs: UIViewController
DYVal hook_or_fn_0x37af88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;

label_0x37afb0: ;
    if (!arg0) goto label_0x37aff4;
    if (0 > 0x4f) goto label_0x37aff4;
    r1 = DYMsg(arg0, @selector(nextResponder));
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x37afb0;
    goto label_0x37aff8;

label_0x37aff4: ;
    return 0;

label_0x37aff8: ;
    return (DYVal)DYVal();
}

// [0x37b00c..0x37b0bc] // Refs: NSDictionary
DYVal hook_or_fn_0x37b00c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x379fcc(v30, arg1, arg2, arg3);
    r2 = hook_or_fn_0x379fcc(r1, arg1, arg2, arg3);
    r3 = DYCallSDK(NSStringFromCGPoint, r2, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x37b0b8;
    return r4;

label_0x37b0b8: ;
    return (DYVal)DYVal();
}

// [0x37b0bc..0x37c30c] // Refs: NSDictionary, NSMutableArray, NSNumber, NSString
DYVal hook_or_fn_0x37b0bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0x200, local_0x230, local_0x248, local_0x260, local_0x280, local_0x2a0, local_0x2b0, local_0x2c0, local_0x2f0;
    DYVal local_0x388, local_0x420, local_0x470;
    DYVal stack_chk_guard, v29, v30, v8, w1;
    r1 = hook_or_fn_0x37af88(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x379e80(arg0, arg1, arg2, v30);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r5 = DYMsg(arg0, @selector(frame));
    r6 = hook_or_fn_0x379eb0(r5, arg1, arg1, v30);
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = hook_or_fn_0x379eb0(r7, arg1, arg1, v30);
    r9 = DYMsg(arg0, @selector(center));
    r10 = hook_or_fn_0x37b00c(r9, arg1, arg1, v30);
    r11 = DYMsg(arg0, @selector(alpha));
    r12 = hook_or_fn_0x379fcc(r11, arg1, arg1, v30);
    r13 = DYMsg(arg0, @selector(isHidden));
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r13);
    r15 = DYMsg(arg0, @selector(clipsToBounds));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r15);
    r17 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r17);
    r19 = DYMsg(arg0, @selector(tag));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r19);
    if (!arg0) goto label_0x37b2d4;
    r21 = DYMsg(arg0, @selector(transform));
    goto label_0x37b2e4;

label_0x37b2d4: ;

label_0x37b2e4: ;
    r22 = hook_or_fn_0x379fcc();
    r23 = hook_or_fn_0x379fcc(r22);
    r24 = hook_or_fn_0x379fcc(r23);
    r25 = hook_or_fn_0x379fcc(r24);
    r26 = hook_or_fn_0x379fcc(r25);
    r27 = hook_or_fn_0x379fcc(r26);
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x420, 6);
    r29 = DYMsg(r22, @selector(backgroundColor));
    r30 = hook_or_fn_0x37fd1c(r29, (v29 - 0xf0), &local_0x420);
    r31 = DYMsg(arg0, @selector(tintColor));
    r32 = hook_or_fn_0x37fd1c(r31, (v29 - 0xf0), &local_0x420);
    r33 = DYMsg(arg0, @selector(accessibilityIdentifier));
    r34 = DYMsg(arg0, @selector(accessibilityLabel));
    if (!r1) goto label_0x37b574;
    r35 = hook_or_fn_0x379e80(r1, (v29 - 0xf0), &local_0x420);
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2b0, &local_0x2a0, 2);
    goto label_0x37b57c;

label_0x37b574: ;

label_0x37b57c: ;
    r38 = DYMsg(arg0, @selector(layer));
    if (!r38) goto label_0x37b7f4;
    r39 = hook_or_fn_0x379e80(r38);
    r40 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p");
    r41 = DYMsg(r38, @selector(bounds));
    r42 = hook_or_fn_0x379eb0(r41, @"%p");
    r43 = DYMsg(r38, @selector(position));
    r44 = hook_or_fn_0x37b00c(r43, @"%p");
    r45 = DYMsg(r38, @selector(zPosition));
    r46 = hook_or_fn_0x379fcc(r45, @"%p");
    r47 = DYMsg(r38, @selector(opacity));
    r48 = hook_or_fn_0x379fcc(r47, @"%p");
    r49 = DYMsg(r38, @selector(isHidden));
    r50 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r49);
    r51 = DYMsg(r38, @selector(masksToBounds));
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r51);
    r53 = DYMsg(r38, @selector(cornerRadius));
    r54 = hook_or_fn_0x379fcc(r53, r51);
    r55 = DYMsg(r38, @selector(mask));
    if (!r55) goto label_0x37b800;
    r56 = DYMsg(r38, @selector(mask));
    r57 = hook_or_fn_0x379e80(r56, r51);
    r58 = DYMsg(r38, @selector(mask));
    r59 = DYMsg(r58, @selector(bounds));
    r60 = hook_or_fn_0x379eb0(r59, r51);
    r61 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2c0, &local_0x470, 2);
    goto label_0x37b804;

label_0x37b7f4: ;
    goto label_0x37b870;

label_0x37b804: ;
    r62 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x420, 10);
    if (((r55 == 0) & 1)) goto label_0x37b848;

label_0x37b870: ;
    r63 = DYMsg(arg0, @selector(subviews));
    r64 = DYMsg(r63, @selector(count));
    r65 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r64);
    r66 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x388, &local_0x2f0, 19);
    r67 = DYMsg(r66, @selector(mutableCopy));
    if (((r1 == 0) & 1)) goto label_0x37b90c;
    r68 = DYMsg(arg0, @selector(gestureRecognizers));
    r69 = DYMsg(r68, @selector(count));
    if (((r69 == 0) & 1)) goto label_0x37bba8;
    r70 = DYMsg(arg0, @selector(gestureRecognizers));
    r71 = DYMsg(r70, @selector(count));
    if (((r71 == 0) & 1)) goto label_0x37bb84;
    r72 = DYMsg(arg0, @selector(gestureRecognizers));
    r73 = DYMsg(r72, @selector(count));
    r74 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r73);
    r75 = DYMsg(arg0, @selector(gestureRecognizers));
    r76 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, (v29 - 0xf0), 16);
    if (!r76) goto label_0x37bb7c;

label_0x37ba10: ;

label_0x37ba14: ;
    if ((*@"bounds") == (*@"bounds")) goto label_0x37ba30;
    r77 = DYCallSDK(objc_enumerationMutation, r75);

label_0x37ba30: ;
    r78 = hook_or_fn_0x379e80(@"address"[0]);
    r79 = [@"address"[0] isEnabled];
    r80 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r79);
    r81 = [@"address"[0] state];
    if (r81 > 5) goto label_0x37bab4;
    r82 = [@"address"[0] delegate];
    if (!r82) goto label_0x37bb08;
    r83 = [@"address"[0] delegate];
    r84 = hook_or_fn_0x379e80(r83, r79);
    goto label_0x37bb0c;

label_0x37bb0c: ;
    r85 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2c0, &local_0x470, 4);
    r86 = DYMsg(r74, @selector(addObject:), r85);
    if (((r82 == 0) & 1)) goto label_0x37bb50;
    if ((0 + 1) < r76) goto label_0x37ba14;
    r87 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, (v29 - 0xf0), 16);
    if (r87) goto label_0x37ba10;
    goto label_0x37bb8c;
    r88 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), NSArray0__struct, @"gestures");

label_0x37bba8: ;
    r89 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r90 = DYCallSDK(objc_opt_isKindOfClass, arg0, r89);
    if (!(r90 & 1)) goto label_0x37bd04;
    r91 = DYMsg(arg0, @selector(text));
    r92 = DYMsg(arg0, @selector(attributedText));
    r93 = DYMsg(r92, @selector(string));
    r94 = DYMsg(arg0, @selector(font));
    r95 = hook_or_fn_0x37c30c(r94, r89);
    r96 = DYMsg(arg0, @selector(textColor));
    r97 = hook_or_fn_0x37fd1c(r96, r89);
    r98 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x280, &local_0x260, 4);
    r99 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), r98, @"label");

label_0x37bd04: ;
    r100 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r101 = DYCallSDK(objc_opt_isKindOfClass, arg0, r100);
    if (!(r101 & 1)) goto label_0x37be30;
    r102 = DYMsg(arg0, @selector(titleForState:), 0);
    if (r102) goto label_0x37bd6c;
    r103 = DYMsg(arg0, @selector(currentTitle));

label_0x37bd6c: ;
    r104 = DYMsg(arg0, @selector(isEnabled));
    r105 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r104);
    r106 = DYMsg(arg0, @selector(isSelected));
    r107 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r106);
    r108 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x248, &local_0x230, 3);
    r109 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), r108, @"button");
    if (!(r102 == 0)) goto label_0x37be28;

label_0x37be30: ;
    r110 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r111 = DYCallSDK(objc_opt_isKindOfClass, arg0, r110);
    if (arg2 != 1) goto label_0x37bf88;
    r112 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r113 = DYMsg(arg0, @selector(allTargets));
    r114 = DYMsg(r113, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, (v29 - 0xf0), 16);
    if (!r114) goto label_0x37bf6c;

label_0x37beb0: ;

label_0x37beb4: ;
    if ((*@"bounds") == (*@"bounds")) goto label_0x37bec4;
    r115 = DYCallSDK(objc_enumerationMutation, r113);

label_0x37bec4: ;
    r116 = DYMsg(arg0, @selector(allControlEvents));
    r117 = [(id)arg0 actionsForTarget:@"address"[0] forControlEvent:r116];
    r118 = hook_or_fn_0x379e80(@"address"[0], @"address"[0], r116);
    r119 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2c0, &local_0x470, 2);
    r120 = DYMsg(r112, @selector(addObject:), r119);
    if ((0 + 1) < r114) goto label_0x37beb4;
    r121 = DYMsg(r113, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, (v29 - 0xf0), 16);
    if (r121) goto label_0x37beb0;
    r122 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), r112, @"controlTargets");

label_0x37bf88: ;
    r123 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r124 = DYCallSDK(objc_opt_isKindOfClass, arg0, r123);
    if (!(r124 & 1)) goto label_0x37c190;
    r125 = DYMsg(arg0, @selector(contentOffset));
    r126 = hook_or_fn_0x37b00c(r125, r123);
    r127 = DYMsg(arg0, @selector(contentSize));
    r128 = hook_or_fn_0x379fcc(r127, r123);
    r129 = hook_or_fn_0x379fcc(r128, r123);
    r130 = DYCallSDK(NSStringFromCGSize, r129, r123);
    r131 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x420, 3);
    r132 = DYMsg(arg0, @selector(contentInset));
    r133 = DYCallSDK(NSStringFromUIEdgeInsets, r132, r123, (v29 - 0xf0), &local_0x420);
    r134 = DYMsg(arg0, @selector(adjustedContentInset));
    r135 = DYCallSDK(NSStringFromUIEdgeInsets, r134, r123, (v29 - 0xf0), &local_0x420);
    r136 = DYMsg(arg0, @selector(isPagingEnabled));
    r137 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r136);
    r138 = DYMsg(arg0, @selector(isScrollEnabled));
    r139 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r138);
    r140 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x200, &local_0x1d0, 6);
    r141 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), r140, @"scrollView");

label_0x37c190: ;
    r142 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r143 = DYCallSDK(objc_opt_isKindOfClass, arg0, r142);
    if (!(r143 & 1)) goto label_0x37c1e4;
    r144 = DYMsg(arg0, @selector(effect));
    r145 = hook_or_fn_0x37c30c(r144, r142);
    r146 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), r145, @"visualEffect");

label_0x37c1e4: ;
    if (!arg2) goto label_0x37c2c4;
    r147 = DYMsg(arg0, @selector(constraints));
    r148 = DYMsg(r147, @selector(count));
    if (((r148 == 0) & 1)) goto label_0x37c2c4;
    r149 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r150 = DYMsg(arg0, @selector(constraints));
    r151 = DYMsg(r150, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x150, 16);
    if (!r151) goto label_0x37c2ac;

label_0x37c250: ;

label_0x37c254: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37c264;
    r152 = DYCallSDK(objc_enumerationMutation, r150);

label_0x37c264: ;
    r153 = hook_or_fn_0x37c30c(v8[0]);
    r154 = DYMsg(r149, @selector(addObject:), r153);
    r155 = DYMsg(r149, @selector(count));
    if (r155 > 39) goto label_0x37c2ac;
    if ((0 + 1) < r151) goto label_0x37c254;
    r156 = DYMsg(r150, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x150, 16);
    if (r156) goto label_0x37c250;
    r157 = DYMsg(r67, @selector(setObject:forKeyedSubscript:), r149, @"constraints");
    if (stack_chk_guard != v8) goto label_0x37c2e4;
    return r67;

label_0x37c2e4: ;
    goto label_0x37c2f4;
    goto label_0x37c2f4;
    goto label_0x37c2f4;

label_0x37c2f4: ;
    if (w1 != 1) goto label_0x37c308;
    r158 = DYCallSDK(objc_begin_catch);
    r159 = DYCallSDK(objc_end_catch, r158);
    goto label_0x37bf70;

label_0x37c308: ;
    r160 = __Unwind_Resume();

label_0x37b800: ;
label_0x37b848: ;
label_0x37b90c: ;
label_0x37bab4: ;
label_0x37bb08: ;
label_0x37bb50: ;
label_0x37bb7c: ;
label_0x37bb84: ;
label_0x37bb8c: ;
label_0x37be28: ;
label_0x37bf6c: ;
label_0x37bf70: ;
label_0x37c2ac: ;
label_0x37c2c4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIAuthorWrenchViewController

@implementation DIAuthorWrenchViewController

// [0x3757cc..0x375810]
- (BOOL)capturesFullScreenTouches {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(pickingElement));
    if (!(r1 & 1)) goto label_0x3757ec;
    goto label_0x375804;

label_0x3757ec: ;
    r2 = DYMsg(1, @selector(presentedViewController));

label_0x375804: ;
    return (r2 != 0);
}

// [0x375810..0x3758b4]
- (void)loadView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x3768b8(self, v30);
    if (!r1) goto label_0x375848;
    r2 = DYMsg(r1, @selector(bounds));
    goto label_0x375864;

label_0x375848: ;
    r3 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r4 = DYMsg(r3, @selector(bounds));

label_0x375864: ;
    r5 = DYMsg(DYMsg(objc_getClass("DIAuthorWrenchOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(r5, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(r5, @selector(setOpaque:), 0);
    r9 = DYMsg(self, @selector(setView:), r5);
    return;
}

// [0x3758b4..0x375dec]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82;
    DYVal v3, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAuthorWrenchViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_pickShieldView = r4;
    r5 = DYMsg(self->_pickShieldView, @selector(setAutoresizingMask:), 18);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 18, v3, v4, v5);
    r7 = DYMsg(self->_pickShieldView, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(self->_pickShieldView, @selector(setHidden:), 1);
    r9 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handlePickTap:));
    r10 = DYMsg(self->_pickShieldView, @selector(addGestureRecognizer:), r9);
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(addSubview:), self->_pickShieldView);
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.45, 1, d3));
    self->_pickHighlightBox = r13;
    r14 = DYMsg(self->_pickHighlightBox, @selector(setUserInteractionEnabled:), 0);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, @selector(handlePickTap:), v4, v5);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(self->_pickHighlightBox, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderColor:), r16);
    r19 = DYMsg(self->_pickHighlightBox, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderWidth:), 2);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r16, @selector(handlePickTap:), v4, v5);
    r22 = DYMsg(self->_pickHighlightBox, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(self->_pickHighlightBox, @selector(setHidden:), 1);
    r24 = DYMsg(self->_pickShieldView, @selector(addSubview:), self->_pickHighlightBox);
    r25 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(2, 0.45, 1, 0.18));
    self->_pickBannerLbl = r25;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_pickHighlightBox, @selector(handlePickTap:));
    r27 = DYMsg(self->_pickBannerLbl, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r29 = DYMsg(self->_pickBannerLbl, @selector(setTextColor:), r28);
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r28, @selector(handlePickTap:));
    r31 = DYMsg(self->_pickBannerLbl, @selector(setFont:), r30);
    r32 = DYMsg(self->_pickBannerLbl, @selector(setTextAlignment:), 1);
    r33 = DYMsg(self->_pickBannerLbl, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerRadius:), 18);
    r35 = DYMsg(self->_pickBannerLbl, @selector(setClipsToBounds:), 1);
    r36 = DYMsg(self->_pickBannerLbl, @selector(setText:), @"点击屏幕任意元素即可精准采集 · 点扳手取消");
    r37 = DYMsg(self->_pickShieldView, @selector(addSubview:), self->_pickBannerLbl);
    r38 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_wrenchBtn = r38;
    r39 = DYMsg(self->_wrenchBtn, @selector(setFrame:), CGRectMake(0.0, 0.0, 48, 0.18));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @selector(handlePickTap:));
    r41 = DYMsg(self->_wrenchBtn, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r43 = DYMsg(self->_wrenchBtn, @selector(setTintColor:), r42);
    r44 = DYMsg(self->_wrenchBtn, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), 24);
    r46 = DYMsg(self->_wrenchBtn, @selector(layer));
    r47 = DYMsg(r46, @selector(setBorderWidth:), 0.8);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r42, @selector(handlePickTap:));
    r49 = DYMsg(r48, @selector(CGColor));
    r50 = DYMsg(self->_wrenchBtn, @selector(layer));
    r51 = DYMsg(r50, @selector(setBorderColor:), r49);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r53 = DYMsg(r52, @selector(CGColor));
    r54 = DYMsg(self->_wrenchBtn, @selector(layer));
    r55 = DYMsg(r54, @selector(setShadowColor:), r53);
    r56 = DYMsg(self->_wrenchBtn, @selector(layer));
    r57 = DYMsg(r56, @selector(setShadowOpacity:), r53);
    r58 = DYMsg(self->_wrenchBtn, @selector(layer));
    r59 = DYMsg(r58, @selector(setShadowRadius:), r53);
    r60 = DYMsg(self->_wrenchBtn, @selector(layer));
    r61 = DYMsg(r60, @selector(setShadowOffset:), r53);
    r62 = DYMsg(self->_wrenchBtn, @selector(setAccessibilityLabel:), @"DYins Author Wrench");
    r63 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"wrench.fill");
    if (!r63) goto label_0x375cf8;
    r64 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, @selector(handlePickTap:));
    r65 = DYMsg(r63, @selector(imageByApplyingSymbolConfiguration:), r64);
    r66 = DYMsg(self->_wrenchBtn, @selector(setImage:forState:), r65, 0);
    goto label_0x375d08;

label_0x375cf8: ;
    r67 = DYMsg(self->_wrenchBtn, @selector(setTitle:forState:), @"W", 0);

label_0x375d08: ;
    r68 = DYMsg(self->_wrenchBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleWrenchTap), 64);
    r69 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleWrenchPan:));
    r70 = DYMsg(self->_wrenchBtn, @selector(addGestureRecognizer:), r69);
    r71 = DYMsg(self, @selector(view));
    r72 = DYMsg(r71, @selector(addSubview:), self->_wrenchBtn);
    r73 = DYMsg(self->_wrenchBtn, @selector(bounds));
    r74 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_countdownLbl = r74;
    r75 = DYMsg(self->_countdownLbl, @selector(setAutoresizingMask:), 18);
    r76 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 18, @selector(handleWrenchPan:));
    r77 = DYMsg(self->_countdownLbl, @selector(setFont:), r76);
    r78 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r76, @selector(handleWrenchPan:), 64, v5);
    r79 = DYMsg(self->_countdownLbl, @selector(setTextColor:), r78);
    r80 = DYMsg(self->_countdownLbl, @selector(setTextAlignment:), 1);
    r81 = DYMsg(self->_countdownLbl, @selector(setHidden:), 1);
    r82 = DYMsg(self->_wrenchBtn, @selector(addSubview:), self->_countdownLbl);
    return;
}

// [0x375dec..0x375f1c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    double d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAuthorWrenchViewController")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(safeAreaInsets));
    r4 = DYMsg(self, @selector(didPlaceBtn));
    if ((r4 & 1)) goto label_0x375e8c;
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self, @selector(wrenchBtn));
    r9 = DYMsg(r8, @selector(setCenter:), v2);
    r10 = DYMsg(self, @selector(setDidPlaceBtn:), 1);

label_0x375e8c: ;
    r11 = DYMsg(self, @selector(clampWrenchButton));
    r12 = DYMsg(self, @selector(view));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13);
    r15 = DYMsg(self, @selector(view));
    r16 = DYMsg(r15, @selector(bounds));
    r17 = DYCallSDK(CGRectGetWidth, r16);
    r18 = DYMsg(self, @selector(pickBannerLbl));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(10, 0.5, d2, 36));
    return;
}

// [0x375f1c..0x376028]
- (void)clampWrenchButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v2, v30;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(safeAreaInsets));
    r3 = DYMsg(self, @selector(wrenchBtn));
    r4 = DYMsg(r3, @selector(center));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, v30);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, v30);
    r11 = DYMsg(self, @selector(wrenchBtn));
    r12 = DYMsg(r11, @selector(setCenter:), v2);
    return;
}

// [0x376028..0x3760f0]
- (void)handleWrenchPan:(id)handleWrenchPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(handleWrenchPan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(wrenchBtn));
    r4 = DYMsg(r3, @selector(center));
    r5 = DYMsg(self, @selector(wrenchBtn));
    r6 = DYMsg(r5, @selector(center));
    r7 = DYMsg(self, @selector(wrenchBtn));
    r8 = DYMsg(r7, @selector(setCenter:), r1);
    r9 = DYMsg(self, @selector(view));
    r10 = DYMsg(handleWrenchPan, @selector(setTranslation:inView:), r9, v3);
    DYMsg(self, @selector(clampWrenchButton));
    return;
}

// [0x3760f0..0x37613c]
- (void)exitPickMode {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setPickingElement:), 0);
    r2 = DYMsg(self, @selector(pickShieldView));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(self, @selector(pickHighlightBox));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    return;
}

// [0x37613c..0x376214]
- (void)handlePickTap:(id)handlePickTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3, v4;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(handlePickTap, @selector(locationInView:), r1);
    r3 = DYMsg(self, @selector(exitPickMode));
    r4 = hook_or_fn_0x3768b8(r3, r1);
    if (!r4) goto label_0x376208;
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    r7 = DYMsg(r4, @selector(convertPoint:fromWindow:), r6, v3);
    r8 = DYMsg(r4, @selector(hitTest:withEvent:), 0, v3);
    r9 = DYMsg(self, @selector(startExportSelectedView:tapPoint:tag:), ((r8 == 0) ? DYVal(r4 ) : DYVal(r8)), @"element", v4);

label_0x376208: ;
    return;
}

// [0x376214..0x3764c4]
- (void)handleWrenchTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78;
    DYVal v30;
    r1 = hook_or_fn_0x380e08(self);
    if (!(r1 & 1)) goto label_0x37626c;
    r2 = DYMsg(self, @selector(pickingElement));
    if (!r2) goto label_0x376288;
    DYMsg(self, @selector(exitPickMode));
    return;

label_0x37626c: ;
    hook_or_fn_0x380090(0, v30);
    return;

label_0x376288: ;
    r3 = DYMsg(self, @selector(exportBusy));
    if ((r3 & 1)) goto label_0x3764b0;
    r4 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"★ DYins 作者排障采集", @"截图自动剔除悬浮扳手，含视图/VC树、类头文件、全量探针与卡顿栈", 0);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"导出本页完整排障 ZIP", 0, &local_0x78);
    r6 = DYMsg(r4, @selector(addAction:), r5);
    r7 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"点选元素精准采集 ZIP", 0, &local_0x50);
    r8 = DYMsg(r4, @selector(addAction:), r7);
    r9 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"延迟 3 秒采集 ZIP（抓侧滑/动效）", 0, &local_0x28);
    r10 = DYMsg(r4, @selector(addAction:), r9);
    r11 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"导出轻量化诊断 JSON", 0, &local_0x0);
    r12 = DYMsg(r4, @selector(addAction:), r11);
    r13 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"隐藏悬浮扳手", 2, __global_block_0x3801b4);
    r14 = DYMsg(r4, @selector(addAction:), r13);
    r15 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r16 = DYMsg(r4, @selector(addAction:), r15);
    r17 = DYMsg(r4, @selector(popoverPresentationController));
    if (!r17) goto label_0x3764a8;
    r18 = DYMsg(self, @selector(wrenchBtn));
    r19 = DYMsg(r4, @selector(popoverPresentationController));
    r20 = DYMsg(r19, @selector(setSourceView:), r18);
    r21 = DYMsg(self, @selector(wrenchBtn));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYMsg(r4, @selector(popoverPresentationController));
    r24 = DYMsg(r23, @selector(setSourceRect:), r18);
    r25 = DYMsg(self, @selector(presentViewController:animated:completion:), r4, 1, 0);

label_0x3764b0: ;
    return;

label_0x3764a8: ;
    return;
}

// [0x3764c4..0x376648]
- (void)startDelayedCaptureSeconds:(NSInteger)startDelayedCaptureSeconds {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x48;
    DYVal v0, v29;
    r1 = DYMsg(self, @selector(exportBusy));
    if ((r1 & 1)) goto label_0x376628;
    r2 = DYMsg(self, @selector(setExportBusy:), 1);
    r3 = DYMsg(self, @selector(wrenchBtn));
    r4 = DYMsg(r3, @selector(imageView));
    r5 = DYMsg(r4, @selector(setAlpha:), 0.0);
    r6 = DYMsg(self, @selector(countdownLbl));
    r7 = DYMsg(r6, @selector(setHidden:), 0);
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r9 = DYMsg(self, @selector(countdownLbl));
    r10 = DYMsg(r9, @selector(setText:), r8);
    *(v29 - 0x48) = /* weak */ self;
    g_data_0x748888 = &local_0x10;
    r11 = DYCallSDK(dispatch_time, 0, 0x3b9aca00, r8);
    r12 = DYCallSDK(dispatch_after, r11, dispatch_main_q, g_data_0x748888[0x28]);
    r13 = __Block_object_dispose(&local_0x48, 8, g_data_0x748888[0x28]);
    r14 = __Block_object_dispose((v29 - 0x40), 8, g_data_0x748888[0x28]);

label_0x376628: ;
    return;
    r15 = __Block_object_dispose((v29 - 0x40), 8);
    r16 = __Unwind_Resume(v0, 8);
    return;
}

// [0x376648..0x376724]
- (void)startExportSelectedView:(id)startExportSelectedView tapPoint:(CGPoint)tapPoint tag:(id)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x380e08(tapPoint, v30, startExportSelectedView, tapPoint);
    if (!r1) goto label_0x376714;
    r2 = DYMsg(self, @selector(exportBusy));
    if ((r2 & 1)) goto label_0x376714;
    r3 = hook_or_fn_0x3768b8(r2, v30, startExportSelectedView, tapPoint);
    if (!r3) goto label_0x376710;
    r4 = DYMsg(self, @selector(setExportBusy:), 1);
    r5 = hook_or_fn_0x376960(r3, startExportSelectedView, tapPoint, tapPoint);
    r6 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"DYins 排障采集", @"正在生成排障 ZIP...", 1);
    r7 = DYMsg(self, @selector(presentViewController:animated:completion:), r6, 1, &local_0x8);
    return;

label_0x376710: ;
label_0x376714: ;
    return;
}

// [0x376724..0x376730]
- (id)wrenchBtn {
    return self->_wrenchBtn;
}

// [0x376730..0x37675c]
- (void)setWrenchBtn:(id)wrenchBtn {
    self->_wrenchBtn = wrenchBtn;
    return;
}

// [0x37675c..0x376768]
- (id)countdownLbl {
    return self->_countdownLbl;
}

// [0x376768..0x376794]
- (void)setCountdownLbl:(id)countdownLbl {
    self->_countdownLbl = countdownLbl;
    return;
}

// [0x376794..0x3767a0]
- (id)pickShieldView {
    return self->_pickShieldView;
}

// [0x3767a0..0x3767cc]
- (void)setPickShieldView:(id)pickShieldView {
    self->_pickShieldView = pickShieldView;
    return;
}

// [0x3767cc..0x3767d8]
- (id)pickBannerLbl {
    return self->_pickBannerLbl;
}

// [0x3767d8..0x376804]
- (void)setPickBannerLbl:(id)pickBannerLbl {
    self->_pickBannerLbl = pickBannerLbl;
    return;
}

// [0x376804..0x376810]
- (id)pickHighlightBox {
    return self->_pickHighlightBox;
}

// [0x376810..0x37683c]
- (void)setPickHighlightBox:(id)pickHighlightBox {
    self->_pickHighlightBox = pickHighlightBox;
    return;
}

// [0x37683c..0x376848]
- (BOOL)didPlaceBtn {
    return self->_didPlaceBtn;
}

// [0x376848..0x376854]
- (void)setDidPlaceBtn:(BOOL)didPlaceBtn {
    self->_didPlaceBtn = didPlaceBtn;
    return;
}

// [0x376854..0x376860]
- (BOOL)pickingElement {
    return self->_pickingElement;
}

// [0x376860..0x37686c]
- (void)setPickingElement:(BOOL)pickingElement {
    self->_pickingElement = pickingElement;
    return;
}

// [0x37686c..0x376878]
- (BOOL)exportBusy {
    return self->_exportBusy;
}

// [0x376878..0x376884]
- (void)setExportBusy:(BOOL)exportBusy {
    self->_exportBusy = exportBusy;
    return;
}


@end
