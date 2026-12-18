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
    return [arg0[0x20] tick];
}

// [0x222764..0x2227f0]
DYVal hook_or_fn_0x222764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] monotonic];
    r2 = [(id)r1 objectForKeyedSubscript:arg1];
    r3 = [arg0[0x20] monotonic];
    r4 = [(id)r3 objectForKeyedSubscript:arg2];
    r5 = [(id)r2 compare:r4];
    return r5;
}

// [0x2227f0..0x222818]
DYVal hook_or_fn_0x2227f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) close:arg1];
    return *(arg0 + 0x20);
}

// [0x222818..0x2229f0] // Refs: UIApplication, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x222818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0;
    r1 = [arg0[0x20] card];
    if (r1 != arg0[0x28]) goto label_0x2228a4;
    r2 = [arg0[0x20] dismissing];
    if ((r2 & 1)) goto label_0x2228a4;
    r3 = [arg0[0x28] view];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x2228a0;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 applicationState];
    if (!r6) goto label_0x2228e4;

label_0x2228a8: ;
    r7 = [arg0[0x20] card];
    if (r7 == arg0[0x28]) goto label_0x2228cc;

label_0x2228c4: ;
    return v0;
    return [arg0[0x20] close:0];

label_0x2228e4: ;
    r8 = [arg0[0x30] objectForKeyedSubscript:@"room"];
    r9 = hook_or_fn_0x3030c8(r8, @"room");
    if ((r9 & 1)) goto label_0x2228a8;
    r10 = [arg0[0x30] setObject:kCFBooleanTrue forKeyedSubscript:@"shown"];
    r11 = [arg0[0x20] records];
    r12 = [(id)r11 objectForKeyedSubscript:arg0[0x38]];
    if (!r12) goto label_0x222974;
    r13 = [arg0[0x20] records];
    r14 = [(id)r13 setObject:arg0[0x30] forKeyedSubscript:arg0[0x38]];

label_0x222974: ;
    r15 = [arg0[0x20] save];
    r16 = [(id)r15 remaining:arg0[0x38]];
    r17 = [arg0[0x30] updateRemaining:arg0[0x38]];
    r18 = [arg0[0x30] objectForKeyedSubscript:@"kind"];
    r19 = [(id)r18 stringByAppendingString:@".haptics"];
    r20 = hook_or_fn_0x190cc4(r19, @".haptics");
    if (!r20) goto label_0x2228c4;
    r21 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r22 = [(id)r21 impactOccurred];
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
    r1 = [arg0[0x20] setCard:0];
    r2 = [arg0[0x20] setDismissing:0];
    if (arg0[0x30] != 1) goto label_0x222b7c;
    if (arg0[0x31] != 1) goto label_0x222b7c;
    r3 = [(id)r2 enabled:0];
    if (!r3) goto label_0x222b7c;
    r4 = [arg0[0x28] objectForKeyedSubscript:@"account"];
    r5 = hook_or_fn_0x191df0(r4, v30, @"account", arg3);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x222b54;
    r7 = hook_or_fn_0x222ed0(r6, v30, r5, arg3);
    r8 = [(id)v21 remaining:r7];
    if (d8 <= 0.0) goto label_0x222b7c;
    r9 = hook_or_fn_0x223508(arg0[0x28], v30, r7, arg3);
    r10 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", v30, r7, arg3);
    r11 = [DY_SDK_CALL(NSClassFromString, @"AWERouter") methodSignatureForSelector:r10];
    r12 = [(id)r9 length];
    if (!r12) goto label_0x222b5c;
    r13 = [(id)r11 numberOfArguments];
    if (r13 != 3) goto label_0x222b5c;
    r14 = [(id)r11 methodReturnType];
    if (!(*r14)) goto label_0x222afc;
    if ((*r14) == 0x63) goto label_0x222afc;
    if ((*r14) != 0x42) goto label_0x222b5c;
    r15 = [(id)r11 getArgumentTypeAtIndex:2];
    if ((*r15) != 64) goto label_0x222bac;
    r16 = hook_or_fn_0x223508(arg0[0x28], v30, 2, arg3);
    r17 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", v30, 2, arg3);
    r18 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r17, r16);
    goto label_0x222b68;
    goto label_0x222b78;
    if (!@"当前版本暂不支持快捷进入直播间") goto label_0x222b78;
    r19 = hook_or_fn_0x192488(@"当前版本暂不支持快捷进入直播间", r17, r16, arg3);
    r20 = DY_SDK_CALL(dispatch_time, 0, 0x17d78400, r16, arg3);
    r21 = DY_SDK_CALL(dispatch_after, r20, dispatch_main_q, &local_0x8, arg3);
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
    return [arg0[0x20] tick];
}

// [0x222bbc..0x222c24]
DYVal hook_or_fn_0x222bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88e2b0 != -1) goto label_0x222c0c;

label_0x222bd4: ;
    r1 = DY_SDK_CALL(mach_continuous_time);
    return r1;

label_0x222c0c: ;
    r2 = DY_SDK_CALL(dispatch_once, 0x88e2b0, __global_block_0x222cec);
    goto label_0x222bd4;
    return (DYVal)DYVal();
}

// [0x222c24..0x222cec]
DYVal hook_or_fn_0x222c24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [arg0[0x20] records];
    r2 = [(id)r1 objectForKeyedSubscript:arg1];
    r3 = [(id)r2 objectForKeyedSubscript:@"deadline"];
    r4 = [arg0[0x20] records];
    r5 = [(id)r4 objectForKeyedSubscript:arg2];
    r6 = [(id)r5 objectForKeyedSubscript:@"deadline"];
    r7 = [(id)r3 compare:r6];
    return r7;
}

// [0x222cec..0x222cf8] // GlobalBlock struct @ 0x743a40
DYVal __global_block_invoke_0x222cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(mach_timebase_info, 0x88e2a8, arg1, arg2, arg3);
}

// [0x222cf8..0x222cfc]
DYVal hook_or_fn_0x222cf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] tick];
}

// [0x222cfc..0x222d1c]
DYVal hook_or_fn_0x222cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x222d80..0x222da4]
DYVal hook_or_fn_0x222d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88e298 = r1;
    return g_data_0x88e298;
}

// [0x222da4..0x222e68] // Refs: NSString
DYVal hook_or_fn_0x222da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x222e40;

label_0x222de0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x222df0;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x190d78(arg0[0x20], (*v8)[0]);
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x222e20;
    r6 = [(id)r3 length];
    if (r6) goto label_0x222e48;
    if ((0 + 1) < r1) goto label_0x222de4;
    r7 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x222de0;
    goto label_0x222e48;

label_0x222e40: ;
    if ((*stack_chk_guard) != v8) goto label_0x222e64;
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
    r1 = [DY778DrawCenter shared];
    r2 = [(id)r1 remember:arg0[0x20]];
    return r1;
}

// [0x222ea0..0x222ed0] // GlobalBlock struct @ 0x743a20 | Refs: DY778DrawCenter
DYVal __global_block_invoke_0x222ea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DY778DrawCenter shared];
    r2 = [(id)r1 tick];
    return r1;
}

// [0x222ed0..0x222f94] // Refs: NSString
DYVal hook_or_fn_0x222ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 objectForKey:@"account"];
    r2 = [(id)arg0 objectForKey:@"kind"];
    r3 = [(id)arg0 objectForKey:@"room"];
    r4 = [(id)arg0 objectForKey:@"activity"];
    r5 = [NSString stringWithFormat:@"%@/%@/%@/%@"];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((*stack_chk_guard) > 9218868437227405311) goto label_0x223418;
    if (!(r2 & 1)) goto label_0x223418;
    r3 = [(id)arg0 objectForKey:@"account"];
    r4 = hook_or_fn_0x22344c(r3, r1, @"account", arg3);
    if (!(r4 & 1)) goto label_0x223410;
    r5 = [(id)arg0 objectForKey:@"room"];
    r6 = hook_or_fn_0x22344c(r5, r1, @"room", arg3);
    if (!r6) goto label_0x22340c;
    r7 = [(id)arg0 objectForKey:@"activity"];
    r8 = [(id)arg0 objectForKey:@"kind"];
    r9 = hook_or_fn_0x22344c(r7, r1, @"kind", arg3);
    if (!(r9 & 1)) goto label_0x223394;
    r10 = [(id)arg0 objectForKey:@"kind"];
    r11 = [@[@"lucky", @"superLucky"] containsObject:((r10 == 0) ? @"" : r10)];
    if (!r11) goto label_0x2233fc;
    r12 = [(id)arg0 objectForKey:@"confirmed"];
    r13 = [(id)r12 isEqual:kCFBooleanTrue];
    if (!r13) goto label_0x2233f8;
    r14 = [(id)arg0 objectForKey:@"deadline"];
    r15 = [NSNumber class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"deadline", arg3);
    if (!(r16 & 1)) goto label_0x22343c;
    r17 = [(id)arg0 objectForKey:@"deadline"];
    r18 = [(id)r17 doubleValue];
    if (r16 > 9218868437227405311) goto label_0x223414;
    r19 = [(id)arg0 objectForKey:@"account"];
    r20 = [(id)arg0 objectForKey:@"room"];
    r21 = [(id)arg0 objectForKey:@"activity"];
    r22 = [(id)arg0 objectForKey:@"kind"];
    r23 = [NSNumber numberWithDouble:(d8 + 86400)];
    r24 = [(id)arg0 objectForKey:@"shown"];
    r25 = [(id)r24 isEqual:kCFBooleanTrue];
    r26 = [NSNumber numberWithBool:r25];
    r27 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:&local_0xd0 count:7];
    r28 = [(id)r27 mutableCopy];
    r29 = [@[@"name", @"handle", @"avatar", @"prize"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r29) goto label_0x223340;

label_0x2232c0: ;
    if ((*v8) == g_data_0x794dc8) goto label_0x2232d8;
    r30 = DY_SDK_CALL(objc_enumerationMutation, @[@"name", @"handle", @"avatar", @"prize"]);
    r31 = [(id)arg0 objectForKey:(*v8)[0]];
    r32 = [(*v8)[0] isEqual:@"avatar"];
    r33 = hook_or_fn_0x2234c0(r31, ((r32 != 0) ? 0x800 : 256), @"avatar");
    r34 = [(id)r28 setObject:r33 forKey:(*v8)[0]];
    if ((0 + 1) < r29) goto label_0x2232c4;
    r35 = [@[@"name", @"handle", @"avatar", @"prize"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r35) goto label_0x2232c0;

label_0x223340: ;
    r36 = [(id)arg0 objectForKey:@"ownerID"];
    r37 = hook_or_fn_0x22344c(r36, @"ownerID");
    if (!r37) goto label_0x223418;
    r38 = [(id)arg0 objectForKey:@"ownerID"];
    r39 = [(id)r28 setObject:r38 forKey:@"ownerID"];
    goto label_0x223418;

label_0x223394: ;
    r40 = [(id)r33 isEqual:@"superLucky"];
    if (!r40) goto label_0x2233f0;
    r41 = [NSString class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r31, r41, @"superLucky");
    if (!(r42 & 1)) goto label_0x2233f0;
    r43 = [(id)r31 hasPrefix:@"group:"];
    if (!r43) goto label_0x2233f0;
    r44 = [(id)r31 substringFromIndex:6];
    r45 = hook_or_fn_0x22344c(r44, r41, 6);
    if ((r45 & 1)) goto label_0x22306c;
    goto label_0x223404;

label_0x2233f0: ;
    goto label_0x223400;

label_0x2233fc: ;

label_0x223400: ;

label_0x223414: ;
    if ((*stack_chk_guard) != v8) goto label_0x223448;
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
    r1 = [super init];
    if (!r1) goto label_0x221488;
    r2 = [NSMutableDictionary new];
    *(r1 + 0x10) = r2;
    r3 = [NSMutableDictionary new];
    *(r1 + 0x18) = r3;
    r4 = [NSDate date];
    r5 = [(id)r4 timeIntervalSince1970];
    r6 = hook_or_fn_0x222bbc(r4, @selector(init));
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 objectForKey:@"drawReminders.records"];
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"drawReminders.records");
    if (!(r10 & 1)) goto label_0x2213b0;
    r11 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r11) goto label_0x2213a8;

label_0x2212e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2212f4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x2212f4: ;
    r13 = [r1[0x10] count];
    if (r13 hi 0x7f) goto label_0x2213a8;
    r14 = hook_or_fn_0x222f94(v8[0]);
    if (!r14) goto label_0x22138c;
    r15 = hook_or_fn_0x222ed0(r14);
    r16 = [r1[0x10] setObject:r14 forKeyedSubscript:r15];
    r17 = [(id)r14 objectForKeyedSubscript:@"deadline"];
    r18 = [(id)r17 doubleValue];
    r19 = [NSNumber numberWithDouble:((d9 + d0) - d8)];
    r20 = [r1[0x18] setObject:r19 forKeyedSubscript:r15];
    if ((0 + 1) < r11) goto label_0x2212e8;
    r21 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r21) goto label_0x2212e4;

label_0x2213b0: ;
    r22 = NSNotificationCenter.defaultCenter;
    r23 = [NSArray arrayWithObjects:&local_0x98 count:3];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x0 objects:&local_0xb0 count:16];
    if (!r24) goto label_0x221454;

label_0x221414: ;
    if ((*v8) == g_data_0x77da28) goto label_0x221428;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x221428: ;
    r26 = [(id)r22 addObserver:r1 selector:@selector(changed:) name:v8[0] object:0];
    if ((0 + 1) < r24) goto label_0x22141c;
    r27 = [(id)r23 countByEnumeratingWithState:&local_0x0 objects:&local_0xb0 count:16];
    if (r27) goto label_0x221414;
    r28 = [(id)r22 addObserver:r1 selector:@selector(keyboard:) name:(*UIKeyboardWillShowNotification) object:0];
    r29 = [(id)r22 addObserver:r1 selector:@selector(keyboard:) name:(*UIKeyboardWillHideNotification) object:0];
    if ((*stack_chk_guard) != UIKeyboardWillHideNotification) goto label_0x22149c;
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
    r1 = [self timer];
    if (r1) goto label_0x221578;
    *&local_0x28 = /* weak */ self;
    r2 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r3 = [self setTimer:r2];
    r4 = [self timer];
    r5 = [(id)r4 setTolerance:r2];
    r6 = [NSRunLoop mainRunLoop];
    r7 = [self timer];
    r8 = [(id)r6 addTimer:r7 forMode:(*NSRunLoopCommonModes)];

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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [self records];
    r3 = [(id)r2 allValues];
    r4 = [(id)r1 setObject:r3 forKey:@"drawReminders.records"];
    return;
}

// [0x2215fc..0x221654]
- (BOOL)enabled:(id)enabled {
    DYVal r1, r2, r3;
    r1 = [enabled objectForKeyedSubscript:@"kind"];
    r2 = [(id)r1 stringByAppendingString:@".drawReminder"];
    r3 = hook_or_fn_0x190cc4(r2, @".drawReminder");
    return r3;
}

// [0x221654..0x2216b0]
- (double)remaining:(id)remaining {
    DYVal r1, r2, r3, r4;
    r1 = [self monotonic];
    r2 = [(id)r1 objectForKeyedSubscript:remaining];
    r3 = [(id)r2 doubleValue];
    r4 = hook_or_fn_0x222bbc(r3, remaining);
    return remaining;
}

// [0x2216b0..0x2216ec]
- (void)keyboard:(id)keyboard {
    DYVal r1, r2, r3;
    r1 = [keyboard name];
    r2 = [(id)r1 isEqual:(*UIKeyboardWillShowNotification)];
    r3 = [self setKeyboardVisible:r2];
    return;
}

// [0x2216ec..0x221718]
- (void)changed:(id)changed {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, changed);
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
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    r3 = hook_or_fn_0x222f94(remember, v30, remember);
    if (!r3) goto label_0x2219a4;
    r4 = [self enabled:r3];
    if (!r4) goto label_0x2219a4;
    r5 = hook_or_fn_0x222ed0(r3, v30, r3);
    r6 = [self records];
    r7 = [(id)r6 objectForKeyedSubscript:r5];
    r8 = [(id)r7 objectForKeyedSubscript:@"shown"];
    r9 = [(id)r8 boolValue];
    if ((r9 & 1)) goto label_0x22199c;
    r10 = [(id)r3 mutableCopy];
    if (!r7) goto label_0x221824;
    r11 = [(id)r7 objectForKeyedSubscript:@"deadline"];
    r12 = [(id)r11 doubleValue];
    r13 = [(id)r10 objectForKeyedSubscript:@"deadline"];
    r14 = [(id)r13 doubleValue];
    if (d8 > 2) goto label_0x221998;

label_0x221824: ;
    r15 = [self records];
    r16 = [(id)r15 setObject:r10 forKeyedSubscript:r5];
    r17 = hook_or_fn_0x222bbc(r15, r10, r5);
    r18 = [(id)r10 objectForKeyedSubscript:@"deadline"];
    r19 = [(id)r18 doubleValue];
    r20 = [NSDate date];
    r21 = [(id)r20 timeIntervalSince1970];
    r22 = [NSNumber numberWithDouble:((d8 + d0) - d0)];
    r23 = [self monotonic];
    r24 = [(id)r23 setObject:r22 forKeyedSubscript:r5];
    r25 = [self records];
    r26 = [(id)r25 count];
    if (r26 < 0x81) goto label_0x22198c;
    r27 = [self records];
    r28 = [(id)r27 allKeys];
    r29 = [(id)r28 sortedArrayUsingComparator:&local_0x8];
    r30 = [(id)r29 firstObject];
    r31 = [self records];
    r32 = [(id)r31 removeObjectForKey:r30];
    r33 = [self monotonic];
    r34 = [(id)r33 removeObjectForKey:r30];

label_0x22198c: ;
    r35 = [self save];
    r36 = [self tick];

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
    r1 = canPresent.viewIfLoaded;
    r2 = [(id)r1 window];
    if (!r2) goto label_0x221a40;
    r3 = canPresent.presentedViewController;
    if (r3) goto label_0x221a38;
    r4 = [canPresent isBeingPresented];
    if ((r4 & 1)) goto label_0x221a38;
    r5 = [canPresent isBeingDismissed];
    if ((r5 & 1)) goto label_0x221a38;
    r6 = [self keyboardVisible];
    if ((r6 & 1)) goto label_0x221a38;
    r7 = [self dismissing];
    if (!(r7 & 1)) goto label_0x221a60;

label_0x221a44: ;
    if ((*stack_chk_guard) != v8) goto label_0x221b54;
    return 0;

label_0x221a60: ;
    r8 = [UIAlertController class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, canPresent, r8);
    if ((r9 & 1)) goto label_0x221a44;

label_0x221a8c: ;
    if (!canPresent) goto label_0x221b4c;
    r10 = [canPresent class];
    r11 = DY_SDK_CALL(NSStringFromClass, r10);
    r12 = [(id)r11 lowercaseString];
    r13 = [@[@"pay", @"cashier", @"orderconfirm", @"captcha", @"verify", @"camera", @"record", @"auth"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r13) goto label_0x221afc;

label_0x221acc: ;
    if ((*v8) == (*v8)) goto label_0x221adc;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"pay", @"cashier", @"orderconfirm", @"captcha", @"verify", @"camera", @"record", @"auth"]);
    r15 = [(id)r12 containsString:(*v8)[0]];
    if ((r15 & 1)) goto label_0x221b48;
    if ((0 + 1) < r13) goto label_0x221ad0;
    r16 = [@[@"pay", @"cashier", @"orderconfirm", @"captcha", @"verify", @"camera", @"record", @"auth"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r16) goto label_0x221acc;
    r17 = [canPresent parentViewController];
    if (r17) goto label_0x221b2c;
    r18 = canPresent.presentingViewController;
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
    r1 = [self card];
    if (!r1) goto label_0x221c88;
    r2 = [self dismissing];
    if ((r2 & 1)) goto label_0x221c88;
    r3 = [self setDismissing:1];
    r4 = [self card];
    r5 = [(id)r4 record];
    r6 = [(id)r5 objectForKeyedSubscript:@"account"];
    r7 = hook_or_fn_0x191df0(r6, v30, @"account");
    r8 = [(id)r6 isEqual:r7];
    if (!r8) goto label_0x221c20;
    r9 = [self enabled:r5];
    if (!r9) goto label_0x221c20;
    r10 = hook_or_fn_0x222ed0(r5, v30, r5);
    r11 = [self remaining:r10];
    goto label_0x221c24;

label_0x221c20: ;
    r12 = [self card];
    r13 = [(id)r12 dismissViewControllerAnimated:1 completion:&local_0x8];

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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x22214c;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    r4 = hook_or_fn_0x191df0(r2, v30);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x22217c;
    r6 = [NSMutableArray new];
    r7 = [self records];
    r8 = [(id)r7 allKeys];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0xf0 objects:&local_0x198 count:16];
    if (!r9) goto label_0x2222bc;

label_0x221d74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x221d88;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x221d88: ;
    r11 = [self records];
    r12 = [(id)r11 objectForKeyedSubscript:v8[0]];
    r13 = [self remaining:v8[0]];
    if (d0 ls 0.0) goto label_0x221f28;
    r14 = [(id)r12 objectForKeyedSubscript:@"account"];
    r15 = [(id)r14 isEqual:r4];
    if (!(r15 & 1)) goto label_0x221f24;
    r16 = [self enabled:r12];
    if (!(r16 & 1)) goto label_0x221f28;
    r17 = [(id)r12 objectForKeyedSubscript:@"shown"];
    r18 = [(id)r17 boolValue];
    if ((r18 & 1)) goto label_0x221f64;
    r19 = [(id)r12 objectForKeyedSubscript:@"deadline"];
    r20 = [(id)r19 doubleValue];
    r21 = NSUserDefaults.standardUserDefaults;
    r22 = [(id)r12 objectForKeyedSubscript:@"kind"];
    r23 = [(id)r22 stringByAppendingString:@".drawReminderSeconds"];
    r24 = [(id)r23 objectForKey:@".drawReminderSeconds"];
    r25 = hook_or_fn_0x222f94(r12, @".drawReminderSeconds");
    if (!r25) goto label_0x221f1c;
    r26 = [(id)r12 objectForKey:@"account"];
    r27 = [(id)r26 isEqual:r4];
    if (!r27) goto label_0x221f74;
    r28 = [(id)r12 objectForKey:@"shown"];
    r29 = [(id)r28 boolValue];
    if (!(r29 & 1)) goto label_0x221f80;

label_0x221f1c: ;
    goto label_0x22206c;

label_0x221f28: ;
    r30 = [self records];
    r31 = [(id)r30 removeObjectForKey:v8[0]];
    r32 = [self monotonic];
    r33 = [(id)r32 removeObjectForKey:v8[0]];

label_0x221f60: ;
    if ((0 + 1) < r9) goto label_0x221d78;
    goto label_0x222124;
    goto label_0x222068;

label_0x221f80: ;
    r34 = [(id)r12 objectForKey:@"deadline"];
    r35 = [(id)r34 doubleValue];
    r36 = [NSNumber class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r36, @"deadline");
    if (!(r37 & 1)) goto label_0x221ff0;
    r38 = [(id)r32 doubleValue];
    goto label_0x222058;
    r39 = [NSString class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r39, @"deadline");
    if (!(r40 & 1)) goto label_0x22204c;
    r41 = [(id)r32 length];
    if (r41 != 2) goto label_0x22204c;
    r42 = [(id)r32 length];
    if (0 >= r42) goto label_0x22210c;
    r43 = [(id)r32 characterAtIndex:0];
    if (r43 < 48) goto label_0x22204c;
    r44 = [(id)r32 characterAtIndex:0];
    if (r44 ls 57) goto label_0x22201c;

label_0x22204c: ;

label_0x222058: ;
    if (r3 != 1) goto label_0x2220f8;
    r45 = [(id)r12 objectForKeyedSubscript:@"room"];
    r46 = hook_or_fn_0x3030c8(r45, @"room");
    if (!r46) goto label_0x2220f8;
    r47 = [(id)r12 mutableCopy];
    r48 = [(id)r47 setObject:kCFBooleanTrue forKeyedSubscript:@"shown"];
    r49 = [self records];
    r50 = [(id)r49 setObject:r47 forKeyedSubscript:v8[0]];
    goto label_0x221f60;

label_0x2220f8: ;
    if (!((d9 - d8) ls d1)) goto label_0x222104;
    r51 = [(id)r6 addObject:v8[0]];
    goto label_0x221f64;
    r52 = [(id)r47 integerValue];
    goto label_0x222050;

label_0x222124: ;
    r53 = [(id)r8 countByEnumeratingWithState:&local_0xf0 objects:&local_0x198 count:16];
    if (r53) goto label_0x221d74;
    if (!(1 & 1)) goto label_0x2222c4;
    r54 = [self save];
    goto label_0x2222c4;

label_0x22214c: ;
    r55 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x170);
    goto label_0x2224e0;

label_0x22217c: ;
    r56 = [self records];
    r57 = [(id)r56 allKeys];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x130 objects:&local_0x218 count:16];
    if (!r58) goto label_0x2223d4;

label_0x2221cc: ;

label_0x2221d0: ;
    if ((*v8) == (*v8)) goto label_0x2221e0;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x2221e0: ;
    r60 = [self records];
    r61 = [(id)r60 objectForKeyedSubscript:v8[0]];
    r62 = [self remaining:v8[0]];
    if (d0 ls 0.0) goto label_0x222254;
    r63 = [self enabled:r61];
    if (!(r63 & 1)) goto label_0x222254;
    r64 = [(id)r61 objectForKeyedSubscript:@"shown"];
    r65 = [(id)r64 boolValue];
    goto label_0x222288;

label_0x222254: ;
    r66 = [self records];
    r67 = [(id)r66 removeObjectForKey:r64];
    r68 = [self monotonic];
    r69 = [(id)r68 removeObjectForKey:r64];
    if ((0 + 1) < r58) goto label_0x2221d0;
    r70 = [(id)r57 countByEnumeratingWithState:&local_0x130 objects:&local_0x218 count:16];
    if (r70) goto label_0x2221cc;
    if (!(1 & 1)) goto label_0x2223dc;
    r71 = [self save];
    goto label_0x2223dc;

label_0x2222c4: ;
    r72 = [self card];
    if (!r72) goto label_0x222454;
    r73 = [self card];
    r74 = [(id)r73 record];
    r75 = hook_or_fn_0x222ed0(r74);
    if (!(r3 == 0)) goto label_0x222448;
    r76 = [self records];
    r77 = [(id)r76 objectForKeyedSubscript:r75];
    if (!r77) goto label_0x222440;
    r78 = [self remaining:r75];
    if (d0 ls 0.0) goto label_0x222440;
    r79 = [self card];
    r80 = [(id)r79 record];
    r81 = [(id)r80 objectForKeyedSubscript:@"room"];
    r82 = hook_or_fn_0x3030c8(r81, @"room");
    if ((r82 & 1)) goto label_0x222448;
    r83 = [self card];
    r84 = [self remaining:r75];
    r85 = [(id)r83 updateRemaining:r75];
    goto label_0x222450;

label_0x2223dc: ;
    r86 = [self card];
    if (!r86) goto label_0x2223fc;
    r87 = [self close:0];
    if ((r3 == 0) != 1) goto label_0x22241c;
    r88 = [self armTimer];
    goto label_0x2224dc;

label_0x22241c: ;
    r89 = [self timer];
    r90 = [(id)r89 invalidate];
    r91 = [self setTimer:0];
    goto label_0x2224dc;
    r92 = [self close:0];

label_0x222454: ;
    if (!((r3 != 0) & 1)) goto label_0x222494;
    if (!r3) goto label_0x2224b4;

label_0x222470: ;
    r93 = [self timer];
    r94 = [(id)r93 invalidate];
    r95 = [self setTimer:0];
    goto label_0x2224d8;

label_0x222494: ;
    r96 = [self card];
    if (((r96 == 0) & 1)) goto label_0x222470;

label_0x2224b4: ;
    r97 = [self armTimer];
    r98 = [self card];
    if (!r98) goto label_0x2224f8;

label_0x2224e0: ;
    if ((*stack_chk_guard) != v8) goto label_0x22268c;
    return;
    r99 = [(id)r6 count];
    if (!r99) goto label_0x2224d4;
    r100 = hook_or_fn_0x19161c(r99);
    r101 = [self canPresent:r100];
    if (!r101) goto label_0x2224d8;
    r102 = [(id)r6 sortUsingComparator:&local_0xc8];
    r103 = [(id)r6 firstObject];
    r104 = [self records];
    r105 = [(id)r104 objectForKeyedSubscript:r103];
    r106 = [(id)r105 mutableCopy];
    r107 = [(id)r106 objectForKeyedSubscript:@"room"];
    r108 = hook_or_fn_0x3030c8(r107, @"room");
    if ((r108 & 1)) goto label_0x222680;
    r109 = [DY778DrawCard new];
    r110 = [(id)r109 setRecord:r106];
    r111 = [(id)r109 setModalPresentationStyle:5];
    r112 = [(id)r109 setModalTransitionStyle:2];
    *&local_0xc0 = /* weak */ self;
    r113 = [(id)r109 setChoice:&local_0x98];
    r114 = [self setCard:r109];
    r115 = hook_or_fn_0x19161c(r114, &local_0xc0, r109);
    r116 = [(id)r115 presentViewController:r109 animated:1 completion:&local_0x58];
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

// [0x22273c..0x222760]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88e2a0, &local_0x8);
    goto label_0x222d58;
    return (id)DYVal();
}

@end
