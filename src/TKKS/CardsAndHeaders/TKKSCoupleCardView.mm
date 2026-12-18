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
    r1 = [[NSDateFormatter alloc] init];
    g_data_0x88d270 = r1;
    r2 = [NSLocale localeWithLocaleIdentifier:@"en_US"];
    r3 = [(id)g_data_0x88d270 setLocale:r2];
    return [(id)g_data_0x88d270 setDateFormat:@"MMM d"];
}

// [0x133afc..0x133b6c] // GlobalBlock struct @ 0x73e1f0 | Refs: UIColor
DYVal __global_block_invoke_0x133afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x133b38;
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    goto label_0x133b64;

label_0x133b38: ;
    r3 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x133b64: ;
    return v0;
}

#pragma mark - @implementation TKKSCoupleCardView

@implementation TKKSCoupleCardView

// [0x12dcac..0x12dda8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x12dd9c;
    r1->_visibleOnScreen = 1;
    r2 = [NSMutableArray array];
    r1->_barNameLabels = r2;
    r3 = [NSMutableArray array];
    r1->_barPctLabels = r3;
    r4 = [NSMutableArray array];
    r1->_barTracks = r4;
    r5 = [NSMutableArray array];
    r1->_barFillLayers = r5;
    r6 = [NSMutableArray array];
    r1->_eqBars = r6;
    r7 = [NSMutableArray array];
    r1->_moodButtons = r7;
    r8 = [NSMutableArray array];
    r1->_habitDotViews = r8;
    r9 = [(id)r1 setupUI];
    r10 = [(id)r1 reloadFromConfig];

label_0x12dd9c: ;
    return r1;
}

// [0x12dda8..0x12dde0]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self stopLiveAnimationsAndTimer];
    r2 = [super dealloc];
    return;
}

// [0x12dde0..0x12de74]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1 tintAlpha:v3];
    self->_coupleCard = r3;
    r4 = [self->_coupleCard setCardMaterialKey:@"card_couple"];
    r5 = [self addSubview:self->_coupleCard];
    r6 = [self setupStyleABond];
    r7 = [self setupStyleBTimeCapsule];
    r8 = [self setupStyleCFortune];
    r9 = [self setupStyleDMoodRadio];
    r10 = [self setupStyleEHabit];
    [self setupStyleFClock];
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
    r1 = [[UIView alloc] init];
    self->_bondContainer = r1;
    r2 = [UIColor clearColor];
    r3 = [self->_bondContainer setBackgroundColor:r2];
    r4 = [self->_coupleCard contentView];
    r5 = [(id)r4 addSubview:self->_bondContainer];
    r6 = [[UIView alloc] init];
    self->_leftRingHost = r6;
    r7 = [self->_leftRingHost layer];
    r8 = [(id)r7 setCornerRadius:d0];
    r9 = [self->_leftRingHost setClipsToBounds:1];
    r10 = CAGradientLayer.layer;
    self->_leftRingGrad = r10;
    r11 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r12 = [(id)r11 CGColor];
    r13 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r14 = [(id)r13 CGColor];
    r15 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r16 = [self->_leftRingGrad setColors:r15];
    r17 = [self->_leftRingGrad setStartPoint:r15];
    r18 = [self->_leftRingGrad setEndPoint:r15];
    r19 = [self->_leftRingHost layer];
    r20 = [(id)r19 addSublayer:self->_leftRingGrad];
    r21 = [self->_bondContainer addSubview:self->_leftRingHost];
    r22 = [[UIView alloc] init];
    self->_rightRingHost = r22;
    r23 = [self->_rightRingHost layer];
    r24 = [(id)r23 setCornerRadius:1];
    r25 = [self->_rightRingHost setClipsToBounds:1];
    r26 = CAGradientLayer.layer;
    self->_rightRingGrad = r26;
    r27 = [UIColor colorWithRed:1 green:2 blue:v4 alpha:v5];
    r28 = [(id)r27 CGColor];
    r29 = [UIColor colorWithRed:1 green:2 blue:v4 alpha:v5];
    r30 = [(id)r29 CGColor];
    r31 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r32 = [self->_rightRingGrad setColors:r31];
    r33 = [self->_rightRingGrad setStartPoint:r31];
    r34 = [self->_rightRingGrad setEndPoint:r31];
    r35 = [self->_rightRingHost layer];
    r36 = [(id)r35 addSublayer:self->_rightRingGrad];
    r37 = [self->_bondContainer addSubview:self->_rightRingHost];
    r38 = [self makeAvatarWithTag:0];
    self->_leftAvatar = r38;
    r39 = [self makeAvatarWithTag:1];
    self->_rightAvatar = r39;
    r40 = [self->_leftRingHost addSubview:self->_leftAvatar];
    r41 = [self->_rightRingHost addSubview:self->_rightAvatar];
    r42 = [self makeNameLabelWithTag:0];
    self->_leftNameLabel = r42;
    r43 = [self makeNameLabelWithTag:1];
    self->_rightNameLabel = r43;
    r44 = [self->_bondContainer addSubview:self->_leftNameLabel];
    r45 = [self->_bondContainer addSubview:self->_rightNameLabel];
    r46 = [UIButton buttonWithType:0];
    self->_bondTagButton = r46;
    r47 = [UIFont systemFontOfSize:0 weight:2];
    r48 = [self->_bondTagButton titleLabel];
    r49 = [(id)r48 setFont:r47];
    r50 = [UIColor colorWithRed:r47 green:2 blue:v4 alpha:v5];
    r51 = [self->_bondTagButton setTitleColor:r50 forState:0];
    r52 = [UIColor colorWithRed:r50 green:0 blue:v4 alpha:v5];
    r53 = [self->_bondTagButton setBackgroundColor:r52];
    r54 = [self->_bondTagButton layer];
    r55 = [(id)r54 setCornerRadius:10.5];
    r56 = [self->_bondTagButton setContentEdgeInsets:r52];
    r57 = [self->_bondTagButton addTarget:self action:@selector(handleBondTagTap) forControlEvents:64];
    r58 = [self->_bondContainer addSubview:self->_bondTagButton];
    r59 = [[UIView alloc] init];
    self->_centerTapArea = r59;
    r60 = [UIColor clearColor];
    r61 = [self->_centerTapArea setBackgroundColor:r60];
    r62 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCoupleInfoTap)];
    r63 = [self->_centerTapArea addGestureRecognizer:r62];
    r64 = [self->_bondContainer addSubview:self->_centerTapArea];
    r65 = [[UILabel alloc] init];
    self->_daysLabel = r65;
    r66 = [UIFont monospacedDigitSystemFontOfSize:self->_centerTapArea weight:@selector(handleCoupleInfoTap)];
    r67 = [self->_daysLabel setFont:r66];
    r68 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r69 = [self->_daysLabel setTextColor:r68];
    r70 = [self->_daysLabel setTextAlignment:1];
    r71 = [self->_centerTapArea addSubview:self->_daysLabel];
    r72 = [[UILabel alloc] init];
    self->_startDateLabel = r72;
    r73 = [UIFont systemFontOfSize:self->_daysLabel weight:@selector(handleCoupleInfoTap)];
    r74 = [self->_startDateLabel setFont:r73];
    r75 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r76 = [self->_startDateLabel setTextColor:r75];
    r77 = [self->_startDateLabel setTextAlignment:1];
    r78 = [self->_centerTapArea addSubview:self->_startDateLabel];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x12e3a0;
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
    r1 = [[UIView alloc] init];
    self->_timeContainer = r1;
    r2 = [UIColor clearColor];
    r3 = [self->_timeContainer setBackgroundColor:r2];
    r4 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleToggleTimeMode)];
    r5 = [self->_timeContainer addGestureRecognizer:r4];
    r6 = [self->_coupleCard contentView];
    r7 = [(id)r6 addSubview:self->_timeContainer];
    r8 = [[UILabel alloc] init];
    self->_timeEyebrowLabel = r8;
    r9 = [UIFont monospacedSystemFontOfSize:self->_timeContainer weight:@selector(handleToggleTimeMode)];
    r10 = [self->_timeEyebrowLabel setFont:r9];
    r11 = [UIColor colorWithRed:r9 green:@selector(handleToggleTimeMode) blue:v4 alpha:v5];
    r12 = [self->_timeEyebrowLabel setTextColor:r11];
    r13 = [self->_timeContainer addSubview:self->_timeEyebrowLabel];
    r14 = [[UILabel alloc] init];
    self->_timeBigLabel = r14;
    r15 = [UIFont monospacedDigitSystemFontOfSize:self->_timeEyebrowLabel weight:@selector(handleToggleTimeMode)];
    r16 = [self->_timeBigLabel setFont:r15];
    r17 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r18 = [self->_timeBigLabel setTextColor:r17];
    r19 = [self->_timeBigLabel setAdjustsFontSizeToFitWidth:1];
    r20 = [self->_timeBigLabel setMinimumScaleFactor:1];
    r21 = [self->_timeContainer addSubview:self->_timeBigLabel];
    r22 = [[UILabel alloc] init];
    self->_timeSubLabel = r22;
    r23 = [UIFont systemFontOfSize:self->_timeBigLabel weight:@selector(handleToggleTimeMode)];
    r24 = [self->_timeSubLabel setFont:r23];
    r25 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r26 = [self->_timeSubLabel setTextColor:r25];
    r27 = [self->_timeContainer addSubview:self->_timeSubLabel];
    r28 = [[UIView alloc] init];
    self->_timeDivider = r28;
    r29 = [UIColor colorWithDynamicProvider:__global_block_0x133b6c];
    r30 = [self->_timeDivider setBackgroundColor:r29];
    r31 = [self->_timeContainer addSubview:self->_timeDivider];
    r32 = [UIColor colorWithRed:self->_timeDivider green:@selector(handleToggleTimeMode) blue:v4 alpha:v5];
    r33 = [(id)r32 CGColor];
    r34 = [UIColor colorWithRed:self->_timeDivider green:@selector(handleToggleTimeMode) blue:v4 alpha:v5];
    r35 = [(id)r34 CGColor];
    r36 = [NSArray arrayWithObjects:&local_0x40 count:2];
    r37 = [UIColor colorWithRed:&local_0x40 green:2 blue:v4 alpha:v5];
    r38 = [(id)r37 CGColor];
    r39 = [UIColor colorWithRed:&local_0x40 green:2 blue:v4 alpha:v5];
    r40 = [(id)r39 CGColor];
    r41 = [NSArray arrayWithObjects:&local_0x30 count:2];
    r42 = [UIColor colorWithRed:&local_0x30 green:2 blue:v4 alpha:v5];
    r43 = [(id)r42 CGColor];
    r44 = [UIColor colorWithRed:&local_0x30 green:2 blue:v4 alpha:v5];
    r45 = [(id)r44 CGColor];
    r46 = [NSArray arrayWithObjects:&local_0x20 count:2];
    r47 = [NSArray arrayWithObjects:&local_0x50 count:3];

label_0x12e770: ;
    if (0 == 3) goto label_0x12e960;
    r48 = [[UILabel alloc] init];
    r49 = [@[@"今日已过", @"本周进度", @"今年进度"] objectAtIndexedSubscript:0];
    r50 = [(id)r48 setText:r49];
    r51 = [UIFont systemFontOfSize:r49 weight:v3];
    r52 = [(id)r48 setFont:r51];
    r53 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r54 = [(id)r48 setTextColor:r53];
    r55 = [self->_timeContainer addSubview:r48];
    r56 = [self->_barNameLabels addObject:r48];
    r57 = [[UILabel alloc] init];
    r58 = [UIFont monospacedDigitSystemFontOfSize:r48 weight:v3];
    r59 = [(id)r57 setFont:r58];
    r60 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r61 = [(id)r57 setTextColor:r60];
    r62 = [(id)r57 setTextAlignment:2];
    r63 = [self->_timeContainer addSubview:r57];
    r64 = [self->_barPctLabels addObject:r57];
    r65 = [[UIView alloc] init];
    r66 = [UIColor colorWithDynamicProvider:__global_block_0x133afc];
    r67 = [(id)r65 setBackgroundColor:r66];
    r68 = [(id)r65 layer];
    r69 = [(id)r68 setCornerRadius:3.5];
    r70 = [(id)r65 setClipsToBounds:1];
    r71 = [self->_timeContainer addSubview:r65];
    r72 = [self->_barTracks addObject:r65];
    r73 = CAGradientLayer.layer;
    r74 = [(id)r47 objectAtIndexedSubscript:0];
    r75 = [(id)r73 setColors:r74];
    r76 = [(id)r73 setStartPoint:r74];
    r77 = [(id)r73 setEndPoint:r74];
    r78 = [(id)r73 setCornerRadius:3.5];
    r79 = [(id)r65 layer];
    r80 = [(id)r79 addSublayer:r73];
    r81 = [self->_barFillLayers addObject:r73];
    goto label_0x12e770;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x12e978;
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
    r1 = [[UIView alloc] init];
    self->_fortuneContainer = r1;
    r2 = [UIColor clearColor];
    r3 = [self->_fortuneContainer setBackgroundColor:r2];
    r4 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleNextFortune)];
    r5 = [self->_fortuneContainer addGestureRecognizer:r4];
    r6 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPressFortune:)];
    r7 = [self->_fortuneContainer addGestureRecognizer:r6];
    r8 = [self->_coupleCard contentView];
    r9 = [(id)r8 addSubview:self->_fortuneContainer];
    r10 = [[UILabel alloc] init];
    self->_stubMonthLabel = r10;
    r11 = [UIFont monospacedSystemFontOfSize:self->_fortuneContainer weight:@selector(handleLongPressFortune:)];
    r12 = [self->_stubMonthLabel setFont:r11];
    r13 = [UIColor colorWithRed:r11 green:@selector(handleLongPressFortune:) blue:v4 alpha:v5];
    r14 = [self->_stubMonthLabel setTextColor:r13];
    r15 = [self->_stubMonthLabel setTextAlignment:1];
    r16 = [self->_fortuneContainer addSubview:self->_stubMonthLabel];
    r17 = [[UILabel alloc] init];
    self->_stubDayLabel = r17;
    r18 = [UIFont monospacedDigitSystemFontOfSize:self->_stubMonthLabel weight:@selector(handleLongPressFortune:)];
    r19 = [self->_stubDayLabel setFont:r18];
    r20 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r21 = [self->_stubDayLabel setTextColor:r20];
    r22 = [self->_stubDayLabel setTextAlignment:1];
    r23 = [self->_fortuneContainer addSubview:self->_stubDayLabel];
    r24 = [[UILabel alloc] init];
    self->_stubWeekdayLabel = r24;
    r25 = [UIFont systemFontOfSize:self->_stubDayLabel weight:@selector(handleLongPressFortune:)];
    r26 = [self->_stubWeekdayLabel setFont:r25];
    r27 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r28 = [self->_stubWeekdayLabel setTextColor:r27];
    r29 = [self->_stubWeekdayLabel setTextAlignment:1];
    r30 = [self->_fortuneContainer addSubview:self->_stubWeekdayLabel];
    r31 = CAShapeLayer.layer;
    self->_stubDashLayer = r31;
    r32 = [UIColor colorWithWhite:self->_stubWeekdayLabel alpha:@selector(handleLongPressFortune:)];
    r33 = [(id)r32 CGColor];
    r34 = [self->_stubDashLayer setStrokeColor:r33];
    r35 = [self->_stubDashLayer setLineWidth:r33];
    r36 = [self->_stubDashLayer setLineDashPattern:@[@(3.5), @(3.5)]];
    r37 = [self->_fortuneContainer layer];
    r38 = [(id)r37 addSublayer:self->_stubDashLayer];
    r39 = [[UILabel alloc] init];
    self->_fortuneYiPill = r39;
    r40 = [UIFont systemFontOfSize:self->_stubDashLayer weight:@selector(handleLongPressFortune:)];
    r41 = [self->_fortuneYiPill setFont:r40];
    r42 = [UIColor colorWithRed:r40 green:@selector(handleLongPressFortune:) blue:v4 alpha:v5];
    r43 = [self->_fortuneYiPill setTextColor:r42];
    r44 = [UIColor colorWithRed:r42 green:@selector(handleLongPressFortune:) blue:v4 alpha:v5];
    r45 = [self->_fortuneYiPill setBackgroundColor:r44];
    r46 = [self->_fortuneYiPill layer];
    r47 = [(id)r46 setCornerRadius:9.5];
    r48 = [self->_fortuneYiPill setClipsToBounds:1];
    r49 = [self->_fortuneYiPill setTextAlignment:1];
    r50 = [self->_fortuneContainer addSubview:self->_fortuneYiPill];
    r51 = [[UILabel alloc] init];
    self->_fortuneHintLabel = r51;
    r52 = [self->_fortuneHintLabel setText:@"轻点换签 ↻"];
    r53 = [UIFont systemFontOfSize:@"轻点换签 ↻" weight:@selector(handleLongPressFortune:)];
    r54 = [self->_fortuneHintLabel setFont:r53];
    r55 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r56 = [self->_fortuneHintLabel setTextColor:r55];
    r57 = [self->_fortuneHintLabel setTextAlignment:2];
    r58 = [self->_fortuneContainer addSubview:self->_fortuneHintLabel];
    r59 = [[UILabel alloc] init];
    self->_fortuneZhLabel = r59;
    r60 = [UIFont systemFontOfSize:self->_fortuneHintLabel weight:@selector(handleLongPressFortune:)];
    r61 = [self->_fortuneZhLabel setFont:r60];
    r62 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r63 = [self->_fortuneZhLabel setTextColor:r62];
    r64 = [self->_fortuneZhLabel setNumberOfLines:2];
    r65 = [self->_fortuneContainer addSubview:self->_fortuneZhLabel];
    r66 = [[UILabel alloc] init];
    self->_fortuneEnLabel = r66;
    r67 = [UIFont italicSystemFontOfSize:self->_fortuneZhLabel];
    r68 = [self->_fortuneEnLabel setFont:r67];
    r69 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r70 = [self->_fortuneEnLabel setTextColor:r69];
    r71 = [self->_fortuneEnLabel setLineBreakMode:4];
    [self->_fortuneContainer addSubview:self->_fortuneEnLabel];
    return;
}

// [0x12edcc..0x12f15c]
- (void)setupStyleDMoodRadio {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal v3;
    r1 = [[UIView alloc] init];
    self->_moodContainer = r1;
    r2 = [UIColor clearColor];
    r3 = [self->_moodContainer setBackgroundColor:r2];
    r4 = [self->_coupleCard contentView];
    r5 = [(id)r4 addSubview:self->_moodContainer];
    r6 = CAGradientLayer.layer;
    self->_moodGlowLayer = r6;
    r7 = [self->_moodGlowLayer setType:(*kCAGradientLayerRadial)];
    r8 = [self->_moodGlowLayer setStartPoint:(*kCAGradientLayerRadial)];
    r9 = [self->_moodGlowLayer setEndPoint:(*kCAGradientLayerRadial)];
    r10 = [self->_moodContainer layer];
    r11 = [(id)r10 addSublayer:self->_moodGlowLayer];
    r12 = [[UILabel alloc] init];
    self->_moodEmojiTile = r12;
    r13 = [UIFont systemFontOfSize:23];
    r14 = [self->_moodEmojiTile setFont:r13];
    r15 = [self->_moodEmojiTile setTextAlignment:1];
    r16 = [UIColor colorWithDynamicProvider:__global_block_0x133bac];
    r17 = [self->_moodEmojiTile setBackgroundColor:r16];
    r18 = [self->_moodEmojiTile layer];
    r19 = [(id)r18 setCornerRadius:14];
    r20 = [self->_moodEmojiTile setClipsToBounds:1];
    r21 = [self->_moodEmojiTile layer];
    r22 = [(id)r21 setBorderWidth:14];
    r23 = [UIColor colorWithDynamicProvider:__global_block_0x133b6c];
    r24 = [(id)r23 CGColor];
    r25 = [self->_moodEmojiTile layer];
    r26 = [(id)r25 setBorderColor:r24];
    r27 = [self->_moodContainer addSubview:self->_moodEmojiTile];
    r28 = [[UILabel alloc] init];
    self->_moodTitleLabel = r28;
    r29 = [UIFont systemFontOfSize:self->_moodEmojiTile weight:v3];
    r30 = [self->_moodTitleLabel setFont:r29];
    r31 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r32 = [self->_moodTitleLabel setTextColor:r31];
    r33 = [self->_moodContainer addSubview:self->_moodTitleLabel];
    r34 = [[UILabel alloc] init];
    self->_moodSubLabel = r34;
    r35 = [UIFont systemFontOfSize:self->_moodTitleLabel weight:v3];
    r36 = [self->_moodSubLabel setFont:r35];
    r37 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r38 = [self->_moodSubLabel setTextColor:r37];
    r39 = [self->_moodContainer addSubview:self->_moodSubLabel];
    if (!4) goto label_0x12f058;

label_0x12f018: ;
    r40 = [[UIView alloc] init];
    r41 = [(id)r40 layer];
    r42 = [(id)r41 setCornerRadius:1.5];
    r43 = [self->_moodContainer addSubview:r40];
    r44 = [self->_eqBars addObject:r40];
    if ((4 - 1)) goto label_0x12f018;

label_0x12f058: ;

label_0x12f078: ;
    if (0 == 5) goto label_0x12f154;
    r45 = [UIButton buttonWithType:0];
    r46 = [(id)r45 setTag:0];
    r47 = [@[@"🎧 听歌", @"☕ 摸鱼", @"✨ 开心", @"🍜 干饭", @"🌙 想睡"] objectAtIndexedSubscript:0];
    r48 = [(id)r45 setTitle:r47 forState:0];
    r49 = [UIFont systemFontOfSize:r47 weight:0];
    r50 = [(id)r45 titleLabel];
    r51 = [(id)r50 setFont:r49];
    r52 = [(id)r45 layer];
    r53 = [(id)r52 setCornerRadius:11.5];
    r54 = [(id)r45 layer];
    r55 = [(id)r54 setBorderWidth:11.5];
    r56 = [(id)r45 addTarget:self action:@selector(handlePickMoodButton:) forControlEvents:64];
    r57 = [self->_moodContainer addSubview:r45];
    r58 = [self->_moodButtons addObject:r45];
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
    r1 = [[UIView alloc] init];
    self->_habitContainer = r1;
    r2 = [UIColor clearColor];
    r3 = [self->_habitContainer setBackgroundColor:r2];
    r4 = [self->_coupleCard contentView];
    r5 = [(id)r4 addSubview:self->_habitContainer];
    r6 = [[UIView alloc] init];
    self->_habitHeaderTapArea = r6;
    r7 = [UIColor clearColor];
    r8 = [self->_habitHeaderTapArea setBackgroundColor:r7];
    r9 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTapHabitTitle)];
    r10 = [self->_habitHeaderTapArea addGestureRecognizer:r9];
    r11 = [self->_habitContainer addSubview:self->_habitHeaderTapArea];
    r12 = [[UILabel alloc] init];
    self->_habitEmojiTile = r12;
    r13 = [UIFont systemFontOfSize:18];
    r14 = [self->_habitEmojiTile setFont:r13];
    r15 = [self->_habitEmojiTile setTextAlignment:1];
    r16 = [UIColor colorWithRed:1 green:@selector(handleTapHabitTitle) blue:v4 alpha:v5];
    r17 = [self->_habitEmojiTile setBackgroundColor:r16];
    r18 = [self->_habitEmojiTile layer];
    r19 = [(id)r18 setCornerRadius:11];
    r20 = [self->_habitEmojiTile setClipsToBounds:1];
    r21 = [self->_habitHeaderTapArea addSubview:self->_habitEmojiTile];
    r22 = [[UILabel alloc] init];
    self->_habitNameLabel = r22;
    r23 = [UIFont systemFontOfSize:self->_habitEmojiTile weight:@selector(handleTapHabitTitle)];
    r24 = [self->_habitNameLabel setFont:r23];
    r25 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r26 = [self->_habitNameLabel setTextColor:r25];
    r27 = [self->_habitHeaderTapArea addSubview:self->_habitNameLabel];
    r28 = [[UILabel alloc] init];
    self->_habitStreakLabel = r28;
    r29 = [UIFont systemFontOfSize:self->_habitNameLabel weight:@selector(handleTapHabitTitle)];
    r30 = [self->_habitStreakLabel setFont:r29];
    r31 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r32 = [self->_habitStreakLabel setTextColor:r31];
    r33 = [self->_habitHeaderTapArea addSubview:self->_habitStreakLabel];
    r34 = [UIButton buttonWithType:0];
    self->_habitCheckButton = r34;
    r35 = [UIFont systemFontOfSize:0 weight:@selector(handleTapHabitTitle)];
    r36 = [self->_habitCheckButton titleLabel];
    r37 = [(id)r36 setFont:r35];
    r38 = [self->_habitCheckButton layer];
    r39 = [(id)r38 setCornerRadius:15];
    r40 = [self->_habitCheckButton addTarget:self action:@selector(handleToggleHabitCheckIn) forControlEvents:64];
    r41 = [self->_habitContainer addSubview:self->_habitCheckButton];
    r42 = [[UILabel alloc] init];
    self->_habitStartAxisLabel = r42;
    r43 = [self->_habitStartAxisLabel setText:@"14 天前"];
    r44 = [UIFont systemFontOfSize:@"14 天前" weight:@selector(handleToggleHabitCheckIn)];
    r45 = [self->_habitStartAxisLabel setFont:r44];
    r46 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r47 = [self->_habitStartAxisLabel setTextColor:r46];
    r48 = [self->_habitContainer addSubview:self->_habitStartAxisLabel];
    r49 = [[UILabel alloc] init];
    self->_habitEndAxisLabel = r49;
    r50 = [self->_habitEndAxisLabel setText:@"今天"];
    r51 = [UIFont systemFontOfSize:@"今天" weight:@selector(handleToggleHabitCheckIn)];
    r52 = [self->_habitEndAxisLabel setFont:r51];
    r53 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r54 = [self->_habitEndAxisLabel setTextColor:r53];
    r55 = [self->_habitEndAxisLabel setTextAlignment:2];
    r56 = [self->_habitContainer addSubview:self->_habitEndAxisLabel];
    if (!14) goto label_0x12f4e4;
    r57 = [[UIView alloc] init];
    r58 = [(id)r57 layer];
    r59 = [(id)r58 setCornerRadius:5];
    r60 = [(id)r57 layer];
    r61 = [(id)r60 setBorderWidth:5];
    r62 = [self->_habitContainer addSubview:r57];
    r63 = [self->_habitDotViews addObject:r57];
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
    r1 = [[UIView alloc] init];
    self->_clockContainer = r1;
    r2 = [UIColor clearColor];
    r3 = [self->_clockContainer setBackgroundColor:r2];
    r4 = [self->_coupleCard contentView];
    r5 = [(id)r4 addSubview:self->_clockContainer];
    r6 = [self makeClockTileWithLabel:&(self->_coupleCard) split:(self + v9)];
    self->_hourTile = r6;
    r7 = [self makeClockTileWithLabel:(self + self->_hourTile) split:(self + v9)];
    self->_minTile = r7;
    r8 = [self->_clockContainer addSubview:self->_hourTile];
    r9 = [self->_clockContainer addSubview:self->_minTile];
    r10 = [[UILabel alloc] init];
    self->_colonLabel = r10;
    r11 = [self->_colonLabel setText:@":"];
    r12 = [UIFont monospacedDigitSystemFontOfSize:@":" weight:(self + v9)];
    r13 = [self->_colonLabel setFont:r12];
    r14 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r15 = [self->_colonLabel setTextColor:r14];
    r16 = [self->_colonLabel setTextAlignment:1];
    r17 = [self->_clockContainer addSubview:self->_colonLabel];
    r18 = [[UILabel alloc] init];
    self->_greetLabel = r18;
    r19 = [UIFont systemFontOfSize:self->_colonLabel weight:(self + v9)];
    r20 = [self->_greetLabel setFont:r19];
    r21 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r22 = [self->_greetLabel setTextColor:r21];
    r23 = [self->_clockContainer addSubview:self->_greetLabel];
    r24 = [[UILabel alloc] init];
    self->_clockDateLabel = r24;
    r25 = [UIFont systemFontOfSize:self->_greetLabel weight:(self + v9)];
    r26 = [self->_clockDateLabel setFont:r25];
    r27 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r28 = [self->_clockDateLabel setTextColor:r27];
    r29 = [self->_clockContainer addSubview:self->_clockDateLabel];
    r30 = [UIButton buttonWithType:0];
    self->_quickNoteButton = r30;
    r31 = [UIFont systemFontOfSize:0 weight:(self + v9)];
    r32 = [self->_quickNoteButton titleLabel];
    r33 = [(id)r32 setFont:r31];
    r34 = [self->_quickNoteButton titleLabel];
    r35 = [(id)r34 setLineBreakMode:4];
    r36 = [self->_quickNoteButton setContentHorizontalAlignment:1];
    r37 = [self->_quickNoteButton setContentEdgeInsets:1];
    r38 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r39 = [self->_quickNoteButton setTitleColor:r38 forState:0];
    r40 = [UIColor colorWithDynamicProvider:__global_block_0x133bac];
    r41 = [self->_quickNoteButton setBackgroundColor:r40];
    r42 = [self->_quickNoteButton layer];
    r43 = [(id)r42 setCornerRadius:11];
    r44 = [self->_quickNoteButton layer];
    r45 = [(id)r44 setBorderWidth:0.8];
    r46 = [UIColor colorWithDynamicProvider:__global_block_0x133b6c];
    r47 = [(id)r46 CGColor];
    r48 = [self->_quickNoteButton layer];
    r49 = [(id)r48 setBorderColor:r47];
    r50 = [self->_quickNoteButton addTarget:self action:@selector(handleTapQuickNote) forControlEvents:64];
    [self->_clockContainer addSubview:self->_quickNoteButton];
    return;
}

// [0x12f810..0x12f9a4]
- (id)makeClockTileWithLabel:(id *)label split:(id *)split {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = [[UIView alloc] init];
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x133bac];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:14];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerCurve:(*kCACornerCurveContinuous)];
    r8 = [(id)r1 layer];
    r9 = [(id)r8 setBorderWidth:0.9];
    r10 = [UIColor colorWithDynamicProvider:__global_block_0x133b6c];
    r11 = [(id)r10 CGColor];
    r12 = [(id)r1 layer];
    r13 = [(id)r12 setBorderColor:r11];
    r14 = [[UILabel alloc] init];
    r15 = [UIFont monospacedDigitSystemFontOfSize:r11 weight:split];
    r16 = [(id)r14 setFont:r15];
    r17 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r18 = [(id)r14 setTextColor:r17];
    r19 = [(id)r14 setTextAlignment:1];
    r20 = [(id)r1 addSubview:r14];
    r21 = [[UIView alloc] init];
    r22 = [UIColor colorWithWhite:r14 alpha:split];
    r23 = [(id)r21 setBackgroundColor:r22];
    r24 = [(id)r1 addSubview:r21];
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
    r1 = [[UIImageView alloc] init];
    r2 = [(id)r1 setContentMode:2];
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:30];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setBorderWidth:2];
    r8 = [UIColor colorWithWhite:1 alpha:v3];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setBorderColor:r9];
    r12 = [UIColor colorWithWhite:r9 alpha:v3];
    r13 = [(id)r1 setBackgroundColor:r12];
    r14 = [(id)r1 setUserInteractionEnabled:1];
    r15 = [(id)r1 setTag:tag];
    r16 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleAvatarTap:)];
    r17 = [(id)r1 addGestureRecognizer:r16];
    return r1;
}

// [0x12faac..0x12fb4c]
- (id)makeNameLabelWithTag:(NSInteger)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    r1 = [[UILabel alloc] init];
    r2 = [UIFont systemFontOfSize:tag weight:v3];
    r3 = [(id)r1 setFont:r2];
    r4 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r5 = [(id)r1 setTextColor:r4];
    r6 = [(id)r1 setTextAlignment:1];
    r7 = [(id)r1 setLineBreakMode:4];
    r8 = [(id)r1 setUserInteractionEnabled:1];
    r9 = [(id)r1 setTag:tag];
    r10 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleNameTap:)];
    r11 = [(id)r1 addGestureRecognizer:r10];
    return r1;
}

// [0x12fb4c..0x12fbc0]
- (void)handleAvatarTap:(id)handleAvatarTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self onTapCoupleAvatar];
    if (!r1) goto label_0x12fbb4;
    r2 = [self onTapCoupleAvatar];
    r3 = handleAvatarTap.view;
    r4 = [(id)r3 tag];
    r5 = (r2[0x10])(r2, (r4 == 0), handleAvatarTap);

label_0x12fbb4: ;
    return;
}

// [0x12fbc0..0x12fc64]
- (void)handleNameTap:(id)handleNameTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self onTapCoupleName];
    if (!r1) goto label_0x12fc28;
    r2 = [self onTapCoupleName];
    r3 = handleNameTap.view;
    r4 = [(id)r3 tag];
    r5 = (r2[0x10])(r2, (r4 == 0), handleNameTap);
    goto label_0x12fc54;

label_0x12fc28: ;
    r6 = [(id)r2 onTapCoupleInfo];
    if (!r6) goto label_0x12fc58;
    r7 = [(id)r2 onTapCoupleInfo];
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
    r2 = [self onRequestEditor];
    if (!r2) goto label_0x12fca8;
    r3 = [self onRequestEditor];
    (r3[0x10])(r3, 0);
    return;
    goto label_0x12fcd4;

label_0x12fca8: ;
    r4 = [(id)r3 onTapCoupleInfo];
    if (!r4) goto label_0x12fce0;
    r5 = [(id)r3 onTapCoupleInfo];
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
    r1 = [self onTapCoupleInfo];
    if (!r1) goto label_0x12fd2c;
    r2 = [self onTapCoupleInfo];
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
    r2 = [UIView transitionWithView:self->_timeContainer duration:0x500000 options:&local_0x8 animations:0 completion:v6];
    return;
}

// [0x12fda4..0x12fe18]
- (void)handleNextFortune {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v6;
    r1 = hook_or_fn_0x133c74(self);
    self->_fortuneIndex = (self->_fortuneIndex + 1);
    r2 = [UIView transitionWithView:self->_fortuneContainer duration:0x500000 options:&local_0x8 animations:0 completion:v6];
    return;
}

// [0x12fe18..0x12fe7c]
- (void)handleLongPressFortune:(id)handleLongPressFortune {
    DYVal r1, r2, r3, r4, r5;
    r1 = [handleLongPressFortune state];
    if (r1 != 1) goto label_0x12fe74;
    r2 = hook_or_fn_0x133c74(r1, handleLongPressFortune);
    r3 = [self onRequestEditor];
    if (!r3) goto label_0x12fe74;
    r4 = [self onRequestEditor];
    r5 = (r4[0x10])(r4, 1, handleLongPressFortune);
    return;

label_0x12fe74: ;
    return;
}

// [0x12fe7c..0x12fecc]
- (void)handlePickMoodButton:(id)handlePickMoodButton {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x133c74(handlePickMoodButton, handlePickMoodButton);
    r2 = [handlePickMoodButton tag];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 setMoodRadioIndex:r2];
    [self refreshMoodValues];
    return;
}

// [0x12fecc..0x12ff24]
- (void)handleTapHabitTitle {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x133c74(self);
    r2 = [self onRequestEditor];
    if (!r2) goto label_0x12ff1c;
    r3 = [self onRequestEditor];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 toggleHabitCheckInToday];
    r3 = [[UINotificationFeedbackGenerator alloc] init];
    r4 = [(id)r3 notificationOccurred:v2];
    r5 = [self refreshHabitValues];
    r6 = [self->_habitDotViews lastObject];
    if (!r6) goto label_0x130008;
    r7 = DY_SDK_CALL(CGAffineTransformMakeScale, r6);
    r8 = [(id)r6 setTransform:&local_0x30];
    r9 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x130008: ;
    return;
}

// [0x130020..0x130078]
- (void)handleTapQuickNote {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x133c74(self);
    r2 = [self onRequestEditor];
    if (!r2) goto label_0x130070;
    r3 = [self onRequestEditor];
    r4 = (r3[0x10])(r3, 3);
    return;

label_0x130070: ;
    return;
}

// [0x130078..0x1300ac]
- (void)didMoveToWindow {
    DYVal r1, r2;
    r1 = [super didMoveToWindow];
    r2 = [self syncLiveAnimationsAndTimer];
    return;
}

// [0x1300ac..0x1300e0]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2;
    r1 = [super setHidden:hidden];
    r2 = [self syncLiveAnimationsAndTimer];
    return;
}

// [0x1300e0..0x1300f0]
- (void)setCardVisibleOnScreen:(BOOL)cardVisibleOnScreen {
    self->_visibleOnScreen = cardVisibleOnScreen;
    [self syncLiveAnimationsAndTimer];
    return;
}

// [0x1300f0..0x1303ac]
- (void)syncLiveAnimationsAndTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28, local_0x30, local_0x78;
    DYVal stack_chk_guard, v4, v8;
    if (self->_visibleOnScreen != 1) goto label_0x130170;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x130170;
    r2 = [self->_coupleCard isHidden];
    if ((r2 & 1)) goto label_0x130170;
    r3 = [self window];
    if (!r3) goto label_0x130170;
    if (self->_activeStyle != 3) goto label_0x130388;
    r4 = [self startEqAnimations];
    goto label_0x1301ec;

label_0x130170: ;
    r5 = [self->_eqBars countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r5) goto label_0x1301e0;

label_0x13019c: ;
    if ((*v8) == (*0)) goto label_0x1301ac;
    r6 = DY_SDK_CALL(objc_enumerationMutation, self->_eqBars);

label_0x1301ac: ;
    r7 = [v8[0] layer];
    r8 = [(id)r7 removeAllAnimations];
    if ((0 + 1) < r5) goto label_0x1301a0;
    r9 = [self->_eqBars countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r9) goto label_0x13019c;
    if (!0) goto label_0x1302b8;

label_0x1301ec: ;
    r10 = [self->_colonLabel layer];
    if (!(self->_activeStyle == 5)) goto label_0x1302d8;
    r11 = [(id)r10 animationForKey:@"pulse"];
    if (!(r11 == 0)) goto label_0x1302e0;
    r12 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r13 = [(id)r12 setFromValue:@(0.88)];
    r14 = [(id)r12 setToValue:@(0.22)];
    r15 = [(id)r12 setDuration:@(0.22)];
    r16 = [(id)r12 setAutoreverses:1];
    r17 = [(id)r12 setRepeatCount:1];
    r18 = [self->_colonLabel layer];
    r19 = [(id)r18 addAnimation:r12 forKey:@"pulse"];
    goto label_0x1302dc;

label_0x1302b8: ;
    r20 = [self[(r11 == 0)[0xf7c]] layer];
    r21 = [(id)r20 removeAllAnimations];
    goto label_0x130358;
    r22 = [(id)r20 removeAllAnimations];

label_0x1302e0: ;
    if (self->_activeStyle != 5) goto label_0x130358;
    if (self->_liveTimer) goto label_0x130378;
    *&local_0x28 = /* weak */ self;
    r23 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    self->_liveTimer = r23;
    goto label_0x130378;

label_0x130358: ;
    if (!self->_liveTimer) goto label_0x130378;
    r24 = [self->_liveTimer invalidate];
    self->_liveTimer = 0;
    if ((*stack_chk_guard) != 0x87d000) goto label_0x130390;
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
    r1 = [self->_liveTimer invalidate];
    self->_liveTimer = 0;
    r2 = [self->_eqBars countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x130438;

label_0x1303fc: ;
    if ((*v8) == (*0)) goto label_0x13040c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, self->_eqBars);
    r4 = [(*v8)[0] layer];
    r5 = [(id)r4 removeAllAnimations];
    if ((0 + 1) < r2) goto label_0x130400;
    r6 = [self->_eqBars countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x1303fc;
    r7 = [self->_colonLabel layer];
    r8 = [(id)r7 removeAllAnimations];
    if ((*stack_chk_guard) != 0) goto label_0x130470;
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
    r1 = [self->_eqBars count];
    if (0 >= r1) goto label_0x130594;
    r2 = [self->_eqBars objectAtIndexedSubscript:0];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 animationForKey:@"eq"];
    if (r4) goto label_0x130588;
    r5 = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.y"];
    r6 = [(id)r5 setValues:@[@(0.35), @(1.0), @(0.52), @(0.88), @(0.35)]];
    r7 = [@[@(0.72), @(0.58), @(0.84), @(0.64)] objectAtIndexedSubscript:0];
    r8 = [(id)r7 doubleValue];
    r9 = [(id)r5 setDuration:0];
    r10 = [(id)r5 setRepeatCount:0];
    r11 = DY_SDK_CALL(CACurrentMediaTime, r10, 0);
    r12 = [(id)r5 setBeginTime:0];
    r13 = [(id)r2 layer];
    r14 = [(id)r13 addAnimation:r5 forKey:@"eq"];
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
    r1 = [self cardInstanceId];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x1305d4;
    goto label_0x130600;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 showCoupleCard];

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
    r1 = [TKKSConfig shared];
    r2 = [self cardInstanceId];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x13067c;
    r4 = [self instanceConfig];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x130684;
    r6 = [self instanceConfig];
    goto label_0x130688;

label_0x13067c: ;
    goto label_0x13068c;

label_0x130684: ;
    r7 = [self cardInstanceId];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x1306b0;
    goto label_0x1306bc;

label_0x1306b0: ;
    r9 = [(id)r1 showCoupleCard];

label_0x1306bc: ;
    r10 = [self->_coupleCard setHidden:v2];
    r11 = [0 objectForKeyedSubscript:@"style"];
    if (!r11) goto label_0x130714;
    r12 = [0 objectForKeyedSubscript:@"style"];
    r13 = [(id)r12 integerValue];
    self->_activeStyle = r13;
    goto label_0x130720;

label_0x130714: ;
    r14 = [(id)r1 boardCardStyle];
    self->_activeStyle = r14;
    r15 = [self->_bondContainer setHidden:((*&(self->_activeStyle)) != 0)];
    r16 = [self->_timeContainer setHidden:((*&(self->_activeStyle)) != 1)];
    r17 = [self->_fortuneContainer setHidden:((*&(self->_activeStyle)) != 2)];
    r18 = [self->_moodContainer setHidden:((*&(self->_activeStyle)) != 3)];
    r19 = [self->_habitContainer setHidden:((*&(self->_activeStyle)) != 4)];
    r20 = [self->_clockContainer setHidden:((*&(self->_activeStyle)) != 5)];
    r21 = [self refreshBondValues];
    r22 = [self refreshTimeCapsuleValues];
    r23 = [self refreshFortuneValues];
    r24 = [self refreshMoodValues];
    r25 = [self refreshHabitValues];
    r26 = [self refreshClockValues];
    r27 = [self syncLiveAnimationsAndTimer];
    r28 = [self setNeedsLayout];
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
    r1 = [TKKSConfig shared];
    r2 = [self cardInstanceId];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x13085c;
    r4 = [self instanceConfig];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x130864;
    r6 = [self instanceConfig];
    goto label_0x130868;

label_0x13085c: ;
    goto label_0x13086c;

label_0x130864: ;
    r7 = [0 objectForKeyedSubscript:@"leftName"];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"leftName");
    if (!(r9 & 1)) goto label_0x1308cc;
    r10 = [0 objectForKeyedSubscript:@"leftName"];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x1308cc;
    r12 = [0 objectForKeyedSubscript:@"leftName"];
    goto label_0x1308e8;

label_0x1308cc: ;
    r13 = [(id)r1 coupleLeftName];

label_0x1308e8: ;
    r14 = [self->_leftNameLabel setText:r13];
    if (1) goto label_0x130a7c;
    if (0) goto label_0x130a84;

label_0x130900: ;
    if (!(r9 & 1)) goto label_0x130908;
    r15 = [0 objectForKeyedSubscript:@"rightName"];
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"rightName");
    if (!(r17 & 1)) goto label_0x130964;
    r18 = [0 objectForKeyedSubscript:@"rightName"];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x130964;
    r20 = [0 objectForKeyedSubscript:@"rightName"];
    goto label_0x130980;

label_0x130964: ;
    r21 = [(id)r1 coupleRightName];

label_0x130980: ;
    r22 = [self->_rightNameLabel setText:r21];
    if (1) goto label_0x130a90;
    if (0) goto label_0x130a98;

label_0x130998: ;
    if (!(r17 & 1)) goto label_0x1309a0;
    r23 = [0 objectForKeyedSubscript:@"bondLabel"];
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, @"bondLabel");
    if (!(r25 & 1)) goto label_0x1309f8;
    r26 = [0 objectForKeyedSubscript:@"bondLabel"];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x1309f8;
    r28 = [0 objectForKeyedSubscript:@"bondLabel"];
    goto label_0x130a10;

label_0x1309f8: ;
    r29 = [(id)r1 coupleBondLabel];
    if (!(r25 & 1)) goto label_0x130a14;
    r30 = [self->_bondTagButton setTitle:r29 forState:0];
    r31 = [self cardInstanceId];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x130aa4;
    r33 = [self cardInstanceId];
    r34 = [NSString stringWithFormat:@"%@_couple_left"];
    goto label_0x130aac;
    if (!r34) goto label_0x130900;
    if ((NSString & 1)) goto label_0x130904;
    goto label_0x130908;
    if (!r34) goto label_0x130998;
    if ((NSString & 1)) goto label_0x13099c;
    goto label_0x1309a0;

label_0x130aa4: ;

label_0x130aac: ;
    r35 = [self cardInstanceId];
    r36 = [(id)r35 length];
    if (!r36) goto label_0x130b04;
    r37 = [self cardInstanceId];
    r38 = [NSString stringWithFormat:@"%@_couple_right"];
    goto label_0x130b0c;

label_0x130b04: ;
    r39 = [(id)r1 namedImageForKey:@"couple_left"];
    if (!r39) goto label_0x130b34;
    goto label_0x130b74;

label_0x130b34: ;
    r40 = [self cardInstanceId];
    r41 = [(id)r40 length];
    if (!r41) goto label_0x130b54;
    goto label_0x130b70;

label_0x130b54: ;
    r42 = [(id)r1 namedImageForKey:@"couple_left"];
    r43 = [(id)r1 namedImageForKey:@"couple_right"];
    if (!r43) goto label_0x130ba0;
    goto label_0x130be0;

label_0x130ba0: ;
    r44 = [self cardInstanceId];
    r45 = [(id)r44 length];
    if (!r45) goto label_0x130bc0;
    goto label_0x130bdc;

label_0x130bc0: ;
    r46 = [(id)r1 namedImageForKey:@"couple_right"];
    if (r42) goto label_0x130c10;
    r47 = [TKKSImageLoader pastelArtworkForIndex:1 size:v3];

label_0x130c10: ;
    r48 = [self->_leftAvatar setImage:r47];
    if (r42) goto label_0x130c28;

label_0x130c28: ;
    if (r46) goto label_0x130c54;
    r49 = [TKKSImageLoader pastelArtworkForIndex:4 size:v3];

label_0x130c54: ;
    r50 = [self->_rightAvatar setImage:r49];
    if (r46) goto label_0x130c70;
    r51 = [0 objectForKeyedSubscript:@"startDate"];
    r52 = [NSString class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r52, @"startDate");
    if (!(r53 & 1)) goto label_0x130cc8;
    r54 = [0 objectForKeyedSubscript:@"startDate"];
    r55 = [(id)r54 length];
    if (!r55) goto label_0x130cc8;
    r56 = [0 objectForKeyedSubscript:@"startDate"];
    goto label_0x130ce0;

label_0x130cc8: ;
    r57 = [(id)r1 coupleStartDate];
    if (!(r53 & 1)) goto label_0x130ce4;
    r58 = [(id)r1 daysSinceCoupleStart];
    if (!0) goto label_0x130d64;
    r59 = [(id)r57 length];
    if (!r59) goto label_0x130d64;
    r60 = [[NSDateFormatter alloc] init];
    r61 = [(id)r60 setDateFormat:@"yyyy-MM-dd"];
    r62 = [(id)r60 dateFromString:r57];
    if (!r62) goto label_0x130d5c;
    r63 = [NSDate date];
    r64 = [(id)r63 timeIntervalSinceDate:r62];

label_0x130d64: ;
    r65 = [NSString stringWithFormat:@"%ld 天"];
    r66 = [self->_daysLabel setText:r65];
    r67 = [NSString stringWithFormat:@"始于 %@"];
    r68 = [self->_startDateLabel setText:r67];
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
    r1 = [NSDate date];
    r2 = [NSCalendar currentCalendar];
    r3 = [(id)r2 components:612 fromDate:r1];
    r4 = [(id)r3 hour];
    r5 = [(id)r3 minute];
    r6 = [(id)r3 weekday];
    if (r6 == 1) goto label_0x130e98;
    r7 = [(id)r3 weekday];

label_0x130e98: ;
    r8 = [(id)r2 ordinalityOfUnit:16 inUnit:4 forDate:r1];
    r9 = [(id)r2 rangeOfUnit:16 inUnit:4 forDate:r1];
    self->_dayProgressVal = d9;
    self->_weekProgressVal = ((d9 + d0) / 7);
    self->_yearProgressVal = d10;
    if (self->_timeShowRemainingMode != 1) goto label_0x130f9c;
    r10 = [self->_timeEyebrowLabel setText:@"REMAINING"];
    r11 = [NSString stringWithFormat:@"%ld 天"];
    r12 = [self->_timeBigLabel setText:r11];
    r13 = [(id)r3 year];
    goto label_0x131014;
    r14 = [(id)r3 year];
    r15 = [NSString stringWithFormat:@"%ld YEAR"];
    r16 = [self->_timeEyebrowLabel setText:r15];
    r17 = [NSString stringWithFormat:@"%.1f%%"];
    r18 = [self->_timeBigLabel setText:r17];

label_0x131014: ;
    r19 = [(id)v0 stringWithFormat:v2];
    r20 = [self->_timeSubLabel setText:r19];
    r21 = [NSString stringWithFormat:@"%.0f%%"];
    r22 = [self->_barPctLabels objectAtIndexedSubscript:0];
    r23 = [(id)r22 setText:r21];
    r24 = [NSString stringWithFormat:@"%.0f%%"];
    r25 = [self->_barPctLabels objectAtIndexedSubscript:1];
    r26 = [(id)r25 setText:r24];
    r27 = [NSString stringWithFormat:@"%.1f%%"];
    r28 = [self->_barPctLabels objectAtIndexedSubscript:2];
    r29 = [(id)r28 setText:r27];
    r30 = [self setNeedsLayout];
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
    r1 = [NSDate date];
    r2 = [[NSDateFormatter alloc] init];
    r3 = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    r4 = [(id)r2 setLocale:r3];
    r5 = [(id)r2 setDateFormat:@"MMM"];
    r6 = [(id)r2 stringFromDate:r1];
    r7 = [(id)r6 uppercaseString];
    r8 = [self->_stubMonthLabel setText:r7];
    r9 = [[NSDateFormatter alloc] init];
    r10 = [(id)r9 setDateFormat:@"dd"];
    r11 = [(id)r9 stringFromDate:r1];
    r12 = [self->_stubDayLabel setText:r11];
    r13 = [NSCalendar currentCalendar];
    r14 = [(id)r13 component:512 fromDate:r1];
    r15 = [@[@"星期日", @"星期一", @"星期二", @"星期三", @"星期四", @"星期五", @"星期六"] objectAtIndexedSubscript:(((((r14 > 1) ? r14 : (0 + 1)) < 7) ? ((r14 > 1) ? r14 : (0 + 1)) : 7) - 1)];
    r16 = [self->_stubWeekdayLabel setText:r15];
    r17 = [TKKSConfig shared];
    r18 = [(id)r17 dailyCustomQuote];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x1312e8;
    r20 = [self->_fortuneYiPill setText:@"  ✦ 我的日签  "];
    r21 = [self->_fortuneZhLabel setText:r18];
    r22 = [self->_fortuneEnLabel setText:@"长按修改或清空恢复每日签文"];
    r23 = [self setNeedsLayout];
    goto label_0x1313bc;

label_0x1312e8: ;
    r24 = [@[@[@"✦ 今日宜：放空听歌", @"风会吹散多余的情绪，留下的都是温柔。", @"Let the breeze carry away the noise."], @[@"✦ 今日宜：早点休息", @"慢慢来也没关系，你在走自己的时区。", @"You are right on time in your own timezone."], @[@"✦ 今日宜：喝杯热饮", @"把平凡的日子，过成闪闪发光的小收藏。", @"Collect small glowing moments every day."], @[@"✦ 今日宜：见想见的人", @"山海自有归期，风雨自有相逢。", @"Every path leads to a gentle reunion."], @[@"✦ 今日宜：去散散步", @"抬头看看云，今天也值得被温柔对待。", @"Look up at the clouds, today is kind."], @[@"✦ 今日宜：开心摸鱼", @"偶尔停下来充电，才能走更远的路。", @"Rest is part of the rhythm."], @[@"✦ 今日宜：拍张照片", @"生活是由无数个微小的美好拼成的画。", @"Life is a collage of tiny bright things."], @[@"✦ 今日宜：奖励自己", @"允许一切发生，也祝你今日顺遂自在。", @"May today unfold with quiet ease."]] count];
    r25 = [@[@[@"✦ 今日宜：放空听歌", @"风会吹散多余的情绪，留下的都是温柔。", @"Let the breeze carry away the noise."], @[@"✦ 今日宜：早点休息", @"慢慢来也没关系，你在走自己的时区。", @"You are right on time in your own timezone."], @[@"✦ 今日宜：喝杯热饮", @"把平凡的日子，过成闪闪发光的小收藏。", @"Collect small glowing moments every day."], @[@"✦ 今日宜：见想见的人", @"山海自有归期，风雨自有相逢。", @"Every path leads to a gentle reunion."], @[@"✦ 今日宜：去散散步", @"抬头看看云，今天也值得被温柔对待。", @"Look up at the clouds, today is kind."], @[@"✦ 今日宜：开心摸鱼", @"偶尔停下来充电，才能走更远的路。", @"Rest is part of the rhythm."], @[@"✦ 今日宜：拍张照片", @"生活是由无数个微小的美好拼成的画。", @"Life is a collage of tiny bright things."], @[@"✦ 今日宜：奖励自己", @"允许一切发生，也祝你今日顺遂自在。", @"May today unfold with quiet ease."]] objectAtIndexedSubscript:v2];
    r26 = [(id)r25 objectAtIndexedSubscript:0];
    r27 = [NSString stringWithFormat:@"  %@  "];
    r28 = [self->_fortuneYiPill setText:r27];
    r29 = [(id)r25 objectAtIndexedSubscript:1];
    r30 = [self->_fortuneZhLabel setText:r29];
    r31 = [(id)r25 objectAtIndexedSubscript:2];
    r32 = [self->_fortuneEnLabel setText:r31];
    r33 = [self setNeedsLayout];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 moodRadioIndex];
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xd8) count:4];
    r5 = [UIColor colorWithRed:(v29 - 0xb8) green:(v29 - 0xd8) blue:4 alpha:v5];
    r6 = [NSDictionary dictionaryWithObjects:(v29 - 0xf8) forKeys:&local_0x1c8 count:4];
    r7 = [UIColor colorWithRed:(v29 - 0xf8) green:&local_0x1c8 blue:4 alpha:v5];
    r8 = [NSDictionary dictionaryWithObjects:&local_0x1a8 forKeys:&local_0x188 count:4];
    r9 = [UIColor colorWithRed:&local_0x1a8 green:&local_0x188 blue:4 alpha:v5];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x168 forKeys:&local_0x148 count:4];
    r11 = [UIColor colorWithRed:&local_0x168 green:&local_0x148 blue:4 alpha:v5];
    r12 = [NSDictionary dictionaryWithObjects:&local_0x128 forKeys:&local_0x108 count:4];
    r13 = [NSArray arrayWithObjects:(v29 - 0x98) count:5];
    r14 = [(id)r13 objectAtIndexedSubscript:((r2 < 4) ? r2 : 4)];
    r15 = [(id)r14 objectForKeyedSubscript:@"c"];
    r16 = [(id)r14 objectForKeyedSubscript:@"e"];
    r17 = [self->_moodEmojiTile setText:r16];
    r18 = [(id)r14 objectForKeyedSubscript:@"t"];
    r19 = [self->_moodTitleLabel setText:r18];
    r20 = [(id)r14 objectForKeyedSubscript:@"s"];
    r21 = [self->_moodSubLabel setText:r20];
    r22 = [(id)r15 colorWithAlphaComponent:r20];
    r23 = [(id)r22 CGColor];
    r24 = [(id)r15 colorWithAlphaComponent:r20];
    r25 = [(id)r24 CGColor];
    r26 = [NSArray arrayWithObjects:&local_0xf8 count:2];
    r27 = [self->_moodGlowLayer setColors:r26];
    r28 = [self->_eqBars countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r28) goto label_0x13188c;

label_0x131844: ;
    if ((*v8) == (*0)) goto label_0x131854;
    r29 = DY_SDK_CALL(objc_enumerationMutation, self->_eqBars);

label_0x131854: ;
    r30 = [(id)r15 colorWithAlphaComponent:v2];
    r31 = [v8[0] setBackgroundColor:r30];
    if ((0 + 1) < r28) goto label_0x131848;
    r32 = [self->_eqBars countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r32) goto label_0x131844;

label_0x1318bc: ;
    r33 = [self->_moodButtons count];
    if (0 >= r33) goto label_0x1319d0;
    r34 = [self->_moodButtons objectAtIndexedSubscript:0];
    if (r2 != 0) goto label_0x131944;
    r35 = [(id)r15 colorWithAlphaComponent:0];
    r36 = [(id)r34 setBackgroundColor:r35];
    r37 = [UIColor whiteColor];
    r38 = [(id)r34 setTitleColor:r37 forState:0];
    r39 = [UIColor colorWithWhite:r37 alpha:0];
    goto label_0x13199c;

label_0x131944: ;
    r40 = [UIColor colorWithDynamicProvider:__global_block_0x133bac];
    r41 = [(id)r34 setBackgroundColor:r40];
    r42 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r43 = [(id)r34 setTitleColor:r42 forState:0];
    r44 = [UIColor colorWithDynamicProvider:__global_block_0x133b6c];
    r45 = [(id)r44 CGColor];
    r46 = [(id)r34 layer];
    r47 = [(id)r46 setBorderColor:r45];
    goto label_0x1318bc;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1319f0;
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 habitEmoji];
    r3 = [self->_habitEmojiTile setText:r2];
    r4 = [(id)r1 habitTitle];
    r5 = [self->_habitNameLabel setText:r4];
    r6 = [(id)r1 isHabitCheckedInToday];
    r7 = [(id)r1 habitCurrentStreak];
    if (!r6) goto label_0x131b70;
    r8 = [NSString stringWithFormat:@"已连续打卡 %ld 天 · 今日达成 🎉"];
    r9 = [self->_habitStreakLabel setText:r8];
    r10 = [self->_habitCheckButton setTitle:@"✓ 已打卡" forState:0];
    r11 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r12 = [self->_habitCheckButton setTitleColor:r11 forState:0];
    r13 = [UIColor colorWithDynamicProvider:__global_block_0x133bac];
    r14 = [self->_habitCheckButton setBackgroundColor:r13];
    r15 = [self->_habitCheckButton layer];
    r16 = [(id)r15 setBorderWidth:0.9];
    r17 = [UIColor colorWithDynamicProvider:__global_block_0x133b6c];
    r18 = [(id)r17 CGColor];
    r19 = [self->_habitCheckButton layer];
    r20 = [(id)r19 setBorderColor:r18];
    goto label_0x131c40;

label_0x131b70: ;
    if (r17 < 1) goto label_0x131ba0;
    r21 = [NSString stringWithFormat:@"已连续打卡 %ld 天 · 点右侧点亮"];
    goto label_0x131ba8;

label_0x131ba0: ;

label_0x131ba8: ;
    r22 = [self->_habitStreakLabel setText:@"点右侧按钮开启连续打卡"];
    if (r17 < 1) goto label_0x131bc4;

label_0x131bc4: ;
    r23 = [self->_habitCheckButton setTitle:@"今日打卡" forState:0];
    r24 = [UIColor whiteColor];
    r25 = [self->_habitCheckButton setTitleColor:r24 forState:0];
    r26 = [UIColor colorWithRed:r24 green:0 blue:v4 alpha:v5];
    r27 = [self->_habitCheckButton setBackgroundColor:r26];
    r28 = [self->_habitCheckButton layer];
    r29 = [(id)r28 setBorderWidth:0.0];
    r30 = [(id)r1 habitLast14DaysStates];
    r31 = [self->_habitDotViews count];
    if (0 >= r31) goto label_0x131dcc;
    r32 = [(id)r30 count];
    if (0 >= r32) goto label_0x131dcc;
    r33 = [self->_habitDotViews objectAtIndexedSubscript:0];
    r34 = [(id)r30 objectAtIndexedSubscript:0];
    r35 = [(id)r34 boolValue];
    if (!r35) goto label_0x131d24;
    r36 = [UIColor colorWithRed:0 green:0 blue:v4 alpha:v5];
    r37 = [(id)r33 setBackgroundColor:r36];
    goto label_0x131d68;

label_0x131d24: ;
    r38 = [(id)v0 colorWithDynamicProvider:__global_block_0x133afc];
    r39 = [(id)r33 setBackgroundColor:r38];
    if (0 != 13) goto label_0x131d60;
    r40 = [UIColor colorWithRed:r38 green:v3 blue:v4 alpha:v5];
    goto label_0x131d74;

label_0x131d60: ;

label_0x131d68: ;
    r41 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r42 = [(id)r41 CGColor];
    r43 = [(id)r33 layer];
    r44 = [(id)r43 setBorderColor:r42];
    r45 = [(id)r33 layer];
    r46 = [(id)r45 setBorderWidth:d0];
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
    r1 = [NSDate date];
    r2 = [NSCalendar currentCalendar];
    r3 = [(id)r2 components:632 fromDate:r1];
    r4 = [(id)r3 hour];
    r5 = [NSString stringWithFormat:@"%02ld"];
    r6 = [self->_hourLabel setText:r5];
    r7 = [(id)r3 minute];
    r8 = [NSString stringWithFormat:@"%02ld"];
    r9 = [self->_minLabel setText:r8];
    r10 = [(id)r3 hour];
    if (r10 >= 6) goto label_0x131ec8;
    goto label_0x131f14;
    r11 = [(id)r3 hour];
    if (r11 >= 11) goto label_0x131ee0;
    goto label_0x131f14;
    r12 = [(id)r3 hour];
    if (r12 >= 14) goto label_0x131ef8;
    goto label_0x131f14;
    r13 = [(id)r3 hour];

label_0x131f14: ;
    r14 = [self->_greetLabel setText:v2];
    r15 = [(id)r3 weekday];
    r16 = [@[@"星期日", @"星期一", @"星期二", @"星期三", @"星期四", @"星期五", @"星期六"] objectAtIndexedSubscript:(((((r15 > 1) ? r15 : (0 + 1)) < 7) ? ((r15 > 1) ? r15 : (0 + 1)) : 7) - 1)];
    r17 = [(id)r3 month];
    r18 = [(id)r3 day];
    r19 = [NSString stringWithFormat:@"%ld 月 %ld 日 · %@"];
    r20 = [self->_clockDateLabel setText:r19];
    r21 = [TKKSConfig shared];
    r22 = [(id)r21 quickNoteText];
    r23 = [NSString stringWithFormat:@"📌 %@"];
    r24 = [self->_quickNoteButton setTitle:r23 forState:0];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 ls 0.0) goto label_0x1320f8;
    r3 = [self->_coupleCard isHidden];
    if ((r3 & 1)) goto label_0x1320f8;
    r4 = [self->_coupleCard setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r5 = [self->_coupleCard bounds];
    r6 = [self->_bondContainer setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r7 = [self->_timeContainer setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r8 = [self->_fortuneContainer setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r9 = [self->_moodContainer setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r10 = [self->_habitContainer setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r11 = [self->_clockContainer setFrame:CGRectMake(16, 0.0, (d8 + -32), 126)];
    r12 = [self layoutStyleAInSize:v2];
    r13 = [self layoutStyleBInSize:v2];
    r14 = [self layoutStyleCInSize:v2];
    r15 = [self layoutStyleDInSize:v2];
    r16 = [self layoutStyleEInSize:v2];
    r17 = [self layoutStyleFInSize:v2];

label_0x1320f8: ;
    return;
}

// [0x132100..0x13226c]
- (void)layoutStyleAInSize:(CGSize)layoutStyleAInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self->_leftRingHost setFrame:CGRectMake(24, 18, d2, d3)];
    r2 = [self->_leftRingHost bounds];
    r3 = [self->_leftRingGrad setFrame:CGRectMake(24, 18, d2, d3)];
    r4 = [self->_leftRingHost bounds];
    r5 = DY_SDK_CALL(CGRectInset, r4, v30, layoutStyleAInSize);
    r6 = [self->_leftAvatar setFrame:CGRectMake(24, 18, d2, d3)];
    r7 = [self->_rightRingHost setFrame:CGRectMake(((d8 + -24) + -66), 18, d2, d3)];
    r8 = [self->_rightRingHost bounds];
    r9 = [self->_rightRingGrad setFrame:CGRectMake(((d8 + -24) + -66), 18, d2, d3)];
    r10 = [self->_rightRingHost bounds];
    r11 = DY_SDK_CALL(CGRectInset, r10, v30, layoutStyleAInSize);
    r12 = [self->_rightAvatar setFrame:CGRectMake(((d8 + -24) + -66), 18, d2, d3)];
    r13 = [self->_leftNameLabel setFrame:CGRectMake(10, 18, d2, 18)];
    r14 = [self->_rightNameLabel setFrame:CGRectMake((d8 + -104), 18, d2, 18)];
    r15 = [self->_bondTagButton sizeThatFits:layoutStyleAInSize];
    r16 = [self->_bondTagButton setFrame:CGRectMake((d8 - d2), 21, d2, 21)];
    r17 = [self->_centerTapArea setFrame:CGRectMake((d8 - d2), 46, d2, 64)];
    r18 = [self->_daysLabel setFrame:CGRectMake(0.0, 4, d2, 26)];
    [self->_startDateLabel setFrame:CGRectMake(0.0, 34, d2, 18)];
    return;
}

// [0x13226c..0x1324bc]
- (void)layoutStyleBInSize:(CGSize)layoutStyleBInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = [self->_timeEyebrowLabel setFrame:CGRectMake(18, 26, 94, 14)];
    r2 = [self->_timeBigLabel setFrame:CGRectMake(18, 43, 94, 34)];
    r3 = [self->_timeSubLabel setFrame:CGRectMake(18, 81, 94, 16)];
    r4 = [self->_timeDivider setFrame:CGRectMake(126, 18, 0.8, (d8 + -36))];
    r5 = [self->_timeDivider frame];
    r6 = DY_SDK_CALL(CGRectGetMaxX, r5, v30, layoutStyleBInSize);

label_0x1323a0: ;
    if (0 == 3) goto label_0x132490;
    r7 = [self->_barNameLabels objectAtIndexedSubscript:0];
    r8 = [(id)r7 setFrame:CGRectMake(d0, d1, d2, 14)];
    r9 = [self->_barPctLabels objectAtIndexedSubscript:0];
    r10 = [(id)r9 setFrame:CGRectMake(d0, d1, d2, 14)];
    r11 = [self->_barTracks objectAtIndexedSubscript:0];
    r12 = [(id)r11 setFrame:CGRectMake(18, d1, d2, 7)];
    r13 = [CATransaction begin];
    r14 = [CATransaction setDisableActions:1];
    r15 = [self->_barFillLayers objectAtIndexedSubscript:0];
    r16 = [(id)r15 setFrame:CGRectMake(0.0, 0.0, d2, 7)];
    r17 = [CATransaction commit];
    goto label_0x1323a0;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1324b8;
    return;

label_0x1324b8: ;

label_0x132490: ;
    return;
}

// [0x1324bc..0x132640]
- (void)layoutStyleCInSize:(CGSize)layoutStyleCInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0, d9 = 0.0;
    r1 = [self->_stubMonthLabel setFrame:CGRectMake(10, 26, d2, 15)];
    r2 = [self->_stubDayLabel setFrame:CGRectMake(10, 26, d2, 34)];
    r3 = [self->_stubWeekdayLabel setFrame:CGRectMake(10, 26, d2, 16)];
    r4 = [UIBezierPath bezierPath];
    r5 = [(id)r4 moveToPoint:layoutStyleCInSize];
    r6 = [(id)r4 addLineToPoint:layoutStyleCInSize];
    r7 = [(id)r4 CGPath];
    r8 = [self->_stubDashLayer setPath:r7];
    r9 = [self->_fortuneYiPill sizeThatFits:r7];
    r10 = [self->_fortuneYiPill setFrame:CGRectMake((d9 + -60), 16, 86, 20)];
    r11 = [self->_fortuneHintLabel setFrame:CGRectMake(((d9 + 98) + -64), 18, 64, 16)];
    r12 = [self->_fortuneZhLabel setFrame:CGRectMake(((d9 + 98) + -64), 44, 64, 16)];
    r13 = [self->_fortuneEnLabel setFrame:CGRectMake(((d9 + 98) + -64), 92, 64, 16)];
    return;
}

// [0x132640..0x132844]
- (void)layoutStyleDInSize:(CGSize)layoutStyleDInSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    r3 = [self->_moodGlowLayer setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r4 = [CATransaction commit];
    r5 = [self->_moodEmojiTile setFrame:CGRectMake(16, 16, 44, d3)];
    r6 = [self->_moodTitleLabel setFrame:CGRectMake((d8 + -122), 18, 44, 21)];
    r7 = [self->_moodSubLabel setFrame:CGRectMake((d8 + -122), 41, 44, 16)];
    r8 = [self->_eqBars count];
    if (0 >= r8) goto label_0x1327bc;
    r9 = [self->_eqBars objectAtIndexedSubscript:0];
    r10 = [(id)r9 setBounds:0];
    r11 = [self->_eqBars objectAtIndexedSubscript:0];
    r12 = [(id)r11 layer];
    r13 = [(id)r12 setAnchorPoint:0];
    r14 = [self->_eqBars objectAtIndexedSubscript:0];
    r15 = [(id)r14 layer];
    r16 = [(id)r15 setPosition:0];
    goto label_0x132710;

label_0x1327bc: ;
    r17 = [self->_moodButtons count];
    if (0 >= r17) goto label_0x132830;
    r18 = [self->_moodButtons objectAtIndexedSubscript:0];
    r19 = [(id)r18 setFrame:CGRectMake(6, 76, d2, 34)];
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
    r1 = [self->_habitCheckButton setFrame:CGRectMake(((d8 + -16) + -78), 18, 78, 30)];
    r2 = [self->_habitHeaderTapArea setFrame:CGRectMake(16, 14, 78, 44)];
    r3 = [self->_habitEmojiTile setFrame:CGRectMake(0.0, 4, 36, 44)];
    r4 = [self->_habitHeaderTapArea bounds];
    r5 = [self->_habitNameLabel setFrame:CGRectMake((36 + -46), 4, 36, 19)];
    r6 = [self->_habitStreakLabel setFrame:CGRectMake((36 + -46), 24, 36, 16)];
    r7 = [self->_habitStartAxisLabel setFrame:CGRectMake(16, 24, 36, 13)];
    r8 = [self->_habitEndAxisLabel setFrame:CGRectMake((d8 + -76), 24, 36, 13)];
    r9 = [self->_habitDotViews count];
    if (0 >= r9) goto label_0x1329b8;
    r10 = [self->_habitDotViews objectAtIndexedSubscript:0];
    r11 = [(id)r10 setFrame:CGRectMake(5, -65, 36, 20)];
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
    r1 = [self->_hourTile setFrame:CGRectMake(16, 0.5, d2, d3)];
    r2 = [self->_hourTile bounds];
    r3 = [self->_hourLabel setFrame:CGRectMake(16, 0.5, d2, d3)];
    r4 = [self->_hourSplit setFrame:CGRectMake(4, 31, d2, d3)];
    r5 = [self->_colonLabel setFrame:CGRectMake(4, 31, 14, 58)];
    r6 = [self->_minTile setFrame:CGRectMake(76, 31, 14, 58)];
    r7 = [self->_minTile bounds];
    r8 = [self->_minLabel setFrame:CGRectMake(76, 31, 14, 58)];
    r9 = [self->_minSplit setFrame:CGRectMake(4, 31, 14, 58)];
    r10 = [self->_minTile frame];
    r11 = DY_SDK_CALL(CGRectGetMaxX, r10, v30, layoutStyleFInSize);
    r12 = [self->_greetLabel setFrame:CGRectMake(((d8 - (4 + 14)) + -16), 24, 14, 20)];
    r13 = [self->_clockDateLabel setFrame:CGRectMake(((d8 - (4 + 14)) + -16), 47, 14, 16)];
    [self->_quickNoteButton setFrame:CGRectMake(((d8 - (4 + 14)) + -16), 70, 14, 30)];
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

// [0x133940..0x133afc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
