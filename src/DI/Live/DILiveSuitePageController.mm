// ============================================================================
//  DILiveSuitePageController.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveSuitePageController : DY778RadarTableController <UIColorPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x883bd0 | Instance Size: 72 bytes
//  Members   : 8 ivars, 12 properties, 31 methods, 27 helper/hook funcs
//  Pref Keys : DYInsLiveMysteryRevealEnabled, DYInsSparkPreferencesChangedNotification
//  Class Refs: DAIInsDialogAction, DAITheme, DY778FansLevelEditor, DY778GuestBrowserController, DY778LAAppearanceEditor, DY778SLHistoryController, HTSLiveApi, HTSLiveUserAPI (+29 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x205a54..0x205a94]
DYVal hook_or_fn_0x205a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88baf8 == *(arg0 + 0x20)) goto label_0x205a84;
    return *(arg0 + 0x20);

label_0x205a84: ;
    g_data_0x88baf8 = 0;
    return g_data_0x88baf8;
}

// [0x20a1a4..0x20a284] // Refs: NSCharacterSet
DYVal hook_or_fn_0x20a1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (!r3) goto label_0x20a23c;
    r4 = hook_or_fn_0x2d7874(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), arg1, r1, arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x20a268;
    r6 = hook_or_fn_0x191c70(@"liveTools.ttwid", r4, r1, arg3);
    r7 = hook_or_fn_0x192874(@"已保存游客 ttwid", r4, r1, arg3);
    goto label_0x20a258;
    r8 = hook_or_fn_0x191c70(@"liveTools.ttwid", @"", r1, arg3);
    r9 = hook_or_fn_0x192874(@"已清除游客 ttwid", @"", r1, arg3);
    r10 = DYMsg(*(arg0 + 0x20), @selector(refresh));
    goto label_0x20a274;

label_0x20a268: ;
    r11 = hook_or_fn_0x192488(@"ttwid 格式无效，请检查后重试");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));

label_0x20a23c: ;
label_0x20a258: ;
label_0x20a274: ;
    return (DYVal)DYVal();
}

// [0x20a284..0x20a2ec]
DYVal hook_or_fn_0x20a284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x28);
}

// [0x20a2ec..0x20a4f0] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x20a2ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(stringByReplacingOccurrencesOfString:withString:), @"：", @":");
    r4 = DYMsg(r3, @selector(componentsSeparatedByString:), @":");
    r5 = DYMsg(r4, @selector(count));
    if (r5 != 2) goto label_0x20a44c;
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(integerValue));
    r8 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 1);
    r9 = DYMsg(r8, @selector(integerValue));
    if (r7 > 23) goto label_0x20a458;
    if (r9 >= 60) goto label_0x20a458;
    if (!*(arg0 + 0x20)) goto label_0x20a4dc;
    r10 = DYMsg(*(arg0 + 0x20), @selector(fansSnapshot));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"selected");
    r12 = DYMsg(*(arg0 + 0x20), @selector(fansSnapshot));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"enabled");
    r14 = DYMsg(r13, @selector(boolValue));
    if (!(r14 & 1)) goto label_0x20a468;
    goto label_0x20a470;

label_0x20a44c: ;
    goto label_0x20a460;

label_0x20a458: ;

label_0x20a460: ;
    r15 = hook_or_fn_0x192488();
    goto label_0x20a4e0;
    r16 = hook_or_fn_0x190cc4(@"fansCheckin.enabled");
    r17 = DYMsg(*(arg0 + 0x20), @selector(fansAccount));
    r18 = DYMsg(*(arg0 + 0x20), @selector(fansGeneration));
    r19 = hook_or_fn_0x2299a0(r17, r18, ((r11 == 0) ? DYVal(NSArray0__struct ) : DYVal(r11)));
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"每日签到时间已设为 %02ld:%02ld");
    r21 = hook_or_fn_0x192874(r20, r18, @"每日签到时间已设为 %02ld:%02ld");
    r22 = DYMsg(*(arg0 + 0x20), @selector(refresh));
    return r3;

label_0x20a468: ;
label_0x20a470: ;
label_0x20a4dc: ;
label_0x20a4e0: ;
    return (DYVal)DYVal();
}

// [0x20a4f0..0x20a5ac] // Refs: NSCharacterSet
DYVal hook_or_fn_0x20a4f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (r3) goto label_0x20a560;
    r4 = DYMsg(@"HH:mm:ss", @selector(length));
    if (r4 < 61) goto label_0x20a57c;
    r5 = hook_or_fn_0x192488(@"格式过长，请控制在 60 字以内", arg1, r1, arg3);
    goto label_0x20a5a0;
    r6 = hook_or_fn_0x191c70(@"time.format", @"HH:mm:ss", r1, arg3);
    r7 = hook_or_fn_0x1fbc0c(r6, @"HH:mm:ss", r1, arg3);
    r8 = hook_or_fn_0x192874(@"时间格式已更新", @"HH:mm:ss", r1, arg3);
    r9 = DYMsg(*(arg0 + 0x20), @selector(refresh));

label_0x20a5a0: ;
    return @"HH:mm:ss";

label_0x20a560: ;
label_0x20a57c: ;
    return (DYVal)DYVal();
}

// [0x20a5ac..0x20a67c] // GlobalBlock struct @ 0x742dd0 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x20a5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (!r3) goto label_0x20a670;
    r4 = hook_or_fn_0x240114(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), 0, &local_0x8, arg3);
    if (!r4) goto label_0x20a640;
    r5 = hook_or_fn_0x254d84(r4, 0, &local_0x8, arg3);
    goto label_0x20a668;

label_0x20a640: ;
    r6 = DYMsg(0, @selector(localizedDescription));
    r7 = hook_or_fn_0x192488(((r6 == 0) ? DYVal(@"无法识别输入，请检查抖音号或 UID" ) : DYVal(r6)));
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));

label_0x20a668: ;
label_0x20a670: ;
    return (DYVal)DYVal();
}

// [0x20a67c..0x20a6d8]
DYVal hook_or_fn_0x20a67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v2;
    if (!*(arg0 + 0x28)) goto label_0x20a6cc;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setFansLoading:), 0);
    if (arg0[0x20]) goto label_0x20a6c0;

label_0x20a6c0: ;
    r2 = DYMsg(*(arg0 + 0x28), @selector(setFansRosterMsg:), v2);
    r3 = DYMsg(*(arg0 + 0x28), @selector(refresh));

label_0x20a6cc: ;
    return *(arg0 + 0x28);
}

// [0x20a6d8..0x20a8b4] // Refs: NSMutableOrderedSet, NSThread
DYVal hook_or_fn_0x20a6d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    if (!*(arg0 + 0x28)) goto label_0x20a8a0;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x20a8a0;
    r2 = DYMsg(*(arg0 + 0x28), @selector(fansAccount));
    r3 = DYMsg(*(arg0 + 0x28), @selector(fansGeneration));
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r4) goto label_0x20a890;
    r5 = hook_or_fn_0x211eb8(r2, r3, arg2, arg3);
    if (!r5) goto label_0x20a890;
    r6 = DYMsg(arg0[0x20], @selector(length));
    if (!r6) goto label_0x20a890;
    r7 = hook_or_fn_0x2250fc(r2, r3, arg2, arg3);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"entries");
    r9 = DYMsg(r8, @selector(mutableCopy));
    r10 = DYMsg(r9, @selector(valueForKey:), @"uid");
    r11 = DYMsg(r10, @selector(indexOfObject:), arg0[0x20]);
    if (r11 == 9223372036854775807) goto label_0x20a888;
    r12 = DYMsg(r9, @selector(removeObjectAtIndex:), r11);
    r13 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"hiddenMembers");
    r14 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSetWithArray:), r13);
    r15 = DYMsg(r14, @selector(addObject:), arg0[0x20]);
    r16 = DYMsg(r14, @selector(array));
    r17 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r16, @"hiddenMembers");
    r18 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r9, @"entries");
    r19 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"selected");
    r20 = DYMsg(r19, @selector(mutableCopy));
    r21 = DYMsg(r20, @selector(removeObject:), arg0[0x20]);
    r22 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r20, @"selected");
    r23 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"templates");
    r24 = DYMsg(r23, @selector(mutableCopy));
    r25 = DYMsg(r24, @selector(removeObjectForKey:), arg0[0x20]);
    r26 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r24, @"templates");
    r27 = hook_or_fn_0x225628(r2, r7, r24, @"templates");
    r28 = DYMsg(*(arg0 + 0x28), @selector(refresh));
    return (arg3[0x10])(arg3, 1, r24, @"templates");
    return arg3;

label_0x20a888: ;
label_0x20a890: ;
label_0x20a8a0: ;
    return (DYVal)DYVal();
}

// [0x20a8b4..0x20a908] // Refs: DILiveSuitePageController
DYVal hook_or_fn_0x20a8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(isEqualToString:), @"toast.preferences");
    if (!r1) goto label_0x20a8e4;
    r2 = hook_or_fn_0x1f9730(r1, arg1, @"toast.preferences", arg3);
    goto label_0x20a8f8;

label_0x20a8e4: ;
    r3 = DYMsg(DYMsg(objc_getClass("DILiveSuitePageController"), @selector(alloc)), @selector(initWithPage:), arg0);
    return r3;

label_0x20a8f8: ;
    return (DYVal)DYVal();
}

// [0x20a908..0x20a938]
DYVal hook_or_fn_0x20a908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x191c70(arg0[0x20], arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x304da4(r1, arg0[0x28], arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x30), @selector(refresh));
    return *(arg0 + 0x30);
}

// [0x20a938..0x20a980] // Refs: NSNumber
DYVal hook_or_fn_0x20a938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 / arg0[0x28]));
    r2 = hook_or_fn_0x191c70(arg0[0x20], r1, arg2, arg3);
    return r1;
}

// [0x20a980..0x20a9d8] // Refs: NSNumber
DYVal hook_or_fn_0x20a980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 / arg0[0x30]));
    r2 = hook_or_fn_0x191c70(arg0[0x20], r1, arg2, arg3);
    r3 = hook_or_fn_0x304da4(r1, r1, arg2, arg3);
    r4 = DYMsg(*(arg0 + 0x28), @selector(refresh));
    return *(arg0 + 0x28);
}

// [0x20a9d8..0x20aa38]
DYVal hook_or_fn_0x20a9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x20aa38(arg0, 0, @"switch", arg1);
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(arg3, @selector(length));
    if (!r3) goto label_0x20aa28;
    r4 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), arg3, @"info");
    return r2;

label_0x20aa28: ;
    return (DYVal)DYVal();
}

// [0x20aa38..0x20ab0c] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x20aa38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @"title");
    r3 = DYMsg(arg1, @selector(length));
    if (!r3) goto label_0x20aaa8;
    r4 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), arg1, @"detail");

label_0x20aaa8: ;
    r5 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), ((arg2 == 0) ? DYVal(@"info" ) : DYVal(arg2)), @"kind");
    r6 = DYMsg(arg3, @selector(length));
    if (!r6) goto label_0x20aad8;
    r7 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), arg3, @"key");
    r8 = DYMsg(v4, @selector(length));
    if (!r8) goto label_0x20aaf0;
    r9 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v4, @"symbol");
    return r1;

label_0x20aad8: ;
label_0x20aaf0: ;
    return (DYVal)DYVal();
}

// [0x20ab0c..0x20ac28] // Refs: NSDictionary
DYVal hook_or_fn_0x20ab0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x38, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x8, 6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x20ac24;
    return r1;

label_0x20ac24: ;
    return (DYVal)DYVal();
}

// [0x20ac28..0x20aca4] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x20ac28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @"title");
    r3 = DYMsg(0, @selector(length));
    if (!r3) goto label_0x20ac84;
    r4 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), 0, @"footer");
    r5 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), ((arg1 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg1)), @"rows");
    return r1;

label_0x20ac84: ;
    return (DYVal)DYVal();
}

// [0x20aca4..0x20ae64] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x20aca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x50, local_0x8;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x8, 9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x20ae60;
    return r5;

label_0x20ae60: ;
    return (DYVal)DYVal();
}

// [0x20ae64..0x20afd8] // Refs: NSArray
DYVal hook_or_fn_0x20ae64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0, @selector(stringByAppendingString:), @".timing");
    r2 = DYMsg(arg0, @selector(stringByAppendingString:), @".remainingSeconds");
    r3 = DYMsg(arg0, @selector(stringByAppendingString:), @".entrySeconds");
    r4 = hook_or_fn_0x20ab0c(@"参与时机", r1, @[@"立即尝试", @"按开奖倒计时前", @"进房等待数秒后"], @[@"immediate", @"remaining", @"entry"]);
    r5 = hook_or_fn_0x20aca4(@"开奖前剩余秒数", r2, @"秒", @"timer");
    r6 = hook_or_fn_0x20aca4(@"进房等待秒数", r3, @"秒", @"hourglass");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 3);
    r8 = hook_or_fn_0x20ac28(@"触发时机", r7, &local_0x0, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x20afd4;
    return r8;

label_0x20afd4: ;
    return (DYVal)DYVal();
}

// [0x20afd8..0x20afdc]
DYVal hook_or_fn_0x20afd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refresh));
}

// [0x20b2a0..0x20b3f8] // GlobalBlock struct @ 0x7432f0 | Keys: DYInsLiveMysteryRevealEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x20b2a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    DYins_GatedRunModuleBlock("DY778AccountScope", __global_block_0x20d0a0);
    DYins_GatedRunModuleBlock("DY778RecordDuration", __global_block_0x20d09c);
    DYins_GatedRunModuleBlock("DY778DisplayStats", __global_block_0x20d098);
    DYins_GatedRunModuleBlock("DY778ListClear", __global_block_0x20d094);
    DYins_GatedRunModuleBlock("DY778DrawReminders", __global_block_0x20d07c);
    DYins_GatedRunModuleBlock("DY778LiveInfo", __global_block_0x20d078);
    DYins_GatedRunModuleBlock("DY778LiveTools", __global_block_0x20c368);
    DYins_GatedRunModuleBlock("DY778LiveIdentity", __global_block_0x20b6bc);
    DYins_GatedRunModuleBlock("DY778RedEnvelope", __global_block_0x20b6b0);
    DYins_GatedRunModuleBlock("DY778SuperLucky", __global_block_0x20b6ac);
    DYins_GatedRunModuleBlock("DY778SeatAudience", __global_block_0x20b414);
    DYins_GatedRunModuleBlock("DY778FansCheckin", __global_block_0x20b400);
    DYins_GatedRunModuleBlock("DY778FansQuery", __global_block_0x20b3fc);
    DYins_GatedRunModuleBlock("DIChatTimeLabel", __global_block_0x20b3f8);
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsLiveMysteryRevealEnabled");
    if (!r2) goto label_0x20b3f0;
    return hook_or_fn_0x201200(r1, __global_block_0x20b3f8, @"DYInsLiveMysteryRevealEnabled", arg3);

label_0x20b3f0: ;
    return v0;
}

// [0x20b3f8..0x20b3fc] // GlobalBlock struct @ 0x7434b0
DYVal __global_block_invoke_0x20b3f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1fd4ac(arg0, arg1, arg2, arg3);
}

// [0x20b3fc..0x20b400] // GlobalBlock struct @ 0x743490
DYVal __global_block_invoke_0x20b3fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x23188c(arg0, arg1, arg2, arg3);
}

// [0x20b400..0x20b414] // GlobalBlock struct @ 0x743470
DYVal __global_block_invoke_0x20b400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2296e0(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x22f570(r1, arg1, arg2, arg3);
}

// [0x20b414..0x20b6ac] // GlobalBlock struct @ 0x743450 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSBundle, NSHashTable, NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x20b414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    if (!(g_data_0x88bea1 & 1)) goto label_0x20b424;
    return arg0;

label_0x20b424: ;
    r1 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r2 = DYMsg(r1, @selector(objectForInfoDictionaryKey:), @"CFBundleShortVersionString");
    r3 = DYMsg(r1, @selector(objectForInfoDictionaryKey:), @"CFBundleVersion");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r2, r4, @"CFBundleVersion");
    if (!(r5 & 1)) goto label_0x20b4d4;
    r6 = DYMsg(r2, @selector(length));
    if (!r6) goto label_0x20b4d4;
    r7 = DYMsg(r2, @selector(componentsSeparatedByString:), @".");
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x20b670;
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(integerValue));
    goto label_0x20b674;

label_0x20b4e0: ;
    g_data_0x88bea1 = 1;
    r11 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r12 = DYMsg(r11, @selector(applicationState));
    g_data_0x88bea0 = (r12 == 0);
    r13 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ed70 = r13;
    r14 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88ed78 = r14;
    r15 = hook_or_fn_0x3469c0(@"componentMount", 0, 0);
    r16 = hook_or_fn_0x3469c0(@"componentUnmount", 0, 1);
    r17 = hook_or_fn_0x3469c0(@"componentDidUpdatedGuestList:", 1, 0);
    r18 = hook_or_fn_0x3469c0(@"componentDidChangedFromLayout:toLayout:", 2, 0);
    if (g_data_0x88eda8 != -1) goto label_0x20b694;

label_0x20b598: ;
    r19 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r20 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r21 = DYMsg(r19, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, r20, __global_block_0x346d0c);
    r22 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r23 = DYMsg(r19, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r22, __global_block_0x346cfc);
    r24 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r25 = DYMsg(r19, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, r24, __global_block_0x346bb0);

label_0x20b664: ;
    return r1;

label_0x20b670: ;
    if (0 > 34) goto label_0x20b4e0;
    if (!0) goto label_0x20b4e0;
    goto label_0x20b664;

label_0x20b694: ;
    r26 = DYCallSDK(dispatch_once, 0x88eda8, __global_block_0x34a348);
    goto label_0x20b598;

label_0x20b4d4: ;
label_0x20b674: ;
    return (DYVal)DYVal();
}

// [0x20b6ac..0x20b6b0] // GlobalBlock struct @ 0x743430
DYVal __global_block_invoke_0x20b6ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3502c8(arg0, arg1, arg2, arg3);
}

// [0x20b6b0..0x20b6bc] // GlobalBlock struct @ 0x743410
DYVal __global_block_invoke_0x20b6b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x32fd74(__global_block_0x334c7c, arg1, arg2, arg3);
}

// [0x20b6bc..0x20c368] // GlobalBlock struct @ 0x7433f0 | Refs: HTSLiveApi, HTSLiveUserAPI, IESLiveRoomProfileOperationViewModel, NSHashTable
DYVal __global_block_invoke_0x20b6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105;
    DYVal local_0x160, local_0x1d0, local_0x210, local_0x290, local_0x30, local_0x310, local_0x50, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    if (g_data_0x88e7f8) goto label_0x20b71c;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88e7f8 = r1;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e800 = r2;

label_0x20b71c: ;
    if (g_data_0x88e850) goto label_0x20b744;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    g_data_0x88e850 = r3;

label_0x20b744: ;
    r4 = DYMsg(@[@"get:", @"post:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x310, (v29 - 0xf0), 16);
    if (!r4) goto label_0x20b8e8;

label_0x20b794: ;

label_0x20b798: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x20b7a8;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"get:", @"post:"]);

label_0x20b7a8: ;
    r6 = DYMsg(g_data_0x88e850, @selector(containsObject:), v8[0]);
    if ((r6 & 1)) goto label_0x20b8d0;
    r7 = DYCallSDK(NSSelectorFromString, v8[0], v8[0]);
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveApi"), r7, v8[0]);
    if (!r8) goto label_0x20b8d0;
    r9 = DYCallSDK(method_getTypeEncoding, r8, r7, v8[0]);
    r10 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r9);
    r11 = DYMsg(r10, @selector(numberOfArguments));
    if (r11 != 3) goto label_0x20b8cc;
    r12 = DYMsg(r10, @selector(methodReturnType));
    if ((*DYVal(r12)) != 64) goto label_0x20b8cc;
    if (r12[0x1]) goto label_0x20b8cc;
    r13 = DYMsg(r10, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r13)) != 64) goto label_0x20b8cc;
    if (r13[0x1]) goto label_0x20b8cc;
    r14 = DYCallSDK(imp_implementationWithBlock, &local_0x290, r7, 2);
    r15 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"HTSLiveApi"), r7, r14, (&local_0x210 + 0x18));
    if (!r15) goto label_0x20b8a0;
    r16 = DYMsg(g_data_0x88e850, @selector(addObject:), v8[0]);
    goto label_0x20b8a4;
    r17 = DYCallSDK(imp_removeBlock, r14, r7, v8[0], (&local_0x210 + 0x18));
    r18 = DYMsg(@"LiveIdentity.Relations.", @selector(stringByAppendingString:), v8[0]);
    r19 = hook_or_fn_0x19213c(r18, r15, v8[0], (&local_0x210 + 0x18));
    r20 = __Block_object_dispose(&local_0x210, 8, v8[0], (&local_0x210 + 0x18));
    if ((0 + 1) < r4) goto label_0x20b798;
    r21 = DYMsg(@[@"get:", @"post:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x310, (v29 - 0xf0), 16);
    if (r21) goto label_0x20b794;
    r22 = DYCallSDK(NSSelectorFromString, @"currentFollowStatus", 8, &local_0x310, (v29 - 0xf0));
    r23 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveRoomProfileOperationViewModel"), r22, &local_0x310, (v29 - 0xf0));
    r24 = DYMsg(g_data_0x88e850, @selector(containsObject:), @"IESLiveRoomProfileOperationViewModel.currentFollowStatus");
    if ((((r23 != 0) ? r24 : (0 + 1)) & 1)) goto label_0x20ba18;
    r25 = DYCallSDK(method_getTypeEncoding, r23, r22, @"IESLiveRoomProfileOperationViewModel.currentFollowStatus", (v29 - 0xf0));
    r26 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r25);
    r27 = DYMsg(r26, @selector(numberOfArguments));
    if (r27 != 2) goto label_0x20ba14;
    r28 = DYMsg(r26, @selector(methodReturnType));
    if ((*DYVal(r28)) != 0x71) goto label_0x20ba14;
    if (r28[0x1]) goto label_0x20ba14;
    r29 = DYCallSDK(imp_implementationWithBlock, &local_0x210, r22, r25, (v29 - 0xf0));
    r30 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveRoomProfileOperationViewModel"), r22, r29, (&local_0x1d0 + 0x18));
    if (!r30) goto label_0x20b9e8;
    r31 = DYMsg(g_data_0x88e850, @selector(addObject:), @"IESLiveRoomProfileOperationViewModel.currentFollowStatus");
    goto label_0x20b9ec;
    r32 = DYCallSDK(imp_removeBlock, r29, r22, @"IESLiveRoomProfileOperationViewModel.currentFollowStatus", (&local_0x1d0 + 0x18));
    r33 = DYMsg(@"LiveIdentity.Relations.", @selector(stringByAppendingString:), @"IESLiveRoomProfileOperationViewModel.currentFollowStatus");
    r34 = hook_or_fn_0x19213c(r33, r30, @"IESLiveRoomProfileOperationViewModel.currentFollowStatus", (&local_0x1d0 + 0x18));
    r35 = __Block_object_dispose(&local_0x1d0, 8, @"IESLiveRoomProfileOperationViewModel.currentFollowStatus", (&local_0x1d0 + 0x18));
    r36 = DYCallSDK(NSSelectorFromString, @"didClickFollowButtonWithBeforeAction:complete:", 8, @"IESLiveRoomProfileOperationViewModel.currentFollowStatus", (&local_0x1d0 + 0x18));
    r37 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveRoomProfileOperationViewModel"), r36, @"IESLiveRoomProfileOperationViewModel.currentFollowStatus", (&local_0x1d0 + 0x18));
    r38 = DYMsg(g_data_0x88e850, @selector(containsObject:), @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:");
    if ((((r37 != 0) ? r38 : (0 + 1)) & 1)) goto label_0x20bb88;
    r39 = DYCallSDK(method_getTypeEncoding, r37, r36, @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:", (&local_0x1d0 + 0x18));
    r40 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r39);
    r41 = DYMsg(r40, @selector(numberOfArguments));
    if (r41 != 4) goto label_0x20bb84;
    r42 = DYMsg(r40, @selector(methodReturnType));
    if ((*DYVal(r42)) != 0x76) goto label_0x20bb84;
    if (r42[0x1]) goto label_0x20bb84;
    r43 = DYMsg(r40, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r43)) != 64) goto label_0x20bb84;
    if (r43[0x1] != 63) goto label_0x20bb84;
    if (r43[0x2]) goto label_0x20bb84;
    r44 = DYMsg(r40, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r44)) != 64) goto label_0x20bb84;
    if (r44[0x1] != 63) goto label_0x20bb84;
    if (r44[0x2]) goto label_0x20bb84;
    r45 = DYCallSDK(imp_implementationWithBlock, &local_0x1d0, r36, 3, (&local_0x1d0 + 0x18));
    r46 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveRoomProfileOperationViewModel"), r36, r45, (&local_0x160 + 0x18));
    if (!r46) goto label_0x20bb58;
    r47 = DYMsg(g_data_0x88e850, @selector(addObject:), @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:");
    goto label_0x20bb5c;
    r48 = DYCallSDK(imp_removeBlock, r45, r36, @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:", (&local_0x160 + 0x18));
    r49 = DYMsg(@"LiveIdentity.Relations.", @selector(stringByAppendingString:), @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:");
    r50 = hook_or_fn_0x19213c(r49, r46, @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:", (&local_0x160 + 0x18));
    r51 = __Block_object_dispose(&local_0x160, 8, @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:", (&local_0x160 + 0x18));
    r52 = DYCallSDK(NSSelectorFromString, @"changeFollowStatusToUser:secToUser:roomID:isFollow:secAnchorID:anchorID:extraParams:completion:", 8, @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:", (&local_0x160 + 0x18));
    r53 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveUserAPI"), r52, @"IESLiveRoomProfileOperationViewModel.didClickFollowButtonWithBeforeAction:complete:", (&local_0x160 + 0x18));
    r54 = DYMsg(g_data_0x88e850, @selector(containsObject:), @"HTSLiveUserAPI.changeFollowStatusToUser");
    if ((((r53 != 0) ? r54 : (0 + 1)) & 1)) goto label_0x20bd30;
    r55 = DYCallSDK(method_getTypeEncoding, r53, r52, @"HTSLiveUserAPI.changeFollowStatusToUser", (&local_0x160 + 0x18));
    r56 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r55);
    r57 = DYMsg(r56, @selector(numberOfArguments));
    if (r57 != 10) goto label_0x20bc0c;
    r58 = DYMsg(r56, @selector(methodReturnType));
    if ((*DYVal(r58)) != 0x76) goto label_0x20bc0c;
    goto label_0x20bc10;

label_0x20bc0c: ;

label_0x20bc10: ;
    if (!(v8 & 1)) goto label_0x20bc88;

label_0x20bc28: ;
    if (2 >= 10) goto label_0x20bc88;
    r59 = DYMsg(r56, @selector(getArgumentTypeAtIndex:), 2);
    if (2 != 5) goto label_0x20bc60;
    if ((*DYVal(r59)) == 0x63) goto label_0x20bc54;
    if ((*DYVal(r59)) != 0x42) goto label_0x20bc80;

label_0x20bc54: ;
    goto label_0x20bc70;

label_0x20bc60: ;
    r60 = DYCallSDK(strcmp, ((2 == 9) ? DYVal("@?" ) : DYVal("@")));

label_0x20bc70: ;

label_0x20bc74: ;
    if (!(v8 & 1)) goto label_0x20bc88;
    goto label_0x20bc28;

label_0x20bc80: ;
    goto label_0x20bc74;

label_0x20bc88: ;
    if (!(v8 & 1)) goto label_0x20bd2c;
    r61 = DYCallSDK(imp_implementationWithBlock, &local_0x160);
    r62 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"HTSLiveUserAPI"), r52, r61, (&local_0xc0 + 0x18));
    if (!r62) goto label_0x20bd04;
    r63 = DYMsg(g_data_0x88e850, @selector(addObject:), @"HTSLiveUserAPI.changeFollowStatusToUser");
    goto label_0x20bd08;
    r64 = DYCallSDK(imp_removeBlock, r61, r52, @"HTSLiveUserAPI.changeFollowStatusToUser", (&local_0xc0 + 0x18));
    r65 = DYMsg(@"LiveIdentity.Relations.", @selector(stringByAppendingString:), @"HTSLiveUserAPI.changeFollowStatusToUser");
    r66 = hook_or_fn_0x19213c(r65, r62, @"HTSLiveUserAPI.changeFollowStatusToUser", (&local_0xc0 + 0x18));
    r67 = __Block_object_dispose(&local_0xc0, 8, @"HTSLiveUserAPI.changeFollowStatusToUser", (&local_0xc0 + 0x18));
    r68 = DYMsg(@[@[@"HTSLiveMessageActionCreator", @"start"], @[@"HTSLiveMessageActionCreator", @"startMessageDispatch"], @[@"HTSLiveMessageActionCreator", @"startMessageDispatchSync"], @[@"IESLiveIMBaseActionCreator", @"startMessageDispatch"], @[@"IESLiveIMMessageClient", @"start"], @[@"IESLiveIMMessageClient", @"reconnect"], @[@"IESLiveIMBaseActionCreator", @"start"], @[@"IESLiveIMBaseActionCreator", @"reconnect"], @[@"IESLiveIMClientWrapper", @"start"], @[@"IESLiveIMClientWrapper", @"reconnect"], @[@"IESLiveAudienceRoomStateGuarder", @"checkLiveRoomAlive"], @[@"HTSLiveAudiencePingApi", @"checkLiveRoomAlive"], /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xf0), 16);
    if (!r68) goto label_0x20be54;

label_0x20bd80: ;

label_0x20bd84: ;
    if ((*6.81691e-313) == (*6.81691e-313)) goto label_0x20bd9c;
    r69 = DYCallSDK(objc_enumerationMutation, @[@[@"HTSLiveMessageActionCreator", @"start"], @[@"HTSLiveMessageActionCreator", @"startMessageDispatch"], @[@"HTSLiveMessageActionCreator", @"startMessageDispatchSync"], @[@"IESLiveIMBaseActionCreator", @"startMessageDispatch"], @[@"IESLiveIMMessageClient", @"start"], @[@"IESLiveIMMessageClient", @"reconnect"], @[@"IESLiveIMBaseActionCreator", @"start"], @[@"IESLiveIMBaseActionCreator", @"reconnect"], @[@"IESLiveIMClientWrapper", @"start"], @[@"IESLiveIMClientWrapper", @"reconnect"], @[@"IESLiveAudienceRoomStateGuarder", @"checkLiveRoomAlive"], @[@"HTSLiveAudiencePingApi", @"checkLiveRoomAlive"], /* +1 more */]);

label_0x20bd9c: ;
    r70 = DYMsg(1.60807e-DYVal(314)[0], @selector(objectAtIndexedSubscript:), 1);
    r71 = DYMsg(1.60807e-DYVal(314)[0], @selector(objectAtIndexedSubscript:), 0);
    r72 = hook_or_fn_0x2dbd78(r71, r70, "v", "");
    r73 = __Block_object_dispose(&local_0x310, 8, "v", "");
    if ((0 + 1) < r68) goto label_0x20bd84;
    r74 = DYMsg(@[@[@"HTSLiveMessageActionCreator", @"start"], @[@"HTSLiveMessageActionCreator", @"startMessageDispatch"], @[@"HTSLiveMessageActionCreator", @"startMessageDispatchSync"], @[@"IESLiveIMBaseActionCreator", @"startMessageDispatch"], @[@"IESLiveIMMessageClient", @"start"], @[@"IESLiveIMMessageClient", @"reconnect"], @[@"IESLiveIMBaseActionCreator", @"start"], @[@"IESLiveIMBaseActionCreator", @"reconnect"], @[@"IESLiveIMClientWrapper", @"start"], @[@"IESLiveIMClientWrapper", @"reconnect"], @[@"IESLiveAudienceRoomStateGuarder", @"checkLiveRoomAlive"], @[@"HTSLiveAudiencePingApi", @"checkLiveRoomAlive"], /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0xf0), 16);
    if (r74) goto label_0x20bd80;

label_0x20be54: ;
    r75 = hook_or_fn_0x2dbd78(@"IESLiveAudienceRoomEnterProcess", @"tryEnterRoom:retryIndex:", "v", "qQ");
    r76 = hook_or_fn_0x2dbd78(@"IESLiveAudienceRoomStateGuarder", @"fetchPermissionaWithSyncData:", "v", "@");
    r77 = hook_or_fn_0x2dbd78(@"HTSLiveAudiencePingApi", @"requestWithOnlyStatus:", "v", "B");
    r78 = hook_or_fn_0x2dbd78(@"IESLiveIMBaseActionCreator", @"setupWithMessageConfig:decoder:", "v", "@@");
    r79 = DYMsg(@[@"IESLiveRoomService", @"HTSLiveRoomAPI"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x310, 16);
    if (!r79) goto label_0x20c080;

label_0x20bf58: ;

label_0x20bf5c: ;
    if ((*6.81691e-313) == (*6.81691e-313)) goto label_0x20bf74;
    r80 = DYCallSDK(objc_enumerationMutation, @[@"IESLiveRoomService", @"HTSLiveRoomAPI"]);

label_0x20bf74: ;
    r81 = DYMsg(1.60807e-DYVal(314)[0], @selector(isEqualToString:), @"IESLiveRoomService");
    r82 = hook_or_fn_0x2dbd78(1.60807e-DYVal(314)[0], @"enterRoomWithRequestModel:finish:", "v", "@@");
    r83 = hook_or_fn_0x2dbd78(1.60807e-DYVal(314)[0], @"exitRoom:", "v", "@");
    r84 = __Block_object_dispose(&local_0x210, 8, "v", "@");
    r85 = __Block_object_dispose(&local_0x290, 8, "v", "@");
    if ((0 + 1) < r79) goto label_0x20bf5c;
    r86 = DYMsg(@[@"IESLiveRoomService", @"HTSLiveRoomAPI"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x310, 16);
    if (r86) goto label_0x20bf58;

label_0x20c080: ;
    r87 = hook_or_fn_0x2dbd78(@"IESLiveAudienceRoomEnterProcess", @"noNeedRetryEnterRoom:", "Bc", "@");
    r88 = hook_or_fn_0x2dbd78(@"IESLiveAudienceRoomStateGuarder", @"handleRemoteError:", "v", "@");
    r89 = DYMsg(@[@"IESLiveIMClientWrapper", @"IESLiveIMMessageClient"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x290, 16);
    if (!r89) goto label_0x20c1bc;

label_0x20c128: ;

label_0x20c12c: ;
    if ((*6.81691e-313) == (*6.81691e-313)) goto label_0x20c144;
    r90 = DYCallSDK(objc_enumerationMutation, @[@"IESLiveIMClientWrapper", @"IESLiveIMMessageClient"]);

label_0x20c144: ;
    r91 = hook_or_fn_0x2dbd78(v8[0], @"channel:closed:", "v", "@@");
    r92 = __Block_object_dispose(&local_0x210, 8, "v", "@@");
    if ((0 + 1) < r89) goto label_0x20c12c;
    r93 = DYMsg(@[@"IESLiveIMClientWrapper", @"IESLiveIMMessageClient"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x290, 16);
    if (r93) goto label_0x20c128;
    r94 = DYMsg(@[@[@"IESLiveIMClientWrapper", @"channel:opened:"], @[@"IESLiveIMClientWrapper", @"channel:received:"], @[@"IESLiveIMBaseClient", @"channel:opened:"], @[@"IESLiveIMMessageClient", @"channel:received:"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x210, 16);
    if (!r94) goto label_0x20c2d8;

label_0x20c208: ;
    if ((*DYVal(v8)) == g_data_0x2dc5e0) goto label_0x20c220;
    r95 = DYCallSDK(objc_enumerationMutation, @[@[@"IESLiveIMClientWrapper", @"channel:opened:"], @[@"IESLiveIMClientWrapper", @"channel:received:"], @[@"IESLiveIMBaseClient", @"channel:opened:"], @[@"IESLiveIMMessageClient", @"channel:received:"]]);

label_0x20c220: ;
    r96 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r97 = DYCallSDK(NSSelectorFromString, r96, 1);
    r98 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r99 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r100 = hook_or_fn_0x2dbd78(r98, r99, "v", "@@");
    r101 = __Block_object_dispose(&local_0x30, 8, "v", "@@");
    if ((0 + 1) < r94) goto label_0x20c20c;
    r102 = DYMsg(@[@[@"IESLiveIMClientWrapper", @"channel:opened:"], @[@"IESLiveIMClientWrapper", @"channel:received:"], @[@"IESLiveIMBaseClient", @"channel:opened:"], @[@"IESLiveIMMessageClient", @"channel:received:"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x210, 16);
    if (r102) goto label_0x20c208;
    if (stack_chk_guard != 0x7464f8) goto label_0x20c2ec;
    return r102;

label_0x20c2ec: ;
    goto label_0x20c2f4;

label_0x20c2f4: ;
    goto label_0x20c358;
    goto label_0x20c304;

label_0x20c304: ;
    goto label_0x20c358;
    goto label_0x20c314;

label_0x20c314: ;
    goto label_0x20c358;
    goto label_0x20c328;
    goto label_0x20c328;

label_0x20c328: ;
    goto label_0x20c358;
    goto label_0x20c358;
    r103 = __Block_object_dispose(&local_0x210, 8);
    goto label_0x20c358;
    r104 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x20c364;
    r105 = __Unwind_Resume(r104, 8);

label_0x20b8a0: ;
label_0x20b8a4: ;
label_0x20b8cc: ;
label_0x20b8d0: ;
label_0x20b8e8: ;
label_0x20b9e8: ;
label_0x20b9ec: ;
label_0x20ba14: ;
label_0x20ba18: ;
label_0x20bb58: ;
label_0x20bb5c: ;
label_0x20bb84: ;
label_0x20bb88: ;
label_0x20bd04: ;
label_0x20bd08: ;
label_0x20bd2c: ;
label_0x20bd30: ;
label_0x20c1bc: ;
label_0x20c20c: ;
label_0x20c2d8: ;
label_0x20c358: ;
label_0x20c364: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveSuitePageController

@implementation DILiveSuitePageController

// [0x205a94..0x205b08]
- (id)initWithPage:(id)page {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveSuitePageController")), @selector(init));
    if (!r1) goto label_0x205af8;
    r2 = DYMsg(page, @selector(copy));
    ((DILiveSuitePageController *)(id)DYVal(r1))->_page = ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
    return r1;

label_0x205af8: ;
    return (id)DYVal();
}

// [0x205b08..0x205b6c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(buildSections));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveSuitePageController")), @selector(viewDidLoad));
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserver:selector:name:object:), self, @selector(refresh), @"DY778FansCheckinChanged", 0);
    return;
}

// [0x205b6c..0x205bf8]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x205bd4;
    r2 = DYMsg(self, @selector(buildSections));
    r3 = DYMsg(self, @selector(title));
    r4 = DYMsg(self, @selector(dyinsUpdateTopBarTitle:), r3);
    r5 = DYMsg(self, @selector(tableView));
    r6 = DYMsg(r5, @selector(reloadData));
    return;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r3);
    return;

label_0x205bd4: ;
    return;
}

// [0x205bf8..0x2086f4]
- (void)buildSections {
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
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347;
    DYVal local_0x108, local_0x130, local_0x170, local_0x188, local_0x198, local_0x1b8, local_0x1d0, local_0x1e8, local_0x200, local_0x218, local_0x228, local_0x238;
    DYVal local_0x250, local_0x260, local_0x2e0, local_0x308, local_0x320, local_0x338, local_0x350, local_0x370, local_0x388, local_0x390, local_0x398, local_0x3a8;
    DYVal local_0x3d0, local_0x3e0, local_0x400, local_0x408, local_0x438, local_0x458, local_0x468, local_0x4a0, local_0x4b0, local_0x4c0, local_0x4c8, local_0x548;
    DYVal local_0x558, local_0x568, local_0x588, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = DYMsg(self, @selector(page));
    r2 = DYMsg(r1, @selector(isEqualToString:), @"liveAnalysis");
    if (!r2) goto label_0x205e48;
    r3 = DYMsg(self, @selector(setTitle:), @"直播数据分析");
    r4 = hook_or_fn_0x20a9d8(@"启用直播数据分析", @"liveAnalysis.enabled", @"chart.bar.fill", @"可在悬浮增强工具「直播间」菜单一键呼出数据分析面板。");
    r5 = hook_or_fn_0x20aa38(@"前 9 观众送礼值", 0, @"switch", @"liveAnalysis.audienceValues");
    r6 = hook_or_fn_0x20a9d8(@"本场本地礼物榜", @"liveAnalysis.localGiftRank", @"gift.fill", @"从进入直播间起记录本地礼物明细，离开直播间后自动清空。");
    r7 = hook_or_fn_0x20ab0c(@"观众列表默认榜单", @"liveAnalysis.audienceDefault", @[@"前 9 贡献榜", @"原榜优先", @"本地礼物榜"], @[@"contribution", @"original", @"local"]);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x568, 4);
    r9 = hook_or_fn_0x20ac28(@"核心分析与榜单", r8, &local_0x568, 4);
    r10 = hook_or_fn_0x20aa38(@"自定义显示数据项", 0, @"nav", @"liveAnalysisDisplay");
    r11 = hook_or_fn_0x20aa38(@"面板预览与外观设置", 0, @"action", @"liveAnalysisAppearance");
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x558, 2);
    r13 = hook_or_fn_0x20ac28(@"显示项目与外观", r12, &local_0x558, 2);
    r14 = hook_or_fn_0x2b5c00(r13, r12, &local_0x558, 2);
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"paused");
    r16 = DYMsg(r15, @selector(boolValue));
    if (!(r16 & 1)) goto label_0x205fc4;
    goto label_0x205ff0;

label_0x205e48: ;
    r17 = DYMsg(r11, @selector(isEqualToString:), @"liveAnalysisDisplay");
    if (!r17) goto label_0x206108;
    r18 = DYMsg(r10, @selector(setTitle:), @"自定义显示数据");
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = hook_or_fn_0x29c0a4(r19, @"自定义显示数据");
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x4c8, 16);
    if (!r21) goto label_0x205f64;

label_0x205ebc: ;

label_0x205ec0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x205ed0;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x205ed0: ;
    r23 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r25 = DYMsg(r23, @selector(length));
    if (!r25) goto label_0x205f40;
    r26 = hook_or_fn_0x20aa38(((r24 == 0) ? DYVal(r23 ) : DYVal(r24)), 0, @"switch", r23);
    r27 = DYMsg(r19, @selector(addObject:), r26);
    if ((0 + 1) < r21) goto label_0x205ec0;
    r28 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x4c8, 16);
    if (r28) goto label_0x205ebc;
    r29 = hook_or_fn_0x20ac28(@"显示字段", r19, &local_0xc0, &local_0x4c8);
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4c0, 1);
    r31 = DYMsg(r30, @selector(setSections:), r30);
    goto label_0x2060fc;

label_0x205fc4: ;
    r32 = hook_or_fn_0x2b60cc();
    r33 = DYMsg(r32, @selector(length));

label_0x205ff0: ;
    r34 = hook_or_fn_0x20aa38(@"获取访客 ttwid", ((r33 == 0) ? DYVal(@"开启时自动获取，也可点按获取" ) : DYVal(@"直播访客标识已就绪")), @"action", @"liveAnalysis.getVisitor");
    r35 = hook_or_fn_0x20aa38(@"清除分析 ttwid", 0, @"action", @"liveAnalysis.clearVisitor");
    r36 = DYMsg(r23[0xc48], @selector(arrayWithObjects:count:), &local_0x548, 2);
    r37 = hook_or_fn_0x20ac28(@"访客会话", r36, &local_0x548, 2);
    r38 = DYMsg(r23[0xc48], @selector(arrayWithObjects:count:), &local_0x588, 3);
    r39 = DYMsg(r38, @selector(setSections:), r38);

label_0x2060e0: ;

label_0x2060fc: ;
    goto label_0x206724;

label_0x206108: ;
    r40 = DYMsg(r26, @selector(isEqualToString:), @"livePK");
    if (!r40) goto label_0x2063e0;
    r41 = DYMsg(((r24 == 0) ? DYVal(r23 ) : DYVal(r24)), @selector(setTitle:), @"PK 进度条");
    r42 = hook_or_fn_0x20a9d8(@"启用 PK 进度条", @"livePK.enabled", @"chart.bar.xaxis", @"复用本场 PK 榜单精确分值，也可在悬浮增强工具「直播间」菜单快捷切换。");
    r43 = hook_or_fn_0x20aa38(@"同步启用直播数据分析", 0, @"switch", @"liveAnalysis.enabled");
    r44 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4a0, 2);
    r45 = hook_or_fn_0x20ac28(@"PK 实时比分", r44, &local_0x4a0, 2);
    r46 = hook_or_fn_0x20aca4(@"胶囊缩放", @"livePK.scale", @"%", @"arrow.up.left.and.arrow.down.right");
    r47 = hook_or_fn_0x20aca4(@"差值字号", @"livePK.fontSize", @"pt", @"textformat.size");
    r48 = hook_or_fn_0x20aca4(@"比分字号", @"livePK.scoreSize", @"pt", @"textformat.size");
    r49 = hook_or_fn_0x20aca4(@"背景不透明度", @"livePK.opacity", @"%", @"circle.lefthalf.filled");
    r50 = hook_or_fn_0x20aa38(@"胶囊底色", 0, @"color", @"livePK.backgroundColor");
    r51 = hook_or_fn_0x20aa38(@"差值颜色", 0, @"color", @"livePK.textColor");
    r52 = hook_or_fn_0x20aa38(@"比分颜色", 0, @"color", @"livePK.scoreColor");
    r53 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x468, 7);
    r54 = hook_or_fn_0x20ac28(@"外观样式", r53, &local_0x468, 7);
    r55 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4b0, 2);
    r56 = DYMsg(((r24 == 0) ? DYVal(r23 ) : DYVal(r24)), @selector(setSections:), r55);
    goto label_0x206700;

label_0x2063e0: ;
    r57 = DYMsg(r26, @selector(isEqualToString:), @"seatAudience");
    if (!r57) goto label_0x20673c;
    r58 = DYMsg(r50, @selector(setTitle:), @"连线主播人数");
    r59 = hook_or_fn_0x20a9d8(@"启用连线主播人数", @"seatAudience.enabled", @"person.2.fill", @"进入 PK 或多人跨房连线时，在各连麦主播画面内显示其房间实时人数。");
    r60 = hook_or_fn_0x20aa38(@"纯数字显示", 0, @"switch", @"seatAudience.digitsOnly");
    r61 = hook_or_fn_0x20ab0c(@"人数格式", @"seatAudience.countFormat", @[@"精准（11,111）", @"模糊（1万+）"], @[@"exact", @"compact"]);
    r62 = hook_or_fn_0x20aca4(@"刷新间隔", @"seatAudience.refresh", @"秒", @"timer");
    r63 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x438, 4);
    r64 = hook_or_fn_0x20ac28(@"多人连线人数", r63, &local_0x438, 4);
    r65 = hook_or_fn_0x20ab0c(@"画面内位置", @"seatAudience.position", @[@"左上角", @"左下角", @"右上角", @"右下角"], @[@"topLeft", @"bottomLeft", @"topRight", @"bottomRight"]);
    r66 = hook_or_fn_0x20aca4(@"胶囊缩放", @"seatAudience.scale", @"%", @"arrow.up.left.and.arrow.down.right");
    r67 = hook_or_fn_0x20aca4(@"文字字号", @"seatAudience.fontSize", @"pt", @"textformat.size");
    r68 = hook_or_fn_0x20aca4(@"背景不透明度", @"seatAudience.opacity", @"%", @"circle.lefthalf.filled");
    r69 = hook_or_fn_0x20aa38(@"胶囊底色", 0, @"color", @"seatAudience.backgroundColor");
    r70 = hook_or_fn_0x20aa38(@"文字颜色", 0, @"color", @"seatAudience.textColor");
    r71 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x408, 6);
    r72 = hook_or_fn_0x20ac28(@"胶囊外观", r71, &local_0x408, 6);
    r73 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x458, 2);
    r74 = DYMsg(r50, @selector(setSections:), r73);

label_0x206700: ;

label_0x206708: ;

label_0x206718: ;

label_0x206720: ;
    if (stack_chk_guard != v8) goto label_0x2086f0;
    return;

label_0x20673c: ;
    r75 = DYMsg(r26, @selector(isEqualToString:), @"liveTools");
    if (!r75) goto label_0x2068bc;
    r76 = DYMsg(r67, @selector(setTitle:), @"直播定时弹幕");
    r77 = hook_or_fn_0x20a9d8(@"启用直播定时弹幕", @"liveTools.scheduler", @"text.bubble", @"进房后可通过悬浮增强工具「直播间」菜单或双指长按空白处编辑并启动。切房、退后台或切号自动停止，建议放宽间隔降低风控概率。");
    r78 = hook_or_fn_0x20aa38(@"双指长按快捷呼出", 0, @"switch", @"liveTools.longPressEntry");
    r79 = hook_or_fn_0x20ab0c(@"发送模式", @"liveTools.sendMode", @[@"单条重复", @"顺序循环", @"随机发送"], @[@(9007199261256542), @(0x8014e0), @(9007199261256542)]);
    r80 = hook_or_fn_0x20aca4(@"默认发送间隔", @"liveTools.interval", @"秒", @"timer");
    r81 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3e0, 4);
    r82 = hook_or_fn_0x20ac28(@"定时弹幕", r81, &local_0x3e0, 4);
    r83 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x400, 1);
    r84 = DYMsg(r67, @selector(setSections:), r83);

label_0x2068b0: ;
    goto label_0x206720;

label_0x2068bc: ;
    r85 = DYMsg(r26, @selector(isEqualToString:), @"liveIdentity");
    if (!r85) goto label_0x206b54;
    r86 = DYMsg(r67, @selector(setTitle:), @"直播身份设置");
    r87 = hook_or_fn_0x191bfc(@"liveTools.ttwid", @"直播身份设置");
    r88 = hook_or_fn_0x2d7874(r87, @"直播身份设置");
    r89 = DYMsg(r88, @selector(length));
    r90 = hook_or_fn_0x20a9d8(@"允许游客身份进入", @"liveTools.stealth", @"eye.slash", @"开启后可使用独立游客 ttwid 隐身进入直播间，不产生进房、点赞、评论等互动痕迹。");
    r91 = hook_or_fn_0x20aa38(@"直播卡片身份切换胶囊", 0, @"switch", @"liveTools.cardIdentity");
    r92 = hook_or_fn_0x20aa38(@"直播间内身份按钮", 0, @"switch", @"liveTools.identityButton");
    r93 = hook_or_fn_0x20aa38(@"卡片双指双击显隐", 0, @"switch", @"liveTools.cardIdentity.quickHide");
    r94 = hook_or_fn_0x20ab0c(@"默认进入身份", @"liveTools.defaultIdentity", @[@"当前账号", @"游客身份"], @[@"account", @"guest"]);
    r95 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3a8, 5);
    r96 = hook_or_fn_0x20ac28(@"游客隐身进房", r95, &local_0x3a8, 5);
    r97 = hook_or_fn_0x20aa38(@"网页一键获取 ttwid", 0, @"action", @"fetchGuestTTWID");
    r98 = hook_or_fn_0x20aa38(@"手动设置 / 清除 ttwid", ((r89 == 0) ? DYVal(@"未设置" ) : DYVal(@"已配置")), @"action", @"editGuestTTWID");
    r99 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x398, 2);
    r100 = hook_or_fn_0x20ac28(@"游客会话凭据", r99, &local_0x398, 2);
    r101 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3d0, 2);
    r102 = DYMsg(r67, @selector(setSections:), r101);
    goto label_0x206708;

label_0x206b54: ;
    r103 = DYMsg(r26, @selector(isEqualToString:), @"lamp");
    if (!r103) goto label_0x206c08;
    r104 = DYMsg(r97, @selector(setTitle:), @"灯牌助手");
    r105 = hook_or_fn_0x20a9d8(@"启用自动续灯牌", @"lamp.autoRenew", @"lightbulb.fill", @"仅对已关注、已入粉丝团且已点亮灯牌的普通直播间生效。明确报价 1 钻且任务未完成时自动花费 1 钻续灯，每天每位主播最多一次；切号、离房或退后台自动中止。");
    r106 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x388, 1);
    r107 = hook_or_fn_0x20ac28(@"自动续灯牌", r106, &local_0x388, 1);
    r108 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x390, 1);
    r109 = DYMsg(r97, @selector(setSections:), r108);
    goto label_0x2068a4;

label_0x206c08: ;
    r110 = DYMsg(r26, @selector(isEqualToString:), @"redEnvelope");
    if (!r110) goto label_0x206e80;
    r111 = DYMsg(r97, @selector(setTitle:), @"红包助手");
    r112 = hook_or_fn_0x20a9d8(@"启用红包助手", @"redEnvelope.enabled", @"envelope.fill", @"默认仅抢免费红包，自动跳过关注、粉丝团、口令及高额消费条件。");
    r113 = hook_or_fn_0x20aa38(@"未中奖自动关闭弹窗", 0, @"switch", @"redEnvelope.closeMiss");
    r114 = hook_or_fn_0x20a9d8(@"允许 1 钻红包", @"redEnvelope.allowOneDiamond", @"diamond.fill", @"仅在明确标价 1 钻且无其他任务时自动尝试一次。");
    r115 = hook_or_fn_0x20aca4(@"操作等待时间", @"redEnvelope.delay", @" ×0.1秒", @"timer");
    r116 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x350, 4);
    r117 = hook_or_fn_0x20ac28(@"自动抢红包", r116, &local_0x350, 4);
    r118 = hook_or_fn_0x20ae64(@"redEnvelope", r116, &local_0x350, 4);
    r119 = hook_or_fn_0x20aa38(@"进度与结果提醒", 0, @"switch", @"redEnvelope.notifyResult");
    r120 = hook_or_fn_0x20aa38(@"轻触反馈", 0, @"switch", @"redEnvelope.haptics");
    r121 = hook_or_fn_0x20aa38(@"最近参与记录", 0, @"action", @"redEnvelopeHistory");
    r122 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x338, 3);
    r123 = hook_or_fn_0x20ac28(@"提醒与记录", r122, &local_0x338, 3);
    r124 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x370, 3);
    r125 = DYMsg(r97, @selector(setSections:), r124);
    goto label_0x206700;

label_0x206e80: ;
    r126 = DYMsg(r26, @selector(isEqualToString:), @"superLucky");
    if (!r126) goto label_0x207138;
    r127 = DYMsg(r119, @selector(setTitle:), @"超级福袋助手");
    r128 = hook_or_fn_0x20a9d8(@"启用超级福袋助手", @"superLucky.enabled", @"gift.circle.fill", @"自动识别超级福袋条件，免费任务达标后自动报名；付费或不明条件自动跳过。");
    r129 = hook_or_fn_0x20aa38(@"未中奖自动关闭弹窗", 0, @"switch", @"superLucky.closeMiss");
    r130 = hook_or_fn_0x20aca4(@"操作等待时间", @"superLucky.delay", @" ×0.1秒", @"timer");
    r131 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x308, 3);
    r132 = hook_or_fn_0x20ac28(@"自动参与超级福袋", r131, &local_0x308, 3);
    r133 = hook_or_fn_0x20ae64(@"superLucky", r131, &local_0x308, 3);
    r134 = hook_or_fn_0x20aa38(@"开奖前提醒", 0, @"switch", @"superLucky.drawReminder");
    r135 = hook_or_fn_0x20aa38(@"参与与跳过提醒", 0, @"switch", @"superLucky.notifyResult");
    r136 = hook_or_fn_0x20aa38(@"轻触反馈", 0, @"switch", @"superLucky.haptics");
    r137 = hook_or_fn_0x20aca4(@"提前提醒秒数", @"superLucky.drawReminderSeconds", @"秒", @"timer");
    r138 = hook_or_fn_0x20aa38(@"最近参与记录", 0, @"action", @"superLuckyHistory");
    r139 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2e0, 5);
    r140 = hook_or_fn_0x20ac28(@"提醒与记录", r139, &local_0x2e0, 5);
    r141 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x320, 3);
    r142 = DYMsg(r119, @selector(setSections:), r141);
    goto label_0x206708;

label_0x207138: ;
    r143 = DYMsg(r136, @selector(isEqualToString:), @"fansCheckin");
    if (!r143) goto label_0x20722c;
    r144 = DYMsg(r137, @selector(setTitle:), @"粉丝团自动签到");
    r145 = hook_or_fn_0x21179c(r144, @"粉丝团自动签到");
    r146 = hook_or_fn_0x2250fc(r145, @"粉丝团自动签到");
    r147 = DYMsg(r146, @selector(setObject:forKeyedSubscript:), ((r145 == 0) ? DYVal(@"" ) : DYVal(r145)), @"account");
    r148 = hook_or_fn_0x211e74(r147, ((r145 == 0) ? DYVal(@"" ) : DYVal(r145)), @"account");
    r149 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r148);
    r150 = DYMsg(r146, @selector(setObject:forKeyedSubscript:), r149, @"generation");
    r151 = DYMsg(g_data_0x88e2b8, @selector(batch));
    if (!r151) goto label_0x2076a8;
    r152 = DYMsg(g_data_0x88e2b8, @selector(batch));
    r153 = DYMsg(r152, @selector(account));
    r154 = DYMsg(g_data_0x88e2b8, @selector(batch));
    r155 = DYMsg(r154, @selector(generation));
    r156 = hook_or_fn_0x211eb8(r153, r155, r149, @"generation");
    goto label_0x2076ac;

label_0x20722c: ;
    r157 = DYMsg(r136, @selector(isEqualToString:), @"fansQuery");
    if (!r157) goto label_0x207428;
    r158 = DYMsg(r137, @selector(setTitle:), @"星牌查询设置");
    r159 = hook_or_fn_0x20a9d8(@"启用星牌查询", @"fans.enabled", @"star.circle.fill", @"在原版、DySkin 与 Ins 主页顶栏显示「星牌」入口，点击可查消费等级与粉丝灯牌。");
    r160 = hook_or_fn_0x20a9d8(@"主页显示消费等级胶囊", @"fans.profileLevel", @"rosette", @"在个人主页资料区显示荣誉等级胶囊。");
    r161 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x218, 2);
    r162 = hook_or_fn_0x20ac28(@"主页与展示", r161, &local_0x218, 2);
    r163 = hook_or_fn_0x20aa38(@"主播库管理", @"配置星牌核对主播名单", @"action", @"fansQuery.library");
    r164 = hook_or_fn_0x20aa38(@"等级胶囊样式", @"自定义胶囊外观", @"action", @"fansQuery.levelStyle");
    r165 = hook_or_fn_0x20aa38(@"手动查询用户星牌", @"输入抖音号 / UID / 主页链接", @"action", @"fansQuery.manual");
    r166 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x200, 3);
    r167 = hook_or_fn_0x20ac28(@"工具与外观", r166, &local_0x200, 3);
    r168 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x228, 2);
    r169 = DYMsg(r137, @selector(setSections:), r168);
    goto label_0x206718;

label_0x207428: ;
    r170 = DYMsg(r136, @selector(isEqualToString:), @"chatTime");
    if (!r170) goto label_0x208258;
    r171 = DYMsg(r167, @selector(setTitle:), @"聊天时间标签");
    r172 = hook_or_fn_0x191bfc(@"time.format", @"聊天时间标签");
    r173 = DYMsg(r172, @selector(length));
    if (r173) goto label_0x207468;

label_0x207468: ;
    r174 = hook_or_fn_0x20a9d8(@"显示消息时间标签", @"time.enabled", @"clock.fill", @"在聊天消息旁显示精确发送时间，自动适配原版聊天与 DySkin 全部聊天样式。");
    r175 = hook_or_fn_0x20aa38(@"隐藏原生时间提示条", 0, @"switch", @"time.hideOfficial");
    r176 = hook_or_fn_0x20a9d8(@"智能补全日期", @"time.smartDate", @"calendar", @"当天仅显示时间，昨天自动补全「昨天」，跨天显示月日，跨年显示完整年份。");
    r177 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1d0, 3);
    r178 = hook_or_fn_0x20ac28(@"基础开关", r177, &local_0x1d0, 3);
    r179 = hook_or_fn_0x20ab0c(@"标签显示位置", @"time.position", @[@"随收发贴边", @"气泡上方", @"气泡下方"], @[@"right", @"above", @"below"]);
    r180 = hook_or_fn_0x20ab0c(@"时间格式预设", @"time.format", @[@"HH:mm（时:分）", @"HH:mm:ss（时:分:秒）", @"MM-dd HH:mm", @"yyyy-MM-dd HH:mm:ss"], @[@"HH:mm", @"HH:mm:ss", @"MM-dd HH:mm", @"yyyy-MM-dd HH:mm:ss"]);
    r181 = hook_or_fn_0x20aa38(@"自定义时间格式", @"HH:mm:ss", @"action", @"chatTime.customFormat");
    r182 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b8, 3);
    r183 = hook_or_fn_0x20ac28(@"位置与格式", r182, &local_0x1b8, 3);
    r184 = hook_or_fn_0x20aca4(@"文字大小", @"time.fontSize", @"pt", @"textformat.size");
    r185 = hook_or_fn_0x191bfc(@"time.color", @"time.fontSize", @"pt", @"textformat.size");
    r186 = DYMsg(r185, @selector(length));
    if (!r186) goto label_0x208368;
    r187 = hook_or_fn_0x191bfc(@"time.color", @"time.fontSize", @"pt", @"textformat.size");
    goto label_0x208370;

label_0x2076a8: ;

label_0x2076ac: ;
    r188 = DYMsg(r163, @selector(numberWithInt:), v2);
    r189 = DYMsg(r186, @selector(setObject:forKeyedSubscript:), r188, @"catching_up");
    if (!r161) goto label_0x2076e0;
    r190 = DYMsg(r167, @selector(setFansSnapshot:), r186);
    r191 = DYMsg(r167, @selector(fansAccount));
    r192 = DYMsg(r191, @selector(length));
    if (r192) goto label_0x207794;
    r193 = DYMsg(r167, @selector(fansSnapshot));
    r194 = DYMsg(r193, @selector(objectForKeyedSubscript:), @"account");
    r195 = DYMsg(r167, @selector(setFansAccount:), ((r194 == 0) ? DYVal(@"" ) : DYVal(r194)));
    r196 = DYMsg(r167, @selector(fansSnapshot));
    r197 = DYMsg(r196, @selector(objectForKeyedSubscript:), @"generation");
    r198 = DYMsg(r197, @selector(unsignedIntegerValue));
    r199 = DYMsg(r167, @selector(setFansGeneration:), r198);
    r200 = DYMsg(r167, @selector(fansAccount));
    r201 = DYMsg(r167, @selector(fansSnapshot));
    r202 = DYMsg(r201, @selector(objectForKeyedSubscript:), @"account");
    r203 = DYMsg(r200, @selector(isEqualToString:), ((r202 == 0) ? DYVal(@"" ) : DYVal(r202)));
    if (!r203) goto label_0x20782c;
    r204 = DYMsg(r167, @selector(fansGeneration));
    r205 = DYMsg(r167, @selector(fansSnapshot));
    r206 = DYMsg(r205, @selector(objectForKeyedSubscript:), @"generation");
    r207 = DYMsg(r206, @selector(unsignedIntegerValue));
    goto label_0x207830;

label_0x20782c: ;
    r208 = DYMsg(r167, @selector(fansSnapshot));
    r209 = DYMsg(r208, @selector(objectForKeyedSubscript:), @"minutes");
    r210 = DYMsg(r209, @selector(integerValue));
    r211 = DYMsg(r167, @selector(fansSnapshot));
    r212 = DYMsg(r211, @selector(objectForKeyedSubscript:), @"selected");
    r213 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r214 = hook_or_fn_0x229c48(r213, @"selected");
    r215 = DYMsg(r167, @selector(fansSnapshot));
    r216 = DYMsg(r215, @selector(objectForKeyedSubscript:), @"status");
    r217 = DYMsg(objc_getClass("NSString"), @selector(class));
    r218 = DYCallSDK(objc_opt_isKindOfClass, r216, r217, @"status");
    if (!(r218 & 1)) goto label_0x207940;
    r219 = DYMsg(r167, @selector(fansSnapshot));
    r220 = DYMsg(r219, @selector(objectForKeyedSubscript:), @"status");
    goto label_0x20794c;

label_0x207940: ;
    r221 = DYMsg(r167, @selector(fansSnapshot));
    r222 = DYMsg(r221, @selector(objectForKeyedSubscript:), @"catching_up");
    r223 = DYMsg(r222, @selector(boolValue));
    r224 = DYMsg(r185[0xbe0], @selector(array));
    r225 = hook_or_fn_0x20aa38(((r223 != 0) ? DYVal(@"正在一键补签…" ) : DYVal(@"一键补签已选主播")), 0, @"action", @"fansCheckin.catchUp");
    r226 = DYMsg(r224, @selector(addObject:), r225);
    r227 = DYMsg(r167, @selector(fansSnapshot));
    r228 = DYMsg(r227, @selector(objectForKeyedSubscript:), @"roster_refresh");
    r229 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r230 = DYCallSDK(objc_opt_isKindOfClass, r228, r229, @"roster_refresh", @"fansCheckin.catchUp");
    if (!(r230 & 1)) goto label_0x207a58;
    r231 = DYMsg(r167, @selector(fansSnapshot));
    r232 = DYMsg(r231, @selector(objectForKeyedSubscript:), @"roster_refresh");
    goto label_0x207a5c;

label_0x207a5c: ;
    r233 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"message");
    r234 = DYMsg(objc_getClass("NSString"), @selector(class));
    r235 = DYCallSDK(objc_opt_isKindOfClass, r233, r234, @"message");
    if (!(r235 & 1)) goto label_0x207ab4;
    r236 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"message");
    goto label_0x207ac4;

label_0x207ab4: ;
    r237 = DYMsg(r167, @selector(fansRosterMsg));

label_0x207ac4: ;
    r238 = DYMsg(r167, @selector(fansLoading));
    r239 = DYMsg(v0, @selector(length));
    r240 = hook_or_fn_0x20aa38(((r238 != 0) ? DYVal(@"正在刷新粉丝团名单…" ) : DYVal(@"刷新粉丝团名单")), ((r239 == 0) ? DYVal(0 ) : DYVal(v0)), @"action", @"fansCheckin.refreshRoster");
    r241 = DYMsg(r224, @selector(addObject:), r240);
    if (!0) goto label_0x208030;
    r242 = DYMsg(r167, @selector(fansSnapshot));
    r243 = DYMsg(r242, @selector(objectForKeyedSubscript:), @"entries");
    r244 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), ((r212 == 0) ? DYVal(NSArray0__struct ) : DYVal(r212)));
    r245 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r246 = DYMsg(r243, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (!r246) goto label_0x207cf4;

label_0x207bd0: ;

label_0x207bd4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x207be4;
    r247 = DYCallSDK(objc_enumerationMutation, r243);

label_0x207be4: ;
    r248 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r249 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r248);
    if (!(r249 & 1)) goto label_0x207cdc;
    r250 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r251 = hook_or_fn_0x22bb20(r250, r248, @"uid");
    if (!r251) goto label_0x207cdc;
    r252 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r253 = hook_or_fn_0x22a150(r252, r248, @"name");
    r254 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r255 = hook_or_fn_0x22a150(r254, r248, @"uid");
    r256 = DYMsg(@"", @selector(length));
    if (!r256) goto label_0x207ccc;
    r257 = DYMsg(((r253 == 0) ? DYVal(@"" ) : DYVal(r253)), @selector(rangeOfString:options:), @"", 1);
    if (r257 != 9223372036854775807) goto label_0x207ccc;
    r258 = DYMsg(r255, @selector(containsString:), @"");
    if (!r258) goto label_0x207cd4;

label_0x207ccc: ;
    r259 = DYMsg(r245, @selector(addObject:), v8[0]);
    if ((0 + 1) < r246) goto label_0x207bd4;
    r260 = DYMsg(r243, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (r260) goto label_0x207bd0;
    r261 = DYMsg(r245, @selector(sortedArrayUsingComparator:), &local_0x108);
    r262 = DYMsg(r261, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x260, 16);
    if (!r262) goto label_0x208020;

label_0x207da0: ;

label_0x207da4: ;
    if ((*DYVal(v8)) == g_data_0x22c144) goto label_0x207db4;
    r263 = DYCallSDK(objc_enumerationMutation, r261);

label_0x207db4: ;
    r264 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r265 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r264);
    if (!(r265 & 1)) goto label_0x208004;
    r266 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r267 = DYMsg(objc_getClass("NSString"), @selector(class));
    r268 = DYCallSDK(objc_opt_isKindOfClass, r266, r267, @"uid");
    if (!(r268 & 1)) goto label_0x208000;
    r269 = DYMsg(r266, @selector(length));
    if (!r269) goto label_0x208000;
    r270 = DYMsg(((r212 == 0) ? DYVal(NSArray0__struct ) : DYVal(r212)), @selector(containsObject:), r266);
    r271 = DYMsg(r167, @selector(fansSnapshot));
    r272 = DYMsg(r271, @selector(objectForKeyedSubscript:), @"results");
    r273 = DYMsg(r272, @selector(objectForKeyedSubscript:), r266);
    r274 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r275 = DYMsg(r273, @selector(objectForKeyedSubscript:), @"state");
    r276 = DYMsg(r275, @selector(isEqual:), @"success");
    if (!(r276 & 1)) goto label_0x207ec4;
    r277 = DYMsg(r273, @selector(objectForKeyedSubscript:), @"day");
    r278 = DYMsg(r277, @selector(isEqual:), r214);
    if (!r278) goto label_0x207ec8;
    r279 = DYMsg(r274, @selector(appendString:), @"✓ 今日已签");
    goto label_0x207f3c;

label_0x207ec8: ;
    r280 = DYMsg(r273, @selector(objectForKeyedSubscript:), @"message");
    r281 = DYMsg(objc_getClass("NSString"), @selector(class));
    r282 = DYCallSDK(objc_opt_isKindOfClass, r280, r281, @"message");
    if (!(r282 & 1)) goto label_0x207f38;
    r283 = DYMsg(r273, @selector(objectForKeyedSubscript:), @"message");
    r284 = DYMsg(r283, @selector(length));
    if (!r284) goto label_0x207f3c;
    r285 = DYMsg(r273, @selector(objectForKeyedSubscript:), @"message");
    r286 = DYMsg(r274, @selector(appendString:), r285);

label_0x207f3c: ;
    r287 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r288 = DYMsg(r274, @selector(length));
    r289 = hook_or_fn_0x20aa38(((r287 == 0) ? DYVal(r266 ) : DYVal(r287)), ((r288 == 0) ? DYVal(0 ) : DYVal(r274)), @"fansAnchor", r266);
    r290 = DYMsg(r289, @selector(mutableCopy));
    r291 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r270);
    r292 = DYMsg(r290, @selector(setObject:forKeyedSubscript:), r291, @"picked");
    r293 = DYMsg(r224, @selector(addObject:), r290);
    if ((0 + 1) < r262) goto label_0x207da4;
    r294 = DYMsg(r261, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x260, 16);
    if (r294) goto label_0x207da0;
    r295 = DYMsg(r224, @selector(count));
    if (r295 != 2) goto label_0x208084;
    r296 = hook_or_fn_0x20aa38(((0 != 0) ? DYVal(@"暂无名单" ) : DYVal(@"账号已切换")), 0, @"info", @"fansCheckin.empty");
    r297 = DYMsg(r224, @selector(addObject:), r296);

label_0x208084: ;
    r298 = hook_or_fn_0x20a9d8(@"启用粉丝团自动签到", @"fansCheckin.enabled", @"calendar.badge.checkmark", @"仅执行官方免费签到，不消费钻石或自动续灯。左滑主播可从本机名单移除。");
    r299 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld");
    r300 = hook_or_fn_0x20aa38(@"每日签到时间", r299, @"action", @"fansCheckin.time");
    r301 = hook_or_fn_0x20aa38(@"执行状态", ((0 != 0) ? DYVal(@"就绪" ) : DYVal(@"账号已变化")), @"info", @"fansCheckin.status");
    r302 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x238, 3);
    r303 = hook_or_fn_0x20ac28(@"每日签到计划", r302, &local_0x238, 3);
    if (!0) goto label_0x2081b0;
    r304 = DYMsg(((r212 == 0) ? DYVal(NSArray0__struct ) : DYVal(r212)), @selector(count));
    goto label_0x2081b8;

label_0x2081b0: ;

label_0x2081b8: ;
    r305 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"主播名单 · 已选 %lu 位");
    r306 = hook_or_fn_0x20ac28(r305, r224, @"主播名单 · 已选 %lu 位");
    r307 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x250, 2);
    r308 = DYMsg(r167, @selector(setSections:), r307);
    goto label_0x2068b0;

label_0x208258: ;
    r309 = DYMsg(r136, @selector(isEqualToString:), @"livePoints");
    if (!r309) goto label_0x20834c;
    r310 = DYMsg(r307, @selector(setTitle:), @"直播自动领积分");
    r311 = hook_or_fn_0x20a9d8(@"启用直播自动领积分", @"livePoints.enabled", @"star.circle", @"前台观看直播时静默检查并领取已完成任务的积分，全部档位领完自动停止。");
    r312 = hook_or_fn_0x20aca4(@"后续检查间隔", @"livePoints.checkMinutes", @"分钟", @"timer");
    r313 = DYMsg(g_data_0x88e870, @selector(pausedForPanel));
    if (!r313) goto label_0x2084c4;
    r314 = hook_or_fn_0x190cc4(@"livePoints.enabled", @"livePoints.checkMinutes", @"分钟", @"timer");
    if (!r314) goto label_0x2084c4;
    r315 = DYMsg(g_data_0x88e870, @selector(lastResult));
    r316 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"插件面板已打开，检查已暂停 · %@");
    goto label_0x208504;

label_0x20834c: ;
    r317 = DYMsg(r307, @selector(setTitle:), @"功能设置");
    r318 = DYMsg(r307, @selector(setSections:), NSArray0__struct);
    goto label_0x206724;

label_0x208368: ;

label_0x208370: ;
    r319 = hook_or_fn_0x20aa38(@"文字颜色", @"#8E8E93", @"color", @"time.color");
    r320 = hook_or_fn_0x20aa38(@"显示胶囊背景", 0, @"switch", @"time.background");
    r321 = hook_or_fn_0x20aca4(@"标签不透明度", @"time.opacity", @"%", @"circle.lefthalf.filled");
    r322 = DYMsg(r303[0xc48], @selector(arrayWithObjects:count:), &local_0x198, 4);
    r323 = hook_or_fn_0x20ac28(@"外观调节", r322, &local_0x198, 4);
    r324 = DYMsg(r303[0xc48], @selector(arrayWithObjects:count:), &local_0x1e8, 3);
    r325 = DYMsg(r167, @selector(setSections:), r324);
    if (!r315) goto label_0x2084a4;
    goto label_0x2060e0;

label_0x2084c4: ;
    if (!g_data_0x88e870) goto label_0x2084e8;
    r326 = DYMsg(g_data_0x88e870, @selector(host));
    if (!r326) goto label_0x2085dc;

label_0x2084e8: ;
    r327 = DYMsg(v0, @selector(status));
    r328 = hook_or_fn_0x20aa38(@"当前状态", ((r327 == 0) ? DYVal(@"开启后，进入直播间自动检查；后台暂停" ) : DYVal(r327)), @"info", @"livePoints.status");
    r329 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x170, 3);
    r330 = hook_or_fn_0x20ac28(@"自动领取积分", r329, &local_0x170, 3);
    r331 = hook_or_fn_0x20ae64(@"livePoints", r329, &local_0x170, 3);
    r332 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x188, 2);
    r333 = DYMsg(r319, @selector(setSections:), r332);
    goto label_0x206720;

label_0x2085dc: ;
    r334 = DYMsg(r331[0x870], @selector(lastResult));
    r335 = DYMsg(r334, @selector(length));
    if (!r335) goto label_0x2084e0;
    r336 = DYMsg(r331[0x870], @selector(lastResultAt));
    if (!r336) goto label_0x2084e0;
    r337 = hook_or_fn_0x190cc4(@"livePoints.enabled");
    if (!r337) goto label_0x2084e8;
    r338 = DYMsg(r331[0x870], @selector(lastResultAt));
    r339 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r340 = DYMsg(DYMsg(objc_getClass("NSLocale"), @selector(alloc)), @selector(initWithLocaleIdentifier:), @"en_US_POSIX");
    r341 = DYMsg(r339, @selector(setLocale:), r340);
    r342 = DYMsg(objc_getClass("NSTimeZone"), @selector(timeZoneForSecondsFromGMT:), 0x7080);
    r343 = DYMsg(r339, @selector(setTimeZone:), r342);
    r344 = DYMsg(r339, @selector(setDateFormat:), @"HH:mm");
    r345 = DYMsg(r339, @selector(stringFromDate:), r338);
    r346 = DYMsg(r331[0x870], @selector(lastResult));
    r347 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"直播间不在前台，已暂停 · %@ 上次：%@");
    goto label_0x208504;

label_0x2086f0: ;

label_0x205f40: ;
label_0x205f64: ;
label_0x206724: ;
label_0x2068a4: ;
label_0x2076e0: ;
label_0x207794: ;
label_0x207830: ;
label_0x20794c: ;
label_0x207a58: ;
label_0x207cd4: ;
label_0x207cdc: ;
label_0x207cf4: ;
label_0x207ec4: ;
label_0x207f38: ;
label_0x208000: ;
label_0x208004: ;
label_0x208020: ;
label_0x208030: ;
label_0x2084a4: ;
label_0x2084e0: ;
label_0x208504: ;
    return;
}

// [0x2086f4..0x208720]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(sections));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x208720..0x208780]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(sections));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), numberOfRowsInSection);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"rows");
    r4 = DYMsg(r3, @selector(count));
    return r4;
}

// [0x208780..0x2087dc]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(sections));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), titleForHeaderInSection);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"title");
    return r3;
}

// [0x2087dc..0x208838]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(sections));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), titleForFooterInSection);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"footer");
    return r3;
}

// [0x208838..0x208ec8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal v0, v2;
    double d9 = 0.0;
    r1 = DYMsg(self, @selector(sections));
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"rows");
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"kind");
    r8 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"key");
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"title");
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"detail");
    r11 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"symbol");
    r12 = DYMsg(r7, @selector(isEqualToString:), @"option");
    if (!r12) goto label_0x208a38;
    r13 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"labels");
    r14 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"values");
    r15 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r16 = DYMsg(r15, @selector(objectForKey:), r8);
    r17 = DYMsg(r13, @selector(firstObject));
    r18 = DYMsg(r14, @selector(count));
    if (0 >= r18) goto label_0x208af4;
    r19 = DYMsg(r13, @selector(count));
    if (0 >= r19) goto label_0x208af4;
    r20 = DYMsg(r14, @selector(objectAtIndexedSubscript:), 0);
    r21 = DYMsg(r20, @selector(isEqual:), r16);
    if (r21) goto label_0x208adc;
    goto label_0x2089f8;

label_0x208a38: ;
    r22 = DYMsg(r7, @selector(isEqualToString:), @"slider");
    if (!r22) goto label_0x208ad4;
    r23 = hook_or_fn_0x191ba4((0 + 1), @"slider");
    r24 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"factor");
    r25 = DYMsg(r24, @selector(doubleValue));
    r26 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"unit");
    if (d9 >= 99) goto label_0x208b08;
    if (d9 >= 9) goto label_0x208b24;
    goto label_0x208b30;

label_0x208ad4: ;
    goto label_0x208b4c;
    r27 = DYMsg(((r26 == 0) ? DYVal(@"" ) : DYVal(r26)), @selector(objectAtIndexedSubscript:), (0 + 1));
    goto label_0x208b40;

label_0x208b08: ;
    goto label_0x208b30;

label_0x208b24: ;

label_0x208b30: ;
    r28 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r29 = DYMsg(r7, @selector(isEqualToString:), @"action");
    if (!r29) goto label_0x208b70;
    r30 = DYMsg(0, @selector(length));
    if (!r30) goto label_0x208b70;
    r31 = DYMsg(r8, @selector(isEqualToString:), @"fansCheckin.refreshRoster");
    if (!r31) goto label_0x208b84;
    r32 = DYMsg(r7, @selector(isEqualToString:), @"info");
    if (!r32) goto label_0x208b90;
    r33 = DYMsg(0, @selector(length));
    if (!r33) goto label_0x208b90;

label_0x208b90: ;
    r34 = DYMsg(r7, @selector(isEqualToString:), @"option");
    if ((r34 & 1)) goto label_0x208bb0;
    r35 = DYMsg(r7, @selector(isEqualToString:), @"slider");
    if (!r35) goto label_0x208d3c;
    r36 = hook_or_fn_0x316ab8(r8, 0, r11, 1);

label_0x208bc8: ;
    r37 = DYMsg(r7, @selector(isEqualToString:), @"switch");
    if (!r37) goto label_0x208c54;
    r38 = hook_or_fn_0x190cc4(r8, @"switch");
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r38, r16, @selector(onSwitchChanged:));
    r40 = DYMsg(r39, @selector(setAccessibilityIdentifier:), r8);
    r41 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"info");
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x208ddc;
    r43 = hook_or_fn_0x316cd0(r39, r16, r8, r41);
    goto label_0x208de0;

label_0x208c54: ;
    r44 = DYMsg(r7, @selector(isEqualToString:), @"color");
    if (!r44) goto label_0x208d84;
    r45 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 22, 22));
    r46 = DYMsg(r45, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), 11);
    r48 = DYMsg(r45, @selector(layer));
    r49 = DYMsg(r48, @selector(setBorderWidth:), 1);
    r50 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r51 = DYMsg(r50, @selector(CGColor));
    r52 = DYMsg(r45, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderColor:), r51);
    r54 = hook_or_fn_0x191bfc(r42, r51);
    r55 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r56 = hook_or_fn_0x192304(r54, r55, r51);
    r57 = DYMsg(r45, @selector(setBackgroundColor:), r56);
    r58 = DYMsg(v0, @selector(setAccessoryView:), r45);
    goto label_0x208dd4;
    r59 = DYMsg(r7, @selector(isEqualToString:), @"action");
    if ((r59 & 1)) goto label_0x208d58;
    r60 = DYMsg(r7, @selector(isEqualToString:), @"nav");
    if (!r60) goto label_0x208e74;

label_0x208d58: ;
    r61 = DYMsg(0, @selector(length));
    if (!r61) goto label_0x208e4c;
    r62 = hook_or_fn_0x316ab8(r8, 0, r11, 1);
    goto label_0x208e64;
    r63 = DYMsg(r7, @selector(isEqualToString:), @"fansAnchor");
    if (!r63) goto label_0x208e38;
    r64 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"picked");
    r65 = DYMsg(r64, @selector(boolValue));
    r66 = DYMsg(objc_getClass("DAITheme"), @selector(makeCheckBadgeSelected:), r65);
    r67 = DYMsg(v0, @selector(setAccessoryView:), r66);

label_0x208dd4: ;
    goto label_0x208e08;

label_0x208ddc: ;
    r68 = DYMsg(v0, @selector(setAccessoryView:), r64);
    if (!r42) goto label_0x208df0;
    r69 = DYMsg(v0, @selector(setSelectionStyle:), 0);
    return v0;
    r70 = DYMsg(r7, @selector(isEqualToString:), @"info");
    if (!r70) goto label_0x208e08;
    r71 = DYMsg(v0, @selector(setSelectionStyle:), 0);
    goto label_0x208e08;
    r72 = hook_or_fn_0x316648(r8, 0, r11, 1);
    goto label_0x208bcc;
    r73 = DYMsg(r7, @selector(isEqualToString:), @"info");
    if (!r73) goto label_0x208eac;
    r74 = DYMsg(r41, @selector(length));
    if (!r74) goto label_0x208eac;
    r75 = hook_or_fn_0x316ab8(r8, r41, r11, 0);
    r76 = DYMsg(r75, @selector(setSelectionStyle:), 0);
    goto label_0x208bcc;
    r77 = hook_or_fn_0x316648(r8, 0, r11, 0);
    goto label_0x208bc8;

label_0x2089f8: ;
label_0x208adc: ;
label_0x208af4: ;
label_0x208b40: ;
label_0x208b4c: ;
label_0x208b70: ;
label_0x208b84: ;
label_0x208bb0: ;
label_0x208bcc: ;
label_0x208d3c: ;
label_0x208d84: ;
label_0x208de0: ;
label_0x208df0: ;
label_0x208e08: ;
label_0x208e38: ;
label_0x208e4c: ;
label_0x208e64: ;
label_0x208e74: ;
label_0x208eac: ;
    return (id)DYVal();
}

// [0x208ec8..0x208fe4]
- (void)onSwitchChanged:(id)onSwitchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(onSwitchChanged, @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x208fd4;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"fansCheckin.enabled");
    if (!r3) goto label_0x208fa8;
    r4 = DYMsg(self, @selector(fansSnapshot));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"selected");
    r6 = DYMsg(self, @selector(fansSnapshot));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"minutes");
    r8 = DYMsg(r7, @selector(integerValue));
    r9 = DYMsg(self, @selector(fansAccount));
    r10 = DYMsg(self, @selector(fansGeneration));
    r11 = DYMsg(onSwitchChanged, @selector(isOn));
    r12 = hook_or_fn_0x2299a0(r9, r10, ((r5 == 0) ? DYVal(NSArray0__struct ) : DYVal(r5)), r8);

label_0x208fa8: ;
    r13 = DYMsg(onSwitchChanged, @selector(isOn));
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r13);
    r15 = hook_or_fn_0x191c70(r1, r14, r13);
    r16 = hook_or_fn_0x304da4(r14, r14, r13);
    return;

label_0x208fd4: ;
    return;
}

// [0x208fe4..0x209724]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal v0, v29, v30;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(sections));
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"rows");
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"kind");
    r9 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"key");
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"title");
    r11 = DYMsg(r8, @selector(isEqualToString:), @"nav");
    if (!r11) goto label_0x209114;
    r12 = hook_or_fn_0x20a8b4(r9, v30, @"nav", 1);
    if (!r12) goto label_0x20910c;
    r13 = DYMsg(self, @selector(navigationController));
    r14 = DYMsg(r13, @selector(pushViewController:animated:), r12, 1);
    goto label_0x2094dc;

label_0x209114: ;
    r15 = DYMsg(r8, @selector(isEqualToString:), @"option");
    if (!r15) goto label_0x2092d0;
    r16 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"labels");
    r17 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"values");
    r18 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r19 = DYMsg(r18, @selector(objectForKey:), r9);
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(v29 - 0x70) = /* weak */ self;
    r21 = DYMsg(r16, @selector(count));
    if (0 >= r21) goto label_0x209474;
    r22 = DYMsg(r17, @selector(count));
    if (0 >= r22) goto label_0x209474;
    r23 = DYMsg(r17, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(r23, @selector(isEqual:), r19);
    if (!r24) goto label_0x20923c;
    r25 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✓ %@");
    goto label_0x209250;
    r27 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);

label_0x209250: ;
    r28 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r27, r24, (v29 - 0xa8));
    r29 = DYMsg(r20, @selector(addObject:), r28);
    goto label_0x2091c8;

label_0x2092d0: ;
    r30 = DYMsg(r16, @selector(isEqualToString:), @"slider");
    if (!r30) goto label_0x2094fc;
    r31 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"factor");
    r32 = DYMsg(r31, @selector(doubleValue));
    r33 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"min");
    r34 = DYMsg(r33, @selector(doubleValue));
    r35 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"max");
    r36 = DYMsg(r35, @selector(doubleValue));
    r37 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"def");
    r38 = DYMsg(r37, @selector(doubleValue));
    r39 = hook_or_fn_0x191ba4(r20, @"def");
    r40 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"unit");
    *(v29 - 0x70) = /* weak */ self;
    r41 = hook_or_fn_0x4c3af8(self, (v29 - 0x70), r31, r23);
    goto label_0x2094d4;

label_0x209474: ;
    r42 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r43 = DYMsg(r20, @selector(addObject:), r42);
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r42, @"slider.horizontal.3", 0, 0, r20);

label_0x2094d4: ;

label_0x2094d8: ;
    return;

label_0x2094fc: ;
    r45 = DYMsg(r16, @selector(isEqualToString:), @"color");
    if (!r45) goto label_0x209588;
    r46 = DYMsg(self, @selector(setActiveColorKey:), r9);
    r47 = DYMsg(objc_getClass("UIColorPickerViewController"), @selector(new));
    r48 = hook_or_fn_0x191bfc(r9, r9);
    r49 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r50 = hook_or_fn_0x192304(r48, r49, r9);
    r51 = DYMsg(r47, @selector(setSelectedColor:), r50);
    r52 = DYMsg(r47, @selector(setSupportsAlpha:), 0);
    r53 = DYMsg(r47, @selector(setDelegate:), self);
    r54 = DYMsg(self, @selector(presentViewController:animated:completion:), r47, 1, 0);
    goto label_0x20910c;
    r55 = DYMsg(r16, @selector(isEqualToString:), @"fansAnchor");
    if (!r55) goto label_0x2095d0;
    r56 = DYMsg(self, @selector(fansSnapshot));
    r57 = DYMsg(r56, @selector(objectForKeyedSubscript:), @"selected");
    r58 = DYMsg(r57, @selector(mutableCopy));
    if (!r58) goto label_0x2095ec;
    goto label_0x209604;
    r59 = DYMsg(r16, @selector(isEqualToString:), @"action");
    if (!r59) goto label_0x2094dc;
    r60 = DYMsg(self, @selector(handleActionKey:), r58);
    goto label_0x2094dc;

label_0x2095ec: ;
    r61 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r62 = DYMsg(r61, @selector(containsObject:), r9);
    if (!r62) goto label_0x20962c;
    r63 = DYMsg(r61, @selector(removeObject:), r9);
    goto label_0x209630;
    r64 = DYMsg(r61, @selector(addObject:), r9);

label_0x209630: ;
    r65 = DYMsg(self, @selector(fansSnapshot));
    r66 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"minutes");
    r67 = DYMsg(r66, @selector(integerValue));
    r68 = DYMsg(self, @selector(fansSnapshot));
    r69 = DYMsg(r68, @selector(objectForKeyedSubscript:), @"enabled");
    r70 = DYMsg(r69, @selector(boolValue));
    if (!(r70 & 1)) goto label_0x20969c;
    goto label_0x2096a4;
    r71 = hook_or_fn_0x190cc4(@"fansCheckin.enabled", @"enabled");
    r72 = DYMsg(self, @selector(fansAccount));
    r73 = DYMsg(self, @selector(fansGeneration));
    r74 = hook_or_fn_0x2299a0(r72, r73, r61, r67);
    r75 = DYMsg(self, @selector(refresh));
    goto label_0x2094d8;
    goto label_0x209710;
    goto label_0x209718;
    goto label_0x209718;
    goto label_0x209718;
    goto label_0x209718;

label_0x209710: ;
    goto label_0x20971c;

label_0x209718: ;
    r76 = __Unwind_Resume(v0);

label_0x20910c: ;
label_0x2091c8: ;
label_0x20923c: ;
label_0x2094dc: ;
label_0x209588: ;
label_0x2095d0: ;
label_0x209604: ;
label_0x20962c: ;
label_0x20969c: ;
label_0x2096a4: ;
label_0x20971c: ;
    return;
}

// [0x209724..0x2098e8]
- (id)tableView:(id)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(id)trailingSwipeActionsConfigurationForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x38, local_0x40, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(sections));
    r2 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(section));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"rows");
    r5 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"kind");
    r8 = DYMsg(r7, @selector(isEqualToString:), @"fansAnchor");
    if (!r8) goto label_0x2098a4;
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"key");
    *&local_0x38 = /* weak */ self;
    r10 = DYMsg(objc_getClass("UIContextualAction"), @selector(contextualActionWithStyle:title:handler:), 1, @"移除", &local_0x8);
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 1);
    r12 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r11);
    goto label_0x2098a8;

label_0x2098a4: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2098c8;
    return 0;

label_0x2098c8: ;
    goto label_0x2098d0;

label_0x2098d0: ;
    goto label_0x2098e4;
    r13 = __Unwind_Resume(&local_0x38);

label_0x2098a8: ;
label_0x2098e4: ;
    return (id)DYVal();
}

// [0x2098e8..0x2099bc]
- (void)colorPickerViewControllerDidFinish:(id)colorPickerViewControllerDidFinish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x20, local_0x28, local_0x30;
    DYVal v29;
    r1 = DYMsg(self, @selector(activeColorKey));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2099b0;
    r3 = DYMsg(colorPickerViewControllerDidFinish, @selector(selectedColor));
    r4 = DYMsg(r3, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r6 = DYMsg(self, @selector(activeColorKey));
    r7 = hook_or_fn_0x191c70(r6, r5, @"#%02X%02X%02X", &local_0x30);
    r8 = hook_or_fn_0x304da4(r6, r5, @"#%02X%02X%02X", &local_0x30);
    r9 = DYMsg(self, @selector(refresh));
    return;

label_0x2099b0: ;
    return;
}

// [0x2099bc..0x20a08c]
- (void)handleActionKey:(id)handleActionKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x70;
    DYVal v0, v10, v11, v29;
    *(v29 - 0x70) = /* weak */ self;
    r1 = DYMsg(handleActionKey, @selector(isEqualToString:), @"liveAnalysisAppearance");
    if (!r1) goto label_0x209a14;
    r2 = DYMsg(objc_getClass("DY778LAAppearanceEditor"), @selector(new));
    if (!r2) goto label_0x209a08;
    r3 = hook_or_fn_0x1912a8(self, r2, @"liveAnalysisAppearance");

label_0x209a08: ;

label_0x209a0c: ;
    goto label_0x209b9c;

label_0x209a14: ;
    r4 = DYMsg(handleActionKey, @selector(isEqualToString:), @"liveAnalysis.getVisitor");
    if (!r4) goto label_0x209a44;
    r5 = hook_or_fn_0x2b5f24(r4, @"liveAnalysis.getVisitor");
    if (!r5) goto label_0x209a70;
    if (!g_data_0x88e668) goto label_0x209b6c;
    goto label_0x209a78;

label_0x209a44: ;
    r6 = DYMsg(handleActionKey, @selector(isEqualToString:), @"liveAnalysis.clearVisitor");
    if (!r6) goto label_0x209a80;
    r7 = hook_or_fn_0x2b5cfc(@{@"owner": @"guest", @"paused": @(0x0001f0)}, @"liveAnalysis.clearVisitor");
    if (!r7) goto label_0x209aac;
    r8 = hook_or_fn_0x2b5e10(1, @"liveAnalysis.clearVisitor");
    goto label_0x209ab8;

label_0x209a70: ;

label_0x209a78: ;
    r9 = hook_or_fn_0x192488();
    goto label_0x209b9c;

label_0x209a80: ;
    r10 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fetchGuestTTWID");
    if (!r10) goto label_0x209acc;
    r11 = hook_or_fn_0x302aec(0x88e000, @"fetchGuestTTWID");
    if (!r11) goto label_0x209bac;
    r12 = hook_or_fn_0x192488(@"请退出直播间后再获取游客 ttwid", @"fetchGuestTTWID");
    goto label_0x209c9c;

label_0x209aac: ;
    r13 = hook_or_fn_0x192488(@"未能清除本机副本，请解锁后重试");

label_0x209ab8: ;
    r14 = hook_or_fn_0x192874(@"已清除分析访客 ttwid");
    r15 = DYMsg(0x88e000, @selector(refresh));
    goto label_0x209b9c;

label_0x209acc: ;
    r16 = DYMsg(handleActionKey, @selector(isEqualToString:), @"editGuestTTWID");
    if (!r16) goto label_0x209c4c;
    r17 = hook_or_fn_0x191bfc(@"liveTools.ttwid", @"editGuestTTWID");
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsInputDialogFromViewController:symbolName:title:message:initialText:placeholder:confirmTitle:cancelTitle:onConfirm:onCancel:), 0x88e000, @"key.fill", @"设置游客 ttwid", @"粘贴独立游客会话 ttwid，留空保存可清除", r17, @"粘贴 ttwid 字符串", @"取消", @"保存", v10, v11);

label_0x209b64: ;
    goto label_0x209b9c;

label_0x209b6c: ;
    r19 = hook_or_fn_0x2b5cfc(@{@"owner": @"guest"});
    if (!(r19 & 1)) goto label_0x209ca4;
    r20 = hook_or_fn_0x2b5e10(1);
    if (g_data_0x88e668) goto label_0x209b90;
    g_data_0x88be6c = 0;
    g_data_0x88e670 = 0;

label_0x209b90: ;
    r21 = hook_or_fn_0x2b637c(__global_block_0x2b64e4);
    return;

label_0x209bac: ;
    r22 = DYMsg(objc_getClass("DY778GuestBrowserController"), @selector(new));
    r23 = DYMsg(r22, @selector(setTitle:), @"获取游客 ttwid");
    r24 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://www.douyin.com/");
    r25 = DYMsg(r22, @selector(setStartURL:), r24);
    r26 = DYMsg(r22, @selector(setBrowserUserAgent:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X) AppleWebKit/605.1.15 Version/16.5 Mobile/15E148 Safari/604.1");
    r27 = DYMsg(r22, @selector(setInstructions:), @"请保持游客状态。网页签发 ttwid 后会提示保存。");
    r28 = DYMsg(r22, @selector(setResultTitle:), @"游客 ttwid 获取成功");
    r29 = DYMsg(r22, @selector(setResultDetail:), @"保存到本机，供直播隐身模式使用。");
    r30 = DYMsg(r22, @selector(setSavedMessage:), @"游客 ttwid 已保存");
    r31 = hook_or_fn_0x1912a8(0x88e000, r22, @"游客 ttwid 已保存");
    goto label_0x209c98;

label_0x209c4c: ;
    r32 = DYMsg(handleActionKey, @selector(isEqualToString:), @"redEnvelopeHistory");
    if (!r32) goto label_0x209cb0;
    r33 = hook_or_fn_0x32fd74((v29 - 0x68), @"redEnvelopeHistory");

label_0x209c98: ;

label_0x209c9c: ;
    goto label_0x209a0c;

label_0x209ca4: ;
    goto label_0x209a78;

label_0x209cb0: ;
    r34 = DYMsg(handleActionKey, @selector(isEqualToString:), @"superLuckyHistory");
    if (!r34) goto label_0x209ce0;
    r35 = DYMsg(objc_getClass("DY778SLHistoryController"), @selector(new));
    r36 = hook_or_fn_0x1912a8(0x88e000, r35, @"superLuckyHistory");
    goto label_0x209a08;

label_0x209ce0: ;
    r37 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fansCheckin.refreshRoster");
    if (!r37) goto label_0x209d7c;
    r38 = DYMsg(0x88e000, @selector(fansLoading));
    if ((r38 & 1)) goto label_0x209b9c;
    r39 = DYMsg(0x88e000, @selector(setFansLoading:), 1);
    r40 = DYMsg(0x88e000, @selector(setFansRosterMsg:), @"正在拉取粉丝团名单…");
    r41 = DYMsg(0x88e000, @selector(refresh));
    r42 = DYMsg(0x88e000, @selector(fansAccount));
    r43 = DYMsg(0x88e000, @selector(fansGeneration));
    r44 = hook_or_fn_0x227f94(r42, r43, &local_0x70);
    goto label_0x209b64;

label_0x209d7c: ;
    r45 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fansCheckin.catchUp");
    if (!r45) goto label_0x209dc4;
    r46 = DYMsg(r43, @selector(fansAccount));
    r47 = DYMsg(r43, @selector(fansGeneration));
    r48 = hook_or_fn_0x2297cc(r46, r47, @"fansCheckin.catchUp");
    r49 = hook_or_fn_0x192488(@"已开始一键补签已选主播", r47, @"fansCheckin.catchUp");
    goto label_0x209ac4;

label_0x209dc4: ;
    r50 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fansCheckin.time");
    if (!r50) goto label_0x209ea0;
    r51 = DYMsg(r43, @selector(fansSnapshot));
    r52 = DYMsg(r51, @selector(objectForKeyedSubscript:), @"minutes");
    r53 = DYMsg(r52, @selector(integerValue));
    r54 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld");
    r55 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsInputDialogFromViewController:symbolName:title:message:initialText:placeholder:confirmTitle:cancelTitle:onConfirm:onCancel:), r43, @"clock.fill", @"每日签到时间", @"输入 24 小时制时间，例如 00:05 或 08:30", r54, @"HH:mm", @"取消", @"保存", v10, v11);
    goto label_0x209a08;

label_0x209ea0: ;
    r56 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fansQuery.library");
    if (!r56) goto label_0x209ecc;
    r57 = hook_or_fn_0x23d290(r56, @"fansQuery.library");
    if (!r57) goto label_0x209a08;
    r58 = hook_or_fn_0x1912a8(r43, r57, @"fansQuery.library");
    goto label_0x209a08;

label_0x209ecc: ;
    r59 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fansQuery.levelStyle");
    if (!r59) goto label_0x209ef8;
    r60 = DYMsg(objc_getClass("DY778FansLevelEditor"), @selector(new));
    r61 = hook_or_fn_0x1912a8(r43, r60, @"fansQuery.levelStyle");
    goto label_0x209cd8;

label_0x209ef8: ;
    r62 = DYMsg(handleActionKey, @selector(isEqualToString:), @"fansQuery.manual");
    if (!r62) goto label_0x209f70;
    r63 = hook_or_fn_0x190cc4(@"fans.enabled", @"fansQuery.manual");
    if (!r63) goto label_0x209fbc;
    r64 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsInputDialogFromViewController:symbolName:title:message:initialText:placeholder:confirmTitle:cancelTitle:onConfirm:onCancel:), r43, @"star.circle.fill", @"手动查询星牌", @"输入对方抖音号、数字 UID 或主页分享链接", @"", @"抖音号 / UID / 主页链接", __global_block_0x20a5ac, @"取消", @"查询", v11);
    goto label_0x209b9c;

label_0x209f70: ;
    r65 = DYMsg(handleActionKey, @selector(isEqualToString:), @"chatTime.customFormat");
    if (!r65) goto label_0x209b9c;
    r66 = hook_or_fn_0x191bfc(@"time.format", @"chatTime.customFormat");
    r67 = DYMsg(r66, @selector(length));
    if (!r67) goto label_0x209fc8;
    r68 = hook_or_fn_0x191bfc(@"time.format", @"chatTime.customFormat");
    goto label_0x209fd0;

label_0x209fbc: ;
    goto label_0x209a78;

label_0x209fc8: ;
    r69 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsInputDialogFromViewController:symbolName:title:message:initialText:placeholder:confirmTitle:cancelTitle:onConfirm:onCancel:), r43, @"clock.fill", @"自定义时间格式", @"支持标准日期占位符，如 HH:mm:ss 或 MM/dd HH:mm", @"HH:mm:ss", @"HH:mm:ss", @"取消", @"保存", v10, v11);
    if (!r67) goto label_0x20a038;
    goto label_0x209b64;
    goto label_0x20a074;
    goto label_0x20a080;
    goto label_0x20a06c;
    goto label_0x20a080;
    goto label_0x20a074;
    goto label_0x20a080;

label_0x20a06c: ;

label_0x20a074: ;
    goto label_0x20a084;
    goto label_0x20a080;

label_0x20a080: ;
    r70 = __Unwind_Resume(v0);

label_0x209ac4: ;
label_0x209b9c: ;
label_0x209cd8: ;
label_0x209fd0: ;
label_0x20a038: ;
label_0x20a084: ;
    return;
}

// [0x20a08c..0x20a098]
- (id)page {
    return self->_page;
}

// [0x20a098..0x20a0a4]
- (void)setPage:(id)page {
    self->_page = page;
    return;
}

// [0x20a0a4..0x20a0b0]
- (id)sections {
    return self->_sections;
}

// [0x20a0b0..0x20a0bc]
- (void)setSections:(id)sections {
    self->_sections = sections;
    return;
}

// [0x20a0bc..0x20a0c8]
- (id)activeColorKey {
    return self->_activeColorKey;
}

// [0x20a0c8..0x20a0d4]
- (void)setActiveColorKey:(id)activeColorKey {
    self->_activeColorKey = activeColorKey;
    return;
}

// [0x20a0d4..0x20a0e0]
- (id)fansSnapshot {
    return self->_fansSnapshot;
}

// [0x20a0e0..0x20a10c]
- (void)setFansSnapshot:(id)fansSnapshot {
    self->_fansSnapshot = fansSnapshot;
    return;
}

// [0x20a10c..0x20a118]
- (id)fansAccount {
    return self->_fansAccount;
}

// [0x20a118..0x20a124]
- (void)setFansAccount:(id)fansAccount {
    self->_fansAccount = fansAccount;
    return;
}

// [0x20a124..0x20a130]
- (NSUInteger)fansGeneration {
    return self->_fansGeneration;
}

// [0x20a130..0x20a13c]
- (void)setFansGeneration:(NSUInteger)fansGeneration {
    self->_fansGeneration = fansGeneration;
    return;
}

// [0x20a13c..0x20a148]
- (BOOL)fansLoading {
    return self->_fansLoading;
}

// [0x20a148..0x20a154]
- (void)setFansLoading:(BOOL)fansLoading {
    self->_fansLoading = fansLoading;
    return;
}

// [0x20a154..0x20a160]
- (id)fansRosterMsg {
    return self->_fansRosterMsg;
}

// [0x20a160..0x20a16c]
- (void)setFansRosterMsg:(id)fansRosterMsg {
    self->_fansRosterMsg = fansRosterMsg;
    return;
}


@end
