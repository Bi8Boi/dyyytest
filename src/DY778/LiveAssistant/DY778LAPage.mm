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
    r1 = [(id)*(arg0 + 0x28) panelPreferencesChanged:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x2c2830..0x2c2854]
DYVal hook_or_fn_0x2c2830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) exitCard];
    return *(arg0 + 0x20);
}

// [0x2c2854..0x2c295c] // Refs: NSDictionary, NSNumber, NSUserDefaults
DYVal hook_or_fn_0x2c2854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x2c2944;
    r1 = [(id)*(arg0 + 0x20) closing];
    if ((r1 & 1)) goto label_0x2c2944;
    r2 = [(id)*(arg0 + 0x20) panelPositionKey];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2c2944;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [NSNumber numberWithDouble:d0];
    r6 = [NSNumber numberWithDouble:d0];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r8 = [(id)*(arg0 + 0x20) panelPositionKey];
    r9 = [(id)r4 setObject:r7 forKey:r8];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2c2958;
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme cardBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [DAITheme monoAccentBg];
    r6 = [self view];
    r7 = [(id)r6 setTintColor:r5];
    r8 = [UIColor labelColor];
    r9 = hook_or_fn_0x2bf874(r8, 0, r5);
    self->_heading = r9;
    r10 = [self->_heading accessibilityTraits];
    r11 = [self->_heading setAccessibilityTraits:r5];
    r12 = hook_or_fn_0x2bf950(NSArray0__struct, 0, r5);
    self->_actions = r12;
    r13 = [NSArray arrayWithObjects:(v29 - 0x90) count:2];
    r14 = hook_or_fn_0x2bf950(r13, 0, (v29 - 0x90), 2);
    self->_titleLine = r14;
    r15 = [[DY778LAStatusLabel alloc] initWithFrame:CGRectMake(5, d1, d2, d3)];
    self->_subtitle = r15;
    r16 = [UIFont systemFontOfSize:(v29 - 0x90) weight:2];
    r17 = [self->_subtitle setFont:r16];
    r18 = [DAITheme monoAccentBg];
    r19 = [self->_subtitle setTextColor:r18];
    r20 = [self->_subtitle setNumberOfLines:2];
    r21 = [self->_subtitle setTextInsets:2];
    r22 = [self->_heading setContentHuggingPriority:0 forAxis:2];
    r23 = [self->_actions setContentHuggingPriority:0 forAxis:2];
    r24 = [NSArray arrayWithObjects:(v29 - 0x98) count:1];
    r25 = hook_or_fn_0x2bf950(r24, 0, (v29 - 0x98), 1);
    self->_topBar = r25;
    r26 = [self->_topBar setAlignment:1];
    r27 = [NSArray arrayWithObjects:(v29 - 0xa8) count:2];
    r28 = hook_or_fn_0x2bf950(r27, 1, (v29 - 0xa8), 2);
    r29 = [(id)r28 setAlignment:1];
    r30 = [(id)r28 setTranslatesAutoresizingMaskIntoConstraints:0];
    r31 = [self view];
    r32 = [(id)r31 addSubview:r28];
    r33 = [self analysisTableStyle];
    r34 = [[UITableView alloc] initWithFrame:r33 style:2];
    self->_table = r34;
    r35 = hook_or_fn_0x038560(self->_table, 15, 0, 0);
    if (!r35) goto label_0x2c2c20;
    r36 = [self->_table setSectionHeaderTopPadding:0];

label_0x2c2c20: ;
    r37 = [DAITheme canvasBg];
    r38 = [self->_table setBackgroundColor:r37];
    r39 = [self->_table setDataSource:self];
    r40 = [self->_table setDelegate:self];
    r41 = [self->_table setContentInsetAdjustmentBehavior:2];
    r42 = [self->_table setSeparatorStyle:0];
    r43 = [self->_table setRowHeight:0];
    r44 = [self->_table setEstimatedRowHeight:0];
    r45 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, d3)];
    r46 = [self->_table setTableHeaderView:r45];
    r47 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, 6)];
    r48 = [self->_table setTableFooterView:r47];
    r49 = [self->_table setSectionFooterHeight:r47];
    r50 = [self->_table setTranslatesAutoresizingMaskIntoConstraints:0];
    r51 = [self view];
    r52 = [(id)r51 addSubview:self->_table];
    r53 = [(id)r28 topAnchor];
    r54 = [self view];
    r55 = [(id)r54 topAnchor];
    r56 = [(id)r53 constraintEqualToAnchor:r55 constant:v3];
    r57 = [(id)r28 leadingAnchor];
    r58 = [self view];
    r59 = [(id)r58 leadingAnchor];
    r60 = [(id)r57 constraintEqualToAnchor:r59 constant:v3];
    r61 = [(id)r28 trailingAnchor];
    r62 = [self view];
    r63 = [(id)r62 trailingAnchor];
    r64 = [(id)r61 constraintEqualToAnchor:r63 constant:v3];
    r65 = [self->_topBar widthAnchor];
    r66 = [self view];
    r67 = [(id)r66 widthAnchor];
    r68 = [(id)r65 constraintEqualToAnchor:r67 constant:v3];
    r69 = [self->_subtitle widthAnchor];
    r70 = [self view];
    r71 = [(id)r70 widthAnchor];
    r72 = [(id)r69 constraintLessThanOrEqualToAnchor:r71 constant:v3];
    r73 = [self->_table topAnchor];
    r74 = [(id)r28 bottomAnchor];
    r75 = [(id)r73 constraintEqualToAnchor:r74 constant:v3];
    r76 = [self->_table leadingAnchor];
    r77 = [self view];
    r78 = [(id)r77 leadingAnchor];
    r79 = [(id)r76 constraintEqualToAnchor:r78];
    r80 = [self->_table trailingAnchor];
    r81 = [self view];
    r82 = [(id)r81 trailingAnchor];
    r83 = [(id)r80 constraintEqualToAnchor:r82];
    r84 = [self->_table bottomAnchor];
    r85 = [self view];
    r86 = [(id)r85 bottomAnchor];
    r87 = [(id)r84 constraintEqualToAnchor:r86];
    r88 = [NSArray arrayWithObjects:&local_0xf0 count:9];
    r89 = [NSLayoutConstraint activateConstraints:r88];
    if ((*stack_chk_guard) != NSLayoutConstraint) goto label_0x2c3088;
    return;

label_0x2c3088: ;
    return;
}

// [0x2c308c..0x2c31b4]
- (void)viewWillLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d2 = 0.0;
    r1 = [super viewWillLayoutSubviews];
    r2 = [self traitCollection];
    r3 = [(id)r2 preferredContentSizeCategory];
    r4 = DY_SDK_CALL(UIContentSizeCategoryIsAccessibilityCategory, r3, @selector(viewWillLayoutSubviews));
    if (!(r4 & 1)) goto label_0x2c30ec;
    goto label_0x2c3114;

label_0x2c30ec: ;
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [self titleLine];
    r8 = [(id)r7 axis];
    if ((d2 > 305) == 0) goto label_0x2c316c;
    r9 = [self titleLine];
    r10 = [(id)r9 setAxis:(d2 > 305)];

label_0x2c316c: ;
    r11 = [self titleLine];
    r12 = [(id)r11 alignment];
    if (r12 == (((d2 > 305) == 0) ? 3 : (0 + 1))) goto label_0x2c31ac;
    r13 = [self titleLine];
    r14 = [(id)r13 setAlignment:(((d2 > 305) == 0) ? 3 : (0 + 1))];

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
    r1 = [self subtitle];
    if (!subtitleSpinning) goto label_0x2c3310;
    r2 = [self subtitleSpinner];
    if (r2) goto label_0x2c3310;
    r3 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r4 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, v30, 100);
    r5 = [(id)r3 setTransform:&local_0x10];
    r6 = [(id)r3 setHidesWhenStopped:1];
    r7 = [(id)r3 setTranslatesAutoresizingMaskIntoConstraints:0];
    r8 = [(id)r1 addSubview:r3];
    r9 = [(id)r3 leadingAnchor];
    r10 = [(id)r1 leadingAnchor];
    r11 = [(id)r9 constraintEqualToAnchor:r10 constant:v3];
    r12 = [(id)r3 centerYAnchor];
    r13 = [(id)r1 centerYAnchor];
    r14 = [(id)r12 constraintEqualToAnchor:r13];
    r15 = [NSArray arrayWithObjects:&local_0x70 count:2];
    r16 = [NSLayoutConstraint activateConstraints:r15];
    r17 = [self setSubtitleSpinner:r3];
    r18 = [(id)r1 setTextInsets:r3];
    r19 = [(id)r1 invalidateIntrinsicContentSize];
    r20 = [(id)r1 setNeedsDisplay];
    r21 = [(id)r1 textColor];
    r22 = [self subtitleSpinner];
    r23 = [(id)r22 setColor:r21];
    r24 = [self subtitleSpinner];
    if (!subtitleSpinning) goto label_0x2c3378;
    r25 = [(id)r24 startAnimating];
    goto label_0x2c337c;

label_0x2c3378: ;
    r26 = [(id)v0 stopAnimating];
    if ((*stack_chk_guard) != v8) goto label_0x2c3394;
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
    r1 = [self topBar];
    r2 = hook_or_fn_0x2c24e4(0, @"xmark", @"关闭直播数据分析", self);
    r3 = [(id)r1 addArrangedSubview:r2];
    return;
}

// [0x2c3400..0x2c3470]
- (void)exitCard {
    DYVal r1, r2, r3, r4;
    if (!self) goto label_0x2c3464;

label_0x2c3420: ;
    if (0 hi 15) goto label_0x2c3464;
    r1 = [DY778LAOverlay class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, self, r1);
    if ((r2 & 1)) goto label_0x2c345c;
    r3 = [self parentViewController];
    if (!r3) goto label_0x2c3464;
    goto label_0x2c3420;
    r4 = [(id)r3 closeAnimated:0];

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
    r1 = [UITableViewCell new];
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

// [0x2c3618..0x2c3654]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
