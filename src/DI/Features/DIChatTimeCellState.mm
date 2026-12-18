// ============================================================================
//  DIChatTimeCellState.mm
//  Subsystem : DI / Features
//  Hierarchy : DIChatTimeCellState : NSObject
//  Layout    : Binary Class @ 0x8839c8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 7 methods, 25 helper/hook funcs
//  Pref Keys : DYInsToastCenterDidChangeNotification, DYInsToastCenterEnabled, DYInsToastCenterManage
//  Class Refs: DIToastCenterVC, NSCalendar, NSCharacterSet, NSDate, NSDateFormatter, NSDictionary, NSLocale, NSMutableArray (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1f94ac..0x1f94e0] // GlobalBlock struct @ 0x7428e0 | Refs: NSMutableArray
DYVal __global_block_invoke_0x1f94ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88dfa0 = r1;
    return g_data_0x88dfa0;
}

// [0x1f9598..0x1f96b0] // GlobalBlock struct @ 0x742880 | Keys: DYInsToastCenterManage | Refs: NSString
DYVal __global_block_invoke_0x1f9598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x1f9238(v30, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r2) goto label_0x1f9660;

label_0x1f95e0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1f95f0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r5 = hook_or_fn_0x1f9284(r4, @"id");
    if ((0 + 1) < r2) goto label_0x1f95e4;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r6) goto label_0x1f95e0;
    if ((0 + (*DYVal(v8))) < 1) goto label_0x1f9664;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已静音 %ld 项");
    goto label_0x1f966c;

label_0x1f9664: ;

label_0x1f966c: ;
    r8 = hook_or_fn_0x4c2740(@"DYInsToastCenterManage", @"Toast 提示中心", @"按模块管理", __global_block_0x1f96b0);
    if (stack_chk_guard != v8) goto label_0x1f96ac;
    return r8;

label_0x1f96ac: ;

label_0x1f95e4: ;
label_0x1f95f0: ;
label_0x1f9660: ;
    return (DYVal)DYVal();
}

// [0x1f96b0..0x1f9730] // GlobalBlock struct @ 0x7428a0 | Refs: UINavigationController
DYVal __global_block_invoke_0x1f96b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1f9730(arg2, arg1, arg2, arg3);
    r2 = DYMsg(arg2, @selector(navigationController));
    if (!r2) goto label_0x1f9700;
    r3 = DYMsg(arg2, @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x1f971c;

label_0x1f9700: ;
    if (!arg2) goto label_0x1f9720;
    r5 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r6 = DYMsg(r5, @selector(setModalPresentationStyle:), 1);
    r7 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r5, 1, 0);
    return arg2;

label_0x1f971c: ;
label_0x1f9720: ;
    return (DYVal)DYVal();
}

// [0x1f9730..0x1f974c] // Refs: DIToastCenterVC
DYVal hook_or_fn_0x1f9730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DIToastCenterVC"), @selector(new));
    return r1;
}

// [0x1f974c..0x1f97dc] // GlobalBlock struct @ 0x742840 | Keys: DYInsToastCenterEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x1f974c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsToastCenterEnabled");
    if (r2) goto label_0x1f978c;
    r3 = DYMsg(r1, @selector(setBool:forKey:), 1, @"DYInsToastCenterEnabled");

label_0x1f978c: ;
    r4 = DKMakeSwitchSettingItem(@"DYInsToastCenterEnabled", @"启用 Toast 提示显示", @"关闭后统一静音插件全部悬浮提示，不影响功能本身运行。");
    r5 = DKSettingsAttachOnChangeBlock(r4, __global_block_0x1f97dc, @"关闭后统一静音插件全部悬浮提示，不影响功能本身运行。");
    return r4;
}

// [0x1f97dc..0x1f980c] // GlobalBlock struct @ 0x742860 | Keys: DYInsToastCenterDidChangeNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x1f97dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DYInsToastCenterDidChangeNotification", 0);
    return hook_or_fn_0x4b5278(r1, arg1, @"DYInsToastCenterDidChangeNotification", 0);
}

// [0x1f980c..0x1f9848] // GlobalBlock struct @ 0x7428c0 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x1f980c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    g_data_0x88df90 = r1;
    return DYMsg(g_data_0x88df90, @selector(setDateFormat:), @"HH:mm:ss");
}

// [0x1f9880..0x1f988c]
DYVal hook_or_fn_0x1f9880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x190cc4(@"time.enabled", arg1, arg2, arg3);
}

// [0x1f988c..0x1f98bc]
DYVal hook_or_fn_0x1f988c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"time.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x1f98b4;
    return hook_or_fn_0x190cc4(@"time.hideOfficial", arg1, arg2, arg3);

label_0x1f98b4: ;
    return v0;
}

// [0x1f98bc..0x1f9918] // Refs: UIFont
DYVal hook_or_fn_0x1f98bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x191ba4(@"time.fontSize", arg1, arg2, arg3);
    return DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), arg2, arg3);
}

// [0x1f9918..0x1f9970]
DYVal hook_or_fn_0x1f9918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x191ba4(@"time.opacity", arg1, arg2, arg3);
    return r1;
}

// [0x1f9970..0x1f9b44] // Refs: UIColor
DYVal hook_or_fn_0x1f9970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    DYVal v0, v2, v3, v30, v4, v5;
    double d3 = 0.0;
    r1 = hook_or_fn_0x191bfc(@"time.color", v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1f99cc;
    r3 = DYMsg(r1, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(isEqualToString:), @"#8e8e93");
    if (!r4) goto label_0x1f9a28;

label_0x1f99cc: ;
    if (!(arg0 & 1)) goto label_0x1f9a08;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x1f9a20;

label_0x1f9a08: ;
    r6 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x1f9a20: ;
    goto label_0x1f9b34;

label_0x1f9a28: ;
    if (!v0) goto label_0x1f9a44;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(darkGrayColor));
    goto label_0x1f9a50;

label_0x1f9a44: ;
    r8 = DYMsg(v0, @selector(whiteColor));
    r9 = hook_or_fn_0x192304(r1, r8);
    r10 = DYMsg(r9, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
    if (!r10) goto label_0x1f9b28;
    if (!v0) goto label_0x1f9adc;
    if (0.2126 <= 0.6) goto label_0x1f9adc;
    goto label_0x1f9b10;

label_0x1f9adc: ;
    if ((v0 & 1)) goto label_0x1f9b28;
    if (d3 <= 0.32) goto label_0x1f9b28;

label_0x1f9b10: ;
    r11 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x1f9b30;
    return r9;

label_0x1f9a50: ;
label_0x1f9b28: ;
label_0x1f9b30: ;
label_0x1f9b34: ;
    return (DYVal)DYVal();
}

// [0x1f9b44..0x1f9f14] // Refs: NSCalendar, NSCharacterSet, NSDate, NSDateFormatter
DYVal hook_or_fn_0x1f9b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v2, v30, w1;
    double d0 = 0.0;
    r1 = hook_or_fn_0x1f9f14(v30, arg1, arg2, arg3);
    if (d0 <= 0.0) goto label_0x1f9eec;
    r2 = hook_or_fn_0x191bfc(@"time.format", arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1f9b98;
    r4 = DYMsg(r2, @selector(length));
    if (r4 < 0x51) goto label_0x1f9ba4;

label_0x1f9ba4: ;
    r5 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r8 = DYMsg(r7, @selector(threadDictionary));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"DYins.ChatTimeFormatter");
    if (r9) goto label_0x1f9c38;
    r10 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r11 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r10, @"DYins.ChatTimeFormatter");

label_0x1f9c38: ;
    r12 = DYMsg(objc_getClass("NSLocale"), @selector(autoupdatingCurrentLocale));
    r13 = DYMsg(r10, @selector(setLocale:), r12);
    r14 = DYMsg(objc_getClass("NSCalendar"), @selector(autoupdatingCurrentCalendar));
    r15 = DYMsg(r10, @selector(setCalendar:), r14);
    r16 = DYMsg(objc_getClass("NSTimeZone"), @selector(localTimeZone));
    r17 = DYMsg(r10, @selector(setTimeZone:), r16);
    r18 = DYMsg(r10, @selector(setDateFormat:), @"HH:mm:ss");
    r19 = DYMsg(r10, @selector(stringFromDate:), r5);
    r20 = DYMsg(r19, @selector(length));
    if (r20) goto label_0x1f9cfc;
    r21 = DYMsg(r10, @selector(setDateFormat:), @"HH:mm:ss");
    r22 = DYMsg(r10, @selector(stringFromDate:), r5);

label_0x1f9cfc: ;
    r23 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r24 = DYMsg(@"HH:mm:ss", @selector(length));
    if (0 >= r24) goto label_0x1f9d68;
    r25 = DYMsg(@"HH:mm:ss", @selector(characterAtIndex:), 0);
    if (r25 != 39) goto label_0x1f9d44;
    goto label_0x1f9d60;

label_0x1f9d44: ;
    if (!(0 & 1)) goto label_0x1f9d50;
    goto label_0x1f9d60;

label_0x1f9d50: ;
    r26 = DYMsg(r23, @selector(appendFormat:), @"%C");

label_0x1f9d60: ;
    goto label_0x1f9d20;

label_0x1f9d68: ;
    r27 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"yYuUrQqMLwWdDFgEec");
    r28 = DYMsg(r23, @selector(rangeOfCharacterFromSet:), r27);
    r29 = hook_or_fn_0x190cc4(@"time.smartDate", r27);
    if (!r29) goto label_0x1f9ddc;
    if (r28 != 9223372036854775807) goto label_0x1f9ddc;
    r30 = DYMsg(objc_getClass("NSCalendar"), @selector(autoupdatingCurrentCalendar));
    r31 = DYMsg(r30, @selector(isDate:inSameDayAsDate:), r5, r6);
    if (!r31) goto label_0x1f9dec;
    goto label_0x1f9ecc;
    goto label_0x1f9ed0;

label_0x1f9dec: ;
    r32 = DYMsg(r30, @selector(dateByAddingUnit:value:toDate:options:), 16, -1, r6, 0);
    if (!r32) goto label_0x1f9e40;
    r33 = DYMsg(r30, @selector(isDate:inSameDayAsDate:), r5, r32);
    if (!r33) goto label_0x1f9e40;
    r34 = DYMsg(@"昨天 ", @selector(stringByAppendingString:), ((r22 == 0) ? DYVal(@"" ) : DYVal(r22)));
    goto label_0x1f9ec4;

label_0x1f9e40: ;
    r35 = DYMsg(r30, @selector(component:fromDate:), 4, r5);
    r36 = DYMsg(r30, @selector(component:fromDate:), 4, r6);
    r37 = DYMsg(r10, @selector(setDateFormat:), ((r35 == r36) ? DYVal(@"MM-dd" ) : DYVal(@"yyyy-MM-dd")));
    r38 = DYMsg(r10, @selector(stringFromDate:), r5);
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");

label_0x1f9ec4: ;

label_0x1f9eec: ;
    return r39;
    if (w1 != 1) goto label_0x1f9f10;
    r40 = DYCallSDK(objc_begin_catch, r39);
    r41 = DYCallSDK(objc_end_catch, r40);
    goto label_0x1f9cbc;

label_0x1f9f10: ;
    r42 = __Unwind_Resume();

label_0x1f9b98: ;
label_0x1f9cbc: ;
label_0x1f9d20: ;
label_0x1f9ddc: ;
label_0x1f9ecc: ;
label_0x1f9ed0: ;
    return (DYVal)DYVal();
}

// [0x1f9f14..0x1f9f9c]
DYVal hook_or_fn_0x1f9f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v0, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0;
    tmp1 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((v8 <= 0x7ff0000000000000) ? tmp1 : (0 + 1)) & 1)) goto label_0x1f9f98;

label_0x1f9f68: ;
    if (w8 > 2) goto label_0x1f9f84;
    if (d0 <= d1) goto label_0x1f9f84;
    goto label_0x1f9f68;

label_0x1f9f84: ;
    return v0;

label_0x1f9f98: ;
    return (DYVal)DYVal();
}

// [0x1f9f9c..0x1fa074]
DYVal hook_or_fn_0x1f9f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d9 = 0.0;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be28, kCFBooleanTrue, 1);
    if (!(arg3 & 1)) goto label_0x1fa030;
    r2 = hook_or_fn_0x1fa074(arg0, 0, kCFBooleanTrue, 1);
    r3 = DYMsg(r2, @selector(timeLabel));
    if (!r3) goto label_0x1fa020;
    r4 = DYMsg(r2, @selector(timeLabel));
    r5 = DYMsg(r4, @selector(setHidden:), 1);

label_0x1fa024: ;
    return arg0;

label_0x1fa030: ;
    r6 = hook_or_fn_0x1f9880();
    if (d9 <= 0.0) goto label_0x1f9fe0;
    if (!r6) goto label_0x1f9fe0;
    r7 = DYCallSDK(CGRectIsEmpty, r6);
    if (r7) goto label_0x1f9fe0;
    r8 = hook_or_fn_0x1fa0e4(arg0, r4, 1, r2);
    goto label_0x1fa024;

label_0x1f9fe0: ;
label_0x1fa020: ;
    return (DYVal)DYVal();
}

// [0x1fa074..0x1fa0e4] // Refs: DIChatTimeCellState
DYVal hook_or_fn_0x1fa074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x1fa0d0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bae8, arg2, arg3);
    if (!arg1) goto label_0x1fa0d4;
    if (r1) goto label_0x1fa0d4;
    r2 = DYMsg(objc_getClass("DIChatTimeCellState"), @selector(new));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bae8, r2, 1);
    goto label_0x1fa0d4;

label_0x1fa0d0: ;
    return 0;

label_0x1fa0d4: ;
    return (DYVal)DYVal();
}

// [0x1fa0e4..0x1fad70] // Refs: NSDictionary, UILabel
DYVal hook_or_fn_0x1fa0e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116;
    DYVal local_0x100, local_0x140, local_0x1c8, local_0x1e0, local_0x1e8, local_0x218, local_0x258, local_0x48, local_0x60, local_0xe8;
    double ftmp106 = 0.0;
    DYVal stack_chk_guard, v0, v10, v11, v2, v3, v4, v5, v8, v9, w8, w9;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d6 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = (chkstk_darwin)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1fa074(r1, 1, arg2, arg3);
    r3 = hook_or_fn_0x1f9b44(r2, 1, arg2, arg3);
    r4 = hook_or_fn_0x1f9880(r3, 1, arg2, arg3);
    if (!r4) goto label_0x1fa1bc;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x1fa1bc;
    r6 = hook_or_fn_0x1fad70(r5, 1, arg2, arg3);
    if (!(r6 & 1)) goto label_0x1fa1bc;
    r7 = DYMsg(r2, @selector(timeLabel));
    if (!r7) goto label_0x1fa1ec;
    r8 = DYMsg(r2, @selector(timeLabel));
    r9 = DYMsg(r8, @selector(superview));
    if (r9 != r1) goto label_0x1fa204;
    goto label_0x1fa220;

label_0x1fa1bc: ;
    r10 = DYMsg(r2, @selector(timeLabel));
    if (!r10) goto label_0x1faad0;
    r11 = DYMsg(r2, @selector(timeLabel));
    r12 = DYMsg(r11, @selector(setHidden:), 1);
    goto label_0x1faacc;

label_0x1fa1ec: ;
    r13 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r14 = DYMsg(r2, @selector(setTimeLabel:), r13);

label_0x1fa204: ;
    r15 = DYMsg(r2, @selector(timeLabel));
    r16 = DYMsg(r1, @selector(addSubview:), r15);

label_0x1fa220: ;
    r17 = DYMsg(r2, @selector(timeLabel));
    r18 = DYMsg(r17, @selector(setText:), r3);
    r19 = hook_or_fn_0x1f98bc(r18, r3);
    r20 = DYMsg(r17, @selector(setFont:), r19);
    r21 = DYMsg(r17, @selector(setTextAlignment:), 1);
    r22 = DYMsg(r17, @selector(setLineBreakMode:), 5);
    r23 = DYMsg(r17, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r24 = DYMsg(r17, @selector(setMinimumScaleFactor:), 1);
    r25 = DYMsg(r17, @selector(setUserInteractionEnabled:), 0);
    if (!(arg2 & 1)) goto label_0x1fa290;
    r26 = hook_or_fn_0x1f9970(arg3, 0);
    goto label_0x1fa338;

label_0x1fa290: ;
    r27 = hook_or_fn_0x191bfc(@"time.color");
    r28 = DYMsg(r27, @selector(length));
    r29 = DYMsg(r26[0xbb0], @selector(secondaryLabelColor));
    if (!r28) goto label_0x1fa2dc;
    r30 = hook_or_fn_0x192304(r27, r29);
    r31 = DYMsg(r26[0xbb0], @selector(colorWithDynamicProvider:), &local_0x258);

label_0x1fa338: ;
    r32 = DYMsg(r17, @selector(setTextColor:), r31);
    r33 = hook_or_fn_0x190cc4(@"time.background", r31);
    r34 = DYMsg(r17, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerRadius:), 0.0);
    r36 = DYMsg(r17, @selector(layer));
    r37 = DYMsg(r36, @selector(setMasksToBounds:), r33);
    if (!r33) goto label_0x1fa3c0;
    if (!arg2) goto label_0x1fa4cc;
    if (!arg3) goto label_0x1fa54c;
    goto label_0x1fa558;

label_0x1fa3c0: ;
    r38 = DYMsg(v0, @selector(clearColor));
    r39 = DYMsg(r17, @selector(setBackgroundColor:), r38);
    r40 = DYMsg(r17, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderWidth:), 0.0);
    if ((arg3 & 1)) goto label_0x1fa4ac;
    if (!arg2) goto label_0x1fa4ac;
    r42 = DYMsg(r26[0xbb0], @selector(colorWithRed:green:blue:alpha:), r38, v3, v4, v5);
    r43 = DYMsg(r42, @selector(CGColor));
    r44 = DYMsg(r17, @selector(layer));
    r45 = DYMsg(r44, @selector(setShadowColor:), r43);
    r46 = DYMsg(r17, @selector(layer));
    r47 = DYMsg(r46, @selector(setShadowOpacity:), r43);
    r48 = DYMsg(r17, @selector(layer));
    r49 = DYMsg(r48, @selector(setShadowRadius:), r43);
    r50 = DYMsg(r17, @selector(layer));
    r51 = DYMsg(r50, @selector(setShadowOffset:), r43);
    goto label_0x1fa4c4;

label_0x1fa4ac: ;
    r52 = DYMsg(r17, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowOpacity:), v2);

label_0x1fa4c4: ;
    goto label_0x1fa5e4;

label_0x1fa4cc: ;
    r54 = DYMsg(v0, @selector(colorWithDynamicProvider:), __global_block_0x1fbb94);
    r55 = DYMsg(r17, @selector(setBackgroundColor:), r54);
    r56 = DYMsg(r31, @selector(colorWithAlphaComponent:), r54);
    r57 = DYMsg(r17, @selector(traitCollection));
    r58 = DYMsg(r56, @selector(resolvedColorWithTraitCollection:), r57);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(r17, @selector(layer));
    r61 = DYMsg(r60, @selector(setBorderColor:), r59);
    goto label_0x1fa5a8;

label_0x1fa54c: ;

label_0x1fa558: ;
    r62 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r63 = DYMsg(r17, @selector(setBackgroundColor:), r62);
    r64 = DYMsg(r31, @selector(colorWithAlphaComponent:), r62);
    r65 = DYMsg(r64, @selector(CGColor));
    r66 = DYMsg(r17, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderColor:), r65);
    r68 = DYMsg(r17, @selector(layer));
    r69 = DYMsg(r68, @selector(setBorderWidth:), 0.5);
    r70 = DYMsg(r17, @selector(layer));
    r71 = DYMsg(r70, @selector(setShadowOpacity:), r65);
    r72 = hook_or_fn_0x1f9918(r70, r65);
    r73 = DYMsg(r17, @selector(setAlpha:), 0.5);
    r74 = hook_or_fn_0x190cc4(@"time.background", r65);
    r75 = DYMsg(r2, @selector(timeLabel));
    r76 = DYMsg(r75, @selector(font));
    r77 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1e8, &local_0x1e0, 1);
    r78 = DYMsg(r3, @selector(sizeWithAttributes:), r77);
    r79 = DYMsg(r2, @selector(timeLabel));
    r80 = DYMsg(r79, @selector(font));
    r81 = DYMsg(r80, @selector(lineHeight));
    r82 = DYMsg(r1, @selector(bounds));
    r83 = DYCallSDK(CGRectGetWidth, r82, r77, &local_0x1e0);
    r84 = DYMsg(r1, @selector(bounds));
    r85 = DYCallSDK(CGRectGetWidth, r84, r77, &local_0x1e0);
    r86 = DYMsg(r1, @selector(bounds));
    r87 = DYCallSDK(CGRectGetHeight, r86, r77, &local_0x1e0);
    r88 = hook_or_fn_0x191bfc(@"time.position", r77, &local_0x1e0);
    r89 = DYMsg(r88, @selector(isEqualToString:), @"above");
    if ((r89 & 1)) goto label_0x1fa738;
    r90 = DYMsg(r88, @selector(isEqualToString:), @"below");
    if (!arg1) goto label_0x1fa774;
    if (((((r90 != 0) ? DYVal(2 ) : DYVal(0)) != 0) ? 3 : ((r90 != 0) ? DYVal(2 ) : DYVal(0)))) goto label_0x1fa774;

label_0x1fa774: ;
    if (d11 <= d11) goto label_0x1fa794;

label_0x1fa78c: ;
    goto label_0x1fa7a8;

label_0x1fa794: ;
    if (d8 > d8) goto label_0x1fa78c;

label_0x1fa7a8: ;
    r91 = hook_or_fn_0x1faf18(&local_0x140, &local_0x258, &local_0x60);
    if (w8) goto label_0x1fa910;
    if (d12 > 24) goto label_0x1fa910;
    if (d9 <= 0.0) goto label_0x1fa910;
    if (d8 <= 0.0) goto label_0x1fa910;
    if (d14 <= 0.0) goto label_0x1fa910;
    if (d15 <= 0.0) goto label_0x1fa910;

label_0x1fa868: ;
    if (v8 == 8) goto label_0x1fa8a4;
    if (!(v10 + v8)[0x64]) goto label_0x1fa89c;

label_0x1fa89c: ;
    goto label_0x1fa868;

label_0x1fa8a4: ;
    r92 = hook_or_fn_0x1fb264(&local_0x48, arg1, &local_0x258, (v9 + 1));
    if (!r92) goto label_0x1faaf4;
    r93 = DYCallSDK(memcpy, &local_0x60, &local_0x140, 128, (v9 + 1));

label_0x1fa914: ;
    if (!w8) goto label_0x1fa940;
    r94 = DYMsg(r2, @selector(timeLabel));
    r95 = DYMsg(r94, @selector(setHidden:), 0);
    goto label_0x1faa94;

label_0x1fa940: ;
    if (!arg1) goto label_0x1fa968;
    r96 = DYCallSDK(CGRectGetMinX);
    goto label_0x1fa988;

label_0x1fa968: ;
    r97 = DYCallSDK(CGRectGetMaxX);
    r98 = DYCallSDK(CGRectGetMaxY, r97);
    if (!arg1) goto label_0x1fa9f0;
    r99 = DYCallSDK(CGRectGetMinX, r98);
    if ((((d12 - d14) + 5) - d2) >= (d14 + 8)) goto label_0x1faa78;
    r100 = DYCallSDK(CGRectGetMaxX, r99);
    goto label_0x1faa24;

label_0x1fa9f0: ;
    r101 = DYCallSDK(CGRectGetMaxX);
    if ((d12 - d0) >= (d14 + 8)) goto label_0x1faa78;
    r102 = DYCallSDK(CGRectGetMinX, r101);
    r103 = DYCallSDK(CGRectGetMaxY, r102);
    if (((((d12 - d14) + -4) + (d12 - d14)) + 3) ls (d2 + -1)) goto label_0x1faa68;
    r104 = DYCallSDK(CGRectGetMinY, r103);
    goto label_0x1faa78;
    r105 = DYCallSDK(CGRectGetMaxY, r104);
    ftmp106 = (((((((d12 - d14) + -4) + (d12 - d14)) + 3) - ((d12 - d14) + -4)) + -2) + 2);

label_0x1faa78: ;
    r107 = DYMsg(r2, @selector(timeLabel));
    r108 = DYMsg(r107, @selector(setHidden:), 0);

label_0x1faa94: ;
    r109 = DYMsg(r2, @selector(timeLabel));
    r110 = DYMsg(r109, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r111 = DYMsg(r2, @selector(timeLabel));
    r112 = DYMsg(r1, @selector(bringSubviewToFront:), r111);
    if (stack_chk_guard != v8) goto label_0x1fad6c;
    return r1;

label_0x1faaf4: ;
    if ((((d12 - d11) - d9) + -9) <= d6) goto label_0x1fab6c;
    if ((((d12 - d11) - d9) + -9) < (d6 * -9)) goto label_0x1fab6c;
    r113 = hook_or_fn_0x1fb264(&local_0x60, arg1, &local_0x258, (v9 + 1));
    if (r113) goto label_0x1fa8f8;

label_0x1fab6c: ;

label_0x1fabd0: ;
    if (w9 == 2) goto label_0x1facc0;

label_0x1fabf4: ;
    if (v11 == 3) goto label_0x1fac74;

label_0x1fac0c: ;
    if (0 == 2) goto label_0x1fac60;
    r114 = hook_or_fn_0x1fb4ec(((w9 == 0) ? DYVal(&local_0x258 ) : DYVal(&local_0x218)), ((w9 == 0) ? (v9 + 1) : (0 + 1)));
    if (!r114) goto label_0x1fac0c;
    goto label_0x1fac8c;

label_0x1fac60: ;
    goto label_0x1fabf4;

label_0x1fac74: ;
    goto label_0x1fabd0;

label_0x1fac8c: ;
    r115 = DYCallSDK(memcpy, &local_0x60, &local_0x140, 128);
    goto label_0x1fa914;

label_0x1facc0: ;
    if (!(0 + 1)) goto label_0x1fa910;
    if (d12 < 80) goto label_0x1fa910;
    r116 = hook_or_fn_0x1faf18(&local_0x60, &local_0x1c8, &local_0x100, &local_0xe8);
    goto label_0x1fa914;

label_0x1fad6c: ;

label_0x1fa2dc: ;
label_0x1fa5a8: ;
label_0x1fa5e4: ;
label_0x1fa738: ;
label_0x1fa8f8: ;
label_0x1fa910: ;
label_0x1fa988: ;
label_0x1faa24: ;
label_0x1faa68: ;
label_0x1faacc: ;
label_0x1faad0: ;
    return (DYVal)DYVal();
}

// [0x1fad70..0x1fadd8]
DYVal hook_or_fn_0x1fad70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYCallSDK(CGRectIsNull, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1fad98;
    r2 = DYCallSDK(CGRectIsInfinite, r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1fada0;

label_0x1fad98: ;
    goto label_0x1fadd0;

label_0x1fada0: ;

label_0x1fadd0: ;
    return v0;
}

// [0x1fadd8..0x1faf18] // Refs: UIColor
DYVal hook_or_fn_0x1fadd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    DYVal v0, v2, v3, v4, v5;
    double d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(resolvedColorWithTraitCollection:), arg1);
    r2 = DYMsg(r1, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
    if (!(r2 & 1)) goto label_0x1faef0;
    r3 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r3 == 2) goto label_0x1fae90;
    if (d8 <= 0.58) goto label_0x1fae90;
    goto label_0x1faed8;
    r4 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r4 != 2) goto label_0x1faef0;
    if (d8 <= 0.3) goto label_0x1faef0;

label_0x1faed8: ;
    r5 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x1faef8;
    return r1;

label_0x1fae90: ;
label_0x1faef0: ;
label_0x1faef8: ;
    return (DYVal)DYVal();
}

// [0x1faf18..0x1fb264]
DYVal hook_or_fn_0x1faf18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard, v10, v30, v4, v8, w8, w9;
    double d0 = 0.0, d2 = 0.0, d4 = 0.0, d5 = 0.0;
    r1 = hook_or_fn_0x1fb958(arg0, &local_0x0, v4, arg3);
    if (!arg2[0x10]) goto label_0x1fafbc;
    if (!arg0[0x64]) goto label_0x1fafcc;

label_0x1fafbc: ;
    if (!arg3[0x10]) goto label_0x1fb004;
    if (arg0[0x68]) goto label_0x1fb004;

label_0x1fafcc: ;
    r2 = hook_or_fn_0x1fb958(arg0, &local_0x0, v4);

label_0x1fb004: ;
    if (!arg2[0x10]) goto label_0x1fb01c;
    if (w8) goto label_0x1fb01c;
    if (w9) goto label_0x1fb02c;
    goto label_0x1fb080;

label_0x1fb01c: ;
    if (!w9) goto label_0x1fb23c;
    if (arg0[0x68]) goto label_0x1fb23c;
    if (!arg2[0x10]) goto label_0x1fb200;

label_0x1fb02c: ;

label_0x1fb080: ;
    if (d5 <= 0.0) goto label_0x1fb164;
    if (d4 > 0.0) goto label_0x1fb164;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x1fb170;
    goto label_0x1fb170;

label_0x1fb164: ;

label_0x1fb170: ;
    *(arg0 + 0x68) = 0;
    *(arg0 + 0x60) = 0;
    *(arg0 + 0x78) = 1;
    if (d0 <= 0.0) goto label_0x1fb23c;
    if (d2 <= 0.0) goto label_0x1fb23c;
    if (!(v8 & 1)) goto label_0x1fb1dc;
    if (!w9) goto label_0x1fb210;
    goto label_0x1fb234;

label_0x1fb1dc: ;
    (arg0 + 0x60)[((arg2[0x10] != 0) ? 1 : (1 + 1))] = 1;
    goto label_0x1fb23c;

label_0x1fb200: ;
    goto label_0x1fb080;

label_0x1fb210: ;

label_0x1fb234: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1fb260;
    return v30;

label_0x1fb260: ;

label_0x1fb23c: ;
    return (DYVal)DYVal();
}

// [0x1fb264..0x1fb4ec]
DYVal hook_or_fn_0x1fb264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x38, local_0x58;
    DYVal stack_chk_guard, v0, v10, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d15 = 0.0, d2 = 0.0, d6 = 0.0, d7 = 0.0, d8 = 0.0;
    r1 = (chkstk_darwin)(arg0, arg1, arg2, arg3);
    if (stack_chk_guard > 9218868437227405311) goto label_0x1fb4cc;
    if (d6 <= 0.0) goto label_0x1fb4cc;
    if (d7 <= 0.0) goto label_0x1fb4cc;
    if (r1[0x14] != 3) goto label_0x1fb3c0;
    if (arg3 > 0x84) goto label_0x1fb3c0;

label_0x1fb308: ;
    if (arg3 == v8) goto label_0x1fb344;
    *v10 = ((d8 - (d0 - d11)) - d2);
    *(v10 + 0x18) = d1;
    goto label_0x1fb308;

label_0x1fb344: ;
    r2 = hook_or_fn_0x1fb608(&local_0x58, arg3, &local_0x38);
    if (!r2) goto label_0x1fb3c0;
    *v4 = ((d8 - ((((d15 + ((d8 - (d0 - d11)) - d15)) - d7) * 0.5) - d11)) - d2);
    *(v4 + 0x18) = 0.5;
    *v5 = 3;
    goto label_0x1fb4c8;

label_0x1fb3c0: ;
    if ((r1[0x14] - 1) > 1) goto label_0x1fb3f4;

label_0x1fb3f4: ;

label_0x1fb41c: ;
    if (0 == 12) goto label_0x1fb4ac;
    if (!&local_0x58[0]) goto label_0x1fb474;
    r3 = hook_or_fn_0x1fb4ec(arg2, arg3);
    if (r3) goto label_0x1fb4b4;
    goto label_0x1fb4a4;

label_0x1fb474: ;
    r4 = hook_or_fn_0x1fb608(arg2, arg3, v4);
    if (r4) goto label_0x1fb4c0;

label_0x1fb4a4: ;
    goto label_0x1fb41c;

label_0x1fb4ac: ;
    goto label_0x1fb4cc;

label_0x1fb4b4: ;
    goto label_0x1fb4c4;

label_0x1fb4c0: ;

label_0x1fb4c4: ;
    *v5 = 0;

label_0x1fb4c8: ;

label_0x1fb4cc: ;
    if (stack_chk_guard != v8) goto label_0x1fb4e8;
    return v0;

label_0x1fb4e8: ;
    return (DYVal)DYVal();
}

// [0x1fb4ec..0x1fb608]
DYVal hook_or_fn_0x1fb4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v1, v8, v9, w9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d5 = 0.0, d6 = 0.0, d7 = 0.0;
    if (d1 > (d5 + 2)) goto label_0x1fb604;
    if (d3 <= 0.0) goto label_0x1fb604;
    if (d2 <= 0.0) goto label_0x1fb604;
    if (d7 <= 0.0) goto label_0x1fb604;
    if (d6 <= 0.0) goto label_0x1fb604;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x1fb604;
    if ((d0 + d2) > ((d4 + d6) + -4)) goto label_0x1fb590;
    if ((d1 + d3) <= ((d5 + d7) + -2)) goto label_0x1fb598;

label_0x1fb590: ;
    goto label_0x1fb604;

label_0x1fb598: ;

label_0x1fb5b0: ;
    if (v1 == v8) goto label_0x1fb5f8;
    if ((((d6 > 0.0) ? w9 : (0 + 1)) & 1)) goto label_0x1fb5b0;
    if (d5 <= 0.0) goto label_0x1fb5b0;
    goto label_0x1fb5fc;

label_0x1fb5f8: ;

label_0x1fb5fc: ;
    return (v8 >= v1);

label_0x1fb604: ;
    return (DYVal)DYVal();
}

// [0x1fb608..0x1fb7a4]
DYVal hook_or_fn_0x1fb608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal stack_chk_guard, v11, v12, v13, v14, v30, v8, v9;
    double d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x1fb7a4(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x1fb664;
    goto label_0x1fb77c;

label_0x1fb664: ;

label_0x1fb684: ;
    if (v8 == arg1) goto label_0x1fb734;
    if ((arg0 + (v8 << 5)) > v11) goto label_0x1fb72c;

label_0x1fb6c0: ;
    if (0 == v12) goto label_0x1fb6dc;
    if (v9[v12] <= d2) goto label_0x1fb6ec;
    goto label_0x1fb6c0;

label_0x1fb6dc: ;
    if (0 <= 7) goto label_0x1fb6f8;
    goto label_0x1fb72c;

label_0x1fb6ec: ;
    if (v12 == 7) goto label_0x1fb72c;

label_0x1fb6f8: ;

label_0x1fb708: ;
    if (v13 <= v12) goto label_0x1fb728;
    *v14 = d3;
    goto label_0x1fb708;

label_0x1fb728: ;
    v9[v12] = d2;

label_0x1fb72c: ;
    goto label_0x1fb684;

label_0x1fb734: ;

label_0x1fb73c: ;
    if (((0 >= 8) ? 0 : (0 + 1)) == 0) goto label_0x1fb770;
    r2 = hook_or_fn_0x1fb7a4(arg0, arg1, arg2);
    if (!r2) goto label_0x1fb73c;
    goto label_0x1fb774;

label_0x1fb770: ;

label_0x1fb774: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1fb7a0;
    return (v8 < ((0 >= 8) ? 0 : (0 + 1)));

label_0x1fb7a0: ;

label_0x1fb77c: ;
    return (DYVal)DYVal();
}

// [0x1fb7a4..0x1fb958]
DYVal hook_or_fn_0x1fb7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal stack_chk_guard, v30, v8;
    double d1 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d3 = 0.0, d7 = 0.0;
    if ((((d1 + d3) - d7) + -2) <= (d1 + 2)) goto label_0x1fb804;
    goto label_0x1fb92c;
    r1 = hook_or_fn_0x1fb4ec(0, arg1, arg2, v30);
    if (!r1) goto label_0x1fb858;
    goto label_0x1fb92c;

label_0x1fb858: ;

label_0x1fb87c: ;
    if (0 == arg1) goto label_0x1fb920;
    if (d10 ls ((*(0 + (0 << 5))) + (0 + (0 << 5))[0x10])) goto label_0x1fb918;

label_0x1fb8c8: ;
    if (0 == 16) goto label_0x1fb914;
    if (d14 <= d11) goto label_0x1fb90c;
    r2 = hook_or_fn_0x1fb4ec(0, arg1);
    if (!r2) goto label_0x1fb90c;

label_0x1fb90c: ;
    goto label_0x1fb8c8;

label_0x1fb914: ;

label_0x1fb918: ;
    goto label_0x1fb87c;

label_0x1fb920: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1fb954;
    return (v8 < 0x7ff0000000000000);

label_0x1fb954: ;

label_0x1fb804: ;
label_0x1fb92c: ;
    return (DYVal)DYVal();
}

// [0x1fb958..0x1fbb94]
DYVal hook_or_fn_0x1fb958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x20, local_0x70, local_0x80;
    DYVal stack_chk_guard, v0, v10, v11, v12, v30, v8, v9, w10, w8, w9;
    double d6 = 0.0, d7 = 0.0;
    r1 = (chkstk_darwin)(arg0, arg1, arg2, v30);
    if (d7 <= 0.0) goto label_0x1fbb78;
    if (d6 <= 0.0) goto label_0x1fbb78;
    if (((stack_chk_guard > 9218868437227405311) & 1)) goto label_0x1fbb78;

label_0x1fba34: ;
    if (0 == 3) goto label_0x1fbb78;
    if (&local_0x70[v10[0]]) goto label_0x1fbb70;
    if (!v10[0][0x10]) goto label_0x1fbb70;

label_0x1fba6c: ;
    if (v9 == 3) goto label_0x1fbacc;
    if (!&local_0x70[v9]) goto label_0x1fba88;

label_0x1fba7c: ;
    goto label_0x1fba6c;

label_0x1fba88: ;
    if (!(*DYVal(v10))) goto label_0x1fba7c;
    if (v10[0x4] != w8) goto label_0x1fba7c;
    (&local_0x70)[v9] = 1;
    v12[0] = w9;
    goto label_0x1fba7c;

label_0x1fbacc: ;
    r2 = hook_or_fn_0x1fb264(&local_0x20, arg2, &local_0x80, 1);
    if (!r2) goto label_0x1fbb60;
    if (!v8) goto label_0x1fbb4c;

label_0x1fbb18: ;
    (r1 + 0x60)[v11] = 1;
    (r1 + 0x6c)[v11] = w10;
    if ((v8 - 1)) goto label_0x1fbb18;

label_0x1fbb4c: ;

label_0x1fbb60: ;

label_0x1fbb70: ;
    goto label_0x1fba34;
    if (stack_chk_guard != v8) goto label_0x1fbb90;
    return v0;

label_0x1fbb90: ;

label_0x1fbb78: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIChatTimeCellState

@implementation DIChatTimeCellState

// [0x1f9848..0x1f984c]
- (id)timeLabel {
    return self->_timeLabel;
}

// [0x1f984c..0x1f9868]
- (void)setTimeLabel:(id)timeLabel {
    self->_timeLabel = timeLabel;
    return;
}

// [0x1f9868..0x1f986c]
- (BOOL)queued {
    return self->_queued;
}

// [0x1f986c..0x1f9870]
- (void)setQueued:(BOOL)queued {
    self->_queued = queued;
    return;
}

// [0x1f9870..0x1f9874]
- (NSUInteger)layoutDepth {
    return self->_layoutDepth;
}

// [0x1f9874..0x1f9878]
- (void)setLayoutDepth:(NSUInteger)layoutDepth {
    self->_layoutDepth = layoutDepth;
    return;
}


@end
