// ============================================================================
//  DY778LABattle.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LABattle : NSObject
//  Layout    : Binary Class @ 0x885160 | Instance Size: 192 bytes
//  Members   : 26 ivars, 27 properties, 67 methods, 40 helper/hook funcs
//  Class Refs: AWEMaskWindow, BDXLynxSwiperCollectionView, BDXPopupViewController, DY778LAAudienceSheet, IESLiveAudienceRankListSwiftFragment, LynxUIComponent, LynxUIOwner, LynxView (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2887d8..0x28884c]
DYVal hook_or_fn_0x2887d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(opened));
    if (!r1) goto label_0x288840;
    r2 = DYMsg(*(arg0 + 0x20), @selector(push));
    if (r2 == *(arg0 + 0x28)) goto label_0x288838;
    return *(arg0 + 0x20);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tick));

label_0x288840: ;
    return *(arg0 + 0x20);

label_0x288838: ;
    return (DYVal)DYVal();
}

// [0x28884c..0x28888c]
DYVal hook_or_fn_0x28884c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x28887c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    goto label_0x288880;
    r2 = DYMsg(arg1, @selector(invalidate));

label_0x288880: ;
    return arg1;

label_0x28887c: ;
    return (DYVal)DYVal();
}

// [0x28888c..0x2888d0]
DYVal hook_or_fn_0x28888c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bb51, arg2, arg3);
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bb51, 0, 1);
    return arg0;
}

// [0x2888d0..0x2889b4] // Refs: NSRunLoop, NSThread, NSTimer
DYVal hook_or_fn_0x2888d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v4;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x28891c;
    r2 = hook_or_fn_0x2889b4(r1, arg1, arg2, arg3);
    if (g_data_0x88e610 != -1) goto label_0x28899c;

label_0x2888f8: ;
    r3 = hook_or_fn_0x2898c0();
    if (!r3) goto label_0x288930;
    r4 = DYMsg(g_data_0x88e618, @selector(invalidate));
    g_data_0x88e618 = 0;
    goto label_0x288994;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x28ac14);

label_0x288930: ;
    if (!v0) goto label_0x28893c;
    return v0;

label_0x28893c: ;
    r5 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, __global_block_0x289944, v4);
    g_data_0x88e618 = r5;
    r6 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r7 = DYMsg(r6, @selector(addTimer:forMode:), g_data_0x88e618, DYVal(NSRunLoopCommonModes));

label_0x288994: ;
    return v0;

label_0x28899c: ;
    r8 = DYCallSDK(dispatch_once, 0x88e610, __global_block_0x2899a8);
    goto label_0x2888f8;

label_0x28891c: ;
    return (DYVal)DYVal();
}

// [0x2889b4..0x2898c0] // Refs: AWEMaskWindow, BDXLynxSwiperCollectionView, BDXPopupViewController, IESLiveAudienceRankListSwiftFragment
DYVal hook_or_fn_0x2889b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151;
    DYVal local_0x138, local_0x170, local_0x1b8, local_0x1e8, local_0x218, local_0x248, local_0x278, local_0x2b0, local_0x2f0, local_0x30, local_0x320, local_0x3a0;
    DYVal local_0x420, local_0x4a0, local_0x4d0, local_0x4f0, local_0x500, local_0x510, local_0x590, local_0x5d8, local_0x60, local_0x608, local_0x640, local_0x90;
    DYVal local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v10, v29, v8, w8;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEMaskWindow"), @selector(hitTest:withEvent:), arg2, arg3);
    if (!r1) goto label_0x288a30;
    r2 = DYCallSDK(method_getArgumentType, r1, 2, &local_0x640, 128);
    r3 = DYCallSDK(method_getArgumentType, r1, 3, &local_0x590, 24);
    r4 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"AWEMaskWindow"), @selector(hitTest:withEvent:), 64, 4);
    if (!r4) goto label_0x288a50;
    r5 = DYCallSDK(memcmp, &local_0x640, "{CGPoint=dd}", 13, 4);
    if (r5) goto label_0x288a50;
    if (0 == 64) goto label_0x2897c4;

label_0x288a50: ;
    if (g_data_0x88bb58) goto label_0x288a78;
    r6 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    g_data_0x88bb58 = r6;
    r7 = DYMsg(@[@"LynxView", @"LynxListContainerView"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x640, 16);
    if (!r7) goto label_0x288c78;

label_0x288ab8: ;

label_0x288abc: ;
    if ((*DYVal(v8)) == (*DYVal(r7))) goto label_0x288adc;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"LynxView", @"LynxListContainerView"]);

label_0x288adc: ;
    r9 = DYMsg(@[@"didMoveToWindow", @"layoutSubviews"], @selector(countByEnumeratingWithState:objects:count:), &local_0x590, &local_0x510, 16);
    if (!r9) goto label_0x288c50;

label_0x288b18: ;

label_0x288b1c: ;
    if ((*0) == (*0)) goto label_0x288b34;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"didMoveToWindow", @"layoutSubviews"]);

label_0x288b34: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r12 = DYMsg(g_data_0x88bb58, @selector(containsObject:), r11);
    if ((r12 & 1)) goto label_0x288c2c;
    r13 = DYCallSDK(NSSelectorFromString, DYVal(0)[0], r11);
    r14 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, v8[v10]), r13, 118, 2);
    if (!r14) goto label_0x288c2c;
    r15 = DYCallSDK(imp_implementationWithBlock, &local_0x608, r13, 118, 2);
    r16 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, v8[v10]), r13, r15, (&local_0x5d8 + 0x18));
    r17 = DYMsg(@"liveAnalysis.audience.", @selector(stringByAppendingString:), r11);
    r18 = hook_or_fn_0x19213c(r17, r16, r11, (&local_0x5d8 + 0x18));
    if (!r16) goto label_0x288c20;
    r19 = DYMsg(g_data_0x88bb58, @selector(addObject:), r11);
    goto label_0x288c24;
    r20 = DYCallSDK(imp_removeBlock, r15, r16, r11, (&local_0x5d8 + 0x18));

label_0x288c24: ;
    r21 = __Block_object_dispose(&local_0x5d8, 8);
    if ((0 + 1) < r9) goto label_0x288b1c;
    r22 = DYMsg(@[@"didMoveToWindow", @"layoutSubviews"], @selector(countByEnumeratingWithState:objects:count:), &local_0x590, &local_0x510, 16);
    if (r22) goto label_0x288b18;

label_0x288c50: ;
    if ((v10 + 1) < v8) goto label_0x288abc;
    r23 = DYMsg(@[@"LynxView", @"LynxListContainerView"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x640, 16);
    if (r23) goto label_0x288ab8;

label_0x288c78: ;
    r24 = DYMsg(@[@"viewDidAppear:", @"viewWillDisappear:"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x640, 16);
    if (!r24) goto label_0x288dcc;

label_0x288cdc: ;

label_0x288ce0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x288cf0;
    r25 = DYCallSDK(objc_enumerationMutation, @[@"viewDidAppear:", @"viewWillDisappear:"]);

label_0x288cf0: ;
    r26 = DYCallSDK(NSSelectorFromString, v8[0]);
    r27 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r26);
    if (!r27) goto label_0x288d18;
    r28 = DYCallSDK(method_getArgumentType, r27, 2, &local_0x590, 12);
    r29 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r26, 118, 3);
    if (!r29) goto label_0x288db4;
    if (0 == 0x63) goto label_0x288d38;
    if (0 != 0x42) goto label_0x288db4;

label_0x288d38: ;
    r30 = DYMsg(v8[0], @selector(isEqual:), @"viewDidAppear:");
    r31 = DYCallSDK(imp_implementationWithBlock, &local_0x608, @"viewDidAppear:");
    r32 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r26, r31, (&local_0x510 + 0x18));
    if ((r32 & 1)) goto label_0x288db0;
    r33 = DYCallSDK(imp_removeBlock, r31, r26, r31, (&local_0x510 + 0x18));
    r34 = __Block_object_dispose(&local_0x510, 8, r31, (&local_0x510 + 0x18));
    if ((0 + 1) < r24) goto label_0x288ce0;
    r35 = DYMsg(@[@"viewDidAppear:", @"viewWillDisappear:"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x640, 16);
    if (r35) goto label_0x288cdc;

label_0x288dcc: ;
    r36 = DYCallSDK(NSSelectorFromString, @"viewDidLayoutSubviews");
    r37 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r36, 118, 2);
    if (!r37) goto label_0x288e4c;
    r38 = DYCallSDK(imp_implementationWithBlock, &local_0x5d8, r36, 118, 2);
    r39 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r36, r38, (&local_0x510 + 0x18));
    if ((r39 & 1)) goto label_0x288e48;
    r40 = DYCallSDK(imp_removeBlock, r38, r36, r38, (&local_0x510 + 0x18));
    r41 = __Block_object_dispose(&local_0x510, 8, r38, (&local_0x510 + 0x18));

label_0x288e4c: ;
    r42 = DYMsg(@[@"container:didFinishLoadWithURL:", @"containerDidPageReady:sourceParam:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x590, &local_0x510, 16);
    if (!r42) goto label_0x288f8c;

label_0x288e94: ;

label_0x288e98: ;
    if ((*0) == (*0)) goto label_0x288ea8;
    r43 = DYCallSDK(objc_enumerationMutation, @[@"container:didFinishLoadWithURL:", @"containerDidPageReady:sourceParam:"]);

label_0x288ea8: ;
    r44 = DYCallSDK(NSSelectorFromString, DYVal(0)[0]);
    r45 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r44, 118, 4);
    if (!r45) goto label_0x288f74;
    r46 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r44, 118, 4);
    r47 = DYCallSDK(method_getArgumentType, r46, 2, &local_0x500, 16);
    r48 = DYCallSDK(method_getArgumentType, r46, 3, &local_0x4f0, 16);
    if (0 != 64) goto label_0x288f74;
    if (0 != 64) goto label_0x288f74;
    r49 = DYCallSDK(imp_implementationWithBlock, &local_0x4a0, 3, &local_0x4f0, 16);
    r50 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"BDXPopupViewController"), r44, r49, (&local_0x4d0 + 0x18));
    if ((r50 & 1)) goto label_0x288f6c;
    r51 = DYCallSDK(imp_removeBlock, r49, r44, r49, (&local_0x4d0 + 0x18));

label_0x288f6c: ;
    r52 = __Block_object_dispose(&local_0x4d0, 8);
    if ((0 + 1) < r42) goto label_0x288e98;
    r53 = DYMsg(@[@"container:didFinishLoadWithURL:", @"containerDidPageReady:sourceParam:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x590, &local_0x510, 16);
    if (r53) goto label_0x288e94;
    r54 = DYCallSDK(NSSelectorFromString, @"setContentOffset:", 8, &local_0x590, &local_0x510);
    r55 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"BDXLynxSwiperCollectionView"), r54, &local_0x590, &local_0x510);
    if (!r55) goto label_0x288fcc;
    r56 = DYCallSDK(method_getArgumentType, r55, 2, &local_0x640, 80);
    r57 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"BDXLynxSwiperCollectionView"), r54, 118, 3);
    if (!r57) goto label_0x289048;
    r58 = DYCallSDK(memcmp, &local_0x640, "{CGPoint=dd}", 13, 3);
    if (r58) goto label_0x289048;
    r59 = DYCallSDK(imp_implementationWithBlock, &local_0x2f0, "{CGPoint=dd}", 13, 3);
    r60 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"BDXLynxSwiperCollectionView"), r54, r59, (&local_0x510 + 0x18));
    if ((r60 & 1)) goto label_0x289044;
    r61 = DYCallSDK(imp_removeBlock, r59, r54, r59, (&local_0x510 + 0x18));
    r62 = __Block_object_dispose(&local_0x510, 8, r59, (&local_0x510 + 0x18));
    r63 = DYMsg(@[@"iesHYControllerDidFinishLoad:", @"iesHYControllerWillDismiss:", @"iesHYControllerDidDismiss:", @"puzzleHybridPopControllerDismissedWithObject:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x420, 16);
    if (!r63) goto label_0x289150;

label_0x289094: ;

label_0x289098: ;
    if ((*DYVal(v8)) == (*&local_0x510)) goto label_0x2890a8;
    r64 = DYCallSDK(objc_enumerationMutation, @[@"iesHYControllerDidFinishLoad:", @"iesHYControllerWillDismiss:", @"iesHYControllerDidDismiss:", @"puzzleHybridPopControllerDismissedWithObject:"]);

label_0x2890a8: ;
    r65 = DYCallSDK(NSSelectorFromString, v8[0]);
    r66 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r65, 118, 3);
    if (!r66) goto label_0x289134;
    r67 = DYMsg(v8[0], @selector(isEqual:), @"iesHYControllerDidFinishLoad:");
    r68 = DYCallSDK(imp_implementationWithBlock, &local_0x278, r65, @"iesHYControllerDidFinishLoad:", 3);
    r69 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r65, r68, (&local_0x510 + 0x18));
    if ((r69 & 1)) goto label_0x289130;
    r70 = DYCallSDK(imp_removeBlock, r68, r65, r68, (&local_0x510 + 0x18));
    r71 = __Block_object_dispose(&local_0x510, 8, r68, (&local_0x510 + 0x18));
    if ((0 + 1) < r63) goto label_0x289098;
    r72 = DYMsg(@[@"iesHYControllerDidFinishLoad:", @"iesHYControllerWillDismiss:", @"iesHYControllerDidDismiss:", @"puzzleHybridPopControllerDismissedWithObject:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x420, 16);
    if (r72) goto label_0x289094;

label_0x289150: ;
    r73 = DYCallSDK(NSSelectorFromString, @"openHybridURL:fromInside:");
    r74 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73);
    if (!r74) goto label_0x289170;
    r75 = DYCallSDK(method_getArgumentType, r74, 3, (v29 - 0xb0), 16);
    r76 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, 64, 4);
    if (((w8 != 64) ? DYVal(0 ) : DYVal(r76)) != 1) goto label_0x2891f4;
    r77 = DYCallSDK(imp_implementationWithBlock, &local_0x248, r73, 64, 4);
    r78 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, r77, (&local_0x510 + 0x18));
    if ((r78 & 1)) goto label_0x289270;
    r79 = DYCallSDK(imp_removeBlock, r77, r73, r77, (&local_0x510 + 0x18));
    goto label_0x289270;
    r80 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, 64, 4);
    if (!r80) goto label_0x289274;
    if (&local_0x510 == 0x63) goto label_0x289214;
    if (&local_0x510 != 0x42) goto label_0x289274;
    r81 = DYCallSDK(imp_implementationWithBlock, &local_0x218, r73, 64, 4);
    r82 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, r81, (&local_0x510 + 0x18));
    if ((r82 & 1)) goto label_0x289270;
    r83 = DYCallSDK(imp_removeBlock, r81, r73, r81, (&local_0x510 + 0x18));
    r84 = __Block_object_dispose(&local_0x510, 8, r81, (&local_0x510 + 0x18));

label_0x289274: ;
    r85 = DYCallSDK(NSSelectorFromString, @"showAudienceRankListWithCustomParam:");
    r86 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r85, 64, 3);
    if (!r86) goto label_0x2892f0;
    r87 = DYCallSDK(imp_implementationWithBlock, &local_0x1e8, r85, 64, 3);
    r88 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r85, r87, (&local_0x510 + 0x18));
    if ((r88 & 1)) goto label_0x2892ec;
    r89 = DYCallSDK(imp_removeBlock, r87, r85, r87, (&local_0x510 + 0x18));
    r90 = __Block_object_dispose(&local_0x510, 8, r87, (&local_0x510 + 0x18));

label_0x2892f0: ;
    r91 = DYCallSDK(NSSelectorFromString, @"showLynxAudienceListWith:customParam:useKrossRouter:");
    r92 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r91);
    if (!r92) goto label_0x28934c;
    r93 = DYCallSDK(method_getArgumentType, r92, 2, &local_0x590, 16);
    r94 = DYCallSDK(method_getArgumentType, r92, 3, &local_0x5d8, 16);
    r95 = DYCallSDK(method_getArgumentType, r92, 4, &local_0x608, 16);
    r96 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r91, 64, 5);
    if (((0 != 0x71) ? DYVal(0 ) : DYVal(r96)) != 1) goto label_0x2893e8;
    if (0 != 64) goto label_0x2893e8;
    if (0 == 0x63) goto label_0x289390;
    if (0 != 0x42) goto label_0x2893e8;
    r97 = DYCallSDK(imp_implementationWithBlock, &local_0x1b8, r91, 64, 5);
    r98 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r91, r97, (&local_0x510 + 0x18));
    if ((r98 & 1)) goto label_0x2893e4;
    r99 = DYCallSDK(imp_removeBlock, r97, r91, r97, (&local_0x510 + 0x18));
    r100 = __Block_object_dispose(&local_0x510, 8, r97, (&local_0x510 + 0x18));
    r101 = DYMsg(@[@"showAudienceRankList", @"componentUnmount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x3a0, 16);
    if (!r101) goto label_0x2894e0;

label_0x289434: ;

label_0x289438: ;
    if ((*DYVal(v8)) == (*&local_0x510)) goto label_0x289448;
    r102 = DYCallSDK(objc_enumerationMutation, @[@"showAudienceRankList", @"componentUnmount"]);

label_0x289448: ;
    r103 = DYCallSDK(NSSelectorFromString, v8[0]);
    r104 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r103, 118, 2);
    if (!r104) goto label_0x2894c4;
    r105 = DYMsg(v8[0], @selector(isEqual:), @"showAudienceRankList");
    r106 = DYCallSDK(imp_implementationWithBlock, &local_0x138, r103, @"showAudienceRankList", 2);
    r107 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r103, r106, (&local_0x510 + 0x18));
    if ((r107 & 1)) goto label_0x2894c0;
    r108 = DYCallSDK(imp_removeBlock, r106, r103, r106, (&local_0x510 + 0x18));
    r109 = __Block_object_dispose(&local_0x510, 8, r106, (&local_0x510 + 0x18));
    if ((0 + 1) < r101) goto label_0x289438;
    r110 = DYMsg(@[@"showAudienceRankList", @"componentUnmount"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x3a0, 16);
    if (r110) goto label_0x289434;
    r111 = DYMsg(@{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"}, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x320, 16);
    if (!r111) goto label_0x2895e8;

label_0x28952c: ;

label_0x289530: ;
    if ((*DYVal(v8)) == (*&local_0x510)) goto label_0x289540;
    r112 = DYCallSDK(objc_enumerationMutation, @{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"});

label_0x289540: ;
    r113 = DYMsg(@{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"}, @selector(objectForKeyedSubscript:), v8[0]);
    r114 = DYCallSDK(NSSelectorFromString, r113, v8[0]);
    r115 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, v8[0]), r114, 118, 3);
    if (!r115) goto label_0x2895cc;
    r116 = DYCallSDK(imp_implementationWithBlock, &local_0xc0, r114, 118, 3);
    r117 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, v8[0]), r114, r116, (&local_0x510 + 0x18));
    if ((r117 & 1)) goto label_0x2895c8;
    r118 = DYCallSDK(imp_removeBlock, r116, r114, r116, (&local_0x510 + 0x18));
    r119 = __Block_object_dispose(&local_0x510, 8, r116, (&local_0x510 + 0x18));
    if ((0 + 1) < r111) goto label_0x289530;
    r120 = DYMsg(@{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"}, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x320, 16);
    if (r120) goto label_0x28952c;

label_0x2895e8: ;
    r121 = DYCallSDK(NSSelectorFromString, @"listWillReuseNode:withItemKey:");
    r122 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"LynxUIOwner"), r121);
    if (!r122) goto label_0x28961c;
    r123 = DYCallSDK(method_getArgumentType, r122, 2, &local_0x4a0, 16);
    r124 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"LynxUIOwner"), r121, 118, 4);
    if (((0 != 0x71) ? DYVal(0 ) : DYVal(r124)) != 1) goto label_0x289694;
    r125 = DYCallSDK(imp_implementationWithBlock, &local_0x90, r121, 118, 4);
    r126 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"LynxUIOwner"), r121, r125, (&local_0x510 + 0x18));
    if ((r126 & 1)) goto label_0x289690;
    r127 = DYCallSDK(imp_removeBlock, r125, r121, r125, (&local_0x510 + 0x18));
    r128 = __Block_object_dispose(&local_0x510, 8, r125, (&local_0x510 + 0x18));

label_0x289694: ;
    r129 = DYCallSDK(NSSelectorFromString, @"setItemKey:");
    r130 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"LynxUIComponent"), r129, 118, 3);
    if (!r130) goto label_0x289714;
    r131 = DYCallSDK(imp_implementationWithBlock, &local_0x60, r129, 118, 3);
    r132 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"LynxUIComponent"), r129, r131, (&local_0x510 + 0x18));
    if ((r132 & 1)) goto label_0x289710;
    r133 = DYCallSDK(imp_removeBlock, r131, r129, r131, (&local_0x510 + 0x18));
    r134 = __Block_object_dispose(&local_0x510, 8, r131, (&local_0x510 + 0x18));

label_0x289714: ;
    r135 = DYCallSDK(NSSelectorFromString, @"setItemKey:requestReset:");
    r136 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"LynxUIComponent"), r135);
    if (!r136) goto label_0x289738;
    r137 = DYCallSDK(method_getArgumentType, r136, 3, &local_0x4d0, 16);
    r138 = hook_or_fn_0x289a2c(DYCallSDK(NSClassFromString, @"LynxUIComponent"), r135, 118, 4);
    if (!r138) goto label_0x2897b0;
    if (0 == 0x63) goto label_0x289758;
    if (0 != 0x42) goto label_0x2897b0;
    r139 = DYCallSDK(imp_implementationWithBlock, &local_0x30, r135, 118, 4);
    r140 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"LynxUIComponent"), r135, r139, (&local_0x510 + 0x18));
    if ((r140 & 1)) goto label_0x2897ac;
    r141 = DYCallSDK(imp_removeBlock, r139, r135, r139, (&local_0x510 + 0x18));
    r142 = __Block_object_dispose(&local_0x510, 8, r139, (&local_0x510 + 0x18));
    if (stack_chk_guard != &local_0x510) goto label_0x28984c;
    return r142;
    r143 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"LynxUIComponent"), 8, r139, (&local_0x510 + 0x18));
    r144 = DYCallSDK(class_getInstanceMethod, r143, r135, r139, (&local_0x510 + 0x18));
    if (!r144) goto label_0x288a50;
    r145 = DYCallSDK(method_getImplementation, r144, r135, r139, (&local_0x510 + 0x18));
    if (!r145) goto label_0x288a50;
    r146 = DYCallSDK(imp_implementationWithBlock, &local_0x510, r135, r139, (&local_0x510 + 0x18));
    r147 = hook_or_fn_0x289cbc(DYCallSDK(NSClassFromString, @"LynxUIComponent"), r135, r146, ((v29 - 0xb0) + 0x18));
    if ((r147 & 1)) goto label_0x289844;
    r148 = DYCallSDK(imp_removeBlock, r146, r135, r146, ((v29 - 0xb0) + 0x18));
    r149 = __Block_object_dispose((v29 - 0xb0), 8, r146, ((v29 - 0xb0) + 0x18));
    goto label_0x288a50;

label_0x28984c: ;
    goto label_0x2898b0;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x2898b0;
    goto label_0x289898;
    goto label_0x289898;
    goto label_0x289898;

label_0x289898: ;
    goto label_0x2898b0;
    goto label_0x2898a8;

label_0x2898a8: ;
    r150 = __Block_object_dispose(&local_0x5d8, 8);
    goto label_0x2898bc;
    r151 = __Unwind_Resume(r150, 8);

label_0x288a30: ;
label_0x288a78: ;
label_0x288c20: ;
label_0x288c2c: ;
label_0x288d18: ;
label_0x288db0: ;
label_0x288db4: ;
label_0x288e48: ;
label_0x288f74: ;
label_0x288f8c: ;
label_0x288fcc: ;
label_0x289044: ;
label_0x289048: ;
label_0x289130: ;
label_0x289134: ;
label_0x289170: ;
label_0x2891f4: ;
label_0x289214: ;
label_0x289270: ;
label_0x2892ec: ;
label_0x28934c: ;
label_0x289390: ;
label_0x2893e4: ;
label_0x2893e8: ;
label_0x2894c0: ;
label_0x2894c4: ;
label_0x2894e0: ;
label_0x2895c8: ;
label_0x2895cc: ;
label_0x28961c: ;
label_0x289690: ;
label_0x289710: ;
label_0x289738: ;
label_0x289758: ;
label_0x2897ac: ;
label_0x2897b0: ;
label_0x2897c4: ;
label_0x289844: ;
label_0x2898b0: ;
label_0x2898bc: ;
    return (DYVal)DYVal();
}

// [0x2898c0..0x289944]
DYVal hook_or_fn_0x2898c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"LynxView.didMoveToWindow", @"LynxView.layoutSubviews", @"LynxListContainerView.layoutSubviews", @"BDXPopupViewController.viewDidLayoutSubviews", @"IESLiveAudienceRankListSwiftFragment.showAudienceRankList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x28992c;

label_0x2898f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x289908;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"LynxView.didMoveToWindow", @"LynxView.layoutSubviews", @"LynxListContainerView.layoutSubviews", @"BDXPopupViewController.viewDidLayoutSubviews", @"IESLiveAudienceRankListSwiftFragment.showAudienceRankList"]);
    r3 = DYMsg(g_data_0x88bb60, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r3) goto label_0x289930;
    if ((0 + 1) < r1) goto label_0x2898fc;
    r4 = DYMsg(@[@"LynxView.didMoveToWindow", @"LynxView.layoutSubviews", @"LynxListContainerView.layoutSubviews", @"BDXPopupViewController.viewDidLayoutSubviews", @"IESLiveAudienceRankListSwiftFragment.showAudienceRankList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x2898f8;

label_0x28992c: ;
    if (stack_chk_guard != v8) goto label_0x289940;
    return 1;

label_0x289940: ;

label_0x2898fc: ;
label_0x289908: ;
label_0x289930: ;
    return (DYVal)DYVal();
}

// [0x289944..0x2899a8] // GlobalBlock struct @ 0x745280 | Refs: UIApplication
DYVal __global_block_invoke_0x289944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x285110(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x289988;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (r3) goto label_0x28999c;
    r4 = hook_or_fn_0x2889b4(r2, arg1, arg2, arg3);
    r5 = hook_or_fn_0x2898c0(r4, arg1, arg2, arg3);
    if (!r5) goto label_0x28999c;
    r6 = DYMsg(arg1, @selector(invalidate));
    g_data_0x88e618 = 0;

label_0x28999c: ;
    return arg1;

label_0x289988: ;
    return (DYVal)DYVal();
}

// [0x2899a8..0x289a0c] // GlobalBlock struct @ 0x745240 | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x2899a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r2, __global_block_0x289a0c);
    return r1;
}

// [0x289a0c..0x289a2c] // GlobalBlock struct @ 0x745260
DYVal __global_block_invoke_0x289a0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x285110(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x289a24;
    return hook_or_fn_0x2888d0(r1, arg1, arg2, arg3);

label_0x289a24: ;
    return v0;
}

// [0x289a2c..0x289aa0]
DYVal hook_or_fn_0x289a2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x289a8c;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    if (cond != 0) goto label_0x289a88;
    r3 = DYCallSDK(method_getReturnType, r1, &local_0x0, 24, arg3);
    goto label_0x289a8c;

label_0x289a88: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x289a9c;
    return 0;

label_0x289a9c: ;

label_0x289a8c: ;
    return (DYVal)DYVal();
}

// [0x289aa0..0x289cbc] // Refs: NSThread
DYVal hook_or_fn_0x289aa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = (stack_chk_guard[0x8][0x18])(arg1, arg1, arg2, v30);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x289c68;
    r3 = DYMsg(g_data_0x88e608, @selector(count));
    if (!r3) goto label_0x289c68;
    r4 = hook_or_fn_0x285110(r3, arg1, arg2, v30);
    if (!(r4 & 1)) goto label_0x289c68;
    r5 = (DYVal(@selector(iconOnlyMode)))(arg1, arg1, arg2, v30);
    if (!r5) goto label_0x289c90;
    if (r5 == r1) goto label_0x289c90;
    r6 = DYMsg(g_data_0x88e608, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x289c50;

label_0x289b5c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x289b6c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x289b6c: ;
    r9 = DYMsg(v8[0], @selector(fallback));
    r10 = DYMsg(v8[0], @selector(stopped));
    if ((r10 & 1)) goto label_0x289c34;
    if (!r9) goto label_0x289c34;
    r11 = DYMsg(r9, @selector(window));
    if (r11 != arg1) goto label_0x289c30;
    r12 = hook_or_fn_0x285d9c(r9, arg1);
    if (!r12) goto label_0x289c30;
    r13 = DYMsg(v8[0], @selector(revision));
    if (r13 != g_data_0x88e660) goto label_0x289c30;
    r14 = DYMsg(v8[0], @selector(owner));
    r15 = hook_or_fn_0x191df0(r14, arg1);
    r16 = DYMsg(r14, @selector(isEqual:), ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)));
    if (!r16) goto label_0x289c28;
    r17 = DYMsg(r16, @selector(isDescendantOfView:), r9);
    if ((r17 & 1)) goto label_0x289c9c;
    goto label_0x289c34;
    if ((0 + 1) < r7) goto label_0x289b60;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r18) goto label_0x289b5c;
    goto label_0x289cb0;
    if (stack_chk_guard != r17) goto label_0x289cb8;
    return r1;
    goto label_0x289cb0;
    goto label_0x289c70;

label_0x289cb8: ;

label_0x289b60: ;
label_0x289c28: ;
label_0x289c30: ;
label_0x289c34: ;
label_0x289c50: ;
label_0x289c68: ;
label_0x289c70: ;
label_0x289c90: ;
label_0x289c9c: ;
label_0x289cb0: ;
    return (DYVal)DYVal();
}

// [0x289cbc..0x289db8] // Refs: NSMutableSet, NSString
DYVal hook_or_fn_0x289cbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x289dac;
    if (!arg1) goto label_0x289dac;
    r1 = DYCallSDK(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(NSStringFromSelector, arg1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    if (g_data_0x88bb60) goto label_0x289d58;
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    g_data_0x88bb60 = r4;
    r5 = DYMsg(g_data_0x88bb60, @selector(containsObject:), r3);
    if ((r5 & 1)) goto label_0x289da4;
    r6 = hook_or_fn_0x190c48(arg0, arg1, arg2, arg3);
    r7 = DYMsg(@"liveAnalysis.audience.", @selector(stringByAppendingString:), r3);
    r8 = hook_or_fn_0x19213c(r7, r6, r3, arg3);
    if (!r6) goto label_0x289da4;
    r9 = DYMsg(g_data_0x88bb60, @selector(addObject:), r3);
    goto label_0x289da8;

label_0x289da4: ;

label_0x289dac: ;
    return 0;

label_0x289d58: ;
label_0x289da8: ;
    return (DYVal)DYVal();
}

// [0x289db8..0x289fac] // Refs: LynxView, NSString, NSThread, UIWindow
DYVal hook_or_fn_0x289db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50, local_0xf;
    DYVal stack_chk_guard, v30, v8;
    r1 = (stack_chk_guard[0x8][0x18])(arg1, arg1, v30, arg3);
    r2 = DYMsg(arg1, @selector(window));
    if (!r2) goto label_0x289e70;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x289f90;
    r4 = hook_or_fn_0x285110(r3, arg1, v30, arg3);
    if (!r4) goto label_0x289f90;
    r5 = DYMsg(arg1, @selector(window));
    if (!r5) goto label_0x289f90;
    if (!arg1) goto label_0x289f8c;

label_0x289e38: ;
    r6 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg1, r6);
    if ((r7 & 1)) goto label_0x289f8c;
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(NSClassFromString, @"LynxView"));
    if ((r8 & 1)) goto label_0x289e78;
    r9 = DYMsg(arg1, @selector(superview));
    if (!r9) goto label_0x289f8c;
    goto label_0x289e38;

label_0x289e70: ;
    r10 = hook_or_fn_0x28a6bc();
    goto label_0x289f94;

label_0x289e78: ;
    r11 = DYCallSDK(objc_getAssociatedObject, r9, 0x88be65);
    if (!r11) goto label_0x289ea4;
    r12 = DYMsg(r11, @selector(stopped));
    if (!r12) goto label_0x289f88;
    r13 = DYMsg(@[@"url", @"bdx_URL"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r13) goto label_0x289f54;

label_0x289ec8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x289ed8;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"url", @"bdx_URL"]);

label_0x289ed8: ;
    r15 = hook_or_fn_0x285f1c(r9, v8[0]);
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x289f10;
    goto label_0x289f2c;

label_0x289f10: ;
    r18 = hook_or_fn_0x285f1c(r15, @"absoluteString");

label_0x289f2c: ;
    r19 = hook_or_fn_0x286560(r18);
    if ((r19 & 1)) goto label_0x289f7c;
    if ((0 + 1) < r13) goto label_0x289ecc;
    r20 = DYMsg(@[@"url", @"bdx_URL"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r20) goto label_0x289ec8;
    r21 = hook_or_fn_0x285284(r9, &local_0xf, &local_0x10, &local_0x50);
    if (!r21) goto label_0x289f88;
    if (!(0 & 1)) goto label_0x289f88;

label_0x289f7c: ;
    r22 = hook_or_fn_0x28a704(r9, r9);
    if (stack_chk_guard != v8) goto label_0x289fa8;
    return arg1;

label_0x289fa8: ;

label_0x289ea4: ;
label_0x289ecc: ;
label_0x289f54: ;
label_0x289f88: ;
label_0x289f8c: ;
label_0x289f90: ;
label_0x289f94: ;
    return (DYVal)DYVal();
}

// [0x289fac..0x28a0e8]
DYVal hook_or_fn_0x289fac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    if ((arg0[0x30] & 1)) goto label_0x28a0b8;
    r1 = DYMsg(g_data_0x88e608, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r2) goto label_0x28a0a8;

label_0x28a000: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x28a010;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x28a010: ;
    r4 = DYMsg(v8[0], @selector(page));
    r5 = DYMsg(arg1, @selector(viewIfLoaded));
    r6 = DYMsg(r4, @selector(isDescendantOfView:), r5);
    if (!(r6 & 1)) goto label_0x28a050;
    goto label_0x28a08c;

label_0x28a050: ;
    r7 = DYMsg(v8[0], @selector(sheet));
    r8 = DYMsg(arg1, @selector(viewIfLoaded));
    r9 = DYMsg(r7, @selector(isDescendantOfView:), r8);
    if (!(r9 & 1)) goto label_0x28a094;

label_0x28a08c: ;
    r10 = DYMsg(v8[0], @selector(stop));
    if ((0 + 1) < r2) goto label_0x28a004;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r11) goto label_0x28a000;
    r12 = hook_or_fn_0x28a6bc(arg1, &local_0x20, &local_0x60);
    return (v8[0x8][0x18])(arg1, arg2, &local_0x60);
    if (arg0[0x30] != 1) goto label_0x28a0d0;
    r13 = hook_or_fn_0x28a988(arg1, arg2, &local_0x60);
    if (stack_chk_guard != arg0[0x30]) goto label_0x28a0e4;
    return arg1;

label_0x28a0e4: ;

label_0x28a004: ;
label_0x28a094: ;
label_0x28a0a8: ;
label_0x28a0b8: ;
label_0x28a0d0: ;
    return (DYVal)DYVal();
}

// [0x28a0e8..0x28a128]
DYVal hook_or_fn_0x28a0e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v20, v8;
    r1 = (v8[0x8][0x18])(arg1, v20, arg2, arg3);
    r2 = hook_or_fn_0x28a988(arg1, v20, arg2, arg3);
    return arg1;
}

// [0x28a128..0x28a164]
DYVal hook_or_fn_0x28a128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v22, v8;
    return (v8[0x8][0x18])(arg1, v22, arg2, arg3);
    r1 = hook_or_fn_0x28a988(arg1, v22, arg2, arg3);
    return arg1;
}

// [0x28a164..0x28a258] // Refs: NSThread
DYVal hook_or_fn_0x28a164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x28a234;
    r2 = DYMsg(arg1, @selector(contentOffset));
    if (d0 <= 0.1) goto label_0x28a234;
    r3 = DYMsg(g_data_0x88e608, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x28a230;

label_0x28a1c4: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x28a1d4;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(fallback));
    if (!r6) goto label_0x28a21c;
    r7 = DYMsg((*DYVal(v8))[0], @selector(sheet));
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r7);
    if (!r8) goto label_0x28a21c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(removeFallback));
    r10 = DYMsg((*DYVal(v8))[0], @selector(clearRows));
    if ((0 + 1) < r4) goto label_0x28a1c8;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x28a1c4;
    r12 = ((*DYVal(v8))[0x8][0x18])(arg1, &local_0x0, &local_0x40);
    if (stack_chk_guard != (*DYVal(v8))[0x8][0x18]) goto label_0x28a254;
    return arg1;

label_0x28a254: ;

label_0x28a1c8: ;
label_0x28a1d4: ;
label_0x28a21c: ;
label_0x28a230: ;
label_0x28a234: ;
    return (DYVal)DYVal();
}

// [0x28a258..0x28a2a8]
DYVal hook_or_fn_0x28a258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    if ((arg0[0x30] & 1)) goto label_0x28a27c;
    r1 = hook_or_fn_0x28a6bc(arg1, arg1, arg2, arg3);

label_0x28a27c: ;
    return (v8[0x8][0x18])(arg1, arg2);
    if (arg0[0x30] != 1) goto label_0x28a298;
    r2 = hook_or_fn_0x28a704(arg1, arg2, arg2);
    return arg1;

label_0x28a298: ;
    return (DYVal)DYVal();
}

// [0x28a2a8..0x28a2f4]
DYVal hook_or_fn_0x28a2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v22, v8;
    r1 = (v8[0x8][0x18])(arg1, v22, arg2, arg3);
    r2 = hook_or_fn_0x28a704(arg1, r1, arg2, arg3);
    return r1;
}

// [0x28a2f4..0x28a340]
DYVal hook_or_fn_0x28a2f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v22, v8;
    r1 = (v8[0x8][0x18])(arg1, v22, arg2, arg3);
    r2 = hook_or_fn_0x28a704(arg1, r1, arg2, arg3);
    return r1;
}

// [0x28a340..0x28a384]
DYVal hook_or_fn_0x28a340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21, v8;
    r1 = (v8[0x8][0x18])(arg1, v21, arg2, arg3);
    r2 = hook_or_fn_0x28a704(arg1, r1, arg2, arg3);
    return r1;
}

// [0x28a384..0x28a3e0]
DYVal hook_or_fn_0x28a384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v23, v8;
    r1 = (v8[0x8][0x18])(arg1, v23, arg2, arg3);
    r2 = hook_or_fn_0x28a704(arg1, r1, arg2, arg3);
    return r1;
}

// [0x28a3e0..0x28a448]
DYVal hook_or_fn_0x28a3e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if ((arg0[0x30] & 1)) goto label_0x28a400;
    r1 = hook_or_fn_0x28a6bc(arg1, arg1, arg2, arg3);
    r2 = (arg0[0x30][0x8][0x18])(arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be65, arg2, arg3);
    if (arg0[0x30] != 1) goto label_0x28a438;
    if (!r3) goto label_0x28a430;
    r4 = DYMsg(r3, @selector(stopped));
    if (!r4) goto label_0x28a438;
    r5 = hook_or_fn_0x28a704(arg1, 0, arg2, arg3);
    return arg1;

label_0x28a400: ;
label_0x28a430: ;
label_0x28a438: ;
    return (DYVal)DYVal();
}

// [0x28a448..0x28a4a0]
DYVal hook_or_fn_0x28a448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bb51, arg2, arg3);
    if (!r1) goto label_0x28a488;
    r2 = hook_or_fn_0x28888c(arg1, 0x88bb51, arg2, arg3);

label_0x28a488: ;
    return (v8[0x8][0x18])(arg1, arg2);
    return arg1;
}

// [0x28a4a0..0x28a554] // Refs: NSNumber, NSThread
DYVal hook_or_fn_0x28a4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x28a534;
    r2 = DYMsg(g_data_0x88e608, @selector(count));
    if (!r2) goto label_0x28a534;
    r3 = hook_or_fn_0x285f1c(arg1, @"uiHolder", arg2, arg3);
    r4 = hook_or_fn_0x2a1934(r3, @"uiHolder", arg2, arg3);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg2);
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), r5);
    r7 = hook_or_fn_0x28a618(r6, @"uiHolder", r5, arg3);

label_0x28a534: ;
    r8 = (v8[0x8][0x18])(arg1, arg2, arg3);
    return arg1;
}

// [0x28a554..0x28a5c8] // Refs: NSThread
DYVal hook_or_fn_0x28a554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x28a5b0;
    r2 = DYMsg(g_data_0x88e608, @selector(count));
    if (!r2) goto label_0x28a5b0;
    r3 = hook_or_fn_0x285f1c(arg1, @"itemKey", arg2, arg3);
    r4 = DYMsg(r3, @selector(isEqual:), arg2);
    if ((r4 & 1)) goto label_0x28a5b0;
    r5 = hook_or_fn_0x28a618(arg1, @"itemKey", arg2, arg3);

label_0x28a5b0: ;
    return (v8[0x8][0x18])(arg1, arg2);
    return arg1;
}

// [0x28a5c8..0x28a618] // Refs: NSThread
DYVal hook_or_fn_0x28a5c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x28a5fc;
    r2 = DYMsg(g_data_0x88e608, @selector(count));
    if (!r2) goto label_0x28a5fc;
    r3 = hook_or_fn_0x28a618(arg1, arg1, arg2, arg3);

label_0x28a5fc: ;
    return (v8[0x8][0x18])(arg1, arg2, arg3);
    return arg1;
}

// [0x28a618..0x28a6bc] // Refs: UIView
DYVal hook_or_fn_0x28a618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x285f1c(arg0, @"view", arg2, arg3);

label_0x28a658: ;
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x28a6ac;
    if (0 >= 5) goto label_0x28a6ac;
    r4 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bb51);
    if (!r4) goto label_0x28a690;
    r5 = hook_or_fn_0x28888c(r1, 0x88bb51);
    r6 = DYMsg(r1, @selector(superview));
    goto label_0x28a658;
    return arg0;

label_0x28a690: ;
label_0x28a6ac: ;
    return (DYVal)DYVal();
}

// [0x28a6bc..0x28a704]
DYVal hook_or_fn_0x28a6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be65, arg2, arg3);
    r2 = DYMsg(r1, @selector(stop));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be65, 0, 1);
    return arg0;
}

// [0x28a704..0x28a988] // Refs: DY778LAAudienceSheet, NSThread
DYVal hook_or_fn_0x28a704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x28a950;
    r2 = hook_or_fn_0x285110(r1, arg1, v30, arg3);
    if (!r2) goto label_0x28a950;
    r3 = hook_or_fn_0x285144(arg1, arg1, v30, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be65, v30, arg3);
    if (!r4) goto label_0x28a764;
    r5 = DYMsg(r4, @selector(stopped));
    if (!(r5 & 1)) goto label_0x28a8cc;

label_0x28a764: ;
    r6 = DYMsg(g_data_0x88e608, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x28a840;

label_0x28a790: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x28a7a0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x28a7a0: ;
    r9 = DYMsg(v8[0], @selector(stopped));
    if ((r9 & 1)) goto label_0x28a828;
    if (!r3) goto label_0x28a828;
    r10 = DYMsg(v8[0], @selector(sheet));
    if (!r10) goto label_0x28a828;
    r11 = DYMsg(v8[0], @selector(sheet));
    if (r11 == r3) goto label_0x28a910;
    r12 = DYMsg(v8[0], @selector(sheet));
    r13 = DYMsg(r12, @selector(isDescendantOfView:), r3);
    if ((r13 & 1)) goto label_0x28a90c;
    r14 = DYMsg(v8[0], @selector(sheet));
    r15 = DYMsg(r3, @selector(isDescendantOfView:), r14);
    if ((r15 & 1)) goto label_0x28a914;
    if ((0 + 1) < r7) goto label_0x28a794;
    r16 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r16) goto label_0x28a790;
    r17 = hook_or_fn_0x28a6bc(arg0, &local_0x20, &local_0x60);
    r18 = DYMsg(objc_getClass("DY778LAAudienceSheet"), @selector(new));
    r19 = DYMsg(r18, @selector(setFragment:), arg0);
    r20 = DYMsg(r18, @selector(setSheet:), r3);
    r21 = DYMsg(r18, @selector(setContainer:), g_data_0x88e000);
    r22 = hook_or_fn_0x285f1c(arg0, @"room", g_data_0x88e000, &local_0x60);
    r23 = hook_or_fn_0x2f7764(r22, @"room", g_data_0x88e000, &local_0x60);
    r24 = DYMsg(r18, @selector(setRoom:), r23);
    r25 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be65, r18, 1);
    r26 = DYMsg(r18, @selector(start));
    goto label_0x28a944;

label_0x28a8cc: ;
    r27 = DYMsg(r18, @selector(sheet));
    if (r27 == r3) goto label_0x28a968;
    if (!g_data_0x88e000) goto label_0x28a97c;
    r28 = DYMsg(r18, @selector(container));
    if (r28 != g_data_0x88e000) goto label_0x28a764;
    goto label_0x28a96c;

label_0x28a914: ;
    r29 = DYMsg(v8[0], @selector(sheet));
    r30 = DYMsg(r3, @selector(isDescendantOfView:), r29);
    if (!r30) goto label_0x28a93c;
    r31 = DYMsg(v8[0], @selector(setSheet:), r3);

label_0x28a944: ;
    if (stack_chk_guard != v8) goto label_0x28a984;
    return arg0;

label_0x28a96c: ;
    if (!r3) goto label_0x28a948;
    r32 = DYMsg(r29, @selector(setSheet:), r3);
    goto label_0x28a948;
    goto label_0x28a764;

label_0x28a984: ;

label_0x28a794: ;
label_0x28a828: ;
label_0x28a840: ;
label_0x28a90c: ;
label_0x28a910: ;
label_0x28a93c: ;
label_0x28a948: ;
label_0x28a950: ;
label_0x28a968: ;
label_0x28a97c: ;
    return (DYVal)DYVal();
}

// [0x28a988..0x28ac14] // Refs: NSArray, NSNull, NSString, NSThread
DYVal hook_or_fn_0x28a988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50, local_0xf;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x28abfc;
    r2 = hook_or_fn_0x285110(r1, v30, arg2, arg3);
    if (!r2) goto label_0x28abfc;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x28abf8;
    r5 = DYMsg(arg0, @selector(isBeingDismissed));
    if ((r5 & 1)) goto label_0x28abfc;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be65, arg2, arg3);
    if (!r6) goto label_0x28aa08;
    r7 = DYMsg(r6, @selector(stopped));
    if (!r7) goto label_0x28abf8;

label_0x28aa08: ;
    r8 = hook_or_fn_0x285f1c(arg0, @"config");
    r9 = hook_or_fn_0x285f1c(arg0, @"originURL");
    if (r9) goto label_0x28aa64;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x28aa64: ;
    *(v29 - 0x80) = r10;
    r11 = hook_or_fn_0x285f1c(r8, @"originURL");
    if (r11) goto label_0x28aa9c;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x28aa9c: ;
    *((v29 - 0x80) + 0x8) = r12;
    r13 = hook_or_fn_0x285f1c(r8, @"resolvedURL");
    if (r13) goto label_0x28aad8;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x28aad8: ;
    *((v29 - 0x80) + 0x10) = r14;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 3);
    if (r13) goto label_0x28ab00;
    if (r11) goto label_0x28ab0c;
    if (r9) goto label_0x28ab18;
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r16) goto label_0x28ab9c;

label_0x28ab38: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28ab48;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r18);
    if (!(r19 & 1)) goto label_0x28ab64;
    goto label_0x28ab78;
    r20 = hook_or_fn_0x285f1c((*DYVal(v8))[0], @"absoluteString");

label_0x28ab78: ;
    r21 = hook_or_fn_0x286560(r20);
    if ((r21 & 1)) goto label_0x28abe4;
    if ((0 + 1) < r16) goto label_0x28ab3c;
    r22 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r22) goto label_0x28ab38;
    r23 = DYMsg(arg0, @selector(viewIfLoaded));
    r24 = hook_or_fn_0x285284(r23, &local_0xf, &local_0x10, &local_0x50);
    if (0 != 1) goto label_0x28abf0;
    if (r24) goto label_0x28abe8;
    goto label_0x28abf0;
    r25 = hook_or_fn_0x28a704(arg0, arg0, &local_0x10, &local_0x50);
    if (stack_chk_guard != v8) goto label_0x28ac10;
    return arg0;

label_0x28ac10: ;

label_0x28ab00: ;
label_0x28ab0c: ;
label_0x28ab18: ;
label_0x28ab3c: ;
label_0x28ab48: ;
label_0x28ab64: ;
label_0x28ab9c: ;
label_0x28abe4: ;
label_0x28abe8: ;
label_0x28abf0: ;
label_0x28abf8: ;
label_0x28abfc: ;
    return (DYVal)DYVal();
}

// [0x28ac14..0x28ac18] // GlobalBlock struct @ 0x745220
DYVal __global_block_invoke_0x28ac14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2888d0(arg0, arg1, arg2, arg3);
}

// [0x291444..0x29159c] // Refs: NSMutableDictionary, NSNumber, NSString, arg0
DYVal hook_or_fn_0x291444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (g_data_0x88bb68) goto label_0x29147c;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88bb68 = r1;

label_0x29147c: ;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r3 = DYMsg(g_data_0x88bb68, @selector(objectForKeyedSubscript:), r2);
    if (!r3) goto label_0x2914c8;
    r4 = DYMsg(r3, @selector(unsignedIntegerValue));
    goto label_0x291580;
    r5 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, arg0), @selector(descriptor), r2);
    if (!(r5 & 1)) goto label_0x2914f8;
    r6 = DYMsg(DYCallSDK(NSClassFromString, arg0), @selector(descriptor));
    goto label_0x2914fc;

label_0x2914f8: ;

label_0x2914fc: ;
    r7 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(fieldWithName:));
    if (!(r7 & 1)) goto label_0x291524;
    r8 = DYMsg(0, @selector(fieldWithName:), arg1);
    goto label_0x291528;

label_0x291524: ;

label_0x291528: ;
    r9 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(number));
    if (!(r9 & 1)) goto label_0x29154c;
    r10 = DYMsg(0, @selector(number));
    if (DYCallSDK(NSClassFromString, arg0)) goto label_0x291554;
    goto label_0x291578;

label_0x29154c: ;
    if (!DYCallSDK(NSClassFromString, arg0)) goto label_0x291578;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), 0);
    r12 = DYMsg(g_data_0x88bb68, @selector(setObject:forKeyedSubscript:), r11, r2);
    return 0;

label_0x2914c8: ;
label_0x291554: ;
label_0x291578: ;
label_0x291580: ;
    return (DYVal)DYVal();
}

// [0x29159c..0x2915f0]
DYVal hook_or_fn_0x29159c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x291444(arg1, arg2, arg2, arg3);
    r2 = hook_or_fn_0x2a50d0(arg0, r1, arg2, arg3);
    r3 = hook_or_fn_0x2a1c1c(r2, r1, arg2, arg3);
    return r3;
}

// [0x2915f0..0x291620]
DYVal hook_or_fn_0x2915f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(UTF8String));
    r2 = DYCallSDK(strtoull, r1, 0, 10, arg3);
    return (((r2 - 1) < arg1) ? r2 : 0);
}

// [0x291620..0x2918e4] // Refs: NSDictionary, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x291620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(arg0, @selector(mutableCopy));
    if (!r1) goto label_0x29165c;
    goto label_0x291664;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r4 = DYMsg(r2, @selector(count));
    if (0 >= r4) goto label_0x291714;
    r5 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x29170c;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), 0);
    r9 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"id");
    r11 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r8, r10);

label_0x29170c: ;
    goto label_0x29167c;
    r12 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r12) goto label_0x2918b4;

label_0x29173c: ;

label_0x291740: ;
    if ((*DYVal(v8)) == v9) goto label_0x291750;
    r13 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x291750: ;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r15 = DYMsg(r3, @selector(objectForKeyedSubscript:), r14);
    if (!r15) goto label_0x2917a0;
    r16 = DYMsg(r15, @selector(unsignedIntegerValue));
    r17 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r16);
    goto label_0x2917d4;

label_0x2917a0: ;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), (v29 - 0x100), 2);
    r19 = DYMsg(r18, @selector(mutableCopy));
    r20 = DYMsg(@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r20) goto label_0x291838;

label_0x2917f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x291800;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"]);
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r23 = DYMsg(r19, @selector(setObject:forKeyedSubscript:), r22, (*DYVal(v8))[0]);
    if ((0 + 1) < r20) goto label_0x2917f4;
    r24 = DYMsg(@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r24) goto label_0x2917f0;

label_0x291838: ;
    if (!r15) goto label_0x291858;
    r25 = DYMsg(r15, @selector(unsignedIntegerValue));
    r26 = DYMsg(@selector(iconOnlyMode), @selector(setObject:atIndexedSubscript:), r19, r25);
    goto label_0x291888;
    r27 = DYMsg(@selector(iconOnlyMode), @selector(count));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r27);
    r29 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), r28, r14);
    r30 = DYMsg(@selector(iconOnlyMode), @selector(addObject:), r19);
    if ((0 + 1) < r12) goto label_0x291740;
    r31 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r31) goto label_0x29173c;

label_0x2918b4: ;
    if (stack_chk_guard != v8) goto label_0x2918e0;
    return @selector(iconOnlyMode);

label_0x2918e0: ;

label_0x29165c: ;
label_0x291664: ;
label_0x29167c: ;
label_0x291714: ;
label_0x2917d4: ;
label_0x2917f4: ;
label_0x291800: ;
label_0x291858: ;
label_0x291888: ;
    return (DYVal)DYVal();
}

// [0x2918e4..0x2919ac] // Refs: NSMutableOrderedSet, TKKSChatBackingState
DYVal hook_or_fn_0x2918e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r2 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x291974;

label_0x291918: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x291928;
    r3 = DYCallSDK(objc_enumerationMutation, arg1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(unsignedIntegerValue));
    r5 = hook_or_fn_0x2a50d0(arg0, r4);
    r6 = hook_or_fn_0x2a1c1c(r5, r4);
    if (!r6) goto label_0x29195c;
    r7 = DYMsg(r1, @selector(addObject:), r6);
    if ((0 + 1) < r2) goto label_0x29191c;
    r8 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x291918;
    r9 = DYMsg(r1, @selector(array));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2919a8;
    return r9;

label_0x2919a8: ;

label_0x29191c: ;
label_0x291928: ;
label_0x29195c: ;
label_0x291974: ;
    return (DYVal)DYVal();
}

// [0x2919ac..0x291cf4] // Refs: NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x2919ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"members");
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r3) goto label_0x291a60;

label_0x291a14: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x291a24;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x291a24: ;
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v8[0], r5);
    if ((0 + 1) < r3) goto label_0x291a18;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r7) goto label_0x291a14;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"members");
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r11) goto label_0x291c64;

label_0x291ab4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x291ac4;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x291ac4: ;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r14 = DYMsg(r1, @selector(objectForKeyedSubscript:), r13);
    r15 = DYMsg(v8[0], @selector(mutableCopy));
    r16 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"name");
    r17 = DYMsg(r16, @selector(length));
    if (r17) goto label_0x291b50;
    r18 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"name");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x291b54;
    r20 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"name");
    r21 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r20, @"name");

label_0x291b54: ;
    r22 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r23 = DYMsg(r22, @selector(count));
    if (r23) goto label_0x291bbc;
    r24 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r25 = DYMsg(r24, @selector(count));
    if (!r25) goto label_0x291bc0;
    r26 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r27 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r26, @"avatarURLs");
    r28 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"contribution");
    r29 = hook_or_fn_0x2a1ab4(r28, @"contribution", @"avatarURLs");
    r30 = DYMsg(r29, @selector(length));
    if (r30) goto label_0x291c18;
    r31 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"contribution");
    r32 = hook_or_fn_0x2a1ab4(r31, @"contribution", @"avatarURLs");
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x291c38;
    r34 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r32, @"contribution");
    r35 = DYMsg(r9, @selector(addObject:), r32);

label_0x291c38: ;
    r36 = DYMsg(r8, @selector(addObject:), r15);
    if ((0 + 1) < r11) goto label_0x291ab8;
    r37 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r37) goto label_0x291ab4;
    r38 = DYMsg(arg0, @selector(mutableCopy));
    r39 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), r8, @"members");
    r40 = DYMsg(r9, @selector(count));
    if (!r40) goto label_0x291cac;
    r41 = hook_or_fn_0x2a6864(r9, r8, @"members");
    goto label_0x291cb4;

label_0x291cac: ;

label_0x291cb4: ;
    r42 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @"", @"visibleSum");
    if (!r40) goto label_0x291cc8;
    if (stack_chk_guard != v8) goto label_0x291cf0;
    return r38;

label_0x291cf0: ;

label_0x291a18: ;
label_0x291a60: ;
label_0x291ab8: ;
label_0x291b50: ;
label_0x291bbc: ;
label_0x291bc0: ;
label_0x291c18: ;
label_0x291c64: ;
label_0x291cc8: ;
    return (DYVal)DYVal();
}

// [0x291cf4..0x291e54] // Refs: NSDictionary, NSMutableArray
DYVal hook_or_fn_0x291cf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50, local_0x68, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (!r2) goto label_0x291db4;

label_0x291d3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x291d4c;
    r3 = DYCallSDK(objc_enumerationMutation, arg1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"contribution");
    r5 = hook_or_fn_0x2a1ab4(r4, @"contribution");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x291d9c;
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"contribution");
    r8 = DYMsg(r1, @selector(addObject:), r7);
    if ((0 + 1) < r2) goto label_0x291d40;
    r9 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (r9) goto label_0x291d3c;
    r10 = DYMsg(r1, @selector(count));
    if (!r10) goto label_0x291e04;
    r11 = hook_or_fn_0x2a6864(r1, &local_0x10, &local_0x80);
    goto label_0x291e0c;

label_0x291e04: ;

label_0x291e0c: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x50, 3);
    if (!r10) goto label_0x291e30;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x291e50;
    return r12;

label_0x291e50: ;

label_0x291d40: ;
label_0x291d4c: ;
label_0x291d9c: ;
label_0x291db4: ;
label_0x291e30: ;
    return (DYVal)DYVal();
}

// [0x291e54..0x291f00]
DYVal hook_or_fn_0x291e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x291444(arg1, arg2, arg2, arg3);
    r2 = hook_or_fn_0x2a5074(arg0, r1, arg2, arg3);
    r3 = hook_or_fn_0x2a1c1c(r2, r1, arg2, arg3);
    r4 = hook_or_fn_0x29159c(arg0, arg1, arg3, arg3);
    if (!r3) goto label_0x291ed8;
    if (!r4) goto label_0x291ed8;
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if (!r5) goto label_0x291ee4;

label_0x291ed8: ;
    goto label_0x291ee8;

label_0x291ee4: ;
    return 0;

label_0x291ee8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LABattle

@implementation DY778LABattle

// [0x28ac18..0x28ac5c]
- (BOOL)finished {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(battle));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x28ac48;
    r3 = DYMsg(self, @selector(active));
    goto label_0x28ac4c;

label_0x28ac48: ;
    return 0;

label_0x28ac4c: ;
    return (BOOL)DYVal();
}

// [0x28ac5c..0x28adec]
- (void)retireBattle:(id)retireBattle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(retireBattle, @selector(length));
    if (!r1) goto label_0x28add4;
    r2 = DYMsg(self, @selector(retired));
    if (r2) goto label_0x28aca4;
    r3 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r4 = DYMsg(self, @selector(setRetired:), r3);

label_0x28aca4: ;
    r5 = DYMsg(self, @selector(retired));
    r6 = DYMsg(r5, @selector(addObject:), retireBattle);
    r7 = DYMsg(self, @selector(hasBattleReference:), retireBattle);
    if (!r7) goto label_0x28ad98;
    r8 = DYMsg(self, @selector(retired));
    r9 = DYMsg(self, @selector(battle));
    r10 = DYMsg(r8, @selector(addObject:), r9);
    r11 = DYMsg(self, @selector(boundBattle));
    if (!r11) goto label_0x28ad38;
    r12 = DYMsg(self, @selector(retired));
    r13 = DYMsg(self, @selector(boundBattle));
    r14 = DYMsg(r12, @selector(addObject:), r13);
    r15 = DYMsg(self, @selector(battleRooms));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r16) goto label_0x28ad94;

label_0x28ad54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28ad64;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg(self, @selector(retired));
    r19 = DYMsg(r18, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r16) goto label_0x28ad58;
    r20 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r20) goto label_0x28ad54;

label_0x28ad98: ;
    r21 = DYMsg(self, @selector(retired));
    r22 = DYMsg(r21, @selector(count));
    if (r22 < 33) goto label_0x28add4;
    r23 = DYMsg(self, @selector(retired));
    r24 = DYMsg(r23, @selector(removeObjectAtIndex:), 0);
    goto label_0x28ad94;
    if (stack_chk_guard != v8) goto label_0x28ade8;
    return;

label_0x28ade8: ;

label_0x28ad38: ;
label_0x28ad58: ;
label_0x28ad64: ;
label_0x28ad94: ;
label_0x28add4: ;
    return;
}

// [0x28adec..0x28ae54]
- (void)cacheFinalSnapshot {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(teams));
    r2 = DYMsg(self, @selector(setPendingFinalTeams:), r1);
    r3 = DYMsg(self, @selector(seats));
    r4 = DYMsg(self, @selector(setPendingFinalSeats:), r3);
    r5 = DYMsg(self, @selector(profiles));
    r6 = DYMsg(self, @selector(setPendingFinalProfiles:), r5);
    return;
}

// [0x28ae54..0x28ae80]
- (void)clearFinalSnapshot {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(setPendingFinalTeams:), 0);
    r2 = DYMsg(self, @selector(setPendingFinalSeats:), 0);
    DYMsg(self, @selector(setPendingFinalProfiles:), 0);
    return;
}

// [0x28ae80..0x28b00c]
- (BOOL)endBattle:(id)endBattle clock:(NSUInteger)clock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    r1 = DYMsg(endBattle, @selector(length));
    if (!r1) goto label_0x28aee4;
    r2 = DYMsg(self, @selector(retired));
    r3 = DYMsg(r2, @selector(containsObject:), endBattle);
    if ((r3 & 1)) goto label_0x28aee0;
    r4 = DYMsg(self, @selector(stateTime));
    if (clock < r4) goto label_0x28aee0;
    r5 = DYMsg(self, @selector(armyTime));
    if (clock >= r5) goto label_0x28aef8;

label_0x28aee4: ;
    return 0;

label_0x28aef8: ;
    r6 = DYMsg(0, @selector(seatTime));
    if (clock < r6) goto label_0x28aee4;
    r7 = DYMsg(0, @selector(hasBattleReference:), endBattle);
    if (!r7) goto label_0x28af24;
    r8 = DYMsg(0, @selector(cacheFinalSnapshot));
    goto label_0x28af2c;

label_0x28af24: ;
    r9 = DYMsg(0, @selector(clearFinalSnapshot));

label_0x28af2c: ;
    r10 = DYMsg(0, @selector(battle));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x28af6c;
    r12 = DYMsg(0, @selector(hasBattleReference:), endBattle);
    if ((r12 & 1)) goto label_0x28af70;
    r13 = DYMsg(0, @selector(battle));
    r14 = DYMsg(0, @selector(retireBattle:), r13);
    r15 = DYMsg(0, @selector(retireBattle:), endBattle);
    r16 = DYMsg(0, @selector(setBattle:), endBattle);
    r17 = DYMsg(0, @selector(setActive:), 0);
    r18 = DYMsg(0, @selector(setProvisional:), 0);
    r19 = DYMsg(0, @selector(setTeams:), 0);
    r20 = DYMsg(0, @selector(setSeats:), 0);
    r21 = DYMsg(0, @selector(setTeamScores:), 0);
    r22 = DYMsg(0, @selector(setSettled:), 0);
    r23 = DYMsg(0, @selector(setProfiles:), 0);
    r24 = DYMsg(0, @selector(setUpdated:), 0);
    r25 = DYMsg(0, @selector(setUnboundTeams:), 0);
    r26 = DYMsg(0, @selector(setUnboundTime:), 0);
    r27 = DYMsg(0, @selector(setStateTime:), clock);
    r28 = DYMsg(0, @selector(setArmyTime:), 0);
    r29 = DYMsg(0, @selector(setOpenedTime:), clock);
    r30 = DYMsg(0, @selector(setNextBattle:), 0);
    r31 = DYMsg(0, @selector(setNextProfiles:), 0);
    r32 = DYMsg(0, @selector(setStatus:), @"当前没有可确认的进行中 PK");
    goto label_0x28aee8;

label_0x28aee0: ;
label_0x28aee8: ;
label_0x28af6c: ;
label_0x28af70: ;
    return (BOOL)DYVal();
}

// [0x28b00c..0x28b2f8]
- (id)contributionIndexForAnchor:(id)contributionIndexForAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x2a1c1c(contributionIndexForAnchor, v30, contributionIndexForAnchor);
    if (!r1) goto label_0x28b2d0;
    r2 = DYMsg(self, @selector(battle));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x28b068;
    r4 = DYMsg(self, @selector(active));
    if (!(r4 & 1)) goto label_0x28b074;
    goto label_0x28b088;
    goto label_0x28b2d0;

label_0x28b074: ;
    r5 = DYMsg(self, @selector(settled));
    if (!(r5 & 1)) goto label_0x28b2d0;
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r7 = DYMsg(self, @selector(teams));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r8) goto label_0x28b2c8;

label_0x28b0cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28b0e0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x28b0e0: ;
    r10 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r11 = DYMsg(r10, @selector(isEqual:), contributionIndexForAnchor);
    if (!r11) goto label_0x28b2b0;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r13) goto label_0x28b2a0;

label_0x28b138: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28b148;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x28b148: ;
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r16 = hook_or_fn_0x2a1c1c(r15, @"uid");
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r18 = hook_or_fn_0x2a1ab4(r17, @"contribution");
    if (!r16) goto label_0x28b280;
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x28b280;
    r20 = DYMsg(v8[0], @selector(mutableCopy));
    r21 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r16, @"uid");
    r22 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r18, @"score");
    r23 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), @"pk_contribution", @"source");
    r24 = DYMsg(self, @selector(settled));
    r25 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), ((r24 != 0) ? DYVal(@"PK结算" ) : DYVal(@"本场PK")), @"sourceLabel");
    r26 = DYMsg(self, @selector(battle));
    r27 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r26, @"battle");
    r28 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), contributionIndexForAnchor, @"anchor");
    r29 = DYMsg(self, @selector(finished));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r29);
    r31 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r30, @"finished");
    r32 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r20, r16);
    if ((0 + 1) < r13) goto label_0x28b13c;
    r33 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r33) goto label_0x28b138;
    if ((0 + 1) < (*DYVal(v8))) goto label_0x28b0d4;
    r34 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r34) goto label_0x28b0cc;
    goto label_0x28b2d8;
    if (stack_chk_guard != NSDictionary0__struct) goto label_0x28b2f4;
    return NSDictionary0__struct;

label_0x28b2f4: ;

label_0x28b068: ;
label_0x28b088: ;
label_0x28b0d4: ;
label_0x28b13c: ;
label_0x28b280: ;
label_0x28b2a0: ;
label_0x28b2b0: ;
label_0x28b2c8: ;
label_0x28b2d0: ;
label_0x28b2d8: ;
    return (id)DYVal();
}

// [0x28b2f8..0x28b370]
- (BOOL)hasBattleReference:(id)hasBattleReference {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(hasBattleReference, @selector(length));
    if (!r1) goto label_0x28b338;
    r2 = DYMsg(self, @selector(battle));
    r3 = DYMsg(hasBattleReference, @selector(isEqual:), r2);
    if (!(r3 & 1)) goto label_0x28b340;
    goto label_0x28b35c;

label_0x28b338: ;
    goto label_0x28b360;

label_0x28b340: ;
    r4 = DYMsg(0, @selector(battleRooms));
    r5 = DYMsg(r4, @selector(containsObject:), hasBattleReference);
    return r5;

label_0x28b35c: ;
label_0x28b360: ;
    return (BOOL)DYVal();
}

// [0x28b370..0x28b42c]
- (void)recordBattleReferences:(id)recordBattleReferences {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(battleRooms));
    if (r1) goto label_0x28b3b0;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r3 = DYMsg(self, @selector(setBattleRooms:), r2);
    r4 = DYMsg(recordBattleReferences, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x28b410;

label_0x28b3c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28b3d4;
    r5 = DYCallSDK(objc_enumerationMutation, recordBattleReferences);
    r6 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r6) goto label_0x28b3fc;
    r7 = DYMsg(self, @selector(battleRooms));
    r8 = DYMsg(r7, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x28b3c8;
    r9 = DYMsg(recordBattleReferences, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x28b3c4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x28b428;
    return;

label_0x28b428: ;

label_0x28b3b0: ;
label_0x28b3c8: ;
label_0x28b3d4: ;
label_0x28b3fc: ;
label_0x28b410: ;
    return;
}

// [0x28b42c..0x28b6fc]
- (BOOL)canAssociateBattle:(id)canAssociateBattle channel:(id)channel start:(NSUInteger)start owners:(id)owners {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(canAssociateBattle, @selector(length));
    if (!r1) goto label_0x28b488;
    r2 = DYMsg(self, @selector(retired));
    r3 = DYMsg(r2, @selector(containsObject:), canAssociateBattle);
    if (!(r3 & 1)) goto label_0x28b490;

label_0x28b488: ;
    goto label_0x28b4bc;

label_0x28b490: ;
    r4 = DYMsg(self, @selector(battle));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x28b4b8;
    r6 = DYMsg(self, @selector(hasBattleReference:), canAssociateBattle);
    if (!(r6 & 1)) goto label_0x28b4e0;

label_0x28b4b8: ;
    if (stack_chk_guard != v8) goto label_0x28b6f8;
    return 1;

label_0x28b4e0: ;
    r7 = DYMsg(self, @selector(boundBattle));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x28b500;
    goto label_0x28b488;
    r9 = DYMsg(self, @selector(active));
    if (!(r9 & 1)) goto label_0x28b488;
    if (!start) goto label_0x28b524;
    r10 = DYMsg(self, @selector(battleStartTime));
    if (!r10) goto label_0x28b524;
    r11 = DYMsg(self, @selector(battleStartTime));
    if (start != r11) goto label_0x28b488;
    r12 = DYMsg(channel, @selector(length));
    if (!r12) goto label_0x28b544;
    r13 = DYMsg(self, @selector(hasBattleReference:), channel);
    if (!start) goto label_0x28b4bc;
    if ((r13 & 1)) goto label_0x28b4bc;
    goto label_0x28b548;

label_0x28b544: ;
    if (!start) goto label_0x28b488;
    r14 = DYMsg(self, @selector(battleStartTime));
    if (!r14) goto label_0x28b488;
    r15 = DYMsg(self, @selector(battleStartTime));
    if (start != r15) goto label_0x28b488;
    r16 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r17 = DYMsg(self, @selector(seats));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r18) goto label_0x28b608;

label_0x28b59c: ;

label_0x28b5a0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28b5b0;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x28b5b0: ;
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x28b5f0;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r23 = DYMsg(r16, @selector(addObject:), r22);
    if ((0 + 1) < r18) goto label_0x28b5a0;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r24) goto label_0x28b59c;
    r25 = DYMsg(self, @selector(profiles));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r26) goto label_0x28b66c;

label_0x28b638: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28b648;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x28b648: ;
    r28 = DYMsg(r16, @selector(addObject:), v8[0]);
    if ((0 + 1) < r26) goto label_0x28b63c;
    r29 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r29) goto label_0x28b638;
    r30 = DYMsg(r16, @selector(count));
    if (!r30) goto label_0x28b6d8;
    r31 = DYMsg(v8[0], @selector(count));
    if (!r31) goto label_0x28b6ec;
    r32 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r32) goto label_0x28b6d0;

label_0x28b69c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28b6ac;
    r33 = DYCallSDK(objc_enumerationMutation, v8[0]);
    r34 = DYMsg(r16, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r34) goto label_0x28b6e0;
    if ((0 + 1) < r32) goto label_0x28b6a0;
    r35 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r35) goto label_0x28b69c;

label_0x28b6d0: ;
    goto label_0x28b6e4;

label_0x28b6d8: ;
    goto label_0x28b6f0;

label_0x28b6e0: ;
    goto label_0x28b6f0;

label_0x28b6ec: ;
    goto label_0x28b4bc;

label_0x28b6f8: ;

label_0x28b4bc: ;
label_0x28b500: ;
label_0x28b524: ;
label_0x28b548: ;
label_0x28b5f0: ;
label_0x28b608: ;
label_0x28b63c: ;
label_0x28b66c: ;
label_0x28b6a0: ;
label_0x28b6ac: ;
label_0x28b6e4: ;
label_0x28b6f0: ;
    return (BOOL)DYVal();
}

// [0x28b6fc..0x28b7c4]
- (void)recordBoundBattle:(id)recordBoundBattle channel:(id)channel start:(NSUInteger)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal stack_chk_guard, v0, v2, v3;
    r1 = DYMsg(self, @selector(setBoundBattle:), recordBoundBattle);
    r2 = DYMsg(channel, @selector(length));
    if (!r2) goto label_0x28b74c;
    goto label_0x28b75c;

label_0x28b74c: ;

label_0x28b75c: ;
    r3 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, v3);
    r4 = DYMsg(self, @selector(recordBattleReferences:), r3);
    if (!start) goto label_0x28b7ac;
    r5 = DYMsg(self, @selector(battleStartTime));
    if (r5) goto label_0x28b7ac;
    r6 = DYMsg(self, @selector(setBattleStartTime:), start);
    r7 = DYMsg(self, @selector(openedTime));
    if (!r7) goto label_0x28b7a4;
    r8 = DYMsg(self, @selector(openedTime));
    r9 = DYMsg(self, @selector(setOpenedTime:), ((r8 < start) ? DYVal(r8 ) : DYVal(start)));
    if (stack_chk_guard != stack_chk_guard) goto label_0x28b7c0;
    return;

label_0x28b7c0: ;

label_0x28b7a4: ;
label_0x28b7ac: ;
    return;
}

// [0x28b7c4..0x28bc04]
- (BOOL)consumeWebSeats:(id)consumeWebSeats clock:(NSUInteger)clock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(seats));
    r2 = hook_or_fn_0x29216c(consumeWebSeats, 0, r1, clock);
    r3 = hook_or_fn_0x2918e4(consumeWebSeats, @[@(0x8018a0), @(9007199261256542), @(0x8018d0)], r1, clock);
    r4 = DYMsg(r2, @selector(count));
    if (!r4) goto label_0x28b86c;
    r5 = DYMsg(r3, @selector(count));
    if (!r5) goto label_0x28b86c;
    r6 = DYMsg(self, @selector(stateTime));
    if (clock < r6) goto label_0x28b86c;
    r7 = DYMsg(self, @selector(armyTime));
    if (clock < r7) goto label_0x28b86c;
    r8 = DYMsg(self, @selector(seatTime));
    if (clock >= r8) goto label_0x28b894;

label_0x28b86c: ;
    if (stack_chk_guard != v8) goto label_0x28bc00;
    return 0;

label_0x28b894: ;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r9) goto label_0x28b934;

label_0x28b8b8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28b8cc;
    r10 = DYCallSDK(objc_enumerationMutation, r3);

label_0x28b8cc: ;
    r11 = DYMsg(0, @selector(retired));
    r12 = DYMsg(r11, @selector(containsObject:), v8[0]);
    if ((r12 & 1)) goto label_0x28b920;
    r13 = DYMsg(0, @selector(hasBattleReference:), v8[0]);
    if ((0 + 1) < r9) goto label_0x28b8c0;
    r14 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r14) goto label_0x28b8b8;
    goto label_0x28b938;

label_0x28b920: ;
    goto label_0x28b870;

label_0x28b934: ;
    r15 = DYMsg(0, @selector(battle));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x28b980;
    if ((0 & 1)) goto label_0x28b980;
    r17 = DYMsg(0, @selector(battleRooms));
    r18 = DYMsg(r17, @selector(count));
    if (r18) goto label_0x28b86c;
    goto label_0x28b988;
    r19 = DYMsg(0, @selector(finished));
    if ((r19 & 1)) goto label_0x28b86c;
    r20 = DYMsg(0, @selector(battle));
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x28bb58;
    r22 = DYMsg(r3, @selector(count));
    if (r22 != 1) goto label_0x28bab8;
    r23 = DYMsg(0, @selector(seats));
    r24 = DYMsg(r23, @selector(count));
    if (!r24) goto label_0x28bab8;
    r25 = DYMsg(r3, @selector(mutableCopy));
    r26 = DYMsg(r3, @selector(firstObject));
    r27 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"uid");
    r28 = DYMsg(0, @selector(seats));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r29) goto label_0x28baa4;

label_0x28ba3c: ;

label_0x28ba40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28ba54;
    r30 = DYCallSDK(objc_enumerationMutation, r28);
    r31 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r32 = DYMsg(r31, @selector(isEqual:), r27);
    if ((r32 & 1)) goto label_0x28ba80;
    r33 = DYMsg(r25, @selector(addObject:), (*DYVal(v8))[0]);
    r34 = DYMsg(r25, @selector(count));
    if (r34 == 16) goto label_0x28baa4;
    if ((0 + 1) < r29) goto label_0x28ba40;
    r35 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r35) goto label_0x28ba3c;
    goto label_0x28babc;

label_0x28bab8: ;
    r36 = DYMsg(0, @selector(recordBattleReferences:), r3);
    r37 = DYMsg(0, @selector(setSeats:), r3);
    r38 = hook_or_fn_0x291f00(r3, r3);
    r39 = DYMsg(0, @selector(setTeamScores:), r38);
    r40 = DYMsg(0, @selector(setSeatTime:), r25);
    r41 = DYMsg(0, @selector(teams));
    r42 = hook_or_fn_0x291620(r41, r3, r25);
    r43 = DYMsg(0, @selector(setTeams:), r42);
    r44 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r45 = DYMsg(0, @selector(setUpdated:), r44);
    r46 = DYMsg(0, @selector(setStatus:), @"正在接收本场 PK 精确分值与贡献");
    goto label_0x28b870;

label_0x28bb58: ;
    r47 = DYMsg(r3, @selector(firstObject));
    r48 = DYMsg(1, @selector(setBattle:), r47);
    r49 = DYMsg(1, @selector(setActive:), 1);
    r50 = DYMsg(1, @selector(setProvisional:), 0);
    r51 = DYMsg(1, @selector(setOpenedTime:), r42);
    r52 = DYMsg(1, @selector(unboundTeams));
    r53 = DYMsg(r52, @selector(count));
    if (!r53) goto label_0x28bbf8;
    r54 = DYMsg(1, @selector(unboundTime));
    if (r54 < r42) goto label_0x28b9b0;
    r55 = DYMsg(1, @selector(unboundTeams));
    r56 = DYMsg(1, @selector(setTeams:), r55);
    r57 = DYMsg(1, @selector(unboundTime));
    r58 = DYMsg(1, @selector(setArmyTime:), r57);
    r59 = DYMsg(1, @selector(setUnboundTeams:), 0);
    r60 = DYMsg(1, @selector(setUnboundTime:), 0);
    goto label_0x28b9b0;
    goto label_0x28b9b0;

label_0x28bc00: ;

label_0x28b870: ;
label_0x28b8c0: ;
label_0x28b938: ;
label_0x28b980: ;
label_0x28b988: ;
label_0x28b9b0: ;
label_0x28ba54: ;
label_0x28ba80: ;
label_0x28baa4: ;
label_0x28babc: ;
label_0x28bbf8: ;
    return (BOOL)DYVal();
}

// [0x28bc04..0x28c708]
- (BOOL)consumeWebFinish:(id)consumeWebFinish clock:(NSUInteger)clock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x290, local_0x310, local_0x348, local_0x380, local_0x400, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = hook_or_fn_0x2a4ffc(consumeWebFinish, 2, consumeWebFinish, clock);
    r2 = hook_or_fn_0x2a4d9c(r1, 2, consumeWebFinish, clock);
    r3 = hook_or_fn_0x2a50d0(r2, 2, consumeWebFinish, clock);
    r4 = hook_or_fn_0x2a1c1c(r3, 2, consumeWebFinish, clock);
    r5 = hook_or_fn_0x2918e4(r2, @[@(9007199261256542), @(0x801900), @(9007199261256542)], consumeWebFinish, clock);
    r6 = DYMsg(self, @selector(hasBattleReference:), r4);
    r7 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x290, 16);
    if (!r7) goto label_0x28bd04;

label_0x28bcc4: ;

label_0x28bcc8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x28bcd8;
    r8 = DYCallSDK(objc_enumerationMutation, r5);

label_0x28bcd8: ;
    r9 = DYMsg(self, @selector(hasBattleReference:), v8[0]);
    if ((0 + 1) < r7) goto label_0x28bcc8;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x290, 16);
    if (r10) goto label_0x28bcc4;
    if (!r4) goto label_0x28bd74;
    r11 = DYMsg(self, @selector(battle));
    r12 = DYMsg(r11, @selector(length));
    if (!((r12 == 0) & 1)) goto label_0x28bd54;
    r13 = DYMsg(self, @selector(stateTime));
    if (clock < r13) goto label_0x28bd54;
    r14 = DYMsg(self, @selector(armyTime));
    if (clock >= r14) goto label_0x28bd60;

label_0x28bd54: ;
    goto label_0x28bd78;

label_0x28bd60: ;
    r15 = DYMsg(self, @selector(seatTime));
    if (clock >= r15) goto label_0x28bda0;

label_0x28bd74: ;
    if (stack_chk_guard != v8) goto label_0x28c704;
    return 0;

label_0x28bda0: ;
    r16 = DYMsg(self, @selector(battle));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x28bdc0;
    goto label_0x28bdf0;

label_0x28bdc0: ;
    r18 = DYMsg(self, @selector(retired));
    r19 = DYMsg(r18, @selector(containsObject:), r4);
    if ((r19 & 1)) goto label_0x28bd74;

label_0x28bdf0: ;
    r20 = DYMsg(self, @selector(settled));
    r21 = DYMsg(self, @selector(teams));
    r22 = DYMsg(self, @selector(seats));
    r23 = DYMsg(self, @selector(teams));
    if (!r23) goto label_0x28be44;
    goto label_0x28be58;

label_0x28be44: ;
    r24 = DYMsg(self, @selector(pendingFinalTeams));
    r25 = DYMsg(self, @selector(seats));
    if (!r25) goto label_0x28be8c;
    goto label_0x28bea0;

label_0x28be8c: ;
    r26 = DYMsg(self, @selector(pendingFinalSeats));
    r27 = hook_or_fn_0x29216c(consumeWebFinish, 1, r26);
    r28 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r29 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xe0), 16);
    if (!r29) goto label_0x28bf6c;

label_0x28bef8: ;

label_0x28befc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28bf0c;
    r30 = DYCallSDK(objc_enumerationMutation, r24);

label_0x28bf0c: ;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x28bf50;
    r33 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r34 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), v8[0], r33);
    if ((0 + 1) < r29) goto label_0x28befc;
    r35 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xe0), 16);
    if (r35) goto label_0x28bef8;
    r36 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r37 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r38 = DYMsg(consumeWebFinish, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r39 = hook_or_fn_0x2a1970(r38, @(9007199261256542), (v29 - 0xe0));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x400, 16);
    if (!r40) goto label_0x28c358;

label_0x28bfe8: ;

label_0x28bff0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28c000;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x28c000: ;
    r42 = hook_or_fn_0x2a4d9c(v8[0]);
    r43 = hook_or_fn_0x2a50d0(r42, 1);
    r44 = hook_or_fn_0x2a1c1c(r43, 1);
    if (!r44) goto label_0x28c324;
    r45 = DYMsg(r37, @selector(containsObject:), r44);
    if ((r45 & 1)) goto label_0x28c324;
    r46 = DYMsg(r37, @selector(addObject:), r44);
    r47 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r48 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r49 = DYMsg(r42, @selector(objectForKeyedSubscript:), 0x801930);
    r50 = hook_or_fn_0x2a1970(r49, 1, 0x801930);
    r51 = DYMsg(r50, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x380, 16);
    if (!r51) goto label_0x28c2a0;

label_0x28c0b4: ;

label_0x28c0b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28c0c8;
    r52 = DYCallSDK(objc_enumerationMutation, r50);

label_0x28c0c8: ;
    r53 = hook_or_fn_0x2a4d9c(v8[0]);
    r54 = hook_or_fn_0x292890(r53, 1, 5);
    r55 = DYMsg(r53, @selector(objectForKeyedSubscript:), 0x801960);
    if (!r55) goto label_0x28c124;
    r56 = hook_or_fn_0x2a517c(r53, 4, 0x801960);
    goto label_0x28c12c;

label_0x28c124: ;
    if (!r54) goto label_0x28c260;
    r57 = DYMsg(@"0", @selector(length));
    if (!r57) goto label_0x28c260;
    r58 = DYMsg(r48, @selector(containsObject:), r54);
    if ((r58 & 1)) goto label_0x28c260;
    r59 = DYMsg(r48, @selector(addObject:), r54);
    r60 = hook_or_fn_0x2a50d0(r53, 2, r54);
    r61 = hook_or_fn_0x2a4ffc(r53, 3, r54);
    r62 = hook_or_fn_0x2a6308(r61, 3, r54);
    r63 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x348, &local_0x310, 7);
    r64 = DYMsg(r47, @selector(addObject:), r63);
    r65 = DYMsg(r47, @selector(count));
    if (r65 >= 0xc8) goto label_0x28c294;
    if ((0 + 1) < r51) goto label_0x28c0b8;
    r66 = DYMsg(r50, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x380, 16);
    if (r66) goto label_0x28c0b4;
    goto label_0x28c2a0;
    r67 = DYMsg(r47, @selector(count));
    if (!r67) goto label_0x28c304;
    r68 = hook_or_fn_0x291cf4(r44, r47, &local_0x150, &local_0x380);
    r69 = DYMsg(r50, @selector(objectForKeyedSubscript:), r44);
    r70 = hook_or_fn_0x2919ac(r68, r69, r44, &local_0x380);
    r71 = DYMsg(r36, @selector(addObject:), r70);
    r72 = DYMsg(r36, @selector(count));
    if (r72 >= 16) goto label_0x28c350;
    if ((0 + 1) < r70) goto label_0x28bff0;
    r73 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x400, 16);
    if (r73) goto label_0x28bfe8;
    goto label_0x28c358;
    r74 = DYMsg(r27, @selector(count));
    if (r74) goto label_0x28c37c;
    r75 = DYMsg(r36, @selector(count));
    if (!r75) goto label_0x28c468;

label_0x28c37c: ;
    r76 = DYMsg(self, @selector(battle));
    r77 = DYMsg(r76, @selector(length));
    if (r77) goto label_0x28c3a8;
    r78 = DYMsg(self, @selector(setBattle:), r4);

label_0x28c3a8: ;
    r79 = DYMsg(@selector(iconOnlyMode), @selector(arrayByAddingObject:), r4);
    r80 = DYMsg(self, @selector(recordBattleReferences:), r79);
    r81 = DYMsg(r27, @selector(count));
    if (!r81) goto label_0x28c3f8;
    r82 = DYMsg(self, @selector(setSeats:), r27);
    r83 = hook_or_fn_0x291f00(r27, r27);
    r84 = DYMsg(self, @selector(setTeamScores:), r83);
    r85 = DYMsg(r36, @selector(count));
    if (!r85) goto label_0x28c430;
    if (!r20) goto label_0x28c458;
    r86 = DYMsg(self, @selector(teams));
    r87 = DYMsg(r86, @selector(mutableCopy));
    if (!r87) goto label_0x28c474;
    goto label_0x28c47c;

label_0x28c430: ;
    r88 = DYMsg(self, @selector(teams));
    r89 = DYMsg(r88, @selector(count));
    if (r89) goto label_0x28c584;
    goto label_0x28c460;

label_0x28c458: ;

label_0x28c460: ;
    r90 = DYMsg(v0, @selector(setTeams:), v2);
    goto label_0x28c584;

label_0x28c468: ;
    goto label_0x28c6ec;
    r91 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x28c47c: ;
    r92 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x210, 16);
    if (!r92) goto label_0x28c570;

label_0x28c4b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28c4c8;
    r93 = DYCallSDK(objc_enumerationMutation, r36);

label_0x28c4c8: ;
    r94 = DYMsg(r91, @selector(count));
    if (0 >= r94) goto label_0x28c53c;
    r95 = DYMsg(r91, @selector(objectAtIndexedSubscript:), 0);
    r96 = DYMsg(r95, @selector(objectForKeyedSubscript:), @"id");
    r97 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r98 = DYMsg(r96, @selector(isEqual:), r97);
    if ((r98 & 1)) goto label_0x28c534;
    goto label_0x28c4d4;
    if ((0 + 1) != 9223372036854775807) goto label_0x28c544;
    r99 = DYMsg(r91, @selector(addObject:), v8[0]);
    goto label_0x28c54c;
    r100 = DYMsg(r91, @selector(setObject:atIndexedSubscript:), v8[0], (0 + 1));

label_0x28c54c: ;
    if ((0 + 1) < r92) goto label_0x28c4b4;
    r101 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x210, 16);
    if (r101) goto label_0x28c4b0;
    r102 = DYMsg(self, @selector(setTeams:), r91);

label_0x28c584: ;
    r103 = DYMsg(self, @selector(profiles));
    r104 = DYMsg(r103, @selector(count));
    if (r104) goto label_0x28c5bc;
    r105 = DYMsg(self, @selector(pendingFinalProfiles));
    r106 = DYMsg(self, @selector(setProfiles:), r105);

label_0x28c5bc: ;
    r107 = DYMsg(self, @selector(clearFinalSnapshot));
    r108 = DYMsg(self, @selector(teams));
    r109 = DYMsg(self, @selector(seats));
    r110 = hook_or_fn_0x291620(r108, r109);
    r111 = DYMsg(self, @selector(setTeams:), r110);
    r112 = DYMsg(self, @selector(setActive:), 0);
    r113 = DYMsg(self, @selector(setSettled:), 1);
    r114 = DYMsg(self, @selector(setProvisional:), 0);
    r115 = DYMsg(self, @selector(setStateTime:), clock);
    r116 = DYMsg(self, @selector(setSeatTime:), clock);
    r117 = DYMsg(self, @selector(setUnboundTeams:), 0);
    r118 = DYMsg(self, @selector(setUnboundTime:), 0);
    r119 = DYMsg(self, @selector(battle));
    r120 = DYMsg(self, @selector(retireBattle:), r119);
    if (!r20) goto label_0x28c6c0;
    r121 = DYMsg(self, @selector(teams));
    r122 = DYMsg(r21, @selector(isEqual:), r121);
    if (!(r122 & 1)) goto label_0x28c6bc;
    r123 = DYMsg(self, @selector(seats));
    r124 = DYMsg(r22, @selector(isEqual:), r123);
    if (!(r124 & 1)) goto label_0x28c6c0;
    goto label_0x28c6e0;
    r125 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r126 = DYMsg(self, @selector(setUpdated:), r125);

label_0x28c6e0: ;
    r127 = DYMsg(self, @selector(setStatus:), @"PK 已结束 · 已定格最终结算");
    goto label_0x28bd58;

label_0x28c704: ;

label_0x28bd04: ;
label_0x28bd58: ;
label_0x28bd78: ;
label_0x28be58: ;
label_0x28bea0: ;
label_0x28bf50: ;
label_0x28bf6c: ;
label_0x28c12c: ;
label_0x28c260: ;
label_0x28c294: ;
label_0x28c2a0: ;
label_0x28c304: ;
label_0x28c324: ;
label_0x28c350: ;
label_0x28c358: ;
label_0x28c3f8: ;
label_0x28c474: ;
label_0x28c4b4: ;
label_0x28c4d4: ;
label_0x28c534: ;
label_0x28c53c: ;
label_0x28c544: ;
label_0x28c570: ;
label_0x28c6bc: ;
label_0x28c6c0: ;
label_0x28c6ec: ;
    return (BOOL)DYVal();
}

// [0x28c708..0x28dc34]
- (BOOL)consumeTeamfight:(id)consumeTeamfight fields:(id)fields clock:(NSUInteger)clock {
    DYVal r1, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193;
    DYVal r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209;
    DYVal r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225;
    DYVal r226, r227, r228, r229, r230, r231, r232, tmp2;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x240, local_0x2c0, local_0x340, local_0x358, local_0x370, local_0x3f0, local_0x430, local_0x470;
    DYVal local_0x498, local_0x4c0, local_0xc0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(consumeTeamfight, @selector(containsString:), @"Score");
    tmp2 = ((r1 != 0) ? DYVal(@"HTSLiveLinkmicTeamfightScoreMessage" ) : DYVal(@"HTSLiveLinkmicTeamfightMessage"));
    r3 = hook_or_fn_0x291444(tmp2, @"teamfightInfo", @"Score", fields);
    r4 = hook_or_fn_0x2a4ffc(fields, r3, @"Score", fields);
    r5 = hook_or_fn_0x2a4d9c(r4, r3, @"Score", fields);
    r6 = hook_or_fn_0x29159c(r5, @"HTSLiveLinkmicTeamfightInfo", @"teamfightIdStr", fields);
    if (!r6) goto label_0x28c7c8;
    goto label_0x28c7f0;

label_0x28c7c8: ;
    r7 = hook_or_fn_0x29159c(r5, @"HTSLiveLinkmicTeamfightInfo", @"teamfightId");
    r8 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightInfo", @"status", @"teamfightId");
    r9 = hook_or_fn_0x2a50d0(r5, r8, @"teamfightId");
    if (!r7) goto label_0x28c868;
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x28c868;
    r11 = DYMsg(self, @selector(retired));
    r12 = DYMsg(r11, @selector(containsObject:), r7);
    if ((r12 & 1)) goto label_0x28c864;
    r13 = DYMsg(self, @selector(stateTime));
    if (clock < r13) goto label_0x28c864;
    r14 = DYMsg(self, @selector(armyTime));
    if (clock >= r14) goto label_0x28c89c;

label_0x28c868: ;
    if (stack_chk_guard != v8) goto label_0x28dc30;
    return 0;

label_0x28c89c: ;
    r15 = DYMsg(self, @selector(seatTime));
    if (clock >= r15) goto label_0x28c8bc;

label_0x28c8b4: ;
    goto label_0x28dc14;

label_0x28c8bc: ;
    r16 = DYMsg(@[@"1", @"2", @"3"], @selector(containsObject:), r9);
    if ((r16 & 1)) goto label_0x28c8e0;
    r17 = DYMsg(@[@"4", @"5"], @selector(containsObject:), r9);
    if (!r17) goto label_0x28c8b4;
    r18 = DYMsg(self, @selector(hasBattleReference:), r7);
    if (!(r18 & 1)) goto label_0x28c904;
    if ((r16 & 1)) goto label_0x28c9b0;
    r19 = DYMsg(self, @selector(cacheFinalSnapshot));
    goto label_0x28c984;

label_0x28c904: ;
    r20 = DYMsg(self, @selector(battle));
    if (!r20) goto label_0x28c940;
    r21 = DYMsg(self, @selector(battle));
    r22 = DYMsg(self, @selector(retireBattle:), r21);
    r23 = DYMsg(self, @selector(setStrictBoundary:), 1);

label_0x28c940: ;
    r24 = DYMsg(self, @selector(clearFinalSnapshot));
    r25 = DYMsg(self, @selector(setSeats:), 0);
    r26 = DYMsg(self, @selector(setTeamScores:), 0);
    r27 = DYMsg(self, @selector(setSeatTime:), 0);
    r28 = DYMsg(self, @selector(setSettled:), 0);
    r29 = DYMsg(self, @selector(setBattleRooms:), 0);
    r30 = DYMsg(self, @selector(setBoundBattle:), 0);
    r31 = DYMsg(self, @selector(setBattleStartTime:), 0);
    r32 = DYMsg(self, @selector(setTeams:), 0);
    r33 = DYMsg(self, @selector(setProfiles:), 0);
    r34 = DYMsg(self, @selector(setUpdated:), 0);
    r35 = DYMsg(self, @selector(setArmyTime:), 0);
    r36 = DYMsg(self, @selector(setOpenedTime:), clock);
    if (!r18) goto label_0x28c9c8;

label_0x28c9b0: ;
    r37 = DYMsg(self, @selector(battle));
    if (r37) goto label_0x28c9d0;
    r38 = DYMsg(self, @selector(setBattle:), r7);
    r39 = DYMsg(self, @selector(setBoundBattle:), r7);
    r40 = DYMsg(self, @selector(setActive:), r16);
    r41 = DYMsg(self, @selector(setStateTime:), clock);
    r42 = DYMsg(self, @selector(setProvisional:), 0);
    r43 = DYMsg(self, @selector(setUnboundTeams:), 0);
    r44 = DYMsg(self, @selector(setUnboundTime:), 0);
    if (!(r16 & 1)) goto label_0x28cfc0;
    r45 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r46 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r47 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightInfo", @"teamInfosArray", 0);
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r47);
    r49 = DYMsg(r5, @selector(objectForKeyedSubscript:), r48);
    r50 = hook_or_fn_0x2a1970(r49, @"teamInfosArray", r48);
    r51 = DYMsg(r50, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, (v29 - 0xe0), 16);
    if (!r51) goto label_0x28cff4;

label_0x28caa4: ;

label_0x28caac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28cabc;
    r52 = DYCallSDK(objc_enumerationMutation, r50);

label_0x28cabc: ;
    r53 = hook_or_fn_0x2a4d9c(v8[0]);
    r54 = hook_or_fn_0x29159c(r53, @"HTSLiveLinkmicTeamfightTeamInfo", @"ownerId");
    if (!r54) goto label_0x28cf90;
    r55 = DYMsg(r46, @selector(containsObject:), r54);
    if ((r55 & 1)) goto label_0x28cf90;
    r56 = DYMsg(r46, @selector(addObject:), r54);
    r57 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r58 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r59 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"teamContributorTopList", r54);
    r60 = hook_or_fn_0x2a4ffc(r53, r59, r54);
    r61 = hook_or_fn_0x2a4d9c(r60, r59, r54);
    r62 = hook_or_fn_0x291444(@"HTSLiveTeamContributorTopList", @"userListArray", r54);
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r62);
    r64 = DYMsg(r61, @selector(objectForKeyedSubscript:), r63);
    r65 = hook_or_fn_0x2a1970(r64, @"userListArray", r63);
    r66 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x430, &local_0x4c0, 16);
    if (!r66) goto label_0x28cd5c;

label_0x28cbec: ;

label_0x28cbf0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28cc00;
    r67 = DYCallSDK(objc_enumerationMutation, r65);

label_0x28cc00: ;
    r68 = hook_or_fn_0x2a4d9c(v8[0]);
    r69 = hook_or_fn_0x29159c(r68, @"HTSLiveUser", @"idStr");
    if (!r69) goto label_0x28cc34;
    goto label_0x28cc54;
    r70 = hook_or_fn_0x29159c(r68, @"HTSLiveUser", @"id_p");
    if (!r70) goto label_0x28cd24;

label_0x28cc54: ;
    r71 = DYMsg(r58, @selector(containsObject:), r70);
    if ((r71 & 1)) goto label_0x28cd24;
    r72 = DYMsg(r58, @selector(addObject:), r70);
    r73 = hook_or_fn_0x291444(@"HTSLiveUser", @"nickname", r70);
    r74 = hook_or_fn_0x2a5074(r68, r73, r70);
    r75 = hook_or_fn_0x291444(@"HTSLiveUser", @"avatarThumb", r70);
    r76 = hook_or_fn_0x2a4ffc(r68, r75, r70);
    r77 = hook_or_fn_0x2a6308(r76, r75, r70);
    r78 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x498, &local_0x470, 3);
    r79 = DYMsg(r57, @selector(addObject:), r78);
    r80 = DYMsg(r57, @selector(count));
    if (r80 >= 0xc8) goto label_0x28cd4c;
    if ((0 + 1) < r66) goto label_0x28cbf0;
    r81 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x430, &local_0x4c0, 16);
    if (r81) goto label_0x28cbec;
    goto label_0x28cd5c;
    r82 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"contributors", &local_0x430, &local_0x4c0);
    r83 = hook_or_fn_0x2a4ffc(r53, r82, &local_0x430, &local_0x4c0);
    r84 = hook_or_fn_0x2a4d9c(r83, r82, &local_0x430, &local_0x4c0);
    r85 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightContributors", @"userIdsStrArray", &local_0x430, &local_0x4c0);
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r85);
    r87 = DYMsg(r84, @selector(objectForKeyedSubscript:), r86);
    r88 = hook_or_fn_0x2a1970(r87, @"userIdsStrArray", r86, &local_0x4c0);
    r89 = DYMsg(r88, @selector(countByEnumeratingWithState:objects:count:), &local_0x3f0, &local_0x370, 16);
    if (!r89) goto label_0x28cf1c;

label_0x28ce18: ;

label_0x28ce1c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28ce2c;
    r90 = DYCallSDK(objc_enumerationMutation, r88);

label_0x28ce2c: ;
    r91 = DYMsg(objc_getClass("NSData"), @selector(class));
    r92 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r91);
    if (!(r92 & 1)) goto label_0x28ceec;
    r93 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), v8[0], 4);
    r94 = hook_or_fn_0x2a1c1c(r93, r91, v8[0], 4);
    if (!r94) goto label_0x28cef0;
    r95 = DYMsg(r58, @selector(containsObject:), r94);
    if ((r95 & 1)) goto label_0x28cef0;
    r96 = DYMsg(r58, @selector(addObject:), r94);
    r97 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x358, &local_0x340, 3);
    r98 = DYMsg(r57, @selector(addObject:), r97);
    r99 = DYMsg(r57, @selector(count));
    if (r99 >= 0xc8) goto label_0x28cf14;
    goto label_0x28cef0;

label_0x28ceec: ;
    if ((0 + 1) < r89) goto label_0x28ce1c;
    r100 = DYMsg(r88, @selector(countByEnumeratingWithState:objects:count:), &local_0x3f0, &local_0x370, 16);
    if (r100) goto label_0x28ce18;
    goto label_0x28cf1c;
    r101 = hook_or_fn_0x291cf4(r54, r57, &local_0x3f0, &local_0x370);
    r102 = DYMsg(r45, @selector(addObject:), r101);
    r103 = DYMsg(r45, @selector(count));
    if (r103 >= 8) goto label_0x28cfec;
    if ((0 + 1) < r45) goto label_0x28caac;
    r104 = DYMsg(r50, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, (v29 - 0xe0), 16);
    if (r104) goto label_0x28caa4;
    goto label_0x28cff4;
    r105 = DYMsg(r57, @selector(setSeats:), 0);
    r106 = DYMsg(r57, @selector(setTeamScores:), 0);
    r107 = DYMsg(r57, @selector(retireBattle:), @"HTSLiveLinkmicTeamfightTeamInfo");
    r108 = DYMsg(r57, @selector(setStatus:), @"当前没有可确认的进行中 PK");
    goto label_0x28dc10;
    r109 = DYMsg(r45, @selector(count));
    if (!r109) goto label_0x28d16c;
    r110 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r111 = DYMsg(r57, @selector(teams));
    r112 = DYMsg(r111, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2c0, 16);
    if (!r112) goto label_0x28d0a4;

label_0x28d054: ;

label_0x28d058: ;
    if ((*DYVal(v8)) == (*DYVal(r54))) goto label_0x28d068;
    r113 = DYCallSDK(objc_enumerationMutation, r111);

label_0x28d068: ;
    r114 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r115 = DYMsg(r110, @selector(setObject:forKeyedSubscript:), v8[0], r114);
    if ((0 + 1) < r112) goto label_0x28d058;
    r116 = DYMsg(r111, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2c0, 16);
    if (r116) goto label_0x28d054;
    r117 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r118 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x240, 16);
    if (!r118) goto label_0x28d150;

label_0x28d0d8: ;

label_0x28d0dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28d0ec;
    r119 = DYCallSDK(objc_enumerationMutation, r45);

label_0x28d0ec: ;
    r120 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r121 = DYMsg(r110, @selector(objectForKeyedSubscript:), r120);
    r122 = hook_or_fn_0x2919ac(v8[0], r121, r120);
    r123 = DYMsg(r117, @selector(addObject:), r122);
    if ((0 + 1) < r118) goto label_0x28d0dc;
    r124 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x240, 16);
    if (r124) goto label_0x28d0d8;
    r125 = DYMsg(r120, @selector(setTeams:), r117);
    r126 = DYMsg(r120, @selector(seats));
    r127 = DYMsg(r126, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1c0, 16);
    if (!r127) goto label_0x28d210;

label_0x28d1a4: ;

label_0x28d1a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28d1b8;
    r128 = DYCallSDK(objc_enumerationMutation, r126);

label_0x28d1b8: ;
    r129 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"source");
    r130 = DYMsg(r129, @selector(hasPrefix:), @"teamfight_");
    if ((r130 & 1)) goto label_0x28d200;
    if ((0 + 1) < r127) goto label_0x28d1a8;
    r131 = DYMsg(r126, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1c0, 16);
    if (r131) goto label_0x28d1a4;
    goto label_0x28d204;

label_0x28d200: ;

label_0x28d204: ;
    goto label_0x28d214;

label_0x28d210: ;
    r132 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightInfo", @"teamInfosArray");
    r133 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r132);
    r134 = DYMsg(r129, @selector(objectForKeyedSubscript:), r133);
    r135 = hook_or_fn_0x2a1970(r134, @"teamInfosArray", r133);
    r136 = DYMsg(r135, @selector(count));
    if (r136 != 2) goto label_0x28d98c;
    r137 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r138 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r139 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r140 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r141 = DYMsg(r135, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xe0), 16);
    if (!r141) goto label_0x28d974;

label_0x28d2c4: ;

label_0x28d2d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28d2ec;
    r142 = DYCallSDK(objc_enumerationMutation, r135);

label_0x28d2ec: ;
    r143 = hook_or_fn_0x2a4d9c(v8[v9]);
    r144 = hook_or_fn_0x29159c(r143, @"HTSLiveLinkmicTeamfightTeamInfo", @"ownerId");
    r145 = hook_or_fn_0x291e54(r143, @"HTSLiveLinkmicTeamfightTeamInfo", @"teamIdStr", @"teamId");
    r146 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"isScoreFuzzy", @"teamIdStr", @"teamId");
    r147 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"score", @"teamIdStr", @"teamId");
    r148 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"scoreStr", @"teamIdStr", @"teamId");
    if (!r144) goto label_0x28d9d0;
    if (!r145) goto label_0x28d9d0;
    r149 = DYMsg(r138, @selector(containsObject:), r144);
    if ((r149 & 1)) goto label_0x28d9d0;
    r150 = DYMsg(r140, @selector(objectForKeyedSubscript:), r144);
    r151 = DYMsg(r150, @selector(isEqual:), r145);
    if (r151) goto label_0x28dc28;
    if (!r146) goto label_0x28dc28;
    if (!r147) goto label_0x28dc28;
    if (!r148) goto label_0x28dc24;
    r152 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r146);
    r153 = DYMsg(r143, @selector(objectForKeyedSubscript:), r152);
    if (!r153) goto label_0x28d438;
    r154 = hook_or_fn_0x2a50d0(r143, r146, r152, @"teamId");
    r155 = DYMsg(r154, @selector(isEqual:), @"0");
    if (!(r155 & 1)) goto label_0x28d9d0;
    goto label_0x28d448;

label_0x28d448: ;
    r156 = DYMsg(r140, @selector(objectForKeyedSubscript:), r144);
    if (!r156) goto label_0x28d490;
    r157 = DYMsg(r140, @selector(objectForKeyedSubscript:), r144);
    r158 = DYMsg(r157, @selector(isEqual:), r145);
    if (!r158) goto label_0x28d9d0;

label_0x28d490: ;
    r159 = DYMsg(r140, @selector(objectForKeyedSubscript:), r144);
    if (!r159) goto label_0x28d4b4;
    goto label_0x28d4c4;
    r160 = DYMsg(r139, @selector(count));
    if (r160 > 15) goto label_0x28d9d0;

label_0x28d4c4: ;
    r161 = DYMsg(r138, @selector(addObject:), r144);
    r162 = hook_or_fn_0x2a5074(r143, r148, r144);
    r163 = hook_or_fn_0x2a1ab4(r162, r148, r144);
    r164 = hook_or_fn_0x2a517c(r143, r147, r144);
    r165 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r148);
    r166 = DYMsg(r143, @selector(objectForKeyedSubscript:), r165);
    if (!r166) goto label_0x28d544;
    r167 = DYMsg(r163, @selector(length));
    if (!r167) goto label_0x28d9b4;
    r168 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r147);
    r169 = DYMsg(r143, @selector(objectForKeyedSubscript:), r168);
    if (!r169) goto label_0x28d584;
    r170 = DYMsg(r164, @selector(length));
    if (!r170) goto label_0x28d9ac;
    r171 = DYMsg(r163, @selector(length));
    if (!r171) goto label_0x28d5c4;
    r172 = DYMsg(r164, @selector(length));
    if (!r172) goto label_0x28d5c4;
    r173 = DYMsg(r163, @selector(isEqual:), r164);
    if (!(r173 & 1)) goto label_0x28d9c4;
    goto label_0x28d5d8;
    r174 = DYMsg(r163, @selector(length));
    r175 = DYMsg(((r174 == 0) ? DYVal(r164 ) : DYVal(r163)), @selector(length));
    if (!r175) goto label_0x28d9c0;
    r176 = DYMsg(r137, @selector(firstObject));
    r177 = DYMsg(r176, @selector(objectForKeyedSubscript:), @"side");
    r178 = DYMsg(r145, @selector(isEqual:), r177);
    if ((r178 & 1)) goto label_0x28dc1c;
    r179 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r180 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x430, &local_0x3f0, 6);
    r181 = DYMsg(r179, @selector(addObject:), r180);
    r182 = DYMsg(r139, @selector(addObject:), r144);
    r183 = DYMsg(r140, @selector(setObject:forKeyedSubscript:), r145, r144);
    r184 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"playersArray", r145, r144);
    r185 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r184);
    r186 = DYMsg(r143, @selector(objectForKeyedSubscript:), r185);
    r187 = hook_or_fn_0x2a1970(r186, @"playersArray", r185, r144);
    r188 = DYMsg(r187, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x4c0, 16);
    if (!r188) goto label_0x28d90c;

label_0x28d754: ;

label_0x28d758: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28d768;
    r189 = DYCallSDK(objc_enumerationMutation, r187);

label_0x28d768: ;
    r190 = hook_or_fn_0x2a4d9c(v8[0]);
    r191 = hook_or_fn_0x291e54(r190, @"HTSLiveLinkmicTeamfightPlayer", @"userIdStr", @"userId");
    if (!r191) goto label_0x28d7d8;
    r192 = DYMsg(r140, @selector(objectForKeyedSubscript:), r191);
    if (!r192) goto label_0x28d838;
    r193 = DYMsg(r192, @selector(isEqual:), r145);
    if (!(r193 & 1)) goto label_0x28d99c;
    goto label_0x28d8e8;
    r194 = hook_or_fn_0x291444(r192, @"userIdStr", r145, @"userId");
    r195 = hook_or_fn_0x2a5074(r190, r194, r145, @"userId");
    r196 = hook_or_fn_0x2a1c1c(r195, r194, r145, @"userId");
    r197 = hook_or_fn_0x29159c(r190, r192, @"userId", @"userId");
    if (!r196) goto label_0x28d8e0;
    if (!r197) goto label_0x28d8e0;
    r198 = DYMsg(r196, @selector(isEqual:), r197);
    if (!(r198 & 1)) goto label_0x28d99c;
    goto label_0x28d8e8;

label_0x28d838: ;
    r199 = DYMsg(r139, @selector(count));
    if (r199 > 15) goto label_0x28d998;
    r200 = DYMsg(r139, @selector(addObject:), r196);
    r201 = DYMsg(r140, @selector(setObject:forKeyedSubscript:), r145, r196);
    r202 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x498, &local_0x470, 5);
    r203 = DYMsg(r179, @selector(addObject:), r202);
    goto label_0x28d8e8;

label_0x28d8e0: ;
    if ((0 + 1) < r188) goto label_0x28d758;
    r204 = DYMsg(r187, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x4c0, 16);
    if (r204) goto label_0x28d754;
    r205 = DYMsg(r137, @selector(addObjectsFromArray:), r179);
    if ((v9 + 1) < v8) goto label_0x28d2d0;
    r206 = DYMsg(r135, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xe0), 16);
    if (r206) goto label_0x28d2c4;
    goto label_0x28d9f8;

label_0x28d98c: ;
    goto label_0x28da08;

label_0x28d998: ;

label_0x28d9b4: ;
    r207 = DYMsg(0, @selector(count));
    if (((r207 == 0) & 1)) goto label_0x28dbe8;
    r208 = DYMsg(((r174 == 0) ? DYVal(r164 ) : DYVal(r163)), @selector(setSeats:), 0);
    r209 = hook_or_fn_0x291f00(0, 0);
    r210 = DYMsg(((r174 == 0) ? DYVal(r164 ) : DYVal(r163)), @selector(setTeamScores:), r209);
    r211 = DYMsg(((r174 == 0) ? DYVal(r164 ) : DYVal(r163)), @selector(setSeatTime:), clock);
    r212 = DYMsg(((r174 == 0) ? DYVal(r164 ) : DYVal(r163)), @selector(teams));
    r213 = DYMsg(r212, @selector(count));
    if (!r213) goto label_0x28da84;
    r214 = DYMsg(((r174 == 0) ? DYVal(r164 ) : DYVal(r163)), @selector(teams));
    goto label_0x28da8c;

label_0x28da84: ;
    r215 = DYMsg(0, @selector(count));
    if (!r215) goto label_0x28daa0;
    goto label_0x28db88;

label_0x28daa0: ;
    r216 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r217 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xe0), 16);
    if (!r217) goto label_0x28db70;

label_0x28dadc: ;

label_0x28dae0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28daf0;
    r218 = DYCallSDK(objc_enumerationMutation, r45);

label_0x28daf0: ;
    r219 = DYMsg(v8[0], @selector(mutableCopy));
    r220 = DYMsg(@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x4c0, 16);
    if (!r220) goto label_0x28db50;

label_0x28db18: ;

label_0x28db1c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28db2c;
    r221 = DYCallSDK(objc_enumerationMutation, @[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"]);

label_0x28db2c: ;
    r222 = DYMsg(r219, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r220) goto label_0x28db1c;
    r223 = DYMsg(@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x4c0, 16);
    if (r223) goto label_0x28db18;
    r224 = DYMsg(r216, @selector(addObject:), r219);
    if ((0 + 1) < r217) goto label_0x28dae0;
    r225 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xe0), 16);
    if (r225) goto label_0x28dadc;
    r226 = hook_or_fn_0x291620(r216, 0, &local_0x370, (v29 - 0xe0));
    r227 = DYMsg(r219, @selector(setTeams:), r226);
    r228 = DYMsg(0, @selector(count));
    if (!r228) goto label_0x28dbc8;
    r229 = DYMsg(objc_getClass("NSDate"), @selector(date));
    goto label_0x28dbcc;

label_0x28dbc8: ;
    r230 = DYMsg(r219, @selector(setUpdated:), 0);
    if (!r228) goto label_0x28dbdc;
    r231 = DYMsg(0, @selector(count));
    r232 = DYMsg(r219, @selector(setStatus:), ((r231 == 0) ? DYVal(@"正在接收本场 PK 贡献与成员名单" ) : DYVal(@"正在接收本场 PK 精确队分")));

label_0x28dc10: ;

label_0x28dc14: ;
    goto label_0x28c86c;

label_0x28dc1c: ;
    goto label_0x28d9c0;

label_0x28dc24: ;

label_0x28dc28: ;
    goto label_0x28d9c8;

label_0x28dc30: ;

label_0x28c7f0: ;
label_0x28c864: ;
label_0x28c86c: ;
label_0x28c8e0: ;
label_0x28c984: ;
label_0x28c9c8: ;
label_0x28c9d0: ;
label_0x28cc34: ;
label_0x28cd24: ;
label_0x28cd4c: ;
label_0x28cd5c: ;
label_0x28cef0: ;
label_0x28cf14: ;
label_0x28cf1c: ;
label_0x28cf90: ;
label_0x28cfc0: ;
label_0x28cfec: ;
label_0x28cff4: ;
label_0x28d0a4: ;
label_0x28d150: ;
label_0x28d16c: ;
label_0x28d214: ;
label_0x28d438: ;
label_0x28d4b4: ;
label_0x28d544: ;
label_0x28d584: ;
label_0x28d5c4: ;
label_0x28d5d8: ;
label_0x28d7d8: ;
label_0x28d8e8: ;
label_0x28d90c: ;
label_0x28d974: ;
label_0x28d99c: ;
label_0x28d9ac: ;
label_0x28d9c0: ;
label_0x28d9c4: ;
label_0x28d9c8: ;
label_0x28d9d0: ;
label_0x28d9f8: ;
label_0x28da08: ;
label_0x28da8c: ;
label_0x28db50: ;
label_0x28db70: ;
label_0x28db88: ;
label_0x28dbcc: ;
label_0x28dbdc: ;
label_0x28dbe8: ;
    return (BOOL)DYVal();
}

// [0x28dc34..0x2912d8]
- (BOOL)consume:(id)consume payload:(id)payload room:(id)room {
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
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464;
    DYVal r465, r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480;
    DYVal r481, r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495, r496;
    DYVal r497, r498, r499, r500, r501, r502, r503, r504, r505, r506, r507, r508, r509, r510, r511, r512;
    DYVal r513, r514, r515, r516, r517, r518, r519, r520, r521, r522, r523, r524, r525, r526, r527, r528;
    DYVal r529, r530, r531, r532, r533, r534, r535, r536, r537, r538, r539, r540, r541, r542, r543, r544;
    DYVal r545, r546, r547, r548, r549, r550, r551, r552, r553, r554, r555, r556, r557, r558, r559, r560;
    DYVal r561, r562, r563, r564, r565, r566, r567, r568, r569, r570, r571, r572, r573, r574, r575, r576;
    DYVal r577, r578, r579, r580, r581, r582, r583, r584, r585, r586, r587, r588, r589, r590, r591, r592;
    DYVal r593, r594, r595, r596, r597, r598, r599, r600, r601, r602, r603, r604, r605, r606, r607, r608;
    DYVal r609, r610, r611, r612, r613, r614, r615, r616, r617, r618, r619, r620, r621, r622, r623, r624;
    DYVal r625, r626, r627, r628, r629, r630;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e0, local_0x320, local_0x360, local_0x3a0, local_0x3e0;
    DYVal local_0x460, local_0x4e0, local_0x560, local_0x5e0, local_0x660, local_0x6e0, local_0x760, local_0x7e0, local_0x860, local_0x8e0, local_0x960, local_0x988;
    DYVal local_0x9b0, local_0xa30, local_0xa70;
    DYVal stack_chk_guard, v0, v10, v2, v29, v3, v4, v8, v9, w8;
    r1 = DYMsg(consume, @selector(isEqual:), @"LinkMicMethod");
    if (!(r1 & 1)) goto label_0x28dc80;
    goto label_0x28dc90;

label_0x28dc80: ;
    r2 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkMicMethod");

label_0x28dc90: ;
    r3 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkMicBattleFinishMethod");
    if (!(r3 & 1)) goto label_0x28dcac;
    goto label_0x28dcbc;

label_0x28dcac: ;
    r4 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkMicBattleFinish");

label_0x28dcbc: ;
    r5 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkmicTeamfightMessage");
    if (!(r5 & 1)) goto label_0x28dcd4;
    goto label_0x28dce4;

label_0x28dcd4: ;
    r6 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkmicTeamfightScoreMessage");

label_0x28dce4: ;
    r7 = DYMsg(consume, @selector(isEqual:), @"WebcastBattleStatusMessage");
    r8 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkMicBattleMethod");
    if (!(r8 & 1)) goto label_0x28dd10;
    goto label_0x28dd20;

label_0x28dd10: ;
    r9 = DYMsg(1, @selector(isEqual:), @"WebcastLinkmicBattleMessage");

label_0x28dd20: ;
    if ((v8 & 1)) goto label_0x28dd5c;
    if ((r9 & 1)) goto label_0x28dd5c;
    r10 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkMicArmiesMethod");
    if ((r10 & 1)) goto label_0x28dd5c;
    r11 = DYMsg(consume, @selector(isEqual:), @"WebcastLinkMicArmiesMessage");
    if (!r11) goto label_0x28de48;

label_0x28dd5c: ;
    r12 = hook_or_fn_0x2a4d9c(payload);
    r13 = hook_or_fn_0x2a4ffc(r12, 1);
    r14 = hook_or_fn_0x2a4d9c(r13, 1);
    r15 = DYMsg(room, @selector(length));
    if (!r15) goto label_0x28de20;
    r16 = hook_or_fn_0x2a50d0(r14, 3);
    r17 = DYMsg(r16, @selector(isEqual:), room);
    if (!r17) goto label_0x28de2c;
    r18 = hook_or_fn_0x2a50d0(r14, 4, room);
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x28de38;
    r20 = DYMsg(r18, @selector(UTF8String));
    r21 = DYCallSDK(strtoull, r20, 0, 10);
    if (!(((r21 - 1) < 0x174876e7ff) ? 1000 : r21)) goto label_0x28de38;
    if (!r2) goto label_0x28de50;
    r22 = DYMsg(r21, @selector(consumeWebSeats:clock:), r12, (((r21 - 1) < 0x174876e7ff) ? 1000 : r21));
    goto label_0x28de78;

label_0x28de20: ;
    goto label_0x28de30;

label_0x28de30: ;
    goto label_0x28de88;

label_0x28de38: ;

label_0x28de3c: ;
    goto label_0x28de84;
    goto label_0x28de90;

label_0x28de50: ;
    if (!room) goto label_0x28de60;
    r23 = DYMsg(v0, @selector(consumeWebFinish:clock:), r12, v4);
    goto label_0x28de78;

label_0x28de60: ;
    if (!r6) goto label_0x28deb4;
    r24 = DYMsg(v0, @selector(consumeTeamfight:fields:clock:), consume, r12, v4);

label_0x28de78: ;
    if (stack_chk_guard != v8) goto label_0x2912d4;
    return v0;

label_0x28deb4: ;
    if (!r9) goto label_0x28e204;
    r25 = hook_or_fn_0x291444(@"HTSLiveLinkMicBattle", @"battleSettings");
    r26 = hook_or_fn_0x2a4ffc(r12, r25);
    r27 = hook_or_fn_0x2a4d9c(r26, r25);
    r28 = hook_or_fn_0x29159c(r27, @"HTSLiveBattleSettings", @"battleId");
    if (!r28) goto label_0x28e994;
    r29 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r30 = hook_or_fn_0x291444(@"HTSLiveLinkMicBattle", @"userInfos", @"battleId");
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r30);
    r32 = DYMsg(r12, @selector(objectForKeyedSubscript:), r31);
    r33 = hook_or_fn_0x2a1970(r32, @"userInfos", r31);
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x9b0, &local_0xa70, 16);
    if (!r34) goto label_0x28e1f8;

label_0x28dfc0: ;

label_0x28dfc4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28dfdc;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x28dfdc: ;
    r36 = hook_or_fn_0x2a4d9c(v8[0]);
    r37 = hook_or_fn_0x2a4ffc(r36, 2);
    r38 = hook_or_fn_0x2a4d9c(r37, 2);
    r39 = hook_or_fn_0x291444(@"BattleUserInfo", @"user");
    r40 = hook_or_fn_0x2a4ffc(r38, r39);
    r41 = hook_or_fn_0x2a4d9c(r40, r39);
    r42 = hook_or_fn_0x2a50d0(r36, 1);
    r43 = hook_or_fn_0x2a1c1c(r42, 1);
    r44 = hook_or_fn_0x29159c(r41, @"BattleUserInfo_BaseUserInfo", @"userIdStr");
    if (!r44) goto label_0x28e0b0;
    goto label_0x28e0cc;
    r45 = hook_or_fn_0x29159c(r41, @"BattleUserInfo_BaseUserInfo", @"userId");
    if (!r43) goto label_0x28e1ac;
    r46 = DYMsg(r45, @selector(isEqual:), r43);
    if (!r46) goto label_0x28e1ac;
    r47 = hook_or_fn_0x291444(@"BattleUserInfo_BaseUserInfo", @"nickName", r43);
    r48 = hook_or_fn_0x2a5074(r41, r47, r43);
    r49 = hook_or_fn_0x291444(@"BattleUserInfo_BaseUserInfo", @"avatarThumb", r43);
    r50 = hook_or_fn_0x2a4ffc(r41, r49, r43);
    r51 = hook_or_fn_0x2a6308(r50, r49, r43);
    r52 = DYMsg(r48, @selector(length));
    if (r52) goto label_0x28e13c;
    r53 = DYMsg(r51, @selector(count));
    if (!r53) goto label_0x28e190;
    r54 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x8e0, &local_0x860, 3);
    r55 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r54, r43);
    r56 = DYMsg(r29, @selector(count));
    goto label_0x28e1b0;

label_0x28e1ac: ;
    if (3 == 3) goto label_0x28e1d8;
    if (3) goto label_0x28e1f8;
    if ((0 + 1) < r34) goto label_0x28dfc4;
    r57 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x9b0, &local_0xa70, 16);
    if (r57) goto label_0x28dfc0;
    goto label_0x28e99c;

label_0x28e204: ;
    if (!r57) goto label_0x28e304;
    r58 = hook_or_fn_0x2a50d0(r41, 2);
    r59 = hook_or_fn_0x2a1c1c(r58, 2);
    r60 = hook_or_fn_0x2a50d0(r41, 4);
    r61 = hook_or_fn_0x2918e4(r41, @[@(0x801930), @(9007199261256542)]);
    r62 = hook_or_fn_0x2a50d0(r41, 8);
    r63 = hook_or_fn_0x2915f0(r62, 8);
    if (!r59) goto label_0x2902d0;
    r64 = DYMsg(r60, @selector(length));
    if (!r64) goto label_0x2902d0;
    r65 = DYMsg(r60, @selector(isEqual:), @"1");
    if (!r65) goto label_0x28fef0;
    if (!r63) goto label_0x28fef0;
    r66 = DYMsg(r62, @selector(stateTime));
    if (r63 <= r66) goto label_0x28fe00;
    r67 = DYMsg(r62, @selector(battle));
    r68 = DYMsg(r67, @selector(length));
    if (!r68) goto label_0x28fee8;
    r69 = DYMsg(r62, @selector(hasBattleReference:), r59);
    if (!r69) goto label_0x28fee8;
    r70 = DYMsg(r69, @selector(active));
    if (!r70) goto label_0x290410;
    r71 = DYMsg(r70, @selector(battleStartTime));
    if (!r71) goto label_0x290c44;
    r72 = DYMsg(r71, @selector(battleStartTime));
    goto label_0x290c48;

label_0x28e304: ;
    r73 = hook_or_fn_0x291444(@"HTSLiveLinkMicArmies", @"rankListV2");
    r74 = hook_or_fn_0x2a4ffc(r59, r73);
    r75 = hook_or_fn_0x2a4d9c(r74, r73);
    r76 = hook_or_fn_0x291444(@"BattleContributorsRankListV2", @"battleSettings");
    r77 = hook_or_fn_0x2a4ffc(r75, r76);
    r78 = hook_or_fn_0x2a4d9c(r77, r76);
    r79 = hook_or_fn_0x29159c(r78, @"BattleSettings", @"battleId");
    r80 = hook_or_fn_0x291444(@"BattleSettings", @"battleStatus", @"battleId");
    r81 = hook_or_fn_0x2a50d0(r78, r80, @"battleId");
    r82 = hook_or_fn_0x29159c(r78, @"BattleSettings", @"channelId");
    r83 = hook_or_fn_0x291444(@"BattleSettings", @"startTimeMs", @"channelId");
    r84 = hook_or_fn_0x2a50d0(r78, r83, @"channelId");
    r85 = hook_or_fn_0x2915f0(r84, r83, @"channelId");
    r86 = DYMsg(r75, @selector(count));
    if (!r86) goto label_0x28eacc;
    r87 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r88 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r89 = hook_or_fn_0x291444(@"BattleContributorsRankListV2", @"anchorContributors", @"channelId");
    r90 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r89);
    r91 = DYMsg(r75, @selector(objectForKeyedSubscript:), r90);
    r92 = hook_or_fn_0x2a1970(r91, @"anchorContributors", r90);
    r93 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, &local_0xa70, 16);
    if (!r93) goto label_0x28eae0;

label_0x28e4bc: ;

label_0x28e4c4: ;
    if ((*DYVal(r51)) == (*DYVal(r51))) goto label_0x28e4d4;
    r94 = DYCallSDK(objc_enumerationMutation, r92);

label_0x28e4d4: ;
    r95 = hook_or_fn_0x2a4d9c(r48[0]);
    r96 = hook_or_fn_0x2a4ffc(r95, 2);
    r97 = hook_or_fn_0x2a4d9c(r96, 2);
    r98 = hook_or_fn_0x2a50d0(r95, 1);
    r99 = hook_or_fn_0x2a1c1c(r98, 1);
    if (!r99) goto label_0x28e96c;
    r100 = DYMsg(r88, @selector(containsObject:), r99);
    if ((r100 & 1)) goto label_0x28e96c;
    r101 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r102 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r103 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r104 = hook_or_fn_0x291444(@"BattleAnchorContributors", @"ranksArray", r99);
    r105 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r104);
    r106 = DYMsg(r97, @selector(objectForKeyedSubscript:), r105);
    r107 = hook_or_fn_0x2a1970(r106, @"ranksArray", r105);
    r108 = DYMsg(r107, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, &local_0x9b0, 16);
    if (!r108) goto label_0x28e890;

label_0x28e5f4: ;

label_0x28e5f8: ;
    if ((*@"avatarURLs") == (*@"avatarURLs")) goto label_0x28e614;
    r109 = DYCallSDK(objc_enumerationMutation, r107);

label_0x28e614: ;
    r110 = hook_or_fn_0x2a4d9c(@"name"[0]);
    r111 = hook_or_fn_0x291444(@"BattleRankUser", @"user");
    r112 = hook_or_fn_0x2a4ffc(r110, r111);
    r113 = hook_or_fn_0x2a4d9c(r112, r111);
    r114 = hook_or_fn_0x29159c(r113, @"HTSLiveUser", @"id_p");
    r115 = hook_or_fn_0x29159c(r113, @"HTSLiveUser", @"idStr");
    if (!r114) goto label_0x28e6b0;
    if (!r115) goto label_0x28e6b0;
    r116 = DYMsg(r114, @selector(isEqual:), r115);
    if (!(r116 & 1)) goto label_0x28e6d0;

label_0x28e6b0: ;
    if (!((r115 != 0) ? DYVal(r115 ) : DYVal(r114))) goto label_0x28e6c8;
    r117 = DYMsg(r103, @selector(containsObject:), ((r115 != 0) ? DYVal(r115 ) : DYVal(r114)));
    if (!(r117 & 1)) goto label_0x28e6e4;

label_0x28e6c8: ;
    goto label_0x28e84c;
    goto label_0x28e86c;
    r118 = DYMsg(5, @selector(addObject:), ((r115 != 0) ? DYVal(r115 ) : DYVal(r114)));
    r119 = hook_or_fn_0x291444(@"BattleRankUser", @"score", ((r115 != 0) ? DYVal(r115 ) : DYVal(r114)));
    r120 = hook_or_fn_0x2a517c(r110, r119, ((r115 != 0) ? DYVal(r115 ) : DYVal(r114)));
    r121 = DYMsg(r120, @selector(length));
    if (!r121) goto label_0x28e710;
    r122 = DYMsg(r102, @selector(addObject:), r120);

label_0x28e710: ;
    r123 = hook_or_fn_0x291444(@"HTSLiveUser", @"nickname");
    r124 = hook_or_fn_0x2a5074(r113, r123);
    r125 = hook_or_fn_0x291444(@"BattleRankUser", @"rank");
    r126 = hook_or_fn_0x2a50d0(r110, r125);
    r127 = hook_or_fn_0x291444(@"HTSLiveUser", @"avatarThumb");
    r128 = hook_or_fn_0x2a4ffc(r113, r127);
    r129 = hook_or_fn_0x2a6308(r128, r127);
    r130 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x7e0, &local_0x760, 6);
    r131 = DYMsg(r101, @selector(addObject:), r130);
    r132 = DYMsg(r101, @selector(count));
    if (((r132 == 0xc8) ? DYVal(4 ) : DYVal(0)) == 5) goto label_0x28e86c;
    if (((r132 == 0xc8) ? DYVal(4 ) : DYVal(0))) goto label_0x28e890;

label_0x28e86c: ;
    if ((0 + 1) < r108) goto label_0x28e5f8;
    r133 = DYMsg(r107, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, &local_0x9b0, 16);
    if (r133) goto label_0x28e5f4;
    r134 = DYMsg(r101, @selector(count));
    if (!r134) goto label_0x28e900;
    r135 = DYMsg(r88, @selector(addObject:), ((r115 != 0) ? DYVal(r115 ) : DYVal(r114)));
    r136 = DYMsg(r102, @selector(count));
    if (!r136) goto label_0x28e910;
    r137 = hook_or_fn_0x2a6864(r102, ((r115 != 0) ? DYVal(r115 ) : DYVal(r114)), &local_0x9b0);
    goto label_0x28e914;

label_0x28e900: ;
    goto label_0x28e94c;

label_0x28e914: ;
    r138 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), &local_0xa30, 3);
    r139 = DYMsg(r87, @selector(addObject:), r138);
    if (!r136) goto label_0x28e948;

label_0x28e948: ;
    r140 = DYMsg(r87, @selector(count));
    if (r140 == 8) goto label_0x28ead4;
    if (((0 + 1) + 1) < r93) goto label_0x28e4c4;
    r141 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, &local_0xa70, 16);
    if (r141) goto label_0x28e4bc;
    goto label_0x28eae0;

label_0x28e994: ;
    if (!r114) goto label_0x28e9e4;
    r142 = DYMsg(r113, @selector(retired));
    r143 = DYMsg(r142, @selector(containsObject:), r114);
    if (!(r143 & 1)) goto label_0x28e9ec;
    goto label_0x290ea0;

label_0x28e9e4: ;
    goto label_0x290ea0;

label_0x28e9ec: ;
    r144 = hook_or_fn_0x291444(@"HTSLiveLinkMicBattle", @"battleSettings");
    r145 = hook_or_fn_0x2a4ffc(r12, r144);
    r146 = hook_or_fn_0x2a4d9c(r145, r144);
    r147 = hook_or_fn_0x291444(@"HTSLiveBattleSettings", @"battleStatus");
    r148 = hook_or_fn_0x2a50d0(r146, r147);
    r149 = hook_or_fn_0x29159c(r146, @"HTSLiveBattleSettings", @"channelId");
    r150 = hook_or_fn_0x291444(@"HTSLiveBattleSettings", @"startTimeMs", @"channelId");
    r151 = hook_or_fn_0x2a50d0(r146, r150, @"channelId");
    r152 = hook_or_fn_0x2915f0(r151, r150, @"channelId");
    r153 = DYMsg(0, @selector(allKeys));
    r154 = DYMsg(r113, @selector(canAssociateBattle:channel:start:owners:), r114, r149, r152, r153);
    r155 = DYMsg(r148, @selector(isEqual:), @"1");
    if (!(r155 & 1)) goto label_0x28fc54;
    goto label_0x28fc64;

label_0x28eacc: ;
    goto label_0x28eaec;
    r156 = hook_or_fn_0x2a4d9c(payload);
    r157 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r158 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r159 = DYMsg(@[@(9007199261256542), @(0x801b40)], @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, &local_0x8e0, 16);
    if (!r159) goto label_0x28f398;

label_0x28eb50: ;

label_0x28eb54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28eb74;
    r160 = DYCallSDK(objc_enumerationMutation, @[@(9007199261256542), @(0x801b40)]);

label_0x28eb74: ;
    r161 = DYMsg(r137, @selector(objectForKeyedSubscript:), v8[v10]);
    r162 = hook_or_fn_0x2a1970(r161, v8[v10]);
    r163 = DYMsg(r162, @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x860, 16);
    if (!r163) goto label_0x28f344;

label_0x28ebd4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28ebe8;
    r164 = DYCallSDK(objc_enumerationMutation, r162);

label_0x28ebe8: ;
    r165 = DYMsg(v8[v10], @selector(unsignedIntValue));
    r166 = hook_or_fn_0x2a4d9c(v8[0]);
    r167 = hook_or_fn_0x2a50d0(r166, 1);
    r168 = hook_or_fn_0x2a1c1c(r167, 1);
    if (!r168) goto label_0x28ef68;
    r169 = DYMsg(r166, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r170 = hook_or_fn_0x2a1970(r169, 1, @(9007199261256542));
    r171 = DYMsg(r170, @selector(count));
    if (r165 > 3) goto label_0x28ec84;
    r172 = DYMsg(r170, @selector(count));

label_0x28ec84: ;
    r173 = DYMsg(r170, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xa0), &local_0xa70, 16);
    if (!r173) goto label_0x28ed7c;

label_0x28ecb4: ;

label_0x28ecbc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28eccc;
    r174 = DYCallSDK(objc_enumerationMutation, r170);

label_0x28eccc: ;
    r175 = hook_or_fn_0x2a4d9c(v8[0]);
    r176 = hook_or_fn_0x2a4ffc(r175, 1);
    r177 = hook_or_fn_0x2a4d9c(r176, 1);
    r178 = DYMsg(r177, @selector(objectForKeyedSubscript:), 0x801ba0);
    if (r178) goto label_0x28ed4c;
    r179 = DYMsg(r177, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if ((0 + 1) < r173) goto label_0x28ecbc;
    r180 = DYMsg(r170, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xa0), &local_0xa70, 16);
    if (r180) goto label_0x28ecb4;
    if (!((r179 != 0) & 1)) goto label_0x28ef74;
    r181 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r182 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r183 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r184 = DYMsg(r170, @selector(countByEnumeratingWithState:objects:count:), &local_0xa30, &local_0x9b0, 16);
    if (!r184) goto label_0x28efc0;

label_0x28edcc: ;
    if ((*@"visibleSum") == (*@"visibleSum")) goto label_0x28ede4;
    r185 = DYCallSDK(objc_enumerationMutation, r170);

label_0x28ede4: ;
    r186 = hook_or_fn_0x2a4d9c(@"members"[0]);
    r187 = DYMsg(r186, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r188 = DYMsg(r187, @selector(count));
    if (r188 != 1) goto label_0x28ef90;
    r189 = hook_or_fn_0x2a4ffc(r186, 1, @(9007199261256542));
    r190 = hook_or_fn_0x2a5f18(r189, 1, @(9007199261256542));
    r191 = DYMsg(r190, @selector(objectForKeyedSubscript:), @"uid");
    r192 = DYMsg(r186, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if (!r192) goto label_0x28ee94;
    r193 = hook_or_fn_0x2a517c(r186, 2, @(9007199261256542));
    goto label_0x28ee9c;

label_0x28ee94: ;

label_0x28ee9c: ;
    if (!r191) goto label_0x28ef84;
    r194 = DYMsg(@"0", @selector(length));
    if (!r194) goto label_0x28ef84;
    r195 = DYMsg(r183, @selector(objectForKeyedSubscript:), r191);
    if (!r195) goto label_0x28eef0;
    r196 = DYMsg(r183, @selector(objectForKeyedSubscript:), r191);
    r197 = DYMsg(r196, @selector(isEqual:), @"0");
    if ((r197 & 1)) goto label_0x28ef30;
    goto label_0x28ef84;
    r198 = DYMsg(r196, @selector(setObject:forKeyedSubscript:), @"0", r191);
    r199 = DYMsg(r190, @selector(mutableCopy));
    r200 = DYMsg(r199, @selector(setObject:forKeyedSubscript:), @"0", @"contribution");
    r201 = DYMsg(r199, @selector(setObject:forKeyedSubscript:), @"pk_contribution", @"source");
    r202 = DYMsg(r181, @selector(addObject:), r199);
    r203 = DYMsg(r182, @selector(addObject:), @"0");
    r204 = DYMsg(r181, @selector(count));
    if (r204 > 0xc7) goto label_0x28efa8;
    if ((0 + 1) < r184) goto label_0x28edd0;
    r205 = DYMsg(r170, @selector(countByEnumeratingWithState:objects:count:), &local_0xa30, &local_0x9b0, 16);
    if (r205) goto label_0x28edcc;
    goto label_0x28efc0;

label_0x28ef68: ;
    goto label_0x28f08c;

label_0x28ef74: ;
    goto label_0x28f088;
    goto label_0x28f070;
    r206 = DYMsg(r181, @selector(count));
    if (!r206) goto label_0x28f324;
    r207 = hook_or_fn_0x2a6864(r182);
    r208 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x988, &local_0x960, 5);
    if (!r208) goto label_0x28f2c8;
    r209 = DYMsg(r208, @selector(objectForKeyedSubscript:), @"id");
    r210 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), r209);
    if (!r210) goto label_0x28f2dc;
    r211 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r212 = DYMsg(r210, @selector(objectForKeyedSubscript:), @"members");
    r213 = DYMsg(r212, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x7e0, 16);
    if (!r213) goto label_0x28f190;

label_0x28f124: ;

label_0x28f128: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28f138;
    r214 = DYCallSDK(objc_enumerationMutation, r212);

label_0x28f138: ;
    r215 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r216 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r217 = DYMsg(r211, @selector(setObject:forKeyedSubscript:), r215, r216);
    if ((0 + 1) < r213) goto label_0x28f128;
    r218 = DYMsg(r212, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x7e0, 16);
    if (r218) goto label_0x28f124;
    r219 = DYMsg(r208, @selector(objectForKeyedSubscript:), @"members");
    r220 = DYMsg(r219, @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x760, 16);
    if (!r220) goto label_0x28f2a8;

label_0x28f1d4: ;

label_0x28f1d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28f1e8;
    r221 = DYCallSDK(objc_enumerationMutation, r219);

label_0x28f1e8: ;
    r222 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r223 = DYMsg(r211, @selector(objectForKeyedSubscript:), r222);
    if (!r223) goto label_0x28f280;
    r224 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r225 = DYMsg(r211, @selector(objectForKeyedSubscript:), r224);
    r226 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r227 = DYMsg(r225, @selector(isEqual:), r226);
    if ((0 + 1) < r220) goto label_0x28f1d8;
    r228 = DYMsg(r219, @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x760, 16);
    if (r228) goto label_0x28f1d4;
    goto label_0x28f2f4;

label_0x28f2c8: ;
    goto label_0x28f2fc;

label_0x28f2dc: ;
    r229 = DYMsg(r225, @selector(setObject:forKeyedSubscript:), r208, r211);
    r230 = DYMsg(@"uid", @selector(count));
    if (r230 > 15) goto label_0x28f2f4;
    r231 = DYMsg(@"uid", @selector(addObject:), r208);

label_0x28f2fc: ;
    if ((0 + 1) < r163) goto label_0x28ebd8;
    goto label_0x28f330;

label_0x28f324: ;
    goto label_0x28f078;

label_0x28f330: ;
    r232 = DYMsg(r162, @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x860, 16);
    if (r232) goto label_0x28ebd4;
    if ((v10 + 1) < (*DYVal(r51))) goto label_0x28eb54;
    r233 = DYMsg(@[@(9007199261256542), @(0x801b40)], @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, &local_0x8e0, 16);
    if (r233) goto label_0x28eb50;
    goto label_0x28f39c;

label_0x28f398: ;
    if (!0) goto label_0x28f3c0;
    goto label_0x28fb08;

label_0x28f3c0: ;
    r234 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r235 = DYMsg(r137, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r236 = hook_or_fn_0x2a1970(r235, @(9007199261256542));
    r237 = DYMsg(r236, @selector(countByEnumeratingWithState:objects:count:), &local_0x7e0, &local_0xa70, 16);
    if (!r237) goto label_0x28f4f4;

label_0x28f424: ;

label_0x28f428: ;
    if ((*DYVal(r120)) == (*DYVal(r120))) goto label_0x28f438;
    r238 = DYCallSDK(objc_enumerationMutation, r236);

label_0x28f438: ;
    r239 = hook_or_fn_0x2a4d9c(r124[0]);
    r240 = hook_or_fn_0x2a50d0(r239, 1);
    r241 = hook_or_fn_0x2a1c1c(r240, 1);
    if (!r241) goto label_0x28f4b4;
    r242 = hook_or_fn_0x2a4ffc(r239, 2);
    r243 = hook_or_fn_0x2a6c54(r242, r241);
    if (!r243) goto label_0x28f4b4;
    r244 = DYMsg(r234, @selector(addObject:), r243);
    r245 = DYMsg(r234, @selector(count));
    if (r245 != 8) goto label_0x28f4c8;
    if (r245 == 8) goto label_0x28faf8;
    if ((0 + 1) < r237) goto label_0x28f428;
    r246 = DYMsg(r236, @selector(countByEnumeratingWithState:objects:count:), &local_0x7e0, &local_0xa70, 16);
    if (r246) goto label_0x28f424;
    r247 = DYMsg(r234, @selector(count));
    r248 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r249 = DYMsg(r137, @selector(objectForKeyedSubscript:), 0x801b40);
    r250 = hook_or_fn_0x2a1970(r249, r241, 0x801b40, &local_0xa70);
    r251 = DYMsg(r250, @selector(countByEnumeratingWithState:objects:count:), &local_0x760, &local_0x9b0, 16);
    if (!r251) goto label_0x28faf0;

label_0x28f588: ;

label_0x28f58c: ;
    if ((*@"contribution") == (*@"contribution")) goto label_0x28f59c;
    r252 = DYCallSDK(objc_enumerationMutation, r250);

label_0x28f59c: ;
    r253 = hook_or_fn_0x2a6c54(@"name"[0], 0);
    if (!r253) goto label_0x28fac8;
    r254 = DYMsg(r253, @selector(objectForKeyedSubscript:), @"members");
    r255 = DYMsg(r254, @selector(valueForKey:), @"uid");
    r256 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r255);

label_0x28f608: ;
    if (r247 == 0) goto label_0x28f6e0;
    r257 = DYMsg(r234, @selector(objectAtIndexedSubscript:), 0);
    r258 = DYMsg(r257, @selector(objectForKeyedSubscript:), @"members");
    r259 = DYMsg(r254, @selector(count));
    r260 = DYMsg(r258, @selector(count));
    if (r259 != r260) goto label_0x28f6d4;
    r261 = DYMsg(r258, @selector(valueForKey:), @"uid");
    r262 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r261);
    r263 = DYMsg(r256, @selector(isEqualToSet:), r262);
    goto label_0x28f608;

label_0x28f6e0: ;
    if ((0 + @selector(iconOnlyMode)) != 1) goto label_0x28faa4;
    r264 = DYMsg(r248, @selector(containsIndex:), ((r259 != r260) ? DYVal(0 ) : DYVal(9223372036854775807)));
    if ((r264 & 1)) goto label_0x28faa4;
    r265 = DYMsg(r234, @selector(objectAtIndexedSubscript:), ((r259 != r260) ? DYVal(0 ) : DYVal(9223372036854775807)));
    r266 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r267 = DYMsg(r254, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xa0), &local_0x8e0, 16);
    if (!r267) goto label_0x28f79c;

label_0x28f744: ;

label_0x28f748: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28f758;
    r268 = DYCallSDK(objc_enumerationMutation, r254);

label_0x28f758: ;
    r269 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r270 = DYMsg(r266, @selector(setObject:forKeyedSubscript:), v8[0], r269);
    if ((0 + 1) < r267) goto label_0x28f748;
    r271 = DYMsg(r254, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xa0), &local_0x8e0, 16);
    if (r271) goto label_0x28f744;
    r272 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r273 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r274 = DYMsg(r265, @selector(objectForKeyedSubscript:), @"members");
    r275 = DYMsg(r274, @selector(countByEnumeratingWithState:objects:count:), &local_0xa30, &local_0x860, 16);
    if (!r275) goto label_0x28fa04;

label_0x28f800: ;
    if ((*@"visibleSum") == (*@"visibleSum")) goto label_0x28f818;
    r276 = DYCallSDK(objc_enumerationMutation, r274);

label_0x28f818: ;
    r277 = [@"members"[0] objectForKeyedSubscript:@"uid"];
    r278 = DYMsg(r266, @selector(objectForKeyedSubscript:), r277);
    r279 = [@"members"[0] mutableCopy];
    r280 = [@"members"[0] objectForKeyedSubscript:@"contribution"];
    r281 = hook_or_fn_0x2a1ab4(r280, @"contribution");
    r282 = DYMsg(r278, @selector(objectForKeyedSubscript:), @"contribution");
    r283 = hook_or_fn_0x2a1ab4(r282, @"contribution");
    r284 = DYMsg(r281, @selector(length));
    if (!r284) goto label_0x28f8b4;
    r285 = DYMsg(r283, @selector(length));
    if (!r285) goto label_0x28f8b4;
    r286 = DYMsg(r281, @selector(isEqual:), r283);
    if (!r286) goto label_0x28f9c4;
    r287 = DYMsg(r281, @selector(length));
    if (r287) goto label_0x28f8cc;
    r288 = DYMsg(r283, @selector(length));
    if (!r288) goto label_0x28f8cc;
    r289 = DYMsg(r279, @selector(setObject:forKeyedSubscript:), r283, @"contribution");

label_0x28f8cc: ;
    r290 = DYMsg(r279, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r291 = DYMsg(r290, @selector(count));
    if (r291) goto label_0x28f918;
    r292 = DYMsg(r278, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r293 = DYMsg(r279, @selector(setObject:forKeyedSubscript:), r292, @"avatarURLs");

label_0x28f918: ;
    r294 = DYMsg(r279, @selector(objectForKeyedSubscript:), @"name");
    r295 = DYMsg(r294, @selector(length));
    if (r295) goto label_0x28f964;
    r296 = DYMsg(r278, @selector(objectForKeyedSubscript:), @"name");
    r297 = DYMsg(r279, @selector(setObject:forKeyedSubscript:), r296, @"name");
    r298 = DYMsg(r281, @selector(length));
    if (r298) goto label_0x28f974;
    r299 = DYMsg(r283, @selector(length));
    if (!r299) goto label_0x28f988;
    r300 = DYMsg(r281, @selector(length));
    r301 = DYMsg(r273, @selector(addObject:), ((r300 == 0) ? DYVal(r283 ) : DYVal(r281)));

label_0x28f988: ;
    r302 = DYMsg(r272, @selector(addObject:), r279);

label_0x28f994: ;
    if (!1) goto label_0x28f9e4;
    if ((0 + 1) < r275) goto label_0x28f804;
    goto label_0x28f9d0;

label_0x28f9c4: ;
    goto label_0x28f994;

label_0x28f9d0: ;
    r303 = DYMsg(r274, @selector(countByEnumeratingWithState:objects:count:), &local_0xa30, &local_0x860, 16);
    if (r303) goto label_0x28f800;
    if ((0 & 1)) goto label_0x28fa0c;
    goto label_0x28fa90;
    r304 = DYMsg(r265, @selector(mutableCopy));
    r305 = DYMsg(r304, @selector(setObject:forKeyedSubscript:), r272, @"members");
    r306 = DYMsg(r273, @selector(count));
    if (!r306) goto label_0x28fa4c;
    r307 = hook_or_fn_0x2a6864(r273, r272, @"members");
    goto label_0x28fa54;

label_0x28fa4c: ;

label_0x28fa54: ;
    r308 = DYMsg(r304, @selector(setObject:forKeyedSubscript:), v2, @"visibleSum");
    if (!r306) goto label_0x28fa70;

label_0x28fa70: ;
    r309 = DYMsg(r234, @selector(setObject:atIndexedSubscript:), r304, ((r259 != r260) ? DYVal(0 ) : DYVal(9223372036854775807)));
    r310 = DYMsg(r248, @selector(addIndex:), ((r259 != r260) ? DYVal(0 ) : DYVal(9223372036854775807)));
    if ((1 & 1)) goto label_0x28fabc;
    r311 = DYMsg(r234, @selector(count));
    if (r311 > 7) goto label_0x28fabc;
    r312 = DYMsg(r234, @selector(addObject:), r210);

label_0x28fac8: ;
    if ((1 + 1) < r251) goto label_0x28f58c;
    r313 = DYMsg(r250, @selector(countByEnumeratingWithState:objects:count:), &local_0x760, &local_0x9b0, 16);
    if (r313) goto label_0x28f588;

label_0x28faf8: ;
    r314 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r315 = DYMsg(0, @selector(count));
    r316 = DYMsg(((r315 == 0) ? DYVal(r234 ) : DYVal(0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x5e0, 16);
    if (!r316) goto label_0x28fbcc;

label_0x28fb5c: ;

label_0x28fb60: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28fb70;
    r317 = DYCallSDK(objc_enumerationMutation, ((r315 == 0) ? DYVal(r234 ) : DYVal(0)));

label_0x28fb70: ;
    r318 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r319 = DYMsg(r318, @selector(length));
    if (!r319) goto label_0x28fbb0;
    r320 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r321 = DYMsg(r314, @selector(addObject:), r320);
    if ((0 + 1) < r316) goto label_0x28fb60;
    r322 = DYMsg(((r315 == 0) ? DYVal(r234 ) : DYVal(0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x5e0, 16);
    if (r322) goto label_0x28fb5c;
    r323 = DYMsg(((r315 == 0) ? DYVal(r234 ) : DYVal(0)), @selector(retired));
    r324 = DYMsg(r323, @selector(containsObject:), r79);
    if (!(r324 & 1)) goto label_0x28fc04;
    goto label_0x28fea8;

label_0x28fc04: ;
    if (!0) goto label_0x28fd44;
    r325 = DYMsg(room, @selector(canAssociateBattle:channel:start:owners:), 0, r82, r85, r314);
    r326 = DYMsg(room, @selector(battle));
    if (!r326) goto label_0x28fd48;
    if (r325) goto label_0x28fd48;

label_0x28fc4c: ;
    goto label_0x28fdf8;

label_0x28fc54: ;
    r327 = DYMsg(room, @selector(isEqual:), @"3");

label_0x28fc64: ;
    r328 = hook_or_fn_0x291444(@"HTSLiveBattleSettings", @"finished");
    r329 = hook_or_fn_0x2a50d0(r325, r328);
    r330 = DYMsg(r329, @selector(isEqual:), @"1");
    if (!(r330 & 1)) goto label_0x28fc94;
    goto label_0x28fca8;

label_0x28fc94: ;
    r331 = DYMsg(@[@"2", @"4", @"5"], @selector(containsObject:), room);
    if (!(r331 & 1)) goto label_0x28fdb0;

label_0x28fca8: ;
    r332 = DYMsg(r331, @selector(battle));
    r333 = DYMsg(r332, @selector(length));
    if (!(r329 & 1)) goto label_0x28fdc4;
    r334 = DYMsg(r331, @selector(stateTime));
    if ((r333 == 0) < r334) goto label_0x28fdc4;
    r335 = DYMsg(r331, @selector(armyTime));
    if ((r333 == 0) < r335) goto label_0x28fee0;
    r336 = DYMsg(r331, @selector(seatTime));
    if ((r333 == 0) < r336) goto label_0x28fee0;
    if (!0) goto label_0x28fd30;
    r337 = DYMsg(r336, @selector(battle));
    r338 = DYMsg(r337, @selector(length));
    if (!r338) goto label_0x28fd30;
    r339 = DYMsg(r337, @selector(recordBoundBattle:channel:start:), r314, r322, r318);
    r340 = DYMsg(r339, @selector(endBattle:clock:), r314, r322);
    goto label_0x290e90;

label_0x28fd44: ;

label_0x28fd48: ;
    r341 = hook_or_fn_0x291444(@"BattleSettings", @"finished");
    r342 = hook_or_fn_0x2a50d0(r78, r341);
    r343 = DYMsg(r342, @selector(isEqual:), @"1");
    if (!(r343 & 1)) goto label_0x28fd7c;
    goto label_0x28fd94;

label_0x28fd7c: ;
    r344 = DYMsg(@[@"2", @"4", @"5"], @selector(containsObject:), r81);
    if (!(r344 & 1)) goto label_0x28fe08;
    r345 = DYMsg(r340, @selector(stateTime));
    if (v8 >= r345) goto label_0x28fdd0;
    goto label_0x28fea4;

label_0x28fdb0: ;
    r346 = DYMsg(r331, @selector(stateTime));
    if (v8 >= r346) goto label_0x28fecc;

label_0x28fdc4: ;
    goto label_0x290e90;

label_0x28fdd0: ;
    r347 = DYMsg(0, @selector(armyTime));
    if (v8 < r347) goto label_0x28fdf4;
    r348 = DYMsg(0, @selector(seatTime));
    if (v8 >= r348) goto label_0x290274;

label_0x28fdf4: ;

label_0x28fdf8: ;
    goto label_0x28fea8;

label_0x28fe00: ;
    goto label_0x28fef0;

label_0x28fe08: ;
    r349 = DYMsg(r81, @selector(length));
    if (!r349) goto label_0x28fe34;
    r350 = DYMsg(r81, @selector(isEqual:), @"1");
    if ((r350 & 1)) goto label_0x28fe34;
    r351 = DYMsg(r81, @selector(isEqual:), @"3");
    if (!r351) goto label_0x28fea0;
    if (((r85 == 0) ? DYVal(0 ) : DYVal(r12)) != 1) goto label_0x28fe4c;
    r352 = DYMsg(r351, @selector(battleStartTime));
    if (!r352) goto label_0x290418;

label_0x28fe4c: ;
    r353 = DYMsg(r344, @selector(openedTime));

label_0x28fe58: ;
    r354 = DYMsg(r344, @selector(battle));
    if (!r354) goto label_0x290450;
    r355 = DYMsg(r344, @selector(active));
    if (!r355) goto label_0x28fe9c;
    if (v8 < r353) goto label_0x28fe9c;
    r356 = DYMsg(r355, @selector(strictBoundary));
    if (!r356) goto label_0x290438;
    if (v8 != r353) goto label_0x290438;

label_0x28fea4: ;
    goto label_0x28de84;

label_0x28fecc: ;
    r357 = DYMsg(0, @selector(armyTime));
    if (v8 >= r357) goto label_0x29007c;

label_0x28fee0: ;
    goto label_0x290e90;

label_0x28fee8: ;

label_0x28fef0: ;
    r358 = DYMsg(v0, @selector(retired));
    r359 = DYMsg(r358, @selector(containsObject:), r353);
    if (!r359) goto label_0x28ff14;
    if (!0) goto label_0x28ffa4;

label_0x28ff14: ;
    if ((r234 & 1)) goto label_0x28ff28;
    r360 = DYMsg(@[@"2", @"3", @"4", @"5"], @selector(containsObject:), room);
    if (!r360) goto label_0x28ffa4;

label_0x28ff28: ;
    r361 = DYMsg(r344, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x6e0, 16);
    if (!r361) goto label_0x28ffb0;

label_0x28ff54: ;

label_0x28ff58: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28ff68;
    r362 = DYCallSDK(objc_enumerationMutation, r344);

label_0x28ff68: ;
    if ((0 & 1)) goto label_0x28ff84;
    r363 = DYMsg(v0, @selector(hasBattleReference:), v8[0]);
    if ((0 + 1) < r361) goto label_0x28ff58;
    r364 = DYMsg(r344, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x6e0, 16);
    if (r364) goto label_0x28ff54;
    goto label_0x28ffb4;

label_0x28ffa4: ;
    goto label_0x2902d4;

label_0x28ffb0: ;
    if ((1 & 1)) goto label_0x28ffd4;
    if (!r318) goto label_0x28ffd4;
    r365 = DYMsg(r344, @selector(battleStartTime));
    if (!r365) goto label_0x28ffd4;
    r366 = DYMsg(r365, @selector(battleStartTime));
    if (r318 != r366) goto label_0x290074;

label_0x28ffd4: ;
    if ((v8 & 1)) goto label_0x290018;
    r367 = DYMsg(v0, @selector(active));
    if (!r367) goto label_0x290018;
    r368 = DYMsg(r367, @selector(provisional));
    if ((r368 & 1)) goto label_0x29001c;
    if (!r318) goto label_0x29001c;
    r369 = DYMsg(r368, @selector(battleStartTime));
    if (!r369) goto label_0x290c34;
    r370 = DYMsg(r369, @selector(battleStartTime));
    goto label_0x290c38;

label_0x290018: ;

label_0x29001c: ;
    r371 = DYMsg(v0, @selector(stateTime));
    if (v8 >= r371) goto label_0x290030;
    if (!0) goto label_0x2902d0;

label_0x290030: ;
    if (!((0 + 1) & 1)) goto label_0x2902ac;

label_0x290038: ;
    if (!(1 & 1)) goto label_0x290f04;
    r372 = DYMsg(r234, @selector(battle));
    if (!r372) goto label_0x290ec8;
    r373 = DYMsg(r234, @selector(stateTime));
    if (v8 == r373) goto label_0x290070;
    r374 = DYMsg(r373, @selector(armyTime));
    if (v8 >= r374) goto label_0x290eb0;

label_0x290074: ;
    goto label_0x2912b4;

label_0x29007c: ;
    r375 = DYMsg(0, @selector(battle));
    r376 = DYMsg(r375, @selector(length));
    if (!(0 & 1)) goto label_0x2902e4;
    r377 = DYMsg(0, @selector(active));
    if (!r377) goto label_0x290c2c;
    r378 = DYMsg(room, @selector(length));
    if (!((r378 == 0) & 1)) goto label_0x290c2c;
    r379 = DYMsg(r375, @selector(battleStartTime));
    r380 = DYMsg(r375, @selector(openedTime));
    if (v9 < ((r318 == 0) ? ((r380 < r318) ? DYVal(r380 ) : DYVal(r318)) : r380)) goto label_0x290c2c;
    r381 = DYMsg(r380, @selector(provisional));
    if ((r381 & 1)) goto label_0x290114;
    r382 = DYMsg(r381, @selector(boundBattle));
    r383 = DYMsg(r382, @selector(length));
    r384 = DYMsg(r382, @selector(recordBoundBattle:channel:start:), 1, r344, r318);
    if (!r372) goto label_0x29014c;
    r385 = DYMsg(r318, @selector(setProvisional:), 0);
    r386 = DYMsg(r318, @selector(stateTime));
    r387 = DYMsg(r318, @selector(setStateTime:), ((r386 hi (r383 == 0)) ? r386 : (r383 == 0)));

label_0x29014c: ;
    if (!r372) goto label_0x29021c;
    r388 = DYMsg(v0, @selector(unboundTeams));
    r389 = DYMsg(r388, @selector(count));
    if (!r389) goto label_0x290218;
    r390 = DYMsg(r382, @selector(unboundTime));
    r391 = DYMsg(r382, @selector(openedTime));
    if (r390 < r391) goto label_0x290218;
    r392 = DYMsg(r382, @selector(unboundTime));
    r393 = DYMsg(r382, @selector(armyTime));
    if (r392 < r393) goto label_0x290218;
    r394 = DYMsg(r393, @selector(strictBoundary));
    if ((r394 & 1)) goto label_0x29021c;
    r395 = DYMsg(r382, @selector(unboundTeams));
    r396 = DYMsg(r382, @selector(seats));
    r397 = hook_or_fn_0x291620(r395, r396);
    r398 = DYMsg(r382, @selector(setTeams:), r397);
    r399 = DYMsg(r382, @selector(unboundTime));
    r400 = DYMsg(r382, @selector(setArmyTime:), r399);
    r401 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r402 = DYMsg(r382, @selector(setUpdated:), r401);

label_0x29021c: ;
    r403 = DYMsg(r401, @selector(setUnboundTeams:), 0);
    r404 = DYMsg(r401, @selector(setUnboundTime:), 0);
    r405 = DYMsg(r256, @selector(count));
    if (!r405) goto label_0x290e8c;
    r406 = DYMsg(r405, @selector(profiles));
    r407 = DYMsg(r256, @selector(isEqual:), r406);
    if ((r407 & 1)) goto label_0x290e90;
    r408 = DYMsg(r406, @selector(setProfiles:), r256);
    goto label_0x290e90;

label_0x290274: ;
    if (!r353) goto label_0x290298;
    r409 = DYMsg(v0, @selector(battle));
    r410 = DYMsg(r409, @selector(length));
    if (!r410) goto label_0x290298;
    r411 = DYMsg(r409, @selector(recordBoundBattle:channel:start:), r79, r82, r85);

label_0x290298: ;
    r412 = DYMsg(v0, @selector(endBattle:clock:), v2, v3);
    goto label_0x28fc4c;
    r413 = DYMsg(r412, @selector(armyTime));
    if (v8 < r413) goto label_0x2902d0;
    r414 = DYMsg(r412, @selector(seatTime));
    if (v8 >= r414) goto label_0x290038;

label_0x2902d0: ;
    goto label_0x28de3c;

label_0x2902e4: ;
    if (!(v8 & 1)) goto label_0x290c18;
    r415 = DYMsg(0, @selector(battle));
    r416 = DYMsg(r415, @selector(length));
    if (!r416) goto label_0x290328;
    r417 = DYMsg(r382, @selector(battle));
    r418 = DYMsg(r382, @selector(retireBattle:), r417);
    r419 = DYMsg(r382, @selector(setStrictBoundary:), 1);

label_0x290328: ;
    r420 = DYMsg(r417, @selector(clearFinalSnapshot));
    r421 = DYMsg(r417, @selector(setSeats:), 0);
    r422 = DYMsg(r417, @selector(setTeamScores:), 0);
    r423 = DYMsg(r417, @selector(setSeatTime:), 0);
    r424 = DYMsg(r417, @selector(setSettled:), 0);
    r425 = DYMsg(r417, @selector(setBattleRooms:), 0);
    r426 = DYMsg(r417, @selector(setBattle:), 1);
    r427 = DYMsg(r417, @selector(setBoundBattle:), 0);
    r428 = DYMsg(r417, @selector(setBattleStartTime:), 0);
    r429 = DYMsg(r417, @selector(setActive:), 1);
    r430 = DYMsg(r417, @selector(setProvisional:), 0);
    r431 = DYMsg(r417, @selector(setStateTime:), r382);
    r432 = DYMsg(r417, @selector(setOpenedTime:), ((r406 == 0) ? DYVal(r382 ) : DYVal(r406)));
    r433 = DYMsg(r417, @selector(recordBoundBattle:channel:start:), 1, r344, r406);
    if (r416) goto label_0x2903cc;
    r434 = DYMsg(r406, @selector(unboundTime));
    r435 = DYMsg(r406, @selector(openedTime));
    if (r434 >= r435) goto label_0x2912bc;

label_0x2903cc: ;

label_0x2903d4: ;
    r436 = DYMsg(v0, @selector(setTeams:), 0);
    if (!0) goto label_0x2903e8;

label_0x2903e8: ;
    r437 = DYMsg(v0, @selector(teams));
    r438 = DYMsg(r437, @selector(count));
    if (!r438) goto label_0x290df8;
    r439 = DYMsg(r438, @selector(unboundTime));
    goto label_0x290dfc;

label_0x290410: ;
    goto label_0x28feec;

label_0x290418: ;
    r440 = DYMsg(r344, @selector(openedTime));
    goto label_0x28fe58;

label_0x290438: ;
    r441 = DYMsg(v0, @selector(armyTime));
    if (v8 < r441) goto label_0x28fea0;

label_0x290450: ;
    r442 = DYMsg(0, @selector(count));
    if (!r442) goto label_0x290a68;
    r443 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r444 = DYMsg(r234, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x560, 16);
    if (!r444) goto label_0x290508;

label_0x290490: ;

label_0x290494: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2904a4;
    r445 = DYCallSDK(objc_enumerationMutation, r234);

label_0x2904a4: ;
    r446 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r447 = DYMsg(r446, @selector(length));
    if (!r447) goto label_0x2904e8;
    r448 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r449 = DYMsg(r443, @selector(setObject:forKeyedSubscript:), v8[0], r448);
    if ((0 + 1) < r444) goto label_0x290494;
    r450 = DYMsg(r234, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x560, 16);
    if (r450) goto label_0x290490;
    r451 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r452 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x4e0, 16);
    if (!r452) goto label_0x290840;

label_0x290554: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29056c;
    r453 = DYCallSDK(objc_enumerationMutation, 0);

label_0x29056c: ;
    r454 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r455 = DYMsg(r443, @selector(objectForKeyedSubscript:), r454);
    r456 = hook_or_fn_0x2919ac(v8[0], r455, r454);
    r457 = DYMsg(r456, @selector(mutableCopy));
    r458 = DYMsg(r457, @selector(objectForKeyedSubscript:), @"members");
    r459 = DYMsg(r458, @selector(mutableCopy));
    r460 = DYMsg(r459, @selector(valueForKey:), @"uid");
    r461 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), r460);
    r462 = DYMsg(r455, @selector(objectForKeyedSubscript:), @"members");
    r463 = DYMsg(r462, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, &local_0xa70, 16);
    if (!r463) goto label_0x2906d4;

label_0x290648: ;

label_0x29064c: ;
    if ((*DYVal(r51)) == (*DYVal(r51))) goto label_0x29065c;
    r464 = DYCallSDK(objc_enumerationMutation, r462);

label_0x29065c: ;
    r465 = DYMsg(r48[0], @selector(objectForKeyedSubscript:), @"uid");
    r466 = DYMsg(r461, @selector(containsObject:), r465);
    if ((r466 & 1)) goto label_0x2906bc;
    r467 = DYMsg(r459, @selector(count));
    if (r467 > 0xc7) goto label_0x2906d4;
    r468 = DYMsg(r48[0], @selector(objectForKeyedSubscript:), @"uid");
    r469 = DYMsg(r461, @selector(addObject:), r468);
    r470 = DYMsg(r459, @selector(addObject:), r48[0]);
    if ((0 + 1) < r463) goto label_0x29064c;
    r471 = DYMsg(r462, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, &local_0xa70, 16);
    if (r471) goto label_0x290648;
    r472 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r473 = DYMsg(r459, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, &local_0x9b0, 16);
    if (!r473) goto label_0x290780;

label_0x290700: ;

label_0x290704: ;
    if ((*@"avatarURLs") == (*@"avatarURLs")) goto label_0x290714;
    r474 = DYCallSDK(objc_enumerationMutation, r459);

label_0x290714: ;
    r475 = [@"name"[0] objectForKeyedSubscript:@"contribution"];
    r476 = hook_or_fn_0x2a1ab4(r475, @"contribution");
    r477 = DYMsg(r476, @selector(length));
    if (!r477) goto label_0x290768;
    r478 = [@"name"[0] objectForKeyedSubscript:@"contribution"];
    r479 = DYMsg(r472, @selector(addObject:), r478);
    if ((0 + 1) < r473) goto label_0x290704;
    r480 = DYMsg(r459, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, &local_0x9b0, 16);
    if (r480) goto label_0x290700;
    r481 = DYMsg(r457, @selector(setObject:forKeyedSubscript:), r459, @"members");
    r482 = DYMsg(r472, @selector(count));
    if (!r482) goto label_0x2907c0;
    r483 = hook_or_fn_0x2a6864(r472, r459, @"members");
    goto label_0x2907c8;

label_0x2907c0: ;

label_0x2907c8: ;
    r484 = DYMsg(r457, @selector(setObject:forKeyedSubscript:), @"", @"visibleSum");
    if (!r482) goto label_0x2907f0;
    r485 = DYMsg(r274, @selector(addObject:), r457);
    if ((r476 + 1) < r210) goto label_0x290558;
    r486 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x4e0, 16);
    if (r486) goto label_0x290554;

label_0x290840: ;
    r487 = DYMsg(0, @selector(valueForKey:), @"id");
    r488 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r487);
    r489 = DYMsg(r234, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x460, 16);
    if (!r489) goto label_0x290a4c;

label_0x29089c: ;

label_0x2908a8: ;
    if ((*DYVal(v8)) == r457) goto label_0x2908b8;
    r490 = DYCallSDK(objc_enumerationMutation, r234);

label_0x2908b8: ;
    r491 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r492 = DYMsg(r488, @selector(containsObject:), r491);
    if ((r492 & 1)) goto label_0x290a2c;
    r493 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r494 = DYMsg(r493, @selector(valueForKey:), @"uid");
    r495 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r494);
    r496 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r497 = DYMsg(r496, @selector(length));
    if (!r497) goto label_0x290960;
    r498 = DYMsg(r274, @selector(count));
    if (r498 > 7) goto label_0x290a28;
    r499 = DYMsg(r274, @selector(addObject:), v8[0]);
    goto label_0x290a28;
    r500 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x3e0, 16);
    if (!r500) goto label_0x290a08;

label_0x290980: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x290990;
    r501 = DYCallSDK(objc_enumerationMutation, 0);
    r502 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"members");
    r503 = DYMsg(r502, @selector(valueForKey:), @"uid");
    r504 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r503);
    r505 = DYMsg(r495, @selector(isEqual:), r504);
    if ((r505 & 1)) goto label_0x290a18;
    if ((0 + 1) < r500) goto label_0x290984;
    r506 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x3e0, 16);
    if (r506) goto label_0x290980;
    goto label_0x290948;
    if ((0 + 1) < r489) goto label_0x2908a8;
    r507 = DYMsg(r234, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x460, 16);
    if (r507) goto label_0x29089c;
    goto label_0x290a6c;

label_0x290a68: ;

label_0x290a6c: ;
    r508 = DYMsg(r234, @selector(count));
    if (!r508) goto label_0x290bf8;
    r509 = DYMsg(r507, @selector(battle));
    if (!r234) goto label_0x290bec;
    r510 = DYMsg(r507, @selector(battle));
    if (r510) goto label_0x290b54;
    r511 = DYMsg(r510, @selector(setBattle:), r79);
    r512 = DYMsg(r510, @selector(setProvisional:), 1);
    r513 = DYMsg(r510, @selector(setActive:), 1);
    r514 = DYMsg(r510, @selector(setStateTime:), r507);
    r515 = DYMsg(r510, @selector(setOpenedTime:), ((r85 != 0) ? DYVal(r85 ) : DYVal(r507)));
    r516 = DYMsg(r510, @selector(setUnboundTime:), 0);
    r517 = DYMsg(r510, @selector(setUnboundTeams:), 0);
    r518 = DYMsg(r510, @selector(nextBattle));
    r519 = DYMsg(r79, @selector(isEqual:), r518);
    if (!r519) goto label_0x290b54;
    r520 = DYMsg(r519, @selector(nextProfiles));
    r521 = DYMsg(r519, @selector(setProfiles:), r520);
    r522 = DYMsg(r519, @selector(setNextBattle:), 0);
    r523 = DYMsg(r519, @selector(setNextProfiles:), 0);
    r524 = DYMsg(r523, @selector(provisional));
    if (r79) goto label_0x290b64;
    if (r524) goto label_0x290bf8;

label_0x290b64: ;
    if (!r79) goto label_0x290b70;
    r525 = DYMsg(v0, @selector(recordBoundBattle:channel:start:), r79, r82, r85);

label_0x290b70: ;
    r526 = DYMsg(r79, @selector(setStatus:), @"正在接收本场 PK 贡献");
    r527 = DYMsg(r79, @selector(setArmyTime:), @"正在接收本场 PK 贡献");
    r528 = DYMsg(r79, @selector(seats));
    r529 = hook_or_fn_0x291620(r234, r528, @"正在接收本场 PK 贡献");
    r530 = DYMsg(r79, @selector(setTeams:), r529);
    r531 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r532 = DYMsg(r79, @selector(setUpdated:), r531);
    goto label_0x290c04;

label_0x290bec: ;
    r533 = DYMsg(v0, @selector(unboundTime));
    if (v8 >= r533) goto label_0x290c50;

label_0x290bf8: ;

label_0x290c00: ;

label_0x290c04: ;
    goto label_0x28fea8;
    r534 = DYMsg(r506, @selector(setNextBattle:), 1);
    r535 = DYMsg(r506, @selector(setNextProfiles:), r457);

label_0x290c2c: ;
    goto label_0x290e8c;

label_0x290c34: ;

label_0x290c38: ;
    goto label_0x29001c;

label_0x290c44: ;

label_0x290c48: ;
    goto label_0x28feec;
    r536 = DYMsg(r531, @selector(setUnboundTeams:), r234);
    r537 = DYMsg(r531, @selector(setUnboundTime:), r234);
    r538 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r539 = DYMsg(r234, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, &local_0xa70, 16);
    if (!r539) goto label_0x290dc4;

label_0x290ca4: ;

label_0x290ca8: ;
    if ((*DYVal(r51)) == (*DYVal(r51))) goto label_0x290cb8;
    r540 = DYCallSDK(objc_enumerationMutation, r234);

label_0x290cb8: ;
    r541 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r542 = DYMsg(r48[0], @selector(objectForKeyedSubscript:), @"members");
    r543 = DYMsg(r542, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, &local_0x9b0, 16);
    if (!r543) goto label_0x290d40;

label_0x290cfc: ;

label_0x290d00: ;
    if ((*@"avatarURLs") == (*@"avatarURLs")) goto label_0x290d10;
    r544 = DYCallSDK(objc_enumerationMutation, r542);

label_0x290d10: ;
    r545 = [@"name"[0] mutableCopy];
    r546 = DYMsg(r545, @selector(removeObjectForKey:), @"contribution");
    r547 = DYMsg(r541, @selector(addObject:), r545);
    if ((0 + 1) < r543) goto label_0x290d00;
    r548 = DYMsg(r542, @selector(countByEnumeratingWithState:objects:count:), &local_0x860, &local_0x9b0, 16);
    if (r548) goto label_0x290cfc;
    r549 = DYMsg(r48[0], @selector(objectForKeyedSubscript:), @"id");
    r550 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x7e0, &local_0x760, 2);
    r551 = DYMsg(r538, @selector(addObject:), r550);
    if ((0 + 1) < r539) goto label_0x290ca8;
    r552 = DYMsg(r234, @selector(countByEnumeratingWithState:objects:count:), &local_0x8e0, &local_0xa70, 16);
    if (r552) goto label_0x290ca4;
    r553 = DYMsg((*@"avatarURLs"), @selector(setTeams:), r538);
    r554 = DYMsg((*@"avatarURLs"), @selector(setStatus:), @"已收到成员名单，正在确认场次");
    goto label_0x290c00;

label_0x290df8: ;
    r555 = DYMsg(r549, @selector(setArmyTime:), 0);
    r556 = DYMsg(r549, @selector(teams));
    r557 = DYMsg(r556, @selector(count));
    if (!r557) goto label_0x290e3c;
    r558 = DYMsg(objc_getClass("NSDate"), @selector(date));
    goto label_0x290e40;

label_0x290e3c: ;

label_0x290e40: ;
    r559 = DYMsg(v0, @selector(setUpdated:), 0);
    if (!r557) goto label_0x290e54;
    r560 = DYMsg(r556, @selector(setUnboundTeams:), 0);
    r561 = DYMsg(r556, @selector(setUnboundTime:), 0);
    r562 = DYMsg(r556, @selector(setProfiles:), (*DYVal(r51)));
    r563 = DYMsg(r556, @selector(setStatus:), @"正在接收本场 PK 贡献与成员名单");

label_0x290e8c: ;
    goto label_0x28de84;
    r564 = DYMsg(1, @selector(seatTime));
    if (v8 < r564) goto label_0x290074;

label_0x290ec8: ;
    r565 = DYMsg(1, @selector(battle));
    if (!r565) goto label_0x290f04;
    r566 = DYMsg(1, @selector(battle));
    r567 = DYMsg(1, @selector(retireBattle:), r566);
    r568 = DYMsg(1, @selector(setStrictBoundary:), 1);

label_0x290f04: ;
    if (!r545) goto label_0x290fc0;
    r569 = DYMsg(@"contribution", @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x660, 16);
    if (!r569) goto label_0x290f84;

label_0x290f30: ;

label_0x290f34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x290f44;
    r570 = DYCallSDK(objc_enumerationMutation, @"contribution");

label_0x290f44: ;
    r571 = DYMsg(v0, @selector(retired));
    r572 = DYMsg(r571, @selector(removeObject:), v8[0]);
    if ((0 + 1) < r569) goto label_0x290f34;
    r573 = DYMsg(@"contribution", @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x660, 16);
    if (r573) goto label_0x290f30;
    if (((0 + 1) & 1)) goto label_0x290fc4;

label_0x290f90: ;
    r574 = DYMsg(v0, @selector(cacheFinalSnapshot));
    if (((0 + 1) & 1)) goto label_0x290fc8;

label_0x290f9c: ;
    if (w8 != 1) goto label_0x291010;
    r575 = DYMsg(v8[0], @selector(active));
    if (!(r575 & 1)) goto label_0x291018;
    goto label_0x291040;

label_0x290fc0: ;
    if (!((0 + 1) & 1)) goto label_0x290f90;

label_0x290fc4: ;
    if (!((0 + 1) & 1)) goto label_0x290f9c;
    r576 = DYMsg(v8[0], @selector(clearFinalSnapshot));
    r577 = DYMsg(v8[0], @selector(setSeats:), 0);
    r578 = DYMsg(v8[0], @selector(setTeamScores:), 0);
    r579 = DYMsg(v8[0], @selector(setSeatTime:), 0);
    r580 = DYMsg(v8[0], @selector(setSettled:), 0);
    r581 = DYMsg(v8[0], @selector(setBattleRooms:), 0);
    r582 = DYMsg(v8[0], @selector(setBoundBattle:), 0);
    r583 = DYMsg(v8[0], @selector(setBattleStartTime:), 0);
    goto label_0x291018;

label_0x291010: ;
    r584 = DYMsg(v8[0], @selector(setTeams:), 0);
    r585 = DYMsg(v8[0], @selector(setUpdated:), 0);
    r586 = DYMsg(v8[0], @selector(setOpenedTime:), ((r557 != 0) ? DYVal(r557 ) : DYVal(v8)));
    r587 = DYMsg(v8[0], @selector(setArmyTime:), 0);

label_0x291040: ;
    if (!r557) goto label_0x291060;
    r588 = DYMsg(v8[0], @selector(setBattleStartTime:), r557);
    r589 = DYMsg(v8[0], @selector(openedTime));
    r590 = DYMsg(v8[0], @selector(setOpenedTime:), ((r589 < r557) ? DYVal(r589 ) : DYVal(r557)));

label_0x291060: ;
    if ((0 & 1)) goto label_0x2910dc;
    if (!r538) goto label_0x2910a4;
    r591 = DYMsg(v0, @selector(nextBattle));
    r592 = DYMsg((*@"avatarURLs"), @selector(isEqual:), r591);
    if (!r592) goto label_0x2910b0;
    r593 = DYMsg(r592, @selector(nextProfiles));
    goto label_0x2910b8;

label_0x2910a4: ;
    goto label_0x2910b8;

label_0x2910b0: ;

label_0x2910b8: ;
    r594 = DYMsg(v0, @selector(setProfiles:), 0);
    if (!0) goto label_0x2910cc;

label_0x2910cc: ;
    if (!r538) goto label_0x2910dc;

label_0x2910dc: ;
    r595 = DYMsg(v8[0], @selector(nextBattle));
    r596 = DYMsg((*@"avatarURLs"), @selector(isEqual:), r595);
    if (!r596) goto label_0x29110c;
    r597 = DYMsg(v8[0], @selector(setNextBattle:), 0);
    r598 = DYMsg(v8[0], @selector(setNextProfiles:), 0);

label_0x29110c: ;
    if (!r538) goto label_0x2911c8;
    r599 = DYMsg(v8[0], @selector(provisional));
    if ((r538 & 1)) goto label_0x29113c;
    r600 = DYMsg(v8[0], @selector(openedTime));
    r601 = DYMsg(v8[0], @selector(setOpenedTime:), ((r600 < r538) ? DYVal(r600 ) : DYVal(r538)));

label_0x29113c: ;
    r602 = DYMsg(v8[0], @selector(unboundTeams));
    r603 = DYMsg(r602, @selector(count));
    if (!r603) goto label_0x2911c0;
    r604 = DYMsg(0, @selector(unboundTime));
    r605 = DYMsg(0, @selector(openedTime));
    if (r604 < r605) goto label_0x2911c0;
    r606 = DYMsg(v8[0], @selector(strictBoundary));
    if ((r606 & 1)) goto label_0x2911c8;
    r607 = DYMsg(v8[0], @selector(unboundTeams));
    r608 = DYMsg(v8[0], @selector(setTeams:), r607);
    r609 = DYMsg(v8[0], @selector(unboundTime));
    r610 = DYMsg(v8[0], @selector(setArmyTime:), r609);
    r611 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r612 = DYMsg(v8[0], @selector(setUpdated:), r611);
    r613 = DYMsg(v8[0], @selector(setUnboundTeams:), 0);
    r614 = DYMsg(v8[0], @selector(setUnboundTime:), 0);
    r615 = DYMsg(v8[0], @selector(setProvisional:), 0);
    if (((0 + 1) & 1)) goto label_0x2911fc;
    r616 = DYMsg(v8[0], @selector(battle));
    if (r616) goto label_0x291204;
    r617 = DYMsg(v8[0], @selector(setBattle:), (*@"avatarURLs"));

label_0x291204: ;
    r618 = DYMsg(v8[0], @selector(setActive:), r538);
    r619 = DYMsg(v8[0], @selector(stateTime));
    r620 = DYMsg(v8[0], @selector(setStateTime:), ((r619 > v8) ? DYVal(r619 ) : DYVal(v8)));
    r621 = DYMsg(v8[0], @selector(recordBattleReferences:), @"contribution");
    if (!(r538 & 1)) goto label_0x29128c;
    r622 = DYMsg(v8[0], @selector(teams));
    r623 = DYMsg(v8[0], @selector(seats));
    r624 = hook_or_fn_0x291620(r622, r623, @"contribution");
    r625 = DYMsg(v8[0], @selector(setTeams:), r624);
    goto label_0x2912ac;

label_0x29128c: ;
    r626 = DYMsg(v0, @selector(setSeats:), 0);
    r627 = DYMsg(v8[0], @selector(setTeamScores:), 0);
    r628 = DYMsg(v8[0], @selector(retireBattle:), (*@"avatarURLs"));
    r629 = DYMsg(v8[0], @selector(setStatus:), @"当前没有可确认的进行中 PK");

label_0x2912b4: ;
    goto label_0x2902d4;

label_0x2912bc: ;
    r630 = DYMsg(v0, @selector(unboundTeams));
    goto label_0x2903d4;

label_0x2912d4: ;

label_0x28de2c: ;
label_0x28de48: ;
label_0x28de84: ;
label_0x28de88: ;
label_0x28de90: ;
label_0x28e0b0: ;
label_0x28e0cc: ;
label_0x28e13c: ;
label_0x28e190: ;
label_0x28e1b0: ;
label_0x28e1d8: ;
label_0x28e1f8: ;
label_0x28e6d0: ;
label_0x28e6e4: ;
label_0x28e84c: ;
label_0x28e890: ;
label_0x28e910: ;
label_0x28e94c: ;
label_0x28e96c: ;
label_0x28e99c: ;
label_0x28ead4: ;
label_0x28eae0: ;
label_0x28eaec: ;
label_0x28ebd8: ;
label_0x28ed4c: ;
label_0x28ed7c: ;
label_0x28edd0: ;
label_0x28eef0: ;
label_0x28ef30: ;
label_0x28ef84: ;
label_0x28ef90: ;
label_0x28efa8: ;
label_0x28efc0: ;
label_0x28f070: ;
label_0x28f078: ;
label_0x28f088: ;
label_0x28f08c: ;
label_0x28f190: ;
label_0x28f280: ;
label_0x28f2a8: ;
label_0x28f2f4: ;
label_0x28f344: ;
label_0x28f39c: ;
label_0x28f4b4: ;
label_0x28f4c8: ;
label_0x28f4f4: ;
label_0x28f6d4: ;
label_0x28f79c: ;
label_0x28f804: ;
label_0x28f8b4: ;
label_0x28f964: ;
label_0x28f974: ;
label_0x28f9e4: ;
label_0x28fa04: ;
label_0x28fa0c: ;
label_0x28fa90: ;
label_0x28faa4: ;
label_0x28fabc: ;
label_0x28faf0: ;
label_0x28fb08: ;
label_0x28fbb0: ;
label_0x28fbcc: ;
label_0x28fd30: ;
label_0x28fd94: ;
label_0x28fe34: ;
label_0x28fe9c: ;
label_0x28fea0: ;
label_0x28fea8: ;
label_0x28feec: ;
label_0x28ff84: ;
label_0x28ffb4: ;
label_0x290070: ;
label_0x290114: ;
label_0x290218: ;
label_0x2902ac: ;
label_0x2902d4: ;
label_0x2904e8: ;
label_0x290508: ;
label_0x290558: ;
label_0x2906bc: ;
label_0x2906d4: ;
label_0x290768: ;
label_0x290780: ;
label_0x2907f0: ;
label_0x290948: ;
label_0x290960: ;
label_0x290984: ;
label_0x290990: ;
label_0x290a08: ;
label_0x290a18: ;
label_0x290a28: ;
label_0x290a2c: ;
label_0x290a4c: ;
label_0x290b54: ;
label_0x290c18: ;
label_0x290c50: ;
label_0x290d40: ;
label_0x290dc4: ;
label_0x290dfc: ;
label_0x290e54: ;
label_0x290e90: ;
label_0x290ea0: ;
label_0x290eb0: ;
label_0x290f84: ;
label_0x290fc8: ;
label_0x291018: ;
label_0x2911c0: ;
label_0x2911c8: ;
label_0x2911fc: ;
label_0x2912ac: ;
    return (BOOL)DYVal();
}

// [0x2912d8..0x2912dc]
- (id)battle {
    return self->_battle;
}

// [0x2912dc..0x2912e0]
- (void)setBattle:(id)battle {
    self->_battle = battle;
    return;
}

// [0x2912e0..0x2912e4]
- (id)status {
    return self->_status;
}

// [0x2912e4..0x2912e8]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x2912e8..0x2912ec]
- (id)teams {
    return self->_teams;
}

// [0x2912ec..0x2912f0]
- (void)setTeams:(id)teams {
    self->_teams = teams;
    return;
}

// [0x2912f0..0x2912f4]
- (BOOL)settled {
    return self->_settled;
}

// [0x2912f4..0x2912f8]
- (void)setSettled:(BOOL)settled {
    self->_settled = settled;
    return;
}

// [0x2912f8..0x2912fc]
- (id)seats {
    return self->_seats;
}

// [0x2912fc..0x291300]
- (void)setSeats:(id)seats {
    self->_seats = seats;
    return;
}

// [0x291300..0x291304]
- (id)teamScores {
    return self->_teamScores;
}

// [0x291304..0x291308]
- (void)setTeamScores:(id)teamScores {
    self->_teamScores = teamScores;
    return;
}

// [0x291308..0x29130c]
- (id)updated {
    return self->_updated;
}

// [0x29130c..0x291328]
- (void)setUpdated:(id)updated {
    self->_updated = updated;
    return;
}

// [0x291328..0x29132c]
- (id)profiles {
    return self->_profiles;
}

// [0x29132c..0x291330]
- (void)setProfiles:(id)profiles {
    self->_profiles = profiles;
    return;
}

// [0x291330..0x291334]
- (id)boundBattle {
    return self->_boundBattle;
}

// [0x291334..0x291338]
- (void)setBoundBattle:(id)boundBattle {
    self->_boundBattle = boundBattle;
    return;
}

// [0x291338..0x29133c]
- (NSUInteger)battleStartTime {
    return self->_battleStartTime;
}

// [0x29133c..0x291340]
- (void)setBattleStartTime:(NSUInteger)battleStartTime {
    self->_battleStartTime = battleStartTime;
    return;
}

// [0x291340..0x291344]
- (id)pendingFinalTeams {
    return self->_pendingFinalTeams;
}

// [0x291344..0x291348]
- (void)setPendingFinalTeams:(id)pendingFinalTeams {
    self->_pendingFinalTeams = pendingFinalTeams;
    return;
}

// [0x291348..0x29134c]
- (id)pendingFinalSeats {
    return self->_pendingFinalSeats;
}

// [0x29134c..0x291350]
- (void)setPendingFinalSeats:(id)pendingFinalSeats {
    self->_pendingFinalSeats = pendingFinalSeats;
    return;
}

// [0x291350..0x291354]
- (id)pendingFinalProfiles {
    return self->_pendingFinalProfiles;
}

// [0x291354..0x291358]
- (void)setPendingFinalProfiles:(id)pendingFinalProfiles {
    self->_pendingFinalProfiles = pendingFinalProfiles;
    return;
}

// [0x291358..0x29135c]
- (id)battleRooms {
    return self->_battleRooms;
}

// [0x29135c..0x291378]
- (void)setBattleRooms:(id)battleRooms {
    self->_battleRooms = battleRooms;
    return;
}

// [0x291378..0x29137c]
- (NSUInteger)seatTime {
    return self->_seatTime;
}

// [0x29137c..0x291380]
- (void)setSeatTime:(NSUInteger)seatTime {
    self->_seatTime = seatTime;
    return;
}

// [0x291380..0x291384]
- (id)nextProfiles {
    return self->_nextProfiles;
}

// [0x291384..0x291388]
- (void)setNextProfiles:(id)nextProfiles {
    self->_nextProfiles = nextProfiles;
    return;
}

// [0x291388..0x29138c]
- (id)nextBattle {
    return self->_nextBattle;
}

// [0x29138c..0x291390]
- (void)setNextBattle:(id)nextBattle {
    self->_nextBattle = nextBattle;
    return;
}

// [0x291390..0x291394]
- (NSUInteger)stateTime {
    return self->_stateTime;
}

// [0x291394..0x291398]
- (void)setStateTime:(NSUInteger)stateTime {
    self->_stateTime = stateTime;
    return;
}

// [0x291398..0x29139c]
- (NSUInteger)armyTime {
    return self->_armyTime;
}

// [0x29139c..0x2913a0]
- (void)setArmyTime:(NSUInteger)armyTime {
    self->_armyTime = armyTime;
    return;
}

// [0x2913a0..0x2913a4]
- (NSUInteger)openedTime {
    return self->_openedTime;
}

// [0x2913a4..0x2913a8]
- (void)setOpenedTime:(NSUInteger)openedTime {
    self->_openedTime = openedTime;
    return;
}

// [0x2913a8..0x2913ac]
- (BOOL)active {
    return self->_active;
}

// [0x2913ac..0x2913b0]
- (void)setActive:(BOOL)active {
    self->_active = active;
    return;
}

// [0x2913b0..0x2913b4]
- (BOOL)strictBoundary {
    return self->_strictBoundary;
}

// [0x2913b4..0x2913b8]
- (void)setStrictBoundary:(BOOL)strictBoundary {
    self->_strictBoundary = strictBoundary;
    return;
}

// [0x2913b8..0x2913bc]
- (BOOL)provisional {
    return self->_provisional;
}

// [0x2913bc..0x2913c0]
- (void)setProvisional:(BOOL)provisional {
    self->_provisional = provisional;
    return;
}

// [0x2913c0..0x2913c4]
- (id)unboundTeams {
    return self->_unboundTeams;
}

// [0x2913c4..0x2913c8]
- (void)setUnboundTeams:(id)unboundTeams {
    self->_unboundTeams = unboundTeams;
    return;
}

// [0x2913c8..0x2913cc]
- (NSUInteger)unboundTime {
    return self->_unboundTime;
}

// [0x2913cc..0x2913d0]
- (void)setUnboundTime:(NSUInteger)unboundTime {
    self->_unboundTime = unboundTime;
    return;
}

// [0x2913d0..0x2913d4]
- (id)retired {
    return self->_retired;
}

// [0x2913d4..0x2913f0]
- (void)setRetired:(id)retired {
    self->_retired = retired;
    return;
}


@end
