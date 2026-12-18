// ============================================================================
//  DILiveMysteryOverlayCell.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveMysteryOverlayCell : UITableViewCell
//  Layout    : Binary Class @ 0x883b30 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 12 methods, 20 helper/hook funcs
//  Pref Keys : DYInsLiveMysteryAnnotateEnabled, DYInsLiveMysteryDataChangedNotification, DYInsLiveMysteryProbeEnabled
//  Class Refs: DAITheme, DILiveMysteryRecord, NSArray, NSCharacterSet, NSDate, NSDateFormatter, NSLayoutConstraint, NSMutableArray (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x202d94..0x202dd8] // Keys: DYInsLiveMysteryProbeEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x202d94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x200964(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x202dd0;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsLiveMysteryProbeEnabled"];

label_0x202dd0: ;
    return v0;
}

// [0x202dd8..0x2031fc] // Refs: NSMutableArray, NSObject, NSString, UIView
DYVal hook_or_fn_0x202dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x48, local_0x4c;
    DYVal v30;
    r1 = hook_or_fn_0x202d94(arg1, arg1, v30, arg3);
    if (!arg0) goto label_0x2031ec;
    if (!r1) goto label_0x2031ec;
    r2 = DY_SDK_CALL(object_getClass, arg0, arg1, v30, arg3);
    r3 = DY_SDK_CALL(NSStringFromClass, r2, arg1, v30, arg3);
    r4 = [NSString stringWithFormat:@"%@:%@"];
    r5 = hook_or_fn_0x1ff318(r4, arg1, @"%@:%@", arg3);
    r6 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, @"%@:%@", arg3);
    r7 = [(id)g_data_0x88e020 containsObject:r4];
    r8 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg1, r4, arg3);
    if ((r7 & 1)) goto label_0x2031e4;
    r9 = [NSMutableArray array];

label_0x202eac: ;
    if (0 hi 5) goto label_0x202f1c;
    if (!r2) goto label_0x202f1c;
    r10 = DY_SDK_CALL(NSStringFromClass, r2);
    r11 = [(id)r9 addObject:((r10 == 0) ? @"?" : r10)];
    r12 = [NSObject class];
    if (r2 == r12) goto label_0x202f1c;
    r13 = [UIView class];
    if (r2 == r13) goto label_0x202f1c;
    r14 = [UIViewController class];
    if (r2 == r14) goto label_0x202f1c;
    r15 = DY_SDK_CALL(class_getSuperclass, r2, ((r10 == 0) ? @"?" : r10));
    goto label_0x202eac;
    r16 = [NSMutableArray array];
    r17 = DY_SDK_CALL(class_copyPropertyList, r2, &local_0x4c, ((r10 == 0) ? @"?" : r10));

label_0x202f50: ;
    if (0 >= 0) goto label_0x203058;
    r18 = [(id)r16 count];
    if (r18 >= 24) goto label_0x203058;
    r19 = DY_SDK_CALL(property_getName, r17[0]);
    if (!r19) goto label_0x203050;
    r20 = [NSString stringWithUTF8String:r19];
    r21 = [(id)r20 lowercaseString];
    r22 = [(id)r21 containsString:@"user"];
    if ((r22 & 1)) goto label_0x203044;
    r23 = [(id)r21 containsString:@"mystery"];
    if ((r23 & 1)) goto label_0x203044;
    r24 = [(id)r21 containsString:@"anon"];
    if ((r24 & 1)) goto label_0x203044;
    r25 = [(id)r21 containsString:@"sec"];
    if ((r25 & 1)) goto label_0x203044;
    r26 = [(id)r21 containsString:@"nick"];
    if ((r26 & 1)) goto label_0x203044;
    r27 = [(id)r21 containsString:@"desens"];
    if ((r27 & 1)) goto label_0x203044;
    r28 = [(id)r21 containsString:@"display"];
    if ((r28 & 1)) goto label_0x203044;
    r29 = [(id)r21 containsString:@"secret"];
    if ((r29 & 1)) goto label_0x203044;
    r30 = [(id)r21 containsString:@"webcast"];
    if ((r30 & 1)) goto label_0x203044;
    r31 = [(id)r21 containsString:@"card"];
    if ((r31 & 1)) goto label_0x203044;
    r32 = [(id)r21 containsString:@"id"];
    if (!r32) goto label_0x203048;
    r33 = [(id)r16 addObject:r20];

label_0x203050: ;
    goto label_0x202f50;
    r34 = DY_SDK_CALL(free, r17);
    r35 = [NSMutableArray array];
    r36 = DY_SDK_CALL(class_copyIvarList, r2, &local_0x48);

label_0x203090: ;
    if (0 >= 0) goto label_0x203138;
    r37 = [(id)r35 count];
    if (r37 >= 16) goto label_0x203138;
    r38 = DY_SDK_CALL(ivar_getName, r36[0]);
    if (!r38) goto label_0x203130;
    r39 = [NSString stringWithUTF8String:r38];
    r40 = [(id)r39 lowercaseString];
    r41 = [(id)r40 containsString:@"user"];
    if ((r41 & 1)) goto label_0x203120;
    r42 = [(id)r40 containsString:@"mystery"];
    if ((r42 & 1)) goto label_0x203120;
    r43 = [(id)r40 containsString:@"anon"];
    if ((r43 & 1)) goto label_0x203120;
    r44 = [(id)r40 containsString:@"sec"];
    if ((r44 & 1)) goto label_0x203120;
    r45 = [(id)r40 containsString:@"nick"];
    if ((r45 & 1)) goto label_0x203120;
    r46 = [(id)r40 containsString:@"card"];
    if (!r46) goto label_0x203128;

label_0x203120: ;
    r47 = [(id)r35 addObject:r39];

label_0x203130: ;
    goto label_0x203090;

label_0x203138: ;
    r48 = DY_SDK_CALL(free, r36);
    r49 = [(id)r9 componentsJoinedByString:@"->"];
    r50 = [(id)r16 componentsJoinedByString:@","];
    r51 = [(id)r35 componentsJoinedByString:@","];
    r52 = [NSString stringWithFormat:@"%@ class=%@ chain=[%@] props=[%@] ivars=[%@]"];
    r53 = hook_or_fn_0x203828(r51, r52, @"%@ class=%@ chain=[%@] props=[%@] ivars=[%@]");
    return arg0;

label_0x202f1c: ;
label_0x203044: ;
label_0x203048: ;
label_0x203058: ;
label_0x203128: ;
label_0x2031e4: ;
label_0x2031ec: ;
    return (DYVal)DYVal();
}

// [0x2031fc..0x203430]
DYVal hook_or_fn_0x2031fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x203270;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = [((r2 == 0) ? @"" : r2) isEqualToString:@"HTSLiveUser"];
    if ((r3 & 1)) goto label_0x203260;
    r4 = [((r2 == 0) ? @"" : r2) containsString:@"LiveUserModel"];
    if (!r4) goto label_0x20328c;
    goto label_0x203274;

label_0x203270: ;
    if ((*stack_chk_guard) != v8) goto label_0x20342c;
    return 0;
    r5 = [@[@"user", @"targetUser", @"userModel", @"previewUser", @"cardUser", @"liveUser", @"roomUser", @"audienceUser", @"member", @"profile", @"userInfo", @"model", /* +5 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x203408;

label_0x2032a8: ;
    if ((*v8) == (*v8)) goto label_0x2032c0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"user", @"targetUser", @"userModel", @"previewUser", @"cardUser", @"liveUser", @"roomUser", @"audienceUser", @"member", @"profile", @"userInfo", @"model", /* +5 more */]);

label_0x2032c0: ;
    r7 = hook_or_fn_0x2f751c(arg0, v8[0]);
    if (r7 == 0) goto label_0x2033e4;
    r8 = [(id)r7 class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, v8[0]);
    r10 = [((r9 == 0) ? @"" : r9) isEqualToString:@"HTSLiveUser"];
    if ((r10 & 1)) goto label_0x203410;
    r11 = [((r9 == 0) ? @"" : r9) containsString:@"LiveUserModel"];
    if (r11) goto label_0x203410;
    if (arg1 hi 1) goto label_0x2033e0;
    r12 = [v8[0] isEqualToString:@"viewModel"];
    if ((r12 & 1)) goto label_0x2033c8;
    r13 = [v8[0] isEqualToString:@"store"];
    if ((r13 & 1)) goto label_0x2033c8;
    r14 = [v8[0] isEqualToString:@"config"];
    if ((r14 & 1)) goto label_0x2033c8;
    r15 = [v8[0] isEqualToString:@"dataSource"];
    if ((r15 & 1)) goto label_0x2033c8;
    r16 = [v8[0] isEqualToString:@"context"];
    if ((r16 & 1)) goto label_0x2033c8;
    r17 = [v8[0] isEqualToString:@"profile"];
    if ((r17 & 1)) goto label_0x2033c8;
    r18 = [v8[0] isEqualToString:@"model"];
    if (!r18) goto label_0x2033e0;

label_0x2033c8: ;
    r19 = hook_or_fn_0x2031fc(r7, (arg1 + 1));
    if (r19) goto label_0x203424;
    if ((0 + 1) < r5) goto label_0x2032ac;
    r20 = [@[@"user", @"targetUser", @"userModel", @"previewUser", @"cardUser", @"liveUser", @"roomUser", @"audienceUser", @"member", @"profile", @"userInfo", @"model", /* +5 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r20) goto label_0x2032a8;

label_0x203408: ;
    goto label_0x203268;
    goto label_0x203268;

label_0x203424: ;
    goto label_0x203418;

label_0x20342c: ;

label_0x203260: ;
label_0x203268: ;
label_0x203274: ;
label_0x20328c: ;
label_0x2032ac: ;
label_0x2033e0: ;
label_0x2033e4: ;
label_0x203410: ;
label_0x203418: ;
    return (DYVal)DYVal();
}

// [0x203430..0x2034fc]
DYVal hook_or_fn_0x203430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x2034d0;

label_0x203464: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x203474;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    r4 = hook_or_fn_0x2a18cc(r3, (*v8)[0]);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2034a8;
    if (r5) goto label_0x2034d8;
    if ((0 + 1) < r1) goto label_0x203468;
    r6 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r6) goto label_0x203464;
    goto label_0x2034d8;

label_0x2034d0: ;
    if ((*stack_chk_guard) != v8) goto label_0x2034f8;
    return @"";

label_0x2034f8: ;

label_0x203468: ;
label_0x203474: ;
label_0x2034a8: ;
label_0x2034d8: ;
    return (DYVal)DYVal();
}

// [0x2034fc..0x2035ac]
DYVal hook_or_fn_0x2034fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x203584;

label_0x20352c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x203540;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(integerValue));
    if (!(r4 & 1)) goto label_0x20356c;
    r5 = [(id)r3 integerValue];
    if (r5) goto label_0x203588;
    goto label_0x203570;
    if ((0 + 1) < r1) goto label_0x203534;
    r6 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x20352c;

label_0x203584: ;
    if ((*stack_chk_guard) != v8) goto label_0x2035a8;
    return 0;

label_0x2035a8: ;

label_0x203534: ;
label_0x203540: ;
label_0x20356c: ;
label_0x203570: ;
label_0x203588: ;
    return (DYVal)DYVal();
}

// [0x2035ac..0x2036c0] // Refs: NSCharacterSet, UILabel
DYVal hook_or_fn_0x2035ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x2036a0;
    if (!(*arg1)) goto label_0x2036a0;
    *arg1 = ((*arg1) - 1);
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x203638;
    r3 = [(id)arg0 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = hook_or_fn_0x200844(r5, r1, r4, arg3);
    if ((r6 & 1)) goto label_0x2036a4;
    r7 = [(id)arg0 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x203694;

label_0x203654: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x203664;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x2035ac((*v8)[0], arg1);
    r11 = [(id)r10 length];
    if (r11) goto label_0x203698;
    if ((0 + 1) < r8) goto label_0x203658;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x203654;

label_0x203694: ;
    goto label_0x2036a4;

label_0x2036a0: ;
    if ((*stack_chk_guard) != v8) goto label_0x2036bc;
    return 0;

label_0x2036bc: ;

label_0x203638: ;
label_0x203658: ;
label_0x203664: ;
label_0x203698: ;
label_0x2036a4: ;
    return (DYVal)DYVal();
}

// [0x2036c0..0x2037d4]
DYVal hook_or_fn_0x2036c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    r1 = [arg0[0x20] realNickname];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x20370c;

label_0x2036f0: ;
    r3 = hook_or_fn_0x19161c();
    r4 = hook_or_fn_0x1fe4d4(r3, arg0[0x20]);
    return r3;

label_0x20370c: ;
    r5 = [arg0[0x20] secUid];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x203730;
    goto label_0x203754;

label_0x203730: ;
    r7 = [arg0[0x20] uid];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x2036f0;

label_0x203754: ;
    r9 = hook_or_fn_0x1fefa4(@"正在反查神秘人真实资料…", 1);
    r10 = [arg0[0x20] secUid];
    r11 = [arg0[0x20] uid];
    r12 = hook_or_fn_0x1ff0c8(r10, r11, 0, &local_0x8);
    return arg0[0x20];
}

// [0x2037d4..0x203828]
DYVal hook_or_fn_0x2037d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg1) goto label_0x20380c;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x200494(arg0[0x20], arg1, arg2, arg3);
    r3 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg1, arg2, arg3);

label_0x20380c: ;
    r4 = hook_or_fn_0x19161c();
    r5 = hook_or_fn_0x1fe4d4(r4, arg0[0x20]);
    return r4;
}

// [0x203828..0x203934] // Refs: NSDate, NSDateFormatter, NSString
DYVal hook_or_fn_0x203828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = hook_or_fn_0x202d94(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x203924;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x203924;
    r3 = hook_or_fn_0x1ff318(r2, arg1, v30, arg3);
    r4 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, v30, arg3);
    r5 = [(id)arg0 length];
    if (!r5) goto label_0x203884;
    r6 = [(id)g_data_0x88e020 containsObject:arg0];
    if (!r6) goto label_0x20387c;
    r7 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg1, arg0, arg3);
    goto label_0x203924;

label_0x20387c: ;
    r8 = [(id)g_data_0x88e020 addObject:arg0];

label_0x203884: ;
    r9 = [NSDateFormatter new];
    r10 = [(id)r9 setDateFormat:@"HH:mm:ss"];
    r11 = [NSDate date];
    r12 = [(id)r9 stringFromDate:r11];
    r13 = [NSString stringWithFormat:@"[%@] %@"];
    r14 = [(id)g_data_0x88e018 addObject:r13];
    r15 = [(id)g_data_0x88e018 count];
    if (r15 < 0xc9) goto label_0x203918;
    r16 = [(id)g_data_0x88e018 removeObjectAtIndex:0];
    r17 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, 0);
    return arg0;

label_0x203918: ;
label_0x203924: ;
    return (DYVal)DYVal();
}

// [0x203934..0x203990] // Refs: NSUserDefaults
DYVal hook_or_fn_0x203934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:arg0];
    if (!r2) goto label_0x20397c;
    r3 = [(id)r1 boolForKey:arg0];
    return r3;

label_0x20397c: ;
    return (DYVal)DYVal();
}

// [0x203990..0x203a20]
DYVal hook_or_fn_0x203990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x203a18;
    r1 = [(id)*(arg0 + 0x20) viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x203a18;
    r3 = [(id)*(arg0 + 0x20) viewIfLoaded];
    r4 = hook_or_fn_0x202414(*(arg0 + 0x20), r3, arg2, arg3);
    return *(arg0 + 0x20);

label_0x203a18: ;
    return v0;
}

// [0x203a20..0x203a4c] // Keys: DYInsLiveMysteryAnnotateEnabled
DYVal hook_or_fn_0x203a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x200964(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x203a44;
    return hook_or_fn_0x203934(@"DYInsLiveMysteryAnnotateEnabled", 1, arg2, arg3);

label_0x203a44: ;
    return v0;
}

// [0x203a4c..0x203b00]
DYVal hook_or_fn_0x203a4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    if (!arg0) goto label_0x203ac8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x203ac8;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x203ac8;
    r4 = [(id)arg0 methodSignatureForSelector:r2];
    if (!r4) goto label_0x203af0;
    r5 = [(id)r4 numberOfArguments];
    if (r5 != 2) goto label_0x203af0;
    r6 = [(id)r4 methodReturnType];
    if ((*r6) != 64) goto label_0x203af0;
    r7 = objc_msgSend(arg0, r2, r2);
    goto label_0x203af4;

label_0x203ac8: ;
    return 0;
    if (w1 != 1) goto label_0x203afc;
    r8 = DY_SDK_CALL(objc_begin_catch, 0);
    r9 = DY_SDK_CALL(objc_end_catch, r8);

label_0x203af0: ;
    goto label_0x203acc;

label_0x203afc: ;
    r10 = __Unwind_Resume();

label_0x203acc: ;
label_0x203af4: ;
    return (DYVal)DYVal();
}

// [0x203b00..0x203bdc]
DYVal hook_or_fn_0x203b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal w10;
    r1 = hook_or_fn_0x1ff318(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x203b34;
    r4 = [(id)arg0 isEqualToString:g_data_0x88b3d0];
    if (!r4) goto label_0x203b6c;

label_0x203b34: ;
    if (!arg1) goto label_0x203b5c;
    if (!g_data_0x88e030) goto label_0x203b5c;
    if (arg1 == g_data_0x88e030) goto label_0x203b5c;
    r5 = [(id)arg0 length];
    g_data_0x88e030 = arg1;
    if (r5) goto label_0x203b64;
    goto label_0x203b88;

label_0x203b5c: ;
    if (!arg1) goto label_0x203b64;
    g_data_0x88e030 = arg1;
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    goto label_0x203bd0;
    r7 = [(id)arg0 copy];
    g_data_0x88e3d0 = r7;
    if (!arg1) goto label_0x203b88;
    g_data_0x88e030 = arg1;

label_0x203b88: ;

label_0x203b90: ;
    if (w10) goto label_0x203b90;
    r8 = [(id)g_data_0x88e000 removeAllObjects];
    r9 = [(id)g_data_0x88e008 removeAllObjects];
    r10 = [(id)g_data_0x88e010 removeAllObjects];
    r11 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    r12 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x204674);

label_0x203bd0: ;
    return arg0;

label_0x203b64: ;
label_0x203b6c: ;
    return (DYVal)DYVal();
}

// [0x203bdc..0x204584] // Refs: DILiveMysteryRecord, NSCharacterSet, NSDate, NSProcessInfo
DYVal hook_or_fn_0x203bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121;
    DYVal local_0x100, local_0x130;
    DYVal stack_chk_guard, v0, v2, v29, v4, v5, v6, v7, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x200964(v7, arg1, arg2, arg3);
    if (!r1) goto label_0x20453c;
    r2 = hook_or_fn_0x1ff318(r1, arg1, arg2, arg3);
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x203c4c;
    r4 = hook_or_fn_0x203b00(arg0, 0, arg2, arg3);

label_0x203c4c: ;
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v6, r5);
    if (!(r6 & 1)) goto label_0x203c9c;
    r7 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r8 = [(id)v6 stringByTrimmingCharactersInSet:r7];
    goto label_0x203ca8;

label_0x203c9c: ;

label_0x203ca8: ;
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v5, r9);
    if (!(r10 & 1)) goto label_0x203cf0;
    r11 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r12 = [(id)v5 stringByTrimmingCharactersInSet:r11];
    goto label_0x203cf8;

label_0x203cf0: ;

label_0x203cf8: ;
    r13 = hook_or_fn_0x200844(@"");
    if (!(r13 & 1)) goto label_0x203df4;

label_0x203d10: ;
    r14 = hook_or_fn_0x200844(@"");
    if ((r14 & 1)) goto label_0x203d44;
    r15 = hook_or_fn_0x200844(@"");
    if ((r15 & 1)) goto label_0x203d44;
    r16 = [@"" length];

label_0x203d44: ;
    r17 = hook_or_fn_0x1ff340(arg2);
    r18 = hook_or_fn_0x1ff404(arg3);
    r19 = hook_or_fn_0x200284(v4);
    if ((r19 & 1)) goto label_0x203da8;
    r20 = [(id)v4 length];

label_0x203da8: ;
    r21 = hook_or_fn_0x200284(v7);
    if ((r21 & 1)) goto label_0x203dd0;
    r22 = [(id)v7 length];
    r23 = [(id)r17 length];
    if (!r23) goto label_0x203e18;
    goto label_0x203e44;

label_0x203df4: ;
    r24 = hook_or_fn_0x200844(((r22 == 0) ? @"" : v7));
    if ((v29[0x18] & 1)) goto label_0x203d10;
    if (v29[0x10] > 1) goto label_0x203d10;
    if (r24) goto label_0x203d10;
    goto label_0x204534;

label_0x203e18: ;
    r25 = [(id)r18 length];
    if (!r25) goto label_0x203e2c;
    goto label_0x203e40;

label_0x203e2c: ;
    r26 = [(id)v8 length];
    if (!r26) goto label_0x204570;

label_0x203e40: ;

label_0x203e44: ;
    r27 = [(id)v0 stringByAppendingString:v2];
    r28 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0);
    r29 = [(id)g_data_0x88e000 objectForKeyedSubscript:r27];
    if (r29) goto label_0x203f80;
    r30 = [(id)g_data_0x88e000 count];
    if (r30 < 0xf0) goto label_0x203f64;
    r31 = [(id)g_data_0x88e000 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (!r31) goto label_0x203f5c;

label_0x203ecc: ;

label_0x203ed0: ;
    if ((*v8) == g_data_0x88b180) goto label_0x203ee0;
    r32 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88e000);

label_0x203ee0: ;
    r33 = [(id)g_data_0x88e000 objectForKeyedSubscript:v8[0]];
    r34 = [(id)r33 lastSeenAt];
    if (d0 <= d8) goto label_0x203f20;
    r35 = [(id)r33 lastSeenAt];
    if ((0 + 1) < r31) goto label_0x203ed0;
    r36 = [(id)g_data_0x88e000 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (r36) goto label_0x203ecc;
    if (!v8[0]) goto label_0x203f64;
    r37 = [(id)g_data_0x88e000 removeObjectForKey:v8[0]];
    goto label_0x203f60;

label_0x203f5c: ;
    r38 = [DILiveMysteryRecord new];
    r39 = [(id)r38 setRecordKey:r27];
    r40 = [(id)g_data_0x88e000 setObject:r38 forKeyedSubscript:r27];
    r41 = [(id)r17 length];
    if (!r41) goto label_0x203f90;
    r42 = [(id)r38 setSecUid:r17];

label_0x203f90: ;
    r43 = [(id)r18 length];
    if (!r43) goto label_0x203fa8;
    r44 = [(id)r38 setUid:r18];

label_0x203fa8: ;
    r45 = [(id)v8 length];
    if (!r45) goto label_0x203fbc;
    r46 = [(id)r38 setWebcastUid:v8];
    r47 = [((r16 == 0) ? @"神秘人" : @"") length];
    if (!r47) goto label_0x203fe8;
    r48 = [(id)r38 setDisplayAlias:((r16 == 0) ? @"神秘人" : @"")];
    r49 = [(id)r38 aliasHistory];
    r50 = [(id)r49 addObject:((r16 == 0) ? @"神秘人" : @"")];
    r51 = [((r22 == 0) ? @"" : v7) length];
    if (!r51) goto label_0x204014;
    r52 = [(id)r38 douyinId];
    r53 = [(id)r52 length];
    if (r53) goto label_0x204014;
    r54 = [(id)r38 setDouyinId:((r22 == 0) ? @"" : v7)];

label_0x204014: ;
    r55 = [(id)r38 mysteryManLevel];
    if (v29[0x10] <= r55) goto label_0x204034;
    r56 = [(id)r38 setMysteryManLevel:v29[0x10]];

label_0x204034: ;
    if (!v29[0x18]) goto label_0x204048;
    r57 = [(id)r38 setIsAnonymousFlag:1];

label_0x204048: ;
    r58 = [(id)r38 consumeLevel];
    if (v29[0x20] <= r58) goto label_0x204060;
    r59 = [(id)r38 setConsumeLevel:v29[0x20]];

label_0x204060: ;
    r60 = [(id)r38 eventCount];
    r61 = [(id)r38 setEventCount:(r60 + 1)];
    r62 = [(id)r38 setLastAction:((arg1 == 0) ? @"互动" : arg1)];
    r63 = [NSDate date];
    r64 = [(id)r63 timeIntervalSince1970];
    r65 = [(id)r38 setLastSeenAt:((arg1 == 0) ? @"互动" : arg1)];
    r66 = hook_or_fn_0x20077c(@"", ((r16 == 0) ? @"神秘人" : @""), ((arg1 == 0) ? @"互动" : arg1));
    if (!r66) goto label_0x20416c;
    r67 = [(id)r38 setRealNickname:@""];
    r68 = [(id)r38 setState:2];
    r69 = [((r16 == 0) ? @"神秘人" : @"") length];
    if (!r69) goto label_0x2040e8;
    r70 = [(id)g_data_0x88e008 setObject:@"" forKeyedSubscript:((r16 == 0) ? @"神秘人" : @"")];

label_0x2040e8: ;
    r71 = [(id)r38 secUid];
    r72 = [(id)r71 length];
    if (!r72) goto label_0x20412c;
    r73 = [(id)r38 secUid];
    r74 = [(id)g_data_0x88e010 setObject:@"" forKeyedSubscript:r73];

label_0x20412c: ;
    r75 = [(id)r38 uid];
    r76 = [(id)r75 length];
    if (!r76) goto label_0x20416c;
    r77 = [(id)r38 uid];
    r78 = [(id)g_data_0x88e010 setObject:@"" forKeyedSubscript:r77];

label_0x20416c: ;
    r79 = [(id)r38 secUid];
    r80 = [(id)r79 length];
    if (!r80) goto label_0x2041a0;
    r81 = [(id)r38 secUid];
    goto label_0x2041f8;

label_0x2041a0: ;
    r82 = [(id)r38 uid];
    r83 = [(id)r82 length];
    if (!r83) goto label_0x2041f0;
    r84 = [(id)r38 uid];
    r85 = [@"uid:" stringByAppendingString:r84];
    goto label_0x2041f8;

label_0x2041f0: ;
    r86 = [@"" length];
    if (!r86) goto label_0x20427c;
    r87 = [(id)g_data_0x88dff0 objectForKeyedSubscript:@""];
    if (!r87) goto label_0x204284;
    r88 = [NSProcessInfo processInfo];
    r89 = [(id)r88 systemUptime];
    r90 = [(id)r87 fetchedAt];
    if ((d8 - d0) <= 600) goto label_0x204284;
    r91 = hook_or_fn_0x200494(r38, r87, @"");
    goto label_0x204354;

label_0x20427c: ;

label_0x204284: ;
    r92 = [(id)r38 secUid];
    r93 = [(id)r92 length];
    if (!r93) goto label_0x2042a8;
    goto label_0x2042c8;

label_0x2042a8: ;
    r94 = [(id)r38 uid];
    r95 = [(id)r94 length];
    if (!r95) goto label_0x20432c;

label_0x2042c8: ;
    r96 = [(id)r38 realNickname];
    r97 = [(id)r96 length];
    if (!r97) goto label_0x204304;
    r98 = [(id)r38 ipLocation];
    r99 = [(id)r98 length];
    if (!r99) goto label_0x204308;
    goto label_0x204354;

label_0x204308: ;
    r100 = [(id)r38 state];
    if (r100 == 1) goto label_0x204354;
    r101 = [(id)r38 setState:1];
    goto label_0x204358;

label_0x20432c: ;
    r102 = [(id)r38 realNickname];
    r103 = [(id)r102 length];
    if (r103) goto label_0x204354;
    r104 = [(id)r38 setState:3];

label_0x204354: ;

label_0x204358: ;
    r105 = [(id)r38 secUid];
    r106 = [(id)r105 copy];
    r107 = [(id)r38 uid];
    r108 = [(id)r107 copy];
    r109 = [(id)r38 recordKey];
    r110 = [(id)r109 copy];
    r111 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    r112 = hook_or_fn_0x202d94(r111);
    if (!r112) goto label_0x204484;
    r113 = [(id)r17 length];
    if (!r113) goto label_0x204408;
    r114 = [(id)r17 length];
    r115 = [(id)r17 substringToIndex:((r114 < 14) ? r114 : 14)];
    goto label_0x20440c;

label_0x204408: ;

label_0x20440c: ;
    r116 = [(id)r18 length];
    r117 = [(id)v8 length];
    r118 = [NSString stringWithFormat:@"MYSTERY[%@] alias=%@ nick=%@ sec=%@ uid=%@ wc=%@ mm=%ld anon=%d"];
    r119 = hook_or_fn_0x203828(r27, r118, @"MYSTERY[%@] alias=%@ nick=%@ sec=%@ uid=%@ wc=%@ mm=%ld anon=%d");
    if (!r113) goto label_0x204484;
    r120 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x204644, @"MYSTERY[%@] alias=%@ nick=%@ sec=%@ uid=%@ wc=%@ mm=%ld anon=%d");
    if (!0) goto label_0x2044f0;
    r121 = hook_or_fn_0x1ff0c8(NSString, r108, 0x88b180, &local_0x100);
    if ((*stack_chk_guard) != &hook_or_fn_0x204584) goto label_0x204580;
    return arg0;

label_0x204570: ;
    goto label_0x203e44;

label_0x204580: ;

label_0x203dd0: ;
label_0x203f20: ;
label_0x203f60: ;
label_0x203f64: ;
label_0x203f80: ;
label_0x203fbc: ;
label_0x203fe8: ;
label_0x2041f8: ;
label_0x204304: ;
label_0x204484: ;
label_0x2044f0: ;
label_0x204534: ;
label_0x20453c: ;
    return (DYVal)DYVal();
}

// [0x204584..0x204644] // Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal hook_or_fn_0x204584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    if (arg0[0x28] != 0x88b180) goto label_0x204634;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r2 = [(id)g_data_0x88e000 objectForKeyedSubscript:arg0[0x20]];
    if (!r2) goto label_0x204610;
    if (!arg1) goto label_0x2045e0;
    r3 = hook_or_fn_0x200494(r2, arg1, arg0[0x20], arg3);
    goto label_0x204610;

label_0x2045e0: ;
    r4 = [(id)v0 realNickname];
    r5 = [(id)r4 length];
    if (r5) goto label_0x204610;
    r6 = [(id)arg2 code];
    r7 = [(id)r2 setState:((r6 == -0x194) ? 3 : (3 + 1))];
    r8 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, ((r6 == -0x194) ? 3 : (3 + 1)));
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 postNotificationName:@"DYInsLiveMysteryDataChangedNotification" object:0];
    return arg1;

label_0x204610: ;
label_0x204634: ;
    return (DYVal)DYVal();
}

// [0x204644..0x204674] // GlobalBlock struct @ 0x742ae0 | Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x204644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"DYInsLiveMysteryDataChangedNotification" object:0];
    return r1;
}

// [0x204674..0x2046a4] // GlobalBlock struct @ 0x742b30 | Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x204674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"DYInsLiveMysteryDataChangedNotification" object:0];
    return r1;
}

// [0x2046a4..0x2046dc]
DYVal hook_or_fn_0x2046a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1ff318(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r3 = [(id)g_data_0x88e000 count];
    r4 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, arg1, arg2, arg3);
    return r3;
}

// [0x2046dc..0x2046e0]
DYVal hook_or_fn_0x2046dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refresh];
}

#pragma mark - @implementation DILiveMysteryOverlayCell

@implementation DILiveMysteryOverlayCell

// [0x2046e0..0x204e8c]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98;
    DYVal stack_chk_guard, v29;
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x204e74;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [(id)r1 setSelectionStyle:0];
    r8 = [UIBackgroundConfiguration clearConfiguration];
    r9 = [(id)r1 setBackgroundConfiguration:r8];
    r10 = [UIView new];
    r1->_cardView = r10;
    r11 = [r1->_cardView setTranslatesAutoresizingMaskIntoConstraints:0];
    r12 = [DAITheme cardBg];
    r13 = [r1->_cardView setBackgroundColor:r12];
    r14 = [r1->_cardView layer];
    r15 = [(id)r14 setCornerRadius:14];
    r16 = [r1->_cardView layer];
    r17 = [(id)r16 setCornerCurve:(*kCACornerCurveContinuous)];
    r18 = [r1->_cardView setClipsToBounds:1];
    r19 = [(id)r1 contentView];
    r20 = [(id)r19 addSubview:r1->_cardView];
    r21 = [UILabel new];
    r1->_titleLabel = r21;
    r22 = [r1->_titleLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r23 = [UIFont systemFontOfSize:0 weight:reuseIdentifier];
    r24 = [r1->_titleLabel setFont:r23];
    r25 = [UIColor labelColor];
    r26 = [r1->_titleLabel setTextColor:r25];
    r27 = [r1->_titleLabel setLineBreakMode:4];
    r28 = [UILabel new];
    r1->_subLabel = r28;
    r29 = [r1->_subLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r30 = [UIFont systemFontOfSize:0 weight:reuseIdentifier];
    r31 = [r1->_subLabel setFont:r30];
    r32 = [UIColor secondaryLabelColor];
    r33 = [r1->_subLabel setTextColor:r32];
    r34 = [r1->_subLabel setLineBreakMode:4];
    r35 = [UILabel new];
    r1->_pillLabel = r35;
    r36 = [r1->_pillLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r37 = [UIFont systemFontOfSize:0 weight:reuseIdentifier];
    r38 = [r1->_pillLabel setFont:r37];
    r39 = [r1->_pillLabel setTextAlignment:1];
    r40 = [r1->_pillLabel layer];
    r41 = [(id)r40 setCornerRadius:9];
    r42 = [r1->_pillLabel layer];
    r43 = [(id)r42 setCornerCurve:(*kCACornerCurveContinuous)];
    r44 = [r1->_pillLabel setClipsToBounds:1];
    r45 = [r1->_pillLabel setContentCompressionResistancePriority:0 forAxis:reuseIdentifier];
    r46 = [r1->_pillLabel setContentHuggingPriority:0 forAxis:reuseIdentifier];
    r47 = [r1->_cardView addSubview:r1->_titleLabel];
    r48 = [r1->_cardView addSubview:r1->_subLabel];
    r49 = [r1->_cardView addSubview:r1->_pillLabel];
    r50 = [r1->_cardView topAnchor];
    r51 = [(id)r1 contentView];
    r52 = [(id)r51 topAnchor];
    r53 = [(id)r50 constraintEqualToAnchor:r52 constant:reuseIdentifier];
    r54 = [r1->_cardView bottomAnchor];
    r55 = [(id)r1 contentView];
    r56 = [(id)r55 bottomAnchor];
    r57 = [(id)r54 constraintEqualToAnchor:r56 constant:reuseIdentifier];
    r58 = [r1->_cardView leadingAnchor];
    r59 = [(id)r1 contentView];
    r60 = [(id)r59 leadingAnchor];
    r61 = [(id)r58 constraintEqualToAnchor:r60 constant:reuseIdentifier];
    r62 = [r1->_cardView trailingAnchor];
    r63 = [(id)r1 contentView];
    r64 = [(id)r63 trailingAnchor];
    r65 = [(id)r62 constraintEqualToAnchor:r64 constant:reuseIdentifier];
    r66 = [r1->_pillLabel trailingAnchor];
    r67 = [r1->_cardView trailingAnchor];
    r68 = [(id)r66 constraintEqualToAnchor:r67 constant:reuseIdentifier];
    r69 = [r1->_pillLabel centerYAnchor];
    r70 = [r1->_cardView centerYAnchor];
    r71 = [(id)r69 constraintEqualToAnchor:r70];
    r72 = [r1->_pillLabel heightAnchor];
    r73 = [(id)r72 constraintEqualToConstant:r70];
    r74 = [r1->_pillLabel widthAnchor];
    r75 = [(id)r74 constraintGreaterThanOrEqualToConstant:r70];
    r76 = [r1->_titleLabel topAnchor];
    r77 = [r1->_cardView topAnchor];
    r78 = [(id)r76 constraintEqualToAnchor:r77 constant:reuseIdentifier];
    r79 = [r1->_titleLabel leadingAnchor];
    r80 = [r1->_cardView leadingAnchor];
    r81 = [(id)r79 constraintEqualToAnchor:r80 constant:reuseIdentifier];
    r82 = [r1->_titleLabel trailingAnchor];
    r83 = [r1->_pillLabel leadingAnchor];
    r84 = [(id)r82 constraintLessThanOrEqualToAnchor:r83 constant:reuseIdentifier];
    r85 = [r1->_subLabel topAnchor];
    r86 = [r1->_titleLabel bottomAnchor];
    r87 = [(id)r85 constraintEqualToAnchor:r86 constant:reuseIdentifier];
    r88 = [r1->_subLabel leadingAnchor];
    r89 = [r1->_titleLabel leadingAnchor];
    r90 = [(id)r88 constraintEqualToAnchor:r89];
    r91 = [r1->_subLabel trailingAnchor];
    r92 = [r1->_pillLabel leadingAnchor];
    r93 = [(id)r91 constraintLessThanOrEqualToAnchor:r92 constant:reuseIdentifier];
    r94 = [r1->_subLabel bottomAnchor];
    r95 = [r1->_cardView bottomAnchor];
    r96 = [(id)r94 constraintEqualToAnchor:r95 constant:reuseIdentifier];
    r97 = [NSArray arrayWithObjects:(v29 - 0xe8) count:15];
    r98 = [NSLayoutConstraint activateConstraints:r97];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x204e88;
    return r1;

label_0x204e88: ;

label_0x204e74: ;
    return (id)DYVal();
}

// [0x204e8c..0x204ef4]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2, r3;
    r1 = [super setHighlighted:highlighted animated:animated];
    r2 = [self cardView];
    r3 = [(id)r2 setAlpha:0.68];
    return;
}

// [0x204ef4..0x20530c]
- (void)bindRecord:(id)bindRecord {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal v0, v2;
    r1 = [bindRecord realNickname];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2050e4;
    r3 = [bindRecord realNickname];
    r4 = [self titleLabel];
    r5 = [(id)r4 setText:r3];
    r6 = [NSMutableArray array];
    r7 = [bindRecord displayAlias];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x204f98;
    r9 = [bindRecord displayAlias];
    r10 = [(id)r6 addObject:r9];

label_0x204f98: ;
    r11 = [bindRecord douyinId];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x204ff4;
    r13 = [bindRecord douyinId];
    r14 = [NSString stringWithFormat:@"抖音号 %@"];
    r15 = [(id)r6 addObject:r14];

label_0x204ff4: ;
    r16 = [bindRecord ipLocation];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x205028;
    r18 = [bindRecord ipLocation];
    r19 = [(id)r6 addObject:r18];

label_0x205028: ;
    r20 = [(id)r6 componentsJoinedByString:@" · "];
    r21 = [self subLabel];
    r22 = [(id)r21 setText:r20];
    r23 = [self pillLabel];
    r24 = [(id)r23 setText:@" 已还原 "];
    r25 = [DAITheme emeraldAccent];
    r26 = [self pillLabel];
    r27 = [(id)r26 setTextColor:r25];
    r28 = [(id)r25 colorWithAlphaComponent:r25];
    r29 = [self pillLabel];
    r30 = [(id)r29 setBackgroundColor:r28];
    goto label_0x2052f4;

label_0x2050e4: ;
    r31 = [(id)v0 displayAlias];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x205114;
    r33 = [bindRecord displayAlias];
    goto label_0x20511c;

label_0x205114: ;

label_0x20511c: ;
    r34 = [(id)r29 titleLabel];
    r35 = [(id)r34 setText:@"神秘人"];
    if (!r32) goto label_0x20513c;
    r36 = [bindRecord state];
    if (r36 != 3) goto label_0x205190;
    r37 = [(id)r29 subLabel];
    r38 = [(id)r37 setText:@"服务端已彻底脱敏"];
    r39 = [(id)r29 pillLabel];
    goto label_0x205280;
    r40 = [bindRecord state];
    if (r40 != 1) goto label_0x20521c;
    r41 = [(id)r29 subLabel];
    r42 = [(id)r41 setText:@"正在反查真实信息…"];
    r43 = [(id)r29 pillLabel];
    r44 = [(id)r43 setText:@" 反查中 "];
    r45 = [DAITheme monoAccentBg];
    r46 = [(id)r29 pillLabel];
    r47 = [(id)r46 setTextColor:r45];
    goto label_0x2052d4;

label_0x20521c: ;
    r48 = [bindRecord secUid];
    r49 = [(id)r48 length];
    r50 = [(id)r29 subLabel];
    r51 = [(id)r50 setText:((r49 == 0) ? @"等待标识补全" : @"点击查看或重新反查")];
    r52 = [(id)r29 pillLabel];

label_0x205280: ;
    r53 = [(id)v0 setText:v2];
    r54 = [UIColor secondaryLabelColor];
    r55 = [(id)r29 pillLabel];
    r56 = [(id)r55 setTextColor:r54];
    r57 = [UIColor secondaryLabelColor];

label_0x2052d4: ;
    r58 = [(id)v0 colorWithAlphaComponent:v2];
    r59 = [(id)r29 pillLabel];
    r60 = [(id)r59 setBackgroundColor:r58];
    return;

label_0x20513c: ;
label_0x205190: ;
label_0x2052f4: ;
    return;
}

// [0x20530c..0x205318]
- (id)cardView {
    return self->_cardView;
}

// [0x205318..0x205344]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x205344..0x205350]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x205350..0x20537c]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x20537c..0x205388]
- (id)subLabel {
    return self->_subLabel;
}

// [0x205388..0x2053b4]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x2053b4..0x2053c0]
- (id)pillLabel {
    return self->_pillLabel;
}

// [0x2053c0..0x2053ec]
- (void)setPillLabel:(id)pillLabel {
    self->_pillLabel = pillLabel;
    return;
}

// [0x2053ec..0x20541c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
