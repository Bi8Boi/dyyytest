// ============================================================================
//  DY778SLNativeCall.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLNativeCall : NSObject
//  Layout    : Binary Class @ 0x886d08 | Instance Size: 56 bytes
//  Members   : 7 ivars, 7 properties, 16 methods, 18 helper/hook funcs
//  Pref Keys : DY778.SuperLucky.Native
//  Class Refs: NSArray, NSCharacterSet, NSDictionary, NSError, NSHashTable, NSJSONSerialization, NSMethodSignature, NSMutableArray (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x356824..0x3569d8] // Refs: NSDictionary
DYVal hook_or_fn_0x356824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x190d78(arg0, @"store", arg2, arg3);
    r2 = hook_or_fn_0x190d78(r1, @"currentLottery", arg2, arg3);
    r3 = hook_or_fn_0x191df0(r1, @"currentLottery", arg2, arg3);
    r4 = hook_or_fn_0x190d78(r2, @"roomIdStr", arg2, arg3);
    r5 = hook_or_fn_0x356a48(r4, @"roomIdStr", arg2, arg3);
    if (!r5) goto label_0x3568b8;
    goto label_0x3568e4;

label_0x3568b8: ;
    r6 = hook_or_fn_0x190d78(r2, @"roomId");
    r7 = hook_or_fn_0x356a48(r6, @"roomId");
    r8 = hook_or_fn_0x190d78(r2, @"lotteryIdStr");
    r9 = hook_or_fn_0x356a48(r8, @"lotteryIdStr");
    if (!r9) goto label_0x356928;
    goto label_0x356954;

label_0x356928: ;
    r10 = hook_or_fn_0x190d78(r2, @"lotteryId");
    r11 = hook_or_fn_0x356a48(r10, @"lotteryId");
    r12 = DYMsg(r3, @selector(length));
    if (!r12) goto label_0x3569b0;
    if (!r7) goto label_0x3569b0;
    if (!r11) goto label_0x3569b0;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3569d4;
    return r13;

label_0x3569d4: ;

label_0x3568e4: ;
label_0x356954: ;
label_0x3569b0: ;
    return (DYVal)DYVal();
}

// [0x3569d8..0x356a48]
DYVal hook_or_fn_0x3569d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r2) goto label_0x356a34;
    r3 = DYMsg(r2, @selector(methodReturnType));
    r4 = DYCallSDK(strchr, arg2, (*DYVal(r3)), r1, arg3);
    if (!r4) goto label_0x356a34;
    r5 = DYMsg(r2, @selector(numberOfArguments));
    goto label_0x356a38;

label_0x356a34: ;
    return 0;

label_0x356a38: ;
    return (DYVal)DYVal();
}

// [0x356a48..0x356b14] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x356a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x356a98;
    r3 = DYMsg(arg0, @selector(objCType));
    r4 = DYCallSDK(memchr, "sSiIlLqQ", (*DYVal(r3)), 9, arg3);
    if (!r4) goto label_0x356abc;
    r5 = DYMsg(arg0, @selector(stringValue));
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, 9, arg3);
    if (!(r7 & 1)) goto label_0x356abc;
    r8 = DYMsg(r5, @selector(length));
    if (!r8) goto label_0x356abc;
    r9 = DYMsg(r5, @selector(length));
    if (r9 <= 32) goto label_0x356ad0;

label_0x356abc: ;
    return 0;

label_0x356ad0: ;
    r10 = DYMsg(r5, @selector(length));
    if (0 >= r10) goto label_0x356b04;
    r11 = DYMsg(r5, @selector(characterAtIndex:), 0);
    if ((r11 - 0x30) > 9) goto label_0x356abc;
    goto label_0x356ad8;

label_0x356b04: ;
    goto label_0x356ac0;

label_0x356a98: ;
label_0x356ac0: ;
label_0x356ad8: ;
    return (DYVal)DYVal();
}

// [0x356b14..0x356b74]
DYVal hook_or_fn_0x356b14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x356824(arg0, arg1, arg2, arg3);
    return (g_data_0x88ee00)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x356b64;
    r2 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bea3, r1, 1);
    return arg2;

label_0x356b64: ;
    return (DYVal)DYVal();
}

// [0x356d3c..0x356d4c]
DYVal hook_or_fn_0x356d3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(finish:error:), arg2, arg0[0x30]);
}

// [0x356d4c..0x356dbc]
DYVal hook_or_fn_0x356d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x356f18(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x356da4;
    r2 = hook_or_fn_0x2dba94(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x356da4;
    r3 = hook_or_fn_0x2dba18(arg1, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x356da4;
    r4 = DYMsg(arg2, @selector(length));
    if (!r4) goto label_0x356da4;
    r5 = hook_or_fn_0x191df0(r4, arg1, arg2, arg3);
    r6 = DYMsg(arg2, @selector(isEqual:), r5);
    goto label_0x356da8;

label_0x356da4: ;
    return 0;

label_0x356da8: ;
    return (DYVal)DYVal();
}

// [0x356dbc..0x356e44] // Keys: DY778.SuperLucky.Native | Refs: NSDictionary, NSError
DYVal hook_or_fn_0x356dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.SuperLucky.Native", arg0, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x356e40;
    return r2;

label_0x356e40: ;
    return (DYVal)DYVal();
}

// [0x356e44..0x356f18] // Refs: NSError, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x356e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x356f0c;
    r1 = DYMsg(arg0, @selector(userInfo));
    r2 = DYMsg(r1, @selector(mutableCopy));
    if (!r2) goto label_0x356e90;
    goto label_0x356e98;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r5 = DYMsg(r3, @selector(setObject:forKey:), r4, @"DY778SLNativeRequestStarted");
    r6 = DYMsg(arg0, @selector(domain));
    r7 = DYMsg(arg0, @selector(code));
    r8 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), r6, r7, r3);

label_0x356f0c: ;
    return r8;

label_0x356e90: ;
label_0x356e98: ;
    return (DYVal)DYVal();
}

// [0x356f18..0x356ffc] // Refs: NSThread, UIApplication
DYVal hook_or_fn_0x356f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x356fa8;
    if (!r1) goto label_0x356fa8;
    r2 = hook_or_fn_0x356ffc(arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x356fa8;
    r3 = hook_or_fn_0x2f7764(arg0, arg1, arg2, arg3);
    r4 = DYMsg(arg1, @selector(isEqual:), r3);
    if (!r4) goto label_0x356f9c;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (r6) goto label_0x356f98;
    r7 = DYMsg(arg0, @selector(isBeingDismissed));
    if (!(r7 & 1)) goto label_0x356fbc;

label_0x356fa4: ;
    return 0;
    r8 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    if ((r8 & 1)) goto label_0x356fa4;
    r9 = hook_or_fn_0x302d00(arg0, arg1);
    if (!(r9 & 1)) goto label_0x356fe4;
    goto label_0x356fa8;
    r10 = hook_or_fn_0x2e33e0(arg0, arg1);
    if (!r10) goto label_0x356fa4;
    r11 = hook_or_fn_0x2e3568(arg0, arg1);
    goto label_0x356fa8;

label_0x356f98: ;
label_0x356f9c: ;
label_0x356fa8: ;
label_0x356fbc: ;
label_0x356fe4: ;
    return (DYVal)DYVal();
}

// [0x356ffc..0x3570cc] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x356ffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x357054;
    r3 = DYMsg(arg0, @selector(objCType));
    if (!r3) goto label_0x357074;
    if (!(*DYVal(r3))) goto label_0x357074;
    r4 = DYCallSDK(memchr, "sSiIlLqQ", (*DYVal(r3)), 9, arg3);
    if (!r4) goto label_0x357074;
    r5 = DYMsg(arg0, @selector(stringValue));
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, 9, arg3);
    if (!(r7 & 1)) goto label_0x357074;
    r8 = DYMsg(r5, @selector(length));
    if (!r8) goto label_0x357074;
    r9 = DYMsg(r5, @selector(length));
    if (r9 <= 32) goto label_0x357088;

label_0x357074: ;
    return 0;

label_0x357088: ;
    r10 = DYMsg(r5, @selector(length));
    if (0 >= r10) goto label_0x3570bc;
    r11 = DYMsg(r5, @selector(characterAtIndex:), 0);
    if ((r11 - 0x30) > 9) goto label_0x357074;
    goto label_0x357090;

label_0x3570bc: ;
    goto label_0x357078;

label_0x357054: ;
label_0x357078: ;
label_0x357090: ;
    return (DYVal)DYVal();
}

// [0x3570cc..0x3573a0] // Refs: NSArray, NSDictionary, NSMethodSignature, NSNull
DYVal hook_or_fn_0x3570cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x48, local_0x58;
    DYVal stack_chk_guard, v30, v8, w1;
    if (!arg0) goto label_0x357160;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x35715c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x357160;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x357168;
    r5 = DYMsg(arg0, @selector(objectForKey:), arg1);
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x3571e8;

label_0x357160: ;
    goto label_0x3571ec;
    r7 = DYCallSDK(NSSelectorFromString, arg1);
    r8 = DYCallSDK(object_getClass, arg0);
    r9 = DYCallSDK(class_getInstanceMethod, r8, r7);
    if (r9) goto label_0x357194;
    r10 = DYCallSDK(objc_opt_respondsToSelector, arg0, r7);
    r11 = DYCallSDK(class_getInstanceMethod, r8, r7);
    if (!r11) goto label_0x357248;

label_0x357194: ;
    r12 = DYCallSDK(method_getTypeEncoding, r11);
    r13 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r12);
    r14 = hook_or_fn_0x3573a0(r13, "@", "");
    if (!r14) goto label_0x3571e0;
    r15 = DYMsg(r13, @selector(methodReturnType));
    r16 = DYCallSDK(strstr, r15, "@?", "");
    if (!r16) goto label_0x357208;

label_0x3571e0: ;

label_0x3571e4: ;

label_0x3571e8: ;
    if (stack_chk_guard != v8) goto label_0x35734c;
    return 0;
    r17 = DYCallSDK(method_getImplementation, r11);
    r18 = (r17)(arg0, r7, r17);
    r19 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x3571e4;
    r20 = DYMsg(@"_", @selector(stringByAppendingString:), arg1);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 2);
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r22) goto label_0x357304;

label_0x35729c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3572ac;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = DYMsg((*DYVal(v8))[0], @selector(UTF8String));
    r25 = DYCallSDK(class_getInstanceVariable, ((r18 == r19) ? DYVal(0 ) : DYVal(r18)), r24);
    if (!r25) goto label_0x3572e8;
    r26 = DYCallSDK(ivar_getTypeEncoding, r25, r24);
    if (!r26) goto label_0x3572e8;
    if ((*DYVal(r26)) != 64) goto label_0x3572e8;
    if (r26[0x1] != 63) goto label_0x35730c;
    if ((0 + 1) < r22) goto label_0x3572a0;
    r27 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r27) goto label_0x35729c;
    goto label_0x357160;
    r28 = DYCallSDK(object_getIvar, arg0, r25, &local_0x0, &local_0x58);
    r29 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x3571ec;

label_0x35734c: ;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    goto label_0x357388;
    if (w1) goto label_0x357388;
    goto label_0x35739c;
    goto label_0x357388;
    goto label_0x357388;

label_0x357388: ;
    if (w1 != 1) goto label_0x35739c;
    r30 = DYCallSDK(objc_begin_catch);
    r31 = DYCallSDK(objc_end_catch, r30);
    goto label_0x357160;

label_0x35739c: ;
    r32 = __Unwind_Resume();

label_0x35715c: ;
label_0x357168: ;
label_0x3571ec: ;
label_0x357208: ;
label_0x357248: ;
label_0x3572a0: ;
label_0x3572ac: ;
label_0x3572e8: ;
label_0x357304: ;
label_0x35730c: ;
    return (DYVal)DYVal();
}

// [0x3573a0..0x3574c8]
DYVal hook_or_fn_0x3573a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    if (!arg0) goto label_0x3574ac;
    r1 = DYMsg(arg0, @selector(numberOfArguments));
    r2 = DYCallSDK(strlen, arg2, arg1, arg2, v30);
    if (r1 != (r2 + 2)) goto label_0x3574ac;
    r3 = DYMsg(arg0, @selector(methodReturnType));

label_0x3573e8: ;
    if (!r3) goto label_0x3574b0;
    if (!(*DYVal(r3))) goto label_0x3574ac;
    r4 = DYCallSDK(memchr, "rnNoORV", (*DYVal(r3)), 8);
    if (r4) goto label_0x3573e8;
    r5 = DYCallSDK(strchr, arg1, (*DYVal(r3)), 8);
    if (!r5) goto label_0x3574ac;
    r6 = DYCallSDK(strlen, arg2, (*DYVal(r3)), 8);
    if (0 >= r6) goto label_0x3574c0;
    r7 = DYMsg(arg0, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if (!r7) goto label_0x3574ac;

label_0x357448: ;
    if (!(*DYVal(r7))) goto label_0x357468;
    r8 = DYCallSDK(memchr, "rnNoORV", (*DYVal(r7)), 8);
    if (!r8) goto label_0x357474;
    if (!(r7 + 1)) goto label_0x3574ac;
    goto label_0x357448;

label_0x357468: ;
    if (arg2[0]) goto label_0x3574ac;
    goto label_0x3574a4;

label_0x357474: ;
    if (0 != r6) goto label_0x3574ac;
    if ((*DYVal(r7)) != 64) goto label_0x3574a4;
    if ((r7 + 1)[0x1] > 63) goto label_0x3574b0;
    if ((r7 + 1)[0x1] == 63) goto label_0x3574b0;

label_0x3574a4: ;
    goto label_0x35742c;

label_0x3574ac: ;
    return 0;

label_0x3574c0: ;
    goto label_0x3574b0;

label_0x35742c: ;
label_0x3574b0: ;
    return (DYVal)DYVal();
}

// [0x3574c8..0x3576c8]
DYVal hook_or_fn_0x3574c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x3570cc(arg0, @"area", arg2, arg3);
    r2 = hook_or_fn_0x358890(r1, @"area", arg2, arg3);
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(@[@"events", @"cycleEvents"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r4) goto label_0x357588;

label_0x357538: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x357548;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"events", @"cycleEvents"]);

label_0x357548: ;
    r6 = hook_or_fn_0x3570cc(arg0, v8[0]);
    if (!r6) goto label_0x357570;
    r7 = DYMsg(r3, @selector(setObject:forKey:), r6, v8[0]);
    if ((0 + 1) < r4) goto label_0x35753c;
    r8 = DYMsg(@[@"events", @"cycleEvents"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r8) goto label_0x357538;

label_0x357588: ;
    r9 = hook_or_fn_0x3570cc(arg0, @"hybridView");
    r10 = DYMsg(@[@"url", @"sourceURL", @"initialData", @"globalProps", @"sourceData"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r10) goto label_0x357610;

label_0x3575c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3575d0;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"url", @"sourceURL", @"initialData", @"globalProps", @"sourceData"]);
    r12 = hook_or_fn_0x3570cc(r9, (*DYVal(v8))[0]);
    if (!r12) goto label_0x3575f4;
    r13 = DYMsg(r3, @selector(setObject:forKey:), r12, (*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x3575c4;
    r14 = DYMsg(@[@"url", @"sourceURL", @"initialData", @"globalProps", @"sourceData"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r14) goto label_0x3575c0;

label_0x357610: ;
    r15 = hook_or_fn_0x3570cc(r9, @"lynxView");
    r16 = hook_or_fn_0x3570cc(r9, @"getCurrentData");
    if (!r16) goto label_0x357658;
    goto label_0x357674;

label_0x357658: ;
    r17 = hook_or_fn_0x3570cc(r15, @"getCurrentData");
    r18 = hook_or_fn_0x358858(r17, @"getCurrentData");
    if (!r18) goto label_0x3576a0;
    r19 = DYMsg(r3, @selector(setObject:forKey:), r17, @"currentData");
    if (stack_chk_guard != v8) goto label_0x3576c4;
    return r3;

label_0x3576c4: ;

label_0x35753c: ;
label_0x357570: ;
label_0x3575c4: ;
label_0x3575d0: ;
label_0x3575f4: ;
label_0x357674: ;
label_0x3576a0: ;
    return (DYVal)DYVal();
}

// [0x3576c8..0x3578fc] // Refs: NSDictionary, NSHashTable, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x3576c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x40, local_0x90, local_0xa8, local_0xc0;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x356ffc(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x3577ac;
    r2 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r6 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r7 = hook_or_fn_0x3578fc(arg0, arg1, r2, r3);
    if (!r7) goto label_0x3578c8;
    if (!(0 & 1)) goto label_0x3578c8;
    r8 = DYMsg(r3, @selector(count));
    if (!r8) goto label_0x3577b4;
    r9 = DYMsg(r4, @selector(isSubsetOfSet:), r3);
    if ((r9 & 1)) goto label_0x3577c0;
    goto label_0x3578c8;
    goto label_0x3578dc;
    r10 = DYMsg(r4, @selector(count));
    if (r10 > 1) goto label_0x3578c8;

label_0x3577c0: ;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r12) goto label_0x3578bc;

label_0x3577f4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x357804;
    r13 = DYCallSDK(objc_enumerationMutation, r2);
    r14 = DYMsg(r5, @selector(mutableCopy));
    r15 = DYMsg(r14, @selector(setObject:forKey:), arg1, @"room_id");
    r16 = DYMsg(r14, @selector(setObject:forKey:), (*DYVal(v8))[0], @"activity_id");
    r17 = DYMsg(r14, @selector(objectForKey:), @"scene");
    if (r17) goto label_0x357854;
    r18 = DYMsg(r14, @selector(setObject:forKey:), @"1", @"scene");

label_0x357854: ;
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa8, &local_0x90, 3);
    r20 = DYMsg(r11, @selector(addObject:), r19);
    if ((0 + 1) < r12) goto label_0x3577f8;
    r21 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r21) goto label_0x3577f4;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3578f8;
    return r11;

label_0x3578f8: ;

label_0x3577ac: ;
label_0x3577b4: ;
label_0x3577f8: ;
label_0x357804: ;
label_0x3578bc: ;
label_0x3578c8: ;
label_0x3578dc: ;
    return (DYVal)DYVal();
}

// [0x3578fc..0x358694] // Refs: NSArray, NSCharacterSet, NSDictionary, NSMutableDictionary
DYVal hook_or_fn_0x3578fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x250, local_0x2d0, local_0x350, local_0x3d0, local_0x450, local_0x4d0, local_0x90;
    DYVal local_0xd0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v4, v6, v7, v8;
    if (!arg0) goto label_0x357a14;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x357a14;
    if (v7 > 16) goto label_0x357a1c;
    if (!(*v29[0x10])) goto label_0x357a1c;
    *v29[0x10] = ((*v29[0x10]) - 1);
    r2 = hook_or_fn_0x358694(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x357cbc;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x3579d4;
    r5 = DYMsg(r2, @selector(absoluteString));
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x357c74;
    r8 = DYMsg(r5, @selector(rangeOfString:), @"://");
    if (r8 == 9223372036854775807) goto label_0x357cc4;
    r9 = DYMsg(r5, @selector(length));
    if (r9 <= 0x10000) goto label_0x357a24;
    goto label_0x357c50;

label_0x357a14: ;
    goto label_0x358238;

label_0x357a1c: ;
    goto label_0x358238;

label_0x357a24: ;
    r10 = DYMsg(0, @selector(lowercaseString));
    r11 = DYMsg(r10, @selector(hasPrefix:), @"sslocal://");
    if (!r11) goto label_0x357a54;
    goto label_0x357a6c;

label_0x357a54: ;
    r12 = DYMsg(r10, @selector(hasPrefix:), @"aweme://");
    if (!r12) goto label_0x357b90;

label_0x357a6c: ;
    r13 = DYMsg(0, @selector(rangeOfString:), @"?");
    r14 = DYMsg(0, @selector(rangeOfString:), @"://");
    if (r13 != 9223372036854775807) goto label_0x357ab0;
    goto label_0x357b7c;

label_0x357ab0: ;
    r15 = DYMsg(NSDictionary0__struct, @selector(substringWithRange:), (v0 + v1));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x357b6c;
    r17 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"@:%#");
    r18 = DYMsg(r15, @selector(rangeOfCharacterFromSet:), r17);
    if (r18 != 9223372036854775807) goto label_0x357b6c;
    r19 = DYMsg(NSDictionary0__struct, @selector(substringFromIndex:), (r13 + v1));
    r20 = DYMsg(@"https://native.invalid/?", @selector(stringByAppendingString:), r19);
    goto label_0x357b9c;

label_0x357b7c: ;
    goto label_0x357c48;

label_0x357b90: ;

label_0x357b9c: ;
    r21 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), v2);
    if (!r21) goto label_0x357c24;
    r22 = DYMsg(r21, @selector(scheme));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x357c30;
    r24 = DYMsg(r21, @selector(user));
    r25 = DYMsg(r24, @selector(length));
    if (r25) goto label_0x357c0c;
    r26 = DYMsg(r21, @selector(password));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x35826c;

label_0x357c18: ;
    goto label_0x357c38;
    goto label_0x357c40;

label_0x357c38: ;

label_0x357c40: ;

label_0x357c48: ;

label_0x357c50: ;
    if (!0) goto label_0x357d70;
    if (!(0 & 1)) goto label_0x357c70;
    *v6 = 1;

label_0x357c70: ;
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, 0, r28);
    if ((r29 & 1)) goto label_0x357c94;
    r30 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, 0, r30);
    if (!(r31 & 1)) goto label_0x357cc4;

label_0x357c94: ;
    r32 = DYMsg(v29[0x18], @selector(containsObject:), 0);
    if ((r32 & 1)) goto label_0x357cbc;
    r33 = DYMsg(v29[0x18], @selector(addObject:), 0);
    r34 = DYMsg(0, @selector(count));
    if (r34 <= 0x100) goto label_0x357ccc;
    r35 = DYMsg(v29[0x18], @selector(removeObject:), 0);

label_0x357cbc: ;
    goto label_0x358234;

label_0x357cc4: ;
    goto label_0x358234;

label_0x357ccc: ;
    r36 = DYMsg(DYVal(1)[0xc48], @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, 0, r36);
    if (!(r37 & 1)) goto label_0x357d7c;
    r38 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3d0, 16);
    if (!r38) goto label_0x3581d8;

label_0x357d08: ;

label_0x357d0c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x357d1c;
    r39 = DYCallSDK(objc_enumerationMutation, 0);

label_0x357d1c: ;
    r40 = hook_or_fn_0x3578fc(v8[0], arg1, arg2, arg3);
    if (!r40) goto label_0x358218;
    if ((0 + 1) < r38) goto label_0x357d0c;
    r41 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3d0, 16);
    if (r41) goto label_0x357d08;
    goto label_0x3581d8;

label_0x357d70: ;
    goto label_0x358234;

label_0x357d7c: ;
    r42 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x350, 16);
    if (!r42) goto label_0x3581d8;

label_0x357db0: ;

label_0x357db4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x357dc4;
    r43 = DYCallSDK(objc_enumerationMutation, 0);

label_0x357dc4: ;
    r44 = DYMsg(objc_getClass("NSString"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r44);
    if (!(r45 & 1)) goto label_0x358218;
    r46 = DYMsg(0, @selector(objectForKey:), v8[0]);
    r47 = DYMsg(@[@"room_id", @"roomId", @"roomID", @"room_id_str"], @selector(containsObject:), v8[0]);
    if (!r47) goto label_0x357e28;
    r48 = hook_or_fn_0x356ffc(r46, r44, v8[0]);
    r49 = DYMsg(r48, @selector(isEqual:), arg1);
    if (!(r49 & 1)) goto label_0x358214;
    goto label_0x357e70;

label_0x357e28: ;
    r50 = DYMsg(@[@"activity_id", @"activityId"], @selector(containsObject:), v29[0x18]);
    if (!r50) goto label_0x357e90;
    r51 = hook_or_fn_0x356ffc(r46, v29[0x18]);
    if (!r51) goto label_0x358210;
    r52 = DYMsg(v4, @selector(addObject:), r51);
    r53 = DYMsg(arg2, @selector(addObject:), r51);

label_0x357e6c: ;
    if ((0 + 1) < r42) goto label_0x357db4;
    goto label_0x3581c8;

label_0x357e90: ;
    r54 = DYMsg(v29[0x18], @selector(isEqual:), @"lottery_list");
    if (!r54) goto label_0x357fe4;
    r55 = hook_or_fn_0x358694(r51, @"lottery_list");
    r56 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56, @"lottery_list");
    if (!(r57 & 1)) goto label_0x35820c;
    r58 = DYMsg(r55, @selector(count));
    if (!r58) goto label_0x3584e0;
    r59 = DYMsg(r55, @selector(count));
    if (r59 > 32) goto label_0x3584d8;
    r60 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r60) goto label_0x357fd0;

label_0x357f0c: ;

label_0x357f18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x357f2c;
    r61 = DYCallSDK(objc_enumerationMutation, r55);

label_0x357f2c: ;
    r62 = hook_or_fn_0x358858(v8[0]);
    r63 = DYMsg(r62, @selector(objectForKey:), @"activity_id");
    r64 = hook_or_fn_0x356ffc(r63, @"activity_id");
    if (!r64) goto label_0x3581f8;
    r65 = DYMsg(arg3, @selector(addObject:), r64);
    r66 = DYMsg(arg2, @selector(addObject:), r64);
    r67 = hook_or_fn_0x3578fc(v8[0], arg1, arg2, arg3);
    if (!r67) goto label_0x3581fc;
    if ((0 + 1) < r60) goto label_0x357f18;
    r68 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r68) goto label_0x357f0c;

label_0x357fd0: ;
    goto label_0x357e68;

label_0x357fe4: ;
    r69 = DYMsg(v29[0x18], @selector(isEqual:), @"activity_id_list");
    if (!r69) goto label_0x3580dc;
    r70 = hook_or_fn_0x358694(r46, @"activity_id_list");
    r71 = DYMsg(objc_getClass("NSString"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, r70, r71, @"activity_id_list");
    if (!(r72 & 1)) goto label_0x358040;
    r73 = DYMsg(r70, @selector(componentsSeparatedByString:), @",");
    r74 = DYMsg(v8[0][0xc48], @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, r73, r74, @",");
    if (!(r75 & 1)) goto label_0x35820c;
    r76 = DYMsg(r73, @selector(count));
    if (!r76) goto label_0x35820c;
    r77 = DYMsg(r73, @selector(count));
    if (r77 > 32) goto label_0x35820c;
    r78 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r78) goto label_0x3580d0;

label_0x35807c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35808c;
    r79 = DYCallSDK(objc_enumerationMutation, r73);

label_0x35808c: ;
    r80 = hook_or_fn_0x356ffc(v8[0]);
    if (!r80) goto label_0x358208;
    r81 = DYMsg(arg3, @selector(addObject:), r80);
    r82 = DYMsg(arg2, @selector(addObject:), r80);
    if ((0 + 1) < r78) goto label_0x358080;
    r83 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r83) goto label_0x35807c;
    goto label_0x358160;

label_0x3580dc: ;
    r84 = DYMsg(@[@"sec_shop_id", @"scene", @"extra"], @selector(containsObject:), r83);
    if (!r84) goto label_0x358168;
    r85 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, r46, r85, r83);
    if (!(r86 & 1)) goto label_0x35811c;
    r87 = DYMsg(r46, @selector(stringValue));
    r88 = DYMsg(objc_getClass("NSString"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, r87, r88, r83);
    if (!(r89 & 1)) goto label_0x358180;
    r90 = DYMsg(r87, @selector(length));
    if (r90 > 0x2000) goto label_0x358180;
    r91 = DYMsg((0 + 1), @selector(objectForKey:), r83);
    if (!r91) goto label_0x358158;
    r92 = DYMsg(r91, @selector(isEqual:), r87);
    if (!r92) goto label_0x358514;
    r93 = DYMsg((0 + 1), @selector(setObject:forKey:), r87, r83);
    goto label_0x357e68;

label_0x358168: ;
    r94 = DYMsg(@[@"log", @"logs", @"trace", @"tracking", @"trackParams", @"log_params", @"event_params", @"extra"], @selector(containsObject:), v29[0x18]);
    if (!(r94 & 1)) goto label_0x35818c;
    goto label_0x357e6c;

label_0x358180: ;
    goto label_0x357e70;

label_0x35818c: ;
    r95 = hook_or_fn_0x3578fc(r87, arg1, arg2, arg3);
    if (!(r95 & 1)) goto label_0x358214;
    goto label_0x357e70;
    r96 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x350, 16);
    if (r96) goto label_0x357db0;

label_0x3581d8: ;
    r97 = DYMsg(v29[0x18], @selector(removeObject:), 0);
    r98 = DYMsg(arg2, @selector(count));
    goto label_0x358230;

label_0x3581f8: ;

label_0x3581fc: ;

label_0x358210: ;

label_0x358218: ;
    r99 = DYMsg(v29[0x18], @selector(removeObject:), 0);

label_0x358230: ;
    if (stack_chk_guard != v8) goto label_0x358690;
    return 0;

label_0x35826c: ;
    r100 = DYMsg(0, @selector(port));
    if (r100) goto label_0x357c14;
    r101 = DYMsg(0, @selector(scheme));
    r102 = DYMsg(r101, @selector(lowercaseString));
    r103 = DYMsg(@[@"http", @"https", @"sslocal", @"aweme"], @selector(containsObject:), r102);
    if (!r103) goto label_0x3584e8;
    if ((0 & 1)) goto label_0x35837c;
    r104 = DYMsg(0, @selector(scheme));
    r105 = DYMsg(r104, @selector(lowercaseString));
    r106 = DYMsg(r105, @selector(isEqual:), @"https");
    if (!r106) goto label_0x358374;
    r107 = DYMsg(0, @selector(host));
    r108 = DYMsg(r107, @selector(lowercaseString));
    r109 = DYMsg(r108, @selector(isEqual:), @"lf-webcast-sourcecdn-tos.bytegecko.com");
    if (!r109) goto label_0x35836c;
    r110 = DYMsg(0, @selector(percentEncodedPath));
    r111 = DYMsg(r110, @selector(containsString:), @"%");
    if (!(r111 & 1)) goto label_0x35851c;

label_0x35837c: ;

label_0x358380: ;
    r112 = DYMsg(0, @selector(queryItems));
    r113 = DYMsg(r112, @selector(count));
    if (r113 > 0x100) goto label_0x3584ec;
    r114 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r115 = DYMsg(0, @selector(queryItems));
    r116 = DYMsg(r115, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x450, 16);
    if (!r116) goto label_0x3584c8;

label_0x3583d8: ;

label_0x3583dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3583ec;
    r117 = DYCallSDK(objc_enumerationMutation, r115);

label_0x3583ec: ;
    r118 = DYMsg(v8[0], @selector(value));
    r119 = DYMsg(v8[0], @selector(name));
    if (!r118) goto label_0x358498;
    r120 = DYMsg(r114, @selector(objectForKey:), r119);
    if (!r120) goto label_0x35845c;
    r121 = DYMsg(v8[0], @selector(value));
    r122 = DYMsg(r120, @selector(isEqual:), r121);
    if (!(r122 & 1)) goto label_0x3584f4;

label_0x35845c: ;
    r123 = DYMsg(v8[0], @selector(value));
    r124 = DYMsg(v8[0], @selector(name));
    r125 = DYMsg(r114, @selector(setObject:forKey:), r123, r124);
    goto label_0x3584ac;

label_0x358498: ;
    r126 = DYMsg(@[@"room_id", @"roomId", @"roomID", @"room_id_str", @"activity_id", @"activityId", @"activity_id_list"], @selector(containsObject:), r122);
    if ((r126 & 1)) goto label_0x3584f8;
    if ((0 + 1) < r116) goto label_0x3583dc;
    r127 = DYMsg(r115, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x450, 16);
    if (r127) goto label_0x3583d8;
    goto label_0x358500;

label_0x3584d8: ;

label_0x3584e0: ;
    goto label_0x35820c;

label_0x3584e8: ;

label_0x3584ec: ;
    goto label_0x358504;

label_0x358504: ;
    goto label_0x357c18;

label_0x358514: ;
    goto label_0x35820c;

label_0x35851c: ;
    r128 = DYMsg(0, @selector(path));
    r129 = DYMsg(r128, @selector(containsString:), @"/../");
    if ((r129 & 1)) goto label_0x35837c;
    r130 = DYMsg(@[@"small_icon", @"bottom_more_task_panel", @"result_panel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, (v29 - 0xe0), 16);
    if (!r130) goto label_0x35837c;

label_0x358580: ;

label_0x358588: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3585a0;
    r131 = DYCallSDK(objc_enumerationMutation, @[@"small_icon", @"bottom_more_task_panel", @"result_panel"]);

label_0x3585a0: ;
    r132 = DYMsg(@[@"js", @"html"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x4d0, 16);
    if (!r132) goto label_0x358664;

label_0x3585d4: ;

label_0x3585d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3585f0;
    r133 = DYCallSDK(objc_enumerationMutation, @[@"js", @"html"]);

label_0x3585f0: ;
    r134 = DYMsg(0, @selector(path));
    r135 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"/fe_lynx_ecommerce_lottery/%@/template.%@");
    r136 = DYMsg(r134, @selector(hasSuffix:), r135);
    if ((0 + 1) < r132) goto label_0x3585d8;
    r137 = DYMsg(@[@"js", @"html"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x4d0, 16);
    if (r137) goto label_0x3585d4;

label_0x358664: ;
    if ((r136 + 1) < v8) goto label_0x358588;
    r138 = DYMsg(@[@"small_icon", @"bottom_more_task_panel", @"result_panel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, (v29 - 0xe0), 16);
    if (r138) goto label_0x358580;
    goto label_0x358380;

label_0x358690: ;

label_0x3579d4: ;
label_0x357b6c: ;
label_0x357c0c: ;
label_0x357c14: ;
label_0x357c24: ;
label_0x357c30: ;
label_0x357c74: ;
label_0x357e68: ;
label_0x357e70: ;
label_0x358040: ;
label_0x358080: ;
label_0x3580d0: ;
label_0x35811c: ;
label_0x358158: ;
label_0x358160: ;
label_0x3581c8: ;
label_0x358208: ;
label_0x35820c: ;
label_0x358214: ;
label_0x358234: ;
label_0x358238: ;
label_0x35836c: ;
label_0x358374: ;
label_0x3584ac: ;
label_0x3584c8: ;
label_0x3584f4: ;
label_0x3584f8: ;
label_0x358500: ;
    return (DYVal)DYVal();
}

// [0x358694..0x358858] // Refs: NSCharacterSet, NSJSONSerialization, NSString
DYVal hook_or_fn_0x358694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal stack_chk_guard, w0, w8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3586cc;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 <= 0x100000) goto label_0x3586d8;
    goto label_0x35883c;
    goto label_0x35883c;

label_0x3586d8: ;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(hasPrefix:), @"{");
    if ((r6 & 1)) goto label_0x358720;
    r7 = DYMsg(r5, @selector(hasPrefix:), @"[");
    if (!(r7 & 1)) goto label_0x358830;

label_0x358720: ;
    r8 = DYMsg(r5, @selector(length));
    if (0 >= r8) goto label_0x3587e4;
    r9 = DYMsg(r5, @selector(characterAtIndex:), 0);
    if (!(0 & 1)) goto label_0x358780;
    goto label_0x3587dc;

label_0x358780: ;
    if (r9 != 0x5c) goto label_0x35878c;
    goto label_0x3587dc;

label_0x35878c: ;
    if (w8 != 0x5b) goto label_0x3587b0;
    if (0 == 24) goto label_0x3587f4;
    (&local_0x8)[0] = w0;
    goto label_0x3587dc;

label_0x3587b0: ;
    if (w8 != 0x7d) goto label_0x3587d8;
    if (!(0 + 1)) goto label_0x3587f4;
    if (((w0 == 0x7d) ? DYVal(123 ) : DYVal(91)) != &local_0x8[((0 + 1) - 1)]) goto label_0x3587f4;

label_0x3587d8: ;

label_0x3587dc: ;
    goto label_0x358740;

label_0x3587e4: ;
    if (!((((0 + 1) - 1) != 0) & 1)) goto label_0x3587fc;

label_0x3587f4: ;
    goto label_0x358838;

label_0x3587fc: ;
    r10 = DYMsg(r5, @selector(dataUsingEncoding:), 4);
    r11 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r10, 0, 0);
    goto label_0x358838;
    if (stack_chk_guard != stack_chk_guard) goto label_0x358854;
    return arg0;

label_0x358854: ;

label_0x3586cc: ;
label_0x358740: ;
label_0x358830: ;
label_0x358838: ;
label_0x35883c: ;
    return (DYVal)DYVal();
}

// [0x358858..0x358890] // Refs: NSDictionary
DYVal hook_or_fn_0x358858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(0));
}

// [0x358890..0x358b14] // Refs: NSArray, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x358890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = hook_or_fn_0x3570cc(arg0, @"containerPayload", arg2, arg3);
    if (!r2) goto label_0x3588e8;
    r3 = DYMsg(r1, @selector(setObject:forKey:), r2, @"containerPayload");

label_0x3588e8: ;
    r4 = hook_or_fn_0x3570cc(arg0, @"shortTouchInfo");
    r5 = DYMsg(@[@"shortTouchURL", @"shortTouchFallbackURL", @"jumpSchema", @"subItemListArray"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r5) goto label_0x358984;

label_0x358930: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x358940;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"shortTouchURL", @"shortTouchFallbackURL", @"jumpSchema", @"subItemListArray"]);

label_0x358940: ;
    r7 = hook_or_fn_0x3570cc(r4, v8[0]);
    if (!r7) goto label_0x358968;
    r8 = DYMsg(r1, @selector(setObject:forKey:), r7, v8[0]);
    if ((0 + 1) < r5) goto label_0x358934;
    r9 = DYMsg(@[@"shortTouchURL", @"shortTouchFallbackURL", @"jumpSchema", @"subItemListArray"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r9) goto label_0x358930;

label_0x358984: ;
    r10 = hook_or_fn_0x3570cc(r4, @"subItemListArray");
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x358ae8;
    r13 = DYMsg(r10, @selector(count));
    if (r13 > 32) goto label_0x358ae8;
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r15 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r15) goto label_0x358ac4;

label_0x3589f4: ;

label_0x3589f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x358a08;
    r16 = DYCallSDK(objc_enumerationMutation, r10);

label_0x358a08: ;
    r17 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r18 = DYMsg(@[@"shortTouchURL", @"shortTouchFallbackURL", @"jumpSchema"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r18) goto label_0x358a94;

label_0x358a30: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x358a40;
    r19 = DYCallSDK(objc_enumerationMutation, @[@"shortTouchURL", @"shortTouchFallbackURL", @"jumpSchema"]);

label_0x358a40: ;
    r20 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    if (!r20) goto label_0x358a7c;
    r21 = hook_or_fn_0x3570cc(v8[0], v8[0]);
    r22 = DYMsg(r17, @selector(setObject:forKey:), r21, v8[0]);
    if ((0 + 1) < r18) goto label_0x358a34;
    r23 = DYMsg(@[@"shortTouchURL", @"shortTouchFallbackURL", @"jumpSchema"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r23) goto label_0x358a30;
    r24 = DYMsg(r17, @selector(count));
    if (!r24) goto label_0x358aa4;
    r25 = DYMsg(r14, @selector(addObject:), r17);
    if ((0 + 1) < r15) goto label_0x3589f8;
    r26 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r26) goto label_0x3589f4;
    r27 = DYMsg(r17, @selector(setObject:forKey:), r14, @"subItemListArray");
    if (stack_chk_guard != r15) goto label_0x358b10;
    return r17;

label_0x358b10: ;

label_0x358934: ;
label_0x358968: ;
label_0x358a34: ;
label_0x358a7c: ;
label_0x358a94: ;
label_0x358aa4: ;
label_0x358ac4: ;
label_0x358ae8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLNativeCall

@implementation DY778SLNativeCall

// [0x356b74..0x356cb4]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x356c6c;
    r2 = DYMsg(self, @selector(finished));
    if ((r2 & 1)) goto label_0x356ca4;
    r3 = DYMsg(self, @selector(setFinished:), 1);
    r4 = DYMsg(self, @selector(host));
    r5 = DYMsg(self, @selector(room));
    r6 = DYMsg(self, @selector(account));
    r7 = hook_or_fn_0x356d4c(r4, r5, r6, error);
    if ((r7 & 1)) goto label_0x356c14;
    r8 = hook_or_fn_0x356dbc(2, @"直播间或账号已切换", r6, error);

label_0x356c14: ;
    r9 = DYMsg(self, @selector(response));
    r10 = DYMsg(self, @selector(setResponse:), 0);
    r11 = DYMsg(self, @selector(setKeeper:), 0);
    if (!r9) goto label_0x356c64;
    r12 = DYMsg(self, @selector(started));
    r13 = hook_or_fn_0x356e44(r8, r12, 0);
    r14 = (r9[0x10])(r9, 0, r13);

label_0x356c64: ;
    goto label_0x356ca0;
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);

label_0x356ca0: ;
    return;

label_0x356c6c: ;
label_0x356ca4: ;
    return;
}

// [0x356cb4..0x356cc8]
- (id)host {
    return self->_host;
}

// [0x356cc8..0x356ccc]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x356ccc..0x356cd0]
- (id)room {
    return self->_room;
}

// [0x356cd0..0x356cd4]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x356cd4..0x356cd8]
- (id)account {
    return self->_account;
}

// [0x356cd8..0x356cdc]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x356cdc..0x356ce0]
- (id /* block */)response {
    return self->_response;
}

// [0x356ce0..0x356ce4]
- (void)setResponse:(id /* block */)response {
    self->_response = response;
    return;
}

// [0x356ce4..0x356ce8]
- (id)keeper {
    return self->_keeper;
}

// [0x356ce8..0x356d04]
- (void)setKeeper:(id)keeper {
    self->_keeper = keeper;
    return;
}

// [0x356d04..0x356d08]
- (BOOL)finished {
    return self->_finished;
}

// [0x356d08..0x356d0c]
- (void)setFinished:(BOOL)finished {
    self->_finished = finished;
    return;
}

// [0x356d0c..0x356d10]
- (BOOL)started {
    return self->_started;
}

// [0x356d10..0x356d14]
- (void)setStarted:(BOOL)started {
    self->_started = started;
    return;
}


@end
