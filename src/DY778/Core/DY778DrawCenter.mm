// ============================================================================
//  DY778DrawCenter.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778DrawCenter : NSObject
//  Layout    : Binary Class @ 0x883f90 | Instance Size: 48 bytes
//  Members   : 6 ivars, 6 properties, 25 methods, 17 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWERouter, DY778DrawCard, NSArray, NSDate, NSDictionary, NSMutableArray, NSMutableDictionary, NSNotificationCenter (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x222760..0x222764]
DYVal hook_or_fn_0x222760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(tick));
}

// [0x222764..0x2227f0]
DYVal hook_or_fn_0x222764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(monotonic));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg1);
    r3 = DYMsg(arg0[0x20], @selector(monotonic));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), arg2);
    r5 = DYMsg(r2, @selector(compare:), r4);
    return r5;
}

// [0x2227f0..0x222818]
DYVal hook_or_fn_0x2227f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(close:), arg1);
    return *(arg0 + 0x20);
}

// [0x222818..0x2229f0] // Refs: UIApplication, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x222818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(card));
    if (r1 != arg0[0x28]) goto label_0x2228a4;
    r2 = DYMsg(arg0[0x20], @selector(dismissing));
    if ((r2 & 1)) goto label_0x2228a4;
    r3 = DYMsg(arg0[0x28], @selector(view));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x2228a0;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (!r6) goto label_0x2228e4;

label_0x2228a8: ;
    r7 = DYMsg(arg0[0x20], @selector(card));
    if (r7 == arg0[0x28]) goto label_0x2228cc;

label_0x2228c4: ;
    return v0;
    return DYMsg(arg0[0x20], @selector(close:), 0);

label_0x2228e4: ;
    r8 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"room");
    r9 = hook_or_fn_0x3030c8(r8, @"room");
    if ((r9 & 1)) goto label_0x2228a8;
    r10 = DYMsg(arg0[0x30], @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"shown");
    r11 = DYMsg(arg0[0x20], @selector(records));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), arg0[0x38]);
    if (!r12) goto label_0x222974;
    r13 = DYMsg(arg0[0x20], @selector(records));
    r14 = DYMsg(r13, @selector(setObject:forKeyedSubscript:), arg0[0x30], arg0[0x38]);

label_0x222974: ;
    r15 = DYMsg(arg0[0x20], @selector(save));
    r16 = DYMsg(r15, @selector(remaining:), arg0[0x38]);
    r17 = DYMsg(arg0[0x30], @selector(updateRemaining:), arg0[0x38]);
    r18 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"kind");
    r19 = DYMsg(r18, @selector(stringByAppendingString:), @".haptics");
    r20 = hook_or_fn_0x190cc4(r19, @".haptics");
    if (!r20) goto label_0x2228c4;
    r21 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r22 = DYMsg(r21, @selector(impactOccurred));
    return r21;

label_0x2228a0: ;
label_0x2228a4: ;
label_0x2228cc: ;
    return (DYVal)DYVal();
}

// [0x2229f0..0x222bb8] // Refs: AWERouter
DYVal hook_or_fn_0x2229f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal v21, v30;
    double d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(setCard:), 0);
    r2 = DYMsg(arg0[0x20], @selector(setDismissing:), 0);
    if (arg0[0x30] != 1) goto label_0x222b7c;
    if (arg0[0x31] != 1) goto label_0x222b7c;
    r3 = DYMsg(r2, @selector(enabled:), 0);
    if (!r3) goto label_0x222b7c;
    r4 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"account");
    r5 = hook_or_fn_0x191df0(r4, v30, @"account", arg3);
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x222b54;
    r7 = hook_or_fn_0x222ed0(r6, v30, r5, arg3);
    r8 = DYMsg(v21, @selector(remaining:), r7);
    if (d8 <= 0.0) goto label_0x222b7c;
    r9 = hook_or_fn_0x223508(arg0[0x28], v30, r7, arg3);
    r10 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", v30, r7, arg3);
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), @selector(methodSignatureForSelector:), r10);
    r12 = DYMsg(r9, @selector(length));
    if (!r12) goto label_0x222b5c;
    r13 = DYMsg(r11, @selector(numberOfArguments));
    if (r13 != 3) goto label_0x222b5c;
    r14 = DYMsg(r11, @selector(methodReturnType));
    if (!(*DYVal(r14))) goto label_0x222afc;
    if ((*DYVal(r14)) == 0x63) goto label_0x222afc;
    if ((*DYVal(r14)) != 0x42) goto label_0x222b5c;
    r15 = DYMsg(r11, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r15)) != 64) goto label_0x222bac;
    r16 = hook_or_fn_0x223508(arg0[0x28], v30, 2, arg3);
    r17 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", v30, 2, arg3);
    r18 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r17, r16);
    goto label_0x222b68;
    goto label_0x222b78;
    if (!@"当前版本暂不支持快捷进入直播间") goto label_0x222b78;
    r19 = hook_or_fn_0x192488(@"当前版本暂不支持快捷进入直播间", r17, r16, arg3);
    r20 = DYCallSDK(dispatch_time, 0, 0x17d78400, r16, arg3);
    r21 = DYCallSDK(dispatch_after, r20, dispatch_main_q, &local_0x8, arg3);
    return r21;

label_0x222bac: ;
    goto label_0x222b6c;

label_0x222afc: ;
label_0x222b54: ;
label_0x222b5c: ;
label_0x222b68: ;
label_0x222b6c: ;
label_0x222b78: ;
label_0x222b7c: ;
    return (DYVal)DYVal();
}

// [0x222bb8..0x222bbc]
DYVal hook_or_fn_0x222bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(tick));
}

// [0x222bbc..0x222c24]
DYVal hook_or_fn_0x222bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88e2b0 != -1) goto label_0x222c0c;

label_0x222bd4: ;
    r1 = DYCallSDK(mach_continuous_time);
    return r1;

label_0x222c0c: ;
    r2 = DYCallSDK(dispatch_once, 0x88e2b0, __global_block_0x222cec);
    goto label_0x222bd4;
    return (DYVal)DYVal();
}

// [0x222c24..0x222cec]
DYVal hook_or_fn_0x222c24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0[0x20], @selector(records));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg1);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"deadline");
    r4 = DYMsg(arg0[0x20], @selector(records));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), arg2);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"deadline");
    r7 = DYMsg(r3, @selector(compare:), r6);
    return r7;
}

// [0x222cec..0x222cf8] // GlobalBlock struct @ 0x743a40
DYVal __global_block_invoke_0x222cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(mach_timebase_info, 0x88e2a8, arg1, arg2, arg3);
}

// [0x222cf8..0x222cfc]
DYVal hook_or_fn_0x222cf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(tick));
}

// [0x222cfc..0x222d1c]
DYVal hook_or_fn_0x222cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x222d80..0x222da4]
DYVal hook_or_fn_0x222d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88e298 = r1;
    return g_data_0x88e298;
}

// [0x222da4..0x222e68] // Refs: NSString
DYVal hook_or_fn_0x222da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x222e40;

label_0x222de0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x222df0;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x190d78(arg0[0x20], (*DYVal(v8))[0]);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x222e20;
    r6 = DYMsg(r3, @selector(length));
    if (r6) goto label_0x222e48;
    if ((0 + 1) < r1) goto label_0x222de4;
    r7 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x222de0;
    goto label_0x222e48;

label_0x222e40: ;
    if (stack_chk_guard != v8) goto label_0x222e64;
    return @"";

label_0x222e64: ;

label_0x222de4: ;
label_0x222df0: ;
label_0x222e20: ;
label_0x222e48: ;
    return (DYVal)DYVal();
}

// [0x222e68..0x222ea0] // Refs: DY778DrawCenter
DYVal hook_or_fn_0x222e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778DrawCenter"), @selector(shared));
    r2 = DYMsg(r1, @selector(remember:), arg0[0x20]);
    return r1;
}

// [0x222ea0..0x222ed0] // GlobalBlock struct @ 0x743a20 | Refs: DY778DrawCenter
DYVal __global_block_invoke_0x222ea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DY778DrawCenter"), @selector(shared));
    r2 = DYMsg(r1, @selector(tick));
    return r1;
}

// [0x222ed0..0x222f94] // Refs: NSString
DYVal hook_or_fn_0x222ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(objectForKey:), @"account");
    r2 = DYMsg(arg0, @selector(objectForKey:), @"kind");
    r3 = DYMsg(arg0, @selector(objectForKey:), @"room");
    r4 = DYMsg(arg0, @selector(objectForKey:), @"activity");
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@/%@");
    return r5;
}

// [0x222f94..0x22344c] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x222f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x10, local_0x50, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (stack_chk_guard > 9218868437227405311) goto label_0x223418;
    if (!(r2 & 1)) goto label_0x223418;
    r3 = DYMsg(arg0, @selector(objectForKey:), @"account");
    r4 = hook_or_fn_0x22344c(r3, r1, @"account", arg3);
    if (!(r4 & 1)) goto label_0x223410;
    r5 = DYMsg(arg0, @selector(objectForKey:), @"room");
    r6 = hook_or_fn_0x22344c(r5, r1, @"room", arg3);
    if (!r6) goto label_0x22340c;
    r7 = DYMsg(arg0, @selector(objectForKey:), @"activity");
    r8 = DYMsg(arg0, @selector(objectForKey:), @"kind");
    r9 = hook_or_fn_0x22344c(r7, r1, @"kind", arg3);
    if (!(r9 & 1)) goto label_0x223394;
    r10 = DYMsg(arg0, @selector(objectForKey:), @"kind");
    r11 = DYMsg(@[@"lucky", @"superLucky"], @selector(containsObject:), ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)));
    if (!r11) goto label_0x2233fc;
    r12 = DYMsg(arg0, @selector(objectForKey:), @"confirmed");
    r13 = DYMsg(r12, @selector(isEqual:), kCFBooleanTrue);
    if (!r13) goto label_0x2233f8;
    r14 = DYMsg(arg0, @selector(objectForKey:), @"deadline");
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"deadline", arg3);
    if (!(r16 & 1)) goto label_0x22343c;
    r17 = DYMsg(arg0, @selector(objectForKey:), @"deadline");
    r18 = DYMsg(r17, @selector(doubleValue));
    if (r16 > 9218868437227405311) goto label_0x223414;
    r19 = DYMsg(arg0, @selector(objectForKey:), @"account");
    r20 = DYMsg(arg0, @selector(objectForKey:), @"room");
    r21 = DYMsg(arg0, @selector(objectForKey:), @"activity");
    r22 = DYMsg(arg0, @selector(objectForKey:), @"kind");
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d8 + 86400));
    r24 = DYMsg(arg0, @selector(objectForKey:), @"shown");
    r25 = DYMsg(r24, @selector(isEqual:), kCFBooleanTrue);
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r25);
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), &local_0xd0, 7);
    r28 = DYMsg(r27, @selector(mutableCopy));
    r29 = DYMsg(@[@"name", @"handle", @"avatar", @"prize"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r29) goto label_0x223340;

label_0x2232c0: ;
    if ((*DYVal(v8)) == g_data_0x794dc8) goto label_0x2232d8;
    r30 = DYCallSDK(objc_enumerationMutation, @[@"name", @"handle", @"avatar", @"prize"]);
    r31 = DYMsg(arg0, @selector(objectForKey:), (*DYVal(v8))[0]);
    r32 = DYMsg((*DYVal(v8))[0], @selector(isEqual:), @"avatar");
    r33 = hook_or_fn_0x2234c0(r31, ((r32 != 0) ? DYVal(0x800 ) : DYVal(256)), @"avatar");
    r34 = DYMsg(r28, @selector(setObject:forKey:), r33, (*DYVal(v8))[0]);
    if ((0 + 1) < r29) goto label_0x2232c4;
    r35 = DYMsg(@[@"name", @"handle", @"avatar", @"prize"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r35) goto label_0x2232c0;

label_0x223340: ;
    r36 = DYMsg(arg0, @selector(objectForKey:), @"ownerID");
    r37 = hook_or_fn_0x22344c(r36, @"ownerID");
    if (!r37) goto label_0x223418;
    r38 = DYMsg(arg0, @selector(objectForKey:), @"ownerID");
    r39 = DYMsg(r28, @selector(setObject:forKey:), r38, @"ownerID");
    goto label_0x223418;

label_0x223394: ;
    r40 = DYMsg(r33, @selector(isEqual:), @"superLucky");
    if (!r40) goto label_0x2233f0;
    r41 = DYMsg(objc_getClass("NSString"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r31, r41, @"superLucky");
    if (!(r42 & 1)) goto label_0x2233f0;
    r43 = DYMsg(r31, @selector(hasPrefix:), @"group:");
    if (!r43) goto label_0x2233f0;
    r44 = DYMsg(r31, @selector(substringFromIndex:), 6);
    r45 = hook_or_fn_0x22344c(r44, r41, 6);
    if ((r45 & 1)) goto label_0x22306c;
    goto label_0x223404;

label_0x2233f0: ;
    goto label_0x223400;

label_0x2233fc: ;

label_0x223400: ;

label_0x223414: ;
    if (stack_chk_guard != v8) goto label_0x223448;
    return 0;

label_0x22343c: ;
    goto label_0x223418;

label_0x223448: ;

label_0x22306c: ;
label_0x2232c4: ;
label_0x2232d8: ;
label_0x2233f8: ;
label_0x223404: ;
label_0x22340c: ;
label_0x223410: ;
label_0x223418: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778DrawCenter

@implementation DY778DrawCenter

// [0x221200..0x2214a0] // Keys: DYInsSparkPreferencesChangedNotification
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x40, local_0x98, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778DrawCenter")), @selector(init));
    if (!r1) goto label_0x221488;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x10) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r4, @selector(timeIntervalSince1970));
    r6 = hook_or_fn_0x222bbc(r4, @selector(init));
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(objectForKey:), @"drawReminders.records");
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"drawReminders.records");
    if (!(r10 & 1)) goto label_0x2213b0;
    r11 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r11) goto label_0x2213a8;

label_0x2212e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2212f4;
    r12 = DYCallSDK(objc_enumerationMutation, r8);

label_0x2212f4: ;
    r13 = DYMsg(r1[0x10], @selector(count));
    if (r13 > 0x7f) goto label_0x2213a8;
    r14 = hook_or_fn_0x222f94(v8[0]);
    if (!r14) goto label_0x22138c;
    r15 = hook_or_fn_0x222ed0(r14);
    r16 = DYMsg(r1[0x10], @selector(setObject:forKeyedSubscript:), r14, r15);
    r17 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"deadline");
    r18 = DYMsg(r17, @selector(doubleValue));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((d9 + d0) - d8));
    r20 = DYMsg(r1[0x18], @selector(setObject:forKeyedSubscript:), r19, r15);
    if ((0 + 1) < r11) goto label_0x2212e8;
    r21 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r21) goto label_0x2212e4;

label_0x2213b0: ;
    r22 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r23 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 3);
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xb0, 16);
    if (!r24) goto label_0x221454;

label_0x221414: ;
    if ((*DYVal(v8)) == g_data_0x77da28) goto label_0x221428;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x221428: ;
    r26 = DYMsg(r22, @selector(addObserver:selector:name:object:), r1, @selector(changed:), v8[0], 0);
    if ((0 + 1) < r24) goto label_0x22141c;
    r27 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xb0, 16);
    if (r27) goto label_0x221414;
    r28 = DYMsg(r22, @selector(addObserver:selector:name:object:), r1, @selector(keyboard:), DYVal(UIKeyboardWillShowNotification), 0);
    r29 = DYMsg(r22, @selector(addObserver:selector:name:object:), r1, @selector(keyboard:), DYVal(UIKeyboardWillHideNotification), 0);
    if (stack_chk_guard != UIKeyboardWillHideNotification) goto label_0x22149c;
    return r1;

label_0x22149c: ;

label_0x2212e8: ;
label_0x22138c: ;
label_0x2213a8: ;
label_0x22141c: ;
label_0x221454: ;
label_0x221488: ;
    return (id)DYVal();
}

// [0x2214a0..0x221590]
- (void)armTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = DYMsg(self, @selector(timer));
    if (r1) goto label_0x221578;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r3 = DYMsg(self, @selector(setTimer:), r2);
    r4 = DYMsg(self, @selector(timer));
    r5 = DYMsg(r4, @selector(setTolerance:), r2);
    r6 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r7 = DYMsg(self, @selector(timer));
    r8 = DYMsg(r6, @selector(addTimer:forMode:), r7, DYVal(NSRunLoopCommonModes));

label_0x221578: ;
    return;
    goto label_0x221584;
    r9 = __Unwind_Resume(v0);

label_0x221584: ;
    return;
}

// [0x221590..0x2215fc]
- (void)save {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(self, @selector(records));
    r3 = DYMsg(r2, @selector(allValues));
    r4 = DYMsg(r1, @selector(setObject:forKey:), r3, @"drawReminders.records");
    return;
}

// [0x2215fc..0x221654]
- (BOOL)enabled:(id)enabled {
    DYVal r1, r2, r3;
    r1 = DYMsg(enabled, @selector(objectForKeyedSubscript:), @"kind");
    r2 = DYMsg(r1, @selector(stringByAppendingString:), @".drawReminder");
    r3 = hook_or_fn_0x190cc4(r2, @".drawReminder");
    return r3;
}

// [0x221654..0x2216b0]
- (double)remaining:(id)remaining {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(monotonic));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), remaining);
    r3 = DYMsg(r2, @selector(doubleValue));
    r4 = hook_or_fn_0x222bbc(r3, remaining);
    return remaining;
}

// [0x2216b0..0x2216ec]
- (void)keyboard:(id)keyboard {
    DYVal r1, r2, r3;
    r1 = DYMsg(keyboard, @selector(name));
    r2 = DYMsg(r1, @selector(isEqual:), DYVal(UIKeyboardWillShowNotification));
    r3 = DYMsg(self, @selector(setKeyboardVisible:), r2);
    return;
}

// [0x2216ec..0x221718]
- (void)changed:(id)changed {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, changed);
    return;
}

// [0x221718..0x2219b0]
- (void)remember:(id)remember {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    r3 = hook_or_fn_0x222f94(remember, v30, remember);
    if (!r3) goto label_0x2219a4;
    r4 = DYMsg(self, @selector(enabled:), r3);
    if (!r4) goto label_0x2219a4;
    r5 = hook_or_fn_0x222ed0(r3, v30, r3);
    r6 = DYMsg(self, @selector(records));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), r5);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"shown");
    r9 = DYMsg(r8, @selector(boolValue));
    if ((r9 & 1)) goto label_0x22199c;
    r10 = DYMsg(r3, @selector(mutableCopy));
    if (!r7) goto label_0x221824;
    r11 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"deadline");
    r12 = DYMsg(r11, @selector(doubleValue));
    r13 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"deadline");
    r14 = DYMsg(r13, @selector(doubleValue));
    if (d8 > 2) goto label_0x221998;

label_0x221824: ;
    r15 = DYMsg(self, @selector(records));
    r16 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r10, r5);
    r17 = hook_or_fn_0x222bbc(r15, r10, r5);
    r18 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"deadline");
    r19 = DYMsg(r18, @selector(doubleValue));
    r20 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r21 = DYMsg(r20, @selector(timeIntervalSince1970));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((d8 + d0) - d0));
    r23 = DYMsg(self, @selector(monotonic));
    r24 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), r22, r5);
    r25 = DYMsg(self, @selector(records));
    r26 = DYMsg(r25, @selector(count));
    if (r26 < 0x81) goto label_0x22198c;
    r27 = DYMsg(self, @selector(records));
    r28 = DYMsg(r27, @selector(allKeys));
    r29 = DYMsg(r28, @selector(sortedArrayUsingComparator:), &local_0x8);
    r30 = DYMsg(r29, @selector(firstObject));
    r31 = DYMsg(self, @selector(records));
    r32 = DYMsg(r31, @selector(removeObjectForKey:), r30);
    r33 = DYMsg(self, @selector(monotonic));
    r34 = DYMsg(r33, @selector(removeObjectForKey:), r30);

label_0x22198c: ;
    r35 = DYMsg(self, @selector(save));
    r36 = DYMsg(self, @selector(tick));

label_0x2219a4: ;
    return;

label_0x221998: ;
label_0x22199c: ;
    return;
}

// [0x2219b0..0x221b58]
- (BOOL)canPresent:(id)canPresent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!canPresent) goto label_0x221a44;
    r1 = DYMsg(canPresent, @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x221a40;
    r3 = DYMsg(canPresent, @selector(presentedViewController));
    if (r3) goto label_0x221a38;
    r4 = DYMsg(canPresent, @selector(isBeingPresented));
    if ((r4 & 1)) goto label_0x221a38;
    r5 = DYMsg(canPresent, @selector(isBeingDismissed));
    if ((r5 & 1)) goto label_0x221a38;
    r6 = DYMsg(self, @selector(keyboardVisible));
    if ((r6 & 1)) goto label_0x221a38;
    r7 = DYMsg(self, @selector(dismissing));
    if (!(r7 & 1)) goto label_0x221a60;

label_0x221a44: ;
    if (stack_chk_guard != v8) goto label_0x221b54;
    return 0;

label_0x221a60: ;
    r8 = DYMsg(objc_getClass("UIAlertController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, canPresent, r8);
    if ((r9 & 1)) goto label_0x221a44;

label_0x221a8c: ;
    if (!canPresent) goto label_0x221b4c;
    r10 = DYMsg(canPresent, @selector(class));
    r11 = DYCallSDK(NSStringFromClass, r10);
    r12 = DYMsg(r11, @selector(lowercaseString));
    r13 = DYMsg(@[@"pay", @"cashier", @"orderconfirm", @"captcha", @"verify", @"camera", @"record", @"auth"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r13) goto label_0x221afc;

label_0x221acc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x221adc;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"pay", @"cashier", @"orderconfirm", @"captcha", @"verify", @"camera", @"record", @"auth"]);
    r15 = DYMsg(r12, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r15 & 1)) goto label_0x221b48;
    if ((0 + 1) < r13) goto label_0x221ad0;
    r16 = DYMsg(@[@"pay", @"cashier", @"orderconfirm", @"captcha", @"verify", @"camera", @"record", @"auth"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x221acc;
    r17 = DYMsg(canPresent, @selector(parentViewController));
    if (r17) goto label_0x221b2c;
    r18 = DYMsg(canPresent, @selector(presentingViewController));
    if (r17) goto label_0x221b3c;
    goto label_0x221a8c;
    goto label_0x221a48;

label_0x221b54: ;

label_0x221a38: ;
label_0x221a40: ;
label_0x221a48: ;
label_0x221ad0: ;
label_0x221adc: ;
label_0x221afc: ;
label_0x221b2c: ;
label_0x221b3c: ;
label_0x221b48: ;
label_0x221b4c: ;
    return (BOOL)DYVal();
}

// [0x221b58..0x221c90]
- (void)close:(BOOL)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(self, @selector(card));
    if (!r1) goto label_0x221c88;
    r2 = DYMsg(self, @selector(dismissing));
    if ((r2 & 1)) goto label_0x221c88;
    r3 = DYMsg(self, @selector(setDismissing:), 1);
    r4 = DYMsg(self, @selector(card));
    r5 = DYMsg(r4, @selector(record));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"account");
    r7 = hook_or_fn_0x191df0(r6, v30, @"account");
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    if (!r8) goto label_0x221c20;
    r9 = DYMsg(self, @selector(enabled:), r5);
    if (!r9) goto label_0x221c20;
    r10 = hook_or_fn_0x222ed0(r5, v30, r5);
    r11 = DYMsg(self, @selector(remaining:), r10);
    goto label_0x221c24;

label_0x221c20: ;
    r12 = DYMsg(self, @selector(card));
    r13 = DYMsg(r12, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);

label_0x221c88: ;
    return;

label_0x221c24: ;
    return;
}

// [0x221c90..0x2226ac]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117;
    DYVal local_0x130, local_0x170, local_0x198, local_0x218, local_0x58, local_0x98, local_0xc0, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x22214c;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    r4 = hook_or_fn_0x191df0(r2, v30);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x22217c;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r7 = DYMsg(self, @selector(records));
    r8 = DYMsg(r7, @selector(allKeys));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x198, 16);
    if (!r9) goto label_0x2222bc;

label_0x221d74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x221d88;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x221d88: ;
    r11 = DYMsg(self, @selector(records));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), v8[0]);
    r13 = DYMsg(self, @selector(remaining:), v8[0]);
    if (d0 <= 0.0) goto label_0x221f28;
    r14 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"account");
    r15 = DYMsg(r14, @selector(isEqual:), r4);
    if (!(r15 & 1)) goto label_0x221f24;
    r16 = DYMsg(self, @selector(enabled:), r12);
    if (!(r16 & 1)) goto label_0x221f28;
    r17 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"shown");
    r18 = DYMsg(r17, @selector(boolValue));
    if ((r18 & 1)) goto label_0x221f64;
    r19 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"deadline");
    r20 = DYMsg(r19, @selector(doubleValue));
    r21 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r22 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"kind");
    r23 = DYMsg(r22, @selector(stringByAppendingString:), @".drawReminderSeconds");
    r24 = DYMsg(r23, @selector(objectForKey:), @".drawReminderSeconds");
    r25 = hook_or_fn_0x222f94(r12, @".drawReminderSeconds");
    if (!r25) goto label_0x221f1c;
    r26 = DYMsg(r12, @selector(objectForKey:), @"account");
    r27 = DYMsg(r26, @selector(isEqual:), r4);
    if (!r27) goto label_0x221f74;
    r28 = DYMsg(r12, @selector(objectForKey:), @"shown");
    r29 = DYMsg(r28, @selector(boolValue));
    if (!(r29 & 1)) goto label_0x221f80;

label_0x221f1c: ;
    goto label_0x22206c;

label_0x221f28: ;
    r30 = DYMsg(self, @selector(records));
    r31 = DYMsg(r30, @selector(removeObjectForKey:), v8[0]);
    r32 = DYMsg(self, @selector(monotonic));
    r33 = DYMsg(r32, @selector(removeObjectForKey:), v8[0]);

label_0x221f60: ;
    if ((0 + 1) < r9) goto label_0x221d78;
    goto label_0x222124;
    goto label_0x222068;

label_0x221f80: ;
    r34 = DYMsg(r12, @selector(objectForKey:), @"deadline");
    r35 = DYMsg(r34, @selector(doubleValue));
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, r32, r36, @"deadline");
    if (!(r37 & 1)) goto label_0x221ff0;
    r38 = DYMsg(r32, @selector(doubleValue));
    goto label_0x222058;
    r39 = DYMsg(objc_getClass("NSString"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r32, r39, @"deadline");
    if (!(r40 & 1)) goto label_0x22204c;
    r41 = DYMsg(r32, @selector(length));
    if (r41 != 2) goto label_0x22204c;
    r42 = DYMsg(r32, @selector(length));
    if (0 >= r42) goto label_0x22210c;
    r43 = DYMsg(r32, @selector(characterAtIndex:), 0);
    if (r43 < 48) goto label_0x22204c;
    r44 = DYMsg(r32, @selector(characterAtIndex:), 0);
    if (r44 <= 57) goto label_0x22201c;

label_0x22204c: ;

label_0x222058: ;
    if (r3 != 1) goto label_0x2220f8;
    r45 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"room");
    r46 = hook_or_fn_0x3030c8(r45, @"room");
    if (!r46) goto label_0x2220f8;
    r47 = DYMsg(r12, @selector(mutableCopy));
    r48 = DYMsg(r47, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"shown");
    r49 = DYMsg(self, @selector(records));
    r50 = DYMsg(r49, @selector(setObject:forKeyedSubscript:), r47, v8[0]);
    goto label_0x221f60;

label_0x2220f8: ;
    if (!((d9 - d8) <= d1)) goto label_0x222104;
    r51 = DYMsg(r6, @selector(addObject:), v8[0]);
    goto label_0x221f64;
    r52 = DYMsg(r47, @selector(integerValue));
    goto label_0x222050;

label_0x222124: ;
    r53 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x198, 16);
    if (r53) goto label_0x221d74;
    if (!(1 & 1)) goto label_0x2222c4;
    r54 = DYMsg(self, @selector(save));
    goto label_0x2222c4;

label_0x22214c: ;
    r55 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x170);
    goto label_0x2224e0;

label_0x22217c: ;
    r56 = DYMsg(self, @selector(records));
    r57 = DYMsg(r56, @selector(allKeys));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x218, 16);
    if (!r58) goto label_0x2223d4;

label_0x2221cc: ;

label_0x2221d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2221e0;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x2221e0: ;
    r60 = DYMsg(self, @selector(records));
    r61 = DYMsg(r60, @selector(objectForKeyedSubscript:), v8[0]);
    r62 = DYMsg(self, @selector(remaining:), v8[0]);
    if (d0 <= 0.0) goto label_0x222254;
    r63 = DYMsg(self, @selector(enabled:), r61);
    if (!(r63 & 1)) goto label_0x222254;
    r64 = DYMsg(r61, @selector(objectForKeyedSubscript:), @"shown");
    r65 = DYMsg(r64, @selector(boolValue));
    goto label_0x222288;

label_0x222254: ;
    r66 = DYMsg(self, @selector(records));
    r67 = DYMsg(r66, @selector(removeObjectForKey:), r64);
    r68 = DYMsg(self, @selector(monotonic));
    r69 = DYMsg(r68, @selector(removeObjectForKey:), r64);
    if ((0 + 1) < r58) goto label_0x2221d0;
    r70 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x218, 16);
    if (r70) goto label_0x2221cc;
    if (!(1 & 1)) goto label_0x2223dc;
    r71 = DYMsg(self, @selector(save));
    goto label_0x2223dc;

label_0x2222c4: ;
    r72 = DYMsg(self, @selector(card));
    if (!r72) goto label_0x222454;
    r73 = DYMsg(self, @selector(card));
    r74 = DYMsg(r73, @selector(record));
    r75 = hook_or_fn_0x222ed0(r74);
    if (!(r3 == 0)) goto label_0x222448;
    r76 = DYMsg(self, @selector(records));
    r77 = DYMsg(r76, @selector(objectForKeyedSubscript:), r75);
    if (!r77) goto label_0x222440;
    r78 = DYMsg(self, @selector(remaining:), r75);
    if (d0 <= 0.0) goto label_0x222440;
    r79 = DYMsg(self, @selector(card));
    r80 = DYMsg(r79, @selector(record));
    r81 = DYMsg(r80, @selector(objectForKeyedSubscript:), @"room");
    r82 = hook_or_fn_0x3030c8(r81, @"room");
    if ((r82 & 1)) goto label_0x222448;
    r83 = DYMsg(self, @selector(card));
    r84 = DYMsg(self, @selector(remaining:), r75);
    r85 = DYMsg(r83, @selector(updateRemaining:), r75);
    goto label_0x222450;

label_0x2223dc: ;
    r86 = DYMsg(self, @selector(card));
    if (!r86) goto label_0x2223fc;
    r87 = DYMsg(self, @selector(close:), 0);
    if ((r3 == 0) != 1) goto label_0x22241c;
    r88 = DYMsg(self, @selector(armTimer));
    goto label_0x2224dc;

label_0x22241c: ;
    r89 = DYMsg(self, @selector(timer));
    r90 = DYMsg(r89, @selector(invalidate));
    r91 = DYMsg(self, @selector(setTimer:), 0);
    goto label_0x2224dc;
    r92 = DYMsg(self, @selector(close:), 0);

label_0x222454: ;
    if (!((r3 != 0) & 1)) goto label_0x222494;
    if (!r3) goto label_0x2224b4;

label_0x222470: ;
    r93 = DYMsg(self, @selector(timer));
    r94 = DYMsg(r93, @selector(invalidate));
    r95 = DYMsg(self, @selector(setTimer:), 0);
    goto label_0x2224d8;

label_0x222494: ;
    r96 = DYMsg(self, @selector(card));
    if (((r96 == 0) & 1)) goto label_0x222470;

label_0x2224b4: ;
    r97 = DYMsg(self, @selector(armTimer));
    r98 = DYMsg(self, @selector(card));
    if (!r98) goto label_0x2224f8;

label_0x2224e0: ;
    if (stack_chk_guard != v8) goto label_0x22268c;
    return;
    r99 = DYMsg(r6, @selector(count));
    if (!r99) goto label_0x2224d4;
    r100 = hook_or_fn_0x19161c(r99);
    r101 = DYMsg(self, @selector(canPresent:), r100);
    if (!r101) goto label_0x2224d8;
    r102 = DYMsg(r6, @selector(sortUsingComparator:), &local_0xc8);
    r103 = DYMsg(r6, @selector(firstObject));
    r104 = DYMsg(self, @selector(records));
    r105 = DYMsg(r104, @selector(objectForKeyedSubscript:), r103);
    r106 = DYMsg(r105, @selector(mutableCopy));
    r107 = DYMsg(r106, @selector(objectForKeyedSubscript:), @"room");
    r108 = hook_or_fn_0x3030c8(r107, @"room");
    if ((r108 & 1)) goto label_0x222680;
    r109 = DYMsg(objc_getClass("DY778DrawCard"), @selector(new));
    r110 = DYMsg(r109, @selector(setRecord:), r106);
    r111 = DYMsg(r109, @selector(setModalPresentationStyle:), 5);
    r112 = DYMsg(r109, @selector(setModalTransitionStyle:), 2);
    *&local_0xc0 = /* weak */ self;
    r113 = DYMsg(r109, @selector(setChoice:), &local_0x98);
    r114 = DYMsg(self, @selector(setCard:), r109);
    r115 = hook_or_fn_0x19161c(r114, &local_0xc0, r109);
    r116 = DYMsg(r115, @selector(presentViewController:animated:completion:), r109, 1, &local_0x58);
    goto label_0x2224d8;

label_0x22268c: ;
    goto label_0x222694;

label_0x222694: ;
    goto label_0x2226a8;
    r117 = __Unwind_Resume(&local_0xc0);

label_0x221d78: ;
label_0x221f24: ;
label_0x221f64: ;
label_0x221f74: ;
label_0x221ff0: ;
label_0x22201c: ;
label_0x222050: ;
label_0x222068: ;
label_0x22206c: ;
label_0x222104: ;
label_0x22210c: ;
label_0x222288: ;
label_0x2222bc: ;
label_0x2223d4: ;
label_0x2223fc: ;
label_0x222440: ;
label_0x222448: ;
label_0x222450: ;
label_0x2224d4: ;
label_0x2224d8: ;
label_0x2224dc: ;
label_0x2224f8: ;
label_0x222680: ;
label_0x2226a8: ;
    return;
}

// [0x2226ac..0x2226b0]
- (id)records {
    return self->_records;
}

// [0x2226b0..0x2226cc]
- (void)setRecords:(id)records {
    self->_records = records;
    return;
}

// [0x2226cc..0x2226d0]
- (id)monotonic {
    return self->_monotonic;
}

// [0x2226d0..0x2226ec]
- (void)setMonotonic:(id)monotonic {
    self->_monotonic = monotonic;
    return;
}

// [0x2226ec..0x2226f0]
- (id)timer {
    return self->_timer;
}

// [0x2226f0..0x22270c]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x22270c..0x222710]
- (id)card {
    return self->_card;
}

// [0x222710..0x22272c]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x22272c..0x222730]
- (BOOL)keyboardVisible {
    return self->_keyboardVisible;
}

// [0x222730..0x222734]
- (void)setKeyboardVisible:(BOOL)keyboardVisible {
    self->_keyboardVisible = keyboardVisible;
    return;
}

// [0x222734..0x222738]
- (BOOL)dismissing {
    return self->_dismissing;
}

// [0x222738..0x22273c]
- (void)setDismissing:(BOOL)dismissing {
    self->_dismissing = dismissing;
    return;
}


// [0x222d1c..0x222d80]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88e2a0 != -1) goto label_0x222d70;

label_0x222d58: ;
    return g_data_0x88e298;

label_0x222d70: ;
    r1 = DYCallSDK(dispatch_once, 0x88e2a0, &local_0x8);
    goto label_0x222d58;
    return (id)DYVal();
}

@end
