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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2cd820;
    r2 = [@"liveEntries.icon." stringByAppendingString:arg0];
    r3 = hook_or_fn_0x191bfc(r2, arg1, arg0, arg3);
    r4 = [(id)r3 hasPrefix:@"asset:"];
    if (!r4) goto label_0x2cd828;
    r5 = hook_or_fn_0x2cd4ac(arg0, arg1, @"asset:", arg3);
    if (r5) goto label_0x2cd830;

label_0x2cd820: ;
    goto label_0x2cd8b8;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [@"liveEntries.hideText." stringByAppendingString:arg0];
    r8 = [(id)r6 objectForKey:r7];
    r9 = [NSNumber class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, r7);
    if (!(r10 & 1)) goto label_0x2cd88c;
    r11 = [(id)r8 boolValue];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2cd964;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [@"liveEntries.iconScale." stringByAppendingString:arg0];
    r4 = [(id)r2 objectForKey:r3];
    r5 = [NSNumber class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r3, arg3);
    if (!(r6 & 1)) goto label_0x2cd95c;
    r7 = [(id)r4 doubleValue];
    if (@selector(iconOnlyMode) > 9218868437227405311) goto label_0x2cd95c;
    r8 = [(id)r4 doubleValue];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6e, arg2, v30);
    r2 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [(id)arg0 setHidden:((arg1 == 0) ? arg2 : (0 + 1))];
    if (!arg1) goto label_0x2cda44;
    if (r1) goto label_0x2cda0c;
    r4 = [[DY778LiveEntryImageView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [(id)r4 setUserInteractionEnabled:0];
    r6 = [(id)r4 setIsAccessibilityElement:0];
    r7 = [(id)arg0 superview];
    r8 = [(id)r7 insertSubview:r4 aboveSubview:arg0];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6e, r4, 1);

label_0x2cda0c: ;
    r10 = [(id)r4 image];
    if (r10 == arg1) goto label_0x2cda30;
    r11 = [(id)r4 setImage:arg1];

label_0x2cda30: ;
    r12 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];
    r13 = [(id)r4 setHidden:arg2];
    goto label_0x2cda54;

label_0x2cda44: ;
    if (!r4) goto label_0x2cda58;
    r14 = [(id)r4 removeFromSuperview];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6e, 0, 1);
    return arg0;

label_0x2cda54: ;
label_0x2cda58: ;
    return (DYVal)DYVal();
}

// [0x2cda68..0x2cdac0]
DYVal hook_or_fn_0x2cda68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2cdaac;
    r2 = [@"liveEntries.transparent." stringByAppendingString:arg0];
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
    r1 = [@"liveEntries.icon." stringByAppendingString:arg0[0x20]];
    r2 = hook_or_fn_0x191bfc(r1, arg1, arg0[0x20], arg3);
    r3 = [(id)r2 isEqual:arg0[0x28]];
    if (!r3) goto label_0x2cdc20;
    r4 = [(id)g_data_0x88e6c0 objectForKeyedSubscript:arg0[0x20]];
    r5 = [(id)r4 isEqual:arg0[0x28]];
    if (!r5) goto label_0x2cdc2c;
    if (!arg1) goto label_0x2cdb54;
    r6 = [(id)g_data_0x88e6b8 setObject:arg1 forKeyedSubscript:arg0[0x20]];
    r7 = [(id)g_data_0x88e6c8 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r8) goto label_0x2cdba8;

label_0x2cdb7c: ;
    if ((*v8) == g_data_0x88e000) goto label_0x2cdb8c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] setNeedsLayout];
    if ((0 + 1) < r8) goto label_0x2cdb80;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r11) goto label_0x2cdb7c;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [@"liveEntries.icon." stringByAppendingString:arg0[0x20]];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x48 count:1];
    r15 = [(id)r12 postNotificationName:@"DYInsSparkPreferencesChangedNotification" object:0 userInfo:r14];
    goto label_0x2cdc24;

label_0x2cdc20: ;

label_0x2cdc24: ;
    if ((*stack_chk_guard) != v8) goto label_0x2cdc40;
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
    r1 = [NSMutableDictionary new];
    g_data_0x88e6b8 = r1;
    r2 = [NSMutableDictionary new];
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
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x2cf7d0..0x2cf820]
DYVal hook_or_fn_0x2cf7d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6f, arg2, arg3);
    if (!r1) goto label_0x2cf80c;
    r2 = [(id)r1 requestedHidden];
    r3 = [(id)arg0 setHidden:r2];
    r4 = hook_or_fn_0x2d2b90(arg0, 0x88be6f, r2, arg3);
    return arg0;

label_0x2cf80c: ;
    return (DYVal)DYVal();
}

// [0x2cf820..0x2cf88c]
DYVal hook_or_fn_0x2cf820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 identifier];
    r2 = [arg0[0x20] indexOfObject:r1];
    r3 = [(id)arg2 identifier];
    r4 = [arg0[0x20] indexOfObject:r3];
    return ((r2 >= r4) ? (r2 hi r4) : 0);
}

// [0x2cf88c..0x2cf8f0]
DYVal hook_or_fn_0x2cf88c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)*(arg0 + 0x20) refresh];
    r2 = [(id)*(arg0 + 0x20) setQueued:0];
    if (0) goto label_0x2cf8c0;
    return *(arg0 + 0x20);

label_0x2cf8c0: ;
    r3 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2cf8d8;
    if (!0) goto label_0x2cf8dc;

label_0x2cf8d8: ;
    r4 = DY_SDK_CALL(objc_end_catch);
    r5 = __Unwind_Resume(r3);
    r6 = DY_SDK_CALL(objc_terminate, r5);
    r7 = DY_SDK_CALL(objc_begin_catch, r6);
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
    r2 = DY_SDK_CALL(CGRectGetMidX, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGRectGetMidX, r2, arg1, arg2, arg3);
    if (d15 <= d0) goto label_0x2cf960;
    r4 = DY_SDK_CALL(CGRectGetMinX, r3, arg1, arg2, arg3);
    goto label_0x2cf96c;
    r5 = DY_SDK_CALL(CGRectGetMaxX, r4, arg1, arg2, arg3);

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
    r1 = [self button];
    r2 = [(id)r1 removeFromSuperview];
    r3 = [self menu];
    r4 = [(id)r3 removeFromSuperview];
    r5 = [super dealloc];
    return;
}

// [0x2cdce4..0x2cdd38]
- (void)queueRefresh {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self queued];
    if ((r1 & 1)) goto label_0x2cdd30;
    r2 = [self setQueued:1];
    *(v29 - 0x18) = /* weak */ self;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);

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
    r1 = [NSMutableArray new];
    r2 = [self root];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r4) goto label_0x2cde34;

label_0x2cdd9c: ;

label_0x2cdda0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2cddb0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x2cddb0: ;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be6f);
    if (!r6) goto label_0x2cde18;
    r7 = [(id)r6 requestedHidden];
    if ((r7 & 1)) goto label_0x2cde18;
    r8 = [(id)r6 synthetic];
    if ((r8 & 1)) goto label_0x2cde14;
    r9 = [(id)r6 control];
    r10 = [(id)r9 window];
    if (!r10) goto label_0x2cde18;
    r11 = [(id)r1 addObject:r6];
    if ((0 + 1) < r4) goto label_0x2cdda0;
    r12 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r12) goto label_0x2cdd9c;
    r13 = hook_or_fn_0x190cc4(@"liveEntries.collect", 0x88be6f, &local_0x30, &local_0x70);
    if (!r13) goto label_0x2cdf70;
    r14 = [self cardIdentityRecord];
    if (r14) goto label_0x2cdf28;
    r15 = [DY778LiveEntryRecord new];
    r16 = [self setCardIdentityRecord:r15];
    r17 = [self cardIdentityRecord];
    r18 = [(id)r17 setIdentifier:@"liveTools.cardIdentity"];
    r19 = [@{@"liveAnalysis.entryPosition": @"直播数据", @"liveInfo.duration": @"开播时长", @"liveTools.cardIdentity": @"卡片身份", @"liveTools.identityPosition": @"直播身份", @"liveTools.schedulerPosition": @"定时弹幕", @"lucky.entry": @"福袋助手", @"redEnvelope.entryPosition": @"红包助手", @"superLucky.entryPosition": @"超级福袋"} objectForKeyedSubscript:@"liveTools.cardIdentity"];
    r20 = [self cardIdentityRecord];
    r21 = [(id)r20 setTitle:r19];
    r22 = [UIImage systemImageNamed:@"person.crop.circle.badge.checkmark"];
    r23 = [self cardIdentityRecord];
    r24 = [(id)r23 setIcon:r22];
    r25 = [self cardIdentityRecord];
    r26 = [(id)r25 setSynthetic:1];
    r27 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", 0x88be6f, 1, &local_0x70);
    r28 = [self cardIdentityRecord];
    r29 = [(id)r28 setDetail:((r27 != 0) ? @"已开启 · 点卡片选身份" : @"已关闭 · 点此开启")];
    r30 = [self cardIdentityRecord];
    r31 = [(id)r1 addObject:r30];

label_0x2cdf70: ;
    r32 = [self roomID];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x2ce0ec;
    r34 = hook_or_fn_0x2cf770(r33);
    if (!r34) goto label_0x2ce0f0;
    r35 = [self clockRecord];
    if (r35) goto label_0x2ce074;
    r36 = [DY778LiveEntryRecord new];
    r37 = [self setClockRecord:r36];
    r38 = [self clockRecord];
    r39 = [(id)r38 setIdentifier:@"liveInfo.duration"];
    r40 = [@{@"liveAnalysis.entryPosition": @"直播数据", @"liveInfo.duration": @"开播时长", @"liveTools.cardIdentity": @"卡片身份", @"liveTools.identityPosition": @"直播身份", @"liveTools.schedulerPosition": @"定时弹幕", @"lucky.entry": @"福袋助手", @"redEnvelope.entryPosition": @"红包助手", @"superLucky.entryPosition": @"超级福袋"} objectForKeyedSubscript:@"liveInfo.duration"];
    r41 = [self clockRecord];
    r42 = [(id)r41 setTitle:r40];
    r43 = [UIImage systemImageNamed:@"clock.fill"];
    r44 = [self clockRecord];
    r45 = [(id)r44 setIcon:r43];
    r46 = [self clockRecord];
    r47 = [(id)r46 setSynthetic:1];

label_0x2ce074: ;
    r48 = [self host];
    r49 = [self roomID];
    r50 = [self clockRecord];
    r51 = [(id)r50 setDetail:@"暂无开播时间"];
    r52 = [self clockRecord];
    r53 = [(id)r1 addObject:r52];
    goto label_0x2ce0f8;
    r54 = [(id)r52 setClockRecord:0];
    r55 = [(id)r1 sortUsingComparator:&local_0x8];
    if ((*stack_chk_guard) != @[@"liveTools.identityPosition", @"liveTools.cardIdentity", @"liveInfo.duration", @"liveAnalysis.entryPosition", @"redEnvelope.entryPosition", @"lucky.entry", @"superLucky.entryPosition", @"liveTools.schedulerPosition"]) goto label_0x2ce144;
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
    r2 = [self root];
    r3 = [self host];
    r4 = [(id)r3 viewIfLoaded];
    if (r2 == r4) goto label_0x2ce1b0;
    goto label_0x2ce230;

label_0x2ce1a8: ;
    goto label_0x2ce23c;

label_0x2ce1b0: ;
    r5 = [0 root];
    r6 = hook_or_fn_0x2e3630(r5);
    if (!(r6 & 1)) goto label_0x2ce1d4;
    goto label_0x2ce22c;

label_0x2ce1d4: ;
    r7 = [0 host];
    r8 = [0 roomID];
    r9 = hook_or_fn_0x302d00(r7, r8);
    if (!r9) goto label_0x2ce220;
    r10 = [0 host];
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
    r1 = [self root];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r3) goto label_0x2ce32c;

label_0x2ce2b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2ce2c0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2ce2c0: ;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be6f);
    if (!r5) goto label_0x2ce314;
    r6 = hook_or_fn_0x2cf7d0(v8[0], 0x88be6f);
    r7 = [v8[0] setNeedsLayout];
    r8 = hook_or_fn_0x190cc4(@"liveEntries.collect", 0x88be6f);
    if ((r8 & 1)) goto label_0x2ce314;
    r9 = [DY778LiveFloatingButton class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x2ce314;
    r11 = [v8[0] fitInParent];
    if ((0 + 1) < r3) goto label_0x2ce2b4;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r12) goto label_0x2ce2b0;
    r13 = [self roomID];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x2ce380;
    r15 = hook_or_fn_0x190cc4(@"liveInfo.duration", r9, &local_0x50, (v29 - 0x100));
    if (!r15) goto label_0x2ce384;
    r16 = [self host];
    r17 = [self roomID];

label_0x2ce384: ;
    r18 = [self availableEntries];
    r19 = [self visibleEntries];
    r20 = [(id)r18 isEqualToArray:r19];
    r21 = [self setVisibleEntries:r18];
    r22 = [self active];
    if (!r22) goto label_0x2ce89c;
    r23 = [(id)r18 count];
    if (!r23) goto label_0x2ce89c;
    r24 = [self button];
    if (r24) goto label_0x2ce53c;
    r25 = [[DY778LiveFloatingButton alloc] initWithFrame:CGRectMake(0.0, 0.0, 44, d3)];
    r26 = [self setButton:r25];
    r27 = [self button];
    r28 = [(id)r27 setPositionKey:@"liveEntries.collectionPosition"];
    r29 = [self button];
    r30 = [(id)r29 setDefaultPosition:@"liveEntries.collectionPosition"];
    r31 = [UIImage systemImageNamed:@"square.grid.2x2.fill"];
    r32 = [self button];
    r33 = [(id)r32 symbol];
    r34 = [(id)r33 setImage:r31];
    r35 = [self button];
    r36 = [(id)r35 detail];
    r37 = [(id)r36 setText:@"工具"];
    r38 = [self button];
    r39 = [(id)r38 setAccessibilityLabel:@"直播悬浮入口"];
    r40 = [self button];
    r41 = [(id)r40 setAccessibilityHint:@"点按展开，拖动调整位置"];
    r42 = [self button];
    r43 = [(id)r42 addTarget:self action:@selector(toggle) forControlEvents:64];

label_0x2ce53c: ;
    r44 = [self button];
    r45 = [(id)r44 superview];
    r46 = [self root];
    if (r45 == r46) goto label_0x2ce5b4;
    r47 = [self root];
    r48 = [self button];
    r49 = [(id)r47 addSubview:r48];

label_0x2ce5b4: ;
    r50 = hook_or_fn_0x192208();
    r51 = [self button];
    r52 = [(id)r51 setOverrideUserInterfaceStyle:r50];
    r53 = [DAITheme cardBg];
    r54 = [self button];
    r55 = [(id)r54 setBackgroundColor:r53];
    r56 = [DAITheme monoAccentBg];
    r57 = [self button];
    r58 = [(id)r57 symbol];
    r59 = [(id)r58 setTintColor:r56];
    r60 = [UIColor labelColor];
    r61 = [self button];
    r62 = [(id)r61 detail];
    r63 = [(id)r62 setTextColor:r60];
    r64 = [DAITheme monoAccentBg];
    r65 = [(id)r64 colorWithAlphaComponent:r60];
    r66 = [self button];
    r67 = [(id)r66 traitCollection];
    r68 = [(id)r65 resolvedColorWithTraitCollection:r67];
    r69 = [(id)r68 CGColor];
    r70 = [self button];
    r71 = [(id)r70 layer];
    r72 = [(id)r71 setBorderColor:r69];
    r73 = [self button];
    r74 = [(id)r73 setHidden:0];
    r75 = [self button];
    r76 = [(id)r75 fitInParent];
    r77 = [self menu];
    if (!r77) goto label_0x2ce848;
    r78 = hook_or_fn_0x192208(r77, 0);
    r79 = [self menu];
    r80 = [(id)r79 setOverrideUserInterfaceStyle:r78];
    r81 = [UIColor separatorColor];
    r82 = [self menu];
    r83 = [(id)r82 traitCollection];
    r84 = [(id)r81 resolvedColorWithTraitCollection:r83];
    r85 = [(id)r84 CGColor];
    r86 = [self panel];
    r87 = [(id)r86 layer];
    r88 = [(id)r87 setBorderColor:r85];
    r89 = [DAITheme monoAccentBg];
    r90 = [self menu];
    r91 = [(id)r90 setTintColor:r89];

label_0x2ce848: ;
    r92 = [self menu];
    if ((r92 != 0) != 1) goto label_0x2ce8b8;
    r93 = [self menuBounds];
    r94 = [self root];
    r95 = [(id)r94 bounds];
    r96 = DY_SDK_CALL(CGRectEqualToRect, r95);
    if (!(r96 & 1)) goto label_0x2ce8c0;
    goto label_0x2ce8c4;
    r97 = [self close];
    r98 = [self button];
    r99 = [(id)r98 removeFromSuperview];
    goto label_0x2ce9ac;
    if (!r92) goto label_0x2ce8c4;
    r100 = [self close];

label_0x2ce8c4: ;
    r101 = [self menu];
    if (!r101) goto label_0x2ce8e4;
    r102 = [self layoutTiles];
    r103 = [self tiles];
    r104 = [(id)r103 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r104) goto label_0x2ce934;

label_0x2ce904: ;
    if ((*v8) == (*v8)) goto label_0x2ce914;
    r105 = DY_SDK_CALL(objc_enumerationMutation, r103);
    r106 = [(*v8)[0] refresh];
    if ((0 + 1) < r104) goto label_0x2ce908;
    r107 = [(id)r103 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r107) goto label_0x2ce904;
    r108 = [self root];
    r109 = [self button];
    r110 = [(id)r108 bringSubviewToFront:r109];
    r111 = [self menu];
    if (!r111) goto label_0x2ce9b0;
    r112 = [self root];
    r113 = [self menu];
    r114 = [(id)r112 bringSubviewToFront:r113];
    if ((*stack_chk_guard) != (*v8)) goto label_0x2ce9c8;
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
    r1 = [self visibleEntries];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x2cea54;

label_0x2cea00: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2cea10;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] identifier];
    r5 = hook_or_fn_0x2cd8c8(r4);
    if ((0 + 1) < r2) goto label_0x2cea04;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2cea00;
    goto label_0x2cea58;

label_0x2cea54: ;
    if ((*stack_chk_guard) != v8) goto label_0x2cea88;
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
    r1 = [self scroll];
    r2 = [(id)r1 bounds];
    r3 = [self tileHeight];

label_0x2ceae0: ;
    r4 = [self tiles];
    r5 = [(id)r4 count];
    if (0 >= r5) goto label_0x2ceb50;
    r6 = [self tiles];
    r7 = [(id)r6 objectAtIndexedSubscript:0];
    r8 = [(id)r7 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x2ceae0;

label_0x2ceb50: ;
    r9 = [self scroll];
    r10 = [(id)r9 bounds];
    r11 = [self tiles];
    r12 = [(id)r11 count];
    r13 = [self scroll];
    r14 = [(id)r13 setContentSize:v2];
    return;
}

// [0x2cebb0..0x2cec54]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self menu];
    if (!r1) goto label_0x2cebf0;
    r2 = [self button];
    r3 = hook_or_fn_0x2d2e04(r2, 0);

label_0x2cebf0: ;
    r4 = [self menu];
    r5 = [(id)r4 removeFromSuperview];
    r6 = [self setMenu:0];
    r7 = [self setPanel:0];
    r8 = [self setScroll:0];
    r9 = [self setTiles:0];
    r10 = [self button];
    r11 = [(id)r10 setAccessibilityValue:@"已收起"];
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
    r1 = [self menu];
    if (!r1) goto label_0x2ceca8;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2cf378;
    [self close];
    return;
    r2 = [self refresh];
    r3 = [self active];
    if (!r3) goto label_0x2cf364;
    r4 = [self visibleEntries];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x2cf364;
    r6 = [self root];
    r7 = [(id)r6 bounds];
    r8 = [(id)r6 safeAreaInsets];
    r9 = DY_SDK_CALL(CGRectInset, r8, v30);
    r10 = [self visibleEntries];
    r11 = [(id)r10 count];
    r12 = [self tileHeight];
    if (d8 > 160) goto label_0x2cf360;
    r13 = [self button];
    r14 = hook_or_fn_0x2d2e04(r13, 1);
    r15 = [(id)r6 bounds];
    r16 = [[UIView alloc] initWithFrame:CGRectMake(120, 52, d2, (d11 - (d0 + d2)))];
    r17 = [self setMenu:r16];
    r18 = [(id)r6 bounds];
    r19 = [self setMenuBounds:r16];
    r20 = hook_or_fn_0x192208(r19, 1, r16);
    r21 = [(id)r16 setOverrideUserInterfaceStyle:r20];
    r22 = [DAITheme monoAccentBg];
    r23 = [(id)r16 setTintColor:r22];
    r24 = [UIButton buttonWithType:0];
    r25 = [(id)r16 bounds];
    r26 = [(id)r24 setFrame:CGRectMake(120, 52, d2, (d11 - (d0 + d2)))];
    r27 = [(id)r24 setAccessibilityLabel:@"收起直播工具"];
    r28 = [(id)r24 addTarget:self action:@selector(close) forControlEvents:64];
    r29 = [(id)r16 addSubview:r24];
    r30 = [self button];
    r31 = [(id)r30 frame];
    r32 = DY_SDK_CALL(CGRectGetMidX, r31, 1, r24, @selector(close));
    r33 = DY_SDK_CALL(CGRectGetMidX, r32, 1, r24, @selector(close));
    if (d14 <= 120) goto label_0x2cee64;
    r34 = DY_SDK_CALL(CGRectGetMinX, r33, 1, r24, @selector(close));
    goto label_0x2cee6c;

label_0x2cee64: ;
    r35 = DY_SDK_CALL(CGRectGetMaxX);
    r36 = [self button];
    r37 = [(id)r36 frame];
    r38 = DY_SDK_CALL(CGRectGetMaxY, r37);
    r39 = DY_SDK_CALL(CGRectGetMaxY, r36);
    if ((d9 + (d0 + 8)) <= d0) goto label_0x2ceee0;
    r40 = DY_SDK_CALL(CGRectGetMinY, r39);
    r41 = [self button];
    r42 = [(id)r41 frame];
    r43 = DY_SDK_CALL(CGRectGetMinY, r42);

label_0x2ceee0: ;
    r44 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r45 = [self setPanel:r44];
    r46 = [DAITheme canvasBg];
    r47 = [(id)r44 setBackgroundColor:r46];
    r48 = [(id)r44 layer];
    r49 = [(id)r48 setCornerRadius:20];
    r50 = [(id)r44 layer];
    r51 = [(id)r50 setCornerCurve:(*kCACornerCurveContinuous)];
    r52 = [(id)r44 layer];
    r53 = [(id)r52 setBorderWidth:0.5];
    r54 = [(id)r44 setClipsToBounds:1];
    r55 = [(id)r16 addSubview:r44];
    r56 = [UIColor separatorColor];
    r57 = [(id)r44 traitCollection];
    r58 = [(id)r56 resolvedColorWithTraitCollection:r57];
    r59 = [(id)r58 CGColor];
    r60 = [(id)r44 layer];
    r61 = [(id)r60 setBorderColor:r59];
    r62 = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, (d11 + -64), 24)];
    r63 = [(id)r62 setText:@"直播工具"];
    r64 = [UIFont systemFontOfSize:@"直播工具" weight:v3];
    r65 = [(id)r62 setFont:r64];
    r66 = [UIColor labelColor];
    r67 = [(id)r62 setTextColor:r66];
    r68 = [(id)r44 addSubview:r62];
    r69 = [UIButton buttonWithType:1];
    r70 = [(id)r69 setFrame:CGRectMake((d11 + -46), 2, (d11 + -64), 24)];
    r71 = [UIImage systemImageNamed:@"xmark"];
    r72 = [(id)r69 setImage:r71 forState:0];
    r73 = [(id)r69 setAccessibilityLabel:@"收起"];
    r74 = [(id)r69 addTarget:self action:@selector(close) forControlEvents:64];
    r75 = [(id)r44 addSubview:r69];
    r76 = [[UIScrollView alloc] initWithFrame:CGRectMake(8, 2, (d11 + -16), (d8 + -52))];
    r77 = [self setScroll:r76];
    if (!r6) goto label_0x2cf1c4;

label_0x2cf110: ;
    r78 = [(id)r6 gestureRecognizers];
    r79 = [(id)r78 countByEnumeratingWithState:&local_0xc0 objects:&local_0x108 count:16];
    if (!r79) goto label_0x2cf1a4;

label_0x2cf140: ;

label_0x2cf144: ;
    if ((*v8) == (*&local_0xc0)) goto label_0x2cf154;
    r80 = DY_SDK_CALL(objc_enumerationMutation, r78);

label_0x2cf154: ;
    r81 = [UIPanGestureRecognizer class];
    r82 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r81);
    if (!(r82 & 1)) goto label_0x2cf188;
    r83 = [(id)r76 panGestureRecognizer];
    r84 = [v8[0] requireGestureRecognizerToFail:r83];
    if ((0 + 1) < r79) goto label_0x2cf144;
    r85 = [(id)r78 countByEnumeratingWithState:&local_0xc0 objects:&local_0x108 count:16];
    if (r85) goto label_0x2cf140;
    r86 = [(id)r6 superview];
    if (r86) goto label_0x2cf110;

label_0x2cf1c4: ;
    r87 = [(id)r44 addSubview:r76];
    r88 = [NSMutableArray new];

label_0x2cf1ec: ;
    r89 = [self visibleEntries];
    r90 = [(id)r89 count];
    if (0 >= r90) goto label_0x2cf26c;
    r91 = [[DY778LiveEntryTile alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r92 = [self visibleEntries];
    r93 = [(id)r92 objectAtIndexedSubscript:0];
    r94 = [(id)r91 setRecord:r93];
    r95 = [(id)r91 refresh];
    r96 = [(id)r91 addTarget:self action:@selector(selectEntry:) forControlEvents:64];
    r97 = [(id)r76 addSubview:r91];
    r98 = [(id)r88 addObject:r91];
    goto label_0x2cf1ec;
    r99 = [self setTiles:r88];
    r100 = [self layoutTiles];
    r101 = [(id)r16 setAccessibilityViewIsModal:1];
    r102 = [(id)r6 addSubview:r16];
    r103 = [self button];
    r104 = [(id)r103 setAccessibilityValue:@"已展开"];
    r105 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r103, @"已展开", @selector(selectEntry:));
    if ((r105 & 1)) goto label_0x2cf32c;
    r106 = [(id)r44 setAlpha:0.0];
    r107 = DY_SDK_CALL(CGAffineTransformMakeScale, r106, @"已展开", @selector(selectEntry:));
    r108 = [(id)r44 setTransform:&local_0x60];
    r109 = [UIView animateWithDuration:&local_0x38 animations:@selector(selectEntry:)];

label_0x2cf32c: ;
    r110 = DY_SDK_CALL(UIAccessibilityPostNotification, (*UIAccessibilityLayoutChangedNotification), r62);
    if ((*stack_chk_guard) != UIAccessibilityLayoutChangedNotification) goto label_0x2cf378;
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
    r1 = [selectEntry record];
    r2 = [(id)r1 synthetic];
    if (!r2) goto label_0x2cf45c;
    r3 = [(id)r1 identifier];
    r4 = [(id)r3 isEqualToString:@"liveInfo.duration"];
    if (!r4) goto label_0x2cf45c;
    r5 = [self clockRecord];
    if (r1 != r5) goto label_0x2cf54c;
    r6 = hook_or_fn_0x2cf770(r5, v30, @"liveInfo.duration");
    if (!r6) goto label_0x2cf54c;
    r7 = [self active];
    if (!(r7 & 1)) goto label_0x2cf550;
    r8 = [self host];
    r9 = [self roomID];
    r10 = [0 length];
    if (!r10) goto label_0x2cf5b0;
    r11 = [@"开播时长 " stringByAppendingString:0];
    goto label_0x2cf5b8;

label_0x2cf45c: ;
    r12 = [(id)r1 identifier];
    r13 = [(id)r12 isEqualToString:@"liveTools.cardIdentity"];
    if (!r13) goto label_0x2cf4f4;
    r14 = [(id)r1 synthetic];
    if (!r14) goto label_0x2cf4f8;
    r15 = [(id)r10 active];
    if (!(r15 & 1)) goto label_0x2cf550;
    r16 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", @"liveTools.cardIdentity");
    r17 = [NSNumber numberWithBool:@"liveTools.cardIdentity"];
    r18 = hook_or_fn_0x191c70(@"liveTools.cardIdentity", r17, @"liveTools.cardIdentity");
    r19 = hook_or_fn_0x192488(((r16 != 0) ? @"直播卡片身份入口已关闭" : @"直播卡片身份入口已开启"), r17, @"liveTools.cardIdentity");
    r20 = [(id)r10 queueRefresh];
    goto label_0x2cf554;
    r21 = [(id)r10 active];
    if (!r21) goto label_0x2cf550;
    r22 = [(id)r1 requestedHidden];
    if ((r22 & 1)) goto label_0x2cf550;
    r23 = [(id)r1 control];
    r24 = [(id)r23 superview];
    r25 = [(id)r10 root];
    if (r24 == r25) goto label_0x2cf560;
    r26 = [(id)r10 close];

label_0x2cf554: ;
    return;

label_0x2cf560: ;
    r27 = [(id)r1 control];
    r28 = [(id)r27 isEnabled];
    if (!(r28 & 1)) goto label_0x2cf550;
    r29 = [(id)r10 close];
    r30 = [(id)r1 control];
    r31 = [(id)r30 sendActionsForControlEvents:64];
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

// [0x2cf72c..0x2cf770]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
