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
    if ((v0 - 1) hi 1) goto label_0x1744bc;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:");
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x174504;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1);
    if (!(r2 & 1)) goto label_0x174504;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, (v0 == 2));
    if (!r3) goto label_0x174504;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r1, (v0 == 2));
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, (v0 == 2));
    if (!(r5 & 1)) goto label_0x174528;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r4, (v0 == 2));
    r7 = objc_msgSend(r3, r6, 1);
    goto label_0x174528;

label_0x1744bc: ;
    r8 = [UIBlurEffect effectWithStyle:((v1 == 1) ? 13 : ((v1 == 2) ? 18 : 8))];
    goto label_0x17452c;

label_0x174504: ;
    r9 = [UIBlurEffect effectWithStyle:((v0 == 2) ? 6 : (6 + 1))];

label_0x174528: ;

label_0x17452c: ;
    r10 = [[UIVisualEffectView alloc] initWithEffect:((0 != 0) ? 0 : r9)];
    if (!0) goto label_0x1745c4;
    if (!r9) goto label_0x1745c4;
    r11 = [[UIViewPropertyAnimator alloc] initWithDuration:3 curve:&local_0x0 animations:v4];
    r12 = [(id)r11 setPausesOnCompletion:1];
    r13 = [(id)r11 setFractionComplete:1];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r10, "tkks_frost_anim", r11, 1);

label_0x1745c4: ;
    if (v0) goto label_0x1745d8;
    if (v1 != 1) goto label_0x1745d8;
    goto label_0x1745e8;

label_0x1745d8: ;
    if (v0) goto label_0x1745ec;
    if (v1 != 2) goto label_0x1745ec;
    r15 = [(id)r10 setOverrideUserInterfaceStyle:2];
    r16 = [(id)r10 setUserInteractionEnabled:0];
    r17 = [(id)r10 setClipsToBounds:1];
    r18 = [(id)r10 layer];
    r19 = [(id)r18 setCornerRadius:d0];
    r20 = [(id)r10 layer];
    r21 = [(id)r20 setCornerCurve:(*kCACornerCurveContinuous)];
    r22 = [(id)r10 layer];
    r23 = [(id)r22 setBorderWidth:0.55];
    r24 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:v3];
    r25 = [(id)r24 CGColor];
    r26 = [(id)r10 layer];
    r27 = [(id)r26 setBorderColor:r25];
    r28 = [(id)r10 setAutoresizingMask:18];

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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x173bd0;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [(id)r1 setSelectionStyle:0];
    r1->_appliedMat = -1;
    r1->_appliedFrostTone = -1;
    r1->_appliedFrostBlurPct = -1;
    r8 = [[UIView alloc] init];
    r1->_cardView = r8;
    r9 = [UIColor clearColor];
    r10 = [r1->_cardView setBackgroundColor:r9];
    r11 = [r1->_cardView setClipsToBounds:1];
    r12 = [(id)r1 contentView];
    r13 = [(id)r12 addSubview:r1->_cardView];
    r14 = [[UIView alloc] init];
    r1->_sepLine = r14;
    r15 = [UIColor labelColor];
    r16 = [(id)r15 colorWithAlphaComponent:r1->_cardView];
    r17 = [r1->_sepLine setBackgroundColor:r16];
    r18 = [r1->_cardView addSubview:r1->_sepLine];
    r19 = [[UIImageView alloc] init];
    r1->_avatarView = r19;
    r20 = [r1->_avatarView setContentMode:2];
    r21 = [r1->_avatarView setClipsToBounds:1];
    r22 = [r1->_avatarView layer];
    r23 = [(id)r22 setCornerRadius:24];
    r24 = [UIColor colorWithWhite:1 alpha:reuseIdentifier];
    r25 = [r1->_avatarView setBackgroundColor:r24];
    r26 = [r1->_cardView addSubview:r1->_avatarView];
    r27 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    r28 = hook_or_fn_0x174704(@"", r27, __global_block_0x174888, reuseIdentifier);
    r1->_titleLabel = r28;
    r29 = [r1->_cardView addSubview:r1->_titleLabel];
    r30 = [UIColor colorWithDynamicProvider:__global_block_0x174840];
    r31 = hook_or_fn_0x174704(@"", r30, __global_block_0x174840, reuseIdentifier);
    r1->_subLabel = r31;
    r32 = [r1->_cardView addSubview:r1->_subLabel];
    r33 = [UIColor colorWithDynamicProvider:__global_block_0x174840];
    r34 = hook_or_fn_0x174704(@"", r33, __global_block_0x174840, reuseIdentifier);
    r1->_timeLabel = r34;
    r35 = [r1->_timeLabel setTextAlignment:2];
    r36 = [r1->_cardView addSubview:r1->_timeLabel];
    r37 = hook_or_fn_0x174774(0, r33, r1->_timeLabel, reuseIdentifier);
    r1->_badgeLabel = r37;
    r38 = [r1->_badgeLabel setHidden:1];
    r39 = [r1->_cardView addSubview:r1->_badgeLabel];
    r40 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleLP:)];
    r41 = [(id)r40 setMinimumPressDuration:r1];
    r42 = [(id)r40 setCancelsTouchesInView:1];
    r43 = [r1->_cardView addGestureRecognizer:r40];

label_0x173bd0: ;
    return r1;
}

// [0x173bdc..0x173c64]
- (void)handleLP:(id)handleLP {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [handleLP state];
    if (r1 != 1) goto label_0x173c58;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r3 = [(id)r2 impactOccurred];
    r4 = [self onLongPress];
    if (!r4) goto label_0x173c54;
    r5 = [self onLongPress];
    r6 = [handleLP locationInView:self->_cardView];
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
    r1 = [super setHighlighted:highlighted animated:animated];
    if (!animated) goto label_0x173cf8;
    r2 = [UIView animateWithDuration:6 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x173cfc;
    (&local_0x0[0x10])(&local_0x0, @selector(setHighlighted:animated:), 6, &local_0x0);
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
    r1 = [self->_cardGlass removeFromSuperview];
    self->_cardGlass = 0;
    r2 = [self->_cardView layer];
    if (!separate) goto label_0x173e5c;
    r3 = [(id)r2 setCornerRadius:20];
    r4 = [self->_cardView layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = hook_or_fn_0x174418(listMat, frostBlur, (*kCACornerCurveContinuous));
    self->_cardGlass = r6;
    if (!self->_cardGlass) goto label_0x173e68;
    r7 = [self->_cardView bounds];
    r8 = [self->_cardGlass setFrame:CGRectMake(20, d1, d2, d3)];
    r9 = [self->_cardView insertSubview:self->_cardGlass atIndex:0];
    goto label_0x173e68;
    r10 = [(*kCACornerCurveContinuous) setCornerRadius:0.0];

label_0x173e68: ;
    r11 = [self->_sepLine setHidden:((index != 0) ? separate : (0 + 1))];
    r12 = [TKKSImageLoader shared];
    r13 = [item avatarURL];
    r14 = [item placeholderAvatar];
    r15 = [item title];
    r16 = [(id)r12 loadURL:r13 placeholder:r14 title:r15 intoImageView:self->_avatarView];
    r17 = [item title];
    r18 = [self->_titleLabel setText:((r17 == 0) ? @"" : r17)];
    r19 = [item subtitle];
    r20 = [self->_subLabel setText:((r19 == 0) ? @"" : r19)];
    r21 = [item timeText];
    r22 = [self->_timeLabel setText:((r21 == 0) ? @"" : r21)];
    r23 = [item hasUnreadDot];
    r24 = [item unreadCount];
    if (!((r21 > 0) ? r24 : r23)) goto label_0x173fb8;
    if (r24 > 0x63) goto label_0x173fcc;
    r25 = [NSString stringWithFormat:@"%ld"];
    goto label_0x173fd4;

label_0x173fb8: ;
    goto label_0x173ff8;

label_0x173fcc: ;

label_0x173fd4: ;
    r26 = [self->_badgeLabel setText:@"99+"];
    if (r24 > 0x63) goto label_0x173ff0;

label_0x173ff0: ;

label_0x173ff8: ;
    r27 = [(id)v0 setHidden:v2];
    r28 = [self setNeedsLayout];
    return;

label_0x173e5c: ;
    return;
}

// [0x17400c..0x174198]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = [self contentView];
    r5 = [(id)r4 bounds];
    r6 = [self->_cardView setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r7 = [self->_cardView bounds];
    r8 = [self->_cardGlass setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [self->_sepLine setFrame:CGRectMake((d8 + -86), 0.0, d2, 0.5)];
    r10 = [self->_avatarView setFrame:CGRectMake(12, ((d9 + -48) * 0.5), 48, 0.5)];
    r11 = [self->_titleLabel setFrame:CGRectMake((((d8 + -72) + -56) + -14), 13, 48, 21)];
    r12 = [self->_subLabel setFrame:CGRectMake((((d8 + -72) + -56) + -14), 13, 48, 17)];
    r13 = [self->_timeLabel setFrame:CGRectMake(((d8 + -14) + -56), 14, 56, 16)];
    r14 = [self->_badgeLabel isHidden];
    if ((r14 & 1)) goto label_0x174190;
    r15 = [self->_badgeLabel sizeThatFits:v2];
    r16 = [self->_badgeLabel setFrame:CGRectMake(((d8 + -14) - 56), 8, 56, 16)];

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

// [0x1743d0..0x174418]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
