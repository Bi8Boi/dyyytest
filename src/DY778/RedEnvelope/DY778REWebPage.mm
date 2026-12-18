// ============================================================================
//  DY778REWebPage.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REWebPage : NSObject
//  Layout    : Binary Class @ 0x886ad8 | Instance Size: 128 bytes
//  Members   : 19 ivars, 19 properties, 40 methods, 39 helper/hook funcs
//  Pref Keys : DYInsDoubleColumnRemoveCopilot
//  Class Refs: DY778RECoordinator, NSArray, NSAttributedString, NSCharacterSet, NSDecimalNumber, NSDictionary, NSHashTable, NSJSONSerialization (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x33e4bc..0x33e934] // Refs: NSString, NSURL, NSURLComponents
DYVal hook_or_fn_0x33e4bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x130, local_0x1b0, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33e4fc;
    r3 = DYMsg(arg0, @selector(absoluteString));
    goto label_0x33e504;

label_0x33e504: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x33e52c;
    r6 = DYMsg(arg0, @selector(length));
    if (!r6) goto label_0x33e52c;
    r7 = DYMsg(arg0, @selector(length));
    if (r7 <= 0x8000) goto label_0x33e550;

label_0x33e52c: ;
    if (stack_chk_guard != v8) goto label_0x33e930;
    return 0;

label_0x33e550: ;
    r8 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), arg0);
    r9 = DYMsg(r8, @selector(scheme));
    r10 = DYMsg(r9, @selector(lowercaseString));
    r11 = DYMsg(r10, @selector(isEqual:), @"sslocal");
    if (!r11) goto label_0x33e618;
    r12 = DYMsg(r8, @selector(host));
    r13 = DYMsg(r12, @selector(lowercaseString));
    r14 = DYMsg(@[@"webcast_lynxview", @"lynxview_popup", @"webcast_redirect", @"luckybox", @"red_envelope"], @selector(containsObject:), r13);
    if (!r14) goto label_0x33e620;
    r15 = DYMsg(r8, @selector(host));
    r16 = DYMsg(r15, @selector(lowercaseString));
    r17 = DYMsg(@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"], @selector(containsObject:), r16);
    if (!(r17 & 1)) goto label_0x33e62c;
    goto label_0x33e624;

label_0x33e620: ;
    goto label_0x33e530;
    r18 = DYMsg(r8, @selector(queryItems));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r19) goto label_0x33e900;

label_0x33e664: ;

label_0x33e668: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33e678;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x33e678: ;
    r21 = DYMsg(v8[0], @selector(name));
    r22 = DYMsg(r21, @selector(lowercaseString));
    r23 = DYMsg(v8[0], @selector(value));
    r24 = DYMsg(r23, @selector(lowercaseString));
    r25 = DYMsg(@[@"entry", @"business", @"business_type"], @selector(containsObject:), r22);
    if (!r25) goto label_0x33e6f4;
    r26 = DYMsg(@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"], @selector(containsObject:), r24);
    if ((r26 & 1)) goto label_0x33e91c;

label_0x33e6f4: ;
    r27 = DYMsg(r22, @selector(isEqual:), @"url");
    if (!r27) goto label_0x33e8d8;
    r28 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r24);
    r29 = DYMsg(r28, @selector(scheme));
    r30 = DYMsg(@[@"https", @"http"], @selector(containsObject:), r29);
    if (!r30) goto label_0x33e8c8;
    r31 = DYMsg(r28, @selector(path));
    r32 = DYMsg(r31, @selector(hasSuffix:), @"/revenue_short_touch_lynx_douyin/pages/red_packet_v3/template.js");
    if ((r32 & 1)) goto label_0x33e918;
    r33 = DYMsg(r28, @selector(path));
    r34 = DYMsg(r33, @selector(pathComponents));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b0, 16);
    if (!r35) goto label_0x33e8c4;

label_0x33e7c0: ;

label_0x33e7c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33e7e0;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x33e7e0: ;
    r37 = DYMsg(@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (!r37) goto label_0x33e890;

label_0x33e808: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33e81c;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"]);

label_0x33e81c: ;
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"_%@_");
    r40 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"_%@_");
    r41 = DYMsg(r39, @selector(containsString:), r40);
    if ((r41 & 1)) goto label_0x33e908;
    if ((0 + 1) < r37) goto label_0x33e80c;
    r42 = DYMsg(@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (r42) goto label_0x33e808;

label_0x33e890: ;
    if ((v9 + 1) < v8) goto label_0x33e7c4;
    r43 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b0, 16);
    if (r43) goto label_0x33e7c0;
    if ((r28 + 1) < v8) goto label_0x33e668;
    r44 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r44) goto label_0x33e664;

label_0x33e900: ;
    goto label_0x33e928;
    goto label_0x33e624;

label_0x33e930: ;

label_0x33e4fc: ;
label_0x33e530: ;
label_0x33e618: ;
label_0x33e624: ;
label_0x33e62c: ;
label_0x33e80c: ;
label_0x33e8c4: ;
label_0x33e8c8: ;
label_0x33e8d8: ;
label_0x33e908: ;
label_0x33e918: ;
label_0x33e91c: ;
label_0x33e928: ;
    return (DYVal)DYVal();
}

// [0x33e934..0x33e9f4] // Refs: NSDictionary, NSNull, NSNumber, NSString
DYVal hook_or_fn_0x33e934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x33e9e4;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x33e9e4;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x33e9e4;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r7) goto label_0x33e9b0;
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8, arg2, arg3);
    if (!(r9 & 1)) goto label_0x33e9b8;
    r10 = DYMsg(arg0, @selector(count));
    if (r10) goto label_0x33e9bc;
    goto label_0x33e9e4;
    goto label_0x33e9e4;

label_0x33e9bc: ;
    if (!arg0) goto label_0x33e9e4;
    if (!arg1) goto label_0x33e9e4;
    r11 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9e);
    if (r11) goto label_0x33e9e4;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9e, arg1, 1);
    return arg0;

label_0x33e9b0: ;
label_0x33e9b8: ;
label_0x33e9e4: ;
    return (DYVal)DYVal();
}

// [0x33e9f4..0x33ea80]
DYVal hook_or_fn_0x33e9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x336af8(arg1, @"schema", arg2, arg3);
    r2 = hook_or_fn_0x33e4bc(r1, @"schema", arg2, arg3);
    if (!(r2 & 1)) goto label_0x33ea30;
    goto label_0x33ea6c;

label_0x33ea30: ;
    r3 = DYMsg(arg0, @selector(expectedSchema));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x33ea64;
    r5 = DYMsg(arg0, @selector(expectedSchema));
    r6 = DYMsg(r5, @selector(isEqual:), r1);
    goto label_0x33ea68;

label_0x33ea64: ;
    return 0;

label_0x33ea68: ;
label_0x33ea6c: ;
    return (DYVal)DYVal();
}

// [0x33ea80..0x33eb38]
DYVal hook_or_fn_0x33ea80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v30;
    if (!arg0) goto label_0x33eb14;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9e, v30, arg3);
    if (!r1) goto label_0x33eb18;
    r2 = hook_or_fn_0x33bd2c(arg1, 0x88be9e, v30, arg3);
    if (!(r2 & 1)) goto label_0x33eb18;
    r3 = DYMsg(arg1, @selector(copy));
    r4 = DYMsg(&local_0x8, @selector(copy));
    goto label_0x33eb20;

label_0x33eb14: ;
    return arg1;

label_0x33eb18: ;
label_0x33eb20: ;
    return (DYVal)DYVal();
}

// [0x33eb38..0x33edb4] // Refs: DY778RECoordinator, NSThread, UIViewController
DYVal hook_or_fn_0x33eb38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v30, w1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg1) goto label_0x33ed34;
    if (!r1) goto label_0x33ed34;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x33ed34;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9e, v30, arg3);
    if (r4 != arg1) goto label_0x33ed34;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9d, v30, arg3);
    if (!r5) goto label_0x33ebb4;
    r6 = DYMsg(r5, @selector(manual));
    if (!r6) goto label_0x33ed30;
    r7 = DYMsg(r5, @selector(retired));
    if ((r7 & 1)) goto label_0x33ed30;
    r8 = DYMsg(arg0, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x33ed28;
    r10 = DYMsg(arg0, @selector(parentViewController));
    if (r10) goto label_0x33ec0c;
    r11 = DYMsg(arg0, @selector(presentingViewController));
    if (!r11) goto label_0x33ec2c;
    r12 = DYMsg(arg0, @selector(isBeingDismissed));
    if ((r12 & 1)) goto label_0x33ec1c;
    r13 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    if (!r13) goto label_0x33ec38;

label_0x33ec1c: ;
    if (!r10) goto label_0x33ec2c;
    goto label_0x33ed28;

label_0x33ec2c: ;
    goto label_0x33ec60;

label_0x33ec38: ;
    r14 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9f);
    if (!r10) goto label_0x33ec30;
    if (((r14 == arg1) & 1)) goto label_0x33ed2c;
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9f, arg1, 1);
    r16 = DYMsg(r5, @selector(businessOpen));
    r17 = DYMsg(r5, @selector(manual));
    if (!r17) goto label_0x33ecc4;
    r18 = DYMsg(r16, @selector(manual));
    if (r18 != r5) goto label_0x33ecc4;
    r19 = DYMsg(r16, @selector(setManualController:), arg0);
    r20 = DYMsg(r16, @selector(setMounted:), 1);

label_0x33ecc4: ;
    g_data_0x88ecf0 = 0;
    return (g_data_0x88b750)(0x88b750);
    g_data_0x88b750 = 0;
    r21 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r21) goto label_0x33ed1c;
    r22 = DYMsg(objc_getClass("DY778RECoordinator"), @selector(shared));
    r23 = DYMsg(r22, @selector(officialContainer:), arg0);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    g_data_0x88b750 = g_data_0x88b750;
    return arg0;
    if (w1 != 2) goto label_0x33ed60;
    r24 = DYCallSDK(objc_begin_catch, arg0, arg0);
    r25 = DYCallSDK(objc_end_catch, r24, arg0);
    goto label_0x33ed1c;

label_0x33ed60: ;
    if (w1 != 2) goto label_0x33ed8c;
    r26 = DYCallSDK(objc_begin_catch, r25);
    r27 = hook_or_fn_0x19213c(@"红包路由 / 官方容器观察", 0);
    r28 = DYCallSDK(objc_end_catch, r26, 0);
    goto label_0x33ed20;
    r29 = DYCallSDK(objc_end_catch, r28, 0);
    r30 = DYCallSDK(objc_begin_catch, r28, 0);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    g_data_0x88b750 = g_data_0x88b750;
    r31 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0, 0);
    r32 = DYCallSDK(objc_end_catch, r31, 0);
    r33 = __Unwind_Resume(r31, 0);
    r34 = DYCallSDK(objc_terminate, r33, 0);

label_0x33ebb4: ;
label_0x33ec0c: ;
label_0x33ec30: ;
label_0x33ec60: ;
label_0x33ed1c: ;
label_0x33ed20: ;
label_0x33ed28: ;
label_0x33ed2c: ;
label_0x33ed30: ;
label_0x33ed34: ;
label_0x33ed8c: ;
    return (DYVal)DYVal();
}

// [0x33edb4..0x33eddc]
DYVal hook_or_fn_0x33edb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x30]) goto label_0x33edcc;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);

label_0x33edcc: ;
    return hook_or_fn_0x33eb38();
}

// [0x33eddc..0x33edf8]
DYVal hook_or_fn_0x33eddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ecf8)(arg0[0x20], arg1, arg0[0x38], arg3);
}

// [0x33edf8..0x33ee6c]
DYVal hook_or_fn_0x33edf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    g_data_0x88ecf0 = arg0;
    return (arg1[0x10])(arg1, arg1, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    return arg0;
    r1 = DYCallSDK(objc_begin_catch, arg0, arg1, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r2 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg2, arg3);
    r4 = __Unwind_Resume(r2, arg1, arg2, arg3);
    r5 = DYCallSDK(objc_terminate, r4, arg1, arg2, arg3);
    return (DYVal)DYVal();
}

// [0x33ee6c..0x33eec4]
DYVal hook_or_fn_0x33ee6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19, v20, v21, v22, v23, v30;
    r1 = hook_or_fn_0x33ea80(v22, v30, arg2, arg3);
    r2 = (g_data_0x88ed10)(v19, v23, v20, v21);
    return r1;
}

// [0x33eec4..0x33f014] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x33eec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v9, w8;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33ef78;
    r3 = DYMsg(arg0, @selector(objCType));
    if (!r3) goto label_0x33eff8;
    if ((*DYVal(r3)) != 0x42) goto label_0x33ef04;
    if (!r3[0x1]) goto label_0x33eff4;
    r4 = DYMsg(arg0, @selector(isEqual:), kCFBooleanTrue);
    if ((r4 & 1)) goto label_0x33eff4;
    r5 = DYMsg(arg0, @selector(isEqual:), kCFBooleanFalse);
    if ((r5 & 1)) goto label_0x33eff4;
    if ((*DYVal(r3)) != 0x66) goto label_0x33ef60;
    r6 = DYMsg(arg0, @selector(doubleValue));
    if (d1 > d0) goto label_0x33eff8;
    if ((((*DYVal(r3)) > 9218868437227405311) & 1)) goto label_0x33eff8;

label_0x33ef60: ;
    r7 = DYMsg(arg0, @selector(stringValue));
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x33eff4;
    r10 = DYMsg(r7, @selector(UTF8String));
    if (!r10) goto label_0x33eff4;
    if (!(*DYVal(r10))) goto label_0x33eff4;

label_0x33ef9c: ;
    if (v9 == 0x60) goto label_0x33eff4;
    if (!v0[v9]) goto label_0x33efc4;
    if (v0[v9] < 33) goto label_0x33eff4;
    if (v0[v9] == 0x7f) goto label_0x33eff4;
    goto label_0x33ef9c;

label_0x33efc4: ;
    if (w8 == 48) goto label_0x33eff4;
    r11 = DYMsg(r7, @selector(length));
    if (0 >= r11) goto label_0x33f008;
    r12 = DYMsg(r7, @selector(characterAtIndex:), 0);
    if ((r12 - 0x30) < 10) goto label_0x33efd4;

label_0x33eff4: ;
    return 0;
    goto label_0x33eff8;

label_0x33ef04: ;
label_0x33ef78: ;
label_0x33efd4: ;
label_0x33eff8: ;
label_0x33f008: ;
    return (DYVal)DYVal();
}

// [0x33f014..0x33f01c]
DYVal hook_or_fn_0x33f014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x33f01c(arg0, arg1, 1, arg3);
}

// [0x33f01c..0x33f154] // Refs: NSJSONSerialization, NSMutableSet, NSSet, NSString
DYVal hook_or_fn_0x33f01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30, w1;
    r1 = hook_or_fn_0x33eec4(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x33f138;
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x33f0b4;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 > 0x10000) goto label_0x33f138;
    r5 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r6 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r5, 0, 0);
    if (!r6) goto label_0x33f138;

label_0x33f0b4: ;
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r8 = hook_or_fn_0x33f154(r6, arg1, r7, 0);
    if (!r8) goto label_0x33f114;
    r9 = DYMsg(objc_getClass("NSSet"), @selector(setWithSet:), r7);
    goto label_0x33f118;

label_0x33f114: ;
    goto label_0x33f13c;
    goto label_0x33f128;
    goto label_0x33f128;

label_0x33f128: ;
    if (w1 != 1) goto label_0x33f150;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);

label_0x33f138: ;
    return 0;

label_0x33f150: ;
    r12 = __Unwind_Resume();

label_0x33f118: ;
label_0x33f13c: ;
    return (DYVal)DYVal();
}

// [0x33f154..0x33f4c0] // Refs: NSArray, NSCharacterSet, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x33f154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x30, local_0x70, local_0x80, local_0xc8, local_0xd0;
    DYVal stack_chk_guard, v24, v29, v4, v5, v6, v8, w8;
    *v5 = 0;
    if (!arg0) goto label_0x33f3fc;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x33f3fc;
    if (!(*DYVal(v4))) goto label_0x33f400;
    if (arg3 > 9) goto label_0x33f400;
    *v4 = ((*DYVal(v4)) - 1);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x33f3d8;
    r4 = DYMsg(arg0, @selector(count));
    if (r4 hi (*DYVal(v4))) goto label_0x33f3f4;
    r5 = hook_or_fn_0x33f4c0(arg0, 1, &local_0xc8, arg3);
    if (!r5) goto label_0x33f4b0;
    if (!v24) goto label_0x33f214;
    r6 = DYMsg(arg2, @selector(addObject:), v24);
    *v5 = 1;
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r7) goto label_0x33f38c;

label_0x33f23c: ;

label_0x33f240: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x33f250;
    r8 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x33f250: ;
    r9 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, v8[0]);
    if (!(r11 & 1)) goto label_0x33f334;
    r12 = hook_or_fn_0x33f81c(v8[0], r10, v8[0]);
    r13 = DYMsg(@[@"data", @"params", @"initialdata", @"item", @"box", @"extra"], @selector(containsObject:), r12);
    if (!r13) goto label_0x33f334;
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r15 = DYMsg(r9, @selector(stringByTrimmingCharactersInSet:), r14);
    r16 = DYMsg(r15, @selector(hasPrefix:), @"{");
    if ((r16 & 1)) goto label_0x33f2e0;
    r17 = DYMsg(r15, @selector(hasPrefix:), @"[");
    if (!(r17 & 1)) goto label_0x33f330;
    r18 = DYMsg(r9, @selector(length));
    if (r18 > 0x10000) goto label_0x33f49c;
    r19 = DYMsg(r15, @selector(dataUsingEncoding:), 4);
    r20 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r19, 0, 0);
    if (!r20) goto label_0x33f4a4;
    goto label_0x33f334;
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, r19, 0);
    if ((r22 & 1)) goto label_0x33f350;
    r23 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r20, r23, r19, 0);
    if (!(r24 & 1)) goto label_0x33f36c;

label_0x33f350: ;
    r25 = hook_or_fn_0x33f154(r20, arg1, arg2, (r19 + 1));
    if (!(r25 & 1)) goto label_0x33f4a0;
    *v5 = w8;
    if ((0 + 1) < r7) goto label_0x33f240;
    r26 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r26) goto label_0x33f23c;
    if (r19) goto label_0x33f398;
    if ((v6 & 1)) goto label_0x33f3a4;

label_0x33f398: ;
    if ((*DYVal(v5)) != 1) goto label_0x33f3d0;

label_0x33f3a4: ;
    r27 = hook_or_fn_0x33f4c0(arg0, 0, &local_0x70);
    if (!r27) goto label_0x33f4ac;
    if (!v5) goto label_0x33f3cc;
    r28 = DYMsg(v5, @selector(isEqual:), arg1);
    if (!r28) goto label_0x33f4ac;

label_0x33f3d0: ;
    goto label_0x33f4b4;
    r29 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, arg0, r29);
    if (!(r30 & 1)) goto label_0x33f3fc;
    r31 = DYMsg(arg0, @selector(count));
    if (r31 ls (*DYVal(v4))) goto label_0x33f424;

label_0x33f3f4: ;
    goto label_0x33f400;

label_0x33f3fc: ;
    if (stack_chk_guard != v8) goto label_0x33f4bc;
    return 1;
    r32 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd0, 16);
    if (!r32) goto label_0x33f488;

label_0x33f440: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33f450;
    r33 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x33f450: ;
    r34 = hook_or_fn_0x33f154(v8[0], arg1, arg2, (r27 + 1));
    if (!r34) goto label_0x33f490;
    *v5 = w8;
    if ((0 + 1) < r32) goto label_0x33f444;
    r35 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd0, 16);
    if (r35) goto label_0x33f440;

label_0x33f488: ;
    goto label_0x33f494;

label_0x33f490: ;

label_0x33f494: ;
    goto label_0x33f4b4;

label_0x33f4a4: ;

label_0x33f4b0: ;
    goto label_0x33f400;

label_0x33f4bc: ;

label_0x33f214: ;
label_0x33f2e0: ;
label_0x33f330: ;
label_0x33f334: ;
label_0x33f36c: ;
label_0x33f38c: ;
label_0x33f3cc: ;
label_0x33f3d8: ;
label_0x33f400: ;
label_0x33f424: ;
label_0x33f444: ;
label_0x33f49c: ;
label_0x33f4a0: ;
label_0x33f4ac: ;
label_0x33f4b4: ;
    return (DYVal)DYVal();
}

// [0x33f4c0..0x33f81c] // Refs: NSDecimalNumber, NSMutableArray, NSNull, NSNumber
DYVal hook_or_fn_0x33f4c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, tmp2;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    tmp2 = ((arg1 != 0) ? DYVal(@[@"boxid", @"boxidstr", @"luckyboxid", @"redenvelopeid", @"databoxid", @"databoxidstr"] ) : DYVal(@[@"roomid", @"roomidstr", @"dataroomid"]));
    *arg2 = 0;
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r3) goto label_0x33f72c;

label_0x33f550: ;
    if ((*DYVal(v8)) == g_data_0x7fd9a0) goto label_0x33f560;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x33f560: ;
    r5 = hook_or_fn_0x33f81c(v8[0]);
    r6 = DYMsg(tmp2, @selector(containsObject:), r5);
    if (!r6) goto label_0x33f5dc;
    r7 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r7 == r8) goto label_0x33f5d4;
    r9 = DYMsg(r7, @selector(isEqual:), 0x801f60);
    if ((r9 & 1)) goto label_0x33f5d4;
    r10 = DYMsg(r7, @selector(isEqual:), @"0");
    if (!(r10 & 1)) goto label_0x33f5e8;
    if ((0 + 1) < r3) goto label_0x33f554;
    goto label_0x33f700;

label_0x33f5e8: ;
    r11 = DYMsg(r7, @selector(isEqual:), @"");
    if ((r11 & 1)) goto label_0x33f5d8;
    r12 = DYMsg(objc_getClass("NSDecimalNumber"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r7, r12, @"");
    if (!(r13 & 1)) goto label_0x33f640;
    r14 = DYMsg(r7, @selector(stringValue));
    r15 = hook_or_fn_0x33eec4(r14, r12, @"");
    if (!r15) goto label_0x33f714;
    goto label_0x33f6cc;
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r7, r16, @"");
    if (!(r17 & 1)) goto label_0x33f6b4;
    r18 = DYMsg(r7, @selector(objCType));
    if (!r18) goto label_0x33f6b4;
    if ((*DYVal(r18)) != 0x66) goto label_0x33f6b4;
    r19 = DYMsg(r7, @selector(doubleValue));
    if (d1 > d0) goto label_0x33f714;
    if ((((*DYVal(r18)) > 9218868437227405311) & 1)) goto label_0x33f714;
    if (d0 >= 9.0072e+15) goto label_0x33f6f4;

label_0x33f6b4: ;
    r20 = hook_or_fn_0x33eec4(r7);
    if (!r20) goto label_0x33f714;

label_0x33f6cc: ;
    if (!0) goto label_0x33f6e0;
    r21 = DYMsg(r20, @selector(isEqual:), 0);
    if (!r21) goto label_0x33f714;
    goto label_0x33f5d8;

label_0x33f6f4: ;
    r22 = DYMsg(r1, @selector(addObject:), r7);
    goto label_0x33f5d8;

label_0x33f700: ;
    r23 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r23) goto label_0x33f550;
    goto label_0x33f730;
    goto label_0x33f7f0;

label_0x33f72c: ;
    r24 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r24) goto label_0x33f7d0;

label_0x33f758: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33f768;
    r25 = DYCallSDK(objc_enumerationMutation, r1);

label_0x33f768: ;
    if (!0) goto label_0x33f7e8;
    r26 = DYMsg(v8[0], @selector(objCType));
    if ((*DYVal(r26)) != 0x66) goto label_0x33f798;
    r27 = DYMsg(0, @selector(floatValue));
    goto label_0x33f7a0;

label_0x33f798: ;
    r28 = DYMsg(v0, @selector(doubleValue));
    if (v8 > 9218868437227405311) goto label_0x33f7e8;
    r29 = DYMsg(v8[0], @selector(doubleValue));
    if (d8 != d0) goto label_0x33f7e8;
    if ((0 + 1) < r24) goto label_0x33f75c;
    r30 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r30) goto label_0x33f758;
    *arg2 = 0;
    goto label_0x33f7f0;
    if (stack_chk_guard != arg2) goto label_0x33f818;
    return 0;

label_0x33f818: ;

label_0x33f554: ;
label_0x33f5d4: ;
label_0x33f5d8: ;
label_0x33f5dc: ;
label_0x33f640: ;
label_0x33f6e0: ;
label_0x33f714: ;
label_0x33f730: ;
label_0x33f75c: ;
label_0x33f7a0: ;
label_0x33f7d0: ;
label_0x33f7e8: ;
label_0x33f7f0: ;
    return (DYVal)DYVal();
}

// [0x33f81c..0x33f8b0] // Refs: NSString
DYVal hook_or_fn_0x33f81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33f898;
    r3 = DYMsg(arg0, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(stringByReplacingOccurrencesOfString:withString:), @"_", @"");
    r5 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), @"-", @"");
    goto label_0x33f8a0;

label_0x33f898: ;
    return @"";

label_0x33f8a0: ;
    return (DYVal)DYVal();
}

// [0x33f8b0..0x33fc08] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x33f8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x120, local_0x1a0, local_0x1b0, local_0x20, local_0x230, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x336af8(arg0, @"view", arg2, arg3);
    r2 = hook_or_fn_0x336af8(arg0, @"renderer", arg2, arg3);
    if (r2) goto label_0x33f928;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33f928: ;
    r4 = hook_or_fn_0x336af8(r1, @"textRenderer");
    if (r4) goto label_0x33f960;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33f960: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    if (r4) goto label_0x33f988;

label_0x33f988: ;
    if (r2) goto label_0x33f998;
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x33fa70;

label_0x33f9bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33f9cc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x33f9cc: ;
    r9 = DYMsg(@[@"attrStr", @"textStorage"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x230, 16);
    if (!r9) goto label_0x33fa50;

label_0x33f9ec: ;

label_0x33f9f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33fa00;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"attrStr", @"textStorage"]);

label_0x33fa00: ;
    r11 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r12 = hook_or_fn_0x33fc08(r11, v8[0]);
    r13 = DYMsg(r12, @selector(length));
    if (r13) goto label_0x33fbc0;
    if ((0 + 1) < r9) goto label_0x33f9f0;
    r14 = DYMsg(@[@"attrStr", @"textStorage"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x230, 16);
    if (r14) goto label_0x33f9ec;
    if ((0 + 1) < r7) goto label_0x33f9c0;
    r15 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r15) goto label_0x33f9bc;
    if ((0 + 1)) goto label_0x33fa98;
    r16 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33fa98: ;
    if (r1) goto label_0x33fabc;
    r17 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33fabc: ;
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1a0, 2);
    if (!r1) goto label_0x33fbe8;
    if (!(0 + 1)) goto label_0x33fbf0;
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1b0, 16);
    if (!r19) goto label_0x33fbf8;

label_0x33fb0c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x33fb1c;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x33fb1c: ;
    r21 = DYMsg(@[@"text", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (!r21) goto label_0x33fb9c;

label_0x33fb3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33fb4c;
    r22 = DYCallSDK(objc_enumerationMutation, @[@"text", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"]);

label_0x33fb4c: ;
    r23 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r24 = hook_or_fn_0x33fc08(r23, v8[0]);
    r25 = DYMsg(r24, @selector(length));
    if (r25) goto label_0x33fbc0;
    if ((0 + 1) < r21) goto label_0x33fb40;
    r26 = DYMsg(@[@"text", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (r26) goto label_0x33fb3c;
    if ((0 + 1) < r19) goto label_0x33fb10;
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1b0, 16);
    if (r27) goto label_0x33fb0c;

label_0x33fbc0: ;
    if (stack_chk_guard != v8) goto label_0x33fc04;
    return @"";
    if (@selector(iconOnlyMode)) goto label_0x33fae8;
    goto label_0x33fae8;

label_0x33fbf8: ;
    goto label_0x33fbc4;

label_0x33fc04: ;

label_0x33f998: ;
label_0x33f9c0: ;
label_0x33fa50: ;
label_0x33fa70: ;
label_0x33fae8: ;
label_0x33fb10: ;
label_0x33fb40: ;
label_0x33fb9c: ;
label_0x33fbc4: ;
label_0x33fbe8: ;
label_0x33fbf0: ;
    return (DYVal)DYVal();
}

// [0x33fc08..0x33fcb4] // Refs: NSAttributedString, NSCharacterSet, NSString
DYVal hook_or_fn_0x33fc08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33fc48;
    r3 = DYMsg(arg0, @selector(string));
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x33fc9c;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r3, @selector(componentsSeparatedByCharactersInSet:), r6);
    r8 = DYMsg(r7, @selector(componentsJoinedByString:), @"");
    goto label_0x33fca4;

label_0x33fc9c: ;
    return @"";

label_0x33fc48: ;
label_0x33fca4: ;
    return (DYVal)DYVal();
}

// [0x33fcb4..0x3401e0] // Refs: NSArray, NSDictionary, NSNull, NSString
DYVal hook_or_fn_0x33fcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x108, local_0x188, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v1, v29, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x336ba8(arg0, @"rushCondition", arg2, arg3);
    if (!r1) goto label_0x33fd04;
    r2 = DYMsg(r1, @selector(doubleValue));
    goto label_0x33fd08;

label_0x33fd04: ;

label_0x33fd08: ;
    if (arg0) goto label_0x33fd38;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33fd38: ;
    r4 = hook_or_fn_0x336af8(@"meta");
    if (r4) goto label_0x33fd70;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33fd70: ;
    r6 = hook_or_fn_0x336af8(arg0, @"info");
    if (r6) goto label_0x33fda8;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33fda8: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    if (r6) goto label_0x33fdd0;
    if (r4) goto label_0x33fddc;
    if (arg0) goto label_0x33fdec;

label_0x33fdec: ;
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r9) goto label_0x33ff00;

label_0x33fe14: ;

label_0x33fe18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33fe28;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x33fe28: ;
    r11 = DYMsg(@[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x188, 16);
    if (!r11) goto label_0x33fee4;

label_0x33fe54: ;
    if ((*DYVal(v8)) == (*v8[0])) goto label_0x33fe6c;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"]);

label_0x33fe6c: ;
    r13 = hook_or_fn_0x336af8(v8[0]);
    r14 = hook_or_fn_0x33fc08(r13, v8[0]);
    r15 = DYMsg(r14, @selector(UTF8String));
    r16 = hook_or_fn_0x3401e0(r15, 0);
    r17 = hook_or_fn_0x340634(r16, 0, r16, 0);
    if ((0 + 1) < r11) goto label_0x33fe58;
    r18 = DYMsg(@[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x188, 16);
    if (r18) goto label_0x33fe54;

label_0x33fee4: ;
    if ((r13 + 1) < v8) goto label_0x33fe18;
    r19 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r19) goto label_0x33fe14;
    r20 = hook_or_fn_0x336af8(arg0, @"descriptionListArray", &local_0xc0, (v29 - 0xe0));
    if (!r20) goto label_0x33ff78;
    r21 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, &local_0xc0, (v29 - 0xe0));
    if (!(r22 & 1)) goto label_0x33ff54;
    r23 = DYMsg(r20, @selector(count));
    if (r23 < 0x41) goto label_0x33ffc4;

label_0x33ff54: ;
    if ((0 & 1)) goto label_0x3400f8;
    r24 = hook_or_fn_0x340634(0, 0x600000000, 0);
    goto label_0x3400f8;

label_0x33ff78: ;
    r25 = DYMsg(r1, @selector(doubleValue));
    if (d0 <= 0.0) goto label_0x33ff34;
    if (!((0 >> 24) & 1)) goto label_0x33ff34;
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, arg0, r26);
    if (!(r27 & 1)) goto label_0x3401d4;
    r28 = DYMsg(arg0, @selector(objectForKey:), @"descriptionListArray");
    goto label_0x33ff34;
    r29 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (!r29) goto label_0x3400ec;

label_0x33ffe4: ;

label_0x33ffe8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x33fff8;
    r30 = DYCallSDK(objc_enumerationMutation, r20);
    r31 = DYMsg(objc_getClass("NSString"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r31);
    if ((r32 & 1)) goto label_0x34002c;
    r33 = hook_or_fn_0x336af8((*DYVal(v8))[0], @"text");

label_0x34002c: ;
    r34 = hook_or_fn_0x33fc08();
    if ((r32 & 1)) goto label_0x340044;
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x3400ac;
    r36 = hook_or_fn_0x336af8((*DYVal(v8))[0], @"giftId");
    r37 = hook_or_fn_0x33eec4(r36, @"giftId");
    r38 = DYMsg(r34, @selector(UTF8String));
    r39 = hook_or_fn_0x3401e0(r38, (r37 == 0));
    goto label_0x3400b8;

label_0x3400b8: ;
    r40 = hook_or_fn_0x340634();
    if ((0 + 1) < r29) goto label_0x33ffe8;
    r41 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (r41) goto label_0x33ffe4;

label_0x3400f8: ;
    r42 = hook_or_fn_0x33705c((r37 == 0));
    r43 = DYMsg(r42, @selector(UTF8String));
    r44 = hook_or_fn_0x3401e0(r43, 1);
    r45 = hook_or_fn_0x340634(r44, v1, r44, 1);
    if ((v8 == 0) != 1) goto label_0x340168;
    if (!(0 + 1)) goto label_0x34017c;
    r46 = DYMsg((0 + 1), @selector(doubleValue));
    goto label_0x340180;

label_0x340168: ;
    goto label_0x340190;

label_0x34017c: ;

label_0x340180: ;
    if (stack_chk_guard != v8) goto label_0x3401dc;
    return (r37 == 0);

label_0x3401d4: ;
    goto label_0x33ff34;

label_0x3401dc: ;

label_0x33fdd0: ;
label_0x33fddc: ;
label_0x33fe58: ;
label_0x33ff00: ;
label_0x33ff34: ;
label_0x33ffc4: ;
label_0x33fff8: ;
label_0x340044: ;
label_0x3400ac: ;
label_0x3400ec: ;
label_0x340190: ;
    return (DYVal)DYVal();
}

// [0x3401e0..0x340634]
DYVal hook_or_fn_0x3401e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v0;
    if (!arg0) goto label_0x34023c;
    if (!(*DYVal(arg0))) goto label_0x340270;
    if (!(arg1 & 1)) goto label_0x340250;

label_0x340200: ;
    r1 = hook_or_fn_0x3406c8(arg0, "免费且无需条件");
    if ((r1 & 1)) goto label_0x34022c;
    r2 = hook_or_fn_0x3406c8(arg0, "免费无条件领取");
    if ((r2 & 1)) goto label_0x34022c;
    r3 = hook_or_fn_0x3406c8(arg0, "免费领取，无需任何条件");
    if (!(r3 & 1)) goto label_0x340284;

label_0x34022c: ;

label_0x340234: ;
    goto label_0x340278;

label_0x34023c: ;
    goto label_0x340280;

label_0x340250: ;
    r4 = hook_or_fn_0x3406c8(arg0, "规则");
    if ((r4 & 1)) goto label_0x340270;
    r5 = hook_or_fn_0x3406c8(arg0, "红包规则");
    if (!(r5 & 1)) goto label_0x340200;

label_0x340278: ;
    return v0;

label_0x340284: ;
    r6 = hook_or_fn_0x3406c8(arg0, "免费");
    if ((r6 & 1)) goto label_0x3402c0;
    r7 = hook_or_fn_0x3406c8(arg0, "免费红包");
    if ((r7 & 1)) goto label_0x3402c0;
    r8 = hook_or_fn_0x3406c8(arg0, "免费普通红包");
    if ((r8 & 1)) goto label_0x3402c0;
    r9 = hook_or_fn_0x3406c8(arg0, "免费领取");
    if (!(r9 & 1)) goto label_0x3402cc;

label_0x3402c0: ;
    goto label_0x340234;

label_0x3402cc: ;
    r10 = hook_or_fn_0x3406c8(arg0, "无需条件");
    if ((r10 & 1)) goto label_0x34031c;
    r11 = hook_or_fn_0x3406c8(arg0, "无需任何条件");
    if ((r11 & 1)) goto label_0x34031c;
    r12 = hook_or_fn_0x3406c8(arg0, "无需额外条件");
    if ((r12 & 1)) goto label_0x34031c;
    r13 = hook_or_fn_0x3406c8(arg0, "无参与条件");
    if ((r13 & 1)) goto label_0x34031c;
    r14 = hook_or_fn_0x3406c8(arg0, "无条件领取");
    if (!(r14 & 1)) goto label_0x340328;
    goto label_0x340278;

label_0x340328: ;
    r15 = hook_or_fn_0x3406c8(arg0, "开奖时需在直播间");
    if ((r15 & 1)) goto label_0x340270;
    r16 = hook_or_fn_0x3406c8(arg0, "开奖时需在直播间内");
    if ((r16 & 1)) goto label_0x340270;
    r17 = hook_or_fn_0x3406c8(arg0, "随机开奖，开奖时需在直播间");
    if ((r17 & 1)) goto label_0x340270;
    r18 = hook_or_fn_0x3406c8(arg0, "随机开奖,开奖时需在直播间");
    if ((r18 & 1)) goto label_0x340270;
    r19 = hook_or_fn_0x3406c8(arg0, "送小心心💞抢红包");
    if ((r19 & 1)) goto label_0x3403c8;
    r20 = hook_or_fn_0x3406c8(arg0, "送小心心抢红包");
    if ((r20 & 1)) goto label_0x3403c8;
    r21 = hook_or_fn_0x3406c8(arg0, "送人气票抢红包");
    if ((r21 & 1)) goto label_0x3403c8;
    r22 = hook_or_fn_0x3406c8(arg0, "送人气票可抢红包");
    if ((r22 & 1)) goto label_0x3403c8;
    r23 = hook_or_fn_0x3406c8(arg0, "送1个人气票可抢红包");
    if ((r23 & 1)) goto label_0x3403c8;
    r24 = hook_or_fn_0x3406c8(arg0, "送人气票礼物可抢红包");
    if (!(r24 & 1)) goto label_0x3403d0;
    goto label_0x340278;

label_0x3403d0: ;
    r25 = hook_or_fn_0x3406e4(arg0);
    if (!(r25 & 1)) goto label_0x3403e4;
    goto label_0x340278;
    r26 = DYCallSDK(strstr, arg0, "付费");
    if (r26) goto label_0x340494;
    r27 = DYCallSDK(strstr, arg0, "支付");
    if (r27) goto label_0x340494;
    r28 = DYCallSDK(strstr, arg0, "充值");
    if (r28) goto label_0x340494;
    r29 = DYCallSDK(strstr, arg0, "送礼");
    if (r29) goto label_0x340494;
    r30 = DYCallSDK(strstr, arg0, "消耗");
    if (r30) goto label_0x340494;
    r31 = DYCallSDK(strstr, arg0, "扣除");
    if (r31) goto label_0x340494;
    r32 = DYCallSDK(strstr, arg0, "购买");
    if (r32) goto label_0x340494;
    r33 = DYCallSDK(strstr, arg0, "花费");
    if (r33) goto label_0x340494;
    r34 = DYCallSDK(strstr, arg0, "开通");
    if (r34) goto label_0x340494;
    r35 = DYCallSDK(strstr, arg0, "送小心心");
    if (r35) goto label_0x340494;
    r36 = DYCallSDK(strstr, arg0, "送人气票");
    if (r36) goto label_0x340494;
    r37 = DYCallSDK(strstr, arg0, "赠送人气票");
    if (!r37) goto label_0x3404a0;
    goto label_0x340278;
    r38 = DYCallSDK(strstr, arg0, "需");
    if (!r38) goto label_0x3404d0;
    r39 = DYCallSDK(strstr, arg0, "钻");
    if (r39) goto label_0x340494;
    r40 = DYCallSDK(strstr, arg0, "抖币");
    if (r40) goto label_0x340494;
    r41 = DYCallSDK(strstr, arg0, "人气票");
    if (r41) goto label_0x340494;
    r42 = DYCallSDK(strstr, arg0, "粉丝");
    if (r42) goto label_0x3404e0;
    r43 = DYCallSDK(strstr, arg0, "灯牌");
    if (!r43) goto label_0x3404ec;
    goto label_0x340278;
    r44 = DYCallSDK(strstr, arg0, "关注");
    if (!r44) goto label_0x340530;
    if (!(arg1 & 1)) goto label_0x340504;
    goto label_0x340278;
    r45 = hook_or_fn_0x3406c8(arg0, "关注");
    if ((r45 & 1)) goto label_0x340530;
    r46 = hook_or_fn_0x3406c8(arg0, "已关注");
    if ((r46 & 1)) goto label_0x340530;
    r47 = hook_or_fn_0x3406c8(arg0, "+关注");
    if (!r47) goto label_0x3404f8;
    r48 = DYCallSDK(strstr, arg0, "任务");
    if (r48) goto label_0x340580;
    r49 = DYCallSDK(strstr, arg0, "分享");
    if (r49) goto label_0x340580;
    r50 = DYCallSDK(strstr, arg0, "评论");
    if (r50) goto label_0x340580;
    r51 = DYCallSDK(strstr, arg0, "口令");
    if (r51) goto label_0x340580;
    r52 = DYCallSDK(strstr, arg0, "观看满");
    if (r52) goto label_0x340580;
    r53 = DYCallSDK(strstr, arg0, "邀请");
    if (!r53) goto label_0x34058c;
    goto label_0x340278;

label_0x34058c: ;
    if ((arg1 & 1)) goto label_0x340628;
    r54 = DYCallSDK(strstr, arg0, "条件");
    if (r54) goto label_0x340628;
    r55 = DYCallSDK(strstr, arg0, "规则");
    if (r55) goto label_0x340628;
    r56 = DYCallSDK(strstr, arg0, "要求");
    if (r56) goto label_0x340628;
    r57 = DYCallSDK(strstr, arg0, "需要");
    if (r57) goto label_0x340628;
    r58 = DYCallSDK(strstr, arg0, "非免费");
    if (r58) goto label_0x340628;
    r59 = DYCallSDK(strstr, arg0, "不免费");
    if (r59) goto label_0x340628;
    r60 = DYCallSDK(strstr, arg0, "登录");
    if (r60) goto label_0x340628;
    r61 = DYCallSDK(strstr, arg0, "验证");
    if (r61) goto label_0x340628;
    r62 = DYCallSDK(strstr, arg0, "认证");
    if (r62) goto label_0x340628;
    r63 = DYCallSDK(strstr, arg0, "绑定");
    if (r63) goto label_0x340628;
    r64 = DYCallSDK(strstr, arg0, "门槛");
    if (r64) goto label_0x340628;
    r65 = DYCallSDK(strstr, arg0, "等级");
    if (!r65) goto label_0x340270;
    goto label_0x340278;

label_0x340270: ;
label_0x340280: ;
label_0x34031c: ;
label_0x3403c8: ;
label_0x3403e4: ;
label_0x340494: ;
label_0x3404a0: ;
label_0x3404d0: ;
label_0x3404e0: ;
label_0x3404ec: ;
label_0x3404f8: ;
label_0x340504: ;
label_0x340530: ;
label_0x340580: ;
label_0x340628: ;
    return (DYVal)DYVal();
}

// [0x340634..0x3406c8]
DYVal hook_or_fn_0x340634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v10, v12, v9, w13, w9;
    if (!(v10 & 1)) goto label_0x340678;
    if (!((v9 != 6) ? DYVal(0 ) : DYVal(w9))) goto label_0x340684;
    if ((arg1 & 1)) goto label_0x340684;

label_0x340678: ;
    if (v12) goto label_0x340698;

label_0x34067c: ;
    goto label_0x3406b4;

label_0x340684: ;
    if (!v12) goto label_0x34067c;

label_0x340698: ;
    if (v12 == 4) goto label_0x3406b0;
    if (w13) goto label_0x3406b4;

label_0x3406b0: ;

label_0x3406b4: ;
    return v0;
}

// [0x3406c8..0x3406e4]
DYVal hook_or_fn_0x3406c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x3406e0;
    r1 = DYCallSDK(strcmp, arg0, arg1, arg2, arg3);

label_0x3406e0: ;
    return v0;
}

// [0x3406e4..0x3407c4]
DYVal hook_or_fn_0x3406e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if (!arg0) goto label_0x3407ac;
    if ((*DYVal(arg0)) != 0xe6) goto label_0x340714;
    if (arg0[0x1] != 0x8a) goto label_0x340714;
    goto label_0x340718;

label_0x340714: ;

label_0x340718: ;
    r1 = hook_or_fn_0x3406c8((arg0 + 0), "需1钻");
    if ((r1 & 1)) goto label_0x3407a8;
    r2 = hook_or_fn_0x3406c8((arg0 + 0), "需支付1钻");
    if ((r2 & 1)) goto label_0x3407a8;
    r3 = hook_or_fn_0x3406c8((arg0 + 0), "(需1钻)");
    if ((r3 & 1)) goto label_0x3407a8;
    r4 = hook_or_fn_0x3406c8((arg0 + 0), "(需支付1钻)");
    if ((r4 & 1)) goto label_0x3407a8;
    r5 = hook_or_fn_0x3406c8((arg0 + 0), "（需1钻）");
    if ((r5 & 1)) goto label_0x3407a8;
    r6 = hook_or_fn_0x3406c8((arg0 + 0), "（需支付1钻）");
    if ((r6 & 1)) goto label_0x3407a8;
    r7 = hook_or_fn_0x3406c8((arg0 + 0), "需1钻石");
    if ((r7 & 1)) goto label_0x3407a8;
    r8 = hook_or_fn_0x3406c8((arg0 + 0), "需支付1钻石");
    if ((r8 & 1)) goto label_0x3407a8;
    r9 = hook_or_fn_0x3406c8((arg0 + 0), "需1抖钻");
    if (!(r9 & 1)) goto label_0x3407b4;

label_0x3407a8: ;

label_0x3407ac: ;
    return v0;
    return hook_or_fn_0x3406c8((arg0 + 0), "需支付1抖钻");

label_0x3407b4: ;
    return (DYVal)DYVal();
}

// [0x3407c4..0x3409e8]
DYVal hook_or_fn_0x3407c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x58, local_0xf;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x33fc08(arg0, arg1, arg2, arg3);
    r2 = DYMsg(@[@"网络异常", @"网络错误", @"网络出错", @"网络不给力", @"网络连接失败", @"网络连接已断开", @"网络连接异常", @"网络请求失败", @"网络请求超时", @"请求超时", @"加载失败", @"加载出错"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r2) goto label_0x34084c;

label_0x34081c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x34082c;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"网络异常", @"网络错误", @"网络出错", @"网络不给力", @"网络连接失败", @"网络连接已断开", @"网络连接异常", @"网络请求失败", @"网络请求超时", @"请求超时", @"加载失败", @"加载出错"]);
    r4 = DYMsg(r1, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r4 & 1)) goto label_0x34090c;
    if ((0 + 1) < r2) goto label_0x340820;
    r5 = DYMsg(@[@"网络异常", @"网络错误", @"网络出错", @"网络不给力", @"网络连接失败", @"网络连接已断开", @"网络连接异常", @"网络请求失败", @"网络请求超时", @"请求超时", @"加载失败", @"加载出错"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r5) goto label_0x34081c;

label_0x34084c: ;
    r6 = DYMsg(r1, @selector(containsString:), @"擦肩而过");
    if ((r6 & 1)) goto label_0x34089c;
    r7 = DYMsg(r1, @selector(containsString:), @"未中奖");
    if ((r7 & 1)) goto label_0x34089c;
    r8 = DYMsg(r1, @selector(containsString:), @"没有中奖");
    if ((r8 & 1)) goto label_0x34089c;
    r9 = DYMsg(r1, @selector(containsString:), @"未抢到");
    if ((r9 & 1)) goto label_0x34089c;
    r10 = DYMsg(r1, @selector(containsString:), @"没有抢到");
    if (!(r10 & 1)) goto label_0x340938;

label_0x34089c: ;

label_0x3408a0: ;
    r11 = DYMsg(r1, @selector(containsString:), @"已抢到");
    if ((r11 & 1)) goto label_0x340900;
    r12 = DYMsg(r1, @selector(containsString:), @"奖励已放入礼物背包");
    if ((r12 & 1)) goto label_0x340900;
    r13 = DYMsg(r1, @selector(containsString:), @"恭喜获得");
    if ((r13 & 1)) goto label_0x340900;
    r14 = DYMsg(r1, @selector(containsString:), @"恭喜你获得");
    if ((r14 & 1)) goto label_0x340900;
    r15 = DYMsg(r1, @selector(containsString:), @"恭喜抢到");
    if ((r15 & 1)) goto label_0x340900;
    r16 = DYMsg(r1, @selector(containsString:), @"恭喜中奖");
    if (!r16) goto label_0x34094c;

label_0x340900: ;
    if (stack_chk_guard != 4) goto label_0x3409e4;
    return ((1 != 0) ? DYVal(0 ) : DYVal(4));

label_0x340938: ;
    r17 = DYMsg(r1, @selector(containsString:), @"未能抢到");
    goto label_0x3408a0;

label_0x34094c: ;
    r18 = DYMsg(r1, @selector(containsString:), @"恭喜你中奖");
    if ((r18 & 1)) goto label_0x34090c;
    r19 = DYMsg(r1, @selector(containsString:), @"已抢光");
    if (!(r19 & 1)) goto label_0x340980;
    goto label_0x34090c;

label_0x340980: ;
    r20 = DYMsg(r1, @selector(containsString:), @"被抢光");
    if ((v8 & 1)) goto label_0x34090c;
    r21 = hook_or_fn_0x3409e8(r1, &local_0xf, @"被抢光");
    r22 = DYMsg(r1, @selector(containsString:), @"等待开奖");
    if (!(r22 & 1)) goto label_0x3409c8;
    goto label_0x34090c;
    goto label_0x34090c;

label_0x3409e4: ;

label_0x340820: ;
label_0x34082c: ;
label_0x34090c: ;
label_0x3409c8: ;
    return (DYVal)DYVal();
}

// [0x3409e8..0x340be8] // Refs: NSRegularExpression
DYVal hook_or_fn_0x3409e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    double d11 = 0.0, d8 = 0.0;
    *arg1 = 0;
    r1 = hook_or_fn_0x33fc08(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"(?<![0-9.分秒+-])(?:倒计时)?(?:([0-9]{1,3})分)?([0-9]{1,3})秒后(?:随机)?(可抢|开奖)", 0, 0);
    r3 = DYMsg(r1, @selector(length));
    r4 = DYMsg(r2, @selector(matchesInString:options:range:), r1, 0, 0);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r5) goto label_0x340ba4;

label_0x340a90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x340aa8;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x340aa8: ;
    r7 = DYMsg(v8[0], @selector(rangeAtIndex:), 1);
    r8 = DYMsg(v8[0], @selector(rangeAtIndex:), 2);
    r9 = DYMsg(r1, @selector(substringWithRange:), r8);
    r10 = DYMsg(r9, @selector(doubleValue));
    if (r7 >= 9223372036854775807) goto label_0x340b94;
    if (r7 != 9223372036854775807) goto label_0x340afc;
    goto label_0x340b20;
    r11 = DYMsg(r1, @selector(substringWithRange:), r7);
    r12 = DYMsg(r11, @selector(doubleValue));

label_0x340b20: ;
    r13 = DYMsg(v8[0], @selector(rangeAtIndex:), 3);
    r14 = DYMsg(r1, @selector(substringWithRange:), r13);
    r15 = DYMsg(r14, @selector(isEqual:), @"可抢");
    if (v8 > 9218868437227405311) goto label_0x340b68;
    if (d8 != d11) goto label_0x340b94;
    if ((v8 & 1)) goto label_0x340b94;

label_0x340b68: ;
    if ((0 + 1) < r5) goto label_0x340a9c;
    r16 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r16) goto label_0x340a90;
    goto label_0x340bac;

label_0x340b94: ;
    goto label_0x340bb8;

label_0x340ba4: ;
    *arg1 = 0;
    if (stack_chk_guard != arg1) goto label_0x340be4;
    return v30;

label_0x340be4: ;

label_0x340a9c: ;
label_0x340afc: ;
label_0x340bac: ;
label_0x340bb8: ;
    return (DYVal)DYVal();
}

// [0x340be8..0x341054] // Refs: NSArray, NSDictionary, NSJSONSerialization, NSMutableDictionary
DYVal hook_or_fn_0x340be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v4, v5, v8;
    if (!arg0) goto label_0x34102c;
    if (!(*DYVal(v5))) goto label_0x34102c;
    if (v4 > 9) goto label_0x34102c;
    *v5 = ((*DYVal(v5)) - 1);
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x340e04;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x340d6c;

label_0x340ca4: ;

label_0x340ca8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x340cb8;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x340cb8: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x340d54;
    r8 = DYMsg(v8[0], @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(stringByReplacingOccurrencesOfString:withString:), @"_", @"");
    r10 = DYMsg(r9, @selector(stringByReplacingOccurrencesOfString:withString:), @"-", @"");
    r11 = DYMsg(@[@"boxid", @"boxidstr", @"luckyboxid", @"redenvelopeid", @"databoxid", @"databoxidstr", @"roomid", @"roomidstr", @"dataroomid"], @selector(containsObject:), r10);
    if (!r11) goto label_0x340d4c;
    r12 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r13 = DYMsg(r3, @selector(setObject:forKey:), r12, v8[0]);
    if ((0 + 1) < r4) goto label_0x340ca8;
    r14 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r14) goto label_0x340ca4;
    r15 = hook_or_fn_0x33f014(arg0, r12, &local_0xc0, (v29 - 0xe0));
    if (!r15) goto label_0x341024;
    r16 = DYMsg(r15, @selector(count));
    if (!r16) goto label_0x340e8c;
    r17 = DYMsg(r15, @selector(count));
    if (r17 != 1) goto label_0x341024;
    r18 = DYMsg(r15, @selector(containsObject:), arg1);
    if (!r18) goto label_0x341024;
    r19 = hook_or_fn_0x33f014(arg0, r12, arg1, (v29 - 0xe0));
    r20 = DYMsg(r19, @selector(count));
    if (r20 != 1) goto label_0x341020;
    r21 = DYMsg(r19, @selector(containsObject:), arg1);
    if (!r21) goto label_0x341020;
    r22 = hook_or_fn_0x33705c(arg0, r12, arg1, (v29 - 0xe0));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x340dfc;
    r24 = DYMsg(arg0, @selector(containsObject:), r22);
    if ((r24 & 1)) goto label_0x340dfc;
    r25 = DYMsg(arg0, @selector(addObject:), r22);
    goto label_0x341020;
    r26 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, arg0, r26, r22, (v29 - 0xe0));
    if (!(r27 & 1)) goto label_0x34102c;
    r28 = DYMsg(arg0, @selector(count));
    if (r28 hi (*(0 + 1))) goto label_0x34102c;
    r29 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r29) goto label_0x341028;

label_0x340e40: ;
    if ((*DYVal(v8)) == (*(*(0 + 1)))) goto label_0x340e50;
    r30 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x340e50: ;
    r31 = hook_or_fn_0x340be8(v8[0], arg1, r12, arg0);
    if ((0 + 1) < r29) goto label_0x340e44;
    r32 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r32) goto label_0x340e40;
    goto label_0x341028;
    r33 = DYMsg(arg0, @selector(count));
    if (r33 hi (*DYVal(v8))) goto label_0x341024;
    r34 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r34) goto label_0x341020;

label_0x340ed4: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x340ee4;
    r35 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x340ee4: ;
    r36 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r37 = DYMsg((0 + 1)[0xb88], @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r37, v8[0]);
    if (!(r38 & 1)) goto label_0x340fe0;
    r39 = DYMsg((0 + 1)[0xb88], @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r36, r39, v8[0]);
    if (!(r40 & 1)) goto label_0x340fe0;
    r41 = DYMsg(v8[0], @selector(lowercaseString));
    r42 = DYMsg(r41, @selector(stringByReplacingOccurrencesOfString:withString:), @"_", @"");
    r43 = DYMsg(r42, @selector(stringByReplacingOccurrencesOfString:withString:), @"-", @"");
    r44 = DYMsg(@[@"data", @"params", @"initialdata", @"item", @"box", @"extra"], @selector(containsObject:), r43);
    if (!r44) goto label_0x340fd4;
    r45 = DYMsg(r36, @selector(length));
    if (r45 > 0x10000) goto label_0x340fd4;
    r46 = DYMsg(r36, @selector(hasPrefix:), @"{");
    if ((r46 & 1)) goto label_0x340f9c;
    r47 = DYMsg(r36, @selector(hasPrefix:), @"[");
    if (!r47) goto label_0x340fd4;

label_0x340f9c: ;
    r48 = DYMsg(r36, @selector(dataUsingEncoding:), 4);
    r49 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r48, 0, 0);

label_0x340fe0: ;
    r50 = hook_or_fn_0x340be8(r49, arg1);
    if ((0 + 1) < r34) goto label_0x340ed8;
    r51 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r51) goto label_0x340ed4;
    if (stack_chk_guard != v8) goto label_0x341050;
    return arg0;

label_0x341050: ;

label_0x340d4c: ;
label_0x340d54: ;
label_0x340d6c: ;
label_0x340dfc: ;
label_0x340e04: ;
label_0x340e44: ;
label_0x340e8c: ;
label_0x340ed8: ;
label_0x340fd4: ;
label_0x341020: ;
label_0x341024: ;
label_0x341028: ;
label_0x34102c: ;
    return (DYVal)DYVal();
}

// [0x341054..0x3412e4] // Refs: NSDictionary, NSHashTable
DYVal hook_or_fn_0x341054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3410cc;
    r1 = DYMsg(@[@"tap", @"click"], @selector(containsObject:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)));
    if (!r1) goto label_0x3410cc;
    r2 = DYMsg(arg2, @selector(count));
    if (!r2) goto label_0x3410cc;
    r3 = DYMsg(arg2, @selector(count));
    if (r3 > 64) goto label_0x3410cc;
    r4 = DYMsg(arg3, @selector(count));
    if (!r4) goto label_0x3410cc;
    r5 = DYMsg(arg3, @selector(count));
    if (r5 <= 0x4b0) goto label_0x3410f8;

label_0x3410cc: ;
    if (stack_chk_guard != v8) goto label_0x3412e0;
    return 0;

label_0x3410f8: ;
    r6 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r8 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r9 = DYMsg(arg3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r9) goto label_0x341194;

label_0x341160: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x341170;
    r10 = DYCallSDK(objc_enumerationMutation, arg3);

label_0x341170: ;
    r11 = DYMsg(r6, @selector(addObject:), v8[0]);
    if ((0 + 1) < r9) goto label_0x341164;
    r12 = DYMsg(arg3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r12) goto label_0x341160;
    r13 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r13) goto label_0x3411f0;

label_0x3411b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3411c0;
    r14 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x3411c0: ;
    r15 = DYMsg(r6, @selector(containsObject:), v8[0]);
    if (!r15) goto label_0x341298;
    r16 = DYMsg(r7, @selector(addObject:), v8[0]);
    if ((0 + 1) < r13) goto label_0x3411b4;
    r17 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r17) goto label_0x3411b0;

label_0x3411f0: ;

label_0x3411fc: ;
    if (!arg0) goto label_0x3412ac;
    if (0 > 31) goto label_0x3412ac;
    r18 = DYMsg(r6, @selector(containsObject:), arg0);
    if (!r18) goto label_0x3412ac;
    r19 = DYMsg(r8, @selector(containsObject:), arg0);
    if ((r19 & 1)) goto label_0x3412ac;
    r20 = DYMsg(r8, @selector(addObject:), arg0);
    r21 = hook_or_fn_0x336af8(arg0, @"eventSet", arg0);
    if (!r21) goto label_0x341254;
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, arg0);
    if (!(r23 & 1)) goto label_0x3412d8;
    r24 = DYMsg(r21, @selector(objectForKey:), arg1);
    if (r24) goto label_0x3412c0;
    r25 = hook_or_fn_0x336af8(arg0, @"parent", arg1);
    goto label_0x3411fc;

label_0x341298: ;
    goto label_0x3412b0;

label_0x3412ac: ;
    goto label_0x3410d0;
    r26 = DYMsg(r7, @selector(containsObject:), r25);
    goto label_0x3412a4;

label_0x3412d8: ;
    goto label_0x3412a4;

label_0x3412e0: ;

label_0x3410d0: ;
label_0x341164: ;
label_0x341194: ;
label_0x3411b4: ;
label_0x341254: ;
label_0x3412a4: ;
label_0x3412b0: ;
label_0x3412c0: ;
    return (DYVal)DYVal();
}

// [0x3412e4..0x341498] // Refs: NSString
DYVal hook_or_fn_0x3412e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    *arg2 = 0;
    if (!arg0) goto label_0x341488;
    if (!arg0[0x13c]) goto label_0x34143c;
    if (arg0[0x14f] != 1) goto label_0x34143c;
    r1 = DYMsg(arg1, @selector(objectForKey:), @"consumedGiftName");
    r2 = DYMsg(arg1, @selector(objectForKey:), @"box");
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), (arg0 + 0xc0));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if (!r4) goto label_0x341450;
    r5 = DYMsg(arg1, @selector(objectForKey:), @"consumedDiamondCount");
    r6 = DYMsg(r5, @selector(longLongValue));
    if (r6 != 1) goto label_0x34144c;
    r7 = DYMsg(arg1, @selector(objectForKey:), @"consumedGiftCount");
    r8 = DYMsg(r7, @selector(longLongValue));
    if (r8 != 1) goto label_0x341448;
    r9 = DYMsg(arg1, @selector(objectForKey:), @"consumedGiftId");
    r10 = DYMsg(r9, @selector(longLongValue));
    if (r10 < 1) goto label_0x341444;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r1, r11, @"consumedGiftId", v30);
    if (!(r12 & 1)) goto label_0x341444;
    r13 = DYMsg(r1, @selector(length));
    if (!r13) goto label_0x341458;
    *arg2 = 1;
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"红包参与成功 · 已花费 1 钻石（%@ × 1）");
    goto label_0x341484;

label_0x34143c: ;
    goto label_0x341488;

label_0x341458: ;
    if (DYVal(0)[0x150] != 1) goto label_0x34147c;
    goto label_0x341480;

label_0x34147c: ;
    return 0;

label_0x341444: ;
label_0x341448: ;
label_0x34144c: ;
label_0x341450: ;
label_0x341480: ;
label_0x341484: ;
label_0x341488: ;
    return (DYVal)DYVal();
}

// [0x341548..0x3415a4] // Refs: NSHashTable
DYVal hook_or_fn_0x341548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88ed40) goto label_0x34158c;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ed40 = r1;
    r2 = DYMsg(g_data_0x88ed40, @selector(addObject:), arg0);
    return (g_data_0x88ed50)(arg0, arg1, g_data_0x88ed50, arg3);

label_0x34158c: ;
    return (DYVal)DYVal();
}

// [0x3415a4..0x3415e4] // Keys: DYInsDoubleColumnRemoveCopilot
DYVal hook_or_fn_0x3415a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsDoubleColumnRemoveCopilot", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3415d0;
    return 1;

label_0x3415d0: ;
    return (g_data_0x88ed58)(arg0, arg1, g_data_0x88ed58);
}

// [0x3415e4..0x341638] // GlobalBlock struct @ 0x747c00 | Keys: DYInsDoubleColumnRemoveCopilot
DYVal __global_block_invoke_0x3415e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDoubleColumnRemoveCopilot", @"隐藏AI按钮", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x341638, 0, arg3);
    return r1;
}

// [0x341638..0x3416b4] // GlobalBlock struct @ 0x747c20
DYVal __global_block_invoke_0x341638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88ed40, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x34169c;

label_0x341670: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x341680;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(showCopilotView));
    if ((0 + 1) < r2) goto label_0x341674;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x341670;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3416b0;
    return r1;

label_0x3416b0: ;

label_0x341674: ;
label_0x341680: ;
label_0x34169c: ;
    return (DYVal)DYVal();
}

// [0x341838..0x341964] // Refs: NSMutableArray, NSThread, WKWebView
DYVal hook_or_fn_0x341838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x341954;
    if (!r1) goto label_0x341954;
    r2 = hook_or_fn_0x341964(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x34192c;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x341934;
    if (0x7ff == -1) goto label_0x341948;
    r5 = DYMsg(r3, @selector(lastObject));
    r6 = DYMsg(r3, @selector(removeLastObject));
    r7 = hook_or_fn_0x341964(r5, v30, arg0, arg3);
    if (!r7) goto label_0x341920;
    r8 = DYMsg(objc_getClass("WKWebView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r5, r8, arg0, arg3);
    if (!(r9 & 1)) goto label_0x3418e4;
    if (0) goto label_0x341944;
    goto label_0x341920;

label_0x3418e4: ;
    r10 = DYMsg(r5, @selector(subviews));
    r11 = DYMsg(r10, @selector(count));
    if (r11 > 0x7ff) goto label_0x341940;
    r12 = DYMsg(r3, @selector(count));
    r13 = DYMsg(r10, @selector(count));
    if (r12 hi (0x7ff - r13)) goto label_0x341940;
    r14 = DYMsg(r3, @selector(addObjectsFromArray:), r10);
    goto label_0x341890;

label_0x34192c: ;
    goto label_0x341954;
    goto label_0x34194c;

label_0x341948: ;
    return 0;

label_0x341890: ;
label_0x341920: ;
label_0x341934: ;
label_0x341940: ;
label_0x341944: ;
label_0x34194c: ;
label_0x341954: ;
    return (DYVal)DYVal();
}

// [0x341964..0x341a2c]
DYVal hook_or_fn_0x341964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x341a14;
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = DYCallSDK(CGRectIsEmpty, r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x341a14;
    if (!arg0) goto label_0x3419f0;

label_0x3419b8: ;
    if (!64) goto label_0x341a10;
    r4 = DYMsg(arg0, @selector(isHidden));
    if ((r4 & 1)) goto label_0x341a10;
    r5 = DYMsg(arg0, @selector(alpha));
    if (d0 <= d8) goto label_0x341a10;
    r6 = DYMsg(arg0, @selector(superview));
    if (r6) goto label_0x3419b8;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYMsg(arg0, @selector(convertRect:toView:), r1, v3);
    r9 = DYMsg(r1, @selector(bounds));
    r10 = DYCallSDK(CGRectIntersection, r9, r1);
    r11 = DYCallSDK(CGRectIsEmpty, r10, r1);
    goto label_0x341a18;

label_0x341a14: ;
    return 0;

label_0x3419f0: ;
label_0x341a10: ;
label_0x341a18: ;
    return (DYVal)DYVal();
}

// [0x341a2c..0x341d0c] // Refs: DY778REWebPage, NSDictionary, NSThread, NSUUID
DYVal hook_or_fn_0x341a2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x40, local_0x48, local_0x8, local_0x88;
    DYVal stack_chk_guard, v29;
    if (!arg3) goto label_0x341cb0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x341c24;
    r2 = DYMsg(objc_getClass("DY778REWebPage"), @selector(new));
    r3 = DYMsg(r2, @selector(setWebView:), arg0);
    r4 = hook_or_fn_0x341d1c(arg1, arg1, arg0, arg3);
    if (!r4) goto label_0x341ca0;
    r5 = hook_or_fn_0x341d1c(arg2, arg1, arg0, arg3);
    if (!r5) goto label_0x341ca0;
    r6 = hook_or_fn_0x341da4(arg0, arg1, arg0, arg3);
    if (!(r6 & 1)) goto label_0x341ca0;
    r7 = DYMsg(r2, @selector(setBox:), arg1);
    r8 = DYMsg(r2, @selector(setRoom:), arg2);
    r9 = DYMsg(arg0, @selector(URL));
    r10 = DYMsg(r9, @selector(absoluteString));
    r11 = DYMsg(r2, @selector(setDocumentURL:), ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)));
    r12 = DYCallSDK(CACurrentMediaTime, r9, arg1, ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), arg3);
    r13 = DYMsg(r2, @selector(setObservedAt:), ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)));
    r14 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r15 = DYMsg(r14, @selector(UUIDString));
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), &local_0x88, 4);
    r17 = hook_or_fn_0x341e24(r16, arg1, (v29 - 0x78), &local_0x88);
    if (!r17) goto label_0x341cd0;
    *&local_0x40 = /* weak */ arg0;
    r18 = DYMsg(objc_getClass("WKContentWorld"), @selector(worldWithName:), @"DY778RedEnvelopeWeb");
    r19 = DYMsg(arg0, @selector(evaluateJavaScript:inFrame:inContentWorld:completionHandler:), r17, 0, r18, &local_0x8);
    goto label_0x341cdc;
    r20 = DYMsg(arg1, @selector(copy));
    r21 = DYMsg(arg2, @selector(copy));
    r22 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x48, r17, 0);
    goto label_0x341cac;

label_0x341ca0: ;
    r23 = (arg3[0x10])(arg3, r20);
    if (stack_chk_guard != arg3[0x10]) goto label_0x341ce8;
    return arg0;

label_0x341cd0: ;
    r24 = (arg3[0x10])(arg3, r20);
    goto label_0x341cac;

label_0x341ce8: ;
    goto label_0x341cfc;
    goto label_0x341d08;
    r25 = __Unwind_Resume(&local_0x40);

label_0x341c24: ;
label_0x341cac: ;
label_0x341cb0: ;
label_0x341cdc: ;
label_0x341cfc: ;
label_0x341d08: ;
    return (DYVal)DYVal();
}

// [0x341d0c..0x341d1c]
DYVal hook_or_fn_0x341d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x341a2c(v8, arg1, arg2, arg3);
}

// [0x341d1c..0x341da4] // Refs: NSString
DYVal hook_or_fn_0x341d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x341d88;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x341d88;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 > 0x5f) goto label_0x341d88;
    r5 = DYMsg(arg0, @selector(characterAtIndex:), 0);
    if (r5 < 49) goto label_0x341d88;
    r6 = DYMsg(arg0, @selector(characterAtIndex:), 0);
    if (r6 > 57) goto label_0x341d88;
    r7 = DYMsg(arg0, @selector(length));
    if (1 >= r7) goto label_0x341d9c;
    r8 = DYMsg(arg0, @selector(characterAtIndex:), 1);
    if ((r8 - 0x30) < 10) goto label_0x341d68;

label_0x341d88: ;
    return 0;

label_0x341d9c: ;
    goto label_0x341d8c;

label_0x341d68: ;
label_0x341d8c: ;
    return (DYVal)DYVal();
}

// [0x341da4..0x341e24] // Refs: NSThread, UIApplication, WKWebView
DYVal hook_or_fn_0x341da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x341e10;
    r2 = DYMsg(objc_getClass("WKWebView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x341e10;
    r4 = DYMsg(arg0, @selector(isLoading));
    if ((r4 & 1)) goto label_0x341e10;
    r5 = hook_or_fn_0x341964(arg0, r2, arg2, arg3);
    if (!r5) goto label_0x341e10;
    r6 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r7 = DYMsg(r6, @selector(applicationState));
    goto label_0x341e14;

label_0x341e10: ;
    return 0;

label_0x341e14: ;
    return (DYVal)DYVal();
}

// [0x341e24..0x341ef0] // Refs: NSJSONSerialization, NSNumber, NSString
DYVal hook_or_fn_0x341e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(mutableCopy));
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r4 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r3, @"allowOne");
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r1, 0, 0);
    if (!r5) goto label_0x341ed8;
    r6 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r5, 4);
    if (!r6) goto label_0x341ed8;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"(%@)(%@)");
    goto label_0x341edc;

label_0x341ed8: ;
    return 0;

label_0x341edc: ;
    return (DYVal)DYVal();
}

// [0x341ef0..0x3424f4] // Refs: NSArray, NSDictionary, NSNumber
DYVal hook_or_fn_0x341ef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x30, local_0x70, local_0x98, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v30, v8, w8;
    double d0 = 0.0, d8 = 0.0;
    if (arg2) goto label_0x3421a0;
    r1 = DYMsg(arg0[0x20], @selector(cancelled));
    if ((r1 & 1)) goto label_0x3421a0;
    r2 = hook_or_fn_0x341da4(*(arg0 + 0x30), arg1, arg2, v30);
    if (!r2) goto label_0x3421a0;
    r3 = DYCallSDK(CACurrentMediaTime, r2, arg1, arg2, v30);
    r4 = DYMsg(arg0[0x20], @selector(observedAt));
    if ((d8 - d0) > 3) goto label_0x3421a0;
    r5 = DYMsg(arg0[0x20], @selector(documentURL));
    r6 = DYMsg(*(arg0 + 0x30), @selector(URL));
    r7 = DYMsg(r6, @selector(absoluteString));
    r8 = DYMsg(r5, @selector(isEqual:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    if (!r8) goto label_0x342194;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg1, r9, ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), v30);
    if (!(r10 & 1)) goto label_0x3421a0;
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"reason");
    r12 = hook_or_fn_0x3424f4(r11, 128, @"reason", v30);
    r13 = DYMsg(arg0[0x20], @selector(setReason:), ((r12 == 0) ? DYVal(@"invalid-result" ) : DYVal(r12)));
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"errorText");
    r15 = hook_or_fn_0x3424f4(r14, 0x4000, @"errorText", v30);
    r16 = DYMsg(arg0[0x20], @selector(setErrorText:), ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)));
    r17 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"text");
    r18 = hook_or_fn_0x3424f4(r17, 0x8000, @"text", v30);
    r19 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"conditionText");
    r20 = hook_or_fn_0x3424f4(r19, 0x8000, @"conditionText", v30);
    if (r18) goto label_0x3420c4;
    r21 = DYMsg(arg0[0x20], @selector(errorText));

label_0x3420c4: ;
    r22 = DYMsg(arg0[0x20], @selector(setText:), r21);
    if (r18) goto label_0x3420d4;

label_0x3420d4: ;
    r23 = DYMsg(arg0[0x20], @selector(setConditionText:), ((r20 != 0) ? DYVal(r20 ) : DYVal(@"")));
    r24 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"fingerprint");
    r25 = hook_or_fn_0x3424f4(r24, 256, @"fingerprint");
    r26 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"documentToken");
    r27 = hook_or_fn_0x3424f4(r26, 128, @"documentToken");
    r28 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"texts");
    r29 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29, @"texts");
    if (!(r30 & 1)) goto label_0x3421d0;
    r31 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"texts");
    goto label_0x3421d4;

label_0x3421a0: ;
    r32 = DYMsg(arg0[0x20], @selector(setReason:), @"stale-or-unavailable");
    return (r32[0x10])(r32, @"stale-or-unavailable");
    if (stack_chk_guard != r32[0x10]) goto label_0x3424f0;
    return arg1;

label_0x3421d0: ;
    if (!r18) goto label_0x342210;
    if (!r20) goto label_0x342210;
    r33 = DYMsg(r25, @selector(length));
    if (!r33) goto label_0x34220c;
    r34 = DYMsg(r27, @selector(length));
    if (!r34) goto label_0x342210;
    if (!0) goto label_0x342210;
    r35 = DYMsg(0, @selector(count));
    goto label_0x342210;

label_0x34220c: ;

label_0x342210: ;
    r36 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (!r36) goto label_0x342280;

label_0x34223c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34224c;
    r37 = DYCallSDK(objc_enumerationMutation, 0);
    r38 = hook_or_fn_0x3424f4((*DYVal(v8))[0], 0x4000);
    if (!r38) goto label_0x3423a4;
    if ((0 + 1) < r36) goto label_0x342240;
    r39 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (r39) goto label_0x34223c;
    if (!w8) goto label_0x3423b8;
    r40 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"identified");
    r41 = DYMsg(r40, @selector(isEqual:), kCFBooleanTrue);
    if (!r41) goto label_0x3423b4;
    r42 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"complete");
    r43 = DYMsg(r42, @selector(isEqual:), kCFBooleanTrue);
    if (!r43) goto label_0x3424e8;
    r44 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"targets");
    r45 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, @"targets", &local_0xc0);
    if (!(r46 & 1)) goto label_0x3424e0;
    r47 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"targets");
    r48 = DYMsg(r47, @selector(unsignedIntegerValue));
    if (r48 > 0x800) goto label_0x3423b8;
    r49 = DYMsg(arg0[0x20], @selector(setIdentified:), 1);
    r50 = DYMsg(arg0[0x20], @selector(setComplete:), 1);
    r51 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"blocked");
    r52 = DYMsg(r51, @selector(isEqual:), kCFBooleanTrue);
    r53 = DYMsg(arg0[0x20], @selector(setBlocked:), r52);
    r54 = DYMsg(arg0[0x20], @selector(blocked));
    if (!(r54 & 1)) goto label_0x3423dc;
    goto label_0x3423f4;

label_0x3423a4: ;

label_0x3423b8: ;
    return (v0[0x10])();
    goto label_0x3421b8;
    r55 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"targets");
    r56 = DYMsg(r55, @selector(unsignedIntegerValue));

label_0x3423f4: ;
    r57 = DYMsg(arg0[0x20], @selector(setTargets:), v2);
    if ((0 & 1)) goto label_0x342404;

label_0x342404: ;
    r58 = DYMsg(arg0[0x20], @selector(setText:), r18);
    r59 = DYMsg(arg0[0x20], @selector(setConditionText:), r18);
    r60 = DYMsg(arg0[0x20], @selector(setTexts:), 0);
    r61 = DYMsg(arg0[0x20], @selector(setFingerprint:), (*DYVal(v8)));
    r62 = DYMsg(arg0[0x20], @selector(setDocumentToken:), r18);
    r63 = DYMsg(arg0[0x20], @selector(box));
    r64 = DYMsg(arg0[0x20], @selector(room));
    r65 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x70, 5);
    r66 = DYMsg(arg0[0x20], @selector(setBinding:), r65);
    goto label_0x3423b4;

label_0x3424f0: ;

label_0x342194: ;
label_0x3421b8: ;
label_0x3421d4: ;
label_0x342240: ;
label_0x34224c: ;
label_0x342280: ;
label_0x3423b4: ;
label_0x3423dc: ;
label_0x3424e0: ;
label_0x3424e8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778REWebPage

@implementation DY778REWebPage

// [0x3416b4..0x34174c]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778REWebPage")), @selector(init));
    if (!r1) goto label_0x341740;
    *(r1 + 0x18) = @"";
    *(r1 + 0x20) = @"";
    *(r1 + 0x28) = @"";
    *(r1 + 0x30) = @"";
    *(r1 + 0x38) = @"";
    *(r1 + 0x40) = @"";
    *(r1 + 0x48) = @"unavailable";
    *(r1 + 0x50) = @"";
    *(r1 + 0x58) = NSArray0__struct;

label_0x341740: ;
    return r1;
}

// [0x34174c..0x341760]
- (id)webView {
    return self->_webView;
}

// [0x341760..0x341764]
- (void)setWebView:(id)webView {
    self->_webView = webView;
    return;
}

// [0x341764..0x341768]
- (id)box {
    return self->_box;
}

// [0x341768..0x34176c]
- (void)setBox:(id)box {
    self->_box = box;
    return;
}

// [0x34176c..0x341770]
- (id)room {
    return self->_room;
}

// [0x341770..0x341774]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x341774..0x341778]
- (id)text {
    return self->_text;
}

// [0x341778..0x34177c]
- (void)setText:(id)text {
    self->_text = text;
    return;
}

// [0x34177c..0x341780]
- (id)conditionText {
    return self->_conditionText;
}

// [0x341780..0x341784]
- (void)setConditionText:(id)conditionText {
    self->_conditionText = conditionText;
    return;
}

// [0x341784..0x341788]
- (id)fingerprint {
    return self->_fingerprint;
}

// [0x341788..0x34178c]
- (void)setFingerprint:(id)fingerprint {
    self->_fingerprint = fingerprint;
    return;
}

// [0x34178c..0x341790]
- (id)documentToken {
    return self->_documentToken;
}

// [0x341790..0x341794]
- (void)setDocumentToken:(id)documentToken {
    self->_documentToken = documentToken;
    return;
}

// [0x341794..0x341798]
- (id)reason {
    return self->_reason;
}

// [0x341798..0x34179c]
- (void)setReason:(id)reason {
    self->_reason = reason;
    return;
}

// [0x34179c..0x3417a0]
- (id)errorText {
    return self->_errorText;
}

// [0x3417a0..0x3417a4]
- (void)setErrorText:(id)errorText {
    self->_errorText = errorText;
    return;
}

// [0x3417a4..0x3417a8]
- (id)texts {
    return self->_texts;
}

// [0x3417a8..0x3417ac]
- (void)setTexts:(id)texts {
    self->_texts = texts;
    return;
}

// [0x3417ac..0x3417b0]
- (BOOL)identified {
    return self->_identified;
}

// [0x3417b0..0x3417b4]
- (void)setIdentified:(BOOL)identified {
    self->_identified = identified;
    return;
}

// [0x3417b4..0x3417b8]
- (BOOL)complete {
    return self->_complete;
}

// [0x3417b8..0x3417bc]
- (void)setComplete:(BOOL)complete {
    self->_complete = complete;
    return;
}

// [0x3417bc..0x3417c0]
- (BOOL)blocked {
    return self->_blocked;
}

// [0x3417c0..0x3417c4]
- (void)setBlocked:(BOOL)blocked {
    self->_blocked = blocked;
    return;
}

// [0x3417c4..0x3417c8]
- (NSUInteger)targets {
    return self->_targets;
}

// [0x3417c8..0x3417cc]
- (void)setTargets:(NSUInteger)targets {
    self->_targets = targets;
    return;
}

// [0x3417cc..0x3417d0]
- (id)binding {
    return self->_binding;
}

// [0x3417d0..0x3417d4]
- (void)setBinding:(id)binding {
    self->_binding = binding;
    return;
}

// [0x3417d4..0x3417d8]
- (id)documentURL {
    return self->_documentURL;
}

// [0x3417d8..0x3417dc]
- (void)setDocumentURL:(id)documentURL {
    self->_documentURL = documentURL;
    return;
}

// [0x3417dc..0x3417e0]
- (double)observedAt {
    return self->_observedAt;
}

// [0x3417e0..0x3417e4]
- (void)setObservedAt:(double)observedAt {
    self->_observedAt = observedAt;
    return;
}

// [0x3417e4..0x3417e8]
- (BOOL)claimAttempted {
    return self->_claimAttempted;
}

// [0x3417e8..0x3417ec]
- (void)setClaimAttempted:(BOOL)claimAttempted {
    self->_claimAttempted = claimAttempted;
    return;
}

// [0x3417ec..0x3417f0]
- (BOOL)cancelled {
    return self->_cancelled;
}

// [0x3417f0..0x3417f4]
- (void)setCancelled:(BOOL)cancelled {
    self->_cancelled = cancelled;
    return;
}


@end
