// ============================================================================
//  DY778LAPanel.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPanel : DY778LAPage
//  Layout    : Binary Class @ 0x884990 | Instance Size: 136 bytes
//  Members   : 22 ivars, 22 properties, 84 methods, 13 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DY778LAAnchorCell, DY778LAClient, DY778LAClubSession, DY778LAJumpPrompt, DY778LAPKMonitor, DY778LAPKPage, DY778LARoomTransfer, DY778LAStateCell (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x272ac0..0x272ae4]
DYVal hook_or_fn_0x272ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(check));
    return *(arg0 + 0x20);
}

// [0x27610c..0x27623c] // Refs: NSIndexPath
DYVal hook_or_fn_0x27610c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3, v30;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(arg0[0x20], @selector(table));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    if (!arg0[0x28]) goto label_0x2761d8;
    r5 = DYMsg(arg0[0x30], @selector(valueForKey:), @"key");
    r6 = DYMsg(r5, @selector(indexOfObject:), arg0[0x28]);
    if (r6 == 9223372036854775807) goto label_0x2761d8;
    r7 = DYMsg(arg0[0x20], @selector(table));
    r8 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r6, 1);
    r9 = DYMsg(r7, @selector(rectForRowAtIndexPath:), r8);
    r10 = DYCallSDK(CGRectGetMinY, r9, v30, r8, 1);

label_0x2761d8: ;
    r11 = DYMsg(arg0[0x20], @selector(table));
    r12 = DYMsg(r11, @selector(contentSize));
    r13 = DYMsg(arg0[0x20], @selector(table));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYMsg(arg0[0x20], @selector(table));
    r16 = DYMsg(r15, @selector(setContentOffset:animated:), 0, v3);
    return r15;
}

// [0x27623c..0x2762a0]
DYVal hook_or_fn_0x27623c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(beginUpdates));
    r3 = DYMsg(arg0[0x20], @selector(table));
    r4 = DYMsg(r3, @selector(endUpdates));
    r5 = DYMsg(arg0[0x20], @selector(table));
    r6 = DYMsg(r5, @selector(layoutIfNeeded));
    return r5;
}

// [0x2762a0..0x2762c4]
DYVal hook_or_fn_0x2762a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(openPK:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x2762c4..0x2762ec]
DYVal hook_or_fn_0x2762c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(showRoom:current:), arg0[0x20], arg0[0x30]);
    return *(arg0 + 0x28);
}

// [0x2762ec..0x276360]
DYVal hook_or_fn_0x2762ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x276324;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if (!(r1 & 1)) goto label_0x27632c;
    goto label_0x27634c;

label_0x276324: ;
    goto label_0x276350;
    r2 = DYMsg(*(0 + 0x20), @selector(entry));
    r3 = DYMsg(r2, @selector(contextValid));
    return r3;

label_0x27632c: ;
label_0x27634c: ;
label_0x276350: ;
    return (DYVal)DYVal();
}

// [0x276360..0x2763cc]
DYVal hook_or_fn_0x276360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r2 = DYMsg(r1, @selector(board));
    r3 = DYMsg(r2, @selector(joinRoom:reply:), arg1, arg2);
    return r3;
}

// [0x2763cc..0x27642c]
DYVal hook_or_fn_0x2763cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(cancelPrompt));
    r2 = DYMsg(*(arg0 + 0x20), @selector(table));
    r3 = DYCallSDK(UIAccessibilityPostNotification, DYVal(UIAccessibilityLayoutChangedNotification), r2, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x27642c..0x276468]
DYVal hook_or_fn_0x27642c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(jumpFrom:anchor:), *(arg0 + 0x30), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x276468..0x276ad8] // Refs: DY778LiveRoomRoute, NSDictionary, TKKSChatBackingState
DYVal hook_or_fn_0x276468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x30, local_0x70, local_0x88;
    DYVal stack_chk_guard, v0, v29;
    if (!*(arg0 + 0x30)) goto label_0x2767d8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(prompt));
    if (r1 != *(arg0 + 0x30)) goto label_0x2767d4;
    r2 = DYMsg(*(arg0 + 0x28), @selector(jumpRevision));
    if (r2 != arg0[0x38]) goto label_0x2767d4;
    r3 = DYMsg(*(arg0 + 0x28), @selector(stopped));
    if (r3) goto label_0x2767d4;
    r4 = DYMsg(*(arg0 + 0x28), @selector(entry));
    r5 = DYMsg(r4, @selector(contextValid));
    if (!r5) goto label_0x2767d8;
    r6 = DYMsg(*(arg0 + 0x28), @selector(jumpRevision));
    r7 = DYMsg(*(arg0 + 0x28), @selector(setJumpRevision:), (r6 + 1));
    r8 = DYMsg(*(arg0 + 0x28), @selector(rowForAnchor:), arg0[0x20]);
    r9 = DYMsg(*(arg0 + 0x28), @selector(entry));
    r10 = DYMsg(r9, @selector(room));
    if (!r8) goto label_0x2765e8;
    r11 = hook_or_fn_0x296290(arg0[0x20], r8, arg0[0x20], arg3);
    if (!r11) goto label_0x2765e8;
    r12 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"live");
    if (!r12) goto label_0x2765a8;
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"live");
    r14 = DYMsg(r13, @selector(boolValue));
    if (!r14) goto label_0x2767f4;

label_0x2765a8: ;
    r15 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"error");
    if (!r15) goto label_0x276800;
    r16 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"error");
    goto label_0x2765f0;

label_0x2765e8: ;
    if (!@"榜单已更新，请重新选择主播") goto label_0x27661c;
    r17 = DYMsg(*(arg0 + 0x28), @selector(jumpFailed:prompt:retry:), @"榜单已更新，请重新选择主播", *(arg0 + 0x30), 0);
    goto label_0x2767d0;

label_0x27661c: ;
    r18 = DYMsg(v0, @selector(entry));
    r19 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"sec");
    r20 = hook_or_fn_0x2a18cc(r19, @"sec");
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x276668;
    goto label_0x276698;
    r22 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"sec");
    r23 = hook_or_fn_0x2a18cc(r22, @"sec");
    r24 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"room");
    r25 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r26 = hook_or_fn_0x2a1c1c(r25, @"uid");
    if (r26) goto label_0x276718;
    r27 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r28 = hook_or_fn_0x2a18cc(r27, @"uid");

label_0x276718: ;
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x70, 3);
    if (r26) goto label_0x276750;
    if (!g_data_0x88e5f0) goto label_0x276778;
    goto label_0x2767ac;

label_0x276778: ;
    r30 = DYMsg(r18, @selector(host));
    r31 = DYMsg(objc_getClass("DY778LiveRoomRoute"), @selector(startIssueFrom:), r30);
    if (!r31) goto label_0x2768f4;
    r32 = DYMsg(*(arg0 + 0x28), @selector(jumpFailed:prompt:retry:), r31, *(arg0 + 0x30), 1);
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x276ad4;
    return arg1;

label_0x2767f4: ;
    goto label_0x2765f0;

label_0x276800: ;
    r33 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"live");
    r34 = DYMsg(r33, @selector(boolValue));
    if (!r34) goto label_0x276928;
    r35 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"roomOwnerUID");
    r36 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"roomOwnerSec");
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    r38 = hook_or_fn_0x296290(r29, r37, (v29 - 0x70), (v29 - 0x80));
    if (!r38) goto label_0x276934;
    r39 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"room");
    r40 = hook_or_fn_0x2a1c1c(r39, r37, @"room", (v29 - 0x80));
    if (!r40) goto label_0x2769f4;
    r41 = DYMsg(r18, @selector(isEqual:), r40);
    if (!(r41 & 1)) goto label_0x276a00;
    goto label_0x276ac8;

label_0x2768f4: ;
    r42 = DYMsg(r18, @selector(overlay));
    r43 = DYMsg(r42, @selector(presentingViewController));
    if (!r43) goto label_0x276940;
    goto label_0x276954;

label_0x276928: ;
    goto label_0x2765f0;

label_0x276934: ;
    goto label_0x276acc;

label_0x276940: ;
    r44 = DYMsg(r18, @selector(host));
    r45 = DYMsg(*(arg0 + 0x28), @selector(jumpToastToken));
    r46 = DYMsg(*(arg0 + 0x28), @selector(setJumpToastToken:), 0);
    r47 = DYMsg(r18, @selector(overlay));
    r48 = DYMsg(r47, @selector(closeAnimated:completion:), 0, &local_0x30);
    goto label_0x2767c0;

label_0x2769f4: ;
    goto label_0x276ac8;
    r49 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"room");
    r50 = hook_or_fn_0x295c5c(r49, @"room");
    if (!r50) goto label_0x276a44;
    r51 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"room");
    r52 = DYMsg(r45, @selector(isEqual:), r51);
    if (!r52) goto label_0x276ab8;

label_0x276a44: ;
    r53 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"room");
    r54 = hook_or_fn_0x295c5c(r53, @"room");
    if (!r54) goto label_0x276a90;
    r55 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"room");
    r56 = DYMsg(r45, @selector(isEqual:), r55);
    goto label_0x276a94;

label_0x276a90: ;
    if (!r50) goto label_0x276aa4;
    if ((0 & 1)) goto label_0x276ac0;
    goto label_0x276ac8;

label_0x276ac0: ;
    goto label_0x2765f0;

label_0x276ad4: ;

label_0x2765f0: ;
label_0x276668: ;
label_0x276698: ;
label_0x276750: ;
label_0x2767ac: ;
label_0x2767c0: ;
label_0x2767d0: ;
label_0x2767d4: ;
label_0x2767d8: ;
label_0x276954: ;
label_0x276a00: ;
label_0x276a94: ;
label_0x276aa4: ;
label_0x276ab8: ;
label_0x276ac8: ;
label_0x276acc: ;
    return (DYVal)DYVal();
}

// [0x276ad8..0x276b8c]
DYVal hook_or_fn_0x276ad8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x28)) goto label_0x276b7c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(prompt));
    if (r1 != *(arg0 + 0x28)) goto label_0x276b78;
    r2 = DYMsg(*(arg0 + 0x20), @selector(jumpRevision));
    if (r2 != arg0[0x30]) goto label_0x276b78;
    r3 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r3 & 1)) goto label_0x276b7c;
    r4 = DYMsg(*(arg0 + 0x20), @selector(jumpRevision));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setJumpRevision:), (r4 + 1));
    r6 = DYMsg(*(arg0 + 0x20), @selector(jumpClient));
    r7 = DYMsg(r6, @selector(cancel));
    r8 = DYMsg(*(arg0 + 0x20), @selector(setJumpClient:), 0);
    r9 = DYMsg(*(arg0 + 0x20), @selector(jumpFailed:prompt:retry:), @"确认直播间超时，请重试", *(arg0 + 0x28), 1);
    goto label_0x276b7c;
    return *(arg0 + 0x20);

label_0x276b78: ;
label_0x276b7c: ;
    return (DYVal)DYVal();
}

// [0x276b8c..0x276c38] // Refs: NSDictionary
DYVal hook_or_fn_0x276b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x276bf0;
    r1 = DYMsg(arg2, @selector(localizedDescription));
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    goto label_0x276c04;

label_0x276bf0: ;
    r3 = hook_or_fn_0x2a388c(arg1);
    r4 = (arg0[0x20][0x10])(arg0[0x20], r3);
    if (!arg2) goto label_0x276c18;
    if (stack_chk_guard != stack_chk_guard) goto label_0x276c34;
    return arg1;

label_0x276c34: ;

label_0x276c04: ;
label_0x276c18: ;
    return (DYVal)DYVal();
}

// [0x276c38..0x276f84] // Refs: DY778LARoomTransfer, DY778LiveRoomRoute, NSNotificationCenter, NSProcessInfo
DYVal hook_or_fn_0x276c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    r1 = DYMsg(arg0[0x20], @selector(contextValid));
    if (!r1) goto label_0x276f04;
    r2 = DYMsg(arg0[0x28], @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x276f00;
    r4 = DYMsg(arg0[0x28], @selector(presentedViewController));
    if (r4) goto label_0x276f04;
    r5 = DYMsg(arg0[0x20], @selector(host));
    r6 = DYMsg(arg0[0x20], @selector(room));
    if (!g_data_0x88e5f0) goto label_0x276d10;
    r7 = DYMsg(g_data_0x88e5f0, @selector(toastToken));
    r8 = DYMsg(r7, @selector(isEqual:), arg0);
    if ((r8 & 1)) goto label_0x276f44;
    if (g_data_0x88e5f0) goto label_0x276f30;
    r9 = hook_or_fn_0x302d00(r5, r6, arg0, arg3);
    if (!r9) goto label_0x276f30;
    r10 = DYMsg(objc_getClass("DY778LiveRoomRoute"), @selector(canStartFrom:), r5);
    if (!r10) goto label_0x276f30;
    r11 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"room");
    r12 = hook_or_fn_0x2a1c1c(r11, r6, @"room", arg3);
    if (!r12) goto label_0x276f2c;
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"ownerID");
    r14 = hook_or_fn_0x2a1c1c(r13, r6, @"ownerID", arg3);
    if (!r14) goto label_0x276f30;
    r15 = DYMsg(objc_getClass("DY778LARoomTransfer"), @selector(new));
    r16 = DYMsg(r15, @selector(setSource:), r5);
    r17 = DYMsg(r5, @selector(viewIfLoaded));
    r18 = DYMsg(r17, @selector(window));
    r19 = DYMsg(r15, @selector(setWindow:), r18);
    r20 = DYMsg(r15, @selector(setRoom:), r6);
    r21 = DYMsg(r15, @selector(setTarget:), r4);
    r22 = hook_or_fn_0x191df0(r21, r6, r4, arg3);
    r23 = DYMsg(r15, @selector(setAccount:), ((r22 == 0) ? DYVal(@"" ) : DYVal(r22)));
    r24 = DYMsg(r15, @selector(setRevision:), g_data_0x88e660);
    r25 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r26 = DYMsg(r25, @selector(systemUptime));
    r27 = DYMsg(r15, @selector(setDeadline:), g_data_0x88e660);
    r28 = DYMsg(r15, @selector(setToastToken:), arg0);
    g_data_0x88e5f0 = r15;
    r29 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r30 = DYMsg(r29, @selector(addObserver:selector:name:object:), r15, @selector(cancel), DYVal(UIApplicationWillResignActiveNotification), 0);
    r31 = DYMsg(r15, @selector(toastToken));
    r32 = hook_or_fn_0x192958(@"liveJump", r31, @"正在切换直播间…", 0);
    r33 = DYMsg(objc_getClass("DY778LiveRoomRoute"), @selector(startFrom:target:), r5, r4);
    r34 = DYMsg(r15, @selector(setRoute:), r33);
    r35 = DYMsg(r15, @selector(route));
    if (!r35) goto label_0x276f64;
    r36 = DYMsg(r15, @selector(check));
    goto label_0x276f7c;

label_0x276f04: ;
    return hook_or_fn_0x192d90(@"liveJump", arg0[0x30], @"当前界面已变化，请重新选择直播间", 0);
    r37 = hook_or_fn_0x192d90(@"liveJump", arg0, @"当前无法切换直播间，请稍后再试", 0);
    return r5;

label_0x276f64: ;
    r38 = DYMsg(r15, @selector(finishToast:success:), @"暂时无法启动直播间切换，请稍后重试", 0);
    r39 = DYMsg(r15, @selector(cancel));
    goto label_0x276f44;

label_0x276d10: ;
label_0x276f00: ;
label_0x276f2c: ;
label_0x276f30: ;
label_0x276f44: ;
label_0x276f7c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPanel

@implementation DY778LAPanel

// [0x272ae4..0x272da8] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPanel")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(heading));
    r3 = DYMsg(r2, @selector(setText:), @"直播数据分析");
    r4 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r5 = DYMsg(self, @selector(setClient:), r4);
    r6 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r7 = DYMsg(self, @selector(setHotClient:), r6);
    r8 = hook_or_fn_0x2c24e4(@"全部刷新", @"arrow.clockwise", 0, self);
    r9 = DYMsg(self, @selector(setRefresh:), r8);
    r10 = DYMsg(self, @selector(actions));
    r11 = DYMsg(self, @selector(refresh));
    r12 = DYMsg(r10, @selector(addArrangedSubview:), r11);
    r13 = DYMsg(self, @selector(addCloseAction));
    r14 = DYMsg(self, @selector(table));
    r15 = DYMsg(objc_getClass("DY778LAAnchorCell"), @selector(class));
    r16 = DYMsg(r14, @selector(registerClass:forCellReuseIdentifier:), r15, @"anchor");
    r17 = DYMsg(self, @selector(table));
    r18 = DYMsg(objc_getClass("DY778LAStateCell"), @selector(class));
    r19 = DYMsg(r17, @selector(registerClass:forCellReuseIdentifier:), r18, @"empty");
    *&local_0x58 = /* weak */ self;
    r20 = DYMsg(self, @selector(entry));
    r21 = DYMsg(r20, @selector(board));
    r22 = DYMsg(r21, @selector(setChanged:), &local_0x30);
    r23 = DYMsg(objc_getClass("DY778LAPKMonitor"), @selector(new));
    r24 = DYMsg(self, @selector(setPkMonitor:), r23);
    r25 = DYMsg(self, @selector(pkMonitor));
    r26 = DYMsg(r25, @selector(setChanged:), &local_0x8);
    r27 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r28 = DYMsg(r27, @selector(addObserver:selector:name:object:), self, @selector(background), DYVal(UIApplicationWillResignActiveNotification), 0);
    r29 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r30 = DYMsg(r29, @selector(addObserver:selector:name:object:), self, @selector(foreground), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r31 = hook_or_fn_0x29c24c(r29, &local_0x58, self, @selector(foreground));
    r32 = DYMsg(self, @selector(setDisplaySnapshot:), r31);
    r33 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r34 = DYMsg(r33, @selector(addObserver:selector:name:object:), self, @selector(displayPreferencesChanged:), @"DYInsSparkPreferencesChangedNotification", 0);
    r35 = DYMsg(self, @selector(render:), 0);
    return;
    goto label_0x272d98;
    goto label_0x272d90;

label_0x272d90: ;
    goto label_0x272d9c;
    r36 = __Unwind_Resume(v0);

label_0x272d98: ;
label_0x272d9c: ;
    return;
}

// [0x272da8..0x272e50]
- (void)displayPreferencesChanged:(id)displayPreferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x272e18;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayPreferencesChanged);
    r3 = DYMsg(self, @selector(displaySnapshot));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if ((r4 & 1)) goto label_0x272e10;
    r5 = DYMsg(self, @selector(setDisplaySnapshot:), r2);
    r6 = DYMsg(self, @selector(setDisplayDirty:), 1);
    r7 = DYMsg(self, @selector(scheduleRender:), 1);

label_0x272e10: ;
    goto label_0x272e40;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);

label_0x272e40: ;
    return;

label_0x272e18: ;
    return;
}

// [0x272e50..0x272ec0]
- (id)displayRows {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x29c0fc(@"top100");
    if (!r1) goto label_0x272eb0;
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(board));
    r4 = DYMsg(r3, @selector(rows));
    goto label_0x272eb4;

label_0x272eb4: ;
    return NSArray0__struct;

label_0x272eb0: ;
    return (id)DYVal();
}

// [0x272ec0..0x272edc]
- (id)displayRow:(id)displayRow {
    return displayRow;
}

// [0x272edc..0x272f54]
- (void)scheduleRender:(BOOL)scheduleRender {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x272f4c;
    r2 = DYMsg(self, @selector(renderReordered));
    r3 = DYMsg(self, @selector(setRenderReordered:), scheduleRender);
    r4 = DYMsg(self, @selector(renderQueued));
    if ((r4 & 1)) goto label_0x272f4c;
    r5 = DYMsg(self, @selector(setRenderQueued:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r6 = DYCallSDK(dispatch_time, 0, 0x5f5e100, 1);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x0);

label_0x272f4c: ;
    return;
}

// [0x272f54..0x273040]
- (void)beginVisibleWork {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x273038;
    r2 = DYMsg(self, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x273038;
    r4 = DYMsg(self, @selector(started));
    if ((r2 & 1)) goto label_0x272fc4;
    r5 = DYMsg(self, @selector(displayDirty));
    if (!r5) goto label_0x273018;
    r6 = DYMsg(self, @selector(render:), 1);
    goto label_0x273018;
    r7 = DYMsg(self, @selector(setStarted:), 1);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(layoutIfNeeded));
    r10 = DYMsg(self, @selector(render:), 1);
    r11 = DYMsg(self, @selector(refreshAll));
    *&local_0x28 = /* weak */ self;
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x273018: ;
    r13 = DYMsg(self, @selector(hotTimer));
    if (r13) goto label_0x273038;
    r14 = DYMsg(self, @selector(startHotUpdates:), r2);

label_0x273038: ;
    return;

label_0x272fc4: ;
    return;
}

// [0x273040..0x273074]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPanel")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(beginVisibleWork));
    return;
}

// [0x273074..0x2730a4]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPanel")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(stopHotUpdates));
    return;
}

// [0x2730a4..0x273110]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self->_hotTimer, @selector(invalidate));
    r4 = DYMsg(self->_hotClient, @selector(cancel));
    r5 = DYMsg(self->_client, @selector(cancel));
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPanel")), @selector(dealloc));
    return;
}

// [0x273110..0x273230]
- (void)background {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x273134;
    return;

label_0x273134: ;
    r2 = DYMsg(self, @selector(cancelPrompt));
    r3 = DYMsg(self, @selector(stopHotUpdates));
    r4 = DYMsg(self, @selector(interrupted));
    if (!(r4 & 1)) goto label_0x27315c;
    goto label_0x273190;

label_0x27315c: ;
    r5 = DYMsg(self, @selector(entry));
    r6 = DYMsg(r5, @selector(board));
    r7 = DYMsg(r6, @selector(busy));
    if (!(r7 & 1)) goto label_0x273194;

label_0x273190: ;
    goto label_0x2731c4;

label_0x273194: ;
    r8 = DYMsg(self, @selector(entry));
    r9 = DYMsg(r8, @selector(board));
    r10 = DYMsg(r9, @selector(awaitingIdentity));

label_0x2731c4: ;
    r11 = DYMsg(self, @selector(setInterrupted:), v2);
    if (!1) goto label_0x2731d8;

label_0x2731d8: ;
    if ((r4 & 1)) goto label_0x2731e4;

label_0x2731e4: ;
    r12 = DYMsg(self, @selector(client));
    r13 = DYMsg(r12, @selector(cancel));
    r14 = DYMsg(self, @selector(entry));
    r15 = DYMsg(r14, @selector(board));
    r16 = DYMsg(r15, @selector(cancel));
    return;
}

// [0x273230..0x2732fc]
- (void)foreground {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x2732e4;
    r2 = DYMsg(self, @selector(interrupted));
    if (!r2) goto label_0x2732e4;
    r3 = DYMsg(self, @selector(entry));
    r4 = DYMsg(r3, @selector(overlay));
    r5 = DYMsg(r4, @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x2732d8;
    r7 = DYMsg(self, @selector(entry));
    r8 = DYMsg(r7, @selector(contextValid));
    if (!r8) goto label_0x2732e4;
    r9 = DYMsg(self, @selector(setInterrupted:), 0);
    r10 = DYMsg(self, @selector(refreshAll));
    goto label_0x2732e4;
    DYMsg(self, @selector(startHotUpdates:), 0);
    return;

label_0x2732d8: ;
label_0x2732e4: ;
    return;
}

// [0x2732fc..0x2733e0]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x27331c;
    return;
    r2 = DYMsg(self, @selector(setStopped:), 1);
    r3 = DYMsg(self, @selector(entry));
    r4 = DYMsg(r3, @selector(board));
    r5 = DYMsg(r4, @selector(setChanged:), 0);
    r6 = DYMsg(self, @selector(pkMonitor));
    r7 = DYMsg(r6, @selector(setChanged:), 0);
    r8 = DYMsg(self, @selector(stopHotUpdates));
    r9 = DYMsg(self, @selector(cancelPrompt));
    r10 = DYMsg(self, @selector(pk));
    r11 = DYMsg(r10, @selector(stop));
    r12 = DYMsg(self, @selector(client));
    r13 = DYMsg(r12, @selector(cancel));
    r14 = DYMsg(self, @selector(entry));
    r15 = DYMsg(r14, @selector(board));
    r16 = DYMsg(r15, @selector(cancel));
    return;

label_0x27331c: ;
    return;
}

// [0x2733e0..0x27346c]
- (void)lostContext {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x273400;
    return;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (!r3) goto label_0x273430;
    DYMsg(self, @selector(background));
    return;
    r4 = DYMsg(self, @selector(stop));
    r5 = DYMsg(self, @selector(entry));
    r6 = DYMsg(r5, @selector(overlay));
    r7 = DYMsg(r6, @selector(closeAnimated:), 0);
    return;

label_0x273400: ;
label_0x273430: ;
    return;
}

// [0x27346c..0x27352c]
- (void)refreshTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x27348c;
    return;

label_0x27348c: ;
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(contextValid));
    if (!(r3 & 1)) goto label_0x273518;
    r4 = DYMsg(self, @selector(client));
    r5 = DYMsg(r4, @selector(cancel));
    r6 = DYMsg(self, @selector(entry));
    r7 = DYMsg(r6, @selector(board));
    r8 = DYMsg(r7, @selector(cancel));
    if (g_data_0x88e668) goto label_0x273500;
    g_data_0x88be6c = 0;
    g_data_0x88e670 = 0;
    r9 = DYMsg(self, @selector(refreshAll));
    DYMsg(self, @selector(refreshClub:), 1);
    return;

label_0x273518: ;
    DYMsg(self, @selector(lostContext));
    return;

label_0x273500: ;
    return;
}

// [0x27352c..0x2736d8]
- (void)refreshAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x273550;

label_0x273548: ;
    return;

label_0x273550: ;
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(board));
    r4 = DYMsg(r3, @selector(busy));
    if (!(r4 & 1)) goto label_0x273588;
    return;

label_0x273588: ;
    r5 = DYMsg(self, @selector(entry));
    r6 = DYMsg(r5, @selector(contextValid));
    if (!r6) goto label_0x273548;
    r7 = DYMsg(self, @selector(pkMonitor));
    r8 = DYMsg(r7, @selector(refresh));
    r9 = DYMsg(self, @selector(entry));
    r10 = DYMsg(r9, @selector(board));
    r11 = DYMsg(self, @selector(entry));
    r12 = DYMsg(r11, @selector(host));
    r13 = DYMsg(self, @selector(entry));
    r14 = DYMsg(r13, @selector(room));
    r15 = hook_or_fn_0x2771d4(r12, r14);
    r16 = DYMsg(r10, @selector(updateSeed:), r15);
    *&local_0x28 = /* weak */ self;
    r17 = DYMsg(self, @selector(entry));
    r18 = DYMsg(r17, @selector(board));
    r19 = DYMsg(r18, @selector(refresh:), &local_0x0);
    goto label_0x273548;
    goto label_0x2736d0;
    r20 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, &local_0x0);

label_0x2736d0: ;
    return;
}

// [0x2736d8..0x2738c8]
- (void)refreshClub:(BOOL)refreshClub {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x2738a8;
    r2 = DYMsg(self, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x2738b0;
    r4 = DYMsg(self, @selector(entry));
    r5 = DYMsg(r4, @selector(contextValid));
    if (!r5) goto label_0x2738a8;
    r6 = DYMsg(self, @selector(clubSession));
    if (r6) goto label_0x2737ec;
    r7 = DYMsg(self, @selector(entry));
    r8 = DYMsg(r7, @selector(room));
    r9 = DYMsg(DYMsg(objc_getClass("DY778LAClubSession"), @selector(alloc)), @selector(initWithRoom:), r8);
    r10 = DYMsg(self, @selector(setClubSession:), r9);
    *&local_0x28 = /* weak */ self;
    r11 = DYMsg(self, @selector(clubSession));
    r12 = DYMsg(r11, @selector(setChanged:), &local_0x0);

label_0x2737ec: ;
    r13 = DYMsg(self, @selector(entry));
    r14 = DYMsg(r13, @selector(board));
    r15 = DYMsg(r14, @selector(current));
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r15);
    r17 = DYMsg(self, @selector(entry));
    r18 = DYMsg(r17, @selector(board));
    r19 = DYMsg(r18, @selector(rows));
    r20 = DYMsg(r16, @selector(addObjectsFromArray:), r19);
    r21 = DYMsg(self, @selector(clubSession));
    r22 = DYMsg(r21, @selector(updateAnchors:force:), r16, refreshClub);

label_0x2738a8: ;
    return;

label_0x2738b0: ;
    return;
    r23 = __Unwind_Resume(r16);
    return;
}

// [0x2738c8..0x2738d4]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYVal v0;
    if (!(willDecelerate & 1)) goto label_0x2738d0;
    return;

label_0x2738d0: ;
    DYMsg(v0, @selector(updatePKRooms));
    return;
}

// [0x2738d4..0x2738d8]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    DYMsg(self, @selector(updatePKRooms));
    return;
}

// [0x2738d8..0x27398c]
- (void)stopHotUpdates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(clubSession));
    r2 = DYMsg(r1, @selector(stop));
    r3 = DYMsg(self, @selector(setClubSession:), 0);
    r4 = DYMsg(self, @selector(pkMonitor));
    r5 = DYMsg(r4, @selector(stop));
    r6 = DYMsg(self, @selector(hotTimer));
    r7 = DYMsg(r6, @selector(invalidate));
    r8 = DYMsg(self, @selector(setHotTimer:), 0);
    r9 = DYMsg(self, @selector(hotClient));
    r10 = DYMsg(r9, @selector(cancel));
    r11 = DYMsg(self, @selector(entry));
    r12 = DYMsg(r11, @selector(board));
    r13 = DYMsg(r12, @selector(cancelHot));
    return;
}

// [0x27398c..0x273b30]
- (void)startHotUpdates:(BOOL)startHotUpdates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x28;
    DYVal v2, v4;
    r1 = DYMsg(self, @selector(stopHotUpdates));
    r2 = DYMsg(self, @selector(stopped));
    if (!(r2 & 1)) goto label_0x2739b8;

label_0x2739b0: ;
    return;

label_0x2739b8: ;
    r3 = DYMsg(self, @selector(navigationController));
    r4 = DYMsg(r3, @selector(topViewController));
    if (r4 == self) goto label_0x2739f0;
    return;

label_0x2739f0: ;
    r5 = DYMsg(self, @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x273b18;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(applicationState));
    if (r8) goto label_0x2739b0;
    r9 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r10 = DYMsg(r9, @selector(systemUptime));
    r11 = DYMsg(self, @selector(setNextHotRefresh:), v2);
    *&local_0x28 = /* weak */ self;
    r12 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r13 = DYMsg(self, @selector(setHotTimer:), r12);
    r14 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r15 = DYMsg(self, @selector(hotTimer));
    r16 = DYMsg(r14, @selector(addTimer:forMode:), r15, DYVal(NSRunLoopCommonModes));
    r17 = DYMsg(self, @selector(tickHot));
    goto label_0x2739b0;
    goto label_0x2739e0;
    goto label_0x273b24;
    r18 = __Unwind_Resume(r5, &local_0x28, r15, DYVal(NSRunLoopCommonModes));

label_0x2739e0: ;
label_0x273b18: ;
label_0x273b24: ;
    return;
}

// [0x273b30..0x273d34]
- (void)tickHot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x28;
    DYVal v2, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x273b7c;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(topViewController));
    if (r3 == self) goto label_0x273b94;

label_0x273b7c: ;
    DYMsg(self, @selector(stopHotUpdates));
    return;

label_0x273b94: ;
    r4 = DYMsg(self, @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x273d00;
    r6 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r7 = DYMsg(r6, @selector(applicationState));
    if (r7) goto label_0x273b7c;
    r8 = DYMsg(self, @selector(entry));
    r9 = DYMsg(r8, @selector(contextValid));
    if (!(r9 & 1)) goto label_0x273d08;
    r10 = DYMsg(self, @selector(refreshClub:), 0);
    r11 = DYMsg(self, @selector(entry));
    r12 = DYMsg(r11, @selector(board));
    r13 = DYMsg(r12, @selector(expireHour));
    r14 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r15 = DYMsg(r14, @selector(systemUptime));
    r16 = DYMsg(self, @selector(nextPKRoomRefresh));
    if (d8 < d0) goto label_0x273c7c;
    r17 = DYMsg(self, @selector(setNextPKRoomRefresh:), 0);
    r18 = DYMsg(self, @selector(updatePKRooms));

label_0x273c7c: ;
    r19 = DYMsg(self, @selector(nextHotRefresh));
    if (d8 > d0) goto label_0x273cf8;
    r20 = DYMsg(self, @selector(setNextHotRefresh:), v2);
    *&local_0x28 = /* weak */ self;
    r21 = DYMsg(self, @selector(entry));
    r22 = DYMsg(r21, @selector(board));
    r23 = DYMsg(r22, @selector(refreshHot:), &local_0x0);

label_0x273cf8: ;
    return;
    goto label_0x273b74;

label_0x273d08: ;
    DYMsg(r21, @selector(lostContext));
    return;
    goto label_0x273d2c;
    r24 = __Unwind_Resume((&local_0x0 + 0x20), v30);

label_0x273b74: ;
label_0x273d00: ;
label_0x273d2c: ;
    return;
}

// [0x273d34..0x274408]
- (void)updatePKRooms {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x130, local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x274348;
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(contextValid));
    if (!r3) goto label_0x274348;
    r4 = DYMsg(self, @selector(entry));
    r5 = DYMsg(r4, @selector(board));
    r6 = DYMsg(self, @selector(entry));
    r7 = DYMsg(r6, @selector(host));
    r8 = DYMsg(self, @selector(entry));
    r9 = DYMsg(r8, @selector(room));
    r10 = DYMsg(r5, @selector(current));
    r11 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r7) goto label_0x274090;
    if (!r11) goto label_0x274090;
    r12 = DYMsg(r9, @selector(length));
    if (!r12) goto label_0x273e9c;
    r13 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"room");
    r14 = DYMsg(r13, @selector(isEqual:), r9);
    if (!(r14 & 1)) goto label_0x273e98;
    r15 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"live");
    if (!r15) goto label_0x273ea4;
    r16 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"live");
    r17 = DYMsg(r16, @selector(boolValue));
    if ((r17 & 1)) goto label_0x273ea8;
    goto label_0x27408c;

label_0x273e9c: ;
    goto label_0x274090;

label_0x273ea8: ;
    r18 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r19 = DYMsg(r18, @selector(timeIntervalSince1970));
    r20 = DYMsg(g_data_0x88e868, @selector(objectForKey:), r7);
    r21 = DYMsg(r20, @selector(room));
    r22 = DYMsg(r21, @selector(isEqual:), r9);
    if ((r22 & 1)) goto label_0x273f04;

label_0x273f04: ;
    r23 = DYMsg(0, @selector(push));
    r24 = DYMsg(r23, @selector(pkActive));
    if (!r24) goto label_0x273fd8;
    r25 = DYMsg(r23, @selector(pkUpdated));
    if (!r25) goto label_0x273fd4;
    r26 = DYMsg(r23, @selector(pkUpdated));
    r27 = DYMsg(r26, @selector(timeIntervalSinceNow));
    if (d9 < -15) goto label_0x273fd8;
    r28 = DYMsg(r23, @selector(pkActive));
    r29 = DYMsg(r23, @selector(pkUpdated));
    r30 = DYMsg(r29, @selector(timeIntervalSince1970));
    goto label_0x274050;
    r31 = hook_or_fn_0x2e66c4(r7, r9);
    r32 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"nativePKState");
    r33 = DYMsg(r32, @selector(isEqual:), @"multi_pk");
    if ((r33 & 1)) goto label_0x274024;
    r34 = DYMsg(r32, @selector(isEqual:), @"pk");
    if (!r34) goto label_0x27435c;

label_0x274024: ;

label_0x274044: ;

label_0x274050: ;
    r35 = DYMsg(v0, @selector(numberWithDouble:), d0);
    r36 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0x90), 2);

label_0x27408c: ;
    if (!r36) goto label_0x2740f0;
    r37 = DYMsg(self, @selector(entry));
    r38 = DYMsg(r37, @selector(room));
    r39 = DYMsg(r5, @selector(applyPK:room:), r36, r38);

label_0x2740f0: ;
    r40 = DYMsg(r5, @selector(current));
    r41 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r40);
    r42 = DYMsg(self, @selector(table));
    r43 = DYMsg(r42, @selector(indexPathsForVisibleRows));
    r44 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (!r44) goto label_0x274208;

label_0x274160: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x274170;
    r45 = DYCallSDK(objc_enumerationMutation, r43);

label_0x274170: ;
    r46 = DYMsg(v8[0], @selector(section));
    if (r46 != 1) goto label_0x2741f0;
    r47 = DYMsg(v8[0], @selector(row));
    if (((r47 >> 63) & 1)) goto label_0x2741f0;
    r48 = DYMsg(v8[0], @selector(row));
    r49 = DYMsg(r5, @selector(rows));
    r50 = DYMsg(r49, @selector(count));
    if (r48 >= r50) goto label_0x2741f0;
    r51 = DYMsg(r5, @selector(rows));
    r52 = DYMsg(v8[0], @selector(row));
    r53 = DYMsg(r51, @selector(objectAtIndexedSubscript:), r52);
    r54 = DYMsg(r41, @selector(addObject:), r53);
    if ((0 + 1) < r44) goto label_0x274164;
    r55 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (r55) goto label_0x274160;
    r56 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r57 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r57) goto label_0x27430c;

label_0x27423c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x27424c;
    r58 = DYCallSDK(objc_enumerationMutation, r41);

label_0x27424c: ;
    r59 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"live");
    if (!r59) goto label_0x274284;
    r60 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"live");
    r61 = DYMsg(r60, @selector(boolValue));
    if (!r61) goto label_0x2742c4;

label_0x274284: ;
    r62 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"room");
    r63 = hook_or_fn_0x2a1c1c(r62, @"room");
    if (r59) goto label_0x2742c8;
    if (r63) goto label_0x2742d4;
    goto label_0x2742f4;

label_0x2742c4: ;
    if (!(0 & 1)) goto label_0x2742f4;

label_0x2742d4: ;
    r64 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"room");
    r65 = DYMsg(r56, @selector(addObject:), r64);
    if ((0 + 1) < r57) goto label_0x274240;
    r66 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r66) goto label_0x27423c;

label_0x27430c: ;
    r67 = DYMsg(self, @selector(pkMonitor));
    r68 = DYMsg(r67, @selector(updateRooms:), r56);
    if (stack_chk_guard != v8) goto label_0x274404;
    return;

label_0x27435c: ;
    r69 = DYMsg(r41, @selector(isEqual:), @"inactive");
    if (!r69) goto label_0x2743dc;
    r70 = DYMsg(r66, @selector(objectForKeyedSubscript:), @"pkActive");
    r71 = DYMsg(r70, @selector(boolValue));
    if (!(r71 & 1)) goto label_0x2743e4;
    r72 = DYMsg(r66, @selector(objectForKeyedSubscript:), @"pkChecked");
    r73 = DYMsg(r72, @selector(doubleValue));
    if ((d8 - d0) <= 15) goto label_0x2743e8;

label_0x2743dc: ;
    goto label_0x27407c;

label_0x2743e8: ;
    goto label_0x274044;

label_0x274404: ;

label_0x273e98: ;
label_0x273ea4: ;
label_0x273fd4: ;
label_0x273fd8: ;
label_0x27407c: ;
label_0x274090: ;
label_0x274164: ;
label_0x2741f0: ;
label_0x274208: ;
label_0x274240: ;
label_0x2742c8: ;
label_0x2742f4: ;
label_0x274348: ;
label_0x2743e4: ;
    return;
}

// [0x274408..0x2744b8]
- (void)cancelPrompt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(jumpRevision));
    r2 = DYMsg(self, @selector(setJumpRevision:), (r1 + 1));
    r3 = DYMsg(self, @selector(jumpToastToken));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x274464;
    r5 = DYMsg(self, @selector(jumpToastToken));
    r6 = hook_or_fn_0x192e34(@"liveJump", r5, (r1 + 1));
    r7 = DYMsg(self, @selector(setJumpToastToken:), 0);
    r8 = DYMsg(self, @selector(jumpClient));
    r9 = DYMsg(r8, @selector(cancel));
    r10 = DYMsg(self, @selector(setJumpClient:), 0);
    r11 = DYMsg(self, @selector(prompt));
    r12 = DYMsg(r11, @selector(removeFromSuperview));
    DYMsg(self, @selector(setPrompt:), 0);
    return;

label_0x274464: ;
    return;
}

// [0x2744b8..0x274520]
- (void)jumpFailed:(id)jumpFailed prompt:(id)prompt retry:(BOOL)retry {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(jumpToastToken));
    r2 = hook_or_fn_0x192d90(@"liveJump", r1, jumpFailed, 0);
    r3 = DYMsg(self, @selector(setJumpToastToken:), 0);
    r4 = DYMsg(prompt, @selector(setMessage:canJump:), jumpFailed, retry);
    return;
}

// [0x274520..0x27460c]
- (id)rowForAnchor:(id)rowForAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(entry));
    r2 = DYMsg(r1, @selector(board));
    r3 = DYMsg(r2, @selector(rows));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x2745e0;

label_0x274584: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x274594;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"key");
    r7 = DYMsg(rowForAnchor, @selector(objectForKeyedSubscript:), @"key");
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    if ((r8 & 1)) goto label_0x2745e8;
    if ((0 + 1) < r4) goto label_0x274588;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x274584;

label_0x2745e0: ;
    goto label_0x2745ec;
    if (stack_chk_guard != v8) goto label_0x274608;
    return 0;

label_0x274608: ;

label_0x274588: ;
label_0x274594: ;
label_0x2745e8: ;
label_0x2745ec: ;
    return (id)DYVal();
}

// [0x27460c..0x274a50]
- (void)jumpFrom:(id)jumpFrom anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x0, local_0x28, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(self, @selector(prompt));
    if (r1 != jumpFrom) goto label_0x274668;
    r2 = DYMsg(self, @selector(stopped));
    if ((r2 & 1)) goto label_0x274668;
    r3 = DYMsg(self, @selector(jumpToastToken));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x274684;
    if (stack_chk_guard != stack_chk_guard) goto label_0x274a14;
    return;

label_0x274684: ;
    r5 = DYMsg(self, @selector(entry));
    r6 = DYMsg(r5, @selector(contextValid));
    if (!(r6 & 1)) goto label_0x27466c;
    if (!g_data_0x88e5f0) goto label_0x2746c8;
    r7 = DYMsg(jumpFrom, @selector(setMessage:canJump:), @"上一次直播间切换尚未结束，请稍后重试", 1);
    goto label_0x27466c;

label_0x2746c8: ;
    r8 = DYMsg(self, @selector(jumpRevision));
    r9 = DYMsg(self, @selector(setJumpRevision:), (r8 + 1));
    r10 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r11 = DYMsg(r10, @selector(UUIDString));
    r12 = DYMsg(self, @selector(setJumpToastToken:), r11);
    r13 = DYMsg(self, @selector(jumpToastToken));
    r14 = hook_or_fn_0x192958(@"liveJump", r13, @"跳转中，正在确认直播间…", 0);
    r15 = DYMsg(jumpFrom, @selector(setMessage:canJump:), @"正在确认直播间…", 0);
    *(v29 - 0x98) = /* weak */ self;
    *&local_0xa0 = /* weak */ jumpFrom;
    r16 = DYMsg(self, @selector(rowForAnchor:), anchor);
    if (!r16) goto label_0x2749c8;
    r17 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r18 = DYMsg(r17, @selector(timeIntervalSince1970));
    r19 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"checked");
    r20 = DYMsg(r19, @selector(doubleValue));
    r21 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"checked");
    if (!r21) goto label_0x274878;
    r22 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"error");
    if (!(r22 == 0)) goto label_0x274878;
    r23 = (DYVal(&local_0x60[0x10]))(&local_0x60, r16, @"error", 0);
    goto label_0x2749f0;
    r24 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"sec");
    r25 = hook_or_fn_0x2a18cc(r24, r16, @"sec", 0);
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x2749dc;
    r27 = DYCallSDK(dispatch_time, 0, 0x2cb417800, @"sec", 0);
    r28 = DYCallSDK(dispatch_after, r27, dispatch_main_q, &local_0x28, 0);
    r29 = DYMsg(self, @selector(entry));
    r30 = DYMsg(r29, @selector(board));
    r31 = DYMsg(r30, @selector(joinRoom:reply:), r25, &local_0x60);
    if ((r31 & 1)) goto label_0x2749bc;
    r32 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r33 = DYMsg(self, @selector(setJumpClient:), r32);
    r34 = DYMsg(self, @selector(jumpClient));
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0x90), 1);
    r36 = DYMsg(r34, @selector(get:params:completion:), @"room", r35, &local_0x0);
    goto label_0x2749ec;

label_0x2749c8: ;
    r37 = DYMsg(r34, @selector(jumpFailed:prompt:retry:), @"榜单已更新，请重新选择主播", jumpFrom, 0);
    goto label_0x2749f0;

label_0x2749dc: ;
    r38 = DYMsg(r34, @selector(jumpFailed:prompt:retry:), @"房间归属尚未确认，请刷新榜单", jumpFrom, 0);
    goto label_0x27466c;

label_0x274a14: ;
    goto label_0x274a30;
    goto label_0x274a30;
    goto label_0x274a34;

label_0x274a30: ;
    goto label_0x274a4c;
    r39 = __Unwind_Resume((v29 - 0x98));

label_0x274668: ;
label_0x27466c: ;
label_0x274878: ;
label_0x2749bc: ;
label_0x2749ec: ;
label_0x2749f0: ;
label_0x274a34: ;
label_0x274a4c: ;
    return;
}

// [0x274a50..0x274cec]
- (void)showRoom:(id)showRoom current:(BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x38, local_0x60;
    DYVal v0, v2, v29;
    r1 = DYMsg(self, @selector(prompt));
    if (r1) goto label_0x274ad8;
    r2 = DYMsg(self, @selector(stopped));
    if ((r2 & 1)) goto label_0x274ad8;
    r3 = DYMsg(self, @selector(entry));
    r4 = DYMsg(r3, @selector(contextValid));
    if (!r4) goto label_0x274ad8;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(topViewController));
    if (r6 == self) goto label_0x274ae8;
    return;

label_0x274ae8: ;
    r7 = DYMsg(self, @selector(navigationController));
    r8 = DYMsg(r7, @selector(transitionCoordinator));
    if (r8) goto label_0x274adc;
    r9 = DYMsg(DYMsg(objc_getClass("DY778LAJumpPrompt"), @selector(alloc)), @selector(initWithAnchor:), showRoom);
    r10 = DYMsg(self, @selector(setPrompt:), r9);
    if ((current & 1)) goto label_0x274b8c;
    r11 = DYMsg(self, @selector(entry));
    r12 = DYMsg(r11, @selector(room));
    r13 = DYMsg(showRoom, @selector(objectForKeyedSubscript:), @"room");
    r14 = DYMsg(r12, @selector(isEqual:), r13);
    if (!(r14 & 1)) goto label_0x274c80;

label_0x274b8c: ;

label_0x274b94: ;
    r15 = DYMsg(r9, @selector(setMessage:canJump:), v2, 0);
    *(v29 - 0x58) = /* weak */ self;
    *&local_0x60 = /* weak */ r9;
    r16 = DYMsg(r9, @selector(setCancel:), &local_0x38);
    r17 = DYMsg(r9, @selector(setConfirm:), &local_0x0);
    r18 = DYMsg(self, @selector(entry));
    r19 = DYMsg(r18, @selector(overlay));
    r20 = DYMsg(r19, @selector(view));
    r21 = DYMsg(r9, @selector(showIn:), r20);
    goto label_0x274ad8;
    r22 = DYMsg(showRoom, @selector(objectForKeyedSubscript:), @"live");
    if (!r22) goto label_0x274ba0;
    r23 = DYMsg(showRoom, @selector(objectForKeyedSubscript:), @"live");
    r24 = DYMsg(r23, @selector(boolValue));
    if ((r24 & 1)) goto label_0x274ba0;
    goto label_0x274b94;
    goto label_0x274cd0;
    goto label_0x274cdc;

label_0x274cd0: ;
    r25 = __Unwind_Resume(v0);

label_0x274ad8: ;
label_0x274adc: ;
label_0x274ba0: ;
label_0x274c80: ;
label_0x274cdc: ;
    return;
}

// [0x274cec..0x275194]
- (void)openPK:(id)openPK {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x10, local_0x38, local_0x60, local_0xa8, local_0xb0;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(openPK, @selector(objectForKeyedSubscript:), @"room");
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(room));
    r4 = DYMsg(r1, @selector(isEqual:), r3);
    if (!(r4 & 1)) goto label_0x274d8c;
    r5 = DYMsg(self, @selector(entry));
    r6 = DYMsg(r5, @selector(board));
    r7 = DYMsg(r6, @selector(current));
    goto label_0x274da0;
    r8 = DYMsg(r7, @selector(rowForAnchor:), openPK);
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r9, @selector(timeIntervalSince1970));
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"pkChecked");
    r12 = DYMsg(r11, @selector(doubleValue));
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"pkActive");
    r14 = DYMsg(r13, @selector(boolValue));
    if (!r14) goto label_0x274eac;
    if ((d8 - d9) > 0.0) goto label_0x274eac;
    if ((d8 - d9) > 45) goto label_0x274eac;
    r15 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"room");
    r16 = DYMsg(openPK, @selector(objectForKeyedSubscript:), @"room");
    r17 = DYMsg(r15, @selector(isEqual:), r16);
    if (!r17) goto label_0x274ea4;
    r18 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"live");
    if (!r18) goto label_0x274ec8;
    r19 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"live");
    r20 = DYMsg(r19, @selector(boolValue));
    if (!(r20 & 1)) goto label_0x274eb0;
    goto label_0x274ed4;
    if (stack_chk_guard != 0x5c0000) goto label_0x275150;
    return;
    r21 = DYMsg(self, @selector(stopped));
    if ((r21 & 1)) goto label_0x274eb0;
    r22 = DYMsg(self, @selector(entry));
    r23 = DYMsg(r22, @selector(contextValid));
    if (!(r23 & 1)) goto label_0x274f34;
    r24 = DYMsg(self, @selector(navigationController));
    r25 = DYMsg(r24, @selector(topViewController));
    if (r25 == self) goto label_0x274f40;

label_0x274f38: ;
    goto label_0x274eb0;

label_0x274f40: ;
    r26 = DYMsg(self, @selector(navigationController));
    r27 = DYMsg(r26, @selector(transitionCoordinator));
    if (r27) goto label_0x274eb0;
    r28 = DYMsg(objc_getClass("DY778LAPKPage"), @selector(new));
    r29 = DYMsg(r28, @selector(setAnchor:), r8);
    r30 = DYMsg(self, @selector(setPk:), r28);
    *&local_0xa8 = /* weak */ self;
    r31 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r32 = DYMsg(self, @selector(entry));
    r33 = DYMsg(r32, @selector(board));
    r34 = DYMsg(r33, @selector(rows));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xb0, 16);
    if (!r35) goto label_0x275094;

label_0x275018: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x275028;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x275028: ;
    r37 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r38 = hook_or_fn_0x2a1c1c(r37, @"uid");
    if (!r38) goto label_0x275078;
    r39 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r40 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), v8[0], r39);
    if ((0 + 1) < r35) goto label_0x27501c;
    r41 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xb0, 16);
    if (r41) goto label_0x275018;
    r42 = DYMsg(r28, @selector(setKnownProfiles:), r31);
    r43 = DYMsg(r28, @selector(setContextValid:), &local_0x38);
    r44 = DYMsg(r28, @selector(setJoinRoom:), &local_0x10);
    r45 = DYMsg(self, @selector(navigationController));
    r46 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r45, &local_0xa8, &local_0x10, &local_0xb0);
    r47 = DYMsg(r45, @selector(pushViewController:animated:), r28, &local_0xb0);
    goto label_0x274f38;

label_0x275150: ;
    goto label_0x275168;
    goto label_0x275184;
    goto label_0x275180;

label_0x275168: ;
    goto label_0x275184;
    goto label_0x275180;
    goto label_0x275180;

label_0x275180: ;
    goto label_0x275190;
    r48 = __Unwind_Resume(&local_0xa8);

label_0x274d8c: ;
label_0x274da0: ;
label_0x274ea4: ;
label_0x274eac: ;
label_0x274eb0: ;
label_0x274ec8: ;
label_0x274ed4: ;
label_0x274f34: ;
label_0x27501c: ;
label_0x275078: ;
label_0x275094: ;
label_0x275184: ;
label_0x275190: ;
    return;
}

// [0x275194..0x275198]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x275198..0x2751f8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x29c0fc(((numberOfRowsInSection != 0) ? DYVal(@"top100" ) : DYVal(@"currentAnchor")), tableView, numberOfRowsInSection);
    if (!numberOfRowsInSection) goto label_0x2751ec;
    if (!r1) goto label_0x2751ec;
    r2 = DYMsg(self, @selector(displayRows));
    r3 = DYMsg(r2, @selector(count));
    goto label_0x2751f0;

label_0x2751ec: ;

label_0x2751f0: ;
    return v0;
}

// [0x2751f8..0x2752cc]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x29c0fc(((viewForHeaderInSection == 0) ? DYVal(@"currentAnchor" ) : DYVal(@"top100")), tableView, viewForHeaderInSection);
    if (!r1) goto label_0x275260;
    if (!viewForHeaderInSection) goto label_0x275268;
    r2 = DYMsg(self, @selector(displayRows));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x275290;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 位");
    goto label_0x275294;

label_0x275260: ;
    goto label_0x2752c0;

label_0x275268: ;
    r5 = hook_or_fn_0x2c9620(@"当前主播", @"dot.radiowaves.left.and.right", 0);
    goto label_0x2752c0;

label_0x275290: ;

label_0x275294: ;
    r6 = hook_or_fn_0x2c9620(@"人气榜百强", @"chart.bar.fill", 0);
    if (!r3) goto label_0x2752c0;

label_0x2752c0: ;
    return r6;
}

// [0x2752cc..0x2752f4]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    DYVal r1;
    r1 = hook_or_fn_0x29c0fc(((heightForHeaderInSection == 0) ? DYVal(@"currentAnchor" ) : DYVal(@"top100")), tableView, heightForHeaderInSection);
    return DYVal(UITableViewAutomaticDimension);
}

// [0x2752f4..0x275320]
- (double)tableView:(id)tableView estimatedHeightForHeaderInSection:(NSInteger)estimatedHeightForHeaderInSection {
    DYVal r1;
    r1 = hook_or_fn_0x29c0fc(((estimatedHeightForHeaderInSection == 0) ? DYVal(@"currentAnchor" ) : DYVal(@"top100")), tableView, estimatedHeightForHeaderInSection);
    return 0.01;
}

// [0x275320..0x27534c]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal r1;
    if (!titleForFooterInSection) goto label_0x275328;
    return 0;

label_0x275328: ;
    r1 = hook_or_fn_0x29c0fc(@"currentAnchor");
    return ((r1 != 0) ? DYVal(@"点主播卡片可进入直播间。精确人气达到一万显示两位小数；“下限”表示接口只公开档位。" ) : DYVal(0));
}

// [0x27534c..0x275384]
- (double)tableView:(id)tableView heightForFooterInSection:(NSInteger)heightForFooterInSection {
    DYVal r1;
    double d0 = 0.0;
    if (!heightForFooterInSection) goto label_0x275368;
    goto label_0x27537c;
    r1 = hook_or_fn_0x29c0fc(@"currentAnchor", tableView, heightForFooterInSection);

label_0x27537c: ;
    return d0;

label_0x275368: ;
    return (double)DYVal();
}

// [0x275384..0x275630]
- (void)bind:(id)bind path:(id)path {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x60;
    DYVal v0, v29;
    r1 = DYMsg(self, @selector(entry));
    r2 = DYMsg(r1, @selector(board));
    r3 = DYMsg(self, @selector(displayRows));
    r4 = DYMsg(path, @selector(row));
    if (((r4 >> 63) & 1)) goto label_0x2755fc;
    r5 = DYMsg(path, @selector(section));
    if (r5 != 1) goto label_0x275400;
    r6 = DYMsg(path, @selector(row));
    r7 = DYMsg(r3, @selector(count));
    if (r6 >= r7) goto label_0x2755fc;
    r8 = DYMsg(path, @selector(section));
    if (!r8) goto label_0x275420;
    r9 = DYMsg(path, @selector(row));
    r10 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r9);
    goto label_0x275430;

label_0x275420: ;
    r11 = DYMsg(r2, @selector(current));
    r12 = DYMsg(self, @selector(displayRow:), r11);
    r13 = DYMsg(r2, @selector(loadingSec));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x275498;
    r15 = DYMsg(r2, @selector(loadingSec));
    r16 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"sec");
    r17 = DYMsg(r15, @selector(isEqual:), r16);
    if (!(r17 & 1)) goto label_0x2754a0;
    goto label_0x275520;

label_0x275498: ;
    goto label_0x275528;

label_0x2754a0: ;
    r18 = DYMsg(r2, @selector(loadingSec));
    r19 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"room");
    r20 = hook_or_fn_0x2a18cc(r19, @"room");
    r21 = DYMsg(@"room:", @selector(stringByAppendingString:), r20);
    r22 = DYMsg(r18, @selector(isEqual:), r21);
    r23 = DYMsg(path, @selector(section));
    r24 = DYMsg(r2, @selector(rankLoading));
    r25 = DYMsg(bind, @selector(bind:current:rankLoading:roomLoading:), r12, (r23 == 0), r24, r22);
    *(v29 - 0x70) = /* weak */ self;
    r26 = DYMsg(bind, @selector(setOpenPK:), &local_0x60);
    r27 = DYMsg(path, @selector(section));
    r28 = DYMsg(bind, @selector(setOpenRoom:), &local_0x28);
    return;
    goto label_0x275624;
    goto label_0x275620;

label_0x275620: ;
    r29 = __Unwind_Resume(v0);

label_0x275400: ;
label_0x275430: ;
label_0x275520: ;
label_0x275528: ;
label_0x2755fc: ;
label_0x275624: ;
    return;
}

// [0x275630..0x275720]
- (void)bindEmpty:(id)bindEmpty {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(entry));
    r2 = DYMsg(r1, @selector(board));
    r3 = DYMsg(r2, @selector(rankLoading));
    if (!(r3 & 1)) goto label_0x275690;
    goto label_0x2756f8;

label_0x275690: ;
    r4 = DYMsg(r2, @selector(rankTime));
    r5 = DYMsg(r2, @selector(status));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2756ec;
    r7 = DYMsg(r2, @selector(status));
    goto label_0x2756f4;

label_0x2756ec: ;
    r8 = DYMsg(bindEmpty, @selector(setTitle:detail:loading:), ((r4 == 0) ? DYVal(@"尚未取得人气榜" ) : DYVal(@"本次未返回上榜主播")), @"可点击右上角全部刷新再试", r3);
    return;

label_0x2756f4: ;
label_0x2756f8: ;
    return;
}

// [0x275720..0x2757c0]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x275764;
    r2 = DYMsg(self, @selector(displayRows));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x27579c;

label_0x275764: ;
    r4 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"anchor", cellForRowAtIndexPath);
    r5 = DYMsg(self, @selector(bind:path:), r4, cellForRowAtIndexPath);
    return r4;

label_0x27579c: ;
    r6 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"empty", cellForRowAtIndexPath);
    r7 = DYMsg(self, @selector(bindEmpty:), r6);
    goto label_0x275788;

label_0x275788: ;
    return (id)DYVal();
}

// [0x2757c0..0x275d74]
- (void)render:(BOOL)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal local_0x28, local_0x50, local_0x98, local_0xe0;
    DYVal stack_chk_guard, v30, v6, v8;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x275d60;
    r2 = DYMsg(self, @selector(setDisplayDirty:), 0);
    r3 = DYMsg(self, @selector(entry));
    r4 = DYMsg(r3, @selector(board));
    r5 = DYMsg(r4, @selector(busy));
    r6 = DYMsg(self, @selector(refresh));
    r7 = DYMsg(r6, @selector(setAccessibilityValue:), ((r5 != 0) ? DYVal(@"正在刷新" ) : DYVal(0)));
    r8 = hook_or_fn_0x29c0fc(@"updatedAt", v30, ((r5 != 0) ? DYVal(@"正在刷新" ) : DYVal(0)));
    if (!r8) goto label_0x27587c;
    r9 = DYMsg(r4, @selector(rankTime));
    r10 = hook_or_fn_0x2c6884(r9, v30, ((r5 != 0) ? DYVal(@"正在刷新" ) : DYVal(0)));
    goto label_0x275884;

label_0x27587c: ;

label_0x275884: ;
    r11 = DYMsg(r4, @selector(status));
    r12 = DYMsg(r4, @selector(busy));
    if ((r12 & 1)) goto label_0x2758d8;
    r13 = DYMsg(@"", @selector(length));
    if (!r13) goto label_0x2758d8;
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"北京时间 %@ · %@");
    goto label_0x2758dc;

label_0x2758d8: ;

label_0x2758dc: ;
    r15 = DYMsg(self, @selector(subtitle));
    r16 = DYMsg(r15, @selector(setText:), r14);
    if (!0) goto label_0x275900;

label_0x275900: ;
    r17 = DYMsg(r4, @selector(status));
    r18 = DYMsg(r17, @selector(containsString:), @"暂停");
    if (!(r18 & 1)) goto label_0x27592c;
    goto label_0x2759b8;

label_0x27592c: ;
    r19 = DYMsg(r4, @selector(status));
    r20 = DYMsg(r19, @selector(containsString:), @"失败");
    if (!(r20 & 1)) goto label_0x275958;
    goto label_0x2759b4;

label_0x275958: ;
    r21 = DYMsg(r4, @selector(status));
    r22 = DYMsg(r21, @selector(containsString:), @"未更新");
    if (!(r22 & 1)) goto label_0x275984;
    goto label_0x2759b0;

label_0x275984: ;
    r23 = DYMsg(r4, @selector(status));
    r24 = DYMsg(r23, @selector(containsString:), @"未返回");

label_0x2759b8: ;
    r25 = DYMsg(self, @selector(subtitle));
    r26 = DYMsg(r4, @selector(busy));
    r27 = hook_or_fn_0x2c9430(r25, ((r26 != 0) ? 0 : ((r24 == 0) ? 1 : (1 + 1))));
    r28 = DYMsg(self, @selector(displayRows));
    r29 = DYMsg(r28, @selector(count));
    if (!r29) goto label_0x275a14;
    r30 = DYMsg(self, @selector(hasRankRows));
    goto label_0x275a18;

label_0x275a14: ;
    r31 = DYMsg(r28, @selector(count));
    r32 = DYMsg(self, @selector(setHasRankRows:), (r31 != 0));
    if (!render) goto label_0x275a98;
    r33 = DYMsg(self, @selector(table));
    r34 = DYMsg(r33, @selector(indexPathsForVisibleRows));
    r35 = DYMsg(r34, @selector(firstObject));
    r36 = DYMsg(r35, @selector(section));
    if (r36 != 1) goto label_0x275bd8;
    r37 = DYMsg(self, @selector(table));
    r38 = DYMsg(r37, @selector(cellForRowAtIndexPath:), r35);
    goto label_0x275bdc;

label_0x275a98: ;
    r39 = DYMsg(self, @selector(table));
    r40 = DYMsg(r39, @selector(indexPathsForVisibleRows));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xe0, 16);
    if (!r41) goto label_0x275b98;

label_0x275adc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x275aec;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x275aec: ;
    r43 = DYMsg(self, @selector(table));
    r44 = DYMsg(r43, @selector(cellForRowAtIndexPath:), v8[0]);
    r45 = DYMsg(objc_getClass("DY778LAAnchorCell"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, v8[0]);
    if (!(r46 & 1)) goto label_0x275b5c;
    r47 = DYMsg(v8[0], @selector(section));
    if (!r47) goto label_0x275b4c;
    r48 = DYMsg(v8[0], @selector(row));
    r49 = DYMsg(r28, @selector(count));
    if (r48 >= r49) goto label_0x275b5c;
    r50 = DYMsg(self, @selector(bind:path:), r44, v8[0]);
    goto label_0x275b7c;

label_0x275b5c: ;
    r51 = DYMsg(v8[0], @selector(section));
    if (r51 != 1) goto label_0x275b7c;
    r52 = DYMsg(r28, @selector(count));
    if (r52) goto label_0x275b7c;
    r53 = DYMsg(self, @selector(bindEmpty:), r44);
    if ((0 + 1) < r41) goto label_0x275ae0;
    r54 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xe0, 16);
    if (r54) goto label_0x275adc;
    r55 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x28);
    goto label_0x275d4c;

label_0x275bd8: ;
    r56 = DYMsg(objc_getClass("DY778LAAnchorCell"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, 0, r56);
    if (!(r57 & 1)) goto label_0x275c00;
    r58 = DYMsg(0, @selector(rowKey));
    goto label_0x275c04;

label_0x275c00: ;

label_0x275c04: ;
    r59 = DYMsg(self, @selector(table));
    r60 = DYMsg(r59, @selector(contentOffset));
    if (!r40) goto label_0x275c4c;
    r61 = DYMsg(self, @selector(table));
    r62 = DYMsg(r61, @selector(rectForRowAtIndexPath:), r40);
    r63 = DYCallSDK(CGRectGetMinY, r62, r40);
    goto label_0x275c50;

label_0x275c4c: ;
    if (!(*DYVal(v8))) goto label_0x275d24;
    r64 = DYMsg(self, @selector(table));
    r65 = DYMsg(r64, @selector(window));
    if (!r65) goto label_0x275d1c;
    r66 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r65);
    if ((r66 & 1)) goto label_0x275d24;
    r67 = DYMsg(self, @selector(table));
    r68 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r67, 0x500002, &local_0x98, 0, v6);
    goto label_0x275d34;

label_0x275d24: ;
    r69 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x98);

label_0x275d4c: ;
    if (stack_chk_guard != v8) goto label_0x275d70;
    return;

label_0x275d70: ;

label_0x2759b0: ;
label_0x2759b4: ;
label_0x275a18: ;
label_0x275ae0: ;
label_0x275b4c: ;
label_0x275b7c: ;
label_0x275b98: ;
label_0x275bdc: ;
label_0x275c50: ;
label_0x275d1c: ;
label_0x275d34: ;
label_0x275d60: ;
    return;
}

// [0x275d74..0x275d80]
- (id)entry {
    return self->_entry;
}

// [0x275d80..0x275dac]
- (void)setEntry:(id)entry {
    self->_entry = entry;
    return;
}

// [0x275dac..0x275db8]
- (id)client {
    return self->_client;
}

// [0x275db8..0x275de4]
- (void)setClient:(id)client {
    self->_client = client;
    return;
}

// [0x275de4..0x275df0]
- (id)hotClient {
    return self->_hotClient;
}

// [0x275df0..0x275e1c]
- (void)setHotClient:(id)hotClient {
    self->_hotClient = hotClient;
    return;
}

// [0x275e1c..0x275e28]
- (id)clubSession {
    return self->_clubSession;
}

// [0x275e28..0x275e54]
- (void)setClubSession:(id)clubSession {
    self->_clubSession = clubSession;
    return;
}

// [0x275e54..0x275e60]
- (id)displaySnapshot {
    return self->_displaySnapshot;
}

// [0x275e60..0x275e6c]
- (void)setDisplaySnapshot:(id)displaySnapshot {
    self->_displaySnapshot = displaySnapshot;
    return;
}

// [0x275e6c..0x275e78]
- (id)hotTimer {
    return self->_hotTimer;
}

// [0x275e78..0x275ea4]
- (void)setHotTimer:(id)hotTimer {
    self->_hotTimer = hotTimer;
    return;
}

// [0x275ea4..0x275eb0]
- (double)nextHotRefresh {
    return self->_nextHotRefresh;
}

// [0x275eb0..0x275ebc]
- (void)setNextHotRefresh:(double)nextHotRefresh {
    self->_nextHotRefresh = nextHotRefresh;
    return;
}

// [0x275ebc..0x275ec8]
- (double)nextPKRoomRefresh {
    return self->_nextPKRoomRefresh;
}

// [0x275ec8..0x275ed4]
- (void)setNextPKRoomRefresh:(double)nextPKRoomRefresh {
    self->_nextPKRoomRefresh = nextPKRoomRefresh;
    return;
}

// [0x275ed4..0x275ee0]
- (id)refresh {
    return self->_refresh;
}

// [0x275ee0..0x275f0c]
- (void)setRefresh:(id)refresh {
    self->_refresh = refresh;
    return;
}

// [0x275f0c..0x275f18]
- (id)prompt {
    return self->_prompt;
}

// [0x275f18..0x275f44]
- (void)setPrompt:(id)prompt {
    self->_prompt = prompt;
    return;
}

// [0x275f44..0x275f50]
- (id)jumpClient {
    return self->_jumpClient;
}

// [0x275f50..0x275f7c]
- (void)setJumpClient:(id)jumpClient {
    self->_jumpClient = jumpClient;
    return;
}

// [0x275f7c..0x275f88]
- (id)pkMonitor {
    return self->_pkMonitor;
}

// [0x275f88..0x275fb4]
- (void)setPkMonitor:(id)pkMonitor {
    self->_pkMonitor = pkMonitor;
    return;
}

// [0x275fb4..0x275fc0]
- (id)jumpToastToken {
    return self->_jumpToastToken;
}

// [0x275fc0..0x275fcc]
- (void)setJumpToastToken:(id)jumpToastToken {
    self->_jumpToastToken = jumpToastToken;
    return;
}

// [0x275fcc..0x275fd8]
- (NSUInteger)jumpRevision {
    return self->_jumpRevision;
}

// [0x275fd8..0x275fe4]
- (void)setJumpRevision:(NSUInteger)jumpRevision {
    self->_jumpRevision = jumpRevision;
    return;
}

// [0x275fe4..0x276000]
- (id)pk {
    return self->_pk;
}

// [0x276000..0x276010]
- (void)setPk:(id)pk {
    self->_pk = pk;
    return;
}

// [0x276010..0x27601c]
- (BOOL)started {
    return self->_started;
}

// [0x27601c..0x276028]
- (void)setStarted:(BOOL)started {
    self->_started = started;
    return;
}

// [0x276028..0x276034]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x276034..0x276040]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}

// [0x276040..0x27604c]
- (BOOL)interrupted {
    return self->_interrupted;
}

// [0x27604c..0x276058]
- (void)setInterrupted:(BOOL)interrupted {
    self->_interrupted = interrupted;
    return;
}

// [0x276058..0x276064]
- (BOOL)hasRankRows {
    return self->_hasRankRows;
}

// [0x276064..0x276070]
- (void)setHasRankRows:(BOOL)hasRankRows {
    self->_hasRankRows = hasRankRows;
    return;
}

// [0x276070..0x27607c]
- (BOOL)renderQueued {
    return self->_renderQueued;
}

// [0x27607c..0x276088]
- (void)setRenderQueued:(BOOL)renderQueued {
    self->_renderQueued = renderQueued;
    return;
}

// [0x276088..0x276094]
- (BOOL)renderReordered {
    return self->_renderReordered;
}

// [0x276094..0x2760a0]
- (void)setRenderReordered:(BOOL)renderReordered {
    self->_renderReordered = renderReordered;
    return;
}

// [0x2760a0..0x2760ac]
- (BOOL)displayDirty {
    return self->_displayDirty;
}

// [0x2760ac..0x2760b8]
- (void)setDisplayDirty:(BOOL)displayDirty {
    self->_displayDirty = displayDirty;
    return;
}


@end
