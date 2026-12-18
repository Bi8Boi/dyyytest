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
    r1 = [NSMutableArray array];
    g_data_0x88dfa0 = r1;
    return g_data_0x88dfa0;
}

// [0x1f9598..0x1f96b0] // GlobalBlock struct @ 0x742880 | Keys: DYInsToastCenterManage | Refs: NSString
DYVal __global_block_invoke_0x1f9598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x1f9238(v30, arg1, arg2, arg3);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r2) goto label_0x1f9660;

label_0x1f95e0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1f95f0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r5 = hook_or_fn_0x1f9284(r4, @"id");
    if ((0 + 1) < r2) goto label_0x1f95e4;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r6) goto label_0x1f95e0;
    if ((0 + (*v8)) < 1) goto label_0x1f9664;
    r7 = [NSString stringWithFormat:@"已静音 %ld 项"];
    goto label_0x1f966c;

label_0x1f9664: ;

label_0x1f966c: ;
    r8 = hook_or_fn_0x4c2740(@"DYInsToastCenterManage", @"Toast 提示中心", @"按模块管理", __global_block_0x1f96b0);
    if ((*stack_chk_guard) != v8) goto label_0x1f96ac;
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
    r2 = [(id)arg2 navigationController];
    if (!r2) goto label_0x1f9700;
    r3 = [(id)arg2 navigationController];
    r4 = [(id)r3 pushViewController:r1 animated:1];
    goto label_0x1f971c;

label_0x1f9700: ;
    if (!arg2) goto label_0x1f9720;
    r5 = [[UINavigationController alloc] initWithRootViewController:r1];
    r6 = [(id)r5 setModalPresentationStyle:1];
    r7 = [(id)arg2 presentViewController:r5 animated:1 completion:0];
    return arg2;

label_0x1f971c: ;
label_0x1f9720: ;
    return (DYVal)DYVal();
}

// [0x1f9730..0x1f974c] // Refs: DIToastCenterVC
DYVal hook_or_fn_0x1f9730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DIToastCenterVC new];
    return r1;
}

// [0x1f974c..0x1f97dc] // GlobalBlock struct @ 0x742840 | Keys: DYInsToastCenterEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x1f974c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsToastCenterEnabled"];
    if (r2) goto label_0x1f978c;
    r3 = [(id)r1 setBool:1 forKey:@"DYInsToastCenterEnabled"];

label_0x1f978c: ;
    r4 = DKMakeSwitchSettingItem(@"DYInsToastCenterEnabled", @"启用 Toast 提示显示", @"关闭后统一静音插件全部悬浮提示，不影响功能本身运行。");
    r5 = DKSettingsAttachOnChangeBlock(r4, __global_block_0x1f97dc, @"关闭后统一静音插件全部悬浮提示，不影响功能本身运行。");
    return r4;
}

// [0x1f97dc..0x1f980c] // GlobalBlock struct @ 0x742860 | Keys: DYInsToastCenterDidChangeNotification | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x1f97dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"DYInsToastCenterDidChangeNotification" object:0];
    return hook_or_fn_0x4b5278(r1, arg1, @"DYInsToastCenterDidChangeNotification", 0);
}

// [0x1f980c..0x1f9848] // GlobalBlock struct @ 0x7428c0 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x1f980c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSDateFormatter new];
    g_data_0x88df90 = r1;
    return [(id)g_data_0x88df90 setDateFormat:@"HH:mm:ss"];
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
    return [UIFont monospacedDigitSystemFontOfSize:arg2 weight:arg3];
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
    r2 = [(id)r1 length];
    if (!r2) goto label_0x1f99cc;
    r3 = [(id)r1 lowercaseString];
    r4 = [(id)r3 isEqualToString:@"#8e8e93"];
    if (!r4) goto label_0x1f9a28;

label_0x1f99cc: ;
    if (!(arg0 & 1)) goto label_0x1f9a08;
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x1f9a20;

label_0x1f9a08: ;
    r6 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x1f9a20: ;
    goto label_0x1f9b34;

label_0x1f9a28: ;
    if (!v0) goto label_0x1f9a44;
    r7 = [UIColor darkGrayColor];
    goto label_0x1f9a50;

label_0x1f9a44: ;
    r8 = [(id)v0 whiteColor];
    r9 = hook_or_fn_0x192304(r1, r8);
    r10 = [(id)r9 getRed:&local_0x18 green:&local_0x10 blue:&local_0x8 alpha:&local_0x0];
    if (!r10) goto label_0x1f9b28;
    if (!v0) goto label_0x1f9adc;
    if (0.2126 <= 0.6) goto label_0x1f9adc;
    goto label_0x1f9b10;

label_0x1f9adc: ;
    if ((v0 & 1)) goto label_0x1f9b28;
    if (d3 <= 0.32) goto label_0x1f9b28;

label_0x1f9b10: ;
    r11 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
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
    if (d0 ls 0.0) goto label_0x1f9eec;
    r2 = hook_or_fn_0x191bfc(@"time.format", arg1, arg2, arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1f9b98;
    r4 = [(id)r2 length];
    if (r4 < 0x51) goto label_0x1f9ba4;

label_0x1f9ba4: ;
    r5 = [NSDate dateWithTimeIntervalSince1970:v2];
    r6 = [NSDate date];
    r7 = [NSThread currentThread];
    r8 = [(id)r7 threadDictionary];
    r9 = [(id)r8 objectForKeyedSubscript:@"DYins.ChatTimeFormatter"];
    if (r9) goto label_0x1f9c38;
    r10 = [NSDateFormatter new];
    r11 = [(id)r8 setObject:r10 forKeyedSubscript:@"DYins.ChatTimeFormatter"];

label_0x1f9c38: ;
    r12 = [NSLocale autoupdatingCurrentLocale];
    r13 = [(id)r10 setLocale:r12];
    r14 = [NSCalendar autoupdatingCurrentCalendar];
    r15 = [(id)r10 setCalendar:r14];
    r16 = [NSTimeZone localTimeZone];
    r17 = [(id)r10 setTimeZone:r16];
    r18 = [(id)r10 setDateFormat:@"HH:mm:ss"];
    r19 = [(id)r10 stringFromDate:r5];
    r20 = [(id)r19 length];
    if (r20) goto label_0x1f9cfc;
    r21 = [(id)r10 setDateFormat:@"HH:mm:ss"];
    r22 = [(id)r10 stringFromDate:r5];

label_0x1f9cfc: ;
    r23 = [NSMutableString string];
    r24 = [@"HH:mm:ss" length];
    if (0 >= r24) goto label_0x1f9d68;
    r25 = [@"HH:mm:ss" characterAtIndex:0];
    if (r25 != 39) goto label_0x1f9d44;
    goto label_0x1f9d60;

label_0x1f9d44: ;
    if (!(0 & 1)) goto label_0x1f9d50;
    goto label_0x1f9d60;

label_0x1f9d50: ;
    r26 = [(id)r23 appendFormat:@"%C"];

label_0x1f9d60: ;
    goto label_0x1f9d20;

label_0x1f9d68: ;
    r27 = [NSCharacterSet characterSetWithCharactersInString:@"yYuUrQqMLwWdDFgEec"];
    r28 = [(id)r23 rangeOfCharacterFromSet:r27];
    r29 = hook_or_fn_0x190cc4(@"time.smartDate", r27);
    if (!r29) goto label_0x1f9ddc;
    if (r28 != 9223372036854775807) goto label_0x1f9ddc;
    r30 = [NSCalendar autoupdatingCurrentCalendar];
    r31 = [(id)r30 isDate:r5 inSameDayAsDate:r6];
    if (!r31) goto label_0x1f9dec;
    goto label_0x1f9ecc;
    goto label_0x1f9ed0;

label_0x1f9dec: ;
    r32 = [(id)r30 dateByAddingUnit:16 value:-1 toDate:r6 options:0];
    if (!r32) goto label_0x1f9e40;
    r33 = [(id)r30 isDate:r5 inSameDayAsDate:r32];
    if (!r33) goto label_0x1f9e40;
    r34 = [@"昨天 " stringByAppendingString:((r22 == 0) ? @"" : r22)];
    goto label_0x1f9ec4;

label_0x1f9e40: ;
    r35 = [(id)r30 component:4 fromDate:r5];
    r36 = [(id)r30 component:4 fromDate:r6];
    r37 = [(id)r10 setDateFormat:((r35 == r36) ? @"MM-dd" : @"yyyy-MM-dd")];
    r38 = [(id)r10 stringFromDate:r5];
    r39 = [NSString stringWithFormat:@"%@ %@"];

label_0x1f9ec4: ;

label_0x1f9eec: ;
    return r39;
    if (w1 != 1) goto label_0x1f9f10;
    r40 = DY_SDK_CALL(objc_begin_catch, r39);
    r41 = DY_SDK_CALL(objc_end_catch, r40);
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
    if (w8 hi 2) goto label_0x1f9f84;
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
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be28, kCFBooleanTrue, 1);
    if (!(arg3 & 1)) goto label_0x1fa030;
    r2 = hook_or_fn_0x1fa074(arg0, 0, kCFBooleanTrue, 1);
    r3 = [(id)r2 timeLabel];
    if (!r3) goto label_0x1fa020;
    r4 = [(id)r2 timeLabel];
    r5 = [(id)r4 setHidden:1];

label_0x1fa024: ;
    return arg0;

label_0x1fa030: ;
    r6 = hook_or_fn_0x1f9880();
    if (d9 ls 0.0) goto label_0x1f9fe0;
    if (!r6) goto label_0x1f9fe0;
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bae8, arg2, arg3);
    if (!arg1) goto label_0x1fa0d4;
    if (r1) goto label_0x1fa0d4;
    r2 = [DIChatTimeCellState new];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bae8, r2, 1);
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
    r5 = [(id)r3 length];
    if (!r5) goto label_0x1fa1bc;
    r6 = hook_or_fn_0x1fad70(r5, 1, arg2, arg3);
    if (!(r6 & 1)) goto label_0x1fa1bc;
    r7 = [(id)r2 timeLabel];
    if (!r7) goto label_0x1fa1ec;
    r8 = [(id)r2 timeLabel];
    r9 = [(id)r8 superview];
    if (r9 != r1) goto label_0x1fa204;
    goto label_0x1fa220;

label_0x1fa1bc: ;
    r10 = [(id)r2 timeLabel];
    if (!r10) goto label_0x1faad0;
    r11 = [(id)r2 timeLabel];
    r12 = [(id)r11 setHidden:1];
    goto label_0x1faacc;

label_0x1fa1ec: ;
    r13 = [UILabel new];
    r14 = [(id)r2 setTimeLabel:r13];

label_0x1fa204: ;
    r15 = [(id)r2 timeLabel];
    r16 = [(id)r1 addSubview:r15];

label_0x1fa220: ;
    r17 = [(id)r2 timeLabel];
    r18 = [(id)r17 setText:r3];
    r19 = hook_or_fn_0x1f98bc(r18, r3);
    r20 = [(id)r17 setFont:r19];
    r21 = [(id)r17 setTextAlignment:1];
    r22 = [(id)r17 setLineBreakMode:5];
    r23 = [(id)r17 setAdjustsFontSizeToFitWidth:1];
    r24 = [(id)r17 setMinimumScaleFactor:1];
    r25 = [(id)r17 setUserInteractionEnabled:0];
    if (!(arg2 & 1)) goto label_0x1fa290;
    r26 = hook_or_fn_0x1f9970(arg3, 0);
    goto label_0x1fa338;

label_0x1fa290: ;
    r27 = hook_or_fn_0x191bfc(@"time.color");
    r28 = [(id)r27 length];
    r29 = [r26[0xbb0] secondaryLabelColor];
    if (!r28) goto label_0x1fa2dc;
    r30 = hook_or_fn_0x192304(r27, r29);
    r31 = [r26[0xbb0] colorWithDynamicProvider:&local_0x258];

label_0x1fa338: ;
    r32 = [(id)r17 setTextColor:r31];
    r33 = hook_or_fn_0x190cc4(@"time.background", r31);
    r34 = [(id)r17 layer];
    r35 = [(id)r34 setCornerRadius:0.0];
    r36 = [(id)r17 layer];
    r37 = [(id)r36 setMasksToBounds:r33];
    if (!r33) goto label_0x1fa3c0;
    if (!arg2) goto label_0x1fa4cc;
    if (!arg3) goto label_0x1fa54c;
    goto label_0x1fa558;

label_0x1fa3c0: ;
    r38 = [(id)v0 clearColor];
    r39 = [(id)r17 setBackgroundColor:r38];
    r40 = [(id)r17 layer];
    r41 = [(id)r40 setBorderWidth:0.0];
    if ((arg3 & 1)) goto label_0x1fa4ac;
    if (!arg2) goto label_0x1fa4ac;
    r42 = [r26[0xbb0] colorWithRed:r38 green:v3 blue:v4 alpha:v5];
    r43 = [(id)r42 CGColor];
    r44 = [(id)r17 layer];
    r45 = [(id)r44 setShadowColor:r43];
    r46 = [(id)r17 layer];
    r47 = [(id)r46 setShadowOpacity:r43];
    r48 = [(id)r17 layer];
    r49 = [(id)r48 setShadowRadius:r43];
    r50 = [(id)r17 layer];
    r51 = [(id)r50 setShadowOffset:r43];
    goto label_0x1fa4c4;

label_0x1fa4ac: ;
    r52 = [(id)r17 layer];
    r53 = [(id)r52 setShadowOpacity:v2];

label_0x1fa4c4: ;
    goto label_0x1fa5e4;

label_0x1fa4cc: ;
    r54 = [(id)v0 colorWithDynamicProvider:__global_block_0x1fbb94];
    r55 = [(id)r17 setBackgroundColor:r54];
    r56 = [(id)r31 colorWithAlphaComponent:r54];
    r57 = [(id)r17 traitCollection];
    r58 = [(id)r56 resolvedColorWithTraitCollection:r57];
    r59 = [(id)r58 CGColor];
    r60 = [(id)r17 layer];
    r61 = [(id)r60 setBorderColor:r59];
    goto label_0x1fa5a8;

label_0x1fa54c: ;

label_0x1fa558: ;
    r62 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r63 = [(id)r17 setBackgroundColor:r62];
    r64 = [(id)r31 colorWithAlphaComponent:r62];
    r65 = [(id)r64 CGColor];
    r66 = [(id)r17 layer];
    r67 = [(id)r66 setBorderColor:r65];
    r68 = [(id)r17 layer];
    r69 = [(id)r68 setBorderWidth:0.5];
    r70 = [(id)r17 layer];
    r71 = [(id)r70 setShadowOpacity:r65];
    r72 = hook_or_fn_0x1f9918(r70, r65);
    r73 = [(id)r17 setAlpha:0.5];
    r74 = hook_or_fn_0x190cc4(@"time.background", r65);
    r75 = [(id)r2 timeLabel];
    r76 = [(id)r75 font];
    r77 = [NSDictionary dictionaryWithObjects:&local_0x1e8 forKeys:&local_0x1e0 count:1];
    r78 = [(id)r3 sizeWithAttributes:r77];
    r79 = [(id)r2 timeLabel];
    r80 = [(id)r79 font];
    r81 = [(id)r80 lineHeight];
    r82 = [(id)r1 bounds];
    r83 = DY_SDK_CALL(CGRectGetWidth, r82, r77, &local_0x1e0);
    r84 = [(id)r1 bounds];
    r85 = DY_SDK_CALL(CGRectGetWidth, r84, r77, &local_0x1e0);
    r86 = [(id)r1 bounds];
    r87 = DY_SDK_CALL(CGRectGetHeight, r86, r77, &local_0x1e0);
    r88 = hook_or_fn_0x191bfc(@"time.position", r77, &local_0x1e0);
    r89 = [(id)r88 isEqualToString:@"above"];
    if ((r89 & 1)) goto label_0x1fa738;
    r90 = [(id)r88 isEqualToString:@"below"];
    if (!arg1) goto label_0x1fa774;
    if (((((r90 != 0) ? 2 : 0) != 0) ? 3 : ((r90 != 0) ? 2 : 0))) goto label_0x1fa774;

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
    if (d9 ls 0.0) goto label_0x1fa910;
    if (d8 ls 0.0) goto label_0x1fa910;
    if (d14 ls 0.0) goto label_0x1fa910;
    if (d15 ls 0.0) goto label_0x1fa910;

label_0x1fa868: ;
    if (v8 == 8) goto label_0x1fa8a4;
    if (!(v10 + v8)[0x64]) goto label_0x1fa89c;

label_0x1fa89c: ;
    goto label_0x1fa868;

label_0x1fa8a4: ;
    r92 = hook_or_fn_0x1fb264(&local_0x48, arg1, &local_0x258, (v9 + 1));
    if (!r92) goto label_0x1faaf4;
    r93 = DY_SDK_CALL(memcpy, &local_0x60, &local_0x140, 128, (v9 + 1));

label_0x1fa914: ;
    if (!w8) goto label_0x1fa940;
    r94 = [(id)r2 timeLabel];
    r95 = [(id)r94 setHidden:0];
    goto label_0x1faa94;

label_0x1fa940: ;
    if (!arg1) goto label_0x1fa968;
    r96 = DY_SDK_CALL(CGRectGetMinX);
    goto label_0x1fa988;

label_0x1fa968: ;
    r97 = DY_SDK_CALL(CGRectGetMaxX);
    r98 = DY_SDK_CALL(CGRectGetMaxY, r97);
    if (!arg1) goto label_0x1fa9f0;
    r99 = DY_SDK_CALL(CGRectGetMinX, r98);
    if ((((d12 - d14) + 5) - d2) >= (d14 + 8)) goto label_0x1faa78;
    r100 = DY_SDK_CALL(CGRectGetMaxX, r99);
    goto label_0x1faa24;

label_0x1fa9f0: ;
    r101 = DY_SDK_CALL(CGRectGetMaxX);
    if ((d12 - d0) >= (d14 + 8)) goto label_0x1faa78;
    r102 = DY_SDK_CALL(CGRectGetMinX, r101);
    r103 = DY_SDK_CALL(CGRectGetMaxY, r102);
    if (((((d12 - d14) + -4) + (d12 - d14)) + 3) ls (d2 + -1)) goto label_0x1faa68;
    r104 = DY_SDK_CALL(CGRectGetMinY, r103);
    goto label_0x1faa78;
    r105 = DY_SDK_CALL(CGRectGetMaxY, r104);
    ftmp106 = (((((((d12 - d14) + -4) + (d12 - d14)) + 3) - ((d12 - d14) + -4)) + -2) + 2);

label_0x1faa78: ;
    r107 = [(id)r2 timeLabel];
    r108 = [(id)r107 setHidden:0];

label_0x1faa94: ;
    r109 = [(id)r2 timeLabel];
    r110 = [(id)r109 setFrame:CGRectMake(d0, d1, d2, d3)];
    r111 = [(id)r2 timeLabel];
    r112 = [(id)r1 bringSubviewToFront:r111];
    if ((*stack_chk_guard) != v8) goto label_0x1fad6c;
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
    r114 = hook_or_fn_0x1fb4ec(((w9 == 0) ? &local_0x258 : &local_0x218), ((w9 == 0) ? (v9 + 1) : (0 + 1)));
    if (!r114) goto label_0x1fac0c;
    goto label_0x1fac8c;

label_0x1fac60: ;
    goto label_0x1fabf4;

label_0x1fac74: ;
    goto label_0x1fabd0;

label_0x1fac8c: ;
    r115 = DY_SDK_CALL(memcpy, &local_0x60, &local_0x140, 128);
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
    r1 = DY_SDK_CALL(CGRectIsNull, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1fad98;
    r2 = DY_SDK_CALL(CGRectIsInfinite, r1, arg1, arg2, arg3);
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
    r1 = [arg0[0x20] resolvedColorWithTraitCollection:arg1];
    r2 = [(id)r1 getRed:&local_0x18 green:&local_0x10 blue:&local_0x8 alpha:&local_0x0];
    if (!(r2 & 1)) goto label_0x1faef0;
    r3 = [(id)arg1 userInterfaceStyle];
    if (r3 == 2) goto label_0x1fae90;
    if (d8 <= 0.58) goto label_0x1fae90;
    goto label_0x1faed8;
    r4 = [(id)arg1 userInterfaceStyle];
    if (r4 != 2) goto label_0x1faef0;
    if (d8 <= 0.3) goto label_0x1faef0;

label_0x1faed8: ;
    r5 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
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
    if (d5 ls 0.0) goto label_0x1fb164;
    if (d4 > 0.0) goto label_0x1fb164;
    if (((v10 > 9218868437227405311) & 1)) goto label_0x1fb170;
    goto label_0x1fb170;

label_0x1fb164: ;

label_0x1fb170: ;
    *(arg0 + 0x68) = 0;
    *(arg0 + 0x60) = 0;
    *(arg0 + 0x78) = 1;
    if (d0 ls 0.0) goto label_0x1fb23c;
    if (d2 ls 0.0) goto label_0x1fb23c;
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
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1fb260;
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
    if ((*stack_chk_guard) > 9218868437227405311) goto label_0x1fb4cc;
    if (d6 ls 0.0) goto label_0x1fb4cc;
    if (d7 ls 0.0) goto label_0x1fb4cc;
    if (r1[0x14] != 3) goto label_0x1fb3c0;
    if (arg3 hi 0x84) goto label_0x1fb3c0;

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
    if ((r1[0x14] - 1) hi 1) goto label_0x1fb3f4;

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
    if ((*stack_chk_guard) != v8) goto label_0x1fb4e8;
    return v0;

label_0x1fb4e8: ;
    return (DYVal)DYVal();
}

// [0x1fb4ec..0x1fb608]
DYVal hook_or_fn_0x1fb4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v1, v8, v9, w9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d5 = 0.0, d6 = 0.0, d7 = 0.0;
    if (d1 > (d5 + 2)) goto label_0x1fb604;
    if (d3 ls 0.0) goto label_0x1fb604;
    if (d2 ls 0.0) goto label_0x1fb604;
    if (d7 ls 0.0) goto label_0x1fb604;
    if (d6 ls 0.0) goto label_0x1fb604;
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
    if (0 ls 7) goto label_0x1fb6f8;
    goto label_0x1fb72c;

label_0x1fb6ec: ;
    if (v12 == 7) goto label_0x1fb72c;

label_0x1fb6f8: ;

label_0x1fb708: ;
    if (v13 ls v12) goto label_0x1fb728;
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
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1fb7a0;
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
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1fb954;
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
    if (d7 ls 0.0) goto label_0x1fbb78;
    if (d6 ls 0.0) goto label_0x1fbb78;
    if ((((*stack_chk_guard) > 9218868437227405311) & 1)) goto label_0x1fbb78;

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
    if (!(*v10)) goto label_0x1fba7c;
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
    if ((*stack_chk_guard) != v8) goto label_0x1fbb90;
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

// [0x1f9878..0x1f9880]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
