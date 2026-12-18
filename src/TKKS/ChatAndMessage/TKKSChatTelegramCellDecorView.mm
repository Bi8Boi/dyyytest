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
    r1 = [(id)*(arg0 + 0x20) setImage:arg1 forState:0];
    return *(arg0 + 0x20);

label_0x12cc8c: ;
    return v0;
}

// [0x12cc90..0x12cd38] // Refs: TKKSGlassCardView, UIColor
DYVal hook_or_fn_0x12cc90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:arg2 tintAlpha:arg3];
    r2 = [(id)r1 setCapsuleShape:1];
    r3 = [(id)r1 setInteractiveGlass:1];
    r4 = [UIColor colorWithWhite:1 alpha:arg3];
    r5 = [(id)r1 setReadabilityFillColor:r4];
    return r1;
}

// [0x12db54..0x12db90]
DYVal hook_or_fn_0x12db54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg0 - 1) hi 6) goto label_0x12db84;
    r1 = [@[@"周日", @"周一", @"周二", @"周三", @"周四", @"周五", @"周六"] objectAtIndexedSubscript:(arg0 - 1)];
    return r1;

label_0x12db84: ;
    return @"";
}

// [0x12db90..0x12dbdc]
DYVal hook_or_fn_0x12db90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    tmp1 = ((arg0 < 6) ? @"凌晨" : ((arg0 < 12) ? @"上午" : ((arg0 < 14) ? @"中午" : ((arg0 < 18) ? @"下午" : @"晚上"))));
    return tmp1;
}

// [0x12dbdc..0x12dc44] // Refs: UIColor
DYVal hook_or_fn_0x12dbdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x12dc24;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x12dc3c;

label_0x12dc24: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];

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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x12ce60;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setUserInteractionEnabled:1];
    r5 = [UIButton buttonWithType:0];
    r1->_avatarButton = r5;
    r6 = [r1->_avatarButton setClipsToBounds:1];
    r7 = [UIColor clearColor];
    r8 = [r1->_avatarButton setBackgroundColor:r7];
    r9 = [r1->_avatarButton layer];
    r10 = [(id)r9 setBorderWidth:0.0];
    r11 = [r1->_avatarButton addTarget:r1 action:@selector(avatarTapped) forControlEvents:64];
    r12 = [[UIImageView alloc] init];
    r1->_avatarImageView = r12;
    r13 = [r1->_avatarImageView setContentMode:2];
    r14 = [r1->_avatarImageView setClipsToBounds:1];
    r15 = [r1->_avatarImageView setUserInteractionEnabled:0];
    r16 = [r1->_avatarImageView setAutoresizingMask:18];
    r17 = [r1->_avatarButton addSubview:r1->_avatarImageView];
    r18 = [(id)r1 addSubview:r1->_avatarButton];
    r19 = [[UILabel alloc] init];
    r1->_dateLabel = r19;
    r20 = [r1->_dateLabel setNumberOfLines:2];
    r21 = [(id)r1 addSubview:r1->_dateLabel];
    r22 = [[UILabel alloc] init];
    r1->_smallTimeLabel = r22;
    r23 = [(id)r1 addSubview:r1->_smallTimeLabel];

label_0x12ce60: ;
    return r1;
}

// [0x12ce6c..0x12ceb8]
- (void)avatarTapped {
    DYVal r1, r2;
    r1 = [self onTapAvatar];
    if (!r1) goto label_0x12ceb0;
    r2 = [self onTapAvatar];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 telegramAvatarAlign];
    r3 = [(id)r1 telegramGroupHeaderEnabled];
    if (w20 == 1) goto label_0x12cf88;
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, v30, fromMe, groupStart);
    if ((r4 & 1)) goto label_0x12cf88;
    r5 = DY_SDK_CALL(CGRectGetMaxY, r4, v30, fromMe, groupStart);

label_0x12cf88: ;
    r6 = DY_SDK_CALL(CGRectGetMaxY);
    if (!w20) goto label_0x12cfb8;
    r7 = [(id)r1 telegramAvatarSize];
    r8 = [self setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [self avatarButton];
    r10 = [(id)r9 setHidden:groupEnd];
    r11 = [self dateLabel];
    r12 = [(id)r11 setHidden:groupEnd];
    if ((groupEnd & 1)) goto label_0x12d704;
    r13 = [(id)r1 telegramAvatarSize];
    if (r2 < 2) goto label_0x12d034;
    r14 = DY_SDK_CALL(CGRectIsEmpty, r13, groupEnd);
    if (!r14) goto label_0x12d050;

label_0x12d034: ;
    goto label_0x12d088;

label_0x12d050: ;
    if (!fromMe) goto label_0x12d074;
    r15 = DY_SDK_CALL(CGRectGetMaxX);
    goto label_0x12d078;

label_0x12d074: ;
    r16 = DY_SDK_CALL(CGRectGetMinX);

label_0x12d078: ;

label_0x12d088: ;
    r17 = [self avatarButton];
    r18 = [(id)r17 setFrame:CGRectMake(d0, d1, d2, d3)];
    r19 = [(id)r1 telegramAvatarShapeMode];
    if (r19 != 1) goto label_0x12d0e4;
    goto label_0x12d108;

label_0x12d0e4: ;
    r20 = [(id)r1 telegramAvatarShape];

label_0x12d108: ;
    r21 = [self avatarButton];
    r22 = [(id)r21 layer];
    r23 = [(id)r22 setCornerRadius:d0];
    r24 = [self avatarButton];
    r25 = [(id)r24 bounds];
    r26 = [self avatarImageView];
    r27 = [(id)r26 setFrame:CGRectMake(d0, d1, d2, d3)];
    r28 = [self avatarImageView];
    r29 = [(id)r28 layer];
    r30 = [(id)r29 setCornerRadius:d0];
    if (timestamp) goto label_0x12d1c8;
    r31 = avatarImage.length;
    if (!r31) goto label_0x12d1e0;

label_0x12d1c8: ;
    r32 = [self avatarImageView];
    r33 = [(id)r32 setImage:0];
    r34 = avatarImage.length;
    if (!r34) goto label_0x12d234;
    r35 = [TKKSImageLoader shared];
    r36 = [self avatarImageView];
    r37 = [(id)r35 loadURL:avatarImage placeholder:timestamp title:@"" intoImageView:r36 completion:0];

label_0x12d234: ;
    r38 = [(id)r1 telegramDateFormat];
    if (d8 ls 0.0) goto label_0x12d398;
    r39 = [NSDate dateWithTimeIntervalSince1970:v2];
    r40 = [NSCalendar currentCalendar];
    r41 = [(id)r40 components:636 fromDate:r39];
    r42 = [(id)r41 hour];
    if (r38 == 2) goto label_0x12d3a8;
    if (r38 != 1) goto label_0x12d43c;
    r43 = [(id)r41 month];
    r44 = [(id)r41 day];
    r45 = [(id)r41 weekday];
    r46 = hook_or_fn_0x12db54(r45, 636, r39);
    r47 = [NSString stringWithFormat:@"%ld月%ld日 %@"];
    r48 = [(id)r41 hour];
    r49 = hook_or_fn_0x12db90(r48, @"%ld月%ld日 %@", r39);
    r50 = [(id)r41 minute];
    r51 = [NSString stringWithFormat:@"%@ %ld:%02ld"];
    r52 = [NSArray arrayWithObjects:&local_0x80 count:2];
    goto label_0x12d510;

label_0x12d398: ;
    goto label_0x12d530;

label_0x12d3a8: ;
    r53 = [(id)r41 year];
    r54 = [(id)r41 month];
    r55 = [(id)r41 day];
    r56 = [NSString stringWithFormat:@"%ld-%02ld-%02ld"];
    r57 = [(id)r41 hour];
    r58 = [(id)r41 minute];
    r59 = [NSString stringWithFormat:@"%02ld:%02ld"];
    r60 = [NSArray arrayWithObjects:&local_0x80 count:2];
    goto label_0x12d518;

label_0x12d43c: ;
    if (g_data_0x88d278 != -1) goto label_0x12d994;

label_0x12d450: ;
    r61 = [(id)g_data_0x88d270 stringFromDate:r39];
    r62 = [(id)r41 weekday];
    r63 = hook_or_fn_0x12db54(r62, r39);
    r64 = [NSString stringWithFormat:@"%@ %@"];
    r65 = [(id)r41 minute];
    r66 = [(id)r41 hour];
    r67 = hook_or_fn_0x12db90(r66, @"%@ %@");
    r68 = [NSString stringWithFormat:@"%ld:%02ld %@"];
    r69 = [NSArray arrayWithObjects:&local_0x80 count:2];

label_0x12d510: ;

label_0x12d530: ;
    r70 = [[NSMutableParagraphStyle alloc] init];
    r71 = [(id)r70 setLineSpacing:v2];
    r72 = [(id)r69 componentsJoinedByString:@"\n"];
    r73 = [NSDictionary dictionaryWithObjects:&local_0x78 forKeys:&local_0x70 count:1];
    r74 = [[NSAttributedString alloc] initWithString:r72 attributes:r73];
    r75 = [self dateLabel];
    r76 = [(id)r75 setAttributedText:r74];
    r77 = [(id)r1 telegramHeaderFontSize];
    r78 = [UIFont systemFontOfSize:r74 weight:r73];
    r79 = [self dateLabel];
    r80 = [(id)r79 setFont:r78];
    r81 = [(id)r1 telegramHeaderColor];
    if (r81) goto label_0x12d640;
    r82 = hook_or_fn_0x12dbdc(avatarURL, r78, r73);

label_0x12d640: ;
    r83 = [self dateLabel];
    r84 = [(id)r83 setTextColor:r82];
    if (r81) goto label_0x12d664;
    r85 = [self dateLabel];
    if (!fromMe) goto label_0x12d6a8;
    r86 = [(id)r85 setTextAlignment:2];
    goto label_0x12d6c0;
    r87 = [(id)r85 setTextAlignment:0];

label_0x12d6c0: ;
    r88 = [self dateLabel];
    r89 = [(id)r88 setFrame:CGRectMake(d0, d1, 150, d3)];

label_0x12d704: ;
    r90 = [(id)r1 telegramSmallTimeEnabled];
    if (d8 ls 0.0) goto label_0x12d72c;
    if (!r90) goto label_0x12d72c;
    r91 = DY_SDK_CALL(CGRectIsEmpty, r90);

label_0x12d72c: ;
    r92 = [self smallTimeLabel];
    r93 = [(id)r92 setHidden:r91];
    r94 = [self smallTimeLabel];
    r95 = [(id)r94 isHidden];
    if ((r95 & 1)) goto label_0x12d95c;
    if (d8 ls 0.0) goto label_0x12d7f8;
    r96 = [NSCalendar currentCalendar];
    r97 = [NSDate dateWithTimeIntervalSince1970:r91];
    r98 = [(id)r96 components:96 fromDate:r97];
    r99 = [(id)r98 hour];
    r100 = [(id)r98 minute];
    r101 = [NSString stringWithFormat:@"%02ld:%02ld"];
    goto label_0x12d800;

label_0x12d7f8: ;

label_0x12d800: ;
    r102 = [self smallTimeLabel];
    r103 = [(id)r102 setText:@""];
    r104 = [(id)r1 telegramSmallTimeFontSize];
    r105 = [UIFont systemFontOfSize:@"" weight:v3];
    r106 = [self smallTimeLabel];
    r107 = [(id)r106 setFont:r105];
    r108 = [(id)r1 telegramSmallTimeColor];
    if (r108) goto label_0x12d88c;
    r109 = hook_or_fn_0x12dbdc(avatarURL, r105);

label_0x12d88c: ;
    r110 = [self smallTimeLabel];
    r111 = [(id)r110 setTextColor:r109];
    if (r108) goto label_0x12d8b4;
    r112 = DY_SDK_CALL(CGRectGetMaxY, r108, r109);
    r113 = [self smallTimeLabel];
    if (!fromMe) goto label_0x12d910;
    r114 = [(id)r113 setTextAlignment:2];
    r115 = DY_SDK_CALL(CGRectGetMinX, r113, 2);
    goto label_0x12d938;
    r116 = [(id)r115 setTextAlignment:0];
    r117 = DY_SDK_CALL(CGRectGetMaxX, r113, 0);

label_0x12d938: ;
    r118 = [self smallTimeLabel];
    r119 = [(id)r118 setFrame:CGRectMake(d0, d1, 44, 16)];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x12d9ac;
    return;

label_0x12d994: ;
    r120 = DY_SDK_CALL(dispatch_once, 0x88d278, __global_block_0x12dc44);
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
    r1 = [self avatarButton];
    r2 = [(id)r1 isHidden];
    if (!r2) goto label_0x12d9e4;
    goto label_0x12da1c;

label_0x12d9e4: ;
    r3 = [self avatarButton];
    r4 = [(id)r3 frame];
    r5 = DY_SDK_CALL(CGRectContainsPoint, r4);
    if (!r5) goto label_0x12da1c;
    r6 = [self avatarButton];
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

// [0x12db20..0x12db54]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
