// ============================================================================
//  DIDYskinFriendSelectVC.mm
//  Subsystem : TKKS / Core
//  Hierarchy : DIDYskinFriendSelectVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8816a0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 11 properties, 24 methods, 21 helper/hook funcs
//  Pref Keys : DYInsDYskinMsgBoardCardStyle, DYInsDYskinProfileBgMode
//  Class Refs: DAITheme, NSArray, NSCharacterSet, NSMutableArray, NSMutableSet, NSString, NSUserDefaults, TKKSGlassCardView (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x113fd8..0x114004] // GlobalBlock struct @ 0x73dee8
DYVal __global_block_invoke_0x113fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"#0A84FF");
    r2 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x114004..0x1140a4] // Keys: DYInsDYskinMsgBoardCardStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x114004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0[0x20], @selector(setBoardCardStyle:), arg0[0x30]);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), arg0[0x30], @"DYInsDYskinMsgBoardCardStyle");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(synchronize));
    r6 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r7 = DYMsg(r6, @selector(reloadData));
    r8 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r9 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r8);
    return *(arg0 + 0x28);
}

// [0x1140a4..0x114144] // Keys: DYInsDYskinProfileBgMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x1140a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0[0x20], @selector(setProfileBackgroundMode:), arg0[0x30]);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), arg0[0x30], @"DYInsDYskinProfileBgMode");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(synchronize));
    r6 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r7 = DYMsg(r6, @selector(reloadData));
    r8 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r9 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r8);
    return *(arg0 + 0x28);
}

// [0x114144..0x1141a0]
DYVal hook_or_fn_0x114144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(setChatTimelineNicknameColorHex:), arg2);
    r2 = DYMsg(*(arg0 + 0x30), @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    r4 = DYMsg(*(arg0 + 0x30), @selector(selectedIndex));
    r5 = DYMsg(*(arg0 + 0x30), @selector(rebuildPreviewForIndex:), r4);
    return *(arg0 + 0x30);
}

// [0x1141a0..0x114294] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x1141a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x38;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"自定义时间轴昵称颜色", @"输入 6 位十六进制颜色，例如 #FF7EB6（留空恢复默认）", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x38);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(*(arg0 + 0x30), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
    goto label_0x11428c;
    r8 = __Unwind_Resume(r1, (arg0 + 0x30), r1, 1);

label_0x11428c: ;
    return (DYVal)DYVal();
}

// [0x114294..0x1142c8]
DYVal hook_or_fn_0x114294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"#4DA3FF");
    r2 = DYMsg(arg1, @selector(setText:), arg0[0x20]);
    r3 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x1142c8..0x1143d8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1142c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r6) goto label_0x11438c;
    r7 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(hasPrefix:), @"#");
    if ((r7 & 1)) goto label_0x11438c;
    r8 = DYMsg(@"#", @selector(stringByAppendingString:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r9 = DYMsg(arg0[0x28], @selector(setChatTimelineNicknameColorHex:), r8);
    r10 = DYMsg(*(arg0 + 0x30), @selector(tableView));
    r11 = DYMsg(r10, @selector(reloadData));
    r12 = DYMsg(*(arg0 + 0x30), @selector(selectedIndex));
    r13 = DYMsg(*(arg0 + 0x30), @selector(rebuildPreviewForIndex:), r12);
    return r8;

label_0x11438c: ;
    return (DYVal)DYVal();
}

// [0x1143d8..0x114414]
DYVal hook_or_fn_0x1143d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(applyMistRulerValue:forTag:), arg1, arg0[0x28]);
    r2 = DYMsg(*(arg0 + 0x20), @selector(syncStageMistOverlays));
    return *(arg0 + 0x20);
}

// [0x114414..0x114470]
DYVal hook_or_fn_0x114414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(applyMistRulerValue:forTag:), arg1, arg0[0x28]);
    r2 = DYMsg(*(arg0 + 0x20), @selector(syncStageMistOverlays));
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    return *(arg0 + 0x20);
}

// [0x114470..0x114504] // Refs: NSUserDefaults
DYVal hook_or_fn_0x114470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), (((arg2 > 2) ? DYVal(0 ) : DYVal(arg2)) != 0), arg0);
    r3 = DYMsg(r1, @selector(setBool:forKey:), (((arg2 > 2) ? DYVal(0 ) : DYVal(arg2)) == 2), arg1);
    r4 = DYMsg(arg0, @selector(stringByAppendingString:), @".DISeg");
    r5 = DYMsg(r1, @selector(setInteger:forKey:), ((arg2 > 2) ? DYVal(0 ) : DYVal(arg2)), r4);
    r6 = DYMsg(r1, @selector(synchronize));
    return r1;
}

// [0x114504..0x114608] // Refs: TKKSGlassCardView, UIImageView
DYVal hook_or_fn_0x114504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), arg2, v30);
    r2 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r3 = DYMsg(r1, @selector(setFrame:), CGRectMake((d8 * 0.5), 0.16, d2, d3));
    r4 = DYMsg(r1, @selector(bounds));
    r5 = DYCallSDK(CGRectInset, r4, arg1, 1, v30);
    r6 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d8 * 0.5), 0.16, d2, d3));
    r7 = DYMsg(arg0, @selector(imageWithRenderingMode:), ((arg2 != 0) ? 1 : (1 + 1)));
    r8 = DYMsg(r6, @selector(setImage:), r7);
    r9 = DYMsg(r6, @selector(setTintColor:), arg1);
    r10 = DYMsg(r6, @selector(setContentMode:), 1);
    r11 = DYMsg(r6, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), (d8 * 0.5));
    r13 = DYMsg(r6, @selector(setClipsToBounds:), arg2);
    r14 = DYMsg(r1, @selector(contentView));
    r15 = DYMsg(r14, @selector(addSubview:), r6);
    return r1;
}

// [0x114608..0x114704] // Refs: NSString
DYVal hook_or_fn_0x114608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    if (!arg0) goto label_0x1146d0;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1146d8;

label_0x114648: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x114658;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x11469c;
    r5 = DYMsg(arg0, r3, v2);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x114698;
    r8 = DYMsg(r5, @selector(length));
    if (r8) goto label_0x1146dc;
    if ((0 + 1) < r1) goto label_0x11464c;
    goto label_0x1146bc;
    if (r6 != 1) goto label_0x114700;
    r9 = DYCallSDK(objc_begin_catch, r5, r6);
    r10 = DYCallSDK(objc_end_catch, r9, r6);
    goto label_0x11469c;
    r11 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x114648;
    goto label_0x1146dc;
    goto label_0x1146e0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1146fc;
    return @"";

label_0x1146fc: ;

label_0x114700: ;
    r12 = __Unwind_Resume();

label_0x11464c: ;
label_0x114658: ;
label_0x114698: ;
label_0x11469c: ;
label_0x1146bc: ;
label_0x1146d0: ;
label_0x1146d8: ;
label_0x1146dc: ;
label_0x1146e0: ;
    return (DYVal)DYVal();
}

// [0x114704..0x1149a8] // Refs: UIFont, UIImageView
DYVal hook_or_fn_0x114704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v22, v24, v25, v3, v30, v6, v8;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(telegramGroupHeaderEnabled));
    if (!r1) goto label_0x114774;
    r2 = DYMsg(arg0[0x20], @selector(telegramAvatarSize));
    r3 = DYMsg(arg0[0x20], @selector(telegramGroupSpacing));
    r4 = DYMsg(arg0[0x20], @selector(telegramAvatarAlign));
    if (!r4) goto label_0x114758;
    r5 = DYMsg(arg0[0x20], @selector(telegramAvatarAlign));
    if (r5 != 1) goto label_0x114788;

label_0x114758: ;
    if (arg0[0x78] != 1) goto label_0x1147a8;
    goto label_0x11479c;

label_0x114774: ;
    return v30;

label_0x114788: ;
    if (arg0[0x78] != 1) goto label_0x1147a4;

label_0x11479c: ;
    goto label_0x1147a8;

label_0x1147a4: ;
    r6 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), arg0[((arg0[0x78] != 0) ? DYVal(40 ) : DYVal(48))]);
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(arg0[0x60][0x8][0x18], (d11 - d8), d2, d3));
    r8 = DYMsg(arg0[0x20], @selector(telegramAvatarShapeMode));
    if (r8 != 1) goto label_0x1147fc;
    goto label_0x11481c;

label_0x1147fc: ;
    r9 = DYMsg(arg0[0x20], @selector(telegramAvatarShape));

label_0x11481c: ;
    r10 = DYMsg(r6, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), d0);
    r12 = DYMsg(r6, @selector(setClipsToBounds:), 1);
    r13 = DYMsg(arg0[0x38], @selector(addSubview:), r6);
    r14 = DYMsg(arg0[0x20], @selector(telegramDateFormat));
    r15 = DYMsg(arg0[0x20], @selector(telegramHeaderFontSize));
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r6, v3);
    r17 = DYMsg(arg0[0x48], @selector(objectAtIndexedSubscript:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    r18 = DYMsg(arg0[0x20], @selector(telegramHeaderFontSize));
    r19 = DYMsg(arg0[0x20], @selector(telegramHeaderFontSize));
    r20 = DYMsg(v25, @selector(previewLabel:font:color:frame:align:), r17, r16, arg0[0x50], v22, v6);
    r21 = DYMsg(v24, @selector(addSubview:), r20);
    r22 = DYMsg(arg0[0x58], @selector(objectForKeyedSubscript:), @"date2");
    r23 = DYMsg(arg0[0x20], @selector(telegramHeaderFontSize));
    r24 = DYMsg(v24, @selector(previewLabel:font:color:frame:align:), r22, r16, arg0[0x50], v22, v6);
    r25 = DYMsg(r17, @selector(addSubview:), r24);
    *(arg0[0x60][0x8] + 0x18) = ((d11 + 6) + arg0[0x60][0x8][0x18]);
    return r6;

label_0x1147a8: ;
    return (DYVal)DYVal();
}

// [0x1149a8..0x1149e8]
DYVal hook_or_fn_0x1149a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x60), arg1[0x60], 8, arg3);
}

// [0x1149e8..0x114a28]
DYVal hook_or_fn_0x1149e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x60], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x114a28..0x114a6c]
DYVal hook_or_fn_0x114a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(showPreviewLongPressMenuForItem:anchorView:point:), arg1, arg2, v4);
    return *(arg0 + 0x20);
}

// [0x114a6c..0x114b30]
DYVal hook_or_fn_0x114a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x114b28;
    if (!*(arg0 + 0x28)) goto label_0x114b1c;
    if (!*(arg0 + 0x30)) goto label_0x114b28;
    r1 = DYMsg(*(arg0 + 0x30), @selector(preferredHeight));
    r2 = DYMsg(*(arg0 + 0x30), @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r3 = DYMsg(*(arg0 + 0x28), @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r4 = DYMsg(*(arg0 + 0x20), @selector(setActiveNaturalSize:), arg2);
    r5 = DYMsg(*(arg0 + 0x20), @selector(layoutActivePreviewInStage));

label_0x114b1c: ;
    return *(arg0 + 0x20);

label_0x114b28: ;
    return v0;
}

// [0x114b30..0x114b74]
DYVal hook_or_fn_0x114b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(showPreviewLongPressMenuForItem:anchorView:point:), arg1, arg2, v4);
    return *(arg0 + 0x20);
}

// [0x114b74..0x114c34]
DYVal hook_or_fn_0x114b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x114c2c;
    if (!*(arg0 + 0x28)) goto label_0x114c20;
    if (!*(arg0 + 0x30)) goto label_0x114c2c;
    r1 = DYMsg(*(arg0 + 0x30), @selector(preferredHeight));
    r2 = DYMsg(*(arg0 + 0x30), @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r3 = DYMsg(*(arg0 + 0x28), @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r4 = DYMsg(*(arg0 + 0x20), @selector(setActiveNaturalSize:), arg2);
    r5 = DYMsg(*(arg0 + 0x20), @selector(layoutActivePreviewInStage));

label_0x114c20: ;
    return *(arg0 + 0x20);

label_0x114c2c: ;
    return v0;
}

// [0x114c34..0x114c78]
DYVal hook_or_fn_0x114c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(showPreviewLongPressMenuForItem:anchorView:point:), arg1, arg2, v4);
    return *(arg0 + 0x20);
}

// [0x114c78..0x114cd4]
DYVal hook_or_fn_0x114c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(window));
    if (!r1) goto label_0x114ccc;
    r2 = DYMsg(arg0[0x20], @selector(superview));
    if (!r2) goto label_0x114ccc;
    return DYMsg(arg0[0x20], @selector(setCardVisibleOnScreen:), 1);

label_0x114ccc: ;
    return v0;
}

#pragma mark - @implementation DIDYskinFriendSelectVC

@implementation DIDYskinFriendSelectVC

// [0x114cd4..0x11529c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x20, local_0x70;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinFriendSelectVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(pageTitle));
    r6 = DYMsg(self, @selector(setTitle:), ((r5 == 0) ? DYVal(@"选择好友" ) : DYVal(r5)));
    r7 = DYMsg(objc_getClass("TKKSMessageStore"), @selector(latestKnownChatItems));
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (!r11) goto label_0x114ea4;

label_0x114dd4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x114de4;
    r12 = DYCallSDK(objc_enumerationMutation, r7);

label_0x114de4: ;
    r13 = DYMsg(v8[0], @selector(identifier));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x114e7c;
    r15 = DYMsg(v8[0], @selector(identifier));
    r16 = DYMsg(r10, @selector(containsObject:), r15);
    if ((r16 & 1)) goto label_0x114e8c;
    r17 = DYMsg(v8[0], @selector(category));
    if (r17 == 2) goto label_0x114e8c;
    r18 = DYMsg(self, @selector(mutualPriorityMode));
    if (!r18) goto label_0x114e4c;
    r19 = DYMsg(v8[0], @selector(category));
    if (r19) goto label_0x114e8c;

label_0x114e4c: ;
    r20 = DYMsg(v8[0], @selector(identifier));
    r21 = DYMsg(r10, @selector(addObject:), r20);
    r22 = DYMsg(v8[0], @selector(isMutualFriend));
    if (!r22) goto label_0x114e84;
    goto label_0x114e88;
    goto label_0x114e8c;

label_0x114e84: ;
    r23 = DYMsg(r9, @selector(addObject:), v8[0]);
    if ((0 + 1) < r11) goto label_0x114dd8;
    r24 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (r24) goto label_0x114dd4;
    r25 = DYMsg(r8, @selector(copy));
    r26 = DYMsg(self, @selector(setMutualFriends:), r25);
    r27 = DYMsg(r9, @selector(copy));
    r28 = DYMsg(self, @selector(setOtherFriends:), r27);
    r29 = DYMsg(self, @selector(view));
    r30 = DYMsg(r29, @selector(bounds));
    r31 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r32 = DYMsg(r31, @selector(setAutoresizingMask:), 2);
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r34 = DYMsg(r31, @selector(setBackgroundColor:), r33);
    r35 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(12, 9, d2, d3));
    r37 = DYMsg(r35, @selector(setTitle:forState:), @"取消", 0);
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r39 = DYMsg(r35, @selector(setTitleColor:forState:), r38, 0);
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r38, 0);
    r41 = DYMsg(r35, @selector(titleLabel));
    r42 = DYMsg(r41, @selector(setFont:), r40);
    r43 = DYMsg(r35, @selector(addTarget:action:forControlEvents:), self, @selector(handleCancel), 64);
    r44 = DYMsg(r31, @selector(addSubview:), r35);
    r45 = DYMsg(self, @selector(view));
    r46 = DYMsg(r45, @selector(bounds));
    r47 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(76, 9, (d2 + -152), d3));
    r48 = DYMsg(r47, @selector(setAutoresizingMask:), 2);
    r49 = DYMsg(self, @selector(pageTitle));
    r50 = DYMsg(r47, @selector(setText:), ((r49 == 0) ? DYVal(@"选择好友" ) : DYVal(r49)));
    r51 = DYMsg(r47, @selector(setTextAlignment:), 1);
    r52 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleCancel));
    r53 = DYMsg(r47, @selector(setFont:), r52);
    r54 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r55 = DYMsg(r47, @selector(setTextColor:), r54);
    r56 = DYMsg(r31, @selector(addSubview:), r47);
    r57 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r58 = DYMsg(self, @selector(view));
    r59 = DYMsg(r58, @selector(bounds));
    r60 = DYMsg(r57, @selector(setFrame:), CGRectMake(((d2 + -152) + -72), 9, (d2 + -152), d3));
    r61 = DYMsg(r57, @selector(setAutoresizingMask:), 1);
    r62 = DYMsg(r57, @selector(setTitle:forState:), @"完成", 0);
    r63 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r64 = DYMsg(r57, @selector(setTitleColor:forState:), r63, 0);
    r65 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r63, 0);
    r66 = DYMsg(r57, @selector(titleLabel));
    r67 = DYMsg(r66, @selector(setFont:), r65);
    r68 = DYMsg(r57, @selector(addTarget:action:forControlEvents:), self, @selector(handleSave), 64);
    r69 = DYMsg(r31, @selector(addSubview:), r57);
    r70 = DYMsg(self, @selector(view));
    r71 = DYMsg(r70, @selector(addSubview:), r31);
    r72 = DYMsg(self, @selector(view));
    r73 = DYMsg(r72, @selector(bounds));
    r74 = DYMsg(self, @selector(view));
    r75 = DYMsg(r74, @selector(bounds));
    r76 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @selector(handleSave));
    r77 = DYMsg(self, @selector(setTableView:), r76);
    r78 = DYMsg(self, @selector(tableView));
    r79 = DYMsg(r78, @selector(setAutoresizingMask:), 18);
    r80 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r81 = DYMsg(self, @selector(tableView));
    r82 = DYMsg(r81, @selector(setBackgroundColor:), r80);
    r83 = DYMsg(self, @selector(tableView));
    r84 = DYMsg(r83, @selector(setDataSource:), self);
    r85 = DYMsg(self, @selector(tableView));
    r86 = DYMsg(r85, @selector(setDelegate:), self);
    r87 = DYMsg(self, @selector(view));
    r88 = DYMsg(self, @selector(tableView));
    r89 = DYMsg(r87, @selector(addSubview:), r88);
    if (stack_chk_guard != 0xc04b000000000000) goto label_0x115298;
    return;

label_0x115298: ;

label_0x114dd8: ;
label_0x114e7c: ;
label_0x114e88: ;
label_0x114e8c: ;
label_0x114ea4: ;
    return;
}

// [0x11529c..0x115334]
- (void)handleCancel {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x115328;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x115328;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    return;
    DYMsg(r5, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x115328: ;
    return;
}

// [0x115334..0x1153bc]
- (void)handleSave {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onSave));
    if (!r1) goto label_0x1153a8;
    r2 = DYMsg(self, @selector(onSave));
    r3 = DYMsg(self, @selector(selectedIDs));
    r4 = DYMsg(r3, @selector(allObjects));
    (r2[0x10])(r2, ((r4 == 0) ? DYVal(NSArray0__struct ) : DYVal(r4)));
    return;

label_0x1153a8: ;
    DYMsg(self, @selector(handleCancel));
    return;
}

// [0x1153bc..0x115490]
- (void)handleSelectAllMutual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(mutualFriends));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x115460;

label_0x1153f0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x115400;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x11544c;
    r6 = DYMsg(self, @selector(selectedIDs));
    r7 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r8 = DYMsg(r6, @selector(addObject:), r7);
    if ((0 + 1) < r2) goto label_0x1153f4;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x1153f0;
    r10 = DYMsg(self, @selector(tableView));
    r11 = DYMsg(r10, @selector(reloadData));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x11548c;
    return;

label_0x11548c: ;

label_0x1153f4: ;
label_0x115400: ;
label_0x11544c: ;
label_0x115460: ;
    return;
}

// [0x115490..0x1154f4]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(mutualFriends));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1154c4;
    goto label_0x1154ec;

label_0x1154c4: ;
    r3 = DYMsg(self, @selector(otherFriends));
    r4 = DYMsg(r3, @selector(count));

label_0x1154ec: ;
    return v0;
}

// [0x1154f4..0x1155c0]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(mutualFriends));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x115528;
    goto label_0x115548;

label_0x115528: ;
    r3 = DYMsg(self, @selector(otherFriends));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1155ac;

label_0x115548: ;
    if (!titleForHeaderInSection) goto label_0x11556c;
    r5 = DYMsg(self, @selector(mutualPriorityMode));
    goto label_0x1155b4;

label_0x11556c: ;
    r6 = DYMsg(((r5 != 0) ? DYVal(@"其他消息列表好友" ) : DYVal(@"其他好友与群聊")), @selector(mutualFriends));
    r7 = DYMsg(r6, @selector(count));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音互关好友（自动识别 %lu 人）");
    goto label_0x1155b4;

label_0x1155ac: ;

label_0x1155b4: ;
    return @"请先进入一次「消息」页面加载好友列表";
}

// [0x1155c0..0x11568c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(mutualFriends));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1155f4;
    goto label_0x115614;

label_0x1155f4: ;
    r3 = DYMsg(self, @selector(otherFriends));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x115684;

label_0x115614: ;
    if (!numberOfRowsInSection) goto label_0x115634;
    r5 = DYMsg(self, @selector(otherFriends));
    r6 = DYMsg(r5, @selector(count));
    goto label_0x115674;

label_0x115634: ;
    r7 = DYMsg(self, @selector(mutualFriends));
    r8 = DYMsg(r7, @selector(count));
    r9 = DYMsg(self, @selector(mutualPriorityMode));
    if (!r9) goto label_0x115674;
    r10 = DYMsg(self, @selector(mutualFriends));
    r11 = DYMsg(r10, @selector(count));

label_0x115678: ;
    return ((r11 == 0) ? r8 : (r8 + 1));

label_0x115684: ;
    goto label_0x115678;

label_0x115674: ;
    return (NSInteger)DYVal();
}

// [0x11568c..0x115a70]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal v3, v4, v5;
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r1) goto label_0x1157bc;
    r2 = DYMsg(self, @selector(mutualPriorityMode));
    if (!r2) goto label_0x1157bc;
    r3 = DYMsg(self, @selector(mutualFriends));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1157b8;
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r5) goto label_0x1157bc;
    r6 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r8 = DYMsg(r6, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(r6, @selector(textLabel));
    r10 = DYMsg(r9, @selector(setText:), @"一键全选所有互关好友");
    r11 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"一键全选所有互关好友", 0);
    r12 = DYMsg(r6, @selector(textLabel));
    r13 = DYMsg(r12, @selector(setFont:), r11);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r11, 0, v4, v5);
    r15 = DYMsg(r6, @selector(textLabel));
    r16 = DYMsg(r15, @selector(setTextColor:), r14);
    r17 = DYMsg(r6, @selector(textLabel));
    r18 = DYMsg(r17, @selector(setTextAlignment:), 1);
    goto label_0x115a50;

label_0x1157bc: ;
    r19 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"FriendPickCell");
    if (r19) goto label_0x1157f0;
    r20 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"FriendPickCell");

label_0x1157f0: ;
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r22 = DYMsg(r20, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r23) goto label_0x115844;
    r24 = DYMsg(r15, @selector(mutualPriorityMode));
    if (!r24) goto label_0x115844;
    r25 = DYMsg(r15, @selector(mutualFriends));
    r26 = DYMsg(r25, @selector(count));
    if (!r26) goto label_0x115a68;
    r27 = DYMsg(cellForRowAtIndexPath, @selector(row));
    goto label_0x115854;

label_0x115844: ;
    r28 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!0) goto label_0x115858;
    r29 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r29) goto label_0x115874;
    r30 = DYMsg(r15, @selector(otherFriends));
    goto label_0x115884;

label_0x115874: ;
    r31 = DYMsg(r15, @selector(mutualFriends));
    r32 = DYMsg(r31, @selector(objectAtIndexedSubscript:), r28);
    r33 = DYMsg(r15, @selector(selectedIDs));
    r34 = DYMsg(r32, @selector(identifier));
    r35 = DYMsg(r33, @selector(containsObject:), ((r34 == 0) ? DYVal(@"" ) : DYVal(r34)));
    r36 = DYMsg(r32, @selector(title));
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x115910;
    r38 = DYMsg(r32, @selector(title));
    goto label_0x115914;

label_0x115910: ;

label_0x115914: ;
    r39 = DYMsg(r20, @selector(textLabel));
    r40 = DYMsg(r39, @selector(setText:), @"好友");
    if (!r37) goto label_0x115934;
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"好友", v3);
    r42 = DYMsg(r20, @selector(textLabel));
    r43 = DYMsg(r42, @selector(setFont:), r41);
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r45 = DYMsg(r20, @selector(textLabel));
    r46 = DYMsg(r45, @selector(setTextColor:), r44);
    r47 = DYMsg(r32, @selector(isMutualFriend));
    if (!(r47 & 1)) goto label_0x1159b0;
    goto label_0x1159c4;
    r48 = DYMsg(r32, @selector(category));

label_0x1159c4: ;
    r49 = DYMsg(r20, @selector(detailTextLabel));
    r50 = DYMsg(r49, @selector(setText:), ((r48 == 1) ? DYVal(@"群聊" ) : DYVal(@"好友")));
    r51 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r52 = DYMsg(r20, @selector(detailTextLabel));
    r53 = DYMsg(r52, @selector(setTextColor:), r51);
    r54 = DYMsg(r20, @selector(setAccessoryType:), ((r35 != 0) ? DYVal(3 ) : DYVal(0)));
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((r35 != 0) ? DYVal(3 ) : DYVal(0)), v3, v4, v5);
    r56 = DYMsg(r20, @selector(setTintColor:), r55);
    return r20;

label_0x115a68: ;
    goto label_0x115848;

label_0x1157b8: ;
label_0x115848: ;
label_0x115854: ;
label_0x115858: ;
label_0x115884: ;
label_0x115934: ;
label_0x1159b0: ;
label_0x115a50: ;
    return (id)DYVal();
}

// [0x115a70..0x115c40]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v2;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2) goto label_0x115ae0;
    r3 = DYMsg(self, @selector(mutualPriorityMode));
    if (!r3) goto label_0x115ae0;
    r4 = DYMsg(self, @selector(mutualFriends));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x115adc;
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r6) goto label_0x115ae0;
    r7 = DYMsg(self, @selector(handleSelectAllMutual));
    goto label_0x115c1c;
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r8) goto label_0x115b18;
    r9 = DYMsg(self, @selector(mutualPriorityMode));
    if (!r9) goto label_0x115b18;
    r10 = DYMsg(self, @selector(mutualFriends));
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x115c34;
    r12 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    goto label_0x115b28;

label_0x115b18: ;
    r13 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!0) goto label_0x115b2c;
    r14 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r14) goto label_0x115b48;
    r15 = DYMsg(self, @selector(otherFriends));
    goto label_0x115b58;

label_0x115b48: ;
    r16 = DYMsg(self, @selector(mutualFriends));
    r17 = DYMsg(r16, @selector(objectAtIndexedSubscript:), r13);
    r18 = DYMsg(r17, @selector(identifier));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x115c18;
    r20 = DYMsg(self, @selector(selectedIDs));
    r21 = DYMsg(r17, @selector(identifier));
    r22 = DYMsg(r20, @selector(containsObject:), r21);
    r23 = DYMsg(self, @selector(selectedIDs));
    r24 = DYMsg(r17, @selector(identifier));
    if (!r22) goto label_0x115be8;
    r25 = DYMsg(r23, @selector(removeObject:), r24);
    goto label_0x115bec;

label_0x115be8: ;
    r26 = DYMsg(v0, @selector(addObject:), v2);
    r27 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r28 = DYMsg(tableView, @selector(reloadRowsAtIndexPaths:withRowAnimation:), r27, 5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x115c3c;
    return;

label_0x115c34: ;
    goto label_0x115b1c;

label_0x115c3c: ;

label_0x115adc: ;
label_0x115ae0: ;
label_0x115b1c: ;
label_0x115b28: ;
label_0x115b2c: ;
label_0x115b58: ;
label_0x115bec: ;
label_0x115c18: ;
label_0x115c1c: ;
    return;
}

// [0x115c40..0x115c4c]
- (id)pageTitle {
    return self->_pageTitle;
}

// [0x115c4c..0x115c58]
- (void)setPageTitle:(id)pageTitle {
    self->_pageTitle = pageTitle;
    return;
}

// [0x115c58..0x115c64]
- (BOOL)mutualPriorityMode {
    return self->_mutualPriorityMode;
}

// [0x115c64..0x115c70]
- (void)setMutualPriorityMode:(BOOL)mutualPriorityMode {
    self->_mutualPriorityMode = mutualPriorityMode;
    return;
}

// [0x115c70..0x115c7c]
- (id)selectedIDs {
    return self->_selectedIDs;
}

// [0x115c7c..0x115ca8]
- (void)setSelectedIDs:(id)selectedIDs {
    self->_selectedIDs = selectedIDs;
    return;
}

// [0x115ca8..0x115cb4]
- (id)mutualFriends {
    return self->_mutualFriends;
}

// [0x115cb4..0x115cc0]
- (void)setMutualFriends:(id)mutualFriends {
    self->_mutualFriends = mutualFriends;
    return;
}

// [0x115cc0..0x115ccc]
- (id)otherFriends {
    return self->_otherFriends;
}

// [0x115ccc..0x115cd8]
- (void)setOtherFriends:(id)otherFriends {
    self->_otherFriends = otherFriends;
    return;
}

// [0x115cd8..0x115ce4]
- (id)tableView {
    return self->_tableView;
}

// [0x115ce4..0x115d10]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x115d10..0x115d1c]
- (id /* block */)onSave {
    return self->_onSave;
}

// [0x115d1c..0x115d28]
- (void)setOnSave:(id /* block */)onSave {
    self->_onSave = onSave;
    return;
}


@end
