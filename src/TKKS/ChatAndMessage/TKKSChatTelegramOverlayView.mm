// ============================================================================
//  TKKSChatTelegramOverlayView.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatTelegramOverlayView : UIView
//  Layout    : Binary Class @ 0x881a60 | Instance Size: 152 bytes
//  Members   : 18 ivars, 18 properties, 48 methods, 4 helper/hook funcs
//  Class Refs: NSArray, NSMutableArray, TKKSConfig, TKKSImageLoader, UIButton, UIColor, UIFont, UIImage (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x12cb98..0x12cbc4] // Refs: UIColor
DYVal hook_or_fn_0x12cb98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
}

// [0x12cbc4..0x12cbc8]
DYVal hook_or_fn_0x12cbc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutIfNeeded];
}

// [0x12cbc8..0x12cbec]
DYVal hook_or_fn_0x12cbc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x12cbec..0x12cc5c] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x12cbec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21;
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:v21 weight:arg3];
    r2 = [UIImage systemImageNamed:arg0 withConfiguration:r1];
    return r2;
}

#pragma mark - @implementation TKKSChatTelegramOverlayView

@implementation TKKSChatTelegramOverlayView

// [0x12b270..0x12b3e0]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x12b3d4;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [NSMutableArray array];
    r1->_railButtons = r4;
    r5 = [NSMutableArray array];
    r1->_railGlassViews = r5;
    r6 = hook_or_fn_0x12cc90(r1->_railGlassViews, @selector(initWithFrame:), r2);
    r1->_namePill = r6;
    r7 = [[UILabel alloc] init];
    r1->_nameLabel = r7;
    r8 = [UIFont systemFontOfSize:r2 weight:v3];
    r9 = [r1->_nameLabel setFont:r8];
    r10 = [r1->_nameLabel setLineBreakMode:4];
    r11 = [r1->_namePill contentView];
    r12 = [(id)r11 addSubview:r1->_nameLabel];
    r13 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(namePillTapped)];
    r14 = [r1->_namePill addGestureRecognizer:r13];
    r15 = [(id)r1 addSubview:r1->_namePill];
    r16 = [[UIView alloc] init];
    r1->_rail = r16;
    r17 = [UIColor clearColor];
    r18 = [r1->_rail setBackgroundColor:r17];
    r19 = [(id)r1 addSubview:r1->_rail];

label_0x12b3d4: ;
    return r1;
}

// [0x12b3e0..0x12b42c]
- (void)namePillTapped {
    DYVal r1, r2;
    r1 = [self onTapDetail];
    if (!r1) goto label_0x12b424;
    r2 = [self onTapDetail];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x12b424: ;
    return;
}

// [0x12b42c..0x12b4c0]
- (id)currentItems {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [NSMutableArray array];
    r2 = [self expanded];
    if (!r2) goto label_0x12b480;
    r3 = [(id)r1 addObject:@"close"];
    r4 = [self showCall];
    if (!r4) goto label_0x12b480;
    r5 = [(id)r1 addObject:@"call"];

label_0x12b480: ;
    r6 = [(id)r1 addObject:@"back"];
    r7 = [(id)r1 addObject:@"avatar"];
    r8 = [self expanded];
    r9 = [(id)r1 addObject:((r8 != 0) ? @"detail" : @"more")];
    return r1;
}

// [0x12b4c0..0x12b91c]
- (void)rebuildRailButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x20, local_0x48, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self railGlassViews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0x100) count:16];
    if (!r2) goto label_0x12b538;

label_0x12b504: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x12b514;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x12b514: ;
    r4 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r2) goto label_0x12b508;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0x100) count:16];
    if (r5) goto label_0x12b504;
    r6 = [self railButtons];
    r7 = [(id)r6 removeAllObjects];
    r8 = [self railGlassViews];
    r9 = [(id)r8 removeAllObjects];
    r10 = [TKKSConfig shared];
    r11 = [self currentItems];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r12) goto label_0x12b8d8;

label_0x12b5c0: ;

label_0x12b5cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x12b5dc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [UIButton buttonWithType:0];
    r15 = [(id)r14 setAccessibilityIdentifier:(*v8)[0]];
    r16 = hook_or_fn_0x12cb98(r15, (*v8)[0]);
    r17 = [(id)r14 setTintColor:r16];
    r18 = [(*v8)[0] isEqualToString:@"avatar"];
    if (!r18) goto label_0x12b678;
    r19 = [(id)r14 imageView];
    r20 = [(id)r19 setContentMode:2];
    r21 = [(id)r14 setClipsToBounds:1];
    r22 = [self avatarImage];
    if (!r22) goto label_0x12b784;
    r23 = [self avatarImage];
    r24 = [(id)r14 setImage:r23 forState:0];
    goto label_0x12b6b0;

label_0x12b678: ;
    r25 = [@{@"back": @"chevron.left", @"call": @"phone", @"close": @"xmark", @"detail": @"info.circle", @"more": @"ellipsis"} objectForKeyedSubscript:(*v8)[0]];
    r26 = hook_or_fn_0x12cbec(r25, (*v8)[0]);
    r27 = [(id)r14 setImage:r26 forState:0];
    r28 = [(id)r14 addTarget:self action:@selector(railButtonTapped:) forControlEvents:64];
    r29 = [(*v8)[0] isEqualToString:@"avatar"];
    if ((r29 & 1)) goto label_0x12b6e0;
    r30 = [(*v8)[0] isEqualToString:@"more"];
    if ((r30 & 1)) goto label_0x12b6e0;
    r31 = [(*v8)[0] isEqualToString:@"detail"];
    if (!r31) goto label_0x12b854;

label_0x12b6e0: ;
    if (0) goto label_0x12b73c;
    r32 = [(id)r10 telegramRailButtonSize];
    r33 = [(id)r10 telegramRailAlpha];
    r34 = hook_or_fn_0x12cc90(r33);
    r35 = [self rail];
    r36 = [(id)r35 addSubview:r34];
    r37 = [self railGlassViews];
    r38 = [(id)r37 addObject:r34];

label_0x12b73c: ;
    r39 = [(id)r34 contentView];
    r40 = [(id)r39 addSubview:r14];
    r41 = [self railButtons];
    r42 = [(id)r41 addObject:r14];
    if ((0 + 1) < r12) goto label_0x12b5cc;
    goto label_0x12b8c8;

label_0x12b784: ;
    r43 = hook_or_fn_0x12cbec(@"person.crop.circle");
    r44 = [(id)r14 setImage:r43 forState:0];
    r45 = [self avatarURL];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x12b6b0;
    *&local_0x48 = /* weak */ r14;
    r47 = [TKKSImageLoader shared];
    r48 = [self avatarURL];
    r49 = [(id)r14 imageView];
    r50 = [(id)r47 loadURL:r48 placeholder:0 title:0 intoImageView:r49 completion:&local_0x20];
    goto label_0x12b6b0;

label_0x12b854: ;
    r51 = [(id)r10 telegramRailButtonSize];
    r52 = [(id)r10 telegramRailAlpha];
    r53 = hook_or_fn_0x12cc90(r52);
    r54 = [(id)r53 contentView];
    r55 = [(id)r54 addSubview:r14];
    r56 = [self rail];
    r57 = [(id)r56 addSubview:r53];
    r58 = [self railGlassViews];
    r59 = [(id)r58 addObject:r53];
    goto label_0x12b754;
    r60 = [(id)r11 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r60) goto label_0x12b5c0;
    if ((*stack_chk_guard) != v8) goto label_0x12b8f8;
    return;

label_0x12b8f8: ;
    goto label_0x12b90c;
    goto label_0x12b918;
    r61 = __Unwind_Resume(&local_0x48);

label_0x12b508: ;
label_0x12b538: ;
label_0x12b5dc: ;
label_0x12b6b0: ;
label_0x12b754: ;
label_0x12b8c8: ;
label_0x12b8d8: ;
label_0x12b90c: ;
label_0x12b918: ;
    return;
}

// [0x12b91c..0x12bb90]
- (void)railButtonTapped:(id)railButtonTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x28, local_0x50, local_0x80, local_0xb8;
    DYVal v2, v5, v6, v7;
    r1 = [railButtonTapped accessibilityIdentifier];
    r2 = [(id)r1 isEqualToString:@"more"];
    if ((r2 & 1)) goto label_0x12b964;
    r3 = [(id)r1 isEqualToString:@"close"];
    if (!r3) goto label_0x12bac4;

label_0x12b964: ;
    r4 = [self expanded];
    r5 = [self setExpanded:v2];
    r6 = [self rebuildRailButtons];
    r7 = [self setNeedsLayout];
    r8 = [self layoutIfNeeded];

label_0x12b9cc: ;
    r9 = [self railGlassViews];
    r10 = [(id)r9 count];
    if (0 >= r10) goto label_0x12ba78;
    r11 = [self railGlassViews];
    r12 = [(id)r11 objectAtIndexedSubscript:0];
    r13 = [(id)r12 setAlpha:0.0];
    r14 = DY_SDK_CALL(CGAffineTransformMakeScale, r13, 0);
    r15 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r14, 0);
    r16 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x80, &local_0x50, 0);
    r17 = [(id)r12 setTransform:&local_0x80];
    r18 = [UIView animateWithDuration:2 delay:&local_0x28 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&local_0xb8];
    goto label_0x12b9cc;

label_0x12ba78: ;
    r19 = [UIView animateWithDuration:2 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x12bac4: ;
    r20 = [(id)r1 isEqualToString:@"call"];
    if (!r20) goto label_0x12bb00;
    r21 = [self onTapCall];
    if (!r21) goto label_0x12bab4;
    r22 = [self onTapCall];
    goto label_0x12bb84;

label_0x12bb00: ;
    r23 = [(id)r1 isEqualToString:@"back"];
    if (!r23) goto label_0x12bb3c;
    r24 = [self onTapBack];
    if (!r24) goto label_0x12bab4;
    r25 = [self onTapBack];
    goto label_0x12bb84;

label_0x12bb3c: ;
    r26 = [(id)r1 isEqualToString:@"avatar"];
    if ((r26 & 1)) goto label_0x12bb5c;
    r27 = [(id)r1 isEqualToString:@"detail"];
    if (!r27) goto label_0x12bab4;

label_0x12bb5c: ;
    r28 = [self onTapDetail];
    if (!r28) goto label_0x12bab4;
    r29 = [self onTapDetail];
    (r29[0x10])(r29);
    return;
    goto label_0x12bab4;

label_0x12bab4: ;
label_0x12bb84: ;
    return;
}

// [0x12bb90..0x12bc88]
- (void)restoreStreakView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self streakView];
    if (!r1) goto label_0x12bc7c;
    r2 = [(id)r1 superview];
    r3 = [self namePill];
    r4 = [(id)r3 contentView];
    if (r2 != r4) goto label_0x12bc7c;
    r5 = [self streakOriginalInteraction];
    r6 = [(id)r1 setUserInteractionEnabled:r5];
    r7 = [self streakOriginalTranslates];
    r8 = [(id)r1 setTranslatesAutoresizingMaskIntoConstraints:r7];
    r9 = [self streakOriginalSuperview];
    if (!r9) goto label_0x12bc74;
    r10 = [self streakOriginalIndex];
    r11 = [(id)r9 subviews];
    r12 = [(id)r11 count];
    r13 = [(id)r9 insertSubview:r1 atIndex:((r10 < r12) ? r10 : r12)];
    r14 = [self streakOriginalFrame];
    r15 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x12bc78;
    r16 = [(id)r1 removeFromSuperview];

label_0x12bc7c: ;
    return;

label_0x12bc74: ;
label_0x12bc78: ;
    return;
}

// [0x12bc88..0x12be5c]
- (void)adoptStreakView:(id)adoptStreakView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0;
    DYVal v2, v30;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 telegramSparkEnabled];
    if (!adoptStreakView) goto label_0x12bdb0;
    if (!r2) goto label_0x12bdb0;
    r3 = adoptStreakView.isHidden;
    if ((r3 & 1)) goto label_0x12bdb0;
    r4 = adoptStreakView.alpha;
    if (adoptStreakView <= 0.05) goto label_0x12bdb0;
    r5 = adoptStreakView.bounds;
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, adoptStreakView);
    if (adoptStreakView <= 4) goto label_0x12bdb0;
    r7 = adoptStreakView.bounds;
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, adoptStreakView);
    if (adoptStreakView <= 4) goto label_0x12bdb0;
    r9 = adoptStreakView.superview;
    r10 = [self namePill];
    r11 = [(id)r10 contentView];
    r12 = [self setStreakView:adoptStreakView];
    if (r9 == r11) goto label_0x12bdb8;
    r13 = adoptStreakView.superview;
    r14 = [self setStreakOriginalSuperview:r13];
    r15 = adoptStreakView.superview;
    if (!r15) goto label_0x12bdc8;
    r16 = adoptStreakView.superview;
    r17 = [(id)r16 subviews];
    r18 = [(id)r17 indexOfObject:adoptStreakView];
    goto label_0x12bdcc;

label_0x12bdb0: ;
    r19 = [self restoreStreakView];
    return;

label_0x12bdc8: ;

label_0x12bdcc: ;
    r20 = [self setStreakOriginalIndex:v2];
    if (!r15) goto label_0x12bde0;
    r21 = adoptStreakView.frame;
    r22 = [self setStreakOriginalFrame:v2];
    r23 = [adoptStreakView isUserInteractionEnabled];
    r24 = [self setStreakOriginalInteraction:r23];
    r25 = [adoptStreakView translatesAutoresizingMaskIntoConstraints];
    r26 = [self setStreakOriginalTranslates:r25];
    r27 = [adoptStreakView setUserInteractionEnabled:0];
    r28 = [adoptStreakView setTranslatesAutoresizingMaskIntoConstraints:1];
    r29 = [adoptStreakView setAutoresizingMask:0];
    r30 = [adoptStreakView setTransform:&local_0x0];
    r31 = [self namePill];
    r32 = [(id)r31 contentView];
    r33 = [(id)r32 addSubview:adoptStreakView];
    goto label_0x12bdb8;

label_0x12bdb8: ;
label_0x12bde0: ;
    return;
}

// [0x12be5c..0x12bfa0]
- (void)updateWithTitle:(id)title avatarImage:(id)avatarImage avatarURL:(id)avatarURL showCallButton:(BOOL)showCallButton streakView:(id)streakView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = title.length;
    r2 = [self nameLabel];
    r3 = [(id)r2 setText:((r1 == 0) ? @"聊天" : title)];
    r4 = [self showCall];
    if (showCallButton == r4) goto label_0x12bed8;
    goto label_0x12bf28;

label_0x12bed8: ;
    r5 = [self avatarImage];
    if (avatarImage == r5) goto label_0x12bef8;
    goto label_0x12bf24;

label_0x12bef8: ;
    r6 = [self avatarURL];
    r7 = [avatarURL isEqualToString:((r6 == 0) ? @"" : r6)];

label_0x12bf28: ;
    r8 = [self setShowCall:showCallButton];
    if (!avatarImage) goto label_0x12bf40;
    r9 = [self setAvatarImage:avatarImage];
    r10 = avatarURL.length;
    if (!r10) goto label_0x12bf50;
    r11 = [self setAvatarURL:avatarURL];

label_0x12bf50: ;
    if ((1 & 1)) goto label_0x12bf70;
    r12 = [self railButtons];
    r13 = [(id)r12 count];
    if (r13) goto label_0x12bf78;

label_0x12bf70: ;
    r14 = [self rebuildRailButtons];
    r15 = [self adoptStreakView:streakView];
    r16 = [self refreshAppearance];
    r17 = [self setNeedsLayout];
    return;

label_0x12bf24: ;
label_0x12bf40: ;
label_0x12bf78: ;
    return;
}

// [0x12bfa0..0x12c194]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v3, v30, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 telegramNamePillEnabled];
    r3 = [self namePill];
    r4 = [(id)r3 setHidden:v2];
    r5 = [(id)r1 telegramRailEnabled];
    r6 = [self rail];
    r7 = [(id)r6 setHidden:v2];
    r8 = [(id)r1 telegramNamePillAlpha];
    r9 = [self namePill];
    r10 = [(id)r9 setTintAlpha:v2];
    r11 = [(id)r1 telegramNamePillAlpha];
    r12 = [UIColor colorWithWhite:v2 alpha:v3];
    r13 = [self namePill];
    r14 = [(id)r13 setReadabilityFillColor:r12];
    r15 = hook_or_fn_0x12cb98(r12, v30, r12);
    r16 = [self nameLabel];
    r17 = [(id)r16 setTextColor:r15];
    r18 = [self railGlassViews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r19) goto label_0x12c174;

label_0x12c100: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x12c110;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(id)r1 telegramRailAlpha];
    r22 = [(*v8)[0] setTintAlpha:v2];
    r23 = [(id)r1 telegramRailAlpha];
    r24 = [UIColor colorWithWhite:v2 alpha:v3];
    r25 = [(*v8)[0] setReadabilityFillColor:r24];
    if ((0 + 1) < r19) goto label_0x12c104;
    r26 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r26) goto label_0x12c100;
    if ((*stack_chk_guard) != (*v8)) goto label_0x12c190;
    return;

label_0x12c190: ;

label_0x12c104: ;
label_0x12c110: ;
label_0x12c174: ;
    return;
}

// [0x12c194..0x12c784]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x110, local_0x190, local_0x210, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v8;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [TKKSConfig shared];
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = [self safeAreaInsets];
    if (d0 <= 10) goto label_0x12c20c;
    r6 = [self safeAreaInsets];
    goto label_0x12c214;

label_0x12c20c: ;

label_0x12c214: ;
    r7 = [self streakView];
    r8 = [(id)r7 superview];
    r9 = [self namePill];
    r10 = [(id)r9 contentView];
    if (r8 == r10) goto label_0x12c264;
    goto label_0x12c278;

label_0x12c264: ;
    r11 = [self streakView];
    if (!r11) goto label_0x12c2b0;
    r12 = [(id)r11 bounds];
    if (d2 <= 8) goto label_0x12c2b8;
    r13 = [(id)r11 intrinsicContentSize];
    goto label_0x12c2b8;

label_0x12c2b8: ;
    r14 = [self nameLabel];
    r15 = [(id)r14 sizeThatFits:v2];
    r16 = [self namePill];
    r17 = [(id)r16 setFrame:CGRectMake(14, (96 + 40), 40, d3)];
    r18 = [self namePill];
    r19 = [(id)r18 setCornerRadius:23];
    r20 = [self nameLabel];
    if (!(r11 != 0)) goto label_0x12c400;
    r21 = [(id)r20 setFrame:CGRectMake(20, 6, 40, 26)];
    r22 = [(id)r11 setBounds:v2];
    r23 = [(id)r11 setFrame:CGRectMake(20, (((22 - d9) * 0.5) + 34), 40, 26)];
    goto label_0x12c418;

label_0x12c400: ;
    r24 = [(id)r20 setFrame:CGRectMake(20, 0.0, d2, 46)];

label_0x12c418: ;
    r25 = [(id)r2 telegramRailButtonSize];
    r26 = [self expanded];
    r27 = [self railGlassViews];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0xc0 objects:&local_0x210 count:16];
    if (!r28) goto label_0x12c50c;

label_0x12c494: ;

label_0x12c498: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x12c4a8;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x12c4a8: ;
    r30 = [v8[0] contentView];
    r31 = [(id)r30 subviews];
    r32 = [(id)r31 count];
    if ((0 + 1) < r28) goto label_0x12c498;
    r33 = [(id)r27 countByEnumeratingWithState:&local_0xc0 objects:&local_0x210 count:16];
    if (r33) goto label_0x12c494;
    goto label_0x12c510;

label_0x12c50c: ;
    r34 = [(id)r2 telegramRailSide];
    r35 = [self rail];
    r36 = [(id)r35 setFrame:CGRectMake(((d14 - d8) + -10), -10, d2, d3)];
    r37 = [self railGlassViews];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x80 objects:&local_0x190 count:16];
    if (!r38) goto label_0x12c760;

label_0x12c5bc: ;

label_0x12c5c0: ;
    if ((*v8) == (*v8)) goto label_0x12c5d0;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x12c5d0: ;
    r40 = [v8[0] contentView];
    r41 = [(id)r40 subviews];
    r42 = [(id)r41 count];
    r43 = [v8[0] setFrame:CGRectMake(0.0, d1, d2, d3)];
    r44 = [v8[0] setCornerRadius:0.0];
    r45 = [v8[0] contentView];
    r46 = [(id)r45 subviews];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x40 objects:&local_0x110 count:16];
    if (!r47) goto label_0x12c734;

label_0x12c668: ;
    if ((*v8) == (*v8)) goto label_0x12c678;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x12c678: ;
    r49 = [UIButton class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r49);
    if (!(r50 & 1)) goto label_0x12c718;
    r51 = [v8[0] accessibilityIdentifier];
    r52 = [(id)r51 isEqualToString:@"avatar"];
    if (!r52) goto label_0x12c6e4;
    r53 = [v8[0] setFrame:CGRectMake(3, 3, d2, d3)];
    r54 = [v8[0] layer];
    r55 = [(id)r54 setCornerRadius:3];
    goto label_0x12c714;

label_0x12c6e4: ;
    if (r42 < 2) goto label_0x12c704;
    goto label_0x12c710;

label_0x12c704: ;

label_0x12c710: ;
    r56 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((0 + 1) < r47) goto label_0x12c66c;
    r57 = [(id)r46 countByEnumeratingWithState:&local_0x40 objects:&local_0x110 count:16];
    if (r57) goto label_0x12c668;

label_0x12c734: ;
    if ((r54 + 1) < v8) goto label_0x12c5c0;
    r58 = [(id)r37 countByEnumeratingWithState:&local_0x80 objects:&local_0x190 count:16];
    if (r58) goto label_0x12c5bc;
    if ((*stack_chk_guard) != v8) goto label_0x12c780;
    return;

label_0x12c780: ;

label_0x12c278: ;
label_0x12c2b0: ;
label_0x12c510: ;
label_0x12c66c: ;
label_0x12c714: ;
label_0x12c718: ;
label_0x12c760: ;
    return;
}

// [0x12c784..0x12c8a4]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48, local_0x58;
    DYVal stack_chk_guard, v0, v3, v8;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x12c7c4;
    r2 = [self alpha];
    if (hitTest <= 0.02) goto label_0x12c7cc;

label_0x12c7c4: ;
    goto label_0x12c87c;
    r3 = [self rail];
    r4 = [self namePill];
    r5 = [NSArray arrayWithObjects:&local_0x48 count:2];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r6) goto label_0x12c86c;

label_0x12c820: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x12c830;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] isHidden];
    if ((r8 & 1)) goto label_0x12c858;
    r9 = [self convertPoint:(*v8)[0] toView:v3];
    r10 = [(*v8)[0] hitTest:hitTest withEvent:v3];
    if (r10) goto label_0x12c874;
    if ((0 + 1) < r6) goto label_0x12c824;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r11) goto label_0x12c820;

label_0x12c86c: ;
    goto label_0x12c878;

label_0x12c874: ;
    if ((*stack_chk_guard) != v8) goto label_0x12c8a0;
    return v0;

label_0x12c8a0: ;

label_0x12c7cc: ;
label_0x12c824: ;
label_0x12c830: ;
label_0x12c858: ;
label_0x12c878: ;
label_0x12c87c: ;
    return (id)DYVal();
}

// [0x12c8a4..0x12c8b0]
- (id /* block */)onTapBack {
    return self->_onTapBack;
}

// [0x12c8b0..0x12c8bc]
- (void)setOnTapBack:(id /* block */)onTapBack {
    self->_onTapBack = onTapBack;
    return;
}

// [0x12c8bc..0x12c8c8]
- (id /* block */)onTapCall {
    return self->_onTapCall;
}

// [0x12c8c8..0x12c8d4]
- (void)setOnTapCall:(id /* block */)onTapCall {
    self->_onTapCall = onTapCall;
    return;
}

// [0x12c8d4..0x12c8e0]
- (id /* block */)onTapDetail {
    return self->_onTapDetail;
}

// [0x12c8e0..0x12c8ec]
- (void)setOnTapDetail:(id /* block */)onTapDetail {
    self->_onTapDetail = onTapDetail;
    return;
}

// [0x12c8ec..0x12c8f8]
- (id)namePill {
    return self->_namePill;
}

// [0x12c8f8..0x12c924]
- (void)setNamePill:(id)namePill {
    self->_namePill = namePill;
    return;
}

// [0x12c924..0x12c930]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x12c930..0x12c95c]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x12c95c..0x12c968]
- (id)rail {
    return self->_rail;
}

// [0x12c968..0x12c994]
- (void)setRail:(id)rail {
    self->_rail = rail;
    return;
}

// [0x12c994..0x12c9a0]
- (id)railButtons {
    return self->_railButtons;
}

// [0x12c9a0..0x12c9cc]
- (void)setRailButtons:(id)railButtons {
    self->_railButtons = railButtons;
    return;
}

// [0x12c9cc..0x12c9d8]
- (id)railGlassViews {
    return self->_railGlassViews;
}

// [0x12c9d8..0x12ca04]
- (void)setRailGlassViews:(id)railGlassViews {
    self->_railGlassViews = railGlassViews;
    return;
}

// [0x12ca04..0x12ca10]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x12ca10..0x12ca1c]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x12ca1c..0x12ca28]
- (BOOL)showCall {
    return self->_showCall;
}

// [0x12ca28..0x12ca34]
- (void)setShowCall:(BOOL)showCall {
    self->_showCall = showCall;
    return;
}

// [0x12ca34..0x12ca50]
- (id)streakView {
    return self->_streakView;
}

// [0x12ca50..0x12ca60]
- (void)setStreakView:(id)streakView {
    self->_streakView = streakView;
    return;
}

// [0x12ca60..0x12ca7c]
- (id)streakOriginalSuperview {
    return self->_streakOriginalSuperview;
}

// [0x12ca7c..0x12ca8c]
- (void)setStreakOriginalSuperview:(id)streakOriginalSuperview {
    self->_streakOriginalSuperview = streakOriginalSuperview;
    return;
}

// [0x12ca8c..0x12ca98]
- (NSUInteger)streakOriginalIndex {
    return self->_streakOriginalIndex;
}

// [0x12ca98..0x12caa4]
- (void)setStreakOriginalIndex:(NSUInteger)streakOriginalIndex {
    self->_streakOriginalIndex = streakOriginalIndex;
    return;
}

// [0x12caa4..0x12cab0]
- (CGRect)streakOriginalFrame {
    return self->_streakOriginalFrame;
}

// [0x12cab0..0x12cabc]
- (void)setStreakOriginalFrame:(CGRect)streakOriginalFrame {
    self->_streakOriginalFrame = streakOriginalFrame;
    return;
}

// [0x12cabc..0x12cac8]
- (BOOL)streakOriginalInteraction {
    return self->_streakOriginalInteraction;
}

// [0x12cac8..0x12cad4]
- (void)setStreakOriginalInteraction:(BOOL)streakOriginalInteraction {
    self->_streakOriginalInteraction = streakOriginalInteraction;
    return;
}

// [0x12cad4..0x12cae0]
- (BOOL)streakOriginalTranslates {
    return self->_streakOriginalTranslates;
}

// [0x12cae0..0x12caec]
- (void)setStreakOriginalTranslates:(BOOL)streakOriginalTranslates {
    self->_streakOriginalTranslates = streakOriginalTranslates;
    return;
}

// [0x12caec..0x12caf8]
- (id)avatarImage {
    return self->_avatarImage;
}

// [0x12caf8..0x12cb24]
- (void)setAvatarImage:(id)avatarImage {
    self->_avatarImage = avatarImage;
    return;
}

// [0x12cb24..0x12cb30]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x12cb30..0x12cb3c]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x12cb3c..0x12cb98]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
