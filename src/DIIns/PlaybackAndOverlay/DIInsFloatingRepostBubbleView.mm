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
    r1 = DY_SDK_CALL(dispatch_once, 0x890390, __global_block_0x448fe4);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x8903a0, __global_block_0x448fb0);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x8903b0, __global_block_0x448f7c);
    goto label_0x444dc8;
    return (DYVal)DYVal();
}

// [0x444df8..0x444e20]
DYVal hook_or_fn_0x444df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x444e20..0x444e6c]
DYVal hook_or_fn_0x444e20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0;
    r1 = [arg0[0x20] itemID];
    r2 = hook_or_fn_0x444e6c(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x444e64;
    r3 = [arg0[0x20] setHidden:1];
    r4 = [arg0[0x20] setTransform:&local_0x0];

label_0x444e64: ;
    return v0;
}

// [0x444e6c..0x444eb4]
DYVal hook_or_fn_0x444e6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x444ea0;
    r2 = hook_or_fn_0x444d14(r1, arg1, arg2, arg3);
    r3 = [(id)r2 containsObject:arg0];
    goto label_0x444ea4;

label_0x444ea0: ;
    return 0;

label_0x444ea4: ;
    return (DYVal)DYVal();
}

// [0x445c44..0x445c98]
DYVal hook_or_fn_0x445c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x445c84;
    r2 = hook_or_fn_0x444d60(r1, arg1, arg2, arg3);
    r3 = [(id)r2 objectForKeyedSubscript:arg0];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x445cc4;
    r2 = [(id)arg0 length];
    if (r2 ls 12) goto label_0x445ccc;

label_0x445cc4: ;
    goto label_0x445da4;

label_0x445ccc: ;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x445d88;
    r6 = [(id)r4 length];
    r7 = [(id)r4 enumerateSubstringsInRange:0 options:r6 usingBlock:2];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x445e20;
    r2 = hook_or_fn_0x444dac(r1, arg1, arg2, arg3);
    r3 = [(id)r2 objectForKeyedSubscript:arg0];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x445e3c;
    goto label_0x445e7c;

label_0x445e20: ;
    r5 = [@[@"分享表情...", @"标记好友...", @"添加想法...", @"分享想法..."] firstObject];
    goto label_0x445e80;

label_0x445e3c: ;
    r6 = [@[@"分享表情...", @"标记好友...", @"添加想法...", @"分享想法..."] count];
    r7 = DY_SDK_CALL(arc4random_uniform, r6);
    r8 = [@[@"分享表情...", @"标记好友...", @"添加想法...", @"分享想法..."] objectAtIndexedSubscript:r7];
    r9 = hook_or_fn_0x444dac(r8, r7);
    r10 = [(id)r9 setObject:r8 forKeyedSubscript:arg0];
    return r8;

label_0x445e7c: ;
label_0x445e80: ;
    return (DYVal)DYVal();
}

// [0x445e90..0x445ec0]
DYVal hook_or_fn_0x445e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] bubbleView];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x445ec0..0x445f08]
DYVal hook_or_fn_0x445ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal cond, v0, v6;
    *(arg0[0x20][0x8] + 0x18) = (arg0[0x20][0x8][0x18] + 1);
    r1 = [(id)arg1 characterAtIndex:0];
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserService")) goto label_0x446068;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"sharedService");
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r1);
    if (!(r2 & 1)) goto label_0x446068;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r1, v2);
    r4 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", r1);
    if (!r3) goto label_0x445ff8;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4);
    if (!(r5 & 1)) goto label_0x445ff8;
    r6 = objc_msgSend(r3, r4, v2);
    if (!r6) goto label_0x445ff8;
    goto label_0x4462d0;

label_0x445ff8: ;
    r7 = hook_or_fn_0x446634(r3, @"serviceImp");
    if (!r7) goto label_0x446050;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r4);
    if (!(r8 & 1)) goto label_0x446050;
    r9 = objc_msgSend(r7, r4, v2);
    if (!r9) goto label_0x446044;

label_0x446044: ;
    goto label_0x446058;

label_0x446050: ;
    if (!1) goto label_0x4462d0;
    r10 = [@[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe8) count:16];
    if (!r10) goto label_0x4462c4;

label_0x4460a0: ;
    if ((*v8) == v9) goto label_0x4460bc;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter"]);

label_0x4460bc: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x44628c;
    r12 = [@[@"currentLoginUser", @"currentUser"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x268 count:16];
    if (!r12) goto label_0x446158;

label_0x4460ec: ;
    if ((*v8) == (*&local_0xa0)) goto label_0x4460fc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser"]);

label_0x4460fc: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r14);
    if (!(r15 & 1)) goto label_0x446128;
    r16 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r14, v2);
    if (r16) goto label_0x4462d0;
    if ((0 + 1) < r12) goto label_0x4460f0;
    goto label_0x446148;
    if (r14 != 1) goto label_0x446630;
    r17 = DY_SDK_CALL(objc_begin_catch, r16, r14);
    r18 = DY_SDK_CALL(objc_end_catch, r17, r14);
    goto label_0x446128;
    r19 = [@[@"currentLoginUser", @"currentUser"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x268 count:16];
    if (r19) goto label_0x4460ec;

label_0x446158: ;
    r20 = [@[@"sharedService", @"sharedInstance", @"defaultManager", @"sharedManager"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e8 count:16];
    if (!r20) goto label_0x44628c;

label_0x446184: ;

label_0x446188: ;
    if ((*v8) == (*&local_0xa0)) goto label_0x4461a0;
    r21 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultManager", @"sharedManager"]);

label_0x4461a0: ;
    r22 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r22);
    if (!(r23 & 1)) goto label_0x446254;
    r24 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r22, v2);
    if (!r24) goto label_0x446254;
    r25 = [@[@"currentLoginUser", @"currentUser"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r25) goto label_0x446250;

label_0x4461e4: ;
    if ((*v8) == (*v8)) goto label_0x4461f4;
    r26 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser"]);

label_0x4461f4: ;
    r27 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r27);
    if (!(r28 & 1)) goto label_0x446220;
    r29 = objc_msgSend(r24, r27, v2);
    if (r29) goto label_0x4462cc;
    if ((0 + 1) < r25) goto label_0x4461e8;
    goto label_0x446240;
    if (r27 != 1) goto label_0x446630;
    r30 = DY_SDK_CALL(objc_begin_catch, r29, r27);
    r31 = DY_SDK_CALL(objc_end_catch, r30, r27);
    goto label_0x446220;
    r32 = [@[@"currentLoginUser", @"currentUser"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r32) goto label_0x4461e4;
    if ((0 + 1) < r20) goto label_0x446188;
    goto label_0x446274;
    if (r27 != 1) goto label_0x446630;
    r33 = DY_SDK_CALL(objc_begin_catch, r24, r27, &local_0x60, &local_0x160);
    r34 = DY_SDK_CALL(objc_end_catch, r33, r27, &local_0x60, &local_0x160);
    goto label_0x446254;
    r35 = [@[@"sharedService", @"sharedInstance", @"defaultManager", @"sharedManager"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e8 count:16];
    if (r35) goto label_0x446184;

label_0x44628c: ;
    if ((0 + 1) < r10) goto label_0x4460a4;
    r36 = [@[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe8) count:16];
    if (r36) goto label_0x4460a0;

label_0x4462c4: ;
    goto label_0x4462d0;
    if (!v0) goto label_0x4464dc;
    r37 = [@[@"avatarMedium", @"avatarLarger", @"avatarThumb"] countByEnumeratingWithState:&local_0x160 objects:(v29 - 0xe8) count:16];
    if (!r37) goto label_0x4464c8;

label_0x446314: ;
    if ((*v8) == (*r37)) goto label_0x446338;
    r38 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarMedium", @"avatarLarger", @"avatarThumb"]);

label_0x446338: ;
    r39 = hook_or_fn_0x446634(v0, v8[v10]);
    if (!r39) goto label_0x44649c;
    r40 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x120 objects:&local_0x268 count:16];
    if (!r40) goto label_0x446498;

label_0x446384: ;

label_0x446388: ;
    if ((*v8) == (*&local_0xa0)) goto label_0x4463a0;
    r41 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x4463a0: ;
    r42 = hook_or_fn_0x446634(r39, v8[0]);
    r43 = [NSArray class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x446458;
    r45 = [(id)r42 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1e8 count:16];
    if (!r45) goto label_0x446450;

label_0x4463f8: ;

label_0x4463fc: ;
    if ((*v8) == (*&local_0xa0)) goto label_0x44640c;
    r46 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x44640c: ;
    r47 = [NSString class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x446434;
    r49 = [v8[0] hasPrefix:@"http"];
    if (r49) goto label_0x446460;
    if ((0 + 1) < r45) goto label_0x4463fc;
    r50 = [(id)r42 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1e8 count:16];
    if (r50) goto label_0x4463f8;

label_0x446450: ;
    goto label_0x44646c;
    goto label_0x446478;
    if (!0) goto label_0x4464d0;
    if ((0 + 1) < r40) goto label_0x446388;
    r51 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x120 objects:&local_0x268 count:16];
    if (r51) goto label_0x446384;

label_0x44649c: ;
    if ((v10 + 1) < v8) goto label_0x446318;
    r52 = [@[@"avatarMedium", @"avatarLarger", @"avatarThumb"] countByEnumeratingWithState:&local_0x160 objects:(v29 - 0xe8) count:16];
    if (r52) goto label_0x446314;

label_0x4464c8: ;
    goto label_0x4464d4;

label_0x4464d4: ;
    goto label_0x4464e0;

label_0x4464dc: ;

label_0x4464e0: ;
    r53 = [0 length];
    if (!r53) goto label_0x4465b4;
    if (g_data_0x88bf08 != 1) goto label_0x446510;
    r54 = [(id)g_data_0x890358 isEqualToString:0];
    if ((r54 & 1)) goto label_0x4465e4;

label_0x446510: ;
    g_data_0x88bf08 = 1;
    r55 = [0 copy];
    g_data_0x890358 = r55;
    r56 = [NSURL URLWithString:0];
    if (!r56) goto label_0x4465dc;
    r57 = [NSURLSession sharedSession];
    r58 = [(id)r57 dataTaskWithURL:r56 completionHandler:&local_0x38];
    r59 = [(id)r58 resume];
    goto label_0x4465e0;

label_0x4465b4: ;
    if (!arg0) goto label_0x4465e4;
    r60 = hook_or_fn_0x446690();
    r61 = (arg0[0x10])(arg0, r60);
    goto label_0x4465e0;

label_0x4465dc: ;
    *(&local_0x38 + 0xf08) = 0;
    if ((*stack_chk_guard) != v8) goto label_0x446608;
    return arg0;

label_0x446608: ;
    goto label_0x44661c;
    goto label_0x44661c;
    goto label_0x44661c;
    goto label_0x44661c;

label_0x44661c: ;
    if (w1 != 1) goto label_0x446630;
    r62 = DY_SDK_CALL(objc_begin_catch);
    r63 = DY_SDK_CALL(objc_end_catch, r62);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4451a8;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [(id)r1 setUserInteractionEnabled:1];
    r6 = [UIView new];
    r1->_floatContainer = r6;
    r7 = [UIColor clearColor];
    r8 = [r1->_floatContainer setBackgroundColor:r7];
    r9 = [r1->_floatContainer setClipsToBounds:0];
    r10 = [(id)r1 addSubview:r1->_floatContainer];
    r11 = [UIImageView new];
    r1->_avatarView = r11;
    r12 = [r1->_avatarView setContentMode:2];
    r13 = [r1->_avatarView setClipsToBounds:1];
    r14 = [r1->_avatarView layer];
    r15 = [(id)r14 setCornerRadius:22];
    r16 = [r1->_avatarView layer];
    r17 = [(id)r16 setBorderWidth:0.8];
    r18 = [UIColor colorWithWhite:1 alpha:v3];
    r19 = [(id)r18 CGColor];
    r20 = [r1->_avatarView layer];
    r21 = [(id)r20 setBorderColor:r19];
    r22 = hook_or_fn_0x445f08(r18, @selector(initWithFrame:), r19);
    r23 = [r1->_avatarView setImage:r22];
    r24 = [r1->_floatContainer addSubview:r1->_avatarView];
    r25 = [UIView new];
    r1->_badgeCircle = r25;
    r26 = [UIColor colorWithRed:r1->_avatarView green:v3 blue:v4 alpha:v5];
    r27 = [r1->_badgeCircle setBackgroundColor:r26];
    r28 = [r1->_badgeCircle layer];
    r29 = [(id)r28 setCornerRadius:11];
    r30 = [r1->_badgeCircle layer];
    r31 = [(id)r30 setBorderWidth:1.6];
    r32 = [UIColor colorWithRed:r26 green:v3 blue:v4 alpha:v5];
    r33 = [(id)r32 CGColor];
    r34 = [r1->_badgeCircle layer];
    r35 = [(id)r34 setBorderColor:r33];
    r36 = [r1->_floatContainer addSubview:r1->_badgeCircle];
    r37 = [UIColor whiteColor];
    r38 = hook_or_fn_0x41e798(r37, @selector(initWithFrame:), r1->_badgeCircle);
    r39 = [[UIImageView alloc] initWithImage:r38];
    r1->_badgeIcon = r39;
    r40 = [r1->_badgeIcon setContentMode:1];
    r41 = [r1->_badgeCircle addSubview:r1->_badgeIcon];
    r42 = [[DIInsThoughtBubbleView alloc] initWithLargeMode:0];
    r1->_bubbleView = r42;
    r43 = [r1->_floatContainer addSubview:r1->_bubbleView];
    r44 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleTap)];
    r45 = [(id)r1 addGestureRecognizer:r44];
    r46 = NSNotificationCenter.defaultCenter;
    r47 = [(id)r46 addObserver:r1 selector:@selector(handleAvatarUpdated:) name:@"DIInsCurrentUserAvatarUpdated" object:0];
    if (g_data_0x890360) goto label_0x4451a0;
    r48 = [NSHashTable weakObjectsHashTable];
    g_data_0x890360 = r48;
    r49 = [(id)g_data_0x890360 addObject:r1];

label_0x4451a8: ;
    return r1;

label_0x4451a0: ;
    return (id)DYVal();
}

// [0x4451b4..0x445200]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x445200..0x445274]
- (void)handleAvatarUpdated:(id)handleAvatarUpdated {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [handleAvatarUpdated object];
    r2 = [UIImage class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, handleAvatarUpdated);
    if (!(r3 & 1)) goto label_0x445268;
    r4 = [handleAvatarUpdated object];
    r5 = [self avatarView];
    r6 = [(id)r5 setImage:r4];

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
    r1 = [self itemID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4453ec;
    r3 = hook_or_fn_0x45c5d0(r1, v30);
    if (!r3) goto label_0x4452bc;
    r4 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r5 = [(id)r4 impactOccurred];
    r6 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    r7 = [self itemID];
    r8 = [self interactionVC];
    r9 = [(id)r7 length];
    if (!r9) goto label_0x4453dc;
    r10 = hook_or_fn_0x444e6c(r7, v30, &local_0x28, &local_0x0);
    if (!r10) goto label_0x4453dc;
    r11 = [(id)r8 viewIfLoaded];
    r12 = [(id)r11 window];
    if (!r12) goto label_0x44536c;
    goto label_0x44537c;

label_0x44536c: ;
    r13 = hook_or_fn_0x446aa0();
    if (!r13) goto label_0x4453d8;
    if (!g_data_0x88bcb0) goto label_0x4453a4;
    r14 = [(id)g_data_0x88bcb0 removeFromSuperview];
    g_data_0x88bcb0 = 0;

label_0x4453a4: ;
    r15 = [(id)r13 bounds];
    r16 = [[DIInsRepostComposerOverlay alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88bcb0 = r16;
    r17 = [(id)r16 presentInWindow:r13 itemID:r7];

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
    r1 = [self setItemID:configureForItemID];
    r2 = [self setInteractionVC:interactionVC];
    r3 = hook_or_fn_0x445f08(interactionVC, interactionVC, interactionVC);
    r4 = [self avatarView];
    r5 = [(id)r4 setImage:r3];
    r6 = hook_or_fn_0x445f44(0, r3, interactionVC);
    [self refreshContentAnimated:0];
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
    r1 = [self itemID];
    r2 = hook_or_fn_0x445c44(r1, refreshContentAnimated);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x445524;
    r4 = hook_or_fn_0x445c98(r2, refreshContentAnimated);
    if (!r4) goto label_0x4455c4;
    r5 = [UIFont systemFontOfSize:18];
    r6 = [self bubbleView];
    r7 = [(id)r6 textLabel];
    r8 = [(id)r7 setFont:r5];
    r9 = [UIColor blackColor];
    goto label_0x445628;

label_0x445524: ;
    r10 = [self itemID];
    r11 = hook_or_fn_0x445dd0(r10);
    r12 = [UIFont systemFontOfSize:v2 weight:v3];
    r13 = [self bubbleView];
    r14 = [(id)r13 textLabel];
    r15 = [(id)r14 setFont:r12];
    r16 = [UIColor colorWithRed:r12 green:v3 blue:v4 alpha:v5];
    goto label_0x445630;
    r17 = [(id)r16 systemFontOfSize:r12 weight:v3];
    r18 = [self bubbleView];
    r19 = [(id)r18 textLabel];
    r20 = [(id)r19 setFont:r17];
    r21 = [UIColor colorWithWhite:r17 alpha:v3];

label_0x445628: ;

label_0x445630: ;
    r22 = [self bubbleView];
    r23 = [(id)r22 textLabel];
    r24 = [(id)r23 setTextColor:v0];
    r25 = [self bubbleView];
    r26 = [(id)r25 textLabel];
    r27 = [(id)r26 setText:r2];
    r28 = [self bubbleView];
    r29 = [(id)r28 textLabel];
    r30 = [(id)r29 sizeThatFits:r2];
    r31 = [self setBounds:r2];
    r32 = [self bounds];
    r33 = [self floatContainer];
    r34 = [(id)r33 setFrame:CGRectMake(0.0, 0.0, d2, 75)];
    r35 = [self bubbleView];
    r36 = [(id)r35 setFrame:CGRectMake(0.0, 0.0, d2, 75)];
    r37 = [self avatarView];
    r38 = [(id)r37 setFrame:CGRectMake(0.0, 31, d2, 75)];
    r39 = [self avatarView];
    r40 = [(id)r39 frame];
    r41 = DY_SDK_CALL(CGRectGetMaxX, r40, r2);
    r42 = [self avatarView];
    r43 = [(id)r42 frame];
    r44 = DY_SDK_CALL(CGRectGetMaxY, r43, r2);
    r45 = [self badgeCircle];
    r46 = [(id)r45 setFrame:CGRectMake(0.0, -20, 22, 22)];
    r47 = [self badgeIcon];
    r48 = [(id)r47 setFrame:CGRectMake(4.5, 4.5, 13, 13)];
    if (!refreshContentAnimated) goto label_0x445870;
    r49 = DY_SDK_CALL(CGAffineTransformMakeScale, r47, r2);
    r50 = [self bubbleView];
    r51 = [(id)r50 setTransform:&local_0x30];
    r52 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x4455c4: ;
label_0x445870: ;
    return;
}

// [0x44589c..0x4459d0]
- (void)startFloatingAnimation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = [self floatingAnimRunning];
    if (!r1) goto label_0x445908;
    r2 = [self floatContainer];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 animationForKey:@"di_repost_float"];
    if (!r4) goto label_0x445908;
    return;
    r5 = [self setFloatingAnimRunning:1];
    r6 = [CABasicAnimation animationWithKeyPath:@"transform.translation.y"];
    r7 = [(id)r6 setFromValue:@(0.0)];
    r8 = [(id)r6 setToValue:@(-5.5)];
    r9 = [(id)r6 setDuration:@(-5.5)];
    r10 = [(id)r6 setAutoreverses:1];
    r11 = [(id)r6 setRepeatCount:1];
    r12 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r13 = [(id)r6 setTimingFunction:r12];
    r14 = [(id)r6 setRemovedOnCompletion:0];
    r15 = [self floatContainer];
    r16 = [(id)r15 layer];
    r17 = [(id)r16 addAnimation:r6 forKey:@"di_repost_float"];
    return;

label_0x445908: ;
    return;
}

// [0x4459d0..0x445a24]
- (void)stopFloatingAnimation {
    DYVal r1, r2, r3, r4;
    r1 = [self setFloatingAnimRunning:0];
    r2 = [self floatContainer];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 removeAnimationForKey:@"di_repost_float"];
    return;
}

// [0x445a24..0x445a90]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x445a74;
    r3 = [self isHidden];
    if (!(r3 & 1)) goto label_0x445a80;

label_0x445a74: ;
    r4 = [self stopFloatingAnimation];
    goto label_0x445a88;

label_0x445a80: ;
    r5 = [self startFloatingAnimation];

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

// [0x445c04..0x445c44]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
