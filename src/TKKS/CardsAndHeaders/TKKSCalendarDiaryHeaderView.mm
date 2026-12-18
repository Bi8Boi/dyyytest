// ============================================================================
//  TKKSCalendarDiaryHeaderView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCalendarDiaryHeaderView : UIView
//  Layout    : Binary Class @ 0x882a78 | Instance Size: 160 bytes
//  Members   : 19 ivars, 19 properties, 50 methods, 3 helper/hook funcs
//  Class Refs: NSCalendar, NSDate, NSDateFormatter, NSLocale, NSString, TKKSConfig, TKKSGlassCardView, TKKSImageLoader (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14a540..0x14a560]
DYVal hook_or_fn_0x14a540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) reloadFromConfig];
    return *(arg0 + 0x20);
}

// [0x14a560..0x14a5c4]
DYVal hook_or_fn_0x14a560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] photoDeck];
    r2 = [arg0[0x20] photoIdx];
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [arg0[0x20] postcardImageView];
    r5 = [(id)r4 setImage:r3];
    return r1;
}

// [0x14bda4..0x14bdc4]
DYVal hook_or_fn_0x14bda4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) reloadFromConfig];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSCalendarDiaryHeaderView

@implementation TKKSCalendarDiaryHeaderView

// [0x14a5c4..0x14a5fc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x14a5f0;
    r2 = [(id)r1 setupUI];
    r3 = [(id)r1 reloadFromConfig];

label_0x14a5f0: ;
    return r1;
}

// [0x14a5fc..0x14abf0]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal v3, v4, v5;
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1 tintAlpha:v3];
    self->_cardView = r3;
    r4 = [self->_cardView setCardMaterialKey:@"card_calendar"];
    r5 = [self->_cardView setInteractiveGlass:1];
    r6 = [self addSubview:self->_cardView];
    r7 = [[UIView alloc] init];
    self->_leftCol = r7;
    r8 = [UIColor clearColor];
    r9 = [self->_leftCol setBackgroundColor:r8];
    r10 = [self->_cardView contentView];
    r11 = [(id)r10 addSubview:self->_leftCol];
    r12 = [[UILabel alloc] init];
    self->_monthWeekdayLabel = r12;
    r13 = [UIFont monospacedSystemFontOfSize:self->_leftCol weight:v3];
    r14 = [self->_monthWeekdayLabel setFont:r13];
    r15 = [UIColor colorWithRed:r13 green:v3 blue:v4 alpha:v5];
    r16 = [self->_monthWeekdayLabel setTextColor:r15];
    r17 = [self->_leftCol addSubview:self->_monthWeekdayLabel];
    r18 = [[UILabel alloc] init];
    self->_dayNumberLabel = r18;
    r19 = [UIFont monospacedDigitSystemFontOfSize:self->_monthWeekdayLabel weight:v3];
    r20 = [self->_dayNumberLabel setFont:r19];
    r21 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r22 = [self->_dayNumberLabel setTextColor:r21];
    r23 = [self->_leftCol addSubview:self->_dayNumberLabel];
    r24 = [UIButton buttonWithType:0];
    self->_moodButton = r24;
    r25 = [UIFont systemFontOfSize:0 weight:v3];
    r26 = [self->_moodButton titleLabel];
    r27 = [(id)r26 setFont:r25];
    r28 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r29 = [self->_moodButton setTitleColor:r28 forState:0];
    r30 = [UIColor colorWithDynamicProvider:__global_block_0x146344];
    r31 = [self->_moodButton setBackgroundColor:r30];
    r32 = [self->_moodButton layer];
    r33 = [(id)r32 setCornerRadius:11];
    r34 = [self->_moodButton setContentEdgeInsets:r30];
    r35 = [self->_moodButton addTarget:self action:@selector(handleCycleMood) forControlEvents:64];
    r36 = [self->_leftCol addSubview:self->_moodButton];
    r37 = [[UIView alloc] init];
    self->_dividerLine = r37;
    r38 = [UIColor colorWithDynamicProvider:__global_block_0x146344];
    r39 = [self->_dividerLine setBackgroundColor:r38];
    r40 = [self->_cardView contentView];
    r41 = [(id)r40 addSubview:self->_dividerLine];
    r42 = [[UIImageView alloc] init];
    self->_photoThumbView = r42;
    r43 = [self->_photoThumbView setContentMode:2];
    r44 = [self->_photoThumbView setClipsToBounds:1];
    r45 = [self->_photoThumbView layer];
    r46 = [(id)r45 setCornerRadius:12];
    r47 = [self->_photoThumbView layer];
    r48 = [(id)r47 setCornerCurve:(*kCACornerCurveContinuous)];
    r49 = [self->_photoThumbView layer];
    r50 = [(id)r49 setBorderWidth:1.2];
    r51 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:@selector(handleCycleMood)];
    r52 = [(id)r51 CGColor];
    r53 = [self->_photoThumbView layer];
    r54 = [(id)r53 setBorderColor:r52];
    r55 = [self->_photoThumbView setUserInteractionEnabled:1];
    r56 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCyclePhoto)];
    r57 = [self->_photoThumbView addGestureRecognizer:r56];
    r58 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPressPhoto:)];
    r59 = [self->_photoThumbView addGestureRecognizer:r58];
    r60 = [self->_cardView contentView];
    r61 = [(id)r60 addSubview:self->_photoThumbView];
    r62 = [[UILabel alloc] init];
    self->_diaryTitleLabel = r62;
    r63 = [UIFont systemFontOfSize:self->_photoThumbView weight:@selector(handleLongPressPhoto:)];
    r64 = [self->_diaryTitleLabel setFont:r63];
    r65 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r66 = [self->_diaryTitleLabel setTextColor:r65];
    r67 = [self->_diaryTitleLabel setUserInteractionEnabled:1];
    r68 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapCountdown)];
    r69 = [self->_diaryTitleLabel addGestureRecognizer:r68];
    r70 = [self->_cardView contentView];
    r71 = [(id)r70 addSubview:self->_diaryTitleLabel];
    r72 = [[UILabel alloc] init];
    self->_diaryCountdownLabel = r72;
    r73 = [UIFont systemFontOfSize:self->_diaryTitleLabel weight:@selector(handleTapCountdown)];
    r74 = [self->_diaryCountdownLabel setFont:r73];
    r75 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r76 = [self->_diaryCountdownLabel setTextColor:r75];
    r77 = [self->_diaryCountdownLabel setUserInteractionEnabled:1];
    r78 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapCountdown)];
    r79 = [self->_diaryCountdownLabel addGestureRecognizer:r78];
    r80 = [self->_cardView contentView];
    r81 = [(id)r80 addSubview:self->_diaryCountdownLabel];
    r82 = [[UIStackView alloc] init];
    self->_weekStack = r82;
    r83 = [self->_weekStack setAxis:0];
    r84 = [self->_weekStack setDistribution:3];
    r85 = [self->_weekStack setAlignment:3];
    r86 = [self->_cardView contentView];
    r87 = [(id)r86 addSubview:self->_weekStack];
    r88 = [self rebuildWeekDots];
    r89 = [[UILabel alloc] init];
    self->_onlineSummaryLabel = r89;
    r90 = [UIFont systemFontOfSize:self->_weekStack weight:@selector(handleTapCountdown)];
    r91 = [self->_onlineSummaryLabel setFont:r90];
    r92 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r93 = [self->_onlineSummaryLabel setTextColor:r92];
    r94 = [self->_cardView contentView];
    r95 = [(id)r94 addSubview:self->_onlineSummaryLabel];
    r96 = [[UIView alloc] init];
    self->_overlapAvatarsHost = r96;
    r97 = [UIColor clearColor];
    r98 = [self->_overlapAvatarsHost setBackgroundColor:r97];
    r99 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapTopFriend)];
    r100 = [self->_overlapAvatarsHost addGestureRecognizer:r99];
    r101 = [self->_cardView contentView];
    r102 = [(id)r101 addSubview:self->_overlapAvatarsHost];
    return;
}

// [0x14abf0..0x14aeec]
- (void)rebuildWeekDots {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = [self->_weekStack arrangedSubviews];
    r2 = [(id)r1 copy];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r3) goto label_0x14ac74;

label_0x14ac3c: ;
    if ((*v8) == 0) goto label_0x14ac4c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [self->_weekStack removeArrangedSubview:(*v8)[0]];
    r6 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r3) goto label_0x14ac40;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r7) goto label_0x14ac3c;
    r8 = [NSCalendar currentCalendar];
    r9 = [NSDate date];
    r10 = [(id)r8 component:512 fromDate:r9];

label_0x14ad10: ;
    if (0 == 7) goto label_0x14aed4;
    r11 = [[UIStackView alloc] init];
    r12 = [(id)r11 setAxis:1];
    r13 = [(id)r11 setAlignment:3];
    r14 = [(id)r11 setSpacing:3];
    r15 = [[UILabel alloc] init];
    r16 = [@[@"一", @"二", @"三", @"四", @"五", @"六", @"日"] objectAtIndexedSubscript:0];
    r17 = [(id)r15 setText:r16];
    r18 = [UIFont systemFontOfSize:r16 weight:v3];
    r19 = [(id)r15 setFont:r18];
    if (((r10 == 1) ? 6 : (r10 - 2)) != 0) goto label_0x14ada8;
    r20 = [UIColor colorWithRed:r18 green:v3 blue:v4 alpha:v5];
    goto label_0x14adb8;
    r21 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r22 = [(id)r15 setTextColor:r21];
    r23 = [(id)r11 addArrangedSubview:r15];
    r24 = [[UIView alloc] init];
    r25 = [(id)r24 setTranslatesAutoresizingMaskIntoConstraints:0];
    r26 = [(id)r24 widthAnchor];
    r27 = [(id)r26 constraintEqualToConstant:0];
    r28 = [(id)r27 setActive:1];
    r29 = [(id)r24 heightAnchor];
    r30 = [(id)r29 constraintEqualToConstant:1];
    r31 = [(id)r30 setActive:1];
    r32 = [(id)r24 layer];
    r33 = [(id)r32 setCornerRadius:3.5];
    if (((r10 == 1) ? 6 : (r10 - 2)) != 0) goto label_0x14ae6c;
    goto label_0x14ae7c;

label_0x14ae6c: ;
    if (0 >= ((r10 == 1) ? 6 : (r10 - 2))) goto label_0x14ae8c;

label_0x14ae7c: ;
    r34 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x14aea0;

label_0x14ae8c: ;
    r35 = [(id)v0 colorWithDynamicProvider:__global_block_0x146344];
    r36 = [(id)r24 setBackgroundColor:r35];
    r37 = [(id)r11 addArrangedSubview:r24];
    r38 = [self->_weekStack addArrangedSubview:r11];
    goto label_0x14ad10;
    if ((*stack_chk_guard) != v8) goto label_0x14aee8;
    return;

label_0x14aee8: ;

label_0x14ac40: ;
label_0x14ac4c: ;
label_0x14ac74: ;
label_0x14ada8: ;
label_0x14adb8: ;
label_0x14aea0: ;
label_0x14aed4: ;
    return;
}

// [0x14aeec..0x14af44]
- (void)handleCycleMood {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x1458d4(self);
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 cycleTodayMood];
    r4 = [self->_moodButton setTitle:r3 forState:0];
    r5 = [self setNeedsLayout];
    return;
}

// [0x14af44..0x14b04c]
- (void)handleCyclePhoto {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesImagesForScope:@"calendar"];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x14b008;

label_0x14af90: ;
    r4 = [self->_photoDeck count];
    if (!r4) goto label_0x14b000;
    r5 = hook_or_fn_0x1458d4(r4);
    r6 = [self->_photoDeck count];
    self->_photoIdx = self->_photoIdx;
    r7 = [UIView transitionWithView:self->_photoThumbView duration:0x500000 options:&local_0x8 animations:0 completion:v6];

label_0x14b000: ;
    return;

label_0x14b008: ;
    r8 = [self onTapPickPhoto];
    if (!r8) goto label_0x14af90;
    r9 = hook_or_fn_0x1458d4(0);
    r10 = [self onTapPickPhoto];
    (r10[0x10])(r10);
    return;
    return;
}

// [0x14b04c..0x14b118]
- (void)handleLongPressPhoto:(id)handleLongPressPhoto {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = [handleLongPressPhoto state];
    if (r1 != 1) goto label_0x14b0f8;
    r2 = hook_or_fn_0x1458d4(r1, v30, handleLongPressPhoto);
    *&local_0x28 = /* weak */ self;
    r3 = [self photoThumbView];
    r4 = [self cardView];
    r5 = [self photoIdx];
    r6 = [self onTapPickPhoto];
    r7 = hook_or_fn_0x1459d4(((r3 == 0) ? self : r3), r4, @"calendar", r5);
    return;
    goto label_0x14b110;
    r8 = __Unwind_Resume((&local_0x0 + 0x20), r4, @"calendar", r5);

label_0x14b0f8: ;
label_0x14b110: ;
    return;
}

// [0x14b118..0x14b168]
- (void)handleTapCountdown {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1458d4(self);
    r2 = [self onTapEditCountdown];
    if (!r2) goto label_0x14b160;
    r3 = [self onTapEditCountdown];
    (r3[0x10])(r3, _cmd);
    return;
    return;

label_0x14b160: ;
    return;
}

// [0x14b168..0x14b1e8]
- (void)handleTapTopFriend {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self topFriendChat];
    if (!r1) goto label_0x14b1e0;
    r2 = [self onSelectChatItem];
    if (!r2) goto label_0x14b1e0;
    r3 = hook_or_fn_0x1458d4(r1);
    r4 = [self onSelectChatItem];
    r5 = [self topFriendChat];
    (r4[0x10])(r4, r5);
    return;
    return;

label_0x14b1e0: ;
    return;
}

// [0x14b1e8..0x14b434]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30;
    r1 = [TKKSConfig shared];
    r2 = [NSDate date];
    r3 = [[NSDateFormatter alloc] init];
    r4 = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    r5 = [(id)r3 setLocale:r4];
    r6 = [(id)r3 setDateFormat:@"MMM · EEE"];
    r7 = [(id)r3 stringFromDate:r2];
    r8 = [(id)r7 uppercaseString];
    r9 = [self->_monthWeekdayLabel setText:r8];
    r10 = [[NSDateFormatter alloc] init];
    r11 = [(id)r10 setDateFormat:@"dd"];
    r12 = [(id)r10 stringFromDate:r2];
    r13 = [self->_dayNumberLabel setText:r12];
    r14 = [(id)r1 todayMoodText];
    r15 = [self->_moodButton setTitle:r14 forState:0];
    r16 = hook_or_fn_0x1458fc(@"calendar", v30, r14, 0);
    self->_photoDeck = r16;
    r17 = [self->_photoDeck count];
    self->_photoIdx = r14;
    r18 = [self->_photoDeck objectAtIndexedSubscript:r14];
    r19 = [self->_photoThumbView setImage:r18];
    r20 = [(id)r1 piecesTitle];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x14b38c;
    r22 = [(id)r1 piecesTitle];
    goto label_0x14b394;

label_0x14b38c: ;

label_0x14b394: ;
    r23 = [self->_diaryTitleLabel setText:@"拾光日记"];
    if (!r21) goto label_0x14b3ac;
    r24 = [(id)r1 daysUntilCountdownTarget];
    r25 = [(id)r1 countdownLabel];
    r26 = [NSString stringWithFormat:@"%@还有 %ld 天"];
    r27 = [self->_diaryCountdownLabel setText:r26];
    r28 = [self rebuildWeekDots];
    r29 = [self setNeedsLayout];
    return;

label_0x14b3ac: ;
    return;
}

// [0x14b434..0x14b738]
- (void)updateWithChats:(id)chats dailyAvatars:(id)dailyAvatars {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = hook_or_fn_0x145598(chats, 4, chats, dailyAvatars);
    r2 = [(id)r1 firstObject];
    r3 = [self setTopFriendChat:r2];
    r4 = [dailyAvatars countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r4) goto label_0x14b4f8;

label_0x14b4b8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x14b4c8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, dailyAvatars);

label_0x14b4c8: ;
    r6 = [v8[0] isSystemShortcut];
    if ((0 + 1) < r4) goto label_0x14b4bc;
    r7 = [dailyAvatars countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r7) goto label_0x14b4b8;
    goto label_0x14b4fc;

label_0x14b4f8: ;
    r8 = hook_or_fn_0x1454f0(chats);
    r9 = [(id)r1 count];
    if (r8 < 1) goto label_0x14b53c;
    goto label_0x14b548;

label_0x14b53c: ;

label_0x14b548: ;
    r10 = [NSString stringWithFormat:v2];
    r11 = [self->_onlineSummaryLabel setText:r10];
    r12 = [self->_overlapAvatarsHost subviews];
    r13 = [(id)r12 copy];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r14) goto label_0x14b5d4;

label_0x14b5a4: ;
    if ((*v8) == (*0)) goto label_0x14b5b4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x14b5b4: ;
    r16 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r14) goto label_0x14b5a8;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r17) goto label_0x14b5a4;
    r18 = [(id)r1 count];
    if (0 >= r18) goto label_0x14b70c;
    r19 = [(id)r1 objectAtIndexedSubscript:0];
    r20 = [[UIImageView alloc] init];
    r21 = [(id)r20 setContentMode:2];
    r22 = [(id)r20 setClipsToBounds:1];
    r23 = [(id)r20 layer];
    r24 = [(id)r23 setCornerRadius:11];
    r25 = [(id)r20 layer];
    r26 = [(id)r25 setBorderWidth:1.5];
    r27 = [UIColor colorWithWhite:1 alpha:&local_0xa0];
    r28 = [(id)r27 CGColor];
    r29 = [(id)r20 layer];
    r30 = [(id)r29 setBorderColor:r28];
    r31 = [TKKSImageLoader shared];
    r32 = [(id)r19 avatarURL];
    r33 = [(id)r19 placeholderAvatar];
    r34 = [(id)r19 title];
    r35 = [(id)r31 loadURL:r32 placeholder:r33 title:r34 intoImageView:r20];
    r36 = [self->_overlapAvatarsHost addSubview:r20];
    goto label_0x14b5e4;

label_0x14b70c: ;
    r37 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x14b734;
    return;

label_0x14b734: ;

label_0x14b4bc: ;
label_0x14b4fc: ;
label_0x14b5a8: ;
label_0x14b5d4: ;
label_0x14b5e4: ;
    return;
}

// [0x14b738..0x14b9ac]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v2;
    double d11 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    if ((d2 + -32) > 80) goto label_0x14b9a4;
    r4 = [self->_cardView setFrame:CGRectMake(16, 4, d2, d3)];
    r5 = [self->_leftCol setFrame:CGRectMake(14, 12, d2, ((d3 + -10) + -24))];
    r6 = [self->_monthWeekdayLabel setFrame:CGRectMake(0.0, 2, d2, 15)];
    r7 = [self->_dayNumberLabel setFrame:CGRectMake(0.0, 20, d2, 48)];
    r8 = [self->_moodButton sizeThatFits:v2];
    r9 = [self->_leftCol bounds];
    r10 = [self->_moodButton setFrame:CGRectMake(0.0, (48 + -24), d2, 24)];
    r11 = [self->_dividerLine setFrame:CGRectMake(126, 16, 0.8, 24)];
    r12 = [self->_dividerLine frame];
    r13 = DY_SDK_CALL(CGRectGetMaxX, r12, @selector(layoutSubviews));
    r14 = [self->_photoThumbView setFrame:CGRectMake(((d2 + -32) - (126 + 12)), 14, 62, 50)];
    r15 = [self->_diaryTitleLabel setFrame:CGRectMake(((((d2 + -32) - (126 + 12)) + -14) + -72), 18, 62, 19)];
    r16 = [self->_diaryCountdownLabel setFrame:CGRectMake(((((d2 + -32) - (126 + 12)) + -14) + -72), 41, 62, 16)];
    r17 = [self->_weekStack setFrame:CGRectMake(((((d2 + -32) - (126 + 12)) + -14) + -72), 74, 62, 26)];
    r18 = [self->_overlapAvatarsHost subviews];
    r19 = [(id)r18 count];
    if (!r19) goto label_0x14b90c;
    r20 = [(id)r18 count];
    r21 = [self->_overlapAvatarsHost setFrame:CGRectMake((((d2 + -32) + -14) - 0.0), 22, 0.0, 22)];
    r22 = [(id)r18 count];
    if (0 >= r22) goto label_0x14b964;
    r23 = [(id)r18 objectAtIndexedSubscript:0];
    r24 = [(id)r23 setFrame:CGRectMake((((d2 + -32) + -14) - 0.0), 0.0, 22, 22)];
    goto label_0x14b924;

label_0x14b964: ;
    r25 = [self->_overlapAvatarsHost frame];
    r26 = DY_SDK_CALL(CGRectGetMinX, r25);
    r27 = [self->_onlineSummaryLabel setFrame:CGRectMake(((-30 - d11) + -6), 40, d2, 18)];

label_0x14b9a4: ;
    return;

label_0x14b90c: ;
label_0x14b924: ;
    return;
}

// [0x14b9ac..0x14b9b8]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x14b9b8..0x14b9c4]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x14b9c4..0x14b9d0]
- (id /* block */)onTapEditCountdown {
    return self->_onTapEditCountdown;
}

// [0x14b9d0..0x14b9dc]
- (void)setOnTapEditCountdown:(id /* block */)onTapEditCountdown {
    self->_onTapEditCountdown = onTapEditCountdown;
    return;
}

// [0x14b9dc..0x14b9e8]
- (id /* block */)onTapPickPhoto {
    return self->_onTapPickPhoto;
}

// [0x14b9e8..0x14b9f4]
- (void)setOnTapPickPhoto:(id /* block */)onTapPickPhoto {
    self->_onTapPickPhoto = onTapPickPhoto;
    return;
}

// [0x14b9f4..0x14ba00]
- (id /* block */)onTapOpenSettings {
    return self->_onTapOpenSettings;
}

// [0x14ba00..0x14ba0c]
- (void)setOnTapOpenSettings:(id /* block */)onTapOpenSettings {
    self->_onTapOpenSettings = onTapOpenSettings;
    return;
}

// [0x14ba0c..0x14ba18]
- (id)cardView {
    return self->_cardView;
}

// [0x14ba18..0x14ba44]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x14ba44..0x14ba50]
- (id)leftCol {
    return self->_leftCol;
}

// [0x14ba50..0x14ba7c]
- (void)setLeftCol:(id)leftCol {
    self->_leftCol = leftCol;
    return;
}

// [0x14ba7c..0x14ba88]
- (id)monthWeekdayLabel {
    return self->_monthWeekdayLabel;
}

// [0x14ba88..0x14bab4]
- (void)setMonthWeekdayLabel:(id)monthWeekdayLabel {
    self->_monthWeekdayLabel = monthWeekdayLabel;
    return;
}

// [0x14bab4..0x14bac0]
- (id)dayNumberLabel {
    return self->_dayNumberLabel;
}

// [0x14bac0..0x14baec]
- (void)setDayNumberLabel:(id)dayNumberLabel {
    self->_dayNumberLabel = dayNumberLabel;
    return;
}

// [0x14baec..0x14baf8]
- (id)moodButton {
    return self->_moodButton;
}

// [0x14baf8..0x14bb24]
- (void)setMoodButton:(id)moodButton {
    self->_moodButton = moodButton;
    return;
}

// [0x14bb24..0x14bb30]
- (id)dividerLine {
    return self->_dividerLine;
}

// [0x14bb30..0x14bb5c]
- (void)setDividerLine:(id)dividerLine {
    self->_dividerLine = dividerLine;
    return;
}

// [0x14bb5c..0x14bb68]
- (id)photoThumbView {
    return self->_photoThumbView;
}

// [0x14bb68..0x14bb94]
- (void)setPhotoThumbView:(id)photoThumbView {
    self->_photoThumbView = photoThumbView;
    return;
}

// [0x14bb94..0x14bba0]
- (id)diaryTitleLabel {
    return self->_diaryTitleLabel;
}

// [0x14bba0..0x14bbcc]
- (void)setDiaryTitleLabel:(id)diaryTitleLabel {
    self->_diaryTitleLabel = diaryTitleLabel;
    return;
}

// [0x14bbcc..0x14bbd8]
- (id)diaryCountdownLabel {
    return self->_diaryCountdownLabel;
}

// [0x14bbd8..0x14bc04]
- (void)setDiaryCountdownLabel:(id)diaryCountdownLabel {
    self->_diaryCountdownLabel = diaryCountdownLabel;
    return;
}

// [0x14bc04..0x14bc10]
- (id)weekStack {
    return self->_weekStack;
}

// [0x14bc10..0x14bc3c]
- (void)setWeekStack:(id)weekStack {
    self->_weekStack = weekStack;
    return;
}

// [0x14bc3c..0x14bc48]
- (id)onlineSummaryLabel {
    return self->_onlineSummaryLabel;
}

// [0x14bc48..0x14bc74]
- (void)setOnlineSummaryLabel:(id)onlineSummaryLabel {
    self->_onlineSummaryLabel = onlineSummaryLabel;
    return;
}

// [0x14bc74..0x14bc80]
- (id)overlapAvatarsHost {
    return self->_overlapAvatarsHost;
}

// [0x14bc80..0x14bcac]
- (void)setOverlapAvatarsHost:(id)overlapAvatarsHost {
    self->_overlapAvatarsHost = overlapAvatarsHost;
    return;
}

// [0x14bcac..0x14bcb8]
- (id)photoDeck {
    return self->_photoDeck;
}

// [0x14bcb8..0x14bce4]
- (void)setPhotoDeck:(id)photoDeck {
    self->_photoDeck = photoDeck;
    return;
}

// [0x14bce4..0x14bcf0]
- (NSUInteger)photoIdx {
    return self->_photoIdx;
}

// [0x14bcf0..0x14bcfc]
- (void)setPhotoIdx:(NSUInteger)photoIdx {
    self->_photoIdx = photoIdx;
    return;
}

// [0x14bcfc..0x14bd08]
- (id)topFriendChat {
    return self->_topFriendChat;
}

// [0x14bd08..0x14bd34]
- (void)setTopFriendChat:(id)topFriendChat {
    self->_topFriendChat = topFriendChat;
    return;
}

// [0x14bd34..0x14bda4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
