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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x27ca7c;
    r3 = DYMsg(@[@"width", @"height", @"opacity", @"radius", @"dim"], @selector(count));
    if (0 >= r3) goto label_0x27ca18;
    r4 = DYMsg(@[@"width", @"height", @"opacity", @"radius", @"dim"], @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), r4);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, arg3);
    if (!(r7 & 1)) goto label_0x27ca10;
    r8 = DYMsg(@[@"width", @"height", @"opacity", @"radius", @"dim"], @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), r8);
    r10 = DYMsg(r9, @selector(doubleValue));
    *(&local_0x60)[0] = d0;

label_0x27ca10: ;
    goto label_0x27c994;

label_0x27ca18: ;
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"draggable");
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"draggable");
    if (!(r13 & 1)) goto label_0x27ca6c;
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"draggable");
    r15 = DYMsg(r14, @selector(boolValue));
    r16 = hook_or_fn_0x27afa4(arg0, &local_0x0, @"draggable");
    goto label_0x27ca80;
    if (stack_chk_guard != v8) goto label_0x27ca94;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAppearanceEditor")), @selector(initWithStyle:), 2);
    if (!r1) goto label_0x27b36c;
    r2 = DYMsg(r1, @selector(setTitle:), @"直播数据弹窗样式");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(objectForKey:), @"liveAnalysis.appearance");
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAppearanceEditor")), @selector(viewDidLoad));
    if (!self) goto label_0x27b3bc;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x27b3bc: ;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setRowHeight:), r3);
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(setEstimatedRowHeight:), r3);
    r10 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"保存", 2, self, @selector(save));
    r11 = DYMsg(self, @selector(navigationItem));
    r12 = DYMsg(r11, @selector(setRightBarButtonItem:), r10);
    r13 = DYMsg(objc_getClass("DY778LAAppearanceSample"), @selector(new));
    r14 = DYMsg(self, @selector(setSample:), r13);
    r15 = DYMsg(self, @selector(sample));
    r16 = DYMsg(self, @selector(addChildViewController:), r15);
    r17 = DYMsg(self, @selector(sample));
    r18 = DYMsg(r17, @selector(view));
    r19 = DYMsg(DYMsg(objc_getClass("DY778LAPanelCanvas"), @selector(alloc)), @selector(initWithContent:), r18);
    r20 = DYMsg(self, @selector(setPreview:), r19);
    r21 = DYMsg(self, @selector(sample));
    r22 = DYMsg(r21, @selector(didMoveToParentViewController:), self);
    r23 = DYMsg(self, @selector(sample));
    r24 = DYMsg(r23, @selector(view));
    r25 = DYMsg(r24, @selector(setUserInteractionEnabled:), 0);
    r26 = DYMsg(self, @selector(preview));
    r27 = DYMsg(r26, @selector(setUserInteractionEnabled:), 0);
    r28 = DYMsg(objc_getClass("UIView"), @selector(new));
    r29 = DYMsg(self, @selector(setPreviewHost:), r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemBackgroundColor));
    r31 = DYMsg(self, @selector(previewHost));
    r32 = DYMsg(r31, @selector(setBackgroundColor:), r30);
    r33 = DYMsg(self, @selector(previewHost));
    r34 = DYMsg(r33, @selector(setClipsToBounds:), 1);
    r35 = DYMsg(self, @selector(previewHost));
    r36 = DYMsg(r35, @selector(layer));
    r37 = DYMsg(r36, @selector(setCornerRadius:), 16);
    r38 = DYMsg(self, @selector(preview));
    r39 = DYMsg(r38, @selector(outside));
    r40 = DYMsg(r39, @selector(setHidden:), 1);
    r41 = DYMsg(objc_getClass("UIView"), @selector(new));
    r42 = DYMsg(self, @selector(setPreviewShade:), r41);
    r43 = DYMsg(self, @selector(previewShade));
    r44 = DYMsg(r43, @selector(setUserInteractionEnabled:), 0);
    r45 = DYMsg(self, @selector(previewShade));
    r46 = DYMsg(r45, @selector(setAutoresizingMask:), 18);
    r47 = DYMsg(self, @selector(previewHost));
    r48 = DYMsg(self, @selector(previewShade));
    r49 = DYMsg(r47, @selector(addSubview:), r48);
    r50 = DYMsg(self, @selector(previewHost));
    r51 = DYMsg(self, @selector(preview));
    r52 = DYMsg(r50, @selector(addSubview:), r51);
    r53 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r54 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x27b71c: ;
    if (0 == 5) goto label_0x27b808;
    r55 = DYMsg(objc_getClass("UISlider"), @selector(new));
    r56 = DYMsg(r55, @selector(setMinimumValue:), v2);
    r57 = DYMsg(r55, @selector(setMaximumValue:), v2);
    r58 = DYMsg(r55, @selector(setTag:), 0);
    r59 = DYMsg(@[@"弹窗宽度", @"弹窗高度", @"弹窗不透明度", @"弹窗圆角", @"背景遮罩"], @selector(objectAtIndexedSubscript:), 0);
    r60 = DYMsg(r55, @selector(setAccessibilityLabel:), r59);
    r61 = DYMsg(r55, @selector(addTarget:action:forControlEvents:), self, @selector(change:), 0x1000);
    r62 = DYMsg(r53, @selector(addObject:), r55);
    r63 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r64 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r65 = DYMsg(r63, @selector(setFont:), r64);
    r66 = DYMsg(r63, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r67 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r68 = DYMsg(r63, @selector(setTextColor:), r67);
    r69 = DYMsg(r63, @selector(setNumberOfLines:), 0);
    r70 = DYMsg(r54, @selector(addObject:), r63);
    goto label_0x27b71c;
    r71 = DYMsg(self, @selector(setSliders:), r53);
    r72 = DYMsg(self, @selector(setLabels:), r54);
    r73 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    r74 = DYMsg(self, @selector(setDragSwitch:), r73);
    r75 = DYMsg(self, @selector(dragSwitch));
    r76 = DYMsg(r75, @selector(addTarget:action:forControlEvents:), self, @selector(change:), 0x1000);
    r77 = DYMsg(self, @selector(refreshPreview));
    if (stack_chk_guard != stack_chk_guard) goto label_0x27b870;
    return;

label_0x27b870: ;

label_0x27b808: ;
    return;
}

// [0x27b874..0x27b8ac]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAppearanceEditor")), @selector(viewWillAppear:), viewWillAppear);
    if (!self) goto label_0x27b8a4;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAppearanceEditor")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(window));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYMsg(self, @selector(previewHost));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(self, @selector(previewShade));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(760, 1, d2, d3));
    r9 = DYMsg(self, @selector(previewHost));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYMsg(self, @selector(previewHost));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYMsg(self, @selector(preview));
    r14 = DYMsg(r13, @selector(setBounds:), v2);
    r15 = DYMsg(self, @selector(previewHost));
    r16 = DYMsg(r15, @selector(bounds));
    r17 = DYMsg(self, @selector(previewHost));
    r18 = DYMsg(r17, @selector(bounds));
    r19 = DYMsg(self, @selector(preview));
    r20 = DYMsg(r19, @selector(setCenter:), v2);
    r21 = DYCallSDK(CGAffineTransformMakeScale, r15, @selector(viewDidLayoutSubviews));
    r22 = DYMsg(self, @selector(preview));
    r23 = DYMsg(r22, @selector(setTransform:), &local_0x0);
    r24 = DYMsg(self, @selector(preview));
    r25 = DYMsg(r24, @selector(setNeedsLayout));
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
    return DYMsg(@[@"实时预览", @"大小与外观", @"移动", @""], @selector(objectAtIndexedSubscript:), titleForHeaderInSection);
}

// [0x27baac..0x27bac8]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    if (titleForFooterInSection > 2) goto label_0x27bac4;
    return DYVal(0x7451a8)[titleForFooterInSection];
    return 0;

label_0x27bac4: ;
    return (id)DYVal();
}

// [0x27bac8..0x27baf0]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1;
    r1 = DYMsg(heightForRowAtIndexPath, @selector(section));
    return DYVal(UITableViewAutomaticDimension);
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
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r5 = DYMsg(r1, @selector(textLabel));
    r6 = DYMsg(r5, @selector(setNumberOfLines:), 0);
    r7 = DYMsg(r1, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r9 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r9 != 2) goto label_0x27bbc8;
    r10 = DYMsg(r1, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setText:), @"允许拖动弹窗");
    r12 = DYMsg(self, @selector(dragSwitch));
    r13 = DYMsg(r1, @selector(setAccessoryView:), r12);
    goto label_0x27c018;
    r14 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r14 != 3) goto label_0x27bbfc;
    r15 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r15) goto label_0x27bc30;
    r16 = DYMsg(self, @selector(resetPositions));
    goto label_0x27bc38;
    r17 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r17) goto label_0x27bc88;
    r18 = DYMsg(self, @selector(sliders));
    r19 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r20 = DYMsg(r18, @selector(objectAtIndexedSubscript:), r19);
    goto label_0x27bc9c;

label_0x27bc30: ;

label_0x27bc38: ;
    r21 = DYMsg(r1, @selector(textLabel));
    r22 = DYMsg(r21, @selector(setText:), @"恢复默认样式");
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r24 = DYMsg(r1, @selector(textLabel));
    r25 = DYMsg(r24, @selector(setTextColor:), r23);
    r26 = DYMsg(r1, @selector(setSelectionStyle:), 3);
    goto label_0x27c01c;

label_0x27bc88: ;
    r27 = DYMsg(self, @selector(previewHost));
    r28 = DYMsg(r27, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r29 = DYMsg(r1, @selector(contentView));
    r30 = DYMsg(r29, @selector(addSubview:), r27);
    r31 = DYMsg(r1, @selector(contentView));
    r32 = DYMsg(r31, @selector(topAnchor));
    r33 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r33 != 1) goto label_0x27be8c;
    r34 = DYMsg(self, @selector(labels));
    r35 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r36 = DYMsg(r34, @selector(objectAtIndexedSubscript:), r35);
    r37 = DYMsg(r36, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r38 = DYMsg(r1, @selector(contentView));
    r39 = DYMsg(r38, @selector(addSubview:), r36);
    r40 = DYMsg(r36, @selector(leadingAnchor));
    r41 = DYMsg(r1, @selector(contentView));
    r42 = DYMsg(r41, @selector(leadingAnchor));
    r43 = DYMsg(r40, @selector(constraintEqualToAnchor:constant:), r42, v3);
    r44 = DYMsg(r36, @selector(trailingAnchor));
    r45 = DYMsg(r1, @selector(contentView));
    r46 = DYMsg(r45, @selector(trailingAnchor));
    r47 = DYMsg(r44, @selector(constraintEqualToAnchor:constant:), r46, v3);
    r48 = DYMsg(r36, @selector(topAnchor));
    r49 = DYMsg(r48, @selector(constraintEqualToAnchor:constant:), r32, v3);
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 3);
    r51 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r50);
    r52 = DYMsg(r36, @selector(bottomAnchor));

label_0x27be8c: ;
    r53 = DYMsg(r27, @selector(leadingAnchor));
    r54 = DYMsg(r1, @selector(contentView));
    r55 = DYMsg(r54, @selector(leadingAnchor));
    r56 = DYMsg(r53, @selector(constraintEqualToAnchor:constant:), r55, v3);
    r57 = DYMsg(r27, @selector(trailingAnchor));
    r58 = DYMsg(r1, @selector(contentView));
    r59 = DYMsg(r58, @selector(trailingAnchor));
    r60 = DYMsg(r57, @selector(constraintEqualToAnchor:constant:), r59, v3);
    r61 = DYMsg(r27, @selector(topAnchor));
    r62 = DYMsg(r61, @selector(constraintEqualToAnchor:constant:), r52, v3);
    r63 = DYMsg(r27, @selector(bottomAnchor));
    r64 = DYMsg(r1, @selector(contentView));
    r65 = DYMsg(r64, @selector(bottomAnchor));
    r66 = DYMsg(r63, @selector(constraintEqualToAnchor:constant:), r65, v3);
    r67 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 4);
    r68 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r67);

label_0x27c018: ;
    if (stack_chk_guard != v8) goto label_0x27c034;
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
    r1 = DYMsg(self, @selector(draft));
    r2 = hook_or_fn_0x27afa4(&local_0x10, &local_0x40);
    r3 = DYMsg(self, @selector(setDraft:), &local_0x40);
    r4 = DYMsg(self, @selector(preview));
    r5 = DYMsg(r4, @selector(setStyle:), &local_0x40);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x40, v3);
    r7 = DYMsg(self, @selector(previewShade));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r6);

label_0x27c104: ;
    if (0 == 5) goto label_0x27c228;
    r9 = DYMsg(self, @selector(sliders));
    r10 = DYMsg(r9, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(r10, @selector(setValue:), 0);
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), ((0 == 3) ? DYVal(@"%.0.0f pt" ) : DYVal(@"%.0.0f%%")));
    r13 = DYMsg(@[@"宽度", @"高度", @"不透明度", @"圆角", @"背景遮罩"], @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  %@");
    r15 = DYMsg(self, @selector(labels));
    r16 = DYMsg(r15, @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(r16, @selector(setText:), r14);
    r18 = DYMsg(self, @selector(sliders));
    r19 = DYMsg(r18, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(r19, @selector(setAccessibilityValue:), r12);
    goto label_0x27c104;

label_0x27c228: ;
    r21 = DYMsg(self, @selector(dragSwitch));
    r22 = DYMsg(r21, @selector(setOn:), (0 + 1));
    if (stack_chk_guard != v8) goto label_0x27c25c;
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
    r1 = DYMsg(self, @selector(draft));
    r2 = DYMsg(self, @selector(dragSwitch));
    if (change == r2) goto label_0x27c330;
    r3 = DYMsg(change, @selector(tag));
    if (r3 > 4) goto label_0x27c350;
    r4 = DYMsg(self, @selector(sliders));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r3);
    r6 = DYMsg(r5, @selector(value));
    *(&local_0x30)[r3] = ((change * d1) / d1);
    goto label_0x27c34c;

label_0x27c330: ;
    r7 = DYMsg(self, @selector(dragSwitch));
    r8 = DYMsg(r7, @selector(isOn));

label_0x27c34c: ;
    r9 = DYMsg(self, @selector(setDraft:), &local_0x30);
    r10 = DYMsg(self, @selector(refreshPreview));
    if (stack_chk_guard != v8) goto label_0x27c37c;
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2 != 3) goto label_0x27c42c;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r3) goto label_0x27c3f4;
    r4 = DYMsg(self, @selector(setResetPositions:), 1);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 1);
    r6 = DYMsg(tableView, @selector(reloadRowsAtIndexPaths:withRowAnimation:), r5, 5);
    goto label_0x27c42c;

label_0x27c3f4: ;
    r7 = DYMsg(r5, @selector(setDraft:), &local_0x0);
    r8 = DYMsg(r5, @selector(refreshPreview));
    if (stack_chk_guard != 1) goto label_0x27c448;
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
    r1 = DYMsg(self, @selector(saved));
    if ((r1 & 1)) goto label_0x27c6c4;
    r2 = DYMsg(self, @selector(setSaved:), 1);
    r3 = DYMsg(self, @selector(resetPositions));
    if (!r3) goto label_0x27c4f8;
    r4 = DYMsg(@[@"liveAnalysis.panelPosition.portrait", @"liveAnalysis.panelPosition.landscape"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (!r4) goto label_0x27c4f8;

label_0x27c4ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x27c4bc;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"liveAnalysis.panelPosition.portrait", @"liveAnalysis.panelPosition.landscape"]);

label_0x27c4bc: ;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r4) goto label_0x27c4b0;
    r8 = DYMsg(@[@"liveAnalysis.panelPosition.portrait", @"liveAnalysis.panelPosition.landscape"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (r8) goto label_0x27c4ac;

label_0x27c4f8: ;
    r9 = DYMsg(self, @selector(draft));
    r10 = hook_or_fn_0x27afa4(&local_0x70, (v29 - 0x90));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r17 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xc0), 6);
    r18 = hook_or_fn_0x191c70(@"liveAnalysis.appearance", r17, (v29 - 0x90), (v29 - 0xc0));
    r19 = hook_or_fn_0x192874(@"直播数据弹窗样式已保存", r17, (v29 - 0x90), (v29 - 0xc0));
    r20 = DYMsg(self, @selector(navigationController));
    r21 = DYMsg(r20, @selector(viewControllers));
    r22 = DYMsg(r21, @selector(count));
    r23 = DYMsg(self, @selector(navigationController));
    if (r22 < 2) goto label_0x27c6b8;
    r24 = DYMsg(r23, @selector(popViewControllerAnimated:), 1);
    goto label_0x27c6c0;

label_0x27c6b8: ;
    r25 = DYMsg(v0, @selector(dismissViewControllerAnimated:completion:), v2, 0);
    if (stack_chk_guard != v8) goto label_0x27c6d4;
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


@end
