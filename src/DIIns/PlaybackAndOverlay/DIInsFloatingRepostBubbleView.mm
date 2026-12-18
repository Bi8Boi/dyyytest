// ============================================================================
//  DIInsFloatingRepostBubbleView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsFloatingRepostBubbleView : UIView
//  Layout    : Binary Class @ 0x888888 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 26 methods, 13 helper/hook funcs
//  Class Refs: AWEUserService, CABasicAnimation, CAMediaTimingFunction, DIInsRepostComposerOverlay, DIInsThoughtBubbleView, NSArray, NSCharacterSet, NSHashTable (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x444d14..0x444d60]
DYVal hook_or_fn_0x444d14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890390 != -1) goto label_0x444d48;

label_0x444d30: ;
    return g_data_0x890388;

label_0x444d48: ;
    r1 = DYCallSDK(dispatch_once, 0x890390, __global_block_0x448fe4);
    goto label_0x444d30;
    return (DYVal)DYVal();
}

// [0x444d60..0x444dac]
DYVal hook_or_fn_0x444d60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8903a0 != -1) goto label_0x444d94;

label_0x444d7c: ;
    return g_data_0x890398;

label_0x444d94: ;
    r1 = DYCallSDK(dispatch_once, 0x8903a0, __global_block_0x448fb0);
    goto label_0x444d7c;
    return (DYVal)DYVal();
}

// [0x444dac..0x444df8]
DYVal hook_or_fn_0x444dac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8903b0 != -1) goto label_0x444de0;

label_0x444dc8: ;
    return g_data_0x8903a8;

label_0x444de0: ;
    r1 = DYCallSDK(dispatch_once, 0x8903b0, __global_block_0x448f7c);
    goto label_0x444dc8;
    return (DYVal)DYVal();
}

// [0x444df8..0x444e20]
DYVal hook_or_fn_0x444df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x444e20..0x444e6c]
DYVal hook_or_fn_0x444e20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(itemID));
    r2 = hook_or_fn_0x444e6c(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x444e64;
    r3 = DYMsg(arg0[0x20], @selector(setHidden:), 1);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);

label_0x444e64: ;
    return v0;
}

// [0x444e6c..0x444eb4]
DYVal hook_or_fn_0x444e6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x444ea0;
    r2 = hook_or_fn_0x444d14(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsObject:), arg0);
    goto label_0x444ea4;

label_0x444ea0: ;
    return 0;

label_0x444ea4: ;
    return (DYVal)DYVal();
}

// [0x445c44..0x445c98]
DYVal hook_or_fn_0x445c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x445c84;
    r2 = hook_or_fn_0x444d60(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x445c88;

label_0x445c84: ;
    return 0;

label_0x445c88: ;
    return (DYVal)DYVal();
}

// [0x445c98..0x445dd0] // Refs: NSCharacterSet
DYVal hook_or_fn_0x445c98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x445cc4;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 <= 12) goto label_0x445ccc;

label_0x445cc4: ;
    goto label_0x445da4;

label_0x445ccc: ;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x445d88;
    r6 = DYMsg(r4, @selector(length));
    r7 = DYMsg(r4, @selector(enumerateSubstringsInRange:options:usingBlock:), 0, r6, 2);
    if (g_data_0x445ed8 != 1) goto label_0x445d90;
    goto label_0x445d94;

label_0x445d88: ;
    goto label_0x445da0;

label_0x445d90: ;
    r8 = __Block_object_dispose(&local_0x30, 8);
    r9 = __Block_object_dispose((v29 - 0x40), 8);
    return 0;
    r10 = __Block_object_dispose(&local_0x30, 8);
    r11 = __Block_object_dispose((v29 - 0x40), 8);
    r12 = __Unwind_Resume(0, 8);

label_0x445d94: ;
label_0x445da0: ;
label_0x445da4: ;
    return (DYVal)DYVal();
}

// [0x445dd0..0x445e90]
DYVal hook_or_fn_0x445dd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x445e20;
    r2 = hook_or_fn_0x444dac(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x445e3c;
    goto label_0x445e7c;

label_0x445e20: ;
    r5 = DYMsg(@[@"分享表情...", @"标记好友...", @"添加想法...", @"分享想法..."], @selector(firstObject));
    goto label_0x445e80;

label_0x445e3c: ;
    r6 = DYMsg(@[@"分享表情...", @"标记好友...", @"添加想法...", @"分享想法..."], @selector(count));
    r7 = DYCallSDK(arc4random_uniform, r6);
    r8 = DYMsg(@[@"分享表情...", @"标记好友...", @"添加想法...", @"分享想法..."], @selector(objectAtIndexedSubscript:), r7);
    r9 = hook_or_fn_0x444dac(r8, r7);
    r10 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r8, arg0);
    return r8;

label_0x445e7c: ;
label_0x445e80: ;
    return (DYVal)DYVal();
}

// [0x445e90..0x445ec0]
DYVal hook_or_fn_0x445e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(bubbleView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x445ec0..0x445f08]
DYVal hook_or_fn_0x445ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal cond, v0, v6;
    *(arg0[0x20][0x8] + 0x18) = (arg0[0x20][0x8][0x18] + 1);
    r1 = DYMsg(arg1, @selector(characterAtIndex:), 0);
    if (cond != 0) goto label_0x445f00;
    *(arg0[0x28][0x8] + 0x18) = 0;
    *v6 = 1;

label_0x445f00: ;
    return v0;
}

// [0x445f08..0x445f44]
DYVal hook_or_fn_0x445f08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!g_data_0x890350) goto label_0x445f28;
    goto label_0x445f38;

label_0x445f28: ;
    r1 = hook_or_fn_0x446690();

label_0x445f38: ;
    return r1;
}

// [0x445f44..0x446634] // Refs: AWEUserService, NSArray, NSString, NSURL
DYVal hook_or_fn_0x445f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x120, local_0x160, local_0x1e8, local_0x268, local_0x38, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, v9, w1;
    if (!g_data_0x890350) goto label_0x445f7c;
    if (!arg0) goto label_0x4465f0;
    return (arg0[0x10])(arg0, g_data_0x890350, arg2, arg3);
    goto label_0x4465f0;

label_0x445f7c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x446068;
    r1 = DYCallSDK(NSSelectorFromString, @"sharedService");
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r1);
    if (!(r2 & 1)) goto label_0x446068;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r1, v2);
    r4 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", r1);
    if (!r3) goto label_0x445ff8;
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4);
    if (!(r5 & 1)) goto label_0x445ff8;
    r6 = DYMsg(r3, r4, v2);
    if (!r6) goto label_0x445ff8;
    goto label_0x4462d0;

label_0x445ff8: ;
    r7 = hook_or_fn_0x446634(r3, @"serviceImp");
    if (!r7) goto label_0x446050;
    r8 = DYCallSDK(objc_opt_respondsToSelector, r7, r4);
    if (!(r8 & 1)) goto label_0x446050;
    r9 = DYMsg(r7, r4, v2);
    if (!r9) goto label_0x446044;

label_0x446044: ;
    goto label_0x446058;

label_0x446050: ;
    if (!1) goto label_0x4462d0;
    r10 = DYMsg(@[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe8), 16);
    if (!r10) goto label_0x4462c4;

label_0x4460a0: ;
    if ((*DYVal(v8)) == v9) goto label_0x4460bc;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter"]);

label_0x4460bc: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x44628c;
    r12 = DYMsg(@[@"currentLoginUser", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x268, 16);
    if (!r12) goto label_0x446158;

label_0x4460ec: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x4460fc;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser"]);

label_0x4460fc: ;
    r14 = DYCallSDK(NSSelectorFromString, v8[0]);
    r15 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r14);
    if (!(r15 & 1)) goto label_0x446128;
    r16 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r14, v2);
    if (r16) goto label_0x4462d0;
    if ((0 + 1) < r12) goto label_0x4460f0;
    goto label_0x446148;
    if (r14 != 1) goto label_0x446630;
    r17 = DYCallSDK(objc_begin_catch, r16, r14);
    r18 = DYCallSDK(objc_end_catch, r17, r14);
    goto label_0x446128;
    r19 = DYMsg(@[@"currentLoginUser", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x268, 16);
    if (r19) goto label_0x4460ec;

label_0x446158: ;
    r20 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultManager", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e8, 16);
    if (!r20) goto label_0x44628c;

label_0x446184: ;

label_0x446188: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x4461a0;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultManager", @"sharedManager"]);

label_0x4461a0: ;
    r22 = DYCallSDK(NSSelectorFromString, v8[0]);
    r23 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r22);
    if (!(r23 & 1)) goto label_0x446254;
    r24 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r22, v2);
    if (!r24) goto label_0x446254;
    r25 = DYMsg(@[@"currentLoginUser", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r25) goto label_0x446250;

label_0x4461e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4461f4;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser"]);

label_0x4461f4: ;
    r27 = DYCallSDK(NSSelectorFromString, v8[0]);
    r28 = DYCallSDK(objc_opt_respondsToSelector, r24, r27);
    if (!(r28 & 1)) goto label_0x446220;
    r29 = DYMsg(r24, r27, v2);
    if (r29) goto label_0x4462cc;
    if ((0 + 1) < r25) goto label_0x4461e8;
    goto label_0x446240;
    if (r27 != 1) goto label_0x446630;
    r30 = DYCallSDK(objc_begin_catch, r29, r27);
    r31 = DYCallSDK(objc_end_catch, r30, r27);
    goto label_0x446220;
    r32 = DYMsg(@[@"currentLoginUser", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r32) goto label_0x4461e4;
    if ((0 + 1) < r20) goto label_0x446188;
    goto label_0x446274;
    if (r27 != 1) goto label_0x446630;
    r33 = DYCallSDK(objc_begin_catch, r24, r27, &local_0x60, &local_0x160);
    r34 = DYCallSDK(objc_end_catch, r33, r27, &local_0x60, &local_0x160);
    goto label_0x446254;
    r35 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultManager", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e8, 16);
    if (r35) goto label_0x446184;

label_0x44628c: ;
    if ((0 + 1) < r10) goto label_0x4460a4;
    r36 = DYMsg(@[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe8), 16);
    if (r36) goto label_0x4460a0;

label_0x4462c4: ;
    goto label_0x4462d0;
    if (!v0) goto label_0x4464dc;
    r37 = DYMsg(@[@"avatarMedium", @"avatarLarger", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0xe8), 16);
    if (!r37) goto label_0x4464c8;

label_0x446314: ;
    if ((*DYVal(v8)) == (*DYVal(r37))) goto label_0x446338;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"avatarMedium", @"avatarLarger", @"avatarThumb"]);

label_0x446338: ;
    r39 = hook_or_fn_0x446634(v0, v8[v10]);
    if (!r39) goto label_0x44649c;
    r40 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x268, 16);
    if (!r40) goto label_0x446498;

label_0x446384: ;

label_0x446388: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x4463a0;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x4463a0: ;
    r42 = hook_or_fn_0x446634(r39, v8[0]);
    r43 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x446458;
    r45 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e8, 16);
    if (!r45) goto label_0x446450;

label_0x4463f8: ;

label_0x4463fc: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x44640c;
    r46 = DYCallSDK(objc_enumerationMutation, r42);

label_0x44640c: ;
    r47 = DYMsg(objc_getClass("NSString"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x446434;
    r49 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if (r49) goto label_0x446460;
    if ((0 + 1) < r45) goto label_0x4463fc;
    r50 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e8, 16);
    if (r50) goto label_0x4463f8;

label_0x446450: ;
    goto label_0x44646c;
    goto label_0x446478;
    if (!0) goto label_0x4464d0;
    if ((0 + 1) < r40) goto label_0x446388;
    r51 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x268, 16);
    if (r51) goto label_0x446384;

label_0x44649c: ;
    if ((v10 + 1) < v8) goto label_0x446318;
    r52 = DYMsg(@[@"avatarMedium", @"avatarLarger", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0xe8), 16);
    if (r52) goto label_0x446314;

label_0x4464c8: ;
    goto label_0x4464d4;

label_0x4464d4: ;
    goto label_0x4464e0;

label_0x4464dc: ;

label_0x4464e0: ;
    r53 = DYMsg(0, @selector(length));
    if (!r53) goto label_0x4465b4;
    if (g_data_0x88bf08 != 1) goto label_0x446510;
    r54 = DYMsg(g_data_0x890358, @selector(isEqualToString:), 0);
    if ((r54 & 1)) goto label_0x4465e4;

label_0x446510: ;
    g_data_0x88bf08 = 1;
    r55 = DYMsg(0, @selector(copy));
    g_data_0x890358 = r55;
    r56 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r56) goto label_0x4465dc;
    r57 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r58 = DYMsg(r57, @selector(dataTaskWithURL:completionHandler:), r56, &local_0x38);
    r59 = DYMsg(r58, @selector(resume));
    goto label_0x4465e0;

label_0x4465b4: ;
    if (!arg0) goto label_0x4465e4;
    r60 = hook_or_fn_0x446690();
    r61 = (arg0[0x10])(arg0, r60);
    goto label_0x4465e0;

label_0x4465dc: ;
    *(&local_0x38 + 0xf08) = 0;
    if (stack_chk_guard != v8) goto label_0x446608;
    return arg0;

label_0x446608: ;
    goto label_0x44661c;
    goto label_0x44661c;
    goto label_0x44661c;
    goto label_0x44661c;

label_0x44661c: ;
    if (w1 != 1) goto label_0x446630;
    r62 = DYCallSDK(objc_begin_catch);
    r63 = DYCallSDK(objc_end_catch, r62);
    goto label_0x446068;

label_0x446630: ;
    r64 = __Unwind_Resume();

label_0x446058: ;
label_0x446068: ;
label_0x4460a4: ;
label_0x4460f0: ;
label_0x446128: ;
label_0x446148: ;
label_0x4461e8: ;
label_0x446220: ;
label_0x446240: ;
label_0x446250: ;
label_0x446254: ;
label_0x446274: ;
label_0x4462cc: ;
label_0x4462d0: ;
label_0x446318: ;
label_0x446434: ;
label_0x446458: ;
label_0x446460: ;
label_0x44646c: ;
label_0x446478: ;
label_0x446498: ;
label_0x4464d0: ;
label_0x4465e0: ;
label_0x4465e4: ;
label_0x4465f0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsFloatingRepostBubbleView

@implementation DIInsFloatingRepostBubbleView

// [0x444eb4..0x4451b4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFloatingRepostBubbleView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4451a8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r6 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer = r6;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer, @selector(setClipsToBounds:), 0);
    r10 = DYMsg(r1, @selector(addSubview:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer);
    r11 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView = r11;
    r12 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r13 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r14 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 22);
    r16 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderWidth:), 0.8);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderColor:), r19);
    r22 = hook_or_fn_0x445f08(r18, @selector(initWithFrame:), r19);
    r23 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, @selector(setImage:), r22);
    r24 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer, @selector(addSubview:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView);
    r25 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle = r25;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_avatarView, v3, v4, v5);
    r27 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 11);
    r30 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle, @selector(layer));
    r31 = DYMsg(r30, @selector(setBorderWidth:), 1.6);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r26, v3, v4, v5);
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle, @selector(layer));
    r35 = DYMsg(r34, @selector(setBorderColor:), r33);
    r36 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer, @selector(addSubview:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r38 = hook_or_fn_0x41e798(r37, @selector(initWithFrame:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle);
    r39 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r38);
    ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeIcon = r39;
    r40 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeIcon, @selector(setContentMode:), 1);
    r41 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeCircle, @selector(addSubview:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_badgeIcon);
    r42 = DYMsg(DYMsg(objc_getClass("DIInsThoughtBubbleView"), @selector(alloc)), @selector(initWithLargeMode:), 0);
    ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_bubbleView = r42;
    r43 = DYMsg(((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_floatContainer, @selector(addSubview:), ((DIInsFloatingRepostBubbleView *)(id)DYVal(r1))->_bubbleView);
    r44 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleTap));
    r45 = DYMsg(r1, @selector(addGestureRecognizer:), r44);
    r46 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r47 = DYMsg(r46, @selector(addObserver:selector:name:object:), r1, @selector(handleAvatarUpdated:), @"DIInsCurrentUserAvatarUpdated", 0);
    if (g_data_0x890360) goto label_0x4451a0;
    r48 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x890360 = r48;
    r49 = DYMsg(g_data_0x890360, @selector(addObject:), r1);

label_0x4451a8: ;
    return r1;

label_0x4451a0: ;
    return (id)DYVal();
}

// [0x4451b4..0x445200]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFloatingRepostBubbleView")), @selector(dealloc));
    return;
}

// [0x445200..0x445274]
- (void)handleAvatarUpdated:(id)handleAvatarUpdated {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(handleAvatarUpdated, @selector(object));
    r2 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, handleAvatarUpdated);
    if (!(r3 & 1)) goto label_0x445268;
    r4 = DYMsg(handleAvatarUpdated, @selector(object));
    r5 = DYMsg(self, @selector(avatarView));
    r6 = DYMsg(r5, @selector(setImage:), r4);

label_0x445268: ;
    return;
}

// [0x445274..0x4453f4]
- (void)handleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x28;
    DYVal v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(itemID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4453ec;
    r3 = hook_or_fn_0x45c5d0(r1, v30);
    if (!r3) goto label_0x4452bc;
    r4 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r5 = DYMsg(r4, @selector(impactOccurred));
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    r7 = DYMsg(self, @selector(itemID));
    r8 = DYMsg(self, @selector(interactionVC));
    r9 = DYMsg(r7, @selector(length));
    if (!r9) goto label_0x4453dc;
    r10 = hook_or_fn_0x444e6c(r7, v30, &local_0x28, &local_0x0);
    if (!r10) goto label_0x4453dc;
    r11 = DYMsg(r8, @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(window));
    if (!r12) goto label_0x44536c;
    goto label_0x44537c;

label_0x44536c: ;
    r13 = hook_or_fn_0x446aa0();
    if (!r13) goto label_0x4453d8;
    if (!g_data_0x88bcb0) goto label_0x4453a4;
    r14 = DYMsg(g_data_0x88bcb0, @selector(removeFromSuperview));
    g_data_0x88bcb0 = 0;

label_0x4453a4: ;
    r15 = DYMsg(r13, @selector(bounds));
    r16 = DYMsg(DYMsg(objc_getClass("DIInsRepostComposerOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88bcb0 = r16;
    r17 = DYMsg(r16, @selector(presentInWindow:itemID:), r13, r7);

label_0x4453ec: ;
    return;

label_0x4452bc: ;
label_0x44537c: ;
label_0x4453d8: ;
label_0x4453dc: ;
    return;
}

// [0x4453f4..0x44545c]
- (void)configureForItemID:(id)configureForItemID interactionVC:(id)interactionVC {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(setItemID:), configureForItemID);
    r2 = DYMsg(self, @selector(setInteractionVC:), interactionVC);
    r3 = hook_or_fn_0x445f08(interactionVC, interactionVC, interactionVC);
    r4 = DYMsg(self, @selector(avatarView));
    r5 = DYMsg(r4, @selector(setImage:), r3);
    r6 = hook_or_fn_0x445f44(0, r3, interactionVC);
    DYMsg(self, @selector(refreshContentAnimated:), 0);
    return;
}

// [0x44545c..0x44589c]
- (void)refreshContentAnimated:(BOOL)refreshContentAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x30, local_0x8;
    DYVal v0, v2, v3, v4, v5, v6, v7;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(itemID));
    r2 = hook_or_fn_0x445c44(r1, refreshContentAnimated);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x445524;
    r4 = hook_or_fn_0x445c98(r2, refreshContentAnimated);
    if (!r4) goto label_0x4455c4;
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 18);
    r6 = DYMsg(self, @selector(bubbleView));
    r7 = DYMsg(r6, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setFont:), r5);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x445628;

label_0x445524: ;
    r10 = DYMsg(self, @selector(itemID));
    r11 = hook_or_fn_0x445dd0(r10);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r13 = DYMsg(self, @selector(bubbleView));
    r14 = DYMsg(r13, @selector(textLabel));
    r15 = DYMsg(r14, @selector(setFont:), r12);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r12, v3, v4, v5);
    goto label_0x445630;
    r17 = DYMsg(r16, @selector(systemFontOfSize:weight:), r12, v3);
    r18 = DYMsg(self, @selector(bubbleView));
    r19 = DYMsg(r18, @selector(textLabel));
    r20 = DYMsg(r19, @selector(setFont:), r17);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r17, v3);

label_0x445628: ;

label_0x445630: ;
    r22 = DYMsg(self, @selector(bubbleView));
    r23 = DYMsg(r22, @selector(textLabel));
    r24 = DYMsg(r23, @selector(setTextColor:), v0);
    r25 = DYMsg(self, @selector(bubbleView));
    r26 = DYMsg(r25, @selector(textLabel));
    r27 = DYMsg(r26, @selector(setText:), r2);
    r28 = DYMsg(self, @selector(bubbleView));
    r29 = DYMsg(r28, @selector(textLabel));
    r30 = DYMsg(r29, @selector(sizeThatFits:), r2);
    r31 = DYMsg(self, @selector(setBounds:), r2);
    r32 = DYMsg(self, @selector(bounds));
    r33 = DYMsg(self, @selector(floatContainer));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 75));
    r35 = DYMsg(self, @selector(bubbleView));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 75));
    r37 = DYMsg(self, @selector(avatarView));
    r38 = DYMsg(r37, @selector(setFrame:), CGRectMake(0.0, 31, d2, 75));
    r39 = DYMsg(self, @selector(avatarView));
    r40 = DYMsg(r39, @selector(frame));
    r41 = DYCallSDK(CGRectGetMaxX, r40, r2);
    r42 = DYMsg(self, @selector(avatarView));
    r43 = DYMsg(r42, @selector(frame));
    r44 = DYCallSDK(CGRectGetMaxY, r43, r2);
    r45 = DYMsg(self, @selector(badgeCircle));
    r46 = DYMsg(r45, @selector(setFrame:), CGRectMake(0.0, -20, 22, 22));
    r47 = DYMsg(self, @selector(badgeIcon));
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake(4.5, 4.5, 13, 13));
    if (!refreshContentAnimated) goto label_0x445870;
    r49 = DYCallSDK(CGAffineTransformMakeScale, r47, r2);
    r50 = DYMsg(self, @selector(bubbleView));
    r51 = DYMsg(r50, @selector(setTransform:), &local_0x30);
    r52 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x4455c4: ;
label_0x445870: ;
    return;
}

// [0x44589c..0x4459d0]
- (void)startFloatingAnimation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(floatingAnimRunning));
    if (!r1) goto label_0x445908;
    r2 = DYMsg(self, @selector(floatContainer));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(animationForKey:), @"di_repost_float");
    if (!r4) goto label_0x445908;
    return;
    r5 = DYMsg(self, @selector(setFloatingAnimRunning:), 1);
    r6 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.translation.y");
    r7 = DYMsg(r6, @selector(setFromValue:), @(0.0));
    r8 = DYMsg(r6, @selector(setToValue:), @(-5.5));
    r9 = DYMsg(r6, @selector(setDuration:), @(-5.5));
    r10 = DYMsg(r6, @selector(setAutoreverses:), 1);
    r11 = DYMsg(r6, @selector(setRepeatCount:), 1);
    r12 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r13 = DYMsg(r6, @selector(setTimingFunction:), r12);
    r14 = DYMsg(r6, @selector(setRemovedOnCompletion:), 0);
    r15 = DYMsg(self, @selector(floatContainer));
    r16 = DYMsg(r15, @selector(layer));
    r17 = DYMsg(r16, @selector(addAnimation:forKey:), r6, @"di_repost_float");
    return;

label_0x445908: ;
    return;
}

// [0x4459d0..0x445a24]
- (void)stopFloatingAnimation {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(setFloatingAnimRunning:), 0);
    r2 = DYMsg(self, @selector(floatContainer));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(removeAnimationForKey:), @"di_repost_float");
    return;
}

// [0x445a24..0x445a90]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFloatingRepostBubbleView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x445a74;
    r3 = DYMsg(self, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x445a80;

label_0x445a74: ;
    r4 = DYMsg(self, @selector(stopFloatingAnimation));
    goto label_0x445a88;

label_0x445a80: ;
    r5 = DYMsg(self, @selector(startFloatingAnimation));

label_0x445a88: ;
    return;
}

// [0x445a90..0x445a9c]
- (id)floatContainer {
    return self->_floatContainer;
}

// [0x445a9c..0x445ac8]
- (void)setFloatContainer:(id)floatContainer {
    self->_floatContainer = floatContainer;
    return;
}

// [0x445ac8..0x445ad4]
- (id)avatarView {
    return self->_avatarView;
}

// [0x445ad4..0x445b00]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x445b00..0x445b0c]
- (id)badgeCircle {
    return self->_badgeCircle;
}

// [0x445b0c..0x445b38]
- (void)setBadgeCircle:(id)badgeCircle {
    self->_badgeCircle = badgeCircle;
    return;
}

// [0x445b38..0x445b44]
- (id)badgeIcon {
    return self->_badgeIcon;
}

// [0x445b44..0x445b70]
- (void)setBadgeIcon:(id)badgeIcon {
    self->_badgeIcon = badgeIcon;
    return;
}

// [0x445b70..0x445b7c]
- (id)bubbleView {
    return self->_bubbleView;
}

// [0x445b7c..0x445ba8]
- (void)setBubbleView:(id)bubbleView {
    self->_bubbleView = bubbleView;
    return;
}

// [0x445ba8..0x445bb4]
- (id)itemID {
    return self->_itemID;
}

// [0x445bb4..0x445bc0]
- (void)setItemID:(id)itemID {
    self->_itemID = itemID;
    return;
}

// [0x445bc0..0x445bdc]
- (id)interactionVC {
    return self->_interactionVC;
}

// [0x445bdc..0x445bec]
- (void)setInteractionVC:(id)interactionVC {
    self->_interactionVC = interactionVC;
    return;
}

// [0x445bec..0x445bf8]
- (BOOL)floatingAnimRunning {
    return self->_floatingAnimRunning;
}

// [0x445bf8..0x445c04]
- (void)setFloatingAnimRunning:(BOOL)floatingAnimRunning {
    self->_floatingAnimRunning = floatingAnimRunning;
    return;
}


@end
