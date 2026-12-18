// ============================================================================
//  DY778StatsVideoController.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778StatsVideoController : DY778RadarTableController
//  Layout    : Binary Class @ 0x883e50 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 21 methods, 25 helper/hook funcs
//  Class Refs: AWEAwemeModel, AWECommentContainerViewController, AWEDetailAwemeCollectionViewCell, AWEFeedBottomBarVideoAnalysisEntranceViewV2, AWEFollowListContainerViewController, AWEProfileSocialStatisticView, AWEUserWorkCellContext, DAITheme (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2177c4..0x217860] // Refs: NSDictionary
DYVal hook_or_fn_0x2177c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal cond;
    r1 = hook_or_fn_0x217724(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"videos");
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"videos", arg3);
    if (!(r4 & 1)) goto label_0x217830;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x217830;
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x217834;

label_0x217830: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7);
    return ((cond != 0) ? DYVal(0 ) : DYVal(NSDictionary0__struct));

label_0x217834: ;
    return (DYVal)DYVal();
}

// [0x217860..0x2178bc] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x217860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2178a8;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2178a4;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x2178ac;

label_0x2178a4: ;
    return 0;

label_0x2178a8: ;
label_0x2178ac: ;
    return (DYVal)DYVal();
}

// [0x2178bc..0x217904]
DYVal hook_or_fn_0x2178bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    r2 = DYMsg(arg1, @selector(setText:), arg0[0x20]);
    r3 = DYMsg(arg0[0x28], @selector(length));
    r4 = DYMsg(arg1, @selector(setPlaceholder:), ((r3 == 0) ? DYVal(@"留空使用原值" ) : DYVal(@"留空跟随通用设置")));
    r5 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x217904..0x217c0c] // Refs: NSCharacterSet, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x217904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x8;
    DYVal v0;
    r1 = hook_or_fn_0x217684(arg0[0x20], arg0[0x28], arg0[0x48], arg3);
    if (!r1) goto label_0x217c04;
    r2 = DYMsg(*(arg0 + 0x58), @selector(textFields));
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(UTF8String));
    r8 = hook_or_fn_0x21ae9c(r7, &local_0x8, r5, arg3);
    if (r8 == -1) goto label_0x217a2c;
    r9 = DYMsg(arg0[0x30], @selector(length));
    if (!r9) goto label_0x217a3c;
    r10 = hook_or_fn_0x2177c4(arg0[0x28], arg0[0x30], r5, arg3);
    r11 = DYMsg(r10, @selector(mutableCopy));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"values");
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"values", arg3);
    if (!(r14 & 1)) goto label_0x217a7c;
    r15 = DYMsg(r12, @selector(mutableCopy));
    goto label_0x217a8c;

label_0x217a2c: ;
    r16 = hook_or_fn_0x192488(@"请输入 0–999999999 的整数");
    goto label_0x217c04;

label_0x217a3c: ;
    r17 = hook_or_fn_0x217724();
    r18 = DYMsg(r17, @selector(mutableCopy));
    r19 = DYMsg(r18, @selector(objectForKeyedSubscript:), arg0[0x40]);
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, arg0[0x40]);
    if (!(r21 & 1)) goto label_0x217b40;
    r22 = DYMsg(r19, @selector(mutableCopy));
    goto label_0x217b50;
    r23 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x217a8c: ;
    if (r8 != 1) goto label_0x217ad8;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    r25 = DYMsg(r24, @selector(stringValue));
    r26 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r25, arg0[0x38]);
    goto label_0x217adc;
    r27 = DYMsg(v0, @selector(removeObjectForKey:), arg0[0x38]);

label_0x217adc: ;
    r28 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), v0, @"values");
    r29 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"original");
    r30 = hook_or_fn_0x218968(r29, kCFBooleanFalse, @"original");
    r31 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r30, @"title");
    r32 = hook_or_fn_0x218a54(r30, r18, @"title");
    if ((r32 & 1)) goto label_0x217bc4;
    goto label_0x217c04;
    r33 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x217b50: ;
    if (r8 != 1) goto label_0x217b9c;
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    r35 = DYMsg(r34, @selector(stringValue));
    r36 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r35, arg0[0x38]);
    goto label_0x217ba0;
    r37 = DYMsg(v0, @selector(removeObjectForKey:), arg0[0x38]);

label_0x217ba0: ;
    r38 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), v0, arg0[0x40]);
    r39 = hook_or_fn_0x218b44(arg0[0x28], r18, v0, arg0[0x40]);
    if (!r39) goto label_0x217c04;

label_0x217bc4: ;
    if (!arg0[0x50]) goto label_0x217bd0;
    return (arg0[0x50][0x10])(arg0[0x50]);

label_0x217bd0: ;
    if (r8 != 1) goto label_0x217be4;
    goto label_0x217c00;
    r40 = DYMsg(arg0[0x30], @selector(length));

label_0x217c00: ;
    r41 = hook_or_fn_0x192874();

label_0x217c04: ;
    return v0;

label_0x217a7c: ;
label_0x217ad8: ;
label_0x217b40: ;
label_0x217b9c: ;
label_0x217be4: ;
    return (DYVal)DYVal();
}

// [0x217c0c..0x217c98]
DYVal hook_or_fn_0x217c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0[0x20];
}

// [0x217c98..0x217d64]
DYVal hook_or_fn_0x217c98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(presentedViewController));
    if (r1 == *(arg0 + 0x40)) goto label_0x217d3c;
    r2 = DYMsg(arg0[0x20], @selector(presentedViewController));
    if (r2) goto label_0x217d48;
    return (DYVal(&local_0x0[0x10]))(&local_0x0, arg1, arg2, arg3);
    goto label_0x217d48;

label_0x217d3c: ;
    r3 = DYMsg(v0, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return arg0[0x20];

label_0x217d48: ;
    return (DYVal)DYVal();
}

// [0x217d64..0x217d74]
DYVal hook_or_fn_0x217d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x217d74(v8, arg1, arg2, arg3);
}

// [0x217d74..0x217dec] // Refs: DY778StatsVideoController
DYVal hook_or_fn_0x217d74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x217684(arg0, arg1, arg3, arg3);
    if (!r1) goto label_0x217dd4;
    r2 = DYMsg(objc_getClass("DY778StatsVideoController"), @selector(new));
    r3 = DYMsg(r2, @selector(setAccountID:), arg1);
    r4 = DYMsg(r2, @selector(setVideoID:), arg2);
    r5 = DYMsg(r2, @selector(setSourceGuard:), arg3);
    r6 = hook_or_fn_0x1912a8(arg0, r2, arg3, arg3);
    return arg0;

label_0x217dd4: ;
    return (DYVal)DYVal();
}

// [0x2187b0..0x218824]
DYVal hook_or_fn_0x2187b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(accountIsCurrent));
    if (!r1) goto label_0x218804;
    r2 = DYMsg(*(arg0 + 0x20), @selector(sourceGuard));
    if (!r2) goto label_0x21880c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(sourceGuard));
    return (r3[0x10])(r3, arg1, arg2, arg3);
    goto label_0x218810;

label_0x218804: ;
    goto label_0x218814;

label_0x21880c: ;
    return 1;

label_0x218810: ;
label_0x218814: ;
    return (DYVal)DYVal();
}

// [0x218824..0x218844]
DYVal hook_or_fn_0x218824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refresh));
    return *(arg0 + 0x20);
}

// [0x218844..0x218968] // Refs: NSDictionary
DYVal hook_or_fn_0x218844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0[0x20], @selector(validate));
    if (!r1) goto label_0x218954;
    if (arg0[0x28] != 1) goto label_0x2188f0;
    r2 = DYMsg(arg0[0x20], @selector(accountID));
    r3 = DYMsg(arg0[0x20], @selector(videoID));
    r4 = hook_or_fn_0x218968(r2, r3, arg2, arg3);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    goto label_0x2188f4;

label_0x2188f4: ;
    r6 = DYMsg(arg0[0x20], @selector(accountID));
    r7 = DYMsg(arg0[0x20], @selector(videoID));
    r8 = hook_or_fn_0x218a54(r6, r7, NSDictionary0__struct);
    r9 = DYMsg(arg0[0x20], @selector(refresh));
    r10 = hook_or_fn_0x192874(((arg0[0x28] != 0) ? DYVal(@"此作品已恢复原始数字" ) : DYVal(@"此作品已跟随通用设置")), r7, NSDictionary0__struct);
    if (stack_chk_guard != stack_chk_guard) goto label_0x218964;
    return NSDictionary0__struct;

label_0x218964: ;

label_0x2188f0: ;
label_0x218954: ;
    return (DYVal)DYVal();
}

// [0x218968..0x218a54] // Refs: NSString
DYVal hook_or_fn_0x218968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(g_data_0x88e1f0, @selector(objectForKeyedSubscript:), arg0);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg1);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"title");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"title", arg3);
    if (!(r5 & 1)) goto label_0x2189e4;
    r6 = DYMsg(r3, @selector(length));
    if (r6) goto label_0x218a18;
    r7 = hook_or_fn_0x2177c4(arg0, arg1, @"title", arg3);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"title");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"title", arg3);
    if (!(r10 & 1)) goto label_0x218a38;
    r11 = DYMsg(r8, @selector(length));
    return ((r11 == 0) ? DYVal(@"本人作品" ) : DYVal(r8));

label_0x2189e4: ;
label_0x218a18: ;
label_0x218a38: ;
    return (DYVal)DYVal();
}

// [0x218a54..0x218b44] // Refs: NSDictionary, NSMutableDictionary
DYVal hook_or_fn_0x218a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v30;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x218ac0;
    r2 = hook_or_fn_0x217724(arg0, arg1, arg2, v30);
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"videos");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"videos", v30);
    if (!(r6 & 1)) goto label_0x218ac8;
    r7 = DYMsg(r4, @selector(mutableCopy));
    goto label_0x218ad8;

label_0x218ac0: ;
    goto label_0x218b2c;
    r8 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x218ad8: ;
    r9 = DYMsg(arg2, @selector(count));
    if (!r9) goto label_0x218af0;
    r10 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), arg2, arg1);
    goto label_0x218af8;
    r11 = DYMsg(v0, @selector(removeObjectForKey:), arg1);
    r12 = DYMsg(v0, @selector(count));
    if (!r12) goto label_0x218b10;
    r13 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), v0, @"videos");
    goto label_0x218b18;
    r14 = DYMsg(r3, @selector(removeObjectForKey:), @"videos");
    r15 = hook_or_fn_0x218b44(arg0, r3, @"videos", @"videos");
    return r15;

label_0x218ac8: ;
label_0x218af0: ;
label_0x218af8: ;
label_0x218b10: ;
label_0x218b18: ;
label_0x218b2c: ;
    return (DYVal)DYVal();
}

// [0x218b44..0x218c3c] // Refs: NSDictionary, NSMutableDictionary, NSUserDefaults
DYVal hook_or_fn_0x218b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(arg0, @selector(UTF8String));
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = hook_or_fn_0x218c3c(1, r1, r3, arg3);
    if (!r4) goto label_0x218c28;
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(objectForKey:), @"displayStats.accounts");
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"displayStats.accounts", arg3);
    if (!(r8 & 1)) goto label_0x218bd4;
    r9 = DYMsg(r6, @selector(mutableCopy));
    goto label_0x218be4;
    r10 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r11 = DYMsg(arg1, @selector(count));
    if (!r11) goto label_0x218bfc;
    r12 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), arg1, arg0);
    goto label_0x218c04;
    r13 = DYMsg(r10, @selector(removeObjectForKey:), arg0);
    r14 = DYMsg(r10, @selector(count));
    r15 = hook_or_fn_0x191c70(@"displayStats.accounts", ((r14 == 0) ? DYVal(0 ) : DYVal(r10)), arg0, arg0);
    r16 = hook_or_fn_0x218c84(r15, ((r14 == 0) ? DYVal(0 ) : DYVal(r10)), arg0, arg0);
    return r4;

label_0x218bd4: ;
label_0x218be4: ;
label_0x218bfc: ;
label_0x218c04: ;
label_0x218c28: ;
    return (DYVal)DYVal();
}

// [0x218c3c..0x218c84]
DYVal hook_or_fn_0x218c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x218c7c;
    if (!arg1) goto label_0x218c7c;
    if (!arg2) goto label_0x218c7c;
    if (!(*DYVal(arg1))) goto label_0x218c80;
    if (!(*DYVal(arg2))) goto label_0x218c80;
    r1 = DYCallSDK(strcmp, arg1, arg2, arg2, arg3);

label_0x218c7c: ;
    return v0;
    return 0;

label_0x218c80: ;
    return (DYVal)DYVal();
}

// [0x218c84..0x218cd0] // Refs: NSThread
DYVal hook_or_fn_0x218c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x218ca8;
    if (!(g_data_0x88be38 & 1)) goto label_0x218cb4;
    return r1;

label_0x218ca8: ;
    goto label_0x218cc4;

label_0x218cb4: ;
    *(v8 + 0xe38) = 1;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x218cd4);

label_0x218cc4: ;
    return (DYVal)DYVal();
}

// [0x218cd0..0x218cd4] // GlobalBlock struct @ 0x7438f0
DYVal __global_block_invoke_0x218cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x218c84(arg0, arg1, arg2, arg3);
}

// [0x218cd4..0x219408] // GlobalBlock struct @ 0x743910 | Refs: AWEDetailAwemeCollectionViewCell, AWEFeedBottomBarVideoAnalysisEntranceViewV2, AWEFollowListContainerViewController, AWEProfileSocialStatisticView
DYVal __global_block_invoke_0x218cd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal local_0x120, local_0x1a0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8, w1;
    g_data_0x88be38 = 0;
    r1 = DYMsg(g_data_0x88e1e8, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1a0, 16);
    if (!r2) goto label_0x2193e8;

label_0x218d2c: ;

label_0x218d44: ;
    if ((*DYVal(v8)) == (*DYVal(r2))) goto label_0x218d54;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x218d54: ;
    r4 = DYMsg(v8[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(isEqualToString:), @"AWEProfileHeaderSocialStatisticSectionControllerV2");
    if (!r6) goto label_0x218f98;
    if (!g_data_0x88e1f8) goto label_0x218f90;
    if (!g_data_0x88e200) goto label_0x218f90;
    r7 = hook_or_fn_0x190d78(v8[0], @"currentCell", @"AWEProfileHeaderSocialStatisticSectionControllerV2");
    r8 = hook_or_fn_0x190d78(v8[0], @"components", @"AWEProfileHeaderSocialStatisticSectionControllerV2");
    r9 = DYCallSDK(NSSelectorFromString, @"p_itemForItemId:", @"components", @"AWEProfileHeaderSocialStatisticSectionControllerV2");
    if (!r7) goto label_0x218f88;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r8, r10, @"AWEProfileHeaderSocialStatisticSectionControllerV2");
    if (!(r11 & 1)) goto label_0x218f88;
    r12 = DYMsg(v8[0], @selector(class));
    r13 = hook_or_fn_0x219408(r12, r9, 64, "q");
    if (!r13) goto label_0x218f88;
    r14 = DYMsg(r8, @selector(allKeys));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r15) goto label_0x218f84;

label_0x218e50: ;

label_0x218e60: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x218e70;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x218e70: ;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r17);
    if (!(r18 & 1)) goto label_0x218f68;
    r19 = DYMsg(r8, @selector(objectForKeyedSubscript:), v8[0]);
    r20 = DYMsg(v8[0], @selector(longLongValue));
    r21 = DYMsg(v8[0], r9, r20);
    if (!r21) goto label_0x218f60;
    r22 = hook_or_fn_0x2194e8(r19, r21, r20);
    if (((r22 == 0) & 1)) goto label_0x218f60;
    r23 = DYCallSDK(NSSelectorFromString, @"p_displayCountForItem:", r21, r20);
    r24 = (g_data_0x88e1f8)(v8[0], r23, r21);
    r25 = DYCallSDK(objc_opt_respondsToSelector, r24, @selector(stringValue), r21);
    if (!(r25 & 1)) goto label_0x218f5c;
    r26 = DYCallSDK(NSSelectorFromString, @"p_applyDisplayText:itemId:cell:component:", @selector(stringValue), r21);
    r27 = DYMsg(r24, @selector(stringValue));
    r28 = DYMsg(v8[0], @selector(longLongValue));
    r29 = hook_or_fn_0x219630(v8[0], r26, r27, r28);
    if ((0 + 1) < r15) goto label_0x218e60;
    r30 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r30) goto label_0x218e50;
    goto label_0x219378;

label_0x218f98: ;
    r31 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEFollowListContainerViewController"));
    if (!(r31 & 1)) goto label_0x219068;
    r32 = DYCallSDK(NSSelectorFromString, @"__updateCountWithType:", DYCallSDK(NSClassFromString, @"AWEFollowListContainerViewController"));
    r33 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be39);
    r34 = DYMsg(v8[0], @selector(class));
    r35 = hook_or_fn_0x219408(r34, r32, 118, "Q");
    if (!r35) goto label_0x219060;
    r36 = DYMsg(r33, @selector(allObjects));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (!r37) goto label_0x21905c;

label_0x21901c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x21902c;
    r38 = DYCallSDK(objc_enumerationMutation, r36);

label_0x21902c: ;
    r39 = DYMsg(v8[0], @selector(unsignedLongLongValue));
    r40 = DYMsg(v8[0], r32, r39);
    if ((0 + 1) < r37) goto label_0x219020;
    r41 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (r41) goto label_0x21901c;
    goto label_0x219378;

label_0x219068: ;
    r42 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "_TtC28AWECommentPanelListSwiftImpl36CommentVCHeaderCommentCountComponent"));
    if (!(r42 & 1)) goto label_0x21908c;
    r43 = hook_or_fn_0x21977c(v8[0], DYCallSDK(objc_getClass, "_TtC28AWECommentPanelListSwiftImpl36CommentVCHeaderCommentCountComponent"));
    goto label_0x219378;

label_0x21908c: ;
    r44 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEFeedBottomBarVideoAnalysisEntranceViewV2"));
    if (!(r44 & 1)) goto label_0x2191bc;
    if (!g_data_0x88e228) goto label_0x2191b4;
    r45 = hook_or_fn_0x219f24(v8[0], DYCallSDK(NSClassFromString, @"AWEFeedBottomBarVideoAnalysisEntranceViewV2"));
    r46 = hook_or_fn_0x190d78(v8[0], @"playCount");
    r47 = hook_or_fn_0x190d78(v8[0], @"playCountLabel");
    if (!r45) goto label_0x2191a8;
    r48 = DYMsg(objc_getClass("NSString"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r46, r48);
    if (!(r49 & 1)) goto label_0x2191a8;
    r50 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r47, r50);
    if (!(r51 & 1)) goto label_0x2191a8;
    r52 = DYCallSDK(NSSelectorFromString, @"playCountDescWithPlayCount:forModel:", r50);
    r53 = hook_or_fn_0x21a078(v8[0], r52, r46, r45);
    r54 = DYMsg(objc_getClass("NSString"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54, r46, r45);
    if (!(r55 & 1)) goto label_0x2191a4;
    r56 = DYMsg(r47, @selector(text));
    r57 = DYMsg(r56, @selector(isEqual:), r53);
    if ((r57 & 1)) goto label_0x2191a4;
    r58 = DYMsg(r47, @selector(setText:), r53);
    r59 = DYMsg(objc_getClass("UIView"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r59, r53, r45);
    if (!(r60 & 1)) goto label_0x2191a4;
    r61 = DYMsg(v8[0], @selector(setNeedsLayout));
    goto label_0x219378;

label_0x2191bc: ;
    r62 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticView"));
    if (!(r62 & 1)) goto label_0x219208;
    r63 = DYCallSDK(NSSelectorFromString, @"p_updateSocialStatisticContent:", DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticView"));
    r64 = DYMsg(v8[0], @selector(class));
    r65 = hook_or_fn_0x219408(r64, r63, 118, "B");
    if (!r65) goto label_0x219378;
    r66 = DYMsg(v8[0], r63, 0);
    goto label_0x219378;

label_0x219208: ;
    r67 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEUserWorkCellContext"));
    if (!(r67 & 1)) goto label_0x21926c;
    r68 = hook_or_fn_0x190d78(v8[0], @"data");
    if (!r68) goto label_0x219264;
    if (!g_data_0x88e260) goto label_0x219264;
    r69 = DYCallSDK(NSSelectorFromString, @"__updateAccessibilityLabelAndLeftBottomContent:", @"data");
    r70 = hook_or_fn_0x21a138(v8[0], r69, r68);
    goto label_0x219378;

label_0x21926c: ;
    r71 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEDetailAwemeCollectionViewCell"));
    if (!(r71 & 1)) goto label_0x219328;
    r72 = hook_or_fn_0x219f24(v8[0], DYCallSDK(NSClassFromString, @"AWEDetailAwemeCollectionViewCell"));
    if (!r72) goto label_0x2192c0;
    if (!g_data_0x88e258) goto label_0x2192c0;
    r73 = (g_data_0x88e258)(r72, DYCallSDK(NSClassFromString, @"AWEDetailAwemeCollectionViewCell"));

label_0x2192c0: ;
    r74 = hook_or_fn_0x190d78(r73, @"diggCount");
    r75 = DYCallSDK(objc_opt_respondsToSelector, r74, @"diggCount");
    if ((g_data_0x88e270 != 0) != 1) goto label_0x219318;
    r76 = DYCallSDK(NSSelectorFromString, @"updateDiggWithCount:", @"diggCount");
    r77 = DYMsg(r74, @selector(longLongValue));
    r78 = hook_or_fn_0x21a1f8(v8[0], r76, r77);
    goto label_0x219378;

label_0x219328: ;
    if (!6) goto label_0x219378;

label_0x219338: ;
    if (!g_data_0x88b528) goto label_0x219354;
    r79 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, g_data_0x88b510));
    if ((r79 & 1)) goto label_0x219364;

label_0x219354: ;
    if (!(6 - 1)) goto label_0x219378;
    goto label_0x219338;

label_0x219364: ;
    r80 = DYCallSDK(sel_registerName, g_data_0x88b538);
    r81 = hook_or_fn_0x21a278(v8[0], r80);
    if ((0 + 1) < r2) goto label_0x218d44;
    goto label_0x2193d4;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;
    goto label_0x2193c0;

label_0x2193c0: ;
    if (w1 != 1) goto label_0x219404;
    r82 = DYCallSDK(objc_begin_catch);
    r83 = DYCallSDK(objc_end_catch, r82);
    goto label_0x21937c;
    r84 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1a0, 16);
    if (r84) goto label_0x218d2c;
    if (stack_chk_guard != r84) goto label_0x219400;
    return r1;

label_0x219400: ;

label_0x219404: ;
    r85 = __Unwind_Resume();

label_0x218f5c: ;
label_0x218f60: ;
label_0x218f68: ;
label_0x218f84: ;
label_0x218f88: ;
label_0x218f90: ;
label_0x219020: ;
label_0x21905c: ;
label_0x219060: ;
label_0x2191a4: ;
label_0x2191a8: ;
label_0x2191b4: ;
label_0x219264: ;
label_0x219318: ;
label_0x219378: ;
label_0x21937c: ;
label_0x2193d4: ;
label_0x2193e8: ;
    return (DYVal)DYVal();
}

// [0x219408..0x2194e8] // Refs: NSMethodSignature
DYVal hook_or_fn_0x219408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x2194cc;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2194cc;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r2);
    r4 = DYCallSDK(strlen, arg3, arg1, r2, arg3);
    r5 = DYMsg(r3, @selector(numberOfArguments));
    if (r5 != (r4 + 2)) goto label_0x2194d4;
    r6 = DYMsg(r3, @selector(methodReturnType));
    if (r5 != (r4 + 2)) goto label_0x2194d4;
    if (!r4) goto label_0x2194c4;
    r7 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r7)) == (*DYVal(arg3))) goto label_0x2194b4;
    if ((*DYVal(r7)) != 0x63) goto label_0x2194d8;
    if ((*DYVal(arg3)) != 0x42) goto label_0x2194d8;

label_0x2194b4: ;
    if ((r4 - 1)) goto label_0x219484;

label_0x2194c4: ;
    goto label_0x2194d8;

label_0x2194cc: ;
    goto label_0x2194dc;

label_0x2194d4: ;

label_0x2194dc: ;
    return 0;

label_0x219484: ;
label_0x2194d8: ;
    return (DYVal)DYVal();
}

// [0x2194e8..0x219630]
DYVal hook_or_fn_0x2194e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEProfileSocialStatisticPraiseComponent");
    if (!(r3 & 1)) goto label_0x219534;
    goto label_0x219610;

label_0x219534: ;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"AWEProfileSocialStatisticFansComponent");
    if (!(r4 & 1)) goto label_0x219550;
    goto label_0x219610;

label_0x219550: ;
    r5 = DYMsg(r2, @selector(isEqualToString:), @"AWEProfileSocialStatisticFollowComponent");
    if (!(r5 & 1)) goto label_0x21956c;
    goto label_0x219610;

label_0x21956c: ;
    r6 = DYMsg(r2, @selector(isEqualToString:), @"AWEProfileSocialStatisticMutualComponent");
    if (!(r6 & 1)) goto label_0x219588;
    goto label_0x219610;

label_0x219588: ;
    r7 = DYMsg(r2, @selector(isEqualToString:), @"AWEProfileSocialStatisticFriendComponent");
    if (!r7) goto label_0x21960c;
    r8 = DYMsg(@[@"title", @"name", @"text"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r8) goto label_0x21960c;

label_0x2195c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2195d8;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"title", @"name", @"text"]);
    r10 = hook_or_fn_0x190d78(arg1, (*DYVal(v8))[0]);
    r11 = DYMsg(r10, @selector(isEqual:), @"互关");
    if ((r11 & 1)) goto label_0x219610;
    if ((0 + 1) < r8) goto label_0x2195cc;
    r12 = DYMsg(@[@"title", @"name", @"text"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x2195c8;

label_0x21960c: ;
    if (stack_chk_guard != v8) goto label_0x21962c;
    return 0;

label_0x21962c: ;

label_0x2195cc: ;
label_0x2195d8: ;
label_0x219610: ;
    return (DYVal)DYVal();
}

// [0x219630..0x21977c]
DYVal hook_or_fn_0x219630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5;
    r1 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"p_itemForItemId:", arg1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(class));
    r4 = hook_or_fn_0x219408(r3, r2, 64, "q");
    if (!r4) goto label_0x2196a0;
    r5 = DYMsg(arg0, r2, arg3);
    goto label_0x2196a4;

label_0x2196a0: ;
    r6 = hook_or_fn_0x2194e8(v5, 0);
    if (!r6) goto label_0x219724;
    r7 = hook_or_fn_0x190d78(v5, @"context");
    r8 = hook_or_fn_0x21b158(r7, @"context");
    r9 = hook_or_fn_0x21b228(r6, r8);
    if (!r9) goto label_0x21972c;
    r10 = DYMsg(r9, @selector(stringValue));
    goto label_0x219734;

label_0x219724: ;

label_0x21972c: ;

label_0x219734: ;
    r11 = (g_data_0x88e200)(arg0, arg1, arg2, arg3);
    if ((1 & 1)) goto label_0x219754;
    r12 = hook_or_fn_0x21b390(arg0, v4, arg2, arg3);
    return arg0;

label_0x2196a4: ;
label_0x219754: ;
    return (DYVal)DYVal();
}

// [0x21977c..0x219f24] // Refs: AWECommentContainerViewController, DY778StatsCommentLabelState, NSMutableArray, NSNumber
DYVal hook_or_fn_0x21977c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, tmp45;
    DYVal local_0x48;
    DYVal v1, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x219e8c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be3a, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if ((r3 & 1)) goto label_0x219e8c;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be3a, kCFBooleanTrue, 1);

label_0x2197f0: ;
    if (!arg0) goto label_0x2198a0;
    if (0 > 39) goto label_0x2198a0;
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x219864;
    if (!arg0) goto label_0x219860;

label_0x219824: ;
    if (0 >= 12) goto label_0x219860;
    if (!DYCallSDK(NSClassFromString, @"AWECommentContainerViewController")) goto label_0x21983c;
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWECommentContainerViewController"));
    if ((r7 & 1)) goto label_0x219888;

label_0x21983c: ;
    r8 = DYMsg(arg0, @selector(parentViewController));
    if (r8) goto label_0x219824;

label_0x219864: ;
    r9 = DYMsg(arg0, @selector(nextResponder));
    goto label_0x2197f0;

label_0x219888: ;
    r10 = hook_or_fn_0x219f24(r9);

label_0x2198a0: ;
    r11 = hook_or_fn_0x21adb4(v1);
    r12 = hook_or_fn_0x190d78(v1, @"itemID");
    r13 = hook_or_fn_0x191d50(r12, @"itemID");
    r14 = hook_or_fn_0x21a850(v1, @"commentCount");
    r15 = DYMsg(arg0, @selector(subviews));
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r15);
    r17 = DYMsg(r16, @selector(count));
    if (0 >= r17) goto label_0x219e5c;
    if (0 >= 32) goto label_0x219e5c;
    r18 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, 0);
    if (!(r20 & 1)) goto label_0x219a1c;
    r21 = DYCallSDK(objc_getAssociatedObject, r18, 0x88be3b, 0);
    if (!r21) goto label_0x219a44;
    r22 = DYMsg(r18, @selector(text));
    r23 = DYMsg(r21, @selector(appliedText));
    r24 = DYMsg(r22, @selector(isEqualToString:), r23);
    r25 = DYMsg(r21, @selector(owner));
    r26 = DYMsg(r25, @selector(isEqualToString:), r11);
    if (!r26) goto label_0x219a50;
    r27 = DYMsg(r21, @selector(videoID));
    r28 = DYMsg(r27, @selector(isEqualToString:), r13);
    goto label_0x219a54;
    r29 = DYMsg(r25, @selector(count));
    if (r29 > 31) goto label_0x219e40;
    r30 = DYMsg(r18, @selector(subviews));
    r31 = DYMsg(r25, @selector(addObjectsFromArray:), r30);
    goto label_0x219e3c;

label_0x219a44: ;
    goto label_0x219a58;

label_0x219a50: ;

label_0x219a58: ;
    if (!r14) goto label_0x219aa8;
    if (!((0 + 1) & 1)) goto label_0x219aa8;
    if (r14 != 1) goto label_0x219cd0;
    r32 = DYMsg(r21, @selector(rawText));
    r33 = DYMsg(r21, @selector(rawAttributed));
    goto label_0x219cf4;

label_0x219aa8: ;
    r34 = DYMsg(r18, @selector(text));
    r35 = hook_or_fn_0x21afac(r34);
    if (((0 + 1) & 1)) goto label_0x219b7c;
    r36 = DYMsg(r11, @selector(length));
    if (!r36) goto label_0x219b7c;
    r37 = DYMsg(r13, @selector(length));
    if (!r37) goto label_0x219b80;
    if (!g_data_0x88e258) goto label_0x219b80;
    if (r35 == 9223372036854775807) goto label_0x219b80;
    r38 = (g_data_0x88e258)(r37);
    r39 = hook_or_fn_0x190d78(r38, @"commentCount");
    r40 = hook_or_fn_0x217860(r39, @"commentCount");
    r41 = DYMsg(r40, @selector(UTF8String));
    r42 = hook_or_fn_0x21ae9c(r41, &local_0x48);
    if (r42 != 1) goto label_0x219e4c;
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    r44 = DYMsg(r43, @selector(stringValue));
    goto label_0x219e50;

label_0x219b7c: ;

label_0x219b80: ;
    tmp45 = (0x219bb4 + (DYVal(0x5c22b4)[((1 != 0) ? ((1 == 0) ? ((0 != 0) ? 2 : (2 + 1)) : (0 + 1)) : 0)] << 2));
    return (tmp45)();
    r46 = DYMsg(r21, @selector(rawAttributed));
    if (!r46) goto label_0x219c88;
    r47 = DYMsg(r21, @selector(rawAttributed));
    r48 = DYMsg(r18, @selector(setAttributedText:), r47);
    goto label_0x219ca0;
    r49 = DYMsg(r18, @selector(attributedText));
    if (!r49) goto label_0x219c50;
    r50 = DYMsg(r49, @selector(string));
    r51 = DYMsg(r18, @selector(text));
    r52 = DYMsg(r50, @selector(isEqualToString:), r51);
    if (!r52) goto label_0x219c50;
    r53 = DYMsg(r49, @selector(mutableCopy));
    r54 = DYMsg(r53, @selector(replaceCharactersInRange:withString:), r35, v1);
    r55 = DYMsg(r18, @selector(setAttributedText:), r53);
    goto label_0x219c80;

label_0x219c50: ;
    r56 = DYMsg(r18, @selector(text));
    r57 = DYMsg(r56, @selector(stringByReplacingCharactersInRange:withString:), r35, v1);
    r58 = DYMsg(r18, @selector(setText:), r57);
    goto label_0x219ca0;

label_0x219c88: ;
    r59 = DYMsg(r21, @selector(rawText));
    r60 = DYMsg(r18, @selector(setText:), r59);
    r61 = DYCallSDK(objc_setAssociatedObject, r18, 0x88be3b, 0, 1);
    if (!v8) goto label_0x219e3c;

label_0x219cd0: ;
    r62 = DYMsg(r18, @selector(text));
    r63 = DYMsg(r18, @selector(attributedText));

label_0x219cf4: ;
    r64 = hook_or_fn_0x21afac(r62);
    if (r64 == 9223372036854775807) goto label_0x219e24;
    r65 = DYMsg(r14, @selector(stringValue));
    r66 = DYMsg(r62, @selector(stringByReplacingCharactersInRange:withString:), r64, v1);
    if (!(((0 == 0) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x219d50;
    goto label_0x219d84;

label_0x219d50: ;
    r67 = DYMsg(objc_getClass("DY778StatsCommentLabelState"), @selector(new));
    r68 = DYMsg(r67, @selector(setOwner:), r11);
    r69 = DYMsg(r67, @selector(setVideoID:), r13);
    r70 = DYMsg(r67, @selector(setRawText:), r62);
    r71 = DYMsg(r67, @selector(setRawAttributed:), r63);
    r72 = DYMsg(r67, @selector(setAppliedText:), r66);
    r73 = DYCallSDK(objc_setAssociatedObject, r18, 0x88be3b, r67, 1);
    r74 = DYMsg(r18, @selector(text));
    r75 = DYMsg(r74, @selector(isEqualToString:), r66);
    if ((r75 & 1)) goto label_0x219e1c;
    if (!r63) goto label_0x219e14;
    r76 = DYMsg(r63, @selector(string));
    r77 = DYMsg(r76, @selector(isEqualToString:), r62);
    if (!r77) goto label_0x219e14;
    r78 = DYMsg(r63, @selector(mutableCopy));
    r79 = DYMsg(r14, @selector(stringValue));
    r80 = DYMsg(r78, @selector(replaceCharactersInRange:withString:), r64, v1);
    r81 = DYMsg(r18, @selector(setAttributedText:), r78);
    goto label_0x219e1c;

label_0x219e14: ;
    r82 = DYMsg(r18, @selector(setText:), r66);
    goto label_0x21994c;

label_0x219e4c: ;
    goto label_0x219b80;

label_0x219e74: ;
    r83 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be3a, 0, 1);
    if (0) goto label_0x219e98;

label_0x219e8c: ;
    return arg0;

label_0x219e98: ;
    r84 = DYCallSDK(objc_exception_rethrow);
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219eb8;
    if (!0) goto label_0x219ebc;

label_0x219eb8: ;
    r85 = DYCallSDK(objc_end_catch);
    r86 = __Unwind_Resume(r84);
    r87 = DYCallSDK(objc_terminate, r86);
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;
    goto label_0x219f18;

label_0x219f18: ;
    r88 = DYCallSDK(objc_begin_catch);
    goto label_0x219e74;

label_0x219860: ;
label_0x21994c: ;
label_0x219a1c: ;
label_0x219a54: ;
label_0x219c80: ;
label_0x219ca0: ;
label_0x219d84: ;
label_0x219e1c: ;
label_0x219e24: ;
label_0x219e3c: ;
label_0x219e40: ;
label_0x219e50: ;
label_0x219e5c: ;
label_0x219ebc: ;
    return (DYVal)DYVal();
}

// [0x219f24..0x21a078] // Refs: AWEAwemeModel
DYVal hook_or_fn_0x219f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x219f5c;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEAwemeModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x219f5c;
    goto label_0x21a05c;
    r2 = DYMsg(@[@"model", @"awemeModel", @"data"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r2) goto label_0x219fcc;

label_0x219f7c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x219f8c;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"model", @"awemeModel", @"data"]);

label_0x219f8c: ;
    r4 = hook_or_fn_0x190d78(arg0, v8[0]);
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x219fb4;
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"AWEAwemeModel"));
    if ((r5 & 1)) goto label_0x21a05c;
    if ((0 + 1) < r2) goto label_0x219f80;
    r6 = DYMsg(@[@"model", @"awemeModel", @"data"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r6) goto label_0x219f7c;
    r7 = DYMsg(@[@"viewModel", @"element"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x21a058;

label_0x219ff4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x21a004;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"viewModel", @"element"]);
    r9 = hook_or_fn_0x190d78(arg0, (*DYVal(v8))[0]);
    r10 = hook_or_fn_0x190d78(r9, @"model");
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x21a03c;
    r11 = DYCallSDK(objc_opt_isKindOfClass, r10, DYCallSDK(NSClassFromString, @"AWEAwemeModel"));
    if ((r11 & 1)) goto label_0x21a05c;
    if ((0 + 1) < r7) goto label_0x219ff8;
    r12 = DYMsg(@[@"viewModel", @"element"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r12) goto label_0x219ff4;

label_0x21a058: ;
    if (stack_chk_guard != v8) goto label_0x21a074;
    return 0;

label_0x21a074: ;

label_0x219f5c: ;
label_0x219f80: ;
label_0x219fb4: ;
label_0x219fcc: ;
label_0x219ff8: ;
label_0x21a004: ;
label_0x21a03c: ;
label_0x21a05c: ;
    return (DYVal)DYVal();
}

// [0x21a078..0x21a138] // Refs: NSThread
DYVal hook_or_fn_0x21a078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x21a5dc(arg3, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r3 & 1)) goto label_0x21a0f0;
    r4 = hook_or_fn_0x21a850(arg3, @"playCount", arg2, arg3);
    if (!r4) goto label_0x21a0f8;
    r5 = DYMsg(r4, @selector(stringValue));
    goto label_0x21a100;

label_0x21a0f0: ;

label_0x21a0f8: ;
    r6 = (g_data_0x88e228)(arg0, arg1, arg2, arg3);
    if ((1 & 1)) goto label_0x21a120;
    return r6;

label_0x21a100: ;
label_0x21a120: ;
    return (DYVal)DYVal();
}

// [0x21a138..0x21a1f8]
DYVal hook_or_fn_0x21a138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    return (g_data_0x88b6d8)(0x88b6d8, arg1, arg2, arg3);
    g_data_0x88b6d8 = &local_0x38;
    r2 = hook_or_fn_0x21ab00(arg2, &local_0x0, arg2, arg3);
    g_data_0x88b6d8 = g_data_0x88b6d8;
    return arg0;
    r3 = DYCallSDK(objc_begin_catch, arg0, &local_0x0, arg2, arg3);
    g_data_0x88b6d8 = g_data_0x88b6d8;
    r4 = DYCallSDK(objc_exception_rethrow, r3, &local_0x0, arg2, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, &local_0x0, arg2, arg3);
    r6 = __Unwind_Resume(r4, &local_0x0, arg2, arg3);
    r7 = DYCallSDK(objc_terminate, r6, &local_0x0, arg2, arg3);
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778StatsVideoController

@implementation DY778StatsVideoController

// [0x217dec..0x217e20]
- (void)viewDidLoad {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"此作品的显示数字");
    return;
}

// [0x217e20..0x217eb0]
- (BOOL)accountIsCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(sessionInvalidated));
    r2 = hook_or_fn_0x191df0(r1);
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = DYMsg(self, @selector(accountID));
    r5 = DYMsg(r4, @selector(UTF8String));
    if (!(r1 & 1)) goto label_0x217e7c;
    goto label_0x217e94;
    r6 = hook_or_fn_0x218c3c(1, r3, r2);
    if ((r6 & 1)) goto label_0x217e9c;
    r7 = DYMsg(self, @selector(setSessionInvalidated:), 1);

label_0x217e9c: ;
    r8 = DYMsg(self, @selector(sessionInvalidated));
    return r8;

label_0x217e7c: ;
label_0x217e94: ;
    return (BOOL)DYVal();
}

// [0x217eb0..0x217f8c]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    if ((r1 & 1)) goto label_0x217f64;
    r2 = DYMsg(self, @selector(presentedViewController));
    r3 = DYMsg(objc_getClass("UIAlertController"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x217f64;
    r5 = DYMsg(self, @selector(presentedViewController));
    r6 = DYMsg(r5, @selector(textFields));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r7) goto label_0x217f58;

label_0x217f2c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x217f3c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(setText:), 0);
    if ((0 + 1) < r7) goto label_0x217f30;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r10) goto label_0x217f2c;
    r11 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 0, 0);

label_0x217f64: ;
    r12 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoController")), @selector(refresh));
    if (stack_chk_guard != @selector(realignDockTools)) goto label_0x217f88;
    return;

label_0x217f88: ;

label_0x217f30: ;
label_0x217f3c: ;
label_0x217f58: ;
    return;
}

// [0x217f8c..0x217fcc]
- (void)updateTheme {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778StatsVideoController")), @selector(updateTheme));
    r2 = DYMsg(self, @selector(isViewLoaded));
    if (!r2) goto label_0x217fc4;
    r3 = DYMsg(self, @selector(accountIsCurrent));
    if ((r3 & 1)) goto label_0x217fc4;
    r4 = DYMsg(self, @selector(refresh));

label_0x217fc4: ;
    return;
}

// [0x217fcc..0x218048]
- (BOOL)validate {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    if (!(r1 & 1)) goto label_0x218020;
    r2 = DYMsg(self, @selector(accountID));
    r3 = DYMsg(self, @selector(sourceGuard));
    r4 = hook_or_fn_0x217684(self, r2, r3);
    goto label_0x218040;
    r5 = DYMsg(r4, @selector(refresh));
    r6 = hook_or_fn_0x192f04(r4, @"账号信息已变化", @"此编辑页已失效，请返回后重新打开当前账号的作品。");

label_0x218040: ;
    return v0;

label_0x218020: ;
    return (BOOL)DYVal();
}

// [0x218048..0x218064]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    return ((r1 != 0) ? 3 : (0 + 1));
}

// [0x218064..0x2180a0]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    return ((numberOfRowsInSection != 1) ? ((numberOfRowsInSection == 1) ? DYVal(5 ) : DYVal(2)) : (0 + 1));
}

// [0x2180a0..0x218110]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    if (titleForHeaderInSection != 1) goto label_0x218104;
    if (!r1) goto label_0x218104;
    r2 = DYMsg(self, @selector(accountID));
    r3 = DYMsg(self, @selector(videoID));
    r4 = hook_or_fn_0x218968(r2, r3, tableView, titleForHeaderInSection);

label_0x218104: ;
    return r4;
}

// [0x218110..0x21815c]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal r1, tmp2, tmp3;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    tmp2 = ((titleForFooterInSection == 1) ? DYVal(@"单独设置优先于通用值。留空跟随通用设置；修改任一项会启用此作品的自定义数字。数字仅在原生已有的位置显示。" ) : DYVal(@"“跟随通用设置”会删除此作品的单独配置；“恢复原始数字”还会让此作品忽略通用值。"));
    tmp3 = ((r1 != 0) ? ((titleForFooterInSection == 0) ? DYVal(@"开启后，此作品直接显示真实数字，忽略单独设置及通用值。其他作品不受影响。" ) : DYVal(tmp2)) : 0);
    return tmp3;
}

// [0x21815c..0x218408]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    r1 = DYMsg(self, @selector(accountIsCurrent));
    if (!(r1 & 1)) goto label_0x21821c;
    r2 = DYMsg(self, @selector(accountID));
    r3 = DYMsg(self, @selector(videoID));
    r4 = hook_or_fn_0x2177c4(r2, r3, tableView, cellForRowAtIndexPath);
    r5 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r5) goto label_0x218250;
    r6 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r6 != 2) goto label_0x2182e4;
    r7 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r8 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r9 = hook_or_fn_0x316648(((r7 == 0) ? DYVal(@"跟随通用设置" ) : DYVal(@"清除并恢复原始数字")), 0, ((r8 == 0) ? DYVal(@"arrow.uturn.backward" ) : DYVal(@"arrow.counterclockwise")), 0);
    goto label_0x2183f4;

label_0x21821c: ;
    r10 = hook_or_fn_0x316648(@"账号信息已变化", @"请返回后重新打开当前账号的作品。", @"person.crop.circle", 0);
    r11 = DYMsg(r10, @selector(setSelectionStyle:), 0);
    goto label_0x2183f8;

label_0x218250: ;
    r12 = hook_or_fn_0x316648(@"此作品使用原始数字", 0, @"arrow.counterclockwise", 0);
    r13 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r15 = DYMsg(r13, @selector(setOnTintColor:), r14);
    r16 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"original");
    r17 = hook_or_fn_0x21aaa8(r16, 0, @"original", 0);
    r18 = DYMsg(r13, @selector(setOn:), r17);
    r19 = DYMsg(r13, @selector(addTarget:action:forControlEvents:), ((r7 == 0) ? DYVal(@"跟随通用设置" ) : DYVal(@"清除并恢复原始数字")), @selector(originalChanged:), 0x1000);
    r20 = DYMsg(r12, @selector(setAccessoryView:), r13);
    r21 = DYMsg(r12, @selector(setSelectionStyle:), 0);
    goto label_0x2183f0;
    r22 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r23 = DYMsg(@[@"diggCount", @"commentCount", @"favoriteCount", @"shareCount", @"playCount"], @selector(objectAtIndexedSubscript:), r22);
    r24 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"values");
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, @"values", @selector(originalChanged:));
    if (!(r26 & 1)) goto label_0x218350;
    r27 = DYMsg(r24, @selector(objectForKeyedSubscript:), r23);
    r28 = hook_or_fn_0x217860(r27, r25, r23, @selector(originalChanged:));
    goto label_0x218354;

label_0x218350: ;
    r29 = DYMsg(0, @selector(length));
    r30 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"original");
    r31 = hook_or_fn_0x21aaa8(r30, @"original");
    if (!r31) goto label_0x2183b0;
    r32 = DYMsg(((r29 == 0) ? DYVal(@"跟随通用设置" ) : DYVal(0)), @selector(stringByAppendingString:), @" · 当前显示原值");

label_0x2183b0: ;
    r33 = hook_or_fn_0x21723c(r23);
    r34 = hook_or_fn_0x316648(r33, r32, 0, 1);

label_0x2183f0: ;
    return r34;

label_0x2182e4: ;
label_0x218354: ;
label_0x2183f4: ;
label_0x2183f8: ;
    return (id)DYVal();
}

// [0x218408..0x21853c]
- (void)originalChanged:(id)originalChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(validate));
    if (!(r1 & 1)) goto label_0x21852c;
    r2 = DYMsg(self, @selector(accountID));
    r3 = DYMsg(self, @selector(videoID));
    r4 = hook_or_fn_0x2177c4(r2, r3, originalChanged);
    r5 = DYMsg(r4, @selector(mutableCopy));
    r6 = DYMsg(originalChanged, @selector(isOn));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r7, @"original");
    r9 = DYMsg(self, @selector(accountID));
    r10 = DYMsg(self, @selector(videoID));
    r11 = hook_or_fn_0x218968(r9, r10, r7, @"original");
    r12 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r11, @"title");
    r13 = DYMsg(self, @selector(accountID));
    r14 = DYMsg(self, @selector(videoID));
    r15 = hook_or_fn_0x218a54(r13, r14, r5, @"title");
    r16 = DYMsg(self, @selector(refresh));
    goto label_0x218530;
    r17 = DYMsg(self, @selector(refresh));

label_0x218530: ;
    return;

label_0x21852c: ;
    return;
}

// [0x21853c..0x218724]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r2) goto label_0x2186fc;
    r3 = DYMsg(self, @selector(validate));
    if (!r3) goto label_0x2186fc;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r4 != 1) goto label_0x21867c;
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r6 = DYMsg(@[@"diggCount", @"commentCount", @"favoriteCount", @"shareCount", @"playCount"], @selector(objectAtIndexedSubscript:), r5);
    *(v29 - 0x70) = /* weak */ self;
    r7 = DYMsg(self, @selector(accountID));
    r8 = DYMsg(self, @selector(videoID));
    r9 = hook_or_fn_0x21723c(r6, (v29 - 0x70), r5, 1);
    r10 = hook_or_fn_0x217280(self, r7, @"video", r8);
    goto label_0x2186fc;
    r11 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r12 = hook_or_fn_0x192fe4(self, ((r11 == 1) ? DYVal(@"此作品恢复原始数字？" ) : DYVal(@"此作品跟随通用设置？")), ((r11 == 1) ? DYVal(@"将清除此作品的单独数字，并忽略通用值，恢复真实显示。" ) : DYVal(@"将删除此作品的单独配置，改用通用值；未设置通用值的项目显示原值。")), ((r11 == 1) ? DYVal(@"恢复原始数字" ) : DYVal(@"跟随通用设置")));
    return;
    goto label_0x218718;
    r13 = __Unwind_Resume((&local_0x30 + 0x20), ((r11 == 1) ? DYVal(@"此作品恢复原始数字？" ) : DYVal(@"此作品跟随通用设置？")), ((r11 == 1) ? DYVal(@"将清除此作品的单独数字，并忽略通用值，恢复真实显示。" ) : DYVal(@"将删除此作品的单独配置，改用通用值；未设置通用值的项目显示原值。")), ((r11 == 1) ? DYVal(@"恢复原始数字" ) : DYVal(@"跟随通用设置")));

label_0x21867c: ;
label_0x2186fc: ;
label_0x218718: ;
    return;
}

// [0x218724..0x218730]
- (id)accountID {
    return self->_accountID;
}

// [0x218730..0x21873c]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x21873c..0x218748]
- (id)videoID {
    return self->_videoID;
}

// [0x218748..0x218754]
- (void)setVideoID:(id)videoID {
    self->_videoID = videoID;
    return;
}

// [0x218754..0x218760]
- (id /* block */)sourceGuard {
    return self->_sourceGuard;
}

// [0x218760..0x21876c]
- (void)setSourceGuard:(id /* block */)sourceGuard {
    self->_sourceGuard = sourceGuard;
    return;
}

// [0x21876c..0x218778]
- (BOOL)sessionInvalidated {
    return self->_sessionInvalidated;
}

// [0x218778..0x218784]
- (void)setSessionInvalidated:(BOOL)sessionInvalidated {
    self->_sessionInvalidated = sessionInvalidated;
    return;
}


@end
