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
    if ((*arg1) < 3) goto label_0x2cb800;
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2cb8d0;
    r3 = [(id)arg1 objectForKey:@"alignment"];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"alignment", arg3);
    if (!(r5 & 1)) goto label_0x2cb8e8;
    r6 = [(id)r3 isEqualToString:@"left"];
    if (!(r6 & 1)) goto label_0x2cb8f0;
    goto label_0x2cb908;

label_0x2cb8d0: ;
    *(arg0 + 0x10) = 0x3ff0000000000000;
    goto label_0x2cb9a0;

label_0x2cb8e8: ;
    goto label_0x2cb908;

label_0x2cb8f0: ;
    r7 = [(id)r3 isEqualToString:@"right"];

label_0x2cb908: ;
    r8 = [(id)arg1 objectForKey:@"order"];
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"order");
    if (!(r10 & 1)) goto label_0x2cb948;
    r11 = [(id)r8 isEqualToString:@"durationFirst"];
    goto label_0x2cb94c;

label_0x2cb948: ;

label_0x2cb94c: ;
    r12 = [(id)arg1 objectForKey:@"scale"];
    r13 = [NSNumber class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"scale");
    if (!(r14 & 1)) goto label_0x2cb984;
    r15 = [(id)r12 doubleValue];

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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2cba94;
    r2 = [(id)arg0 length];
    if (r2 < 16) goto label_0x2cba8c;
    r3 = [(id)arg0 length];
    if (r3 hi 0x100) goto label_0x2cba8c;
    r4 = [(id)arg0 lowercaseString];
    r5 = [(id)r4 hasPrefix:@"ms4w"];
    if (!r5) goto label_0x2cba8c;
    r6 = [NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-"];
    r7 = [(id)r6 invertedSet];
    r8 = [(id)arg0 rangeOfCharacterFromSet:r7];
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x2cbb74;
    r2 = [(id)arg1 window];
    if ((r2 == 0)) goto label_0x2cbc08;
    if (!arg2) goto label_0x2cbbf0;
    r3 = (arg2[0x10])(arg2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2cbbf0;
    r4 = [(id)arg0 objectForKeyedSubscript:@"hidden"];
    r5 = [(id)r4 boolValue];
    if (!(r5 & 1)) goto label_0x2cbc20;
    goto label_0x2cbc48;

label_0x2cbb74: ;
    *&local_0xd8 = /* weak */ arg1;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, (v29 - 0xc0));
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
    r9 = [(id)arg0 objectForKeyedSubscript:@"profileHidden"];
    r10 = [(id)r9 boolValue];
    if (!(r10 & 1)) goto label_0x2cbdd4;

label_0x2cbc40: ;
    r11 = [0 length];
    if (!r11) goto label_0x2cbd98;
    r12 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:");
    r13 = hook_or_fn_0x2cc28c(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r12, "B", @[@"@"]);
    if (!(r13 & 1)) goto label_0x2cbdc4;

label_0x2cbd18: ;
    if (!arg1) goto label_0x2cc014;
    if (0 hi 0x5f) goto label_0x2cc014;
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, DY_SDK_CALL(NSClassFromString, @"BDXPopupViewController"));
    if (!(r14 & 1)) goto label_0x2cbd78;
    r15 = [(id)arg1 viewIfLoaded];
    if (!r15) goto label_0x2cbd74;
    r16 = [(id)arg1 viewIfLoaded];
    r17 = [(id)arg1 isDescendantOfView:r16];
    if ((r17 & 1)) goto label_0x2cc010;

label_0x2cbd78: ;
    r18 = [(id)arg1 nextResponder];
    goto label_0x2cbd18;

label_0x2cbd98: ;
    r19 = [(id)arg0 objectForKeyedSubscript:@"hidden"];
    r20 = [(id)r19 boolValue];
    if (!(r20 & 1)) goto label_0x2cbe08;
    goto label_0x2cbe7c;
    r21 = hook_or_fn_0x192488(@"暂时无法打开该用户主页，请稍后重试", @"hidden");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0, @"hidden");
    goto label_0x2cc1a0;

label_0x2cbdd4: ;
    r22 = [(id)arg0 objectForKeyedSubscript:@"profileUnavailable"];
    r23 = [(id)r22 boolValue];
    if (!(r23 & 1)) goto label_0x2cbe94;
    goto label_0x2cbc4c;

label_0x2cbe08: ;
    r24 = [(id)arg0 objectForKeyedSubscript:@"profileHidden"];
    r25 = [(id)r24 boolValue];
    if ((r25 & 1)) goto label_0x2cbe78;
    r26 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r27 = hook_or_fn_0x2a18cc(r26, @"uid");
    r28 = [(id)r27 isEqual:@"111111"];
    r29 = hook_or_fn_0x192488(((r28 != 0) ? @"该用户未公开主页，暂时无法跳转" : @"暂时无法打开该用户主页，请稍后重试"), @"111111");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0, @"111111");
    goto label_0x2cc1a0;

label_0x2cbe94: ;
    r30 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r31 = hook_or_fn_0x2a1c1c(r30, @"uid");
    r32 = [(id)arg0 objectForKeyedSubscript:@"sec"];
    r33 = hook_or_fn_0x2a18cc(r32, @"sec");
    if (!r31) goto label_0x2cbc40;
    r34 = [(id)r31 isEqual:@"111111"];
    if ((r34 & 1)) goto label_0x2cbc40;
    r35 = hook_or_fn_0x2cb9e8(r33, @"111111");
    if (!r35) goto label_0x2cbc40;
    r36 = [@"aweme://user/profile/" stringByAppendingString:r31];
    r37 = [NSURLComponents componentsWithString:r36];
    r38 = [NSURLQueryItem queryItemWithName:@"enter_from" value:@"live"];
    r39 = [NSURLQueryItem queryItemWithName:@"pre_page_type" value:@"16"];
    r40 = [NSMutableArray arrayWithObjects:r38];
    r41 = [(id)r33 length];
    if (!r41) goto label_0x2cbfe4;
    r42 = [NSURLQueryItem queryItemWithName:@"sec_uid" value:r33];
    r43 = [(id)r40 addObject:r42];

label_0x2cbfe4: ;
    r44 = [(id)r37 setQueryItems:r40];
    r45 = [(id)r37 string];
    goto label_0x2cbc44;

label_0x2cc010: ;
    if (!r40) goto label_0x2cc16c;
    r46 = DY_SDK_CALL(NSSelectorFromString, @"bdx_closeWithAnimated:completion:");
    r47 = [(id)r40 isBeingDismissed];
    if ((r47 & 1)) goto label_0x2cc154;
    r48 = [(id)r40 isBeingPresented];
    if ((r48 & 1)) goto label_0x2cc154;
    r49 = [NSString stringWithUTF8String:"B"];
    r50 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r51 = hook_or_fn_0x2cc28c(r40, r46, "v", r50);
    if (!(r51 & 1)) goto label_0x2cc154;
    r52 = DY_SDK_CALL(dispatch_time, 0, 0xb2d05e00, "v", r50);
    r53 = DY_SDK_CALL(dispatch_after, r52, dispatch_main_q, &local_0x50, r50);
    r54 = objc_msgSend(r40, r46, 1);

label_0x2cc140: ;
    goto label_0x2cc178;

label_0x2cc154: ;
    r55 = hook_or_fn_0x192488(@"观众榜正在切换，稍候点按用户重试");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0);
    goto label_0x2cc178;

label_0x2cc16c: ;
    r56 = (r37[0x10])(r37);
    r57 = __Block_object_dispose(&local_0xd8, 8);
    if ((*stack_chk_guard) != r37[0x10]) goto label_0x2cc1d0;
    return arg0;

label_0x2cc1d0: ;
    if (w1 != 1) goto label_0x2cc230;
    r58 = DY_SDK_CALL(objc_begin_catch, v0);
    if ((v8[0x18] & 1)) goto label_0x2cc210;
    *(v8 + 0x18) = 1;
    r59 = (arg2[0x10])(arg2);
    if (!r59) goto label_0x2cc208;
    r60 = hook_or_fn_0x192488(@"暂时无法打开该用户主页，请稍后重试");
    return ((v29 - 0xe8)[0x10])((v29 - 0xe8), 0);
    r61 = DY_SDK_CALL(objc_end_catch, r58, 0);
    goto label_0x2cc140;
    r62 = DY_SDK_CALL(objc_end_catch, r61, 0);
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
    return [self initWithStoredValue:0];
}

// [0x2cb5f8..0x2cb660]
- (id)initWithStoredValue:(id)storedValue {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [super init];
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
    r2 = [NSNumber numberWithDouble:v0[0x18]];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x0 count:3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2cb7dc;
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
