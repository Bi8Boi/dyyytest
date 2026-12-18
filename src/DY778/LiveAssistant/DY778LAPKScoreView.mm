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
    r1 = [(id)arg1 objectForKeyedSubscript:@"side"];
    r2 = [(id)r1 longLongValue];
    r3 = [(id)arg2 objectForKeyedSubscript:@"side"];
    r4 = [(id)r3 longLongValue];
    return ((r2 >= r4) ? (r2 hi r4) : 0);
}

// [0x2c9430..0x2c9508] // Refs: DAITheme, UIColor, UIFont
DYVal hook_or_fn_0x2c9430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (arg1 == 1) goto label_0x2c9468;
    if (arg1 != 2) goto label_0x2c947c;
    r1 = [UIColor systemOrangeColor];
    goto label_0x2c948c;
    r2 = [UIColor systemTealColor];
    goto label_0x2c948c;
    r3 = [DAITheme monoAccentBg];
    r4 = [(id)arg0 setTextColor:r3];
    r5 = [(id)r3 colorWithAlphaComponent:r3];
    r6 = [(id)arg0 setBackgroundColor:r5];
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 setCornerRadius:10];
    r9 = [(id)arg0 setClipsToBounds:1];
    r10 = [UIFont systemFontOfSize:1 weight:arg3];
    r11 = [(id)arg0 setFont:r10];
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
    r1 = [DY778LABand class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2c9610;
    r3 = [(id)arg0 badge];
    r4 = [(id)r3 setText:arg1];
    r5 = [(id)arg1 length];
    r6 = [(id)arg0 badge];
    r7 = [(id)r6 setHidden:(r5 == 0)];
    r8 = [(id)arg1 length];
    if (!r8) goto label_0x2c95cc;
    r9 = [(id)arg0 title];
    r10 = [(id)r9 text];
    r11 = [NSString stringWithFormat:@"%@，%@"];
    goto label_0x2c95f0;

label_0x2c95cc: ;
    r12 = [(id)arg0 title];
    r13 = [(id)r12 text];
    r14 = [(id)arg0 setAccessibilityLabel:r13];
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
    r1 = [[DY778LABand alloc] initWithReuseIdentifier:0];
    r2 = [DAITheme canvasBg];
    r3 = [(id)r1 contentView];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [UIBackgroundConfiguration clearConfiguration];
    r6 = [(id)r1 setBackgroundConfiguration:r5];
    r7 = [UIImage systemImageNamed:arg1];
    r8 = [[UIImageView alloc] initWithImage:r7];
    r9 = [DAITheme monoAccentBg];
    r10 = [(id)r8 setTintColor:r9];
    r11 = [(id)r8 setContentMode:1];
    r12 = [(id)r8 widthAnchor];
    r13 = [(id)r12 constraintEqualToConstant:1];
    r14 = [(id)r13 setActive:1];
    if (!arg3) goto label_0x2c97f0;
    r15 = [(id)r8 heightAnchor];
    r16 = [(id)r15 constraintEqualToConstant:1];
    r17 = [(id)r16 setActive:1];
    r18 = [(id)r8 layer];
    r19 = [(id)r18 setCornerRadius:17];
    r20 = [(id)r8 setClipsToBounds:1];
    r21 = [(id)r8 setContentMode:2];
    r22 = hook_or_fn_0x214234(r8, arg3, ((v4 == 0) ? @"" : v4), arg3);
    goto label_0x2c97f4;

label_0x2c97f0: ;

label_0x2c97f4: ;
    r23 = [UIColor labelColor];
    r24 = hook_or_fn_0x2bf874(r23, 0);
    r25 = [(id)r24 setNumberOfLines:0];
    r26 = [(id)r24 setText:arg0];
    r27 = [DAITheme monoAccentBg];
    r28 = hook_or_fn_0x2bf874(r27, 1, arg0);
    r29 = [(id)r28 setText:arg2];
    r30 = [(id)r28 setNumberOfLines:0];
    r31 = [(id)r28 setContentHuggingPriority:0 forAxis:v3];
    if (!arg3) goto label_0x2c9a28;
    r32 = [UIView new];
    r33 = [DAITheme cardBg];
    r34 = [(id)r32 setBackgroundColor:r33];
    r35 = [(id)r32 layer];
    r36 = [(id)r35 setCornerRadius:20];
    r37 = [(id)r32 layer];
    r38 = [(id)r37 setCornerCurve:(*kCACornerCurveContinuous)];
    r39 = [(id)r32 setClipsToBounds:1];
    r40 = [(id)r32 layer];
    r41 = [(id)r40 setMaskedCorners:3];
    r42 = [(id)r1 contentView];
    r43 = hook_or_fn_0x2c021c(r32, r42, 3);
    r44 = [UIView new];
    r45 = [DAITheme monoAccentBg];
    r46 = [(id)r45 colorWithAlphaComponent:3];
    r47 = [(id)r44 setBackgroundColor:r46];
    r48 = hook_or_fn_0x2c021c(r44, r32, r46);
    r49 = [NSArray arrayWithObjects:&local_0x38 count:2];
    r50 = hook_or_fn_0x2bf950(r49, 1, &local_0x38, 2);
    r51 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r52 = hook_or_fn_0x2bf950(r51, 0, &local_0x28, 2);
    r53 = hook_or_fn_0x2c021c(r52, r44, &local_0x28, 2);
    goto label_0x2c9a8c;

label_0x2c9a28: ;
    r54 = [(id)r28 setTextAlignment:2];
    r55 = [NSArray arrayWithObjects:&local_0x10 count:3];
    r56 = hook_or_fn_0x2bf950(r55, 0, &local_0x10, 3);
    r57 = [(id)r1 contentView];
    r58 = hook_or_fn_0x2c021c(r56, r57, &local_0x10, 3);
    r59 = [(id)r1 setIsAccessibilityElement:1];
    r60 = [(id)r1 setAccessibilityTraits:(*UIAccessibilityTraitHeader)];
    r61 = [(id)r1 setTitle:r24];
    r62 = [(id)r1 setBadge:r28];
    r63 = hook_or_fn_0x2c9508(r1, arg2, r28, 3);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2c9b00;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x2c843c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = hook_or_fn_0x2c69e4(r1, @selector(initWithFrame:), r2);
    r5 = [DAITheme monoAccentBg];
    r6 = hook_or_fn_0x2bf874(r5, 0, r2);
    r1->_titleLabel = r6;
    r7 = [r1->_titleLabel accessibilityTraits];
    r8 = [r1->_titleLabel setAccessibilityTraits:r2];
    r9 = [r1->_titleLabel setNumberOfLines:2];
    r10 = [UIColor labelColor];
    r11 = hook_or_fn_0x2bf874(r10, 1, 2);
    r1->_gapLabel = r11;
    r12 = [r1->_gapLabel setNumberOfLines:0];
    r13 = [r1->_gapLabel setTextAlignment:1];
    r14 = [DY778LAValuePill new];
    r1->_gapPill = r14;
    r15 = [UIColor systemOrangeColor];
    r16 = [(id)r15 colorWithAlphaComponent:1];
    r17 = [r1->_gapPill setBackgroundColor:r16];
    r18 = [r1->_gapPill setHidden:1];
    r19 = hook_or_fn_0x2c021c(r1->_gapLabel, r1->_gapPill, 1);
    r20 = [r1->_gapPill setIsAccessibilityElement:1];
    r21 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r22 = hook_or_fn_0x2bf950(r21, 0, &local_0x18, 2);
    r1->_titleLine = r22;
    r23 = [r1->_titleLabel setContentHuggingPriority:0 forAxis:2];
    r24 = [NSArray arrayWithObjects:&local_0x10 count:1];
    r25 = hook_or_fn_0x2bf950(r24, 1, &local_0x10, 1);
    r1->_stack = r25;
    r26 = hook_or_fn_0x2c021c(r1->_stack, r4, &local_0x10, 1);
    r27 = [NSMutableDictionary new];
    r1->_rowViews = r27;
    r28 = [r1->_gapPill widthAnchor];
    r29 = [(id)r4 widthAnchor];
    r30 = [(id)r28 constraintLessThanOrEqualToAnchor:r29 multiplier:1];
    r31 = [(id)r30 setActive:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2c845c;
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
    r1 = [self seatOrder];
    r2 = hook_or_fn_0x2b3f54(bindSeats, r1, bindSeats, teamScores);
    r3 = [(id)r2 valueForKey:@"uid"];
    r4 = [self setSeatOrder:r3];
    r5 = hook_or_fn_0x2b44c4(r2, teamScores, r3, teamScores);
    if (!r5) goto label_0x2c8520;
    r6 = hook_or_fn_0x29c0fc(@"pkGap", teamScores, r3, teamScores);
    goto label_0x2c8524;

label_0x2c8520: ;

label_0x2c8524: ;
    r7 = [self gapPill];
    r8 = [(id)r7 setHidden:1];
    r9 = [self gapLabel];
    r10 = [(id)r5 objectForKeyedSubscript:@"text"];
    r11 = hook_or_fn_0x2bf78c(r9, r10, @"text");
    r12 = [(id)r5 objectForKeyedSubscript:@"accessibility"];
    r13 = [self gapPill];
    r14 = [(id)r13 setAccessibilityLabel:r12];
    r15 = [NSMutableArray new];
    r16 = [(id)r2 countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0xe0) count:16];
    if (!r16) goto label_0x2c880c;

label_0x2c85ec: ;

label_0x2c85f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2c8600;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2c8600: ;
    r18 = [v8[0] objectForKeyedSubscript:@"uid"];
    r19 = [anchor objectForKeyedSubscript:@"uid"];
    r20 = [(id)r18 isEqual:r19];
    if (!r20) goto label_0x2c8650;
    goto label_0x2c8664;
    r21 = [profiles objectForKeyedSubscript:r18];
    r22 = [(id)r21 objectForKeyedSubscript:@"name"];
    r23 = hook_or_fn_0x2a18cc(r22, @"name");
    r24 = [(id)r23 length];
    if (r24) goto label_0x2c86a4;

label_0x2c86a4: ;
    r25 = [@"anchor:" stringByAppendingString:r18];
    r26 = [v8[0] objectForKeyedSubscript:@"score"];
    r27 = hook_or_fn_0x2a1ab4(r26, @"score");
    r28 = [v8[0] objectForKeyedSubscript:@"displayRank"];
    r29 = [(id)r21 objectForKeyedSubscript:@"avatarURLs"];
    r30 = hook_or_fn_0x2a1970(r29, @"avatarURLs");
    r31 = [NSDictionary dictionaryWithObjects:&local_0x538 forKeys:&local_0x500 count:7];
    r32 = [(id)r15 addObject:r31];
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x2c85f0;
    r33 = [(id)r2 countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0xe0) count:16];
    if (r33) goto label_0x2c85ec;
    r34 = [teamScores sortedArrayUsingComparator:__global_block_0x2c93cc];
    r35 = hook_or_fn_0x29c0fc(@"pkTeamTotals", __global_block_0x2c93cc, (v29 - 0xe0));
    r36 = [((r35 != 0) ? r34 : NSArray0__struct) countByEnumeratingWithState:&local_0x190 objects:&local_0x480 count:16];
    if (!r36) goto label_0x2c8a04;

label_0x2c8870: ;

label_0x2c8874: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x2c8884;
    r37 = DY_SDK_CALL(objc_enumerationMutation, ((r35 != 0) ? r34 : NSArray0__struct));

label_0x2c8884: ;
    r38 = [v8[0] objectForKeyedSubscript:@"score"];
    r39 = hook_or_fn_0x2a1ab4(r38, @"score");
    r40 = [v8[0] objectForKeyedSubscript:@"side"];
    r41 = hook_or_fn_0x2a18cc(r40, @"side");
    r42 = [(id)r39 length];
    if (!r42) goto label_0x2c89e0;
    r43 = [(id)r41 length];
    if (!r43) goto label_0x2c89e0;
    r44 = [@"team:" stringByAppendingString:r41];
    r45 = [NSString stringWithFormat:@"第 %@ 队总分"];
    r46 = [NSDictionary dictionaryWithObjects:&local_0x448 forKeys:&local_0x410 count:7];
    r47 = [(id)r15 addObject:r46];
    if ((0 + 1) < r36) goto label_0x2c8874;
    r48 = [((r35 != 0) ? r34 : NSArray0__struct) countByEnumeratingWithState:&local_0x190 objects:&local_0x480 count:16];
    if (r48) goto label_0x2c8870;
    r49 = [(id)r15 valueForKey:@"key"];
    r50 = [self shape];
    r51 = [(id)r49 isEqual:r50];
    if ((r51 & 1)) goto label_0x2c8d7c;
    r52 = [self setShape:r49];
    r53 = [self rowViews];
    r54 = [(id)r53 allKeys];
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x150 objects:&local_0x390 count:16];
    if (!r55) goto label_0x2c8b10;

label_0x2c8a8c: ;

label_0x2c8a90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2c8aa0;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x2c8aa0: ;
    r57 = [(id)r49 containsObject:v8[0]];
    if ((r57 & 1)) goto label_0x2c8af8;
    r58 = [self rowViews];
    r59 = [(id)r58 objectForKeyedSubscript:v8[0]];
    r60 = [(id)r59 removeFromSuperview];
    r61 = [self rowViews];
    r62 = [(id)r61 removeObjectForKey:v8[0]];
    if ((0 + 1) < r55) goto label_0x2c8a90;
    r63 = [(id)r54 countByEnumeratingWithState:&local_0x150 objects:&local_0x390 count:16];
    if (r63) goto label_0x2c8a8c;
    r64 = [(id)r15 countByEnumeratingWithState:&local_0x110 objects:&local_0x310 count:16];
    if (!r64) goto label_0x2c8c24;

label_0x2c8b44: ;

label_0x2c8b48: ;
    if ((*v8) == (*v8)) goto label_0x2c8b58;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x2c8b58: ;
    r66 = [self rowViews];
    r67 = [v8[0] objectForKeyedSubscript:@"key"];
    r68 = [(id)r66 objectForKeyedSubscript:r67];
    if (r68) goto label_0x2c8c0c;
    r69 = [v8[0] objectForKeyedSubscript:@"team"];
    r70 = [(id)r69 boolValue];
    r71 = [[DY778LAPKScoreRow alloc] initWithTeam:r70];
    r72 = [self rowViews];
    r73 = [v8[0] objectForKeyedSubscript:@"key"];
    r74 = [(id)r72 setObject:r71 forKeyedSubscript:r73];
    if ((0 + 1) < r64) goto label_0x2c8b48;
    r75 = [(id)r15 countByEnumeratingWithState:&local_0x110 objects:&local_0x310 count:16];
    if (r75) goto label_0x2c8b44;
    r76 = [(id)r49 countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (!r76) goto label_0x2c8d78;

label_0x2c8c50: ;

label_0x2c8c54: ;
    if ((*v8) == (*v8)) goto label_0x2c8c64;
    r77 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x2c8c64: ;
    r78 = [self rowViews];
    r79 = [(id)r78 objectForKeyedSubscript:v8[0]];
    r80 = [self stack];
    r81 = [(id)r80 arrangedSubviews];
    r82 = [(id)r81 count];
    if (1 >= r82) goto label_0x2c8d10;
    r83 = [self stack];
    r84 = [(id)r83 arrangedSubviews];
    r85 = [(id)r84 objectAtIndexedSubscript:1];
    if (r85 != r79) goto label_0x2c8d18;
    goto label_0x2c8d54;

label_0x2c8d18: ;
    r86 = [self stack];
    r87 = [(id)r86 removeArrangedSubview:r79];
    r88 = [self stack];
    r89 = [(id)r88 insertArrangedSubview:r79 atIndex:1];

label_0x2c8d54: ;
    if ((0 + 1) < r76) goto label_0x2c8c54;
    r90 = [(id)r49 countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (r90) goto label_0x2c8c50;

label_0x2c8d7c: ;
    r91 = [self titleLabel];
    r92 = hook_or_fn_0x2bf78c(r91, ((w10 != 0) ? @"本场 PK · 结算排名" : ((w11 != 0) ? @"PK 已结束 · 最后排名" : @"本场 PK · 实时排名")));
    r93 = [(id)r15 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r93) goto label_0x2c91c4;

label_0x2c8df4: ;

label_0x2c8df8: ;
    if ((*v8) == (*((w11 != 0) ? @"PK 已结束 · 最后排名" : @"本场 PK · 实时排名"))) goto label_0x2c8e08;
    r94 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x2c8e08: ;
    r95 = [self rowViews];
    r96 = [v8[0] objectForKeyedSubscript:@"key"];
    r97 = [(id)r95 objectForKeyedSubscript:r96];
    r98 = [v8[0] objectForKeyedSubscript:@"name"];
    r99 = [(id)r97 name];
    r100 = [(id)r99 setText:r98];
    r101 = [v8[0] objectForKeyedSubscript:@"team"];
    r102 = [(id)r101 boolValue];
    if ((r102 & 1)) goto label_0x2c8f98;
    r103 = [(id)r97 rank];
    r104 = [v8[0] objectForKeyedSubscript:@"rank"];
    r105 = hook_or_fn_0x2c673c(r103, r104, 0);
    r106 = [(id)r97 uid];
    r107 = [v8[0] objectForKeyedSubscript:@"uid"];
    r108 = [(id)r106 isEqual:r107];
    if ((r108 & 1)) goto label_0x2c8f28;
    r109 = [(id)r97 value];
    r110 = [(id)r109 setText:0];

label_0x2c8f28: ;
    r111 = [v8[0] objectForKeyedSubscript:@"uid"];
    r112 = [(id)r97 setUid:r111];
    r113 = [(id)r97 avatar];
    r114 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r115 = [(id)r97 uid];
    r116 = hook_or_fn_0x214234(r113, r114, r115);

label_0x2c8f98: ;
    r117 = [v8[0] objectForKeyedSubscript:@"score"];
    r118 = hook_or_fn_0x2a1ab4(r117, @"score");
    r119 = [(id)r97 value];
    r120 = [(id)r118 length];
    if (!r120) goto label_0x2c8ffc;
    r121 = hook_or_fn_0x2b3818(r118, @"score");
    goto label_0x2c9004;

label_0x2c8ffc: ;

label_0x2c9004: ;
    r122 = hook_or_fn_0x2bf78c(r119);
    if (!r120) goto label_0x2c9014;
    r123 = [(id)r118 hasPrefix:@"-"];
    if (!r123) goto label_0x2c9048;
    r124 = [UIColor systemRedColor];
    goto label_0x2c9054;

label_0x2c9048: ;
    r125 = [(id)v0 labelColor];
    r126 = [(id)r97 value];
    r127 = [(id)r126 setTextColor:r125];
    r128 = [v8[0] objectForKeyedSubscript:@"team"];
    r129 = [(id)r128 boolValue];
    if ((r129 & 1)) goto label_0x2c90fc;
    r130 = [v8[0] objectForKeyedSubscript:@"rank"];
    r131 = [(id)r130 length];
    if (!r131) goto label_0x2c90f8;
    r132 = [v8[0] objectForKeyedSubscript:@"rank"];
    r133 = [NSString stringWithFormat:@"第 %@ 名，"];
    r134 = [v8[0] objectForKeyedSubscript:@"name"];
    r135 = [(id)r118 length];
    if (!r135) goto label_0x2c914c;
    r136 = [(id)r118 stringByAppendingString:@" 分"];
    goto label_0x2c9154;

label_0x2c914c: ;

label_0x2c9154: ;
    r137 = [NSString stringWithFormat:@"%@%@，%@"];
    r138 = [(id)r97 setAccessibilityLabel:r137];
    if (!r135) goto label_0x2c9188;
    if ((0 + 1) < v8) goto label_0x2c8df8;
    r139 = [(id)r15 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r139) goto label_0x2c8df4;

label_0x2c91c4: ;
    if ((*stack_chk_guard) != v8) goto label_0x2c9204;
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

// [0x2c9388..0x2c93cc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
