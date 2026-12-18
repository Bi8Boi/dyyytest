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
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? r1 : 0);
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
    r4 = DY_SDK_CALL(CGRectIsNull, r2, r2, arg0[0x30], arg3);
    if ((r4 & 1)) goto label_0x3491f0;
    r5 = DY_SDK_CALL(CGRectIsEmpty, r4, r2, arg0[0x30], arg3);
    if (!(r5 & 1)) goto label_0x349288;

label_0x3491f0: ;
    r6 = hook_or_fn_0x348aa8(arg0[0x28], arg1, 1, r2);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3492e0;
    return v30;

label_0x349288: ;
    if (!arg3) goto label_0x3492b8;
    r7 = [NSArray arrayWithObjects:&local_0x40 count:1];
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
    r10 = [(id)r3 isEqual:arg2];
    if (!r10) goto label_0x349430;

label_0x349408: ;
    if (!r6) goto label_0x34941c;
    r11 = [(id)r6 isEqual:arg2];
    if (!r11) goto label_0x349430;

label_0x34941c: ;
    goto label_0x349434;

label_0x349430: ;
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r12);
    if (!(r13 & 1)) goto label_0x349954;
    r14 = [NSArray class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r14);
    if (@selector(iconOnlyMode) != 1) goto label_0x349954;
    if (!(r15 & 1)) goto label_0x349954;
    r16 = [(id)r7 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r16) goto label_0x349944;

label_0x3494bc: ;

label_0x3494c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3494d4;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x3494d4: ;
    r18 = [(id)r7 objectForKeyedSubscript:v8[0]];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, DY_SDK_CALL(NSClassFromString, @"IESLivePKChatGuestInfoView"), v8[0]);
    if (!(r19 & 1)) goto label_0x349918;
    r20 = hook_or_fn_0x348964(r18, arg0, v8[0]);
    if (!r20) goto label_0x349918;
    r21 = hook_or_fn_0x2f751c(r18, @"isPreView", v8[0]);
    r22 = [(id)r21 boolValue];
    if ((r22 & 1)) goto label_0x349910;
    r23 = hook_or_fn_0x2f751c(r18, @"isConnecting", v8[0]);
    r24 = [(id)r23 boolValue];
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
    r31 = [(id)r29 length];
    if (!r31) goto label_0x349908;
    r32 = [(id)r30 isEqual:r29];
    if ((r32 & 1)) goto label_0x34963c;
    r33 = hook_or_fn_0x348134(r25, @"linkmicID", r29);
    r34 = [(id)r30 isEqual:r33];
    if (!r34) goto label_0x349908;

label_0x34963c: ;
    r35 = [(id)r18 superview];
    if (!r35) goto label_0x349688;

label_0x349654: ;
    if (r35 == arg0) goto label_0x349688;
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, DY_SDK_CALL(NSClassFromString, @"IESLivePKChatSlotView"));
    if ((r36 & 1)) goto label_0x34968c;
    r37 = [(id)r35 superview];
    if (r37) goto label_0x349654;

label_0x349688: ;
    if (!r37) goto label_0x349904;

label_0x34968c: ;
    r38 = [(id)r8 containsObject:r37];
    if (!r38) goto label_0x349904;
    r39 = hook_or_fn_0x349124(r37, @"infoView", r37);
    r40 = hook_or_fn_0x349990(r39, r18, r37);
    if (!r40) goto label_0x349900;
    r41 = hook_or_fn_0x2f751c(r37, @"isPreView", r37);
    r42 = [(id)r41 boolValue];
    if ((r42 & 1)) goto label_0x3498fc;
    r43 = hook_or_fn_0x2f751c(r37, @"isConnecting", r37);
    r44 = [(id)r43 boolValue];
    if (!(r44 & 1)) goto label_0x349720;
    goto label_0x349904;

label_0x349720: ;
    r45 = hook_or_fn_0x3499e0(r25, 0);
    if (!r45) goto label_0x349928;
    r46 = hook_or_fn_0x2f751c(r37, @"user");
    if (!r46) goto label_0x3497c4;
    r47 = [NSDictionary dictionaryWithObjects:(v29 - 0xe8) forKeys:(v29 - 0xf0) count:1];
    r48 = hook_or_fn_0x348134(r47, @"user", (v29 - 0xe8), (v29 - 0xf0));
    if (!r48) goto label_0x3497c4;
    r49 = hook_or_fn_0x348134(r45, @"user", (v29 - 0xe8), (v29 - 0xf0));
    r50 = [(id)r48 isEqual:r49];
    if (r50) goto label_0x3497c8;
    goto label_0x3498f4;

label_0x3497c4: ;

label_0x3497c8: ;
    r51 = hook_or_fn_0x349124(r18, @"scoreView");
    r52 = [NSMutableArray new];
    r53 = [@[@"acceptButton", @"closeButton", @"statusLabel", @"silenceView"] countByEnumeratingWithState:&local_0x90 objects:&local_0x110 count:16];
    if (!r53) goto label_0x349878;

label_0x349818: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x349830;
    r54 = DY_SDK_CALL(objc_enumerationMutation, @[@"acceptButton", @"closeButton", @"statusLabel", @"silenceView"]);

label_0x349830: ;
    r55 = hook_or_fn_0x349124(r18, v8[0]);
    if (!r55) goto label_0x349854;
    r56 = [(id)r52 addObject:r55];
    if ((0 + 1) < r53) goto label_0x34981c;
    r57 = [@[@"acceptButton", @"closeButton", @"statusLabel", @"silenceView"] countByEnumeratingWithState:&local_0x90 objects:&local_0x110 count:16];
    if (r57) goto label_0x349818;

label_0x349878: ;
    r58 = hook_or_fn_0x349124(r37, @"nameLabel");
    if (!r58) goto label_0x34989c;
    r59 = [(id)r52 addObject:r58];

label_0x34989c: ;
    r60 = hook_or_fn_0x349124(r18, @"nameLabel");
    r61 = [(id)r37 bounds];
    r62 = (r61[0x10])(r61, r37, r51, r60);
    if ((0 + 1) < r58) goto label_0x3494c4;
    goto label_0x349934;

label_0x349928: ;
    goto label_0x349900;

label_0x349934: ;
    r63 = [(id)r7 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r63) goto label_0x3494bc;
    if ((*stack_chk_guard) != v8) goto label_0x34998c;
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
    r1 = [(id)arg1 isDescendantOfView:arg0];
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
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x349a44;
    goto label_0x349a6c;

label_0x349a44: ;
    r4 = hook_or_fn_0x2f751c(arg0, @"inWaitingList");
    r5 = [(id)r4 boolValue];
    if (!(r5 & 1)) goto label_0x349a90;

label_0x349a6c: ;
    if ((*stack_chk_guard) != v8) goto label_0x349da0;
    return 0;

label_0x349a90: ;
    r6 = hook_or_fn_0x2f751c(arg0, @"room");
    r7 = hook_or_fn_0x2f751c(arg0, @"user");
    r8 = hook_or_fn_0x2f751c(r7, @"currentRoomID");
    if (!r8) goto label_0x349b28;
    r9 = [NSDictionary dictionaryWithObjects:(v29 - 0x60) forKeys:(v29 - 0x68) count:1];
    r10 = hook_or_fn_0x347658(r9, @"currentRoomID", (v29 - 0x60), (v29 - 0x68));
    goto label_0x349b2c;

label_0x349b28: ;

label_0x349b2c: ;
    r11 = hook_or_fn_0x2f751c(arg0, @"roomID");
    if (!r11) goto label_0x349b84;
    r12 = [NSDictionary dictionaryWithObjects:&local_0x70 forKeys:&local_0x68 count:1];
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
    r16 = [(id)r15 boolValue];
    if (!(r16 & 1)) goto label_0x349bdc;
    if (!0) goto label_0x349c0c;
    goto label_0x349d60;

label_0x349bdc: ;
    r17 = hook_or_fn_0x348110(r6);
    r18 = [(id)r17 isEqual:r1];
    if (!(r18 & 1)) goto label_0x349cf4;
    if (0) goto label_0x349d60;

label_0x349c0c: ;
    if (r14) goto label_0x349d60;
    if (!0) goto label_0x349d60;
    r19 = [NSNumber numberWithBool:1];
    r20 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x28 count:4];
    r21 = [(id)r20 mutableCopy];
    if (!r18) goto label_0x349cb8;
    r22 = [(id)r21 setObject:r18 forKeyedSubscript:@"room"];

label_0x349cb8: ;
    r23 = hook_or_fn_0x2f751c(arg0, @"linkStatus");
    if (!r23) goto label_0x349ce8;
    r24 = [(id)r21 setObject:r23 forKeyedSubscript:@"linkStatus"];
    goto label_0x349d68;

label_0x349cf4: ;
    r25 = hook_or_fn_0x2f751c(arg0, @"linkStatus");
    r26 = [(id)r25 integerValue];
    if (r26 != 2) goto label_0x349d88;
    if (!0) goto label_0x349d88;
    r27 = [0 isEqual:arg2];
    if ((r27 & 1)) goto label_0x349d88;
    if (!0) goto label_0x349d40;
    r28 = [0 isEqual:0];
    if (!r28) goto label_0x349d88;

label_0x349d40: ;
    if (!r14) goto label_0x349d98;
    r29 = [(id)r14 isEqual:0];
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
    r1 = [(id)arg0 objectForKeyedSubscript:arg1];
    goto label_0x349e1c;

label_0x349e18: ;

label_0x349e1c: ;
    r2 = [NSValue class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x349e40;
    r4 = [0 objCType];
    r5 = DY_SDK_CALL(strcmp, r4, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (!r5) goto label_0x349e60;
    return arg0;
    r6 = [0 CGRectValue];
    if (v12 > 9218868437227405311) goto label_0x349e40;
    if (((CGRectNull > 9218868437227405311) & 1)) goto label_0x349e40;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x349e40;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x349e40;
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (r7) goto label_0x349e40;
    r8 = [(id)arg2 bounds];
    r9 = DY_SDK_CALL(CGRectIntersection, r8, "{CGRect={CGPoint=dd}{CGSize=dd}}");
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
    r1 = [NSMutableArray arrayWithArray:((v5 == 0) ? NSArray0__struct : v5)];
    if (!arg0[0x20]) goto label_0x349f30;
    r2 = [(id)r1 addObject:arg0[0x20]];

label_0x349f30: ;
    if (!arg0[0x28]) goto label_0x349f3c;
    r3 = [(id)r1 addObject:arg0[0x28]];

label_0x349f3c: ;
    r4 = (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    return arg1;
}

// [0x349f70..0x34a02c]
DYVal hook_or_fn_0x349f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"linkmicIdStr", @"linkmicID", @"linkmicId"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x34a00c;

label_0x349fb0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x349fc0;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"linkmicIdStr", @"linkmicID", @"linkmicId"]);
    r3 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    r4 = hook_or_fn_0x191d50(r3, (*v8)[0]);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x349ff4;
    r6 = [(id)r4 isEqual:@"0"];
    if (!r6) goto label_0x34a010;
    if ((0 + 1) < r1) goto label_0x349fb4;
    r7 = [@[@"linkmicIdStr", @"linkmicID", @"linkmicId"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x349fb0;

label_0x34a00c: ;
    if ((*stack_chk_guard) != v8) goto label_0x34a028;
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
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r1) goto label_0x34a2dc;

label_0x34a0b8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x34a0c8;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x34a0c8: ;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"IESLiveMultiLinkerInfoView"));
    if ((r3 & 1)) goto label_0x34a0e8;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"IESLiveMediaMultiLinkerInfoView"));
    if (!(r4 & 1)) goto label_0x34a2c0;
    r5 = [v8[0] bounds];
    if (d2 > 50) goto label_0x34a2c0;
    r6 = [v8[0] bounds];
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
    r14 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x80 count:1];
    r15 = hook_or_fn_0x348134(r14, @"user", &local_0x88, &local_0x80);

label_0x34a204: ;
    r16 = hook_or_fn_0x349f70(r11);
    if (!r16) goto label_0x34a228;
    goto label_0x34a23c;

label_0x34a228: ;
    r17 = hook_or_fn_0x349f70(v8[0]);
    if (!r15) goto label_0x34a250;
    r18 = [(id)r15 isEqual:v4];
    if (!r18) goto label_0x34a298;

label_0x34a250: ;
    if (!v5) goto label_0x34a264;
    if (!r17) goto label_0x34a264;
    r19 = [(id)r17 isEqual:v5];
    if (!r19) goto label_0x34a298;

label_0x34a264: ;
    r20 = [(id)r15 isEqual:v4];
    if ((r20 & 1)) goto label_0x34a27c;
    if (!v5) goto label_0x34a298;
    r21 = [(id)r17 isEqual:v5];
    if (!r21) goto label_0x34a298;

label_0x34a27c: ;
    if (!0) goto label_0x34a28c;
    if (0 != v8[0]) goto label_0x34a2f0;
    goto label_0x34a29c;

label_0x34a298: ;
    if ((0 + 1) < r1) goto label_0x34a0bc;
    r22 = [(id)r17 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r22) goto label_0x34a0b8;
    goto label_0x34a2e0;

label_0x34a2dc: ;
    goto label_0x34a314;
    if ((*stack_chk_guard) != v8) goto label_0x34a344;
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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88ed98 = r1;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x88eda0 = r2;
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x88ed90 = r3;
    r4 = [NSHashTable weakObjectsHashTable];
    g_data_0x88edb0 = r4;
    r5 = [@[@"IESLivePKAudienceFragment", @"IESLiveMultiLinkerAudienceFragment", @"IESLiveRevenueInteractLinkerAudienceFragment", @"IESLiveMultiLinkerMediaAudienceFragment"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x34a440;

label_0x34a3f4: ;
    if ((*v8) == (*g_data_0x88edb0)) goto label_0x34a404;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"IESLivePKAudienceFragment", @"IESLiveMultiLinkerAudienceFragment", @"IESLiveRevenueInteractLinkerAudienceFragment", @"IESLiveMultiLinkerMediaAudienceFragment"]);
    r7 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, (*v8)[0]), @"componentMount", g_data_0x88ed90, 0);
    r8 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, (*v8)[0]), @"componentUnmount", g_data_0x88ed90, 1);
    if ((0 + 1) < r5) goto label_0x34a3f8;
    r9 = [@[@"IESLivePKAudienceFragment", @"IESLiveMultiLinkerAudienceFragment", @"IESLiveRevenueInteractLinkerAudienceFragment", @"IESLiveMultiLinkerMediaAudienceFragment"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x34a3f4;
    r10 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, @"IESLivePKComponentInteractScore"), @"setupView", g_data_0x88ed98, 0);
    r11 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, @"IESLivePKComponentInteractScore"), @"componentContainerFrameChanged", g_data_0x88ed98, 0);
    r12 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, @"IESLivePKComponentInteractScore"), @"clean", g_data_0x88ed98, 1);
    r13 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, @"IESLivePKChatGuestListView"), @"updateSlotsView", g_data_0x88eda0, 0);
    r14 = hook_or_fn_0x34a4d0(DY_SDK_CALL(NSClassFromString, @"IESLivePKChatGuestListView"), @"clearListView", g_data_0x88eda0, 1);
    if ((*stack_chk_guard) != (*v8)) goto label_0x34a4cc;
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
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceMethod, arg0, r1, arg2, arg3);
    if (!r2) goto label_0x34a5c4;
    r3 = DY_SDK_CALL(method_getNumberOfArguments, r2, r1, arg2, arg3);
    if (r3 != 2) goto label_0x34a5c4;
    r4 = DY_SDK_CALL(method_getReturnType, r2, (v29 - 0x40), 8, arg3);
    if ((*stack_chk_guard) != 0x76) goto label_0x34a5c4;
    r5 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x0, (v29 - 0x40), 8, arg3);
    r6 = hook_or_fn_0x190c48(arg0, r1, r5, (&local_0x40 + 0x18));
    if ((r6 & 1)) goto label_0x34a598;
    r7 = DY_SDK_CALL(imp_removeBlock, r5, r1, r5, (&local_0x40 + 0x18));

label_0x34a598: ;
    r8 = [@"连线主播人数 / " stringByAppendingString:arg1];
    r9 = hook_or_fn_0x19213c(r8, r6, arg1);
    r10 = __Block_object_dispose(&local_0x40, 8, arg1);
    if ((*stack_chk_guard) != v8) goto label_0x34a5dc;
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x34a67c;
    if (arg1 == g_data_0x88ed90) goto label_0x34a6bc;
    if (arg2) goto label_0x34a6d0;
    goto label_0x34a6e0;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    goto label_0x34a6e8;

label_0x34a6bc: ;
    if (!arg2) goto label_0x34a6dc;
    r3 = [(id)g_data_0x88edb0 addObject:arg0];
    r4 = [(id)arg1 removeObject:arg0];
    goto label_0x34a6e4;

label_0x34a6dc: ;
    r5 = [(id)v0 removeObject:v2];
    r6 = [(id)arg1 addObject:arg0];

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
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x34d9d0;
    r3 = [(id)r1 count];
    if (r3 >= arg1) goto label_0x34d9d0;
    r4 = [(id)r1 objectAtIndexedSubscript:0];
    r5 = [(id)r4 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x34d9bc;

label_0x34d984: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x34d994;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(id)r1 count];
    if (r8 >= arg1) goto label_0x34d9bc;
    r9 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x34d988;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r10) goto label_0x34d984;
    goto label_0x34d938;
    if ((*stack_chk_guard) != (*v8)) goto label_0x34d9e8;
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
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x34da94;
    r2 = [(id)arg0 window];
    r3 = [(id)r2 isHidden];
    if (!(r3 & 1)) goto label_0x34da44;
    goto label_0x34da94;

label_0x34da54: ;
    if (!arg0) goto label_0x34da90;
    r4 = [(id)arg0 isHidden];
    if ((r4 & 1)) goto label_0x34da90;
    r5 = [(id)arg0 alpha];
    if (d0 > d8) goto label_0x34da90;
    r6 = [(id)arg0 superview];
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
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1);
    if ((r2 & 1)) goto label_0x34daf8;
    r3 = [(id)arg0 nextResponder];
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
    r1 = [(id)arg2 length];
    if (!r1) goto label_0x34ddfc;
    r2 = hook_or_fn_0x190d78(arg0, @"globalProps", arg2, v30);
    if (r2) goto label_0x34db98;
    r3 = [NSNull null];

label_0x34db98: ;
    r4 = hook_or_fn_0x190d78(arg0, @"sourceData");
    if (r4) goto label_0x34dbd0;
    r5 = [NSNull null];

label_0x34dbd0: ;
    r6 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    if (r4) goto label_0x34dbf8;
    if (r2) goto label_0x34dc04;
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x34dd24;

label_0x34dc30: ;

label_0x34dc34: ;
    if ((*v8) == v9) goto label_0x34dc44;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x34dc44: ;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x34dd00;
    r11 = [@[@"room_id", @"roomID", @"roomId", @"roomIdStr", @"room_id_str"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (!r11) goto label_0x34dd00;

label_0x34dc74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x34dc84;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"room_id", @"roomID", @"roomId", @"roomIdStr", @"room_id_str"]);

label_0x34dc84: ;
    r13 = [v8[0] objectForKey:v8[0]];
    if (!r13) goto label_0x34dce4;
    r14 = [NSNull null];
    if (r13 == r14) goto label_0x34dce4;
    r15 = hook_or_fn_0x2f7764(r13, v8[0]);
    r16 = [(id)arg2 isEqual:r15];
    if (!r16) goto label_0x34de10;
    if ((0 + 1) < r11) goto label_0x34dc78;
    r17 = [@[@"room_id", @"roomID", @"roomId", @"roomIdStr", @"room_id_str"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (r17) goto label_0x34dc74;

label_0x34dd00: ;
    if ((0 + 1) < v8) goto label_0x34dc34;
    r18 = [@selector(iconOnlyMode) countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r18) goto label_0x34dc30;

label_0x34dd24: ;
    r19 = hook_or_fn_0x190d78(arg0, @"params");
    r20 = hook_or_fn_0x190d78(r19, @"originURL");
    r21 = [NSURL class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x34dd8c;
    r23 = [(id)r20 absoluteString];

label_0x34dd8c: ;
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x34de28;
    r26 = [(id)r23 length];
    if (r26 hi 0x8000) goto label_0x34de28;
    r27 = [NSURLComponents componentsWithString:r23];
    r28 = [(id)r27 queryItems];
    r29 = [(id)r28 count];
    if (r29 < 0x101) goto label_0x34de30;
    goto label_0x34df28;

label_0x34ddfc: ;
    goto label_0x34df30;

label_0x34de08: ;
    goto label_0x34e068;
    goto label_0x34df2c;

label_0x34de28: ;
    goto label_0x34df2c;
    r30 = [(id)r27 queryItems];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (!r31) goto label_0x34df10;

label_0x34de68: ;
    if ((*v8) == (*v8)) goto label_0x34de78;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x34de78: ;
    r33 = [v8[0] name];
    r34 = [(id)r33 isEqual:@"room_id"];
    if (!r34) goto label_0x34dee4;
    if (0) goto label_0x34df04;
    r35 = [v8[0] value];
    r36 = hook_or_fn_0x2f7764(r35, @"room_id");
    r37 = [(id)arg2 isEqual:r36];
    if (!r37) goto label_0x34df04;
    if ((0 + 1) < r31) goto label_0x34de6c;
    r38 = [(id)r30 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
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
    r40 = [NSMutableArray arrayWithObject:r39];
    goto label_0x34df80;

label_0x34df7c: ;
    r41 = [(id)v0 new];
    r42 = [(id)r41 count];
    if ((0 < r42) != 1) goto label_0x34e05c;
    r43 = [(id)r41 objectAtIndex:0];
    if (r43 == arg1) goto label_0x34e058;
    r44 = [@[@"parentViewController", @"presentingViewController"] countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (!r44) goto label_0x34e04c;

label_0x34dfe0: ;
    if ((*v8) == (*arg1)) goto label_0x34dff0;
    r45 = DY_SDK_CALL(objc_enumerationMutation, @[@"parentViewController", @"presentingViewController"]);

label_0x34dff0: ;
    r46 = hook_or_fn_0x190d78(r43, v8[0]);
    r47 = [UIViewController class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r46, r47);
    if (!(r48 & 1)) goto label_0x34e030;
    r49 = [(id)r41 containsObject:r46];
    if ((r49 & 1)) goto label_0x34e030;
    r50 = [(id)r41 addObject:r46];
    if ((0 + 1) < r44) goto label_0x34dfe4;
    r51 = [@[@"parentViewController", @"presentingViewController"] countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (r51) goto label_0x34dfe0;
    goto label_0x34df90;
    if ((*stack_chk_guard) != v8) goto label_0x34e08c;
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
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x34e100;

label_0x34e0c4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x34e0d4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r3 = [(*v8)[0] containsString:arg1];
    if ((r3 & 1)) goto label_0x34e0fc;
    if ((0 + 1) < r1) goto label_0x34e0c8;
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x34e0c4;
    goto label_0x34e100;

label_0x34e0fc: ;
    if ((*stack_chk_guard) != v8) goto label_0x34e120;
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
    r1 = [(id)*(arg0 + 0x40) automatic];
    r2 = [(id)r1 snapshot];
    r3 = [(id)*(arg0 + 0x40) visit];
    if (r3 != arg0[0x48]) goto label_0x34e2bc;
    r4 = [(id)*(arg0 + 0x40) canRun];
    if (!r4) goto label_0x34e2c4;
    r5 = [(id)*(arg0 + 0x40) room];
    r6 = [(id)r5 isEqual:arg0[0x20]];
    if (!r6) goto label_0x34e2cc;
    r7 = [(id)*(arg0 + 0x40) account];
    r8 = [(id)r7 isEqual:arg0[0x28]];
    if (!r8) goto label_0x34e2d4;
    r9 = hook_or_fn_0x190cc4(@"superLucky.notifyResult", v30, arg0[0x28], arg3);
    if (!r9) goto label_0x34e2d4;
    if (arg0[0x50] != 1) goto label_0x34e300;
    r10 = [(id)r2 objectForKeyedSubscript:@"activityID"];
    r11 = [(id)r10 isEqual:arg0[0x30]];
    if (!r11) goto label_0x34e308;
    r12 = [(id)r2 objectForKeyedSubscript:@"watchAdmitted"];
    r13 = [(id)r12 boolValue];
    if (!r13) goto label_0x34e310;
    r14 = [(id)r2 objectForKeyedSubscript:@"watchTaskKey"];
    r15 = [arg0[0x38] objectForKeyedSubscript:@"watchTaskKey"];
    r16 = [(id)r14 isEqual:r15];
    if (!r16) goto label_0x34e318;
    r17 = [(id)r2 objectForKeyedSubscript:@"watchRequiredSeconds"];
    r18 = [arg0[0x38] objectForKeyedSubscript:@"watchRequiredSeconds"];
    r19 = [(id)r17 isEqual:r18];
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
    r1 = [(id)*(arg0 + 0x38) canRun];
    if (!r1) goto label_0x34e484;
    r2 = hook_or_fn_0x2dba94(r1, arg1, arg2, v30);
    if ((r2 & 1)) goto label_0x34e484;
    r3 = hook_or_fn_0x2dba18(arg0[0x20], arg1, arg2, v30);
    if ((r3 & 1)) goto label_0x34e484;
    r4 = [(id)*(arg0 + 0x38) room];
    r5 = [arg0[0x20] isEqual:r4];
    if (!(r5 & 1)) goto label_0x34e480;
    r6 = [(id)*(arg0 + 0x38) account];
    r7 = [arg0[0x28] isEqual:r6];
    if (!r7) goto label_0x34e484;
    r8 = [(id)*(arg0 + 0x38) automatic];
    r9 = [NSProcessInfo processInfo];
    r10 = [(id)r9 systemUptime];
    r11 = [(id)r8 acceptResponse:arg1 error:arg2 command:arg0[0x30] now:v5];
    if (!r11) goto label_0x34e484;
    r12 = [(id)*(arg0 + 0x38) publishStatus];
    r13 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg2);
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
    r1 = [arg0[0x20] isEqual:@"comment"];
    if (!r1) goto label_0x34ea94;
    r2 = [arg0[0x38] objectForKeyedSubscript:@"body"];
    r3 = [(id)r2 objectForKeyedSubscript:@"content"];
    r4 = [NSThread isMainThread];
    if (!(r4 & 1)) goto label_0x34ed84;
    r5 = hook_or_fn_0x359f98(&local_0xc8, arg1, &local_0x118, arg3);
    r6 = [(id)r5 account];
    r7 = hook_or_fn_0x356d4c(r6, arg1, r6, arg3);
    if (!r7) goto label_0x34edb8;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r8, r6, arg3);
    if (!(r9 & 1)) goto label_0x34edb8;
    r10 = [(id)r3 length];
    if (!r10) goto label_0x34edb8;
    r11 = [(id)r3 length];
    if (((r11 hi 0x1f4) & 1)) goto label_0x34edbc;
    r12 = [(id)r5 account];
    r13 = hook_or_fn_0x358f98(r12, r8, r12, arg3);
    r14 = hook_or_fn_0x353e84(r13, r8, r12, arg3);
    r15 = DY_SDK_CALL(NSProtocolFromString, @"IESLiveCommentService", r8, r12, arg3);
    if (!r15) goto label_0x34f2a0;
    r16 = [NSMutableArray new];
    r17 = hook_or_fn_0x2f751c(r16, @"roomConfig", r12, arg3);
    if (r17) goto label_0x34e6d8;
    r18 = [NSNull null];

label_0x34e6d8: ;
    r19 = hook_or_fn_0x2f751c(@"containerContext");
    if (r19) goto label_0x34e714;
    r20 = [NSNull null];

label_0x34e714: ;
    r21 = [NSArray arrayWithObjects:&local_0x2e8 count:3];
    if (r19) goto label_0x34e738;

label_0x34e738: ;
    if (!(r17 == 0)) goto label_0x34e74c;
    r22 = [(id)r21 countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x300 count:16];
    if (!r22) goto label_0x34e7d8;

label_0x34e774: ;

label_0x34e778: ;
    if ((*v8) == (*v8)) goto label_0x34e788;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x34e788: ;
    r24 = hook_or_fn_0x2f751c(v8[0], @"roomDI");
    if (!r24) goto label_0x34e7b8;
    r25 = [(id)r16 containsObject:r24];
    if ((r25 & 1)) goto label_0x34e7b8;
    r26 = [(id)r16 addObject:r24];
    if ((0 + 1) < r22) goto label_0x34e778;
    r27 = [(id)r21 countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x300 count:16];
    if (r27) goto label_0x34e774;
    r28 = hook_or_fn_0x2f751c(r21, @"attachingDIContext", (v29 - 0xb0), &local_0x300);
    if (!r28) goto label_0x34e8a4;
    r29 = hook_or_fn_0x35a04c(DY_SDK_CALL(NSClassFromString, @"IESLiveDIManager"), @"shared", "@", "");
    if (!r29) goto label_0x34e8a4;
    r30 = DY_SDK_CALL(NSSelectorFromString, @"shared", @"shared", "@", "");
    r31 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"IESLiveDIManager"), r30, "@");
    r32 = hook_or_fn_0x35a04c(r31, @"aDIForContext:", "@", "@");
    if (!r32) goto label_0x34e8a0;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"aDIForContext:", @"aDIForContext:", "@", "@");
    r34 = objc_msgSend(r31, r33, r28);
    if (!r34) goto label_0x34e89c;
    r35 = [(id)r16 containsObject:r34];
    if ((r35 & 1)) goto label_0x34e89c;
    r36 = [(id)r16 addObject:r34];
    r37 = [(id)r16 countByEnumeratingWithState:&local_0x140 objects:&local_0x268 count:16];
    if (!r37) goto label_0x34ea8c;

label_0x34e8cc: ;

label_0x34e8d4: ;
    if ((*v8) == (*v8)) goto label_0x34e8e4;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x34e8e4: ;
    r39 = hook_or_fn_0x2f751c(v8[0], @"roomService");
    if (!r39) goto label_0x34e91c;
    goto label_0x34e938;

label_0x34e91c: ;
    r40 = hook_or_fn_0x2f751c(v8[0], @"getRoomService");
    r41 = hook_or_fn_0x2f7764(r40, @"getRoomService");
    r42 = [(id)r41 isEqual:r41];
    if (!r42) goto label_0x34ea60;
    r43 = [@[@"cacheObjectWithProtocol:", @"objectWithProtocol:"] countByEnumeratingWithState:&local_0x220 objects:&local_0x1a0 count:16];
    if (!r43) goto label_0x34ea60;

label_0x34e988: ;

label_0x34e98c: ;
    if ((*v8) == (*v8)) goto label_0x34e9a4;
    r44 = DY_SDK_CALL(objc_enumerationMutation, @[@"cacheObjectWithProtocol:", @"objectWithProtocol:"]);

label_0x34e9a4: ;
    r45 = hook_or_fn_0x35a04c(v8[0], v8[0], "@", "@");
    if (!r45) goto label_0x34ea3c;
    r46 = DY_SDK_CALL(NSSelectorFromString, v8[0], v8[0], "@", "@");
    r47 = objc_msgSend(v8[0], r46, r15);
    r48 = hook_or_fn_0x2f751c(r47, @"room", r15, "@");
    r49 = hook_or_fn_0x2f7764(r48, @"room", r15, "@");
    if (!r47) goto label_0x34ea2c;
    r50 = [(id)r49 length];
    if (!r50) goto label_0x34ea1c;
    r51 = [(id)r49 isEqual:r15];
    if (!r51) goto label_0x34ea2c;
    goto label_0x34ea30;

label_0x34ea2c: ;
    if (!1) goto label_0x34f28c;
    if ((0 + 1) < r43) goto label_0x34e98c;
    r52 = [@[@"cacheObjectWithProtocol:", @"objectWithProtocol:"] countByEnumeratingWithState:&local_0x220 objects:&local_0x1a0 count:16];
    if (r52) goto label_0x34e988;
    if ((0 + 1) < v0) goto label_0x34e8d4;
    r53 = [(id)r16 countByEnumeratingWithState:&local_0x140 objects:&local_0x268 count:16];
    if (r53) goto label_0x34e8cc;

label_0x34ea8c: ;
    goto label_0x34f290;

label_0x34ea94: ;
    r54 = [(0 + 1)[0x20] isEqual:@"watchHandoff"];
    if (!r54) goto label_0x34eca8;
    r55 = [(id)r54 objectForKeyedSubscript:@"seed"];
    r56 = [(*(0 + 1)) objectForKeyedSubscript:@"body"];
    r57 = hook_or_fn_0x191df0(&local_0xf0, @"body");
    r58 = [(id)r56 objectForKeyedSubscript:@"task_id"];
    r59 = hook_or_fn_0x356ffc(r58, @"task_id");
    r60 = [(id)r56 objectForKeyedSubscript:@"task_activity_id"];
    r61 = hook_or_fn_0x356ffc(r60, @"task_activity_id");
    r62 = [(id)r56 objectForKeyedSubscript:@"watch"];
    r63 = hook_or_fn_0x358858(r62, @"watch");
    r64 = [(id)r63 objectForKeyedSubscript:@"task_time"];
    r65 = [(id)r63 objectForKeyedSubscript:@"report_cycle"];
    r66 = hook_or_fn_0x356d4c(r65, (*v8), @"report_cycle");
    if (!r66) goto label_0x34ee58;
    r67 = [(id)r55 objectForKeyedSubscript:@"roomID"];
    r68 = [(id)r67 isEqual:(*v8)];
    if (!r68) goto label_0x34ef18;
    r69 = [(id)r55 objectForKeyedSubscript:@"activityID"];
    r70 = hook_or_fn_0x356ffc(r69, (*v8), @"activityID");
    if (!r70) goto label_0x34ef24;
    if (!r59) goto label_0x34ef24;
    if (!r61) goto label_0x34ef24;
    r71 = [NSNumber class];
    r72 = DY_SDK_CALL(objc_opt_isKindOfClass, r64, r71, @"activityID");
    if (!(r72 & 1)) goto label_0x34ef20;
    r73 = [NSNumber class];
    r74 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r73, @"activityID");
    if (!(r74 & 1)) goto label_0x34ef20;
    r75 = [(id)r64 doubleValue];
    if (d0 <= 0.0) goto label_0x34ef20;
    r76 = [(id)r64 doubleValue];
    if (d0 hi 86400) goto label_0x34ef20;
    r77 = [(id)r65 doubleValue];
    if (d0 <= 0.0) goto label_0x34ef20;
    r78 = [(id)r65 doubleValue];
    goto label_0x34ef24;

label_0x34eca8: ;
    r79 = [r56[0x20] isEqual:@"shopFans"];
    if (!r79) goto label_0x34ee18;
    r80 = [r56[0x38] objectForKeyedSubscript:@"body"];
    r81 = [(id)r80 objectForKeyedSubscript:@"buttonLabel"];
    r82 = [NSString class];
    r83 = DY_SDK_CALL(objc_opt_isKindOfClass, r81, r82, @"buttonLabel");
    if (!(r83 & 1)) goto label_0x34ee60;
    r84 = [(id)r81 length];
    if (r84 hi 0x80) goto label_0x34ee60;
    r85 = [(id)r81 containsString:@"加入购物粉丝团"];
    if (!(r85 & 1)) goto label_0x34ee60;
    r86 = [r56[0x38] objectForKeyedSubscript:@"body"];
    r87 = [(id)r86 mutableCopy];
    r88 = [(id)r87 removeObjectForKey:@"buttonLabel"];
    r89 = [(id)r81 containsString:@"关注主播"];
    if (!r89) goto label_0x34f1a0;
    r90 = [r56[0x40] objectForKeyedSubscript:@"owner"];
    r91 = [(id)r90 length];
    goto label_0x34f1a4;

label_0x34ed84: ;
    r92 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x300);
    goto label_0x34edf0;

label_0x34edbc: ;
    r93 = hook_or_fn_0x356dbc(7, @"当前直播间或评论口令不可用");
    r94 = [(id)r93 finish:0 error:v3];

label_0x34edf0: ;
    goto label_0x34f178;

label_0x34ee18: ;
    r95 = [r56[0x38] objectForKeyedSubscript:@"seed"];
    r96 = [r56[0x20] isEqual:@"startWatch"];
    if (!(r96 & 1)) goto label_0x34eee0;
    goto label_0x34eee4;

label_0x34ee58: ;
    goto label_0x34ef30;

label_0x34ee60: ;
    r97 = [NSDictionary dictionaryWithObjects:&local_0x190 forKeys:&local_0x180 count:2];
    r98 = [NSError errorWithDomain:@"DY778.SuperLucky.Native" code:202 userInfo:r97];
    return (@selector(iconOnlyMode))(&local_0xf0, 0, r98, 202);
    goto label_0x34f178;

label_0x34eee0: ;

label_0x34eee4: ;
    r99 = [r56[0x38] objectForKeyedSubscript:@"body"];
    r100 = hook_or_fn_0x3591b0(r97, (*v8), r95, r56[0x20]);
    goto label_0x34f178;

label_0x34ef18: ;
    goto label_0x34ef2c;

label_0x34ef20: ;

label_0x34ef30: ;
    if (!0) goto label_0x34f09c;
    r101 = hook_or_fn_0x35a04c(DY_SDK_CALL(NSClassFromString, @"IESECXBridgeEvent"), @"publishEventWithName:params:", "Bc", "@@");
    if (!r101) goto label_0x34f09c;
    r102 = [(id)r99 objectForKeyedSubscript:@"remaining"];
    r103 = [NSNumber class];
    r104 = DY_SDK_CALL(objc_opt_isKindOfClass, r102, r103, @"remaining", "@@");
    r105 = [(id)r64 doubleValue];
    if (!(r104 & 1)) goto label_0x34efb0;
    r106 = [(id)r102 doubleValue];

label_0x34efb0: ;
    r107 = [NSNumber numberWithDouble:d0];
    r108 = [(id)r95 objectForKeyedSubscript:@"activityID"];
    r109 = [NSDictionary dictionaryWithObjects:&local_0x300 forKeys:&local_0x268 count:5];
    r110 = DY_SDK_CALL(NSSelectorFromString, @"publishEventWithName:params:", &local_0x300, &local_0x268);
    r111 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"IESECXBridgeEvent"), r110, @"ecom.lottery.task.time");
    goto label_0x34f0a0;

label_0x34f09c: ;

label_0x34f0a0: ;
    if (!&local_0xf0) goto label_0x34f148;
    r112 = [NSNumber numberWithBool:0];
    r113 = [NSDictionary dictionaryWithObjects:&local_0x1a0 forKeys:(v29 - 0xb0) count:1];
    if (!(0 & 1)) goto label_0x34f0fc;
    goto label_0x34f128;

label_0x34f0fc: ;
    r114 = hook_or_fn_0x356dbc(7, @"官方观看任务计时接口未就绪");
    r115 = hook_or_fn_0x356e44(r114, 0);
    return (&local_0xf0[0x10])(&local_0xf0, r113, r115);
    if ((0 & 1)) goto label_0x34f140;
    if ((*stack_chk_guard) != &local_0xf0[0x10]) goto label_0x34f71c;
    return arg1;

label_0x34f1a0: ;

label_0x34f1a4: ;
    r116 = [r99[0x38] objectForKeyedSubscript:@"seed"];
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
    r122 = [NSNull null];

label_0x34f32c: ;
    if (r121) goto label_0x34f34c;
    r123 = [NSNull null];

label_0x34f34c: ;
    r124 = [NSArray arrayWithObjects:&local_0x220 count:3];
    if (r121) goto label_0x34f37c;

label_0x34f37c: ;
    if (r120) goto label_0x34f384;

label_0x34f384: ;
    r125 = [(id)r124 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x300 count:16];
    if (!r125) goto label_0x34f460;

label_0x34f3a4: ;

label_0x34f3ac: ;
    if ((*v8) == (*v8)) goto label_0x34f3bc;
    r126 = DY_SDK_CALL(objc_enumerationMutation, r124);

label_0x34f3bc: ;
    r127 = [@[@"commentForbidden", @"isBanned", @"isForbidden", @"disableComment", @"disableInputComment"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x268 count:16];
    if (!r127) goto label_0x34f440;

label_0x34f3ec: ;

label_0x34f3f0: ;
    if ((*v8) == (*v8)) goto label_0x34f400;
    r128 = DY_SDK_CALL(objc_enumerationMutation, @[@"commentForbidden", @"isBanned", @"isForbidden", @"disableComment", @"disableInputComment"]);

label_0x34f400: ;
    r129 = hook_or_fn_0x2f751c(v8[0], v8[0]);
    r130 = [(id)r129 boolValue];
    if (r130) goto label_0x34f4bc;
    if ((0 + 1) < r127) goto label_0x34f3f0;
    r131 = [@[@"commentForbidden", @"isBanned", @"isForbidden", @"disableComment", @"disableInputComment"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x268 count:16];
    if (r131) goto label_0x34f3ec;

label_0x34f440: ;
    if ((0 + 1) < v0) goto label_0x34f3ac;
    r132 = [(id)r124 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x300 count:16];
    if (r132) goto label_0x34f3a4;
    r133 = [(id)r59 viewIfLoaded];
    r134 = hook_or_fn_0x35a2dc(r133, &local_0x2e8, &local_0x1a0, &local_0x300);
    if (!(r134 & 1)) goto label_0x34f4e8;
    goto label_0x34f508;

label_0x34f498: ;
    r135 = hook_or_fn_0x356dbc(8, @"本场评论服务尚未就绪");
    r136 = [(id)r64 finish:0 error:r135];
    goto label_0x34f6fc;

label_0x34f4bc: ;
    r137 = hook_or_fn_0x356dbc(9, @"本场限制评论，已跳过口令");
    r138 = [(id)r64 finish:0 error:r137];
    goto label_0x34f6f4;

label_0x34f4e8: ;
    r139 = hook_or_fn_0x2f751c(0, @"isFirstResponder");
    r140 = [(id)r139 boolValue];

label_0x34f508: ;
    r141 = hook_or_fn_0x2f751c(r120, @"keyboardShown");
    r142 = [(id)r141 boolValue];
    r143 = hook_or_fn_0x2f751c(r120, @"commentContext");
    r144 = hook_or_fn_0x2f751c(r143, @"plainText");
    if (!(v8 & 1)) goto label_0x34f570;
    goto label_0x34f5d8;

label_0x34f570: ;
    if (!r144) goto label_0x34f5c0;
    r145 = [NSNull null];
    if (r144 == r145) goto label_0x34f5c8;
    r146 = [NSString class];
    r147 = DY_SDK_CALL(objc_opt_isKindOfClass, r144, r146);
    if (!(r147 & 1)) goto label_0x34f5d0;
    r148 = [(id)r144 length];
    if (!r148) goto label_0x34f5c8;
    r149 = [(id)r144 isEqual:v8];
    goto label_0x34f5d4;

label_0x34f5c0: ;
    goto label_0x34f5d8;

label_0x34f5c8: ;
    goto label_0x34f5d4;

label_0x34f5d0: ;
    if ((r134 & 1)) goto label_0x34f5f4;
    if (!1) goto label_0x34f620;
    r150 = hook_or_fn_0x356dbc(10, @"正在编辑评论，已保留草稿");
    r151 = [(id)r64 finish:0 error:r150];
    goto label_0x34f6f0;

label_0x34f620: ;
    r152 = [(id)r64 setKeeper:0];
    r153 = [(id)r64 account];
    r154 = hook_or_fn_0x356d4c(r153, r153);
    if (!(r154 & 1)) goto label_0x34f6cc;
    r155 = [(id)r64 setStarted:1];
    r156 = DY_SDK_CALL(NSSelectorFromString, @"sendComment:enterSource:requestSource:trackParams:completion:", 1);
    r157 = objc_msgSend(0, r156, v8);
    goto label_0x34f6e4;
    r158 = hook_or_fn_0x356dbc(2, @"直播间或账号已切换", v8, 42);
    r159 = [(id)r64 finish:0 error:r158];

label_0x34f704: ;

label_0x34f708: ;
    r160 = hook_or_fn_0x353f40(r93);
    if (!0) goto label_0x34ede4;
    r161 = DY_SDK_CALL(objc_exception_rethrow, r160);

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
    r162 = DY_SDK_CALL(objc_end_catch);
    goto label_0x34f834;
    if (!w1) goto label_0x34f830;
    r163 = DY_SDK_CALL(objc_terminate, r162);
    goto label_0x34f7c8;
    r164 = __Block_object_dispose(&local_0x300, 8);
    goto label_0x34f834;
    if (!8) goto label_0x34f834;

label_0x34f78c: ;
    goto label_0x34f7d4;
    goto label_0x34f7c8;
    goto label_0x34f7c8;
    if (w1 != 1) goto label_0x34f834;
    r165 = DY_SDK_CALL(objc_begin_catch, v0);
    r166 = DY_SDK_CALL(objc_end_catch, r165);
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
    r167 = DY_SDK_CALL(objc_begin_catch, v0);
    r168 = hook_or_fn_0x356dbc(8, @"评论接口暂不可用");
    r169 = [(id)r64 finish:0 error:r168];
    r170 = DY_SDK_CALL(objc_end_catch, r167, @"评论接口暂不可用", 0, r168);
    goto label_0x34f704;
    if (!@"评论接口暂不可用") goto label_0x34f834;
    r171 = DY_SDK_CALL(objc_end_catch, r170, @"评论接口暂不可用", 0, r168);
    r172 = DY_SDK_CALL(objc_begin_catch, r170, @"评论接口暂不可用", 0, r168);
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
    r1 = [NSNumber numberWithBool:arg1];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r3 = (arg0[0x20][0x10])(arg0[0x20], r2, arg2, &local_0x8);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x34f8c8;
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
    r2 = [arg0[0x20] isEqual:r1];
    if (!(r2 & 1)) goto label_0x34fd80;
    r3 = hook_or_fn_0x2f7764(r2, arg1, r1, v30);
    r4 = [arg0[0x20] isEqual:r3];
    if (!(r4 & 1)) goto label_0x34fd84;
    r5 = [(id)arg1 objectForKeyedSubscript:@"status_code"];
    if (arg2) goto label_0x34fe00;
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"status_code", v30);
    if (!(r7 & 1)) goto label_0x34fe00;
    r8 = [(id)r5 doubleValue];
    if (d0 != 0.0) goto label_0x34fe00;
    if (arg0[0x50] != 1) goto label_0x34fe24;
    r9 = [arg0[0x30] viewIfLoaded];
    r10 = [arg0[0x38] objectForKeyedSubscript:@"owner"];
    r11 = [NSThread isMainThread];
    if (!r11) goto label_0x34fe34;
    r12 = UIApplication.sharedApplication;
    r13 = [(id)r12 applicationState];
    if (r13) goto label_0x34fe30;
    r14 = [(id)r9 window];
    if (!r14) goto label_0x34fe2c;
    r15 = [(id)r10 length];
    if (!r15) goto label_0x34fe2c;
    r16 = [(id)r10 length];
    if (r16 hi 64) goto label_0x34fe34;
    r17 = [NSMutableArray arrayWithObject:r9];
    r18 = [NSMutableArray new];
    r19 = [(id)r17 count];
    if (0 >= r19) goto label_0x34fea8;
    if (0 >= 0x708) goto label_0x34fea8;
    r20 = [(id)r17 objectAtIndex:0];
    r21 = hook_or_fn_0x35a704(r20, r6, 0, v30);
    if (!(r21 & 1)) goto label_0x34fd50;
    r22 = [(id)r20 subviews];
    r23 = [(id)r17 addObjectsFromArray:((r22 == 0) ? NSArray0__struct : r22)];
    r24 = DY_SDK_CALL(object_getClass, r20, r6, ((r22 == 0) ? NSArray0__struct : r22), v30);
    r25 = DY_SDK_CALL(NSStringFromClass, r24, r6, ((r22 == 0) ? NSArray0__struct : r22), v30);
    r26 = [(id)r25 containsString:@"IESLiveRoomProfileFollowButton"];
    if ((r26 & 1)) goto label_0x34faec;
    r27 = [(id)r25 containsString:@"IESLiveECRoomProfileFollowButton"];
    if (!(r27 & 1)) goto label_0x34fd64;

label_0x34faf0: ;
    r28 = hook_or_fn_0x35ae00(r20, @"viewModel");
    r29 = hook_or_fn_0x35ae00(r28, @"currentOwner");
    r30 = [@[@"idStr", @"id_p", @"userID", @"id_str", @"id"] countByEnumeratingWithState:&local_0x50 objects:&local_0xb0 count:16];
    if (!r30) goto label_0x34fc4c;

label_0x34fb4c: ;
    if ((*v8) == (*v8)) goto label_0x34fb68;
    r31 = DY_SDK_CALL(objc_enumerationMutation, @[@"idStr", @"id_p", @"userID", @"id_str", @"id"]);

label_0x34fb68: ;
    r32 = hook_or_fn_0x35ae00(r29, v8[0]);
    r33 = [NSString class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33);
    if (!(r34 & 1)) goto label_0x34fbb8;
    r35 = [(id)r32 length];
    goto label_0x34fc0c;

label_0x34fbb8: ;
    r36 = [NSNumber class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r36);
    if (!(r37 & 1)) goto label_0x34fc0c;
    r38 = [(id)r32 stringValue];
    r39 = [(id)r38 length];
    if (r39 hi 64) goto label_0x34fc08;
    r40 = [(id)r32 stringValue];
    r41 = [(id)r40 length];
    if (r41) goto label_0x34fc54;
    if ((0 + 1) < r30) goto label_0x34fb54;
    r42 = [@[@"idStr", @"id_p", @"userID", @"id_str", @"id"] countByEnumeratingWithState:&local_0x50 objects:&local_0xb0 count:16];
    if (r42) goto label_0x34fb4c;
    goto label_0x34fc54;

label_0x34fc4c: ;

label_0x34fc54: ;
    r43 = [@"" isEqual:r10];
    if (!(r43 & 1)) goto label_0x34fd44;
    r44 = hook_or_fn_0x35ae90(r28, @"isFollowed", @"B", NSArray0__struct);
    if (!r44) goto label_0x34fca4;
    r45 = DY_SDK_CALL(NSSelectorFromString, @"isFollowed", @"isFollowed", @"B", NSArray0__struct);
    r46 = objc_msgSend(r28, r45, @"B");
    if (!(r46 & 1)) goto label_0x34fca4;
    goto label_0x34fd44;

label_0x34fca4: ;
    r47 = hook_or_fn_0x35ae00(r20, @"actionButton");
    r48 = [UIButton class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r48);
    if (!(r49 & 1)) goto label_0x34fd40;
    r50 = hook_or_fn_0x35a704(r47, r9);
    if (!r50) goto label_0x34fd40;
    r51 = [(id)r47 isEnabled];
    if (!r51) goto label_0x34fd40;
    r52 = hook_or_fn_0x35aaf0(r47, 64);
    if (!(r52 & 1)) goto label_0x34fd40;
    r53 = hook_or_fn_0x35a868(r47, 64);
    r54 = [(id)r53 isEqual:@"关注"];
    if ((r54 & 1)) goto label_0x34fd38;
    r55 = [(id)r53 isEqual:@"关注主播"];
    if (!(r55 & 1)) goto label_0x34fd3c;
    r56 = [(id)r18 addObject:r47];
    goto label_0x34fa4c;

label_0x34fd64: ;
    r57 = [(id)r47 containsString:@"IESLiveLifeRoomProfileFollowButton"];
    if (r57) goto label_0x34faf0;
    goto label_0x34fd50;

label_0x34fd84: ;
    r58 = [NSDictionary dictionaryWithObjects:&local_0xa0 forKeys:&local_0x90 count:2];
    r59 = [NSError errorWithDomain:@"DY778.SuperLucky.Native" code:2 userInfo:r58];
    return (@selector(iconOnlyMode))(arg0[0x40], 0, r59, 2);
    goto label_0x34fe0c;

label_0x34fe00: ;
    return (arg0[0x40][0x40][0x10])(arg0[0x40][0x40], arg1, arg2);
    if ((*stack_chk_guard) != arg0[0x40][0x40][0x10]) goto label_0x34ff08;
    return arg1;

label_0x34fe24: ;
    goto label_0x34fe48;

label_0x34fe34: ;
    r60 = [(id)arg1 mutableCopy];
    r61 = [(id)r60 setObject:kCFBooleanTrue forKeyedSubscript:@"taskAcknowledged"];
    r62 = [(id)r60 setObject:((0 == 2) ? @"dispatched" : ((0 == 1) ? @"already" : @"unavailable")) forKeyedSubscript:@"followAction"];
    return (arg0[0x40][0x40][0x10])(arg0[0x40][0x40], r60, 0, @"followAction");
    goto label_0x34fe08;
    r63 = [(id)r17 count];
    if (r63 hi 0x707) goto label_0x34fec0;
    r64 = [(id)r18 count];
    if (r64 ls 1) goto label_0x34fed0;

label_0x34fec0: ;
    goto label_0x34fe38;
    r65 = [(id)r18 count];
    if (!r65) goto label_0x34fefc;
    r66 = [(id)r18 firstObject];
    r67 = [(id)r66 sendActionsForControlEvents:64];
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
    r68 = DY_SDK_CALL(objc_begin_catch);
    r69 = DY_SDK_CALL(objc_end_catch, r68);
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
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x34ff78..0x34ffd0]
DYVal hook_or_fn_0x34ff78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x34ffc0;
    r1 = [(id)*(arg0 + 0x20) actionTimer];
    if (r1 != arg1) goto label_0x34ffc0;
    r2 = [(id)*(arg0 + 0x20) setActionTimer:0];
    r3 = [(id)*(arg0 + 0x20) tick];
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
    r1 = [(id)*(arg0 + 0x30) room];
    r2 = [arg0[0x20] isEqual:r1];
    if (!r2) goto label_0x35015c;
    r3 = [(id)*(arg0 + 0x30) account];
    r4 = [arg0[0x28] isEqual:r3];
    if (!r4) goto label_0x350158;
    r5 = hook_or_fn_0x191df0(r4, v30, r3, arg3);
    r6 = [arg0[0x28] isEqual:((r5 == 0) ? @"" : r5)];
    if (!r6) goto label_0x350154;
    r7 = [(id)*(arg0 + 0x30) host];
    r8 = hook_or_fn_0x2f7764(r7, v30, ((r5 == 0) ? @"" : r5), arg3);
    r9 = [arg0[0x20] isEqual:r8];
    if (!r9) goto label_0x350160;
    r10 = [(id)*(arg0 + 0x30) displayState];
    r11 = [(id)r10 objectForKeyedSubscript:@"detail"];
    if (r11) goto label_0x35011c;
    r12 = [(id)*(arg0 + 0x30) lastTexts];
    r13 = hook_or_fn_0x34e090(r12, @"团购福袋", @"detail", arg3);
    if (!r13) goto label_0x350120;
    r14 = [(id)r10 mutableCopy];
    r15 = [(id)r14 setObject:@"团购福袋" forKeyedSubscript:@"title"];
    r16 = [(id)r14 setObject:@"已发现团购福袋，尚未取得可自动参与的活动数据；可从直播间原有福袋入口查看。" forKeyedSubscript:@"statusText"];

label_0x35011c: ;

label_0x350120: ;
    r17 = [(id)*(arg0 + 0x30) roomTitle];
    goto label_0x35017c;

label_0x350160: ;

label_0x35017c: ;
    r18 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    if (!0) goto label_0x3501a0;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3501bc;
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
    r1 = [(id)*(arg0 + 0x20) panel];
    if (r1 != *(arg0 + 0x28)) goto label_0x35020c;
    r2 = [(id)*(arg0 + 0x20) setPanel:0];
    r3 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);

label_0x35020c: ;
    return (DYVal)DYVal();
}

// [0x350220..0x350240]
DYVal hook_or_fn_0x350220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x3502a4..0x3502c8]
DYVal hook_or_fn_0x3502a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88edb8 = r1;
    return g_data_0x88edb8;
}

// [0x3502c8..0x350468] // Refs: IESLiveLotteryFragment, NSMethodSignature, NSThread
DYVal hook_or_fn_0x3502c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x35037c;
    if (g_data_0x88ee00) goto label_0x3503b0;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"setHybridLotteryPanel:", arg1, arg2, arg3);
    r3 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveLotteryFragment"), r2, arg2, arg3);
    if (!r3) goto label_0x35039c;
    r4 = DY_SDK_CALL(method_getTypeEncoding, r3, r2, arg2, arg3);
    r5 = [NSMethodSignature signatureWithObjCTypes:r4];
    r6 = [(id)r5 methodReturnType];
    if ((*r6) != 0x76) goto label_0x350390;
    r7 = [(id)r5 numberOfArguments];
    if (r7 != 3) goto label_0x350390;
    r8 = [(id)r5 getArgumentTypeAtIndex:2];
    if ((*r8) != 64) goto label_0x350390;
    r9 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"IESLiveLotteryFragment"), r2, &hook_or_fn_0x356b14, 0x88ee00);
    goto label_0x350394;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x3509e0, &hook_or_fn_0x356b14, 0x88ee00);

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
    return DY_SDK_CALL(dispatch_once, 0x88ede8, __global_block_0x350738);

label_0x35037c: ;
label_0x350394: ;
    return (DYVal)DYVal();
}

// [0x350468..0x3504b8] // Refs: DY778SLCoordinator
DYVal hook_or_fn_0x350468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88edc8)(arg0, arg1, arg2, arg3);
    r2 = [DY778SLCoordinator shared];
    r3 = [(id)r2 activate:arg0];
    return r2;
}

// [0x3504b8..0x35063c] // Refs: IESLiveAudienceViewController, NSMethodSignature, NSString
DYVal hook_or_fn_0x3504b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal w1;
    if ((*arg3)) goto label_0x350628;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg0, arg1, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController")) goto label_0x3505f4;
    r2 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController"), r1, arg2, arg3);
    if (!r2) goto label_0x3505f4;
    r3 = DY_SDK_CALL(method_getTypeEncoding, r2, r1, arg2, arg3);
    r4 = [NSMethodSignature signatureWithObjCTypes:r3];
    r5 = [(id)r4 methodReturnType];
    r6 = hook_or_fn_0x3508ec(r5, @"v", r3, arg3);
    if (!r6) goto label_0x3505a4;
    r7 = [(id)r4 numberOfArguments];
    r8 = [(id)arg1 count];
    if (r7 != (r8 + 2)) goto label_0x3505a4;
    r9 = [(id)arg1 count];
    if (0 >= r9) goto label_0x3505bc;
    r10 = [(id)r4 getArgumentTypeAtIndex:(0 + 2)];
    r11 = [(id)arg1 objectAtIndexedSubscript:((0 + 2) - 2)];
    r12 = hook_or_fn_0x3508ec(r10, r11, ((0 + 2) - 2), arg3);
    if ((r12 & 1)) goto label_0x350558;

label_0x3505b0: ;
    goto label_0x3505fc;
    r13 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController"), r1, arg2, 0);
    goto label_0x3505b0;
    goto label_0x3505dc;

label_0x3505dc: ;
    if (w1 != 1) goto label_0x350638;
    r14 = DY_SDK_CALL(objc_begin_catch);
    r15 = DY_SDK_CALL(objc_end_catch, r14);

label_0x3505fc: ;
    r16 = [NSString stringWithFormat:@"超级福袋 / %@.%@"];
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
    r1 = [super init];
    if (!r1) goto label_0x34a770;
    r2 = [DY778SLAuto new];
    *(r1 + 0x58) = r2;
    r3 = [NSMutableSet new];
    *(r1 + 0x68) = r3;
    r4 = [NSMutableOrderedSet new];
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
    r1 = [v0[0x58] snapshot];

label_0x34a7ac: ;
    return r1;
}

// [0x34a7b8..0x34a848]
- (void)clearState {
    DYVal r1, r2, r3;
    DYVal v5;
    *(self + 0x60) = 0;
    r1 = [NSProcessInfo processInfo];
    r2 = [(id)r1 systemUptime];
    r3 = [self[0x58] observeViewingAccount:0 room:0 watching:0 now:v5];
    *(self + 0x88) = (self[0x88] + 1);
    *(self + 0x70) = 0;
    *(self + 0x48) = /* weak */ 0;
    *(self + 0x50) = /* weak */ 0;
    *(self + 0x80) = 0;
    *(self + 0x90) = 0;
    [self[0x78] removeAllObjects];
    return;
}

// [0x34a848..0x34a9d8]
- (void)activate:(id)activate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x34a9bc;
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, activate, r2, activate);
    if (!(r3 & 1)) goto label_0x34a9bc;
    r4 = hook_or_fn_0x2f7764(activate, r2, activate);
    r5 = hook_or_fn_0x191df0(r4, r2, activate);
    r6 = [(id)r4 length];
    if (!r6) goto label_0x34a8c0;
    r7 = [self[0x18] isEqual:r4];
    if (!r7) goto label_0x34a8f0;
    r8 = [((r5 == 0) ? @"" : r5) length];
    if (!r8) goto label_0x34a8d4;
    r9 = [self[0x20] isEqual:((r5 == 0) ? @"" : r5)];
    if (!r9) goto label_0x34a8f0;
    if (!*(self + 16)) goto label_0x34a8e4;
    goto label_0x34a900;

label_0x34a8e4: ;
    r10 = [self[0x18] length];
    if (!r10) goto label_0x34a900;

label_0x34a8f0: ;
    r11 = [self pauseAutomatic];
    r12 = [self clearState];

label_0x34a900: ;
    *(self + 16) = /* weak */ activate;
    r13 = [(id)r4 length];
    if (!r13) goto label_0x34a918;
    *(self + 0x18) = r4;
    r14 = [((r5 == 0) ? @"" : r5) length];
    if (!r14) goto label_0x34a928;
    *(self + 0x20) = ((r5 == 0) ? @"" : r5);

label_0x34a928: ;
    *(self + 0x8) = 1;
    r15 = [self tick];
    if (self[0x28]) goto label_0x34a9b4;
    *&local_0x28 = /* weak */ self;
    r16 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    *(self + 0x28) = r16;
    r17 = [NSRunLoop mainRunLoop];
    r18 = [(id)r17 addTimer:self[0x28] forMode:(*NSRunLoopCommonModes)];
    return;
    goto label_0x34a9cc;
    r19 = __Unwind_Resume(activate, &local_0x28, self[0x28], (*NSRunLoopCommonModes));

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
    r3 = [self pauseAutomatic];
    *(self + 0x8) = 0;
    r4 = [self[0x38] setHidden:1];
    r5 = [(id)*(self + 0x40) refresh];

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
    r1 = [self pauseAutomatic];
    r2 = [self clearState];
    *(self + 0x8) = 0;
    *(self + 16) = /* weak */ 0;
    *(self + 0x18) = 0;
    r3 = [self[0x38] setHidden:1];
    r4 = [self[0x28] invalidate];
    *(self + 0x28) = 0;
    r5 = [(id)*(self + 0x40) refresh];
    return;
}

// [0x34aab4..0x34aae4]
- (BOOL)canRun {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"superLucky.enabled");
    if (!r1) goto label_0x34aadc;
    return [self isViewing];

label_0x34aadc: ;
    return v0;
}

// [0x34aae4..0x34ac7c]
- (BOOL)isViewing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = [(id)*(self + 16) viewIfLoaded];
    r2 = hook_or_fn_0x34d9ec(r1, v30);
    if (!(r2 & 1)) goto label_0x34ab24;
    goto label_0x34ab88;
    r3 = [(id)*(self + 0x40) viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x34ab78;
    r5 = hook_or_fn_0x2e337c(*(self + 0x40), *(self + 16));
    goto label_0x34ab7c;

label_0x34ab78: ;
    if (self[0x8] != 1) goto label_0x34abdc;
    r6 = [self[0x18] length];
    if (!r6) goto label_0x34abdc;
    r7 = UIApplication.sharedApplication;
    r8 = [(id)r7 applicationState];
    if ((r8 == 0) != 1) goto label_0x34abe4;
    r9 = [(id)*(self + 16) isBeingDismissed];
    if (!(r9 & 1)) goto label_0x34abec;
    goto label_0x34ac68;

label_0x34abdc: ;
    goto label_0x34ac70;

label_0x34abe4: ;
    goto label_0x34ac6c;
    r10 = [(id)*(0 + 16) isMovingFromParentViewController];
    if ((r10 & 1)) goto label_0x34ac08;
    r11 = hook_or_fn_0x2dad14(0[0x18]);
    if (!(r11 & 1)) goto label_0x34ac10;

label_0x34ac08: ;
    goto label_0x34ac64;

label_0x34ac10: ;
    r12 = hook_or_fn_0x2f7764(*(0 + 16));
    r13 = [0[0x18] isEqual:r12];
    if (!r13) goto label_0x34ac58;
    r14 = hook_or_fn_0x191df0(r13, r12);
    r15 = [0[0x20] isEqual:((r14 == 0) ? @"" : r14)];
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
    r2 = [NSThread isMainThread];
    if (!*(self + 16)) goto label_0x34ae44;
    if (!r2) goto label_0x34ae44;
    r3 = [DY778SLCoordinator shared];
    r4 = [(id)r3 panel];
    r5 = [(id)r4 viewIfLoaded];
    r6 = [(id)r5 window];
    if (r6) goto label_0x34ae40;
    r7 = [DY778SLPanel new];
    r8 = [(id)r3 setPanel:r7];
    *(v29 - 0x68) = /* weak */ r7;
    r9 = [(id)r3 room];
    r10 = [(id)r9 copy];
    r11 = [(id)r3 account];
    r12 = [(id)r11 copy];
    *&local_0x70 = /* weak */ r3;
    r13 = [(id)r7 setSnapshotProvider:&local_0x38];
    r14 = [(id)r7 setDismissed:&local_0x8];
    r15 = [(id)r7 setModalPresentationStyle:5];
    r16 = [(id)r7 setModalTransitionStyle:2];
    r17 = [(id)r3 host];
    r18 = hook_or_fn_0x2e3308(r7, r17, 2);
    r19 = [(id)*(self + 16) presentViewController:r7 animated:1 completion:0];
    r20 = [(id)r3 tick];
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
    r1 = [self[0x30] invalidate];
    *(self + 0x30) = 0;
    r2 = [NSProcessInfo processInfo];
    r3 = [(id)r2 systemUptime];
    r4 = [self[0x58] observeViewingAccount:v21 room:v22 watching:0 now:v5];
    r5 = [NSProcessInfo processInfo];
    r6 = [(id)r5 systemUptime];
    r7 = [self[0x58] synchronizeAccount:v21 room:self seed:0 active:0 now:v6];
    return;
}

// [0x34af20..0x34b044]
- (void)scheduleAutomatic {
    DYVal r1, r2, r3, r4, r5, r7, r8, r9, r10, r11, r12, tmp6;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30, v4, v8, v9;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self[0x30] invalidate];
    *(self + 0x30) = 0;
    r2 = [self[0x58] nextWakeTime];
    r3 = [self canRun];
    if (!r3) goto label_0x34b02c;
    r4 = hook_or_fn_0x2dba94(r3, v30);
    if ((r4 & 1)) goto label_0x34b02c;
    r5 = hook_or_fn_0x2dba18(self[0x18], v30);
    if ((r5 & 1)) goto label_0x34b02c;
    tmp6 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((v8 <= 0x7ff0000000000000) ? tmp6 : (0 + 1)) & 1)) goto label_0x34b02c;
    r7 = [NSProcessInfo processInfo];
    r8 = [(id)r7 systemUptime];
    if ((d8 - d0) >= 1) goto label_0x34b02c;
    *&local_0x28 = /* weak */ self;
    r9 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    *(self + 0x30) = r9;
    r10 = [NSRunLoop mainRunLoop];
    r11 = [(id)r10 addTimer:self[0x30] forMode:(*NSRunLoopCommonModes)];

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
    r1 = [self canRun];
    if (!r1) goto label_0x34b088;
    r2 = hook_or_fn_0x2dba94(r1, v30);
    if (!(r2 & 1)) goto label_0x34b168;

label_0x34b088: ;
    r3 = [NSProcessInfo processInfo];
    r4 = [(id)r3 systemUptime];
    if (!*(self + 16)) goto label_0x34b970;
    if (!0) goto label_0x34b970;
    r5 = hook_or_fn_0x356f18(*(self + 16), self[0x18]);
    if (!r5) goto label_0x34b934;
    r6 = [NSMutableArray new];
    r7 = hook_or_fn_0x358b14(r6, *(self + 0x48), *(self + 16), self[0x18]);
    r8 = hook_or_fn_0x358c20(*(self + 16), self[0x18], *(self + 16), self[0x18]);
    r9 = hook_or_fn_0x3570cc(r8, @"shortTouchAreaConfig", *(self + 16), self[0x18]);
    r10 = hook_or_fn_0x3570cc(r9, @"elements", *(self + 16), self[0x18]);
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, *(self + 16), self[0x18]);
    if (!(r12 & 1)) goto label_0x34b180;
    goto label_0x34b19c;

label_0x34b168: ;
    r13 = hook_or_fn_0x2dba18(self[0x18]);
    goto label_0x34b08c;

label_0x34b180: ;
    r14 = hook_or_fn_0x3570cc(r10, @"_dictionary");
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x34b248;
    r17 = [(id)r14 count];
    if (r17 hi 0x80) goto label_0x34b248;
    r18 = [(id)r14 allValues];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x240 objects:(v29 - 0x100) count:16];
    if (!r19) goto label_0x34b240;

label_0x34b1f0: ;

label_0x34b1f4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x34b204;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x34b204: ;
    r21 = hook_or_fn_0x358890(v8[0]);
    r22 = hook_or_fn_0x358e68(r6, r21, self[0x18]);
    if ((0 + 1) < r19) goto label_0x34b1f4;
    r23 = [(id)r18 countByEnumeratingWithState:&local_0x240 objects:(v29 - 0x100) count:16];
    if (r23) goto label_0x34b1f0;

label_0x34b248: ;
    r24 = [NSMutableArray new];
    r25 = hook_or_fn_0x3570cc(*(self + 16), @"componentLoader");
    r26 = hook_or_fn_0x3570cc(r25, @"realLoader");
    if (r26) goto label_0x34b2a0;
    r27 = [NSNull null];

label_0x34b2a0: ;
    r28 = hook_or_fn_0x3570cc(*(self + 16), @"componentLoader");
    if (r28) goto label_0x34b2dc;
    r29 = [NSNull null];

label_0x34b2dc: ;
    r30 = hook_or_fn_0x3570cc(*(self + 16), @"componentProcess");
    r31 = hook_or_fn_0x3570cc(r30, @"componentLoader");
    if (r31) goto label_0x34b328;
    r32 = [NSNull null];

label_0x34b328: ;
    r33 = hook_or_fn_0x3570cc(*(self + 16), @"componentProcess");
    r34 = hook_or_fn_0x3570cc(r33, @"componentLoader");
    r35 = hook_or_fn_0x3570cc(r34, @"realLoader");
    if (r35) goto label_0x34b388;
    r36 = [NSNull null];

label_0x34b388: ;
    r37 = [NSArray arrayWithObjects:&local_0x480 count:4];
    if (r35) goto label_0x34b3b4;

label_0x34b3b4: ;
    if (!(r31 == 0)) goto label_0x34b3d0;

label_0x34b3d0: ;
    if (!(r28 == 0)) goto label_0x34b3e8;

label_0x34b3e8: ;
    if (!(r26 == 0)) goto label_0x34b3fc;
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x200 objects:&local_0x4a0 count:16];
    if (!r38) goto label_0x34b4e4;

label_0x34b428: ;

label_0x34b430: ;
    if ((*v8) == (*v8)) goto label_0x34b440;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x34b440: ;
    r40 = [@[@"components", @"componentMaps"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x400 count:16];
    if (!r40) goto label_0x34b4c0;

label_0x34b464: ;

label_0x34b468: ;
    if ((*v8) == (*v8)) goto label_0x34b478;
    r41 = DY_SDK_CALL(objc_enumerationMutation, @[@"components", @"componentMaps"]);

label_0x34b478: ;
    r42 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    if (!r42) goto label_0x34b4a0;
    r43 = [(id)r24 addObject:r42];
    if ((0 + 1) < r40) goto label_0x34b468;
    r44 = [@[@"components", @"componentMaps"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x400 count:16];
    if (r44) goto label_0x34b464;

label_0x34b4c0: ;
    if ((0 + 1) < r38) goto label_0x34b430;
    r45 = [(id)r37 countByEnumeratingWithState:&local_0x200 objects:&local_0x4a0 count:16];
    if (r45) goto label_0x34b428;
    r46 = [NSHashTable hashTableWithOptions:512];
    r47 = [(id)r24 count];
    if (!r47) goto label_0x34b888;
    if (!512) goto label_0x34b888;
    r48 = [(id)r24 lastObject];
    r49 = [(id)r24 removeLastObject];
    r50 = [(id)r46 containsObject:r48];
    if (!(r50 & 1)) goto label_0x34b564;
    goto label_0x34b514;

label_0x34b564: ;
    r51 = [(id)r46 addObject:r48];
    r52 = [NSDictionary class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r52, r48);
    if (!(r53 & 1)) goto label_0x34b5c4;
    r54 = [(id)r48 count];
    if (r54 hi 0x80) goto label_0x34b550;
    r55 = [(id)r24 count];
    r56 = [(id)r48 count];
    if ((r56 + r55) hi 0x200) goto label_0x34b550;
    r57 = [(id)r48 allValues];
    r58 = [(id)r24 addObjectsFromArray:r57];
    goto label_0x34b880;
    r59 = [NSArray class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r59, r57);
    if (!(r60 & 1)) goto label_0x34b60c;
    r61 = [(id)r48 count];
    if (r61 hi 0x80) goto label_0x34b550;
    r62 = [(id)r24 count];
    r63 = [(id)r48 count];
    if ((r63 + r62) hi 0x200) goto label_0x34b550;
    r64 = [(id)r24 addObjectsFromArray:r48];
    goto label_0x34b550;

label_0x34b60c: ;
    r65 = DY_SDK_CALL(object_getClass, r48);
    r66 = DY_SDK_CALL(NSStringFromClass, r65);
    r67 = [(id)r66 containsString:@"ConfigurableShortTouchFragment"];
    if (!r67) goto label_0x34b550;
    r68 = hook_or_fn_0x3570cc(r48, @"store", @"ConfigurableShortTouchFragment");
    r69 = hook_or_fn_0x2f7764(r68, @"store", @"ConfigurableShortTouchFragment");
    r70 = [(id)r69 isEqual:self[0x18]];
    if (!(r70 & 1)) goto label_0x34b87c;
    r71 = [@[@"views", @"lazyViews"] countByEnumeratingWithState:&local_0x180 objects:&local_0x380 count:16];
    if (!r71) goto label_0x34b7bc;

label_0x34b69c: ;

label_0x34b6a0: ;
    if ((*v8) == (*v8)) goto label_0x34b6b8;
    r72 = DY_SDK_CALL(objc_enumerationMutation, @[@"views", @"lazyViews"]);

label_0x34b6b8: ;
    r73 = hook_or_fn_0x3570cc(r48, v8[0]);
    r74 = [NSDictionary class];
    r75 = DY_SDK_CALL(objc_opt_isKindOfClass, r73, r74);
    if (!(r75 & 1)) goto label_0x34b788;
    r76 = [(id)r73 count];
    if (r76 hi 0x80) goto label_0x34b788;
    r77 = [(id)r73 allValues];
    r78 = [(id)r77 countByEnumeratingWithState:&local_0x140 objects:&local_0x300 count:16];
    if (!r78) goto label_0x34b784;

label_0x34b724: ;

label_0x34b728: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x34b738;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r77);

label_0x34b738: ;
    r80 = hook_or_fn_0x358b14(r6, v8[0], *(self + 16), self[0x18]);
    r81 = hook_or_fn_0x3570cc(v8[0], @"view", *(self + 16), self[0x18]);
    r82 = hook_or_fn_0x358b14(r6, r81, *(self + 16), self[0x18]);
    if ((0 + 1) < r78) goto label_0x34b728;
    r83 = [(id)r77 countByEnumeratingWithState:&local_0x140 objects:&local_0x300 count:16];
    if (r83) goto label_0x34b724;
    if ((0 + 1) < r71) goto label_0x34b6a0;
    r84 = [@[@"views", @"lazyViews"] countByEnumeratingWithState:&local_0x180 objects:&local_0x380 count:16];
    if (r84) goto label_0x34b69c;

label_0x34b7bc: ;
    r85 = hook_or_fn_0x3570cc(r48, @"items");
    r86 = [NSDictionary class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r86);
    if (!(r87 & 1)) goto label_0x34b878;
    r88 = [(id)r85 count];
    if (r88 hi 0x80) goto label_0x34b878;
    r89 = [(id)r85 allValues];
    r90 = [(id)r89 countByEnumeratingWithState:&local_0x100 objects:&local_0x280 count:16];
    if (!r90) goto label_0x34b874;

label_0x34b824: ;

label_0x34b828: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x34b838;
    r91 = DY_SDK_CALL(objc_enumerationMutation, r89);

label_0x34b838: ;
    r92 = hook_or_fn_0x358890(v8[0]);
    r93 = hook_or_fn_0x358e68(r6, r92, self[0x18]);
    if ((0 + 1) < r90) goto label_0x34b828;
    r94 = [(id)r89 countByEnumeratingWithState:&local_0x100 objects:&local_0x280 count:16];
    if (r94) goto label_0x34b824;

label_0x34b87c: ;
    goto label_0x34b550;
    r95 = [(id)r6 copy];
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
    r96 = DY_SDK_CALL(objc_begin_catch, r6);
    r97 = DY_SDK_CALL(objc_end_catch, r96);
    r98 = [self[0x58] seedFromCandidates:NSArray0__struct account:v3 room:v4 now:v5];

label_0x34b970: ;
    r99 = hook_or_fn_0x191ba4(@"superLucky.delay");
    r100 = [self[0x58] setOperationDelay:v2];
    r101 = hook_or_fn_0x191bfc(@"superLucky.timing");
    r102 = hook_or_fn_0x191ba4(@"superLucky.remainingSeconds");
    r103 = hook_or_fn_0x191ba4(@"superLucky.entrySeconds");
    r104 = [(id)r101 isEqual:@"remaining"];
    if (!r104) goto label_0x34b9ec;
    r105 = hook_or_fn_0x34e334(r104, @"remaining");
    goto label_0x34ba1c;

label_0x34b9ec: ;
    r106 = [(id)r101 isEqual:@"entry"];
    if (!r106) goto label_0x34ba14;
    r107 = hook_or_fn_0x34e334(r106, @"entry");
    goto label_0x34ba1c;

label_0x34ba14: ;
    r108 = [self[0x58] setTiming:0];
    r109 = [self[0x58] synchronizeAccount:0 room:v3 seed:r98 active:self now:v6];
    r110 = [self[0x58] nextCommandAtTime:0];
    r111 = [self[0x58] timing];
    r112 = [self[0x58] watchedAtTime:0];
    r113 = hook_or_fn_0x353f5c(*(self + 16), self[0x18], self, (v8 == 0));
    *(self + 0x60) = r113;
    if (!r98) goto label_0x34bad4;
    *(self + 0x60) = 0;

label_0x34bad4: ;
    r114 = [self scheduleAutomatic];
    r115 = [self publishStatus];
    if (!*(self + 16)) goto label_0x34bcc0;
    if (!r110) goto label_0x34bcc0;
    if (*(self + 16) == *(self + 16)) goto label_0x34bb08;
    goto label_0x34bcc0;

label_0x34bb08: ;
    r116 = [self canRun];
    if (!r116) goto label_0x34bcc0;
    r117 = [(id)r110 objectForKeyedSubscript:@"roomID"];
    r118 = [(id)r110 objectForKeyedSubscript:@"accountID"];
    r119 = [(id)r110 objectForKeyedSubscript:@"operation"];
    r120 = [(id)r117 isEqual:self[0x18]];
    if (!r120) goto label_0x34bcb4;
    r121 = [(id)r118 isEqual:self[0x20]];
    if (!r121) goto label_0x34bcb4;
    r122 = hook_or_fn_0x358f98(*(self + 16), r117, r118);
    *(v29 - 0x100) = /* weak */ self;
    (&local_0x70[0x10])(&local_0x70, &local_0xc0, r118);
    return;
    if ((*stack_chk_guard) != &local_0x70[0x10]) goto label_0x34bce0;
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
    r1 = [self canRun];
    if (!r1) goto label_0x34c840;
    r2 = [self[0x80] length];
    if (r2) goto label_0x34be64;
    r3 = [NSThread isMainThread];
    if (!*(self + 16)) goto label_0x34be38;
    if (!r3) goto label_0x34be38;
    r4 = hook_or_fn_0x3570cc(*(self + 16), @"roomModel");
    if (r4) goto label_0x34bd8c;
    r5 = hook_or_fn_0x3570cc(*(self + 16), @"roomGuarder");
    r6 = hook_or_fn_0x3570cc(r5, @"room");

label_0x34bd8c: ;
    r7 = hook_or_fn_0x3570cc(r6, @"title");
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x34bdc4;
    r10 = [(id)r7 length];
    if (r10) goto label_0x34be00;

label_0x34bdc4: ;
    r11 = hook_or_fn_0x3570cc(r6, @"owner");
    r12 = hook_or_fn_0x3570cc(r11, @"nickname");

label_0x34be00: ;
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x34be28;
    r15 = [(id)r12 length];
    if (!r15) goto label_0x34be28;
    r16 = [(id)r12 length];
    goto label_0x34be2c;

label_0x34be28: ;
    *(self + 0x80) = ((0 == 0) ? @"当前直播间" : 0);

label_0x34be64: ;
    r17 = [self displayState];
    r18 = hook_or_fn_0x362dcc(r17);
    r19 = [NSDate date];
    r20 = [(id)r19 timeIntervalSince1970];
    r21 = [(id)r18 observe:r17 roomTitle:self[0x80] time:v4];
    r22 = [(id)r17 objectForKeyedSubscript:@"activityID"];
    r23 = [(id)r17 objectForKeyedSubscript:@"status"];
    r24 = [(id)r23 isEqual:@"joined"];
    if (!r24) goto label_0x34bf20;
    r25 = [(id)r17 objectForKeyedSubscript:@"hasParticipated"];
    r26 = [(id)r25 boolValue];
    goto label_0x34bf24;

label_0x34bf20: ;

label_0x34bf24: ;
    r27 = [self[0x18] copy];
    if (!0) goto label_0x34c450;
    r28 = [(id)r27 length];
    if (!r28) goto label_0x34c450;
    r29 = hook_or_fn_0x190cc4(@"superLucky.drawReminder");
    if (!r29) goto label_0x34c450;
    r30 = hook_or_fn_0x360394(r17);
    r31 = [(id)r30 objectForKeyedSubscript:@"title"];
    r32 = hook_or_fn_0x358c20(*(self + 16), r27, @"title");
    r33 = hook_or_fn_0x2f751c(r32, @"owner", @"title");
    r34 = [@[@"idStr", @"id_p", @"userID", @"uid"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x150 count:16];
    if (!r34) goto label_0x34c0d0;

label_0x34c030: ;

label_0x34c034: ;
    if ((*v8) == g_data_0x222da4) goto label_0x34c044;
    r35 = DY_SDK_CALL(objc_enumerationMutation, @[@"idStr", @"id_p", @"userID", @"uid"]);

label_0x34c044: ;
    r36 = hook_or_fn_0x190d78(r33, v8[0]);
    r37 = [NSNumber class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x34c08c;
    r39 = [(id)r36 stringValue];

label_0x34c08c: ;
    r40 = [NSString class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x34c0a8;
    r42 = [(id)r39 length];
    if (r42) goto label_0x34c0d0;
    if ((0 + 1) < r34) goto label_0x34c034;
    r43 = [@[@"idStr", @"id_p", @"userID", @"uid"] countByEnumeratingWithState:(v29 - 0xb0) objects:&local_0x150 count:16];
    if (r43) goto label_0x34c030;

label_0x34c0d0: ;
    r44 = (@"ownerID")(&local_0xe8, @[@"nickname", @"name"]);
    r45 = ((*&local_0xe8))(&local_0xe8, @[@"uniqueID", @"uniqueId", @"unique_id", @"displayID", @"displayId", @"shortID"]);
    r46 = hook_or_fn_0x190d78(r33, @"avatarMedium");
    if (r46) goto label_0x34c198;
    r47 = hook_or_fn_0x190d78(r33, @"avatarThumb");

label_0x34c198: ;
    r48 = hook_or_fn_0x213450(v8);
    r49 = [(id)r48 firstObject];
    r50 = [NSDictionary dictionaryWithObjects:&local_0x130 forKeys:&local_0x110 count:4];
    if (!(r46 == 0)) goto label_0x34c20c;
    r51 = [(id)r17 objectForKeyedSubscript:@"remainingSeconds"];
    r52 = [(id)r51 doubleValue];
    tmp53 = ((r48 != 0x7ff0000000000000) ? ((@"" != 0) ? ((@"" >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((r48 <= 0x7ff0000000000000) ? tmp53 : (0 + 1)) & 1)) goto label_0x34c414;
    if (d8 > 86400) goto label_0x34c414;
    r54 = [@"superLucky" length];
    if (!r54) goto label_0x34c414;
    r55 = [self[0x20] length];
    if (!r55) goto label_0x34c414;
    r56 = [(id)r27 length];
    if (!r56) goto label_0x34c414;
    r57 = [(id)r22 length];
    if (!r57) goto label_0x34c414;
    r58 = [((r50 == 0) ? NSDictionary0__struct : r50) mutableCopy];
    r59 = [NSDate date];
    r60 = [(id)r59 timeIntervalSince1970];
    r61 = [NSNumber numberWithDouble:(d8 + 86400)];
    r62 = [NSDictionary dictionaryWithObjects:&local_0x150 forKeys:(v29 - 0xb0) count:7];
    r63 = [(id)r58 addEntriesFromDictionary:r62];
    r64 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0xe8, r62, (v29 - 0xb0));
    r65 = [@[@"watching", @"verifyingWatch"] containsObject:((r23 == 0) ? @"" : r23)];
    if (!r65) goto label_0x34c4b0;
    r66 = [((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) objectForKeyedSubscript:@"watchAdmitted"];
    r67 = [(id)r66 boolValue];
    if (!r67) goto label_0x34c4b8;
    r68 = [((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) objectForKeyedSubscript:@"watchRequiredSeconds"];
    r69 = [(id)r68 doubleValue];
    goto label_0x34c4bc;

label_0x34c4b0: ;
    goto label_0x34c4c0;

label_0x34c4b8: ;
    r70 = [(id)r22 length];
    if (!r70) goto label_0x34c830;
    if ((((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x34c4e4;
    r71 = [(id)r23 isEqual:@"skipped"];
    if (!r71) goto label_0x34c830;

label_0x34c4e4: ;
    if (!(0 & 1)) goto label_0x34c55c;
    r72 = [(id)r17 objectForKeyedSubscript:@"watchTaskKey"];
    r73 = [(id)r17 objectForKeyedSubscript:@"watchRequiredSeconds"];
    r74 = [NSString stringWithFormat:@"watching/%@/%@"];
    goto label_0x34c564;

label_0x34c55c: ;

label_0x34c564: ;
    r75 = [NSString stringWithFormat:@"%@/%@/%@/%@"];
    r76 = [self[0x78] containsObject:r75];
    if ((r76 & 1)) goto label_0x34c824;
    r77 = [self[0x78] addObject:r75];

label_0x34c5a4: ;
    r78 = [self[0x78] count];
    if (r78 < 0x201) goto label_0x34c5c0;
    r79 = [self[0x78] removeObjectAtIndex:0];
    goto label_0x34c5a4;

label_0x34c5c0: ;
    if (!(((@"" >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x34c5ec;
    r80 = hook_or_fn_0x190cc4(@"superLucky.haptics");
    if (!r80) goto label_0x34c5ec;
    r81 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r82 = [(id)r81 impactOccurred];

label_0x34c5ec: ;
    r83 = [(id)r17 objectForKeyedSubscript:@"kind"];
    r84 = [(id)r83 isEqual:@"group"];
    if (!(0 & 1)) goto label_0x34c660;
    r85 = [((r84 != 0) ? @"团购福袋" : @"超级福袋") stringByAppendingString:@"已参与\n报名已确认，请留在直播间等待开奖"];
    goto label_0x34c6ec;

label_0x34c660: ;
    if (!(0 & 1)) goto label_0x34c698;
    r86 = [(id)r17 objectForKeyedSubscript:@"watchRequiredSeconds"];
    r87 = [(id)r86 integerValue];
    goto label_0x34c6d4;

label_0x34c698: ;
    r88 = [(id)r17 objectForKeyedSubscript:@"reasonText"];

label_0x34c6d4: ;
    r89 = [NSString stringWithFormat:v2];

label_0x34c6ec: ;
    r90 = [self[0x18] copy];
    r91 = [self[0x20] copy];
    *&local_0x150 = /* weak */ self;
    r92 = hook_or_fn_0x190cc4(@"superLucky.notifyResult", self);
    if (!r92) goto label_0x34c80c;
    r93 = [NSString stringWithFormat:@"%lu/%@"];
    r94 = [(id)*(self + 16) viewIfLoaded];
    r95 = [(id)r94 window];
    r96 = hook_or_fn_0x1928c0(@"superLucky", r89, 0, r95);

label_0x34c80c: ;
    if ((*stack_chk_guard) != v8) goto label_0x34c854;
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
    r4 = [(id)r2 length];
    if (!r4) goto label_0x34c900;
    r5 = [self[0x18] isEqual:r2];
    if (!r5) goto label_0x34c914;
    r6 = [((r3 == 0) ? @"" : r3) length];
    if (!r6) goto label_0x34c950;
    r7 = [self[0x20] isEqual:((r3 == 0) ? @"" : r3)];
    if ((r7 & 1)) goto label_0x34c950;

label_0x34c914: ;
    r8 = [self pauseAutomatic];
    r9 = [self clearState];
    r10 = [(id)r2 length];
    if (!r10) goto label_0x34c938;
    *(self + 0x18) = r2;
    r11 = [((r3 == 0) ? @"" : r3) length];
    if (!r11) goto label_0x34c950;
    *(self + 0x20) = ((r3 == 0) ? @"" : r3);
    r12 = [NSProcessInfo processInfo];
    r13 = [(id)r12 systemUptime];
    r14 = [self isViewing];
    r15 = [self[0x58] observeViewingAccount:((r3 == 0) ? @"" : r3) room:r3 watching:r14 now:v5];
    r16 = [self canRun];
    if (!r16) goto label_0x34ca04;
    if (!*(self + 0x48)) goto label_0x34ca18;
    r17 = hook_or_fn_0x34d9ec(*(self + 0x48), ((r3 == 0) ? @"" : r3), r3);
    if (!r17) goto label_0x34ca20;
    r18 = hook_or_fn_0x190d78(*(self + 0x48), @"room", ((r3 == 0) ? @"" : r3), r3);
    r19 = hook_or_fn_0x2f7764(r18, @"room", ((r3 == 0) ? @"" : r3), r3);
    r20 = [self[0x18] isEqual:r19];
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
    r23 = [self discoverEntry];

label_0x34cabc: ;
    r24 = [self runAutomatic];
    r25 = [(id)*(self + 16) viewIfLoaded];
    r26 = [self canRun];
    if (!r26) goto label_0x34cb54;
    r27 = hook_or_fn_0x190cc4(@"superLucky.showEntry");
    if (!r27) goto label_0x34cb54;
    r28 = hook_or_fn_0x2e3630(*(self + 16));
    if ((r28 & 1)) goto label_0x34cb50;
    r29 = hook_or_fn_0x2e3568(*(self + 16));
    if ((r29 & 1)) goto label_0x34cb4c;
    r30 = [(id)*(self + 0x40) viewIfLoaded];
    r31 = [(id)r30 window];
    if (!r31) goto label_0x34cb78;

label_0x34cb54: ;
    r32 = [self[0x38] setHidden:1];
    r33 = [(id)*(self + 0x40) refresh];
    return;
    if (*(self + 0x48)) goto label_0x34cb88;
    if (!*(self + 0x50)) goto label_0x34cdd4;

label_0x34cb88: ;

label_0x34cb9c: ;
    r34 = [(id)r25 window];
    if (!r34) goto label_0x34cb54;
    if (self[0x38]) goto label_0x34cc18;
    r35 = [[DY778LiveFloatingButton alloc] initWithFrame:CGRectMake(0.0, 0.0, 44, d3)];
    *(self + 0x38) = r35;
    r36 = [self[0x38] setPositionKey:@"superLucky.entryPosition"];
    r37 = [self[0x38] setOverlayRole:3];
    r38 = [self[0x38] addTarget:self action:@selector(open) forControlEvents:64];
    r39 = [self[0x38] setAccessibilityHint:@"点按查看活动与参与条件；可拖动，直播空白处双指双击隐藏或显示"];

label_0x34cc18: ;
    r40 = [(id)v0 superview];
    if (r40 == r25) goto label_0x34cc38;
    r41 = [(id)r25 addSubview:self[0x38]];

label_0x34cc38: ;
    r42 = [self displayState];
    r43 = [(id)r42 objectForKeyedSubscript:@"watchAdmitted"];
    r44 = [(id)r43 boolValue];
    r45 = [self[0x38] setHidden:0];
    r46 = [UIImage systemImageNamed:((r44 != 0) ? @"hourglass" : @"gift.fill")];
    r47 = [self[0x38] symbol];
    r48 = [(id)r47 setImage:r46];
    r49 = [DAITheme monoAccentBg];
    r50 = [self[0x38] symbol];
    r51 = [(id)r50 setTintColor:r49];
    r52 = [(id)r42 objectForKeyedSubscript:((r44 != 0) ? @"watchRemainingSeconds" : @"remainingSeconds")];
    r53 = [NSNumber class];
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, r52, r53, ((r44 != 0) ? @"watchRemainingSeconds" : @"remainingSeconds"));
    if (!(r54 & 1)) goto label_0x34cd70;
    r55 = [(id)r52 doubleValue];
    if (!(r44 & 1)) goto label_0x34cd88;
    if (r49 < 1) goto label_0x34cd74;
    r56 = [NSString stringWithFormat:@"待%02ld:%02ld"];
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
    r58 = [NSString stringWithFormat:@"%02ld:%02ld"];
    goto label_0x34ce38;

label_0x34cdd4: ;
    r59 = [self displayState];
    r60 = [(id)r59 objectForKeyedSubscript:@"detail"];
    r61 = [NSDictionary class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, r60, r61, @"detail");
    if (!(r62 & 1)) goto label_0x34cb54;
    goto label_0x34cb9c;

label_0x34ce38: ;
    r63 = [self[0x38] detail];
    r64 = [(id)r63 setText:@"超级福袋"];
    if (!0) goto label_0x34ce58;

label_0x34ce58: ;
    if (!0) goto label_0x34ce60;

label_0x34ce60: ;
    r65 = [(id)r42 objectForKeyedSubscript:@"statusText"];
    r66 = hook_or_fn_0x360394(r42, @"statusText");
    r67 = [(id)r66 objectForKeyedSubscript:@"countdown"];
    r68 = [r59[0xb88] stringWithFormat:@"超级福袋，%@，%@"];
    r69 = [self[0x38] setAccessibilityLabel:r68];
    r70 = [self[0x38] setNeedsLayout];
    r71 = [self[0x38] fitInParent];
    r72 = [(id)r25 bringSubviewToFront:self[0x38]];
    r73 = [(id)*(self + 0x40) refresh];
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
    r1 = [NSMutableArray new];
    r2 = [NSMutableArray new];
    *(self + 0x70) = 0;
    r3 = [(id)*(self + 16) viewIfLoaded];
    r4 = [(id)r3 window];
    r5 = [(id)r4 windowScene];
    r6 = [(id)r5 windows];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xd0 objects:&local_0x210 count:16];
    if (!r7) goto label_0x34d6e8;

label_0x34d008: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x34d01c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x34d01c: ;
    r9 = [v8[0] isHidden];
    if ((r9 & 1)) goto label_0x34d6cc;
    r10 = hook_or_fn_0x34d8fc(v8[0], 0x708);
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (!r11) goto label_0x34d6c4;

label_0x34d064: ;

label_0x34d06c: ;
    if ((*v8) == (*v8)) goto label_0x34d07c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x34d07c: ;
    r13 = hook_or_fn_0x34d9ec(v8[0]);
    if (!r13) goto label_0x34d588;
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, DY_SDK_CALL(NSClassFromString, @"IESLiveConfigurableShortTouchView"));
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"));
    if (!(r15 & 1)) goto label_0x34d0e0;
    r16 = hook_or_fn_0x34daa4(0, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"));
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"));
    goto label_0x34d0e4;

label_0x34d0e0: ;

label_0x34d0e4: ;
    if (!(v8 & 1)) goto label_0x34d588;
    if (!(r14 & 1)) goto label_0x34d13c;
    r18 = hook_or_fn_0x190d78(@"room");
    r19 = hook_or_fn_0x2f7764(r18, @"room");
    r20 = [self[0x18] isEqual:r19];
    if (!r20) goto label_0x34d588;

label_0x34d13c: ;
    if (!(0 & 1)) goto label_0x34d164;
    r21 = hook_or_fn_0x34db10(*(self + 16), *(self + 16), self[0x18]);
    if (!r21) goto label_0x34d588;

label_0x34d164: ;
    r22 = [NSMutableOrderedSet new];
    r23 = hook_or_fn_0x34d8fc(r10, 550);
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xf0) count:16];
    if (!r24) goto label_0x34d460;

label_0x34d1b4: ;

label_0x34d1b8: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x34d1c8;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x34d1c8: ;
    r26 = [v8[0] isHidden];
    if ((r26 & 1)) goto label_0x34d438;
    r27 = [v8[0] alpha];
    if (d0 > d8) goto label_0x34d438;
    r28 = [v8[0] accessibilityLabel];
    r29 = [UILabel class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x34d21c;
    r31 = [v8[0] text];
    goto label_0x34d240;

label_0x34d21c: ;
    r32 = [UIButton class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r32);
    if (!(r33 & 1)) goto label_0x34d260;
    r34 = [v8[0] titleForState:0];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x34d258;
    goto label_0x34d384;

label_0x34d258: ;
    goto label_0x34d384;

label_0x34d260: ;
    if (!r34) goto label_0x34d27c;
    r36 = DY_SDK_CALL(object_getClass, r34);
    r37 = DY_SDK_CALL(NSStringFromClass, r36);
    goto label_0x34d284;

label_0x34d27c: ;

label_0x34d284: ;
    r38 = [@"" containsString:@"LynxText"];
    if (!r38) goto label_0x34d36c;
    r39 = [@[@"text", @"label"] countByEnumeratingWithState:&local_0x110 objects:&local_0x290 count:16];
    if (!r39) goto label_0x34d36c;

label_0x34d2c0: ;

label_0x34d2c4: ;
    if ((*v8) == (*v8)) goto label_0x34d2dc;
    r40 = DY_SDK_CALL(objc_enumerationMutation, @[@"text", @"label"]);

label_0x34d2dc: ;
    r41 = hook_or_fn_0x190d78(r34, v8[0]);
    r42 = [NSAttributedString class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r42);
    if (!(r43 & 1)) goto label_0x34d328;
    r44 = [(id)r41 string];

label_0x34d328: ;
    r45 = [NSString class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45);
    if (!(r46 & 1)) goto label_0x34d340;
    r47 = [(id)r44 length];
    if (r47) goto label_0x34d374;
    if ((0 + 1) < r39) goto label_0x34d2c4;
    r48 = [@[@"text", @"label"] countByEnumeratingWithState:&local_0x110 objects:&local_0x290 count:16];
    if (r48) goto label_0x34d2c0;

label_0x34d36c: ;
    goto label_0x34d38c;

label_0x34d374: ;

label_0x34d38c: ;
    r49 = [NSString class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r49);
    if (!(r50 & 1)) goto label_0x34d430;
    r51 = [(id)r44 length];
    if (!r51) goto label_0x34d430;
    r52 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r53 = [(id)r44 stringByTrimmingCharactersInSet:r52];
    r54 = [(id)r53 length];
    if (r54 < 0x259) goto label_0x34d3f0;
    r55 = [(id)r53 substringToIndex:600];

label_0x34d3f0: ;
    r56 = [(id)r55 length];
    if ((r56 + r55) hi 0x1b58) goto label_0x34d454;
    r57 = [(id)r22 count];
    if (r57 hi 63) goto label_0x34d454;
    r58 = [(id)r55 length];
    if (!r58) goto label_0x34d428;
    r59 = [(id)r22 addObject:r55];
    r60 = [(id)r55 length];

label_0x34d428: ;
    if ((0 + 1) < r24) goto label_0x34d1b8;
    r61 = [(r60 + r55) countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xf0) count:16];
    if (r61) goto label_0x34d1b4;
    goto label_0x34d460;
    r62 = [(id)r22 array];
    r63 = hook_or_fn_0x190d78((0 + 1), @"area", &local_0x150, (v29 - 0xf0));
    r64 = hook_or_fn_0x190d78(r63, @"shortTouchInfo", &local_0x150, (v29 - 0xf0));
    r65 = hook_or_fn_0x190d78(r64, @"accessibleName", &local_0x150, (v29 - 0xf0));
    r66 = hook_or_fn_0x34e090(r62, @"超级福袋", &local_0x150, (v29 - 0xf0));
    if ((r66 & 1)) goto label_0x34d4f8;
    r67 = hook_or_fn_0x34e090(r62, @"团购福袋", &local_0x150, (v29 - 0xf0));
    if (!(r67 & 1)) goto label_0x34d598;

label_0x34d4f8: ;
    r68 = [NSString class];
    r69 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r68);
    if (!(r69 & 1)) goto label_0x34d528;
    r70 = [(id)r65 length];
    if (!r70) goto label_0x34d528;
    r71 = [(id)r62 arrayByAddingObject:r65];

label_0x34d528: ;
    r72 = [(((0 + 1) != r24) ? r14 : v9) addObject:v2];
    if ((0 & 1)) goto label_0x34d560;
    r73 = [r22[0x70] count];
    if (r73) goto label_0x34d57c;

label_0x34d560: ;
    r74 = [r22[0x70] isEqual:r71];
    if ((r74 & 1)) goto label_0x34d57c;
    *(r22 + 0x70) = r71;

label_0x34d588: ;
    if ((r71 + 1) < r11) goto label_0x34d06c;
    goto label_0x34d6b4;

label_0x34d598: ;
    r75 = [NSString class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r75);
    if (!(r76 & 1)) goto label_0x34d5d0;
    r77 = [(id)r11 containsString:@"超级福袋"];
    if ((r77 & 1)) goto label_0x34d4f8;
    r78 = [(id)r11 containsString:@"团购福袋"];
    if ((r78 & 1)) goto label_0x34d4f8;

label_0x34d5d0: ;
    if (!(r14 & 1)) goto label_0x34d688;
    r79 = [NSThread isMainThread];
    if (!r79) goto label_0x34d698;
    r80 = hook_or_fn_0x3570cc(r22[0x70], @"room");
    r81 = hook_or_fn_0x2f7764(r80, @"room");
    r82 = [self[0x18] isEqual:r81];
    if (!r82) goto label_0x34d6a0;
    r83 = hook_or_fn_0x3574c8(r22[0x70], @"room", r81);
    r84 = hook_or_fn_0x3576c8(r83, self[0x18], r81);
    r85 = [(id)r84 count];
    if (r85) goto label_0x34d4f8;
    goto label_0x34d690;

label_0x34d688: ;

label_0x34d690: ;
    goto label_0x34d57c;
    goto label_0x34d578;
    goto label_0x34d578;
    r86 = [@selector(iconOnlyMode) countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (r86) goto label_0x34d064;

label_0x34d6cc: ;
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x34d010;
    r87 = [(id)r6 countByEnumeratingWithState:&local_0xd0 objects:&local_0x210 count:16];
    if (r87) goto label_0x34d008;
    r88 = [(id)r1 firstObject];
    *(self + 0x48) = /* weak */ r88;
    r89 = [(id)r2 firstObject];
    *(self + 0x50) = /* weak */ r89;
    if ((*stack_chk_guard) != v8) goto label_0x34d748;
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

// [0x34d8ac..0x34d8fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88edc0, &local_0x8);
    goto label_0x35027c;
    return (id)DYVal();
}

@end
