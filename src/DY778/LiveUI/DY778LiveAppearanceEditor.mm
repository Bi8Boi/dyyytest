// ============================================================================
//  DY778LiveAppearanceEditor.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveAppearanceEditor : UITableViewController
//  Layout    : Binary Class @ 0x885818 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 27 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, DY778LiveAppearanceDraft, DY778LiveAppearancePreview, NSArray, NSLayoutConstraint, NSMutableArray, NSString, NSUserDefaults (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2ca158..0x2ca2f0] // Refs: NSMutableArray
DYVal hook_or_fn_0x2ca158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if ((*arg0) != 1) goto label_0x2ca184;
    goto label_0x2ca188;

label_0x2ca184: ;

label_0x2ca188: ;
    r1 = hook_or_fn_0x2ca2f0(arg1);
    if ((*arg0) != 1) goto label_0x2ca1ac;
    goto label_0x2ca1b0;

label_0x2ca1ac: ;

label_0x2ca1b0: ;
    r2 = hook_or_fn_0x2ca2f0(arg2);
    r3 = [(id)arg1 superview];
    if (!r3) goto label_0x2ca1e0;
    goto label_0x2ca1f8;

label_0x2ca1e0: ;
    r4 = [(id)arg2 superview];
    if (!r4) goto label_0x2ca2dc;

label_0x2ca1f8: ;
    if (!arg1) goto label_0x2ca220;
    r5 = [(id)arg1 superview];
    if (r5 != r4) goto label_0x2ca2d8;
    if (arg2) goto label_0x2ca224;
    goto label_0x2ca250;

label_0x2ca220: ;
    if (!arg2) goto label_0x2ca250;

label_0x2ca224: ;
    r6 = [(id)arg2 superview];
    if (!arg1) goto label_0x2ca240;

label_0x2ca240: ;
    if (r6 != r4) goto label_0x2ca2dc;
    goto label_0x2ca254;

label_0x2ca250: ;

label_0x2ca254: ;
    r7 = [NSMutableArray array];
    if (!arg1) goto label_0x2ca288;
    if ((*arg0) != 1) goto label_0x2ca288;
    if (arg0[0x1] != 1) goto label_0x2ca288;
    r8 = [(id)r7 addObject:arg1];

label_0x2ca288: ;
    if ((1 & 1)) goto label_0x2ca2d0;
    if ((*arg0) != 1) goto label_0x2ca2d0;
    if (arg0[0x2] != 1) goto label_0x2ca2d0;
    r9 = [(id)r7 count];
    if (!r9) goto label_0x2ca2b8;
    if (arg0[0x40] >= arg0[0x20]) goto label_0x2ca2c0;

label_0x2ca2b8: ;
    goto label_0x2ca2c8;
    r10 = [(id)r7 count];
    r11 = [(id)r7 insertObject:arg2 atIndex:r10];
    r12 = [(id)r4 setAccessibilityElements:r7];
    return arg1;

label_0x2ca2c0: ;
label_0x2ca2c8: ;
label_0x2ca2d0: ;
label_0x2ca2d8: ;
label_0x2ca2dc: ;
    return (DYVal)DYVal();
}

// [0x2ca2f0..0x2ca344]
DYVal hook_or_fn_0x2ca2f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v21;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [(id)arg0 setHidden:v21];
    if (!(v21 & 1)) goto label_0x2ca328;

label_0x2ca328: ;
    r2 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];
    if (!arg1) goto label_0x2ca338;
    r3 = [(id)arg0 layoutIfNeeded];

label_0x2ca338: ;
    return arg0;
}

// [0x2ca344..0x2ca38c] // GlobalBlock struct @ 0x745ae0 | Refs: UIColor
DYVal __global_block_invoke_0x2ca344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)arg1 userInterfaceStyle];
    return [UIColor colorWithWhite:arg2 alpha:arg3];
}

#pragma mark - @implementation DY778LiveAppearanceEditor

@implementation DY778LiveAppearanceEditor

// [0x2ca38c..0x2ca424]
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super initWithStyle:2];
    if (!r1) goto label_0x2ca418;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:@"liveInfo.cardAppearance"];
    r4 = [[DY778LiveAppearanceDraft alloc] initWithStoredValue:r3];
    r1->_draft = r4;
    r5 = [(id)r1 setTitle:@"直播卡片样式"];

label_0x2ca418: ;
    return r1;
}

// [0x2ca424..0x2ca830]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x0, local_0x50, local_0x68;
    DYVal stack_chk_guard, v2, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    if (!self) goto label_0x2ca468;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x2ca468: ;
    r3 = [self tableView];
    r4 = [(id)r3 setEstimatedRowHeight:v2];
    r5 = [DAITheme canvasBg];
    r6 = [self tableView];
    r7 = [(id)r6 setBackgroundColor:r5];
    r8 = [UIColor separatorColor];
    r9 = [self tableView];
    r10 = [(id)r9 setSeparatorColor:r8];
    r11 = [[UIBarButtonItem alloc] initWithTitle:@"保存" style:2 target:self action:@selector(saveEditing)];
    r12 = [self navigationItem];
    r13 = [(id)r12 setRightBarButtonItem:r11];
    r14 = [[DY778LiveAppearancePreview alloc] initWithFrame:CGRectMake(92, d1, d2, d3)];
    r15 = [self setPreview:r14];
    r16 = [[UISegmentedControl alloc] initWithItems:@[@"左对齐", @"居中", @"右对齐"]];
    r17 = [self setAlignmentControl:r16];
    r18 = [[UISegmentedControl alloc] initWithItems:@[@"人数在上", @"时长在上"]];
    r19 = [self setOrderControl:r18];
    r20 = [UISlider new];
    r21 = [self setScaleControl:r20];
    r22 = [self scaleControl];
    r23 = [(id)r22 setMinimumValue:r20];
    r24 = [self scaleControl];
    r25 = [(id)r24 setMaximumValue:r20];
    r26 = [self scaleControl];
    r27 = [(id)r26 setContinuous:1];
    r28 = [UILabel new];
    r29 = [self setScaleLabel:r28];
    r30 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r31 = [self scaleLabel];
    r32 = [(id)r31 setFont:r30];
    r33 = [self scaleLabel];
    r34 = [(id)r33 setAdjustsFontForContentSizeCategory:1];
    r35 = [UIColor labelColor];
    r36 = [self scaleLabel];
    r37 = [(id)r36 setTextColor:r35];
    r38 = [self alignmentControl];
    r39 = [(id)r38 setAccessibilityLabel:@"胶囊对齐方式"];
    r40 = [self orderControl];
    r41 = [(id)r40 setAccessibilityLabel:@"胶囊上下顺序"];
    r42 = [self scaleControl];
    r43 = [(id)r42 setAccessibilityLabel:@"胶囊大小，75% 至 150%"];
    r44 = [self alignmentControl];
    r45 = [(id)r44 setAccessibilityIdentifier:@"liveAppearance.alignment"];
    r46 = [self orderControl];
    r47 = [(id)r46 setAccessibilityIdentifier:@"liveAppearance.order"];
    r48 = [self scaleControl];
    r49 = [(id)r48 setAccessibilityIdentifier:@"liveAppearance.scale"];
    r50 = [self alignmentControl];
    r51 = [self orderControl];
    r52 = [self scaleControl];
    r53 = [NSArray arrayWithObjects:&local_0x50 count:3];
    r54 = [(id)r53 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (!r54) goto label_0x2ca814;

label_0x2ca7dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2ca7f0;
    r55 = DY_SDK_CALL(objc_enumerationMutation, r53);
    r56 = [(*v8)[0] addTarget:self action:@selector(changeAppearance:) forControlEvents:0x1000];
    if ((0 + 1) < r54) goto label_0x2ca7e4;
    r57 = [(id)r53 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (r57) goto label_0x2ca7dc;
    r58 = [self refreshPreview];
    if ((*stack_chk_guard) != (*v8)) goto label_0x2ca82c;
    return;

label_0x2ca82c: ;

label_0x2ca7e4: ;
label_0x2ca7f0: ;
label_0x2ca814: ;
    return;
}

// [0x2ca830..0x2ca864]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2;
    r1 = [super viewWillAppear:viewWillAppear];
    if (!self) goto label_0x2ca85c;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x2ca85c: ;
    return;
}

// [0x2ca864..0x2ca868]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 4;
}

// [0x2ca868..0x2ca878]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return ((numberOfRowsInSection != 1) ? 1 : (1 + 1));
}

// [0x2ca878..0x2ca888]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return [@[@"实时预览", @"排列方式", @"胶囊大小", @""] objectAtIndexedSubscript:titleForHeaderInSection];
}

// [0x2ca888..0x2ca8ac]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal tmp1;
    tmp1 = ((titleForFooterInSection == 0) ? @"示例人数和时长，仅用于预览样式。" : ((titleForFooterInSection == 2) ? @"调整后点击右上角保存。已拖动的位置保持不变。" : 0));
    return tmp1;
}

// [0x2ca8ac..0x2ca8d4]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1;
    r1 = [heightForRowAtIndexPath section];
    return (*UITableViewAutomaticDimension);
}

// [0x2ca8d4..0x2cb000]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal local_0xa8;
    DYVal stack_chk_guard, v0, v29, v3;
    r1 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r2 = [(id)r1 textLabel];
    r3 = [(id)r2 setAdjustsFontForContentSizeCategory:1];
    r4 = [(id)r1 textLabel];
    r5 = [(id)r4 setNumberOfLines:0];
    r6 = [DAITheme cardBg];
    r7 = [(id)r1 setBackgroundColor:r6];
    r8 = [(id)r1 setSelectionStyle:0];
    r9 = [cellForRowAtIndexPath section];
    if (r9 != 3) goto label_0x2caa30;
    r10 = [(id)r1 textLabel];
    r11 = [(id)r10 setText:@"恢复默认样式"];
    r12 = [DAITheme monoAccentBg];
    r13 = [(id)r1 textLabel];
    r14 = [(id)r13 setTextColor:r12];
    r15 = [UIImage systemImageNamed:@"arrow.counterclockwise"];
    r16 = [(id)r1 imageView];
    r17 = [(id)r16 setImage:r15];
    r18 = [DAITheme monoAccentBg];
    r19 = [(id)r1 imageView];
    r20 = [(id)r19 setTintColor:r18];
    r21 = [(id)r1 setSelectionStyle:3];
    r22 = [(id)r1 setAccessibilityIdentifier:@"liveAppearance.reset"];
    goto label_0x2cafe4;
    r23 = [cellForRowAtIndexPath section];
    if (!r23) goto label_0x2caa60;
    r24 = [cellForRowAtIndexPath section];
    if (r24 != 1) goto label_0x2caa74;
    r25 = [cellForRowAtIndexPath row];
    if (!r25) goto label_0x2caa88;
    r26 = [(id)r19 orderControl];
    goto label_0x2caa98;

label_0x2caa60: ;
    r27 = [(id)r19 preview];
    goto label_0x2caa98;

label_0x2caa74: ;
    r28 = [(id)r19 scaleControl];
    goto label_0x2caa98;

label_0x2caa88: ;
    r29 = [(id)r19 alignmentControl];
    r30 = [(id)r29 setTranslatesAutoresizingMaskIntoConstraints:0];
    r31 = [(id)r1 contentView];
    r32 = [(id)r31 addSubview:r29];
    r33 = [cellForRowAtIndexPath section];
    if (!r33) goto label_0x2caae0;
    r34 = [cellForRowAtIndexPath section];
    if (r34 != 2) goto label_0x2cac6c;
    r35 = [(id)r19 scaleLabel];
    goto label_0x2cac70;

label_0x2caae0: ;
    r36 = [(id)r29 leadingAnchor];
    r37 = [(id)r1 contentView];
    r38 = [(id)r37 leadingAnchor];
    r39 = [(id)r36 constraintEqualToAnchor:r38 constant:v3];
    r40 = [(id)r29 trailingAnchor];
    r41 = [(id)r1 contentView];
    r42 = [(id)r41 trailingAnchor];
    r43 = [(id)r40 constraintEqualToAnchor:r42 constant:v3];
    r44 = [(id)r29 topAnchor];
    r45 = [(id)r1 contentView];
    r46 = [(id)r45 topAnchor];
    r47 = [(id)r44 constraintEqualToAnchor:r46 constant:v3];
    r48 = [(id)r29 bottomAnchor];
    r49 = [(id)r1 contentView];
    r50 = [(id)r49 bottomAnchor];
    r51 = [(id)r48 constraintEqualToAnchor:r50 constant:v3];
    r52 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    r53 = [NSLayoutConstraint activateConstraints:r52];
    goto label_0x2caf9c;
    r54 = [UILabel new];

label_0x2cac70: ;
    r55 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r56 = [(id)v0 setFont:r55];
    r57 = [(id)v0 setAdjustsFontForContentSizeCategory:1];
    r58 = [(id)v0 setNumberOfLines:0];
    r59 = [UIColor labelColor];
    r60 = [(id)v0 setTextColor:r59];
    r61 = [(id)v0 setTranslatesAutoresizingMaskIntoConstraints:0];
    r62 = [cellForRowAtIndexPath section];
    if (r62 != 1) goto label_0x2cacf4;
    r63 = [cellForRowAtIndexPath row];
    r64 = [(id)v0 setText:((r63 == 0) ? @"对齐方式" : @"上下顺序")];

label_0x2cacf4: ;
    r65 = [(id)r1 contentView];
    r66 = [(id)r65 addSubview:v0];
    r67 = [(id)v0 leadingAnchor];
    r68 = [(id)r1 contentView];
    r69 = [(id)r68 leadingAnchor];
    r70 = [(id)r67 constraintEqualToAnchor:r69 constant:v3];
    r71 = [(id)v0 trailingAnchor];
    r72 = [(id)r1 contentView];
    r73 = [(id)r72 trailingAnchor];
    r74 = [(id)r71 constraintEqualToAnchor:r73 constant:v3];
    r75 = [(id)v0 topAnchor];
    r76 = [(id)r1 contentView];
    r77 = [(id)r76 topAnchor];
    r78 = [(id)r75 constraintEqualToAnchor:r77 constant:v3];
    r79 = [(id)r29 leadingAnchor];
    r80 = [(id)v0 leadingAnchor];
    r81 = [(id)r79 constraintEqualToAnchor:r80];
    r82 = [(id)r29 trailingAnchor];
    r83 = [(id)v0 trailingAnchor];
    r84 = [(id)r82 constraintEqualToAnchor:r83];
    r85 = [(id)r29 topAnchor];
    r86 = [(id)v0 bottomAnchor];
    r87 = [(id)r85 constraintEqualToAnchor:r86 constant:v3];
    r88 = [(id)r29 bottomAnchor];
    r89 = [(id)r1 contentView];
    r90 = [(id)r89 bottomAnchor];
    r91 = [(id)r88 constraintEqualToAnchor:r90 constant:v3];
    r92 = [NSArray arrayWithObjects:&local_0xa8 count:7];
    r93 = [NSLayoutConstraint activateConstraints:r92];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2caffc;
    return r1;

label_0x2caffc: ;

label_0x2caa30: ;
label_0x2caa98: ;
label_0x2cac6c: ;
label_0x2caf9c: ;
label_0x2cafe4: ;
    return (id)DYVal();
}

// [0x2cb000..0x2cb074]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2 != 3) goto label_0x2cb06c;
    r3 = [self draft];
    r4 = [(id)r3 setAppearance:&local_0x0];
    r5 = [self refreshPreview];

label_0x2cb06c: ;
    return;
}

// [0x2cb074..0x2cb1fc]
- (void)refreshPreview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10;
    r1 = [self draft];
    if (!r1) goto label_0x2cb0b0;
    r2 = [(id)r1 appearance];
    goto label_0x2cb0b8;

label_0x2cb0b0: ;
    r3 = [self alignmentControl];
    r4 = [(id)r3 setSelectedSegmentIndex:r1];
    r5 = [self orderControl];
    r6 = [(id)r5 setSelectedSegmentIndex:r1];
    r7 = [self scaleControl];
    r8 = [(id)r7 setValue:r1];
    r9 = [NSString stringWithFormat:@"大小  %.0f%%"];
    r10 = [self scaleLabel];
    r11 = [(id)r10 setText:r9];
    r12 = [NSString stringWithFormat:@"%.0f%%"];
    r13 = [self scaleControl];
    r14 = [(id)r13 setAccessibilityValue:r12];
    r15 = [self preview];
    r16 = [(id)r15 setAppearance:&local_0x10];
    r17 = [self preview];
    r18 = [(id)r17 layoutIfNeeded];
    return;

label_0x2cb0b8: ;
    return;
}

// [0x2cb1fc..0x2cb2fc]
- (void)changeAppearance:(id)changeAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v0;
    r1 = [self scaleControl];
    if (changeAppearance == r1) goto label_0x2cb25c;
    r2 = [self draft];
    if (!r2) goto label_0x2cb284;
    r3 = [(id)r2 appearance];
    goto label_0x2cb290;

label_0x2cb25c: ;
    r4 = [(id)v0 scaleControl];
    r5 = [(id)r4 value];
    goto label_0x2cb290;

label_0x2cb284: ;
    r6 = [self alignmentControl];
    r7 = [(id)r6 selectedSegmentIndex];
    r8 = [self orderControl];
    r9 = [(id)r8 selectedSegmentIndex];
    r10 = [self draft];
    r11 = [(id)r10 setAppearance:&local_0x8];
    r12 = [self refreshPreview];
    return;

label_0x2cb290: ;
    return;
}

// [0x2cb2fc..0x2cb3f4]
- (void)saveEditing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2;
    r1 = [self draft];
    r2 = [(id)r1 commit];
    if (!r2) goto label_0x2cb3e8;
    r3 = [self navigationItem];
    r4 = [(id)r3 rightBarButtonItem];
    r5 = [(id)r4 setEnabled:0];
    r6 = hook_or_fn_0x191c70(@"liveInfo.cardAppearance", r2, 0);
    r7 = hook_or_fn_0x192874(@"直播卡片样式已保存", r2, 0);
    r8 = [self navigationController];
    r9 = [(id)r8 viewControllers];
    r10 = [(id)r9 count];
    r11 = [self navigationController];
    if (r10 < 2) goto label_0x2cb3dc;
    r12 = [(id)r11 popViewControllerAnimated:1];
    goto label_0x2cb3e4;

label_0x2cb3dc: ;
    r13 = [(id)v0 dismissViewControllerAnimated:v2 completion:0];

label_0x2cb3e8: ;
    return;

label_0x2cb3e4: ;
    return;
}

// [0x2cb3f4..0x2cb468]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self isMovingFromParentViewController];
    if ((r2 & 1)) goto label_0x2cb448;
    r3 = [self isBeingDismissed];
    if ((r3 & 1)) goto label_0x2cb448;
    r4 = [self navigationController];
    r5 = [(id)r4 isBeingDismissed];
    if (!r5) goto label_0x2cb460;

label_0x2cb448: ;
    r6 = [self draft];
    r7 = [(id)r6 cancel];

label_0x2cb460: ;
    return;
}

// [0x2cb468..0x2cb474]
- (id)draft {
    return self->_draft;
}

// [0x2cb474..0x2cb4a0]
- (void)setDraft:(id)draft {
    self->_draft = draft;
    return;
}

// [0x2cb4a0..0x2cb4ac]
- (id)preview {
    return self->_preview;
}

// [0x2cb4ac..0x2cb4d8]
- (void)setPreview:(id)preview {
    self->_preview = preview;
    return;
}

// [0x2cb4d8..0x2cb4e4]
- (id)alignmentControl {
    return self->_alignmentControl;
}

// [0x2cb4e4..0x2cb510]
- (void)setAlignmentControl:(id)alignmentControl {
    self->_alignmentControl = alignmentControl;
    return;
}

// [0x2cb510..0x2cb51c]
- (id)orderControl {
    return self->_orderControl;
}

// [0x2cb51c..0x2cb548]
- (void)setOrderControl:(id)orderControl {
    self->_orderControl = orderControl;
    return;
}

// [0x2cb548..0x2cb554]
- (id)scaleControl {
    return self->_scaleControl;
}

// [0x2cb554..0x2cb580]
- (void)setScaleControl:(id)scaleControl {
    self->_scaleControl = scaleControl;
    return;
}

// [0x2cb580..0x2cb58c]
- (id)scaleLabel {
    return self->_scaleLabel;
}

// [0x2cb58c..0x2cb5b8]
- (void)setScaleLabel:(id)scaleLabel {
    self->_scaleLabel = scaleLabel;
    return;
}

// [0x2cb5b8..0x2cb5f0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
