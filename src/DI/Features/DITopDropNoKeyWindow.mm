// ============================================================================
//  DITopDropNoKeyWindow.mm
//  Subsystem : DI / Features
//  Hierarchy : DITopDropNoKeyWindow : UIWindow
//  Layout    : Binary Class @ 0x888c70 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 49 helper/hook funcs
//  Pref Keys : DYInsCleanHideBottomTabBar
//  Class Refs: AFDFastSpeedView, DIInsLiquidGlassTabBarView, NSArray, NSDictionary, NSHashTable, NSMutableArray, NSNull, NSNumber (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x467840..0x467b3c] // Refs: NSArray, NSNull, UIView
DYVal hook_or_fn_0x467840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x110, local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x463fbc(arg0, @"backgroundView", arg2, v30);
    if (r1) goto label_0x4678ac;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4678ac: ;
    r3 = hook_or_fn_0x463fbc(arg0, @"awe_blurView");
    if (r3) goto label_0x4678e8;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4678e8: ;
    r5 = hook_or_fn_0x463fbc(arg0, @"separatorLine");
    if (r5) goto label_0x467920;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x467920: ;
    r7 = hook_or_fn_0x463fbc(arg0, @"skinContainerView");
    if (r7) goto label_0x46795c;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x46795c: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 4);
    if (r7) goto label_0x467988;
    if (r5) goto label_0x467994;
    if (r3) goto label_0x4679a0;
    if (r1) goto label_0x4679ac;
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r10) goto label_0x467a3c;

label_0x4679d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4679e0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4679e0: ;
    r12 = DYMsg(objc_getClass("UIView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x467a24;
    r14 = DYMsg(v8[0], @selector(layer));
    r15 = DYMsg(r14, @selector(opacity));
    if (d0 == d8) goto label_0x467a20;
    r16 = DYMsg(r14, @selector(setOpacity:), v2);
    if ((0 + 1) < r10) goto label_0x4679d4;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r17) goto label_0x4679d0;
    r18 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r18) goto label_0x467b14;

label_0x467a60: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x467a70;
    r19 = DYCallSDK(objc_enumerationMutation, arg1);
    r20 = DYMsg(objc_getClass("UIView"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r20);
    if (!(r21 & 1)) goto label_0x467b00;
    r22 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r23 = DYMsg(r22, @selector(opacity));
    if (d10 == d8) goto label_0x467ac8;
    r24 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r25 = DYMsg(r24, @selector(setOpacity:), v2);

label_0x467ac8: ;
    r26 = hook_or_fn_0x02d268((*DYVal(v8))[0]);
    if (d0 == d9) goto label_0x467ae4;
    r27 = hook_or_fn_0x02d0ac((*DYVal(v8))[0]);
    r28 = DYMsg((*DYVal(v8))[0], @selector(isUserInteractionEnabled));
    if (arg2 == r28) goto label_0x467afc;
    r29 = DYMsg((*DYVal(v8))[0], @selector(setUserInteractionEnabled:), arg2);
    if ((0 + 1) < r18) goto label_0x467a64;
    r30 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r30) goto label_0x467a60;
    if (stack_chk_guard != v8) goto label_0x467b38;
    return arg0;

label_0x467b38: ;

label_0x467988: ;
label_0x467994: ;
label_0x4679a0: ;
label_0x4679ac: ;
label_0x4679d4: ;
label_0x467a20: ;
label_0x467a24: ;
label_0x467a3c: ;
label_0x467a64: ;
label_0x467a70: ;
label_0x467ae4: ;
label_0x467afc: ;
label_0x467b00: ;
label_0x467b14: ;
    return (DYVal)DYVal();
}

// [0x467b3c..0x467bdc] // Refs: NSHashTable
DYVal hook_or_fn_0x467b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x467bd0;
    if (g_data_0x890578) goto label_0x467b84;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x890578 = r1;
    r2 = DYMsg(g_data_0x890578, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x45b3a4(r2, arg1, arg0, arg3);
    if (!(r3 & 1)) goto label_0x467b98;
    goto label_0x467ba0;

label_0x467b98: ;
    r4 = hook_or_fn_0x45a55c();
    r5 = hook_or_fn_0x02d268(arg0);
    if (d0 == d8) goto label_0x467bc4;
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = hook_or_fn_0x02d0ac(arg0);

label_0x467bc4: ;
    r8 = DYMsg(arg0, @selector(setUserInteractionEnabled:), v2);

label_0x467bd0: ;
    return arg0;

label_0x467b84: ;
label_0x467ba0: ;
    return (DYVal)DYVal();
}

// [0x467bdc..0x467cac]
DYVal hook_or_fn_0x467bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    if ((g_data_0x88bf17 & 1)) goto label_0x467c18;
    r1 = DYMsg(g_data_0x8905d8, @selector(superview));
    if (!r1) goto label_0x467ca0;

label_0x467c18: ;
    g_data_0x88bf17 = 0;
    (*DYVal(0x8905e8)) = /* weak */ 0;
    (*DYVal(0x8905f0)) = /* weak */ 0;
    r2 = DYMsg(g_data_0x8905d8, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x8905d8, @selector(removeFromSuperview));
    if (!arg0) goto label_0x467c68;
    r4 = DYMsg(arg0, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(count));
    if (r5 > 1) goto label_0x467ca0;

label_0x467c68: ;
    r6 = hook_or_fn_0x45b3a4();
    if (!r6) goto label_0x467ca0;
    r7 = hook_or_fn_0x468874((*DYVal(0x890580)));
    if (!r7) goto label_0x467c98;
    if (!g_data_0x8905d0) goto label_0x467c90;
    r8 = DYMsg(g_data_0x8905d0, @selector(setHidden:), 0);

label_0x467c90: ;
    r9 = hook_or_fn_0x468d68();
    goto label_0x467ca0;

label_0x467c98: ;
    if (!v0) goto label_0x467ca0;
    r10 = DYMsg(v0, @selector(setHidden:), 1);

label_0x467ca0: ;
    return arg0;
}

// [0x467cac..0x467ff0] // Refs: NSString
DYVal hook_or_fn_0x467cac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x20, local_0x60, local_0xa8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x467fd4;
    if ((g_data_0x88bf10 & 1)) goto label_0x467fd4;
    r2 = hook_or_fn_0x45c82c(r1, arg1, v30, arg3);
    if (!arg0) goto label_0x467cf4;
    goto label_0x467d40;
    if (!(*DYVal(0x8905c0))) goto label_0x467d0c;
    goto label_0x467d3c;
    if (!(*DYVal(0x890580))) goto label_0x467d34;
    r3 = hook_or_fn_0x468398((*DYVal(0x890580)), arg1, v30, arg3);
    goto label_0x467d38;

label_0x467d34: ;

label_0x467d40: ;
    r4 = DYMsg(g_data_0x8905b0, @selector(count));
    r5 = DYMsg(0, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"apply target=%ld allowSearch=%d slots=%lu ctrl=%@");
    r8 = hook_or_fn_0x3748f8(@"startup_tab", r7, @"apply target=%ld allowSearch=%d slots=%lu ctrl=%@");
    return ((0x467dd0 + (DYVal(0x5c23e6)[r2] << 2)))(r6, r7, @"apply target=%ld allowSearch=%d slots=%lu ctrl=%@");
    r9 = hook_or_fn_0x45c7b8(r6, r7, @"apply target=%ld allowSearch=%d slots=%lu ctrl=%@");
    if (!r9) goto label_0x467fbc;
    r10 = hook_or_fn_0x41a3d8(1, r7, @"apply target=%ld allowSearch=%d slots=%lu ctrl=%@");
    if (!g_data_0x8905d0) goto label_0x467fbc;
    r11 = DYMsg(g_data_0x8905d0, @selector(setSelectedIndex:animated:), 0, 0);
    goto label_0x467fbc;
    r12 = hook_or_fn_0x41a3d8(0, r7, 0, 0);
    r13 = DYMsg(g_data_0x8905b0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (!r13) goto label_0x467f7c;

label_0x467e10: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x467e20;
    r14 = DYCallSDK(objc_enumerationMutation, g_data_0x8905b0);

label_0x467e20: ;
    r15 = DYMsg(v8[0], @selector(kind));
    if (r15 != 4) goto label_0x467e4c;
    r16 = DYMsg(v8[0], @selector(douyinButton));
    if (r16) goto label_0x467f68;
    if ((0 + 1) < r13) goto label_0x467e14;
    r17 = DYMsg(g_data_0x8905b0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (r17) goto label_0x467e10;
    goto label_0x467f7c;
    r18 = hook_or_fn_0x41a3d8(0, &local_0x20, &local_0xa8);
    r19 = DYMsg(g_data_0x8905b0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xd8), 16);
    if (!r19) goto label_0x467fa4;

label_0x467e90: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x467ea0;
    r20 = DYCallSDK(objc_enumerationMutation, g_data_0x8905b0);

label_0x467ea0: ;
    r21 = DYMsg(v8[0], @selector(kind));
    if (r21 != 2) goto label_0x467ecc;
    r22 = DYMsg(v8[0], @selector(douyinButton));
    if (r22) goto label_0x467f8c;
    if ((0 + 1) < r19) goto label_0x467e94;
    r23 = DYMsg(g_data_0x8905b0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xd8), 16);
    if (r23) goto label_0x467e90;
    goto label_0x467fa4;
    r24 = hook_or_fn_0x41a3d8(0, &local_0x60, (v29 - 0xd8));
    if (!(*DYVal(0x8905a0))) goto label_0x467fbc;
    r25 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x468574, &local_0x60, (v29 - 0xd8));
    goto label_0x467fbc;
    r26 = DYCallSDK(CFAbsoluteTimeGetCurrent, r25, __global_block_0x468574, &local_0x60, (v29 - 0xd8));
    r27 = hook_or_fn_0x41a3d8(0, __global_block_0x468574, &local_0x60, (v29 - 0xd8));
    if (!0) goto label_0x467f18;
    r28 = DYMsg(0, @selector(selectedIndex));
    if (!r28) goto label_0x467fbc;
    if (!(*DYVal(0x890590))) goto label_0x467f54;
    r29 = hook_or_fn_0x463fbc((*DYVal(0x890590)), @"status", &local_0x60, (v29 - 0xd8));
    r30 = DYMsg(r29, @selector(longLongValue));
    if (r30 == 2) goto label_0x467fbc;
    goto label_0x467fb0;

label_0x467f68: ;
    r31 = DYMsg((*DYVal(0x890590)), @selector(douyinButton));
    goto label_0x467fb0;

label_0x467f8c: ;
    r32 = DYMsg(r29, @selector(douyinButton));
    r33 = hook_or_fn_0x468410(0, @"homepage_notification", r32);
    r34 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4684d4, r32);
    if (stack_chk_guard != v8) goto label_0x467fec;
    return arg0;

label_0x467fec: ;

label_0x467cf4: ;
label_0x467d0c: ;
label_0x467d38: ;
label_0x467d3c: ;
label_0x467e14: ;
label_0x467e4c: ;
label_0x467e94: ;
label_0x467ecc: ;
label_0x467f18: ;
label_0x467f54: ;
label_0x467f7c: ;
label_0x467fa4: ;
label_0x467fb0: ;
label_0x467fbc: ;
label_0x467fd4: ;
    return (DYVal)DYVal();
}

// [0x467ff0..0x468144] // Refs: UIView
DYVal hook_or_fn_0x467ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x45c7b8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x468020;
    r2 = hook_or_fn_0x41a3c0(r1, v30, arg2, arg3);
    if (!(r2 & 1)) goto label_0x468020;
    goto label_0x468128;
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x4680d0;

label_0x468038: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x468048;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x4680bc;
    r7 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r7 & 1)) goto label_0x4680b8;
    r8 = DYMsg((*DYVal(v8))[0], @selector(superview));
    if (!r8) goto label_0x4680b8;
    r9 = hook_or_fn_0x463fbc((*DYVal(v8))[0], @"type");
    r10 = DYMsg(r9, @selector(longLongValue));
    if (r10 == 2) goto label_0x4680b8;
    r11 = hook_or_fn_0x463fbc((*DYVal(v8))[0], @"status");
    r12 = DYMsg(r11, @selector(longLongValue));
    if (r12 == 2) goto label_0x4680d8;
    if ((0 + 1) < r3) goto label_0x46803c;
    r13 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x468038;

label_0x4680d0: ;
    goto label_0x468124;

label_0x4680d8: ;
    r14 = hook_or_fn_0x01693c((*DYVal(v8))[0]);
    r15 = DYMsg(((r14 == 0) ? DYVal(@"" ) : DYVal(r14)), @selector(isEqualToString:), @"homepage_home");
    if (!(r15 & 1)) goto label_0x468110;
    goto label_0x46811c;
    r16 = DYMsg(((r14 == 0) ? DYVal(@"" ) : DYVal(r14)), @selector(isEqualToString:), @"homepage_familiar");
    if (stack_chk_guard != @"") goto label_0x468140;
    return r16;

label_0x468140: ;

label_0x468020: ;
label_0x46803c: ;
label_0x468048: ;
label_0x4680b8: ;
label_0x4680bc: ;
label_0x468110: ;
label_0x46811c: ;
label_0x468124: ;
label_0x468128: ;
    return (DYVal)DYVal();
}

// [0x468144..0x468280] // Refs: UIView
DYVal hook_or_fn_0x468144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x468208;

label_0x468170: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x468180;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r3);
    if (!(r4 & 1)) goto label_0x4681f4;
    r5 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r5 & 1)) goto label_0x4681f0;
    r6 = DYMsg((*DYVal(v8))[0], @selector(superview));
    if (!r6) goto label_0x4681f0;
    r7 = hook_or_fn_0x463fbc((*DYVal(v8))[0], @"type");
    r8 = DYMsg(r7, @selector(longLongValue));
    if (r8 == 2) goto label_0x4681f0;
    r9 = hook_or_fn_0x463fbc((*DYVal(v8))[0], @"status");
    r10 = DYMsg(r9, @selector(longLongValue));
    if (r10 == 2) goto label_0x468210;
    if ((0 + 1) < r1) goto label_0x468174;
    r11 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x468170;

label_0x468208: ;
    goto label_0x468260;

label_0x468210: ;
    r12 = hook_or_fn_0x01693c((*DYVal(v8))[0]);
    r13 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(isEqualToString:), @"homepage_notification");
    if (!(r13 & 1)) goto label_0x468248;
    goto label_0x468258;

label_0x468248: ;
    r14 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(isEqualToString:), @"homepage_message");
    if (stack_chk_guard != v8) goto label_0x46827c;
    return r14;

label_0x46827c: ;

label_0x468174: ;
label_0x468180: ;
label_0x4681f0: ;
label_0x4681f4: ;
label_0x468258: ;
label_0x468260: ;
    return (DYVal)DYVal();
}

// [0x468280..0x468388]
DYVal hook_or_fn_0x468280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = hook_or_fn_0x45c7b8(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4682ec;
    r2 = hook_or_fn_0x41a3c0(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4682ec;
    r3 = DYMsg(g_data_0x8905b0, @selector(count));
    if (!r3) goto label_0x4682ec;
    r4 = DYMsg(g_data_0x8905b0, @selector(count));
    if (0 >= r4) goto label_0x468378;
    r5 = DYMsg(g_data_0x8905b0, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(kind));
    if (!r6) goto label_0x46837c;
    goto label_0x4682b4;

label_0x4682ec: ;
    r7 = DYMsg(g_data_0x8905b0, @selector(count));
    if (0 >= r7) goto label_0x468378;
    r8 = DYMsg(g_data_0x8905b0, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(douyinButton));
    if (!r9) goto label_0x46836c;
    r10 = DYMsg(r8, @selector(douyinButton));
    r11 = hook_or_fn_0x463fbc(r10, @"status", 0);
    r12 = DYMsg(r11, @selector(longLongValue));
    if (r12 == 2) goto label_0x46837c;
    goto label_0x468370;

label_0x468370: ;
    goto label_0x4682f8;

label_0x468378: ;

label_0x46837c: ;
    return 0;

label_0x4682b4: ;
label_0x4682f8: ;
label_0x46836c: ;
    return (DYVal)DYVal();
}

// [0x468388..0x468398] // GlobalBlock struct @ 0x74dff0
DYVal __global_block_invoke_0x468388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    return hook_or_fn_0x467cac(0, 0, v30, arg3);
}

// [0x468398..0x468410] // Refs: UITabBarController
DYVal hook_or_fn_0x468398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(nextResponder));
    if (!r1) goto label_0x4683fc;

label_0x4683c8: ;
    r2 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x4683f8;
    r4 = DYMsg(r1, @selector(nextResponder));
    if (!r4) goto label_0x4683fc;
    goto label_0x4683c8;
    return r4;

label_0x4683f8: ;
label_0x4683fc: ;
    return (DYVal)DYVal();
}

// [0x468410..0x4684d4]
DYVal hook_or_fn_0x468410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg2) goto label_0x468458;
    r1 = hook_or_fn_0x463fbc(arg2, @"status", arg2, arg3);
    r2 = DYMsg(r1, @selector(longLongValue));
    if (r2 == 2) goto label_0x4684bc;

label_0x468458: ;
    if (!arg0) goto label_0x46849c;
    r3 = DYMsg(arg1, @selector(length));
    if (!r3) goto label_0x46849c;
    r4 = DYCallSDK(NSSelectorFromString, @"landingTabWithTabId:model:completionBlock:exitBlock:");
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, r4);
    if (!(r5 & 1)) goto label_0x46849c;
    r6 = DYMsg(arg0, r4, arg1);
    goto label_0x4684bc;
    if (r4 != 1) goto label_0x4684d0;
    r7 = DYCallSDK(objc_begin_catch, r6, r4, arg1, 0);
    r8 = DYCallSDK(objc_end_catch, r7, r4, arg1, 0);
    if (!arg2) goto label_0x4684bc;
    if (!(*DYVal(0x890580))) goto label_0x4684bc;
    r9 = hook_or_fn_0x468578((*DYVal(0x890580)), arg2, arg1, 0);
    return arg0;

label_0x4684d0: ;
    r10 = __Unwind_Resume();

label_0x46849c: ;
label_0x4684bc: ;
    return (DYVal)DYVal();
}

// [0x4684d4..0x4684d8] // GlobalBlock struct @ 0x74e0b0
DYVal __global_block_invoke_0x4684d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
}

// [0x4684d8..0x468574]
DYVal hook_or_fn_0x4684d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!(*DYVal(0x890580))) goto label_0x46850c;
    r1 = hook_or_fn_0x4668fc((*DYVal(0x890580)), arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x890578, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x46855c;

label_0x468530: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x468540;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x467b3c((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x468534;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x468530;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x468570;
    return r2;

label_0x468570: ;

label_0x46850c: ;
label_0x468534: ;
label_0x468540: ;
label_0x46855c: ;
    return (DYVal)DYVal();
}

// [0x468574..0x468578] // GlobalBlock struct @ 0x74e090
DYVal __global_block_invoke_0x468574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3e55fc(arg0, arg1, arg2, arg3);
}

// [0x468578..0x4685fc]
DYVal hook_or_fn_0x468578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x4685f0;
    if (!arg1) goto label_0x4685f0;
    r1 = hook_or_fn_0x468398(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4685ec;
    r2 = DYCallSDK(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4685ec;
    r4 = hook_or_fn_0x463fbc(arg1, @"singleTapGes", arg2, arg3);
    r5 = DYMsg(r1, r2, arg1);

label_0x4685f0: ;
    return arg1;

label_0x4685ec: ;
    return (DYVal)DYVal();
}

// [0x4685fc..0x46880c] // GlobalBlock struct @ 0x74dfd0
DYVal __global_block_invoke_0x4685fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v0, w8;
    if (((arg1 >> 63) & 1)) goto label_0x4686a8;
    r1 = DYMsg(g_data_0x8905b0, @selector(count));
    if (arg1 >= r1) goto label_0x4686a8;
    g_data_0x88bf10 = 1;
    r2 = DYMsg(g_data_0x8905b0, @selector(objectAtIndexedSubscript:), arg1);
    r3 = hook_or_fn_0x463bd4(0, arg1, arg1, arg3);
    r4 = hook_or_fn_0x3e642c(0, arg1, arg1, arg3);
    r5 = hook_or_fn_0x45c7b8(r4, arg1, arg1, arg3);
    if (!r5) goto label_0x468680;
    r6 = DYMsg(r2, @selector(kind));
    if (r6) goto label_0x468680;
    r7 = DYMsg(r2, @selector(douyinButton));
    if (!r7) goto label_0x468734;
    r8 = DYMsg(r2, @selector(kind));
    if (r8 != 3) goto label_0x4686b0;
    r9 = hook_or_fn_0x41a3d8(0, arg1, arg1, arg3);
    r10 = hook_or_fn_0x3e55fc(r9, arg1, arg1, arg3);

label_0x4686a0: ;
    r11 = DYCallSDK(dispatch_async);
    goto label_0x4687ec;

label_0x4686a8: ;
    return v0;

label_0x4686b0: ;
    r12 = hook_or_fn_0x41a3c0();
    r13 = hook_or_fn_0x41a3d8(0);
    if (!(*DYVal(0x890580))) goto label_0x4687e8;
    r14 = DYMsg(r2, @selector(douyinButton));
    if (!r14) goto label_0x4687e8;
    r15 = DYMsg(r2, @selector(douyinButton));
    if (r15 == (*DYVal(0x890590))) goto label_0x468744;
    r16 = DYMsg(r2, @selector(douyinButton));
    r17 = hook_or_fn_0x01693c(r16);
    r18 = DYMsg(r17, @selector(isEqualToString:), @"homepage_home");
    goto label_0x468748;

label_0x468734: ;
    r19 = hook_or_fn_0x41a3c0();
    if (!r19) goto label_0x4687f8;
    r20 = hook_or_fn_0x41a7e4(r19);
    goto label_0x4687fc;

label_0x468744: ;
    r21 = DYMsg(r2, @selector(douyinButton));
    r22 = hook_or_fn_0x463fbc(r21, @"status");
    r23 = DYMsg(r22, @selector(longLongValue));
    if (w8 == 1) goto label_0x4687c0;
    if (!1) goto label_0x468798;
    r24 = DYCallSDK(CFAbsoluteTimeGetCurrent, r21, @"status");

label_0x468798: ;
    r25 = DYMsg(r2, @selector(douyinButton));
    r26 = hook_or_fn_0x468578((*DYVal(0x890580)), r25);
    goto label_0x4687e4;

label_0x4687c0: ;
    r27 = DYCallSDK(CFAbsoluteTimeGetCurrent);
    r28 = hook_or_fn_0x3748f8(@"tab_reels", @"switched Ins Home -> Reels without re-tapping homepage_home");
    r29 = hook_or_fn_0x41a248(r28, @"switched Ins Home -> Reels without re-tapping homepage_home");
    r30 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x468820);

label_0x4687ec: ;
    return r2;
    r31 = hook_or_fn_0x41a3d8(1);
    goto label_0x4686a0;

label_0x468680: ;
label_0x468748: ;
label_0x4687e4: ;
label_0x4687e8: ;
label_0x4687f8: ;
label_0x4687fc: ;
    return (DYVal)DYVal();
}

// [0x46880c..0x468820] // GlobalBlock struct @ 0x74e070
DYVal __global_block_invoke_0x46880c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4684d8(r1, arg1, arg2, arg3);
}

// [0x468820..0x468838] // GlobalBlock struct @ 0x74e050
DYVal __global_block_invoke_0x468820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3e642c(0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3e3b2c(r1, arg1, arg2, arg3);
    return hook_or_fn_0x4684d8(r2, arg1, arg2, arg3);
}

// [0x468838..0x468870] // GlobalBlock struct @ 0x74e030
DYVal __global_block_invoke_0x468838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x8905d0) goto label_0x468868;
    r1 = hook_or_fn_0x468280(arg0, arg1, arg2, arg3);
    return DYMsg(g_data_0x8905d0, @selector(setSelectedIndex:animated:), r1, 1);

label_0x468868: ;
    return v0;
}

// [0x468870..0x468874] // GlobalBlock struct @ 0x74e010
DYVal __global_block_invoke_0x468870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4684d8(arg0, arg1, arg2, arg3);
}

// [0x468874..0x468d68] // Keys: DYInsCleanHideBottomTabBar | Refs: AFDFastSpeedView, NSUserDefaults, UIApplication, UINavigationController
DYVal hook_or_fn_0x468874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x170, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x45b3a4(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x468d48;
    if ((g_data_0x88bf17 & 1)) goto label_0x468d48;
    if ((g_data_0x88bf11 & 1)) goto label_0x468d48;
    if (g_data_0x8905c8 > 0) goto label_0x468d48;
    if (g_data_0x88bec7 != 1) goto label_0x468920;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(objectForKey:), @"DYInsCleanHideBottomTabBar");
    if (!r3) goto label_0x468b30;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), @"DYInsCleanHideBottomTabBar");
    if ((r5 & 1)) goto label_0x468b48;

label_0x468920: ;
    r6 = hook_or_fn_0x4691d8();
    if ((r6 & 1)) goto label_0x468b48;
    if (!DYCallSDK(NSClassFromString, @"AFDFastSpeedView")) goto label_0x468b08;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(connectedScenes));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (!r9) goto label_0x468b04;

label_0x468994: ;

label_0x46899c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4689ac;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x4689ac: ;
    r11 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11);
    if (!(r12 & 1)) goto label_0x468aec;
    r13 = DYMsg(v8[0], @selector(windows));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (!r14) goto label_0x468ae4;

label_0x4689f8: ;

label_0x4689fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x468a0c;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x468a0c: ;
    r16 = DYMsg(v8[0], @selector(isHidden));
    if ((r16 & 1)) goto label_0x468ac0;
    r17 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x468ac0;
    r18 = DYMsg(v8[0], @selector(subviews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (!r19) goto label_0x468ab4;

label_0x468a54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x468a64;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x468a64: ;
    r21 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AFDFastSpeedView"));
    if (!(r21 & 1)) goto label_0x468a9c;
    r22 = DYMsg(v8[0], @selector(isHidden));
    if ((r22 & 1)) goto label_0x468a9c;
    r23 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x468a9c;
    r24 = DYMsg(v8[0], @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24, DYCallSDK(NSClassFromString, @"AFDFastSpeedView"));
    if (d0 > d9) goto label_0x468b38;
    if ((0 + 1) < r19) goto label_0x468a58;
    r26 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (r26) goto label_0x468a54;
    if ((0 + 1) < r14) goto label_0x4689fc;
    r27 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (r27) goto label_0x4689f8;
    if ((0 + 1) < r9) goto label_0x46899c;
    r28 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (r28) goto label_0x468994;
    if (!arg0) goto label_0x468b50;
    if ((*DYVal(0x8905c0))) goto label_0x468b50;
    r29 = hook_or_fn_0x468398(arg0, DYCallSDK(NSClassFromString, @"AFDFastSpeedView"), &local_0xb0, (v29 - 0xf0));
    goto label_0x468b58;

label_0x468b30: ;
    goto label_0x468b44;

label_0x468b44: ;

label_0x468b48: ;
    goto label_0x468d48;
    if (!(*DYVal(0x8905c0))) goto label_0x468bbc;
    r30 = DYMsg((*DYVal(0x8905c0)), @selector(navigationController));
    if (r30) goto label_0x468bcc;
    r31 = DYMsg((*DYVal(0x8905c0)), @selector(parentViewController));
    r32 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r31, r32);
    if (!(r33 & 1)) goto label_0x468bc8;
    r34 = DYMsg((*DYVal(0x8905c0)), @selector(parentViewController));
    goto label_0x468bcc;

label_0x468bbc: ;
    r35 = hook_or_fn_0x41a3c0();
    goto label_0x468d44;

label_0x468bc8: ;

label_0x468bcc: ;
    r36 = DYMsg((*DYVal(0x8905c0)), @selector(presentedViewController));
    if (!r36) goto label_0x468be8;
    goto label_0x468c00;

label_0x468be8: ;
    r37 = DYMsg(0, @selector(presentedViewController));
    if (!r37) goto label_0x468c0c;

label_0x468c00: ;
    r38 = DYMsg(r37, @selector(isBeingDismissed));
    if (!(r38 & 1)) goto label_0x468ce8;

label_0x468c0c: ;
    if (!0) goto label_0x468c48;
    r39 = DYMsg(0, @selector(transitionCoordinator));
    if (r39) goto label_0x468d00;
    r40 = DYMsg(0, @selector(viewControllers));
    r41 = DYMsg(r40, @selector(count));
    if (r41 > 1) goto label_0x468d00;

label_0x468c48: ;
    r42 = DYMsg((*DYVal(0x8905c0)), @selector(selectedViewController));
    r43 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x468d08;
    r45 = DYMsg((*DYVal(0x8905c0)), @selector(selectedViewController));
    if (!r45) goto label_0x468d0c;
    r46 = DYMsg(r45, @selector(transitionCoordinator));
    if (r46) goto label_0x468d34;
    r47 = DYMsg(r45, @selector(viewControllers));
    r48 = DYMsg(r47, @selector(count));
    if (r48 > 1) goto label_0x468d34;
    r49 = DYMsg(r45, @selector(topViewController));
    r50 = hook_or_fn_0x469250(r49, 0);
    if ((r50 & 1)) goto label_0x468d34;

label_0x468ce0: ;
    goto label_0x468d38;

label_0x468ce8: ;
    r51 = DYMsg(r37, @selector(modalPresentationStyle));
    if ((r51 + 2) == 3) goto label_0x468c0c;

label_0x468d00: ;
    goto label_0x468d3c;

label_0x468d0c: ;
    r52 = DYMsg((*DYVal(0x8905c0)), @selector(selectedViewController));
    r53 = hook_or_fn_0x469250(r52, 0);
    if (!(r53 & 1)) goto label_0x468ce0;

label_0x468d34: ;
    if (stack_chk_guard != v8) goto label_0x468d64;
    return 0;

label_0x468d64: ;

label_0x468a58: ;
label_0x468a9c: ;
label_0x468ab4: ;
label_0x468ac0: ;
label_0x468ae4: ;
label_0x468aec: ;
label_0x468b04: ;
label_0x468b08: ;
label_0x468b38: ;
label_0x468b50: ;
label_0x468b58: ;
label_0x468d08: ;
label_0x468d38: ;
label_0x468d3c: ;
label_0x468d44: ;
label_0x468d48: ;
    return (DYVal)DYVal();
}

// [0x468d68..0x468e0c] // Refs: NSThread
DYVal hook_or_fn_0x468d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x468df0;
    if ((g_data_0x88bf12 & 1)) goto label_0x468de8;
    r2 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r2) goto label_0x468de8;
    g_data_0x8905f8 = (g_data_0x8905f8 + 1);
    r3 = __global_block_invoke_0x468e0c((*DYVal(0x890580)), arg1, arg2, arg3);
    r4 = DYCallSDK(dispatch_time, 0, 0xaba9500, arg2, arg3);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x0, arg3);

label_0x468de8: ;
    return v0;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4691d4);

label_0x468df0: ;
    return (DYVal)DYVal();
}

// [0x468e0c..0x469188] // GlobalBlock struct @ 0x74df90
DYVal __global_block_invoke_0x468e0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x0;
    DYVal v30, w1;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if ((g_data_0x88bf12 & 1)) goto label_0x469118;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x469118;
    g_data_0x88bf12 = 1;
    if (!(*DYVal(0x8905c0))) goto label_0x468e64;
    goto label_0x468ea8;
    if (!(*DYVal(0x890580))) goto label_0x468e94;
    r2 = hook_or_fn_0x468398((*DYVal(0x890580)), arg1, arg2, arg3);
    goto label_0x468e9c;

label_0x468e94: ;
    if (!0) goto label_0x468f0c;

label_0x468ea8: ;
    r3 = DYCallSDK(NSSelectorFromString, @"setTabBarHidden:animated:");
    r4 = DYCallSDK(objc_opt_respondsToSelector, 0, r3);
    if (!(r4 & 1)) goto label_0x468ec8;
    r5 = DYMsg(0, r3, 0);

label_0x468ec8: ;
    r6 = DYCallSDK(NSSelectorFromString, @"updateTabBarHidden:withBusinessID:");
    r7 = DYCallSDK(objc_opt_respondsToSelector, 0, r6);
    if (!(r7 & 1)) goto label_0x468ee4;
    r8 = DYMsg(0, r6, 0);

label_0x468ee4: ;
    r9 = DYCallSDK(NSSelectorFromString, @"updateTabBarAlpha:withBusinessID:animateDuration:");
    r10 = DYCallSDK(objc_opt_respondsToSelector, 0, r9);
    if (!(r10 & 1)) goto label_0x468f0c;
    r11 = DYMsg(0, r9, 0);
    if (!(*DYVal(0x890580))) goto label_0x469078;
    r12 = DYMsg((*DYVal(0x890580)), @selector(superview));
    if (!r12) goto label_0x468f7c;
    r13 = DYMsg((*DYVal(0x890580)), @selector(window));
    if (r12 == r13) goto label_0x468f7c;
    r14 = DYMsg(r12, @selector(setHidden:), 0);
    r15 = DYMsg(r12, @selector(alpha));
    if (1 <= 0.99) goto label_0x468f7c;
    r16 = DYMsg(r12, @selector(setAlpha:), 1);
    r17 = DYMsg((*DYVal(0x890580)), @selector(setHidden:), 0);
    r18 = DYMsg((*DYVal(0x890580)), @selector(setAlpha:), 1);
    r19 = DYMsg((*DYVal(0x890580)), @selector(setTransform:), &local_0x0);
    r20 = DYMsg((*DYVal(0x890580)), @selector(window));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYCallSDK(CGRectGetHeight, r21, r9, &local_0x0, @(9007199261256542));
    r23 = DYMsg((*DYVal(0x890580)), @selector(frame));
    r24 = DYCallSDK(CGRectGetHeight, r23, r9, &local_0x0, @(9007199261256542));
    if (d8 <= 300) goto label_0x469054;
    r25 = DYMsg((*DYVal(0x890580)), @selector(frame));
    r26 = DYCallSDK(CGRectGetMinY, r25, r9, &local_0x0, @(9007199261256542));
    if (d10 < (d8 + -4)) goto label_0x469054;
    r27 = DYMsg((*DYVal(0x890580)), @selector(frame));
    r28 = DYMsg((*DYVal(0x890580)), @selector(setFrame:), CGRectMake(-4, 0.99, d2, d3));

label_0x469054: ;
    if (!r12) goto label_0x469074;
    if (g_data_0x8905c8 > 0) goto label_0x469074;
    r29 = DYMsg(r12, @selector(bringSubviewToFront:), (*DYVal(0x890580)));

label_0x469078: ;
    if (!g_data_0x8905d0) goto label_0x4690e4;
    r30 = DYMsg(g_data_0x8905d0, @selector(setHidden:), 0);
    r31 = DYMsg(g_data_0x8905d0, @selector(setAlpha:), 1);
    r32 = DYMsg(g_data_0x8905d0, @selector(setTransform:), &local_0x0);
    r33 = DYMsg(g_data_0x8905d0, @selector(superview));
    if (!r33) goto label_0x4690e4;
    if (g_data_0x8905c8 > 0) goto label_0x4690e4;
    r34 = DYMsg(g_data_0x8905d0, @selector(superview));
    r35 = DYMsg(r34, @selector(bringSubviewToFront:), g_data_0x8905d0);
    if (!(*DYVal(0x890580))) goto label_0x469110;
    if (g_data_0x8905c8 > 0) goto label_0x469110;
    r36 = hook_or_fn_0x4668fc((*DYVal(0x890580)), g_data_0x8905d0);
    g_data_0x88bf12 = 0;

label_0x469118: ;
    return v30;
    goto label_0x469168;
    goto label_0x469168;
    goto label_0x469144;
    goto label_0x469144;

label_0x469144: ;
    if (w1 != 2) goto label_0x469168;
    r37 = DYCallSDK(objc_begin_catch);
    r38 = DYCallSDK(objc_end_catch, r37);
    goto label_0x468f0c;
    goto label_0x469168;
    goto label_0x469168;

label_0x469168: ;
    r39 = DYCallSDK(objc_begin_catch);
    g_data_0x88bf12 = 0;
    r40 = DYCallSDK(objc_exception_rethrow, r39);
    r41 = DYCallSDK(objc_end_catch, r40);
    r42 = __Unwind_Resume(r40);
    r43 = hook_or_fn_0x53d99c(r42);

label_0x468e64: ;
label_0x468e9c: ;
label_0x468f0c: ;
label_0x468f7c: ;
label_0x469074: ;
label_0x4690e4: ;
label_0x469110: ;
    return (DYVal)DYVal();
}

// [0x469188..0x4691d4]
DYVal hook_or_fn_0x469188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (arg0[0x28] != g_data_0x8905f8) goto label_0x4691cc;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x4691cc;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4691cc: ;
    return v0;
}

// [0x4691d4..0x4691d8] // GlobalBlock struct @ 0x74df70
DYVal __global_block_invoke_0x4691d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x468d68(arg0, arg1, arg2, arg3);
}

// [0x4691d8..0x469250]
DYVal hook_or_fn_0x4691d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!(*DYVal(0x8905c0))) goto label_0x46923c;
    r1 = DYCallSDK(NSSelectorFromString, @"navigationTransitionFlag", arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"navigationPopTransitionFlag", arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x8905c0)), r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x469224;
    r4 = DYMsg((*DYVal(0x8905c0)), r1, arg2);
    if ((r4 & 1)) goto label_0x469234;
    r5 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x8905c0)), r2, arg2, arg3);
    if (!(r5 & 1)) goto label_0x46923c;
    r6 = DYMsg((*DYVal(0x8905c0)), r2, arg2);
    if (!(r6 & 1)) goto label_0x46923c;

label_0x469234: ;
    goto label_0x469240;

label_0x46923c: ;
    return 0;

label_0x469224: ;
label_0x469240: ;
    return (DYVal)DYVal();
}

// [0x469250..0x4693e0]
DYVal hook_or_fn_0x469250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x4693c4;
    if (arg1 > 4) goto label_0x4693c4;
    r1 = DYMsg(arg0, @selector(childViewControllers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x4693c0;

label_0x4692b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4692c0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = hook_or_fn_0x4693e0(r5);
    if (!r6) goto label_0x469360;
    r7 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r7) goto label_0x469360;
    r8 = DYMsg((*DYVal(v8))[0], @selector(view));
    r9 = DYMsg(r8, @selector(isHidden));
    if ((r9 & 1)) goto label_0x46935c;
    r10 = DYMsg((*DYVal(v8))[0], @selector(view));
    r11 = DYMsg(r10, @selector(alpha));
    if (d0 <= d8) goto label_0x469358;
    r12 = DYMsg((*DYVal(v8))[0], @selector(view));
    r13 = DYMsg(r12, @selector(window));
    if (r13) goto label_0x4693b4;
    goto label_0x469360;

label_0x469360: ;
    if (arg1 > 3) goto label_0x469394;
    r14 = DYMsg((*DYVal(v8))[0], @selector(childViewControllers));
    r15 = DYMsg(r14, @selector(count));
    if (!r15) goto label_0x469394;
    r16 = hook_or_fn_0x469250((*DYVal(v8))[0], (arg1 + 1));
    if ((r16 & 1)) goto label_0x4693b4;
    if ((0 + 1) < r2) goto label_0x4692b4;
    r17 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x4692b0;
    goto label_0x4693bc;

label_0x4693bc: ;
    if (stack_chk_guard != v8) goto label_0x4693dc;
    return 1;

label_0x4693dc: ;

label_0x4692b4: ;
label_0x4692c0: ;
label_0x469358: ;
label_0x46935c: ;
label_0x469394: ;
label_0x4693b4: ;
label_0x4693c0: ;
label_0x4693c4: ;
    return (DYVal)DYVal();
}

// [0x4693e0..0x4694f8]
DYVal hook_or_fn_0x4693e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x4694d0;
    r2 = DYMsg(arg0, @selector(containsString:), @"Comment");
    if ((r2 & 1)) goto label_0x4694c8;
    r3 = DYMsg(arg0, @selector(containsString:), @"Panel");
    if ((r3 & 1)) goto label_0x4694c8;
    r4 = DYMsg(arg0, @selector(containsString:), @"Sheet");
    if ((r4 & 1)) goto label_0x4694c8;
    r5 = DYMsg(arg0, @selector(containsString:), @"Share");
    if ((r5 & 1)) goto label_0x4694c8;
    r6 = DYMsg(arg0, @selector(containsString:), @"Drawer");
    if ((r6 & 1)) goto label_0x4694c8;
    r7 = DYMsg(arg0, @selector(containsString:), @"SideBar");
    if ((r7 & 1)) goto label_0x4694c8;
    r8 = DYMsg(arg0, @selector(containsString:), @"Popup");
    if ((r8 & 1)) goto label_0x4694c8;
    r9 = DYMsg(arg0, @selector(containsString:), @"PureMode");
    if ((r9 & 1)) goto label_0x4694c8;
    r10 = DYMsg(arg0, @selector(containsString:), @"Landscape");
    if ((r10 & 1)) goto label_0x4694c8;
    r11 = DYMsg(arg0, @selector(containsString:), @"Search");
    if ((r11 & 1)) goto label_0x4694c8;
    r12 = DYMsg(arg0, @selector(containsString:), @"LiveRoom");
    if ((r12 & 1)) goto label_0x4694c8;
    r13 = DYMsg(arg0, @selector(containsString:), @"Modal");
    if ((r13 & 1)) goto label_0x4694c8;
    r14 = DYMsg(arg0, @selector(containsString:), @"LongPress");
    if (!(r14 & 1)) goto label_0x4694e4;

label_0x4694c8: ;
    goto label_0x4694d4;

label_0x4694d0: ;
    return 0;

label_0x4694e4: ;
    r15 = DYMsg(arg0, @selector(containsString:), @"Detail");
    goto label_0x4694d4;

label_0x4694d4: ;
    return (DYVal)DYVal();
}

// [0x4694f8..0x46952c]
DYVal hook_or_fn_0x4694f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x8905d0) goto label_0x469524;
    r1 = DYMsg(g_data_0x8905d0, @selector(setHidden:), 1);
    return DYMsg(g_data_0x8905d0, @selector(setAlpha:), 0.0);

label_0x469524: ;
    return v0;
}

// [0x46952c..0x469860] // Refs: DIInsLiquidGlassTabBarView
DYVal hook_or_fn_0x46952c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v0, v2, v30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x45b3a4(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x4695d4;
    r2 = DYMsg(g_data_0x8905b0, @selector(count));
    if (r2 < 2) goto label_0x4695d4;
    if (!arg1) goto label_0x469570;
    goto label_0x469598;

label_0x469570: ;
    r3 = DYMsg(arg0, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(firstObject));
    if (!r4) goto label_0x4695d0;
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!r5) goto label_0x4695d0;
    r6 = DYMsg(r4, @selector(view));
    if (!r6) goto label_0x4695d0;
    if (g_data_0x8905c8 > 0) goto label_0x4695cc;
    r7 = hook_or_fn_0x469a1c(r4, 0);
    if (!r7) goto label_0x4695e8;
    r8 = hook_or_fn_0x467bdc(arg0, 0);
    return arg0;

label_0x4695e8: ;
    r9 = DYMsg(r4, @selector(view));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10);
    r12 = DYMsg(r9, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12);
    if (d8 > 80) goto label_0x469858;
    if (!(*DYVal(0x890580))) goto label_0x469654;
    r14 = DYMsg((*DYVal(0x890580)), @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14);
    if (200 <= 30) goto label_0x469654;
    r16 = DYMsg((*DYVal(0x890580)), @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16);
    goto label_0x46966c;

label_0x469654: ;
    r18 = DYMsg(r9, @selector(safeAreaInsets));
    if (!(*DYVal(0x890580))) goto label_0x469670;
    if (g_data_0x8905d8) goto label_0x4696c0;
    r19 = DYMsg(DYMsg(objc_getClass("DIInsLiquidGlassTabBarView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    g_data_0x8905d8 = r19;
    r20 = DYMsg(g_data_0x8905d8, @selector(setIsMirrorBar:), 1);
    r21 = DYMsg(g_data_0x8905d8, @selector(setUserInteractionEnabled:), 0);
    r22 = DYMsg(g_data_0x8905d8, @selector(setAutoresizingMask:), 10);

label_0x4696c0: ;
    r23 = DYMsg(v0, @selector(superview));
    if (r23 == r9) goto label_0x4696e4;
    r24 = DYMsg(r9, @selector(addSubview:), g_data_0x8905d8);
    goto label_0x469728;

label_0x4696e4: ;
    r25 = DYMsg(r9, @selector(subviews));
    r26 = DYMsg(r25, @selector(lastObject));
    if (r26 == g_data_0x8905d8) goto label_0x469728;
    r27 = DYMsg(r9, @selector(bringSubviewToFront:), g_data_0x8905d8);

label_0x469728: ;
    r28 = DYMsg(g_data_0x8905d8, @selector(layer));
    r29 = DYMsg(r28, @selector(setZPosition:), v2);
    r30 = DYMsg(g_data_0x8905d8, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r31 = DYMsg(g_data_0x8905d8, @selector(setHidden:), 0);
    r32 = DYMsg(g_data_0x8905d8, @selector(setAlpha:), 1);
    if (!g_data_0x8905e0) goto label_0x469780;
    r33 = DYMsg(g_data_0x8905e0, @selector(isEqualToString:), g_data_0x8905b8);
    if ((r33 & 1)) goto label_0x4697a0;

label_0x469780: ;
    r34 = DYMsg(g_data_0x8905d8, @selector(rebuildButtonsForSlots:), g_data_0x8905b0);
    r35 = DYMsg(g_data_0x8905b8, @selector(copy));
    g_data_0x8905e0 = r35;

label_0x4697a0: ;
    r36 = DYMsg(g_data_0x8905d8, @selector(applyStyleDark:immersive:), ((g_data_0x8907c8 != 2) ? g_data_0x88ad48 : (0 + 1)), g_data_0x88ad48);
    r37 = DYMsg(g_data_0x8905d8, @selector(setCompact:animated:), g_data_0x88bf13, 0);
    if (!r37) goto label_0x4697e0;
    r38 = DYMsg(r37, @selector(idleCollapsed));
    goto label_0x4697e4;

label_0x4697e0: ;

label_0x4697e4: ;
    r39 = DYMsg(r28, @selector(setIdleCollapsed:animated:), v2, 0);
    r40 = hook_or_fn_0x468280(r39, 0);
    r41 = DYMsg(g_data_0x8905d8, @selector(setSelectedIndex:animated:), r40, 0);
    r42 = DYMsg(g_data_0x8905d8, @selector(refreshBadges:), g_data_0x8905b0);
    r43 = DYMsg(g_data_0x8905d8, @selector(setNeedsLayout));
    r44 = DYMsg(g_data_0x8905d8, @selector(layoutIfNeeded));
    (*DYVal(0x8905e8)) = /* weak */ r9;
    if (!arg2) goto label_0x469834;
    (*DYVal(0x8905f0)) = /* weak */ arg2;

label_0x469834: ;
    g_data_0x88bf17 = 1;
    g_data_0x8907d0 = (g_data_0x8907d0 + 1);
    if (!g_data_0x8905d0) goto label_0x469858;
    r45 = DYMsg(g_data_0x8905d0, @selector(setHidden:), 1);
    goto label_0x4695d0;

label_0x469598: ;
label_0x4695cc: ;
label_0x4695d0: ;
label_0x4695d4: ;
label_0x46966c: ;
label_0x469670: ;
label_0x469858: ;
    return (DYVal)DYVal();
}

// [0x469860..0x469938]
DYVal hook_or_fn_0x469860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x38, local_0x8;
    DYVal v29;
    r1 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r1) goto label_0x4698e0;
    *(v29 - 0x28) = /* weak */ arg0;
    r2 = DYMsg(r1, @selector(animateAlongsideTransition:completion:), 0, &local_0x38);
    goto label_0x469914;
    *(v29 - 0x28) = /* weak */ arg0;
    r3 = DYCallSDK(dispatch_time, 0, 0x16a65700, 0, &local_0x38);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x8, &local_0x38);

label_0x469914: ;
    return arg0;
    r5 = __Unwind_Resume(arg0);

label_0x4698e0: ;
    return (DYVal)DYVal();
}

// [0x469938..0x469970]
DYVal hook_or_fn_0x469938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x8907d0 != arg0[0x28]) goto label_0x46996c;
    r1 = hook_or_fn_0x467bdc(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x46996c: ;
    return v0;
}

// [0x469970..0x469a1c]
DYVal hook_or_fn_0x469970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (g_data_0x8907d0 != arg0[0x28]) goto label_0x469994;
    return arg0;

label_0x469994: ;
    if (!*(v0 + 0x20)) goto label_0x4699cc;
    r1 = DYMsg(*(v0 + 0x20), @selector(transitionCoordinator));
    if (!r1) goto label_0x4699cc;
    r2 = hook_or_fn_0x469860(*(v0 + 0x20));
    goto label_0x469a10;

label_0x4699cc: ;
    if (!(*DYVal(0x8905f0))) goto label_0x4699f8;
    r3 = DYMsg((*DYVal(0x8905f0)), @selector(state));
    if (r3 == 1) goto label_0x469a00;
    r4 = DYMsg((*DYVal(0x8905f0)), @selector(state));
    if (r4 == 2) goto label_0x469a00;

label_0x4699f8: ;
    r5 = hook_or_fn_0x4691d8();
    if (!r5) goto label_0x469a08;
    r6 = hook_or_fn_0x469860(*(v0 + 0x20));
    goto label_0x469a0c;
    r7 = hook_or_fn_0x467bdc(*(v0 + 0x20));

label_0x469a10: ;
    return *(v0 + 0x20);

label_0x469a00: ;
label_0x469a08: ;
label_0x469a0c: ;
    return (DYVal)DYVal();
}

// [0x469a1c..0x469bb4]
DYVal hook_or_fn_0x469a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x469b98;
    if (arg1 > 4) goto label_0x469b98;
    r1 = DYMsg(arg0, @selector(childViewControllers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x469b94;

label_0x469a7c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x469a8c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = hook_or_fn_0x4693e0(r5);
    if (!r6) goto label_0x469b34;
    r7 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r7) goto label_0x469b34;
    r8 = DYMsg((*DYVal(v8))[0], @selector(view));
    r9 = DYMsg(r8, @selector(superview));
    if (!r9) goto label_0x469af8;
    r10 = DYMsg((*DYVal(v8))[0], @selector(view));
    r11 = DYMsg(r10, @selector(isHidden));
    if (!(r11 & 1)) goto label_0x469b00;
    goto label_0x469b34;

label_0x469b00: ;
    r12 = DYMsg((*DYVal(v8))[0], @selector(view));
    r13 = DYMsg(r12, @selector(alpha));
    if (d8 > d9) goto label_0x469b88;

label_0x469b34: ;
    if (arg1 > 3) goto label_0x469b68;
    r14 = DYMsg((*DYVal(v8))[0], @selector(childViewControllers));
    r15 = DYMsg(r14, @selector(count));
    if (!r15) goto label_0x469b68;
    r16 = hook_or_fn_0x469a1c((*DYVal(v8))[0], (arg1 + 1));
    if ((r16 & 1)) goto label_0x469b88;
    if ((0 + 1) < r2) goto label_0x469a80;
    r17 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x469a7c;
    goto label_0x469b90;

label_0x469b90: ;
    if (stack_chk_guard != v8) goto label_0x469bb0;
    return 1;

label_0x469bb0: ;

label_0x469a80: ;
label_0x469a8c: ;
label_0x469af8: ;
label_0x469b68: ;
label_0x469b88: ;
label_0x469b94: ;
label_0x469b98: ;
    return (DYVal)DYVal();
}

// [0x469bb4..0x469be0] // GlobalBlock struct @ 0x74e1a0
DYVal __global_block_invoke_0x469bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x469bd8;
    return hook_or_fn_0x468d68((*DYVal(0x890580)), arg1, arg2, arg3);

label_0x469bd8: ;
    return v0;
}

// [0x469be0..0x469c0c] // GlobalBlock struct @ 0x74e180
DYVal __global_block_invoke_0x469be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x469c04;
    return hook_or_fn_0x468d68((*DYVal(0x890580)), arg1, arg2, arg3);

label_0x469c04: ;
    return v0;
}

// [0x469c0c..0x469c38] // GlobalBlock struct @ 0x74e160
DYVal __global_block_invoke_0x469c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x468874((*DYVal(0x890580)), arg1, arg2, arg3);
    if (!r1) goto label_0x469c30;
    return hook_or_fn_0x468d68((*DYVal(0x890580)), arg1, arg2, arg3);

label_0x469c30: ;
    return v0;
}

// [0x469c38..0x469e5c] // Refs: NSString
DYVal hook_or_fn_0x469c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x469e28;
    r3 = DYMsg(arg0, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x469e30;
    r5 = DYMsg(r3, @selector(containsString:), @"comment");
    if ((r5 & 1)) goto label_0x469e20;
    r6 = DYMsg(r3, @selector(containsString:), @"pure");
    if ((r6 & 1)) goto label_0x469e20;
    r7 = DYMsg(r3, @selector(containsString:), @"clean");
    if ((r7 & 1)) goto label_0x469e20;
    r8 = DYMsg(r3, @selector(containsString:), @"clear");
    if ((r8 & 1)) goto label_0x469e20;
    r9 = DYMsg(r3, @selector(containsString:), @"side");
    if ((r9 & 1)) goto label_0x469e20;
    r10 = DYMsg(r3, @selector(containsString:), @"drawer");
    if ((r10 & 1)) goto label_0x469e20;
    r11 = DYMsg(r3, @selector(containsString:), @"landscape");
    if ((r11 & 1)) goto label_0x469e20;
    r12 = DYMsg(r3, @selector(containsString:), @"camera");
    if ((r12 & 1)) goto label_0x469e20;
    r13 = DYMsg(r3, @selector(containsString:), @"record");
    if ((r13 & 1)) goto label_0x469e20;
    r14 = DYMsg(r3, @selector(containsString:), @"profile");
    if ((r14 & 1)) goto label_0x469e20;
    r15 = DYMsg(r3, @selector(containsString:), @"slide");
    if ((r15 & 1)) goto label_0x469e20;
    r16 = DYMsg(r3, @selector(containsString:), @"share");
    if ((r16 & 1)) goto label_0x469e20;
    r17 = DYMsg(r3, @selector(containsString:), @"sheet");
    if ((r17 & 1)) goto label_0x469e20;
    r18 = DYMsg(r3, @selector(containsString:), @"panel");
    if ((r18 & 1)) goto label_0x469e20;
    r19 = DYMsg(r3, @selector(containsString:), @"popup");
    if ((r19 & 1)) goto label_0x469e20;
    r20 = DYMsg(r3, @selector(containsString:), @"input");
    if ((r20 & 1)) goto label_0x469e20;
    r21 = DYMsg(r3, @selector(containsString:), @"keyboard");
    if ((r21 & 1)) goto label_0x469e20;
    r22 = DYMsg(r3, @selector(containsString:), @"modal");
    if ((r22 & 1)) goto label_0x469e20;
    r23 = DYMsg(r3, @selector(containsString:), @"longpress");
    if ((r23 & 1)) goto label_0x469e20;
    r24 = DYMsg(r3, @selector(containsString:), @"more");
    if ((r24 & 1)) goto label_0x469e20;
    r25 = DYMsg(r3, @selector(containsString:), @"mask");
    if ((r25 & 1)) goto label_0x469e20;
    r26 = DYMsg(r3, @selector(containsString:), @"half");
    if ((r26 & 1)) goto label_0x469e20;
    r27 = DYMsg(r3, @selector(containsString:), @"detail");
    if ((r27 & 1)) goto label_0x469e20;
    r28 = DYMsg(r3, @selector(containsString:), @"search");
    if ((r28 & 1)) goto label_0x469e20;
    r29 = DYMsg(r3, @selector(containsString:), @"live");
    if ((r29 & 1)) goto label_0x469e20;
    r30 = DYMsg(r3, @selector(containsString:), @"speed");
    if ((r30 & 1)) goto label_0x469e20;
    r31 = DYMsg(r3, @selector(containsString:), @"fast");
    if (!(r31 & 1)) goto label_0x469e48;

label_0x469e20: ;
    goto label_0x469e34;

label_0x469e28: ;
    goto label_0x469e38;

label_0x469e30: ;
    return 0;

label_0x469e48: ;
    r32 = DYMsg(r3, @selector(containsString:), @"rate");
    goto label_0x469e34;

label_0x469e34: ;
label_0x469e38: ;
    return (DYVal)DYVal();
}

// [0x469e5c..0x469e60] // GlobalBlock struct @ 0x74e0f0
DYVal __global_block_invoke_0x469e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x468d68(arg0, arg1, arg2, arg3);
}

// [0x469e60..0x469e94]
DYVal hook_or_fn_0x469e60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x469e88;
    if ((g_data_0x88bf10 & 1)) goto label_0x469e88;
    r1 = hook_or_fn_0x467cac(*(arg0 + 0x20), 0, arg2, arg3);

label_0x469e88: ;
    return *(arg0 + 0x20);
}

// [0x469e94..0x469ec0]
DYVal hook_or_fn_0x469e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x469eb4;
    r1 = hook_or_fn_0x467cac(*(arg0 + 0x20), 0, arg2, arg3);

label_0x469eb4: ;
    return *(arg0 + 0x20);
}

// [0x469ec0..0x469ee0] // GlobalBlock struct @ 0x74e0d0
DYVal __global_block_invoke_0x469ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x45c7b8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x469ed8;
    return hook_or_fn_0x41a338(r1, arg1, arg2, arg3);

label_0x469ed8: ;
    return v0;
}

// [0x469ee0..0x46a294] // GlobalBlock struct @ 0x74dfb0 | Refs: NSDictionary, NSMutableArray, NSNumber, UIView
DYVal __global_block_invoke_0x469ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60, local_0xa8, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!(*DYVal(0x890580))) goto label_0x469f3c;
    r2 = hook_or_fn_0x463fbc((*DYVal(0x890580)), @"tabBarButtons", arg2, arg3);
    goto label_0x469f40;
    r3 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, (v29 - 0xe0), 16);
    if (!r3) goto label_0x46a084;

label_0x469f74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x469f84;
    r4 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x469f84: ;
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x46a06c;
    r7 = hook_or_fn_0x01693c(v8[0], r5);
    r8 = hook_or_fn_0x463fbc(v8[0], @"status");
    r9 = DYMsg(r8, @selector(longLongValue));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r9);
    r11 = DYMsg(v8[0], @selector(isHidden));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r11);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf8), &local_0xf0, 3);
    r14 = DYMsg(r1, @selector(addObject:), r13);
    if ((0 + 1) < r3) goto label_0x469f78;
    r15 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, (v29 - 0xe0), 16);
    if (r15) goto label_0x469f74;
    r16 = hook_or_fn_0x45c82c(NSArray0__struct, @"status", &local_0x20, (v29 - 0xe0));
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r16);
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), g_data_0x88bf14);
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), g_data_0x88bf15);
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), g_data_0x88bf10);
    r21 = hook_or_fn_0x41a3c0(r20, @"status", g_data_0x88bf10, (v29 - 0xe0));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r21);
    r23 = hook_or_fn_0x468280(r22, @"status", r21, (v29 - 0xe0));
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r23);
    if (!(*DYVal(0x890580))) goto label_0x46a1bc;
    r25 = DYMsg((*DYVal(0x890580)), @selector(isHidden));
    goto label_0x46a1c0;

label_0x46a1bc: ;

label_0x46a1c0: ;
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    if (!g_data_0x8905d0) goto label_0x46a1fc;
    r27 = DYMsg(g_data_0x8905d0, @selector(isHidden));
    goto label_0x46a200;

label_0x46a1fc: ;

label_0x46a200: ;
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa8, &local_0x60, 9);
    if (!(*DYVal(0x890580))) goto label_0x46a258;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x46a290;
    return r29;

label_0x46a290: ;

label_0x469f3c: ;
label_0x469f40: ;
label_0x469f78: ;
label_0x46a06c: ;
label_0x46a084: ;
label_0x46a258: ;
    return (DYVal)DYVal();
}

// [0x46a294..0x46a30c]
DYVal hook_or_fn_0x46a294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!(*DYVal(0x890580))) goto label_0x46a2d0;
    r1 = hook_or_fn_0x468398((*DYVal(0x890580)), arg1, arg2, arg3);
    goto label_0x46a2d4;

label_0x46a2d0: ;

label_0x46a2d4: ;
    r2 = DYCallSDK(NSSelectorFromString, @"plusTabBarButtonDidClick:");
    if (!0) goto label_0x46a2f8;
    if (!(*DYVal(0x890588))) goto label_0x46a2f8;
    r3 = DYCallSDK(objc_opt_respondsToSelector, 0, r2);
    if (!(r3 & 1)) goto label_0x46a2f8;
    r4 = DYMsg(0, r2, (*DYVal(0x890588)));
    return (*DYVal(0x890580));

label_0x46a2f8: ;
    return (DYVal)DYVal();
}

// [0x46a30c..0x46a3c0]
DYVal hook_or_fn_0x46a30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w8;
    r1 = hook_or_fn_0x41a3c0(arg0, arg1, arg2, arg3);
    if (!(*DYVal(0x890590))) goto label_0x46a360;
    r2 = hook_or_fn_0x463fbc((*DYVal(0x890590)), @"status", arg2, arg3);
    r3 = DYMsg(r2, @selector(longLongValue));
    goto label_0x46a364;

label_0x46a360: ;
    r4 = hook_or_fn_0x41a3d8(0);
    if (w8 != 1) goto label_0x46a384;
    r5 = DYCallSDK(CFAbsoluteTimeGetCurrent, r4);
    r6 = hook_or_fn_0x41a248(r5);
    goto label_0x46a3a0;
    r7 = hook_or_fn_0x468578((*DYVal(0x890580)), (*DYVal(0x890590)));
    r8 = hook_or_fn_0x463bd4(0, (*DYVal(0x890590)));
    r9 = hook_or_fn_0x3e642c(0, (*DYVal(0x890590)));
    r10 = hook_or_fn_0x3e3b2c(r9, (*DYVal(0x890590)));
    return hook_or_fn_0x4684d8(r10, (*DYVal(0x890590)));

label_0x46a364: ;
label_0x46a384: ;
label_0x46a3a0: ;
    return (DYVal)DYVal();
}

// [0x46a3c0..0x46a400]
DYVal hook_or_fn_0x46a3c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x41a3d8(0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x468578((*DYVal(0x890580)), (*DYVal(0x890598)), arg2, arg3);
    r3 = hook_or_fn_0x463bd4(0, (*DYVal(0x890598)), arg2, arg3);
    r4 = hook_or_fn_0x3e642c(0, (*DYVal(0x890598)), arg2, arg3);
    return hook_or_fn_0x4684d8(r4, (*DYVal(0x890598)), arg2, arg3);
}

// [0x46a400..0x46a44c]
DYVal hook_or_fn_0x46a400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x41a3d8(0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x468578((*DYVal(0x890580)), (*DYVal(0x8905a8)), arg2, arg3);
    r3 = hook_or_fn_0x463bd4(0, (*DYVal(0x8905a8)), arg2, arg3);
    r4 = hook_or_fn_0x3e642c(0, (*DYVal(0x8905a8)), arg2, arg3);
    r5 = hook_or_fn_0x4684d8(r4, (*DYVal(0x8905a8)), arg2, arg3);
    r6 = hook_or_fn_0x4acb8c((*DYVal(0x890580)), (*DYVal(0x8905a8)), arg2, arg3);
    return (*DYVal(0x890580));
}

// [0x46a44c..0x46a48c]
DYVal hook_or_fn_0x46a44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x464378((*DYVal(0x890598)), @"朋友", arg2, arg3);
    return r1;
}

// [0x46a48c..0x46a5a0] // Refs: NSThread
DYVal hook_or_fn_0x46a48c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x46a4d4;
    g_data_0x88bf11 = arg0;
    if (!arg0) goto label_0x46a504;
    if (!g_data_0x8905d0) goto label_0x46a508;
    r2 = DYMsg(g_data_0x8905d0, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x8905d0, @selector(setAlpha:), 0.0);
    goto label_0x46a508;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1, arg3);
    goto label_0x46a598;

label_0x46a504: ;
    r5 = hook_or_fn_0x468d68();
    r6 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r6) goto label_0x46a550;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    goto label_0x46a55c;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28);
    r8 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r8) goto label_0x46a590;
    return (DYVal(&local_0x28[0x10]))(&local_0x28, &local_0x28);
    goto label_0x46a594;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28);

label_0x46a598: ;
    return v0;

label_0x46a4d4: ;
label_0x46a508: ;
label_0x46a550: ;
label_0x46a55c: ;
label_0x46a590: ;
label_0x46a594: ;
    return (DYVal)DYVal();
}

// [0x46a5a0..0x46a5a8]
DYVal hook_or_fn_0x46a5a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x46a48c(arg0[0x20], arg1, arg2, arg3);
}

#pragma mark - @implementation DITopDropNoKeyWindow

@implementation DITopDropNoKeyWindow

// [0x46a5a8..0x46a5ac]
- (BOOL)canBecomeKeyWindow {
    return 0;
}

@end
