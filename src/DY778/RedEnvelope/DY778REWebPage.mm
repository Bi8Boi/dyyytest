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
    r1 = [NSURL class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33e4fc;
    r3 = [(id)arg0 absoluteString];
    goto label_0x33e504;

label_0x33e504: ;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x33e52c;
    r6 = [(id)arg0 length];
    if (!r6) goto label_0x33e52c;
    r7 = [(id)arg0 length];
    if (r7 ls 0x8000) goto label_0x33e550;

label_0x33e52c: ;
    if ((*stack_chk_guard) != v8) goto label_0x33e930;
    return 0;

label_0x33e550: ;
    r8 = [NSURLComponents componentsWithString:arg0];
    r9 = [(id)r8 scheme];
    r10 = [(id)r9 lowercaseString];
    r11 = [(id)r10 isEqual:@"sslocal"];
    if (!r11) goto label_0x33e618;
    r12 = [(id)r8 host];
    r13 = [(id)r12 lowercaseString];
    r14 = [@[@"webcast_lynxview", @"lynxview_popup", @"webcast_redirect", @"luckybox", @"red_envelope"] containsObject:r13];
    if (!r14) goto label_0x33e620;
    r15 = [(id)r8 host];
    r16 = [(id)r15 lowercaseString];
    r17 = [@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"] containsObject:r16];
    if (!(r17 & 1)) goto label_0x33e62c;
    goto label_0x33e624;

label_0x33e620: ;
    goto label_0x33e530;
    r18 = [(id)r8 queryItems];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r19) goto label_0x33e900;

label_0x33e664: ;

label_0x33e668: ;
    if ((*v8) == (*v8)) goto label_0x33e678;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x33e678: ;
    r21 = [v8[0] name];
    r22 = [(id)r21 lowercaseString];
    r23 = [v8[0] value];
    r24 = [(id)r23 lowercaseString];
    r25 = [@[@"entry", @"business", @"business_type"] containsObject:r22];
    if (!r25) goto label_0x33e6f4;
    r26 = [@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"] containsObject:r24];
    if ((r26 & 1)) goto label_0x33e91c;

label_0x33e6f4: ;
    r27 = [(id)r22 isEqual:@"url"];
    if (!r27) goto label_0x33e8d8;
    r28 = [NSURLComponents componentsWithString:r24];
    r29 = [(id)r28 scheme];
    r30 = [@[@"https", @"http"] containsObject:r29];
    if (!r30) goto label_0x33e8c8;
    r31 = [(id)r28 path];
    r32 = [(id)r31 hasSuffix:@"/revenue_short_touch_lynx_douyin/pages/red_packet_v3/template.js"];
    if ((r32 & 1)) goto label_0x33e918;
    r33 = [(id)r28 path];
    r34 = [(id)r33 pathComponents];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b0 count:16];
    if (!r35) goto label_0x33e8c4;

label_0x33e7c0: ;

label_0x33e7c4: ;
    if ((*v8) == (*v8)) goto label_0x33e7e0;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);

label_0x33e7e0: ;
    r37 = [@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"] countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (!r37) goto label_0x33e890;

label_0x33e808: ;
    if ((*v8) == (*v8)) goto label_0x33e81c;
    r38 = DY_SDK_CALL(objc_enumerationMutation, @[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"]);

label_0x33e81c: ;
    r39 = [NSString stringWithFormat:@"_%@_"];
    r40 = [NSString stringWithFormat:@"_%@_"];
    r41 = [(id)r39 containsString:r40];
    if ((r41 & 1)) goto label_0x33e908;
    if ((0 + 1) < r37) goto label_0x33e80c;
    r42 = [@[@"luckybox", @"lucky_box", @"red_envelope", @"redenvelope", @"luckymoney"] countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (r42) goto label_0x33e808;

label_0x33e890: ;
    if ((v9 + 1) < v8) goto label_0x33e7c4;
    r43 = [(0 + 1) countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b0 count:16];
    if (r43) goto label_0x33e7c0;
    if ((r28 + 1) < v8) goto label_0x33e668;
    r44 = [(id)r40 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x33e9e4;
    r3 = [NSURL class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x33e9e4;
    r5 = [NSNumber class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x33e9e4;
    r7 = [NSNull null];
    if (arg0 == r7) goto label_0x33e9b0;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r8, arg2, arg3);
    if (!(r9 & 1)) goto label_0x33e9b8;
    r10 = [(id)arg0 count];
    if (r10) goto label_0x33e9bc;
    goto label_0x33e9e4;
    goto label_0x33e9e4;

label_0x33e9bc: ;
    if (!arg0) goto label_0x33e9e4;
    if (!arg1) goto label_0x33e9e4;
    r11 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be9e);
    if (r11) goto label_0x33e9e4;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be9e, arg1, 1);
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
    r3 = [(id)arg0 expectedSchema];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x33ea64;
    r5 = [(id)arg0 expectedSchema];
    r6 = [(id)r5 isEqual:r1];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be9e, v30, arg3);
    if (!r1) goto label_0x33eb18;
    r2 = hook_or_fn_0x33bd2c(arg1, 0x88be9e, v30, arg3);
    if (!(r2 & 1)) goto label_0x33eb18;
    r3 = [(id)arg1 copy];
    r4 = [&local_0x8 copy];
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
    r1 = [NSThread isMainThread];
    if (!arg1) goto label_0x33ed34;
    if (!r1) goto label_0x33ed34;
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x33ed34;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be9e, v30, arg3);
    if (r4 != arg1) goto label_0x33ed34;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be9d, v30, arg3);
    if (!r5) goto label_0x33ebb4;
    r6 = [(id)r5 manual];
    if (!r6) goto label_0x33ed30;
    r7 = [(id)r5 retired];
    if ((r7 & 1)) goto label_0x33ed30;
    r8 = [(id)arg0 viewIfLoaded];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x33ed28;
    r10 = [(id)arg0 parentViewController];
    if (r10) goto label_0x33ec0c;
    r11 = [(id)arg0 presentingViewController];
    if (!r11) goto label_0x33ec2c;
    r12 = [(id)arg0 isBeingDismissed];
    if ((r12 & 1)) goto label_0x33ec1c;
    r13 = [(id)arg0 isMovingFromParentViewController];
    if (!r13) goto label_0x33ec38;

label_0x33ec1c: ;
    if (!r10) goto label_0x33ec2c;
    goto label_0x33ed28;

label_0x33ec2c: ;
    goto label_0x33ec60;

label_0x33ec38: ;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be9f);
    if (!r10) goto label_0x33ec30;
    if (((r14 == arg1) & 1)) goto label_0x33ed2c;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be9f, arg1, 1);
    r16 = [(id)r5 businessOpen];
    r17 = [(id)r5 manual];
    if (!r17) goto label_0x33ecc4;
    r18 = [(id)r16 manual];
    if (r18 != r5) goto label_0x33ecc4;
    r19 = [(id)r16 setManualController:arg0];
    r20 = [(id)r16 setMounted:1];

label_0x33ecc4: ;
    g_data_0x88ecf0 = 0;
    return (g_data_0x88b750)(0x88b750);
    g_data_0x88b750 = 0;
    r21 = [NSThread isMainThread];
    if (!r21) goto label_0x33ed1c;
    r22 = [DY778RECoordinator shared];
    r23 = [(id)r22 officialContainer:arg0];
    g_data_0x88ecf0 = g_data_0x88ecf0;
    g_data_0x88b750 = g_data_0x88b750;
    return arg0;
    if (w1 != 2) goto label_0x33ed60;
    r24 = DY_SDK_CALL(objc_begin_catch, arg0, arg0);
    r25 = DY_SDK_CALL(objc_end_catch, r24, arg0);
    goto label_0x33ed1c;

label_0x33ed60: ;
    if (w1 != 2) goto label_0x33ed8c;
    r26 = DY_SDK_CALL(objc_begin_catch, r25);
    r27 = hook_or_fn_0x19213c(@"红包路由 / 官方容器观察", 0);
    r28 = DY_SDK_CALL(objc_end_catch, r26, 0);
    goto label_0x33ed20;
    r29 = DY_SDK_CALL(objc_end_catch, r28, 0);
    r30 = DY_SDK_CALL(objc_begin_catch, r28, 0);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    g_data_0x88b750 = g_data_0x88b750;
    r31 = DY_SDK_CALL(objc_exception_rethrow, g_data_0x88ecf0, 0);
    r32 = DY_SDK_CALL(objc_end_catch, r31, 0);
    r33 = __Unwind_Resume(r31, 0);
    r34 = DY_SDK_CALL(objc_terminate, r33, 0);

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
    r1 = DY_SDK_CALL(objc_begin_catch, arg0, arg1, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r2 = DY_SDK_CALL(objc_exception_rethrow, g_data_0x88ecf0, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_end_catch, r2, arg1, arg2, arg3);
    r4 = __Unwind_Resume(r2, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(objc_terminate, r4, arg1, arg2, arg3);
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
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33ef78;
    r3 = [(id)arg0 objCType];
    if (!r3) goto label_0x33eff8;
    if ((*r3) != 0x42) goto label_0x33ef04;
    if (!r3[0x1]) goto label_0x33eff4;
    r4 = [(id)arg0 isEqual:kCFBooleanTrue];
    if ((r4 & 1)) goto label_0x33eff4;
    r5 = [(id)arg0 isEqual:kCFBooleanFalse];
    if ((r5 & 1)) goto label_0x33eff4;
    if ((*r3) != 0x66) goto label_0x33ef60;
    r6 = [(id)arg0 doubleValue];
    if (d1 > d0) goto label_0x33eff8;
    if ((((*r3) > 9218868437227405311) & 1)) goto label_0x33eff8;

label_0x33ef60: ;
    r7 = [(id)arg0 stringValue];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x33eff4;
    r10 = [(id)r7 UTF8String];
    if (!r10) goto label_0x33eff4;
    if (!(*r10)) goto label_0x33eff4;

label_0x33ef9c: ;
    if (v9 == 0x60) goto label_0x33eff4;
    if (!v0[v9]) goto label_0x33efc4;
    if (v0[v9] < 33) goto label_0x33eff4;
    if (v0[v9] == 0x7f) goto label_0x33eff4;
    goto label_0x33ef9c;

label_0x33efc4: ;
    if (w8 == 48) goto label_0x33eff4;
    r11 = [(id)r7 length];
    if (0 >= r11) goto label_0x33f008;
    r12 = [(id)r7 characterAtIndex:0];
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
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x33f0b4;
    r4 = [(id)arg0 length];
    if (r4 hi 0x10000) goto label_0x33f138;
    r5 = [(id)arg0 dataUsingEncoding:4];
    r6 = [NSJSONSerialization JSONObjectWithData:r5 options:0 error:0];
    if (!r6) goto label_0x33f138;

label_0x33f0b4: ;
    r7 = [NSMutableSet set];
    r8 = hook_or_fn_0x33f154(r6, arg1, r7, 0);
    if (!r8) goto label_0x33f114;
    r9 = [NSSet setWithSet:r7];
    goto label_0x33f118;

label_0x33f114: ;
    goto label_0x33f13c;
    goto label_0x33f128;
    goto label_0x33f128;

label_0x33f128: ;
    if (w1 != 1) goto label_0x33f150;
    r10 = DY_SDK_CALL(objc_begin_catch);
    r11 = DY_SDK_CALL(objc_end_catch, r10);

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
    r1 = [NSNull null];
    if (arg0 == r1) goto label_0x33f3fc;
    if (!(*v4)) goto label_0x33f400;
    if (arg3 hi 9) goto label_0x33f400;
    *v4 = ((*v4) - 1);
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x33f3d8;
    r4 = [(id)arg0 count];
    if (r4 hi (*v4)) goto label_0x33f3f4;
    r5 = hook_or_fn_0x33f4c0(arg0, 1, &local_0xc8, arg3);
    if (!r5) goto label_0x33f4b0;
    if (!v24) goto label_0x33f214;
    r6 = [(id)arg2 addObject:v24];
    *v5 = 1;
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x33f38c;

label_0x33f23c: ;

label_0x33f240: ;
    if ((*v8) == (*1)) goto label_0x33f250;
    r8 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x33f250: ;
    r9 = [(id)arg0 objectForKey:v8[0]];
    r10 = [NSString class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, v8[0]);
    if (!(r11 & 1)) goto label_0x33f334;
    r12 = hook_or_fn_0x33f81c(v8[0], r10, v8[0]);
    r13 = [@[@"data", @"params", @"initialdata", @"item", @"box", @"extra"] containsObject:r12];
    if (!r13) goto label_0x33f334;
    r14 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r15 = [(id)r9 stringByTrimmingCharactersInSet:r14];
    r16 = [(id)r15 hasPrefix:@"{"];
    if ((r16 & 1)) goto label_0x33f2e0;
    r17 = [(id)r15 hasPrefix:@"["];
    if (!(r17 & 1)) goto label_0x33f330;
    r18 = [(id)r9 length];
    if (r18 hi 0x10000) goto label_0x33f49c;
    r19 = [(id)r15 dataUsingEncoding:4];
    r20 = [NSJSONSerialization JSONObjectWithData:r19 options:0 error:0];
    if (!r20) goto label_0x33f4a4;
    goto label_0x33f334;
    r21 = [NSDictionary class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, r19, 0);
    if ((r22 & 1)) goto label_0x33f350;
    r23 = [NSArray class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r23, r19, 0);
    if (!(r24 & 1)) goto label_0x33f36c;

label_0x33f350: ;
    r25 = hook_or_fn_0x33f154(r20, arg1, arg2, (r19 + 1));
    if (!(r25 & 1)) goto label_0x33f4a0;
    *v5 = w8;
    if ((0 + 1) < r7) goto label_0x33f240;
    r26 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r26) goto label_0x33f23c;
    if (r19) goto label_0x33f398;
    if ((v6 & 1)) goto label_0x33f3a4;

label_0x33f398: ;
    if ((*v5) != 1) goto label_0x33f3d0;

label_0x33f3a4: ;
    r27 = hook_or_fn_0x33f4c0(arg0, 0, &local_0x70);
    if (!r27) goto label_0x33f4ac;
    if (!v5) goto label_0x33f3cc;
    r28 = [(id)v5 isEqual:arg1];
    if (!r28) goto label_0x33f4ac;

label_0x33f3d0: ;
    goto label_0x33f4b4;
    r29 = [NSArray class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r29);
    if (!(r30 & 1)) goto label_0x33f3fc;
    r31 = [(id)arg0 count];
    if (r31 ls (*v4)) goto label_0x33f424;

label_0x33f3f4: ;
    goto label_0x33f400;

label_0x33f3fc: ;
    if ((*stack_chk_guard) != v8) goto label_0x33f4bc;
    return 1;
    r32 = [(id)arg0 countByEnumeratingWithState:&local_0x30 objects:&local_0xd0 count:16];
    if (!r32) goto label_0x33f488;

label_0x33f440: ;
    if ((*v8) == (*v8)) goto label_0x33f450;
    r33 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x33f450: ;
    r34 = hook_or_fn_0x33f154(v8[0], arg1, arg2, (r27 + 1));
    if (!r34) goto label_0x33f490;
    *v5 = w8;
    if ((0 + 1) < r32) goto label_0x33f444;
    r35 = [(id)arg0 countByEnumeratingWithState:&local_0x30 objects:&local_0xd0 count:16];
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
    r1 = [NSMutableArray array];
    tmp2 = ((arg1 != 0) ? @[@"boxid", @"boxidstr", @"luckyboxid", @"redenvelopeid", @"databoxid", @"databoxidstr"] : @[@"roomid", @"roomidstr", @"dataroomid"]);
    *arg2 = 0;
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x33f72c;

label_0x33f550: ;
    if ((*v8) == g_data_0x7fd9a0) goto label_0x33f560;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x33f560: ;
    r5 = hook_or_fn_0x33f81c(v8[0]);
    r6 = [(id)tmp2 containsObject:r5];
    if (!r6) goto label_0x33f5dc;
    r7 = [(id)arg0 objectForKey:v8[0]];
    r8 = [NSNull null];
    if (r7 == r8) goto label_0x33f5d4;
    r9 = [(id)r7 isEqual:0x801f60];
    if ((r9 & 1)) goto label_0x33f5d4;
    r10 = [(id)r7 isEqual:@"0"];
    if (!(r10 & 1)) goto label_0x33f5e8;
    if ((0 + 1) < r3) goto label_0x33f554;
    goto label_0x33f700;

label_0x33f5e8: ;
    r11 = [(id)r7 isEqual:@""];
    if ((r11 & 1)) goto label_0x33f5d8;
    r12 = [NSDecimalNumber class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r12, @"");
    if (!(r13 & 1)) goto label_0x33f640;
    r14 = [(id)r7 stringValue];
    r15 = hook_or_fn_0x33eec4(r14, r12, @"");
    if (!r15) goto label_0x33f714;
    goto label_0x33f6cc;
    r16 = [NSNumber class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r16, @"");
    if (!(r17 & 1)) goto label_0x33f6b4;
    r18 = [(id)r7 objCType];
    if (!r18) goto label_0x33f6b4;
    if ((*r18) != 0x66) goto label_0x33f6b4;
    r19 = [(id)r7 doubleValue];
    if (d1 > d0) goto label_0x33f714;
    if ((((*r18) > 9218868437227405311) & 1)) goto label_0x33f714;
    if (d0 >= 9.0072e+15) goto label_0x33f6f4;

label_0x33f6b4: ;
    r20 = hook_or_fn_0x33eec4(r7);
    if (!r20) goto label_0x33f714;

label_0x33f6cc: ;
    if (!0) goto label_0x33f6e0;
    r21 = [(id)r20 isEqual:0];
    if (!r21) goto label_0x33f714;
    goto label_0x33f5d8;

label_0x33f6f4: ;
    r22 = [(id)r1 addObject:r7];
    goto label_0x33f5d8;

label_0x33f700: ;
    r23 = [(id)arg0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r23) goto label_0x33f550;
    goto label_0x33f730;
    goto label_0x33f7f0;

label_0x33f72c: ;
    r24 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r24) goto label_0x33f7d0;

label_0x33f758: ;
    if ((*v8) == (*v8)) goto label_0x33f768;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x33f768: ;
    if (!0) goto label_0x33f7e8;
    r26 = [v8[0] objCType];
    if ((*r26) != 0x66) goto label_0x33f798;
    r27 = [0 floatValue];
    goto label_0x33f7a0;

label_0x33f798: ;
    r28 = [(id)v0 doubleValue];
    if (v8 > 9218868437227405311) goto label_0x33f7e8;
    r29 = [v8[0] doubleValue];
    if (d8 != d0) goto label_0x33f7e8;
    if ((0 + 1) < r24) goto label_0x33f75c;
    r30 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r30) goto label_0x33f758;
    *arg2 = 0;
    goto label_0x33f7f0;
    if ((*stack_chk_guard) != arg2) goto label_0x33f818;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33f898;
    r3 = [(id)arg0 lowercaseString];
    r4 = [(id)r3 stringByReplacingOccurrencesOfString:@"_" withString:@""];
    r5 = [(id)r4 stringByReplacingOccurrencesOfString:@"-" withString:@""];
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
    r3 = [NSNull null];

label_0x33f928: ;
    r4 = hook_or_fn_0x336af8(r1, @"textRenderer");
    if (r4) goto label_0x33f960;
    r5 = [NSNull null];

label_0x33f960: ;
    r6 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    if (r4) goto label_0x33f988;

label_0x33f988: ;
    if (r2) goto label_0x33f998;
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x33fa70;

label_0x33f9bc: ;
    if ((*v8) == (*v8)) goto label_0x33f9cc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x33f9cc: ;
    r9 = [@[@"attrStr", @"textStorage"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x230 count:16];
    if (!r9) goto label_0x33fa50;

label_0x33f9ec: ;

label_0x33f9f0: ;
    if ((*v8) == (*v8)) goto label_0x33fa00;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@"attrStr", @"textStorage"]);

label_0x33fa00: ;
    r11 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r12 = hook_or_fn_0x33fc08(r11, v8[0]);
    r13 = [(id)r12 length];
    if (r13) goto label_0x33fbc0;
    if ((0 + 1) < r9) goto label_0x33f9f0;
    r14 = [@[@"attrStr", @"textStorage"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x230 count:16];
    if (r14) goto label_0x33f9ec;
    if ((0 + 1) < r7) goto label_0x33f9c0;
    r15 = [(id)r6 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x33f9bc;
    if ((0 + 1)) goto label_0x33fa98;
    r16 = [NSNull null];

label_0x33fa98: ;
    if (r1) goto label_0x33fabc;
    r17 = [NSNull null];

label_0x33fabc: ;
    r18 = [NSArray arrayWithObjects:&local_0x1a0 count:2];
    if (!r1) goto label_0x33fbe8;
    if (!(0 + 1)) goto label_0x33fbf0;
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x60 objects:&local_0x1b0 count:16];
    if (!r19) goto label_0x33fbf8;

label_0x33fb0c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x33fb1c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x33fb1c: ;
    r21 = [@[@"text", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"] countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (!r21) goto label_0x33fb9c;

label_0x33fb3c: ;
    if ((*v8) == (*v8)) goto label_0x33fb4c;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"text", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"]);

label_0x33fb4c: ;
    r23 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r24 = hook_or_fn_0x33fc08(r23, v8[0]);
    r25 = [(id)r24 length];
    if (r25) goto label_0x33fbc0;
    if ((0 + 1) < r21) goto label_0x33fb40;
    r26 = [@[@"text", @"accessibilityText", @"lynxAccessibilityLabel", @"accessibilityLabel"] countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (r26) goto label_0x33fb3c;
    if ((0 + 1) < r19) goto label_0x33fb10;
    r27 = [(id)r18 countByEnumeratingWithState:&local_0x60 objects:&local_0x1b0 count:16];
    if (r27) goto label_0x33fb0c;

label_0x33fbc0: ;
    if ((*stack_chk_guard) != v8) goto label_0x33fc04;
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
    r1 = [NSAttributedString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33fc48;
    r3 = [(id)arg0 string];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x33fc9c;
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r3 componentsSeparatedByCharactersInSet:r6];
    r8 = [(id)r7 componentsJoinedByString:@""];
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
    r2 = [(id)r1 doubleValue];
    goto label_0x33fd08;

label_0x33fd04: ;

label_0x33fd08: ;
    if (arg0) goto label_0x33fd38;
    r3 = [NSNull null];

label_0x33fd38: ;
    r4 = hook_or_fn_0x336af8(@"meta");
    if (r4) goto label_0x33fd70;
    r5 = [NSNull null];

label_0x33fd70: ;
    r6 = hook_or_fn_0x336af8(arg0, @"info");
    if (r6) goto label_0x33fda8;
    r7 = [NSNull null];

label_0x33fda8: ;
    r8 = [NSArray arrayWithObjects:(v29 - 0xf8) count:3];
    if (r6) goto label_0x33fdd0;
    if (r4) goto label_0x33fddc;
    if (arg0) goto label_0x33fdec;

label_0x33fdec: ;
    r9 = [(id)r8 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x33ff00;

label_0x33fe14: ;

label_0x33fe18: ;
    if ((*v8) == (*v8)) goto label_0x33fe28;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x33fe28: ;
    r11 = [@[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"] countByEnumeratingWithState:&local_0x80 objects:&local_0x188 count:16];
    if (!r11) goto label_0x33fee4;

label_0x33fe54: ;
    if ((*v8) == (*v8[0])) goto label_0x33fe6c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"]);

label_0x33fe6c: ;
    r13 = hook_or_fn_0x336af8(v8[0]);
    r14 = hook_or_fn_0x33fc08(r13, v8[0]);
    r15 = [(id)r14 UTF8String];
    r16 = hook_or_fn_0x3401e0(r15, 0);
    r17 = hook_or_fn_0x340634(r16, 0, r16, 0);
    if ((0 + 1) < r11) goto label_0x33fe58;
    r18 = [@[@"title", @"text", @"titleDesc", @"beforeUnpackDesc"] countByEnumeratingWithState:&local_0x80 objects:&local_0x188 count:16];
    if (r18) goto label_0x33fe54;

label_0x33fee4: ;
    if ((r13 + 1) < v8) goto label_0x33fe18;
    r19 = [(id)r8 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x33fe14;
    r20 = hook_or_fn_0x336af8(arg0, @"descriptionListArray", &local_0xc0, (v29 - 0xe0));
    if (!r20) goto label_0x33ff78;
    r21 = [NSArray class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, &local_0xc0, (v29 - 0xe0));
    if (!(r22 & 1)) goto label_0x33ff54;
    r23 = [(id)r20 count];
    if (r23 < 0x41) goto label_0x33ffc4;

label_0x33ff54: ;
    if ((0 & 1)) goto label_0x3400f8;
    r24 = hook_or_fn_0x340634(0, 0x600000000, 0);
    goto label_0x3400f8;

label_0x33ff78: ;
    r25 = [(id)r1 doubleValue];
    if (d0 <= 0.0) goto label_0x33ff34;
    if (!((0 >> 24) & 1)) goto label_0x33ff34;
    r26 = [NSDictionary class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r26);
    if (!(r27 & 1)) goto label_0x3401d4;
    r28 = [(id)arg0 objectForKey:@"descriptionListArray"];
    goto label_0x33ff34;
    r29 = [(id)r20 countByEnumeratingWithState:&local_0x40 objects:&local_0x108 count:16];
    if (!r29) goto label_0x3400ec;

label_0x33ffe4: ;

label_0x33ffe8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x33fff8;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r20);
    r31 = [NSString class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r31);
    if ((r32 & 1)) goto label_0x34002c;
    r33 = hook_or_fn_0x336af8((*v8)[0], @"text");

label_0x34002c: ;
    r34 = hook_or_fn_0x33fc08();
    if ((r32 & 1)) goto label_0x340044;
    r35 = [(id)r34 length];
    if (!r35) goto label_0x3400ac;
    r36 = hook_or_fn_0x336af8((*v8)[0], @"giftId");
    r37 = hook_or_fn_0x33eec4(r36, @"giftId");
    r38 = [(id)r34 UTF8String];
    r39 = hook_or_fn_0x3401e0(r38, (r37 == 0));
    goto label_0x3400b8;

label_0x3400b8: ;
    r40 = hook_or_fn_0x340634();
    if ((0 + 1) < r29) goto label_0x33ffe8;
    r41 = [(id)r20 countByEnumeratingWithState:&local_0x40 objects:&local_0x108 count:16];
    if (r41) goto label_0x33ffe4;

label_0x3400f8: ;
    r42 = hook_or_fn_0x33705c((r37 == 0));
    r43 = [(id)r42 UTF8String];
    r44 = hook_or_fn_0x3401e0(r43, 1);
    r45 = hook_or_fn_0x340634(r44, v1, r44, 1);
    if ((v8 == 0) != 1) goto label_0x340168;
    if (!(0 + 1)) goto label_0x34017c;
    r46 = [(0 + 1) doubleValue];
    goto label_0x340180;

label_0x340168: ;
    goto label_0x340190;

label_0x34017c: ;

label_0x340180: ;
    if ((*stack_chk_guard) != v8) goto label_0x3401dc;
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
    if (!(*arg0)) goto label_0x340270;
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
    r26 = DY_SDK_CALL(strstr, arg0, "付费");
    if (r26) goto label_0x340494;
    r27 = DY_SDK_CALL(strstr, arg0, "支付");
    if (r27) goto label_0x340494;
    r28 = DY_SDK_CALL(strstr, arg0, "充值");
    if (r28) goto label_0x340494;
    r29 = DY_SDK_CALL(strstr, arg0, "送礼");
    if (r29) goto label_0x340494;
    r30 = DY_SDK_CALL(strstr, arg0, "消耗");
    if (r30) goto label_0x340494;
    r31 = DY_SDK_CALL(strstr, arg0, "扣除");
    if (r31) goto label_0x340494;
    r32 = DY_SDK_CALL(strstr, arg0, "购买");
    if (r32) goto label_0x340494;
    r33 = DY_SDK_CALL(strstr, arg0, "花费");
    if (r33) goto label_0x340494;
    r34 = DY_SDK_CALL(strstr, arg0, "开通");
    if (r34) goto label_0x340494;
    r35 = DY_SDK_CALL(strstr, arg0, "送小心心");
    if (r35) goto label_0x340494;
    r36 = DY_SDK_CALL(strstr, arg0, "送人气票");
    if (r36) goto label_0x340494;
    r37 = DY_SDK_CALL(strstr, arg0, "赠送人气票");
    if (!r37) goto label_0x3404a0;
    goto label_0x340278;
    r38 = DY_SDK_CALL(strstr, arg0, "需");
    if (!r38) goto label_0x3404d0;
    r39 = DY_SDK_CALL(strstr, arg0, "钻");
    if (r39) goto label_0x340494;
    r40 = DY_SDK_CALL(strstr, arg0, "抖币");
    if (r40) goto label_0x340494;
    r41 = DY_SDK_CALL(strstr, arg0, "人气票");
    if (r41) goto label_0x340494;
    r42 = DY_SDK_CALL(strstr, arg0, "粉丝");
    if (r42) goto label_0x3404e0;
    r43 = DY_SDK_CALL(strstr, arg0, "灯牌");
    if (!r43) goto label_0x3404ec;
    goto label_0x340278;
    r44 = DY_SDK_CALL(strstr, arg0, "关注");
    if (!r44) goto label_0x340530;
    if (!(arg1 & 1)) goto label_0x340504;
    goto label_0x340278;
    r45 = hook_or_fn_0x3406c8(arg0, "关注");
    if ((r45 & 1)) goto label_0x340530;
    r46 = hook_or_fn_0x3406c8(arg0, "已关注");
    if ((r46 & 1)) goto label_0x340530;
    r47 = hook_or_fn_0x3406c8(arg0, "+关注");
    if (!r47) goto label_0x3404f8;
    r48 = DY_SDK_CALL(strstr, arg0, "任务");
    if (r48) goto label_0x340580;
    r49 = DY_SDK_CALL(strstr, arg0, "分享");
    if (r49) goto label_0x340580;
    r50 = DY_SDK_CALL(strstr, arg0, "评论");
    if (r50) goto label_0x340580;
    r51 = DY_SDK_CALL(strstr, arg0, "口令");
    if (r51) goto label_0x340580;
    r52 = DY_SDK_CALL(strstr, arg0, "观看满");
    if (r52) goto label_0x340580;
    r53 = DY_SDK_CALL(strstr, arg0, "邀请");
    if (!r53) goto label_0x34058c;
    goto label_0x340278;

label_0x34058c: ;
    if ((arg1 & 1)) goto label_0x340628;
    r54 = DY_SDK_CALL(strstr, arg0, "条件");
    if (r54) goto label_0x340628;
    r55 = DY_SDK_CALL(strstr, arg0, "规则");
    if (r55) goto label_0x340628;
    r56 = DY_SDK_CALL(strstr, arg0, "要求");
    if (r56) goto label_0x340628;
    r57 = DY_SDK_CALL(strstr, arg0, "需要");
    if (r57) goto label_0x340628;
    r58 = DY_SDK_CALL(strstr, arg0, "非免费");
    if (r58) goto label_0x340628;
    r59 = DY_SDK_CALL(strstr, arg0, "不免费");
    if (r59) goto label_0x340628;
    r60 = DY_SDK_CALL(strstr, arg0, "登录");
    if (r60) goto label_0x340628;
    r61 = DY_SDK_CALL(strstr, arg0, "验证");
    if (r61) goto label_0x340628;
    r62 = DY_SDK_CALL(strstr, arg0, "认证");
    if (r62) goto label_0x340628;
    r63 = DY_SDK_CALL(strstr, arg0, "绑定");
    if (r63) goto label_0x340628;
    r64 = DY_SDK_CALL(strstr, arg0, "门槛");
    if (r64) goto label_0x340628;
    r65 = DY_SDK_CALL(strstr, arg0, "等级");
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
    if (!((v9 != 6) ? 0 : w9)) goto label_0x340684;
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
    r1 = DY_SDK_CALL(strcmp, arg0, arg1, arg2, arg3);

label_0x3406e0: ;
    return v0;
}

// [0x3406e4..0x3407c4]
DYVal hook_or_fn_0x3406e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if (!arg0) goto label_0x3407ac;
    if ((*arg0) != 0xe6) goto label_0x340714;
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
    r2 = [@[@"网络异常", @"网络错误", @"网络出错", @"网络不给力", @"网络连接失败", @"网络连接已断开", @"网络连接异常", @"网络请求失败", @"网络请求超时", @"请求超时", @"加载失败", @"加载出错"] countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r2) goto label_0x34084c;

label_0x34081c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x34082c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"网络异常", @"网络错误", @"网络出错", @"网络不给力", @"网络连接失败", @"网络连接已断开", @"网络连接异常", @"网络请求失败", @"网络请求超时", @"请求超时", @"加载失败", @"加载出错"]);
    r4 = [(id)r1 containsString:(*v8)[0]];
    if ((r4 & 1)) goto label_0x34090c;
    if ((0 + 1) < r2) goto label_0x340820;
    r5 = [@[@"网络异常", @"网络错误", @"网络出错", @"网络不给力", @"网络连接失败", @"网络连接已断开", @"网络连接异常", @"网络请求失败", @"网络请求超时", @"请求超时", @"加载失败", @"加载出错"] countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r5) goto label_0x34081c;

label_0x34084c: ;
    r6 = [(id)r1 containsString:@"擦肩而过"];
    if ((r6 & 1)) goto label_0x34089c;
    r7 = [(id)r1 containsString:@"未中奖"];
    if ((r7 & 1)) goto label_0x34089c;
    r8 = [(id)r1 containsString:@"没有中奖"];
    if ((r8 & 1)) goto label_0x34089c;
    r9 = [(id)r1 containsString:@"未抢到"];
    if ((r9 & 1)) goto label_0x34089c;
    r10 = [(id)r1 containsString:@"没有抢到"];
    if (!(r10 & 1)) goto label_0x340938;

label_0x34089c: ;

label_0x3408a0: ;
    r11 = [(id)r1 containsString:@"已抢到"];
    if ((r11 & 1)) goto label_0x340900;
    r12 = [(id)r1 containsString:@"奖励已放入礼物背包"];
    if ((r12 & 1)) goto label_0x340900;
    r13 = [(id)r1 containsString:@"恭喜获得"];
    if ((r13 & 1)) goto label_0x340900;
    r14 = [(id)r1 containsString:@"恭喜你获得"];
    if ((r14 & 1)) goto label_0x340900;
    r15 = [(id)r1 containsString:@"恭喜抢到"];
    if ((r15 & 1)) goto label_0x340900;
    r16 = [(id)r1 containsString:@"恭喜中奖"];
    if (!r16) goto label_0x34094c;

label_0x340900: ;
    if ((*stack_chk_guard) != 4) goto label_0x3409e4;
    return ((1 != 0) ? 0 : 4);

label_0x340938: ;
    r17 = [(id)r1 containsString:@"未能抢到"];
    goto label_0x3408a0;

label_0x34094c: ;
    r18 = [(id)r1 containsString:@"恭喜你中奖"];
    if ((r18 & 1)) goto label_0x34090c;
    r19 = [(id)r1 containsString:@"已抢光"];
    if (!(r19 & 1)) goto label_0x340980;
    goto label_0x34090c;

label_0x340980: ;
    r20 = [(id)r1 containsString:@"被抢光"];
    if ((v8 & 1)) goto label_0x34090c;
    r21 = hook_or_fn_0x3409e8(r1, &local_0xf, @"被抢光");
    r22 = [(id)r1 containsString:@"等待开奖"];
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
    r2 = [NSRegularExpression regularExpressionWithPattern:@"(?<![0-9.分秒+-])(?:倒计时)?(?:([0-9]{1,3})分)?([0-9]{1,3})秒后(?:随机)?(可抢|开奖)" options:0 error:0];
    r3 = [(id)r1 length];
    r4 = [(id)r2 matchesInString:r1 options:0 range:0];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r5) goto label_0x340ba4;

label_0x340a90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x340aa8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x340aa8: ;
    r7 = [v8[0] rangeAtIndex:1];
    r8 = [v8[0] rangeAtIndex:2];
    r9 = [(id)r1 substringWithRange:r8];
    r10 = [(id)r9 doubleValue];
    if (r7 >= 9223372036854775807) goto label_0x340b94;
    if (r7 != 9223372036854775807) goto label_0x340afc;
    goto label_0x340b20;
    r11 = [(id)r1 substringWithRange:r7];
    r12 = [(id)r11 doubleValue];

label_0x340b20: ;
    r13 = [v8[0] rangeAtIndex:3];
    r14 = [(id)r1 substringWithRange:r13];
    r15 = [(id)r14 isEqual:@"可抢"];
    if (v8 > 9218868437227405311) goto label_0x340b68;
    if (d8 != d11) goto label_0x340b94;
    if ((v8 & 1)) goto label_0x340b94;

label_0x340b68: ;
    if ((0 + 1) < r5) goto label_0x340a9c;
    r16 = [(id)r4 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r16) goto label_0x340a90;
    goto label_0x340bac;

label_0x340b94: ;
    goto label_0x340bb8;

label_0x340ba4: ;
    *arg1 = 0;
    if ((*stack_chk_guard) != arg1) goto label_0x340be4;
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
    if (!(*v5)) goto label_0x34102c;
    if (v4 hi 9) goto label_0x34102c;
    *v5 = ((*v5) - 1);
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x340e04;
    r3 = [NSMutableDictionary dictionary];
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x340d6c;

label_0x340ca4: ;

label_0x340ca8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x340cb8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x340cb8: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x340d54;
    r8 = [v8[0] lowercaseString];
    r9 = [(id)r8 stringByReplacingOccurrencesOfString:@"_" withString:@""];
    r10 = [(id)r9 stringByReplacingOccurrencesOfString:@"-" withString:@""];
    r11 = [@[@"boxid", @"boxidstr", @"luckyboxid", @"redenvelopeid", @"databoxid", @"databoxidstr", @"roomid", @"roomidstr", @"dataroomid"] containsObject:r10];
    if (!r11) goto label_0x340d4c;
    r12 = [(id)arg0 objectForKey:v8[0]];
    r13 = [(id)r3 setObject:r12 forKey:v8[0]];
    if ((0 + 1) < r4) goto label_0x340ca8;
    r14 = [(id)arg0 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r14) goto label_0x340ca4;
    r15 = hook_or_fn_0x33f014(arg0, r12, &local_0xc0, (v29 - 0xe0));
    if (!r15) goto label_0x341024;
    r16 = [(id)r15 count];
    if (!r16) goto label_0x340e8c;
    r17 = [(id)r15 count];
    if (r17 != 1) goto label_0x341024;
    r18 = [(id)r15 containsObject:arg1];
    if (!r18) goto label_0x341024;
    r19 = hook_or_fn_0x33f014(arg0, r12, arg1, (v29 - 0xe0));
    r20 = [(id)r19 count];
    if (r20 != 1) goto label_0x341020;
    r21 = [(id)r19 containsObject:arg1];
    if (!r21) goto label_0x341020;
    r22 = hook_or_fn_0x33705c(arg0, r12, arg1, (v29 - 0xe0));
    r23 = [(id)r22 length];
    if (!r23) goto label_0x340dfc;
    r24 = [(id)arg0 containsObject:r22];
    if ((r24 & 1)) goto label_0x340dfc;
    r25 = [(id)arg0 addObject:r22];
    goto label_0x341020;
    r26 = [NSArray class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r26, r22, (v29 - 0xe0));
    if (!(r27 & 1)) goto label_0x34102c;
    r28 = [(id)arg0 count];
    if (r28 hi (*(0 + 1))) goto label_0x34102c;
    r29 = [(id)arg0 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r29) goto label_0x341028;

label_0x340e40: ;
    if ((*v8) == (*(*(0 + 1)))) goto label_0x340e50;
    r30 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x340e50: ;
    r31 = hook_or_fn_0x340be8(v8[0], arg1, r12, arg0);
    if ((0 + 1) < r29) goto label_0x340e44;
    r32 = [(id)arg0 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r32) goto label_0x340e40;
    goto label_0x341028;
    r33 = [(id)arg0 count];
    if (r33 hi (*v8)) goto label_0x341024;
    r34 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r34) goto label_0x341020;

label_0x340ed4: ;
    if ((*v8) == (*(*v8))) goto label_0x340ee4;
    r35 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x340ee4: ;
    r36 = [(id)arg0 objectForKey:v8[0]];
    r37 = [(0 + 1)[0xb88] class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r37, v8[0]);
    if (!(r38 & 1)) goto label_0x340fe0;
    r39 = [(0 + 1)[0xb88] class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r39, v8[0]);
    if (!(r40 & 1)) goto label_0x340fe0;
    r41 = [v8[0] lowercaseString];
    r42 = [(id)r41 stringByReplacingOccurrencesOfString:@"_" withString:@""];
    r43 = [(id)r42 stringByReplacingOccurrencesOfString:@"-" withString:@""];
    r44 = [@[@"data", @"params", @"initialdata", @"item", @"box", @"extra"] containsObject:r43];
    if (!r44) goto label_0x340fd4;
    r45 = [(id)r36 length];
    if (r45 hi 0x10000) goto label_0x340fd4;
    r46 = [(id)r36 hasPrefix:@"{"];
    if ((r46 & 1)) goto label_0x340f9c;
    r47 = [(id)r36 hasPrefix:@"["];
    if (!r47) goto label_0x340fd4;

label_0x340f9c: ;
    r48 = [(id)r36 dataUsingEncoding:4];
    r49 = [NSJSONSerialization JSONObjectWithData:r48 options:0 error:0];

label_0x340fe0: ;
    r50 = hook_or_fn_0x340be8(r49, arg1);
    if ((0 + 1) < r34) goto label_0x340ed8;
    r51 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r51) goto label_0x340ed4;
    if ((*stack_chk_guard) != v8) goto label_0x341050;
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
    r1 = [@[@"tap", @"click"] containsObject:((arg1 == 0) ? @"" : arg1)];
    if (!r1) goto label_0x3410cc;
    r2 = [(id)arg2 count];
    if (!r2) goto label_0x3410cc;
    r3 = [(id)arg2 count];
    if (r3 hi 64) goto label_0x3410cc;
    r4 = [(id)arg3 count];
    if (!r4) goto label_0x3410cc;
    r5 = [(id)arg3 count];
    if (r5 ls 0x4b0) goto label_0x3410f8;

label_0x3410cc: ;
    if ((*stack_chk_guard) != v8) goto label_0x3412e0;
    return 0;

label_0x3410f8: ;
    r6 = [NSHashTable hashTableWithOptions:512];
    r7 = [NSHashTable hashTableWithOptions:512];
    r8 = [NSHashTable hashTableWithOptions:512];
    r9 = [(id)arg3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x341194;

label_0x341160: ;
    if ((*v8) == (*v8)) goto label_0x341170;
    r10 = DY_SDK_CALL(objc_enumerationMutation, arg3);

label_0x341170: ;
    r11 = [(id)r6 addObject:v8[0]];
    if ((0 + 1) < r9) goto label_0x341164;
    r12 = [(id)arg3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x341160;
    r13 = [(id)arg2 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r13) goto label_0x3411f0;

label_0x3411b0: ;
    if ((*v8) == (*v8)) goto label_0x3411c0;
    r14 = DY_SDK_CALL(objc_enumerationMutation, arg2);

label_0x3411c0: ;
    r15 = [(id)r6 containsObject:v8[0]];
    if (!r15) goto label_0x341298;
    r16 = [(id)r7 addObject:v8[0]];
    if ((0 + 1) < r13) goto label_0x3411b4;
    r17 = [(id)arg2 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r17) goto label_0x3411b0;

label_0x3411f0: ;

label_0x3411fc: ;
    if (!arg0) goto label_0x3412ac;
    if (0 hi 31) goto label_0x3412ac;
    r18 = [(id)r6 containsObject:arg0];
    if (!r18) goto label_0x3412ac;
    r19 = [(id)r8 containsObject:arg0];
    if ((r19 & 1)) goto label_0x3412ac;
    r20 = [(id)r8 addObject:arg0];
    r21 = hook_or_fn_0x336af8(arg0, @"eventSet", arg0);
    if (!r21) goto label_0x341254;
    r22 = [NSDictionary class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, arg0);
    if (!(r23 & 1)) goto label_0x3412d8;
    r24 = [(id)r21 objectForKey:arg1];
    if (r24) goto label_0x3412c0;
    r25 = hook_or_fn_0x336af8(arg0, @"parent", arg1);
    goto label_0x3411fc;

label_0x341298: ;
    goto label_0x3412b0;

label_0x3412ac: ;
    goto label_0x3410d0;
    r26 = [(id)r7 containsObject:r25];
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
    r1 = [(id)arg1 objectForKey:@"consumedGiftName"];
    r2 = [(id)arg1 objectForKey:@"box"];
    r3 = [NSString stringWithUTF8String:(arg0 + 0xc0)];
    r4 = [(id)r2 isEqual:r3];
    if (!r4) goto label_0x341450;
    r5 = [(id)arg1 objectForKey:@"consumedDiamondCount"];
    r6 = [(id)r5 longLongValue];
    if (r6 != 1) goto label_0x34144c;
    r7 = [(id)arg1 objectForKey:@"consumedGiftCount"];
    r8 = [(id)r7 longLongValue];
    if (r8 != 1) goto label_0x341448;
    r9 = [(id)arg1 objectForKey:@"consumedGiftId"];
    r10 = [(id)r9 longLongValue];
    if (r10 < 1) goto label_0x341444;
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r11, @"consumedGiftId", v30);
    if (!(r12 & 1)) goto label_0x341444;
    r13 = [(id)r1 length];
    if (!r13) goto label_0x341458;
    *arg2 = 1;
    r14 = [NSString stringWithFormat:@"红包参与成功 · 已花费 1 钻石（%@ × 1）"];
    goto label_0x341484;

label_0x34143c: ;
    goto label_0x341488;

label_0x341458: ;
    if (0[0x150] != 1) goto label_0x34147c;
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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88ed40 = r1;
    r2 = [(id)g_data_0x88ed40 addObject:arg0];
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
    r1 = [(id)g_data_0x88ed40 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x34169c;

label_0x341670: ;
    if ((*v8) == g_data_0x88e000) goto label_0x341680;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] showCopilotView];
    if ((0 + 1) < r2) goto label_0x341674;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x341670;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3416b0;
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
    r1 = [NSThread isMainThread];
    if (!arg0) goto label_0x341954;
    if (!r1) goto label_0x341954;
    r2 = hook_or_fn_0x341964(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x34192c;
    r3 = [NSMutableArray arrayWithObject:arg0];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x341934;
    if (0x7ff == -1) goto label_0x341948;
    r5 = [(id)r3 lastObject];
    r6 = [(id)r3 removeLastObject];
    r7 = hook_or_fn_0x341964(r5, v30, arg0, arg3);
    if (!r7) goto label_0x341920;
    r8 = [WKWebView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r8, arg0, arg3);
    if (!(r9 & 1)) goto label_0x3418e4;
    if (0) goto label_0x341944;
    goto label_0x341920;

label_0x3418e4: ;
    r10 = [(id)r5 subviews];
    r11 = [(id)r10 count];
    if (r11 hi 0x7ff) goto label_0x341940;
    r12 = [(id)r3 count];
    r13 = [(id)r10 count];
    if (r12 hi (0x7ff - r13)) goto label_0x341940;
    r14 = [(id)r3 addObjectsFromArray:r10];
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
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x341a14;
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectIsEmpty, r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x341a14;
    if (!arg0) goto label_0x3419f0;

label_0x3419b8: ;
    if (!64) goto label_0x341a10;
    r4 = [(id)arg0 isHidden];
    if ((r4 & 1)) goto label_0x341a10;
    r5 = [(id)arg0 alpha];
    if (d0 ls d8) goto label_0x341a10;
    r6 = [(id)arg0 superview];
    if (r6) goto label_0x3419b8;
    r7 = [(id)arg0 bounds];
    r8 = [(id)arg0 convertRect:r1 toView:v3];
    r9 = [(id)r1 bounds];
    r10 = DY_SDK_CALL(CGRectIntersection, r9, r1);
    r11 = DY_SDK_CALL(CGRectIsEmpty, r10, r1);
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x341c24;
    r2 = [DY778REWebPage new];
    r3 = [(id)r2 setWebView:arg0];
    r4 = hook_or_fn_0x341d1c(arg1, arg1, arg0, arg3);
    if (!r4) goto label_0x341ca0;
    r5 = hook_or_fn_0x341d1c(arg2, arg1, arg0, arg3);
    if (!r5) goto label_0x341ca0;
    r6 = hook_or_fn_0x341da4(arg0, arg1, arg0, arg3);
    if (!(r6 & 1)) goto label_0x341ca0;
    r7 = [(id)r2 setBox:arg1];
    r8 = [(id)r2 setRoom:arg2];
    r9 = [(id)arg0 URL];
    r10 = [(id)r9 absoluteString];
    r11 = [(id)r2 setDocumentURL:((r10 == 0) ? @"" : r10)];
    r12 = DY_SDK_CALL(CACurrentMediaTime, r9, arg1, ((r10 == 0) ? @"" : r10), arg3);
    r13 = [(id)r2 setObservedAt:((r10 == 0) ? @"" : r10)];
    r14 = [NSUUID UUID];
    r15 = [(id)r14 UUIDString];
    r16 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:&local_0x88 count:4];
    r17 = hook_or_fn_0x341e24(r16, arg1, (v29 - 0x78), &local_0x88);
    if (!r17) goto label_0x341cd0;
    *&local_0x40 = /* weak */ arg0;
    r18 = [WKContentWorld worldWithName:@"DY778RedEnvelopeWeb"];
    r19 = [(id)arg0 evaluateJavaScript:r17 inFrame:0 inContentWorld:r18 completionHandler:&local_0x8];
    goto label_0x341cdc;
    r20 = [(id)arg1 copy];
    r21 = [(id)arg2 copy];
    r22 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x48, r17, 0);
    goto label_0x341cac;

label_0x341ca0: ;
    r23 = (arg3[0x10])(arg3, r20);
    if ((*stack_chk_guard) != arg3[0x10]) goto label_0x341ce8;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x341d88;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x341d88;
    r4 = [(id)arg0 length];
    if (r4 hi 0x5f) goto label_0x341d88;
    r5 = [(id)arg0 characterAtIndex:0];
    if (r5 < 49) goto label_0x341d88;
    r6 = [(id)arg0 characterAtIndex:0];
    if (r6 hi 57) goto label_0x341d88;
    r7 = [(id)arg0 length];
    if (1 >= r7) goto label_0x341d9c;
    r8 = [(id)arg0 characterAtIndex:1];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x341e10;
    r2 = [WKWebView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x341e10;
    r4 = [(id)arg0 isLoading];
    if ((r4 & 1)) goto label_0x341e10;
    r5 = hook_or_fn_0x341964(arg0, r2, arg2, arg3);
    if (!r5) goto label_0x341e10;
    r6 = UIApplication.sharedApplication;
    r7 = [(id)r6 applicationState];
    goto label_0x341e14;

label_0x341e10: ;
    return 0;

label_0x341e14: ;
    return (DYVal)DYVal();
}

// [0x341e24..0x341ef0] // Refs: NSJSONSerialization, NSNumber, NSString
DYVal hook_or_fn_0x341e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg0 mutableCopy];
    r2 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", arg1, arg2, arg3);
    r3 = [NSNumber numberWithBool:r2];
    r4 = [(id)r1 setObject:r3 forKeyedSubscript:@"allowOne"];
    r5 = [NSJSONSerialization dataWithJSONObject:r1 options:0 error:0];
    if (!r5) goto label_0x341ed8;
    r6 = [[NSString alloc] initWithData:r5 encoding:4];
    if (!r6) goto label_0x341ed8;
    r7 = [NSString stringWithFormat:@"(%@)(%@)"];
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
    r1 = [arg0[0x20] cancelled];
    if ((r1 & 1)) goto label_0x3421a0;
    r2 = hook_or_fn_0x341da4(*(arg0 + 0x30), arg1, arg2, v30);
    if (!r2) goto label_0x3421a0;
    r3 = DY_SDK_CALL(CACurrentMediaTime, r2, arg1, arg2, v30);
    r4 = [arg0[0x20] observedAt];
    if ((d8 - d0) > 3) goto label_0x3421a0;
    r5 = [arg0[0x20] documentURL];
    r6 = [(id)*(arg0 + 0x30) URL];
    r7 = [(id)r6 absoluteString];
    r8 = [(id)r5 isEqual:((r7 == 0) ? @"" : r7)];
    if (!r8) goto label_0x342194;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r9, ((r7 == 0) ? @"" : r7), v30);
    if (!(r10 & 1)) goto label_0x3421a0;
    r11 = [(id)arg1 objectForKeyedSubscript:@"reason"];
    r12 = hook_or_fn_0x3424f4(r11, 128, @"reason", v30);
    r13 = [arg0[0x20] setReason:((r12 == 0) ? @"invalid-result" : r12)];
    r14 = [(id)arg1 objectForKeyedSubscript:@"errorText"];
    r15 = hook_or_fn_0x3424f4(r14, 0x4000, @"errorText", v30);
    r16 = [arg0[0x20] setErrorText:((r15 == 0) ? @"" : r15)];
    r17 = [(id)arg1 objectForKeyedSubscript:@"text"];
    r18 = hook_or_fn_0x3424f4(r17, 0x8000, @"text", v30);
    r19 = [(id)arg1 objectForKeyedSubscript:@"conditionText"];
    r20 = hook_or_fn_0x3424f4(r19, 0x8000, @"conditionText", v30);
    if (r18) goto label_0x3420c4;
    r21 = [arg0[0x20] errorText];

label_0x3420c4: ;
    r22 = [arg0[0x20] setText:r21];
    if (r18) goto label_0x3420d4;

label_0x3420d4: ;
    r23 = [arg0[0x20] setConditionText:((r20 != 0) ? r20 : @"")];
    r24 = [(id)arg1 objectForKeyedSubscript:@"fingerprint"];
    r25 = hook_or_fn_0x3424f4(r24, 256, @"fingerprint");
    r26 = [(id)arg1 objectForKeyedSubscript:@"documentToken"];
    r27 = hook_or_fn_0x3424f4(r26, 128, @"documentToken");
    r28 = [(id)arg1 objectForKeyedSubscript:@"texts"];
    r29 = [NSArray class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r29, @"texts");
    if (!(r30 & 1)) goto label_0x3421d0;
    r31 = [(id)arg1 objectForKeyedSubscript:@"texts"];
    goto label_0x3421d4;

label_0x3421a0: ;
    r32 = [arg0[0x20] setReason:@"stale-or-unavailable"];
    return (r32[0x10])(r32, @"stale-or-unavailable");
    if ((*stack_chk_guard) != r32[0x10]) goto label_0x3424f0;
    return arg1;

label_0x3421d0: ;
    if (!r18) goto label_0x342210;
    if (!r20) goto label_0x342210;
    r33 = [(id)r25 length];
    if (!r33) goto label_0x34220c;
    r34 = [(id)r27 length];
    if (!r34) goto label_0x342210;
    if (!0) goto label_0x342210;
    r35 = [0 count];
    goto label_0x342210;

label_0x34220c: ;

label_0x342210: ;
    r36 = [0 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (!r36) goto label_0x342280;

label_0x34223c: ;
    if ((*v8) == (*v8)) goto label_0x34224c;
    r37 = DY_SDK_CALL(objc_enumerationMutation, 0);
    r38 = hook_or_fn_0x3424f4((*v8)[0], 0x4000);
    if (!r38) goto label_0x3423a4;
    if ((0 + 1) < r36) goto label_0x342240;
    r39 = [0 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (r39) goto label_0x34223c;
    if (!w8) goto label_0x3423b8;
    r40 = [(id)arg1 objectForKeyedSubscript:@"identified"];
    r41 = [(id)r40 isEqual:kCFBooleanTrue];
    if (!r41) goto label_0x3423b4;
    r42 = [(id)arg1 objectForKeyedSubscript:@"complete"];
    r43 = [(id)r42 isEqual:kCFBooleanTrue];
    if (!r43) goto label_0x3424e8;
    r44 = [(id)arg1 objectForKeyedSubscript:@"targets"];
    r45 = [NSNumber class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, @"targets", &local_0xc0);
    if (!(r46 & 1)) goto label_0x3424e0;
    r47 = [(id)arg1 objectForKeyedSubscript:@"targets"];
    r48 = [(id)r47 unsignedIntegerValue];
    if (r48 hi 0x800) goto label_0x3423b8;
    r49 = [arg0[0x20] setIdentified:1];
    r50 = [arg0[0x20] setComplete:1];
    r51 = [(id)arg1 objectForKeyedSubscript:@"blocked"];
    r52 = [(id)r51 isEqual:kCFBooleanTrue];
    r53 = [arg0[0x20] setBlocked:r52];
    r54 = [arg0[0x20] blocked];
    if (!(r54 & 1)) goto label_0x3423dc;
    goto label_0x3423f4;

label_0x3423a4: ;

label_0x3423b8: ;
    return (v0[0x10])();
    goto label_0x3421b8;
    r55 = [(id)arg1 objectForKeyedSubscript:@"targets"];
    r56 = [(id)r55 unsignedIntegerValue];

label_0x3423f4: ;
    r57 = [arg0[0x20] setTargets:v2];
    if ((0 & 1)) goto label_0x342404;

label_0x342404: ;
    r58 = [arg0[0x20] setText:r18];
    r59 = [arg0[0x20] setConditionText:r18];
    r60 = [arg0[0x20] setTexts:0];
    r61 = [arg0[0x20] setFingerprint:(*v8)];
    r62 = [arg0[0x20] setDocumentToken:r18];
    r63 = [arg0[0x20] box];
    r64 = [arg0[0x20] room];
    r65 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x70 count:5];
    r66 = [arg0[0x20] setBinding:r65];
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
    r1 = [super init];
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

// [0x3417f4..0x341838]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
