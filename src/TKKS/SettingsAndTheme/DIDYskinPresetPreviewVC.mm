// ============================================================================
//  DIDYskinPresetPreviewVC.mm
//  Subsystem : TKKS / SettingsAndTheme
//  Hierarchy : DIDYskinPresetPreviewVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x881650 | Instance Size: 192 bytes
//  Members   : 22 ivars, 26 properties, 121 methods, 40 helper/hook funcs
//  Pref Keys : DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear, DYInsDYskinChatQuickActionGlass, DYInsDYskinChatTgHeaderFont, DYInsDYskinChatTimelineSide, DYInsDYskinFeatherMistAll (+9 more)
//  Class Refs: CAGradientLayer, DAIInsDialogAction, DAITheme, DIDYskinMessageGroupManagerVC, DIInsTextInputModalVC, NSArray, NSCharacterSet, NSDictionary (+55 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0ff4dc..0x0ff5b0] // Refs: NSJSONSerialization, NSString
DYVal hook_or_fn_0x0ff4dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg1) goto label_0x0ff5a4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(webView));
    if (!r1) goto label_0x0ff5a4;
    r2 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), arg1, 0, 0);
    if (!r2) goto label_0x0ff54c;
    r3 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r2, 4);
    goto label_0x0ff554;

label_0x0ff54c: ;
    r4 = DYMsg(*(arg0 + 0x20), @selector(webView));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"if(window.onTukiPickedFriend){window.onTukiPickedFriend(%@);}");
    r6 = DYMsg(r4, @selector(evaluateJavaScript:completionHandler:), r5, 0);

label_0x0ff5a4: ;
    return arg1;

label_0x0ff554: ;
    return (DYVal)DYVal();
}

// [0x0ff5b0..0x0ff628]
DYVal hook_or_fn_0x0ff5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x0ff618;
    r1 = DYMsg(*(arg0 + 0x20), @selector(dailyDelivery));
    if (r1 != arg0[0x28]) goto label_0x0ff614;
    r2 = DYMsg(*(arg0 + 0x20), @selector(pendingDailyTargets));
    if (!r2) goto label_0x0ff618;
    r3 = DYMsg(*(arg0 + 0x20), @selector(finishDailyDelivery:), 0);
    return arg1;

label_0x0ff614: ;
label_0x0ff618: ;
    return (DYVal)DYVal();
}

// [0x0ff628..0x0ff79c] // Refs: TKKSCardRuntimePool
DYVal hook_or_fn_0x0ff628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    if (!*(arg0 + 0x28)) goto label_0x0ff78c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(webView));
    if (r1 != arg0[0x20]) goto label_0x0ff78c;
    r2 = DYMsg(*(arg0 + 0x28), @selector(visibleOnScreen));
    if (!r2) goto label_0x0ff6b4;
    r3 = DYMsg(*(arg0 + 0x28), @selector(setHibernated:), 0);
    r4 = DYMsg(arg0[0x20], @selector(isLoading));
    r5 = DYMsg(*(arg0 + 0x28), @selector(setWebReady:), 0);
    r6 = DYMsg(objc_getClass("TKKSCardRuntimePool"), @selector(shared));
    r7 = DYMsg(r6, @selector(registerActiveSlot:), *(arg0 + 0x28));
    r8 = DYMsg(*(arg0 + 0x28), @selector(pushLatestDataFromBus));
    goto label_0x0ff78c;

label_0x0ff6b4: ;
    if (!arg1) goto label_0x0ff6ec;
    r9 = DYMsg(*(arg0 + 0x28), @selector(snapshotView));
    r10 = DYMsg(r9, @selector(setImage:), arg1);
    r11 = DYMsg(*(arg0 + 0x28), @selector(snapshotView));
    r12 = DYMsg(r11, @selector(setHidden:), 0);

label_0x0ff6ec: ;
    r13 = DYMsg(r6[0x20], @selector(configuration));
    r14 = DYMsg(r13, @selector(userContentController));
    r15 = DYMsg(r14, @selector(removeScriptMessageHandlerForName:), @"tukiAction");
    r16 = DYMsg(r6[0x20], @selector(configuration));
    r17 = DYMsg(r16, @selector(userContentController));
    r18 = DYMsg(r17, @selector(removeScriptMessageHandlerForName:), @"tkksMusic");
    r19 = DYMsg(r6[0x20], @selector(setNavigationDelegate:), 0);
    r20 = DYMsg(r6[0x20], @selector(removeFromSuperview));
    r21 = DYMsg(*(arg0 + 0x28), @selector(webView));
    if (r21 != r6[0x20]) goto label_0x0ff78c;
    r22 = DYMsg(*(arg0 + 0x28), @selector(setWebView:), 0);
    return arg1;

label_0x0ff78c: ;
    return (DYVal)DYVal();
}

// [0x0ff79c..0x0ff7c0]
DYVal hook_or_fn_0x0ff79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pushLatestDataFromBus));
    return *(arg0 + 0x20);
}

// [0x113238..0x113288]
DYVal hook_or_fn_0x113238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r4 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r3);
    return *(arg0 + 0x20);
}

// [0x113288..0x1132fc] // Refs: TKKSConfig
DYVal hook_or_fn_0x113288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageSectionTitle:forId:style:), arg1, arg0[0x20], arg0[0x30]);
    r3 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x28);
}

// [0x1132fc..0x113370] // Refs: TKKSConfig
DYVal hook_or_fn_0x1132fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageFilterTitle:forTab:), arg1, arg0[0x28]);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x113370..0x113394]
DYVal hook_or_fn_0x113370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x113394..0x113398]
DYVal hook_or_fn_0x113394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
}

// [0x113398..0x11339c]
DYVal hook_or_fn_0x113398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x11339c..0x113484] // Refs: NSString
DYVal hook_or_fn_0x11339c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(arg0[0x20], @selector(railCustomLabelForGroupId:), arg0[0x28]);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"「%@」按钮文字");
    r3 = DYMsg(*(arg0 + 0x38), @selector(presentTextPromptWithTitle:placeholder:initialValue:onApply:), r2, @"输入 1~3 字（留空恢复首字）", ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), &local_0x8);
    return ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
    r4 = __Unwind_Resume(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), (arg0 + 0x38), r2, @"输入 1~3 字（留空恢复首字）");
    return (DYVal)DYVal();
}

// [0x113484..0x1134f8]
DYVal hook_or_fn_0x113484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v21, v22;
    r1 = hook_or_fn_0x4acd28(*(arg0 + 0x30), v21, &local_0x0, arg3);
    return v22;
    r2 = __Unwind_Resume(v22, v21, &local_0x0, arg3);
    return (DYVal)DYVal();
}

// [0x1134f8..0x113548]
DYVal hook_or_fn_0x1134f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(setRailCustomLabel:forGroupId:), @"", arg0[0x28]);
    r2 = hook_or_fn_0x4acdc0(arg0[0x30], arg1, @"", arg0[0x28]);
    r3 = DYMsg(arg0[0x20], @selector(notifyChange));
    r4 = DYMsg(*(arg0 + 0x38), @selector(selectedIndex));
    r5 = DYMsg(*(arg0 + 0x38), @selector(rebuildPreviewForIndex:), r4);
    return *(arg0 + 0x38);
}

// [0x113548..0x11357c]
DYVal hook_or_fn_0x113548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(notifyChange));
    r2 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r3 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r2);
    return *(arg0 + 0x28);
}

// [0x11357c..0x1135b8]
DYVal hook_or_fn_0x11357c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setRailCustomLabel:forGroupId:), arg1, arg0[0x28]);
    r2 = DYMsg(*(arg0 + 0x30), @selector(selectedIndex));
    r3 = DYMsg(*(arg0 + 0x30), @selector(rebuildPreviewForIndex:), r2);
    return *(arg0 + 0x30);
}

// [0x1135b8..0x1135dc]
DYVal hook_or_fn_0x1135b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x30), @selector(presentRailCustomizeActionsForGroupId:groupName:), arg2, arg3);
    return *(arg0 + 0x30);
}

// [0x1135dc..0x11364c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1135dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setRailPositionMode:), arg0[0x28]);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x11364c..0x1136bc] // Refs: TKKSConfig
DYVal hook_or_fn_0x11364c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setChannelCardGlassStyle:), arg0[0x28]);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x1136bc..0x11372c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1136bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setRailListGlassStyle:), arg0[0x28]);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x11372c..0x113784] // Refs: TKKSConfig
DYVal hook_or_fn_0x11372c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setRailListHeight:), ((arg1 == arg0[0x28]) ? DYVal(0 ) : DYVal(arg1)));
    r3 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r4 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r3);
    return *(arg0 + 0x20);
}

// [0x113784..0x1137fc] // Refs: TKKSConfig
DYVal hook_or_fn_0x113784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setRailListHeight:), ((arg1 == arg0[0x28]) ? DYVal(0 ) : DYVal(arg1)));
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x1137fc..0x1138a0] // Refs: TKKSConfig
DYVal hook_or_fn_0x1137fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"chPill");
    if (!r2) goto label_0x113858;
    r3 = DYMsg(r1, @selector(setChannelPillFrostBlur:), @"chPill");
    goto label_0x113894;

label_0x113858: ;
    r4 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"chCard");
    if (!r4) goto label_0x113878;
    r5 = DYMsg(r1, @selector(setChannelCardFrostBlur:), @"chCard");
    goto label_0x113894;

label_0x113878: ;
    r6 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"railList");
    if (!r6) goto label_0x113894;
    r7 = DYMsg(r1, @selector(setRailListFrostBlur:), @"railList");

label_0x113894: ;
    return r1;
}

// [0x1138a0..0x1138d4]
DYVal hook_or_fn_0x1138a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    r1 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r2 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r1);
    return *(arg0 + 0x28);
}

// [0x1138d4..0x11392c]
DYVal hook_or_fn_0x1138d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    r1 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r4 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r3);
    return *(arg0 + 0x28);
}

// [0x11392c..0x1139a0] // Refs: TKKSConfig
DYVal hook_or_fn_0x11392c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setChannelCustomTitle:), arg1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x1139a0..0x113a14] // Refs: TKKSConfig
DYVal hook_or_fn_0x1139a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageNavTitle:), arg1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x20);
}

// [0x113a14..0x113a24]
DYVal hook_or_fn_0x113a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x113a20;
    return (arg0[0x20][0x10])(arg0[0x20], @"", arg0[0x20][0x10], arg3);

label_0x113a20: ;
    return v0;
}

// [0x113a24..0x113a48]
DYVal hook_or_fn_0x113a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x113a44;
    return (arg0[0x20][0x10])(arg0[0x20], ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), arg0[0x20][0x10], arg3);

label_0x113a44: ;
    return v0;
}

// [0x113a48..0x113a84]
DYVal hook_or_fn_0x113a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), arg0[0x20]);
    r2 = DYMsg(arg1, @selector(setText:), ((arg0[0x28] == 0) ? DYVal(@"" ) : DYVal(arg0[0x28])));
    r3 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x113a84..0x113a94]
DYVal hook_or_fn_0x113a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x113a90;
    return (arg0[0x20][0x10])(arg0[0x20], @"", arg0[0x20][0x10], arg3);

label_0x113a90: ;
    return v0;
}

// [0x113a94..0x113b08]
DYVal hook_or_fn_0x113a94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    if (!arg0[0x28]) goto label_0x113afc;
    return (arg0[0x28][0x10])(arg0[0x28], ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), arg2, arg3);

label_0x113afc: ;
    return ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
}

// [0x113b08..0x113b58]
DYVal hook_or_fn_0x113b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r4 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r3);
    return *(arg0 + 0x20);
}

// [0x113b58..0x113ba8]
DYVal hook_or_fn_0x113b58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(*(arg0 + 0x20), @selector(selectedIndex));
    r4 = DYMsg(*(arg0 + 0x20), @selector(rebuildPreviewForIndex:), r3);
    return *(arg0 + 0x20);
}

// [0x113ba8..0x113c14] // Refs: NSUserDefaults
DYVal hook_or_fn_0x113ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), arg0);
    if (!r2) goto label_0x113bfc;
    r3 = DYMsg(r1, @selector(boolForKey:), arg1);
    goto label_0x113c00;

label_0x113bfc: ;
    return 0;

label_0x113c00: ;
    return (DYVal)DYVal();
}

// [0x113c14..0x113c60]
DYVal hook_or_fn_0x113c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x28), @selector(applyChatTuningId:boolValue:intValue:stringValue:), arg0[0x20], 0, arg1, 0);
    r2 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r3 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r2);
    return *(arg0 + 0x28);
}

// [0x113c60..0x113ccc]
DYVal hook_or_fn_0x113c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x28), @selector(applyChatTuningId:boolValue:intValue:stringValue:), arg0[0x20], 0, arg1, 0);
    r2 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    r4 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r5 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r4);
    return *(arg0 + 0x28);
}

// [0x113ccc..0x113d38]
DYVal hook_or_fn_0x113ccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x28), @selector(applyChatTuningId:boolValue:intValue:stringValue:), arg0[0x20], 0, arg0[0x30], 0);
    r2 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    r4 = DYMsg(*(arg0 + 0x28), @selector(selectedIndex));
    r5 = DYMsg(*(arg0 + 0x28), @selector(rebuildPreviewForIndex:), r4);
    return *(arg0 + 0x28);
}

// [0x113d38..0x113dc0]
DYVal hook_or_fn_0x113d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v21;
    r1 = DYMsg(*(arg0 + 0x30), @selector(objectAtIndexedSubscript:), 1);
    r2 = DYMsg(*(arg0 + 0x30), @selector(applyChatTuningId:boolValue:intValue:stringValue:), v21, 0, 0, r1);
    r3 = DYMsg(*(arg0 + 0x30), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    r5 = DYMsg(*(arg0 + 0x30), @selector(selectedIndex));
    r6 = DYMsg(*(arg0 + 0x30), @selector(rebuildPreviewForIndex:), r5);
    return *(arg0 + 0x30);
}

// [0x113dc0..0x113eb0] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x113dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), arg0[0x20], @"输入 6 位十六进制颜色，例如 #0A84FF（留空恢复默认）", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x113fd8);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x8);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(*(arg0 + 0x30), @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
    goto label_0x113ea8;
    r8 = __Unwind_Resume(r1, (arg0 + 0x30), r1, 1);

label_0x113ea8: ;
    return (DYVal)DYVal();
}

// [0x113eb0..0x113fd8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x113eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r6) goto label_0x113f74;
    r7 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(hasPrefix:), @"#");
    if ((r7 & 1)) goto label_0x113f74;
    r8 = DYMsg(@"#", @selector(stringByAppendingString:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r9 = DYMsg(*(arg0 + 0x30), @selector(applyChatTuningId:boolValue:intValue:stringValue:), arg0[0x28], 0, 0, r8);
    r10 = DYMsg(*(arg0 + 0x30), @selector(tableView));
    r11 = DYMsg(r10, @selector(reloadData));
    r12 = DYMsg(*(arg0 + 0x30), @selector(selectedIndex));
    r13 = DYMsg(*(arg0 + 0x30), @selector(rebuildPreviewForIndex:), r12);
    return r8;

label_0x113f74: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIDYskinPresetPreviewVC

@implementation DIDYskinPresetPreviewVC

// [0x0ff7c0..0x0ff8cc]
- (id)initWithTitle:(id)title kind:(NSInteger)kind options:(id)options selectedIndex:(NSInteger)selectedIndex onApply:(id /* block */)onApply {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinPresetPreviewVC")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x0ff8b4;
    r2 = DYMsg(title, @selector(copy));
    ((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_navTitleText = ((r2 == 0) ? DYVal(@"样式预览" ) : DYVal(r2));
    ((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_kind = kind;
    r3 = DYMsg(options, @selector(copy));
    ((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_options = ((r3 == 0) ? DYVal(NSArray0__struct ) : DYVal(r3));
    if (((selectedIndex >> 63) & 1)) goto label_0x0ff88c;
    r4 = DYMsg(((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_options, @selector(count));
    goto label_0x0ff890;

label_0x0ff88c: ;

label_0x0ff890: ;
    ((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_appliedIndex = v8;
    ((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_selectedIndex = v8;
    r5 = DYMsg(onApply, @selector(copy));
    ((DIDYskinPresetPreviewVC *)(id)DYVal(r1))->_onApply = r5;
    return r1;

label_0x0ff8b4: ;
    return (id)DYVal();
}

// [0x0ff8cc..0x0ff920]
- (BOOL)isFullScrollableWorkshop {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(self, @selector(kind));
    if (!r1) goto label_0x0ff904;
    r2 = DYMsg(self, @selector(kind));
    if (r2 == 5) goto label_0x0ff904;
    r3 = DYMsg(self, @selector(kind));
    if (r3 == 4) goto label_0x0ff904;
    r4 = DYMsg(self, @selector(kind));
    if (r4 != 2) goto label_0x0ff910;

label_0x0ff904: ;

label_0x0ff908: ;
    return v0;
    r5 = DYMsg(self, @selector(kind));
    goto label_0x0ff908;

label_0x0ff910: ;
    return (BOOL)DYVal();
}

// [0x0ff920..0x0ff988]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinPresetPreviewVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(isNavigationBarHidden));
    r4 = DYMsg(self, @selector(setPrevNavBarHidden:), r3);
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x0ff988..0x0ff9bc]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinPresetPreviewVC")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(stopActivePreviewAnimations));
    return;
}

// [0x0ff9bc..0x0ff9f4]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stopActivePreviewAnimations));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinPresetPreviewVC")), @selector(dealloc));
    return;
}

// [0x0ff9f4..0x0ffad8]
- (void)stopAnimationsInView:(id)stopAnimationsInView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!stopAnimationsInView) goto label_0x0ffac0;
    r1 = DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, stopAnimationsInView, r1, stopAnimationsInView);
    if (!(r2 & 1)) goto label_0x0ffa30;
    r3 = DYMsg(stopAnimationsInView, @selector(stopAnimating));
    goto label_0x0ffa74;

label_0x0ffa30: ;
    r4 = DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, stopAnimationsInView, r4);
    if ((r5 & 1)) goto label_0x0ffa6c;
    r6 = DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, stopAnimationsInView, r6);
    if ((r7 & 1)) goto label_0x0ffa6c;
    r8 = DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, stopAnimationsInView, r8);
    if (!(r9 & 1)) goto label_0x0ffa74;
    r10 = DYMsg(stopAnimationsInView, @selector(setCardVisibleOnScreen:), 0);
    r11 = DYMsg(stopAnimationsInView, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r12) goto label_0x0ffabc;

label_0x0ffa90: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x0ffaa0;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(self, @selector(stopAnimationsInView:), (*DYVal(v8))[0]);
    if ((0 + 1) < r12) goto label_0x0ffa94;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r15) goto label_0x0ffa90;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ffad4;
    return;

label_0x0ffad4: ;

label_0x0ffa6c: ;
label_0x0ffa74: ;
label_0x0ffa94: ;
label_0x0ffaa0: ;
label_0x0ffabc: ;
label_0x0ffac0: ;
    return;
}

// [0x0ffad8..0x0ffb08]
- (void)stopActivePreviewAnimations {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(activePreviewView));
    r2 = DYMsg(self, @selector(stopAnimationsInView:), r1);
    return;
}

// [0x0ffb08..0x100214]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132;
    DYVal v0, v2, v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinPresetPreviewVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_topBar = r5;
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r7 = DYMsg(self->_topBar, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(addSubview:), self->_topBar);
    r10 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_backBtn = r10;
    r11 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 1, v3);
    r12 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r11);
    r13 = DYMsg(self->_backBtn, @selector(setImage:forState:), r12, 0);
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r15 = DYMsg(self->_backBtn, @selector(setTintColor:), r14);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r17 = DYMsg(self->_backBtn, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(self->_backBtn, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 18);
    r20 = DYMsg(self->_backBtn, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderWidth:), 0.5);
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(self->_backBtn, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderColor:), r23);
    r26 = DYMsg(self->_backBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleBack), 64);
    r27 = DYMsg(self->_topBar, @selector(addSubview:), self->_backBtn);
    r28 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_titleLabel = r28;
    r29 = DYMsg(self, @selector(navTitleText));
    r30 = DYMsg(self->_titleLabel, @selector(setText:), r29);
    r31 = DYMsg(self->_titleLabel, @selector(setTextAlignment:), 1);
    r32 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleBack));
    r33 = DYMsg(self->_titleLabel, @selector(setFont:), r32);
    r34 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r35 = DYMsg(self->_titleLabel, @selector(setTextColor:), r34);
    r36 = DYMsg(self->_topBar, @selector(addSubview:), self->_titleLabel);
    r37 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_applyBtn = r37;
    r38 = DYMsg(self->_applyBtn, @selector(setTitle:forState:), @"应用", 0);
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r40 = DYMsg(self->_applyBtn, @selector(setTitleColor:forState:), r39, 0);
    r41 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r42 = DYMsg(self->_applyBtn, @selector(setBackgroundColor:), r41);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r41, 0);
    r44 = DYMsg(self->_applyBtn, @selector(titleLabel));
    r45 = DYMsg(r44, @selector(setFont:), r43);
    r46 = DYMsg(self->_applyBtn, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), 16);
    r48 = DYMsg(self->_applyBtn, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r50 = DYMsg(self->_applyBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleApply), 64);
    r51 = DYMsg(self->_topBar, @selector(addSubview:), self->_applyBtn);
    r52 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_stageCard = r52;
    r53 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r54 = DYMsg(self->_stageCard, @selector(setBackgroundColor:), r53);
    r55 = DYMsg(self->_stageCard, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 22);
    r57 = DYMsg(self->_stageCard, @selector(layer));
    r58 = DYMsg(r57, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r59 = DYMsg(self->_stageCard, @selector(layer));
    r60 = DYMsg(r59, @selector(setBorderWidth:), 0.5);
    r61 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r62 = DYMsg(r61, @selector(CGColor));
    r63 = DYMsg(self->_stageCard, @selector(layer));
    r64 = DYMsg(r63, @selector(setBorderColor:), r62);
    r65 = DYMsg(self->_stageCard, @selector(setClipsToBounds:), 1);
    r66 = DYMsg(self, @selector(view));
    r67 = DYMsg(r66, @selector(addSubview:), self->_stageCard);
    r68 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.5, DYVal(UIFontWeightBold), d2, d3));
    self->_stageBackdrop = r68;
    r69 = DYMsg(self, @selector(kind));
    if (r69 == 2) goto label_0x0fff14;
    r70 = DYMsg(self, @selector(kind));
    if (r70 != 3) goto label_0x1001f0;

label_0x0fff14: ;

label_0x0fff1c: ;
    r71 = DYMsg(v0, @selector(setWallpaperScope:), v2);
    r72 = DYMsg(self->_stageBackdrop, @selector(setUserInteractionEnabled:), 0);
    r73 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageBackdrop);
    r74 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_stageScroll = r74;
    r75 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r76 = DYMsg(self->_stageScroll, @selector(setBackgroundColor:), r75);
    r77 = DYMsg(self->_stageScroll, @selector(setShowsVerticalScrollIndicator:), 1);
    r78 = DYMsg(self->_stageScroll, @selector(setShowsHorizontalScrollIndicator:), 0);
    r79 = DYMsg(self, @selector(isFullScrollableWorkshop));
    r80 = DYMsg(self->_stageScroll, @selector(setAlwaysBounceVertical:), r79);
    r81 = DYMsg(self, @selector(isFullScrollableWorkshop));
    r82 = DYMsg(self->_stageScroll, @selector(setScrollEnabled:), r81);
    r83 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageScroll);
    r84 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    self->_stageTopMist = r84;
    r85 = DYMsg(self->_stageTopMist, @selector(setHidden:), 1);
    r86 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageTopMist);
    r87 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 1);
    self->_stageBottomMist = r87;
    r88 = DYMsg(self->_stageBottomMist, @selector(setHidden:), 1);
    r89 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageBottomMist);
    r90 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_stageTagLabel = r90;
    r91 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_stageBottomMist, v3);
    r92 = DYMsg(self->_stageTagLabel, @selector(setFont:), r91);
    r93 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r94 = DYMsg(self->_stageTagLabel, @selector(setTextColor:), r93);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r93, v3);
    r96 = DYMsg(self->_stageTagLabel, @selector(setBackgroundColor:), r95);
    r97 = DYMsg(self->_stageTagLabel, @selector(setTextAlignment:), 1);
    r98 = DYMsg(self->_stageTagLabel, @selector(layer));
    r99 = DYMsg(r98, @selector(setCornerRadius:), 10);
    r100 = DYMsg(self->_stageTagLabel, @selector(setClipsToBounds:), 1);
    r101 = DYMsg(self->_stageTagLabel, @selector(setUserInteractionEnabled:), 0);
    r102 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageTagLabel);
    r103 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_stageScrollHintLabel = r103;
    r104 = DYMsg(self, @selector(kind));
    if (r104 != 4) goto label_0x1000b0;
    goto label_0x1000cc;
    r105 = DYMsg(self, @selector(kind));

label_0x1000cc: ;
    r106 = DYMsg(self->_stageScrollHintLabel, @selector(setText:), v2);
    r107 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r108 = DYMsg(self->_stageScrollHintLabel, @selector(setFont:), r107);
    r109 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r107, v3);
    r110 = DYMsg(self->_stageScrollHintLabel, @selector(setTextColor:), r109);
    r111 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r109, v3);
    r112 = DYMsg(self->_stageScrollHintLabel, @selector(setBackgroundColor:), r111);
    r113 = DYMsg(self->_stageScrollHintLabel, @selector(setTextAlignment:), 1);
    r114 = DYMsg(self->_stageScrollHintLabel, @selector(layer));
    r115 = DYMsg(r114, @selector(setCornerRadius:), 9);
    r116 = DYMsg(self->_stageScrollHintLabel, @selector(setClipsToBounds:), 1);
    r117 = DYMsg(self, @selector(isFullScrollableWorkshop));
    r118 = DYMsg(self->_stageScrollHintLabel, @selector(setHidden:), 1);
    r119 = DYMsg(self->_stageScrollHintLabel, @selector(setUserInteractionEnabled:), 0);
    r120 = DYMsg(self->_stageCard, @selector(addSubview:), self->_stageScrollHintLabel);
    r121 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, v3);
    self->_tableView = r121;
    r122 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r123 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r124 = DYMsg(self->_tableView, @selector(setShowsVerticalScrollIndicator:), 0);
    r125 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), self->_tableView);
    r126 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, 8));
    r127 = DYMsg(self->_tableView, @selector(setTableHeaderView:), r126);
    r128 = DYMsg(self, @selector(view));
    r129 = DYMsg(r128, @selector(addSubview:), self->_tableView);
    r130 = DYMsg(self, @selector(selectedIndex));
    r131 = DYMsg(self, @selector(rebuildPreviewForIndex:), r130);
    return;
    r132 = DYMsg(self, @selector(kind));
    if (r132 != 4) goto label_0x10020c;
    goto label_0x0fff1c;

label_0x10020c: ;
    goto label_0x0fff1c;

label_0x1000b0: ;
label_0x1001f0: ;
    return;
}

// [0x100214..0x100470]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v2;
    double d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinPresetPreviewVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(safeAreaInsets));
    r10 = DYMsg(self->_topBar, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r11 = DYMsg(self->_backBtn, @selector(setFrame:), CGRectMake(16, (d11 + 8), 36, d3));
    r12 = DYMsg(self->_applyBtn, @selector(setFrame:), CGRectMake(((d8 + -16) + -62), 10, 62, d3));
    r13 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake(64, 10, (d8 + -148), d3));
    r14 = DYMsg(self, @selector(isFullScrollableWorkshop));
    if ((r14 & 1)) goto label_0x100350;
    r15 = DYMsg(self, @selector(kind));
    if (r15 == 3) goto label_0x100350;

label_0x100350: ;
    r16 = DYMsg(self->_stageCard, @selector(setFrame:), CGRectMake(16, (d10 + 6), (d8 + -32), d3));
    r17 = DYMsg(self->_stageCard, @selector(bounds));
    r18 = DYMsg(self->_stageBackdrop, @selector(setFrame:), CGRectMake(16, (d10 + 6), (d8 + -32), d3));
    r19 = DYMsg(self->_stageCard, @selector(bounds));
    r20 = DYMsg(self->_stageScroll, @selector(setFrame:), CGRectMake(16, (d10 + 6), (d8 + -32), d3));
    r21 = DYMsg(self->_stageCard, @selector(bounds));
    r22 = DYMsg(self->_stageTagLabel, @selector(sizeThatFits:), v2);
    r23 = DYMsg(self->_stageCard, @selector(bounds));
    r24 = DYMsg(self->_stageTagLabel, @selector(setFrame:), CGRectMake(10, 10, 18, 20));
    r25 = DYMsg(self->_stageScrollHintLabel, @selector(sizeThatFits:), v2);
    r26 = DYMsg(self->_stageCard, @selector(bounds));
    r27 = DYMsg(self->_stageScrollHintLabel, @selector(setFrame:), CGRectMake(((18 - (140 + 14)) + -10), 11, 18, 18));
    r28 = DYMsg(self->_stageCard, @selector(frame));
    r29 = DYCallSDK(CGRectGetMaxY, r28);
    r30 = DYMsg(self->_tableView, @selector(setFrame:), CGRectMake(0.0, (((18 - (140 + 14)) + -10) + 6), 18, 18));
    r31 = DYMsg(self, @selector(layoutActivePreviewInStage));
    r32 = DYMsg(self, @selector(syncStageMistOverlays));
    return;
}

// [0x100470..0x1008a4] // Keys: DYInsDYskinMistPreviewEnabled
- (void)syncStageMistOverlays {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal v30;
    double d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinMistPreviewEnabled");
    if (!(r2 & 1)) goto label_0x100560;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(self, @selector(stageCard));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, @"DYInsDYskinMistPreviewEnabled");
    r7 = DYMsg(self, @selector(stageCard));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, v30, @"DYInsDYskinMistPreviewEnabled");
    if (d8 > 40) goto label_0x1007fc;
    r10 = DYMsg(self, @selector(stageBackdrop));
    r11 = DYMsg(r10, @selector(isLightBackdrop));
    r12 = DYMsg(self, @selector(kind));
    if (r12 != 4) goto label_0x100590;
    r13 = DYMsg(r3, @selector(chatTopMistEnabled));
    r14 = DYMsg(r3, @selector(chatTopMistIntensity));
    r15 = DYMsg(r3, @selector(chatTopMistRange));
    r16 = DYMsg(r3, @selector(chatBottomMistEnabled));
    r17 = DYMsg(r3, @selector(chatBottomMistIntensity));
    r18 = DYMsg(r3, @selector(chatBottomMistRange));
    goto label_0x1005d8;

label_0x100560: ;
    r19 = DYMsg(self, @selector(stageTopMist));
    r20 = DYMsg(r19, @selector(setHidden:), 1);
    r21 = DYMsg(self, @selector(stageBottomMist));
    r22 = DYMsg(r21, @selector(setHidden:), 1);
    goto label_0x1007fc;
    r23 = DYMsg(self, @selector(kind));
    if (!r23) goto label_0x1005a4;
    r24 = DYMsg(self, @selector(kind));
    if (r24 != 5) goto label_0x100808;

label_0x1005a4: ;
    r25 = DYMsg(r21, @selector(msgTopMistEnabled));
    r26 = DYMsg(r21, @selector(msgTopMistIntensity));
    r27 = DYMsg(r21, @selector(msgTopMistRange));
    r28 = DYMsg(r21, @selector(msgBottomMistEnabled));
    r29 = DYMsg(r21, @selector(msgBottomMistIntensity));
    r30 = DYMsg(r21, @selector(msgBottomMistRange));

label_0x1005d8: ;

label_0x1005dc: ;
    r31 = DYMsg(self, @selector(stageTopMist));
    r32 = DYMsg(r31, @selector(setHidden:), r25);
    if ((r25 & 1)) goto label_0x1006c8;
    r33 = DYMsg(self, @selector(stageTopMist));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(0.0, 0.0, 28, d3));
    r35 = DYMsg(self, @selector(stageTopMist));
    r36 = DYMsg(r35, @selector(setLightBackdrop:), r11);
    r37 = DYMsg(self, @selector(stageTopMist));
    r38 = DYMsg(r37, @selector(setHasWallpaper:), 1);
    r39 = DYMsg(self, @selector(stageTopMist));
    r40 = DYMsg(r39, @selector(setIntensity:), 1);
    r41 = DYMsg(self, @selector(stageTopMist));
    r42 = DYMsg(r41, @selector(refreshAppearance));

label_0x1006c8: ;
    r43 = DYMsg(self, @selector(stageBottomMist));
    r44 = DYMsg(r43, @selector(setHidden:), r28);
    if ((r28 & 1)) goto label_0x10079c;
    r45 = DYMsg(self, @selector(stageBottomMist));
    r46 = DYMsg(r45, @selector(setFrame:), CGRectMake(0.0, 0.0, 28, d3));
    r47 = DYMsg(self, @selector(stageBottomMist));
    r48 = DYMsg(r47, @selector(setLightBackdrop:), r11);
    r49 = DYMsg(self, @selector(stageBottomMist));
    r50 = DYMsg(r49, @selector(setHasWallpaper:), 1);
    r51 = DYMsg(self, @selector(stageBottomMist));
    r52 = DYMsg(r51, @selector(setIntensity:), 1);
    r53 = DYMsg(self, @selector(stageBottomMist));
    r54 = DYMsg(r53, @selector(refreshAppearance));

label_0x10079c: ;
    r55 = DYMsg(self, @selector(stageCard));
    r56 = DYMsg(self, @selector(stageTagLabel));
    r57 = DYMsg(r55, @selector(bringSubviewToFront:), r56);
    r58 = DYMsg(self, @selector(stageCard));
    r59 = DYMsg(self, @selector(stageScrollHintLabel));
    r60 = DYMsg(r58, @selector(bringSubviewToFront:), r59);

label_0x1007fc: ;
    return;
    r61 = DYMsg(r59, @selector(kind));
    if (r61 != 2) goto label_0x10084c;
    r62 = DYMsg(r21, @selector(profileTopMistEnabled));
    r63 = DYMsg(r21, @selector(profileTopMistIntensity));
    r64 = DYMsg(r21, @selector(profileTopMistRange));
    r65 = DYMsg(r21, @selector(profileBottomMistEnabled));
    r66 = DYMsg(r21, @selector(profileBottomMistIntensity));
    r67 = DYMsg(r21, @selector(profileBottomMistRange));
    goto label_0x1005d8;
    r68 = DYMsg(r59, @selector(kind));
    if (r68 != 3) goto label_0x10088c;
    r69 = DYMsg(r21, @selector(userDetailTopMistEnabled));
    r70 = DYMsg(r21, @selector(userDetailTopMistIntensity));
    r71 = DYMsg(r21, @selector(userDetailTopMistRange));
    goto label_0x1005dc;
    goto label_0x1005dc;

label_0x100590: ;
label_0x100808: ;
label_0x10084c: ;
label_0x10088c: ;
    return;
}

// [0x1008a4..0x100a78]
- (id)makePlaceholderPreviewWithText:(id)text subtext:(id)subtext width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    double d8 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, width, 112));
    r2 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), text, subtext);
    r3 = DYMsg(r2, @selector(setFrame:), CGRectMake(20, 14, (d8 + -40), 84));
    r4 = DYMsg(r1, @selector(addSubview:), r2);
    r5 = DYMsg(r2, @selector(bounds));
    r6 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 18, ((d8 + -40) + -32), 22));
    r7 = DYMsg(r6, @selector(setText:), text);
    r8 = DYMsg(r6, @selector(setTextAlignment:), 1);
    r9 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, subtext);
    r10 = DYMsg(r6, @selector(setFont:), r9);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r12 = DYMsg(r6, @selector(setTextColor:), r11);
    r13 = DYMsg(r2, @selector(contentView));
    r14 = DYMsg(r13, @selector(addSubview:), r6);
    r15 = DYMsg(r2, @selector(bounds));
    r16 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 44, (((d8 + -40) + -32) + -32), 20));
    r17 = DYMsg(r16, @selector(setText:), subtext);
    r18 = DYMsg(r16, @selector(setTextAlignment:), 1);
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, subtext);
    r20 = DYMsg(r16, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r22 = DYMsg(r21, @selector(colorWithAlphaComponent:), __global_block_0x13e4fc);
    r23 = DYMsg(r16, @selector(setTextColor:), r22);
    r24 = DYMsg(r2, @selector(contentView));
    r25 = DYMsg(r24, @selector(addSubview:), r16);
    return r1;
}

// [0x100a78..0x100ae8]
- (id)buildFullMessagePagePreviewForMode:(NSInteger)buildFullMessagePagePreviewForMode refW:(double)refW isLight:(BOOL)isLight outHeight:(double *)outHeight {
    DYVal r1, r2, r3;
    DYVal v6;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageListStyle));
    r3 = DYMsg(self, @selector(buildFullMessagePagePreviewForMode:listStyle:refW:isLight:outHeight:), buildFullMessagePagePreviewForMode, r2, refW, isLight, v6);
    return r3;
}

// [0x100ae8..0x102f5c] // Keys: DYInsMessageInteractionMode, DYInsMessagePlusMode, DYInsMessageSearchMode, DYInsMessageSideBarMode
- (id)buildFullMessagePagePreviewForMode:(NSInteger)buildFullMessagePagePreviewForMode listStyle:(NSInteger)listStyle refW:(double)refW isLight:(BOOL)isLight outHeight:(double *)outHeight {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444;
    DYVal local_0x160, local_0x1a0, local_0x1e8, local_0x210, local_0x238, local_0x280, local_0x2a8, local_0x2f0, local_0x318, local_0x320, local_0x328, local_0x330;
    DYVal local_0x370, local_0x3f0, local_0x470;
    DYVal stack_chk_guard, v0, v1, v2, v29, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, refW, 760));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r2, @selector(setBackgroundColor:), r3);
    if (!(refW & 1)) goto label_0x100bdc;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r3, listStyle, refW, isLight);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r3, listStyle, refW, isLight);
    goto label_0x100c14;

label_0x100bdc: ;
    r7 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x100c14: ;
    r9 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r10 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"line.3.horizontal", r9);
    r11 = DYMsg(r1, @selector(messageDressIconImage));
    if (!r11) goto label_0x100c7c;
    goto label_0x100c9c;

label_0x100c7c: ;
    r12 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"tshirt", r9);

label_0x100c9c: ;
    r13 = DYMsg(r1, @selector(messageInteractIconImage));
    if (!r13) goto label_0x100cc4;
    goto label_0x100ce8;

label_0x100cc4: ;
    r14 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"bell", r9);

label_0x100ce8: ;
    r15 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r9);
    r16 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"plus", r9);
    r17 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r18 = DYMsg(r1, @selector(hiddenMessageElements));
    if ((r18 & 1)) goto label_0x100d78;
    r19 = DYMsg(r17, @selector(integerForKey:), @"DYInsMessageSideBarMode");
    if (!((r18 >> 4) & 1)) goto label_0x100d80;

label_0x100d58: ;
    if (!((r18 >> 3) & 1)) goto label_0x100d94;

label_0x100d60: ;
    if (!((r18 >> 1) & 1)) goto label_0x100da8;

label_0x100d68: ;
    if (!((r18 >> 2) & 1)) goto label_0x100dbc;

label_0x100d70: ;
    goto label_0x100dd0;

label_0x100d78: ;
    if (((r18 >> 4) & 1)) goto label_0x100d58;

label_0x100d80: ;
    r20 = DYMsg(r17, @selector(integerForKey:), @"DYInsMessageSlotMode");
    if (((r18 >> 3) & 1)) goto label_0x100d60;

label_0x100d94: ;
    r21 = DYMsg(r17, @selector(integerForKey:), @"DYInsMessageInteractionMode");
    if (((r18 >> 1) & 1)) goto label_0x100d68;

label_0x100da8: ;
    r22 = DYMsg(r17, @selector(integerForKey:), @"DYInsMessageSearchMode");
    if (((r18 >> 2) & 1)) goto label_0x100d70;

label_0x100dbc: ;
    r23 = DYMsg(r17, @selector(integerForKey:), @"DYInsMessagePlusMode");

label_0x100dd0: ;
    if ((1 & 1)) goto label_0x100e08;
    r24 = hook_or_fn_0x114504(r10, r7, 0);
    r25 = DYMsg(r2, @selector(addSubview:), r24);

label_0x100e08: ;
    if (((r20 != 0) & 1)) goto label_0x100e40;
    r26 = hook_or_fn_0x114504(r7, (v8 != 0));
    r27 = DYMsg(r2, @selector(addSubview:), r26);

label_0x100e40: ;
    if (!((r23 != 0) & 1)) goto label_0x100ec4;
    if (!((r22 != 0) & 1)) goto label_0x100f00;

label_0x100e54: ;
    if (((r21 != 0) & 1)) goto label_0x100e90;

label_0x100e58: ;
    r28 = hook_or_fn_0x114504(r7, (v8 != 0));
    r29 = DYMsg(r2, @selector(addSubview:), r28);

label_0x100e90: ;
    r30 = DYMsg(r1, @selector(messageNavTitle));
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x100f40;
    r32 = DYMsg(r1, @selector(messageNavTitle));
    goto label_0x100f4c;
    r33 = hook_or_fn_0x114504(r16, r7, 0);
    r34 = DYMsg(r2, @selector(addSubview:), r33);
    if (((r22 != 0) & 1)) goto label_0x100e54;
    r35 = hook_or_fn_0x114504(r15, r7, 0);
    r36 = DYMsg(r2, @selector(addSubview:), r35);
    if (!((r21 != 0) & 1)) goto label_0x100e58;
    goto label_0x100e90;

label_0x100f40: ;
    r37 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r38 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), (v29 - 0xb0), 1);
    r39 = DYMsg(@"消息", @selector(sizeWithAttributes:), r38);
    r40 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r38, (v29 - 0xb0));
    r41 = DYMsg(r40, @selector(setCapsuleShape:), 1);
    r42 = DYMsg(r40, @selector(setFrame:), CGRectMake(18, 10, ((d10 - d9) + -4), 36));
    r43 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d9 + -24), 36));
    r44 = DYMsg(r43, @selector(setText:), @"消息");
    r45 = DYMsg(r43, @selector(setTextAlignment:), 1);
    r46 = DYMsg(r43, @selector(setFont:), r37);
    r47 = DYMsg(r43, @selector(setTextColor:), r7);
    r48 = DYMsg(r40, @selector(contentView));
    r49 = DYMsg(r48, @selector(addSubview:), r43);
    r50 = DYMsg(r2, @selector(addSubview:), r40);
    r51 = DYMsg(@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]], @selector(count));
    r52 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r51);
    r53 = DYMsg(@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]], @selector(count));
    if (0 >= r53) goto label_0x101230;
    r54 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"preview_chat_%lu");
    r56 = DYMsg(r54, @selector(setIdentifier:), r55);
    r57 = DYMsg(@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]], @selector(objectAtIndexedSubscript:), 0);
    r58 = DYMsg(r57, @selector(objectAtIndexedSubscript:), 0);
    r59 = DYMsg(r54, @selector(setTitle:), r58);
    r60 = DYMsg(@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]], @selector(objectAtIndexedSubscript:), 0);
    r61 = DYMsg(r60, @selector(objectAtIndexedSubscript:), 1);
    r62 = DYMsg(r54, @selector(setSubtitle:), r61);
    r63 = DYMsg(@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]], @selector(objectAtIndexedSubscript:), 0);
    r64 = DYMsg(r63, @selector(objectAtIndexedSubscript:), 2);
    r65 = DYMsg(r54, @selector(setTimeText:), r64);
    r66 = DYMsg(@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]], @selector(objectAtIndexedSubscript:), 0);
    r67 = DYMsg(r66, @selector(objectAtIndexedSubscript:), 3);
    r68 = DYMsg(r67, @selector(integerValue));
    r69 = DYMsg(r54, @selector(setUnreadCount:), r68);
    r70 = DYMsg(r54, @selector(setIsPinned:), (0 == 0));
    r71 = DYMsg(r54, @selector(setCategory:), (0 == 2));
    r72 = DYMsg(r52, @selector(addObject:), r54);
    goto label_0x1010f8;

label_0x101230: ;
    r73 = DYMsg(@[@"林夏", @"奶蛙", @"阿川", @"知予", @"晚风", @"星河"], @selector(count));
    r74 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r73);
    r75 = DYMsg(@[@"林夏", @"奶蛙", @"阿川", @"知予", @"晚风", @"星河"], @selector(count));
    if (0 >= r75) goto label_0x101304;
    r76 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r77 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"preview_av_%lu");
    r78 = DYMsg(r76, @selector(setIdentifier:), r77);
    r79 = DYMsg(@[@"林夏", @"奶蛙", @"阿川", @"知予", @"晚风", @"星河"], @selector(objectAtIndexedSubscript:), 0);
    r80 = DYMsg(r76, @selector(setDisplayName:), r79);
    r81 = DYMsg(r76, @selector(setIsOnline:), (0 == r75));
    r82 = DYMsg(r76, @selector(setOnlineKnown:), 1);
    r83 = DYMsg(r76, @selector(setHasStory:), (0 < 3));
    r84 = DYMsg(r74, @selector(addObject:), r76);
    goto label_0x101270;

label_0x101304: ;
    if (buildFullMessagePagePreviewForMode > 8) goto label_0x1016e4;
    return ((0x101338 + (DYVal(0x5c21b3)[buildFullMessagePagePreviewForMode] << 2)))();
    r85 = DYMsg(DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, d2, 202));
    r86 = DYMsg(r85, @selector(reloadFromConfig));
    r87 = DYMsg(r2, @selector(addSubview:), r85);
    goto label_0x1016a8;
    r88 = DYMsg(DYMsg(objc_getClass("TKKSPostcardDeskHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, d2, 188));
    r89 = DYMsg(r88, @selector(reloadFromConfig));
    r90 = DYMsg(r88, @selector(updateWithChats:), r52);
    r91 = DYMsg(r2, @selector(addSubview:), r88);
    goto label_0x1016a8;
    r92 = DYMsg(DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, d2, 128));
    r93 = DYMsg(r92, @selector(updateWithAvatars:), r74);
    r94 = DYMsg(r92, @selector(startAnimating));
    r95 = DYMsg(r2, @selector(addSubview:), r92);
    goto label_0x1016dc;
    r96 = DYMsg(DYMsg(objc_getClass("TKKSCalendarDiaryHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, d2, 160));
    r97 = DYMsg(r96, @selector(reloadFromConfig));
    r98 = DYMsg(r96, @selector(updateWithChats:dailyAvatars:), r52, r74);
    r99 = DYMsg(r2, @selector(addSubview:), r96);
    goto label_0x1016dc;
    r100 = DYMsg(DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 58, d2, 140));
    r101 = DYMsg(r100, @selector(applyThemeFromConfig));
    r102 = DYMsg(r100, @selector(preferredHeight));
    r103 = DYMsg(r100, @selector(setFrame:), CGRectMake(14, 110, d2, 140));
    r104 = DYMsg(r2, @selector(addSubview:), r100);
    goto label_0x1016a8;
    r105 = DYMsg(r1, @selector(showDailySkylightCard));
    if (!r105) goto label_0x102d5c;
    r106 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r100, r74);
    r107 = DYMsg(r106, @selector(setFrame:), CGRectMake(14, 58, (58 + -28), 90));
    r108 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 10, 160, 16));
    r109 = DYMsg(r108, @selector(setText:), @"• 好友日常");
    r110 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"• 好友日常", r74);
    r111 = DYMsg(r108, @selector(setFont:), r110);
    r112 = DYMsg(r108, @selector(setTextColor:), r7);
    r113 = DYMsg(r106, @selector(contentView));
    r114 = DYMsg(r113, @selector(addSubview:), r108);
    r115 = DYMsg(r74, @selector(count));
    if (0 >= ((r115 < 5) ? DYVal(r115 ) : DYVal(5))) goto label_0x102d68;
    r116 = DYMsg(r74, @selector(objectAtIndexedSubscript:), 0);
    r117 = DYMsg(r116, @selector(displayName));
    r118 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), r117, r74);
    r119 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r118);
    r120 = DYMsg(r119, @selector(setFrame:), CGRectMake(40, 34, 38, 16));
    r121 = DYMsg(r119, @selector(layer));
    r122 = DYMsg(r121, @selector(setCornerRadius:), 19);
    r123 = DYMsg(r119, @selector(setClipsToBounds:), 1);
    r124 = DYMsg(r119, @selector(layer));
    r125 = DYMsg(r124, @selector(setBorderWidth:), 1.5);
    r126 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, r74, v4, v5);
    r127 = DYMsg(r126, @selector(CGColor));
    r128 = DYMsg(r119, @selector(layer));
    r129 = DYMsg(r128, @selector(setBorderColor:), r127);
    r130 = DYMsg(r106, @selector(contentView));
    r131 = DYMsg(r130, @selector(addSubview:), r119);
    goto label_0x101544;
    r132 = DYMsg(DYMsg(objc_getClass("TKKSBentoPolaroidHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, 1, 194));
    r133 = DYMsg(r132, @selector(reloadFromConfig));
    r134 = DYMsg(r132, @selector(updateWithChats:dailyAvatars:), r52, r74);
    r135 = DYMsg(r2, @selector(addSubview:), r132);

label_0x1016a8: ;
    goto label_0x1016e0;
    r136 = DYMsg(DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, d2, 224));
    r137 = DYMsg(r136, @selector(reloadFromConfig));
    r138 = DYMsg(r136, @selector(updateWithChats:), r52);
    r139 = DYMsg(r2, @selector(addSubview:), r136);

label_0x1016dc: ;

label_0x1016e4: ;
    r140 = DYMsg(r1, @selector(showBubbleWall));
    if (!r140) goto label_0x101904;
    r141 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r142 = DYMsg(r141, @selector(setFrame:), CGRectMake(14, 0.15, (0.15 + -28), d3));
    r143 = DYMsg(@[@"今日好心情", @"看日落", @"晚安", @"一起听歌"], @selector(count));
    if (0 >= r143) goto label_0x101860;
    r144 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r145 = DYMsg(r144, @selector(setCapsuleShape:), 1);
    r146 = DYMsg(r144, @selector(setFrame:), CGRectMake(16, 72, 12, 30));
    r147 = DYMsg(r144, @selector(bounds));
    r148 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 72, 12, 30));
    r149 = DYMsg(@[@"今日好心情", @"看日落", @"晚安", @"一起听歌"], @selector(objectAtIndexedSubscript:), 0);
    r150 = DYMsg(r148, @selector(setText:), r149);
    r151 = DYMsg(r148, @selector(setTextAlignment:), 1);
    r152 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r153 = DYMsg(r148, @selector(setFont:), r152);
    r154 = DYMsg(r148, @selector(setTextColor:), r7);
    r155 = DYMsg(r144, @selector(contentView));
    r156 = DYMsg(r155, @selector(addSubview:), r148);
    r157 = DYMsg(r141, @selector(contentView));
    r158 = DYMsg(r157, @selector(addSubview:), r144);
    if (((((12 + (d11 + 8)) + 60) <= (0.15 + -36)) & 1)) goto label_0x101764;
    r159 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((72 + -124), 4, 86, 14));
    r160 = DYMsg(r1, @selector(bubbleWallGravityEnabled));
    r161 = DYMsg(r159, @selector(setText:), ((r160 != 0) ? DYVal(@"重力感应 开" ) : DYVal(@"气泡墙 开")));
    r162 = DYMsg(r159, @selector(setTextAlignment:), 2);
    r163 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 2, v3);
    r164 = DYMsg(r159, @selector(setFont:), r163);
    r165 = DYMsg(r159, @selector(setTextColor:), v0);
    r166 = DYMsg(r141, @selector(contentView));
    r167 = DYMsg(r166, @selector(addSubview:), r159);
    r168 = DYMsg(r2, @selector(addSubview:), r141);

label_0x101904: ;
    if ((v8 - 1) > 2) goto label_0x101bd4;
    r169 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r52);
    r170 = DYMsg(@[@[@"s_pin1", @"置顶 · 小豆豆豆啊", @"今晚一起去海边看日落呀", @"18:42", @(0x800970)], @[@"s_grp1", @"DYins 交流群", @"新版分组侧轨太丝滑了", @"18:20", @(9007199261256542)], @[@"s_grp2", @"周末胶片摄影局", @"周六下午 3 点老街集合", @"17:55", @(0x8009a0)], @[@"s_sys1", @"系统通知", @"你的作品收到 38 个新赞", @"16:10", @(9007199261256542)]], @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x470, 16);
    if (!r170) goto label_0x101ab8;

label_0x101958: ;

label_0x10195c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x10196c;
    r171 = DYCallSDK(objc_enumerationMutation, @[@[@"s_pin1", @"置顶 · 小豆豆豆啊", @"今晚一起去海边看日落呀", @"18:42", @(0x800970)], @[@"s_grp1", @"DYins 交流群", @"新版分组侧轨太丝滑了", @"18:20", @(9007199261256542)], @[@"s_grp2", @"周末胶片摄影局", @"周六下午 3 点老街集合", @"17:55", @(0x8009a0)], @[@"s_sys1", @"系统通知", @"你的作品收到 38 个新赞", @"16:10", @(9007199261256542)]]);

label_0x10196c: ;
    r172 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r173 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r174 = DYMsg(r172, @selector(setIdentifier:), r173);
    r175 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r176 = DYMsg(r172, @selector(setTitle:), r175);
    r177 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 2);
    r178 = DYMsg(r172, @selector(setSubtitle:), r177);
    r179 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 3);
    r180 = DYMsg(r172, @selector(setTimeText:), r179);
    r181 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 4);
    r182 = DYMsg(r181, @selector(integerValue));
    r183 = DYMsg(r172, @selector(setUnreadCount:), r182);
    r184 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 5);
    r185 = DYMsg(r184, @selector(boolValue));
    r186 = DYMsg(r172, @selector(setIsPinned:), r185);
    r187 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 7);
    r188 = DYMsg(r187, @selector(boolValue));
    if (!(r188 & 1)) goto label_0x101a60;
    goto label_0x101a7c;

label_0x101a60: ;
    r189 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 6);
    r190 = DYMsg(r189, @selector(boolValue));

label_0x101a7c: ;
    r191 = DYMsg(r172, @selector(setCategory:), v2);
    if ((r188 & 1)) goto label_0x101a8c;
    r192 = DYMsg(r169, @selector(addObject:), r172);
    if ((0 + 1) < r170) goto label_0x10195c;
    r193 = DYMsg(@[@[@"s_pin1", @"置顶 · 小豆豆豆啊", @"今晚一起去海边看日落呀", @"18:42", @(0x800970)], @[@"s_grp1", @"DYins 交流群", @"新版分组侧轨太丝滑了", @"18:20", @(9007199261256542)], @[@"s_grp2", @"周末胶片摄影局", @"周六下午 3 点老街集合", @"17:55", @(0x8009a0)], @[@"s_sys1", @"系统通知", @"你的作品收到 38 个新赞", @"16:10", @(9007199261256542)]], @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x470, 16);
    if (r193) goto label_0x101958;

label_0x101ab8: ;
    *&local_0x328 = /* weak */ v1;
    *&local_0x320 = /* weak */ r2;
    if (v8 == 2) goto label_0x102b18;
    if (v8 != 1) goto label_0x102bfc;
    r194 = DYMsg(DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 380));
    r195 = DYMsg(r194, @selector(setGlassMode:), 1);
    r196 = DYMsg(r194, @selector(updateWithChats:), r169);
    r197 = DYMsg(r194, @selector(preferredHeight));
    r198 = DYMsg(r194, @selector(setFrame:), CGRectMake(0.0, 220, d2, 380));
    *&local_0x318 = /* weak */ r194;
    r199 = DYMsg(r194, @selector(setOnLongPressChatItem:), &local_0x2f0);
    r200 = DYMsg(r194, @selector(setOnPreferredHeightChanged:), &local_0x2a8);
    r201 = DYMsg(r2, @selector(addSubview:), r194);
    goto label_0x102bec;

label_0x101bd4: ;
    r202 = DYMsg(r1, @selector(messageGroupingEnabled));
    if (!r202) goto label_0x101d88;
    r203 = DYMsg(r1, @selector(messageFilterOrder));

label_0x101c48: ;
    if (0 == 4) goto label_0x102234;
    r204 = DYMsg(r203, @selector(count));
    if (0 >= r204) goto label_0x101c80;
    r205 = DYMsg(r203, @selector(objectAtIndexedSubscript:), 0);
    r206 = DYMsg(r205, @selector(integerValue));
    r207 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 0, v3);
    r208 = DYMsg(r207, @selector(setCapsuleShape:), 1);
    r209 = DYMsg(r207, @selector(setFrame:), CGRectMake(16, DYVal(0x610cb0)[((0 == 0) ? DYVal(8 ) : DYVal(0))], d2, 32));
    r210 = DYMsg(r207, @selector(bounds));
    r211 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, DYVal(0x610cb0)[((0 == 0) ? DYVal(8 ) : DYVal(0))], d2, 32));
    r212 = DYMsg(r1, @selector(messageFilterTitleForTab:), r206);
    r213 = DYMsg(r211, @selector(setText:), r212);
    r214 = DYMsg(r211, @selector(setTextAlignment:), 1);
    r215 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r216 = DYMsg(r211, @selector(setFont:), r215);
    if (!(0 == 0)) goto label_0x101d40;
    r217 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r7, v3, v4, v5);

label_0x101d40: ;
    r218 = DYMsg(r211, @selector(setTextColor:), v2);
    if (!(0 == 0)) goto label_0x101d54;

label_0x101d54: ;
    r219 = DYMsg(r207, @selector(contentView));
    r220 = DYMsg(r219, @selector(addSubview:), r211);
    r221 = DYMsg(r2, @selector(addSubview:), r207);
    goto label_0x101c48;
    r222 = DYMsg(r52, @selector(count));
    r223 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r207, v3);
    r224 = DYMsg(r223, @selector(setFrame:), CGRectMake(14, 62, 8, (22 + 8)));
    r225 = DYMsg(r52, @selector(count));
    if (0 >= r225) goto label_0x102af4;
    r226 = DYMsg(r52, @selector(objectAtIndexedSubscript:), 0);
    r227 = DYMsg(r226, @selector(title));
    r228 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), r227, v3);
    r229 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r228);
    r230 = DYMsg(r229, @selector(setFrame:), CGRectMake(14, (8 + 9), 44, (22 + 8)));
    r231 = DYMsg(r229, @selector(layer));
    r232 = DYMsg(r231, @selector(setCornerRadius:), 22);
    r233 = DYMsg(r229, @selector(setClipsToBounds:), 1);
    r234 = DYMsg(r223, @selector(contentView));
    r235 = DYMsg(r234, @selector(addSubview:), r229);
    r236 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, (8 + 11), 160, 18));
    r237 = DYMsg(r226, @selector(title));
    r238 = DYMsg(r236, @selector(setText:), r237);
    r239 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r237, v3);
    r240 = DYMsg(r236, @selector(setFont:), r239);
    r241 = DYMsg(r236, @selector(setTextColor:), r7);
    r242 = DYMsg(r223, @selector(contentView));
    r243 = DYMsg(r242, @selector(addSubview:), r236);
    r244 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, (8 + 11), 160, 16));
    r245 = DYMsg(r226, @selector(subtitle));
    r246 = DYMsg(r244, @selector(setText:), r245);
    r247 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r245, v3);
    r248 = DYMsg(r244, @selector(setFont:), r247);
    r249 = DYMsg(r244, @selector(setTextColor:), v0);
    r250 = DYMsg(r223, @selector(contentView));
    r251 = DYMsg(r250, @selector(addSubview:), r244);
    r252 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, (8 + 12), 160, 14));
    r253 = DYMsg(r226, @selector(timeText));
    r254 = DYMsg(r252, @selector(setText:), r253);
    r255 = DYMsg(r252, @selector(setTextAlignment:), 2);
    r256 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 2, v3);
    r257 = DYMsg(r252, @selector(setFont:), r256);
    r258 = DYMsg(r252, @selector(setTextColor:), v0);
    r259 = DYMsg(r223, @selector(contentView));
    r260 = DYMsg(r259, @selector(addSubview:), r252);
    r261 = DYMsg(r226, @selector(unreadCount));
    if (r261 < 1) goto label_0x10215c;
    r262 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, (8 + 12), 18, 18));
    r263 = DYMsg(r226, @selector(unreadCount));
    r264 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r265 = DYMsg(r262, @selector(setText:), r264);
    r266 = DYMsg(r262, @selector(setTextAlignment:), 1);
    r267 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r268 = DYMsg(r262, @selector(setFont:), r267);
    r269 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r270 = DYMsg(r262, @selector(setTextColor:), r269);
    r271 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r269, v3, v4, v5);
    r272 = DYMsg(r262, @selector(setBackgroundColor:), r271);
    r273 = DYMsg(r262, @selector(layer));
    r274 = DYMsg(r273, @selector(setCornerRadius:), 9);
    r275 = DYMsg(r262, @selector(setClipsToBounds:), 1);
    r276 = DYMsg(r223, @selector(contentView));
    r277 = DYMsg(r276, @selector(addSubview:), r262);
    r278 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, (8 + 12), 18, 62));
    r279 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r280 = DYMsg(r278, @selector(setBackgroundColor:), r279);
    r281 = DYMsg(r226, @selector(title));
    r282 = DYMsg(r278, @selector(setAccessibilityLabel:), ((r281 == 0) ? DYVal(@"好友会话" ) : DYVal(r281)));
    r283 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), ((r281 == 0) ? DYVal(@"好友会话" ) : DYVal(r281)), v3);
    r284 = DYMsg(r283, @selector(setMinimumPressDuration:), ((r281 == 0) ? DYVal(@"好友会话" ) : DYVal(r281)));
    r285 = DYMsg(r278, @selector(addGestureRecognizer:), r283);
    r286 = DYMsg(r223, @selector(contentView));
    r287 = DYMsg(r286, @selector(addSubview:), r278);
    goto label_0x101e34;
    r288 = DYMsg(r1, @selector(messageSectionOrder));
    r289 = DYMsg(r288, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x3f0, 16);
    if (!r289) goto label_0x102ae4;

label_0x1022d4: ;

label_0x1022d8: ;
    if ((*DYVal(v8)) == (*DYVal(r289))) goto label_0x1022e8;
    r290 = DYCallSDK(objc_enumerationMutation, r288);

label_0x1022e8: ;
    r291 = DYMsg(v8[0], @selector(isEqualToString:), @"special");
    if (!r291) goto label_0x10232c;
    r292 = DYMsg(r1, @selector(specialCareEnabled));
    if ((r292 & 1)) goto label_0x10232c;
    r293 = DYMsg(r1, @selector(specialCareMemberIDs));
    r294 = DYMsg(r293, @selector(count));
    if (((r294 == 0) & 1)) goto label_0x102a58;

label_0x10232c: ;
    r295 = DYMsg(r1, @selector(messageSectionTitleForId:), v8[0]);
    r296 = DYMsg(v8[0], @selector(isEqualToString:), @"friends");
    if (!r296) goto label_0x10284c;
    r297 = DYMsg(r52, @selector(count));
    r298 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), @"friends", v3);
    r299 = DYMsg(r298, @selector(setFrame:), CGRectMake(14, 8, 62, (22 + 8)));
    r300 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 10, 62, 18));
    r301 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (142)");
    r302 = DYMsg(r300, @selector(setText:), r301);
    r303 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r301, v3);
    r304 = DYMsg(r300, @selector(setFont:), r303);
    r305 = DYMsg(r300, @selector(setTextColor:), r7);
    r306 = DYMsg(r298, @selector(contentView));
    r307 = DYMsg(r306, @selector(addSubview:), r300);
    r308 = DYMsg(r52, @selector(count));
    if (0 >= r308) goto label_0x1028c0;
    r309 = DYMsg(r52, @selector(objectAtIndexedSubscript:), 0);
    r310 = DYMsg(r309, @selector(title));
    r311 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), r310, v3);
    r312 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r311);
    r313 = DYMsg(r312, @selector(setFrame:), CGRectMake(14, (34 + 9), 44, 18));
    r314 = DYMsg(r312, @selector(layer));
    r315 = DYMsg(r314, @selector(setCornerRadius:), 22);
    r316 = DYMsg(r312, @selector(setClipsToBounds:), 1);
    r317 = DYMsg(r298, @selector(contentView));
    r318 = DYMsg(r317, @selector(addSubview:), r312);
    r319 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, (34 + 11), 160, 18));
    r320 = DYMsg(r309, @selector(title));
    r321 = DYMsg(r319, @selector(setText:), r320);
    r322 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r320, v3);
    r323 = DYMsg(r319, @selector(setFont:), r322);
    r324 = DYMsg(r319, @selector(setTextColor:), r7);
    r325 = DYMsg(r298, @selector(contentView));
    r326 = DYMsg(r325, @selector(addSubview:), r319);
    r327 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, (34 + 11), 160, 16));
    r328 = DYMsg(r309, @selector(subtitle));
    r329 = DYMsg(r327, @selector(setText:), r328);
    r330 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r328, v3);
    r331 = DYMsg(r327, @selector(setFont:), r330);
    r332 = DYMsg(r327, @selector(setTextColor:), v0);
    r333 = DYMsg(r298, @selector(contentView));
    r334 = DYMsg(r333, @selector(addSubview:), r327);
    r335 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, (34 + 12), 160, 14));
    r336 = DYMsg(r309, @selector(timeText));
    r337 = DYMsg(r335, @selector(setText:), r336);
    r338 = DYMsg(r335, @selector(setTextAlignment:), 2);
    r339 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 2, v3);
    r340 = DYMsg(r335, @selector(setFont:), r339);
    r341 = DYMsg(r335, @selector(setTextColor:), v0);
    r342 = DYMsg(r298, @selector(contentView));
    r343 = DYMsg(r342, @selector(addSubview:), r335);
    r344 = DYMsg(r309, @selector(unreadCount));
    if (r344 < 1) goto label_0x102770;
    r345 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, (34 + 12), 18, 18));
    r346 = DYMsg(r309, @selector(unreadCount));
    r347 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r348 = DYMsg(r345, @selector(setText:), r347);
    r349 = DYMsg(r345, @selector(setTextAlignment:), 1);
    r350 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r351 = DYMsg(r345, @selector(setFont:), r350);
    r352 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r353 = DYMsg(r345, @selector(setTextColor:), r352);
    r354 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r352, v3, v4, v5);
    r355 = DYMsg(r345, @selector(setBackgroundColor:), r354);
    r356 = DYMsg(r345, @selector(layer));
    r357 = DYMsg(r356, @selector(setCornerRadius:), 9);
    r358 = DYMsg(r345, @selector(setClipsToBounds:), 1);
    r359 = DYMsg(r298, @selector(contentView));
    r360 = DYMsg(r359, @selector(addSubview:), r345);
    r361 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, (34 + 12), 18, 62));
    r362 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r363 = DYMsg(r361, @selector(setBackgroundColor:), r362);
    r364 = DYMsg(r309, @selector(title));
    r365 = DYMsg(r361, @selector(setAccessibilityLabel:), ((r364 == 0) ? DYVal(@"好友会话" ) : DYVal(r364)));
    r366 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), ((r364 == 0) ? DYVal(@"好友会话" ) : DYVal(r364)), v3);
    r367 = DYMsg(r366, @selector(setMinimumPressDuration:), ((r364 == 0) ? DYVal(@"好友会话" ) : DYVal(r364)));
    r368 = DYMsg(r361, @selector(addGestureRecognizer:), r366);
    r369 = DYMsg(r298, @selector(contentView));
    r370 = DYMsg(r369, @selector(addSubview:), r361);
    goto label_0x102450;
    r371 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r361, v3);
    r372 = DYMsg(r371, @selector(setFrame:), CGRectMake(14, 0.15, 18, 38));
    r373 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 0.0, 18, 38));
    r374 = DYMsg(r312, @selector(isEqualToString:), @"special");
    if (!r374) goto label_0x1028d8;
    r375 = DYMsg(r1, @selector(specialCareMemberIDs));
    r376 = DYMsg(r375, @selector(count));
    goto label_0x1029bc;

label_0x1028c0: ;
    r377 = DYMsg(r2, @selector(addSubview:), r371);
    goto label_0x102a40;

label_0x1028d8: ;
    r378 = DYMsg(r312, @selector(isEqualToString:), @"groups");
    if (!(r378 & 1)) goto label_0x1028f4;
    goto label_0x1029bc;

label_0x1028f4: ;
    r379 = DYMsg(r312, @selector(isEqualToString:), @"system");
    if (!(r379 & 1)) goto label_0x102910;
    goto label_0x1029bc;

label_0x102910: ;
    r380 = DYMsg(r312, @selector(hasPrefix:), @"custom_");
    if (!r380) goto label_0x1029b8;
    r381 = DYMsg(r1, @selector(customMessageGroups));
    r382 = DYMsg(r381, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x370, 16);
    if (!r382) goto label_0x1029b0;

label_0x102950: ;

label_0x102954: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x102964;
    r383 = DYCallSDK(objc_enumerationMutation, r381);

label_0x102964: ;
    r384 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r385 = DYMsg(r384, @selector(isEqualToString:), r312);
    if (r385) goto label_0x102a74;
    if ((0 + 1) < r382) goto label_0x102954;
    r386 = DYMsg(r381, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x370, 16);
    if (r386) goto label_0x102950;

label_0x1029b0: ;
    goto label_0x1028b8;

label_0x1029b8: ;
    r387 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (%ld)");
    r388 = DYMsg(r373, @selector(setText:), r387);
    r389 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r387, v3);
    r390 = DYMsg(r373, @selector(setFont:), r389);
    r391 = DYMsg(r373, @selector(setTextColor:), r7);
    r392 = DYMsg(r371, @selector(contentView));
    r393 = DYMsg(r392, @selector(addSubview:), r373);
    r394 = DYMsg(r2, @selector(addSubview:), r371);

label_0x102a58: ;
    if ((0 + 1) < r289) goto label_0x1022d8;
    goto label_0x102acc;

label_0x102a74: ;
    r395 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r396 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r397 = DYCallSDK(objc_opt_isKindOfClass, r395, r396, @"members");
    if (!(r397 & 1)) goto label_0x102ac0;
    r398 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r399 = DYMsg(r398, @selector(count));
    goto label_0x102ac4;

label_0x102ac0: ;
    goto label_0x1028b8;

label_0x102acc: ;
    r400 = DYMsg(r288, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x3f0, 16);
    if (r400) goto label_0x1022d4;
    goto label_0x102b10;

label_0x102af4: ;
    r401 = DYMsg(r2, @selector(addSubview:), r223);

label_0x102b10: ;
    goto label_0x102cdc;

label_0x102b18: ;
    r402 = DYMsg(DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 340));
    r403 = DYMsg(r402, @selector(setGlassMode:), 1);
    r404 = DYMsg(r402, @selector(updateWithChats:), r223);
    r405 = DYMsg(r402, @selector(preferredHeight));
    r406 = DYMsg(r402, @selector(setFrame:), CGRectMake(0.0, 240, d2, 340));
    *&local_0x318 = /* weak */ r402;
    r407 = DYMsg(r402, @selector(setOnLongPressChatItem:), &local_0x280);
    r408 = DYMsg(r402, @selector(setOnPreferredHeightChanged:), &local_0x238);
    r409 = DYMsg(r2, @selector(addSubview:), r402);

label_0x102bec: ;
    goto label_0x102ccc;

label_0x102bfc: ;
    r410 = DYMsg(DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 480));
    r411 = DYMsg(r410, @selector(setGlassMode:), 1);
    r412 = DYMsg(r411, @selector(stageCard));
    r413 = DYMsg(r410, @selector(setPreviewHostView:), r412);
    r414 = DYMsg(r410, @selector(setOnLongPressChatItem:), &local_0x210);
    r415 = DYMsg(r410, @selector(updateWithChats:), r223);
    r416 = DYMsg(r410, @selector(preferredHeight));
    r417 = DYMsg(r410, @selector(setFrame:), CGRectMake(0.0, 420, d2, 480));
    r418 = DYMsg(r2, @selector(addSubview:), r410);
    r419 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x1e8, r410);

label_0x102ccc: ;
    r420 = DYMsg(r2, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if (!isLight) goto label_0x102cfc;
    *isLight = (d0 + d1);
    if (stack_chk_guard != isLight) goto label_0x102eb4;
    return r2;

label_0x102d5c: ;
    goto label_0x102d80;
    r421 = DYMsg(r2, @selector(addSubview:), r410);

label_0x102d80: ;
    r422 = DYMsg(r1, @selector(showBoardPiecesCard));
    if (!r422) goto label_0x102dbc;
    r423 = DYMsg(DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 202));
    r424 = DYMsg(r423, @selector(reloadFromConfig));
    r425 = DYMsg(r2, @selector(addSubview:), r423);

label_0x102dbc: ;
    r426 = DYMsg(r1, @selector(showCoupleCard));
    if (!r426) goto label_0x102e70;
    r427 = DYMsg(DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 130));
    r428 = DYMsg(r427, @selector(setCardInstanceId:), @"__dyins_preview_board__");
    r429 = DYMsg(r1, @selector(boardCardStyle));
    r430 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r429);
    r431 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xc0), 1);
    r432 = DYMsg(r427, @selector(setInstanceConfig:), r431);
    r433 = DYMsg(r427, @selector(reloadFromConfig));
    r434 = DYMsg(r427, @selector(preferredHeight));
    r435 = DYMsg(r427, @selector(setFrame:), CGRectMake(0.0, 110, d2, 130));
    r436 = DYMsg(r427, @selector(setCardVisibleOnScreen:), 1);
    r437 = DYMsg(r2, @selector(addSubview:), r427);

label_0x102e70: ;
    r438 = DYMsg(r1, @selector(showCountdownBar));
    if (!r438) goto label_0x1016e4;
    r439 = DYMsg(DYMsg(objc_getClass("TKKSCountdownBarView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 56));
    r440 = DYMsg(r439, @selector(reloadFromConfig));
    r441 = DYMsg(r439, @selector(preferredHeight));
    r442 = DYMsg(r439, @selector(setFrame:), CGRectMake(0.0, 48, d2, 56));
    r443 = DYMsg(r2, @selector(addSubview:), r439);
    goto label_0x1016e0;

label_0x102eb4: ;
    goto label_0x102ec0;
    goto label_0x102ed4;

label_0x102ec0: ;
    goto label_0x102ef4;

label_0x102ed4: ;
    goto label_0x102f04;
    goto label_0x102f2c;
    goto label_0x102f2c;
    goto label_0x102f44;
    goto label_0x102f44;
    goto label_0x102f44;
    goto label_0x102f40;
    goto label_0x102f40;
    goto label_0x102f40;
    goto label_0x102f40;

label_0x102f2c: ;
    goto label_0x102f44;
    goto label_0x102f40;
    goto label_0x102f40;

label_0x102f40: ;

label_0x102f44: ;
    goto label_0x102f58;
    r444 = __Unwind_Resume(&local_0x328);

label_0x100ec4: ;
label_0x100f00: ;
label_0x100f4c: ;
label_0x1010f8: ;
label_0x101270: ;
label_0x101544: ;
label_0x1016e0: ;
label_0x101764: ;
label_0x101860: ;
label_0x101a8c: ;
label_0x101c80: ;
label_0x101d88: ;
label_0x101e34: ;
label_0x10215c: ;
label_0x102234: ;
label_0x102450: ;
label_0x102770: ;
label_0x10284c: ;
label_0x1028b8: ;
label_0x1029bc: ;
label_0x102a40: ;
label_0x102ac4: ;
label_0x102ae4: ;
label_0x102cdc: ;
label_0x102cfc: ;
label_0x102d68: ;
label_0x102ef4: ;
label_0x102f04: ;
label_0x102f58: ;
    return (id)DYVal();
}

// [0x102f5c..0x102fc4]
- (id)previewGlassPill:(CGRect)previewGlassPill alpha:(double)alpha {
    DYVal r1, r2, r3;
    double d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), previewGlassPill, alpha);
    r2 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r3 = DYMsg(r1, @selector(setFrame:), CGRectMake((d9 * 0.5), 0.08, 0.16, d3));
    return r1;
}

// [0x102fc4..0x103038]
- (id)previewLabel:(id)previewLabel font:(id)font color:(id)color frame:(CGRect)frame align:(NSInteger)align {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(previewLabel, font, color, frame));
    r2 = DYMsg(r1, @selector(setText:), previewLabel);
    r3 = DYMsg(r1, @selector(setFont:), font);
    r4 = DYMsg(r1, @selector(setTextColor:), color);
    r5 = DYMsg(r1, @selector(setTextAlignment:), frame);
    return r1;
}

// [0x103038..0x103dc0]
- (id)buildDuoChatPreview:(double)buildDuoChatPreview isLight:(BOOL)isLight outHeight:(double *)outHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114;
    DYVal local_0x100, local_0x140, local_0x1c0, local_0x200, local_0x220, local_0x228, local_0x230, local_0x2b0;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v6, v8;
    double d0 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, outHeight, 560));
    r3 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), @"豆", isLight);
    r4 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), @"我", isLight);
    if (!(buildDuoChatPreview & 1)) goto label_0x103124;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"我", isLight, outHeight, v5);
    goto label_0x103140;

label_0x103124: ;
    r6 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x103140: ;
    r7 = DYMsg(r1, @selector(telegramHeaderColor));
    if (!r7) goto label_0x103168;
    goto label_0x1031a4;
    if (!(buildDuoChatPreview & 1)) goto label_0x103188;
    goto label_0x103194;

label_0x103188: ;

label_0x103194: ;
    r8 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r9 = DYMsg(r1, @selector(telegramSmallTimeColor));
    r10 = DYMsg(r1, @selector(telegramNamePillEnabled));
    if (!r10) goto label_0x1033a0;
    r11 = DYMsg(r1, @selector(telegramSparkEnabled));
    r12 = DYMsg(r1, @selector(telegramNamePillAlpha));
    r13 = DYMsg(self, @selector(previewGlassPill:alpha:), v2, v3);
    r14 = DYMsg(r13, @selector(contentView));
    r15 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r16 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), @"小豆豆豆啊", r15, v0, 0, v6);
    r17 = DYMsg(r14, @selector(addSubview:), r16);
    if (!r11) goto label_0x103380;
    r18 = DYMsg(r13, @selector(contentView));
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, r15);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r16, r15, v0, 0);
    r21 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), @"🔥 71 天", r19, r20, 0, v6);
    r22 = DYMsg(r18, @selector(addSubview:), r21);

label_0x103380: ;
    r23 = DYMsg(r2, @selector(addSubview:), r13);
    *(&local_0x200 + 0x18) = ((d8 + 14) + &local_0x200[0x18]);
    goto label_0x1033b0;
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 54);

label_0x1033b0: ;
    r24 = DYMsg(r1, @selector(telegramRailEnabled));
    if (!r24) goto label_0x1035c0;
    r25 = DYMsg(r1, @selector(telegramRailButtonSize));
    r26 = DYMsg(r1, @selector(telegramRailSide));
    r27 = DYMsg(r1, @selector(telegramRailAlpha));
    r28 = DYMsg(self, @selector(previewGlassPill:alpha:), v2, v3);
    r29 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"chevron.left");
    r30 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r29);
    r31 = DYMsg(r30, @selector(setTintColor:), v0);
    r32 = DYMsg(r30, @selector(setContentMode:), 4);
    r33 = DYMsg(r28, @selector(bounds));
    r34 = DYMsg(r30, @selector(setFrame:), CGRectMake(((52 + -10) - d8), 10, d2, d3));
    r35 = DYMsg(r28, @selector(contentView));
    r36 = DYMsg(r35, @selector(addSubview:), r30);
    r37 = DYMsg(r2, @selector(addSubview:), r28);
    r38 = DYMsg(r1, @selector(telegramRailAlpha));
    r39 = DYMsg(self, @selector(previewGlassPill:alpha:), r28, v3);
    r40 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r3);
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake(5, 5, d2, (d8 + 34)));
    r42 = DYMsg(r40, @selector(layer));
    r43 = DYMsg(r42, @selector(setCornerRadius:), ((d8 + -10) * 0.5));
    r44 = DYMsg(r40, @selector(setClipsToBounds:), 1);
    r45 = DYMsg(r39, @selector(contentView));
    r46 = DYMsg(r45, @selector(addSubview:), r40);
    r47 = DYMsg(r39, @selector(contentView));
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r40, v3);
    r49 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), @"···", r48, v0, 1, v6);
    r50 = DYMsg(r47, @selector(addSubview:), r49);
    r51 = DYMsg(r2, @selector(addSubview:), r39);

label_0x1035c0: ;
    r52 = DYMsg(r1, @selector(telegramBubbleMargin));
    r53 = DYMsg(@[@{@"date1": @"Dec 15 周二", @"date2": @"8:58 晚上", @"me": @(0x0001ef), @"msgs": @[@"今晚去看海边日落吗，风很舒服", @"带上相机顺便拍胶片"], @"time": @"20:58"}, @{@"date1": @"Dec 15 周二", @"date2": @"9:00 晚上", @"me": @(0x0001f0), @"msgs": @[@"好呀，五分钟就下来", @"记得带外套"], @"time": @"21:00"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x2b0, 16);
    if (!r53) goto label_0x103bc4;

label_0x10367c: ;

label_0x103680: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x103698;
    r54 = DYCallSDK(objc_enumerationMutation, @[@{@"date1": @"Dec 15 周二", @"date2": @"8:58 晚上", @"me": @(0x0001ef), @"msgs": @[@"今晚去看海边日落吗，风很舒服", @"带上相机顺便拍胶片"], @"time": @"20:58"}, @{@"date1": @"Dec 15 周二", @"date2": @"9:00 晚上", @"me": @(0x0001f0), @"msgs": @[@"好呀，五分钟就下来", @"记得带外套"], @"time": @"21:00"}]);

label_0x103698: ;
    r55 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"me");
    r56 = DYMsg(r55, @selector(boolValue));
    r57 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (r57 == 1) goto label_0x10375c;
    r58 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (r58 != 2) goto label_0x103768;

label_0x10375c: ;
    r59 = (DYVal(&local_0x140[0x10]))(&local_0x140);

label_0x103768: ;
    r60 = DYMsg(r1, @selector(telegramHideNativeTime));
    if ((r60 & 1)) goto label_0x1037e4;
    r61 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r62 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), @"昨天 20:58", r61, r8, 1, v6);
    r63 = DYMsg(r2, @selector(addSubview:), r62);
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 22);
    r64 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"msgs");
    r65 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x230, 16);
    if (!r65) goto label_0x103b30;

label_0x103830: ;

label_0x103834: ;
    if ((*DYVal(v8)) == (*&local_0x200)) goto label_0x103844;
    r66 = DYCallSDK(objc_enumerationMutation, r64);

label_0x103844: ;
    r67 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r68 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x228, &local_0x220, 1);
    r69 = DYMsg(v8[0], @selector(sizeWithAttributes:), r68);
    r70 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d12 - d8), &local_0x200[0x18], d2, 38));
    r71 = DYMsg(r70, @selector(layer));
    r72 = DYMsg(r71, @selector(setCornerRadius:), 17);
    r73 = DYMsg(r70, @selector(layer));
    r74 = DYMsg(r73, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!(r56 & 1)) goto label_0x103948;
    r75 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), DYVal(kCACornerCurveContinuous), &local_0x220, 1, v5);
    goto label_0x103998;

label_0x103948: ;
    if (!buildDuoChatPreview) goto label_0x103978;
    r76 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x103998;

label_0x103978: ;
    r77 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r78 = DYMsg(r70, @selector(setBackgroundColor:), r77);
    if (!1) goto label_0x1039a4;

label_0x1039a4: ;
    if (!0) goto label_0x1039ac;

label_0x1039ac: ;
    if (!r56) goto label_0x1039d0;
    r79 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x1039d0: ;
    r80 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), v8[0], r67, v4, 0, v6);
    r81 = DYMsg(r70, @selector(addSubview:), r80);
    if (!r56) goto label_0x103a10;

label_0x103a10: ;
    r82 = DYMsg(r2, @selector(addSubview:), r70);
    r83 = DYMsg(r1, @selector(telegramSmallTimeEnabled));
    if (!r83) goto label_0x103af0;
    r84 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"time");
    r85 = DYMsg(r1, @selector(telegramSmallTimeFontSize));
    r86 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @"time", v3);
    r87 = DYMsg(r1, @selector(telegramSmallTimeFontSize));
    r88 = DYMsg(r1, @selector(telegramSmallTimeFontSize));
    r89 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), r84, r86, ((r9 == 0) ? DYVal(r8 ) : DYVal(r9)), ((r56 != 0) ? DYVal(2 ) : DYVal(0)), v6);
    r90 = DYMsg(r2, @selector(addSubview:), r89);

label_0x103af0: ;
    r91 = DYMsg(r1, @selector(telegramMessageSpacing));
    *(&local_0x200 + 0x18) = ((d0 + 46) + &local_0x200[0x18]);
    if ((0 + 1) < r65) goto label_0x103834;
    r92 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x230, 16);
    if (r92) goto label_0x103830;
    r93 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (!r93) goto label_0x103b48;
    r94 = DYMsg(r1, @selector(telegramAvatarAlign));
    if (r94 != 3) goto label_0x103b54;

label_0x103b48: ;
    r95 = (DYVal(&local_0x140[0x10]))(&local_0x140);
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 12);
    if ((0 + 1) < r53) goto label_0x103680;
    r96 = DYMsg(@[@{@"date1": @"Dec 15 周二", @"date2": @"8:58 晚上", @"me": @(0x0001ef), @"msgs": @[@"今晚去看海边日落吗，风很舒服", @"带上相机顺便拍胶片"], @"time": @"20:58"}, @{@"date1": @"Dec 15 周二", @"date2": @"9:00 晚上", @"me": @(0x0001f0), @"msgs": @[@"好呀，五分钟就下来", @"记得带外套"], @"time": @"21:00"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x2b0, 16);
    if (r96) goto label_0x10367c;

label_0x103bc4: ;
    r97 = DYMsg(r1, @selector(telegramNamePillAlpha));
    r98 = DYMsg(self, @selector(previewGlassPill:alpha:), v2, v3);
    r99 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r4);
    r100 = DYMsg(r99, @selector(setFrame:), CGRectMake(8, 8, 30, 30));
    r101 = DYMsg(r99, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerRadius:), 15);
    r103 = DYMsg(r99, @selector(setClipsToBounds:), 1);
    r104 = DYMsg(r98, @selector(contentView));
    r105 = DYMsg(r104, @selector(addSubview:), r99);
    r106 = DYMsg(r98, @selector(contentView));
    r107 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r99, v3);
    r108 = DYMsg(self, @selector(previewLabel:font:color:frame:align:), @"发送消息...", r107, r8, 0, v6);
    r109 = DYMsg(r106, @selector(addSubview:), r108);
    r110 = DYMsg(r2, @selector(addSubview:), r98);
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 64);
    r111 = DYMsg(r2, @selector(setFrame:), CGRectMake(0.0, 0.0, 160, (&local_0x200[0x18] + 64)));
    if (!isLight) goto label_0x103d10;
    *isLight = &local_0x200[0x18];
    r112 = __Block_object_dispose(&local_0x200, 8, r98, r107);
    if (stack_chk_guard != &local_0x200) goto label_0x103d4c;
    return r2;

label_0x103d4c: ;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103db4;
    goto label_0x103dbc;

label_0x103db4: ;
    r113 = __Block_object_dispose(&local_0x200, 8);
    r114 = __Unwind_Resume(v0, 8);

label_0x103168: ;
label_0x1031a4: ;
label_0x1033a0: ;
label_0x1037e4: ;
label_0x103998: ;
label_0x103b30: ;
label_0x103b54: ;
label_0x103d10: ;
label_0x103dbc: ;
    return (id)DYVal();
}

// [0x103dc0..0x10690c] // Keys: DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear
- (id)buildFullChatPagePreviewForStyle:(NSInteger)buildFullChatPagePreviewForStyle refW:(double)refW isLight:(BOOL)isLight outHeight:(double *)outHeight {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464;
    DYVal r465, r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480;
    DYVal r481, r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495, r496;
    DYVal r497, r498, r499, r500, r501, r502, r503, r504, r505, r506, r507, r508, r509, r510, r511, r512;
    DYVal local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x280, local_0x300, local_0x308, local_0x310, local_0x390, local_0x3b0, local_0x3b8, local_0x3c0;
    DYVal stack_chk_guard, v0, v10, v2, v3, v4, v5, v8, v9;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (buildFullChatPagePreviewForStyle != 2) goto label_0x103e10;
    r1 = DYMsg(self, @selector(buildDuoChatPreview:isLight:outHeight:), refW, isLight, isLight);
    goto label_0x1068f0;

label_0x103e10: ;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 560));
    r4 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), @"豆", v3);
    r5 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), @"我", v3);
    r6 = DYMsg(DYMsg(objc_getClass("TKKSChatEditorialNavBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 8, d2, 46));
    r7 = DYMsg(r6, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(r6, @selector(updateWithTitle:subtitle:streakDays:streakIcon:unreadCount:avatarImage:avatarURL:isOnline:showCallButton:), @"小豆豆豆啊", 0, 128, 0, 11, r4, 257, v9, v10);
    r9 = DYMsg(r6, @selector(setLightBackdrop:backdropLuminance:), v3, 0);
    r10 = DYMsg(r6, @selector(refreshAppearance));
    r11 = DYMsg(r6, @selector(setNeedsLayout));
    r12 = DYMsg(r6, @selector(layoutIfNeeded));
    r13 = DYMsg(r3, @selector(addSubview:), r6);
    if (!(v3 & 1)) goto label_0x103fac;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r6, 0, 128, 0);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r6, 0, 128, 0);
    goto label_0x103fe8;

label_0x103fac: ;
    r16 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r18 = hook_or_fn_0x113ba8(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear");
    r19 = hook_or_fn_0x113ba8(@"DYInsChatPanelGlass", @"DYInsChatPanelGlassClear");
    r20 = DYMsg(r2, @selector(chatTimelineNicknameColor));
    r21 = DYMsg(r2, @selector(chatHidePushGuide));
    if (!(r21 & 1)) goto label_0x10406c;
    goto label_0x104220;

label_0x10406c: ;
    r22 = DYMsg(DYMsg(v9[0xff0], @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(14, 62, (d9 + -28), d3));
    r24 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d9 + -118), d3));
    r25 = DYMsg(r24, @selector(setText:), @"开启消息通知，不错过好友新消息");
    r26 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"开启消息通知，不错过好友新消息", v3);
    r27 = DYMsg(r24, @selector(setFont:), r26);
    r28 = DYMsg(r24, @selector(setTextColor:), r16);
    r29 = DYMsg(r22, @selector(contentView));
    r30 = DYMsg(r29, @selector(addSubview:), r24);
    r31 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d9 + -96), 6, 56, 22));
    r32 = DYMsg(r31, @selector(setText:), @"去开启");
    r33 = DYMsg(r31, @selector(setTextAlignment:), 1);
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r35 = DYMsg(r31, @selector(setFont:), r34);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r37 = DYMsg(r31, @selector(setTextColor:), r36);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r36, v3, v4, v5);
    r39 = DYMsg(r31, @selector(setBackgroundColor:), r38);
    r40 = DYMsg(r31, @selector(layer));
    r41 = DYMsg(r40, @selector(setCornerRadius:), 11);
    r42 = DYMsg(r31, @selector(setClipsToBounds:), 1);
    r43 = DYMsg(r22, @selector(contentView));
    r44 = DYMsg(r43, @selector(addSubview:), r31);
    r45 = DYMsg(r3, @selector(addSubview:), r22);

label_0x104220: ;
    if (!v2) goto label_0x104774;
    r46 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 14));
    r47 = DYMsg(r46, @selector(setText:), @"今天 17:02");
    r48 = DYMsg(r46, @selector(setTextAlignment:), 1);
    r49 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 1, v3);
    r50 = DYMsg(r46, @selector(setFont:), r49);
    r51 = DYMsg(r46, @selector(setTextColor:), r17);
    r52 = DYMsg(r3, @selector(addSubview:), r46);
    r53 = DYMsg(@[@{@"me": @(0x0001ef), @"text": @"今晚去看海边日落吗？"}, @{@"me": @(0x0001f0), @"text": @"好呀，带上相机顺便拍胶片"}, @{@"me": @(0x0001ef), @"text": @"那我楼下等你，慢慢来"}, @{@"me": @(0x0001f0), @"text": @"五分钟就下来，记得带外套"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x310, 16);
    if (!r53) goto label_0x104760;

label_0x104394: ;
    if ((*DYVal(v8)) == DYVal(UIFontWeightMedium)) goto label_0x1043b0;
    r54 = DYCallSDK(objc_enumerationMutation, @[@{@"me": @(0x0001ef), @"text": @"今晚去看海边日落吗？"}, @{@"me": @(0x0001f0), @"text": @"好呀，带上相机顺便拍胶片"}, @{@"me": @(0x0001ef), @"text": @"那我楼下等你，慢慢来"}, @{@"me": @(0x0001f0), @"text": @"五分钟就下来，记得带外套"}]);

label_0x1043b0: ;
    r55 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"me");
    r56 = DYMsg(r55, @selector(boolValue));
    r57 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"text");
    r58 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"text", v3);
    r59 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x308, &local_0x300, 1);
    r60 = DYMsg(r57, @selector(sizeWithAttributes:), r59);
    r61 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), ((r56 != 0) ? v9 : @selector(iconOnlyMode)));
    r62 = DYMsg(r61, @selector(setFrame:), CGRectMake(2, (d8 + 2), d2, d3));
    r63 = DYMsg(r61, @selector(layer));
    r64 = DYMsg(r63, @selector(setCornerRadius:), 17);
    r65 = DYMsg(r61, @selector(setClipsToBounds:), 1);
    r66 = DYMsg(r61, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderWidth:), 1);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, &local_0x300);
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(r61, @selector(layer));
    r71 = DYMsg(r70, @selector(setBorderColor:), r69);
    r72 = DYMsg(r3, @selector(addSubview:), r61);
    r73 = DYMsg(r61, @selector(frame));
    if (!r56) goto label_0x104524;
    r74 = DYCallSDK(CGRectGetMinX, r73, r61, &local_0x300);
    goto label_0x104530;

label_0x104524: ;
    r75 = DYCallSDK(CGRectGetMaxX);

label_0x104530: ;
    if (!r18) goto label_0x1045e4;
    r76 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r77 = DYMsg(r76, @selector(setPrefersClearGlass:), (r18 == 2));
    r78 = DYMsg(r76, @selector(setFrame:), CGRectMake(16, d1, d2, 38));
    if (!r56) goto label_0x1045a4;
    if (r18 == 2) goto label_0x1045a4;
    r79 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (r18 == 2), v3, v4, v5);
    r80 = DYMsg(r76, @selector(setGlassTintColor:), r79);
    r81 = DYMsg(r76, @selector(refreshGlassAppearance));
    r82 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d14 + -24), 38));
    r83 = DYMsg(r82, @selector(setText:), r57);
    r84 = DYMsg(r82, @selector(setFont:), r58);
    r85 = DYMsg(r82, @selector(setTextColor:), r16);
    r86 = DYMsg(r76, @selector(contentView));
    r87 = DYMsg(r86, @selector(addSubview:), r82);
    goto label_0x104718;
    r88 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d14 + -24), 38));
    r89 = DYMsg(r88, @selector(layer));
    r90 = DYMsg(r89, @selector(setCornerRadius:), 16);
    r91 = DYMsg(r88, @selector(layer));
    r92 = DYMsg(r91, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!r56) goto label_0x104658;
    r93 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), DYVal(kCACornerCurveContinuous), v3, v4, v5);
    goto label_0x1046a0;

label_0x104658: ;
    if (!v3) goto label_0x104684;
    r94 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x1046a0;

label_0x104684: ;
    r95 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r96 = DYMsg(r88, @selector(setBackgroundColor:), r95);
    if (!1) goto label_0x1046ac;

label_0x1046ac: ;
    if (!0) goto label_0x1046b4;

label_0x1046b4: ;
    if (!r56) goto label_0x1046c0;
    r97 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d14 + -24), 38));
    r98 = DYMsg(r97, @selector(setText:), r57);
    r99 = DYMsg(r97, @selector(setFont:), r58);
    if (!r56) goto label_0x104700;
    r100 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x104700: ;
    r101 = DYMsg(r97, @selector(setTextColor:), v2);
    if (!r56) goto label_0x104710;
    r102 = DYMsg(r88, @selector(addSubview:), r97);
    r103 = DYMsg(r3, @selector(addSubview:), r88);
    if ((0 + 1) < r53) goto label_0x104398;
    r104 = DYMsg(@[@{@"me": @(0x0001ef), @"text": @"今晚去看海边日落吗？"}, @{@"me": @(0x0001f0), @"text": @"好呀，带上相机顺便拍胶片"}, @{@"me": @(0x0001ef), @"text": @"那我楼下等你，慢慢来"}, @{@"me": @(0x0001f0), @"text": @"五分钟就下来，记得带外套"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x310, 16);
    if (r104) goto label_0x104394;
    goto label_0x105098;

label_0x104774: ;
    r105 = DYMsg(r3, @selector(chatTimelineSide));
    r106 = DYMsg(@[@{@"me": @(0x0001ef), @"name": @"小豆豆豆啊", @"text": @"今晚去看海边日落吗，风很舒服", @"time": @"17:02"}, @{@"me": @(0x0001f0), @"name": @"我", @"text": @"好呀，带上相机顺便拍胶片", @"time": @"17:03"}, @{@"me": @(0x0001ef), @"name": @"小豆豆豆啊", @"text": @"那我楼下等你，不用着急", @"time": @"17:04"}, @{@"me": @(0x0001f0), @"name": @"我", @"text": @"五分钟就下来，记得带外套", @"time": @"17:06"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x3c0, 16);
    if (!r106) goto label_0x104f1c;

label_0x1048d8: ;
    if ((*DYVal(v8)) == DYVal(NSFontAttributeName)) goto label_0x1048f8;
    r107 = DYCallSDK(objc_enumerationMutation, @[@{@"me": @(0x0001ef), @"name": @"小豆豆豆啊", @"text": @"今晚去看海边日落吗，风很舒服", @"time": @"17:02"}, @{@"me": @(0x0001f0), @"name": @"我", @"text": @"好呀，带上相机顺便拍胶片", @"time": @"17:03"}, @{@"me": @(0x0001ef), @"name": @"小豆豆豆啊", @"text": @"那我楼下等你，不用着急", @"time": @"17:04"}, @{@"me": @(0x0001f0), @"name": @"我", @"text": @"五分钟就下来，记得带外套", @"time": @"17:06"}]);

label_0x1048f8: ;
    r108 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"me");
    r109 = DYMsg(r108, @selector(boolValue));
    r110 = DYMsg(DYMsg((0 + 1)[0xbf8], @selector(alloc)), @selector(initWithFrame:), CGRectMake(2, d1, d2, 14));
    r111 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"time");
    r112 = DYMsg(r110, @selector(setText:), r111);
    r113 = DYMsg(r110, @selector(setTextAlignment:), ((r105 == 1) ? DYVal(0 ) : DYVal(2)));
    r114 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((r105 == 1) ? DYVal(0 ) : DYVal(2)), v3);
    r115 = DYMsg(r110, @selector(setFont:), r114);
    if (!v3) goto label_0x1049b8;
    r116 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r114, v3, v4, v5);
    goto label_0x1049d0;

label_0x1049b8: ;
    r117 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r118 = DYMsg(r110, @selector(setTextColor:), r117);
    r119 = DYMsg(r3, @selector(addSubview:), r110);
    r120 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(5.5, (d11 + 5.5), 7, 7));
    r121 = DYMsg(r120, @selector(layer));
    r122 = DYMsg(r121, @selector(setCornerRadius:), 3.5);
    r123 = DYMsg(r120, @selector(layer));
    r124 = DYMsg(r123, @selector(setBorderWidth:), 1.5);
    r125 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r110, v3);
    r126 = DYMsg(r125, @selector(CGColor));
    r127 = DYMsg(r120, @selector(layer));
    r128 = DYMsg(r127, @selector(setBorderColor:), r126);
    if (!r109) goto label_0x104a90;
    goto label_0x104aa4;

label_0x104a90: ;

label_0x104aa4: ;
    r129 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r130 = DYMsg(r120, @selector(setBackgroundColor:), r129);
    r131 = DYMsg(r3, @selector(addSubview:), r120);
    r132 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, 15));
    r133 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r134 = DYMsg(r132, @selector(setText:), r133);
    r135 = DYMsg(r132, @selector(setTextAlignment:), ((r105 == 1) ? DYVal(2 ) : DYVal(0)));
    r136 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r105 == 1) ? DYVal(2 ) : DYVal(0)), v3);
    r137 = DYMsg(r132, @selector(setFont:), r136);
    if (!r20) goto label_0x104b3c;
    r138 = DYMsg(r132, @selector(setTextColor:), r20);
    goto label_0x104be8;
    if (!v3) goto label_0x104b78;
    if (!r109) goto label_0x104ba0;
    r139 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r20, v3, v4, v5);
    goto label_0x104bcc;

label_0x104b78: ;
    r140 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r141 = DYMsg(r132, @selector(setTextColor:), r140);
    goto label_0x104be4;

label_0x104ba0: ;
    r142 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x104bcc: ;
    r143 = DYMsg(r132, @selector(setTextColor:), v2);
    if (!(r109 & 1)) goto label_0x104be0;
    goto label_0x104be4;

label_0x104be0: ;

label_0x104be4: ;
    r144 = DYMsg(r3, @selector(addSubview:), r132);
    r145 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"text");
    r146 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"text", v3);
    r147 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3b8, &local_0x3b0, 1);
    r148 = DYMsg(r145, @selector(sizeWithAttributes:), r147);
    if (!r18) goto label_0x104d5c;
    r149 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r147, &local_0x3b0);
    r150 = DYMsg(r149, @selector(setPrefersClearGlass:), (r18 == 2));
    r151 = DYMsg(r149, @selector(setFrame:), CGRectMake(18, (d11 + 18), d2, 36));
    if (!r109) goto label_0x104d14;
    if (r18 == 2) goto label_0x104d14;
    r152 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (r18 == 2), &local_0x3b0, 1, v5);
    r153 = DYMsg(r149, @selector(setGlassTintColor:), r152);
    r154 = DYMsg(r149, @selector(refreshGlassAppearance));
    r155 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d8 + -24), 36));
    r156 = DYMsg(r155, @selector(setText:), r145);
    r157 = DYMsg(r155, @selector(setFont:), r146);
    r158 = DYMsg(r155, @selector(setTextColor:), r16);
    r159 = DYMsg(r149, @selector(contentView));
    r160 = DYMsg(r159, @selector(addSubview:), r155);
    goto label_0x104ebc;
    r161 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, (d11 + 18), (d8 + -24), 36));
    r162 = DYMsg(r161, @selector(layer));
    r163 = DYMsg(r162, @selector(setCornerRadius:), 15);
    r164 = DYMsg(r161, @selector(layer));
    r165 = DYMsg(r164, @selector(setCornerCurve:), (*DYVal(r97)));
    if (!r159) goto label_0x104df0;
    r166 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (*DYVal(r97)), &local_0x3b0, 1, v5);
    goto label_0x104e48;

label_0x104df0: ;
    if (!v3) goto label_0x104e20;
    r167 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x104e48;

label_0x104e20: ;
    r168 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r169 = DYMsg(r161, @selector(setBackgroundColor:), r168);
    if (!1) goto label_0x104e54;

label_0x104e54: ;
    if (!0) goto label_0x104e5c;

label_0x104e5c: ;
    if (!r159) goto label_0x104e68;
    r170 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (d8 + -24), 36));
    r171 = DYMsg(r170, @selector(setText:), r145);
    r172 = DYMsg(r170, @selector(setFont:), r146);
    if (!r159) goto label_0x104ea8;
    r173 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r174 = DYMsg(r170, @selector(setTextColor:), r173);
    if (!r159) goto label_0x104eb4;
    r175 = DYMsg(r161, @selector(addSubview:), r170);

label_0x104ebc: ;
    r176 = DYMsg(r3, @selector(addSubview:), r161);
    if ((0 + 1) < r106) goto label_0x1048dc;
    r177 = DYMsg(@[@{@"me": @(0x0001ef), @"name": @"小豆豆豆啊", @"text": @"今晚去看海边日落吗，风很舒服", @"time": @"17:02"}, @{@"me": @(0x0001f0), @"name": @"我", @"text": @"好呀，带上相机顺便拍胶片", @"time": @"17:03"}, @{@"me": @(0x0001ef), @"name": @"小豆豆豆啊", @"text": @"那我楼下等你，不用着急", @"time": @"17:04"}, @{@"me": @(0x0001f0), @"name": @"我", @"text": @"五分钟就下来，记得带外套", @"time": @"17:06"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x3c0, 16);
    if (r177) goto label_0x1048d8;

label_0x104f1c: ;
    r178 = DYMsg(@selector(iconOnlyMode), @selector(chatShowTimelineAxisLine));
    if (!r178) goto label_0x10508c;
    r179 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d11 - d1) + -4), d1, 1, d3));
    r180 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r181 = DYMsg(r179, @selector(setBackgroundColor:), r180);
    r182 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r183 = DYMsg(r179, @selector(bounds));
    r184 = DYMsg(r182, @selector(setFrame:), CGRectMake(0.12, 0.34, 0.26, d3));
    r185 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r186 = DYMsg(r185, @selector(CGColor));
    r187 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r188 = DYMsg(r187, @selector(CGColor));
    r189 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r190 = DYMsg(r189, @selector(CGColor));
    r191 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r192 = DYMsg(r191, @selector(CGColor));
    r193 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x390, 4);
    r194 = DYMsg(r182, @selector(setColors:), r193);
    r195 = DYMsg(r182, @selector(setLocations:), @[@(0.0), @(0.08), @(0.92), @(1.0)]);
    r196 = DYMsg(r179, @selector(layer));
    r197 = DYMsg(r196, @selector(setMask:), r182);
    r198 = DYMsg(r3, @selector(insertSubview:atIndex:), r179, 0);

label_0x10508c: ;

label_0x105098: ;
    r199 = DYMsg(@selector(iconOnlyMode), @selector(chatHideQuickActionBar));
    if ((r199 & 1)) goto label_0x105298;
    r200 = DYMsg(@[@"打招呼", @"比心", @"赞", @"社死"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x280, 16);
    if (!r200) goto label_0x10528c;

label_0x105104: ;

label_0x105108: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x105118;
    r201 = DYCallSDK(objc_enumerationMutation, @[@"打招呼", @"比心", @"赞", @"社死"]);

label_0x105118: ;
    r202 = DYMsg(@selector(iconOnlyMode), @selector(chatQuickActionGlassEnabled));
    if (!r202) goto label_0x1051b0;
    r203 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r204 = DYMsg(r203, @selector(setCapsuleShape:), 1);
    r205 = DYMsg(r203, @selector(setFrame:), CGRectMake(13, d1, 68, 26));
    r206 = DYMsg(r203, @selector(bounds));
    r207 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, d1, 68, 26));
    r208 = DYMsg(r207, @selector(setText:), v8[0]);
    r209 = DYMsg(r207, @selector(setTextAlignment:), 1);
    r210 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r211 = DYMsg(r207, @selector(setFont:), r210);
    r212 = DYMsg(r207, @selector(setTextColor:), r16);
    r213 = DYMsg(r203, @selector(contentView));
    r214 = DYMsg(r213, @selector(addSubview:), r207);
    goto label_0x10525c;
    r215 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, d1, 68, 26));
    if (!v3) goto label_0x1051dc;
    goto label_0x1051e4;

label_0x1051dc: ;

label_0x1051e4: ;
    r216 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r217 = DYMsg(r215, @selector(setBackgroundColor:), r216);
    r218 = DYMsg(r215, @selector(layer));
    r219 = DYMsg(r218, @selector(setCornerRadius:), 13);
    r220 = DYMsg(r215, @selector(bounds));
    r221 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, d1, d2, d3));
    r222 = DYMsg(r221, @selector(setText:), @selector(iconOnlyMode));
    r223 = DYMsg(r221, @selector(setTextAlignment:), 1);
    r224 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r225 = DYMsg(r221, @selector(setFont:), r224);
    r226 = DYMsg(r221, @selector(setTextColor:), r16);
    r227 = DYMsg(r215, @selector(addSubview:), r221);

label_0x10525c: ;
    r228 = DYMsg(r3, @selector(addSubview:), r215);
    if ((0 + 1) < r200) goto label_0x105108;
    r229 = DYMsg(@[@"打招呼", @"比心", @"赞", @"社死"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x280, 16);
    if (r229) goto label_0x105104;

label_0x105298: ;
    if (!(v3 & 1)) goto label_0x1052d8;
    r230 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x1052f0;

label_0x1052d8: ;
    r231 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x1052f0: ;
    r232 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r233 = DYMsg(@selector(iconOnlyMode), @selector(chatInputBarStyle));
    r234 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 5, v3);
    r235 = DYMsg(r234, @selector(setCapsuleShape:), 1);
    if (r233 != 1) goto label_0x1057f0;
    r236 = DYMsg(r234, @selector(setFrame:), CGRectMake(10, d1, d2, d3));
    r237 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"camera.fill", r232);
    r238 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r237);
    r239 = DYMsg(r238, @selector(setTintColor:), v0);
    r240 = DYMsg(r238, @selector(setContentMode:), 4);
    r241 = DYMsg(r234, @selector(bounds));
    r242 = DYMsg(r238, @selector(setFrame:), CGRectMake(10, d1, d2, d3));
    r243 = DYMsg(r234, @selector(contentView));
    r244 = DYMsg(r243, @selector(addSubview:), r238);
    r245 = DYMsg(r3, @selector(addSubview:), r234);
    r246 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r234, r232);
    r247 = DYMsg(r246, @selector(setCapsuleShape:), 1);
    r248 = DYMsg(r246, @selector(setFrame:), CGRectMake(((d1 + -10) + -44), -44, d2, d3));
    r249 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r250 = DYMsg(r246, @selector(bounds));
    r251 = DYMsg(r249, @selector(setFrame:), CGRectMake(((d1 + -10) + -44), -44, d2, d3));
    r252 = DYMsg(self, @selector(chatPreviewPanelMode));
    r253 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r252 == 1) ? DYVal(@"xmark" ) : DYVal(@"plus")), r232);
    r254 = DYMsg(r249, @selector(setImage:forState:), r253, 0);
    r255 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r255 != 1) goto label_0x10548c;
    r256 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r253, 0, v4, v5);
    r257 = DYMsg(r249, @selector(setTintColor:), r256);
    if (r255 != 1) goto label_0x1054a0;

label_0x1054a0: ;
    r258 = DYMsg(r249, @selector(addTarget:action:forControlEvents:), self, @selector(handlePreviewPlusTap), 64);
    r259 = DYMsg(r246, @selector(contentView));
    r260 = DYMsg(r259, @selector(addSubview:), r249);
    r261 = DYMsg(r3, @selector(addSubview:), r246);
    r262 = DYMsg(r234, @selector(frame));
    r263 = DYCallSDK(CGRectGetMaxX, r262, r246, @selector(handlePreviewPlusTap));
    r264 = DYMsg(r246, @selector(frame));
    r265 = DYCallSDK(CGRectGetMinX, r264, r246, @selector(handlePreviewPlusTap));
    r266 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r246, @selector(handlePreviewPlusTap));
    r267 = DYMsg(r266, @selector(setCapsuleShape:), 1);
    r268 = DYMsg(@selector(iconOnlyMode), @selector(chatInputMarqueeEnabled));
    if ((r268 & 1)) goto label_0x105520;
    r269 = DYMsg(@selector(iconOnlyMode), @selector(chatInputGlowEnabled));

label_0x105520: ;
    r270 = DYMsg(r266, @selector(setOrbitalRimEnabled:), r269);
    r271 = DYMsg(r266, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r272 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r5);
    r273 = DYMsg(r272, @selector(setFrame:), CGRectMake(7, 8, 28, 28));
    r274 = DYMsg(r272, @selector(layer));
    r275 = DYMsg(r274, @selector(setCornerRadius:), 14);
    r276 = DYMsg(r272, @selector(setClipsToBounds:), 1);
    r277 = DYMsg(r272, @selector(layer));
    r278 = DYMsg(r277, @selector(setBorderWidth:), 1.2);
    r279 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r280 = DYMsg(r279, @selector(CGColor));
    r281 = DYMsg(r272, @selector(layer));
    r282 = DYMsg(r281, @selector(setBorderColor:), r280);
    r283 = DYMsg(r266, @selector(contentView));
    r284 = DYMsg(r283, @selector(addSubview:), r272);
    r285 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(42, 0.0, (d8 + -102), 28));
    r286 = DYMsg(r285, @selector(setText:), @"发送消息...");
    r287 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"发送消息...", v3);
    r288 = DYMsg(r285, @selector(setFont:), r287);
    r289 = DYMsg(r285, @selector(setTextColor:), r287);
    r290 = DYMsg(r266, @selector(contentView));
    r291 = DYMsg(r290, @selector(addSubview:), r285);
    r292 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"waveform", r93);
    r293 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r292);
    r294 = DYMsg(r293, @selector(setTintColor:), r100);
    r295 = DYMsg(r293, @selector(setContentMode:), 4);
    r296 = DYMsg(r293, @selector(setFrame:), CGRectMake((d8 + -60), 0.0, 26, 28));
    r297 = DYMsg(r266, @selector(contentView));
    r298 = DYMsg(r297, @selector(addSubview:), r293);
    r299 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r300 = DYMsg(r299, @selector(setFrame:), CGRectMake((d8 + -34), 0.0, 30, 28));
    r301 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"face.smiling", r93);
    r302 = DYMsg(r299, @selector(setImage:forState:), r301, 0);
    r303 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r303 != 2) goto label_0x10577c;
    r304 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r301, 0, v4, v5);

label_0x10577c: ;
    r305 = DYMsg(r299, @selector(setTintColor:), r304);
    if (r303 != 2) goto label_0x105790;

label_0x105790: ;
    r306 = DYMsg(r299, @selector(addTarget:action:forControlEvents:), self, @selector(handlePreviewEmojiTap), 64);
    r307 = DYMsg(r266, @selector(contentView));
    r308 = DYMsg(r307, @selector(addSubview:), r299);
    r309 = DYMsg(r3, @selector(addSubview:), r266);
    goto label_0x105ae0;

label_0x1057f0: ;
    r310 = DYMsg(r299, @selector(chatInputMarqueeEnabled));
    if (!(r310 & 1)) goto label_0x105804;
    goto label_0x105810;

label_0x105804: ;
    r311 = DYMsg(r299, @selector(chatInputGlowEnabled));

label_0x105810: ;
    r312 = DYMsg(r234, @selector(setOrbitalRimEnabled:), v2);
    r313 = DYMsg(r234, @selector(setFrame:), CGRectMake(10, d1, (d1 + -20), d3));
    r314 = DYMsg(r246[0xce8], @selector(systemImageNamed:withConfiguration:), @"camera.fill", r93);
    r315 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r314);
    r316 = DYMsg(r315, @selector(setTintColor:), r266);
    r317 = DYMsg(r315, @selector(setContentMode:), 4);
    r318 = DYMsg(r315, @selector(setFrame:), CGRectMake(8, 0.0, (d1 + -20), d3));
    r319 = DYMsg(r234, @selector(contentView));
    r320 = DYMsg(r319, @selector(addSubview:), r315);
    r321 = DYMsg(r234, @selector(bounds));
    r322 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(-116, 0.0, ((d1 + -20) + -116), d3));
    r323 = DYMsg(r322, @selector(setText:), @"发送消息...");
    r324 = DYMsg(r272[0xc20], @selector(systemFontOfSize:weight:), @"发送消息...", r93);
    r325 = DYMsg(r322, @selector(setFont:), r324);
    r326 = DYMsg(r322, @selector(setTextColor:), r324);
    r327 = DYMsg(r234, @selector(contentView));
    r328 = DYMsg(r327, @selector(addSubview:), r322);
    r329 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r330 = DYMsg(r234, @selector(bounds));
    r331 = DYMsg(r329, @selector(setFrame:), CGRectMake((((d1 + -20) + -116) + -70), 0.0, ((d1 + -20) + -116), d3));
    r332 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"face.smiling", r93);
    r333 = DYMsg(r329, @selector(setImage:forState:), r332, 0);
    r334 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r334 != 2) goto label_0x1059ac;
    r335 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r332, 0, v4, v5);
    r336 = DYMsg(r329, @selector(setTintColor:), r335);
    if (r334 != 2) goto label_0x1059c0;

label_0x1059c0: ;
    r337 = DYMsg(r329, @selector(addTarget:action:forControlEvents:), self, @selector(handlePreviewEmojiTap), 64);
    r338 = DYMsg(r234, @selector(contentView));
    r339 = DYMsg(r338, @selector(addSubview:), r329);
    r340 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r341 = DYMsg(r234, @selector(bounds));
    r342 = DYMsg(r340, @selector(setFrame:), CGRectMake((d2 + -38), 0.0, 32, 44));
    r343 = DYMsg(self, @selector(chatPreviewPanelMode));
    r344 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r343 == 1) ? DYVal(@"xmark.circle.fill" ) : DYVal(@"plus.circle")), r93);
    r345 = DYMsg(r340, @selector(setImage:forState:), r344, 0);
    r346 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r346 != 1) goto label_0x105a90;
    r347 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r344, 0, 64, v5);
    r348 = DYMsg(r340, @selector(setTintColor:), r347);
    if (r346 != 1) goto label_0x105aa8;

label_0x105aa8: ;
    r349 = DYMsg(r340, @selector(addTarget:action:forControlEvents:), self, @selector(handlePreviewPlusTap), 64);
    r350 = DYMsg(r234, @selector(contentView));
    r351 = DYMsg(r350, @selector(addSubview:), r340);
    r352 = DYMsg(r3, @selector(addSubview:), r234);
    r353 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r353 == 1) goto label_0x105b1c;
    r354 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r354 != 2) goto label_0x105bf4;

label_0x105b1c: ;
    if (!r19) goto label_0x105bb8;
    r355 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r356 = DYMsg(r355, @selector(setPrefersClearGlass:), (r19 == 2));
    r357 = DYMsg(r355, @selector(setFrame:), CGRectMake(8, DYVal(0x610cd0)[((r19 == 2) ? DYVal(8 ) : DYVal(0))], d2, d3));
    r358 = DYMsg(r3, @selector(addSubview:), r355);
    r359 = DYMsg(r355, @selector(contentView));
    goto label_0x105c4c;
    r360 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, DYVal(0x610cd0)[((r19 == 2) ? DYVal(8 ) : DYVal(0))], d2, d3));
    if (!v3) goto label_0x105c04;
    goto label_0x105c14;

label_0x105bf4: ;
    goto label_0x1068a0;

label_0x105c04: ;

label_0x105c14: ;
    r361 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r362 = DYMsg(r360, @selector(setBackgroundColor:), r361);
    r363 = DYMsg(r3, @selector(addSubview:), r360);
    r364 = DYCallSDK(CGRectGetWidth, r360, r360);
    r365 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r366 = DYMsg(r365, @selector(setFrame:), CGRectMake((d15 + -134), 10, 76, 22));
    r367 = DYMsg(self, @selector(chatPreviewPanelMode));
    r368 = DYMsg(r365, @selector(setTitle:forState:), ((r367 == 1) ? DYVal(@"看表情面板" ) : DYVal(@"看加号面板")), 0);
    r369 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r367 == 1) ? DYVal(@"看表情面板" ) : DYVal(@"看加号面板")), 0);
    r370 = DYMsg(r365, @selector(titleLabel));
    r371 = DYMsg(r370, @selector(setFont:), r369);
    r372 = DYMsg(r365, @selector(setTintColor:), r16);
    r373 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r16, 0);
    r374 = DYMsg(r365, @selector(setBackgroundColor:), r373);
    r375 = DYMsg(r365, @selector(layer));
    r376 = DYMsg(r375, @selector(setCornerRadius:), 11);
    r377 = DYMsg(self, @selector(chatPreviewPanelMode));
    r378 = DYMsg(r365, @selector(setTag:), ((r377 != 1) ? 1 : (1 + 1)));
    r379 = DYMsg(r365, @selector(addTarget:action:forControlEvents:), self, @selector(handlePreviewPanelSwitchTap:), 64);
    r380 = DYMsg(r360, @selector(addSubview:), r365);
    r381 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r382 = DYMsg(r381, @selector(setFrame:), CGRectMake((d15 + -52), 10, 40, 22));
    r383 = DYMsg(r381, @selector(setTitle:forState:), @"收起", 0);
    r384 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"收起", 0);
    r385 = DYMsg(r381, @selector(titleLabel));
    r386 = DYMsg(r385, @selector(setFont:), r384);
    r387 = DYMsg(r381, @selector(setTintColor:), r385);
    r388 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r385, 0);
    r389 = DYMsg(r381, @selector(setBackgroundColor:), r388);
    r390 = DYMsg(r381, @selector(layer));
    r391 = DYMsg(r390, @selector(setCornerRadius:), 11);
    r392 = DYMsg(r381, @selector(setTag:), 0);
    r393 = DYMsg(r381, @selector(addTarget:action:forControlEvents:), self, @selector(handlePreviewPanelSwitchTap:), 64);
    r394 = DYMsg(r360, @selector(addSubview:), r381);
    r395 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r395 != 1) goto label_0x10617c;
    r396 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 11, 140, 20));
    r397 = DYMsg(r396, @selector(setText:), ((r19 == 0) ? @"加号面板 · 原生样式" : ((r19 == 2) ? DYVal(@"加号面板 · 清透液态" ) : DYVal(@"加号面板 · 标准液态"))));
    r398 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r19 == 0) ? @"加号面板 · 原生样式" : ((r19 == 2) ? DYVal(@"加号面板 · 清透液态" ) : DYVal(@"加号面板 · 标准液态"))), @selector(handlePreviewPanelSwitchTap:));
    r399 = DYMsg(r396, @selector(setFont:), r398);
    r400 = DYMsg(r396, @selector(setTextColor:), r385);
    r401 = DYMsg(r360, @selector(addSubview:), r396);
    r402 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @selector(handlePreviewPanelSwitchTap:));
    r403 = DYMsg(@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]], @selector(count));
    if (0 >= r403) goto label_0x106248;
    r404 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.18, 40, 46, 20));
    r405 = DYMsg(r404, @selector(layer));
    r406 = DYMsg(r405, @selector(setCornerRadius:), 13);
    r407 = DYMsg(r404, @selector(layer));
    r408 = DYMsg(r407, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!r19) goto label_0x105fe0;
    r409 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x106028;

label_0x105fe0: ;
    if (!v3) goto label_0x106008;
    r410 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x106028;

label_0x106008: ;
    r411 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r412 = DYMsg(r404, @selector(setBackgroundColor:), r411);
    if (1) goto label_0x106168;
    if (0) goto label_0x106170;

label_0x106034: ;
    if (!r19) goto label_0x10603c;
    r413 = DYMsg(@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]], @selector(objectAtIndexedSubscript:), 0);
    r414 = DYMsg(r413, @selector(objectAtIndexedSubscript:), 0);
    r415 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r414, r402);
    r416 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r415);
    r417 = DYMsg(r416, @selector(setTintColor:), r16);
    r418 = DYMsg(r416, @selector(setContentMode:), 4);
    r419 = DYMsg(r404, @selector(bounds));
    r420 = DYMsg(r416, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r421 = DYMsg(r404, @selector(addSubview:), r416);
    r422 = DYMsg(r360, @selector(addSubview:), r404);
    r423 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(50, (d13 + 50), d2, 14));
    r424 = DYMsg(@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]], @selector(objectAtIndexedSubscript:), 0);
    r425 = DYMsg(r424, @selector(objectAtIndexedSubscript:), 1);
    r426 = DYMsg(r423, @selector(setText:), r425);
    r427 = DYMsg(r423, @selector(setTextAlignment:), 1);
    r428 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, r402);
    r429 = DYMsg(r423, @selector(setFont:), r428);
    r430 = DYMsg(r423, @selector(setTextColor:), r428);
    r431 = DYMsg(r360, @selector(addSubview:), r423);
    goto label_0x105f48;
    if (!r360) goto label_0x106034;
    if (r19) goto label_0x106038;
    goto label_0x10603c;
    r432 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, r402);
    if (!r19) goto label_0x106254;
    r433 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 5, r402);
    r434 = DYMsg(r433, @selector(setPrefersClearGlass:), (r19 == 2));
    r435 = DYMsg(r433, @selector(setCapsuleShape:), 1);
    r436 = DYMsg(r433, @selector(setFrame:), CGRectMake(12, 10, 26, 26));
    r437 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r432);
    r438 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r437);
    r439 = DYMsg(r438, @selector(setTintColor:), r16);
    r440 = DYMsg(r438, @selector(setContentMode:), 4);
    r441 = DYMsg(r433, @selector(bounds));
    r442 = DYMsg(r438, @selector(setFrame:), CGRectMake(12, 10, 26, 26));
    r443 = DYMsg(r433, @selector(contentView));
    r444 = DYMsg(r443, @selector(addSubview:), r438);
    goto label_0x1062f4;

label_0x106248: ;
    goto label_0x106878;
    r445 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 10, 26, 26));
    r446 = DYMsg(r445, @selector(layer));
    r447 = DYMsg(r446, @selector(setCornerRadius:), 8);
    r448 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r449 = DYMsg(r445, @selector(setBackgroundColor:), r448);
    r450 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r438);
    r451 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r450);
    r452 = DYMsg(r451, @selector(setTintColor:), r16);
    r453 = DYMsg(r451, @selector(setContentMode:), 4);
    r454 = DYMsg(r445, @selector(bounds));
    r455 = DYMsg(r451, @selector(setFrame:), CGRectMake(0.22, 0.9, 26, 26));
    r456 = DYMsg(r445, @selector(addSubview:), r451);

label_0x1062f4: ;
    r457 = DYMsg(@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]], @selector(addSubview:), r445);
    r458 = DYMsg(@[@"最近", @"默认", @"收藏"], @selector(count));
    if (0 >= r458) goto label_0x106574;
    if (!r19) goto label_0x10641c;
    r459 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r445, v3);
    r460 = DYMsg(r459, @selector(setPrefersClearGlass:), (r19 == 2));
    r461 = DYMsg(r459, @selector(setCapsuleShape:), 1);
    r462 = DYMsg(r459, @selector(setFrame:), CGRectMake(13, 10, 48, 26));
    r463 = DYMsg(r459, @selector(bounds));
    r464 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, 10, 48, 26));
    r465 = DYMsg(@[@"最近", @"默认", @"收藏"], @selector(objectAtIndexedSubscript:), 0);
    r466 = DYMsg(r464, @selector(setText:), r465);
    r467 = DYMsg(r464, @selector(setTextAlignment:), 1);
    r468 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r469 = DYMsg(r464, @selector(setFont:), r468);
    r470 = DYMsg(r464, @selector(setTextColor:), r16);
    r471 = DYMsg(r459, @selector(contentView));
    r472 = DYMsg(r471, @selector(addSubview:), r464);
    goto label_0x106540;
    r473 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, 10, 48, 26));
    r474 = DYMsg(r473, @selector(layer));
    r475 = DYMsg(r474, @selector(setCornerRadius:), 8);
    if (0 != 1) goto label_0x106484;
    if (!v3) goto label_0x1064a0;
    r476 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r464, v3);
    goto label_0x1064bc;

label_0x106484: ;
    r477 = DYMsg(v0, @selector(clearColor));
    goto label_0x1064bc;
    r478 = DYMsg(r477, @selector(colorWithWhite:alpha:), r477, v3);
    r479 = DYMsg(r473, @selector(setBackgroundColor:), r478);
    if (0 != 1) goto label_0x106560;
    if (1) goto label_0x106568;

label_0x1064cc: ;
    if (!0) goto label_0x1064d4;
    r480 = DYMsg(r473, @selector(bounds));
    r481 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r482 = DYMsg(@[@"最近", @"默认", @"收藏"], @selector(objectAtIndexedSubscript:), 0);
    r483 = DYMsg(r481, @selector(setText:), r482);
    r484 = DYMsg(r481, @selector(setTextAlignment:), 1);
    r485 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r486 = DYMsg(r481, @selector(setFont:), r485);
    r487 = DYMsg(r481, @selector(setTextColor:), r16);
    r488 = DYMsg(r473, @selector(addSubview:), r481);

label_0x106540: ;
    r489 = DYMsg(r360, @selector(addSubview:), r473);
    goto label_0x10634c;
    if (!r481) goto label_0x1064cc;
    if (r485) goto label_0x1064d0;
    goto label_0x1064d4;

label_0x106574: ;
    r490 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r491 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r492 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r493 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r494 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r495 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r496 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r497 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r498 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r499 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r500 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x230, 10);
    r501 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, 10);
    r502 = DYMsg(@[@"face.smiling", @"heart.fill", @"hand.thumbsup.fill", @"flame.fill", @"sparkles", @"star.fill", @"sun.max.fill", @"moon.stars.fill", @"bolt.fill", @"hands.clap.fill"], @selector(count));
    if (0 >= r502) goto label_0x10686c;
    r503 = DYMsg(@[@"face.smiling", @"heart.fill", @"hand.thumbsup.fill", @"flame.fill", @"sparkles", @"star.fill", @"sun.max.fill", @"moon.stars.fill", @"bolt.fill", @"hands.clap.fill"], @selector(objectAtIndexedSubscript:), 0);
    r504 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r503, r501);
    r505 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r504);
    r506 = DYMsg(r500, @selector(objectAtIndexedSubscript:), 0);
    r507 = DYMsg(r505, @selector(setTintColor:), r506);
    r508 = DYMsg(r505, @selector(setContentMode:), 4);
    r509 = DYMsg(r505, @selector(setFrame:), CGRectMake(24, 5, 48, 54));
    r510 = DYMsg(r360, @selector(addSubview:), r505);
    goto label_0x1067a8;
    r511 = DYCallSDK(CGRectGetMaxY, r432, r505, r501);

label_0x1068a0: ;
    r512 = DYMsg(r3, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if (!v4) goto label_0x1068c4;
    *v4 = d8;
    if (stack_chk_guard != v4) goto label_0x106908;
    return r3;

label_0x106908: ;

label_0x103fe8: ;
label_0x104398: ;
label_0x1045a4: ;
label_0x1045e4: ;
label_0x1046a0: ;
label_0x1046c0: ;
label_0x104710: ;
label_0x104718: ;
label_0x104760: ;
label_0x1048dc: ;
label_0x1049d0: ;
label_0x104b3c: ;
label_0x104be8: ;
label_0x104d14: ;
label_0x104d5c: ;
label_0x104e48: ;
label_0x104e68: ;
label_0x104ea8: ;
label_0x104eb4: ;
label_0x1051b0: ;
label_0x10528c: ;
label_0x10548c: ;
label_0x1059ac: ;
label_0x105a90: ;
label_0x105ae0: ;
label_0x105bb8: ;
label_0x105c4c: ;
label_0x105f48: ;
label_0x106028: ;
label_0x106038: ;
label_0x10603c: ;
label_0x106168: ;
label_0x106170: ;
label_0x10617c: ;
label_0x106254: ;
label_0x10634c: ;
label_0x10641c: ;
label_0x1064a0: ;
label_0x1064bc: ;
label_0x1064d0: ;
label_0x1064d4: ;
label_0x106560: ;
label_0x106568: ;
label_0x1067a8: ;
label_0x10686c: ;
label_0x106878: ;
label_0x1068c4: ;
label_0x1068f0: ;
    return (id)DYVal();
}

// [0x10690c..0x108b74] // Keys: DYInsProfileHideMixBar, tkks.profile.cachedSnap.v1
- (id)buildFullProfilePagePreviewForMode:(NSInteger)buildFullProfilePagePreviewForMode refW:(double)refW safeTop:(double)safeTop isLight:(BOOL)isLight outHeight:(double *)outHeight {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421;
    DYVal local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x218, local_0x228, local_0x238, local_0x248, local_0x258, local_0x268, local_0x278, local_0x288;
    DYVal local_0x298, local_0x2c8, local_0x348, local_0x360, local_0x3e0;
    DYVal stack_chk_guard, v0, v1, v2, v3, v4, v5, v8, v9, w1;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, safeTop, 820));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r2, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(DYMsg(objc_getClass("TKKSProfileSnapshot"), @selector(alloc)), @selector(init));
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(dictionaryForKey:), @"tkks.profile.cachedSnap.v1");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"tkks.profile.cachedSnap.v1", refW);
    if (!(r9 & 1)) goto label_0x106a84;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"nickname");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"nickname", refW);
    if (!(r12 & 1)) goto label_0x106a80;
    r13 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"nickname");
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x106a84;
    r15 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"nickname");
    r16 = DYMsg(r5, @selector(setNickname:), r15);
    r17 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"douyinID");
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"douyinID", refW);
    if (!(r19 & 1)) goto label_0x1087cc;
    r20 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"douyinID");
    goto label_0x1087d4;
    r21 = DYMsg(@[@"AWEUserService", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x3e0, 16);
    if (!r21) goto label_0x106bd8;

label_0x106abc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x106adc;
    r22 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager"]);

label_0x106adc: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x106bb4;
    r23 = DYMsg(@[@"sharedService", @"sharedInstance", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x360, 16);
    if (!r23) goto label_0x106bb4;

label_0x106b0c: ;

label_0x106b10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x106b20;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager"]);

label_0x106b20: ;
    r25 = DYCallSDK(NSSelectorFromString, v8[0]);
    r26 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r25);
    if (!(r26 & 1)) goto label_0x106b7c;
    r27 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r25, v2);
    if (!r27) goto label_0x106b78;
    r28 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", r25);
    r29 = DYCallSDK(objc_opt_respondsToSelector, r27, r28);
    if (!(r29 & 1)) goto label_0x106b78;
    r30 = DYMsg(r27, r28, v2);
    if (r30) goto label_0x106be0;
    if ((0 + 1) < r23) goto label_0x106b10;
    goto label_0x106ba4;
    goto label_0x106b90;
    goto label_0x106b90;

label_0x106b90: ;
    if (w1 != 1) goto label_0x108b70;
    r31 = DYCallSDK(objc_begin_catch);
    r32 = DYCallSDK(objc_end_catch, r31);
    goto label_0x106b7c;
    r33 = DYMsg(@[@"sharedService", @"sharedInstance", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x360, 16);
    if (r33) goto label_0x106b0c;
    if ((0 + 1) < r21) goto label_0x106ac0;
    r34 = DYMsg(@[@"AWEUserService", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x3e0, 16);
    if (r34) goto label_0x106abc;

label_0x106bd8: ;
    goto label_0x106be4;

label_0x106be4: ;
    r35 = hook_or_fn_0x114608(0, @[@"nickname"]);
    r36 = hook_or_fn_0x114608(0, @[@"customID", @"uniqueID", @"shortID"]);
    r37 = hook_or_fn_0x114608(0, @[@"signature"]);
    r38 = DYMsg(r35, @selector(length));
    r39 = DYMsg(r5, @selector(setNickname:), ((r38 == 0) ? DYVal(@"我的主页" ) : DYVal(r35)));
    r40 = DYMsg(r36, @selector(length));
    r41 = DYMsg(r5, @selector(setDouyinID:), ((r40 == 0) ? DYVal(@"" ) : DYVal(r36)));
    r42 = DYMsg(r37, @selector(length));
    r43 = DYMsg(r5, @selector(setSignature:), ((r42 == 0) ? DYVal(@"" ) : DYVal(r37)));
    r44 = DYMsg(r5, @selector(setSignatureLinks:), NSDictionary0__struct);
    r45 = hook_or_fn_0x114608(0, @[@"ipLocation", @"city", @"province"], NSDictionary0__struct);
    r46 = DYMsg(r5, @selector(setLocationText:), r45);
    r47 = DYMsg(r5, @selector(setPraiseText:), @"0");
    r48 = DYMsg(r5, @selector(setMutualText:), @"0");
    r49 = DYMsg(r5, @selector(setFollowingText:), @"0");
    r50 = DYMsg(r5, @selector(setFollowerText:), @"0");
    r51 = DYMsg(r1, @selector(profileBackgroundMode));
    if (r51 != 1) goto label_0x106ecc;
    r52 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 320));
    r53 = DYMsg(r52, @selector(setClipsToBounds:), 1);
    r54 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r55 = DYMsg(r52, @selector(bounds));
    r56 = DYMsg(r54, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 320));
    r57 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r58 = DYMsg(r57, @selector(CGColor));
    r59 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r60 = DYMsg(r59, @selector(CGColor));
    r61 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r62 = DYMsg(r61, @selector(CGColor));
    r63 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x348, 3);
    r64 = DYMsg(r54, @selector(setColors:), r63);
    r65 = DYMsg(r54, @selector(setStartPoint:), r63);
    r66 = DYMsg(r54, @selector(setEndPoint:), r63);
    r67 = DYMsg(r52, @selector(layer));
    r68 = DYMsg(r67, @selector(addSublayer:), r54);
    r69 = DYMsg(r5, @selector(coverURL));
    r70 = DYMsg(r69, @selector(length));
    if (!r70) goto label_0x106ebc;
    r71 = DYMsg(r52, @selector(bounds));
    r72 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.85, 1, 0.92, 0.2));
    r73 = DYMsg(r72, @selector(setContentMode:), 2);
    r74 = DYMsg(r72, @selector(setAlpha:), 0.55);
    r75 = DYMsg(r52, @selector(addSubview:), r72);
    r76 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r77 = DYMsg(r5, @selector(coverURL));
    r78 = DYMsg(r76, @selector(loadURL:placeholder:title:intoImageView:), r77, 0, @"", r72);

label_0x106ebc: ;
    r79 = DYMsg(r2, @selector(addSubview:), r52);

label_0x106ecc: ;
    if (!(refW & 1)) goto label_0x106f40;
    r80 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r81 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x106f78;

label_0x106f40: ;
    r82 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r83 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r84 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r85 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"tshirt", r84);
    r86 = hook_or_fn_0x114504(r85, r82, 0, r84);
    r87 = DYMsg(r2, @selector(addSubview:), r86);
    r88 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r86, r84);
    r89 = DYMsg(r88, @selector(setCapsuleShape:), 1);
    r90 = DYMsg(r88, @selector(setFrame:), CGRectMake(58, 12, 92, 36));
    r91 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, r84);
    r92 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"person.badge.plus", r91);
    r93 = DYMsg(r92, @selector(imageWithRenderingMode:), 2);
    r94 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r93);
    r95 = DYMsg(r94, @selector(setTintColor:), r82);
    r96 = DYMsg(r94, @selector(setContentMode:), 1);
    r97 = DYMsg(r94, @selector(setFrame:), CGRectMake(11, 10, 16, 16));
    r98 = DYMsg(r88, @selector(contentView));
    r99 = DYMsg(r98, @selector(addSubview:), r94);
    r100 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(31, 0.0, 54, 36));
    r101 = DYMsg(r100, @selector(setText:), @"添加好友");
    r102 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"添加好友", r91);
    r103 = DYMsg(r100, @selector(setFont:), r102);
    r104 = DYMsg(r100, @selector(setTextColor:), r82);
    r105 = DYMsg(r88, @selector(contentView));
    r106 = DYMsg(r105, @selector(addSubview:), r100);
    r107 = DYMsg(r2, @selector(addSubview:), r88);
    r108 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"line.3.horizontal", r84);
    r109 = hook_or_fn_0x114504(r108, r82, 0, r84);
    r110 = DYMsg(r2, @selector(addSubview:), r109);
    r111 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r84);
    r112 = hook_or_fn_0x114504(r111, r82, 0, r84);
    r113 = DYMsg(r2, @selector(addSubview:), r112);
    r114 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r112, r84);
    r115 = DYMsg(r114, @selector(setCapsuleShape:), 1);
    r116 = DYMsg(r112, @selector(frame));
    r117 = DYCallSDK(CGRectGetMinX, r116, r82, 1, r84);
    r118 = DYMsg(r114, @selector(setFrame:), CGRectMake(((18 + -8) + -92), 12, 92, 36));
    r119 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(11, 0.0, 42, 36));
    r120 = DYMsg(r119, @selector(setText:), @"新访客");
    r121 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"新访客", r84);
    r122 = DYMsg(r119, @selector(setFont:), r121);
    r123 = DYMsg(r119, @selector(setTextColor:), r82);
    r124 = DYMsg(r114, @selector(contentView));
    r125 = DYMsg(r124, @selector(addSubview:), r119);
    r126 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(54, 9, 29, 18));
    r127 = DYMsg(r126, @selector(setText:), @"99+");
    r128 = DYMsg(r126, @selector(setTextAlignment:), 1);
    r129 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, r84);
    r130 = DYMsg(r126, @selector(setFont:), r129);
    r131 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r132 = DYMsg(r126, @selector(setTextColor:), r131);
    r133 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r131, r84);
    r134 = DYMsg(r126, @selector(setBackgroundColor:), r133);
    r135 = DYMsg(r126, @selector(layer));
    r136 = DYMsg(r135, @selector(setCornerRadius:), 9);
    r137 = DYMsg(r126, @selector(setClipsToBounds:), 1);
    r138 = DYMsg(r114, @selector(contentView));
    r139 = DYMsg(r138, @selector(addSubview:), r126);
    r140 = DYMsg(r2, @selector(addSubview:), r114);
    r141 = DYMsg(DYMsg(objc_getClass("TKKSProfileEditorialHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 29, 420));
    r142 = DYMsg(r141, @selector(setProfileMode:), buildFullProfilePagePreviewForMode);
    r143 = DYMsg(r141, @selector(setVisibleComponents:), 127);
    r144 = DYMsg(r143, @selector(applySnapshot:), 127);
    r145 = DYMsg(r141, @selector(setLightBackdrop:), refW);
    r146 = DYMsg(r141, @selector(preferredHeightForWidth:safeAreaTop:), refW, r84);
    r147 = DYMsg(r141, @selector(setFrame:), CGRectMake(0.0, 0.0, 29, 420));
    r148 = DYMsg(r141, @selector(setNeedsLayout));
    r149 = DYMsg(r141, @selector(layoutIfNeeded));
    r150 = DYMsg(r2, @selector(insertSubview:belowSubview:), r141, r86);
    r151 = DYMsg(r1, @selector(profilePurifyEnabled));
    if ((r151 & 1)) goto label_0x107588;
    r152 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r141, r86);
    r153 = DYMsg(r152, @selector(setFrame:), CGRectMake(14, 0.15, (0.15 + -28), 36));
    r154 = DYMsg(@[@"抖音商城", @"我的订单", @"常访问", @"全部功能"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2c8, 16);
    if (!r154) goto label_0x107574;

label_0x1074d0: ;

label_0x1074d4: ;
    if ((*DYVal(v8)) == ((*DYVal(0xc046000000000000)))) goto label_0x1074e4;
    r155 = DYCallSDK(objc_enumerationMutation, @[@"抖音商城", @"我的订单", @"常访问", @"全部功能"]);

label_0x1074e4: ;
    r156 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 0.0, d2, 36));
    r157 = DYMsg(r156, @selector(setText:), v8[0]);
    r158 = DYMsg(r156, @selector(setTextAlignment:), 1);
    r159 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r160 = DYMsg(r156, @selector(setFont:), r159);
    r161 = DYMsg(r156, @selector(setTextColor:), r83);
    r162 = DYMsg(r152, @selector(contentView));
    r163 = DYMsg(r162, @selector(addSubview:), r156);
    if ((0 + 1) < r154) goto label_0x1074d4;
    r164 = DYMsg(@[@"抖音商城", @"我的订单", @"常访问", @"全部功能"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2c8, 16);
    if (r164) goto label_0x1074d0;

label_0x107574: ;
    r165 = DYMsg(r2, @selector(addSubview:), r152);

label_0x107588: ;
    r166 = DYMsg(@[@"作品", @"日常", @"推荐", @"收藏", @"喜欢"], @selector(count));
    if (0 >= r166) goto label_0x107834;
    if (!0) goto label_0x107688;
    r167 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r168 = DYMsg(r167, @selector(setCapsuleShape:), 1);
    r169 = DYMsg(r167, @selector(setFrame:), CGRectMake(16, d1, 54, 32));
    r170 = DYMsg(r167, @selector(bounds));
    r171 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, 54, 32));
    r172 = DYMsg(@[@"作品", @"日常", @"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), 0);
    r173 = DYMsg(r171, @selector(setText:), r172);
    r174 = DYMsg(r171, @selector(setTextAlignment:), 1);
    r175 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r176 = DYMsg(r171, @selector(setFont:), r175);
    r177 = DYMsg(r171, @selector(setTextColor:), r82);
    r178 = DYMsg(r167, @selector(contentView));
    r179 = DYMsg(r178, @selector(addSubview:), r171);
    goto label_0x107814;
    r180 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, d1, 54, 32));
    if (!refW) goto label_0x1076c0;
    r181 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x1076d4;

label_0x1076c0: ;
    r182 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x1076d4: ;
    r183 = DYMsg(r180, @selector(setBackgroundColor:), v0);
    r184 = DYMsg(r180, @selector(layer));
    r185 = DYMsg(r184, @selector(setCornerRadius:), 16);
    r186 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r187 = DYMsg(r186, @selector(CGColor));
    r188 = DYMsg(r180, @selector(layer));
    r189 = DYMsg(r188, @selector(setShadowColor:), r187);
    r190 = DYMsg(r180, @selector(layer));
    r191 = DYMsg(r190, @selector(setShadowOpacity:), r187);
    r192 = DYMsg(r180, @selector(layer));
    r193 = DYMsg(r192, @selector(setShadowRadius:), r187);
    r194 = DYMsg(r180, @selector(layer));
    r195 = DYMsg(r194, @selector(setShadowOffset:), r187);
    r196 = DYMsg(r180, @selector(bounds));
    r197 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, d2, d3));
    r198 = DYMsg(@[@"作品", @"日常", @"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), 0);
    r199 = DYMsg(r197, @selector(setText:), r198);
    r200 = DYMsg(r197, @selector(setTextAlignment:), 1);
    r201 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r202 = DYMsg(r197, @selector(setFont:), r201);
    r203 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r201, v3, v4, v5);
    r204 = DYMsg(r197, @selector(setTextColor:), r203);
    r205 = DYMsg(r180, @selector(addSubview:), r197);

label_0x107814: ;
    r206 = DYMsg(r2, @selector(addSubview:), r180);
    goto label_0x1075d4;
    r207 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r208 = DYMsg(r207, @selector(boolForKey:), @"DYInsProfileHideMixBar");
    if ((r208 & 1)) goto label_0x107b18;
    r209 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, d1, (d1 + -28), 44));
    r210 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r211 = DYMsg(r209, @selector(setBackgroundColor:), r210);
    r212 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(2, 5, 34, 44));
    if (!refW) goto label_0x1078f0;
    r213 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r210, v3, v4, v5);
    goto label_0x107908;

label_0x1078f0: ;
    r214 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x107908: ;
    r215 = DYMsg(r212, @selector(setBackgroundColor:), v0);
    r216 = DYMsg(r212, @selector(layer));
    r217 = DYMsg(r216, @selector(setCornerRadius:), 8);
    r218 = DYMsg(r212, @selector(layer));
    r219 = DYMsg(r218, @selector(setBorderWidth:), 1);
    r220 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v0, v3);
    r221 = DYMsg(r220, @selector(CGColor));
    r222 = DYMsg(r212, @selector(layer));
    r223 = DYMsg(r222, @selector(setBorderColor:), r221);
    r224 = DYMsg(r212, @selector(setClipsToBounds:), 1);
    r225 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r226 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"lock.fill", r225);
    r227 = DYMsg(r226, @selector(imageWithRenderingMode:), 2);
    r228 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r227);
    r229 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r230 = DYMsg(r228, @selector(setTintColor:), r229);
    r231 = DYMsg(r228, @selector(setContentMode:), 1);
    r232 = DYMsg(r228, @selector(setFrame:), CGRectMake(9, 9, 16, 16));
    r233 = DYMsg(r212, @selector(addSubview:), r228);
    r234 = DYMsg(r209, @selector(addSubview:), r212);
    r235 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(44, 0.0, 160, 16));
    r236 = DYMsg(r235, @selector(setText:), @"私密作品");
    r237 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"私密作品", r225);
    r238 = DYMsg(r235, @selector(setFont:), r237);
    r239 = DYMsg(r235, @selector(setTextColor:), r82);
    r240 = DYMsg(r209, @selector(addSubview:), r235);
    r241 = DYMsg(r209, @selector(bounds));
    r242 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((160 + -66), 0.0, 62, 44));
    r243 = DYMsg(r242, @selector(setText:), @"80 ›");
    r244 = DYMsg(r242, @selector(setTextAlignment:), 2);
    r245 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 2, r225);
    r246 = DYMsg(r242, @selector(setFont:), r245);
    r247 = DYMsg(r242, @selector(setTextColor:), r83);
    r248 = DYMsg(r209, @selector(addSubview:), r242);
    r249 = DYMsg(r2, @selector(addSubview:), r209);

label_0x107b18: ;
    r250 = DYMsg(r1, @selector(profileGridGlassEnabled));
    r251 = DYMsg(r1, @selector(profileGridGlowEnabled));
    r252 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r253 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r254 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x288, 2);
    r255 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x288, 2, v4, v5);
    r256 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x288, 2, v4, v5);
    r257 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x278, 2);
    r258 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x278, 2, v4, v5);
    r259 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x278, 2, v4, v5);
    r260 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x268, 2);
    r261 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x268, 2, v4, v5);
    r262 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x268, 2, v4, v5);
    r263 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x258, 2);
    r264 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x258, 2, v4, v5);
    r265 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x258, 2, v4, v5);
    r266 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x248, 2);
    r267 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x248, 2, v4, v5);
    r268 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x248, 2, v4, v5);
    r269 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x238, 2);
    r270 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x298, 6);

label_0x107f9c: ;
    if (v9 == 6) goto label_0x108580;
    if (!r250) goto label_0x108038;
    r271 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r272 = DYMsg(r271, @selector(setOrbitalRimEnabled:), r251);
    r273 = DYMsg(r271, @selector(setFrame:), CGRectMake(14, 1, d2, d3));
    r274 = DYMsg(r2, @selector(addSubview:), r271);
    r275 = DYMsg(r271, @selector(contentView));
    goto label_0x1080e8;
    r276 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 1, d2, d3));
    r277 = DYMsg(r276, @selector(layer));
    r278 = DYMsg(r277, @selector(setCornerRadius:), 10);
    r279 = DYMsg(r276, @selector(setClipsToBounds:), 1);
    if (!r251) goto label_0x1080e0;
    r280 = DYMsg(r276, @selector(layer));
    r281 = DYMsg(r280, @selector(setBorderWidth:), 10);
    r282 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r283 = DYMsg(r282, @selector(CGColor));
    r284 = DYMsg(r276, @selector(layer));
    r285 = DYMsg(r284, @selector(setBorderColor:), r283);

label_0x1080e0: ;
    r286 = DYMsg(v0, @selector(addSubview:), v2);
    r287 = DYMsg(r276, @selector(bounds));
    if (!r250) goto label_0x108114;
    r288 = DYCallSDK(CGRectInset, r287);
    r289 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r290 = DYMsg(r289, @selector(layer));
    r291 = DYMsg(r290, @selector(setCornerRadius:), d0);
    r292 = DYMsg(r289, @selector(setClipsToBounds:), 1);
    r293 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r294 = DYMsg(r289, @selector(bounds));
    r295 = DYMsg(r293, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r296 = DYMsg(r270, @selector(objectAtIndexedSubscript:), v9);
    r297 = DYMsg(r296, @selector(objectAtIndexedSubscript:), 0);
    r298 = DYMsg(r297, @selector(CGColor));
    r299 = DYMsg(r270, @selector(objectAtIndexedSubscript:), v9);
    r300 = DYMsg(r299, @selector(objectAtIndexedSubscript:), 1);
    r301 = DYMsg(r300, @selector(CGColor));
    r302 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x228, 2);
    r303 = DYMsg(r293, @selector(setColors:), r302);
    r304 = DYMsg(r293, @selector(setStartPoint:), r302);
    r305 = DYMsg(r293, @selector(setEndPoint:), r302);
    r306 = DYMsg(r289, @selector(layer));
    r307 = DYMsg(r306, @selector(addSublayer:), r293);
    r308 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r309 = DYMsg(r289, @selector(bounds));
    r310 = DYMsg(r289, @selector(bounds));
    r311 = DYMsg(r289, @selector(bounds));
    r312 = DYMsg(r308, @selector(setFrame:), CGRectMake(0.0, (d14 * d2), d2, (d3 * d0)));
    r313 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r314 = DYMsg(r313, @selector(CGColor));
    r315 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r293, 2);
    r316 = DYMsg(r315, @selector(CGColor));
    r317 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x218, 2);
    r318 = DYMsg(r308, @selector(setColors:), r317);
    r319 = DYMsg(r289, @selector(layer));
    r320 = DYMsg(r319, @selector(addSublayer:), r308);
    if ((v9 & 1)) goto label_0x1083a4;
    r321 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 2);
    r322 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"square.on.square", r321);
    r323 = DYMsg(r322, @selector(imageWithRenderingMode:), 2);
    r324 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r323);
    r325 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r323, r321);
    r326 = DYMsg(r324, @selector(setTintColor:), r325);
    r327 = DYMsg(r289, @selector(bounds));
    r328 = DYMsg(r324, @selector(setFrame:), CGRectMake((d2 + -20), 7, 13, 13));
    r329 = DYMsg(r289, @selector(addSubview:), r324);
    r330 = DYMsg(r289, @selector(bounds));
    r331 = DYMsg(r289, @selector(bounds));
    r332 = DYMsg(@[@"上海", @"杭州", @"苏州", @"厦门", @"成都", @"青岛"], @selector(objectAtIndexedSubscript:), v9);
    r333 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"◎ %@");
    r334 = DYMsg(@[@"2026-11-18", @"2026-11-05", @"2026-10-21", @"2026-10-08", @"2026-09-29", @"2026-09-14"], @selector(objectAtIndexedSubscript:), v9);
    r335 = DYMsg(@[@"7.0万", @"19.5万", @"3.2万", @"8842", @"1.6万", @"4.9万"], @selector(objectAtIndexedSubscript:), v9);
    r336 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"▷ %@");
    r337 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x200, 3);

label_0x1084a0: ;
    if (0 == 3) goto label_0x108558;
    r338 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, d1, d2, 12));
    r339 = DYMsg(r337, @selector(objectAtIndexedSubscript:), 0);
    r340 = DYMsg(r338, @selector(setText:), r339);
    r341 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r339, v3);
    r342 = DYMsg(r338, @selector(setFont:), r341);
    r343 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r341, v3);
    r344 = DYMsg(r338, @selector(setTextColor:), r343);
    r345 = DYMsg(r289, @selector(addSubview:), r338);
    goto label_0x1084a0;

label_0x108558: ;
    r346 = DYMsg(r276, @selector(addSubview:), r289);
    goto label_0x107f9c;
    r347 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 16, d2, 20));
    r348 = DYMsg(r347, @selector(setText:), @"暂时没有更多了");
    r349 = DYMsg(r347, @selector(setTextAlignment:), 1);
    r350 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r351 = DYMsg(r347, @selector(setFont:), r350);
    r352 = DYMsg(r347, @selector(setTextColor:), r83);
    r353 = DYMsg(r2, @selector(addSubview:), r347);
    r354 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r347, v3);
    r355 = DYMsg(r354, @selector(setCapsuleShape:), 1);
    r356 = DYMsg(r354, @selector(setFrame:), CGRectMake(-12, ((16 + (2 + 16)) + -12), 72, 34));
    r357 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r358 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"square.grid.2x2", r357);
    r359 = DYMsg(r358, @selector(imageWithRenderingMode:), 2);
    r360 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r359);
    r361 = DYMsg(r360, @selector(setTintColor:), r82);
    r362 = DYMsg(r360, @selector(setFrame:), CGRectMake(12, 10, 14, 14));
    r363 = DYMsg(r354, @selector(contentView));
    r364 = DYMsg(r363, @selector(addSubview:), r360);
    r365 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(30, 0.0, 34, 14));
    r366 = DYMsg(r365, @selector(setText:), @"功能");
    r367 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"功能", r357);
    r368 = DYMsg(r365, @selector(setFont:), r367);
    r369 = DYMsg(r365, @selector(setTextColor:), r82);
    r370 = DYMsg(r354, @selector(contentView));
    r371 = DYMsg(r370, @selector(addSubview:), r365);
    r372 = DYMsg(r2, @selector(addSubview:), r354);
    r373 = DYMsg(r2, @selector(setFrame:), CGRectMake(0.0, 0.0, 34, 14));
    if (!safeTop) goto label_0x108764;
    *safeTop = ((16 + (2 + 16)) + 36);
    if (stack_chk_guard != safeTop) goto label_0x108b6c;
    return r2;

label_0x1087cc: ;
    r374 = DYMsg(r5, @selector(setDouyinID:), @"");
    if (!(r360 & 1)) goto label_0x1087e4;
    r375 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"signature");
    r376 = DYMsg(objc_getClass("NSString"), @selector(class));
    r377 = DYCallSDK(objc_opt_isKindOfClass, r375, r376, @"signature");
    if (!(r377 & 1)) goto label_0x108830;
    r378 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"signature");
    goto label_0x108838;

label_0x108830: ;
    r379 = DYMsg(r5, @selector(setSignature:), @"");
    if (!(r377 & 1)) goto label_0x108848;
    r380 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"locationText");
    r381 = DYMsg(objc_getClass("NSString"), @selector(class));
    r382 = DYCallSDK(objc_opt_isKindOfClass, r380, r381, @"locationText");
    if (!(r382 & 1)) goto label_0x108894;
    r383 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"locationText");
    goto label_0x10889c;

label_0x108894: ;
    r384 = DYMsg(r5, @selector(setLocationText:), @"");
    if (!(r382 & 1)) goto label_0x1088ac;
    r385 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"avatarURL");
    r386 = DYMsg(objc_getClass("NSString"), @selector(class));
    r387 = DYCallSDK(objc_opt_isKindOfClass, r385, r386, @"avatarURL");
    if (!(r387 & 1)) goto label_0x1088f8;
    r388 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"avatarURL");
    goto label_0x1088fc;

label_0x1088f8: ;
    r389 = DYMsg(r5, @selector(setAvatarURL:), 0);
    if (!(r387 & 1)) goto label_0x10890c;
    r390 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"coverURL");
    r391 = DYMsg(objc_getClass("NSString"), @selector(class));
    r392 = DYCallSDK(objc_opt_isKindOfClass, r390, r391, @"coverURL");
    if (!(r392 & 1)) goto label_0x108958;
    r393 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"coverURL");
    goto label_0x10895c;

label_0x108958: ;
    r394 = DYMsg(r5, @selector(setCoverURL:), 0);
    if (!(r392 & 1)) goto label_0x10896c;
    r395 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"praiseText");
    r396 = DYMsg(objc_getClass("NSString"), @selector(class));
    r397 = DYCallSDK(objc_opt_isKindOfClass, r395, r396, @"praiseText");
    if (!(r397 & 1)) goto label_0x1089b8;
    r398 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"praiseText");
    goto label_0x1089bc;
    r399 = DYMsg(r5, @selector(setPraiseText:), @"0");
    if (!(r397 & 1)) goto label_0x1089cc;
    r400 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"mutualText");
    r401 = DYMsg(objc_getClass("NSString"), @selector(class));
    r402 = DYCallSDK(objc_opt_isKindOfClass, r400, r401, @"mutualText");
    if (!(r402 & 1)) goto label_0x108a18;
    r403 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"mutualText");
    goto label_0x108a1c;
    r404 = DYMsg(r5, @selector(setMutualText:), @"0");
    if (!(r402 & 1)) goto label_0x108a2c;
    r405 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"followingText");
    r406 = DYMsg(objc_getClass("NSString"), @selector(class));
    r407 = DYCallSDK(objc_opt_isKindOfClass, r405, r406, @"followingText");
    if (!(r407 & 1)) goto label_0x108a78;
    r408 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"followingText");
    goto label_0x108a7c;
    r409 = DYMsg(r5, @selector(setFollowingText:), @"0");
    if (!(r407 & 1)) goto label_0x108a8c;
    r410 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"followerText");
    r411 = DYMsg(objc_getClass("NSString"), @selector(class));
    r412 = DYCallSDK(objc_opt_isKindOfClass, r410, r411, @"followerText");
    if (!(r412 & 1)) goto label_0x108ad8;
    r413 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"followerText");
    goto label_0x108adc;
    r414 = DYMsg(r5, @selector(setFollowerText:), @"0");
    if (!(r412 & 1)) goto label_0x108aec;
    r415 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"visitorCount");
    r416 = DYCallSDK(objc_opt_respondsToSelector, r415, @selector(integerValue), @"visitorCount");
    if (!(r416 & 1)) goto label_0x108b44;
    r417 = DYMsg(r83, @selector(objectForKeyedSubscript:), @"visitorCount");
    r418 = DYMsg(r417, @selector(integerValue));
    goto label_0x108b48;

label_0x108b44: ;

label_0x108b48: ;
    r419 = DYMsg(r5, @selector(setVisitorCount:), v2);
    if (!(r416 & 1)) goto label_0x108b58;
    r420 = DYMsg(r5, @selector(setSignatureLinks:), NSDictionary0__struct);
    goto label_0x106ce0;

label_0x108b6c: ;

label_0x108b70: ;
    r421 = __Unwind_Resume();

label_0x106a80: ;
label_0x106a84: ;
label_0x106ac0: ;
label_0x106b78: ;
label_0x106b7c: ;
label_0x106ba4: ;
label_0x106bb4: ;
label_0x106be0: ;
label_0x106ce0: ;
label_0x106f78: ;
label_0x1075d4: ;
label_0x107688: ;
label_0x107834: ;
label_0x108038: ;
label_0x1080e8: ;
label_0x108114: ;
label_0x1083a4: ;
label_0x108580: ;
label_0x108764: ;
label_0x1087d4: ;
label_0x1087e4: ;
label_0x108838: ;
label_0x108848: ;
label_0x10889c: ;
label_0x1088ac: ;
label_0x1088fc: ;
label_0x10890c: ;
label_0x10895c: ;
label_0x10896c: ;
label_0x1089b8: ;
label_0x1089bc: ;
label_0x1089cc: ;
label_0x108a18: ;
label_0x108a1c: ;
label_0x108a2c: ;
label_0x108a78: ;
label_0x108a7c: ;
label_0x108a8c: ;
label_0x108ad8: ;
label_0x108adc: ;
label_0x108aec: ;
label_0x108b58: ;
    return (id)DYVal();
}

// [0x108b74..0x1099d0]
- (id)buildFullUserDetailPagePreviewForStyle:(NSInteger)buildFullUserDetailPagePreviewForStyle refW:(double)refW safeTop:(double)safeTop isLight:(BOOL)isLight outHeight:(double *)outHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149;
    DYVal local_0x110, local_0x120, local_0x130, local_0x140, local_0x150;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, safeTop, 820));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    if (!(refW & 1)) goto label_0x108c20;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r2, refW, safeTop, isLight);
    goto label_0x108c38;

label_0x108c20: ;
    r5 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x108c38: ;
    r6 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r7 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r6);
    r8 = hook_or_fn_0x114504(r7, v0, 0, r6);
    r9 = DYMsg(r1, @selector(addSubview:), r8);
    r10 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"ellipsis", r6);
    r11 = hook_or_fn_0x114504(r10, v0, 0, r6);
    r12 = DYMsg(r1, @selector(addSubview:), r11);
    r13 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r6);
    r14 = hook_or_fn_0x114504(r13, v0, 0, r6);
    r15 = DYMsg(r1, @selector(addSubview:), r14);
    r16 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 440));
    r17 = DYMsg(r16, @selector(setDetailStyle:), (((stack_chk_guard < 2) ? DYVal(stack_chk_guard ) : DYVal(2)) + 1));
    r18 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailSnapshot"), @selector(alloc)), @selector(init));
    r19 = DYMsg(r18, @selector(setUserID:), @"preview_uid");
    r20 = DYMsg(r18, @selector(setNickname:), @"星河旅人");
    r21 = DYMsg(r18, @selector(setDouyinID:), @"dyins_2026");
    r22 = DYMsg(r18, @selector(setSignature:), @"用镜头收藏沿途风景 · 分享日常片段");
    r23 = DYMsg(r18, @selector(setSignatureLinks:), NSDictionary0__struct);
    r24 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r25 = DYMsg(r24, @selector(namedImageForKey:), @"profile_self_avatar");
    r26 = DYMsg(r18, @selector(setAvatarImage:), r25);
    r27 = DYMsg(r18, @selector(setTags:), @[@"IP：北京", @"摄影"]);
    r28 = DYMsg(r18, @selector(setPraiseText:), @"12.4万");
    r29 = DYMsg(r18, @selector(setFollowingText:), @"128");
    r30 = DYMsg(r18, @selector(setFollowerText:), @"3.6万");
    r31 = DYMsg(r18, @selector(setFollowStatus:), 0);
    r32 = DYMsg(r18, @selector(setFollowButtonTitle:), @"关注");
    r33 = DYMsg(r18, @selector(setCanShowMessageButton:), 1);
    r34 = DYMsg(r18, @selector(setCanShowRecommendButton:), 1);
    r35 = DYMsg(r16, @selector(applySnapshot:), r18);
    r36 = DYMsg(r16, @selector(setLightBackdrop:), refW);
    r37 = DYMsg(r16, @selector(preferredHeightForWidth:safeAreaTop:), refW, r6);
    r38 = DYMsg(r16, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 440));
    r39 = DYMsg(r16, @selector(setNeedsLayout));
    r40 = DYMsg(r16, @selector(layoutIfNeeded));
    r41 = DYMsg(r1, @selector(insertSubview:belowSubview:), r16, r8);
    r42 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r16, r8);
    r43 = DYMsg(r42, @selector(setCapsuleShape:), 1);
    r44 = DYMsg(r42, @selector(setFrame:), CGRectMake(14, 0.0, 82, 32));
    r45 = DYMsg(r42, @selector(bounds));
    r46 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 0.0, 82, 32));
    r47 = DYMsg(r46, @selector(setText:), @"作品 138");
    r48 = DYMsg(r46, @selector(setTextAlignment:), 1);
    r49 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, r8);
    r50 = DYMsg(r46, @selector(setFont:), r49);
    r51 = DYMsg(r46, @selector(setTextColor:), v0);
    r52 = DYMsg(r42, @selector(contentView));
    r53 = DYMsg(r52, @selector(addSubview:), r46);
    r54 = DYMsg(r1, @selector(addSubview:), r42);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r42, r8, v4, v5);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r42, r8, v4, v5);
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 2);
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xe0), 2, v4, v5);
    r59 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xe0), 2, v4, v5);
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    r61 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xf0), 2, v4, v5);
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xf0), 2, v4, v5);
    r63 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    r64 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0x100), 2, v4, v5);
    r65 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0x100), 2, v4, v5);
    r66 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x150, 2);
    r67 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x150, 2, v4, v5);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x150, 2, v4, v5);
    r69 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x140, 2);
    r70 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x140, 2, v4, v5);
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x140, 2, v4, v5);
    r72 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x130, 2);
    r73 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 6);

label_0x1093d0: ;
    if (-3 == 3) goto label_0x10995c;
    r74 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 1, 0.0, d3));
    r75 = DYMsg(r74, @selector(layer));
    r76 = DYMsg(r75, @selector(setCornerRadius:), 9);
    r77 = DYMsg(r74, @selector(setClipsToBounds:), 1);
    r78 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r79 = DYMsg(r74, @selector(bounds));
    r80 = DYMsg(r78, @selector(setFrame:), CGRectMake(9, 1, 0.0, d3));
    r81 = DYMsg(r73, @selector(objectAtIndexedSubscript:), (-3 + 3));
    r82 = DYMsg(r81, @selector(objectAtIndexedSubscript:), 0);
    r83 = DYMsg(r82, @selector(CGColor));
    r84 = DYMsg(r73, @selector(objectAtIndexedSubscript:), (-3 + 3));
    r85 = DYMsg(r84, @selector(objectAtIndexedSubscript:), 1);
    r86 = DYMsg(r85, @selector(CGColor));
    r87 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x120, 2);
    r88 = DYMsg(r78, @selector(setColors:), r87);
    r89 = DYMsg(r74, @selector(layer));
    r90 = DYMsg(r89, @selector(addSublayer:), r78);
    r91 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r92 = DYMsg(r91, @selector(setFrame:), CGRectMake(0.0, 1, 0.0, d3));
    r93 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r94 = DYMsg(r93, @selector(CGColor));
    r95 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r78, 2);
    r96 = DYMsg(r95, @selector(CGColor));
    r97 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x110, 2);
    r98 = DYMsg(r91, @selector(setColors:), r97);
    r99 = DYMsg(r74, @selector(layer));
    r100 = DYMsg(r99, @selector(addSublayer:), r91);
    if ((-3 + 3) > 1) goto label_0x109680;
    r101 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 6, 30, 16));
    r102 = DYMsg(r101, @selector(setText:), @"置顶");
    r103 = DYMsg(r101, @selector(setTextAlignment:), 1);
    r104 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, 2);
    r105 = DYMsg(r101, @selector(setFont:), r104);
    r106 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r104, 2, v4, v5);
    r107 = DYMsg(r101, @selector(setTextColor:), r106);
    r108 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r106, 2, v4, v5);
    r109 = DYMsg(r101, @selector(setBackgroundColor:), r108);
    goto label_0x10971c;

label_0x109680: ;
    if (-3 != -1) goto label_0x109748;
    r110 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 6, 44, 16));
    r111 = DYMsg(r110, @selector(setText:), @"5小时前");
    r112 = DYMsg(r110, @selector(setTextAlignment:), 1);
    r113 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r114 = DYMsg(r110, @selector(setFont:), r113);
    r115 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r116 = DYMsg(r110, @selector(setTextColor:), r115);
    r117 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r115, v3);
    r118 = DYMsg(r110, @selector(setBackgroundColor:), r117);
    r119 = DYMsg(r110, @selector(layer));
    r120 = DYMsg(r119, @selector(setCornerRadius:), 4);
    r121 = DYMsg(r110, @selector(setClipsToBounds:), 1);
    r122 = DYMsg(r74, @selector(addSubview:), r110);

label_0x109748: ;
    r123 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, d1, d2, 12));
    r124 = DYMsg(r123, @selector(setText:), @"◎ 湖北 · 襄阳");
    r125 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"◎ 湖北 · 襄阳", v3);
    r126 = DYMsg(r123, @selector(setFont:), r125);
    r127 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r125, v3);
    r128 = DYMsg(r123, @selector(setTextColor:), r127);
    r129 = DYMsg(r74, @selector(addSubview:), r123);
    r130 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 0.88, d2, 12));
    r131 = DYMsg(@[@"2026-11-09 20:35", @"2026-06-21 18:12", @"2026-12-14 20:05", @"2026-12-12 21:22", @"2026-12-10 14:40", @"2026-12-08 09:15"], @selector(objectAtIndexedSubscript:), (-3 + 3));
    r132 = DYMsg(r130, @selector(setText:), r131);
    r133 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r131, v3);
    r134 = DYMsg(r130, @selector(setFont:), r133);
    r135 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r133, v3);
    r136 = DYMsg(r130, @selector(setTextColor:), r135);
    r137 = DYMsg(r74, @selector(addSubview:), r130);
    r138 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 0.82, d2, 13));
    r139 = DYMsg(@[@"19.2万", @"12.5万", @"661", @"413", @"517", @"680"], @selector(objectAtIndexedSubscript:), (-3 + 3));
    r140 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r141 = DYMsg(r138, @selector(setText:), r140);
    r142 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r140, v3);
    r143 = DYMsg(r138, @selector(setFont:), r142);
    if ((-3 + 3) > 1) goto label_0x109910;
    r144 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r142, v3, v4, v5);
    goto label_0x10991c;

label_0x109910: ;
    r145 = DYMsg(v0, @selector(whiteColor));
    r146 = DYMsg(r138, @selector(setTextColor:), r145);
    r147 = DYMsg(r74, @selector(addSubview:), r138);
    r148 = DYMsg(r1, @selector(addSubview:), r74);
    goto label_0x1093d0;

label_0x10995c: ;
    r149 = DYMsg(r1, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if (!safeTop) goto label_0x109990;
    *safeTop = ((3 + 20) + 20);
    if (stack_chk_guard != safeTop) goto label_0x1099cc;
    return r1;

label_0x1099cc: ;

label_0x10971c: ;
label_0x10991c: ;
label_0x109990: ;
    return (id)DYVal();
}

// [0x1099d0..0x109eb4]
- (void)rebuildPreviewForIndex:(NSInteger)rebuildPreviewForIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x10, local_0x18, local_0x20;
    DYVal stack_chk_guard, v0, v2, v5, v6;
    double d2 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(stageScroll));
    r2 = DYMsg(r1, @selector(contentOffset));
    r3 = DYMsg(self, @selector(stopActivePreviewAnimations));
    r4 = DYMsg(self, @selector(activePreviewView));
    r5 = DYMsg(r4, @selector(removeFromSuperview));
    r6 = DYMsg(self, @selector(setActivePreviewView:), 0);
    if (((rebuildPreviewForIndex >> 63) & 1)) goto label_0x109a78;
    r7 = DYMsg(self, @selector(options));
    r8 = DYMsg(r7, @selector(count));
    if (rebuildPreviewForIndex >= r8) goto label_0x109a84;
    r9 = DYMsg(self, @selector(options));
    r10 = DYMsg(r9, @selector(objectAtIndexedSubscript:), rebuildPreviewForIndex);
    goto label_0x109a8c;

label_0x109a78: ;
    goto label_0x109a90;

label_0x109a84: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"预览 · %@");
    r12 = DYMsg(self, @selector(stageTagLabel));
    r13 = DYMsg(r12, @selector(setText:), r11);
    r14 = DYMsg(self, @selector(stageBackdrop));
    r15 = DYMsg(r14, @selector(isLightBackdrop));
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(window));
    if (!r17) goto label_0x109b80;
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(window));
    r20 = DYMsg(r19, @selector(safeAreaInsets));
    if (d9 <= 16) goto label_0x109b84;
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(window));
    r23 = DYMsg(r22, @selector(safeAreaInsets));
    goto label_0x109bc0;

label_0x109b84: ;
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(r24, @selector(safeAreaInsets));
    if (d9 <= 16) goto label_0x109bc8;
    r26 = DYMsg(self, @selector(view));
    r27 = DYMsg(r26, @selector(safeAreaInsets));
    goto label_0x109bd0;

label_0x109bc8: ;
    r28 = DYMsg(self, @selector(kind));
    if (r28 != 2) goto label_0x109c04;
    r29 = DYMsg(self, @selector(buildFullProfilePagePreviewForMode:refW:safeTop:isLight:outHeight:), rebuildPreviewForIndex, r15, &local_0x10, v5, v6);
    goto label_0x109cd4;
    r30 = DYMsg(self, @selector(kind));
    if (r30 != 4) goto label_0x109c30;
    r31 = DYMsg(self, @selector(buildFullChatPagePreviewForStyle:refW:isLight:outHeight:), rebuildPreviewForIndex, r15, &local_0x10, v5);
    goto label_0x109cd4;
    r32 = DYMsg(self, @selector(kind));
    if (!r32) goto label_0x109c88;
    r33 = DYMsg(self, @selector(kind));
    if (r33 != 5) goto label_0x109ca8;
    r34 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r35 = DYMsg(r34, @selector(headerMode));
    r36 = DYMsg(self, @selector(buildFullMessagePagePreviewForMode:listStyle:refW:isLight:outHeight:), r35, rebuildPreviewForIndex, r15, &local_0x10, v6);
    if (r36) goto label_0x109cdc;
    goto label_0x109dd8;

label_0x109c88: ;
    r37 = DYMsg(self, @selector(buildFullMessagePagePreviewForMode:refW:isLight:outHeight:), rebuildPreviewForIndex, r36, &local_0x10, v5);
    goto label_0x109cd4;
    r38 = DYMsg(self, @selector(kind));
    if (r38 != 3) goto label_0x109dec;
    r39 = DYMsg(self, @selector(buildFullUserDetailPagePreviewForStyle:refW:safeTop:isLight:outHeight:), rebuildPreviewForIndex, r36, &local_0x10, v5, v6);

label_0x109cd4: ;
    if (!v0) goto label_0x109dd8;
    r40 = DYMsg(self, @selector(kind));
    if (r40 == 4) goto label_0x109cf4;
    r41 = DYMsg(self, @selector(kind));
    if (r41 != 5) goto label_0x109cfc;

label_0x109cf4: ;
    goto label_0x109d08;
    r42 = DYMsg(self, @selector(kind));

label_0x109d08: ;
    r43 = DYMsg(v0, @selector(setUserInteractionEnabled:), v2);
    r44 = DYMsg(self, @selector(setActivePreviewView:), v0);
    r45 = DYMsg(self, @selector(setActiveNaturalSize:), v0);
    r46 = DYMsg(self, @selector(stageScroll));
    r47 = DYMsg(r46, @selector(addSubview:), v0);
    r48 = DYMsg(self, @selector(view));
    r49 = DYMsg(r48, @selector(setNeedsLayout));
    r50 = DYMsg(self, @selector(layoutActivePreviewInStage));
    r51 = DYMsg(self, @selector(isFullScrollableWorkshop));
    if (!r51) goto label_0x109dcc;
    r52 = DYMsg(self, @selector(stageScroll));
    r53 = DYMsg(r52, @selector(contentSize));
    r54 = DYMsg(self, @selector(stageScroll));
    r55 = DYMsg(r54, @selector(bounds));
    r56 = DYMsg(self, @selector(stageScroll));
    r57 = DYMsg(r56, @selector(setContentOffset:), v0);

label_0x109dcc: ;
    r58 = DYMsg(self, @selector(syncStageMistOverlays));
    if (stack_chk_guard != stack_chk_guard) goto label_0x109eb0;
    return;
    r59 = DYMsg(self, @selector(kind));
    if (r59 != 1) goto label_0x109dd8;
    r60 = DYMsg(DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 180));
    r61 = DYMsg(r60, @selector(setCardInstanceId:), @"__dyins_preview_board__");
    r62 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r56);
    r63 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x18, 1);
    r64 = DYMsg(r60, @selector(setInstanceConfig:), r63);
    r65 = DYMsg(r60, @selector(reloadFromConfig));
    r66 = DYMsg(r60, @selector(preferredHeight));
    r67 = DYMsg(r60, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 180));
    r68 = DYMsg(r60, @selector(setCardVisibleOnScreen:), 1);
    r69 = DYMsg(r60, @selector(setNeedsLayout));
    r70 = DYMsg(r60, @selector(layoutIfNeeded));
    if (!r60) goto label_0x109dd8;
    goto label_0x109cdc;

label_0x109eb0: ;

label_0x109a8c: ;
label_0x109a90: ;
label_0x109b80: ;
label_0x109bc0: ;
label_0x109bd0: ;
label_0x109c04: ;
label_0x109c30: ;
label_0x109ca8: ;
label_0x109cdc: ;
label_0x109cfc: ;
label_0x109dd8: ;
label_0x109dec: ;
    return;
}

// [0x109eb4..0x10a384]
- (void)layoutActivePreviewInStage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x108, local_0x60, local_0xd0;
    DYVal stack_chk_guard, v2, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(activePreviewView));
    if (!r1) goto label_0x10a358;
    r2 = DYMsg(self, @selector(stageScroll));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30);
    r5 = DYMsg(self, @selector(stageScroll));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, v30);
    if (d13 > 40) goto label_0x10a358;
    r8 = DYMsg(self, @selector(activeNaturalSize));
    r9 = DYMsg(self, @selector(activeNaturalSize));
    r10 = DYMsg(self, @selector(isFullScrollableWorkshop));
    if (!r10) goto label_0x109fec;
    r11 = DYMsg(r1, @selector(setTransform:), &local_0xd0);
    r12 = DYMsg(r1, @selector(setBounds:), &local_0xd0);
    r13 = DYMsg(r1, @selector(setNeedsLayout));
    r14 = DYMsg(r1, @selector(layoutIfNeeded));
    r15 = DYMsg(r1, @selector(setCenter:), &local_0xd0);
    r16 = DYCallSDK(CGAffineTransformMakeScale, r15, v30, &local_0xd0);
    r17 = DYMsg(r1, @selector(setTransform:), &local_0xd0);
    goto label_0x10a338;

label_0x109fec: ;
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(window));
    if (!r19) goto label_0x10a080;
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(window));
    r22 = DYMsg(r21, @selector(safeAreaInsets));
    if (d10 <= 16) goto label_0x10a084;
    r23 = DYMsg(self, @selector(view));
    r24 = DYMsg(r23, @selector(window));
    r25 = DYMsg(r24, @selector(safeAreaInsets));
    goto label_0x10a0c0;

label_0x10a084: ;
    r26 = DYMsg(self, @selector(view));
    r27 = DYMsg(r26, @selector(safeAreaInsets));
    if (d10 <= 16) goto label_0x10a0c8;
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(safeAreaInsets));
    goto label_0x10a0d0;

label_0x10a0c8: ;

label_0x10a0d0: ;
    r30 = DYMsg(objc_getClass("TKKSUserDetailHeaderView"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r1, r30);
    if (!(r31 & 1)) goto label_0x10a104;
    r32 = DYMsg(r1, @selector(preferredHeightForWidth:safeAreaTop:), v2, v3);
    r33 = DYMsg(self, @selector(setActiveNaturalSize:), v2);
    r34 = DYMsg(r1, @selector(setTransform:), &local_0xd0);
    r35 = DYMsg(r1, @selector(setBounds:), &local_0xd0);
    r36 = DYMsg(r1, @selector(setNeedsLayout));
    r37 = DYMsg(r1, @selector(layoutIfNeeded));
    r38 = DYMsg(self, @selector(kind));
    if (r38 != 3) goto label_0x10a240;
    r39 = DYMsg(r1, @selector(subviews));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x108, 16);
    if (!r40) goto label_0x10a250;

label_0x10a184: ;
    if ((*DYVal(v8)) == DYVal(CGAffineTransformIdentity)) goto label_0x10a194;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x10a194: ;
    r42 = DYMsg(v8[0], @selector(isHidden));
    if ((r42 & 1)) goto label_0x10a220;
    r43 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x10a220;
    r44 = DYMsg(v8[0], @selector(frame));
    if (d2 > d13) goto label_0x10a220;
    if (d1 >= d13) goto label_0x10a220;
    r45 = DYCallSDK(CGRectGetMinY, r44);
    if (d0 <= d9) goto label_0x10a1fc;
    r46 = DYCallSDK(CGRectGetMinY, r45);

label_0x10a1fc: ;
    r47 = DYCallSDK(CGRectGetMaxY);
    if (d0 <= d12) goto label_0x10a220;
    r48 = DYCallSDK(CGRectGetMaxY, r47);
    if ((0 + 1) < r40) goto label_0x10a188;
    r49 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x108, 16);
    if (r49) goto label_0x10a184;
    goto label_0x10a25c;
    goto label_0x10a268;

label_0x10a268: ;
    r50 = DYMsg(r1, @selector(setCenter:), v2);
    r51 = DYCallSDK(CGAffineTransformMakeScale, r50);
    r52 = DYMsg(r1, @selector(setTransform:), &local_0xd0);

label_0x10a338: ;
    r53 = DYMsg(self, @selector(stageScroll));
    r54 = DYMsg(r53, @selector(setContentSize:), v2);
    if (stack_chk_guard != v8) goto label_0x10a380;
    return;

label_0x10a380: ;

label_0x10a080: ;
label_0x10a0c0: ;
label_0x10a104: ;
label_0x10a188: ;
label_0x10a220: ;
label_0x10a240: ;
label_0x10a250: ;
label_0x10a25c: ;
label_0x10a358: ;
    return;
}

// [0x10a384..0x10a3e4]
- (void)handleBack {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x10a3d4;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(popViewControllerAnimated:), 1);
    return;

label_0x10a3d4: ;
    DYMsg(v0, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x10a3e4..0x10a43c]
- (void)handleApply {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(onApply));
    if (!r1) goto label_0x10a42c;
    r2 = DYMsg(self, @selector(onApply));
    r3 = DYMsg(self, @selector(selectedIndex));
    (r2[0x10])(r2, r3);
    return;

label_0x10a42c: ;
    DYMsg(self, @selector(handleBack));
    return;
}

// [0x10a43c..0x10a4cc]
- (void)scrollPreviewToBottomAnimated:(BOOL)scrollPreviewToBottomAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v3;
    r1 = DYMsg(self, @selector(isFullScrollableWorkshop));
    if (!r1) goto label_0x10a4c4;
    r2 = DYMsg(self, @selector(stageScroll));
    r3 = DYMsg(r2, @selector(contentSize));
    r4 = DYMsg(self, @selector(stageScroll));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(self, @selector(stageScroll));
    r7 = DYMsg(r6, @selector(setContentOffset:animated:), scrollPreviewToBottomAnimated, v3);
    return;

label_0x10a4c4: ;
    return;
}

// [0x10a4cc..0x10a518]
- (void)handlePreviewPlusTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(chatPreviewPanelMode));
    r2 = DYMsg(self, @selector(setChatPreviewPanelMode:), (r1 != 1));
    r3 = DYMsg(self, @selector(selectedIndex));
    r4 = DYMsg(self, @selector(rebuildPreviewForIndex:), r3);
    r5 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r5 < 1) goto label_0x10a510;
    DYMsg(self, @selector(scrollPreviewToBottomAnimated:), 1);
    return;

label_0x10a510: ;
    return;
}

// [0x10a518..0x10a568]
- (void)handlePreviewEmojiTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(chatPreviewPanelMode));
    r2 = DYMsg(self, @selector(setChatPreviewPanelMode:), ((r1 == 2) ? DYVal(0 ) : DYVal(2)));
    r3 = DYMsg(self, @selector(selectedIndex));
    r4 = DYMsg(self, @selector(rebuildPreviewForIndex:), r3);
    r5 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r5 < 1) goto label_0x10a560;
    DYMsg(self, @selector(scrollPreviewToBottomAnimated:), 1);
    return;

label_0x10a560: ;
    return;
}

// [0x10a568..0x10a5a8]
- (void)handlePreviewPanelSwitchTap:(id)handlePreviewPanelSwitchTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(handlePreviewPanelSwitchTap, @selector(tag));
    r2 = DYMsg(self, @selector(setChatPreviewPanelMode:), r1);
    r3 = DYMsg(self, @selector(selectedIndex));
    r4 = DYMsg(self, @selector(rebuildPreviewForIndex:), r3);
    r5 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r5 < 1) goto label_0x10a5a0;
    DYMsg(self, @selector(scrollPreviewToBottomAnimated:), 1);
    return;

label_0x10a5a0: ;
    return;
}

// [0x10a5a8..0x10a658] // Keys: DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear
- (void)handleInlineGlassSegment:(id)handleInlineGlassSegment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(handleInlineGlassSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(handleInlineGlassSegment, @selector(tag));
    if (r2 != 0x3ef) goto label_0x10a624;
    r3 = hook_or_fn_0x114470(@"DYInsChatPanelGlass", @"DYInsChatPanelGlassClear", r1);
    r4 = hook_or_fn_0x4e4ed8(r3, @"DYInsChatPanelGlassClear", r1);
    r5 = hook_or_fn_0x4ce020(r4, @"DYInsChatPanelGlassClear", r1);
    if (r1 < 1) goto label_0x10a5fc;
    r6 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r6) goto label_0x10a5fc;
    r7 = DYMsg(self, @selector(setChatPreviewPanelMode:), 1);
    r8 = DYMsg(self, @selector(selectedIndex));
    r9 = DYMsg(self, @selector(rebuildPreviewForIndex:), r8);
    r10 = DYMsg(self, @selector(chatPreviewPanelMode));
    if (r10 < 1) goto label_0x10a64c;
    r11 = DYMsg(self, @selector(scrollPreviewToBottomAnimated:), 1);
    goto label_0x10a64c;
    r12 = DYMsg(handleInlineGlassSegment, @selector(tag));
    if (r12 != 0x3f0) goto label_0x10a64c;
    r13 = hook_or_fn_0x114470(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear", r1);
    r14 = hook_or_fn_0x4866cc(r13, @"DYInsChatLiquidBubbleClear", r1);
    r15 = DYMsg(self, @selector(selectedIndex));
    r16 = DYMsg(self, @selector(rebuildPreviewForIndex:), r15);

label_0x10a64c: ;
    return;

label_0x10a5fc: ;
label_0x10a624: ;
    return;
}

// [0x10a658..0x10a708]
- (void)handleInlineInfoButton:(id)handleInlineInfoButton {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(handleInlineInfoButton, @selector(tag));
    if (r1 != 0x2329) goto label_0x10a6f4;
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"知道了", 0, 0);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"exclamationmark.circle", @"气泡提示", @"为防止影响气泡效果，请恢复官方原版气泡。", r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x10a704;
    return;

label_0x10a704: ;

label_0x10a6f4: ;
    return;
}

// [0x10a708..0x10a77c] // Keys: DYInsDYskinChatTimelineSide
- (void)handleTimelineSideSegment:(id)handleTimelineSideSegment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(handleTimelineSideSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatTimelineSide:), (r1 == 1));
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(setInteger:forKey:), (r1 == 1), @"DYInsDYskinChatTimelineSide");
    r6 = DYMsg(r4, @selector(synchronize));
    r7 = DYMsg(r2, @selector(notifyChange));
    r8 = DYMsg(self, @selector(selectedIndex));
    r9 = DYMsg(self, @selector(rebuildPreviewForIndex:), r8);
    return;
}

// [0x10a77c..0x10ac0c] // Keys: DYInsDYskinChatQuickActionGlass, DYInsDYskinFeatherMistAll, DYInsDYskinMistPreviewEnabled, DYInsDYskinMsgBubbleWall
- (void)handleInlineSwitch:(id)handleInlineSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal v2, v30, v8;
    r1 = DYMsg(handleInlineSwitch, @selector(isOn));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(handleInlineSwitch, @selector(tag));
    if ((r4 - 0xbb9) <= 21) goto label_0x10a820;
    if ((r4 - 0x7d1) <= 8) goto label_0x10a84c;
    if ((r4 - 0xfa1) > 7) goto label_0x10a878;
    ((0x10a814 + (DYVal(0x5c21e1)[(r4 - 0xfa1)] << 2)))(handleInlineSwitch, v30, handleInlineSwitch);
    return;
    r5 = DYMsg(r2, @selector(setChatTopMistEnabled:), r1);
    goto label_0x10a914;

label_0x10a820: ;
    ((0x10a838 + (DYVal(0x5c21cb)[v8] << 2)))();
    return;
    r6 = DYMsg(r2, @selector(setShowDailySkylightCard:), r1);
    goto label_0x10abd8;

label_0x10a84c: ;
    ((0x10a864 + (DYVal(0x5c21c2)[v8] << 2)))();
    return;
    r7 = DYMsg(r2, @selector(setProfilePurifyEnabled:), r1);
    goto label_0x10abd8;

label_0x10a878: ;
    if ((r4 - 0x3e9) > 5) goto label_0x10a8b0;
    ((0x10a89c + (DYVal(0x5c21bc)[(r4 - 0x3e9)] << 2)))();
    return;
    r8 = DYMsg(r2, @selector(setChatShowTimelineAxisLine:), r1);
    goto label_0x10abd8;

label_0x10a8b0: ;
    if (r4 != 0x1003) goto label_0x10abdc;
    r9 = DYMsg(r3, @selector(setBool:forKey:), r1, @"DYInsDYskinMistPreviewEnabled");
    r10 = DYMsg(r3, @selector(synchronize));
    goto label_0x10a988;
    r11 = DYMsg(r2, @selector(setProfileBottomMistEnabled:), r1);
    goto label_0x10a914;
    r12 = DYMsg(r2, @selector(setMsgTopMistEnabled:), r1);
    goto label_0x10a914;
    r13 = DYMsg(r2, @selector(setProfileTopMistEnabled:), r1);
    goto label_0x10a914;
    r14 = DYMsg(r2, @selector(setMsgBottomMistEnabled:), r1);
    goto label_0x10a914;
    r15 = DYMsg(r2, @selector(setUserDetailTopMistEnabled:), r1);
    goto label_0x10a914;
    r16 = DYMsg(r2, @selector(setChatBottomMistEnabled:), r1);

label_0x10a914: ;
    r17 = DYMsg(r2, @selector(chatTopMistEnabled));
    if ((r17 & 1)) goto label_0x10a95c;
    r18 = DYMsg(r2, @selector(chatBottomMistEnabled));
    if ((r18 & 1)) goto label_0x10a95c;
    r19 = DYMsg(r2, @selector(msgTopMistEnabled));
    if ((r19 & 1)) goto label_0x10a95c;
    r20 = DYMsg(r2, @selector(msgBottomMistEnabled));
    if ((r20 & 1)) goto label_0x10a95c;
    r21 = DYMsg(r2, @selector(profileTopMistEnabled));
    if ((r21 & 1)) goto label_0x10a95c;
    r22 = DYMsg(r2, @selector(profileBottomMistEnabled));
    if (!(r22 & 1)) goto label_0x10abfc;

label_0x10a95c: ;

label_0x10a960: ;
    r23 = DYMsg(r3, @selector(setBool:forKey:), v2, @"DYInsDYskinFeatherMistAll");
    r24 = DYMsg(r3, @selector(synchronize));
    r25 = DYMsg(self, @selector(tableView));
    r26 = DYMsg(r25, @selector(reloadData));

label_0x10a988: ;
    r27 = DYMsg(self, @selector(syncStageMistOverlays));
    goto label_0x10abec;
    r28 = DYMsg(r2, @selector(setRailDockedInList:), r25);
    goto label_0x10abe0;
    r29 = DYMsg(r2, @selector(hiddenMessageElements));
    goto label_0x10aa64;
    r30 = DYMsg(r2, @selector(setShowCoupleCard:), r25);
    goto label_0x10abd8;
    r31 = DYMsg(r2, @selector(hiddenMessageElements));
    goto label_0x10aa64;
    r32 = DYMsg(r2, @selector(hiddenMessageElements));
    goto label_0x10aa64;
    r33 = DYMsg(r2, @selector(setShowBoardPiecesCard:), r25);
    goto label_0x10abd8;
    r34 = DYMsg(r2, @selector(setShowCountdownBar:), r25);
    goto label_0x10abd8;
    r35 = DYMsg(r2, @selector(hiddenMessageElements));
    goto label_0x10aa68;
    r36 = DYMsg(r2, @selector(setShowBubbleWall:), r25);
    r37 = DYMsg(r3, @selector(setBool:forKey:), r25, @"DYInsDYskinMsgBubbleWall");
    goto label_0x10aa80;
    r38 = DYMsg(r2, @selector(setBubbleWallGravityEnabled:), r25);
    goto label_0x10abd8;
    r39 = DYMsg(r2, @selector(hiddenMessageElements));

label_0x10aa64: ;

label_0x10aa68: ;
    r40 = DYMsg(r2, @selector(setHiddenMessageElements:), v2);
    goto label_0x10abdc;
    r41 = DYMsg(r2, @selector(setMessageGroupingEnabled:), r25);
    r42 = DYMsg(r3, @selector(synchronize));
    r43 = DYMsg(self, @selector(tableView));
    r44 = DYMsg(r43, @selector(reloadData));
    goto label_0x10abe0;
    r45 = DYMsg(r2, @selector(setRailSeparateRowCards:), r43);
    goto label_0x10abe0;
    r46 = DYMsg(r3, @selector(setBool:forKey:), r43, @"DYInsProfileHideMixBar");
    r47 = DYMsg(r3, @selector(synchronize));
    r48 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r49 = DYMsg(r48, @selector(notifyChange));
    r50 = hook_or_fn_0x45686c(r48, r43, @"DYInsProfileHideMixBar");
    goto label_0x10abe0;
    r51 = DYMsg(r2, @selector(setProfileGridGlassEnabled:), r48);
    goto label_0x10abd8;
    r52 = DYMsg(r2, @selector(setProfileGridGlowEnabled:), r48);
    goto label_0x10abd8;
    r53 = DYMsg(r2, @selector(visibleProfileComponents));
    goto label_0x10ab64;
    r54 = DYMsg(r2, @selector(setProfileStatsGlowEnabled:), r48);
    goto label_0x10abd8;
    r55 = DYMsg(r2, @selector(visibleProfileComponents));
    goto label_0x10ab68;
    r56 = DYMsg(r2, @selector(visibleProfileComponents));
    goto label_0x10ab64;
    r57 = DYMsg(r2, @selector(visibleProfileComponents));

label_0x10ab64: ;

label_0x10ab68: ;
    r58 = DYMsg(r2, @selector(setVisibleProfileComponents:), v2);
    goto label_0x10abdc;
    r59 = DYMsg(r2, @selector(setChatHidePushGuide:), r48);
    goto label_0x10abd8;
    r60 = DYMsg(r2, @selector(setChatInputMarqueeEnabled:), r48);
    goto label_0x10abd8;
    r61 = DYMsg(r2, @selector(setChatHideQuickActionBar:), r48);
    goto label_0x10abd8;
    r62 = DYMsg(r2, @selector(setChatNicknameMarqueeEnabled:), r48);
    goto label_0x10abd8;
    r63 = DYMsg(r2, @selector(setChatQuickActionGlassEnabled:), r48);
    r64 = DYMsg(r3, @selector(setBool:forKey:), r48, @"DYInsDYskinChatQuickActionGlass");
    r65 = DYMsg(r3, @selector(synchronize));
    r66 = DYMsg(self, @selector(selectedIndex));
    r67 = DYMsg(self, @selector(rebuildPreviewForIndex:), r66);
    return;

label_0x10abfc: ;
    r68 = DYMsg(r2, @selector(userDetailTopMistEnabled));
    goto label_0x10a960;

label_0x10aa80: ;
label_0x10abd8: ;
label_0x10abdc: ;
label_0x10abe0: ;
label_0x10abec: ;
    return;
}

// [0x10ac0c..0x10ad40]
- (void)applyMistRulerValue:(NSInteger)applyMistRulerValue forTag:(NSInteger)forTag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if ((forTag + -5001) > 15) goto label_0x10ad34;
    ((0x10ac90 + (DYVal(0x5c21e9)[(forTag + -5001)] << 2)))(r1, _cmd, applyMistRulerValue, forTag);
    return;
    r2 = DYMsg(r1, @selector(setChatTopMistIntensity:), applyMistRulerValue);
    goto label_0x10ad34;
    r3 = DYMsg(r1, @selector(setChatBottomMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r4 = DYMsg(r1, @selector(setUserDetailTopMistIntensity:), applyMistRulerValue);
    goto label_0x10ad34;
    r5 = DYMsg(r1, @selector(setMsgBottomMistIntensity:), applyMistRulerValue);
    goto label_0x10ad34;
    r6 = DYMsg(r1, @selector(setChatBottomMistIntensity:), applyMistRulerValue);
    goto label_0x10ad34;
    r7 = DYMsg(r1, @selector(setMsgBottomMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r8 = DYMsg(r1, @selector(setUserDetailTopMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r9 = DYMsg(r1, @selector(setMsgTopMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r10 = DYMsg(r1, @selector(setMsgTopMistIntensity:), applyMistRulerValue);
    goto label_0x10ad34;
    r11 = DYMsg(r1, @selector(setChatTopMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r12 = DYMsg(r1, @selector(setProfileTopMistIntensity:), applyMistRulerValue);
    goto label_0x10ad34;
    r13 = DYMsg(r1, @selector(setProfileTopMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r14 = DYMsg(r1, @selector(setProfileBottomMistRange:), applyMistRulerValue);
    goto label_0x10ad34;
    r15 = DYMsg(r1, @selector(setProfileBottomMistIntensity:), applyMistRulerValue);

label_0x10ad34: ;
    return;
}

// [0x10ad40..0x10af1c]
- (void)presentMistRulerForDescriptor:(id)presentMistRulerForDescriptor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v29;
    if (!presentMistRulerForDescriptor) goto label_0x10af00;
    r1 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"type");
    r2 = DYMsg(r1, @selector(isEqualToString:), @"ruler");
    if (!r2) goto label_0x10af00;
    r3 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"title");
    r4 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"unit");
    r5 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"min");
    r6 = DYMsg(r5, @selector(integerValue));
    r7 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"max");
    r8 = DYMsg(r7, @selector(integerValue));
    r9 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"def");
    r10 = DYMsg(r9, @selector(integerValue));
    r11 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"val");
    r12 = DYMsg(r11, @selector(integerValue));
    r13 = DYMsg(presentMistRulerForDescriptor, @selector(objectForKeyedSubscript:), @"tag");
    r14 = DYMsg(r13, @selector(integerValue));
    *(v29 - 0x68) = /* weak */ self;
    r15 = hook_or_fn_0x4c3af8(self, ((r3 == 0) ? DYVal(@"调节" ) : DYVal(r3)), @"tag");
    return;
    r16 = __Unwind_Resume(presentMistRulerForDescriptor, ((r3 == 0) ? DYVal(@"调节" ) : DYVal(r3)), @"tag");

label_0x10af00: ;
    return;
}

// [0x10af1c..0x10bd80] // Keys: DYInsDYskinMistPreviewEnabled
- (id)mistRowsForCurrentKind {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal local_0x100, local_0x120, local_0x1c0, local_0x200, local_0x240, local_0x260, local_0x280, local_0x2c0, local_0x300, local_0x340, local_0x380, local_0x3a0;
    DYVal local_0x440, local_0x480, local_0x4c0, local_0x4e0, local_0x500, local_0x540, local_0x580, local_0x5c0, local_0x600, local_0x620, local_0x6c0, local_0x700;
    DYVal local_0x740, local_0x760, local_0x780, local_0x7c0, local_0x80, local_0x800, local_0x840, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsDYskinMistPreviewEnabled");
    r5 = DYMsg(self, @selector(kind));
    if (r5 == 4) goto label_0x10afd4;
    r6 = DYMsg(self, @selector(kind));
    if (!r6) goto label_0x10afd4;
    r7 = DYMsg(self, @selector(kind));
    if (r7 == 5) goto label_0x10afd4;
    r8 = DYMsg(self, @selector(kind));
    if (r8 == 2) goto label_0x10afd4;
    r9 = DYMsg(self, @selector(kind));
    if (r9 != 3) goto label_0x10b03c;

label_0x10afd4: ;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r4);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0xa0), 4);
    r12 = DYMsg(r2, @selector(addObject:), r11);
    r13 = DYMsg(self, @selector(kind));
    if (r13 != 4) goto label_0x10b420;
    r14 = DYMsg(r1, @selector(chatTopMistEnabled));
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r14);
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xc0), (v29 - 0xe0), 4);
    r17 = DYMsg(r2, @selector(addObject:), r16);
    r18 = DYMsg(r1, @selector(chatTopMistEnabled));
    if (!r18) goto label_0x10b248;
    r19 = DYMsg(r1, @selector(chatTopMistIntensity));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r16);
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x840, &local_0x800, 8);
    r22 = DYMsg(r2, @selector(addObject:), r21);
    r23 = DYMsg(r1, @selector(chatTopMistRange));
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r21);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x7c0, &local_0x780, 8);
    r26 = DYMsg(r2, @selector(addObject:), r25);

label_0x10b248: ;
    r27 = DYMsg(r1, @selector(chatBottomMistEnabled));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r27);
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x760, &local_0x740, 4);
    r30 = DYMsg(r2, @selector(addObject:), r29);
    r31 = DYMsg(r1, @selector(chatBottomMistEnabled));
    if (!r31) goto label_0x10b810;
    r32 = DYMsg(r1, @selector(chatBottomMistIntensity));
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r29);
    r34 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x700, &local_0x6c0, 8);
    r35 = DYMsg(r2, @selector(addObject:), r34);
    r36 = DYMsg(r1, @selector(chatBottomMistRange));
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r34);
    goto label_0x10b7f4;
    r38 = DYMsg(r37, @selector(kind));
    if (!r38) goto label_0x10b438;
    r39 = DYMsg(r37, @selector(kind));
    if (r39 != 5) goto label_0x10b82c;

label_0x10b438: ;
    r40 = DYMsg(@selector(iconOnlyMode), @selector(msgTopMistEnabled));
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r40);
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x620, &local_0x600, 4);
    r43 = DYMsg(r1, @selector(addObject:), r42);
    r44 = DYMsg(@selector(iconOnlyMode), @selector(msgTopMistEnabled));
    if (!r44) goto label_0x10b630;
    r45 = DYMsg(@selector(iconOnlyMode), @selector(msgTopMistIntensity));
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r42);
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x5c0, &local_0x580, 8);
    r48 = DYMsg(r1, @selector(addObject:), r47);
    r49 = DYMsg(@selector(iconOnlyMode), @selector(msgTopMistRange));
    r50 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r47);
    r51 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x540, &local_0x500, 8);
    r52 = DYMsg(r1, @selector(addObject:), r51);

label_0x10b630: ;
    r53 = DYMsg(@selector(iconOnlyMode), @selector(msgBottomMistEnabled));
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r53);
    r55 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x4e0, &local_0x4c0, 4);
    r56 = DYMsg(r1, @selector(addObject:), r55);
    r57 = DYMsg(@selector(iconOnlyMode), @selector(msgBottomMistEnabled));
    if (!r57) goto label_0x10b810;
    r58 = DYMsg(@selector(iconOnlyMode), @selector(msgBottomMistIntensity));
    r59 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r55);
    r60 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x480, &local_0x440, 8);
    r61 = DYMsg(r1, @selector(addObject:), r60);
    r62 = DYMsg(@selector(iconOnlyMode), @selector(msgBottomMistRange));
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r60);

label_0x10b7f4: ;
    r64 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, 8);
    r65 = DYMsg(r1, @selector(addObject:), r64);
    if (stack_chk_guard != v8) goto label_0x10bd7c;
    return r1;
    r66 = DYMsg(r63, @selector(kind));
    if (r66 != 2) goto label_0x10bbec;
    r67 = DYMsg(@"unit", @selector(profileTopMistEnabled));
    r68 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r67);
    r69 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3a0, &local_0x380, 4);
    r70 = DYMsg(r1, @selector(addObject:), r69);
    r71 = DYMsg(@"unit", @selector(profileTopMistEnabled));
    if (!r71) goto label_0x10ba38;
    r72 = DYMsg(@"unit", @selector(profileTopMistIntensity));
    r73 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r69);
    r74 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x340, &local_0x300, 8);
    r75 = DYMsg(r1, @selector(addObject:), r74);
    r76 = DYMsg(@"unit", @selector(profileTopMistRange));
    r77 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r74);
    r78 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2c0, &local_0x280, 8);
    r79 = DYMsg(r1, @selector(addObject:), r78);

label_0x10ba38: ;
    r80 = DYMsg(@"unit", @selector(profileBottomMistEnabled));
    r81 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r80);
    r82 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x260, &local_0x240, 4);
    r83 = DYMsg(r1, @selector(addObject:), r82);
    r84 = DYMsg(@"unit", @selector(profileBottomMistEnabled));
    if (!r84) goto label_0x10b810;
    r85 = DYMsg(@"unit", @selector(profileBottomMistIntensity));
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r82);
    r87 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x200, &local_0x1c0, 8);
    r88 = DYMsg(r1, @selector(addObject:), r87);
    r89 = DYMsg(@"unit", @selector(profileBottomMistRange));
    r90 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r87);
    goto label_0x10b7f4;
    r91 = DYMsg(r90, @selector(kind));
    if (r91 != 3) goto label_0x10b810;
    r92 = DYMsg(@"unit", @selector(userDetailTopMistEnabled));
    r93 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r92);
    r94 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x120, &local_0x100, 4);
    r95 = DYMsg(r1, @selector(addObject:), r94);
    r96 = DYMsg(@"unit", @selector(userDetailTopMistEnabled));
    if (!r96) goto label_0x10b810;
    r97 = DYMsg(@"unit", @selector(userDetailTopMistIntensity));
    r98 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r94);
    r99 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xc0, &local_0x80, 8);
    r100 = DYMsg(r1, @selector(addObject:), r99);
    r101 = DYMsg(@"unit", @selector(userDetailTopMistRange));
    r102 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r99);
    goto label_0x10b7f4;

label_0x10bd7c: ;

label_0x10b03c: ;
label_0x10b420: ;
label_0x10b810: ;
label_0x10b82c: ;
label_0x10bbec: ;
    return (id)DYVal();
}

// [0x10bd80..0x10c100]
- (void)presentChatTimelineNickColorPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x20, local_0x58, local_0x90, local_0xd8, local_0xe0;
    DYVal stack_chk_guard, v2, v6, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatTimelineNicknameColorHex));
    *&local_0xd8 = /* weak */ self;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xe0, 16);
    if (!r4) goto label_0x10bf7c;

label_0x10be18: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x10be30;
    r5 = DYCallSDK(objc_enumerationMutation, @[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]]);

label_0x10be30: ;
    r6 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r8 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(uppercaseString));
    r9 = DYMsg(r7, @selector(uppercaseString));
    r10 = DYMsg(r8, @selector(isEqualToString:), r9);
    if (!r10) goto label_0x10beb4;
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ✓");
    goto label_0x10bebc;
    r12 = DYMsg(r7, @selector(length));
    if (!r12) goto label_0x10becc;
    goto label_0x10bedc;
    r13 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));

label_0x10bedc: ;
    r14 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r6, ((r13 == 0) ? 1 : (1 + 1)), &local_0x58);
    r15 = DYMsg(r3, @selector(addObject:), r14);
    if ((0 + 1) < r4) goto label_0x10be1c;
    r16 = DYMsg(@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xe0, 16);
    if (r16) goto label_0x10be18;

label_0x10bf7c: ;
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义十六进制色值...", 0, &local_0x20);
    r18 = DYMsg(r3, @selector(addObject:), r17);
    r19 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r20 = DYMsg(r3, @selector(addObject:), r19);
    r21 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (!r21) goto label_0x10c040;
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前颜色：%@");
    goto label_0x10c048;

label_0x10c040: ;

label_0x10c048: ;
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), v2, @"paintpalette", @"时间轴昵称自定义颜色", @"当前跟随明暗自动配色", v6);
    if (!r21) goto label_0x10c070;
    if (stack_chk_guard != v8) goto label_0x10c0a4;
    return;

label_0x10c0a4: ;
    goto label_0x10c0ec;
    goto label_0x10c0ec;
    goto label_0x10c0f0;
    goto label_0x10c0f0;
    goto label_0x10c0ec;
    goto label_0x10c0ec;
    goto label_0x10c0ec;
    goto label_0x10c0ec;
    goto label_0x10c0ec;
    goto label_0x10c0ec;
    goto label_0x10c0f0;

label_0x10c0ec: ;
    goto label_0x10c0fc;
    r24 = __Unwind_Resume(&local_0xd8);

label_0x10be1c: ;
label_0x10beb4: ;
label_0x10bebc: ;
label_0x10becc: ;
label_0x10c070: ;
label_0x10c0f0: ;
label_0x10c0fc: ;
    return;
}

// [0x10c100..0x10c2a8]
- (void)presentProfileBgModePicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x48;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileBackgroundMode));
    *&local_0x48 = /* weak */ self;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(@[@"自定义共享壁纸", @"封面全屏延展流光"], @selector(count));
    if (0 >= r4) goto label_0x10c23c;
    if (r2 != 0) goto label_0x10c1c8;
    r5 = DYMsg(@[@"自定义共享壁纸", @"封面全屏延展流光"], @selector(objectAtIndexedSubscript:), r2);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ✓");
    goto label_0x10c1dc;
    r7 = DYMsg(@[@"自定义共享壁纸", @"封面全屏延展流光"], @selector(objectAtIndexedSubscript:), 0);

label_0x10c1dc: ;
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r7, 1, &local_0x10);
    r9 = DYMsg(r3, @selector(addObject:), r8);
    goto label_0x10c178;
    r10 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r11 = DYMsg(r3, @selector(addObject:), r10);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"photo.artframe", @"主页背景来源", 0, r3);
    return;
    goto label_0x10c290;
    goto label_0x10c290;

label_0x10c290: ;
    goto label_0x10c2a0;
    r13 = __Unwind_Resume(v0);

label_0x10c178: ;
label_0x10c1c8: ;
label_0x10c23c: ;
label_0x10c2a0: ;
    return;
}

// [0x10c2a8..0x10c450]
- (void)presentBoardCardStylePicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x48;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(boardCardStyle));
    *&local_0x48 = /* weak */ self;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"], @selector(count));
    if (0 >= r4) goto label_0x10c3e4;
    if (r2 != 0) goto label_0x10c370;
    r5 = DYMsg(@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"], @selector(objectAtIndexedSubscript:), r2);
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ✓");
    goto label_0x10c384;
    r7 = DYMsg(@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"], @selector(objectAtIndexedSubscript:), 0);

label_0x10c384: ;
    r8 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r7, 1, &local_0x10);
    r9 = DYMsg(r3, @selector(addObject:), r8);
    goto label_0x10c320;
    r10 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r11 = DYMsg(r3, @selector(addObject:), r10);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"rectangle.stack", @"手账主题卡片样式", 0, r3);
    return;
    goto label_0x10c438;
    goto label_0x10c438;

label_0x10c438: ;
    goto label_0x10c448;
    r13 = __Unwind_Resume(v0);

label_0x10c320: ;
label_0x10c370: ;
label_0x10c3e4: ;
label_0x10c448: ;
    return;
}

// [0x10c450..0x10d368]
- (id)chatStyleTuningRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal local_0x0, local_0x100, local_0x140, local_0x180, local_0x1a8, local_0x1d0, local_0x1f0, local_0x20, local_0x210, local_0x250, local_0x290, local_0x2b0;
    DYVal local_0x2d0, local_0x2f0, local_0x310, local_0x350, local_0x390, local_0x3b0, local_0x3d0, local_0x40, local_0x410, local_0x450, local_0x490, local_0x4d0;
    DYVal local_0x510, local_0x550, local_0x570, local_0x590, local_0x5d0, local_0x60, local_0x610, local_0x638, local_0x660, local_0x688, local_0x6b0, local_0x6f0;
    DYVal local_0x730, local_0x770, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(selectedIndex));
    if (r3 != 2) goto label_0x10d348;
    r4 = DYMsg(r1, @selector(telegramGroupHeaderEnabled));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r4);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xb0), 4);
    r7 = DYMsg(r2, @selector(addObject:), r6);
    r8 = DYMsg(r1, @selector(telegramAvatarShapeMode));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r8);
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xd8), (v29 - 0x100), 5);
    r11 = DYMsg(r2, @selector(addObject:), r10);
    r12 = DYMsg(r1, @selector(telegramAvatarShape));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r12);
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x770, &local_0x730, 8);
    r15 = DYMsg(r2, @selector(addObject:), r14);
    r16 = DYMsg(r1, @selector(telegramAvatarSize));
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r14);
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x6f0, &local_0x6b0, 8);
    r19 = DYMsg(r2, @selector(addObject:), r18);
    r20 = DYMsg(r1, @selector(telegramAvatarAlign));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r20);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x688, &local_0x660, 5);
    r23 = DYMsg(r2, @selector(addObject:), r22);
    r24 = DYMsg(r1, @selector(telegramDateFormat));
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r24);
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x638, &local_0x610, 5);
    r27 = DYMsg(r2, @selector(addObject:), r26);
    r28 = DYMsg(r1, @selector(telegramHeaderFontSize));
    r29 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r26);
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x5d0, &local_0x590, 8);
    r31 = DYMsg(r2, @selector(addObject:), r30);
    r32 = DYMsg(r1, @selector(telegramHeaderColorHex));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x10c9b4;
    r34 = DYMsg(r1, @selector(telegramHeaderColorHex));
    goto label_0x10c9bc;

label_0x10c9b4: ;

label_0x10c9bc: ;
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x570, &local_0x550, 4);
    r36 = DYMsg(r2, @selector(addObject:), r35);
    if (!r33) goto label_0x10c9f0;
    r37 = DYMsg(r1, @selector(telegramGroupSpacing));
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r35);
    r39 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x510, &local_0x4d0, 8);
    r40 = DYMsg(r2, @selector(addObject:), r39);
    r41 = DYMsg(r1, @selector(telegramMessageSpacing));
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r39);
    r43 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x490, &local_0x450, 8);
    r44 = DYMsg(r2, @selector(addObject:), r43);
    r45 = DYMsg(r1, @selector(telegramBubbleMargin));
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r43);
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x410, &local_0x3d0, 8);
    r48 = DYMsg(r2, @selector(addObject:), r47);
    r49 = DYMsg(r1, @selector(telegramSmallTimeEnabled));
    r50 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r49);
    r51 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3b0, &local_0x390, 4);
    r52 = DYMsg(r2, @selector(addObject:), r51);
    r53 = DYMsg(r1, @selector(telegramSmallTimeFontSize));
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r51);
    r55 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x350, &local_0x310, 8);
    r56 = DYMsg(r2, @selector(addObject:), r55);
    r57 = DYMsg(r1, @selector(telegramSmallTimeColorHex));
    r58 = DYMsg(r57, @selector(length));
    if (!r58) goto label_0x10ce3c;
    r59 = DYMsg(r1, @selector(telegramSmallTimeColorHex));
    goto label_0x10ce44;

label_0x10ce3c: ;

label_0x10ce44: ;
    r60 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2f0, &local_0x2d0, 4);
    r61 = DYMsg(r2, @selector(addObject:), r60);
    if (!r58) goto label_0x10ce78;
    r62 = DYMsg(r1, @selector(telegramNamePillEnabled));
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r62);
    r64 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2b0, &local_0x290, 4);
    r65 = DYMsg(r2, @selector(addObject:), r64);
    r66 = DYMsg(r1, @selector(telegramNamePillAlpha));
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r64);
    r68 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x250, &local_0x210, 8);
    r69 = DYMsg(r2, @selector(addObject:), r68);
    r70 = DYMsg(r1, @selector(telegramRailEnabled));
    r71 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r70);
    r72 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1f0, &local_0x1d0, 4);
    r73 = DYMsg(r2, @selector(addObject:), r72);
    r74 = DYMsg(r1, @selector(telegramRailSide));
    r75 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r74);
    r76 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a8, &local_0x180, 5);
    r77 = DYMsg(r2, @selector(addObject:), r76);
    r78 = DYMsg(r1, @selector(telegramRailButtonSize));
    r79 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r76);
    r80 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x140, &local_0x100, 8);
    r81 = DYMsg(r2, @selector(addObject:), r80);
    r82 = DYMsg(r1, @selector(telegramRailAlpha));
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r80);
    r84 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xc0, &local_0x80, 8);
    r85 = DYMsg(r2, @selector(addObject:), r84);
    r86 = DYMsg(r1, @selector(telegramSparkEnabled));
    r87 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r86);
    r88 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x40, 4);
    r89 = DYMsg(r2, @selector(addObject:), r88);
    r90 = DYMsg(r1, @selector(telegramHideNativeTime));
    r91 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r90);
    r92 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x0, 4);
    r93 = DYMsg(r2, @selector(addObject:), r92);
    if (stack_chk_guard != @"Duo 式 · 隐藏原生时间条") goto label_0x10d364;
    return r2;

label_0x10d364: ;

label_0x10c9f0: ;
label_0x10ce78: ;
label_0x10d348: ;
    return (id)DYVal();
}

// [0x10d368..0x10d728] // Keys: DYInsDYskinChatTgHeaderFont
- (void)applyChatTuningId:(id)applyChatTuningId boolValue:(BOOL)boolValue intValue:(NSInteger)intValue stringValue:(id)stringValue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal v2, v3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgGroupHeader");
    if (!r3) goto label_0x10d3e8;
    r4 = DYMsg(r1, @selector(setTelegramGroupHeaderEnabled:), boolValue);

label_0x10d3d8: ;
    r5 = DYMsg(r2, @selector(setBool:forKey:), boolValue, v3);
    goto label_0x10d4c4;

label_0x10d3e8: ;
    r6 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgAvatarShapeMode");
    if (!r6) goto label_0x10d40c;
    r7 = DYMsg(r1, @selector(setTelegramAvatarShapeMode:), intValue);
    goto label_0x10d4bc;

label_0x10d40c: ;
    r8 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgAvatarShape");
    if (!r8) goto label_0x10d430;
    r9 = DYMsg(r1, @selector(setTelegramAvatarShape:), intValue);
    goto label_0x10d4bc;

label_0x10d430: ;
    r10 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgAvatarSize");
    if (!r10) goto label_0x10d454;
    r11 = DYMsg(r1, @selector(setTelegramAvatarSize:), @"tgAvatarSize");
    goto label_0x10d4bc;

label_0x10d454: ;
    r12 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgAvatarAlign");
    if (!r12) goto label_0x10d478;
    r13 = DYMsg(r1, @selector(setTelegramAvatarAlign:), intValue);
    goto label_0x10d4bc;

label_0x10d478: ;
    r14 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgDateFormat");
    if (!r14) goto label_0x10d49c;
    r15 = DYMsg(r1, @selector(setTelegramDateFormat:), intValue);
    goto label_0x10d4bc;

label_0x10d49c: ;
    r16 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgHeaderFont");
    if (!r16) goto label_0x10d4e4;
    r17 = DYMsg(r1, @selector(setTelegramHeaderFontSize:), @"tgHeaderFont");
    r18 = DYMsg(r2, @selector(setInteger:forKey:), intValue, @"DYInsDYskinChatTgHeaderFont");
    r19 = DYMsg(r2, @selector(synchronize));
    r20 = DYMsg(r1, @selector(notifyChange));
    return;

label_0x10d4e4: ;
    r21 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgHeaderColor");
    if (!r21) goto label_0x10d518;
    r22 = DYMsg(r1, @selector(setTelegramHeaderColorHex:), stringValue);

label_0x10d50c: ;
    r23 = DYMsg(r2, @selector(setObject:forKey:), v2, v3);
    goto label_0x10d4c4;

label_0x10d518: ;
    r24 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgGroupSpacing");
    if (!r24) goto label_0x10d53c;
    r25 = DYMsg(r1, @selector(setTelegramGroupSpacing:), @"tgGroupSpacing");
    goto label_0x10d4bc;

label_0x10d53c: ;
    r26 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgMsgSpacing");
    if (!r26) goto label_0x10d560;
    r27 = DYMsg(r1, @selector(setTelegramMessageSpacing:), @"tgMsgSpacing");
    goto label_0x10d4bc;

label_0x10d560: ;
    r28 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgBubbleMargin");
    if (!r28) goto label_0x10d584;
    r29 = DYMsg(r1, @selector(setTelegramBubbleMargin:), @"tgBubbleMargin");
    goto label_0x10d4bc;

label_0x10d584: ;
    r30 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgSmallTime");
    if (!r30) goto label_0x10d5a8;
    r31 = DYMsg(r1, @selector(setTelegramSmallTimeEnabled:), boolValue);
    goto label_0x10d3d8;

label_0x10d5a8: ;
    r32 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgSmallTimeFont");
    if (!r32) goto label_0x10d5cc;
    r33 = DYMsg(r1, @selector(setTelegramSmallTimeFontSize:), @"tgSmallTimeFont");
    goto label_0x10d4bc;

label_0x10d5cc: ;
    r34 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgSmallTimeColor");
    if (!r34) goto label_0x10d5f8;
    r35 = DYMsg(r1, @selector(setTelegramSmallTimeColorHex:), stringValue);
    goto label_0x10d50c;

label_0x10d5f8: ;
    r36 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgNamePill");
    if (!r36) goto label_0x10d61c;
    r37 = DYMsg(r1, @selector(setTelegramNamePillEnabled:), boolValue);
    goto label_0x10d3d8;

label_0x10d61c: ;
    r38 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgNamePillAlpha");
    if (!r38) goto label_0x10d648;
    r39 = DYMsg(r1, @selector(setTelegramNamePillAlpha:), @"tgNamePillAlpha");
    goto label_0x10d4bc;

label_0x10d648: ;
    r40 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgRail");
    if (!r40) goto label_0x10d66c;
    r41 = DYMsg(r1, @selector(setTelegramRailEnabled:), boolValue);
    goto label_0x10d3d8;

label_0x10d66c: ;
    r42 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgRailSide");
    if (!r42) goto label_0x10d690;
    r43 = DYMsg(r1, @selector(setTelegramRailSide:), intValue);
    goto label_0x10d4bc;

label_0x10d690: ;
    r44 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgRailBtn");
    if (!r44) goto label_0x10d6b4;
    r45 = DYMsg(r1, @selector(setTelegramRailButtonSize:), @"tgRailBtn");
    goto label_0x10d4bc;

label_0x10d6b4: ;
    r46 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgRailAlpha");
    if (!r46) goto label_0x10d6e0;
    r47 = DYMsg(r1, @selector(setTelegramRailAlpha:), @"tgRailAlpha");
    goto label_0x10d4bc;

label_0x10d6e0: ;
    r48 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgSpark");
    if (!r48) goto label_0x10d704;
    r49 = DYMsg(r1, @selector(setTelegramSparkEnabled:), boolValue);
    goto label_0x10d3d8;

label_0x10d704: ;
    r50 = DYMsg(applyChatTuningId, @selector(isEqualToString:), @"tgHideNativeTime");
    if (!r50) goto label_0x10d4c4;
    r51 = DYMsg(r1, @selector(setTelegramHideNativeTime:), boolValue);
    goto label_0x10d3d8;

label_0x10d4bc: ;
label_0x10d4c4: ;
    return;
}

// [0x10d728..0x10d7cc]
- (void)handleChatTuningSwitch:(id)handleChatTuningSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal cond;
    r1 = DYMsg(self, @selector(chatStyleTuningRows));
    r2 = DYMsg(handleChatTuningSwitch, @selector(tag));
    if (cond < 0) goto label_0x10d7bc;
    r3 = DYMsg(r1, @selector(count));
    if ((r2 - 0x4b0) >= r3) goto label_0x10d7bc;
    r4 = DYMsg(r1, @selector(objectAtIndexedSubscript:), (r2 - 0x4b0));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(handleChatTuningSwitch, @selector(isOn));
    r7 = DYMsg(self, @selector(applyChatTuningId:boolValue:intValue:stringValue:), r5, r6, 0, 0);
    r8 = DYMsg(self, @selector(selectedIndex));
    r9 = DYMsg(self, @selector(rebuildPreviewForIndex:), r8);
    return;

label_0x10d7bc: ;
    return;
}

// [0x10d7cc..0x10de28]
- (void)presentChatTuningRow:(id)presentChatTuningRow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x40, local_0x78, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"type");
    r2 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"id");
    r3 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"title");
    *(v29 - 0xf8) = /* weak */ self;
    r4 = DYMsg(r1, @selector(isEqualToString:), @"slider");
    if (!r4) goto label_0x10d9b0;
    r5 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"min");
    r6 = DYMsg(r5, @selector(integerValue));
    r7 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"max");
    r8 = DYMsg(r7, @selector(integerValue));
    r9 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"def");
    r10 = DYMsg(r9, @selector(integerValue));
    r11 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"val");
    r12 = DYMsg(r11, @selector(integerValue));
    r13 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"unit");
    r14 = hook_or_fn_0x4c3af8(r2, (v29 - 0xf8), r6, r8);
    goto label_0x10dd80;

label_0x10d9b0: ;
    r15 = DYMsg(r1, @selector(isEqualToString:), @"choice");
    if (!r15) goto label_0x10dafc;
    r16 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"opts");
    r17 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"val");
    r18 = DYMsg(r17, @selector(integerValue));
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(r16, @selector(count));
    if (0 >= r20) goto label_0x10dd40;
    if (r18 != 0) goto label_0x10da7c;
    r21 = DYMsg(r16, @selector(objectAtIndexedSubscript:), r18);
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ✓");
    goto label_0x10da90;
    r23 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);

label_0x10da90: ;
    r24 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r23, 1, &local_0xf0);
    r25 = DYMsg(r19, @selector(addObject:), r24);
    goto label_0x10da34;

label_0x10dafc: ;
    r26 = DYMsg(r1, @selector(isEqualToString:), @"color");
    if (!r26) goto label_0x10dd80;
    r27 = DYMsg(r2[0xbe0], @selector(array));
    r28 = DYMsg(@[@[@"恢复默认", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"经典蓝 (#0A84FF)", @"#0A84FF"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"], @[@"浅灰 (#E9E9EB)", @"#E9E9EB"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (!r28) goto label_0x10dc1c;

label_0x10db60: ;

label_0x10db64: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x10db7c;
    r29 = DYCallSDK(objc_enumerationMutation, @[@[@"恢复默认", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"经典蓝 (#0A84FF)", @"#0A84FF"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"], @[@"浅灰 (#E9E9EB)", @"#E9E9EB"]]);

label_0x10db7c: ;
    r30 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r31 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r30, 1, &local_0x78);
    r32 = DYMsg(r27, @selector(addObject:), r31);
    if ((0 + 1) < r28) goto label_0x10db64;
    r33 = DYMsg(@[@[@"恢复默认", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"经典蓝 (#0A84FF)", @"#0A84FF"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"], @[@"浅灰 (#E9E9EB)", @"#E9E9EB"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (r33) goto label_0x10db60;

label_0x10dc1c: ;
    r34 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义十六进制色值...", 0, &local_0x40);
    r35 = DYMsg(r27, @selector(addObject:), r34);
    r36 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r37 = DYMsg(r27, @selector(addObject:), r36);
    r38 = DYMsg(presentChatTuningRow, @selector(objectForKeyedSubscript:), @"detail");
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前：%@");
    r40 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), @"当前：%@", @"paintpalette", 0, r39, r27);
    goto label_0x10dd80;
    r41 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r42 = DYMsg(&local_0x40, @selector(addObject:), r41);
    r43 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r41, @"slider.horizontal.3", 0, 0, &local_0x40);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x10dda8;
    return;

label_0x10dda8: ;
    goto label_0x10de08;
    goto label_0x10de08;
    goto label_0x10de18;
    goto label_0x10de08;
    goto label_0x10de18;
    goto label_0x10de08;
    goto label_0x10de18;
    goto label_0x10de08;
    goto label_0x10de08;
    goto label_0x10de08;
    goto label_0x10de08;
    goto label_0x10de08;
    goto label_0x10de18;

label_0x10de08: ;
    goto label_0x10de18;
    goto label_0x10de24;
    r44 = __Unwind_Resume((v29 - 0xf8));

label_0x10da34: ;
label_0x10da7c: ;
label_0x10dd40: ;
label_0x10dd80: ;
label_0x10de18: ;
label_0x10de24: ;
    return;
}

// [0x10de28..0x10de5c]
- (BOOL)showsChatTimelineControls {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(self, @selector(kind));
    if (r1 != 4) goto label_0x10de50;
    r2 = DYMsg(self, @selector(selectedIndex));
    goto label_0x10de54;

label_0x10de50: ;

label_0x10de54: ;
    return v0;
}

// [0x10de5c..0x10ded0]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(self, @selector(kind));
    if (r1 != 4) goto label_0x10de88;
    r2 = DYMsg(self, @selector(showsChatTimelineControls));
    goto label_0x10dec8;
    r3 = DYMsg(self, @selector(kind));
    if (r3 == 2) goto label_0x10dec8;
    r4 = DYMsg(self, @selector(kind));
    if (!r4) goto label_0x10deb0;
    r5 = DYMsg(self, @selector(kind));
    if (r5 != 5) goto label_0x10deb8;
    goto label_0x10dec8;

label_0x10deb0: ;
    goto label_0x10dec8;
    r6 = DYMsg(self, @selector(kind));

label_0x10dec8: ;
    return v0;

label_0x10de88: ;
label_0x10deb8: ;
    return (NSInteger)DYVal();
}

// [0x10ded0..0x10e028]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v8, v9;
    r1 = DYMsg(self, @selector(kind));
    if (r1 != 4) goto label_0x10df18;
    if (!titleForHeaderInSection) goto label_0x10df84;
    r2 = DYMsg(self, @selector(showsChatTimelineControls));
    goto label_0x10df8c;
    r3 = DYMsg(self, @selector(kind));
    if (r3 != 2) goto label_0x10df44;

label_0x10df34: ;
    goto label_0x10df8c;
    r4 = DYMsg(self, @selector(kind));
    if (!r4) goto label_0x10df98;
    r5 = DYMsg(self, @selector(kind));
    if (r5 != 5) goto label_0x10dfb0;
    if (!((((titleForHeaderInSection != 1) ? DYVal(@"时间轴样式调节" ) : DYVal(@"聊天界面装扮调节")) == 0) ? v9 : v8)) goto label_0x10dfe4;
    if (((((titleForHeaderInSection != 1) ? DYVal(@"时间轴样式调节" ) : DYVal(@"聊天界面装扮调节")) == 0) ? v9 : v8) != 1) goto label_0x10dff0;
    r6 = DYMsg(self, @selector(selectedIndex));
    if (!r6) goto label_0x10dffc;
    r7 = DYMsg(self, @selector(selectedIndex));
    if (r7 != 1) goto label_0x10e008;
    goto label_0x10df8c;

label_0x10df84: ;

label_0x10df8c: ;
    return @"聊天对话排版样式";

label_0x10df98: ;
    if (@"聊天对话排版样式" >= 3) goto label_0x10dfd0;
    goto label_0x10df8c;
    r8 = DYMsg(self, @selector(kind));
    if (r8 != 3) goto label_0x10dfdc;
    goto label_0x10df34;

label_0x10dfd0: ;
    goto label_0x10df8c;

label_0x10dfdc: ;
    goto label_0x10df8c;

label_0x10dfe4: ;
    goto label_0x10df8c;

label_0x10dff0: ;
    goto label_0x10df8c;

label_0x10dffc: ;
    goto label_0x10df8c;
    r9 = DYMsg(self, @selector(selectedIndex));
    goto label_0x10df8c;

label_0x10df18: ;
label_0x10df44: ;
label_0x10dfb0: ;
label_0x10e008: ;
    return (id)DYVal();
}

// [0x10e028..0x10e5d4]
- (id)msgListStyleRowsForCurrentSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x10, local_0x118, local_0x140, local_0x160, local_0x180, local_0x1a8, local_0x1d0, local_0x1f0, local_0x210, local_0x50, local_0x60, local_0x70;
    DYVal local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(selectedIndex));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (r2 == 2) goto label_0x10e170;
    if (r2 == 1) goto label_0x10e164;
    if (r2) goto label_0x10e3b0;
    r4 = DYMsg(r3, @selector(addObject:), @{@"k": @"autoGroupSwitch"});
    r5 = DYMsg(r1, @selector(messageGroupingEnabled));
    if (!r5) goto label_0x10e5a8;
    r6 = DYMsg(r3, @selector(addObject:), @{@"k": @"groupMgr"});
    r7 = DYMsg(r1, @selector(messageFilterOrder));

label_0x10e0e8: ;
    if (0 == 4) goto label_0x10e5c4;
    r8 = DYMsg(r7, @selector(count));
    if (0 >= r8) goto label_0x10e118;
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(integerValue));

label_0x10e118: ;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r10);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    r13 = DYMsg(r3, @selector(addObject:), r12);
    goto label_0x10e0e8;

label_0x10e164: ;
    goto label_0x10e510;

label_0x10e170: ;
    r14 = DYMsg(r3, @selector(addObject:), @{@"k": @"chTitle"});
    r15 = DYMsg(r3, @selector(addObject:), @{@"k": @"chPillMat"});
    r16 = DYMsg(@"filterRename", @selector(channelPillGlassStyle));
    if (r16) goto label_0x10e290;
    r17 = DYMsg(@"filterRename", @selector(channelPillFrostBlur));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), @{@"k": @"chPillMat"});
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), (v29 - 0xc0), 4);
    r20 = DYMsg(r3, @selector(addObject:), r19);
    r21 = DYMsg(@"filterRename", @selector(channelPillFrostTone));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r21);
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe8), &local_0x210, 5);
    r24 = DYMsg(r3, @selector(addObject:), r23);

label_0x10e290: ;
    r25 = DYMsg(r3, @selector(addObject:), @{@"k": @"chCardMat"});
    r26 = DYMsg(@"filterRename", @selector(channelCardGlassStyle));
    if (r26 != 1) goto label_0x10e3a4;
    r27 = DYMsg(@"filterRename", @selector(channelCardFrostBlur));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), @{@"k": @"chCardMat"});
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1f0, &local_0x1d0, 4);
    r30 = DYMsg(r3, @selector(addObject:), r29);
    r31 = DYMsg(@"filterRename", @selector(channelCardFrostTone));
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r31);
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a8, &local_0x180, 5);
    r34 = DYMsg(r3, @selector(addObject:), r33);

label_0x10e3a4: ;
    goto label_0x10e510;

label_0x10e3b0: ;
    r35 = DYMsg(r3, @selector(addObject:), @{@"k": @"railPos"});
    r36 = DYMsg(r3, @selector(addObject:), @{@"k": @"railDock"});
    r37 = DYMsg(r3, @selector(addObject:), @{@"k": @"railListHeight"});
    r38 = DYMsg(r3, @selector(addObject:), @{@"k": @"railSep"});
    r39 = DYMsg(r3, @selector(addObject:), @{@"k": @"railListMat"});
    r40 = DYMsg(@"filterRename", @selector(railListGlassStyle));
    if (r40) goto label_0x10e4f0;
    r41 = DYMsg(@"filterRename", @selector(railListFrostBlur));
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), @{@"k": @"railListMat"});
    r43 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x160, &local_0x140, 4);
    r44 = DYMsg(r3, @selector(addObject:), r43);
    r45 = DYMsg(@"filterRename", @selector(railListFrostTone));
    r46 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r45);
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x118, &local_0xf0, 5);
    r48 = DYMsg(r3, @selector(addObject:), r47);

label_0x10e4f0: ;
    r49 = DYMsg(r3, @selector(addObject:), @{@"k": @"railSelStyle"});
    r50 = DYMsg(r3, @selector(addObject:), @{@"k": @"railCustom"});
    r51 = DYMsg(r3, @selector(addObject:), @{@"k": @"groupMgr"});
    r52 = DYMsg(@"filterRename", @selector(messageSectionOrderForStyle:), @selector(iconOnlyMode));
    r53 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r53) goto label_0x10e5a0;

label_0x10e54c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x10e55c;
    r54 = DYCallSDK(objc_enumerationMutation, r52);

label_0x10e55c: ;
    r55 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x50, 2);
    r56 = DYMsg(r3, @selector(addObject:), r55);
    if ((0 + 1) < r53) goto label_0x10e550;
    r57 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r57) goto label_0x10e54c;
    if (stack_chk_guard != v8[0]) goto label_0x10e5d0;
    return r3;
    goto label_0x10e514;

label_0x10e5d0: ;

label_0x10e510: ;
label_0x10e514: ;
label_0x10e550: ;
label_0x10e5a0: ;
label_0x10e5a8: ;
label_0x10e5c4: ;
    return (id)DYVal();
}

// [0x10e5d4..0x10e750]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(self, @selector(kind));
    if (r1 != 4) goto label_0x10e610;
    if (!numberOfRowsInSection) goto label_0x10e620;
    r2 = DYMsg(self, @selector(showsChatTimelineControls));
    if (numberOfRowsInSection != 1) goto label_0x10e670;
    if (!(r2 & 1)) goto label_0x10e670;
    goto label_0x10e73c;
    r3 = DYMsg(3, @selector(kind));
    if (r3 != 2) goto label_0x10e63c;
    if (!numberOfRowsInSection) goto label_0x10e6a8;

label_0x10e620: ;
    r4 = DYMsg(3, @selector(options));
    r5 = DYMsg(r4, @selector(count));
    goto label_0x10e738;
    r6 = DYMsg(r5, @selector(kind));
    if (!r6) goto label_0x10e6c4;
    r7 = DYMsg(r5, @selector(kind));
    if (r7 != 5) goto label_0x10e6fc;
    if (r4 == 2) goto label_0x10e720;
    if (!r4) goto label_0x10e620;
    r8 = DYMsg(r5, @selector(msgListStyleRowsForCurrentSelection));
    goto label_0x10e630;

label_0x10e670: ;
    r9 = DYMsg(r5, @selector(chatStyleTuningRows));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(r5, @selector(mistRowsForCurrentKind));
    r12 = DYMsg(r11, @selector(count));
    goto label_0x10e738;

label_0x10e6a8: ;
    r13 = DYMsg(((r10 + r12) + 7), @selector(mistRowsForCurrentKind));
    r14 = DYMsg(r13, @selector(count));
    goto label_0x10e738;

label_0x10e6c4: ;
    if (r13 == 3) goto label_0x10e70c;
    if (r13 == 1) goto label_0x10e748;
    if (!r13) goto label_0x10e620;
    r15 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r16 = DYMsg(r15, @selector(showBubbleWall));
    goto label_0x10e738;
    r17 = DYMsg(((r16 == 0) ? 8 : (8 + 1)), @selector(kind));
    if (r17 != 3) goto label_0x10e620;
    if (r15) goto label_0x10e620;

label_0x10e70c: ;
    r18 = DYMsg(((r16 == 0) ? 8 : (8 + 1)), @selector(mistRowsForCurrentKind));
    goto label_0x10e630;

label_0x10e720: ;
    r19 = DYMsg(((r16 == 0) ? 8 : (8 + 1)), @selector(mistRowsForCurrentKind));
    r20 = DYMsg(r19, @selector(count));

label_0x10e73c: ;
    return (r20 + 1);

label_0x10e748: ;
    goto label_0x10e73c;

label_0x10e610: ;
label_0x10e630: ;
label_0x10e63c: ;
label_0x10e6fc: ;
label_0x10e738: ;
    return (NSInteger)DYVal();
}

// [0x10e750..0x10e8ac]
- (id)mistRowDescriptorAtIndexPath:(id)mistRowDescriptorAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYMsg(self, @selector(mistRowsForCurrentKind));
    r2 = DYMsg(self, @selector(kind));
    if (r2 != 4) goto label_0x10e7dc;
    r3 = DYMsg(self, @selector(showsChatTimelineControls));
    r4 = DYMsg(self, @selector(chatStyleTuningRows));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(mistRowDescriptorAtIndexPath, @selector(section));
    if (r6 != ((r3 == 0) ? 1 : (1 + 1))) goto label_0x10e894;
    r7 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));
    if (r7 < (r5 + 7)) goto label_0x10e894;
    r8 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));
    goto label_0x10e86c;
    r9 = DYMsg(((r8 - r5) - 7), @selector(kind));
    if (r9 != 2) goto label_0x10e808;
    r10 = DYMsg(mistRowDescriptorAtIndexPath, @selector(section));
    if (r10) goto label_0x10e894;
    r11 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));
    if (r11 < 10) goto label_0x10e894;
    r12 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));
    goto label_0x10e86c;
    r13 = DYMsg((r12 - 10), @selector(kind));
    if (!r13) goto label_0x10e840;
    r14 = DYMsg((r12 - 10), @selector(kind));
    if (r14 != 5) goto label_0x10e850;
    r15 = DYMsg(mistRowDescriptorAtIndexPath, @selector(section));
    if (r15 != 2) goto label_0x10e894;
    r16 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));
    if (r16 < 1) goto label_0x10e894;
    r17 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));
    goto label_0x10e86c;
    r18 = DYMsg(mistRowDescriptorAtIndexPath, @selector(section));
    if (r18 == 3) goto label_0x10e864;
    goto label_0x10e894;
    r19 = DYMsg((r17 - 1), @selector(kind));
    if (r19 != 3) goto label_0x10e894;
    r20 = DYMsg(mistRowDescriptorAtIndexPath, @selector(section));
    if (r20) goto label_0x10e894;
    r21 = DYMsg(mistRowDescriptorAtIndexPath, @selector(row));

label_0x10e86c: ;
    if (((r21 >> 63) & 1)) goto label_0x10e894;
    r22 = DYMsg(r1, @selector(count));
    if (r21 >= r22) goto label_0x10e894;
    r23 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r21);
    goto label_0x10e898;

label_0x10e894: ;
    return 0;

label_0x10e7dc: ;
label_0x10e808: ;
label_0x10e840: ;
label_0x10e850: ;
label_0x10e864: ;
label_0x10e898: ;
    return (id)DYVal();
}

// [0x10e8ac..0x10e8bc]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    return 48;
}

// [0x10e8bc..0x10ea2c]
- (id)cellForMistRowDescriptor:(id)cellForMistRowDescriptor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"type");
    r2 = DYMsg(r1, @selector(isEqualToString:), @"ruler");
    if (!r2) goto label_0x10e9ac;
    r3 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"unit");
    r4 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"val");
    r5 = DYMsg(r4, @selector(integerValue));
    r6 = DYMsg(((r3 == 0) ? DYVal(@"%" ) : DYVal(r3)), @selector(isEqualToString:), @"pt");
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), ((r6 != 0) ? DYVal(@"%ld pt" ) : DYVal(@"%ld%%")));
    r8 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"title");
    r9 = DYMsg(self, @selector(makeActionCellWithTitle:detail:), r8, r7);
    goto label_0x10ea14;
    r10 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"title");
    r11 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"on");
    r12 = DYMsg(r11, @selector(boolValue));
    r13 = DYMsg(cellForMistRowDescriptor, @selector(objectForKeyedSubscript:), @"tag");
    r14 = DYMsg(r13, @selector(integerValue));
    r15 = DYMsg(r9, @selector(makeSwitchCellWithTitle:isOn:tag:), r10, r12, r14);
    return r15;

label_0x10e9ac: ;
label_0x10ea14: ;
    return (id)DYVal();
}

// [0x10ea2c..0x10ee58]
- (id)makeGlassChoiceCellWithTitle:(id)title selectedIndex:(NSInteger)selectedIndex segTag:(NSInteger)segTag infoTag:(NSInteger)infoTag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x58;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r5 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(setText:), title);
    r7 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), title, 0);
    r8 = DYMsg(r5, @selector(setFont:), r7);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r10 = DYMsg(r5, @selector(setTextColor:), r9);
    r11 = DYMsg(r5, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r12 = DYMsg(r1, @selector(contentView));
    r13 = DYMsg(r12, @selector(addSubview:), r5);
    r14 = DYMsg(r5, @selector(leadingAnchor));
    r15 = DYMsg(r1, @selector(contentView));
    r16 = DYMsg(r15, @selector(leadingAnchor));
    r17 = DYMsg(r14, @selector(constraintEqualToAnchor:constant:), r16, 0);
    r18 = DYMsg(r5, @selector(centerYAnchor));
    r19 = DYMsg(r1, @selector(contentView));
    r20 = DYMsg(r19, @selector(centerYAnchor));
    r21 = DYMsg(r18, @selector(constraintEqualToAnchor:), r20);
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 2);
    r23 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r22);
    if (r16 < 1) goto label_0x10edd8;
    r24 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r25 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, 2);
    r26 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"exclamationmark.circle", r25);
    r27 = DYMsg(r24, @selector(setImage:forState:), r26, 0);
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r29 = DYMsg(r24, @selector(setTintColor:), r28);
    r30 = DYMsg(r24, @selector(setTag:), r16);
    r31 = DYMsg(r24, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r32 = DYMsg(r24, @selector(addTarget:action:forControlEvents:), self, @selector(handleInlineInfoButton:), 64);
    r33 = DYMsg(r1, @selector(contentView));
    r34 = DYMsg(r33, @selector(addSubview:), r24);
    r35 = DYMsg(r24, @selector(leadingAnchor));
    r36 = DYMsg(r5, @selector(trailingAnchor));
    r37 = DYMsg(r35, @selector(constraintEqualToAnchor:constant:), r36, @selector(handleInlineInfoButton:));
    r38 = DYMsg(r24, @selector(centerYAnchor));
    r39 = DYMsg(r1, @selector(contentView));
    r40 = DYMsg(r39, @selector(centerYAnchor));
    r41 = DYMsg(r38, @selector(constraintEqualToAnchor:), r40);
    r42 = DYMsg(r24, @selector(widthAnchor));
    r43 = DYMsg(r42, @selector(constraintEqualToConstant:), r40);
    r44 = DYMsg(r24, @selector(heightAnchor));
    r45 = DYMsg(r44, @selector(constraintEqualToConstant:), r40);
    r46 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 4);
    r47 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r46);
    r48 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"关", @"标准", @"清透"]);
    r49 = DYMsg(r48, @selector(setSelectedSegmentIndex:), ((TKKSChatBackingState < 3) ? objc_getClass("TKKSChatBackingState") : 0));
    r50 = DYMsg(r48, @selector(setTag:), segTag);
    r51 = DYMsg(r48, @selector(setFrame:), CGRectMake(0.0, 0.0, 144, 30));
    r52 = DYMsg(r48, @selector(addTarget:action:forControlEvents:), self, @selector(handleInlineGlassSegment:), 0x1000);
    r53 = DYMsg(r1, @selector(setAccessoryView:), r48);
    if (stack_chk_guard != 0x85e000) goto label_0x10ee54;
    return r1;

label_0x10ee54: ;

label_0x10edd8: ;
    return (id)DYVal();
}

// [0x10ee58..0x10ef88]
- (id)makeSwitchCellWithTitle:(id)title isOn:(BOOL)isOn tag:(NSInteger)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r5 = DYMsg(r1, @selector(textLabel));
    r6 = DYMsg(r5, @selector(setText:), title);
    r7 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), title, 0);
    r8 = DYMsg(r1, @selector(textLabel));
    r9 = DYMsg(r8, @selector(setFont:), r7);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r11 = DYMsg(r1, @selector(textLabel));
    r12 = DYMsg(r11, @selector(setTextColor:), r10);
    r13 = DYMsg(DYMsg(objc_getClass("UISwitch"), @selector(alloc)), @selector(init));
    r14 = DYMsg(r13, @selector(setOn:), isOn);
    r15 = DYMsg(r13, @selector(setTag:), tag);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r17 = DYMsg(r13, @selector(setOnTintColor:), r16);
    r18 = DYMsg(r13, @selector(addTarget:action:forControlEvents:), self, @selector(handleInlineSwitch:), 0x1000);
    r19 = DYMsg(r1, @selector(setAccessoryView:), r13);
    return r1;
}

// [0x10ef88..0x10f114]
- (id)makeActionCellWithTitle:(id)title detail:(id)detail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 1, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(textLabel));
    r5 = DYMsg(r4, @selector(setText:), title);
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), title, 0);
    r7 = DYMsg(r1, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r10 = DYMsg(r1, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setTextColor:), r9);
    r12 = DYMsg(r1, @selector(detailTextLabel));
    r13 = DYMsg(r12, @selector(setText:), ((detail == 0) ? DYVal(@"" ) : DYVal(detail)));
    r14 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((detail == 0) ? DYVal(@"" ) : DYVal(detail)), 0);
    r15 = DYMsg(r1, @selector(detailTextLabel));
    r16 = DYMsg(r15, @selector(setFont:), r14);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r18 = DYMsg(r1, @selector(detailTextLabel));
    r19 = DYMsg(r18, @selector(setTextColor:), r17);
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r21 = DYMsg(r1, @selector(setTintColor:), r20);
    r22 = DYMsg(r1, @selector(setAccessoryType:), 1);
    return r1;
}

// [0x10f114..0x110a24] // Keys: DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = DYMsg(self, @selector(mistRowDescriptorAtIndexPath:), cellForRowAtIndexPath);
    if (!r1) goto label_0x10f168;
    r2 = DYMsg(self, @selector(cellForMistRowDescriptor:), r1);
    goto label_0x1100f4;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(self, @selector(kind));
    if (r4 != 4) goto label_0x10f2d4;
    r5 = DYMsg(self, @selector(showsChatTimelineControls));
    if (!r5) goto label_0x10f35c;
    r6 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r6 != 1) goto label_0x10f35c;
    r7 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r7) goto label_0x10f694;
    r8 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r8 != 1) goto label_0x10f9b4;
    r9 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r11 = DYMsg(r9, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(r9, @selector(setSelectionStyle:), 0);
    r13 = DYMsg(r9, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setText:), @"时间轴方向");
    r15 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"时间轴方向", 0);
    r16 = DYMsg(r9, @selector(textLabel));
    r17 = DYMsg(r16, @selector(setFont:), r15);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r19 = DYMsg(r9, @selector(textLabel));
    r20 = DYMsg(r19, @selector(setTextColor:), r18);
    r21 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"左侧", @"右侧"]);
    r22 = DYMsg(r3, @selector(chatTimelineSide));
    r23 = DYMsg(r21, @selector(setSelectedSegmentIndex:), (r22 == 1));
    r24 = DYMsg(r21, @selector(setFrame:), CGRectMake(0.0, 0.0, 120, 30));
    r25 = DYMsg(r21, @selector(addTarget:action:forControlEvents:), self, @selector(handleTimelineSideSegment:), 0x1000);
    r26 = DYMsg(r9, @selector(setAccessoryView:), r21);
    goto label_0x1100e8;
    r27 = DYMsg(self, @selector(kind));
    if (r27 != 2) goto label_0x10f2e8;
    r28 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r28) goto label_0x10f5e8;
    r29 = DYMsg(self, @selector(kind));
    if (r29) goto label_0x10f488;
    r30 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r30 != 1) goto label_0x10f488;
    r31 = DYMsg(r3, @selector(hiddenMessageElements));
    r32 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r32 > 4) goto label_0x10fcc4;
    return ((0x10f328 + (DYVal(0x5c220a)[r32] << 2)))(r32, v30, r21, @selector(handleTimelineSideSegment:));
    r33 = DYMsg(r3, @selector(messageNavTitle));
    r34 = DYMsg(r33, @selector(length));
    goto label_0x110018;

label_0x10f35c: ;
    r35 = DYMsg(self, @selector(showsChatTimelineControls));
    r36 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r36 != ((r35 == 0) ? 1 : (1 + 1))) goto label_0x10f784;
    r37 = DYMsg(self, @selector(chatStyleTuningRows));
    r38 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r39 = DYMsg(r37, @selector(count));
    r40 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r38 >= r39) goto label_0x10f64c;
    r41 = DYMsg(r37, @selector(objectAtIndexedSubscript:), r40);
    r42 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"type");
    r43 = DYMsg(r42, @selector(isEqualToString:), @"switch");
    if (!r43) goto label_0x10f6b4;
    r44 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"title");
    r45 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"on");
    r46 = DYMsg(r45, @selector(boolValue));
    r47 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r48 = DYMsg(self, @selector(makeSwitchCellWithTitle:isOn:tag:), r44, r46, (r47 + 0x4b0));
    r49 = DYMsg(r48, @selector(accessoryView));
    r50 = DYMsg(r49, @selector(removeTarget:action:forControlEvents:), self, @selector(handleInlineSwitch:), 0x1000);
    r51 = DYMsg(r49, @selector(addTarget:action:forControlEvents:), self, @selector(handleChatTuningSwitch:), 0x1000);
    goto label_0x10fd10;
    r52 = DYMsg(self, @selector(kind));
    if (r52) goto label_0x10f500;
    r53 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r53 != 2) goto label_0x10f500;
    r54 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r54 > 7) goto label_0x10ff60;
    return ((0x10f4c0 + (DYVal(0x5c21fa)[r54] << 2)))(r54, self, @selector(handleChatTuningSwitch:));
    r55 = DYMsg(r33, @selector(boardCardStyle));
    if (((r55 >> 63) & 1)) goto label_0x1100b0;
    r56 = DYMsg(@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"], @selector(count));
    if (r55 >= r56) goto label_0x1100b0;
    r57 = DYMsg(@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"], @selector(objectAtIndexedSubscript:), r55);
    goto label_0x1100c4;
    r58 = DYMsg(self, @selector(kind));
    if (r58 != 5) goto label_0x10f520;
    r59 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r59 != 2) goto label_0x10f520;
    r60 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r60) goto label_0x10f9e8;
    r61 = DYMsg(self, @selector(kind));
    if (r61 != 5) goto label_0x10f784;
    r62 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r62 != 1) goto label_0x10f784;
    r63 = DYMsg(self, @selector(msgListStyleRowsForCurrentSelection));
    r64 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (((r64 >> 63) & 1)) goto label_0x10f77c;
    r65 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r66 = DYMsg(r63, @selector(count));
    if (r65 >= r66) goto label_0x10f77c;
    r67 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r68 = DYMsg(r63, @selector(objectAtIndexedSubscript:), r67);
    r69 = DYMsg(r68, @selector(objectForKeyedSubscript:), @"k");
    r70 = DYMsg(self, @selector(selectedIndex));
    r71 = DYMsg(r69, @selector(isEqualToString:), @"autoGroupSwitch");
    if (!r71) goto label_0x10fd1c;
    r72 = DYMsg(r33, @selector(messageGroupingEnabled));

label_0x10f5d4: ;
    r73 = DYMsg(v0, @selector(makeSwitchCellWithTitle:isOn:tag:), v2, v3, v4);
    goto label_0x110288;
    r74 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r74 > 8) goto label_0x10fe9c;
    return ((0x10f60c + (DYVal(0x5c2214)[r74] << 2)))(r74);
    r75 = DYMsg(r33, @selector(profileBackgroundMode));
    if (((r75 >> 63) & 1)) goto label_0x110038;
    r76 = DYMsg(@[@"自定义共享壁纸", @"封面全屏延展流光"], @selector(count));
    if (r75 >= r76) goto label_0x110038;
    r77 = DYMsg(@[@"自定义共享壁纸", @"封面全屏延展流光"], @selector(objectAtIndexedSubscript:), r75);
    goto label_0x11004c;
    r78 = DYMsg(r63, @selector(count));
    if ((r75 - r78) > 5) goto label_0x10fc34;
    return ((0x10f674 + (DYVal(0x5c2226)[(r75 - r78)] << 2)))(r78, r75);
    r79 = DYMsg(r33, @selector(chatNicknameMarqueeEnabled));
    goto label_0x10fc00;

label_0x10f694: ;
    r80 = DYMsg(r33, @selector(chatShowTimelineAxisLine));
    goto label_0x10ffe4;

label_0x10f6b4: ;
    r81 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"detail");
    r82 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"type");
    r83 = DYMsg(r82, @selector(isEqualToString:), @"slider");
    if (!r83) goto label_0x10fae8;
    r84 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"val");
    r85 = DYMsg(r84, @selector(integerValue));
    r86 = DYMsg(r41, @selector(objectForKeyedSubscript:), @"unit");
    r87 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld %@");
    goto label_0x10fce0;

label_0x10f784: ;
    r88 = DYMsg(r69, @selector(dequeueReusableCellWithIdentifier:), @"PresetCell");
    if (r88) goto label_0x10f7c8;
    r89 = DYMsg(DYMsg(r87[0xd10], @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 1, @"PresetCell");
    r90 = DYMsg(r89, @selector(setAccessoryView:), 0);
    r91 = DYMsg(r89, @selector(setSelectionStyle:), 3);
    r92 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r93 = DYMsg(self, @selector(selectedIndex));
    r94 = DYMsg(self, @selector(appliedIndex));
    r95 = DYMsg(r41[0xd08], @selector(cardBg));
    r96 = DYMsg(r89, @selector(setBackgroundColor:), r95);
    r97 = DYMsg(self, @selector(options));
    r98 = DYMsg(r97, @selector(objectAtIndexedSubscript:), r92);
    r99 = DYMsg(r89, @selector(textLabel));
    r100 = DYMsg(r99, @selector(setText:), r98);
    r101 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r98, @"PresetCell");
    r102 = DYMsg(r89, @selector(textLabel));
    r103 = DYMsg(r102, @selector(setFont:), r101);
    r104 = DYMsg(r41[0xd08], @selector(primaryText));
    r105 = DYMsg(r89, @selector(textLabel));
    r106 = DYMsg(r105, @selector(setTextColor:), r104);
    r107 = DYMsg(r89, @selector(detailTextLabel));
    r108 = DYMsg(r107, @selector(setText:), ((r92 == r94) ? DYVal(@"当前" ) : DYVal(@"")));
    r109 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r92 == r94) ? DYVal(@"当前" ) : DYVal(@"")), @"PresetCell");
    r110 = DYMsg(r89, @selector(detailTextLabel));
    r111 = DYMsg(r110, @selector(setFont:), r109);
    r112 = DYMsg(r41[0xd08], @selector(secondaryText));
    r113 = DYMsg(r89, @selector(detailTextLabel));
    r114 = DYMsg(r113, @selector(setTextColor:), r112);
    r115 = DYMsg(r41[0xd08], @selector(primaryText));
    r116 = DYMsg(r89, @selector(setTintColor:), r115);
    r117 = DYMsg(r89, @selector(setAccessoryType:), ((r92 == r93) ? DYVal(3 ) : DYVal(0)));
    goto label_0x1100f0;

label_0x10f9b4: ;
    r118 = DYMsg(r115, @selector(chatTimelineNicknameColorHex));
    r119 = DYMsg(r118, @selector(length));
    goto label_0x1100d8;
    r120 = DYMsg(DYMsg(r105[0xd10], @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r121 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r122 = DYMsg(r120, @selector(setBackgroundColor:), r121);
    r123 = DYMsg(r120, @selector(setSelectionStyle:), 0);
    r124 = DYMsg(r120, @selector(textLabel));
    r125 = DYMsg(r124, @selector(setText:), @"消息列表长按液态");
    r126 = DYMsg(r118[0xc20], @selector(systemFontOfSize:weight:), @"消息列表长按液态", 0);
    r127 = DYMsg(r120, @selector(textLabel));
    r128 = DYMsg(r127, @selector(setFont:), r126);
    r129 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r130 = DYMsg(r120, @selector(textLabel));
    r131 = DYMsg(r130, @selector(setTextColor:), r129);
    r132 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"关", @"标准", @"清透"]);
    r133 = DYMsg(r115, @selector(messageLongPressGlassMode));
    r134 = DYMsg(r132, @selector(setSelectedSegmentIndex:), ((r133 < 3) ? DYVal(r133 ) : DYVal(0)));
    r135 = DYMsg(r132, @selector(setFrame:), CGRectMake(0.0, 0.0, 148, 30));
    r136 = DYMsg(r132, @selector(addTarget:action:forControlEvents:), ((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(handleMsgLongPressGlassSegment:), 0x1000);
    r137 = DYMsg(r120, @selector(setAccessoryView:), r132);
    goto label_0x11002c;
    r138 = DYMsg(@selector(iconOnlyMode), @selector(objectForKeyedSubscript:), @"type");
    r139 = DYMsg(r138, @selector(isEqualToString:), @"choice");
    if (!r139) goto label_0x10fcdc;
    r140 = DYMsg(@selector(iconOnlyMode), @selector(objectForKeyedSubscript:), @"opts");
    r141 = DYMsg(@selector(iconOnlyMode), @selector(objectForKeyedSubscript:), @"val");
    r142 = DYMsg(r141, @selector(integerValue));
    if (((r142 >> 63) & 1)) goto label_0x10febc;
    r143 = DYMsg(r140, @selector(count));
    if (r142 >= r143) goto label_0x10febc;
    r144 = DYMsg(r140, @selector(objectAtIndexedSubscript:), r142);
    goto label_0x10fedc;
    r145 = DYMsg(0, @selector(chatQuickActionGlassEnabled));
    goto label_0x10fc00;
    r146 = DYMsg(0, @selector(chatHideQuickActionBar));
    goto label_0x10fc00;
    r147 = DYMsg(0, @selector(chatHidePushGuide));
    goto label_0x10fc00;
    r148 = DYMsg(0, @selector(chatInputMarqueeEnabled));

label_0x10fc00: ;
    r149 = DYMsg(v0, @selector(makeSwitchCellWithTitle:isOn:tag:), v2, v3, v4);
    goto label_0x1100e4;
    r150 = hook_or_fn_0x113ba8(@"DYInsChatPanelGlass", @"DYInsChatPanelGlassClear");
    goto label_0x10fc54;
    r151 = hook_or_fn_0x113ba8(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear", @"表情与加号面板液态", r150);

label_0x10fc54: ;
    r152 = DYMsg(v0, @selector(makeGlassChoiceCellWithTitle:selectedIndex:segTag:infoTag:), v2, v3, v4, v5);
    goto label_0x1100e4;
    goto label_0x10ffe4;
    goto label_0x10ffe4;
    goto label_0x10ffe4;
    goto label_0x10ffe4;

label_0x10fcc4: ;
    goto label_0x10ffe4;

label_0x10fcdc: ;
    r153 = DYMsg(@selector(iconOnlyMode), @selector(objectForKeyedSubscript:), @"title");
    r154 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), r153, r105);
    goto label_0x1100e8;

label_0x10fd1c: ;
    r155 = DYMsg(r115, @selector(isEqualToString:), @"filterRename");
    if (!r155) goto label_0x11005c;
    r156 = DYMsg(r154, @selector(objectForKeyedSubscript:), @"tab");
    r157 = DYMsg(r156, @selector(integerValue));
    if (r157 > 3) goto label_0x11010c;
    r158 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(objectAtIndexedSubscript:), r157);
    goto label_0x110114;
    r159 = DYMsg(r156, @selector(profileGridGlowEnabled));
    goto label_0x10ffe4;
    r160 = DYMsg(r156, @selector(profileStatsGlowEnabled));
    goto label_0x10ffe4;
    r161 = DYMsg(r156, @selector(profileGridGlassEnabled));
    goto label_0x10ffe4;
    r162 = DYMsg(r156, @selector(visibleProfileComponents));
    goto label_0x10ffe4;
    r163 = DYMsg(r156, @selector(profilePurifyEnabled));
    goto label_0x10ffe4;
    r164 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r165 = DYMsg(r164, @selector(boolForKey:), @"DYInsProfileHideMixBar");
    r166 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeSwitchCellWithTitle:isOn:tag:), @"隐藏私密与合集横条", r165, 0x7d5);
    goto label_0x110028;
    r167 = DYMsg(r164, @selector(visibleProfileComponents));
    goto label_0x10ffe4;
    r168 = DYMsg(r164, @selector(visibleProfileComponents));
    goto label_0x10ffe4;
    r169 = DYMsg(r164, @selector(visibleProfileComponents));
    goto label_0x10ffe4;

label_0x10febc: ;
    r170 = DYMsg(r158, @selector(firstObject));
    if (!1) goto label_0x10feec;

label_0x10feec: ;
    if (0) goto label_0x10f764;
    goto label_0x10f768;
    r171 = DYMsg(1, @selector(showCountdownBar));
    goto label_0x10ffe4;
    r172 = DYMsg(1, @selector(showBoardPiecesCard));
    goto label_0x10ffe4;
    r173 = DYMsg(1, @selector(showCoupleCard));
    goto label_0x10ffe4;
    r174 = DYMsg(1, @selector(showBubbleWall));
    if (r174) goto label_0x10fff8;

label_0x10ff60: ;
    r175 = DYMsg(1, @selector(messageInteractIconImage));
    goto label_0x110018;
    r176 = DYMsg(r175, @selector(showDailySkylightCard));
    goto label_0x10ffe4;
    r177 = DYMsg(r175, @selector(showBubbleWall));
    goto label_0x10ffe4;
    r178 = DYMsg(r175, @selector(showBubbleWall));
    if (!r178) goto label_0x10fff8;
    r179 = DYMsg(r175, @selector(bubbleWallGravityEnabled));

label_0x10ffe4: ;
    r180 = DYMsg(v0, @selector(makeSwitchCellWithTitle:isOn:tag:), v2, v3, v4);
    goto label_0x1100f0;

label_0x10fff8: ;
    r181 = DYMsg(r175, @selector(messageDressIconImage));

label_0x110018: ;
    r182 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), v2, v3);

label_0x110028: ;

label_0x11002c: ;
    goto label_0x1100ec;

label_0x110038: ;
    r183 = DYMsg(@[@"自定义共享壁纸", @"封面全屏延展流光"], @selector(firstObject));

label_0x11004c: ;
    goto label_0x1100d0;

label_0x11005c: ;
    r184 = DYMsg(r175, @selector(isEqualToString:), @"chTitle");
    if (!r184) goto label_0x11017c;
    r185 = DYMsg(r175, @selector(channelCustomTitle));
    r186 = DYMsg(r185, @selector(length));
    r187 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), @"频道标题自定义", ((r186 == 0) ? DYVal(@"My Channel" ) : DYVal(r185)));
    goto label_0x110284;

label_0x1100b0: ;
    r188 = DYMsg(@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"], @selector(firstObject));

label_0x1100c4: ;

label_0x1100d0: ;

label_0x1100d8: ;
    r189 = DYMsg(v0, @selector(makeActionCellWithTitle:detail:), v2, v3);

label_0x1100e4: ;

label_0x1100e8: ;

label_0x1100ec: ;
    return v0;

label_0x11010c: ;

label_0x110114: ;
    r190 = DYMsg(r33, @selector(messageFilterTitleForTab:), v0);
    r191 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"顶部筛选「%@」名称");
    r192 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), r191, r190);
    goto label_0x11028c;

label_0x11017c: ;
    r193 = DYMsg(0, @selector(isEqualToString:), @"chPillMat");
    if (!r193) goto label_0x1102a4;
    r194 = DYMsg(DYMsg(r105[0xd10], @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r195 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r196 = DYMsg(r194, @selector(setBackgroundColor:), r195);
    r197 = DYMsg(r194, @selector(setSelectionStyle:), 0);
    r198 = DYMsg(r194, @selector(textLabel));
    r199 = DYMsg(r198, @selector(setText:), @"左侧分组栏材质");
    r200 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"左侧分组栏材质", 0);
    r201 = DYMsg(r194, @selector(textLabel));
    r202 = DYMsg(r201, @selector(setFont:), r200);
    r203 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r204 = DYMsg(r194, @selector(textLabel));
    r205 = DYMsg(r204, @selector(setTextColor:), r203);
    r206 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"磨砂", @"标准", @"清透"]);
    r207 = DYMsg(r33, @selector(channelPillGlassStyle));
    r208 = DYMsg(r206, @selector(setSelectedSegmentIndex:), ((r207 < 3) ? DYVal(r207 ) : DYVal(0)));
    r209 = DYMsg(r206, @selector(setFrame:), CGRectMake(0.0, 0.0, 148, 30));
    r210 = DYMsg(r206, @selector(addTarget:action:forControlEvents:), ((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(handleChannelPillGlassSegment:), 0x1000);
    r211 = DYMsg(r194, @selector(setAccessoryView:), r206);

label_0x110288: ;
    if (0) goto label_0x10f784;
    goto label_0x1100f0;

label_0x1102a4: ;
    r212 = DYMsg(0, @selector(isEqualToString:), @"chCardMat");
    if (!r212) goto label_0x1102fc;
    r213 = DYMsg(r33, @selector(channelCardGlassStyle));
    if (((r213 >> 63) & 1)) goto label_0x110354;
    r214 = DYMsg(@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"], @selector(count));
    if (r213 >= r214) goto label_0x110354;
    r215 = DYMsg(@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"], @selector(objectAtIndexedSubscript:), r213);
    goto label_0x110368;

label_0x1102fc: ;
    r216 = DYMsg(0, @selector(isEqualToString:), @"railPos");
    if (!r216) goto label_0x110378;
    r217 = DYMsg(r33, @selector(railPositionMode));
    if (((r217 >> 63) & 1)) goto label_0x1103a8;
    r218 = DYMsg(@[@"右侧", @"左侧", @"底部", @"陀螺仪自动"], @selector(count));
    if (r217 >= r218) goto label_0x1103a8;
    r219 = DYMsg(@[@"右侧", @"左侧", @"底部", @"陀螺仪自动"], @selector(objectAtIndexedSubscript:), r217);
    goto label_0x1103bc;

label_0x110354: ;
    r220 = DYMsg(@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"], @selector(firstObject));

label_0x110368: ;
    goto label_0x1103c8;

label_0x110378: ;
    r221 = DYMsg(0, @selector(isEqualToString:), @"railDock");
    if (!r221) goto label_0x1103f4;
    r222 = DYMsg(r33, @selector(railDockedInList));
    goto label_0x10f5d4;

label_0x1103a8: ;
    r223 = DYMsg(@[@"右侧", @"左侧", @"底部", @"陀螺仪自动"], @selector(firstObject));

label_0x1103bc: ;

label_0x1103c8: ;
    r224 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), v2, v0);

label_0x1103ec: ;
    goto label_0x11028c;

label_0x1103f4: ;
    r225 = DYMsg(v0, @selector(isEqualToString:), @"railListHeight");
    if (!r225) goto label_0x110444;
    r226 = DYMsg(r33, @selector(railListHeight));
    if (r226 < 0xf0) goto label_0x110484;
    r227 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ldpt");
    goto label_0x11048c;

label_0x110444: ;
    r228 = DYMsg(v0, @selector(isEqualToString:), @"railSep");
    if (!r228) goto label_0x1104c0;
    r229 = DYMsg(r33, @selector(railSeparateRowCards));
    r230 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeSwitchCellWithTitle:isOn:tag:), @"独立列表卡片", r229, 0xbcd);
    goto label_0x110628;

label_0x110484: ;

label_0x11048c: ;

label_0x110494: ;
    r231 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), v2, @"自动铺满");

label_0x1104ac: ;

label_0x1104b0: ;

label_0x1104b4: ;

label_0x1104b8: ;
    goto label_0x1103ec;

label_0x1104c0: ;
    r232 = DYMsg(v0, @selector(isEqualToString:), @"railListMat");
    if (!r232) goto label_0x110510;
    r233 = DYMsg(r33, @selector(railListGlassStyle));
    if (((r233 >> 63) & 1)) goto label_0x110634;
    r234 = DYMsg(@[@"磨砂", @"标准液态", @"清透液态", @"无背景"], @selector(count));
    if (r233 >= r234) goto label_0x110634;
    r235 = DYMsg(@[@"磨砂", @"标准液态", @"清透液态", @"无背景"], @selector(objectAtIndexedSubscript:), r233);
    goto label_0x110648;

label_0x110510: ;
    r236 = DYMsg(v0, @selector(isEqualToString:), @"railSelStyle");
    if (!r236) goto label_0x110658;
    r237 = DYMsg(DYMsg(r105[0xd10], @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r238 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r239 = DYMsg(r237, @selector(setBackgroundColor:), r238);
    r240 = DYMsg(r237, @selector(setSelectionStyle:), 0);
    r241 = DYMsg(r237, @selector(textLabel));
    r242 = DYMsg(r241, @selector(setText:), @"侧轨选中态样式");
    r243 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"侧轨选中态样式", 0);
    r244 = DYMsg(r237, @selector(textLabel));
    r245 = DYMsg(r244, @selector(setFont:), r243);
    r246 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r247 = DYMsg(r237, @selector(textLabel));
    r248 = DYMsg(r247, @selector(setTextColor:), r246);
    r249 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"纯色", @"标准", @"清透"]);
    r250 = DYMsg(r33, @selector(railSelectedStyle));
    r251 = DYMsg(r249, @selector(setSelectedSegmentIndex:), ((r250 < 3) ? DYVal(r250 ) : DYVal(0)));
    r252 = DYMsg(r249, @selector(setFrame:), CGRectMake(0.0, 0.0, 148, 30));
    r253 = DYMsg(r249, @selector(addTarget:action:forControlEvents:), ((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(handleRailSelectedStyleSegment:), 0x1000);
    r254 = DYMsg(r237, @selector(setAccessoryView:), r249);

label_0x110628: ;
    goto label_0x11028c;

label_0x110634: ;
    r255 = DYMsg(@[@"磨砂", @"标准液态", @"清透液态", @"无背景"], @selector(firstObject));

label_0x110648: ;
    goto label_0x110494;

label_0x110658: ;
    r256 = DYMsg(v0, @selector(isEqualToString:), @"railCustom");
    if (!r256) goto label_0x110690;
    r257 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), @"侧轨自定义文字 / 图标", @"设置");
    goto label_0x1104b4;

label_0x110690: ;
    r258 = DYMsg(v0, @selector(isEqualToString:), @"frostBlur");
    if (!r258) goto label_0x110718;
    r259 = DYMsg(0, @selector(objectForKeyedSubscript:), @"title");
    r260 = DYMsg(0, @selector(objectForKeyedSubscript:), @"val");
    r261 = DYMsg(r260, @selector(integerValue));
    r262 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%%");
    r263 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), r259, r262);
    goto label_0x1104b0;

label_0x110718: ;
    r264 = DYMsg(v0, @selector(isEqualToString:), @"frostTone");
    if (!r264) goto label_0x110880;
    r265 = DYMsg(DYMsg(r105[0xd10], @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r266 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r267 = DYMsg(r265, @selector(setBackgroundColor:), r266);
    r268 = DYMsg(r265, @selector(setSelectionStyle:), 0);
    r269 = DYMsg(r260, @selector(objectForKeyedSubscript:), @"title");
    r270 = DYMsg(r265, @selector(textLabel));
    r271 = DYMsg(r270, @selector(setText:), r269);
    r272 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r269, 0);
    r273 = DYMsg(r265, @selector(textLabel));
    r274 = DYMsg(r273, @selector(setFont:), r272);
    r275 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r276 = DYMsg(r265, @selector(textLabel));
    r277 = DYMsg(r276, @selector(setTextColor:), r275);
    r278 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"跟随", @"浅色", @"深色"]);
    r279 = DYMsg(r260, @selector(objectForKeyedSubscript:), @"tone");
    r280 = DYMsg(r279, @selector(integerValue));
    r281 = DYMsg(r278, @selector(setSelectedSegmentIndex:), ((r280 < 3) ? DYVal(r280 ) : DYVal(0)));
    r282 = DYMsg(r260, @selector(objectForKeyedSubscript:), @"tag");
    r283 = DYMsg(r282, @selector(integerValue));
    r284 = DYMsg(r278, @selector(setTag:), r283);
    r285 = DYMsg(r278, @selector(setFrame:), CGRectMake(0.0, 0.0, 148, 30));
    r286 = DYMsg(r278, @selector(addTarget:action:forControlEvents:), ((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(handleFrostToneSegment:), 0x1000);
    r287 = DYMsg(r265, @selector(setAccessoryView:), r278);
    goto label_0x1104ac;

label_0x110880: ;
    r288 = DYMsg(v0, @selector(isEqualToString:), @"groupMgr");
    if (!r288) goto label_0x11090c;
    r289 = DYMsg(r33, @selector(specialCareMemberIDsForStyle:), 0);
    r290 = DYMsg(r289, @selector(count));
    r291 = DYMsg(r33, @selector(customMessageGroupsForStyle:), 0);
    r292 = DYMsg(r291, @selector(count));
    r293 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"特别关心%ld · 自定义%ld");
    r294 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), @"分组排序 / 特别关心 / 新建分组", r293);
    goto label_0x110624;

label_0x11090c: ;
    r295 = DYMsg(v0, @selector(isEqualToString:), @"secRename");
    if (!r295) goto label_0x110968;
    r296 = DYMsg(r295, @selector(objectForKeyedSubscript:), @"sid");
    r297 = DYMsg(r33, @selector(messageSectionTitleForId:style:), r296, 0);
    r298 = DYMsg(r296, @selector(isEqualToString:), @"special");
    if (!(r298 & 1)) goto label_0x110970;
    goto label_0x110a00;

label_0x110968: ;
    goto label_0x1104b8;

label_0x110970: ;
    r299 = DYMsg(1, @selector(isEqualToString:), @"pinned");
    if (!(r299 & 1)) goto label_0x11098c;
    goto label_0x110a00;

label_0x11098c: ;
    r300 = DYMsg(1, @selector(isEqualToString:), @"friends");
    if (!(r300 & 1)) goto label_0x1109a8;
    goto label_0x110a00;

label_0x1109a8: ;
    r301 = DYMsg(1, @selector(isEqualToString:), @"groups");
    if (!(r301 & 1)) goto label_0x1109c4;
    goto label_0x110a00;

label_0x1109c4: ;
    r302 = DYMsg(1, @selector(isEqualToString:), @"system");
    if (!(r302 & 1)) goto label_0x1109e0;
    goto label_0x110a00;
    r303 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自定义分组「%@」");
    r304 = DYMsg(((r92 == r93) ? DYVal(3 ) : DYVal(0)), @selector(makeActionCellWithTitle:detail:), r303, r297);
    goto label_0x1104b0;

label_0x10f168: ;
label_0x10f2d4: ;
label_0x10f2e8: ;
label_0x10f488: ;
label_0x10f500: ;
label_0x10f520: ;
label_0x10f5e8: ;
label_0x10f64c: ;
label_0x10f764: ;
label_0x10f768: ;
label_0x10f77c: ;
label_0x10f7c8: ;
label_0x10f9e8: ;
label_0x10fae8: ;
label_0x10fc34: ;
label_0x10fce0: ;
label_0x10fd10: ;
label_0x10fe9c: ;
label_0x10fedc: ;
label_0x1100f0: ;
label_0x1100f4: ;
label_0x110284: ;
label_0x11028c: ;
label_0x110624: ;
label_0x1109e0: ;
label_0x110a00: ;
    return (id)DYVal();
}

// [0x110a24..0x110f30]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v0;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(mistRowDescriptorAtIndexPath:), didSelectRowAtIndexPath);
    if (!r2) goto label_0x110a8c;
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"type");
    r4 = DYMsg(r3, @selector(isEqualToString:), @"ruler");
    if (!r4) goto label_0x110c5c;
    r5 = DYMsg(self, @selector(presentMistRulerForDescriptor:), r2);
    goto label_0x110c5c;
    r6 = DYMsg(self, @selector(kind));
    if (r6 != 4) goto label_0x110ac8;
    r7 = DYMsg(self, @selector(showsChatTimelineControls));
    if (!r7) goto label_0x110b80;
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r8 != 1) goto label_0x110b80;
    r9 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r9 != 2) goto label_0x110c5c;
    r10 = DYMsg(self, @selector(presentChatTimelineNickColorPicker));
    goto label_0x110c5c;
    r11 = DYMsg(self, @selector(kind));
    if (r11 != 5) goto label_0x110be4;
    r12 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r12 == 2) goto label_0x110c5c;
    r13 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r13 != 1) goto label_0x110c28;
    r14 = DYMsg(self, @selector(msgListStyleRowsForCurrentSelection));
    r15 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (((r15 >> 63) & 1)) goto label_0x110bdc;
    r16 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r17 = DYMsg(r14, @selector(count));
    if (r16 >= r17) goto label_0x110bdc;
    r18 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r19 = DYMsg(r14, @selector(objectAtIndexedSubscript:), r18);
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"k");
    r21 = DYMsg(r20, @selector(isEqualToString:), @"filterRename");
    if (!r21) goto label_0x110d38;
    r22 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"tab");
    r23 = DYMsg(r22, @selector(integerValue));
    r24 = DYMsg(self, @selector(presentRenameFilterTab:), r23);
    goto label_0x110e40;

label_0x110b80: ;
    r25 = DYMsg(self, @selector(showsChatTimelineControls));
    r26 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r26 != ((r25 == 0) ? 1 : (1 + 1))) goto label_0x110c28;
    r27 = DYMsg(self, @selector(chatStyleTuningRows));
    r28 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r29 = DYMsg(r27, @selector(count));
    if (r28 >= r29) goto label_0x110bdc;
    r30 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r31 = DYMsg(r27, @selector(objectAtIndexedSubscript:), r30);
    r32 = DYMsg(self, @selector(presentChatTuningRow:), r31);
    goto label_0x110c5c;
    r33 = DYMsg(self, @selector(kind));
    if (r33 != 2) goto label_0x110c0c;
    r34 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r34) goto label_0x110c28;
    r35 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r35) goto label_0x110c5c;
    r36 = DYMsg(self, @selector(presentProfileBgModePicker));
    goto label_0x110c5c;
    r37 = DYMsg(self, @selector(kind));
    if (!r37) goto label_0x110c70;
    r38 = DYMsg(self, @selector(kind));
    if (r38 != 3) goto label_0x110c28;
    r39 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r39) goto label_0x110c5c;
    r40 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r41 = DYMsg(self, @selector(selectedIndex));
    if (r40 == r41) goto label_0x110c5c;
    r42 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r43 = DYMsg(self, @selector(setSelectedIndex:), r42);
    r44 = DYMsg(tableView, @selector(reloadData));
    r45 = DYMsg(self, @selector(selectedIndex));
    r46 = DYMsg(self, @selector(rebuildPreviewForIndex:), r45);
    return;
    r47 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r47 == 3) goto label_0x110c5c;
    r48 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r48 != 1) goto label_0x110c9c;
    r49 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r49) goto label_0x110c5c;
    r50 = DYMsg(self, @selector(presentRenameMessageNavTitle));
    goto label_0x110c5c;
    r51 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r51 != 2) goto label_0x110c28;
    *&local_0x58 = /* weak */ self;
    r52 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r53 = DYMsg(r52, @selector(showBubbleWall));
    r54 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r54) goto label_0x110d8c;
    r55 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r55 != ((r53 == 0) ? 6 : (6 + 1))) goto label_0x110d98;
    r56 = hook_or_fn_0x053bb4(self, @"消息页装扮图标", 0, &local_0x30);
    goto label_0x110de4;

label_0x110d38: ;
    r57 = DYMsg(r20, @selector(isEqualToString:), @"chTitle");
    if (!r57) goto label_0x110d54;
    r58 = DYMsg(self, @selector(presentRenameChannelTitle));
    goto label_0x110e40;

label_0x110d54: ;
    r59 = DYMsg(r20, @selector(isEqualToString:), @"chCardMat");
    if (!r59) goto label_0x110d70;
    r60 = DYMsg(self, @selector(presentChannelCardGlassPicker));
    goto label_0x110e40;

label_0x110d70: ;
    r61 = DYMsg(r20, @selector(isEqualToString:), @"railPos");
    if (!r61) goto label_0x110df0;
    r62 = DYMsg(self, @selector(presentRailPositionPicker));
    goto label_0x110e40;

label_0x110d8c: ;
    r63 = DYMsg(self, @selector(presentBoardCardStylePicker));
    goto label_0x110de8;
    r64 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r64 != (&local_0x30 + 0x20)) goto label_0x110de8;
    r65 = hook_or_fn_0x053bb4(self, @"互动消息图标", 1, &local_0x8);
    goto label_0x110c5c;

label_0x110df0: ;
    r66 = DYMsg(r20, @selector(isEqualToString:), @"railListHeight");
    if (!r66) goto label_0x110e0c;
    r67 = DYMsg(self, @selector(presentRailListHeightRuler));
    goto label_0x110e40;

label_0x110e0c: ;
    r68 = DYMsg(r20, @selector(isEqualToString:), @"railListMat");
    if (!r68) goto label_0x110e28;
    r69 = DYMsg(self, @selector(presentRailListGlassPicker));
    goto label_0x110e40;

label_0x110e28: ;
    r70 = DYMsg(r20, @selector(isEqualToString:), @"railCustom");
    if (!r70) goto label_0x110e48;
    r71 = DYMsg(self, @selector(presentRailCustomItemPicker));
    goto label_0x110bd8;

label_0x110e48: ;
    r72 = DYMsg(r20, @selector(isEqualToString:), @"frostBlur");
    if (!r72) goto label_0x110ec0;
    r73 = DYMsg(((r53 == 0) ? 6 : (6 + 1)), @selector(objectForKeyedSubscript:), @"target");
    r74 = DYMsg(((r53 == 0) ? 6 : (6 + 1)), @selector(objectForKeyedSubscript:), @"title");
    r75 = DYMsg(((r53 == 0) ? 6 : (6 + 1)), @selector(objectForKeyedSubscript:), @"val");
    r76 = DYMsg(r75, @selector(integerValue));
    r77 = DYMsg(self, @selector(presentFrostBlurRulerForTarget:title:currentVal:), r73, r74, r76);
    goto label_0x110b78;

label_0x110ec0: ;
    r78 = DYMsg(r20, @selector(isEqualToString:), @"groupMgr");
    if (!r78) goto label_0x110edc;
    r79 = DYMsg(self, @selector(presentMessageGroupManager));
    goto label_0x110e40;

label_0x110edc: ;
    r80 = DYMsg(r20, @selector(isEqualToString:), @"secRename");
    if (!r80) goto label_0x110e40;
    r81 = DYMsg(((r53 == 0) ? 6 : (6 + 1)), @selector(objectForKeyedSubscript:), @"sid");
    r82 = DYMsg(self, @selector(presentRenameSectionId:), r81);
    goto label_0x110b78;
    goto label_0x110f14;
    goto label_0x110f28;
    goto label_0x110f24;

label_0x110f24: ;
    r83 = __Unwind_Resume(v0);

label_0x110a8c: ;
label_0x110ac8: ;
label_0x110b78: ;
label_0x110bd8: ;
label_0x110bdc: ;
label_0x110be4: ;
label_0x110c0c: ;
label_0x110c28: ;
label_0x110c5c: ;
label_0x110c70: ;
label_0x110c9c: ;
label_0x110d98: ;
label_0x110de4: ;
label_0x110de8: ;
label_0x110e40: ;
label_0x110f14: ;
label_0x110f28: ;
    return;
}

// [0x110f30..0x1111dc]
- (void)presentTextPromptWithTitle:(id)title placeholder:(id)placeholder initialValue:(id)initialValue onApply:(id /* block */)onApply {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x38, local_0x60, local_0x8, local_0x90;
    DYVal v29;
    if (!DYCallSDK(NSClassFromString, @"DIInsTextInputModalVC")) goto label_0x111090;
    r1 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"DIInsTextInputModalVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setValue:forKey:), ((title == 0) ? DYVal(@"" ) : DYVal(title)), @"dialogTitle");
    r3 = DYMsg(r1, @selector(setValue:forKey:), ((initialValue == 0) ? DYVal(@"" ) : DYVal(initialValue)), @"initialText");
    r4 = DYMsg(r1, @selector(setValue:forKey:), ((placeholder == 0) ? DYVal(@"" ) : DYVal(placeholder)), @"placeholderText");
    r5 = DYMsg(r1, @selector(setValue:forKey:), @"恢复默认", @"resetTitle");
    r6 = DYMsg((v29 - 0x88), @selector(copy));
    r7 = DYMsg(r1, @selector(setValue:forKey:), r6, @"onReset");
    r8 = DYMsg(&local_0x90, @selector(copy));
    r9 = DYMsg(r1, @selector(setValue:forKey:), r8, @"onSave");
    r10 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r11 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    r12 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    goto label_0x1111bc;

label_0x111090: ;
    r13 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), title, 0, 1);
    r14 = DYMsg(r13, @selector(addTextFieldWithConfigurationHandler:), &local_0x60);
    r15 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r16 = DYMsg(r13, @selector(addAction:), r15);
    r17 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"恢复默认", 2, &local_0x38);
    r18 = DYMsg(r13, @selector(addAction:), r17);
    r19 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x8);
    r20 = DYMsg(r13, @selector(addAction:), r19);
    r21 = DYMsg(self, @selector(presentViewController:animated:completion:), r13, 1, 0);

label_0x1111bc: ;
    return;
}

// [0x1111dc..0x111270]
- (void)presentRenameMessageNavTitle {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageNavTitle));
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self, @selector(presentTextPromptWithTitle:placeholder:initialValue:onApply:), @"顶部「消息」文字自定义", @"留空默认显示 消息", r2, &local_0x0);
    return;
    r4 = __Unwind_Resume(r2, &local_0x28, @"顶部「消息」文字自定义", @"留空默认显示 消息");
    return;
}

// [0x111270..0x111304]
- (void)presentRenameChannelTitle {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(channelCustomTitle));
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self, @selector(presentTextPromptWithTitle:placeholder:initialValue:onApply:), @"频道标题自定义", @"留空默认显示 My Channel", r2, &local_0x0);
    return;
    r4 = __Unwind_Resume(r2, &local_0x28, @"频道标题自定义", @"留空默认显示 My Channel");
    return;
}

// [0x111304..0x111364]
- (void)handleChannelPillGlassSegment:(id)handleChannelPillGlassSegment {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    r1 = DYMsg(handleChannelPillGlassSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChannelPillGlassStyle:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(reloadData));
    r6 = DYMsg(self, @selector(selectedIndex));
    DYMsg(self, @selector(rebuildPreviewForIndex:), r6);
    return;
}

// [0x111364..0x111400]
- (void)handleFrostToneSegment:(id)handleFrostToneSegment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = DYMsg(handleFrostToneSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(handleFrostToneSegment, @selector(tag));
    if (r3 != 0x1bbd) goto label_0x1113b0;
    r4 = DYMsg(r2, @selector(setChannelPillFrostTone:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    goto label_0x1113e4;
    r5 = DYMsg(handleFrostToneSegment, @selector(tag));
    if (r5 != 0x1bbe) goto label_0x1113cc;
    r6 = DYMsg(r2, @selector(setChannelCardFrostTone:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    goto label_0x1113e4;
    r7 = DYMsg(handleFrostToneSegment, @selector(tag));
    if (r7 != 0x1bbf) goto label_0x1113e4;
    r8 = DYMsg(r2, @selector(setRailListFrostTone:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    r9 = DYMsg(self, @selector(selectedIndex));
    r10 = DYMsg(self, @selector(rebuildPreviewForIndex:), r9);
    return;

label_0x1113b0: ;
label_0x1113cc: ;
label_0x1113e4: ;
    return;
}

// [0x111400..0x11152c]
- (void)presentFrostBlurRulerForTarget:(id)presentFrostBlurRulerForTarget title:(id)title currentVal:(NSInteger)currentVal {
    DYVal r1, r2;
    DYVal v29;
    *(v29 - 0x68) = /* weak */ self;
    r1 = hook_or_fn_0x4c3af8(self, ((title == 0) ? DYVal(@"磨砂模糊度" ) : DYVal(title)), 10, 100);
    return;
    r2 = __Unwind_Resume(presentFrostBlurRulerForTarget, ((title == 0) ? DYVal(@"磨砂模糊度" ) : DYVal(title)), 10, 100);
    return;
}

// [0x11152c..0x111668]
- (void)presentRailListHeightRuler {
    DYVal r1, r2, r4, r5, r6, r7, tmp3;
    DYVal v0, v29;
    *(v29 - 0x48) = /* weak */ self;
    r1 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r2 = DYMsg(r1, @selector(bounds));
    tmp3 = ((((0x5c0000 > 0xf0) ? DYVal(0x5c0000 ) : DYVal(240)) < 0x320) ? ((0x5c0000 > 0xf0) ? DYVal(0x5c0000 ) : DYVal(240)) : 800);
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(railListHeight));
    r6 = hook_or_fn_0x4c3af8(self, @"消息列表显示范围", 240, 800);
    return;
    goto label_0x111660;
    goto label_0x11165c;

label_0x11165c: ;
    r7 = __Unwind_Resume(v0);

label_0x111660: ;
    return;
}

// [0x111668..0x1117b0]
- (void)presentRailListGlassPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x38, local_0x8;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railListGlassStyle));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x38 = /* weak */ self;
    r4 = DYMsg(@[@"磨砂", @"标准液态", @"清透液态", @"无背景"], @selector(count));
    if (0 >= r4) goto label_0x111744;
    r5 = DYMsg(@[@"磨砂", @"标准液态", @"清透液态", @"无背景"], @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r5, (r2 != 0), &local_0x8);
    r7 = DYMsg(r3, @selector(addObject:), r6);
    goto label_0x1116e4;
    r8 = DYMsg(r6, @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r9 = DYMsg(r3, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"square.stack.3d.up", @"消息列表容器材质", 0, r3);
    return;
    goto label_0x111798;
    goto label_0x111798;

label_0x111798: ;
    goto label_0x1117a8;
    r11 = __Unwind_Resume(v0);

label_0x1116e4: ;
label_0x111744: ;
label_0x1117a8: ;
    return;
}

// [0x1117b0..0x1118f8]
- (void)presentChannelCardGlassPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x38, local_0x8;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(channelCardGlassStyle));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x38 = /* weak */ self;
    r4 = DYMsg(@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"], @selector(count));
    if (0 >= r4) goto label_0x11188c;
    r5 = DYMsg(@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"], @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r5, (r2 != 0), &local_0x8);
    r7 = DYMsg(r3, @selector(addObject:), r6);
    goto label_0x11182c;
    r8 = DYMsg(r6, @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r9 = DYMsg(r3, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"square.stack.3d.up", @"右侧卡片材质", 0, r3);
    return;
    goto label_0x1118e0;
    goto label_0x1118e0;

label_0x1118e0: ;
    goto label_0x1118f0;
    r11 = __Unwind_Resume(v0);

label_0x11182c: ;
label_0x11188c: ;
label_0x1118f0: ;
    return;
}

// [0x1118f8..0x111938]
- (void)handleMsgLongPressGlassSegment:(id)handleMsgLongPressGlassSegment {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = DYMsg(handleMsgLongPressGlassSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setMessageLongPressGlassMode:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    return;
}

// [0x111938..0x111980]
- (void)handleRailListGlassSegment:(id)handleRailListGlassSegment {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = DYMsg(handleRailListGlassSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setRailListGlassStyle:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    r4 = DYMsg(self, @selector(selectedIndex));
    DYMsg(self, @selector(rebuildPreviewForIndex:), r4);
    return;
}

// [0x111980..0x1119c8]
- (void)handleRailSelectedStyleSegment:(id)handleRailSelectedStyleSegment {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = DYMsg(handleRailSelectedStyleSegment, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setRailSelectedStyle:), ((v8 < 2) ? DYVal(v8 ) : DYVal(2)));
    r4 = DYMsg(self, @selector(selectedIndex));
    DYMsg(self, @selector(rebuildPreviewForIndex:), r4);
    return;
}

// [0x1119c8..0x111b10]
- (void)presentRailPositionPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x38, local_0x8;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railPositionMode));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x38 = /* weak */ self;
    r4 = DYMsg(@[@"右侧", @"左侧", @"底部（自动避让/补位底栏）", @"陀螺仪自动"], @selector(count));
    if (0 >= r4) goto label_0x111aa4;
    r5 = DYMsg(@[@"右侧", @"左侧", @"底部（自动避让/补位底栏）", @"陀螺仪自动"], @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r5, (r2 != 0), &local_0x8);
    r7 = DYMsg(r3, @selector(addObject:), r6);
    goto label_0x111a44;
    r8 = DYMsg(r6, @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r9 = DYMsg(r3, @selector(addObject:), r8);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"sidebar.squares.right", @"侧轨停靠位置", 0, r3);
    return;
    goto label_0x111af8;
    goto label_0x111af8;

label_0x111af8: ;
    goto label_0x111b08;
    r11 = __Unwind_Resume(v0);

label_0x111a44: ;
label_0x111aa4: ;
label_0x111b08: ;
    return;
}

// [0x111b10..0x111ea4]
- (void)presentRailCustomItemPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x178, local_0x28, local_0x60, local_0xa8, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v29, v6, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), @[@"all", @"全部"]);
    r3 = DYMsg(r2, @selector(addObject:), @[@"unread", @"未读"]);
    r4 = DYMsg(r1, @selector(messageSectionOrderForStyle:), 3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf8), 16);
    if (!r5) goto label_0x111c30;

label_0x111bac: ;

label_0x111bb0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x111bc0;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x111bc0: ;
    r7 = DYMsg(r1, @selector(messageSectionTitleForId:style:), v8[0], 3);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x178, 2);
    r9 = DYMsg(r2, @selector(addObject:), r8);
    if ((0 + 1) < r5) goto label_0x111bb0;
    r10 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf8), 16);
    if (r10) goto label_0x111bac;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0xa8 = /* weak */ self;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf8, 16);
    if (!r12) goto label_0x111df0;

label_0x111c78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x111c88;
    r13 = DYCallSDK(objc_enumerationMutation, r2);

label_0x111c88: ;
    r14 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r15 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r16 = DYMsg(r1, @selector(railCustomLabelForGroupId:), r14);
    r17 = DYMsg(r1, @selector(railCustomIconForGroupId:), r14);
    if (!(r17 == 0)) goto label_0x111d28;
    r18 = DYMsg(r16, @selector(length));
    if (!r18) goto label_0x111d20;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" · 「%@」");
    goto label_0x111d28;

label_0x111d20: ;
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@");
    r21 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r20, 1, &local_0x28);
    r22 = DYMsg(r11, @selector(addObject:), r21);
    if ((0 + 1) < r12) goto label_0x111c7c;
    r23 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf8, 16);
    if (r23) goto label_0x111c78;
    r24 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r25 = DYMsg(r11, @selector(addObject:), r24);
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r24, @"square.and.pencil", @"侧轨自定义文字 / 图标", @"选择要自定义的分组按钮", v6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x111e58;
    return;

label_0x111e58: ;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;
    goto label_0x111e80;

label_0x111e80: ;
    goto label_0x111ea0;
    goto label_0x111e84;
    r27 = __Unwind_Resume((&local_0x28 + 0x30));

label_0x111c30: ;
label_0x111c7c: ;
label_0x111d28: ;
label_0x111df0: ;
label_0x111e84: ;
label_0x111ea0: ;
    return;
}

// [0x111ea4..0x112184]
- (void)presentRailCustomizeActionsForGroupId:(id)presentRailCustomizeActionsForGroupId groupName:(id)groupName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x48, local_0x8, local_0x80;
    DYVal v0, v29;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"rail_grp_%@");
    *(v29 - 0x70) = /* weak */ self;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义文字", 0, &local_0x80);
    r5 = DYMsg(r3, @selector(addObject:), r4);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从相册选择自定义图标", 1, &local_0x48);
    r7 = DYMsg(r3, @selector(addObject:), r6);
    r8 = DYMsg(r1, @selector(railCustomLabelForGroupId:), presentRailCustomizeActionsForGroupId);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x112008;
    goto label_0x112024;
    r10 = DYMsg(r1, @selector(railCustomIconForGroupId:), presentRailCustomizeActionsForGroupId);
    if (!r10) goto label_0x11209c;

label_0x112024: ;
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"清除图文恢复默认", 2, &local_0x8);
    r12 = DYMsg(r3, @selector(addObject:), r11);

label_0x11209c: ;
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r14 = DYMsg(r3, @selector(addObject:), r13);
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自定义「%@」");
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"sparkles.rectangle.stack", r15, @"若同时设置图标与文字，优先显示自定义图标", r3);
    return;
    goto label_0x11217c;
    goto label_0x11216c;
    goto label_0x112168;
    goto label_0x112174;

label_0x112168: ;

label_0x11216c: ;

label_0x112174: ;
    r17 = __Unwind_Resume(v0);

label_0x112008: ;
label_0x11217c: ;
    return;
}

// [0x112184..0x11224c]
- (void)handleClassicPreviewLongPress:(id)handleClassicPreviewLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v4;
    r1 = DYMsg(handleClassicPreviewLongPress, @selector(state));
    if (r1 != 1) goto label_0x112240;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r5 = DYMsg(handleClassicPreviewLongPress, @selector(view));
    r6 = DYMsg(r5, @selector(accessibilityLabel));
    r7 = DYMsg(r4, @selector(setTitle:), ((r6 == 0) ? DYVal(@"好友会话" ) : DYVal(r6)));
    r8 = DYMsg(handleClassicPreviewLongPress, @selector(view));
    r9 = DYMsg(handleClassicPreviewLongPress, @selector(view));
    r10 = DYMsg(handleClassicPreviewLongPress, @selector(locationInView:), r9);
    r11 = DYMsg(self, @selector(showPreviewLongPressMenuForItem:anchorView:point:), r4, r8, v4);

label_0x112240: ;
    return;
}

// [0x11224c..0x1122e8]
- (void)dismissPreviewLongPressMenu:(id)dismissPreviewLongPressMenu {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(stageCard));
    r2 = DYMsg(r1, @selector(viewWithTag:), 0x17dcd);
    if (!r2) goto label_0x1122dc;
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;

label_0x1122dc: ;
    return;
}

// [0x1122e8..0x112318]
- (void)handlePreviewLongPressItemTap:(id)handlePreviewLongPressItemTap {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(dismissPreviewLongPressMenu:), 0);
    return;
}

// [0x112318..0x112aa0]
- (void)showPreviewLongPressMenuForItem:(id)showPreviewLongPressMenuForItem anchorView:(id)anchorView point:(CGPoint)point {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98;
    DYVal local_0x50, local_0x80;
    DYVal v0, v2, v3, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(stageCard));
    if (!r1) goto label_0x112a90;
    r2 = DYMsg(self, @selector(stageCard));
    r3 = DYMsg(r2, @selector(viewWithTag:), 0x17dcd);
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsg(self, @selector(stageCard));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(showPreviewLongPressMenuForItem, anchorView, point, d3));
    r8 = DYMsg(r7, @selector(setTag:), 0x17dcd);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0x17dcd, anchorView);
    r10 = DYMsg(r7, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(r7, @selector(setAlpha:), 0.0);
    r12 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissPreviewLongPressMenu:));
    r13 = DYMsg(r7, @selector(addGestureRecognizer:), r12);
    r14 = DYMsg(self, @selector(stageCard));
    if (!anchorView) goto label_0x112440;
    r15 = DYMsg(anchorView, @selector(convertPoint:toView:), r14, @selector(dismissPreviewLongPressMenu:));
    goto label_0x112468;
    r16 = DYMsg(r14, @selector(bounds));
    r17 = DYMsg(self, @selector(stageCard));
    r18 = DYMsg(r17, @selector(bounds));
    r19 = DYMsg(@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]], @selector(count));
    r20 = DYMsg(self, @selector(stageCard));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYMsg(self, @selector(stageCard));
    r23 = DYMsg(r22, @selector(bounds));
    r24 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((((d3 * 0.5) - (0.0 * 44)) + -10), -10, 176, d3));
    r25 = DYMsg(r24, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), 18);
    r27 = DYMsg(r24, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r29 = DYMsg(r24, @selector(setClipsToBounds:), 1);
    r30 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r31 = DYMsg(r30, @selector(messageLongPressGlassMode));
    r32 = DYMsg(self, @selector(stageCard));
    r33 = DYMsg(r32, @selector(traitCollection));
    r34 = DYMsg(r33, @selector(userInterfaceStyle));
    if (r31 < 1) goto label_0x112714;
    r35 = hook_or_fn_0x038560(r32, 26, 0, 0);
    if (!r35) goto label_0x112618;
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x112618;
    r36 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    r37 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r36, 0, 0);
    if (!(r37 & 1)) goto label_0x112618;
    r38 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", r36, 0, 0);
    r39 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r38, (r31 == 2));
    if (!r39) goto label_0x112618;
    r40 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r38, (r31 == 2), 0);
    r41 = DYCallSDK(objc_opt_respondsToSelector, r39, r40, (r31 == 2), 0);
    if (!(r41 & 1)) goto label_0x11263c;
    r42 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r40, (r31 == 2), 0);
    r43 = DYMsg(r39, r42, 1);
    goto label_0x11263c;

label_0x112618: ;
    r44 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r31 == 2) ? 6 : (6 + 1)));
    r45 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r44);
    r46 = DYMsg(r24, @selector(bounds));
    r47 = DYMsg(r45, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r48 = DYMsg(r45, @selector(setAutoresizingMask:), 18);
    r49 = DYMsg(r45, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerRadius:), 18);
    r51 = DYMsg(r45, @selector(setClipsToBounds:), 1);
    r52 = DYMsg(r24, @selector(addSubview:), r45);
    r53 = DYMsg(r24, @selector(layer));
    r54 = DYMsg(r53, @selector(setBorderWidth:), 0.7);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r45, v3);
    r56 = DYMsg(r55, @selector(CGColor));
    r57 = DYMsg(r24, @selector(layer));
    r58 = DYMsg(r57, @selector(setBorderColor:), r56);
    if (r34 == 2) goto label_0x112760;
    goto label_0x112778;

label_0x112714: ;
    if (r34 != 2) goto label_0x11272c;
    goto label_0x112734;

label_0x11272c: ;

label_0x112734: ;
    r59 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r60 = DYMsg(r24, @selector(setBackgroundColor:), r59);
    if (r34 != 2) goto label_0x112774;

label_0x112760: ;
    goto label_0x11278c;

label_0x112774: ;

label_0x112778: ;

label_0x11278c: ;
    r61 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r62 = DYMsg(r61, @selector(colorWithAlphaComponent:), v2);
    r63 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r64 = DYMsg(@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]], @selector(count));
    if (0 >= r64) goto label_0x1129bc;
    r65 = DYMsg(@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]], @selector(count));
    r66 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r67 = DYMsg(r66, @selector(setFrame:), CGRectMake(0.0, (14 * 44), 176, 44));
    r68 = DYMsg(r66, @selector(addTarget:action:forControlEvents:), self, v3, 64);
    if (0 != (r65 - 1)) goto label_0x112868;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x112870;

label_0x112868: ;
    r70 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, d2, 44));
    r71 = DYMsg(@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]], @selector(objectAtIndexedSubscript:), 0);
    r72 = DYMsg(r71, @selector(objectAtIndexedSubscript:), 1);
    r73 = DYMsg(r70, @selector(setText:), r72);
    r74 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r72, v3);
    r75 = DYMsg(r70, @selector(setFont:), r74);
    r76 = DYMsg(r70, @selector(setTextColor:), r61);
    r77 = DYMsg(r66, @selector(addSubview:), r70);
    r78 = DYMsg(@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]], @selector(objectAtIndexedSubscript:), 0);
    r79 = DYMsg(r78, @selector(objectAtIndexedSubscript:), 0);
    r80 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r79, v3);
    r81 = DYMsg(r80, @selector(imageWithRenderingMode:), 2);
    r82 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r81);
    r83 = DYMsg(r82, @selector(setTintColor:), r61);
    r84 = DYMsg(r82, @selector(setContentMode:), 1);
    r85 = DYMsg(r82, @selector(setFrame:), CGRectMake(144, 13, 18, 18));
    r86 = DYMsg(r66, @selector(addSubview:), r82);
    if (!0) goto label_0x112990;
    r87 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 0.0, 18, 0.5));
    r88 = DYMsg(r87, @selector(setBackgroundColor:), r62);
    r89 = DYMsg(r66, @selector(addSubview:), r87);

label_0x112990: ;
    r90 = DYMsg(r24, @selector(addSubview:), r66);
    goto label_0x1127fc;
    r91 = DYMsg(r66, @selector(addSubview:), r24);
    r92 = DYMsg(self, @selector(stageCard));
    r93 = DYMsg(r92, @selector(addSubview:), r66);
    r94 = DYMsg(self, @selector(stageCard));
    r95 = DYMsg(r94, @selector(bringSubviewToFront:), r66);
    r96 = DYCallSDK(CGAffineTransformMakeScale, r94, r66);
    r97 = DYMsg(r24, @selector(setTransform:), &local_0x80);
    r98 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x50, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x112440: ;
label_0x112468: ;
label_0x11263c: ;
label_0x1127fc: ;
label_0x112870: ;
label_0x1129bc: ;
label_0x112a90: ;
    return;
}

// [0x112aa0..0x112bd4]
- (void)presentRenameFilterTab:(NSInteger)presentRenameFilterTab {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x38, local_0x8;
    if (presentRenameFilterTab > 3) goto label_0x112ae0;
    r1 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(objectAtIndexedSubscript:), presentRenameFilterTab);
    goto label_0x112ae8;

label_0x112ae0: ;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(messageFilterTitleForTab:), presentRenameFilterTab);
    *&local_0x38 = /* weak */ self;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自定义「%@」名称");
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"留空默认显示 %@");
    r6 = DYMsg(r3, @selector(isEqualToString:), @"分组");
    r7 = DYMsg(self, @selector(presentTextPromptWithTitle:placeholder:initialValue:onApply:), r4, r5, ((r6 != 0) ? DYVal(@"" ) : DYVal(r3)), &local_0x8);
    return;
    goto label_0x112bcc;
    r8 = __Unwind_Resume((&local_0x8 + 0x20), &local_0x38, r4, r5);

label_0x112ae8: ;
label_0x112bcc: ;
    return;
}

// [0x112bd4..0x112ce8]
- (void)presentRenameSectionId:(id)presentRenameSectionId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10;
    DYVal v29;
    r1 = DYMsg(presentRenameSectionId, @selector(length));
    if (!r1) goto label_0x112cc8;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(self, @selector(kind));
    if (r3 != 5) goto label_0x112c20;
    r4 = DYMsg(self, @selector(selectedIndex));
    goto label_0x112c24;

label_0x112c20: ;
    r5 = DYMsg(r2, @selector(messageSectionTitleForId:style:), presentRenameSectionId, 0);
    *(v29 - 0x38) = /* weak */ self;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"重命名「%@」");
    r7 = DYMsg(self, @selector(presentTextPromptWithTitle:placeholder:initialValue:onApply:), r6, @"输入分组名称（留空恢复默认）", r5, &local_0x10);
    return;
    goto label_0x112ce0;
    r8 = __Unwind_Resume((&local_0x10 + 0x28), (v29 - 0x38), r6, @"输入分组名称（留空恢复默认）");

label_0x112c24: ;
label_0x112cc8: ;
label_0x112ce0: ;
    return;
}

// [0x112ce8..0x112e24]
- (void)presentMessageGroupManager {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"DIDYskinMessageGroupManagerVC")) goto label_0x112e04;
    r1 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"DIDYskinMessageGroupManagerVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(self, @selector(kind));
    if (r2 != 5) goto label_0x112d30;
    r3 = DYMsg(self, @selector(selectedIndex));
    goto label_0x112d34;

label_0x112d30: ;

label_0x112d34: ;
    r4 = DYCallSDK(NSSelectorFromString, @"setGroupStyleScope:");
    r5 = DYCallSDK(objc_opt_respondsToSelector, r1, r4);
    if (!(r5 & 1)) goto label_0x112d50;
    r6 = DYMsg(r1, r4, 0);
    *&local_0x28 = /* weak */ self;
    r7 = DYCallSDK(NSSelectorFromString, @"setOnDidChange:", self, 0);
    r8 = DYCallSDK(objc_opt_respondsToSelector, r1, r7, 0);
    if (!(r8 & 1)) goto label_0x112da4;
    r9 = DYMsg(r1, r7, &local_0x0);

label_0x112da4: ;
    r10 = DYMsg(self, @selector(navigationController));
    if (!r10) goto label_0x112dd8;
    r11 = DYMsg(self, @selector(navigationController));
    r12 = DYMsg(r11, @selector(pushViewController:animated:), r1, 1);
    goto label_0x112df8;

label_0x112dd8: ;
    r13 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r14 = DYMsg(r13, @selector(setModalPresentationStyle:), 1);
    r15 = DYMsg(self, @selector(presentViewController:animated:completion:), r13, 1, 0);

label_0x112e04: ;
    return;
    goto label_0x112e1c;
    goto label_0x112e18;

label_0x112e18: ;
    r16 = __Unwind_Resume(v0);

label_0x112d50: ;
label_0x112df8: ;
label_0x112e1c: ;
    return;
}

// [0x112e24..0x112e30]
- (id)navTitleText {
    return self->_navTitleText;
}

// [0x112e30..0x112e3c]
- (void)setNavTitleText:(id)navTitleText {
    self->_navTitleText = navTitleText;
    return;
}

// [0x112e3c..0x112e48]
- (NSInteger)kind {
    return self->_kind;
}

// [0x112e48..0x112e54]
- (void)setKind:(NSInteger)kind {
    self->_kind = kind;
    return;
}

// [0x112e54..0x112e60]
- (id)options {
    return self->_options;
}

// [0x112e60..0x112e6c]
- (void)setOptions:(id)options {
    self->_options = options;
    return;
}

// [0x112e6c..0x112e78]
- (NSInteger)appliedIndex {
    return self->_appliedIndex;
}

// [0x112e78..0x112e84]
- (void)setAppliedIndex:(NSInteger)appliedIndex {
    self->_appliedIndex = appliedIndex;
    return;
}

// [0x112e84..0x112e90]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x112e90..0x112e9c]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x112e9c..0x112ea8]
- (id /* block */)onApply {
    return self->_onApply;
}

// [0x112ea8..0x112eb4]
- (void)setOnApply:(id /* block */)onApply {
    self->_onApply = onApply;
    return;
}

// [0x112eb4..0x112ec0]
- (NSInteger)chatPreviewPanelMode {
    return self->_chatPreviewPanelMode;
}

// [0x112ec0..0x112ecc]
- (void)setChatPreviewPanelMode:(NSInteger)chatPreviewPanelMode {
    self->_chatPreviewPanelMode = chatPreviewPanelMode;
    return;
}

// [0x112ecc..0x112ed8]
- (id)topBar {
    return self->_topBar;
}

// [0x112ed8..0x112f04]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x112f04..0x112f10]
- (id)backBtn {
    return self->_backBtn;
}

// [0x112f10..0x112f3c]
- (void)setBackBtn:(id)backBtn {
    self->_backBtn = backBtn;
    return;
}

// [0x112f3c..0x112f48]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x112f48..0x112f74]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x112f74..0x112f80]
- (id)applyBtn {
    return self->_applyBtn;
}

// [0x112f80..0x112fac]
- (void)setApplyBtn:(id)applyBtn {
    self->_applyBtn = applyBtn;
    return;
}

// [0x112fac..0x112fb8]
- (id)stageCard {
    return self->_stageCard;
}

// [0x112fb8..0x112fe4]
- (void)setStageCard:(id)stageCard {
    self->_stageCard = stageCard;
    return;
}

// [0x112fe4..0x112ff0]
- (id)stageBackdrop {
    return self->_stageBackdrop;
}

// [0x112ff0..0x11301c]
- (void)setStageBackdrop:(id)stageBackdrop {
    self->_stageBackdrop = stageBackdrop;
    return;
}

// [0x11301c..0x113028]
- (id)stageScroll {
    return self->_stageScroll;
}

// [0x113028..0x113054]
- (void)setStageScroll:(id)stageScroll {
    self->_stageScroll = stageScroll;
    return;
}

// [0x113054..0x113060]
- (id)stageTopMist {
    return self->_stageTopMist;
}

// [0x113060..0x11308c]
- (void)setStageTopMist:(id)stageTopMist {
    self->_stageTopMist = stageTopMist;
    return;
}

// [0x11308c..0x113098]
- (id)stageBottomMist {
    return self->_stageBottomMist;
}

// [0x113098..0x1130c4]
- (void)setStageBottomMist:(id)stageBottomMist {
    self->_stageBottomMist = stageBottomMist;
    return;
}

// [0x1130c4..0x1130d0]
- (id)activePreviewView {
    return self->_activePreviewView;
}

// [0x1130d0..0x1130fc]
- (void)setActivePreviewView:(id)activePreviewView {
    self->_activePreviewView = activePreviewView;
    return;
}

// [0x1130fc..0x113108]
- (CGSize)activeNaturalSize {
    return self->_activeNaturalSize;
}

// [0x113108..0x113114]
- (void)setActiveNaturalSize:(CGSize)activeNaturalSize {
    self->_activeNaturalSize = activeNaturalSize;
    return;
}

// [0x113114..0x113120]
- (id)stageTagLabel {
    return self->_stageTagLabel;
}

// [0x113120..0x11314c]
- (void)setStageTagLabel:(id)stageTagLabel {
    self->_stageTagLabel = stageTagLabel;
    return;
}

// [0x11314c..0x113158]
- (id)stageScrollHintLabel {
    return self->_stageScrollHintLabel;
}

// [0x113158..0x113184]
- (void)setStageScrollHintLabel:(id)stageScrollHintLabel {
    self->_stageScrollHintLabel = stageScrollHintLabel;
    return;
}

// [0x113184..0x113190]
- (id)tableView {
    return self->_tableView;
}

// [0x113190..0x1131bc]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1131bc..0x1131c8]
- (BOOL)prevNavBarHidden {
    return self->_prevNavBarHidden;
}

// [0x1131c8..0x1131d4]
- (void)setPrevNavBarHidden:(BOOL)prevNavBarHidden {
    self->_prevNavBarHidden = prevNavBarHidden;
    return;
}


@end
