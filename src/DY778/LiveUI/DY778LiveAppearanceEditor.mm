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
    if ((*DYVal(arg0)) != 1) goto label_0x2ca184;
    goto label_0x2ca188;

label_0x2ca184: ;

label_0x2ca188: ;
    r1 = hook_or_fn_0x2ca2f0(arg1);
    if ((*DYVal(arg0)) != 1) goto label_0x2ca1ac;
    goto label_0x2ca1b0;

label_0x2ca1ac: ;

label_0x2ca1b0: ;
    r2 = hook_or_fn_0x2ca2f0(arg2);
    r3 = DYMsg(arg1, @selector(superview));
    if (!r3) goto label_0x2ca1e0;
    goto label_0x2ca1f8;

label_0x2ca1e0: ;
    r4 = DYMsg(arg2, @selector(superview));
    if (!r4) goto label_0x2ca2dc;

label_0x2ca1f8: ;
    if (!arg1) goto label_0x2ca220;
    r5 = DYMsg(arg1, @selector(superview));
    if (r5 != r4) goto label_0x2ca2d8;
    if (arg2) goto label_0x2ca224;
    goto label_0x2ca250;

label_0x2ca220: ;
    if (!arg2) goto label_0x2ca250;

label_0x2ca224: ;
    r6 = DYMsg(arg2, @selector(superview));
    if (!arg1) goto label_0x2ca240;

label_0x2ca240: ;
    if (r6 != r4) goto label_0x2ca2dc;
    goto label_0x2ca254;

label_0x2ca250: ;

label_0x2ca254: ;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!arg1) goto label_0x2ca288;
    if ((*DYVal(arg0)) != 1) goto label_0x2ca288;
    if (arg0[0x1] != 1) goto label_0x2ca288;
    r8 = DYMsg(r7, @selector(addObject:), arg1);

label_0x2ca288: ;
    if ((1 & 1)) goto label_0x2ca2d0;
    if ((*DYVal(arg0)) != 1) goto label_0x2ca2d0;
    if (arg0[0x2] != 1) goto label_0x2ca2d0;
    r9 = DYMsg(r7, @selector(count));
    if (!r9) goto label_0x2ca2b8;
    if (arg0[0x40] >= arg0[0x20]) goto label_0x2ca2c0;

label_0x2ca2b8: ;
    goto label_0x2ca2c8;
    r10 = DYMsg(r7, @selector(count));
    r11 = DYMsg(r7, @selector(insertObject:atIndex:), arg2, r10);
    r12 = DYMsg(r4, @selector(setAccessibilityElements:), r7);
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
    r1 = DYMsg(arg0, @selector(setHidden:), v21);
    if (!(v21 & 1)) goto label_0x2ca328;

label_0x2ca328: ;
    r2 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (!arg1) goto label_0x2ca338;
    r3 = DYMsg(arg0, @selector(layoutIfNeeded));

label_0x2ca338: ;
    return arg0;
}

// [0x2ca344..0x2ca38c] // GlobalBlock struct @ 0x745ae0 | Refs: UIColor
DYVal __global_block_invoke_0x2ca344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
}

#pragma mark - @implementation DY778LiveAppearanceEditor

@implementation DY778LiveAppearanceEditor

// [0x2ca38c..0x2ca424]
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearanceEditor")), @selector(initWithStyle:), 2);
    if (!r1) goto label_0x2ca418;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(objectForKey:), @"liveInfo.cardAppearance");
    r4 = DYMsg(DYMsg(objc_getClass("DY778LiveAppearanceDraft"), @selector(alloc)), @selector(initWithStoredValue:), r3);
    ((DY778LiveAppearanceEditor *)(id)DYVal(r1))->_draft = r4;
    r5 = DYMsg(r1, @selector(setTitle:), @"直播卡片样式");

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearanceEditor")), @selector(viewDidLoad));
    if (!self) goto label_0x2ca468;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x2ca468: ;
    r3 = DYMsg(self, @selector(tableView));
    r4 = DYMsg(r3, @selector(setEstimatedRowHeight:), v2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r9 = DYMsg(self, @selector(tableView));
    r10 = DYMsg(r9, @selector(setSeparatorColor:), r8);
    r11 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"保存", 2, self, @selector(saveEditing));
    r12 = DYMsg(self, @selector(navigationItem));
    r13 = DYMsg(r12, @selector(setRightBarButtonItem:), r11);
    r14 = DYMsg(DYMsg(objc_getClass("DY778LiveAppearancePreview"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(92, d1, d2, d3));
    r15 = DYMsg(self, @selector(setPreview:), r14);
    r16 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"左对齐", @"居中", @"右对齐"]);
    r17 = DYMsg(self, @selector(setAlignmentControl:), r16);
    r18 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"人数在上", @"时长在上"]);
    r19 = DYMsg(self, @selector(setOrderControl:), r18);
    r20 = DYMsg(objc_getClass("UISlider"), @selector(new));
    r21 = DYMsg(self, @selector(setScaleControl:), r20);
    r22 = DYMsg(self, @selector(scaleControl));
    r23 = DYMsg(r22, @selector(setMinimumValue:), r20);
    r24 = DYMsg(self, @selector(scaleControl));
    r25 = DYMsg(r24, @selector(setMaximumValue:), r20);
    r26 = DYMsg(self, @selector(scaleControl));
    r27 = DYMsg(r26, @selector(setContinuous:), 1);
    r28 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r29 = DYMsg(self, @selector(setScaleLabel:), r28);
    r30 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r31 = DYMsg(self, @selector(scaleLabel));
    r32 = DYMsg(r31, @selector(setFont:), r30);
    r33 = DYMsg(self, @selector(scaleLabel));
    r34 = DYMsg(r33, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r36 = DYMsg(self, @selector(scaleLabel));
    r37 = DYMsg(r36, @selector(setTextColor:), r35);
    r38 = DYMsg(self, @selector(alignmentControl));
    r39 = DYMsg(r38, @selector(setAccessibilityLabel:), @"胶囊对齐方式");
    r40 = DYMsg(self, @selector(orderControl));
    r41 = DYMsg(r40, @selector(setAccessibilityLabel:), @"胶囊上下顺序");
    r42 = DYMsg(self, @selector(scaleControl));
    r43 = DYMsg(r42, @selector(setAccessibilityLabel:), @"胶囊大小，75% 至 150%");
    r44 = DYMsg(self, @selector(alignmentControl));
    r45 = DYMsg(r44, @selector(setAccessibilityIdentifier:), @"liveAppearance.alignment");
    r46 = DYMsg(self, @selector(orderControl));
    r47 = DYMsg(r46, @selector(setAccessibilityIdentifier:), @"liveAppearance.order");
    r48 = DYMsg(self, @selector(scaleControl));
    r49 = DYMsg(r48, @selector(setAccessibilityIdentifier:), @"liveAppearance.scale");
    r50 = DYMsg(self, @selector(alignmentControl));
    r51 = DYMsg(self, @selector(orderControl));
    r52 = DYMsg(self, @selector(scaleControl));
    r53 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);
    r54 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (!r54) goto label_0x2ca814;

label_0x2ca7dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2ca7f0;
    r55 = DYCallSDK(objc_enumerationMutation, r53);
    r56 = DYMsg((*DYVal(v8))[0], @selector(addTarget:action:forControlEvents:), self, @selector(changeAppearance:), 0x1000);
    if ((0 + 1) < r54) goto label_0x2ca7e4;
    r57 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (r57) goto label_0x2ca7dc;
    r58 = DYMsg(self, @selector(refreshPreview));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2ca82c;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearanceEditor")), @selector(viewWillAppear:), viewWillAppear);
    if (!self) goto label_0x2ca85c;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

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
    return DYMsg(@[@"实时预览", @"排列方式", @"胶囊大小", @""], @selector(objectAtIndexedSubscript:), titleForHeaderInSection);
}

// [0x2ca888..0x2ca8ac]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal tmp1;
    tmp1 = ((titleForFooterInSection == 0) ? @"示例人数和时长，仅用于预览样式。" : ((titleForFooterInSection == 2) ? DYVal(@"调整后点击右上角保存。已拖动的位置保持不变。" ) : DYVal(0)));
    return tmp1;
}

// [0x2ca8ac..0x2ca8d4]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1;
    r1 = DYMsg(heightForRowAtIndexPath, @selector(section));
    return DYVal(UITableViewAutomaticDimension);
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
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r2 = DYMsg(r1, @selector(textLabel));
    r3 = DYMsg(r2, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r4 = DYMsg(r1, @selector(textLabel));
    r5 = DYMsg(r4, @selector(setNumberOfLines:), 0);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r7 = DYMsg(r1, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r9 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r9 != 3) goto label_0x2caa30;
    r10 = DYMsg(r1, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setText:), @"恢复默认样式");
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r13 = DYMsg(r1, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setTextColor:), r12);
    r15 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"arrow.counterclockwise");
    r16 = DYMsg(r1, @selector(imageView));
    r17 = DYMsg(r16, @selector(setImage:), r15);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r19 = DYMsg(r1, @selector(imageView));
    r20 = DYMsg(r19, @selector(setTintColor:), r18);
    r21 = DYMsg(r1, @selector(setSelectionStyle:), 3);
    r22 = DYMsg(r1, @selector(setAccessibilityIdentifier:), @"liveAppearance.reset");
    goto label_0x2cafe4;
    r23 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r23) goto label_0x2caa60;
    r24 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r24 != 1) goto label_0x2caa74;
    r25 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r25) goto label_0x2caa88;
    r26 = DYMsg(r19, @selector(orderControl));
    goto label_0x2caa98;

label_0x2caa60: ;
    r27 = DYMsg(r19, @selector(preview));
    goto label_0x2caa98;

label_0x2caa74: ;
    r28 = DYMsg(r19, @selector(scaleControl));
    goto label_0x2caa98;

label_0x2caa88: ;
    r29 = DYMsg(r19, @selector(alignmentControl));
    r30 = DYMsg(r29, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r31 = DYMsg(r1, @selector(contentView));
    r32 = DYMsg(r31, @selector(addSubview:), r29);
    r33 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r33) goto label_0x2caae0;
    r34 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r34 != 2) goto label_0x2cac6c;
    r35 = DYMsg(r19, @selector(scaleLabel));
    goto label_0x2cac70;

label_0x2caae0: ;
    r36 = DYMsg(r29, @selector(leadingAnchor));
    r37 = DYMsg(r1, @selector(contentView));
    r38 = DYMsg(r37, @selector(leadingAnchor));
    r39 = DYMsg(r36, @selector(constraintEqualToAnchor:constant:), r38, v3);
    r40 = DYMsg(r29, @selector(trailingAnchor));
    r41 = DYMsg(r1, @selector(contentView));
    r42 = DYMsg(r41, @selector(trailingAnchor));
    r43 = DYMsg(r40, @selector(constraintEqualToAnchor:constant:), r42, v3);
    r44 = DYMsg(r29, @selector(topAnchor));
    r45 = DYMsg(r1, @selector(contentView));
    r46 = DYMsg(r45, @selector(topAnchor));
    r47 = DYMsg(r44, @selector(constraintEqualToAnchor:constant:), r46, v3);
    r48 = DYMsg(r29, @selector(bottomAnchor));
    r49 = DYMsg(r1, @selector(contentView));
    r50 = DYMsg(r49, @selector(bottomAnchor));
    r51 = DYMsg(r48, @selector(constraintEqualToAnchor:constant:), r50, v3);
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r53 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r52);
    goto label_0x2caf9c;
    r54 = DYMsg(objc_getClass("UILabel"), @selector(new));

label_0x2cac70: ;
    r55 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r56 = DYMsg(v0, @selector(setFont:), r55);
    r57 = DYMsg(v0, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r58 = DYMsg(v0, @selector(setNumberOfLines:), 0);
    r59 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r60 = DYMsg(v0, @selector(setTextColor:), r59);
    r61 = DYMsg(v0, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r62 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r62 != 1) goto label_0x2cacf4;
    r63 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r64 = DYMsg(v0, @selector(setText:), ((r63 == 0) ? DYVal(@"对齐方式" ) : DYVal(@"上下顺序")));

label_0x2cacf4: ;
    r65 = DYMsg(r1, @selector(contentView));
    r66 = DYMsg(r65, @selector(addSubview:), v0);
    r67 = DYMsg(v0, @selector(leadingAnchor));
    r68 = DYMsg(r1, @selector(contentView));
    r69 = DYMsg(r68, @selector(leadingAnchor));
    r70 = DYMsg(r67, @selector(constraintEqualToAnchor:constant:), r69, v3);
    r71 = DYMsg(v0, @selector(trailingAnchor));
    r72 = DYMsg(r1, @selector(contentView));
    r73 = DYMsg(r72, @selector(trailingAnchor));
    r74 = DYMsg(r71, @selector(constraintEqualToAnchor:constant:), r73, v3);
    r75 = DYMsg(v0, @selector(topAnchor));
    r76 = DYMsg(r1, @selector(contentView));
    r77 = DYMsg(r76, @selector(topAnchor));
    r78 = DYMsg(r75, @selector(constraintEqualToAnchor:constant:), r77, v3);
    r79 = DYMsg(r29, @selector(leadingAnchor));
    r80 = DYMsg(v0, @selector(leadingAnchor));
    r81 = DYMsg(r79, @selector(constraintEqualToAnchor:), r80);
    r82 = DYMsg(r29, @selector(trailingAnchor));
    r83 = DYMsg(v0, @selector(trailingAnchor));
    r84 = DYMsg(r82, @selector(constraintEqualToAnchor:), r83);
    r85 = DYMsg(r29, @selector(topAnchor));
    r86 = DYMsg(v0, @selector(bottomAnchor));
    r87 = DYMsg(r85, @selector(constraintEqualToAnchor:constant:), r86, v3);
    r88 = DYMsg(r29, @selector(bottomAnchor));
    r89 = DYMsg(r1, @selector(contentView));
    r90 = DYMsg(r89, @selector(bottomAnchor));
    r91 = DYMsg(r88, @selector(constraintEqualToAnchor:constant:), r90, v3);
    r92 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 7);
    r93 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r92);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2caffc;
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2 != 3) goto label_0x2cb06c;
    r3 = DYMsg(self, @selector(draft));
    r4 = DYMsg(r3, @selector(setAppearance:), &local_0x0);
    r5 = DYMsg(self, @selector(refreshPreview));

label_0x2cb06c: ;
    return;
}

// [0x2cb074..0x2cb1fc]
- (void)refreshPreview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10;
    r1 = DYMsg(self, @selector(draft));
    if (!r1) goto label_0x2cb0b0;
    r2 = DYMsg(r1, @selector(appearance));
    goto label_0x2cb0b8;

label_0x2cb0b0: ;
    r3 = DYMsg(self, @selector(alignmentControl));
    r4 = DYMsg(r3, @selector(setSelectedSegmentIndex:), r1);
    r5 = DYMsg(self, @selector(orderControl));
    r6 = DYMsg(r5, @selector(setSelectedSegmentIndex:), r1);
    r7 = DYMsg(self, @selector(scaleControl));
    r8 = DYMsg(r7, @selector(setValue:), r1);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"大小  %.0.0f%%");
    r10 = DYMsg(self, @selector(scaleLabel));
    r11 = DYMsg(r10, @selector(setText:), r9);
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r13 = DYMsg(self, @selector(scaleControl));
    r14 = DYMsg(r13, @selector(setAccessibilityValue:), r12);
    r15 = DYMsg(self, @selector(preview));
    r16 = DYMsg(r15, @selector(setAppearance:), &local_0x10);
    r17 = DYMsg(self, @selector(preview));
    r18 = DYMsg(r17, @selector(layoutIfNeeded));
    return;

label_0x2cb0b8: ;
    return;
}

// [0x2cb1fc..0x2cb2fc]
- (void)changeAppearance:(id)changeAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(self, @selector(scaleControl));
    if (changeAppearance == r1) goto label_0x2cb25c;
    r2 = DYMsg(self, @selector(draft));
    if (!r2) goto label_0x2cb284;
    r3 = DYMsg(r2, @selector(appearance));
    goto label_0x2cb290;

label_0x2cb25c: ;
    r4 = DYMsg(v0, @selector(scaleControl));
    r5 = DYMsg(r4, @selector(value));
    goto label_0x2cb290;

label_0x2cb284: ;
    r6 = DYMsg(self, @selector(alignmentControl));
    r7 = DYMsg(r6, @selector(selectedSegmentIndex));
    r8 = DYMsg(self, @selector(orderControl));
    r9 = DYMsg(r8, @selector(selectedSegmentIndex));
    r10 = DYMsg(self, @selector(draft));
    r11 = DYMsg(r10, @selector(setAppearance:), &local_0x8);
    r12 = DYMsg(self, @selector(refreshPreview));
    return;

label_0x2cb290: ;
    return;
}

// [0x2cb2fc..0x2cb3f4]
- (void)saveEditing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(draft));
    r2 = DYMsg(r1, @selector(commit));
    if (!r2) goto label_0x2cb3e8;
    r3 = DYMsg(self, @selector(navigationItem));
    r4 = DYMsg(r3, @selector(rightBarButtonItem));
    r5 = DYMsg(r4, @selector(setEnabled:), 0);
    r6 = hook_or_fn_0x191c70(@"liveInfo.cardAppearance", r2, 0);
    r7 = hook_or_fn_0x192874(@"直播卡片样式已保存", r2, 0);
    r8 = DYMsg(self, @selector(navigationController));
    r9 = DYMsg(r8, @selector(viewControllers));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(self, @selector(navigationController));
    if (r10 < 2) goto label_0x2cb3dc;
    r12 = DYMsg(r11, @selector(popViewControllerAnimated:), 1);
    goto label_0x2cb3e4;

label_0x2cb3dc: ;
    r13 = DYMsg(v0, @selector(dismissViewControllerAnimated:completion:), v2, 0);

label_0x2cb3e8: ;
    return;

label_0x2cb3e4: ;
    return;
}

// [0x2cb3f4..0x2cb468]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearanceEditor")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(isMovingFromParentViewController));
    if ((r2 & 1)) goto label_0x2cb448;
    r3 = DYMsg(self, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x2cb448;
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if (!r5) goto label_0x2cb460;

label_0x2cb448: ;
    r6 = DYMsg(self, @selector(draft));
    r7 = DYMsg(r6, @selector(cancel));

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


@end
