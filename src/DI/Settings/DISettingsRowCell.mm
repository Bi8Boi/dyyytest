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
    r1 = [(id)arg1 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, arg1, arg2, arg3);
    return [arg0[0x20] setFrame:CGRectMake(24, 10, d2, 18)];
}

// [0x4be798..0x4be7e0]
DYVal hook_or_fn_0x4be798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (*0x891070 == *(arg0 + 0x20)) goto label_0x4be7c8;
    return *0x891070;

label_0x4be7c8: ;
    return DY_SDK_CALL(objc_storeWeak, 0x891070, 0);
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
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 setBool:1 forKey:@"DYInsStyleEnabled"];

label_0x4be8b8: ;
    r6 = [arg0[0x20] selectIndex];
    if (!r6) goto label_0x4be944;
    r7 = [arg0[0x20] selectIndex];
    return (r7[0x10])(r7, arg1);
    goto label_0x4be938;
    r8 = [(id)*(r7 + 0x28) segmentPill];
    r9 = [r7[0x20] options];
    r10 = [(id)r8 configureWithOptions:r9 selectedIndex:0 enabled:r7[0x30]];
    r11 = hook_or_fn_0x47c788(*0x891058, arg1, r9, 0);

label_0x4be938: ;
    return *0x891058;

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
    r3 = [arg0[0x20] selectIndex];
    if (!r3) goto label_0x4be9c4;
    r4 = [arg0[0x20] selectIndex];
    return (r4[0x10])(r4, arg0[0x28]);
    goto label_0x4be9b8;
    r5 = hook_or_fn_0x47c788(*0x891058, arg0[0x28]);

label_0x4be9b8: ;
    return *0x891058;

label_0x4be9c4: ;
    return v0;

label_0x4be9ac: ;
    return (DYVal)DYVal();
}

// [0x4be9cc..0x4bea08] // GlobalBlock struct @ 0x7502e8 | Refs: NSSet
DYVal __global_block_invoke_0x4be9cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSSet setWithArray:@[@"home", @"reels", @"dm", @"share", @"search", @"profile", @"plus", @"more", @"like", @"comment", @"repost", @"bookmark", /* +78 more */]];
    g_data_0x8910b0 = r1;
    return g_data_0x8910b0;
}

// [0x4bea08..0x4bea60]
DYVal hook_or_fn_0x4bea08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v20;
    r1 = [(id)arg0 cardBg];
    r2 = [(id)r1 setBackgroundColor:v20];
    r3 = [arg0[0x20] cardBg];
    r4 = [(id)r3 setTransform:&local_0x0];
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
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x4bf1d8;

label_0x4befa8: ;

label_0x4befac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4befbc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x4befbc: ;
    r4 = [v8[0] itemArray];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r5) goto label_0x4bf1b8;

label_0x4befec: ;
    if ((*v8) == (*v8)) goto label_0x4beffc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x4beffc: ;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf52);
    if (!r7) goto label_0x4bf16c;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf54);
    r9 = [(id)r8 isEqualToString:@"page"];
    if (!r9) goto label_0x4bf048;
    r10 = [v8[0] setIsEnable:1];
    goto label_0x4bf168;

label_0x4bf048: ;
    r11 = [v8[0] identifier];
    r12 = hook_or_fn_0x3812a4(r11);
    if ((r12 & 1)) goto label_0x4bf0e4;
    r13 = [(id)r11 length];
    if (!r13) goto label_0x4bf0e4;
    r14 = [(id)r11 isEqualToString:@"DYInsBackupRestore"];
    if ((r14 & 1)) goto label_0x4bf0e4;
    r15 = [(id)r11 isEqualToString:@"DYInsBugFeedback"];
    if ((r15 & 1)) goto label_0x4bf0e4;
    r16 = [(id)r11 isEqualToString:@"DYInsFeatureSuggestion"];
    if ((r16 & 1)) goto label_0x4bf0e4;
    r17 = [(id)r11 isEqualToString:@"DYInsCheckUpdate"];
    if ((r17 & 1)) goto label_0x4bf0e4;
    r18 = [(id)r11 isEqualToString:@"DYInsMutePluginUpdate"];
    if ((r18 & 1)) goto label_0x4bf0e4;
    r19 = [(id)r11 isEqualToString:@"DYInsDonateEntry"];
    if (!(r19 & 1)) goto label_0x4bf178;

label_0x4bf0e4: ;
    r20 = [v8[0] setIsEnable:1];
    if ((r1 & 1)) goto label_0x4bf168;
    r21 = [v8[0] identifier];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x4bf160;
    if (g_data_0x88ce58 != -1) goto label_0x4bf190;

label_0x4bf134: ;
    r23 = [(id)g_data_0x88ce50 containsObject:r21];
    if (!r23) goto label_0x4bf168;
    r24 = [v8[0] setDetail:@"需 iOS 26+"];
    goto label_0x4bf168;
    if ((0 + 1) < r5) goto label_0x4beff0;
    goto label_0x4bf1a8;

label_0x4bf178: ;
    r25 = [(id)r21 isEqualToString:@"DYInsDisclaimerEntry"];
    goto label_0x4bf0e8;

label_0x4bf190: ;
    r26 = DY_SDK_CALL(dispatch_once, 0x88ce58, __global_block_0x02b124);
    goto label_0x4bf134;
    r27 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r27) goto label_0x4befec;
    if ((r27 + 1) < v8) goto label_0x4befac;
    r28 = [(id)arg0 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r28) goto label_0x4befa8;
    if ((*stack_chk_guard) != v8) goto label_0x4bf1f4;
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
    r1 = [(id)*(arg0 + 0x20) tableView];
    if (!r1) goto label_0x4bf230;
    r2 = [(id)*(arg0 + 0x20) applyAnimatedVisibilityDiff];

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
    r1 = DY_SDK_CALL(dispatch_once, 0x8910a8, __global_block_0x4bf338);
    goto label_0x4bf258;
    return (DYVal)DYVal();
}

// [0x4bf288..0x4bf2ac]
DYVal hook_or_fn_0x4bf288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) reloadSettingsUI];
    return *(arg0 + 0x20);
}

// [0x4bf2ac..0x4bf338] // Keys: DYInsSettingsCustomName | Refs: NSCharacterSet, NSUserDefaults
DYVal hook_or_fn_0x4bf2ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsSettingsCustomName"];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    return ((r5 == 0) ? @"DYins" : r4);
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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x4bc4e0;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [(id)r1 setSelectionStyle:0];
    r8 = [UIView new];
    r1->_cardBg = r8;
    r9 = hook_or_fn_0x4be804(r1->_cardBg, @selector(initWithStyle:reuseIdentifier:), 0, reuseIdentifier);
    r10 = [r1->_cardBg setBackgroundColor:r9];
    r11 = [r1->_cardBg setClipsToBounds:0];
    r12 = [r1->_cardBg layer];
    r13 = [(id)r12 setCornerCurve:(*kCACornerCurveContinuous)];
    r14 = [(id)r1 contentView];
    r15 = [(id)r14 addSubview:r1->_cardBg];
    r16 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleRowLongPress:)];
    r1->_rowLongPressGR = r16;
    r17 = [r1->_rowLongPressGR setMinimumPressDuration:r1];
    r18 = [r1->_rowLongPressGR setEnabled:0];
    r19 = [r1->_cardBg addGestureRecognizer:r1->_rowLongPressGR];
    r20 = [UIView new];
    r21 = [(id)r20 setTag:0x238d];
    r22 = [(id)r20 layer];
    r23 = [(id)r22 setCornerRadius:8.5];
    r24 = [(id)r20 layer];
    r25 = [(id)r24 setCornerCurve:(*kCACornerCurveContinuous)];
    r26 = [(id)r20 setUserInteractionEnabled:0];
    r27 = [r1->_cardBg addSubview:r20];
    r28 = [UIImageView new];
    r1->_iconView = r28;
    r29 = [r1->_iconView setContentMode:1];
    r30 = hook_or_fn_0x4be820(r29, @selector(initWithStyle:reuseIdentifier:), 1, @selector(handleRowLongPress:));
    r31 = [r1->_iconView setTintColor:r30];
    r32 = [(id)r20 addSubview:r1->_iconView];
    r33 = [UILabel new];
    r1->_titleLbl = r33;
    r34 = [UIFont systemFontOfSize:r1->_iconView weight:@selector(handleRowLongPress:)];
    r35 = [r1->_titleLbl setFont:r34];
    r36 = hook_or_fn_0x4b078c(r34, @selector(initWithStyle:reuseIdentifier:), r34, @selector(handleRowLongPress:));
    r37 = [r1->_titleLbl setTextColor:r36];
    r38 = [r1->_titleLbl setNumberOfLines:0];
    r39 = [r1->_titleLbl setLineBreakMode:0];
    r40 = [r1->_cardBg addSubview:r1->_titleLbl];
    r41 = [UIButton buttonWithType:1];
    r1->_infoBtn = r41;
    r42 = [r1->_infoBtn setHidden:1];
    r43 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@selector(handleRowLongPress:)];
    r44 = [UIImage systemImageNamed:@"exclamationmark.circle" withConfiguration:r43];
    r45 = [r1->_infoBtn setImage:r44 forState:0];
    r46 = hook_or_fn_0x4b079c(r44, @selector(initWithStyle:reuseIdentifier:), r44, 0);
    r47 = [r1->_infoBtn setTintColor:r46];
    r48 = [r1->_infoBtn setAccessibilityLabel:@"说明"];
    r49 = [r1->_infoBtn addTarget:r1 action:@selector(handleInfoTap) forControlEvents:64];
    r50 = [r1->_cardBg addSubview:r1->_infoBtn];
    r51 = [UILabel new];
    r1->_detailPill = r51;
    r52 = [UIFont systemFontOfSize:r1->_infoBtn weight:@selector(handleInfoTap)];
    r53 = [r1->_detailPill setFont:r52];
    r54 = [r1->_detailPill setTextAlignment:1];
    r55 = [r1->_detailPill layer];
    r56 = [(id)r55 setCornerRadius:11];
    r57 = [r1->_detailPill layer];
    r58 = [(id)r57 setCornerCurve:(*kCACornerCurveContinuous)];
    r59 = [r1->_detailPill setClipsToBounds:1];
    r60 = [r1->_cardBg addSubview:r1->_detailPill];
    r61 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:@selector(handleInfoTap)];
    r62 = [UIImage systemImageNamed:@"chevron.right" withConfiguration:r61];
    r63 = [(id)r62 imageWithRenderingMode:2];
    r64 = [[UIImageView alloc] initWithImage:r63];
    r1->_chevronView = r64;
    r65 = hook_or_fn_0x4b17ac(r63, @selector(initWithStyle:reuseIdentifier:), r63, r61);
    r66 = [r1->_chevronView setTintColor:r65];
    r67 = [r1->_chevronView setContentMode:1];
    r68 = [r1->_cardBg addSubview:r1->_chevronView];
    r69 = [UISwitch new];
    r1->_toggleSwitch = r69;
    r70 = hook_or_fn_0x4be840(r1->_toggleSwitch, @selector(initWithStyle:reuseIdentifier:), r1->_chevronView, r61);
    r71 = [r1->_toggleSwitch setOnTintColor:r70];
    r72 = [r1->_toggleSwitch addTarget:r1 action:@selector(handleSwitchChanged:) forControlEvents:0x1000];
    r73 = [r1->_cardBg addSubview:r1->_toggleSwitch];
    r74 = [[DISegmentedPillControl alloc] initWithFrame:CGRectMake(11, (*UIFontWeightMedium), d2, d3)];
    r1->_segmentPill = r74;
    r75 = [r1->_segmentPill setHidden:1];
    r76 = [r1->_cardBg addSubview:r1->_segmentPill];
    r77 = [UIButton buttonWithType:1];
    r1->_menuChoiceBtn = r77;
    r78 = [r1->_menuChoiceBtn setHidden:1];
    r79 = [UIFont systemFontOfSize:1 weight:@selector(handleSwitchChanged:)];
    r80 = [r1->_menuChoiceBtn titleLabel];
    r81 = [(id)r80 setFont:r79];
    r82 = [r1->_menuChoiceBtn titleLabel];
    r83 = [(id)r82 setLineBreakMode:4];
    r84 = [r1->_menuChoiceBtn layer];
    r85 = [(id)r84 setCornerRadius:12];
    r86 = [r1->_menuChoiceBtn layer];
    r87 = [(id)r86 setCornerCurve:(*kCACornerCurveContinuous)];
    r88 = [r1->_menuChoiceBtn setContentEdgeInsets:(*kCACornerCurveContinuous)];
    r89 = [r1->_menuChoiceBtn setShowsMenuAsPrimaryAction:1];
    r90 = [r1->_cardBg addSubview:r1->_menuChoiceBtn];
    r91 = [UIView new];
    r1->_sepLine = r91;
    r92 = hook_or_fn_0x4bea60(r1->_sepLine, @selector(initWithStyle:reuseIdentifier:), r1->_menuChoiceBtn, @selector(handleSwitchChanged:));
    r93 = [r1->_sepLine setBackgroundColor:r92];
    r94 = [r1->_cardBg addSubview:r1->_sepLine];

label_0x4bc4e0: ;
    return r1;
}

// [0x4bc4ec..0x4bc6cc]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6, v7;
    r1 = [super setHighlighted:highlighted animated:animated];
    r2 = [self boundItem];
    r3 = [(id)r2 cellType];
    r4 = [self boundItem];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, 0x88bf4c, highlighted, animated);
    r6 = [self boundItem];
    r7 = [(id)r6 isEnable];
    if (!r7) goto label_0x4bc6c0;
    if (r3 == 6) goto label_0x4bc6c0;
    if (r5) goto label_0x4bc6c4;
    if (!(highlighted & 1)) goto label_0x4bc618;
    r8 = hook_or_fn_0x4b07bc(0xececef, 0x1f1f23, highlighted, animated);
    r9 = DY_SDK_CALL(CGAffineTransformMakeScale, r8, 0x1f1f23, highlighted, animated);
    if (animated) goto label_0x4bc634;

label_0x4bc5d4: ;
    r10 = [self cardBg];
    r11 = [(id)r10 setBackgroundColor:r8];
    r12 = [self cardBg];
    r13 = [(id)r12 setTransform:&local_0x0];
    goto label_0x4bc6bc;

label_0x4bc618: ;
    r14 = hook_or_fn_0x4be804();
    if (!animated) goto label_0x4bc5d4;

label_0x4bc634: ;
    r15 = [UIView animateWithDuration:6 delay:&local_0x30 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x4bea08];

label_0x4bc6bc: ;

label_0x4bc6c4: ;
    return;

label_0x4bc6c0: ;
    return;
}

// [0x4bc6cc..0x4bc778]
- (void)handleRowLongPress:(id)handleRowLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [handleRowLongPress state];
    if (r1 != 1) goto label_0x4bc770;
    r2 = [self boundItem];
    if (!r2) goto label_0x4bc770;
    r3 = [self boundItem];
    r4 = [(id)r3 isEnable];
    if (!r4) goto label_0x4bc770;
    r5 = [self boundItem];
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88bf48, handleRowLongPress);
    if (!r6) goto label_0x4bc764;
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r8 = [(id)r7 impactOccurred];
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
    r1 = [self setBoundItem:item];
    r2 = [self setCardPosition:position];
    if (!item) goto label_0x4bc7cc;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, item, 0x88bf48, position, position);
    goto label_0x4bc7d0;

label_0x4bc7cc: ;

label_0x4bc7d0: ;
    r4 = [self rowLongPressGR];
    r5 = [(id)r4 setEnabled:0];
    if (!item) goto label_0x4bc7f4;

label_0x4bc7f4: ;
    r6 = hook_or_fn_0x4be804();
    r7 = [self cardBg];
    r8 = [(id)r7 setBackgroundColor:r6];
    r9 = [self cardBg];
    r10 = [(id)r9 setTransform:(v29 - 0xa0)];
    r11 = DY_SDK_CALL(objc_getAssociatedObject, item, 0x88bf53, (v29 - 0xa0));
    if (!r11) goto label_0x4bc880;
    goto label_0x4bc8a0;

label_0x4bc880: ;
    r12 = [item svgIconImageName];
    r13 = [((r12 == 0) ? @"" : r12) hasPrefix:@"sf:"];
    if (!r13) goto label_0x4bc8c4;
    r14 = [((r12 == 0) ? @"" : r12) length];
    if (r14 >= 4) goto label_0x4bc8e4;

label_0x4bc8c4: ;
    if (g_data_0x8910b8 != -1) goto label_0x4bd4ec;

label_0x4bc8d4: ;
    r15 = [(id)g_data_0x8910b0 containsObject:((r12 == 0) ? @"" : r12)];
    if (!r15) goto label_0x4bc8f0;
    goto label_0x4bc9f4;

label_0x4bc8f0: ;
    r16 = [((r12 == 0) ? @"" : r12) containsString:@"heart"];
    if (!(r16 & 1)) goto label_0x4bc90c;
    goto label_0x4bc9f4;

label_0x4bc90c: ;
    r17 = [((r12 == 0) ? @"" : r12) containsString:@"comment"];
    if ((r17 & 1)) goto label_0x4bc9f4;
    r18 = [((r12 == 0) ? @"" : r12) containsString:@"bubble"];
    if ((r18 & 1)) goto label_0x4bc9f4;
    r19 = [((r12 == 0) ? @"" : r12) containsString:@"msg"];
    if (!(r19 & 1)) goto label_0x4bc948;
    goto label_0x4bc9f4;

label_0x4bc948: ;
    r20 = [((r12 == 0) ? @"" : r12) containsString:@"search"];
    if ((r20 & 1)) goto label_0x4bc9f4;
    r21 = [((r12 == 0) ? @"" : r12) containsString:@"bell"];
    if (!(r21 & 1)) goto label_0x4bc974;
    goto label_0x4bc9f4;

label_0x4bc974: ;
    r22 = [((r12 == 0) ? @"" : r12) containsString:@"star"];
    if (!(r22 & 1)) goto label_0x4bc990;
    goto label_0x4bc9f4;

label_0x4bc990: ;
    r23 = [((r12 == 0) ? @"" : r12) containsString:@"tag"];
    if ((r23 & 1)) goto label_0x4bc9f4;
    r24 = [((r12 == 0) ? @"" : r12) containsString:@"video"];
    if (!(r24 & 1)) goto label_0x4bc9bc;
    goto label_0x4bc9f4;

label_0x4bc9bc: ;
    r25 = [((r12 == 0) ? @"" : r12) containsString:@"fullscreen"];
    if ((r25 & 1)) goto label_0x4bc9f4;
    r26 = [((r12 == 0) ? @"" : r12) containsString:@"user"];
    if ((r26 & 1)) goto label_0x4bc9ec;
    r27 = [((r12 == 0) ? @"" : r12) containsString:@"person"];
    if (!(r27 & 1)) goto label_0x4bd504;

label_0x4bc9ec: ;
    r28 = hook_or_fn_0x41bf20(@"profile");
    r29 = [self iconView];
    r30 = [(id)r29 setImage:r28];
    r31 = [self cardBg];
    r32 = [(id)r31 viewWithTag:0x238d];
    r33 = hook_or_fn_0x4b07bc(0, 16777215, 0x238d);
    r34 = [(id)r32 setBackgroundColor:r33];
    r35 = [item titleColor];
    if (r35) goto label_0x4bcaac;
    r36 = hook_or_fn_0x4be820(r35, 16777215, r33);

label_0x4bcaac: ;
    r37 = [self iconView];
    r38 = [(id)r37 setTintColor:r36];
    if (r35) goto label_0x4bcacc;
    r39 = hook_or_fn_0x4be840(r35, r36);
    r40 = [self toggleSwitch];
    r41 = [(id)r40 setOnTintColor:r39];
    r42 = [item title];
    r43 = [self titleLbl];
    r44 = [(id)r43 setText:((r42 == 0) ? @"" : r42)];
    r45 = [item titleColor];
    if (r45) goto label_0x4bcb58;
    r46 = hook_or_fn_0x4b078c(r45, ((r42 == 0) ? @"" : r42));

label_0x4bcb58: ;
    r47 = [self titleLbl];
    r48 = [(id)r47 setTextColor:r46];
    if (r45) goto label_0x4bcb78;
    r49 = DY_SDK_CALL(objc_getAssociatedObject, item, 0x88bf46, r46);
    r50 = [(id)r49 length];
    r51 = [self infoBtn];
    r52 = [(id)r51 setHidden:(r50 == 0)];
    r53 = hook_or_fn_0x4b079c(r51, 0x88bf46, (r50 == 0));
    r54 = [self infoBtn];
    r55 = [(id)r54 setTintColor:r53];
    r56 = [item isEnable];
    r57 = [(id)r32 setAlpha:0.34];
    r58 = [self iconView];
    r59 = [(id)r58 setAlpha:0.34];
    r60 = [self titleLbl];
    r61 = [(id)r60 setAlpha:0.34];
    r62 = [self detailPill];
    r63 = [(id)r62 setAlpha:0.34];
    r64 = [self chevronView];
    r65 = [(id)r64 setAlpha:0.34];
    r66 = [item cellType];
    r67 = DY_SDK_CALL(objc_getAssociatedObject, item, 0x88bf4c, r53);
    r68 = DY_SDK_CALL(objc_getAssociatedObject, item, 0x88bf4d, r53);
    r69 = [self toggleSwitch];
    r70 = [(id)r69 setHidden:(r66 != 6)];
    r71 = [self segmentPill];
    r72 = [(id)r71 setHidden:((r66 != 6) ? (r67 == 0) : (0 + 1))];
    r73 = [self menuChoiceBtn];
    r74 = [(id)r73 setHidden:((r66 != 6) ? (r67 == 0) : (0 + 1))];
    if (r66 != 6) goto label_0x4bcdf4;
    r75 = [self toggleSwitch];
    r76 = [(id)r75 setEnabled:r56];
    r77 = [self toggleSwitch];
    r78 = [(id)r77 setAlpha:0.42];
    r79 = [self toggleSwitch];
    r80 = [(id)r79 isOn];
    r81 = [item isSwitchOn];
    if (r80 == r81) goto label_0x4bcdbc;
    r82 = [self toggleSwitch];
    r83 = [item isSwitchOn];
    r84 = [(id)r82 setOn:r83 animated:0];

label_0x4bcdbc: ;
    r85 = [self detailPill];
    r86 = [(id)r85 setHidden:1];
    r87 = [self chevronView];
    r88 = [(id)r87 setHidden:1];

label_0x4bcdec: ;
    goto label_0x4bd348;

label_0x4bcdf4: ;
    if (!r67) goto label_0x4bcf34;
    r89 = NSUserDefaults.standardUserDefaults;
    r90 = [(id)r67 key];
    r91 = [(id)r89 integerForKey:r90];
    if (((r91 >> 63) & 1)) goto label_0x4bce50;
    r92 = [(id)r67 options];
    r93 = [(id)r92 count];
    if (r91 < r93) goto label_0x4bce54;

label_0x4bce50: ;

label_0x4bce54: ;
    r94 = [self segmentPill];
    r95 = [(id)r67 options];
    r96 = [(id)r94 configureWithOptions:r95 selectedIndex:0 enabled:r56];
    *(v29 - 0xa0) = /* weak */ self;
    r97 = [self segmentPill];
    r98 = [(id)r97 setOnSelect:&local_0x78];
    r99 = [self detailPill];
    r100 = [(id)r99 setHidden:1];
    r101 = [self chevronView];
    r102 = [(id)r101 setHidden:1];
    goto label_0x4bd348;

label_0x4bcf34: ;
    if (!((r67 != 0) ? 0 : ((r66 == 6) ? 0 : (r68 != 0)))) goto label_0x4bcfd8;
    r103 = NSUserDefaults.standardUserDefaults;
    r104 = [(id)r68 key];
    r105 = [(id)r103 integerForKey:r104];
    if (((r105 >> 63) & 1)) goto label_0x4bcf8c;
    r106 = [(id)r68 options];
    r107 = [(id)r106 count];
    if (r105 < r107) goto label_0x4bcf90;

label_0x4bcf8c: ;

label_0x4bcf90: ;
    r108 = [(id)r68 options];
    r109 = [(id)r108 count];
    if (!r109) goto label_0x4bd104;
    r110 = [(id)r68 options];
    r111 = [(id)r110 objectAtIndexedSubscript:0];
    goto label_0x4bd10c;

label_0x4bcfd8: ;
    r112 = [item detail];
    r113 = [((r112 == 0) ? @"" : r112) length];
    r114 = [self detailPill];
    r115 = [(id)r114 setHidden:(r113 == 0)];
    r116 = [((r112 == 0) ? @"" : r112) length];
    if (!r116) goto label_0x4bd4b4;
    r117 = [self detailPill];
    r118 = [(id)r117 setText:((r112 == 0) ? @"" : r112)];
    r119 = [((r112 == 0) ? @"" : r112) isEqualToString:@"隐藏"];
    if ((r119 & 1)) goto label_0x4bd0b8;
    r120 = [((r112 == 0) ? @"" : r112) isEqualToString:@"移除"];
    if ((r120 & 1)) goto label_0x4bd0b8;
    r121 = [((r112 == 0) ? @"" : r112) containsString:@"已移除"];
    if ((r121 & 1)) goto label_0x4bd0b8;
    r122 = [((r112 == 0) ? @"" : r112) containsString:@"已屏蔽"];
    if ((r122 & 1)) goto label_0x4bd0b8;
    r123 = [((r112 == 0) ? @"" : r112) containsString:@"已开"];
    if ((r123 & 1)) goto label_0x4bd0b8;
    r124 = [((r112 == 0) ? @"" : r112) containsString:@"开启"];
    if ((r124 & 1)) goto label_0x4bd0b8;
    r125 = [((r112 == 0) ? @"" : r112) isEqualToString:@"实时调节"];
    if (!r125) goto label_0x4bd4d4;

label_0x4bd0b8: ;
    r126 = hook_or_fn_0x4be7e0();

label_0x4bd0cc: ;
    r127 = [self detailPill];
    r128 = [(id)r127 setBackgroundColor:r126];
    if (!(1 & 1)) goto label_0x4bd480;
    r129 = hook_or_fn_0x4be7f4(r126, r126);
    goto label_0x4bd490;

label_0x4bd104: ;
    r130 = [self menuChoiceBtn];
    r131 = [NSString stringWithFormat:@"%@ ⌄"];
    r132 = [(id)r130 setTitle:r131 forState:0];
    r133 = [self menuChoiceBtn];
    r134 = hook_or_fn_0x4b078c(r133, r131, 0);
    r135 = [(id)r133 setTitleColor:r134 forState:0];
    r136 = hook_or_fn_0x4b17cc(r133, r134, 0);
    r137 = [self menuChoiceBtn];
    r138 = [(id)r137 setBackgroundColor:r136];
    r139 = [self menuChoiceBtn];
    r140 = [(id)r139 setEnabled:((r112 == 0) ? @"" : r112)];
    r141 = [self menuChoiceBtn];
    r142 = [(id)r141 setAlpha:d0];
    r143 = [(id)r68 options];
    r144 = [(id)r143 count];
    r145 = [NSMutableArray arrayWithCapacity:r144];

label_0x4bd228: ;
    r146 = [(id)r68 options];
    r147 = [(id)r146 count];
    if (0 >= r147) goto label_0x4bd2cc;
    r148 = [(id)r68 options];
    r149 = [(id)r148 objectAtIndexedSubscript:0];
    r150 = [UIAction actionWithTitle:r149 image:0 identifier:0 handler:&local_0x48];
    r151 = [(id)r150 setState:(0 == 0)];
    r152 = [(id)r145 addObject:r150];
    goto label_0x4bd228;

label_0x4bd2cc: ;
    r153 = [UIMenu menuWithTitle:@"" children:r145];
    r154 = [self menuChoiceBtn];
    r155 = [(id)r154 setMenu:r153];
    r156 = [self detailPill];
    r157 = [(id)r156 setHidden:1];
    r158 = [self chevronView];
    r159 = [(id)r158 setHidden:1];

label_0x4bd348: ;
    r160 = [self cardBg];
    r161 = [(id)r160 layer];
    if (position == 3) goto label_0x4bd3f0;
    if (position == 1) goto label_0x4bd3bc;
    if (position) goto label_0x4bd430;
    r162 = [(id)r161 setCornerRadius:18];
    r163 = [self cardBg];
    r164 = [(id)r163 layer];
    goto label_0x4bd424;
    r165 = [(id)r164 setCornerRadius:18];
    r166 = [self cardBg];
    r167 = [(id)r166 layer];
    r168 = [(id)r167 setMaskedCorners:3];
    goto label_0x4bd438;
    r169 = [(id)r167 setCornerRadius:18];
    r170 = [self cardBg];
    r171 = [(id)r170 layer];

label_0x4bd424: ;
    r172 = [(id)v0 setMaskedCorners:v2];
    goto label_0x4bd43c;
    r173 = [(id)r171 setCornerRadius:0.0];

label_0x4bd438: ;
    r174 = [self sepLine];
    r175 = [(id)r174 setHidden:0];
    r176 = [self setNeedsLayout];
    return;

label_0x4bd480: ;
    r177 = hook_or_fn_0x4b079c();
    r178 = [self detailPill];
    r179 = [(id)r178 setTextColor:r177];

label_0x4bd4b4: ;
    r180 = [self chevronView];
    r181 = [(id)r180 setHidden:0];
    goto label_0x4bcdec;

label_0x4bd4d4: ;
    r182 = hook_or_fn_0x4b17cc();
    goto label_0x4bd0cc;

label_0x4bd4ec: ;
    r183 = DY_SDK_CALL(dispatch_once, 0x8910b8, __global_block_0x4be9cc);
    goto label_0x4bc8d4;

label_0x4bd504: ;
    r184 = [item containsString:@"airplane"];
    if ((r184 & 1)) goto label_0x4bc9f4;
    r185 = [item containsString:@"share"];
    if ((r185 & 1)) goto label_0x4bc9f4;
    r186 = [item containsString:@"clock"];
    if ((r186 & 1)) goto label_0x4bc9f4;
    r187 = [item containsString:@"location"];
    if ((r187 & 1)) goto label_0x4bc9f4;
    r188 = [item containsString:@"quaver"];
    if (!(r188 & 1)) goto label_0x4bd570;

label_0x4bd564: ;

label_0x4bd568: ;
    goto label_0x4bc9f4;

label_0x4bd570: ;
    r189 = [item containsString:@"camera"];
    if ((r189 & 1)) goto label_0x4bc9f4;
    r190 = [item containsString:@"image"];
    if (!(r190 & 1)) goto label_0x4bd5a4;
    goto label_0x4bd564;

label_0x4bd5a4: ;
    r191 = [item containsString:@"phone"];
    if ((r191 & 1)) goto label_0x4bc9f4;
    r192 = [item containsString:@"pen"];
    if ((r192 & 1)) goto label_0x4bc9f4;
    r193 = [item containsString:@"module"];
    if ((r193 & 1)) goto label_0x4bd5fc;
    r194 = [item containsString:@"square"];
    if ((r194 & 1)) goto label_0x4bd5fc;
    r195 = [item containsString:@"collection"];
    if (!(r195 & 1)) goto label_0x4bd608;

label_0x4bd5fc: ;
    goto label_0x4bd564;

label_0x4bd608: ;
    r196 = [item containsString:@"arrow"];
    if (!(r196 & 1)) goto label_0x4bd624;
    goto label_0x4bd564;

label_0x4bd624: ;
    r197 = [item containsString:@"eye"];
    if (!(r197 & 1)) goto label_0x4bd640;
    goto label_0x4bd564;

label_0x4bd640: ;
    r198 = [item containsString:@"hamburger"];
    if (!(r198 & 1)) goto label_0x4bd65c;
    goto label_0x4bd564;

label_0x4bd65c: ;
    r199 = [item containsString:@"magic"];
    if (!(r199 & 1)) goto label_0x4bd678;
    goto label_0x4bd564;

label_0x4bd678: ;
    r200 = [item containsString:@"text"];
    if ((r200 & 1)) goto label_0x4bc9f4;
    r201 = [item containsString:@"emoji"];
    if ((r201 & 1)) goto label_0x4bc9f4;
    r202 = [item containsString:@"plus"];
    if ((r202 & 1)) goto label_0x4bc9f4;
    r203 = [item containsString:@"rectangle"];
    if (!(r203 & 1)) goto label_0x4bd6cc;
    goto label_0x4bd564;

label_0x4bd6cc: ;
    r204 = [0 identifier];
    r205 = [((r204 == 0) ? r68 : r204) containsString:@"BottomBar"];
    if (!(r205 & 1)) goto label_0x4bd708;
    goto label_0x4bd72c;

label_0x4bd708: ;
    r206 = [((r204 == 0) ? r68 : r204) containsString:@"TopChannel"];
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
    r1 = [self boundItem];
    if (!r1) goto label_0x4bdac0;
    r2 = [(id)r1 isEnable];
    r3 = [self iconView];
    r4 = [(id)r3 setAlpha:0.34];
    r5 = [self titleLbl];
    r6 = [(id)r5 setAlpha:0.34];
    r7 = [self detailPill];
    r8 = [(id)r7 setAlpha:0.34];
    r9 = [self chevronView];
    r10 = [(id)r9 setAlpha:0.34];
    r11 = [(id)r1 cellType];
    r12 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf4c, refreshAppearanceInPlaceExcludingSwitch);
    if (r11 != 6) goto label_0x4bd8e8;
    r13 = [self toggleSwitch];
    r14 = [(id)r13 setEnabled:r2];
    r15 = [self toggleSwitch];
    r16 = [(id)r15 setAlpha:0.42];
    r17 = [self toggleSwitch];
    if (r17 == refreshAppearanceInPlaceExcludingSwitch) goto label_0x4bdab8;
    r18 = [self toggleSwitch];
    r19 = [(id)r18 isOn];
    r20 = [(id)r1 isSwitchOn];
    if (r19 == r20) goto label_0x4bdabc;
    r21 = [self toggleSwitch];
    r22 = [(id)r1 isSwitchOn];
    r23 = [(id)r21 setOn:r22 animated:0];
    goto label_0x4bdab8;

label_0x4bd8e8: ;
    if (!r12) goto label_0x4bd97c;
    r24 = NSUserDefaults.standardUserDefaults;
    r25 = [(id)r12 key];
    r26 = [(id)r24 integerForKey:r25];
    if (((r26 >> 63) & 1)) goto label_0x4bd940;
    r27 = [(id)r12 options];
    r28 = [(id)r27 count];
    if (r26 < r28) goto label_0x4bd944;

label_0x4bd940: ;

label_0x4bd944: ;
    r29 = [self segmentPill];
    r30 = [(id)r12 options];
    r31 = [(id)r29 configureWithOptions:r30 selectedIndex:0 enabled:r18];
    goto label_0x4bdab4;

label_0x4bd97c: ;
    r32 = [(id)r1 detail];
    r33 = [((r32 == 0) ? @"" : r32) length];
    r34 = [(id)r30 detailPill];
    r35 = [(id)r34 setHidden:(r33 == 0)];
    r36 = [((r32 == 0) ? @"" : r32) length];
    if (!r36) goto label_0x4bdab8;
    r37 = [(id)r30 detailPill];
    r38 = [(id)r37 setText:((r32 == 0) ? @"" : r32)];
    r39 = [((r32 == 0) ? @"" : r32) isEqualToString:@"隐藏"];
    if ((r39 & 1)) goto label_0x4bda3c;
    r40 = [((r32 == 0) ? @"" : r32) isEqualToString:@"移除"];
    if ((r40 & 1)) goto label_0x4bda3c;
    r41 = [((r32 == 0) ? @"" : r32) containsString:@"已移除"];
    if ((r41 & 1)) goto label_0x4bda3c;
    r42 = [((r32 == 0) ? @"" : r32) containsString:@"已屏蔽"];
    if ((r42 & 1)) goto label_0x4bda3c;
    r43 = [((r32 == 0) ? @"" : r32) containsString:@"开启"];
    if ((r43 & 1)) goto label_0x4bda3c;
    r44 = [((r32 == 0) ? @"" : r32) isEqualToString:@"实时调节"];
    if (!r44) goto label_0x4bdad0;

label_0x4bda3c: ;
    r45 = hook_or_fn_0x4be7e0();

label_0x4bda50: ;
    r46 = [(id)r30 detailPill];
    r47 = [(id)r46 setBackgroundColor:r45];
    if (!(1 & 1)) goto label_0x4bda84;
    r48 = hook_or_fn_0x4be7f4(r45, r45);
    goto label_0x4bda94;

label_0x4bda84: ;
    r49 = hook_or_fn_0x4b079c();
    r50 = [(id)r30 detailPill];
    r51 = [(id)r50 setTextColor:r49];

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
    r1 = [self boundItem];
    if (!r1) goto label_0x4bdd24;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf46);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x4bdd20;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf45);
    r5 = hook_or_fn_0x4b3434(r4, 0x88bf45);
    if (*0x891058) goto label_0x4bdcbc;
    r6 = UIApplication.sharedApplication;
    r7 = [(id)r6 connectedScenes];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x4bdcb0;

label_0x4bdbbc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4bdbd0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x4bdbd0: ;
    r10 = [UIWindowScene class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x4bdc88;
    r12 = [v8[0] windows];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r13) goto label_0x4bdc60;

label_0x4bdc10: ;
    if ((*v8) == (*v8)) goto label_0x4bdc20;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x4bdc20: ;
    r15 = [v8[0] isHidden];
    if ((r15 & 1)) goto label_0x4bdc48;
    r16 = [v8[0] rootViewController];
    if (r16) goto label_0x4bdc6c;
    if ((0 + 1) < r13) goto label_0x4bdc14;
    r17 = [(id)r12 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r17) goto label_0x4bdc10;
    goto label_0x4bdc88;

label_0x4bdc6c: ;
    r18 = [(id)r8 rootViewController];
    if (r18) goto label_0x4bdca4;
    if ((0 + 1) < r8) goto label_0x4bdbc4;
    r19 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x4bdbbc;

label_0x4bdca4: ;
    goto label_0x4bdcb4;

label_0x4bdcb0: ;

label_0x4bdcbc: ;
    r20 = [0 presentedViewController];
    if (!r20) goto label_0x4bdcec;
    r21 = [0 presentedViewController];
    goto label_0x4bdcb4;

label_0x4bdcec: ;
    if (!0) goto label_0x4bdd18;
    r22 = [DAITheme presentInsDialogFromViewController:0 symbolName:@"info.circle" title:(0 + 1) message:(0 + 1) primaryButtonTitle:@"我知道了" secondaryButtonTitle:0 onPrimary:@selector(iconOnlyMode) onSecondary:v9];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4bdd3c;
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
    r1 = [self boundItem];
    if (!r1) goto label_0x4bde68;
    r2 = [(id)r1 isEnable];
    if (!(r2 & 1)) goto label_0x4bde68;
    r3 = [handleSwitchChanged isOn];
    if (!r3) goto label_0x4bdd8c;
    r4 = hook_or_fn_0x3812a4(r3, handleSwitchChanged);
    if (!(r4 & 1)) goto label_0x4bde8c;
    r5 = [handleSwitchChanged isOn];
    if (!r5) goto label_0x4bdde8;
    r6 = hook_or_fn_0x3812a4(r5, handleSwitchChanged);
    if (!r6) goto label_0x4bdde8;
    r7 = hook_or_fn_0x3812a4(r6, handleSwitchChanged);
    if ((r7 & 1)) goto label_0x4bdde8;
    r8 = [(id)r1 identifier];
    r9 = [(id)r8 isEqualToString:@"DYInsStyleEnabled"];
    if ((r9 & 1)) goto label_0x4bdde8;
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [(id)r10 setBool:1 forKey:@"DYInsStyleEnabled"];

label_0x4bdde8: ;
    *0x891070 = /* weak */ handleSwitchChanged;
    r12 = [(id)r1 switchChangedBlock];
    if (!r12) goto label_0x4bde30;
    r13 = [handleSwitchChanged isOn];
    r14 = [(id)r1 setIsSwitchOn:v2];
    r15 = [(id)r1 switchChangedBlock];
    (r15[0x10])(r15, handleSwitchChanged);
    return;
    *&local_0x28 = /* weak */ handleSwitchChanged;
    r16 = DY_SDK_CALL(dispatch_time, 0, 0x1ad27480);
    r17 = DY_SDK_CALL(dispatch_after, r16, dispatch_main_q, &local_0x0);
    goto label_0x4bde7c;

label_0x4bde68: ;
    r18 = [(id)r1 isSwitchOn];
    r19 = [handleSwitchChanged setOn:r18 animated:1];
    return;
    r20 = [handleSwitchChanged setOn:0 animated:1];
    r21 = hook_or_fn_0x47c788(*0x891058, 0, 1);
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
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = [self contentView];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = [self cardBg];
    r9 = [(id)r8 setFrame:CGRectMake(16, 0.0, d2, d3)];
    r10 = [self cardBg];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, @selector(layoutSubviews));
    r13 = [self cardBg];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, @selector(layoutSubviews));
    r16 = [self cardBg];
    r17 = [(id)r16 viewWithTag:0x238d];
    r18 = [(id)r17 setFrame:CGRectMake(14, 0.0, 30, 30)];
    r19 = [(id)r17 layer];
    r20 = [(id)r19 setCornerRadius:9];
    r21 = [self iconView];
    r22 = [(id)r21 setFrame:CGRectMake(6, 6, 18, 18)];
    r23 = [(id)r17 frame];
    r24 = DY_SDK_CALL(CGRectGetMaxX, r23, @selector(layoutSubviews), 0x238d);
    r25 = [self toggleSwitch];
    r26 = [(id)r25 isHidden];
    if (!(r26 & 1)) goto label_0x4be158;
    r27 = [self segmentPill];
    r28 = [(id)r27 isHidden];
    if (!(r28 & 1)) goto label_0x4be1e4;
    r29 = [self menuChoiceBtn];
    r30 = [(id)r29 isHidden];
    if (!(r30 & 1)) goto label_0x4be23c;
    r31 = [self chevronView];
    r32 = [(id)r31 setFrame:CGRectMake((d9 + -14), 12, 10, 14)];
    r33 = [self chevronView];
    r34 = [(id)r33 frame];
    r35 = DY_SDK_CALL(CGRectGetMinX, r34, @selector(layoutSubviews), 0x238d);
    r36 = [self detailPill];
    r37 = [(id)r36 isHidden];
    if ((r37 & 1)) goto label_0x4be2c8;
    r38 = [self detailPill];
    r39 = [(id)r38 sizeThatFits:0x238d];
    r40 = [self detailPill];
    r41 = [(id)r40 setFrame:CGRectMake((d9 + -22), 16, 10, 22)];
    r42 = [self detailPill];
    r43 = [(id)r42 frame];
    r44 = DY_SDK_CALL(CGRectGetMinX, r43, @selector(layoutSubviews), 0x238d);
    goto label_0x4be2c4;

label_0x4be158: ;
    r45 = [(id)v0 toggleSwitch];
    r46 = [(id)r45 sizeThatFits:v2];
    r47 = [self toggleSwitch];
    r48 = [(id)r47 frame];
    r49 = DY_SDK_CALL(CGRectEqualToRect, r48);
    if ((r49 & 1)) goto label_0x4be1d0;
    r50 = [self toggleSwitch];
    r51 = [(id)r50 setFrame:CGRectMake((d9 - d12), d1, d2, d3)];
    r52 = DY_SDK_CALL(CGRectGetMinX, r50);
    goto label_0x4be2c8;

label_0x4be1e4: ;
    r53 = [(id)v0 segmentPill];
    r54 = [(id)r53 preferredWidth];
    r55 = [self segmentPill];
    r56 = [(id)r55 setFrame:CGRectMake(d0, d1, d2, 30)];
    r57 = [self segmentPill];
    goto label_0x4be2b8;

label_0x4be23c: ;
    r58 = [self menuChoiceBtn];
    r59 = [(id)r58 sizeThatFits:v2];
    r60 = [self menuChoiceBtn];
    r61 = [(id)r60 setFrame:CGRectMake((d9 + -28), 0.5, d2, 28)];
    r62 = [self menuChoiceBtn];
    r63 = [(id)r62 frame];
    r64 = DY_SDK_CALL(CGRectGetMinX, r63);

label_0x4be2c8: ;
    r65 = [self infoBtn];
    r66 = [(id)r65 isHidden];
    if (!(r66 & 1)) goto label_0x4be34c;
    r67 = [self titleLbl];
    r68 = [(id)r67 sizeThatFits:v2];
    r69 = [self titleLbl];
    r70 = [(id)r69 setFrame:CGRectMake((d9 - (d9 + -12)), 0.5, d2, d3)];
    goto label_0x4be414;

label_0x4be34c: ;
    r71 = [self titleLbl];
    r72 = [(id)r71 sizeThatFits:v2];
    r73 = [self titleLbl];
    r74 = [(id)r73 setFrame:CGRectMake((d9 - (d9 + -12)), 20, d2, d3)];
    r75 = [self titleLbl];
    r76 = [(id)r75 frame];
    r77 = DY_SDK_CALL(CGRectGetMaxX, r76);
    r78 = [self infoBtn];
    r79 = [(id)r78 setFrame:CGRectMake((d9 + -34), 2, 34, d3)];
    r80 = [self sepLine];
    r81 = [(id)r80 isHidden];
    if ((r81 & 1)) goto label_0x4be484;
    r82 = UIScreen.mainScreen;
    r83 = [(id)r82 scale];
    r84 = [self sepLine];
    r85 = [(id)r84 setFrame:CGRectMake((d8 - d10), -14, 34, d3)];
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

// [0x4be748..0x4be798]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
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
    r1 = [preferredHeightForItem title];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4bec1c;
    r3 = [preferredHeightForItem cellType];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, preferredHeightForItem, 0x88bf4c, preferredHeightForItem, tableWidth);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, preferredHeightForItem, 0x88bf4d, preferredHeightForItem, tableWidth);
    if (r3 == 6) goto label_0x4bec24;
    if (!r4) goto label_0x4bec34;
    r6 = [UIFont systemFontOfSize:preferredHeightForItem weight:tableWidth];
    r7 = [(id)r4 options];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r8) goto label_0x4becd0;

label_0x4beb9c: ;
    if ((*v8) == (*UIFontWeightSemibold)) goto label_0x4bebac;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x90 count:1];
    r11 = [(*v8)[0] sizeWithAttributes:r10];
    if ((0 + 1) < r8) goto label_0x4beba0;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r12) goto label_0x4beb9c;
    goto label_0x4becd4;
    goto label_0x4bef24;

label_0x4bec24: ;
    goto label_0x4bee48;

label_0x4bec34: ;
    if (!w8) goto label_0x4becfc;
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = [(*NSFontAttributeName) key];
    r15 = [(id)r13 integerForKey:r14];
    if (((r15 >> 63) & 1)) goto label_0x4bec8c;
    r16 = [(*NSFontAttributeName) options];
    r17 = [(id)r16 count];
    if (r15 < r17) goto label_0x4bec90;

label_0x4bec8c: ;

label_0x4bec90: ;
    r18 = [(*NSFontAttributeName) options];
    r19 = [(id)r18 count];
    if (!r19) goto label_0x4bed9c;
    r20 = [(*NSFontAttributeName) options];
    r21 = [(id)r20 objectAtIndexedSubscript:0];
    goto label_0x4beda4;

label_0x4becd0: ;

label_0x4becf0: ;
    goto label_0x4bee44;

label_0x4becfc: ;
    r22 = [preferredHeightForItem detail];
    r23 = [((r22 == 0) ? @"" : r22) length];
    if (!r23) goto label_0x4bee44;
    r24 = [UIFont systemFontOfSize:v2 weight:v3];
    r25 = [NSDictionary dictionaryWithObjects:&local_0x78 forKeys:&local_0x70 count:1];
    r26 = [((r22 == 0) ? @"" : r22) sizeWithAttributes:r25];
    goto label_0x4becf0;

label_0x4bed9c: ;
    r27 = [NSString stringWithFormat:@"%@ ⌄"];
    r28 = [UIFont systemFontOfSize:@"%@ ⌄" weight:v3];
    r29 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x80 count:1];
    r30 = [(id)r27 sizeWithAttributes:r29];

label_0x4bee48: ;
    r31 = DY_SDK_CALL(objc_getAssociatedObject, preferredHeightForItem, 0x88bf46);
    r32 = [(id)r31 length];
    r33 = [preferredHeightForItem title];
    r34 = [UIFont systemFontOfSize:v2 weight:v3];
    r35 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x60 count:1];
    r36 = [(id)r33 boundingRectWithSize:3 options:r35 attributes:0 context:v5];
    if ((*stack_chk_guard) != 0x404a000000000000) goto label_0x4bef50;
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
