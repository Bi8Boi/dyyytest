// ============================================================================
//  DY778RadarTableController.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarTableController : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x886600 | Instance Size: 40 bytes
//  Members   : 4 ivars, 8 properties, 23 methods, 3 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778RadarStore, NSArray, NSLayoutConstraint, NSNotificationCenter, UIBezierPath, UIColor, UIFont (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x315ac8..0x315af4] // GlobalBlock struct @ 0x747418 | Refs: DY778RadarStore
DYVal __global_block_invoke_0x315ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DY778RadarStore"), @selector(new));
    g_data_0x88eb88 = r1;
    return g_data_0x88eb88;
}

// [0x316648..0x316970] // Refs: DAITheme, UIFont, UIGraphicsImageRenderer, UIImage
DYVal hook_or_fn_0x316648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0;
    DYVal v3;
    r1 = DYMsg(arg1, @selector(length));
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), ((r1 == 0) ? DYVal(0 ) : DYVal(3)), 0);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r2);
    r4 = DYMsg(r2, @selector(textLabel));
    r5 = DYMsg(r4, @selector(setText:), arg0);
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg0, 0);
    r7 = DYMsg(r2, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r10 = DYMsg(r2, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setTextColor:), r9);
    r12 = DYMsg(r2, @selector(textLabel));
    r13 = DYMsg(r12, @selector(setNumberOfLines:), 0);
    r14 = DYMsg(arg1, @selector(length));
    if (!r14) goto label_0x3167dc;
    r15 = DYMsg(r2, @selector(detailTextLabel));
    r16 = DYMsg(r15, @selector(setText:), arg1);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg1, 0);
    r18 = DYMsg(r2, @selector(detailTextLabel));
    r19 = DYMsg(r18, @selector(setFont:), r17);
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r21 = DYMsg(r2, @selector(detailTextLabel));
    r22 = DYMsg(r21, @selector(setTextColor:), r20);
    r23 = DYMsg(r2, @selector(detailTextLabel));
    r24 = DYMsg(r23, @selector(setNumberOfLines:), 2);
    r25 = DYMsg(arg2, @selector(length));
    if (!r25) goto label_0x3168c0;
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r27 = DYMsg(arg2, @selector(length));
    if (!r27) goto label_0x316890;
    r28 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), 2);
    r29 = DYMsg(r28, @selector(imageWithActions:), &local_0x0);
    r30 = DYMsg(r29, @selector(imageWithRenderingMode:), 1);
    goto label_0x316894;

label_0x316890: ;
    r31 = DYMsg(r2, @selector(imageView));
    r32 = DYMsg(r31, @selector(setImage:), 0);

label_0x3168c0: ;
    if (!arg3) goto label_0x316954;
    r33 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r34 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.right", r33);
    r35 = DYMsg(r34, @selector(imageWithRenderingMode:), 2);
    r36 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r35);
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r38 = DYMsg(r36, @selector(setTintColor:), r37);
    r39 = DYMsg(r36, @selector(setFrame:), CGRectMake(0.0, 0.0, 9, 13));
    r40 = DYMsg(r36, @selector(setContentMode:), 1);
    r41 = DYMsg(r2, @selector(setAccessoryView:), r36);
    goto label_0x31695c;
    r42 = DYMsg(r2, @selector(setAccessoryType:), 0);
    return r2;

label_0x3167dc: ;
label_0x316894: ;
label_0x316954: ;
label_0x31695c: ;
    return (DYVal)DYVal();
}

// [0x316970..0x316ab8] // Refs: DAITheme, UIBezierPath, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x316970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r3 = DYMsg(r2, @selector(setFill));
    r4 = DYMsg(r1, @selector(fill));
    r5 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, arg3);
    r6 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg0[0x20], r5);
    if (r6) goto label_0x316a28;
    r7 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"sparkles", r5);
    if (!r7) goto label_0x316aa8;

label_0x316a28: ;
    if (arg0[0x28]) goto label_0x316a4c;
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r9 = DYMsg(v0, @selector(imageWithTintColor:renderingMode:), r8, 1);
    if (arg0[0x28]) goto label_0x316a6c;
    r10 = DYMsg(r9, @selector(size));
    r11 = DYMsg(r9, @selector(drawInRect:), r8);
    return r1;

label_0x316a4c: ;
label_0x316a6c: ;
label_0x316aa8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RadarTableController

@implementation DY778RadarTableController

// [0x315af4..0x315afc]
- (id)init {
    return DYMsg(self, @selector(initWithStyle:), 2);
}

// [0x315afc..0x315b38]
- (id)initWithStyle:(NSInteger)style {
    DYVal r1;
    DYVal v0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarTableController")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x315b30;
    ((DY778RadarTableController *)(id)DYVal(r1))->_requestedTableStyle = style;

label_0x315b30: ;
    return v0;
}

// [0x315b38..0x315b3c]
- (id)dyinsRightBarButtons {
    return 0;
}

// [0x315b3c..0x315bec]
- (id)tableView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    if (self->_tableView) goto label_0x315bdc;
    r1 = DYMsg(self, @selector(requestedTableStyle));
    r2 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), ((r1 == 1) ? DYVal(2 ) : DYVal(r1)), v3);
    self->_tableView = r2;
    r3 = DYMsg(self->_tableView, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r4 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r5 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r6 = DYMsg(self->_tableView, @selector(setRowHeight:), self);
    r7 = DYMsg(self->_tableView, @selector(setEstimatedRowHeight:), self);
    r8 = DYMsg(self->_tableView, @selector(setShowsVerticalScrollIndicator:), 0);
    r9 = hook_or_fn_0x038560(r8, 15, 0, 0);
    if (!r9) goto label_0x315bcc;
    r10 = DYMsg(self->_tableView, @selector(setSectionHeaderTopPadding:), 0);

label_0x315bcc: ;
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), self->_tableView);
    return self->_tableView;

label_0x315bdc: ;
    return (id)DYVal();
}

// [0x315bec..0x315c34]
- (void)setTitle:(id)title {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarTableController")), @selector(setTitle:), title);
    r2 = DYMsg(self, @selector(dyinsUpdateTopBarTitle:), title);
    return;
}

// [0x315c34..0x315d50]
- (void)dyinsUpdateTopBarTitle:(id)dyinsUpdateTopBarTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(dyinsTitleLabel));
    if (!r1) goto label_0x315c90;
    r2 = DYMsg(self, @selector(dyinsTitleLabel));
    r3 = DYMsg(r2, @selector(setText:), ((dyinsUpdateTopBarTitle == 0) ? DYVal(@"" ) : DYVal(dyinsUpdateTopBarTitle)));
    goto label_0x315d34;
    r4 = DYMsg(r2, @selector(dyinsTopBar));
    r5 = DYMsg(r4, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x315d30;

label_0x315cc4: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x315cd4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if ((r9 & 1)) goto label_0x315d00;
    if ((0 + 1) < r6) goto label_0x315cc8;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x315cc4;
    goto label_0x315d30;
    r11 = DYMsg(r2, @selector(setDyinsTitleLabel:), (*DYVal(v8))[0]);
    r12 = DYMsg(r2, @selector(dyinsTitleLabel));
    r13 = DYMsg(r12, @selector(setText:), ((dyinsUpdateTopBarTitle == 0) ? DYVal(@"" ) : DYVal(dyinsUpdateTopBarTitle)));

label_0x315d30: ;

label_0x315d34: ;
    if (stack_chk_guard != v8) goto label_0x315d4c;
    return;

label_0x315d4c: ;

label_0x315c90: ;
label_0x315cc8: ;
label_0x315cd4: ;
label_0x315d00: ;
    return;
}

// [0x315d50..0x316294] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarTableController")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r3 = DYMsg(self, @selector(dyinsRightBarButtons));
    r4 = DYMsg(self, @selector(title));
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), r3);
    r6 = DYMsg(self, @selector(setDyinsTopBar:), r5);
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r7, @selector(addSubview:), r8);
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(self, @selector(dyinsTopBar));
    r12 = DYMsg(r10, @selector(addSubview:), r11);
    r13 = DYMsg(self, @selector(tableView));
    r14 = DYMsg(r13, @selector(topAnchor));
    r15 = DYMsg(self, @selector(view));
    r16 = DYMsg(r15, @selector(topAnchor));
    r17 = DYMsg(r14, @selector(constraintEqualToAnchor:), r16);
    r18 = DYMsg(self, @selector(tableView));
    r19 = DYMsg(r18, @selector(leadingAnchor));
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(leadingAnchor));
    r22 = DYMsg(r19, @selector(constraintEqualToAnchor:), r21);
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r23, @selector(trailingAnchor));
    r25 = DYMsg(self, @selector(view));
    r26 = DYMsg(r25, @selector(trailingAnchor));
    r27 = DYMsg(r24, @selector(constraintEqualToAnchor:), r26);
    r28 = DYMsg(self, @selector(tableView));
    r29 = DYMsg(r28, @selector(bottomAnchor));
    r30 = DYMsg(self, @selector(view));
    r31 = DYMsg(r30, @selector(bottomAnchor));
    r32 = DYMsg(r29, @selector(constraintEqualToAnchor:), r31);
    r33 = DYMsg(self, @selector(dyinsTopBar));
    r34 = DYMsg(r33, @selector(topAnchor));
    r35 = DYMsg(self, @selector(view));
    r36 = DYMsg(r35, @selector(topAnchor));
    r37 = DYMsg(r34, @selector(constraintEqualToAnchor:), r36);
    r38 = DYMsg(self, @selector(dyinsTopBar));
    r39 = DYMsg(r38, @selector(leadingAnchor));
    r40 = DYMsg(self, @selector(view));
    r41 = DYMsg(r40, @selector(leadingAnchor));
    r42 = DYMsg(r39, @selector(constraintEqualToAnchor:), r41);
    r43 = DYMsg(self, @selector(dyinsTopBar));
    r44 = DYMsg(r43, @selector(trailingAnchor));
    r45 = DYMsg(self, @selector(view));
    r46 = DYMsg(r45, @selector(trailingAnchor));
    r47 = DYMsg(r44, @selector(constraintEqualToAnchor:), r46);
    r48 = DYMsg(self, @selector(dyinsTopBar));
    r49 = DYMsg(r48, @selector(bottomAnchor));
    r50 = DYMsg(self, @selector(view));
    r51 = DYMsg(r50, @selector(safeAreaLayoutGuide));
    r52 = DYMsg(r51, @selector(topAnchor));
    r53 = DYMsg(r49, @selector(constraintEqualToAnchor:constant:), r52, ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    r54 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 8);
    r55 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r54);
    r56 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r57 = DYMsg(r56, @selector(addObserver:selector:name:object:), self, @selector(refresh), @"DYInsSparkPreferencesChangedNotification", 0);
    r58 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r59 = DYMsg(r58, @selector(addObserver:selector:name:object:), self, @selector(refresh), @"DY778Radar.StoreChanged", 0);
    if (stack_chk_guard != @selector(realignDockTools)) goto label_0x316290;
    return;

label_0x316290: ;
    return;
}

// [0x316294..0x316328]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarTableController")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(contentInset));
    if (d8 <= 0.5) goto label_0x316320;
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(setContentInset:), v2);
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setScrollIndicatorInsets:), v2);

label_0x316320: ;
    return;
}

// [0x316328..0x316378]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarTableController")), @selector(dealloc));
    return;
}

// [0x316378..0x316448]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarTableController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(interactivePopGestureRecognizer));
    r6 = DYMsg(r5, @selector(setDelegate:), 0);
    r7 = DYMsg(self, @selector(navigationController));
    r8 = DYMsg(r7, @selector(interactivePopGestureRecognizer));
    r9 = DYMsg(r8, @selector(setEnabled:), 1);
    r10 = DYMsg(self, @selector(title));
    r11 = DYMsg(self, @selector(dyinsUpdateTopBarTitle:), r10);
    r12 = DYMsg(self, @selector(updateTheme));
    r13 = DYMsg(self, @selector(refresh));
    return;
}

// [0x316448..0x3164c4]
- (void)updateTheme {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(self, @selector(dyinsTopBar));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    return;
}

// [0x3164c4..0x3164ec]
- (void)refresh {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
    return;
}

// [0x3164ec..0x316548]
- (BOOL)checkAccount:(id)checkAccount {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x191df0(checkAccount, checkAccount);
    r2 = DYMsg(checkAccount, @selector(length));
    if (!r2) goto label_0x316530;
    r3 = DYMsg(checkAccount, @selector(isEqualToString:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    goto label_0x316534;

label_0x316530: ;
    return 1;

label_0x316534: ;
    return (BOOL)DYVal();
}

// [0x316548..0x31654c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return 0;
}

// [0x31654c..0x316568]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1;
    r1 = DYMsg(objc_getClass("UITableViewCell"), @selector(new));
    return r1;
}

// [0x316568..0x316594]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x316594..0x3165a0]
- (id)dyinsTopBar {
    return self->_dyinsTopBar;
}

// [0x3165a0..0x3165cc]
- (void)setDyinsTopBar:(id)dyinsTopBar {
    self->_dyinsTopBar = dyinsTopBar;
    return;
}

// [0x3165cc..0x3165d8]
- (NSInteger)requestedTableStyle {
    return self->_requestedTableStyle;
}

// [0x3165d8..0x3165e4]
- (void)setRequestedTableStyle:(NSInteger)requestedTableStyle {
    self->_requestedTableStyle = requestedTableStyle;
    return;
}

// [0x3165e4..0x3165f0]
- (id)dyinsTitleLabel {
    return self->_dyinsTitleLabel;
}

// [0x3165f0..0x31661c]
- (void)setDyinsTitleLabel:(id)dyinsTitleLabel {
    self->_dyinsTitleLabel = dyinsTitleLabel;
    return;
}


@end
