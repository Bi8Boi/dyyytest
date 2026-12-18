// ============================================================================
//  TKKSCoupleCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCoupleCardView : UIView
//  Layout    : Binary Class @ 0x882988 | Instance Size: 584 bytes
//  Members   : 73 ivars, 73 properties, 191 methods, 2 helper/hook funcs
//  Class Refs: CABasicAnimation, CAGradientLayer, CAKeyframeAnimation, CAShapeLayer, CATransaction, NSArray, NSCalendar, NSDate (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x12dc44..0x12dcac] // GlobalBlock struct @ 0x73e1b0 | Refs: NSDateFormatter, NSLocale
DYVal __global_block_invoke_0x12dc44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    g_data_0x88d270 = r1;
    r2 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US");
    r3 = DYMsg(g_data_0x88d270, @selector(setLocale:), r2);
    return DYMsg(g_data_0x88d270, @selector(setDateFormat:), @"MMM d");
}

// [0x133afc..0x133b6c] // GlobalBlock struct @ 0x73e1f0 | Refs: UIColor
DYVal __global_block_invoke_0x133afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x133b38;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x133b64;

label_0x133b38: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x133b64: ;
    return v0;
}

#pragma mark - @implementation TKKSCoupleCardView

@implementation TKKSCoupleCardView

// [0x12dcac..0x12dda8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoupleCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x12dd9c;
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_visibleOnScreen = 1;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_barNameLabels = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_barPctLabels = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_barTracks = r4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_barFillLayers = r5;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_eqBars = r6;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_moodButtons = r7;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoupleCardView *)(id)DYVal(r1))->_habitDotViews = r8;
    r9 = DYMsg(r1, @selector(setupUI));
    r10 = DYMsg(r1, @selector(reloadFromConfig));

label_0x12dd9c: ;
    return r1;
}

// [0x12dda8..0x12dde0]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stopLiveAnimationsAndTimer));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoupleCardView")), @selector(dealloc));
    return;
}

// [0x12dde0..0x12de74]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r1, v3);
    self->_coupleCard = r3;
    r4 = DYMsg(self->_coupleCard, @selector(setCardMaterialKey:), @"card_couple");
    r5 = DYMsg(self, @selector(addSubview:), self->_coupleCard);
    r6 = DYMsg(self, @selector(setupStyleABond));
    r7 = DYMsg(self, @selector(setupStyleBTimeCapsule));
    r8 = DYMsg(self, @selector(setupStyleCFortune));
    r9 = DYMsg(self, @selector(setupStyleDMoodRadio));
    r10 = DYMsg(self, @selector(setupStyleEHabit));
    DYMsg(self, @selector(setupStyleFClock));
    return;
}

// [0x12de74..0x12e3a4]
- (void)setupStyleABond {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v3, v4, v5;
    double d0 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_bondContainer = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self->_bondContainer, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(self->_coupleCard, @selector(contentView));
    r5 = DYMsg(r4, @selector(addSubview:), self->_bondContainer);
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_leftRingHost = r6;
    r7 = DYMsg(self->_leftRingHost, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), d0);
    r9 = DYMsg(self->_leftRingHost, @selector(setClipsToBounds:), 1);
    r10 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_leftRingGrad = r10;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 2);
    r16 = DYMsg(self->_leftRingGrad, @selector(setColors:), r15);
    r17 = DYMsg(self->_leftRingGrad, @selector(setStartPoint:), r15);
    r18 = DYMsg(self->_leftRingGrad, @selector(setEndPoint:), r15);
    r19 = DYMsg(self->_leftRingHost, @selector(layer));
    r20 = DYMsg(r19, @selector(addSublayer:), self->_leftRingGrad);
    r21 = DYMsg(self->_bondContainer, @selector(addSubview:), self->_leftRingHost);
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_rightRingHost = r22;
    r23 = DYMsg(self->_rightRingHost, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerRadius:), 1);
    r25 = DYMsg(self->_rightRingHost, @selector(setClipsToBounds:), 1);
    r26 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_rightRingGrad = r26;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, 2, v4, v5);
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, 2, v4, v5);
    r30 = DYMsg(r29, @selector(CGColor));
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r32 = DYMsg(self->_rightRingGrad, @selector(setColors:), r31);
    r33 = DYMsg(self->_rightRingGrad, @selector(setStartPoint:), r31);
    r34 = DYMsg(self->_rightRingGrad, @selector(setEndPoint:), r31);
    r35 = DYMsg(self->_rightRingHost, @selector(layer));
    r36 = DYMsg(r35, @selector(addSublayer:), self->_rightRingGrad);
    r37 = DYMsg(self->_bondContainer, @selector(addSubview:), self->_rightRingHost);
    r38 = DYMsg(self, @selector(makeAvatarWithTag:), 0);
    self->_leftAvatar = r38;
    r39 = DYMsg(self, @selector(makeAvatarWithTag:), 1);
    self->_rightAvatar = r39;
    r40 = DYMsg(self->_leftRingHost, @selector(addSubview:), self->_leftAvatar);
    r41 = DYMsg(self->_rightRingHost, @selector(addSubview:), self->_rightAvatar);
    r42 = DYMsg(self, @selector(makeNameLabelWithTag:), 0);
    self->_leftNameLabel = r42;
    r43 = DYMsg(self, @selector(makeNameLabelWithTag:), 1);
    self->_rightNameLabel = r43;
    r44 = DYMsg(self->_bondContainer, @selector(addSubview:), self->_leftNameLabel);
    r45 = DYMsg(self->_bondContainer, @selector(addSubview:), self->_rightNameLabel);
    r46 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_bondTagButton = r46;
    r47 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, 2);
    r48 = DYMsg(self->_bondTagButton, @selector(titleLabel));
    r49 = DYMsg(r48, @selector(setFont:), r47);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r47, 2, v4, v5);
    r51 = DYMsg(self->_bondTagButton, @selector(setTitleColor:forState:), r50, 0);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r50, 0, v4, v5);
    r53 = DYMsg(self->_bondTagButton, @selector(setBackgroundColor:), r52);
    r54 = DYMsg(self->_bondTagButton, @selector(layer));
    r55 = DYMsg(r54, @selector(setCornerRadius:), 10.5);
    r56 = DYMsg(self->_bondTagButton, @selector(setContentEdgeInsets:), r52);
    r57 = DYMsg(self->_bondTagButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleBondTagTap), 64);
    r58 = DYMsg(self->_bondContainer, @selector(addSubview:), self->_bondTagButton);
    r59 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_centerTapArea = r59;
    r60 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r61 = DYMsg(self->_centerTapArea, @selector(setBackgroundColor:), r60);
    r62 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCoupleInfoTap));
    r63 = DYMsg(self->_centerTapArea, @selector(addGestureRecognizer:), r62);
    r64 = DYMsg(self->_bondContainer, @selector(addSubview:), self->_centerTapArea);
    r65 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_daysLabel = r65;
    r66 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_centerTapArea, @selector(handleCoupleInfoTap));
    r67 = DYMsg(self->_daysLabel, @selector(setFont:), r66);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r69 = DYMsg(self->_daysLabel, @selector(setTextColor:), r68);
    r70 = DYMsg(self->_daysLabel, @selector(setTextAlignment:), 1);
    r71 = DYMsg(self->_centerTapArea, @selector(addSubview:), self->_daysLabel);
    r72 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_startDateLabel = r72;
    r73 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_daysLabel, @selector(handleCoupleInfoTap));
    r74 = DYMsg(self->_startDateLabel, @selector(setFont:), r73);
    r75 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r76 = DYMsg(self->_startDateLabel, @selector(setTextColor:), r75);
    r77 = DYMsg(self->_startDateLabel, @selector(setTextAlignment:), 1);
    r78 = DYMsg(self->_centerTapArea, @selector(addSubview:), self->_startDateLabel);
    if (stack_chk_guard != stack_chk_guard) goto label_0x12e3a0;
    return;

label_0x12e3a0: ;
    return;
}

// [0x12e3a4..0x12e97c]
- (void)setupStyleBTimeCapsule {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81;
    DYVal local_0x20, local_0x30, local_0x40, local_0x50;
    DYVal stack_chk_guard, v3, v4, v5;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_timeContainer = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self->_timeContainer, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleToggleTimeMode));
    r5 = DYMsg(self->_timeContainer, @selector(addGestureRecognizer:), r4);
    r6 = DYMsg(self->_coupleCard, @selector(contentView));
    r7 = DYMsg(r6, @selector(addSubview:), self->_timeContainer);
    r8 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_timeEyebrowLabel = r8;
    r9 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), self->_timeContainer, @selector(handleToggleTimeMode));
    r10 = DYMsg(self->_timeEyebrowLabel, @selector(setFont:), r9);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r9, @selector(handleToggleTimeMode), v4, v5);
    r12 = DYMsg(self->_timeEyebrowLabel, @selector(setTextColor:), r11);
    r13 = DYMsg(self->_timeContainer, @selector(addSubview:), self->_timeEyebrowLabel);
    r14 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_timeBigLabel = r14;
    r15 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_timeEyebrowLabel, @selector(handleToggleTimeMode));
    r16 = DYMsg(self->_timeBigLabel, @selector(setFont:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r18 = DYMsg(self->_timeBigLabel, @selector(setTextColor:), r17);
    r19 = DYMsg(self->_timeBigLabel, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r20 = DYMsg(self->_timeBigLabel, @selector(setMinimumScaleFactor:), 1);
    r21 = DYMsg(self->_timeContainer, @selector(addSubview:), self->_timeBigLabel);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_timeSubLabel = r22;
    r23 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_timeBigLabel, @selector(handleToggleTimeMode));
    r24 = DYMsg(self->_timeSubLabel, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r26 = DYMsg(self->_timeSubLabel, @selector(setTextColor:), r25);
    r27 = DYMsg(self->_timeContainer, @selector(addSubview:), self->_timeSubLabel);
    r28 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_timeDivider = r28;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133b6c);
    r30 = DYMsg(self->_timeDivider, @selector(setBackgroundColor:), r29);
    r31 = DYMsg(self->_timeContainer, @selector(addSubview:), self->_timeDivider);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_timeDivider, @selector(handleToggleTimeMode), v4, v5);
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_timeDivider, @selector(handleToggleTimeMode), v4, v5);
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 2);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x40, 2, v4, v5);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x40, 2, v4, v5);
    r40 = DYMsg(r39, @selector(CGColor));
    r41 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 2);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x30, 2, v4, v5);
    r43 = DYMsg(r42, @selector(CGColor));
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x30, 2, v4, v5);
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 2);
    r47 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);

label_0x12e770: ;
    if (0 == 3) goto label_0x12e960;
    r48 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r49 = DYMsg(@[@"今日已过", @"本周进度", @"今年进度"], @selector(objectAtIndexedSubscript:), 0);
    r50 = DYMsg(r48, @selector(setText:), r49);
    r51 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r49, v3);
    r52 = DYMsg(r48, @selector(setFont:), r51);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r54 = DYMsg(r48, @selector(setTextColor:), r53);
    r55 = DYMsg(self->_timeContainer, @selector(addSubview:), r48);
    r56 = DYMsg(self->_barNameLabels, @selector(addObject:), r48);
    r57 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r58 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r48, v3);
    r59 = DYMsg(r57, @selector(setFont:), r58);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r61 = DYMsg(r57, @selector(setTextColor:), r60);
    r62 = DYMsg(r57, @selector(setTextAlignment:), 2);
    r63 = DYMsg(self->_timeContainer, @selector(addSubview:), r57);
    r64 = DYMsg(self->_barPctLabels, @selector(addObject:), r57);
    r65 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r66 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133afc);
    r67 = DYMsg(r65, @selector(setBackgroundColor:), r66);
    r68 = DYMsg(r65, @selector(layer));
    r69 = DYMsg(r68, @selector(setCornerRadius:), 3.5);
    r70 = DYMsg(r65, @selector(setClipsToBounds:), 1);
    r71 = DYMsg(self->_timeContainer, @selector(addSubview:), r65);
    r72 = DYMsg(self->_barTracks, @selector(addObject:), r65);
    r73 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r74 = DYMsg(r47, @selector(objectAtIndexedSubscript:), 0);
    r75 = DYMsg(r73, @selector(setColors:), r74);
    r76 = DYMsg(r73, @selector(setStartPoint:), r74);
    r77 = DYMsg(r73, @selector(setEndPoint:), r74);
    r78 = DYMsg(r73, @selector(setCornerRadius:), 3.5);
    r79 = DYMsg(r65, @selector(layer));
    r80 = DYMsg(r79, @selector(addSublayer:), r73);
    r81 = DYMsg(self->_barFillLayers, @selector(addObject:), r73);
    goto label_0x12e770;
    if (stack_chk_guard != stack_chk_guard) goto label_0x12e978;
    return;

label_0x12e978: ;

label_0x12e960: ;
    return;
}

// [0x12e97c..0x12edcc]
- (void)setupStyleCFortune {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal v4, v5;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_fortuneContainer = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self->_fortuneContainer, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleNextFortune));
    r5 = DYMsg(self->_fortuneContainer, @selector(addGestureRecognizer:), r4);
    r6 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPressFortune:));
    r7 = DYMsg(self->_fortuneContainer, @selector(addGestureRecognizer:), r6);
    r8 = DYMsg(self->_coupleCard, @selector(contentView));
    r9 = DYMsg(r8, @selector(addSubview:), self->_fortuneContainer);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_stubMonthLabel = r10;
    r11 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), self->_fortuneContainer, @selector(handleLongPressFortune:));
    r12 = DYMsg(self->_stubMonthLabel, @selector(setFont:), r11);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r11, @selector(handleLongPressFortune:), v4, v5);
    r14 = DYMsg(self->_stubMonthLabel, @selector(setTextColor:), r13);
    r15 = DYMsg(self->_stubMonthLabel, @selector(setTextAlignment:), 1);
    r16 = DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_stubMonthLabel);
    r17 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_stubDayLabel = r17;
    r18 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_stubMonthLabel, @selector(handleLongPressFortune:));
    r19 = DYMsg(self->_stubDayLabel, @selector(setFont:), r18);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r21 = DYMsg(self->_stubDayLabel, @selector(setTextColor:), r20);
    r22 = DYMsg(self->_stubDayLabel, @selector(setTextAlignment:), 1);
    r23 = DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_stubDayLabel);
    r24 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_stubWeekdayLabel = r24;
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_stubDayLabel, @selector(handleLongPressFortune:));
    r26 = DYMsg(self->_stubWeekdayLabel, @selector(setFont:), r25);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r28 = DYMsg(self->_stubWeekdayLabel, @selector(setTextColor:), r27);
    r29 = DYMsg(self->_stubWeekdayLabel, @selector(setTextAlignment:), 1);
    r30 = DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_stubWeekdayLabel);
    r31 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_stubDashLayer = r31;
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_stubWeekdayLabel, @selector(handleLongPressFortune:));
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(self->_stubDashLayer, @selector(setStrokeColor:), r33);
    r35 = DYMsg(self->_stubDashLayer, @selector(setLineWidth:), r33);
    r36 = DYMsg(self->_stubDashLayer, @selector(setLineDashPattern:), @[@(3.5), @(3.5)]);
    r37 = DYMsg(self->_fortuneContainer, @selector(layer));
    r38 = DYMsg(r37, @selector(addSublayer:), self->_stubDashLayer);
    r39 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_fortuneYiPill = r39;
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_stubDashLayer, @selector(handleLongPressFortune:));
    r41 = DYMsg(self->_fortuneYiPill, @selector(setFont:), r40);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r40, @selector(handleLongPressFortune:), v4, v5);
    r43 = DYMsg(self->_fortuneYiPill, @selector(setTextColor:), r42);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r42, @selector(handleLongPressFortune:), v4, v5);
    r45 = DYMsg(self->_fortuneYiPill, @selector(setBackgroundColor:), r44);
    r46 = DYMsg(self->_fortuneYiPill, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), 9.5);
    r48 = DYMsg(self->_fortuneYiPill, @selector(setClipsToBounds:), 1);
    r49 = DYMsg(self->_fortuneYiPill, @selector(setTextAlignment:), 1);
    r50 = DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_fortuneYiPill);
    r51 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_fortuneHintLabel = r51;
    r52 = DYMsg(self->_fortuneHintLabel, @selector(setText:), @"轻点换签 ↻");
    r53 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"轻点换签 ↻", @selector(handleLongPressFortune:));
    r54 = DYMsg(self->_fortuneHintLabel, @selector(setFont:), r53);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r56 = DYMsg(self->_fortuneHintLabel, @selector(setTextColor:), r55);
    r57 = DYMsg(self->_fortuneHintLabel, @selector(setTextAlignment:), 2);
    r58 = DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_fortuneHintLabel);
    r59 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_fortuneZhLabel = r59;
    r60 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_fortuneHintLabel, @selector(handleLongPressFortune:));
    r61 = DYMsg(self->_fortuneZhLabel, @selector(setFont:), r60);
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r63 = DYMsg(self->_fortuneZhLabel, @selector(setTextColor:), r62);
    r64 = DYMsg(self->_fortuneZhLabel, @selector(setNumberOfLines:), 2);
    r65 = DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_fortuneZhLabel);
    r66 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_fortuneEnLabel = r66;
    r67 = DYMsg(objc_getClass("UIFont"), @selector(italicSystemFontOfSize:), self->_fortuneZhLabel);
    r68 = DYMsg(self->_fortuneEnLabel, @selector(setFont:), r67);
    r69 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r70 = DYMsg(self->_fortuneEnLabel, @selector(setTextColor:), r69);
    r71 = DYMsg(self->_fortuneEnLabel, @selector(setLineBreakMode:), 4);
    DYMsg(self->_fortuneContainer, @selector(addSubview:), self->_fortuneEnLabel);
    return;
}

// [0x12edcc..0x12f15c]
- (void)setupStyleDMoodRadio {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal v3;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_moodContainer = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self->_moodContainer, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(self->_coupleCard, @selector(contentView));
    r5 = DYMsg(r4, @selector(addSubview:), self->_moodContainer);
    r6 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_moodGlowLayer = r6;
    r7 = DYMsg(self->_moodGlowLayer, @selector(setType:), DYVal(kCAGradientLayerRadial));
    r8 = DYMsg(self->_moodGlowLayer, @selector(setStartPoint:), DYVal(kCAGradientLayerRadial));
    r9 = DYMsg(self->_moodGlowLayer, @selector(setEndPoint:), DYVal(kCAGradientLayerRadial));
    r10 = DYMsg(self->_moodContainer, @selector(layer));
    r11 = DYMsg(r10, @selector(addSublayer:), self->_moodGlowLayer);
    r12 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_moodEmojiTile = r12;
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 23);
    r14 = DYMsg(self->_moodEmojiTile, @selector(setFont:), r13);
    r15 = DYMsg(self->_moodEmojiTile, @selector(setTextAlignment:), 1);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133bac);
    r17 = DYMsg(self->_moodEmojiTile, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(self->_moodEmojiTile, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 14);
    r20 = DYMsg(self->_moodEmojiTile, @selector(setClipsToBounds:), 1);
    r21 = DYMsg(self->_moodEmojiTile, @selector(layer));
    r22 = DYMsg(r21, @selector(setBorderWidth:), 14);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133b6c);
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(self->_moodEmojiTile, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderColor:), r24);
    r27 = DYMsg(self->_moodContainer, @selector(addSubview:), self->_moodEmojiTile);
    r28 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_moodTitleLabel = r28;
    r29 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_moodEmojiTile, v3);
    r30 = DYMsg(self->_moodTitleLabel, @selector(setFont:), r29);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r32 = DYMsg(self->_moodTitleLabel, @selector(setTextColor:), r31);
    r33 = DYMsg(self->_moodContainer, @selector(addSubview:), self->_moodTitleLabel);
    r34 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_moodSubLabel = r34;
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_moodTitleLabel, v3);
    r36 = DYMsg(self->_moodSubLabel, @selector(setFont:), r35);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r38 = DYMsg(self->_moodSubLabel, @selector(setTextColor:), r37);
    r39 = DYMsg(self->_moodContainer, @selector(addSubview:), self->_moodSubLabel);
    if (!4) goto label_0x12f058;

label_0x12f018: ;
    r40 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r41 = DYMsg(r40, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerRadius:), 1.5);
    r43 = DYMsg(self->_moodContainer, @selector(addSubview:), r40);
    r44 = DYMsg(self->_eqBars, @selector(addObject:), r40);
    if ((4 - 1)) goto label_0x12f018;

label_0x12f058: ;

label_0x12f078: ;
    if (0 == 5) goto label_0x12f154;
    r45 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r46 = DYMsg(r45, @selector(setTag:), 0);
    r47 = DYMsg(@[@"🎧 听歌", @"☕ 摸鱼", @"✨ 开心", @"🍜 干饭", @"🌙 想睡"], @selector(objectAtIndexedSubscript:), 0);
    r48 = DYMsg(r45, @selector(setTitle:forState:), r47, 0);
    r49 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r47, 0);
    r50 = DYMsg(r45, @selector(titleLabel));
    r51 = DYMsg(r50, @selector(setFont:), r49);
    r52 = DYMsg(r45, @selector(layer));
    r53 = DYMsg(r52, @selector(setCornerRadius:), 11.5);
    r54 = DYMsg(r45, @selector(layer));
    r55 = DYMsg(r54, @selector(setBorderWidth:), 11.5);
    r56 = DYMsg(r45, @selector(addTarget:action:forControlEvents:), self, @selector(handlePickMoodButton:), 64);
    r57 = DYMsg(self->_moodContainer, @selector(addSubview:), r45);
    r58 = DYMsg(self->_moodButtons, @selector(addObject:), r45);
    goto label_0x12f078;

label_0x12f154: ;
    return;
}

// [0x12f15c..0x12f4ec]
- (void)setupStyleEHabit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal v4, v5;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_habitContainer = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self->_habitContainer, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(self->_coupleCard, @selector(contentView));
    r5 = DYMsg(r4, @selector(addSubview:), self->_habitContainer);
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_habitHeaderTapArea = r6;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(self->_habitHeaderTapArea, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTapHabitTitle));
    r10 = DYMsg(self->_habitHeaderTapArea, @selector(addGestureRecognizer:), r9);
    r11 = DYMsg(self->_habitContainer, @selector(addSubview:), self->_habitHeaderTapArea);
    r12 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_habitEmojiTile = r12;
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 18);
    r14 = DYMsg(self->_habitEmojiTile, @selector(setFont:), r13);
    r15 = DYMsg(self->_habitEmojiTile, @selector(setTextAlignment:), 1);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleTapHabitTitle), v4, v5);
    r17 = DYMsg(self->_habitEmojiTile, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(self->_habitEmojiTile, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 11);
    r20 = DYMsg(self->_habitEmojiTile, @selector(setClipsToBounds:), 1);
    r21 = DYMsg(self->_habitHeaderTapArea, @selector(addSubview:), self->_habitEmojiTile);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_habitNameLabel = r22;
    r23 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_habitEmojiTile, @selector(handleTapHabitTitle));
    r24 = DYMsg(self->_habitNameLabel, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r26 = DYMsg(self->_habitNameLabel, @selector(setTextColor:), r25);
    r27 = DYMsg(self->_habitHeaderTapArea, @selector(addSubview:), self->_habitNameLabel);
    r28 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_habitStreakLabel = r28;
    r29 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_habitNameLabel, @selector(handleTapHabitTitle));
    r30 = DYMsg(self->_habitStreakLabel, @selector(setFont:), r29);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r32 = DYMsg(self->_habitStreakLabel, @selector(setTextColor:), r31);
    r33 = DYMsg(self->_habitHeaderTapArea, @selector(addSubview:), self->_habitStreakLabel);
    r34 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_habitCheckButton = r34;
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleTapHabitTitle));
    r36 = DYMsg(self->_habitCheckButton, @selector(titleLabel));
    r37 = DYMsg(r36, @selector(setFont:), r35);
    r38 = DYMsg(self->_habitCheckButton, @selector(layer));
    r39 = DYMsg(r38, @selector(setCornerRadius:), 15);
    r40 = DYMsg(self->_habitCheckButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleToggleHabitCheckIn), 64);
    r41 = DYMsg(self->_habitContainer, @selector(addSubview:), self->_habitCheckButton);
    r42 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_habitStartAxisLabel = r42;
    r43 = DYMsg(self->_habitStartAxisLabel, @selector(setText:), @"14 天前");
    r44 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"14 天前", @selector(handleToggleHabitCheckIn));
    r45 = DYMsg(self->_habitStartAxisLabel, @selector(setFont:), r44);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r47 = DYMsg(self->_habitStartAxisLabel, @selector(setTextColor:), r46);
    r48 = DYMsg(self->_habitContainer, @selector(addSubview:), self->_habitStartAxisLabel);
    r49 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_habitEndAxisLabel = r49;
    r50 = DYMsg(self->_habitEndAxisLabel, @selector(setText:), @"今天");
    r51 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"今天", @selector(handleToggleHabitCheckIn));
    r52 = DYMsg(self->_habitEndAxisLabel, @selector(setFont:), r51);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r54 = DYMsg(self->_habitEndAxisLabel, @selector(setTextColor:), r53);
    r55 = DYMsg(self->_habitEndAxisLabel, @selector(setTextAlignment:), 2);
    r56 = DYMsg(self->_habitContainer, @selector(addSubview:), self->_habitEndAxisLabel);
    if (!14) goto label_0x12f4e4;
    r57 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r58 = DYMsg(r57, @selector(layer));
    r59 = DYMsg(r58, @selector(setCornerRadius:), 5);
    r60 = DYMsg(r57, @selector(layer));
    r61 = DYMsg(r60, @selector(setBorderWidth:), 5);
    r62 = DYMsg(self->_habitContainer, @selector(addSubview:), r57);
    r63 = DYMsg(self->_habitDotViews, @selector(addObject:), r57);
    if ((14 - 1)) goto label_0x12f488;

label_0x12f4e4: ;
    return;

label_0x12f488: ;
    return;
}

// [0x12f4ec..0x12f810]
- (void)setupStyleFClock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal v9;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_clockContainer = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self->_clockContainer, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(self->_coupleCard, @selector(contentView));
    r5 = DYMsg(r4, @selector(addSubview:), self->_clockContainer);
    r6 = DYMsg(self, @selector(makeClockTileWithLabel:split:), &(self->_coupleCard), (self + v9));
    self->_hourTile = r6;
    r7 = DYMsg(self, @selector(makeClockTileWithLabel:split:), (self + self->_hourTile), (self + v9));
    self->_minTile = r7;
    r8 = DYMsg(self->_clockContainer, @selector(addSubview:), self->_hourTile);
    r9 = DYMsg(self->_clockContainer, @selector(addSubview:), self->_minTile);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_colonLabel = r10;
    r11 = DYMsg(self->_colonLabel, @selector(setText:), @":");
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @":", (self + v9));
    r13 = DYMsg(self->_colonLabel, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r15 = DYMsg(self->_colonLabel, @selector(setTextColor:), r14);
    r16 = DYMsg(self->_colonLabel, @selector(setTextAlignment:), 1);
    r17 = DYMsg(self->_clockContainer, @selector(addSubview:), self->_colonLabel);
    r18 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_greetLabel = r18;
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_colonLabel, (self + v9));
    r20 = DYMsg(self->_greetLabel, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r22 = DYMsg(self->_greetLabel, @selector(setTextColor:), r21);
    r23 = DYMsg(self->_clockContainer, @selector(addSubview:), self->_greetLabel);
    r24 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_clockDateLabel = r24;
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_greetLabel, (self + v9));
    r26 = DYMsg(self->_clockDateLabel, @selector(setFont:), r25);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r28 = DYMsg(self->_clockDateLabel, @selector(setTextColor:), r27);
    r29 = DYMsg(self->_clockContainer, @selector(addSubview:), self->_clockDateLabel);
    r30 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_quickNoteButton = r30;
    r31 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, (self + v9));
    r32 = DYMsg(self->_quickNoteButton, @selector(titleLabel));
    r33 = DYMsg(r32, @selector(setFont:), r31);
    r34 = DYMsg(self->_quickNoteButton, @selector(titleLabel));
    r35 = DYMsg(r34, @selector(setLineBreakMode:), 4);
    r36 = DYMsg(self->_quickNoteButton, @selector(setContentHorizontalAlignment:), 1);
    r37 = DYMsg(self->_quickNoteButton, @selector(setContentEdgeInsets:), 1);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r39 = DYMsg(self->_quickNoteButton, @selector(setTitleColor:forState:), r38, 0);
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133bac);
    r41 = DYMsg(self->_quickNoteButton, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(self->_quickNoteButton, @selector(layer));
    r43 = DYMsg(r42, @selector(setCornerRadius:), 11);
    r44 = DYMsg(self->_quickNoteButton, @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderWidth:), 0.8);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133b6c);
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(self->_quickNoteButton, @selector(layer));
    r49 = DYMsg(r48, @selector(setBorderColor:), r47);
    r50 = DYMsg(self->_quickNoteButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleTapQuickNote), 64);
    DYMsg(self->_clockContainer, @selector(addSubview:), self->_quickNoteButton);
    return;
}

// [0x12f810..0x12f9a4]
- (id)makeClockTileWithLabel:(id *)label split:(id *)split {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133bac);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 14);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = DYMsg(r1, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderWidth:), 0.9);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133b6c);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderColor:), r11);
    r14 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r15 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r11, split);
    r16 = DYMsg(r14, @selector(setFont:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r18 = DYMsg(r14, @selector(setTextColor:), r17);
    r19 = DYMsg(r14, @selector(setTextAlignment:), 1);
    r20 = DYMsg(r1, @selector(addSubview:), r14);
    r21 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r14, split);
    r23 = DYMsg(r21, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(r1, @selector(addSubview:), r21);
    if (!label) goto label_0x12f97c;
    *label = r14;

label_0x12f97c: ;
    if (!split) goto label_0x12f990;
    *split = r21;
    return r1;

label_0x12f990: ;
    return (id)DYVal();
}

// [0x12f9a4..0x12faac]
- (id)makeAvatarWithTag:(NSInteger)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3;
    r1 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setContentMode:), 2);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 30);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderWidth:), 2);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderColor:), r9);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r9, v3);
    r13 = DYMsg(r1, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r15 = DYMsg(r1, @selector(setTag:), tag);
    r16 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleAvatarTap:));
    r17 = DYMsg(r1, @selector(addGestureRecognizer:), r16);
    return r1;
}

// [0x12faac..0x12fb4c]
- (id)makeNameLabelWithTag:(NSInteger)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), tag, v3);
    r3 = DYMsg(r1, @selector(setFont:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r5 = DYMsg(r1, @selector(setTextColor:), r4);
    r6 = DYMsg(r1, @selector(setTextAlignment:), 1);
    r7 = DYMsg(r1, @selector(setLineBreakMode:), 4);
    r8 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r9 = DYMsg(r1, @selector(setTag:), tag);
    r10 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleNameTap:));
    r11 = DYMsg(r1, @selector(addGestureRecognizer:), r10);
    return r1;
}

// [0x12fb4c..0x12fbc0]
- (void)handleAvatarTap:(id)handleAvatarTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(onTapCoupleAvatar));
    if (!r1) goto label_0x12fbb4;
    r2 = DYMsg(self, @selector(onTapCoupleAvatar));
    r3 = DYMsg(handleAvatarTap, @selector(view));
    r4 = DYMsg(r3, @selector(tag));
    r5 = (r2[0x10])(r2, (r4 == 0), handleAvatarTap);

label_0x12fbb4: ;
    return;
}

// [0x12fbc0..0x12fc64]
- (void)handleNameTap:(id)handleNameTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(onTapCoupleName));
    if (!r1) goto label_0x12fc28;
    r2 = DYMsg(self, @selector(onTapCoupleName));
    r3 = DYMsg(handleNameTap, @selector(view));
    r4 = DYMsg(r3, @selector(tag));
    r5 = (r2[0x10])(r2, (r4 == 0), handleNameTap);
    goto label_0x12fc54;

label_0x12fc28: ;
    r6 = DYMsg(r2, @selector(onTapCoupleInfo));
    if (!r6) goto label_0x12fc58;
    r7 = DYMsg(r2, @selector(onTapCoupleInfo));
    (r7[0x10])(r7);
    return;

label_0x12fc58: ;
    return;

label_0x12fc54: ;
    return;
}

// [0x12fc64..0x12fce8]
- (void)handleBondTagTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x133c74(self);
    r2 = DYMsg(self, @selector(onRequestEditor));
    if (!r2) goto label_0x12fca8;
    r3 = DYMsg(self, @selector(onRequestEditor));
    (r3[0x10])(r3, 0);
    return;
    goto label_0x12fcd4;

label_0x12fca8: ;
    r4 = DYMsg(r3, @selector(onTapCoupleInfo));
    if (!r4) goto label_0x12fce0;
    r5 = DYMsg(r3, @selector(onTapCoupleInfo));
    (r5[0x10])(r5);
    return;

label_0x12fcd4: ;
    return;

label_0x12fce0: ;
    return;
}

// [0x12fce8..0x12fd34]
- (void)handleCoupleInfoTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapCoupleInfo));
    if (!r1) goto label_0x12fd2c;
    r2 = DYMsg(self, @selector(onTapCoupleInfo));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x12fd2c: ;
    return;
}

// [0x12fd34..0x12fda4]
- (void)handleToggleTimeMode {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v6;
    r1 = hook_or_fn_0x133c74(self);
    self->_timeShowRemainingMode = self->_timeShowRemainingMode;
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self->_timeContainer, 0x500000, &local_0x8, 0, v6);
    return;
}

// [0x12fda4..0x12fe18]
- (void)handleNextFortune {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v6;
    r1 = hook_or_fn_0x133c74(self);
    self->_fortuneIndex = (self->_fortuneIndex + 1);
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self->_fortuneContainer, 0x500000, &local_0x8, 0, v6);
    return;
}

// [0x12fe18..0x12fe7c]
- (void)handleLongPressFortune:(id)handleLongPressFortune {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(handleLongPressFortune, @selector(state));
    if (r1 != 1) goto label_0x12fe74;
    r2 = hook_or_fn_0x133c74(r1, handleLongPressFortune);
    r3 = DYMsg(self, @selector(onRequestEditor));
    if (!r3) goto label_0x12fe74;
    r4 = DYMsg(self, @selector(onRequestEditor));
    r5 = (r4[0x10])(r4, 1, handleLongPressFortune);
    return;

label_0x12fe74: ;
    return;
}

// [0x12fe7c..0x12fecc]
- (void)handlePickMoodButton:(id)handlePickMoodButton {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x133c74(handlePickMoodButton, handlePickMoodButton);
    r2 = DYMsg(handlePickMoodButton, @selector(tag));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setMoodRadioIndex:), r2);
    DYMsg(self, @selector(refreshMoodValues));
    return;
}

// [0x12fecc..0x12ff24]
- (void)handleTapHabitTitle {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x133c74(self);
    r2 = DYMsg(self, @selector(onRequestEditor));
    if (!r2) goto label_0x12ff1c;
    r3 = DYMsg(self, @selector(onRequestEditor));
    r4 = (r3[0x10])(r3, 2);
    return;

label_0x12ff1c: ;
    return;
}

// [0x12ff24..0x130020]
- (void)handleToggleHabitCheckIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x30, local_0x8;
    DYVal v2, v5, v6, v7;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(toggleHabitCheckInToday));
    r3 = DYMsg(DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(notificationOccurred:), v2);
    r5 = DYMsg(self, @selector(refreshHabitValues));
    r6 = DYMsg(self->_habitDotViews, @selector(lastObject));
    if (!r6) goto label_0x130008;
    r7 = DYCallSDK(CGAffineTransformMakeScale, r6);
    r8 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r9 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x130008: ;
    return;
}

// [0x130020..0x130078]
- (void)handleTapQuickNote {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x133c74(self);
    r2 = DYMsg(self, @selector(onRequestEditor));
    if (!r2) goto label_0x130070;
    r3 = DYMsg(self, @selector(onRequestEditor));
    r4 = (r3[0x10])(r3, 3);
    return;

label_0x130070: ;
    return;
}

// [0x130078..0x1300ac]
- (void)didMoveToWindow {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoupleCardView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(syncLiveAnimationsAndTimer));
    return;
}

// [0x1300ac..0x1300e0]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoupleCardView")), @selector(setHidden:), hidden);
    r2 = DYMsg(self, @selector(syncLiveAnimationsAndTimer));
    return;
}

// [0x1300e0..0x1300f0]
- (void)setCardVisibleOnScreen:(BOOL)cardVisibleOnScreen {
    self->_visibleOnScreen = cardVisibleOnScreen;
    DYMsg(self, @selector(syncLiveAnimationsAndTimer));
    return;
}

// [0x1300f0..0x1303ac]
- (void)syncLiveAnimationsAndTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28, local_0x30, local_0x78;
    DYVal stack_chk_guard, v4, v8;
    if (self->_visibleOnScreen != 1) goto label_0x130170;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x130170;
    r2 = DYMsg(self->_coupleCard, @selector(isHidden));
    if ((r2 & 1)) goto label_0x130170;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x130170;
    if (self->_activeStyle != 3) goto label_0x130388;
    r4 = DYMsg(self, @selector(startEqAnimations));
    goto label_0x1301ec;

label_0x130170: ;
    r5 = DYMsg(self->_eqBars, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r5) goto label_0x1301e0;

label_0x13019c: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1301ac;
    r6 = DYCallSDK(objc_enumerationMutation, self->_eqBars);

label_0x1301ac: ;
    r7 = DYMsg(v8[0], @selector(layer));
    r8 = DYMsg(r7, @selector(removeAllAnimations));
    if ((0 + 1) < r5) goto label_0x1301a0;
    r9 = DYMsg(self->_eqBars, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r9) goto label_0x13019c;
    if (!0) goto label_0x1302b8;

label_0x1301ec: ;
    r10 = DYMsg(self->_colonLabel, @selector(layer));
    if (!(self->_activeStyle == 5)) goto label_0x1302d8;
    r11 = DYMsg(r10, @selector(animationForKey:), @"pulse");
    if (!(r11 == 0)) goto label_0x1302e0;
    r12 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r13 = DYMsg(r12, @selector(setFromValue:), @(0.88));
    r14 = DYMsg(r12, @selector(setToValue:), @(0.22));
    r15 = DYMsg(r12, @selector(setDuration:), @(0.22));
    r16 = DYMsg(r12, @selector(setAutoreverses:), 1);
    r17 = DYMsg(r12, @selector(setRepeatCount:), 1);
    r18 = DYMsg(self->_colonLabel, @selector(layer));
    r19 = DYMsg(r18, @selector(addAnimation:forKey:), r12, @"pulse");
    goto label_0x1302dc;

label_0x1302b8: ;
    r20 = DYMsg(self[(r11 == 0)[0xf7c]], @selector(layer));
    r21 = DYMsg(r20, @selector(removeAllAnimations));
    goto label_0x130358;
    r22 = DYMsg(r20, @selector(removeAllAnimations));

label_0x1302e0: ;
    if (self->_activeStyle != 5) goto label_0x130358;
    if (self->_liveTimer) goto label_0x130378;
    *&local_0x28 = /* weak */ self;
    r23 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    self->_liveTimer = r23;
    goto label_0x130378;

label_0x130358: ;
    if (!self->_liveTimer) goto label_0x130378;
    r24 = DYMsg(self->_liveTimer, @selector(invalidate));
    self->_liveTimer = 0;
    if (stack_chk_guard != 0x87d000) goto label_0x130390;
    return;

label_0x130388: ;
    goto label_0x130174;

label_0x130390: ;
    goto label_0x1303a8;
    r25 = __Unwind_Resume(&local_0x28);

label_0x130174: ;
label_0x1301a0: ;
label_0x1301e0: ;
label_0x1302d8: ;
label_0x1302dc: ;
label_0x130378: ;
label_0x1303a8: ;
    return;
}

// [0x1303ac..0x130474]
- (void)stopLiveAnimationsAndTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!self->_liveTimer) goto label_0x1303dc;
    r1 = DYMsg(self->_liveTimer, @selector(invalidate));
    self->_liveTimer = 0;
    r2 = DYMsg(self->_eqBars, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x130438;

label_0x1303fc: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x13040c;
    r3 = DYCallSDK(objc_enumerationMutation, self->_eqBars);
    r4 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r5 = DYMsg(r4, @selector(removeAllAnimations));
    if ((0 + 1) < r2) goto label_0x130400;
    r6 = DYMsg(self->_eqBars, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x1303fc;
    r7 = DYMsg(self->_colonLabel, @selector(layer));
    r8 = DYMsg(r7, @selector(removeAllAnimations));
    if (stack_chk_guard != 0) goto label_0x130470;
    return;

label_0x130470: ;

label_0x1303dc: ;
label_0x130400: ;
label_0x13040c: ;
label_0x130438: ;
    return;
}

// [0x130474..0x13059c]
- (void)startEqAnimations {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;

label_0x1304b8: ;
    r1 = DYMsg(self->_eqBars, @selector(count));
    if (0 >= r1) goto label_0x130594;
    r2 = DYMsg(self->_eqBars, @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(animationForKey:), @"eq");
    if (r4) goto label_0x130588;
    r5 = DYMsg(objc_getClass("CAKeyframeAnimation"), @selector(animationWithKeyPath:), @"transform.scale.y");
    r6 = DYMsg(r5, @selector(setValues:), @[@(0.35), @(1.0), @(0.52), @(0.88), @(0.35)]);
    r7 = DYMsg(@[@(0.72), @(0.58), @(0.84), @(0.64)], @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(doubleValue));
    r9 = DYMsg(r5, @selector(setDuration:), 0);
    r10 = DYMsg(r5, @selector(setRepeatCount:), 0);
    r11 = DYCallSDK(CACurrentMediaTime, r10, 0);
    r12 = DYMsg(r5, @selector(setBeginTime:), 0);
    r13 = DYMsg(r2, @selector(layer));
    r14 = DYMsg(r13, @selector(addAnimation:forKey:), r5, @"eq");
    goto label_0x1304b8;

label_0x130594: ;
    return;

label_0x130588: ;
    return;
}

// [0x13059c..0x13060c]
- (double)preferredHeight {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(cardInstanceId));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1305d4;
    goto label_0x130600;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(showCoupleCard));

label_0x130600: ;
    return d0;

label_0x1305d4: ;
    return (double)DYVal();
}

// [0x13060c..0x1307ec]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(cardInstanceId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x13067c;
    r4 = DYMsg(self, @selector(instanceConfig));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x130684;
    r6 = DYMsg(self, @selector(instanceConfig));
    goto label_0x130688;

label_0x13067c: ;
    goto label_0x13068c;

label_0x130684: ;
    r7 = DYMsg(self, @selector(cardInstanceId));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1306b0;
    goto label_0x1306bc;

label_0x1306b0: ;
    r9 = DYMsg(r1, @selector(showCoupleCard));

label_0x1306bc: ;
    r10 = DYMsg(self->_coupleCard, @selector(setHidden:), v2);
    r11 = DYMsg(0, @selector(objectForKeyedSubscript:), @"style");
    if (!r11) goto label_0x130714;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"style");
    r13 = DYMsg(r12, @selector(integerValue));
    self->_activeStyle = r13;
    goto label_0x130720;

label_0x130714: ;
    r14 = DYMsg(r1, @selector(boardCardStyle));
    self->_activeStyle = r14;
    r15 = DYMsg(self->_bondContainer, @selector(setHidden:), ((*&(self->_activeStyle)) != 0));
    r16 = DYMsg(self->_timeContainer, @selector(setHidden:), ((*&(self->_activeStyle)) != 1));
    r17 = DYMsg(self->_fortuneContainer, @selector(setHidden:), ((*&(self->_activeStyle)) != 2));
    r18 = DYMsg(self->_moodContainer, @selector(setHidden:), ((*&(self->_activeStyle)) != 3));
    r19 = DYMsg(self->_habitContainer, @selector(setHidden:), ((*&(self->_activeStyle)) != 4));
    r20 = DYMsg(self->_clockContainer, @selector(setHidden:), ((*&(self->_activeStyle)) != 5));
    r21 = DYMsg(self, @selector(refreshBondValues));
    r22 = DYMsg(self, @selector(refreshTimeCapsuleValues));
    r23 = DYMsg(self, @selector(refreshFortuneValues));
    r24 = DYMsg(self, @selector(refreshMoodValues));
    r25 = DYMsg(self, @selector(refreshHabitValues));
    r26 = DYMsg(self, @selector(refreshClockValues));
    r27 = DYMsg(self, @selector(syncLiveAnimationsAndTimer));
    r28 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x130688: ;
label_0x13068c: ;
label_0x130720: ;
    return;
}

// [0x1307ec..0x130dec]
- (void)refreshBondValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal v3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(cardInstanceId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x13085c;
    r4 = DYMsg(self, @selector(instanceConfig));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x130864;
    r6 = DYMsg(self, @selector(instanceConfig));
    goto label_0x130868;

label_0x13085c: ;
    goto label_0x13086c;

label_0x130864: ;
    r7 = DYMsg(0, @selector(objectForKeyedSubscript:), @"leftName");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"leftName");
    if (!(r9 & 1)) goto label_0x1308cc;
    r10 = DYMsg(0, @selector(objectForKeyedSubscript:), @"leftName");
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x1308cc;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"leftName");
    goto label_0x1308e8;

label_0x1308cc: ;
    r13 = DYMsg(r1, @selector(coupleLeftName));

label_0x1308e8: ;
    r14 = DYMsg(self->_leftNameLabel, @selector(setText:), r13);
    if (1) goto label_0x130a7c;
    if (0) goto label_0x130a84;

label_0x130900: ;
    if (!(r9 & 1)) goto label_0x130908;
    r15 = DYMsg(0, @selector(objectForKeyedSubscript:), @"rightName");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"rightName");
    if (!(r17 & 1)) goto label_0x130964;
    r18 = DYMsg(0, @selector(objectForKeyedSubscript:), @"rightName");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x130964;
    r20 = DYMsg(0, @selector(objectForKeyedSubscript:), @"rightName");
    goto label_0x130980;

label_0x130964: ;
    r21 = DYMsg(r1, @selector(coupleRightName));

label_0x130980: ;
    r22 = DYMsg(self->_rightNameLabel, @selector(setText:), r21);
    if (1) goto label_0x130a90;
    if (0) goto label_0x130a98;

label_0x130998: ;
    if (!(r17 & 1)) goto label_0x1309a0;
    r23 = DYMsg(0, @selector(objectForKeyedSubscript:), @"bondLabel");
    r24 = DYMsg(objc_getClass("NSString"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, @"bondLabel");
    if (!(r25 & 1)) goto label_0x1309f8;
    r26 = DYMsg(0, @selector(objectForKeyedSubscript:), @"bondLabel");
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x1309f8;
    r28 = DYMsg(0, @selector(objectForKeyedSubscript:), @"bondLabel");
    goto label_0x130a10;

label_0x1309f8: ;
    r29 = DYMsg(r1, @selector(coupleBondLabel));
    if (!(r25 & 1)) goto label_0x130a14;
    r30 = DYMsg(self->_bondTagButton, @selector(setTitle:forState:), r29, 0);
    r31 = DYMsg(self, @selector(cardInstanceId));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x130aa4;
    r33 = DYMsg(self, @selector(cardInstanceId));
    r34 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_couple_left");
    goto label_0x130aac;
    if (!r34) goto label_0x130900;
    if ((objc_getClass("NSString") & 1)) goto label_0x130904;
    goto label_0x130908;
    if (!r34) goto label_0x130998;
    if ((objc_getClass("NSString") & 1)) goto label_0x13099c;
    goto label_0x1309a0;

label_0x130aa4: ;

label_0x130aac: ;
    r35 = DYMsg(self, @selector(cardInstanceId));
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x130b04;
    r37 = DYMsg(self, @selector(cardInstanceId));
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_couple_right");
    goto label_0x130b0c;

label_0x130b04: ;
    r39 = DYMsg(r1, @selector(namedImageForKey:), @"couple_left");
    if (!r39) goto label_0x130b34;
    goto label_0x130b74;

label_0x130b34: ;
    r40 = DYMsg(self, @selector(cardInstanceId));
    r41 = DYMsg(r40, @selector(length));
    if (!r41) goto label_0x130b54;
    goto label_0x130b70;

label_0x130b54: ;
    r42 = DYMsg(r1, @selector(namedImageForKey:), @"couple_left");
    r43 = DYMsg(r1, @selector(namedImageForKey:), @"couple_right");
    if (!r43) goto label_0x130ba0;
    goto label_0x130be0;

label_0x130ba0: ;
    r44 = DYMsg(self, @selector(cardInstanceId));
    r45 = DYMsg(r44, @selector(length));
    if (!r45) goto label_0x130bc0;
    goto label_0x130bdc;

label_0x130bc0: ;
    r46 = DYMsg(r1, @selector(namedImageForKey:), @"couple_right");
    if (r42) goto label_0x130c10;
    r47 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(pastelArtworkForIndex:size:), 1, v3);

label_0x130c10: ;
    r48 = DYMsg(self->_leftAvatar, @selector(setImage:), r47);
    if (r42) goto label_0x130c28;

label_0x130c28: ;
    if (r46) goto label_0x130c54;
    r49 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(pastelArtworkForIndex:size:), 4, v3);

label_0x130c54: ;
    r50 = DYMsg(self->_rightAvatar, @selector(setImage:), r49);
    if (r46) goto label_0x130c70;
    r51 = DYMsg(0, @selector(objectForKeyedSubscript:), @"startDate");
    r52 = DYMsg(objc_getClass("NSString"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r51, r52, @"startDate");
    if (!(r53 & 1)) goto label_0x130cc8;
    r54 = DYMsg(0, @selector(objectForKeyedSubscript:), @"startDate");
    r55 = DYMsg(r54, @selector(length));
    if (!r55) goto label_0x130cc8;
    r56 = DYMsg(0, @selector(objectForKeyedSubscript:), @"startDate");
    goto label_0x130ce0;

label_0x130cc8: ;
    r57 = DYMsg(r1, @selector(coupleStartDate));
    if (!(r53 & 1)) goto label_0x130ce4;
    r58 = DYMsg(r1, @selector(daysSinceCoupleStart));
    if (!0) goto label_0x130d64;
    r59 = DYMsg(r57, @selector(length));
    if (!r59) goto label_0x130d64;
    r60 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r61 = DYMsg(r60, @selector(setDateFormat:), @"yyyy-MM-dd");
    r62 = DYMsg(r60, @selector(dateFromString:), r57);
    if (!r62) goto label_0x130d5c;
    r63 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r64 = DYMsg(r63, @selector(timeIntervalSinceDate:), r62);

label_0x130d64: ;
    r65 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 天");
    r66 = DYMsg(self->_daysLabel, @selector(setText:), r65);
    r67 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"始于 %@");
    r68 = DYMsg(self->_startDateLabel, @selector(setText:), r67);
    return;

label_0x130868: ;
label_0x13086c: ;
label_0x130904: ;
label_0x130908: ;
label_0x13099c: ;
label_0x1309a0: ;
label_0x130a10: ;
label_0x130a14: ;
label_0x130a7c: ;
label_0x130a84: ;
label_0x130a90: ;
label_0x130a98: ;
label_0x130b0c: ;
label_0x130b70: ;
label_0x130b74: ;
label_0x130bdc: ;
label_0x130be0: ;
label_0x130c70: ;
label_0x130ce0: ;
label_0x130ce4: ;
label_0x130d5c: ;
    return;
}

// [0x130dec..0x131128]
- (void)refreshTimeCapsuleValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v0, v2;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r3 = DYMsg(r2, @selector(components:fromDate:), 612, r1);
    r4 = DYMsg(r3, @selector(hour));
    r5 = DYMsg(r3, @selector(minute));
    r6 = DYMsg(r3, @selector(weekday));
    if (r6 == 1) goto label_0x130e98;
    r7 = DYMsg(r3, @selector(weekday));

label_0x130e98: ;
    r8 = DYMsg(r2, @selector(ordinalityOfUnit:inUnit:forDate:), 16, 4, r1);
    r9 = DYMsg(r2, @selector(rangeOfUnit:inUnit:forDate:), 16, 4, r1);
    self->_dayProgressVal = d9;
    self->_weekProgressVal = ((d9 + d0) / 7);
    self->_yearProgressVal = d10;
    if (self->_timeShowRemainingMode != 1) goto label_0x130f9c;
    r10 = DYMsg(self->_timeEyebrowLabel, @selector(setText:), @"REMAINING");
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 天");
    r12 = DYMsg(self->_timeBigLabel, @selector(setText:), r11);
    r13 = DYMsg(r3, @selector(year));
    goto label_0x131014;
    r14 = DYMsg(r3, @selector(year));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld YEAR");
    r16 = DYMsg(self->_timeEyebrowLabel, @selector(setText:), r15);
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.1.0f%%");
    r18 = DYMsg(self->_timeBigLabel, @selector(setText:), r17);

label_0x131014: ;
    r19 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r20 = DYMsg(self->_timeSubLabel, @selector(setText:), r19);
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r22 = DYMsg(self->_barPctLabels, @selector(objectAtIndexedSubscript:), 0);
    r23 = DYMsg(r22, @selector(setText:), r21);
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r25 = DYMsg(self->_barPctLabels, @selector(objectAtIndexedSubscript:), 1);
    r26 = DYMsg(r25, @selector(setText:), r24);
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.1.0f%%");
    r28 = DYMsg(self->_barPctLabels, @selector(objectAtIndexedSubscript:), 2);
    r29 = DYMsg(r28, @selector(setText:), r27);
    r30 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x130f9c: ;
    return;
}

// [0x131128..0x1313d4]
- (void)refreshFortuneValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r3 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US_POSIX");
    r4 = DYMsg(r2, @selector(setLocale:), r3);
    r5 = DYMsg(r2, @selector(setDateFormat:), @"MMM");
    r6 = DYMsg(r2, @selector(stringFromDate:), r1);
    r7 = DYMsg(r6, @selector(uppercaseString));
    r8 = DYMsg(self->_stubMonthLabel, @selector(setText:), r7);
    r9 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r10 = DYMsg(r9, @selector(setDateFormat:), @"dd");
    r11 = DYMsg(r9, @selector(stringFromDate:), r1);
    r12 = DYMsg(self->_stubDayLabel, @selector(setText:), r11);
    r13 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r14 = DYMsg(r13, @selector(component:fromDate:), 512, r1);
    r15 = DYMsg(@[@"星期日", @"星期一", @"星期二", @"星期三", @"星期四", @"星期五", @"星期六"], @selector(objectAtIndexedSubscript:), (((((r14 > 1) ? r14 : (0 + 1)) < 7) ? ((r14 > 1) ? r14 : (0 + 1)) : 7) - 1));
    r16 = DYMsg(self->_stubWeekdayLabel, @selector(setText:), r15);
    r17 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r18 = DYMsg(r17, @selector(dailyCustomQuote));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x1312e8;
    r20 = DYMsg(self->_fortuneYiPill, @selector(setText:), @"  ✦ 我的日签  ");
    r21 = DYMsg(self->_fortuneZhLabel, @selector(setText:), r18);
    r22 = DYMsg(self->_fortuneEnLabel, @selector(setText:), @"长按修改或清空恢复每日签文");
    r23 = DYMsg(self, @selector(setNeedsLayout));
    goto label_0x1313bc;

label_0x1312e8: ;
    r24 = DYMsg(@[@[@"✦ 今日宜：放空听歌", @"风会吹散多余的情绪，留下的都是温柔。", @"Let the breeze carry away the noise."], @[@"✦ 今日宜：早点休息", @"慢慢来也没关系，你在走自己的时区。", @"You are right on time in your own timezone."], @[@"✦ 今日宜：喝杯热饮", @"把平凡的日子，过成闪闪发光的小收藏。", @"Collect small glowing moments every day."], @[@"✦ 今日宜：见想见的人", @"山海自有归期，风雨自有相逢。", @"Every path leads to a gentle reunion."], @[@"✦ 今日宜：去散散步", @"抬头看看云，今天也值得被温柔对待。", @"Look up at the clouds, today is kind."], @[@"✦ 今日宜：开心摸鱼", @"偶尔停下来充电，才能走更远的路。", @"Rest is part of the rhythm."], @[@"✦ 今日宜：拍张照片", @"生活是由无数个微小的美好拼成的画。", @"Life is a collage of tiny bright things."], @[@"✦ 今日宜：奖励自己", @"允许一切发生，也祝你今日顺遂自在。", @"May today unfold with quiet ease."]], @selector(count));
    r25 = DYMsg(@[@[@"✦ 今日宜：放空听歌", @"风会吹散多余的情绪，留下的都是温柔。", @"Let the breeze carry away the noise."], @[@"✦ 今日宜：早点休息", @"慢慢来也没关系，你在走自己的时区。", @"You are right on time in your own timezone."], @[@"✦ 今日宜：喝杯热饮", @"把平凡的日子，过成闪闪发光的小收藏。", @"Collect small glowing moments every day."], @[@"✦ 今日宜：见想见的人", @"山海自有归期，风雨自有相逢。", @"Every path leads to a gentle reunion."], @[@"✦ 今日宜：去散散步", @"抬头看看云，今天也值得被温柔对待。", @"Look up at the clouds, today is kind."], @[@"✦ 今日宜：开心摸鱼", @"偶尔停下来充电，才能走更远的路。", @"Rest is part of the rhythm."], @[@"✦ 今日宜：拍张照片", @"生活是由无数个微小的美好拼成的画。", @"Life is a collage of tiny bright things."], @[@"✦ 今日宜：奖励自己", @"允许一切发生，也祝你今日顺遂自在。", @"May today unfold with quiet ease."]], @selector(objectAtIndexedSubscript:), v2);
    r26 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 0);
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"  %@  ");
    r28 = DYMsg(self->_fortuneYiPill, @selector(setText:), r27);
    r29 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 1);
    r30 = DYMsg(self->_fortuneZhLabel, @selector(setText:), r29);
    r31 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 2);
    r32 = DYMsg(self->_fortuneEnLabel, @selector(setText:), r31);
    r33 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x1313bc: ;
    return;
}

// [0x1313d4..0x1319f4]
- (void)refreshMoodValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x108, local_0x128, local_0x148, local_0x168, local_0x188, local_0x1a8, local_0x1c8, local_0x30, local_0x78, local_0xf8;
    DYVal stack_chk_guard, v2, v29, v3, v4, v5, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(moodRadioIndex));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xd8), 4);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xb8), (v29 - 0xd8), 4, v5);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf8), &local_0x1c8, 4);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xf8), &local_0x1c8, 4, v5);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a8, &local_0x188, 4);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x1a8, &local_0x188, 4, v5);
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x168, &local_0x148, 4);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x168, &local_0x148, 4, v5);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x128, &local_0x108, 4);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 5);
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), ((r2 < 4) ? DYVal(r2 ) : DYVal(4)));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"c");
    r16 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"e");
    r17 = DYMsg(self->_moodEmojiTile, @selector(setText:), r16);
    r18 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"t");
    r19 = DYMsg(self->_moodTitleLabel, @selector(setText:), r18);
    r20 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"s");
    r21 = DYMsg(self->_moodSubLabel, @selector(setText:), r20);
    r22 = DYMsg(r15, @selector(colorWithAlphaComponent:), r20);
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(r15, @selector(colorWithAlphaComponent:), r20);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf8, 2);
    r27 = DYMsg(self->_moodGlowLayer, @selector(setColors:), r26);
    r28 = DYMsg(self->_eqBars, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r28) goto label_0x13188c;

label_0x131844: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x131854;
    r29 = DYCallSDK(objc_enumerationMutation, self->_eqBars);

label_0x131854: ;
    r30 = DYMsg(r15, @selector(colorWithAlphaComponent:), v2);
    r31 = DYMsg(v8[0], @selector(setBackgroundColor:), r30);
    if ((0 + 1) < r28) goto label_0x131848;
    r32 = DYMsg(self->_eqBars, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r32) goto label_0x131844;

label_0x1318bc: ;
    r33 = DYMsg(self->_moodButtons, @selector(count));
    if (0 >= r33) goto label_0x1319d0;
    r34 = DYMsg(self->_moodButtons, @selector(objectAtIndexedSubscript:), 0);
    if (r2 != 0) goto label_0x131944;
    r35 = DYMsg(r15, @selector(colorWithAlphaComponent:), 0);
    r36 = DYMsg(r34, @selector(setBackgroundColor:), r35);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r38 = DYMsg(r34, @selector(setTitleColor:forState:), r37, 0);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r37, 0);
    goto label_0x13199c;

label_0x131944: ;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133bac);
    r41 = DYMsg(r34, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r43 = DYMsg(r34, @selector(setTitleColor:forState:), r42, 0);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133b6c);
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(r34, @selector(layer));
    r47 = DYMsg(r46, @selector(setBorderColor:), r45);
    goto label_0x1318bc;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1319f0;
    return;

label_0x1319f0: ;

label_0x131848: ;
label_0x13188c: ;
label_0x13199c: ;
label_0x1319d0: ;
    return;
}

// [0x1319f4..0x131ddc]
- (void)refreshHabitValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal v0, v2, v3, v4, v5;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(habitEmoji));
    r3 = DYMsg(self->_habitEmojiTile, @selector(setText:), r2);
    r4 = DYMsg(r1, @selector(habitTitle));
    r5 = DYMsg(self->_habitNameLabel, @selector(setText:), r4);
    r6 = DYMsg(r1, @selector(isHabitCheckedInToday));
    r7 = DYMsg(r1, @selector(habitCurrentStreak));
    if (!r6) goto label_0x131b70;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已连续打卡 %ld 天 · 今日达成 🎉");
    r9 = DYMsg(self->_habitStreakLabel, @selector(setText:), r8);
    r10 = DYMsg(self->_habitCheckButton, @selector(setTitle:forState:), @"✓ 已打卡", 0);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r12 = DYMsg(self->_habitCheckButton, @selector(setTitleColor:forState:), r11, 0);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133bac);
    r14 = DYMsg(self->_habitCheckButton, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(self->_habitCheckButton, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderWidth:), 0.9);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x133b6c);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(self->_habitCheckButton, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderColor:), r18);
    goto label_0x131c40;

label_0x131b70: ;
    if (r17 < 1) goto label_0x131ba0;
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已连续打卡 %ld 天 · 点右侧点亮");
    goto label_0x131ba8;

label_0x131ba0: ;

label_0x131ba8: ;
    r22 = DYMsg(self->_habitStreakLabel, @selector(setText:), @"点右侧按钮开启连续打卡");
    if (r17 < 1) goto label_0x131bc4;

label_0x131bc4: ;
    r23 = DYMsg(self->_habitCheckButton, @selector(setTitle:forState:), @"今日打卡", 0);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r25 = DYMsg(self->_habitCheckButton, @selector(setTitleColor:forState:), r24, 0);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r24, 0, v4, v5);
    r27 = DYMsg(self->_habitCheckButton, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(self->_habitCheckButton, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderWidth:), 0.0);
    r30 = DYMsg(r1, @selector(habitLast14DaysStates));
    r31 = DYMsg(self->_habitDotViews, @selector(count));
    if (0 >= r31) goto label_0x131dcc;
    r32 = DYMsg(r30, @selector(count));
    if (0 >= r32) goto label_0x131dcc;
    r33 = DYMsg(self->_habitDotViews, @selector(objectAtIndexedSubscript:), 0);
    r34 = DYMsg(r30, @selector(objectAtIndexedSubscript:), 0);
    r35 = DYMsg(r34, @selector(boolValue));
    if (!r35) goto label_0x131d24;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, 0, v4, v5);
    r37 = DYMsg(r33, @selector(setBackgroundColor:), r36);
    goto label_0x131d68;

label_0x131d24: ;
    r38 = DYMsg(v0, @selector(colorWithDynamicProvider:), __global_block_0x133afc);
    r39 = DYMsg(r33, @selector(setBackgroundColor:), r38);
    if (0 != 13) goto label_0x131d60;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r38, v3, v4, v5);
    goto label_0x131d74;

label_0x131d60: ;

label_0x131d68: ;
    r41 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r42 = DYMsg(r41, @selector(CGColor));
    r43 = DYMsg(r33, @selector(layer));
    r44 = DYMsg(r43, @selector(setBorderColor:), r42);
    r45 = DYMsg(r33, @selector(layer));
    r46 = DYMsg(r45, @selector(setBorderWidth:), d0);
    goto label_0x131cb0;
    return;

label_0x131c40: ;
label_0x131cb0: ;
label_0x131d74: ;
label_0x131dcc: ;
    return;
}

// [0x131ddc..0x132014]
- (void)refreshClockValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r3 = DYMsg(r2, @selector(components:fromDate:), 632, r1);
    r4 = DYMsg(r3, @selector(hour));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r6 = DYMsg(self->_hourLabel, @selector(setText:), r5);
    r7 = DYMsg(r3, @selector(minute));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r9 = DYMsg(self->_minLabel, @selector(setText:), r8);
    r10 = DYMsg(r3, @selector(hour));
    if (r10 >= 6) goto label_0x131ec8;
    goto label_0x131f14;
    r11 = DYMsg(r3, @selector(hour));
    if (r11 >= 11) goto label_0x131ee0;
    goto label_0x131f14;
    r12 = DYMsg(r3, @selector(hour));
    if (r12 >= 14) goto label_0x131ef8;
    goto label_0x131f14;
    r13 = DYMsg(r3, @selector(hour));

label_0x131f14: ;
    r14 = DYMsg(self->_greetLabel, @selector(setText:), v2);
    r15 = DYMsg(r3, @selector(weekday));
    r16 = DYMsg(@[@"星期日", @"星期一", @"星期二", @"星期三", @"星期四", @"星期五", @"星期六"], @selector(objectAtIndexedSubscript:), (((((r15 > 1) ? r15 : (0 + 1)) < 7) ? ((r15 > 1) ? r15 : (0 + 1)) : 7) - 1));
    r17 = DYMsg(r3, @selector(month));
    r18 = DYMsg(r3, @selector(day));
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 月 %ld 日 · %@");
    r20 = DYMsg(self->_clockDateLabel, @selector(setText:), r19);
    r21 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r22 = DYMsg(r21, @selector(quickNoteText));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"📌 %@");
    r24 = DYMsg(self->_quickNoteButton, @selector(setTitle:forState:), r23, 0);
    return;

label_0x131ec8: ;
label_0x131ee0: ;
label_0x131ef8: ;
    return;
}

// [0x132014..0x132100]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoupleCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x1320f8;
    r3 = DYMsg(self->_coupleCard, @selector(isHidden));
    if ((r3 & 1)) goto label_0x1320f8;
    r4 = DYMsg(self->_coupleCard, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r5 = DYMsg(self->_coupleCard, @selector(bounds));
    r6 = DYMsg(self->_bondContainer, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r7 = DYMsg(self->_timeContainer, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r8 = DYMsg(self->_fortuneContainer, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r9 = DYMsg(self->_moodContainer, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r10 = DYMsg(self->_habitContainer, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r11 = DYMsg(self->_clockContainer, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 126));
    r12 = DYMsg(self, @selector(layoutStyleAInSize:), v2);
    r13 = DYMsg(self, @selector(layoutStyleBInSize:), v2);
    r14 = DYMsg(self, @selector(layoutStyleCInSize:), v2);
    r15 = DYMsg(self, @selector(layoutStyleDInSize:), v2);
    r16 = DYMsg(self, @selector(layoutStyleEInSize:), v2);
    r17 = DYMsg(self, @selector(layoutStyleFInSize:), v2);

label_0x1320f8: ;
    return;
}

// [0x132100..0x13226c]
- (void)layoutStyleAInSize:(CGSize)layoutStyleAInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self->_leftRingHost, @selector(setFrame:), CGRectMake(24, 18, d2, d3));
    r2 = DYMsg(self->_leftRingHost, @selector(bounds));
    r3 = DYMsg(self->_leftRingGrad, @selector(setFrame:), CGRectMake(24, 18, d2, d3));
    r4 = DYMsg(self->_leftRingHost, @selector(bounds));
    r5 = DYCallSDK(CGRectInset, r4, v30, layoutStyleAInSize);
    r6 = DYMsg(self->_leftAvatar, @selector(setFrame:), CGRectMake(24, 18, d2, d3));
    r7 = DYMsg(self->_rightRingHost, @selector(setFrame:), CGRectMake(((d8 + -24) + -66), 18, d2, d3));
    r8 = DYMsg(self->_rightRingHost, @selector(bounds));
    r9 = DYMsg(self->_rightRingGrad, @selector(setFrame:), CGRectMake(((d8 + -24) + -66), 18, d2, d3));
    r10 = DYMsg(self->_rightRingHost, @selector(bounds));
    r11 = DYCallSDK(CGRectInset, r10, v30, layoutStyleAInSize);
    r12 = DYMsg(self->_rightAvatar, @selector(setFrame:), CGRectMake(((d8 + -24) + -66), 18, d2, d3));
    r13 = DYMsg(self->_leftNameLabel, @selector(setFrame:), CGRectMake(10, 18, d2, 18));
    r14 = DYMsg(self->_rightNameLabel, @selector(setFrame:), CGRectMake((d8 + -104), 18, d2, 18));
    r15 = DYMsg(self->_bondTagButton, @selector(sizeThatFits:), layoutStyleAInSize);
    r16 = DYMsg(self->_bondTagButton, @selector(setFrame:), CGRectMake((d8 - d2), 21, d2, 21));
    r17 = DYMsg(self->_centerTapArea, @selector(setFrame:), CGRectMake((d8 - d2), 46, d2, 64));
    r18 = DYMsg(self->_daysLabel, @selector(setFrame:), CGRectMake(0.0, 4, d2, 26));
    DYMsg(self->_startDateLabel, @selector(setFrame:), CGRectMake(0.0, 34, d2, 18));
    return;
}

// [0x13226c..0x1324bc]
- (void)layoutStyleBInSize:(CGSize)layoutStyleBInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self->_timeEyebrowLabel, @selector(setFrame:), CGRectMake(18, 26, 94, 14));
    r2 = DYMsg(self->_timeBigLabel, @selector(setFrame:), CGRectMake(18, 43, 94, 34));
    r3 = DYMsg(self->_timeSubLabel, @selector(setFrame:), CGRectMake(18, 81, 94, 16));
    r4 = DYMsg(self->_timeDivider, @selector(setFrame:), CGRectMake(126, 18, 0.8, (d8 + -36)));
    r5 = DYMsg(self->_timeDivider, @selector(frame));
    r6 = DYCallSDK(CGRectGetMaxX, r5, v30, layoutStyleBInSize);

label_0x1323a0: ;
    if (0 == 3) goto label_0x132490;
    r7 = DYMsg(self->_barNameLabels, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, 14));
    r9 = DYMsg(self->_barPctLabels, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(d0, d1, d2, 14));
    r11 = DYMsg(self->_barTracks, @selector(objectAtIndexedSubscript:), 0);
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(18, d1, d2, 7));
    r13 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r14 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r15 = DYMsg(self->_barFillLayers, @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 7));
    r17 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    goto label_0x1323a0;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1324b8;
    return;

label_0x1324b8: ;

label_0x132490: ;
    return;
}

// [0x1324bc..0x132640]
- (void)layoutStyleCInSize:(CGSize)layoutStyleCInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0, d9 = 0.0;
    r1 = DYMsg(self->_stubMonthLabel, @selector(setFrame:), CGRectMake(10, 26, d2, 15));
    r2 = DYMsg(self->_stubDayLabel, @selector(setFrame:), CGRectMake(10, 26, d2, 34));
    r3 = DYMsg(self->_stubWeekdayLabel, @selector(setFrame:), CGRectMake(10, 26, d2, 16));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r5 = DYMsg(r4, @selector(moveToPoint:), layoutStyleCInSize);
    r6 = DYMsg(r4, @selector(addLineToPoint:), layoutStyleCInSize);
    r7 = DYMsg(r4, @selector(CGPath));
    r8 = DYMsg(self->_stubDashLayer, @selector(setPath:), r7);
    r9 = DYMsg(self->_fortuneYiPill, @selector(sizeThatFits:), r7);
    r10 = DYMsg(self->_fortuneYiPill, @selector(setFrame:), CGRectMake((d9 + -60), 16, 86, 20));
    r11 = DYMsg(self->_fortuneHintLabel, @selector(setFrame:), CGRectMake(((d9 + 98) + -64), 18, 64, 16));
    r12 = DYMsg(self->_fortuneZhLabel, @selector(setFrame:), CGRectMake(((d9 + 98) + -64), 44, 64, 16));
    r13 = DYMsg(self->_fortuneEnLabel, @selector(setFrame:), CGRectMake(((d9 + 98) + -64), 92, 64, 16));
    return;
}

// [0x132640..0x132844]
- (void)layoutStyleDInSize:(CGSize)layoutStyleDInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r3 = DYMsg(self->_moodGlowLayer, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r4 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r5 = DYMsg(self->_moodEmojiTile, @selector(setFrame:), CGRectMake(16, 16, 44, d3));
    r6 = DYMsg(self->_moodTitleLabel, @selector(setFrame:), CGRectMake((d8 + -122), 18, 44, 21));
    r7 = DYMsg(self->_moodSubLabel, @selector(setFrame:), CGRectMake((d8 + -122), 41, 44, 16));
    r8 = DYMsg(self->_eqBars, @selector(count));
    if (0 >= r8) goto label_0x1327bc;
    r9 = DYMsg(self->_eqBars, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(setBounds:), 0);
    r11 = DYMsg(self->_eqBars, @selector(objectAtIndexedSubscript:), 0);
    r12 = DYMsg(r11, @selector(layer));
    r13 = DYMsg(r12, @selector(setAnchorPoint:), 0);
    r14 = DYMsg(self->_eqBars, @selector(objectAtIndexedSubscript:), 0);
    r15 = DYMsg(r14, @selector(layer));
    r16 = DYMsg(r15, @selector(setPosition:), 0);
    goto label_0x132710;

label_0x1327bc: ;
    r17 = DYMsg(self->_moodButtons, @selector(count));
    if (0 >= r17) goto label_0x132830;
    r18 = DYMsg(self->_moodButtons, @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(6, 76, d2, 34));
    goto label_0x1327f0;

label_0x132830: ;
    return;

label_0x132710: ;
label_0x1327f0: ;
    return;
}

// [0x132844..0x1329c0]
- (void)layoutStyleEInSize:(CGSize)layoutStyleEInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d8 = 0.0;
    r1 = DYMsg(self->_habitCheckButton, @selector(setFrame:), CGRectMake(((d8 + -16) + -78), 18, 78, 30));
    r2 = DYMsg(self->_habitHeaderTapArea, @selector(setFrame:), CGRectMake(16, 14, 78, 44));
    r3 = DYMsg(self->_habitEmojiTile, @selector(setFrame:), CGRectMake(0.0, 4, 36, 44));
    r4 = DYMsg(self->_habitHeaderTapArea, @selector(bounds));
    r5 = DYMsg(self->_habitNameLabel, @selector(setFrame:), CGRectMake((36 + -46), 4, 36, 19));
    r6 = DYMsg(self->_habitStreakLabel, @selector(setFrame:), CGRectMake((36 + -46), 24, 36, 16));
    r7 = DYMsg(self->_habitStartAxisLabel, @selector(setFrame:), CGRectMake(16, 24, 36, 13));
    r8 = DYMsg(self->_habitEndAxisLabel, @selector(setFrame:), CGRectMake((d8 + -76), 24, 36, 13));
    r9 = DYMsg(self->_habitDotViews, @selector(count));
    if (0 >= r9) goto label_0x1329b8;
    r10 = DYMsg(self->_habitDotViews, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(5, -65, 36, 20));
    goto label_0x132978;

label_0x1329b8: ;
    return;

label_0x132978: ;
    return;
}

// [0x1329c0..0x132ae8]
- (void)layoutStyleFInSize:(CGSize)layoutStyleFInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self->_hourTile, @selector(setFrame:), CGRectMake(16, 0.5, d2, d3));
    r2 = DYMsg(self->_hourTile, @selector(bounds));
    r3 = DYMsg(self->_hourLabel, @selector(setFrame:), CGRectMake(16, 0.5, d2, d3));
    r4 = DYMsg(self->_hourSplit, @selector(setFrame:), CGRectMake(4, 31, d2, d3));
    r5 = DYMsg(self->_colonLabel, @selector(setFrame:), CGRectMake(4, 31, 14, 58));
    r6 = DYMsg(self->_minTile, @selector(setFrame:), CGRectMake(76, 31, 14, 58));
    r7 = DYMsg(self->_minTile, @selector(bounds));
    r8 = DYMsg(self->_minLabel, @selector(setFrame:), CGRectMake(76, 31, 14, 58));
    r9 = DYMsg(self->_minSplit, @selector(setFrame:), CGRectMake(4, 31, 14, 58));
    r10 = DYMsg(self->_minTile, @selector(frame));
    r11 = DYCallSDK(CGRectGetMaxX, r10, v30, layoutStyleFInSize);
    r12 = DYMsg(self->_greetLabel, @selector(setFrame:), CGRectMake(((d8 - (4 + 14)) + -16), 24, 14, 20));
    r13 = DYMsg(self->_clockDateLabel, @selector(setFrame:), CGRectMake(((d8 - (4 + 14)) + -16), 47, 14, 16));
    DYMsg(self->_quickNoteButton, @selector(setFrame:), CGRectMake(((d8 - (4 + 14)) + -16), 70, 14, 30));
    return;
}

// [0x132ae8..0x132af4]
- (id)cardInstanceId {
    return self->_cardInstanceId;
}

// [0x132af4..0x132b00]
- (void)setCardInstanceId:(id)cardInstanceId {
    self->_cardInstanceId = cardInstanceId;
    return;
}

// [0x132b00..0x132b0c]
- (id)instanceConfig {
    return self->_instanceConfig;
}

// [0x132b0c..0x132b18]
- (void)setInstanceConfig:(id)instanceConfig {
    self->_instanceConfig = instanceConfig;
    return;
}

// [0x132b18..0x132b24]
- (id /* block */)onTapCoupleAvatar {
    return self->_onTapCoupleAvatar;
}

// [0x132b24..0x132b30]
- (void)setOnTapCoupleAvatar:(id /* block */)onTapCoupleAvatar {
    self->_onTapCoupleAvatar = onTapCoupleAvatar;
    return;
}

// [0x132b30..0x132b3c]
- (id /* block */)onTapCoupleName {
    return self->_onTapCoupleName;
}

// [0x132b3c..0x132b48]
- (void)setOnTapCoupleName:(id /* block */)onTapCoupleName {
    self->_onTapCoupleName = onTapCoupleName;
    return;
}

// [0x132b48..0x132b54]
- (id /* block */)onTapCoupleInfo {
    return self->_onTapCoupleInfo;
}

// [0x132b54..0x132b60]
- (void)setOnTapCoupleInfo:(id /* block */)onTapCoupleInfo {
    self->_onTapCoupleInfo = onTapCoupleInfo;
    return;
}

// [0x132b60..0x132b6c]
- (id /* block */)onRequestEditor {
    return self->_onRequestEditor;
}

// [0x132b6c..0x132b78]
- (void)setOnRequestEditor:(id /* block */)onRequestEditor {
    self->_onRequestEditor = onRequestEditor;
    return;
}

// [0x132b78..0x132b84]
- (id)coupleCard {
    return self->_coupleCard;
}

// [0x132b84..0x132bb0]
- (void)setCoupleCard:(id)coupleCard {
    self->_coupleCard = coupleCard;
    return;
}

// [0x132bb0..0x132bbc]
- (id)bondContainer {
    return self->_bondContainer;
}

// [0x132bbc..0x132be8]
- (void)setBondContainer:(id)bondContainer {
    self->_bondContainer = bondContainer;
    return;
}

// [0x132be8..0x132bf4]
- (id)timeContainer {
    return self->_timeContainer;
}

// [0x132bf4..0x132c20]
- (void)setTimeContainer:(id)timeContainer {
    self->_timeContainer = timeContainer;
    return;
}

// [0x132c20..0x132c2c]
- (id)fortuneContainer {
    return self->_fortuneContainer;
}

// [0x132c2c..0x132c58]
- (void)setFortuneContainer:(id)fortuneContainer {
    self->_fortuneContainer = fortuneContainer;
    return;
}

// [0x132c58..0x132c64]
- (id)moodContainer {
    return self->_moodContainer;
}

// [0x132c64..0x132c90]
- (void)setMoodContainer:(id)moodContainer {
    self->_moodContainer = moodContainer;
    return;
}

// [0x132c90..0x132c9c]
- (id)habitContainer {
    return self->_habitContainer;
}

// [0x132c9c..0x132cc8]
- (void)setHabitContainer:(id)habitContainer {
    self->_habitContainer = habitContainer;
    return;
}

// [0x132cc8..0x132cd4]
- (id)clockContainer {
    return self->_clockContainer;
}

// [0x132cd4..0x132d00]
- (void)setClockContainer:(id)clockContainer {
    self->_clockContainer = clockContainer;
    return;
}

// [0x132d00..0x132d0c]
- (id)leftRingHost {
    return self->_leftRingHost;
}

// [0x132d0c..0x132d38]
- (void)setLeftRingHost:(id)leftRingHost {
    self->_leftRingHost = leftRingHost;
    return;
}

// [0x132d38..0x132d44]
- (id)leftRingGrad {
    return self->_leftRingGrad;
}

// [0x132d44..0x132d70]
- (void)setLeftRingGrad:(id)leftRingGrad {
    self->_leftRingGrad = leftRingGrad;
    return;
}

// [0x132d70..0x132d7c]
- (id)rightRingHost {
    return self->_rightRingHost;
}

// [0x132d7c..0x132da8]
- (void)setRightRingHost:(id)rightRingHost {
    self->_rightRingHost = rightRingHost;
    return;
}

// [0x132da8..0x132db4]
- (id)rightRingGrad {
    return self->_rightRingGrad;
}

// [0x132db4..0x132de0]
- (void)setRightRingGrad:(id)rightRingGrad {
    self->_rightRingGrad = rightRingGrad;
    return;
}

// [0x132de0..0x132dec]
- (id)leftAvatar {
    return self->_leftAvatar;
}

// [0x132dec..0x132e18]
- (void)setLeftAvatar:(id)leftAvatar {
    self->_leftAvatar = leftAvatar;
    return;
}

// [0x132e18..0x132e24]
- (id)rightAvatar {
    return self->_rightAvatar;
}

// [0x132e24..0x132e50]
- (void)setRightAvatar:(id)rightAvatar {
    self->_rightAvatar = rightAvatar;
    return;
}

// [0x132e50..0x132e5c]
- (id)leftNameLabel {
    return self->_leftNameLabel;
}

// [0x132e5c..0x132e88]
- (void)setLeftNameLabel:(id)leftNameLabel {
    self->_leftNameLabel = leftNameLabel;
    return;
}

// [0x132e88..0x132e94]
- (id)rightNameLabel {
    return self->_rightNameLabel;
}

// [0x132e94..0x132ec0]
- (void)setRightNameLabel:(id)rightNameLabel {
    self->_rightNameLabel = rightNameLabel;
    return;
}

// [0x132ec0..0x132ecc]
- (id)bondTagButton {
    return self->_bondTagButton;
}

// [0x132ecc..0x132ef8]
- (void)setBondTagButton:(id)bondTagButton {
    self->_bondTagButton = bondTagButton;
    return;
}

// [0x132ef8..0x132f04]
- (id)centerTapArea {
    return self->_centerTapArea;
}

// [0x132f04..0x132f30]
- (void)setCenterTapArea:(id)centerTapArea {
    self->_centerTapArea = centerTapArea;
    return;
}

// [0x132f30..0x132f3c]
- (id)daysLabel {
    return self->_daysLabel;
}

// [0x132f3c..0x132f68]
- (void)setDaysLabel:(id)daysLabel {
    self->_daysLabel = daysLabel;
    return;
}

// [0x132f68..0x132f74]
- (id)startDateLabel {
    return self->_startDateLabel;
}

// [0x132f74..0x132fa0]
- (void)setStartDateLabel:(id)startDateLabel {
    self->_startDateLabel = startDateLabel;
    return;
}

// [0x132fa0..0x132fac]
- (id)timeEyebrowLabel {
    return self->_timeEyebrowLabel;
}

// [0x132fac..0x132fd8]
- (void)setTimeEyebrowLabel:(id)timeEyebrowLabel {
    self->_timeEyebrowLabel = timeEyebrowLabel;
    return;
}

// [0x132fd8..0x132fe4]
- (id)timeBigLabel {
    return self->_timeBigLabel;
}

// [0x132fe4..0x133010]
- (void)setTimeBigLabel:(id)timeBigLabel {
    self->_timeBigLabel = timeBigLabel;
    return;
}

// [0x133010..0x13301c]
- (id)timeSubLabel {
    return self->_timeSubLabel;
}

// [0x13301c..0x133048]
- (void)setTimeSubLabel:(id)timeSubLabel {
    self->_timeSubLabel = timeSubLabel;
    return;
}

// [0x133048..0x133054]
- (id)timeDivider {
    return self->_timeDivider;
}

// [0x133054..0x133080]
- (void)setTimeDivider:(id)timeDivider {
    self->_timeDivider = timeDivider;
    return;
}

// [0x133080..0x13308c]
- (id)barNameLabels {
    return self->_barNameLabels;
}

// [0x13308c..0x1330b8]
- (void)setBarNameLabels:(id)barNameLabels {
    self->_barNameLabels = barNameLabels;
    return;
}

// [0x1330b8..0x1330c4]
- (id)barPctLabels {
    return self->_barPctLabels;
}

// [0x1330c4..0x1330f0]
- (void)setBarPctLabels:(id)barPctLabels {
    self->_barPctLabels = barPctLabels;
    return;
}

// [0x1330f0..0x1330fc]
- (id)barTracks {
    return self->_barTracks;
}

// [0x1330fc..0x133128]
- (void)setBarTracks:(id)barTracks {
    self->_barTracks = barTracks;
    return;
}

// [0x133128..0x133134]
- (id)barFillLayers {
    return self->_barFillLayers;
}

// [0x133134..0x133160]
- (void)setBarFillLayers:(id)barFillLayers {
    self->_barFillLayers = barFillLayers;
    return;
}

// [0x133160..0x13316c]
- (BOOL)timeShowRemainingMode {
    return self->_timeShowRemainingMode;
}

// [0x13316c..0x133178]
- (void)setTimeShowRemainingMode:(BOOL)timeShowRemainingMode {
    self->_timeShowRemainingMode = timeShowRemainingMode;
    return;
}

// [0x133178..0x133184]
- (double)dayProgressVal {
    return self->_dayProgressVal;
}

// [0x133184..0x133190]
- (void)setDayProgressVal:(double)dayProgressVal {
    self->_dayProgressVal = dayProgressVal;
    return;
}

// [0x133190..0x13319c]
- (double)weekProgressVal {
    return self->_weekProgressVal;
}

// [0x13319c..0x1331a8]
- (void)setWeekProgressVal:(double)weekProgressVal {
    self->_weekProgressVal = weekProgressVal;
    return;
}

// [0x1331a8..0x1331b4]
- (double)yearProgressVal {
    return self->_yearProgressVal;
}

// [0x1331b4..0x1331c0]
- (void)setYearProgressVal:(double)yearProgressVal {
    self->_yearProgressVal = yearProgressVal;
    return;
}

// [0x1331c0..0x1331cc]
- (id)stubMonthLabel {
    return self->_stubMonthLabel;
}

// [0x1331cc..0x1331f8]
- (void)setStubMonthLabel:(id)stubMonthLabel {
    self->_stubMonthLabel = stubMonthLabel;
    return;
}

// [0x1331f8..0x133204]
- (id)stubDayLabel {
    return self->_stubDayLabel;
}

// [0x133204..0x133230]
- (void)setStubDayLabel:(id)stubDayLabel {
    self->_stubDayLabel = stubDayLabel;
    return;
}

// [0x133230..0x13323c]
- (id)stubWeekdayLabel {
    return self->_stubWeekdayLabel;
}

// [0x13323c..0x133268]
- (void)setStubWeekdayLabel:(id)stubWeekdayLabel {
    self->_stubWeekdayLabel = stubWeekdayLabel;
    return;
}

// [0x133268..0x133274]
- (id)stubDashLayer {
    return self->_stubDashLayer;
}

// [0x133274..0x1332a0]
- (void)setStubDashLayer:(id)stubDashLayer {
    self->_stubDashLayer = stubDashLayer;
    return;
}

// [0x1332a0..0x1332ac]
- (id)fortuneYiPill {
    return self->_fortuneYiPill;
}

// [0x1332ac..0x1332d8]
- (void)setFortuneYiPill:(id)fortuneYiPill {
    self->_fortuneYiPill = fortuneYiPill;
    return;
}

// [0x1332d8..0x1332e4]
- (id)fortuneHintLabel {
    return self->_fortuneHintLabel;
}

// [0x1332e4..0x133310]
- (void)setFortuneHintLabel:(id)fortuneHintLabel {
    self->_fortuneHintLabel = fortuneHintLabel;
    return;
}

// [0x133310..0x13331c]
- (id)fortuneZhLabel {
    return self->_fortuneZhLabel;
}

// [0x13331c..0x133348]
- (void)setFortuneZhLabel:(id)fortuneZhLabel {
    self->_fortuneZhLabel = fortuneZhLabel;
    return;
}

// [0x133348..0x133354]
- (id)fortuneEnLabel {
    return self->_fortuneEnLabel;
}

// [0x133354..0x133380]
- (void)setFortuneEnLabel:(id)fortuneEnLabel {
    self->_fortuneEnLabel = fortuneEnLabel;
    return;
}

// [0x133380..0x13338c]
- (NSUInteger)fortuneIndex {
    return self->_fortuneIndex;
}

// [0x13338c..0x133398]
- (void)setFortuneIndex:(NSUInteger)fortuneIndex {
    self->_fortuneIndex = fortuneIndex;
    return;
}

// [0x133398..0x1333a4]
- (id)moodGlowLayer {
    return self->_moodGlowLayer;
}

// [0x1333a4..0x1333d0]
- (void)setMoodGlowLayer:(id)moodGlowLayer {
    self->_moodGlowLayer = moodGlowLayer;
    return;
}

// [0x1333d0..0x1333dc]
- (id)moodEmojiTile {
    return self->_moodEmojiTile;
}

// [0x1333dc..0x133408]
- (void)setMoodEmojiTile:(id)moodEmojiTile {
    self->_moodEmojiTile = moodEmojiTile;
    return;
}

// [0x133408..0x133414]
- (id)moodTitleLabel {
    return self->_moodTitleLabel;
}

// [0x133414..0x133440]
- (void)setMoodTitleLabel:(id)moodTitleLabel {
    self->_moodTitleLabel = moodTitleLabel;
    return;
}

// [0x133440..0x13344c]
- (id)moodSubLabel {
    return self->_moodSubLabel;
}

// [0x13344c..0x133478]
- (void)setMoodSubLabel:(id)moodSubLabel {
    self->_moodSubLabel = moodSubLabel;
    return;
}

// [0x133478..0x133484]
- (id)eqBars {
    return self->_eqBars;
}

// [0x133484..0x1334b0]
- (void)setEqBars:(id)eqBars {
    self->_eqBars = eqBars;
    return;
}

// [0x1334b0..0x1334bc]
- (id)moodButtons {
    return self->_moodButtons;
}

// [0x1334bc..0x1334e8]
- (void)setMoodButtons:(id)moodButtons {
    self->_moodButtons = moodButtons;
    return;
}

// [0x1334e8..0x1334f4]
- (id)habitHeaderTapArea {
    return self->_habitHeaderTapArea;
}

// [0x1334f4..0x133520]
- (void)setHabitHeaderTapArea:(id)habitHeaderTapArea {
    self->_habitHeaderTapArea = habitHeaderTapArea;
    return;
}

// [0x133520..0x13352c]
- (id)habitEmojiTile {
    return self->_habitEmojiTile;
}

// [0x13352c..0x133558]
- (void)setHabitEmojiTile:(id)habitEmojiTile {
    self->_habitEmojiTile = habitEmojiTile;
    return;
}

// [0x133558..0x133564]
- (id)habitNameLabel {
    return self->_habitNameLabel;
}

// [0x133564..0x133590]
- (void)setHabitNameLabel:(id)habitNameLabel {
    self->_habitNameLabel = habitNameLabel;
    return;
}

// [0x133590..0x13359c]
- (id)habitStreakLabel {
    return self->_habitStreakLabel;
}

// [0x13359c..0x1335c8]
- (void)setHabitStreakLabel:(id)habitStreakLabel {
    self->_habitStreakLabel = habitStreakLabel;
    return;
}

// [0x1335c8..0x1335d4]
- (id)habitCheckButton {
    return self->_habitCheckButton;
}

// [0x1335d4..0x133600]
- (void)setHabitCheckButton:(id)habitCheckButton {
    self->_habitCheckButton = habitCheckButton;
    return;
}

// [0x133600..0x13360c]
- (id)habitStartAxisLabel {
    return self->_habitStartAxisLabel;
}

// [0x13360c..0x133638]
- (void)setHabitStartAxisLabel:(id)habitStartAxisLabel {
    self->_habitStartAxisLabel = habitStartAxisLabel;
    return;
}

// [0x133638..0x133644]
- (id)habitEndAxisLabel {
    return self->_habitEndAxisLabel;
}

// [0x133644..0x133670]
- (void)setHabitEndAxisLabel:(id)habitEndAxisLabel {
    self->_habitEndAxisLabel = habitEndAxisLabel;
    return;
}

// [0x133670..0x13367c]
- (id)habitDotViews {
    return self->_habitDotViews;
}

// [0x13367c..0x1336a8]
- (void)setHabitDotViews:(id)habitDotViews {
    self->_habitDotViews = habitDotViews;
    return;
}

// [0x1336a8..0x1336b4]
- (id)hourTile {
    return self->_hourTile;
}

// [0x1336b4..0x1336e0]
- (void)setHourTile:(id)hourTile {
    self->_hourTile = hourTile;
    return;
}

// [0x1336e0..0x1336ec]
- (id)hourSplit {
    return self->_hourSplit;
}

// [0x1336ec..0x133718]
- (void)setHourSplit:(id)hourSplit {
    self->_hourSplit = hourSplit;
    return;
}

// [0x133718..0x133724]
- (id)hourLabel {
    return self->_hourLabel;
}

// [0x133724..0x133750]
- (void)setHourLabel:(id)hourLabel {
    self->_hourLabel = hourLabel;
    return;
}

// [0x133750..0x13375c]
- (id)colonLabel {
    return self->_colonLabel;
}

// [0x13375c..0x133788]
- (void)setColonLabel:(id)colonLabel {
    self->_colonLabel = colonLabel;
    return;
}

// [0x133788..0x133794]
- (id)minTile {
    return self->_minTile;
}

// [0x133794..0x1337c0]
- (void)setMinTile:(id)minTile {
    self->_minTile = minTile;
    return;
}

// [0x1337c0..0x1337cc]
- (id)minSplit {
    return self->_minSplit;
}

// [0x1337cc..0x1337f8]
- (void)setMinSplit:(id)minSplit {
    self->_minSplit = minSplit;
    return;
}

// [0x1337f8..0x133804]
- (id)minLabel {
    return self->_minLabel;
}

// [0x133804..0x133830]
- (void)setMinLabel:(id)minLabel {
    self->_minLabel = minLabel;
    return;
}

// [0x133830..0x13383c]
- (id)greetLabel {
    return self->_greetLabel;
}

// [0x13383c..0x133868]
- (void)setGreetLabel:(id)greetLabel {
    self->_greetLabel = greetLabel;
    return;
}

// [0x133868..0x133874]
- (id)clockDateLabel {
    return self->_clockDateLabel;
}

// [0x133874..0x1338a0]
- (void)setClockDateLabel:(id)clockDateLabel {
    self->_clockDateLabel = clockDateLabel;
    return;
}

// [0x1338a0..0x1338ac]
- (id)quickNoteButton {
    return self->_quickNoteButton;
}

// [0x1338ac..0x1338d8]
- (void)setQuickNoteButton:(id)quickNoteButton {
    self->_quickNoteButton = quickNoteButton;
    return;
}

// [0x1338d8..0x1338e4]
- (id)liveTimer {
    return self->_liveTimer;
}

// [0x1338e4..0x133910]
- (void)setLiveTimer:(id)liveTimer {
    self->_liveTimer = liveTimer;
    return;
}

// [0x133910..0x13391c]
- (BOOL)visibleOnScreen {
    return self->_visibleOnScreen;
}

// [0x13391c..0x133928]
- (void)setVisibleOnScreen:(BOOL)visibleOnScreen {
    self->_visibleOnScreen = visibleOnScreen;
    return;
}

// [0x133928..0x133934]
- (NSInteger)activeStyle {
    return self->_activeStyle;
}

// [0x133934..0x133940]
- (void)setActiveStyle:(NSInteger)activeStyle {
    self->_activeStyle = activeStyle;
    return;
}


@end
