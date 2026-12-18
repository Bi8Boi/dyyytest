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
    r1 = [DY778SLCoordinator shared];
    r2 = [(id)r1 activate:arg0];
    return r1;
}

// [0x350688..0x3506e4] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x350688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DY778SLCoordinator shared];
    r2 = [(id)r1 resign:arg0];
    return (g_data_0x88edd8)(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x3506e4..0x350738] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x3506e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DY778SLCoordinator shared];
    r2 = [(id)r1 leave:arg0];
    return (g_data_0x88ede0)(arg0, arg1, arg0, arg3);
    return arg0;
}

// [0x350738..0x350860] // GlobalBlock struct @ 0x748050 | Refs: NSArray, NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x350738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [NSOperationQueue mainQueue];
    r3 = [(id)r1 addObserverForName:(*UIApplicationWillResignActiveNotification) object:0 queue:r2 usingBlock:__global_block_0x35088c];
    r4 = [NSArray arrayWithObjects:&local_0x40 count:3];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r5) goto label_0x350844;

label_0x3507e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3507f8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [NSOperationQueue mainQueue];
    r8 = [(id)r1 addObserverForName:(*v8)[0] object:0 queue:r7 usingBlock:__global_block_0x350860];
    if ((0 + 1) < r5) goto label_0x3507ec;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r9) goto label_0x3507e8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x35085c;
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
    r1 = [DY778SLCoordinator shared];
    r2 = [(id)r1 tick];
    return r1;
}

// [0x35088c..0x3508ec] // GlobalBlock struct @ 0x748070 | Refs: DY778SLCoordinator
DYVal __global_block_invoke_0x35088c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [DY778SLCoordinator shared];
    r2 = [(id)r1 pauseAutomatic];
    r3 = [DY778SLCoordinator shared];
    r4 = [(id)r3 button];
    r5 = [(id)r4 setHidden:1];
    return r3;
}

// [0x3508ec..0x3509e0]
DYVal hook_or_fn_0x3508ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x350928;

label_0x35090c: ;
    if (!(*arg0)) goto label_0x35092c;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (!r1) goto label_0x35092c;
    if ((arg0 + 1)) goto label_0x35090c;

label_0x350928: ;

label_0x35092c: ;
    r2 = [(id)arg1 isEqual:@"@"];
    if (!r2) goto label_0x350948;
    goto label_0x3509cc;

label_0x350948: ;
    r3 = [(id)arg1 isEqual:@"B"];
    if (!r3) goto label_0x350978;
    if (g_data_0x611b95 == 0x63) goto label_0x35096c;
    if (g_data_0x611b95 != 0x42) goto label_0x3509b0;

label_0x35096c: ;
    goto label_0x3509cc;

label_0x350978: ;
    r4 = [(id)arg1 isEqual:@"CGSize"];
    if (!r4) goto label_0x350994;
    goto label_0x3509c4;

label_0x350994: ;
    r5 = [(id)arg1 isEqual:@"CGRect"];
    if (!r5) goto label_0x3509b8;
    goto label_0x3509c4;

label_0x3509b0: ;
    goto label_0x3509d0;
    r6 = [(id)arg1 UTF8String];
    r7 = DY_SDK_CALL(strcmp, 0, r6);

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
    r1 = [(id)arg0 objectForKey:arg1];
    r2 = [NSNumber class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg1, arg3);
    if (!(r3 & 1)) goto label_0x353d68;
    r4 = [(id)r1 boolValue];
    goto label_0x353d6c;

label_0x353d68: ;
    return 0;

label_0x353d6c: ;
    return (DYVal)DYVal();
}

// [0x353d7c..0x353dc8] // Refs: NSNumber
DYVal hook_or_fn_0x353d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 objectForKey:arg1];
    r2 = [NSNumber class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg1, arg3);
    if (!(r3 & 1)) goto label_0x353db8;
    r4 = [(id)r1 doubleValue];
    return r1;

label_0x353db8: ;
    return (DYVal)DYVal();
}

// [0x353dc8..0x353e18] // Refs: NSNumber
DYVal hook_or_fn_0x353dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 objectForKey:@"status_code"];
    r2 = [NSNumber class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"status_code", arg3);
    if (!(r3 & 1)) goto label_0x353e04;
    r4 = [(id)r1 longLongValue];
    goto label_0x353e08;

label_0x353e04: ;
    return 0;

label_0x353e08: ;
    return (DYVal)DYVal();
}

// [0x353e18..0x353e84] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x353e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x353e48;
    goto label_0x353e74;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x353e6c;
    r5 = [(id)arg0 stringValue];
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
    r1 = [NSThread currentThread];
    r2 = [(id)r1 threadDictionary];
    r3 = [(id)r2 objectForKey:@"DY778.superLucky.taskContext"];
    r4 = [NSThread currentThread];
    r5 = [(id)r4 threadDictionary];
    if (!arg0) goto label_0x353f1c;
    r6 = [(id)r5 setObject:arg0 forKey:@"DY778.superLucky.taskContext"];
    goto label_0x353f2c;

label_0x353f1c: ;
    r7 = [(id)r5 removeObjectForKey:@"DY778.superLucky.taskContext"];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x354578;
    r2 = hook_or_fn_0x190cc4(@"superLucky.enabled", arg1, arg2, arg3);
    if (!r2) goto label_0x354578;
    r3 = hook_or_fn_0x2f7764(arg0, arg1, arg2, arg3);
    r4 = [(id)arg1 isEqual:r3];
    if (!r4) goto label_0x354574;
    r5 = hook_or_fn_0x302d00(arg0, arg1, r3, arg3);
    if (!(r5 & 1)) goto label_0x354574;
    r6 = hook_or_fn_0x2dba18(arg1, arg1, r3, arg3);
    if ((r6 & 1)) goto label_0x354578;
    r7 = hook_or_fn_0x191df0(r3, arg1, r3, arg3);
    r8 = [(id)r7 length];
    if (!r8) goto label_0x35459c;
    r9 = hook_or_fn_0x191df0(arg1, arg1, r3, arg3);
    r10 = hook_or_fn_0x356d4c(arg0, arg1, r9, arg3);
    if (!r10) goto label_0x3545a4;
    r11 = [NSMutableArray new];
    r12 = hook_or_fn_0x3570cc(arg0, @"componentLoader", r9, arg3);
    if (r12) goto label_0x35408c;
    r13 = [NSNull null];

label_0x35408c: ;
    r14 = hook_or_fn_0x3570cc(arg0, @"componentLoader");
    r15 = hook_or_fn_0x3570cc(r14, @"realLoader");
    if (r15) goto label_0x3540d4;
    r16 = [NSNull null];

label_0x3540d4: ;
    r17 = hook_or_fn_0x3570cc(arg0, @"componentProcess");
    r18 = hook_or_fn_0x3570cc(r17, @"componentLoader");
    if (r18) goto label_0x35411c;
    r19 = [NSNull null];

label_0x35411c: ;
    r20 = hook_or_fn_0x3570cc(arg0, @"componentProcess");
    r21 = hook_or_fn_0x3570cc(r20, @"componentLoader");
    r22 = hook_or_fn_0x3570cc(r21, @"realLoader");
    if (r22) goto label_0x354180;
    r23 = [NSNull null];

label_0x354180: ;
    r24 = [NSArray arrayWithObjects:&local_0x550 count:4];
    if (!(r22 == 0)) goto label_0x3541b0;

label_0x3541b0: ;
    if (!(r18 == 0)) goto label_0x3541cc;

label_0x3541cc: ;
    if (!(r15 == 0)) goto label_0x3541e4;

label_0x3541e4: ;
    if (!(r12 == 0)) goto label_0x3541fc;
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x4d0 objects:&local_0x610 count:16];
    if (!r25) goto label_0x3542e8;

label_0x354228: ;

label_0x35422c: ;
    if ((*v8) == (*v8)) goto label_0x35423c;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x35423c: ;
    r27 = [@[@"components", @"componentMaps"] countByEnumeratingWithState:&local_0x220 objects:&local_0x590 count:16];
    if (!r27) goto label_0x3542cc;

label_0x354264: ;

label_0x354268: ;
    if ((*v8) == (*v8)) goto label_0x354278;
    r28 = DY_SDK_CALL(objc_enumerationMutation, @[@"components", @"componentMaps"]);

label_0x354278: ;
    r29 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    if (!r29) goto label_0x3542b4;
    r30 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    r31 = [(id)r11 addObject:r30];
    if ((0 + 1) < r27) goto label_0x354268;
    r32 = [@[@"components", @"componentMaps"] countByEnumeratingWithState:&local_0x220 objects:&local_0x590 count:16];
    if (r32) goto label_0x354264;
    if ((0 + 1) < r25) goto label_0x35422c;
    r33 = [(id)r24 countByEnumeratingWithState:&local_0x4d0 objects:&local_0x610 count:16];
    if (r33) goto label_0x354228;
    r34 = [NSHashTable hashTableWithOptions:512];

label_0x354310: ;
    r35 = [(id)r11 count];
    if (!r35) goto label_0x3545ac;
    if ((512 - 1) == -1) goto label_0x3545ac;
    r36 = [(id)r11 lastObject];
    r37 = [(id)r11 removeLastObject];
    r38 = [(id)r34 containsObject:r36];
    if (!(r38 & 1)) goto label_0x354350;
    goto label_0x354310;

label_0x354350: ;
    r39 = [(id)r34 addObject:r36];
    r40 = [NSDictionary class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r40, r36);
    if (!(r41 & 1)) goto label_0x3543ac;
    r42 = [(id)r36 count];
    if (r42 hi 0x80) goto label_0x354348;
    r43 = [(id)r11 count];
    r44 = [(id)r36 count];
    if ((r44 + r43) hi 0x200) goto label_0x354348;
    r45 = [(id)r36 allValues];
    r46 = [(id)r11 addObjectsFromArray:r45];
    goto label_0x354348;
    r47 = [NSArray class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r47, r45);
    if (!(r48 & 1)) goto label_0x3543ec;
    r49 = [(id)r36 count];
    if (r49 hi 0x80) goto label_0x354348;
    r50 = [(id)r11 count];
    r51 = [(id)r36 count];
    if ((r51 + r50) hi 0x200) goto label_0x354348;
    r52 = [(id)r11 addObjectsFromArray:r36];
    goto label_0x354348;

label_0x3543ec: ;
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, DY_SDK_CALL(NSClassFromString, @"IESLiveLotteryFragment"));
    if (!(r53 & 1)) goto label_0x354348;
    r54 = hook_or_fn_0x3570cc(r36, @"store");
    r55 = hook_or_fn_0x3570cc(r54, @"currentLottery");
    r56 = hook_or_fn_0x2f7764(r55, @"currentLottery");
    r57 = [(id)arg1 isEqual:r56];
    if ((r57 & 1)) goto label_0x354464;
    goto label_0x354348;

label_0x354464: ;
    r58 = hook_or_fn_0x3570cc(r55, @"extra");
    r59 = hook_or_fn_0x358694(r58, @"extra");
    r60 = hook_or_fn_0x358858(r59, @"extra");
    r61 = [(id)r60 objectForKeyedSubscript:@"ecommerce_coupon"];
    r62 = hook_or_fn_0x358694(r61, @"extra", @"ecommerce_coupon");
    r63 = hook_or_fn_0x358858(r62, @"extra", @"ecommerce_coupon");
    r64 = [(id)r63 objectForKeyedSubscript:@"is_life_lottery"];
    r65 = [(id)r64 isEqual:@(9007199261256542)];
    if ((r65 & 1)) goto label_0x354540;
    r66 = [(id)r64 isEqual:@"1"];
    if ((r66 & 1)) goto label_0x354540;
    r67 = [(id)r64 isEqual:@"true"];
    if (!r67) goto label_0x35456c;
    if ((0 & 1)) goto label_0x354310;
    goto label_0x3545b0;

label_0x35456c: ;
    goto label_0x35454c;

label_0x354578: ;
    if ((*stack_chk_guard) != v8) goto label_0x356178;
    return 0;

label_0x35459c: ;
    goto label_0x355d94;

label_0x3545a4: ;
    goto label_0x3545bc;

label_0x3545ac: ;
    if (!0) goto label_0x354c48;
    r68 = hook_or_fn_0x356824(0);
    r69 = [(id)r68 objectForKey:@"account"];
    r70 = [(id)r7 isEqual:r69];
    if (!(r70 & 1)) goto label_0x354c50;
    r71 = [(id)r68 objectForKey:@"room"];
    r72 = [(id)arg1 isEqual:r71];
    if (!r72) goto label_0x354c54;
    r73 = hook_or_fn_0x190d78(0, @"store", r71);
    r74 = hook_or_fn_0x190d78(r73, @"currentLottery", r71);
    r75 = [(id)r68 objectForKey:@"activity"];
    if (g_data_0x88edf0) goto label_0x3546c0;
    r76 = [NSMutableDictionary new];
    g_data_0x88edf0 = r76;
    r77 = [NSMutableArray new];
    g_data_0x88edf8 = r77;

label_0x3546c0: ;
    r78 = [NSString stringWithFormat:@"%@/%@/%@"];
    r79 = [(id)g_data_0x88edf0 objectForKey:r78];
    r80 = [NSProcessInfo processInfo];
    r81 = [(id)r80 systemUptime];
    if (!r79) goto label_0x354c64;
    r82 = [NSMutableArray new];
    r83 = hook_or_fn_0x190d78(r74, @"conditionsArray", r78);
    r84 = [NSArray class];
    r85 = DY_SDK_CALL(objc_opt_isKindOfClass, r83, r84, r78);
    if (!(r85 & 1)) goto label_0x354958;
    r86 = [(id)r83 count];
    if (r86 hi 32) goto label_0x354958;
    r87 = [(id)r83 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x440 count:16];
    if (!r87) goto label_0x354954;

label_0x3547a4: ;
    if ((*v8) == (*r87)) goto label_0x3547c4;
    r88 = DY_SDK_CALL(objc_enumerationMutation, r83);

label_0x3547c4: ;
    r89 = [NSMutableDictionary new];
    r90 = [@[@"type", @"content", @"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"] countByEnumeratingWithState:&local_0x160 objects:&local_0x3c0 count:16];
    if (!r90) goto label_0x3548a0;

label_0x354804: ;

label_0x354808: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x354820;
    r91 = DY_SDK_CALL(objc_enumerationMutation, @[@"type", @"content", @"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"]);

label_0x354820: ;
    r92 = hook_or_fn_0x190d78(v8[v10], v8[0]);
    if (r92) goto label_0x354860;
    r93 = [NSNull null];

label_0x354860: ;
    r94 = [(id)r89 setObject:v2 forKey:v8[0]];
    if (!(r92 == 0)) goto label_0x354878;
    if ((0 + 1) < r90) goto label_0x354808;
    r95 = [@[@"type", @"content", @"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"] countByEnumeratingWithState:&local_0x160 objects:&local_0x3c0 count:16];
    if (r95) goto label_0x354804;
    r96 = [@[@"description_p", @"remarks"] countByEnumeratingWithState:&local_0x120 objects:&local_0x340 count:16];
    if (!r96) goto label_0x35491c;

label_0x3548c0: ;

label_0x3548c4: ;
    if ((*v8) == (*v8)) goto label_0x3548d4;
    r97 = DY_SDK_CALL(objc_enumerationMutation, @[@"description_p", @"remarks"]);

label_0x3548d4: ;
    r98 = hook_or_fn_0x190d78(v8[v10], v8[0]);
    if (!r98) goto label_0x3548fc;
    r99 = [(id)r89 setObject:r98 forKey:v8[0]];
    if ((0 + 1) < r96) goto label_0x3548c4;
    r100 = [@[@"description_p", @"remarks"] countByEnumeratingWithState:&local_0x120 objects:&local_0x340 count:16];
    if (r100) goto label_0x3548c0;

label_0x35491c: ;
    r101 = [(id)r82 addObject:r89];
    if ((v10 + 1) < r87) goto label_0x3547a8;
    r102 = [(id)r83 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x440 count:16];
    if (r102) goto label_0x3547a4;

label_0x354958: ;
    r103 = [NSArray class];
    r104 = DY_SDK_CALL(objc_opt_isKindOfClass, r82, r103);
    if (!(r104 & 1)) goto label_0x354c5c;
    r105 = [(id)r82 count];
    if (r105 != 1) goto label_0x354c5c;
    r106 = [(id)r82 firstObject];
    r107 = [NSDictionary class];
    r108 = DY_SDK_CALL(objc_opt_isKindOfClass, r106, r107);
    if (!(r108 & 1)) goto label_0x354d10;
    r109 = [(id)r106 objectForKey:@"type"];
    r110 = [(id)r109 isEqual:0x801fc0];
    if (!r110) goto label_0x354d10;
    r111 = [(id)r106 objectForKey:@"content"];
    r112 = [NSString class];
    r113 = DY_SDK_CALL(objc_opt_isKindOfClass, r111, r112, @"content");
    if (!(r113 & 1)) goto label_0x354d28;
    r114 = [(id)r111 length];
    if (!r114) goto label_0x354d28;
    r115 = [(id)r111 length];
    if (r115 hi 0x1f4) goto label_0x354d28;
    r116 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r117 = [(id)r111 stringByTrimmingCharactersInSet:r116];
    r118 = [(id)r117 length];
    if (((r118 == 0) & 1)) goto label_0x354d28;
    r119 = [@[@"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"] countByEnumeratingWithState:&local_0x220 objects:&local_0x610 count:16];
    if (!r119) goto label_0x354afc;

label_0x354a8c: ;

label_0x354a90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x354aa0;
    r120 = DY_SDK_CALL(objc_enumerationMutation, @[@"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"]);

label_0x354aa0: ;
    r121 = [(id)r106 objectForKey:v8[0]];
    r122 = [NSNumber class];
    r123 = DY_SDK_CALL(objc_opt_isKindOfClass, r121, r122, v8[0]);
    if (!(r123 & 1)) goto label_0x354d18;
    r124 = [(id)r121 doubleValue];
    if (d0 != 0.0) goto label_0x354d18;
    if ((0 + 1) < r119) goto label_0x354a90;
    r125 = [@[@"giftId", @"giftCount", @"needDiamondCount", @"minFansLevel"] countByEnumeratingWithState:&local_0x220 objects:&local_0x610 count:16];
    if (r125) goto label_0x354a8c;
    r126 = [@[@"description_p", @"remarks"] countByEnumeratingWithState:&local_0x550 objects:&local_0x590 count:16];
    if (!r126) goto label_0x354c3c;

label_0x354b30: ;

label_0x354b34: ;
    if ((*v0) == (*v0)) goto label_0x354b4c;
    r127 = DY_SDK_CALL(objc_enumerationMutation, @[@"description_p", @"remarks"]);

label_0x354b4c: ;
    r128 = [(id)r106 objectForKey:v0[0]];
    if (!r128) goto label_0x354b8c;
    r129 = [NSString class];
    r130 = DY_SDK_CALL(objc_opt_isKindOfClass, r128, r129, v0[0]);
    if (!(r130 & 1)) goto label_0x354d24;
    goto label_0x354b94;

label_0x354b8c: ;

label_0x354b94: ;
    r131 = [(id)v0 stringByReplacingOccurrencesOfString:r111 withString:@""];
    r132 = [@[@"购买", @"下单", @"支付", @"送礼", @"关注", @"粉丝", @"会员", @"消费", @"观看", @"订阅", @"等级", @"绑定", /* +3 more */] countByEnumeratingWithState:&local_0x1e0 objects:&local_0x4d0 count:16];
    if (!r132) goto label_0x354c10;

label_0x354bd0: ;

label_0x354bd4: ;
    if ((*v8) == (*v8)) goto label_0x354be4;
    r133 = DY_SDK_CALL(objc_enumerationMutation, @[@"购买", @"下单", @"支付", @"送礼", @"关注", @"粉丝", @"会员", @"消费", @"观看", @"订阅", @"等级", @"绑定", /* +3 more */]);

label_0x354be4: ;
    r134 = [(id)r131 containsString:v8[0]];
    if ((r134 & 1)) goto label_0x354d20;
    if ((0 + 1) < r132) goto label_0x354bd4;
    r135 = [@[@"购买", @"下单", @"支付", @"送礼", @"关注", @"粉丝", @"会员", @"消费", @"观看", @"订阅", @"等级", @"绑定", /* +3 more */] countByEnumeratingWithState:&local_0x1e0 objects:&local_0x4d0 count:16];
    if (r135) goto label_0x354bd0;
    if ((0 + 1) < r126) goto label_0x354b34;
    r136 = [@[@"description_p", @"remarks"] countByEnumeratingWithState:&local_0x550 objects:&local_0x590 count:16];
    if (r136) goto label_0x354b30;
    goto label_0x354d2c;

label_0x354c48: ;
    goto label_0x355d8c;

label_0x354c54: ;
    goto label_0x355d84;

label_0x354c5c: ;
    goto label_0x354d34;

label_0x354c64: ;
    r137 = [NSNumber numberWithDouble:d0];
    r138 = [NSDictionary dictionaryWithObjects:&local_0x4c8 forKeys:&local_0x4c0 count:1];
    r139 = [(id)r138 mutableCopy];
    r140 = [r111[0xdf0] setObject:r139 forKey:r78];
    r141 = [(id)g_data_0x88edf8 addObject:r78];

label_0x354cd8: ;
    r142 = [(id)g_data_0x88edf8 count];
    if (r142 < 0x81) goto label_0x354724;
    r143 = [(id)r142 firstObject];
    r144 = [(id)r137 removeObjectForKey:r143];
    r145 = [(id)g_data_0x88edf8 removeObjectAtIndex:0];
    goto label_0x354cd8;

label_0x354d10: ;
    goto label_0x354d30;
    goto label_0x354d28;

label_0x354d28: ;
    r146 = hook_or_fn_0x190d78(r74, @"drawTime");
    r147 = hook_or_fn_0x190d78(r74, @"currentTime");
    r148 = [NSNumber class];
    r149 = DY_SDK_CALL(objc_opt_isKindOfClass, r146, r148);
    if (!(r149 & 1)) goto label_0x354d98;
    r150 = [(id)r146 doubleValue];
    r151 = [NSNumber class];
    r152 = DY_SDK_CALL(objc_opt_isKindOfClass, r147, r151);
    if (!(r152 & 1)) goto label_0x354dc0;
    r153 = [(id)r147 doubleValue];

label_0x354dc0: ;
    if (v9 <= 9218868437227405311) goto label_0x354de0;
    goto label_0x354ef0;

label_0x354de0: ;
    if (v9 > v8) goto label_0x354ef4;
    if (d12 <= 1e+09) goto label_0x354ef4;
    if (d11 <= 1e+09) goto label_0x354ef4;
    if (d11 <= 1e+11) goto label_0x354ef4;
    r154 = [(id)r139 objectForKey:@"server"];
    r155 = [NSNumber numberWithDouble:1e+11];
    r156 = [(id)r154 isEqual:r155];
    if ((r156 & 1)) goto label_0x354eb4;
    r157 = [NSNumber numberWithDouble:1e+11];
    r158 = [(id)r139 setObject:r157 forKey:@"server"];
    r159 = [NSNumber numberWithDouble:1e+11];
    r160 = [(id)r139 setObject:r159 forKey:@"sampleAt"];

label_0x354eb4: ;
    r161 = [(id)r139 objectForKey:@"sampleAt"];
    r162 = [(id)r161 doubleValue];

label_0x354ef0: ;

label_0x354ef4: ;
    r163 = hook_or_fn_0x190d78(@"hybridLotteryPanel");
    r164 = DY_SDK_CALL(objc_getAssociatedObject, r163, 0x88bea3);
    r165 = [(id)r164 isEqual:r164];
    if (!r165) goto label_0x354f80;
    r166 = [UIView class];
    r167 = DY_SDK_CALL(objc_opt_isKindOfClass, r163, r166, r164);
    if ((r167 & 1)) goto label_0x354f84;
    r168 = hook_or_fn_0x190d78(r163, @"kitView", r164);
    if (!r168) goto label_0x354f8c;
    goto label_0x354fac;

label_0x354f80: ;
    goto label_0x354fb0;

label_0x354f8c: ;
    r169 = hook_or_fn_0x190d78(r163, @"viewIfLoaded");

label_0x354fb0: ;
    r170 = [UIView class];
    r171 = DY_SDK_CALL(objc_opt_isKindOfClass, r169, r170);
    if (!(r171 & 1)) goto label_0x355090;
    r172 = [(id)r169 window];
    if (!r172) goto label_0x355090;
    r173 = [(id)arg0 viewIfLoaded];
    r174 = [(id)r173 window];
    if (!r174) goto label_0x355088;
    r175 = [(id)r169 window];
    r176 = [(id)r175 windowScene];
    r177 = [(id)arg0 viewIfLoaded];
    r178 = [(id)r177 window];
    r179 = [(id)r178 windowScene];
    if (!((r176 == r179) & 1)) goto label_0x355090;
    goto label_0x355098;
    r180 = [NSMutableArray new];
    if (!0) goto label_0x35513c;
    r181 = [NSMutableArray arrayWithObject:0];
    r182 = [(id)r181 count];
    if (0 >= r182) goto label_0x355128;
    r183 = [(id)r181 count];
    if (r183 >= 0x201) goto label_0x355128;
    r184 = [(id)r181 objectAtIndex:0];
    r185 = [(id)r184 subviews];
    r186 = [(id)r181 addObjectsFromArray:r185];
    goto label_0x3550d8;
    r187 = [(id)r181 count];
    r188 = [((r187 < 0x201) ? r181 : NSArray0__struct) countByEnumeratingWithState:&local_0x590 objects:&local_0x610 count:16];
    if (!r188) goto label_0x3552d0;

label_0x355164: ;

label_0x355168: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x355178;
    r189 = DY_SDK_CALL(objc_enumerationMutation, ((r187 < 0x201) ? r181 : NSArray0__struct));

label_0x355178: ;
    if (!v8[0]) goto label_0x3551c4;
    r190 = [v8[0] isHidden];
    if ((r190 & 1)) goto label_0x3552b0;
    r191 = [v8[0] alpha];
    if (d0 > d11) goto label_0x3552b0;
    if (v8[0] == 0) goto label_0x3551c4;
    r192 = [v8[0] superview];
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
    r196 = [v8[0] accessibilityLabel];
    r197 = [NSAttributedString class];
    r198 = DY_SDK_CALL(objc_opt_isKindOfClass, r196, r197);
    if (!(r198 & 1)) goto label_0x355288;
    r199 = [(id)r196 string];
    r200 = [NSString class];
    r201 = DY_SDK_CALL(objc_opt_isKindOfClass, r199, r200);
    if (!(r201 & 1)) goto label_0x3552b0;
    r202 = [(id)r199 length];
    if (r202 hi 0x7ff) goto label_0x3552b0;
    r203 = [(id)r180 addObject:r199];
    if ((0 + 1) < r188) goto label_0x355168;
    r204 = [((r187 < 0x201) ? r181 : NSArray0__struct) countByEnumeratingWithState:&local_0x590 objects:&local_0x610 count:16];
    if (r204) goto label_0x355164;
    r205 = [(id)r180 componentsJoinedByString:@" "];
    r206 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r207 = [(id)r205 componentsSeparatedByCharactersInSet:r206];
    r208 = [(id)r207 componentsJoinedByString:@""];
    r209 = [(id)r139 objectForKey:@"joined"];
    r210 = [(id)r209 boolValue];
    if (!(r210 & 1)) goto label_0x355390;

label_0x355388: ;
    goto label_0x355420;

label_0x355390: ;
    r211 = hook_or_fn_0x3569d8(0, @"userHasParticipatedCurrentVote", "Bc");
    if (!r211) goto label_0x3553fc;
    r212 = DY_SDK_CALL(NSSelectorFromString, @"userHasParticipatedCurrentVote", @"userHasParticipatedCurrentVote", "Bc");
    r213 = objc_msgSend(0, r212, "Bc");
    if (!(v9 & 1)) goto label_0x355404;
    goto label_0x355420;
    if (((0 == 0) & 1)) goto label_0x355558;

label_0x355404: ;
    r214 = [(id)r208 containsString:@"参与成功等待开奖"];

label_0x355420: ;
    if (w9 ls 1) goto label_0x355478;
    if (!((0 != 0) & 1)) goto label_0x35548c;
    goto label_0x3554c4;

label_0x355478: ;
    goto label_0x3554c4;

label_0x35548c: ;
    r215 = [(id)r82 count];
    r216 = [(id)r82 count];

label_0x3554c4: ;
    if (!(v0 & 1)) goto label_0x3554e0;
    r217 = [(id)r139 setObject:kCFBooleanTrue forKey:@"joined"];
    goto label_0x355b0c;
    r218 = [((r215 == 0) ? @"waiting" : @"skipped") isEqual:@"skipped"];
    if (!(r218 & 1)) goto label_0x3554f4;

label_0x3554e8: ;
    goto label_0x3555b4;
    r219 = [(id)r139 objectForKey:@"sent"];
    r220 = [(id)r219 boolValue];
    if ((r220 & 1)) goto label_0x35554c;
    if (!((r216 == 0) ? @"团购福袋完整条件尚未同步，等待官方数据" : @"团购福袋含未确认的附加条件，已跳过")) goto label_0x35554c;
    tmp221 = ((((r216 == 0) ? @"团购福袋完整条件尚未同步，等待官方数据" : @"团购福袋含未确认的附加条件，已跳过") >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff));
    tmp222 = ((((r216 == 0) ? @"团购福袋完整条件尚未同步，等待官方数据" : @"团购福袋含未确认的附加条件，已跳过") >= 0) ? 0 : ((v9 - 1) < 4503599627370495));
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
    r224 = [((r215 == 0) ? @"waiting" : @"skipped") isEqual:@"skipped"];
    if (@"等待设定的自动参与时间" != 1) goto label_0x35571c;
    r225 = hook_or_fn_0x191ba4(@"superLucky.delay", @"skipped");
    r226 = [(id)r139 objectForKey:@"sent"];
    r227 = [(id)r226 boolValue];
    if (!r227) goto label_0x35561c;
    r228 = [(id)r139 objectForKey:@"verifyOpened"];
    if (!r228) goto label_0x355624;
    goto label_0x355650;

label_0x35561c: ;
    goto label_0x355654;

label_0x355624: ;
    r229 = [(id)r139 objectForKey:@"sentAt"];
    r230 = [(id)r229 doubleValue];
    if (0) goto label_0x3556ec;
    r231 = [(id)r139 objectForKey:@"sent"];
    r232 = [(id)r231 boolValue];
    if (!(r232 & 1)) goto label_0x355680;
    if (((d8 - d0) >= 1)) goto label_0x3556a8;
    goto label_0x3556e8;

label_0x355680: ;
    r233 = [(id)r139 objectForKey:@"opened"];
    if (!((r233 == 0) & 1)) goto label_0x3556e4;

label_0x3556a8: ;
    r234 = [(id)arg0 presentedViewController];
    if (r234) goto label_0x3556cc;
    r235 = hook_or_fn_0x2e3568(arg0);
    if (!(r235 & 1)) goto label_0x355da0;

label_0x3556cc: ;
    if (!(r232 & 1)) goto label_0x355a60;
    if (!0) goto label_0x3556ec;
    goto label_0x355a6c;

label_0x3556ec: ;
    if (((0 == 0) ? 0 : 1) > 1) goto label_0x355728;

label_0x35571c: ;
    goto label_0x355ad0;
    r236 = [(id)r139 objectForKey:@"sent"];
    r237 = [(id)r236 boolValue];
    if (!(r237 & 1)) goto label_0x355754;

label_0x355748: ;
    goto label_0x355acc;

label_0x355754: ;
    r238 = [(id)r139 objectForKey:@"created"];
    r239 = [(id)r238 doubleValue];
    if ((((d8 - d0) < d10) & 1)) goto label_0x35571c;
    r240 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r241 = [0 componentsSeparatedByCharactersInSet:r240];
    r242 = [(id)r241 componentsJoinedByString:@""];
    r243 = [(id)r240 containsString:@""];
    if (!r243) goto label_0x355748;
    r244 = [(id)r208 containsString:@"参与任务"];
    if (!r244) goto label_0x355748;
    r245 = [(id)r208 containsString:@"发送评论参与抽奖"];
    if (!r245) goto label_0x355748;
    r246 = [(id)r139 setObject:kCFBooleanTrue forKey:@"sent"];
    r247 = hook_or_fn_0x358f98(arg0, arg1, r7, @"sent");
    r248 = hook_or_fn_0x353e84(r247, arg1, r7, @"sent");
    r249 = [@"发送评论 参与抽奖" length];
    if (!r249) goto label_0x356768;
    r250 = hook_or_fn_0x35a574(0, arg0, arg1, @"sent");
    if (!(r250 & 1)) goto label_0x356768;
    r251 = [NSMutableArray arrayWithObject:0];
    r252 = [NSMutableArray new];
    r253 = [NSMutableArray new];
    r254 = [NSHashTable hashTableWithOptions:512];
    r255 = [(id)r251 count];
    if (!r255) goto label_0x355dbc;
    if (0 == 0x140) goto label_0x355dbc;
    r256 = [(id)r251 lastObject];
    r257 = [(id)r251 removeLastObject];
    r258 = hook_or_fn_0x35a704(r256, 0, 512, @"sent");
    if (!r258) goto label_0x355a54;
    r259 = [(id)r256 subviews];
    r260 = [(id)r251 addObjectsFromArray:r259];
    r261 = hook_or_fn_0x35a868(r256, 0, r259, @"sent");
    r262 = DY_SDK_CALL(objc_opt_isKindOfClass, r256, DY_SDK_CALL(NSClassFromString, @"LynxView"), r259, @"sent");
    if (!(r262 & 1)) goto label_0x355954;
    r263 = [(id)r252 addObject:r256];

label_0x355954: ;
    r264 = hook_or_fn_0x35aa68(r261, @"发送评论 参与抽奖");
    if (!r264) goto label_0x355a50;
    if (!r256) goto label_0x355a4c;
    r265 = [(id)r256 isDescendantOfView:0];
    if (!r265) goto label_0x355a4c;
    r266 = [UIControl class];
    r267 = DY_SDK_CALL(objc_opt_isKindOfClass, r256, r266, 0);
    if ((r267 & 1)) goto label_0x3559ac;
    r268 = [(id)r256 superview];
    if (!r268) goto label_0x355a4c;
    goto label_0x35596c;
    r269 = hook_or_fn_0x35aaf0(r268, 64, 0);
    if (!(r269 & 1)) goto label_0x3559c8;
    goto label_0x3559dc;

label_0x3559c8: ;
    r270 = hook_or_fn_0x35aaf0(r268, 0x2000);
    if (!r270) goto label_0x355a48;

label_0x3559dc: ;
    r271 = [(id)r254 containsObject:r268];
    if ((r271 & 1)) goto label_0x355a48;
    r272 = [(id)r254 addObject:r268];
    r273 = [DY778SLOTarget new];
    r274 = [(id)r273 setControl:r268];
    r275 = [(id)r273 setControlEvent:0x2000];
    r276 = [(id)r273 setView:r268];
    r277 = [(id)r273 setMarker:r256];
    r278 = [(id)r268 bounds];
    r279 = DY_SDK_CALL(CGRectGetMidX, r278, r256);
    r280 = [(id)r268 bounds];
    r281 = DY_SDK_CALL(CGRectGetMidY, r280, r256);
    r282 = [(id)r273 setPoint:r256];
    r283 = [(id)r253 addObject:r273];
    goto label_0x3558d8;
    if (!(r261 & 1)) goto label_0x3556ec;

label_0x355a6c: ;
    r284 = [(id)r139 setObject:kCFBooleanTrue forKey:((@"LynxView" != 0) ? @"verifyOpened" : @"opened")];
    r285 = DY_SDK_CALL(NSSelectorFromString, @"lotteryItemClick", kCFBooleanTrue, ((@"LynxView" != 0) ? @"verifyOpened" : @"opened"));
    r286 = objc_msgSend(0, r285, kCFBooleanTrue);
    r287 = [(id)r139 objectForKey:@"sent"];
    r288 = [(id)r287 boolValue];
    if (!(r288 & 1)) goto label_0x355b08;
    r289 = [((r215 == 0) ? @"waiting" : @"skipped") isEqual:@"skipped"];
    if ((r289 & 1)) goto label_0x355b0c;
    goto label_0x355b0c;

label_0x355b0c: ;
    r290 = [@"group:" stringByAppendingString:v2];
    r291 = [NSNumber numberWithBool:v2];
    if (!0) goto label_0x355cbc;
    r292 = [@"发送评论：" stringByAppendingString:0];
    r293 = [NSNumber numberWithBool:0];
    r294 = [NSDictionary dictionaryWithObjects:&local_0x278 forKeys:&local_0x268 count:2];
    r295 = [NSArray arrayWithObjects:&local_0x288 count:1];
    goto label_0x355cc0;

label_0x355cc0: ;
    r296 = [NSDictionary dictionaryWithObjects:&local_0x2e8 forKeys:&local_0x290 count:11];
    r297 = [(id)r296 mutableCopy];
    if (((v2 == 0) & 1)) goto label_0x355d04;
    if (!1) goto label_0x355d40;
    r298 = [NSNumber numberWithDouble:d0];
    r299 = [(id)r297 setObject:r298 forKey:@"remainingSeconds"];
    goto label_0x35457c;

label_0x355da0: ;
    r300 = hook_or_fn_0x3569d8(0, @"lotteryItemClick", "v");
    goto label_0x3556d0;
    r301 = [(id)r251 count];
    if (r301) goto label_0x356184;
    r302 = [(id)r252 count];
    if (r302 hi 4) goto label_0x356184;
    r303 = [(id)r252 countByEnumeratingWithState:&local_0x4d0 objects:&local_0x610 count:16];
    if (!r303) goto label_0x356168;

label_0x355dfc: ;

label_0x355e00: ;
    if ((*v8) == (*r303)) goto label_0x355e10;
    r304 = DY_SDK_CALL(objc_enumerationMutation, r252);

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
    r312 = [(id)r311 countByEnumeratingWithState:&local_0x220 objects:&local_0x590 count:16];
    if (!r312) goto label_0x356140;

label_0x355f1c: ;

label_0x355f20: ;
    if ((*v8) == (*r312)) goto label_0x355f30;
    r313 = DY_SDK_CALL(objc_enumerationMutation, r311);

label_0x355f30: ;
    r314 = hook_or_fn_0x35b6d4(v8[0]);
    r315 = hook_or_fn_0x35ae00(v8[0], @"view");
    r316 = hook_or_fn_0x35b528(v8[0], @"view");
    if (!r316) goto label_0x356110;
    if (!v8[0]) goto label_0x35610c;

label_0x355f78: ;
    if (0 hi 11) goto label_0x35610c;
    r317 = [(id)r311 indexOfObjectIdenticalTo:v8[0]];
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
    r325 = [(id)r254 containsObject:r322];
    if ((r325 & 1)) goto label_0x356104;
    r326 = [0 bounds];
    r327 = DY_SDK_CALL(CGRectGetMidX, r326, 0, r322);
    r328 = [0 bounds];
    r329 = DY_SDK_CALL(CGRectGetMidY, r328, 0, r322);
    r330 = [0 convertPoint:r319 toView:v3];
    r331 = hook_or_fn_0x35b174(r322, r319, 0);
    r332 = hook_or_fn_0x35b2c0(r331, r321, r311);
    if (!(r332 == r322)) goto label_0x356100;
    r333 = [(id)r254 addObject:r322];
    r334 = [DY778SLOTarget new];
    r335 = [(id)r334 setListener:r322];
    r336 = [(id)r334 setLeaf:r331];
    r337 = [(id)r334 setMarker:v8[0]];
    r338 = [(id)r334 setView:r319];
    r339 = [(id)r334 setPoint:r319];
    r340 = [(id)r334 setEvent:r321];
    r341 = [(id)r334 setNodes:r311];
    r342 = [(id)r253 addObject:r334];
    if ((0 + 1) < r312) goto label_0x355f20;
    r343 = [(id)r311 countByEnumeratingWithState:&local_0x220 objects:&local_0x590 count:16];
    if (r343) goto label_0x355f1c;
    if ((v9 + 1) < r343) goto label_0x355e00;
    r344 = [(id)r252 countByEnumeratingWithState:&local_0x4d0 objects:&local_0x610 count:16];
    if (r344) goto label_0x355dfc;
    goto label_0x356188;

label_0x356178: ;

label_0x356184: ;
    r345 = [0 count];
    if (r345 != 1) goto label_0x3562bc;
    r346 = [0 firstObject];
    r347 = hook_or_fn_0x35a574(0, arg0, arg1);
    if (!r347) goto label_0x3562c4;
    r348 = [(id)r346 view];
    r349 = hook_or_fn_0x35a704(r348, 0, arg1);
    if (!r349) goto label_0x3562c4;
    r350 = [(id)r346 view];
    r351 = [(id)r346 point];
    r352 = [0 window];
    r353 = [(id)r350 convertPoint:r352 toView:v3];
    r354 = [0 window];
    r355 = [(id)r354 hitTest:0 withEvent:v3];
    r356 = [(id)r346 view];
    if (r355 == r356) goto label_0x3562cc;
    r357 = [(id)r346 view];
    r358 = [(id)r355 isDescendantOfView:r357];
    if (r358) goto label_0x3562d0;
    goto label_0x356600;

label_0x3562bc: ;
    goto label_0x35661c;

label_0x3562c4: ;
    goto label_0x356604;

label_0x3562d0: ;
    r359 = [(id)r346 control];
    if (!r359) goto label_0x35637c;
    r360 = [(id)r346 marker];
    r361 = hook_or_fn_0x35a868(r360);
    r362 = hook_or_fn_0x35aa68(r361, @"发送评论 参与抽奖");
    if (!r362) goto label_0x356400;
    r363 = [(id)r346 control];
    r364 = [(id)r346 controlEvent];
    r365 = hook_or_fn_0x35aaf0(r363, r364);
    if (!r365) goto label_0x356600;
    r366 = [(id)r346 control];
    r367 = [(id)r346 controlEvent];
    r368 = [(id)r366 sendActionsForControlEvents:r367];
    goto label_0x3565fc;
    r369 = hook_or_fn_0x35ac78(r346, 0, r367);
    if (!r369) goto label_0x356408;
    r370 = [(id)r346 listener];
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
    r376 = [(id)r346 leaf];
    r377 = hook_or_fn_0x35ae00(r376, @"view");
    r378 = hook_or_fn_0x35a704(r375, 0);
    if (!r378) goto label_0x3565e8;
    r379 = hook_or_fn_0x35a704(r377, 0);
    if (!r379) goto label_0x3565e8;
    r380 = [(id)r346 leaf];
    r381 = hook_or_fn_0x35ae90(r380, @"signature", @"q", NSArray0__struct);
    if (!r381) goto label_0x35670c;
    r382 = hook_or_fn_0x35ae90(r374, @"dispatchTouchEvent:", @"B", @[@"@"]);
    if (!r382) goto label_0x3565ec;
    r383 = hook_or_fn_0x35af1c(DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent"), @"initWithName:targetTag:clientPoint:pagePoint:viewPoint:", @[@"@", @"q", @"CGPoint", @"CGPoint", @"CGPoint"], @[@"@"]);
    if ((r383 & 1)) goto label_0x356534;
    r384 = hook_or_fn_0x35af1c(DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent"), @"initWithName:targetTag:", @[@"@", @"q"], @[@"@"]);
    if (!r384) goto label_0x3565e8;

label_0x356534: ;
    r385 = [(id)r346 leaf];
    r386 = DY_SDK_CALL(NSSelectorFromString, @"signature");
    r387 = objc_msgSend(r385, r386, v2);
    r388 = [(id)r346 event];
    if (!(r383 & 1)) goto label_0x356624;
    r389 = [(id)r346 view];
    r390 = [(id)r346 point];
    r391 = [(id)r389 convertPoint:r375 toView:v3];
    r392 = [(id)r346 view];
    r393 = [(id)r346 point];
    r394 = [(id)r392 convertPoint:r377 toView:v3];
    r395 = [[DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent") alloc] initWithName:r388 targetTag:r387 clientPoint:v4 pagePoint:v5 viewPoint:v6];
    goto label_0x356634;

label_0x3565e8: ;
    goto label_0x35676c;
    r396 = [[DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent") alloc] initWithName:r388 targetTag:r395];
    r397 = hook_or_fn_0x35ae90(r396, @"setEventTarget:", @"v", @[@"@"]);
    if (!r397) goto label_0x35670c;
    r398 = hook_or_fn_0x35ae90(r396, @"setTimestamp:", @"v", @[@"d"]);
    if (!r398) goto label_0x35670c;
    r399 = DY_SDK_CALL(NSSelectorFromString, @"setEventTarget:", @"setTimestamp:", @"v", @[@"d"]);
    r400 = [(id)r346 leaf];
    r401 = objc_msgSend(r396, r399, r400);
    r402 = DY_SDK_CALL(NSSelectorFromString, @"setTimestamp:", r399, r400, @[@"d"]);
    r403 = [NSDate date];
    r404 = [(id)r403 timeIntervalSince1970];
    r405 = objc_msgSend(r396, r402, r400);
    r406 = hook_or_fn_0x35a574(0, arg0, arg1, @[@"d"]);
    if (!r406) goto label_0x35670c;
    r407 = hook_or_fn_0x35ac78(r346, 0, arg1, @[@"d"]);
    if (!r407) goto label_0x35670c;
    r408 = DY_SDK_CALL(NSSelectorFromString, @"dispatchTouchEvent:", 0, arg1, @[@"d"]);
    r409 = objc_msgSend(r374, r408, r396);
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
    r410 = DY_SDK_CALL(objc_begin_catch, v0);
    r411 = DY_SDK_CALL(objc_end_catch, r410);

label_0x356768: ;

label_0x356780: ;
    r412 = hook_or_fn_0x353f40(r248);
    if (0) goto label_0x3567f4;
    if (!(0 & 1)) goto label_0x3567c8;
    r413 = [NSNumber numberWithDouble:d0];
    r414 = [(id)r139 setObject:r413 forKey:@"sentAt"];
    goto label_0x3567d8;
    r415 = [(id)r139 removeObjectForKey:@"sent"];

label_0x3567d8: ;
    goto label_0x355acc;
    r416 = DY_SDK_CALL(objc_begin_catch, v0);
    goto label_0x356780;

label_0x3567f4: ;
    r417 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x35680c;
    if (!1) goto label_0x356820;

label_0x35680c: ;
    r418 = DY_SDK_CALL(objc_end_catch);
    goto label_0x356820;
    if (!w1) goto label_0x35681c;
    r419 = DY_SDK_CALL(objc_terminate, r418);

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
    r1 = [super init];
    if (!r1) goto label_0x350a28;
    r2 = [NSMutableDictionary new];
    *(r1 + 0x8) = r2;
    r3 = [NSMutableArray new];
    *(r1 + 0x10) = r3;

label_0x350a28: ;
    return r1;
}

// [0x350a34..0x350a60]
- (id)record {
    DYVal r1;
    if (!self[0x28]) goto label_0x350a5c;
    r1 = [self[0x8] objectForKey:self[0x28]];
    return r1;
    return 0;

label_0x350a5c: ;
    return (id)DYVal();
}

// [0x350a60..0x350ac8]
- (void)status:(id)status text:(id)text {
    DYVal r1, r2, r3;
    r1 = [self record];
    if (!status) goto label_0x350aa0;
    r2 = [(id)r1 setObject:status forKey:@"status"];

label_0x350aa0: ;
    if (!text) goto label_0x350ab4;
    r3 = [(id)r1 setObject:text forKey:@"statusText"];
    return;

label_0x350ab4: ;
    return;
}

// [0x350ac8..0x350b8c]
- (void)abandonPendingAtTime:(double)abandonPendingAtTime {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!self[0x70]) goto label_0x350b84;
    r1 = [self[0x70] objectForKey:@"key"];
    r2 = [self[0x8] objectForKey:r1];
    r3 = [NSNumber numberWithDouble:abandonPendingAtTime];
    r4 = [(id)r2 setObject:r3 forKey:@"nextRead"];
    r5 = [(id)r2 setObject:kCFBooleanTrue forKey:@"needsRead"];
    *(self + 0x70) = 0;
    r6 = [NSNumber numberWithDouble:abandonPendingAtTime];
    r7 = [(id)r2 setObject:r6 forKey:@"schedulerDue"];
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
    r1 = [self[0x30] isEqual:((observeViewingAccount == 0) ? @"" : observeViewingAccount)];
    if (!r1) goto label_0x350c3c;
    r2 = [self[0x38] isEqual:((room == 0) ? @"" : room)];
    if (!(r2 & 1)) goto label_0x350c3c;
    if (self[0x50] != 1) goto label_0x350c40;
    if (d8 < self[0x48]) goto label_0x350c40;
    *(self + 0x40) = ((d8 + self[0x40]) - self[0x48]);
    goto label_0x350c40;

label_0x350c3c: ;
    *(self + 0x40) = 0;
    r3 = [((observeViewingAccount == 0) ? @"" : observeViewingAccount) copy];
    *(self + 0x30) = r3;
    r4 = [((room == 0) ? @"" : room) copy];
    *(self + 0x38) = r4;
    *(self + 0x48) = d8;
    if (!watching) goto label_0x350c7c;
    r5 = [((observeViewingAccount == 0) ? @"" : observeViewingAccount) length];
    if (!r5) goto label_0x350c7c;
    r6 = [((room == 0) ? @"" : room) length];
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
    r1 = [self[0x30] isEqual:self[0x18]];
    if (!r1) goto label_0x350d08;
    r2 = [self[0x38] isEqual:self[0x20]];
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
    r1 = [self[0x18] isEqual:((synchronizeAccount == 0) ? @"" : synchronizeAccount)];
    if (!r1) goto label_0x350da8;
    r2 = [self[0x20] isEqual:((room == 0) ? @"" : room)];
    if (!active) goto label_0x350db0;
    if (!(r2 & 1)) goto label_0x350db0;
    goto label_0x350dec;

label_0x350da8: ;

label_0x350db0: ;
    *(self + 0xa0) = 0;
    r3 = [self record];
    r4 = [(id)r3 removeObjectForKey:@"readyTimes"];
    r5 = [self abandonPendingAtTime:@"readyTimes"];
    if (!1) goto label_0x350de8;
    *(self + 0x28) = 0;
    *(self + 0x68) = 0;

label_0x350de8: ;
    r6 = [((synchronizeAccount == 0) ? @"" : synchronizeAccount) copy];
    *(self + 0x18) = r6;
    r7 = [((room == 0) ? @"" : room) copy];
    *(self + 0x20) = r7;
    if (!active) goto label_0x350e24;
    r8 = [((synchronizeAccount == 0) ? @"" : synchronizeAccount) length];
    if (!r8) goto label_0x350e24;
    r9 = [((room == 0) ? @"" : room) length];
    goto label_0x350e28;

label_0x350e24: ;

label_0x350e28: ;
    *(self + 0x80) = w8;
    r10 = [seed objectForKey:@"activityID"];
    r11 = hook_or_fn_0x353e18(r10, @"activityID");
    r12 = [(id)r11 length];
    if (!r12) goto label_0x350e9c;
    r13 = [seed objectForKey:@"roomID"];
    r14 = hook_or_fn_0x353e18(r13, @"roomID");
    r15 = [(id)r14 isEqual:((room == 0) ? @"" : room)];
    goto label_0x350ea0;

label_0x350e9c: ;

label_0x350ea0: ;
    if (self[0x80] != 1) goto label_0x350ee0;
    if ((0 & 1)) goto label_0x350ee0;
    r16 = [self record];
    r17 = [(id)r16 removeObjectForKey:@"readyTimes"];
    r18 = [self abandonPendingAtTime:@"readyTimes"];
    *(self + 0x28) = 0;
    *(self + 0x68) = 0;

label_0x350ee0: ;
    if (!(v8 & 1)) goto label_0x3511c0;
    r19 = [NSString stringWithFormat:@"%@:%@:%@"];
    r20 = [self[0x28] isEqual:r19];
    if ((r20 & 1)) goto label_0x3511ac;
    r21 = [self abandonPendingAtTime:r19];
    r22 = [(id)r19 copy];
    *(self + 0x28) = r22;
    r23 = [self[0x8] objectForKey:r19];
    if (!r23) goto label_0x350fcc;

label_0x350f58: ;
    if ((1 & 1)) goto label_0x35114c;
    if (!self[0x68]) goto label_0x35114c;
    r24 = [self record];
    r25 = [(id)r24 objectForKey:@"detail"];
    if (!r25) goto label_0x351148;
    r26 = [self record];
    r27 = hook_or_fn_0x353d7c(r26, @"detailAt", @"detail");
    if ((d8 - d0) > 30) goto label_0x35114c;
    goto label_0x3511ac;

label_0x350fcc: ;
    r28 = [NSMutableDictionary new];
    r29 = [NSMutableDictionary new];
    r30 = [NSNumber numberWithDouble:d0];
    r31 = [NSNumber numberWithDouble:d0];
    r32 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:(v29 - 0xd0) count:6];
    r33 = [NSMutableDictionary dictionaryWithDictionary:r32];
    r34 = [self[0x8] setObject:r33 forKey:r19];
    r35 = [self[0x10] addObject:r19];
    r36 = [self[0x10] count];
    if (r36 < 0x101) goto label_0x350f58;
    r37 = [(id)r36 firstObject];
    r38 = [(id)r32 removeObjectForKey:r37];
    r39 = [self[0x10] removeObjectAtIndex:0];
    goto label_0x351114;

label_0x35114c: ;
    r40 = [self record];
    r41 = [NSNumber numberWithDouble:d0];
    r42 = [(id)r40 setObject:r41 forKey:@"nextRead"];
    r43 = [self record];
    r44 = [(id)r43 setObject:kCFBooleanTrue forKey:@"needsRead"];
    r45 = seed.copy;
    *(self + 0x68) = r45;

label_0x3511c0: ;
    if ((self[0x80] & 1)) goto label_0x351270;
    r46 = [self[0x8] allValues];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r47) goto label_0x351258;

label_0x351210: ;
    if ((*v8) == (*self[0x80])) goto label_0x351220;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);
    r49 = [(*v8)[0] objectForKey:@"attempts"];
    r50 = [(id)r49 removeObjectForKey:@"watchHandoff"];
    if ((0 + 1) < r47) goto label_0x351214;
    r51 = [(id)r46 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r51) goto label_0x351210;
    if (!self[0x80]) goto label_0x351278;

label_0x351270: ;
    if ((self[0x80] & 1)) goto label_0x3512d8;

label_0x351278: ;
    r52 = [self record];
    r53 = [(id)r52 setObject:kCFBooleanTrue forKey:@"needsRead"];
    r54 = [self record];
    r55 = [NSNumber numberWithDouble:d0];
    r56 = [(id)r54 setObject:r55 forKey:@"nextRead"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x351304;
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
    r1 = [self record];
    r2 = [(id)r1 objectForKey:@"detail"];
    if (!r2) goto label_0x35161c;
    r3 = [NSMutableArray new];
    r4 = [(id)r2 objectForKey:@"task_infos_v2"];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"task_infos_v2");
    if (!(r6 & 1)) goto label_0x35139c;
    r7 = [(id)r4 count];

label_0x35139c: ;
    r8 = [((r7 < 33) ? r4 : NSArray0__struct) countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r8) goto label_0x3515dc;

label_0x3513b8: ;
    if ((*v8) == (*v8)) goto label_0x3513c8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, ((r7 < 33) ? r4 : NSArray0__struct));

label_0x3513c8: ;
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x35159c;
    r12 = [v8[0] objectForKey:@"task_id"];
    r13 = hook_or_fn_0x353e18(r12, r10, @"task_id");
    r14 = [@"comment:" stringByAppendingString:r13];
    r15 = [v8[0] objectForKey:@"task_type"];
    r16 = [v8[0] objectForKey:@"task_state"];
    r17 = [v8[0] objectForKey:@"comment"];
    r18 = [NSNumber class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r18, @"comment");
    if (!(r19 & 1)) goto label_0x3515b0;
    r20 = [(id)r15 integerValue];
    if (r20 != 3) goto label_0x3515b0;
    r21 = [NSNumber class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r21, @"comment");
    if (!(r22 & 1)) goto label_0x3515b0;
    r23 = [(id)r16 integerValue];
    if (r23) goto label_0x3515b0;
    r24 = [NSDictionary class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r24, @"comment");
    if (!(r25 & 1)) goto label_0x3515b0;
    r26 = [(id)r1 objectForKey:@"commentTexts"];
    r27 = [(id)r26 objectForKey:r14];
    r28 = [(id)r17 objectForKey:@"text"];
    r29 = [(id)r27 isEqual:r28];
    if (!r29) goto label_0x3515a4;
    r30 = [(id)r1 objectForKey:@"attempts"];
    r31 = [(id)r30 objectForKey:r14];
    r32 = [(id)r31 isEqual:@"ok"];
    if (!r32) goto label_0x3515b0;
    r33 = [NSMutableDictionary dictionaryWithDictionary:v8[0]];
    r34 = [(id)r33 setObject:@(9007199261256542) forKey:@"task_state"];
    r35 = [(id)r3 addObject:r33];
    goto label_0x3515b4;
    r36 = [(id)r3 addObject:r33];
    goto label_0x3515c4;
    r37 = [(id)r3 addObject:r33];
    if ((0 + 1) < r8) goto label_0x3513bc;
    r38 = [((r7 < 33) ? r4 : NSArray0__struct) countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r38) goto label_0x3513b8;
    r39 = [(id)r3 count];
    if (!r39) goto label_0x351624;
    r40 = [NSMutableDictionary dictionaryWithDictionary:r2];
    r41 = [(id)r40 setObject:r3 forKey:@"task_infos_v2"];
    goto label_0x35162c;

label_0x35161c: ;
    goto label_0x3517a8;

label_0x351624: ;

label_0x35162c: ;
    r42 = hook_or_fn_0x353d7c(r1, @"serverTime");
    r43 = hook_or_fn_0x353d7c(r1, @"detailAt");
    r44 = [self[0x68] objectForKey:@"activityID"];
    r45 = hook_or_fn_0x353e18(r44, @"detailAt", @"activityID");
    r46 = [self watchedAtTime:@"activityID"];
    r47 = hook_or_fn_0x35c55c(r2, self[0x20], r45);
    r48 = hook_or_fn_0x353d30(r47, @"watchAdmitted", r45);
    if (!r48) goto label_0x351728;
    r49 = hook_or_fn_0x353d7c(r47, @"remainingSeconds", r45);
    r50 = hook_or_fn_0x353d7c(r47, @"watchRemainingSeconds", r45);
    if (d8 ls (2 + 1)) goto label_0x351734;
    goto label_0x351798;
    r51 = [NSMutableDictionary dictionaryWithDictionary:r47];
    r52 = [(id)r51 setObject:@"skip" forKey:@"action"];
    r53 = [(id)r51 setObject:@"watch-time-insufficient" forKey:@"reason"];
    r54 = [(id)r51 setObject:@"剩余时间不足以完成观看任务并按设置等待报名" forKey:@"reasonText"];
    r55 = [(id)r51 setObject:kCFBooleanFalse forKey:@"watchAdmitted"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3517d0;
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
    r1 = [self record];
    r2 = taskID.length;
    if (!r2) goto label_0x351844;
    r3 = [command stringByAppendingFormat:@":%@"];
    goto label_0x35184c;
    r4 = [command isEqual:@"detail"];
    if (!(r4 & 1)) goto label_0x3519b8;

label_0x35185c: ;
    *(self + 0x88) = (self[0x88] + 1);
    r5 = [NSNumber numberWithUnsignedLongLong:(self[0x88] + 1)];
    r6 = [NSNumber numberWithDouble:d0];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x10 count:10];
    r8 = [(id)r7 copy];
    *(self + 0x70) = r8;
    r9 = [command isEqual:@"detail"];
    if (!r9) goto label_0x3519a0;
    r10 = [NSNumber numberWithDouble:(d8 + 30)];
    r11 = [(id)r1 setObject:r10 forKey:@"nextRead"];

label_0x3519a0: ;
    *(self + 0xa0) = (d8 + 15);
    goto label_0x351b20;
    r12 = [(id)r1 objectForKey:@"attempts"];
    r13 = [(id)r12 objectForKey:command];
    if (!r13) goto label_0x3519ec;
    goto label_0x351b1c;
    r14 = [(id)r12 count];
    if (!r14) goto label_0x351b58;

label_0x3519f4: ;
    r15 = [(id)r1 objectForKey:@"readyTimes"];
    if (r15) goto label_0x351a50;
    r16 = [NSMutableDictionary new];
    r17 = [(id)r1 setObject:r16 forKey:@"readyTimes"];
    r18 = [(id)r16 objectForKey:command];
    if (r18) goto label_0x351a84;
    r19 = [NSNumber numberWithDouble:0.0];
    r20 = [(id)r16 setObject:r19 forKey:command];
    r21 = [(id)r16 objectForKey:command];
    r22 = [(id)r21 doubleValue];
    if ((d8 - 0.0) > d9) goto label_0x351adc;
    r23 = [(id)r16 removeObjectForKey:command];
    r24 = [(id)r12 setObject:@"unknown" forKey:command];
    r25 = [(id)r1 setObject:0x801f90 forKey:@"verificationReads"];
    goto label_0x351b0c;

label_0x351adc: ;
    r26 = [(id)v0 objectForKey:v2];
    r27 = [(id)r26 doubleValue];
    *(self[0x70] + 0xa0) = (d9 + d0);
    r28 = [self[0x70] status:@"waiting" text:@"条件已核对，正在按设置等待操作"];
    if (d10 <= d9) goto label_0x35185c;

label_0x351b1c: ;
    if ((*stack_chk_guard) != v8) goto label_0x351c58;
    return 0;

label_0x351b58: ;
    if (!0[0x58]) goto label_0x3519f4;
    r29 = [0 planAtTime:v2];
    r30 = [(id)r29 objectForKey:@"remainingSeconds"];
    if (!r30) goto label_0x351b9c;
    r31 = [(id)r30 doubleValue];
    goto label_0x351ba0;

label_0x351b9c: ;
    r32 = [0 watchedAtTime:v2];
    if (!0[0x58]) goto label_0x351c10;
    tmp33 = ((v10 != 0x7ff0000000000000) ? ((v9 >= 0) ? 0 : ((v10 - 1) < 4503599627370495)) : (0 + 1));
    if (!(((v9 >= 0) ? 0 : ((v10 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x351bf0;
    goto label_0x351c18;

label_0x351bf0: ;
    if (d9 > 0.0) goto label_0x351c18;
    goto label_0x3519f4;

label_0x351c18: ;
    r34 = [(id)r1 removeObjectForKey:@"readyTimes"];
    *(0 + 0xa0) = (d8 + 1);
    r35 = [0 status:@"waiting" text:@"等待设定的自动参与时间"];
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
    r1 = [self record];
    r2 = [(id)r1 objectForKey:@"verificationReads"];
    r3 = [(id)r2 unsignedIntegerValue];
    r4 = [NSNumber numberWithUnsignedInteger:(r3 + 1)];
    r5 = [(id)r1 setObject:r4 forKey:@"verificationReads"];
    r6 = [self command:@"detail" taskID:0 body:0 now:v5];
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
    r1 = [self record];
    if (!self[0x70]) goto label_0x351dd4;
    r2 = hook_or_fn_0x353d7c(self[0x70], @"startedAt", nextCurrentCommandAtTime);
    if ((d8 - nextCurrentCommandAtTime) < 15) goto label_0x351db4;
    r3 = [self[0x70] objectForKey:@"operation"];
    r4 = [self abandonPendingAtTime:@"operation"];
    r5 = [(id)r3 isEqual:@"detail"];
    r6 = [self status:@"waiting" text:((r5 != 0) ? @"详情查询超时，稍后重试" : @"操作回执未确认，正在查询状态；不会重复执行")];

label_0x351db4: ;
    if (!self[0x70]) goto label_0x351dd4;
    r7 = hook_or_fn_0x353d7c(self[0x70], @"startedAt");
    *(self + 0xa0) = (d0 + 15);
    goto label_0x351e98;
    r8 = [self planAtTime:v2];
    if (!r8) goto label_0x351df4;
    r9 = hook_or_fn_0x353d30(r1, @"needsRead");
    if (!r9) goto label_0x351e20;
    r10 = hook_or_fn_0x353d7c(r1, @"nextRead");
    *(self + 0xa0) = (d0 + 15);
    if (d8 >= (d0 + 15)) goto label_0x351e08;
    goto label_0x351e94;
    r11 = [self readAtTime:v2];
    goto label_0x351e94;
    r12 = [(id)r8 objectForKey:@"action"];
    r13 = [(id)r12 isEqual:@"joined"];
    if (!r13) goto label_0x351e4c;
    r14 = [self status:@"joined" text:@"已由接口确认参与，请留在直播间等开奖"];
    goto label_0x351e8c;

label_0x351e4c: ;
    r15 = [(id)r12 isEqual:@"expired"];
    if (!r15) goto label_0x351ebc;
    r16 = [(id)r8 objectForKey:@"reasonText"];
    r17 = [self status:@"expired" text:r16];

label_0x351e8c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3526d0;
    return 0;

label_0x351ebc: ;
    r18 = [(id)r12 isEqual:@"skip"];
    if (!r18) goto label_0x351f20;
    r19 = [(id)r8 objectForKey:@"reasonText"];
    r20 = [self status:@"skipped" text:r19];
    r21 = hook_or_fn_0x353d7c(r1, @"nextRead", @"skipped", r19);
    *(self + 0xa0) = d0;
    if (d8 < d0) goto label_0x351e8c;
    r22 = [self readAtTime:@"skipped"];
    goto label_0x351e90;
    r23 = [(id)r1 objectForKey:@"attempts"];
    r24 = [(id)r12 isEqual:@"watch"];
    if (!r24) goto label_0x351f78;
    r25 = [(id)r23 objectForKey:@"watchHandoff"];
    r26 = [(id)r25 isEqual:@"failed"];
    if (!r26) goto label_0x351f78;
    goto label_0x351ff4;

label_0x351f78: ;
    r27 = [(id)r12 isEqual:@"watch"];
    if (!r27) goto label_0x351fa8;
    r28 = [(id)r23 objectForKey:@"watchHandoff"];
    if (!r28) goto label_0x352054;

label_0x351fa8: ;
    r29 = [(id)r12 isEqual:@"watch"];
    if (!r29) goto label_0x35200c;
    r30 = hook_or_fn_0x353d7c(r8, @"watchRemainingSeconds", @"watch");
    r31 = [self status:((d0 > 0.0) ? @"watching" : @"verifyingWatch") text:((d0 > 0.0) ? @"正在累计观看时长，达标后将自动核对并参与" : @"观看倒计时已结束，正在等待官方确认资格")];
    r32 = hook_or_fn_0x353d7c(r1, @"nextRead", ((d0 > 0.0) ? @"watching" : @"verifyingWatch"), ((d0 > 0.0) ? @"正在累计观看时长，达标后将自动核对并参与" : @"观看倒计时已结束，正在等待官方确认资格"));
    *(self + 0xa0) = d0;
    if (d8 >= d0) goto label_0x352024;
    goto label_0x35268c;
    r33 = [(id)r12 isEqual:@"comment"];
    if (!(r33 & 1)) goto label_0x35203c;
    goto label_0x35217c;
    r34 = [self readAtTime:@"commentTaskID"];
    goto label_0x35268c;
    r35 = [(id)r12 isEqual:@"shopFans"];
    if (!(r35 & 1)) goto label_0x352164;
    goto label_0x35217c;

label_0x352054: ;
    r36 = [self status:@"startingWatch" text:@"正在接续官方观看任务"];
    r37 = [(id)r8 objectForKey:@"watchData"];
    r38 = [(id)r8 objectForKey:@"watchTaskID"];
    r39 = [(id)r8 objectForKey:@"taskActivityID"];
    r40 = [(id)r8 objectForKey:@"watchRemainingSeconds"];
    r41 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xb0) count:4];
    r42 = [self command:@"watchHandoff" taskID:0 body:r41 now:v5];
    goto label_0x352688;

label_0x352164: ;
    r43 = [(id)r12 isEqual:@"startWatch"];
    if (!r43) goto label_0x35254c;

label_0x35217c: ;
    r44 = [(id)r8 objectForKey:v2];
    r45 = [(id)r44 length];
    if (!r45) goto label_0x3521bc;
    r46 = [(id)r12 stringByAppendingFormat:@":%@"];
    goto label_0x3521c4;
    r47 = [(id)r23 objectForKey:r12];
    if (!r47) goto label_0x352244;
    r48 = [(id)r47 isEqual:@"failed"];
    if (!r48) goto label_0x352208;
    r49 = hook_or_fn_0x353d30(r8, @"watchAdmitted", @"failed");
    if (!r49) goto label_0x352208;
    goto label_0x35222c;

label_0x352208: ;
    r50 = [(id)r47 isEqual:@"failed"];
    r51 = [self status:@"waiting" text:((r50 != 0) ? @"本轮操作未成功，已停止重复尝试；可查看官方界面" : @"已执行本轮操作，等待详情确认；不会重复发评论或报名")];
    r52 = hook_or_fn_0x353d7c(r1, @"nextRead", @"waiting", ((r50 != 0) ? @"本轮操作未成功，已停止重复尝试；可查看官方界面" : @"已执行本轮操作，等待详情确认；不会重复发评论或报名"));
    *(self + 0xa0) = d0;
    if (d8 >= d0) goto label_0x352304;
    goto label_0x35267c;

label_0x352244: ;
    r53 = [(id)r12 isEqual:@"comment"];
    if (!r53) goto label_0x35231c;
    r54 = [(id)r8 objectForKey:@"comment"];
    r55 = hook_or_fn_0x353e18(r54, @"comment");
    r56 = [(id)r55 length];
    if (!r56) goto label_0x35231c;
    r57 = [self status:@"commenting" text:@"正在发送本轮指定评论"];
    r58 = [(id)r8 objectForKey:@"comment"];
    r59 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xc0) count:1];
    r60 = [self command:r12 taskID:r44 body:r59 now:v5];
    goto label_0x352424;
    r61 = [self readAtTime:r12];
    goto label_0x35267c;

label_0x35231c: ;
    r62 = [(id)r12 isEqual:@"shopFans"];
    if (!r62) goto label_0x352430;
    r63 = [(id)r8 objectForKey:@"buttonLabel"];
    r64 = hook_or_fn_0x353e18(r63, @"buttonLabel");
    r65 = [self status:@"joiningShopFans" text:@"正在处理本场购物粉丝团与关注条件"];
    r66 = [self[0x68] objectForKey:@"activityID"];
    r67 = [NSDictionary dictionaryWithObjects:&local_0xd0 forKeys:&local_0xb0 count:4];
    r68 = [self command:r12 taskID:r44 body:r67 now:v5];

label_0x352424: ;
    goto label_0x35267c;

label_0x352430: ;
    r69 = [(id)r12 isEqual:@"startWatch"];
    if (!r69) goto label_0x352558;
    r70 = [self status:@"startingWatch" text:@"正在开启官方观看任务，确认后开始倒计时"];
    r71 = [self[0x68] objectForKey:@"activityID"];
    r72 = [(id)r1 objectForKey:@"detail"];
    r73 = hook_or_fn_0x353d30(r72, @"has_participate", @"detail", @"正在开启官方观看任务，确认后开始倒计时");
    r74 = [NSNumber numberWithBool:r73];
    r75 = [(id)r8 objectForKey:@"taskIDsCSV"];
    r76 = [NSDictionary dictionaryWithObjects:&local_0x90 forKeys:&local_0x70 count:4];
    r77 = [self command:r12 taskID:r44 body:r76 now:v5];
    goto label_0x352670;

label_0x35254c: ;
    goto label_0x352190;

label_0x352558: ;
    r78 = [(id)r12 isEqual:@"participate"];
    if (!r78) goto label_0x352694;
    r79 = [(id)r8 objectForKey:@"taskIDsCSV"];
    r80 = [self status:@"participating" text:@"条件已满足，正在提交报名"];
    r81 = [self[0x68] objectForKey:@"activityID"];
    r82 = [(id)r1 objectForKey:@"detail"];
    r83 = hook_or_fn_0x353d30(r82, @"has_participate", @"detail", @"条件已满足，正在提交报名");
    r84 = [NSNumber numberWithBool:r83];
    r85 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x30 count:4];
    r86 = [self command:r12 taskID:0 body:r85 now:v5];

label_0x352670: ;

label_0x352678: ;

label_0x352688: ;
    goto label_0x351e90;
    r87 = [self status:@"waiting" text:@"本轮条件尚未确认，可从直播间原有福袋入口查看"];
    r88 = hook_or_fn_0x353d7c(r1, @"nextRead", @"waiting", @"本轮条件尚未确认，可从直播间原有福袋入口查看");
    *(self + 0xa0) = d0;
    if (d8 >= d0) goto label_0x3526b8;
    goto label_0x352678;
    r89 = [self readAtTime:@"waiting"];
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
    r1 = [self[0x70] objectForKey:@"id"];
    r2 = [command objectForKey:@"id"];
    r3 = [(id)r1 isEqual:r2];
    if (!r3) goto label_0x35287c;
    r4 = [self[0x70] objectForKey:@"key"];
    r5 = [(id)r4 isEqual:self[0x28]];
    if (!r5) goto label_0x35313c;
    r6 = [command isEqual:self[0x70]];
    if (!r6) goto label_0x352874;
    r7 = [command objectForKey:@"operation"];
    *(self + 0x70) = 0;
    r8 = [self record];
    r9 = [(id)r8 objectForKey:@"attempts"];
    r10 = [NSNumber numberWithDouble:acceptResponse];
    r11 = [(id)r8 setObject:r10 forKey:@"schedulerDue"];
    r12 = [(id)r7 isEqual:@"detail"];
    if (!r12) goto label_0x352884;
    if (error) goto label_0x3529c4;
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, acceptResponse, r13, @"detail", @"schedulerDue");
    if (!(r14 & 1)) goto label_0x3529c4;
    r15 = hook_or_fn_0x353dc8(acceptResponse, r13, @"detail", @"schedulerDue");
    if (!r15) goto label_0x353018;
    r16 = [acceptResponse objectForKey:@"task_infos_v2"];
    r17 = [NSArray class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, @"task_infos_v2", @"schedulerDue");
    if (!(r18 & 1)) goto label_0x35316c;
    goto label_0x353280;

label_0x352874: ;
    goto label_0x353148;

label_0x35287c: ;
    goto label_0x353140;

label_0x352884: ;
    if (!error) goto label_0x352bc8;

label_0x352888: ;
    r19 = [command objectForKey:@"actionKey"];
    r20 = [(id)r18 setObject:@"failed" forKey:r19];
    if (!0) goto label_0x352958;
    r21 = [(id)r7 isEqual:@"comment"];
    if (!r21) goto label_0x352958;
    r22 = [(id)r8 objectForKey:@"commentTexts"];
    r23 = [command objectForKey:@"body"];
    r24 = [(id)r23 objectForKey:@"content"];
    r25 = [command objectForKey:@"actionKey"];
    r26 = [(id)r22 setObject:r24 forKey:r25];
    r27 = [NSNumber numberWithDouble:d0];
    r28 = [(id)r8 setObject:r27 forKey:@"schedulerDue"];
    r29 = [(id)r7 isEqual:@"watchHandoff"];
    if (!r29) goto label_0x352a70;
    if ((0 & 1)) goto label_0x35299c;
    r30 = [self status:@"waiting" text:@"官方观看计时接续未确认，请从直播间福袋入口开启任务"];
    r31 = [NSNumber numberWithDouble:(d8 + 1)];
    r32 = [(id)r8 setObject:r31 forKey:@"nextRead"];
    r33 = [(id)r8 setObject:kCFBooleanTrue forKey:@"needsRead"];
    goto label_0x35313c;

label_0x3529c4: ;

label_0x3529c8: ;
    r34 = [0 objectForKey:@"activity_id"];
    r35 = hook_or_fn_0x353e18(r34, @"activity_id");
    r36 = [0 objectForKey:@"room_id"];
    r37 = hook_or_fn_0x353e18(r36, @"room_id");
    if (!0) goto label_0x352cf8;
    r38 = [(id)r35 length];
    if (!r38) goto label_0x352cb4;
    r39 = [self[0x68] objectForKey:@"activityID"];
    r40 = [(id)r35 isEqual:r39];
    if (!(r40 & 1)) goto label_0x352cf4;
    goto label_0x352cb4;

label_0x352a70: ;
    r41 = [error userInfo];
    r42 = [(id)r41 objectForKey:@"DY778SLNativeRequestStarted"];
    r43 = [error domain];
    r44 = [(id)r43 isEqual:@"DY778.SuperLucky.Native"];
    if (!r44) goto label_0x352c04;
    r45 = [NSNumber class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r45, @"DY778.SuperLucky.Native");
    if (!(r46 & 1)) goto label_0x352c04;
    r47 = [(id)r42 boolValue];
    if ((r47 & 1)) goto label_0x352c08;
    r48 = [command objectForKey:@"actionKey"];
    r49 = [(id)r38 removeObjectForKey:r48];
    r50 = [(id)r8 objectForKey:@"deferredCount"];
    r51 = [(id)r50 unsignedIntegerValue];
    r52 = [NSNumber numberWithUnsignedInteger:(r51 + 1)];
    r53 = [(id)r8 setObject:r52 forKey:@"deferredCount"];
    r54 = [(id)r8 setObject:kCFBooleanTrue forKey:@"needsRead"];
    r55 = [NSNumber numberWithDouble:(d8 + 30)];
    r56 = [(id)r8 setObject:r55 forKey:@"nextRead"];
    r57 = [error localizedDescription];
    r58 = [(id)r57 stringByAppendingString:@"；尚未发送操作，稍后重新检查"];
    r59 = [self status:@"waiting" text:r58];
    goto label_0x353010;
    r60 = [(id)r7 isEqual:@"comment"];
    if ((r60 & 1)) goto label_0x352be0;
    r61 = [(id)r7 isEqual:@"watchHandoff"];
    if (!r61) goto label_0x353020;

label_0x352be0: ;
    r62 = hook_or_fn_0x353d30(acceptResponse, @"success");
    if (!(r62 & 1)) goto label_0x352888;

label_0x352bf0: ;
    goto label_0x352894;
    r63 = [NSNumber numberWithBool:1];
    r64 = [(id)r8 setObject:r63 forKey:@"fastVerification"];
    r65 = [(id)r8 setObject:kCFBooleanTrue forKey:@"needsRead"];
    r66 = [NSNumber numberWithDouble:(d8 + 1)];
    r67 = [(id)r8 setObject:r66 forKey:@"nextRead"];
    r68 = [(id)r7 isEqual:@"shopFans"];
    if (@selector(iconOnlyMode) != 1) goto label_0x352cdc;
    r69 = [acceptResponse objectForKey:@"followAction"];
    r70 = [(id)r69 isEqual:@"dispatched"];
    if (!(r70 & 1)) goto label_0x352fac;
    goto label_0x352ff8;

label_0x352cb4: ;
    r71 = [(id)r42 length];
    if (!r71) goto label_0x352dac;
    r72 = [(id)r42 isEqual:self[0x20]];
    if (!@"入团与主播关注操作已提交，正在核对官方条件") goto label_0x352cd4;

label_0x352cd4: ;
    if (!(r72 & 1)) goto label_0x352cf8;
    goto label_0x352db4;

label_0x352cdc: ;
    if (!r72) goto label_0x352fd4;
    goto label_0x353000;

label_0x352cf8: ;
    r73 = [(id)r8 objectForKey:@"readErrors"];
    r74 = [(id)r73 unsignedIntegerValue];
    r75 = [NSNumber numberWithUnsignedInteger:(r74 + 1)];
    r76 = [(id)r8 setObject:r75 forKey:@"readErrors"];
    r77 = [NSNumber numberWithDouble:(d8 + 30)];
    r78 = [(id)r8 setObject:r77 forKey:@"nextRead"];
    r79 = [(id)r8 setObject:kCFBooleanTrue forKey:@"needsRead"];
    r80 = [error localizedDescription];
    r81 = [self status:@"waiting" text:((r80 == 0) ? @"详情接口尚未返回有效条件，稍后重试" : r80)];
    goto label_0x353124;

label_0x352dac: ;
    if (!r80) goto label_0x352db4;

label_0x352db4: ;
    r82 = [(id)r8 setObject:0 forKey:@"detail"];
    r83 = [NSNumber numberWithDouble:d0];
    r84 = [(id)r8 setObject:r83 forKey:@"detailAt"];
    r85 = hook_or_fn_0x353d7c(0, @"server_time", r83, @"detailAt");
    if (d0 > 0.0) goto label_0x352e28;
    r86 = [NSDate date];
    r87 = [(id)r86 timeIntervalSince1970];
    goto label_0x352e2c;

label_0x352e28: ;

label_0x352e2c: ;
    r88 = [NSNumber numberWithDouble:d0];
    r89 = [(id)r8 setObject:r88 forKey:@"serverTime"];
    if (d9 > 0.0) goto label_0x352e5c;

label_0x352e5c: ;
    r90 = [(id)r8 setObject:0x801f90 forKey:@"readErrors"];
    r91 = [(id)r8 setObject:kCFBooleanFalse forKey:@"needsRead"];
    r92 = [(id)r8 objectForKey:@"verificationReads"];
    r93 = [(id)r92 unsignedIntegerValue];
    if (r93 hi 4) goto label_0x352edc;
    r94 = hook_or_fn_0x353d30(r8, @"fastVerification", @"verificationReads", @"needsRead");

label_0x352edc: ;
    r95 = [NSNumber numberWithDouble:(d8 + d0)];
    r96 = [(id)r8 setObject:r95 forKey:@"nextRead"];
    r97 = [self planAtTime:r95];
    r98 = [(id)r97 objectForKey:@"action"];
    r99 = [(id)r98 isEqual:@"watch"];
    if (!r99) goto label_0x352f7c;
    r100 = hook_or_fn_0x353d7c(r97, @"watchRemainingSeconds", @"watch", @"nextRead");
    if ((d8 + d0) > 0.0) goto label_0x353058;
    r101 = [(id)r8 objectForKey:@"watchVerificationReads"];
    r102 = [(id)r101 unsignedIntegerValue];
    goto label_0x353070;
    r103 = [(id)r97 objectForKey:@"action"];
    r104 = [(id)r103 isEqual:@"joined"];
    if (!r104) goto label_0x3530e8;
    goto label_0x3530e0;

label_0x352fac: ;
    r105 = [(id)r104 isEqual:@"already"];
    goto label_0x352ff8;

label_0x352fd4: ;
    r106 = [error localizedDescription];
    r107 = [self status:@"waiting" text:((r106 == 0) ? @"本轮操作未成功，将查询状态且不重复发送" : r106)];

label_0x353010: ;
    goto label_0x353130;

label_0x353018: ;
    goto label_0x353280;
    r108 = [(id)r7 isEqual:@"shopFans"];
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
    r112 = [NSNumber numberWithUnsignedInteger:0];
    r113 = [(id)r8 setObject:r112 forKey:@"watchVerificationReads"];
    r114 = [NSNumber numberWithDouble:(d8 + 15)];
    r115 = [(id)r8 setObject:r114 forKey:@"nextRead"];

label_0x3530e0: ;
    r116 = [(id)v0 status:v2 text:v3];
    goto label_0x353120;

label_0x3530e8: ;
    r117 = [((r106 == 0) ? @"本轮操作未成功，将查询状态且不重复发送" : r106) objectForKey:@"reasonText"];
    r118 = [self status:@"ready" text:((r117 == 0) ? @"已取得本轮条件" : r117)];

label_0x353120: ;

label_0x353130: ;
    return 0;

label_0x35316c: ;
    r119 = [acceptResponse objectForKey:@"data"];
    r120 = [0[0xc18] class];
    r121 = DY_SDK_CALL(objc_opt_isKindOfClass, r119, r120, @"data");
    if (!(r121 & 1)) goto label_0x353274;
    r122 = [NSMutableDictionary dictionaryWithDictionary:r119];
    r123 = [(id)r122 objectForKey:@"status_code"];
    if (r123) goto label_0x3531f8;
    r124 = [acceptResponse objectForKey:@"status_code"];
    r125 = [(id)r122 setObject:r124 forKey:@"status_code"];

label_0x3531f8: ;
    r126 = [(id)r122 objectForKey:@"server_time"];
    if (r126) goto label_0x353260;
    r127 = [acceptResponse objectForKey:@"server_time"];
    if (!r127) goto label_0x35327c;
    r128 = [acceptResponse objectForKey:@"server_time"];
    r129 = [(id)r122 setObject:r128 forKey:@"server_time"];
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
    r1 = seedFromCandidates.count;
    if (r1) goto label_0x3533c4;
    if (self[0x80] != 1) goto label_0x3533c4;
    r2 = [self[0x18] isEqual:account];
    if (!r2) goto label_0x3533c4;
    r3 = [self[0x20] isEqual:room];
    if (!r3) goto label_0x3533c4;
    if (self[0x80] > 9218868437227405311) goto label_0x3533c4;
    if (!self[0x68]) goto label_0x3533c4;
    r4 = [self record];
    r5 = [self planAtTime:room];
    if (!self[0x70]) goto label_0x353344;
    r6 = hook_or_fn_0x353d7c(self[0x70], @"startedAt", room, account);
    if (d8 >= seedFromCandidates) goto label_0x35334c;

label_0x353344: ;
    goto label_0x35335c;

label_0x35334c: ;
    r7 = hook_or_fn_0x353d7c(self[0x70], @"startedAt");

label_0x35335c: ;
    r8 = [(id)r4 objectForKey:@"detail"];
    if (!r8) goto label_0x353398;
    r9 = hook_or_fn_0x353d7c(r5, @"remainingSeconds", @"detail");
    goto label_0x35339c;

label_0x353398: ;
    if (!(((d8 - d0) > 15) & 1)) goto label_0x3533b4;
    if ((((d8 - d0) > 15) & 1)) goto label_0x353714;

label_0x3533c4: ;
    r10 = [NSMutableSet new];
    r11 = [seedFromCandidates countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0x100) count:16];
    if (!r11) goto label_0x353480;
    if (@selector(iconOnlyMode) == @selector(iconOnlyMode)) goto label_0x353414;
    r12 = DY_SDK_CALL(objc_enumerationMutation, seedFromCandidates, &local_0xd0, (v29 - 0x100));

label_0x353414: ;
    r13 = [v8[0] objectForKey:@"activityID"];
    r14 = [NSString stringWithFormat:@"%@:%@:%@"];
    r15 = [(id)r10 addObject:r14];
    if ((0 + 1) < r11) goto label_0x353408;
    r16 = [seedFromCandidates countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0x100) count:16];
    if (r16) goto label_0x353404;
    r17 = [(id)r10 copy];
    *(self + 0x78) = r17;
    r18 = [seedFromCandidates countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (!r18) goto label_0x353624;

label_0x3534cc: ;

label_0x3534d0: ;
    if ((*v8) == (*v9)) goto label_0x3534e0;
    r19 = DY_SDK_CALL(objc_enumerationMutation, seedFromCandidates);

label_0x3534e0: ;
    r20 = [v8[0] objectForKey:@"activityID"];
    r21 = [NSString stringWithFormat:@"%@:%@:%@"];
    if (!self[0x70]) goto label_0x353558;
    r22 = [self[0x70] objectForKey:@"key"];
    r23 = [(id)r22 isEqual:r21];
    if ((r23 & 1)) goto label_0x35360c;

label_0x353558: ;
    r24 = [self[0x8] objectForKey:r21];
    if (!r24) goto label_0x353584;
    r25 = hook_or_fn_0x353d7c(r24, @"schedulerDue", r21);
    goto label_0x353588;

label_0x353584: ;

label_0x353588: ;
    r26 = [(id)r24 objectForKey:@"status"];
    r27 = [@[@"joined", @"expired"] containsObject:((r26 == 0) ? @"" : r26)];
    if (d9 <= d11) goto label_0x3535e0;
    if ((0 + 1) < r18) goto label_0x3534d0;
    r28 = [seedFromCandidates countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (r28) goto label_0x3534cc;
    goto label_0x353630;
    goto label_0x353710;

label_0x353624: ;
    if (inf ls d8) goto label_0x3536f8;
    r29 = [seedFromCandidates countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r29) goto label_0x3536d4;

label_0x353664: ;
    if ((*v8) == (*0x7ff0000000000000)) goto label_0x353674;
    r30 = DY_SDK_CALL(objc_enumerationMutation, seedFromCandidates);

label_0x353674: ;
    r31 = [v8[0] objectForKey:@"activityID"];
    r32 = [self[0x68] objectForKey:@"activityID"];
    r33 = [(id)r31 isEqual:r32];
    if ((r33 & 1)) goto label_0x353700;
    if ((0 + 1) < r29) goto label_0x353668;
    r34 = [seedFromCandidates countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r34) goto label_0x353664;
    if (0) goto label_0x353710;
    r35 = seedFromCandidates.firstObject;
    goto label_0x353710;

label_0x3536f8: ;
    goto label_0x353710;
    if ((*stack_chk_guard) != v8) goto label_0x353738;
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
    r1 = [self nextCurrentCommandAtTime:nextCommandAtTime];
    r2 = [self record];
    r3 = [NSNumber numberWithDouble:self[0xa0]];
    r4 = [(id)r2 setObject:r3 forKey:@"schedulerDue"];
    if (self[0x70]) goto label_0x353938;
    r5 = [self[0x8] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r5) goto label_0x353930;

label_0x3537f4: ;
    if ((*v8) == (*self[0x70])) goto label_0x353808;
    r6 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);

label_0x353808: ;
    r7 = [NSString stringWithFormat:@"%@:%@:"];
    r8 = [v8[0] hasPrefix:r7];
    if (!r8) goto label_0x353914;
    r9 = [v8[0] isEqual:self[0x28]];
    if ((r9 & 1)) goto label_0x353914;
    r10 = [self[0x78] containsObject:v8[0]];
    if (!r10) goto label_0x353914;
    r11 = [self[0x8] objectForKey:v8[0]];
    r12 = [(id)r11 objectForKey:@"status"];
    r13 = [@[@"joined", @"expired"] containsObject:((r12 == 0) ? @"" : r12)];
    if ((r13 & 1)) goto label_0x353914;
    r14 = [self[0x8] objectForKey:v8[0]];
    r15 = hook_or_fn_0x353d7c(r14, @"schedulerDue", v8[0]);
    if (@"" > 9218868437227405311) goto label_0x353914;
    if (self[0xa0] <= 0.0) goto label_0x353914;
    *(self + 0xa0) = self[0xa0];
    if ((0 + 1) < r5) goto label_0x3537fc;
    r16 = [self[0x8] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r16) goto label_0x3537f4;
    if ((*stack_chk_guard) != @"") goto label_0x35394c;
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
    r1 = [self record];
    r2 = [self planAtTime:v2];
    r3 = [NSMutableDictionary dictionaryWithDictionary:((r2 == 0) ? NSDictionary0__struct : r2)];
    if (self[0x80] != 1) goto label_0x3539dc;
    r4 = [(id)r1 objectForKey:@"status"];
    goto label_0x3539e4;

label_0x3539dc: ;

label_0x3539e4: ;
    r5 = [(id)r3 setObject:v2 forKey:@"status"];
    if (!self[0x80]) goto label_0x3539f8;

label_0x3539f8: ;
    if (self[0x80] != 1) goto label_0x353a30;
    r6 = [(id)r1 objectForKey:@"statusText"];
    goto label_0x353a38;

label_0x353a30: ;

label_0x353a38: ;
    r7 = [(id)r3 setObject:v2 forKey:@"statusText"];
    if (!self[0x80]) goto label_0x353a4c;
    r8 = [(id)r1 objectForKey:@"detail"];
    if (!r8) goto label_0x353a88;
    r9 = [(id)r1 objectForKey:@"detail"];
    r10 = [(id)r3 setObject:r9 forKey:@"detail"];

label_0x353a88: ;
    r11 = [(id)r3 setObject:((self[0x20] == 0) ? @"" : self[0x20]) forKey:@"roomID"];
    r12 = [(id)r3 setObject:((self[0x18] == 0) ? @"" : self[0x18]) forKey:@"accountID"];
    if (self[0x80] != 1) goto label_0x353b20;
    r13 = hook_or_fn_0x353d30(r2, @"watchStarted", ((self[0x18] == 0) ? @"" : self[0x18]), @"accountID");
    if (!r13) goto label_0x353b20;
    r14 = [(id)r1 objectForKey:@"attempts"];
    r15 = [(id)r14 objectForKey:@"watchHandoff"];
    r16 = [(id)r15 isEqual:@"failed"];
    if ((r16 & 1)) goto label_0x353b18;
    r17 = hook_or_fn_0x353d30(r1, @"needsRead", @"failed", @"accountID");
    if (!(r17 & 1)) goto label_0x353c9c;
    r18 = [(id)r3 setObject:kCFBooleanFalse forKey:@"watchAdmitted"];
    r19 = [(id)r1 objectForKey:@"status"];
    r20 = [(id)r19 isEqual:@"skipped"];
    if (!r20) goto label_0x353b8c;
    r21 = hook_or_fn_0x353d30(r2, @"watchAdmitted", @"skipped", @"watchAdmitted");
    if (!r21) goto label_0x353b90;
    r22 = [(id)r1 objectForKey:@"statusText"];
    r23 = [(id)r3 setObject:((r22 == 0) ? @"其他参与任务未完成，已跳过" : r22) forKey:@"reasonText"];
    r24 = [(id)r1 objectForKey:@"attempts"];
    r25 = [(id)r24 objectForKey:@"watchHandoff"];
    r26 = [(id)r25 isEqual:@"failed"];
    if (!r26) goto label_0x353c10;
    r27 = [(id)r2 objectForKey:@"action"];
    r28 = [(id)r27 isEqual:@"watch"];
    if (!r28) goto label_0x353c18;
    r29 = [(id)r3 setObject:@"waiting" forKey:@"status"];
    r30 = [(id)r3 setObject:@"官方观看计时接续未确认，请从直播间福袋入口查看任务" forKey:@"statusText"];
    goto label_0x353c18;
    r31 = hook_or_fn_0x353d30(r1, @"needsRead", @"官方观看计时接续未确认，请从直播间福袋入口查看任务", @"statusText");
    if (!r31) goto label_0x353c88;
    r32 = [(id)r3 setObject:kCFBooleanFalse forKey:@"hasParticipated"];
    if (self[0x80] != 1) goto label_0x353c88;
    r33 = [(id)r3 setObject:@"waiting" forKey:@"status"];
    r34 = [(id)r1 objectForKey:@"status"];
    r35 = [(id)r34 isEqual:@"waiting"];
    if ((r35 & 1)) goto label_0x353c88;
    r36 = [(id)r3 setObject:@"正在重新确认本轮条件与参与状态" forKey:@"statusText"];
    return r3;
    r37 = [(id)r1 objectForKey:@"status"];
    r38 = [(id)r37 isEqual:@"skipped"];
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

// [0x353cec..0x353d30]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
