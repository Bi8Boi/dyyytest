// ============================================================================
//  DY778IdentityState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778IdentityState : NSObject
//  Layout    : Binary Class @ 0x885b88 | Instance Size: 152 bytes
//  Members   : 20 ivars, 19 properties, 50 methods, 20 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LiveFloatingButton, DY778LiveIdentityScope, IESLiveIMBaseClient, IESLiveIMMessageClient, NSArray, NSCharacterSet, NSDate (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2d7fc4..0x2d8048]
DYVal hook_or_fn_0x2d7fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(strncmp, arg0, "/webcast/", 9, arg3);
    r2 = DYCallSDK(strlen, (arg0 + ((r1 == 0) ? DYVal(8 ) : DYVal(0))), "/webcast/", 9, arg3);

label_0x2d8000: ;
    if (0 == 4) goto label_0x2d8038;
    r3 = DYCallSDK(strcmp, (arg0 + ((r1 == 0) ? DYVal(8 ) : DYVal(0))), DYVal(0x7465d8)[0]);
    if (!r3) goto label_0x2d8038;
    r4 = DYCallSDK(strlen, DYVal(0x7465d8)[0], DYVal(0x7465d8)[0]);
    if ((r2 + 1) != r4) goto label_0x2d8030;
    r5 = DYCallSDK(strncmp, (arg0 + ((r1 == 0) ? DYVal(8 ) : DYVal(0))), DYVal(0x7465d8)[0], r2);
    if (!r5) goto label_0x2d8038;

label_0x2d8030: ;
    goto label_0x2d8000;

label_0x2d8038: ;
    return ((0 + 1) < 4);
}

// [0x2d8048..0x2d8170] // Refs: NSDictionary, NSMutableDictionary, NSString
DYVal hook_or_fn_0x2d8048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x2d8138;
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x2d8130;

label_0x2d80ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d80bc;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x2d811c;
    r8 = DYMsg((*DYVal(v8))[0], @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(UTF8String));
    r10 = hook_or_fn_0x2d8170(r9, r6);
    if ((r10 & 1)) goto label_0x2d8118;
    r11 = DYMsg((*DYVal(v8))[0], @selector(caseInsensitiveCompare:), @"Content-Length");
    if (!r11) goto label_0x2d811c;
    r12 = DYMsg(arg0, @selector(objectForKey:), (*DYVal(v8))[0]);
    r13 = DYMsg(r1, @selector(setObject:forKey:), r12, (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x2d80b0;
    r14 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x2d80ac;

label_0x2d8138: ;
    r15 = DYMsg(r1, @selector(setObject:forKey:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), @"Cookie");
    if (stack_chk_guard != @"") goto label_0x2d816c;
    return r1;

label_0x2d816c: ;

label_0x2d80b0: ;
label_0x2d80bc: ;
label_0x2d8118: ;
label_0x2d811c: ;
label_0x2d8130: ;
    return (DYVal)DYVal();
}

// [0x2d8170..0x2d81c4]
DYVal hook_or_fn_0x2d8170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x2d81c0;

label_0x2d8190: ;
    if (0 == 0xe0) goto label_0x2d81b0;
    r1 = DYCallSDK(strcmp, arg0, DYVal(0x7460d8)[0]);
    if (r1) goto label_0x2d8190;
    goto label_0x2d81b4;

label_0x2d81b0: ;

label_0x2d81b4: ;

label_0x2d81c0: ;
    return v0;
}

// [0x2d81c4..0x2d8314] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x2d81c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d82f0;
    r3 = DYMsg(arg0, @selector(mutableCopy));
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x2d82e8;

label_0x2d8218: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d8228;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x2d8228: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x2d8298;
    r8 = DYMsg(v8[0], @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(UTF8String));
    r10 = hook_or_fn_0x2d8170(r9, r6);
    if (!r10) goto label_0x2d826c;
    r11 = DYMsg(r3, @selector(removeObjectForKey:), v8[0]);
    goto label_0x2d8294;

label_0x2d826c: ;
    r12 = DYMsg(r8, @selector(isEqualToString:), @"is_login");
    if ((r12 & 1)) goto label_0x2d828c;
    r13 = DYMsg(r8, @selector(isEqualToString:), @"islogin");
    if (!r13) goto label_0x2d82a4;
    r14 = DYMsg(r3, @selector(setObject:forKey:), @(9007199261256542), v8[0]);
    if ((0 + 1) < r4) goto label_0x2d821c;
    goto label_0x2d82dc;

label_0x2d82a4: ;
    r15 = DYMsg(r8, @selector(isEqualToString:), @"current_user_id");
    if ((r15 & 1)) goto label_0x2d82cc;
    r16 = DYMsg(r8, @selector(isEqualToString:), @"current_uid");
    if (!r16) goto label_0x2d8294;

label_0x2d82cc: ;
    goto label_0x2d8290;
    r17 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r17) goto label_0x2d8218;
    goto label_0x2d82f8;
    if (stack_chk_guard != v8) goto label_0x2d8310;
    return arg0;

label_0x2d8310: ;

label_0x2d821c: ;
label_0x2d828c: ;
label_0x2d8290: ;
label_0x2d8294: ;
label_0x2d8298: ;
label_0x2d82dc: ;
label_0x2d82e8: ;
label_0x2d82f0: ;
label_0x2d82f8: ;
    return (DYVal)DYVal();
}

// [0x2d8314..0x2d843c] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x2d8314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = hook_or_fn_0x2d81c4(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x2d843c(arg1, arg1, v30, arg3);
    if (!r2) goto label_0x2d8414;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x2d8414;
    r5 = DYMsg(r1, @selector(mutableCopy));
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r6) goto label_0x2d8408;

label_0x2d838c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d839c;
    r7 = DYCallSDK(objc_enumerationMutation, r1);

label_0x2d839c: ;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x2d83f4;
    r10 = DYMsg(v8[0], @selector(lowercaseString));
    r11 = DYMsg(@[@"user_id", @"user_unique_id", @"uid"], @selector(containsObject:), r10);
    if ((r11 & 1)) goto label_0x2d83e8;
    r12 = DYMsg(r10, @selector(isEqualToString:), @"sec_user_id");
    if (!r12) goto label_0x2d83f0;

label_0x2d83e8: ;
    r13 = DYMsg(r5, @selector(setObject:forKey:), v2, v8[0]);
    if ((0 + 1) < r6) goto label_0x2d8390;
    r14 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x2d838c;
    goto label_0x2d841c;
    if (stack_chk_guard != v8) goto label_0x2d8438;
    return r1;

label_0x2d8438: ;

label_0x2d8390: ;
label_0x2d83f0: ;
label_0x2d83f4: ;
label_0x2d8408: ;
label_0x2d8414: ;
label_0x2d841c: ;
    return (DYVal)DYVal();
}

// [0x2d843c..0x2d84f4]
DYVal hook_or_fn_0x2d843c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2d7a4c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(path));
    r3 = DYMsg(r2, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(hasPrefix:), @"/webcast/im/");
    if (!(r4 & 1)) goto label_0x2d8498;

label_0x2d8490: ;
    goto label_0x2d84e4;
    r5 = DYMsg(r3, @selector(UTF8String));
    if (!r5) goto label_0x2d84e4;
    r6 = DYCallSDK(strncmp, r5, "/webcast/ranklist/", 18);
    if (!r6) goto label_0x2d8490;
    r7 = DYCallSDK(strncmp, r5, "/ranklist/", 10);
    if (!r7) goto label_0x2d8490;
    r8 = hook_or_fn_0x2d7fc4(r5, "/ranklist/", 10);
    return r8;

label_0x2d8498: ;
label_0x2d84e4: ;
    return (DYVal)DYVal();
}

// [0x2d84f4..0x2d87c0] // Refs: NSCharacterSet, NSString, NSURL
DYVal hook_or_fn_0x2d84f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v1, v30, v8;
    r1 = hook_or_fn_0x2d7a4c(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x2d8550;
    r2 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2d855c;
    r4 = DYMsg(arg0, @selector(absoluteString));
    goto label_0x2d8564;
    goto label_0x2d87ac;
    r5 = hook_or_fn_0x2d843c(arg0, r2, arg2, arg3);
    r6 = DYMsg(arg0, @selector(rangeOfString:), @"#");
    if (r6 != 9223372036854775807) goto label_0x2d859c;
    r7 = DYMsg(arg0, @selector(length));

label_0x2d859c: ;
    r8 = DYMsg(arg0, @selector(rangeOfString:options:range:), @"?", 0, 0);
    if (r8 == 9223372036854775807) goto label_0x2d8668;
    r9 = DYMsg(arg0, @selector(substringWithRange:), (r8 + 1));
    r10 = hook_or_fn_0x2d87c0(r9, r5, (r8 + 1), (r7 + v8));
    r11 = DYMsg(r9, @selector(isEqualToString:), r10);
    if ((r11 & 1)) goto label_0x2d8660;
    r12 = DYMsg(arg0, @selector(substringToIndex:), r8);
    r13 = DYMsg(arg0, @selector(substringFromIndex:), r7);
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@?%@%@");

label_0x2d8668: ;
    r15 = DYMsg(r1, @selector(user));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x2d8688;
    goto label_0x2d86a8;

label_0x2d8688: ;
    r17 = DYMsg(r1, @selector(password));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x2d875c;

label_0x2d86a8: ;
    r19 = DYMsg(r14, @selector(rangeOfString:), @"://");
    if (r19 == 9223372036854775807) goto label_0x2d875c;
    r20 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/?#");
    r21 = DYMsg(r14, @selector(length));
    r22 = DYMsg(r14, @selector(rangeOfCharacterFromSet:options:range:), r20, 0, (r19 + v1));
    if (r22 != 9223372036854775807) goto label_0x2d8710;
    r23 = DYMsg(r14, @selector(length));

label_0x2d8710: ;
    r24 = DYMsg(r14, @selector(rangeOfString:options:range:), @"@", 4, (r19 + v1));
    if (r24 == 9223372036854775807) goto label_0x2d875c;
    r25 = DYMsg(r14, @selector(stringByReplacingCharactersInRange:withString:), (r19 + v1), ((v1 - (r19 + v1)) + r24));
    r26 = DYMsg(arg0, @selector(isEqualToString:), r25);
    if (!r26) goto label_0x2d8770;
    goto label_0x2d87a4;

label_0x2d8770: ;
    r27 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, arg0, r27);
    if (!(r28 & 1)) goto label_0x2d879c;
    r29 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r25);
    goto label_0x2d87a4;
    return r25;

label_0x2d8550: ;
label_0x2d855c: ;
label_0x2d8564: ;
label_0x2d8660: ;
label_0x2d875c: ;
label_0x2d879c: ;
label_0x2d87a4: ;
label_0x2d87ac: ;
    return (DYVal)DYVal();
}

// [0x2d87c0..0x2d8980] // Refs: NSMutableArray
DYVal hook_or_fn_0x2d87c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(arg0, @selector(componentsSeparatedByString:), @"&");
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r3) goto label_0x2d8944;

label_0x2d8830: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d8840;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2d8840: ;
    r5 = DYMsg(v8[0], @selector(componentsSeparatedByString:), @"=");
    r6 = DYMsg(r5, @selector(firstObject));
    r7 = DYMsg(r6, @selector(stringByRemovingPercentEncoding));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @selector(UTF8String));
    r10 = hook_or_fn_0x2d8170(r9, @"=");
    if ((r10 & 1)) goto label_0x2d8924;
    r11 = DYMsg(@[@"is_login", @"islogin", @"current_user_id", @"current_uid"], @selector(containsObject:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if (!(r11 & 1)) goto label_0x2d88f0;

label_0x2d88c8: ;

label_0x2d88d4: ;
    r12 = DYMsg(v0, @selector(stringByAppendingString:), v2);
    r13 = DYMsg(r1, @selector(addObject:), r12);
    goto label_0x2d8924;

label_0x2d88f0: ;
    if (!arg1) goto label_0x2d891c;
    r14 = DYMsg(@[@"user_id", @"user_unique_id", @"uid"], @selector(containsObject:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if (r14) goto label_0x2d88c8;
    r15 = DYMsg(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @selector(isEqualToString:), @"sec_user_id");
    if (!r15) goto label_0x2d891c;
    goto label_0x2d88d4;

label_0x2d891c: ;
    r16 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r3) goto label_0x2d8834;
    r17 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r17) goto label_0x2d8830;
    r18 = DYMsg(r1, @selector(componentsJoinedByString:), @"&");
    if (stack_chk_guard != v8) goto label_0x2d897c;
    return r18;

label_0x2d897c: ;

label_0x2d8834: ;
label_0x2d8924: ;
label_0x2d8944: ;
    return (DYVal)DYVal();
}

// [0x2da848..0x2da894]
DYVal hook_or_fn_0x2da848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e840 != -1) goto label_0x2da87c;

label_0x2da864: ;
    return g_data_0x88e838;

label_0x2da87c: ;
    r1 = DYCallSDK(dispatch_once, 0x88e840, __global_block_0x2da894);
    goto label_0x2da864;
    return (DYVal)DYVal();
}

// [0x2da894..0x2da8c0] // GlobalBlock struct @ 0x746478 | Refs: DY778LiveIdentityScope
DYVal __global_block_invoke_0x2da894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DY778LiveIdentityScope"), @selector(new));
    g_data_0x88e838 = r1;
    return g_data_0x88e838;
}

// [0x2da8c0..0x2da938]
DYVal hook_or_fn_0x2da8c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v8;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x211e1c(&local_0x8, arg1, arg2, arg3);
    if (v8 != arg1) goto label_0x2da920;
    r3 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(isEqual:), r2);
    goto label_0x2da924;

label_0x2da920: ;
    return 0;

label_0x2da924: ;
    return (DYVal)DYVal();
}

// [0x2da938..0x2da990]
DYVal hook_or_fn_0x2da938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v9;
    double d0 = 0.0;
    if (!arg0) goto label_0x2da964;
    if ((*DYVal(arg0)) != arg1) goto label_0x2da964;
    if (v9 == 9218868437227405311) goto label_0x2da96c;

label_0x2da964: ;
    return 0;

label_0x2da96c: ;
    if (d0 >= v0[0x10]) goto label_0x2da980;
    goto label_0x2da968;

label_0x2da980: ;
    *(v0 + 0x8) = 4;
    goto label_0x2da968;

label_0x2da968: ;
    return (DYVal)DYVal();
}

// [0x2da990..0x2da9d0]
DYVal hook_or_fn_0x2da990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2da9d0(arg0, arg1, "", arg3);
    if (!r1) goto label_0x2da9c0;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, "", arg3);
    r3 = DYMsg(arg0, r2, "");
    return arg0;

label_0x2da9c0: ;
    return (DYVal)DYVal();
}

// [0x2da9d0..0x2daad8]
DYVal hook_or_fn_0x2da9d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1, w8, w9;
    if (!arg0) goto label_0x2daabc;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2daabc;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x2daa90;
    r4 = DYMsg(r3, @selector(numberOfArguments));
    r5 = DYCallSDK(strlen, arg2, r1, r1, arg3);
    if (r4 != (r5 + 2)) goto label_0x2daa90;
    r6 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r6)) == 0x76) goto label_0x2daa40;
    if ((*DYVal(r6))) goto label_0x2daa90;

label_0x2daa40: ;
    r7 = DYCallSDK(strlen, arg2);
    if (0 >= r7) goto label_0x2daa9c;
    r8 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if (arg2[0] != 0x42) goto label_0x2daa80;
    if ((*DYVal(r8)) == 0x42) goto label_0x2daa88;
    if ((*DYVal(r8)) != 0x63) goto label_0x2daa90;
    goto label_0x2daa88;

label_0x2daa80: ;
    if (w8 != w9) goto label_0x2daa90;

label_0x2daa88: ;
    goto label_0x2daa44;

label_0x2daa90: ;
    goto label_0x2daac0;

label_0x2daa9c: ;
    goto label_0x2daa94;
    goto label_0x2daaac;
    goto label_0x2daaac;

label_0x2daaac: ;
    if (w1 != 1) goto label_0x2daad4;
    r9 = DYCallSDK(objc_begin_catch);
    r10 = DYCallSDK(objc_end_catch, r9);

label_0x2daabc: ;
    return 0;

label_0x2daad4: ;
    r11 = __Unwind_Resume();

label_0x2daa44: ;
label_0x2daa94: ;
label_0x2daac0: ;
    return (DYVal)DYVal();
}

// [0x2daad8..0x2daca0] // Keys: DYInsSparkPreferencesChangedNotification | Refs: NSMutableSet, NSNotificationCenter
DYVal hook_or_fn_0x2daad8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8, w12, w8;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r2 = DYMsg(g_data_0x88e800, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2dabd4;

label_0x2dab2c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2dab3c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(owner));
    if (!r5) goto label_0x2dabc0;
    r6 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2dab8c;
    if (((*DYVal(v8))[0][0x10] - 1) >= 2) goto label_0x2dab94;
    goto label_0x2daba8;
    goto label_0x2dabbc;

label_0x2dab94: ;
    if (!((w8 == 4) & 1)) goto label_0x2dabc0;

label_0x2daba8: ;
    r8 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    r9 = DYMsg(r1, @selector(addObject:), r8);
    if ((0 + 1) < r3) goto label_0x2dab30;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x2dab2c;
    r11 = hook_or_fn_0x2da848(r2, &local_0x0, &local_0x48);
    r12 = DYCallSDK(objc_sync_enter, r11, &local_0x0, &local_0x48);
    r13 = DYMsg(g_data_0x88e7f0, @selector(isEqualToSet:), r1);
    r14 = DYMsg(r1, @selector(copy));
    g_data_0x88e7f0 = r14;
    r15 = DYCallSDK(objc_sync_exit, r11, r1, &local_0x48);
    r16 = DYMsg(r1, @selector(count));

label_0x2dac2c: ;
    if (w12) goto label_0x2dac2c;
    if (!(v8 & 1)) goto label_0x2dac78;
    r17 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r18 = DYMsg(r17, @selector(postNotificationName:object:userInfo:), @"DYInsSparkPreferencesChangedNotification", 0, @{@"key": @"liveTools.identityState"});
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2dac8c;
    return r1;

label_0x2dac8c: ;
    r19 = DYCallSDK(objc_sync_exit, r17);
    goto label_0x2dac9c;
    r20 = __Unwind_Resume(r19);

label_0x2dab30: ;
label_0x2dab3c: ;
label_0x2dab8c: ;
label_0x2dabbc: ;
label_0x2dabc0: ;
label_0x2dabd4: ;
label_0x2dac78: ;
label_0x2dac9c: ;
    return (DYVal)DYVal();
}

// [0x2daca0..0x2dacc4]
DYVal hook_or_fn_0x2daca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isCurrent));
    return r1;
}

// [0x2dacc4..0x2dad14]
DYVal hook_or_fn_0x2dacc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"liveTools.stealth", arg1, arg2, arg3);
    if (!r1) goto label_0x2dad0c;
    r2 = hook_or_fn_0x191bfc(@"liveTools.defaultIdentity", arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"guest");

label_0x2dad0c: ;
    return v0;
}

// [0x2dad14..0x2dad5c]
DYVal hook_or_fn_0x2dad14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2da848(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2dacc4(r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(guestForRoomID:defaultGuest:), arg0, r2);
    return r3;
}

// [0x2dad5c..0x2dae1c]
DYVal hook_or_fn_0x2dad5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal cond, stack_chk_guard, v0, v8, w8, w9;
    if (!arg0) goto label_0x2dae04;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2dae04;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x2dadf8;
    r4 = DYCallSDK(method_getReturnType, r1, &local_0x8, 64, arg3);
    r5 = DYCallSDK(strchr, arg2, &local_0x8, 64, arg3);
    if (!r5) goto label_0x2dae04;
    r6 = DYCallSDK(strlen, arg3, &local_0x8, 64, arg3);
    if (0 >= r6) goto label_0x2dae00;
    r7 = DYCallSDK(method_getArgumentType, r1, (0 + 2), &local_0x8, 64);
    if (arg3[0] != 0x42) goto label_0x2dade8;
    if ((r3 + 2) == 0x42) goto label_0x2dadf0;
    if ((r3 + 2) != 0x63) goto label_0x2dadf8;
    goto label_0x2dadf0;

label_0x2dade8: ;
    if (w8 != w9) goto label_0x2dadf8;

label_0x2dadf0: ;
    goto label_0x2dadac;

label_0x2dadf8: ;
    goto label_0x2dae04;

label_0x2dae00: ;

label_0x2dae04: ;
    if (stack_chk_guard != v8) goto label_0x2dae18;
    return v0;

label_0x2dae18: ;

label_0x2dadac: ;
    return (DYVal)DYVal();
}

// [0x2dae1c..0x2daf3c]
DYVal hook_or_fn_0x2dae1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x2daf20;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x2daf20;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bb97, arg1, 3);
    r3 = DYMsg(@[@"appInfo", @"imAppInfo", @"applicationInfo", @"imConfig", @"bizConfig", @"messageConfig", @"config"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x2daf20;

label_0x2dae84: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2dae94;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"appInfo", @"imAppInfo", @"applicationInfo", @"imConfig", @"bizConfig", @"messageConfig", @"config"]);
    r5 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    if (!r5) goto label_0x2daefc;
    r6 = DYMsg(r5, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, (*DYVal(v8))[0]);
    r8 = DYMsg(r7, @selector(containsString:), @"IESLiveIMAppInfo");
    if ((r8 & 1)) goto label_0x2daef0;
    r9 = DYMsg(r7, @selector(containsString:), @"IESLiveIMConfig");
    if ((r9 & 1)) goto label_0x2daef0;
    r10 = DYMsg(r7, @selector(containsString:), @"IESLiveIMMessageConfig");
    if (!r10) goto label_0x2daf04;
    r11 = DYCallSDK(objc_setAssociatedObject, r5, 0x88bb97, arg1, 3);
    goto label_0x2daf04;

label_0x2daefc: ;
    if ((0 + 1) < r3) goto label_0x2dae88;
    r12 = DYMsg(@[@"appInfo", @"imAppInfo", @"applicationInfo", @"imConfig", @"bizConfig", @"messageConfig", @"config"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x2dae84;
    if (stack_chk_guard != v8) goto label_0x2daf38;
    return arg0;

label_0x2daf38: ;

label_0x2dae88: ;
label_0x2dae94: ;
label_0x2daef0: ;
label_0x2daf04: ;
label_0x2daf20: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778IdentityState

@implementation DY778IdentityState

// [0x2d8980..0x2d89ec]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778IdentityState")), @selector(init));
    if (!r1) goto label_0x2d89e0;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(addObserver:selector:name:object:), r1, @selector(overlaysChanged:), @"DY778LiveOverlaysVisibilityDidChange", 0);

label_0x2d89e0: ;
    return r1;
}

// [0x2d89ec..0x2d8a9c]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = hook_or_fn_0x2da848(r1, self);
    r4 = DYMsg(self, @selector(identityToken));
    r5 = DYMsg(r3, @selector(clearToken:), r4);
    r6 = DYMsg(self, @selector(deadlineTimer));
    r7 = DYMsg(r6, @selector(invalidate));
    r8 = DYMsg(self, @selector(button));
    r9 = DYMsg(r8, @selector(removeFromSuperview));
    r10 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778IdentityState")), @selector(dealloc));
    return;
}

// [0x2d8a9c..0x2d8b04]
- (void)overlaysChanged:(id)overlaysChanged {
    DYVal r1, r2, r3;
    r1 = DYMsg(overlaysChanged, @selector(object));
    r2 = DYMsg(self, @selector(owner));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    if (r1 == r3) goto label_0x2d8af8;
    return;

label_0x2d8af8: ;
    DYMsg(self, @selector(refresh));
    return;
}

// [0x2d8b04..0x2d8b50]
- (BOOL)isCurrent {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(owner));
    r2 = DYMsg(self, @selector(roomID));
    r3 = hook_or_fn_0x302d00(r1, r2);
    return r3;
}

// [0x2d8b50..0x2d9124]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (self[0x10] != 4) goto label_0x2d8be8;
    r1 = DYMsg(self, @selector(owner));
    r2 = DYMsg(self, @selector(roomID));
    r3 = DYMsg(self, @selector(identityToken));
    r4 = DYMsg(self, @selector(roomID));
    r5 = hook_or_fn_0x2dad14(r4, v30);
    r6 = hook_or_fn_0x2dd6e8(r1, r2, r3, r5);

label_0x2d8be8: ;
    r7 = DYMsg(self, @selector(owner));
    r8 = DYMsg(r7, @selector(viewIfLoaded));
    r9 = hook_or_fn_0x190cc4(@"liveTools.identityButton");
    if (!r9) goto label_0x2d8c64;
    r10 = DYMsg(self, @selector(roomID));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2d8c60;
    r12 = DYMsg(r8, @selector(window));
    if (!r12) goto label_0x2d8c60;
    r13 = DYMsg(self, @selector(owner));
    r14 = DYMsg(r13, @selector(isBeingDismissed));
    if (!(r14 & 1)) goto label_0x2d8c88;

label_0x2d8c64: ;
    r15 = DYMsg(self, @selector(button));
    r16 = DYMsg(r15, @selector(removeFromSuperview));
    return;

label_0x2d8c88: ;
    r17 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r18 = DYMsg(r17, @selector(applicationState));
    if (r18) goto label_0x2d8c64;
    r19 = DYMsg(r15, @selector(button));
    if (r19) goto label_0x2d8d70;
    r20 = DYMsg(DYMsg(objc_getClass("DY778LiveFloatingButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r21 = DYMsg(r15, @selector(setButton:), r20);
    r22 = DYMsg(r15, @selector(button));
    r23 = DYMsg(r22, @selector(setPositionKey:), @"liveTools.identityPosition");
    r24 = DYMsg(r15, @selector(button));
    r25 = DYMsg(r24, @selector(setOverlayRole:), 0);
    r26 = DYMsg(r15, @selector(button));
    r27 = DYMsg(r26, @selector(setAccessibilityHint:), @"点按切换当前直播间身份，可拖动位置");
    r28 = DYMsg(r15, @selector(button));
    r29 = DYMsg(r28, @selector(addTarget:action:forControlEvents:), r15, @selector(switchIdentity), 64);

label_0x2d8d70: ;
    r30 = DYMsg(r15, @selector(roomID));
    r31 = hook_or_fn_0x2dad14(r30);
    r32 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), ((r31 != 0) ? DYVal(@"eye.slash" ) : DYVal(@"person.crop.circle")));
    r33 = DYMsg(r15, @selector(button));
    r34 = DYMsg(r33, @selector(symbol));
    r35 = DYMsg(r34, @selector(setImage:), r32);
    r36 = DYMsg(r15, @selector(button));
    r37 = DYMsg(r36, @selector(detail));
    r38 = DYMsg(r37, @selector(setText:), ((r31 != 0) ? DYVal(@"游客" ) : DYVal(@"账号")));
    if (!r31) goto label_0x2d8e6c;
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r40 = DYMsg(objc_getClass("UITraitCollection"), @selector(traitCollectionWithUserInterfaceStyle:), 2);
    r41 = DYMsg(r39, @selector(resolvedColorWithTraitCollection:), r40);
    goto label_0x2d8e88;

label_0x2d8e6c: ;
    r42 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x2d8e88: ;
    r43 = DYMsg(r15, @selector(button));
    r44 = DYMsg(r43, @selector(symbol));
    r45 = DYMsg(r44, @selector(setTintColor:), r42);
    if (!r31) goto label_0x2d8ed0;
    goto label_0x2d8ed8;

label_0x2d8ed0: ;
    r46 = DYMsg(r15, @selector(button));
    r47 = DYMsg(r46, @selector(setAccessibilityLabel:), @"当前账号身份，切换为游客");
    r48 = DYMsg(r15, @selector(button));
    r49 = DYMsg(r48, @selector(setBusy:), ((r15[0x10] - 1) < 2));
    r50 = DYMsg(r15, @selector(owner));
    if (!r50) goto label_0x2d8f8c;

label_0x2d8f3c: ;
    r51 = DYMsg(r50, @selector(presentedViewController));
    if (!r51) goto label_0x2d8f70;
    r52 = DYMsg(r50, @selector(presentedViewController));
    r53 = DYMsg(r52, @selector(isBeingDismissed));
    if (!r53) goto label_0x2d8f94;

label_0x2d8f70: ;
    r54 = DYMsg(r50, @selector(parentViewController));
    if (r54) goto label_0x2d8f3c;

label_0x2d8f8c: ;
    goto label_0x2d8f98;

label_0x2d8f94: ;

label_0x2d8f98: ;
    r55 = DYMsg(r15, @selector(isCurrent));
    if (((r54 != 0) ? DYVal(0 ) : DYVal(r55)) != 1) goto label_0x2d8fd0;
    r56 = DYMsg(r15, @selector(owner));
    r57 = hook_or_fn_0x2e3630(r56);
    goto label_0x2d8fd4;

label_0x2d8fd0: ;

label_0x2d8fd4: ;
    r58 = DYMsg(r15, @selector(button));
    r59 = DYMsg(r58, @selector(setHidden:), 1);
    if (!((r54 != 0) ? DYVal(0 ) : DYVal(r55))) goto label_0x2d8ff4;

label_0x2d8ff4: ;
    if (r15[0x10] != 4) goto label_0x2d90a8;
    r60 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"exclamationmark.circle");
    r61 = DYMsg(r15, @selector(button));
    r62 = DYMsg(r61, @selector(symbol));
    r63 = DYMsg(r62, @selector(setImage:), r60);
    r64 = DYMsg(r15, @selector(button));
    r65 = DYMsg(r64, @selector(detail));
    r66 = DYMsg(r65, @selector(setText:), @"暂停");
    r67 = DYMsg(r15, @selector(button));
    r68 = DYMsg(r67, @selector(setAccessibilityLabel:), @"直播连接已暂停");

label_0x2d90a8: ;
    r69 = DYMsg(r15, @selector(button));
    r70 = DYMsg(r69, @selector(superview));
    if (r70 == r8) goto label_0x2d90f0;
    r71 = DYMsg(r15, @selector(button));
    r72 = DYMsg(r8, @selector(addSubview:), r71);

label_0x2d90f0: ;
    r73 = DYMsg(r15, @selector(button));
    r74 = DYMsg(r73, @selector(fitInParent));
    r75 = DYMsg(r15, @selector(button));
    r76 = DYMsg(r8, @selector(bringSubviewToFront:), r75);
    goto label_0x2d8c78;

label_0x2d8c60: ;
label_0x2d8c78: ;
label_0x2d8ed8: ;
    return;
}

// [0x2d9124..0x2d93f4]
- (void)setConnectionsSuspended:(BOOL)connectionsSuspended {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x78, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(creator));
    if (!r1) goto label_0x2d9160;
    goto label_0x2d9188;

label_0x2d9160: ;
    r2 = DYMsg(self, @selector(owner));
    r3 = hook_or_fn_0x2f751c(r2, @"messageActionCreator");
    r4 = DYMsg(self, @selector(owner));
    r5 = hook_or_fn_0x2f751c(r4, @"enterProcess");
    r6 = hook_or_fn_0x2f751c(r5, @"roomGuarder");
    if (r3) goto label_0x2d91f0;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d91f0: ;
    if (r5) goto label_0x2d9214;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9214: ;
    if (r6) goto label_0x2d9240;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9240: ;
    r10 = hook_or_fn_0x2f751c(@"audiencePing");
    if (r10) goto label_0x2d9270;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9270: ;
    r12 = hook_or_fn_0x2f751c(r3, @"imClient");
    if (r12) goto label_0x2d92ac;
    r13 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d92ac: ;
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 5);
    if (r12) goto label_0x2d92d8;
    if (r10) goto label_0x2d92e4;
    if (r6) goto label_0x2d92f4;

label_0x2d92f4: ;
    if (r5) goto label_0x2d9300;

label_0x2d9300: ;
    if (r3) goto label_0x2d930c;

label_0x2d930c: ;
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (!r15) goto label_0x2d93bc;

label_0x2d933c: ;

label_0x2d9340: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2d9350;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x2d9350: ;
    r17 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r17) goto label_0x2d93a4;
    r18 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88be73, ((connectionsSuspended != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 769);
    r19 = DYMsg(self, @selector(identityToken));
    r20 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88be74, r19, 769);
    if ((0 + 1) < r15) goto label_0x2d9340;
    r21 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (r21) goto label_0x2d933c;
    if (!r5) goto label_0x2d93d4;
    r22 = DYCallSDK(objc_setAssociatedObject, r5, 0x88be75, 0, 769);
    if (stack_chk_guard != v8) goto label_0x2d93f0;
    return;

label_0x2d93f0: ;

label_0x2d9188: ;
label_0x2d92d8: ;
label_0x2d92e4: ;
label_0x2d93a4: ;
label_0x2d93bc: ;
label_0x2d93d4: ;
    return;
}

// [0x2d93f4..0x2d94e0]
- (void)stopConnections {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(creator));
    if (!r1) goto label_0x2d9428;
    goto label_0x2d9450;

label_0x2d9428: ;
    r2 = DYMsg(self, @selector(owner));
    r3 = hook_or_fn_0x2f751c(r2, @"messageActionCreator");
    r4 = hook_or_fn_0x2da990(r3, @"stop");
    r5 = DYMsg(self, @selector(owner));
    r6 = hook_or_fn_0x2f751c(r5, @"enterProcess");
    r7 = hook_or_fn_0x2f751c(r6, @"roomGuarder");
    r8 = hook_or_fn_0x2da990(r7, @"cancelPermissionTimer");
    r9 = hook_or_fn_0x2f751c(r7, @"audiencePing");
    r10 = hook_or_fn_0x2da990(r9, @"stopAudiencePing");
    return;

label_0x2d9450: ;
    return;
}

// [0x2d94e0..0x2d961c]
- (void)fail:(id)fail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(self, @selector(roomID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2d951c;
    r3 = DYMsg(self, @selector(failureHandled));
    if (!(r3 & 1)) goto label_0x2d952c;

label_0x2d9520: ;
    return;

label_0x2d952c: ;
    r4 = DYMsg(self, @selector(roomID));
    r5 = DYMsg(self, @selector(owner));
    r6 = hook_or_fn_0x2f7764(r5);
    r7 = DYMsg(r4, @selector(isEqualToString:), r6);
    if (!r7) goto label_0x2d9520;
    r8 = DYMsg(self, @selector(setFailureHandled:), 1);
    r9 = DYMsg(self, @selector(owner));
    r10 = hook_or_fn_0x2dd5e4(r9, 1);
    r11 = DYMsg(self, @selector(setConnectionsSuspended:), 1);
    *(self + 0x10) = 4;
    *(self + 0x8) = (self[0x8] + 1);
    r12 = DYMsg(self, @selector(deadlineTimer));
    r13 = DYMsg(r12, @selector(invalidate));
    r14 = DYMsg(self, @selector(setDeadlineTimer:), 0);
    r15 = DYMsg(self, @selector(stopConnections));
    r16 = DYMsg(self, @selector(refresh));
    r17 = hook_or_fn_0x2daad8(r16, 0);
    r18 = DYMsg(self, @selector(riskNotified));
    if ((r18 & 1)) goto label_0x2d9520;
    r19 = DYMsg(self, @selector(setRiskNotified:), 1);
    r20 = hook_or_fn_0x192894(@"liveIdentity", fail, 0, 0);
    r21 = DYMsg(DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(alloc)), @selector(init));
    r22 = DYMsg(r21, @selector(notificationOccurred:), 1);
    goto label_0x2d951c;

label_0x2d951c: ;
    return;
}

// [0x2d961c..0x2d9fc0]
- (void)switchIdentity {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, tmp48;
    DYVal local_0x108, local_0x48, local_0x88, local_0xb0, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v10, v29, v30, v4, v8, v9, w0, w8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x190cc4(@"liveTools.identityButton", v30);
    if (!(r1 & 1)) goto label_0x2d9664;
    if (self[0x10] != 4) goto label_0x2d9688;
    if (stack_chk_guard != self[0x10]) goto label_0x2d9f94;
    goto label_0x2d9700;
    if (stack_chk_guard != self[0x10]) goto label_0x2d9f94;
    DYMsg(self, @selector(refresh));
    return;

label_0x2d9688: ;
    if ((w8 - 1) > 1) goto label_0x2d96a8;
    if (stack_chk_guard != (w8 - 1)) goto label_0x2d9f94;
    goto label_0x2d9700;
    r2 = DYMsg(self, @selector(isCurrent));
    if (!(r2 & 1)) goto label_0x2d96f0;
    r3 = DYMsg(self, @selector(owner));
    r4 = DYMsg(r3, @selector(presentedViewController));
    if (!r4) goto label_0x2d9718;
    if (stack_chk_guard != (w8 - 1)) goto label_0x2d9f94;
    goto label_0x2d9700;
    if (stack_chk_guard != (w8 - 1)) goto label_0x2d9f94;

label_0x2d9700: ;
    hook_or_fn_0x192488(v30);
    return;

label_0x2d9718: ;
    r5 = hook_or_fn_0x2da848();
    r6 = DYMsg(self, @selector(roomID));
    r7 = DYMsg(self, @selector(identityToken));
    r8 = hook_or_fn_0x2dacc4(r7);
    r9 = DYMsg(r5, @selector(bindRoomID:token:defaultGuest:), r6, r7, r8);
    r10 = DYMsg(self, @selector(roomID));
    r11 = hook_or_fn_0x2dad14(r10, r6, r7);
    if (!(r11 & 1)) goto label_0x2d978c;
    goto label_0x2d979c;

label_0x2d978c: ;
    r12 = hook_or_fn_0x2d44e8();
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2d97b0;

label_0x2d97a8: ;
    r14 = hook_or_fn_0x192488();
    goto label_0x2d9f70;

label_0x2d97b0: ;
    if (!r11) goto label_0x2d97cc;
    r15 = hook_or_fn_0x191df0();
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x2d9f88;

label_0x2d97cc: ;
    r17 = DYMsg(self, @selector(owner));
    r18 = hook_or_fn_0x2f751c(r17, @"enterProcess");
    r19 = DYMsg(self, @selector(owner));
    r20 = hook_or_fn_0x2f751c(r19, @"messageActionCreator");
    r21 = DYMsg(self, @selector(owner));
    r22 = hook_or_fn_0x2f751c(r21, @"roomModel");
    r23 = hook_or_fn_0x2f751c(r20, @"imClient");
    r24 = DYCallSDK(objc_getAssociatedObject, r20, 0x88be76);
    if (r24) goto label_0x2d98d8;
    r25 = DYCallSDK(objc_getAssociatedObject, r23, 0x88be76);
    if (r25) goto label_0x2d98d8;
    r26 = hook_or_fn_0x2f751c(r23, @"imConfig");
    r27 = hook_or_fn_0x2f751c(r26, @"decoder");

label_0x2d98d8: ;
    r28 = hook_or_fn_0x2f751c(r20, @"messageConfig");
    if (!r28) goto label_0x2d9904;
    goto label_0x2d9920;

label_0x2d9904: ;
    r29 = hook_or_fn_0x2f751c(@"bizConfig");
    if (!DYCallSDK(NSClassFromString, @"IESLiveIMMessageClient")) goto label_0x2d996c;
    r30 = DYCallSDK(objc_opt_isKindOfClass, DYCallSDK(NSClassFromString, @"IESLiveIMMessageClient"), DYCallSDK(NSClassFromString, @"IESLiveIMMessageClient"));
    if (!(r30 & 1)) goto label_0x2d996c;
    r31 = hook_or_fn_0x2f751c(r30, @"receiver");
    goto label_0x2d9978;

label_0x2d996c: ;

label_0x2d9978: ;
    r32 = hook_or_fn_0x2f751c(@"attachingDIContext");
    if (!r32) goto label_0x2d99a4;
    goto label_0x2d99c0;

label_0x2d99a4: ;
    r33 = hook_or_fn_0x2f751c(r20, @"attachingDIContext");
    if (!0) goto label_0x2d9a90;
    r34 = DYCallSDK(NSSelectorFromString, @"initWithConfig:receiver:diContext:", @"attachingDIContext");
    r35 = hook_or_fn_0x2dad5c(DYCallSDK(NSClassFromString, @"IESLiveIMMessageClient"), r34, "@", "@@@");
    if (!(r35 & 1)) goto label_0x2d9af8;

label_0x2d99e4: ;
    r36 = hook_or_fn_0x2da9d0(r22, @"exitRoom:", "@");
    if (!r36) goto label_0x2d9b00;
    r37 = hook_or_fn_0x2da9d0(r18, @"enterRoomWithoutDispatch", "");
    if (!r37) goto label_0x2d9b00;
    r38 = hook_or_fn_0x2da9d0(r20, @"stop", "");
    if (!r38) goto label_0x2d9b00;
    r39 = hook_or_fn_0x2da9d0(r20, @"start", "");
    if (!r39) goto label_0x2d9b00;
    r40 = hook_or_fn_0x2da9d0(r20, @"startMessageDispatch", "");
    if (!r40) goto label_0x2d9b00;
    r41 = hook_or_fn_0x2da9d0(r20, @"setImClient:", "@");
    if (!r41) goto label_0x2d9b00;
    r42 = DYMsg(g_data_0x88e7f8, @selector(containsObject:), @"IESLiveRoomService.enterRoomWithRequestModel:finish:");
    goto label_0x2d9b00;

label_0x2d9a90: ;
    r43 = hook_or_fn_0x2da9d0(r20, @"setUseUnifiedClient:", "B");
    if (!r43) goto label_0x2d9af0;
    r44 = DYCallSDK(NSSelectorFromString, @"initWithConfig:netConfig:decoder:", @"setUseUnifiedClient:", "B");
    r45 = hook_or_fn_0x2dad5c(DYCallSDK(NSClassFromString, @"IESLiveIMBaseClient"), r44, "@", "@@@");
    if (!r45) goto label_0x2d9af0;
    r46 = DYCallSDK(NSSelectorFromString, @"setDataReceiver:", r44, "@", "@@@");
    r47 = hook_or_fn_0x2dad5c(DYCallSDK(NSClassFromString, @"IESLiveIMBaseClient"), r46, "v", "@");
    if (r47) goto label_0x2d99e4;

label_0x2d9af0: ;
    goto label_0x2d9b00;

label_0x2d9af8: ;

label_0x2d9b00: ;
    tmp48 = ((r20 == 0) ? 0 : ((v9 == 0) ? 0 : ((((stack_chk_guard != (w8 - 1)) ? v10 : r27) == 0) ? 0 : w0)));
    r49 = hook_or_fn_0x19213c(@"LiveIdentity.currentRoomSwitch", tmp48);
    if (tmp48 != 1) goto label_0x2d9f44;
    r50 = hook_or_fn_0x2f7764(r22, tmp48);
    r51 = DYMsg(self, @selector(roomID));
    r52 = DYMsg(r50, @selector(isEqualToString:), r51);
    if (!(r52 & 1)) goto label_0x2d9f44;
    r53 = DYMsg(self, @selector(setCreator:), r20);
    r54 = DYMsg(self, @selector(setService:), r22);
    r55 = DYMsg(self, @selector(setDecoder:), r27);
    r56 = DYMsg(self, @selector(setConfig:), r29);
    r57 = DYMsg(self, @selector(setReceiver:), r20);
    r58 = DYMsg(self, @selector(setPreviousClient:), r52);
    r59 = DYMsg(self, @selector(setDiContext:), r33);
    r60 = DYMsg(self, @selector(setUsesMessageClient:), 0);
    if (r20) goto label_0x2d9c10;
    r61 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9c10: ;
    if (r52) goto label_0x2d9c30;
    r62 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9c30: ;
    if (r18) goto label_0x2d9c54;
    r63 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9c54: ;
    if (r18) goto label_0x2d9c78;
    r64 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2d9c78: ;
    r65 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x108, 6);
    if (!(r18 == 0)) goto label_0x2d9cb0;

label_0x2d9cb0: ;
    if (v8) goto label_0x2d9cbc;

label_0x2d9cbc: ;
    if (v8) goto label_0x2d9cc8;

label_0x2d9cc8: ;
    if (r20) goto label_0x2d9cd4;
    r66 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf8), 16);
    if (!r66) goto label_0x2d9d58;

label_0x2d9ce8: ;

label_0x2d9cec: ;
    if ((*DYVal(v8)) == (*DYVal(r20))) goto label_0x2d9cfc;
    r67 = DYCallSDK(objc_enumerationMutation, r65);

label_0x2d9cfc: ;
    r68 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[0] == r68) & 1)) goto label_0x2d9d40;
    r69 = DYMsg(self, @selector(roomID));
    r70 = hook_or_fn_0x2dae1c(v8[0], r69);
    if ((0 + 1) < r66) goto label_0x2d9cec;
    r71 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf8), 16);
    if (r71) goto label_0x2d9ce8;
    r72 = hook_or_fn_0x191df0(r65, r69, &local_0xc0, (v29 - 0xf8));
    r73 = hook_or_fn_0x211e1c(&local_0xb8, r69, &local_0xc0, (v29 - 0xf8));
    r74 = DYMsg(self, @selector(setAccountID:), r73);
    r75 = DYMsg(self, @selector(setAccountGeneration:), r73);
    r76 = DYMsg(self, @selector(setTargetGuest:), r73);
    r77 = DYMsg(self, @selector(setEntryCaptured:), 0);
    r78 = DYMsg(self, @selector(setFailureHandled:), 0);
    r79 = DYMsg(self, @selector(setRiskNotified:), 0);
    r80 = DYCallSDK(CACurrentMediaTime, r79, r69, 0, (v29 - 0xf8));
    if (v8 > 9218868437227405311) goto label_0x2d9f50;
    if (self[0x10] > 4) goto label_0x2d9de4;
    if (self[0x10] != 4) goto label_0x2d9f50;

label_0x2d9de4: ;
    *(self + 0x10) = 1;
    *(self + 0x18) = (d0 + 12);
    *(self + 0x8) = (self[0x8] + 1);
    if (self[0x10] >= 4) goto label_0x2d9f50;
    r81 = DYMsg(self, @selector(owner));
    r82 = hook_or_fn_0x2dd5e4(r81);
    r83 = DYMsg(self, @selector(setConnectionsSuspended:), 1);
    r84 = DYMsg(self, @selector(stopConnections));
    r85 = hook_or_fn_0x2daad8(r84, 1);
    r86 = DYMsg(self, @selector(refresh));
    r87 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r88 = DYMsg(r87, @selector(impactOccurred));
    r89 = hook_or_fn_0x192894(@"liveIdentity", @"正在结束旧连接并切换身份…", 1, 0);
    *&local_0xb0 = /* weak */ self;
    r90 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x88, v4);
    r91 = DYMsg(self, @selector(setDeadlineTimer:), r90);
    r92 = DYCallSDK(NSSelectorFromString, @"exitRoom:", &local_0xb0, r90, &local_0x88);
    r93 = DYMsg(&local_0x48, @selector(copy));
    r94 = DYMsg(r93, r92, r93);
    goto label_0x2d9f50;

label_0x2d9f44: ;
    r95 = hook_or_fn_0x192488(@"当前直播连接尚未就绪，请稍后重试");
    if (stack_chk_guard != v8) goto label_0x2d9f94;
    return;

label_0x2d9f88: ;
    goto label_0x2d97a8;

label_0x2d9f94: ;
    goto label_0x2d9fa8;
    goto label_0x2d9fac;

label_0x2d9fa8: ;
    goto label_0x2d9fbc;
    r96 = __Unwind_Resume(&local_0xb0);

label_0x2d9664: ;
label_0x2d96a8: ;
label_0x2d96f0: ;
label_0x2d979c: ;
label_0x2d9920: ;
label_0x2d99c0: ;
label_0x2d9cd4: ;
label_0x2d9d40: ;
label_0x2d9d58: ;
label_0x2d9f50: ;
label_0x2d9f70: ;
label_0x2d9fac: ;
label_0x2d9fbc: ;
    return;
}

// [0x2d9fc0..0x2da514]
- (void)receivedEntry:(id)receivedEntry error:(id)error ticket:(NSUInteger)ticket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x20, local_0x48, local_0x68;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    if (stack_chk_guard != ticket) goto label_0x2da4cc;
    if (self[0x10] != 2) goto label_0x2da4cc;
    r1 = DYMsg(self, @selector(isCurrent));
    if (!r1) goto label_0x2da074;
    r2 = DYMsg(self, @selector(accountID));
    r3 = DYMsg(self, @selector(accountGeneration));
    r4 = hook_or_fn_0x2da8c0(r2, r3, receivedEntry, error);
    if (!(r4 & 1)) goto label_0x2da074;
    r5 = hook_or_fn_0x2f7764(receivedEntry, r3, receivedEntry, error);
    if (!receivedEntry) goto label_0x2da08c;
    if (error) goto label_0x2da08c;
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2da088;
    r7 = DYMsg(self, @selector(roomID));
    r8 = DYMsg(r5, @selector(isEqualToString:), r7);
    goto label_0x2da08c;

label_0x2da074: ;
    r9 = DYMsg(self, @selector(fail:), @"房间或账号已变化，本次切换已停止");
    goto label_0x2da4cc;

label_0x2da088: ;

label_0x2da08c: ;
    r10 = DYCallSDK(CACurrentMediaTime);
    r11 = hook_or_fn_0x2da938(self, ticket, 2);
    if (!r11) goto label_0x2da1fc;
    *(self + 0x10) = ((1 != 0) ? 3 : (3 + 1));
    if (!(1 & 1)) goto label_0x2da1fc;
    r12 = DYMsg(self, @selector(setConnectionsSuspended:), 0);
    r13 = DYMsg(self, @selector(creator));
    r14 = hook_or_fn_0x2da990(r13, @"start", 0);
    r15 = hook_or_fn_0x2da990(r13, @"startMessageDispatch", 0);
    r16 = hook_or_fn_0x2da990(r13, @"startMessageDispatchSync", 0);
    r17 = DYMsg(self, @selector(owner));
    r18 = hook_or_fn_0x2f751c(r17, @"enterProcess", 0);
    r19 = hook_or_fn_0x2f751c(r18, @"roomGuarder", 0);
    r20 = hook_or_fn_0x2f751c(r19, @"audiencePing", 0);
    r21 = hook_or_fn_0x2da9d0(r20, @"startAudiencePingImmediately:", "B");
    if (!r21) goto label_0x2da18c;
    r22 = DYCallSDK(NSSelectorFromString, @"startAudiencePingImmediately:", @"startAudiencePingImmediately:", "B");
    r23 = DYMsg(r20, r22, 0);

label_0x2da18c: ;
    r24 = DYMsg(self, @selector(deadlineTimer));
    r25 = DYMsg(r24, @selector(invalidate));
    r26 = DYMsg(self, @selector(setDeadlineTimer:), 0);
    r27 = DYMsg(self, @selector(owner));
    r28 = DYMsg(self, @selector(targetGuest));
    r29 = DYCallSDK(objc_getAssociatedObject, r27, 0x88be88, 0);
    if (!r28) goto label_0x2da230;
    r30 = DYMsg(r29, @selector(roomID));
    goto label_0x2da234;

label_0x2da1fc: ;
    r31 = DYMsg(self, @selector(targetGuest));
    if (!r31) goto label_0x2da224;
    r32 = hook_or_fn_0x2f5498(error);
    r33 = DYMsg(self, @selector(fail:), ((r32 != 0) ? DYVal(@"游客连接需要验证，自动请求已暂停。请更新游客会话后重新进入" ) : DYVal(@"新身份进房未成功，请退出直播间后重试")));
    goto label_0x2da4c8;

label_0x2da230: ;
    r34 = DYMsg(r29, @selector(setGuestNoticeRoomID:), 0);
    if (!r28) goto label_0x2da244;
    r35 = DYMsg(self, @selector(owner));
    r36 = DYMsg(self, @selector(roomID));
    r37 = DYMsg(self, @selector(identityToken));
    r38 = DYMsg(self, @selector(targetGuest));
    r39 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r35) goto label_0x2da398;
    if (!r39) goto label_0x2da398;
    r40 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x2da398;
    if (!r40) goto label_0x2da398;
    r41 = hook_or_fn_0x2dd5e4(r35, 0);
    r42 = DYCallSDK(objc_setAssociatedObject, r35, 0x88be7c, 0, 1);
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r38);
    r44 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r45 = DYMsg(r44, @selector(timeIntervalSince1970));
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 10));
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x48, 4);
    r48 = DYCallSDK(objc_setAssociatedObject, r35, 0x88be7b, r47, 1);
    r49 = hook_or_fn_0x2dd6e8(r35, r36, r37, r38);
    r50 = DYMsg(self, @selector(refresh));
    r51 = hook_or_fn_0x2daad8(r50, r36, r37, r38);
    r52 = hook_or_fn_0x1928e4(@"liveGuestEntry", r36, r37, r38);
    *&local_0x68 = /* weak */ self;
    r53 = DYMsg(self, @selector(targetGuest));
    r54 = DYMsg(self, @selector(owner));
    r55 = DYMsg(r54, @selector(viewIfLoaded));
    r56 = DYMsg(r55, @selector(window));
    r57 = hook_or_fn_0x1928a4(@"liveIdentity", ((r53 != 0) ? DYVal(@"已切换为游客身份 · 部分互动暂不可用" ) : DYVal(@"已切换为账号身份进入直播间")), r56, &local_0x20);
    r58 = DYMsg(DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(alloc)), @selector(init));
    r59 = DYMsg(r58, @selector(notificationOccurred:), 0);
    r60 = DYMsg(self, @selector(setCreator:), 0);
    r61 = DYMsg(self, @selector(setService:), 0);
    r62 = DYMsg(self, @selector(setDecoder:), 0);
    r63 = DYMsg(self, @selector(setConfig:), 0);
    r64 = DYMsg(self, @selector(setReceiver:), 0);
    r65 = DYMsg(self, @selector(setPreviousClient:), 0);
    r66 = DYMsg(self, @selector(setDiContext:), 0);
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x2da4e4;
    return;

label_0x2da4e4: ;
    goto label_0x2da504;
    goto label_0x2da504;
    goto label_0x2da510;
    r67 = __Unwind_Resume(&local_0x68);

label_0x2da224: ;
label_0x2da234: ;
label_0x2da244: ;
label_0x2da398: ;
label_0x2da4c8: ;
label_0x2da4cc: ;
label_0x2da504: ;
label_0x2da510: ;
    return;
}

// [0x2da514..0x2da638]
- (void)invalidate {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(self, @selector(owner));
    r2 = hook_or_fn_0x2dd5e4(r1);
    if (self[0x10] == 4) goto label_0x2da570;
    r3 = DYMsg(self, @selector(setConnectionsSuspended:), 1);
    r4 = DYMsg(self, @selector(stopConnections));

label_0x2da570: ;
    r5 = hook_or_fn_0x2da848();
    r6 = DYMsg(self, @selector(identityToken));
    r7 = DYMsg(r5, @selector(clearToken:), r6);
    *(self + 0x8) = (self[0x8] + 1);
    *(self + 0x10) = 5;
    *(self + 0x18) = 0;
    r8 = DYMsg(self, @selector(deadlineTimer));
    r9 = DYMsg(r8, @selector(invalidate));
    r10 = DYMsg(self, @selector(setDeadlineTimer:), 0);
    r11 = DYMsg(self, @selector(button));
    r12 = DYMsg(r11, @selector(removeFromSuperview));
    r13 = DYMsg(self, @selector(setRoomID:), 0);
    r14 = DYMsg(self, @selector(setCreator:), 0);
    r15 = DYMsg(self, @selector(setService:), 0);
    r16 = DYMsg(self, @selector(setDecoder:), 0);
    r17 = DYMsg(self, @selector(setConfig:), 0);
    r18 = DYMsg(self, @selector(setReceiver:), 0);
    r19 = DYMsg(self, @selector(setPreviousClient:), 0);
    DYMsg(self, @selector(setDiContext:), 0);
    return;
}

// [0x2da638..0x2da64c]
- (id)owner {
    return self->_owner;
}

// [0x2da64c..0x2da650]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x2da650..0x2da654]
- (id)roomID {
    return self->_roomID;
}

// [0x2da654..0x2da658]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2da658..0x2da65c]
- (id)identityToken {
    return self->_identityToken;
}

// [0x2da65c..0x2da678]
- (void)setIdentityToken:(id)identityToken {
    self->_identityToken = identityToken;
    return;
}

// [0x2da678..0x2da67c]
- (id)button {
    return self->_button;
}

// [0x2da67c..0x2da698]
- (void)setButton:(id)button {
    self->_button = button;
    return;
}

// [0x2da698..0x2da69c]
- (id)deadlineTimer {
    return self->_deadlineTimer;
}

// [0x2da69c..0x2da6b8]
- (void)setDeadlineTimer:(id)deadlineTimer {
    self->_deadlineTimer = deadlineTimer;
    return;
}

// [0x2da6b8..0x2da6bc]
- (id)creator {
    return self->_creator;
}

// [0x2da6bc..0x2da6d8]
- (void)setCreator:(id)creator {
    self->_creator = creator;
    return;
}

// [0x2da6d8..0x2da6dc]
- (id)service {
    return self->_service;
}

// [0x2da6dc..0x2da6f8]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x2da6f8..0x2da6fc]
- (id)decoder {
    return self->_decoder;
}

// [0x2da6fc..0x2da718]
- (void)setDecoder:(id)decoder {
    self->_decoder = decoder;
    return;
}

// [0x2da718..0x2da71c]
- (id)config {
    return self->_config;
}

// [0x2da71c..0x2da738]
- (void)setConfig:(id)config {
    self->_config = config;
    return;
}

// [0x2da738..0x2da73c]
- (id)receiver {
    return self->_receiver;
}

// [0x2da73c..0x2da758]
- (void)setReceiver:(id)receiver {
    self->_receiver = receiver;
    return;
}

// [0x2da758..0x2da75c]
- (id)previousClient {
    return self->_previousClient;
}

// [0x2da75c..0x2da778]
- (void)setPreviousClient:(id)previousClient {
    self->_previousClient = previousClient;
    return;
}

// [0x2da778..0x2da77c]
- (id)diContext {
    return self->_diContext;
}

// [0x2da77c..0x2da798]
- (void)setDiContext:(id)diContext {
    self->_diContext = diContext;
    return;
}

// [0x2da798..0x2da7a0]
- (BOOL)usesMessageClient {
    return self->_usesMessageClient;
}

// [0x2da7a0..0x2da7a8]
- (void)setUsesMessageClient:(BOOL)usesMessageClient {
    self->_usesMessageClient = usesMessageClient;
    return;
}

// [0x2da7a8..0x2da7ac]
- (id)accountID {
    return self->_accountID;
}

// [0x2da7ac..0x2da7b0]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x2da7b0..0x2da7b4]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x2da7b4..0x2da7b8]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x2da7b8..0x2da7c0]
- (BOOL)targetGuest {
    return self->_targetGuest;
}

// [0x2da7c0..0x2da7c8]
- (void)setTargetGuest:(BOOL)targetGuest {
    self->_targetGuest = targetGuest;
    return;
}

// [0x2da7c8..0x2da7d0]
- (BOOL)entryCaptured {
    return self->_entryCaptured;
}

// [0x2da7d0..0x2da7d8]
- (void)setEntryCaptured:(BOOL)entryCaptured {
    self->_entryCaptured = entryCaptured;
    return;
}

// [0x2da7d8..0x2da7e0]
- (BOOL)riskNotified {
    return self->_riskNotified;
}

// [0x2da7e0..0x2da7e8]
- (void)setRiskNotified:(BOOL)riskNotified {
    self->_riskNotified = riskNotified;
    return;
}

// [0x2da7e8..0x2da7f0]
- (BOOL)failureHandled {
    return self->_failureHandled;
}

// [0x2da7f0..0x2da7f8]
- (void)setFailureHandled:(BOOL)failureHandled {
    self->_failureHandled = failureHandled;
    return;
}


@end
