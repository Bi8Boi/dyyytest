// ============================================================================
//  DIProfilePageBridge.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProfilePageBridge : NSObject
//  Layout    : Binary Class @ 0x888360 | Instance Size: 240 bytes
//  Members   : 29 ivars, 29 properties, 59 methods, 29 helper/hook funcs
//  Class Refs: DIInsPlaybackToggleView, NSHashTable, NSThread, UIGestureRecognizer, UIWindow
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x425d84..0x425de4]
DYVal hook_or_fn_0x425d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x42697c(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x425db4;
    r2 = hook_or_fn_0x3e61b4(arg3, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x425dbc;

label_0x425db4: ;
    goto label_0x425dd0;

label_0x425dbc: ;
    r3 = (g_data_0x88fdf0)(arg0, 0, arg2, arg3);
    return r3;

label_0x425dd0: ;
    return (DYVal)DYVal();
}

// [0x425de4..0x425e44]
DYVal hook_or_fn_0x425de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x42697c(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x425e14;
    r2 = hook_or_fn_0x3e61b4(arg3, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x425e1c;

label_0x425e14: ;
    goto label_0x425e30;

label_0x425e1c: ;
    r3 = (g_data_0x88fe00)(arg0, 0, arg2, arg3);
    return r3;

label_0x425e30: ;
    return (DYVal)DYVal();
}

// [0x425e44..0x425f10] // Refs: UIGestureRecognizer
DYVal hook_or_fn_0x425e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x426540(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x425f00;
    r2 = hook_or_fn_0x3e60f4(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x425f00;
    r3 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg3, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x425ef4;
    r5 = DYMsg(arg3, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x425ee4;
    r7 = hook_or_fn_0x426888(r6, r3, arg2, arg3);
    if (!r7) goto label_0x425ee8;
    r8 = DYMsg(arg3, @selector(locationInView:), r6);
    r9 = DYMsg(r7, @selector(isPointInAudioHotzoneInWindow:), r6);
    if (!(r9 & 1)) goto label_0x425ee8;
    goto label_0x425f00;

label_0x425ee4: ;

label_0x425ef4: ;
    return (g_data_0x88fe08)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x425ee8: ;
label_0x425f00: ;
    return (DYVal)DYVal();
}

// [0x425f10..0x425fe8] // Refs: UIGestureRecognizer
DYVal hook_or_fn_0x425f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x426540(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x425f38;
    r2 = hook_or_fn_0x3e60f4(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x425f40;

label_0x425f38: ;
    goto label_0x425fd8;
    r3 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3);
    if (!(r4 & 1)) goto label_0x425fc4;
    r5 = DYMsg(arg2, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x425fb4;
    r7 = hook_or_fn_0x426888(r6, r3);
    if (!r7) goto label_0x425fb8;
    r8 = DYMsg(arg2, @selector(locationInView:), r6);
    r9 = DYMsg(r7, @selector(isPointInAudioHotzoneInWindow:), r6);
    if (!(r9 & 1)) goto label_0x425fb8;
    goto label_0x425f38;

label_0x425fb4: ;

label_0x425fc4: ;
    r10 = (g_data_0x88fe10)(arg0, 1, arg2);
    return r10;

label_0x425f40: ;
label_0x425fb8: ;
label_0x425fd8: ;
    return (DYVal)DYVal();
}

// [0x425fe8..0x426034]
DYVal hook_or_fn_0x425fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45ed64(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x42601c;
    if (!arg2) goto label_0x426018;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef9, arg2, 1);

label_0x426018: ;

label_0x42601c: ;
    return (g_data_0x88fe20)(arg0, arg1);
    return arg2;
}

// [0x426034..0x42605c]
DYVal hook_or_fn_0x426034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fe28)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42656c(arg0, 0, arg2, arg3);
}

// [0x42605c..0x426084]
DYVal hook_or_fn_0x42605c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fe30)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42656c(arg0, 0, arg2, arg3);
}

// [0x426084..0x4260ac]
DYVal hook_or_fn_0x426084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fe38)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42656c(arg0, 1, arg2, arg3);
}

// [0x4260ac..0x4260d4]
DYVal hook_or_fn_0x4260ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fe40)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x42656c(arg0, 1, arg2, arg3);
}

// [0x4260d4..0x42611c]
DYVal hook_or_fn_0x4260d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88fe48)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef8, arg2, arg3);
    if (!r2) goto label_0x426110;
    r3 = DYMsg(r2, @selector(setShown:animated:), 0, 1);

label_0x426110: ;
    return r2;
}

// [0x42611c..0x426164]
DYVal hook_or_fn_0x42611c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88fe50)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef8, arg2, arg3);
    if (!r2) goto label_0x426158;
    r3 = DYMsg(r2, @selector(setShown:animated:), 0, 0);

label_0x426158: ;
    return r2;
}

// [0x426164..0x4261cc]
DYVal hook_or_fn_0x426164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88fe58)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x4261b0;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef8, arg2, arg3);
    if (!r2) goto label_0x4261a4;
    r3 = DYMsg(r2, @selector(setShown:animated:), 0, 0);

label_0x4261a4: ;
    return r2;

label_0x4261b0: ;
    r4 = hook_or_fn_0x45ed64();
    if (!r4) goto label_0x4261c4;
    return hook_or_fn_0x42656c(r2, 1);

label_0x4261c4: ;
    return v0;
}

// [0x4261cc..0x42624c]
DYVal hook_or_fn_0x4261cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d8 = 0.0;
    r1 = (g_data_0x88fe60)(arg0, arg1, arg2, arg3);
    if (d8 <= 0.05) goto label_0x426218;
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x426244;
    return hook_or_fn_0x42656c(arg0, 1, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef8, arg2, arg3);
    if (!r3) goto label_0x426238;
    r4 = DYMsg(r3, @selector(setShown:animated:), 0, 1);

label_0x426238: ;
    return r3;

label_0x426244: ;
    return v0;

label_0x426218: ;
    return (DYVal)DYVal();
}

// [0x42624c..0x42628c]
DYVal hook_or_fn_0x42624c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x426540(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x426270;
    r2 = hook_or_fn_0x3e60f4(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x426278;

label_0x426270: ;
    return v0;

label_0x426278: ;
    return (g_data_0x88fe70)(arg0, arg1, arg2, g_data_0x88fe70);
}

// [0x42628c..0x426300]
DYVal hook_or_fn_0x42628c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v29;
    r1 = (g_data_0x88fe78)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bef7 != 1) goto label_0x4262f4;
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4262f4;
    r3 = hook_or_fn_0x424f70(arg0, 1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x4262f4: ;
    return r1;
}

// [0x426300..0x426340]
DYVal hook_or_fn_0x426300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88fe80)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bef7 != 1) goto label_0x426338;
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x426338;
    return hook_or_fn_0x424f70(arg0, 1, arg2, arg3);

label_0x426338: ;
    return v0;
}

// [0x426340..0x426380]
DYVal hook_or_fn_0x426340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88fe88)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bef7 != 1) goto label_0x426378;
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x426378;
    return hook_or_fn_0x424f70(arg0, 1, arg2, arg3);

label_0x426378: ;
    return v0;
}

// [0x426380..0x4263c0]
DYVal hook_or_fn_0x426380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88fe90)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bef7 != 1) goto label_0x4263b8;
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4263b8;
    return hook_or_fn_0x424f70(arg0, 1, arg2, arg3);

label_0x4263b8: ;
    return v0;
}

// [0x4263c0..0x426400]
DYVal hook_or_fn_0x4263c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88fe98)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bef7 != 1) goto label_0x4263f8;
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4263f8;
    return hook_or_fn_0x424f70(arg0, 1, arg2, arg3);

label_0x4263f8: ;
    return v0;
}

// [0x426400..0x426440]
DYVal hook_or_fn_0x426400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg2 & 1)) goto label_0x42642c;
    if (!(g_data_0x88bef7 & 1)) goto label_0x42642c;
    r1 = hook_or_fn_0x45ed64(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x42642c;

label_0x42642c: ;
    return (g_data_0x88fea0)(arg0, arg1, 1, g_data_0x88fea0);
}

// [0x426440..0x426480]
DYVal hook_or_fn_0x426440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg2 & 1)) goto label_0x42646c;
    if (!(g_data_0x88bef7 & 1)) goto label_0x42646c;
    r1 = hook_or_fn_0x45ed64(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x42646c;

label_0x42646c: ;
    return (g_data_0x88fea8)(arg0, arg1, 1, g_data_0x88fea8);
}

// [0x426480..0x4264c0]
DYVal hook_or_fn_0x426480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg2 & 1)) goto label_0x4264ac;
    if (!(g_data_0x88bef7 & 1)) goto label_0x4264ac;
    r1 = hook_or_fn_0x45ed64(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4264ac;

label_0x4264ac: ;
    return (g_data_0x88feb8)(arg0, arg1, 1, g_data_0x88feb8);
}

// [0x4264c0..0x426500]
DYVal hook_or_fn_0x4264c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg2 & 1)) goto label_0x4264ec;
    if (!(g_data_0x88bef7 & 1)) goto label_0x4264ec;
    r1 = hook_or_fn_0x45ed64(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4264ec;

label_0x4264ec: ;
    return (g_data_0x88fec0)(arg0, arg1, 1, g_data_0x88fec0);
}

// [0x426500..0x426540]
DYVal hook_or_fn_0x426500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88bef7 != 1) goto label_0x426538;
    if (!*(arg0 + 0x20)) goto label_0x426538;
    r1 = hook_or_fn_0x424f70(*(arg0 + 0x20), 1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x426538: ;
    return v0;
}

// [0x426540..0x42656c]
DYVal hook_or_fn_0x426540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    return ((d0 - d1) > 0.3);
}

// [0x42656c..0x426888] // Refs: DIInsPlaybackToggleView, NSHashTable, NSThread
DYVal hook_or_fn_0x42656c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x8;
    DYVal v2;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x426870;
    if (!r1) goto label_0x426870;
    if (g_data_0x88fdc0) goto label_0x4265cc;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88fdc0 = r2;
    r3 = DYMsg(g_data_0x88fdc0, @selector(addObject:), arg0);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef8, arg0, arg3);
    r5 = hook_or_fn_0x45ed64(r4, 0x88bef8, arg0, arg3);
    if (!(r5 & 1)) goto label_0x4266fc;
    r6 = DYMsg(arg0, @selector(image));
    if (!r6) goto label_0x426630;
    r7 = DYMsg(arg0, @selector(image));
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef9, r7, 1);
    r9 = DYMsg(arg0, @selector(setImage:), 0);
    r10 = hook_or_fn_0x4252b8(arg0, &local_0x8, 0, 1);
    if (!r10) goto label_0x426864;
    if (r4) goto label_0x42667c;
    r11 = DYMsg(DYMsg(objc_getClass("DIInsPlaybackToggleView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 64, 112));
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef8, r11, 1);
    r13 = DYMsg(r11, @selector(setBoundPauseIcon:), arg0);
    r14 = hook_or_fn_0x424edc(arg0, 0x88bef8, arg0, 1);
    r15 = DYMsg(r11, @selector(setBoundPlayerVC:), r14);
    r16 = DYMsg(r11, @selector(superview));
    if (r16 == r10) goto label_0x4266c4;
    r17 = DYMsg(r10, @selector(addSubview:), r11);
    r18 = DYMsg(r10, @selector(bounds));
    r19 = DYCallSDK(CGRectGetWidth, r18, 0x88bef8, r11, 1);
    r20 = DYMsg(r10, @selector(bounds));
    r21 = DYCallSDK(CGRectGetHeight, r20, 0x88bef8, r11, 1);
    if (!r7) goto label_0x426770;
    r22 = DYMsg(r7, @selector(frame));
    r23 = DYCallSDK(CGRectGetHeight, r22, 0x88bef8, r11, 1);
    if (0.0 <= 200) goto label_0x426770;
    r24 = DYMsg(r7, @selector(frame));
    r25 = DYCallSDK(CGRectGetHeight, r24, 0x88bef8, r11, 1);
    goto label_0x426794;

label_0x4266fc: ;
    if (!r11) goto label_0x42672c;
    if ((*DYVal(0x88fdc8)) != r11) goto label_0x42671c;
    (*DYVal(0x88fdc8)) = /* weak */ 0;
    r26 = DYMsg(r11, @selector(removeFromSuperview));
    r27 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef8, 0, 1);

label_0x42672c: ;
    r28 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef9);
    if (!r28) goto label_0x426868;
    r29 = DYMsg(arg0, @selector(image));
    if (r29) goto label_0x426868;
    r30 = DYMsg(arg0, @selector(setImage:), r28);
    goto label_0x426868;

label_0x426770: ;
    r31 = hook_or_fn_0x45bcb4();
    if ((r31 & 1)) goto label_0x426780;
    r32 = hook_or_fn_0x45b3a4(r31);
    if (!r32) goto label_0x426794;

label_0x426780: ;

label_0x426794: ;
    r33 = DYMsg(r11, @selector(center));
    if (d0 > 0.5) goto label_0x4267c0;
    r34 = DYMsg(r11, @selector(center));
    if (d0 <= 0.5) goto label_0x4267dc;
    r35 = DYMsg(r11, @selector(setBounds:), v2);
    r36 = DYMsg(r11, @selector(setCenter:), v2);

label_0x4267dc: ;
    r37 = hook_or_fn_0x4253e8(arg0, @"isStatePaused");
    r38 = DYCallSDK(objc_opt_respondsToSelector, r37, @selector(boolValue));
    if (!(r38 & 1)) goto label_0x42684c;
    r39 = DYMsg(r37, @selector(boolValue));
    if (!r39) goto label_0x42684c;
    r40 = DYMsg(arg0, @selector(isHidden));
    if ((r40 & 1)) goto label_0x42684c;
    r41 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x42684c;
    r42 = DYMsg(arg0, @selector(window));
    goto label_0x426850;

label_0x42684c: ;

label_0x426850: ;
    r43 = DYMsg(r11, @selector(setShown:animated:), 0, r29);

label_0x426870: ;
    return arg0;

label_0x4265cc: ;
label_0x426630: ;
label_0x42667c: ;
label_0x4266c4: ;
label_0x42671c: ;
label_0x4267c0: ;
label_0x426864: ;
label_0x426868: ;
    return (DYVal)DYVal();
}

// [0x426888..0x42697c]
DYVal hook_or_fn_0x426888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!(*DYVal(0x88fdc8))) goto label_0x4268c8;
    r1 = DYMsg((*DYVal(0x88fdc8)), @selector(isVisiblyActiveInWindow:), arg0);
    if (!r1) goto label_0x4268c8;
    goto label_0x42695c;
    r2 = DYMsg(g_data_0x88fdc0, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x426944;

label_0x4268f4: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x426904;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bef8);
    if (!r5) goto label_0x42692c;
    r6 = DYMsg(r5, @selector(isVisiblyActiveInWindow:), arg0);
    if ((r6 & 1)) goto label_0x426950;
    if ((0 + 1) < r3) goto label_0x4268f8;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x4268f4;
    goto label_0x42695c;
    (*DYVal(0x88fdc8)) = /* weak */ 0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x426978;
    return 0;

label_0x426978: ;

label_0x4268c8: ;
label_0x4268f8: ;
label_0x426904: ;
label_0x42692c: ;
label_0x426944: ;
label_0x426950: ;
label_0x42695c: ;
    return (DYVal)DYVal();
}

// [0x42697c..0x426a44]
DYVal hook_or_fn_0x42697c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x4269d4;
    r1 = hook_or_fn_0x45ed64(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4269d4;
    r2 = DYMsg(arg0, @selector(view));
    if (!r2) goto label_0x4269dc;
    r3 = DYMsg(arg0, @selector(view));
    r4 = hook_or_fn_0x426a44(r3, arg1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4269dc;

label_0x4269d4: ;
    goto label_0x426a34;

label_0x4269dc: ;
    r5 = DYMsg(arg0, @selector(window));
    if (!r5) goto label_0x426a20;
    r6 = hook_or_fn_0x426888(r5);
    if (!r6) goto label_0x426a28;
    r7 = DYMsg(arg0, @selector(locationInView:), r5);
    r8 = DYMsg(r6, @selector(isPointInAudioHotzoneInWindow:), r5);
    goto label_0x426a2c;

label_0x426a20: ;
    goto label_0x426a30;

label_0x426a28: ;
    return 0;

label_0x426a2c: ;
label_0x426a30: ;
label_0x426a34: ;
    return (DYVal)DYVal();
}

// [0x426a44..0x426d30] // Refs: UIWindow
DYVal hook_or_fn_0x426a44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    if (!arg0) goto label_0x426d1c;
    if (!arg0) goto label_0x426d00;

label_0x426a9c: ;
    r1 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if ((r2 & 1)) goto label_0x426d00;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, r1);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x426ce0;
    r6 = DYMsg(r4, @selector(containsString:), @"Comment");
    if ((r6 & 1)) goto label_0x426d0c;
    r7 = DYMsg(r4, @selector(containsString:), @"Share");
    if ((r7 & 1)) goto label_0x426d0c;
    r8 = DYMsg(r4, @selector(containsString:), @"LongPress");
    if ((r8 & 1)) goto label_0x426d0c;
    r9 = DYMsg(r4, @selector(containsString:), @"Setting");
    if ((r9 & 1)) goto label_0x426d0c;
    r10 = DYMsg(r4, @selector(containsString:), @"Alert");
    if ((r10 & 1)) goto label_0x426d0c;
    r11 = DYMsg(r4, @selector(containsString:), @"Sheet");
    if ((r11 & 1)) goto label_0x426d0c;
    r12 = DYMsg(r4, @selector(containsString:), @"DUXVisualEffect");
    if ((r12 & 1)) goto label_0x426d0c;
    r13 = DYMsg(r4, @selector(containsString:), @"Popup");
    if ((r13 & 1)) goto label_0x426d0c;
    r14 = DYMsg(r4, @selector(containsString:), @"DISettings");
    if ((r14 & 1)) goto label_0x426d0c;
    r15 = DYMsg(r4, @selector(hasPrefix:), @"DIInsLiquidGlass");
    if ((r15 & 1)) goto label_0x426d0c;
    r16 = DYMsg(r4, @selector(hasPrefix:), @"DIInsIGTab");
    if ((r16 & 1)) goto label_0x426d0c;
    r17 = DYMsg(r4, @selector(hasPrefix:), @"DIInsHome");
    if ((r17 & 1)) goto label_0x426d0c;
    r18 = DYMsg(r4, @selector(containsString:), @"UserDetail");
    if ((r18 & 1)) goto label_0x426d0c;
    r19 = DYMsg(r4, @selector(containsString:), @"UserHome");
    if ((r19 & 1)) goto label_0x426d0c;
    r20 = DYMsg(r4, @selector(containsString:), @"SearchViewController");
    if ((r20 & 1)) goto label_0x426d0c;
    r21 = DYMsg(r4, @selector(containsString:), @"IMMessage");
    if ((r21 & 1)) goto label_0x426d0c;
    r22 = DYMsg(r4, @selector(hasPrefix:), @"DIInsPlaybackToggle");
    if ((r22 & 1)) goto label_0x426cdc;
    r23 = DYMsg(r4, @selector(hasPrefix:), @"AWEDPlayer");
    if ((r23 & 1)) goto label_0x426cdc;
    r24 = DYMsg(r4, @selector(hasPrefix:), @"AWEPlayInteraction");
    if ((r24 & 1)) goto label_0x426cdc;
    r25 = DYMsg(r4, @selector(hasPrefix:), @"AWEElementStack");
    if ((r25 & 1)) goto label_0x426cdc;
    r26 = DYMsg(r4, @selector(hasPrefix:), @"AWEFeed");
    if ((r26 & 1)) goto label_0x426cdc;
    r27 = DYMsg(r4, @selector(hasPrefix:), @"AWEAwemePlay");
    if ((r27 & 1)) goto label_0x426cdc;
    r28 = DYMsg(r4, @selector(hasPrefix:), @"AWEStoryContainer");
    if ((r28 & 1)) goto label_0x426cdc;
    r29 = DYMsg(r4, @selector(hasPrefix:), @"AWEProgress");
    if ((r29 & 1)) goto label_0x426cdc;
    r30 = DYMsg(r4, @selector(hasPrefix:), @"TTPlayer");
    if ((r30 & 1)) goto label_0x426cdc;
    r31 = DYMsg(r4, @selector(hasPrefix:), @"TTMetal");
    if ((r31 & 1)) goto label_0x426cdc;
    r32 = DYMsg(r4, @selector(hasPrefix:), @"AWEGradient");
    if ((r32 & 1)) goto label_0x426cdc;
    r33 = DYMsg(r4, @selector(hasPrefix:), @"DDanmaku");
    if ((r33 & 1)) goto label_0x426cdc;
    r34 = DYMsg(r4, @selector(containsString:), @"KnowledgeTouchCapture");
    if (!r34) goto label_0x426ce0;

label_0x426cdc: ;
    r35 = DYMsg(arg0, @selector(nextResponder));
    if (r35) goto label_0x426a9c;
    goto label_0x426d20;
    goto label_0x426d20;

label_0x426d1c: ;
    return arg0;

label_0x426ce0: ;
label_0x426d00: ;
label_0x426d0c: ;
label_0x426d20: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProfilePageBridge

@implementation DIProfilePageBridge

// [0x426d30..0x426d34]
- (BOOL)isMine {
    return self->_isMine;
}

// [0x426d34..0x426d38]
- (void)setIsMine:(BOOL)isMine {
    self->_isMine = isMine;
    return;
}

// [0x426d38..0x426d4c]
- (id)ownerVC {
    return self->_ownerVC;
}

// [0x426d4c..0x426d50]
- (void)setOwnerVC:(id)ownerVC {
    self->_ownerVC = ownerVC;
    return;
}

// [0x426d50..0x426d64]
- (id)headerVC {
    return self->_headerVC;
}

// [0x426d64..0x426d68]
- (void)setHeaderVC:(id)headerVC {
    self->_headerVC = headerVC;
    return;
}

// [0x426d68..0x426d7c]
- (id)navMoreCtrl {
    return self->_navMoreCtrl;
}

// [0x426d7c..0x426d80]
- (void)setNavMoreCtrl:(id)navMoreCtrl {
    self->_navMoreCtrl = navMoreCtrl;
    return;
}

// [0x426d80..0x426d94]
- (id)navSearchCtrl {
    return self->_navSearchCtrl;
}

// [0x426d94..0x426d98]
- (void)setNavSearchCtrl:(id)navSearchCtrl {
    self->_navSearchCtrl = navSearchCtrl;
    return;
}

// [0x426d98..0x426dac]
- (id)navAddFriendCtrl {
    return self->_navAddFriendCtrl;
}

// [0x426dac..0x426db0]
- (void)setNavAddFriendCtrl:(id)navAddFriendCtrl {
    self->_navAddFriendCtrl = navAddFriendCtrl;
    return;
}

// [0x426db0..0x426dc4]
- (id)navBackCtrl {
    return self->_navBackCtrl;
}

// [0x426dc4..0x426dc8]
- (void)setNavBackCtrl:(id)navBackCtrl {
    self->_navBackCtrl = navBackCtrl;
    return;
}

// [0x426dc8..0x426ddc]
- (id)nativeSideBarView {
    return self->_nativeSideBarView;
}

// [0x426ddc..0x426de0]
- (void)setNativeSideBarView:(id)nativeSideBarView {
    self->_nativeSideBarView = nativeSideBarView;
    return;
}

// [0x426de0..0x426df4]
- (id)nativeSearchView {
    return self->_nativeSearchView;
}

// [0x426df4..0x426df8]
- (void)setNativeSearchView:(id)nativeSearchView {
    self->_nativeSearchView = nativeSearchView;
    return;
}

// [0x426df8..0x426e0c]
- (id)nativeAddFriendView {
    return self->_nativeAddFriendView;
}

// [0x426e0c..0x426e10]
- (void)setNativeAddFriendView:(id)nativeAddFriendView {
    self->_nativeAddFriendView = nativeAddFriendView;
    return;
}

// [0x426e10..0x426e24]
- (id)nativeBackView {
    return self->_nativeBackView;
}

// [0x426e24..0x426e28]
- (void)setNativeBackView:(id)nativeBackView {
    self->_nativeBackView = nativeBackView;
    return;
}

// [0x426e28..0x426e3c]
- (id)nativeAvatarCell {
    return self->_nativeAvatarCell;
}

// [0x426e3c..0x426e40]
- (void)setNativeAvatarCell:(id)nativeAvatarCell {
    self->_nativeAvatarCell = nativeAvatarCell;
    return;
}

// [0x426e40..0x426e54]
- (id)avatarSectionCtrl {
    return self->_avatarSectionCtrl;
}

// [0x426e54..0x426e58]
- (void)setAvatarSectionCtrl:(id)avatarSectionCtrl {
    self->_avatarSectionCtrl = avatarSectionCtrl;
    return;
}

// [0x426e58..0x426e6c]
- (id)storyRingCtrl {
    return self->_storyRingCtrl;
}

// [0x426e6c..0x426e70]
- (void)setStoryRingCtrl:(id)storyRingCtrl {
    self->_storyRingCtrl = storyRingCtrl;
    return;
}

// [0x426e70..0x426e84]
- (id)liveCtrl {
    return self->_liveCtrl;
}

// [0x426e84..0x426e88]
- (void)setLiveCtrl:(id)liveCtrl {
    self->_liveCtrl = liveCtrl;
    return;
}

// [0x426e88..0x426e9c]
- (id)nativeEditCell {
    return self->_nativeEditCell;
}

// [0x426e9c..0x426ea0]
- (void)setNativeEditCell:(id)nativeEditCell {
    self->_nativeEditCell = nativeEditCell;
    return;
}

// [0x426ea0..0x426eb4]
- (id)nativeStatsCell {
    return self->_nativeStatsCell;
}

// [0x426eb4..0x426eb8]
- (void)setNativeStatsCell:(id)nativeStatsCell {
    self->_nativeStatsCell = nativeStatsCell;
    return;
}

// [0x426eb8..0x426ecc]
- (id)nativeSegmentView {
    return self->_nativeSegmentView;
}

// [0x426ecc..0x426ed0]
- (void)setNativeSegmentView:(id)nativeSegmentView {
    self->_nativeSegmentView = nativeSegmentView;
    return;
}

// [0x426ed0..0x426ee4]
- (id)nativeSwitchAccountBtn {
    return self->_nativeSwitchAccountBtn;
}

// [0x426ee4..0x426ee8]
- (void)setNativeSwitchAccountBtn:(id)nativeSwitchAccountBtn {
    self->_nativeSwitchAccountBtn = nativeSwitchAccountBtn;
    return;
}

// [0x426ee8..0x426efc]
- (id)nativeAvatarPlusBtn {
    return self->_nativeAvatarPlusBtn;
}

// [0x426efc..0x426f00]
- (void)setNativeAvatarPlusBtn:(id)nativeAvatarPlusBtn {
    self->_nativeAvatarPlusBtn = nativeAvatarPlusBtn;
    return;
}

// [0x426f00..0x426f14]
- (id)nativeFollowBtn {
    return self->_nativeFollowBtn;
}

// [0x426f14..0x426f18]
- (void)setNativeFollowBtn:(id)nativeFollowBtn {
    self->_nativeFollowBtn = nativeFollowBtn;
    return;
}

// [0x426f18..0x426f2c]
- (id)nativeMessageBtn {
    return self->_nativeMessageBtn;
}

// [0x426f2c..0x426f30]
- (void)setNativeMessageBtn:(id)nativeMessageBtn {
    self->_nativeMessageBtn = nativeMessageBtn;
    return;
}

// [0x426f30..0x426f48]
- (id)nativeSimilarBtn {
    return self->_nativeSimilarBtn;
}

// [0x426f48..0x426f4c]
- (void)setNativeSimilarBtn:(id)nativeSimilarBtn {
    self->_nativeSimilarBtn = nativeSimilarBtn;
    return;
}

// [0x426f4c..0x426f50]
- (id)capturedAvatarImage {
    return self->_capturedAvatarImage;
}

// [0x426f50..0x426f6c]
- (void)setCapturedAvatarImage:(id)capturedAvatarImage {
    self->_capturedAvatarImage = capturedAvatarImage;
    return;
}

// [0x426f6c..0x426f70]
- (id)capturedDouyinID {
    return self->_capturedDouyinID;
}

// [0x426f70..0x426f74]
- (void)setCapturedDouyinID:(id)capturedDouyinID {
    self->_capturedDouyinID = capturedDouyinID;
    return;
}

// [0x426f74..0x426f78]
- (id)fetchedAvatarURL {
    return self->_fetchedAvatarURL;
}

// [0x426f78..0x426f7c]
- (void)setFetchedAvatarURL:(id)fetchedAvatarURL {
    self->_fetchedAvatarURL = fetchedAvatarURL;
    return;
}

// [0x426f7c..0x426f80]
- (id)boundUserID {
    return self->_boundUserID;
}

// [0x426f80..0x426f84]
- (void)setBoundUserID:(id)boundUserID {
    self->_boundUserID = boundUserID;
    return;
}

// [0x426f84..0x426f8c]
- (double)desiredHeaderHeight {
    return self->_desiredHeaderHeight;
}

// [0x426f8c..0x426f94]
- (void)setDesiredHeaderHeight:(double)desiredHeaderHeight {
    self->_desiredHeaderHeight = desiredHeaderHeight;
    return;
}

// [0x426f94..0x426f98]
- (double)lastReportedHeaderHeight {
    return self->_lastReportedHeaderHeight;
}

// [0x426f98..0x426f9c]
- (void)setLastReportedHeaderHeight:(double)lastReportedHeaderHeight {
    self->_lastReportedHeaderHeight = lastReportedHeaderHeight;
    return;
}


@end
