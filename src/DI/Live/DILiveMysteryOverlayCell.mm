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
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsLiveMysteryProbeEnabled");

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
    r2 = DYCallSDK(object_getClass, arg0, arg1, v30, arg3);
    r3 = DYCallSDK(NSStringFromClass, r2, arg1, v30, arg3);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%@");
    r5 = hook_or_fn_0x1ff318(r4, arg1, @"%@:%@", arg3);
    r6 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, @"%@:%@", arg3);
    r7 = DYMsg(g_data_0x88e020, @selector(containsObject:), r4);
    r8 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg1, r4, arg3);
    if ((r7 & 1)) goto label_0x2031e4;
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x202eac: ;
    if (0 > 5) goto label_0x202f1c;
    if (!r2) goto label_0x202f1c;
    r10 = DYCallSDK(NSStringFromClass, r2);
    r11 = DYMsg(r9, @selector(addObject:), ((r10 == 0) ? DYVal(@"?" ) : DYVal(r10)));
    r12 = DYMsg(objc_getClass("NSObject"), @selector(class));
    if (r2 == r12) goto label_0x202f1c;
    r13 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (r2 == r13) goto label_0x202f1c;
    r14 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    if (r2 == r14) goto label_0x202f1c;
    r15 = DYCallSDK(class_getSuperclass, r2, ((r10 == 0) ? DYVal(@"?" ) : DYVal(r10)));
    goto label_0x202eac;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYCallSDK(class_copyPropertyList, r2, &local_0x4c, ((r10 == 0) ? DYVal(@"?" ) : DYVal(r10)));

label_0x202f50: ;
    if (0 >= 0) goto label_0x203058;
    r18 = DYMsg(r16, @selector(count));
    if (r18 >= 24) goto label_0x203058;
    r19 = DYCallSDK(property_getName, r17[0]);
    if (!r19) goto label_0x203050;
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r19);
    r21 = DYMsg(r20, @selector(lowercaseString));
    r22 = DYMsg(r21, @selector(containsString:), @"user");
    if ((r22 & 1)) goto label_0x203044;
    r23 = DYMsg(r21, @selector(containsString:), @"mystery");
    if ((r23 & 1)) goto label_0x203044;
    r24 = DYMsg(r21, @selector(containsString:), @"anon");
    if ((r24 & 1)) goto label_0x203044;
    r25 = DYMsg(r21, @selector(containsString:), @"sec");
    if ((r25 & 1)) goto label_0x203044;
    r26 = DYMsg(r21, @selector(containsString:), @"nick");
    if ((r26 & 1)) goto label_0x203044;
    r27 = DYMsg(r21, @selector(containsString:), @"desens");
    if ((r27 & 1)) goto label_0x203044;
    r28 = DYMsg(r21, @selector(containsString:), @"display");
    if ((r28 & 1)) goto label_0x203044;
    r29 = DYMsg(r21, @selector(containsString:), @"secret");
    if ((r29 & 1)) goto label_0x203044;
    r30 = DYMsg(r21, @selector(containsString:), @"webcast");
    if ((r30 & 1)) goto label_0x203044;
    r31 = DYMsg(r21, @selector(containsString:), @"card");
    if ((r31 & 1)) goto label_0x203044;
    r32 = DYMsg(r21, @selector(containsString:), @"id");
    if (!r32) goto label_0x203048;
    r33 = DYMsg(r16, @selector(addObject:), r20);

label_0x203050: ;
    goto label_0x202f50;
    r34 = DYCallSDK(free, r17);
    r35 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r36 = DYCallSDK(class_copyIvarList, r2, &local_0x48);

label_0x203090: ;
    if (0 >= 0) goto label_0x203138;
    r37 = DYMsg(r35, @selector(count));
    if (r37 >= 16) goto label_0x203138;
    r38 = DYCallSDK(ivar_getName, r36[0]);
    if (!r38) goto label_0x203130;
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r38);
    r40 = DYMsg(r39, @selector(lowercaseString));
    r41 = DYMsg(r40, @selector(containsString:), @"user");
    if ((r41 & 1)) goto label_0x203120;
    r42 = DYMsg(r40, @selector(containsString:), @"mystery");
    if ((r42 & 1)) goto label_0x203120;
    r43 = DYMsg(r40, @selector(containsString:), @"anon");
    if ((r43 & 1)) goto label_0x203120;
    r44 = DYMsg(r40, @selector(containsString:), @"sec");
    if ((r44 & 1)) goto label_0x203120;
    r45 = DYMsg(r40, @selector(containsString:), @"nick");
    if ((r45 & 1)) goto label_0x203120;
    r46 = DYMsg(r40, @selector(containsString:), @"card");
    if (!r46) goto label_0x203128;

label_0x203120: ;
    r47 = DYMsg(r35, @selector(addObject:), r39);

label_0x203130: ;
    goto label_0x203090;

label_0x203138: ;
    r48 = DYCallSDK(free, r36);
    r49 = DYMsg(r9, @selector(componentsJoinedByString:), @"->");
    r50 = DYMsg(r16, @selector(componentsJoinedByString:), @",");
    r51 = DYMsg(r35, @selector(componentsJoinedByString:), @",");
    r52 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ class=%@ chain=[%@] props=[%@] ivars=[%@]");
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
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(isEqualToString:), @"HTSLiveUser");
    if ((r3 & 1)) goto label_0x203260;
    r4 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"LiveUserModel");
    if (!r4) goto label_0x20328c;
    goto label_0x203274;

label_0x203270: ;
    if (stack_chk_guard != v8) goto label_0x20342c;
    return 0;
    r5 = DYMsg(@[@"user", @"targetUser", @"userModel", @"previewUser", @"cardUser", @"liveUser", @"roomUser", @"audienceUser", @"member", @"profile", @"userInfo", @"model", /* +5 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x203408;

label_0x2032a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2032c0;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"user", @"targetUser", @"userModel", @"previewUser", @"cardUser", @"liveUser", @"roomUser", @"audienceUser", @"member", @"profile", @"userInfo", @"model", /* +5 more */]);

label_0x2032c0: ;
    r7 = hook_or_fn_0x2f751c(arg0, v8[0]);
    if (r7 == 0) goto label_0x2033e4;
    r8 = DYMsg(r7, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, v8[0]);
    r10 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(isEqualToString:), @"HTSLiveUser");
    if ((r10 & 1)) goto label_0x203410;
    r11 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(containsString:), @"LiveUserModel");
    if (r11) goto label_0x203410;
    if (arg1 > 1) goto label_0x2033e0;
    r12 = DYMsg(v8[0], @selector(isEqualToString:), @"viewModel");
    if ((r12 & 1)) goto label_0x2033c8;
    r13 = DYMsg(v8[0], @selector(isEqualToString:), @"store");
    if ((r13 & 1)) goto label_0x2033c8;
    r14 = DYMsg(v8[0], @selector(isEqualToString:), @"config");
    if ((r14 & 1)) goto label_0x2033c8;
    r15 = DYMsg(v8[0], @selector(isEqualToString:), @"dataSource");
    if ((r15 & 1)) goto label_0x2033c8;
    r16 = DYMsg(v8[0], @selector(isEqualToString:), @"context");
    if ((r16 & 1)) goto label_0x2033c8;
    r17 = DYMsg(v8[0], @selector(isEqualToString:), @"profile");
    if ((r17 & 1)) goto label_0x2033c8;
    r18 = DYMsg(v8[0], @selector(isEqualToString:), @"model");
    if (!r18) goto label_0x2033e0;

label_0x2033c8: ;
    r19 = hook_or_fn_0x2031fc(r7, (arg1 + 1));
    if (r19) goto label_0x203424;
    if ((0 + 1) < r5) goto label_0x2032ac;
    r20 = DYMsg(@[@"user", @"targetUser", @"userModel", @"previewUser", @"cardUser", @"liveUser", @"roomUser", @"audienceUser", @"member", @"profile", @"userInfo", @"model", /* +5 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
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
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x2034d0;

label_0x203464: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x203474;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x2a18cc(r3, (*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2034a8;
    if (r5) goto label_0x2034d8;
    if ((0 + 1) < r1) goto label_0x203468;
    r6 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r6) goto label_0x203464;
    goto label_0x2034d8;

label_0x2034d0: ;
    if (stack_chk_guard != v8) goto label_0x2034f8;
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
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x203584;

label_0x20352c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x203540;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(integerValue));
    if (!(r4 & 1)) goto label_0x20356c;
    r5 = DYMsg(r3, @selector(integerValue));
    if (r5) goto label_0x203588;
    goto label_0x203570;
    if ((0 + 1) < r1) goto label_0x203534;
    r6 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x20352c;

label_0x203584: ;
    if (stack_chk_guard != v8) goto label_0x2035a8;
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
    if (!(*DYVal(arg1))) goto label_0x2036a0;
    *arg1 = ((*DYVal(arg1)) - 1);
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x203638;
    r3 = DYMsg(arg0, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = hook_or_fn_0x200844(r5, r1, r4, arg3);
    if ((r6 & 1)) goto label_0x2036a4;
    r7 = DYMsg(arg0, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x203694;

label_0x203654: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x203664;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x2035ac((*DYVal(v8))[0], arg1);
    r11 = DYMsg(r10, @selector(length));
    if (r11) goto label_0x203698;
    if ((0 + 1) < r8) goto label_0x203658;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x203654;

label_0x203694: ;
    goto label_0x2036a4;

label_0x2036a0: ;
    if (stack_chk_guard != v8) goto label_0x2036bc;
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
    r1 = DYMsg(arg0[0x20], @selector(realNickname));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x20370c;

label_0x2036f0: ;
    r3 = hook_or_fn_0x19161c();
    r4 = hook_or_fn_0x1fe4d4(r3, arg0[0x20]);
    return r3;

label_0x20370c: ;
    r5 = DYMsg(arg0[0x20], @selector(secUid));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x203730;
    goto label_0x203754;

label_0x203730: ;
    r7 = DYMsg(arg0[0x20], @selector(uid));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x2036f0;

label_0x203754: ;
    r9 = hook_or_fn_0x1fefa4(@"正在反查神秘人真实资料…", 1);
    r10 = DYMsg(arg0[0x20], @selector(secUid));
    r11 = DYMsg(arg0[0x20], @selector(uid));
    r12 = hook_or_fn_0x1ff0c8(r10, r11, 0, &local_0x8);
    return arg0[0x20];
}

// [0x2037d4..0x203828]
DYVal hook_or_fn_0x2037d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg1) goto label_0x20380c;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x200494(arg0[0x20], arg1, arg2, arg3);
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg1, arg2, arg3);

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
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x203924;
    r3 = hook_or_fn_0x1ff318(r2, arg1, v30, arg3);
    r4 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, v30, arg3);
    r5 = DYMsg(arg0, @selector(length));
    if (!r5) goto label_0x203884;
    r6 = DYMsg(g_data_0x88e020, @selector(containsObject:), arg0);
    if (!r6) goto label_0x20387c;
    r7 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg1, arg0, arg3);
    goto label_0x203924;

label_0x20387c: ;
    r8 = DYMsg(g_data_0x88e020, @selector(addObject:), arg0);

label_0x203884: ;
    r9 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r10 = DYMsg(r9, @selector(setDateFormat:), @"HH:mm:ss");
    r11 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r12 = DYMsg(r9, @selector(stringFromDate:), r11);
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] %@");
    r14 = DYMsg(g_data_0x88e018, @selector(addObject:), r13);
    r15 = DYMsg(g_data_0x88e018, @selector(count));
    if (r15 < 0xc9) goto label_0x203918;
    r16 = DYMsg(g_data_0x88e018, @selector(removeObjectAtIndex:), 0);
    r17 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, 0);
    return arg0;

label_0x203918: ;
label_0x203924: ;
    return (DYVal)DYVal();
}

// [0x203934..0x203990] // Refs: NSUserDefaults
DYVal hook_or_fn_0x203934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x20397c;
    r3 = DYMsg(r1, @selector(boolForKey:), arg0);
    return r3;

label_0x20397c: ;
    return (DYVal)DYVal();
}

// [0x203990..0x203a20]
DYVal hook_or_fn_0x203990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x203a18;
    r1 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x203a18;
    r3 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x203ac8;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x203ac8;
    r4 = DYMsg(arg0, @selector(methodSignatureForSelector:), r2);
    if (!r4) goto label_0x203af0;
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != 2) goto label_0x203af0;
    r6 = DYMsg(r4, @selector(methodReturnType));
    if ((*DYVal(r6)) != 64) goto label_0x203af0;
    r7 = DYMsg(arg0, r2, r2);
    goto label_0x203af4;

label_0x203ac8: ;
    return 0;
    if (w1 != 1) goto label_0x203afc;
    r8 = DYCallSDK(objc_begin_catch, 0);
    r9 = DYCallSDK(objc_end_catch, r8);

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
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x203b34;
    r4 = DYMsg(arg0, @selector(isEqualToString:), g_data_0x88b3d0);
    if (!r4) goto label_0x203b6c;

label_0x203b34: ;
    if (!arg1) goto label_0x203b5c;
    if (!g_data_0x88e030) goto label_0x203b5c;
    if (arg1 == g_data_0x88e030) goto label_0x203b5c;
    r5 = DYMsg(arg0, @selector(length));
    g_data_0x88e030 = arg1;
    if (r5) goto label_0x203b64;
    goto label_0x203b88;

label_0x203b5c: ;
    if (!arg1) goto label_0x203b64;
    g_data_0x88e030 = arg1;
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    goto label_0x203bd0;
    r7 = DYMsg(arg0, @selector(copy));
    g_data_0x88e3d0 = r7;
    if (!arg1) goto label_0x203b88;
    g_data_0x88e030 = arg1;

label_0x203b88: ;

label_0x203b90: ;
    if (w10) goto label_0x203b90;
    r8 = DYMsg(g_data_0x88e000, @selector(removeAllObjects));
    r9 = DYMsg(g_data_0x88e008, @selector(removeAllObjects));
    r10 = DYMsg(g_data_0x88e010, @selector(removeAllObjects));
    r11 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x204674);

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
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x203c4c;
    r4 = hook_or_fn_0x203b00(arg0, 0, arg2, arg3);

label_0x203c4c: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v6, r5);
    if (!(r6 & 1)) goto label_0x203c9c;
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(v6, @selector(stringByTrimmingCharactersInSet:), r7);
    goto label_0x203ca8;

label_0x203c9c: ;

label_0x203ca8: ;
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v5, r9);
    if (!(r10 & 1)) goto label_0x203cf0;
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r12 = DYMsg(v5, @selector(stringByTrimmingCharactersInSet:), r11);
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
    r16 = DYMsg(@"", @selector(length));

label_0x203d44: ;
    r17 = hook_or_fn_0x1ff340(arg2);
    r18 = hook_or_fn_0x1ff404(arg3);
    r19 = hook_or_fn_0x200284(v4);
    if ((r19 & 1)) goto label_0x203da8;
    r20 = DYMsg(v4, @selector(length));

label_0x203da8: ;
    r21 = hook_or_fn_0x200284(v7);
    if ((r21 & 1)) goto label_0x203dd0;
    r22 = DYMsg(v7, @selector(length));
    r23 = DYMsg(r17, @selector(length));
    if (!r23) goto label_0x203e18;
    goto label_0x203e44;

label_0x203df4: ;
    r24 = hook_or_fn_0x200844(((r22 == 0) ? DYVal(@"" ) : DYVal(v7)));
    if ((v29[0x18] & 1)) goto label_0x203d10;
    if (v29[0x10] > 1) goto label_0x203d10;
    if (r24) goto label_0x203d10;
    goto label_0x204534;

label_0x203e18: ;
    r25 = DYMsg(r18, @selector(length));
    if (!r25) goto label_0x203e2c;
    goto label_0x203e40;

label_0x203e2c: ;
    r26 = DYMsg(v8, @selector(length));
    if (!r26) goto label_0x204570;

label_0x203e40: ;

label_0x203e44: ;
    r27 = DYMsg(v0, @selector(stringByAppendingString:), v2);
    r28 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0);
    r29 = DYMsg(g_data_0x88e000, @selector(objectForKeyedSubscript:), r27);
    if (r29) goto label_0x203f80;
    r30 = DYMsg(g_data_0x88e000, @selector(count));
    if (r30 < 0xf0) goto label_0x203f64;
    r31 = DYMsg(g_data_0x88e000, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (!r31) goto label_0x203f5c;

label_0x203ecc: ;

label_0x203ed0: ;
    if ((*DYVal(v8)) == g_data_0x88b180) goto label_0x203ee0;
    r32 = DYCallSDK(objc_enumerationMutation, g_data_0x88e000);

label_0x203ee0: ;
    r33 = DYMsg(g_data_0x88e000, @selector(objectForKeyedSubscript:), v8[0]);
    r34 = DYMsg(r33, @selector(lastSeenAt));
    if (d0 <= d8) goto label_0x203f20;
    r35 = DYMsg(r33, @selector(lastSeenAt));
    if ((0 + 1) < r31) goto label_0x203ed0;
    r36 = DYMsg(g_data_0x88e000, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (r36) goto label_0x203ecc;
    if (!v8[0]) goto label_0x203f64;
    r37 = DYMsg(g_data_0x88e000, @selector(removeObjectForKey:), v8[0]);
    goto label_0x203f60;

label_0x203f5c: ;
    r38 = DYMsg(objc_getClass("DILiveMysteryRecord"), @selector(new));
    r39 = DYMsg(r38, @selector(setRecordKey:), r27);
    r40 = DYMsg(g_data_0x88e000, @selector(setObject:forKeyedSubscript:), r38, r27);
    r41 = DYMsg(r17, @selector(length));
    if (!r41) goto label_0x203f90;
    r42 = DYMsg(r38, @selector(setSecUid:), r17);

label_0x203f90: ;
    r43 = DYMsg(r18, @selector(length));
    if (!r43) goto label_0x203fa8;
    r44 = DYMsg(r38, @selector(setUid:), r18);

label_0x203fa8: ;
    r45 = DYMsg(v8, @selector(length));
    if (!r45) goto label_0x203fbc;
    r46 = DYMsg(r38, @selector(setWebcastUid:), v8);
    r47 = DYMsg(((r16 == 0) ? DYVal(@"神秘人" ) : DYVal(@"")), @selector(length));
    if (!r47) goto label_0x203fe8;
    r48 = DYMsg(r38, @selector(setDisplayAlias:), ((r16 == 0) ? DYVal(@"神秘人" ) : DYVal(@"")));
    r49 = DYMsg(r38, @selector(aliasHistory));
    r50 = DYMsg(r49, @selector(addObject:), ((r16 == 0) ? DYVal(@"神秘人" ) : DYVal(@"")));
    r51 = DYMsg(((r22 == 0) ? DYVal(@"" ) : DYVal(v7)), @selector(length));
    if (!r51) goto label_0x204014;
    r52 = DYMsg(r38, @selector(douyinId));
    r53 = DYMsg(r52, @selector(length));
    if (r53) goto label_0x204014;
    r54 = DYMsg(r38, @selector(setDouyinId:), ((r22 == 0) ? DYVal(@"" ) : DYVal(v7)));

label_0x204014: ;
    r55 = DYMsg(r38, @selector(mysteryManLevel));
    if (v29[0x10] <= r55) goto label_0x204034;
    r56 = DYMsg(r38, @selector(setMysteryManLevel:), v29[0x10]);

label_0x204034: ;
    if (!v29[0x18]) goto label_0x204048;
    r57 = DYMsg(r38, @selector(setIsAnonymousFlag:), 1);

label_0x204048: ;
    r58 = DYMsg(r38, @selector(consumeLevel));
    if (v29[0x20] <= r58) goto label_0x204060;
    r59 = DYMsg(r38, @selector(setConsumeLevel:), v29[0x20]);

label_0x204060: ;
    r60 = DYMsg(r38, @selector(eventCount));
    r61 = DYMsg(r38, @selector(setEventCount:), (r60 + 1));
    r62 = DYMsg(r38, @selector(setLastAction:), ((arg1 == 0) ? DYVal(@"互动" ) : DYVal(arg1)));
    r63 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r64 = DYMsg(r63, @selector(timeIntervalSince1970));
    r65 = DYMsg(r38, @selector(setLastSeenAt:), ((arg1 == 0) ? DYVal(@"互动" ) : DYVal(arg1)));
    r66 = hook_or_fn_0x20077c(@"", ((r16 == 0) ? DYVal(@"神秘人" ) : DYVal(@"")), ((arg1 == 0) ? DYVal(@"互动" ) : DYVal(arg1)));
    if (!r66) goto label_0x20416c;
    r67 = DYMsg(r38, @selector(setRealNickname:), @"");
    r68 = DYMsg(r38, @selector(setState:), 2);
    r69 = DYMsg(((r16 == 0) ? DYVal(@"神秘人" ) : DYVal(@"")), @selector(length));
    if (!r69) goto label_0x2040e8;
    r70 = DYMsg(g_data_0x88e008, @selector(setObject:forKeyedSubscript:), @"", ((r16 == 0) ? DYVal(@"神秘人" ) : DYVal(@"")));

label_0x2040e8: ;
    r71 = DYMsg(r38, @selector(secUid));
    r72 = DYMsg(r71, @selector(length));
    if (!r72) goto label_0x20412c;
    r73 = DYMsg(r38, @selector(secUid));
    r74 = DYMsg(g_data_0x88e010, @selector(setObject:forKeyedSubscript:), @"", r73);

label_0x20412c: ;
    r75 = DYMsg(r38, @selector(uid));
    r76 = DYMsg(r75, @selector(length));
    if (!r76) goto label_0x20416c;
    r77 = DYMsg(r38, @selector(uid));
    r78 = DYMsg(g_data_0x88e010, @selector(setObject:forKeyedSubscript:), @"", r77);

label_0x20416c: ;
    r79 = DYMsg(r38, @selector(secUid));
    r80 = DYMsg(r79, @selector(length));
    if (!r80) goto label_0x2041a0;
    r81 = DYMsg(r38, @selector(secUid));
    goto label_0x2041f8;

label_0x2041a0: ;
    r82 = DYMsg(r38, @selector(uid));
    r83 = DYMsg(r82, @selector(length));
    if (!r83) goto label_0x2041f0;
    r84 = DYMsg(r38, @selector(uid));
    r85 = DYMsg(@"uid:", @selector(stringByAppendingString:), r84);
    goto label_0x2041f8;

label_0x2041f0: ;
    r86 = DYMsg(@"", @selector(length));
    if (!r86) goto label_0x20427c;
    r87 = DYMsg(g_data_0x88dff0, @selector(objectForKeyedSubscript:), @"");
    if (!r87) goto label_0x204284;
    r88 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r89 = DYMsg(r88, @selector(systemUptime));
    r90 = DYMsg(r87, @selector(fetchedAt));
    if ((d8 - d0) <= 600) goto label_0x204284;
    r91 = hook_or_fn_0x200494(r38, r87, @"");
    goto label_0x204354;

label_0x20427c: ;

label_0x204284: ;
    r92 = DYMsg(r38, @selector(secUid));
    r93 = DYMsg(r92, @selector(length));
    if (!r93) goto label_0x2042a8;
    goto label_0x2042c8;

label_0x2042a8: ;
    r94 = DYMsg(r38, @selector(uid));
    r95 = DYMsg(r94, @selector(length));
    if (!r95) goto label_0x20432c;

label_0x2042c8: ;
    r96 = DYMsg(r38, @selector(realNickname));
    r97 = DYMsg(r96, @selector(length));
    if (!r97) goto label_0x204304;
    r98 = DYMsg(r38, @selector(ipLocation));
    r99 = DYMsg(r98, @selector(length));
    if (!r99) goto label_0x204308;
    goto label_0x204354;

label_0x204308: ;
    r100 = DYMsg(r38, @selector(state));
    if (r100 == 1) goto label_0x204354;
    r101 = DYMsg(r38, @selector(setState:), 1);
    goto label_0x204358;

label_0x20432c: ;
    r102 = DYMsg(r38, @selector(realNickname));
    r103 = DYMsg(r102, @selector(length));
    if (r103) goto label_0x204354;
    r104 = DYMsg(r38, @selector(setState:), 3);

label_0x204354: ;

label_0x204358: ;
    r105 = DYMsg(r38, @selector(secUid));
    r106 = DYMsg(r105, @selector(copy));
    r107 = DYMsg(r38, @selector(uid));
    r108 = DYMsg(r107, @selector(copy));
    r109 = DYMsg(r38, @selector(recordKey));
    r110 = DYMsg(r109, @selector(copy));
    r111 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    r112 = hook_or_fn_0x202d94(r111);
    if (!r112) goto label_0x204484;
    r113 = DYMsg(r17, @selector(length));
    if (!r113) goto label_0x204408;
    r114 = DYMsg(r17, @selector(length));
    r115 = DYMsg(r17, @selector(substringToIndex:), ((r114 < 14) ? DYVal(r114 ) : DYVal(14)));
    goto label_0x20440c;

label_0x204408: ;

label_0x20440c: ;
    r116 = DYMsg(r18, @selector(length));
    r117 = DYMsg(v8, @selector(length));
    r118 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"MYSTERY[%@] alias=%@ nick=%@ sec=%@ uid=%@ wc=%@ mm=%ld anon=%d");
    r119 = hook_or_fn_0x203828(r27, r118, @"MYSTERY[%@] alias=%@ nick=%@ sec=%@ uid=%@ wc=%@ mm=%ld anon=%d");
    if (!r113) goto label_0x204484;
    r120 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x204644, @"MYSTERY[%@] alias=%@ nick=%@ sec=%@ uid=%@ wc=%@ mm=%ld anon=%d");
    if (!0) goto label_0x2044f0;
    r121 = hook_or_fn_0x1ff0c8(objc_getClass("NSString"), r108, 0x88b180, &local_0x100);
    if (stack_chk_guard != &hook_or_fn_0x204584) goto label_0x204580;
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
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88e000, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (!r2) goto label_0x204610;
    if (!arg1) goto label_0x2045e0;
    r3 = hook_or_fn_0x200494(r2, arg1, arg0[0x20], arg3);
    goto label_0x204610;

label_0x2045e0: ;
    r4 = DYMsg(v0, @selector(realNickname));
    r5 = DYMsg(r4, @selector(length));
    if (r5) goto label_0x204610;
    r6 = DYMsg(arg2, @selector(code));
    r7 = DYMsg(r2, @selector(setState:), ((r6 == -0x194) ? 3 : (3 + 1)));
    r8 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, ((r6 == -0x194) ? 3 : (3 + 1)));
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(postNotificationName:object:), @"DYInsLiveMysteryDataChangedNotification", 0);
    return arg1;

label_0x204610: ;
label_0x204634: ;
    return (DYVal)DYVal();
}

// [0x204644..0x204674] // GlobalBlock struct @ 0x742ae0 | Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x204644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsLiveMysteryDataChangedNotification", 0);
    return r1;
}

// [0x204674..0x2046a4] // GlobalBlock struct @ 0x742b30 | Keys: DYInsLiveMysteryDataChangedNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x204674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsLiveMysteryDataChangedNotification", 0);
    return r1;
}

// [0x2046a4..0x2046dc]
DYVal hook_or_fn_0x2046a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1ff318(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, arg1, arg2, arg3);
    r3 = DYMsg(g_data_0x88e000, @selector(count));
    r4 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, arg1, arg2, arg3);
    return r3;
}

// [0x2046dc..0x2046e0]
DYVal hook_or_fn_0x2046dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refresh));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysteryOverlayCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x204e74;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r8 = DYMsg(objc_getClass("UIBackgroundConfiguration"), @selector(clearConfiguration));
    r9 = DYMsg(r1, @selector(setBackgroundConfiguration:), r8);
    r10 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView = r10;
    r11 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r13 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 14);
    r16 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r18 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(setClipsToBounds:), 1);
    r19 = DYMsg(r1, @selector(contentView));
    r20 = DYMsg(r19, @selector(addSubview:), ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView);
    r21 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel = r21;
    r22 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r23 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, reuseIdentifier);
    r24 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r26 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setTextColor:), r25);
    r27 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setLineBreakMode:), 4);
    r28 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel = r28;
    r29 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, reuseIdentifier);
    r31 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setFont:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r33 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setTextColor:), r32);
    r34 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setLineBreakMode:), 4);
    r35 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel = r35;
    r36 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r37 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, reuseIdentifier);
    r38 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setFont:), r37);
    r39 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setTextAlignment:), 1);
    r40 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(layer));
    r41 = DYMsg(r40, @selector(setCornerRadius:), 9);
    r42 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(layer));
    r43 = DYMsg(r42, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r44 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setClipsToBounds:), 1);
    r45 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setContentCompressionResistancePriority:forAxis:), 0, reuseIdentifier);
    r46 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setContentHuggingPriority:forAxis:), 0, reuseIdentifier);
    r47 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel);
    r48 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel);
    r49 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel);
    r50 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(topAnchor));
    r51 = DYMsg(r1, @selector(contentView));
    r52 = DYMsg(r51, @selector(topAnchor));
    r53 = DYMsg(r50, @selector(constraintEqualToAnchor:constant:), r52, reuseIdentifier);
    r54 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(bottomAnchor));
    r55 = DYMsg(r1, @selector(contentView));
    r56 = DYMsg(r55, @selector(bottomAnchor));
    r57 = DYMsg(r54, @selector(constraintEqualToAnchor:constant:), r56, reuseIdentifier);
    r58 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(leadingAnchor));
    r59 = DYMsg(r1, @selector(contentView));
    r60 = DYMsg(r59, @selector(leadingAnchor));
    r61 = DYMsg(r58, @selector(constraintEqualToAnchor:constant:), r60, reuseIdentifier);
    r62 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(trailingAnchor));
    r63 = DYMsg(r1, @selector(contentView));
    r64 = DYMsg(r63, @selector(trailingAnchor));
    r65 = DYMsg(r62, @selector(constraintEqualToAnchor:constant:), r64, reuseIdentifier);
    r66 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(trailingAnchor));
    r67 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(trailingAnchor));
    r68 = DYMsg(r66, @selector(constraintEqualToAnchor:constant:), r67, reuseIdentifier);
    r69 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(centerYAnchor));
    r70 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(centerYAnchor));
    r71 = DYMsg(r69, @selector(constraintEqualToAnchor:), r70);
    r72 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(heightAnchor));
    r73 = DYMsg(r72, @selector(constraintEqualToConstant:), r70);
    r74 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(widthAnchor));
    r75 = DYMsg(r74, @selector(constraintGreaterThanOrEqualToConstant:), r70);
    r76 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(topAnchor));
    r77 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(topAnchor));
    r78 = DYMsg(r76, @selector(constraintEqualToAnchor:constant:), r77, reuseIdentifier);
    r79 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(leadingAnchor));
    r80 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(leadingAnchor));
    r81 = DYMsg(r79, @selector(constraintEqualToAnchor:constant:), r80, reuseIdentifier);
    r82 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(trailingAnchor));
    r83 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(leadingAnchor));
    r84 = DYMsg(r82, @selector(constraintLessThanOrEqualToAnchor:constant:), r83, reuseIdentifier);
    r85 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(topAnchor));
    r86 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(bottomAnchor));
    r87 = DYMsg(r85, @selector(constraintEqualToAnchor:constant:), r86, reuseIdentifier);
    r88 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(leadingAnchor));
    r89 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(leadingAnchor));
    r90 = DYMsg(r88, @selector(constraintEqualToAnchor:), r89);
    r91 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(trailingAnchor));
    r92 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(leadingAnchor));
    r93 = DYMsg(r91, @selector(constraintLessThanOrEqualToAnchor:constant:), r92, reuseIdentifier);
    r94 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(bottomAnchor));
    r95 = DYMsg(((DILiveMysteryOverlayCell *)(id)DYVal(r1))->_cardView, @selector(bottomAnchor));
    r96 = DYMsg(r94, @selector(constraintEqualToAnchor:constant:), r95, reuseIdentifier);
    r97 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe8), 15);
    r98 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r97);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x204e88;
    return r1;

label_0x204e88: ;

label_0x204e74: ;
    return (id)DYVal();
}

// [0x204e8c..0x204ef4]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysteryOverlayCell")), @selector(setHighlighted:animated:), highlighted, animated);
    r2 = DYMsg(self, @selector(cardView));
    r3 = DYMsg(r2, @selector(setAlpha:), 0.68);
    return;
}

// [0x204ef4..0x20530c]
- (void)bindRecord:(id)bindRecord {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal v0, v2;
    r1 = DYMsg(bindRecord, @selector(realNickname));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2050e4;
    r3 = DYMsg(bindRecord, @selector(realNickname));
    r4 = DYMsg(self, @selector(titleLabel));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(bindRecord, @selector(displayAlias));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x204f98;
    r9 = DYMsg(bindRecord, @selector(displayAlias));
    r10 = DYMsg(r6, @selector(addObject:), r9);

label_0x204f98: ;
    r11 = DYMsg(bindRecord, @selector(douyinId));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x204ff4;
    r13 = DYMsg(bindRecord, @selector(douyinId));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号 %@");
    r15 = DYMsg(r6, @selector(addObject:), r14);

label_0x204ff4: ;
    r16 = DYMsg(bindRecord, @selector(ipLocation));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x205028;
    r18 = DYMsg(bindRecord, @selector(ipLocation));
    r19 = DYMsg(r6, @selector(addObject:), r18);

label_0x205028: ;
    r20 = DYMsg(r6, @selector(componentsJoinedByString:), @" · ");
    r21 = DYMsg(self, @selector(subLabel));
    r22 = DYMsg(r21, @selector(setText:), r20);
    r23 = DYMsg(self, @selector(pillLabel));
    r24 = DYMsg(r23, @selector(setText:), @" 已还原 ");
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(emeraldAccent));
    r26 = DYMsg(self, @selector(pillLabel));
    r27 = DYMsg(r26, @selector(setTextColor:), r25);
    r28 = DYMsg(r25, @selector(colorWithAlphaComponent:), r25);
    r29 = DYMsg(self, @selector(pillLabel));
    r30 = DYMsg(r29, @selector(setBackgroundColor:), r28);
    goto label_0x2052f4;

label_0x2050e4: ;
    r31 = DYMsg(v0, @selector(displayAlias));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x205114;
    r33 = DYMsg(bindRecord, @selector(displayAlias));
    goto label_0x20511c;

label_0x205114: ;

label_0x20511c: ;
    r34 = DYMsg(r29, @selector(titleLabel));
    r35 = DYMsg(r34, @selector(setText:), @"神秘人");
    if (!r32) goto label_0x20513c;
    r36 = DYMsg(bindRecord, @selector(state));
    if (r36 != 3) goto label_0x205190;
    r37 = DYMsg(r29, @selector(subLabel));
    r38 = DYMsg(r37, @selector(setText:), @"服务端已彻底脱敏");
    r39 = DYMsg(r29, @selector(pillLabel));
    goto label_0x205280;
    r40 = DYMsg(bindRecord, @selector(state));
    if (r40 != 1) goto label_0x20521c;
    r41 = DYMsg(r29, @selector(subLabel));
    r42 = DYMsg(r41, @selector(setText:), @"正在反查真实信息…");
    r43 = DYMsg(r29, @selector(pillLabel));
    r44 = DYMsg(r43, @selector(setText:), @" 反查中 ");
    r45 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r46 = DYMsg(r29, @selector(pillLabel));
    r47 = DYMsg(r46, @selector(setTextColor:), r45);
    goto label_0x2052d4;

label_0x20521c: ;
    r48 = DYMsg(bindRecord, @selector(secUid));
    r49 = DYMsg(r48, @selector(length));
    r50 = DYMsg(r29, @selector(subLabel));
    r51 = DYMsg(r50, @selector(setText:), ((r49 == 0) ? DYVal(@"等待标识补全" ) : DYVal(@"点击查看或重新反查")));
    r52 = DYMsg(r29, @selector(pillLabel));

label_0x205280: ;
    r53 = DYMsg(v0, @selector(setText:), v2);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r55 = DYMsg(r29, @selector(pillLabel));
    r56 = DYMsg(r55, @selector(setTextColor:), r54);
    r57 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));

label_0x2052d4: ;
    r58 = DYMsg(v0, @selector(colorWithAlphaComponent:), v2);
    r59 = DYMsg(r29, @selector(pillLabel));
    r60 = DYMsg(r59, @selector(setBackgroundColor:), r58);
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


@end
