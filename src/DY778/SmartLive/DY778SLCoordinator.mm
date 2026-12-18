// ============================================================================
//  DY778SLCoordinator.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLCoordinator : NSObject
//  Layout    : Binary Class @ 0x886c18 | Instance Size: 152 bytes
//  Members   : 18 ivars, 18 properties, 53 methods, 36 helper/hook funcs
//  Pref Keys : DY778.SuperLucky.Native
//  Class Refs: BDXLynxView, BDXPopupViewController, DAITheme, DY778LiveFloatingButton, DY778SLAuto, DY778SLPanel, IESECXBridgeEvent, IESLiveAudienceViewController (+38 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x349124..0x349164] // Refs: UIView
DYVal hook_or_fn_0x349124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x2f751c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x349164..0x3492e4] // Refs: NSArray
DYVal hook_or_fn_0x349164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x40;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x3499e0(arg1, 1, arg0[0x20], arg3);
    if (!r1) goto label_0x34925c;
    r2 = hook_or_fn_0x348134(r1, 1, arg0[0x20], arg3);
    r3 = hook_or_fn_0x349ddc(arg0[0x28], r2, arg0[0x30], arg3);
    r4 = DYCallSDK(CGRectIsNull, r2, r2, arg0[0x30], arg3);
    if ((r4 & 1)) goto label_0x3491f0;
    r5 = DYCallSDK(CGRectIsEmpty, r4, r2, arg0[0x30], arg3);
    if (!(r5 & 1)) goto label_0x349288;

label_0x3491f0: ;
    r6 = hook_or_fn_0x348aa8(arg0[0x28], arg1, 1, r2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3492e0;
    return v30;

label_0x349288: ;
    if (!arg3) goto label_0x3492b8;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 1);
    goto label_0x3492bc;

label_0x3492b8: ;

label_0x3492bc: ;
    r8 = (arg0[0x50][0x50][0x10])(arg0[0x50][0x50], arg0[0x50][0x30], arg2, 0);
    if (arg3) goto label_0x349258;
    goto label_0x34925c;

label_0x3492e0: ;

label_0x349258: ;
label_0x34925c: ;
    return (DYVal)DYVal();
}

// [0x3492e4..0x349990] // Refs: IESLivePKChatGuestInfoView, IESLivePKChatSlotView, NSArray, NSDictionary
DYVal hook_or_fn_0x3492e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x110, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x2f751c(arg0, @"userService", arg2, arg3);
    r2 = hook_or_fn_0x2f751c(r1, @"config", arg2, arg3);
    r3 = hook_or_fn_0x2f7764(r2, @"config", arg2, arg3);
    r4 = hook_or_fn_0x2f751c(arg0, @"delegate", arg2, arg3);
    r5 = hook_or_fn_0x2f751c(r4, @"roomModel", arg2, arg3);
    r6 = hook_or_fn_0x2f7764(r5, @"roomModel", arg2, arg3);
    r7 = hook_or_fn_0x2f751c(arg0, @"uidToGuestView", arg2, arg3);
    r8 = hook_or_fn_0x2f751c(arg0, @"slots", arg2, arg3);
    r9 = hook_or_fn_0x348964(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x349408;
    r10 = DYMsg(r3, @selector(isEqual:), arg2);
    if (!r10) goto label_0x349430;

label_0x349408: ;
    if (!r6) goto label_0x34941c;
    r11 = DYMsg(r6, @selector(isEqual:), arg2);
    if (!r11) goto label_0x349430;

label_0x34941c: ;
    goto label_0x349434;

label_0x349430: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r7, r12);
    if (!(r13 & 1)) goto label_0x349954;
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r8, r14);
    if (@selector(iconOnlyMode) != 1) goto label_0x349954;
    if (!(r15 & 1)) goto label_0x349954;
    r16 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r16) goto label_0x349944;

label_0x3494bc: ;

label_0x3494c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3494d4;
    r17 = DYCallSDK(objc_enumerationMutation, r7);

label_0x3494d4: ;
    r18 = DYMsg(r7, @selector(objectForKeyedSubscript:), v8[0]);
    r19 = DYCallSDK(objc_opt_isKindOfClass, r18, DYCallSDK(NSClassFromString, @"IESLivePKChatGuestInfoView"), v8[0]);
    if (!(r19 & 1)) goto label_0x349918;
    r20 = hook_or_fn_0x348964(r18, arg0, v8[0]);
    if (!r20) goto label_0x349918;
    r21 = hook_or_fn_0x2f751c(r18, @"isPreView", v8[0]);
    r22 = DYMsg(r21, @selector(boolValue));
    if ((r22 & 1)) goto label_0x349910;
    r23 = hook_or_fn_0x2f751c(r18, @"isConnecting", v8[0]);
    r24 = DYMsg(r23, @selector(boolValue));
    if ((r24 & 1)) goto label_0x349918;
    r25 = hook_or_fn_0x2f751c(r18, @"guest", v8[0]);
    r26 = hook_or_fn_0x2f751c(r25, @"linkmicIdStr", v8[0]);
    r27 = hook_or_fn_0x191d50(r26, @"linkmicIdStr", v8[0]);
    if (!r27) goto label_0x3495a8;
    goto label_0x3495e4;

label_0x3495a8: ;
    r28 = hook_or_fn_0x2f751c(r25, @"linkmicID");
    r29 = hook_or_fn_0x191d50(r28, @"linkmicID");
    r30 = hook_or_fn_0x191d50(v8[0], @"linkmicID");
    r31 = DYMsg(r29, @selector(length));
    if (!r31) goto label_0x349908;
    r32 = DYMsg(r30, @selector(isEqual:), r29);
    if ((r32 & 1)) goto label_0x34963c;
    r33 = hook_or_fn_0x348134(r25, @"linkmicID", r29);
    r34 = DYMsg(r30, @selector(isEqual:), r33);
    if (!r34) goto label_0x349908;

label_0x34963c: ;
    r35 = DYMsg(r18, @selector(superview));
    if (!r35) goto label_0x349688;

label_0x349654: ;
    if (r35 == arg0) goto label_0x349688;
    r36 = DYCallSDK(objc_opt_isKindOfClass, r35, DYCallSDK(NSClassFromString, @"IESLivePKChatSlotView"));
    if ((r36 & 1)) goto label_0x34968c;
    r37 = DYMsg(r35, @selector(superview));
    if (r37) goto label_0x349654;

label_0x349688: ;
    if (!r37) goto label_0x349904;

label_0x34968c: ;
    r38 = DYMsg(r8, @selector(containsObject:), r37);
    if (!r38) goto label_0x349904;
    r39 = hook_or_fn_0x349124(r37, @"infoView", r37);
    r40 = hook_or_fn_0x349990(r39, r18, r37);
    if (!r40) goto label_0x349900;
    r41 = hook_or_fn_0x2f751c(r37, @"isPreView", r37);
    r42 = DYMsg(r41, @selector(boolValue));
    if ((r42 & 1)) goto label_0x3498fc;
    r43 = hook_or_fn_0x2f751c(r37, @"isConnecting", r37);
    r44 = DYMsg(r43, @selector(boolValue));
    if (!(r44 & 1)) goto label_0x349720;
    goto label_0x349904;

label_0x349720: ;
    r45 = hook_or_fn_0x3499e0(r25, 0);
    if (!r45) goto label_0x349928;
    r46 = hook_or_fn_0x2f751c(r37, @"user");
    if (!r46) goto label_0x3497c4;
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe8), (v29 - 0xf0), 1);
    r48 = hook_or_fn_0x348134(r47, @"user", (v29 - 0xe8), (v29 - 0xf0));
    if (!r48) goto label_0x3497c4;
    r49 = hook_or_fn_0x348134(r45, @"user", (v29 - 0xe8), (v29 - 0xf0));
    r50 = DYMsg(r48, @selector(isEqual:), r49);
    if (r50) goto label_0x3497c8;
    goto label_0x3498f4;

label_0x3497c4: ;

label_0x3497c8: ;
    r51 = hook_or_fn_0x349124(r18, @"scoreView");
    r52 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r53 = DYMsg(@[@"acceptButton", @"closeButton", @"statusLabel", @"silenceView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x110, 16);
    if (!r53) goto label_0x349878;

label_0x349818: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x349830;
    r54 = DYCallSDK(objc_enumerationMutation, @[@"acceptButton", @"closeButton", @"statusLabel", @"silenceView"]);

label_0x349830: ;
    r55 = hook_or_fn_0x349124(r18, v8[0]);
    if (!r55) goto label_0x349854;
    r56 = DYMsg(r52, @selector(addObject:), r55);
    if ((0 + 1) < r53) goto label_0x34981c;
    r57 = DYMsg(@[@"acceptButton", @"closeButton", @"statusLabel", @"silenceView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x110, 16);
    if (r57) goto label_0x349818;

label_0x349878: ;
    r58 = hook_or_fn_0x349124(r37, @"nameLabel");
    if (!r58) goto label_0x34989c;
    r59 = DYMsg(r52, @selector(addObject:), r58);

label_0x34989c: ;
    r60 = hook_or_fn_0x349124(r18, @"nameLabel");
    r61 = DYMsg(r37, @selector(bounds));
    r62 = (r61[0x10])(r61, r37, r51, r60);
    if ((0 + 1) < r58) goto label_0x3494c4;
    goto label_0x349934;

label_0x349928: ;
    goto label_0x349900;

label_0x349934: ;
    r63 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r63) goto label_0x3494bc;
    if (stack_chk_guard != v8) goto label_0x34998c;
    return arg0;

label_0x34998c: ;

label_0x349434: ;
label_0x3495e4: ;
label_0x34981c: ;
label_0x349854: ;
label_0x3498f4: ;
label_0x3498fc: ;
label_0x349900: ;
label_0x349904: ;
label_0x349908: ;
label_0x349910: ;
label_0x349918: ;
label_0x349944: ;
label_0x349954: ;
    return (DYVal)DYVal();
}

// [0x349990..0x3499e0]
DYVal hook_or_fn_0x349990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x3499cc;
    if (!arg1) goto label_0x3499cc;
    if (arg1 == arg0) goto label_0x3499c8;
    r1 = DYMsg(arg1, @selector(isDescendantOfView:), arg0);
    goto label_0x3499cc;

label_0x3499c8: ;
    return 1;

label_0x3499cc: ;
    return (DYVal)DYVal();
}

// [0x3499e0..0x349da4] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x3499e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x48, local_0x68, local_0x70;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x348134(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x349a6c;
    r2 = hook_or_fn_0x2f751c(arg0, @"preLink", arg2, v30);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x349a44;
    goto label_0x349a6c;

label_0x349a44: ;
    r4 = hook_or_fn_0x2f751c(arg0, @"inWaitingList");
    r5 = DYMsg(r4, @selector(boolValue));
    if (!(r5 & 1)) goto label_0x349a90;

label_0x349a6c: ;
    if (stack_chk_guard != v8) goto label_0x349da0;
    return 0;

label_0x349a90: ;
    r6 = hook_or_fn_0x2f751c(arg0, @"room");
    r7 = hook_or_fn_0x2f751c(arg0, @"user");
    r8 = hook_or_fn_0x2f751c(r7, @"currentRoomID");
    if (!r8) goto label_0x349b28;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x60), (v29 - 0x68), 1);
    r10 = hook_or_fn_0x347658(r9, @"currentRoomID", (v29 - 0x60), (v29 - 0x68));
    goto label_0x349b2c;

label_0x349b28: ;

label_0x349b2c: ;
    r11 = hook_or_fn_0x2f751c(arg0, @"roomID");
    if (!r11) goto label_0x349b84;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x68, 1);
    r13 = hook_or_fn_0x347658(r12, @"roomID", &local_0x70, &local_0x68);
    goto label_0x349b88;

label_0x349b84: ;

label_0x349b88: ;
    r14 = hook_or_fn_0x347658(r6);
    if (!(0 & 1)) goto label_0x349bac;
    if (!0) goto label_0x349c0c;
    goto label_0x349d60;

label_0x349bac: ;
    r15 = hook_or_fn_0x2f751c(arg0, @"isAnchor");
    r16 = DYMsg(r15, @selector(boolValue));
    if (!(r16 & 1)) goto label_0x349bdc;
    if (!0) goto label_0x349c0c;
    goto label_0x349d60;

label_0x349bdc: ;
    r17 = hook_or_fn_0x348110(r6);
    r18 = DYMsg(r17, @selector(isEqual:), r1);
    if (!(r18 & 1)) goto label_0x349cf4;
    if (0) goto label_0x349d60;

label_0x349c0c: ;
    if (r14) goto label_0x349d60;
    if (!0) goto label_0x349d60;
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x28, 4);
    r21 = DYMsg(r20, @selector(mutableCopy));
    if (!r18) goto label_0x349cb8;
    r22 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r18, @"room");

label_0x349cb8: ;
    r23 = hook_or_fn_0x2f751c(arg0, @"linkStatus");
    if (!r23) goto label_0x349ce8;
    r24 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r23, @"linkStatus");
    goto label_0x349d68;

label_0x349cf4: ;
    r25 = hook_or_fn_0x2f751c(arg0, @"linkStatus");
    r26 = DYMsg(r25, @selector(integerValue));
    if (r26 != 2) goto label_0x349d88;
    if (!0) goto label_0x349d88;
    r27 = DYMsg(0, @selector(isEqual:), arg2);
    if ((r27 & 1)) goto label_0x349d88;
    if (!0) goto label_0x349d40;
    r28 = DYMsg(0, @selector(isEqual:), 0);
    if (!r28) goto label_0x349d88;

label_0x349d40: ;
    if (!r14) goto label_0x349d98;
    r29 = DYMsg(r14, @selector(isEqual:), 0);
    if (!(r29 & 1)) goto label_0x349d8c;
    if (!0) goto label_0x349c0c;
    goto label_0x349a70;

label_0x349d8c: ;
    goto label_0x349d68;

label_0x349d98: ;
    goto label_0x349bd0;

label_0x349da0: ;

label_0x349a70: ;
label_0x349bd0: ;
label_0x349ce8: ;
label_0x349d60: ;
label_0x349d68: ;
label_0x349d88: ;
    return (DYVal)DYVal();
}

// [0x349da4..0x349ddc]
DYVal hook_or_fn_0x349da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 7, arg3);
    return __Block_object_assign((arg0 + 0x58), arg1[0x58], 7, arg3);
}

// [0x349ddc..0x349ed8] // Refs: NSValue
DYVal hook_or_fn_0x349ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v10, v12, v9;
    if (!arg1) goto label_0x349e18;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x349e1c;

label_0x349e18: ;

label_0x349e1c: ;
    r2 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x349e40;
    r4 = DYMsg(0, @selector(objCType));
    r5 = DYCallSDK(strcmp, r4, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (!r5) goto label_0x349e60;
    return arg0;
    r6 = DYMsg(0, @selector(CGRectValue));
    if (v12 > 9218868437227405311) goto label_0x349e40;
    if (((CGRectNull > 9218868437227405311) & 1)) goto label_0x349e40;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x349e40;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x349e40;
    r7 = DYCallSDK(CGRectIsEmpty, r6, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (r7) goto label_0x349e40;
    r8 = DYMsg(arg2, @selector(bounds));
    r9 = DYCallSDK(CGRectIntersection, r8, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    goto label_0x349e44;

label_0x349e40: ;
label_0x349e44: ;
label_0x349e60: ;
    return (DYVal)DYVal();
}

// [0x349ed8..0x349f70] // Refs: NSMutableArray
DYVal hook_or_fn_0x349ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v5;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), ((v5 == 0) ? DYVal(NSArray0__struct ) : DYVal(v5)));
    if (!arg0[0x20]) goto label_0x349f30;
    r2 = DYMsg(r1, @selector(addObject:), arg0[0x20]);

label_0x349f30: ;
    if (!arg0[0x28]) goto label_0x349f3c;
    r3 = DYMsg(r1, @selector(addObject:), arg0[0x28]);

label_0x349f3c: ;
    r4 = (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    return arg1;
}

// [0x349f70..0x34a02c]
DYVal hook_or_fn_0x349f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"linkmicIdStr", @"linkmicID", @"linkmicId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x34a00c;

label_0x349fb0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x349fc0;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"linkmicIdStr", @"linkmicID", @"linkmicId"]);
    r3 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x191d50(r3, (*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x349ff4;
    r6 = DYMsg(r4, @selector(isEqual:), @"0");
    if (!r6) goto label_0x34a010;
    if ((0 + 1) < r1) goto label_0x349fb4;
    r7 = DYMsg(@[@"linkmicIdStr", @"linkmicID", @"linkmicId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x349fb0;

label_0x34a00c: ;
    if (stack_chk_guard != v8) goto label_0x34a028;
    return 0;

label_0x34a028: ;

label_0x349fb4: ;
label_0x349fc0: ;
label_0x349ff4: ;
label_0x34a010: ;
    return (DYVal)DYVal();
}

// [0x34a02c..0x34a348] // Refs: IESLiveMediaMultiLinkerInfoView, IESLiveMultiLinkerInfoView, NSDictionary
DYVal hook_or_fn_0x34a02c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x40, local_0x80, local_0x88, local_0x90;
    DYVal stack_chk_guard, v4, v5, v8;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r1) goto label_0x34a2dc;

label_0x34a0b8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x34a0c8;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x34a0c8: ;
    r3 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"IESLiveMultiLinkerInfoView"));
    if ((r3 & 1)) goto label_0x34a0e8;
    r4 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"IESLiveMediaMultiLinkerInfoView"));
    if (!(r4 & 1)) goto label_0x34a2c0;
    r5 = DYMsg(v8[0], @selector(bounds));
    if (d2 > 50) goto label_0x34a2c0;
    r6 = DYMsg(v8[0], @selector(bounds));
    if (d3 > 40) goto label_0x34a2c0;
    r7 = hook_or_fn_0x348964(v8[0], arg2);
    if (!r7) goto label_0x34a2c0;
    r8 = hook_or_fn_0x2f751c(v8[0], @"provider");
    if (!r8) goto label_0x34a150;
    if (r8 == arg1) goto label_0x34a150;
    r9 = hook_or_fn_0x34886c(r8, arg3);
    if (!r9) goto label_0x34a2b8;

label_0x34a150: ;
    r10 = hook_or_fn_0x2f751c(v8[0], @"user");
    if (!r10) goto label_0x34a180;
    goto label_0x34a19c;

label_0x34a180: ;
    r11 = hook_or_fn_0x2f751c(v8[0], @"guest");
    r12 = hook_or_fn_0x348134(r11, @"guest");
    if (r12) goto label_0x34a204;
    if (!r11) goto label_0x34a204;
    r13 = hook_or_fn_0x2f751c(r11, @"user");
    if (r13) goto label_0x34a2a8;
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x80, 1);
    r15 = hook_or_fn_0x348134(r14, @"user", &local_0x88, &local_0x80);

label_0x34a204: ;
    r16 = hook_or_fn_0x349f70(r11);
    if (!r16) goto label_0x34a228;
    goto label_0x34a23c;

label_0x34a228: ;
    r17 = hook_or_fn_0x349f70(v8[0]);
    if (!r15) goto label_0x34a250;
    r18 = DYMsg(r15, @selector(isEqual:), v4);
    if (!r18) goto label_0x34a298;

label_0x34a250: ;
    if (!v5) goto label_0x34a264;
    if (!r17) goto label_0x34a264;
    r19 = DYMsg(r17, @selector(isEqual:), v5);
    if (!r19) goto label_0x34a298;

label_0x34a264: ;
    r20 = DYMsg(r15, @selector(isEqual:), v4);
    if ((r20 & 1)) goto label_0x34a27c;
    if (!v5) goto label_0x34a298;
    r21 = DYMsg(r17, @selector(isEqual:), v5);
    if (!r21) goto label_0x34a298;

label_0x34a27c: ;
    if (!0) goto label_0x34a28c;
    if (0 != v8[0]) goto label_0x34a2f0;
    goto label_0x34a29c;

label_0x34a298: ;
    if ((0 + 1) < r1) goto label_0x34a0bc;
    r22 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r22) goto label_0x34a0b8;
    goto label_0x34a2e0;

label_0x34a2dc: ;
    goto label_0x34a314;
    if (stack_chk_guard != v8) goto label_0x34a344;
    return 0;

label_0x34a344: ;

label_0x34a0bc: ;
label_0x34a0e8: ;
label_0x34a19c: ;
label_0x34a23c: ;
label_0x34a28c: ;
label_0x34a29c: ;
label_0x34a2a8: ;
label_0x34a2b8: ;
label_0x34a2c0: ;
label_0x34a2e0: ;
label_0x34a2f0: ;
label_0x34a314: ;
    return (DYVal)DYVal();
}

// [0x34a348..0x34a4d0] // GlobalBlock struct @ 0x747e90 | Refs: IESLivePKChatGuestListView, IESLivePKComponentInteractScore, NSHashTable
DYVal __global_block_invoke_0x34a348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ed98 = r1;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eda0 = r2;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ed90 = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88edb0 = r4;
    r5 = DYMsg(@[@"IESLivePKAudienceFragment", @"IESLiveMultiLinkerAudienceFragment", @"IESLiveRevenueInteractLinkerAudienceFragment", @"IESLiveMultiLinkerMediaAudienceFragment"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x34a440;

label_0x34a3f4: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88edb0))) goto label_0x34a404;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"IESLivePKAudienceFragment", @"IESLiveMultiLinkerAudienceFragment", @"IESLiveRevenueInteractLinkerAudienceFragment", @"IESLiveMultiLinkerMediaAudienceFragment"]);
    r7 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), @"componentMount", g_data_0x88ed90, 0);
    r8 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), @"componentUnmount", g_data_0x88ed90, 1);
    if ((0 + 1) < r5) goto label_0x34a3f8;
    r9 = DYMsg(@[@"IESLivePKAudienceFragment", @"IESLiveMultiLinkerAudienceFragment", @"IESLiveRevenueInteractLinkerAudienceFragment", @"IESLiveMultiLinkerMediaAudienceFragment"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x34a3f4;
    r10 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, @"IESLivePKComponentInteractScore"), @"setupView", g_data_0x88ed98, 0);
    r11 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, @"IESLivePKComponentInteractScore"), @"componentContainerFrameChanged", g_data_0x88ed98, 0);
    r12 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, @"IESLivePKComponentInteractScore"), @"clean", g_data_0x88ed98, 1);
    r13 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, @"IESLivePKChatGuestListView"), @"updateSlotsView", g_data_0x88eda0, 0);
    r14 = hook_or_fn_0x34a4d0(DYCallSDK(NSClassFromString, @"IESLivePKChatGuestListView"), @"clearListView", g_data_0x88eda0, 1);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x34a4cc;
    return r14;

label_0x34a4cc: ;

label_0x34a3f8: ;
label_0x34a404: ;
label_0x34a440: ;
    return (DYVal)DYVal();
}

// [0x34a4d0..0x34a5f4]
DYVal hook_or_fn_0x34a4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, arg0, r1, arg2, arg3);
    if (!r2) goto label_0x34a5c4;
    r3 = DYCallSDK(method_getNumberOfArguments, r2, r1, arg2, arg3);
    if (r3 != 2) goto label_0x34a5c4;
    r4 = DYCallSDK(method_getReturnType, r2, (v29 - 0x40), 8, arg3);
    if (stack_chk_guard != 0x76) goto label_0x34a5c4;
    r5 = DYCallSDK(imp_implementationWithBlock, &local_0x0, (v29 - 0x40), 8, arg3);
    r6 = hook_or_fn_0x190c48(arg0, r1, r5, (&local_0x40 + 0x18));
    if ((r6 & 1)) goto label_0x34a598;
    r7 = DYCallSDK(imp_removeBlock, r5, r1, r5, (&local_0x40 + 0x18));

label_0x34a598: ;
    r8 = DYMsg(@"连线主播人数 / ", @selector(stringByAppendingString:), arg1);
    r9 = hook_or_fn_0x19213c(r8, r6, arg1);
    r10 = __Block_object_dispose(&local_0x40, 8, arg1);
    if (stack_chk_guard != v8) goto label_0x34a5dc;
    return arg1;

label_0x34a5dc: ;
    goto label_0x34a5e4;
    r11 = __Block_object_dispose(&local_0x40, 8);
    goto label_0x34a5f0;
    r12 = __Unwind_Resume(r11, 8);

label_0x34a5c4: ;
label_0x34a5e4: ;
label_0x34a5f0: ;
    return (DYVal)DYVal();
}

// [0x34a5f4..0x34a634]
DYVal hook_or_fn_0x34a5f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21, v8;
    r1 = (v8[0x8][0x18])(arg1, v21, arg2, arg3);
    r2 = hook_or_fn_0x34a634(arg1, arg0[0x20], arg0[0x38], arg3);
    return arg1;
}

// [0x34a634..0x34a6f8] // Refs: NSThread
DYVal hook_or_fn_0x34a634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v0, v2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x34a67c;
    if (arg1 == g_data_0x88ed90) goto label_0x34a6bc;
    if (arg2) goto label_0x34a6d0;
    goto label_0x34a6e0;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    goto label_0x34a6e8;

label_0x34a6bc: ;
    if (!arg2) goto label_0x34a6dc;
    r3 = DYMsg(g_data_0x88edb0, @selector(addObject:), arg0);
    r4 = DYMsg(arg1, @selector(removeObject:), arg0);
    goto label_0x34a6e4;

label_0x34a6dc: ;
    r5 = DYMsg(v0, @selector(removeObject:), v2);
    r6 = DYMsg(arg1, @selector(addObject:), arg0);

label_0x34a6e4: ;
    r7 = hook_or_fn_0x34686c();
    return arg0;

label_0x34a67c: ;
label_0x34a6d0: ;
label_0x34a6e0: ;
label_0x34a6e8: ;
    return (DYVal)DYVal();
}

// [0x34a6f8..0x34a708]
DYVal hook_or_fn_0x34a6f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x34a634(v8, arg1, arg0[0x30], arg3);
}

// [0x34d8fc..0x34d9ec] // Refs: NSMutableArray
DYVal hook_or_fn_0x34d8fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x34d9cc;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x34d9d0;
    r3 = DYMsg(r1, @selector(count));
    if (r3 >= arg1) goto label_0x34d9d0;
    r4 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x34d9bc;

label_0x34d984: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x34d994;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(r1, @selector(count));
    if (r8 >= arg1) goto label_0x34d9bc;
    r9 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x34d988;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x34d984;
    goto label_0x34d938;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x34d9e8;
    return NSArray0__struct;

label_0x34d9e8: ;

label_0x34d938: ;
label_0x34d988: ;
label_0x34d994: ;
label_0x34d9bc: ;
label_0x34d9cc: ;
label_0x34d9d0: ;
    return (DYVal)DYVal();
}

// [0x34d9ec..0x34daa4]
DYVal hook_or_fn_0x34d9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x34da94;
    r2 = DYMsg(arg0, @selector(window));
    r3 = DYMsg(r2, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x34da44;
    goto label_0x34da94;

label_0x34da54: ;
    if (!arg0) goto label_0x34da90;
    r4 = DYMsg(arg0, @selector(isHidden));
    if ((r4 & 1)) goto label_0x34da90;
    r5 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x34da90;
    r6 = DYMsg(arg0, @selector(superview));
    goto label_0x34da54;
    return r6;

label_0x34da44: ;
label_0x34da90: ;
label_0x34da94: ;
    return (DYVal)DYVal();
}

// [0x34daa4..0x34db10] // Refs: UIViewController
DYVal hook_or_fn_0x34daa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x34dafc;

label_0x34dac8: ;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if ((r2 & 1)) goto label_0x34daf8;
    r3 = DYMsg(arg0, @selector(nextResponder));
    if (!r3) goto label_0x34dafc;
    goto label_0x34dac8;
    return r3;

label_0x34daf8: ;
label_0x34dafc: ;
    return (DYVal)DYVal();
}

// [0x34db10..0x34e090] // Refs: NSArray, NSDictionary, NSMutableArray, NSNull
DYVal hook_or_fn_0x34db10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v29, v30, v8, v9;
    if (!arg1) goto label_0x34de08;
    if (!arg0) goto label_0x34ddfc;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x34ddfc;
    r2 = hook_or_fn_0x190d78(arg0, @"globalProps", arg2, v30);
    if (r2) goto label_0x34db98;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34db98: ;
    r4 = hook_or_fn_0x190d78(arg0, @"sourceData");
    if (r4) goto label_0x34dbd0;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34dbd0: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    if (r4) goto label_0x34dbf8;
    if (r2) goto label_0x34dc04;
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x34dd24;

label_0x34dc30: ;

label_0x34dc34: ;
    if ((*DYVal(v8)) == v9) goto label_0x34dc44;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x34dc44: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x34dd00;
    r11 = DYMsg(@[@"room_id", @"roomID", @"roomId", @"roomIdStr", @"room_id_str"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r11) goto label_0x34dd00;

label_0x34dc74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x34dc84;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"room_id", @"roomID", @"roomId", @"roomIdStr", @"room_id_str"]);

label_0x34dc84: ;
    r13 = DYMsg(v8[0], @selector(objectForKey:), v8[0]);
    if (!r13) goto label_0x34dce4;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r13 == r14) goto label_0x34dce4;
    r15 = hook_or_fn_0x2f7764(r13, v8[0]);
    r16 = DYMsg(arg2, @selector(isEqual:), r15);
    if (!r16) goto label_0x34de10;
    if ((0 + 1) < r11) goto label_0x34dc78;
    r17 = DYMsg(@[@"room_id", @"roomID", @"roomId", @"roomIdStr", @"room_id_str"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r17) goto label_0x34dc74;

label_0x34dd00: ;
    if ((0 + 1) < v8) goto label_0x34dc34;
    r18 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r18) goto label_0x34dc30;

label_0x34dd24: ;
    r19 = hook_or_fn_0x190d78(arg0, @"params");
    r20 = hook_or_fn_0x190d78(r19, @"originURL");
    r21 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x34dd8c;
    r23 = DYMsg(r20, @selector(absoluteString));

label_0x34dd8c: ;
    r24 = DYMsg(objc_getClass("NSString"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x34de28;
    r26 = DYMsg(r23, @selector(length));
    if (r26 > 0x8000) goto label_0x34de28;
    r27 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r23);
    r28 = DYMsg(r27, @selector(queryItems));
    r29 = DYMsg(r28, @selector(count));
    if (r29 < 0x101) goto label_0x34de30;
    goto label_0x34df28;

label_0x34ddfc: ;
    goto label_0x34df30;

label_0x34de08: ;
    goto label_0x34e068;
    goto label_0x34df2c;

label_0x34de28: ;
    goto label_0x34df2c;
    r30 = DYMsg(r27, @selector(queryItems));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r31) goto label_0x34df10;

label_0x34de68: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34de78;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x34de78: ;
    r33 = DYMsg(v8[0], @selector(name));
    r34 = DYMsg(r33, @selector(isEqual:), @"room_id");
    if (!r34) goto label_0x34dee4;
    if (0) goto label_0x34df04;
    r35 = DYMsg(v8[0], @selector(value));
    r36 = hook_or_fn_0x2f7764(r35, @"room_id");
    r37 = DYMsg(arg2, @selector(isEqual:), r36);
    if (!r37) goto label_0x34df04;
    if ((0 + 1) < r31) goto label_0x34de6c;
    r38 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r38) goto label_0x34de68;
    goto label_0x34df08;

label_0x34df04: ;

label_0x34df08: ;
    goto label_0x34df18;

label_0x34df10: ;

label_0x34df28: ;
    if ((1 & 1)) goto label_0x34e068;
    if ((r36 & 1)) goto label_0x34e068;
    r39 = hook_or_fn_0x34daa4(1);
    if (!r39) goto label_0x34df7c;
    r40 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r39);
    goto label_0x34df80;

label_0x34df7c: ;
    r41 = DYMsg(v0, @selector(new));
    r42 = DYMsg(r41, @selector(count));
    if ((0 < r42) != 1) goto label_0x34e05c;
    r43 = DYMsg(r41, @selector(objectAtIndex:), 0);
    if (r43 == arg1) goto label_0x34e058;
    r44 = DYMsg(@[@"parentViewController", @"presentingViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r44) goto label_0x34e04c;

label_0x34dfe0: ;
    if ((*DYVal(v8)) == (*DYVal(arg1))) goto label_0x34dff0;
    r45 = DYCallSDK(objc_enumerationMutation, @[@"parentViewController", @"presentingViewController"]);

label_0x34dff0: ;
    r46 = hook_or_fn_0x190d78(r43, v8[0]);
    r47 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r46, r47);
    if (!(r48 & 1)) goto label_0x34e030;
    r49 = DYMsg(r41, @selector(containsObject:), r46);
    if ((r49 & 1)) goto label_0x34e030;
    r50 = DYMsg(r41, @selector(addObject:), r46);
    if ((0 + 1) < r44) goto label_0x34dfe4;
    r51 = DYMsg(@[@"parentViewController", @"presentingViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r51) goto label_0x34dfe0;
    goto label_0x34df90;
    if (stack_chk_guard != v8) goto label_0x34e08c;
    return r51;

label_0x34e08c: ;

label_0x34dbf8: ;
label_0x34dc04: ;
label_0x34dc78: ;
label_0x34dce4: ;
label_0x34de10: ;
label_0x34de30: ;
label_0x34de6c: ;
label_0x34dee4: ;
label_0x34df18: ;
label_0x34df2c: ;
label_0x34df30: ;
label_0x34df80: ;
label_0x34df90: ;
label_0x34dfe4: ;
label_0x34e030: ;
label_0x34e04c: ;
label_0x34e058: ;
label_0x34e05c: ;
label_0x34e068: ;
    return (DYVal)DYVal();
}

// [0x34e090..0x34e124]
DYVal hook_or_fn_0x34e090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x34e100;

label_0x34e0c4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x34e0d4;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);
    r3 = DYMsg((*DYVal(v8))[0], @selector(containsString:), arg1);
    if ((r3 & 1)) goto label_0x34e0fc;
    if ((0 + 1) < r1) goto label_0x34e0c8;
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x34e0c4;
    goto label_0x34e100;

label_0x34e0fc: ;
    if (stack_chk_guard != v8) goto label_0x34e120;
    return 1;

label_0x34e120: ;

label_0x34e0c8: ;
label_0x34e0d4: ;
label_0x34e100: ;
    return (DYVal)DYVal();
}

// [0x34e124..0x34e334]
DYVal hook_or_fn_0x34e124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = DYMsg(*(arg0 + 0x40), @selector(automatic));
    r2 = DYMsg(r1, @selector(snapshot));
    r3 = DYMsg(*(arg0 + 0x40), @selector(visit));
    if (r3 != arg0[0x48]) goto label_0x34e2bc;
    r4 = DYMsg(*(arg0 + 0x40), @selector(canRun));
    if (!r4) goto label_0x34e2c4;
    r5 = DYMsg(*(arg0 + 0x40), @selector(room));
    r6 = DYMsg(r5, @selector(isEqual:), arg0[0x20]);
    if (!r6) goto label_0x34e2cc;
    r7 = DYMsg(*(arg0 + 0x40), @selector(account));
    r8 = DYMsg(r7, @selector(isEqual:), arg0[0x28]);
    if (!r8) goto label_0x34e2d4;
    r9 = hook_or_fn_0x190cc4(@"superLucky.notifyResult", v30, arg0[0x28], arg3);
    if (!r9) goto label_0x34e2d4;
    if (arg0[0x50] != 1) goto label_0x34e300;
    r10 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"activityID");
    r11 = DYMsg(r10, @selector(isEqual:), arg0[0x30]);
    if (!r11) goto label_0x34e308;
    r12 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"watchAdmitted");
    r13 = DYMsg(r12, @selector(boolValue));
    if (!r13) goto label_0x34e310;
    r14 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"watchTaskKey");
    r15 = DYMsg(arg0[0x38], @selector(objectForKeyedSubscript:), @"watchTaskKey");
    r16 = DYMsg(r14, @selector(isEqual:), r15);
    if (!r16) goto label_0x34e318;
    r17 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"watchRequiredSeconds");
    r18 = DYMsg(arg0[0x38], @selector(objectForKeyedSubscript:), @"watchRequiredSeconds");
    r19 = DYMsg(r17, @selector(isEqual:), r18);
    goto label_0x34e31c;

label_0x34e2bc: ;
    goto label_0x34e2ec;

label_0x34e2c4: ;
    goto label_0x34e2e8;

label_0x34e2cc: ;
    goto label_0x34e2e0;

label_0x34e2d4: ;
    return 0;

label_0x34e300: ;
    goto label_0x34e2d8;

label_0x34e308: ;
    goto label_0x34e32c;

label_0x34e310: ;
    goto label_0x34e328;

label_0x34e318: ;
    goto label_0x34e2d8;

label_0x34e2d8: ;
label_0x34e2e0: ;
label_0x34e2e8: ;
label_0x34e2ec: ;
label_0x34e31c: ;
label_0x34e328: ;
label_0x34e32c: ;
    return (DYVal)DYVal();
}

// [0x34e334..0x34e374]
DYVal hook_or_fn_0x34e334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0;
    if (d0 != 86400) goto label_0x34e364;
    return 0;

label_0x34e364: ;
    return (d1 == d0);
}

// [0x34e374..0x34e498] // Refs: NSProcessInfo
DYVal hook_or_fn_0x34e374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v30, v5;
    if (!*(arg0 + 0x38)) goto label_0x34e484;
    r1 = DYMsg(*(arg0 + 0x38), @selector(canRun));
    if (!r1) goto label_0x34e484;
    r2 = hook_or_fn_0x2dba94(r1, arg1, arg2, v30);
    if ((r2 & 1)) goto label_0x34e484;
    r3 = hook_or_fn_0x2dba18(arg0[0x20], arg1, arg2, v30);
    if ((r3 & 1)) goto label_0x34e484;
    r4 = DYMsg(*(arg0 + 0x38), @selector(room));
    r5 = DYMsg(arg0[0x20], @selector(isEqual:), r4);
    if (!(r5 & 1)) goto label_0x34e480;
    r6 = DYMsg(*(arg0 + 0x38), @selector(account));
    r7 = DYMsg(arg0[0x28], @selector(isEqual:), r6);
    if (!r7) goto label_0x34e484;
    r8 = DYMsg(*(arg0 + 0x38), @selector(automatic));
    r9 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r10 = DYMsg(r9, @selector(systemUptime));
    r11 = DYMsg(r8, @selector(acceptResponse:error:command:now:), arg1, arg2, arg0[0x30], v5);
    if (!r11) goto label_0x34e484;
    r12 = DYMsg(*(arg0 + 0x38), @selector(publishStatus));
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg2);
    goto label_0x34e484;
    return arg1;

label_0x34e480: ;
label_0x34e484: ;
    return (DYVal)DYVal();
}

// [0x34e498..0x34f838] // Keys: DY778.SuperLucky.Native | Refs: IESECXBridgeEvent, IESLiveDIManager, NSArray, NSDictionary
DYVal hook_or_fn_0x34e498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173;
    DYVal local_0x118, local_0x140, local_0x180, local_0x190, local_0x1a0, local_0x220, local_0x268, local_0x2e8, local_0x300, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v0, v1, v29, v3, v8, w1;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(isEqual:), @"comment");
    if (!r1) goto label_0x34ea94;
    r2 = DYMsg(arg0[0x38], @selector(objectForKeyedSubscript:), @"body");
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"content");
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r4 & 1)) goto label_0x34ed84;
    r5 = hook_or_fn_0x359f98(&local_0xc8, arg1, &local_0x118, arg3);
    r6 = DYMsg(r5, @selector(account));
    r7 = hook_or_fn_0x356d4c(r6, arg1, r6, arg3);
    if (!r7) goto label_0x34edb8;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r3, r8, r6, arg3);
    if (!(r9 & 1)) goto label_0x34edb8;
    r10 = DYMsg(r3, @selector(length));
    if (!r10) goto label_0x34edb8;
    r11 = DYMsg(r3, @selector(length));
    if (((r11 > 0x1f4) & 1)) goto label_0x34edbc;
    r12 = DYMsg(r5, @selector(account));
    r13 = hook_or_fn_0x358f98(r12, r8, r12, arg3);
    r14 = hook_or_fn_0x353e84(r13, r8, r12, arg3);
    r15 = DYCallSDK(NSProtocolFromString, @"IESLiveCommentService", r8, r12, arg3);
    if (!r15) goto label_0x34f2a0;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r17 = hook_or_fn_0x2f751c(r16, @"roomConfig", r12, arg3);
    if (r17) goto label_0x34e6d8;
    r18 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34e6d8: ;
    r19 = hook_or_fn_0x2f751c(@"containerContext");
    if (r19) goto label_0x34e714;
    r20 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34e714: ;
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2e8, 3);
    if (r19) goto label_0x34e738;

label_0x34e738: ;
    if (!(r17 == 0)) goto label_0x34e74c;
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x300, 16);
    if (!r22) goto label_0x34e7d8;

label_0x34e774: ;

label_0x34e778: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34e788;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x34e788: ;
    r24 = hook_or_fn_0x2f751c(v8[0], @"roomDI");
    if (!r24) goto label_0x34e7b8;
    r25 = DYMsg(r16, @selector(containsObject:), r24);
    if ((r25 & 1)) goto label_0x34e7b8;
    r26 = DYMsg(r16, @selector(addObject:), r24);
    if ((0 + 1) < r22) goto label_0x34e778;
    r27 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x300, 16);
    if (r27) goto label_0x34e774;
    r28 = hook_or_fn_0x2f751c(r21, @"attachingDIContext", (v29 - 0xb0), &local_0x300);
    if (!r28) goto label_0x34e8a4;
    r29 = hook_or_fn_0x35a04c(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), @"shared", "@", "");
    if (!r29) goto label_0x34e8a4;
    r30 = DYCallSDK(NSSelectorFromString, @"shared", @"shared", "@", "");
    r31 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r30, "@");
    r32 = hook_or_fn_0x35a04c(r31, @"aDIForContext:", "@", "@");
    if (!r32) goto label_0x34e8a0;
    r33 = DYCallSDK(NSSelectorFromString, @"aDIForContext:", @"aDIForContext:", "@", "@");
    r34 = DYMsg(r31, r33, r28);
    if (!r34) goto label_0x34e89c;
    r35 = DYMsg(r16, @selector(containsObject:), r34);
    if ((r35 & 1)) goto label_0x34e89c;
    r36 = DYMsg(r16, @selector(addObject:), r34);
    r37 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x268, 16);
    if (!r37) goto label_0x34ea8c;

label_0x34e8cc: ;

label_0x34e8d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34e8e4;
    r38 = DYCallSDK(objc_enumerationMutation, r16);

label_0x34e8e4: ;
    r39 = hook_or_fn_0x2f751c(v8[0], @"roomService");
    if (!r39) goto label_0x34e91c;
    goto label_0x34e938;

label_0x34e91c: ;
    r40 = hook_or_fn_0x2f751c(v8[0], @"getRoomService");
    r41 = hook_or_fn_0x2f7764(r40, @"getRoomService");
    r42 = DYMsg(r41, @selector(isEqual:), r41);
    if (!r42) goto label_0x34ea60;
    r43 = DYMsg(@[@"cacheObjectWithProtocol:", @"objectWithProtocol:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x1a0, 16);
    if (!r43) goto label_0x34ea60;

label_0x34e988: ;

label_0x34e98c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34e9a4;
    r44 = DYCallSDK(objc_enumerationMutation, @[@"cacheObjectWithProtocol:", @"objectWithProtocol:"]);

label_0x34e9a4: ;
    r45 = hook_or_fn_0x35a04c(v8[0], v8[0], "@", "@");
    if (!r45) goto label_0x34ea3c;
    r46 = DYCallSDK(NSSelectorFromString, v8[0], v8[0], "@", "@");
    r47 = DYMsg(v8[0], r46, r15);
    r48 = hook_or_fn_0x2f751c(r47, @"room", r15, "@");
    r49 = hook_or_fn_0x2f7764(r48, @"room", r15, "@");
    if (!r47) goto label_0x34ea2c;
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x34ea1c;
    r51 = DYMsg(r49, @selector(isEqual:), r15);
    if (!r51) goto label_0x34ea2c;
    goto label_0x34ea30;

label_0x34ea2c: ;
    if (!1) goto label_0x34f28c;
    if ((0 + 1) < r43) goto label_0x34e98c;
    r52 = DYMsg(@[@"cacheObjectWithProtocol:", @"objectWithProtocol:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x1a0, 16);
    if (r52) goto label_0x34e988;
    if ((0 + 1) < v0) goto label_0x34e8d4;
    r53 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x268, 16);
    if (r53) goto label_0x34e8cc;

label_0x34ea8c: ;
    goto label_0x34f290;

label_0x34ea94: ;
    r54 = DYMsg((0 + 1)[0x20], @selector(isEqual:), @"watchHandoff");
    if (!r54) goto label_0x34eca8;
    r55 = DYMsg(r54, @selector(objectForKeyedSubscript:), @"seed");
    r56 = DYMsg((*(0 + 1)), @selector(objectForKeyedSubscript:), @"body");
    r57 = hook_or_fn_0x191df0(&local_0xf0, @"body");
    r58 = DYMsg(r56, @selector(objectForKeyedSubscript:), @"task_id");
    r59 = hook_or_fn_0x356ffc(r58, @"task_id");
    r60 = DYMsg(r56, @selector(objectForKeyedSubscript:), @"task_activity_id");
    r61 = hook_or_fn_0x356ffc(r60, @"task_activity_id");
    r62 = DYMsg(r56, @selector(objectForKeyedSubscript:), @"watch");
    r63 = hook_or_fn_0x358858(r62, @"watch");
    r64 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"task_time");
    r65 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"report_cycle");
    r66 = hook_or_fn_0x356d4c(r65, (*DYVal(v8)), @"report_cycle");
    if (!r66) goto label_0x34ee58;
    r67 = DYMsg(r55, @selector(objectForKeyedSubscript:), @"roomID");
    r68 = DYMsg(r67, @selector(isEqual:), (*DYVal(v8)));
    if (!r68) goto label_0x34ef18;
    r69 = DYMsg(r55, @selector(objectForKeyedSubscript:), @"activityID");
    r70 = hook_or_fn_0x356ffc(r69, (*DYVal(v8)), @"activityID");
    if (!r70) goto label_0x34ef24;
    if (!r59) goto label_0x34ef24;
    if (!r61) goto label_0x34ef24;
    r71 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, r64, r71, @"activityID");
    if (!(r72 & 1)) goto label_0x34ef20;
    r73 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r74 = DYCallSDK(objc_opt_isKindOfClass, r65, r73, @"activityID");
    if (!(r74 & 1)) goto label_0x34ef20;
    r75 = DYMsg(r64, @selector(doubleValue));
    if (d0 <= 0.0) goto label_0x34ef20;
    r76 = DYMsg(r64, @selector(doubleValue));
    if (d0 > 86400) goto label_0x34ef20;
    r77 = DYMsg(r65, @selector(doubleValue));
    if (d0 <= 0.0) goto label_0x34ef20;
    r78 = DYMsg(r65, @selector(doubleValue));
    goto label_0x34ef24;

label_0x34eca8: ;
    r79 = DYMsg(r56[0x20], @selector(isEqual:), @"shopFans");
    if (!r79) goto label_0x34ee18;
    r80 = DYMsg(r56[0x38], @selector(objectForKeyedSubscript:), @"body");
    r81 = DYMsg(r80, @selector(objectForKeyedSubscript:), @"buttonLabel");
    r82 = DYMsg(objc_getClass("NSString"), @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, r81, r82, @"buttonLabel");
    if (!(r83 & 1)) goto label_0x34ee60;
    r84 = DYMsg(r81, @selector(length));
    if (r84 > 0x80) goto label_0x34ee60;
    r85 = DYMsg(r81, @selector(containsString:), @"加入购物粉丝团");
    if (!(r85 & 1)) goto label_0x34ee60;
    r86 = DYMsg(r56[0x38], @selector(objectForKeyedSubscript:), @"body");
    r87 = DYMsg(r86, @selector(mutableCopy));
    r88 = DYMsg(r87, @selector(removeObjectForKey:), @"buttonLabel");
    r89 = DYMsg(r81, @selector(containsString:), @"关注主播");
    if (!r89) goto label_0x34f1a0;
    r90 = DYMsg(r56[0x40], @selector(objectForKeyedSubscript:), @"owner");
    r91 = DYMsg(r90, @selector(length));
    goto label_0x34f1a4;

label_0x34ed84: ;
    r92 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x300);
    goto label_0x34edf0;

label_0x34edbc: ;
    r93 = hook_or_fn_0x356dbc(7, @"当前直播间或评论口令不可用");
    r94 = DYMsg(r93, @selector(finish:error:), 0, v3);

label_0x34edf0: ;
    goto label_0x34f178;

label_0x34ee18: ;
    r95 = DYMsg(r56[0x38], @selector(objectForKeyedSubscript:), @"seed");
    r96 = DYMsg(r56[0x20], @selector(isEqual:), @"startWatch");
    if (!(r96 & 1)) goto label_0x34eee0;
    goto label_0x34eee4;

label_0x34ee58: ;
    goto label_0x34ef30;

label_0x34ee60: ;
    r97 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x190, &local_0x180, 2);
    r98 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.SuperLucky.Native", 202, r97);
    return (DYVal(@selector(iconOnlyMode)))(&local_0xf0, 0, r98, 202);
    goto label_0x34f178;

label_0x34eee0: ;

label_0x34eee4: ;
    r99 = DYMsg(r56[0x38], @selector(objectForKeyedSubscript:), @"body");
    r100 = hook_or_fn_0x3591b0(r97, (*DYVal(v8)), r95, r56[0x20]);
    goto label_0x34f178;

label_0x34ef18: ;
    goto label_0x34ef2c;

label_0x34ef20: ;

label_0x34ef30: ;
    if (!0) goto label_0x34f09c;
    r101 = hook_or_fn_0x35a04c(DYCallSDK(NSClassFromString, @"IESECXBridgeEvent"), @"publishEventWithName:params:", "Bc", "@@");
    if (!r101) goto label_0x34f09c;
    r102 = DYMsg(r99, @selector(objectForKeyedSubscript:), @"remaining");
    r103 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r104 = DYCallSDK(objc_opt_isKindOfClass, r102, r103, @"remaining", "@@");
    r105 = DYMsg(r64, @selector(doubleValue));
    if (!(r104 & 1)) goto label_0x34efb0;
    r106 = DYMsg(r102, @selector(doubleValue));

label_0x34efb0: ;
    r107 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r108 = DYMsg(r95, @selector(objectForKeyedSubscript:), @"activityID");
    r109 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x300, &local_0x268, 5);
    r110 = DYCallSDK(NSSelectorFromString, @"publishEventWithName:params:", &local_0x300, &local_0x268);
    r111 = DYMsg(DYCallSDK(NSClassFromString, @"IESECXBridgeEvent"), r110, @"ecom.lottery.task.time");
    goto label_0x34f0a0;

label_0x34f09c: ;

label_0x34f0a0: ;
    if (!&local_0xf0) goto label_0x34f148;
    r112 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    r113 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a0, (v29 - 0xb0), 1);
    if (!(0 & 1)) goto label_0x34f0fc;
    goto label_0x34f128;

label_0x34f0fc: ;
    r114 = hook_or_fn_0x356dbc(7, @"官方观看任务计时接口未就绪");
    r115 = hook_or_fn_0x356e44(r114, 0);
    return (DYVal(&local_0xf0[0x10]))(&local_0xf0, r113, r115);
    if ((0 & 1)) goto label_0x34f140;
    if (stack_chk_guard != &local_0xf0[0x10]) goto label_0x34f71c;
    return arg1;

label_0x34f1a0: ;

label_0x34f1a4: ;
    r116 = DYMsg(r99[0x38], @selector(objectForKeyedSubscript:), @"seed");
    r117 = hook_or_fn_0x3591b0(0, r112, r116, @"execute_task");
    r118 = __Block_object_dispose(&local_0x300, 8, r116, @"execute_task");
    goto label_0x34eed8;
    goto label_0x34f2a4;

label_0x34f2a0: ;
    r119 = hook_or_fn_0x35a04c(0, @"sendComment:enterSource:requestSource:trackParams:completion:", "v", "@q@@@");
    if (!(r119 & 1)) goto label_0x34f498;
    r120 = hook_or_fn_0x2f751c(0, @"injector", "v", "@q@@@");
    r121 = hook_or_fn_0x2f751c(r120, @"store", "v", "@q@@@");
    if (r120) goto label_0x34f32c;
    r122 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34f32c: ;
    if (r121) goto label_0x34f34c;
    r123 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34f34c: ;
    r124 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x220, 3);
    if (r121) goto label_0x34f37c;

label_0x34f37c: ;
    if (r120) goto label_0x34f384;

label_0x34f384: ;
    r125 = DYMsg(r124, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x300, 16);
    if (!r125) goto label_0x34f460;

label_0x34f3a4: ;

label_0x34f3ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34f3bc;
    r126 = DYCallSDK(objc_enumerationMutation, r124);

label_0x34f3bc: ;
    r127 = DYMsg(@[@"commentForbidden", @"isBanned", @"isForbidden", @"disableComment", @"disableInputComment"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x268, 16);
    if (!r127) goto label_0x34f440;

label_0x34f3ec: ;

label_0x34f3f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34f400;
    r128 = DYCallSDK(objc_enumerationMutation, @[@"commentForbidden", @"isBanned", @"isForbidden", @"disableComment", @"disableInputComment"]);

label_0x34f400: ;
    r129 = hook_or_fn_0x2f751c(v8[0], v8[0]);
    r130 = DYMsg(r129, @selector(boolValue));
    if (r130) goto label_0x34f4bc;
    if ((0 + 1) < r127) goto label_0x34f3f0;
    r131 = DYMsg(@[@"commentForbidden", @"isBanned", @"isForbidden", @"disableComment", @"disableInputComment"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x268, 16);
    if (r131) goto label_0x34f3ec;

label_0x34f440: ;
    if ((0 + 1) < v0) goto label_0x34f3ac;
    r132 = DYMsg(r124, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x300, 16);
    if (r132) goto label_0x34f3a4;
    r133 = DYMsg(r59, @selector(viewIfLoaded));
    r134 = hook_or_fn_0x35a2dc(r133, &local_0x2e8, &local_0x1a0, &local_0x300);
    if (!(r134 & 1)) goto label_0x34f4e8;
    goto label_0x34f508;

label_0x34f498: ;
    r135 = hook_or_fn_0x356dbc(8, @"本场评论服务尚未就绪");
    r136 = DYMsg(r64, @selector(finish:error:), 0, r135);
    goto label_0x34f6fc;

label_0x34f4bc: ;
    r137 = hook_or_fn_0x356dbc(9, @"本场限制评论，已跳过口令");
    r138 = DYMsg(r64, @selector(finish:error:), 0, r137);
    goto label_0x34f6f4;

label_0x34f4e8: ;
    r139 = hook_or_fn_0x2f751c(0, @"isFirstResponder");
    r140 = DYMsg(r139, @selector(boolValue));

label_0x34f508: ;
    r141 = hook_or_fn_0x2f751c(r120, @"keyboardShown");
    r142 = DYMsg(r141, @selector(boolValue));
    r143 = hook_or_fn_0x2f751c(r120, @"commentContext");
    r144 = hook_or_fn_0x2f751c(r143, @"plainText");
    if (!(v8 & 1)) goto label_0x34f570;
    goto label_0x34f5d8;

label_0x34f570: ;
    if (!r144) goto label_0x34f5c0;
    r145 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r144 == r145) goto label_0x34f5c8;
    r146 = DYMsg(objc_getClass("NSString"), @selector(class));
    r147 = DYCallSDK(objc_opt_isKindOfClass, r144, r146);
    if (!(r147 & 1)) goto label_0x34f5d0;
    r148 = DYMsg(r144, @selector(length));
    if (!r148) goto label_0x34f5c8;
    r149 = DYMsg(r144, @selector(isEqual:), v8);
    goto label_0x34f5d4;

label_0x34f5c0: ;
    goto label_0x34f5d8;

label_0x34f5c8: ;
    goto label_0x34f5d4;

label_0x34f5d0: ;
    if ((r134 & 1)) goto label_0x34f5f4;
    if (!1) goto label_0x34f620;
    r150 = hook_or_fn_0x356dbc(10, @"正在编辑评论，已保留草稿");
    r151 = DYMsg(r64, @selector(finish:error:), 0, r150);
    goto label_0x34f6f0;

label_0x34f620: ;
    r152 = DYMsg(r64, @selector(setKeeper:), 0);
    r153 = DYMsg(r64, @selector(account));
    r154 = hook_or_fn_0x356d4c(r153, r153);
    if (!(r154 & 1)) goto label_0x34f6cc;
    r155 = DYMsg(r64, @selector(setStarted:), 1);
    r156 = DYCallSDK(NSSelectorFromString, @"sendComment:enterSource:requestSource:trackParams:completion:", 1);
    r157 = DYMsg(0, r156, v8);
    goto label_0x34f6e4;
    r158 = hook_or_fn_0x356dbc(2, @"直播间或账号已切换", v8, 42);
    r159 = DYMsg(r64, @selector(finish:error:), 0, r158);

label_0x34f704: ;

label_0x34f708: ;
    r160 = hook_or_fn_0x353f40(r93);
    if (!0) goto label_0x34ede4;
    r161 = DYCallSDK(objc_exception_rethrow, r160);

label_0x34f71c: ;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    if (v1) goto label_0x34f78c;
    goto label_0x34f834;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f764;
    if (!0) goto label_0x34f834;

label_0x34f764: ;
    r162 = DYCallSDK(objc_end_catch);
    goto label_0x34f834;
    if (!w1) goto label_0x34f830;
    r163 = DYCallSDK(objc_terminate, r162);
    goto label_0x34f7c8;
    r164 = __Block_object_dispose(&local_0x300, 8);
    goto label_0x34f834;
    if (!8) goto label_0x34f834;

label_0x34f78c: ;
    goto label_0x34f7d4;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    if (w1 != 1) goto label_0x34f834;
    r165 = DYCallSDK(objc_begin_catch, v0);
    r166 = DYCallSDK(objc_end_catch, r165);
    goto label_0x34f090;
    if (w1) goto label_0x34f7d4;
    goto label_0x34f834;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    goto label_0x34f7c8;

label_0x34f7c8: ;
    if (!v1) goto label_0x34f834;

label_0x34f7d4: ;
    if (w1 != 1) goto label_0x34f824;
    r167 = DYCallSDK(objc_begin_catch, v0);
    r168 = hook_or_fn_0x356dbc(8, @"评论接口暂不可用");
    r169 = DYMsg(r64, @selector(finish:error:), 0, r168);
    r170 = DYCallSDK(objc_end_catch, r167, @"评论接口暂不可用", 0, r168);
    goto label_0x34f704;
    if (!@"评论接口暂不可用") goto label_0x34f834;
    r171 = DYCallSDK(objc_end_catch, r170, @"评论接口暂不可用", 0, r168);
    r172 = DYCallSDK(objc_begin_catch, r170, @"评论接口暂不可用", 0, r168);
    goto label_0x34f708;

label_0x34f830: ;
    r173 = __Unwind_Resume(v0);

label_0x34e74c: ;
label_0x34e7b8: ;
label_0x34e7d8: ;
label_0x34e89c: ;
label_0x34e8a0: ;
label_0x34e8a4: ;
label_0x34e938: ;
label_0x34ea1c: ;
label_0x34ea30: ;
label_0x34ea3c: ;
label_0x34ea60: ;
label_0x34edb8: ;
label_0x34ede4: ;
label_0x34eed8: ;
label_0x34ef24: ;
label_0x34ef2c: ;
label_0x34f090: ;
label_0x34f128: ;
label_0x34f140: ;
label_0x34f148: ;
label_0x34f178: ;
label_0x34f28c: ;
label_0x34f290: ;
label_0x34f2a4: ;
label_0x34f460: ;
label_0x34f5d4: ;
label_0x34f5d8: ;
label_0x34f5f4: ;
label_0x34f6cc: ;
label_0x34f6e4: ;
label_0x34f6f0: ;
label_0x34f6f4: ;
label_0x34f6fc: ;
label_0x34f824: ;
label_0x34f834: ;
    return (DYVal)DYVal();
}

// [0x34f838..0x34f83c]
DYVal hook_or_fn_0x34f838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);
}

// [0x34f83c..0x34f8cc] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x34f83c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r3 = (arg0[0x20][0x10])(arg0[0x20], r2, arg2, &local_0x8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x34f8c8;
    return r1;

label_0x34f8c8: ;
    return (DYVal)DYVal();
}

// [0x34f8cc..0x34ff58] // Keys: DY778.SuperLucky.Native | Refs: NSDictionary, NSError, NSMutableArray, NSNumber
DYVal hook_or_fn_0x34f8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x50, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v30, v8, w1;
    double d0 = 0.0;
    if ((arg0[0x48][0x8][0x18] & 1)) goto label_0x34fe0c;
    *(arg0[0x48][0x8] + 0x18) = 1;
    r1 = hook_or_fn_0x191df0(arg2, arg1, arg2, v30);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), r1);
    if (!(r2 & 1)) goto label_0x34fd80;
    r3 = hook_or_fn_0x2f7764(r2, arg1, r1, v30);
    r4 = DYMsg(arg0[0x20], @selector(isEqual:), r3);
    if (!(r4 & 1)) goto label_0x34fd84;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"status_code");
    if (arg2) goto label_0x34fe00;
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"status_code", v30);
    if (!(r7 & 1)) goto label_0x34fe00;
    r8 = DYMsg(r5, @selector(doubleValue));
    if (d0 != 0.0) goto label_0x34fe00;
    if (arg0[0x50] != 1) goto label_0x34fe24;
    r9 = DYMsg(arg0[0x30], @selector(viewIfLoaded));
    r10 = DYMsg(arg0[0x38], @selector(objectForKeyedSubscript:), @"owner");
    r11 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r11) goto label_0x34fe34;
    r12 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r13 = DYMsg(r12, @selector(applicationState));
    if (r13) goto label_0x34fe30;
    r14 = DYMsg(r9, @selector(window));
    if (!r14) goto label_0x34fe2c;
    r15 = DYMsg(r10, @selector(length));
    if (!r15) goto label_0x34fe2c;
    r16 = DYMsg(r10, @selector(length));
    if (r16 > 64) goto label_0x34fe34;
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r9);
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r19 = DYMsg(r17, @selector(count));
    if (0 >= r19) goto label_0x34fea8;
    if (0 >= 0x708) goto label_0x34fea8;
    r20 = DYMsg(r17, @selector(objectAtIndex:), 0);
    r21 = hook_or_fn_0x35a704(r20, r6, 0, v30);
    if (!(r21 & 1)) goto label_0x34fd50;
    r22 = DYMsg(r20, @selector(subviews));
    r23 = DYMsg(r17, @selector(addObjectsFromArray:), ((r22 == 0) ? DYVal(NSArray0__struct ) : DYVal(r22)));
    r24 = DYCallSDK(object_getClass, r20, r6, ((r22 == 0) ? DYVal(NSArray0__struct ) : DYVal(r22)), v30);
    r25 = DYCallSDK(NSStringFromClass, r24, r6, ((r22 == 0) ? DYVal(NSArray0__struct ) : DYVal(r22)), v30);
    r26 = DYMsg(r25, @selector(containsString:), @"IESLiveRoomProfileFollowButton");
    if ((r26 & 1)) goto label_0x34faec;
    r27 = DYMsg(r25, @selector(containsString:), @"IESLiveECRoomProfileFollowButton");
    if (!(r27 & 1)) goto label_0x34fd64;

label_0x34faf0: ;
    r28 = hook_or_fn_0x35ae00(r20, @"viewModel");
    r29 = hook_or_fn_0x35ae00(r28, @"currentOwner");
    r30 = DYMsg(@[@"idStr", @"id_p", @"userID", @"id_str", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (!r30) goto label_0x34fc4c;

label_0x34fb4c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34fb68;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"idStr", @"id_p", @"userID", @"id_str", @"id"]);

label_0x34fb68: ;
    r32 = hook_or_fn_0x35ae00(r29, v8[0]);
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33);
    if (!(r34 & 1)) goto label_0x34fbb8;
    r35 = DYMsg(r32, @selector(length));
    goto label_0x34fc0c;

label_0x34fbb8: ;
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r32, r36);
    if (!(r37 & 1)) goto label_0x34fc0c;
    r38 = DYMsg(r32, @selector(stringValue));
    r39 = DYMsg(r38, @selector(length));
    if (r39 > 64) goto label_0x34fc08;
    r40 = DYMsg(r32, @selector(stringValue));
    r41 = DYMsg(r40, @selector(length));
    if (r41) goto label_0x34fc54;
    if ((0 + 1) < r30) goto label_0x34fb54;
    r42 = DYMsg(@[@"idStr", @"id_p", @"userID", @"id_str", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (r42) goto label_0x34fb4c;
    goto label_0x34fc54;

label_0x34fc4c: ;

label_0x34fc54: ;
    r43 = DYMsg(@"", @selector(isEqual:), r10);
    if (!(r43 & 1)) goto label_0x34fd44;
    r44 = hook_or_fn_0x35ae90(r28, @"isFollowed", @"B", NSArray0__struct);
    if (!r44) goto label_0x34fca4;
    r45 = DYCallSDK(NSSelectorFromString, @"isFollowed", @"isFollowed", @"B", NSArray0__struct);
    r46 = DYMsg(r28, r45, @"B");
    if (!(r46 & 1)) goto label_0x34fca4;
    goto label_0x34fd44;

label_0x34fca4: ;
    r47 = hook_or_fn_0x35ae00(r20, @"actionButton");
    r48 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48);
    if (!(r49 & 1)) goto label_0x34fd40;
    r50 = hook_or_fn_0x35a704(r47, r9);
    if (!r50) goto label_0x34fd40;
    r51 = DYMsg(r47, @selector(isEnabled));
    if (!r51) goto label_0x34fd40;
    r52 = hook_or_fn_0x35aaf0(r47, 64);
    if (!(r52 & 1)) goto label_0x34fd40;
    r53 = hook_or_fn_0x35a868(r47, 64);
    r54 = DYMsg(r53, @selector(isEqual:), @"关注");
    if ((r54 & 1)) goto label_0x34fd38;
    r55 = DYMsg(r53, @selector(isEqual:), @"关注主播");
    if (!(r55 & 1)) goto label_0x34fd3c;
    r56 = DYMsg(r18, @selector(addObject:), r47);
    goto label_0x34fa4c;

label_0x34fd64: ;
    r57 = DYMsg(r47, @selector(containsString:), @"IESLiveLifeRoomProfileFollowButton");
    if (r57) goto label_0x34faf0;
    goto label_0x34fd50;

label_0x34fd84: ;
    r58 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r59 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.SuperLucky.Native", 2, r58);
    return (DYVal(@selector(iconOnlyMode)))(arg0[0x40], 0, r59, 2);
    goto label_0x34fe0c;

label_0x34fe00: ;
    return (arg0[0x40][0x40][0x10])(arg0[0x40][0x40], arg1, arg2);
    if (stack_chk_guard != arg0[0x40][0x40][0x10]) goto label_0x34ff08;
    return arg1;

label_0x34fe24: ;
    goto label_0x34fe48;

label_0x34fe34: ;
    r60 = DYMsg(arg1, @selector(mutableCopy));
    r61 = DYMsg(r60, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"taskAcknowledged");
    r62 = DYMsg(r60, @selector(setObject:forKeyedSubscript:), ((0 == 2) ? @"dispatched" : ((0 == 1) ? DYVal(@"already" ) : DYVal(@"unavailable"))), @"followAction");
    return (arg0[0x40][0x40][0x10])(arg0[0x40][0x40], r60, 0, @"followAction");
    goto label_0x34fe08;
    r63 = DYMsg(r17, @selector(count));
    if (r63 > 0x707) goto label_0x34fec0;
    r64 = DYMsg(r18, @selector(count));
    if (r64 <= 1) goto label_0x34fed0;

label_0x34fec0: ;
    goto label_0x34fe38;
    r65 = DYMsg(r18, @selector(count));
    if (!r65) goto label_0x34fefc;
    r66 = DYMsg(r18, @selector(firstObject));
    r67 = DYMsg(r66, @selector(sendActionsForControlEvents:), 64);
    goto label_0x34fec4;

label_0x34fefc: ;
    goto label_0x34fec4;

label_0x34ff08: ;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;
    goto label_0x34ff40;

label_0x34ff40: ;
    if (w1 != 1) goto label_0x34ff54;
    r68 = DYCallSDK(objc_begin_catch);
    r69 = DYCallSDK(objc_end_catch, r68);
    goto label_0x34fe34;

label_0x34ff54: ;
    r70 = __Unwind_Resume();

label_0x34fa4c: ;
label_0x34faec: ;
label_0x34fb54: ;
label_0x34fc08: ;
label_0x34fc0c: ;
label_0x34fd38: ;
label_0x34fd3c: ;
label_0x34fd40: ;
label_0x34fd44: ;
label_0x34fd50: ;
label_0x34fd80: ;
label_0x34fe08: ;
label_0x34fe0c: ;
label_0x34fe2c: ;
label_0x34fe30: ;
label_0x34fe38: ;
label_0x34fe48: ;
label_0x34fea8: ;
label_0x34fec4: ;
label_0x34fed0: ;
    return (DYVal)DYVal();
}

// [0x34ff58..0x34ff78]
DYVal hook_or_fn_0x34ff58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x34ff78..0x34ffd0]
DYVal hook_or_fn_0x34ff78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x34ffc0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(actionTimer));
    if (r1 != arg1) goto label_0x34ffc0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setActionTimer:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return arg1;

label_0x34ffc0: ;
    return (DYVal)DYVal();
}

// [0x34ffd0..0x3501c0] // Refs: NSDictionary
DYVal hook_or_fn_0x34ffd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(*(arg0 + 0x30), @selector(room));
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), r1);
    if (!r2) goto label_0x35015c;
    r3 = DYMsg(*(arg0 + 0x30), @selector(account));
    r4 = DYMsg(arg0[0x28], @selector(isEqual:), r3);
    if (!r4) goto label_0x350158;
    r5 = hook_or_fn_0x191df0(r4, v30, r3, arg3);
    r6 = DYMsg(arg0[0x28], @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r6) goto label_0x350154;
    r7 = DYMsg(*(arg0 + 0x30), @selector(host));
    r8 = hook_or_fn_0x2f7764(r7, v30, ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), arg3);
    r9 = DYMsg(arg0[0x20], @selector(isEqual:), r8);
    if (!r9) goto label_0x350160;
    r10 = DYMsg(*(arg0 + 0x30), @selector(displayState));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"detail");
    if (r11) goto label_0x35011c;
    r12 = DYMsg(*(arg0 + 0x30), @selector(lastTexts));
    r13 = hook_or_fn_0x34e090(r12, @"团购福袋", @"detail", arg3);
    if (!r13) goto label_0x350120;
    r14 = DYMsg(r10, @selector(mutableCopy));
    r15 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), @"团购福袋", @"title");
    r16 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), @"已发现团购福袋，尚未取得可自动参与的活动数据；可从直播间原有福袋入口查看。", @"statusText");

label_0x35011c: ;

label_0x350120: ;
    r17 = DYMsg(*(arg0 + 0x30), @selector(roomTitle));
    goto label_0x35017c;

label_0x350160: ;

label_0x35017c: ;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    if (!0) goto label_0x3501a0;
    if (stack_chk_guard != stack_chk_guard) goto label_0x3501bc;
    return r18;

label_0x3501bc: ;

label_0x350154: ;
label_0x350158: ;
label_0x35015c: ;
label_0x3501a0: ;
    return (DYVal)DYVal();
}

// [0x3501c0..0x350220]
DYVal hook_or_fn_0x3501c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(panel));
    if (r1 != *(arg0 + 0x28)) goto label_0x35020c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setPanel:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);

label_0x35020c: ;
    return (DYVal)DYVal();
}

// [0x350220..0x350240]
DYVal hook_or_fn_0x350220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x3502a4..0x3502c8]
DYVal hook_or_fn_0x3502a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88edb8 = r1;
    return g_data_0x88edb8;
}

// [0x3502c8..0x350468] // Refs: IESLiveLotteryFragment, NSMethodSignature, NSThread
DYVal hook_or_fn_0x3502c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x35037c;
    if (g_data_0x88ee00) goto label_0x3503b0;
    r2 = DYCallSDK(NSSelectorFromString, @"setHybridLotteryPanel:", arg1, arg2, arg3);
    r3 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveLotteryFragment"), r2, arg2, arg3);
    if (!r3) goto label_0x35039c;
    r4 = DYCallSDK(method_getTypeEncoding, r3, r2, arg2, arg3);
    r5 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r4);
    r6 = DYMsg(r5, @selector(methodReturnType));
    if ((*DYVal(r6)) != 0x76) goto label_0x350390;
    r7 = DYMsg(r5, @selector(numberOfArguments));
    if (r7 != 3) goto label_0x350390;
    r8 = DYMsg(r5, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r8)) != 64) goto label_0x350390;
    r9 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveLotteryFragment"), r2, &hook_or_fn_0x356b14, 0x88ee00);
    goto label_0x350394;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3509e0, &hook_or_fn_0x356b14, 0x88ee00);

label_0x350390: ;
    goto label_0x3503a0;

label_0x35039c: ;

label_0x3503a0: ;
    r10 = hook_or_fn_0x19213c(@"超级福袋 / 团购官方页面绑定", 0);

label_0x3503b0: ;
    r11 = hook_or_fn_0x3504b8(@"viewDidAppear:", @[@"B"], &hook_or_fn_0x350468, 0x88edc8);
    r12 = hook_or_fn_0x3504b8(@"roomDidBecomeActive:", @[@"@"], &hook_or_fn_0x35063c, 0x88edd0);
    r13 = hook_or_fn_0x3504b8(@"roomWillResignActive:", @[@"@"], &hook_or_fn_0x350688, 0x88edd8);
    r14 = hook_or_fn_0x3504b8(@"onStartLeaveRoomAnimation", NSArray0__struct, &hook_or_fn_0x3506e4, 0x88ede0);
    if (g_data_0x88ede8 != -1) goto label_0x350448;
    return r14;

label_0x350448: ;
    return DYCallSDK(dispatch_once, 0x88ede8, __global_block_0x350738);

label_0x35037c: ;
label_0x350394: ;
    return (DYVal)DYVal();
}

// [0x350468..0x3504b8] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x350468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88edc8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(activate:), arg0);
    return r2;
}

// [0x3504b8..0x35063c] // Refs: IESLiveAudienceViewController, NSMethodSignature, NSString
DYVal hook_or_fn_0x3504b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal w1;
    if ((*DYVal(arg3))) goto label_0x350628;
    r1 = DYCallSDK(NSSelectorFromString, arg0, arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"IESLiveAudienceViewController")) goto label_0x3505f4;
    r2 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveAudienceViewController"), r1, arg2, arg3);
    if (!r2) goto label_0x3505f4;
    r3 = DYCallSDK(method_getTypeEncoding, r2, r1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r3);
    r5 = DYMsg(r4, @selector(methodReturnType));
    r6 = hook_or_fn_0x3508ec(r5, @"v", r3, arg3);
    if (!r6) goto label_0x3505a4;
    r7 = DYMsg(r4, @selector(numberOfArguments));
    r8 = DYMsg(arg1, @selector(count));
    if (r7 != (r8 + 2)) goto label_0x3505a4;
    r9 = DYMsg(arg1, @selector(count));
    if (0 >= r9) goto label_0x3505bc;
    r10 = DYMsg(r4, @selector(getArgumentTypeAtIndex:), (0 + 2));
    r11 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), ((0 + 2) - 2));
    r12 = hook_or_fn_0x3508ec(r10, r11, ((0 + 2) - 2), arg3);
    if ((r12 & 1)) goto label_0x350558;

label_0x3505b0: ;
    goto label_0x3505fc;
    r13 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveAudienceViewController"), r1, arg2, 0);
    goto label_0x3505b0;
    goto label_0x3505dc;

label_0x3505dc: ;
    if (w1 != 1) goto label_0x350638;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);

label_0x3505fc: ;
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"超级福袋 / %@.%@");
    r17 = hook_or_fn_0x19213c(r16, 0, @"超级福袋 / %@.%@");
    return arg0;

label_0x350638: ;
    r18 = __Unwind_Resume();

label_0x350558: ;
label_0x3505a4: ;
label_0x3505bc: ;
label_0x3505f4: ;
label_0x350628: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLCoordinator

@implementation DY778SLCoordinator

// [0x34a708..0x34a77c]
- (id)init {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLCoordinator")), @selector(init));
    if (!r1) goto label_0x34a770;
    r2 = DYMsg(objc_getClass("DY778SLAuto"), @selector(new));
    *(r1 + 0x58) = r2;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    *(r1 + 0x68) = r3;
    r4 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    *(r1 + 0x78) = r4;

label_0x34a770: ;
    return r1;
}

// [0x34a77c..0x34a7b8]
- (id)displayState {
    DYVal r1;
    DYVal v0;
    if (!self[0x60]) goto label_0x34a798;
    goto label_0x34a7ac;

label_0x34a798: ;
    r1 = DYMsg(v0[0x58], @selector(snapshot));

label_0x34a7ac: ;
    return r1;
}

// [0x34a7b8..0x34a848]
- (void)clearState {
    DYVal r1, r2, r3;
    DYVal v5;
    *(self + 0x60) = 0;
    r1 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r2 = DYMsg(r1, @selector(systemUptime));
    r3 = DYMsg(self[0x58], @selector(observeViewingAccount:room:watching:now:), 0, 0, 0, v5);
    *(self + 0x88) = (self[0x88] + 1);
    *(self + 0x70) = 0;
    *(self + 0x48) = /* weak */ 0;
    *(self + 0x50) = /* weak */ 0;
    *(self + 0x80) = 0;
    *(self + 0x90) = 0;
    DYMsg(self[0x78], @selector(removeAllObjects));
    return;
}

// [0x34a848..0x34a9d8]
- (void)activate:(id)activate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x34a9bc;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, activate, r2, activate);
    if (!(r3 & 1)) goto label_0x34a9bc;
    r4 = hook_or_fn_0x2f7764(activate, r2, activate);
    r5 = hook_or_fn_0x191df0(r4, r2, activate);
    r6 = DYMsg(r4, @selector(length));
    if (!r6) goto label_0x34a8c0;
    r7 = DYMsg(self[0x18], @selector(isEqual:), r4);
    if (!r7) goto label_0x34a8f0;
    r8 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r8) goto label_0x34a8d4;
    r9 = DYMsg(self[0x20], @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r9) goto label_0x34a8f0;
    if (!*(self + 16)) goto label_0x34a8e4;
    goto label_0x34a900;

label_0x34a8e4: ;
    r10 = DYMsg(self[0x18], @selector(length));
    if (!r10) goto label_0x34a900;

label_0x34a8f0: ;
    r11 = DYMsg(self, @selector(pauseAutomatic));
    r12 = DYMsg(self, @selector(clearState));

label_0x34a900: ;
    *(self + 16) = /* weak */ activate;
    r13 = DYMsg(r4, @selector(length));
    if (!r13) goto label_0x34a918;
    *(self + 0x18) = r4;
    r14 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r14) goto label_0x34a928;
    *(self + 0x20) = ((r5 == 0) ? DYVal(@"" ) : DYVal(r5));

label_0x34a928: ;
    *(self + 0x8) = 1;
    r15 = DYMsg(self, @selector(tick));
    if (self[0x28]) goto label_0x34a9b4;
    *&local_0x28 = /* weak */ self;
    r16 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    *(self + 0x28) = r16;
    r17 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r18 = DYMsg(r17, @selector(addTimer:forMode:), self[0x28], DYVal(NSRunLoopCommonModes));
    return;
    goto label_0x34a9cc;
    r19 = __Unwind_Resume(activate, &local_0x28, self[0x28], DYVal(NSRunLoopCommonModes));

label_0x34a8c0: ;
label_0x34a8d4: ;
label_0x34a918: ;
label_0x34a9b4: ;
label_0x34a9bc: ;
label_0x34a9cc: ;
    return;
}

// [0x34a9d8..0x34aa3c]
- (void)resign:(id)resign {
    DYVal r1, r2, r3, r4, r5;
    if (*(self + 16) != resign) goto label_0x34aa30;
    r1 = hook_or_fn_0x2e33e0(resign, resign);
    if (!r1) goto label_0x34aa10;
    r2 = hook_or_fn_0x2e3568(resign, resign);
    if (!r2) goto label_0x34aa24;

label_0x34aa10: ;
    r3 = DYMsg(self, @selector(pauseAutomatic));
    *(self + 0x8) = 0;
    r4 = DYMsg(self[0x38], @selector(setHidden:), 1);
    r5 = DYMsg(*(self + 0x40), @selector(refresh));

label_0x34aa30: ;
    return;

label_0x34aa24: ;
    return;
}

// [0x34aa3c..0x34aab4]
- (void)leave:(id)leave {
    DYVal r1, r2, r3, r4, r5;
    if (*(self + 16) == leave) goto label_0x34aa6c;
    return;

label_0x34aa6c: ;
    r1 = DYMsg(self, @selector(pauseAutomatic));
    r2 = DYMsg(self, @selector(clearState));
    *(self + 0x8) = 0;
    *(self + 16) = /* weak */ 0;
    *(self + 0x18) = 0;
    r3 = DYMsg(self[0x38], @selector(setHidden:), 1);
    r4 = DYMsg(self[0x28], @selector(invalidate));
    *(self + 0x28) = 0;
    r5 = DYMsg(*(self + 0x40), @selector(refresh));
    return;
}

// [0x34aab4..0x34aae4]
- (BOOL)canRun {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"superLucky.enabled");
    if (!r1) goto label_0x34aadc;
    return DYMsg(self, @selector(isViewing));

label_0x34aadc: ;
    return v0;
}

// [0x34aae4..0x34ac7c]
- (BOOL)isViewing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(*(self + 16), @selector(viewIfLoaded));
    r2 = hook_or_fn_0x34d9ec(r1, v30);
    if (!(r2 & 1)) goto label_0x34ab24;
    goto label_0x34ab88;
    r3 = DYMsg(*(self + 0x40), @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x34ab78;
    r5 = hook_or_fn_0x2e337c(*(self + 0x40), *(self + 16));
    goto label_0x34ab7c;

label_0x34ab78: ;
    if (self[0x8] != 1) goto label_0x34abdc;
    r6 = DYMsg(self[0x18], @selector(length));
    if (!r6) goto label_0x34abdc;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(applicationState));
    if ((r8 == 0) != 1) goto label_0x34abe4;
    r9 = DYMsg(*(self + 16), @selector(isBeingDismissed));
    if (!(r9 & 1)) goto label_0x34abec;
    goto label_0x34ac68;

label_0x34abdc: ;
    goto label_0x34ac70;

label_0x34abe4: ;
    goto label_0x34ac6c;
    r10 = DYMsg(*(0 + 16), @selector(isMovingFromParentViewController));
    if ((r10 & 1)) goto label_0x34ac08;
    r11 = hook_or_fn_0x2dad14(DYVal(0)[0x18]);
    if (!(r11 & 1)) goto label_0x34ac10;

label_0x34ac08: ;
    goto label_0x34ac64;

label_0x34ac10: ;
    r12 = hook_or_fn_0x2f7764(*(0 + 16));
    r13 = DYMsg(DYVal(0)[0x18], @selector(isEqual:), r12);
    if (!r13) goto label_0x34ac58;
    r14 = hook_or_fn_0x191df0(r13, r12);
    r15 = DYMsg(DYVal(0)[0x20], @selector(isEqual:), ((r14 == 0) ? DYVal(@"" ) : DYVal(r14)));
    goto label_0x34ac5c;

label_0x34ac58: ;

label_0x34ac70: ;
    return 0;

label_0x34ab24: ;
label_0x34ab7c: ;
label_0x34ab88: ;
label_0x34abec: ;
label_0x34ac5c: ;
label_0x34ac64: ;
label_0x34ac68: ;
label_0x34ac6c: ;
    return (BOOL)DYVal();
}

// [0x34ac7c..0x34ae9c]
- (void)open {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x38, local_0x70, local_0x8;
    DYVal v0, v29, v30;
    r1 = hook_or_fn_0x19161c(self, v30);
    if (r1) goto label_0x34acb0;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!*(self + 16)) goto label_0x34ae44;
    if (!r2) goto label_0x34ae44;
    r3 = DYMsg(objc_getClass("DY778SLCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(panel));
    r5 = DYMsg(r4, @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (r6) goto label_0x34ae40;
    r7 = DYMsg(objc_getClass("DY778SLPanel"), @selector(new));
    r8 = DYMsg(r3, @selector(setPanel:), r7);
    *(v29 - 0x68) = /* weak */ r7;
    r9 = DYMsg(r3, @selector(room));
    r10 = DYMsg(r9, @selector(copy));
    r11 = DYMsg(r3, @selector(account));
    r12 = DYMsg(r11, @selector(copy));
    *&local_0x70 = /* weak */ r3;
    r13 = DYMsg(r7, @selector(setSnapshotProvider:), &local_0x38);
    r14 = DYMsg(r7, @selector(setDismissed:), &local_0x8);
    r15 = DYMsg(r7, @selector(setModalPresentationStyle:), 5);
    r16 = DYMsg(r7, @selector(setModalTransitionStyle:), 2);
    r17 = DYMsg(r3, @selector(host));
    r18 = hook_or_fn_0x2e3308(r7, r17, 2);
    r19 = DYMsg(*(self + 16), @selector(presentViewController:animated:completion:), r7, 1, 0);
    r20 = DYMsg(r3, @selector(tick));
    if (r1) goto label_0x34ae50;

label_0x34ae50: ;
    return;
    goto label_0x34ae80;
    goto label_0x34ae8c;
    goto label_0x34ae78;

label_0x34ae78: ;
    goto label_0x34ae94;

label_0x34ae80: ;
    r21 = __Unwind_Resume(v0);

label_0x34acb0: ;
label_0x34ae40: ;
label_0x34ae44: ;
label_0x34ae8c: ;
label_0x34ae94: ;
    return;
}

// [0x34ae9c..0x34af20]
- (void)pauseAutomatic {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v21, v22, v5, v6;
    r1 = DYMsg(self[0x30], @selector(invalidate));
    *(self + 0x30) = 0;
    r2 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r3 = DYMsg(r2, @selector(systemUptime));
    r4 = DYMsg(self[0x58], @selector(observeViewingAccount:room:watching:now:), v21, v22, 0, v5);
    r5 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r6 = DYMsg(r5, @selector(systemUptime));
    r7 = DYMsg(self[0x58], @selector(synchronizeAccount:room:seed:active:now:), v21, self, 0, 0, v6);
    return;
}

// [0x34af20..0x34b044]
- (void)scheduleAutomatic {
    DYVal r1, r2, r3, r4, r5, r7, r8, r9, r10, r11, r12, tmp6;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30, v4, v8, v9;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self[0x30], @selector(invalidate));
    *(self + 0x30) = 0;
    r2 = DYMsg(self[0x58], @selector(nextWakeTime));
    r3 = DYMsg(self, @selector(canRun));
    if (!r3) goto label_0x34b02c;
    r4 = hook_or_fn_0x2dba94(r3, v30);
    if ((r4 & 1)) goto label_0x34b02c;
    r5 = hook_or_fn_0x2dba18(self[0x18], v30);
    if ((r5 & 1)) goto label_0x34b02c;
    tmp6 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((v8 <= 0x7ff0000000000000) ? tmp6 : (0 + 1)) & 1)) goto label_0x34b02c;
    r7 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r8 = DYMsg(r7, @selector(systemUptime));
    if ((d8 - d0) >= 1) goto label_0x34b02c;
    *&local_0x28 = /* weak */ self;
    r9 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    *(self + 0x30) = r9;
    r10 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r11 = DYMsg(r10, @selector(addTimer:forMode:), self[0x30], DYVal(NSRunLoopCommonModes));

label_0x34b02c: ;
    return;
    goto label_0x34b038;
    r12 = __Unwind_Resume(v0);

label_0x34b038: ;
    return;
}

// [0x34b044..0x34bcfc]
- (void)runAutomatic {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x300, local_0x380, local_0x400, local_0x480, local_0x4a0;
    DYVal local_0x70, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v3, v30, v4, v5, v6, v8, w1;
    if (!*(self + 16)) goto label_0x34b088;
    r1 = DYMsg(self, @selector(canRun));
    if (!r1) goto label_0x34b088;
    r2 = hook_or_fn_0x2dba94(r1, v30);
    if (!(r2 & 1)) goto label_0x34b168;

label_0x34b088: ;
    r3 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r4 = DYMsg(r3, @selector(systemUptime));
    if (!*(self + 16)) goto label_0x34b970;
    if (!0) goto label_0x34b970;
    r5 = hook_or_fn_0x356f18(*(self + 16), self[0x18]);
    if (!r5) goto label_0x34b934;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r7 = hook_or_fn_0x358b14(r6, *(self + 0x48), *(self + 16), self[0x18]);
    r8 = hook_or_fn_0x358c20(*(self + 16), self[0x18], *(self + 16), self[0x18]);
    r9 = hook_or_fn_0x3570cc(r8, @"shortTouchAreaConfig", *(self + 16), self[0x18]);
    r10 = hook_or_fn_0x3570cc(r9, @"elements", *(self + 16), self[0x18]);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, *(self + 16), self[0x18]);
    if (!(r12 & 1)) goto label_0x34b180;
    goto label_0x34b19c;

label_0x34b168: ;
    r13 = hook_or_fn_0x2dba18(self[0x18]);
    goto label_0x34b08c;

label_0x34b180: ;
    r14 = hook_or_fn_0x3570cc(r10, @"_dictionary");
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x34b248;
    r17 = DYMsg(r14, @selector(count));
    if (r17 > 0x80) goto label_0x34b248;
    r18 = DYMsg(r14, @selector(allValues));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0x100), 16);
    if (!r19) goto label_0x34b240;

label_0x34b1f0: ;

label_0x34b1f4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x34b204;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x34b204: ;
    r21 = hook_or_fn_0x358890(v8[0]);
    r22 = hook_or_fn_0x358e68(r6, r21, self[0x18]);
    if ((0 + 1) < r19) goto label_0x34b1f4;
    r23 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0x100), 16);
    if (r23) goto label_0x34b1f0;

label_0x34b248: ;
    r24 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r25 = hook_or_fn_0x3570cc(*(self + 16), @"componentLoader");
    r26 = hook_or_fn_0x3570cc(r25, @"realLoader");
    if (r26) goto label_0x34b2a0;
    r27 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34b2a0: ;
    r28 = hook_or_fn_0x3570cc(*(self + 16), @"componentLoader");
    if (r28) goto label_0x34b2dc;
    r29 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34b2dc: ;
    r30 = hook_or_fn_0x3570cc(*(self + 16), @"componentProcess");
    r31 = hook_or_fn_0x3570cc(r30, @"componentLoader");
    if (r31) goto label_0x34b328;
    r32 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34b328: ;
    r33 = hook_or_fn_0x3570cc(*(self + 16), @"componentProcess");
    r34 = hook_or_fn_0x3570cc(r33, @"componentLoader");
    r35 = hook_or_fn_0x3570cc(r34, @"realLoader");
    if (r35) goto label_0x34b388;
    r36 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x34b388: ;
    r37 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x480, 4);
    if (r35) goto label_0x34b3b4;

label_0x34b3b4: ;
    if (!(r31 == 0)) goto label_0x34b3d0;

label_0x34b3d0: ;
    if (!(r28 == 0)) goto label_0x34b3e8;

label_0x34b3e8: ;
    if (!(r26 == 0)) goto label_0x34b3fc;
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x4a0, 16);
    if (!r38) goto label_0x34b4e4;

label_0x34b428: ;

label_0x34b430: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34b440;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x34b440: ;
    r40 = DYMsg(@[@"components", @"componentMaps"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x400, 16);
    if (!r40) goto label_0x34b4c0;

label_0x34b464: ;

label_0x34b468: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34b478;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"components", @"componentMaps"]);

label_0x34b478: ;
    r42 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    if (!r42) goto label_0x34b4a0;
    r43 = DYMsg(r24, @selector(addObject:), r42);
    if ((0 + 1) < r40) goto label_0x34b468;
    r44 = DYMsg(@[@"components", @"componentMaps"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x400, 16);
    if (r44) goto label_0x34b464;

label_0x34b4c0: ;
    if ((0 + 1) < r38) goto label_0x34b430;
    r45 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x4a0, 16);
    if (r45) goto label_0x34b428;
    r46 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r47 = DYMsg(r24, @selector(count));
    if (!r47) goto label_0x34b888;
    if (!512) goto label_0x34b888;
    r48 = DYMsg(r24, @selector(lastObject));
    r49 = DYMsg(r24, @selector(removeLastObject));
    r50 = DYMsg(r46, @selector(containsObject:), r48);
    if (!(r50 & 1)) goto label_0x34b564;
    goto label_0x34b514;

label_0x34b564: ;
    r51 = DYMsg(r46, @selector(addObject:), r48);
    r52 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r48, r52, r48);
    if (!(r53 & 1)) goto label_0x34b5c4;
    r54 = DYMsg(r48, @selector(count));
    if (r54 > 0x80) goto label_0x34b550;
    r55 = DYMsg(r24, @selector(count));
    r56 = DYMsg(r48, @selector(count));
    if ((r56 + r55) > 0x200) goto label_0x34b550;
    r57 = DYMsg(r48, @selector(allValues));
    r58 = DYMsg(r24, @selector(addObjectsFromArray:), r57);
    goto label_0x34b880;
    r59 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r48, r59, r57);
    if (!(r60 & 1)) goto label_0x34b60c;
    r61 = DYMsg(r48, @selector(count));
    if (r61 > 0x80) goto label_0x34b550;
    r62 = DYMsg(r24, @selector(count));
    r63 = DYMsg(r48, @selector(count));
    if ((r63 + r62) > 0x200) goto label_0x34b550;
    r64 = DYMsg(r24, @selector(addObjectsFromArray:), r48);
    goto label_0x34b550;

label_0x34b60c: ;
    r65 = DYCallSDK(object_getClass, r48);
    r66 = DYCallSDK(NSStringFromClass, r65);
    r67 = DYMsg(r66, @selector(containsString:), @"ConfigurableShortTouchFragment");
    if (!r67) goto label_0x34b550;
    r68 = hook_or_fn_0x3570cc(r48, @"store", @"ConfigurableShortTouchFragment");
    r69 = hook_or_fn_0x2f7764(r68, @"store", @"ConfigurableShortTouchFragment");
    r70 = DYMsg(r69, @selector(isEqual:), self[0x18]);
    if (!(r70 & 1)) goto label_0x34b87c;
    r71 = DYMsg(@[@"views", @"lazyViews"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x380, 16);
    if (!r71) goto label_0x34b7bc;

label_0x34b69c: ;

label_0x34b6a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34b6b8;
    r72 = DYCallSDK(objc_enumerationMutation, @[@"views", @"lazyViews"]);

label_0x34b6b8: ;
    r73 = hook_or_fn_0x3570cc(r48, v8[0]);
    r74 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, r73, r74);
    if (!(r75 & 1)) goto label_0x34b788;
    r76 = DYMsg(r73, @selector(count));
    if (r76 > 0x80) goto label_0x34b788;
    r77 = DYMsg(r73, @selector(allValues));
    r78 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x300, 16);
    if (!r78) goto label_0x34b784;

label_0x34b724: ;

label_0x34b728: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x34b738;
    r79 = DYCallSDK(objc_enumerationMutation, r77);

label_0x34b738: ;
    r80 = hook_or_fn_0x358b14(r6, v8[0], *(self + 16), self[0x18]);
    r81 = hook_or_fn_0x3570cc(v8[0], @"view", *(self + 16), self[0x18]);
    r82 = hook_or_fn_0x358b14(r6, r81, *(self + 16), self[0x18]);
    if ((0 + 1) < r78) goto label_0x34b728;
    r83 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x300, 16);
    if (r83) goto label_0x34b724;
    if ((0 + 1) < r71) goto label_0x34b6a0;
    r84 = DYMsg(@[@"views", @"lazyViews"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x380, 16);
    if (r84) goto label_0x34b69c;

label_0x34b7bc: ;
    r85 = hook_or_fn_0x3570cc(r48, @"items");
    r86 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r85, r86);
    if (!(r87 & 1)) goto label_0x34b878;
    r88 = DYMsg(r85, @selector(count));
    if (r88 > 0x80) goto label_0x34b878;
    r89 = DYMsg(r85, @selector(allValues));
    r90 = DYMsg(r89, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (!r90) goto label_0x34b874;

label_0x34b824: ;

label_0x34b828: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x34b838;
    r91 = DYCallSDK(objc_enumerationMutation, r89);

label_0x34b838: ;
    r92 = hook_or_fn_0x358890(v8[0]);
    r93 = hook_or_fn_0x358e68(r6, r92, self[0x18]);
    if ((0 + 1) < r90) goto label_0x34b828;
    r94 = DYMsg(r89, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (r94) goto label_0x34b824;

label_0x34b87c: ;
    goto label_0x34b550;
    r95 = DYMsg(r6, @selector(copy));
    goto label_0x34b938;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    goto label_0x34b924;
    if (w1 != 1) goto label_0x34bcf8;
    r96 = DYCallSDK(objc_begin_catch, r6);
    r97 = DYCallSDK(objc_end_catch, r96);
    r98 = DYMsg(self[0x58], @selector(seedFromCandidates:account:room:now:), NSArray0__struct, v3, v4, v5);

label_0x34b970: ;
    r99 = hook_or_fn_0x191ba4(@"superLucky.delay");
    r100 = DYMsg(self[0x58], @selector(setOperationDelay:), v2);
    r101 = hook_or_fn_0x191bfc(@"superLucky.timing");
    r102 = hook_or_fn_0x191ba4(@"superLucky.remainingSeconds");
    r103 = hook_or_fn_0x191ba4(@"superLucky.entrySeconds");
    r104 = DYMsg(r101, @selector(isEqual:), @"remaining");
    if (!r104) goto label_0x34b9ec;
    r105 = hook_or_fn_0x34e334(r104, @"remaining");
    goto label_0x34ba1c;

label_0x34b9ec: ;
    r106 = DYMsg(r101, @selector(isEqual:), @"entry");
    if (!r106) goto label_0x34ba14;
    r107 = hook_or_fn_0x34e334(r106, @"entry");
    goto label_0x34ba1c;

label_0x34ba14: ;
    r108 = DYMsg(self[0x58], @selector(setTiming:), 0);
    r109 = DYMsg(self[0x58], @selector(synchronizeAccount:room:seed:active:now:), 0, v3, r98, self, v6);
    r110 = DYMsg(self[0x58], @selector(nextCommandAtTime:), 0);
    r111 = DYMsg(self[0x58], @selector(timing));
    r112 = DYMsg(self[0x58], @selector(watchedAtTime:), 0);
    r113 = hook_or_fn_0x353f5c(*(self + 16), self[0x18], self, (v8 == 0));
    *(self + 0x60) = r113;
    if (!r98) goto label_0x34bad4;
    *(self + 0x60) = 0;

label_0x34bad4: ;
    r114 = DYMsg(self, @selector(scheduleAutomatic));
    r115 = DYMsg(self, @selector(publishStatus));
    if (!*(self + 16)) goto label_0x34bcc0;
    if (!r110) goto label_0x34bcc0;
    if (*(self + 16) == *(self + 16)) goto label_0x34bb08;
    goto label_0x34bcc0;

label_0x34bb08: ;
    r116 = DYMsg(self, @selector(canRun));
    if (!r116) goto label_0x34bcc0;
    r117 = DYMsg(r110, @selector(objectForKeyedSubscript:), @"roomID");
    r118 = DYMsg(r110, @selector(objectForKeyedSubscript:), @"accountID");
    r119 = DYMsg(r110, @selector(objectForKeyedSubscript:), @"operation");
    r120 = DYMsg(r117, @selector(isEqual:), self[0x18]);
    if (!r120) goto label_0x34bcb4;
    r121 = DYMsg(r118, @selector(isEqual:), self[0x20]);
    if (!r121) goto label_0x34bcb4;
    r122 = hook_or_fn_0x358f98(*(self + 16), r117, r118);
    *(v29 - 0x100) = /* weak */ self;
    (DYVal(&local_0x70[0x10]))(&local_0x70, &local_0xc0, r118);
    return;
    if (stack_chk_guard != &local_0x70[0x10]) goto label_0x34bce0;
    return;

label_0x34bce0: ;
    goto label_0x34bcf8;
    r123 = __Unwind_Resume((v29 - 0x100));

label_0x34b08c: ;
label_0x34b19c: ;
label_0x34b240: ;
label_0x34b3fc: ;
label_0x34b4a0: ;
label_0x34b4e4: ;
label_0x34b514: ;
label_0x34b550: ;
label_0x34b5c4: ;
label_0x34b784: ;
label_0x34b788: ;
label_0x34b874: ;
label_0x34b878: ;
label_0x34b880: ;
label_0x34b888: ;
label_0x34b924: ;
label_0x34b934: ;
label_0x34b938: ;
label_0x34ba1c: ;
label_0x34bcb4: ;
label_0x34bcc0: ;
label_0x34bcf8: ;
    return;
}

// [0x34bcfc..0x34c880]
- (void)publishStatus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal tmp53;
    DYVal local_0x110, local_0x130, local_0x150, local_0xe8;
    DYVal stack_chk_guard, v2, v29, v4, v8, v9;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(canRun));
    if (!r1) goto label_0x34c840;
    r2 = DYMsg(self[0x80], @selector(length));
    if (r2) goto label_0x34be64;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!*(self + 16)) goto label_0x34be38;
    if (!r3) goto label_0x34be38;
    r4 = hook_or_fn_0x3570cc(*(self + 16), @"roomModel");
    if (r4) goto label_0x34bd8c;
    r5 = hook_or_fn_0x3570cc(*(self + 16), @"roomGuarder");
    r6 = hook_or_fn_0x3570cc(r5, @"room");

label_0x34bd8c: ;
    r7 = hook_or_fn_0x3570cc(r6, @"title");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x34bdc4;
    r10 = DYMsg(r7, @selector(length));
    if (r10) goto label_0x34be00;

label_0x34bdc4: ;
    r11 = hook_or_fn_0x3570cc(r6, @"owner");
    r12 = hook_or_fn_0x3570cc(r11, @"nickname");

label_0x34be00: ;
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x34be28;
    r15 = DYMsg(r12, @selector(length));
    if (!r15) goto label_0x34be28;
    r16 = DYMsg(r12, @selector(length));
    goto label_0x34be2c;

label_0x34be28: ;
    *(self + 0x80) = ((0 == 0) ? DYVal(@"当前直播间" ) : DYVal(0));

label_0x34be64: ;
    r17 = DYMsg(self, @selector(displayState));
    r18 = hook_or_fn_0x362dcc(r17);
    r19 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r20 = DYMsg(r19, @selector(timeIntervalSince1970));
    r21 = DYMsg(r18, @selector(observe:roomTitle:time:), r17, self[0x80], v4);
    r22 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"activityID");
    r23 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"status");
    r24 = DYMsg(r23, @selector(isEqual:), @"joined");
    if (!r24) goto label_0x34bf20;
    r25 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"hasParticipated");
    r26 = DYMsg(r25, @selector(boolValue));
    goto label_0x34bf24;

label_0x34bf20: ;

label_0x34bf24: ;
    r27 = DYMsg(self[0x18], @selector(copy));
    if (!0) goto label_0x34c450;
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x34c450;
    r29 = hook_or_fn_0x190cc4(@"superLucky.drawReminder");
    if (!r29) goto label_0x34c450;
    r30 = hook_or_fn_0x360394(r17);
    r31 = DYMsg(r30, @selector(objectForKeyedSubscript:), @"title");
    r32 = hook_or_fn_0x358c20(*(self + 16), r27, @"title");
    r33 = hook_or_fn_0x2f751c(r32, @"owner", @"title");
    r34 = DYMsg(@[@"idStr", @"id_p", @"userID", @"uid"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x150, 16);
    if (!r34) goto label_0x34c0d0;

label_0x34c030: ;

label_0x34c034: ;
    if ((*DYVal(v8)) == g_data_0x222da4) goto label_0x34c044;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"idStr", @"id_p", @"userID", @"uid"]);

label_0x34c044: ;
    r36 = hook_or_fn_0x190d78(r33, v8[0]);
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x34c08c;
    r39 = DYMsg(r36, @selector(stringValue));

label_0x34c08c: ;
    r40 = DYMsg(objc_getClass("NSString"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x34c0a8;
    r42 = DYMsg(r39, @selector(length));
    if (r42) goto label_0x34c0d0;
    if ((0 + 1) < r34) goto label_0x34c034;
    r43 = DYMsg(@[@"idStr", @"id_p", @"userID", @"uid"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xb0), &local_0x150, 16);
    if (r43) goto label_0x34c030;

label_0x34c0d0: ;
    r44 = (@"ownerID")(&local_0xe8, @[@"nickname", @"name"]);
    r45 = ((*&local_0xe8))(&local_0xe8, @[@"uniqueID", @"uniqueId", @"unique_id", @"displayID", @"displayId", @"shortID"]);
    r46 = hook_or_fn_0x190d78(r33, @"avatarMedium");
    if (r46) goto label_0x34c198;
    r47 = hook_or_fn_0x190d78(r33, @"avatarThumb");

label_0x34c198: ;
    r48 = hook_or_fn_0x213450(v8);
    r49 = DYMsg(r48, @selector(firstObject));
    r50 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x130, &local_0x110, 4);
    if (!(r46 == 0)) goto label_0x34c20c;
    r51 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"remainingSeconds");
    r52 = DYMsg(r51, @selector(doubleValue));
    tmp53 = ((r48 != 0x7ff0000000000000) ? ((@"" != 0) ? ((@"" >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((r48 <= 0x7ff0000000000000) ? tmp53 : (0 + 1)) & 1)) goto label_0x34c414;
    if (d8 > 86400) goto label_0x34c414;
    r54 = DYMsg(@"superLucky", @selector(length));
    if (!r54) goto label_0x34c414;
    r55 = DYMsg(self[0x20], @selector(length));
    if (!r55) goto label_0x34c414;
    r56 = DYMsg(r27, @selector(length));
    if (!r56) goto label_0x34c414;
    r57 = DYMsg(r22, @selector(length));
    if (!r57) goto label_0x34c414;
    r58 = DYMsg(((r50 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r50)), @selector(mutableCopy));
    r59 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r60 = DYMsg(r59, @selector(timeIntervalSince1970));
    r61 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 86400));
    r62 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x150, (v29 - 0xb0), 7);
    r63 = DYMsg(r58, @selector(addEntriesFromDictionary:), r62);
    r64 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xe8, r62, (v29 - 0xb0));
    r65 = DYMsg(@[@"watching", @"verifyingWatch"], @selector(containsObject:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    if (!r65) goto label_0x34c4b0;
    r66 = DYMsg(((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)), @selector(objectForKeyedSubscript:), @"watchAdmitted");
    r67 = DYMsg(r66, @selector(boolValue));
    if (!r67) goto label_0x34c4b8;
    r68 = DYMsg(((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)), @selector(objectForKeyedSubscript:), @"watchRequiredSeconds");
    r69 = DYMsg(r68, @selector(doubleValue));
    goto label_0x34c4bc;

label_0x34c4b0: ;
    goto label_0x34c4c0;

label_0x34c4b8: ;
    r70 = DYMsg(r22, @selector(length));
    if (!r70) goto label_0x34c830;
    if ((((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x34c4e4;
    r71 = DYMsg(r23, @selector(isEqual:), @"skipped");
    if (!r71) goto label_0x34c830;

label_0x34c4e4: ;
    if (!(0 & 1)) goto label_0x34c55c;
    r72 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"watchTaskKey");
    r73 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"watchRequiredSeconds");
    r74 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"watching/%@/%@");
    goto label_0x34c564;

label_0x34c55c: ;

label_0x34c564: ;
    r75 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@/%@");
    r76 = DYMsg(self[0x78], @selector(containsObject:), r75);
    if ((r76 & 1)) goto label_0x34c824;
    r77 = DYMsg(self[0x78], @selector(addObject:), r75);

label_0x34c5a4: ;
    r78 = DYMsg(self[0x78], @selector(count));
    if (r78 < 0x201) goto label_0x34c5c0;
    r79 = DYMsg(self[0x78], @selector(removeObjectAtIndex:), 0);
    goto label_0x34c5a4;

label_0x34c5c0: ;
    if (!(((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x34c5ec;
    r80 = hook_or_fn_0x190cc4(@"superLucky.haptics");
    if (!r80) goto label_0x34c5ec;
    r81 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r82 = DYMsg(r81, @selector(impactOccurred));

label_0x34c5ec: ;
    r83 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"kind");
    r84 = DYMsg(r83, @selector(isEqual:), @"group");
    if (!(0 & 1)) goto label_0x34c660;
    r85 = DYMsg(((r84 != 0) ? DYVal(@"团购福袋" ) : DYVal(@"超级福袋")), @selector(stringByAppendingString:), @"已参与\n报名已确认，请留在直播间等待开奖");
    goto label_0x34c6ec;

label_0x34c660: ;
    if (!(0 & 1)) goto label_0x34c698;
    r86 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"watchRequiredSeconds");
    r87 = DYMsg(r86, @selector(integerValue));
    goto label_0x34c6d4;

label_0x34c698: ;
    r88 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"reasonText");

label_0x34c6d4: ;
    r89 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);

label_0x34c6ec: ;
    r90 = DYMsg(self[0x18], @selector(copy));
    r91 = DYMsg(self[0x20], @selector(copy));
    *&local_0x150 = /* weak */ self;
    r92 = hook_or_fn_0x190cc4(@"superLucky.notifyResult", self);
    if (!r92) goto label_0x34c80c;
    r93 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu/%@");
    r94 = DYMsg(*(self + 16), @selector(viewIfLoaded));
    r95 = DYMsg(r94, @selector(window));
    r96 = hook_or_fn_0x1928c0(@"superLucky", r89, 0, r95);

label_0x34c80c: ;
    if (stack_chk_guard != v8) goto label_0x34c854;
    return;

label_0x34c854: ;
    goto label_0x34c86c;

label_0x34c86c: ;
    goto label_0x34c87c;
    r97 = __Unwind_Resume(&local_0x150);

label_0x34be2c: ;
label_0x34be38: ;
label_0x34c0a8: ;
label_0x34c20c: ;
label_0x34c414: ;
label_0x34c450: ;
label_0x34c4bc: ;
label_0x34c4c0: ;
label_0x34c824: ;
label_0x34c830: ;
label_0x34c840: ;
label_0x34c87c: ;
    return;
}

// [0x34c880..0x34cf24]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal v0, v30, v5;
    double d3 = 0.0, d8 = 0.0;
    if (!*(self + 16)) goto label_0x34c954;
    if (self[0x8] != 1) goto label_0x34c954;
    r1 = hook_or_fn_0x190cc4(@"superLucky.enabled", v30);
    if (!r1) goto label_0x34c958;
    r2 = hook_or_fn_0x2f7764(*(self + 16), v30);
    r3 = hook_or_fn_0x191df0(*(self + 16), v30);
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x34c900;
    r5 = DYMsg(self[0x18], @selector(isEqual:), r2);
    if (!r5) goto label_0x34c914;
    r6 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r6) goto label_0x34c950;
    r7 = DYMsg(self[0x20], @selector(isEqual:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    if ((r7 & 1)) goto label_0x34c950;

label_0x34c914: ;
    r8 = DYMsg(self, @selector(pauseAutomatic));
    r9 = DYMsg(self, @selector(clearState));
    r10 = DYMsg(r2, @selector(length));
    if (!r10) goto label_0x34c938;
    *(self + 0x18) = r2;
    r11 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r11) goto label_0x34c950;
    *(self + 0x20) = ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
    r12 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r13 = DYMsg(r12, @selector(systemUptime));
    r14 = DYMsg(self, @selector(isViewing));
    r15 = DYMsg(self[0x58], @selector(observeViewingAccount:room:watching:now:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), r3, r14, v5);
    r16 = DYMsg(self, @selector(canRun));
    if (!r16) goto label_0x34ca04;
    if (!*(self + 0x48)) goto label_0x34ca18;
    r17 = hook_or_fn_0x34d9ec(*(self + 0x48), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), r3);
    if (!r17) goto label_0x34ca20;
    r18 = hook_or_fn_0x190d78(*(self + 0x48), @"room", ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), r3);
    r19 = hook_or_fn_0x2f7764(r18, @"room", ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), r3);
    r20 = DYMsg(self[0x18], @selector(isEqual:), r19);
    goto label_0x34ca24;

label_0x34ca04: ;
    *(self + 0x48) = /* weak */ 0;
    *(self + 0x50) = /* weak */ 0;
    goto label_0x34cabc;

label_0x34ca18: ;
    goto label_0x34ca28;

label_0x34ca20: ;
    if (!*(self + 0x50)) goto label_0x34ca70;
    r21 = hook_or_fn_0x34d9ec(*(self + 0x50));
    if (!r21) goto label_0x34ca78;
    r22 = hook_or_fn_0x34db10(*(self + 0x50), *(self + 16), self[0x18]);
    goto label_0x34ca7c;

label_0x34ca70: ;
    goto label_0x34ca80;

label_0x34ca78: ;
    if ((0 & 1)) goto label_0x34ca90;
    *(self + 0x48) = /* weak */ 0;

label_0x34ca90: ;
    if ((0 & 1)) goto label_0x34ca9c;
    *(self + 0x50) = /* weak */ 0;

label_0x34ca9c: ;
    if (d8 < self[0x90]) goto label_0x34cabc;
    *(self + 0x90) = (d8 + 2.5);
    r23 = DYMsg(self, @selector(discoverEntry));

label_0x34cabc: ;
    r24 = DYMsg(self, @selector(runAutomatic));
    r25 = DYMsg(*(self + 16), @selector(viewIfLoaded));
    r26 = DYMsg(self, @selector(canRun));
    if (!r26) goto label_0x34cb54;
    r27 = hook_or_fn_0x190cc4(@"superLucky.showEntry");
    if (!r27) goto label_0x34cb54;
    r28 = hook_or_fn_0x2e3630(*(self + 16));
    if ((r28 & 1)) goto label_0x34cb50;
    r29 = hook_or_fn_0x2e3568(*(self + 16));
    if ((r29 & 1)) goto label_0x34cb4c;
    r30 = DYMsg(*(self + 0x40), @selector(viewIfLoaded));
    r31 = DYMsg(r30, @selector(window));
    if (!r31) goto label_0x34cb78;

label_0x34cb54: ;
    r32 = DYMsg(self[0x38], @selector(setHidden:), 1);
    r33 = DYMsg(*(self + 0x40), @selector(refresh));
    return;
    if (*(self + 0x48)) goto label_0x34cb88;
    if (!*(self + 0x50)) goto label_0x34cdd4;

label_0x34cb88: ;

label_0x34cb9c: ;
    r34 = DYMsg(r25, @selector(window));
    if (!r34) goto label_0x34cb54;
    if (self[0x38]) goto label_0x34cc18;
    r35 = DYMsg(DYMsg(objc_getClass("DY778LiveFloatingButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 44, d3));
    *(self + 0x38) = r35;
    r36 = DYMsg(self[0x38], @selector(setPositionKey:), @"superLucky.entryPosition");
    r37 = DYMsg(self[0x38], @selector(setOverlayRole:), 3);
    r38 = DYMsg(self[0x38], @selector(addTarget:action:forControlEvents:), self, @selector(open), 64);
    r39 = DYMsg(self[0x38], @selector(setAccessibilityHint:), @"点按查看活动与参与条件；可拖动，直播空白处双指双击隐藏或显示");

label_0x34cc18: ;
    r40 = DYMsg(v0, @selector(superview));
    if (r40 == r25) goto label_0x34cc38;
    r41 = DYMsg(r25, @selector(addSubview:), self[0x38]);

label_0x34cc38: ;
    r42 = DYMsg(self, @selector(displayState));
    r43 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"watchAdmitted");
    r44 = DYMsg(r43, @selector(boolValue));
    r45 = DYMsg(self[0x38], @selector(setHidden:), 0);
    r46 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), ((r44 != 0) ? DYVal(@"hourglass" ) : DYVal(@"gift.fill")));
    r47 = DYMsg(self[0x38], @selector(symbol));
    r48 = DYMsg(r47, @selector(setImage:), r46);
    r49 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r50 = DYMsg(self[0x38], @selector(symbol));
    r51 = DYMsg(r50, @selector(setTintColor:), r49);
    r52 = DYMsg(r42, @selector(objectForKeyedSubscript:), ((r44 != 0) ? DYVal(@"watchRemainingSeconds" ) : DYVal(@"remainingSeconds")));
    r53 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r52, r53, ((r44 != 0) ? DYVal(@"watchRemainingSeconds" ) : DYVal(@"remainingSeconds")));
    if (!(r54 & 1)) goto label_0x34cd70;
    r55 = DYMsg(r52, @selector(doubleValue));
    if (!(r44 & 1)) goto label_0x34cd88;
    if (r49 < 1) goto label_0x34cd74;
    r56 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"待%02ld:%02ld");
    goto label_0x34ce38;

label_0x34cd70: ;
    if (!(r56 & 1)) goto label_0x34cd84;
    goto label_0x34ce38;

label_0x34cd84: ;

label_0x34cd88: ;
    r57 = hook_or_fn_0x190cc4(@"superLucky.compact");
    if (!(r57 & 1)) goto label_0x34cda8;
    goto label_0x34ce38;

label_0x34cda8: ;
    if (((-1 >> 63) & 1)) goto label_0x34ce2c;
    r58 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld");
    goto label_0x34ce38;

label_0x34cdd4: ;
    r59 = DYMsg(self, @selector(displayState));
    r60 = DYMsg(r59, @selector(objectForKeyedSubscript:), @"detail");
    r61 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, r60, r61, @"detail");
    if (!(r62 & 1)) goto label_0x34cb54;
    goto label_0x34cb9c;

label_0x34ce38: ;
    r63 = DYMsg(self[0x38], @selector(detail));
    r64 = DYMsg(r63, @selector(setText:), @"超级福袋");
    if (!0) goto label_0x34ce58;

label_0x34ce58: ;
    if (!0) goto label_0x34ce60;

label_0x34ce60: ;
    r65 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"statusText");
    r66 = hook_or_fn_0x360394(r42, @"statusText");
    r67 = DYMsg(r66, @selector(objectForKeyedSubscript:), @"countdown");
    r68 = DYMsg(r59[0xb88], @selector(stringWithFormat:), @"超级福袋，%@，%@");
    r69 = DYMsg(self[0x38], @selector(setAccessibilityLabel:), r68);
    r70 = DYMsg(self[0x38], @selector(setNeedsLayout));
    r71 = DYMsg(self[0x38], @selector(fitInParent));
    r72 = DYMsg(r25, @selector(bringSubviewToFront:), self[0x38]);
    r73 = DYMsg(*(self + 0x40), @selector(refresh));
    goto label_0x34cb68;

label_0x34c900: ;
label_0x34c938: ;
label_0x34c950: ;
label_0x34c954: ;
label_0x34c958: ;
label_0x34ca24: ;
label_0x34ca28: ;
label_0x34ca7c: ;
label_0x34ca80: ;
label_0x34cb4c: ;
label_0x34cb50: ;
label_0x34cb68: ;
label_0x34cb78: ;
label_0x34cd74: ;
label_0x34ce2c: ;
    return;
}

// [0x34cf24..0x34d74c]
- (void)discoverEntry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x110, local_0x150, local_0x190, local_0x210, local_0x290, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v8, v9;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    *(self + 0x70) = 0;
    r3 = DYMsg(*(self + 16), @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    r5 = DYMsg(r4, @selector(windowScene));
    r6 = DYMsg(r5, @selector(windows));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x210, 16);
    if (!r7) goto label_0x34d6e8;

label_0x34d008: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x34d01c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x34d01c: ;
    r9 = DYMsg(v8[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x34d6cc;
    r10 = hook_or_fn_0x34d8fc(v8[0], 0x708);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (!r11) goto label_0x34d6c4;

label_0x34d064: ;

label_0x34d06c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34d07c;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x34d07c: ;
    r13 = hook_or_fn_0x34d9ec(v8[0]);
    if (!r13) goto label_0x34d588;
    r14 = DYCallSDK(objc_opt_isKindOfClass, 0, DYCallSDK(NSClassFromString, @"IESLiveConfigurableShortTouchView"));
    r15 = DYCallSDK(objc_opt_isKindOfClass, 0, DYCallSDK(NSClassFromString, @"BDXLynxView"));
    if (!(r15 & 1)) goto label_0x34d0e0;
    r16 = hook_or_fn_0x34daa4(0, DYCallSDK(NSClassFromString, @"BDXLynxView"));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r16, DYCallSDK(NSClassFromString, @"BDXPopupViewController"));
    goto label_0x34d0e4;

label_0x34d0e0: ;

label_0x34d0e4: ;
    if (!(v8 & 1)) goto label_0x34d588;
    if (!(r14 & 1)) goto label_0x34d13c;
    r18 = hook_or_fn_0x190d78(@"room");
    r19 = hook_or_fn_0x2f7764(r18, @"room");
    r20 = DYMsg(self[0x18], @selector(isEqual:), r19);
    if (!r20) goto label_0x34d588;

label_0x34d13c: ;
    if (!(0 & 1)) goto label_0x34d164;
    r21 = hook_or_fn_0x34db10(*(self + 16), *(self + 16), self[0x18]);
    if (!r21) goto label_0x34d588;

label_0x34d164: ;
    r22 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r23 = hook_or_fn_0x34d8fc(r10, 550);
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xf0), 16);
    if (!r24) goto label_0x34d460;

label_0x34d1b4: ;

label_0x34d1b8: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x34d1c8;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x34d1c8: ;
    r26 = DYMsg(v8[0], @selector(isHidden));
    if ((r26 & 1)) goto label_0x34d438;
    r27 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x34d438;
    r28 = DYMsg(v8[0], @selector(accessibilityLabel));
    r29 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x34d21c;
    r31 = DYMsg(v8[0], @selector(text));
    goto label_0x34d240;

label_0x34d21c: ;
    r32 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r32);
    if (!(r33 & 1)) goto label_0x34d260;
    r34 = DYMsg(v8[0], @selector(titleForState:), 0);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x34d258;
    goto label_0x34d384;

label_0x34d258: ;
    goto label_0x34d384;

label_0x34d260: ;
    if (!r34) goto label_0x34d27c;
    r36 = DYCallSDK(object_getClass, r34);
    r37 = DYCallSDK(NSStringFromClass, r36);
    goto label_0x34d284;

label_0x34d27c: ;

label_0x34d284: ;
    r38 = DYMsg(@"", @selector(containsString:), @"LynxText");
    if (!r38) goto label_0x34d36c;
    r39 = DYMsg(@[@"text", @"label"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x290, 16);
    if (!r39) goto label_0x34d36c;

label_0x34d2c0: ;

label_0x34d2c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x34d2dc;
    r40 = DYCallSDK(objc_enumerationMutation, @[@"text", @"label"]);

label_0x34d2dc: ;
    r41 = hook_or_fn_0x190d78(r34, v8[0]);
    r42 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r41, r42);
    if (!(r43 & 1)) goto label_0x34d328;
    r44 = DYMsg(r41, @selector(string));

label_0x34d328: ;
    r45 = DYMsg(objc_getClass("NSString"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45);
    if (!(r46 & 1)) goto label_0x34d340;
    r47 = DYMsg(r44, @selector(length));
    if (r47) goto label_0x34d374;
    if ((0 + 1) < r39) goto label_0x34d2c4;
    r48 = DYMsg(@[@"text", @"label"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x290, 16);
    if (r48) goto label_0x34d2c0;

label_0x34d36c: ;
    goto label_0x34d38c;

label_0x34d374: ;

label_0x34d38c: ;
    r49 = DYMsg(objc_getClass("NSString"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r44, r49);
    if (!(r50 & 1)) goto label_0x34d430;
    r51 = DYMsg(r44, @selector(length));
    if (!r51) goto label_0x34d430;
    r52 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r53 = DYMsg(r44, @selector(stringByTrimmingCharactersInSet:), r52);
    r54 = DYMsg(r53, @selector(length));
    if (r54 < 0x259) goto label_0x34d3f0;
    r55 = DYMsg(r53, @selector(substringToIndex:), 600);

label_0x34d3f0: ;
    r56 = DYMsg(r55, @selector(length));
    if ((r56 + r55) > 0x1b58) goto label_0x34d454;
    r57 = DYMsg(r22, @selector(count));
    if (r57 > 63) goto label_0x34d454;
    r58 = DYMsg(r55, @selector(length));
    if (!r58) goto label_0x34d428;
    r59 = DYMsg(r22, @selector(addObject:), r55);
    r60 = DYMsg(r55, @selector(length));

label_0x34d428: ;
    if ((0 + 1) < r24) goto label_0x34d1b8;
    r61 = DYMsg((r60 + r55), @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xf0), 16);
    if (r61) goto label_0x34d1b4;
    goto label_0x34d460;
    r62 = DYMsg(r22, @selector(array));
    r63 = hook_or_fn_0x190d78((0 + 1), @"area", &local_0x150, (v29 - 0xf0));
    r64 = hook_or_fn_0x190d78(r63, @"shortTouchInfo", &local_0x150, (v29 - 0xf0));
    r65 = hook_or_fn_0x190d78(r64, @"accessibleName", &local_0x150, (v29 - 0xf0));
    r66 = hook_or_fn_0x34e090(r62, @"超级福袋", &local_0x150, (v29 - 0xf0));
    if ((r66 & 1)) goto label_0x34d4f8;
    r67 = hook_or_fn_0x34e090(r62, @"团购福袋", &local_0x150, (v29 - 0xf0));
    if (!(r67 & 1)) goto label_0x34d598;

label_0x34d4f8: ;
    r68 = DYMsg(objc_getClass("NSString"), @selector(class));
    r69 = DYCallSDK(objc_opt_isKindOfClass, r65, r68);
    if (!(r69 & 1)) goto label_0x34d528;
    r70 = DYMsg(r65, @selector(length));
    if (!r70) goto label_0x34d528;
    r71 = DYMsg(r62, @selector(arrayByAddingObject:), r65);

label_0x34d528: ;
    r72 = DYMsg((((0 + 1) != r24) ? r14 : v9), @selector(addObject:), v2);
    if ((0 & 1)) goto label_0x34d560;
    r73 = DYMsg(r22[0x70], @selector(count));
    if (r73) goto label_0x34d57c;

label_0x34d560: ;
    r74 = DYMsg(r22[0x70], @selector(isEqual:), r71);
    if ((r74 & 1)) goto label_0x34d57c;
    *(r22 + 0x70) = r71;

label_0x34d588: ;
    if ((r71 + 1) < r11) goto label_0x34d06c;
    goto label_0x34d6b4;

label_0x34d598: ;
    r75 = DYMsg(objc_getClass("NSString"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, r11, r75);
    if (!(r76 & 1)) goto label_0x34d5d0;
    r77 = DYMsg(r11, @selector(containsString:), @"超级福袋");
    if ((r77 & 1)) goto label_0x34d4f8;
    r78 = DYMsg(r11, @selector(containsString:), @"团购福袋");
    if ((r78 & 1)) goto label_0x34d4f8;

label_0x34d5d0: ;
    if (!(r14 & 1)) goto label_0x34d688;
    r79 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r79) goto label_0x34d698;
    r80 = hook_or_fn_0x3570cc(r22[0x70], @"room");
    r81 = hook_or_fn_0x2f7764(r80, @"room");
    r82 = DYMsg(self[0x18], @selector(isEqual:), r81);
    if (!r82) goto label_0x34d6a0;
    r83 = hook_or_fn_0x3574c8(r22[0x70], @"room", r81);
    r84 = hook_or_fn_0x3576c8(r83, self[0x18], r81);
    r85 = DYMsg(r84, @selector(count));
    if (r85) goto label_0x34d4f8;
    goto label_0x34d690;

label_0x34d688: ;

label_0x34d690: ;
    goto label_0x34d57c;
    goto label_0x34d578;
    goto label_0x34d578;
    r86 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x190, 16);
    if (r86) goto label_0x34d064;

label_0x34d6cc: ;
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x34d010;
    r87 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x210, 16);
    if (r87) goto label_0x34d008;
    r88 = DYMsg(r1, @selector(firstObject));
    *(self + 0x48) = /* weak */ r88;
    r89 = DYMsg(r2, @selector(firstObject));
    *(self + 0x50) = /* weak */ r89;
    if (stack_chk_guard != v8) goto label_0x34d748;
    return;

label_0x34d748: ;

label_0x34d010: ;
label_0x34d240: ;
label_0x34d340: ;
label_0x34d384: ;
label_0x34d430: ;
label_0x34d438: ;
label_0x34d454: ;
label_0x34d460: ;
label_0x34d578: ;
label_0x34d57c: ;
label_0x34d698: ;
label_0x34d6a0: ;
label_0x34d6b4: ;
label_0x34d6c4: ;
label_0x34d6e8: ;
    return;
}

// [0x34d74c..0x34d760]
- (id)host {
    return self->_host;
}

// [0x34d760..0x34d764]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x34d764..0x34d768]
- (id)room {
    return self->_room;
}

// [0x34d768..0x34d76c]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x34d76c..0x34d770]
- (id)account {
    return self->_account;
}

// [0x34d770..0x34d774]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x34d774..0x34d778]
- (BOOL)roomActive {
    return self->_roomActive;
}

// [0x34d778..0x34d77c]
- (void)setRoomActive:(BOOL)roomActive {
    self->_roomActive = roomActive;
    return;
}

// [0x34d77c..0x34d780]
- (id)timer {
    return self->_timer;
}

// [0x34d780..0x34d79c]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x34d79c..0x34d7a0]
- (id)actionTimer {
    return self->_actionTimer;
}

// [0x34d7a0..0x34d7bc]
- (void)setActionTimer:(id)actionTimer {
    self->_actionTimer = actionTimer;
    return;
}

// [0x34d7bc..0x34d7c0]
- (id)button {
    return self->_button;
}

// [0x34d7c0..0x34d7dc]
- (void)setButton:(id)button {
    self->_button = button;
    return;
}

// [0x34d7dc..0x34d7f0]
- (id)panel {
    return self->_panel;
}

// [0x34d7f0..0x34d7f4]
- (void)setPanel:(id)panel {
    self->_panel = panel;
    return;
}

// [0x34d7f4..0x34d808]
- (id)entry {
    return self->_entry;
}

// [0x34d808..0x34d80c]
- (void)setEntry:(id)entry {
    self->_entry = entry;
    return;
}

// [0x34d80c..0x34d820]
- (id)officialPage {
    return self->_officialPage;
}

// [0x34d820..0x34d824]
- (void)setOfficialPage:(id)officialPage {
    self->_officialPage = officialPage;
    return;
}

// [0x34d824..0x34d828]
- (id)automatic {
    return self->_automatic;
}

// [0x34d828..0x34d844]
- (void)setAutomatic:(id)automatic {
    self->_automatic = automatic;
    return;
}

// [0x34d844..0x34d848]
- (id)groupState {
    return self->_groupState;
}

// [0x34d848..0x34d84c]
- (void)setGroupState:(id)groupState {
    self->_groupState = groupState;
    return;
}

// [0x34d84c..0x34d850]
- (id)automaticVisited {
    return self->_automaticVisited;
}

// [0x34d850..0x34d86c]
- (void)setAutomaticVisited:(id)automaticVisited {
    self->_automaticVisited = automaticVisited;
    return;
}

// [0x34d86c..0x34d870]
- (id)lastTexts {
    return self->_lastTexts;
}

// [0x34d870..0x34d874]
- (void)setLastTexts:(id)lastTexts {
    self->_lastTexts = lastTexts;
    return;
}

// [0x34d874..0x34d878]
- (id)notices {
    return self->_notices;
}

// [0x34d878..0x34d894]
- (void)setNotices:(id)notices {
    self->_notices = notices;
    return;
}

// [0x34d894..0x34d898]
- (id)roomTitle {
    return self->_roomTitle;
}

// [0x34d898..0x34d89c]
- (void)setRoomTitle:(id)roomTitle {
    self->_roomTitle = roomTitle;
    return;
}

// [0x34d89c..0x34d8a0]
- (NSUInteger)visit {
    return self->_visit;
}

// [0x34d8a0..0x34d8a4]
- (void)setVisit:(NSUInteger)visit {
    self->_visit = visit;
    return;
}

// [0x34d8a4..0x34d8a8]
- (double)nextDiscoveryScan {
    return self->_nextDiscoveryScan;
}

// [0x34d8a8..0x34d8ac]
- (void)setNextDiscoveryScan:(double)nextDiscoveryScan {
    self->_nextDiscoveryScan = nextDiscoveryScan;
    return;
}


// [0x350240..0x3502a4]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88edc0 != -1) goto label_0x350294;

label_0x35027c: ;
    return g_data_0x88edb8;

label_0x350294: ;
    r1 = DYCallSDK(dispatch_once, 0x88edc0, &local_0x8);
    goto label_0x35027c;
    return (id)DYVal();
}

@end
