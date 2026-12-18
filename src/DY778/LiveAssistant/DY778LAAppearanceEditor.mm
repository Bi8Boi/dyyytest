// ============================================================================
//  DY778LAAppearanceEditor.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAppearanceEditor : UITableViewController
//  Layout    : Binary Class @ 0x884aa8 | Instance Size: 120 bytes
//  Members   : 10 ivars, 10 properties, 35 methods, 1 helper/hook funcs
//  Class Refs: DAITheme, DY778LAAppearanceSample, DY778LAPanelCanvas, NSArray, NSDictionary, NSLayoutConstraint, NSMutableArray, NSNumber (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x27c904..0x27ca98] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x27c904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x27ca7c;
    r3 = [@[@"width", @"height", @"opacity", @"radius", @"dim"] count];
    if (0 >= r3) goto label_0x27ca18;
    r4 = [@[@"width", @"height", @"opacity", @"radius", @"dim"] objectAtIndexedSubscript:0];
    r5 = [(id)arg1 objectForKeyedSubscript:r4];
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r4, arg3);
    if (!(r7 & 1)) goto label_0x27ca10;
    r8 = [@[@"width", @"height", @"opacity", @"radius", @"dim"] objectAtIndexedSubscript:0];
    r9 = [(id)arg1 objectForKeyedSubscript:r8];
    r10 = [(id)r9 doubleValue];
    *(&local_0x60)[0] = d0;

label_0x27ca10: ;
    goto label_0x27c994;

label_0x27ca18: ;
    r11 = [(id)arg1 objectForKeyedSubscript:@"draggable"];
    r12 = [NSNumber class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"draggable");
    if (!(r13 & 1)) goto label_0x27ca6c;
    r14 = [(id)arg1 objectForKeyedSubscript:@"draggable"];
    r15 = [(id)r14 boolValue];
    r16 = hook_or_fn_0x27afa4(arg0, &local_0x0, @"draggable");
    goto label_0x27ca80;
    if ((*stack_chk_guard) != v8) goto label_0x27ca94;
    return arg1;

label_0x27ca94: ;

label_0x27c994: ;
label_0x27ca6c: ;
label_0x27ca7c: ;
label_0x27ca80: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAAppearanceEditor

@implementation DY778LAAppearanceEditor

// [0x27b2cc..0x27b378]
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [super initWithStyle:2];
    if (!r1) goto label_0x27b36c;
    r2 = [(id)r1 setTitle:@"直播数据弹窗样式"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 objectForKey:@"liveAnalysis.appearance"];
    r5 = hook_or_fn_0x27c904(&local_0x0, r4, @"liveAnalysis.appearance");

label_0x27b36c: ;
    return r1;
}

// [0x27b378..0x27b874]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal stack_chk_guard, v2;
    r1 = [super viewDidLoad];
    if (!self) goto label_0x27b3bc;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x27b3bc: ;
    r3 = [DAITheme canvasBg];
    r4 = [self tableView];
    r5 = [(id)r4 setBackgroundColor:r3];
    r6 = [self tableView];
    r7 = [(id)r6 setRowHeight:r3];
    r8 = [self tableView];
    r9 = [(id)r8 setEstimatedRowHeight:r3];
    r10 = [[UIBarButtonItem alloc] initWithTitle:@"保存" style:2 target:self action:@selector(save)];
    r11 = [self navigationItem];
    r12 = [(id)r11 setRightBarButtonItem:r10];
    r13 = [DY778LAAppearanceSample new];
    r14 = [self setSample:r13];
    r15 = [self sample];
    r16 = [self addChildViewController:r15];
    r17 = [self sample];
    r18 = [(id)r17 view];
    r19 = [[DY778LAPanelCanvas alloc] initWithContent:r18];
    r20 = [self setPreview:r19];
    r21 = [self sample];
    r22 = [(id)r21 didMoveToParentViewController:self];
    r23 = [self sample];
    r24 = [(id)r23 view];
    r25 = [(id)r24 setUserInteractionEnabled:0];
    r26 = [self preview];
    r27 = [(id)r26 setUserInteractionEnabled:0];
    r28 = [UIView new];
    r29 = [self setPreviewHost:r28];
    r30 = [UIColor secondarySystemBackgroundColor];
    r31 = [self previewHost];
    r32 = [(id)r31 setBackgroundColor:r30];
    r33 = [self previewHost];
    r34 = [(id)r33 setClipsToBounds:1];
    r35 = [self previewHost];
    r36 = [(id)r35 layer];
    r37 = [(id)r36 setCornerRadius:16];
    r38 = [self preview];
    r39 = [(id)r38 outside];
    r40 = [(id)r39 setHidden:1];
    r41 = [UIView new];
    r42 = [self setPreviewShade:r41];
    r43 = [self previewShade];
    r44 = [(id)r43 setUserInteractionEnabled:0];
    r45 = [self previewShade];
    r46 = [(id)r45 setAutoresizingMask:18];
    r47 = [self previewHost];
    r48 = [self previewShade];
    r49 = [(id)r47 addSubview:r48];
    r50 = [self previewHost];
    r51 = [self preview];
    r52 = [(id)r50 addSubview:r51];
    r53 = [NSMutableArray new];
    r54 = [NSMutableArray new];

label_0x27b71c: ;
    if (0 == 5) goto label_0x27b808;
    r55 = [UISlider new];
    r56 = [(id)r55 setMinimumValue:v2];
    r57 = [(id)r55 setMaximumValue:v2];
    r58 = [(id)r55 setTag:0];
    r59 = [@[@"弹窗宽度", @"弹窗高度", @"弹窗不透明度", @"弹窗圆角", @"背景遮罩"] objectAtIndexedSubscript:0];
    r60 = [(id)r55 setAccessibilityLabel:r59];
    r61 = [(id)r55 addTarget:self action:@selector(change:) forControlEvents:0x1000];
    r62 = [(id)r53 addObject:r55];
    r63 = [UILabel new];
    r64 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r65 = [(id)r63 setFont:r64];
    r66 = [(id)r63 setAdjustsFontForContentSizeCategory:1];
    r67 = [UIColor labelColor];
    r68 = [(id)r63 setTextColor:r67];
    r69 = [(id)r63 setNumberOfLines:0];
    r70 = [(id)r54 addObject:r63];
    goto label_0x27b71c;
    r71 = [self setSliders:r53];
    r72 = [self setLabels:r54];
    r73 = [UISwitch new];
    r74 = [self setDragSwitch:r73];
    r75 = [self dragSwitch];
    r76 = [(id)r75 addTarget:self action:@selector(change:) forControlEvents:0x1000];
    r77 = [self refreshPreview];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x27b870;
    return;

label_0x27b870: ;

label_0x27b808: ;
    return;
}

// [0x27b874..0x27b8ac]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2;
    r1 = [super viewWillAppear:viewWillAppear];
    if (!self) goto label_0x27b8a4;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x27b8a4: ;
    return;
}

// [0x27b8ac..0x27ba7c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 window];
    r4 = [(id)r3 bounds];
    r5 = [self previewHost];
    r6 = [(id)r5 bounds];
    r7 = [self previewShade];
    r8 = [(id)r7 setFrame:CGRectMake(760, 1, d2, d3)];
    r9 = [self previewHost];
    r10 = [(id)r9 bounds];
    r11 = [self previewHost];
    r12 = [(id)r11 bounds];
    r13 = [self preview];
    r14 = [(id)r13 setBounds:v2];
    r15 = [self previewHost];
    r16 = [(id)r15 bounds];
    r17 = [self previewHost];
    r18 = [(id)r17 bounds];
    r19 = [self preview];
    r20 = [(id)r19 setCenter:v2];
    r21 = DY_SDK_CALL(CGAffineTransformMakeScale, r15, @selector(viewDidLayoutSubviews));
    r22 = [self preview];
    r23 = [(id)r22 setTransform:&local_0x0];
    r24 = [self preview];
    r25 = [(id)r24 setNeedsLayout];
    return;
}

// [0x27ba7c..0x27ba80]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 4;
}

// [0x27ba80..0x27ba9c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return ((numberOfRowsInSection == 1) ? 5 : ((numberOfRowsInSection != 3) ? 1 : (1 + 1)));
}

// [0x27ba9c..0x27baac]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return [@[@"实时预览", @"大小与外观", @"移动", @""] objectAtIndexedSubscript:titleForHeaderInSection];
}

// [0x27baac..0x27bac8]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    if (titleForFooterInSection hi 2) goto label_0x27bac4;
    return 0x7451a8[titleForFooterInSection];
    return 0;

label_0x27bac4: ;
    return (id)DYVal();
}

// [0x27bac8..0x27baf0]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1;
    r1 = [heightForRowAtIndexPath section];
    return (*UITableViewAutomaticDimension);
}

// [0x27baf0..0x27c038]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x58, local_0x78;
    DYVal stack_chk_guard, v3, v8;
    r1 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setSelectionStyle:0];
    r5 = [(id)r1 textLabel];
    r6 = [(id)r5 setNumberOfLines:0];
    r7 = [(id)r1 textLabel];
    r8 = [(id)r7 setAdjustsFontForContentSizeCategory:1];
    r9 = [cellForRowAtIndexPath section];
    if (r9 != 2) goto label_0x27bbc8;
    r10 = [(id)r1 textLabel];
    r11 = [(id)r10 setText:@"允许拖动弹窗"];
    r12 = [self dragSwitch];
    r13 = [(id)r1 setAccessoryView:r12];
    goto label_0x27c018;
    r14 = [cellForRowAtIndexPath section];
    if (r14 != 3) goto label_0x27bbfc;
    r15 = [cellForRowAtIndexPath row];
    if (!r15) goto label_0x27bc30;
    r16 = [self resetPositions];
    goto label_0x27bc38;
    r17 = [cellForRowAtIndexPath section];
    if (!r17) goto label_0x27bc88;
    r18 = [self sliders];
    r19 = [cellForRowAtIndexPath row];
    r20 = [(id)r18 objectAtIndexedSubscript:r19];
    goto label_0x27bc9c;

label_0x27bc30: ;

label_0x27bc38: ;
    r21 = [(id)r1 textLabel];
    r22 = [(id)r21 setText:@"恢复默认样式"];
    r23 = [DAITheme monoAccentBg];
    r24 = [(id)r1 textLabel];
    r25 = [(id)r24 setTextColor:r23];
    r26 = [(id)r1 setSelectionStyle:3];
    goto label_0x27c01c;

label_0x27bc88: ;
    r27 = [self previewHost];
    r28 = [(id)r27 setTranslatesAutoresizingMaskIntoConstraints:0];
    r29 = [(id)r1 contentView];
    r30 = [(id)r29 addSubview:r27];
    r31 = [(id)r1 contentView];
    r32 = [(id)r31 topAnchor];
    r33 = [cellForRowAtIndexPath section];
    if (r33 != 1) goto label_0x27be8c;
    r34 = [self labels];
    r35 = [cellForRowAtIndexPath row];
    r36 = [(id)r34 objectAtIndexedSubscript:r35];
    r37 = [(id)r36 setTranslatesAutoresizingMaskIntoConstraints:0];
    r38 = [(id)r1 contentView];
    r39 = [(id)r38 addSubview:r36];
    r40 = [(id)r36 leadingAnchor];
    r41 = [(id)r1 contentView];
    r42 = [(id)r41 leadingAnchor];
    r43 = [(id)r40 constraintEqualToAnchor:r42 constant:v3];
    r44 = [(id)r36 trailingAnchor];
    r45 = [(id)r1 contentView];
    r46 = [(id)r45 trailingAnchor];
    r47 = [(id)r44 constraintEqualToAnchor:r46 constant:v3];
    r48 = [(id)r36 topAnchor];
    r49 = [(id)r48 constraintEqualToAnchor:r32 constant:v3];
    r50 = [NSArray arrayWithObjects:&local_0x78 count:3];
    r51 = [NSLayoutConstraint activateConstraints:r50];
    r52 = [(id)r36 bottomAnchor];

label_0x27be8c: ;
    r53 = [(id)r27 leadingAnchor];
    r54 = [(id)r1 contentView];
    r55 = [(id)r54 leadingAnchor];
    r56 = [(id)r53 constraintEqualToAnchor:r55 constant:v3];
    r57 = [(id)r27 trailingAnchor];
    r58 = [(id)r1 contentView];
    r59 = [(id)r58 trailingAnchor];
    r60 = [(id)r57 constraintEqualToAnchor:r59 constant:v3];
    r61 = [(id)r27 topAnchor];
    r62 = [(id)r61 constraintEqualToAnchor:r52 constant:v3];
    r63 = [(id)r27 bottomAnchor];
    r64 = [(id)r1 contentView];
    r65 = [(id)r64 bottomAnchor];
    r66 = [(id)r63 constraintEqualToAnchor:r65 constant:v3];
    r67 = [NSArray arrayWithObjects:&local_0x58 count:4];
    r68 = [NSLayoutConstraint activateConstraints:r67];

label_0x27c018: ;
    if ((*stack_chk_guard) != v8) goto label_0x27c034;
    return r1;

label_0x27c034: ;

label_0x27bbc8: ;
label_0x27bbfc: ;
label_0x27bc9c: ;
label_0x27c01c: ;
    return (id)DYVal();
}

// [0x27c038..0x27c260]
- (void)refreshPreview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x40;
    DYVal stack_chk_guard, v3, v8;
    r1 = [self draft];
    r2 = hook_or_fn_0x27afa4(&local_0x10, &local_0x40);
    r3 = [self setDraft:&local_0x40];
    r4 = [self preview];
    r5 = [(id)r4 setStyle:&local_0x40];
    r6 = [UIColor colorWithWhite:&local_0x40 alpha:v3];
    r7 = [self previewShade];
    r8 = [(id)r7 setBackgroundColor:r6];

label_0x27c104: ;
    if (0 == 5) goto label_0x27c228;
    r9 = [self sliders];
    r10 = [(id)r9 objectAtIndexedSubscript:0];
    r11 = [(id)r10 setValue:0];
    r12 = [NSString stringWithFormat:((0 == 3) ? @"%.0f pt" : @"%.0f%%")];
    r13 = [@[@"宽度", @"高度", @"不透明度", @"圆角", @"背景遮罩"] objectAtIndexedSubscript:0];
    r14 = [NSString stringWithFormat:@"%@  %@"];
    r15 = [self labels];
    r16 = [(id)r15 objectAtIndexedSubscript:0];
    r17 = [(id)r16 setText:r14];
    r18 = [self sliders];
    r19 = [(id)r18 objectAtIndexedSubscript:0];
    r20 = [(id)r19 setAccessibilityValue:r12];
    goto label_0x27c104;

label_0x27c228: ;
    r21 = [self dragSwitch];
    r22 = [(id)r21 setOn:(0 + 1)];
    if ((*stack_chk_guard) != v8) goto label_0x27c25c;
    return;

label_0x27c25c: ;
    return;
}

// [0x27c260..0x27c380]
- (void)change:(id)change {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30;
    DYVal stack_chk_guard, v8;
    double d1 = 0.0;
    r1 = [self draft];
    r2 = [self dragSwitch];
    if (change == r2) goto label_0x27c330;
    r3 = [change tag];
    if (r3 hi 4) goto label_0x27c350;
    r4 = [self sliders];
    r5 = [(id)r4 objectAtIndexedSubscript:r3];
    r6 = [(id)r5 value];
    *(&local_0x30)[r3] = ((change * d1) / d1);
    goto label_0x27c34c;

label_0x27c330: ;
    r7 = [self dragSwitch];
    r8 = [(id)r7 isOn];

label_0x27c34c: ;
    r9 = [self setDraft:&local_0x30];
    r10 = [self refreshPreview];
    if ((*stack_chk_guard) != v8) goto label_0x27c37c;
    return;

label_0x27c37c: ;

label_0x27c350: ;
    return;
}

// [0x27c380..0x27c44c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30;
    DYVal stack_chk_guard;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2 != 3) goto label_0x27c42c;
    r3 = [didSelectRowAtIndexPath row];
    if (!r3) goto label_0x27c3f4;
    r4 = [self setResetPositions:1];
    r5 = [NSArray arrayWithObjects:&local_0x30 count:1];
    r6 = [tableView reloadRowsAtIndexPaths:r5 withRowAnimation:5];
    goto label_0x27c42c;

label_0x27c3f4: ;
    r7 = [(id)r5 setDraft:&local_0x0];
    r8 = [(id)r5 refreshPreview];
    if ((*stack_chk_guard) != 1) goto label_0x27c448;
    return;

label_0x27c448: ;

label_0x27c42c: ;
    return;
}

// [0x27c44c..0x27c6d8]
- (void)save {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x30, local_0x70, local_0xa0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    double d0 = 0.0;
    r1 = [self saved];
    if ((r1 & 1)) goto label_0x27c6c4;
    r2 = [self setSaved:1];
    r3 = [self resetPositions];
    if (!r3) goto label_0x27c4f8;
    r4 = [@[@"liveAnalysis.panelPosition.portrait", @"liveAnalysis.panelPosition.landscape"] countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (!r4) goto label_0x27c4f8;

label_0x27c4ac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x27c4bc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"liveAnalysis.panelPosition.portrait", @"liveAnalysis.panelPosition.landscape"]);

label_0x27c4bc: ;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 removeObjectForKey:v8[0]];
    if ((0 + 1) < r4) goto label_0x27c4b0;
    r8 = [@[@"liveAnalysis.panelPosition.portrait", @"liveAnalysis.panelPosition.landscape"] countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (r8) goto label_0x27c4ac;

label_0x27c4f8: ;
    r9 = [self draft];
    r10 = hook_or_fn_0x27afa4(&local_0x70, (v29 - 0x90));
    r11 = [NSNumber numberWithDouble:d0];
    r12 = [NSNumber numberWithDouble:d0];
    r13 = [NSNumber numberWithDouble:d0];
    r14 = [NSNumber numberWithDouble:d0];
    r15 = [NSNumber numberWithDouble:d0];
    r16 = [NSNumber numberWithBool:v2];
    r17 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xc0) count:6];
    r18 = hook_or_fn_0x191c70(@"liveAnalysis.appearance", r17, (v29 - 0x90), (v29 - 0xc0));
    r19 = hook_or_fn_0x192874(@"直播数据弹窗样式已保存", r17, (v29 - 0x90), (v29 - 0xc0));
    r20 = [self navigationController];
    r21 = [(id)r20 viewControllers];
    r22 = [(id)r21 count];
    r23 = [self navigationController];
    if (r22 < 2) goto label_0x27c6b8;
    r24 = [(id)r23 popViewControllerAnimated:1];
    goto label_0x27c6c0;

label_0x27c6b8: ;
    r25 = [(id)v0 dismissViewControllerAnimated:v2 completion:0];
    if ((*stack_chk_guard) != v8) goto label_0x27c6d4;
    return;

label_0x27c6d4: ;

label_0x27c4b0: ;
label_0x27c6c0: ;
label_0x27c6c4: ;
    return;
}

// [0x27c6d8..0x27c6f4]
- (void *)draft {
    return self->_draft;
}

// [0x27c6f4..0x27c710]
- (void)setDraft:(void *)draft {
    self->_draft = draft;
    return;
}

// [0x27c710..0x27c71c]
- (id)sample {
    return self->_sample;
}

// [0x27c71c..0x27c748]
- (void)setSample:(id)sample {
    self->_sample = sample;
    return;
}

// [0x27c748..0x27c754]
- (id)preview {
    return self->_preview;
}

// [0x27c754..0x27c780]
- (void)setPreview:(id)preview {
    self->_preview = preview;
    return;
}

// [0x27c780..0x27c78c]
- (id)previewHost {
    return self->_previewHost;
}

// [0x27c78c..0x27c7b8]
- (void)setPreviewHost:(id)previewHost {
    self->_previewHost = previewHost;
    return;
}

// [0x27c7b8..0x27c7c4]
- (id)previewShade {
    return self->_previewShade;
}

// [0x27c7c4..0x27c7f0]
- (void)setPreviewShade:(id)previewShade {
    self->_previewShade = previewShade;
    return;
}

// [0x27c7f0..0x27c7fc]
- (id)sliders {
    return self->_sliders;
}

// [0x27c7fc..0x27c828]
- (void)setSliders:(id)sliders {
    self->_sliders = sliders;
    return;
}

// [0x27c828..0x27c834]
- (id)labels {
    return self->_labels;
}

// [0x27c834..0x27c860]
- (void)setLabels:(id)labels {
    self->_labels = labels;
    return;
}

// [0x27c860..0x27c86c]
- (id)dragSwitch {
    return self->_dragSwitch;
}

// [0x27c86c..0x27c898]
- (void)setDragSwitch:(id)dragSwitch {
    self->_dragSwitch = dragSwitch;
    return;
}

// [0x27c898..0x27c8a4]
- (BOOL)saved {
    return self->_saved;
}

// [0x27c8a4..0x27c8b0]
- (void)setSaved:(BOOL)saved {
    self->_saved = saved;
    return;
}

// [0x27c8b0..0x27c8bc]
- (BOOL)resetPositions {
    return self->_resetPositions;
}

// [0x27c8bc..0x27c8c8]
- (void)setResetPositions:(BOOL)resetPositions {
    self->_resetPositions = resetPositions;
    return;
}

// [0x27c8c8..0x27c904]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
