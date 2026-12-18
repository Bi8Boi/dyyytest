// ============================================================================
//  DISettingsRowCell.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsRowCell : UITableViewCell
//  Layout    : Binary Class @ 0x8894e0 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 36 methods, 17 helper/hook funcs
//  Pref Keys : DYInsBackupRestore, DYInsBugFeedback, DYInsCheckUpdate, DYInsDisclaimerEntry, DYInsDonateEntry, DYInsFeatureSuggestion, DYInsMutePluginUpdate, DYInsSettingsCustomName (+1 more)
//  Class Refs: DAITheme, DISegmentedPillControl, NSCharacterSet, NSDictionary, NSMutableArray, NSSet, NSString, NSUserDefaults (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4bbf78..0x4bbfb8]
DYVal hook_or_fn_0x4bbf78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d2 = 0.0;
    r1 = DYMsg(arg1, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, arg1, arg2, arg3);
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(24, 10, d2, 18));
}

// [0x4be798..0x4be7e0]
DYVal hook_or_fn_0x4be798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((*DYVal(0x891070)) == *(arg0 + 0x20)) goto label_0x4be7c8;
    return (*DYVal(0x891070));

label_0x4be7c8: ;
    return DYCallSDK(objc_storeWeak, 0x891070, 0);
}

// [0x4be7e0..0x4be7f4]
DYVal hook_or_fn_0x4be7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0, 16777215, arg2, arg3);
}

// [0x4be7f4..0x4be804]
DYVal hook_or_fn_0x4be7f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    return hook_or_fn_0x4b07bc(0x111113, 0xf5f5f7, v30, arg3);
}

// [0x4be804..0x4be820]
DYVal hook_or_fn_0x4be804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(16777215, 0x141416, arg2, arg3);
}

// [0x4be820..0x4be840]
DYVal hook_or_fn_0x4be820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0x111113, 0xf5f5f7, arg2, arg3);
}

// [0x4be840..0x4be860]
DYVal hook_or_fn_0x4be840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0x111113, 0x2c2c2e, arg2, arg3);
}

// [0x4be860..0x4be94c] // Keys: DYInsStyleEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x4be860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    if (arg1 < 1) goto label_0x4be8b8;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4be8ec;
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4be8b8;
    r3 = hook_or_fn_0x3812a4(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x4be8b8;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(setBool:forKey:), 1, @"DYInsStyleEnabled");

label_0x4be8b8: ;
    r6 = DYMsg(arg0[0x20], @selector(selectIndex));
    if (!r6) goto label_0x4be944;
    r7 = DYMsg(arg0[0x20], @selector(selectIndex));
    return (r7[0x10])(r7, arg1);
    goto label_0x4be938;
    r8 = DYMsg(*(r7 + 0x28), @selector(segmentPill));
    r9 = DYMsg(r7[0x20], @selector(options));
    r10 = DYMsg(r8, @selector(configureWithOptions:selectedIndex:enabled:), r9, 0, r7[0x30]);
    r11 = hook_or_fn_0x47c788((*DYVal(0x891058)), arg1, r9, 0);

label_0x4be938: ;
    return (*DYVal(0x891058));

label_0x4be944: ;
    return v0;

label_0x4be8ec: ;
    return (DYVal)DYVal();
}

// [0x4be94c..0x4be9cc]
DYVal hook_or_fn_0x4be94c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4b0764(arg0, arg1, arg2, arg3);
    if (arg0[0x28] < 1) goto label_0x4be974;
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4be9ac;

label_0x4be974: ;
    r3 = DYMsg(arg0[0x20], @selector(selectIndex));
    if (!r3) goto label_0x4be9c4;
    r4 = DYMsg(arg0[0x20], @selector(selectIndex));
    return (r4[0x10])(r4, arg0[0x28]);
    goto label_0x4be9b8;
    r5 = hook_or_fn_0x47c788((*DYVal(0x891058)), arg0[0x28]);

label_0x4be9b8: ;
    return (*DYVal(0x891058));

label_0x4be9c4: ;
    return v0;

label_0x4be9ac: ;
    return (DYVal)DYVal();
}

// [0x4be9cc..0x4bea08] // GlobalBlock struct @ 0x7502e8 | Refs: NSSet
DYVal __global_block_invoke_0x4be9cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"home", @"reels", @"dm", @"share", @"search", @"profile", @"plus", @"more", @"like", @"comment", @"repost", @"bookmark", /* +78 more */]);
    g_data_0x8910b0 = r1;
    return g_data_0x8910b0;
}

// [0x4bea08..0x4bea60]
DYVal hook_or_fn_0x4bea08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(cardBg));
    r2 = DYMsg(r1, @selector(setBackgroundColor:), v20);
    r3 = DYMsg(arg0[0x20], @selector(cardBg));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x4bea60..0x4bea74]
DYVal hook_or_fn_0x4bea60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0, 16777215, arg2, arg3);
}

// [0x4bef54..0x4bf1f8] // Keys: DYInsBackupRestore, DYInsBugFeedback, DYInsCheckUpdate, DYInsDisclaimerEntry
DYVal hook_or_fn_0x4bef54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x02b0e4(arg0, v30, arg2, arg3);
    r2 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r2) goto label_0x4bf1d8;

label_0x4befa8: ;

label_0x4befac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4befbc;
    r3 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x4befbc: ;
    r4 = DYMsg(v8[0], @selector(itemArray));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r5) goto label_0x4bf1b8;

label_0x4befec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4beffc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x4beffc: ;
    r7 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf52);
    if (!r7) goto label_0x4bf16c;
    r8 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf54);
    r9 = DYMsg(r8, @selector(isEqualToString:), @"page");
    if (!r9) goto label_0x4bf048;
    r10 = DYMsg(v8[0], @selector(setIsEnable:), 1);
    goto label_0x4bf168;

label_0x4bf048: ;
    r11 = DYMsg(v8[0], @selector(identifier));
    r12 = hook_or_fn_0x3812a4(r11);
    if ((r12 & 1)) goto label_0x4bf0e4;
    r13 = DYMsg(r11, @selector(length));
    if (!r13) goto label_0x4bf0e4;
    r14 = DYMsg(r11, @selector(isEqualToString:), @"DYInsBackupRestore");
    if ((r14 & 1)) goto label_0x4bf0e4;
    r15 = DYMsg(r11, @selector(isEqualToString:), @"DYInsBugFeedback");
    if ((r15 & 1)) goto label_0x4bf0e4;
    r16 = DYMsg(r11, @selector(isEqualToString:), @"DYInsFeatureSuggestion");
    if ((r16 & 1)) goto label_0x4bf0e4;
    r17 = DYMsg(r11, @selector(isEqualToString:), @"DYInsCheckUpdate");
    if ((r17 & 1)) goto label_0x4bf0e4;
    r18 = DYMsg(r11, @selector(isEqualToString:), @"DYInsMutePluginUpdate");
    if ((r18 & 1)) goto label_0x4bf0e4;
    r19 = DYMsg(r11, @selector(isEqualToString:), @"DYInsDonateEntry");
    if (!(r19 & 1)) goto label_0x4bf178;

label_0x4bf0e4: ;
    r20 = DYMsg(v8[0], @selector(setIsEnable:), 1);
    if ((r1 & 1)) goto label_0x4bf168;
    r21 = DYMsg(v8[0], @selector(identifier));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x4bf160;
    if (g_data_0x88ce58 != -1) goto label_0x4bf190;

label_0x4bf134: ;
    r23 = DYMsg(g_data_0x88ce50, @selector(containsObject:), r21);
    if (!r23) goto label_0x4bf168;
    r24 = DYMsg(v8[0], @selector(setDetail:), @"需 iOS 26+");
    goto label_0x4bf168;
    if ((0 + 1) < r5) goto label_0x4beff0;
    goto label_0x4bf1a8;

label_0x4bf178: ;
    r25 = DYMsg(r21, @selector(isEqualToString:), @"DYInsDisclaimerEntry");
    goto label_0x4bf0e8;

label_0x4bf190: ;
    r26 = DYCallSDK(dispatch_once, 0x88ce58, __global_block_0x02b124);
    goto label_0x4bf134;
    r27 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r27) goto label_0x4befec;
    if ((r27 + 1) < v8) goto label_0x4befac;
    r28 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r28) goto label_0x4befa8;
    if (stack_chk_guard != v8) goto label_0x4bf1f4;
    return arg0;

label_0x4bf1f4: ;

label_0x4beff0: ;
label_0x4bf0e8: ;
label_0x4bf160: ;
label_0x4bf168: ;
label_0x4bf16c: ;
label_0x4bf1a8: ;
label_0x4bf1b8: ;
label_0x4bf1d8: ;
    return (DYVal)DYVal();
}

// [0x4bf1f8..0x4bf23c]
DYVal hook_or_fn_0x4bf1f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x4bf230;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    if (!r1) goto label_0x4bf230;
    r2 = DYMsg(*(arg0 + 0x20), @selector(applyAnimatedVisibilityDiff));

label_0x4bf230: ;
    return *(arg0 + 0x20);
}

// [0x4bf23c..0x4bf288]
DYVal hook_or_fn_0x4bf23c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8910a8 != -1) goto label_0x4bf270;

label_0x4bf258: ;
    return g_data_0x8910a0;

label_0x4bf270: ;
    r1 = DYCallSDK(dispatch_once, 0x8910a8, __global_block_0x4bf338);
    goto label_0x4bf258;
    return (DYVal)DYVal();
}

// [0x4bf288..0x4bf2ac]
DYVal hook_or_fn_0x4bf288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadSettingsUI));
    return *(arg0 + 0x20);
}

// [0x4bf2ac..0x4bf338] // Keys: DYInsSettingsCustomName | Refs: NSCharacterSet, NSUserDefaults
DYVal hook_or_fn_0x4bf2ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsSettingsCustomName");
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    return ((r5 == 0) ? DYVal(@"DYins" ) : DYVal(r4));
}

#pragma mark - @implementation DISettingsRowCell

@implementation DISettingsRowCell

// [0x4bbfb8..0x4bc4ec]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsRowCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x4bc4e0;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r8 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DISettingsRowCell *)(id)DYVal(r1))->_cardBg = r8;
    r9 = hook_or_fn_0x4be804(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(initWithStyle:reuseIdentifier:), 0, reuseIdentifier);
    r10 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(setClipsToBounds:), 0);
    r12 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r14 = DYMsg(r1, @selector(contentView));
    r15 = DYMsg(r14, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_cardBg);
    r16 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleRowLongPress:));
    ((DISettingsRowCell *)(id)DYVal(r1))->_rowLongPressGR = r16;
    r17 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_rowLongPressGR, @selector(setMinimumPressDuration:), r1);
    r18 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_rowLongPressGR, @selector(setEnabled:), 0);
    r19 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addGestureRecognizer:), ((DISettingsRowCell *)(id)DYVal(r1))->_rowLongPressGR);
    r20 = DYMsg(objc_getClass("UIView"), @selector(new));
    r21 = DYMsg(r20, @selector(setTag:), 0x238d);
    r22 = DYMsg(r20, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 8.5);
    r24 = DYMsg(r20, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r26 = DYMsg(r20, @selector(setUserInteractionEnabled:), 0);
    r27 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), r20);
    r28 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DISettingsRowCell *)(id)DYVal(r1))->_iconView = r28;
    r29 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_iconView, @selector(setContentMode:), 1);
    r30 = hook_or_fn_0x4be820(r29, @selector(initWithStyle:reuseIdentifier:), 1, @selector(handleRowLongPress:));
    r31 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_iconView, @selector(setTintColor:), r30);
    r32 = DYMsg(r20, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_iconView);
    r33 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DISettingsRowCell *)(id)DYVal(r1))->_titleLbl = r33;
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DISettingsRowCell *)(id)DYVal(r1))->_iconView, @selector(handleRowLongPress:));
    r35 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_titleLbl, @selector(setFont:), r34);
    r36 = hook_or_fn_0x4b078c(r34, @selector(initWithStyle:reuseIdentifier:), r34, @selector(handleRowLongPress:));
    r37 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_titleLbl, @selector(setTextColor:), r36);
    r38 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_titleLbl, @selector(setNumberOfLines:), 0);
    r39 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_titleLbl, @selector(setLineBreakMode:), 0);
    r40 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_titleLbl);
    r41 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn = r41;
    r42 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn, @selector(setHidden:), 1);
    r43 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @selector(handleRowLongPress:));
    r44 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"exclamationmark.circle", r43);
    r45 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn, @selector(setImage:forState:), r44, 0);
    r46 = hook_or_fn_0x4b079c(r44, @selector(initWithStyle:reuseIdentifier:), r44, 0);
    r47 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn, @selector(setTintColor:), r46);
    r48 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn, @selector(setAccessibilityLabel:), @"说明");
    r49 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleInfoTap), 64);
    r50 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn);
    r51 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DISettingsRowCell *)(id)DYVal(r1))->_detailPill = r51;
    r52 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DISettingsRowCell *)(id)DYVal(r1))->_infoBtn, @selector(handleInfoTap));
    r53 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_detailPill, @selector(setFont:), r52);
    r54 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_detailPill, @selector(setTextAlignment:), 1);
    r55 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_detailPill, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 11);
    r57 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_detailPill, @selector(layer));
    r58 = DYMsg(r57, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r59 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_detailPill, @selector(setClipsToBounds:), 1);
    r60 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_detailPill);
    r61 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, @selector(handleInfoTap));
    r62 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.right", r61);
    r63 = DYMsg(r62, @selector(imageWithRenderingMode:), 2);
    r64 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r63);
    ((DISettingsRowCell *)(id)DYVal(r1))->_chevronView = r64;
    r65 = hook_or_fn_0x4b17ac(r63, @selector(initWithStyle:reuseIdentifier:), r63, r61);
    r66 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_chevronView, @selector(setTintColor:), r65);
    r67 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_chevronView, @selector(setContentMode:), 1);
    r68 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_chevronView);
    r69 = DYMsg(objc_getClass("UISwitch"), @selector(new));
    ((DISettingsRowCell *)(id)DYVal(r1))->_toggleSwitch = r69;
    r70 = hook_or_fn_0x4be840(((DISettingsRowCell *)(id)DYVal(r1))->_toggleSwitch, @selector(initWithStyle:reuseIdentifier:), ((DISettingsRowCell *)(id)DYVal(r1))->_chevronView, r61);
    r71 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_toggleSwitch, @selector(setOnTintColor:), r70);
    r72 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_toggleSwitch, @selector(addTarget:action:forControlEvents:), r1, @selector(handleSwitchChanged:), 0x1000);
    r73 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_toggleSwitch);
    r74 = DYMsg(DYMsg(objc_getClass("DISegmentedPillControl"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, DYVal(UIFontWeightMedium), d2, d3));
    ((DISettingsRowCell *)(id)DYVal(r1))->_segmentPill = r74;
    r75 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_segmentPill, @selector(setHidden:), 1);
    r76 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_segmentPill);
    r77 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn = r77;
    r78 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(setHidden:), 1);
    r79 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleSwitchChanged:));
    r80 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(titleLabel));
    r81 = DYMsg(r80, @selector(setFont:), r79);
    r82 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(titleLabel));
    r83 = DYMsg(r82, @selector(setLineBreakMode:), 4);
    r84 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(layer));
    r85 = DYMsg(r84, @selector(setCornerRadius:), 12);
    r86 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(layer));
    r87 = DYMsg(r86, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r88 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(setContentEdgeInsets:), DYVal(kCACornerCurveContinuous));
    r89 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(setShowsMenuAsPrimaryAction:), 1);
    r90 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn);
    r91 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DISettingsRowCell *)(id)DYVal(r1))->_sepLine = r91;
    r92 = hook_or_fn_0x4bea60(((DISettingsRowCell *)(id)DYVal(r1))->_sepLine, @selector(initWithStyle:reuseIdentifier:), ((DISettingsRowCell *)(id)DYVal(r1))->_menuChoiceBtn, @selector(handleSwitchChanged:));
    r93 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_sepLine, @selector(setBackgroundColor:), r92);
    r94 = DYMsg(((DISettingsRowCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DISettingsRowCell *)(id)DYVal(r1))->_sepLine);

label_0x4bc4e0: ;
    return r1;
}

// [0x4bc4ec..0x4bc6cc]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsRowCell")), @selector(setHighlighted:animated:), highlighted, animated);
    r2 = DYMsg(self, @selector(boundItem));
    r3 = DYMsg(r2, @selector(cellType));
    r4 = DYMsg(self, @selector(boundItem));
    r5 = DYCallSDK(objc_getAssociatedObject, r4, 0x88bf4c, highlighted, animated);
    r6 = DYMsg(self, @selector(boundItem));
    r7 = DYMsg(r6, @selector(isEnable));
    if (!r7) goto label_0x4bc6c0;
    if (r3 == 6) goto label_0x4bc6c0;
    if (r5) goto label_0x4bc6c4;
    if (!(highlighted & 1)) goto label_0x4bc618;
    r8 = hook_or_fn_0x4b07bc(0xececef, 0x1f1f23, highlighted, animated);
    r9 = DYCallSDK(CGAffineTransformMakeScale, r8, 0x1f1f23, highlighted, animated);
    if (animated) goto label_0x4bc634;

label_0x4bc5d4: ;
    r10 = DYMsg(self, @selector(cardBg));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r8);
    r12 = DYMsg(self, @selector(cardBg));
    r13 = DYMsg(r12, @selector(setTransform:), &local_0x0);
    goto label_0x4bc6bc;

label_0x4bc618: ;
    r14 = hook_or_fn_0x4be804();
    if (!animated) goto label_0x4bc5d4;

label_0x4bc634: ;
    r15 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x30, 0, v5, v6, v7, &hook_or_fn_0x4bea08);

label_0x4bc6bc: ;

label_0x4bc6c4: ;
    return;

label_0x4bc6c0: ;
    return;
}

// [0x4bc6cc..0x4bc778]
- (void)handleRowLongPress:(id)handleRowLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(handleRowLongPress, @selector(state));
    if (r1 != 1) goto label_0x4bc770;
    r2 = DYMsg(self, @selector(boundItem));
    if (!r2) goto label_0x4bc770;
    r3 = DYMsg(self, @selector(boundItem));
    r4 = DYMsg(r3, @selector(isEnable));
    if (!r4) goto label_0x4bc770;
    r5 = DYMsg(self, @selector(boundItem));
    r6 = DYCallSDK(objc_getAssociatedObject, r5, 0x88bf48, handleRowLongPress);
    if (!r6) goto label_0x4bc764;
    r7 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r8 = DYMsg(r7, @selector(impactOccurred));
    (r6[0x10])(r6, 0x88bf48, 1);
    return;

label_0x4bc764: ;
    return;

label_0x4bc770: ;
    return;
}

// [0x4bc778..0x4bd750]
- (void)configureWithItem:(id)item position:(NSInteger)position {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207;
    DYVal local_0x48, local_0x78;
    DYVal v0, v2, v29;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(setBoundItem:), item);
    r2 = DYMsg(self, @selector(setCardPosition:), position);
    if (!item) goto label_0x4bc7cc;
    r3 = DYCallSDK(objc_getAssociatedObject, item, 0x88bf48, position, position);
    goto label_0x4bc7d0;

label_0x4bc7cc: ;

label_0x4bc7d0: ;
    r4 = DYMsg(self, @selector(rowLongPressGR));
    r5 = DYMsg(r4, @selector(setEnabled:), 0);
    if (!item) goto label_0x4bc7f4;

label_0x4bc7f4: ;
    r6 = hook_or_fn_0x4be804();
    r7 = DYMsg(self, @selector(cardBg));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r6);
    r9 = DYMsg(self, @selector(cardBg));
    r10 = DYMsg(r9, @selector(setTransform:), (v29 - 0xa0));
    r11 = DYCallSDK(objc_getAssociatedObject, item, 0x88bf53, (v29 - 0xa0));
    if (!r11) goto label_0x4bc880;
    goto label_0x4bc8a0;

label_0x4bc880: ;
    r12 = DYMsg(item, @selector(svgIconImageName));
    r13 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(hasPrefix:), @"sf:");
    if (!r13) goto label_0x4bc8c4;
    r14 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(length));
    if (r14 >= 4) goto label_0x4bc8e4;

label_0x4bc8c4: ;
    if (g_data_0x8910b8 != -1) goto label_0x4bd4ec;

label_0x4bc8d4: ;
    r15 = DYMsg(g_data_0x8910b0, @selector(containsObject:), ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    if (!r15) goto label_0x4bc8f0;
    goto label_0x4bc9f4;

label_0x4bc8f0: ;
    r16 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"heart");
    if (!(r16 & 1)) goto label_0x4bc90c;
    goto label_0x4bc9f4;

label_0x4bc90c: ;
    r17 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"comment");
    if ((r17 & 1)) goto label_0x4bc9f4;
    r18 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"bubble");
    if ((r18 & 1)) goto label_0x4bc9f4;
    r19 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"msg");
    if (!(r19 & 1)) goto label_0x4bc948;
    goto label_0x4bc9f4;

label_0x4bc948: ;
    r20 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"search");
    if ((r20 & 1)) goto label_0x4bc9f4;
    r21 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"bell");
    if (!(r21 & 1)) goto label_0x4bc974;
    goto label_0x4bc9f4;

label_0x4bc974: ;
    r22 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"star");
    if (!(r22 & 1)) goto label_0x4bc990;
    goto label_0x4bc9f4;

label_0x4bc990: ;
    r23 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"tag");
    if ((r23 & 1)) goto label_0x4bc9f4;
    r24 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"video");
    if (!(r24 & 1)) goto label_0x4bc9bc;
    goto label_0x4bc9f4;

label_0x4bc9bc: ;
    r25 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"fullscreen");
    if ((r25 & 1)) goto label_0x4bc9f4;
    r26 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"user");
    if ((r26 & 1)) goto label_0x4bc9ec;
    r27 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(containsString:), @"person");
    if (!(r27 & 1)) goto label_0x4bd504;

label_0x4bc9ec: ;
    r28 = hook_or_fn_0x41bf20(@"profile");
    r29 = DYMsg(self, @selector(iconView));
    r30 = DYMsg(r29, @selector(setImage:), r28);
    r31 = DYMsg(self, @selector(cardBg));
    r32 = DYMsg(r31, @selector(viewWithTag:), 0x238d);
    r33 = hook_or_fn_0x4b07bc(0, 16777215, 0x238d);
    r34 = DYMsg(r32, @selector(setBackgroundColor:), r33);
    r35 = DYMsg(item, @selector(titleColor));
    if (r35) goto label_0x4bcaac;
    r36 = hook_or_fn_0x4be820(r35, 16777215, r33);

label_0x4bcaac: ;
    r37 = DYMsg(self, @selector(iconView));
    r38 = DYMsg(r37, @selector(setTintColor:), r36);
    if (r35) goto label_0x4bcacc;
    r39 = hook_or_fn_0x4be840(r35, r36);
    r40 = DYMsg(self, @selector(toggleSwitch));
    r41 = DYMsg(r40, @selector(setOnTintColor:), r39);
    r42 = DYMsg(item, @selector(title));
    r43 = DYMsg(self, @selector(titleLbl));
    r44 = DYMsg(r43, @selector(setText:), ((r42 == 0) ? DYVal(@"" ) : DYVal(r42)));
    r45 = DYMsg(item, @selector(titleColor));
    if (r45) goto label_0x4bcb58;
    r46 = hook_or_fn_0x4b078c(r45, ((r42 == 0) ? DYVal(@"" ) : DYVal(r42)));

label_0x4bcb58: ;
    r47 = DYMsg(self, @selector(titleLbl));
    r48 = DYMsg(r47, @selector(setTextColor:), r46);
    if (r45) goto label_0x4bcb78;
    r49 = DYCallSDK(objc_getAssociatedObject, item, 0x88bf46, r46);
    r50 = DYMsg(r49, @selector(length));
    r51 = DYMsg(self, @selector(infoBtn));
    r52 = DYMsg(r51, @selector(setHidden:), (r50 == 0));
    r53 = hook_or_fn_0x4b079c(r51, 0x88bf46, (r50 == 0));
    r54 = DYMsg(self, @selector(infoBtn));
    r55 = DYMsg(r54, @selector(setTintColor:), r53);
    r56 = DYMsg(item, @selector(isEnable));
    r57 = DYMsg(r32, @selector(setAlpha:), 0.34);
    r58 = DYMsg(self, @selector(iconView));
    r59 = DYMsg(r58, @selector(setAlpha:), 0.34);
    r60 = DYMsg(self, @selector(titleLbl));
    r61 = DYMsg(r60, @selector(setAlpha:), 0.34);
    r62 = DYMsg(self, @selector(detailPill));
    r63 = DYMsg(r62, @selector(setAlpha:), 0.34);
    r64 = DYMsg(self, @selector(chevronView));
    r65 = DYMsg(r64, @selector(setAlpha:), 0.34);
    r66 = DYMsg(item, @selector(cellType));
    r67 = DYCallSDK(objc_getAssociatedObject, item, 0x88bf4c, r53);
    r68 = DYCallSDK(objc_getAssociatedObject, item, 0x88bf4d, r53);
    r69 = DYMsg(self, @selector(toggleSwitch));
    r70 = DYMsg(r69, @selector(setHidden:), (r66 != 6));
    r71 = DYMsg(self, @selector(segmentPill));
    r72 = DYMsg(r71, @selector(setHidden:), ((r66 != 6) ? (r67 == 0) : (0 + 1)));
    r73 = DYMsg(self, @selector(menuChoiceBtn));
    r74 = DYMsg(r73, @selector(setHidden:), ((r66 != 6) ? (r67 == 0) : (0 + 1)));
    if (r66 != 6) goto label_0x4bcdf4;
    r75 = DYMsg(self, @selector(toggleSwitch));
    r76 = DYMsg(r75, @selector(setEnabled:), r56);
    r77 = DYMsg(self, @selector(toggleSwitch));
    r78 = DYMsg(r77, @selector(setAlpha:), 0.42);
    r79 = DYMsg(self, @selector(toggleSwitch));
    r80 = DYMsg(r79, @selector(isOn));
    r81 = DYMsg(item, @selector(isSwitchOn));
    if (r80 == r81) goto label_0x4bcdbc;
    r82 = DYMsg(self, @selector(toggleSwitch));
    r83 = DYMsg(item, @selector(isSwitchOn));
    r84 = DYMsg(r82, @selector(setOn:animated:), r83, 0);

label_0x4bcdbc: ;
    r85 = DYMsg(self, @selector(detailPill));
    r86 = DYMsg(r85, @selector(setHidden:), 1);
    r87 = DYMsg(self, @selector(chevronView));
    r88 = DYMsg(r87, @selector(setHidden:), 1);

label_0x4bcdec: ;
    goto label_0x4bd348;

label_0x4bcdf4: ;
    if (!r67) goto label_0x4bcf34;
    r89 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r90 = DYMsg(r67, @selector(key));
    r91 = DYMsg(r89, @selector(integerForKey:), r90);
    if (((r91 >> 63) & 1)) goto label_0x4bce50;
    r92 = DYMsg(r67, @selector(options));
    r93 = DYMsg(r92, @selector(count));
    if (r91 < r93) goto label_0x4bce54;

label_0x4bce50: ;

label_0x4bce54: ;
    r94 = DYMsg(self, @selector(segmentPill));
    r95 = DYMsg(r67, @selector(options));
    r96 = DYMsg(r94, @selector(configureWithOptions:selectedIndex:enabled:), r95, 0, r56);
    *(v29 - 0xa0) = /* weak */ self;
    r97 = DYMsg(self, @selector(segmentPill));
    r98 = DYMsg(r97, @selector(setOnSelect:), &local_0x78);
    r99 = DYMsg(self, @selector(detailPill));
    r100 = DYMsg(r99, @selector(setHidden:), 1);
    r101 = DYMsg(self, @selector(chevronView));
    r102 = DYMsg(r101, @selector(setHidden:), 1);
    goto label_0x4bd348;

label_0x4bcf34: ;
    if (!((r67 != 0) ? 0 : ((r66 == 6) ? 0 : (r68 != 0)))) goto label_0x4bcfd8;
    r103 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r104 = DYMsg(r68, @selector(key));
    r105 = DYMsg(r103, @selector(integerForKey:), r104);
    if (((r105 >> 63) & 1)) goto label_0x4bcf8c;
    r106 = DYMsg(r68, @selector(options));
    r107 = DYMsg(r106, @selector(count));
    if (r105 < r107) goto label_0x4bcf90;

label_0x4bcf8c: ;

label_0x4bcf90: ;
    r108 = DYMsg(r68, @selector(options));
    r109 = DYMsg(r108, @selector(count));
    if (!r109) goto label_0x4bd104;
    r110 = DYMsg(r68, @selector(options));
    r111 = DYMsg(r110, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x4bd10c;

label_0x4bcfd8: ;
    r112 = DYMsg(item, @selector(detail));
    r113 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(length));
    r114 = DYMsg(self, @selector(detailPill));
    r115 = DYMsg(r114, @selector(setHidden:), (r113 == 0));
    r116 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(length));
    if (!r116) goto label_0x4bd4b4;
    r117 = DYMsg(self, @selector(detailPill));
    r118 = DYMsg(r117, @selector(setText:), ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)));
    r119 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(isEqualToString:), @"隐藏");
    if ((r119 & 1)) goto label_0x4bd0b8;
    r120 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(isEqualToString:), @"移除");
    if ((r120 & 1)) goto label_0x4bd0b8;
    r121 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(containsString:), @"已移除");
    if ((r121 & 1)) goto label_0x4bd0b8;
    r122 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(containsString:), @"已屏蔽");
    if ((r122 & 1)) goto label_0x4bd0b8;
    r123 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(containsString:), @"已开");
    if ((r123 & 1)) goto label_0x4bd0b8;
    r124 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(containsString:), @"开启");
    if ((r124 & 1)) goto label_0x4bd0b8;
    r125 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(isEqualToString:), @"实时调节");
    if (!r125) goto label_0x4bd4d4;

label_0x4bd0b8: ;
    r126 = hook_or_fn_0x4be7e0();

label_0x4bd0cc: ;
    r127 = DYMsg(self, @selector(detailPill));
    r128 = DYMsg(r127, @selector(setBackgroundColor:), r126);
    if (!(1 & 1)) goto label_0x4bd480;
    r129 = hook_or_fn_0x4be7f4(r126, r126);
    goto label_0x4bd490;

label_0x4bd104: ;
    r130 = DYMsg(self, @selector(menuChoiceBtn));
    r131 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ ⌄");
    r132 = DYMsg(r130, @selector(setTitle:forState:), r131, 0);
    r133 = DYMsg(self, @selector(menuChoiceBtn));
    r134 = hook_or_fn_0x4b078c(r133, r131, 0);
    r135 = DYMsg(r133, @selector(setTitleColor:forState:), r134, 0);
    r136 = hook_or_fn_0x4b17cc(r133, r134, 0);
    r137 = DYMsg(self, @selector(menuChoiceBtn));
    r138 = DYMsg(r137, @selector(setBackgroundColor:), r136);
    r139 = DYMsg(self, @selector(menuChoiceBtn));
    r140 = DYMsg(r139, @selector(setEnabled:), ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)));
    r141 = DYMsg(self, @selector(menuChoiceBtn));
    r142 = DYMsg(r141, @selector(setAlpha:), d0);
    r143 = DYMsg(r68, @selector(options));
    r144 = DYMsg(r143, @selector(count));
    r145 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r144);

label_0x4bd228: ;
    r146 = DYMsg(r68, @selector(options));
    r147 = DYMsg(r146, @selector(count));
    if (0 >= r147) goto label_0x4bd2cc;
    r148 = DYMsg(r68, @selector(options));
    r149 = DYMsg(r148, @selector(objectAtIndexedSubscript:), 0);
    r150 = DYMsg(objc_getClass("UIAction"), @selector(actionWithTitle:image:identifier:handler:), r149, 0, 0, &local_0x48);
    r151 = DYMsg(r150, @selector(setState:), (0 == 0));
    r152 = DYMsg(r145, @selector(addObject:), r150);
    goto label_0x4bd228;

label_0x4bd2cc: ;
    r153 = DYMsg(objc_getClass("UIMenu"), @selector(menuWithTitle:children:), @"", r145);
    r154 = DYMsg(self, @selector(menuChoiceBtn));
    r155 = DYMsg(r154, @selector(setMenu:), r153);
    r156 = DYMsg(self, @selector(detailPill));
    r157 = DYMsg(r156, @selector(setHidden:), 1);
    r158 = DYMsg(self, @selector(chevronView));
    r159 = DYMsg(r158, @selector(setHidden:), 1);

label_0x4bd348: ;
    r160 = DYMsg(self, @selector(cardBg));
    r161 = DYMsg(r160, @selector(layer));
    if (position == 3) goto label_0x4bd3f0;
    if (position == 1) goto label_0x4bd3bc;
    if (position) goto label_0x4bd430;
    r162 = DYMsg(r161, @selector(setCornerRadius:), 18);
    r163 = DYMsg(self, @selector(cardBg));
    r164 = DYMsg(r163, @selector(layer));
    goto label_0x4bd424;
    r165 = DYMsg(r164, @selector(setCornerRadius:), 18);
    r166 = DYMsg(self, @selector(cardBg));
    r167 = DYMsg(r166, @selector(layer));
    r168 = DYMsg(r167, @selector(setMaskedCorners:), 3);
    goto label_0x4bd438;
    r169 = DYMsg(r167, @selector(setCornerRadius:), 18);
    r170 = DYMsg(self, @selector(cardBg));
    r171 = DYMsg(r170, @selector(layer));

label_0x4bd424: ;
    r172 = DYMsg(v0, @selector(setMaskedCorners:), v2);
    goto label_0x4bd43c;
    r173 = DYMsg(r171, @selector(setCornerRadius:), 0.0);

label_0x4bd438: ;
    r174 = DYMsg(self, @selector(sepLine));
    r175 = DYMsg(r174, @selector(setHidden:), 0);
    r176 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x4bd480: ;
    r177 = hook_or_fn_0x4b079c();
    r178 = DYMsg(self, @selector(detailPill));
    r179 = DYMsg(r178, @selector(setTextColor:), r177);

label_0x4bd4b4: ;
    r180 = DYMsg(self, @selector(chevronView));
    r181 = DYMsg(r180, @selector(setHidden:), 0);
    goto label_0x4bcdec;

label_0x4bd4d4: ;
    r182 = hook_or_fn_0x4b17cc();
    goto label_0x4bd0cc;

label_0x4bd4ec: ;
    r183 = DYCallSDK(dispatch_once, 0x8910b8, __global_block_0x4be9cc);
    goto label_0x4bc8d4;

label_0x4bd504: ;
    r184 = DYMsg(item, @selector(containsString:), @"airplane");
    if ((r184 & 1)) goto label_0x4bc9f4;
    r185 = DYMsg(item, @selector(containsString:), @"share");
    if ((r185 & 1)) goto label_0x4bc9f4;
    r186 = DYMsg(item, @selector(containsString:), @"clock");
    if ((r186 & 1)) goto label_0x4bc9f4;
    r187 = DYMsg(item, @selector(containsString:), @"location");
    if ((r187 & 1)) goto label_0x4bc9f4;
    r188 = DYMsg(item, @selector(containsString:), @"quaver");
    if (!(r188 & 1)) goto label_0x4bd570;

label_0x4bd564: ;

label_0x4bd568: ;
    goto label_0x4bc9f4;

label_0x4bd570: ;
    r189 = DYMsg(item, @selector(containsString:), @"camera");
    if ((r189 & 1)) goto label_0x4bc9f4;
    r190 = DYMsg(item, @selector(containsString:), @"image");
    if (!(r190 & 1)) goto label_0x4bd5a4;
    goto label_0x4bd564;

label_0x4bd5a4: ;
    r191 = DYMsg(item, @selector(containsString:), @"phone");
    if ((r191 & 1)) goto label_0x4bc9f4;
    r192 = DYMsg(item, @selector(containsString:), @"pen");
    if ((r192 & 1)) goto label_0x4bc9f4;
    r193 = DYMsg(item, @selector(containsString:), @"module");
    if ((r193 & 1)) goto label_0x4bd5fc;
    r194 = DYMsg(item, @selector(containsString:), @"square");
    if ((r194 & 1)) goto label_0x4bd5fc;
    r195 = DYMsg(item, @selector(containsString:), @"collection");
    if (!(r195 & 1)) goto label_0x4bd608;

label_0x4bd5fc: ;
    goto label_0x4bd564;

label_0x4bd608: ;
    r196 = DYMsg(item, @selector(containsString:), @"arrow");
    if (!(r196 & 1)) goto label_0x4bd624;
    goto label_0x4bd564;

label_0x4bd624: ;
    r197 = DYMsg(item, @selector(containsString:), @"eye");
    if (!(r197 & 1)) goto label_0x4bd640;
    goto label_0x4bd564;

label_0x4bd640: ;
    r198 = DYMsg(item, @selector(containsString:), @"hamburger");
    if (!(r198 & 1)) goto label_0x4bd65c;
    goto label_0x4bd564;

label_0x4bd65c: ;
    r199 = DYMsg(item, @selector(containsString:), @"magic");
    if (!(r199 & 1)) goto label_0x4bd678;
    goto label_0x4bd564;

label_0x4bd678: ;
    r200 = DYMsg(item, @selector(containsString:), @"text");
    if ((r200 & 1)) goto label_0x4bc9f4;
    r201 = DYMsg(item, @selector(containsString:), @"emoji");
    if ((r201 & 1)) goto label_0x4bc9f4;
    r202 = DYMsg(item, @selector(containsString:), @"plus");
    if ((r202 & 1)) goto label_0x4bc9f4;
    r203 = DYMsg(item, @selector(containsString:), @"rectangle");
    if (!(r203 & 1)) goto label_0x4bd6cc;
    goto label_0x4bd564;

label_0x4bd6cc: ;
    r204 = DYMsg(0, @selector(identifier));
    r205 = DYMsg(((r204 == 0) ? DYVal(r68 ) : DYVal(r204)), @selector(containsString:), @"BottomBar");
    if (!(r205 & 1)) goto label_0x4bd708;
    goto label_0x4bd72c;

label_0x4bd708: ;
    r206 = DYMsg(((r204 == 0) ? DYVal(r68 ) : DYVal(r204)), @selector(containsString:), @"TopChannel");
    goto label_0x4bd568;
    goto label_0x4bd740;

label_0x4bd740: ;
    r207 = __Unwind_Resume(v0);

label_0x4bc8a0: ;
label_0x4bc8e4: ;
label_0x4bc9f4: ;
label_0x4bcacc: ;
label_0x4bcb78: ;
label_0x4bd10c: ;
label_0x4bd3bc: ;
label_0x4bd3f0: ;
label_0x4bd430: ;
label_0x4bd43c: ;
label_0x4bd490: ;
label_0x4bd72c: ;
    return;
}

// [0x4bd750..0x4bdae8]
- (void)refreshAppearanceInPlaceExcludingSwitch:(id)refreshAppearanceInPlaceExcludingSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    r1 = DYMsg(self, @selector(boundItem));
    if (!r1) goto label_0x4bdac0;
    r2 = DYMsg(r1, @selector(isEnable));
    r3 = DYMsg(self, @selector(iconView));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.34);
    r5 = DYMsg(self, @selector(titleLbl));
    r6 = DYMsg(r5, @selector(setAlpha:), 0.34);
    r7 = DYMsg(self, @selector(detailPill));
    r8 = DYMsg(r7, @selector(setAlpha:), 0.34);
    r9 = DYMsg(self, @selector(chevronView));
    r10 = DYMsg(r9, @selector(setAlpha:), 0.34);
    r11 = DYMsg(r1, @selector(cellType));
    r12 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bf4c, refreshAppearanceInPlaceExcludingSwitch);
    if (r11 != 6) goto label_0x4bd8e8;
    r13 = DYMsg(self, @selector(toggleSwitch));
    r14 = DYMsg(r13, @selector(setEnabled:), r2);
    r15 = DYMsg(self, @selector(toggleSwitch));
    r16 = DYMsg(r15, @selector(setAlpha:), 0.42);
    r17 = DYMsg(self, @selector(toggleSwitch));
    if (r17 == refreshAppearanceInPlaceExcludingSwitch) goto label_0x4bdab8;
    r18 = DYMsg(self, @selector(toggleSwitch));
    r19 = DYMsg(r18, @selector(isOn));
    r20 = DYMsg(r1, @selector(isSwitchOn));
    if (r19 == r20) goto label_0x4bdabc;
    r21 = DYMsg(self, @selector(toggleSwitch));
    r22 = DYMsg(r1, @selector(isSwitchOn));
    r23 = DYMsg(r21, @selector(setOn:animated:), r22, 0);
    goto label_0x4bdab8;

label_0x4bd8e8: ;
    if (!r12) goto label_0x4bd97c;
    r24 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r25 = DYMsg(r12, @selector(key));
    r26 = DYMsg(r24, @selector(integerForKey:), r25);
    if (((r26 >> 63) & 1)) goto label_0x4bd940;
    r27 = DYMsg(r12, @selector(options));
    r28 = DYMsg(r27, @selector(count));
    if (r26 < r28) goto label_0x4bd944;

label_0x4bd940: ;

label_0x4bd944: ;
    r29 = DYMsg(self, @selector(segmentPill));
    r30 = DYMsg(r12, @selector(options));
    r31 = DYMsg(r29, @selector(configureWithOptions:selectedIndex:enabled:), r30, 0, r18);
    goto label_0x4bdab4;

label_0x4bd97c: ;
    r32 = DYMsg(r1, @selector(detail));
    r33 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(length));
    r34 = DYMsg(r30, @selector(detailPill));
    r35 = DYMsg(r34, @selector(setHidden:), (r33 == 0));
    r36 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(length));
    if (!r36) goto label_0x4bdab8;
    r37 = DYMsg(r30, @selector(detailPill));
    r38 = DYMsg(r37, @selector(setText:), ((r32 == 0) ? DYVal(@"" ) : DYVal(r32)));
    r39 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(isEqualToString:), @"隐藏");
    if ((r39 & 1)) goto label_0x4bda3c;
    r40 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(isEqualToString:), @"移除");
    if ((r40 & 1)) goto label_0x4bda3c;
    r41 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(containsString:), @"已移除");
    if ((r41 & 1)) goto label_0x4bda3c;
    r42 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(containsString:), @"已屏蔽");
    if ((r42 & 1)) goto label_0x4bda3c;
    r43 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(containsString:), @"开启");
    if ((r43 & 1)) goto label_0x4bda3c;
    r44 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(isEqualToString:), @"实时调节");
    if (!r44) goto label_0x4bdad0;

label_0x4bda3c: ;
    r45 = hook_or_fn_0x4be7e0();

label_0x4bda50: ;
    r46 = DYMsg(r30, @selector(detailPill));
    r47 = DYMsg(r46, @selector(setBackgroundColor:), r45);
    if (!(1 & 1)) goto label_0x4bda84;
    r48 = hook_or_fn_0x4be7f4(r45, r45);
    goto label_0x4bda94;

label_0x4bda84: ;
    r49 = hook_or_fn_0x4b079c();
    r50 = DYMsg(r30, @selector(detailPill));
    r51 = DYMsg(r50, @selector(setTextColor:), r49);

label_0x4bdab4: ;
    return;

label_0x4bdad0: ;
    r52 = hook_or_fn_0x4b17cc();
    goto label_0x4bda50;

label_0x4bda94: ;
label_0x4bdab8: ;
label_0x4bdabc: ;
label_0x4bdac0: ;
    return;
}

// [0x4bdae8..0x4bdd40]
- (void)handleInfoTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(self, @selector(boundItem));
    if (!r1) goto label_0x4bdd24;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bf46);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4bdd20;
    r4 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bf45);
    r5 = hook_or_fn_0x4b3434(r4, 0x88bf45);
    if ((*DYVal(0x891058))) goto label_0x4bdcbc;
    r6 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r7 = DYMsg(r6, @selector(connectedScenes));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r8) goto label_0x4bdcb0;

label_0x4bdbbc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4bdbd0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x4bdbd0: ;
    r10 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x4bdc88;
    r12 = DYMsg(v8[0], @selector(windows));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r13) goto label_0x4bdc60;

label_0x4bdc10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4bdc20;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x4bdc20: ;
    r15 = DYMsg(v8[0], @selector(isHidden));
    if ((r15 & 1)) goto label_0x4bdc48;
    r16 = DYMsg(v8[0], @selector(rootViewController));
    if (r16) goto label_0x4bdc6c;
    if ((0 + 1) < r13) goto label_0x4bdc14;
    r17 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r17) goto label_0x4bdc10;
    goto label_0x4bdc88;

label_0x4bdc6c: ;
    r18 = DYMsg(r8, @selector(rootViewController));
    if (r18) goto label_0x4bdca4;
    if ((0 + 1) < r8) goto label_0x4bdbc4;
    r19 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r19) goto label_0x4bdbbc;

label_0x4bdca4: ;
    goto label_0x4bdcb4;

label_0x4bdcb0: ;

label_0x4bdcbc: ;
    r20 = DYMsg(0, @selector(presentedViewController));
    if (!r20) goto label_0x4bdcec;
    r21 = DYMsg(0, @selector(presentedViewController));
    goto label_0x4bdcb4;

label_0x4bdcec: ;
    if (!0) goto label_0x4bdd18;
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), 0, @"info.circle", (0 + 1), (0 + 1), @"我知道了", 0, @selector(iconOnlyMode), v9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4bdd3c;
    return;

label_0x4bdd3c: ;

label_0x4bdbc4: ;
label_0x4bdc14: ;
label_0x4bdc48: ;
label_0x4bdc60: ;
label_0x4bdc88: ;
label_0x4bdcb4: ;
label_0x4bdd18: ;
label_0x4bdd20: ;
label_0x4bdd24: ;
    return;
}

// [0x4bdd40..0x4bdea8] // Keys: DYInsStyleEnabled
- (void)handleSwitchChanged:(id)handleSwitchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x28;
    DYVal v2;
    r1 = DYMsg(self, @selector(boundItem));
    if (!r1) goto label_0x4bde68;
    r2 = DYMsg(r1, @selector(isEnable));
    if (!(r2 & 1)) goto label_0x4bde68;
    r3 = DYMsg(handleSwitchChanged, @selector(isOn));
    if (!r3) goto label_0x4bdd8c;
    r4 = hook_or_fn_0x3812a4(r3, handleSwitchChanged);
    if (!(r4 & 1)) goto label_0x4bde8c;
    r5 = DYMsg(handleSwitchChanged, @selector(isOn));
    if (!r5) goto label_0x4bdde8;
    r6 = hook_or_fn_0x3812a4(r5, handleSwitchChanged);
    if (!r6) goto label_0x4bdde8;
    r7 = hook_or_fn_0x3812a4(r6, handleSwitchChanged);
    if ((r7 & 1)) goto label_0x4bdde8;
    r8 = DYMsg(r1, @selector(identifier));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleEnabled");
    if ((r9 & 1)) goto label_0x4bdde8;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r10, @selector(setBool:forKey:), 1, @"DYInsStyleEnabled");

label_0x4bdde8: ;
    (*DYVal(0x891070)) = /* weak */ handleSwitchChanged;
    r12 = DYMsg(r1, @selector(switchChangedBlock));
    if (!r12) goto label_0x4bde30;
    r13 = DYMsg(handleSwitchChanged, @selector(isOn));
    r14 = DYMsg(r1, @selector(setIsSwitchOn:), v2);
    r15 = DYMsg(r1, @selector(switchChangedBlock));
    (r15[0x10])(r15, handleSwitchChanged);
    return;
    *&local_0x28 = /* weak */ handleSwitchChanged;
    r16 = DYCallSDK(dispatch_time, 0, 0x1ad27480);
    r17 = DYCallSDK(dispatch_after, r16, dispatch_main_q, &local_0x0);
    goto label_0x4bde7c;

label_0x4bde68: ;
    r18 = DYMsg(r1, @selector(isSwitchOn));
    r19 = DYMsg(handleSwitchChanged, @selector(setOn:animated:), r18, 1);
    return;
    r20 = DYMsg(handleSwitchChanged, @selector(setOn:animated:), 0, 1);
    r21 = hook_or_fn_0x47c788((*DYVal(0x891058)), 0, 1);
    goto label_0x4bde7c;

label_0x4bdd8c: ;
label_0x4bde30: ;
label_0x4bde7c: ;
label_0x4bde8c: ;
    return;
}

// [0x4bdea8..0x4be490]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsRowCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(contentView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = DYMsg(self, @selector(cardBg));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(16, 0.0, d2, d3));
    r10 = DYMsg(self, @selector(cardBg));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, @selector(layoutSubviews));
    r13 = DYMsg(self, @selector(cardBg));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14, @selector(layoutSubviews));
    r16 = DYMsg(self, @selector(cardBg));
    r17 = DYMsg(r16, @selector(viewWithTag:), 0x238d);
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(14, 0.0, 30, 30));
    r19 = DYMsg(r17, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerRadius:), 9);
    r21 = DYMsg(self, @selector(iconView));
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake(6, 6, 18, 18));
    r23 = DYMsg(r17, @selector(frame));
    r24 = DYCallSDK(CGRectGetMaxX, r23, @selector(layoutSubviews), 0x238d);
    r25 = DYMsg(self, @selector(toggleSwitch));
    r26 = DYMsg(r25, @selector(isHidden));
    if (!(r26 & 1)) goto label_0x4be158;
    r27 = DYMsg(self, @selector(segmentPill));
    r28 = DYMsg(r27, @selector(isHidden));
    if (!(r28 & 1)) goto label_0x4be1e4;
    r29 = DYMsg(self, @selector(menuChoiceBtn));
    r30 = DYMsg(r29, @selector(isHidden));
    if (!(r30 & 1)) goto label_0x4be23c;
    r31 = DYMsg(self, @selector(chevronView));
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake((d9 + -14), 12, 10, 14));
    r33 = DYMsg(self, @selector(chevronView));
    r34 = DYMsg(r33, @selector(frame));
    r35 = DYCallSDK(CGRectGetMinX, r34, @selector(layoutSubviews), 0x238d);
    r36 = DYMsg(self, @selector(detailPill));
    r37 = DYMsg(r36, @selector(isHidden));
    if ((r37 & 1)) goto label_0x4be2c8;
    r38 = DYMsg(self, @selector(detailPill));
    r39 = DYMsg(r38, @selector(sizeThatFits:), 0x238d);
    r40 = DYMsg(self, @selector(detailPill));
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake((d9 + -22), 16, 10, 22));
    r42 = DYMsg(self, @selector(detailPill));
    r43 = DYMsg(r42, @selector(frame));
    r44 = DYCallSDK(CGRectGetMinX, r43, @selector(layoutSubviews), 0x238d);
    goto label_0x4be2c4;

label_0x4be158: ;
    r45 = DYMsg(v0, @selector(toggleSwitch));
    r46 = DYMsg(r45, @selector(sizeThatFits:), v2);
    r47 = DYMsg(self, @selector(toggleSwitch));
    r48 = DYMsg(r47, @selector(frame));
    r49 = DYCallSDK(CGRectEqualToRect, r48);
    if ((r49 & 1)) goto label_0x4be1d0;
    r50 = DYMsg(self, @selector(toggleSwitch));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake((d9 - d12), d1, d2, d3));
    r52 = DYCallSDK(CGRectGetMinX, r50);
    goto label_0x4be2c8;

label_0x4be1e4: ;
    r53 = DYMsg(v0, @selector(segmentPill));
    r54 = DYMsg(r53, @selector(preferredWidth));
    r55 = DYMsg(self, @selector(segmentPill));
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(d0, d1, d2, 30));
    r57 = DYMsg(self, @selector(segmentPill));
    goto label_0x4be2b8;

label_0x4be23c: ;
    r58 = DYMsg(self, @selector(menuChoiceBtn));
    r59 = DYMsg(r58, @selector(sizeThatFits:), v2);
    r60 = DYMsg(self, @selector(menuChoiceBtn));
    r61 = DYMsg(r60, @selector(setFrame:), CGRectMake((d9 + -28), 0.5, d2, 28));
    r62 = DYMsg(self, @selector(menuChoiceBtn));
    r63 = DYMsg(r62, @selector(frame));
    r64 = DYCallSDK(CGRectGetMinX, r63);

label_0x4be2c8: ;
    r65 = DYMsg(self, @selector(infoBtn));
    r66 = DYMsg(r65, @selector(isHidden));
    if (!(r66 & 1)) goto label_0x4be34c;
    r67 = DYMsg(self, @selector(titleLbl));
    r68 = DYMsg(r67, @selector(sizeThatFits:), v2);
    r69 = DYMsg(self, @selector(titleLbl));
    r70 = DYMsg(r69, @selector(setFrame:), CGRectMake((d9 - (d9 + -12)), 0.5, d2, d3));
    goto label_0x4be414;

label_0x4be34c: ;
    r71 = DYMsg(self, @selector(titleLbl));
    r72 = DYMsg(r71, @selector(sizeThatFits:), v2);
    r73 = DYMsg(self, @selector(titleLbl));
    r74 = DYMsg(r73, @selector(setFrame:), CGRectMake((d9 - (d9 + -12)), 20, d2, d3));
    r75 = DYMsg(self, @selector(titleLbl));
    r76 = DYMsg(r75, @selector(frame));
    r77 = DYCallSDK(CGRectGetMaxX, r76);
    r78 = DYMsg(self, @selector(infoBtn));
    r79 = DYMsg(r78, @selector(setFrame:), CGRectMake((d9 + -34), 2, 34, d3));
    r80 = DYMsg(self, @selector(sepLine));
    r81 = DYMsg(r80, @selector(isHidden));
    if ((r81 & 1)) goto label_0x4be484;
    r82 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r83 = DYMsg(r82, @selector(scale));
    r84 = DYMsg(self, @selector(sepLine));
    r85 = DYMsg(r84, @selector(setFrame:), CGRectMake((d8 - d10), -14, 34, d3));
    return;

label_0x4be1d0: ;
label_0x4be2b8: ;
label_0x4be2c4: ;
label_0x4be414: ;
label_0x4be484: ;
    return;
}

// [0x4be490..0x4be49c]
- (id)cardBg {
    return self->_cardBg;
}

// [0x4be49c..0x4be4c8]
- (void)setCardBg:(id)cardBg {
    self->_cardBg = cardBg;
    return;
}

// [0x4be4c8..0x4be4d4]
- (id)iconView {
    return self->_iconView;
}

// [0x4be4d4..0x4be500]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x4be500..0x4be50c]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x4be50c..0x4be538]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x4be538..0x4be544]
- (id)infoBtn {
    return self->_infoBtn;
}

// [0x4be544..0x4be570]
- (void)setInfoBtn:(id)infoBtn {
    self->_infoBtn = infoBtn;
    return;
}

// [0x4be570..0x4be57c]
- (id)detailPill {
    return self->_detailPill;
}

// [0x4be57c..0x4be5a8]
- (void)setDetailPill:(id)detailPill {
    self->_detailPill = detailPill;
    return;
}

// [0x4be5a8..0x4be5b4]
- (id)chevronView {
    return self->_chevronView;
}

// [0x4be5b4..0x4be5e0]
- (void)setChevronView:(id)chevronView {
    self->_chevronView = chevronView;
    return;
}

// [0x4be5e0..0x4be5ec]
- (id)toggleSwitch {
    return self->_toggleSwitch;
}

// [0x4be5ec..0x4be618]
- (void)setToggleSwitch:(id)toggleSwitch {
    self->_toggleSwitch = toggleSwitch;
    return;
}

// [0x4be618..0x4be624]
- (id)segmentPill {
    return self->_segmentPill;
}

// [0x4be624..0x4be650]
- (void)setSegmentPill:(id)segmentPill {
    self->_segmentPill = segmentPill;
    return;
}

// [0x4be650..0x4be65c]
- (id)menuChoiceBtn {
    return self->_menuChoiceBtn;
}

// [0x4be65c..0x4be688]
- (void)setMenuChoiceBtn:(id)menuChoiceBtn {
    self->_menuChoiceBtn = menuChoiceBtn;
    return;
}

// [0x4be688..0x4be694]
- (id)sepLine {
    return self->_sepLine;
}

// [0x4be694..0x4be6c0]
- (void)setSepLine:(id)sepLine {
    self->_sepLine = sepLine;
    return;
}

// [0x4be6c0..0x4be6cc]
- (id)boundItem {
    return self->_boundItem;
}

// [0x4be6cc..0x4be6f8]
- (void)setBoundItem:(id)boundItem {
    self->_boundItem = boundItem;
    return;
}

// [0x4be6f8..0x4be704]
- (NSInteger)cardPosition {
    return self->_cardPosition;
}

// [0x4be704..0x4be710]
- (void)setCardPosition:(NSInteger)cardPosition {
    self->_cardPosition = cardPosition;
    return;
}

// [0x4be710..0x4be71c]
- (id)rowLongPressGR {
    return self->_rowLongPressGR;
}

// [0x4be71c..0x4be748]
- (void)setRowLongPressGR:(id)rowLongPressGR {
    self->_rowLongPressGR = rowLongPressGR;
    return;
}


// [0x4bea74..0x4bef54]
+ (double)preferredHeightForItem:(id)preferredHeightForItem tableWidth:(double)tableWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x20, local_0x60, local_0x68, local_0x70, local_0x78, local_0x80, local_0x88, local_0x90, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v2, v3, v5, v8, w8;
    if (!preferredHeightForItem) goto label_0x4bec1c;
    r1 = DYMsg(preferredHeightForItem, @selector(title));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4bec1c;
    r3 = DYMsg(preferredHeightForItem, @selector(cellType));
    r4 = DYCallSDK(objc_getAssociatedObject, preferredHeightForItem, 0x88bf4c, preferredHeightForItem, tableWidth);
    r5 = DYCallSDK(objc_getAssociatedObject, preferredHeightForItem, 0x88bf4d, preferredHeightForItem, tableWidth);
    if (r3 == 6) goto label_0x4bec24;
    if (!r4) goto label_0x4bec34;
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), preferredHeightForItem, tableWidth);
    r7 = DYMsg(r4, @selector(options));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r8) goto label_0x4becd0;

label_0x4beb9c: ;
    if ((*DYVal(v8)) == DYVal(UIFontWeightSemibold)) goto label_0x4bebac;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x90, 1);
    r11 = DYMsg((*DYVal(v8))[0], @selector(sizeWithAttributes:), r10);
    if ((0 + 1) < r8) goto label_0x4beba0;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r12) goto label_0x4beb9c;
    goto label_0x4becd4;
    goto label_0x4bef24;

label_0x4bec24: ;
    goto label_0x4bee48;

label_0x4bec34: ;
    if (!w8) goto label_0x4becfc;
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(DYVal(NSFontAttributeName), @selector(key));
    r15 = DYMsg(r13, @selector(integerForKey:), r14);
    if (((r15 >> 63) & 1)) goto label_0x4bec8c;
    r16 = DYMsg(DYVal(NSFontAttributeName), @selector(options));
    r17 = DYMsg(r16, @selector(count));
    if (r15 < r17) goto label_0x4bec90;

label_0x4bec8c: ;

label_0x4bec90: ;
    r18 = DYMsg(DYVal(NSFontAttributeName), @selector(options));
    r19 = DYMsg(r18, @selector(count));
    if (!r19) goto label_0x4bed9c;
    r20 = DYMsg(DYVal(NSFontAttributeName), @selector(options));
    r21 = DYMsg(r20, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x4beda4;

label_0x4becd0: ;

label_0x4becf0: ;
    goto label_0x4bee44;

label_0x4becfc: ;
    r22 = DYMsg(preferredHeightForItem, @selector(detail));
    r23 = DYMsg(((r22 == 0) ? DYVal(@"" ) : DYVal(r22)), @selector(length));
    if (!r23) goto label_0x4bee44;
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x70, 1);
    r26 = DYMsg(((r22 == 0) ? DYVal(@"" ) : DYVal(r22)), @selector(sizeWithAttributes:), r25);
    goto label_0x4becf0;

label_0x4bed9c: ;
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ ⌄");
    r28 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"%@ ⌄", v3);
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x80, 1);
    r30 = DYMsg(r27, @selector(sizeWithAttributes:), r29);

label_0x4bee48: ;
    r31 = DYCallSDK(objc_getAssociatedObject, preferredHeightForItem, 0x88bf46);
    r32 = DYMsg(r31, @selector(length));
    r33 = DYMsg(preferredHeightForItem, @selector(title));
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x60, 1);
    r36 = DYMsg(r33, @selector(boundingRectWithSize:options:attributes:context:), 3, r35, 0, v5);
    if (stack_chk_guard != 0x404a000000000000) goto label_0x4bef50;
    return (15.2 + 24);

label_0x4bef50: ;

label_0x4beba0: ;
label_0x4bebac: ;
label_0x4bec1c: ;
label_0x4becd4: ;
label_0x4beda4: ;
label_0x4bee44: ;
label_0x4bef24: ;
    return (double)DYVal();
}

@end
