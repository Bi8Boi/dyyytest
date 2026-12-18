// ============================================================================
//  DY778FansLevelLabel.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansLevelLabel : UILabel
//  Layout    : Binary Class @ 0x884260 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 9 methods, 15 helper/hook funcs
//  Class Refs: DAITheme, DY778FansLevelBinding, DY778FansProfileLevelTarget, DY778FansService, NSArray, NSCache, NSDate, NSDictionary (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x233b78..0x233bc4]
DYVal hook_or_fn_0x233b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v0, v10, v9;
    double d2 = 0.0, d3 = 0.0;
    if (v10 > 9218868437227405311) goto label_0x233bc0;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x233bc0;
    tmp1 = (((v9 > 9218868437227405311) >= 0x7ff0000000000000) ? 0 : ((d3 <= 0.0) ? 0 : (d2 > 0.0)));

label_0x233bc0: ;
    return v0;
}

// [0x233bc4..0x233d78]
DYVal hook_or_fn_0x233bc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d0 = 0.0, d15 = 0.0, d2 = 0.0;
    r1 = hook_or_fn_0x232ec4(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x233d34;
    r2 = DYMsg(arg0, @selector(superview));

label_0x233c14: ;
    if (!r2) goto label_0x233d40;
    if (0 > 11) goto label_0x233d40;
    r3 = hook_or_fn_0x232dc0(r2);
    if ((r3 & 1)) goto label_0x233d3c;
    r4 = DYMsg(r2, @selector(isHidden));
    if ((r4 & 1)) goto label_0x233d3c;
    r5 = DYMsg(r2, @selector(alpha));
    if (d0 > d15) goto label_0x233d3c;
    r6 = hook_or_fn_0x233e5c(r2);
    if ((r6 & 1)) goto label_0x233d3c;
    r7 = hook_or_fn_0x233580(arg0, r2);
    r8 = DYMsg(g_data_0x88e458, @selector(objectForKey:), arg0);
    r9 = DYMsg(r8, @selector(badge));
    if (!r9) goto label_0x233cac;
    r10 = DYMsg(r8, @selector(badge));
    r11 = DYMsg(r10, @selector(intrinsicContentSize));
    goto label_0x233cb4;

label_0x233cac: ;
    r12 = DYCallSDK(CGRectGetMaxX, r9);
    r13 = DYCallSDK(CGRectGetMidY, r12);
    r14 = DYMsg(r2, @selector(bounds));
    if (d2 < 240) goto label_0x233d10;
    r15 = DYMsg(r2, @selector(bounds));
    r16 = DYCallSDK(CGRectContainsRect, r15);
    if (!r16) goto label_0x233d10;
    r17 = hook_or_fn_0x232f84(r2);
    if ((r17 & 1)) goto label_0x233d68;
    r18 = DYMsg(r2, @selector(superview));
    goto label_0x233c14;

label_0x233d34: ;
    goto label_0x233d44;

label_0x233d3c: ;
    return 0;
    goto label_0x233d40;

label_0x233cb4: ;
label_0x233d10: ;
label_0x233d40: ;
label_0x233d44: ;
label_0x233d68: ;
    return (DYVal)DYVal();
}

// [0x233d78..0x233e5c]
DYVal hook_or_fn_0x233d78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be4c, arg2, arg3);
    r2 = DYMsg(r1, @selector(titleLabel));
    if (!r2) goto label_0x233e14;
    r3 = DYMsg(r1, @selector(titleLabel));
    r4 = DYMsg(g_data_0x88e458, @selector(objectForKey:), r3);
    if (r4 != r1) goto label_0x233e14;
    r5 = DYMsg(r1, @selector(titleLabel));
    r6 = DYMsg(g_data_0x88e458, @selector(removeObjectForKey:), r5);

label_0x233e14: ;
    r7 = DYMsg(r1, @selector(service));
    r8 = DYMsg(r7, @selector(cancel));
    r9 = DYMsg(r1, @selector(badge));
    r10 = DYMsg(r9, @selector(removeFromSuperview));
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be4c, 0, 1);
    return r1;
}

// [0x233e5c..0x233ed8]
DYVal hook_or_fn_0x233e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(mask));
    if (!r2) goto label_0x233eb4;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, arg2, arg3);
    if (d0 <= 0.5) goto label_0x233ebc;
    goto label_0x233ec8;

label_0x233eb4: ;
    goto label_0x233ec8;
    r5 = DYCallSDK(CGRectGetHeight);
    return (d0 > d12);

label_0x233ebc: ;
label_0x233ec8: ;
    return (DYVal)DYVal();
}

// [0x233ed8..0x233f38]
DYVal hook_or_fn_0x233ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v3;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYMsg(arg0, @selector(textRectForBounds:limitedToNumberOfLines:), 1, arg3);
    r3 = DYCallSDK(CGRectIsEmpty, r2, arg1, 1, arg3);
    if (!r3) goto label_0x233f14;
    r4 = DYMsg(arg0, @selector(bounds));

label_0x233f14: ;
    r5 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    return arg0;
}

// [0x233f38..0x234034]
DYVal hook_or_fn_0x233f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be4e, arg2, arg3);
    r2 = DYMsg(r1, @selector(host));
    r3 = DYCallSDK(objc_getAssociatedObject, r2, 0x88be4c, arg2, arg3);
    if (!r3) goto label_0x233ff8;
    r4 = DYMsg(r3, @selector(titleLabel));
    r5 = DYMsg(r1, @selector(titleLabel));
    if (r4 == r5) goto label_0x233fc4;
    goto label_0x233ff8;

label_0x233fc4: ;
    r6 = DYMsg(r1, @selector(titleLabel));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x234018;

label_0x233ff8: ;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be4e, 0, 1);
    return arg0;

label_0x234018: ;
    r9 = DYMsg(r1, @selector(host));
    r10 = hook_or_fn_0x233d78(r9);
    goto label_0x233fbc;

label_0x233fbc: ;
    return (DYVal)DYVal();
}

// [0x234034..0x2345b8] // Refs: DY778FansProfileLevelTarget, NSDate, NSString, UIApplication
DYVal hook_or_fn_0x234034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal v0;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x23456c;
    if (!arg1) goto label_0x23456c;
    if (!(g_data_0x88be4d & 1)) goto label_0x23456c;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(applicationState));
    if (r2) goto label_0x23456c;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be4e, @"%@|%@", arg3);
    r7 = DYMsg(r6, @selector(titleLabel));
    if (!r6) goto label_0x2341cc;
    r8 = DYMsg(r6, @selector(identity));
    r9 = DYMsg(r8, @selector(isEqual:), r5);
    if (!r9) goto label_0x2341c8;
    r10 = DYMsg(r7, @selector(window));
    if (!r10) goto label_0x2341c8;
    r11 = DYMsg(r6, @selector(host));
    r12 = DYMsg(r7, @selector(isDescendantOfView:), r11);
    if (!r12) goto label_0x2341c0;
    r13 = hook_or_fn_0x233114(r7, 0x88be4e, r11, arg3);
    if (!r13) goto label_0x2341cc;
    r14 = hook_or_fn_0x233bc4(r7, 0x88be4e, r11, arg3);
    r15 = DYMsg(r6, @selector(host));
    if (r14 != r15) goto label_0x2341c8;
    r16 = hook_or_fn_0x2345b8(r14, arg1, r11, arg3);
    goto label_0x23455c;
    r17 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r18 = DYMsg(r17, @selector(timeIntervalSince1970));
    if (!r6) goto label_0x234240;
    r19 = DYMsg(r6, @selector(titleLabel));
    if (r19) goto label_0x23423c;
    r20 = DYMsg(r6, @selector(identity));
    r21 = DYMsg(r20, @selector(isEqual:), r5);
    if (!r21) goto label_0x23423c;
    r22 = DYMsg(r6, @selector(lastScan));
    if ((d8 - d0) <= 0.75) goto label_0x234240;
    goto label_0x234560;

label_0x234240: ;
    r23 = DYMsg(objc_getClass("UIView"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, arg0, r23);
    if (!(r24 & 1)) goto label_0x23425c;
    goto label_0x2342d8;

label_0x23425c: ;
    r25 = hook_or_fn_0x2465d8(arg0, @"userRootContainerView");
    if (!r25) goto label_0x234288;
    goto label_0x2342d4;

label_0x234288: ;
    r26 = hook_or_fn_0x2465d8(arg0, @"headerView");
    if (!r26) goto label_0x2342b4;
    goto label_0x2342d0;

label_0x2342b4: ;
    r27 = hook_or_fn_0x2465d8(arg0, @"viewIfLoaded");
    r28 = DYMsg(objc_getClass("UIView"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x2342f0;
    goto label_0x23430c;

label_0x2342f0: ;
    r30 = hook_or_fn_0x2465d8(arg0, @"navigationContainerView");
    r31 = DYMsg(objc_getClass("UIView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31);
    if ((r32 & 1)) goto label_0x234354;
    r33 = hook_or_fn_0x2465d8(arg0, @"containerCoordinator");
    r34 = hook_or_fn_0x2465d8(r33, @"view");
    r35 = DYMsg(objc_getClass("UIView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35);
    if (!(r36 & 1)) goto label_0x2343d4;
    r37 = DYMsg(r34, @selector(window));
    if (!r37) goto label_0x2343d4;
    if (!r34) goto label_0x234400;
    if (0 > 7) goto label_0x234400;
    r38 = hook_or_fn_0x232dc0(r34, r35);
    if ((r38 & 1)) goto label_0x2343e0;
    r39 = hook_or_fn_0x233264(r34, r35);
    if (r39) goto label_0x2343ec;
    r40 = DYMsg(r34, @selector(superview));
    goto label_0x23437c;

label_0x2343d4: ;
    r41 = hook_or_fn_0x233f38(arg0);
    goto label_0x234558;

label_0x2343e0: ;
    goto label_0x234400;

label_0x2343ec: ;
    r42 = hook_or_fn_0x233bc4();

label_0x234400: ;
    r43 = DYMsg(r6, @selector(host));
    if (!r43) goto label_0x2344d8;
    r44 = DYMsg(r6, @selector(host));
    if (r44 != r42) goto label_0x234454;
    r45 = DYMsg(r6, @selector(titleLabel));
    if (r45 == v0) goto label_0x23457c;

label_0x23445c: ;
    r46 = DYMsg(r6, @selector(host));
    r47 = DYCallSDK(objc_getAssociatedObject, r46, 0x88be4c);
    r48 = DYMsg(r47, @selector(titleLabel));
    r49 = DYMsg(r6, @selector(titleLabel));
    if (r48 != r49) goto label_0x2344d0;
    r50 = DYMsg(r6, @selector(host));
    r51 = hook_or_fn_0x233d78(r50, 0x88be4c);

label_0x2344d8: ;
    if (r6) goto label_0x2344f8;
    r52 = DYMsg(objc_getClass("DY778FansProfileLevelTarget"), @selector(new));
    r53 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be4e, r52, 1);
    r54 = DYMsg(r52, @selector(setIdentity:), r5);
    r55 = DYMsg(r52, @selector(setLastScan:), r5);
    r56 = DYMsg(r52, @selector(setHost:), r42);
    r57 = DYMsg(r52, @selector(setTitleLabel:), v0);
    if (!r42) goto label_0x234554;
    r58 = hook_or_fn_0x2345b8(r42, arg1, v0, 1);
    r59 = DYCallSDK(objc_getAssociatedObject, r42, 0x88be4c, v0, 1);
    if (!r59) goto label_0x234550;
    r60 = hook_or_fn_0x2333f0(r59, v0, v0, 1);
    r61 = hook_or_fn_0x232708(r59, v0, v0, 1);
    return arg0;
    r62 = DYMsg(r52, @selector(identity));
    r63 = DYMsg(r62, @selector(isEqual:), r5);
    if (!(r63 & 1)) goto label_0x23445c;
    goto label_0x2344d8;

label_0x2341c0: ;
label_0x2341c8: ;
label_0x2341cc: ;
label_0x23423c: ;
label_0x2342d0: ;
label_0x2342d4: ;
label_0x2342d8: ;
label_0x23430c: ;
label_0x234354: ;
label_0x23437c: ;
label_0x234454: ;
label_0x2344d0: ;
label_0x2344f8: ;
label_0x234550: ;
label_0x234554: ;
label_0x234558: ;
label_0x23455c: ;
label_0x234560: ;
label_0x23456c: ;
label_0x23457c: ;
    return (DYVal)DYVal();
}

// [0x2345b8..0x2348e4] // Refs: DY778FansLevelBinding, DY778FansService, NSDate, NSMutableDictionary
DYVal hook_or_fn_0x2345b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x0, local_0x48;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x234624;
    r2 = DYMsg(g_data_0x88e430, @selector(addObject:), arg0);
    if (g_data_0x88be4d != 1) goto label_0x23461c;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(applicationState));
    if (!r4) goto label_0x234634;
    r5 = hook_or_fn_0x233d78(arg0, arg1, arg0, arg3);
    goto label_0x2348d4;
    r6 = hook_or_fn_0x233d78(arg0, arg1, arg0, arg3);
    r7 = DYMsg(g_data_0x88e430, @selector(removeObject:), arg0);
    goto label_0x2348d4;

label_0x234634: ;
    r8 = hook_or_fn_0x246e74();
    r9 = hook_or_fn_0x246c80(r8);
    if (!(r9 & 1)) goto label_0x2346cc;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be4c);
    r11 = DYMsg(r10, @selector(account));
    r12 = DYMsg(r11, @selector(isEqual:), r8);
    if (!(r12 & 1)) goto label_0x2346d4;
    r13 = DYMsg(r10, @selector(person));
    r14 = hook_or_fn_0x23ea8c(r13, arg1, r8);
    if (!(r14 & 1)) goto label_0x2346d8;
    r15 = DYMsg(r10, @selector(level));
    if (r15) goto label_0x2348c8;
    r16 = DYMsg(r10, @selector(service));
    if (!r16) goto label_0x2348bc;
    goto label_0x2348c8;
    r17 = hook_or_fn_0x233d78(arg0, arg1, r8);
    goto label_0x2348d0;
    r18 = hook_or_fn_0x233d78(arg0, arg1, r8);
    r19 = DYMsg(objc_getClass("DY778FansLevelBinding"), @selector(new));
    r20 = DYMsg(r19, @selector(setHost:), arg0);
    r21 = DYMsg(r19, @selector(setPerson:), arg1);
    r22 = DYMsg(r19, @selector(setAccount:), r8);
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be4c, r19, 1);
    r24 = hook_or_fn_0x232628(r8, arg1, r19, 1);
    r25 = DYMsg(g_data_0x88e438, @selector(objectForKey:), r24);
    r26 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"expires");
    r27 = DYMsg(r26, @selector(doubleValue));
    r28 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r29 = DYMsg(r28, @selector(timeIntervalSince1970));
    if (d8 <= d9) goto label_0x2347d4;
    r30 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"value");
    r31 = DYMsg(r19, @selector(setLevel:), r30);
    r32 = DYMsg(r19, @selector(setLoading:), 0);
    r33 = DYMsg(r19, @selector(level));
    r34 = DYMsg(r19, @selector(setUnavailable:), (r33 == 0));
    r35 = hook_or_fn_0x232708(r19, arg1, (r33 == 0), 1);
    goto label_0x2348b0;

label_0x2347d4: ;
    if (g_data_0x88e448) goto label_0x2347f8;
    r36 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e448 = r36;
    r37 = DYMsg(r19, @selector(setLoading:), 1);
    r38 = DYMsg(r19, @selector(setUnavailable:), 0);
    r39 = hook_or_fn_0x232708(r19, 0);
    r40 = DYMsg(g_data_0x88e448, @selector(objectForKeyedSubscript:), r24);
    if (r40) goto label_0x2348b0;
    r41 = DYMsg(objc_getClass("DY778FansService"), @selector(new));
    r42 = DYMsg(g_data_0x88e448, @selector(setObject:forKeyedSubscript:), r41, r24);
    *&local_0x48 = /* weak */ r41;
    r43 = DYCallSDK(dispatch_time, 0, 0x14dc9380, r41, r24);
    r44 = DYCallSDK(dispatch_after, r43, dispatch_main_q, &local_0x0, r24);
    goto label_0x2348cc;

label_0x2348bc: ;
    r45 = DYMsg(r19, @selector(queryScheduled));
    if (!(r45 & 1)) goto label_0x234710;
    r46 = hook_or_fn_0x232708(r19);
    return arg0;

label_0x23461c: ;
label_0x234624: ;
label_0x2346cc: ;
label_0x2346d4: ;
label_0x2346d8: ;
label_0x234710: ;
label_0x2347f8: ;
label_0x2348b0: ;
label_0x2348c8: ;
label_0x2348cc: ;
label_0x2348d0: ;
label_0x2348d4: ;
    return (DYVal)DYVal();
}

// [0x2348e4..0x234a1c] // Refs: UIApplication
DYVal hook_or_fn_0x2348e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(g_data_0x88e448, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r1 == arg0[0x28]) goto label_0x234928;

label_0x234920: ;
    return v0;
    if (g_data_0x88be4d != 1) goto label_0x2349f0;
    r2 = hook_or_fn_0x246e74();
    r3 = DYMsg(arg0[0x30], @selector(isEqual:), r2);
    if (!(r3 & 1)) goto label_0x2349ec;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(applicationState));
    if (r5) goto label_0x2349f0;
    r6 = DYMsg(arg0[0x28], @selector(queryProfileLevel:completion:), arg0[0x38], &local_0x0);
    goto label_0x234920;

label_0x2349f0: ;
    return DYMsg(&local_0x0[0x448], @selector(removeObjectForKey:), arg0[0x38][0x20]);
    r7 = __Unwind_Resume(&local_0x0[0x448], arg0[0x38][0x20]);

label_0x234928: ;
label_0x2349ec: ;
    return (DYVal)DYVal();
}

// [0x234a1c..0x234c74] // Refs: NSDate, NSDictionary, NSNumber, UIApplication
DYVal hook_or_fn_0x234a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    if (!*(arg0 + 0x38)) goto label_0x234ad0;
    r1 = DYMsg(g_data_0x88e448, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r1 != *(arg0 + 0x38)) goto label_0x234ad0;
    r2 = DYMsg(g_data_0x88e448, @selector(removeObjectForKey:), arg0[0x20]);
    r3 = hook_or_fn_0x246e74(r2, arg1, arg0[0x20], arg3);
    r4 = DYMsg(arg0[0x28], @selector(isEqual:), r3);
    if (!r4) goto label_0x234acc;
    if (!(g_data_0x88be4d & 1)) goto label_0x234acc;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (r6) goto label_0x234ad0;
    if (!arg1) goto label_0x234ae8;
    r7 = hook_or_fn_0x23242c(arg0[0x30], arg1, r3, arg3);
    goto label_0x234ad0;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x234c70;
    return arg1;

label_0x234ae8: ;
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 30));
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x68), (v29 - 0x70), 1);
    r12 = DYMsg(g_data_0x88e438, @selector(setObject:forKey:), r11, arg0[0x20]);
    r13 = DYMsg(g_data_0x88e430, @selector(allObjects));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r14) goto label_0x234c64;

label_0x234b98: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x234ba8;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x234ba8: ;
    r16 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be4c);
    r17 = DYMsg(r16, @selector(account));
    r18 = DYMsg(r17, @selector(isEqual:), arg0[0x28]);
    if (!(r18 & 1)) goto label_0x234c48;
    r19 = DYMsg(r16, @selector(person));
    r20 = hook_or_fn_0x23ea8c(r19, arg0[0x30], arg0[0x28]);
    if (!r20) goto label_0x234c44;
    r21 = DYMsg(r16, @selector(level));
    if (r21) goto label_0x234c4c;
    r22 = DYMsg(r16, @selector(setLoading:), 0);
    r23 = DYMsg(r16, @selector(setUnavailable:), 1);
    r24 = DYMsg(r16, @selector(setDisplayedStyle:), 0);
    r25 = hook_or_fn_0x232708(r16, arg0[0x30], 0);
    goto label_0x234c4c;
    if ((0 + 1) < r14) goto label_0x234b9c;
    r26 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r26) goto label_0x234b98;
    goto label_0x234ad0;

label_0x234c70: ;

label_0x234acc: ;
label_0x234ad0: ;
label_0x234b9c: ;
label_0x234c44: ;
label_0x234c48: ;
label_0x234c4c: ;
label_0x234c64: ;
    return (DYVal)DYVal();
}

// [0x234c74..0x234da4]
DYVal hook_or_fn_0x234c74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    return (g_data_0x88e450)(arg0, arg1, arg2, arg3);
    if (g_data_0x88be4d != 1) goto label_0x234d98;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be4c, arg2, arg3);
    r2 = DYMsg(r1, @selector(level));
    if (r2) goto label_0x234cd8;
    r3 = DYMsg(r1, @selector(loading));
    if (!(r3 & 1)) goto label_0x234d60;

label_0x234cdc: ;
    r4 = hook_or_fn_0x232708(r1);

label_0x234ce4: ;
    if (r1) goto label_0x234d94;
    r5 = DYMsg(arg0, @selector(superview));
    if (!r5) goto label_0x234d90;

label_0x234d08: ;
    r6 = hook_or_fn_0x232dc0(r5);
    if ((r6 & 1)) goto label_0x234d90;
    r7 = DYCallSDK(objc_getAssociatedObject, r5, 0x88be4c);
    r8 = DYMsg(r7, @selector(person));
    if (r8) goto label_0x234d70;
    r9 = DYMsg(r5, @selector(superview));
    if (!r9) goto label_0x234d90;
    goto label_0x234d08;

label_0x234d60: ;
    r10 = DYMsg(r1, @selector(unavailable));
    if ((r10 & 1)) goto label_0x234cdc;
    goto label_0x234ce4;

label_0x234d70: ;
    r11 = DYMsg(r9, @selector(person));
    r12 = hook_or_fn_0x234034(arg0, r11);

label_0x234d98: ;
    return arg0;

label_0x234cd8: ;
label_0x234d90: ;
label_0x234d94: ;
    return (DYVal)DYVal();
}

// [0x234da4..0x234f10] // GlobalBlock struct @ 0x743fe0 | Refs: NSArray, NSCache, NSHashTable, NSNotificationCenter
DYVal __global_block_invoke_0x234da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e430 = r1;
    r2 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88e438 = r2;
    r3 = DYMsg(g_data_0x88e438, @selector(setCountLimit:), 96);
    r4 = hook_or_fn_0x234f10(r3, arg1, 96, arg3);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 2);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (!r6) goto label_0x234ea8;

label_0x234e3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x234e4c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r9 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r10 = DYMsg(r8, @selector(addObserverForName:object:queue:usingBlock:), (*DYVal(v8))[0], 0, r9, __global_block_0x2351b8);
    if ((0 + 1) < r6) goto label_0x234e40;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (r11) goto label_0x234e3c;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r14 = DYMsg(r12, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidEnterBackgroundNotification), 0, r13, __global_block_0x2350d8);
    if (stack_chk_guard != UIApplicationDidEnterBackgroundNotification) goto label_0x234f0c;
    return r12;

label_0x234f0c: ;

label_0x234e40: ;
label_0x234e4c: ;
label_0x234ea8: ;
    return (DYVal)DYVal();
}

// [0x234f10..0x2350d8]
DYVal hook_or_fn_0x234f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x190cc4(@"fans.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x234f54;
    r2 = hook_or_fn_0x190cc4(@"fans.profileLevel", arg1, arg2, arg3);
    g_data_0x88be4d = r2;
    if (!(r2 & 1)) goto label_0x234f5c;
    goto label_0x234fc4;

label_0x234f54: ;
    g_data_0x88be4d = 0;
    r3 = DYMsg(g_data_0x88e448, @selector(allValues));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r4) goto label_0x234fb8;

label_0x234f88: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x234f98;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r4) goto label_0x234f8c;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r7) goto label_0x234f88;
    r8 = DYMsg(g_data_0x88e448, @selector(removeAllObjects));
    r9 = DYMsg(g_data_0x88e430, @selector(allObjects));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r10) goto label_0x2350c0;

label_0x234ff4: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x235004;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88be4c);
    if (!(g_data_0x88be4d & 1)) goto label_0x235088;
    if (!r12) goto label_0x235090;
    r13 = DYMsg(r12, @selector(account));
    r14 = hook_or_fn_0x246e74(r13, 0x88be4c);
    r15 = DYMsg(r13, @selector(isEqual:), r14);
    if (!(r15 & 1)) goto label_0x235088;
    r16 = DYMsg(r12, @selector(level));
    if (r16) goto label_0x23507c;
    r17 = DYMsg(r12, @selector(loading));
    if (!r17) goto label_0x2350a0;
    r18 = hook_or_fn_0x232708(r12, 0x88be4c, r14);
    goto label_0x235090;

label_0x235088: ;
    r19 = hook_or_fn_0x233d78(r16);
    if ((0 + 1) < r10) goto label_0x234ff8;
    goto label_0x2350b0;

label_0x2350a0: ;
    r20 = DYMsg(r12, @selector(unavailable));
    if (r20) goto label_0x235080;
    goto label_0x235090;

label_0x2350b0: ;
    r21 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r21) goto label_0x234ff4;
    if (stack_chk_guard != v8) goto label_0x2350d4;
    return r9;

label_0x2350d4: ;

label_0x234f5c: ;
label_0x234f8c: ;
label_0x234f98: ;
label_0x234fb8: ;
label_0x234fc4: ;
label_0x234ff8: ;
label_0x235004: ;
label_0x23507c: ;
label_0x235080: ;
label_0x235090: ;
label_0x2350c0: ;
    return (DYVal)DYVal();
}

// [0x2350d8..0x2351b8] // GlobalBlock struct @ 0x744020
DYVal __global_block_invoke_0x2350d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x88e448, @selector(allValues));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r2) goto label_0x235140;

label_0x235114: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x235124;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r2) goto label_0x235118;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r5) goto label_0x235114;
    r6 = DYMsg(g_data_0x88e448, @selector(removeAllObjects));
    r7 = DYMsg(g_data_0x88e430, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r8) goto label_0x2351a0;

label_0x235174: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x235184;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x233d78((*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x235178;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r11) goto label_0x235174;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2351b4;
    return r7;

label_0x2351b4: ;

label_0x235118: ;
label_0x235124: ;
label_0x235140: ;
label_0x235178: ;
label_0x235184: ;
label_0x2351a0: ;
    return (DYVal)DYVal();
}

// [0x2351b8..0x2351bc] // GlobalBlock struct @ 0x744000
DYVal __global_block_invoke_0x2351b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x234f10(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation DY778FansLevelLabel

@implementation DY778FansLevelLabel

// [0x2351bc..0x2353dc]
- (void)configureLevel:(id)configureLevel style:(id)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = DYMsg(self, @selector(loadingIndicator));
    r2 = DYMsg(r1, @selector(stopAnimating));
    r3 = DYMsg(self, @selector(loadingIndicator));
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsg(self, @selector(setLoadingIndicator:), 0);
    r6 = DYMsg(style, @selector(objectForKeyedSubscript:), @"capsuleScale");
    r7 = DYMsg(r6, @selector(doubleValue));
    r8 = DYMsg(self, @selector(setCapsuleScale:), @"capsuleScale");
    r9 = DYMsg(style, @selector(objectForKeyedSubscript:), @"fontScale");
    r10 = DYMsg(r9, @selector(doubleValue));
    r11 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @"fontScale", style);
    r12 = DYMsg(self, @selector(setFont:), r11);
    r13 = DYMsg(self, @selector(setTextAlignment:), 1);
    if (!configureLevel) goto label_0x2352c0;
    r14 = DYMsg(configureLevel, @selector(stringValue));
    r15 = DYMsg(@"Lv.", @selector(stringByAppendingString:), r14);
    goto label_0x2352c8;

label_0x2352c0: ;
    r16 = DYMsg(self, @selector(setText:), @"Lv. —");
    if (!configureLevel) goto label_0x2352dc;
    r17 = DYMsg(style, @selector(objectForKeyedSubscript:), @"text");
    r18 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r19 = hook_or_fn_0x192304(r17, r18, @"text");
    r20 = DYMsg(self, @selector(setTextColor:), r19);
    r21 = DYMsg(style, @selector(objectForKeyedSubscript:), @"fill");
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r23 = hook_or_fn_0x192304(r21, r22, @"fill");
    r24 = DYMsg(self, @selector(setBackgroundColor:), r23);
    r25 = DYMsg(self, @selector(setClipsToBounds:), 1);
    r26 = DYMsg(self, @selector(setUserInteractionEnabled:), 0);
    if (!configureLevel) goto label_0x2353ac;
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"消费等级 %@ 级");
    goto label_0x2353b4;

label_0x2353ac: ;
    r28 = DYMsg(self, @selector(setAccessibilityLabel:), @"消费等级暂未取得");
    if (!configureLevel) goto label_0x2353c4;

label_0x2353c4: ;
    r29 = DYMsg(self, @selector(invalidateIntrinsicContentSize));
    return;

label_0x2352c8: ;
label_0x2352dc: ;
label_0x2353b4: ;
    return;
}

// [0x2353dc..0x235660]
- (void)configureLoadingWithStyle:(id)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x0;
    DYVal v3;
    r1 = DYMsg(style, @selector(objectForKeyedSubscript:), @"capsuleScale");
    r2 = DYMsg(r1, @selector(doubleValue));
    r3 = DYMsg(self, @selector(setCapsuleScale:), @"capsuleScale");
    r4 = DYMsg(self, @selector(setText:), 0);
    r5 = DYMsg(style, @selector(objectForKeyedSubscript:), @"fontScale");
    r6 = DYMsg(r5, @selector(doubleValue));
    r7 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"fontScale", v3);
    r8 = DYMsg(self, @selector(setFont:), r7);
    r9 = DYMsg(style, @selector(objectForKeyedSubscript:), @"text");
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = hook_or_fn_0x192304(r9, r10, @"text");
    r12 = DYMsg(self, @selector(setTextColor:), r11);
    r13 = DYMsg(style, @selector(objectForKeyedSubscript:), @"fill");
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r15 = hook_or_fn_0x192304(r13, r14, @"fill");
    r16 = DYMsg(self, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(self, @selector(setTextAlignment:), 1);
    r18 = DYMsg(self, @selector(setClipsToBounds:), 1);
    r19 = DYMsg(self, @selector(setUserInteractionEnabled:), 0);
    r20 = DYMsg(self, @selector(setAccessibilityLabel:), @"正在读取消费等级");
    r21 = DYMsg(self, @selector(loadingIndicator));
    if (r21) goto label_0x2355b4;
    r22 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 1);
    r23 = DYMsg(self, @selector(setLoadingIndicator:), r22);
    r24 = DYMsg(self, @selector(loadingIndicator));
    r25 = DYMsg(r24, @selector(setUserInteractionEnabled:), 0);
    r26 = DYCallSDK(CGAffineTransformMakeScale, r24, r14, 0);
    r27 = DYMsg(self, @selector(loadingIndicator));
    r28 = DYMsg(r27, @selector(setTransform:), &local_0x0);
    r29 = DYMsg(self, @selector(loadingIndicator));
    r30 = DYMsg(self, @selector(addSubview:), r29);
    r31 = DYMsg(style, @selector(objectForKeyedSubscript:), @"text");
    r32 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r33 = hook_or_fn_0x192304(r31, r32, @"text");
    r34 = DYMsg(self, @selector(loadingIndicator));
    r35 = DYMsg(r34, @selector(setColor:), r33);
    r36 = DYMsg(self, @selector(loadingIndicator));
    r37 = DYMsg(r36, @selector(isAnimating));
    if ((r37 & 1)) goto label_0x23564c;
    r38 = DYMsg(self, @selector(loadingIndicator));
    r39 = DYMsg(r38, @selector(startAnimating));
    r40 = DYMsg(self, @selector(invalidateIntrinsicContentSize));
    r41 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x2355b4: ;
label_0x23564c: ;
    return;
}

// [0x235660..0x2356f4]
- (CGSize)intrinsicContentSize {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLevelLabel")), @selector(intrinsicContentSize));
    r2 = DYMsg(self, @selector(loadingIndicator));
    if (!r2) goto label_0x2356b4;
    r3 = DYMsg(self, @selector(capsuleScale));
    goto label_0x2356c0;
    r4 = DYMsg(self, @selector(capsuleScale));
    r5 = DYMsg(self, @selector(capsuleScale));
    r6 = DYMsg(self, @selector(capsuleScale));
    return CGSizeMake((d0 * 18), 18);

label_0x2356b4: ;
label_0x2356c0: ;
    return (CGSize)DYVal();
}

// [0x2356f4..0x23576c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLevelLabel")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), d0);
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYCallSDK(CGRectGetMidX, r6, @selector(layoutSubviews));
    r8 = DYMsg(self, @selector(bounds));
    r9 = DYCallSDK(CGRectGetMidY, r8, @selector(layoutSubviews));
    r10 = DYMsg(self, @selector(loadingIndicator));
    r11 = DYMsg(r10, @selector(setCenter:), v2);
    return;
}

// [0x23576c..0x235778]
- (double)capsuleScale {
    return self->_capsuleScale;
}

// [0x235778..0x235784]
- (void)setCapsuleScale:(double)capsuleScale {
    self->_capsuleScale = capsuleScale;
    return;
}

// [0x235784..0x235790]
- (id)loadingIndicator {
    return self->_loadingIndicator;
}

// [0x235790..0x2357bc]
- (void)setLoadingIndicator:(id)loadingIndicator {
    self->_loadingIndicator = loadingIndicator;
    return;
}


@end
