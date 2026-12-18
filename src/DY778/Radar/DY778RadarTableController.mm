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
    r1 = [DY778RadarStore new];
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
    r1 = [(id)arg1 length];
    r2 = [[UITableViewCell alloc] initWithStyle:((r1 == 0) ? 0 : 3) reuseIdentifier:0];
    r3 = [DAITheme styleCell:r2];
    r4 = [(id)r2 textLabel];
    r5 = [(id)r4 setText:arg0];
    r6 = [UIFont systemFontOfSize:arg0 weight:0];
    r7 = [(id)r2 textLabel];
    r8 = [(id)r7 setFont:r6];
    r9 = [DAITheme primaryText];
    r10 = [(id)r2 textLabel];
    r11 = [(id)r10 setTextColor:r9];
    r12 = [(id)r2 textLabel];
    r13 = [(id)r12 setNumberOfLines:0];
    r14 = [(id)arg1 length];
    if (!r14) goto label_0x3167dc;
    r15 = [(id)r2 detailTextLabel];
    r16 = [(id)r15 setText:arg1];
    r17 = [UIFont systemFontOfSize:arg1 weight:0];
    r18 = [(id)r2 detailTextLabel];
    r19 = [(id)r18 setFont:r17];
    r20 = [DAITheme secondaryText];
    r21 = [(id)r2 detailTextLabel];
    r22 = [(id)r21 setTextColor:r20];
    r23 = [(id)r2 detailTextLabel];
    r24 = [(id)r23 setNumberOfLines:2];
    r25 = [(id)arg2 length];
    if (!r25) goto label_0x3168c0;
    r26 = [DAITheme primaryText];
    r27 = [(id)arg2 length];
    if (!r27) goto label_0x316890;
    r28 = [[UIGraphicsImageRenderer alloc] initWithSize:2];
    r29 = [(id)r28 imageWithActions:&local_0x0];
    r30 = [(id)r29 imageWithRenderingMode:1];
    goto label_0x316894;

label_0x316890: ;
    r31 = [(id)r2 imageView];
    r32 = [(id)r31 setImage:0];

label_0x3168c0: ;
    if (!arg3) goto label_0x316954;
    r33 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r34 = [UIImage systemImageNamed:@"chevron.right" withConfiguration:r33];
    r35 = [(id)r34 imageWithRenderingMode:2];
    r36 = [[UIImageView alloc] initWithImage:r35];
    r37 = [DAITheme secondaryText];
    r38 = [(id)r36 setTintColor:r37];
    r39 = [(id)r36 setFrame:CGRectMake(0.0, 0.0, 9, 13)];
    r40 = [(id)r36 setContentMode:1];
    r41 = [(id)r2 setAccessoryView:r36];
    goto label_0x31695c;
    r42 = [(id)r2 setAccessoryType:0];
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
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [DAITheme monoSoftBg];
    r3 = [(id)r2 setFill];
    r4 = [(id)r1 fill];
    r5 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:arg3];
    r6 = [UIImage systemImageNamed:arg0[0x20] withConfiguration:r5];
    if (r6) goto label_0x316a28;
    r7 = [UIImage systemImageNamed:@"sparkles" withConfiguration:r5];
    if (!r7) goto label_0x316aa8;

label_0x316a28: ;
    if (arg0[0x28]) goto label_0x316a4c;
    r8 = [DAITheme primaryText];
    r9 = [(id)v0 imageWithTintColor:r8 renderingMode:1];
    if (arg0[0x28]) goto label_0x316a6c;
    r10 = [(id)r9 size];
    r11 = [(id)r9 drawInRect:r8];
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
    return [self initWithStyle:2];
}

// [0x315afc..0x315b38]
- (id)initWithStyle:(NSInteger)style {
    DYVal r1;
    DYVal v0;
    r1 = [super initWithNibName:0 bundle:0];
    if (!r1) goto label_0x315b30;
    r1->_requestedTableStyle = style;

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
    r1 = [self requestedTableStyle];
    r2 = [[UITableView alloc] initWithFrame:((r1 == 1) ? 2 : r1) style:v3];
    self->_tableView = r2;
    r3 = [self->_tableView setTranslatesAutoresizingMaskIntoConstraints:0];
    r4 = [self->_tableView setDataSource:self];
    r5 = [self->_tableView setDelegate:self];
    r6 = [self->_tableView setRowHeight:self];
    r7 = [self->_tableView setEstimatedRowHeight:self];
    r8 = [self->_tableView setShowsVerticalScrollIndicator:0];
    r9 = hook_or_fn_0x038560(r8, 15, 0, 0);
    if (!r9) goto label_0x315bcc;
    r10 = [self->_tableView setSectionHeaderTopPadding:0];

label_0x315bcc: ;
    r11 = [DAITheme applyAmberStyleToTableView:self->_tableView];
    return self->_tableView;

label_0x315bdc: ;
    return (id)DYVal();
}

// [0x315bec..0x315c34]
- (void)setTitle:(id)title {
    DYVal r1, r2;
    r1 = [super setTitle:title];
    r2 = [self dyinsUpdateTopBarTitle:title];
    return;
}

// [0x315c34..0x315d50]
- (void)dyinsUpdateTopBarTitle:(id)dyinsUpdateTopBarTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self dyinsTitleLabel];
    if (!r1) goto label_0x315c90;
    r2 = [self dyinsTitleLabel];
    r3 = [(id)r2 setText:((dyinsUpdateTopBarTitle == 0) ? @"" : dyinsUpdateTopBarTitle)];
    goto label_0x315d34;
    r4 = [(id)r2 dyinsTopBar];
    r5 = [(id)r4 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x315d30;

label_0x315cc4: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x315cd4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [UILabel class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if ((r9 & 1)) goto label_0x315d00;
    if ((0 + 1) < r6) goto label_0x315cc8;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x315cc4;
    goto label_0x315d30;
    r11 = [(id)r2 setDyinsTitleLabel:(*v8)[0]];
    r12 = [(id)r2 dyinsTitleLabel];
    r13 = [(id)r12 setText:((dyinsUpdateTopBarTitle == 0) ? @"" : dyinsUpdateTopBarTitle)];

label_0x315d30: ;

label_0x315d34: ;
    if ((*stack_chk_guard) != v8) goto label_0x315d4c;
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme applyAmberStyleToViewController:self];
    r3 = [self dyinsRightBarButtons];
    r4 = [self title];
    r5 = [DAITheme buildDYinsTopBarForViewController:self title:((r4 == 0) ? @"" : r4) rightButtons:r3];
    r6 = [self setDyinsTopBar:r5];
    r7 = [self view];
    r8 = [self tableView];
    r9 = [(id)r7 addSubview:r8];
    r10 = [self view];
    r11 = [self dyinsTopBar];
    r12 = [(id)r10 addSubview:r11];
    r13 = [self tableView];
    r14 = [(id)r13 topAnchor];
    r15 = [self view];
    r16 = [(id)r15 topAnchor];
    r17 = [(id)r14 constraintEqualToAnchor:r16];
    r18 = [self tableView];
    r19 = [(id)r18 leadingAnchor];
    r20 = [self view];
    r21 = [(id)r20 leadingAnchor];
    r22 = [(id)r19 constraintEqualToAnchor:r21];
    r23 = [self tableView];
    r24 = [(id)r23 trailingAnchor];
    r25 = [self view];
    r26 = [(id)r25 trailingAnchor];
    r27 = [(id)r24 constraintEqualToAnchor:r26];
    r28 = [self tableView];
    r29 = [(id)r28 bottomAnchor];
    r30 = [self view];
    r31 = [(id)r30 bottomAnchor];
    r32 = [(id)r29 constraintEqualToAnchor:r31];
    r33 = [self dyinsTopBar];
    r34 = [(id)r33 topAnchor];
    r35 = [self view];
    r36 = [(id)r35 topAnchor];
    r37 = [(id)r34 constraintEqualToAnchor:r36];
    r38 = [self dyinsTopBar];
    r39 = [(id)r38 leadingAnchor];
    r40 = [self view];
    r41 = [(id)r40 leadingAnchor];
    r42 = [(id)r39 constraintEqualToAnchor:r41];
    r43 = [self dyinsTopBar];
    r44 = [(id)r43 trailingAnchor];
    r45 = [self view];
    r46 = [(id)r45 trailingAnchor];
    r47 = [(id)r44 constraintEqualToAnchor:r46];
    r48 = [self dyinsTopBar];
    r49 = [(id)r48 bottomAnchor];
    r50 = [self view];
    r51 = [(id)r50 safeAreaLayoutGuide];
    r52 = [(id)r51 topAnchor];
    r53 = [(id)r49 constraintEqualToAnchor:r52 constant:((r4 == 0) ? @"" : r4)];
    r54 = [NSArray arrayWithObjects:(v29 - 0xa0) count:8];
    r55 = [NSLayoutConstraint activateConstraints:r54];
    r56 = NSNotificationCenter.defaultCenter;
    r57 = [(id)r56 addObserver:self selector:@selector(refresh) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r58 = NSNotificationCenter.defaultCenter;
    r59 = [(id)r58 addObserver:self selector:@selector(refresh) name:@"DY778Radar.StoreChanged" object:0];
    if ((*stack_chk_guard) != @selector(realignDockTools)) goto label_0x316290;
    return;

label_0x316290: ;
    return;
}

// [0x316294..0x316328]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d8 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self tableView];
    r3 = [(id)r2 contentInset];
    if (d8 <= 0.5) goto label_0x316320;
    r4 = [self tableView];
    r5 = [(id)r4 setContentInset:v2];
    r6 = [self tableView];
    r7 = [(id)r6 setScrollIndicatorInsets:v2];

label_0x316320: ;
    return;
}

// [0x316328..0x316378]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x316378..0x316448]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self navigationController];
    r5 = [(id)r4 interactivePopGestureRecognizer];
    r6 = [(id)r5 setDelegate:0];
    r7 = [self navigationController];
    r8 = [(id)r7 interactivePopGestureRecognizer];
    r9 = [(id)r8 setEnabled:1];
    r10 = [self title];
    r11 = [self dyinsUpdateTopBarTitle:r10];
    r12 = [self updateTheme];
    r13 = [self refresh];
    return;
}

// [0x316448..0x3164c4]
- (void)updateTheme {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [DAITheme applyAmberStyleToViewController:self];
    r2 = [self tableView];
    r3 = [DAITheme applyAmberStyleToTableView:r2];
    r4 = [UIColor clearColor];
    r5 = [self dyinsTopBar];
    r6 = [(id)r5 setBackgroundColor:r4];
    return;
}

// [0x3164c4..0x3164ec]
- (void)refresh {
    DYVal r1, r2;
    r1 = [self tableView];
    r2 = [(id)r1 reloadData];
    return;
}

// [0x3164ec..0x316548]
- (BOOL)checkAccount:(id)checkAccount {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x191df0(checkAccount, checkAccount);
    r2 = checkAccount.length;
    if (!r2) goto label_0x316530;
    r3 = [checkAccount isEqualToString:((r1 == 0) ? @"" : r1)];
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
    r1 = [UITableViewCell new];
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

// [0x31661c..0x316648]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
