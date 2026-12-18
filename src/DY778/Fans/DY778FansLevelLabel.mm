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
    r2 = [(id)arg0 superview];

label_0x233c14: ;
    if (!r2) goto label_0x233d40;
    if (0 hi 11) goto label_0x233d40;
    r3 = hook_or_fn_0x232dc0(r2);
    if ((r3 & 1)) goto label_0x233d3c;
    r4 = [(id)r2 isHidden];
    if ((r4 & 1)) goto label_0x233d3c;
    r5 = [(id)r2 alpha];
    if (d0 > d15) goto label_0x233d3c;
    r6 = hook_or_fn_0x233e5c(r2);
    if ((r6 & 1)) goto label_0x233d3c;
    r7 = hook_or_fn_0x233580(arg0, r2);
    r8 = [(id)g_data_0x88e458 objectForKey:arg0];
    r9 = [(id)r8 badge];
    if (!r9) goto label_0x233cac;
    r10 = [(id)r8 badge];
    r11 = [(id)r10 intrinsicContentSize];
    goto label_0x233cb4;

label_0x233cac: ;
    r12 = DY_SDK_CALL(CGRectGetMaxX, r9);
    r13 = DY_SDK_CALL(CGRectGetMidY, r12);
    r14 = [(id)r2 bounds];
    if (d2 < 240) goto label_0x233d10;
    r15 = [(id)r2 bounds];
    r16 = DY_SDK_CALL(CGRectContainsRect, r15);
    if (!r16) goto label_0x233d10;
    r17 = hook_or_fn_0x232f84(r2);
    if ((r17 & 1)) goto label_0x233d68;
    r18 = [(id)r2 superview];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be4c, arg2, arg3);
    r2 = [(id)r1 titleLabel];
    if (!r2) goto label_0x233e14;
    r3 = [(id)r1 titleLabel];
    r4 = [(id)g_data_0x88e458 objectForKey:r3];
    if (r4 != r1) goto label_0x233e14;
    r5 = [(id)r1 titleLabel];
    r6 = [(id)g_data_0x88e458 removeObjectForKey:r5];

label_0x233e14: ;
    r7 = [(id)r1 service];
    r8 = [(id)r7 cancel];
    r9 = [(id)r1 badge];
    r10 = [(id)r9 removeFromSuperview];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be4c, 0, 1);
    return r1;
}

// [0x233e5c..0x233ed8]
DYVal hook_or_fn_0x233e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    double d0 = 0.0, d12 = 0.0;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 mask];
    if (!r2) goto label_0x233eb4;
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, arg2, arg3);
    if (d0 <= 0.5) goto label_0x233ebc;
    goto label_0x233ec8;

label_0x233eb4: ;
    goto label_0x233ec8;
    r5 = DY_SDK_CALL(CGRectGetHeight);
    return (d0 > d12);

label_0x233ebc: ;
label_0x233ec8: ;
    return (DYVal)DYVal();
}

// [0x233ed8..0x233f38]
DYVal hook_or_fn_0x233ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v3;
    r1 = [(id)arg0 bounds];
    r2 = [(id)arg0 textRectForBounds:1 limitedToNumberOfLines:arg3];
    r3 = DY_SDK_CALL(CGRectIsEmpty, r2, arg1, 1, arg3);
    if (!r3) goto label_0x233f14;
    r4 = [(id)arg0 bounds];

label_0x233f14: ;
    r5 = [(id)arg0 convertRect:arg1 toView:v3];
    return arg0;
}

// [0x233f38..0x234034]
DYVal hook_or_fn_0x233f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be4e, arg2, arg3);
    r2 = [(id)r1 host];
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, 0x88be4c, arg2, arg3);
    if (!r3) goto label_0x233ff8;
    r4 = [(id)r3 titleLabel];
    r5 = [(id)r1 titleLabel];
    if (r4 == r5) goto label_0x233fc4;
    goto label_0x233ff8;

label_0x233fc4: ;
    r6 = [(id)r1 titleLabel];
    r7 = [(id)r6 window];
    if (!r7) goto label_0x234018;

label_0x233ff8: ;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be4e, 0, 1);
    return arg0;

label_0x234018: ;
    r9 = [(id)r1 host];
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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 applicationState];
    if (r2) goto label_0x23456c;
    r3 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r4 = [(id)arg1 objectForKeyedSubscript:@"secUID"];
    r5 = [NSString stringWithFormat:@"%@|%@"];
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be4e, @"%@|%@", arg3);
    r7 = [(id)r6 titleLabel];
    if (!r6) goto label_0x2341cc;
    r8 = [(id)r6 identity];
    r9 = [(id)r8 isEqual:r5];
    if (!r9) goto label_0x2341c8;
    r10 = [(id)r7 window];
    if (!r10) goto label_0x2341c8;
    r11 = [(id)r6 host];
    r12 = [(id)r7 isDescendantOfView:r11];
    if (!r12) goto label_0x2341c0;
    r13 = hook_or_fn_0x233114(r7, 0x88be4e, r11, arg3);
    if (!r13) goto label_0x2341cc;
    r14 = hook_or_fn_0x233bc4(r7, 0x88be4e, r11, arg3);
    r15 = [(id)r6 host];
    if (r14 != r15) goto label_0x2341c8;
    r16 = hook_or_fn_0x2345b8(r14, arg1, r11, arg3);
    goto label_0x23455c;
    r17 = [NSDate date];
    r18 = [(id)r17 timeIntervalSince1970];
    if (!r6) goto label_0x234240;
    r19 = [(id)r6 titleLabel];
    if (r19) goto label_0x23423c;
    r20 = [(id)r6 identity];
    r21 = [(id)r20 isEqual:r5];
    if (!r21) goto label_0x23423c;
    r22 = [(id)r6 lastScan];
    if ((d8 - d0) <= 0.75) goto label_0x234240;
    goto label_0x234560;

label_0x234240: ;
    r23 = [UIView class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r23);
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
    r28 = [UIView class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x2342f0;
    goto label_0x23430c;

label_0x2342f0: ;
    r30 = hook_or_fn_0x2465d8(arg0, @"navigationContainerView");
    r31 = [UIView class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31);
    if ((r32 & 1)) goto label_0x234354;
    r33 = hook_or_fn_0x2465d8(arg0, @"containerCoordinator");
    r34 = hook_or_fn_0x2465d8(r33, @"view");
    r35 = [UIView class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35);
    if (!(r36 & 1)) goto label_0x2343d4;
    r37 = [(id)r34 window];
    if (!r37) goto label_0x2343d4;
    if (!r34) goto label_0x234400;
    if (0 hi 7) goto label_0x234400;
    r38 = hook_or_fn_0x232dc0(r34, r35);
    if ((r38 & 1)) goto label_0x2343e0;
    r39 = hook_or_fn_0x233264(r34, r35);
    if (r39) goto label_0x2343ec;
    r40 = [(id)r34 superview];
    goto label_0x23437c;

label_0x2343d4: ;
    r41 = hook_or_fn_0x233f38(arg0);
    goto label_0x234558;

label_0x2343e0: ;
    goto label_0x234400;

label_0x2343ec: ;
    r42 = hook_or_fn_0x233bc4();

label_0x234400: ;
    r43 = [(id)r6 host];
    if (!r43) goto label_0x2344d8;
    r44 = [(id)r6 host];
    if (r44 != r42) goto label_0x234454;
    r45 = [(id)r6 titleLabel];
    if (r45 == v0) goto label_0x23457c;

label_0x23445c: ;
    r46 = [(id)r6 host];
    r47 = DY_SDK_CALL(objc_getAssociatedObject, r46, 0x88be4c);
    r48 = [(id)r47 titleLabel];
    r49 = [(id)r6 titleLabel];
    if (r48 != r49) goto label_0x2344d0;
    r50 = [(id)r6 host];
    r51 = hook_or_fn_0x233d78(r50, 0x88be4c);

label_0x2344d8: ;
    if (r6) goto label_0x2344f8;
    r52 = [DY778FansProfileLevelTarget new];
    r53 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be4e, r52, 1);
    r54 = [(id)r52 setIdentity:r5];
    r55 = [(id)r52 setLastScan:r5];
    r56 = [(id)r52 setHost:r42];
    r57 = [(id)r52 setTitleLabel:v0];
    if (!r42) goto label_0x234554;
    r58 = hook_or_fn_0x2345b8(r42, arg1, v0, 1);
    r59 = DY_SDK_CALL(objc_getAssociatedObject, r42, 0x88be4c, v0, 1);
    if (!r59) goto label_0x234550;
    r60 = hook_or_fn_0x2333f0(r59, v0, v0, 1);
    r61 = hook_or_fn_0x232708(r59, v0, v0, 1);
    return arg0;
    r62 = [(id)r52 identity];
    r63 = [(id)r62 isEqual:r5];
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
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x234624;
    r2 = [(id)g_data_0x88e430 addObject:arg0];
    if (g_data_0x88be4d != 1) goto label_0x23461c;
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 applicationState];
    if (!r4) goto label_0x234634;
    r5 = hook_or_fn_0x233d78(arg0, arg1, arg0, arg3);
    goto label_0x2348d4;
    r6 = hook_or_fn_0x233d78(arg0, arg1, arg0, arg3);
    r7 = [(id)g_data_0x88e430 removeObject:arg0];
    goto label_0x2348d4;

label_0x234634: ;
    r8 = hook_or_fn_0x246e74();
    r9 = hook_or_fn_0x246c80(r8);
    if (!(r9 & 1)) goto label_0x2346cc;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be4c);
    r11 = [(id)r10 account];
    r12 = [(id)r11 isEqual:r8];
    if (!(r12 & 1)) goto label_0x2346d4;
    r13 = [(id)r10 person];
    r14 = hook_or_fn_0x23ea8c(r13, arg1, r8);
    if (!(r14 & 1)) goto label_0x2346d8;
    r15 = [(id)r10 level];
    if (r15) goto label_0x2348c8;
    r16 = [(id)r10 service];
    if (!r16) goto label_0x2348bc;
    goto label_0x2348c8;
    r17 = hook_or_fn_0x233d78(arg0, arg1, r8);
    goto label_0x2348d0;
    r18 = hook_or_fn_0x233d78(arg0, arg1, r8);
    r19 = [DY778FansLevelBinding new];
    r20 = [(id)r19 setHost:arg0];
    r21 = [(id)r19 setPerson:arg1];
    r22 = [(id)r19 setAccount:r8];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be4c, r19, 1);
    r24 = hook_or_fn_0x232628(r8, arg1, r19, 1);
    r25 = [(id)g_data_0x88e438 objectForKey:r24];
    r26 = [(id)r25 objectForKeyedSubscript:@"expires"];
    r27 = [(id)r26 doubleValue];
    r28 = [NSDate date];
    r29 = [(id)r28 timeIntervalSince1970];
    if (d8 <= d9) goto label_0x2347d4;
    r30 = [(id)r25 objectForKeyedSubscript:@"value"];
    r31 = [(id)r19 setLevel:r30];
    r32 = [(id)r19 setLoading:0];
    r33 = [(id)r19 level];
    r34 = [(id)r19 setUnavailable:(r33 == 0)];
    r35 = hook_or_fn_0x232708(r19, arg1, (r33 == 0), 1);
    goto label_0x2348b0;

label_0x2347d4: ;
    if (g_data_0x88e448) goto label_0x2347f8;
    r36 = [NSMutableDictionary new];
    g_data_0x88e448 = r36;
    r37 = [(id)r19 setLoading:1];
    r38 = [(id)r19 setUnavailable:0];
    r39 = hook_or_fn_0x232708(r19, 0);
    r40 = [(id)g_data_0x88e448 objectForKeyedSubscript:r24];
    if (r40) goto label_0x2348b0;
    r41 = [DY778FansService new];
    r42 = [(id)g_data_0x88e448 setObject:r41 forKeyedSubscript:r24];
    *&local_0x48 = /* weak */ r41;
    r43 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380, r41, r24);
    r44 = DY_SDK_CALL(dispatch_after, r43, dispatch_main_q, &local_0x0, r24);
    goto label_0x2348cc;

label_0x2348bc: ;
    r45 = [(id)r19 queryScheduled];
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
    r1 = [(id)g_data_0x88e448 objectForKeyedSubscript:arg0[0x20]];
    if (r1 == arg0[0x28]) goto label_0x234928;

label_0x234920: ;
    return v0;
    if (g_data_0x88be4d != 1) goto label_0x2349f0;
    r2 = hook_or_fn_0x246e74();
    r3 = [arg0[0x30] isEqual:r2];
    if (!(r3 & 1)) goto label_0x2349ec;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 applicationState];
    if (r5) goto label_0x2349f0;
    r6 = [arg0[0x28] queryProfileLevel:arg0[0x38] completion:&local_0x0];
    goto label_0x234920;

label_0x2349f0: ;
    return [&local_0x0[0x448] removeObjectForKey:arg0[0x38][0x20]];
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
    r1 = [(id)g_data_0x88e448 objectForKeyedSubscript:arg0[0x20]];
    if (r1 != *(arg0 + 0x38)) goto label_0x234ad0;
    r2 = [(id)g_data_0x88e448 removeObjectForKey:arg0[0x20]];
    r3 = hook_or_fn_0x246e74(r2, arg1, arg0[0x20], arg3);
    r4 = [arg0[0x28] isEqual:r3];
    if (!r4) goto label_0x234acc;
    if (!(g_data_0x88be4d & 1)) goto label_0x234acc;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 applicationState];
    if (r6) goto label_0x234ad0;
    if (!arg1) goto label_0x234ae8;
    r7 = hook_or_fn_0x23242c(arg0[0x30], arg1, r3, arg3);
    goto label_0x234ad0;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x234c70;
    return arg1;

label_0x234ae8: ;
    r8 = [NSDate date];
    r9 = [(id)r8 timeIntervalSince1970];
    r10 = [NSNumber numberWithDouble:(d0 + 30)];
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x68) forKeys:(v29 - 0x70) count:1];
    r12 = [(id)g_data_0x88e438 setObject:r11 forKey:arg0[0x20]];
    r13 = [(id)g_data_0x88e430 allObjects];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r14) goto label_0x234c64;

label_0x234b98: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x234ba8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x234ba8: ;
    r16 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be4c);
    r17 = [(id)r16 account];
    r18 = [(id)r17 isEqual:arg0[0x28]];
    if (!(r18 & 1)) goto label_0x234c48;
    r19 = [(id)r16 person];
    r20 = hook_or_fn_0x23ea8c(r19, arg0[0x30], arg0[0x28]);
    if (!r20) goto label_0x234c44;
    r21 = [(id)r16 level];
    if (r21) goto label_0x234c4c;
    r22 = [(id)r16 setLoading:0];
    r23 = [(id)r16 setUnavailable:1];
    r24 = [(id)r16 setDisplayedStyle:0];
    r25 = hook_or_fn_0x232708(r16, arg0[0x30], 0);
    goto label_0x234c4c;
    if ((0 + 1) < r14) goto label_0x234b9c;
    r26 = [(id)r13 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be4c, arg2, arg3);
    r2 = [(id)r1 level];
    if (r2) goto label_0x234cd8;
    r3 = [(id)r1 loading];
    if (!(r3 & 1)) goto label_0x234d60;

label_0x234cdc: ;
    r4 = hook_or_fn_0x232708(r1);

label_0x234ce4: ;
    if (r1) goto label_0x234d94;
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x234d90;

label_0x234d08: ;
    r6 = hook_or_fn_0x232dc0(r5);
    if ((r6 & 1)) goto label_0x234d90;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88be4c);
    r8 = [(id)r7 person];
    if (r8) goto label_0x234d70;
    r9 = [(id)r5 superview];
    if (!r9) goto label_0x234d90;
    goto label_0x234d08;

label_0x234d60: ;
    r10 = [(id)r1 unavailable];
    if ((r10 & 1)) goto label_0x234cdc;
    goto label_0x234ce4;

label_0x234d70: ;
    r11 = [(id)r9 person];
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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e430 = r1;
    r2 = [NSCache new];
    g_data_0x88e438 = r2;
    r3 = [(id)g_data_0x88e438 setCountLimit:96];
    r4 = hook_or_fn_0x234f10(r3, arg1, 96, arg3);
    r5 = [NSArray arrayWithObjects:&local_0x40 count:2];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (!r6) goto label_0x234ea8;

label_0x234e3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x234e4c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = NSNotificationCenter.defaultCenter;
    r9 = [NSOperationQueue mainQueue];
    r10 = [(id)r8 addObserverForName:(*v8)[0] object:0 queue:r9 usingBlock:__global_block_0x2351b8];
    if ((0 + 1) < r6) goto label_0x234e40;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (r11) goto label_0x234e3c;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [NSOperationQueue mainQueue];
    r14 = [(id)r12 addObserverForName:(*UIApplicationDidEnterBackgroundNotification) object:0 queue:r13 usingBlock:__global_block_0x2350d8];
    if ((*stack_chk_guard) != UIApplicationDidEnterBackgroundNotification) goto label_0x234f0c;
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
    r3 = [(id)g_data_0x88e448 allValues];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x234fb8;

label_0x234f88: ;
    if ((*v8) == g_data_0x88b000) goto label_0x234f98;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] cancel];
    if ((0 + 1) < r4) goto label_0x234f8c;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r7) goto label_0x234f88;
    r8 = [(id)g_data_0x88e448 removeAllObjects];
    r9 = [(id)g_data_0x88e430 allObjects];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r10) goto label_0x2350c0;

label_0x234ff4: ;
    if ((*v8) == g_data_0x88e000) goto label_0x235004;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88be4c);
    if (!(g_data_0x88be4d & 1)) goto label_0x235088;
    if (!r12) goto label_0x235090;
    r13 = [(id)r12 account];
    r14 = hook_or_fn_0x246e74(r13, 0x88be4c);
    r15 = [(id)r13 isEqual:r14];
    if (!(r15 & 1)) goto label_0x235088;
    r16 = [(id)r12 level];
    if (r16) goto label_0x23507c;
    r17 = [(id)r12 loading];
    if (!r17) goto label_0x2350a0;
    r18 = hook_or_fn_0x232708(r12, 0x88be4c, r14);
    goto label_0x235090;

label_0x235088: ;
    r19 = hook_or_fn_0x233d78(r16);
    if ((0 + 1) < r10) goto label_0x234ff8;
    goto label_0x2350b0;

label_0x2350a0: ;
    r20 = [(id)r12 unavailable];
    if (r20) goto label_0x235080;
    goto label_0x235090;

label_0x2350b0: ;
    r21 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r21) goto label_0x234ff4;
    if ((*stack_chk_guard) != v8) goto label_0x2350d4;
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
    r1 = [(id)g_data_0x88e448 allValues];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r2) goto label_0x235140;

label_0x235114: ;
    if ((*v8) == g_data_0x88e000) goto label_0x235124;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] cancel];
    if ((0 + 1) < r2) goto label_0x235118;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r5) goto label_0x235114;
    r6 = [(id)g_data_0x88e448 removeAllObjects];
    r7 = [(id)g_data_0x88e430 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r8) goto label_0x2351a0;

label_0x235174: ;
    if ((*v8) == (*(*v8))) goto label_0x235184;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x233d78((*v8)[0]);
    if ((0 + 1) < r8) goto label_0x235178;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r11) goto label_0x235174;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2351b4;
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
    r1 = [self loadingIndicator];
    r2 = [(id)r1 stopAnimating];
    r3 = [self loadingIndicator];
    r4 = [(id)r3 removeFromSuperview];
    r5 = [self setLoadingIndicator:0];
    r6 = [style objectForKeyedSubscript:@"capsuleScale"];
    r7 = [(id)r6 doubleValue];
    r8 = [self setCapsuleScale:@"capsuleScale"];
    r9 = [style objectForKeyedSubscript:@"fontScale"];
    r10 = [(id)r9 doubleValue];
    r11 = [UIFont monospacedDigitSystemFontOfSize:@"fontScale" weight:style];
    r12 = [self setFont:r11];
    r13 = [self setTextAlignment:1];
    if (!configureLevel) goto label_0x2352c0;
    r14 = [configureLevel stringValue];
    r15 = [@"Lv." stringByAppendingString:r14];
    goto label_0x2352c8;

label_0x2352c0: ;
    r16 = [self setText:@"Lv. —"];
    if (!configureLevel) goto label_0x2352dc;
    r17 = [style objectForKeyedSubscript:@"text"];
    r18 = [UIColor whiteColor];
    r19 = hook_or_fn_0x192304(r17, r18, @"text");
    r20 = [self setTextColor:r19];
    r21 = [style objectForKeyedSubscript:@"fill"];
    r22 = [DAITheme monoAccentBg];
    r23 = hook_or_fn_0x192304(r21, r22, @"fill");
    r24 = [self setBackgroundColor:r23];
    r25 = [self setClipsToBounds:1];
    r26 = [self setUserInteractionEnabled:0];
    if (!configureLevel) goto label_0x2353ac;
    r27 = [NSString stringWithFormat:@"消费等级 %@ 级"];
    goto label_0x2353b4;

label_0x2353ac: ;
    r28 = [self setAccessibilityLabel:@"消费等级暂未取得"];
    if (!configureLevel) goto label_0x2353c4;

label_0x2353c4: ;
    r29 = [self invalidateIntrinsicContentSize];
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
    r1 = [style objectForKeyedSubscript:@"capsuleScale"];
    r2 = [(id)r1 doubleValue];
    r3 = [self setCapsuleScale:@"capsuleScale"];
    r4 = [self setText:0];
    r5 = [style objectForKeyedSubscript:@"fontScale"];
    r6 = [(id)r5 doubleValue];
    r7 = [UIFont systemFontOfSize:@"fontScale" weight:v3];
    r8 = [self setFont:r7];
    r9 = [style objectForKeyedSubscript:@"text"];
    r10 = [UIColor whiteColor];
    r11 = hook_or_fn_0x192304(r9, r10, @"text");
    r12 = [self setTextColor:r11];
    r13 = [style objectForKeyedSubscript:@"fill"];
    r14 = [DAITheme monoAccentBg];
    r15 = hook_or_fn_0x192304(r13, r14, @"fill");
    r16 = [self setBackgroundColor:r15];
    r17 = [self setTextAlignment:1];
    r18 = [self setClipsToBounds:1];
    r19 = [self setUserInteractionEnabled:0];
    r20 = [self setAccessibilityLabel:@"正在读取消费等级"];
    r21 = [self loadingIndicator];
    if (r21) goto label_0x2355b4;
    r22 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:1];
    r23 = [self setLoadingIndicator:r22];
    r24 = [self loadingIndicator];
    r25 = [(id)r24 setUserInteractionEnabled:0];
    r26 = DY_SDK_CALL(CGAffineTransformMakeScale, r24, r14, 0);
    r27 = [self loadingIndicator];
    r28 = [(id)r27 setTransform:&local_0x0];
    r29 = [self loadingIndicator];
    r30 = [self addSubview:r29];
    r31 = [style objectForKeyedSubscript:@"text"];
    r32 = [UIColor whiteColor];
    r33 = hook_or_fn_0x192304(r31, r32, @"text");
    r34 = [self loadingIndicator];
    r35 = [(id)r34 setColor:r33];
    r36 = [self loadingIndicator];
    r37 = [(id)r36 isAnimating];
    if ((r37 & 1)) goto label_0x23564c;
    r38 = [self loadingIndicator];
    r39 = [(id)r38 startAnimating];
    r40 = [self invalidateIntrinsicContentSize];
    r41 = [self setNeedsLayout];
    return;

label_0x2355b4: ;
label_0x23564c: ;
    return;
}

// [0x235660..0x2356f4]
- (CGSize)intrinsicContentSize {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = [super intrinsicContentSize];
    r2 = [self loadingIndicator];
    if (!r2) goto label_0x2356b4;
    r3 = [self capsuleScale];
    goto label_0x2356c0;
    r4 = [self capsuleScale];
    r5 = [self capsuleScale];
    r6 = [self capsuleScale];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = [self layer];
    r5 = [(id)r4 setCornerRadius:d0];
    r6 = [self bounds];
    r7 = DY_SDK_CALL(CGRectGetMidX, r6, @selector(layoutSubviews));
    r8 = [self bounds];
    r9 = DY_SDK_CALL(CGRectGetMidY, r8, @selector(layoutSubviews));
    r10 = [self loadingIndicator];
    r11 = [(id)r10 setCenter:v2];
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

// [0x2357bc..0x2357c8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
