// ============================================================================
//  TKKSChatTelegramCellDecorView.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatTelegramCellDecorView : UIView
//  Layout    : Binary Class @ 0x881ab0 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 15 methods, 5 helper/hook funcs
//  Class Refs: NSArray, NSAttributedString, NSCalendar, NSDate, NSDictionary, NSMutableParagraphStyle, NSString, TKKSConfig (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x12cc5c..0x12cc90]
DYVal hook_or_fn_0x12cc5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg1) goto label_0x12cc8c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setImage:forState:), arg1, 0);
    return *(arg0 + 0x20);

label_0x12cc8c: ;
    return v0;
}

// [0x12cc90..0x12cd38] // Refs: TKKSGlassCardView, UIColor
DYVal hook_or_fn_0x12cc90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r3 = DYMsg(r1, @selector(setInteractiveGlass:), 1);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r5 = DYMsg(r1, @selector(setReadabilityFillColor:), r4);
    return r1;
}

// [0x12db54..0x12db90]
DYVal hook_or_fn_0x12db54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg0 - 1) > 6) goto label_0x12db84;
    r1 = DYMsg(@[@"周日", @"周一", @"周二", @"周三", @"周四", @"周五", @"周六"], @selector(objectAtIndexedSubscript:), (arg0 - 1));
    return r1;

label_0x12db84: ;
    return @"";
}

// [0x12db90..0x12dbdc]
DYVal hook_or_fn_0x12db90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    tmp1 = ((arg0 < 6) ? @"凌晨" : ((arg0 < 12) ? @"上午" : ((arg0 < 14) ? @"中午" : ((arg0 < 18) ? DYVal(@"下午" ) : DYVal(@"晚上")))));
    return tmp1;
}

// [0x12dbdc..0x12dc44] // Refs: UIColor
DYVal hook_or_fn_0x12dbdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x12dc24;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x12dc3c;

label_0x12dc24: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x12dc3c: ;
    return v0;
}

#pragma mark - @implementation TKKSChatTelegramCellDecorView

@implementation TKKSChatTelegramCellDecorView

// [0x12cd38..0x12ce6c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatTelegramCellDecorView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x12ce60;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r5 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton = r5;
    r6 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton, @selector(setClipsToBounds:), 1);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 0.0);
    r11 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton, @selector(addTarget:action:forControlEvents:), r1, @selector(avatarTapped), 64);
    r12 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarImageView = r12;
    r13 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarImageView, @selector(setContentMode:), 2);
    r14 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarImageView, @selector(setClipsToBounds:), 1);
    r15 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarImageView, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarImageView, @selector(setAutoresizingMask:), 18);
    r17 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton, @selector(addSubview:), ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarImageView);
    r18 = DYMsg(r1, @selector(addSubview:), ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_avatarButton);
    r19 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_dateLabel = r19;
    r20 = DYMsg(((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_dateLabel, @selector(setNumberOfLines:), 2);
    r21 = DYMsg(r1, @selector(addSubview:), ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_dateLabel);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_smallTimeLabel = r22;
    r23 = DYMsg(r1, @selector(addSubview:), ((TKKSChatTelegramCellDecorView *)(id)DYVal(r1))->_smallTimeLabel);

label_0x12ce60: ;
    return r1;
}

// [0x12ce6c..0x12ceb8]
- (void)avatarTapped {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapAvatar));
    if (!r1) goto label_0x12ceb0;
    r2 = DYMsg(self, @selector(onTapAvatar));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x12ceb0: ;
    return;
}

// [0x12ceb8..0x12d9b0]
- (void)configureWithFromMe:(BOOL)fromMe groupStart:(BOOL)groupStart groupEnd:(BOOL)groupEnd timestamp:(double)timestamp avatarImage:(id)avatarImage avatarURL:(id)avatarURL bodyRect:(CGRect)bodyRect cellWidth:(double)cellWidth lightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120;
    DYVal local_0x70, local_0x78, local_0x80;
    DYVal stack_chk_guard, v2, v3, v30, w20;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramAvatarAlign));
    r3 = DYMsg(r1, @selector(telegramGroupHeaderEnabled));
    if (w20 == 1) goto label_0x12cf88;
    r4 = DYCallSDK(CGRectIsEmpty, r3, v30, fromMe, groupStart);
    if ((r4 & 1)) goto label_0x12cf88;
    r5 = DYCallSDK(CGRectGetMaxY, r4, v30, fromMe, groupStart);

label_0x12cf88: ;
    r6 = DYCallSDK(CGRectGetMaxY);
    if (!w20) goto label_0x12cfb8;
    r7 = DYMsg(r1, @selector(telegramAvatarSize));
    r8 = DYMsg(self, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(self, @selector(avatarButton));
    r10 = DYMsg(r9, @selector(setHidden:), groupEnd);
    r11 = DYMsg(self, @selector(dateLabel));
    r12 = DYMsg(r11, @selector(setHidden:), groupEnd);
    if ((groupEnd & 1)) goto label_0x12d704;
    r13 = DYMsg(r1, @selector(telegramAvatarSize));
    if (r2 < 2) goto label_0x12d034;
    r14 = DYCallSDK(CGRectIsEmpty, r13, groupEnd);
    if (!r14) goto label_0x12d050;

label_0x12d034: ;
    goto label_0x12d088;

label_0x12d050: ;
    if (!fromMe) goto label_0x12d074;
    r15 = DYCallSDK(CGRectGetMaxX);
    goto label_0x12d078;

label_0x12d074: ;
    r16 = DYCallSDK(CGRectGetMinX);

label_0x12d078: ;

label_0x12d088: ;
    r17 = DYMsg(self, @selector(avatarButton));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r19 = DYMsg(r1, @selector(telegramAvatarShapeMode));
    if (r19 != 1) goto label_0x12d0e4;
    goto label_0x12d108;

label_0x12d0e4: ;
    r20 = DYMsg(r1, @selector(telegramAvatarShape));

label_0x12d108: ;
    r21 = DYMsg(self, @selector(avatarButton));
    r22 = DYMsg(r21, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), d0);
    r24 = DYMsg(self, @selector(avatarButton));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYMsg(self, @selector(avatarImageView));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r28 = DYMsg(self, @selector(avatarImageView));
    r29 = DYMsg(r28, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerRadius:), d0);
    if (timestamp) goto label_0x12d1c8;
    r31 = DYMsg(avatarImage, @selector(length));
    if (!r31) goto label_0x12d1e0;

label_0x12d1c8: ;
    r32 = DYMsg(self, @selector(avatarImageView));
    r33 = DYMsg(r32, @selector(setImage:), 0);
    r34 = DYMsg(avatarImage, @selector(length));
    if (!r34) goto label_0x12d234;
    r35 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r36 = DYMsg(self, @selector(avatarImageView));
    r37 = DYMsg(r35, @selector(loadURL:placeholder:title:intoImageView:completion:), avatarImage, timestamp, @"", r36, 0);

label_0x12d234: ;
    r38 = DYMsg(r1, @selector(telegramDateFormat));
    if (d8 <= 0.0) goto label_0x12d398;
    r39 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r40 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r41 = DYMsg(r40, @selector(components:fromDate:), 636, r39);
    r42 = DYMsg(r41, @selector(hour));
    if (r38 == 2) goto label_0x12d3a8;
    if (r38 != 1) goto label_0x12d43c;
    r43 = DYMsg(r41, @selector(month));
    r44 = DYMsg(r41, @selector(day));
    r45 = DYMsg(r41, @selector(weekday));
    r46 = hook_or_fn_0x12db54(r45, 636, r39);
    r47 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld月%ld日 %@");
    r48 = DYMsg(r41, @selector(hour));
    r49 = hook_or_fn_0x12db90(r48, @"%ld月%ld日 %@", r39);
    r50 = DYMsg(r41, @selector(minute));
    r51 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %ld:%02ld");
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    goto label_0x12d510;

label_0x12d398: ;
    goto label_0x12d530;

label_0x12d3a8: ;
    r53 = DYMsg(r41, @selector(year));
    r54 = DYMsg(r41, @selector(month));
    r55 = DYMsg(r41, @selector(day));
    r56 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld-%02ld-%02ld");
    r57 = DYMsg(r41, @selector(hour));
    r58 = DYMsg(r41, @selector(minute));
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld");
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    goto label_0x12d518;

label_0x12d43c: ;
    if (g_data_0x88d278 != -1) goto label_0x12d994;

label_0x12d450: ;
    r61 = DYMsg(g_data_0x88d270, @selector(stringFromDate:), r39);
    r62 = DYMsg(r41, @selector(weekday));
    r63 = hook_or_fn_0x12db54(r62, r39);
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r65 = DYMsg(r41, @selector(minute));
    r66 = DYMsg(r41, @selector(hour));
    r67 = hook_or_fn_0x12db90(r66, @"%@ %@");
    r68 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%02ld %@");
    r69 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);

label_0x12d510: ;

label_0x12d530: ;
    r70 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r71 = DYMsg(r70, @selector(setLineSpacing:), v2);
    r72 = DYMsg(r69, @selector(componentsJoinedByString:), @"\n");
    r73 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x70, 1);
    r74 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r72, r73);
    r75 = DYMsg(self, @selector(dateLabel));
    r76 = DYMsg(r75, @selector(setAttributedText:), r74);
    r77 = DYMsg(r1, @selector(telegramHeaderFontSize));
    r78 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r74, r73);
    r79 = DYMsg(self, @selector(dateLabel));
    r80 = DYMsg(r79, @selector(setFont:), r78);
    r81 = DYMsg(r1, @selector(telegramHeaderColor));
    if (r81) goto label_0x12d640;
    r82 = hook_or_fn_0x12dbdc(avatarURL, r78, r73);

label_0x12d640: ;
    r83 = DYMsg(self, @selector(dateLabel));
    r84 = DYMsg(r83, @selector(setTextColor:), r82);
    if (r81) goto label_0x12d664;
    r85 = DYMsg(self, @selector(dateLabel));
    if (!fromMe) goto label_0x12d6a8;
    r86 = DYMsg(r85, @selector(setTextAlignment:), 2);
    goto label_0x12d6c0;
    r87 = DYMsg(r85, @selector(setTextAlignment:), 0);

label_0x12d6c0: ;
    r88 = DYMsg(self, @selector(dateLabel));
    r89 = DYMsg(r88, @selector(setFrame:), CGRectMake(d0, d1, 150, d3));

label_0x12d704: ;
    r90 = DYMsg(r1, @selector(telegramSmallTimeEnabled));
    if (d8 <= 0.0) goto label_0x12d72c;
    if (!r90) goto label_0x12d72c;
    r91 = DYCallSDK(CGRectIsEmpty, r90);

label_0x12d72c: ;
    r92 = DYMsg(self, @selector(smallTimeLabel));
    r93 = DYMsg(r92, @selector(setHidden:), r91);
    r94 = DYMsg(self, @selector(smallTimeLabel));
    r95 = DYMsg(r94, @selector(isHidden));
    if ((r95 & 1)) goto label_0x12d95c;
    if (d8 <= 0.0) goto label_0x12d7f8;
    r96 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r97 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), r91);
    r98 = DYMsg(r96, @selector(components:fromDate:), 96, r97);
    r99 = DYMsg(r98, @selector(hour));
    r100 = DYMsg(r98, @selector(minute));
    r101 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld");
    goto label_0x12d800;

label_0x12d7f8: ;

label_0x12d800: ;
    r102 = DYMsg(self, @selector(smallTimeLabel));
    r103 = DYMsg(r102, @selector(setText:), @"");
    r104 = DYMsg(r1, @selector(telegramSmallTimeFontSize));
    r105 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"", v3);
    r106 = DYMsg(self, @selector(smallTimeLabel));
    r107 = DYMsg(r106, @selector(setFont:), r105);
    r108 = DYMsg(r1, @selector(telegramSmallTimeColor));
    if (r108) goto label_0x12d88c;
    r109 = hook_or_fn_0x12dbdc(avatarURL, r105);

label_0x12d88c: ;
    r110 = DYMsg(self, @selector(smallTimeLabel));
    r111 = DYMsg(r110, @selector(setTextColor:), r109);
    if (r108) goto label_0x12d8b4;
    r112 = DYCallSDK(CGRectGetMaxY, r108, r109);
    r113 = DYMsg(self, @selector(smallTimeLabel));
    if (!fromMe) goto label_0x12d910;
    r114 = DYMsg(r113, @selector(setTextAlignment:), 2);
    r115 = DYCallSDK(CGRectGetMinX, r113, 2);
    goto label_0x12d938;
    r116 = DYMsg(r115, @selector(setTextAlignment:), 0);
    r117 = DYCallSDK(CGRectGetMaxX, r113, 0);

label_0x12d938: ;
    r118 = DYMsg(self, @selector(smallTimeLabel));
    r119 = DYMsg(r118, @selector(setFrame:), CGRectMake(d0, d1, 44, 16));
    if (stack_chk_guard != stack_chk_guard) goto label_0x12d9ac;
    return;

label_0x12d994: ;
    r120 = DYCallSDK(dispatch_once, 0x88d278, __global_block_0x12dc44);
    goto label_0x12d450;

label_0x12d9ac: ;

label_0x12cfb8: ;
label_0x12d1e0: ;
label_0x12d518: ;
label_0x12d664: ;
label_0x12d6a8: ;
label_0x12d8b4: ;
label_0x12d910: ;
label_0x12d95c: ;
    return;
}

// [0x12d9b0..0x12da28]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(self, @selector(avatarButton));
    r2 = DYMsg(r1, @selector(isHidden));
    if (!r2) goto label_0x12d9e4;
    goto label_0x12da1c;

label_0x12d9e4: ;
    r3 = DYMsg(self, @selector(avatarButton));
    r4 = DYMsg(r3, @selector(frame));
    r5 = DYCallSDK(CGRectContainsPoint, r4);
    if (!r5) goto label_0x12da1c;
    r6 = DYMsg(self, @selector(avatarButton));
    goto label_0x12da20;

label_0x12da1c: ;

label_0x12da20: ;
    return v0;
}

// [0x12da28..0x12da34]
- (id /* block */)onTapAvatar {
    return self->_onTapAvatar;
}

// [0x12da34..0x12da40]
- (void)setOnTapAvatar:(id /* block */)onTapAvatar {
    self->_onTapAvatar = onTapAvatar;
    return;
}

// [0x12da40..0x12da4c]
- (id)avatarButton {
    return self->_avatarButton;
}

// [0x12da4c..0x12da78]
- (void)setAvatarButton:(id)avatarButton {
    self->_avatarButton = avatarButton;
    return;
}

// [0x12da78..0x12da84]
- (id)avatarImageView {
    return self->_avatarImageView;
}

// [0x12da84..0x12dab0]
- (void)setAvatarImageView:(id)avatarImageView {
    self->_avatarImageView = avatarImageView;
    return;
}

// [0x12dab0..0x12dabc]
- (id)dateLabel {
    return self->_dateLabel;
}

// [0x12dabc..0x12dae8]
- (void)setDateLabel:(id)dateLabel {
    self->_dateLabel = dateLabel;
    return;
}

// [0x12dae8..0x12daf4]
- (id)smallTimeLabel {
    return self->_smallTimeLabel;
}

// [0x12daf4..0x12db20]
- (void)setSmallTimeLabel:(id)smallTimeLabel {
    self->_smallTimeLabel = smallTimeLabel;
    return;
}


@end
