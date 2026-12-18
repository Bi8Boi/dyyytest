// ============================================================================
//  DY778LAPKScoreView.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKScoreView : UIView
//  Layout    : Binary Class @ 0x885750 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 19 methods, 5 helper/hook funcs
//  Class Refs: DAITheme, DY778LABand, DY778LAPKScoreRow, DY778LAValuePill, NSArray, NSDictionary, NSMutableArray, NSMutableDictionary (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c93cc..0x2c9430] // GlobalBlock struct @ 0x745ac0
DYVal __global_block_invoke_0x2c93cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"side");
    r2 = DYMsg(r1, @selector(longLongValue));
    r3 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"side");
    r4 = DYMsg(r3, @selector(longLongValue));
    return ((r2 >= r4) ? (r2 > r4) : 0);
}

// [0x2c9430..0x2c9508] // Refs: DAITheme, UIColor, UIFont
DYVal hook_or_fn_0x2c9430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (arg1 == 1) goto label_0x2c9468;
    if (arg1 != 2) goto label_0x2c947c;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    goto label_0x2c948c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(systemTealColor));
    goto label_0x2c948c;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r4 = DYMsg(arg0, @selector(setTextColor:), r3);
    r5 = DYMsg(r3, @selector(colorWithAlphaComponent:), r3);
    r6 = DYMsg(arg0, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(arg0, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), 10);
    r9 = DYMsg(arg0, @selector(setClipsToBounds:), 1);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, arg3);
    r11 = DYMsg(arg0, @selector(setFont:), r10);
    return arg0;

label_0x2c9468: ;
label_0x2c947c: ;
label_0x2c948c: ;
    return (DYVal)DYVal();
}

// [0x2c9508..0x2c9620] // Refs: DY778LABand, NSString
DYVal hook_or_fn_0x2c9508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = DYMsg(objc_getClass("DY778LABand"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2c9610;
    r3 = DYMsg(arg0, @selector(badge));
    r4 = DYMsg(r3, @selector(setText:), arg1);
    r5 = DYMsg(arg1, @selector(length));
    r6 = DYMsg(arg0, @selector(badge));
    r7 = DYMsg(r6, @selector(setHidden:), (r5 == 0));
    r8 = DYMsg(arg1, @selector(length));
    if (!r8) goto label_0x2c95cc;
    r9 = DYMsg(arg0, @selector(title));
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，%@");
    goto label_0x2c95f0;

label_0x2c95cc: ;
    r12 = DYMsg(arg0, @selector(title));
    r13 = DYMsg(r12, @selector(text));
    r14 = DYMsg(arg0, @selector(setAccessibilityLabel:), r13);
    if (!r8) goto label_0x2c9604;
    return arg0;

label_0x2c95f0: ;
label_0x2c9604: ;
label_0x2c9610: ;
    return (DYVal)DYVal();
}

// [0x2c9620..0x2c9630]
DYVal hook_or_fn_0x2c9620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2c9630(arg0, arg1, arg2, 0);
}

// [0x2c9630..0x2c9b04] // Refs: DAITheme, DY778LABand, NSArray, UIBackgroundConfiguration
DYVal hook_or_fn_0x2c9630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x10, local_0x28, local_0x38;
    DYVal stack_chk_guard, v3, v4;
    r1 = DYMsg(DYMsg(objc_getClass("DY778LABand"), @selector(alloc)), @selector(initWithReuseIdentifier:), 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(r1, @selector(contentView));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("UIBackgroundConfiguration"), @selector(clearConfiguration));
    r6 = DYMsg(r1, @selector(setBackgroundConfiguration:), r5);
    r7 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), arg1);
    r8 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r7);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r10 = DYMsg(r8, @selector(setTintColor:), r9);
    r11 = DYMsg(r8, @selector(setContentMode:), 1);
    r12 = DYMsg(r8, @selector(widthAnchor));
    r13 = DYMsg(r12, @selector(constraintEqualToConstant:), 1);
    r14 = DYMsg(r13, @selector(setActive:), 1);
    if (!arg3) goto label_0x2c97f0;
    r15 = DYMsg(r8, @selector(heightAnchor));
    r16 = DYMsg(r15, @selector(constraintEqualToConstant:), 1);
    r17 = DYMsg(r16, @selector(setActive:), 1);
    r18 = DYMsg(r8, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 17);
    r20 = DYMsg(r8, @selector(setClipsToBounds:), 1);
    r21 = DYMsg(r8, @selector(setContentMode:), 2);
    r22 = hook_or_fn_0x214234(r8, arg3, ((v4 == 0) ? DYVal(@"" ) : DYVal(v4)), arg3);
    goto label_0x2c97f4;

label_0x2c97f0: ;

label_0x2c97f4: ;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r24 = hook_or_fn_0x2bf874(r23, 0);
    r25 = DYMsg(r24, @selector(setNumberOfLines:), 0);
    r26 = DYMsg(r24, @selector(setText:), arg0);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r28 = hook_or_fn_0x2bf874(r27, 1, arg0);
    r29 = DYMsg(r28, @selector(setText:), arg2);
    r30 = DYMsg(r28, @selector(setNumberOfLines:), 0);
    r31 = DYMsg(r28, @selector(setContentHuggingPriority:forAxis:), 0, v3);
    if (!arg3) goto label_0x2c9a28;
    r32 = DYMsg(objc_getClass("UIView"), @selector(new));
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r34 = DYMsg(r32, @selector(setBackgroundColor:), r33);
    r35 = DYMsg(r32, @selector(layer));
    r36 = DYMsg(r35, @selector(setCornerRadius:), 20);
    r37 = DYMsg(r32, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r39 = DYMsg(r32, @selector(setClipsToBounds:), 1);
    r40 = DYMsg(r32, @selector(layer));
    r41 = DYMsg(r40, @selector(setMaskedCorners:), 3);
    r42 = DYMsg(r1, @selector(contentView));
    r43 = hook_or_fn_0x2c021c(r32, r42, 3);
    r44 = DYMsg(objc_getClass("UIView"), @selector(new));
    r45 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r46 = DYMsg(r45, @selector(colorWithAlphaComponent:), 3);
    r47 = DYMsg(r44, @selector(setBackgroundColor:), r46);
    r48 = hook_or_fn_0x2c021c(r44, r32, r46);
    r49 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 2);
    r50 = hook_or_fn_0x2bf950(r49, 1, &local_0x38, 2);
    r51 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r52 = hook_or_fn_0x2bf950(r51, 0, &local_0x28, 2);
    r53 = hook_or_fn_0x2c021c(r52, r44, &local_0x28, 2);
    goto label_0x2c9a8c;

label_0x2c9a28: ;
    r54 = DYMsg(r28, @selector(setTextAlignment:), 2);
    r55 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 3);
    r56 = hook_or_fn_0x2bf950(r55, 0, &local_0x10, 3);
    r57 = DYMsg(r1, @selector(contentView));
    r58 = hook_or_fn_0x2c021c(r56, r57, &local_0x10, 3);
    r59 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r60 = DYMsg(r1, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitHeader));
    r61 = DYMsg(r1, @selector(setTitle:), r24);
    r62 = DYMsg(r1, @selector(setBadge:), r28);
    r63 = hook_or_fn_0x2c9508(r1, arg2, r28, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2c9b00;
    return r1;

label_0x2c9b00: ;

label_0x2c9a8c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKScoreView

@implementation DY778LAPKScoreView

// [0x2c81cc..0x2c8460]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x18;
    DYVal stack_chk_guard;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKScoreView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2c843c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = hook_or_fn_0x2c69e4(r1, @selector(initWithFrame:), r2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r6 = hook_or_fn_0x2bf874(r5, 0, r2);
    ((DY778LAPKScoreView *)(id)DYVal(r1))->_titleLabel = r6;
    r7 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_titleLabel, @selector(accessibilityTraits));
    r8 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_titleLabel, @selector(setAccessibilityTraits:), r2);
    r9 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_titleLabel, @selector(setNumberOfLines:), 2);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r11 = hook_or_fn_0x2bf874(r10, 1, 2);
    ((DY778LAPKScoreView *)(id)DYVal(r1))->_gapLabel = r11;
    r12 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapLabel, @selector(setNumberOfLines:), 0);
    r13 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapLabel, @selector(setTextAlignment:), 1);
    r14 = DYMsg(objc_getClass("DY778LAValuePill"), @selector(new));
    ((DY778LAPKScoreView *)(id)DYVal(r1))->_gapPill = r14;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    r16 = DYMsg(r15, @selector(colorWithAlphaComponent:), 1);
    r17 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapPill, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapPill, @selector(setHidden:), 1);
    r19 = hook_or_fn_0x2c021c(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapLabel, ((DY778LAPKScoreView *)(id)DYVal(r1))->_gapPill, 1);
    r20 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapPill, @selector(setIsAccessibilityElement:), 1);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 2);
    r22 = hook_or_fn_0x2bf950(r21, 0, &local_0x18, 2);
    ((DY778LAPKScoreView *)(id)DYVal(r1))->_titleLine = r22;
    r23 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_titleLabel, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    r25 = hook_or_fn_0x2bf950(r24, 1, &local_0x10, 1);
    ((DY778LAPKScoreView *)(id)DYVal(r1))->_stack = r25;
    r26 = hook_or_fn_0x2c021c(((DY778LAPKScoreView *)(id)DYVal(r1))->_stack, r4, &local_0x10, 1);
    r27 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    ((DY778LAPKScoreView *)(id)DYVal(r1))->_rowViews = r27;
    r28 = DYMsg(((DY778LAPKScoreView *)(id)DYVal(r1))->_gapPill, @selector(widthAnchor));
    r29 = DYMsg(r4, @selector(widthAnchor));
    r30 = DYMsg(r28, @selector(constraintLessThanOrEqualToAnchor:multiplier:), r29, 1);
    r31 = DYMsg(r30, @selector(setActive:), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2c845c;
    return r1;

label_0x2c845c: ;

label_0x2c843c: ;
    return (id)DYVal();
}

// [0x2c8460..0x2c9208]
- (void)bindSeats:(id)bindSeats teamScores:(id)teamScores anchor:(id)anchor profiles:(id)profiles finished:(BOOL)finished settled:(BOOL)settled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x290, local_0x310, local_0x390, local_0x410, local_0x448, local_0x480, local_0x500;
    DYVal local_0x538, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8, w10, w11;
    r1 = DYMsg(self, @selector(seatOrder));
    r2 = hook_or_fn_0x2b3f54(bindSeats, r1, bindSeats, teamScores);
    r3 = DYMsg(r2, @selector(valueForKey:), @"uid");
    r4 = DYMsg(self, @selector(setSeatOrder:), r3);
    r5 = hook_or_fn_0x2b44c4(r2, teamScores, r3, teamScores);
    if (!r5) goto label_0x2c8520;
    r6 = hook_or_fn_0x29c0fc(@"pkGap", teamScores, r3, teamScores);
    goto label_0x2c8524;

label_0x2c8520: ;

label_0x2c8524: ;
    r7 = DYMsg(self, @selector(gapPill));
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    r9 = DYMsg(self, @selector(gapLabel));
    r10 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"text");
    r11 = hook_or_fn_0x2bf78c(r9, r10, @"text");
    r12 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"accessibility");
    r13 = DYMsg(self, @selector(gapPill));
    r14 = DYMsg(r13, @selector(setAccessibilityLabel:), r12);
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r16 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xe0), 16);
    if (!r16) goto label_0x2c880c;

label_0x2c85ec: ;

label_0x2c85f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2c8600;
    r17 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2c8600: ;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r19 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r20 = DYMsg(r18, @selector(isEqual:), r19);
    if (!r20) goto label_0x2c8650;
    goto label_0x2c8664;
    r21 = DYMsg(profiles, @selector(objectForKeyedSubscript:), r18);
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"name");
    r23 = hook_or_fn_0x2a18cc(r22, @"name");
    r24 = DYMsg(r23, @selector(length));
    if (r24) goto label_0x2c86a4;

label_0x2c86a4: ;
    r25 = DYMsg(@"anchor:", @selector(stringByAppendingString:), r18);
    r26 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"score");
    r27 = hook_or_fn_0x2a1ab4(r26, @"score");
    r28 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayRank");
    r29 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r30 = hook_or_fn_0x2a1970(r29, @"avatarURLs");
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x538, &local_0x500, 7);
    r32 = DYMsg(r15, @selector(addObject:), r31);
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x2c85f0;
    r33 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xe0), 16);
    if (r33) goto label_0x2c85ec;
    r34 = DYMsg(teamScores, @selector(sortedArrayUsingComparator:), __global_block_0x2c93cc);
    r35 = hook_or_fn_0x29c0fc(@"pkTeamTotals", __global_block_0x2c93cc, (v29 - 0xe0));
    r36 = DYMsg(((r35 != 0) ? DYVal(r34 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x480, 16);
    if (!r36) goto label_0x2c8a04;

label_0x2c8870: ;

label_0x2c8874: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x2c8884;
    r37 = DYCallSDK(objc_enumerationMutation, ((r35 != 0) ? DYVal(r34 ) : DYVal(NSArray0__struct)));

label_0x2c8884: ;
    r38 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"score");
    r39 = hook_or_fn_0x2a1ab4(r38, @"score");
    r40 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"side");
    r41 = hook_or_fn_0x2a18cc(r40, @"side");
    r42 = DYMsg(r39, @selector(length));
    if (!r42) goto label_0x2c89e0;
    r43 = DYMsg(r41, @selector(length));
    if (!r43) goto label_0x2c89e0;
    r44 = DYMsg(@"team:", @selector(stringByAppendingString:), r41);
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %@ 队总分");
    r46 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x448, &local_0x410, 7);
    r47 = DYMsg(r15, @selector(addObject:), r46);
    if ((0 + 1) < r36) goto label_0x2c8874;
    r48 = DYMsg(((r35 != 0) ? DYVal(r34 ) : DYVal(NSArray0__struct)), @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x480, 16);
    if (r48) goto label_0x2c8870;
    r49 = DYMsg(r15, @selector(valueForKey:), @"key");
    r50 = DYMsg(self, @selector(shape));
    r51 = DYMsg(r49, @selector(isEqual:), r50);
    if ((r51 & 1)) goto label_0x2c8d7c;
    r52 = DYMsg(self, @selector(setShape:), r49);
    r53 = DYMsg(self, @selector(rowViews));
    r54 = DYMsg(r53, @selector(allKeys));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x390, 16);
    if (!r55) goto label_0x2c8b10;

label_0x2c8a8c: ;

label_0x2c8a90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2c8aa0;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x2c8aa0: ;
    r57 = DYMsg(r49, @selector(containsObject:), v8[0]);
    if ((r57 & 1)) goto label_0x2c8af8;
    r58 = DYMsg(self, @selector(rowViews));
    r59 = DYMsg(r58, @selector(objectForKeyedSubscript:), v8[0]);
    r60 = DYMsg(r59, @selector(removeFromSuperview));
    r61 = DYMsg(self, @selector(rowViews));
    r62 = DYMsg(r61, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r55) goto label_0x2c8a90;
    r63 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x390, 16);
    if (r63) goto label_0x2c8a8c;
    r64 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x310, 16);
    if (!r64) goto label_0x2c8c24;

label_0x2c8b44: ;

label_0x2c8b48: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2c8b58;
    r65 = DYCallSDK(objc_enumerationMutation, r15);

label_0x2c8b58: ;
    r66 = DYMsg(self, @selector(rowViews));
    r67 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r68 = DYMsg(r66, @selector(objectForKeyedSubscript:), r67);
    if (r68) goto label_0x2c8c0c;
    r69 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"team");
    r70 = DYMsg(r69, @selector(boolValue));
    r71 = DYMsg(DYMsg(objc_getClass("DY778LAPKScoreRow"), @selector(alloc)), @selector(initWithTeam:), r70);
    r72 = DYMsg(self, @selector(rowViews));
    r73 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r74 = DYMsg(r72, @selector(setObject:forKeyedSubscript:), r71, r73);
    if ((0 + 1) < r64) goto label_0x2c8b48;
    r75 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x310, 16);
    if (r75) goto label_0x2c8b44;
    r76 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x290, 16);
    if (!r76) goto label_0x2c8d78;

label_0x2c8c50: ;

label_0x2c8c54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2c8c64;
    r77 = DYCallSDK(objc_enumerationMutation, r49);

label_0x2c8c64: ;
    r78 = DYMsg(self, @selector(rowViews));
    r79 = DYMsg(r78, @selector(objectForKeyedSubscript:), v8[0]);
    r80 = DYMsg(self, @selector(stack));
    r81 = DYMsg(r80, @selector(arrangedSubviews));
    r82 = DYMsg(r81, @selector(count));
    if (1 >= r82) goto label_0x2c8d10;
    r83 = DYMsg(self, @selector(stack));
    r84 = DYMsg(r83, @selector(arrangedSubviews));
    r85 = DYMsg(r84, @selector(objectAtIndexedSubscript:), 1);
    if (r85 != r79) goto label_0x2c8d18;
    goto label_0x2c8d54;

label_0x2c8d18: ;
    r86 = DYMsg(self, @selector(stack));
    r87 = DYMsg(r86, @selector(removeArrangedSubview:), r79);
    r88 = DYMsg(self, @selector(stack));
    r89 = DYMsg(r88, @selector(insertArrangedSubview:atIndex:), r79, 1);

label_0x2c8d54: ;
    if ((0 + 1) < r76) goto label_0x2c8c54;
    r90 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x290, 16);
    if (r90) goto label_0x2c8c50;

label_0x2c8d7c: ;
    r91 = DYMsg(self, @selector(titleLabel));
    r92 = hook_or_fn_0x2bf78c(r91, ((w10 != 0) ? @"本场 PK · 结算排名" : ((w11 != 0) ? DYVal(@"PK 已结束 · 最后排名" ) : DYVal(@"本场 PK · 实时排名"))));
    r93 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (!r93) goto label_0x2c91c4;

label_0x2c8df4: ;

label_0x2c8df8: ;
    if ((*DYVal(v8)) == (*((w11 != 0) ? DYVal(@"PK 已结束 · 最后排名" ) : DYVal(@"本场 PK · 实时排名")))) goto label_0x2c8e08;
    r94 = DYCallSDK(objc_enumerationMutation, r15);

label_0x2c8e08: ;
    r95 = DYMsg(self, @selector(rowViews));
    r96 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r97 = DYMsg(r95, @selector(objectForKeyedSubscript:), r96);
    r98 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r99 = DYMsg(r97, @selector(name));
    r100 = DYMsg(r99, @selector(setText:), r98);
    r101 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"team");
    r102 = DYMsg(r101, @selector(boolValue));
    if ((r102 & 1)) goto label_0x2c8f98;
    r103 = DYMsg(r97, @selector(rank));
    r104 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"rank");
    r105 = hook_or_fn_0x2c673c(r103, r104, 0);
    r106 = DYMsg(r97, @selector(uid));
    r107 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r108 = DYMsg(r106, @selector(isEqual:), r107);
    if ((r108 & 1)) goto label_0x2c8f28;
    r109 = DYMsg(r97, @selector(value));
    r110 = DYMsg(r109, @selector(setText:), 0);

label_0x2c8f28: ;
    r111 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r112 = DYMsg(r97, @selector(setUid:), r111);
    r113 = DYMsg(r97, @selector(avatar));
    r114 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURLs");
    r115 = DYMsg(r97, @selector(uid));
    r116 = hook_or_fn_0x214234(r113, r114, r115);

label_0x2c8f98: ;
    r117 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"score");
    r118 = hook_or_fn_0x2a1ab4(r117, @"score");
    r119 = DYMsg(r97, @selector(value));
    r120 = DYMsg(r118, @selector(length));
    if (!r120) goto label_0x2c8ffc;
    r121 = hook_or_fn_0x2b3818(r118, @"score");
    goto label_0x2c9004;

label_0x2c8ffc: ;

label_0x2c9004: ;
    r122 = hook_or_fn_0x2bf78c(r119);
    if (!r120) goto label_0x2c9014;
    r123 = DYMsg(r118, @selector(hasPrefix:), @"-");
    if (!r123) goto label_0x2c9048;
    r124 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x2c9054;

label_0x2c9048: ;
    r125 = DYMsg(v0, @selector(labelColor));
    r126 = DYMsg(r97, @selector(value));
    r127 = DYMsg(r126, @selector(setTextColor:), r125);
    r128 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"team");
    r129 = DYMsg(r128, @selector(boolValue));
    if ((r129 & 1)) goto label_0x2c90fc;
    r130 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"rank");
    r131 = DYMsg(r130, @selector(length));
    if (!r131) goto label_0x2c90f8;
    r132 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"rank");
    r133 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %@ 名，");
    r134 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r135 = DYMsg(r118, @selector(length));
    if (!r135) goto label_0x2c914c;
    r136 = DYMsg(r118, @selector(stringByAppendingString:), @" 分");
    goto label_0x2c9154;

label_0x2c914c: ;

label_0x2c9154: ;
    r137 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@，%@");
    r138 = DYMsg(r97, @selector(setAccessibilityLabel:), r137);
    if (!r135) goto label_0x2c9188;
    if ((0 + 1) < v8) goto label_0x2c8df8;
    r139 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (r139) goto label_0x2c8df4;

label_0x2c91c4: ;
    if (stack_chk_guard != v8) goto label_0x2c9204;
    return;

label_0x2c9204: ;

label_0x2c8650: ;
label_0x2c8664: ;
label_0x2c880c: ;
label_0x2c89e0: ;
label_0x2c8a04: ;
label_0x2c8af8: ;
label_0x2c8b10: ;
label_0x2c8c0c: ;
label_0x2c8c24: ;
label_0x2c8d10: ;
label_0x2c8d78: ;
label_0x2c9014: ;
label_0x2c9054: ;
label_0x2c90f8: ;
label_0x2c90fc: ;
label_0x2c9188: ;
    return;
}

// [0x2c9208..0x2c9214]
- (id)stack {
    return self->_stack;
}

// [0x2c9214..0x2c9240]
- (void)setStack:(id)stack {
    self->_stack = stack;
    return;
}

// [0x2c9240..0x2c924c]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x2c924c..0x2c9278]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x2c9278..0x2c9284]
- (id)gapLabel {
    return self->_gapLabel;
}

// [0x2c9284..0x2c92b0]
- (void)setGapLabel:(id)gapLabel {
    self->_gapLabel = gapLabel;
    return;
}

// [0x2c92b0..0x2c92bc]
- (id)gapPill {
    return self->_gapPill;
}

// [0x2c92bc..0x2c92e8]
- (void)setGapPill:(id)gapPill {
    self->_gapPill = gapPill;
    return;
}

// [0x2c92e8..0x2c92f4]
- (id)titleLine {
    return self->_titleLine;
}

// [0x2c92f4..0x2c9320]
- (void)setTitleLine:(id)titleLine {
    self->_titleLine = titleLine;
    return;
}

// [0x2c9320..0x2c932c]
- (id)rowViews {
    return self->_rowViews;
}

// [0x2c932c..0x2c9358]
- (void)setRowViews:(id)rowViews {
    self->_rowViews = rowViews;
    return;
}

// [0x2c9358..0x2c9364]
- (id)shape {
    return self->_shape;
}

// [0x2c9364..0x2c9370]
- (void)setShape:(id)shape {
    self->_shape = shape;
    return;
}

// [0x2c9370..0x2c937c]
- (id)seatOrder {
    return self->_seatOrder;
}

// [0x2c937c..0x2c9388]
- (void)setSeatOrder:(id)seatOrder {
    self->_seatOrder = seatOrder;
    return;
}


@end
