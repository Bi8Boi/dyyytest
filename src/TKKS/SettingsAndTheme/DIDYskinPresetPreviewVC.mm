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
    r1 = [(id)*(arg0 + 0x20) webView];
    if (!r1) goto label_0x0ff5a4;
    r2 = [NSJSONSerialization dataWithJSONObject:arg1 options:0 error:0];
    if (!r2) goto label_0x0ff54c;
    r3 = [[NSString alloc] initWithData:r2 encoding:4];
    goto label_0x0ff554;

label_0x0ff54c: ;
    r4 = [(id)*(arg0 + 0x20) webView];
    r5 = [NSString stringWithFormat:@"if(window.onTukiPickedFriend){window.onTukiPickedFriend(%@);}"];
    r6 = [(id)r4 evaluateJavaScript:r5 completionHandler:0];

label_0x0ff5a4: ;
    return arg1;

label_0x0ff554: ;
    return (DYVal)DYVal();
}

// [0x0ff5b0..0x0ff628]
DYVal hook_or_fn_0x0ff5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x0ff618;
    r1 = [(id)*(arg0 + 0x20) dailyDelivery];
    if (r1 != arg0[0x28]) goto label_0x0ff614;
    r2 = [(id)*(arg0 + 0x20) pendingDailyTargets];
    if (!r2) goto label_0x0ff618;
    r3 = [(id)*(arg0 + 0x20) finishDailyDelivery:0];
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
    r1 = [(id)*(arg0 + 0x28) webView];
    if (r1 != arg0[0x20]) goto label_0x0ff78c;
    r2 = [(id)*(arg0 + 0x28) visibleOnScreen];
    if (!r2) goto label_0x0ff6b4;
    r3 = [(id)*(arg0 + 0x28) setHibernated:0];
    r4 = [arg0[0x20] isLoading];
    r5 = [(id)*(arg0 + 0x28) setWebReady:0];
    r6 = [TKKSCardRuntimePool shared];
    r7 = [(id)r6 registerActiveSlot:*(arg0 + 0x28)];
    r8 = [(id)*(arg0 + 0x28) pushLatestDataFromBus];
    goto label_0x0ff78c;

label_0x0ff6b4: ;
    if (!arg1) goto label_0x0ff6ec;
    r9 = [(id)*(arg0 + 0x28) snapshotView];
    r10 = [(id)r9 setImage:arg1];
    r11 = [(id)*(arg0 + 0x28) snapshotView];
    r12 = [(id)r11 setHidden:0];

label_0x0ff6ec: ;
    r13 = [r6[0x20] configuration];
    r14 = [(id)r13 userContentController];
    r15 = [(id)r14 removeScriptMessageHandlerForName:@"tukiAction"];
    r16 = [r6[0x20] configuration];
    r17 = [(id)r16 userContentController];
    r18 = [(id)r17 removeScriptMessageHandlerForName:@"tkksMusic"];
    r19 = [r6[0x20] setNavigationDelegate:0];
    r20 = [r6[0x20] removeFromSuperview];
    r21 = [(id)*(arg0 + 0x28) webView];
    if (r21 != r6[0x20]) goto label_0x0ff78c;
    r22 = [(id)*(arg0 + 0x28) setWebView:0];
    return arg1;

label_0x0ff78c: ;
    return (DYVal)DYVal();
}

// [0x0ff79c..0x0ff7c0]
DYVal hook_or_fn_0x0ff79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pushLatestDataFromBus];
    return *(arg0 + 0x20);
}

// [0x113238..0x113288]
DYVal hook_or_fn_0x113238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) tableView];
    r2 = [(id)r1 reloadData];
    r3 = [(id)*(arg0 + 0x20) selectedIndex];
    r4 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r3];
    return *(arg0 + 0x20);
}

// [0x113288..0x1132fc] // Refs: TKKSConfig
DYVal hook_or_fn_0x113288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setMessageSectionTitle:arg1 forId:arg0[0x20] style:arg0[0x30]];
    r3 = [(id)*(arg0 + 0x28) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x28) selectedIndex];
    r6 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x28);
}

// [0x1132fc..0x113370] // Refs: TKKSConfig
DYVal hook_or_fn_0x1132fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setMessageFilterTitle:arg1 forTab:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x20);
}

// [0x113370..0x113394]
DYVal hook_or_fn_0x113370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x28] setTransform:&local_0x0];
    return r2;
}

// [0x113394..0x113398]
DYVal hook_or_fn_0x113394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setAlpha:0.0];
}

// [0x113398..0x11339c]
DYVal hook_or_fn_0x113398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x11339c..0x113484] // Refs: NSString
DYVal hook_or_fn_0x11339c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = [arg0[0x20] railCustomLabelForGroupId:arg0[0x28]];
    r2 = [NSString stringWithFormat:@"「%@」按钮文字"];
    r3 = [(id)*(arg0 + 0x38) presentTextPromptWithTitle:r2 placeholder:@"输入 1~3 字（留空恢复首字）" initialValue:((r1 == 0) ? @"" : r1) onApply:&local_0x8];
    return ((r1 == 0) ? @"" : r1);
    r4 = __Unwind_Resume(((r1 == 0) ? @"" : r1), (arg0 + 0x38), r2, @"输入 1~3 字（留空恢复首字）");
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
    r1 = [arg0[0x20] setRailCustomLabel:@"" forGroupId:arg0[0x28]];
    r2 = hook_or_fn_0x4acdc0(arg0[0x30], arg1, @"", arg0[0x28]);
    r3 = [arg0[0x20] notifyChange];
    r4 = [(id)*(arg0 + 0x38) selectedIndex];
    r5 = [(id)*(arg0 + 0x38) rebuildPreviewForIndex:r4];
    return *(arg0 + 0x38);
}

// [0x113548..0x11357c]
DYVal hook_or_fn_0x113548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] notifyChange];
    r2 = [(id)*(arg0 + 0x28) selectedIndex];
    r3 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r2];
    return *(arg0 + 0x28);
}

// [0x11357c..0x1135b8]
DYVal hook_or_fn_0x11357c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] setRailCustomLabel:arg1 forGroupId:arg0[0x28]];
    r2 = [(id)*(arg0 + 0x30) selectedIndex];
    r3 = [(id)*(arg0 + 0x30) rebuildPreviewForIndex:r2];
    return *(arg0 + 0x30);
}

// [0x1135b8..0x1135dc]
DYVal hook_or_fn_0x1135b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x30) presentRailCustomizeActionsForGroupId:arg2 groupName:arg3];
    return *(arg0 + 0x30);
}

// [0x1135dc..0x11364c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1135dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setRailPositionMode:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x20);
}

// [0x11364c..0x1136bc] // Refs: TKKSConfig
DYVal hook_or_fn_0x11364c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setChannelCardGlassStyle:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x20);
}

// [0x1136bc..0x11372c] // Refs: TKKSConfig
DYVal hook_or_fn_0x1136bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setRailListGlassStyle:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x20);
}

// [0x11372c..0x113784] // Refs: TKKSConfig
DYVal hook_or_fn_0x11372c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setRailListHeight:((arg1 == arg0[0x28]) ? 0 : arg1)];
    r3 = [(id)*(arg0 + 0x20) selectedIndex];
    r4 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r3];
    return *(arg0 + 0x20);
}

// [0x113784..0x1137fc] // Refs: TKKSConfig
DYVal hook_or_fn_0x113784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setRailListHeight:((arg1 == arg0[0x28]) ? 0 : arg1)];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x20);
}

// [0x1137fc..0x1138a0] // Refs: TKKSConfig
DYVal hook_or_fn_0x1137fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [TKKSConfig shared];
    r2 = [arg0[0x20] isEqualToString:@"chPill"];
    if (!r2) goto label_0x113858;
    r3 = [(id)r1 setChannelPillFrostBlur:@"chPill"];
    goto label_0x113894;

label_0x113858: ;
    r4 = [arg0[0x20] isEqualToString:@"chCard"];
    if (!r4) goto label_0x113878;
    r5 = [(id)r1 setChannelCardFrostBlur:@"chCard"];
    goto label_0x113894;

label_0x113878: ;
    r6 = [arg0[0x20] isEqualToString:@"railList"];
    if (!r6) goto label_0x113894;
    r7 = [(id)r1 setRailListFrostBlur:@"railList"];

label_0x113894: ;
    return r1;
}

// [0x1138a0..0x1138d4]
DYVal hook_or_fn_0x1138a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    r1 = [(id)*(arg0 + 0x28) selectedIndex];
    r2 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r1];
    return *(arg0 + 0x28);
}

// [0x1138d4..0x11392c]
DYVal hook_or_fn_0x1138d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    r1 = [(id)*(arg0 + 0x28) tableView];
    r2 = [(id)r1 reloadData];
    r3 = [(id)*(arg0 + 0x28) selectedIndex];
    r4 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r3];
    return *(arg0 + 0x28);
}

// [0x11392c..0x1139a0] // Refs: TKKSConfig
DYVal hook_or_fn_0x11392c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setChannelCustomTitle:arg1];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x20);
}

// [0x1139a0..0x113a14] // Refs: TKKSConfig
DYVal hook_or_fn_0x1139a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setMessageNavTitle:arg1];
    r3 = [(id)*(arg0 + 0x20) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x20) selectedIndex];
    r6 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r5];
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
    return (arg0[0x20][0x10])(arg0[0x20], ((arg1 == 0) ? @"" : arg1), arg0[0x20][0x10], arg3);

label_0x113a44: ;
    return v0;
}

// [0x113a48..0x113a84]
DYVal hook_or_fn_0x113a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 setPlaceholder:arg0[0x20]];
    r2 = [(id)arg1 setText:((arg0[0x28] == 0) ? @"" : arg0[0x28])];
    r3 = [(id)arg1 setClearButtonMode:1];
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
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    if (!arg0[0x28]) goto label_0x113afc;
    return (arg0[0x28][0x10])(arg0[0x28], ((r3 == 0) ? @"" : r3), arg2, arg3);

label_0x113afc: ;
    return ((r3 == 0) ? @"" : r3);
}

// [0x113b08..0x113b58]
DYVal hook_or_fn_0x113b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) tableView];
    r2 = [(id)r1 reloadData];
    r3 = [(id)*(arg0 + 0x20) selectedIndex];
    r4 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r3];
    return *(arg0 + 0x20);
}

// [0x113b58..0x113ba8]
DYVal hook_or_fn_0x113b58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) tableView];
    r2 = [(id)r1 reloadData];
    r3 = [(id)*(arg0 + 0x20) selectedIndex];
    r4 = [(id)*(arg0 + 0x20) rebuildPreviewForIndex:r3];
    return *(arg0 + 0x20);
}

// [0x113ba8..0x113c14] // Refs: NSUserDefaults
DYVal hook_or_fn_0x113ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:arg0];
    if (!r2) goto label_0x113bfc;
    r3 = [(id)r1 boolForKey:arg1];
    goto label_0x113c00;

label_0x113bfc: ;
    return 0;

label_0x113c00: ;
    return (DYVal)DYVal();
}

// [0x113c14..0x113c60]
DYVal hook_or_fn_0x113c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x28) applyChatTuningId:arg0[0x20] boolValue:0 intValue:arg1 stringValue:0];
    r2 = [(id)*(arg0 + 0x28) selectedIndex];
    r3 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r2];
    return *(arg0 + 0x28);
}

// [0x113c60..0x113ccc]
DYVal hook_or_fn_0x113c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x28) applyChatTuningId:arg0[0x20] boolValue:0 intValue:arg1 stringValue:0];
    r2 = [(id)*(arg0 + 0x28) tableView];
    r3 = [(id)r2 reloadData];
    r4 = [(id)*(arg0 + 0x28) selectedIndex];
    r5 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r4];
    return *(arg0 + 0x28);
}

// [0x113ccc..0x113d38]
DYVal hook_or_fn_0x113ccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x28) applyChatTuningId:arg0[0x20] boolValue:0 intValue:arg0[0x30] stringValue:0];
    r2 = [(id)*(arg0 + 0x28) tableView];
    r3 = [(id)r2 reloadData];
    r4 = [(id)*(arg0 + 0x28) selectedIndex];
    r5 = [(id)*(arg0 + 0x28) rebuildPreviewForIndex:r4];
    return *(arg0 + 0x28);
}

// [0x113d38..0x113dc0]
DYVal hook_or_fn_0x113d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v21;
    r1 = [(id)*(arg0 + 0x30) objectAtIndexedSubscript:1];
    r2 = [(id)*(arg0 + 0x30) applyChatTuningId:v21 boolValue:0 intValue:0 stringValue:r1];
    r3 = [(id)*(arg0 + 0x30) tableView];
    r4 = [(id)r3 reloadData];
    r5 = [(id)*(arg0 + 0x30) selectedIndex];
    r6 = [(id)*(arg0 + 0x30) rebuildPreviewForIndex:r5];
    return *(arg0 + 0x30);
}

// [0x113dc0..0x113eb0] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x113dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [UIAlertController alertControllerWithTitle:arg0[0x20] message:@"输入 6 位十六进制颜色，例如 #0A84FF（留空恢复默认）" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x113fd8];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x8];
    r6 = [(id)r1 addAction:r5];
    r7 = [(id)*(arg0 + 0x30) presentViewController:r1 animated:1 completion:0];
    return r1;
    goto label_0x113ea8;
    r8 = __Unwind_Resume(r1, (arg0 + 0x30), r1, 1);

label_0x113ea8: ;
    return (DYVal)DYVal();
}

// [0x113eb0..0x113fd8] // Refs: NSCharacterSet
DYVal hook_or_fn_0x113eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [((r5 == 0) ? @"" : r5) length];
    if (!r6) goto label_0x113f74;
    r7 = [((r5 == 0) ? @"" : r5) hasPrefix:@"#"];
    if ((r7 & 1)) goto label_0x113f74;
    r8 = [@"#" stringByAppendingString:((r5 == 0) ? @"" : r5)];
    r9 = [(id)*(arg0 + 0x30) applyChatTuningId:arg0[0x28] boolValue:0 intValue:0 stringValue:r8];
    r10 = [(id)*(arg0 + 0x30) tableView];
    r11 = [(id)r10 reloadData];
    r12 = [(id)*(arg0 + 0x30) selectedIndex];
    r13 = [(id)*(arg0 + 0x30) rebuildPreviewForIndex:r12];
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
    r1 = [super initWithNibName:0 bundle:0];
    if (!r1) goto label_0x0ff8b4;
    r2 = title.copy;
    r1->_navTitleText = ((r2 == 0) ? @"样式预览" : r2);
    r1->_kind = kind;
    r3 = options.copy;
    r1->_options = ((r3 == 0) ? NSArray0__struct : r3);
    if (((selectedIndex >> 63) & 1)) goto label_0x0ff88c;
    r4 = [r1->_options count];
    goto label_0x0ff890;

label_0x0ff88c: ;

label_0x0ff890: ;
    r1->_appliedIndex = v8;
    r1->_selectedIndex = v8;
    r5 = onApply.copy;
    r1->_onApply = r5;
    return r1;

label_0x0ff8b4: ;
    return (id)DYVal();
}

// [0x0ff8cc..0x0ff920]
- (BOOL)isFullScrollableWorkshop {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [self kind];
    if (!r1) goto label_0x0ff904;
    r2 = [self kind];
    if (r2 == 5) goto label_0x0ff904;
    r3 = [self kind];
    if (r3 == 4) goto label_0x0ff904;
    r4 = [self kind];
    if (r4 != 2) goto label_0x0ff910;

label_0x0ff904: ;

label_0x0ff908: ;
    return v0;
    r5 = [self kind];
    goto label_0x0ff908;

label_0x0ff910: ;
    return (BOOL)DYVal();
}

// [0x0ff920..0x0ff988]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 isNavigationBarHidden];
    r4 = [self setPrevNavBarHidden:r3];
    r5 = [self navigationController];
    r6 = [(id)r5 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x0ff988..0x0ff9bc]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self stopActivePreviewAnimations];
    return;
}

// [0x0ff9bc..0x0ff9f4]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self stopActivePreviewAnimations];
    r2 = [super dealloc];
    return;
}

// [0x0ff9f4..0x0ffad8]
- (void)stopAnimationsInView:(id)stopAnimationsInView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!stopAnimationsInView) goto label_0x0ffac0;
    r1 = [TKKSWaveAvatarHeaderView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, stopAnimationsInView, r1, stopAnimationsInView);
    if (!(r2 & 1)) goto label_0x0ffa30;
    r3 = [stopAnimationsInView stopAnimating];
    goto label_0x0ffa74;

label_0x0ffa30: ;
    r4 = [TKKSCoupleCardView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, stopAnimationsInView, r4);
    if ((r5 & 1)) goto label_0x0ffa6c;
    r6 = [TKKSMusicPlayerCardView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, stopAnimationsInView, r6);
    if ((r7 & 1)) goto label_0x0ffa6c;
    r8 = [TKKSRailGroupCardView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, stopAnimationsInView, r8);
    if (!(r9 & 1)) goto label_0x0ffa74;
    r10 = [stopAnimationsInView setCardVisibleOnScreen:0];
    r11 = stopAnimationsInView.subviews;
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r12) goto label_0x0ffabc;

label_0x0ffa90: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x0ffaa0;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [self stopAnimationsInView:(*v8)[0]];
    if ((0 + 1) < r12) goto label_0x0ffa94;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r15) goto label_0x0ffa90;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0ffad4;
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
    r1 = [self activePreviewView];
    r2 = [self stopAnimationsInView:r1];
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [UIView new];
    self->_topBar = r5;
    r6 = [DAITheme canvasBg];
    r7 = [self->_topBar setBackgroundColor:r6];
    r8 = [self view];
    r9 = [(id)r8 addSubview:self->_topBar];
    r10 = [UIButton buttonWithType:1];
    self->_backBtn = r10;
    r11 = [UIImageSymbolConfiguration configurationWithPointSize:1 weight:v3];
    r12 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r11];
    r13 = [self->_backBtn setImage:r12 forState:0];
    r14 = [DAITheme primaryText];
    r15 = [self->_backBtn setTintColor:r14];
    r16 = [DAITheme cardBg];
    r17 = [self->_backBtn setBackgroundColor:r16];
    r18 = [self->_backBtn layer];
    r19 = [(id)r18 setCornerRadius:18];
    r20 = [self->_backBtn layer];
    r21 = [(id)r20 setBorderWidth:0.5];
    r22 = [DAITheme cardBorder];
    r23 = [(id)r22 CGColor];
    r24 = [self->_backBtn layer];
    r25 = [(id)r24 setBorderColor:r23];
    r26 = [self->_backBtn addTarget:self action:@selector(handleBack) forControlEvents:64];
    r27 = [self->_topBar addSubview:self->_backBtn];
    r28 = [UILabel new];
    self->_titleLabel = r28;
    r29 = [self navTitleText];
    r30 = [self->_titleLabel setText:r29];
    r31 = [self->_titleLabel setTextAlignment:1];
    r32 = [UIFont systemFontOfSize:1 weight:@selector(handleBack)];
    r33 = [self->_titleLabel setFont:r32];
    r34 = [DAITheme primaryText];
    r35 = [self->_titleLabel setTextColor:r34];
    r36 = [self->_topBar addSubview:self->_titleLabel];
    r37 = [UIButton buttonWithType:0];
    self->_applyBtn = r37;
    r38 = [self->_applyBtn setTitle:@"应用" forState:0];
    r39 = [DAITheme monoAccentFg];
    r40 = [self->_applyBtn setTitleColor:r39 forState:0];
    r41 = [DAITheme monoAccentBg];
    r42 = [self->_applyBtn setBackgroundColor:r41];
    r43 = [UIFont systemFontOfSize:r41 weight:0];
    r44 = [self->_applyBtn titleLabel];
    r45 = [(id)r44 setFont:r43];
    r46 = [self->_applyBtn layer];
    r47 = [(id)r46 setCornerRadius:16];
    r48 = [self->_applyBtn layer];
    r49 = [(id)r48 setCornerCurve:(*kCACornerCurveContinuous)];
    r50 = [self->_applyBtn addTarget:self action:@selector(handleApply) forControlEvents:64];
    r51 = [self->_topBar addSubview:self->_applyBtn];
    r52 = [UIView new];
    self->_stageCard = r52;
    r53 = [DAITheme cardBg];
    r54 = [self->_stageCard setBackgroundColor:r53];
    r55 = [self->_stageCard layer];
    r56 = [(id)r55 setCornerRadius:22];
    r57 = [self->_stageCard layer];
    r58 = [(id)r57 setCornerCurve:(*kCACornerCurveContinuous)];
    r59 = [self->_stageCard layer];
    r60 = [(id)r59 setBorderWidth:0.5];
    r61 = [DAITheme cardBorder];
    r62 = [(id)r61 CGColor];
    r63 = [self->_stageCard layer];
    r64 = [(id)r63 setBorderColor:r62];
    r65 = [self->_stageCard setClipsToBounds:1];
    r66 = [self view];
    r67 = [(id)r66 addSubview:self->_stageCard];
    r68 = [[TKKSBackgroundView alloc] initWithFrame:CGRectMake(0.5, (*UIFontWeightBold), d2, d3)];
    self->_stageBackdrop = r68;
    r69 = [self kind];
    if (r69 == 2) goto label_0x0fff14;
    r70 = [self kind];
    if (r70 != 3) goto label_0x1001f0;

label_0x0fff14: ;

label_0x0fff1c: ;
    r71 = [(id)v0 setWallpaperScope:v2];
    r72 = [self->_stageBackdrop setUserInteractionEnabled:0];
    r73 = [self->_stageCard addSubview:self->_stageBackdrop];
    r74 = [[UIScrollView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_stageScroll = r74;
    r75 = [UIColor clearColor];
    r76 = [self->_stageScroll setBackgroundColor:r75];
    r77 = [self->_stageScroll setShowsVerticalScrollIndicator:1];
    r78 = [self->_stageScroll setShowsHorizontalScrollIndicator:0];
    r79 = [self isFullScrollableWorkshop];
    r80 = [self->_stageScroll setAlwaysBounceVertical:r79];
    r81 = [self isFullScrollableWorkshop];
    r82 = [self->_stageScroll setScrollEnabled:r81];
    r83 = [self->_stageCard addSubview:self->_stageScroll];
    r84 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    self->_stageTopMist = r84;
    r85 = [self->_stageTopMist setHidden:1];
    r86 = [self->_stageCard addSubview:self->_stageTopMist];
    r87 = [[TKKSFeatherMistView alloc] initWithBottom:1];
    self->_stageBottomMist = r87;
    r88 = [self->_stageBottomMist setHidden:1];
    r89 = [self->_stageCard addSubview:self->_stageBottomMist];
    r90 = [UILabel new];
    self->_stageTagLabel = r90;
    r91 = [UIFont systemFontOfSize:self->_stageBottomMist weight:v3];
    r92 = [self->_stageTagLabel setFont:r91];
    r93 = [UIColor whiteColor];
    r94 = [self->_stageTagLabel setTextColor:r93];
    r95 = [UIColor colorWithWhite:r93 alpha:v3];
    r96 = [self->_stageTagLabel setBackgroundColor:r95];
    r97 = [self->_stageTagLabel setTextAlignment:1];
    r98 = [self->_stageTagLabel layer];
    r99 = [(id)r98 setCornerRadius:10];
    r100 = [self->_stageTagLabel setClipsToBounds:1];
    r101 = [self->_stageTagLabel setUserInteractionEnabled:0];
    r102 = [self->_stageCard addSubview:self->_stageTagLabel];
    r103 = [UILabel new];
    self->_stageScrollHintLabel = r103;
    r104 = [self kind];
    if (r104 != 4) goto label_0x1000b0;
    goto label_0x1000cc;
    r105 = [self kind];

label_0x1000cc: ;
    r106 = [self->_stageScrollHintLabel setText:v2];
    r107 = [UIFont systemFontOfSize:v2 weight:v3];
    r108 = [self->_stageScrollHintLabel setFont:r107];
    r109 = [UIColor colorWithWhite:r107 alpha:v3];
    r110 = [self->_stageScrollHintLabel setTextColor:r109];
    r111 = [UIColor colorWithWhite:r109 alpha:v3];
    r112 = [self->_stageScrollHintLabel setBackgroundColor:r111];
    r113 = [self->_stageScrollHintLabel setTextAlignment:1];
    r114 = [self->_stageScrollHintLabel layer];
    r115 = [(id)r114 setCornerRadius:9];
    r116 = [self->_stageScrollHintLabel setClipsToBounds:1];
    r117 = [self isFullScrollableWorkshop];
    r118 = [self->_stageScrollHintLabel setHidden:1];
    r119 = [self->_stageScrollHintLabel setUserInteractionEnabled:0];
    r120 = [self->_stageCard addSubview:self->_stageScrollHintLabel];
    r121 = [[UITableView alloc] initWithFrame:2 style:v3];
    self->_tableView = r121;
    r122 = [self->_tableView setDataSource:self];
    r123 = [self->_tableView setDelegate:self];
    r124 = [self->_tableView setShowsVerticalScrollIndicator:0];
    r125 = [DAITheme applyAmberStyleToTableView:self->_tableView];
    r126 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, 8)];
    r127 = [self->_tableView setTableHeaderView:r126];
    r128 = [self view];
    r129 = [(id)r128 addSubview:self->_tableView];
    r130 = [self selectedIndex];
    r131 = [self rebuildPreviewForIndex:r130];
    return;
    r132 = [self kind];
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
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = [self view];
    r9 = [(id)r8 safeAreaInsets];
    r10 = [self->_topBar setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r11 = [self->_backBtn setFrame:CGRectMake(16, (d11 + 8), 36, d3)];
    r12 = [self->_applyBtn setFrame:CGRectMake(((d8 + -16) + -62), 10, 62, d3)];
    r13 = [self->_titleLabel setFrame:CGRectMake(64, 10, (d8 + -148), d3)];
    r14 = [self isFullScrollableWorkshop];
    if ((r14 & 1)) goto label_0x100350;
    r15 = [self kind];
    if (r15 == 3) goto label_0x100350;

label_0x100350: ;
    r16 = [self->_stageCard setFrame:CGRectMake(16, (d10 + 6), (d8 + -32), d3)];
    r17 = [self->_stageCard bounds];
    r18 = [self->_stageBackdrop setFrame:CGRectMake(16, (d10 + 6), (d8 + -32), d3)];
    r19 = [self->_stageCard bounds];
    r20 = [self->_stageScroll setFrame:CGRectMake(16, (d10 + 6), (d8 + -32), d3)];
    r21 = [self->_stageCard bounds];
    r22 = [self->_stageTagLabel sizeThatFits:v2];
    r23 = [self->_stageCard bounds];
    r24 = [self->_stageTagLabel setFrame:CGRectMake(10, 10, 18, 20)];
    r25 = [self->_stageScrollHintLabel sizeThatFits:v2];
    r26 = [self->_stageCard bounds];
    r27 = [self->_stageScrollHintLabel setFrame:CGRectMake(((18 - (140 + 14)) + -10), 11, 18, 18)];
    r28 = [self->_stageCard frame];
    r29 = DY_SDK_CALL(CGRectGetMaxY, r28);
    r30 = [self->_tableView setFrame:CGRectMake(0.0, (((18 - (140 + 14)) + -10) + 6), 18, 18)];
    r31 = [self layoutActivePreviewInStage];
    r32 = [self syncStageMistOverlays];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsDYskinMistPreviewEnabled"];
    if (!(r2 & 1)) goto label_0x100560;
    r3 = [TKKSConfig shared];
    r4 = [self stageCard];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, @"DYInsDYskinMistPreviewEnabled");
    r7 = [self stageCard];
    r8 = [(id)r7 bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, v30, @"DYInsDYskinMistPreviewEnabled");
    if (d8 > 40) goto label_0x1007fc;
    r10 = [self stageBackdrop];
    r11 = [(id)r10 isLightBackdrop];
    r12 = [self kind];
    if (r12 != 4) goto label_0x100590;
    r13 = [(id)r3 chatTopMistEnabled];
    r14 = [(id)r3 chatTopMistIntensity];
    r15 = [(id)r3 chatTopMistRange];
    r16 = [(id)r3 chatBottomMistEnabled];
    r17 = [(id)r3 chatBottomMistIntensity];
    r18 = [(id)r3 chatBottomMistRange];
    goto label_0x1005d8;

label_0x100560: ;
    r19 = [self stageTopMist];
    r20 = [(id)r19 setHidden:1];
    r21 = [self stageBottomMist];
    r22 = [(id)r21 setHidden:1];
    goto label_0x1007fc;
    r23 = [self kind];
    if (!r23) goto label_0x1005a4;
    r24 = [self kind];
    if (r24 != 5) goto label_0x100808;

label_0x1005a4: ;
    r25 = [(id)r21 msgTopMistEnabled];
    r26 = [(id)r21 msgTopMistIntensity];
    r27 = [(id)r21 msgTopMistRange];
    r28 = [(id)r21 msgBottomMistEnabled];
    r29 = [(id)r21 msgBottomMistIntensity];
    r30 = [(id)r21 msgBottomMistRange];

label_0x1005d8: ;

label_0x1005dc: ;
    r31 = [self stageTopMist];
    r32 = [(id)r31 setHidden:r25];
    if ((r25 & 1)) goto label_0x1006c8;
    r33 = [self stageTopMist];
    r34 = [(id)r33 setFrame:CGRectMake(0.0, 0.0, 28, d3)];
    r35 = [self stageTopMist];
    r36 = [(id)r35 setLightBackdrop:r11];
    r37 = [self stageTopMist];
    r38 = [(id)r37 setHasWallpaper:1];
    r39 = [self stageTopMist];
    r40 = [(id)r39 setIntensity:1];
    r41 = [self stageTopMist];
    r42 = [(id)r41 refreshAppearance];

label_0x1006c8: ;
    r43 = [self stageBottomMist];
    r44 = [(id)r43 setHidden:r28];
    if ((r28 & 1)) goto label_0x10079c;
    r45 = [self stageBottomMist];
    r46 = [(id)r45 setFrame:CGRectMake(0.0, 0.0, 28, d3)];
    r47 = [self stageBottomMist];
    r48 = [(id)r47 setLightBackdrop:r11];
    r49 = [self stageBottomMist];
    r50 = [(id)r49 setHasWallpaper:1];
    r51 = [self stageBottomMist];
    r52 = [(id)r51 setIntensity:1];
    r53 = [self stageBottomMist];
    r54 = [(id)r53 refreshAppearance];

label_0x10079c: ;
    r55 = [self stageCard];
    r56 = [self stageTagLabel];
    r57 = [(id)r55 bringSubviewToFront:r56];
    r58 = [self stageCard];
    r59 = [self stageScrollHintLabel];
    r60 = [(id)r58 bringSubviewToFront:r59];

label_0x1007fc: ;
    return;
    r61 = [(id)r59 kind];
    if (r61 != 2) goto label_0x10084c;
    r62 = [(id)r21 profileTopMistEnabled];
    r63 = [(id)r21 profileTopMistIntensity];
    r64 = [(id)r21 profileTopMistRange];
    r65 = [(id)r21 profileBottomMistEnabled];
    r66 = [(id)r21 profileBottomMistIntensity];
    r67 = [(id)r21 profileBottomMistRange];
    goto label_0x1005d8;
    r68 = [(id)r59 kind];
    if (r68 != 3) goto label_0x10088c;
    r69 = [(id)r21 userDetailTopMistEnabled];
    r70 = [(id)r21 userDetailTopMistIntensity];
    r71 = [(id)r21 userDetailTopMistRange];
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
    r1 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, width, 112)];
    r2 = [[TKKSGlassCardView alloc] initWithCornerRadius:text tintAlpha:subtext];
    r3 = [(id)r2 setFrame:CGRectMake(20, 14, (d8 + -40), 84)];
    r4 = [(id)r1 addSubview:r2];
    r5 = [(id)r2 bounds];
    r6 = [[UILabel alloc] initWithFrame:CGRectMake(16, 18, ((d8 + -40) + -32), 22)];
    r7 = [(id)r6 setText:text];
    r8 = [(id)r6 setTextAlignment:1];
    r9 = [UIFont systemFontOfSize:1 weight:subtext];
    r10 = [(id)r6 setFont:r9];
    r11 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r12 = [(id)r6 setTextColor:r11];
    r13 = [(id)r2 contentView];
    r14 = [(id)r13 addSubview:r6];
    r15 = [(id)r2 bounds];
    r16 = [[UILabel alloc] initWithFrame:CGRectMake(16, 44, (((d8 + -40) + -32) + -32), 20)];
    r17 = [(id)r16 setText:subtext];
    r18 = [(id)r16 setTextAlignment:1];
    r19 = [UIFont systemFontOfSize:1 weight:subtext];
    r20 = [(id)r16 setFont:r19];
    r21 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r22 = [(id)r21 colorWithAlphaComponent:__global_block_0x13e4fc];
    r23 = [(id)r16 setTextColor:r22];
    r24 = [(id)r2 contentView];
    r25 = [(id)r24 addSubview:r16];
    return r1;
}

// [0x100a78..0x100ae8]
- (id)buildFullMessagePagePreviewForMode:(NSInteger)buildFullMessagePagePreviewForMode refW:(double)refW isLight:(BOOL)isLight outHeight:(double *)outHeight {
    DYVal r1, r2, r3;
    DYVal v6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageListStyle];
    r3 = [self buildFullMessagePagePreviewForMode:buildFullMessagePagePreviewForMode listStyle:r2 refW:refW isLight:isLight outHeight:v6];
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
    r1 = [TKKSConfig shared];
    r2 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, refW, 760)];
    r3 = [UIColor clearColor];
    r4 = [(id)r2 setBackgroundColor:r3];
    if (!(refW & 1)) goto label_0x100bdc;
    r5 = [UIColor colorWithRed:r3 green:listStyle blue:refW alpha:isLight];
    r6 = [UIColor colorWithRed:r3 green:listStyle blue:refW alpha:isLight];
    goto label_0x100c14;

label_0x100bdc: ;
    r7 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r8 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x100c14: ;
    r9 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r10 = [UIImage systemImageNamed:@"line.3.horizontal" withConfiguration:r9];
    r11 = [(id)r1 messageDressIconImage];
    if (!r11) goto label_0x100c7c;
    goto label_0x100c9c;

label_0x100c7c: ;
    r12 = [UIImage systemImageNamed:@"tshirt" withConfiguration:r9];

label_0x100c9c: ;
    r13 = [(id)r1 messageInteractIconImage];
    if (!r13) goto label_0x100cc4;
    goto label_0x100ce8;

label_0x100cc4: ;
    r14 = [UIImage systemImageNamed:@"bell" withConfiguration:r9];

label_0x100ce8: ;
    r15 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r9];
    r16 = [UIImage systemImageNamed:@"plus" withConfiguration:r9];
    r17 = NSUserDefaults.standardUserDefaults;
    r18 = [(id)r1 hiddenMessageElements];
    if ((r18 & 1)) goto label_0x100d78;
    r19 = [(id)r17 integerForKey:@"DYInsMessageSideBarMode"];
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
    r20 = [(id)r17 integerForKey:@"DYInsMessageSlotMode"];
    if (((r18 >> 3) & 1)) goto label_0x100d60;

label_0x100d94: ;
    r21 = [(id)r17 integerForKey:@"DYInsMessageInteractionMode"];
    if (((r18 >> 1) & 1)) goto label_0x100d68;

label_0x100da8: ;
    r22 = [(id)r17 integerForKey:@"DYInsMessageSearchMode"];
    if (((r18 >> 2) & 1)) goto label_0x100d70;

label_0x100dbc: ;
    r23 = [(id)r17 integerForKey:@"DYInsMessagePlusMode"];

label_0x100dd0: ;
    if ((1 & 1)) goto label_0x100e08;
    r24 = hook_or_fn_0x114504(r10, r7, 0);
    r25 = [(id)r2 addSubview:r24];

label_0x100e08: ;
    if (((r20 != 0) & 1)) goto label_0x100e40;
    r26 = hook_or_fn_0x114504(r7, (v8 != 0));
    r27 = [(id)r2 addSubview:r26];

label_0x100e40: ;
    if (!((r23 != 0) & 1)) goto label_0x100ec4;
    if (!((r22 != 0) & 1)) goto label_0x100f00;

label_0x100e54: ;
    if (((r21 != 0) & 1)) goto label_0x100e90;

label_0x100e58: ;
    r28 = hook_or_fn_0x114504(r7, (v8 != 0));
    r29 = [(id)r2 addSubview:r28];

label_0x100e90: ;
    r30 = [(id)r1 messageNavTitle];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x100f40;
    r32 = [(id)r1 messageNavTitle];
    goto label_0x100f4c;
    r33 = hook_or_fn_0x114504(r16, r7, 0);
    r34 = [(id)r2 addSubview:r33];
    if (((r22 != 0) & 1)) goto label_0x100e54;
    r35 = hook_or_fn_0x114504(r15, r7, 0);
    r36 = [(id)r2 addSubview:r35];
    if (!((r21 != 0) & 1)) goto label_0x100e58;
    goto label_0x100e90;

label_0x100f40: ;
    r37 = [UIFont systemFontOfSize:v2 weight:v3];
    r38 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:(v29 - 0xb0) count:1];
    r39 = [@"消息" sizeWithAttributes:r38];
    r40 = [[TKKSGlassCardView alloc] initWithCornerRadius:r38 tintAlpha:(v29 - 0xb0)];
    r41 = [(id)r40 setCapsuleShape:1];
    r42 = [(id)r40 setFrame:CGRectMake(18, 10, ((d10 - d9) + -4), 36)];
    r43 = [[UILabel alloc] initWithFrame:CGRectMake(12, 0.0, (d9 + -24), 36)];
    r44 = [(id)r43 setText:@"消息"];
    r45 = [(id)r43 setTextAlignment:1];
    r46 = [(id)r43 setFont:r37];
    r47 = [(id)r43 setTextColor:r7];
    r48 = [(id)r40 contentView];
    r49 = [(id)r48 addSubview:r43];
    r50 = [(id)r2 addSubview:r40];
    r51 = [@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]] count];
    r52 = [NSMutableArray arrayWithCapacity:r51];
    r53 = [@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]] count];
    if (0 >= r53) goto label_0x101230;
    r54 = [[TKKSChatItem alloc] init];
    r55 = [NSString stringWithFormat:@"preview_chat_%lu"];
    r56 = [(id)r54 setIdentifier:r55];
    r57 = [@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]] objectAtIndexedSubscript:0];
    r58 = [(id)r57 objectAtIndexedSubscript:0];
    r59 = [(id)r54 setTitle:r58];
    r60 = [@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]] objectAtIndexedSubscript:0];
    r61 = [(id)r60 objectAtIndexedSubscript:1];
    r62 = [(id)r54 setSubtitle:r61];
    r63 = [@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]] objectAtIndexedSubscript:0];
    r64 = [(id)r63 objectAtIndexedSubscript:2];
    r65 = [(id)r54 setTimeText:r64];
    r66 = [@[@[@"林夏", @"今晚去海边看日落吗", @"刚刚", @"2"], @[@"奶蛙", @"这套液态玻璃皮肤太通透了", @"3分钟前", @"1"], @[@"摄影小分队", @"[图片] 刚拍的晚霞原图", @"12分钟前", @"5"], @[@"星河旅人", @"周末约拍记得带上镜头", @"1小时前", @"0"]] objectAtIndexedSubscript:0];
    r67 = [(id)r66 objectAtIndexedSubscript:3];
    r68 = [(id)r67 integerValue];
    r69 = [(id)r54 setUnreadCount:r68];
    r70 = [(id)r54 setIsPinned:(0 == 0)];
    r71 = [(id)r54 setCategory:(0 == 2)];
    r72 = [(id)r52 addObject:r54];
    goto label_0x1010f8;

label_0x101230: ;
    r73 = [@[@"林夏", @"奶蛙", @"阿川", @"知予", @"晚风", @"星河"] count];
    r74 = [NSMutableArray arrayWithCapacity:r73];
    r75 = [@[@"林夏", @"奶蛙", @"阿川", @"知予", @"晚风", @"星河"] count];
    if (0 >= r75) goto label_0x101304;
    r76 = [[TKKSSkylightAvatarItem alloc] init];
    r77 = [NSString stringWithFormat:@"preview_av_%lu"];
    r78 = [(id)r76 setIdentifier:r77];
    r79 = [@[@"林夏", @"奶蛙", @"阿川", @"知予", @"晚风", @"星河"] objectAtIndexedSubscript:0];
    r80 = [(id)r76 setDisplayName:r79];
    r81 = [(id)r76 setIsOnline:(0 == r75)];
    r82 = [(id)r76 setOnlineKnown:1];
    r83 = [(id)r76 setHasStory:(0 < 3)];
    r84 = [(id)r74 addObject:r76];
    goto label_0x101270;

label_0x101304: ;
    if (buildFullMessagePagePreviewForMode hi 8) goto label_0x1016e4;
    return ((0x101338 + (0x5c21b3[buildFullMessagePagePreviewForMode] << 2)))();
    r85 = [[TKKSPiecesHeaderView alloc] initWithFrame:CGRectMake(0.0, 58, d2, 202)];
    r86 = [(id)r85 reloadFromConfig];
    r87 = [(id)r2 addSubview:r85];
    goto label_0x1016a8;
    r88 = [[TKKSPostcardDeskHeaderView alloc] initWithFrame:CGRectMake(0.0, 58, d2, 188)];
    r89 = [(id)r88 reloadFromConfig];
    r90 = [(id)r88 updateWithChats:r52];
    r91 = [(id)r2 addSubview:r88];
    goto label_0x1016a8;
    r92 = [[TKKSWaveAvatarHeaderView alloc] initWithFrame:CGRectMake(0.0, 58, d2, 128)];
    r93 = [(id)r92 updateWithAvatars:r74];
    r94 = [(id)r92 startAnimating];
    r95 = [(id)r2 addSubview:r92];
    goto label_0x1016dc;
    r96 = [[TKKSCalendarDiaryHeaderView alloc] initWithFrame:CGRectMake(0.0, 58, d2, 160)];
    r97 = [(id)r96 reloadFromConfig];
    r98 = [(id)r96 updateWithChats:r52 dailyAvatars:r74];
    r99 = [(id)r2 addSubview:r96];
    goto label_0x1016dc;
    r100 = [[TKKSMusicPlayerCardView alloc] initWithFrame:CGRectMake(14, 58, d2, 140)];
    r101 = [(id)r100 applyThemeFromConfig];
    r102 = [(id)r100 preferredHeight];
    r103 = [(id)r100 setFrame:CGRectMake(14, 110, d2, 140)];
    r104 = [(id)r2 addSubview:r100];
    goto label_0x1016a8;
    r105 = [(id)r1 showDailySkylightCard];
    if (!r105) goto label_0x102d5c;
    r106 = [[TKKSGlassCardView alloc] initWithCornerRadius:r100 tintAlpha:r74];
    r107 = [(id)r106 setFrame:CGRectMake(14, 58, (58 + -28), 90)];
    r108 = [[UILabel alloc] initWithFrame:CGRectMake(14, 10, 160, 16)];
    r109 = [(id)r108 setText:@"• 好友日常"];
    r110 = [UIFont systemFontOfSize:@"• 好友日常" weight:r74];
    r111 = [(id)r108 setFont:r110];
    r112 = [(id)r108 setTextColor:r7];
    r113 = [(id)r106 contentView];
    r114 = [(id)r113 addSubview:r108];
    r115 = [(id)r74 count];
    if (0 >= ((r115 < 5) ? r115 : 5)) goto label_0x102d68;
    r116 = [(id)r74 objectAtIndexedSubscript:0];
    r117 = [(id)r116 displayName];
    r118 = [TKKSImageLoader monogramAvatarForTitle:r117 size:r74];
    r119 = [[UIImageView alloc] initWithImage:r118];
    r120 = [(id)r119 setFrame:CGRectMake(40, 34, 38, 16)];
    r121 = [(id)r119 layer];
    r122 = [(id)r121 setCornerRadius:19];
    r123 = [(id)r119 setClipsToBounds:1];
    r124 = [(id)r119 layer];
    r125 = [(id)r124 setBorderWidth:1.5];
    r126 = [UIColor colorWithRed:1 green:r74 blue:v4 alpha:v5];
    r127 = [(id)r126 CGColor];
    r128 = [(id)r119 layer];
    r129 = [(id)r128 setBorderColor:r127];
    r130 = [(id)r106 contentView];
    r131 = [(id)r130 addSubview:r119];
    goto label_0x101544;
    r132 = [[TKKSBentoPolaroidHeaderView alloc] initWithFrame:CGRectMake(0.0, 58, 1, 194)];
    r133 = [(id)r132 reloadFromConfig];
    r134 = [(id)r132 updateWithChats:r52 dailyAvatars:r74];
    r135 = [(id)r2 addSubview:r132];

label_0x1016a8: ;
    goto label_0x1016e0;
    r136 = [[TKKSCoverFlowHeaderView alloc] initWithFrame:CGRectMake(0.0, 58, d2, 224)];
    r137 = [(id)r136 reloadFromConfig];
    r138 = [(id)r136 updateWithChats:r52];
    r139 = [(id)r2 addSubview:r136];

label_0x1016dc: ;

label_0x1016e4: ;
    r140 = [(id)r1 showBubbleWall];
    if (!r140) goto label_0x101904;
    r141 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r142 = [(id)r141 setFrame:CGRectMake(14, 0.15, (0.15 + -28), d3)];
    r143 = [@[@"今日好心情", @"看日落", @"晚安", @"一起听歌"] count];
    if (0 >= r143) goto label_0x101860;
    r144 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r145 = [(id)r144 setCapsuleShape:1];
    r146 = [(id)r144 setFrame:CGRectMake(16, 72, 12, 30)];
    r147 = [(id)r144 bounds];
    r148 = [[UILabel alloc] initWithFrame:CGRectMake(16, 72, 12, 30)];
    r149 = [@[@"今日好心情", @"看日落", @"晚安", @"一起听歌"] objectAtIndexedSubscript:0];
    r150 = [(id)r148 setText:r149];
    r151 = [(id)r148 setTextAlignment:1];
    r152 = [UIFont systemFontOfSize:1 weight:v3];
    r153 = [(id)r148 setFont:r152];
    r154 = [(id)r148 setTextColor:r7];
    r155 = [(id)r144 contentView];
    r156 = [(id)r155 addSubview:r148];
    r157 = [(id)r141 contentView];
    r158 = [(id)r157 addSubview:r144];
    if (((((12 + (d11 + 8)) + 60) <= (0.15 + -36)) & 1)) goto label_0x101764;
    r159 = [[UILabel alloc] initWithFrame:CGRectMake((72 + -124), 4, 86, 14)];
    r160 = [(id)r1 bubbleWallGravityEnabled];
    r161 = [(id)r159 setText:((r160 != 0) ? @"重力感应 开" : @"气泡墙 开")];
    r162 = [(id)r159 setTextAlignment:2];
    r163 = [UIFont systemFontOfSize:2 weight:v3];
    r164 = [(id)r159 setFont:r163];
    r165 = [(id)r159 setTextColor:v0];
    r166 = [(id)r141 contentView];
    r167 = [(id)r166 addSubview:r159];
    r168 = [(id)r2 addSubview:r141];

label_0x101904: ;
    if ((v8 - 1) hi 2) goto label_0x101bd4;
    r169 = [NSMutableArray arrayWithArray:r52];
    r170 = [@[@[@"s_pin1", @"置顶 · 小豆豆豆啊", @"今晚一起去海边看日落呀", @"18:42", 0x800970], @[@"s_grp1", @"DYins 交流群", @"新版分组侧轨太丝滑了", @"18:20", @(9007199261256542)], @[@"s_grp2", @"周末胶片摄影局", @"周六下午 3 点老街集合", @"17:55", 0x8009a0], @[@"s_sys1", @"系统通知", @"你的作品收到 38 个新赞", @"16:10", @(9007199261256542)]] countByEnumeratingWithState:&local_0x330 objects:&local_0x470 count:16];
    if (!r170) goto label_0x101ab8;

label_0x101958: ;

label_0x10195c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x10196c;
    r171 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"s_pin1", @"置顶 · 小豆豆豆啊", @"今晚一起去海边看日落呀", @"18:42", 0x800970], @[@"s_grp1", @"DYins 交流群", @"新版分组侧轨太丝滑了", @"18:20", @(9007199261256542)], @[@"s_grp2", @"周末胶片摄影局", @"周六下午 3 点老街集合", @"17:55", 0x8009a0], @[@"s_sys1", @"系统通知", @"你的作品收到 38 个新赞", @"16:10", @(9007199261256542)]]);

label_0x10196c: ;
    r172 = [[TKKSChatItem alloc] init];
    r173 = [v8[0] objectAtIndexedSubscript:0];
    r174 = [(id)r172 setIdentifier:r173];
    r175 = [v8[0] objectAtIndexedSubscript:1];
    r176 = [(id)r172 setTitle:r175];
    r177 = [v8[0] objectAtIndexedSubscript:2];
    r178 = [(id)r172 setSubtitle:r177];
    r179 = [v8[0] objectAtIndexedSubscript:3];
    r180 = [(id)r172 setTimeText:r179];
    r181 = [v8[0] objectAtIndexedSubscript:4];
    r182 = [(id)r181 integerValue];
    r183 = [(id)r172 setUnreadCount:r182];
    r184 = [v8[0] objectAtIndexedSubscript:5];
    r185 = [(id)r184 boolValue];
    r186 = [(id)r172 setIsPinned:r185];
    r187 = [v8[0] objectAtIndexedSubscript:7];
    r188 = [(id)r187 boolValue];
    if (!(r188 & 1)) goto label_0x101a60;
    goto label_0x101a7c;

label_0x101a60: ;
    r189 = [v8[0] objectAtIndexedSubscript:6];
    r190 = [(id)r189 boolValue];

label_0x101a7c: ;
    r191 = [(id)r172 setCategory:v2];
    if ((r188 & 1)) goto label_0x101a8c;
    r192 = [(id)r169 addObject:r172];
    if ((0 + 1) < r170) goto label_0x10195c;
    r193 = [@[@[@"s_pin1", @"置顶 · 小豆豆豆啊", @"今晚一起去海边看日落呀", @"18:42", 0x800970], @[@"s_grp1", @"DYins 交流群", @"新版分组侧轨太丝滑了", @"18:20", @(9007199261256542)], @[@"s_grp2", @"周末胶片摄影局", @"周六下午 3 点老街集合", @"17:55", 0x8009a0], @[@"s_sys1", @"系统通知", @"你的作品收到 38 个新赞", @"16:10", @(9007199261256542)]] countByEnumeratingWithState:&local_0x330 objects:&local_0x470 count:16];
    if (r193) goto label_0x101958;

label_0x101ab8: ;
    *&local_0x328 = /* weak */ v1;
    *&local_0x320 = /* weak */ r2;
    if (v8 == 2) goto label_0x102b18;
    if (v8 != 1) goto label_0x102bfc;
    r194 = [[TKKSLetterGroupCardView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 380)];
    r195 = [(id)r194 setGlassMode:1];
    r196 = [(id)r194 updateWithChats:r169];
    r197 = [(id)r194 preferredHeight];
    r198 = [(id)r194 setFrame:CGRectMake(0.0, 220, d2, 380)];
    *&local_0x318 = /* weak */ r194;
    r199 = [(id)r194 setOnLongPressChatItem:&local_0x2f0];
    r200 = [(id)r194 setOnPreferredHeightChanged:&local_0x2a8];
    r201 = [(id)r2 addSubview:r194];
    goto label_0x102bec;

label_0x101bd4: ;
    r202 = [(id)r1 messageGroupingEnabled];
    if (!r202) goto label_0x101d88;
    r203 = [(id)r1 messageFilterOrder];

label_0x101c48: ;
    if (0 == 4) goto label_0x102234;
    r204 = [(id)r203 count];
    if (0 >= r204) goto label_0x101c80;
    r205 = [(id)r203 objectAtIndexedSubscript:0];
    r206 = [(id)r205 integerValue];
    r207 = [[TKKSGlassCardView alloc] initWithCornerRadius:0 tintAlpha:v3];
    r208 = [(id)r207 setCapsuleShape:1];
    r209 = [(id)r207 setFrame:CGRectMake(16, 0x610cb0[((0 == 0) ? 8 : 0)], d2, 32)];
    r210 = [(id)r207 bounds];
    r211 = [[UILabel alloc] initWithFrame:CGRectMake(16, 0x610cb0[((0 == 0) ? 8 : 0)], d2, 32)];
    r212 = [(id)r1 messageFilterTitleForTab:r206];
    r213 = [(id)r211 setText:r212];
    r214 = [(id)r211 setTextAlignment:1];
    r215 = [UIFont systemFontOfSize:1 weight:v3];
    r216 = [(id)r211 setFont:r215];
    if (!(0 == 0)) goto label_0x101d40;
    r217 = [UIColor colorWithRed:r7 green:v3 blue:v4 alpha:v5];

label_0x101d40: ;
    r218 = [(id)r211 setTextColor:v2];
    if (!(0 == 0)) goto label_0x101d54;

label_0x101d54: ;
    r219 = [(id)r207 contentView];
    r220 = [(id)r219 addSubview:r211];
    r221 = [(id)r2 addSubview:r207];
    goto label_0x101c48;
    r222 = [(id)r52 count];
    r223 = [[TKKSGlassCardView alloc] initWithCornerRadius:r207 tintAlpha:v3];
    r224 = [(id)r223 setFrame:CGRectMake(14, 62, 8, (22 + 8))];
    r225 = [(id)r52 count];
    if (0 >= r225) goto label_0x102af4;
    r226 = [(id)r52 objectAtIndexedSubscript:0];
    r227 = [(id)r226 title];
    r228 = [TKKSImageLoader monogramAvatarForTitle:r227 size:v3];
    r229 = [[UIImageView alloc] initWithImage:r228];
    r230 = [(id)r229 setFrame:CGRectMake(14, (8 + 9), 44, (22 + 8))];
    r231 = [(id)r229 layer];
    r232 = [(id)r231 setCornerRadius:22];
    r233 = [(id)r229 setClipsToBounds:1];
    r234 = [(id)r223 contentView];
    r235 = [(id)r234 addSubview:r229];
    r236 = [[UILabel alloc] initWithFrame:CGRectMake(68, (8 + 11), 160, 18)];
    r237 = [(id)r226 title];
    r238 = [(id)r236 setText:r237];
    r239 = [UIFont systemFontOfSize:r237 weight:v3];
    r240 = [(id)r236 setFont:r239];
    r241 = [(id)r236 setTextColor:r7];
    r242 = [(id)r223 contentView];
    r243 = [(id)r242 addSubview:r236];
    r244 = [[UILabel alloc] initWithFrame:CGRectMake(68, (8 + 11), 160, 16)];
    r245 = [(id)r226 subtitle];
    r246 = [(id)r244 setText:r245];
    r247 = [UIFont systemFontOfSize:r245 weight:v3];
    r248 = [(id)r244 setFont:r247];
    r249 = [(id)r244 setTextColor:v0];
    r250 = [(id)r223 contentView];
    r251 = [(id)r250 addSubview:r244];
    r252 = [[UILabel alloc] initWithFrame:CGRectMake(12, (8 + 12), 160, 14)];
    r253 = [(id)r226 timeText];
    r254 = [(id)r252 setText:r253];
    r255 = [(id)r252 setTextAlignment:2];
    r256 = [UIFont systemFontOfSize:2 weight:v3];
    r257 = [(id)r252 setFont:r256];
    r258 = [(id)r252 setTextColor:v0];
    r259 = [(id)r223 contentView];
    r260 = [(id)r259 addSubview:r252];
    r261 = [(id)r226 unreadCount];
    if (r261 < 1) goto label_0x10215c;
    r262 = [[UILabel alloc] initWithFrame:CGRectMake(11, (8 + 12), 18, 18)];
    r263 = [(id)r226 unreadCount];
    r264 = [NSString stringWithFormat:@"%ld"];
    r265 = [(id)r262 setText:r264];
    r266 = [(id)r262 setTextAlignment:1];
    r267 = [UIFont systemFontOfSize:1 weight:v3];
    r268 = [(id)r262 setFont:r267];
    r269 = [UIColor whiteColor];
    r270 = [(id)r262 setTextColor:r269];
    r271 = [UIColor colorWithRed:r269 green:v3 blue:v4 alpha:v5];
    r272 = [(id)r262 setBackgroundColor:r271];
    r273 = [(id)r262 layer];
    r274 = [(id)r273 setCornerRadius:9];
    r275 = [(id)r262 setClipsToBounds:1];
    r276 = [(id)r223 contentView];
    r277 = [(id)r276 addSubview:r262];
    r278 = [[UIView alloc] initWithFrame:CGRectMake(0.0, (8 + 12), 18, 62)];
    r279 = [UIColor clearColor];
    r280 = [(id)r278 setBackgroundColor:r279];
    r281 = [(id)r226 title];
    r282 = [(id)r278 setAccessibilityLabel:((r281 == 0) ? @"好友会话" : r281)];
    r283 = [[UILongPressGestureRecognizer alloc] initWithTarget:((r281 == 0) ? @"好友会话" : r281) action:v3];
    r284 = [(id)r283 setMinimumPressDuration:((r281 == 0) ? @"好友会话" : r281)];
    r285 = [(id)r278 addGestureRecognizer:r283];
    r286 = [(id)r223 contentView];
    r287 = [(id)r286 addSubview:r278];
    goto label_0x101e34;
    r288 = [(id)r1 messageSectionOrder];
    r289 = [(id)r288 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x3f0 count:16];
    if (!r289) goto label_0x102ae4;

label_0x1022d4: ;

label_0x1022d8: ;
    if ((*v8) == (*r289)) goto label_0x1022e8;
    r290 = DY_SDK_CALL(objc_enumerationMutation, r288);

label_0x1022e8: ;
    r291 = [v8[0] isEqualToString:@"special"];
    if (!r291) goto label_0x10232c;
    r292 = [(id)r1 specialCareEnabled];
    if ((r292 & 1)) goto label_0x10232c;
    r293 = [(id)r1 specialCareMemberIDs];
    r294 = [(id)r293 count];
    if (((r294 == 0) & 1)) goto label_0x102a58;

label_0x10232c: ;
    r295 = [(id)r1 messageSectionTitleForId:v8[0]];
    r296 = [v8[0] isEqualToString:@"friends"];
    if (!r296) goto label_0x10284c;
    r297 = [(id)r52 count];
    r298 = [[TKKSGlassCardView alloc] initWithCornerRadius:@"friends" tintAlpha:v3];
    r299 = [(id)r298 setFrame:CGRectMake(14, 8, 62, (22 + 8))];
    r300 = [[UILabel alloc] initWithFrame:CGRectMake(14, 10, 62, 18)];
    r301 = [NSString stringWithFormat:@"%@ (142)"];
    r302 = [(id)r300 setText:r301];
    r303 = [UIFont systemFontOfSize:r301 weight:v3];
    r304 = [(id)r300 setFont:r303];
    r305 = [(id)r300 setTextColor:r7];
    r306 = [(id)r298 contentView];
    r307 = [(id)r306 addSubview:r300];
    r308 = [(id)r52 count];
    if (0 >= r308) goto label_0x1028c0;
    r309 = [(id)r52 objectAtIndexedSubscript:0];
    r310 = [(id)r309 title];
    r311 = [TKKSImageLoader monogramAvatarForTitle:r310 size:v3];
    r312 = [[UIImageView alloc] initWithImage:r311];
    r313 = [(id)r312 setFrame:CGRectMake(14, (34 + 9), 44, 18)];
    r314 = [(id)r312 layer];
    r315 = [(id)r314 setCornerRadius:22];
    r316 = [(id)r312 setClipsToBounds:1];
    r317 = [(id)r298 contentView];
    r318 = [(id)r317 addSubview:r312];
    r319 = [[UILabel alloc] initWithFrame:CGRectMake(68, (34 + 11), 160, 18)];
    r320 = [(id)r309 title];
    r321 = [(id)r319 setText:r320];
    r322 = [UIFont systemFontOfSize:r320 weight:v3];
    r323 = [(id)r319 setFont:r322];
    r324 = [(id)r319 setTextColor:r7];
    r325 = [(id)r298 contentView];
    r326 = [(id)r325 addSubview:r319];
    r327 = [[UILabel alloc] initWithFrame:CGRectMake(68, (34 + 11), 160, 16)];
    r328 = [(id)r309 subtitle];
    r329 = [(id)r327 setText:r328];
    r330 = [UIFont systemFontOfSize:r328 weight:v3];
    r331 = [(id)r327 setFont:r330];
    r332 = [(id)r327 setTextColor:v0];
    r333 = [(id)r298 contentView];
    r334 = [(id)r333 addSubview:r327];
    r335 = [[UILabel alloc] initWithFrame:CGRectMake(12, (34 + 12), 160, 14)];
    r336 = [(id)r309 timeText];
    r337 = [(id)r335 setText:r336];
    r338 = [(id)r335 setTextAlignment:2];
    r339 = [UIFont systemFontOfSize:2 weight:v3];
    r340 = [(id)r335 setFont:r339];
    r341 = [(id)r335 setTextColor:v0];
    r342 = [(id)r298 contentView];
    r343 = [(id)r342 addSubview:r335];
    r344 = [(id)r309 unreadCount];
    if (r344 < 1) goto label_0x102770;
    r345 = [[UILabel alloc] initWithFrame:CGRectMake(11, (34 + 12), 18, 18)];
    r346 = [(id)r309 unreadCount];
    r347 = [NSString stringWithFormat:@"%ld"];
    r348 = [(id)r345 setText:r347];
    r349 = [(id)r345 setTextAlignment:1];
    r350 = [UIFont systemFontOfSize:1 weight:v3];
    r351 = [(id)r345 setFont:r350];
    r352 = [UIColor whiteColor];
    r353 = [(id)r345 setTextColor:r352];
    r354 = [UIColor colorWithRed:r352 green:v3 blue:v4 alpha:v5];
    r355 = [(id)r345 setBackgroundColor:r354];
    r356 = [(id)r345 layer];
    r357 = [(id)r356 setCornerRadius:9];
    r358 = [(id)r345 setClipsToBounds:1];
    r359 = [(id)r298 contentView];
    r360 = [(id)r359 addSubview:r345];
    r361 = [[UIView alloc] initWithFrame:CGRectMake(0.0, (34 + 12), 18, 62)];
    r362 = [UIColor clearColor];
    r363 = [(id)r361 setBackgroundColor:r362];
    r364 = [(id)r309 title];
    r365 = [(id)r361 setAccessibilityLabel:((r364 == 0) ? @"好友会话" : r364)];
    r366 = [[UILongPressGestureRecognizer alloc] initWithTarget:((r364 == 0) ? @"好友会话" : r364) action:v3];
    r367 = [(id)r366 setMinimumPressDuration:((r364 == 0) ? @"好友会话" : r364)];
    r368 = [(id)r361 addGestureRecognizer:r366];
    r369 = [(id)r298 contentView];
    r370 = [(id)r369 addSubview:r361];
    goto label_0x102450;
    r371 = [[TKKSGlassCardView alloc] initWithCornerRadius:r361 tintAlpha:v3];
    r372 = [(id)r371 setFrame:CGRectMake(14, 0.15, 18, 38)];
    r373 = [[UILabel alloc] initWithFrame:CGRectMake(14, 0.0, 18, 38)];
    r374 = [(id)r312 isEqualToString:@"special"];
    if (!r374) goto label_0x1028d8;
    r375 = [(id)r1 specialCareMemberIDs];
    r376 = [(id)r375 count];
    goto label_0x1029bc;

label_0x1028c0: ;
    r377 = [(id)r2 addSubview:r371];
    goto label_0x102a40;

label_0x1028d8: ;
    r378 = [(id)r312 isEqualToString:@"groups"];
    if (!(r378 & 1)) goto label_0x1028f4;
    goto label_0x1029bc;

label_0x1028f4: ;
    r379 = [(id)r312 isEqualToString:@"system"];
    if (!(r379 & 1)) goto label_0x102910;
    goto label_0x1029bc;

label_0x102910: ;
    r380 = [(id)r312 hasPrefix:@"custom_"];
    if (!r380) goto label_0x1029b8;
    r381 = [(id)r1 customMessageGroups];
    r382 = [(id)r381 countByEnumeratingWithState:&local_0x160 objects:&local_0x370 count:16];
    if (!r382) goto label_0x1029b0;

label_0x102950: ;

label_0x102954: ;
    if ((*v8) == (*v8)) goto label_0x102964;
    r383 = DY_SDK_CALL(objc_enumerationMutation, r381);

label_0x102964: ;
    r384 = [v8[0] objectForKeyedSubscript:@"id"];
    r385 = [(id)r384 isEqualToString:r312];
    if (r385) goto label_0x102a74;
    if ((0 + 1) < r382) goto label_0x102954;
    r386 = [(id)r381 countByEnumeratingWithState:&local_0x160 objects:&local_0x370 count:16];
    if (r386) goto label_0x102950;

label_0x1029b0: ;
    goto label_0x1028b8;

label_0x1029b8: ;
    r387 = [NSString stringWithFormat:@"%@ (%ld)"];
    r388 = [(id)r373 setText:r387];
    r389 = [UIFont systemFontOfSize:r387 weight:v3];
    r390 = [(id)r373 setFont:r389];
    r391 = [(id)r373 setTextColor:r7];
    r392 = [(id)r371 contentView];
    r393 = [(id)r392 addSubview:r373];
    r394 = [(id)r2 addSubview:r371];

label_0x102a58: ;
    if ((0 + 1) < r289) goto label_0x1022d8;
    goto label_0x102acc;

label_0x102a74: ;
    r395 = [v8[0] objectForKeyedSubscript:@"members"];
    r396 = [NSArray class];
    r397 = DY_SDK_CALL(objc_opt_isKindOfClass, r395, r396, @"members");
    if (!(r397 & 1)) goto label_0x102ac0;
    r398 = [v8[0] objectForKeyedSubscript:@"members"];
    r399 = [(id)r398 count];
    goto label_0x102ac4;

label_0x102ac0: ;
    goto label_0x1028b8;

label_0x102acc: ;
    r400 = [(id)r288 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x3f0 count:16];
    if (r400) goto label_0x1022d4;
    goto label_0x102b10;

label_0x102af4: ;
    r401 = [(id)r2 addSubview:r223];

label_0x102b10: ;
    goto label_0x102cdc;

label_0x102b18: ;
    r402 = [[TKKSChannelGroupCardView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 340)];
    r403 = [(id)r402 setGlassMode:1];
    r404 = [(id)r402 updateWithChats:r223];
    r405 = [(id)r402 preferredHeight];
    r406 = [(id)r402 setFrame:CGRectMake(0.0, 240, d2, 340)];
    *&local_0x318 = /* weak */ r402;
    r407 = [(id)r402 setOnLongPressChatItem:&local_0x280];
    r408 = [(id)r402 setOnPreferredHeightChanged:&local_0x238];
    r409 = [(id)r2 addSubview:r402];

label_0x102bec: ;
    goto label_0x102ccc;

label_0x102bfc: ;
    r410 = [[TKKSRailGroupCardView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 480)];
    r411 = [(id)r410 setGlassMode:1];
    r412 = [(id)r411 stageCard];
    r413 = [(id)r410 setPreviewHostView:r412];
    r414 = [(id)r410 setOnLongPressChatItem:&local_0x210];
    r415 = [(id)r410 updateWithChats:r223];
    r416 = [(id)r410 preferredHeight];
    r417 = [(id)r410 setFrame:CGRectMake(0.0, 420, d2, 480)];
    r418 = [(id)r2 addSubview:r410];
    r419 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x1e8, r410);

label_0x102ccc: ;
    r420 = [(id)r2 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if (!isLight) goto label_0x102cfc;
    *isLight = (d0 + d1);
    if ((*stack_chk_guard) != isLight) goto label_0x102eb4;
    return r2;

label_0x102d5c: ;
    goto label_0x102d80;
    r421 = [(id)r2 addSubview:r410];

label_0x102d80: ;
    r422 = [(id)r1 showBoardPiecesCard];
    if (!r422) goto label_0x102dbc;
    r423 = [[TKKSPiecesHeaderView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 202)];
    r424 = [(id)r423 reloadFromConfig];
    r425 = [(id)r2 addSubview:r423];

label_0x102dbc: ;
    r426 = [(id)r1 showCoupleCard];
    if (!r426) goto label_0x102e70;
    r427 = [[TKKSCoupleCardView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 130)];
    r428 = [(id)r427 setCardInstanceId:@"__dyins_preview_board__"];
    r429 = [(id)r1 boardCardStyle];
    r430 = [NSNumber numberWithInteger:r429];
    r431 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xc0) count:1];
    r432 = [(id)r427 setInstanceConfig:r431];
    r433 = [(id)r427 reloadFromConfig];
    r434 = [(id)r427 preferredHeight];
    r435 = [(id)r427 setFrame:CGRectMake(0.0, 110, d2, 130)];
    r436 = [(id)r427 setCardVisibleOnScreen:1];
    r437 = [(id)r2 addSubview:r427];

label_0x102e70: ;
    r438 = [(id)r1 showCountdownBar];
    if (!r438) goto label_0x1016e4;
    r439 = [[TKKSCountdownBarView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 56)];
    r440 = [(id)r439 reloadFromConfig];
    r441 = [(id)r439 preferredHeight];
    r442 = [(id)r439 setFrame:CGRectMake(0.0, 48, d2, 56)];
    r443 = [(id)r2 addSubview:r439];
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
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:previewGlassPill tintAlpha:alpha];
    r2 = [(id)r1 setCapsuleShape:1];
    r3 = [(id)r1 setFrame:CGRectMake((d9 * 0.5), 0.08, 0.16, d3)];
    return r1;
}

// [0x102fc4..0x103038]
- (id)previewLabel:(id)previewLabel font:(id)font color:(id)color frame:(CGRect)frame align:(NSInteger)align {
    DYVal r1, r2, r3, r4, r5;
    r1 = [[UILabel alloc] initWithFrame:CGRectMake(previewLabel, font, color, frame)];
    r2 = [(id)r1 setText:previewLabel];
    r3 = [(id)r1 setFont:font];
    r4 = [(id)r1 setTextColor:color];
    r5 = [(id)r1 setTextAlignment:frame];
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
    r1 = [TKKSConfig shared];
    r2 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, outHeight, 560)];
    r3 = [TKKSImageLoader monogramAvatarForTitle:@"豆" size:isLight];
    r4 = [TKKSImageLoader monogramAvatarForTitle:@"我" size:isLight];
    if (!(buildDuoChatPreview & 1)) goto label_0x103124;
    r5 = [UIColor colorWithRed:@"我" green:isLight blue:outHeight alpha:v5];
    goto label_0x103140;

label_0x103124: ;
    r6 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x103140: ;
    r7 = [(id)r1 telegramHeaderColor];
    if (!r7) goto label_0x103168;
    goto label_0x1031a4;
    if (!(buildDuoChatPreview & 1)) goto label_0x103188;
    goto label_0x103194;

label_0x103188: ;

label_0x103194: ;
    r8 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r9 = [(id)r1 telegramSmallTimeColor];
    r10 = [(id)r1 telegramNamePillEnabled];
    if (!r10) goto label_0x1033a0;
    r11 = [(id)r1 telegramSparkEnabled];
    r12 = [(id)r1 telegramNamePillAlpha];
    r13 = [self previewGlassPill:v2 alpha:v3];
    r14 = [(id)r13 contentView];
    r15 = [UIFont systemFontOfSize:v2 weight:v3];
    r16 = [self previewLabel:@"小豆豆豆啊" font:r15 color:v0 frame:0 align:v6];
    r17 = [(id)r14 addSubview:r16];
    if (!r11) goto label_0x103380;
    r18 = [(id)r13 contentView];
    r19 = [UIFont systemFontOfSize:r16 weight:r15];
    r20 = [UIColor colorWithRed:r16 green:r15 blue:v0 alpha:0];
    r21 = [self previewLabel:@"🔥 71 天" font:r19 color:r20 frame:0 align:v6];
    r22 = [(id)r18 addSubview:r21];

label_0x103380: ;
    r23 = [(id)r2 addSubview:r13];
    *(&local_0x200 + 0x18) = ((d8 + 14) + &local_0x200[0x18]);
    goto label_0x1033b0;
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 54);

label_0x1033b0: ;
    r24 = [(id)r1 telegramRailEnabled];
    if (!r24) goto label_0x1035c0;
    r25 = [(id)r1 telegramRailButtonSize];
    r26 = [(id)r1 telegramRailSide];
    r27 = [(id)r1 telegramRailAlpha];
    r28 = [self previewGlassPill:v2 alpha:v3];
    r29 = [UIImage systemImageNamed:@"chevron.left"];
    r30 = [[UIImageView alloc] initWithImage:r29];
    r31 = [(id)r30 setTintColor:v0];
    r32 = [(id)r30 setContentMode:4];
    r33 = [(id)r28 bounds];
    r34 = [(id)r30 setFrame:CGRectMake(((52 + -10) - d8), 10, d2, d3)];
    r35 = [(id)r28 contentView];
    r36 = [(id)r35 addSubview:r30];
    r37 = [(id)r2 addSubview:r28];
    r38 = [(id)r1 telegramRailAlpha];
    r39 = [self previewGlassPill:r28 alpha:v3];
    r40 = [[UIImageView alloc] initWithImage:r3];
    r41 = [(id)r40 setFrame:CGRectMake(5, 5, d2, (d8 + 34))];
    r42 = [(id)r40 layer];
    r43 = [(id)r42 setCornerRadius:((d8 + -10) * 0.5)];
    r44 = [(id)r40 setClipsToBounds:1];
    r45 = [(id)r39 contentView];
    r46 = [(id)r45 addSubview:r40];
    r47 = [(id)r39 contentView];
    r48 = [UIFont systemFontOfSize:r40 weight:v3];
    r49 = [self previewLabel:@"···" font:r48 color:v0 frame:1 align:v6];
    r50 = [(id)r47 addSubview:r49];
    r51 = [(id)r2 addSubview:r39];

label_0x1035c0: ;
    r52 = [(id)r1 telegramBubbleMargin];
    r53 = [@[@{@"date1": @"Dec 15 周二", @"date2": @"8:58 晚上", @"me": 0x0001ef, @"msgs": @[@"今晚去看海边日落吗，风很舒服", @"带上相机顺便拍胶片"], @"time": @"20:58"}, @{@"date1": @"Dec 15 周二", @"date2": @"9:00 晚上", @"me": 0x0001f0, @"msgs": @[@"好呀，五分钟就下来", @"记得带外套"], @"time": @"21:00"}] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x2b0 count:16];
    if (!r53) goto label_0x103bc4;

label_0x10367c: ;

label_0x103680: ;
    if ((*v8) == (*v8)) goto label_0x103698;
    r54 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"date1": @"Dec 15 周二", @"date2": @"8:58 晚上", @"me": 0x0001ef, @"msgs": @[@"今晚去看海边日落吗，风很舒服", @"带上相机顺便拍胶片"], @"time": @"20:58"}, @{@"date1": @"Dec 15 周二", @"date2": @"9:00 晚上", @"me": 0x0001f0, @"msgs": @[@"好呀，五分钟就下来", @"记得带外套"], @"time": @"21:00"}]);

label_0x103698: ;
    r55 = [v8[0] objectForKeyedSubscript:@"me"];
    r56 = [(id)r55 boolValue];
    r57 = [(id)r1 telegramAvatarAlign];
    if (r57 == 1) goto label_0x10375c;
    r58 = [(id)r1 telegramAvatarAlign];
    if (r58 != 2) goto label_0x103768;

label_0x10375c: ;
    r59 = (&local_0x140[0x10])(&local_0x140);

label_0x103768: ;
    r60 = [(id)r1 telegramHideNativeTime];
    if ((r60 & 1)) goto label_0x1037e4;
    r61 = [UIFont systemFontOfSize:v2 weight:v3];
    r62 = [self previewLabel:@"昨天 20:58" font:r61 color:r8 frame:1 align:v6];
    r63 = [(id)r2 addSubview:r62];
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 22);
    r64 = [v8[0] objectForKeyedSubscript:@"msgs"];
    r65 = [(id)r64 countByEnumeratingWithState:&local_0x100 objects:&local_0x230 count:16];
    if (!r65) goto label_0x103b30;

label_0x103830: ;

label_0x103834: ;
    if ((*v8) == (*&local_0x200)) goto label_0x103844;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x103844: ;
    r67 = [UIFont systemFontOfSize:v2 weight:v3];
    r68 = [NSDictionary dictionaryWithObjects:&local_0x228 forKeys:&local_0x220 count:1];
    r69 = [v8[0] sizeWithAttributes:r68];
    r70 = [[UIView alloc] initWithFrame:CGRectMake((d12 - d8), &local_0x200[0x18], d2, 38)];
    r71 = [(id)r70 layer];
    r72 = [(id)r71 setCornerRadius:17];
    r73 = [(id)r70 layer];
    r74 = [(id)r73 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!(r56 & 1)) goto label_0x103948;
    r75 = [UIColor colorWithRed:(*kCACornerCurveContinuous) green:&local_0x220 blue:1 alpha:v5];
    goto label_0x103998;

label_0x103948: ;
    if (!buildDuoChatPreview) goto label_0x103978;
    r76 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x103998;

label_0x103978: ;
    r77 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r78 = [(id)r70 setBackgroundColor:r77];
    if (!1) goto label_0x1039a4;

label_0x1039a4: ;
    if (!0) goto label_0x1039ac;

label_0x1039ac: ;
    if (!r56) goto label_0x1039d0;
    r79 = [UIColor whiteColor];

label_0x1039d0: ;
    r80 = [self previewLabel:v8[0] font:r67 color:v4 frame:0 align:v6];
    r81 = [(id)r70 addSubview:r80];
    if (!r56) goto label_0x103a10;

label_0x103a10: ;
    r82 = [(id)r2 addSubview:r70];
    r83 = [(id)r1 telegramSmallTimeEnabled];
    if (!r83) goto label_0x103af0;
    r84 = [v8[0] objectForKeyedSubscript:@"time"];
    r85 = [(id)r1 telegramSmallTimeFontSize];
    r86 = [UIFont monospacedDigitSystemFontOfSize:@"time" weight:v3];
    r87 = [(id)r1 telegramSmallTimeFontSize];
    r88 = [(id)r1 telegramSmallTimeFontSize];
    r89 = [self previewLabel:r84 font:r86 color:((r9 == 0) ? r8 : r9) frame:((r56 != 0) ? 2 : 0) align:v6];
    r90 = [(id)r2 addSubview:r89];

label_0x103af0: ;
    r91 = [(id)r1 telegramMessageSpacing];
    *(&local_0x200 + 0x18) = ((d0 + 46) + &local_0x200[0x18]);
    if ((0 + 1) < r65) goto label_0x103834;
    r92 = [(id)r64 countByEnumeratingWithState:&local_0x100 objects:&local_0x230 count:16];
    if (r92) goto label_0x103830;
    r93 = [(id)r1 telegramAvatarAlign];
    if (!r93) goto label_0x103b48;
    r94 = [(id)r1 telegramAvatarAlign];
    if (r94 != 3) goto label_0x103b54;

label_0x103b48: ;
    r95 = (&local_0x140[0x10])(&local_0x140);
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 12);
    if ((0 + 1) < r53) goto label_0x103680;
    r96 = [@[@{@"date1": @"Dec 15 周二", @"date2": @"8:58 晚上", @"me": 0x0001ef, @"msgs": @[@"今晚去看海边日落吗，风很舒服", @"带上相机顺便拍胶片"], @"time": @"20:58"}, @{@"date1": @"Dec 15 周二", @"date2": @"9:00 晚上", @"me": 0x0001f0, @"msgs": @[@"好呀，五分钟就下来", @"记得带外套"], @"time": @"21:00"}] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x2b0 count:16];
    if (r96) goto label_0x10367c;

label_0x103bc4: ;
    r97 = [(id)r1 telegramNamePillAlpha];
    r98 = [self previewGlassPill:v2 alpha:v3];
    r99 = [[UIImageView alloc] initWithImage:r4];
    r100 = [(id)r99 setFrame:CGRectMake(8, 8, 30, 30)];
    r101 = [(id)r99 layer];
    r102 = [(id)r101 setCornerRadius:15];
    r103 = [(id)r99 setClipsToBounds:1];
    r104 = [(id)r98 contentView];
    r105 = [(id)r104 addSubview:r99];
    r106 = [(id)r98 contentView];
    r107 = [UIFont systemFontOfSize:r99 weight:v3];
    r108 = [self previewLabel:@"发送消息..." font:r107 color:r8 frame:0 align:v6];
    r109 = [(id)r106 addSubview:r108];
    r110 = [(id)r2 addSubview:r98];
    *(&local_0x200 + 0x18) = (&local_0x200[0x18] + 64);
    r111 = [(id)r2 setFrame:CGRectMake(0.0, 0.0, 160, (&local_0x200[0x18] + 64))];
    if (!isLight) goto label_0x103d10;
    *isLight = &local_0x200[0x18];
    r112 = __Block_object_dispose(&local_0x200, 8, r98, r107);
    if ((*stack_chk_guard) != &local_0x200) goto label_0x103d4c;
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
    r1 = [self buildDuoChatPreview:refW isLight:isLight outHeight:isLight];
    goto label_0x1068f0;

label_0x103e10: ;
    r2 = [TKKSConfig shared];
    r3 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 560)];
    r4 = [TKKSImageLoader monogramAvatarForTitle:@"豆" size:v3];
    r5 = [TKKSImageLoader monogramAvatarForTitle:@"我" size:v3];
    r6 = [[TKKSChatEditorialNavBar alloc] initWithFrame:CGRectMake(0.0, 8, d2, 46)];
    r7 = [(id)r6 setUserInteractionEnabled:0];
    r8 = [(id)r6 updateWithTitle:@"小豆豆豆啊" subtitle:0 streakDays:128 streakIcon:0 unreadCount:11 avatarImage:r4 avatarURL:257 isOnline:v9 showCallButton:v10];
    r9 = [(id)r6 setLightBackdrop:v3 backdropLuminance:0];
    r10 = [(id)r6 refreshAppearance];
    r11 = [(id)r6 setNeedsLayout];
    r12 = [(id)r6 layoutIfNeeded];
    r13 = [(id)r3 addSubview:r6];
    if (!(v3 & 1)) goto label_0x103fac;
    r14 = [UIColor colorWithRed:r6 green:0 blue:128 alpha:0];
    r15 = [UIColor colorWithRed:r6 green:0 blue:128 alpha:0];
    goto label_0x103fe8;

label_0x103fac: ;
    r16 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r17 = [UIColor colorWithWhite:v2 alpha:v3];
    r18 = hook_or_fn_0x113ba8(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear");
    r19 = hook_or_fn_0x113ba8(@"DYInsChatPanelGlass", @"DYInsChatPanelGlassClear");
    r20 = [(id)r2 chatTimelineNicknameColor];
    r21 = [(id)r2 chatHidePushGuide];
    if (!(r21 & 1)) goto label_0x10406c;
    goto label_0x104220;

label_0x10406c: ;
    r22 = [[v9[0xff0] alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r23 = [(id)r22 setFrame:CGRectMake(14, 62, (d9 + -28), d3)];
    r24 = [[UILabel alloc] initWithFrame:CGRectMake(12, 0.0, (d9 + -118), d3)];
    r25 = [(id)r24 setText:@"开启消息通知，不错过好友新消息"];
    r26 = [UIFont systemFontOfSize:@"开启消息通知，不错过好友新消息" weight:v3];
    r27 = [(id)r24 setFont:r26];
    r28 = [(id)r24 setTextColor:r16];
    r29 = [(id)r22 contentView];
    r30 = [(id)r29 addSubview:r24];
    r31 = [[UILabel alloc] initWithFrame:CGRectMake((d9 + -96), 6, 56, 22)];
    r32 = [(id)r31 setText:@"去开启"];
    r33 = [(id)r31 setTextAlignment:1];
    r34 = [UIFont systemFontOfSize:1 weight:v3];
    r35 = [(id)r31 setFont:r34];
    r36 = [UIColor whiteColor];
    r37 = [(id)r31 setTextColor:r36];
    r38 = [UIColor colorWithRed:r36 green:v3 blue:v4 alpha:v5];
    r39 = [(id)r31 setBackgroundColor:r38];
    r40 = [(id)r31 layer];
    r41 = [(id)r40 setCornerRadius:11];
    r42 = [(id)r31 setClipsToBounds:1];
    r43 = [(id)r22 contentView];
    r44 = [(id)r43 addSubview:r31];
    r45 = [(id)r3 addSubview:r22];

label_0x104220: ;
    if (!v2) goto label_0x104774;
    r46 = [[UILabel alloc] initWithFrame:CGRectMake(0.0, d1, d2, 14)];
    r47 = [(id)r46 setText:@"今天 17:02"];
    r48 = [(id)r46 setTextAlignment:1];
    r49 = [UIFont monospacedDigitSystemFontOfSize:1 weight:v3];
    r50 = [(id)r46 setFont:r49];
    r51 = [(id)r46 setTextColor:r17];
    r52 = [(id)r3 addSubview:r46];
    r53 = [@[@{@"me": 0x0001ef, @"text": @"今晚去看海边日落吗？"}, @{@"me": 0x0001f0, @"text": @"好呀，带上相机顺便拍胶片"}, @{@"me": 0x0001ef, @"text": @"那我楼下等你，慢慢来"}, @{@"me": 0x0001f0, @"text": @"五分钟就下来，记得带外套"}] countByEnumeratingWithState:&local_0x1b0 objects:&local_0x310 count:16];
    if (!r53) goto label_0x104760;

label_0x104394: ;
    if ((*v8) == (*UIFontWeightMedium)) goto label_0x1043b0;
    r54 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"me": 0x0001ef, @"text": @"今晚去看海边日落吗？"}, @{@"me": 0x0001f0, @"text": @"好呀，带上相机顺便拍胶片"}, @{@"me": 0x0001ef, @"text": @"那我楼下等你，慢慢来"}, @{@"me": 0x0001f0, @"text": @"五分钟就下来，记得带外套"}]);

label_0x1043b0: ;
    r55 = [v8[0] objectForKeyedSubscript:@"me"];
    r56 = [(id)r55 boolValue];
    r57 = [v8[0] objectForKeyedSubscript:@"text"];
    r58 = [UIFont systemFontOfSize:@"text" weight:v3];
    r59 = [NSDictionary dictionaryWithObjects:&local_0x308 forKeys:&local_0x300 count:1];
    r60 = [(id)r57 sizeWithAttributes:r59];
    r61 = [[UIImageView alloc] initWithImage:((r56 != 0) ? v9 : @selector(iconOnlyMode))];
    r62 = [(id)r61 setFrame:CGRectMake(2, (d8 + 2), d2, d3)];
    r63 = [(id)r61 layer];
    r64 = [(id)r63 setCornerRadius:17];
    r65 = [(id)r61 setClipsToBounds:1];
    r66 = [(id)r61 layer];
    r67 = [(id)r66 setBorderWidth:1];
    r68 = [UIColor colorWithWhite:1 alpha:&local_0x300];
    r69 = [(id)r68 CGColor];
    r70 = [(id)r61 layer];
    r71 = [(id)r70 setBorderColor:r69];
    r72 = [(id)r3 addSubview:r61];
    r73 = [(id)r61 frame];
    if (!r56) goto label_0x104524;
    r74 = DY_SDK_CALL(CGRectGetMinX, r73, r61, &local_0x300);
    goto label_0x104530;

label_0x104524: ;
    r75 = DY_SDK_CALL(CGRectGetMaxX);

label_0x104530: ;
    if (!r18) goto label_0x1045e4;
    r76 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r77 = [(id)r76 setPrefersClearGlass:(r18 == 2)];
    r78 = [(id)r76 setFrame:CGRectMake(16, d1, d2, 38)];
    if (!r56) goto label_0x1045a4;
    if (r18 == 2) goto label_0x1045a4;
    r79 = [UIColor colorWithRed:(r18 == 2) green:v3 blue:v4 alpha:v5];
    r80 = [(id)r76 setGlassTintColor:r79];
    r81 = [(id)r76 refreshGlassAppearance];
    r82 = [[UILabel alloc] initWithFrame:CGRectMake(12, 0.0, (d14 + -24), 38)];
    r83 = [(id)r82 setText:r57];
    r84 = [(id)r82 setFont:r58];
    r85 = [(id)r82 setTextColor:r16];
    r86 = [(id)r76 contentView];
    r87 = [(id)r86 addSubview:r82];
    goto label_0x104718;
    r88 = [[UIView alloc] initWithFrame:CGRectMake(12, 0.0, (d14 + -24), 38)];
    r89 = [(id)r88 layer];
    r90 = [(id)r89 setCornerRadius:16];
    r91 = [(id)r88 layer];
    r92 = [(id)r91 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!r56) goto label_0x104658;
    r93 = [UIColor colorWithRed:(*kCACornerCurveContinuous) green:v3 blue:v4 alpha:v5];
    goto label_0x1046a0;

label_0x104658: ;
    if (!v3) goto label_0x104684;
    r94 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x1046a0;

label_0x104684: ;
    r95 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r96 = [(id)r88 setBackgroundColor:r95];
    if (!1) goto label_0x1046ac;

label_0x1046ac: ;
    if (!0) goto label_0x1046b4;

label_0x1046b4: ;
    if (!r56) goto label_0x1046c0;
    r97 = [[UILabel alloc] initWithFrame:CGRectMake(12, 0.0, (d14 + -24), 38)];
    r98 = [(id)r97 setText:r57];
    r99 = [(id)r97 setFont:r58];
    if (!r56) goto label_0x104700;
    r100 = [UIColor whiteColor];

label_0x104700: ;
    r101 = [(id)r97 setTextColor:v2];
    if (!r56) goto label_0x104710;
    r102 = [(id)r88 addSubview:r97];
    r103 = [(id)r3 addSubview:r88];
    if ((0 + 1) < r53) goto label_0x104398;
    r104 = [@[@{@"me": 0x0001ef, @"text": @"今晚去看海边日落吗？"}, @{@"me": 0x0001f0, @"text": @"好呀，带上相机顺便拍胶片"}, @{@"me": 0x0001ef, @"text": @"那我楼下等你，慢慢来"}, @{@"me": 0x0001f0, @"text": @"五分钟就下来，记得带外套"}] countByEnumeratingWithState:&local_0x1b0 objects:&local_0x310 count:16];
    if (r104) goto label_0x104394;
    goto label_0x105098;

label_0x104774: ;
    r105 = [(id)r3 chatTimelineSide];
    r106 = [@[@{@"me": 0x0001ef, @"name": @"小豆豆豆啊", @"text": @"今晚去看海边日落吗，风很舒服", @"time": @"17:02"}, @{@"me": 0x0001f0, @"name": @"我", @"text": @"好呀，带上相机顺便拍胶片", @"time": @"17:03"}, @{@"me": 0x0001ef, @"name": @"小豆豆豆啊", @"text": @"那我楼下等你，不用着急", @"time": @"17:04"}, @{@"me": 0x0001f0, @"name": @"我", @"text": @"五分钟就下来，记得带外套", @"time": @"17:06"}] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x3c0 count:16];
    if (!r106) goto label_0x104f1c;

label_0x1048d8: ;
    if ((*v8) == (*NSFontAttributeName)) goto label_0x1048f8;
    r107 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"me": 0x0001ef, @"name": @"小豆豆豆啊", @"text": @"今晚去看海边日落吗，风很舒服", @"time": @"17:02"}, @{@"me": 0x0001f0, @"name": @"我", @"text": @"好呀，带上相机顺便拍胶片", @"time": @"17:03"}, @{@"me": 0x0001ef, @"name": @"小豆豆豆啊", @"text": @"那我楼下等你，不用着急", @"time": @"17:04"}, @{@"me": 0x0001f0, @"name": @"我", @"text": @"五分钟就下来，记得带外套", @"time": @"17:06"}]);

label_0x1048f8: ;
    r108 = [v8[0] objectForKeyedSubscript:@"me"];
    r109 = [(id)r108 boolValue];
    r110 = [[(0 + 1)[0xbf8] alloc] initWithFrame:CGRectMake(2, d1, d2, 14)];
    r111 = [v8[0] objectForKeyedSubscript:@"time"];
    r112 = [(id)r110 setText:r111];
    r113 = [(id)r110 setTextAlignment:((r105 == 1) ? 0 : 2)];
    r114 = [UIFont monospacedDigitSystemFontOfSize:((r105 == 1) ? 0 : 2) weight:v3];
    r115 = [(id)r110 setFont:r114];
    if (!v3) goto label_0x1049b8;
    r116 = [UIColor colorWithRed:r114 green:v3 blue:v4 alpha:v5];
    goto label_0x1049d0;

label_0x1049b8: ;
    r117 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r118 = [(id)r110 setTextColor:r117];
    r119 = [(id)r3 addSubview:r110];
    r120 = [[UIView alloc] initWithFrame:CGRectMake(5.5, (d11 + 5.5), 7, 7)];
    r121 = [(id)r120 layer];
    r122 = [(id)r121 setCornerRadius:3.5];
    r123 = [(id)r120 layer];
    r124 = [(id)r123 setBorderWidth:1.5];
    r125 = [UIColor colorWithWhite:r110 alpha:v3];
    r126 = [(id)r125 CGColor];
    r127 = [(id)r120 layer];
    r128 = [(id)r127 setBorderColor:r126];
    if (!r109) goto label_0x104a90;
    goto label_0x104aa4;

label_0x104a90: ;

label_0x104aa4: ;
    r129 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r130 = [(id)r120 setBackgroundColor:r129];
    r131 = [(id)r3 addSubview:r120];
    r132 = [[UILabel alloc] initWithFrame:CGRectMake(d0, d1, d2, 15)];
    r133 = [v8[0] objectForKeyedSubscript:@"name"];
    r134 = [(id)r132 setText:r133];
    r135 = [(id)r132 setTextAlignment:((r105 == 1) ? 2 : 0)];
    r136 = [UIFont systemFontOfSize:((r105 == 1) ? 2 : 0) weight:v3];
    r137 = [(id)r132 setFont:r136];
    if (!r20) goto label_0x104b3c;
    r138 = [(id)r132 setTextColor:r20];
    goto label_0x104be8;
    if (!v3) goto label_0x104b78;
    if (!r109) goto label_0x104ba0;
    r139 = [UIColor colorWithRed:r20 green:v3 blue:v4 alpha:v5];
    goto label_0x104bcc;

label_0x104b78: ;
    r140 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r141 = [(id)r132 setTextColor:r140];
    goto label_0x104be4;

label_0x104ba0: ;
    r142 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x104bcc: ;
    r143 = [(id)r132 setTextColor:v2];
    if (!(r109 & 1)) goto label_0x104be0;
    goto label_0x104be4;

label_0x104be0: ;

label_0x104be4: ;
    r144 = [(id)r3 addSubview:r132];
    r145 = [v8[0] objectForKeyedSubscript:@"text"];
    r146 = [UIFont systemFontOfSize:@"text" weight:v3];
    r147 = [NSDictionary dictionaryWithObjects:&local_0x3b8 forKeys:&local_0x3b0 count:1];
    r148 = [(id)r145 sizeWithAttributes:r147];
    if (!r18) goto label_0x104d5c;
    r149 = [[TKKSGlassCardView alloc] initWithCornerRadius:r147 tintAlpha:&local_0x3b0];
    r150 = [(id)r149 setPrefersClearGlass:(r18 == 2)];
    r151 = [(id)r149 setFrame:CGRectMake(18, (d11 + 18), d2, 36)];
    if (!r109) goto label_0x104d14;
    if (r18 == 2) goto label_0x104d14;
    r152 = [UIColor colorWithRed:(r18 == 2) green:&local_0x3b0 blue:1 alpha:v5];
    r153 = [(id)r149 setGlassTintColor:r152];
    r154 = [(id)r149 refreshGlassAppearance];
    r155 = [[UILabel alloc] initWithFrame:CGRectMake(12, 0.0, (d8 + -24), 36)];
    r156 = [(id)r155 setText:r145];
    r157 = [(id)r155 setFont:r146];
    r158 = [(id)r155 setTextColor:r16];
    r159 = [(id)r149 contentView];
    r160 = [(id)r159 addSubview:r155];
    goto label_0x104ebc;
    r161 = [[UIView alloc] initWithFrame:CGRectMake(18, (d11 + 18), (d8 + -24), 36)];
    r162 = [(id)r161 layer];
    r163 = [(id)r162 setCornerRadius:15];
    r164 = [(id)r161 layer];
    r165 = [(id)r164 setCornerCurve:(*r97)];
    if (!r159) goto label_0x104df0;
    r166 = [UIColor colorWithRed:(*r97) green:&local_0x3b0 blue:1 alpha:v5];
    goto label_0x104e48;

label_0x104df0: ;
    if (!v3) goto label_0x104e20;
    r167 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x104e48;

label_0x104e20: ;
    r168 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r169 = [(id)r161 setBackgroundColor:r168];
    if (!1) goto label_0x104e54;

label_0x104e54: ;
    if (!0) goto label_0x104e5c;

label_0x104e5c: ;
    if (!r159) goto label_0x104e68;
    r170 = [[UILabel alloc] initWithFrame:CGRectMake(12, 0.0, (d8 + -24), 36)];
    r171 = [(id)r170 setText:r145];
    r172 = [(id)r170 setFont:r146];
    if (!r159) goto label_0x104ea8;
    r173 = [UIColor whiteColor];
    r174 = [(id)r170 setTextColor:r173];
    if (!r159) goto label_0x104eb4;
    r175 = [(id)r161 addSubview:r170];

label_0x104ebc: ;
    r176 = [(id)r3 addSubview:r161];
    if ((0 + 1) < r106) goto label_0x1048dc;
    r177 = [@[@{@"me": 0x0001ef, @"name": @"小豆豆豆啊", @"text": @"今晚去看海边日落吗，风很舒服", @"time": @"17:02"}, @{@"me": 0x0001f0, @"name": @"我", @"text": @"好呀，带上相机顺便拍胶片", @"time": @"17:03"}, @{@"me": 0x0001ef, @"name": @"小豆豆豆啊", @"text": @"那我楼下等你，不用着急", @"time": @"17:04"}, @{@"me": 0x0001f0, @"name": @"我", @"text": @"五分钟就下来，记得带外套", @"time": @"17:06"}] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x3c0 count:16];
    if (r177) goto label_0x1048d8;

label_0x104f1c: ;
    r178 = [@selector(iconOnlyMode) chatShowTimelineAxisLine];
    if (!r178) goto label_0x10508c;
    r179 = [[UIView alloc] initWithFrame:CGRectMake(((d11 - d1) + -4), d1, 1, d3)];
    r180 = [UIColor colorWithWhite:v2 alpha:v3];
    r181 = [(id)r179 setBackgroundColor:r180];
    r182 = CAGradientLayer.layer;
    r183 = [(id)r179 bounds];
    r184 = [(id)r182 setFrame:CGRectMake(0.12, 0.34, 0.26, d3)];
    r185 = [UIColor clearColor];
    r186 = [(id)r185 CGColor];
    r187 = [UIColor whiteColor];
    r188 = [(id)r187 CGColor];
    r189 = [UIColor whiteColor];
    r190 = [(id)r189 CGColor];
    r191 = [UIColor clearColor];
    r192 = [(id)r191 CGColor];
    r193 = [NSArray arrayWithObjects:&local_0x390 count:4];
    r194 = [(id)r182 setColors:r193];
    r195 = [(id)r182 setLocations:@[@(0.0), @(0.08), @(0.92), @(1.0)]];
    r196 = [(id)r179 layer];
    r197 = [(id)r196 setMask:r182];
    r198 = [(id)r3 insertSubview:r179 atIndex:0];

label_0x10508c: ;

label_0x105098: ;
    r199 = [@selector(iconOnlyMode) chatHideQuickActionBar];
    if ((r199 & 1)) goto label_0x105298;
    r200 = [@[@"打招呼", @"比心", @"赞", @"社死"] countByEnumeratingWithState:&local_0x170 objects:&local_0x280 count:16];
    if (!r200) goto label_0x10528c;

label_0x105104: ;

label_0x105108: ;
    if ((*v8) == (*v8)) goto label_0x105118;
    r201 = DY_SDK_CALL(objc_enumerationMutation, @[@"打招呼", @"比心", @"赞", @"社死"]);

label_0x105118: ;
    r202 = [@selector(iconOnlyMode) chatQuickActionGlassEnabled];
    if (!r202) goto label_0x1051b0;
    r203 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r204 = [(id)r203 setCapsuleShape:1];
    r205 = [(id)r203 setFrame:CGRectMake(13, d1, 68, 26)];
    r206 = [(id)r203 bounds];
    r207 = [[UILabel alloc] initWithFrame:CGRectMake(13, d1, 68, 26)];
    r208 = [(id)r207 setText:v8[0]];
    r209 = [(id)r207 setTextAlignment:1];
    r210 = [UIFont systemFontOfSize:1 weight:v3];
    r211 = [(id)r207 setFont:r210];
    r212 = [(id)r207 setTextColor:r16];
    r213 = [(id)r203 contentView];
    r214 = [(id)r213 addSubview:r207];
    goto label_0x10525c;
    r215 = [[UIView alloc] initWithFrame:CGRectMake(11, d1, 68, 26)];
    if (!v3) goto label_0x1051dc;
    goto label_0x1051e4;

label_0x1051dc: ;

label_0x1051e4: ;
    r216 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r217 = [(id)r215 setBackgroundColor:r216];
    r218 = [(id)r215 layer];
    r219 = [(id)r218 setCornerRadius:13];
    r220 = [(id)r215 bounds];
    r221 = [[UILabel alloc] initWithFrame:CGRectMake(13, d1, d2, d3)];
    r222 = [(id)r221 setText:@selector(iconOnlyMode)];
    r223 = [(id)r221 setTextAlignment:1];
    r224 = [UIFont systemFontOfSize:1 weight:v3];
    r225 = [(id)r221 setFont:r224];
    r226 = [(id)r221 setTextColor:r16];
    r227 = [(id)r215 addSubview:r221];

label_0x10525c: ;
    r228 = [(id)r3 addSubview:r215];
    if ((0 + 1) < r200) goto label_0x105108;
    r229 = [@[@"打招呼", @"比心", @"赞", @"社死"] countByEnumeratingWithState:&local_0x170 objects:&local_0x280 count:16];
    if (r229) goto label_0x105104;

label_0x105298: ;
    if (!(v3 & 1)) goto label_0x1052d8;
    r230 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x1052f0;

label_0x1052d8: ;
    r231 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x1052f0: ;
    r232 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r233 = [@selector(iconOnlyMode) chatInputBarStyle];
    r234 = [[TKKSGlassCardView alloc] initWithCornerRadius:5 tintAlpha:v3];
    r235 = [(id)r234 setCapsuleShape:1];
    if (r233 != 1) goto label_0x1057f0;
    r236 = [(id)r234 setFrame:CGRectMake(10, d1, d2, d3)];
    r237 = [UIImage systemImageNamed:@"camera.fill" withConfiguration:r232];
    r238 = [[UIImageView alloc] initWithImage:r237];
    r239 = [(id)r238 setTintColor:v0];
    r240 = [(id)r238 setContentMode:4];
    r241 = [(id)r234 bounds];
    r242 = [(id)r238 setFrame:CGRectMake(10, d1, d2, d3)];
    r243 = [(id)r234 contentView];
    r244 = [(id)r243 addSubview:r238];
    r245 = [(id)r3 addSubview:r234];
    r246 = [[TKKSGlassCardView alloc] initWithCornerRadius:r234 tintAlpha:r232];
    r247 = [(id)r246 setCapsuleShape:1];
    r248 = [(id)r246 setFrame:CGRectMake(((d1 + -10) + -44), -44, d2, d3)];
    r249 = [UIButton buttonWithType:1];
    r250 = [(id)r246 bounds];
    r251 = [(id)r249 setFrame:CGRectMake(((d1 + -10) + -44), -44, d2, d3)];
    r252 = [self chatPreviewPanelMode];
    r253 = [UIImage systemImageNamed:((r252 == 1) ? @"xmark" : @"plus") withConfiguration:r232];
    r254 = [(id)r249 setImage:r253 forState:0];
    r255 = [self chatPreviewPanelMode];
    if (r255 != 1) goto label_0x10548c;
    r256 = [UIColor colorWithRed:r253 green:0 blue:v4 alpha:v5];
    r257 = [(id)r249 setTintColor:r256];
    if (r255 != 1) goto label_0x1054a0;

label_0x1054a0: ;
    r258 = [(id)r249 addTarget:self action:@selector(handlePreviewPlusTap) forControlEvents:64];
    r259 = [(id)r246 contentView];
    r260 = [(id)r259 addSubview:r249];
    r261 = [(id)r3 addSubview:r246];
    r262 = [(id)r234 frame];
    r263 = DY_SDK_CALL(CGRectGetMaxX, r262, r246, @selector(handlePreviewPlusTap));
    r264 = [(id)r246 frame];
    r265 = DY_SDK_CALL(CGRectGetMinX, r264, r246, @selector(handlePreviewPlusTap));
    r266 = [[TKKSGlassCardView alloc] initWithCornerRadius:r246 tintAlpha:@selector(handlePreviewPlusTap)];
    r267 = [(id)r266 setCapsuleShape:1];
    r268 = [@selector(iconOnlyMode) chatInputMarqueeEnabled];
    if ((r268 & 1)) goto label_0x105520;
    r269 = [@selector(iconOnlyMode) chatInputGlowEnabled];

label_0x105520: ;
    r270 = [(id)r266 setOrbitalRimEnabled:r269];
    r271 = [(id)r266 setFrame:CGRectMake(d0, d1, d2, d3)];
    r272 = [[UIImageView alloc] initWithImage:r5];
    r273 = [(id)r272 setFrame:CGRectMake(7, 8, 28, 28)];
    r274 = [(id)r272 layer];
    r275 = [(id)r274 setCornerRadius:14];
    r276 = [(id)r272 setClipsToBounds:1];
    r277 = [(id)r272 layer];
    r278 = [(id)r277 setBorderWidth:1.2];
    r279 = [UIColor colorWithWhite:1 alpha:v3];
    r280 = [(id)r279 CGColor];
    r281 = [(id)r272 layer];
    r282 = [(id)r281 setBorderColor:r280];
    r283 = [(id)r266 contentView];
    r284 = [(id)r283 addSubview:r272];
    r285 = [[UILabel alloc] initWithFrame:CGRectMake(42, 0.0, (d8 + -102), 28)];
    r286 = [(id)r285 setText:@"发送消息..."];
    r287 = [UIFont systemFontOfSize:@"发送消息..." weight:v3];
    r288 = [(id)r285 setFont:r287];
    r289 = [(id)r285 setTextColor:r287];
    r290 = [(id)r266 contentView];
    r291 = [(id)r290 addSubview:r285];
    r292 = [UIImage systemImageNamed:@"waveform" withConfiguration:r93];
    r293 = [[UIImageView alloc] initWithImage:r292];
    r294 = [(id)r293 setTintColor:r100];
    r295 = [(id)r293 setContentMode:4];
    r296 = [(id)r293 setFrame:CGRectMake((d8 + -60), 0.0, 26, 28)];
    r297 = [(id)r266 contentView];
    r298 = [(id)r297 addSubview:r293];
    r299 = [UIButton buttonWithType:1];
    r300 = [(id)r299 setFrame:CGRectMake((d8 + -34), 0.0, 30, 28)];
    r301 = [UIImage systemImageNamed:@"face.smiling" withConfiguration:r93];
    r302 = [(id)r299 setImage:r301 forState:0];
    r303 = [self chatPreviewPanelMode];
    if (r303 != 2) goto label_0x10577c;
    r304 = [UIColor colorWithRed:r301 green:0 blue:v4 alpha:v5];

label_0x10577c: ;
    r305 = [(id)r299 setTintColor:r304];
    if (r303 != 2) goto label_0x105790;

label_0x105790: ;
    r306 = [(id)r299 addTarget:self action:@selector(handlePreviewEmojiTap) forControlEvents:64];
    r307 = [(id)r266 contentView];
    r308 = [(id)r307 addSubview:r299];
    r309 = [(id)r3 addSubview:r266];
    goto label_0x105ae0;

label_0x1057f0: ;
    r310 = [(id)r299 chatInputMarqueeEnabled];
    if (!(r310 & 1)) goto label_0x105804;
    goto label_0x105810;

label_0x105804: ;
    r311 = [(id)r299 chatInputGlowEnabled];

label_0x105810: ;
    r312 = [(id)r234 setOrbitalRimEnabled:v2];
    r313 = [(id)r234 setFrame:CGRectMake(10, d1, (d1 + -20), d3)];
    r314 = [r246[0xce8] systemImageNamed:@"camera.fill" withConfiguration:r93];
    r315 = [[UIImageView alloc] initWithImage:r314];
    r316 = [(id)r315 setTintColor:r266];
    r317 = [(id)r315 setContentMode:4];
    r318 = [(id)r315 setFrame:CGRectMake(8, 0.0, (d1 + -20), d3)];
    r319 = [(id)r234 contentView];
    r320 = [(id)r319 addSubview:r315];
    r321 = [(id)r234 bounds];
    r322 = [[UILabel alloc] initWithFrame:CGRectMake(-116, 0.0, ((d1 + -20) + -116), d3)];
    r323 = [(id)r322 setText:@"发送消息..."];
    r324 = [r272[0xc20] systemFontOfSize:@"发送消息..." weight:r93];
    r325 = [(id)r322 setFont:r324];
    r326 = [(id)r322 setTextColor:r324];
    r327 = [(id)r234 contentView];
    r328 = [(id)r327 addSubview:r322];
    r329 = [UIButton buttonWithType:1];
    r330 = [(id)r234 bounds];
    r331 = [(id)r329 setFrame:CGRectMake((((d1 + -20) + -116) + -70), 0.0, ((d1 + -20) + -116), d3)];
    r332 = [UIImage systemImageNamed:@"face.smiling" withConfiguration:r93];
    r333 = [(id)r329 setImage:r332 forState:0];
    r334 = [self chatPreviewPanelMode];
    if (r334 != 2) goto label_0x1059ac;
    r335 = [UIColor colorWithRed:r332 green:0 blue:v4 alpha:v5];
    r336 = [(id)r329 setTintColor:r335];
    if (r334 != 2) goto label_0x1059c0;

label_0x1059c0: ;
    r337 = [(id)r329 addTarget:self action:@selector(handlePreviewEmojiTap) forControlEvents:64];
    r338 = [(id)r234 contentView];
    r339 = [(id)r338 addSubview:r329];
    r340 = [UIButton buttonWithType:1];
    r341 = [(id)r234 bounds];
    r342 = [(id)r340 setFrame:CGRectMake((d2 + -38), 0.0, 32, 44)];
    r343 = [self chatPreviewPanelMode];
    r344 = [UIImage systemImageNamed:((r343 == 1) ? @"xmark.circle.fill" : @"plus.circle") withConfiguration:r93];
    r345 = [(id)r340 setImage:r344 forState:0];
    r346 = [self chatPreviewPanelMode];
    if (r346 != 1) goto label_0x105a90;
    r347 = [UIColor colorWithRed:r344 green:0 blue:64 alpha:v5];
    r348 = [(id)r340 setTintColor:r347];
    if (r346 != 1) goto label_0x105aa8;

label_0x105aa8: ;
    r349 = [(id)r340 addTarget:self action:@selector(handlePreviewPlusTap) forControlEvents:64];
    r350 = [(id)r234 contentView];
    r351 = [(id)r350 addSubview:r340];
    r352 = [(id)r3 addSubview:r234];
    r353 = [self chatPreviewPanelMode];
    if (r353 == 1) goto label_0x105b1c;
    r354 = [self chatPreviewPanelMode];
    if (r354 != 2) goto label_0x105bf4;

label_0x105b1c: ;
    if (!r19) goto label_0x105bb8;
    r355 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r356 = [(id)r355 setPrefersClearGlass:(r19 == 2)];
    r357 = [(id)r355 setFrame:CGRectMake(8, 0x610cd0[((r19 == 2) ? 8 : 0)], d2, d3)];
    r358 = [(id)r3 addSubview:r355];
    r359 = [(id)r355 contentView];
    goto label_0x105c4c;
    r360 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0x610cd0[((r19 == 2) ? 8 : 0)], d2, d3)];
    if (!v3) goto label_0x105c04;
    goto label_0x105c14;

label_0x105bf4: ;
    goto label_0x1068a0;

label_0x105c04: ;

label_0x105c14: ;
    r361 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r362 = [(id)r360 setBackgroundColor:r361];
    r363 = [(id)r3 addSubview:r360];
    r364 = DY_SDK_CALL(CGRectGetWidth, r360, r360);
    r365 = [UIButton buttonWithType:1];
    r366 = [(id)r365 setFrame:CGRectMake((d15 + -134), 10, 76, 22)];
    r367 = [self chatPreviewPanelMode];
    r368 = [(id)r365 setTitle:((r367 == 1) ? @"看表情面板" : @"看加号面板") forState:0];
    r369 = [UIFont systemFontOfSize:((r367 == 1) ? @"看表情面板" : @"看加号面板") weight:0];
    r370 = [(id)r365 titleLabel];
    r371 = [(id)r370 setFont:r369];
    r372 = [(id)r365 setTintColor:r16];
    r373 = [UIColor colorWithWhite:r16 alpha:0];
    r374 = [(id)r365 setBackgroundColor:r373];
    r375 = [(id)r365 layer];
    r376 = [(id)r375 setCornerRadius:11];
    r377 = [self chatPreviewPanelMode];
    r378 = [(id)r365 setTag:((r377 != 1) ? 1 : (1 + 1))];
    r379 = [(id)r365 addTarget:self action:@selector(handlePreviewPanelSwitchTap:) forControlEvents:64];
    r380 = [(id)r360 addSubview:r365];
    r381 = [UIButton buttonWithType:1];
    r382 = [(id)r381 setFrame:CGRectMake((d15 + -52), 10, 40, 22)];
    r383 = [(id)r381 setTitle:@"收起" forState:0];
    r384 = [UIFont systemFontOfSize:@"收起" weight:0];
    r385 = [(id)r381 titleLabel];
    r386 = [(id)r385 setFont:r384];
    r387 = [(id)r381 setTintColor:r385];
    r388 = [UIColor colorWithWhite:r385 alpha:0];
    r389 = [(id)r381 setBackgroundColor:r388];
    r390 = [(id)r381 layer];
    r391 = [(id)r390 setCornerRadius:11];
    r392 = [(id)r381 setTag:0];
    r393 = [(id)r381 addTarget:self action:@selector(handlePreviewPanelSwitchTap:) forControlEvents:64];
    r394 = [(id)r360 addSubview:r381];
    r395 = [self chatPreviewPanelMode];
    if (r395 != 1) goto label_0x10617c;
    r396 = [[UILabel alloc] initWithFrame:CGRectMake(14, 11, 140, 20)];
    r397 = [(id)r396 setText:((r19 == 0) ? @"加号面板 · 原生样式" : ((r19 == 2) ? @"加号面板 · 清透液态" : @"加号面板 · 标准液态"))];
    r398 = [UIFont systemFontOfSize:((r19 == 0) ? @"加号面板 · 原生样式" : ((r19 == 2) ? @"加号面板 · 清透液态" : @"加号面板 · 标准液态")) weight:@selector(handlePreviewPanelSwitchTap:)];
    r399 = [(id)r396 setFont:r398];
    r400 = [(id)r396 setTextColor:r385];
    r401 = [(id)r360 addSubview:r396];
    r402 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@selector(handlePreviewPanelSwitchTap:)];
    r403 = [@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]] count];
    if (0 >= r403) goto label_0x106248;
    r404 = [[UIView alloc] initWithFrame:CGRectMake(0.18, 40, 46, 20)];
    r405 = [(id)r404 layer];
    r406 = [(id)r405 setCornerRadius:13];
    r407 = [(id)r404 layer];
    r408 = [(id)r407 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!r19) goto label_0x105fe0;
    r409 = [UIColor clearColor];
    goto label_0x106028;

label_0x105fe0: ;
    if (!v3) goto label_0x106008;
    r410 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x106028;

label_0x106008: ;
    r411 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r412 = [(id)r404 setBackgroundColor:r411];
    if (1) goto label_0x106168;
    if (0) goto label_0x106170;

label_0x106034: ;
    if (!r19) goto label_0x10603c;
    r413 = [@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]] objectAtIndexedSubscript:0];
    r414 = [(id)r413 objectAtIndexedSubscript:0];
    r415 = [UIImage systemImageNamed:r414 withConfiguration:r402];
    r416 = [[UIImageView alloc] initWithImage:r415];
    r417 = [(id)r416 setTintColor:r16];
    r418 = [(id)r416 setContentMode:4];
    r419 = [(id)r404 bounds];
    r420 = [(id)r416 setFrame:CGRectMake(d0, d1, d2, d3)];
    r421 = [(id)r404 addSubview:r416];
    r422 = [(id)r360 addSubview:r404];
    r423 = [[UILabel alloc] initWithFrame:CGRectMake(50, (d13 + 50), d2, 14)];
    r424 = [@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]] objectAtIndexedSubscript:0];
    r425 = [(id)r424 objectAtIndexedSubscript:1];
    r426 = [(id)r423 setText:r425];
    r427 = [(id)r423 setTextAlignment:1];
    r428 = [UIFont systemFontOfSize:1 weight:r402];
    r429 = [(id)r423 setFont:r428];
    r430 = [(id)r423 setTextColor:r428];
    r431 = [(id)r360 addSubview:r423];
    goto label_0x105f48;
    if (!r360) goto label_0x106034;
    if (r19) goto label_0x106038;
    goto label_0x10603c;
    r432 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:r402];
    if (!r19) goto label_0x106254;
    r433 = [[TKKSGlassCardView alloc] initWithCornerRadius:5 tintAlpha:r402];
    r434 = [(id)r433 setPrefersClearGlass:(r19 == 2)];
    r435 = [(id)r433 setCapsuleShape:1];
    r436 = [(id)r433 setFrame:CGRectMake(12, 10, 26, 26)];
    r437 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r432];
    r438 = [[UIImageView alloc] initWithImage:r437];
    r439 = [(id)r438 setTintColor:r16];
    r440 = [(id)r438 setContentMode:4];
    r441 = [(id)r433 bounds];
    r442 = [(id)r438 setFrame:CGRectMake(12, 10, 26, 26)];
    r443 = [(id)r433 contentView];
    r444 = [(id)r443 addSubview:r438];
    goto label_0x1062f4;

label_0x106248: ;
    goto label_0x106878;
    r445 = [[UIView alloc] initWithFrame:CGRectMake(12, 10, 26, 26)];
    r446 = [(id)r445 layer];
    r447 = [(id)r446 setCornerRadius:8];
    r448 = [UIColor colorWithWhite:v2 alpha:v3];
    r449 = [(id)r445 setBackgroundColor:r448];
    r450 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r438];
    r451 = [[UIImageView alloc] initWithImage:r450];
    r452 = [(id)r451 setTintColor:r16];
    r453 = [(id)r451 setContentMode:4];
    r454 = [(id)r445 bounds];
    r455 = [(id)r451 setFrame:CGRectMake(0.22, 0.9, 26, 26)];
    r456 = [(id)r445 addSubview:r451];

label_0x1062f4: ;
    r457 = [@[@[@"photo.on.rectangle", @"相册"], @[@"camera.fill", @"拍摄"], @[@"phone.fill", @"语音通话"], @[@"video.fill", @"视频通话"], @[@"gift.fill", @"红包"], @[@"mappin.and.ellipse", @"位置"], @[@"sparkles", @"合拍"], @[@"doc.fill", @"文件"]] addSubview:r445];
    r458 = [@[@"最近", @"默认", @"收藏"] count];
    if (0 >= r458) goto label_0x106574;
    if (!r19) goto label_0x10641c;
    r459 = [[TKKSGlassCardView alloc] initWithCornerRadius:r445 tintAlpha:v3];
    r460 = [(id)r459 setPrefersClearGlass:(r19 == 2)];
    r461 = [(id)r459 setCapsuleShape:1];
    r462 = [(id)r459 setFrame:CGRectMake(13, 10, 48, 26)];
    r463 = [(id)r459 bounds];
    r464 = [[UILabel alloc] initWithFrame:CGRectMake(13, 10, 48, 26)];
    r465 = [@[@"最近", @"默认", @"收藏"] objectAtIndexedSubscript:0];
    r466 = [(id)r464 setText:r465];
    r467 = [(id)r464 setTextAlignment:1];
    r468 = [UIFont systemFontOfSize:1 weight:v3];
    r469 = [(id)r464 setFont:r468];
    r470 = [(id)r464 setTextColor:r16];
    r471 = [(id)r459 contentView];
    r472 = [(id)r471 addSubview:r464];
    goto label_0x106540;
    r473 = [[UIView alloc] initWithFrame:CGRectMake(11, 10, 48, 26)];
    r474 = [(id)r473 layer];
    r475 = [(id)r474 setCornerRadius:8];
    if (0 != 1) goto label_0x106484;
    if (!v3) goto label_0x1064a0;
    r476 = [UIColor colorWithWhite:r464 alpha:v3];
    goto label_0x1064bc;

label_0x106484: ;
    r477 = [(id)v0 clearColor];
    goto label_0x1064bc;
    r478 = [(id)r477 colorWithWhite:r477 alpha:v3];
    r479 = [(id)r473 setBackgroundColor:r478];
    if (0 != 1) goto label_0x106560;
    if (1) goto label_0x106568;

label_0x1064cc: ;
    if (!0) goto label_0x1064d4;
    r480 = [(id)r473 bounds];
    r481 = [[UILabel alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r482 = [@[@"最近", @"默认", @"收藏"] objectAtIndexedSubscript:0];
    r483 = [(id)r481 setText:r482];
    r484 = [(id)r481 setTextAlignment:1];
    r485 = [UIFont systemFontOfSize:1 weight:v3];
    r486 = [(id)r481 setFont:r485];
    r487 = [(id)r481 setTextColor:r16];
    r488 = [(id)r473 addSubview:r481];

label_0x106540: ;
    r489 = [(id)r360 addSubview:r473];
    goto label_0x10634c;
    if (!r481) goto label_0x1064cc;
    if (r485) goto label_0x1064d0;
    goto label_0x1064d4;

label_0x106574: ;
    r490 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r491 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r492 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r493 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r494 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r495 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r496 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r497 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r498 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r499 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r500 = [NSArray arrayWithObjects:&local_0x230 count:10];
    r501 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:10];
    r502 = [@[@"face.smiling", @"heart.fill", @"hand.thumbsup.fill", @"flame.fill", @"sparkles", @"star.fill", @"sun.max.fill", @"moon.stars.fill", @"bolt.fill", @"hands.clap.fill"] count];
    if (0 >= r502) goto label_0x10686c;
    r503 = [@[@"face.smiling", @"heart.fill", @"hand.thumbsup.fill", @"flame.fill", @"sparkles", @"star.fill", @"sun.max.fill", @"moon.stars.fill", @"bolt.fill", @"hands.clap.fill"] objectAtIndexedSubscript:0];
    r504 = [UIImage systemImageNamed:r503 withConfiguration:r501];
    r505 = [[UIImageView alloc] initWithImage:r504];
    r506 = [(id)r500 objectAtIndexedSubscript:0];
    r507 = [(id)r505 setTintColor:r506];
    r508 = [(id)r505 setContentMode:4];
    r509 = [(id)r505 setFrame:CGRectMake(24, 5, 48, 54)];
    r510 = [(id)r360 addSubview:r505];
    goto label_0x1067a8;
    r511 = DY_SDK_CALL(CGRectGetMaxY, r432, r505, r501);

label_0x1068a0: ;
    r512 = [(id)r3 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if (!v4) goto label_0x1068c4;
    *v4 = d8;
    if ((*stack_chk_guard) != v4) goto label_0x106908;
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
    r1 = [TKKSConfig shared];
    r2 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, safeTop, 820)];
    r3 = [UIColor clearColor];
    r4 = [(id)r2 setBackgroundColor:r3];
    r5 = [[TKKSProfileSnapshot alloc] init];
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 dictionaryForKey:@"tkks.profile.cachedSnap.v1"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"tkks.profile.cachedSnap.v1", refW);
    if (!(r9 & 1)) goto label_0x106a84;
    r10 = [(id)r7 objectForKeyedSubscript:@"nickname"];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"nickname", refW);
    if (!(r12 & 1)) goto label_0x106a80;
    r13 = [(id)r7 objectForKeyedSubscript:@"nickname"];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x106a84;
    r15 = [(id)r7 objectForKeyedSubscript:@"nickname"];
    r16 = [(id)r5 setNickname:r15];
    r17 = [(id)r7 objectForKeyedSubscript:@"douyinID"];
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"douyinID", refW);
    if (!(r19 & 1)) goto label_0x1087cc;
    r20 = [(id)r7 objectForKeyedSubscript:@"douyinID"];
    goto label_0x1087d4;
    r21 = [@[@"AWEUserService", @"AWEAccountManager"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x3e0 count:16];
    if (!r21) goto label_0x106bd8;

label_0x106abc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x106adc;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager"]);

label_0x106adc: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x106bb4;
    r23 = [@[@"sharedService", @"sharedInstance", @"sharedManager"] countByEnumeratingWithState:&local_0x180 objects:&local_0x360 count:16];
    if (!r23) goto label_0x106bb4;

label_0x106b0c: ;

label_0x106b10: ;
    if ((*v8) == (*v8)) goto label_0x106b20;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager"]);

label_0x106b20: ;
    r25 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r25);
    if (!(r26 & 1)) goto label_0x106b7c;
    r27 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r25, v2);
    if (!r27) goto label_0x106b78;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", r25);
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, r27, r28);
    if (!(r29 & 1)) goto label_0x106b78;
    r30 = objc_msgSend(r27, r28, v2);
    if (r30) goto label_0x106be0;
    if ((0 + 1) < r23) goto label_0x106b10;
    goto label_0x106ba4;
    goto label_0x106b90;
    goto label_0x106b90;

label_0x106b90: ;
    if (w1 != 1) goto label_0x108b70;
    r31 = DY_SDK_CALL(objc_begin_catch);
    r32 = DY_SDK_CALL(objc_end_catch, r31);
    goto label_0x106b7c;
    r33 = [@[@"sharedService", @"sharedInstance", @"sharedManager"] countByEnumeratingWithState:&local_0x180 objects:&local_0x360 count:16];
    if (r33) goto label_0x106b0c;
    if ((0 + 1) < r21) goto label_0x106ac0;
    r34 = [@[@"AWEUserService", @"AWEAccountManager"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x3e0 count:16];
    if (r34) goto label_0x106abc;

label_0x106bd8: ;
    goto label_0x106be4;

label_0x106be4: ;
    r35 = hook_or_fn_0x114608(0, @[@"nickname"]);
    r36 = hook_or_fn_0x114608(0, @[@"customID", @"uniqueID", @"shortID"]);
    r37 = hook_or_fn_0x114608(0, @[@"signature"]);
    r38 = [(id)r35 length];
    r39 = [(id)r5 setNickname:((r38 == 0) ? @"我的主页" : r35)];
    r40 = [(id)r36 length];
    r41 = [(id)r5 setDouyinID:((r40 == 0) ? @"" : r36)];
    r42 = [(id)r37 length];
    r43 = [(id)r5 setSignature:((r42 == 0) ? @"" : r37)];
    r44 = [(id)r5 setSignatureLinks:NSDictionary0__struct];
    r45 = hook_or_fn_0x114608(0, @[@"ipLocation", @"city", @"province"], NSDictionary0__struct);
    r46 = [(id)r5 setLocationText:r45];
    r47 = [(id)r5 setPraiseText:@"0"];
    r48 = [(id)r5 setMutualText:@"0"];
    r49 = [(id)r5 setFollowingText:@"0"];
    r50 = [(id)r5 setFollowerText:@"0"];
    r51 = [(id)r1 profileBackgroundMode];
    if (r51 != 1) goto label_0x106ecc;
    r52 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 320)];
    r53 = [(id)r52 setClipsToBounds:1];
    r54 = CAGradientLayer.layer;
    r55 = [(id)r52 bounds];
    r56 = [(id)r54 setFrame:CGRectMake(0.0, 0.0, d2, 320)];
    r57 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r58 = [(id)r57 CGColor];
    r59 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r60 = [(id)r59 CGColor];
    r61 = [UIColor clearColor];
    r62 = [(id)r61 CGColor];
    r63 = [NSArray arrayWithObjects:&local_0x348 count:3];
    r64 = [(id)r54 setColors:r63];
    r65 = [(id)r54 setStartPoint:r63];
    r66 = [(id)r54 setEndPoint:r63];
    r67 = [(id)r52 layer];
    r68 = [(id)r67 addSublayer:r54];
    r69 = [(id)r5 coverURL];
    r70 = [(id)r69 length];
    if (!r70) goto label_0x106ebc;
    r71 = [(id)r52 bounds];
    r72 = [[UIImageView alloc] initWithFrame:CGRectMake(0.85, 1, 0.92, 0.2)];
    r73 = [(id)r72 setContentMode:2];
    r74 = [(id)r72 setAlpha:0.55];
    r75 = [(id)r52 addSubview:r72];
    r76 = [TKKSImageLoader shared];
    r77 = [(id)r5 coverURL];
    r78 = [(id)r76 loadURL:r77 placeholder:0 title:@"" intoImageView:r72];

label_0x106ebc: ;
    r79 = [(id)r2 addSubview:r52];

label_0x106ecc: ;
    if (!(refW & 1)) goto label_0x106f40;
    r80 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r81 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x106f78;

label_0x106f40: ;
    r82 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r83 = [UIColor colorWithWhite:v2 alpha:v3];
    r84 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r85 = [UIImage systemImageNamed:@"tshirt" withConfiguration:r84];
    r86 = hook_or_fn_0x114504(r85, r82, 0, r84);
    r87 = [(id)r2 addSubview:r86];
    r88 = [[TKKSGlassCardView alloc] initWithCornerRadius:r86 tintAlpha:r84];
    r89 = [(id)r88 setCapsuleShape:1];
    r90 = [(id)r88 setFrame:CGRectMake(58, 12, 92, 36)];
    r91 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:r84];
    r92 = [UIImage systemImageNamed:@"person.badge.plus" withConfiguration:r91];
    r93 = [(id)r92 imageWithRenderingMode:2];
    r94 = [[UIImageView alloc] initWithImage:r93];
    r95 = [(id)r94 setTintColor:r82];
    r96 = [(id)r94 setContentMode:1];
    r97 = [(id)r94 setFrame:CGRectMake(11, 10, 16, 16)];
    r98 = [(id)r88 contentView];
    r99 = [(id)r98 addSubview:r94];
    r100 = [[UILabel alloc] initWithFrame:CGRectMake(31, 0.0, 54, 36)];
    r101 = [(id)r100 setText:@"添加好友"];
    r102 = [UIFont systemFontOfSize:@"添加好友" weight:r91];
    r103 = [(id)r100 setFont:r102];
    r104 = [(id)r100 setTextColor:r82];
    r105 = [(id)r88 contentView];
    r106 = [(id)r105 addSubview:r100];
    r107 = [(id)r2 addSubview:r88];
    r108 = [UIImage systemImageNamed:@"line.3.horizontal" withConfiguration:r84];
    r109 = hook_or_fn_0x114504(r108, r82, 0, r84);
    r110 = [(id)r2 addSubview:r109];
    r111 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r84];
    r112 = hook_or_fn_0x114504(r111, r82, 0, r84);
    r113 = [(id)r2 addSubview:r112];
    r114 = [[TKKSGlassCardView alloc] initWithCornerRadius:r112 tintAlpha:r84];
    r115 = [(id)r114 setCapsuleShape:1];
    r116 = [(id)r112 frame];
    r117 = DY_SDK_CALL(CGRectGetMinX, r116, r82, 1, r84);
    r118 = [(id)r114 setFrame:CGRectMake(((18 + -8) + -92), 12, 92, 36)];
    r119 = [[UILabel alloc] initWithFrame:CGRectMake(11, 0.0, 42, 36)];
    r120 = [(id)r119 setText:@"新访客"];
    r121 = [UIFont systemFontOfSize:@"新访客" weight:r84];
    r122 = [(id)r119 setFont:r121];
    r123 = [(id)r119 setTextColor:r82];
    r124 = [(id)r114 contentView];
    r125 = [(id)r124 addSubview:r119];
    r126 = [[UILabel alloc] initWithFrame:CGRectMake(54, 9, 29, 18)];
    r127 = [(id)r126 setText:@"99+"];
    r128 = [(id)r126 setTextAlignment:1];
    r129 = [UIFont systemFontOfSize:1 weight:r84];
    r130 = [(id)r126 setFont:r129];
    r131 = [UIColor whiteColor];
    r132 = [(id)r126 setTextColor:r131];
    r133 = [UIColor colorWithWhite:r131 alpha:r84];
    r134 = [(id)r126 setBackgroundColor:r133];
    r135 = [(id)r126 layer];
    r136 = [(id)r135 setCornerRadius:9];
    r137 = [(id)r126 setClipsToBounds:1];
    r138 = [(id)r114 contentView];
    r139 = [(id)r138 addSubview:r126];
    r140 = [(id)r2 addSubview:r114];
    r141 = [[TKKSProfileEditorialHeaderView alloc] initWithFrame:CGRectMake(0.0, 0.0, 29, 420)];
    r142 = [(id)r141 setProfileMode:buildFullProfilePagePreviewForMode];
    r143 = [(id)r141 setVisibleComponents:127];
    r144 = [(id)r143 applySnapshot:127];
    r145 = [(id)r141 setLightBackdrop:refW];
    r146 = [(id)r141 preferredHeightForWidth:refW safeAreaTop:r84];
    r147 = [(id)r141 setFrame:CGRectMake(0.0, 0.0, 29, 420)];
    r148 = [(id)r141 setNeedsLayout];
    r149 = [(id)r141 layoutIfNeeded];
    r150 = [(id)r2 insertSubview:r141 belowSubview:r86];
    r151 = [(id)r1 profilePurifyEnabled];
    if ((r151 & 1)) goto label_0x107588;
    r152 = [[TKKSGlassCardView alloc] initWithCornerRadius:r141 tintAlpha:r86];
    r153 = [(id)r152 setFrame:CGRectMake(14, 0.15, (0.15 + -28), 36)];
    r154 = [@[@"抖音商城", @"我的订单", @"常访问", @"全部功能"] countByEnumeratingWithState:&local_0x140 objects:&local_0x2c8 count:16];
    if (!r154) goto label_0x107574;

label_0x1074d0: ;

label_0x1074d4: ;
    if ((*v8) == (*0xc046000000000000)) goto label_0x1074e4;
    r155 = DY_SDK_CALL(objc_enumerationMutation, @[@"抖音商城", @"我的订单", @"常访问", @"全部功能"]);

label_0x1074e4: ;
    r156 = [[UILabel alloc] initWithFrame:CGRectMake(d0, 0.0, d2, 36)];
    r157 = [(id)r156 setText:v8[0]];
    r158 = [(id)r156 setTextAlignment:1];
    r159 = [UIFont systemFontOfSize:1 weight:v3];
    r160 = [(id)r156 setFont:r159];
    r161 = [(id)r156 setTextColor:r83];
    r162 = [(id)r152 contentView];
    r163 = [(id)r162 addSubview:r156];
    if ((0 + 1) < r154) goto label_0x1074d4;
    r164 = [@[@"抖音商城", @"我的订单", @"常访问", @"全部功能"] countByEnumeratingWithState:&local_0x140 objects:&local_0x2c8 count:16];
    if (r164) goto label_0x1074d0;

label_0x107574: ;
    r165 = [(id)r2 addSubview:r152];

label_0x107588: ;
    r166 = [@[@"作品", @"日常", @"推荐", @"收藏", @"喜欢"] count];
    if (0 >= r166) goto label_0x107834;
    if (!0) goto label_0x107688;
    r167 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r168 = [(id)r167 setCapsuleShape:1];
    r169 = [(id)r167 setFrame:CGRectMake(16, d1, 54, 32)];
    r170 = [(id)r167 bounds];
    r171 = [[UILabel alloc] initWithFrame:CGRectMake(16, d1, 54, 32)];
    r172 = [@[@"作品", @"日常", @"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:0];
    r173 = [(id)r171 setText:r172];
    r174 = [(id)r171 setTextAlignment:1];
    r175 = [UIFont systemFontOfSize:1 weight:v3];
    r176 = [(id)r171 setFont:r175];
    r177 = [(id)r171 setTextColor:r82];
    r178 = [(id)r167 contentView];
    r179 = [(id)r178 addSubview:r171];
    goto label_0x107814;
    r180 = [[UIView alloc] initWithFrame:CGRectMake(13, d1, 54, 32)];
    if (!refW) goto label_0x1076c0;
    r181 = [UIColor whiteColor];
    goto label_0x1076d4;

label_0x1076c0: ;
    r182 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x1076d4: ;
    r183 = [(id)r180 setBackgroundColor:v0];
    r184 = [(id)r180 layer];
    r185 = [(id)r184 setCornerRadius:16];
    r186 = [UIColor blackColor];
    r187 = [(id)r186 CGColor];
    r188 = [(id)r180 layer];
    r189 = [(id)r188 setShadowColor:r187];
    r190 = [(id)r180 layer];
    r191 = [(id)r190 setShadowOpacity:r187];
    r192 = [(id)r180 layer];
    r193 = [(id)r192 setShadowRadius:r187];
    r194 = [(id)r180 layer];
    r195 = [(id)r194 setShadowOffset:r187];
    r196 = [(id)r180 bounds];
    r197 = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 1, d2, d3)];
    r198 = [@[@"作品", @"日常", @"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:0];
    r199 = [(id)r197 setText:r198];
    r200 = [(id)r197 setTextAlignment:1];
    r201 = [UIFont systemFontOfSize:1 weight:v3];
    r202 = [(id)r197 setFont:r201];
    r203 = [UIColor colorWithRed:r201 green:v3 blue:v4 alpha:v5];
    r204 = [(id)r197 setTextColor:r203];
    r205 = [(id)r180 addSubview:r197];

label_0x107814: ;
    r206 = [(id)r2 addSubview:r180];
    goto label_0x1075d4;
    r207 = NSUserDefaults.standardUserDefaults;
    r208 = [(id)r207 boolForKey:@"DYInsProfileHideMixBar"];
    if ((r208 & 1)) goto label_0x107b18;
    r209 = [[UIView alloc] initWithFrame:CGRectMake(14, d1, (d1 + -28), 44)];
    r210 = [UIColor clearColor];
    r211 = [(id)r209 setBackgroundColor:r210];
    r212 = [[UIView alloc] initWithFrame:CGRectMake(2, 5, 34, 44)];
    if (!refW) goto label_0x1078f0;
    r213 = [UIColor colorWithRed:r210 green:v3 blue:v4 alpha:v5];
    goto label_0x107908;

label_0x1078f0: ;
    r214 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x107908: ;
    r215 = [(id)r212 setBackgroundColor:v0];
    r216 = [(id)r212 layer];
    r217 = [(id)r216 setCornerRadius:8];
    r218 = [(id)r212 layer];
    r219 = [(id)r218 setBorderWidth:1];
    r220 = [UIColor colorWithWhite:v0 alpha:v3];
    r221 = [(id)r220 CGColor];
    r222 = [(id)r212 layer];
    r223 = [(id)r222 setBorderColor:r221];
    r224 = [(id)r212 setClipsToBounds:1];
    r225 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r226 = [UIImage systemImageNamed:@"lock.fill" withConfiguration:r225];
    r227 = [(id)r226 imageWithRenderingMode:2];
    r228 = [[UIImageView alloc] initWithImage:r227];
    r229 = [UIColor whiteColor];
    r230 = [(id)r228 setTintColor:r229];
    r231 = [(id)r228 setContentMode:1];
    r232 = [(id)r228 setFrame:CGRectMake(9, 9, 16, 16)];
    r233 = [(id)r212 addSubview:r228];
    r234 = [(id)r209 addSubview:r212];
    r235 = [[UILabel alloc] initWithFrame:CGRectMake(44, 0.0, 160, 16)];
    r236 = [(id)r235 setText:@"私密作品"];
    r237 = [UIFont systemFontOfSize:@"私密作品" weight:r225];
    r238 = [(id)r235 setFont:r237];
    r239 = [(id)r235 setTextColor:r82];
    r240 = [(id)r209 addSubview:r235];
    r241 = [(id)r209 bounds];
    r242 = [[UILabel alloc] initWithFrame:CGRectMake((160 + -66), 0.0, 62, 44)];
    r243 = [(id)r242 setText:@"80 ›"];
    r244 = [(id)r242 setTextAlignment:2];
    r245 = [UIFont systemFontOfSize:2 weight:r225];
    r246 = [(id)r242 setFont:r245];
    r247 = [(id)r242 setTextColor:r83];
    r248 = [(id)r209 addSubview:r242];
    r249 = [(id)r2 addSubview:r209];

label_0x107b18: ;
    r250 = [(id)r1 profileGridGlassEnabled];
    r251 = [(id)r1 profileGridGlowEnabled];
    r252 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r253 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r254 = [NSArray arrayWithObjects:&local_0x288 count:2];
    r255 = [UIColor colorWithRed:&local_0x288 green:2 blue:v4 alpha:v5];
    r256 = [UIColor colorWithRed:&local_0x288 green:2 blue:v4 alpha:v5];
    r257 = [NSArray arrayWithObjects:&local_0x278 count:2];
    r258 = [UIColor colorWithRed:&local_0x278 green:2 blue:v4 alpha:v5];
    r259 = [UIColor colorWithRed:&local_0x278 green:2 blue:v4 alpha:v5];
    r260 = [NSArray arrayWithObjects:&local_0x268 count:2];
    r261 = [UIColor colorWithRed:&local_0x268 green:2 blue:v4 alpha:v5];
    r262 = [UIColor colorWithRed:&local_0x268 green:2 blue:v4 alpha:v5];
    r263 = [NSArray arrayWithObjects:&local_0x258 count:2];
    r264 = [UIColor colorWithRed:&local_0x258 green:2 blue:v4 alpha:v5];
    r265 = [UIColor colorWithRed:&local_0x258 green:2 blue:v4 alpha:v5];
    r266 = [NSArray arrayWithObjects:&local_0x248 count:2];
    r267 = [UIColor colorWithRed:&local_0x248 green:2 blue:v4 alpha:v5];
    r268 = [UIColor colorWithRed:&local_0x248 green:2 blue:v4 alpha:v5];
    r269 = [NSArray arrayWithObjects:&local_0x238 count:2];
    r270 = [NSArray arrayWithObjects:&local_0x298 count:6];

label_0x107f9c: ;
    if (v9 == 6) goto label_0x108580;
    if (!r250) goto label_0x108038;
    r271 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r272 = [(id)r271 setOrbitalRimEnabled:r251];
    r273 = [(id)r271 setFrame:CGRectMake(14, 1, d2, d3)];
    r274 = [(id)r2 addSubview:r271];
    r275 = [(id)r271 contentView];
    goto label_0x1080e8;
    r276 = [[UIView alloc] initWithFrame:CGRectMake(14, 1, d2, d3)];
    r277 = [(id)r276 layer];
    r278 = [(id)r277 setCornerRadius:10];
    r279 = [(id)r276 setClipsToBounds:1];
    if (!r251) goto label_0x1080e0;
    r280 = [(id)r276 layer];
    r281 = [(id)r280 setBorderWidth:10];
    r282 = [UIColor colorWithWhite:1 alpha:v3];
    r283 = [(id)r282 CGColor];
    r284 = [(id)r276 layer];
    r285 = [(id)r284 setBorderColor:r283];

label_0x1080e0: ;
    r286 = [(id)v0 addSubview:v2];
    r287 = [(id)r276 bounds];
    if (!r250) goto label_0x108114;
    r288 = DY_SDK_CALL(CGRectInset, r287);
    r289 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r290 = [(id)r289 layer];
    r291 = [(id)r290 setCornerRadius:d0];
    r292 = [(id)r289 setClipsToBounds:1];
    r293 = CAGradientLayer.layer;
    r294 = [(id)r289 bounds];
    r295 = [(id)r293 setFrame:CGRectMake(d0, d1, d2, d3)];
    r296 = [(id)r270 objectAtIndexedSubscript:v9];
    r297 = [(id)r296 objectAtIndexedSubscript:0];
    r298 = [(id)r297 CGColor];
    r299 = [(id)r270 objectAtIndexedSubscript:v9];
    r300 = [(id)r299 objectAtIndexedSubscript:1];
    r301 = [(id)r300 CGColor];
    r302 = [NSArray arrayWithObjects:&local_0x228 count:2];
    r303 = [(id)r293 setColors:r302];
    r304 = [(id)r293 setStartPoint:r302];
    r305 = [(id)r293 setEndPoint:r302];
    r306 = [(id)r289 layer];
    r307 = [(id)r306 addSublayer:r293];
    r308 = CAGradientLayer.layer;
    r309 = [(id)r289 bounds];
    r310 = [(id)r289 bounds];
    r311 = [(id)r289 bounds];
    r312 = [(id)r308 setFrame:CGRectMake(0.0, (d14 * d2), d2, (d3 * d0))];
    r313 = [UIColor clearColor];
    r314 = [(id)r313 CGColor];
    r315 = [UIColor colorWithWhite:r293 alpha:2];
    r316 = [(id)r315 CGColor];
    r317 = [NSArray arrayWithObjects:&local_0x218 count:2];
    r318 = [(id)r308 setColors:r317];
    r319 = [(id)r289 layer];
    r320 = [(id)r319 addSublayer:r308];
    if ((v9 & 1)) goto label_0x1083a4;
    r321 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:2];
    r322 = [UIImage systemImageNamed:@"square.on.square" withConfiguration:r321];
    r323 = [(id)r322 imageWithRenderingMode:2];
    r324 = [[UIImageView alloc] initWithImage:r323];
    r325 = [UIColor colorWithWhite:r323 alpha:r321];
    r326 = [(id)r324 setTintColor:r325];
    r327 = [(id)r289 bounds];
    r328 = [(id)r324 setFrame:CGRectMake((d2 + -20), 7, 13, 13)];
    r329 = [(id)r289 addSubview:r324];
    r330 = [(id)r289 bounds];
    r331 = [(id)r289 bounds];
    r332 = [@[@"上海", @"杭州", @"苏州", @"厦门", @"成都", @"青岛"] objectAtIndexedSubscript:v9];
    r333 = [NSString stringWithFormat:@"◎ %@"];
    r334 = [@[@"2026-11-18", @"2026-11-05", @"2026-10-21", @"2026-10-08", @"2026-09-29", @"2026-09-14"] objectAtIndexedSubscript:v9];
    r335 = [@[@"7.0万", @"19.5万", @"3.2万", @"8842", @"1.6万", @"4.9万"] objectAtIndexedSubscript:v9];
    r336 = [NSString stringWithFormat:@"▷ %@"];
    r337 = [NSArray arrayWithObjects:&local_0x200 count:3];

label_0x1084a0: ;
    if (0 == 3) goto label_0x108558;
    r338 = [[UILabel alloc] initWithFrame:CGRectMake(6, d1, d2, 12)];
    r339 = [(id)r337 objectAtIndexedSubscript:0];
    r340 = [(id)r338 setText:r339];
    r341 = [UIFont systemFontOfSize:r339 weight:v3];
    r342 = [(id)r338 setFont:r341];
    r343 = [UIColor colorWithWhite:r341 alpha:v3];
    r344 = [(id)r338 setTextColor:r343];
    r345 = [(id)r289 addSubview:r338];
    goto label_0x1084a0;

label_0x108558: ;
    r346 = [(id)r276 addSubview:r289];
    goto label_0x107f9c;
    r347 = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 16, d2, 20)];
    r348 = [(id)r347 setText:@"暂时没有更多了"];
    r349 = [(id)r347 setTextAlignment:1];
    r350 = [UIFont systemFontOfSize:1 weight:v3];
    r351 = [(id)r347 setFont:r350];
    r352 = [(id)r347 setTextColor:r83];
    r353 = [(id)r2 addSubview:r347];
    r354 = [[TKKSGlassCardView alloc] initWithCornerRadius:r347 tintAlpha:v3];
    r355 = [(id)r354 setCapsuleShape:1];
    r356 = [(id)r354 setFrame:CGRectMake(-12, ((16 + (2 + 16)) + -12), 72, 34)];
    r357 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r358 = [UIImage systemImageNamed:@"square.grid.2x2" withConfiguration:r357];
    r359 = [(id)r358 imageWithRenderingMode:2];
    r360 = [[UIImageView alloc] initWithImage:r359];
    r361 = [(id)r360 setTintColor:r82];
    r362 = [(id)r360 setFrame:CGRectMake(12, 10, 14, 14)];
    r363 = [(id)r354 contentView];
    r364 = [(id)r363 addSubview:r360];
    r365 = [[UILabel alloc] initWithFrame:CGRectMake(30, 0.0, 34, 14)];
    r366 = [(id)r365 setText:@"功能"];
    r367 = [UIFont systemFontOfSize:@"功能" weight:r357];
    r368 = [(id)r365 setFont:r367];
    r369 = [(id)r365 setTextColor:r82];
    r370 = [(id)r354 contentView];
    r371 = [(id)r370 addSubview:r365];
    r372 = [(id)r2 addSubview:r354];
    r373 = [(id)r2 setFrame:CGRectMake(0.0, 0.0, 34, 14)];
    if (!safeTop) goto label_0x108764;
    *safeTop = ((16 + (2 + 16)) + 36);
    if ((*stack_chk_guard) != safeTop) goto label_0x108b6c;
    return r2;

label_0x1087cc: ;
    r374 = [(id)r5 setDouyinID:@""];
    if (!(r360 & 1)) goto label_0x1087e4;
    r375 = [(id)r83 objectForKeyedSubscript:@"signature"];
    r376 = [NSString class];
    r377 = DY_SDK_CALL(objc_opt_isKindOfClass, r375, r376, @"signature");
    if (!(r377 & 1)) goto label_0x108830;
    r378 = [(id)r83 objectForKeyedSubscript:@"signature"];
    goto label_0x108838;

label_0x108830: ;
    r379 = [(id)r5 setSignature:@""];
    if (!(r377 & 1)) goto label_0x108848;
    r380 = [(id)r83 objectForKeyedSubscript:@"locationText"];
    r381 = [NSString class];
    r382 = DY_SDK_CALL(objc_opt_isKindOfClass, r380, r381, @"locationText");
    if (!(r382 & 1)) goto label_0x108894;
    r383 = [(id)r83 objectForKeyedSubscript:@"locationText"];
    goto label_0x10889c;

label_0x108894: ;
    r384 = [(id)r5 setLocationText:@""];
    if (!(r382 & 1)) goto label_0x1088ac;
    r385 = [(id)r83 objectForKeyedSubscript:@"avatarURL"];
    r386 = [NSString class];
    r387 = DY_SDK_CALL(objc_opt_isKindOfClass, r385, r386, @"avatarURL");
    if (!(r387 & 1)) goto label_0x1088f8;
    r388 = [(id)r83 objectForKeyedSubscript:@"avatarURL"];
    goto label_0x1088fc;

label_0x1088f8: ;
    r389 = [(id)r5 setAvatarURL:0];
    if (!(r387 & 1)) goto label_0x10890c;
    r390 = [(id)r83 objectForKeyedSubscript:@"coverURL"];
    r391 = [NSString class];
    r392 = DY_SDK_CALL(objc_opt_isKindOfClass, r390, r391, @"coverURL");
    if (!(r392 & 1)) goto label_0x108958;
    r393 = [(id)r83 objectForKeyedSubscript:@"coverURL"];
    goto label_0x10895c;

label_0x108958: ;
    r394 = [(id)r5 setCoverURL:0];
    if (!(r392 & 1)) goto label_0x10896c;
    r395 = [(id)r83 objectForKeyedSubscript:@"praiseText"];
    r396 = [NSString class];
    r397 = DY_SDK_CALL(objc_opt_isKindOfClass, r395, r396, @"praiseText");
    if (!(r397 & 1)) goto label_0x1089b8;
    r398 = [(id)r83 objectForKeyedSubscript:@"praiseText"];
    goto label_0x1089bc;
    r399 = [(id)r5 setPraiseText:@"0"];
    if (!(r397 & 1)) goto label_0x1089cc;
    r400 = [(id)r83 objectForKeyedSubscript:@"mutualText"];
    r401 = [NSString class];
    r402 = DY_SDK_CALL(objc_opt_isKindOfClass, r400, r401, @"mutualText");
    if (!(r402 & 1)) goto label_0x108a18;
    r403 = [(id)r83 objectForKeyedSubscript:@"mutualText"];
    goto label_0x108a1c;
    r404 = [(id)r5 setMutualText:@"0"];
    if (!(r402 & 1)) goto label_0x108a2c;
    r405 = [(id)r83 objectForKeyedSubscript:@"followingText"];
    r406 = [NSString class];
    r407 = DY_SDK_CALL(objc_opt_isKindOfClass, r405, r406, @"followingText");
    if (!(r407 & 1)) goto label_0x108a78;
    r408 = [(id)r83 objectForKeyedSubscript:@"followingText"];
    goto label_0x108a7c;
    r409 = [(id)r5 setFollowingText:@"0"];
    if (!(r407 & 1)) goto label_0x108a8c;
    r410 = [(id)r83 objectForKeyedSubscript:@"followerText"];
    r411 = [NSString class];
    r412 = DY_SDK_CALL(objc_opt_isKindOfClass, r410, r411, @"followerText");
    if (!(r412 & 1)) goto label_0x108ad8;
    r413 = [(id)r83 objectForKeyedSubscript:@"followerText"];
    goto label_0x108adc;
    r414 = [(id)r5 setFollowerText:@"0"];
    if (!(r412 & 1)) goto label_0x108aec;
    r415 = [(id)r83 objectForKeyedSubscript:@"visitorCount"];
    r416 = DY_SDK_CALL(objc_opt_respondsToSelector, r415, @selector(integerValue), @"visitorCount");
    if (!(r416 & 1)) goto label_0x108b44;
    r417 = [(id)r83 objectForKeyedSubscript:@"visitorCount"];
    r418 = [(id)r417 integerValue];
    goto label_0x108b48;

label_0x108b44: ;

label_0x108b48: ;
    r419 = [(id)r5 setVisitorCount:v2];
    if (!(r416 & 1)) goto label_0x108b58;
    r420 = [(id)r5 setSignatureLinks:NSDictionary0__struct];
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
    r1 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, safeTop, 820)];
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    if (!(refW & 1)) goto label_0x108c20;
    r4 = [UIColor colorWithRed:r2 green:refW blue:safeTop alpha:isLight];
    goto label_0x108c38;

label_0x108c20: ;
    r5 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x108c38: ;
    r6 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r7 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r6];
    r8 = hook_or_fn_0x114504(r7, v0, 0, r6);
    r9 = [(id)r1 addSubview:r8];
    r10 = [UIImage systemImageNamed:@"ellipsis" withConfiguration:r6];
    r11 = hook_or_fn_0x114504(r10, v0, 0, r6);
    r12 = [(id)r1 addSubview:r11];
    r13 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r6];
    r14 = hook_or_fn_0x114504(r13, v0, 0, r6);
    r15 = [(id)r1 addSubview:r14];
    r16 = [[TKKSUserDetailHeaderView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 440)];
    r17 = [(id)r16 setDetailStyle:((((*stack_chk_guard) < 2) ? (*stack_chk_guard) : 2) + 1)];
    r18 = [[TKKSUserDetailSnapshot alloc] init];
    r19 = [(id)r18 setUserID:@"preview_uid"];
    r20 = [(id)r18 setNickname:@"星河旅人"];
    r21 = [(id)r18 setDouyinID:@"dyins_2026"];
    r22 = [(id)r18 setSignature:@"用镜头收藏沿途风景 · 分享日常片段"];
    r23 = [(id)r18 setSignatureLinks:NSDictionary0__struct];
    r24 = [TKKSConfig shared];
    r25 = [(id)r24 namedImageForKey:@"profile_self_avatar"];
    r26 = [(id)r18 setAvatarImage:r25];
    r27 = [(id)r18 setTags:@[@"IP：北京", @"摄影"]];
    r28 = [(id)r18 setPraiseText:@"12.4万"];
    r29 = [(id)r18 setFollowingText:@"128"];
    r30 = [(id)r18 setFollowerText:@"3.6万"];
    r31 = [(id)r18 setFollowStatus:0];
    r32 = [(id)r18 setFollowButtonTitle:@"关注"];
    r33 = [(id)r18 setCanShowMessageButton:1];
    r34 = [(id)r18 setCanShowRecommendButton:1];
    r35 = [(id)r16 applySnapshot:r18];
    r36 = [(id)r16 setLightBackdrop:refW];
    r37 = [(id)r16 preferredHeightForWidth:refW safeAreaTop:r6];
    r38 = [(id)r16 setFrame:CGRectMake(0.0, 0.0, d2, 440)];
    r39 = [(id)r16 setNeedsLayout];
    r40 = [(id)r16 layoutIfNeeded];
    r41 = [(id)r1 insertSubview:r16 belowSubview:r8];
    r42 = [[TKKSGlassCardView alloc] initWithCornerRadius:r16 tintAlpha:r8];
    r43 = [(id)r42 setCapsuleShape:1];
    r44 = [(id)r42 setFrame:CGRectMake(14, 0.0, 82, 32)];
    r45 = [(id)r42 bounds];
    r46 = [[UILabel alloc] initWithFrame:CGRectMake(14, 0.0, 82, 32)];
    r47 = [(id)r46 setText:@"作品 138"];
    r48 = [(id)r46 setTextAlignment:1];
    r49 = [UIFont systemFontOfSize:1 weight:r8];
    r50 = [(id)r46 setFont:r49];
    r51 = [(id)r46 setTextColor:v0];
    r52 = [(id)r42 contentView];
    r53 = [(id)r52 addSubview:r46];
    r54 = [(id)r1 addSubview:r42];
    r55 = [UIColor colorWithRed:r42 green:r8 blue:v4 alpha:v5];
    r56 = [UIColor colorWithRed:r42 green:r8 blue:v4 alpha:v5];
    r57 = [NSArray arrayWithObjects:(v29 - 0xe0) count:2];
    r58 = [UIColor colorWithRed:(v29 - 0xe0) green:2 blue:v4 alpha:v5];
    r59 = [UIColor colorWithRed:(v29 - 0xe0) green:2 blue:v4 alpha:v5];
    r60 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    r61 = [UIColor colorWithRed:(v29 - 0xf0) green:2 blue:v4 alpha:v5];
    r62 = [UIColor colorWithRed:(v29 - 0xf0) green:2 blue:v4 alpha:v5];
    r63 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    r64 = [UIColor colorWithRed:(v29 - 0x100) green:2 blue:v4 alpha:v5];
    r65 = [UIColor colorWithRed:(v29 - 0x100) green:2 blue:v4 alpha:v5];
    r66 = [NSArray arrayWithObjects:&local_0x150 count:2];
    r67 = [UIColor colorWithRed:&local_0x150 green:2 blue:v4 alpha:v5];
    r68 = [UIColor colorWithRed:&local_0x150 green:2 blue:v4 alpha:v5];
    r69 = [NSArray arrayWithObjects:&local_0x140 count:2];
    r70 = [UIColor colorWithRed:&local_0x140 green:2 blue:v4 alpha:v5];
    r71 = [UIColor colorWithRed:&local_0x140 green:2 blue:v4 alpha:v5];
    r72 = [NSArray arrayWithObjects:&local_0x130 count:2];
    r73 = [NSArray arrayWithObjects:(v29 - 0xd0) count:6];

label_0x1093d0: ;
    if (-3 == 3) goto label_0x10995c;
    r74 = [[UIView alloc] initWithFrame:CGRectMake(d0, 1, 0.0, d3)];
    r75 = [(id)r74 layer];
    r76 = [(id)r75 setCornerRadius:9];
    r77 = [(id)r74 setClipsToBounds:1];
    r78 = CAGradientLayer.layer;
    r79 = [(id)r74 bounds];
    r80 = [(id)r78 setFrame:CGRectMake(9, 1, 0.0, d3)];
    r81 = [(id)r73 objectAtIndexedSubscript:(-3 + 3)];
    r82 = [(id)r81 objectAtIndexedSubscript:0];
    r83 = [(id)r82 CGColor];
    r84 = [(id)r73 objectAtIndexedSubscript:(-3 + 3)];
    r85 = [(id)r84 objectAtIndexedSubscript:1];
    r86 = [(id)r85 CGColor];
    r87 = [NSArray arrayWithObjects:&local_0x120 count:2];
    r88 = [(id)r78 setColors:r87];
    r89 = [(id)r74 layer];
    r90 = [(id)r89 addSublayer:r78];
    r91 = CAGradientLayer.layer;
    r92 = [(id)r91 setFrame:CGRectMake(0.0, 1, 0.0, d3)];
    r93 = [UIColor clearColor];
    r94 = [(id)r93 CGColor];
    r95 = [UIColor colorWithWhite:r78 alpha:2];
    r96 = [(id)r95 CGColor];
    r97 = [NSArray arrayWithObjects:&local_0x110 count:2];
    r98 = [(id)r91 setColors:r97];
    r99 = [(id)r74 layer];
    r100 = [(id)r99 addSublayer:r91];
    if ((-3 + 3) hi 1) goto label_0x109680;
    r101 = [[UILabel alloc] initWithFrame:CGRectMake(6, 6, 30, 16)];
    r102 = [(id)r101 setText:@"置顶"];
    r103 = [(id)r101 setTextAlignment:1];
    r104 = [UIFont systemFontOfSize:1 weight:2];
    r105 = [(id)r101 setFont:r104];
    r106 = [UIColor colorWithRed:r104 green:2 blue:v4 alpha:v5];
    r107 = [(id)r101 setTextColor:r106];
    r108 = [UIColor colorWithRed:r106 green:2 blue:v4 alpha:v5];
    r109 = [(id)r101 setBackgroundColor:r108];
    goto label_0x10971c;

label_0x109680: ;
    if (-3 != -1) goto label_0x109748;
    r110 = [[UILabel alloc] initWithFrame:CGRectMake(6, 6, 44, 16)];
    r111 = [(id)r110 setText:@"5小时前"];
    r112 = [(id)r110 setTextAlignment:1];
    r113 = [UIFont systemFontOfSize:1 weight:v3];
    r114 = [(id)r110 setFont:r113];
    r115 = [UIColor whiteColor];
    r116 = [(id)r110 setTextColor:r115];
    r117 = [UIColor colorWithWhite:r115 alpha:v3];
    r118 = [(id)r110 setBackgroundColor:r117];
    r119 = [(id)r110 layer];
    r120 = [(id)r119 setCornerRadius:4];
    r121 = [(id)r110 setClipsToBounds:1];
    r122 = [(id)r74 addSubview:r110];

label_0x109748: ;
    r123 = [[UILabel alloc] initWithFrame:CGRectMake(6, d1, d2, 12)];
    r124 = [(id)r123 setText:@"◎ 湖北 · 襄阳"];
    r125 = [UIFont systemFontOfSize:@"◎ 湖北 · 襄阳" weight:v3];
    r126 = [(id)r123 setFont:r125];
    r127 = [UIColor colorWithWhite:r125 alpha:v3];
    r128 = [(id)r123 setTextColor:r127];
    r129 = [(id)r74 addSubview:r123];
    r130 = [[UILabel alloc] initWithFrame:CGRectMake(6, 0.88, d2, 12)];
    r131 = [@[@"2026-11-09 20:35", @"2026-06-21 18:12", @"2026-12-14 20:05", @"2026-12-12 21:22", @"2026-12-10 14:40", @"2026-12-08 09:15"] objectAtIndexedSubscript:(-3 + 3)];
    r132 = [(id)r130 setText:r131];
    r133 = [UIFont systemFontOfSize:r131 weight:v3];
    r134 = [(id)r130 setFont:r133];
    r135 = [UIColor colorWithWhite:r133 alpha:v3];
    r136 = [(id)r130 setTextColor:r135];
    r137 = [(id)r74 addSubview:r130];
    r138 = [[UILabel alloc] initWithFrame:CGRectMake(6, 0.82, d2, 13)];
    r139 = [@[@"19.2万", @"12.5万", @"661", @"413", @"517", @"680"] objectAtIndexedSubscript:(-3 + 3)];
    r140 = [NSString stringWithFormat:@"%@ %@"];
    r141 = [(id)r138 setText:r140];
    r142 = [UIFont systemFontOfSize:r140 weight:v3];
    r143 = [(id)r138 setFont:r142];
    if ((-3 + 3) hi 1) goto label_0x109910;
    r144 = [UIColor colorWithRed:r142 green:v3 blue:v4 alpha:v5];
    goto label_0x10991c;

label_0x109910: ;
    r145 = [(id)v0 whiteColor];
    r146 = [(id)r138 setTextColor:r145];
    r147 = [(id)r74 addSubview:r138];
    r148 = [(id)r1 addSubview:r74];
    goto label_0x1093d0;

label_0x10995c: ;
    r149 = [(id)r1 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if (!safeTop) goto label_0x109990;
    *safeTop = ((3 + 20) + 20);
    if ((*stack_chk_guard) != safeTop) goto label_0x1099cc;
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
    r1 = [self stageScroll];
    r2 = [(id)r1 contentOffset];
    r3 = [self stopActivePreviewAnimations];
    r4 = [self activePreviewView];
    r5 = [(id)r4 removeFromSuperview];
    r6 = [self setActivePreviewView:0];
    if (((rebuildPreviewForIndex >> 63) & 1)) goto label_0x109a78;
    r7 = [self options];
    r8 = [(id)r7 count];
    if (rebuildPreviewForIndex >= r8) goto label_0x109a84;
    r9 = [self options];
    r10 = [(id)r9 objectAtIndexedSubscript:rebuildPreviewForIndex];
    goto label_0x109a8c;

label_0x109a78: ;
    goto label_0x109a90;

label_0x109a84: ;
    r11 = [NSString stringWithFormat:@"预览 · %@"];
    r12 = [self stageTagLabel];
    r13 = [(id)r12 setText:r11];
    r14 = [self stageBackdrop];
    r15 = [(id)r14 isLightBackdrop];
    r16 = [self view];
    r17 = [(id)r16 window];
    if (!r17) goto label_0x109b80;
    r18 = [self view];
    r19 = [(id)r18 window];
    r20 = [(id)r19 safeAreaInsets];
    if (d9 <= 16) goto label_0x109b84;
    r21 = [self view];
    r22 = [(id)r21 window];
    r23 = [(id)r22 safeAreaInsets];
    goto label_0x109bc0;

label_0x109b84: ;
    r24 = [self view];
    r25 = [(id)r24 safeAreaInsets];
    if (d9 <= 16) goto label_0x109bc8;
    r26 = [self view];
    r27 = [(id)r26 safeAreaInsets];
    goto label_0x109bd0;

label_0x109bc8: ;
    r28 = [self kind];
    if (r28 != 2) goto label_0x109c04;
    r29 = [self buildFullProfilePagePreviewForMode:rebuildPreviewForIndex refW:r15 safeTop:&local_0x10 isLight:v5 outHeight:v6];
    goto label_0x109cd4;
    r30 = [self kind];
    if (r30 != 4) goto label_0x109c30;
    r31 = [self buildFullChatPagePreviewForStyle:rebuildPreviewForIndex refW:r15 isLight:&local_0x10 outHeight:v5];
    goto label_0x109cd4;
    r32 = [self kind];
    if (!r32) goto label_0x109c88;
    r33 = [self kind];
    if (r33 != 5) goto label_0x109ca8;
    r34 = [TKKSConfig shared];
    r35 = [(id)r34 headerMode];
    r36 = [self buildFullMessagePagePreviewForMode:r35 listStyle:rebuildPreviewForIndex refW:r15 isLight:&local_0x10 outHeight:v6];
    if (r36) goto label_0x109cdc;
    goto label_0x109dd8;

label_0x109c88: ;
    r37 = [self buildFullMessagePagePreviewForMode:rebuildPreviewForIndex refW:r36 isLight:&local_0x10 outHeight:v5];
    goto label_0x109cd4;
    r38 = [self kind];
    if (r38 != 3) goto label_0x109dec;
    r39 = [self buildFullUserDetailPagePreviewForStyle:rebuildPreviewForIndex refW:r36 safeTop:&local_0x10 isLight:v5 outHeight:v6];

label_0x109cd4: ;
    if (!v0) goto label_0x109dd8;
    r40 = [self kind];
    if (r40 == 4) goto label_0x109cf4;
    r41 = [self kind];
    if (r41 != 5) goto label_0x109cfc;

label_0x109cf4: ;
    goto label_0x109d08;
    r42 = [self kind];

label_0x109d08: ;
    r43 = [(id)v0 setUserInteractionEnabled:v2];
    r44 = [self setActivePreviewView:v0];
    r45 = [self setActiveNaturalSize:v0];
    r46 = [self stageScroll];
    r47 = [(id)r46 addSubview:v0];
    r48 = [self view];
    r49 = [(id)r48 setNeedsLayout];
    r50 = [self layoutActivePreviewInStage];
    r51 = [self isFullScrollableWorkshop];
    if (!r51) goto label_0x109dcc;
    r52 = [self stageScroll];
    r53 = [(id)r52 contentSize];
    r54 = [self stageScroll];
    r55 = [(id)r54 bounds];
    r56 = [self stageScroll];
    r57 = [(id)r56 setContentOffset:v0];

label_0x109dcc: ;
    r58 = [self syncStageMistOverlays];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x109eb0;
    return;
    r59 = [self kind];
    if (r59 != 1) goto label_0x109dd8;
    r60 = [[TKKSCoupleCardView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 180)];
    r61 = [(id)r60 setCardInstanceId:@"__dyins_preview_board__"];
    r62 = [NSNumber numberWithInteger:r56];
    r63 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x18 count:1];
    r64 = [(id)r60 setInstanceConfig:r63];
    r65 = [(id)r60 reloadFromConfig];
    r66 = [(id)r60 preferredHeight];
    r67 = [(id)r60 setFrame:CGRectMake(0.0, 0.0, d2, 180)];
    r68 = [(id)r60 setCardVisibleOnScreen:1];
    r69 = [(id)r60 setNeedsLayout];
    r70 = [(id)r60 layoutIfNeeded];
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
    r1 = [self activePreviewView];
    if (!r1) goto label_0x10a358;
    r2 = [self stageScroll];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30);
    r5 = [self stageScroll];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, v30);
    if (d13 > 40) goto label_0x10a358;
    r8 = [self activeNaturalSize];
    r9 = [self activeNaturalSize];
    r10 = [self isFullScrollableWorkshop];
    if (!r10) goto label_0x109fec;
    r11 = [(id)r1 setTransform:&local_0xd0];
    r12 = [(id)r1 setBounds:&local_0xd0];
    r13 = [(id)r1 setNeedsLayout];
    r14 = [(id)r1 layoutIfNeeded];
    r15 = [(id)r1 setCenter:&local_0xd0];
    r16 = DY_SDK_CALL(CGAffineTransformMakeScale, r15, v30, &local_0xd0);
    r17 = [(id)r1 setTransform:&local_0xd0];
    goto label_0x10a338;

label_0x109fec: ;
    r18 = [self view];
    r19 = [(id)r18 window];
    if (!r19) goto label_0x10a080;
    r20 = [self view];
    r21 = [(id)r20 window];
    r22 = [(id)r21 safeAreaInsets];
    if (d10 <= 16) goto label_0x10a084;
    r23 = [self view];
    r24 = [(id)r23 window];
    r25 = [(id)r24 safeAreaInsets];
    goto label_0x10a0c0;

label_0x10a084: ;
    r26 = [self view];
    r27 = [(id)r26 safeAreaInsets];
    if (d10 <= 16) goto label_0x10a0c8;
    r28 = [self view];
    r29 = [(id)r28 safeAreaInsets];
    goto label_0x10a0d0;

label_0x10a0c8: ;

label_0x10a0d0: ;
    r30 = [TKKSUserDetailHeaderView class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r30);
    if (!(r31 & 1)) goto label_0x10a104;
    r32 = [(id)r1 preferredHeightForWidth:v2 safeAreaTop:v3];
    r33 = [self setActiveNaturalSize:v2];
    r34 = [(id)r1 setTransform:&local_0xd0];
    r35 = [(id)r1 setBounds:&local_0xd0];
    r36 = [(id)r1 setNeedsLayout];
    r37 = [(id)r1 layoutIfNeeded];
    r38 = [self kind];
    if (r38 != 3) goto label_0x10a240;
    r39 = [(id)r1 subviews];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x60 objects:&local_0x108 count:16];
    if (!r40) goto label_0x10a250;

label_0x10a184: ;
    if ((*v8) == (*CGAffineTransformIdentity)) goto label_0x10a194;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x10a194: ;
    r42 = [v8[0] isHidden];
    if ((r42 & 1)) goto label_0x10a220;
    r43 = [v8[0] alpha];
    if (d0 ls d8) goto label_0x10a220;
    r44 = [v8[0] frame];
    if (d2 > d13) goto label_0x10a220;
    if (d1 >= d13) goto label_0x10a220;
    r45 = DY_SDK_CALL(CGRectGetMinY, r44);
    if (d0 <= d9) goto label_0x10a1fc;
    r46 = DY_SDK_CALL(CGRectGetMinY, r45);

label_0x10a1fc: ;
    r47 = DY_SDK_CALL(CGRectGetMaxY);
    if (d0 <= d12) goto label_0x10a220;
    r48 = DY_SDK_CALL(CGRectGetMaxY, r47);
    if ((0 + 1) < r40) goto label_0x10a188;
    r49 = [(id)r39 countByEnumeratingWithState:&local_0x60 objects:&local_0x108 count:16];
    if (r49) goto label_0x10a184;
    goto label_0x10a25c;
    goto label_0x10a268;

label_0x10a268: ;
    r50 = [(id)r1 setCenter:v2];
    r51 = DY_SDK_CALL(CGAffineTransformMakeScale, r50);
    r52 = [(id)r1 setTransform:&local_0xd0];

label_0x10a338: ;
    r53 = [self stageScroll];
    r54 = [(id)r53 setContentSize:v2];
    if ((*stack_chk_guard) != v8) goto label_0x10a380;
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
    r1 = [self navigationController];
    if (!r1) goto label_0x10a3d4;
    r2 = [self navigationController];
    r3 = [(id)r2 popViewControllerAnimated:1];
    return;

label_0x10a3d4: ;
    [(id)v0 dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x10a3e4..0x10a43c]
- (void)handleApply {
    DYVal r1, r2, r3;
    r1 = [self onApply];
    if (!r1) goto label_0x10a42c;
    r2 = [self onApply];
    r3 = [self selectedIndex];
    (r2[0x10])(r2, r3);
    return;

label_0x10a42c: ;
    [self handleBack];
    return;
}

// [0x10a43c..0x10a4cc]
- (void)scrollPreviewToBottomAnimated:(BOOL)scrollPreviewToBottomAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v3;
    r1 = [self isFullScrollableWorkshop];
    if (!r1) goto label_0x10a4c4;
    r2 = [self stageScroll];
    r3 = [(id)r2 contentSize];
    r4 = [self stageScroll];
    r5 = [(id)r4 bounds];
    r6 = [self stageScroll];
    r7 = [(id)r6 setContentOffset:scrollPreviewToBottomAnimated animated:v3];
    return;

label_0x10a4c4: ;
    return;
}

// [0x10a4cc..0x10a518]
- (void)handlePreviewPlusTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self chatPreviewPanelMode];
    r2 = [self setChatPreviewPanelMode:(r1 != 1)];
    r3 = [self selectedIndex];
    r4 = [self rebuildPreviewForIndex:r3];
    r5 = [self chatPreviewPanelMode];
    if (r5 < 1) goto label_0x10a510;
    [self scrollPreviewToBottomAnimated:1];
    return;

label_0x10a510: ;
    return;
}

// [0x10a518..0x10a568]
- (void)handlePreviewEmojiTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self chatPreviewPanelMode];
    r2 = [self setChatPreviewPanelMode:((r1 == 2) ? 0 : 2)];
    r3 = [self selectedIndex];
    r4 = [self rebuildPreviewForIndex:r3];
    r5 = [self chatPreviewPanelMode];
    if (r5 < 1) goto label_0x10a560;
    [self scrollPreviewToBottomAnimated:1];
    return;

label_0x10a560: ;
    return;
}

// [0x10a568..0x10a5a8]
- (void)handlePreviewPanelSwitchTap:(id)handlePreviewPanelSwitchTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [handlePreviewPanelSwitchTap tag];
    r2 = [self setChatPreviewPanelMode:r1];
    r3 = [self selectedIndex];
    r4 = [self rebuildPreviewForIndex:r3];
    r5 = [self chatPreviewPanelMode];
    if (r5 < 1) goto label_0x10a5a0;
    [self scrollPreviewToBottomAnimated:1];
    return;

label_0x10a5a0: ;
    return;
}

// [0x10a5a8..0x10a658] // Keys: DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear
- (void)handleInlineGlassSegment:(id)handleInlineGlassSegment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [handleInlineGlassSegment selectedSegmentIndex];
    r2 = [handleInlineGlassSegment tag];
    if (r2 != 0x3ef) goto label_0x10a624;
    r3 = hook_or_fn_0x114470(@"DYInsChatPanelGlass", @"DYInsChatPanelGlassClear", r1);
    r4 = hook_or_fn_0x4e4ed8(r3, @"DYInsChatPanelGlassClear", r1);
    r5 = hook_or_fn_0x4ce020(r4, @"DYInsChatPanelGlassClear", r1);
    if (r1 < 1) goto label_0x10a5fc;
    r6 = [self chatPreviewPanelMode];
    if (r6) goto label_0x10a5fc;
    r7 = [self setChatPreviewPanelMode:1];
    r8 = [self selectedIndex];
    r9 = [self rebuildPreviewForIndex:r8];
    r10 = [self chatPreviewPanelMode];
    if (r10 < 1) goto label_0x10a64c;
    r11 = [self scrollPreviewToBottomAnimated:1];
    goto label_0x10a64c;
    r12 = [handleInlineGlassSegment tag];
    if (r12 != 0x3f0) goto label_0x10a64c;
    r13 = hook_or_fn_0x114470(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear", r1);
    r14 = hook_or_fn_0x4866cc(r13, @"DYInsChatLiquidBubbleClear", r1);
    r15 = [self selectedIndex];
    r16 = [self rebuildPreviewForIndex:r15];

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
    r1 = [handleInlineInfoButton tag];
    if (r1 != 0x2329) goto label_0x10a6f4;
    r2 = [DAIInsDialogAction actionWithTitle:@"知道了" style:0 handler:0];
    r3 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r4 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"exclamationmark.circle" title:@"气泡提示" message:@"为防止影响气泡效果，请恢复官方原版气泡。" actions:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x10a704;
    return;

label_0x10a704: ;

label_0x10a6f4: ;
    return;
}

// [0x10a708..0x10a77c] // Keys: DYInsDYskinChatTimelineSide
- (void)handleTimelineSideSegment:(id)handleTimelineSideSegment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [handleTimelineSideSegment selectedSegmentIndex];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setChatTimelineSide:(r1 == 1)];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 setInteger:(r1 == 1) forKey:@"DYInsDYskinChatTimelineSide"];
    r6 = [(id)r4 synchronize];
    r7 = [(id)r2 notifyChange];
    r8 = [self selectedIndex];
    r9 = [self rebuildPreviewForIndex:r8];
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
    r1 = [handleInlineSwitch isOn];
    r2 = [TKKSConfig shared];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [handleInlineSwitch tag];
    if ((r4 - 0xbb9) ls 21) goto label_0x10a820;
    if ((r4 - 0x7d1) ls 8) goto label_0x10a84c;
    if ((r4 - 0xfa1) hi 7) goto label_0x10a878;
    ((0x10a814 + (0x5c21e1[(r4 - 0xfa1)] << 2)))(handleInlineSwitch, v30, handleInlineSwitch);
    return;
    r5 = [(id)r2 setChatTopMistEnabled:r1];
    goto label_0x10a914;

label_0x10a820: ;
    ((0x10a838 + (0x5c21cb[v8] << 2)))();
    return;
    r6 = [(id)r2 setShowDailySkylightCard:r1];
    goto label_0x10abd8;

label_0x10a84c: ;
    ((0x10a864 + (0x5c21c2[v8] << 2)))();
    return;
    r7 = [(id)r2 setProfilePurifyEnabled:r1];
    goto label_0x10abd8;

label_0x10a878: ;
    if ((r4 - 0x3e9) hi 5) goto label_0x10a8b0;
    ((0x10a89c + (0x5c21bc[(r4 - 0x3e9)] << 2)))();
    return;
    r8 = [(id)r2 setChatShowTimelineAxisLine:r1];
    goto label_0x10abd8;

label_0x10a8b0: ;
    if (r4 != 0x1003) goto label_0x10abdc;
    r9 = [(id)r3 setBool:r1 forKey:@"DYInsDYskinMistPreviewEnabled"];
    r10 = [(id)r3 synchronize];
    goto label_0x10a988;
    r11 = [(id)r2 setProfileBottomMistEnabled:r1];
    goto label_0x10a914;
    r12 = [(id)r2 setMsgTopMistEnabled:r1];
    goto label_0x10a914;
    r13 = [(id)r2 setProfileTopMistEnabled:r1];
    goto label_0x10a914;
    r14 = [(id)r2 setMsgBottomMistEnabled:r1];
    goto label_0x10a914;
    r15 = [(id)r2 setUserDetailTopMistEnabled:r1];
    goto label_0x10a914;
    r16 = [(id)r2 setChatBottomMistEnabled:r1];

label_0x10a914: ;
    r17 = [(id)r2 chatTopMistEnabled];
    if ((r17 & 1)) goto label_0x10a95c;
    r18 = [(id)r2 chatBottomMistEnabled];
    if ((r18 & 1)) goto label_0x10a95c;
    r19 = [(id)r2 msgTopMistEnabled];
    if ((r19 & 1)) goto label_0x10a95c;
    r20 = [(id)r2 msgBottomMistEnabled];
    if ((r20 & 1)) goto label_0x10a95c;
    r21 = [(id)r2 profileTopMistEnabled];
    if ((r21 & 1)) goto label_0x10a95c;
    r22 = [(id)r2 profileBottomMistEnabled];
    if (!(r22 & 1)) goto label_0x10abfc;

label_0x10a95c: ;

label_0x10a960: ;
    r23 = [(id)r3 setBool:v2 forKey:@"DYInsDYskinFeatherMistAll"];
    r24 = [(id)r3 synchronize];
    r25 = [self tableView];
    r26 = [(id)r25 reloadData];

label_0x10a988: ;
    r27 = [self syncStageMistOverlays];
    goto label_0x10abec;
    r28 = [(id)r2 setRailDockedInList:r25];
    goto label_0x10abe0;
    r29 = [(id)r2 hiddenMessageElements];
    goto label_0x10aa64;
    r30 = [(id)r2 setShowCoupleCard:r25];
    goto label_0x10abd8;
    r31 = [(id)r2 hiddenMessageElements];
    goto label_0x10aa64;
    r32 = [(id)r2 hiddenMessageElements];
    goto label_0x10aa64;
    r33 = [(id)r2 setShowBoardPiecesCard:r25];
    goto label_0x10abd8;
    r34 = [(id)r2 setShowCountdownBar:r25];
    goto label_0x10abd8;
    r35 = [(id)r2 hiddenMessageElements];
    goto label_0x10aa68;
    r36 = [(id)r2 setShowBubbleWall:r25];
    r37 = [(id)r3 setBool:r25 forKey:@"DYInsDYskinMsgBubbleWall"];
    goto label_0x10aa80;
    r38 = [(id)r2 setBubbleWallGravityEnabled:r25];
    goto label_0x10abd8;
    r39 = [(id)r2 hiddenMessageElements];

label_0x10aa64: ;

label_0x10aa68: ;
    r40 = [(id)r2 setHiddenMessageElements:v2];
    goto label_0x10abdc;
    r41 = [(id)r2 setMessageGroupingEnabled:r25];
    r42 = [(id)r3 synchronize];
    r43 = [self tableView];
    r44 = [(id)r43 reloadData];
    goto label_0x10abe0;
    r45 = [(id)r2 setRailSeparateRowCards:r43];
    goto label_0x10abe0;
    r46 = [(id)r3 setBool:r43 forKey:@"DYInsProfileHideMixBar"];
    r47 = [(id)r3 synchronize];
    r48 = [TKKSConfig shared];
    r49 = [(id)r48 notifyChange];
    r50 = hook_or_fn_0x45686c(r48, r43, @"DYInsProfileHideMixBar");
    goto label_0x10abe0;
    r51 = [(id)r2 setProfileGridGlassEnabled:r48];
    goto label_0x10abd8;
    r52 = [(id)r2 setProfileGridGlowEnabled:r48];
    goto label_0x10abd8;
    r53 = [(id)r2 visibleProfileComponents];
    goto label_0x10ab64;
    r54 = [(id)r2 setProfileStatsGlowEnabled:r48];
    goto label_0x10abd8;
    r55 = [(id)r2 visibleProfileComponents];
    goto label_0x10ab68;
    r56 = [(id)r2 visibleProfileComponents];
    goto label_0x10ab64;
    r57 = [(id)r2 visibleProfileComponents];

label_0x10ab64: ;

label_0x10ab68: ;
    r58 = [(id)r2 setVisibleProfileComponents:v2];
    goto label_0x10abdc;
    r59 = [(id)r2 setChatHidePushGuide:r48];
    goto label_0x10abd8;
    r60 = [(id)r2 setChatInputMarqueeEnabled:r48];
    goto label_0x10abd8;
    r61 = [(id)r2 setChatHideQuickActionBar:r48];
    goto label_0x10abd8;
    r62 = [(id)r2 setChatNicknameMarqueeEnabled:r48];
    goto label_0x10abd8;
    r63 = [(id)r2 setChatQuickActionGlassEnabled:r48];
    r64 = [(id)r3 setBool:r48 forKey:@"DYInsDYskinChatQuickActionGlass"];
    r65 = [(id)r3 synchronize];
    r66 = [self selectedIndex];
    r67 = [self rebuildPreviewForIndex:r66];
    return;

label_0x10abfc: ;
    r68 = [(id)r2 userDetailTopMistEnabled];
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
    r1 = [TKKSConfig shared];
    if ((forTag + -5001) hi 15) goto label_0x10ad34;
    ((0x10ac90 + (0x5c21e9[(forTag + -5001)] << 2)))(r1, _cmd, applyMistRulerValue, forTag);
    return;
    r2 = [(id)r1 setChatTopMistIntensity:applyMistRulerValue];
    goto label_0x10ad34;
    r3 = [(id)r1 setChatBottomMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r4 = [(id)r1 setUserDetailTopMistIntensity:applyMistRulerValue];
    goto label_0x10ad34;
    r5 = [(id)r1 setMsgBottomMistIntensity:applyMistRulerValue];
    goto label_0x10ad34;
    r6 = [(id)r1 setChatBottomMistIntensity:applyMistRulerValue];
    goto label_0x10ad34;
    r7 = [(id)r1 setMsgBottomMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r8 = [(id)r1 setUserDetailTopMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r9 = [(id)r1 setMsgTopMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r10 = [(id)r1 setMsgTopMistIntensity:applyMistRulerValue];
    goto label_0x10ad34;
    r11 = [(id)r1 setChatTopMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r12 = [(id)r1 setProfileTopMistIntensity:applyMistRulerValue];
    goto label_0x10ad34;
    r13 = [(id)r1 setProfileTopMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r14 = [(id)r1 setProfileBottomMistRange:applyMistRulerValue];
    goto label_0x10ad34;
    r15 = [(id)r1 setProfileBottomMistIntensity:applyMistRulerValue];

label_0x10ad34: ;
    return;
}

// [0x10ad40..0x10af1c]
- (void)presentMistRulerForDescriptor:(id)presentMistRulerForDescriptor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v29;
    if (!presentMistRulerForDescriptor) goto label_0x10af00;
    r1 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"type"];
    r2 = [(id)r1 isEqualToString:@"ruler"];
    if (!r2) goto label_0x10af00;
    r3 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"title"];
    r4 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"unit"];
    r5 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"min"];
    r6 = [(id)r5 integerValue];
    r7 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"max"];
    r8 = [(id)r7 integerValue];
    r9 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"def"];
    r10 = [(id)r9 integerValue];
    r11 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"val"];
    r12 = [(id)r11 integerValue];
    r13 = [presentMistRulerForDescriptor objectForKeyedSubscript:@"tag"];
    r14 = [(id)r13 integerValue];
    *(v29 - 0x68) = /* weak */ self;
    r15 = hook_or_fn_0x4c3af8(self, ((r3 == 0) ? @"调节" : r3), @"tag");
    return;
    r16 = __Unwind_Resume(presentMistRulerForDescriptor, ((r3 == 0) ? @"调节" : r3), @"tag");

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
    r1 = [TKKSConfig shared];
    r2 = [NSMutableArray array];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 boolForKey:@"DYInsDYskinMistPreviewEnabled"];
    r5 = [self kind];
    if (r5 == 4) goto label_0x10afd4;
    r6 = [self kind];
    if (!r6) goto label_0x10afd4;
    r7 = [self kind];
    if (r7 == 5) goto label_0x10afd4;
    r8 = [self kind];
    if (r8 == 2) goto label_0x10afd4;
    r9 = [self kind];
    if (r9 != 3) goto label_0x10b03c;

label_0x10afd4: ;
    r10 = [NSNumber numberWithBool:r4];
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0xa0) count:4];
    r12 = [(id)r2 addObject:r11];
    r13 = [self kind];
    if (r13 != 4) goto label_0x10b420;
    r14 = [(id)r1 chatTopMistEnabled];
    r15 = [NSNumber numberWithBool:r14];
    r16 = [NSDictionary dictionaryWithObjects:(v29 - 0xc0) forKeys:(v29 - 0xe0) count:4];
    r17 = [(id)r2 addObject:r16];
    r18 = [(id)r1 chatTopMistEnabled];
    if (!r18) goto label_0x10b248;
    r19 = [(id)r1 chatTopMistIntensity];
    r20 = [NSNumber numberWithInteger:r16];
    r21 = [NSDictionary dictionaryWithObjects:&local_0x840 forKeys:&local_0x800 count:8];
    r22 = [(id)r2 addObject:r21];
    r23 = [(id)r1 chatTopMistRange];
    r24 = [NSNumber numberWithInteger:r21];
    r25 = [NSDictionary dictionaryWithObjects:&local_0x7c0 forKeys:&local_0x780 count:8];
    r26 = [(id)r2 addObject:r25];

label_0x10b248: ;
    r27 = [(id)r1 chatBottomMistEnabled];
    r28 = [NSNumber numberWithBool:r27];
    r29 = [NSDictionary dictionaryWithObjects:&local_0x760 forKeys:&local_0x740 count:4];
    r30 = [(id)r2 addObject:r29];
    r31 = [(id)r1 chatBottomMistEnabled];
    if (!r31) goto label_0x10b810;
    r32 = [(id)r1 chatBottomMistIntensity];
    r33 = [NSNumber numberWithInteger:r29];
    r34 = [NSDictionary dictionaryWithObjects:&local_0x700 forKeys:&local_0x6c0 count:8];
    r35 = [(id)r2 addObject:r34];
    r36 = [(id)r1 chatBottomMistRange];
    r37 = [NSNumber numberWithInteger:r34];
    goto label_0x10b7f4;
    r38 = [(id)r37 kind];
    if (!r38) goto label_0x10b438;
    r39 = [(id)r37 kind];
    if (r39 != 5) goto label_0x10b82c;

label_0x10b438: ;
    r40 = [@selector(iconOnlyMode) msgTopMistEnabled];
    r41 = [NSNumber numberWithBool:r40];
    r42 = [NSDictionary dictionaryWithObjects:&local_0x620 forKeys:&local_0x600 count:4];
    r43 = [(id)r1 addObject:r42];
    r44 = [@selector(iconOnlyMode) msgTopMistEnabled];
    if (!r44) goto label_0x10b630;
    r45 = [@selector(iconOnlyMode) msgTopMistIntensity];
    r46 = [NSNumber numberWithInteger:r42];
    r47 = [NSDictionary dictionaryWithObjects:&local_0x5c0 forKeys:&local_0x580 count:8];
    r48 = [(id)r1 addObject:r47];
    r49 = [@selector(iconOnlyMode) msgTopMistRange];
    r50 = [NSNumber numberWithInteger:r47];
    r51 = [NSDictionary dictionaryWithObjects:&local_0x540 forKeys:&local_0x500 count:8];
    r52 = [(id)r1 addObject:r51];

label_0x10b630: ;
    r53 = [@selector(iconOnlyMode) msgBottomMistEnabled];
    r54 = [NSNumber numberWithBool:r53];
    r55 = [NSDictionary dictionaryWithObjects:&local_0x4e0 forKeys:&local_0x4c0 count:4];
    r56 = [(id)r1 addObject:r55];
    r57 = [@selector(iconOnlyMode) msgBottomMistEnabled];
    if (!r57) goto label_0x10b810;
    r58 = [@selector(iconOnlyMode) msgBottomMistIntensity];
    r59 = [NSNumber numberWithInteger:r55];
    r60 = [NSDictionary dictionaryWithObjects:&local_0x480 forKeys:&local_0x440 count:8];
    r61 = [(id)r1 addObject:r60];
    r62 = [@selector(iconOnlyMode) msgBottomMistRange];
    r63 = [NSNumber numberWithInteger:r60];

label_0x10b7f4: ;
    r64 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:8];
    r65 = [(id)r1 addObject:r64];
    if ((*stack_chk_guard) != v8) goto label_0x10bd7c;
    return r1;
    r66 = [(id)r63 kind];
    if (r66 != 2) goto label_0x10bbec;
    r67 = [@"unit" profileTopMistEnabled];
    r68 = [NSNumber numberWithBool:r67];
    r69 = [NSDictionary dictionaryWithObjects:&local_0x3a0 forKeys:&local_0x380 count:4];
    r70 = [(id)r1 addObject:r69];
    r71 = [@"unit" profileTopMistEnabled];
    if (!r71) goto label_0x10ba38;
    r72 = [@"unit" profileTopMistIntensity];
    r73 = [NSNumber numberWithInteger:r69];
    r74 = [NSDictionary dictionaryWithObjects:&local_0x340 forKeys:&local_0x300 count:8];
    r75 = [(id)r1 addObject:r74];
    r76 = [@"unit" profileTopMistRange];
    r77 = [NSNumber numberWithInteger:r74];
    r78 = [NSDictionary dictionaryWithObjects:&local_0x2c0 forKeys:&local_0x280 count:8];
    r79 = [(id)r1 addObject:r78];

label_0x10ba38: ;
    r80 = [@"unit" profileBottomMistEnabled];
    r81 = [NSNumber numberWithBool:r80];
    r82 = [NSDictionary dictionaryWithObjects:&local_0x260 forKeys:&local_0x240 count:4];
    r83 = [(id)r1 addObject:r82];
    r84 = [@"unit" profileBottomMistEnabled];
    if (!r84) goto label_0x10b810;
    r85 = [@"unit" profileBottomMistIntensity];
    r86 = [NSNumber numberWithInteger:r82];
    r87 = [NSDictionary dictionaryWithObjects:&local_0x200 forKeys:&local_0x1c0 count:8];
    r88 = [(id)r1 addObject:r87];
    r89 = [@"unit" profileBottomMistRange];
    r90 = [NSNumber numberWithInteger:r87];
    goto label_0x10b7f4;
    r91 = [(id)r90 kind];
    if (r91 != 3) goto label_0x10b810;
    r92 = [@"unit" userDetailTopMistEnabled];
    r93 = [NSNumber numberWithBool:r92];
    r94 = [NSDictionary dictionaryWithObjects:&local_0x120 forKeys:&local_0x100 count:4];
    r95 = [(id)r1 addObject:r94];
    r96 = [@"unit" userDetailTopMistEnabled];
    if (!r96) goto label_0x10b810;
    r97 = [@"unit" userDetailTopMistIntensity];
    r98 = [NSNumber numberWithInteger:r94];
    r99 = [NSDictionary dictionaryWithObjects:&local_0xc0 forKeys:&local_0x80 count:8];
    r100 = [(id)r1 addObject:r99];
    r101 = [@"unit" userDetailTopMistRange];
    r102 = [NSNumber numberWithInteger:r99];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatTimelineNicknameColorHex];
    *&local_0xd8 = /* weak */ self;
    r3 = [NSMutableArray array];
    r4 = [@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]] countByEnumeratingWithState:&local_0x90 objects:&local_0xe0 count:16];
    if (!r4) goto label_0x10bf7c;

label_0x10be18: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x10be30;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]]);

label_0x10be30: ;
    r6 = [v8[0] objectAtIndexedSubscript:0];
    r7 = [v8[0] objectAtIndexedSubscript:1];
    r8 = [((r2 == 0) ? @"" : r2) uppercaseString];
    r9 = [(id)r7 uppercaseString];
    r10 = [(id)r8 isEqualToString:r9];
    if (!r10) goto label_0x10beb4;
    r11 = [NSString stringWithFormat:@"%@  ✓"];
    goto label_0x10bebc;
    r12 = [(id)r7 length];
    if (!r12) goto label_0x10becc;
    goto label_0x10bedc;
    r13 = [((r2 == 0) ? @"" : r2) length];

label_0x10bedc: ;
    r14 = [DAIInsDialogAction actionWithTitle:r6 style:((r13 == 0) ? 1 : (1 + 1)) handler:&local_0x58];
    r15 = [(id)r3 addObject:r14];
    if ((0 + 1) < r4) goto label_0x10be1c;
    r16 = [@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]] countByEnumeratingWithState:&local_0x90 objects:&local_0xe0 count:16];
    if (r16) goto label_0x10be18;

label_0x10bf7c: ;
    r17 = [DAIInsDialogAction actionWithTitle:@"自定义十六进制色值..." style:0 handler:&local_0x20];
    r18 = [(id)r3 addObject:r17];
    r19 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r20 = [(id)r3 addObject:r19];
    r21 = [((r2 == 0) ? @"" : r2) length];
    if (!r21) goto label_0x10c040;
    r22 = [NSString stringWithFormat:@"当前颜色：%@"];
    goto label_0x10c048;

label_0x10c040: ;

label_0x10c048: ;
    r23 = [DAITheme presentInsActionsDialogFromViewController:v2 symbolName:@"paintpalette" title:@"时间轴昵称自定义颜色" message:@"当前跟随明暗自动配色" actions:v6];
    if (!r21) goto label_0x10c070;
    if ((*stack_chk_guard) != v8) goto label_0x10c0a4;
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileBackgroundMode];
    *&local_0x48 = /* weak */ self;
    r3 = [NSMutableArray array];
    r4 = [@[@"自定义共享壁纸", @"封面全屏延展流光"] count];
    if (0 >= r4) goto label_0x10c23c;
    if (r2 != 0) goto label_0x10c1c8;
    r5 = [@[@"自定义共享壁纸", @"封面全屏延展流光"] objectAtIndexedSubscript:r2];
    r6 = [NSString stringWithFormat:@"%@  ✓"];
    goto label_0x10c1dc;
    r7 = [@[@"自定义共享壁纸", @"封面全屏延展流光"] objectAtIndexedSubscript:0];

label_0x10c1dc: ;
    r8 = [DAIInsDialogAction actionWithTitle:r7 style:1 handler:&local_0x10];
    r9 = [(id)r3 addObject:r8];
    goto label_0x10c178;
    r10 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r11 = [(id)r3 addObject:r10];
    r12 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"photo.artframe" title:@"主页背景来源" message:0 actions:r3];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 boardCardStyle];
    *&local_0x48 = /* weak */ self;
    r3 = [NSMutableArray array];
    r4 = [@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"] count];
    if (0 >= r4) goto label_0x10c3e4;
    if (r2 != 0) goto label_0x10c370;
    r5 = [@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"] objectAtIndexedSubscript:r2];
    r6 = [NSString stringWithFormat:@"%@  ✓"];
    goto label_0x10c384;
    r7 = [@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"] objectAtIndexedSubscript:0];

label_0x10c384: ;
    r8 = [DAIInsDialogAction actionWithTitle:r7 style:1 handler:&local_0x10];
    r9 = [(id)r3 addObject:r8];
    goto label_0x10c320;
    r10 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r11 = [(id)r3 addObject:r10];
    r12 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"rectangle.stack" title:@"手账主题卡片样式" message:0 actions:r3];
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
    r1 = [TKKSConfig shared];
    r2 = [NSMutableArray array];
    r3 = [self selectedIndex];
    if (r3 != 2) goto label_0x10d348;
    r4 = [(id)r1 telegramGroupHeaderEnabled];
    r5 = [NSNumber numberWithBool:r4];
    r6 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xb0) count:4];
    r7 = [(id)r2 addObject:r6];
    r8 = [(id)r1 telegramAvatarShapeMode];
    r9 = [NSNumber numberWithInteger:r8];
    r10 = [NSDictionary dictionaryWithObjects:(v29 - 0xd8) forKeys:(v29 - 0x100) count:5];
    r11 = [(id)r2 addObject:r10];
    r12 = [(id)r1 telegramAvatarShape];
    r13 = [NSNumber numberWithInteger:r12];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x770 forKeys:&local_0x730 count:8];
    r15 = [(id)r2 addObject:r14];
    r16 = [(id)r1 telegramAvatarSize];
    r17 = [NSNumber numberWithInteger:r14];
    r18 = [NSDictionary dictionaryWithObjects:&local_0x6f0 forKeys:&local_0x6b0 count:8];
    r19 = [(id)r2 addObject:r18];
    r20 = [(id)r1 telegramAvatarAlign];
    r21 = [NSNumber numberWithInteger:r20];
    r22 = [NSDictionary dictionaryWithObjects:&local_0x688 forKeys:&local_0x660 count:5];
    r23 = [(id)r2 addObject:r22];
    r24 = [(id)r1 telegramDateFormat];
    r25 = [NSNumber numberWithInteger:r24];
    r26 = [NSDictionary dictionaryWithObjects:&local_0x638 forKeys:&local_0x610 count:5];
    r27 = [(id)r2 addObject:r26];
    r28 = [(id)r1 telegramHeaderFontSize];
    r29 = [NSNumber numberWithInteger:r26];
    r30 = [NSDictionary dictionaryWithObjects:&local_0x5d0 forKeys:&local_0x590 count:8];
    r31 = [(id)r2 addObject:r30];
    r32 = [(id)r1 telegramHeaderColorHex];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x10c9b4;
    r34 = [(id)r1 telegramHeaderColorHex];
    goto label_0x10c9bc;

label_0x10c9b4: ;

label_0x10c9bc: ;
    r35 = [NSDictionary dictionaryWithObjects:&local_0x570 forKeys:&local_0x550 count:4];
    r36 = [(id)r2 addObject:r35];
    if (!r33) goto label_0x10c9f0;
    r37 = [(id)r1 telegramGroupSpacing];
    r38 = [NSNumber numberWithInteger:r35];
    r39 = [NSDictionary dictionaryWithObjects:&local_0x510 forKeys:&local_0x4d0 count:8];
    r40 = [(id)r2 addObject:r39];
    r41 = [(id)r1 telegramMessageSpacing];
    r42 = [NSNumber numberWithInteger:r39];
    r43 = [NSDictionary dictionaryWithObjects:&local_0x490 forKeys:&local_0x450 count:8];
    r44 = [(id)r2 addObject:r43];
    r45 = [(id)r1 telegramBubbleMargin];
    r46 = [NSNumber numberWithInteger:r43];
    r47 = [NSDictionary dictionaryWithObjects:&local_0x410 forKeys:&local_0x3d0 count:8];
    r48 = [(id)r2 addObject:r47];
    r49 = [(id)r1 telegramSmallTimeEnabled];
    r50 = [NSNumber numberWithBool:r49];
    r51 = [NSDictionary dictionaryWithObjects:&local_0x3b0 forKeys:&local_0x390 count:4];
    r52 = [(id)r2 addObject:r51];
    r53 = [(id)r1 telegramSmallTimeFontSize];
    r54 = [NSNumber numberWithInteger:r51];
    r55 = [NSDictionary dictionaryWithObjects:&local_0x350 forKeys:&local_0x310 count:8];
    r56 = [(id)r2 addObject:r55];
    r57 = [(id)r1 telegramSmallTimeColorHex];
    r58 = [(id)r57 length];
    if (!r58) goto label_0x10ce3c;
    r59 = [(id)r1 telegramSmallTimeColorHex];
    goto label_0x10ce44;

label_0x10ce3c: ;

label_0x10ce44: ;
    r60 = [NSDictionary dictionaryWithObjects:&local_0x2f0 forKeys:&local_0x2d0 count:4];
    r61 = [(id)r2 addObject:r60];
    if (!r58) goto label_0x10ce78;
    r62 = [(id)r1 telegramNamePillEnabled];
    r63 = [NSNumber numberWithBool:r62];
    r64 = [NSDictionary dictionaryWithObjects:&local_0x2b0 forKeys:&local_0x290 count:4];
    r65 = [(id)r2 addObject:r64];
    r66 = [(id)r1 telegramNamePillAlpha];
    r67 = [NSNumber numberWithInteger:r64];
    r68 = [NSDictionary dictionaryWithObjects:&local_0x250 forKeys:&local_0x210 count:8];
    r69 = [(id)r2 addObject:r68];
    r70 = [(id)r1 telegramRailEnabled];
    r71 = [NSNumber numberWithBool:r70];
    r72 = [NSDictionary dictionaryWithObjects:&local_0x1f0 forKeys:&local_0x1d0 count:4];
    r73 = [(id)r2 addObject:r72];
    r74 = [(id)r1 telegramRailSide];
    r75 = [NSNumber numberWithInteger:r74];
    r76 = [NSDictionary dictionaryWithObjects:&local_0x1a8 forKeys:&local_0x180 count:5];
    r77 = [(id)r2 addObject:r76];
    r78 = [(id)r1 telegramRailButtonSize];
    r79 = [NSNumber numberWithInteger:r76];
    r80 = [NSDictionary dictionaryWithObjects:&local_0x140 forKeys:&local_0x100 count:8];
    r81 = [(id)r2 addObject:r80];
    r82 = [(id)r1 telegramRailAlpha];
    r83 = [NSNumber numberWithInteger:r80];
    r84 = [NSDictionary dictionaryWithObjects:&local_0xc0 forKeys:&local_0x80 count:8];
    r85 = [(id)r2 addObject:r84];
    r86 = [(id)r1 telegramSparkEnabled];
    r87 = [NSNumber numberWithBool:r86];
    r88 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x40 count:4];
    r89 = [(id)r2 addObject:r88];
    r90 = [(id)r1 telegramHideNativeTime];
    r91 = [NSNumber numberWithBool:r90];
    r92 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x0 count:4];
    r93 = [(id)r2 addObject:r92];
    if ((*stack_chk_guard) != @"Duo 式 · 隐藏原生时间条") goto label_0x10d364;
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
    r1 = [TKKSConfig shared];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [applyChatTuningId isEqualToString:@"tgGroupHeader"];
    if (!r3) goto label_0x10d3e8;
    r4 = [(id)r1 setTelegramGroupHeaderEnabled:boolValue];

label_0x10d3d8: ;
    r5 = [(id)r2 setBool:boolValue forKey:v3];
    goto label_0x10d4c4;

label_0x10d3e8: ;
    r6 = [applyChatTuningId isEqualToString:@"tgAvatarShapeMode"];
    if (!r6) goto label_0x10d40c;
    r7 = [(id)r1 setTelegramAvatarShapeMode:intValue];
    goto label_0x10d4bc;

label_0x10d40c: ;
    r8 = [applyChatTuningId isEqualToString:@"tgAvatarShape"];
    if (!r8) goto label_0x10d430;
    r9 = [(id)r1 setTelegramAvatarShape:intValue];
    goto label_0x10d4bc;

label_0x10d430: ;
    r10 = [applyChatTuningId isEqualToString:@"tgAvatarSize"];
    if (!r10) goto label_0x10d454;
    r11 = [(id)r1 setTelegramAvatarSize:@"tgAvatarSize"];
    goto label_0x10d4bc;

label_0x10d454: ;
    r12 = [applyChatTuningId isEqualToString:@"tgAvatarAlign"];
    if (!r12) goto label_0x10d478;
    r13 = [(id)r1 setTelegramAvatarAlign:intValue];
    goto label_0x10d4bc;

label_0x10d478: ;
    r14 = [applyChatTuningId isEqualToString:@"tgDateFormat"];
    if (!r14) goto label_0x10d49c;
    r15 = [(id)r1 setTelegramDateFormat:intValue];
    goto label_0x10d4bc;

label_0x10d49c: ;
    r16 = [applyChatTuningId isEqualToString:@"tgHeaderFont"];
    if (!r16) goto label_0x10d4e4;
    r17 = [(id)r1 setTelegramHeaderFontSize:@"tgHeaderFont"];
    r18 = [(id)r2 setInteger:intValue forKey:@"DYInsDYskinChatTgHeaderFont"];
    r19 = [(id)r2 synchronize];
    r20 = [(id)r1 notifyChange];
    return;

label_0x10d4e4: ;
    r21 = [applyChatTuningId isEqualToString:@"tgHeaderColor"];
    if (!r21) goto label_0x10d518;
    r22 = [(id)r1 setTelegramHeaderColorHex:stringValue];

label_0x10d50c: ;
    r23 = [(id)r2 setObject:v2 forKey:v3];
    goto label_0x10d4c4;

label_0x10d518: ;
    r24 = [applyChatTuningId isEqualToString:@"tgGroupSpacing"];
    if (!r24) goto label_0x10d53c;
    r25 = [(id)r1 setTelegramGroupSpacing:@"tgGroupSpacing"];
    goto label_0x10d4bc;

label_0x10d53c: ;
    r26 = [applyChatTuningId isEqualToString:@"tgMsgSpacing"];
    if (!r26) goto label_0x10d560;
    r27 = [(id)r1 setTelegramMessageSpacing:@"tgMsgSpacing"];
    goto label_0x10d4bc;

label_0x10d560: ;
    r28 = [applyChatTuningId isEqualToString:@"tgBubbleMargin"];
    if (!r28) goto label_0x10d584;
    r29 = [(id)r1 setTelegramBubbleMargin:@"tgBubbleMargin"];
    goto label_0x10d4bc;

label_0x10d584: ;
    r30 = [applyChatTuningId isEqualToString:@"tgSmallTime"];
    if (!r30) goto label_0x10d5a8;
    r31 = [(id)r1 setTelegramSmallTimeEnabled:boolValue];
    goto label_0x10d3d8;

label_0x10d5a8: ;
    r32 = [applyChatTuningId isEqualToString:@"tgSmallTimeFont"];
    if (!r32) goto label_0x10d5cc;
    r33 = [(id)r1 setTelegramSmallTimeFontSize:@"tgSmallTimeFont"];
    goto label_0x10d4bc;

label_0x10d5cc: ;
    r34 = [applyChatTuningId isEqualToString:@"tgSmallTimeColor"];
    if (!r34) goto label_0x10d5f8;
    r35 = [(id)r1 setTelegramSmallTimeColorHex:stringValue];
    goto label_0x10d50c;

label_0x10d5f8: ;
    r36 = [applyChatTuningId isEqualToString:@"tgNamePill"];
    if (!r36) goto label_0x10d61c;
    r37 = [(id)r1 setTelegramNamePillEnabled:boolValue];
    goto label_0x10d3d8;

label_0x10d61c: ;
    r38 = [applyChatTuningId isEqualToString:@"tgNamePillAlpha"];
    if (!r38) goto label_0x10d648;
    r39 = [(id)r1 setTelegramNamePillAlpha:@"tgNamePillAlpha"];
    goto label_0x10d4bc;

label_0x10d648: ;
    r40 = [applyChatTuningId isEqualToString:@"tgRail"];
    if (!r40) goto label_0x10d66c;
    r41 = [(id)r1 setTelegramRailEnabled:boolValue];
    goto label_0x10d3d8;

label_0x10d66c: ;
    r42 = [applyChatTuningId isEqualToString:@"tgRailSide"];
    if (!r42) goto label_0x10d690;
    r43 = [(id)r1 setTelegramRailSide:intValue];
    goto label_0x10d4bc;

label_0x10d690: ;
    r44 = [applyChatTuningId isEqualToString:@"tgRailBtn"];
    if (!r44) goto label_0x10d6b4;
    r45 = [(id)r1 setTelegramRailButtonSize:@"tgRailBtn"];
    goto label_0x10d4bc;

label_0x10d6b4: ;
    r46 = [applyChatTuningId isEqualToString:@"tgRailAlpha"];
    if (!r46) goto label_0x10d6e0;
    r47 = [(id)r1 setTelegramRailAlpha:@"tgRailAlpha"];
    goto label_0x10d4bc;

label_0x10d6e0: ;
    r48 = [applyChatTuningId isEqualToString:@"tgSpark"];
    if (!r48) goto label_0x10d704;
    r49 = [(id)r1 setTelegramSparkEnabled:boolValue];
    goto label_0x10d3d8;

label_0x10d704: ;
    r50 = [applyChatTuningId isEqualToString:@"tgHideNativeTime"];
    if (!r50) goto label_0x10d4c4;
    r51 = [(id)r1 setTelegramHideNativeTime:boolValue];
    goto label_0x10d3d8;

label_0x10d4bc: ;
label_0x10d4c4: ;
    return;
}

// [0x10d728..0x10d7cc]
- (void)handleChatTuningSwitch:(id)handleChatTuningSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal cond;
    r1 = [self chatStyleTuningRows];
    r2 = [handleChatTuningSwitch tag];
    if (cond < 0) goto label_0x10d7bc;
    r3 = [(id)r1 count];
    if ((r2 - 0x4b0) >= r3) goto label_0x10d7bc;
    r4 = [(id)r1 objectAtIndexedSubscript:(r2 - 0x4b0)];
    r5 = [(id)r4 objectForKeyedSubscript:@"id"];
    r6 = [handleChatTuningSwitch isOn];
    r7 = [self applyChatTuningId:r5 boolValue:r6 intValue:0 stringValue:0];
    r8 = [self selectedIndex];
    r9 = [self rebuildPreviewForIndex:r8];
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
    r1 = [presentChatTuningRow objectForKeyedSubscript:@"type"];
    r2 = [presentChatTuningRow objectForKeyedSubscript:@"id"];
    r3 = [presentChatTuningRow objectForKeyedSubscript:@"title"];
    *(v29 - 0xf8) = /* weak */ self;
    r4 = [(id)r1 isEqualToString:@"slider"];
    if (!r4) goto label_0x10d9b0;
    r5 = [presentChatTuningRow objectForKeyedSubscript:@"min"];
    r6 = [(id)r5 integerValue];
    r7 = [presentChatTuningRow objectForKeyedSubscript:@"max"];
    r8 = [(id)r7 integerValue];
    r9 = [presentChatTuningRow objectForKeyedSubscript:@"def"];
    r10 = [(id)r9 integerValue];
    r11 = [presentChatTuningRow objectForKeyedSubscript:@"val"];
    r12 = [(id)r11 integerValue];
    r13 = [presentChatTuningRow objectForKeyedSubscript:@"unit"];
    r14 = hook_or_fn_0x4c3af8(r2, (v29 - 0xf8), r6, r8);
    goto label_0x10dd80;

label_0x10d9b0: ;
    r15 = [(id)r1 isEqualToString:@"choice"];
    if (!r15) goto label_0x10dafc;
    r16 = [presentChatTuningRow objectForKeyedSubscript:@"opts"];
    r17 = [presentChatTuningRow objectForKeyedSubscript:@"val"];
    r18 = [(id)r17 integerValue];
    r19 = [NSMutableArray array];
    r20 = [(id)r16 count];
    if (0 >= r20) goto label_0x10dd40;
    if (r18 != 0) goto label_0x10da7c;
    r21 = [(id)r16 objectAtIndexedSubscript:r18];
    r22 = [NSString stringWithFormat:@"%@  ✓"];
    goto label_0x10da90;
    r23 = [(id)r16 objectAtIndexedSubscript:0];

label_0x10da90: ;
    r24 = [DAIInsDialogAction actionWithTitle:r23 style:1 handler:&local_0xf0];
    r25 = [(id)r19 addObject:r24];
    goto label_0x10da34;

label_0x10dafc: ;
    r26 = [(id)r1 isEqualToString:@"color"];
    if (!r26) goto label_0x10dd80;
    r27 = [r2[0xbe0] array];
    r28 = [@[@[@"恢复默认", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"经典蓝 (#0A84FF)", @"#0A84FF"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"], @[@"浅灰 (#E9E9EB)", @"#E9E9EB"]] countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf0) count:16];
    if (!r28) goto label_0x10dc1c;

label_0x10db60: ;

label_0x10db64: ;
    if ((*v8) == (*v8)) goto label_0x10db7c;
    r29 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"恢复默认", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"经典蓝 (#0A84FF)", @"#0A84FF"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"], @[@"浅灰 (#E9E9EB)", @"#E9E9EB"]]);

label_0x10db7c: ;
    r30 = [v8[0] objectAtIndexedSubscript:0];
    r31 = [DAIInsDialogAction actionWithTitle:r30 style:1 handler:&local_0x78];
    r32 = [(id)r27 addObject:r31];
    if ((0 + 1) < r28) goto label_0x10db64;
    r33 = [@[@[@"恢复默认", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"经典蓝 (#0A84FF)", @"#0A84FF"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"], @[@"浅灰 (#E9E9EB)", @"#E9E9EB"]] countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf0) count:16];
    if (r33) goto label_0x10db60;

label_0x10dc1c: ;
    r34 = [DAIInsDialogAction actionWithTitle:@"自定义十六进制色值..." style:0 handler:&local_0x40];
    r35 = [(id)r27 addObject:r34];
    r36 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r37 = [(id)r27 addObject:r36];
    r38 = [presentChatTuningRow objectForKeyedSubscript:@"detail"];
    r39 = [NSString stringWithFormat:@"当前：%@"];
    r40 = [DAITheme presentInsActionsDialogFromViewController:@"当前：%@" symbolName:@"paintpalette" title:0 message:r39 actions:r27];
    goto label_0x10dd80;
    r41 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r42 = [&local_0x40 addObject:r41];
    r43 = [DAITheme presentInsActionsDialogFromViewController:r41 symbolName:@"slider.horizontal.3" title:0 message:0 actions:&local_0x40];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x10dda8;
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
    r1 = [self kind];
    if (r1 != 4) goto label_0x10de50;
    r2 = [self selectedIndex];
    goto label_0x10de54;

label_0x10de50: ;

label_0x10de54: ;
    return v0;
}

// [0x10de5c..0x10ded0]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = [self kind];
    if (r1 != 4) goto label_0x10de88;
    r2 = [self showsChatTimelineControls];
    goto label_0x10dec8;
    r3 = [self kind];
    if (r3 == 2) goto label_0x10dec8;
    r4 = [self kind];
    if (!r4) goto label_0x10deb0;
    r5 = [self kind];
    if (r5 != 5) goto label_0x10deb8;
    goto label_0x10dec8;

label_0x10deb0: ;
    goto label_0x10dec8;
    r6 = [self kind];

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
    r1 = [self kind];
    if (r1 != 4) goto label_0x10df18;
    if (!titleForHeaderInSection) goto label_0x10df84;
    r2 = [self showsChatTimelineControls];
    goto label_0x10df8c;
    r3 = [self kind];
    if (r3 != 2) goto label_0x10df44;

label_0x10df34: ;
    goto label_0x10df8c;
    r4 = [self kind];
    if (!r4) goto label_0x10df98;
    r5 = [self kind];
    if (r5 != 5) goto label_0x10dfb0;
    if (!((((titleForHeaderInSection != 1) ? @"时间轴样式调节" : @"聊天界面装扮调节") == 0) ? v9 : v8)) goto label_0x10dfe4;
    if (((((titleForHeaderInSection != 1) ? @"时间轴样式调节" : @"聊天界面装扮调节") == 0) ? v9 : v8) != 1) goto label_0x10dff0;
    r6 = [self selectedIndex];
    if (!r6) goto label_0x10dffc;
    r7 = [self selectedIndex];
    if (r7 != 1) goto label_0x10e008;
    goto label_0x10df8c;

label_0x10df84: ;

label_0x10df8c: ;
    return @"聊天对话排版样式";

label_0x10df98: ;
    if (@"聊天对话排版样式" >= 3) goto label_0x10dfd0;
    goto label_0x10df8c;
    r8 = [self kind];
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
    r9 = [self selectedIndex];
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
    r1 = [TKKSConfig shared];
    r2 = [self selectedIndex];
    r3 = [NSMutableArray array];
    if (r2 == 2) goto label_0x10e170;
    if (r2 == 1) goto label_0x10e164;
    if (r2) goto label_0x10e3b0;
    r4 = [(id)r3 addObject:@{@"k": @"autoGroupSwitch"}];
    r5 = [(id)r1 messageGroupingEnabled];
    if (!r5) goto label_0x10e5a8;
    r6 = [(id)r3 addObject:@{@"k": @"groupMgr"}];
    r7 = [(id)r1 messageFilterOrder];

label_0x10e0e8: ;
    if (0 == 4) goto label_0x10e5c4;
    r8 = [(id)r7 count];
    if (0 >= r8) goto label_0x10e118;
    r9 = [(id)r7 objectAtIndexedSubscript:0];
    r10 = [(id)r9 integerValue];

label_0x10e118: ;
    r11 = [NSNumber numberWithInteger:r10];
    r12 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x80) count:2];
    r13 = [(id)r3 addObject:r12];
    goto label_0x10e0e8;

label_0x10e164: ;
    goto label_0x10e510;

label_0x10e170: ;
    r14 = [(id)r3 addObject:@{@"k": @"chTitle"}];
    r15 = [(id)r3 addObject:@{@"k": @"chPillMat"}];
    r16 = [@"filterRename" channelPillGlassStyle];
    if (r16) goto label_0x10e290;
    r17 = [@"filterRename" channelPillFrostBlur];
    r18 = [NSNumber numberWithInteger:@{@"k": @"chPillMat"}];
    r19 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:(v29 - 0xc0) count:4];
    r20 = [(id)r3 addObject:r19];
    r21 = [@"filterRename" channelPillFrostTone];
    r22 = [NSNumber numberWithInteger:r21];
    r23 = [NSDictionary dictionaryWithObjects:(v29 - 0xe8) forKeys:&local_0x210 count:5];
    r24 = [(id)r3 addObject:r23];

label_0x10e290: ;
    r25 = [(id)r3 addObject:@{@"k": @"chCardMat"}];
    r26 = [@"filterRename" channelCardGlassStyle];
    if (r26 != 1) goto label_0x10e3a4;
    r27 = [@"filterRename" channelCardFrostBlur];
    r28 = [NSNumber numberWithInteger:@{@"k": @"chCardMat"}];
    r29 = [NSDictionary dictionaryWithObjects:&local_0x1f0 forKeys:&local_0x1d0 count:4];
    r30 = [(id)r3 addObject:r29];
    r31 = [@"filterRename" channelCardFrostTone];
    r32 = [NSNumber numberWithInteger:r31];
    r33 = [NSDictionary dictionaryWithObjects:&local_0x1a8 forKeys:&local_0x180 count:5];
    r34 = [(id)r3 addObject:r33];

label_0x10e3a4: ;
    goto label_0x10e510;

label_0x10e3b0: ;
    r35 = [(id)r3 addObject:@{@"k": @"railPos"}];
    r36 = [(id)r3 addObject:@{@"k": @"railDock"}];
    r37 = [(id)r3 addObject:@{@"k": @"railListHeight"}];
    r38 = [(id)r3 addObject:@{@"k": @"railSep"}];
    r39 = [(id)r3 addObject:@{@"k": @"railListMat"}];
    r40 = [@"filterRename" railListGlassStyle];
    if (r40) goto label_0x10e4f0;
    r41 = [@"filterRename" railListFrostBlur];
    r42 = [NSNumber numberWithInteger:@{@"k": @"railListMat"}];
    r43 = [NSDictionary dictionaryWithObjects:&local_0x160 forKeys:&local_0x140 count:4];
    r44 = [(id)r3 addObject:r43];
    r45 = [@"filterRename" railListFrostTone];
    r46 = [NSNumber numberWithInteger:r45];
    r47 = [NSDictionary dictionaryWithObjects:&local_0x118 forKeys:&local_0xf0 count:5];
    r48 = [(id)r3 addObject:r47];

label_0x10e4f0: ;
    r49 = [(id)r3 addObject:@{@"k": @"railSelStyle"}];
    r50 = [(id)r3 addObject:@{@"k": @"railCustom"}];
    r51 = [(id)r3 addObject:@{@"k": @"groupMgr"}];
    r52 = [@"filterRename" messageSectionOrderForStyle:@selector(iconOnlyMode)];
    r53 = [(id)r52 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (!r53) goto label_0x10e5a0;

label_0x10e54c: ;
    if ((*v8) == (*v8)) goto label_0x10e55c;
    r54 = DY_SDK_CALL(objc_enumerationMutation, r52);

label_0x10e55c: ;
    r55 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x50 count:2];
    r56 = [(id)r3 addObject:r55];
    if ((0 + 1) < r53) goto label_0x10e550;
    r57 = [(id)r52 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (r57) goto label_0x10e54c;
    if ((*stack_chk_guard) != v8[0]) goto label_0x10e5d0;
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
    r1 = [self kind];
    if (r1 != 4) goto label_0x10e610;
    if (!numberOfRowsInSection) goto label_0x10e620;
    r2 = [self showsChatTimelineControls];
    if (numberOfRowsInSection != 1) goto label_0x10e670;
    if (!(r2 & 1)) goto label_0x10e670;
    goto label_0x10e73c;
    r3 = [3 kind];
    if (r3 != 2) goto label_0x10e63c;
    if (!numberOfRowsInSection) goto label_0x10e6a8;

label_0x10e620: ;
    r4 = [3 options];
    r5 = [(id)r4 count];
    goto label_0x10e738;
    r6 = [(id)r5 kind];
    if (!r6) goto label_0x10e6c4;
    r7 = [(id)r5 kind];
    if (r7 != 5) goto label_0x10e6fc;
    if (r4 == 2) goto label_0x10e720;
    if (!r4) goto label_0x10e620;
    r8 = [(id)r5 msgListStyleRowsForCurrentSelection];
    goto label_0x10e630;

label_0x10e670: ;
    r9 = [(id)r5 chatStyleTuningRows];
    r10 = [(id)r9 count];
    r11 = [(id)r5 mistRowsForCurrentKind];
    r12 = [(id)r11 count];
    goto label_0x10e738;

label_0x10e6a8: ;
    r13 = [((r10 + r12) + 7) mistRowsForCurrentKind];
    r14 = [(id)r13 count];
    goto label_0x10e738;

label_0x10e6c4: ;
    if (r13 == 3) goto label_0x10e70c;
    if (r13 == 1) goto label_0x10e748;
    if (!r13) goto label_0x10e620;
    r15 = [TKKSConfig shared];
    r16 = [(id)r15 showBubbleWall];
    goto label_0x10e738;
    r17 = [((r16 == 0) ? 8 : (8 + 1)) kind];
    if (r17 != 3) goto label_0x10e620;
    if (r15) goto label_0x10e620;

label_0x10e70c: ;
    r18 = [((r16 == 0) ? 8 : (8 + 1)) mistRowsForCurrentKind];
    goto label_0x10e630;

label_0x10e720: ;
    r19 = [((r16 == 0) ? 8 : (8 + 1)) mistRowsForCurrentKind];
    r20 = [(id)r19 count];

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
    r1 = [self mistRowsForCurrentKind];
    r2 = [self kind];
    if (r2 != 4) goto label_0x10e7dc;
    r3 = [self showsChatTimelineControls];
    r4 = [self chatStyleTuningRows];
    r5 = [(id)r4 count];
    r6 = [mistRowDescriptorAtIndexPath section];
    if (r6 != ((r3 == 0) ? 1 : (1 + 1))) goto label_0x10e894;
    r7 = [mistRowDescriptorAtIndexPath row];
    if (r7 < (r5 + 7)) goto label_0x10e894;
    r8 = [mistRowDescriptorAtIndexPath row];
    goto label_0x10e86c;
    r9 = [((r8 - r5) - 7) kind];
    if (r9 != 2) goto label_0x10e808;
    r10 = [mistRowDescriptorAtIndexPath section];
    if (r10) goto label_0x10e894;
    r11 = [mistRowDescriptorAtIndexPath row];
    if (r11 < 10) goto label_0x10e894;
    r12 = [mistRowDescriptorAtIndexPath row];
    goto label_0x10e86c;
    r13 = [(r12 - 10) kind];
    if (!r13) goto label_0x10e840;
    r14 = [(r12 - 10) kind];
    if (r14 != 5) goto label_0x10e850;
    r15 = [mistRowDescriptorAtIndexPath section];
    if (r15 != 2) goto label_0x10e894;
    r16 = [mistRowDescriptorAtIndexPath row];
    if (r16 < 1) goto label_0x10e894;
    r17 = [mistRowDescriptorAtIndexPath row];
    goto label_0x10e86c;
    r18 = [mistRowDescriptorAtIndexPath section];
    if (r18 == 3) goto label_0x10e864;
    goto label_0x10e894;
    r19 = [(r17 - 1) kind];
    if (r19 != 3) goto label_0x10e894;
    r20 = [mistRowDescriptorAtIndexPath section];
    if (r20) goto label_0x10e894;
    r21 = [mistRowDescriptorAtIndexPath row];

label_0x10e86c: ;
    if (((r21 >> 63) & 1)) goto label_0x10e894;
    r22 = [(id)r1 count];
    if (r21 >= r22) goto label_0x10e894;
    r23 = [(id)r1 objectAtIndexedSubscript:r21];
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
    r1 = [cellForMistRowDescriptor objectForKeyedSubscript:@"type"];
    r2 = [(id)r1 isEqualToString:@"ruler"];
    if (!r2) goto label_0x10e9ac;
    r3 = [cellForMistRowDescriptor objectForKeyedSubscript:@"unit"];
    r4 = [cellForMistRowDescriptor objectForKeyedSubscript:@"val"];
    r5 = [(id)r4 integerValue];
    r6 = [((r3 == 0) ? @"%" : r3) isEqualToString:@"pt"];
    r7 = [NSString stringWithFormat:((r6 != 0) ? @"%ld pt" : @"%ld%%")];
    r8 = [cellForMistRowDescriptor objectForKeyedSubscript:@"title"];
    r9 = [self makeActionCellWithTitle:r8 detail:r7];
    goto label_0x10ea14;
    r10 = [cellForMistRowDescriptor objectForKeyedSubscript:@"title"];
    r11 = [cellForMistRowDescriptor objectForKeyedSubscript:@"on"];
    r12 = [(id)r11 boolValue];
    r13 = [cellForMistRowDescriptor objectForKeyedSubscript:@"tag"];
    r14 = [(id)r13 integerValue];
    r15 = [(id)r9 makeSwitchCellWithTitle:r10 isOn:r12 tag:r14];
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
    r1 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setSelectionStyle:0];
    r5 = [[UILabel alloc] init];
    r6 = [(id)r5 setText:title];
    r7 = [UIFont systemFontOfSize:title weight:0];
    r8 = [(id)r5 setFont:r7];
    r9 = [DAITheme primaryText];
    r10 = [(id)r5 setTextColor:r9];
    r11 = [(id)r5 setTranslatesAutoresizingMaskIntoConstraints:0];
    r12 = [(id)r1 contentView];
    r13 = [(id)r12 addSubview:r5];
    r14 = [(id)r5 leadingAnchor];
    r15 = [(id)r1 contentView];
    r16 = [(id)r15 leadingAnchor];
    r17 = [(id)r14 constraintEqualToAnchor:r16 constant:0];
    r18 = [(id)r5 centerYAnchor];
    r19 = [(id)r1 contentView];
    r20 = [(id)r19 centerYAnchor];
    r21 = [(id)r18 constraintEqualToAnchor:r20];
    r22 = [NSArray arrayWithObjects:(v29 - 0x68) count:2];
    r23 = [NSLayoutConstraint activateConstraints:r22];
    if (r16 < 1) goto label_0x10edd8;
    r24 = [UIButton buttonWithType:1];
    r25 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:2];
    r26 = [UIImage systemImageNamed:@"exclamationmark.circle" withConfiguration:r25];
    r27 = [(id)r24 setImage:r26 forState:0];
    r28 = [DAITheme secondaryText];
    r29 = [(id)r24 setTintColor:r28];
    r30 = [(id)r24 setTag:r16];
    r31 = [(id)r24 setTranslatesAutoresizingMaskIntoConstraints:0];
    r32 = [(id)r24 addTarget:self action:@selector(handleInlineInfoButton:) forControlEvents:64];
    r33 = [(id)r1 contentView];
    r34 = [(id)r33 addSubview:r24];
    r35 = [(id)r24 leadingAnchor];
    r36 = [(id)r5 trailingAnchor];
    r37 = [(id)r35 constraintEqualToAnchor:r36 constant:@selector(handleInlineInfoButton:)];
    r38 = [(id)r24 centerYAnchor];
    r39 = [(id)r1 contentView];
    r40 = [(id)r39 centerYAnchor];
    r41 = [(id)r38 constraintEqualToAnchor:r40];
    r42 = [(id)r24 widthAnchor];
    r43 = [(id)r42 constraintEqualToConstant:r40];
    r44 = [(id)r24 heightAnchor];
    r45 = [(id)r44 constraintEqualToConstant:r40];
    r46 = [NSArray arrayWithObjects:&local_0x58 count:4];
    r47 = [NSLayoutConstraint activateConstraints:r46];
    r48 = [[UISegmentedControl alloc] initWithItems:@[@"关", @"标准", @"清透"]];
    r49 = [(id)r48 setSelectedSegmentIndex:((TKKSChatBackingState < 3) ? TKKSChatBackingState : 0)];
    r50 = [(id)r48 setTag:segTag];
    r51 = [(id)r48 setFrame:CGRectMake(0.0, 0.0, 144, 30)];
    r52 = [(id)r48 addTarget:self action:@selector(handleInlineGlassSegment:) forControlEvents:0x1000];
    r53 = [(id)r1 setAccessoryView:r48];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x10ee54;
    return r1;

label_0x10ee54: ;

label_0x10edd8: ;
    return (id)DYVal();
}

// [0x10ee58..0x10ef88]
- (id)makeSwitchCellWithTitle:(id)title isOn:(BOOL)isOn tag:(NSInteger)tag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setSelectionStyle:0];
    r5 = [(id)r1 textLabel];
    r6 = [(id)r5 setText:title];
    r7 = [UIFont systemFontOfSize:title weight:0];
    r8 = [(id)r1 textLabel];
    r9 = [(id)r8 setFont:r7];
    r10 = [DAITheme primaryText];
    r11 = [(id)r1 textLabel];
    r12 = [(id)r11 setTextColor:r10];
    r13 = [[UISwitch alloc] init];
    r14 = [(id)r13 setOn:isOn];
    r15 = [(id)r13 setTag:tag];
    r16 = [DAITheme monoAccentBg];
    r17 = [(id)r13 setOnTintColor:r16];
    r18 = [(id)r13 addTarget:self action:@selector(handleInlineSwitch:) forControlEvents:0x1000];
    r19 = [(id)r1 setAccessoryView:r13];
    return r1;
}

// [0x10ef88..0x10f114]
- (id)makeActionCellWithTitle:(id)title detail:(id)detail {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [[UITableViewCell alloc] initWithStyle:1 reuseIdentifier:0];
    r2 = [DAITheme cardBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 textLabel];
    r5 = [(id)r4 setText:title];
    r6 = [UIFont systemFontOfSize:title weight:0];
    r7 = [(id)r1 textLabel];
    r8 = [(id)r7 setFont:r6];
    r9 = [DAITheme primaryText];
    r10 = [(id)r1 textLabel];
    r11 = [(id)r10 setTextColor:r9];
    r12 = [(id)r1 detailTextLabel];
    r13 = [(id)r12 setText:((detail == 0) ? @"" : detail)];
    r14 = [UIFont systemFontOfSize:((detail == 0) ? @"" : detail) weight:0];
    r15 = [(id)r1 detailTextLabel];
    r16 = [(id)r15 setFont:r14];
    r17 = [DAITheme secondaryText];
    r18 = [(id)r1 detailTextLabel];
    r19 = [(id)r18 setTextColor:r17];
    r20 = [DAITheme primaryText];
    r21 = [(id)r1 setTintColor:r20];
    r22 = [(id)r1 setAccessoryType:1];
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
    r1 = [self mistRowDescriptorAtIndexPath:cellForRowAtIndexPath];
    if (!r1) goto label_0x10f168;
    r2 = [self cellForMistRowDescriptor:r1];
    goto label_0x1100f4;
    r3 = [TKKSConfig shared];
    r4 = [self kind];
    if (r4 != 4) goto label_0x10f2d4;
    r5 = [self showsChatTimelineControls];
    if (!r5) goto label_0x10f35c;
    r6 = [cellForRowAtIndexPath section];
    if (r6 != 1) goto label_0x10f35c;
    r7 = [cellForRowAtIndexPath row];
    if (!r7) goto label_0x10f694;
    r8 = [cellForRowAtIndexPath row];
    if (r8 != 1) goto label_0x10f9b4;
    r9 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r10 = [DAITheme cardBg];
    r11 = [(id)r9 setBackgroundColor:r10];
    r12 = [(id)r9 setSelectionStyle:0];
    r13 = [(id)r9 textLabel];
    r14 = [(id)r13 setText:@"时间轴方向"];
    r15 = [UIFont systemFontOfSize:@"时间轴方向" weight:0];
    r16 = [(id)r9 textLabel];
    r17 = [(id)r16 setFont:r15];
    r18 = [DAITheme primaryText];
    r19 = [(id)r9 textLabel];
    r20 = [(id)r19 setTextColor:r18];
    r21 = [[UISegmentedControl alloc] initWithItems:@[@"左侧", @"右侧"]];
    r22 = [(id)r3 chatTimelineSide];
    r23 = [(id)r21 setSelectedSegmentIndex:(r22 == 1)];
    r24 = [(id)r21 setFrame:CGRectMake(0.0, 0.0, 120, 30)];
    r25 = [(id)r21 addTarget:self action:@selector(handleTimelineSideSegment:) forControlEvents:0x1000];
    r26 = [(id)r9 setAccessoryView:r21];
    goto label_0x1100e8;
    r27 = [self kind];
    if (r27 != 2) goto label_0x10f2e8;
    r28 = [cellForRowAtIndexPath section];
    if (!r28) goto label_0x10f5e8;
    r29 = [self kind];
    if (r29) goto label_0x10f488;
    r30 = [cellForRowAtIndexPath section];
    if (r30 != 1) goto label_0x10f488;
    r31 = [(id)r3 hiddenMessageElements];
    r32 = [cellForRowAtIndexPath row];
    if (r32 hi 4) goto label_0x10fcc4;
    return ((0x10f328 + (0x5c220a[r32] << 2)))(r32, v30, r21, @selector(handleTimelineSideSegment:));
    r33 = [(id)r3 messageNavTitle];
    r34 = [(id)r33 length];
    goto label_0x110018;

label_0x10f35c: ;
    r35 = [self showsChatTimelineControls];
    r36 = [cellForRowAtIndexPath section];
    if (r36 != ((r35 == 0) ? 1 : (1 + 1))) goto label_0x10f784;
    r37 = [self chatStyleTuningRows];
    r38 = [cellForRowAtIndexPath row];
    r39 = [(id)r37 count];
    r40 = [cellForRowAtIndexPath row];
    if (r38 >= r39) goto label_0x10f64c;
    r41 = [(id)r37 objectAtIndexedSubscript:r40];
    r42 = [(id)r41 objectForKeyedSubscript:@"type"];
    r43 = [(id)r42 isEqualToString:@"switch"];
    if (!r43) goto label_0x10f6b4;
    r44 = [(id)r41 objectForKeyedSubscript:@"title"];
    r45 = [(id)r41 objectForKeyedSubscript:@"on"];
    r46 = [(id)r45 boolValue];
    r47 = [cellForRowAtIndexPath row];
    r48 = [self makeSwitchCellWithTitle:r44 isOn:r46 tag:(r47 + 0x4b0)];
    r49 = [(id)r48 accessoryView];
    r50 = [(id)r49 removeTarget:self action:@selector(handleInlineSwitch:) forControlEvents:0x1000];
    r51 = [(id)r49 addTarget:self action:@selector(handleChatTuningSwitch:) forControlEvents:0x1000];
    goto label_0x10fd10;
    r52 = [self kind];
    if (r52) goto label_0x10f500;
    r53 = [cellForRowAtIndexPath section];
    if (r53 != 2) goto label_0x10f500;
    r54 = [cellForRowAtIndexPath row];
    if (r54 hi 7) goto label_0x10ff60;
    return ((0x10f4c0 + (0x5c21fa[r54] << 2)))(r54, self, @selector(handleChatTuningSwitch:));
    r55 = [(id)r33 boardCardStyle];
    if (((r55 >> 63) & 1)) goto label_0x1100b0;
    r56 = [@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"] count];
    if (r55 >= r56) goto label_0x1100b0;
    r57 = [@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"] objectAtIndexedSubscript:r55];
    goto label_0x1100c4;
    r58 = [self kind];
    if (r58 != 5) goto label_0x10f520;
    r59 = [cellForRowAtIndexPath section];
    if (r59 != 2) goto label_0x10f520;
    r60 = [cellForRowAtIndexPath row];
    if (!r60) goto label_0x10f9e8;
    r61 = [self kind];
    if (r61 != 5) goto label_0x10f784;
    r62 = [cellForRowAtIndexPath section];
    if (r62 != 1) goto label_0x10f784;
    r63 = [self msgListStyleRowsForCurrentSelection];
    r64 = [cellForRowAtIndexPath row];
    if (((r64 >> 63) & 1)) goto label_0x10f77c;
    r65 = [cellForRowAtIndexPath row];
    r66 = [(id)r63 count];
    if (r65 >= r66) goto label_0x10f77c;
    r67 = [cellForRowAtIndexPath row];
    r68 = [(id)r63 objectAtIndexedSubscript:r67];
    r69 = [(id)r68 objectForKeyedSubscript:@"k"];
    r70 = [self selectedIndex];
    r71 = [(id)r69 isEqualToString:@"autoGroupSwitch"];
    if (!r71) goto label_0x10fd1c;
    r72 = [(id)r33 messageGroupingEnabled];

label_0x10f5d4: ;
    r73 = [(id)v0 makeSwitchCellWithTitle:v2 isOn:v3 tag:v4];
    goto label_0x110288;
    r74 = [cellForRowAtIndexPath row];
    if (r74 hi 8) goto label_0x10fe9c;
    return ((0x10f60c + (0x5c2214[r74] << 2)))(r74);
    r75 = [(id)r33 profileBackgroundMode];
    if (((r75 >> 63) & 1)) goto label_0x110038;
    r76 = [@[@"自定义共享壁纸", @"封面全屏延展流光"] count];
    if (r75 >= r76) goto label_0x110038;
    r77 = [@[@"自定义共享壁纸", @"封面全屏延展流光"] objectAtIndexedSubscript:r75];
    goto label_0x11004c;
    r78 = [(id)r63 count];
    if ((r75 - r78) hi 5) goto label_0x10fc34;
    return ((0x10f674 + (0x5c2226[(r75 - r78)] << 2)))(r78, r75);
    r79 = [(id)r33 chatNicknameMarqueeEnabled];
    goto label_0x10fc00;

label_0x10f694: ;
    r80 = [(id)r33 chatShowTimelineAxisLine];
    goto label_0x10ffe4;

label_0x10f6b4: ;
    r81 = [(id)r41 objectForKeyedSubscript:@"detail"];
    r82 = [(id)r41 objectForKeyedSubscript:@"type"];
    r83 = [(id)r82 isEqualToString:@"slider"];
    if (!r83) goto label_0x10fae8;
    r84 = [(id)r41 objectForKeyedSubscript:@"val"];
    r85 = [(id)r84 integerValue];
    r86 = [(id)r41 objectForKeyedSubscript:@"unit"];
    r87 = [NSString stringWithFormat:@"%ld %@"];
    goto label_0x10fce0;

label_0x10f784: ;
    r88 = [(id)r69 dequeueReusableCellWithIdentifier:@"PresetCell"];
    if (r88) goto label_0x10f7c8;
    r89 = [[r87[0xd10] alloc] initWithStyle:1 reuseIdentifier:@"PresetCell"];
    r90 = [(id)r89 setAccessoryView:0];
    r91 = [(id)r89 setSelectionStyle:3];
    r92 = [cellForRowAtIndexPath row];
    r93 = [self selectedIndex];
    r94 = [self appliedIndex];
    r95 = [r41[0xd08] cardBg];
    r96 = [(id)r89 setBackgroundColor:r95];
    r97 = [self options];
    r98 = [(id)r97 objectAtIndexedSubscript:r92];
    r99 = [(id)r89 textLabel];
    r100 = [(id)r99 setText:r98];
    r101 = [UIFont systemFontOfSize:r98 weight:@"PresetCell"];
    r102 = [(id)r89 textLabel];
    r103 = [(id)r102 setFont:r101];
    r104 = [r41[0xd08] primaryText];
    r105 = [(id)r89 textLabel];
    r106 = [(id)r105 setTextColor:r104];
    r107 = [(id)r89 detailTextLabel];
    r108 = [(id)r107 setText:((r92 == r94) ? @"当前" : @"")];
    r109 = [UIFont systemFontOfSize:((r92 == r94) ? @"当前" : @"") weight:@"PresetCell"];
    r110 = [(id)r89 detailTextLabel];
    r111 = [(id)r110 setFont:r109];
    r112 = [r41[0xd08] secondaryText];
    r113 = [(id)r89 detailTextLabel];
    r114 = [(id)r113 setTextColor:r112];
    r115 = [r41[0xd08] primaryText];
    r116 = [(id)r89 setTintColor:r115];
    r117 = [(id)r89 setAccessoryType:((r92 == r93) ? 3 : 0)];
    goto label_0x1100f0;

label_0x10f9b4: ;
    r118 = [(id)r115 chatTimelineNicknameColorHex];
    r119 = [(id)r118 length];
    goto label_0x1100d8;
    r120 = [[r105[0xd10] alloc] initWithStyle:0 reuseIdentifier:0];
    r121 = [DAITheme cardBg];
    r122 = [(id)r120 setBackgroundColor:r121];
    r123 = [(id)r120 setSelectionStyle:0];
    r124 = [(id)r120 textLabel];
    r125 = [(id)r124 setText:@"消息列表长按液态"];
    r126 = [r118[0xc20] systemFontOfSize:@"消息列表长按液态" weight:0];
    r127 = [(id)r120 textLabel];
    r128 = [(id)r127 setFont:r126];
    r129 = [DAITheme primaryText];
    r130 = [(id)r120 textLabel];
    r131 = [(id)r130 setTextColor:r129];
    r132 = [[UISegmentedControl alloc] initWithItems:@[@"关", @"标准", @"清透"]];
    r133 = [(id)r115 messageLongPressGlassMode];
    r134 = [(id)r132 setSelectedSegmentIndex:((r133 < 3) ? r133 : 0)];
    r135 = [(id)r132 setFrame:CGRectMake(0.0, 0.0, 148, 30)];
    r136 = [(id)r132 addTarget:((r92 == r93) ? 3 : 0) action:@selector(handleMsgLongPressGlassSegment:) forControlEvents:0x1000];
    r137 = [(id)r120 setAccessoryView:r132];
    goto label_0x11002c;
    r138 = [@selector(iconOnlyMode) objectForKeyedSubscript:@"type"];
    r139 = [(id)r138 isEqualToString:@"choice"];
    if (!r139) goto label_0x10fcdc;
    r140 = [@selector(iconOnlyMode) objectForKeyedSubscript:@"opts"];
    r141 = [@selector(iconOnlyMode) objectForKeyedSubscript:@"val"];
    r142 = [(id)r141 integerValue];
    if (((r142 >> 63) & 1)) goto label_0x10febc;
    r143 = [(id)r140 count];
    if (r142 >= r143) goto label_0x10febc;
    r144 = [(id)r140 objectAtIndexedSubscript:r142];
    goto label_0x10fedc;
    r145 = [0 chatQuickActionGlassEnabled];
    goto label_0x10fc00;
    r146 = [0 chatHideQuickActionBar];
    goto label_0x10fc00;
    r147 = [0 chatHidePushGuide];
    goto label_0x10fc00;
    r148 = [0 chatInputMarqueeEnabled];

label_0x10fc00: ;
    r149 = [(id)v0 makeSwitchCellWithTitle:v2 isOn:v3 tag:v4];
    goto label_0x1100e4;
    r150 = hook_or_fn_0x113ba8(@"DYInsChatPanelGlass", @"DYInsChatPanelGlassClear");
    goto label_0x10fc54;
    r151 = hook_or_fn_0x113ba8(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear", @"表情与加号面板液态", r150);

label_0x10fc54: ;
    r152 = [(id)v0 makeGlassChoiceCellWithTitle:v2 selectedIndex:v3 segTag:v4 infoTag:v5];
    goto label_0x1100e4;
    goto label_0x10ffe4;
    goto label_0x10ffe4;
    goto label_0x10ffe4;
    goto label_0x10ffe4;

label_0x10fcc4: ;
    goto label_0x10ffe4;

label_0x10fcdc: ;
    r153 = [@selector(iconOnlyMode) objectForKeyedSubscript:@"title"];
    r154 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:r153 detail:r105];
    goto label_0x1100e8;

label_0x10fd1c: ;
    r155 = [(id)r115 isEqualToString:@"filterRename"];
    if (!r155) goto label_0x11005c;
    r156 = [(id)r154 objectForKeyedSubscript:@"tab"];
    r157 = [(id)r156 integerValue];
    if (r157 hi 3) goto label_0x11010c;
    r158 = [@[@"全部", @"未读", @"置顶", @"群聊"] objectAtIndexedSubscript:r157];
    goto label_0x110114;
    r159 = [(id)r156 profileGridGlowEnabled];
    goto label_0x10ffe4;
    r160 = [(id)r156 profileStatsGlowEnabled];
    goto label_0x10ffe4;
    r161 = [(id)r156 profileGridGlassEnabled];
    goto label_0x10ffe4;
    r162 = [(id)r156 visibleProfileComponents];
    goto label_0x10ffe4;
    r163 = [(id)r156 profilePurifyEnabled];
    goto label_0x10ffe4;
    r164 = NSUserDefaults.standardUserDefaults;
    r165 = [(id)r164 boolForKey:@"DYInsProfileHideMixBar"];
    r166 = [((r92 == r93) ? 3 : 0) makeSwitchCellWithTitle:@"隐藏私密与合集横条" isOn:r165 tag:0x7d5];
    goto label_0x110028;
    r167 = [(id)r164 visibleProfileComponents];
    goto label_0x10ffe4;
    r168 = [(id)r164 visibleProfileComponents];
    goto label_0x10ffe4;
    r169 = [(id)r164 visibleProfileComponents];
    goto label_0x10ffe4;

label_0x10febc: ;
    r170 = [(id)r158 firstObject];
    if (!1) goto label_0x10feec;

label_0x10feec: ;
    if (0) goto label_0x10f764;
    goto label_0x10f768;
    r171 = [1 showCountdownBar];
    goto label_0x10ffe4;
    r172 = [1 showBoardPiecesCard];
    goto label_0x10ffe4;
    r173 = [1 showCoupleCard];
    goto label_0x10ffe4;
    r174 = [1 showBubbleWall];
    if (r174) goto label_0x10fff8;

label_0x10ff60: ;
    r175 = [1 messageInteractIconImage];
    goto label_0x110018;
    r176 = [(id)r175 showDailySkylightCard];
    goto label_0x10ffe4;
    r177 = [(id)r175 showBubbleWall];
    goto label_0x10ffe4;
    r178 = [(id)r175 showBubbleWall];
    if (!r178) goto label_0x10fff8;
    r179 = [(id)r175 bubbleWallGravityEnabled];

label_0x10ffe4: ;
    r180 = [(id)v0 makeSwitchCellWithTitle:v2 isOn:v3 tag:v4];
    goto label_0x1100f0;

label_0x10fff8: ;
    r181 = [(id)r175 messageDressIconImage];

label_0x110018: ;
    r182 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:v2 detail:v3];

label_0x110028: ;

label_0x11002c: ;
    goto label_0x1100ec;

label_0x110038: ;
    r183 = [@[@"自定义共享壁纸", @"封面全屏延展流光"] firstObject];

label_0x11004c: ;
    goto label_0x1100d0;

label_0x11005c: ;
    r184 = [(id)r175 isEqualToString:@"chTitle"];
    if (!r184) goto label_0x11017c;
    r185 = [(id)r175 channelCustomTitle];
    r186 = [(id)r185 length];
    r187 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:@"频道标题自定义" detail:((r186 == 0) ? @"My Channel" : r185)];
    goto label_0x110284;

label_0x1100b0: ;
    r188 = [@[@"羁绊纪念日", @"时间胶囊", @"拾光日签", @"心情电台", @"光点打卡", @"玻璃时钟"] firstObject];

label_0x1100c4: ;

label_0x1100d0: ;

label_0x1100d8: ;
    r189 = [(id)v0 makeActionCellWithTitle:v2 detail:v3];

label_0x1100e4: ;

label_0x1100e8: ;

label_0x1100ec: ;
    return v0;

label_0x11010c: ;

label_0x110114: ;
    r190 = [(id)r33 messageFilterTitleForTab:v0];
    r191 = [NSString stringWithFormat:@"顶部筛选「%@」名称"];
    r192 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:r191 detail:r190];
    goto label_0x11028c;

label_0x11017c: ;
    r193 = [0 isEqualToString:@"chPillMat"];
    if (!r193) goto label_0x1102a4;
    r194 = [[r105[0xd10] alloc] initWithStyle:0 reuseIdentifier:0];
    r195 = [DAITheme cardBg];
    r196 = [(id)r194 setBackgroundColor:r195];
    r197 = [(id)r194 setSelectionStyle:0];
    r198 = [(id)r194 textLabel];
    r199 = [(id)r198 setText:@"左侧分组栏材质"];
    r200 = [UIFont systemFontOfSize:@"左侧分组栏材质" weight:0];
    r201 = [(id)r194 textLabel];
    r202 = [(id)r201 setFont:r200];
    r203 = [DAITheme primaryText];
    r204 = [(id)r194 textLabel];
    r205 = [(id)r204 setTextColor:r203];
    r206 = [[UISegmentedControl alloc] initWithItems:@[@"磨砂", @"标准", @"清透"]];
    r207 = [(id)r33 channelPillGlassStyle];
    r208 = [(id)r206 setSelectedSegmentIndex:((r207 < 3) ? r207 : 0)];
    r209 = [(id)r206 setFrame:CGRectMake(0.0, 0.0, 148, 30)];
    r210 = [(id)r206 addTarget:((r92 == r93) ? 3 : 0) action:@selector(handleChannelPillGlassSegment:) forControlEvents:0x1000];
    r211 = [(id)r194 setAccessoryView:r206];

label_0x110288: ;
    if (0) goto label_0x10f784;
    goto label_0x1100f0;

label_0x1102a4: ;
    r212 = [0 isEqualToString:@"chCardMat"];
    if (!r212) goto label_0x1102fc;
    r213 = [(id)r33 channelCardGlassStyle];
    if (((r213 >> 63) & 1)) goto label_0x110354;
    r214 = [@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"] count];
    if (r213 >= r214) goto label_0x110354;
    r215 = [@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"] objectAtIndexedSubscript:r213];
    goto label_0x110368;

label_0x1102fc: ;
    r216 = [0 isEqualToString:@"railPos"];
    if (!r216) goto label_0x110378;
    r217 = [(id)r33 railPositionMode];
    if (((r217 >> 63) & 1)) goto label_0x1103a8;
    r218 = [@[@"右侧", @"左侧", @"底部", @"陀螺仪自动"] count];
    if (r217 >= r218) goto label_0x1103a8;
    r219 = [@[@"右侧", @"左侧", @"底部", @"陀螺仪自动"] objectAtIndexedSubscript:r217];
    goto label_0x1103bc;

label_0x110354: ;
    r220 = [@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"] firstObject];

label_0x110368: ;
    goto label_0x1103c8;

label_0x110378: ;
    r221 = [0 isEqualToString:@"railDock"];
    if (!r221) goto label_0x1103f4;
    r222 = [(id)r33 railDockedInList];
    goto label_0x10f5d4;

label_0x1103a8: ;
    r223 = [@[@"右侧", @"左侧", @"底部", @"陀螺仪自动"] firstObject];

label_0x1103bc: ;

label_0x1103c8: ;
    r224 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:v2 detail:v0];

label_0x1103ec: ;
    goto label_0x11028c;

label_0x1103f4: ;
    r225 = [(id)v0 isEqualToString:@"railListHeight"];
    if (!r225) goto label_0x110444;
    r226 = [(id)r33 railListHeight];
    if (r226 < 0xf0) goto label_0x110484;
    r227 = [NSString stringWithFormat:@"%ldpt"];
    goto label_0x11048c;

label_0x110444: ;
    r228 = [(id)v0 isEqualToString:@"railSep"];
    if (!r228) goto label_0x1104c0;
    r229 = [(id)r33 railSeparateRowCards];
    r230 = [((r92 == r93) ? 3 : 0) makeSwitchCellWithTitle:@"独立列表卡片" isOn:r229 tag:0xbcd];
    goto label_0x110628;

label_0x110484: ;

label_0x11048c: ;

label_0x110494: ;
    r231 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:v2 detail:@"自动铺满"];

label_0x1104ac: ;

label_0x1104b0: ;

label_0x1104b4: ;

label_0x1104b8: ;
    goto label_0x1103ec;

label_0x1104c0: ;
    r232 = [(id)v0 isEqualToString:@"railListMat"];
    if (!r232) goto label_0x110510;
    r233 = [(id)r33 railListGlassStyle];
    if (((r233 >> 63) & 1)) goto label_0x110634;
    r234 = [@[@"磨砂", @"标准液态", @"清透液态", @"无背景"] count];
    if (r233 >= r234) goto label_0x110634;
    r235 = [@[@"磨砂", @"标准液态", @"清透液态", @"无背景"] objectAtIndexedSubscript:r233];
    goto label_0x110648;

label_0x110510: ;
    r236 = [(id)v0 isEqualToString:@"railSelStyle"];
    if (!r236) goto label_0x110658;
    r237 = [[r105[0xd10] alloc] initWithStyle:0 reuseIdentifier:0];
    r238 = [DAITheme cardBg];
    r239 = [(id)r237 setBackgroundColor:r238];
    r240 = [(id)r237 setSelectionStyle:0];
    r241 = [(id)r237 textLabel];
    r242 = [(id)r241 setText:@"侧轨选中态样式"];
    r243 = [UIFont systemFontOfSize:@"侧轨选中态样式" weight:0];
    r244 = [(id)r237 textLabel];
    r245 = [(id)r244 setFont:r243];
    r246 = [DAITheme primaryText];
    r247 = [(id)r237 textLabel];
    r248 = [(id)r247 setTextColor:r246];
    r249 = [[UISegmentedControl alloc] initWithItems:@[@"纯色", @"标准", @"清透"]];
    r250 = [(id)r33 railSelectedStyle];
    r251 = [(id)r249 setSelectedSegmentIndex:((r250 < 3) ? r250 : 0)];
    r252 = [(id)r249 setFrame:CGRectMake(0.0, 0.0, 148, 30)];
    r253 = [(id)r249 addTarget:((r92 == r93) ? 3 : 0) action:@selector(handleRailSelectedStyleSegment:) forControlEvents:0x1000];
    r254 = [(id)r237 setAccessoryView:r249];

label_0x110628: ;
    goto label_0x11028c;

label_0x110634: ;
    r255 = [@[@"磨砂", @"标准液态", @"清透液态", @"无背景"] firstObject];

label_0x110648: ;
    goto label_0x110494;

label_0x110658: ;
    r256 = [(id)v0 isEqualToString:@"railCustom"];
    if (!r256) goto label_0x110690;
    r257 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:@"侧轨自定义文字 / 图标" detail:@"设置"];
    goto label_0x1104b4;

label_0x110690: ;
    r258 = [(id)v0 isEqualToString:@"frostBlur"];
    if (!r258) goto label_0x110718;
    r259 = [0 objectForKeyedSubscript:@"title"];
    r260 = [0 objectForKeyedSubscript:@"val"];
    r261 = [(id)r260 integerValue];
    r262 = [NSString stringWithFormat:@"%ld%%"];
    r263 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:r259 detail:r262];
    goto label_0x1104b0;

label_0x110718: ;
    r264 = [(id)v0 isEqualToString:@"frostTone"];
    if (!r264) goto label_0x110880;
    r265 = [[r105[0xd10] alloc] initWithStyle:0 reuseIdentifier:0];
    r266 = [DAITheme cardBg];
    r267 = [(id)r265 setBackgroundColor:r266];
    r268 = [(id)r265 setSelectionStyle:0];
    r269 = [(id)r260 objectForKeyedSubscript:@"title"];
    r270 = [(id)r265 textLabel];
    r271 = [(id)r270 setText:r269];
    r272 = [UIFont systemFontOfSize:r269 weight:0];
    r273 = [(id)r265 textLabel];
    r274 = [(id)r273 setFont:r272];
    r275 = [DAITheme primaryText];
    r276 = [(id)r265 textLabel];
    r277 = [(id)r276 setTextColor:r275];
    r278 = [[UISegmentedControl alloc] initWithItems:@[@"跟随", @"浅色", @"深色"]];
    r279 = [(id)r260 objectForKeyedSubscript:@"tone"];
    r280 = [(id)r279 integerValue];
    r281 = [(id)r278 setSelectedSegmentIndex:((r280 < 3) ? r280 : 0)];
    r282 = [(id)r260 objectForKeyedSubscript:@"tag"];
    r283 = [(id)r282 integerValue];
    r284 = [(id)r278 setTag:r283];
    r285 = [(id)r278 setFrame:CGRectMake(0.0, 0.0, 148, 30)];
    r286 = [(id)r278 addTarget:((r92 == r93) ? 3 : 0) action:@selector(handleFrostToneSegment:) forControlEvents:0x1000];
    r287 = [(id)r265 setAccessoryView:r278];
    goto label_0x1104ac;

label_0x110880: ;
    r288 = [(id)v0 isEqualToString:@"groupMgr"];
    if (!r288) goto label_0x11090c;
    r289 = [(id)r33 specialCareMemberIDsForStyle:0];
    r290 = [(id)r289 count];
    r291 = [(id)r33 customMessageGroupsForStyle:0];
    r292 = [(id)r291 count];
    r293 = [NSString stringWithFormat:@"特别关心%ld · 自定义%ld"];
    r294 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:@"分组排序 / 特别关心 / 新建分组" detail:r293];
    goto label_0x110624;

label_0x11090c: ;
    r295 = [(id)v0 isEqualToString:@"secRename"];
    if (!r295) goto label_0x110968;
    r296 = [(id)r295 objectForKeyedSubscript:@"sid"];
    r297 = [(id)r33 messageSectionTitleForId:r296 style:0];
    r298 = [(id)r296 isEqualToString:@"special"];
    if (!(r298 & 1)) goto label_0x110970;
    goto label_0x110a00;

label_0x110968: ;
    goto label_0x1104b8;

label_0x110970: ;
    r299 = [1 isEqualToString:@"pinned"];
    if (!(r299 & 1)) goto label_0x11098c;
    goto label_0x110a00;

label_0x11098c: ;
    r300 = [1 isEqualToString:@"friends"];
    if (!(r300 & 1)) goto label_0x1109a8;
    goto label_0x110a00;

label_0x1109a8: ;
    r301 = [1 isEqualToString:@"groups"];
    if (!(r301 & 1)) goto label_0x1109c4;
    goto label_0x110a00;

label_0x1109c4: ;
    r302 = [1 isEqualToString:@"system"];
    if (!(r302 & 1)) goto label_0x1109e0;
    goto label_0x110a00;
    r303 = [NSString stringWithFormat:@"自定义分组「%@」"];
    r304 = [((r92 == r93) ? 3 : 0) makeActionCellWithTitle:r303 detail:r297];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self mistRowDescriptorAtIndexPath:didSelectRowAtIndexPath];
    if (!r2) goto label_0x110a8c;
    r3 = [(id)r2 objectForKeyedSubscript:@"type"];
    r4 = [(id)r3 isEqualToString:@"ruler"];
    if (!r4) goto label_0x110c5c;
    r5 = [self presentMistRulerForDescriptor:r2];
    goto label_0x110c5c;
    r6 = [self kind];
    if (r6 != 4) goto label_0x110ac8;
    r7 = [self showsChatTimelineControls];
    if (!r7) goto label_0x110b80;
    r8 = [didSelectRowAtIndexPath section];
    if (r8 != 1) goto label_0x110b80;
    r9 = [didSelectRowAtIndexPath row];
    if (r9 != 2) goto label_0x110c5c;
    r10 = [self presentChatTimelineNickColorPicker];
    goto label_0x110c5c;
    r11 = [self kind];
    if (r11 != 5) goto label_0x110be4;
    r12 = [didSelectRowAtIndexPath section];
    if (r12 == 2) goto label_0x110c5c;
    r13 = [didSelectRowAtIndexPath section];
    if (r13 != 1) goto label_0x110c28;
    r14 = [self msgListStyleRowsForCurrentSelection];
    r15 = [didSelectRowAtIndexPath row];
    if (((r15 >> 63) & 1)) goto label_0x110bdc;
    r16 = [didSelectRowAtIndexPath row];
    r17 = [(id)r14 count];
    if (r16 >= r17) goto label_0x110bdc;
    r18 = [didSelectRowAtIndexPath row];
    r19 = [(id)r14 objectAtIndexedSubscript:r18];
    r20 = [(id)r19 objectForKeyedSubscript:@"k"];
    r21 = [(id)r20 isEqualToString:@"filterRename"];
    if (!r21) goto label_0x110d38;
    r22 = [(id)r19 objectForKeyedSubscript:@"tab"];
    r23 = [(id)r22 integerValue];
    r24 = [self presentRenameFilterTab:r23];
    goto label_0x110e40;

label_0x110b80: ;
    r25 = [self showsChatTimelineControls];
    r26 = [didSelectRowAtIndexPath section];
    if (r26 != ((r25 == 0) ? 1 : (1 + 1))) goto label_0x110c28;
    r27 = [self chatStyleTuningRows];
    r28 = [didSelectRowAtIndexPath row];
    r29 = [(id)r27 count];
    if (r28 >= r29) goto label_0x110bdc;
    r30 = [didSelectRowAtIndexPath row];
    r31 = [(id)r27 objectAtIndexedSubscript:r30];
    r32 = [self presentChatTuningRow:r31];
    goto label_0x110c5c;
    r33 = [self kind];
    if (r33 != 2) goto label_0x110c0c;
    r34 = [didSelectRowAtIndexPath section];
    if (r34) goto label_0x110c28;
    r35 = [didSelectRowAtIndexPath row];
    if (r35) goto label_0x110c5c;
    r36 = [self presentProfileBgModePicker];
    goto label_0x110c5c;
    r37 = [self kind];
    if (!r37) goto label_0x110c70;
    r38 = [self kind];
    if (r38 != 3) goto label_0x110c28;
    r39 = [didSelectRowAtIndexPath section];
    if (!r39) goto label_0x110c5c;
    r40 = [didSelectRowAtIndexPath row];
    r41 = [self selectedIndex];
    if (r40 == r41) goto label_0x110c5c;
    r42 = [didSelectRowAtIndexPath row];
    r43 = [self setSelectedIndex:r42];
    r44 = [tableView reloadData];
    r45 = [self selectedIndex];
    r46 = [self rebuildPreviewForIndex:r45];
    return;
    r47 = [didSelectRowAtIndexPath section];
    if (r47 == 3) goto label_0x110c5c;
    r48 = [didSelectRowAtIndexPath section];
    if (r48 != 1) goto label_0x110c9c;
    r49 = [didSelectRowAtIndexPath row];
    if (r49) goto label_0x110c5c;
    r50 = [self presentRenameMessageNavTitle];
    goto label_0x110c5c;
    r51 = [didSelectRowAtIndexPath section];
    if (r51 != 2) goto label_0x110c28;
    *&local_0x58 = /* weak */ self;
    r52 = [TKKSConfig shared];
    r53 = [(id)r52 showBubbleWall];
    r54 = [didSelectRowAtIndexPath row];
    if (!r54) goto label_0x110d8c;
    r55 = [didSelectRowAtIndexPath row];
    if (r55 != ((r53 == 0) ? 6 : (6 + 1))) goto label_0x110d98;
    r56 = hook_or_fn_0x053bb4(self, @"消息页装扮图标", 0, &local_0x30);
    goto label_0x110de4;

label_0x110d38: ;
    r57 = [(id)r20 isEqualToString:@"chTitle"];
    if (!r57) goto label_0x110d54;
    r58 = [self presentRenameChannelTitle];
    goto label_0x110e40;

label_0x110d54: ;
    r59 = [(id)r20 isEqualToString:@"chCardMat"];
    if (!r59) goto label_0x110d70;
    r60 = [self presentChannelCardGlassPicker];
    goto label_0x110e40;

label_0x110d70: ;
    r61 = [(id)r20 isEqualToString:@"railPos"];
    if (!r61) goto label_0x110df0;
    r62 = [self presentRailPositionPicker];
    goto label_0x110e40;

label_0x110d8c: ;
    r63 = [self presentBoardCardStylePicker];
    goto label_0x110de8;
    r64 = [didSelectRowAtIndexPath row];
    if (r64 != (&local_0x30 + 0x20)) goto label_0x110de8;
    r65 = hook_or_fn_0x053bb4(self, @"互动消息图标", 1, &local_0x8);
    goto label_0x110c5c;

label_0x110df0: ;
    r66 = [(id)r20 isEqualToString:@"railListHeight"];
    if (!r66) goto label_0x110e0c;
    r67 = [self presentRailListHeightRuler];
    goto label_0x110e40;

label_0x110e0c: ;
    r68 = [(id)r20 isEqualToString:@"railListMat"];
    if (!r68) goto label_0x110e28;
    r69 = [self presentRailListGlassPicker];
    goto label_0x110e40;

label_0x110e28: ;
    r70 = [(id)r20 isEqualToString:@"railCustom"];
    if (!r70) goto label_0x110e48;
    r71 = [self presentRailCustomItemPicker];
    goto label_0x110bd8;

label_0x110e48: ;
    r72 = [(id)r20 isEqualToString:@"frostBlur"];
    if (!r72) goto label_0x110ec0;
    r73 = [((r53 == 0) ? 6 : (6 + 1)) objectForKeyedSubscript:@"target"];
    r74 = [((r53 == 0) ? 6 : (6 + 1)) objectForKeyedSubscript:@"title"];
    r75 = [((r53 == 0) ? 6 : (6 + 1)) objectForKeyedSubscript:@"val"];
    r76 = [(id)r75 integerValue];
    r77 = [self presentFrostBlurRulerForTarget:r73 title:r74 currentVal:r76];
    goto label_0x110b78;

label_0x110ec0: ;
    r78 = [(id)r20 isEqualToString:@"groupMgr"];
    if (!r78) goto label_0x110edc;
    r79 = [self presentMessageGroupManager];
    goto label_0x110e40;

label_0x110edc: ;
    r80 = [(id)r20 isEqualToString:@"secRename"];
    if (!r80) goto label_0x110e40;
    r81 = [((r53 == 0) ? 6 : (6 + 1)) objectForKeyedSubscript:@"sid"];
    r82 = [self presentRenameSectionId:r81];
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
    if (!DY_SDK_CALL(NSClassFromString, @"DIInsTextInputModalVC")) goto label_0x111090;
    r1 = [[DY_SDK_CALL(NSClassFromString, @"DIInsTextInputModalVC") alloc] init];
    r2 = [(id)r1 setValue:((title == 0) ? @"" : title) forKey:@"dialogTitle"];
    r3 = [(id)r1 setValue:((initialValue == 0) ? @"" : initialValue) forKey:@"initialText"];
    r4 = [(id)r1 setValue:((placeholder == 0) ? @"" : placeholder) forKey:@"placeholderText"];
    r5 = [(id)r1 setValue:@"恢复默认" forKey:@"resetTitle"];
    r6 = [(v29 - 0x88) copy];
    r7 = [(id)r1 setValue:r6 forKey:@"onReset"];
    r8 = [&local_0x90 copy];
    r9 = [(id)r1 setValue:r8 forKey:@"onSave"];
    r10 = [(id)r1 setModalPresentationStyle:5];
    r11 = [(id)r1 setModalTransitionStyle:2];
    r12 = [self presentViewController:r1 animated:1 completion:0];
    goto label_0x1111bc;

label_0x111090: ;
    r13 = [UIAlertController alertControllerWithTitle:title message:0 preferredStyle:1];
    r14 = [(id)r13 addTextFieldWithConfigurationHandler:&local_0x60];
    r15 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r16 = [(id)r13 addAction:r15];
    r17 = [UIAlertAction actionWithTitle:@"恢复默认" style:2 handler:&local_0x38];
    r18 = [(id)r13 addAction:r17];
    r19 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x8];
    r20 = [(id)r13 addAction:r19];
    r21 = [self presentViewController:r13 animated:1 completion:0];

label_0x1111bc: ;
    return;
}

// [0x1111dc..0x111270]
- (void)presentRenameMessageNavTitle {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageNavTitle];
    *&local_0x28 = /* weak */ self;
    r3 = [self presentTextPromptWithTitle:@"顶部「消息」文字自定义" placeholder:@"留空默认显示 消息" initialValue:r2 onApply:&local_0x0];
    return;
    r4 = __Unwind_Resume(r2, &local_0x28, @"顶部「消息」文字自定义", @"留空默认显示 消息");
    return;
}

// [0x111270..0x111304]
- (void)presentRenameChannelTitle {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 channelCustomTitle];
    *&local_0x28 = /* weak */ self;
    r3 = [self presentTextPromptWithTitle:@"频道标题自定义" placeholder:@"留空默认显示 My Channel" initialValue:r2 onApply:&local_0x0];
    return;
    r4 = __Unwind_Resume(r2, &local_0x28, @"频道标题自定义", @"留空默认显示 My Channel");
    return;
}

// [0x111304..0x111364]
- (void)handleChannelPillGlassSegment:(id)handleChannelPillGlassSegment {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    r1 = [handleChannelPillGlassSegment selectedSegmentIndex];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setChannelPillGlassStyle:((v8 < 2) ? v8 : 2)];
    r4 = [self tableView];
    r5 = [(id)r4 reloadData];
    r6 = [self selectedIndex];
    [self rebuildPreviewForIndex:r6];
    return;
}

// [0x111364..0x111400]
- (void)handleFrostToneSegment:(id)handleFrostToneSegment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = [handleFrostToneSegment selectedSegmentIndex];
    r2 = [TKKSConfig shared];
    r3 = [handleFrostToneSegment tag];
    if (r3 != 0x1bbd) goto label_0x1113b0;
    r4 = [(id)r2 setChannelPillFrostTone:((v8 < 2) ? v8 : 2)];
    goto label_0x1113e4;
    r5 = [handleFrostToneSegment tag];
    if (r5 != 0x1bbe) goto label_0x1113cc;
    r6 = [(id)r2 setChannelCardFrostTone:((v8 < 2) ? v8 : 2)];
    goto label_0x1113e4;
    r7 = [handleFrostToneSegment tag];
    if (r7 != 0x1bbf) goto label_0x1113e4;
    r8 = [(id)r2 setRailListFrostTone:((v8 < 2) ? v8 : 2)];
    r9 = [self selectedIndex];
    r10 = [self rebuildPreviewForIndex:r9];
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
    r1 = hook_or_fn_0x4c3af8(self, ((title == 0) ? @"磨砂模糊度" : title), 10, 100);
    return;
    r2 = __Unwind_Resume(presentFrostBlurRulerForTarget, ((title == 0) ? @"磨砂模糊度" : title), 10, 100);
    return;
}

// [0x11152c..0x111668]
- (void)presentRailListHeightRuler {
    DYVal r1, r2, r4, r5, r6, r7, tmp3;
    DYVal v0, v29;
    *(v29 - 0x48) = /* weak */ self;
    r1 = UIScreen.mainScreen;
    r2 = [(id)r1 bounds];
    tmp3 = ((((0x5c0000 > 0xf0) ? 0x5c0000 : 240) < 0x320) ? ((0x5c0000 > 0xf0) ? 0x5c0000 : 240) : 800);
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 railListHeight];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railListGlassStyle];
    r3 = [NSMutableArray array];
    *&local_0x38 = /* weak */ self;
    r4 = [@[@"磨砂", @"标准液态", @"清透液态", @"无背景"] count];
    if (0 >= r4) goto label_0x111744;
    r5 = [@[@"磨砂", @"标准液态", @"清透液态", @"无背景"] objectAtIndexedSubscript:0];
    r6 = [DAIInsDialogAction actionWithTitle:r5 style:(r2 != 0) handler:&local_0x8];
    r7 = [(id)r3 addObject:r6];
    goto label_0x1116e4;
    r8 = [(id)r6 actionWithTitle:@"取消" style:3 handler:0];
    r9 = [(id)r3 addObject:r8];
    r10 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"square.stack.3d.up" title:@"消息列表容器材质" message:0 actions:r3];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 channelCardGlassStyle];
    r3 = [NSMutableArray array];
    *&local_0x38 = /* weak */ self;
    r4 = [@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"] count];
    if (0 >= r4) goto label_0x11188c;
    r5 = [@[@"彩色卡片", @"磨砂", @"标准液态", @"清透液态"] objectAtIndexedSubscript:0];
    r6 = [DAIInsDialogAction actionWithTitle:r5 style:(r2 != 0) handler:&local_0x8];
    r7 = [(id)r3 addObject:r6];
    goto label_0x11182c;
    r8 = [(id)r6 actionWithTitle:@"取消" style:3 handler:0];
    r9 = [(id)r3 addObject:r8];
    r10 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"square.stack.3d.up" title:@"右侧卡片材质" message:0 actions:r3];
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
    r1 = [handleMsgLongPressGlassSegment selectedSegmentIndex];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setMessageLongPressGlassMode:((v8 < 2) ? v8 : 2)];
    return;
}

// [0x111938..0x111980]
- (void)handleRailListGlassSegment:(id)handleRailListGlassSegment {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = [handleRailListGlassSegment selectedSegmentIndex];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setRailListGlassStyle:((v8 < 2) ? v8 : 2)];
    r4 = [self selectedIndex];
    [self rebuildPreviewForIndex:r4];
    return;
}

// [0x111980..0x1119c8]
- (void)handleRailSelectedStyleSegment:(id)handleRailSelectedStyleSegment {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = [handleRailSelectedStyleSegment selectedSegmentIndex];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setRailSelectedStyle:((v8 < 2) ? v8 : 2)];
    r4 = [self selectedIndex];
    [self rebuildPreviewForIndex:r4];
    return;
}

// [0x1119c8..0x111b10]
- (void)presentRailPositionPicker {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x38, local_0x8;
    DYVal v0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railPositionMode];
    r3 = [NSMutableArray array];
    *&local_0x38 = /* weak */ self;
    r4 = [@[@"右侧", @"左侧", @"底部（自动避让/补位底栏）", @"陀螺仪自动"] count];
    if (0 >= r4) goto label_0x111aa4;
    r5 = [@[@"右侧", @"左侧", @"底部（自动避让/补位底栏）", @"陀螺仪自动"] objectAtIndexedSubscript:0];
    r6 = [DAIInsDialogAction actionWithTitle:r5 style:(r2 != 0) handler:&local_0x8];
    r7 = [(id)r3 addObject:r6];
    goto label_0x111a44;
    r8 = [(id)r6 actionWithTitle:@"取消" style:3 handler:0];
    r9 = [(id)r3 addObject:r8];
    r10 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"sidebar.squares.right" title:@"侧轨停靠位置" message:0 actions:r3];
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
    r1 = [TKKSConfig shared];
    r2 = [NSMutableArray arrayWithObject:@[@"all", @"全部"]];
    r3 = [(id)r2 addObject:@[@"unread", @"未读"]];
    r4 = [(id)r1 messageSectionOrderForStyle:3];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf8) count:16];
    if (!r5) goto label_0x111c30;

label_0x111bac: ;

label_0x111bb0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x111bc0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x111bc0: ;
    r7 = [(id)r1 messageSectionTitleForId:v8[0] style:3];
    r8 = [NSArray arrayWithObjects:&local_0x178 count:2];
    r9 = [(id)r2 addObject:r8];
    if ((0 + 1) < r5) goto label_0x111bb0;
    r10 = [(id)r4 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf8) count:16];
    if (r10) goto label_0x111bac;
    r11 = [NSMutableArray array];
    *&local_0xa8 = /* weak */ self;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:&local_0xf8 count:16];
    if (!r12) goto label_0x111df0;

label_0x111c78: ;
    if ((*v8) == (*v8)) goto label_0x111c88;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x111c88: ;
    r14 = [v8[0] objectAtIndexedSubscript:0];
    r15 = [v8[0] objectAtIndexedSubscript:1];
    r16 = [(id)r1 railCustomLabelForGroupId:r14];
    r17 = [(id)r1 railCustomIconForGroupId:r14];
    if (!(r17 == 0)) goto label_0x111d28;
    r18 = [(id)r16 length];
    if (!r18) goto label_0x111d20;
    r19 = [NSString stringWithFormat:@" · 「%@」"];
    goto label_0x111d28;

label_0x111d20: ;
    r20 = [NSString stringWithFormat:@"%@%@"];
    r21 = [DAIInsDialogAction actionWithTitle:r20 style:1 handler:&local_0x28];
    r22 = [(id)r11 addObject:r21];
    if ((0 + 1) < r12) goto label_0x111c7c;
    r23 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:&local_0xf8 count:16];
    if (r23) goto label_0x111c78;
    r24 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r25 = [(id)r11 addObject:r24];
    r26 = [DAITheme presentInsActionsDialogFromViewController:r24 symbolName:@"square.and.pencil" title:@"侧轨自定义文字 / 图标" message:@"选择要自定义的分组按钮" actions:v6];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x111e58;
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
    r1 = [TKKSConfig shared];
    r2 = [NSString stringWithFormat:@"rail_grp_%@"];
    *(v29 - 0x70) = /* weak */ self;
    r3 = [NSMutableArray array];
    r4 = [DAIInsDialogAction actionWithTitle:@"自定义文字" style:0 handler:&local_0x80];
    r5 = [(id)r3 addObject:r4];
    r6 = [DAIInsDialogAction actionWithTitle:@"从相册选择自定义图标" style:1 handler:&local_0x48];
    r7 = [(id)r3 addObject:r6];
    r8 = [(id)r1 railCustomLabelForGroupId:presentRailCustomizeActionsForGroupId];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x112008;
    goto label_0x112024;
    r10 = [(id)r1 railCustomIconForGroupId:presentRailCustomizeActionsForGroupId];
    if (!r10) goto label_0x11209c;

label_0x112024: ;
    r11 = [DAIInsDialogAction actionWithTitle:@"清除图文恢复默认" style:2 handler:&local_0x8];
    r12 = [(id)r3 addObject:r11];

label_0x11209c: ;
    r13 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r14 = [(id)r3 addObject:r13];
    r15 = [NSString stringWithFormat:@"自定义「%@」"];
    r16 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"sparkles.rectangle.stack" title:r15 message:@"若同时设置图标与文字，优先显示自定义图标" actions:r3];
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
    r1 = [handleClassicPreviewLongPress state];
    if (r1 != 1) goto label_0x112240;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r3 = [(id)r2 impactOccurred];
    r4 = [[TKKSChatItem alloc] init];
    r5 = handleClassicPreviewLongPress.view;
    r6 = [(id)r5 accessibilityLabel];
    r7 = [(id)r4 setTitle:((r6 == 0) ? @"好友会话" : r6)];
    r8 = handleClassicPreviewLongPress.view;
    r9 = handleClassicPreviewLongPress.view;
    r10 = [handleClassicPreviewLongPress locationInView:r9];
    r11 = [self showPreviewLongPressMenuForItem:r4 anchorView:r8 point:v4];

label_0x112240: ;
    return;
}

// [0x11224c..0x1122e8]
- (void)dismissPreviewLongPressMenu:(id)dismissPreviewLongPressMenu {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [self stageCard];
    r2 = [(id)r1 viewWithTag:0x17dcd];
    if (!r2) goto label_0x1122dc;
    r3 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;

label_0x1122dc: ;
    return;
}

// [0x1122e8..0x112318]
- (void)handlePreviewLongPressItemTap:(id)handlePreviewLongPressItemTap {
    DYVal r1, r2, r3;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self dismissPreviewLongPressMenu:0];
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
    r1 = [self stageCard];
    if (!r1) goto label_0x112a90;
    r2 = [self stageCard];
    r3 = [(id)r2 viewWithTag:0x17dcd];
    r4 = [(id)r3 removeFromSuperview];
    r5 = [self stageCard];
    r6 = [(id)r5 bounds];
    r7 = [[UIView alloc] initWithFrame:CGRectMake(showPreviewLongPressMenuForItem, anchorView, point, d3)];
    r8 = [(id)r7 setTag:0x17dcd];
    r9 = [UIColor colorWithWhite:0x17dcd alpha:anchorView];
    r10 = [(id)r7 setBackgroundColor:r9];
    r11 = [(id)r7 setAlpha:0.0];
    r12 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissPreviewLongPressMenu:)];
    r13 = [(id)r7 addGestureRecognizer:r12];
    r14 = [self stageCard];
    if (!anchorView) goto label_0x112440;
    r15 = [anchorView convertPoint:r14 toView:@selector(dismissPreviewLongPressMenu:)];
    goto label_0x112468;
    r16 = [(id)r14 bounds];
    r17 = [self stageCard];
    r18 = [(id)r17 bounds];
    r19 = [@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]] count];
    r20 = [self stageCard];
    r21 = [(id)r20 bounds];
    r22 = [self stageCard];
    r23 = [(id)r22 bounds];
    r24 = [[UIView alloc] initWithFrame:CGRectMake((((d3 * 0.5) - (0.0 * 44)) + -10), -10, 176, d3)];
    r25 = [(id)r24 layer];
    r26 = [(id)r25 setCornerRadius:18];
    r27 = [(id)r24 layer];
    r28 = [(id)r27 setCornerCurve:(*kCACornerCurveContinuous)];
    r29 = [(id)r24 setClipsToBounds:1];
    r30 = [TKKSConfig shared];
    r31 = [(id)r30 messageLongPressGlassMode];
    r32 = [self stageCard];
    r33 = [(id)r32 traitCollection];
    r34 = [(id)r33 userInterfaceStyle];
    if (r31 < 1) goto label_0x112714;
    r35 = hook_or_fn_0x038560(r32, 26, 0, 0);
    if (!r35) goto label_0x112618;
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x112618;
    r36 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    r37 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r36, 0, 0);
    if (!(r37 & 1)) goto label_0x112618;
    r38 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", r36, 0, 0);
    r39 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r38, (r31 == 2));
    if (!r39) goto label_0x112618;
    r40 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r38, (r31 == 2), 0);
    r41 = DY_SDK_CALL(objc_opt_respondsToSelector, r39, r40, (r31 == 2), 0);
    if (!(r41 & 1)) goto label_0x11263c;
    r42 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r40, (r31 == 2), 0);
    r43 = objc_msgSend(r39, r42, 1);
    goto label_0x11263c;

label_0x112618: ;
    r44 = [UIBlurEffect effectWithStyle:((r31 == 2) ? 6 : (6 + 1))];
    r45 = [[UIVisualEffectView alloc] initWithEffect:r44];
    r46 = [(id)r24 bounds];
    r47 = [(id)r45 setFrame:CGRectMake(d0, d1, d2, d3)];
    r48 = [(id)r45 setAutoresizingMask:18];
    r49 = [(id)r45 layer];
    r50 = [(id)r49 setCornerRadius:18];
    r51 = [(id)r45 setClipsToBounds:1];
    r52 = [(id)r24 addSubview:r45];
    r53 = [(id)r24 layer];
    r54 = [(id)r53 setBorderWidth:0.7];
    r55 = [UIColor colorWithWhite:r45 alpha:v3];
    r56 = [(id)r55 CGColor];
    r57 = [(id)r24 layer];
    r58 = [(id)r57 setBorderColor:r56];
    if (r34 == 2) goto label_0x112760;
    goto label_0x112778;

label_0x112714: ;
    if (r34 != 2) goto label_0x11272c;
    goto label_0x112734;

label_0x11272c: ;

label_0x112734: ;
    r59 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r60 = [(id)r24 setBackgroundColor:r59];
    if (r34 != 2) goto label_0x112774;

label_0x112760: ;
    goto label_0x11278c;

label_0x112774: ;

label_0x112778: ;

label_0x11278c: ;
    r61 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r62 = [(id)r61 colorWithAlphaComponent:v2];
    r63 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r64 = [@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]] count];
    if (0 >= r64) goto label_0x1129bc;
    r65 = [@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]] count];
    r66 = [UIButton buttonWithType:1];
    r67 = [(id)r66 setFrame:CGRectMake(0.0, (14 * 44), 176, 44)];
    r68 = [(id)r66 addTarget:self action:v3 forControlEvents:64];
    if (0 != (r65 - 1)) goto label_0x112868;
    r69 = [UIColor systemRedColor];
    goto label_0x112870;

label_0x112868: ;
    r70 = [[UILabel alloc] initWithFrame:CGRectMake(16, 0.0, d2, 44)];
    r71 = [@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]] objectAtIndexedSubscript:0];
    r72 = [(id)r71 objectAtIndexedSubscript:1];
    r73 = [(id)r70 setText:r72];
    r74 = [UIFont systemFontOfSize:r72 weight:v3];
    r75 = [(id)r70 setFont:r74];
    r76 = [(id)r70 setTextColor:r61];
    r77 = [(id)r66 addSubview:r70];
    r78 = [@[@[@"pin", @"置顶聊天"], @[@"envelope.badge", @"标记未读"], @[@"bell.slash", @"消息免打扰"], @[@"trash", @"删除对话"]] objectAtIndexedSubscript:0];
    r79 = [(id)r78 objectAtIndexedSubscript:0];
    r80 = [UIImage systemImageNamed:r79 withConfiguration:v3];
    r81 = [(id)r80 imageWithRenderingMode:2];
    r82 = [[UIImageView alloc] initWithImage:r81];
    r83 = [(id)r82 setTintColor:r61];
    r84 = [(id)r82 setContentMode:1];
    r85 = [(id)r82 setFrame:CGRectMake(144, 13, 18, 18)];
    r86 = [(id)r66 addSubview:r82];
    if (!0) goto label_0x112990;
    r87 = [[UIView alloc] initWithFrame:CGRectMake(14, 0.0, 18, 0.5)];
    r88 = [(id)r87 setBackgroundColor:r62];
    r89 = [(id)r66 addSubview:r87];

label_0x112990: ;
    r90 = [(id)r24 addSubview:r66];
    goto label_0x1127fc;
    r91 = [(id)r66 addSubview:r24];
    r92 = [self stageCard];
    r93 = [(id)r92 addSubview:r66];
    r94 = [self stageCard];
    r95 = [(id)r94 bringSubviewToFront:r66];
    r96 = DY_SDK_CALL(CGAffineTransformMakeScale, r94, r66);
    r97 = [(id)r24 setTransform:&local_0x80];
    r98 = [UIView animateWithDuration:0x20000 delay:&local_0x50 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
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
    if (presentRenameFilterTab hi 3) goto label_0x112ae0;
    r1 = [@[@"全部", @"未读", @"置顶", @"群聊"] objectAtIndexedSubscript:presentRenameFilterTab];
    goto label_0x112ae8;

label_0x112ae0: ;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 messageFilterTitleForTab:presentRenameFilterTab];
    *&local_0x38 = /* weak */ self;
    r4 = [NSString stringWithFormat:@"自定义「%@」名称"];
    r5 = [NSString stringWithFormat:@"留空默认显示 %@"];
    r6 = [(id)r3 isEqualToString:@"分组"];
    r7 = [self presentTextPromptWithTitle:r4 placeholder:r5 initialValue:((r6 != 0) ? @"" : r3) onApply:&local_0x8];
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
    r1 = presentRenameSectionId.length;
    if (!r1) goto label_0x112cc8;
    r2 = [TKKSConfig shared];
    r3 = [self kind];
    if (r3 != 5) goto label_0x112c20;
    r4 = [self selectedIndex];
    goto label_0x112c24;

label_0x112c20: ;
    r5 = [(id)r2 messageSectionTitleForId:presentRenameSectionId style:0];
    *(v29 - 0x38) = /* weak */ self;
    r6 = [NSString stringWithFormat:@"重命名「%@」"];
    r7 = [self presentTextPromptWithTitle:r6 placeholder:@"输入分组名称（留空恢复默认）" initialValue:r5 onApply:&local_0x10];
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
    if (!DY_SDK_CALL(NSClassFromString, @"DIDYskinMessageGroupManagerVC")) goto label_0x112e04;
    r1 = [[DY_SDK_CALL(NSClassFromString, @"DIDYskinMessageGroupManagerVC") alloc] init];
    r2 = [self kind];
    if (r2 != 5) goto label_0x112d30;
    r3 = [self selectedIndex];
    goto label_0x112d34;

label_0x112d30: ;

label_0x112d34: ;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setGroupStyleScope:");
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r4);
    if (!(r5 & 1)) goto label_0x112d50;
    r6 = objc_msgSend(r1, r4, 0);
    *&local_0x28 = /* weak */ self;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"setOnDidChange:", self, 0);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r7, 0);
    if (!(r8 & 1)) goto label_0x112da4;
    r9 = objc_msgSend(r1, r7, &local_0x0);

label_0x112da4: ;
    r10 = [self navigationController];
    if (!r10) goto label_0x112dd8;
    r11 = [self navigationController];
    r12 = [(id)r11 pushViewController:r1 animated:1];
    goto label_0x112df8;

label_0x112dd8: ;
    r13 = [[UINavigationController alloc] initWithRootViewController:r1];
    r14 = [(id)r13 setModalPresentationStyle:1];
    r15 = [self presentViewController:r13 animated:1 completion:0];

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

// [0x1131d4..0x113238]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
