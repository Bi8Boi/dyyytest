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
    r1 = [(id)*(arg0 + 0x20) opened];
    if (!r1) goto label_0x288840;
    r2 = [(id)*(arg0 + 0x20) push];
    if (r2 == *(arg0 + 0x28)) goto label_0x288838;
    return *(arg0 + 0x20);
    r3 = [(id)*(arg0 + 0x20) tick];

label_0x288840: ;
    return *(arg0 + 0x20);

label_0x288838: ;
    return (DYVal)DYVal();
}

// [0x28884c..0x28888c]
DYVal hook_or_fn_0x28884c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x28887c;
    r1 = [(id)*(arg0 + 0x20) tick];
    goto label_0x288880;
    r2 = [(id)arg1 invalidate];

label_0x288880: ;
    return arg1;

label_0x28887c: ;
    return (DYVal)DYVal();
}

// [0x28888c..0x2888d0]
DYVal hook_or_fn_0x28888c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bb51, arg2, arg3);
    r2 = [(id)r1 removeFromSuperview];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bb51, 0, 1);
    return arg0;
}

// [0x2888d0..0x2889b4] // Refs: NSRunLoop, NSThread, NSTimer
DYVal hook_or_fn_0x2888d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v4;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x28891c;
    r2 = hook_or_fn_0x2889b4(r1, arg1, arg2, arg3);
    if (g_data_0x88e610 != -1) goto label_0x28899c;

label_0x2888f8: ;
    r3 = hook_or_fn_0x2898c0();
    if (!r3) goto label_0x288930;
    r4 = [(id)g_data_0x88e618 invalidate];
    g_data_0x88e618 = 0;
    goto label_0x288994;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x28ac14);

label_0x288930: ;
    if (!v0) goto label_0x28893c;
    return v0;

label_0x28893c: ;
    r5 = [NSTimer timerWithTimeInterval:1 repeats:__global_block_0x289944 block:v4];
    g_data_0x88e618 = r5;
    r6 = [NSRunLoop mainRunLoop];
    r7 = [(id)r6 addTimer:g_data_0x88e618 forMode:(*NSRunLoopCommonModes)];

label_0x288994: ;
    return v0;

label_0x28899c: ;
    r8 = DY_SDK_CALL(dispatch_once, 0x88e610, __global_block_0x2899a8);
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
    r1 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEMaskWindow"), @selector(hitTest:withEvent:), arg2, arg3);
    if (!r1) goto label_0x288a30;
    r2 = DY_SDK_CALL(method_getArgumentType, r1, 2, &local_0x640, 128);
    r3 = DY_SDK_CALL(method_getArgumentType, r1, 3, &local_0x590, 24);
    r4 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"AWEMaskWindow"), @selector(hitTest:withEvent:), 64, 4);
    if (!r4) goto label_0x288a50;
    r5 = DY_SDK_CALL(memcmp, &local_0x640, "{CGPoint=dd}", 13, 4);
    if (r5) goto label_0x288a50;
    if (0 == 64) goto label_0x2897c4;

label_0x288a50: ;
    if (g_data_0x88bb58) goto label_0x288a78;
    r6 = [NSMutableSet new];
    g_data_0x88bb58 = r6;
    r7 = [@[@"LynxView", @"LynxListContainerView"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x640 count:16];
    if (!r7) goto label_0x288c78;

label_0x288ab8: ;

label_0x288abc: ;
    if ((*v8) == (*r7)) goto label_0x288adc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"LynxView", @"LynxListContainerView"]);

label_0x288adc: ;
    r9 = [@[@"didMoveToWindow", @"layoutSubviews"] countByEnumeratingWithState:&local_0x590 objects:&local_0x510 count:16];
    if (!r9) goto label_0x288c50;

label_0x288b18: ;

label_0x288b1c: ;
    if ((*0) == (*0)) goto label_0x288b34;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@"didMoveToWindow", @"layoutSubviews"]);

label_0x288b34: ;
    r11 = [NSString stringWithFormat:@"%@.%@"];
    r12 = [(id)g_data_0x88bb58 containsObject:r11];
    if ((r12 & 1)) goto label_0x288c2c;
    r13 = DY_SDK_CALL(NSSelectorFromString, 0[0], r11);
    r14 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, v8[v10]), r13, 118, 2);
    if (!r14) goto label_0x288c2c;
    r15 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x608, r13, 118, 2);
    r16 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, v8[v10]), r13, r15, (&local_0x5d8 + 0x18));
    r17 = [@"liveAnalysis.audience." stringByAppendingString:r11];
    r18 = hook_or_fn_0x19213c(r17, r16, r11, (&local_0x5d8 + 0x18));
    if (!r16) goto label_0x288c20;
    r19 = [(id)g_data_0x88bb58 addObject:r11];
    goto label_0x288c24;
    r20 = DY_SDK_CALL(imp_removeBlock, r15, r16, r11, (&local_0x5d8 + 0x18));

label_0x288c24: ;
    r21 = __Block_object_dispose(&local_0x5d8, 8);
    if ((0 + 1) < r9) goto label_0x288b1c;
    r22 = [@[@"didMoveToWindow", @"layoutSubviews"] countByEnumeratingWithState:&local_0x590 objects:&local_0x510 count:16];
    if (r22) goto label_0x288b18;

label_0x288c50: ;
    if ((v10 + 1) < v8) goto label_0x288abc;
    r23 = [@[@"LynxView", @"LynxListContainerView"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x640 count:16];
    if (r23) goto label_0x288ab8;

label_0x288c78: ;
    r24 = [@[@"viewDidAppear:", @"viewWillDisappear:"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x640 count:16];
    if (!r24) goto label_0x288dcc;

label_0x288cdc: ;

label_0x288ce0: ;
    if ((*v8) == (*v8)) goto label_0x288cf0;
    r25 = DY_SDK_CALL(objc_enumerationMutation, @[@"viewDidAppear:", @"viewWillDisappear:"]);

label_0x288cf0: ;
    r26 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r27 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r26);
    if (!r27) goto label_0x288d18;
    r28 = DY_SDK_CALL(method_getArgumentType, r27, 2, &local_0x590, 12);
    r29 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r26, 118, 3);
    if (!r29) goto label_0x288db4;
    if (0 == 0x63) goto label_0x288d38;
    if (0 != 0x42) goto label_0x288db4;

label_0x288d38: ;
    r30 = [v8[0] isEqual:@"viewDidAppear:"];
    r31 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x608, @"viewDidAppear:");
    r32 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r26, r31, (&local_0x510 + 0x18));
    if ((r32 & 1)) goto label_0x288db0;
    r33 = DY_SDK_CALL(imp_removeBlock, r31, r26, r31, (&local_0x510 + 0x18));
    r34 = __Block_object_dispose(&local_0x510, 8, r31, (&local_0x510 + 0x18));
    if ((0 + 1) < r24) goto label_0x288ce0;
    r35 = [@[@"viewDidAppear:", @"viewWillDisappear:"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x640 count:16];
    if (r35) goto label_0x288cdc;

label_0x288dcc: ;
    r36 = DY_SDK_CALL(NSSelectorFromString, @"viewDidLayoutSubviews");
    r37 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r36, 118, 2);
    if (!r37) goto label_0x288e4c;
    r38 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x5d8, r36, 118, 2);
    r39 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r36, r38, (&local_0x510 + 0x18));
    if ((r39 & 1)) goto label_0x288e48;
    r40 = DY_SDK_CALL(imp_removeBlock, r38, r36, r38, (&local_0x510 + 0x18));
    r41 = __Block_object_dispose(&local_0x510, 8, r38, (&local_0x510 + 0x18));

label_0x288e4c: ;
    r42 = [@[@"container:didFinishLoadWithURL:", @"containerDidPageReady:sourceParam:"] countByEnumeratingWithState:&local_0x590 objects:&local_0x510 count:16];
    if (!r42) goto label_0x288f8c;

label_0x288e94: ;

label_0x288e98: ;
    if ((*0) == (*0)) goto label_0x288ea8;
    r43 = DY_SDK_CALL(objc_enumerationMutation, @[@"container:didFinishLoadWithURL:", @"containerDidPageReady:sourceParam:"]);

label_0x288ea8: ;
    r44 = DY_SDK_CALL(NSSelectorFromString, 0[0]);
    r45 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r44, 118, 4);
    if (!r45) goto label_0x288f74;
    r46 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r44, 118, 4);
    r47 = DY_SDK_CALL(method_getArgumentType, r46, 2, &local_0x500, 16);
    r48 = DY_SDK_CALL(method_getArgumentType, r46, 3, &local_0x4f0, 16);
    if (0 != 64) goto label_0x288f74;
    if (0 != 64) goto label_0x288f74;
    r49 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x4a0, 3, &local_0x4f0, 16);
    r50 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"), r44, r49, (&local_0x4d0 + 0x18));
    if ((r50 & 1)) goto label_0x288f6c;
    r51 = DY_SDK_CALL(imp_removeBlock, r49, r44, r49, (&local_0x4d0 + 0x18));

label_0x288f6c: ;
    r52 = __Block_object_dispose(&local_0x4d0, 8);
    if ((0 + 1) < r42) goto label_0x288e98;
    r53 = [@[@"container:didFinishLoadWithURL:", @"containerDidPageReady:sourceParam:"] countByEnumeratingWithState:&local_0x590 objects:&local_0x510 count:16];
    if (r53) goto label_0x288e94;
    r54 = DY_SDK_CALL(NSSelectorFromString, @"setContentOffset:", 8, &local_0x590, &local_0x510);
    r55 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperCollectionView"), r54, &local_0x590, &local_0x510);
    if (!r55) goto label_0x288fcc;
    r56 = DY_SDK_CALL(method_getArgumentType, r55, 2, &local_0x640, 80);
    r57 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperCollectionView"), r54, 118, 3);
    if (!r57) goto label_0x289048;
    r58 = DY_SDK_CALL(memcmp, &local_0x640, "{CGPoint=dd}", 13, 3);
    if (r58) goto label_0x289048;
    r59 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x2f0, "{CGPoint=dd}", 13, 3);
    r60 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperCollectionView"), r54, r59, (&local_0x510 + 0x18));
    if ((r60 & 1)) goto label_0x289044;
    r61 = DY_SDK_CALL(imp_removeBlock, r59, r54, r59, (&local_0x510 + 0x18));
    r62 = __Block_object_dispose(&local_0x510, 8, r59, (&local_0x510 + 0x18));
    r63 = [@[@"iesHYControllerDidFinishLoad:", @"iesHYControllerWillDismiss:", @"iesHYControllerDidDismiss:", @"puzzleHybridPopControllerDismissedWithObject:"] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x420 count:16];
    if (!r63) goto label_0x289150;

label_0x289094: ;

label_0x289098: ;
    if ((*v8) == (*&local_0x510)) goto label_0x2890a8;
    r64 = DY_SDK_CALL(objc_enumerationMutation, @[@"iesHYControllerDidFinishLoad:", @"iesHYControllerWillDismiss:", @"iesHYControllerDidDismiss:", @"puzzleHybridPopControllerDismissedWithObject:"]);

label_0x2890a8: ;
    r65 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r66 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r65, 118, 3);
    if (!r66) goto label_0x289134;
    r67 = [v8[0] isEqual:@"iesHYControllerDidFinishLoad:"];
    r68 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x278, r65, @"iesHYControllerDidFinishLoad:", 3);
    r69 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r65, r68, (&local_0x510 + 0x18));
    if ((r69 & 1)) goto label_0x289130;
    r70 = DY_SDK_CALL(imp_removeBlock, r68, r65, r68, (&local_0x510 + 0x18));
    r71 = __Block_object_dispose(&local_0x510, 8, r68, (&local_0x510 + 0x18));
    if ((0 + 1) < r63) goto label_0x289098;
    r72 = [@[@"iesHYControllerDidFinishLoad:", @"iesHYControllerWillDismiss:", @"iesHYControllerDidDismiss:", @"puzzleHybridPopControllerDismissedWithObject:"] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x420 count:16];
    if (r72) goto label_0x289094;

label_0x289150: ;
    r73 = DY_SDK_CALL(NSSelectorFromString, @"openHybridURL:fromInside:");
    r74 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73);
    if (!r74) goto label_0x289170;
    r75 = DY_SDK_CALL(method_getArgumentType, r74, 3, (v29 - 0xb0), 16);
    r76 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, 64, 4);
    if (((w8 != 64) ? 0 : r76) != 1) goto label_0x2891f4;
    r77 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x248, r73, 64, 4);
    r78 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, r77, (&local_0x510 + 0x18));
    if ((r78 & 1)) goto label_0x289270;
    r79 = DY_SDK_CALL(imp_removeBlock, r77, r73, r77, (&local_0x510 + 0x18));
    goto label_0x289270;
    r80 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, 64, 4);
    if (!r80) goto label_0x289274;
    if (&local_0x510 == 0x63) goto label_0x289214;
    if (&local_0x510 != 0x42) goto label_0x289274;
    r81 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x218, r73, 64, 4);
    r82 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r73, r81, (&local_0x510 + 0x18));
    if ((r82 & 1)) goto label_0x289270;
    r83 = DY_SDK_CALL(imp_removeBlock, r81, r73, r81, (&local_0x510 + 0x18));
    r84 = __Block_object_dispose(&local_0x510, 8, r81, (&local_0x510 + 0x18));

label_0x289274: ;
    r85 = DY_SDK_CALL(NSSelectorFromString, @"showAudienceRankListWithCustomParam:");
    r86 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r85, 64, 3);
    if (!r86) goto label_0x2892f0;
    r87 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x1e8, r85, 64, 3);
    r88 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r85, r87, (&local_0x510 + 0x18));
    if ((r88 & 1)) goto label_0x2892ec;
    r89 = DY_SDK_CALL(imp_removeBlock, r87, r85, r87, (&local_0x510 + 0x18));
    r90 = __Block_object_dispose(&local_0x510, 8, r87, (&local_0x510 + 0x18));

label_0x2892f0: ;
    r91 = DY_SDK_CALL(NSSelectorFromString, @"showLynxAudienceListWith:customParam:useKrossRouter:");
    r92 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r91);
    if (!r92) goto label_0x28934c;
    r93 = DY_SDK_CALL(method_getArgumentType, r92, 2, &local_0x590, 16);
    r94 = DY_SDK_CALL(method_getArgumentType, r92, 3, &local_0x5d8, 16);
    r95 = DY_SDK_CALL(method_getArgumentType, r92, 4, &local_0x608, 16);
    r96 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r91, 64, 5);
    if (((0 != 0x71) ? 0 : r96) != 1) goto label_0x2893e8;
    if (0 != 64) goto label_0x2893e8;
    if (0 == 0x63) goto label_0x289390;
    if (0 != 0x42) goto label_0x2893e8;
    r97 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x1b8, r91, 64, 5);
    r98 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r91, r97, (&local_0x510 + 0x18));
    if ((r98 & 1)) goto label_0x2893e4;
    r99 = DY_SDK_CALL(imp_removeBlock, r97, r91, r97, (&local_0x510 + 0x18));
    r100 = __Block_object_dispose(&local_0x510, 8, r97, (&local_0x510 + 0x18));
    r101 = [@[@"showAudienceRankList", @"componentUnmount"] countByEnumeratingWithState:&local_0x170 objects:&local_0x3a0 count:16];
    if (!r101) goto label_0x2894e0;

label_0x289434: ;

label_0x289438: ;
    if ((*v8) == (*&local_0x510)) goto label_0x289448;
    r102 = DY_SDK_CALL(objc_enumerationMutation, @[@"showAudienceRankList", @"componentUnmount"]);

label_0x289448: ;
    r103 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r104 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r103, 118, 2);
    if (!r104) goto label_0x2894c4;
    r105 = [v8[0] isEqual:@"showAudienceRankList"];
    r106 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x138, r103, @"showAudienceRankList", 2);
    r107 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceRankListSwiftFragment"), r103, r106, (&local_0x510 + 0x18));
    if ((r107 & 1)) goto label_0x2894c0;
    r108 = DY_SDK_CALL(imp_removeBlock, r106, r103, r106, (&local_0x510 + 0x18));
    r109 = __Block_object_dispose(&local_0x510, 8, r106, (&local_0x510 + 0x18));
    if ((0 + 1) < r101) goto label_0x289438;
    r110 = [@[@"showAudienceRankList", @"componentUnmount"] countByEnumeratingWithState:&local_0x170 objects:&local_0x3a0 count:16];
    if (r110) goto label_0x289434;
    r111 = [@{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"} countByEnumeratingWithState:&local_0xf0 objects:&local_0x320 count:16];
    if (!r111) goto label_0x2895e8;

label_0x28952c: ;

label_0x289530: ;
    if ((*v8) == (*&local_0x510)) goto label_0x289540;
    r112 = DY_SDK_CALL(objc_enumerationMutation, @{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"});

label_0x289540: ;
    r113 = [@{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"} objectForKeyedSubscript:v8[0]];
    r114 = DY_SDK_CALL(NSSelectorFromString, r113, v8[0]);
    r115 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, v8[0]), r114, 118, 3);
    if (!r115) goto label_0x2895cc;
    r116 = DY_SDK_CALL(imp_implementationWithBlock, &local_0xc0, r114, 118, 3);
    r117 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, v8[0]), r114, r116, (&local_0x510 + 0x18));
    if ((r117 & 1)) goto label_0x2895c8;
    r118 = DY_SDK_CALL(imp_removeBlock, r116, r114, r116, (&local_0x510 + 0x18));
    r119 = __Block_object_dispose(&local_0x510, 8, r116, (&local_0x510 + 0x18));
    if ((0 + 1) < r111) goto label_0x289530;
    r120 = [@{@"LynxListContainerComponentWrapper": @"setHoldingUI:", @"LynxListViewCellLightLynxUI": @"addLynxUI:"} countByEnumeratingWithState:&local_0xf0 objects:&local_0x320 count:16];
    if (r120) goto label_0x28952c;

label_0x2895e8: ;
    r121 = DY_SDK_CALL(NSSelectorFromString, @"listWillReuseNode:withItemKey:");
    r122 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"LynxUIOwner"), r121);
    if (!r122) goto label_0x28961c;
    r123 = DY_SDK_CALL(method_getArgumentType, r122, 2, &local_0x4a0, 16);
    r124 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"LynxUIOwner"), r121, 118, 4);
    if (((0 != 0x71) ? 0 : r124) != 1) goto label_0x289694;
    r125 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x90, r121, 118, 4);
    r126 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"LynxUIOwner"), r121, r125, (&local_0x510 + 0x18));
    if ((r126 & 1)) goto label_0x289690;
    r127 = DY_SDK_CALL(imp_removeBlock, r125, r121, r125, (&local_0x510 + 0x18));
    r128 = __Block_object_dispose(&local_0x510, 8, r125, (&local_0x510 + 0x18));

label_0x289694: ;
    r129 = DY_SDK_CALL(NSSelectorFromString, @"setItemKey:");
    r130 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), r129, 118, 3);
    if (!r130) goto label_0x289714;
    r131 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x60, r129, 118, 3);
    r132 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), r129, r131, (&local_0x510 + 0x18));
    if ((r132 & 1)) goto label_0x289710;
    r133 = DY_SDK_CALL(imp_removeBlock, r131, r129, r131, (&local_0x510 + 0x18));
    r134 = __Block_object_dispose(&local_0x510, 8, r131, (&local_0x510 + 0x18));

label_0x289714: ;
    r135 = DY_SDK_CALL(NSSelectorFromString, @"setItemKey:requestReset:");
    r136 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), r135);
    if (!r136) goto label_0x289738;
    r137 = DY_SDK_CALL(method_getArgumentType, r136, 3, &local_0x4d0, 16);
    r138 = hook_or_fn_0x289a2c(DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), r135, 118, 4);
    if (!r138) goto label_0x2897b0;
    if (0 == 0x63) goto label_0x289758;
    if (0 != 0x42) goto label_0x2897b0;
    r139 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x30, r135, 118, 4);
    r140 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), r135, r139, (&local_0x510 + 0x18));
    if ((r140 & 1)) goto label_0x2897ac;
    r141 = DY_SDK_CALL(imp_removeBlock, r139, r135, r139, (&local_0x510 + 0x18));
    r142 = __Block_object_dispose(&local_0x510, 8, r139, (&local_0x510 + 0x18));
    if ((*stack_chk_guard) != &local_0x510) goto label_0x28984c;
    return r142;
    r143 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), 8, r139, (&local_0x510 + 0x18));
    r144 = DY_SDK_CALL(class_getInstanceMethod, r143, r135, r139, (&local_0x510 + 0x18));
    if (!r144) goto label_0x288a50;
    r145 = DY_SDK_CALL(method_getImplementation, r144, r135, r139, (&local_0x510 + 0x18));
    if (!r145) goto label_0x288a50;
    r146 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x510, r135, r139, (&local_0x510 + 0x18));
    r147 = hook_or_fn_0x289cbc(DY_SDK_CALL(NSClassFromString, @"LynxUIComponent"), r135, r146, ((v29 - 0xb0) + 0x18));
    if ((r147 & 1)) goto label_0x289844;
    r148 = DY_SDK_CALL(imp_removeBlock, r146, r135, r146, ((v29 - 0xb0) + 0x18));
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
    r1 = [@[@"LynxView.didMoveToWindow", @"LynxView.layoutSubviews", @"LynxListContainerView.layoutSubviews", @"BDXPopupViewController.viewDidLayoutSubviews", @"IESLiveAudienceRankListSwiftFragment.showAudienceRankList"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x28992c;

label_0x2898f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x289908;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"LynxView.didMoveToWindow", @"LynxView.layoutSubviews", @"LynxListContainerView.layoutSubviews", @"BDXPopupViewController.viewDidLayoutSubviews", @"IESLiveAudienceRankListSwiftFragment.showAudienceRankList"]);
    r3 = [(id)g_data_0x88bb60 containsObject:(*v8)[0]];
    if (!r3) goto label_0x289930;
    if ((0 + 1) < r1) goto label_0x2898fc;
    r4 = [@[@"LynxView.didMoveToWindow", @"LynxView.layoutSubviews", @"LynxListContainerView.layoutSubviews", @"BDXPopupViewController.viewDidLayoutSubviews", @"IESLiveAudienceRankListSwiftFragment.showAudienceRankList"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x2898f8;

label_0x28992c: ;
    if ((*stack_chk_guard) != v8) goto label_0x289940;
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
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (r3) goto label_0x28999c;
    r4 = hook_or_fn_0x2889b4(r2, arg1, arg2, arg3);
    r5 = hook_or_fn_0x2898c0(r4, arg1, arg2, arg3);
    if (!r5) goto label_0x28999c;
    r6 = [(id)arg1 invalidate];
    g_data_0x88e618 = 0;

label_0x28999c: ;
    return arg1;

label_0x289988: ;
    return (DYVal)DYVal();
}

// [0x2899a8..0x289a0c] // GlobalBlock struct @ 0x745240 | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x2899a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [NSOperationQueue mainQueue];
    r3 = [(id)r1 addObserverForName:(*UIApplicationDidBecomeActiveNotification) object:0 queue:r2 usingBlock:__global_block_0x289a0c];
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
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x289a8c;
    r2 = DY_SDK_CALL(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    if (cond != 0) goto label_0x289a88;
    r3 = DY_SDK_CALL(method_getReturnType, r1, &local_0x0, 24, arg3);
    goto label_0x289a8c;

label_0x289a88: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x289a9c;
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
    r1 = ((*stack_chk_guard)[0x8][0x18])(arg1, arg1, arg2, v30);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x289c68;
    r3 = [(id)g_data_0x88e608 count];
    if (!r3) goto label_0x289c68;
    r4 = hook_or_fn_0x285110(r3, arg1, arg2, v30);
    if (!(r4 & 1)) goto label_0x289c68;
    r5 = (@selector(iconOnlyMode))(arg1, arg1, arg2, v30);
    if (!r5) goto label_0x289c90;
    if (r5 == r1) goto label_0x289c90;
    r6 = [(id)g_data_0x88e608 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x289c50;

label_0x289b5c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x289b6c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x289b6c: ;
    r9 = [v8[0] fallback];
    r10 = [v8[0] stopped];
    if ((r10 & 1)) goto label_0x289c34;
    if (!r9) goto label_0x289c34;
    r11 = [(id)r9 window];
    if (r11 != arg1) goto label_0x289c30;
    r12 = hook_or_fn_0x285d9c(r9, arg1);
    if (!r12) goto label_0x289c30;
    r13 = [v8[0] revision];
    if (r13 != g_data_0x88e660) goto label_0x289c30;
    r14 = [v8[0] owner];
    r15 = hook_or_fn_0x191df0(r14, arg1);
    r16 = [(id)r14 isEqual:((r15 == 0) ? @"" : r15)];
    if (!r16) goto label_0x289c28;
    r17 = [(id)r16 isDescendantOfView:r9];
    if ((r17 & 1)) goto label_0x289c9c;
    goto label_0x289c34;
    if ((0 + 1) < r7) goto label_0x289b60;
    r18 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r18) goto label_0x289b5c;
    goto label_0x289cb0;
    if ((*stack_chk_guard) != r17) goto label_0x289cb8;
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
    r1 = DY_SDK_CALL(NSStringFromClass, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(NSStringFromSelector, arg1, arg1, arg2, arg3);
    r3 = [NSString stringWithFormat:@"%@.%@"];
    if (g_data_0x88bb60) goto label_0x289d58;
    r4 = [NSMutableSet new];
    g_data_0x88bb60 = r4;
    r5 = [(id)g_data_0x88bb60 containsObject:r3];
    if ((r5 & 1)) goto label_0x289da4;
    r6 = hook_or_fn_0x190c48(arg0, arg1, arg2, arg3);
    r7 = [@"liveAnalysis.audience." stringByAppendingString:r3];
    r8 = hook_or_fn_0x19213c(r7, r6, r3, arg3);
    if (!r6) goto label_0x289da4;
    r9 = [(id)g_data_0x88bb60 addObject:r3];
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
    r1 = ((*stack_chk_guard)[0x8][0x18])(arg1, arg1, v30, arg3);
    r2 = [(id)arg1 window];
    if (!r2) goto label_0x289e70;
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x289f90;
    r4 = hook_or_fn_0x285110(r3, arg1, v30, arg3);
    if (!r4) goto label_0x289f90;
    r5 = [(id)arg1 window];
    if (!r5) goto label_0x289f90;
    if (!arg1) goto label_0x289f8c;

label_0x289e38: ;
    r6 = [UIWindow class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r6);
    if ((r7 & 1)) goto label_0x289f8c;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, DY_SDK_CALL(NSClassFromString, @"LynxView"));
    if ((r8 & 1)) goto label_0x289e78;
    r9 = [(id)arg1 superview];
    if (!r9) goto label_0x289f8c;
    goto label_0x289e38;

label_0x289e70: ;
    r10 = hook_or_fn_0x28a6bc();
    goto label_0x289f94;

label_0x289e78: ;
    r11 = DY_SDK_CALL(objc_getAssociatedObject, r9, 0x88be65);
    if (!r11) goto label_0x289ea4;
    r12 = [(id)r11 stopped];
    if (!r12) goto label_0x289f88;
    r13 = [@[@"url", @"bdx_URL"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r13) goto label_0x289f54;

label_0x289ec8: ;
    if ((*v8) == (*v8)) goto label_0x289ed8;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"url", @"bdx_URL"]);

label_0x289ed8: ;
    r15 = hook_or_fn_0x285f1c(r9, v8[0]);
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x289f10;
    goto label_0x289f2c;

label_0x289f10: ;
    r18 = hook_or_fn_0x285f1c(r15, @"absoluteString");

label_0x289f2c: ;
    r19 = hook_or_fn_0x286560(r18);
    if ((r19 & 1)) goto label_0x289f7c;
    if ((0 + 1) < r13) goto label_0x289ecc;
    r20 = [@[@"url", @"bdx_URL"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r20) goto label_0x289ec8;
    r21 = hook_or_fn_0x285284(r9, &local_0xf, &local_0x10, &local_0x50);
    if (!r21) goto label_0x289f88;
    if (!(0 & 1)) goto label_0x289f88;

label_0x289f7c: ;
    r22 = hook_or_fn_0x28a704(r9, r9);
    if ((*stack_chk_guard) != v8) goto label_0x289fa8;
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
    r1 = [(id)g_data_0x88e608 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r2) goto label_0x28a0a8;

label_0x28a000: ;
    if ((*v8) == g_data_0x88e000) goto label_0x28a010;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x28a010: ;
    r4 = [v8[0] page];
    r5 = [(id)arg1 viewIfLoaded];
    r6 = [(id)r4 isDescendantOfView:r5];
    if (!(r6 & 1)) goto label_0x28a050;
    goto label_0x28a08c;

label_0x28a050: ;
    r7 = [v8[0] sheet];
    r8 = [(id)arg1 viewIfLoaded];
    r9 = [(id)r7 isDescendantOfView:r8];
    if (!(r9 & 1)) goto label_0x28a094;

label_0x28a08c: ;
    r10 = [v8[0] stop];
    if ((0 + 1) < r2) goto label_0x28a004;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r11) goto label_0x28a000;
    r12 = hook_or_fn_0x28a6bc(arg1, &local_0x20, &local_0x60);
    return (v8[0x8][0x18])(arg1, arg2, &local_0x60);
    if (arg0[0x30] != 1) goto label_0x28a0d0;
    r13 = hook_or_fn_0x28a988(arg1, arg2, &local_0x60);
    if ((*stack_chk_guard) != arg0[0x30]) goto label_0x28a0e4;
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x28a234;
    r2 = [(id)arg1 contentOffset];
    if (d0 <= 0.1) goto label_0x28a234;
    r3 = [(id)g_data_0x88e608 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x28a230;

label_0x28a1c4: ;
    if ((*v8) == g_data_0x88e000) goto label_0x28a1d4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] fallback];
    if (!r6) goto label_0x28a21c;
    r7 = [(*v8)[0] sheet];
    r8 = [(id)arg1 isDescendantOfView:r7];
    if (!r8) goto label_0x28a21c;
    r9 = [(*v8)[0] removeFallback];
    r10 = [(*v8)[0] clearRows];
    if ((0 + 1) < r4) goto label_0x28a1c8;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x28a1c4;
    r12 = ((*v8)[0x8][0x18])(arg1, &local_0x0, &local_0x40);
    if ((*stack_chk_guard) != (*v8)[0x8][0x18]) goto label_0x28a254;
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
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88be65, arg2, arg3);
    if (arg0[0x30] != 1) goto label_0x28a438;
    if (!r3) goto label_0x28a430;
    r4 = [(id)r3 stopped];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bb51, arg2, arg3);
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x28a534;
    r2 = [(id)g_data_0x88e608 count];
    if (!r2) goto label_0x28a534;
    r3 = hook_or_fn_0x285f1c(arg1, @"uiHolder", arg2, arg3);
    r4 = hook_or_fn_0x2a1934(r3, @"uiHolder", arg2, arg3);
    r5 = [NSNumber numberWithLongLong:arg2];
    r6 = [(id)r4 objectForKeyedSubscript:r5];
    r7 = hook_or_fn_0x28a618(r6, @"uiHolder", r5, arg3);

label_0x28a534: ;
    r8 = (v8[0x8][0x18])(arg1, arg2, arg3);
    return arg1;
}

// [0x28a554..0x28a5c8] // Refs: NSThread
DYVal hook_or_fn_0x28a554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x28a5b0;
    r2 = [(id)g_data_0x88e608 count];
    if (!r2) goto label_0x28a5b0;
    r3 = hook_or_fn_0x285f1c(arg1, @"itemKey", arg2, arg3);
    r4 = [(id)r3 isEqual:arg2];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x28a5fc;
    r2 = [(id)g_data_0x88e608 count];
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
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x28a6ac;
    if (0 >= 5) goto label_0x28a6ac;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bb51);
    if (!r4) goto label_0x28a690;
    r5 = hook_or_fn_0x28888c(r1, 0x88bb51);
    r6 = [(id)r1 superview];
    goto label_0x28a658;
    return arg0;

label_0x28a690: ;
label_0x28a6ac: ;
    return (DYVal)DYVal();
}

// [0x28a6bc..0x28a704]
DYVal hook_or_fn_0x28a6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be65, arg2, arg3);
    r2 = [(id)r1 stop];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be65, 0, 1);
    return arg0;
}

// [0x28a704..0x28a988] // Refs: DY778LAAudienceSheet, NSThread
DYVal hook_or_fn_0x28a704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x28a950;
    r2 = hook_or_fn_0x285110(r1, arg1, v30, arg3);
    if (!r2) goto label_0x28a950;
    r3 = hook_or_fn_0x285144(arg1, arg1, v30, arg3);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be65, v30, arg3);
    if (!r4) goto label_0x28a764;
    r5 = [(id)r4 stopped];
    if (!(r5 & 1)) goto label_0x28a8cc;

label_0x28a764: ;
    r6 = [(id)g_data_0x88e608 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x28a840;

label_0x28a790: ;
    if ((*v8) == g_data_0x88e000) goto label_0x28a7a0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x28a7a0: ;
    r9 = [v8[0] stopped];
    if ((r9 & 1)) goto label_0x28a828;
    if (!r3) goto label_0x28a828;
    r10 = [v8[0] sheet];
    if (!r10) goto label_0x28a828;
    r11 = [v8[0] sheet];
    if (r11 == r3) goto label_0x28a910;
    r12 = [v8[0] sheet];
    r13 = [(id)r12 isDescendantOfView:r3];
    if ((r13 & 1)) goto label_0x28a90c;
    r14 = [v8[0] sheet];
    r15 = [(id)r3 isDescendantOfView:r14];
    if ((r15 & 1)) goto label_0x28a914;
    if ((0 + 1) < r7) goto label_0x28a794;
    r16 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r16) goto label_0x28a790;
    r17 = hook_or_fn_0x28a6bc(arg0, &local_0x20, &local_0x60);
    r18 = [DY778LAAudienceSheet new];
    r19 = [(id)r18 setFragment:arg0];
    r20 = [(id)r18 setSheet:r3];
    r21 = [(id)r18 setContainer:g_data_0x88e000];
    r22 = hook_or_fn_0x285f1c(arg0, @"room", g_data_0x88e000, &local_0x60);
    r23 = hook_or_fn_0x2f7764(r22, @"room", g_data_0x88e000, &local_0x60);
    r24 = [(id)r18 setRoom:r23];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be65, r18, 1);
    r26 = [(id)r18 start];
    goto label_0x28a944;

label_0x28a8cc: ;
    r27 = [(id)r18 sheet];
    if (r27 == r3) goto label_0x28a968;
    if (!g_data_0x88e000) goto label_0x28a97c;
    r28 = [(id)r18 container];
    if (r28 != g_data_0x88e000) goto label_0x28a764;
    goto label_0x28a96c;

label_0x28a914: ;
    r29 = [v8[0] sheet];
    r30 = [(id)r3 isDescendantOfView:r29];
    if (!r30) goto label_0x28a93c;
    r31 = [v8[0] setSheet:r3];

label_0x28a944: ;
    if ((*stack_chk_guard) != v8) goto label_0x28a984;
    return arg0;

label_0x28a96c: ;
    if (!r3) goto label_0x28a948;
    r32 = [(id)r29 setSheet:r3];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x28abfc;
    r2 = hook_or_fn_0x285110(r1, v30, arg2, arg3);
    if (!r2) goto label_0x28abfc;
    r3 = [(id)arg0 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x28abf8;
    r5 = [(id)arg0 isBeingDismissed];
    if ((r5 & 1)) goto label_0x28abfc;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be65, arg2, arg3);
    if (!r6) goto label_0x28aa08;
    r7 = [(id)r6 stopped];
    if (!r7) goto label_0x28abf8;

label_0x28aa08: ;
    r8 = hook_or_fn_0x285f1c(arg0, @"config");
    r9 = hook_or_fn_0x285f1c(arg0, @"originURL");
    if (r9) goto label_0x28aa64;
    r10 = [NSNull null];

label_0x28aa64: ;
    *(v29 - 0x80) = r10;
    r11 = hook_or_fn_0x285f1c(r8, @"originURL");
    if (r11) goto label_0x28aa9c;
    r12 = [NSNull null];

label_0x28aa9c: ;
    *((v29 - 0x80) + 0x8) = r12;
    r13 = hook_or_fn_0x285f1c(r8, @"resolvedURL");
    if (r13) goto label_0x28aad8;
    r14 = [NSNull null];

label_0x28aad8: ;
    *((v29 - 0x80) + 0x10) = r14;
    r15 = [NSArray arrayWithObjects:(v29 - 0x80) count:3];
    if (r13) goto label_0x28ab00;
    if (r11) goto label_0x28ab0c;
    if (r9) goto label_0x28ab18;
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r16) goto label_0x28ab9c;

label_0x28ab38: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28ab48;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r18);
    if (!(r19 & 1)) goto label_0x28ab64;
    goto label_0x28ab78;
    r20 = hook_or_fn_0x285f1c((*v8)[0], @"absoluteString");

label_0x28ab78: ;
    r21 = hook_or_fn_0x286560(r20);
    if ((r21 & 1)) goto label_0x28abe4;
    if ((0 + 1) < r16) goto label_0x28ab3c;
    r22 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r22) goto label_0x28ab38;
    r23 = [(id)arg0 viewIfLoaded];
    r24 = hook_or_fn_0x285284(r23, &local_0xf, &local_0x10, &local_0x50);
    if (0 != 1) goto label_0x28abf0;
    if (r24) goto label_0x28abe8;
    goto label_0x28abf0;
    r25 = hook_or_fn_0x28a704(arg0, arg0, &local_0x10, &local_0x50);
    if ((*stack_chk_guard) != v8) goto label_0x28ac10;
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
    r1 = [NSMutableDictionary new];
    g_data_0x88bb68 = r1;

label_0x29147c: ;
    r2 = [NSString stringWithFormat:@"%@.%@"];
    r3 = [(id)g_data_0x88bb68 objectForKeyedSubscript:r2];
    if (!r3) goto label_0x2914c8;
    r4 = [(id)r3 unsignedIntegerValue];
    goto label_0x291580;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, arg0), @selector(descriptor), r2);
    if (!(r5 & 1)) goto label_0x2914f8;
    r6 = [DY_SDK_CALL(NSClassFromString, arg0) descriptor];
    goto label_0x2914fc;

label_0x2914f8: ;

label_0x2914fc: ;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(fieldWithName:));
    if (!(r7 & 1)) goto label_0x291524;
    r8 = [0 fieldWithName:arg1];
    goto label_0x291528;

label_0x291524: ;

label_0x291528: ;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(number));
    if (!(r9 & 1)) goto label_0x29154c;
    r10 = [0 number];
    if (DY_SDK_CALL(NSClassFromString, arg0)) goto label_0x291554;
    goto label_0x291578;

label_0x29154c: ;
    if (!DY_SDK_CALL(NSClassFromString, arg0)) goto label_0x291578;
    r11 = [NSNumber numberWithUnsignedInteger:0];
    r12 = [(id)g_data_0x88bb68 setObject:r11 forKeyedSubscript:r2];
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
    r1 = [(id)arg0 UTF8String];
    r2 = DY_SDK_CALL(strtoull, r1, 0, 10, arg3);
    return (((r2 - 1) < arg1) ? r2 : 0);
}

// [0x291620..0x2918e4] // Refs: NSDictionary, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x291620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = [(id)arg0 mutableCopy];
    if (!r1) goto label_0x29165c;
    goto label_0x291664;
    r2 = [NSMutableArray new];
    r3 = [NSMutableDictionary new];
    r4 = [(id)r2 count];
    if (0 >= r4) goto label_0x291714;
    r5 = [(id)r2 objectAtIndexedSubscript:0];
    r6 = [(id)r5 objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x29170c;
    r8 = [NSNumber numberWithUnsignedInteger:0];
    r9 = [(id)r2 objectAtIndexedSubscript:0];
    r10 = [(id)r9 objectForKeyedSubscript:@"id"];
    r11 = [(id)r3 setObject:r8 forKeyedSubscript:r10];

label_0x29170c: ;
    goto label_0x29167c;
    r12 = [(id)arg1 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r12) goto label_0x2918b4;

label_0x29173c: ;

label_0x291740: ;
    if ((*v8) == v9) goto label_0x291750;
    r13 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x291750: ;
    r14 = [v8[0] objectForKeyedSubscript:@"uid"];
    r15 = [(id)r3 objectForKeyedSubscript:r14];
    if (!r15) goto label_0x2917a0;
    r16 = [(id)r15 unsignedIntegerValue];
    r17 = [(id)r2 objectAtIndexedSubscript:r16];
    goto label_0x2917d4;

label_0x2917a0: ;
    r18 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:(v29 - 0x100) count:2];
    r19 = [(id)r18 mutableCopy];
    r20 = [@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"] countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r20) goto label_0x291838;

label_0x2917f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x291800;
    r21 = DY_SDK_CALL(objc_enumerationMutation, @[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"]);
    r22 = [v8[0] objectForKeyedSubscript:(*v8)[0]];
    r23 = [(id)r19 setObject:r22 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r20) goto label_0x2917f4;
    r24 = [@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"] countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r24) goto label_0x2917f0;

label_0x291838: ;
    if (!r15) goto label_0x291858;
    r25 = [(id)r15 unsignedIntegerValue];
    r26 = [@selector(iconOnlyMode) setObject:r19 atIndexedSubscript:r25];
    goto label_0x291888;
    r27 = [@selector(iconOnlyMode) count];
    r28 = [NSNumber numberWithUnsignedInteger:r27];
    r29 = [(id)r28 setObject:r28 forKeyedSubscript:r14];
    r30 = [@selector(iconOnlyMode) addObject:r19];
    if ((0 + 1) < r12) goto label_0x291740;
    r31 = [(id)arg1 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r31) goto label_0x29173c;

label_0x2918b4: ;
    if ((*stack_chk_guard) != v8) goto label_0x2918e0;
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
    r1 = [NSMutableOrderedSet new];
    r2 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x291974;

label_0x291918: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x291928;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r4 = [(*v8)[0] unsignedIntegerValue];
    r5 = hook_or_fn_0x2a50d0(arg0, r4);
    r6 = hook_or_fn_0x2a1c1c(r5, r4);
    if (!r6) goto label_0x29195c;
    r7 = [(id)r1 addObject:r6];
    if ((0 + 1) < r2) goto label_0x29191c;
    r8 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x291918;
    r9 = [(id)r1 array];
    if ((*stack_chk_guard) != (*v8)) goto label_0x2919a8;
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
    r1 = [NSMutableDictionary new];
    r2 = [(id)arg1 objectForKeyedSubscript:@"members"];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x291a60;

label_0x291a14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x291a24;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x291a24: ;
    r5 = [v8[0] objectForKeyedSubscript:@"uid"];
    r6 = [(id)r1 setObject:v8[0] forKeyedSubscript:r5];
    if ((0 + 1) < r3) goto label_0x291a18;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r7) goto label_0x291a14;
    r8 = [NSMutableArray new];
    r9 = [NSMutableArray new];
    r10 = [(id)arg0 objectForKeyedSubscript:@"members"];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r11) goto label_0x291c64;

label_0x291ab4: ;
    if ((*v8) == (*v8)) goto label_0x291ac4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x291ac4: ;
    r13 = [v8[0] objectForKeyedSubscript:@"uid"];
    r14 = [(id)r1 objectForKeyedSubscript:r13];
    r15 = [v8[0] mutableCopy];
    r16 = [(id)r15 objectForKeyedSubscript:@"name"];
    r17 = [(id)r16 length];
    if (r17) goto label_0x291b50;
    r18 = [(id)r14 objectForKeyedSubscript:@"name"];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x291b54;
    r20 = [(id)r14 objectForKeyedSubscript:@"name"];
    r21 = [(id)r15 setObject:r20 forKeyedSubscript:@"name"];

label_0x291b54: ;
    r22 = [(id)r15 objectForKeyedSubscript:@"avatarURLs"];
    r23 = [(id)r22 count];
    if (r23) goto label_0x291bbc;
    r24 = [(id)r14 objectForKeyedSubscript:@"avatarURLs"];
    r25 = [(id)r24 count];
    if (!r25) goto label_0x291bc0;
    r26 = [(id)r14 objectForKeyedSubscript:@"avatarURLs"];
    r27 = [(id)r15 setObject:r26 forKeyedSubscript:@"avatarURLs"];
    r28 = [(id)r15 objectForKeyedSubscript:@"contribution"];
    r29 = hook_or_fn_0x2a1ab4(r28, @"contribution", @"avatarURLs");
    r30 = [(id)r29 length];
    if (r30) goto label_0x291c18;
    r31 = [(id)r14 objectForKeyedSubscript:@"contribution"];
    r32 = hook_or_fn_0x2a1ab4(r31, @"contribution", @"avatarURLs");
    r33 = [(id)r32 length];
    if (!r33) goto label_0x291c38;
    r34 = [(id)r15 setObject:r32 forKeyedSubscript:@"contribution"];
    r35 = [(id)r9 addObject:r32];

label_0x291c38: ;
    r36 = [(id)r8 addObject:r15];
    if ((0 + 1) < r11) goto label_0x291ab8;
    r37 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r37) goto label_0x291ab4;
    r38 = [(id)arg0 mutableCopy];
    r39 = [(id)r38 setObject:r8 forKeyedSubscript:@"members"];
    r40 = [(id)r9 count];
    if (!r40) goto label_0x291cac;
    r41 = hook_or_fn_0x2a6864(r9, r8, @"members");
    goto label_0x291cb4;

label_0x291cac: ;

label_0x291cb4: ;
    r42 = [(id)r38 setObject:@"" forKeyedSubscript:@"visibleSum"];
    if (!r40) goto label_0x291cc8;
    if ((*stack_chk_guard) != v8) goto label_0x291cf0;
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
    r1 = [NSMutableArray new];
    r2 = [(id)arg1 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (!r2) goto label_0x291db4;

label_0x291d3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x291d4c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"contribution"];
    r5 = hook_or_fn_0x2a1ab4(r4, @"contribution");
    r6 = [(id)r5 length];
    if (!r6) goto label_0x291d9c;
    r7 = [(*v8)[0] objectForKeyedSubscript:@"contribution"];
    r8 = [(id)r1 addObject:r7];
    if ((0 + 1) < r2) goto label_0x291d40;
    r9 = [(id)arg1 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (r9) goto label_0x291d3c;
    r10 = [(id)r1 count];
    if (!r10) goto label_0x291e04;
    r11 = hook_or_fn_0x2a6864(r1, &local_0x10, &local_0x80);
    goto label_0x291e0c;

label_0x291e04: ;

label_0x291e0c: ;
    r12 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    if (!r10) goto label_0x291e30;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x291e50;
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
    r5 = [(id)r3 isEqual:r4];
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
    r1 = [self battle];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x28ac48;
    r3 = [self active];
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
    r1 = retireBattle.length;
    if (!r1) goto label_0x28add4;
    r2 = [self retired];
    if (r2) goto label_0x28aca4;
    r3 = [NSMutableOrderedSet new];
    r4 = [self setRetired:r3];

label_0x28aca4: ;
    r5 = [self retired];
    r6 = [(id)r5 addObject:retireBattle];
    r7 = [self hasBattleReference:retireBattle];
    if (!r7) goto label_0x28ad98;
    r8 = [self retired];
    r9 = [self battle];
    r10 = [(id)r8 addObject:r9];
    r11 = [self boundBattle];
    if (!r11) goto label_0x28ad38;
    r12 = [self retired];
    r13 = [self boundBattle];
    r14 = [(id)r12 addObject:r13];
    r15 = [self battleRooms];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r16) goto label_0x28ad94;

label_0x28ad54: ;
    if ((*v8) == (*v8)) goto label_0x28ad64;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [self retired];
    r19 = [(id)r18 addObject:(*v8)[0]];
    if ((0 + 1) < r16) goto label_0x28ad58;
    r20 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r20) goto label_0x28ad54;

label_0x28ad98: ;
    r21 = [self retired];
    r22 = [(id)r21 count];
    if (r22 < 33) goto label_0x28add4;
    r23 = [self retired];
    r24 = [(id)r23 removeObjectAtIndex:0];
    goto label_0x28ad94;
    if ((*stack_chk_guard) != v8) goto label_0x28ade8;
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
    r1 = [self teams];
    r2 = [self setPendingFinalTeams:r1];
    r3 = [self seats];
    r4 = [self setPendingFinalSeats:r3];
    r5 = [self profiles];
    r6 = [self setPendingFinalProfiles:r5];
    return;
}

// [0x28ae54..0x28ae80]
- (void)clearFinalSnapshot {
    DYVal r1, r2;
    r1 = [self setPendingFinalTeams:0];
    r2 = [self setPendingFinalSeats:0];
    [self setPendingFinalProfiles:0];
    return;
}

// [0x28ae80..0x28b00c]
- (BOOL)endBattle:(id)endBattle clock:(NSUInteger)clock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    r1 = endBattle.length;
    if (!r1) goto label_0x28aee4;
    r2 = [self retired];
    r3 = [(id)r2 containsObject:endBattle];
    if ((r3 & 1)) goto label_0x28aee0;
    r4 = [self stateTime];
    if (clock < r4) goto label_0x28aee0;
    r5 = [self armyTime];
    if (clock >= r5) goto label_0x28aef8;

label_0x28aee4: ;
    return 0;

label_0x28aef8: ;
    r6 = [0 seatTime];
    if (clock < r6) goto label_0x28aee4;
    r7 = [0 hasBattleReference:endBattle];
    if (!r7) goto label_0x28af24;
    r8 = [0 cacheFinalSnapshot];
    goto label_0x28af2c;

label_0x28af24: ;
    r9 = [0 clearFinalSnapshot];

label_0x28af2c: ;
    r10 = [0 battle];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x28af6c;
    r12 = [0 hasBattleReference:endBattle];
    if ((r12 & 1)) goto label_0x28af70;
    r13 = [0 battle];
    r14 = [0 retireBattle:r13];
    r15 = [0 retireBattle:endBattle];
    r16 = [0 setBattle:endBattle];
    r17 = [0 setActive:0];
    r18 = [0 setProvisional:0];
    r19 = [0 setTeams:0];
    r20 = [0 setSeats:0];
    r21 = [0 setTeamScores:0];
    r22 = [0 setSettled:0];
    r23 = [0 setProfiles:0];
    r24 = [0 setUpdated:0];
    r25 = [0 setUnboundTeams:0];
    r26 = [0 setUnboundTime:0];
    r27 = [0 setStateTime:clock];
    r28 = [0 setArmyTime:0];
    r29 = [0 setOpenedTime:clock];
    r30 = [0 setNextBattle:0];
    r31 = [0 setNextProfiles:0];
    r32 = [0 setStatus:@"当前没有可确认的进行中 PK"];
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
    r2 = [self battle];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x28b068;
    r4 = [self active];
    if (!(r4 & 1)) goto label_0x28b074;
    goto label_0x28b088;
    goto label_0x28b2d0;

label_0x28b074: ;
    r5 = [self settled];
    if (!(r5 & 1)) goto label_0x28b2d0;
    r6 = [NSMutableDictionary new];
    r7 = [self teams];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x28b2c8;

label_0x28b0cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28b0e0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x28b0e0: ;
    r10 = [v8[0] objectForKeyedSubscript:@"id"];
    r11 = [(id)r10 isEqual:contributionIndexForAnchor];
    if (!r11) goto label_0x28b2b0;
    r12 = [v8[0] objectForKeyedSubscript:@"members"];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r13) goto label_0x28b2a0;

label_0x28b138: ;
    if ((*v8) == (*v8)) goto label_0x28b148;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x28b148: ;
    r15 = [v8[0] objectForKeyedSubscript:@"uid"];
    r16 = hook_or_fn_0x2a1c1c(r15, @"uid");
    r17 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r18 = hook_or_fn_0x2a1ab4(r17, @"contribution");
    if (!r16) goto label_0x28b280;
    r19 = [(id)r18 length];
    if (!r19) goto label_0x28b280;
    r20 = [v8[0] mutableCopy];
    r21 = [(id)r20 setObject:r16 forKeyedSubscript:@"uid"];
    r22 = [(id)r20 setObject:r18 forKeyedSubscript:@"score"];
    r23 = [(id)r20 setObject:@"pk_contribution" forKeyedSubscript:@"source"];
    r24 = [self settled];
    r25 = [(id)r20 setObject:((r24 != 0) ? @"PK结算" : @"本场PK") forKeyedSubscript:@"sourceLabel"];
    r26 = [self battle];
    r27 = [(id)r20 setObject:r26 forKeyedSubscript:@"battle"];
    r28 = [(id)r20 setObject:contributionIndexForAnchor forKeyedSubscript:@"anchor"];
    r29 = [self finished];
    r30 = [NSNumber numberWithBool:r29];
    r31 = [(id)r20 setObject:r30 forKeyedSubscript:@"finished"];
    r32 = [(id)r6 setObject:r20 forKeyedSubscript:r16];
    if ((0 + 1) < r13) goto label_0x28b13c;
    r33 = [(id)r12 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r33) goto label_0x28b138;
    if ((0 + 1) < (*v8)) goto label_0x28b0d4;
    r34 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r34) goto label_0x28b0cc;
    goto label_0x28b2d8;
    if ((*stack_chk_guard) != NSDictionary0__struct) goto label_0x28b2f4;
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
    r1 = hasBattleReference.length;
    if (!r1) goto label_0x28b338;
    r2 = [self battle];
    r3 = [hasBattleReference isEqual:r2];
    if (!(r3 & 1)) goto label_0x28b340;
    goto label_0x28b35c;

label_0x28b338: ;
    goto label_0x28b360;

label_0x28b340: ;
    r4 = [0 battleRooms];
    r5 = [(id)r4 containsObject:hasBattleReference];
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
    r1 = [self battleRooms];
    if (r1) goto label_0x28b3b0;
    r2 = [NSMutableSet new];
    r3 = [self setBattleRooms:r2];
    r4 = [recordBattleReferences countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x28b410;

label_0x28b3c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28b3d4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, recordBattleReferences);
    r6 = [(*v8)[0] length];
    if (!r6) goto label_0x28b3fc;
    r7 = [self battleRooms];
    r8 = [(id)r7 addObject:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x28b3c8;
    r9 = [recordBattleReferences countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x28b3c4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x28b428;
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
    r1 = canAssociateBattle.length;
    if (!r1) goto label_0x28b488;
    r2 = [self retired];
    r3 = [(id)r2 containsObject:canAssociateBattle];
    if (!(r3 & 1)) goto label_0x28b490;

label_0x28b488: ;
    goto label_0x28b4bc;

label_0x28b490: ;
    r4 = [self battle];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x28b4b8;
    r6 = [self hasBattleReference:canAssociateBattle];
    if (!(r6 & 1)) goto label_0x28b4e0;

label_0x28b4b8: ;
    if ((*stack_chk_guard) != v8) goto label_0x28b6f8;
    return 1;

label_0x28b4e0: ;
    r7 = [self boundBattle];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x28b500;
    goto label_0x28b488;
    r9 = [self active];
    if (!(r9 & 1)) goto label_0x28b488;
    if (!start) goto label_0x28b524;
    r10 = [self battleStartTime];
    if (!r10) goto label_0x28b524;
    r11 = [self battleStartTime];
    if (start != r11) goto label_0x28b488;
    r12 = channel.length;
    if (!r12) goto label_0x28b544;
    r13 = [self hasBattleReference:channel];
    if (!start) goto label_0x28b4bc;
    if ((r13 & 1)) goto label_0x28b4bc;
    goto label_0x28b548;

label_0x28b544: ;
    if (!start) goto label_0x28b488;
    r14 = [self battleStartTime];
    if (!r14) goto label_0x28b488;
    r15 = [self battleStartTime];
    if (start != r15) goto label_0x28b488;
    r16 = [NSMutableSet new];
    r17 = [self seats];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r18) goto label_0x28b608;

label_0x28b59c: ;

label_0x28b5a0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28b5b0;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x28b5b0: ;
    r20 = [v8[0] objectForKeyedSubscript:@"uid"];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x28b5f0;
    r22 = [v8[0] objectForKeyedSubscript:@"uid"];
    r23 = [(id)r16 addObject:r22];
    if ((0 + 1) < r18) goto label_0x28b5a0;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x28b59c;
    r25 = [self profiles];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r26) goto label_0x28b66c;

label_0x28b638: ;
    if ((*v8) == (*v8)) goto label_0x28b648;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);

label_0x28b648: ;
    r28 = [(id)r16 addObject:v8[0]];
    if ((0 + 1) < r26) goto label_0x28b63c;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r29) goto label_0x28b638;
    r30 = [(id)r16 count];
    if (!r30) goto label_0x28b6d8;
    r31 = [v8[0] count];
    if (!r31) goto label_0x28b6ec;
    r32 = [v8[0] countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r32) goto label_0x28b6d0;

label_0x28b69c: ;
    if ((*v8) == (*v8)) goto label_0x28b6ac;
    r33 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);
    r34 = [(id)r16 containsObject:(*v8)[0]];
    if (!r34) goto label_0x28b6e0;
    if ((0 + 1) < r32) goto label_0x28b6a0;
    r35 = [v8[0] countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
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
    r1 = [self setBoundBattle:recordBoundBattle];
    r2 = channel.length;
    if (!r2) goto label_0x28b74c;
    goto label_0x28b75c;

label_0x28b74c: ;

label_0x28b75c: ;
    r3 = [(id)v0 arrayWithObjects:v2 count:v3];
    r4 = [self recordBattleReferences:r3];
    if (!start) goto label_0x28b7ac;
    r5 = [self battleStartTime];
    if (r5) goto label_0x28b7ac;
    r6 = [self setBattleStartTime:start];
    r7 = [self openedTime];
    if (!r7) goto label_0x28b7a4;
    r8 = [self openedTime];
    r9 = [self setOpenedTime:((r8 < start) ? r8 : start)];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x28b7c0;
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
    r1 = [self seats];
    r2 = hook_or_fn_0x29216c(consumeWebSeats, 0, r1, clock);
    r3 = hook_or_fn_0x2918e4(consumeWebSeats, @[0x8018a0, @(9007199261256542), 0x8018d0], r1, clock);
    r4 = [(id)r2 count];
    if (!r4) goto label_0x28b86c;
    r5 = [(id)r3 count];
    if (!r5) goto label_0x28b86c;
    r6 = [self stateTime];
    if (clock < r6) goto label_0x28b86c;
    r7 = [self armyTime];
    if (clock < r7) goto label_0x28b86c;
    r8 = [self seatTime];
    if (clock >= r8) goto label_0x28b894;

label_0x28b86c: ;
    if ((*stack_chk_guard) != v8) goto label_0x28bc00;
    return 0;

label_0x28b894: ;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x28b934;

label_0x28b8b8: ;
    if ((*v8) == (*v8)) goto label_0x28b8cc;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x28b8cc: ;
    r11 = [0 retired];
    r12 = [(id)r11 containsObject:v8[0]];
    if ((r12 & 1)) goto label_0x28b920;
    r13 = [0 hasBattleReference:v8[0]];
    if ((0 + 1) < r9) goto label_0x28b8c0;
    r14 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r14) goto label_0x28b8b8;
    goto label_0x28b938;

label_0x28b920: ;
    goto label_0x28b870;

label_0x28b934: ;
    r15 = [0 battle];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x28b980;
    if ((0 & 1)) goto label_0x28b980;
    r17 = [0 battleRooms];
    r18 = [(id)r17 count];
    if (r18) goto label_0x28b86c;
    goto label_0x28b988;
    r19 = [0 finished];
    if ((r19 & 1)) goto label_0x28b86c;
    r20 = [0 battle];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x28bb58;
    r22 = [(id)r3 count];
    if (r22 != 1) goto label_0x28bab8;
    r23 = [0 seats];
    r24 = [(id)r23 count];
    if (!r24) goto label_0x28bab8;
    r25 = [(id)r3 mutableCopy];
    r26 = [(id)r3 firstObject];
    r27 = [(id)r26 objectForKeyedSubscript:@"uid"];
    r28 = [0 seats];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r29) goto label_0x28baa4;

label_0x28ba3c: ;

label_0x28ba40: ;
    if ((*v8) == (*v8)) goto label_0x28ba54;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);
    r31 = [(*v8)[0] objectForKeyedSubscript:@"uid"];
    r32 = [(id)r31 isEqual:r27];
    if ((r32 & 1)) goto label_0x28ba80;
    r33 = [(id)r25 addObject:(*v8)[0]];
    r34 = [(id)r25 count];
    if (r34 == 16) goto label_0x28baa4;
    if ((0 + 1) < r29) goto label_0x28ba40;
    r35 = [(id)r28 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r35) goto label_0x28ba3c;
    goto label_0x28babc;

label_0x28bab8: ;
    r36 = [0 recordBattleReferences:r3];
    r37 = [0 setSeats:r3];
    r38 = hook_or_fn_0x291f00(r3, r3);
    r39 = [0 setTeamScores:r38];
    r40 = [0 setSeatTime:r25];
    r41 = [0 teams];
    r42 = hook_or_fn_0x291620(r41, r3, r25);
    r43 = [0 setTeams:r42];
    r44 = [NSDate date];
    r45 = [0 setUpdated:r44];
    r46 = [0 setStatus:@"正在接收本场 PK 精确分值与贡献"];
    goto label_0x28b870;

label_0x28bb58: ;
    r47 = [(id)r3 firstObject];
    r48 = [1 setBattle:r47];
    r49 = [1 setActive:1];
    r50 = [1 setProvisional:0];
    r51 = [1 setOpenedTime:r42];
    r52 = [1 unboundTeams];
    r53 = [(id)r52 count];
    if (!r53) goto label_0x28bbf8;
    r54 = [1 unboundTime];
    if (r54 < r42) goto label_0x28b9b0;
    r55 = [1 unboundTeams];
    r56 = [1 setTeams:r55];
    r57 = [1 unboundTime];
    r58 = [1 setArmyTime:r57];
    r59 = [1 setUnboundTeams:0];
    r60 = [1 setUnboundTime:0];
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
    r5 = hook_or_fn_0x2918e4(r2, @[@(9007199261256542), 0x801900, @(9007199261256542)], consumeWebFinish, clock);
    r6 = [self hasBattleReference:r4];
    r7 = [(id)r5 countByEnumeratingWithState:&local_0x110 objects:&local_0x290 count:16];
    if (!r7) goto label_0x28bd04;

label_0x28bcc4: ;

label_0x28bcc8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x28bcd8;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x28bcd8: ;
    r9 = [self hasBattleReference:v8[0]];
    if ((0 + 1) < r7) goto label_0x28bcc8;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x110 objects:&local_0x290 count:16];
    if (r10) goto label_0x28bcc4;
    if (!r4) goto label_0x28bd74;
    r11 = [self battle];
    r12 = [(id)r11 length];
    if (!((r12 == 0) & 1)) goto label_0x28bd54;
    r13 = [self stateTime];
    if (clock < r13) goto label_0x28bd54;
    r14 = [self armyTime];
    if (clock >= r14) goto label_0x28bd60;

label_0x28bd54: ;
    goto label_0x28bd78;

label_0x28bd60: ;
    r15 = [self seatTime];
    if (clock >= r15) goto label_0x28bda0;

label_0x28bd74: ;
    if ((*stack_chk_guard) != v8) goto label_0x28c704;
    return 0;

label_0x28bda0: ;
    r16 = [self battle];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x28bdc0;
    goto label_0x28bdf0;

label_0x28bdc0: ;
    r18 = [self retired];
    r19 = [(id)r18 containsObject:r4];
    if ((r19 & 1)) goto label_0x28bd74;

label_0x28bdf0: ;
    r20 = [self settled];
    r21 = [self teams];
    r22 = [self seats];
    r23 = [self teams];
    if (!r23) goto label_0x28be44;
    goto label_0x28be58;

label_0x28be44: ;
    r24 = [self pendingFinalTeams];
    r25 = [self seats];
    if (!r25) goto label_0x28be8c;
    goto label_0x28bea0;

label_0x28be8c: ;
    r26 = [self pendingFinalSeats];
    r27 = hook_or_fn_0x29216c(consumeWebFinish, 1, r26);
    r28 = [NSMutableDictionary new];
    r29 = [(id)r24 countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0xe0) count:16];
    if (!r29) goto label_0x28bf6c;

label_0x28bef8: ;

label_0x28befc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28bf0c;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x28bf0c: ;
    r31 = [v8[0] objectForKeyedSubscript:@"id"];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x28bf50;
    r33 = [v8[0] objectForKeyedSubscript:@"id"];
    r34 = [(id)r28 setObject:v8[0] forKeyedSubscript:r33];
    if ((0 + 1) < r29) goto label_0x28befc;
    r35 = [(id)r24 countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0xe0) count:16];
    if (r35) goto label_0x28bef8;
    r36 = [NSMutableArray new];
    r37 = [NSMutableSet new];
    r38 = [consumeWebFinish objectForKeyedSubscript:@(9007199261256542)];
    r39 = hook_or_fn_0x2a1970(r38, @(9007199261256542), (v29 - 0xe0));
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x190 objects:&local_0x400 count:16];
    if (!r40) goto label_0x28c358;

label_0x28bfe8: ;

label_0x28bff0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28c000;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x28c000: ;
    r42 = hook_or_fn_0x2a4d9c(v8[0]);
    r43 = hook_or_fn_0x2a50d0(r42, 1);
    r44 = hook_or_fn_0x2a1c1c(r43, 1);
    if (!r44) goto label_0x28c324;
    r45 = [(id)r37 containsObject:r44];
    if ((r45 & 1)) goto label_0x28c324;
    r46 = [(id)r37 addObject:r44];
    r47 = [NSMutableArray new];
    r48 = [NSMutableSet new];
    r49 = [(id)r42 objectForKeyedSubscript:0x801930];
    r50 = hook_or_fn_0x2a1970(r49, 1, 0x801930);
    r51 = [(id)r50 countByEnumeratingWithState:&local_0x150 objects:&local_0x380 count:16];
    if (!r51) goto label_0x28c2a0;

label_0x28c0b4: ;

label_0x28c0b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28c0c8;
    r52 = DY_SDK_CALL(objc_enumerationMutation, r50);

label_0x28c0c8: ;
    r53 = hook_or_fn_0x2a4d9c(v8[0]);
    r54 = hook_or_fn_0x292890(r53, 1, 5);
    r55 = [(id)r53 objectForKeyedSubscript:0x801960];
    if (!r55) goto label_0x28c124;
    r56 = hook_or_fn_0x2a517c(r53, 4, 0x801960);
    goto label_0x28c12c;

label_0x28c124: ;
    if (!r54) goto label_0x28c260;
    r57 = [@"0" length];
    if (!r57) goto label_0x28c260;
    r58 = [(id)r48 containsObject:r54];
    if ((r58 & 1)) goto label_0x28c260;
    r59 = [(id)r48 addObject:r54];
    r60 = hook_or_fn_0x2a50d0(r53, 2, r54);
    r61 = hook_or_fn_0x2a4ffc(r53, 3, r54);
    r62 = hook_or_fn_0x2a6308(r61, 3, r54);
    r63 = [NSDictionary dictionaryWithObjects:&local_0x348 forKeys:&local_0x310 count:7];
    r64 = [(id)r47 addObject:r63];
    r65 = [(id)r47 count];
    if (r65 >= 0xc8) goto label_0x28c294;
    if ((0 + 1) < r51) goto label_0x28c0b8;
    r66 = [(id)r50 countByEnumeratingWithState:&local_0x150 objects:&local_0x380 count:16];
    if (r66) goto label_0x28c0b4;
    goto label_0x28c2a0;
    r67 = [(id)r47 count];
    if (!r67) goto label_0x28c304;
    r68 = hook_or_fn_0x291cf4(r44, r47, &local_0x150, &local_0x380);
    r69 = [(id)r50 objectForKeyedSubscript:r44];
    r70 = hook_or_fn_0x2919ac(r68, r69, r44, &local_0x380);
    r71 = [(id)r36 addObject:r70];
    r72 = [(id)r36 count];
    if (r72 >= 16) goto label_0x28c350;
    if ((0 + 1) < r70) goto label_0x28bff0;
    r73 = [(id)r39 countByEnumeratingWithState:&local_0x190 objects:&local_0x400 count:16];
    if (r73) goto label_0x28bfe8;
    goto label_0x28c358;
    r74 = [(id)r27 count];
    if (r74) goto label_0x28c37c;
    r75 = [(id)r36 count];
    if (!r75) goto label_0x28c468;

label_0x28c37c: ;
    r76 = [self battle];
    r77 = [(id)r76 length];
    if (r77) goto label_0x28c3a8;
    r78 = [self setBattle:r4];

label_0x28c3a8: ;
    r79 = [@selector(iconOnlyMode) arrayByAddingObject:r4];
    r80 = [self recordBattleReferences:r79];
    r81 = [(id)r27 count];
    if (!r81) goto label_0x28c3f8;
    r82 = [self setSeats:r27];
    r83 = hook_or_fn_0x291f00(r27, r27);
    r84 = [self setTeamScores:r83];
    r85 = [(id)r36 count];
    if (!r85) goto label_0x28c430;
    if (!r20) goto label_0x28c458;
    r86 = [self teams];
    r87 = [(id)r86 mutableCopy];
    if (!r87) goto label_0x28c474;
    goto label_0x28c47c;

label_0x28c430: ;
    r88 = [self teams];
    r89 = [(id)r88 count];
    if (r89) goto label_0x28c584;
    goto label_0x28c460;

label_0x28c458: ;

label_0x28c460: ;
    r90 = [(id)v0 setTeams:v2];
    goto label_0x28c584;

label_0x28c468: ;
    goto label_0x28c6ec;
    r91 = [NSMutableArray new];

label_0x28c47c: ;
    r92 = [(id)r36 countByEnumeratingWithState:&local_0xd0 objects:&local_0x210 count:16];
    if (!r92) goto label_0x28c570;

label_0x28c4b0: ;
    if ((*v8) == (*v8)) goto label_0x28c4c8;
    r93 = DY_SDK_CALL(objc_enumerationMutation, r36);

label_0x28c4c8: ;
    r94 = [(id)r91 count];
    if (0 >= r94) goto label_0x28c53c;
    r95 = [(id)r91 objectAtIndexedSubscript:0];
    r96 = [(id)r95 objectForKeyedSubscript:@"id"];
    r97 = [v8[0] objectForKeyedSubscript:@"id"];
    r98 = [(id)r96 isEqual:r97];
    if ((r98 & 1)) goto label_0x28c534;
    goto label_0x28c4d4;
    if ((0 + 1) != 9223372036854775807) goto label_0x28c544;
    r99 = [(id)r91 addObject:v8[0]];
    goto label_0x28c54c;
    r100 = [(id)r91 setObject:v8[0] atIndexedSubscript:(0 + 1)];

label_0x28c54c: ;
    if ((0 + 1) < r92) goto label_0x28c4b4;
    r101 = [(id)r36 countByEnumeratingWithState:&local_0xd0 objects:&local_0x210 count:16];
    if (r101) goto label_0x28c4b0;
    r102 = [self setTeams:r91];

label_0x28c584: ;
    r103 = [self profiles];
    r104 = [(id)r103 count];
    if (r104) goto label_0x28c5bc;
    r105 = [self pendingFinalProfiles];
    r106 = [self setProfiles:r105];

label_0x28c5bc: ;
    r107 = [self clearFinalSnapshot];
    r108 = [self teams];
    r109 = [self seats];
    r110 = hook_or_fn_0x291620(r108, r109);
    r111 = [self setTeams:r110];
    r112 = [self setActive:0];
    r113 = [self setSettled:1];
    r114 = [self setProvisional:0];
    r115 = [self setStateTime:clock];
    r116 = [self setSeatTime:clock];
    r117 = [self setUnboundTeams:0];
    r118 = [self setUnboundTime:0];
    r119 = [self battle];
    r120 = [self retireBattle:r119];
    if (!r20) goto label_0x28c6c0;
    r121 = [self teams];
    r122 = [(id)r21 isEqual:r121];
    if (!(r122 & 1)) goto label_0x28c6bc;
    r123 = [self seats];
    r124 = [(id)r22 isEqual:r123];
    if (!(r124 & 1)) goto label_0x28c6c0;
    goto label_0x28c6e0;
    r125 = [NSDate date];
    r126 = [self setUpdated:r125];

label_0x28c6e0: ;
    r127 = [self setStatus:@"PK 已结束 · 已定格最终结算"];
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
    r1 = [consumeTeamfight containsString:@"Score"];
    tmp2 = ((r1 != 0) ? @"HTSLiveLinkmicTeamfightScoreMessage" : @"HTSLiveLinkmicTeamfightMessage");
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
    r10 = [(id)r9 length];
    if (!r10) goto label_0x28c868;
    r11 = [self retired];
    r12 = [(id)r11 containsObject:r7];
    if ((r12 & 1)) goto label_0x28c864;
    r13 = [self stateTime];
    if (clock < r13) goto label_0x28c864;
    r14 = [self armyTime];
    if (clock >= r14) goto label_0x28c89c;

label_0x28c868: ;
    if ((*stack_chk_guard) != v8) goto label_0x28dc30;
    return 0;

label_0x28c89c: ;
    r15 = [self seatTime];
    if (clock >= r15) goto label_0x28c8bc;

label_0x28c8b4: ;
    goto label_0x28dc14;

label_0x28c8bc: ;
    r16 = [@[@"1", @"2", @"3"] containsObject:r9];
    if ((r16 & 1)) goto label_0x28c8e0;
    r17 = [@[@"4", @"5"] containsObject:r9];
    if (!r17) goto label_0x28c8b4;
    r18 = [self hasBattleReference:r7];
    if (!(r18 & 1)) goto label_0x28c904;
    if ((r16 & 1)) goto label_0x28c9b0;
    r19 = [self cacheFinalSnapshot];
    goto label_0x28c984;

label_0x28c904: ;
    r20 = [self battle];
    if (!r20) goto label_0x28c940;
    r21 = [self battle];
    r22 = [self retireBattle:r21];
    r23 = [self setStrictBoundary:1];

label_0x28c940: ;
    r24 = [self clearFinalSnapshot];
    r25 = [self setSeats:0];
    r26 = [self setTeamScores:0];
    r27 = [self setSeatTime:0];
    r28 = [self setSettled:0];
    r29 = [self setBattleRooms:0];
    r30 = [self setBoundBattle:0];
    r31 = [self setBattleStartTime:0];
    r32 = [self setTeams:0];
    r33 = [self setProfiles:0];
    r34 = [self setUpdated:0];
    r35 = [self setArmyTime:0];
    r36 = [self setOpenedTime:clock];
    if (!r18) goto label_0x28c9c8;

label_0x28c9b0: ;
    r37 = [self battle];
    if (r37) goto label_0x28c9d0;
    r38 = [self setBattle:r7];
    r39 = [self setBoundBattle:r7];
    r40 = [self setActive:r16];
    r41 = [self setStateTime:clock];
    r42 = [self setProvisional:0];
    r43 = [self setUnboundTeams:0];
    r44 = [self setUnboundTime:0];
    if (!(r16 & 1)) goto label_0x28cfc0;
    r45 = [NSMutableArray new];
    r46 = [NSMutableSet new];
    r47 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightInfo", @"teamInfosArray", 0);
    r48 = [NSNumber numberWithUnsignedInteger:r47];
    r49 = [(id)r5 objectForKeyedSubscript:r48];
    r50 = hook_or_fn_0x2a1970(r49, @"teamInfosArray", r48);
    r51 = [(id)r50 countByEnumeratingWithState:&local_0x180 objects:(v29 - 0xe0) count:16];
    if (!r51) goto label_0x28cff4;

label_0x28caa4: ;

label_0x28caac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28cabc;
    r52 = DY_SDK_CALL(objc_enumerationMutation, r50);

label_0x28cabc: ;
    r53 = hook_or_fn_0x2a4d9c(v8[0]);
    r54 = hook_or_fn_0x29159c(r53, @"HTSLiveLinkmicTeamfightTeamInfo", @"ownerId");
    if (!r54) goto label_0x28cf90;
    r55 = [(id)r46 containsObject:r54];
    if ((r55 & 1)) goto label_0x28cf90;
    r56 = [(id)r46 addObject:r54];
    r57 = [NSMutableArray new];
    r58 = [NSMutableSet new];
    r59 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"teamContributorTopList", r54);
    r60 = hook_or_fn_0x2a4ffc(r53, r59, r54);
    r61 = hook_or_fn_0x2a4d9c(r60, r59, r54);
    r62 = hook_or_fn_0x291444(@"HTSLiveTeamContributorTopList", @"userListArray", r54);
    r63 = [NSNumber numberWithUnsignedInteger:r62];
    r64 = [(id)r61 objectForKeyedSubscript:r63];
    r65 = hook_or_fn_0x2a1970(r64, @"userListArray", r63);
    r66 = [(id)r65 countByEnumeratingWithState:&local_0x430 objects:&local_0x4c0 count:16];
    if (!r66) goto label_0x28cd5c;

label_0x28cbec: ;

label_0x28cbf0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28cc00;
    r67 = DY_SDK_CALL(objc_enumerationMutation, r65);

label_0x28cc00: ;
    r68 = hook_or_fn_0x2a4d9c(v8[0]);
    r69 = hook_or_fn_0x29159c(r68, @"HTSLiveUser", @"idStr");
    if (!r69) goto label_0x28cc34;
    goto label_0x28cc54;
    r70 = hook_or_fn_0x29159c(r68, @"HTSLiveUser", @"id_p");
    if (!r70) goto label_0x28cd24;

label_0x28cc54: ;
    r71 = [(id)r58 containsObject:r70];
    if ((r71 & 1)) goto label_0x28cd24;
    r72 = [(id)r58 addObject:r70];
    r73 = hook_or_fn_0x291444(@"HTSLiveUser", @"nickname", r70);
    r74 = hook_or_fn_0x2a5074(r68, r73, r70);
    r75 = hook_or_fn_0x291444(@"HTSLiveUser", @"avatarThumb", r70);
    r76 = hook_or_fn_0x2a4ffc(r68, r75, r70);
    r77 = hook_or_fn_0x2a6308(r76, r75, r70);
    r78 = [NSDictionary dictionaryWithObjects:&local_0x498 forKeys:&local_0x470 count:3];
    r79 = [(id)r57 addObject:r78];
    r80 = [(id)r57 count];
    if (r80 >= 0xc8) goto label_0x28cd4c;
    if ((0 + 1) < r66) goto label_0x28cbf0;
    r81 = [(id)r65 countByEnumeratingWithState:&local_0x430 objects:&local_0x4c0 count:16];
    if (r81) goto label_0x28cbec;
    goto label_0x28cd5c;
    r82 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"contributors", &local_0x430, &local_0x4c0);
    r83 = hook_or_fn_0x2a4ffc(r53, r82, &local_0x430, &local_0x4c0);
    r84 = hook_or_fn_0x2a4d9c(r83, r82, &local_0x430, &local_0x4c0);
    r85 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightContributors", @"userIdsStrArray", &local_0x430, &local_0x4c0);
    r86 = [NSNumber numberWithUnsignedInteger:r85];
    r87 = [(id)r84 objectForKeyedSubscript:r86];
    r88 = hook_or_fn_0x2a1970(r87, @"userIdsStrArray", r86, &local_0x4c0);
    r89 = [(id)r88 countByEnumeratingWithState:&local_0x3f0 objects:&local_0x370 count:16];
    if (!r89) goto label_0x28cf1c;

label_0x28ce18: ;

label_0x28ce1c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28ce2c;
    r90 = DY_SDK_CALL(objc_enumerationMutation, r88);

label_0x28ce2c: ;
    r91 = [NSData class];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r91);
    if (!(r92 & 1)) goto label_0x28ceec;
    r93 = [[NSString alloc] initWithData:v8[0] encoding:4];
    r94 = hook_or_fn_0x2a1c1c(r93, r91, v8[0], 4);
    if (!r94) goto label_0x28cef0;
    r95 = [(id)r58 containsObject:r94];
    if ((r95 & 1)) goto label_0x28cef0;
    r96 = [(id)r58 addObject:r94];
    r97 = [NSDictionary dictionaryWithObjects:&local_0x358 forKeys:&local_0x340 count:3];
    r98 = [(id)r57 addObject:r97];
    r99 = [(id)r57 count];
    if (r99 >= 0xc8) goto label_0x28cf14;
    goto label_0x28cef0;

label_0x28ceec: ;
    if ((0 + 1) < r89) goto label_0x28ce1c;
    r100 = [(id)r88 countByEnumeratingWithState:&local_0x3f0 objects:&local_0x370 count:16];
    if (r100) goto label_0x28ce18;
    goto label_0x28cf1c;
    r101 = hook_or_fn_0x291cf4(r54, r57, &local_0x3f0, &local_0x370);
    r102 = [(id)r45 addObject:r101];
    r103 = [(id)r45 count];
    if (r103 >= 8) goto label_0x28cfec;
    if ((0 + 1) < r45) goto label_0x28caac;
    r104 = [(id)r50 countByEnumeratingWithState:&local_0x180 objects:(v29 - 0xe0) count:16];
    if (r104) goto label_0x28caa4;
    goto label_0x28cff4;
    r105 = [(id)r57 setSeats:0];
    r106 = [(id)r57 setTeamScores:0];
    r107 = [(id)r57 retireBattle:@"HTSLiveLinkmicTeamfightTeamInfo"];
    r108 = [(id)r57 setStatus:@"当前没有可确认的进行中 PK"];
    goto label_0x28dc10;
    r109 = [(id)r45 count];
    if (!r109) goto label_0x28d16c;
    r110 = [NSMutableDictionary new];
    r111 = [(id)r57 teams];
    r112 = [(id)r111 countByEnumeratingWithState:&local_0x140 objects:&local_0x2c0 count:16];
    if (!r112) goto label_0x28d0a4;

label_0x28d054: ;

label_0x28d058: ;
    if ((*v8) == (*r54)) goto label_0x28d068;
    r113 = DY_SDK_CALL(objc_enumerationMutation, r111);

label_0x28d068: ;
    r114 = [v8[0] objectForKeyedSubscript:@"id"];
    r115 = [(id)r110 setObject:v8[0] forKeyedSubscript:r114];
    if ((0 + 1) < r112) goto label_0x28d058;
    r116 = [(id)r111 countByEnumeratingWithState:&local_0x140 objects:&local_0x2c0 count:16];
    if (r116) goto label_0x28d054;
    r117 = [NSMutableArray new];
    r118 = [(id)r45 countByEnumeratingWithState:&local_0x100 objects:&local_0x240 count:16];
    if (!r118) goto label_0x28d150;

label_0x28d0d8: ;

label_0x28d0dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28d0ec;
    r119 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x28d0ec: ;
    r120 = [v8[0] objectForKeyedSubscript:@"id"];
    r121 = [(id)r110 objectForKeyedSubscript:r120];
    r122 = hook_or_fn_0x2919ac(v8[0], r121, r120);
    r123 = [(id)r117 addObject:r122];
    if ((0 + 1) < r118) goto label_0x28d0dc;
    r124 = [(id)r45 countByEnumeratingWithState:&local_0x100 objects:&local_0x240 count:16];
    if (r124) goto label_0x28d0d8;
    r125 = [(id)r120 setTeams:r117];
    r126 = [(id)r120 seats];
    r127 = [(id)r126 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (!r127) goto label_0x28d210;

label_0x28d1a4: ;

label_0x28d1a8: ;
    if ((*v8) == (*v8)) goto label_0x28d1b8;
    r128 = DY_SDK_CALL(objc_enumerationMutation, r126);

label_0x28d1b8: ;
    r129 = [v8[0] objectForKeyedSubscript:@"source"];
    r130 = [(id)r129 hasPrefix:@"teamfight_"];
    if ((r130 & 1)) goto label_0x28d200;
    if ((0 + 1) < r127) goto label_0x28d1a8;
    r131 = [(id)r126 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (r131) goto label_0x28d1a4;
    goto label_0x28d204;

label_0x28d200: ;

label_0x28d204: ;
    goto label_0x28d214;

label_0x28d210: ;
    r132 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightInfo", @"teamInfosArray");
    r133 = [NSNumber numberWithUnsignedInteger:r132];
    r134 = [(id)r129 objectForKeyedSubscript:r133];
    r135 = hook_or_fn_0x2a1970(r134, @"teamInfosArray", r133);
    r136 = [(id)r135 count];
    if (r136 != 2) goto label_0x28d98c;
    r137 = [NSMutableArray new];
    r138 = [NSMutableSet new];
    r139 = [NSMutableSet new];
    r140 = [NSMutableDictionary new];
    r141 = [(id)r135 countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xe0) count:16];
    if (!r141) goto label_0x28d974;

label_0x28d2c4: ;

label_0x28d2d0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28d2ec;
    r142 = DY_SDK_CALL(objc_enumerationMutation, r135);

label_0x28d2ec: ;
    r143 = hook_or_fn_0x2a4d9c(v8[v9]);
    r144 = hook_or_fn_0x29159c(r143, @"HTSLiveLinkmicTeamfightTeamInfo", @"ownerId");
    r145 = hook_or_fn_0x291e54(r143, @"HTSLiveLinkmicTeamfightTeamInfo", @"teamIdStr", @"teamId");
    r146 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"isScoreFuzzy", @"teamIdStr", @"teamId");
    r147 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"score", @"teamIdStr", @"teamId");
    r148 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"scoreStr", @"teamIdStr", @"teamId");
    if (!r144) goto label_0x28d9d0;
    if (!r145) goto label_0x28d9d0;
    r149 = [(id)r138 containsObject:r144];
    if ((r149 & 1)) goto label_0x28d9d0;
    r150 = [(id)r140 objectForKeyedSubscript:r144];
    r151 = [(id)r150 isEqual:r145];
    if (r151) goto label_0x28dc28;
    if (!r146) goto label_0x28dc28;
    if (!r147) goto label_0x28dc28;
    if (!r148) goto label_0x28dc24;
    r152 = [NSNumber numberWithUnsignedInteger:r146];
    r153 = [(id)r143 objectForKeyedSubscript:r152];
    if (!r153) goto label_0x28d438;
    r154 = hook_or_fn_0x2a50d0(r143, r146, r152, @"teamId");
    r155 = [(id)r154 isEqual:@"0"];
    if (!(r155 & 1)) goto label_0x28d9d0;
    goto label_0x28d448;

label_0x28d448: ;
    r156 = [(id)r140 objectForKeyedSubscript:r144];
    if (!r156) goto label_0x28d490;
    r157 = [(id)r140 objectForKeyedSubscript:r144];
    r158 = [(id)r157 isEqual:r145];
    if (!r158) goto label_0x28d9d0;

label_0x28d490: ;
    r159 = [(id)r140 objectForKeyedSubscript:r144];
    if (!r159) goto label_0x28d4b4;
    goto label_0x28d4c4;
    r160 = [(id)r139 count];
    if (r160 hi 15) goto label_0x28d9d0;

label_0x28d4c4: ;
    r161 = [(id)r138 addObject:r144];
    r162 = hook_or_fn_0x2a5074(r143, r148, r144);
    r163 = hook_or_fn_0x2a1ab4(r162, r148, r144);
    r164 = hook_or_fn_0x2a517c(r143, r147, r144);
    r165 = [NSNumber numberWithUnsignedInteger:r148];
    r166 = [(id)r143 objectForKeyedSubscript:r165];
    if (!r166) goto label_0x28d544;
    r167 = [(id)r163 length];
    if (!r167) goto label_0x28d9b4;
    r168 = [NSNumber numberWithUnsignedInteger:r147];
    r169 = [(id)r143 objectForKeyedSubscript:r168];
    if (!r169) goto label_0x28d584;
    r170 = [(id)r164 length];
    if (!r170) goto label_0x28d9ac;
    r171 = [(id)r163 length];
    if (!r171) goto label_0x28d5c4;
    r172 = [(id)r164 length];
    if (!r172) goto label_0x28d5c4;
    r173 = [(id)r163 isEqual:r164];
    if (!(r173 & 1)) goto label_0x28d9c4;
    goto label_0x28d5d8;
    r174 = [(id)r163 length];
    r175 = [((r174 == 0) ? r164 : r163) length];
    if (!r175) goto label_0x28d9c0;
    r176 = [(id)r137 firstObject];
    r177 = [(id)r176 objectForKeyedSubscript:@"side"];
    r178 = [(id)r145 isEqual:r177];
    if ((r178 & 1)) goto label_0x28dc1c;
    r179 = [NSMutableArray new];
    r180 = [NSDictionary dictionaryWithObjects:&local_0x430 forKeys:&local_0x3f0 count:6];
    r181 = [(id)r179 addObject:r180];
    r182 = [(id)r139 addObject:r144];
    r183 = [(id)r140 setObject:r145 forKeyedSubscript:r144];
    r184 = hook_or_fn_0x291444(@"HTSLiveLinkmicTeamfightTeamInfo", @"playersArray", r145, r144);
    r185 = [NSNumber numberWithUnsignedInteger:r184];
    r186 = [(id)r143 objectForKeyedSubscript:r185];
    r187 = hook_or_fn_0x2a1970(r186, @"playersArray", r185, r144);
    r188 = [(id)r187 countByEnumeratingWithState:&local_0x180 objects:&local_0x4c0 count:16];
    if (!r188) goto label_0x28d90c;

label_0x28d754: ;

label_0x28d758: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28d768;
    r189 = DY_SDK_CALL(objc_enumerationMutation, r187);

label_0x28d768: ;
    r190 = hook_or_fn_0x2a4d9c(v8[0]);
    r191 = hook_or_fn_0x291e54(r190, @"HTSLiveLinkmicTeamfightPlayer", @"userIdStr", @"userId");
    if (!r191) goto label_0x28d7d8;
    r192 = [(id)r140 objectForKeyedSubscript:r191];
    if (!r192) goto label_0x28d838;
    r193 = [(id)r192 isEqual:r145];
    if (!(r193 & 1)) goto label_0x28d99c;
    goto label_0x28d8e8;
    r194 = hook_or_fn_0x291444(r192, @"userIdStr", r145, @"userId");
    r195 = hook_or_fn_0x2a5074(r190, r194, r145, @"userId");
    r196 = hook_or_fn_0x2a1c1c(r195, r194, r145, @"userId");
    r197 = hook_or_fn_0x29159c(r190, r192, @"userId", @"userId");
    if (!r196) goto label_0x28d8e0;
    if (!r197) goto label_0x28d8e0;
    r198 = [(id)r196 isEqual:r197];
    if (!(r198 & 1)) goto label_0x28d99c;
    goto label_0x28d8e8;

label_0x28d838: ;
    r199 = [(id)r139 count];
    if (r199 hi 15) goto label_0x28d998;
    r200 = [(id)r139 addObject:r196];
    r201 = [(id)r140 setObject:r145 forKeyedSubscript:r196];
    r202 = [NSDictionary dictionaryWithObjects:&local_0x498 forKeys:&local_0x470 count:5];
    r203 = [(id)r179 addObject:r202];
    goto label_0x28d8e8;

label_0x28d8e0: ;
    if ((0 + 1) < r188) goto label_0x28d758;
    r204 = [(id)r187 countByEnumeratingWithState:&local_0x180 objects:&local_0x4c0 count:16];
    if (r204) goto label_0x28d754;
    r205 = [(id)r137 addObjectsFromArray:r179];
    if ((v9 + 1) < v8) goto label_0x28d2d0;
    r206 = [(id)r135 countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xe0) count:16];
    if (r206) goto label_0x28d2c4;
    goto label_0x28d9f8;

label_0x28d98c: ;
    goto label_0x28da08;

label_0x28d998: ;

label_0x28d9b4: ;
    r207 = [0 count];
    if (((r207 == 0) & 1)) goto label_0x28dbe8;
    r208 = [((r174 == 0) ? r164 : r163) setSeats:0];
    r209 = hook_or_fn_0x291f00(0, 0);
    r210 = [((r174 == 0) ? r164 : r163) setTeamScores:r209];
    r211 = [((r174 == 0) ? r164 : r163) setSeatTime:clock];
    r212 = [((r174 == 0) ? r164 : r163) teams];
    r213 = [(id)r212 count];
    if (!r213) goto label_0x28da84;
    r214 = [((r174 == 0) ? r164 : r163) teams];
    goto label_0x28da8c;

label_0x28da84: ;
    r215 = [0 count];
    if (!r215) goto label_0x28daa0;
    goto label_0x28db88;

label_0x28daa0: ;
    r216 = [NSMutableArray new];
    r217 = [(id)r45 countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xe0) count:16];
    if (!r217) goto label_0x28db70;

label_0x28dadc: ;

label_0x28dae0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28daf0;
    r218 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x28daf0: ;
    r219 = [v8[0] mutableCopy];
    r220 = [@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"] countByEnumeratingWithState:&local_0x180 objects:&local_0x4c0 count:16];
    if (!r220) goto label_0x28db50;

label_0x28db18: ;

label_0x28db1c: ;
    if ((*v8) == (*v8)) goto label_0x28db2c;
    r221 = DY_SDK_CALL(objc_enumerationMutation, @[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"]);

label_0x28db2c: ;
    r222 = [(id)r219 removeObjectForKey:v8[0]];
    if ((0 + 1) < r220) goto label_0x28db1c;
    r223 = [@[@"score", @"teamScore", @"side", @"difference", @"differenceValue", @"supporters", @"rank", @"result", @"final"] countByEnumeratingWithState:&local_0x180 objects:&local_0x4c0 count:16];
    if (r223) goto label_0x28db18;
    r224 = [(id)r216 addObject:r219];
    if ((0 + 1) < r217) goto label_0x28dae0;
    r225 = [(id)r45 countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xe0) count:16];
    if (r225) goto label_0x28dadc;
    r226 = hook_or_fn_0x291620(r216, 0, &local_0x370, (v29 - 0xe0));
    r227 = [(id)r219 setTeams:r226];
    r228 = [0 count];
    if (!r228) goto label_0x28dbc8;
    r229 = [NSDate date];
    goto label_0x28dbcc;

label_0x28dbc8: ;
    r230 = [(id)r219 setUpdated:0];
    if (!r228) goto label_0x28dbdc;
    r231 = [0 count];
    r232 = [(id)r219 setStatus:((r231 == 0) ? @"正在接收本场 PK 贡献与成员名单" : @"正在接收本场 PK 精确队分")];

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
    r1 = [consume isEqual:@"LinkMicMethod"];
    if (!(r1 & 1)) goto label_0x28dc80;
    goto label_0x28dc90;

label_0x28dc80: ;
    r2 = [consume isEqual:@"WebcastLinkMicMethod"];

label_0x28dc90: ;
    r3 = [consume isEqual:@"WebcastLinkMicBattleFinishMethod"];
    if (!(r3 & 1)) goto label_0x28dcac;
    goto label_0x28dcbc;

label_0x28dcac: ;
    r4 = [consume isEqual:@"WebcastLinkMicBattleFinish"];

label_0x28dcbc: ;
    r5 = [consume isEqual:@"WebcastLinkmicTeamfightMessage"];
    if (!(r5 & 1)) goto label_0x28dcd4;
    goto label_0x28dce4;

label_0x28dcd4: ;
    r6 = [consume isEqual:@"WebcastLinkmicTeamfightScoreMessage"];

label_0x28dce4: ;
    r7 = [consume isEqual:@"WebcastBattleStatusMessage"];
    r8 = [consume isEqual:@"WebcastLinkMicBattleMethod"];
    if (!(r8 & 1)) goto label_0x28dd10;
    goto label_0x28dd20;

label_0x28dd10: ;
    r9 = [1 isEqual:@"WebcastLinkmicBattleMessage"];

label_0x28dd20: ;
    if ((v8 & 1)) goto label_0x28dd5c;
    if ((r9 & 1)) goto label_0x28dd5c;
    r10 = [consume isEqual:@"WebcastLinkMicArmiesMethod"];
    if ((r10 & 1)) goto label_0x28dd5c;
    r11 = [consume isEqual:@"WebcastLinkMicArmiesMessage"];
    if (!r11) goto label_0x28de48;

label_0x28dd5c: ;
    r12 = hook_or_fn_0x2a4d9c(payload);
    r13 = hook_or_fn_0x2a4ffc(r12, 1);
    r14 = hook_or_fn_0x2a4d9c(r13, 1);
    r15 = room.length;
    if (!r15) goto label_0x28de20;
    r16 = hook_or_fn_0x2a50d0(r14, 3);
    r17 = [(id)r16 isEqual:room];
    if (!r17) goto label_0x28de2c;
    r18 = hook_or_fn_0x2a50d0(r14, 4, room);
    r19 = [(id)r18 length];
    if (!r19) goto label_0x28de38;
    r20 = [(id)r18 UTF8String];
    r21 = DY_SDK_CALL(strtoull, r20, 0, 10);
    if (!(((r21 - 1) < 0x174876e7ff) ? 1000 : r21)) goto label_0x28de38;
    if (!r2) goto label_0x28de50;
    r22 = [(id)r21 consumeWebSeats:r12 clock:(((r21 - 1) < 0x174876e7ff) ? 1000 : r21)];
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
    r23 = [(id)v0 consumeWebFinish:r12 clock:v4];
    goto label_0x28de78;

label_0x28de60: ;
    if (!r6) goto label_0x28deb4;
    r24 = [(id)v0 consumeTeamfight:consume fields:r12 clock:v4];

label_0x28de78: ;
    if ((*stack_chk_guard) != v8) goto label_0x2912d4;
    return v0;

label_0x28deb4: ;
    if (!r9) goto label_0x28e204;
    r25 = hook_or_fn_0x291444(@"HTSLiveLinkMicBattle", @"battleSettings");
    r26 = hook_or_fn_0x2a4ffc(r12, r25);
    r27 = hook_or_fn_0x2a4d9c(r26, r25);
    r28 = hook_or_fn_0x29159c(r27, @"HTSLiveBattleSettings", @"battleId");
    if (!r28) goto label_0x28e994;
    r29 = [NSMutableDictionary new];
    r30 = hook_or_fn_0x291444(@"HTSLiveLinkMicBattle", @"userInfos", @"battleId");
    r31 = [NSNumber numberWithUnsignedInteger:r30];
    r32 = [(id)r12 objectForKeyedSubscript:r31];
    r33 = hook_or_fn_0x2a1970(r32, @"userInfos", r31);
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x9b0 objects:&local_0xa70 count:16];
    if (!r34) goto label_0x28e1f8;

label_0x28dfc0: ;

label_0x28dfc4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28dfdc;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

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
    r46 = [(id)r45 isEqual:r43];
    if (!r46) goto label_0x28e1ac;
    r47 = hook_or_fn_0x291444(@"BattleUserInfo_BaseUserInfo", @"nickName", r43);
    r48 = hook_or_fn_0x2a5074(r41, r47, r43);
    r49 = hook_or_fn_0x291444(@"BattleUserInfo_BaseUserInfo", @"avatarThumb", r43);
    r50 = hook_or_fn_0x2a4ffc(r41, r49, r43);
    r51 = hook_or_fn_0x2a6308(r50, r49, r43);
    r52 = [(id)r48 length];
    if (r52) goto label_0x28e13c;
    r53 = [(id)r51 count];
    if (!r53) goto label_0x28e190;
    r54 = [NSDictionary dictionaryWithObjects:&local_0x8e0 forKeys:&local_0x860 count:3];
    r55 = [(id)r29 setObject:r54 forKeyedSubscript:r43];
    r56 = [(id)r29 count];
    goto label_0x28e1b0;

label_0x28e1ac: ;
    if (3 == 3) goto label_0x28e1d8;
    if (3) goto label_0x28e1f8;
    if ((0 + 1) < r34) goto label_0x28dfc4;
    r57 = [(id)r33 countByEnumeratingWithState:&local_0x9b0 objects:&local_0xa70 count:16];
    if (r57) goto label_0x28dfc0;
    goto label_0x28e99c;

label_0x28e204: ;
    if (!r57) goto label_0x28e304;
    r58 = hook_or_fn_0x2a50d0(r41, 2);
    r59 = hook_or_fn_0x2a1c1c(r58, 2);
    r60 = hook_or_fn_0x2a50d0(r41, 4);
    r61 = hook_or_fn_0x2918e4(r41, @[0x801930, @(9007199261256542)]);
    r62 = hook_or_fn_0x2a50d0(r41, 8);
    r63 = hook_or_fn_0x2915f0(r62, 8);
    if (!r59) goto label_0x2902d0;
    r64 = [(id)r60 length];
    if (!r64) goto label_0x2902d0;
    r65 = [(id)r60 isEqual:@"1"];
    if (!r65) goto label_0x28fef0;
    if (!r63) goto label_0x28fef0;
    r66 = [(id)r62 stateTime];
    if (r63 ls r66) goto label_0x28fe00;
    r67 = [(id)r62 battle];
    r68 = [(id)r67 length];
    if (!r68) goto label_0x28fee8;
    r69 = [(id)r62 hasBattleReference:r59];
    if (!r69) goto label_0x28fee8;
    r70 = [(id)r69 active];
    if (!r70) goto label_0x290410;
    r71 = [(id)r70 battleStartTime];
    if (!r71) goto label_0x290c44;
    r72 = [(id)r71 battleStartTime];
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
    r86 = [(id)r75 count];
    if (!r86) goto label_0x28eacc;
    r87 = [NSMutableArray new];
    r88 = [NSMutableSet new];
    r89 = hook_or_fn_0x291444(@"BattleContributorsRankListV2", @"anchorContributors", @"channelId");
    r90 = [NSNumber numberWithUnsignedInteger:r89];
    r91 = [(id)r75 objectForKeyedSubscript:r90];
    r92 = hook_or_fn_0x2a1970(r91, @"anchorContributors", r90);
    r93 = [(id)r92 countByEnumeratingWithState:&local_0x8e0 objects:&local_0xa70 count:16];
    if (!r93) goto label_0x28eae0;

label_0x28e4bc: ;

label_0x28e4c4: ;
    if ((*r51) == (*r51)) goto label_0x28e4d4;
    r94 = DY_SDK_CALL(objc_enumerationMutation, r92);

label_0x28e4d4: ;
    r95 = hook_or_fn_0x2a4d9c(r48[0]);
    r96 = hook_or_fn_0x2a4ffc(r95, 2);
    r97 = hook_or_fn_0x2a4d9c(r96, 2);
    r98 = hook_or_fn_0x2a50d0(r95, 1);
    r99 = hook_or_fn_0x2a1c1c(r98, 1);
    if (!r99) goto label_0x28e96c;
    r100 = [(id)r88 containsObject:r99];
    if ((r100 & 1)) goto label_0x28e96c;
    r101 = [NSMutableArray new];
    r102 = [NSMutableArray new];
    r103 = [NSMutableSet new];
    r104 = hook_or_fn_0x291444(@"BattleAnchorContributors", @"ranksArray", r99);
    r105 = [NSNumber numberWithUnsignedInteger:r104];
    r106 = [(id)r97 objectForKeyedSubscript:r105];
    r107 = hook_or_fn_0x2a1970(r106, @"ranksArray", r105);
    r108 = [(id)r107 countByEnumeratingWithState:&local_0x860 objects:&local_0x9b0 count:16];
    if (!r108) goto label_0x28e890;

label_0x28e5f4: ;

label_0x28e5f8: ;
    if ((*@"avatarURLs") == (*@"avatarURLs")) goto label_0x28e614;
    r109 = DY_SDK_CALL(objc_enumerationMutation, r107);

label_0x28e614: ;
    r110 = hook_or_fn_0x2a4d9c(@"name"[0]);
    r111 = hook_or_fn_0x291444(@"BattleRankUser", @"user");
    r112 = hook_or_fn_0x2a4ffc(r110, r111);
    r113 = hook_or_fn_0x2a4d9c(r112, r111);
    r114 = hook_or_fn_0x29159c(r113, @"HTSLiveUser", @"id_p");
    r115 = hook_or_fn_0x29159c(r113, @"HTSLiveUser", @"idStr");
    if (!r114) goto label_0x28e6b0;
    if (!r115) goto label_0x28e6b0;
    r116 = [(id)r114 isEqual:r115];
    if (!(r116 & 1)) goto label_0x28e6d0;

label_0x28e6b0: ;
    if (!((r115 != 0) ? r115 : r114)) goto label_0x28e6c8;
    r117 = [(id)r103 containsObject:((r115 != 0) ? r115 : r114)];
    if (!(r117 & 1)) goto label_0x28e6e4;

label_0x28e6c8: ;
    goto label_0x28e84c;
    goto label_0x28e86c;
    r118 = [5 addObject:((r115 != 0) ? r115 : r114)];
    r119 = hook_or_fn_0x291444(@"BattleRankUser", @"score", ((r115 != 0) ? r115 : r114));
    r120 = hook_or_fn_0x2a517c(r110, r119, ((r115 != 0) ? r115 : r114));
    r121 = [(id)r120 length];
    if (!r121) goto label_0x28e710;
    r122 = [(id)r102 addObject:r120];

label_0x28e710: ;
    r123 = hook_or_fn_0x291444(@"HTSLiveUser", @"nickname");
    r124 = hook_or_fn_0x2a5074(r113, r123);
    r125 = hook_or_fn_0x291444(@"BattleRankUser", @"rank");
    r126 = hook_or_fn_0x2a50d0(r110, r125);
    r127 = hook_or_fn_0x291444(@"HTSLiveUser", @"avatarThumb");
    r128 = hook_or_fn_0x2a4ffc(r113, r127);
    r129 = hook_or_fn_0x2a6308(r128, r127);
    r130 = [NSDictionary dictionaryWithObjects:&local_0x7e0 forKeys:&local_0x760 count:6];
    r131 = [(id)r101 addObject:r130];
    r132 = [(id)r101 count];
    if (((r132 == 0xc8) ? 4 : 0) == 5) goto label_0x28e86c;
    if (((r132 == 0xc8) ? 4 : 0)) goto label_0x28e890;

label_0x28e86c: ;
    if ((0 + 1) < r108) goto label_0x28e5f8;
    r133 = [(id)r107 countByEnumeratingWithState:&local_0x860 objects:&local_0x9b0 count:16];
    if (r133) goto label_0x28e5f4;
    r134 = [(id)r101 count];
    if (!r134) goto label_0x28e900;
    r135 = [(id)r88 addObject:((r115 != 0) ? r115 : r114)];
    r136 = [(id)r102 count];
    if (!r136) goto label_0x28e910;
    r137 = hook_or_fn_0x2a6864(r102, ((r115 != 0) ? r115 : r114), &local_0x9b0);
    goto label_0x28e914;

label_0x28e900: ;
    goto label_0x28e94c;

label_0x28e914: ;
    r138 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:&local_0xa30 count:3];
    r139 = [(id)r87 addObject:r138];
    if (!r136) goto label_0x28e948;

label_0x28e948: ;
    r140 = [(id)r87 count];
    if (r140 == 8) goto label_0x28ead4;
    if (((0 + 1) + 1) < r93) goto label_0x28e4c4;
    r141 = [(id)r92 countByEnumeratingWithState:&local_0x8e0 objects:&local_0xa70 count:16];
    if (r141) goto label_0x28e4bc;
    goto label_0x28eae0;

label_0x28e994: ;
    if (!r114) goto label_0x28e9e4;
    r142 = [(id)r113 retired];
    r143 = [(id)r142 containsObject:r114];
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
    r153 = [0 allKeys];
    r154 = [(id)r113 canAssociateBattle:r114 channel:r149 start:r152 owners:r153];
    r155 = [(id)r148 isEqual:@"1"];
    if (!(r155 & 1)) goto label_0x28fc54;
    goto label_0x28fc64;

label_0x28eacc: ;
    goto label_0x28eaec;
    r156 = hook_or_fn_0x2a4d9c(payload);
    r157 = [NSMutableArray new];
    r158 = [NSMutableDictionary new];
    r159 = [@[@(9007199261256542), 0x801b40] countByEnumeratingWithState:&local_0x3a0 objects:&local_0x8e0 count:16];
    if (!r159) goto label_0x28f398;

label_0x28eb50: ;

label_0x28eb54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28eb74;
    r160 = DY_SDK_CALL(objc_enumerationMutation, @[@(9007199261256542), 0x801b40]);

label_0x28eb74: ;
    r161 = [(id)r137 objectForKeyedSubscript:v8[v10]];
    r162 = hook_or_fn_0x2a1970(r161, v8[v10]);
    r163 = [(id)r162 countByEnumeratingWithState:&local_0x360 objects:&local_0x860 count:16];
    if (!r163) goto label_0x28f344;

label_0x28ebd4: ;
    if ((*v8) == (*v8)) goto label_0x28ebe8;
    r164 = DY_SDK_CALL(objc_enumerationMutation, r162);

label_0x28ebe8: ;
    r165 = [v8[v10] unsignedIntValue];
    r166 = hook_or_fn_0x2a4d9c(v8[0]);
    r167 = hook_or_fn_0x2a50d0(r166, 1);
    r168 = hook_or_fn_0x2a1c1c(r167, 1);
    if (!r168) goto label_0x28ef68;
    r169 = [(id)r166 objectForKeyedSubscript:@(9007199261256542)];
    r170 = hook_or_fn_0x2a1970(r169, 1, @(9007199261256542));
    r171 = [(id)r170 count];
    if (r165 hi 3) goto label_0x28ec84;
    r172 = [(id)r170 count];

label_0x28ec84: ;
    r173 = [(id)r170 countByEnumeratingWithState:(v29 - 0xa0) objects:&local_0xa70 count:16];
    if (!r173) goto label_0x28ed7c;

label_0x28ecb4: ;

label_0x28ecbc: ;
    if ((*v8) == (*v8)) goto label_0x28eccc;
    r174 = DY_SDK_CALL(objc_enumerationMutation, r170);

label_0x28eccc: ;
    r175 = hook_or_fn_0x2a4d9c(v8[0]);
    r176 = hook_or_fn_0x2a4ffc(r175, 1);
    r177 = hook_or_fn_0x2a4d9c(r176, 1);
    r178 = [(id)r177 objectForKeyedSubscript:0x801ba0];
    if (r178) goto label_0x28ed4c;
    r179 = [(id)r177 objectForKeyedSubscript:@(9007199261256542)];
    if ((0 + 1) < r173) goto label_0x28ecbc;
    r180 = [(id)r170 countByEnumeratingWithState:(v29 - 0xa0) objects:&local_0xa70 count:16];
    if (r180) goto label_0x28ecb4;
    if (!((r179 != 0) & 1)) goto label_0x28ef74;
    r181 = [NSMutableArray new];
    r182 = [NSMutableArray new];
    r183 = [NSMutableDictionary new];
    r184 = [(id)r170 countByEnumeratingWithState:&local_0xa30 objects:&local_0x9b0 count:16];
    if (!r184) goto label_0x28efc0;

label_0x28edcc: ;
    if ((*@"visibleSum") == (*@"visibleSum")) goto label_0x28ede4;
    r185 = DY_SDK_CALL(objc_enumerationMutation, r170);

label_0x28ede4: ;
    r186 = hook_or_fn_0x2a4d9c(@"members"[0]);
    r187 = [(id)r186 objectForKeyedSubscript:@(9007199261256542)];
    r188 = [(id)r187 count];
    if (r188 != 1) goto label_0x28ef90;
    r189 = hook_or_fn_0x2a4ffc(r186, 1, @(9007199261256542));
    r190 = hook_or_fn_0x2a5f18(r189, 1, @(9007199261256542));
    r191 = [(id)r190 objectForKeyedSubscript:@"uid"];
    r192 = [(id)r186 objectForKeyedSubscript:@(9007199261256542)];
    if (!r192) goto label_0x28ee94;
    r193 = hook_or_fn_0x2a517c(r186, 2, @(9007199261256542));
    goto label_0x28ee9c;

label_0x28ee94: ;

label_0x28ee9c: ;
    if (!r191) goto label_0x28ef84;
    r194 = [@"0" length];
    if (!r194) goto label_0x28ef84;
    r195 = [(id)r183 objectForKeyedSubscript:r191];
    if (!r195) goto label_0x28eef0;
    r196 = [(id)r183 objectForKeyedSubscript:r191];
    r197 = [(id)r196 isEqual:@"0"];
    if ((r197 & 1)) goto label_0x28ef30;
    goto label_0x28ef84;
    r198 = [(id)r196 setObject:@"0" forKeyedSubscript:r191];
    r199 = [(id)r190 mutableCopy];
    r200 = [(id)r199 setObject:@"0" forKeyedSubscript:@"contribution"];
    r201 = [(id)r199 setObject:@"pk_contribution" forKeyedSubscript:@"source"];
    r202 = [(id)r181 addObject:r199];
    r203 = [(id)r182 addObject:@"0"];
    r204 = [(id)r181 count];
    if (r204 hi 0xc7) goto label_0x28efa8;
    if ((0 + 1) < r184) goto label_0x28edd0;
    r205 = [(id)r170 countByEnumeratingWithState:&local_0xa30 objects:&local_0x9b0 count:16];
    if (r205) goto label_0x28edcc;
    goto label_0x28efc0;

label_0x28ef68: ;
    goto label_0x28f08c;

label_0x28ef74: ;
    goto label_0x28f088;
    goto label_0x28f070;
    r206 = [(id)r181 count];
    if (!r206) goto label_0x28f324;
    r207 = hook_or_fn_0x2a6864(r182);
    r208 = [NSDictionary dictionaryWithObjects:&local_0x988 forKeys:&local_0x960 count:5];
    if (!r208) goto label_0x28f2c8;
    r209 = [(id)r208 objectForKeyedSubscript:@"id"];
    r210 = [(0 + 1) objectForKeyedSubscript:r209];
    if (!r210) goto label_0x28f2dc;
    r211 = [NSMutableDictionary new];
    r212 = [(id)r210 objectForKeyedSubscript:@"members"];
    r213 = [(id)r212 countByEnumeratingWithState:&local_0x320 objects:&local_0x7e0 count:16];
    if (!r213) goto label_0x28f190;

label_0x28f124: ;

label_0x28f128: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28f138;
    r214 = DY_SDK_CALL(objc_enumerationMutation, r212);

label_0x28f138: ;
    r215 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r216 = [v8[0] objectForKeyedSubscript:@"uid"];
    r217 = [(id)r211 setObject:r215 forKeyedSubscript:r216];
    if ((0 + 1) < r213) goto label_0x28f128;
    r218 = [(id)r212 countByEnumeratingWithState:&local_0x320 objects:&local_0x7e0 count:16];
    if (r218) goto label_0x28f124;
    r219 = [(id)r208 objectForKeyedSubscript:@"members"];
    r220 = [(id)r219 countByEnumeratingWithState:&local_0x2e0 objects:&local_0x760 count:16];
    if (!r220) goto label_0x28f2a8;

label_0x28f1d4: ;

label_0x28f1d8: ;
    if ((*v8) == (*v8)) goto label_0x28f1e8;
    r221 = DY_SDK_CALL(objc_enumerationMutation, r219);

label_0x28f1e8: ;
    r222 = [v8[0] objectForKeyedSubscript:@"uid"];
    r223 = [(id)r211 objectForKeyedSubscript:r222];
    if (!r223) goto label_0x28f280;
    r224 = [v8[0] objectForKeyedSubscript:@"uid"];
    r225 = [(id)r211 objectForKeyedSubscript:r224];
    r226 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r227 = [(id)r225 isEqual:r226];
    if ((0 + 1) < r220) goto label_0x28f1d8;
    r228 = [(id)r219 countByEnumeratingWithState:&local_0x2e0 objects:&local_0x760 count:16];
    if (r228) goto label_0x28f1d4;
    goto label_0x28f2f4;

label_0x28f2c8: ;
    goto label_0x28f2fc;

label_0x28f2dc: ;
    r229 = [(id)r225 setObject:r208 forKeyedSubscript:r211];
    r230 = [@"uid" count];
    if (r230 hi 15) goto label_0x28f2f4;
    r231 = [@"uid" addObject:r208];

label_0x28f2fc: ;
    if ((0 + 1) < r163) goto label_0x28ebd8;
    goto label_0x28f330;

label_0x28f324: ;
    goto label_0x28f078;

label_0x28f330: ;
    r232 = [(id)r162 countByEnumeratingWithState:&local_0x360 objects:&local_0x860 count:16];
    if (r232) goto label_0x28ebd4;
    if ((v10 + 1) < (*r51)) goto label_0x28eb54;
    r233 = [@[@(9007199261256542), 0x801b40] countByEnumeratingWithState:&local_0x3a0 objects:&local_0x8e0 count:16];
    if (r233) goto label_0x28eb50;
    goto label_0x28f39c;

label_0x28f398: ;
    if (!0) goto label_0x28f3c0;
    goto label_0x28fb08;

label_0x28f3c0: ;
    r234 = [NSMutableArray new];
    r235 = [(id)r137 objectForKeyedSubscript:@(9007199261256542)];
    r236 = hook_or_fn_0x2a1970(r235, @(9007199261256542));
    r237 = [(id)r236 countByEnumeratingWithState:&local_0x7e0 objects:&local_0xa70 count:16];
    if (!r237) goto label_0x28f4f4;

label_0x28f424: ;

label_0x28f428: ;
    if ((*r120) == (*r120)) goto label_0x28f438;
    r238 = DY_SDK_CALL(objc_enumerationMutation, r236);

label_0x28f438: ;
    r239 = hook_or_fn_0x2a4d9c(r124[0]);
    r240 = hook_or_fn_0x2a50d0(r239, 1);
    r241 = hook_or_fn_0x2a1c1c(r240, 1);
    if (!r241) goto label_0x28f4b4;
    r242 = hook_or_fn_0x2a4ffc(r239, 2);
    r243 = hook_or_fn_0x2a6c54(r242, r241);
    if (!r243) goto label_0x28f4b4;
    r244 = [(id)r234 addObject:r243];
    r245 = [(id)r234 count];
    if (r245 != 8) goto label_0x28f4c8;
    if (r245 == 8) goto label_0x28faf8;
    if ((0 + 1) < r237) goto label_0x28f428;
    r246 = [(id)r236 countByEnumeratingWithState:&local_0x7e0 objects:&local_0xa70 count:16];
    if (r246) goto label_0x28f424;
    r247 = [(id)r234 count];
    r248 = [NSMutableIndexSet indexSet];
    r249 = [(id)r137 objectForKeyedSubscript:0x801b40];
    r250 = hook_or_fn_0x2a1970(r249, r241, 0x801b40, &local_0xa70);
    r251 = [(id)r250 countByEnumeratingWithState:&local_0x760 objects:&local_0x9b0 count:16];
    if (!r251) goto label_0x28faf0;

label_0x28f588: ;

label_0x28f58c: ;
    if ((*@"contribution") == (*@"contribution")) goto label_0x28f59c;
    r252 = DY_SDK_CALL(objc_enumerationMutation, r250);

label_0x28f59c: ;
    r253 = hook_or_fn_0x2a6c54(@"name"[0], 0);
    if (!r253) goto label_0x28fac8;
    r254 = [(id)r253 objectForKeyedSubscript:@"members"];
    r255 = [(id)r254 valueForKey:@"uid"];
    r256 = [NSSet setWithArray:r255];

label_0x28f608: ;
    if (r247 == 0) goto label_0x28f6e0;
    r257 = [(id)r234 objectAtIndexedSubscript:0];
    r258 = [(id)r257 objectForKeyedSubscript:@"members"];
    r259 = [(id)r254 count];
    r260 = [(id)r258 count];
    if (r259 != r260) goto label_0x28f6d4;
    r261 = [(id)r258 valueForKey:@"uid"];
    r262 = [NSSet setWithArray:r261];
    r263 = [(id)r256 isEqualToSet:r262];
    goto label_0x28f608;

label_0x28f6e0: ;
    if ((0 + @selector(iconOnlyMode)) != 1) goto label_0x28faa4;
    r264 = [(id)r248 containsIndex:((r259 != r260) ? 0 : 9223372036854775807)];
    if ((r264 & 1)) goto label_0x28faa4;
    r265 = [(id)r234 objectAtIndexedSubscript:((r259 != r260) ? 0 : 9223372036854775807)];
    r266 = [NSMutableDictionary new];
    r267 = [(id)r254 countByEnumeratingWithState:(v29 - 0xa0) objects:&local_0x8e0 count:16];
    if (!r267) goto label_0x28f79c;

label_0x28f744: ;

label_0x28f748: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28f758;
    r268 = DY_SDK_CALL(objc_enumerationMutation, r254);

label_0x28f758: ;
    r269 = [v8[0] objectForKeyedSubscript:@"uid"];
    r270 = [(id)r266 setObject:v8[0] forKeyedSubscript:r269];
    if ((0 + 1) < r267) goto label_0x28f748;
    r271 = [(id)r254 countByEnumeratingWithState:(v29 - 0xa0) objects:&local_0x8e0 count:16];
    if (r271) goto label_0x28f744;
    r272 = [NSMutableArray new];
    r273 = [NSMutableArray new];
    r274 = [(id)r265 objectForKeyedSubscript:@"members"];
    r275 = [(id)r274 countByEnumeratingWithState:&local_0xa30 objects:&local_0x860 count:16];
    if (!r275) goto label_0x28fa04;

label_0x28f800: ;
    if ((*@"visibleSum") == (*@"visibleSum")) goto label_0x28f818;
    r276 = DY_SDK_CALL(objc_enumerationMutation, r274);

label_0x28f818: ;
    r277 = [@"members"[0] objectForKeyedSubscript:@"uid"];
    r278 = [(id)r266 objectForKeyedSubscript:r277];
    r279 = [@"members"[0] mutableCopy];
    r280 = [@"members"[0] objectForKeyedSubscript:@"contribution"];
    r281 = hook_or_fn_0x2a1ab4(r280, @"contribution");
    r282 = [(id)r278 objectForKeyedSubscript:@"contribution"];
    r283 = hook_or_fn_0x2a1ab4(r282, @"contribution");
    r284 = [(id)r281 length];
    if (!r284) goto label_0x28f8b4;
    r285 = [(id)r283 length];
    if (!r285) goto label_0x28f8b4;
    r286 = [(id)r281 isEqual:r283];
    if (!r286) goto label_0x28f9c4;
    r287 = [(id)r281 length];
    if (r287) goto label_0x28f8cc;
    r288 = [(id)r283 length];
    if (!r288) goto label_0x28f8cc;
    r289 = [(id)r279 setObject:r283 forKeyedSubscript:@"contribution"];

label_0x28f8cc: ;
    r290 = [(id)r279 objectForKeyedSubscript:@"avatarURLs"];
    r291 = [(id)r290 count];
    if (r291) goto label_0x28f918;
    r292 = [(id)r278 objectForKeyedSubscript:@"avatarURLs"];
    r293 = [(id)r279 setObject:r292 forKeyedSubscript:@"avatarURLs"];

label_0x28f918: ;
    r294 = [(id)r279 objectForKeyedSubscript:@"name"];
    r295 = [(id)r294 length];
    if (r295) goto label_0x28f964;
    r296 = [(id)r278 objectForKeyedSubscript:@"name"];
    r297 = [(id)r279 setObject:r296 forKeyedSubscript:@"name"];
    r298 = [(id)r281 length];
    if (r298) goto label_0x28f974;
    r299 = [(id)r283 length];
    if (!r299) goto label_0x28f988;
    r300 = [(id)r281 length];
    r301 = [(id)r273 addObject:((r300 == 0) ? r283 : r281)];

label_0x28f988: ;
    r302 = [(id)r272 addObject:r279];

label_0x28f994: ;
    if (!1) goto label_0x28f9e4;
    if ((0 + 1) < r275) goto label_0x28f804;
    goto label_0x28f9d0;

label_0x28f9c4: ;
    goto label_0x28f994;

label_0x28f9d0: ;
    r303 = [(id)r274 countByEnumeratingWithState:&local_0xa30 objects:&local_0x860 count:16];
    if (r303) goto label_0x28f800;
    if ((0 & 1)) goto label_0x28fa0c;
    goto label_0x28fa90;
    r304 = [(id)r265 mutableCopy];
    r305 = [(id)r304 setObject:r272 forKeyedSubscript:@"members"];
    r306 = [(id)r273 count];
    if (!r306) goto label_0x28fa4c;
    r307 = hook_or_fn_0x2a6864(r273, r272, @"members");
    goto label_0x28fa54;

label_0x28fa4c: ;

label_0x28fa54: ;
    r308 = [(id)r304 setObject:v2 forKeyedSubscript:@"visibleSum"];
    if (!r306) goto label_0x28fa70;

label_0x28fa70: ;
    r309 = [(id)r234 setObject:r304 atIndexedSubscript:((r259 != r260) ? 0 : 9223372036854775807)];
    r310 = [(id)r248 addIndex:((r259 != r260) ? 0 : 9223372036854775807)];
    if ((1 & 1)) goto label_0x28fabc;
    r311 = [(id)r234 count];
    if (r311 hi 7) goto label_0x28fabc;
    r312 = [(id)r234 addObject:r210];

label_0x28fac8: ;
    if ((1 + 1) < r251) goto label_0x28f58c;
    r313 = [(id)r250 countByEnumeratingWithState:&local_0x760 objects:&local_0x9b0 count:16];
    if (r313) goto label_0x28f588;

label_0x28faf8: ;
    r314 = [NSMutableArray new];
    r315 = [0 count];
    r316 = [((r315 == 0) ? r234 : 0) countByEnumeratingWithState:&local_0x220 objects:&local_0x5e0 count:16];
    if (!r316) goto label_0x28fbcc;

label_0x28fb5c: ;

label_0x28fb60: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28fb70;
    r317 = DY_SDK_CALL(objc_enumerationMutation, ((r315 == 0) ? r234 : 0));

label_0x28fb70: ;
    r318 = [v8[0] objectForKeyedSubscript:@"id"];
    r319 = [(id)r318 length];
    if (!r319) goto label_0x28fbb0;
    r320 = [v8[0] objectForKeyedSubscript:@"id"];
    r321 = [(id)r314 addObject:r320];
    if ((0 + 1) < r316) goto label_0x28fb60;
    r322 = [((r315 == 0) ? r234 : 0) countByEnumeratingWithState:&local_0x220 objects:&local_0x5e0 count:16];
    if (r322) goto label_0x28fb5c;
    r323 = [((r315 == 0) ? r234 : 0) retired];
    r324 = [(id)r323 containsObject:r79];
    if (!(r324 & 1)) goto label_0x28fc04;
    goto label_0x28fea8;

label_0x28fc04: ;
    if (!0) goto label_0x28fd44;
    r325 = [room canAssociateBattle:0 channel:r82 start:r85 owners:r314];
    r326 = [room battle];
    if (!r326) goto label_0x28fd48;
    if (r325) goto label_0x28fd48;

label_0x28fc4c: ;
    goto label_0x28fdf8;

label_0x28fc54: ;
    r327 = [room isEqual:@"3"];

label_0x28fc64: ;
    r328 = hook_or_fn_0x291444(@"HTSLiveBattleSettings", @"finished");
    r329 = hook_or_fn_0x2a50d0(r325, r328);
    r330 = [(id)r329 isEqual:@"1"];
    if (!(r330 & 1)) goto label_0x28fc94;
    goto label_0x28fca8;

label_0x28fc94: ;
    r331 = [@[@"2", @"4", @"5"] containsObject:room];
    if (!(r331 & 1)) goto label_0x28fdb0;

label_0x28fca8: ;
    r332 = [(id)r331 battle];
    r333 = [(id)r332 length];
    if (!(r329 & 1)) goto label_0x28fdc4;
    r334 = [(id)r331 stateTime];
    if ((r333 == 0) < r334) goto label_0x28fdc4;
    r335 = [(id)r331 armyTime];
    if ((r333 == 0) < r335) goto label_0x28fee0;
    r336 = [(id)r331 seatTime];
    if ((r333 == 0) < r336) goto label_0x28fee0;
    if (!0) goto label_0x28fd30;
    r337 = [(id)r336 battle];
    r338 = [(id)r337 length];
    if (!r338) goto label_0x28fd30;
    r339 = [(id)r337 recordBoundBattle:r314 channel:r322 start:r318];
    r340 = [(id)r339 endBattle:r314 clock:r322];
    goto label_0x290e90;

label_0x28fd44: ;

label_0x28fd48: ;
    r341 = hook_or_fn_0x291444(@"BattleSettings", @"finished");
    r342 = hook_or_fn_0x2a50d0(r78, r341);
    r343 = [(id)r342 isEqual:@"1"];
    if (!(r343 & 1)) goto label_0x28fd7c;
    goto label_0x28fd94;

label_0x28fd7c: ;
    r344 = [@[@"2", @"4", @"5"] containsObject:r81];
    if (!(r344 & 1)) goto label_0x28fe08;
    r345 = [(id)r340 stateTime];
    if (v8 >= r345) goto label_0x28fdd0;
    goto label_0x28fea4;

label_0x28fdb0: ;
    r346 = [(id)r331 stateTime];
    if (v8 >= r346) goto label_0x28fecc;

label_0x28fdc4: ;
    goto label_0x290e90;

label_0x28fdd0: ;
    r347 = [0 armyTime];
    if (v8 < r347) goto label_0x28fdf4;
    r348 = [0 seatTime];
    if (v8 >= r348) goto label_0x290274;

label_0x28fdf4: ;

label_0x28fdf8: ;
    goto label_0x28fea8;

label_0x28fe00: ;
    goto label_0x28fef0;

label_0x28fe08: ;
    r349 = [(id)r81 length];
    if (!r349) goto label_0x28fe34;
    r350 = [(id)r81 isEqual:@"1"];
    if ((r350 & 1)) goto label_0x28fe34;
    r351 = [(id)r81 isEqual:@"3"];
    if (!r351) goto label_0x28fea0;
    if (((r85 == 0) ? 0 : r12) != 1) goto label_0x28fe4c;
    r352 = [(id)r351 battleStartTime];
    if (!r352) goto label_0x290418;

label_0x28fe4c: ;
    r353 = [(id)r344 openedTime];

label_0x28fe58: ;
    r354 = [(id)r344 battle];
    if (!r354) goto label_0x290450;
    r355 = [(id)r344 active];
    if (!r355) goto label_0x28fe9c;
    if (v8 < r353) goto label_0x28fe9c;
    r356 = [(id)r355 strictBoundary];
    if (!r356) goto label_0x290438;
    if (v8 != r353) goto label_0x290438;

label_0x28fea4: ;
    goto label_0x28de84;

label_0x28fecc: ;
    r357 = [0 armyTime];
    if (v8 >= r357) goto label_0x29007c;

label_0x28fee0: ;
    goto label_0x290e90;

label_0x28fee8: ;

label_0x28fef0: ;
    r358 = [(id)v0 retired];
    r359 = [(id)r358 containsObject:r353];
    if (!r359) goto label_0x28ff14;
    if (!0) goto label_0x28ffa4;

label_0x28ff14: ;
    if ((r234 & 1)) goto label_0x28ff28;
    r360 = [@[@"2", @"3", @"4", @"5"] containsObject:room];
    if (!r360) goto label_0x28ffa4;

label_0x28ff28: ;
    r361 = [(id)r344 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x6e0 count:16];
    if (!r361) goto label_0x28ffb0;

label_0x28ff54: ;

label_0x28ff58: ;
    if ((*v8) == (*v8)) goto label_0x28ff68;
    r362 = DY_SDK_CALL(objc_enumerationMutation, r344);

label_0x28ff68: ;
    if ((0 & 1)) goto label_0x28ff84;
    r363 = [(id)v0 hasBattleReference:v8[0]];
    if ((0 + 1) < r361) goto label_0x28ff58;
    r364 = [(id)r344 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x6e0 count:16];
    if (r364) goto label_0x28ff54;
    goto label_0x28ffb4;

label_0x28ffa4: ;
    goto label_0x2902d4;

label_0x28ffb0: ;
    if ((1 & 1)) goto label_0x28ffd4;
    if (!r318) goto label_0x28ffd4;
    r365 = [(id)r344 battleStartTime];
    if (!r365) goto label_0x28ffd4;
    r366 = [(id)r365 battleStartTime];
    if (r318 != r366) goto label_0x290074;

label_0x28ffd4: ;
    if ((v8 & 1)) goto label_0x290018;
    r367 = [(id)v0 active];
    if (!r367) goto label_0x290018;
    r368 = [(id)r367 provisional];
    if ((r368 & 1)) goto label_0x29001c;
    if (!r318) goto label_0x29001c;
    r369 = [(id)r368 battleStartTime];
    if (!r369) goto label_0x290c34;
    r370 = [(id)r369 battleStartTime];
    goto label_0x290c38;

label_0x290018: ;

label_0x29001c: ;
    r371 = [(id)v0 stateTime];
    if (v8 >= r371) goto label_0x290030;
    if (!0) goto label_0x2902d0;

label_0x290030: ;
    if (!((0 + 1) & 1)) goto label_0x2902ac;

label_0x290038: ;
    if (!(1 & 1)) goto label_0x290f04;
    r372 = [(id)r234 battle];
    if (!r372) goto label_0x290ec8;
    r373 = [(id)r234 stateTime];
    if (v8 == r373) goto label_0x290070;
    r374 = [(id)r373 armyTime];
    if (v8 >= r374) goto label_0x290eb0;

label_0x290074: ;
    goto label_0x2912b4;

label_0x29007c: ;
    r375 = [0 battle];
    r376 = [(id)r375 length];
    if (!(0 & 1)) goto label_0x2902e4;
    r377 = [0 active];
    if (!r377) goto label_0x290c2c;
    r378 = room.length;
    if (!((r378 == 0) & 1)) goto label_0x290c2c;
    r379 = [(id)r375 battleStartTime];
    r380 = [(id)r375 openedTime];
    if (v9 < ((r318 == 0) ? ((r380 < r318) ? r380 : r318) : r380)) goto label_0x290c2c;
    r381 = [(id)r380 provisional];
    if ((r381 & 1)) goto label_0x290114;
    r382 = [(id)r381 boundBattle];
    r383 = [(id)r382 length];
    r384 = [(id)r382 recordBoundBattle:1 channel:r344 start:r318];
    if (!r372) goto label_0x29014c;
    r385 = [(id)r318 setProvisional:0];
    r386 = [(id)r318 stateTime];
    r387 = [(id)r318 setStateTime:((r386 hi (r383 == 0)) ? r386 : (r383 == 0))];

label_0x29014c: ;
    if (!r372) goto label_0x29021c;
    r388 = [(id)v0 unboundTeams];
    r389 = [(id)r388 count];
    if (!r389) goto label_0x290218;
    r390 = [(id)r382 unboundTime];
    r391 = [(id)r382 openedTime];
    if (r390 < r391) goto label_0x290218;
    r392 = [(id)r382 unboundTime];
    r393 = [(id)r382 armyTime];
    if (r392 < r393) goto label_0x290218;
    r394 = [(id)r393 strictBoundary];
    if ((r394 & 1)) goto label_0x29021c;
    r395 = [(id)r382 unboundTeams];
    r396 = [(id)r382 seats];
    r397 = hook_or_fn_0x291620(r395, r396);
    r398 = [(id)r382 setTeams:r397];
    r399 = [(id)r382 unboundTime];
    r400 = [(id)r382 setArmyTime:r399];
    r401 = [NSDate date];
    r402 = [(id)r382 setUpdated:r401];

label_0x29021c: ;
    r403 = [(id)r401 setUnboundTeams:0];
    r404 = [(id)r401 setUnboundTime:0];
    r405 = [(id)r256 count];
    if (!r405) goto label_0x290e8c;
    r406 = [(id)r405 profiles];
    r407 = [(id)r256 isEqual:r406];
    if ((r407 & 1)) goto label_0x290e90;
    r408 = [(id)r406 setProfiles:r256];
    goto label_0x290e90;

label_0x290274: ;
    if (!r353) goto label_0x290298;
    r409 = [(id)v0 battle];
    r410 = [(id)r409 length];
    if (!r410) goto label_0x290298;
    r411 = [(id)r409 recordBoundBattle:r79 channel:r82 start:r85];

label_0x290298: ;
    r412 = [(id)v0 endBattle:v2 clock:v3];
    goto label_0x28fc4c;
    r413 = [(id)r412 armyTime];
    if (v8 < r413) goto label_0x2902d0;
    r414 = [(id)r412 seatTime];
    if (v8 >= r414) goto label_0x290038;

label_0x2902d0: ;
    goto label_0x28de3c;

label_0x2902e4: ;
    if (!(v8 & 1)) goto label_0x290c18;
    r415 = [0 battle];
    r416 = [(id)r415 length];
    if (!r416) goto label_0x290328;
    r417 = [(id)r382 battle];
    r418 = [(id)r382 retireBattle:r417];
    r419 = [(id)r382 setStrictBoundary:1];

label_0x290328: ;
    r420 = [(id)r417 clearFinalSnapshot];
    r421 = [(id)r417 setSeats:0];
    r422 = [(id)r417 setTeamScores:0];
    r423 = [(id)r417 setSeatTime:0];
    r424 = [(id)r417 setSettled:0];
    r425 = [(id)r417 setBattleRooms:0];
    r426 = [(id)r417 setBattle:1];
    r427 = [(id)r417 setBoundBattle:0];
    r428 = [(id)r417 setBattleStartTime:0];
    r429 = [(id)r417 setActive:1];
    r430 = [(id)r417 setProvisional:0];
    r431 = [(id)r417 setStateTime:r382];
    r432 = [(id)r417 setOpenedTime:((r406 == 0) ? r382 : r406)];
    r433 = [(id)r417 recordBoundBattle:1 channel:r344 start:r406];
    if (r416) goto label_0x2903cc;
    r434 = [(id)r406 unboundTime];
    r435 = [(id)r406 openedTime];
    if (r434 >= r435) goto label_0x2912bc;

label_0x2903cc: ;

label_0x2903d4: ;
    r436 = [(id)v0 setTeams:0];
    if (!0) goto label_0x2903e8;

label_0x2903e8: ;
    r437 = [(id)v0 teams];
    r438 = [(id)r437 count];
    if (!r438) goto label_0x290df8;
    r439 = [(id)r438 unboundTime];
    goto label_0x290dfc;

label_0x290410: ;
    goto label_0x28feec;

label_0x290418: ;
    r440 = [(id)r344 openedTime];
    goto label_0x28fe58;

label_0x290438: ;
    r441 = [(id)v0 armyTime];
    if (v8 < r441) goto label_0x28fea0;

label_0x290450: ;
    r442 = [0 count];
    if (!r442) goto label_0x290a68;
    r443 = [NSMutableDictionary new];
    r444 = [(id)r234 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x560 count:16];
    if (!r444) goto label_0x290508;

label_0x290490: ;

label_0x290494: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2904a4;
    r445 = DY_SDK_CALL(objc_enumerationMutation, r234);

label_0x2904a4: ;
    r446 = [v8[0] objectForKeyedSubscript:@"id"];
    r447 = [(id)r446 length];
    if (!r447) goto label_0x2904e8;
    r448 = [v8[0] objectForKeyedSubscript:@"id"];
    r449 = [(id)r443 setObject:v8[0] forKeyedSubscript:r448];
    if ((0 + 1) < r444) goto label_0x290494;
    r450 = [(id)r234 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x560 count:16];
    if (r450) goto label_0x290490;
    r451 = [NSMutableArray new];
    r452 = [0 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x4e0 count:16];
    if (!r452) goto label_0x290840;

label_0x290554: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29056c;
    r453 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x29056c: ;
    r454 = [v8[0] objectForKeyedSubscript:@"id"];
    r455 = [(id)r443 objectForKeyedSubscript:r454];
    r456 = hook_or_fn_0x2919ac(v8[0], r455, r454);
    r457 = [(id)r456 mutableCopy];
    r458 = [(id)r457 objectForKeyedSubscript:@"members"];
    r459 = [(id)r458 mutableCopy];
    r460 = [(id)r459 valueForKey:@"uid"];
    r461 = [NSMutableSet setWithArray:r460];
    r462 = [(id)r455 objectForKeyedSubscript:@"members"];
    r463 = [(id)r462 countByEnumeratingWithState:&local_0x8e0 objects:&local_0xa70 count:16];
    if (!r463) goto label_0x2906d4;

label_0x290648: ;

label_0x29064c: ;
    if ((*r51) == (*r51)) goto label_0x29065c;
    r464 = DY_SDK_CALL(objc_enumerationMutation, r462);

label_0x29065c: ;
    r465 = [r48[0] objectForKeyedSubscript:@"uid"];
    r466 = [(id)r461 containsObject:r465];
    if ((r466 & 1)) goto label_0x2906bc;
    r467 = [(id)r459 count];
    if (r467 hi 0xc7) goto label_0x2906d4;
    r468 = [r48[0] objectForKeyedSubscript:@"uid"];
    r469 = [(id)r461 addObject:r468];
    r470 = [(id)r459 addObject:r48[0]];
    if ((0 + 1) < r463) goto label_0x29064c;
    r471 = [(id)r462 countByEnumeratingWithState:&local_0x8e0 objects:&local_0xa70 count:16];
    if (r471) goto label_0x290648;
    r472 = [NSMutableArray new];
    r473 = [(id)r459 countByEnumeratingWithState:&local_0x860 objects:&local_0x9b0 count:16];
    if (!r473) goto label_0x290780;

label_0x290700: ;

label_0x290704: ;
    if ((*@"avatarURLs") == (*@"avatarURLs")) goto label_0x290714;
    r474 = DY_SDK_CALL(objc_enumerationMutation, r459);

label_0x290714: ;
    r475 = [@"name"[0] objectForKeyedSubscript:@"contribution"];
    r476 = hook_or_fn_0x2a1ab4(r475, @"contribution");
    r477 = [(id)r476 length];
    if (!r477) goto label_0x290768;
    r478 = [@"name"[0] objectForKeyedSubscript:@"contribution"];
    r479 = [(id)r472 addObject:r478];
    if ((0 + 1) < r473) goto label_0x290704;
    r480 = [(id)r459 countByEnumeratingWithState:&local_0x860 objects:&local_0x9b0 count:16];
    if (r480) goto label_0x290700;
    r481 = [(id)r457 setObject:r459 forKeyedSubscript:@"members"];
    r482 = [(id)r472 count];
    if (!r482) goto label_0x2907c0;
    r483 = hook_or_fn_0x2a6864(r472, r459, @"members");
    goto label_0x2907c8;

label_0x2907c0: ;

label_0x2907c8: ;
    r484 = [(id)r457 setObject:@"" forKeyedSubscript:@"visibleSum"];
    if (!r482) goto label_0x2907f0;
    r485 = [(id)r274 addObject:r457];
    if ((r476 + 1) < r210) goto label_0x290558;
    r486 = [0 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x4e0 count:16];
    if (r486) goto label_0x290554;

label_0x290840: ;
    r487 = [0 valueForKey:@"id"];
    r488 = [NSSet setWithArray:r487];
    r489 = [(id)r234 countByEnumeratingWithState:&local_0x160 objects:&local_0x460 count:16];
    if (!r489) goto label_0x290a4c;

label_0x29089c: ;

label_0x2908a8: ;
    if ((*v8) == r457) goto label_0x2908b8;
    r490 = DY_SDK_CALL(objc_enumerationMutation, r234);

label_0x2908b8: ;
    r491 = [v8[0] objectForKeyedSubscript:@"id"];
    r492 = [(id)r488 containsObject:r491];
    if ((r492 & 1)) goto label_0x290a2c;
    r493 = [v8[0] objectForKeyedSubscript:@"members"];
    r494 = [(id)r493 valueForKey:@"uid"];
    r495 = [NSSet setWithArray:r494];
    r496 = [v8[0] objectForKeyedSubscript:@"id"];
    r497 = [(id)r496 length];
    if (!r497) goto label_0x290960;
    r498 = [(id)r274 count];
    if (r498 hi 7) goto label_0x290a28;
    r499 = [(id)r274 addObject:v8[0]];
    goto label_0x290a28;
    r500 = [0 countByEnumeratingWithState:&local_0x120 objects:&local_0x3e0 count:16];
    if (!r500) goto label_0x290a08;

label_0x290980: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x290990;
    r501 = DY_SDK_CALL(objc_enumerationMutation, 0);
    r502 = [(*v8)[0] objectForKeyedSubscript:@"members"];
    r503 = [(id)r502 valueForKey:@"uid"];
    r504 = [NSSet setWithArray:r503];
    r505 = [(id)r495 isEqual:r504];
    if ((r505 & 1)) goto label_0x290a18;
    if ((0 + 1) < r500) goto label_0x290984;
    r506 = [0 countByEnumeratingWithState:&local_0x120 objects:&local_0x3e0 count:16];
    if (r506) goto label_0x290980;
    goto label_0x290948;
    if ((0 + 1) < r489) goto label_0x2908a8;
    r507 = [(id)r234 countByEnumeratingWithState:&local_0x160 objects:&local_0x460 count:16];
    if (r507) goto label_0x29089c;
    goto label_0x290a6c;

label_0x290a68: ;

label_0x290a6c: ;
    r508 = [(id)r234 count];
    if (!r508) goto label_0x290bf8;
    r509 = [(id)r507 battle];
    if (!r234) goto label_0x290bec;
    r510 = [(id)r507 battle];
    if (r510) goto label_0x290b54;
    r511 = [(id)r510 setBattle:r79];
    r512 = [(id)r510 setProvisional:1];
    r513 = [(id)r510 setActive:1];
    r514 = [(id)r510 setStateTime:r507];
    r515 = [(id)r510 setOpenedTime:((r85 != 0) ? r85 : r507)];
    r516 = [(id)r510 setUnboundTime:0];
    r517 = [(id)r510 setUnboundTeams:0];
    r518 = [(id)r510 nextBattle];
    r519 = [(id)r79 isEqual:r518];
    if (!r519) goto label_0x290b54;
    r520 = [(id)r519 nextProfiles];
    r521 = [(id)r519 setProfiles:r520];
    r522 = [(id)r519 setNextBattle:0];
    r523 = [(id)r519 setNextProfiles:0];
    r524 = [(id)r523 provisional];
    if (r79) goto label_0x290b64;
    if (r524) goto label_0x290bf8;

label_0x290b64: ;
    if (!r79) goto label_0x290b70;
    r525 = [(id)v0 recordBoundBattle:r79 channel:r82 start:r85];

label_0x290b70: ;
    r526 = [(id)r79 setStatus:@"正在接收本场 PK 贡献"];
    r527 = [(id)r79 setArmyTime:@"正在接收本场 PK 贡献"];
    r528 = [(id)r79 seats];
    r529 = hook_or_fn_0x291620(r234, r528, @"正在接收本场 PK 贡献");
    r530 = [(id)r79 setTeams:r529];
    r531 = [NSDate date];
    r532 = [(id)r79 setUpdated:r531];
    goto label_0x290c04;

label_0x290bec: ;
    r533 = [(id)v0 unboundTime];
    if (v8 >= r533) goto label_0x290c50;

label_0x290bf8: ;

label_0x290c00: ;

label_0x290c04: ;
    goto label_0x28fea8;
    r534 = [(id)r506 setNextBattle:1];
    r535 = [(id)r506 setNextProfiles:r457];

label_0x290c2c: ;
    goto label_0x290e8c;

label_0x290c34: ;

label_0x290c38: ;
    goto label_0x29001c;

label_0x290c44: ;

label_0x290c48: ;
    goto label_0x28feec;
    r536 = [(id)r531 setUnboundTeams:r234];
    r537 = [(id)r531 setUnboundTime:r234];
    r538 = [NSMutableArray new];
    r539 = [(id)r234 countByEnumeratingWithState:&local_0x8e0 objects:&local_0xa70 count:16];
    if (!r539) goto label_0x290dc4;

label_0x290ca4: ;

label_0x290ca8: ;
    if ((*r51) == (*r51)) goto label_0x290cb8;
    r540 = DY_SDK_CALL(objc_enumerationMutation, r234);

label_0x290cb8: ;
    r541 = [NSMutableArray new];
    r542 = [r48[0] objectForKeyedSubscript:@"members"];
    r543 = [(id)r542 countByEnumeratingWithState:&local_0x860 objects:&local_0x9b0 count:16];
    if (!r543) goto label_0x290d40;

label_0x290cfc: ;

label_0x290d00: ;
    if ((*@"avatarURLs") == (*@"avatarURLs")) goto label_0x290d10;
    r544 = DY_SDK_CALL(objc_enumerationMutation, r542);

label_0x290d10: ;
    r545 = [@"name"[0] mutableCopy];
    r546 = [(id)r545 removeObjectForKey:@"contribution"];
    r547 = [(id)r541 addObject:r545];
    if ((0 + 1) < r543) goto label_0x290d00;
    r548 = [(id)r542 countByEnumeratingWithState:&local_0x860 objects:&local_0x9b0 count:16];
    if (r548) goto label_0x290cfc;
    r549 = [r48[0] objectForKeyedSubscript:@"id"];
    r550 = [NSDictionary dictionaryWithObjects:&local_0x7e0 forKeys:&local_0x760 count:2];
    r551 = [(id)r538 addObject:r550];
    if ((0 + 1) < r539) goto label_0x290ca8;
    r552 = [(id)r234 countByEnumeratingWithState:&local_0x8e0 objects:&local_0xa70 count:16];
    if (r552) goto label_0x290ca4;
    r553 = [(*@"avatarURLs") setTeams:r538];
    r554 = [(*@"avatarURLs") setStatus:@"已收到成员名单，正在确认场次"];
    goto label_0x290c00;

label_0x290df8: ;
    r555 = [(id)r549 setArmyTime:0];
    r556 = [(id)r549 teams];
    r557 = [(id)r556 count];
    if (!r557) goto label_0x290e3c;
    r558 = [NSDate date];
    goto label_0x290e40;

label_0x290e3c: ;

label_0x290e40: ;
    r559 = [(id)v0 setUpdated:0];
    if (!r557) goto label_0x290e54;
    r560 = [(id)r556 setUnboundTeams:0];
    r561 = [(id)r556 setUnboundTime:0];
    r562 = [(id)r556 setProfiles:(*r51)];
    r563 = [(id)r556 setStatus:@"正在接收本场 PK 贡献与成员名单"];

label_0x290e8c: ;
    goto label_0x28de84;
    r564 = [1 seatTime];
    if (v8 < r564) goto label_0x290074;

label_0x290ec8: ;
    r565 = [1 battle];
    if (!r565) goto label_0x290f04;
    r566 = [1 battle];
    r567 = [1 retireBattle:r566];
    r568 = [1 setStrictBoundary:1];

label_0x290f04: ;
    if (!r545) goto label_0x290fc0;
    r569 = [@"contribution" countByEnumeratingWithState:&local_0x260 objects:&local_0x660 count:16];
    if (!r569) goto label_0x290f84;

label_0x290f30: ;

label_0x290f34: ;
    if ((*v8) == (*v8)) goto label_0x290f44;
    r570 = DY_SDK_CALL(objc_enumerationMutation, @"contribution");

label_0x290f44: ;
    r571 = [(id)v0 retired];
    r572 = [(id)r571 removeObject:v8[0]];
    if ((0 + 1) < r569) goto label_0x290f34;
    r573 = [@"contribution" countByEnumeratingWithState:&local_0x260 objects:&local_0x660 count:16];
    if (r573) goto label_0x290f30;
    if (((0 + 1) & 1)) goto label_0x290fc4;

label_0x290f90: ;
    r574 = [(id)v0 cacheFinalSnapshot];
    if (((0 + 1) & 1)) goto label_0x290fc8;

label_0x290f9c: ;
    if (w8 != 1) goto label_0x291010;
    r575 = [v8[0] active];
    if (!(r575 & 1)) goto label_0x291018;
    goto label_0x291040;

label_0x290fc0: ;
    if (!((0 + 1) & 1)) goto label_0x290f90;

label_0x290fc4: ;
    if (!((0 + 1) & 1)) goto label_0x290f9c;
    r576 = [v8[0] clearFinalSnapshot];
    r577 = [v8[0] setSeats:0];
    r578 = [v8[0] setTeamScores:0];
    r579 = [v8[0] setSeatTime:0];
    r580 = [v8[0] setSettled:0];
    r581 = [v8[0] setBattleRooms:0];
    r582 = [v8[0] setBoundBattle:0];
    r583 = [v8[0] setBattleStartTime:0];
    goto label_0x291018;

label_0x291010: ;
    r584 = [v8[0] setTeams:0];
    r585 = [v8[0] setUpdated:0];
    r586 = [v8[0] setOpenedTime:((r557 != 0) ? r557 : v8)];
    r587 = [v8[0] setArmyTime:0];

label_0x291040: ;
    if (!r557) goto label_0x291060;
    r588 = [v8[0] setBattleStartTime:r557];
    r589 = [v8[0] openedTime];
    r590 = [v8[0] setOpenedTime:((r589 < r557) ? r589 : r557)];

label_0x291060: ;
    if ((0 & 1)) goto label_0x2910dc;
    if (!r538) goto label_0x2910a4;
    r591 = [(id)v0 nextBattle];
    r592 = [(*@"avatarURLs") isEqual:r591];
    if (!r592) goto label_0x2910b0;
    r593 = [(id)r592 nextProfiles];
    goto label_0x2910b8;

label_0x2910a4: ;
    goto label_0x2910b8;

label_0x2910b0: ;

label_0x2910b8: ;
    r594 = [(id)v0 setProfiles:0];
    if (!0) goto label_0x2910cc;

label_0x2910cc: ;
    if (!r538) goto label_0x2910dc;

label_0x2910dc: ;
    r595 = [v8[0] nextBattle];
    r596 = [(*@"avatarURLs") isEqual:r595];
    if (!r596) goto label_0x29110c;
    r597 = [v8[0] setNextBattle:0];
    r598 = [v8[0] setNextProfiles:0];

label_0x29110c: ;
    if (!r538) goto label_0x2911c8;
    r599 = [v8[0] provisional];
    if ((r538 & 1)) goto label_0x29113c;
    r600 = [v8[0] openedTime];
    r601 = [v8[0] setOpenedTime:((r600 < r538) ? r600 : r538)];

label_0x29113c: ;
    r602 = [v8[0] unboundTeams];
    r603 = [(id)r602 count];
    if (!r603) goto label_0x2911c0;
    r604 = [0 unboundTime];
    r605 = [0 openedTime];
    if (r604 < r605) goto label_0x2911c0;
    r606 = [v8[0] strictBoundary];
    if ((r606 & 1)) goto label_0x2911c8;
    r607 = [v8[0] unboundTeams];
    r608 = [v8[0] setTeams:r607];
    r609 = [v8[0] unboundTime];
    r610 = [v8[0] setArmyTime:r609];
    r611 = [NSDate date];
    r612 = [v8[0] setUpdated:r611];
    r613 = [v8[0] setUnboundTeams:0];
    r614 = [v8[0] setUnboundTime:0];
    r615 = [v8[0] setProvisional:0];
    if (((0 + 1) & 1)) goto label_0x2911fc;
    r616 = [v8[0] battle];
    if (r616) goto label_0x291204;
    r617 = [v8[0] setBattle:(*@"avatarURLs")];

label_0x291204: ;
    r618 = [v8[0] setActive:r538];
    r619 = [v8[0] stateTime];
    r620 = [v8[0] setStateTime:((r619 hi v8) ? r619 : v8)];
    r621 = [v8[0] recordBattleReferences:@"contribution"];
    if (!(r538 & 1)) goto label_0x29128c;
    r622 = [v8[0] teams];
    r623 = [v8[0] seats];
    r624 = hook_or_fn_0x291620(r622, r623, @"contribution");
    r625 = [v8[0] setTeams:r624];
    goto label_0x2912ac;

label_0x29128c: ;
    r626 = [(id)v0 setSeats:0];
    r627 = [v8[0] setTeamScores:0];
    r628 = [v8[0] retireBattle:(*@"avatarURLs")];
    r629 = [v8[0] setStatus:@"当前没有可确认的进行中 PK"];

label_0x2912b4: ;
    goto label_0x2902d4;

label_0x2912bc: ;
    r630 = [(id)v0 unboundTeams];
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

// [0x2913f0..0x291444]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
