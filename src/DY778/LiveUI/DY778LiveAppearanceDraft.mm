// ============================================================================
//  DY778LiveAppearanceDraft.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveAppearanceDraft : NSObject
//  Layout    : Binary Class @ 0x885868 | Instance Size: 33 bytes
//  Members   : 2 ivars, 2 properties, 7 methods, 5 helper/hook funcs
//  Class Refs: AWERouter, BDXPopupViewController, NSArray, NSCharacterSet, NSDictionary, NSMutableArray, NSNumber, NSString (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2cb7ec..0x2cb85c]
DYVal hook_or_fn_0x2cb7ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1;
    if ((*DYVal(arg1)) < 3) goto label_0x2cb800;
    *arg1 = 1;

label_0x2cb800: ;
    if (v1[0x8] < 2) goto label_0x2cb810;
    *(v1 + 0x8) = 0;

label_0x2cb810: ;
    *(v1 + 0x10) = 1.5;
    *(v0 + 0x10) = v1[0x10];
    return v0;
}

// [0x2cb85c..0x2cb9ac] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x2cb85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2cb8d0;
    r3 = DYMsg(arg1, @selector(objectForKey:), @"alignment");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"alignment", arg3);
    if (!(r5 & 1)) goto label_0x2cb8e8;
    r6 = DYMsg(r3, @selector(isEqualToString:), @"left");
    if (!(r6 & 1)) goto label_0x2cb8f0;
    goto label_0x2cb908;

label_0x2cb8d0: ;
    *(arg0 + 0x10) = 0x3ff0000000000000;
    goto label_0x2cb9a0;

label_0x2cb8e8: ;
    goto label_0x2cb908;

label_0x2cb8f0: ;
    r7 = DYMsg(r3, @selector(isEqualToString:), @"right");

label_0x2cb908: ;
    r8 = DYMsg(arg1, @selector(objectForKey:), @"order");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"order");
    if (!(r10 & 1)) goto label_0x2cb948;
    r11 = DYMsg(r8, @selector(isEqualToString:), @"durationFirst");
    goto label_0x2cb94c;

label_0x2cb948: ;

label_0x2cb94c: ;
    r12 = DYMsg(arg1, @selector(objectForKey:), @"scale");
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"scale");
    if (!(r14 & 1)) goto label_0x2cb984;
    r15 = DYMsg(r12, @selector(doubleValue));

label_0x2cb984: ;
    r16 = hook_or_fn_0x2cb7ec(arg0, &local_0x8);

label_0x2cb9a0: ;
    return arg1;
}

// [0x2cb9ac..0x2cb9e8]
DYVal hook_or_fn_0x2cb9ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v11, v8;
    double d0 = 0.0, d1 = 0.0;
    tmp1 = ((v8 > 9218868437227405311) ? 0 : ((v11 >= 0x7ff0000000000000) ? 0 : ((d1 <= 0.0) ? 0 : (d0 > 0.0))));
    return tmp1;
}

// [0x2cb9e8..0x2cbaa8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x2cb9e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2cba94;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 < 16) goto label_0x2cba8c;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 > 0x100) goto label_0x2cba8c;
    r4 = DYMsg(arg0, @selector(lowercaseString));
    r5 = DYMsg(r4, @selector(hasPrefix:), @"ms4w");
    if (!r5) goto label_0x2cba8c;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-");
    r7 = DYMsg(r6, @selector(invertedSet));
    r8 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r7);
    goto label_0x2cba98;

label_0x2cba8c: ;
    goto label_0x2cba98;

label_0x2cba94: ;
    return 1;

label_0x2cba98: ;
    return (DYVal)DYVal();
}

// [0x2cbaa8..0x2cc244] // Refs: AWERouter, BDXPopupViewController, NSArray, NSMutableArray
DYVal hook_or_fn_0x2cbaa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x50, local_0xd8;
    DYVal stack_chk_guard, v0, v29, v8, w1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x2cbb74;
    r2 = DYMsg(arg1, @selector(window));
    if ((r2 == 0)) goto label_0x2cbc08;
    if (!arg2) goto label_0x2cbbf0;
    r3 = (arg2[0x10])(arg2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2cbbf0;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"hidden");
    r5 = DYMsg(r4, @selector(boolValue));
    if (!(r5 & 1)) goto label_0x2cbc20;
    goto label_0x2cbc48;

label_0x2cbb74: ;
    *&local_0xd8 = /* weak */ arg1;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, (v29 - 0xc0));
    goto label_0x2cc1b0;

label_0x2cbbf0: ;
    r7 = hook_or_fn_0x192488(@"当前直播间或账号状态已变化，请重新打开观众榜");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0);
    goto label_0x2cc1a4;

label_0x2cbc08: ;
    r8 = hook_or_fn_0x192488(@"观众榜已关闭，请重新打开后点按用户");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0);
    goto label_0x2cc1a4;

label_0x2cbc20: ;
    r9 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"profileHidden");
    r10 = DYMsg(r9, @selector(boolValue));
    if (!(r10 & 1)) goto label_0x2cbdd4;

label_0x2cbc40: ;
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x2cbd98;
    r12 = DYCallSDK(NSSelectorFromString, @"transferToURLString:");
    r13 = hook_or_fn_0x2cc28c(DYCallSDK(NSClassFromString, @"AWERouter"), r12, "B", @[@"@"]);
    if (!(r13 & 1)) goto label_0x2cbdc4;

label_0x2cbd18: ;
    if (!arg1) goto label_0x2cc014;
    if (0 > 0x5f) goto label_0x2cc014;
    r14 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(NSClassFromString, @"BDXPopupViewController"));
    if (!(r14 & 1)) goto label_0x2cbd78;
    r15 = DYMsg(arg1, @selector(viewIfLoaded));
    if (!r15) goto label_0x2cbd74;
    r16 = DYMsg(arg1, @selector(viewIfLoaded));
    r17 = DYMsg(arg1, @selector(isDescendantOfView:), r16);
    if ((r17 & 1)) goto label_0x2cc010;

label_0x2cbd78: ;
    r18 = DYMsg(arg1, @selector(nextResponder));
    goto label_0x2cbd18;

label_0x2cbd98: ;
    r19 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"hidden");
    r20 = DYMsg(r19, @selector(boolValue));
    if (!(r20 & 1)) goto label_0x2cbe08;
    goto label_0x2cbe7c;
    r21 = hook_or_fn_0x192488(@"暂时无法打开该用户主页，请稍后重试", @"hidden");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0, @"hidden");
    goto label_0x2cc1a0;

label_0x2cbdd4: ;
    r22 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"profileUnavailable");
    r23 = DYMsg(r22, @selector(boolValue));
    if (!(r23 & 1)) goto label_0x2cbe94;
    goto label_0x2cbc4c;

label_0x2cbe08: ;
    r24 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"profileHidden");
    r25 = DYMsg(r24, @selector(boolValue));
    if ((r25 & 1)) goto label_0x2cbe78;
    r26 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r27 = hook_or_fn_0x2a18cc(r26, @"uid");
    r28 = DYMsg(r27, @selector(isEqual:), @"111111");
    r29 = hook_or_fn_0x192488(((r28 != 0) ? DYVal(@"该用户未公开主页，暂时无法跳转" ) : DYVal(@"暂时无法打开该用户主页，请稍后重试")), @"111111");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0, @"111111");
    goto label_0x2cc1a0;

label_0x2cbe94: ;
    r30 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r31 = hook_or_fn_0x2a1c1c(r30, @"uid");
    r32 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec");
    r33 = hook_or_fn_0x2a18cc(r32, @"sec");
    if (!r31) goto label_0x2cbc40;
    r34 = DYMsg(r31, @selector(isEqual:), @"111111");
    if ((r34 & 1)) goto label_0x2cbc40;
    r35 = hook_or_fn_0x2cb9e8(r33, @"111111");
    if (!r35) goto label_0x2cbc40;
    r36 = DYMsg(@"aweme://user/profile/", @selector(stringByAppendingString:), r31);
    r37 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r36);
    r38 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"enter_from", @"live");
    r39 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"pre_page_type", @"16");
    r40 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), r38);
    r41 = DYMsg(r33, @selector(length));
    if (!r41) goto label_0x2cbfe4;
    r42 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"sec_uid", r33);
    r43 = DYMsg(r40, @selector(addObject:), r42);

label_0x2cbfe4: ;
    r44 = DYMsg(r37, @selector(setQueryItems:), r40);
    r45 = DYMsg(r37, @selector(string));
    goto label_0x2cbc44;

label_0x2cc010: ;
    if (!r40) goto label_0x2cc16c;
    r46 = DYCallSDK(NSSelectorFromString, @"bdx_closeWithAnimated:completion:");
    r47 = DYMsg(r40, @selector(isBeingDismissed));
    if ((r47 & 1)) goto label_0x2cc154;
    r48 = DYMsg(r40, @selector(isBeingPresented));
    if ((r48 & 1)) goto label_0x2cc154;
    r49 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), "B");
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r51 = hook_or_fn_0x2cc28c(r40, r46, "v", r50);
    if (!(r51 & 1)) goto label_0x2cc154;
    r52 = DYCallSDK(dispatch_time, 0, 0xb2d05e00, "v", r50);
    r53 = DYCallSDK(dispatch_after, r52, dispatch_main_q, &local_0x50, r50);
    r54 = DYMsg(r40, r46, 1);

label_0x2cc140: ;
    goto label_0x2cc178;

label_0x2cc154: ;
    r55 = hook_or_fn_0x192488(@"观众榜正在切换，稍候点按用户重试");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0);
    goto label_0x2cc178;

label_0x2cc16c: ;
    r56 = (r37[0x10])(r37);
    r57 = __Block_object_dispose(&local_0xd8, 8);
    if (stack_chk_guard != r37[0x10]) goto label_0x2cc1d0;
    return arg0;

label_0x2cc1d0: ;
    if (w1 != 1) goto label_0x2cc230;
    r58 = DYCallSDK(objc_begin_catch, v0);
    if ((v8[0x18] & 1)) goto label_0x2cc210;
    *(v8 + 0x18) = 1;
    r59 = (arg2[0x10])(arg2);
    if (!r59) goto label_0x2cc208;
    r60 = hook_or_fn_0x192488(@"暂时无法打开该用户主页，请稍后重试");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0);
    r61 = DYCallSDK(objc_end_catch, r58, 0);
    goto label_0x2cc140;
    r62 = DYCallSDK(objc_end_catch, r61, 0);
    goto label_0x2cc230;
    goto label_0x2cc22c;
    goto label_0x2cc22c;

label_0x2cc22c: ;

label_0x2cc230: ;
    r63 = __Block_object_dispose(&local_0xd8, 8);
    goto label_0x2cc240;
    r64 = __Unwind_Resume(r63, 8);

label_0x2cbc44: ;
label_0x2cbc48: ;
label_0x2cbc4c: ;
label_0x2cbd74: ;
label_0x2cbdc4: ;
label_0x2cbe78: ;
label_0x2cbe7c: ;
label_0x2cc014: ;
label_0x2cc178: ;
label_0x2cc1a0: ;
label_0x2cc1a4: ;
label_0x2cc1b0: ;
label_0x2cc208: ;
label_0x2cc210: ;
label_0x2cc240: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveAppearanceDraft

@implementation DY778LiveAppearanceDraft

// [0x2cb5f0..0x2cb5f8]
- (id)init {
    return DYMsg(self, @selector(initWithStoredValue:), 0);
}

// [0x2cb5f8..0x2cb660]
- (id)initWithStoredValue:(id)storedValue {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearanceDraft")), @selector(init));
    if (!r1) goto label_0x2cb64c;
    r2 = hook_or_fn_0x2cb85c(&local_0x8, storedValue, storedValue);
    *(r1 + 0x18) = @selector(handleSegmentViewLayout:);
    return r1;

label_0x2cb64c: ;
    return (id)DYVal();
}

// [0x2cb660..0x2cb670]
- (void *)appearance {
    return self->_appearance;
}

// [0x2cb670..0x2cb6c4]
- (void)setAppearance:(void *)appearance {
    DYVal r1;
    DYVal local_0x0, local_0x18;
    if ((self[0x20] & 1)) goto label_0x2cb6c0;
    r1 = hook_or_fn_0x2cb7ec(&local_0x18, &local_0x0, appearance);
    *(self + 0x18) = appearance[0x10];

label_0x2cb6c0: ;
    return;
}

// [0x2cb6c4..0x2cb6cc]
- (BOOL)isFinished {
    return self->_finished;
}

// [0x2cb6cc..0x2cb7e0]
- (id)commit {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard, v0;
    if (!(self[0x20] & 1)) goto label_0x2cb6f4;
    goto label_0x2cb7c8;

label_0x2cb6f4: ;
    *(v0 + 0x20) = 1;
    r1 = hook_or_fn_0x2cb7ec(&local_0x20, &local_0x0);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), v0[0x18]);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x0, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2cb7dc;
    return r3;

label_0x2cb7dc: ;

label_0x2cb7c8: ;
    return (id)DYVal();
}

// [0x2cb7e0..0x2cb7ec]
- (void)cancel {
    *(self + 0x20) = 1;
    return;
}

@end
