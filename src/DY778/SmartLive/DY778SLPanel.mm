// ============================================================================
//  DY778SLPanel.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLPanel : UIViewController
//  Layout    : Binary Class @ 0x886dd0 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 24 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSLayoutConstraint, NSNumber, UIButton, UIColor, UIFont, UIFontMetrics (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x360ae8..0x360b24] // Refs: NSNumber
DYVal hook_or_fn_0x360ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x360b10;
    r3 = [(id)arg0 boolValue];
    goto label_0x360b14;

label_0x360b10: ;
    return 0;

label_0x360b14: ;
    return (DYVal)DYVal();
}

// [0x361f20..0x361f94] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x361f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [UILabel new];
    r2 = [UIFont preferredFontForTextStyle:arg0];
    r3 = [(id)r1 setFont:r2];
    r4 = [(id)r1 setNumberOfLines:0];
    r5 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r6 = [(id)r1 setTextColor:arg1];
    return r1;
}

// [0x361f94..0x362324] // Refs: NSArray, NSLayoutConstraint, UIImage, UIImageView
DYVal hook_or_fn_0x361f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x98;
    DYVal stack_chk_guard, v30;
    r1 = [UIView new];
    r2 = [(id)arg2 colorWithAlphaComponent:arg2];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:14];
    r6 = [UIImage systemImageNamed:arg1];
    r7 = [[UIImageView alloc] initWithImage:r6];
    r8 = [(id)r7 setTintColor:arg2];
    r9 = [(id)r7 setContentMode:1];
    r10 = [(id)r7 setTranslatesAutoresizingMaskIntoConstraints:0];
    r11 = [(id)arg0 setTranslatesAutoresizingMaskIntoConstraints:0];
    r12 = [(id)r1 addSubview:r7];
    r13 = [(id)r1 addSubview:arg0];
    r14 = [(id)r7 leadingAnchor];
    r15 = [(id)r1 leadingAnchor];
    r16 = [(id)r14 constraintEqualToAnchor:r15 constant:v30];
    r17 = [(id)r7 topAnchor];
    r18 = [(id)r1 topAnchor];
    r19 = [(id)r17 constraintEqualToAnchor:r18 constant:v30];
    r20 = [(id)r7 widthAnchor];
    r21 = [(id)r20 constraintEqualToConstant:r18];
    r22 = [(id)r7 heightAnchor];
    r23 = [(id)r22 constraintEqualToConstant:r18];
    r24 = [(id)arg0 leadingAnchor];
    r25 = [(id)r7 trailingAnchor];
    r26 = [(id)r24 constraintEqualToAnchor:r25 constant:v30];
    r27 = [(id)arg0 trailingAnchor];
    r28 = [(id)r1 trailingAnchor];
    r29 = [(id)r27 constraintEqualToAnchor:r28 constant:v30];
    r30 = [(id)arg0 topAnchor];
    r31 = [(id)r1 topAnchor];
    r32 = [(id)r30 constraintEqualToAnchor:r31 constant:v30];
    r33 = [(id)arg0 bottomAnchor];
    r34 = [(id)r1 bottomAnchor];
    r35 = [(id)r33 constraintEqualToAnchor:r34 constant:v30];
    r36 = [(id)r1 heightAnchor];
    r37 = [(id)r36 constraintGreaterThanOrEqualToConstant:r34];
    r38 = [NSArray arrayWithObjects:&local_0x98 count:9];
    r39 = [NSLayoutConstraint activateConstraints:r38];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x362320;
    return r1;

label_0x362320: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLPanel

@implementation DY778SLPanel

// [0x360b24..0x3618e8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161;
    DYVal local_0x240, local_0x298, local_0x340;
    DYVal stack_chk_guard, v29, v3, v8;
    r1 = [super viewDidLoad];
    r2 = hook_or_fn_0x192208(r1, @selector(viewDidLoad));
    r3 = [self setOverrideUserInterfaceStyle:r2];
    r4 = [UIColor colorWithWhite:r2 alpha:v3];
    r5 = [self view];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [self view];
    r8 = [(id)r7 setAccessibilityViewIsModal:1];
    r9 = [UIView new];
    r10 = [(id)r9 setTranslatesAutoresizingMaskIntoConstraints:0];
    r11 = [DAITheme canvasBg];
    r12 = [(id)r9 setBackgroundColor:r11];
    r13 = [(id)r9 layer];
    r14 = [(id)r13 setCornerRadius:24];
    r15 = [(id)r9 layer];
    r16 = [(id)r15 setCornerCurve:(*kCACornerCurveContinuous)];
    r17 = [(id)r9 setClipsToBounds:1];
    r18 = [self view];
    r19 = [(id)r18 addSubview:r9];
    r20 = [UIScrollView new];
    r21 = [(id)r20 setTranslatesAutoresizingMaskIntoConstraints:0];
    r22 = [(id)r20 setAlwaysBounceVertical:0];
    r23 = [(id)r9 addSubview:r20];
    r24 = [UIStackView new];
    r25 = [(id)r24 setAxis:1];
    r26 = [(id)r24 setSpacing:1];
    r27 = [(id)r24 setTranslatesAutoresizingMaskIntoConstraints:0];
    r28 = [(id)r20 addSubview:r24];
    r29 = [UIColor secondaryLabelColor];
    r30 = hook_or_fn_0x361f20((*UIFontTextStyleSubheadline), r29, r24);
    self->_roomLabel = r30;
    r31 = [self->_roomLabel setTextAlignment:1];
    r32 = [UIColor labelColor];
    r33 = hook_or_fn_0x361f20((*UIFontTextStyleHeadline), r32, 1);
    self->_prizeLabel = r33;
    r34 = [self->_prizeLabel setTextAlignment:1];
    r35 = [self->_prizeLabel accessibilityTraits];
    r36 = [self->_prizeLabel setAccessibilityTraits:1];
    r37 = [UIColor systemOrangeColor];
    r38 = hook_or_fn_0x361f20((*UIFontTextStyleSubheadline), r37, 1);
    self->_infoLabel = r38;
    r39 = [self->_infoLabel setTextAlignment:1];
    r40 = [DAITheme monoAccentBg];
    r41 = hook_or_fn_0x361f20((*UIFontTextStyleTitle3), r40, 1);
    self->_clockLabel = r41;
    r42 = [self->_clockLabel setTextAlignment:1];
    r43 = [UIFontMetrics metricsForTextStyle:(*UIFontTextStyleTitle3)];
    r44 = [UIFont monospacedDigitSystemFontOfSize:(*UIFontTextStyleTitle3) weight:v3];
    r45 = [(id)r43 scaledFontForFont:r44 maximumPointSize:v3];
    r46 = [self->_clockLabel setFont:r45];
    r47 = [NSArray arrayWithObjects:&local_0x340 count:4];
    r48 = [(id)r47 countByEnumeratingWithState:&local_0x240 objects:(v29 - 0xf0) count:16];
    if (!r48) goto label_0x360ea8;

label_0x360e6c: ;

label_0x360e70: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x360e80;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x360e80: ;
    r50 = [(id)r24 addArrangedSubview:v8[0]];
    if ((0 + 1) < r48) goto label_0x360e70;
    r51 = [(id)r47 countByEnumeratingWithState:&local_0x240 objects:(v29 - 0xf0) count:16];
    if (r51) goto label_0x360e6c;
    r52 = [UIColor secondaryLabelColor];
    r53 = hook_or_fn_0x361f20((*UIFontTextStyleCaption1), r52, &local_0x240, (v29 - 0xf0));
    r54 = [(id)r53 setText:@"参与条件"];
    r55 = [(id)r53 accessibilityTraits];
    r56 = [(id)r53 setAccessibilityTraits:@"参与条件"];
    r57 = [(id)r24 addArrangedSubview:r53];
    r58 = [UIColor labelColor];
    r59 = hook_or_fn_0x361f20((*UIFontTextStyleSubheadline), r58, r53, (v29 - 0xf0));
    self->_conditionsLabel = r59;
    r60 = [UIColor systemBlueColor];
    r61 = hook_or_fn_0x361f94(self->_conditionsLabel, @"text.bubble", r60, (v29 - 0xf0));
    r62 = [(id)r24 addArrangedSubview:r61];
    r63 = [UIColor labelColor];
    r64 = hook_or_fn_0x361f20((*UIFontTextStyleSubheadline), r63, r61, (v29 - 0xf0));
    self->_stateLabel = r64;
    r65 = [DAITheme monoAccentBg];
    r66 = hook_or_fn_0x361f94(self->_stateLabel, @"clock", r65, (v29 - 0xf0));
    r67 = [(id)r66 subviews];
    r68 = [(id)r67 firstObject];
    self->_stateIcon = r68;
    r69 = [(id)r24 addArrangedSubview:r66];
    r70 = [UIColor secondaryLabelColor];
    r71 = hook_or_fn_0x361f20((*UIFontTextStyleFootnote), r70, r66, (v29 - 0xf0));
    r72 = [(id)r71 setText:@"关闭弹窗不影响自动参与。报名确认不代表中奖，开奖与领取请点按直播间原有福袋入口查看。"];
    r73 = [(id)r24 addArrangedSubview:r71];
    r74 = [UIButton buttonWithType:1];
    r75 = [(id)r74 setTranslatesAutoresizingMaskIntoConstraints:0];
    r76 = [UIImage systemImageNamed:@"xmark.circle.fill"];
    r77 = [(id)r74 setImage:r76 forState:0];
    r78 = [UIColor secondaryLabelColor];
    r79 = [(id)r74 setTintColor:r78];
    r80 = [(id)r74 setAccessibilityLabel:@"关闭超级福袋助手"];
    r81 = [(id)r74 addTarget:self action:@selector(close) forControlEvents:64];
    r82 = [(id)r9 addSubview:r74];
    r83 = [(id)r9 widthAnchor];
    r84 = [(id)r83 constraintEqualToConstant:r74];
    r85 = [(id)r84 setPriority:r74];
    r86 = [(id)r20 heightAnchor];
    r87 = [(id)r24 heightAnchor];
    r88 = [(id)r86 constraintEqualToAnchor:r87];
    r89 = [(id)r88 setPriority:r87];
    r90 = [(id)r9 widthAnchor];
    r91 = [self view];
    r92 = [(id)r91 safeAreaLayoutGuide];
    r93 = [(id)r92 widthAnchor];
    r94 = [(id)r90 constraintLessThanOrEqualToAnchor:r93 constant:@selector(close)];
    r95 = [(id)r9 centerXAnchor];
    r96 = [self view];
    r97 = [(id)r96 safeAreaLayoutGuide];
    r98 = [(id)r97 centerXAnchor];
    r99 = [(id)r95 constraintEqualToAnchor:r98];
    r100 = [(id)r9 centerYAnchor];
    r101 = [self view];
    r102 = [(id)r101 safeAreaLayoutGuide];
    r103 = [(id)r102 centerYAnchor];
    r104 = [(id)r100 constraintEqualToAnchor:r103];
    r105 = [(id)r9 topAnchor];
    r106 = [self view];
    r107 = [(id)r106 safeAreaLayoutGuide];
    r108 = [(id)r107 topAnchor];
    r109 = [(id)r105 constraintGreaterThanOrEqualToAnchor:r108 constant:@selector(close)];
    r110 = [(id)r9 bottomAnchor];
    r111 = [self view];
    r112 = [(id)r111 safeAreaLayoutGuide];
    r113 = [(id)r112 bottomAnchor];
    r114 = [(id)r110 constraintLessThanOrEqualToAnchor:r113 constant:@selector(close)];
    r115 = [(id)r20 topAnchor];
    r116 = [(id)r9 topAnchor];
    r117 = [(id)r115 constraintEqualToAnchor:r116 constant:@selector(close)];
    r118 = [(id)r20 leadingAnchor];
    r119 = [(id)r9 leadingAnchor];
    r120 = [(id)r118 constraintEqualToAnchor:r119 constant:@selector(close)];
    r121 = [(id)r20 trailingAnchor];
    r122 = [(id)r9 trailingAnchor];
    r123 = [(id)r121 constraintEqualToAnchor:r122 constant:@selector(close)];
    r124 = [(id)r20 heightAnchor];
    r125 = [(id)r124 constraintGreaterThanOrEqualToConstant:r122];
    r126 = [(id)r24 topAnchor];
    r127 = [(id)r20 contentLayoutGuide];
    r128 = [(id)r127 topAnchor];
    r129 = [(id)r126 constraintEqualToAnchor:r128];
    r130 = [(id)r24 bottomAnchor];
    r131 = [(id)r20 contentLayoutGuide];
    r132 = [(id)r131 bottomAnchor];
    r133 = [(id)r130 constraintEqualToAnchor:r132];
    r134 = [(id)r24 leadingAnchor];
    r135 = [(id)r20 contentLayoutGuide];
    r136 = [(id)r135 leadingAnchor];
    r137 = [(id)r134 constraintEqualToAnchor:r136];
    r138 = [(id)r24 trailingAnchor];
    r139 = [(id)r20 contentLayoutGuide];
    r140 = [(id)r139 trailingAnchor];
    r141 = [(id)r138 constraintEqualToAnchor:r140];
    r142 = [(id)r24 widthAnchor];
    r143 = [(id)r20 frameLayoutGuide];
    r144 = [(id)r143 widthAnchor];
    r145 = [(id)r142 constraintEqualToAnchor:r144];
    r146 = [(id)r20 bottomAnchor];
    r147 = [(id)r9 bottomAnchor];
    r148 = [(id)r146 constraintEqualToAnchor:r147 constant:@selector(close)];
    r149 = [(id)r74 topAnchor];
    r150 = [(id)r9 topAnchor];
    r151 = [(id)r149 constraintEqualToAnchor:r150 constant:@selector(close)];
    r152 = [(id)r74 leadingAnchor];
    r153 = [(id)r9 leadingAnchor];
    r154 = [(id)r152 constraintEqualToAnchor:r153 constant:@selector(close)];
    r155 = [(id)r74 widthAnchor];
    r156 = [(id)r155 constraintEqualToConstant:r153];
    r157 = [(id)r74 heightAnchor];
    r158 = [(id)r157 constraintEqualToConstant:r153];
    r159 = [NSArray arrayWithObjects:&local_0x298 count:21];
    r160 = [NSLayoutConstraint activateConstraints:r159];
    r161 = [self refresh];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3618e4;
    return;

label_0x3618e4: ;

label_0x360ea8: ;
    return;
}

// [0x3618e8..0x36192c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = DY_SDK_CALL(UIAccessibilityPostNotification, (*UIAccessibilityScreenChangedNotification), self->_prizeLabel, viewDidAppear);
    return;
}

// [0x36192c..0x36199c]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self presentingViewController];
    if (r2) goto label_0x361990;
    r3 = [self dismissed];
    if (!r3) goto label_0x361994;
    r4 = [self dismissed];
    (r4[0x10])(r4, @selector(viewDidDisappear:), viewDidDisappear);
    return;

label_0x361994: ;
    return;

label_0x361990: ;
    return;
}

// [0x36199c..0x3619a0]
- (void)close {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x3619a0..0x361d20]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v30;
    r1 = [self isViewLoaded];
    if (!r1) goto label_0x361a00;
    r2 = [self snapshotProvider];
    if (!r2) goto label_0x361a08;
    r3 = [self snapshotProvider];
    r4 = (r3[0x10])(r3, v30);
    goto label_0x361a0c;

label_0x361a00: ;
    return;

label_0x361a08: ;
    r5 = [NSDictionary0__struct objectForKeyedSubscript:@"snapshot"];
    r6 = hook_or_fn_0x360394(((r5 == 0) ? NSDictionary0__struct : r5), @"snapshot");
    r7 = [NSDictionary0__struct objectForKeyedSubscript:@"roomTitle"];
    r8 = [self->_roomLabel setText:((r7 == 0) ? @"当前直播间" : r7)];
    r9 = [(id)r6 objectForKeyedSubscript:@"title"];
    r10 = [self->_prizeLabel setText:r9];
    r11 = [(id)r6 objectForKeyedSubscript:@"information"];
    r12 = [(id)r11 componentsJoinedByString:@" · "];
    r13 = [self->_infoLabel setText:r12];
    r14 = [self->_infoLabel text];
    r15 = [(id)r14 length];
    r16 = [self->_infoLabel setHidden:(r15 == 0)];
    r17 = [(id)r6 objectForKeyedSubscript:@"countdown"];
    r18 = [self->_clockLabel setText:r17];
    r19 = [(id)r6 objectForKeyedSubscript:@"conditions"];
    r20 = [(id)r19 count];
    if (!r20) goto label_0x361b98;
    r21 = [(id)r6 objectForKeyedSubscript:@"conditions"];
    r22 = [(id)r21 componentsJoinedByString:@"\n\n"];
    goto label_0x361ba0;

label_0x361b98: ;

label_0x361ba0: ;
    r23 = [self->_conditionsLabel setText:@"等待本轮详情；未确认的条件不会自动处理。"];
    if (!r20) goto label_0x361bbc;
    r24 = [(id)r6 objectForKeyedSubscript:@"confirmed"];
    r25 = [(id)r24 boolValue];
    if (!(r25 & 1)) goto label_0x361bf4;
    goto label_0x361c40;

label_0x361bf4: ;
    r26 = [(id)r6 objectForKeyedSubscript:@"message"];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x361c34;
    r28 = [(id)r6 objectForKeyedSubscript:@"message"];
    goto label_0x361c40;

label_0x361c34: ;

label_0x361c40: ;
    r29 = [self->_stateLabel setText:@"开启助手后，将自动读取当前直播间活动。"];
    if (!0) goto label_0x361c58;

label_0x361c58: ;
    if (!(r25 & 1)) goto label_0x361c80;
    r30 = [UIColor systemGreenColor];
    goto label_0x361ca0;
    r31 = [UIColor labelColor];

label_0x361ca0: ;
    r32 = [self->_stateLabel setTextColor:r31];
    r33 = [UIImage systemImageNamed:@"clock"];
    r34 = [self->_stateIcon setImage:r33];
    if (!r25) goto label_0x361cf4;
    r35 = [UIColor systemGreenColor];
    goto label_0x361d04;
    r36 = [DAITheme monoAccentBg];
    r37 = [self->_stateIcon setTintColor:r36];
    return;

label_0x361a0c: ;
label_0x361bbc: ;
label_0x361c80: ;
label_0x361cf4: ;
label_0x361d04: ;
    return;
}

// [0x361d20..0x361d2c]
- (id /* block */)snapshotProvider {
    return self->_snapshotProvider;
}

// [0x361d2c..0x361d38]
- (void)setSnapshotProvider:(id /* block */)snapshotProvider {
    self->_snapshotProvider = snapshotProvider;
    return;
}

// [0x361d38..0x361d44]
- (id /* block */)dismissed {
    return self->_dismissed;
}

// [0x361d44..0x361d50]
- (void)setDismissed:(id /* block */)dismissed {
    self->_dismissed = dismissed;
    return;
}

// [0x361d50..0x361d5c]
- (id)roomLabel {
    return self->_roomLabel;
}

// [0x361d5c..0x361d88]
- (void)setRoomLabel:(id)roomLabel {
    self->_roomLabel = roomLabel;
    return;
}

// [0x361d88..0x361d94]
- (id)prizeLabel {
    return self->_prizeLabel;
}

// [0x361d94..0x361dc0]
- (void)setPrizeLabel:(id)prizeLabel {
    self->_prizeLabel = prizeLabel;
    return;
}

// [0x361dc0..0x361dcc]
- (id)infoLabel {
    return self->_infoLabel;
}

// [0x361dcc..0x361df8]
- (void)setInfoLabel:(id)infoLabel {
    self->_infoLabel = infoLabel;
    return;
}

// [0x361df8..0x361e04]
- (id)clockLabel {
    return self->_clockLabel;
}

// [0x361e04..0x361e30]
- (void)setClockLabel:(id)clockLabel {
    self->_clockLabel = clockLabel;
    return;
}

// [0x361e30..0x361e3c]
- (id)conditionsLabel {
    return self->_conditionsLabel;
}

// [0x361e3c..0x361e68]
- (void)setConditionsLabel:(id)conditionsLabel {
    self->_conditionsLabel = conditionsLabel;
    return;
}

// [0x361e68..0x361e74]
- (id)stateLabel {
    return self->_stateLabel;
}

// [0x361e74..0x361ea0]
- (void)setStateLabel:(id)stateLabel {
    self->_stateLabel = stateLabel;
    return;
}

// [0x361ea0..0x361eac]
- (id)stateIcon {
    return self->_stateIcon;
}

// [0x361eac..0x361ed8]
- (void)setStateIcon:(id)stateIcon {
    self->_stateIcon = stateIcon;
    return;
}

// [0x361ed8..0x361f20]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
