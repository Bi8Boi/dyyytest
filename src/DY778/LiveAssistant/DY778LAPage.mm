// ============================================================================
//  DY778LAPage.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPage : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x885408 | Instance Size: 64 bytes
//  Members   : 7 ivars, 11 properties, 23 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, DY778LAOverlay, DY778LAStatusLabel, NSArray, NSDictionary, NSLayoutConstraint, NSNumber, NSUserDefaults (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c280c..0x2c2830]
DYVal hook_or_fn_0x2c280c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(panelPreferencesChanged:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x2c2830..0x2c2854]
DYVal hook_or_fn_0x2c2830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(exitCard));
    return *(arg0 + 0x20);
}

// [0x2c2854..0x2c295c] // Refs: NSDictionary, NSNumber, NSUserDefaults
DYVal hook_or_fn_0x2c2854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x2c2944;
    r1 = DYMsg(*(arg0 + 0x20), @selector(closing));
    if ((r1 & 1)) goto label_0x2c2944;
    r2 = DYMsg(*(arg0 + 0x20), @selector(panelPositionKey));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2c2944;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r8 = DYMsg(*(arg0 + 0x20), @selector(panelPositionKey));
    r9 = DYMsg(r4, @selector(setObject:forKey:), r7, r8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2c2958;
    return *(arg0 + 0x20);

label_0x2c2958: ;

label_0x2c2944: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPage

@implementation DY778LAPage

// [0x2c295c..0x2c308c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0xf0;
    DYVal stack_chk_guard, v29, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPage")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(setTintColor:), r5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r9 = hook_or_fn_0x2bf874(r8, 0, r5);
    self->_heading = r9;
    r10 = DYMsg(self->_heading, @selector(accessibilityTraits));
    r11 = DYMsg(self->_heading, @selector(setAccessibilityTraits:), r5);
    r12 = hook_or_fn_0x2bf950(NSArray0__struct, 0, r5);
    self->_actions = r12;
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 2);
    r14 = hook_or_fn_0x2bf950(r13, 0, (v29 - 0x90), 2);
    self->_titleLine = r14;
    r15 = DYMsg(DYMsg(objc_getClass("DY778LAStatusLabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(5, d1, d2, d3));
    self->_subtitle = r15;
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), (v29 - 0x90), 2);
    r17 = DYMsg(self->_subtitle, @selector(setFont:), r16);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r19 = DYMsg(self->_subtitle, @selector(setTextColor:), r18);
    r20 = DYMsg(self->_subtitle, @selector(setNumberOfLines:), 2);
    r21 = DYMsg(self->_subtitle, @selector(setTextInsets:), 2);
    r22 = DYMsg(self->_heading, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r23 = DYMsg(self->_actions, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 1);
    r25 = hook_or_fn_0x2bf950(r24, 0, (v29 - 0x98), 1);
    self->_topBar = r25;
    r26 = DYMsg(self->_topBar, @selector(setAlignment:), 1);
    r27 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 2);
    r28 = hook_or_fn_0x2bf950(r27, 1, (v29 - 0xa8), 2);
    r29 = DYMsg(r28, @selector(setAlignment:), 1);
    r30 = DYMsg(r28, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), r28);
    r33 = DYMsg(self, @selector(analysisTableStyle));
    r34 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), r33, 2);
    self->_table = r34;
    r35 = hook_or_fn_0x038560(self->_table, 15, 0, 0);
    if (!r35) goto label_0x2c2c20;
    r36 = DYMsg(self->_table, @selector(setSectionHeaderTopPadding:), 0);

label_0x2c2c20: ;
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r38 = DYMsg(self->_table, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(self->_table, @selector(setDataSource:), self);
    r40 = DYMsg(self->_table, @selector(setDelegate:), self);
    r41 = DYMsg(self->_table, @selector(setContentInsetAdjustmentBehavior:), 2);
    r42 = DYMsg(self->_table, @selector(setSeparatorStyle:), 0);
    r43 = DYMsg(self->_table, @selector(setRowHeight:), 0);
    r44 = DYMsg(self->_table, @selector(setEstimatedRowHeight:), 0);
    r45 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, d3));
    r46 = DYMsg(self->_table, @selector(setTableHeaderView:), r45);
    r47 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, 6));
    r48 = DYMsg(self->_table, @selector(setTableFooterView:), r47);
    r49 = DYMsg(self->_table, @selector(setSectionFooterHeight:), r47);
    r50 = DYMsg(self->_table, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r51 = DYMsg(self, @selector(view));
    r52 = DYMsg(r51, @selector(addSubview:), self->_table);
    r53 = DYMsg(r28, @selector(topAnchor));
    r54 = DYMsg(self, @selector(view));
    r55 = DYMsg(r54, @selector(topAnchor));
    r56 = DYMsg(r53, @selector(constraintEqualToAnchor:constant:), r55, v3);
    r57 = DYMsg(r28, @selector(leadingAnchor));
    r58 = DYMsg(self, @selector(view));
    r59 = DYMsg(r58, @selector(leadingAnchor));
    r60 = DYMsg(r57, @selector(constraintEqualToAnchor:constant:), r59, v3);
    r61 = DYMsg(r28, @selector(trailingAnchor));
    r62 = DYMsg(self, @selector(view));
    r63 = DYMsg(r62, @selector(trailingAnchor));
    r64 = DYMsg(r61, @selector(constraintEqualToAnchor:constant:), r63, v3);
    r65 = DYMsg(self->_topBar, @selector(widthAnchor));
    r66 = DYMsg(self, @selector(view));
    r67 = DYMsg(r66, @selector(widthAnchor));
    r68 = DYMsg(r65, @selector(constraintEqualToAnchor:constant:), r67, v3);
    r69 = DYMsg(self->_subtitle, @selector(widthAnchor));
    r70 = DYMsg(self, @selector(view));
    r71 = DYMsg(r70, @selector(widthAnchor));
    r72 = DYMsg(r69, @selector(constraintLessThanOrEqualToAnchor:constant:), r71, v3);
    r73 = DYMsg(self->_table, @selector(topAnchor));
    r74 = DYMsg(r28, @selector(bottomAnchor));
    r75 = DYMsg(r73, @selector(constraintEqualToAnchor:constant:), r74, v3);
    r76 = DYMsg(self->_table, @selector(leadingAnchor));
    r77 = DYMsg(self, @selector(view));
    r78 = DYMsg(r77, @selector(leadingAnchor));
    r79 = DYMsg(r76, @selector(constraintEqualToAnchor:), r78);
    r80 = DYMsg(self->_table, @selector(trailingAnchor));
    r81 = DYMsg(self, @selector(view));
    r82 = DYMsg(r81, @selector(trailingAnchor));
    r83 = DYMsg(r80, @selector(constraintEqualToAnchor:), r82);
    r84 = DYMsg(self->_table, @selector(bottomAnchor));
    r85 = DYMsg(self, @selector(view));
    r86 = DYMsg(r85, @selector(bottomAnchor));
    r87 = DYMsg(r84, @selector(constraintEqualToAnchor:), r86);
    r88 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf0, 9);
    r89 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r88);
    if (stack_chk_guard != objc_getClass("NSLayoutConstraint")) goto label_0x2c3088;
    return;

label_0x2c3088: ;
    return;
}

// [0x2c308c..0x2c31b4]
- (void)viewWillLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPage")), @selector(viewWillLayoutSubviews));
    r2 = DYMsg(self, @selector(traitCollection));
    r3 = DYMsg(r2, @selector(preferredContentSizeCategory));
    r4 = DYCallSDK(UIContentSizeCategoryIsAccessibilityCategory, r3, @selector(viewWillLayoutSubviews));
    if (!(r4 & 1)) goto label_0x2c30ec;
    goto label_0x2c3114;

label_0x2c30ec: ;
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(self, @selector(titleLine));
    r8 = DYMsg(r7, @selector(axis));
    if ((d2 > 305) == 0) goto label_0x2c316c;
    r9 = DYMsg(self, @selector(titleLine));
    r10 = DYMsg(r9, @selector(setAxis:), (d2 > 305));

label_0x2c316c: ;
    r11 = DYMsg(self, @selector(titleLine));
    r12 = DYMsg(r11, @selector(alignment));
    if (r12 == (((d2 > 305) == 0) ? 3 : (0 + 1))) goto label_0x2c31ac;
    r13 = DYMsg(self, @selector(titleLine));
    r14 = DYMsg(r13, @selector(setAlignment:), (((d2 > 305) == 0) ? 3 : (0 + 1)));

label_0x2c31ac: ;
    return;

label_0x2c3114: ;
    return;
}

// [0x2c31b4..0x2c3398]
- (void)setSubtitleSpinning:(BOOL)subtitleSpinning {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x70;
    DYVal stack_chk_guard, v0, v3, v30, v8;
    r1 = DYMsg(self, @selector(subtitle));
    if (!subtitleSpinning) goto label_0x2c3310;
    r2 = DYMsg(self, @selector(subtitleSpinner));
    if (r2) goto label_0x2c3310;
    r3 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    r4 = DYCallSDK(CGAffineTransformMakeScale, r3, v30, 100);
    r5 = DYMsg(r3, @selector(setTransform:), &local_0x10);
    r6 = DYMsg(r3, @selector(setHidesWhenStopped:), 1);
    r7 = DYMsg(r3, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r8 = DYMsg(r1, @selector(addSubview:), r3);
    r9 = DYMsg(r3, @selector(leadingAnchor));
    r10 = DYMsg(r1, @selector(leadingAnchor));
    r11 = DYMsg(r9, @selector(constraintEqualToAnchor:constant:), r10, v3);
    r12 = DYMsg(r3, @selector(centerYAnchor));
    r13 = DYMsg(r1, @selector(centerYAnchor));
    r14 = DYMsg(r12, @selector(constraintEqualToAnchor:), r13);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x70, 2);
    r16 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r15);
    r17 = DYMsg(self, @selector(setSubtitleSpinner:), r3);
    r18 = DYMsg(r1, @selector(setTextInsets:), r3);
    r19 = DYMsg(r1, @selector(invalidateIntrinsicContentSize));
    r20 = DYMsg(r1, @selector(setNeedsDisplay));
    r21 = DYMsg(r1, @selector(textColor));
    r22 = DYMsg(self, @selector(subtitleSpinner));
    r23 = DYMsg(r22, @selector(setColor:), r21);
    r24 = DYMsg(self, @selector(subtitleSpinner));
    if (!subtitleSpinning) goto label_0x2c3378;
    r25 = DYMsg(r24, @selector(startAnimating));
    goto label_0x2c337c;

label_0x2c3378: ;
    r26 = DYMsg(v0, @selector(stopAnimating));
    if (stack_chk_guard != v8) goto label_0x2c3394;
    return;

label_0x2c3394: ;

label_0x2c3310: ;
label_0x2c337c: ;
    return;
}

// [0x2c3398..0x2c339c]
- (NSInteger)analysisTableStyle {
    return 1;
}

// [0x2c339c..0x2c3400]
- (void)addCloseAction {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(topBar));
    r2 = hook_or_fn_0x2c24e4(0, @"xmark", @"关闭直播数据分析", self);
    r3 = DYMsg(r1, @selector(addArrangedSubview:), r2);
    return;
}

// [0x2c3400..0x2c3470]
- (void)exitCard {
    DYVal r1, r2, r3, r4;
    if (!self) goto label_0x2c3464;

label_0x2c3420: ;
    if (0 > 15) goto label_0x2c3464;
    r1 = DYMsg(objc_getClass("DY778LAOverlay"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self, r1);
    if ((r2 & 1)) goto label_0x2c345c;
    r3 = DYMsg(self, @selector(parentViewController));
    if (!r3) goto label_0x2c3464;
    goto label_0x2c3420;
    r4 = DYMsg(r3, @selector(closeAnimated:), 0);

label_0x2c3464: ;
    return;

label_0x2c345c: ;
    return;
}

// [0x2c3470..0x2c3474]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return 0;
}

// [0x2c3474..0x2c3490]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1;
    r1 = DYMsg(objc_getClass("UITableViewCell"), @selector(new));
    return r1;
}

// [0x2c3490..0x2c349c]
- (id)table {
    return self->_table;
}

// [0x2c349c..0x2c34c8]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x2c34c8..0x2c34d4]
- (id)heading {
    return self->_heading;
}

// [0x2c34d4..0x2c3500]
- (void)setHeading:(id)heading {
    self->_heading = heading;
    return;
}

// [0x2c3500..0x2c350c]
- (id)subtitle {
    return self->_subtitle;
}

// [0x2c350c..0x2c3538]
- (void)setSubtitle:(id)subtitle {
    self->_subtitle = subtitle;
    return;
}

// [0x2c3538..0x2c3544]
- (id)actions {
    return self->_actions;
}

// [0x2c3544..0x2c3570]
- (void)setActions:(id)actions {
    self->_actions = actions;
    return;
}

// [0x2c3570..0x2c357c]
- (id)titleLine {
    return self->_titleLine;
}

// [0x2c357c..0x2c35a8]
- (void)setTitleLine:(id)titleLine {
    self->_titleLine = titleLine;
    return;
}

// [0x2c35a8..0x2c35b4]
- (id)topBar {
    return self->_topBar;
}

// [0x2c35b4..0x2c35e0]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x2c35e0..0x2c35ec]
- (id)subtitleSpinner {
    return self->_subtitleSpinner;
}

// [0x2c35ec..0x2c3618]
- (void)setSubtitleSpinner:(id)subtitleSpinner {
    self->_subtitleSpinner = subtitleSpinner;
    return;
}


@end
