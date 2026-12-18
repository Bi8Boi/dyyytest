// ============================================================================
//  DY778LiveEntryCollection.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveEntryCollection : NSObject
//  Layout    : Binary Class @ 0x885958 | Instance Size: 136 bytes
//  Members   : 13 ivars, 13 properties, 37 methods, 12 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LiveEntryImageView, DY778LiveEntryRecord, DY778LiveEntryTile, DY778LiveFloatingButton, NSDictionary, NSMutableArray, NSMutableDictionary (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2cd7ac..0x2cd8c8] // Refs: NSNumber, NSUserDefaults
DYVal hook_or_fn_0x2cd7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2cd820;
    r2 = DYMsg(@"liveEntries.icon.", @selector(stringByAppendingString:), arg0);
    r3 = hook_or_fn_0x191bfc(r2, arg1, arg0, arg3);
    r4 = DYMsg(r3, @selector(hasPrefix:), @"asset:");
    if (!r4) goto label_0x2cd828;
    r5 = hook_or_fn_0x2cd4ac(arg0, arg1, @"asset:", arg3);
    if (r5) goto label_0x2cd830;

label_0x2cd820: ;
    goto label_0x2cd8b8;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(@"liveEntries.hideText.", @selector(stringByAppendingString:), arg0);
    r8 = DYMsg(r6, @selector(objectForKey:), r7);
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, r7);
    if (!(r10 & 1)) goto label_0x2cd88c;
    r11 = DYMsg(r8, @selector(boolValue));
    goto label_0x2cd8b4;

label_0x2cd88c: ;
    r12 = hook_or_fn_0x2cda68(arg0);
    if (!r12) goto label_0x2cd8b0;
    r13 = hook_or_fn_0x2cd4ac(arg0);
    goto label_0x2cd8b4;

label_0x2cd8b0: ;
    return 0;

label_0x2cd828: ;
label_0x2cd830: ;
label_0x2cd8b4: ;
label_0x2cd8b8: ;
    return (DYVal)DYVal();
}

// [0x2cd8c8..0x2cd978] // Refs: NSNumber, NSUserDefaults
DYVal hook_or_fn_0x2cd8c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2cd964;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(@"liveEntries.iconScale.", @selector(stringByAppendingString:), arg0);
    r4 = DYMsg(r2, @selector(objectForKey:), r3);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3, arg3);
    if (!(r6 & 1)) goto label_0x2cd95c;
    r7 = DYMsg(r4, @selector(doubleValue));
    if (@selector(iconOnlyMode) > 9218868437227405311) goto label_0x2cd95c;
    r8 = DYMsg(r4, @selector(doubleValue));
    goto label_0x2cd968;

label_0x2cd964: ;
    return arg0;

label_0x2cd95c: ;
label_0x2cd968: ;
    return (DYVal)DYVal();
}

// [0x2cd978..0x2cda68] // Refs: DY778LiveEntryImageView
DYVal hook_or_fn_0x2cd978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6e, arg2, v30);
    r2 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(arg0, @selector(setHidden:), ((arg1 == 0) ? arg2 : (0 + 1)));
    if (!arg1) goto label_0x2cda44;
    if (r1) goto label_0x2cda0c;
    r4 = DYMsg(DYMsg(objc_getClass("DY778LiveEntryImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(r4, @selector(setUserInteractionEnabled:), 0);
    r6 = DYMsg(r4, @selector(setIsAccessibilityElement:), 0);
    r7 = DYMsg(arg0, @selector(superview));
    r8 = DYMsg(r7, @selector(insertSubview:aboveSubview:), r4, arg0);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6e, r4, 1);

label_0x2cda0c: ;
    r10 = DYMsg(r4, @selector(image));
    if (r10 == arg1) goto label_0x2cda30;
    r11 = DYMsg(r4, @selector(setImage:), arg1);

label_0x2cda30: ;
    r12 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r13 = DYMsg(r4, @selector(setHidden:), arg2);
    goto label_0x2cda54;

label_0x2cda44: ;
    if (!r4) goto label_0x2cda58;
    r14 = DYMsg(r4, @selector(removeFromSuperview));
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6e, 0, 1);
    return arg0;

label_0x2cda54: ;
label_0x2cda58: ;
    return (DYVal)DYVal();
}

// [0x2cda68..0x2cdac0]
DYVal hook_or_fn_0x2cda68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2cdaac;
    r2 = DYMsg(@"liveEntries.transparent.", @selector(stringByAppendingString:), arg0);
    r3 = hook_or_fn_0x190cc4(r2, arg1, arg0, arg3);
    goto label_0x2cdab0;

label_0x2cdaac: ;
    return 0;

label_0x2cdab0: ;
    return (DYVal)DYVal();
}

// [0x2cdac0..0x2cdc44] // Keys: DYInsSparkPreferencesChangedNotification | Refs: NSDictionary, NSNotificationCenter
DYVal hook_or_fn_0x2cdac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48, local_0x50, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@"liveEntries.icon.", @selector(stringByAppendingString:), arg0[0x20]);
    r2 = hook_or_fn_0x191bfc(r1, arg1, arg0[0x20], arg3);
    r3 = DYMsg(r2, @selector(isEqual:), arg0[0x28]);
    if (!r3) goto label_0x2cdc20;
    r4 = DYMsg(g_data_0x88e6c0, @selector(objectForKeyedSubscript:), arg0[0x20]);
    r5 = DYMsg(r4, @selector(isEqual:), arg0[0x28]);
    if (!r5) goto label_0x2cdc2c;
    if (!arg1) goto label_0x2cdb54;
    r6 = DYMsg(g_data_0x88e6b8, @selector(setObject:forKeyedSubscript:), arg1, arg0[0x20]);
    r7 = DYMsg(g_data_0x88e6c8, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r8) goto label_0x2cdba8;

label_0x2cdb7c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2cdb8c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(setNeedsLayout));
    if ((0 + 1) < r8) goto label_0x2cdb80;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r11) goto label_0x2cdb7c;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(@"liveEntries.icon.", @selector(stringByAppendingString:), arg0[0x20]);
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x48, 1);
    r15 = DYMsg(r12, @selector(postNotificationName:object:userInfo:), @"DYInsSparkPreferencesChangedNotification", 0, r14);
    goto label_0x2cdc24;

label_0x2cdc20: ;

label_0x2cdc24: ;
    if (stack_chk_guard != v8) goto label_0x2cdc40;
    return arg1;

label_0x2cdc40: ;

label_0x2cdb54: ;
label_0x2cdb80: ;
label_0x2cdb8c: ;
label_0x2cdba8: ;
label_0x2cdc2c: ;
    return (DYVal)DYVal();
}

// [0x2cdc44..0x2cdc84] // GlobalBlock struct @ 0x745b90 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x2cdc44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e6b8 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e6c0 = r2;
    return g_data_0x88e6c0;
}

// [0x2cf770..0x2cf7ac]
DYVal hook_or_fn_0x2cf770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x190cc4(@"liveEntries.collectDuration", arg1, arg2, arg3);
    if (!r1) goto label_0x2cf7a0;
    r2 = hook_or_fn_0x190cc4(@"liveEntries.collect", arg1, arg2, arg3);
    if (!r2) goto label_0x2cf7a0;
    return hook_or_fn_0x190cc4(@"liveInfo.duration", arg1, arg2, arg3);

label_0x2cf7a0: ;
    return 0;
}

// [0x2cf7ac..0x2cf7d0]
DYVal hook_or_fn_0x2cf7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x2cf7d0..0x2cf820]
DYVal hook_or_fn_0x2cf7d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6f, arg2, arg3);
    if (!r1) goto label_0x2cf80c;
    r2 = DYMsg(r1, @selector(requestedHidden));
    r3 = DYMsg(arg0, @selector(setHidden:), r2);
    r4 = hook_or_fn_0x2d2b90(arg0, 0x88be6f, r2, arg3);
    return arg0;

label_0x2cf80c: ;
    return (DYVal)DYVal();
}

// [0x2cf820..0x2cf88c]
DYVal hook_or_fn_0x2cf820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(identifier));
    r2 = DYMsg(arg0[0x20], @selector(indexOfObject:), r1);
    r3 = DYMsg(arg2, @selector(identifier));
    r4 = DYMsg(arg0[0x20], @selector(indexOfObject:), r3);
    return ((r2 >= r4) ? (r2 > r4) : 0);
}

// [0x2cf88c..0x2cf8f0]
DYVal hook_or_fn_0x2cf88c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refresh));
    r2 = DYMsg(*(arg0 + 0x20), @selector(setQueued:), 0);
    if (0) goto label_0x2cf8c0;
    return *(arg0 + 0x20);

label_0x2cf8c0: ;
    r3 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2cf8d8;
    if (!0) goto label_0x2cf8dc;

label_0x2cf8d8: ;
    r4 = DYCallSDK(objc_end_catch);
    r5 = __Unwind_Resume(r3);
    r6 = DYCallSDK(objc_terminate, r5);
    r7 = DYCallSDK(objc_begin_catch, r6);
    goto label_0x2cf8a8;

label_0x2cf8a8: ;
label_0x2cf8dc: ;
    return (DYVal)DYVal();
}

// [0x2cf8f0..0x2cf97c]
DYVal hook_or_fn_0x2cf8f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d0 = 0.0, d15 = 0.0;
    r1 = hook_or_fn_0x190cc4(@"liveEntries.snapToEdge", arg1, arg2, arg3);
    if (!r1) goto label_0x2cf96c;
    r2 = DYCallSDK(CGRectGetMidX, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGRectGetMidX, r2, arg1, arg2, arg3);
    if (d15 <= d0) goto label_0x2cf960;
    r4 = DYCallSDK(CGRectGetMinX, r3, arg1, arg2, arg3);
    goto label_0x2cf96c;
    r5 = DYCallSDK(CGRectGetMaxX, r4, arg1, arg2, arg3);

label_0x2cf96c: ;
    return v0;

label_0x2cf960: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveEntryCollection

@implementation DY778LiveEntryCollection

// [0x2cdc84..0x2cdce4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(button));
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYMsg(self, @selector(menu));
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryCollection")), @selector(dealloc));
    return;
}

// [0x2cdce4..0x2cdd38]
- (void)queueRefresh {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(queued));
    if ((r1 & 1)) goto label_0x2cdd30;
    r2 = DYMsg(self, @selector(setQueued:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x2cdd30: ;
    return;
}

// [0x2cdd38..0x2ce148]
- (id)availableEntries {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x30, local_0x70, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(self, @selector(root));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r4) goto label_0x2cde34;

label_0x2cdd9c: ;

label_0x2cdda0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2cddb0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x2cddb0: ;
    r6 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be6f);
    if (!r6) goto label_0x2cde18;
    r7 = DYMsg(r6, @selector(requestedHidden));
    if ((r7 & 1)) goto label_0x2cde18;
    r8 = DYMsg(r6, @selector(synthetic));
    if ((r8 & 1)) goto label_0x2cde14;
    r9 = DYMsg(r6, @selector(control));
    r10 = DYMsg(r9, @selector(window));
    if (!r10) goto label_0x2cde18;
    r11 = DYMsg(r1, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x2cdda0;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r12) goto label_0x2cdd9c;
    r13 = hook_or_fn_0x190cc4(@"liveEntries.collect", 0x88be6f, &local_0x30, &local_0x70);
    if (!r13) goto label_0x2cdf70;
    r14 = DYMsg(self, @selector(cardIdentityRecord));
    if (r14) goto label_0x2cdf28;
    r15 = DYMsg(objc_getClass("DY778LiveEntryRecord"), @selector(new));
    r16 = DYMsg(self, @selector(setCardIdentityRecord:), r15);
    r17 = DYMsg(self, @selector(cardIdentityRecord));
    r18 = DYMsg(r17, @selector(setIdentifier:), @"liveTools.cardIdentity");
    r19 = DYMsg(@{@"liveAnalysis.entryPosition": @"直播数据", @"liveInfo.duration": @"开播时长", @"liveTools.cardIdentity": @"卡片身份", @"liveTools.identityPosition": @"直播身份", @"liveTools.schedulerPosition": @"定时弹幕", @"lucky.entry": @"福袋助手", @"redEnvelope.entryPosition": @"红包助手", @"superLucky.entryPosition": @"超级福袋"}, @selector(objectForKeyedSubscript:), @"liveTools.cardIdentity");
    r20 = DYMsg(self, @selector(cardIdentityRecord));
    r21 = DYMsg(r20, @selector(setTitle:), r19);
    r22 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.badge.checkmark");
    r23 = DYMsg(self, @selector(cardIdentityRecord));
    r24 = DYMsg(r23, @selector(setIcon:), r22);
    r25 = DYMsg(self, @selector(cardIdentityRecord));
    r26 = DYMsg(r25, @selector(setSynthetic:), 1);
    r27 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", 0x88be6f, 1, &local_0x70);
    r28 = DYMsg(self, @selector(cardIdentityRecord));
    r29 = DYMsg(r28, @selector(setDetail:), ((r27 != 0) ? DYVal(@"已开启 · 点卡片选身份" ) : DYVal(@"已关闭 · 点此开启")));
    r30 = DYMsg(self, @selector(cardIdentityRecord));
    r31 = DYMsg(r1, @selector(addObject:), r30);

label_0x2cdf70: ;
    r32 = DYMsg(self, @selector(roomID));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x2ce0ec;
    r34 = hook_or_fn_0x2cf770(r33);
    if (!r34) goto label_0x2ce0f0;
    r35 = DYMsg(self, @selector(clockRecord));
    if (r35) goto label_0x2ce074;
    r36 = DYMsg(objc_getClass("DY778LiveEntryRecord"), @selector(new));
    r37 = DYMsg(self, @selector(setClockRecord:), r36);
    r38 = DYMsg(self, @selector(clockRecord));
    r39 = DYMsg(r38, @selector(setIdentifier:), @"liveInfo.duration");
    r40 = DYMsg(@{@"liveAnalysis.entryPosition": @"直播数据", @"liveInfo.duration": @"开播时长", @"liveTools.cardIdentity": @"卡片身份", @"liveTools.identityPosition": @"直播身份", @"liveTools.schedulerPosition": @"定时弹幕", @"lucky.entry": @"福袋助手", @"redEnvelope.entryPosition": @"红包助手", @"superLucky.entryPosition": @"超级福袋"}, @selector(objectForKeyedSubscript:), @"liveInfo.duration");
    r41 = DYMsg(self, @selector(clockRecord));
    r42 = DYMsg(r41, @selector(setTitle:), r40);
    r43 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"clock.fill");
    r44 = DYMsg(self, @selector(clockRecord));
    r45 = DYMsg(r44, @selector(setIcon:), r43);
    r46 = DYMsg(self, @selector(clockRecord));
    r47 = DYMsg(r46, @selector(setSynthetic:), 1);

label_0x2ce074: ;
    r48 = DYMsg(self, @selector(host));
    r49 = DYMsg(self, @selector(roomID));
    r50 = DYMsg(self, @selector(clockRecord));
    r51 = DYMsg(r50, @selector(setDetail:), @"暂无开播时间");
    r52 = DYMsg(self, @selector(clockRecord));
    r53 = DYMsg(r1, @selector(addObject:), r52);
    goto label_0x2ce0f8;
    r54 = DYMsg(r52, @selector(setClockRecord:), 0);
    r55 = DYMsg(r1, @selector(sortUsingComparator:), &local_0x8);
    if (stack_chk_guard != @[@"liveTools.identityPosition", @"liveTools.cardIdentity", @"liveInfo.duration", @"liveAnalysis.entryPosition", @"redEnvelope.entryPosition", @"lucky.entry", @"superLucky.entryPosition", @"liveTools.schedulerPosition"]) goto label_0x2ce144;
    return r1;

label_0x2ce144: ;

label_0x2cde14: ;
label_0x2cde18: ;
label_0x2cde34: ;
label_0x2cdf28: ;
label_0x2ce0ec: ;
label_0x2ce0f0: ;
label_0x2ce0f8: ;
    return (id)DYVal();
}

// [0x2ce148..0x2ce248]
- (BOOL)active {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = hook_or_fn_0x190cc4(@"liveEntries.collect", v30);
    if (!r1) goto label_0x2ce1a8;
    r2 = DYMsg(self, @selector(root));
    r3 = DYMsg(self, @selector(host));
    r4 = DYMsg(r3, @selector(viewIfLoaded));
    if (r2 == r4) goto label_0x2ce1b0;
    goto label_0x2ce230;

label_0x2ce1a8: ;
    goto label_0x2ce23c;

label_0x2ce1b0: ;
    r5 = DYMsg(0, @selector(root));
    r6 = hook_or_fn_0x2e3630(r5);
    if (!(r6 & 1)) goto label_0x2ce1d4;
    goto label_0x2ce22c;

label_0x2ce1d4: ;
    r7 = DYMsg(0, @selector(host));
    r8 = DYMsg(0, @selector(roomID));
    r9 = hook_or_fn_0x302d00(r7, r8);
    if (!r9) goto label_0x2ce220;
    r10 = DYMsg(0, @selector(host));
    r11 = hook_or_fn_0x2e2910(r10, 0);
    goto label_0x2ce224;

label_0x2ce220: ;

label_0x2ce23c: ;
    return 0;

label_0x2ce224: ;
label_0x2ce22c: ;
label_0x2ce230: ;
    return (BOOL)DYVal();
}

// [0x2ce248..0x2ce9cc]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d3 = 0.0;
    r1 = DYMsg(self, @selector(root));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r3) goto label_0x2ce32c;

label_0x2ce2b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2ce2c0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2ce2c0: ;
    r5 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be6f);
    if (!r5) goto label_0x2ce314;
    r6 = hook_or_fn_0x2cf7d0(v8[0], 0x88be6f);
    r7 = DYMsg(v8[0], @selector(setNeedsLayout));
    r8 = hook_or_fn_0x190cc4(@"liveEntries.collect", 0x88be6f);
    if ((r8 & 1)) goto label_0x2ce314;
    r9 = DYMsg(objc_getClass("DY778LiveFloatingButton"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x2ce314;
    r11 = DYMsg(v8[0], @selector(fitInParent));
    if ((0 + 1) < r3) goto label_0x2ce2b4;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r12) goto label_0x2ce2b0;
    r13 = DYMsg(self, @selector(roomID));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x2ce380;
    r15 = hook_or_fn_0x190cc4(@"liveInfo.duration", r9, &local_0x50, (v29 - 0x100));
    if (!r15) goto label_0x2ce384;
    r16 = DYMsg(self, @selector(host));
    r17 = DYMsg(self, @selector(roomID));

label_0x2ce384: ;
    r18 = DYMsg(self, @selector(availableEntries));
    r19 = DYMsg(self, @selector(visibleEntries));
    r20 = DYMsg(r18, @selector(isEqualToArray:), r19);
    r21 = DYMsg(self, @selector(setVisibleEntries:), r18);
    r22 = DYMsg(self, @selector(active));
    if (!r22) goto label_0x2ce89c;
    r23 = DYMsg(r18, @selector(count));
    if (!r23) goto label_0x2ce89c;
    r24 = DYMsg(self, @selector(button));
    if (r24) goto label_0x2ce53c;
    r25 = DYMsg(DYMsg(objc_getClass("DY778LiveFloatingButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 44, d3));
    r26 = DYMsg(self, @selector(setButton:), r25);
    r27 = DYMsg(self, @selector(button));
    r28 = DYMsg(r27, @selector(setPositionKey:), @"liveEntries.collectionPosition");
    r29 = DYMsg(self, @selector(button));
    r30 = DYMsg(r29, @selector(setDefaultPosition:), @"liveEntries.collectionPosition");
    r31 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"square.grid.2x2.fill");
    r32 = DYMsg(self, @selector(button));
    r33 = DYMsg(r32, @selector(symbol));
    r34 = DYMsg(r33, @selector(setImage:), r31);
    r35 = DYMsg(self, @selector(button));
    r36 = DYMsg(r35, @selector(detail));
    r37 = DYMsg(r36, @selector(setText:), @"工具");
    r38 = DYMsg(self, @selector(button));
    r39 = DYMsg(r38, @selector(setAccessibilityLabel:), @"直播悬浮入口");
    r40 = DYMsg(self, @selector(button));
    r41 = DYMsg(r40, @selector(setAccessibilityHint:), @"点按展开，拖动调整位置");
    r42 = DYMsg(self, @selector(button));
    r43 = DYMsg(r42, @selector(addTarget:action:forControlEvents:), self, @selector(toggle), 64);

label_0x2ce53c: ;
    r44 = DYMsg(self, @selector(button));
    r45 = DYMsg(r44, @selector(superview));
    r46 = DYMsg(self, @selector(root));
    if (r45 == r46) goto label_0x2ce5b4;
    r47 = DYMsg(self, @selector(root));
    r48 = DYMsg(self, @selector(button));
    r49 = DYMsg(r47, @selector(addSubview:), r48);

label_0x2ce5b4: ;
    r50 = hook_or_fn_0x192208();
    r51 = DYMsg(self, @selector(button));
    r52 = DYMsg(r51, @selector(setOverrideUserInterfaceStyle:), r50);
    r53 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r54 = DYMsg(self, @selector(button));
    r55 = DYMsg(r54, @selector(setBackgroundColor:), r53);
    r56 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r57 = DYMsg(self, @selector(button));
    r58 = DYMsg(r57, @selector(symbol));
    r59 = DYMsg(r58, @selector(setTintColor:), r56);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r61 = DYMsg(self, @selector(button));
    r62 = DYMsg(r61, @selector(detail));
    r63 = DYMsg(r62, @selector(setTextColor:), r60);
    r64 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r65 = DYMsg(r64, @selector(colorWithAlphaComponent:), r60);
    r66 = DYMsg(self, @selector(button));
    r67 = DYMsg(r66, @selector(traitCollection));
    r68 = DYMsg(r65, @selector(resolvedColorWithTraitCollection:), r67);
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(self, @selector(button));
    r71 = DYMsg(r70, @selector(layer));
    r72 = DYMsg(r71, @selector(setBorderColor:), r69);
    r73 = DYMsg(self, @selector(button));
    r74 = DYMsg(r73, @selector(setHidden:), 0);
    r75 = DYMsg(self, @selector(button));
    r76 = DYMsg(r75, @selector(fitInParent));
    r77 = DYMsg(self, @selector(menu));
    if (!r77) goto label_0x2ce848;
    r78 = hook_or_fn_0x192208(r77, 0);
    r79 = DYMsg(self, @selector(menu));
    r80 = DYMsg(r79, @selector(setOverrideUserInterfaceStyle:), r78);
    r81 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r82 = DYMsg(self, @selector(menu));
    r83 = DYMsg(r82, @selector(traitCollection));
    r84 = DYMsg(r81, @selector(resolvedColorWithTraitCollection:), r83);
    r85 = DYMsg(r84, @selector(CGColor));
    r86 = DYMsg(self, @selector(panel));
    r87 = DYMsg(r86, @selector(layer));
    r88 = DYMsg(r87, @selector(setBorderColor:), r85);
    r89 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r90 = DYMsg(self, @selector(menu));
    r91 = DYMsg(r90, @selector(setTintColor:), r89);

label_0x2ce848: ;
    r92 = DYMsg(self, @selector(menu));
    if ((r92 != 0) != 1) goto label_0x2ce8b8;
    r93 = DYMsg(self, @selector(menuBounds));
    r94 = DYMsg(self, @selector(root));
    r95 = DYMsg(r94, @selector(bounds));
    r96 = DYCallSDK(CGRectEqualToRect, r95);
    if (!(r96 & 1)) goto label_0x2ce8c0;
    goto label_0x2ce8c4;
    r97 = DYMsg(self, @selector(close));
    r98 = DYMsg(self, @selector(button));
    r99 = DYMsg(r98, @selector(removeFromSuperview));
    goto label_0x2ce9ac;
    if (!r92) goto label_0x2ce8c4;
    r100 = DYMsg(self, @selector(close));

label_0x2ce8c4: ;
    r101 = DYMsg(self, @selector(menu));
    if (!r101) goto label_0x2ce8e4;
    r102 = DYMsg(self, @selector(layoutTiles));
    r103 = DYMsg(self, @selector(tiles));
    r104 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r104) goto label_0x2ce934;

label_0x2ce904: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2ce914;
    r105 = DYCallSDK(objc_enumerationMutation, r103);
    r106 = DYMsg((*DYVal(v8))[0], @selector(refresh));
    if ((0 + 1) < r104) goto label_0x2ce908;
    r107 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r107) goto label_0x2ce904;
    r108 = DYMsg(self, @selector(root));
    r109 = DYMsg(self, @selector(button));
    r110 = DYMsg(r108, @selector(bringSubviewToFront:), r109);
    r111 = DYMsg(self, @selector(menu));
    if (!r111) goto label_0x2ce9b0;
    r112 = DYMsg(self, @selector(root));
    r113 = DYMsg(self, @selector(menu));
    r114 = DYMsg(r112, @selector(bringSubviewToFront:), r113);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2ce9c8;
    return;

label_0x2ce9c8: ;

label_0x2ce2b4: ;
label_0x2ce314: ;
label_0x2ce32c: ;
label_0x2ce380: ;
label_0x2ce89c: ;
label_0x2ce8b8: ;
label_0x2ce8c0: ;
label_0x2ce8e4: ;
label_0x2ce908: ;
label_0x2ce914: ;
label_0x2ce934: ;
label_0x2ce9ac: ;
label_0x2ce9b0: ;
    return;
}

// [0x2ce9cc..0x2cea8c]
- (double)tileHeight {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(visibleEntries));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x2cea54;

label_0x2cea00: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2cea10;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r5 = hook_or_fn_0x2cd8c8(r4);
    if ((0 + 1) < r2) goto label_0x2cea04;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2cea00;
    goto label_0x2cea58;

label_0x2cea54: ;
    if (stack_chk_guard != v8) goto label_0x2cea88;
    return 72;

label_0x2cea88: ;

label_0x2cea04: ;
label_0x2cea10: ;
label_0x2cea58: ;
    return (double)DYVal();
}

// [0x2cea8c..0x2cebb0]
- (void)layoutTiles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(scroll));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(self, @selector(tileHeight));

label_0x2ceae0: ;
    r4 = DYMsg(self, @selector(tiles));
    r5 = DYMsg(r4, @selector(count));
    if (0 >= r5) goto label_0x2ceb50;
    r6 = DYMsg(self, @selector(tiles));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x2ceae0;

label_0x2ceb50: ;
    r9 = DYMsg(self, @selector(scroll));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYMsg(self, @selector(tiles));
    r12 = DYMsg(r11, @selector(count));
    r13 = DYMsg(self, @selector(scroll));
    r14 = DYMsg(r13, @selector(setContentSize:), v2);
    return;
}

// [0x2cebb0..0x2cec54]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(menu));
    if (!r1) goto label_0x2cebf0;
    r2 = DYMsg(self, @selector(button));
    r3 = hook_or_fn_0x2d2e04(r2, 0);

label_0x2cebf0: ;
    r4 = DYMsg(self, @selector(menu));
    r5 = DYMsg(r4, @selector(removeFromSuperview));
    r6 = DYMsg(self, @selector(setMenu:), 0);
    r7 = DYMsg(self, @selector(setPanel:), 0);
    r8 = DYMsg(self, @selector(setScroll:), 0);
    r9 = DYMsg(self, @selector(setTiles:), 0);
    r10 = DYMsg(self, @selector(button));
    r11 = DYMsg(r10, @selector(setAccessibilityValue:), @"已收起");
    return;
}

// [0x2cec54..0x2cf37c]
- (void)toggle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110;
    DYVal local_0x108, local_0x38, local_0x60, local_0xc0;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(menu));
    if (!r1) goto label_0x2ceca8;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2cf378;
    DYMsg(self, @selector(close));
    return;
    r2 = DYMsg(self, @selector(refresh));
    r3 = DYMsg(self, @selector(active));
    if (!r3) goto label_0x2cf364;
    r4 = DYMsg(self, @selector(visibleEntries));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x2cf364;
    r6 = DYMsg(self, @selector(root));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(r6, @selector(safeAreaInsets));
    r9 = DYCallSDK(CGRectInset, r8, v30);
    r10 = DYMsg(self, @selector(visibleEntries));
    r11 = DYMsg(r10, @selector(count));
    r12 = DYMsg(self, @selector(tileHeight));
    if (d8 > 160) goto label_0x2cf360;
    r13 = DYMsg(self, @selector(button));
    r14 = hook_or_fn_0x2d2e04(r13, 1);
    r15 = DYMsg(r6, @selector(bounds));
    r16 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(120, 52, d2, (d11 - (d0 + d2))));
    r17 = DYMsg(self, @selector(setMenu:), r16);
    r18 = DYMsg(r6, @selector(bounds));
    r19 = DYMsg(self, @selector(setMenuBounds:), r16);
    r20 = hook_or_fn_0x192208(r19, 1, r16);
    r21 = DYMsg(r16, @selector(setOverrideUserInterfaceStyle:), r20);
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r23 = DYMsg(r16, @selector(setTintColor:), r22);
    r24 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r25 = DYMsg(r16, @selector(bounds));
    r26 = DYMsg(r24, @selector(setFrame:), CGRectMake(120, 52, d2, (d11 - (d0 + d2))));
    r27 = DYMsg(r24, @selector(setAccessibilityLabel:), @"收起直播工具");
    r28 = DYMsg(r24, @selector(addTarget:action:forControlEvents:), self, @selector(close), 64);
    r29 = DYMsg(r16, @selector(addSubview:), r24);
    r30 = DYMsg(self, @selector(button));
    r31 = DYMsg(r30, @selector(frame));
    r32 = DYCallSDK(CGRectGetMidX, r31, 1, r24, @selector(close));
    r33 = DYCallSDK(CGRectGetMidX, r32, 1, r24, @selector(close));
    if (d14 <= 120) goto label_0x2cee64;
    r34 = DYCallSDK(CGRectGetMinX, r33, 1, r24, @selector(close));
    goto label_0x2cee6c;

label_0x2cee64: ;
    r35 = DYCallSDK(CGRectGetMaxX);
    r36 = DYMsg(self, @selector(button));
    r37 = DYMsg(r36, @selector(frame));
    r38 = DYCallSDK(CGRectGetMaxY, r37);
    r39 = DYCallSDK(CGRectGetMaxY, r36);
    if ((d9 + (d0 + 8)) <= d0) goto label_0x2ceee0;
    r40 = DYCallSDK(CGRectGetMinY, r39);
    r41 = DYMsg(self, @selector(button));
    r42 = DYMsg(r41, @selector(frame));
    r43 = DYCallSDK(CGRectGetMinY, r42);

label_0x2ceee0: ;
    r44 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r45 = DYMsg(self, @selector(setPanel:), r44);
    r46 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r47 = DYMsg(r44, @selector(setBackgroundColor:), r46);
    r48 = DYMsg(r44, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), 20);
    r50 = DYMsg(r44, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r52 = DYMsg(r44, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderWidth:), 0.5);
    r54 = DYMsg(r44, @selector(setClipsToBounds:), 1);
    r55 = DYMsg(r16, @selector(addSubview:), r44);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r57 = DYMsg(r44, @selector(traitCollection));
    r58 = DYMsg(r56, @selector(resolvedColorWithTraitCollection:), r57);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(r44, @selector(layer));
    r61 = DYMsg(r60, @selector(setBorderColor:), r59);
    r62 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 12, (d11 + -64), 24));
    r63 = DYMsg(r62, @selector(setText:), @"直播工具");
    r64 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"直播工具", v3);
    r65 = DYMsg(r62, @selector(setFont:), r64);
    r66 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r67 = DYMsg(r62, @selector(setTextColor:), r66);
    r68 = DYMsg(r44, @selector(addSubview:), r62);
    r69 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r70 = DYMsg(r69, @selector(setFrame:), CGRectMake((d11 + -46), 2, (d11 + -64), 24));
    r71 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"xmark");
    r72 = DYMsg(r69, @selector(setImage:forState:), r71, 0);
    r73 = DYMsg(r69, @selector(setAccessibilityLabel:), @"收起");
    r74 = DYMsg(r69, @selector(addTarget:action:forControlEvents:), self, @selector(close), 64);
    r75 = DYMsg(r44, @selector(addSubview:), r69);
    r76 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(8, 2, (d11 + -16), (d8 + -52)));
    r77 = DYMsg(self, @selector(setScroll:), r76);
    if (!r6) goto label_0x2cf1c4;

label_0x2cf110: ;
    r78 = DYMsg(r6, @selector(gestureRecognizers));
    r79 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x108, 16);
    if (!r79) goto label_0x2cf1a4;

label_0x2cf140: ;

label_0x2cf144: ;
    if ((*DYVal(v8)) == (*&local_0xc0)) goto label_0x2cf154;
    r80 = DYCallSDK(objc_enumerationMutation, r78);

label_0x2cf154: ;
    r81 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r82 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r81);
    if (!(r82 & 1)) goto label_0x2cf188;
    r83 = DYMsg(r76, @selector(panGestureRecognizer));
    r84 = DYMsg(v8[0], @selector(requireGestureRecognizerToFail:), r83);
    if ((0 + 1) < r79) goto label_0x2cf144;
    r85 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x108, 16);
    if (r85) goto label_0x2cf140;
    r86 = DYMsg(r6, @selector(superview));
    if (r86) goto label_0x2cf110;

label_0x2cf1c4: ;
    r87 = DYMsg(r44, @selector(addSubview:), r76);
    r88 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x2cf1ec: ;
    r89 = DYMsg(self, @selector(visibleEntries));
    r90 = DYMsg(r89, @selector(count));
    if (0 >= r90) goto label_0x2cf26c;
    r91 = DYMsg(DYMsg(objc_getClass("DY778LiveEntryTile"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r92 = DYMsg(self, @selector(visibleEntries));
    r93 = DYMsg(r92, @selector(objectAtIndexedSubscript:), 0);
    r94 = DYMsg(r91, @selector(setRecord:), r93);
    r95 = DYMsg(r91, @selector(refresh));
    r96 = DYMsg(r91, @selector(addTarget:action:forControlEvents:), self, @selector(selectEntry:), 64);
    r97 = DYMsg(r76, @selector(addSubview:), r91);
    r98 = DYMsg(r88, @selector(addObject:), r91);
    goto label_0x2cf1ec;
    r99 = DYMsg(self, @selector(setTiles:), r88);
    r100 = DYMsg(self, @selector(layoutTiles));
    r101 = DYMsg(r16, @selector(setAccessibilityViewIsModal:), 1);
    r102 = DYMsg(r6, @selector(addSubview:), r16);
    r103 = DYMsg(self, @selector(button));
    r104 = DYMsg(r103, @selector(setAccessibilityValue:), @"已展开");
    r105 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r103, @"已展开", @selector(selectEntry:));
    if ((r105 & 1)) goto label_0x2cf32c;
    r106 = DYMsg(r44, @selector(setAlpha:), 0.0);
    r107 = DYCallSDK(CGAffineTransformMakeScale, r106, @"已展开", @selector(selectEntry:));
    r108 = DYMsg(r44, @selector(setTransform:), &local_0x60);
    r109 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x38, @selector(selectEntry:));

label_0x2cf32c: ;
    r110 = DYCallSDK(UIAccessibilityPostNotification, DYVal(UIAccessibilityLayoutChangedNotification), r62);
    if (stack_chk_guard != UIAccessibilityLayoutChangedNotification) goto label_0x2cf378;
    return;

label_0x2cf378: ;

label_0x2ceca8: ;
label_0x2cee6c: ;
label_0x2cf188: ;
label_0x2cf1a4: ;
label_0x2cf26c: ;
label_0x2cf360: ;
label_0x2cf364: ;
    return;
}

// [0x2cf37c..0x2cf5d4]
- (void)selectEntry:(id)selectEntry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v30;
    r1 = DYMsg(selectEntry, @selector(record));
    r2 = DYMsg(r1, @selector(synthetic));
    if (!r2) goto label_0x2cf45c;
    r3 = DYMsg(r1, @selector(identifier));
    r4 = DYMsg(r3, @selector(isEqualToString:), @"liveInfo.duration");
    if (!r4) goto label_0x2cf45c;
    r5 = DYMsg(self, @selector(clockRecord));
    if (r1 != r5) goto label_0x2cf54c;
    r6 = hook_or_fn_0x2cf770(r5, v30, @"liveInfo.duration");
    if (!r6) goto label_0x2cf54c;
    r7 = DYMsg(self, @selector(active));
    if (!(r7 & 1)) goto label_0x2cf550;
    r8 = DYMsg(self, @selector(host));
    r9 = DYMsg(self, @selector(roomID));
    r10 = DYMsg(0, @selector(length));
    if (!r10) goto label_0x2cf5b0;
    r11 = DYMsg(@"开播时长 ", @selector(stringByAppendingString:), 0);
    goto label_0x2cf5b8;

label_0x2cf45c: ;
    r12 = DYMsg(r1, @selector(identifier));
    r13 = DYMsg(r12, @selector(isEqualToString:), @"liveTools.cardIdentity");
    if (!r13) goto label_0x2cf4f4;
    r14 = DYMsg(r1, @selector(synthetic));
    if (!r14) goto label_0x2cf4f8;
    r15 = DYMsg(r10, @selector(active));
    if (!(r15 & 1)) goto label_0x2cf550;
    r16 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", @"liveTools.cardIdentity");
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), @"liveTools.cardIdentity");
    r18 = hook_or_fn_0x191c70(@"liveTools.cardIdentity", r17, @"liveTools.cardIdentity");
    r19 = hook_or_fn_0x192488(((r16 != 0) ? DYVal(@"直播卡片身份入口已关闭" ) : DYVal(@"直播卡片身份入口已开启")), r17, @"liveTools.cardIdentity");
    r20 = DYMsg(r10, @selector(queueRefresh));
    goto label_0x2cf554;
    r21 = DYMsg(r10, @selector(active));
    if (!r21) goto label_0x2cf550;
    r22 = DYMsg(r1, @selector(requestedHidden));
    if ((r22 & 1)) goto label_0x2cf550;
    r23 = DYMsg(r1, @selector(control));
    r24 = DYMsg(r23, @selector(superview));
    r25 = DYMsg(r10, @selector(root));
    if (r24 == r25) goto label_0x2cf560;
    r26 = DYMsg(r10, @selector(close));

label_0x2cf554: ;
    return;

label_0x2cf560: ;
    r27 = DYMsg(r1, @selector(control));
    r28 = DYMsg(r27, @selector(isEnabled));
    if (!(r28 & 1)) goto label_0x2cf550;
    r29 = DYMsg(r10, @selector(close));
    r30 = DYMsg(r1, @selector(control));
    r31 = DYMsg(r30, @selector(sendActionsForControlEvents:), 64);
    goto label_0x2cf5cc;

label_0x2cf5b0: ;

label_0x2cf5b8: ;
    r32 = hook_or_fn_0x192488(@"暂未取得本场开播时间");
    if (!r30) goto label_0x2cf5c8;

label_0x2cf5c8: ;

label_0x2cf5cc: ;
    goto label_0x2cf554;

label_0x2cf4f4: ;
label_0x2cf4f8: ;
label_0x2cf54c: ;
label_0x2cf550: ;
    return;
}

// [0x2cf5d4..0x2cf5e8]
- (id)host {
    return self->_host;
}

// [0x2cf5e8..0x2cf5ec]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2cf5ec..0x2cf600]
- (id)root {
    return self->_root;
}

// [0x2cf600..0x2cf604]
- (void)setRoot:(id)root {
    self->_root = root;
    return;
}

// [0x2cf604..0x2cf608]
- (id)roomID {
    return self->_roomID;
}

// [0x2cf608..0x2cf60c]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2cf60c..0x2cf610]
- (id)button {
    return self->_button;
}

// [0x2cf610..0x2cf62c]
- (void)setButton:(id)button {
    self->_button = button;
    return;
}

// [0x2cf62c..0x2cf630]
- (id)menu {
    return self->_menu;
}

// [0x2cf630..0x2cf64c]
- (void)setMenu:(id)menu {
    self->_menu = menu;
    return;
}

// [0x2cf64c..0x2cf650]
- (id)panel {
    return self->_panel;
}

// [0x2cf650..0x2cf66c]
- (void)setPanel:(id)panel {
    self->_panel = panel;
    return;
}

// [0x2cf66c..0x2cf670]
- (id)scroll {
    return self->_scroll;
}

// [0x2cf670..0x2cf68c]
- (void)setScroll:(id)scroll {
    self->_scroll = scroll;
    return;
}

// [0x2cf68c..0x2cf690]
- (id)tiles {
    return self->_tiles;
}

// [0x2cf690..0x2cf6ac]
- (void)setTiles:(id)tiles {
    self->_tiles = tiles;
    return;
}

// [0x2cf6ac..0x2cf6b0]
- (id)visibleEntries {
    return self->_visibleEntries;
}

// [0x2cf6b0..0x2cf6cc]
- (void)setVisibleEntries:(id)visibleEntries {
    self->_visibleEntries = visibleEntries;
    return;
}

// [0x2cf6cc..0x2cf6d0]
- (id)cardIdentityRecord {
    return self->_cardIdentityRecord;
}

// [0x2cf6d0..0x2cf6ec]
- (void)setCardIdentityRecord:(id)cardIdentityRecord {
    self->_cardIdentityRecord = cardIdentityRecord;
    return;
}

// [0x2cf6ec..0x2cf6f0]
- (id)clockRecord {
    return self->_clockRecord;
}

// [0x2cf6f0..0x2cf70c]
- (void)setClockRecord:(id)clockRecord {
    self->_clockRecord = clockRecord;
    return;
}

// [0x2cf70c..0x2cf710]
- (BOOL)queued {
    return self->_queued;
}

// [0x2cf710..0x2cf714]
- (void)setQueued:(BOOL)queued {
    self->_queued = queued;
    return;
}

// [0x2cf714..0x2cf720]
- (CGRect)menuBounds {
    return self->_menuBounds;
}

// [0x2cf720..0x2cf72c]
- (void)setMenuBounds:(CGRect)menuBounds {
    self->_menuBounds = menuBounds;
    return;
}


@end
