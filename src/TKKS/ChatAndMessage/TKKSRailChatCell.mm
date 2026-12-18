// ============================================================================
//  TKKSRailChatCell.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSRailChatCell : UITableViewCell
//  Layout    : Binary Class @ 0x8827f8 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 32 methods, 1 helper/hook funcs
//  Class Refs: NSString, TKKSImageLoader, UIBlurEffect, UIColor, UIGlassEffect, UIImageView, UIImpactFeedbackGenerator, UILongPressGestureRecognizer (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x174418..0x1746ac] // Refs: UIBlurEffect, UIColor, UIGlassEffect, UIViewPropertyAnimator
DYVal hook_or_fn_0x174418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0;
    DYVal v0, v1, v3, v4;
    double d0 = 0.0;
    if (arg0 != 3) goto label_0x17443c;
    goto label_0x1746a0;

label_0x17443c: ;
    if ((v0 - 1) > 1) goto label_0x1744bc;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:");
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x174504;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1);
    if (!(r2 & 1)) goto label_0x174504;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, (v0 == 2));
    if (!r3) goto label_0x174504;
    r4 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r1, (v0 == 2));
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, (v0 == 2));
    if (!(r5 & 1)) goto label_0x174528;
    r6 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r4, (v0 == 2));
    r7 = DYMsg(r3, r6, 1);
    goto label_0x174528;

label_0x1744bc: ;
    r8 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((v1 == 1) ? 13 : ((v1 == 2) ? DYVal(18 ) : DYVal(8))));
    goto label_0x17452c;

label_0x174504: ;
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((v0 == 2) ? 6 : (6 + 1)));

label_0x174528: ;

label_0x17452c: ;
    r10 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), ((0 != 0) ? DYVal(0 ) : DYVal(r9)));
    if (!0) goto label_0x1745c4;
    if (!r9) goto label_0x1745c4;
    r11 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:curve:animations:), 3, &local_0x0, v4);
    r12 = DYMsg(r11, @selector(setPausesOnCompletion:), 1);
    r13 = DYMsg(r11, @selector(setFractionComplete:), 1);
    r14 = DYCallSDK(objc_setAssociatedObject, r10, "tkks_frost_anim", r11, 1);

label_0x1745c4: ;
    if (v0) goto label_0x1745d8;
    if (v1 != 1) goto label_0x1745d8;
    goto label_0x1745e8;

label_0x1745d8: ;
    if (v0) goto label_0x1745ec;
    if (v1 != 2) goto label_0x1745ec;
    r15 = DYMsg(r10, @selector(setOverrideUserInterfaceStyle:), 2);
    r16 = DYMsg(r10, @selector(setUserInteractionEnabled:), 0);
    r17 = DYMsg(r10, @selector(setClipsToBounds:), 1);
    r18 = DYMsg(r10, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), d0);
    r20 = DYMsg(r10, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r22 = DYMsg(r10, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), 0.55);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(r10, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderColor:), r25);
    r28 = DYMsg(r10, @selector(setAutoresizingMask:), 18);

label_0x1746a0: ;
    return r10;

label_0x1745e8: ;
label_0x1745ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSRailChatCell

@implementation TKKSRailChatCell

// [0x173908..0x173bdc]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailChatCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x173bd0;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    ((TKKSRailChatCell *)(id)DYVal(r1))->_appliedMat = -1;
    ((TKKSRailChatCell *)(id)DYVal(r1))->_appliedFrostTone = -1;
    ((TKKSRailChatCell *)(id)DYVal(r1))->_appliedFrostBlurPct = -1;
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSRailChatCell *)(id)DYVal(r1))->_cardView = r8;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(setClipsToBounds:), 1);
    r12 = DYMsg(r1, @selector(contentView));
    r13 = DYMsg(r12, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_cardView);
    r14 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSRailChatCell *)(id)DYVal(r1))->_sepLine = r14;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r16 = DYMsg(r15, @selector(colorWithAlphaComponent:), ((TKKSRailChatCell *)(id)DYVal(r1))->_cardView);
    r17 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_sepLine, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_sepLine);
    r19 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSRailChatCell *)(id)DYVal(r1))->_avatarView = r19;
    r20 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r21 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r22 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 24);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, reuseIdentifier);
    r25 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_avatarView, @selector(setBackgroundColor:), r24);
    r26 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_avatarView);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r28 = hook_or_fn_0x174704(@"", r27, __global_block_0x174888, reuseIdentifier);
    ((TKKSRailChatCell *)(id)DYVal(r1))->_titleLabel = r28;
    r29 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_titleLabel);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174840);
    r31 = hook_or_fn_0x174704(@"", r30, __global_block_0x174840, reuseIdentifier);
    ((TKKSRailChatCell *)(id)DYVal(r1))->_subLabel = r31;
    r32 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_subLabel);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174840);
    r34 = hook_or_fn_0x174704(@"", r33, __global_block_0x174840, reuseIdentifier);
    ((TKKSRailChatCell *)(id)DYVal(r1))->_timeLabel = r34;
    r35 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_timeLabel, @selector(setTextAlignment:), 2);
    r36 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_timeLabel);
    r37 = hook_or_fn_0x174774(0, r33, ((TKKSRailChatCell *)(id)DYVal(r1))->_timeLabel, reuseIdentifier);
    ((TKKSRailChatCell *)(id)DYVal(r1))->_badgeLabel = r37;
    r38 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_badgeLabel, @selector(setHidden:), 1);
    r39 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((TKKSRailChatCell *)(id)DYVal(r1))->_badgeLabel);
    r40 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleLP:));
    r41 = DYMsg(r40, @selector(setMinimumPressDuration:), r1);
    r42 = DYMsg(r40, @selector(setCancelsTouchesInView:), 1);
    r43 = DYMsg(((TKKSRailChatCell *)(id)DYVal(r1))->_cardView, @selector(addGestureRecognizer:), r40);

label_0x173bd0: ;
    return r1;
}

// [0x173bdc..0x173c64]
- (void)handleLP:(id)handleLP {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(handleLP, @selector(state));
    if (r1 != 1) goto label_0x173c58;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(onLongPress));
    if (!r4) goto label_0x173c54;
    r5 = DYMsg(self, @selector(onLongPress));
    r6 = DYMsg(handleLP, @selector(locationInView:), self->_cardView);
    r7 = (r5[0x10])(r5, self->_cardView, self->_cardView);

label_0x173c58: ;
    return;

label_0x173c54: ;
    return;
}

// [0x173c64..0x173d08]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailChatCell")), @selector(setHighlighted:animated:), highlighted, animated);
    if (!animated) goto label_0x173cf8;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    goto label_0x173cfc;
    (DYVal(&local_0x0[0x10]))(&local_0x0, @selector(setHighlighted:animated:), 6, &local_0x0);
    return;
    return;

label_0x173cf8: ;
label_0x173cfc: ;
    return;
}

// [0x173d08..0x17400c]
- (void)configureWithItem:(id)item index:(NSUInteger)index separate:(BOOL)separate listMat:(NSInteger)listMat frostBlur:(double)frostBlur frostTone:(NSInteger)frostTone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v0, v10, v2, v8, v9;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (self->_appliedSeparate != separate) goto label_0x173d90;
    if (self->_appliedMat != listMat) goto label_0x173d90;
    if (listMat) goto label_0x173e68;
    if (self->_appliedFrostTone != frostBlur) goto label_0x173d90;
    if (self->_appliedFrostBlurPct == 0x4059000000000000) goto label_0x173e68;

label_0x173d90: ;
    self[v9] = separate;
    self[v10] = listMat;
    self->_appliedFrostTone = frostBlur;
    self->_appliedFrostBlurPct = v8;
    r1 = DYMsg(self->_cardGlass, @selector(removeFromSuperview));
    self->_cardGlass = 0;
    r2 = DYMsg(self->_cardView, @selector(layer));
    if (!separate) goto label_0x173e5c;
    r3 = DYMsg(r2, @selector(setCornerRadius:), 20);
    r4 = DYMsg(self->_cardView, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = hook_or_fn_0x174418(listMat, frostBlur, DYVal(kCACornerCurveContinuous));
    self->_cardGlass = r6;
    if (!self->_cardGlass) goto label_0x173e68;
    r7 = DYMsg(self->_cardView, @selector(bounds));
    r8 = DYMsg(self->_cardGlass, @selector(setFrame:), CGRectMake(20, d1, d2, d3));
    r9 = DYMsg(self->_cardView, @selector(insertSubview:atIndex:), self->_cardGlass, 0);
    goto label_0x173e68;
    r10 = DYMsg(DYVal(kCACornerCurveContinuous), @selector(setCornerRadius:), 0.0);

label_0x173e68: ;
    r11 = DYMsg(self->_sepLine, @selector(setHidden:), ((index != 0) ? separate : (0 + 1)));
    r12 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r13 = DYMsg(item, @selector(avatarURL));
    r14 = DYMsg(item, @selector(placeholderAvatar));
    r15 = DYMsg(item, @selector(title));
    r16 = DYMsg(r12, @selector(loadURL:placeholder:title:intoImageView:), r13, r14, r15, self->_avatarView);
    r17 = DYMsg(item, @selector(title));
    r18 = DYMsg(self->_titleLabel, @selector(setText:), ((r17 == 0) ? DYVal(@"" ) : DYVal(r17)));
    r19 = DYMsg(item, @selector(subtitle));
    r20 = DYMsg(self->_subLabel, @selector(setText:), ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    r21 = DYMsg(item, @selector(timeText));
    r22 = DYMsg(self->_timeLabel, @selector(setText:), ((r21 == 0) ? DYVal(@"" ) : DYVal(r21)));
    r23 = DYMsg(item, @selector(hasUnreadDot));
    r24 = DYMsg(item, @selector(unreadCount));
    if (!((r21 > 0) ? DYVal(r24 ) : DYVal(r23))) goto label_0x173fb8;
    if (r24 > 0x63) goto label_0x173fcc;
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x173fd4;

label_0x173fb8: ;
    goto label_0x173ff8;

label_0x173fcc: ;

label_0x173fd4: ;
    r26 = DYMsg(self->_badgeLabel, @selector(setText:), @"99+");
    if (r24 > 0x63) goto label_0x173ff0;

label_0x173ff0: ;

label_0x173ff8: ;
    r27 = DYMsg(v0, @selector(setHidden:), v2);
    r28 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x173e5c: ;
    return;
}

// [0x17400c..0x174198]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailChatCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(contentView));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(self->_cardView, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r7 = DYMsg(self->_cardView, @selector(bounds));
    r8 = DYMsg(self->_cardGlass, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(self->_sepLine, @selector(setFrame:), CGRectMake((d8 + -86), 0.0, d2, 0.5));
    r10 = DYMsg(self->_avatarView, @selector(setFrame:), CGRectMake(12, ((d9 + -48) * 0.5), 48, 0.5));
    r11 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake((((d8 + -72) + -56) + -14), 13, 48, 21));
    r12 = DYMsg(self->_subLabel, @selector(setFrame:), CGRectMake((((d8 + -72) + -56) + -14), 13, 48, 17));
    r13 = DYMsg(self->_timeLabel, @selector(setFrame:), CGRectMake(((d8 + -14) + -56), 14, 56, 16));
    r14 = DYMsg(self->_badgeLabel, @selector(isHidden));
    if ((r14 & 1)) goto label_0x174190;
    r15 = DYMsg(self->_badgeLabel, @selector(sizeThatFits:), v2);
    r16 = DYMsg(self->_badgeLabel, @selector(setFrame:), CGRectMake(((d8 + -14) - 56), 8, 56, 16));

label_0x174190: ;
    return;
}

// [0x174198..0x1741a4]
- (id)cardView {
    return self->_cardView;
}

// [0x1741a4..0x1741d0]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x1741d0..0x1741dc]
- (id)cardGlass {
    return self->_cardGlass;
}

// [0x1741dc..0x174208]
- (void)setCardGlass:(id)cardGlass {
    self->_cardGlass = cardGlass;
    return;
}

// [0x174208..0x174214]
- (id)sepLine {
    return self->_sepLine;
}

// [0x174214..0x174240]
- (void)setSepLine:(id)sepLine {
    self->_sepLine = sepLine;
    return;
}

// [0x174240..0x17424c]
- (id)avatarView {
    return self->_avatarView;
}

// [0x17424c..0x174278]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x174278..0x174284]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x174284..0x1742b0]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x1742b0..0x1742bc]
- (id)subLabel {
    return self->_subLabel;
}

// [0x1742bc..0x1742e8]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x1742e8..0x1742f4]
- (id)timeLabel {
    return self->_timeLabel;
}

// [0x1742f4..0x174320]
- (void)setTimeLabel:(id)timeLabel {
    self->_timeLabel = timeLabel;
    return;
}

// [0x174320..0x17432c]
- (id)badgeLabel {
    return self->_badgeLabel;
}

// [0x17432c..0x174358]
- (void)setBadgeLabel:(id)badgeLabel {
    self->_badgeLabel = badgeLabel;
    return;
}

// [0x174358..0x174364]
- (NSInteger)appliedMat {
    return self->_appliedMat;
}

// [0x174364..0x174370]
- (void)setAppliedMat:(NSInteger)appliedMat {
    self->_appliedMat = appliedMat;
    return;
}

// [0x174370..0x17437c]
- (BOOL)appliedSeparate {
    return self->_appliedSeparate;
}

// [0x17437c..0x174388]
- (void)setAppliedSeparate:(BOOL)appliedSeparate {
    self->_appliedSeparate = appliedSeparate;
    return;
}

// [0x174388..0x174394]
- (NSInteger)appliedFrostTone {
    return self->_appliedFrostTone;
}

// [0x174394..0x1743a0]
- (void)setAppliedFrostTone:(NSInteger)appliedFrostTone {
    self->_appliedFrostTone = appliedFrostTone;
    return;
}

// [0x1743a0..0x1743ac]
- (NSInteger)appliedFrostBlurPct {
    return self->_appliedFrostBlurPct;
}

// [0x1743ac..0x1743b8]
- (void)setAppliedFrostBlurPct:(NSInteger)appliedFrostBlurPct {
    self->_appliedFrostBlurPct = appliedFrostBlurPct;
    return;
}

// [0x1743b8..0x1743c4]
- (id /* block */)onLongPress {
    return self->_onLongPress;
}

// [0x1743c4..0x1743d0]
- (void)setOnLongPress:(id /* block */)onLongPress {
    self->_onLongPress = onLongPress;
    return;
}


@end
