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
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x376920;

label_0x3768f0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x376900;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] isKeyWindow];
    if ((r4 & 1)) goto label_0x37693c;
    if ((0 + 1) < r2) goto label_0x3768f4;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x3768f0;
    r6 = [(id)r1 firstObject];
    goto label_0x376944;
    if ((*stack_chk_guard) != (*v8)) goto label_0x37695c;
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
    r1 = [DIWrenchCaptureContext new];
    r2 = [(id)r1 setCaptureTag:((arg2 == 0) ? @"page" : arg2)];
    r3 = hook_or_fn_0x379d1c(r2, arg1, ((arg2 == 0) ? @"page" : arg2), v30);
    r4 = [NSMutableArray array];
    r5 = [NSMutableArray array];
    r6 = [NSMutableArray array];
    r7 = [NSMutableArray array];
    r8 = [NSMutableArray array];
    r9 = [NSMutableString string];
    r10 = [NSMutableString string];
    r11 = [NSHashTable weakObjectsHashTable];
    r12 = [NSHashTable weakObjectsHashTable];
    r13 = [NSMutableSet set];
    r14 = [(id)r3 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2a8 count:16];
    if (!r14) goto label_0x376d74;

label_0x376acc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x376ae0;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x376ae0: ;
    r16 = hook_or_fn_0x379e80(v8[0]);
    r17 = [NSString stringWithFormat:@"%p"];
    r18 = [v8[0] frame];
    r19 = hook_or_fn_0x379eb0(r18, @"%p");
    r20 = [v8[0] windowLevel];
    r21 = hook_or_fn_0x379fcc(r20, @"%p");
    r22 = [v8[0] isKeyWindow];
    r23 = [NSNumber numberWithBool:r22];
    r24 = [v8[0] rootViewController];
    if (!r24) goto label_0x376c00;
    r25 = [v8[0] rootViewController];
    r26 = hook_or_fn_0x379e80(r25, r22);
    goto label_0x376c04;

label_0x376c04: ;
    r27 = [NSDictionary dictionaryWithObjects:&local_0x278 forKeys:&local_0x248 count:6];
    r28 = [(id)r4 addObject:r27];
    if (!r24) goto label_0x376c40;
    r29 = hook_or_fn_0x379ff0(v8[0], 0, r27, &local_0x248);
    r30 = [(id)r5 addObject:r29];
    r31 = hook_or_fn_0x37a380(v8[0], 0, r9, &local_0x248);
    r32 = hook_or_fn_0x37a8ec(v8[0], r13, r9, &local_0x248);
    r33 = [v8[0] rootViewController];
    r34 = hook_or_fn_0x37a99c(r33, r13, r12, &local_0x248);
    r35 = [v8[0] rootViewController];
    if (!r35) goto label_0x376d50;
    r36 = hook_or_fn_0x379e80(v8[0], r13, r12, &local_0x248);
    r37 = [NSString stringWithFormat:@"%p"];
    r38 = [(id)r10 appendFormat:@"Window %@ %@\n"];
    r39 = [v8[0] rootViewController];
    r40 = hook_or_fn_0x37aaa4(r39, 1, r10, r11);

label_0x376d50: ;
    if ((0 + 1) < r14) goto label_0x376ad0;
    r41 = [(id)r3 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2a8 count:16];
    if (r41) goto label_0x376acc;
    r42 = [NSMutableArray array];
    if (!arg1) goto label_0x376df0;

label_0x376da4: ;
    if (0 >= 0x64) goto label_0x376df0;
    r43 = hook_or_fn_0x37b0bc(arg1, 0, (0 == 0));
    r44 = [(id)r42 addObject:r43];
    r45 = [(id)arg1 superview];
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
    r50 = [NSString stringWithFormat:@"%p"];
    r51 = [NSDictionary dictionaryWithObjects:&local_0x1f8 forKeys:&local_0x1e8 count:2];
    goto label_0x376ee8;

label_0x376ee4: ;

label_0x376ee8: ;
    r52 = [NSDictionary dictionaryWithObjects:&local_0x228 forKeys:&local_0x208 count:4];
    r53 = [(id)r1 setSelectedViewJSON:r52];
    if (!r46) goto label_0x376f38;

label_0x376f38: ;
    if (!arg1) goto label_0x376f44;
    r54 = [NSBundle mainBundle];
    r55 = [NSDate date];
    r56 = hook_or_fn_0x37c30c(r55);
    r57 = [(id)r1 captureTag];
    r58 = [(id)r54 bundleIdentifier];
    r59 = [(id)r54 infoDictionary];
    r60 = [(id)r59 objectForKeyedSubscript:@"CFBundleShortVersionString"];
    r61 = [(id)r54 infoDictionary];
    r62 = [(id)r61 objectForKeyedSubscript:(*kCFBundleVersionKey)];
    r63 = UIDevice.currentDevice;
    r64 = [(id)r63 systemVersion];
    r65 = UIScreen.mainScreen;
    r66 = [(id)r65 bounds];
    r67 = hook_or_fn_0x379eb0(r66, (*kCFBundleVersionKey));
    r68 = [NSDictionary dictionaryWithObjects:&local_0x1a8 forKeys:&local_0x168 count:8];
    r69 = [(id)r1 setMetadata:r68];
    r70 = [(id)r1 setWindowsJSON:r4];
    r71 = [(id)r1 setViewTreeJSON:r5];
    r72 = [(id)r1 setViewTreeText:r9];
    r73 = [(id)r1 setViewControllersText:r10];
    r74 = [(id)r1 setLayersJSON:r6];
    r75 = [(id)r13 allObjects];
    r76 = [(id)r1 setPageClassNames:r75];
    r77 = hook_or_fn_0x379d1c(arg0, r75, &local_0x168);
    r78 = [(id)r77 sortedArrayUsingComparator:__global_block_0x37fcb8];
    r79 = [(id)r78 count];
    if (r79) goto label_0x377218;
    r80 = [NSArray arrayWithObjects:&local_0x328 count:1];
    r81 = [(id)arg0 bounds];
    r82 = DY_SDK_CALL(UIGraphicsBeginImageContextWithOptions, 0, &local_0x328, 1);
    r83 = [(id)r80 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xf0) count:16];
    if (!r83) goto label_0x3772a4;

label_0x377240: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x377250;
    r84 = DY_SDK_CALL(objc_enumerationMutation, r80);

label_0x377250: ;
    r85 = [v8[0] bounds];
    r86 = [v8[0] drawViewHierarchyInRect:0 afterScreenUpdates:v3];
    if ((r86 & 1)) goto label_0x37728c;
    r87 = [v8[0] layer];
    r88 = DY_SDK_CALL(UIGraphicsGetCurrentContext, r87, 0);
    r89 = [(id)r87 renderInContext:r88];
    if ((0 + 1) < r83) goto label_0x377244;
    r90 = [(id)r80 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xf0) count:16];
    if (r90) goto label_0x377240;
    r91 = DY_SDK_CALL(UIGraphicsGetImageFromCurrentImageContext, r80, &local_0x120, (v29 - 0xf0));
    r92 = DY_SDK_CALL(UIGraphicsEndImageContext, r91, &local_0x120, (v29 - 0xf0));
    if (!r91) goto label_0x3772d4;
    r93 = DY_SDK_CALL(UIImagePNGRepresentation, r91, &local_0x120, (v29 - 0xf0));
    goto label_0x3772e4;
    r94 = [NSData data];

label_0x3772e4: ;
    r95 = [(id)r1 setScreenshotPNG:v0];
    r96 = hook_or_fn_0x37329c(v0, v0);
    r97 = [(id)r1 setDyinsDiagnosticsJSON:((r96 == 0) ? NSDictionary0__struct : r96)];
    r98 = [NSMutableString string];
    r99 = [(id)r98 appendFormat:@"===== DYins 作者排障全栈探针 (v%@) =====\n"];
    r100 = [NSDate date];
    r101 = [(id)r98 appendFormat:@"时间: %@\n"];
    r102 = hook_or_fn_0x3812a4(r100, @"时间: %@\n");
    r103 = hook_or_fn_0x380e08(r102, @"时间: %@\n");
    r104 = hook_or_fn_0x47c758(r103, @"时间: %@\n");
    r105 = [(id)r98 appendFormat:@"授权状态: authorized=%d authorSelf=%d status=%@\n"];
    r106 = hook_or_fn_0x3812a4(r104, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r107 = hook_or_fn_0x45c7b8(r106, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r108 = hook_or_fn_0x45b3a4(r107, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r109 = hook_or_fn_0x4590c8(r108, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r110 = hook_or_fn_0x4509b4(r109, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r111 = hook_or_fn_0x45cbb0(r110, @"授权状态: authorized=%d authorSelf=%d status=%@\n");
    r112 = [(id)r98 appendFormat:@"Ins总开关=%d 首页=%d 底栏=%d 顶栏=%d Reels=%d 评论=%d\n\n"];
    r113 = [(id)r3 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xf0) count:16];
    if (!r113) goto label_0x377500;

label_0x377434: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x377444;
    r114 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r115 = hook_or_fn_0x37c370((*v8)[0]);
    if (r115) goto label_0x377480;
    if ((0 + 1) < r113) goto label_0x377438;
    r116 = [(id)r3 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xf0) count:16];
    if (r116) goto label_0x377434;
    goto label_0x377514;

label_0x377480: ;
    r117 = hook_or_fn_0x379e80(v0);
    r118 = [NSString stringWithFormat:@"%p"];
    r119 = [(id)v0 frame];
    r120 = DY_SDK_CALL(NSStringFromCGRect, r119, @"%p");
    r121 = [NSString stringWithFormat:@"%@ %@ frame=%@"];
    goto label_0x377514;

label_0x377500: ;
    r122 = [(id)r98 appendFormat:@"----- 交互与转场现场 -----\nfirstResponder: %@\n"];
    if ((1 & 1)) goto label_0x37753c;

label_0x37753c: ;
    r123 = [(id)r8 count];
    r124 = [(id)r8 count];
    if (!r124) goto label_0x377574;
    r125 = [(id)r8 componentsJoinedByString:@" | "];
    goto label_0x37757c;

label_0x377574: ;

label_0x37757c: ;
    r126 = [(id)r98 appendFormat:@"活跃转场(%lu): %@\n"];
    if (!r124) goto label_0x37759c;
    r127 = [(id)r7 count];
    r128 = [(id)r7 count];
    if (!r128) goto label_0x3775cc;
    r129 = [(id)r7 componentsJoinedByString:@" | "];
    goto label_0x3775d4;

label_0x3775cc: ;

label_0x3775d4: ;
    r130 = [(id)r98 appendFormat:@"活跃手势(%lu): %@\n\n"];
    if (!r128) goto label_0x3775ec;
    r131 = (&local_0x328[0x10])(&local_0x328, @"文案与昵称外观 (InfoAppearance)", __global_block_0x37f9a8);
    return (&local_0x328[0x10])(&local_0x328, @"底栏背景 (TabBarBackdrop)", __global_block_0x37f79c);
    return (&local_0x328[0x10])(&local_0x328, @"底栏页面沉浸 (TabBarPageImmersion)", __global_block_0x37f430);
    return (&local_0x328[0x10])(&local_0x328, @"长按菜单与玻璃 (LongPressMenu / FeedMenuGlass)", __global_block_0x37f334);
    return (&local_0x328[0x10])(&local_0x328, @"评论区顶部净化 (CommentHeader)", __global_block_0x37ef38);
    return (&local_0x328[0x10])(&local_0x328, @"播放页净化 (PlaybackClean)", __global_block_0x37e4cc);
    return (&local_0x328[0x10])(&local_0x328, @"弹幕色彩 (DanmakuColor)", __global_block_0x37dfbc);
    return (&local_0x328[0x10])(&local_0x328, @"消息与主页净化 (MessageClean / ProfileClean)", __global_block_0x37c524);
    r132 = [(id)r1 setDyinsProbesText:r98];
    if ((*stack_chk_guard) != &local_0x328[0x10]) goto label_0x37776c;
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
    r1 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_async, r1, &local_0x8, arg2, arg3);
    return arg0[0x20];
}

// [0x3777e4..0x3778c4]
DYVal hook_or_fn_0x3777e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x58, local_0x60, local_0x68;
    DYVal v19;
    r1 = hook_or_fn_0x377910(v19, &local_0x68, &local_0x60, &local_0x58);
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, &local_0x60, &local_0x58);
    return v19;
}

// [0x3778c4..0x377910]
DYVal hook_or_fn_0x3778c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r1 = [(id)arg0 captureTag];
    r2 = [NSBundle mainBundle];
    r3 = [(id)r2 bundleIdentifier];
    r4 = [NSDate date];
    r5 = [(id)r4 timeIntervalSince1970];
    r6 = [NSString stringWithFormat:@"DYins-Debug-%@-%@-%lld"];
    r7 = DY_SDK_CALL(NSTemporaryDirectory, r1, arg1, @"DYins-Debug-%@-%@-%lld", arg3);
    r8 = [(id)r7 stringByAppendingPathComponent:r6];
    r9 = [(id)r6 stringByAppendingString:@".zip"];
    r10 = [(id)r7 stringByAppendingPathComponent:r9];
    r11 = [NSFileManager defaultManager];
    r12 = [(id)r11 removeItemAtPath:r8 error:0];
    r13 = [(id)r11 removeItemAtPath:r10 error:0];
    r14 = [(id)r11 createDirectoryAtPath:r8 withIntermediateDirectories:1 attributes:0 error:arg3];
    if (!r14) goto label_0x378f54;
    *arg2 = r8;
    r15 = [NSMutableArray array];
    r16 = [NSMutableArray array];
    r17 = (&hook_or_fn_0x3795d8)(arg1, @"写入截图与页面结构...", r8, 1);
    r18 = [(id)arg0 metadata];
    r19 = [(id)r18 objectForKeyedSubscript:@"generatedAt"];
    r20 = [(id)arg0 captureTag];
    r21 = [NSString stringWithFormat:@"DYins Author Debug Export (v%@)\nGenerated: %@\nMode: %@\n\nContents:\n- ui/screenshot.png         当前多窗口合成截图\n- page/view-tree.txt/.json  完整视图树（含 transform/zPosition/手势/文本）\n- page/view-controllers.txt 完整 VC 树（含导航栈全链路与转场态）\n- page/selected-view.json   点选目标元素详情（含 Target-Action/手势/约束/祖先链）\n- page/layers.json          CALayer 树\n- page/classes/*.h          本页全部类运行时头文件\n- dyins/diagnostics.json    DYins 全量配置、模块快照、主线程卡顿栈、最近 300 条事件\n- dyins/probes.txt          各模块实时探针与活跃手势/转场状态\n"];
    r22 = (@"1.1.8")(&local_0x150, @"README.txt", r21, 1);
    r23 = [(id)arg0 screenshotPNG];
    return (@"1.1.8")(&local_0x178, @"ui/screenshot.png", r23, 1);
    r24 = [(id)arg0 windowsJSON];
    return (@"1.1.8")(&local_0x120, @"page/windows.json", r24, 1);
    r25 = [(id)arg0 viewTreeText];
    return ((*&local_0x150))(&local_0x150, @"page/view-tree.txt", r25, 1);
    r26 = [(id)arg0 viewTreeJSON];
    return ((*&local_0x150))(&local_0x120, @"page/view-tree.json", r26, 1);
    r27 = [(id)arg0 selectedViewJSON];
    return ((*&local_0x150))(&local_0x120, @"page/selected-view.json", r27, 1);
    r28 = [(id)arg0 viewControllersText];
    return ((*&local_0x150))(&local_0x150, @"page/view-controllers.txt", r28, 1);
    r29 = [(id)arg0 layersJSON];
    return ((*&local_0x150))(&local_0x120, @"page/layers.json", r29, 1);
    r30 = ((*arg1))(arg1, @"写入 DYins 排障探针与诊断...", r29, 1);
    r31 = [(id)arg0 dyinsDiagnosticsJSON];
    return ((*arg1))(&local_0x120, @"dyins/diagnostics.json", r31, 1);
    r32 = [(id)arg0 dyinsProbesText];
    return ((*&local_0x150))(&local_0x150, @"dyins/probes.txt", r32, 1);
    r33 = ((*arg1))(arg1, @"导出本页类头文件...", r32, 1);
    r34 = [(id)arg0 pageClassNames];
    r35 = [(id)r34 sortedArrayUsingSelector:@selector(compare:)];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2b0 count:16];
    if (!r36) goto label_0x378730;

label_0x377e1c: ;
    if ((*v8) == (*r36)) goto label_0x377e30;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x377e30: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x377ec0;
    r38 = hook_or_fn_0x3796b0(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r38) goto label_0x378540;
    r39 = DY_SDK_CALL(NSStringFromClass, DY_SDK_CALL(NSClassFromString, v8[0]));
    r40 = [(id)r39 length];
    if (!r40) goto label_0x377ec8;
    r41 = DY_SDK_CALL(class_getImageName, DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r41) goto label_0x377ed0;
    r42 = hook_or_fn_0x379738(r41);
    r43 = [(id)r42 lastPathComponent];
    goto label_0x377ed8;

label_0x377ec0: ;
    goto label_0x378548;

label_0x377ec8: ;
    goto label_0x377f50;

label_0x377ed0: ;

label_0x377ed8: ;
    r44 = [(id)r39 hasPrefix:@"_Tt"];
    if ((r44 & 1)) goto label_0x377f28;
    r45 = [(id)r39 containsString:@"."];
    if ((r45 & 1)) goto label_0x377f28;
    r46 = [(id)r39 containsString:@"<"];
    if ((r46 & 1)) goto label_0x377f28;
    r47 = [(id)r39 containsString:@"`"];
    if (!r47) goto label_0x377f58;
    r48 = [NSString stringWithFormat:@"// Runtime Swift/Internal class: %@\n// Image: %@\n"];
    goto label_0x378544;
    r49 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(NSClassFromString, v8[0]), @"// Runtime Swift/Internal class: %@\n// Image: %@\n");
    if (!r49) goto label_0x377f78;
    r50 = DY_SDK_CALL(NSStringFromClass, r49, @"// Runtime Swift/Internal class: %@\n// Image: %@\n");
    goto label_0x377f84;

label_0x377f78: ;
    r51 = [NSMutableString string];
    r52 = [NSBundle mainBundle];
    r53 = [(id)r52 bundleIdentifier];
    r54 = [(id)r51 appendFormat:@"// Dumped by DYins Author Inspector (v%@)\n// Bundle: %@\n// Image: %@\n\n#import <Foundation/Foundation.h>\n#import <UIKit/UIKit.h>\n\n"];
    r55 = DY_SDK_CALL(class_copyProtocolList, DY_SDK_CALL(NSClassFromString, v8[0]), (v29 - 0xf0), @"// Dumped by DYins Author Inspector (v%@)\n// Bundle: %@\n// Image: %@\n\n#import <Foundation/Foundation.h>\n#import <UIKit/UIKit.h>\n\n");
    r56 = [NSMutableArray array];

label_0x37801c: ;
    if (0 >= v8) goto label_0x378054;
    r57 = DY_SDK_CALL(protocol_getName, r55[0]);
    if (!r57) goto label_0x37804c;
    r58 = hook_or_fn_0x379738(r57);
    r59 = [(id)r56 addObject:r58];

label_0x37804c: ;
    goto label_0x37801c;
    r60 = DY_SDK_CALL(free, r55);
    r61 = [(id)r56 count];
    if (!r61) goto label_0x3780a4;
    r62 = [(id)r56 componentsJoinedByString:@", "];
    r63 = [(id)r51 appendFormat:@"@interface %@ : %@ <%@>\n\n"];
    goto label_0x3780c0;

label_0x3780a4: ;
    r64 = [(id)r51 appendFormat:@"@interface %@ : %@\n\n"];

label_0x3780c0: ;
    r65 = DY_SDK_CALL(class_copyIvarList, DY_SDK_CALL(NSClassFromString, v8[0]), &local_0x1c0);
    if (!0) goto label_0x3780ec;
    r66 = [(id)r51 appendString:@"{\n"];

label_0x3780ec: ;

label_0x3780f0: ;
    if (0 >= 0) goto label_0x378158;
    r67 = DY_SDK_CALL(ivar_getName, r65[0]);
    r68 = DY_SDK_CALL(ivar_getTypeEncoding, r65[0]);
    if (!r67) goto label_0x378150;
    r69 = hook_or_fn_0x3797bc(r68);
    r70 = hook_or_fn_0x379738(r67);
    r71 = [(id)r51 appendFormat:@"    %@ %@;\n"];

label_0x378150: ;
    goto label_0x3780f0;

label_0x378158: ;
    if (!w8) goto label_0x37816c;
    r72 = [(id)r51 appendString:@"}\n\n"];
    r73 = DY_SDK_CALL(free, r65, @"}\n\n");
    r74 = DY_SDK_CALL(class_copyPropertyList, DY_SDK_CALL(NSClassFromString, v8[0]), &local_0x238, @"}\n\n");
    if (!0) goto label_0x37819c;
    r75 = [(id)r51 appendString:@"#pragma mark - Properties\n\n"];

label_0x37819c: ;

label_0x3781a0: ;
    if (0 >= 0) goto label_0x3783e8;
    r76 = DY_SDK_CALL(property_getName, r74[0]);
    if (!r76) goto label_0x3781f0;
    r77 = hook_or_fn_0x379738(r76);
    r78 = DY_SDK_CALL(property_getAttributes, r74[0]);
    if (!r78) goto label_0x3781f8;
    r79 = hook_or_fn_0x379738(r78);
    goto label_0x378200;

label_0x3781f0: ;
    goto label_0x3783cc;

label_0x3781f8: ;

label_0x378200: ;
    r80 = [@"" hasPrefix:@"T"];
    if (!r80) goto label_0x378294;
    r81 = [@"" substringFromIndex:1];
    r82 = [(id)r81 componentsSeparatedByString:@","];
    r83 = [(id)r82 firstObject];
    r84 = [((r83 == 0) ? @"@" : r83) UTF8String];
    r85 = hook_or_fn_0x3797bc(r84, @",");
    r86 = [NSMutableArray array];
    r87 = [@"" containsString:@",N"];
    r88 = [(id)r86 addObject:((r87 != 0) ? @"nonatomic" : @"atomic")];
    r89 = [@"" containsString:@",R"];
    if (!r89) goto label_0x3782f4;
    r90 = [(id)r86 addObject:@"readonly"];

label_0x3782f4: ;
    r91 = [@"" containsString:@",C"];
    if ((r91 & 1)) goto label_0x378370;
    r92 = [@"" containsString:@",W"];
    if ((r92 & 1)) goto label_0x378370;
    r93 = [(id)r85 containsString:@"*"];
    if ((r93 & 1)) goto label_0x378370;
    r94 = [(id)r85 isEqualToString:@"id"];
    r95 = [(id)r86 addObject:((r94 != 0) ? @"strong" : @"assign")];
    r96 = [(id)r86 componentsJoinedByString:@", "];
    r97 = [NSString stringWithFormat:@"@property (%@) %@ %@;"];
    r98 = [(id)r97 length];
    if (!r98) goto label_0x3783dc;
    r99 = [(id)r51 appendFormat:@"%@\n"];
    goto label_0x3781a0;

label_0x3783e8: ;
    r100 = DY_SDK_CALL(free, r74);
    r101 = DY_SDK_CALL(class_copyMethodList, DY_SDK_CALL(NSClassFromString, v8[0]), &local_0x200);
    if (!0) goto label_0x378418;
    r102 = [(id)r51 appendString:@"\n#pragma mark - Instance Methods\n\n"];

label_0x378418: ;

label_0x37841c: ;
    if (0 >= 0) goto label_0x378458;
    r103 = hook_or_fn_0x3799fc(r101[0], 0);
    r104 = [(id)r103 length];
    if (!r104) goto label_0x37844c;
    r105 = [(id)r51 appendFormat:@"%@\n"];
    goto label_0x37841c;
    r106 = DY_SDK_CALL(free, r101, 0, @"%@\n");
    r107 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(NSClassFromString, v8[0]), 0, @"%@\n");
    r108 = DY_SDK_CALL(class_copyMethodList, r107, &local_0x234, @"%@\n");
    if (!0) goto label_0x378488;
    r109 = [(id)r51 appendString:@"\n#pragma mark - Class Methods\n\n"];

label_0x378488: ;

label_0x37848c: ;
    if (0 >= 0) goto label_0x3784c8;
    r110 = hook_or_fn_0x3799fc(r108[0], 1);
    r111 = [(id)r110 length];
    if (!r111) goto label_0x3784bc;
    r112 = [(id)r51 appendFormat:@"%@\n"];
    goto label_0x37848c;
    r113 = DY_SDK_CALL(free, r108, 1, @"%@\n");
    r114 = [(id)r51 appendString:@"\n@end\n"];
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
    r115 = DY_SDK_CALL(objc_begin_catch, @"NSObject", 1, @"\n@end\n");
    r116 = DY_SDK_CALL(objc_end_catch, r115, 1, @"\n@end\n");

label_0x378540: ;

label_0x378544: ;
    r117 = [0 length];
    if (!r117) goto label_0x378700;
    r118 = [NSCharacterSet characterSetWithCharactersInString:@"/\\?%*|\"<>:"];
    r119 = [((v8[0] == 0) ? @"Unknown" : v8[0]) componentsSeparatedByCharactersInSet:r118];
    r120 = [(id)r119 componentsJoinedByString:@"_"];
    r121 = [(id)r120 length];
    if (r121 < 0x97) goto label_0x3785d8;
    r122 = [(id)r120 substringToIndex:150];

label_0x3785d8: ;
    r123 = [((v8[0] == 0) ? @"" : v8[0]) dataUsingEncoding:4];
    if (!r123) goto label_0x37860c;
    goto label_0x378620;
    r124 = [NSData data];
    r125 = [(id)r124 bytes];
    r126 = [(id)r124 length];
    if (0 >= r126) goto label_0x378664;
    goto label_0x378644;

label_0x378664: ;
    r127 = [(id)r122 length];
    r128 = [NSString stringWithFormat:@"%@-%08llx"];
    r129 = [(id)r128 stringByAppendingString:@".h"];
    r130 = [@"page/classes" stringByAppendingPathComponent:r129];
    r131 = (&local_0x150[0x10])(&local_0x150, r130, 0);
    if ((0 + 1) < r36) goto label_0x377e20;
    r132 = [(id)r35 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2b0 count:16];
    if (r132) goto label_0x377e1c;
    r133 = [(id)arg0 captureTag];
    r134 = [(id)arg0 metadata];
    r135 = [(id)r15 count];
    r136 = [NSNumber numberWithUnsignedInteger:r135];
    r137 = [(id)r16 count];
    r138 = [NSNumber numberWithUnsignedInteger:r137];
    r139 = [NSDictionary dictionaryWithObjects:&local_0x278 forKeys:&local_0x240 count:7];
    return (&local_0x120[0x10])(&local_0x120, @"manifest.json", r139, &local_0x240);
    r140 = (arg1[0x10])(arg1, @"正在打包 ZIP...", r139, &local_0x240);
    r141 = [NSFileManager defaultManager];
    r142 = [(id)r10 stringByDeletingLastPathComponent];
    r143 = [(id)r142 length];
    if (!r143) goto label_0x378910;
    r144 = [(id)r141 createDirectoryAtPath:r142 withIntermediateDirectories:1 attributes:0 error:&local_0x200];
    if (!(((0 != 0) ? r144 : (0 + 1)) & 1)) goto label_0x378ed8;

label_0x378910: ;
    r145 = [(id)r141 removeItemAtPath:r10 error:0];
    r146 = [NSData data];
    r147 = [(id)r141 createFileAtPath:r10 contents:r146 attributes:0];
    if (!(r147 & 1)) goto label_0x378eb4;
    r148 = [NSFileHandle fileHandleForWritingAtPath:r10];
    if (!r148) goto label_0x378fa8;
    r149 = [NSMutableData data];
    r150 = [NSMutableSet set];
    r151 = [(id)r15 countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xf0) count:16];
    if (!r151) goto label_0x378fe4;

label_0x3789c0: ;

label_0x3789c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3789d4;
    r152 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x3789d4: ;
    r153 = [(id)r141 fileExistsAtPath:v8[0] isDirectory:&local_0x1bf];
    if (!r153) goto label_0x378a44;
    if ((0 & 1)) goto label_0x378a44;
    r154 = [(id)r8 stringByAppendingString:@"/"];
    r155 = [v8[0] hasPrefix:r154];
    if (!r155) goto label_0x378a98;
    r156 = [(id)r154 length];
    r157 = [v8[0] substringFromIndex:r156];
    goto label_0x378ac0;

label_0x378a44: ;
    r158 = [v8[0] lastPathComponent];
    r159 = [NSString stringWithFormat:@"源文件缺失: %@"];
    r160 = hook_or_fn_0x379bd8(-3, r159, @"源文件缺失: %@");
    goto label_0x378b74;

label_0x378a98: ;
    r161 = [(id)r159 lastPathComponent];
    r162 = [(id)r150 containsObject:((r161 == 0) ? @"file" : r161)];
    if (!(r162 & 1)) goto label_0x378adc;
    goto label_0x378b78;

label_0x378adc: ;
    r163 = [(id)r150 addObject:((r161 == 0) ? @"file" : r161)];
    r164 = [NSData dataWithContentsOfFile:r159];
    r165 = [((r161 == 0) ? @"file" : r161) dataUsingEncoding:4];
    if (!r164) goto label_0x378b34;
    r166 = [(id)r165 length];
    if (!r166) goto label_0x378b34;
    r167 = [(id)r165 length];
    if (@selector(iconOnlyMode)) goto label_0x378b34;
    r168 = [(id)r164 length];
    if (!@selector(iconOnlyMode)) goto label_0x378b94;
    r169 = [NSString stringWithFormat:@"不支持的 ZIP 条目: %@"];
    r170 = hook_or_fn_0x379bd8(-4, r169, @"不支持的 ZIP 条目: %@");

label_0x378b68: ;
    if (v0) goto label_0x378f88;
    if ((0 + 1) < r151) goto label_0x3789c4;
    goto label_0x378e9c;
    r171 = [(id)r164 length];
    r172 = [(id)r164 bytes];
    r173 = [(id)r164 length];
    r174 = DY_SDK_CALL(crc32, 0, r172, r173);
    r175 = [(id)r165 length];
    r176 = [NSMutableData dataWithCapacity:(r175 + 0x1e)];
    r177 = [(id)r176 appendBytes:&local_0x238 length:4];
    r178 = [(id)r176 appendBytes:&local_0x238 length:2];
    r179 = [(id)r176 appendBytes:&local_0x238 length:2];
    r180 = [(id)r176 appendBytes:&local_0x238 length:2];
    r181 = [(id)r176 appendBytes:&local_0x238 length:2];
    r182 = [(id)r176 appendBytes:&local_0x238 length:2];
    r183 = [(id)r176 appendBytes:&local_0x238 length:4];
    r184 = [(id)r176 appendBytes:&local_0x238 length:4];
    r185 = [(id)r176 appendBytes:&local_0x238 length:4];
    r186 = [(id)r165 length];
    r187 = [(id)r176 appendBytes:&local_0x238 length:2];
    r188 = [(id)r176 appendBytes:&local_0x238 length:2];
    r189 = [(id)r176 appendData:r165];
    r190 = [(id)r176 length];
    r191 = [(id)r164 length];
    if ((r191 + r190) ls 0) goto label_0x378cc0;
    r192 = hook_or_fn_0x379bd8(-8, @"ZIP32 偏移溢出", r165, 2);
    goto label_0x378b68;

label_0x378cc0: ;
    r193 = [(id)r148 writeData:r176];
    r194 = [(id)r148 writeData:r164];
    r195 = [(id)r165 length];
    r196 = [NSMutableData dataWithCapacity:(r195 + 0x2e)];
    r197 = [(id)r196 appendBytes:&local_0x208 length:4];
    r198 = [(id)r196 appendBytes:&local_0x20c length:2];
    r199 = [(id)r196 appendBytes:&local_0x20e length:2];
    r200 = [(id)r196 appendBytes:&local_0x210 length:2];
    r201 = [(id)r196 appendBytes:&local_0x212 length:2];
    r202 = [(id)r196 appendBytes:&local_0x214 length:2];
    r203 = [(id)r196 appendBytes:&local_0x216 length:2];
    r204 = [(id)r196 appendBytes:&local_0x218 length:4];
    r205 = [(id)r196 appendBytes:&local_0x21c length:4];
    r206 = [(id)r196 appendBytes:&local_0x220 length:4];
    r207 = [(id)r165 length];
    r208 = [(id)r196 appendBytes:&local_0x226 length:2];
    r209 = [(id)r196 appendBytes:&local_0x228 length:2];
    r210 = [(id)r196 appendBytes:&local_0x22a length:2];
    r211 = [(id)r196 appendBytes:&local_0x22c length:2];
    r212 = [(id)r196 appendBytes:&local_0x22e length:2];
    r213 = [(id)r196 appendBytes:&local_0x230 length:4];
    r214 = [(id)r196 appendBytes:&local_0x234 length:4];
    r215 = [(id)r196 appendData:r165];
    r216 = [(id)r149 appendData:r196];
    r217 = [(id)r176 length];
    r218 = [(id)r164 length];
    goto label_0x378b6c;
    if (w1 != 1) goto label_0x3791d8;
    r219 = DY_SDK_CALL(objc_begin_catch, r218, r196, 4);
    r220 = [(id)r219 reason];
    r221 = hook_or_fn_0x379bd8(-5, ((r220 == 0) ? @"ZIP 写入异常" : r220), r196, 4);
    r222 = DY_SDK_CALL(objc_end_catch, r219, ((r220 == 0) ? @"ZIP 写入异常" : r220), r196, 4);
    goto label_0x378b6c;

label_0x378e9c: ;
    r223 = [(id)r15 countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xf0) count:16];
    if (r223) goto label_0x3789c0;
    goto label_0x378fec;

label_0x378eb4: ;
    r224 = hook_or_fn_0x379bd8(-1, @"无法创建 ZIP 文件");
    *arg3 = r224;
    goto label_0x378ee8;
    *arg3 = r164;

label_0x378efc: ;
    if ((*stack_chk_guard) != v8) goto label_0x379168;
    return 0;
    r225 = [(id)r148 closeFile];
    *arg3 = r221;

label_0x378fa0: ;
    goto label_0x379124;

label_0x378fa8: ;
    r226 = hook_or_fn_0x379bd8(-2, @"无法打开 ZIP 写入句柄");
    *arg3 = r226;
    goto label_0x378efc;

label_0x378fe4: ;
    r227 = [(id)r15 writeData:v2];
    r228 = [(id)r149 length];
    r229 = [NSMutableData data];
    if (0 < 0xffff) goto label_0x3790c4;
    r230 = [(id)r229 appendBytes:&local_0x238 length:4];
    r231 = [(id)r229 appendBytes:&local_0x238 length:8];
    r232 = [(id)r229 appendBytes:&local_0x238 length:2];
    r233 = [(id)r229 appendBytes:&local_0x238 length:2];
    r234 = [(id)r229 appendBytes:&local_0x238 length:4];
    r235 = [(id)r229 appendBytes:&local_0x238 length:4];
    r236 = [(id)r229 appendBytes:&local_0x238 length:8];
    r237 = [(id)r229 appendBytes:&local_0x238 length:8];
    r238 = [(id)r229 appendBytes:&local_0x238 length:8];
    r239 = [(id)r229 appendBytes:&local_0x238 length:8];
    r240 = [(id)r229 appendBytes:&local_0x238 length:4];
    r241 = [(id)r229 appendBytes:&local_0x238 length:4];
    r242 = [(id)r229 appendBytes:&local_0x238 length:8];
    r243 = [(id)r229 appendBytes:&local_0x238 length:4];

label_0x3790c4: ;
    r244 = [(id)r229 appendBytes:&local_0x238 length:4];
    r245 = [(id)r229 appendBytes:&local_0x238 length:2];
    r246 = [(id)r229 appendBytes:&local_0x238 length:2];
    r247 = [(id)r229 appendBytes:&local_0x238 length:2];
    r248 = [(id)r229 appendBytes:&local_0x238 length:2];
    r249 = [(id)r229 appendBytes:&local_0x238 length:4];
    r250 = [(id)r229 appendBytes:&local_0x238 length:4];
    r251 = [(id)r229 appendBytes:&local_0x238 length:2];
    r252 = [(id)r148 writeData:r229];
    r253 = [(id)r148 closeFile];
    if (!1) goto label_0x378efc;
    r254 = [NSURL fileURLWithPath:r10];
    goto label_0x378f00;

label_0x379168: ;
    r255 = DY_SDK_CALL(objc_end_catch);
    goto label_0x3791d8;
    if (w1 != 1) goto label_0x3791d8;
    r256 = DY_SDK_CALL(objc_begin_catch, r255);
    r257 = [(id)r148 closeFile];
    r258 = [(id)r256 reason];
    r259 = hook_or_fn_0x379bd8(-6, ((r258 == 0) ? @"ZIP 目录尾写入异常" : r258));
    *arg3 = r259;
    r260 = DY_SDK_CALL(objc_end_catch, r256, ((r258 == 0) ? @"ZIP 目录尾写入异常" : r258));
    goto label_0x378fa0;
    goto label_0x37916c;
    r261 = __Unwind_Resume(r260, ((r258 == 0) ? @"ZIP 目录尾写入异常" : r258));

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
    r1 = [arg0[0x20] setExportBusy:0];
    r2 = [(id)v20 dismissViewControllerAnimated:1 completion:&local_0x0];
    return v21;
}

// [0x379258..0x379418] // Refs: NSArray, UIActivityViewController, UIAlertAction, UIAlertController
DYVal hook_or_fn_0x379258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x30;
    DYVal stack_chk_guard;
    if (!arg0[0x20]) goto label_0x379388;
    r1 = [NSArray arrayWithObjects:&local_0x30 count:1];
    r2 = [[UIActivityViewController alloc] initWithActivityItems:r1 applicationActivities:0];
    r3 = [(id)r2 popoverPresentationController];
    if (!r3) goto label_0x379318;
    r4 = [arg0[0x30] wrenchBtn];
    r5 = [(id)r2 popoverPresentationController];
    r6 = [(id)r5 setSourceView:r4];
    r7 = [arg0[0x30] wrenchBtn];
    r8 = [(id)r7 bounds];
    r9 = [(id)r2 popoverPresentationController];
    r10 = [(id)r9 setSourceRect:r4];
    r11 = [(id)r2 setCompletionWithItemsHandler:&local_0x0];
    r12 = [arg0[0x30] presentViewController:r2 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x379414;
    return r2;

label_0x379388: ;
    r13 = [arg0[0x28] localizedDescription];
    r14 = [UIAlertController alertControllerWithTitle:@"采集失败" message:((r13 == 0) ? @"ZIP 生成失败" : r13) preferredStyle:1];
    r15 = [UIAlertAction actionWithTitle:@"确定" style:1 handler:0];
    r16 = [(id)r14 addAction:r15];
    r17 = [arg0[0x30] presentViewController:r14 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x379414;
    return r14;

label_0x379414: ;

label_0x379318: ;
    return (DYVal)DYVal();
}

// [0x379418..0x379470] // Refs: NSFileManager
DYVal hook_or_fn_0x379418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] length];
    if (!r1) goto label_0x37944c;
    r2 = [NSFileManager defaultManager];
    r3 = [(id)r2 removeItemAtPath:arg0[0x20] error:0];

label_0x37944c: ;
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 removeItemAtURL:arg0[0x28] error:0];
    return r4;
}

// [0x379470..0x379584] // Refs: NSDictionary
DYVal hook_or_fn_0x379470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x379568;
    r1 = [arg0[0x20] count];
    if ((*stack_chk_guard) hi 0x7c) goto label_0x379568;
    r2 = [arg0[0x28] stringByAppendingPathComponent:arg1];
    r3 = [(id)r2 stringByDeletingLastPathComponent];
    r4 = [arg0[0x30] createDirectoryAtPath:r3 withIntermediateDirectories:1 attributes:0 error:0];
    r5 = [(id)arg2 writeToFile:r2 options:1 error:&local_0x0];
    if (!r5) goto label_0x37950c;
    r6 = [arg0[0x20] addObject:r2];
    goto label_0x379560;

label_0x37950c: ;
    r7 = [0 localizedDescription];
    r8 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r9 = [arg0[0x38] addObject:r8];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x379580;
    return arg1;

label_0x379580: ;

label_0x379560: ;
label_0x379568: ;
    return (DYVal)DYVal();
}

// [0x379584..0x3795d8]
DYVal hook_or_fn_0x379584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [((arg2 == 0) ? @"" : arg2) dataUsingEncoding:4];
    return (arg0[0x20][0x10])(arg0[0x20], arg1, r1, arg3);
    return r1;
}

// [0x3795d8..0x3796b0] // Refs: NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3795d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSJSONSerialization dataWithJSONObject:((arg2 == 0) ? NSDictionary0__struct : arg2) options:3 error:&local_0x0];
    if (!r1) goto label_0x37963c;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, r1, 3);
    goto label_0x379690;

label_0x37963c: ;
    r2 = [0 localizedDescription];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r4 = [arg0[0x20] addObject:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3796ac;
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
    r1 = DY_SDK_CALL(CFSetContainsValue, g_data_0x88ef50, arg0);
    if (!r1) goto label_0x3796f0;
    goto label_0x379718;
    r2 = DY_SDK_CALL(class_getSuperclass, arg0, arg0);
    if (!r2) goto label_0x379700;
    goto label_0x379718;

label_0x379700: ;

label_0x379718: ;
    return v0;

label_0x379720: ;
    r3 = DY_SDK_CALL(dispatch_once, 0x88ef68, __global_block_0x379c74);
    goto label_0x3796d0;

label_0x3796f0: ;
    return (DYVal)DYVal();
}

// [0x379738..0x3797bc] // Refs: NSString
DYVal hook_or_fn_0x379738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSString stringWithUTF8String:arg0];
    if (!r1) goto label_0x379778;
    goto label_0x3797ac;

label_0x379778: ;
    r2 = DY_SDK_CALL(strnlen, r1, 0x1000);
    r3 = [[NSString alloc] initWithBytes:r1 length:r2 encoding:5];
    return ((r3 == 0) ? @"" : r3);

label_0x3797ac: ;
    return (DYVal)DYVal();
}

// [0x3797bc..0x3799fc] // Refs: NSString
DYVal hook_or_fn_0x3797bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v8;
    if (!arg0) goto label_0x37986c;
    r1 = hook_or_fn_0x379738(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x379924;
    r3 = [(id)r1 hasPrefix:@"@\""];
    if (!r3) goto label_0x37987c;
    r4 = [(id)r1 rangeOfString:@"\""];
    r5 = [(id)r1 rangeOfString:@"\"" options:4];
    if (r4 ls 9223372036854775807) goto label_0x37987c;
    r6 = [(id)r1 substringWithRange:(r4 + 1)];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x379878;
    r8 = [NSString stringWithFormat:@"%@ *"];
    goto label_0x37992c;

label_0x37986c: ;
    goto label_0x379930;
    r9 = [(id)r1 characterAtIndex:0];
    if ((r9 - 0x63) ls 19) goto label_0x3798f8;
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
    return ((0x379918 + (0x5c235b[v8] << 2)))();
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
    r1 = DY_SDK_CALL(method_getName, arg0, arg1, v30, arg3);
    if (!r1) goto label_0x379b64;
    r2 = DY_SDK_CALL(method_copyReturnType, arg0, arg1, v30, arg3);
    r3 = hook_or_fn_0x3797bc(r2, arg1, v30, arg3);
    r4 = DY_SDK_CALL(free, r2, arg1, v30, arg3);
    r5 = DY_SDK_CALL(NSStringFromSelector, r1, arg1, v30, arg3);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x379b6c;
    r7 = DY_SDK_CALL(method_getNumberOfArguments, arg0, arg1, v30, arg3);
    r8 = [(id)r5 containsString:@":"];
    if (!r8) goto label_0x379b74;
    if (r7 ls 2) goto label_0x379b74;
    r9 = [(id)r5 componentsSeparatedByString:@":"];
    r10 = [NSMutableString stringWithFormat:@"%c (%@)"];
    r11 = [(id)r9 count];
    if (0 >= (r11 - 1)) goto label_0x379bac;
    r12 = DY_SDK_CALL(method_copyArgumentType, arg0, (0 + 2), @"%c (%@)", arg3);
    r13 = hook_or_fn_0x3797bc(r12, (0 + 2), @"%c (%@)", arg3);
    r14 = DY_SDK_CALL(free, r12, (0 + 2), @"%c (%@)", arg3);
    r15 = [(id)r9 objectAtIndexedSubscript:0];
    r16 = [(id)r15 length];
    r17 = [(id)r10 appendFormat:@"%@%@:(%@)arg%lu"];
    goto label_0x379ae0;

label_0x379b64: ;
    goto label_0x379bcc;

label_0x379b6c: ;
    goto label_0x379bc4;
    r18 = [NSString stringWithFormat:@"%c (%@)%@;"];
    goto label_0x379bc4;

label_0x379bac: ;
    r19 = [(id)r18 appendString:@";"];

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
    r1 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r2 = [NSError errorWithDomain:@"com.dyins.author-wrench" code:arg0 userInfo:r1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x379c70;
    return r2;

label_0x379c70: ;
    return (DYVal)DYVal();
}

// [0x379c74..0x379d14] // GlobalBlock struct @ 0x748910 | Refs: NSObject, NSProxy
DYVal __global_block_invoke_0x379c74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSObject class];
    g_data_0x88ef58 = r1;
    r2 = [NSProxy class];
    g_data_0x88ef60 = r2;
    r3 = DY_SDK_CALL(malloc, 152, arg1, arg2, arg3);

label_0x379cc4: ;
    if (0 == 0x98) goto label_0x379ce8;
    if (!DY_SDK_CALL(objc_getClass, 0x748930[0])) goto label_0x379ce0;
    r3[0] = DY_SDK_CALL(objc_getClass, 0x748930[0]);

label_0x379ce0: ;
    goto label_0x379cc4;
    r4 = DY_SDK_CALL(CFSetCreate, (*kCFAllocatorDefault), r3, (0 + 1), 0);
    g_data_0x88ef50 = r4;
    return DY_SDK_CALL(free, r3, r3, (0 + 1), 0);

label_0x379ce8: ;
    return (DYVal)DYVal();
}

// [0x379d14..0x379d1c]
DYVal hook_or_fn_0x379d14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setMessage:arg2];
}

// [0x379d1c..0x379e80] // Refs: NSMutableArray, UIApplication, UIWindowScene
DYVal hook_or_fn_0x379d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [NSMutableArray array];
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 connectedScenes];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r4) goto label_0x379e60;

label_0x379d9c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x379dac;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [UIWindowScene class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x379e44;
    r8 = [(*v8)[0] activationState];
    if (r8) goto label_0x379e44;
    r9 = [(*v8)[0] windows];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r10) goto label_0x379e3c;

label_0x379de8: ;
    if ((*v8) == (*(*v8))) goto label_0x379df8;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x379df8: ;
    if (!v8[0]) goto label_0x379e28;
    r12 = hook_or_fn_0x37fe94(v8[0]);
    if ((r12 & 1)) goto label_0x379e28;
    r13 = [v8[0] isHidden];
    if ((r13 & 1)) goto label_0x379e28;
    r14 = [v8[0] alpha];
    if (d0 ls d8) goto label_0x379e28;
    r15 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r10) goto label_0x379dec;
    r16 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r16) goto label_0x379de8;
    if ((0 + 1) < r4) goto label_0x379da0;
    r17 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r17) goto label_0x379d9c;
    if ((*stack_chk_guard) != v8) goto label_0x379e7c;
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
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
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
    r5 = DY_SDK_CALL(NSStringFromCGRect, r4, arg1, arg2, arg3);
    r6 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x8 count:5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x379fc8;
    return r6;

label_0x379fc8: ;
    return (DYVal)DYVal();
}

// [0x379fcc..0x379ff0] // Refs: NSNumber
DYVal hook_or_fn_0x379fcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0;
    return [NSNumber numberWithDouble:d0];
}

// [0x379ff0..0x37a380] // Refs: NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x379ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x170, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x37b0bc(arg0, arg1, 0, arg3);
    r2 = [(id)r1 objectForKeyedSubscript:@"class"];
    r3 = [(id)r1 objectForKeyedSubscript:@"address"];
    r4 = [(id)r1 objectForKeyedSubscript:@"layer"];
    r5 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x90) count:3];
    r6 = [(id)arg2 addObject:r5];
    r7 = [(id)arg0 gestureRecognizers];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (!r8) goto label_0x37a280;

label_0x37a120: ;

label_0x37a124: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x37a134;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x37a134: ;
    r10 = [v8[0] state];
    if (r10 == 1) goto label_0x37a154;
    r11 = [v8[0] state];
    if (r11 != 2) goto label_0x37a260;

label_0x37a154: ;
    r12 = hook_or_fn_0x379e80(v8[0]);
    r13 = [v8[0] state];
    if (r13 hi 5) goto label_0x37a18c;
    r14 = hook_or_fn_0x379e80(arg0);
    r15 = [NSString stringWithFormat:@"%p"];
    r16 = [v8[0] delegate];
    if (!r16) goto label_0x37a204;
    r17 = [v8[0] delegate];
    r18 = hook_or_fn_0x379e80(r17, @"%p");
    goto label_0x37a20c;

label_0x37a204: ;

label_0x37a20c: ;
    r19 = [NSString stringWithFormat:@"%@ [%@] on %@ %@ (delegate=%@)"];
    r20 = [(id)arg3 addObject:r19];
    if (!r16) goto label_0x37a248;

label_0x37a260: ;
    if ((0 + 1) < r8) goto label_0x37a124;
    r21 = [(id)r7 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (r21) goto label_0x37a120;
    r22 = [(id)arg0 subviews];
    r23 = [(id)r22 count];
    r24 = [NSMutableArray arrayWithCapacity:r23];
    r25 = [(id)arg0 subviews];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (!r26) goto label_0x37a33c;

label_0x37a2ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x37a2fc;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);

label_0x37a2fc: ;
    r28 = hook_or_fn_0x379ff0(v8[0], (arg1 + 1), arg2, arg3);
    r29 = [(id)r24 addObject:r28];
    if ((0 + 1) < r26) goto label_0x37a2f0;
    r30 = [(id)r25 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (r30) goto label_0x37a2ec;
    r31 = [(id)r1 setObject:r24 forKeyedSubscript:@"children"];
    if ((*stack_chk_guard) != v8) goto label_0x37a37c;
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
    r1 = [NSMutableString stringWithCapacity:arg2];
    if (!arg1) goto label_0x37a3dc;
    r2 = [(id)r1 appendString:@"  "];
    if ((arg1 - 1)) goto label_0x37a3cc;

label_0x37a3dc: ;
    r3 = hook_or_fn_0x37af88(arg0);
    if (!arg0) goto label_0x37a400;
    r4 = [(id)arg0 transform];
    goto label_0x37a408;

label_0x37a408: ;
    r5 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x130);
    if (!(r5 & 1)) goto label_0x37a434;
    goto label_0x37a464;

label_0x37a434: ;
    r6 = [NSString stringWithFormat:@" tf=(%.2f,%.2f,tx=%.1f,ty=%.1f)"];

label_0x37a464: ;
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 zPosition];
    if (d0 <= 0.01) goto label_0x37a4d4;
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 zPosition];
    r11 = [NSString stringWithFormat:@" z=%.1f"];
    goto label_0x37a4dc;
    r12 = [(id)arg0 gestureRecognizers];
    r13 = [(id)r12 count];
    if (!r13) goto label_0x37a538;
    r14 = [(id)arg0 gestureRecognizers];
    r15 = [(id)r14 count];
    r16 = [NSString stringWithFormat:@" ges=%lu"];
    goto label_0x37a540;
    r17 = hook_or_fn_0x379e80(arg0, @" ges=%lu");
    r18 = [NSString stringWithFormat:@"%p"];
    r19 = [(id)arg0 frame];
    r20 = DY_SDK_CALL(NSStringFromCGRect, r19, @"%p");
    r21 = [(id)arg0 bounds];
    r22 = DY_SDK_CALL(NSStringFromCGRect, r21, @"%p");
    if (!r3) goto label_0x37a5d4;
    r23 = hook_or_fn_0x379e80(r3, @"%p");
    r24 = [NSString stringWithFormat:@"%p"];
    goto label_0x37a5e0;

label_0x37a5d4: ;
    r25 = [(id)arg0 isHidden];
    r26 = [(id)arg0 alpha];
    r27 = [(id)arg0 clipsToBounds];
    r28 = [(id)arg0 isUserInteractionEnabled];
    r29 = [(id)arg0 layer];
    r30 = hook_or_fn_0x379e80(r29);
    r31 = [UILabel class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r31);
    if (!(r32 & 1)) goto label_0x37a664;
    r33 = [(id)arg0 text];
    if (!r33) goto label_0x37a698;
    goto label_0x37a6cc;

label_0x37a664: ;
    r34 = [UIButton class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r34);
    if (!(r35 & 1)) goto label_0x37a690;
    r36 = [(id)arg0 currentTitle];
    goto label_0x37a6d0;

label_0x37a690: ;
    goto label_0x37a6d0;

label_0x37a698: ;
    r37 = [(id)arg0 attributedText];
    r38 = [(id)r37 string];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x37a7b4;
    r40 = [(id)r38 stringByReplacingOccurrencesOfString:@"\n" withString:@" "];
    r41 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r42 = [(id)r40 stringByTrimmingCharactersInSet:r41];
    r43 = [(id)r42 length];
    if (r43 < 29) goto label_0x37a780;
    r44 = [(id)r42 substringToIndex:28];
    r45 = [(id)r44 stringByAppendingString:@"..."];

label_0x37a780: ;
    r46 = [NSString stringWithFormat:@" text=\"%@\""];
    goto label_0x37a7c0;

label_0x37a7b4: ;
    r47 = [(id)arg2 appendFormat:@"%@%@ %@ frame=%@ bounds=%@ vc=%@ %@ hidden=%d alpha=%.3f clips=%d user=%d layer=%@%@%@%@%@\n"];
    if (!r3) goto label_0x37a834;
    r48 = [(id)arg0 subviews];
    r49 = [(id)r48 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (!r49) goto label_0x37a8b4;

label_0x37a874: ;

label_0x37a878: ;
    if ((*v8) == (*r6)) goto label_0x37a888;
    r50 = DY_SDK_CALL(objc_enumerationMutation, r48);

label_0x37a888: ;
    r51 = hook_or_fn_0x37a380(v8[0], (arg1 + 1), arg2);
    if ((0 + 1) < r49) goto label_0x37a878;
    r52 = [(id)r48 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (r52) goto label_0x37a874;
    if ((*stack_chk_guard) != v8) goto label_0x37a8e8;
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
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x37fdac(r1, arg1, v30, arg3);
    r3 = [(id)arg0 layer];
    r4 = DY_SDK_CALL(object_getClass, r3, arg1, v30, arg3);
    r5 = hook_or_fn_0x37fdac(r4, arg1, v30, arg3);
    r6 = [(id)arg0 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x37a97c;

label_0x37a950: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x37a960;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x37a8ec((*v8)[0], arg1);
    if ((0 + 1) < r7) goto label_0x37a954;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x37a950;
    if ((*stack_chk_guard) != (*v8)) goto label_0x37a998;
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
    r1 = [(id)arg2 containsObject:arg0];
    if ((r1 & 1)) goto label_0x37aa84;
    r2 = [(id)arg2 addObject:arg0];
    r3 = DY_SDK_CALL(object_getClass, arg0, arg1, arg0, v30);
    r4 = hook_or_fn_0x37fdac(r3, arg1, arg0, v30);
    r5 = [(id)arg0 isViewLoaded];
    if (!r5) goto label_0x37a9fc;
    r6 = [(id)arg0 view];
    r7 = DY_SDK_CALL(object_getClass, r6, arg1, arg0, v30);
    r8 = hook_or_fn_0x37fdac(r7, arg1, arg0, v30);
    r9 = [(id)arg0 childViewControllers];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x37aa48;

label_0x37aa18: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x37aa28;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x37a99c((*v8)[0], arg1, arg2);
    if ((0 + 1) < r10) goto label_0x37aa1c;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x37aa18;
    r14 = [(id)arg0 presentedViewController];
    if (!r14) goto label_0x37aa84;
    r15 = [(id)arg0 presentedViewController];
    r16 = hook_or_fn_0x37a99c(r15, arg1, arg2, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x37aaa0;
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
    r1 = [(id)arg3 containsObject:arg0];
    if ((r1 & 1)) goto label_0x37af60;
    r2 = [(id)arg3 addObject:arg0];
    r3 = [NSMutableString stringWithCapacity:arg0];
    if (!arg1) goto label_0x37ab1c;
    r4 = [(id)r3 appendString:@"  "];
    if ((arg1 - 1)) goto label_0x37ab0c;
    r5 = [(id)arg0 isViewLoaded];
    if (!(r5 & 1)) goto label_0x37ab44;
    r6 = [(id)arg0 view];
    goto label_0x37ab48;

label_0x37ab44: ;

label_0x37ab48: ;
    r7 = [(id)arg0 transitionCoordinator];
    if (!r7) goto label_0x37ac28;
    r8 = hook_or_fn_0x379e80(arg0);
    r9 = [NSString stringWithFormat:@"%p"];
    r10 = [(id)arg0 transitionCoordinator];
    r11 = [(id)r10 isInteractive];
    r12 = [(id)arg0 transitionCoordinator];
    r13 = [(id)r12 isAnimated];
    r14 = [NSString stringWithFormat:@"%@ %@ (interactive=%d animated=%d)"];
    r15 = [(id)v4 addObject:r14];

label_0x37ac28: ;
    r16 = hook_or_fn_0x379e80(arg0);
    r17 = [NSString stringWithFormat:@"%p"];
    r18 = hook_or_fn_0x379e80(r10, @"%p");
    if (!r10) goto label_0x37acc4;
    r19 = [NSString stringWithFormat:@"%p"];
    r20 = [(id)r10 frame];
    r21 = DY_SDK_CALL(NSStringFromCGRect, r20, @"%p");
    goto label_0x37acd0;

label_0x37acc4: ;

label_0x37acd0: ;
    r22 = [(id)arg0 modalPresentationStyle];
    r23 = [(id)arg2 appendFormat:@"%@%@ %@ loaded=%@ view=%@ %@ frame=%@ modal=%ld%@\n"];
    if (!r10) goto label_0x37ad20;
    r24 = [UINavigationController class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r24, @"%@%@ %@ loaded=%@ view=%@ %@ frame=%@ modal=%ld%@\n");
    if (!(r25 & 1)) goto label_0x37ae38;
    r26 = [NSMutableArray array];
    r27 = [(id)arg0 viewControllers];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r28) goto label_0x37add4;

label_0x37ad88: ;

label_0x37ad8c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x37ad9c;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x37ad9c: ;
    r30 = hook_or_fn_0x379e80(v8[0]);
    r31 = [(id)r26 addObject:r30];
    if ((0 + 1) < r28) goto label_0x37ad8c;
    r32 = [(id)r27 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r32) goto label_0x37ad88;
    r33 = [(id)arg0 viewControllers];
    r34 = [(id)r33 count];
    r35 = [(id)r26 componentsJoinedByString:@" -> "];
    r36 = [(id)arg2 appendFormat:@"%@  nav.count=%lu stack=[%@]\n"];

label_0x37ae38: ;
    r37 = [UITabBarController class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r37);
    if (!(r38 & 1)) goto label_0x37ae9c;
    r39 = [(id)arg0 selectedIndex];
    r40 = [(id)arg0 selectedViewController];
    r41 = hook_or_fn_0x379e80(r40, r37);
    r42 = [(id)arg2 appendFormat:@"%@  tab.selectedIndex=%lu selected=%@\n"];
    r43 = [(id)arg0 childViewControllers];
    r44 = [(id)r43 countByEnumeratingWithState:&local_0x80 objects:&local_0x100 count:16];
    if (!r44) goto label_0x37af04;

label_0x37aec8: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x37aed8;
    r45 = DY_SDK_CALL(objc_enumerationMutation, r43);
    r46 = hook_or_fn_0x37aaa4((*v8)[0], (arg1 + 1), arg2, arg3);
    if ((0 + 1) < r44) goto label_0x37aecc;
    r47 = [(id)r43 countByEnumeratingWithState:&local_0x80 objects:&local_0x100 count:16];
    if (r47) goto label_0x37aec8;
    r48 = [(id)arg0 presentedViewController];
    if (!r48) goto label_0x37af58;
    r49 = [(id)arg2 appendFormat:@"%@  presented:\n"];
    r50 = [(id)arg0 presentedViewController];
    r51 = hook_or_fn_0x37aaa4(r50, (arg1 + 1), arg2, arg3);
    if ((*stack_chk_guard) != (*v8)) goto label_0x37af84;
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
    if (0 hi 0x4f) goto label_0x37aff4;
    r1 = [(id)arg0 nextResponder];
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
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
    r3 = DY_SDK_CALL(NSStringFromCGPoint, r2, arg1, arg2, arg3);
    r4 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x37b0b8;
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
    r3 = [NSString stringWithFormat:@"%p"];
    r4 = [NSNumber numberWithUnsignedInteger:arg1];
    r5 = [(id)arg0 frame];
    r6 = hook_or_fn_0x379eb0(r5, arg1, arg1, v30);
    r7 = [(id)arg0 bounds];
    r8 = hook_or_fn_0x379eb0(r7, arg1, arg1, v30);
    r9 = [(id)arg0 center];
    r10 = hook_or_fn_0x37b00c(r9, arg1, arg1, v30);
    r11 = [(id)arg0 alpha];
    r12 = hook_or_fn_0x379fcc(r11, arg1, arg1, v30);
    r13 = [(id)arg0 isHidden];
    r14 = [NSNumber numberWithBool:r13];
    r15 = [(id)arg0 clipsToBounds];
    r16 = [NSNumber numberWithBool:r15];
    r17 = [(id)arg0 isUserInteractionEnabled];
    r18 = [NSNumber numberWithBool:r17];
    r19 = [(id)arg0 tag];
    r20 = [NSNumber numberWithInteger:r19];
    if (!arg0) goto label_0x37b2d4;
    r21 = [(id)arg0 transform];
    goto label_0x37b2e4;

label_0x37b2d4: ;

label_0x37b2e4: ;
    r22 = hook_or_fn_0x379fcc();
    r23 = hook_or_fn_0x379fcc(r22);
    r24 = hook_or_fn_0x379fcc(r23);
    r25 = hook_or_fn_0x379fcc(r24);
    r26 = hook_or_fn_0x379fcc(r25);
    r27 = hook_or_fn_0x379fcc(r26);
    r28 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:&local_0x420 count:6];
    r29 = [(id)r22 backgroundColor];
    r30 = hook_or_fn_0x37fd1c(r29, (v29 - 0xf0), &local_0x420);
    r31 = [(id)arg0 tintColor];
    r32 = hook_or_fn_0x37fd1c(r31, (v29 - 0xf0), &local_0x420);
    r33 = [(id)arg0 accessibilityIdentifier];
    r34 = [(id)arg0 accessibilityLabel];
    if (!r1) goto label_0x37b574;
    r35 = hook_or_fn_0x379e80(r1, (v29 - 0xf0), &local_0x420);
    r36 = [NSString stringWithFormat:@"%p"];
    r37 = [NSDictionary dictionaryWithObjects:&local_0x2b0 forKeys:&local_0x2a0 count:2];
    goto label_0x37b57c;

label_0x37b574: ;

label_0x37b57c: ;
    r38 = [(id)arg0 layer];
    if (!r38) goto label_0x37b7f4;
    r39 = hook_or_fn_0x379e80(r38);
    r40 = [NSString stringWithFormat:@"%p"];
    r41 = [(id)r38 bounds];
    r42 = hook_or_fn_0x379eb0(r41, @"%p");
    r43 = [(id)r38 position];
    r44 = hook_or_fn_0x37b00c(r43, @"%p");
    r45 = [(id)r38 zPosition];
    r46 = hook_or_fn_0x379fcc(r45, @"%p");
    r47 = [(id)r38 opacity];
    r48 = hook_or_fn_0x379fcc(r47, @"%p");
    r49 = [(id)r38 isHidden];
    r50 = [NSNumber numberWithBool:r49];
    r51 = [(id)r38 masksToBounds];
    r52 = [NSNumber numberWithBool:r51];
    r53 = [(id)r38 cornerRadius];
    r54 = hook_or_fn_0x379fcc(r53, r51);
    r55 = [(id)r38 mask];
    if (!r55) goto label_0x37b800;
    r56 = [(id)r38 mask];
    r57 = hook_or_fn_0x379e80(r56, r51);
    r58 = [(id)r38 mask];
    r59 = [(id)r58 bounds];
    r60 = hook_or_fn_0x379eb0(r59, r51);
    r61 = [NSDictionary dictionaryWithObjects:&local_0x2c0 forKeys:&local_0x470 count:2];
    goto label_0x37b804;

label_0x37b7f4: ;
    goto label_0x37b870;

label_0x37b804: ;
    r62 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:&local_0x420 count:10];
    if (((r55 == 0) & 1)) goto label_0x37b848;

label_0x37b870: ;
    r63 = [(id)arg0 subviews];
    r64 = [(id)r63 count];
    r65 = [NSNumber numberWithUnsignedInteger:r64];
    r66 = [NSDictionary dictionaryWithObjects:&local_0x388 forKeys:&local_0x2f0 count:19];
    r67 = [(id)r66 mutableCopy];
    if (((r1 == 0) & 1)) goto label_0x37b90c;
    r68 = [(id)arg0 gestureRecognizers];
    r69 = [(id)r68 count];
    if (((r69 == 0) & 1)) goto label_0x37bba8;
    r70 = [(id)arg0 gestureRecognizers];
    r71 = [(id)r70 count];
    if (((r71 == 0) & 1)) goto label_0x37bb84;
    r72 = [(id)arg0 gestureRecognizers];
    r73 = [(id)r72 count];
    r74 = [NSMutableArray arrayWithCapacity:r73];
    r75 = [(id)arg0 gestureRecognizers];
    r76 = [(id)r75 countByEnumeratingWithState:&local_0x420 objects:(v29 - 0xf0) count:16];
    if (!r76) goto label_0x37bb7c;

label_0x37ba10: ;

label_0x37ba14: ;
    if ((*@"bounds") == (*@"bounds")) goto label_0x37ba30;
    r77 = DY_SDK_CALL(objc_enumerationMutation, r75);

label_0x37ba30: ;
    r78 = hook_or_fn_0x379e80(@"address"[0]);
    r79 = [@"address"[0] isEnabled];
    r80 = [NSNumber numberWithBool:r79];
    r81 = [@"address"[0] state];
    if (r81 hi 5) goto label_0x37bab4;
    r82 = [@"address"[0] delegate];
    if (!r82) goto label_0x37bb08;
    r83 = [@"address"[0] delegate];
    r84 = hook_or_fn_0x379e80(r83, r79);
    goto label_0x37bb0c;

label_0x37bb0c: ;
    r85 = [NSDictionary dictionaryWithObjects:&local_0x2c0 forKeys:&local_0x470 count:4];
    r86 = [(id)r74 addObject:r85];
    if (((r82 == 0) & 1)) goto label_0x37bb50;
    if ((0 + 1) < r76) goto label_0x37ba14;
    r87 = [(id)r75 countByEnumeratingWithState:&local_0x420 objects:(v29 - 0xf0) count:16];
    if (r87) goto label_0x37ba10;
    goto label_0x37bb8c;
    r88 = [(id)r67 setObject:NSArray0__struct forKeyedSubscript:@"gestures"];

label_0x37bba8: ;
    r89 = [UILabel class];
    r90 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r89);
    if (!(r90 & 1)) goto label_0x37bd04;
    r91 = [(id)arg0 text];
    r92 = [(id)arg0 attributedText];
    r93 = [(id)r92 string];
    r94 = [(id)arg0 font];
    r95 = hook_or_fn_0x37c30c(r94, r89);
    r96 = [(id)arg0 textColor];
    r97 = hook_or_fn_0x37fd1c(r96, r89);
    r98 = [NSDictionary dictionaryWithObjects:&local_0x280 forKeys:&local_0x260 count:4];
    r99 = [(id)r67 setObject:r98 forKeyedSubscript:@"label"];

label_0x37bd04: ;
    r100 = [UIButton class];
    r101 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r100);
    if (!(r101 & 1)) goto label_0x37be30;
    r102 = [(id)arg0 titleForState:0];
    if (r102) goto label_0x37bd6c;
    r103 = [(id)arg0 currentTitle];

label_0x37bd6c: ;
    r104 = [(id)arg0 isEnabled];
    r105 = [NSNumber numberWithBool:r104];
    r106 = [(id)arg0 isSelected];
    r107 = [NSNumber numberWithBool:r106];
    r108 = [NSDictionary dictionaryWithObjects:&local_0x248 forKeys:&local_0x230 count:3];
    r109 = [(id)r67 setObject:r108 forKeyedSubscript:@"button"];
    if (!(r102 == 0)) goto label_0x37be28;

label_0x37be30: ;
    r110 = [UIControl class];
    r111 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r110);
    if (arg2 != 1) goto label_0x37bf88;
    r112 = [NSMutableArray array];
    r113 = [(id)arg0 allTargets];
    r114 = [(id)r113 countByEnumeratingWithState:&local_0x420 objects:(v29 - 0xf0) count:16];
    if (!r114) goto label_0x37bf6c;

label_0x37beb0: ;

label_0x37beb4: ;
    if ((*@"bounds") == (*@"bounds")) goto label_0x37bec4;
    r115 = DY_SDK_CALL(objc_enumerationMutation, r113);

label_0x37bec4: ;
    r116 = [(id)arg0 allControlEvents];
    r117 = [(id)arg0 actionsForTarget:@"address"[0] forControlEvent:r116];
    r118 = hook_or_fn_0x379e80(@"address"[0], @"address"[0], r116);
    r119 = [NSDictionary dictionaryWithObjects:&local_0x2c0 forKeys:&local_0x470 count:2];
    r120 = [(id)r112 addObject:r119];
    if ((0 + 1) < r114) goto label_0x37beb4;
    r121 = [(id)r113 countByEnumeratingWithState:&local_0x420 objects:(v29 - 0xf0) count:16];
    if (r121) goto label_0x37beb0;
    r122 = [(id)r67 setObject:r112 forKeyedSubscript:@"controlTargets"];

label_0x37bf88: ;
    r123 = [UIScrollView class];
    r124 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r123);
    if (!(r124 & 1)) goto label_0x37c190;
    r125 = [(id)arg0 contentOffset];
    r126 = hook_or_fn_0x37b00c(r125, r123);
    r127 = [(id)arg0 contentSize];
    r128 = hook_or_fn_0x379fcc(r127, r123);
    r129 = hook_or_fn_0x379fcc(r128, r123);
    r130 = DY_SDK_CALL(NSStringFromCGSize, r129, r123);
    r131 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:&local_0x420 count:3];
    r132 = [(id)arg0 contentInset];
    r133 = DY_SDK_CALL(NSStringFromUIEdgeInsets, r132, r123, (v29 - 0xf0), &local_0x420);
    r134 = [(id)arg0 adjustedContentInset];
    r135 = DY_SDK_CALL(NSStringFromUIEdgeInsets, r134, r123, (v29 - 0xf0), &local_0x420);
    r136 = [(id)arg0 isPagingEnabled];
    r137 = [NSNumber numberWithBool:r136];
    r138 = [(id)arg0 isScrollEnabled];
    r139 = [NSNumber numberWithBool:r138];
    r140 = [NSDictionary dictionaryWithObjects:&local_0x200 forKeys:&local_0x1d0 count:6];
    r141 = [(id)r67 setObject:r140 forKeyedSubscript:@"scrollView"];

label_0x37c190: ;
    r142 = [UIVisualEffectView class];
    r143 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r142);
    if (!(r143 & 1)) goto label_0x37c1e4;
    r144 = [(id)arg0 effect];
    r145 = hook_or_fn_0x37c30c(r144, r142);
    r146 = [(id)r67 setObject:r145 forKeyedSubscript:@"visualEffect"];

label_0x37c1e4: ;
    if (!arg2) goto label_0x37c2c4;
    r147 = [(id)arg0 constraints];
    r148 = [(id)r147 count];
    if (((r148 == 0) & 1)) goto label_0x37c2c4;
    r149 = [NSMutableArray array];
    r150 = [(id)arg0 constraints];
    r151 = [(id)r150 countByEnumeratingWithState:&local_0x110 objects:&local_0x150 count:16];
    if (!r151) goto label_0x37c2ac;

label_0x37c250: ;

label_0x37c254: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x37c264;
    r152 = DY_SDK_CALL(objc_enumerationMutation, r150);

label_0x37c264: ;
    r153 = hook_or_fn_0x37c30c(v8[0]);
    r154 = [(id)r149 addObject:r153];
    r155 = [(id)r149 count];
    if (r155 hi 39) goto label_0x37c2ac;
    if ((0 + 1) < r151) goto label_0x37c254;
    r156 = [(id)r150 countByEnumeratingWithState:&local_0x110 objects:&local_0x150 count:16];
    if (r156) goto label_0x37c250;
    r157 = [(id)r67 setObject:r149 forKeyedSubscript:@"constraints"];
    if ((*stack_chk_guard) != v8) goto label_0x37c2e4;
    return r67;

label_0x37c2e4: ;
    goto label_0x37c2f4;
    goto label_0x37c2f4;
    goto label_0x37c2f4;

label_0x37c2f4: ;
    if (w1 != 1) goto label_0x37c308;
    r158 = DY_SDK_CALL(objc_begin_catch);
    r159 = DY_SDK_CALL(objc_end_catch, r158);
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
    r1 = [self pickingElement];
    if (!(r1 & 1)) goto label_0x3757ec;
    goto label_0x375804;

label_0x3757ec: ;
    r2 = [1 presentedViewController];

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
    r2 = [(id)r1 bounds];
    goto label_0x375864;

label_0x375848: ;
    r3 = UIScreen.mainScreen;
    r4 = [(id)r3 bounds];

label_0x375864: ;
    r5 = [[DIAuthorWrenchOverlayView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [UIColor clearColor];
    r7 = [(id)r5 setBackgroundColor:r6];
    r8 = [(id)r5 setOpaque:0];
    r9 = [self setView:r5];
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
    r1 = [super viewDidLoad];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_pickShieldView = r4;
    r5 = [self->_pickShieldView setAutoresizingMask:18];
    r6 = [UIColor colorWithRed:18 green:v3 blue:v4 alpha:v5];
    r7 = [self->_pickShieldView setBackgroundColor:r6];
    r8 = [self->_pickShieldView setHidden:1];
    r9 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handlePickTap:)];
    r10 = [self->_pickShieldView addGestureRecognizer:r9];
    r11 = [self view];
    r12 = [(id)r11 addSubview:self->_pickShieldView];
    r13 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.45, 1, d3)];
    self->_pickHighlightBox = r13;
    r14 = [self->_pickHighlightBox setUserInteractionEnabled:0];
    r15 = [UIColor colorWithRed:0 green:@selector(handlePickTap:) blue:v4 alpha:v5];
    r16 = [(id)r15 CGColor];
    r17 = [self->_pickHighlightBox layer];
    r18 = [(id)r17 setBorderColor:r16];
    r19 = [self->_pickHighlightBox layer];
    r20 = [(id)r19 setBorderWidth:2];
    r21 = [UIColor colorWithRed:r16 green:@selector(handlePickTap:) blue:v4 alpha:v5];
    r22 = [self->_pickHighlightBox setBackgroundColor:r21];
    r23 = [self->_pickHighlightBox setHidden:1];
    r24 = [self->_pickShieldView addSubview:self->_pickHighlightBox];
    r25 = [[UILabel alloc] initWithFrame:CGRectMake(2, 0.45, 1, 0.18)];
    self->_pickBannerLbl = r25;
    r26 = [UIColor colorWithWhite:self->_pickHighlightBox alpha:@selector(handlePickTap:)];
    r27 = [self->_pickBannerLbl setBackgroundColor:r26];
    r28 = [UIColor whiteColor];
    r29 = [self->_pickBannerLbl setTextColor:r28];
    r30 = [UIFont systemFontOfSize:r28 weight:@selector(handlePickTap:)];
    r31 = [self->_pickBannerLbl setFont:r30];
    r32 = [self->_pickBannerLbl setTextAlignment:1];
    r33 = [self->_pickBannerLbl layer];
    r34 = [(id)r33 setCornerRadius:18];
    r35 = [self->_pickBannerLbl setClipsToBounds:1];
    r36 = [self->_pickBannerLbl setText:@"点击屏幕任意元素即可精准采集 · 点扳手取消"];
    r37 = [self->_pickShieldView addSubview:self->_pickBannerLbl];
    r38 = [UIButton buttonWithType:0];
    self->_wrenchBtn = r38;
    r39 = [self->_wrenchBtn setFrame:CGRectMake(0.0, 0.0, 48, 0.18)];
    r40 = [UIColor colorWithWhite:0 alpha:@selector(handlePickTap:)];
    r41 = [self->_wrenchBtn setBackgroundColor:r40];
    r42 = [UIColor whiteColor];
    r43 = [self->_wrenchBtn setTintColor:r42];
    r44 = [self->_wrenchBtn layer];
    r45 = [(id)r44 setCornerRadius:24];
    r46 = [self->_wrenchBtn layer];
    r47 = [(id)r46 setBorderWidth:0.8];
    r48 = [UIColor colorWithWhite:r42 alpha:@selector(handlePickTap:)];
    r49 = [(id)r48 CGColor];
    r50 = [self->_wrenchBtn layer];
    r51 = [(id)r50 setBorderColor:r49];
    r52 = [UIColor blackColor];
    r53 = [(id)r52 CGColor];
    r54 = [self->_wrenchBtn layer];
    r55 = [(id)r54 setShadowColor:r53];
    r56 = [self->_wrenchBtn layer];
    r57 = [(id)r56 setShadowOpacity:r53];
    r58 = [self->_wrenchBtn layer];
    r59 = [(id)r58 setShadowRadius:r53];
    r60 = [self->_wrenchBtn layer];
    r61 = [(id)r60 setShadowOffset:r53];
    r62 = [self->_wrenchBtn setAccessibilityLabel:@"DYins Author Wrench"];
    r63 = [UIImage systemImageNamed:@"wrench.fill"];
    if (!r63) goto label_0x375cf8;
    r64 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:@selector(handlePickTap:)];
    r65 = [(id)r63 imageByApplyingSymbolConfiguration:r64];
    r66 = [self->_wrenchBtn setImage:r65 forState:0];
    goto label_0x375d08;

label_0x375cf8: ;
    r67 = [self->_wrenchBtn setTitle:@"W" forState:0];

label_0x375d08: ;
    r68 = [self->_wrenchBtn addTarget:self action:@selector(handleWrenchTap) forControlEvents:64];
    r69 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handleWrenchPan:)];
    r70 = [self->_wrenchBtn addGestureRecognizer:r69];
    r71 = [self view];
    r72 = [(id)r71 addSubview:self->_wrenchBtn];
    r73 = [self->_wrenchBtn bounds];
    r74 = [[UILabel alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_countdownLbl = r74;
    r75 = [self->_countdownLbl setAutoresizingMask:18];
    r76 = [UIFont monospacedDigitSystemFontOfSize:18 weight:@selector(handleWrenchPan:)];
    r77 = [self->_countdownLbl setFont:r76];
    r78 = [UIColor colorWithRed:r76 green:@selector(handleWrenchPan:) blue:64 alpha:v5];
    r79 = [self->_countdownLbl setTextColor:r78];
    r80 = [self->_countdownLbl setTextAlignment:1];
    r81 = [self->_countdownLbl setHidden:1];
    r82 = [self->_wrenchBtn addSubview:self->_countdownLbl];
    return;
}

// [0x375dec..0x375f1c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    double d2 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 safeAreaInsets];
    r4 = [self didPlaceBtn];
    if ((r4 & 1)) goto label_0x375e8c;
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, @selector(viewDidLayoutSubviews));
    r8 = [self wrenchBtn];
    r9 = [(id)r8 setCenter:v2];
    r10 = [self setDidPlaceBtn:1];

label_0x375e8c: ;
    r11 = [self clampWrenchButton];
    r12 = [self view];
    r13 = [(id)r12 bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13);
    r15 = [self view];
    r16 = [(id)r15 bounds];
    r17 = DY_SDK_CALL(CGRectGetWidth, r16);
    r18 = [self pickBannerLbl];
    r19 = [(id)r18 setFrame:CGRectMake(10, 0.5, d2, 36)];
    return;
}

// [0x375f1c..0x376028]
- (void)clampWrenchButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v2, v30;
    r1 = [self view];
    r2 = [(id)r1 safeAreaInsets];
    r3 = [self wrenchBtn];
    r4 = [(id)r3 center];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, v30);
    r8 = [self view];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, v30);
    r11 = [self wrenchBtn];
    r12 = [(id)r11 setCenter:v2];
    return;
}

// [0x376028..0x3760f0]
- (void)handleWrenchPan:(id)handleWrenchPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = [self view];
    r2 = [handleWrenchPan translationInView:r1];
    r3 = [self wrenchBtn];
    r4 = [(id)r3 center];
    r5 = [self wrenchBtn];
    r6 = [(id)r5 center];
    r7 = [self wrenchBtn];
    r8 = [(id)r7 setCenter:r1];
    r9 = [self view];
    r10 = [handleWrenchPan setTranslation:r9 inView:v3];
    [self clampWrenchButton];
    return;
}

// [0x3760f0..0x37613c]
- (void)exitPickMode {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setPickingElement:0];
    r2 = [self pickShieldView];
    r3 = [(id)r2 setHidden:1];
    r4 = [self pickHighlightBox];
    r5 = [(id)r4 setHidden:1];
    return;
}

// [0x37613c..0x376214]
- (void)handlePickTap:(id)handlePickTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3, v4;
    r1 = [self view];
    r2 = [handlePickTap locationInView:r1];
    r3 = [self exitPickMode];
    r4 = hook_or_fn_0x3768b8(r3, r1);
    if (!r4) goto label_0x376208;
    r5 = [self view];
    r6 = [(id)r5 window];
    r7 = [(id)r4 convertPoint:r6 fromWindow:v3];
    r8 = [(id)r4 hitTest:0 withEvent:v3];
    r9 = [self startExportSelectedView:((r8 == 0) ? r4 : r8) tapPoint:@"element" tag:v4];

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
    r2 = [self pickingElement];
    if (!r2) goto label_0x376288;
    [self exitPickMode];
    return;

label_0x37626c: ;
    hook_or_fn_0x380090(0, v30);
    return;

label_0x376288: ;
    r3 = [self exportBusy];
    if ((r3 & 1)) goto label_0x3764b0;
    r4 = [UIAlertController alertControllerWithTitle:@"★ DYins 作者排障采集" message:@"截图自动剔除悬浮扳手，含视图/VC树、类头文件、全量探针与卡顿栈" preferredStyle:0];
    r5 = [UIAlertAction actionWithTitle:@"导出本页完整排障 ZIP" style:0 handler:&local_0x78];
    r6 = [(id)r4 addAction:r5];
    r7 = [UIAlertAction actionWithTitle:@"点选元素精准采集 ZIP" style:0 handler:&local_0x50];
    r8 = [(id)r4 addAction:r7];
    r9 = [UIAlertAction actionWithTitle:@"延迟 3 秒采集 ZIP（抓侧滑/动效）" style:0 handler:&local_0x28];
    r10 = [(id)r4 addAction:r9];
    r11 = [UIAlertAction actionWithTitle:@"导出轻量化诊断 JSON" style:0 handler:&local_0x0];
    r12 = [(id)r4 addAction:r11];
    r13 = [UIAlertAction actionWithTitle:@"隐藏悬浮扳手" style:2 handler:__global_block_0x3801b4];
    r14 = [(id)r4 addAction:r13];
    r15 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r16 = [(id)r4 addAction:r15];
    r17 = [(id)r4 popoverPresentationController];
    if (!r17) goto label_0x3764a8;
    r18 = [self wrenchBtn];
    r19 = [(id)r4 popoverPresentationController];
    r20 = [(id)r19 setSourceView:r18];
    r21 = [self wrenchBtn];
    r22 = [(id)r21 bounds];
    r23 = [(id)r4 popoverPresentationController];
    r24 = [(id)r23 setSourceRect:r18];
    r25 = [self presentViewController:r4 animated:1 completion:0];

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
    r1 = [self exportBusy];
    if ((r1 & 1)) goto label_0x376628;
    r2 = [self setExportBusy:1];
    r3 = [self wrenchBtn];
    r4 = [(id)r3 imageView];
    r5 = [(id)r4 setAlpha:0.0];
    r6 = [self countdownLbl];
    r7 = [(id)r6 setHidden:0];
    r8 = [NSString stringWithFormat:@"%ld"];
    r9 = [self countdownLbl];
    r10 = [(id)r9 setText:r8];
    *(v29 - 0x48) = /* weak */ self;
    g_data_0x748888 = &local_0x10;
    r11 = DY_SDK_CALL(dispatch_time, 0, 0x3b9aca00, r8);
    r12 = DY_SDK_CALL(dispatch_after, r11, dispatch_main_q, g_data_0x748888[0x28]);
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
    r2 = [self exportBusy];
    if ((r2 & 1)) goto label_0x376714;
    r3 = hook_or_fn_0x3768b8(r2, v30, startExportSelectedView, tapPoint);
    if (!r3) goto label_0x376710;
    r4 = [self setExportBusy:1];
    r5 = hook_or_fn_0x376960(r3, startExportSelectedView, tapPoint, tapPoint);
    r6 = [UIAlertController alertControllerWithTitle:@"DYins 排障采集" message:@"正在生成排障 ZIP..." preferredStyle:1];
    r7 = [self presentViewController:r6 animated:1 completion:&local_0x8];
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

// [0x376884..0x3768b8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
