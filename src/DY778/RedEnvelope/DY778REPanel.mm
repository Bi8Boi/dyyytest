// ============================================================================
//  DY778REPanel.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REPanel : UIViewController
//  Layout    : Binary Class @ 0x886808 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 36 methods, 0 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSLayoutConstraint, UIButton, UIColor, UIFont, UIFontMetrics, UIImage (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REPanel

@implementation DY778REPanel

// [0x319720..0x319794]
- (id)label:(id)label color:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [UILabel new];
    r2 = [UIFont preferredFontForTextStyle:label];
    r3 = [(id)r1 setFont:r2];
    r4 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r5 = [(id)r1 setTextColor:color];
    r6 = [(id)r1 setNumberOfLines:0];
    r7 = [(id)r1 setTextAlignment:1];
    return r1;
}

// [0x319794..0x31a93c]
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200;
    DYVal local_0x240, local_0x280, local_0x2c0, local_0x318, local_0x3b8, local_0x3c8, local_0x448, local_0x458, local_0x4d8, local_0x4f0;
    DYVal stack_chk_guard, v2, v29, v3, v8;
    r1 = [super viewDidLoad];
    r2 = hook_or_fn_0x192208(r1, @selector(viewDidLoad));
    r3 = [self setOverrideUserInterfaceStyle:r2];
    r4 = [UIColor colorWithWhite:r2 alpha:v3];
    r5 = [self view];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [self view];
    r8 = [(id)r7 setAccessibilityViewIsModal:1];
    r9 = [DAITheme monoAccentBg];
    r10 = [self view];
    r11 = [(id)r10 setTintColor:r9];
    r12 = [UIView new];
    r13 = [DAITheme cardBg];
    r14 = [(id)r12 setBackgroundColor:r13];
    r15 = [(id)r12 layer];
    r16 = [(id)r15 setCornerRadius:24];
    r17 = [(id)r12 layer];
    r18 = [(id)r17 setCornerCurve:(*kCACornerCurveContinuous)];
    r19 = [(id)r12 setTranslatesAutoresizingMaskIntoConstraints:0];
    r20 = [self view];
    r21 = [(id)r20 addSubview:r12];
    r22 = [UIScrollView new];
    r23 = [(id)r22 setTranslatesAutoresizingMaskIntoConstraints:0];
    r24 = [(id)r12 addSubview:r22];
    r25 = [UIStackView new];
    r26 = [(id)r25 setAxis:1];
    r27 = [(id)r25 setSpacing:1];
    r28 = [(id)r25 setTranslatesAutoresizingMaskIntoConstraints:0];
    r29 = [(id)r22 addSubview:r25];
    r30 = hook_or_fn_0x19226c(@"dy778.redEnvelope", @selector(viewDidLoad), r25);
    r31 = [[UIImageView alloc] initWithImage:r30];
    r32 = [DAITheme monoAccentBg];
    r33 = [(id)r31 setTintColor:r32];
    r34 = [(id)r31 setContentMode:1];
    r35 = [(id)r31 heightAnchor];
    r36 = [(id)r35 constraintEqualToConstant:1];
    r37 = [(id)r36 setActive:1];
    r38 = [(id)r25 addArrangedSubview:r31];
    r39 = [UIColor labelColor];
    r40 = [self label:(*UIFontTextStyleHeadline) color:r39];
    self->_titleLabel = r40;
    r41 = [UIColor secondaryLabelColor];
    r42 = [self label:(*UIFontTextStyleSubheadline) color:r41];
    self->_amountLabel = r42;
    r43 = [UIColor systemGreenColor];
    r44 = [self label:(*UIFontTextStyleSubheadline) color:r43];
    self->_rewardLabel = r44;
    r45 = [DAITheme monoAccentBg];
    r46 = [self label:(*UIFontTextStyleTitle2) color:r45];
    self->_clockLabel = r46;
    r47 = [UIFontMetrics metricsForTextStyle:(*UIFontTextStyleTitle2)];
    r48 = [UIFont monospacedDigitSystemFontOfSize:(*UIFontTextStyleTitle2) weight:r45];
    r49 = [(id)r47 scaledFontForFont:r48];
    r50 = [self->_clockLabel setFont:r49];
    r51 = [UIColor secondaryLabelColor];
    r52 = [self label:(*UIFontTextStyleFootnote) color:r51];
    self->_stateLabel = r52;
    r53 = [DAITheme monoAccentBg];
    r54 = [self label:(*UIFontTextStyleSubheadline) color:r53];
    self->_progressLabel = r54;
    r55 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleHeadline)];
    r56 = [self->_progressLabel setFont:r55];
    r57 = [NSArray arrayWithObjects:&local_0x4f0 count:6];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xf0) count:16];
    if (!r58) goto label_0x319c6c;

label_0x319c30: ;

label_0x319c34: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x319c44;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x319c44: ;
    r60 = [(id)r25 addArrangedSubview:v8[0]];
    if ((0 + 1) < r58) goto label_0x319c34;
    r61 = [(id)r57 countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xf0) count:16];
    if (r61) goto label_0x319c30;

label_0x319c6c: ;
    r62 = [UIButton buttonWithType:1];
    self->_previous = r62;
    r63 = [UIButton buttonWithType:1];
    self->_next = r63;
    r64 = [UIImage systemImageNamed:@"chevron.left"];
    r65 = [self->_previous setImage:r64 forState:0];
    r66 = [UIImage systemImageNamed:@"chevron.right"];
    r67 = [self->_next setImage:r66 forState:0];
    r68 = [self->_previous setAccessibilityLabel:@"上一个红包"];
    r69 = [self->_next setAccessibilityLabel:@"下一个红包"];
    r70 = [self->_previous addTarget:self action:@selector(previousPage) forControlEvents:64];
    r71 = [self->_next addTarget:self action:@selector(nextPage) forControlEvents:64];
    r72 = [UIColor secondaryLabelColor];
    r73 = [self label:(*UIFontTextStyleFootnote) color:r72];
    self->_pageLabel = r73;
    r74 = [NSArray arrayWithObjects:&local_0x4d8 count:3];
    r75 = [[UIStackView alloc] initWithArrangedSubviews:r74];
    r76 = [(id)r75 setAxis:0];
    r77 = [(id)r75 setDistribution:0];
    r78 = [NSArray arrayWithObjects:&local_0x448 count:2];
    r79 = [(id)r78 countByEnumeratingWithState:&local_0x280 objects:&local_0x458 count:16];
    if (!r79) goto label_0x319ed8;

label_0x319e40: ;

label_0x319e44: ;
    if ((*v8) == (*self->_previous)) goto label_0x319e54;
    r80 = DY_SDK_CALL(objc_enumerationMutation, r78);

label_0x319e54: ;
    r81 = [v8[0] widthAnchor];
    r82 = [(id)r81 constraintEqualToConstant:v2];
    r83 = [(id)r82 setActive:1];
    r84 = [v8[0] heightAnchor];
    r85 = [(id)r84 constraintEqualToConstant:1];
    r86 = [(id)r85 setActive:1];
    if ((0 + 1) < r79) goto label_0x319e44;
    r87 = [(id)r78 countByEnumeratingWithState:&local_0x280 objects:&local_0x458 count:16];
    if (r87) goto label_0x319e40;
    r88 = [(id)r25 addArrangedSubview:r75];
    r89 = [@[0x801f00, @(9007199261271545)] countByEnumeratingWithState:&local_0x240 objects:&local_0x3c8 count:16];
    if (!r89) goto label_0x319f88;

label_0x319f1c: ;

label_0x319f28: ;
    if ((*v8) == (*v8)) goto label_0x319f38;
    r90 = DY_SDK_CALL(objc_enumerationMutation, @[0x801f00, @(9007199261271545)]);

label_0x319f38: ;
    r91 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(swipe:)];
    r92 = [v8[0] unsignedIntegerValue];
    r93 = [(id)r91 setDirection:r92];
    r94 = [(id)r75 addGestureRecognizer:r91];
    if ((0 + 1) < r89) goto label_0x319f28;
    r95 = [@[0x801f00, @(9007199261271545)] countByEnumeratingWithState:&local_0x240 objects:&local_0x3c8 count:16];
    if (r95) goto label_0x319f1c;

label_0x319f88: ;
    r96 = [UIColor labelColor];
    r97 = [self label:(*UIFontTextStyleSubheadline) color:r96];
    r98 = [(id)r97 setText:@"本房自动抢红包"];
    r99 = [(id)r97 setTextAlignment:0];
    r100 = [UISwitch new];
    self->_automatic = r100;
    r101 = [DAITheme monoAccentBg];
    r102 = [self->_automatic setOnTintColor:r101];
    r103 = [self->_automatic addTarget:self action:@selector(autoChanged) forControlEvents:0x1000];
    r104 = [NSArray arrayWithObjects:&local_0x3b8 count:2];
    r105 = [[UIStackView alloc] initWithArrangedSubviews:r104];
    r106 = [(id)r105 setAxis:0];
    r107 = [(id)r105 setAlignment:3];
    r108 = [(id)r105 setSpacing:3];
    r109 = [(id)r25 addArrangedSubview:r105];
    r110 = [UIColor secondaryLabelColor];
    r111 = [self label:(*UIFontTextStyleCaption1) color:r110];
    r112 = hook_or_fn_0x190cc4(@"redEnvelope.allowOneDiamond", (*UIFontTextStyleCaption1), r110);
    r113 = [(id)r111 setText:((r112 != 0) ? @"已允许需 1 钻的红包，每次参与扣 1 钻，中奖以开奖结果为准。" : @"仅自动抢免费且无额外条件的红包，中奖以开奖结果为准。")];
    r114 = [(id)r25 addArrangedSubview:r111];
    r115 = [UIButton buttonWithType:1];
    r116 = [(id)r115 setTranslatesAutoresizingMaskIntoConstraints:0];
    r117 = [UIImage systemImageNamed:@"xmark"];
    r118 = [(id)r115 setImage:r117 forState:0];
    r119 = [UIColor secondaryLabelColor];
    r120 = [(id)r115 setTintColor:r119];
    r121 = [(id)r115 setAccessibilityLabel:@"关闭红包助手"];
    r122 = [(id)r115 addTarget:self action:@selector(close) forControlEvents:64];
    r123 = [(id)r12 addSubview:r115];
    r124 = [(id)r12 widthAnchor];
    r125 = [(id)r124 constraintEqualToConstant:r115];
    r126 = [(id)r125 setPriority:r115];
    r127 = [(id)r22 heightAnchor];
    r128 = [(id)r22 contentLayoutGuide];
    r129 = [(id)r128 heightAnchor];
    r130 = [(id)r127 constraintEqualToAnchor:r129];
    r131 = [(id)r130 setPriority:r129];
    r132 = [(id)r12 widthAnchor];
    r133 = [self view];
    r134 = [(id)r133 safeAreaLayoutGuide];
    r135 = [(id)r134 widthAnchor];
    r136 = [(id)r132 constraintLessThanOrEqualToAnchor:r135 constant:@selector(close)];
    r137 = [(id)r12 centerXAnchor];
    r138 = [self view];
    r139 = [(id)r138 safeAreaLayoutGuide];
    r140 = [(id)r139 centerXAnchor];
    r141 = [(id)r137 constraintEqualToAnchor:r140];
    r142 = [(id)r12 centerYAnchor];
    r143 = [self view];
    r144 = [(id)r143 safeAreaLayoutGuide];
    r145 = [(id)r144 centerYAnchor];
    r146 = [(id)r142 constraintEqualToAnchor:r145];
    r147 = [(id)r12 topAnchor];
    r148 = [self view];
    r149 = [(id)r148 safeAreaLayoutGuide];
    r150 = [(id)r149 topAnchor];
    r151 = [(id)r147 constraintGreaterThanOrEqualToAnchor:r150 constant:@selector(close)];
    r152 = [(id)r12 bottomAnchor];
    r153 = [self view];
    r154 = [(id)r153 safeAreaLayoutGuide];
    r155 = [(id)r154 bottomAnchor];
    r156 = [(id)r152 constraintLessThanOrEqualToAnchor:r155 constant:@selector(close)];
    r157 = [(id)r22 leadingAnchor];
    r158 = [(id)r12 leadingAnchor];
    r159 = [(id)r157 constraintEqualToAnchor:r158 constant:@selector(close)];
    r160 = [(id)r22 trailingAnchor];
    r161 = [(id)r12 trailingAnchor];
    r162 = [(id)r160 constraintEqualToAnchor:r161 constant:@selector(close)];
    r163 = [(id)r22 topAnchor];
    r164 = [(id)r12 topAnchor];
    r165 = [(id)r163 constraintEqualToAnchor:r164 constant:@selector(close)];
    r166 = [(id)r22 bottomAnchor];
    r167 = [(id)r12 bottomAnchor];
    r168 = [(id)r166 constraintEqualToAnchor:r167 constant:@selector(close)];
    r169 = [(id)r25 leadingAnchor];
    r170 = [(id)r22 contentLayoutGuide];
    r171 = [(id)r170 leadingAnchor];
    r172 = [(id)r169 constraintEqualToAnchor:r171];
    r173 = [(id)r25 trailingAnchor];
    r174 = [(id)r22 contentLayoutGuide];
    r175 = [(id)r174 trailingAnchor];
    r176 = [(id)r173 constraintEqualToAnchor:r175];
    r177 = [(id)r25 topAnchor];
    r178 = [(id)r22 contentLayoutGuide];
    r179 = [(id)r178 topAnchor];
    r180 = [(id)r177 constraintEqualToAnchor:r179];
    r181 = [(id)r25 bottomAnchor];
    r182 = [(id)r22 contentLayoutGuide];
    r183 = [(id)r182 bottomAnchor];
    r184 = [(id)r181 constraintEqualToAnchor:r183];
    r185 = [(id)r25 widthAnchor];
    r186 = [(id)r22 frameLayoutGuide];
    r187 = [(id)r186 widthAnchor];
    r188 = [(id)r185 constraintEqualToAnchor:r187];
    r189 = [(id)r115 leadingAnchor];
    r190 = [(id)r12 leadingAnchor];
    r191 = [(id)r189 constraintEqualToAnchor:r190 constant:@selector(close)];
    r192 = [(id)r115 topAnchor];
    r193 = [(id)r12 topAnchor];
    r194 = [(id)r192 constraintEqualToAnchor:r193 constant:@selector(close)];
    r195 = [(id)r115 widthAnchor];
    r196 = [(id)r195 constraintEqualToConstant:r193];
    r197 = [(id)r115 heightAnchor];
    r198 = [(id)r197 constraintEqualToConstant:r193];
    r199 = [NSArray arrayWithObjects:&local_0x318 count:20];
    r200 = [NSLayoutConstraint activateConstraints:r199];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x31a938;
    return;

label_0x31a938: ;

label_0x319ed8: ;
    return;
}

// [0x31a93c..0x31a954]
- (BOOL)accessibilityPerformEscape {
    DYVal r1;
    r1 = [self close];
    return 1;
}

// [0x31a954..0x31a9a8]
- (void)previousPage {
    DYVal r1, r2, r3;
    r1 = [self step];
    if (!r1) goto label_0x31a9a0;
    r2 = [self step];
    r3 = (r2[0x10])(r2, -1);
    return;

label_0x31a9a0: ;
    return;
}

// [0x31a9a8..0x31a9f8]
- (void)nextPage {
    DYVal r1, r2;
    r1 = [self step];
    if (!r1) goto label_0x31a9f0;
    r2 = [self step];
    (r2[0x10])(r2, 1);
    return;
    return;

label_0x31a9f0: ;
    return;
}

// [0x31a9f8..0x31aa60]
- (void)swipe:(id)swipe {
    DYVal r1, r2, r3, r4;
    r1 = [self step];
    if (!r1) goto label_0x31aa54;
    r2 = [self step];
    r3 = [swipe direction];
    r4 = (r2[0x10])(r2, ((r3 == 2) ? 1 : (1 + 1)), swipe);

label_0x31aa54: ;
    return;
}

// [0x31aa60..0x31aaac]
- (void)autoChanged {
    DYVal r1, r2;
    r1 = [self changed];
    if (!r1) goto label_0x31aaa4;
    r2 = [self changed];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x31aaa4: ;
    return;
}

// [0x31aaac..0x31aab0]
- (void)close {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x31aab0..0x31ab14]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self closed];
    if (!r2) goto label_0x31ab0c;
    r3 = [self closed];
    (r3[0x10])(r3, @selector(viewDidDisappear:), viewDidDisappear);
    return;

label_0x31ab0c: ;
    return;
}

// [0x31ab14..0x31ab20]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x31ab20..0x31ab4c]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x31ab4c..0x31ab58]
- (id)amountLabel {
    return self->_amountLabel;
}

// [0x31ab58..0x31ab84]
- (void)setAmountLabel:(id)amountLabel {
    self->_amountLabel = amountLabel;
    return;
}

// [0x31ab84..0x31ab90]
- (id)rewardLabel {
    return self->_rewardLabel;
}

// [0x31ab90..0x31abbc]
- (void)setRewardLabel:(id)rewardLabel {
    self->_rewardLabel = rewardLabel;
    return;
}

// [0x31abbc..0x31abc8]
- (id)clockLabel {
    return self->_clockLabel;
}

// [0x31abc8..0x31abf4]
- (void)setClockLabel:(id)clockLabel {
    self->_clockLabel = clockLabel;
    return;
}

// [0x31abf4..0x31ac00]
- (id)stateLabel {
    return self->_stateLabel;
}

// [0x31ac00..0x31ac2c]
- (void)setStateLabel:(id)stateLabel {
    self->_stateLabel = stateLabel;
    return;
}

// [0x31ac2c..0x31ac38]
- (id)pageLabel {
    return self->_pageLabel;
}

// [0x31ac38..0x31ac64]
- (void)setPageLabel:(id)pageLabel {
    self->_pageLabel = pageLabel;
    return;
}

// [0x31ac64..0x31ac70]
- (id)progressLabel {
    return self->_progressLabel;
}

// [0x31ac70..0x31ac9c]
- (void)setProgressLabel:(id)progressLabel {
    self->_progressLabel = progressLabel;
    return;
}

// [0x31ac9c..0x31aca8]
- (id)previous {
    return self->_previous;
}

// [0x31aca8..0x31acd4]
- (void)setPrevious:(id)previous {
    self->_previous = previous;
    return;
}

// [0x31acd4..0x31ace0]
- (id)next {
    return self->_next;
}

// [0x31ace0..0x31ad0c]
- (void)setNext:(id)next {
    self->_next = next;
    return;
}

// [0x31ad0c..0x31ad18]
- (id)automatic {
    return self->_automatic;
}

// [0x31ad18..0x31ad44]
- (void)setAutomatic:(id)automatic {
    self->_automatic = automatic;
    return;
}

// [0x31ad44..0x31ad50]
- (id /* block */)step {
    return self->_step;
}

// [0x31ad50..0x31ad5c]
- (void)setStep:(id /* block */)step {
    self->_step = step;
    return;
}

// [0x31ad5c..0x31ad68]
- (id /* block */)changed {
    return self->_changed;
}

// [0x31ad68..0x31ad74]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x31ad74..0x31ad80]
- (id /* block */)closed {
    return self->_closed;
}

// [0x31ad80..0x31ad8c]
- (void)setClosed:(id /* block */)closed {
    self->_closed = closed;
    return;
}

// [0x31ad8c..0x31ade4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
