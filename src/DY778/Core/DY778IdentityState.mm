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
    r1 = DY_SDK_CALL(strncmp, arg0, "/webcast/", 9, arg3);
    r2 = DY_SDK_CALL(strlen, (arg0 + ((r1 == 0) ? 8 : 0)), "/webcast/", 9, arg3);

label_0x2d8000: ;
    if (0 == 4) goto label_0x2d8038;
    r3 = DY_SDK_CALL(strcmp, (arg0 + ((r1 == 0) ? 8 : 0)), 0x7465d8[0]);
    if (!r3) goto label_0x2d8038;
    r4 = DY_SDK_CALL(strlen, 0x7465d8[0], 0x7465d8[0]);
    if ((r2 + 1) != r4) goto label_0x2d8030;
    r5 = DY_SDK_CALL(strncmp, (arg0 + ((r1 == 0) ? 8 : 0)), 0x7465d8[0], r2);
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
    r1 = [NSMutableDictionary dictionary];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x2d8138;
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x2d8130;

label_0x2d80ac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2d80bc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x2d811c;
    r8 = [(*v8)[0] lowercaseString];
    r9 = [(id)r8 UTF8String];
    r10 = hook_or_fn_0x2d8170(r9, r6);
    if ((r10 & 1)) goto label_0x2d8118;
    r11 = [(*v8)[0] caseInsensitiveCompare:@"Content-Length"];
    if (!r11) goto label_0x2d811c;
    r12 = [(id)arg0 objectForKey:(*v8)[0]];
    r13 = [(id)r1 setObject:r12 forKey:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x2d80b0;
    r14 = [(id)arg0 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r14) goto label_0x2d80ac;

label_0x2d8138: ;
    r15 = [(id)r1 setObject:((arg1 == 0) ? @"" : arg1) forKey:@"Cookie"];
    if ((*stack_chk_guard) != @"") goto label_0x2d816c;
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
    r1 = DY_SDK_CALL(strcmp, arg0, 0x7460d8[0]);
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d82f0;
    r3 = [(id)arg0 mutableCopy];
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x2d82e8;

label_0x2d8218: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2d8228;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x2d8228: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x2d8298;
    r8 = [v8[0] lowercaseString];
    r9 = [(id)r8 UTF8String];
    r10 = hook_or_fn_0x2d8170(r9, r6);
    if (!r10) goto label_0x2d826c;
    r11 = [(id)r3 removeObjectForKey:v8[0]];
    goto label_0x2d8294;

label_0x2d826c: ;
    r12 = [(id)r8 isEqualToString:@"is_login"];
    if ((r12 & 1)) goto label_0x2d828c;
    r13 = [(id)r8 isEqualToString:@"islogin"];
    if (!r13) goto label_0x2d82a4;
    r14 = [(id)r3 setObject:@(9007199261256542) forKey:v8[0]];
    if ((0 + 1) < r4) goto label_0x2d821c;
    goto label_0x2d82dc;

label_0x2d82a4: ;
    r15 = [(id)r8 isEqualToString:@"current_user_id"];
    if ((r15 & 1)) goto label_0x2d82cc;
    r16 = [(id)r8 isEqualToString:@"current_uid"];
    if (!r16) goto label_0x2d8294;

label_0x2d82cc: ;
    goto label_0x2d8290;
    r17 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r17) goto label_0x2d8218;
    goto label_0x2d82f8;
    if ((*stack_chk_guard) != v8) goto label_0x2d8310;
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
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x2d8414;
    r5 = [(id)r1 mutableCopy];
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r6) goto label_0x2d8408;

label_0x2d838c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2d839c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2d839c: ;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x2d83f4;
    r10 = [v8[0] lowercaseString];
    r11 = [@[@"user_id", @"user_unique_id", @"uid"] containsObject:r10];
    if ((r11 & 1)) goto label_0x2d83e8;
    r12 = [(id)r10 isEqualToString:@"sec_user_id"];
    if (!r12) goto label_0x2d83f0;

label_0x2d83e8: ;
    r13 = [(id)r5 setObject:v2 forKey:v8[0]];
    if ((0 + 1) < r6) goto label_0x2d8390;
    r14 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r14) goto label_0x2d838c;
    goto label_0x2d841c;
    if ((*stack_chk_guard) != v8) goto label_0x2d8438;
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
    r2 = [(id)r1 path];
    r3 = [(id)r2 lowercaseString];
    r4 = [(id)r3 hasPrefix:@"/webcast/im/"];
    if (!(r4 & 1)) goto label_0x2d8498;

label_0x2d8490: ;
    goto label_0x2d84e4;
    r5 = [(id)r3 UTF8String];
    if (!r5) goto label_0x2d84e4;
    r6 = DY_SDK_CALL(strncmp, r5, "/webcast/ranklist/", 18);
    if (!r6) goto label_0x2d8490;
    r7 = DY_SDK_CALL(strncmp, r5, "/ranklist/", 10);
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
    r2 = [NSURL class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2d855c;
    r4 = [(id)arg0 absoluteString];
    goto label_0x2d8564;
    goto label_0x2d87ac;
    r5 = hook_or_fn_0x2d843c(arg0, r2, arg2, arg3);
    r6 = [(id)arg0 rangeOfString:@"#"];
    if (r6 != 9223372036854775807) goto label_0x2d859c;
    r7 = [(id)arg0 length];

label_0x2d859c: ;
    r8 = [(id)arg0 rangeOfString:@"?" options:0 range:0];
    if (r8 == 9223372036854775807) goto label_0x2d8668;
    r9 = [(id)arg0 substringWithRange:(r8 + 1)];
    r10 = hook_or_fn_0x2d87c0(r9, r5, (r8 + 1), (r7 + v8));
    r11 = [(id)r9 isEqualToString:r10];
    if ((r11 & 1)) goto label_0x2d8660;
    r12 = [(id)arg0 substringToIndex:r8];
    r13 = [(id)arg0 substringFromIndex:r7];
    r14 = [NSString stringWithFormat:@"%@?%@%@"];

label_0x2d8668: ;
    r15 = [(id)r1 user];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x2d8688;
    goto label_0x2d86a8;

label_0x2d8688: ;
    r17 = [(id)r1 password];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x2d875c;

label_0x2d86a8: ;
    r19 = [(id)r14 rangeOfString:@"://"];
    if (r19 == 9223372036854775807) goto label_0x2d875c;
    r20 = [NSCharacterSet characterSetWithCharactersInString:@"/?#"];
    r21 = [(id)r14 length];
    r22 = [(id)r14 rangeOfCharacterFromSet:r20 options:0 range:(r19 + v1)];
    if (r22 != 9223372036854775807) goto label_0x2d8710;
    r23 = [(id)r14 length];

label_0x2d8710: ;
    r24 = [(id)r14 rangeOfString:@"@" options:4 range:(r19 + v1)];
    if (r24 == 9223372036854775807) goto label_0x2d875c;
    r25 = [(id)r14 stringByReplacingCharactersInRange:(r19 + v1) withString:((v1 - (r19 + v1)) + r24)];
    r26 = [(id)arg0 isEqualToString:r25];
    if (!r26) goto label_0x2d8770;
    goto label_0x2d87a4;

label_0x2d8770: ;
    r27 = [NSURL class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r27);
    if (!(r28 & 1)) goto label_0x2d879c;
    r29 = [NSURL URLWithString:r25];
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
    r1 = [NSMutableArray array];
    r2 = [(id)arg0 componentsSeparatedByString:@"&"];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r3) goto label_0x2d8944;

label_0x2d8830: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2d8840;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2d8840: ;
    r5 = [v8[0] componentsSeparatedByString:@"="];
    r6 = [(id)r5 firstObject];
    r7 = [(id)r6 stringByRemovingPercentEncoding];
    r8 = [(id)r7 lowercaseString];
    r9 = [((r8 == 0) ? @"" : r8) UTF8String];
    r10 = hook_or_fn_0x2d8170(r9, @"=");
    if ((r10 & 1)) goto label_0x2d8924;
    r11 = [@[@"is_login", @"islogin", @"current_user_id", @"current_uid"] containsObject:((r8 == 0) ? @"" : r8)];
    if (!(r11 & 1)) goto label_0x2d88f0;

label_0x2d88c8: ;

label_0x2d88d4: ;
    r12 = [(id)v0 stringByAppendingString:v2];
    r13 = [(id)r1 addObject:r12];
    goto label_0x2d8924;

label_0x2d88f0: ;
    if (!arg1) goto label_0x2d891c;
    r14 = [@[@"user_id", @"user_unique_id", @"uid"] containsObject:((r8 == 0) ? @"" : r8)];
    if (r14) goto label_0x2d88c8;
    r15 = [((r8 == 0) ? @"" : r8) isEqualToString:@"sec_user_id"];
    if (!r15) goto label_0x2d891c;
    goto label_0x2d88d4;

label_0x2d891c: ;
    r16 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r3) goto label_0x2d8834;
    r17 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r17) goto label_0x2d8830;
    r18 = [(id)r1 componentsJoinedByString:@"&"];
    if ((*stack_chk_guard) != v8) goto label_0x2d897c;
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88e840, __global_block_0x2da894);
    goto label_0x2da864;
    return (DYVal)DYVal();
}

// [0x2da894..0x2da8c0] // GlobalBlock struct @ 0x746478 | Refs: DY778LiveIdentityScope
DYVal __global_block_invoke_0x2da894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DY778LiveIdentityScope new];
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
    r3 = [((arg0 == 0) ? @"" : arg0) isEqual:r2];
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
    if ((*arg0) != arg1) goto label_0x2da964;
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
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, "", arg3);
    r3 = objc_msgSend(arg0, r2, "");
    return arg0;

label_0x2da9c0: ;
    return (DYVal)DYVal();
}

// [0x2da9d0..0x2daad8]
DYVal hook_or_fn_0x2da9d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal w1, w8, w9;
    if (!arg0) goto label_0x2daabc;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2daabc;
    r3 = [(id)arg0 methodSignatureForSelector:r1];
    if (!r3) goto label_0x2daa90;
    r4 = [(id)r3 numberOfArguments];
    r5 = DY_SDK_CALL(strlen, arg2, r1, r1, arg3);
    if (r4 != (r5 + 2)) goto label_0x2daa90;
    r6 = [(id)r3 methodReturnType];
    if ((*r6) == 0x76) goto label_0x2daa40;
    if ((*r6)) goto label_0x2daa90;

label_0x2daa40: ;
    r7 = DY_SDK_CALL(strlen, arg2);
    if (0 >= r7) goto label_0x2daa9c;
    r8 = [(id)r3 getArgumentTypeAtIndex:(0 + 2)];
    if (arg2[0] != 0x42) goto label_0x2daa80;
    if ((*r8) == 0x42) goto label_0x2daa88;
    if ((*r8) != 0x63) goto label_0x2daa90;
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
    r9 = DY_SDK_CALL(objc_begin_catch);
    r10 = DY_SDK_CALL(objc_end_catch, r9);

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
    r1 = [NSMutableSet set];
    r2 = [(id)g_data_0x88e800 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2dabd4;

label_0x2dab2c: ;
    if ((*v8) == g_data_0x88e000) goto label_0x2dab3c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] owner];
    if (!r5) goto label_0x2dabc0;
    r6 = [(*v8)[0] roomID];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x2dab8c;
    if (((*v8)[0][0x10] - 1) >= 2) goto label_0x2dab94;
    goto label_0x2daba8;
    goto label_0x2dabbc;

label_0x2dab94: ;
    if (!((w8 == 4) & 1)) goto label_0x2dabc0;

label_0x2daba8: ;
    r8 = [(*v8)[0] roomID];
    r9 = [(id)r1 addObject:r8];
    if ((0 + 1) < r3) goto label_0x2dab30;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x2dab2c;
    r11 = hook_or_fn_0x2da848(r2, &local_0x0, &local_0x48);
    r12 = DY_SDK_CALL(objc_sync_enter, r11, &local_0x0, &local_0x48);
    r13 = [(id)g_data_0x88e7f0 isEqualToSet:r1];
    r14 = [(id)r1 copy];
    g_data_0x88e7f0 = r14;
    r15 = DY_SDK_CALL(objc_sync_exit, r11, r1, &local_0x48);
    r16 = [(id)r1 count];

label_0x2dac2c: ;
    if (w12) goto label_0x2dac2c;
    if (!(v8 & 1)) goto label_0x2dac78;
    r17 = NSNotificationCenter.defaultCenter;
    r18 = [(id)r17 postNotificationName:@"DYInsSparkPreferencesChangedNotification" object:0 userInfo:@{@"key": @"liveTools.identityState"}];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2dac8c;
    return r1;

label_0x2dac8c: ;
    r19 = DY_SDK_CALL(objc_sync_exit, r17);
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
    r1 = [(id)*(arg0 + 0x20) isCurrent];
    return r1;
}

// [0x2dacc4..0x2dad14]
DYVal hook_or_fn_0x2dacc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"liveTools.stealth", arg1, arg2, arg3);
    if (!r1) goto label_0x2dad0c;
    r2 = hook_or_fn_0x191bfc(@"liveTools.defaultIdentity", arg1, arg2, arg3);
    r3 = [(id)r2 isEqualToString:@"guest"];

label_0x2dad0c: ;
    return v0;
}

// [0x2dad14..0x2dad5c]
DYVal hook_or_fn_0x2dad14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2da848(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2dacc4(r1, arg1, arg2, arg3);
    r3 = [(id)r1 guestForRoomID:arg0 defaultGuest:r2];
    return r3;
}

// [0x2dad5c..0x2dae1c]
DYVal hook_or_fn_0x2dad5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal cond, stack_chk_guard, v0, v8, w8, w9;
    if (!arg0) goto label_0x2dae04;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2dae04;
    r2 = DY_SDK_CALL(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x2dadf8;
    r4 = DY_SDK_CALL(method_getReturnType, r1, &local_0x8, 64, arg3);
    r5 = DY_SDK_CALL(strchr, arg2, &local_0x8, 64, arg3);
    if (!r5) goto label_0x2dae04;
    r6 = DY_SDK_CALL(strlen, arg3, &local_0x8, 64, arg3);
    if (0 >= r6) goto label_0x2dae00;
    r7 = DY_SDK_CALL(method_getArgumentType, r1, (0 + 2), &local_0x8, 64);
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
    if ((*stack_chk_guard) != v8) goto label_0x2dae18;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x2daf20;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bb97, arg1, 3);
    r3 = [@[@"appInfo", @"imAppInfo", @"applicationInfo", @"imConfig", @"bizConfig", @"messageConfig", @"config"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x2daf20;

label_0x2dae84: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2dae94;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"appInfo", @"imAppInfo", @"applicationInfo", @"imConfig", @"bizConfig", @"messageConfig", @"config"]);
    r5 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    if (!r5) goto label_0x2daefc;
    r6 = [(id)r5 class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, (*v8)[0]);
    r8 = [(id)r7 containsString:@"IESLiveIMAppInfo"];
    if ((r8 & 1)) goto label_0x2daef0;
    r9 = [(id)r7 containsString:@"IESLiveIMConfig"];
    if ((r9 & 1)) goto label_0x2daef0;
    r10 = [(id)r7 containsString:@"IESLiveIMMessageConfig"];
    if (!r10) goto label_0x2daf04;
    r11 = DY_SDK_CALL(objc_setAssociatedObject, r5, 0x88bb97, arg1, 3);
    goto label_0x2daf04;

label_0x2daefc: ;
    if ((0 + 1) < r3) goto label_0x2dae88;
    r12 = [@[@"appInfo", @"imAppInfo", @"applicationInfo", @"imConfig", @"bizConfig", @"messageConfig", @"config"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r12) goto label_0x2dae84;
    if ((*stack_chk_guard) != v8) goto label_0x2daf38;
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
    r1 = [super init];
    if (!r1) goto label_0x2d89e0;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 addObserver:r1 selector:@selector(overlaysChanged:) name:@"DY778LiveOverlaysVisibilityDidChange" object:0];

label_0x2d89e0: ;
    return r1;
}

// [0x2d89ec..0x2d8a9c]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = hook_or_fn_0x2da848(r1, self);
    r4 = [self identityToken];
    r5 = [(id)r3 clearToken:r4];
    r6 = [self deadlineTimer];
    r7 = [(id)r6 invalidate];
    r8 = [self button];
    r9 = [(id)r8 removeFromSuperview];
    r10 = [super dealloc];
    return;
}

// [0x2d8a9c..0x2d8b04]
- (void)overlaysChanged:(id)overlaysChanged {
    DYVal r1, r2, r3;
    r1 = [overlaysChanged object];
    r2 = [self owner];
    r3 = [(id)r2 viewIfLoaded];
    if (r1 == r3) goto label_0x2d8af8;
    return;

label_0x2d8af8: ;
    [self refresh];
    return;
}

// [0x2d8b04..0x2d8b50]
- (BOOL)isCurrent {
    DYVal r1, r2, r3;
    r1 = [self owner];
    r2 = [self roomID];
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
    r1 = [self owner];
    r2 = [self roomID];
    r3 = [self identityToken];
    r4 = [self roomID];
    r5 = hook_or_fn_0x2dad14(r4, v30);
    r6 = hook_or_fn_0x2dd6e8(r1, r2, r3, r5);

label_0x2d8be8: ;
    r7 = [self owner];
    r8 = [(id)r7 viewIfLoaded];
    r9 = hook_or_fn_0x190cc4(@"liveTools.identityButton");
    if (!r9) goto label_0x2d8c64;
    r10 = [self roomID];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x2d8c60;
    r12 = [(id)r8 window];
    if (!r12) goto label_0x2d8c60;
    r13 = [self owner];
    r14 = [(id)r13 isBeingDismissed];
    if (!(r14 & 1)) goto label_0x2d8c88;

label_0x2d8c64: ;
    r15 = [self button];
    r16 = [(id)r15 removeFromSuperview];
    return;

label_0x2d8c88: ;
    r17 = UIApplication.sharedApplication;
    r18 = [(id)r17 applicationState];
    if (r18) goto label_0x2d8c64;
    r19 = [(id)r15 button];
    if (r19) goto label_0x2d8d70;
    r20 = [[DY778LiveFloatingButton alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r21 = [(id)r15 setButton:r20];
    r22 = [(id)r15 button];
    r23 = [(id)r22 setPositionKey:@"liveTools.identityPosition"];
    r24 = [(id)r15 button];
    r25 = [(id)r24 setOverlayRole:0];
    r26 = [(id)r15 button];
    r27 = [(id)r26 setAccessibilityHint:@"点按切换当前直播间身份，可拖动位置"];
    r28 = [(id)r15 button];
    r29 = [(id)r28 addTarget:r15 action:@selector(switchIdentity) forControlEvents:64];

label_0x2d8d70: ;
    r30 = [(id)r15 roomID];
    r31 = hook_or_fn_0x2dad14(r30);
    r32 = [UIImage systemImageNamed:((r31 != 0) ? @"eye.slash" : @"person.crop.circle")];
    r33 = [(id)r15 button];
    r34 = [(id)r33 symbol];
    r35 = [(id)r34 setImage:r32];
    r36 = [(id)r15 button];
    r37 = [(id)r36 detail];
    r38 = [(id)r37 setText:((r31 != 0) ? @"游客" : @"账号")];
    if (!r31) goto label_0x2d8e6c;
    r39 = [DAITheme monoAccentBg];
    r40 = [UITraitCollection traitCollectionWithUserInterfaceStyle:2];
    r41 = [(id)r39 resolvedColorWithTraitCollection:r40];
    goto label_0x2d8e88;

label_0x2d8e6c: ;
    r42 = [UIColor whiteColor];

label_0x2d8e88: ;
    r43 = [(id)r15 button];
    r44 = [(id)r43 symbol];
    r45 = [(id)r44 setTintColor:r42];
    if (!r31) goto label_0x2d8ed0;
    goto label_0x2d8ed8;

label_0x2d8ed0: ;
    r46 = [(id)r15 button];
    r47 = [(id)r46 setAccessibilityLabel:@"当前账号身份，切换为游客"];
    r48 = [(id)r15 button];
    r49 = [(id)r48 setBusy:((r15[0x10] - 1) < 2)];
    r50 = [(id)r15 owner];
    if (!r50) goto label_0x2d8f8c;

label_0x2d8f3c: ;
    r51 = [(id)r50 presentedViewController];
    if (!r51) goto label_0x2d8f70;
    r52 = [(id)r50 presentedViewController];
    r53 = [(id)r52 isBeingDismissed];
    if (!r53) goto label_0x2d8f94;

label_0x2d8f70: ;
    r54 = [(id)r50 parentViewController];
    if (r54) goto label_0x2d8f3c;

label_0x2d8f8c: ;
    goto label_0x2d8f98;

label_0x2d8f94: ;

label_0x2d8f98: ;
    r55 = [(id)r15 isCurrent];
    if (((r54 != 0) ? 0 : r55) != 1) goto label_0x2d8fd0;
    r56 = [(id)r15 owner];
    r57 = hook_or_fn_0x2e3630(r56);
    goto label_0x2d8fd4;

label_0x2d8fd0: ;

label_0x2d8fd4: ;
    r58 = [(id)r15 button];
    r59 = [(id)r58 setHidden:1];
    if (!((r54 != 0) ? 0 : r55)) goto label_0x2d8ff4;

label_0x2d8ff4: ;
    if (r15[0x10] != 4) goto label_0x2d90a8;
    r60 = [UIImage systemImageNamed:@"exclamationmark.circle"];
    r61 = [(id)r15 button];
    r62 = [(id)r61 symbol];
    r63 = [(id)r62 setImage:r60];
    r64 = [(id)r15 button];
    r65 = [(id)r64 detail];
    r66 = [(id)r65 setText:@"暂停"];
    r67 = [(id)r15 button];
    r68 = [(id)r67 setAccessibilityLabel:@"直播连接已暂停"];

label_0x2d90a8: ;
    r69 = [(id)r15 button];
    r70 = [(id)r69 superview];
    if (r70 == r8) goto label_0x2d90f0;
    r71 = [(id)r15 button];
    r72 = [(id)r8 addSubview:r71];

label_0x2d90f0: ;
    r73 = [(id)r15 button];
    r74 = [(id)r73 fitInParent];
    r75 = [(id)r15 button];
    r76 = [(id)r8 bringSubviewToFront:r75];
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
    r1 = [self creator];
    if (!r1) goto label_0x2d9160;
    goto label_0x2d9188;

label_0x2d9160: ;
    r2 = [self owner];
    r3 = hook_or_fn_0x2f751c(r2, @"messageActionCreator");
    r4 = [self owner];
    r5 = hook_or_fn_0x2f751c(r4, @"enterProcess");
    r6 = hook_or_fn_0x2f751c(r5, @"roomGuarder");
    if (r3) goto label_0x2d91f0;
    r7 = [NSNull null];

label_0x2d91f0: ;
    if (r5) goto label_0x2d9214;
    r8 = [NSNull null];

label_0x2d9214: ;
    if (r6) goto label_0x2d9240;
    r9 = [NSNull null];

label_0x2d9240: ;
    r10 = hook_or_fn_0x2f751c(@"audiencePing");
    if (r10) goto label_0x2d9270;
    r11 = [NSNull null];

label_0x2d9270: ;
    r12 = hook_or_fn_0x2f751c(r3, @"imClient");
    if (r12) goto label_0x2d92ac;
    r13 = [NSNull null];

label_0x2d92ac: ;
    r14 = [NSArray arrayWithObjects:&local_0x78 count:5];
    if (r12) goto label_0x2d92d8;
    if (r10) goto label_0x2d92e4;
    if (r6) goto label_0x2d92f4;

label_0x2d92f4: ;
    if (r5) goto label_0x2d9300;

label_0x2d9300: ;
    if (r3) goto label_0x2d930c;

label_0x2d930c: ;
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (!r15) goto label_0x2d93bc;

label_0x2d933c: ;

label_0x2d9340: ;
    if ((*v8) == (*v8)) goto label_0x2d9350;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x2d9350: ;
    r17 = [NSNull null];
    if (v8[0] == r17) goto label_0x2d93a4;
    r18 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be73, ((connectionsSuspended != 0) ? kCFBooleanTrue : 0), 769);
    r19 = [self identityToken];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be74, r19, 769);
    if ((0 + 1) < r15) goto label_0x2d9340;
    r21 = [(id)r14 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (r21) goto label_0x2d933c;
    if (!r5) goto label_0x2d93d4;
    r22 = DY_SDK_CALL(objc_setAssociatedObject, r5, 0x88be75, 0, 769);
    if ((*stack_chk_guard) != v8) goto label_0x2d93f0;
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
    r1 = [self creator];
    if (!r1) goto label_0x2d9428;
    goto label_0x2d9450;

label_0x2d9428: ;
    r2 = [self owner];
    r3 = hook_or_fn_0x2f751c(r2, @"messageActionCreator");
    r4 = hook_or_fn_0x2da990(r3, @"stop");
    r5 = [self owner];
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
    r1 = [self roomID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2d951c;
    r3 = [self failureHandled];
    if (!(r3 & 1)) goto label_0x2d952c;

label_0x2d9520: ;
    return;

label_0x2d952c: ;
    r4 = [self roomID];
    r5 = [self owner];
    r6 = hook_or_fn_0x2f7764(r5);
    r7 = [(id)r4 isEqualToString:r6];
    if (!r7) goto label_0x2d9520;
    r8 = [self setFailureHandled:1];
    r9 = [self owner];
    r10 = hook_or_fn_0x2dd5e4(r9, 1);
    r11 = [self setConnectionsSuspended:1];
    *(self + 0x10) = 4;
    *(self + 0x8) = (self[0x8] + 1);
    r12 = [self deadlineTimer];
    r13 = [(id)r12 invalidate];
    r14 = [self setDeadlineTimer:0];
    r15 = [self stopConnections];
    r16 = [self refresh];
    r17 = hook_or_fn_0x2daad8(r16, 0);
    r18 = [self riskNotified];
    if ((r18 & 1)) goto label_0x2d9520;
    r19 = [self setRiskNotified:1];
    r20 = hook_or_fn_0x192894(@"liveIdentity", fail, 0, 0);
    r21 = [[UINotificationFeedbackGenerator alloc] init];
    r22 = [(id)r21 notificationOccurred:1];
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
    if ((*stack_chk_guard) != self[0x10]) goto label_0x2d9f94;
    goto label_0x2d9700;
    if ((*stack_chk_guard) != self[0x10]) goto label_0x2d9f94;
    [self refresh];
    return;

label_0x2d9688: ;
    if ((w8 - 1) hi 1) goto label_0x2d96a8;
    if ((*stack_chk_guard) != (w8 - 1)) goto label_0x2d9f94;
    goto label_0x2d9700;
    r2 = [self isCurrent];
    if (!(r2 & 1)) goto label_0x2d96f0;
    r3 = [self owner];
    r4 = [(id)r3 presentedViewController];
    if (!r4) goto label_0x2d9718;
    if ((*stack_chk_guard) != (w8 - 1)) goto label_0x2d9f94;
    goto label_0x2d9700;
    if ((*stack_chk_guard) != (w8 - 1)) goto label_0x2d9f94;

label_0x2d9700: ;
    hook_or_fn_0x192488(v30);
    return;

label_0x2d9718: ;
    r5 = hook_or_fn_0x2da848();
    r6 = [self roomID];
    r7 = [self identityToken];
    r8 = hook_or_fn_0x2dacc4(r7);
    r9 = [(id)r5 bindRoomID:r6 token:r7 defaultGuest:r8];
    r10 = [self roomID];
    r11 = hook_or_fn_0x2dad14(r10, r6, r7);
    if (!(r11 & 1)) goto label_0x2d978c;
    goto label_0x2d979c;

label_0x2d978c: ;
    r12 = hook_or_fn_0x2d44e8();
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2d97b0;

label_0x2d97a8: ;
    r14 = hook_or_fn_0x192488();
    goto label_0x2d9f70;

label_0x2d97b0: ;
    if (!r11) goto label_0x2d97cc;
    r15 = hook_or_fn_0x191df0();
    r16 = [(id)r15 length];
    if (!r16) goto label_0x2d9f88;

label_0x2d97cc: ;
    r17 = [self owner];
    r18 = hook_or_fn_0x2f751c(r17, @"enterProcess");
    r19 = [self owner];
    r20 = hook_or_fn_0x2f751c(r19, @"messageActionCreator");
    r21 = [self owner];
    r22 = hook_or_fn_0x2f751c(r21, @"roomModel");
    r23 = hook_or_fn_0x2f751c(r20, @"imClient");
    r24 = DY_SDK_CALL(objc_getAssociatedObject, r20, 0x88be76);
    if (r24) goto label_0x2d98d8;
    r25 = DY_SDK_CALL(objc_getAssociatedObject, r23, 0x88be76);
    if (r25) goto label_0x2d98d8;
    r26 = hook_or_fn_0x2f751c(r23, @"imConfig");
    r27 = hook_or_fn_0x2f751c(r26, @"decoder");

label_0x2d98d8: ;
    r28 = hook_or_fn_0x2f751c(r20, @"messageConfig");
    if (!r28) goto label_0x2d9904;
    goto label_0x2d9920;

label_0x2d9904: ;
    r29 = hook_or_fn_0x2f751c(@"bizConfig");
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveIMMessageClient")) goto label_0x2d996c;
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, DY_SDK_CALL(NSClassFromString, @"IESLiveIMMessageClient"), DY_SDK_CALL(NSClassFromString, @"IESLiveIMMessageClient"));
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
    r34 = DY_SDK_CALL(NSSelectorFromString, @"initWithConfig:receiver:diContext:", @"attachingDIContext");
    r35 = hook_or_fn_0x2dad5c(DY_SDK_CALL(NSClassFromString, @"IESLiveIMMessageClient"), r34, "@", "@@@");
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
    r42 = [(id)g_data_0x88e7f8 containsObject:@"IESLiveRoomService.enterRoomWithRequestModel:finish:"];
    goto label_0x2d9b00;

label_0x2d9a90: ;
    r43 = hook_or_fn_0x2da9d0(r20, @"setUseUnifiedClient:", "B");
    if (!r43) goto label_0x2d9af0;
    r44 = DY_SDK_CALL(NSSelectorFromString, @"initWithConfig:netConfig:decoder:", @"setUseUnifiedClient:", "B");
    r45 = hook_or_fn_0x2dad5c(DY_SDK_CALL(NSClassFromString, @"IESLiveIMBaseClient"), r44, "@", "@@@");
    if (!r45) goto label_0x2d9af0;
    r46 = DY_SDK_CALL(NSSelectorFromString, @"setDataReceiver:", r44, "@", "@@@");
    r47 = hook_or_fn_0x2dad5c(DY_SDK_CALL(NSClassFromString, @"IESLiveIMBaseClient"), r46, "v", "@");
    if (r47) goto label_0x2d99e4;

label_0x2d9af0: ;
    goto label_0x2d9b00;

label_0x2d9af8: ;

label_0x2d9b00: ;
    tmp48 = ((r20 == 0) ? 0 : ((v9 == 0) ? 0 : (((((*stack_chk_guard) != (w8 - 1)) ? v10 : r27) == 0) ? 0 : w0)));
    r49 = hook_or_fn_0x19213c(@"LiveIdentity.currentRoomSwitch", tmp48);
    if (tmp48 != 1) goto label_0x2d9f44;
    r50 = hook_or_fn_0x2f7764(r22, tmp48);
    r51 = [self roomID];
    r52 = [(id)r50 isEqualToString:r51];
    if (!(r52 & 1)) goto label_0x2d9f44;
    r53 = [self setCreator:r20];
    r54 = [self setService:r22];
    r55 = [self setDecoder:r27];
    r56 = [self setConfig:r29];
    r57 = [self setReceiver:r20];
    r58 = [self setPreviousClient:r52];
    r59 = [self setDiContext:r33];
    r60 = [self setUsesMessageClient:0];
    if (r20) goto label_0x2d9c10;
    r61 = [NSNull null];

label_0x2d9c10: ;
    if (r52) goto label_0x2d9c30;
    r62 = [NSNull null];

label_0x2d9c30: ;
    if (r18) goto label_0x2d9c54;
    r63 = [NSNull null];

label_0x2d9c54: ;
    if (r18) goto label_0x2d9c78;
    r64 = [NSNull null];

label_0x2d9c78: ;
    r65 = [NSArray arrayWithObjects:&local_0x108 count:6];
    if (!(r18 == 0)) goto label_0x2d9cb0;

label_0x2d9cb0: ;
    if (v8) goto label_0x2d9cbc;

label_0x2d9cbc: ;
    if (v8) goto label_0x2d9cc8;

label_0x2d9cc8: ;
    if (r20) goto label_0x2d9cd4;
    r66 = [(id)r65 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf8) count:16];
    if (!r66) goto label_0x2d9d58;

label_0x2d9ce8: ;

label_0x2d9cec: ;
    if ((*v8) == (*r20)) goto label_0x2d9cfc;
    r67 = DY_SDK_CALL(objc_enumerationMutation, r65);

label_0x2d9cfc: ;
    r68 = [NSNull null];
    if (((v8[0] == r68) & 1)) goto label_0x2d9d40;
    r69 = [self roomID];
    r70 = hook_or_fn_0x2dae1c(v8[0], r69);
    if ((0 + 1) < r66) goto label_0x2d9cec;
    r71 = [(id)r65 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf8) count:16];
    if (r71) goto label_0x2d9ce8;
    r72 = hook_or_fn_0x191df0(r65, r69, &local_0xc0, (v29 - 0xf8));
    r73 = hook_or_fn_0x211e1c(&local_0xb8, r69, &local_0xc0, (v29 - 0xf8));
    r74 = [self setAccountID:r73];
    r75 = [self setAccountGeneration:r73];
    r76 = [self setTargetGuest:r73];
    r77 = [self setEntryCaptured:0];
    r78 = [self setFailureHandled:0];
    r79 = [self setRiskNotified:0];
    r80 = DY_SDK_CALL(CACurrentMediaTime, r79, r69, 0, (v29 - 0xf8));
    if (v8 > 9218868437227405311) goto label_0x2d9f50;
    if (self[0x10] hi 4) goto label_0x2d9de4;
    if (self[0x10] != 4) goto label_0x2d9f50;

label_0x2d9de4: ;
    *(self + 0x10) = 1;
    *(self + 0x18) = (d0 + 12);
    *(self + 0x8) = (self[0x8] + 1);
    if (self[0x10] >= 4) goto label_0x2d9f50;
    r81 = [self owner];
    r82 = hook_or_fn_0x2dd5e4(r81);
    r83 = [self setConnectionsSuspended:1];
    r84 = [self stopConnections];
    r85 = hook_or_fn_0x2daad8(r84, 1);
    r86 = [self refresh];
    r87 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r88 = [(id)r87 impactOccurred];
    r89 = hook_or_fn_0x192894(@"liveIdentity", @"正在结束旧连接并切换身份…", 1, 0);
    *&local_0xb0 = /* weak */ self;
    r90 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x88 block:v4];
    r91 = [self setDeadlineTimer:r90];
    r92 = DY_SDK_CALL(NSSelectorFromString, @"exitRoom:", &local_0xb0, r90, &local_0x88);
    r93 = [&local_0x48 copy];
    r94 = objc_msgSend(r93, r92, r93);
    goto label_0x2d9f50;

label_0x2d9f44: ;
    r95 = hook_or_fn_0x192488(@"当前直播连接尚未就绪，请稍后重试");
    if ((*stack_chk_guard) != v8) goto label_0x2d9f94;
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
    if ((*stack_chk_guard) != ticket) goto label_0x2da4cc;
    if (self[0x10] != 2) goto label_0x2da4cc;
    r1 = [self isCurrent];
    if (!r1) goto label_0x2da074;
    r2 = [self accountID];
    r3 = [self accountGeneration];
    r4 = hook_or_fn_0x2da8c0(r2, r3, receivedEntry, error);
    if (!(r4 & 1)) goto label_0x2da074;
    r5 = hook_or_fn_0x2f7764(receivedEntry, r3, receivedEntry, error);
    if (!receivedEntry) goto label_0x2da08c;
    if (error) goto label_0x2da08c;
    r6 = [(id)r5 length];
    if (!r6) goto label_0x2da088;
    r7 = [self roomID];
    r8 = [(id)r5 isEqualToString:r7];
    goto label_0x2da08c;

label_0x2da074: ;
    r9 = [self fail:@"房间或账号已变化，本次切换已停止"];
    goto label_0x2da4cc;

label_0x2da088: ;

label_0x2da08c: ;
    r10 = DY_SDK_CALL(CACurrentMediaTime);
    r11 = hook_or_fn_0x2da938(self, ticket, 2);
    if (!r11) goto label_0x2da1fc;
    *(self + 0x10) = ((1 != 0) ? 3 : (3 + 1));
    if (!(1 & 1)) goto label_0x2da1fc;
    r12 = [self setConnectionsSuspended:0];
    r13 = [self creator];
    r14 = hook_or_fn_0x2da990(r13, @"start", 0);
    r15 = hook_or_fn_0x2da990(r13, @"startMessageDispatch", 0);
    r16 = hook_or_fn_0x2da990(r13, @"startMessageDispatchSync", 0);
    r17 = [self owner];
    r18 = hook_or_fn_0x2f751c(r17, @"enterProcess", 0);
    r19 = hook_or_fn_0x2f751c(r18, @"roomGuarder", 0);
    r20 = hook_or_fn_0x2f751c(r19, @"audiencePing", 0);
    r21 = hook_or_fn_0x2da9d0(r20, @"startAudiencePingImmediately:", "B");
    if (!r21) goto label_0x2da18c;
    r22 = DY_SDK_CALL(NSSelectorFromString, @"startAudiencePingImmediately:", @"startAudiencePingImmediately:", "B");
    r23 = objc_msgSend(r20, r22, 0);

label_0x2da18c: ;
    r24 = [self deadlineTimer];
    r25 = [(id)r24 invalidate];
    r26 = [self setDeadlineTimer:0];
    r27 = [self owner];
    r28 = [self targetGuest];
    r29 = DY_SDK_CALL(objc_getAssociatedObject, r27, 0x88be88, 0);
    if (!r28) goto label_0x2da230;
    r30 = [(id)r29 roomID];
    goto label_0x2da234;

label_0x2da1fc: ;
    r31 = [self targetGuest];
    if (!r31) goto label_0x2da224;
    r32 = hook_or_fn_0x2f5498(error);
    r33 = [self fail:((r32 != 0) ? @"游客连接需要验证，自动请求已暂停。请更新游客会话后重新进入" : @"新身份进房未成功，请退出直播间后重试")];
    goto label_0x2da4c8;

label_0x2da230: ;
    r34 = [(id)r29 setGuestNoticeRoomID:0];
    if (!r28) goto label_0x2da244;
    r35 = [self owner];
    r36 = [self roomID];
    r37 = [self identityToken];
    r38 = [self targetGuest];
    r39 = [NSThread isMainThread];
    if (!r35) goto label_0x2da398;
    if (!r39) goto label_0x2da398;
    r40 = [(id)r36 length];
    if (!r37) goto label_0x2da398;
    if (!r40) goto label_0x2da398;
    r41 = hook_or_fn_0x2dd5e4(r35, 0);
    r42 = DY_SDK_CALL(objc_setAssociatedObject, r35, 0x88be7c, 0, 1);
    r43 = [NSNumber numberWithBool:r38];
    r44 = [NSDate date];
    r45 = [(id)r44 timeIntervalSince1970];
    r46 = [NSNumber numberWithDouble:(d0 + 10)];
    r47 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x48 count:4];
    r48 = DY_SDK_CALL(objc_setAssociatedObject, r35, 0x88be7b, r47, 1);
    r49 = hook_or_fn_0x2dd6e8(r35, r36, r37, r38);
    r50 = [self refresh];
    r51 = hook_or_fn_0x2daad8(r50, r36, r37, r38);
    r52 = hook_or_fn_0x1928e4(@"liveGuestEntry", r36, r37, r38);
    *&local_0x68 = /* weak */ self;
    r53 = [self targetGuest];
    r54 = [self owner];
    r55 = [(id)r54 viewIfLoaded];
    r56 = [(id)r55 window];
    r57 = hook_or_fn_0x1928a4(@"liveIdentity", ((r53 != 0) ? @"已切换为游客身份 · 部分互动暂不可用" : @"已切换为账号身份进入直播间"), r56, &local_0x20);
    r58 = [[UINotificationFeedbackGenerator alloc] init];
    r59 = [(id)r58 notificationOccurred:0];
    r60 = [self setCreator:0];
    r61 = [self setService:0];
    r62 = [self setDecoder:0];
    r63 = [self setConfig:0];
    r64 = [self setReceiver:0];
    r65 = [self setPreviousClient:0];
    r66 = [self setDiContext:0];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x2da4e4;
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
    r1 = [self owner];
    r2 = hook_or_fn_0x2dd5e4(r1);
    if (self[0x10] == 4) goto label_0x2da570;
    r3 = [self setConnectionsSuspended:1];
    r4 = [self stopConnections];

label_0x2da570: ;
    r5 = hook_or_fn_0x2da848();
    r6 = [self identityToken];
    r7 = [(id)r5 clearToken:r6];
    *(self + 0x8) = (self[0x8] + 1);
    *(self + 0x10) = 5;
    *(self + 0x18) = 0;
    r8 = [self deadlineTimer];
    r9 = [(id)r8 invalidate];
    r10 = [self setDeadlineTimer:0];
    r11 = [self button];
    r12 = [(id)r11 removeFromSuperview];
    r13 = [self setRoomID:0];
    r14 = [self setCreator:0];
    r15 = [self setService:0];
    r16 = [self setDecoder:0];
    r17 = [self setConfig:0];
    r18 = [self setReceiver:0];
    r19 = [self setPreviousClient:0];
    [self setDiContext:0];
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

// [0x2da7f8..0x2da848]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
