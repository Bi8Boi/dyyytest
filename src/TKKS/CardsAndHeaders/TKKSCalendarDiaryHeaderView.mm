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
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadFromConfig));
    return *(arg0 + 0x20);
}

// [0x14a560..0x14a5c4]
DYVal hook_or_fn_0x14a560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(photoDeck));
    r2 = DYMsg(arg0[0x20], @selector(photoIdx));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(arg0[0x20], @selector(postcardImageView));
    r5 = DYMsg(r4, @selector(setImage:), r3);
    return r1;
}

// [0x14bda4..0x14bdc4]
DYVal hook_or_fn_0x14bda4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadFromConfig));
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSCalendarDiaryHeaderView

@implementation TKKSCalendarDiaryHeaderView

// [0x14a5c4..0x14a5fc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCalendarDiaryHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x14a5f0;
    r2 = DYMsg(r1, @selector(setupUI));
    r3 = DYMsg(r1, @selector(reloadFromConfig));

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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r1, v3);
    self->_cardView = r3;
    r4 = DYMsg(self->_cardView, @selector(setCardMaterialKey:), @"card_calendar");
    r5 = DYMsg(self->_cardView, @selector(setInteractiveGlass:), 1);
    r6 = DYMsg(self, @selector(addSubview:), self->_cardView);
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_leftCol = r7;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(self->_leftCol, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(self->_cardView, @selector(contentView));
    r11 = DYMsg(r10, @selector(addSubview:), self->_leftCol);
    r12 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_monthWeekdayLabel = r12;
    r13 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), self->_leftCol, v3);
    r14 = DYMsg(self->_monthWeekdayLabel, @selector(setFont:), r13);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r13, v3, v4, v5);
    r16 = DYMsg(self->_monthWeekdayLabel, @selector(setTextColor:), r15);
    r17 = DYMsg(self->_leftCol, @selector(addSubview:), self->_monthWeekdayLabel);
    r18 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_dayNumberLabel = r18;
    r19 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_monthWeekdayLabel, v3);
    r20 = DYMsg(self->_dayNumberLabel, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r22 = DYMsg(self->_dayNumberLabel, @selector(setTextColor:), r21);
    r23 = DYMsg(self->_leftCol, @selector(addSubview:), self->_dayNumberLabel);
    r24 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_moodButton = r24;
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r26 = DYMsg(self->_moodButton, @selector(titleLabel));
    r27 = DYMsg(r26, @selector(setFont:), r25);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r29 = DYMsg(self->_moodButton, @selector(setTitleColor:forState:), r28, 0);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r31 = DYMsg(self->_moodButton, @selector(setBackgroundColor:), r30);
    r32 = DYMsg(self->_moodButton, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 11);
    r34 = DYMsg(self->_moodButton, @selector(setContentEdgeInsets:), r30);
    r35 = DYMsg(self->_moodButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleCycleMood), 64);
    r36 = DYMsg(self->_leftCol, @selector(addSubview:), self->_moodButton);
    r37 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_dividerLine = r37;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r39 = DYMsg(self->_dividerLine, @selector(setBackgroundColor:), r38);
    r40 = DYMsg(self->_cardView, @selector(contentView));
    r41 = DYMsg(r40, @selector(addSubview:), self->_dividerLine);
    r42 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_photoThumbView = r42;
    r43 = DYMsg(self->_photoThumbView, @selector(setContentMode:), 2);
    r44 = DYMsg(self->_photoThumbView, @selector(setClipsToBounds:), 1);
    r45 = DYMsg(self->_photoThumbView, @selector(layer));
    r46 = DYMsg(r45, @selector(setCornerRadius:), 12);
    r47 = DYMsg(self->_photoThumbView, @selector(layer));
    r48 = DYMsg(r47, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r49 = DYMsg(self->_photoThumbView, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderWidth:), 1.2);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), @selector(handleCycleMood));
    r52 = DYMsg(r51, @selector(CGColor));
    r53 = DYMsg(self->_photoThumbView, @selector(layer));
    r54 = DYMsg(r53, @selector(setBorderColor:), r52);
    r55 = DYMsg(self->_photoThumbView, @selector(setUserInteractionEnabled:), 1);
    r56 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCyclePhoto));
    r57 = DYMsg(self->_photoThumbView, @selector(addGestureRecognizer:), r56);
    r58 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPressPhoto:));
    r59 = DYMsg(self->_photoThumbView, @selector(addGestureRecognizer:), r58);
    r60 = DYMsg(self->_cardView, @selector(contentView));
    r61 = DYMsg(r60, @selector(addSubview:), self->_photoThumbView);
    r62 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_diaryTitleLabel = r62;
    r63 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_photoThumbView, @selector(handleLongPressPhoto:));
    r64 = DYMsg(self->_diaryTitleLabel, @selector(setFont:), r63);
    r65 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r66 = DYMsg(self->_diaryTitleLabel, @selector(setTextColor:), r65);
    r67 = DYMsg(self->_diaryTitleLabel, @selector(setUserInteractionEnabled:), 1);
    r68 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTapCountdown));
    r69 = DYMsg(self->_diaryTitleLabel, @selector(addGestureRecognizer:), r68);
    r70 = DYMsg(self->_cardView, @selector(contentView));
    r71 = DYMsg(r70, @selector(addSubview:), self->_diaryTitleLabel);
    r72 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_diaryCountdownLabel = r72;
    r73 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_diaryTitleLabel, @selector(handleTapCountdown));
    r74 = DYMsg(self->_diaryCountdownLabel, @selector(setFont:), r73);
    r75 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r76 = DYMsg(self->_diaryCountdownLabel, @selector(setTextColor:), r75);
    r77 = DYMsg(self->_diaryCountdownLabel, @selector(setUserInteractionEnabled:), 1);
    r78 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTapCountdown));
    r79 = DYMsg(self->_diaryCountdownLabel, @selector(addGestureRecognizer:), r78);
    r80 = DYMsg(self->_cardView, @selector(contentView));
    r81 = DYMsg(r80, @selector(addSubview:), self->_diaryCountdownLabel);
    r82 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    self->_weekStack = r82;
    r83 = DYMsg(self->_weekStack, @selector(setAxis:), 0);
    r84 = DYMsg(self->_weekStack, @selector(setDistribution:), 3);
    r85 = DYMsg(self->_weekStack, @selector(setAlignment:), 3);
    r86 = DYMsg(self->_cardView, @selector(contentView));
    r87 = DYMsg(r86, @selector(addSubview:), self->_weekStack);
    r88 = DYMsg(self, @selector(rebuildWeekDots));
    r89 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_onlineSummaryLabel = r89;
    r90 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_weekStack, @selector(handleTapCountdown));
    r91 = DYMsg(self->_onlineSummaryLabel, @selector(setFont:), r90);
    r92 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r93 = DYMsg(self->_onlineSummaryLabel, @selector(setTextColor:), r92);
    r94 = DYMsg(self->_cardView, @selector(contentView));
    r95 = DYMsg(r94, @selector(addSubview:), self->_onlineSummaryLabel);
    r96 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_overlapAvatarsHost = r96;
    r97 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r98 = DYMsg(self->_overlapAvatarsHost, @selector(setBackgroundColor:), r97);
    r99 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTapTopFriend));
    r100 = DYMsg(self->_overlapAvatarsHost, @selector(addGestureRecognizer:), r99);
    r101 = DYMsg(self->_cardView, @selector(contentView));
    r102 = DYMsg(r101, @selector(addSubview:), self->_overlapAvatarsHost);
    return;
}

// [0x14abf0..0x14aeec]
- (void)rebuildWeekDots {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = DYMsg(self->_weekStack, @selector(arrangedSubviews));
    r2 = DYMsg(r1, @selector(copy));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x14ac74;

label_0x14ac3c: ;
    if ((*DYVal(v8)) == 0) goto label_0x14ac4c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(self->_weekStack, @selector(removeArrangedSubview:), (*DYVal(v8))[0]);
    r6 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r3) goto label_0x14ac40;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r7) goto label_0x14ac3c;
    r8 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r8, @selector(component:fromDate:), 512, r9);

label_0x14ad10: ;
    if (0 == 7) goto label_0x14aed4;
    r11 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r12 = DYMsg(r11, @selector(setAxis:), 1);
    r13 = DYMsg(r11, @selector(setAlignment:), 3);
    r14 = DYMsg(r11, @selector(setSpacing:), 3);
    r15 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r16 = DYMsg(@[@"一", @"二", @"三", @"四", @"五", @"六", @"日"], @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(r15, @selector(setText:), r16);
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, v3);
    r19 = DYMsg(r15, @selector(setFont:), r18);
    if (((r10 == 1) ? 6 : (r10 - 2)) != 0) goto label_0x14ada8;
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r18, v3, v4, v5);
    goto label_0x14adb8;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r22 = DYMsg(r15, @selector(setTextColor:), r21);
    r23 = DYMsg(r11, @selector(addArrangedSubview:), r15);
    r24 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r25 = DYMsg(r24, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r26 = DYMsg(r24, @selector(widthAnchor));
    r27 = DYMsg(r26, @selector(constraintEqualToConstant:), 0);
    r28 = DYMsg(r27, @selector(setActive:), 1);
    r29 = DYMsg(r24, @selector(heightAnchor));
    r30 = DYMsg(r29, @selector(constraintEqualToConstant:), 1);
    r31 = DYMsg(r30, @selector(setActive:), 1);
    r32 = DYMsg(r24, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 3.5);
    if (((r10 == 1) ? 6 : (r10 - 2)) != 0) goto label_0x14ae6c;
    goto label_0x14ae7c;

label_0x14ae6c: ;
    if (0 >= ((r10 == 1) ? 6 : (r10 - 2))) goto label_0x14ae8c;

label_0x14ae7c: ;
    r34 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x14aea0;

label_0x14ae8c: ;
    r35 = DYMsg(v0, @selector(colorWithDynamicProvider:), __global_block_0x146344);
    r36 = DYMsg(r24, @selector(setBackgroundColor:), r35);
    r37 = DYMsg(r11, @selector(addArrangedSubview:), r24);
    r38 = DYMsg(self->_weekStack, @selector(addArrangedSubview:), r11);
    goto label_0x14ad10;
    if (stack_chk_guard != v8) goto label_0x14aee8;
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
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(cycleTodayMood));
    r4 = DYMsg(self->_moodButton, @selector(setTitle:forState:), r3, 0);
    r5 = DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x14af44..0x14b04c]
- (void)handleCyclePhoto {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesImagesForScope:), @"calendar");
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x14b008;

label_0x14af90: ;
    r4 = DYMsg(self->_photoDeck, @selector(count));
    if (!r4) goto label_0x14b000;
    r5 = hook_or_fn_0x1458d4(r4);
    r6 = DYMsg(self->_photoDeck, @selector(count));
    self->_photoIdx = self->_photoIdx;
    r7 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self->_photoThumbView, 0x500000, &local_0x8, 0, v6);

label_0x14b000: ;
    return;

label_0x14b008: ;
    r8 = DYMsg(self, @selector(onTapPickPhoto));
    if (!r8) goto label_0x14af90;
    r9 = hook_or_fn_0x1458d4(0);
    r10 = DYMsg(self, @selector(onTapPickPhoto));
    (r10[0x10])(r10);
    return;
    return;
}

// [0x14b04c..0x14b118]
- (void)handleLongPressPhoto:(id)handleLongPressPhoto {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYMsg(handleLongPressPhoto, @selector(state));
    if (r1 != 1) goto label_0x14b0f8;
    r2 = hook_or_fn_0x1458d4(r1, v30, handleLongPressPhoto);
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self, @selector(photoThumbView));
    r4 = DYMsg(self, @selector(cardView));
    r5 = DYMsg(self, @selector(photoIdx));
    r6 = DYMsg(self, @selector(onTapPickPhoto));
    r7 = hook_or_fn_0x1459d4(((r3 == 0) ? DYVal(self ) : DYVal(r3)), r4, @"calendar", r5);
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
    r2 = DYMsg(self, @selector(onTapEditCountdown));
    if (!r2) goto label_0x14b160;
    r3 = DYMsg(self, @selector(onTapEditCountdown));
    (r3[0x10])(r3, _cmd);
    return;
    return;

label_0x14b160: ;
    return;
}

// [0x14b168..0x14b1e8]
- (void)handleTapTopFriend {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(topFriendChat));
    if (!r1) goto label_0x14b1e0;
    r2 = DYMsg(self, @selector(onSelectChatItem));
    if (!r2) goto label_0x14b1e0;
    r3 = hook_or_fn_0x1458d4(r1);
    r4 = DYMsg(self, @selector(onSelectChatItem));
    r5 = DYMsg(self, @selector(topFriendChat));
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r4 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US_POSIX");
    r5 = DYMsg(r3, @selector(setLocale:), r4);
    r6 = DYMsg(r3, @selector(setDateFormat:), @"MMM · EEE");
    r7 = DYMsg(r3, @selector(stringFromDate:), r2);
    r8 = DYMsg(r7, @selector(uppercaseString));
    r9 = DYMsg(self->_monthWeekdayLabel, @selector(setText:), r8);
    r10 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r11 = DYMsg(r10, @selector(setDateFormat:), @"dd");
    r12 = DYMsg(r10, @selector(stringFromDate:), r2);
    r13 = DYMsg(self->_dayNumberLabel, @selector(setText:), r12);
    r14 = DYMsg(r1, @selector(todayMoodText));
    r15 = DYMsg(self->_moodButton, @selector(setTitle:forState:), r14, 0);
    r16 = hook_or_fn_0x1458fc(@"calendar", v30, r14, 0);
    self->_photoDeck = r16;
    r17 = DYMsg(self->_photoDeck, @selector(count));
    self->_photoIdx = r14;
    r18 = DYMsg(self->_photoDeck, @selector(objectAtIndexedSubscript:), r14);
    r19 = DYMsg(self->_photoThumbView, @selector(setImage:), r18);
    r20 = DYMsg(r1, @selector(piecesTitle));
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x14b38c;
    r22 = DYMsg(r1, @selector(piecesTitle));
    goto label_0x14b394;

label_0x14b38c: ;

label_0x14b394: ;
    r23 = DYMsg(self->_diaryTitleLabel, @selector(setText:), @"拾光日记");
    if (!r21) goto label_0x14b3ac;
    r24 = DYMsg(r1, @selector(daysUntilCountdownTarget));
    r25 = DYMsg(r1, @selector(countdownLabel));
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@还有 %ld 天");
    r27 = DYMsg(self->_diaryCountdownLabel, @selector(setText:), r26);
    r28 = DYMsg(self, @selector(rebuildWeekDots));
    r29 = DYMsg(self, @selector(setNeedsLayout));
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
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(self, @selector(setTopFriendChat:), r2);
    r4 = DYMsg(dailyAvatars, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r4) goto label_0x14b4f8;

label_0x14b4b8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x14b4c8;
    r5 = DYCallSDK(objc_enumerationMutation, dailyAvatars);

label_0x14b4c8: ;
    r6 = DYMsg(v8[0], @selector(isSystemShortcut));
    if ((0 + 1) < r4) goto label_0x14b4bc;
    r7 = DYMsg(dailyAvatars, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r7) goto label_0x14b4b8;
    goto label_0x14b4fc;

label_0x14b4f8: ;
    r8 = hook_or_fn_0x1454f0(chats);
    r9 = DYMsg(r1, @selector(count));
    if (r8 < 1) goto label_0x14b53c;
    goto label_0x14b548;

label_0x14b53c: ;

label_0x14b548: ;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);
    r11 = DYMsg(self->_onlineSummaryLabel, @selector(setText:), r10);
    r12 = DYMsg(self->_overlapAvatarsHost, @selector(subviews));
    r13 = DYMsg(r12, @selector(copy));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r14) goto label_0x14b5d4;

label_0x14b5a4: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x14b5b4;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x14b5b4: ;
    r16 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r14) goto label_0x14b5a8;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r17) goto label_0x14b5a4;
    r18 = DYMsg(r1, @selector(count));
    if (0 >= r18) goto label_0x14b70c;
    r19 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r21 = DYMsg(r20, @selector(setContentMode:), 2);
    r22 = DYMsg(r20, @selector(setClipsToBounds:), 1);
    r23 = DYMsg(r20, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerRadius:), 11);
    r25 = DYMsg(r20, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderWidth:), 1.5);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, &local_0xa0);
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(r20, @selector(layer));
    r30 = DYMsg(r29, @selector(setBorderColor:), r28);
    r31 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r32 = DYMsg(r19, @selector(avatarURL));
    r33 = DYMsg(r19, @selector(placeholderAvatar));
    r34 = DYMsg(r19, @selector(title));
    r35 = DYMsg(r31, @selector(loadURL:placeholder:title:intoImageView:), r32, r33, r34, r20);
    r36 = DYMsg(self->_overlapAvatarsHost, @selector(addSubview:), r20);
    goto label_0x14b5e4;

label_0x14b70c: ;
    r37 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x14b734;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCalendarDiaryHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    if ((d2 + -32) > 80) goto label_0x14b9a4;
    r4 = DYMsg(self->_cardView, @selector(setFrame:), CGRectMake(16, 4, d2, d3));
    r5 = DYMsg(self->_leftCol, @selector(setFrame:), CGRectMake(14, 12, d2, ((d3 + -10) + -24)));
    r6 = DYMsg(self->_monthWeekdayLabel, @selector(setFrame:), CGRectMake(0.0, 2, d2, 15));
    r7 = DYMsg(self->_dayNumberLabel, @selector(setFrame:), CGRectMake(0.0, 20, d2, 48));
    r8 = DYMsg(self->_moodButton, @selector(sizeThatFits:), v2);
    r9 = DYMsg(self->_leftCol, @selector(bounds));
    r10 = DYMsg(self->_moodButton, @selector(setFrame:), CGRectMake(0.0, (48 + -24), d2, 24));
    r11 = DYMsg(self->_dividerLine, @selector(setFrame:), CGRectMake(126, 16, 0.8, 24));
    r12 = DYMsg(self->_dividerLine, @selector(frame));
    r13 = DYCallSDK(CGRectGetMaxX, r12, @selector(layoutSubviews));
    r14 = DYMsg(self->_photoThumbView, @selector(setFrame:), CGRectMake(((d2 + -32) - (126 + 12)), 14, 62, 50));
    r15 = DYMsg(self->_diaryTitleLabel, @selector(setFrame:), CGRectMake(((((d2 + -32) - (126 + 12)) + -14) + -72), 18, 62, 19));
    r16 = DYMsg(self->_diaryCountdownLabel, @selector(setFrame:), CGRectMake(((((d2 + -32) - (126 + 12)) + -14) + -72), 41, 62, 16));
    r17 = DYMsg(self->_weekStack, @selector(setFrame:), CGRectMake(((((d2 + -32) - (126 + 12)) + -14) + -72), 74, 62, 26));
    r18 = DYMsg(self->_overlapAvatarsHost, @selector(subviews));
    r19 = DYMsg(r18, @selector(count));
    if (!r19) goto label_0x14b90c;
    r20 = DYMsg(r18, @selector(count));
    r21 = DYMsg(self->_overlapAvatarsHost, @selector(setFrame:), CGRectMake((((d2 + -32) + -14) - 0.0), 22, 0.0, 22));
    r22 = DYMsg(r18, @selector(count));
    if (0 >= r22) goto label_0x14b964;
    r23 = DYMsg(r18, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake((((d2 + -32) + -14) - 0.0), 0.0, 22, 22));
    goto label_0x14b924;

label_0x14b964: ;
    r25 = DYMsg(self->_overlapAvatarsHost, @selector(frame));
    r26 = DYCallSDK(CGRectGetMinX, r25);
    r27 = DYMsg(self->_onlineSummaryLabel, @selector(setFrame:), CGRectMake(((-30 - d11) + -6), 40, d2, 18));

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


@end
