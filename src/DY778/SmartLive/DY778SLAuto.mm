// ============================================================================
//  DY778SLAuto.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLAuto : NSObject
//  Layout    : Binary Class @ 0x886c90 | Instance Size: 168 bytes
//  Members   : 19 ivars, 4 properties, 21 methods, 15 helper/hook funcs
//  Pref Keys : DY778.SuperLucky.Native, DY778.superLucky.taskContext
//  Class Refs: DY778SLCoordinator, DY778SLOTarget, IESLiveLotteryFragment, LynxTouchEvent, LynxView, NSArray, NSAttributedString, NSCharacterSet (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x35063c..0x350688] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x35063c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88edd0)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(activate:), arg0);
    return r1;
}

// [0x350688..0x3506e4] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x350688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(resign:), arg0);
    return (g_data_0x88edd8)(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x3506e4..0x350738] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x3506e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(leave:), arg0);
    return (g_data_0x88ede0)(arg0, arg1, arg0, arg3);
    return arg0;
}

// [0x350738..0x350860] // GlobalBlock struct @ 0x748050 | Refs: NSArray, NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x350738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, r2, __global_block_0x35088c);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r5) goto label_0x350844;

label_0x3507e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3507f8;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), (*DYVal(v8))[0], 0, r7, __global_block_0x350860);
    if ((0 + 1) < r5) goto label_0x3507ec;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r9) goto label_0x3507e8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x35085c;
    return r1;

label_0x35085c: ;

label_0x3507ec: ;
label_0x3507f8: ;
label_0x350844: ;
    return (DYVal)DYVal();
}

// [0x350860..0x35088c] // GlobalBlock struct @ 0x748090 | Refs: DY778SLCoordinator
DYVal __global_block_invoke_0x350860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(tick));
    return r1;
}

// [0x35088c..0x3508ec] // GlobalBlock struct @ 0x748070 | Refs: DY778SLCoordinator
DYVal __global_block_invoke_0x35088c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(pauseAutomatic));
    r3 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(button));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    return r3;
}

// [0x3508ec..0x3509e0]
DYVal hook_or_fn_0x3508ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x350928;

label_0x35090c: ;
    if (!(*DYVal(arg0))) goto label_0x35092c;
    r1 = DYCallSDK(memchr, "rnNoORV", (*DYVal(arg0)), 8);
    if (!r1) goto label_0x35092c;
    if ((arg0 + 1)) goto label_0x35090c;

label_0x350928: ;

label_0x35092c: ;
    r2 = DYMsg(arg1, @selector(isEqual:), @"@");
    if (!r2) goto label_0x350948;
    goto label_0x3509cc;

label_0x350948: ;
    r3 = DYMsg(arg1, @selector(isEqual:), @"B");
    if (!r3) goto label_0x350978;
    if (g_data_0x611b95 == 0x63) goto label_0x35096c;
    if (g_data_0x611b95 != 0x42) goto label_0x3509b0;

label_0x35096c: ;
    goto label_0x3509cc;

label_0x350978: ;
    r4 = DYMsg(arg1, @selector(isEqual:), @"CGSize");
    if (!r4) goto label_0x350994;
    goto label_0x3509c4;

label_0x350994: ;
    r5 = DYMsg(arg1, @selector(isEqual:), @"CGRect");
    if (!r5) goto label_0x3509b8;
    goto label_0x3509c4;

label_0x3509b0: ;
    goto label_0x3509d0;
    r6 = DYMsg(arg1, @selector(UTF8String));
    r7 = DYCallSDK(strcmp, 0, r6);

label_0x3509cc: ;
    return (r7 == 0);

label_0x3509b8: ;
label_0x3509c4: ;
label_0x3509d0: ;
    return (DYVal)DYVal();
}

// [0x3509e0..0x3509e4] // GlobalBlock struct @ 0x748030
DYVal __global_block_invoke_0x3509e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3502c8(arg0, arg1, arg2, arg3);
}

// [0x353d30..0x353d7c] // Refs: NSNumber
DYVal hook_or_fn_0x353d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(objectForKey:), arg1);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg1, arg3);
    if (!(r3 & 1)) goto label_0x353d68;
    r4 = DYMsg(r1, @selector(boolValue));
    goto label_0x353d6c;

label_0x353d68: ;
    return 0;

label_0x353d6c: ;
    return (DYVal)DYVal();
}

// [0x353d7c..0x353dc8] // Refs: NSNumber
DYVal hook_or_fn_0x353d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(objectForKey:), arg1);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg1, arg3);
    if (!(r3 & 1)) goto label_0x353db8;
    r4 = DYMsg(r1, @selector(doubleValue));
    return r1;

label_0x353db8: ;
    return (DYVal)DYVal();
}

// [0x353dc8..0x353e18] // Refs: NSNumber
DYVal hook_or_fn_0x353dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(objectForKey:), @"status_code");
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"status_code", arg3);
    if (!(r3 & 1)) goto label_0x353e04;
    r4 = DYMsg(r1, @selector(longLongValue));
    goto label_0x353e08;

label_0x353e04: ;
    return 0;

label_0x353e08: ;
    return (DYVal)DYVal();
}

// [0x353e18..0x353e84] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x353e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x353e48;
    goto label_0x353e74;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x353e6c;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x353e74;

label_0x353e6c: ;
    return @"";

label_0x353e48: ;
label_0x353e74: ;
    return (DYVal)DYVal();
}

// [0x353e84..0x353f40] // Keys: DY778.superLucky.taskContext | Refs: NSThread
DYVal hook_or_fn_0x353e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    r3 = DYMsg(r2, @selector(objectForKey:), @"DY778.superLucky.taskContext");
    r4 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r5 = DYMsg(r4, @selector(threadDictionary));
    if (!arg0) goto label_0x353f1c;
    r6 = DYMsg(r5, @selector(setObject:forKey:), arg0, @"DY778.superLucky.taskContext");
    goto label_0x353f2c;

label_0x353f1c: ;
    r7 = DYMsg(r5, @selector(removeObjectForKey:), @"DY778.superLucky.taskContext");
    return r3;

label_0x353f2c: ;
    return (DYVal)DYVal();
}

// [0x353f40..0x353f5c]
DYVal hook_or_fn_0x353f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x353e84(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x353f5c..0x356824] // Refs: DY778SLOTarget, IESLiveLotteryFragment, LynxTouchEvent, LynxView
DYVal hook_or_fn_0x353f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r224, r225, r226, r227;
    DYVal r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241, r242, r243;
    DYVal r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256, r257, r258, r259;
    DYVal r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272, r273, r274, r275;
    DYVal r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288, r289, r290, r291;
    DYVal r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304, r305, r306, r307;
    DYVal r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320, r321, r322, r323;
    DYVal r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336, r337, r338, r339;
    DYVal r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352, r353, r354, r355;
    DYVal r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368, r369, r370, r371;
    DYVal r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384, r385, r386, r387;
    DYVal r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400, r401, r402, r403;
    DYVal r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416, r417, r418, r419;
    DYVal r420, tmp221, tmp222, tmp223;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x268, local_0x278, local_0x288, local_0x290, local_0x2e8, local_0x340, local_0x3c0;
    DYVal local_0x440, local_0x4c0, local_0x4c8, local_0x4d0, local_0x550, local_0x590, local_0x610;
    DYVal stack_chk_guard, v0, v1, v10, v2, v3, v4, v5, v6, v8, v9, w1, w9;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d8 = 0.0;
    if (!arg2) goto label_0x354578;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x354578;
    r2 = hook_or_fn_0x190cc4(@"superLucky.enabled", arg1, arg2, arg3);
    if (!r2) goto label_0x354578;
    r3 = hook_or_fn_0x2f7764(arg0, arg1, arg2, arg3);
    r4 = DYMsg(arg1, @selector(isEqual:), r3);
    if (!r4) goto label_0x354574;
    r5 = hook_or_fn_0x302d00(arg0, arg1, r3, arg3);
    if (!(r5 & 1)) goto label_0x354574;
    r6 = hook_or_fn_0x2dba18(arg1, arg1, r3, arg3);
    if ((r6 & 1)) goto label_0x354578;
    r7 = hook_or_fn_0x191df0(r3, arg1, r3, arg3);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x35459c;
    r9 = hook_or_fn_0x191df0(arg1, arg1, r3, arg3);
    r10 = hook_or_fn_0x356d4c(arg0, arg1, r9, arg3);
    if (!r10) goto label_0x3545a4;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r12 = hook_or_fn_0x3570cc(arg0, @"componentLoader", r9, arg3);
    if (r12) goto label_0x35408c;
    r13 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35408c: ;
    r14 = hook_or_fn_0x3570cc(arg0, @"componentLoader");
    r15 = hook_or_fn_0x3570cc(r14, @"realLoader");
    if (r15) goto label_0x3540d4;
    r16 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3540d4: ;
    r17 = hook_or_fn_0x3570cc(arg0, @"componentProcess");
    r18 = hook_or_fn_0x3570cc(r17, @"componentLoader");
    if (r18) goto label_0x35411c;
    r19 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x35411c: ;
    r20 = hook_or_fn_0x3570cc(arg0, @"componentProcess");
    r21 = hook_or_fn_0x3570cc(r20, @"componentLoader");
    r22 = hook_or_fn_0x3570cc(r21, @"realLoader");
    if (r22) goto label_0x354180;
    r23 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x354180: ;
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x550, 4);
    if (!(r22 == 0)) goto label_0x3541b0;

label_0x3541b0: ;
    if (!(r18 == 0)) goto label_0x3541cc;

label_0x3541cc: ;
    if (!(r15 == 0)) goto label_0x3541e4;

label_0x3541e4: ;
    if (!(r12 == 0)) goto label_0x3541fc;
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x4d0, &local_0x610, 16);
    if (!r25) goto label_0x3542e8;

label_0x354228: ;

label_0x35422c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35423c;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x35423c: ;
    r27 = DYMsg(@[@"components", @"componentMaps"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x590, 16);
    if (!r27) goto label_0x3542cc;

label_0x354264: ;

label_0x354268: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x354278;
    r28 = DYCallSDK(objc_enumerationMutation, @[@"components", @"componentMaps"]);

label_0x354278: ;
    r29 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    if (!r29) goto label_0x3542b4;
    r30 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    r31 = DYMsg(r11, @selector(addObject:), r30);
    if ((0 + 1) < r27) goto label_0x354268;
    r32 = DYMsg(@[@"components", @"componentMaps"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x590, 16);
    if (r32) goto label_0x354264;
    if ((0 + 1) < r25) goto label_0x35422c;
    r33 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x4d0, &local_0x610, 16);
    if (r33) goto label_0x354228;
    r34 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);

label_0x354310: ;
    r35 = DYMsg(r11, @selector(count));
    if (!r35) goto label_0x3545ac;
    if ((512 - 1) == -1) goto label_0x3545ac;
    r36 = DYMsg(r11, @selector(lastObject));
    r37 = DYMsg(r11, @selector(removeLastObject));
    r38 = DYMsg(r34, @selector(containsObject:), r36);
    if (!(r38 & 1)) goto label_0x354350;
    goto label_0x354310;

label_0x354350: ;
    r39 = DYMsg(r34, @selector(addObject:), r36);
    r40 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r36, r40, r36);
    if (!(r41 & 1)) goto label_0x3543ac;
    r42 = DYMsg(r36, @selector(count));
    if (r42 > 0x80) goto label_0x354348;
    r43 = DYMsg(r11, @selector(count));
    r44 = DYMsg(r36, @selector(count));
    if ((r44 + r43) > 0x200) goto label_0x354348;
    r45 = DYMsg(r36, @selector(allValues));
    r46 = DYMsg(r11, @selector(addObjectsFromArray:), r45);
    goto label_0x354348;
    r47 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r36, r47, r45);
    if (!(r48 & 1)) goto label_0x3543ec;
    r49 = DYMsg(r36, @selector(count));
    if (r49 > 0x80) goto label_0x354348;
    r50 = DYMsg(r11, @selector(count));
    r51 = DYMsg(r36, @selector(count));
    if ((r51 + r50) > 0x200) goto label_0x354348;
    r52 = DYMsg(r11, @selector(addObjectsFromArray:), r36);
    goto label_0x354348;

label_0x3543ec: ;
    r53 = DYCallSDK(objc_opt_isKindOfClass, r36, DYCallSDK(NSClassFromString, @"IESLiveLotteryFragment"));
    if (!(r53 & 1)) goto label_0x354348;
    r54 = hook_or_fn_0x3570cc(r36, @"store");
    r55 = hook_or_fn_0x3570cc(r54, @"currentLottery");
    r56 = hook_or_fn_0x2f7764(r55, @"currentLottery");
    r57 = DYMsg(arg1, @selector(isEqual:), r56);
    if ((r57 & 1)) goto label_0x354464;
    goto label_0x354348;

label_0x354464: ;
    r58 = hook_or_fn_0x3570cc(r55, @"extra");
    r59 = hook_or_fn_0x358694(r58, @"extra");
    r60 = hook_or_fn_0x358858(r59, @"extra");
    r61 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"ecommerce_coupon");
    r62 = hook_or_fn_0x358694(r61, @"extra", @"ecommerce_coupon");
    r63 = hook_or_fn_0x358858(r62, @"extra", @"ecommerce_coupon");
    r64 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"is_life_lottery");
    r65 = DYMsg(r64, @selector(isEqual:), @(9007199261256542));
    if ((r65 & 1)) goto label_0x354540;
    r66 = DYMsg(r64, @selector(isEqual:), @"1");
    if ((r66 & 1)) goto label_0x354540;
    r67 = DYMsg(r64, @selector(isEqual:), @"true");
    if (!r67) goto label_0x35456c;
    if ((0 & 1)) goto label_0x354310;
    goto label_0x3545b0;

label_0x35456c: ;
    goto label_0x35454c;

label_0x354578: ;
    if (stack_chk_guard != v8) goto label_0x356178;
    return 0;

label_0x35459c: ;
    goto label_0x355d94;

label_0x3545a4: ;
    goto label_0x3545bc;

label_0x3545ac: ;
    if (!0) goto label_0x354c48;
    r68 = hook_or_fn_0x356824(0);
    r69 = DYMsg(r68, @selector(objectForKey:), @"account");
    r70 = DYMsg(r7, @selector(isEqual:), r69);
    if (!(r70 & 1)) goto label_0x354c50;
    r71 = DYMsg(r68, @selector(objectForKey:), @"room");
    r72 = DYMsg(arg1, @selector(isEqual:), r71);
    if (!r72) goto label_0x354c54;
    r73 = hook_or_fn_0x190d78(0, @"store", r71);
    r74 = hook_or_fn_0x190d78(r73, @"currentLottery", r71);
    r75 = DYMsg(r68, @selector(objectForKey:), @"activity");
    if (g_data_0x88edf0) goto label_0x3546c0;
    r76 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88edf0 = r76;
    r77 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    g_data_0x88edf8 = r77;

label_0x3546c0: ;
    r78 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@");
    r79 = DYMsg(g_data_0x88edf0, @selector(objectForKey:), r78);
    r80 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r81 = DYMsg(r80, @selector(systemUptime));
    if (!r79) goto label_0x354c64;
    r82 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r83 = hook_or_fn_0x190d78(r74, @"conditionsArray", r78);
    r84 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r85 = DYCallSDK(objc_opt_isKindOfClass, r83, r84, r78);
    if (!(r85 & 1)) goto label_0x354958;
    r86 = DYMsg(r83, @selector(count));
    if (r86 > 32) goto label_0x354958;
    r87 = DYMsg(r83, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x440, 16);
    if (!r87) goto label_0x354954;

label_0x3547a4: ;
    if ((*DYVal(v8)) == (*DYVal(r87))) goto label_0x3547c4;
    r88 = DYCallSDK(objc_enumerationMutation, r83);

label_0x3547c4: ;
    r89 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r90 = DYMsg(@[@"type", @"content", @"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3c0, 16);
    if (!r90) goto label_0x3548a0;

label_0x354804: ;

label_0x354808: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x354820;
    r91 = DYCallSDK(objc_enumerationMutation, @[@"type", @"content", @"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"]);

label_0x354820: ;
    r92 = hook_or_fn_0x190d78(v8[v10], v8[0]);
    if (r92) goto label_0x354860;
    r93 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x354860: ;
    r94 = DYMsg(r89, @selector(setObject:forKey:), v2, v8[0]);
    if (!(r92 == 0)) goto label_0x354878;
    if ((0 + 1) < r90) goto label_0x354808;
    r95 = DYMsg(@[@"type", @"content", @"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3c0, 16);
    if (r95) goto label_0x354804;
    r96 = DYMsg(@[@"description_p", @"remarks"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x340, 16);
    if (!r96) goto label_0x35491c;

label_0x3548c0: ;

label_0x3548c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3548d4;
    r97 = DYCallSDK(objc_enumerationMutation, @[@"description_p", @"remarks"]);

label_0x3548d4: ;
    r98 = hook_or_fn_0x190d78(v8[v10], v8[0]);
    if (!r98) goto label_0x3548fc;
    r99 = DYMsg(r89, @selector(setObject:forKey:), r98, v8[0]);
    if ((0 + 1) < r96) goto label_0x3548c4;
    r100 = DYMsg(@[@"description_p", @"remarks"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x340, 16);
    if (r100) goto label_0x3548c0;

label_0x35491c: ;
    r101 = DYMsg(r82, @selector(addObject:), r89);
    if ((v10 + 1) < r87) goto label_0x3547a8;
    r102 = DYMsg(r83, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x440, 16);
    if (r102) goto label_0x3547a4;

label_0x354958: ;
    r103 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r104 = DYCallSDK(objc_opt_isKindOfClass, r82, r103);
    if (!(r104 & 1)) goto label_0x354c5c;
    r105 = DYMsg(r82, @selector(count));
    if (r105 != 1) goto label_0x354c5c;
    r106 = DYMsg(r82, @selector(firstObject));
    r107 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r108 = DYCallSDK(objc_opt_isKindOfClass, r106, r107);
    if (!(r108 & 1)) goto label_0x354d10;
    r109 = DYMsg(r106, @selector(objectForKey:), @"type");
    r110 = DYMsg(r109, @selector(isEqual:), 0x801fc0);
    if (!r110) goto label_0x354d10;
    r111 = DYMsg(r106, @selector(objectForKey:), @"content");
    r112 = DYMsg(objc_getClass("NSString"), @selector(class));
    r113 = DYCallSDK(objc_opt_isKindOfClass, r111, r112, @"content");
    if (!(r113 & 1)) goto label_0x354d28;
    r114 = DYMsg(r111, @selector(length));
    if (!r114) goto label_0x354d28;
    r115 = DYMsg(r111, @selector(length));
    if (r115 > 0x1f4) goto label_0x354d28;
    r116 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r117 = DYMsg(r111, @selector(stringByTrimmingCharactersInSet:), r116);
    r118 = DYMsg(r117, @selector(length));
    if (((r118 == 0) & 1)) goto label_0x354d28;
    r119 = DYMsg(@[@"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x610, 16);
    if (!r119) goto label_0x354afc;

label_0x354a8c: ;

label_0x354a90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x354aa0;
    r120 = DYCallSDK(objc_enumerationMutation, @[@"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"]);

label_0x354aa0: ;
    r121 = DYMsg(r106, @selector(objectForKey:), v8[0]);
    r122 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r123 = DYCallSDK(objc_opt_isKindOfClass, r121, r122, v8[0]);
    if (!(r123 & 1)) goto label_0x354d18;
    r124 = DYMsg(r121, @selector(doubleValue));
    if (d0 != 0.0) goto label_0x354d18;
    if ((0 + 1) < r119) goto label_0x354a90;
    r125 = DYMsg(@[@"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x610, 16);
    if (r125) goto label_0x354a8c;
    r126 = DYMsg(@[@"description_p", @"remarks"], @selector(countByEnumeratingWithState:objects:count:), &local_0x550, &local_0x590, 16);
    if (!r126) goto label_0x354c3c;

label_0x354b30: ;

label_0x354b34: ;
    if ((*DYVal(v0)) == (*DYVal(v0))) goto label_0x354b4c;
    r127 = DYCallSDK(objc_enumerationMutation, @[@"description_p", @"remarks"]);

label_0x354b4c: ;
    r128 = DYMsg(r106, @selector(objectForKey:), v0[0]);
    if (!r128) goto label_0x354b8c;
    r129 = DYMsg(objc_getClass("NSString"), @selector(class));
    r130 = DYCallSDK(objc_opt_isKindOfClass, r128, r129, v0[0]);
    if (!(r130 & 1)) goto label_0x354d24;
    goto label_0x354b94;

label_0x354b8c: ;

label_0x354b94: ;
    r131 = DYMsg(v0, @selector(stringByReplacingOccurrencesOfString:withString:), r111, @"");
    r132 = DYMsg(@[@"购买", @"下单", @"支付", @"送礼", @"关注", @"粉丝", @"会员", @"消费", @"观看", @"订阅", @"等级", @"绑定", /* +3 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x4d0, 16);
    if (!r132) goto label_0x354c10;

label_0x354bd0: ;

label_0x354bd4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x354be4;
    r133 = DYCallSDK(objc_enumerationMutation, @[@"购买", @"下单", @"支付", @"送礼", @"关注", @"粉丝", @"会员", @"消费", @"观看", @"订阅", @"等级", @"绑定", /* +3 more */]);

label_0x354be4: ;
    r134 = DYMsg(r131, @selector(containsString:), v8[0]);
    if ((r134 & 1)) goto label_0x354d20;
    if ((0 + 1) < r132) goto label_0x354bd4;
    r135 = DYMsg(@[@"购买", @"下单", @"支付", @"送礼", @"关注", @"粉丝", @"会员", @"消费", @"观看", @"订阅", @"等级", @"绑定", /* +3 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x4d0, 16);
    if (r135) goto label_0x354bd0;
    if ((0 + 1) < r126) goto label_0x354b34;
    r136 = DYMsg(@[@"description_p", @"remarks"], @selector(countByEnumeratingWithState:objects:count:), &local_0x550, &local_0x590, 16);
    if (r136) goto label_0x354b30;
    goto label_0x354d2c;

label_0x354c48: ;
    goto label_0x355d8c;

label_0x354c54: ;
    goto label_0x355d84;

label_0x354c5c: ;
    goto label_0x354d34;

label_0x354c64: ;
    r137 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r138 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x4c8, &local_0x4c0, 1);
    r139 = DYMsg(r138, @selector(mutableCopy));
    r140 = DYMsg(r111[0xdf0], @selector(setObject:forKey:), r139, r78);
    r141 = DYMsg(g_data_0x88edf8, @selector(addObject:), r78);

label_0x354cd8: ;
    r142 = DYMsg(g_data_0x88edf8, @selector(count));
    if (r142 < 0x81) goto label_0x354724;
    r143 = DYMsg(r142, @selector(firstObject));
    r144 = DYMsg(r137, @selector(removeObjectForKey:), r143);
    r145 = DYMsg(g_data_0x88edf8, @selector(removeObjectAtIndex:), 0);
    goto label_0x354cd8;

label_0x354d10: ;
    goto label_0x354d30;
    goto label_0x354d28;

label_0x354d28: ;
    r146 = hook_or_fn_0x190d78(r74, @"drawTime");
    r147 = hook_or_fn_0x190d78(r74, @"currentTime");
    r148 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r149 = DYCallSDK(objc_opt_isKindOfClass, r146, r148);
    if (!(r149 & 1)) goto label_0x354d98;
    r150 = DYMsg(r146, @selector(doubleValue));
    r151 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r152 = DYCallSDK(objc_opt_isKindOfClass, r147, r151);
    if (!(r152 & 1)) goto label_0x354dc0;
    r153 = DYMsg(r147, @selector(doubleValue));

label_0x354dc0: ;
    if (v9 <= 9218868437227405311) goto label_0x354de0;
    goto label_0x354ef0;

label_0x354de0: ;
    if (v9 > v8) goto label_0x354ef4;
    if (d12 <= 1e+09) goto label_0x354ef4;
    if (d11 <= 1e+09) goto label_0x354ef4;
    if (d11 <= 1e+11) goto label_0x354ef4;
    r154 = DYMsg(r139, @selector(objectForKey:), @"server");
    r155 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 1e+11);
    r156 = DYMsg(r154, @selector(isEqual:), r155);
    if ((r156 & 1)) goto label_0x354eb4;
    r157 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 1e+11);
    r158 = DYMsg(r139, @selector(setObject:forKey:), r157, @"server");
    r159 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 1e+11);
    r160 = DYMsg(r139, @selector(setObject:forKey:), r159, @"sampleAt");

label_0x354eb4: ;
    r161 = DYMsg(r139, @selector(objectForKey:), @"sampleAt");
    r162 = DYMsg(r161, @selector(doubleValue));

label_0x354ef0: ;

label_0x354ef4: ;
    r163 = hook_or_fn_0x190d78(@"hybridLotteryPanel");
    r164 = DYCallSDK(objc_getAssociatedObject, r163, 0x88bea3);
    r165 = DYMsg(r164, @selector(isEqual:), r164);
    if (!r165) goto label_0x354f80;
    r166 = DYMsg(objc_getClass("UIView"), @selector(class));
    r167 = DYCallSDK(objc_opt_isKindOfClass, r163, r166, r164);
    if ((r167 & 1)) goto label_0x354f84;
    r168 = hook_or_fn_0x190d78(r163, @"kitView", r164);
    if (!r168) goto label_0x354f8c;
    goto label_0x354fac;

label_0x354f80: ;
    goto label_0x354fb0;

label_0x354f8c: ;
    r169 = hook_or_fn_0x190d78(r163, @"viewIfLoaded");

label_0x354fb0: ;
    r170 = DYMsg(objc_getClass("UIView"), @selector(class));
    r171 = DYCallSDK(objc_opt_isKindOfClass, r169, r170);
    if (!(r171 & 1)) goto label_0x355090;
    r172 = DYMsg(r169, @selector(window));
    if (!r172) goto label_0x355090;
    r173 = DYMsg(arg0, @selector(viewIfLoaded));
    r174 = DYMsg(r173, @selector(window));
    if (!r174) goto label_0x355088;
    r175 = DYMsg(r169, @selector(window));
    r176 = DYMsg(r175, @selector(windowScene));
    r177 = DYMsg(arg0, @selector(viewIfLoaded));
    r178 = DYMsg(r177, @selector(window));
    r179 = DYMsg(r178, @selector(windowScene));
    if (!((r176 == r179) & 1)) goto label_0x355090;
    goto label_0x355098;
    r180 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    if (!0) goto label_0x35513c;
    r181 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), 0);
    r182 = DYMsg(r181, @selector(count));
    if (0 >= r182) goto label_0x355128;
    r183 = DYMsg(r181, @selector(count));
    if (r183 >= 0x201) goto label_0x355128;
    r184 = DYMsg(r181, @selector(objectAtIndex:), 0);
    r185 = DYMsg(r184, @selector(subviews));
    r186 = DYMsg(r181, @selector(addObjectsFromArray:), r185);
    goto label_0x3550d8;
    r187 = DYMsg(r181, @selector(count));
    r188 = DYMsg(((r187 < 0x201) ? DYVal(r181 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x590, &local_0x610, 16);
    if (!r188) goto label_0x3552d0;

label_0x355164: ;

label_0x355168: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x355178;
    r189 = DYCallSDK(objc_enumerationMutation, ((r187 < 0x201) ? DYVal(r181 ) : DYVal(NSArray0__struct)));

label_0x355178: ;
    if (!v8[0]) goto label_0x3551c4;
    r190 = DYMsg(v8[0], @selector(isHidden));
    if ((r190 & 1)) goto label_0x3552b0;
    r191 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d11) goto label_0x3552b0;
    if (v8[0] == 0) goto label_0x3551c4;
    r192 = DYMsg(v8[0], @selector(superview));
    if (r192) goto label_0x35518c;
    r193 = hook_or_fn_0x190d78(v8[0], @"text");
    if (!r193) goto label_0x3551f4;
    goto label_0x355254;

label_0x3551f4: ;
    r194 = hook_or_fn_0x190d78(v8[0], @"textRenderer");
    r195 = hook_or_fn_0x190d78(r194, @"attrStr");
    if (!r195) goto label_0x355238;
    goto label_0x35524c;

label_0x355238: ;
    r196 = DYMsg(v8[0], @selector(accessibilityLabel));
    r197 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r198 = DYCallSDK(objc_opt_isKindOfClass, r196, r197);
    if (!(r198 & 1)) goto label_0x355288;
    r199 = DYMsg(r196, @selector(string));
    r200 = DYMsg(objc_getClass("NSString"), @selector(class));
    r201 = DYCallSDK(objc_opt_isKindOfClass, r199, r200);
    if (!(r201 & 1)) goto label_0x3552b0;
    r202 = DYMsg(r199, @selector(length));
    if (r202 > 0x7ff) goto label_0x3552b0;
    r203 = DYMsg(r180, @selector(addObject:), r199);
    if ((0 + 1) < r188) goto label_0x355168;
    r204 = DYMsg(((r187 < 0x201) ? DYVal(r181 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x590, &local_0x610, 16);
    if (r204) goto label_0x355164;
    r205 = DYMsg(r180, @selector(componentsJoinedByString:), @" ");
    r206 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r207 = DYMsg(r205, @selector(componentsSeparatedByCharactersInSet:), r206);
    r208 = DYMsg(r207, @selector(componentsJoinedByString:), @"");
    r209 = DYMsg(r139, @selector(objectForKey:), @"joined");
    r210 = DYMsg(r209, @selector(boolValue));
    if (!(r210 & 1)) goto label_0x355390;

label_0x355388: ;
    goto label_0x355420;

label_0x355390: ;
    r211 = hook_or_fn_0x3569d8(0, @"userHasParticipatedCurrentVote", "Bc");
    if (!r211) goto label_0x3553fc;
    r212 = DYCallSDK(NSSelectorFromString, @"userHasParticipatedCurrentVote", @"userHasParticipatedCurrentVote", "Bc");
    r213 = DYMsg(0, r212, "Bc");
    if (!(v9 & 1)) goto label_0x355404;
    goto label_0x355420;
    if (((0 == 0) & 1)) goto label_0x355558;

label_0x355404: ;
    r214 = DYMsg(r208, @selector(containsString:), @"参与成功等待开奖");

label_0x355420: ;
    if (w9 <= 1) goto label_0x355478;
    if (!((0 != 0) & 1)) goto label_0x35548c;
    goto label_0x3554c4;

label_0x355478: ;
    goto label_0x3554c4;

label_0x35548c: ;
    r215 = DYMsg(r82, @selector(count));
    r216 = DYMsg(r82, @selector(count));

label_0x3554c4: ;
    if (!(v0 & 1)) goto label_0x3554e0;
    r217 = DYMsg(r139, @selector(setObject:forKey:), kCFBooleanTrue, @"joined");
    goto label_0x355b0c;
    r218 = DYMsg(((r215 == 0) ? DYVal(@"waiting" ) : DYVal(@"skipped")), @selector(isEqual:), @"skipped");
    if (!(r218 & 1)) goto label_0x3554f4;

label_0x3554e8: ;
    goto label_0x3555b4;
    r219 = DYMsg(r139, @selector(objectForKey:), @"sent");
    r220 = DYMsg(r219, @selector(boolValue));
    if ((r220 & 1)) goto label_0x35554c;
    if (!((r216 == 0) ? DYVal(@"团购福袋完整条件尚未同步，等待官方数据" ) : DYVal(@"团购福袋含未确认的附加条件，已跳过"))) goto label_0x35554c;
    tmp221 = ((((r216 == 0) ? DYVal(@"团购福袋完整条件尚未同步，等待官方数据" ) : DYVal(@"团购福袋含未确认的附加条件，已跳过")) >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff));
    tmp222 = ((((r216 == 0) ? DYVal(@"团购福袋完整条件尚未同步，等待官方数据" ) : DYVal(@"团购福袋含未确认的附加条件，已跳过")) >= 0) ? 0 : ((v9 - 1) < 4503599627370495));
    tmp223 = ((v9 <= 0x7ff0000000000000) ? ((v9 != 0x7ff0000000000000) ? tmp222 : (0 + 1)) : (0 + 1));
    if (tmp221 != 1) goto label_0x355570;
    goto label_0x35559c;

label_0x35554c: ;
    goto label_0x3555b0;

label_0x355558: ;
    goto label_0x355388;

label_0x355570: ;
    if (!((d13 - d0) > 0.0)) goto label_0x3554e8;

label_0x35559c: ;
    r224 = DYMsg(((r215 == 0) ? DYVal(@"waiting" ) : DYVal(@"skipped")), @selector(isEqual:), @"skipped");
    if (@"等待设定的自动参与时间" != 1) goto label_0x35571c;
    r225 = hook_or_fn_0x191ba4(@"superLucky.delay", @"skipped");
    r226 = DYMsg(r139, @selector(objectForKey:), @"sent");
    r227 = DYMsg(r226, @selector(boolValue));
    if (!r227) goto label_0x35561c;
    r228 = DYMsg(r139, @selector(objectForKey:), @"verifyOpened");
    if (!r228) goto label_0x355624;
    goto label_0x355650;

label_0x35561c: ;
    goto label_0x355654;

label_0x355624: ;
    r229 = DYMsg(r139, @selector(objectForKey:), @"sentAt");
    r230 = DYMsg(r229, @selector(doubleValue));
    if (0) goto label_0x3556ec;
    r231 = DYMsg(r139, @selector(objectForKey:), @"sent");
    r232 = DYMsg(r231, @selector(boolValue));
    if (!(r232 & 1)) goto label_0x355680;
    if (((d8 - d0) >= 1)) goto label_0x3556a8;
    goto label_0x3556e8;

label_0x355680: ;
    r233 = DYMsg(r139, @selector(objectForKey:), @"opened");
    if (!((r233 == 0) & 1)) goto label_0x3556e4;

label_0x3556a8: ;
    r234 = DYMsg(arg0, @selector(presentedViewController));
    if (r234) goto label_0x3556cc;
    r235 = hook_or_fn_0x2e3568(arg0);
    if (!(r235 & 1)) goto label_0x355da0;

label_0x3556cc: ;
    if (!(r232 & 1)) goto label_0x355a60;
    if (!0) goto label_0x3556ec;
    goto label_0x355a6c;

label_0x3556ec: ;
    if (((0 == 0) ? DYVal(0 ) : DYVal(1)) > 1) goto label_0x355728;

label_0x35571c: ;
    goto label_0x355ad0;
    r236 = DYMsg(r139, @selector(objectForKey:), @"sent");
    r237 = DYMsg(r236, @selector(boolValue));
    if (!(r237 & 1)) goto label_0x355754;

label_0x355748: ;
    goto label_0x355acc;

label_0x355754: ;
    r238 = DYMsg(r139, @selector(objectForKey:), @"created");
    r239 = DYMsg(r238, @selector(doubleValue));
    if ((((d8 - d0) < d10) & 1)) goto label_0x35571c;
    r240 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r241 = DYMsg(0, @selector(componentsSeparatedByCharactersInSet:), r240);
    r242 = DYMsg(r241, @selector(componentsJoinedByString:), @"");
    r243 = DYMsg(r240, @selector(containsString:), @"");
    if (!r243) goto label_0x355748;
    r244 = DYMsg(r208, @selector(containsString:), @"参与任务");
    if (!r244) goto label_0x355748;
    r245 = DYMsg(r208, @selector(containsString:), @"发送评论参与抽奖");
    if (!r245) goto label_0x355748;
    r246 = DYMsg(r139, @selector(setObject:forKey:), kCFBooleanTrue, @"sent");
    r247 = hook_or_fn_0x358f98(arg0, arg1, r7, @"sent");
    r248 = hook_or_fn_0x353e84(r247, arg1, r7, @"sent");
    r249 = DYMsg(@"发送评论 参与抽奖", @selector(length));
    if (!r249) goto label_0x356768;
    r250 = hook_or_fn_0x35a574(0, arg0, arg1, @"sent");
    if (!(r250 & 1)) goto label_0x356768;
    r251 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), 0);
    r252 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r253 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r254 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r255 = DYMsg(r251, @selector(count));
    if (!r255) goto label_0x355dbc;
    if (0 == 0x140) goto label_0x355dbc;
    r256 = DYMsg(r251, @selector(lastObject));
    r257 = DYMsg(r251, @selector(removeLastObject));
    r258 = hook_or_fn_0x35a704(r256, 0, 512, @"sent");
    if (!r258) goto label_0x355a54;
    r259 = DYMsg(r256, @selector(subviews));
    r260 = DYMsg(r251, @selector(addObjectsFromArray:), r259);
    r261 = hook_or_fn_0x35a868(r256, 0, r259, @"sent");
    r262 = DYCallSDK(objc_opt_isKindOfClass, r256, DYCallSDK(NSClassFromString, @"LynxView"), r259, @"sent");
    if (!(r262 & 1)) goto label_0x355954;
    r263 = DYMsg(r252, @selector(addObject:), r256);

label_0x355954: ;
    r264 = hook_or_fn_0x35aa68(r261, @"发送评论 参与抽奖");
    if (!r264) goto label_0x355a50;
    if (!r256) goto label_0x355a4c;
    r265 = DYMsg(r256, @selector(isDescendantOfView:), 0);
    if (!r265) goto label_0x355a4c;
    r266 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r267 = DYCallSDK(objc_opt_isKindOfClass, r256, r266, 0);
    if ((r267 & 1)) goto label_0x3559ac;
    r268 = DYMsg(r256, @selector(superview));
    if (!r268) goto label_0x355a4c;
    goto label_0x35596c;
    r269 = hook_or_fn_0x35aaf0(r268, 64, 0);
    if (!(r269 & 1)) goto label_0x3559c8;
    goto label_0x3559dc;

label_0x3559c8: ;
    r270 = hook_or_fn_0x35aaf0(r268, 0x2000);
    if (!r270) goto label_0x355a48;

label_0x3559dc: ;
    r271 = DYMsg(r254, @selector(containsObject:), r268);
    if ((r271 & 1)) goto label_0x355a48;
    r272 = DYMsg(r254, @selector(addObject:), r268);
    r273 = DYMsg(objc_getClass("DY778SLOTarget"), @selector(new));
    r274 = DYMsg(r273, @selector(setControl:), r268);
    r275 = DYMsg(r273, @selector(setControlEvent:), 0x2000);
    r276 = DYMsg(r273, @selector(setView:), r268);
    r277 = DYMsg(r273, @selector(setMarker:), r256);
    r278 = DYMsg(r268, @selector(bounds));
    r279 = DYCallSDK(CGRectGetMidX, r278, r256);
    r280 = DYMsg(r268, @selector(bounds));
    r281 = DYCallSDK(CGRectGetMidY, r280, r256);
    r282 = DYMsg(r273, @selector(setPoint:), r256);
    r283 = DYMsg(r253, @selector(addObject:), r273);
    goto label_0x3558d8;
    if (!(r261 & 1)) goto label_0x3556ec;

label_0x355a6c: ;
    r284 = DYMsg(r139, @selector(setObject:forKey:), kCFBooleanTrue, ((@"LynxView" != 0) ? DYVal(@"verifyOpened" ) : DYVal(@"opened")));
    r285 = DYCallSDK(NSSelectorFromString, @"lotteryItemClick", kCFBooleanTrue, ((@"LynxView" != 0) ? DYVal(@"verifyOpened" ) : DYVal(@"opened")));
    r286 = DYMsg(0, r285, kCFBooleanTrue);
    r287 = DYMsg(r139, @selector(objectForKey:), @"sent");
    r288 = DYMsg(r287, @selector(boolValue));
    if (!(r288 & 1)) goto label_0x355b08;
    r289 = DYMsg(((r215 == 0) ? DYVal(@"waiting" ) : DYVal(@"skipped")), @selector(isEqual:), @"skipped");
    if ((r289 & 1)) goto label_0x355b0c;
    goto label_0x355b0c;

label_0x355b0c: ;
    r290 = DYMsg(@"group:", @selector(stringByAppendingString:), v2);
    r291 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    if (!0) goto label_0x355cbc;
    r292 = DYMsg(@"发送评论：", @selector(stringByAppendingString:), 0);
    r293 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r294 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x278, &local_0x268, 2);
    r295 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x288, 1);
    goto label_0x355cc0;

label_0x355cc0: ;
    r296 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2e8, &local_0x290, 11);
    r297 = DYMsg(r296, @selector(mutableCopy));
    if (((v2 == 0) & 1)) goto label_0x355d04;
    if (!1) goto label_0x355d40;
    r298 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r299 = DYMsg(r297, @selector(setObject:forKey:), r298, @"remainingSeconds");
    goto label_0x35457c;

label_0x355da0: ;
    r300 = hook_or_fn_0x3569d8(0, @"lotteryItemClick", "v");
    goto label_0x3556d0;
    r301 = DYMsg(r251, @selector(count));
    if (r301) goto label_0x356184;
    r302 = DYMsg(r252, @selector(count));
    if (r302 > 4) goto label_0x356184;
    r303 = DYMsg(r252, @selector(countByEnumeratingWithState:objects:count:), &local_0x4d0, &local_0x610, 16);
    if (!r303) goto label_0x356168;

label_0x355dfc: ;

label_0x355e00: ;
    if ((*DYVal(v8)) == (*DYVal(r303))) goto label_0x355e10;
    r304 = DYCallSDK(objc_enumerationMutation, r252);

label_0x355e10: ;
    r305 = hook_or_fn_0x35ae00(v8[0], @"templateRender");
    r306 = hook_or_fn_0x35ae00(r305, @"uiOwner");
    r307 = hook_or_fn_0x35ae00(r306, @"rootUI");
    if (!r307) goto label_0x355e78;
    goto label_0x355ecc;

label_0x355e78: ;
    r308 = hook_or_fn_0x35ae00(v8[0], @"rendererContext");
    r309 = hook_or_fn_0x35ae00(r308, @"uiContext");
    r310 = hook_or_fn_0x35ae00(r309, @"rootUI");
    r311 = hook_or_fn_0x35ba08(r310, @"rootUI");
    if (!r311) goto label_0x35617c;
    r312 = DYMsg(r311, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x590, 16);
    if (!r312) goto label_0x356140;

label_0x355f1c: ;

label_0x355f20: ;
    if ((*DYVal(v8)) == (*DYVal(r312))) goto label_0x355f30;
    r313 = DYCallSDK(objc_enumerationMutation, r311);

label_0x355f30: ;
    r314 = hook_or_fn_0x35b6d4(v8[0]);
    r315 = hook_or_fn_0x35ae00(v8[0], @"view");
    r316 = hook_or_fn_0x35b528(v8[0], @"view");
    if (!r316) goto label_0x356110;
    if (!v8[0]) goto label_0x35610c;

label_0x355f78: ;
    if (0 > 11) goto label_0x35610c;
    r317 = DYMsg(r311, @selector(indexOfObjectIdenticalTo:), v8[0]);
    if (r317 == 9223372036854775807) goto label_0x35610c;
    r318 = hook_or_fn_0x35bc5c(v8[0], v8[0]);
    if (!r318) goto label_0x35610c;
    r319 = hook_or_fn_0x35ae00(v8[0], @"view", v8[0]);
    if (r315) goto label_0x355fd8;
    r320 = hook_or_fn_0x35a704(r319, 0, v8[0]);
    if (!r320) goto label_0x355fd4;
    goto label_0x355fd8;

label_0x355fd4: ;

label_0x355fd8: ;
    r321 = hook_or_fn_0x35b43c(v8[0]);
    if (r321) goto label_0x356020;
    r322 = hook_or_fn_0x35ae00(v8[0], @"parent");
    if (!r322) goto label_0x35610c;
    goto label_0x355f78;
    r323 = hook_or_fn_0x35a704(0, 0);
    if (!r323) goto label_0x356104;
    r324 = hook_or_fn_0x35a704(r319, 0);
    if (!r324) goto label_0x356104;
    r325 = DYMsg(r254, @selector(containsObject:), r322);
    if ((r325 & 1)) goto label_0x356104;
    r326 = DYMsg(0, @selector(bounds));
    r327 = DYCallSDK(CGRectGetMidX, r326, 0, r322);
    r328 = DYMsg(0, @selector(bounds));
    r329 = DYCallSDK(CGRectGetMidY, r328, 0, r322);
    r330 = DYMsg(0, @selector(convertPoint:toView:), r319, v3);
    r331 = hook_or_fn_0x35b174(r322, r319, 0);
    r332 = hook_or_fn_0x35b2c0(r331, r321, r311);
    if (!(r332 == r322)) goto label_0x356100;
    r333 = DYMsg(r254, @selector(addObject:), r322);
    r334 = DYMsg(objc_getClass("DY778SLOTarget"), @selector(new));
    r335 = DYMsg(r334, @selector(setListener:), r322);
    r336 = DYMsg(r334, @selector(setLeaf:), r331);
    r337 = DYMsg(r334, @selector(setMarker:), v8[0]);
    r338 = DYMsg(r334, @selector(setView:), r319);
    r339 = DYMsg(r334, @selector(setPoint:), r319);
    r340 = DYMsg(r334, @selector(setEvent:), r321);
    r341 = DYMsg(r334, @selector(setNodes:), r311);
    r342 = DYMsg(r253, @selector(addObject:), r334);
    if ((0 + 1) < r312) goto label_0x355f20;
    r343 = DYMsg(r311, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x590, 16);
    if (r343) goto label_0x355f1c;
    if ((v9 + 1) < r343) goto label_0x355e00;
    r344 = DYMsg(r252, @selector(countByEnumeratingWithState:objects:count:), &local_0x4d0, &local_0x610, 16);
    if (r344) goto label_0x355dfc;
    goto label_0x356188;

label_0x356178: ;

label_0x356184: ;
    r345 = DYMsg(0, @selector(count));
    if (r345 != 1) goto label_0x3562bc;
    r346 = DYMsg(0, @selector(firstObject));
    r347 = hook_or_fn_0x35a574(0, arg0, arg1);
    if (!r347) goto label_0x3562c4;
    r348 = DYMsg(r346, @selector(view));
    r349 = hook_or_fn_0x35a704(r348, 0, arg1);
    if (!r349) goto label_0x3562c4;
    r350 = DYMsg(r346, @selector(view));
    r351 = DYMsg(r346, @selector(point));
    r352 = DYMsg(0, @selector(window));
    r353 = DYMsg(r350, @selector(convertPoint:toView:), r352, v3);
    r354 = DYMsg(0, @selector(window));
    r355 = DYMsg(r354, @selector(hitTest:withEvent:), 0, v3);
    r356 = DYMsg(r346, @selector(view));
    if (r355 == r356) goto label_0x3562cc;
    r357 = DYMsg(r346, @selector(view));
    r358 = DYMsg(r355, @selector(isDescendantOfView:), r357);
    if (r358) goto label_0x3562d0;
    goto label_0x356600;

label_0x3562bc: ;
    goto label_0x35661c;

label_0x3562c4: ;
    goto label_0x356604;

label_0x3562d0: ;
    r359 = DYMsg(r346, @selector(control));
    if (!r359) goto label_0x35637c;
    r360 = DYMsg(r346, @selector(marker));
    r361 = hook_or_fn_0x35a868(r360);
    r362 = hook_or_fn_0x35aa68(r361, @"发送评论 参与抽奖");
    if (!r362) goto label_0x356400;
    r363 = DYMsg(r346, @selector(control));
    r364 = DYMsg(r346, @selector(controlEvent));
    r365 = hook_or_fn_0x35aaf0(r363, r364);
    if (!r365) goto label_0x356600;
    r366 = DYMsg(r346, @selector(control));
    r367 = DYMsg(r346, @selector(controlEvent));
    r368 = DYMsg(r366, @selector(sendActionsForControlEvents:), r367);
    goto label_0x3565fc;
    r369 = hook_or_fn_0x35ac78(r346, 0, r367);
    if (!r369) goto label_0x356408;
    r370 = DYMsg(r346, @selector(listener));
    r371 = hook_or_fn_0x35ae00(r370, @"context", r367);
    r372 = hook_or_fn_0x35ae00(r371, @"eventHandler", r367);
    r373 = hook_or_fn_0x35ae00(r371, @"eventEmitter", r367);
    if (!r373) goto label_0x356410;
    goto label_0x35642c;

label_0x356400: ;
    goto label_0x3565f8;

label_0x356408: ;
    goto label_0x356600;

label_0x356410: ;
    r374 = hook_or_fn_0x35ae00(r372, @"eventEmitter");
    r375 = hook_or_fn_0x35ae00(r372, @"rootView");
    r376 = DYMsg(r346, @selector(leaf));
    r377 = hook_or_fn_0x35ae00(r376, @"view");
    r378 = hook_or_fn_0x35a704(r375, 0);
    if (!r378) goto label_0x3565e8;
    r379 = hook_or_fn_0x35a704(r377, 0);
    if (!r379) goto label_0x3565e8;
    r380 = DYMsg(r346, @selector(leaf));
    r381 = hook_or_fn_0x35ae90(r380, @"signature", @"q", NSArray0__struct);
    if (!r381) goto label_0x35670c;
    r382 = hook_or_fn_0x35ae90(r374, @"dispatchTouchEvent:", @"B", @[@"@"]);
    if (!r382) goto label_0x3565ec;
    r383 = hook_or_fn_0x35af1c(DYCallSDK(NSClassFromString, @"LynxTouchEvent"), @"initWithName:targetTag:clientPoint:pagePoint:viewPoint:", @[@"@", @"q", @"CGPoint", @"CGPoint", @"CGPoint"], @[@"@"]);
    if ((r383 & 1)) goto label_0x356534;
    r384 = hook_or_fn_0x35af1c(DYCallSDK(NSClassFromString, @"LynxTouchEvent"), @"initWithName:targetTag:", @[@"@", @"q"], @[@"@"]);
    if (!r384) goto label_0x3565e8;

label_0x356534: ;
    r385 = DYMsg(r346, @selector(leaf));
    r386 = DYCallSDK(NSSelectorFromString, @"signature");
    r387 = DYMsg(r385, r386, v2);
    r388 = DYMsg(r346, @selector(event));
    if (!(r383 & 1)) goto label_0x356624;
    r389 = DYMsg(r346, @selector(view));
    r390 = DYMsg(r346, @selector(point));
    r391 = DYMsg(r389, @selector(convertPoint:toView:), r375, v3);
    r392 = DYMsg(r346, @selector(view));
    r393 = DYMsg(r346, @selector(point));
    r394 = DYMsg(r392, @selector(convertPoint:toView:), r377, v3);
    r395 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"LynxTouchEvent"), @selector(alloc)), @selector(initWithName:targetTag:clientPoint:pagePoint:viewPoint:), r388, r387, v4, v5, v6);
    goto label_0x356634;

label_0x3565e8: ;
    goto label_0x35676c;
    r396 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"LynxTouchEvent"), @selector(alloc)), @selector(initWithName:targetTag:), r388, r395);
    r397 = hook_or_fn_0x35ae90(r396, @"setEventTarget:", @"v", @[@"@"]);
    if (!r397) goto label_0x35670c;
    r398 = hook_or_fn_0x35ae90(r396, @"setTimestamp:", @"v", @[@"d"]);
    if (!r398) goto label_0x35670c;
    r399 = DYCallSDK(NSSelectorFromString, @"setEventTarget:", @"setTimestamp:", @"v", @[@"d"]);
    r400 = DYMsg(r346, @selector(leaf));
    r401 = DYMsg(r396, r399, r400);
    r402 = DYCallSDK(NSSelectorFromString, @"setTimestamp:", r399, r400, @[@"d"]);
    r403 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r404 = DYMsg(r403, @selector(timeIntervalSince1970));
    r405 = DYMsg(r396, r402, r400);
    r406 = hook_or_fn_0x35a574(0, arg0, arg1, @[@"d"]);
    if (!r406) goto label_0x35670c;
    r407 = hook_or_fn_0x35ac78(r346, 0, arg1, @[@"d"]);
    if (!r407) goto label_0x35670c;
    r408 = DYCallSDK(NSSelectorFromString, @"dispatchTouchEvent:", 0, arg1, @[@"d"]);
    r409 = DYMsg(r374, r408, r396);
    goto label_0x356710;

label_0x35670c: ;
    goto label_0x3565ec;
    goto label_0x35674c;
    goto label_0x35674c;
    if (!w1) goto label_0x356820;
    goto label_0x3567e8;
    if (w1) goto label_0x356758;
    goto label_0x356820;
    goto label_0x35674c;
    goto label_0x35674c;
    goto label_0x35674c;
    goto label_0x35674c;
    goto label_0x35674c;

label_0x35674c: ;
    if (!v1) goto label_0x356820;

label_0x356758: ;
    if (w1 != 2) goto label_0x3567e8;
    r410 = DYCallSDK(objc_begin_catch, v0);
    r411 = DYCallSDK(objc_end_catch, r410);

label_0x356768: ;

label_0x356780: ;
    r412 = hook_or_fn_0x353f40(r248);
    if (0) goto label_0x3567f4;
    if (!(0 & 1)) goto label_0x3567c8;
    r413 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r414 = DYMsg(r139, @selector(setObject:forKey:), r413, @"sentAt");
    goto label_0x3567d8;
    r415 = DYMsg(r139, @selector(removeObjectForKey:), @"sent");

label_0x3567d8: ;
    goto label_0x355acc;
    r416 = DYCallSDK(objc_begin_catch, v0);
    goto label_0x356780;

label_0x3567f4: ;
    r417 = DYCallSDK(objc_exception_rethrow);
    goto label_0x35680c;
    if (!1) goto label_0x356820;

label_0x35680c: ;
    r418 = DYCallSDK(objc_end_catch);
    goto label_0x356820;
    if (!w1) goto label_0x35681c;
    r419 = DYCallSDK(objc_terminate, r418);

label_0x35681c: ;
    r420 = __Unwind_Resume(v0);

label_0x3541fc: ;
label_0x3542b4: ;
label_0x3542cc: ;
label_0x3542e8: ;
label_0x354348: ;
label_0x3543ac: ;
label_0x354540: ;
label_0x35454c: ;
label_0x354574: ;
label_0x35457c: ;
label_0x3545b0: ;
label_0x3545bc: ;
label_0x354724: ;
label_0x3547a8: ;
label_0x354878: ;
label_0x3548a0: ;
label_0x3548fc: ;
label_0x354954: ;
label_0x354afc: ;
label_0x354c10: ;
label_0x354c3c: ;
label_0x354c50: ;
label_0x354d18: ;
label_0x354d20: ;
label_0x354d24: ;
label_0x354d2c: ;
label_0x354d30: ;
label_0x354d34: ;
label_0x354d98: ;
label_0x354f84: ;
label_0x354fac: ;
label_0x355088: ;
label_0x355090: ;
label_0x355098: ;
label_0x3550d8: ;
label_0x355128: ;
label_0x35513c: ;
label_0x35518c: ;
label_0x3551c4: ;
label_0x35524c: ;
label_0x355254: ;
label_0x355288: ;
label_0x3552b0: ;
label_0x3552d0: ;
label_0x3553fc: ;
label_0x3554e0: ;
label_0x3554f4: ;
label_0x3555b0: ;
label_0x3555b4: ;
label_0x355650: ;
label_0x355654: ;
label_0x3556d0: ;
label_0x3556e4: ;
label_0x3556e8: ;
label_0x355728: ;
label_0x3558d8: ;
label_0x35596c: ;
label_0x3559ac: ;
label_0x355a48: ;
label_0x355a4c: ;
label_0x355a50: ;
label_0x355a54: ;
label_0x355a60: ;
label_0x355acc: ;
label_0x355ad0: ;
label_0x355b08: ;
label_0x355cbc: ;
label_0x355d04: ;
label_0x355d40: ;
label_0x355d84: ;
label_0x355d8c: ;
label_0x355d94: ;
label_0x355dbc: ;
label_0x355ecc: ;
label_0x356020: ;
label_0x356100: ;
label_0x356104: ;
label_0x35610c: ;
label_0x356110: ;
label_0x356140: ;
label_0x356168: ;
label_0x35617c: ;
label_0x356188: ;
label_0x3562cc: ;
label_0x35637c: ;
label_0x35642c: ;
label_0x3565ec: ;
label_0x3565f8: ;
label_0x3565fc: ;
label_0x356600: ;
label_0x356604: ;
label_0x35661c: ;
label_0x356624: ;
label_0x356634: ;
label_0x356710: ;
label_0x35676c: ;
label_0x3567c8: ;
label_0x3567e8: ;
label_0x356820: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLAuto

@implementation DY778SLAuto

// [0x3509e4..0x350a34]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLAuto")), @selector(init));
    if (!r1) goto label_0x350a28;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    *(r1 + 0x10) = r3;

label_0x350a28: ;
    return r1;
}

// [0x350a34..0x350a60]
- (id)record {
    DYVal r1;
    if (!self[0x28]) goto label_0x350a5c;
    r1 = DYMsg(self[0x8], @selector(objectForKey:), self[0x28]);
    return r1;
    return 0;

label_0x350a5c: ;
    return (id)DYVal();
}

// [0x350a60..0x350ac8]
- (void)status:(id)status text:(id)text {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(record));
    if (!status) goto label_0x350aa0;
    r2 = DYMsg(r1, @selector(setObject:forKey:), status, @"status");

label_0x350aa0: ;
    if (!text) goto label_0x350ab4;
    r3 = DYMsg(r1, @selector(setObject:forKey:), text, @"statusText");
    return;

label_0x350ab4: ;
    return;
}

// [0x350ac8..0x350b8c]
- (void)abandonPendingAtTime:(double)abandonPendingAtTime {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!self[0x70]) goto label_0x350b84;
    r1 = DYMsg(self[0x70], @selector(objectForKey:), @"key");
    r2 = DYMsg(self[0x8], @selector(objectForKey:), r1);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), abandonPendingAtTime);
    r4 = DYMsg(r2, @selector(setObject:forKey:), r3, @"nextRead");
    r5 = DYMsg(r2, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    *(self + 0x70) = 0;
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), abandonPendingAtTime);
    r7 = DYMsg(r2, @selector(setObject:forKey:), r6, @"schedulerDue");
    return;

label_0x350b84: ;
    return;
}

// [0x350b8c..0x350c9c]
- (void)observeViewingAccount:(id)observeViewingAccount room:(id)room watching:(BOOL)watching now:(double)now {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8, w8;
    double d8 = 0.0;
    if (v8 < 0x7ff0000000000000) goto label_0x350bec;
    *(self + 0x50) = 0;
    goto label_0x350c84;

label_0x350bec: ;
    r1 = DYMsg(self[0x30], @selector(isEqual:), ((observeViewingAccount == 0) ? DYVal(@"" ) : DYVal(observeViewingAccount)));
    if (!r1) goto label_0x350c3c;
    r2 = DYMsg(self[0x38], @selector(isEqual:), ((room == 0) ? DYVal(@"" ) : DYVal(room)));
    if (!(r2 & 1)) goto label_0x350c3c;
    if (self[0x50] != 1) goto label_0x350c40;
    if (d8 < self[0x48]) goto label_0x350c40;
    *(self + 0x40) = ((d8 + self[0x40]) - self[0x48]);
    goto label_0x350c40;

label_0x350c3c: ;
    *(self + 0x40) = 0;
    r3 = DYMsg(((observeViewingAccount == 0) ? DYVal(@"" ) : DYVal(observeViewingAccount)), @selector(copy));
    *(self + 0x30) = r3;
    r4 = DYMsg(((room == 0) ? DYVal(@"" ) : DYVal(room)), @selector(copy));
    *(self + 0x38) = r4;
    *(self + 0x48) = d8;
    if (!watching) goto label_0x350c7c;
    r5 = DYMsg(((observeViewingAccount == 0) ? DYVal(@"" ) : DYVal(observeViewingAccount)), @selector(length));
    if (!r5) goto label_0x350c7c;
    r6 = DYMsg(((room == 0) ? DYVal(@"" ) : DYVal(room)), @selector(length));
    goto label_0x350c80;

label_0x350c7c: ;

label_0x350c80: ;
    *(self + 0x50) = w8;
    return;

label_0x350c40: ;
label_0x350c84: ;
    return;
}

// [0x350c9c..0x350d14]
- (double)watchedAtTime:(double)watchedAtTime {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self[0x30], @selector(isEqual:), self[0x18]);
    if (!r1) goto label_0x350d08;
    r2 = DYMsg(self[0x38], @selector(isEqual:), self[0x20]);
    if (!r2) goto label_0x350d08;
    if (self[0x50] != 1) goto label_0x350cf4;

label_0x350cf4: ;

label_0x350d08: ;
    return d0;
}

// [0x350d14..0x351308]
- (void)synchronizeAccount:(id)synchronizeAccount room:(id)room seed:(id)seed active:(BOOL)active now:(double)now {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8, w8;
    double d0 = 0.0, d8 = 0.0;
    *(self + 0x90) = d8;
    r1 = DYMsg(self[0x18], @selector(isEqual:), ((synchronizeAccount == 0) ? DYVal(@"" ) : DYVal(synchronizeAccount)));
    if (!r1) goto label_0x350da8;
    r2 = DYMsg(self[0x20], @selector(isEqual:), ((room == 0) ? DYVal(@"" ) : DYVal(room)));
    if (!active) goto label_0x350db0;
    if (!(r2 & 1)) goto label_0x350db0;
    goto label_0x350dec;

label_0x350da8: ;

label_0x350db0: ;
    *(self + 0xa0) = 0;
    r3 = DYMsg(self, @selector(record));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"readyTimes");
    r5 = DYMsg(self, @selector(abandonPendingAtTime:), @"readyTimes");
    if (!1) goto label_0x350de8;
    *(self + 0x28) = 0;
    *(self + 0x68) = 0;

label_0x350de8: ;
    r6 = DYMsg(((synchronizeAccount == 0) ? DYVal(@"" ) : DYVal(synchronizeAccount)), @selector(copy));
    *(self + 0x18) = r6;
    r7 = DYMsg(((room == 0) ? DYVal(@"" ) : DYVal(room)), @selector(copy));
    *(self + 0x20) = r7;
    if (!active) goto label_0x350e24;
    r8 = DYMsg(((synchronizeAccount == 0) ? DYVal(@"" ) : DYVal(synchronizeAccount)), @selector(length));
    if (!r8) goto label_0x350e24;
    r9 = DYMsg(((room == 0) ? DYVal(@"" ) : DYVal(room)), @selector(length));
    goto label_0x350e28;

label_0x350e24: ;

label_0x350e28: ;
    *(self + 0x80) = w8;
    r10 = DYMsg(seed, @selector(objectForKey:), @"activityID");
    r11 = hook_or_fn_0x353e18(r10, @"activityID");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x350e9c;
    r13 = DYMsg(seed, @selector(objectForKey:), @"roomID");
    r14 = hook_or_fn_0x353e18(r13, @"roomID");
    r15 = DYMsg(r14, @selector(isEqual:), ((room == 0) ? DYVal(@"" ) : DYVal(room)));
    goto label_0x350ea0;

label_0x350e9c: ;

label_0x350ea0: ;
    if (self[0x80] != 1) goto label_0x350ee0;
    if ((0 & 1)) goto label_0x350ee0;
    r16 = DYMsg(self, @selector(record));
    r17 = DYMsg(r16, @selector(removeObjectForKey:), @"readyTimes");
    r18 = DYMsg(self, @selector(abandonPendingAtTime:), @"readyTimes");
    *(self + 0x28) = 0;
    *(self + 0x68) = 0;

label_0x350ee0: ;
    if (!(v8 & 1)) goto label_0x3511c0;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%@:%@");
    r20 = DYMsg(self[0x28], @selector(isEqual:), r19);
    if ((r20 & 1)) goto label_0x3511ac;
    r21 = DYMsg(self, @selector(abandonPendingAtTime:), r19);
    r22 = DYMsg(r19, @selector(copy));
    *(self + 0x28) = r22;
    r23 = DYMsg(self[0x8], @selector(objectForKey:), r19);
    if (!r23) goto label_0x350fcc;

label_0x350f58: ;
    if ((1 & 1)) goto label_0x35114c;
    if (!self[0x68]) goto label_0x35114c;
    r24 = DYMsg(self, @selector(record));
    r25 = DYMsg(r24, @selector(objectForKey:), @"detail");
    if (!r25) goto label_0x351148;
    r26 = DYMsg(self, @selector(record));
    r27 = hook_or_fn_0x353d7c(r26, @"detailAt", @"detail");
    if ((d8 - d0) > 30) goto label_0x35114c;
    goto label_0x3511ac;

label_0x350fcc: ;
    r28 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r29 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), (v29 - 0xd0), 6);
    r33 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r32);
    r34 = DYMsg(self[0x8], @selector(setObject:forKey:), r33, r19);
    r35 = DYMsg(self[0x10], @selector(addObject:), r19);
    r36 = DYMsg(self[0x10], @selector(count));
    if (r36 < 0x101) goto label_0x350f58;
    r37 = DYMsg(r36, @selector(firstObject));
    r38 = DYMsg(r32, @selector(removeObjectForKey:), r37);
    r39 = DYMsg(self[0x10], @selector(removeObjectAtIndex:), 0);
    goto label_0x351114;

label_0x35114c: ;
    r40 = DYMsg(self, @selector(record));
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r42 = DYMsg(r40, @selector(setObject:forKey:), r41, @"nextRead");
    r43 = DYMsg(self, @selector(record));
    r44 = DYMsg(r43, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    r45 = DYMsg(seed, @selector(copy));
    *(self + 0x68) = r45;

label_0x3511c0: ;
    if ((self[0x80] & 1)) goto label_0x351270;
    r46 = DYMsg(self[0x8], @selector(allValues));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r47) goto label_0x351258;

label_0x351210: ;
    if ((*DYVal(v8)) == (*self[0x80])) goto label_0x351220;
    r48 = DYCallSDK(objc_enumerationMutation, r46);
    r49 = DYMsg((*DYVal(v8))[0], @selector(objectForKey:), @"attempts");
    r50 = DYMsg(r49, @selector(removeObjectForKey:), @"watchHandoff");
    if ((0 + 1) < r47) goto label_0x351214;
    r51 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r51) goto label_0x351210;
    if (!self[0x80]) goto label_0x351278;

label_0x351270: ;
    if ((self[0x80] & 1)) goto label_0x3512d8;

label_0x351278: ;
    r52 = DYMsg(self, @selector(record));
    r53 = DYMsg(r52, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    r54 = DYMsg(self, @selector(record));
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r56 = DYMsg(r54, @selector(setObject:forKey:), r55, @"nextRead");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x351304;
    return;

label_0x351304: ;

label_0x350dec: ;
label_0x351114: ;
label_0x351148: ;
label_0x3511ac: ;
label_0x351214: ;
label_0x351220: ;
label_0x351258: ;
label_0x3512d8: ;
    return;
}

// [0x351308..0x3517d4]
- (id)planAtTime:(double)planAtTime {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(record));
    r2 = DYMsg(r1, @selector(objectForKey:), @"detail");
    if (!r2) goto label_0x35161c;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = DYMsg(r2, @selector(objectForKey:), @"task_infos_v2");
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"task_infos_v2");
    if (!(r6 & 1)) goto label_0x35139c;
    r7 = DYMsg(r4, @selector(count));

label_0x35139c: ;
    r8 = DYMsg(((r7 < 33) ? DYVal(r4 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r8) goto label_0x3515dc;

label_0x3513b8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3513c8;
    r9 = DYCallSDK(objc_enumerationMutation, ((r7 < 33) ? DYVal(r4 ) : DYVal(NSArray0__struct)));

label_0x3513c8: ;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x35159c;
    r12 = DYMsg(v8[0], @selector(objectForKey:), @"task_id");
    r13 = hook_or_fn_0x353e18(r12, r10, @"task_id");
    r14 = DYMsg(@"comment:", @selector(stringByAppendingString:), r13);
    r15 = DYMsg(v8[0], @selector(objectForKey:), @"task_type");
    r16 = DYMsg(v8[0], @selector(objectForKey:), @"task_state");
    r17 = DYMsg(v8[0], @selector(objectForKey:), @"comment");
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r15, r18, @"comment");
    if (!(r19 & 1)) goto label_0x3515b0;
    r20 = DYMsg(r15, @selector(integerValue));
    if (r20 != 3) goto label_0x3515b0;
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r16, r21, @"comment");
    if (!(r22 & 1)) goto label_0x3515b0;
    r23 = DYMsg(r16, @selector(integerValue));
    if (r23) goto label_0x3515b0;
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r17, r24, @"comment");
    if (!(r25 & 1)) goto label_0x3515b0;
    r26 = DYMsg(r1, @selector(objectForKey:), @"commentTexts");
    r27 = DYMsg(r26, @selector(objectForKey:), r14);
    r28 = DYMsg(r17, @selector(objectForKey:), @"text");
    r29 = DYMsg(r27, @selector(isEqual:), r28);
    if (!r29) goto label_0x3515a4;
    r30 = DYMsg(r1, @selector(objectForKey:), @"attempts");
    r31 = DYMsg(r30, @selector(objectForKey:), r14);
    r32 = DYMsg(r31, @selector(isEqual:), @"ok");
    if (!r32) goto label_0x3515b0;
    r33 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), v8[0]);
    r34 = DYMsg(r33, @selector(setObject:forKey:), @(9007199261256542), @"task_state");
    r35 = DYMsg(r3, @selector(addObject:), r33);
    goto label_0x3515b4;
    r36 = DYMsg(r3, @selector(addObject:), r33);
    goto label_0x3515c4;
    r37 = DYMsg(r3, @selector(addObject:), r33);
    if ((0 + 1) < r8) goto label_0x3513bc;
    r38 = DYMsg(((r7 < 33) ? DYVal(r4 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r38) goto label_0x3513b8;
    r39 = DYMsg(r3, @selector(count));
    if (!r39) goto label_0x351624;
    r40 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r2);
    r41 = DYMsg(r40, @selector(setObject:forKey:), r3, @"task_infos_v2");
    goto label_0x35162c;

label_0x35161c: ;
    goto label_0x3517a8;

label_0x351624: ;

label_0x35162c: ;
    r42 = hook_or_fn_0x353d7c(r1, @"serverTime");
    r43 = hook_or_fn_0x353d7c(r1, @"detailAt");
    r44 = DYMsg(self[0x68], @selector(objectForKey:), @"activityID");
    r45 = hook_or_fn_0x353e18(r44, @"detailAt", @"activityID");
    r46 = DYMsg(self, @selector(watchedAtTime:), @"activityID");
    r47 = hook_or_fn_0x35c55c(r2, self[0x20], r45);
    r48 = hook_or_fn_0x353d30(r47, @"watchAdmitted", r45);
    if (!r48) goto label_0x351728;
    r49 = hook_or_fn_0x353d7c(r47, @"remainingSeconds", r45);
    r50 = hook_or_fn_0x353d7c(r47, @"watchRemainingSeconds", r45);
    if (d8 ls (2 + 1)) goto label_0x351734;
    goto label_0x351798;
    r51 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r47);
    r52 = DYMsg(r51, @selector(setObject:forKey:), @"skip", @"action");
    r53 = DYMsg(r51, @selector(setObject:forKey:), @"watch-time-insufficient", @"reason");
    r54 = DYMsg(r51, @selector(setObject:forKey:), @"剩余时间不足以完成观看任务并按设置等待报名", @"reasonText");
    r55 = DYMsg(r51, @selector(setObject:forKey:), kCFBooleanFalse, @"watchAdmitted");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3517d0;
    return r51;

label_0x3517d0: ;

label_0x3513bc: ;
label_0x35159c: ;
label_0x3515a4: ;
label_0x3515b0: ;
label_0x3515b4: ;
label_0x3515c4: ;
label_0x3515dc: ;
label_0x351728: ;
label_0x351734: ;
label_0x351798: ;
label_0x3517a8: ;
    return (id)DYVal();
}

// [0x3517d4..0x351c5c]
- (id)command:(id)command taskID:(id)taskID body:(id)body now:(double)now {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r34, r35, tmp33;
    DYVal local_0x10, local_0x60;
    DYVal stack_chk_guard, v0, v10, v2, v8, v9;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(record));
    r2 = DYMsg(taskID, @selector(length));
    if (!r2) goto label_0x351844;
    r3 = DYMsg(command, @selector(stringByAppendingFormat:), @":%@");
    goto label_0x35184c;
    r4 = DYMsg(command, @selector(isEqual:), @"detail");
    if (!(r4 & 1)) goto label_0x3519b8;

label_0x35185c: ;
    *(self + 0x88) = (self[0x88] + 1);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (self[0x88] + 1));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x10, 10);
    r8 = DYMsg(r7, @selector(copy));
    *(self + 0x70) = r8;
    r9 = DYMsg(command, @selector(isEqual:), @"detail");
    if (!r9) goto label_0x3519a0;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 30));
    r11 = DYMsg(r1, @selector(setObject:forKey:), r10, @"nextRead");

label_0x3519a0: ;
    *(self + 0xa0) = (d8 + 15);
    goto label_0x351b20;
    r12 = DYMsg(r1, @selector(objectForKey:), @"attempts");
    r13 = DYMsg(r12, @selector(objectForKey:), command);
    if (!r13) goto label_0x3519ec;
    goto label_0x351b1c;
    r14 = DYMsg(r12, @selector(count));
    if (!r14) goto label_0x351b58;

label_0x3519f4: ;
    r15 = DYMsg(r1, @selector(objectForKey:), @"readyTimes");
    if (r15) goto label_0x351a50;
    r16 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r17 = DYMsg(r1, @selector(setObject:forKey:), r16, @"readyTimes");
    r18 = DYMsg(r16, @selector(objectForKey:), command);
    if (r18) goto label_0x351a84;
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.0);
    r20 = DYMsg(r16, @selector(setObject:forKey:), r19, command);
    r21 = DYMsg(r16, @selector(objectForKey:), command);
    r22 = DYMsg(r21, @selector(doubleValue));
    if ((d8 - 0.0) > d9) goto label_0x351adc;
    r23 = DYMsg(r16, @selector(removeObjectForKey:), command);
    r24 = DYMsg(r12, @selector(setObject:forKey:), @"unknown", command);
    r25 = DYMsg(r1, @selector(setObject:forKey:), 0x801f90, @"verificationReads");
    goto label_0x351b0c;

label_0x351adc: ;
    r26 = DYMsg(v0, @selector(objectForKey:), v2);
    r27 = DYMsg(r26, @selector(doubleValue));
    *(self[0x70] + 0xa0) = (d9 + d0);
    r28 = DYMsg(self[0x70], @selector(status:text:), @"waiting", @"条件已核对，正在按设置等待操作");
    if (d10 <= d9) goto label_0x35185c;

label_0x351b1c: ;
    if (stack_chk_guard != v8) goto label_0x351c58;
    return 0;

label_0x351b58: ;
    if (!DYVal(0)[0x58]) goto label_0x3519f4;
    r29 = DYMsg(0, @selector(planAtTime:), v2);
    r30 = DYMsg(r29, @selector(objectForKey:), @"remainingSeconds");
    if (!r30) goto label_0x351b9c;
    r31 = DYMsg(r30, @selector(doubleValue));
    goto label_0x351ba0;

label_0x351b9c: ;
    r32 = DYMsg(0, @selector(watchedAtTime:), v2);
    if (!DYVal(0)[0x58]) goto label_0x351c10;
    tmp33 = ((v10 != 0x7ff0000000000000) ? ((v9 >= 0) ? 0 : ((v10 - 1) < 4503599627370495)) : (0 + 1));
    if (!(((v9 >= 0) ? 0 : ((v10 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x351bf0;
    goto label_0x351c18;

label_0x351bf0: ;
    if (d9 > 0.0) goto label_0x351c18;
    goto label_0x3519f4;

label_0x351c18: ;
    r34 = DYMsg(r1, @selector(removeObjectForKey:), @"readyTimes");
    *(0 + 0xa0) = (d8 + 1);
    r35 = DYMsg(0, @selector(status:text:), @"waiting", @"等待设定的自动参与时间");
    goto label_0x3519e4;

label_0x351c58: ;

label_0x351844: ;
label_0x35184c: ;
label_0x3519b8: ;
label_0x3519e4: ;
label_0x3519ec: ;
label_0x351a50: ;
label_0x351a84: ;
label_0x351b0c: ;
label_0x351b20: ;
label_0x351ba0: ;
label_0x351c10: ;
    return (id)DYVal();
}

// [0x351c5c..0x351cf0]
- (id)readAtTime:(double)readAtTime {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v5;
    r1 = DYMsg(self, @selector(record));
    r2 = DYMsg(r1, @selector(objectForKey:), @"verificationReads");
    r3 = DYMsg(r2, @selector(unsignedIntegerValue));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r3 + 1));
    r5 = DYMsg(r1, @selector(setObject:forKey:), r4, @"verificationReads");
    r6 = DYMsg(self, @selector(command:taskID:body:now:), @"detail", 0, 0, v5);
    return r6;
}

// [0x351cf0..0x3526d4]
- (id)nextCurrentCommandAtTime:(double)nextCurrentCommandAtTime {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x30, local_0x50, local_0x70, local_0x90, local_0xb0, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v5, v8;
    double d0 = 0.0, d8 = 0.0;
    *(self + 0x90) = nextCurrentCommandAtTime;
    *(self + 0xa0) = 0;
    if (self[0x80] != 1) goto label_0x351e9c;
    if (self[0x80] > 9218868437227405311) goto label_0x351e9c;
    if (!self[0x28]) goto label_0x351e9c;
    r1 = DYMsg(self, @selector(record));
    if (!self[0x70]) goto label_0x351dd4;
    r2 = hook_or_fn_0x353d7c(self[0x70], @"startedAt", nextCurrentCommandAtTime);
    if ((d8 - nextCurrentCommandAtTime) < 15) goto label_0x351db4;
    r3 = DYMsg(self[0x70], @selector(objectForKey:), @"operation");
    r4 = DYMsg(self, @selector(abandonPendingAtTime:), @"operation");
    r5 = DYMsg(r3, @selector(isEqual:), @"detail");
    r6 = DYMsg(self, @selector(status:text:), @"waiting", ((r5 != 0) ? DYVal(@"详情查询超时，稍后重试" ) : DYVal(@"操作回执未确认，正在查询状态；不会重复执行")));

label_0x351db4: ;
    if (!self[0x70]) goto label_0x351dd4;
    r7 = hook_or_fn_0x353d7c(self[0x70], @"startedAt");
    *(self + 0xa0) = (d0 + 15);
    goto label_0x351e98;
    r8 = DYMsg(self, @selector(planAtTime:), v2);
    if (!r8) goto label_0x351df4;
    r9 = hook_or_fn_0x353d30(r1, @"needsRead");
    if (!r9) goto label_0x351e20;
    r10 = hook_or_fn_0x353d7c(r1, @"nextRead");
    *(self + 0xa0) = (d0 + 15);
    if (d8 >= (d0 + 15)) goto label_0x351e08;
    goto label_0x351e94;
    r11 = DYMsg(self, @selector(readAtTime:), v2);
    goto label_0x351e94;
    r12 = DYMsg(r8, @selector(objectForKey:), @"action");
    r13 = DYMsg(r12, @selector(isEqual:), @"joined");
    if (!r13) goto label_0x351e4c;
    r14 = DYMsg(self, @selector(status:text:), @"joined", @"已由接口确认参与，请留在直播间等开奖");
    goto label_0x351e8c;

label_0x351e4c: ;
    r15 = DYMsg(r12, @selector(isEqual:), @"expired");
    if (!r15) goto label_0x351ebc;
    r16 = DYMsg(r8, @selector(objectForKey:), @"reasonText");
    r17 = DYMsg(self, @selector(status:text:), @"expired", r16);

label_0x351e8c: ;
    if (stack_chk_guard != v8) goto label_0x3526d0;
    return 0;

label_0x351ebc: ;
    r18 = DYMsg(r12, @selector(isEqual:), @"skip");
    if (!r18) goto label_0x351f20;
    r19 = DYMsg(r8, @selector(objectForKey:), @"reasonText");
    r20 = DYMsg(self, @selector(status:text:), @"skipped", r19);
    r21 = hook_or_fn_0x353d7c(r1, @"nextRead", @"skipped", r19);
    *(self + 0xa0) = d0;
    if (d8 < d0) goto label_0x351e8c;
    r22 = DYMsg(self, @selector(readAtTime:), @"skipped");
    goto label_0x351e90;
    r23 = DYMsg(r1, @selector(objectForKey:), @"attempts");
    r24 = DYMsg(r12, @selector(isEqual:), @"watch");
    if (!r24) goto label_0x351f78;
    r25 = DYMsg(r23, @selector(objectForKey:), @"watchHandoff");
    r26 = DYMsg(r25, @selector(isEqual:), @"failed");
    if (!r26) goto label_0x351f78;
    goto label_0x351ff4;

label_0x351f78: ;
    r27 = DYMsg(r12, @selector(isEqual:), @"watch");
    if (!r27) goto label_0x351fa8;
    r28 = DYMsg(r23, @selector(objectForKey:), @"watchHandoff");
    if (!r28) goto label_0x352054;

label_0x351fa8: ;
    r29 = DYMsg(r12, @selector(isEqual:), @"watch");
    if (!r29) goto label_0x35200c;
    r30 = hook_or_fn_0x353d7c(r8, @"watchRemainingSeconds", @"watch");
    r31 = DYMsg(self, @selector(status:text:), ((d0 > 0.0) ? DYVal(@"watching" ) : DYVal(@"verifyingWatch")), ((d0 > 0.0) ? DYVal(@"正在累计观看时长，达标后将自动核对并参与" ) : DYVal(@"观看倒计时已结束，正在等待官方确认资格")));
    r32 = hook_or_fn_0x353d7c(r1, @"nextRead", ((d0 > 0.0) ? DYVal(@"watching" ) : DYVal(@"verifyingWatch")), ((d0 > 0.0) ? DYVal(@"正在累计观看时长，达标后将自动核对并参与" ) : DYVal(@"观看倒计时已结束，正在等待官方确认资格")));
    *(self + 0xa0) = d0;
    if (d8 >= d0) goto label_0x352024;
    goto label_0x35268c;
    r33 = DYMsg(r12, @selector(isEqual:), @"comment");
    if (!(r33 & 1)) goto label_0x35203c;
    goto label_0x35217c;
    r34 = DYMsg(self, @selector(readAtTime:), @"commentTaskID");
    goto label_0x35268c;
    r35 = DYMsg(r12, @selector(isEqual:), @"shopFans");
    if (!(r35 & 1)) goto label_0x352164;
    goto label_0x35217c;

label_0x352054: ;
    r36 = DYMsg(self, @selector(status:text:), @"startingWatch", @"正在接续官方观看任务");
    r37 = DYMsg(r8, @selector(objectForKey:), @"watchData");
    r38 = DYMsg(r8, @selector(objectForKey:), @"watchTaskID");
    r39 = DYMsg(r8, @selector(objectForKey:), @"taskActivityID");
    r40 = DYMsg(r8, @selector(objectForKey:), @"watchRemainingSeconds");
    r41 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xb0), 4);
    r42 = DYMsg(self, @selector(command:taskID:body:now:), @"watchHandoff", 0, r41, v5);
    goto label_0x352688;

label_0x352164: ;
    r43 = DYMsg(r12, @selector(isEqual:), @"startWatch");
    if (!r43) goto label_0x35254c;

label_0x35217c: ;
    r44 = DYMsg(r8, @selector(objectForKey:), v2);
    r45 = DYMsg(r44, @selector(length));
    if (!r45) goto label_0x3521bc;
    r46 = DYMsg(r12, @selector(stringByAppendingFormat:), @":%@");
    goto label_0x3521c4;
    r47 = DYMsg(r23, @selector(objectForKey:), r12);
    if (!r47) goto label_0x352244;
    r48 = DYMsg(r47, @selector(isEqual:), @"failed");
    if (!r48) goto label_0x352208;
    r49 = hook_or_fn_0x353d30(r8, @"watchAdmitted", @"failed");
    if (!r49) goto label_0x352208;
    goto label_0x35222c;

label_0x352208: ;
    r50 = DYMsg(r47, @selector(isEqual:), @"failed");
    r51 = DYMsg(self, @selector(status:text:), @"waiting", ((r50 != 0) ? DYVal(@"本轮操作未成功，已停止重复尝试；可查看官方界面" ) : DYVal(@"已执行本轮操作，等待详情确认；不会重复发评论或报名")));
    r52 = hook_or_fn_0x353d7c(r1, @"nextRead", @"waiting", ((r50 != 0) ? DYVal(@"本轮操作未成功，已停止重复尝试；可查看官方界面" ) : DYVal(@"已执行本轮操作，等待详情确认；不会重复发评论或报名")));
    *(self + 0xa0) = d0;
    if (d8 >= d0) goto label_0x352304;
    goto label_0x35267c;

label_0x352244: ;
    r53 = DYMsg(r12, @selector(isEqual:), @"comment");
    if (!r53) goto label_0x35231c;
    r54 = DYMsg(r8, @selector(objectForKey:), @"comment");
    r55 = hook_or_fn_0x353e18(r54, @"comment");
    r56 = DYMsg(r55, @selector(length));
    if (!r56) goto label_0x35231c;
    r57 = DYMsg(self, @selector(status:text:), @"commenting", @"正在发送本轮指定评论");
    r58 = DYMsg(r8, @selector(objectForKey:), @"comment");
    r59 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xc0), 1);
    r60 = DYMsg(self, @selector(command:taskID:body:now:), r12, r44, r59, v5);
    goto label_0x352424;
    r61 = DYMsg(self, @selector(readAtTime:), r12);
    goto label_0x35267c;

label_0x35231c: ;
    r62 = DYMsg(r12, @selector(isEqual:), @"shopFans");
    if (!r62) goto label_0x352430;
    r63 = DYMsg(r8, @selector(objectForKey:), @"buttonLabel");
    r64 = hook_or_fn_0x353e18(r63, @"buttonLabel");
    r65 = DYMsg(self, @selector(status:text:), @"joiningShopFans", @"正在处理本场购物粉丝团与关注条件");
    r66 = DYMsg(self[0x68], @selector(objectForKey:), @"activityID");
    r67 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xd0, &local_0xb0, 4);
    r68 = DYMsg(self, @selector(command:taskID:body:now:), r12, r44, r67, v5);

label_0x352424: ;
    goto label_0x35267c;

label_0x352430: ;
    r69 = DYMsg(r12, @selector(isEqual:), @"startWatch");
    if (!r69) goto label_0x352558;
    r70 = DYMsg(self, @selector(status:text:), @"startingWatch", @"正在开启官方观看任务，确认后开始倒计时");
    r71 = DYMsg(self[0x68], @selector(objectForKey:), @"activityID");
    r72 = DYMsg(r1, @selector(objectForKey:), @"detail");
    r73 = hook_or_fn_0x353d30(r72, @"has_participate", @"detail", @"正在开启官方观看任务，确认后开始倒计时");
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r73);
    r75 = DYMsg(r8, @selector(objectForKey:), @"taskIDsCSV");
    r76 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x90, &local_0x70, 4);
    r77 = DYMsg(self, @selector(command:taskID:body:now:), r12, r44, r76, v5);
    goto label_0x352670;

label_0x35254c: ;
    goto label_0x352190;

label_0x352558: ;
    r78 = DYMsg(r12, @selector(isEqual:), @"participate");
    if (!r78) goto label_0x352694;
    r79 = DYMsg(r8, @selector(objectForKey:), @"taskIDsCSV");
    r80 = DYMsg(self, @selector(status:text:), @"participating", @"条件已满足，正在提交报名");
    r81 = DYMsg(self[0x68], @selector(objectForKey:), @"activityID");
    r82 = DYMsg(r1, @selector(objectForKey:), @"detail");
    r83 = hook_or_fn_0x353d30(r82, @"has_participate", @"detail", @"条件已满足，正在提交报名");
    r84 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r83);
    r85 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x30, 4);
    r86 = DYMsg(self, @selector(command:taskID:body:now:), r12, 0, r85, v5);

label_0x352670: ;

label_0x352678: ;

label_0x352688: ;
    goto label_0x351e90;
    r87 = DYMsg(self, @selector(status:text:), @"waiting", @"本轮条件尚未确认，可从直播间原有福袋入口查看");
    r88 = hook_or_fn_0x353d7c(r1, @"nextRead", @"waiting", @"本轮条件尚未确认，可从直播间原有福袋入口查看");
    *(self + 0xa0) = d0;
    if (d8 >= d0) goto label_0x3526b8;
    goto label_0x352678;
    r89 = DYMsg(self, @selector(readAtTime:), @"waiting");
    goto label_0x352678;

label_0x3526d0: ;

label_0x351dd4: ;
label_0x351df4: ;
label_0x351e08: ;
label_0x351e20: ;
label_0x351e90: ;
label_0x351e94: ;
label_0x351e98: ;
label_0x351e9c: ;
label_0x351f20: ;
label_0x351ff4: ;
label_0x35200c: ;
label_0x352024: ;
label_0x35203c: ;
label_0x352190: ;
label_0x3521bc: ;
label_0x3521c4: ;
label_0x35222c: ;
label_0x352304: ;
label_0x35267c: ;
label_0x35268c: ;
label_0x352694: ;
label_0x3526b8: ;
    return (id)DYVal();
}

// [0x3526d4..0x353288] // Keys: DY778.SuperLucky.Native
- (BOOL)acceptResponse:(id)acceptResponse error:(id)error command:(id)command now:(double)now {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130;
    DYVal v0, v2, v3;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    *(self + 0x90) = d8;
    if (self[0x80] != 1) goto label_0x352874;
    if (!self[0x70]) goto label_0x352874;
    r1 = DYMsg(self[0x70], @selector(objectForKey:), @"id");
    r2 = DYMsg(command, @selector(objectForKey:), @"id");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if (!r3) goto label_0x35287c;
    r4 = DYMsg(self[0x70], @selector(objectForKey:), @"key");
    r5 = DYMsg(r4, @selector(isEqual:), self[0x28]);
    if (!r5) goto label_0x35313c;
    r6 = DYMsg(command, @selector(isEqual:), self[0x70]);
    if (!r6) goto label_0x352874;
    r7 = DYMsg(command, @selector(objectForKey:), @"operation");
    *(self + 0x70) = 0;
    r8 = DYMsg(self, @selector(record));
    r9 = DYMsg(r8, @selector(objectForKey:), @"attempts");
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), acceptResponse);
    r11 = DYMsg(r8, @selector(setObject:forKey:), r10, @"schedulerDue");
    r12 = DYMsg(r7, @selector(isEqual:), @"detail");
    if (!r12) goto label_0x352884;
    if (error) goto label_0x3529c4;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, acceptResponse, r13, @"detail", @"schedulerDue");
    if (!(r14 & 1)) goto label_0x3529c4;
    r15 = hook_or_fn_0x353dc8(acceptResponse, r13, @"detail", @"schedulerDue");
    if (!r15) goto label_0x353018;
    r16 = DYMsg(acceptResponse, @selector(objectForKey:), @"task_infos_v2");
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"task_infos_v2", @"schedulerDue");
    if (!(r18 & 1)) goto label_0x35316c;
    goto label_0x353280;

label_0x352874: ;
    goto label_0x353148;

label_0x35287c: ;
    goto label_0x353140;

label_0x352884: ;
    if (!error) goto label_0x352bc8;

label_0x352888: ;
    r19 = DYMsg(command, @selector(objectForKey:), @"actionKey");
    r20 = DYMsg(r18, @selector(setObject:forKey:), @"failed", r19);
    if (!0) goto label_0x352958;
    r21 = DYMsg(r7, @selector(isEqual:), @"comment");
    if (!r21) goto label_0x352958;
    r22 = DYMsg(r8, @selector(objectForKey:), @"commentTexts");
    r23 = DYMsg(command, @selector(objectForKey:), @"body");
    r24 = DYMsg(r23, @selector(objectForKey:), @"content");
    r25 = DYMsg(command, @selector(objectForKey:), @"actionKey");
    r26 = DYMsg(r22, @selector(setObject:forKey:), r24, r25);
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r28 = DYMsg(r8, @selector(setObject:forKey:), r27, @"schedulerDue");
    r29 = DYMsg(r7, @selector(isEqual:), @"watchHandoff");
    if (!r29) goto label_0x352a70;
    if ((0 & 1)) goto label_0x35299c;
    r30 = DYMsg(self, @selector(status:text:), @"waiting", @"官方观看计时接续未确认，请从直播间福袋入口开启任务");
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 1));
    r32 = DYMsg(r8, @selector(setObject:forKey:), r31, @"nextRead");
    r33 = DYMsg(r8, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    goto label_0x35313c;

label_0x3529c4: ;

label_0x3529c8: ;
    r34 = DYMsg(0, @selector(objectForKey:), @"activity_id");
    r35 = hook_or_fn_0x353e18(r34, @"activity_id");
    r36 = DYMsg(0, @selector(objectForKey:), @"room_id");
    r37 = hook_or_fn_0x353e18(r36, @"room_id");
    if (!0) goto label_0x352cf8;
    r38 = DYMsg(r35, @selector(length));
    if (!r38) goto label_0x352cb4;
    r39 = DYMsg(self[0x68], @selector(objectForKey:), @"activityID");
    r40 = DYMsg(r35, @selector(isEqual:), r39);
    if (!(r40 & 1)) goto label_0x352cf4;
    goto label_0x352cb4;

label_0x352a70: ;
    r41 = DYMsg(error, @selector(userInfo));
    r42 = DYMsg(r41, @selector(objectForKey:), @"DY778SLNativeRequestStarted");
    r43 = DYMsg(error, @selector(domain));
    r44 = DYMsg(r43, @selector(isEqual:), @"DY778.SuperLucky.Native");
    if (!r44) goto label_0x352c04;
    r45 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r42, r45, @"DY778.SuperLucky.Native");
    if (!(r46 & 1)) goto label_0x352c04;
    r47 = DYMsg(r42, @selector(boolValue));
    if ((r47 & 1)) goto label_0x352c08;
    r48 = DYMsg(command, @selector(objectForKey:), @"actionKey");
    r49 = DYMsg(r38, @selector(removeObjectForKey:), r48);
    r50 = DYMsg(r8, @selector(objectForKey:), @"deferredCount");
    r51 = DYMsg(r50, @selector(unsignedIntegerValue));
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r51 + 1));
    r53 = DYMsg(r8, @selector(setObject:forKey:), r52, @"deferredCount");
    r54 = DYMsg(r8, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 30));
    r56 = DYMsg(r8, @selector(setObject:forKey:), r55, @"nextRead");
    r57 = DYMsg(error, @selector(localizedDescription));
    r58 = DYMsg(r57, @selector(stringByAppendingString:), @"；尚未发送操作，稍后重新检查");
    r59 = DYMsg(self, @selector(status:text:), @"waiting", r58);
    goto label_0x353010;
    r60 = DYMsg(r7, @selector(isEqual:), @"comment");
    if ((r60 & 1)) goto label_0x352be0;
    r61 = DYMsg(r7, @selector(isEqual:), @"watchHandoff");
    if (!r61) goto label_0x353020;

label_0x352be0: ;
    r62 = hook_or_fn_0x353d30(acceptResponse, @"success");
    if (!(r62 & 1)) goto label_0x352888;

label_0x352bf0: ;
    goto label_0x352894;
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r64 = DYMsg(r8, @selector(setObject:forKey:), r63, @"fastVerification");
    r65 = DYMsg(r8, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    r66 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 1));
    r67 = DYMsg(r8, @selector(setObject:forKey:), r66, @"nextRead");
    r68 = DYMsg(r7, @selector(isEqual:), @"shopFans");
    if (@selector(iconOnlyMode) != 1) goto label_0x352cdc;
    r69 = DYMsg(acceptResponse, @selector(objectForKey:), @"followAction");
    r70 = DYMsg(r69, @selector(isEqual:), @"dispatched");
    if (!(r70 & 1)) goto label_0x352fac;
    goto label_0x352ff8;

label_0x352cb4: ;
    r71 = DYMsg(r42, @selector(length));
    if (!r71) goto label_0x352dac;
    r72 = DYMsg(r42, @selector(isEqual:), self[0x20]);
    if (!@"入团与主播关注操作已提交，正在核对官方条件") goto label_0x352cd4;

label_0x352cd4: ;
    if (!(r72 & 1)) goto label_0x352cf8;
    goto label_0x352db4;

label_0x352cdc: ;
    if (!r72) goto label_0x352fd4;
    goto label_0x353000;

label_0x352cf8: ;
    r73 = DYMsg(r8, @selector(objectForKey:), @"readErrors");
    r74 = DYMsg(r73, @selector(unsignedIntegerValue));
    r75 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r74 + 1));
    r76 = DYMsg(r8, @selector(setObject:forKey:), r75, @"readErrors");
    r77 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 30));
    r78 = DYMsg(r8, @selector(setObject:forKey:), r77, @"nextRead");
    r79 = DYMsg(r8, @selector(setObject:forKey:), kCFBooleanTrue, @"needsRead");
    r80 = DYMsg(error, @selector(localizedDescription));
    r81 = DYMsg(self, @selector(status:text:), @"waiting", ((r80 == 0) ? DYVal(@"详情接口尚未返回有效条件，稍后重试" ) : DYVal(r80)));
    goto label_0x353124;

label_0x352dac: ;
    if (!r80) goto label_0x352db4;

label_0x352db4: ;
    r82 = DYMsg(r8, @selector(setObject:forKey:), 0, @"detail");
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r84 = DYMsg(r8, @selector(setObject:forKey:), r83, @"detailAt");
    r85 = hook_or_fn_0x353d7c(0, @"server_time", r83, @"detailAt");
    if (d0 > 0.0) goto label_0x352e28;
    r86 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r87 = DYMsg(r86, @selector(timeIntervalSince1970));
    goto label_0x352e2c;

label_0x352e28: ;

label_0x352e2c: ;
    r88 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r89 = DYMsg(r8, @selector(setObject:forKey:), r88, @"serverTime");
    if (d9 > 0.0) goto label_0x352e5c;

label_0x352e5c: ;
    r90 = DYMsg(r8, @selector(setObject:forKey:), 0x801f90, @"readErrors");
    r91 = DYMsg(r8, @selector(setObject:forKey:), kCFBooleanFalse, @"needsRead");
    r92 = DYMsg(r8, @selector(objectForKey:), @"verificationReads");
    r93 = DYMsg(r92, @selector(unsignedIntegerValue));
    if (r93 > 4) goto label_0x352edc;
    r94 = hook_or_fn_0x353d30(r8, @"fastVerification", @"verificationReads", @"needsRead");

label_0x352edc: ;
    r95 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + d0));
    r96 = DYMsg(r8, @selector(setObject:forKey:), r95, @"nextRead");
    r97 = DYMsg(self, @selector(planAtTime:), r95);
    r98 = DYMsg(r97, @selector(objectForKey:), @"action");
    r99 = DYMsg(r98, @selector(isEqual:), @"watch");
    if (!r99) goto label_0x352f7c;
    r100 = hook_or_fn_0x353d7c(r97, @"watchRemainingSeconds", @"watch", @"nextRead");
    if ((d8 + d0) > 0.0) goto label_0x353058;
    r101 = DYMsg(r8, @selector(objectForKey:), @"watchVerificationReads");
    r102 = DYMsg(r101, @selector(unsignedIntegerValue));
    goto label_0x353070;
    r103 = DYMsg(r97, @selector(objectForKey:), @"action");
    r104 = DYMsg(r103, @selector(isEqual:), @"joined");
    if (!r104) goto label_0x3530e8;
    goto label_0x3530e0;

label_0x352fac: ;
    r105 = DYMsg(r104, @selector(isEqual:), @"already");
    goto label_0x352ff8;

label_0x352fd4: ;
    r106 = DYMsg(error, @selector(localizedDescription));
    r107 = DYMsg(self, @selector(status:text:), @"waiting", ((r106 == 0) ? DYVal(@"本轮操作未成功，将查询状态且不重复发送" ) : DYVal(r106)));

label_0x353010: ;
    goto label_0x353130;

label_0x353018: ;
    goto label_0x353280;
    r108 = DYMsg(r7, @selector(isEqual:), @"shopFans");
    if (!r108) goto label_0x353268;
    r109 = hook_or_fn_0x353d30(acceptResponse, @"delivered", @"shopFans");
    if ((r109 & 1)) goto label_0x352bf0;
    r110 = hook_or_fn_0x353d30(acceptResponse, @"taskAcknowledged", @"shopFans");
    if (!(r110 & 1)) goto label_0x352888;
    r111 = hook_or_fn_0x353dc8(acceptResponse, @"taskAcknowledged", @"shopFans");
    if (!r111) goto label_0x352888;
    goto label_0x352bf0;

label_0x353058: ;

label_0x353070: ;
    r112 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), 0);
    r113 = DYMsg(r8, @selector(setObject:forKey:), r112, @"watchVerificationReads");
    r114 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 15));
    r115 = DYMsg(r8, @selector(setObject:forKey:), r114, @"nextRead");

label_0x3530e0: ;
    r116 = DYMsg(v0, @selector(status:text:), v2, v3);
    goto label_0x353120;

label_0x3530e8: ;
    r117 = DYMsg(((r106 == 0) ? DYVal(@"本轮操作未成功，将查询状态且不重复发送" ) : DYVal(r106)), @selector(objectForKey:), @"reasonText");
    r118 = DYMsg(self, @selector(status:text:), @"ready", ((r117 == 0) ? DYVal(@"已取得本轮条件" ) : DYVal(r117)));

label_0x353120: ;

label_0x353130: ;
    return 0;

label_0x35316c: ;
    r119 = DYMsg(acceptResponse, @selector(objectForKey:), @"data");
    r120 = DYMsg(DYVal(0)[0xc18], @selector(class));
    r121 = DYCallSDK(objc_opt_isKindOfClass, r119, r120, @"data");
    if (!(r121 & 1)) goto label_0x353274;
    r122 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r119);
    r123 = DYMsg(r122, @selector(objectForKey:), @"status_code");
    if (r123) goto label_0x3531f8;
    r124 = DYMsg(acceptResponse, @selector(objectForKey:), @"status_code");
    r125 = DYMsg(r122, @selector(setObject:forKey:), r124, @"status_code");

label_0x3531f8: ;
    r126 = DYMsg(r122, @selector(objectForKey:), @"server_time");
    if (r126) goto label_0x353260;
    r127 = DYMsg(acceptResponse, @selector(objectForKey:), @"server_time");
    if (!r127) goto label_0x35327c;
    r128 = DYMsg(acceptResponse, @selector(objectForKey:), @"server_time");
    r129 = DYMsg(r122, @selector(setObject:forKey:), r128, @"server_time");
    goto label_0x35327c;
    r130 = hook_or_fn_0x353dc8(acceptResponse, r128, @"server_time");
    if (!(r130 & 1)) goto label_0x352888;
    goto label_0x352bf0;
    goto label_0x3529c8;

label_0x352894: ;
label_0x352958: ;
label_0x35299c: ;
label_0x352bc8: ;
label_0x352c04: ;
label_0x352c08: ;
label_0x352cf4: ;
label_0x352f7c: ;
label_0x352ff8: ;
label_0x353000: ;
label_0x353020: ;
label_0x353124: ;
label_0x35313c: ;
label_0x353140: ;
label_0x353148: ;
label_0x353260: ;
label_0x353268: ;
label_0x353274: ;
label_0x35327c: ;
label_0x353280: ;
    return (BOOL)DYVal();
}

// [0x353288..0x35373c]
- (id)seedFromCandidates:(id)seedFromCandidates account:(id)account room:(id)room now:(double)now {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x110, local_0x190, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8, v9;
    double d0 = 0.0, d11 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(seedFromCandidates, @selector(count));
    if (r1) goto label_0x3533c4;
    if (self[0x80] != 1) goto label_0x3533c4;
    r2 = DYMsg(self[0x18], @selector(isEqual:), account);
    if (!r2) goto label_0x3533c4;
    r3 = DYMsg(self[0x20], @selector(isEqual:), room);
    if (!r3) goto label_0x3533c4;
    if (self[0x80] > 9218868437227405311) goto label_0x3533c4;
    if (!self[0x68]) goto label_0x3533c4;
    r4 = DYMsg(self, @selector(record));
    r5 = DYMsg(self, @selector(planAtTime:), room);
    if (!self[0x70]) goto label_0x353344;
    r6 = hook_or_fn_0x353d7c(self[0x70], @"startedAt", room, account);
    if (d8 >= seedFromCandidates) goto label_0x35334c;

label_0x353344: ;
    goto label_0x35335c;

label_0x35334c: ;
    r7 = hook_or_fn_0x353d7c(self[0x70], @"startedAt");

label_0x35335c: ;
    r8 = DYMsg(r4, @selector(objectForKey:), @"detail");
    if (!r8) goto label_0x353398;
    r9 = hook_or_fn_0x353d7c(r5, @"remainingSeconds", @"detail");
    goto label_0x35339c;

label_0x353398: ;
    if (!(((d8 - d0) > 15) & 1)) goto label_0x3533b4;
    if ((((d8 - d0) > 15) & 1)) goto label_0x353714;

label_0x3533c4: ;
    r10 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r11 = DYMsg(seedFromCandidates, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0x100), 16);
    if (!r11) goto label_0x353480;
    if (@selector(iconOnlyMode) == @selector(iconOnlyMode)) goto label_0x353414;
    r12 = DYCallSDK(objc_enumerationMutation, seedFromCandidates, &local_0xd0, (v29 - 0x100));

label_0x353414: ;
    r13 = DYMsg(v8[0], @selector(objectForKey:), @"activityID");
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%@:%@");
    r15 = DYMsg(r10, @selector(addObject:), r14);
    if ((0 + 1) < r11) goto label_0x353408;
    r16 = DYMsg(seedFromCandidates, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0x100), 16);
    if (r16) goto label_0x353404;
    r17 = DYMsg(r10, @selector(copy));
    *(self + 0x78) = r17;
    r18 = DYMsg(seedFromCandidates, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (!r18) goto label_0x353624;

label_0x3534cc: ;

label_0x3534d0: ;
    if ((*DYVal(v8)) == (*DYVal(v9))) goto label_0x3534e0;
    r19 = DYCallSDK(objc_enumerationMutation, seedFromCandidates);

label_0x3534e0: ;
    r20 = DYMsg(v8[0], @selector(objectForKey:), @"activityID");
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%@:%@");
    if (!self[0x70]) goto label_0x353558;
    r22 = DYMsg(self[0x70], @selector(objectForKey:), @"key");
    r23 = DYMsg(r22, @selector(isEqual:), r21);
    if ((r23 & 1)) goto label_0x35360c;

label_0x353558: ;
    r24 = DYMsg(self[0x8], @selector(objectForKey:), r21);
    if (!r24) goto label_0x353584;
    r25 = hook_or_fn_0x353d7c(r24, @"schedulerDue", r21);
    goto label_0x353588;

label_0x353584: ;

label_0x353588: ;
    r26 = DYMsg(r24, @selector(objectForKey:), @"status");
    r27 = DYMsg(@[@"joined", @"expired"], @selector(containsObject:), ((r26 == 0) ? DYVal(@"" ) : DYVal(r26)));
    if (d9 <= d11) goto label_0x3535e0;
    if ((0 + 1) < r18) goto label_0x3534d0;
    r28 = DYMsg(seedFromCandidates, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (r28) goto label_0x3534cc;
    goto label_0x353630;
    goto label_0x353710;

label_0x353624: ;
    if (inf <= d8) goto label_0x3536f8;
    r29 = DYMsg(seedFromCandidates, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r29) goto label_0x3536d4;

label_0x353664: ;
    if ((*DYVal(v8)) == ((*DYVal(0x7ff0000000000000)))) goto label_0x353674;
    r30 = DYCallSDK(objc_enumerationMutation, seedFromCandidates);

label_0x353674: ;
    r31 = DYMsg(v8[0], @selector(objectForKey:), @"activityID");
    r32 = DYMsg(self[0x68], @selector(objectForKey:), @"activityID");
    r33 = DYMsg(r31, @selector(isEqual:), r32);
    if ((r33 & 1)) goto label_0x353700;
    if ((0 + 1) < r29) goto label_0x353668;
    r34 = DYMsg(seedFromCandidates, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r34) goto label_0x353664;
    if (0) goto label_0x353710;
    r35 = DYMsg(seedFromCandidates, @selector(firstObject));
    goto label_0x353710;

label_0x3536f8: ;
    goto label_0x353710;
    if (stack_chk_guard != v8) goto label_0x353738;
    return 0;

label_0x353738: ;

label_0x35339c: ;
label_0x3533b4: ;
label_0x353404: ;
label_0x353408: ;
label_0x353480: ;
label_0x3535e0: ;
label_0x35360c: ;
label_0x353630: ;
label_0x353668: ;
label_0x3536d4: ;
label_0x353700: ;
label_0x353710: ;
label_0x353714: ;
    return (id)DYVal();
}

// [0x35373c..0x353950]
- (id)nextCommandAtTime:(double)nextCommandAtTime {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(nextCurrentCommandAtTime:), nextCommandAtTime);
    r2 = DYMsg(self, @selector(record));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), self[0xa0]);
    r4 = DYMsg(r2, @selector(setObject:forKey:), r3, @"schedulerDue");
    if (self[0x70]) goto label_0x353938;
    r5 = DYMsg(self[0x8], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r5) goto label_0x353930;

label_0x3537f4: ;
    if ((*DYVal(v8)) == (*self[0x70])) goto label_0x353808;
    r6 = DYCallSDK(objc_enumerationMutation, self[0x8]);

label_0x353808: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%@:");
    r8 = DYMsg(v8[0], @selector(hasPrefix:), r7);
    if (!r8) goto label_0x353914;
    r9 = DYMsg(v8[0], @selector(isEqual:), self[0x28]);
    if ((r9 & 1)) goto label_0x353914;
    r10 = DYMsg(self[0x78], @selector(containsObject:), v8[0]);
    if (!r10) goto label_0x353914;
    r11 = DYMsg(self[0x8], @selector(objectForKey:), v8[0]);
    r12 = DYMsg(r11, @selector(objectForKey:), @"status");
    r13 = DYMsg(@[@"joined", @"expired"], @selector(containsObject:), ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    if ((r13 & 1)) goto label_0x353914;
    r14 = DYMsg(self[0x8], @selector(objectForKey:), v8[0]);
    r15 = hook_or_fn_0x353d7c(r14, @"schedulerDue", v8[0]);
    if (@"" > 9218868437227405311) goto label_0x353914;
    if (self[0xa0] <= 0.0) goto label_0x353914;
    *(self + 0xa0) = self[0xa0];
    if ((0 + 1) < r5) goto label_0x3537fc;
    r16 = DYMsg(self[0x8], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r16) goto label_0x3537f4;
    if (stack_chk_guard != @"") goto label_0x35394c;
    return r1;

label_0x35394c: ;

label_0x3537fc: ;
label_0x353914: ;
label_0x353930: ;
label_0x353938: ;
    return (id)DYVal();
}

// [0x353950..0x353cc8]
- (id)snapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v2;
    r1 = DYMsg(self, @selector(record));
    r2 = DYMsg(self, @selector(planAtTime:), v2);
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), ((r2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r2)));
    if (self[0x80] != 1) goto label_0x3539dc;
    r4 = DYMsg(r1, @selector(objectForKey:), @"status");
    goto label_0x3539e4;

label_0x3539dc: ;

label_0x3539e4: ;
    r5 = DYMsg(r3, @selector(setObject:forKey:), v2, @"status");
    if (!self[0x80]) goto label_0x3539f8;

label_0x3539f8: ;
    if (self[0x80] != 1) goto label_0x353a30;
    r6 = DYMsg(r1, @selector(objectForKey:), @"statusText");
    goto label_0x353a38;

label_0x353a30: ;

label_0x353a38: ;
    r7 = DYMsg(r3, @selector(setObject:forKey:), v2, @"statusText");
    if (!self[0x80]) goto label_0x353a4c;
    r8 = DYMsg(r1, @selector(objectForKey:), @"detail");
    if (!r8) goto label_0x353a88;
    r9 = DYMsg(r1, @selector(objectForKey:), @"detail");
    r10 = DYMsg(r3, @selector(setObject:forKey:), r9, @"detail");

label_0x353a88: ;
    r11 = DYMsg(r3, @selector(setObject:forKey:), ((self[0x20] == 0) ? DYVal(@"" ) : DYVal(self[0x20])), @"roomID");
    r12 = DYMsg(r3, @selector(setObject:forKey:), ((self[0x18] == 0) ? DYVal(@"" ) : DYVal(self[0x18])), @"accountID");
    if (self[0x80] != 1) goto label_0x353b20;
    r13 = hook_or_fn_0x353d30(r2, @"watchStarted", ((self[0x18] == 0) ? DYVal(@"" ) : DYVal(self[0x18])), @"accountID");
    if (!r13) goto label_0x353b20;
    r14 = DYMsg(r1, @selector(objectForKey:), @"attempts");
    r15 = DYMsg(r14, @selector(objectForKey:), @"watchHandoff");
    r16 = DYMsg(r15, @selector(isEqual:), @"failed");
    if ((r16 & 1)) goto label_0x353b18;
    r17 = hook_or_fn_0x353d30(r1, @"needsRead", @"failed", @"accountID");
    if (!(r17 & 1)) goto label_0x353c9c;
    r18 = DYMsg(r3, @selector(setObject:forKey:), kCFBooleanFalse, @"watchAdmitted");
    r19 = DYMsg(r1, @selector(objectForKey:), @"status");
    r20 = DYMsg(r19, @selector(isEqual:), @"skipped");
    if (!r20) goto label_0x353b8c;
    r21 = hook_or_fn_0x353d30(r2, @"watchAdmitted", @"skipped", @"watchAdmitted");
    if (!r21) goto label_0x353b90;
    r22 = DYMsg(r1, @selector(objectForKey:), @"statusText");
    r23 = DYMsg(r3, @selector(setObject:forKey:), ((r22 == 0) ? DYVal(@"其他参与任务未完成，已跳过" ) : DYVal(r22)), @"reasonText");
    r24 = DYMsg(r1, @selector(objectForKey:), @"attempts");
    r25 = DYMsg(r24, @selector(objectForKey:), @"watchHandoff");
    r26 = DYMsg(r25, @selector(isEqual:), @"failed");
    if (!r26) goto label_0x353c10;
    r27 = DYMsg(r2, @selector(objectForKey:), @"action");
    r28 = DYMsg(r27, @selector(isEqual:), @"watch");
    if (!r28) goto label_0x353c18;
    r29 = DYMsg(r3, @selector(setObject:forKey:), @"waiting", @"status");
    r30 = DYMsg(r3, @selector(setObject:forKey:), @"官方观看计时接续未确认，请从直播间福袋入口查看任务", @"statusText");
    goto label_0x353c18;
    r31 = hook_or_fn_0x353d30(r1, @"needsRead", @"官方观看计时接续未确认，请从直播间福袋入口查看任务", @"statusText");
    if (!r31) goto label_0x353c88;
    r32 = DYMsg(r3, @selector(setObject:forKey:), kCFBooleanFalse, @"hasParticipated");
    if (self[0x80] != 1) goto label_0x353c88;
    r33 = DYMsg(r3, @selector(setObject:forKey:), @"waiting", @"status");
    r34 = DYMsg(r1, @selector(objectForKey:), @"status");
    r35 = DYMsg(r34, @selector(isEqual:), @"waiting");
    if ((r35 & 1)) goto label_0x353c88;
    r36 = DYMsg(r3, @selector(setObject:forKey:), @"正在重新确认本轮条件与参与状态", @"statusText");
    return r3;
    r37 = DYMsg(r1, @selector(objectForKey:), @"status");
    r38 = DYMsg(r37, @selector(isEqual:), @"skipped");
    if ((r38 & 1)) goto label_0x353b20;
    goto label_0x353b30;

label_0x353a4c: ;
label_0x353b18: ;
label_0x353b20: ;
label_0x353b30: ;
label_0x353b8c: ;
label_0x353b90: ;
label_0x353c10: ;
label_0x353c18: ;
label_0x353c88: ;
label_0x353c9c: ;
    return (id)DYVal();
}

// [0x353cc8..0x353cd0]
- (void *)timing {
    return self->_timing;
}

// [0x353cd0..0x353cd8]
- (void)setTiming:(void *)timing {
    self->_timing = timing;
    return;
}

// [0x353cd8..0x353ce0]
- (double)operationDelay {
    return self->_operationDelay;
}

// [0x353ce0..0x353ce8]
- (void)setOperationDelay:(double)operationDelay {
    self->_operationDelay = operationDelay;
    return;
}

// [0x353ce8..0x353cec]
- (double)nextWakeTime {
    return self->_nextWakeTime;
}


@end
