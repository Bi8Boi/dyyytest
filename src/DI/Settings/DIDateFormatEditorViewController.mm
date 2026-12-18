// ============================================================================
//  DIDateFormatEditorViewController.mm
//  Subsystem : DI / Settings
//  Hierarchy : DIDateFormatEditorViewController : UIViewController <UITextFieldDelegate, UIColorPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x888ab8 | Instance Size: 216 bytes
//  Members   : 26 ivars, 30 properties, 75 methods, 148 helper/hook funcs
//  Pref Keys : DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike, DYInsStyleChatHideInputEmoji, DYInsStyleChatHideInputPlus, DYInsStyleChatHideInputVoice, DYInsStyleCommentUI, DYInsStyleDoubleTapBottom (+56 more)
//  Class Refs: CAGradientLayer, DIInsFloatingRepostBubbleView, DIInsLiveInfoHUD, DIInsLiveRightSpacingHUD, DIInsLiveRightStackHUD, NSArray, NSAttributedString, NSCalendar (+40 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x454b4c..0x454b60]
DYVal hook_or_fn_0x454b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x454b5c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x454b5c: ;
    return v0;
}

// [0x454b60..0x454bc8] // Refs: NSString
DYVal hook_or_fn_0x454b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x454bb0;
    r2 = [NSString stringWithFormat:@"%C%@%C"];
    goto label_0x454bb4;
    return @"";

label_0x454bb0: ;
label_0x454bb4: ;
    return (DYVal)DYVal();
}

// [0x454bc8..0x454bd4] // Keys: DYInsStyleFeedShowCity
DYVal hook_or_fn_0x454bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4509e8(@"DYInsStyleFeedShowCity", arg1, arg2, arg3);
}

// [0x454bd4..0x455198] // Keys: DYInsWeatherCache_, DYInsWeatherCache___local__ | Refs: NSCharacterSet, NSMutableArray, NSMutableURLRequest, NSString
DYVal hook_or_fn_0x454bd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v2, v4, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [((arg0 == 0) ? @"" : arg0) stringByTrimmingCharactersInSet:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x454d1c;
    r4 = [NSCharacterSet characterSetWithCharactersInString:@" ·"];
    r5 = [(id)r2 componentsSeparatedByCharactersInSet:r4];
    r6 = [NSMutableArray array];
    r7 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x454ce8;

label_0x454c88: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x454c98;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x454c98: ;
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [v8[0] stringByTrimmingCharactersInSet:r9];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x454cd0;
    r12 = [(id)r6 addObject:r10];
    if ((0 + 1) < r7) goto label_0x454c8c;
    r13 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r13) goto label_0x454c88;
    r14 = [(id)r6 count];
    if (!r14) goto label_0x454d0c;
    r15 = [(id)r6 lastObject];
    goto label_0x454d14;
    r16 = [(id)r2 length];
    r17 = [@"DYInsWeatherCache_" stringByAppendingString:((r16 == 0) ? @"__local__" : r2)];
    r18 = NSUserDefaults.standardUserDefaults;
    r19 = [(id)r18 dictionaryForKey:r17];
    r20 = [(id)r19 objectForKeyedSubscript:@"icon"];
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"icon", &local_0x60);
    if (!(r22 & 1)) goto label_0x454dc8;
    r23 = [(id)r19 objectForKeyedSubscript:@"icon"];
    goto label_0x454dcc;

label_0x454dc8: ;
    r24 = [0 length];
    if (!r24) goto label_0x454dfc;
    r25 = [0 characterAtIndex:0];
    if ((r25 + 0x16ff) < 8) goto label_0x454dfc;

label_0x454dfc: ;
    r26 = [(id)r19 objectForKeyedSubscript:@"ts"];
    r27 = [(id)r26 doubleValue];
    r28 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r26, @"ts");
    r29 = [0 length];
    if (!r29) goto label_0x454e40;
    if ((d9 - d8) <= 1800) goto label_0x455054;
    if (g_data_0x890540 != -1) goto label_0x455160;
    r30 = [(id)r2 length];
    r31 = DY_SDK_CALL(objc_sync_enter, g_data_0x890530, @"ts");
    r32 = [(id)g_data_0x890530 containsObject:((r30 == 0) ? @"__local__" : r2)];
    if ((r32 & 1)) goto label_0x454eb8;
    r33 = [(id)g_data_0x890538 objectForKeyedSubscript:((r30 == 0) ? @"__local__" : r2)];
    if (!r33) goto label_0x454ec4;
    r34 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r33, ((r30 == 0) ? @"__local__" : r2));
    r35 = [(id)r33 doubleValue];
    if (d8 <= (d9 - d8)) goto label_0x454ec4;
    r36 = DY_SDK_CALL(objc_sync_exit, g_data_0x890530, ((r30 == 0) ? @"__local__" : r2));
    goto label_0x455048;

label_0x454ec4: ;
    r37 = [(id)g_data_0x890530 addObject:((r30 == 0) ? @"__local__" : r2)];
    r38 = DY_SDK_CALL(objc_sync_exit, g_data_0x890530, ((r30 == 0) ? @"__local__" : r2));
    r39 = [(id)r2 length];
    if (!r39) goto label_0x454f1c;
    r40 = [NSCharacterSet URLPathAllowedCharacterSet];
    r41 = [(id)r2 stringByAddingPercentEncodingWithAllowedCharacters:r40];
    r42 = [((r41 == 0) ? @"" : r41) length];
    if (!r42) goto label_0x454f48;
    r43 = [NSString stringWithFormat:@"https://wttr.in/%@?format=%%C&lang=zh"];
    goto label_0x454f50;

label_0x454f48: ;

label_0x454f50: ;
    r44 = [NSURL URLWithString:v2];
    if (!r44) goto label_0x45501c;
    r45 = [NSMutableURLRequest requestWithURL:r44 cachePolicy:1 timeoutInterval:v4];
    r46 = [(id)r45 setValue:@"curl/8.0" forHTTPHeaderField:@"User-Agent"];
    r47 = [NSURLSession sharedSession];
    r48 = [(id)r47 dataTaskWithRequest:r45 completionHandler:&local_0x60];
    r49 = [(id)r48 resume];
    goto label_0x45503c;

label_0x45501c: ;
    r50 = DY_SDK_CALL(objc_sync_enter, g_data_0x890530);
    r51 = [(id)g_data_0x890530 removeObject:((r30 == 0) ? @"__local__" : r2)];
    r52 = DY_SDK_CALL(objc_sync_exit, g_data_0x890530, ((r30 == 0) ? @"__local__" : r2));
    r53 = [0 length];
    if (!r53) goto label_0x455068;
    goto label_0x455134;
    r54 = [(id)r2 length];
    if (!r54) goto label_0x45512c;
    r55 = NSUserDefaults.standardUserDefaults;
    r56 = [(id)r55 dictionaryForKey:@"DYInsWeatherCache___local__"];
    r57 = [(id)r56 objectForKeyedSubscript:@"icon"];
    r58 = [NSString class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r57, r58, @"icon");
    if (!(r59 & 1)) goto label_0x4550e4;
    r60 = [(id)r56 objectForKeyedSubscript:@"icon"];
    goto label_0x4550e8;

label_0x4550e4: ;
    r61 = [0 length];
    if (!r61) goto label_0x45511c;
    r62 = [0 characterAtIndex:0];
    if ((r62 + 0x16ff) hi 7) goto label_0x45511c;
    goto label_0x455120;

label_0x45511c: ;
    if (!1) goto label_0x455134;

label_0x45512c: ;
    if ((*stack_chk_guard) != v8) goto label_0x455178;
    return @"";

label_0x455160: ;
    r63 = DY_SDK_CALL(dispatch_once, 0x890540, __global_block_0x456acc);
    goto label_0x454e54;

label_0x455178: ;
    goto label_0x455184;
    goto label_0x455184;
    r64 = DY_SDK_CALL(objc_sync_exit, g_data_0x890530);
    goto label_0x455194;
    r65 = __Unwind_Resume(r64);

label_0x454c8c: ;
label_0x454cd0: ;
label_0x454ce8: ;
label_0x454d0c: ;
label_0x454d14: ;
label_0x454d1c: ;
label_0x454dcc: ;
label_0x454e40: ;
label_0x454e54: ;
label_0x454eb8: ;
label_0x454f1c: ;
label_0x45503c: ;
label_0x455048: ;
label_0x455054: ;
label_0x455068: ;
label_0x4550e8: ;
label_0x455120: ;
label_0x455134: ;
label_0x455184: ;
label_0x455194: ;
    return (DYVal)DYVal();
}

// [0x455198..0x4559d4] // Refs: NSAttributedString, NSDictionary, NSMutableArray, NSMutableAttributedString
DYVal hook_or_fn_0x455198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0xa8, local_0xb0, local_0xb8, local_0xc0, local_0xc8, local_0xd0, local_0xd8, local_0xe0, local_0xe8, local_0xf0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v3, v4, v5, v6, v8, v9, w8, w9;
    if (!arg1) goto label_0x455204;
    goto label_0x455220;
    r1 = [UIFont systemFontOfSize:arg2 weight:arg3];

label_0x455220: ;
    if (!arg2) goto label_0x455240;
    goto label_0x455250;

label_0x455240: ;
    r2 = [v9[0xbb0] whiteColor];

label_0x455250: ;
    r3 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:(v29 - 0xb0) count:2];
    r4 = [((arg0 == 0) ? @"" : arg0) length];
    if (!r4) goto label_0x455310;
    r5 = [((arg0 == 0) ? @"" : arg0) length];
    if (0 >= r5) goto label_0x45532c;
    r6 = [((arg0 == 0) ? @"" : arg0) characterAtIndex:0];
    if ((r6 + 0x16ff) < 8) goto label_0x455330;
    if (0x1d22 != (r6 << 3)) goto label_0x4552dc;
    goto label_0x455330;
    r7 = [[NSAttributedString alloc] initWithString:@"" attributes:(0 + 1)];
    goto label_0x455974;

label_0x45532c: ;
    if (!((0 + 1) & 1)) goto label_0x45571c;

label_0x455330: ;
    r8 = [[NSMutableAttributedString alloc] init];
    r9 = [(id)r1 pointSize];
    r10 = [(id)r1 capHeight];
    if (!(0 + 1)) goto label_0x4553dc;
    r11 = [((arg0 == 0) ? @"" : arg0) length];
    r12 = [NSMutableString stringWithCapacity:r11];
    r13 = [((arg0 == 0) ? @"" : arg0) length];
    if (0 >= r13) goto label_0x45544c;
    r14 = [((arg0 == 0) ? @"" : arg0) characterAtIndex:0];
    if (@selector(iconOnlyMode) == 0xe910) goto label_0x4553d4;
    r15 = [(id)r12 appendFormat:@"%C"];

label_0x4553d4: ;
    goto label_0x4553a8;

label_0x4553dc: ;
    if (arg3 != 3) goto label_0x455710;
    r16 = [(id)v6 objectForKeyedSubscript:@"weather"];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x45573c;
    r18 = [(id)v6 objectForKeyedSubscript:@"weather"];
    r19 = hook_or_fn_0x455b30(r18, ((v4 != 0) ? v4 : v0), @"weather");
    goto label_0x455744;

label_0x45544c: ;
    r20 = [NSMutableArray array];
    r21 = [((v4 != 0) ? v4 : v0) length];
    r22 = [((v4 != 0) ? v4 : v0) enumerateSubstringsInRange:0 options:r21 usingBlock:2];
    r23 = [(id)r20 count];

label_0x4554cc: ;
    if (r23 == 0) goto label_0x455700;
    r24 = [(id)r20 objectAtIndexedSubscript:0];
    r25 = [(id)r24 rangeValue];
    if (r23 < 2) goto label_0x455510;
    r26 = [(id)v4 getRed:&local_0xe8 green:&local_0xe0 blue:&local_0xd8 alpha:&local_0xd0];
    if ((r26 & 1)) goto label_0x455564;
    r27 = [(id)v4 getWhite:&local_0xa8 alpha:&local_0xd0];
    if (!r27) goto label_0x455564;

label_0x455564: ;
    r28 = [(id)v5 getRed:&local_0xc8 green:&local_0xc0 blue:&local_0xb8 alpha:&local_0xb0];
    if ((r28 & 1)) goto label_0x4555a0;
    r29 = [(id)v5 getWhite:&local_0xa8 alpha:&local_0xb0];
    if (!r29) goto label_0x4555a0;

label_0x4555a0: ;
    r30 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r31 = [((v4 != 0) ? v4 : v0) characterAtIndex:r25];
    if (v1 ls 1) goto label_0x45568c;
    r32 = [((v4 != 0) ? v4 : v0) substringWithRange:r25];
    r33 = [NSDictionary dictionaryWithObjects:(v29 - 0xc0) forKeys:(v29 - 0xd0) count:2];
    r34 = [[NSAttributedString alloc] initWithString:r32 attributes:r33];
    r35 = [(id)r8 appendAttributedString:r34];
    goto label_0x4556e8;

label_0x45568c: ;
    r36 = [[NSTextAttachment alloc] init];
    r37 = hook_or_fn_0x455a0c(v0, r30);
    r38 = [(id)r36 setImage:r37];
    r39 = [(id)r36 setBounds:r37];
    r40 = [NSAttributedString attributedStringWithAttachment:r36];
    r41 = [(id)r8 appendAttributedString:r40];
    goto label_0x4554cc;
    goto label_0x455960;
    goto label_0x455748;
    r42 = [[NSAttributedString alloc] initWithString:((arg0 == 0) ? @"" : arg0) attributes:r23];
    goto label_0x455974;

label_0x455748: ;

label_0x45574c: ;
    r43 = [((arg0 == 0) ? @"" : arg0) length];
    if (0 hi r43) goto label_0x45595c;
    r44 = [((arg0 == 0) ? @"" : arg0) length];
    if (0 == r44) goto label_0x4557a4;
    r45 = [((arg0 == 0) ? @"" : arg0) characterAtIndex:0];
    if (w8 < 0x1d22) goto label_0x4557b4;
    goto label_0x455750;

label_0x4557a4: ;
    goto label_0x4557b8;

label_0x4557b4: ;

label_0x4557b8: ;
    if (w8 ls 0x1d22) goto label_0x455834;
    r46 = [((arg0 == 0) ? @"" : arg0) substringWithRange:0];
    r47 = [NSDictionary dictionaryWithObjects:(v29 - 0xe0) forKeys:&local_0xf0 count:2];
    r48 = [[NSAttributedString alloc] initWithString:r46 attributes:r47];
    r49 = [(id)r8 appendAttributedString:r48];

label_0x455834: ;
    if (!0) goto label_0x455854;
    if (v0 != 0xe910) goto label_0x4558c4;
    goto label_0x45594c;

label_0x455854: ;
    if (!0) goto label_0x455954;
    r50 = [[NSTextAttachment alloc] init];
    r51 = hook_or_fn_0x455a0c(((v4 != 0) ? v4 : v0), ((v4 != 0) ? v4 : v0));
    r52 = [(id)r50 setImage:r51];
    r53 = [(id)r50 setBounds:r51];
    r54 = [NSAttributedString attributedStringWithAttachment:r50];
    r55 = [(id)r8 appendAttributedString:r54];
    goto label_0x45594c;

label_0x4558c4: ;
    if (arg3 != 3) goto label_0x455954;
    if (w9 >= 7) goto label_0x45590c;
    r56 = [(id)v6 objectForKeyedSubscript:0x751f18[(((v4 != 0) ? v4 : v0) + 0x16ef)]];
    goto label_0x455910;

label_0x45590c: ;
    r57 = [0 length];
    if (!r57) goto label_0x455938;
    r58 = hook_or_fn_0x455b30(0, ((v4 != 0) ? v4 : v0));
    if (!r57) goto label_0x455948;

label_0x455948: ;

label_0x455954: ;
    goto label_0x45574c;

label_0x455974: ;
    if ((*stack_chk_guard) != v8) goto label_0x4559d0;
    return r8;

label_0x4559d0: ;

label_0x455204: ;
label_0x4552dc: ;
label_0x455310: ;
label_0x4553a8: ;
label_0x455510: ;
label_0x4556e8: ;
label_0x455700: ;
label_0x455710: ;
label_0x45571c: ;
label_0x45573c: ;
label_0x455744: ;
label_0x455750: ;
label_0x455910: ;
label_0x455938: ;
label_0x45594c: ;
label_0x45595c: ;
label_0x455960: ;
    return (DYVal)DYVal();
}

// [0x4559d4..0x455a0c] // Refs: NSValue
DYVal hook_or_fn_0x4559d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSValue valueWithRange:arg2];
    r2 = [arg0[0x20] addObject:r1];
    return r1;
}

// [0x455a0c..0x455b30] // Refs: UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIScreen
DYVal hook_or_fn_0x455a0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v3;
    if (!arg1) goto label_0x455a40;
    goto label_0x455a54;
    r1 = [UIColor whiteColor];

label_0x455a54: ;
    r2 = [UIGraphicsImageRendererFormat defaultFormat];
    r3 = [(id)r2 setOpaque:0];
    r4 = UIScreen.mainScreen;
    r5 = [(id)r4 scale];
    r6 = [(id)r2 setScale:0];
    r7 = [[UIGraphicsImageRenderer alloc] initWithSize:r2 format:v3];
    r8 = [(id)r7 imageWithActions:&local_0x8];
    r9 = [(id)r8 imageWithRenderingMode:1];
    return r9;

label_0x455a40: ;
    return (DYVal)DYVal();
}

// [0x455b30..0x455c48] // Refs: NSCharacterSet, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x455b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0xc;
    DYVal v30, v4, v5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x455c1c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 uppercaseString];
    r6 = [(id)r5 hasPrefix:@"#"];
    if (!r6) goto label_0x455bb8;
    r7 = [(id)r5 substringFromIndex:1];
    r8 = [(id)r7 length];
    if (r8 != 6) goto label_0x455c28;
    r9 = [NSScanner scannerWithString:r7];
    r10 = [(id)r9 scanHexInt:&local_0xc];
    if (!(r10 & 1)) goto label_0x455c28;
    r11 = [UIColor colorWithRed:&local_0xc green:arg3 blue:v4 alpha:v5];
    goto label_0x455c30;
    goto label_0x455c34;
    return arg1;

label_0x455bb8: ;
label_0x455c1c: ;
label_0x455c28: ;
label_0x455c30: ;
label_0x455c34: ;
    return (DYVal)DYVal();
}

// [0x455c48..0x45627c] // Refs: UIBezierPath
DYVal hook_or_fn_0x455c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x8;
    DYVal v2, v3, v30, v4, v5, v6;
    r1 = [(id)arg1 CGContext];
    r2 = [arg0[0x20] CGColor];
    r3 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r2, v30, arg3);
    r4 = [arg0[0x20] CGColor];
    r5 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r4, v30, arg3);
    r6 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, v30, arg3);
    r7 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, v30, arg3);
    r8 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1, v30, arg3);
    if ((arg0[0x30] + -59649) hi 6) goto label_0x455f18;
    return ((0x455d18 + (0x5c23c0[(arg0[0x30] + -59649)] << 2)))(&local_0x8, 1, v30, arg3);
    r9 = DY_SDK_CALL(CGContextStrokeEllipseInRect, r1, 1, v30, arg3);
    if (!8) goto label_0x456268;

label_0x455d68: ;
    r10 = ___sincos_stret();
    r11 = DY_SDK_CALL(CGContextMoveToPoint, r1);
    r12 = DY_SDK_CALL(CGContextAddLineToPoint, r1);
    if ((8 - 1)) goto label_0x455d68;
    goto label_0x456268;
    r13 = (&local_0x8[0x10])(&local_0x8);
    r14 = DY_SDK_CALL(CGContextMoveToPoint, r1);
    r15 = DY_SDK_CALL(CGContextAddLineToPoint, r1);
    r16 = DY_SDK_CALL(CGContextAddLineToPoint, r1);
    goto label_0x456264;
    goto label_0x456138;
    r17 = (&local_0x8[0x10])(&local_0x8);

label_0x455ee4: ;
    if (0 == 24) goto label_0x456268;
    r18 = DY_SDK_CALL(CGContextMoveToPoint, r1);
    r19 = DY_SDK_CALL(CGContextAddLineToPoint, r1);
    goto label_0x455ee4;

label_0x455f18: ;
    r20 = [UIBezierPath bezierPath];
    r21 = [(id)r20 moveToPoint:v2];
    r22 = [(id)r20 addLineToPoint:v2];
    r23 = [(id)r20 addArcWithCenter:0 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r24 = [(id)r20 setLineWidth:0];
    r25 = [(id)r20 setLineCapStyle:1];
    r26 = [(id)r20 stroke];
    r27 = [UIBezierPath bezierPath];
    r28 = [(id)r27 moveToPoint:1];
    r29 = [(id)r27 addLineToPoint:1];
    r30 = [(id)r27 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r31 = [(id)r27 setLineWidth:1];
    r32 = [(id)r27 setLineCapStyle:1];
    r33 = [(id)r27 stroke];
    goto label_0x45626c;
    r34 = DY_SDK_CALL(CGContextAddArc, r20, 0, 1);
    r35 = DY_SDK_CALL(CGContextStrokePath, r20, 0, 1);

label_0x4560c8: ;
    if (0 == 24) goto label_0x45610c;
    r36 = ___sincos_stret();
    r37 = DY_SDK_CALL(CGContextMoveToPoint, r20);
    r38 = DY_SDK_CALL(CGContextAddLineToPoint, r20);
    goto label_0x4560c8;
    r39 = DY_SDK_CALL(CGContextStrokePath, r20);

label_0x456138: ;
    r40 = (&local_0x8[0x10])(&local_0x8);
    goto label_0x45626c;
    if (!3) goto label_0x4561b0;

label_0x45617c: ;
    r41 = ___sincos_stret();
    r42 = DY_SDK_CALL(CGContextMoveToPoint, r20);
    r43 = DY_SDK_CALL(CGContextAddLineToPoint, r20);
    if ((3 - 1)) goto label_0x45617c;
    r44 = DY_SDK_CALL(CGContextStrokePath, r20);
    r45 = DY_SDK_CALL(CGContextFillEllipseInRect, r20);
    goto label_0x45626c;
    r46 = DY_SDK_CALL(CGContextMoveToPoint, r20);
    r47 = DY_SDK_CALL(CGContextAddLineToPoint, r20);
    r48 = DY_SDK_CALL(CGContextMoveToPoint, r20);
    r49 = DY_SDK_CALL(CGContextAddLineToPoint, r20);
    r50 = DY_SDK_CALL(CGContextMoveToPoint, r20);
    r51 = DY_SDK_CALL(CGContextAddLineToPoint, r20);
    r52 = DY_SDK_CALL(CGContextStrokePath, r20);
    return arg1;

label_0x45610c: ;
label_0x4561b0: ;
label_0x456264: ;
label_0x456268: ;
label_0x45626c: ;
    return (DYVal)DYVal();
}

// [0x45627c..0x4563c4] // Refs: UIBezierPath
DYVal hook_or_fn_0x45627c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v4;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r5 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r6 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r7 = [(id)r1 closePath];
    r8 = [(id)r1 setLineWidth:arg2];
    r9 = [(id)r1 setLineCapStyle:1];
    r10 = [(id)r1 setLineJoinStyle:1];
    r11 = [(id)r1 stroke];
    return r1;
}

// [0x4563c4..0x456868] // Keys: DYInsWeatherCache_ | Refs: NSCharacterSet, NSDictionary, NSHTTPURLResponse, NSNumber
DYVal hook_or_fn_0x4563c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x456470;
    r3 = [(id)arg2 statusCode];
    if (arg3) goto label_0x456474;
    if ((r3 - 0xc8) hi 0x63) goto label_0x456474;
    r4 = [(id)arg1 length];
    if (!r4) goto label_0x456470;
    r5 = [(id)arg1 length];
    if (r5 hi 0x9f) goto label_0x456470;
    r6 = [[NSString alloc] initWithData:arg1 encoding:4];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x456464;
    r8 = [(id)r6 containsString:@"<html"];
    if ((r8 & 1)) goto label_0x456464;
    r9 = [(id)r6 containsString:@"Unknown"];
    if (!(r9 & 1)) goto label_0x4565a8;

label_0x456464: ;
    goto label_0x456474;

label_0x456470: ;

label_0x456474: ;
    r10 = DY_SDK_CALL(objc_sync_enter, g_data_0x890530);
    r11 = [(id)g_data_0x890530 removeObject:arg0[0x20]];
    r12 = [0 length];
    if (r12) goto label_0x4564dc;
    r13 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r12, arg0[0x20]);
    r14 = [NSNumber numberWithDouble:(d0 + 180)];
    r15 = [(id)g_data_0x890538 setObject:r14 forKeyedSubscript:arg0[0x20]];
    r16 = DY_SDK_CALL(objc_sync_exit, g_data_0x890530, r14, arg0[0x20]);
    r17 = [0 length];
    if (!r17) goto label_0x456588;
    r18 = [@"DYInsWeatherCache_" stringByAppendingString:arg0[0x20]];
    r19 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r18, arg0[0x20], arg0[0x20]);
    r20 = [NSNumber numberWithDouble:(d0 + 180)];
    r21 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r22 = NSUserDefaults.standardUserDefaults;
    r23 = [(id)r22 setObject:r21 forKey:r18];
    r24 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x456868, r21, r18);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x456744;
    return arg1;
    r25 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r26 = [((r21 == 0) ? @"" : r21) stringByTrimmingCharactersInSet:r25];
    r27 = [(id)r26 lowercaseString];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x456640;
    r29 = [(id)r27 containsString:@"雷"];
    if ((r29 & 1)) goto label_0x456634;
    r30 = [(id)r27 containsString:@"thunder"];
    if ((r30 & 1)) goto label_0x456634;
    r31 = [(id)r27 containsString:@"storm"];
    if (!(r31 & 1)) goto label_0x456650;

label_0x456634: ;
    goto label_0x456644;

label_0x456640: ;
    goto label_0x456468;

label_0x456650: ;
    r32 = [(id)r27 containsString:@"雪"];
    if ((r32 & 1)) goto label_0x456690;
    r33 = [(id)r27 containsString:@"snow"];
    if ((r33 & 1)) goto label_0x456690;
    r34 = [(id)r27 containsString:@"sleet"];
    if ((r34 & 1)) goto label_0x456690;
    r35 = [(id)r27 containsString:@"blizzard"];
    if (!(r35 & 1)) goto label_0x45669c;

label_0x456690: ;
    goto label_0x456644;

label_0x45669c: ;
    r36 = [(id)r27 containsString:@"雨"];
    if ((r36 & 1)) goto label_0x4566dc;
    r37 = [(id)r27 containsString:@"rain"];
    if ((r37 & 1)) goto label_0x4566dc;
    r38 = [(id)r27 containsString:@"drizzle"];
    if ((r38 & 1)) goto label_0x4566dc;
    r39 = [(id)r27 containsString:@"shower"];
    if (!(r39 & 1)) goto label_0x4566e8;

label_0x4566dc: ;
    goto label_0x456644;

label_0x4566e8: ;
    r40 = [(id)r27 containsString:@"雾"];
    if ((r40 & 1)) goto label_0x456738;
    r41 = [(id)r27 containsString:@"霾"];
    if ((r41 & 1)) goto label_0x456738;
    r42 = [(id)r27 containsString:@"fog"];
    if ((r42 & 1)) goto label_0x456738;
    r43 = [(id)r27 containsString:@"mist"];
    if ((r43 & 1)) goto label_0x456738;
    r44 = [(id)r27 containsString:@"haze"];
    if (!(r44 & 1)) goto label_0x456748;

label_0x456738: ;
    goto label_0x456644;

label_0x456744: ;

label_0x456748: ;
    r45 = [(id)r27 containsString:@"风"];
    if ((r45 & 1)) goto label_0x456778;
    r46 = [(id)r27 containsString:@"wind"];
    if ((r46 & 1)) goto label_0x456778;
    r47 = [(id)r27 containsString:@"gale"];
    if (!(r47 & 1)) goto label_0x456784;

label_0x456778: ;
    goto label_0x456644;

label_0x456784: ;
    r48 = [(id)r27 containsString:@"多云"];
    if ((r48 & 1)) goto label_0x4567a4;
    r49 = [(id)r27 containsString:@"partly"];
    if (!(r49 & 1)) goto label_0x4567b0;

label_0x4567a4: ;
    goto label_0x456644;

label_0x4567b0: ;
    r50 = [(id)r27 containsString:@"few cloud"];
    if ((r50 & 1)) goto label_0x456644;
    r51 = [(id)r27 containsString:@"阴"];
    if ((r51 & 1)) goto label_0x4567fc;
    r52 = [(id)r27 containsString:@"cloud"];
    if ((r52 & 1)) goto label_0x4567fc;
    r53 = [(id)r27 containsString:@"overcast"];
    if (!(r53 & 1)) goto label_0x456808;

label_0x4567fc: ;
    goto label_0x456644;

label_0x456808: ;
    r54 = [(id)r27 containsString:@"晴"];
    if (!(r54 & 1)) goto label_0x456824;
    goto label_0x456644;

label_0x456824: ;
    r55 = [(id)r27 containsString:@"clear"];
    if ((r55 & 1)) goto label_0x456644;
    r56 = [(id)r27 containsString:@"sun"];
    goto label_0x456644;
    r57 = DY_SDK_CALL(objc_sync_exit, r21, @"sun");
    goto label_0x456864;
    r58 = __Unwind_Resume(r57, @"sun");

label_0x456468: ;
label_0x4564dc: ;
label_0x456588: ;
label_0x4565a8: ;
label_0x456644: ;
label_0x456864: ;
    return (DYVal)DYVal();
}

// [0x456868..0x45686c] // GlobalBlock struct @ 0x74dd18
DYVal __global_block_invoke_0x456868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x45686c..0x456884]
DYVal hook_or_fn_0x45686c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x456884, arg2, arg3);
}

// [0x456884..0x456acc] // GlobalBlock struct @ 0x74caf8 | Refs: DIInsFloatingRepostBubbleView
DYVal __global_block_invoke_0x456884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x014f74(v30, arg1, arg2, arg3);
    r2 = hook_or_fn_0x015a80(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x35c4d0(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x01e0a0(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x01e470(r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x007810(r5, arg1, arg2, arg3);
    r7 = hook_or_fn_0x020708(r6, arg1, arg2, arg3);
    if (!(r7 & 1)) goto label_0x456aac;

label_0x4568bc: ;
    r8 = hook_or_fn_0x18d2ec();
    r9 = hook_or_fn_0x399c80(r8);
    r10 = hook_or_fn_0x4684d8(r9);
    r11 = hook_or_fn_0x41a81c(r10);
    r12 = hook_or_fn_0x3db7e4(r11);
    r13 = hook_or_fn_0x44d0c8(r12);
    if (!r13) goto label_0x4568dc;
    r14 = hook_or_fn_0x487404(r13);

label_0x4568dc: ;
    r15 = hook_or_fn_0x3e3b2c();
    r16 = hook_or_fn_0x4866cc(r15);
    r17 = [(id)g_data_0x88fdc0 allObjects];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (!r18) goto label_0x456940;

label_0x45690c: ;
    if ((*v8) == g_data_0x88f000) goto label_0x45691c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x42656c((*v8)[0], 0);
    if ((0 + 1) < r18) goto label_0x456910;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (r21) goto label_0x45690c;
    r22 = hook_or_fn_0x45edbc(r17, 0, &local_0x80, (v29 - 0xc8));
    if ((r22 & 1)) goto label_0x4569d4;
    r23 = [(id)g_data_0x890360 allObjects];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (!r24) goto label_0x4569d0;

label_0x45697c: ;
    if ((*v8) == g_data_0x890000) goto label_0x45698c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x45698c: ;
    r26 = [DIInsFloatingRepostBubbleView class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r26);
    if (!(r27 & 1)) goto label_0x4569b8;
    r28 = [v8[0] stopFloatingAnimation];
    r29 = [v8[0] setHidden:1];
    if ((0 + 1) < r24) goto label_0x456980;
    r30 = [(id)r23 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (r30) goto label_0x45697c;
    r31 = [(id)g_data_0x8903d8 allObjects];
    r32 = [(id)r31 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r32) goto label_0x456a28;

label_0x4569fc: ;
    if ((*v8) == g_data_0x890000) goto label_0x456a0c;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);
    r34 = hook_or_fn_0x44add8((*v8)[0]);
    if ((0 + 1) < r32) goto label_0x456a00;
    r35 = [(id)r31 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r35) goto label_0x4569fc;
    r36 = [(id)g_data_0x8903e0 allObjects];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r37) goto label_0x456a84;

label_0x456a54: ;
    if ((*v8) == g_data_0x890000) goto label_0x456a64;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);
    r39 = hook_or_fn_0x449cf8((*v8)[0]);
    if ((0 + 1) < r37) goto label_0x456a58;
    r40 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r40) goto label_0x456a54;
    if ((*stack_chk_guard) != (*v8)) goto label_0x456ac8;
    return hook_or_fn_0x43a910(r36, &local_0x0, &local_0x80);

label_0x456ab0: ;
    if (0 >= g_data_0x88caf8) goto label_0x4568bc;
    return ((0x891d38 + (0 << 3))[0x300])();
    goto label_0x456ab0;

label_0x456ac8: ;

label_0x456910: ;
label_0x45691c: ;
label_0x456940: ;
label_0x456980: ;
label_0x4569b8: ;
label_0x4569d0: ;
label_0x4569d4: ;
label_0x456a00: ;
label_0x456a0c: ;
label_0x456a28: ;
label_0x456a58: ;
label_0x456a64: ;
label_0x456a84: ;
label_0x456aac: ;
    return (DYVal)DYVal();
}

// [0x456acc..0x456b18] // GlobalBlock struct @ 0x74dcf8 | Refs: NSMutableDictionary, NSMutableSet
DYVal __global_block_invoke_0x456acc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSMutableSet set];
    g_data_0x890530 = r1;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x890538 = r2;
    return g_data_0x890538;
}

// [0x456b18..0x456b4c]
DYVal hook_or_fn_0x456b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x30]) goto label_0x456b34;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x20], arg2, arg3);

label_0x456b34: ;
    return hook_or_fn_0x456b4c(arg0[0x28], @"publishDate");
}

// [0x456b4c..0x456be4]
DYVal hook_or_fn_0x456b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = hook_or_fn_0x4412bc(arg1, arg1, arg2, arg3);
    if (!*0x8904f0) goto label_0x456b94;
    r2 = [*0x8904f0 removeFromSuperview];
    *0x8904f0 = /* weak */ 0;
    r3 = [(id)arg1 copy];
    r4 = hook_or_fn_0x456d0c(arg0, &local_0x0, arg2, arg3);
    return arg1;

label_0x456b94: ;
    return (DYVal)DYVal();
}

// [0x456be4..0x456d0c] // Refs: DIInsLiveInfoHUD, NSNotificationCenter, UIView
DYVal hook_or_fn_0x456be4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6;
    double d2 = 0.0;
    r1 = hook_or_fn_0x4412bc(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x456ea8(arg0[0x20], v30, arg2, arg3);
    if (!r2) goto label_0x456d00;
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, arg2, arg3);
    r5 = [(id)r2 safeAreaInsets];
    r6 = [[DIInsLiveInfoHUD alloc] initWithFrame:CGRectMake(14, 62, d2, 296)];
    r7 = [arg0[0x28] length];
    if (!r7) goto label_0x456c80;
    r8 = [(id)r6 selectTabByID:arg0[0x28]];
    r9 = [(id)r6 setAlpha:0.0];
    r10 = DY_SDK_CALL(CGAffineTransformMakeScale, r9, v30, arg0[0x28], arg3);
    r11 = [(id)r6 setTransform:&local_0x30];
    r12 = [(id)r2 addSubview:r6];
    r13 = [(id)r2 bringSubviewToFront:r6];
    *0x8904f0 = /* weak */ r6;
    r14 = NSNotificationCenter.defaultCenter;
    r15 = [(id)r14 postNotificationName:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
    r16 = [UIView animateWithDuration:0x20000 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return r2;

label_0x456c80: ;
label_0x456d00: ;
    return (DYVal)DYVal();
}

// [0x456d0c..0x456e88]
DYVal hook_or_fn_0x456d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = hook_or_fn_0x443c6c(arg1, arg1, v30, arg3);
    if (!arg0) goto label_0x456df8;
    r2 = [(id)arg0 navigationController];
    r3 = [((r2 == 0) ? arg0 : r2) parentViewController];
    if (!r3) goto label_0x456da8;
    r4 = [((r2 == 0) ? arg0 : r2) parentViewController];
    r5 = [(id)r4 presentingViewController];
    if (!r5) goto label_0x456da8;
    r6 = [((r2 == 0) ? arg0 : r2) parentViewController];

label_0x456da8: ;
    r7 = [(id)r6 presentingViewController];
    if (!r7) goto label_0x456e00;
    r8 = [(id)r6 dismissViewControllerAnimated:1 completion:&local_0x28];
    goto label_0x456e70;
    return (arg1[0x10])(arg1, 1, &local_0x28);
    goto label_0x456e78;

label_0x456e00: ;
    r9 = [(id)arg0 navigationController];
    if (!r9) goto label_0x456e3c;
    r10 = [(id)arg0 navigationController];
    r11 = [(id)r10 popToRootViewControllerAnimated:1];
    r12 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, 1);
    r13 = DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, &local_0x0);

label_0x456e70: ;
    return arg0;

label_0x456df8: ;
label_0x456e3c: ;
label_0x456e78: ;
    return (DYVal)DYVal();
}

// [0x456e88..0x456e98]
DYVal hook_or_fn_0x456e88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x456e94;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x456e94: ;
    return v0;
}

// [0x456e98..0x456ea8]
DYVal hook_or_fn_0x456e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x456ea4;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x456ea4: ;
    return v0;
}

// [0x456ea8..0x45710c] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x456ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x457078;

label_0x456f18: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x456f28;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x456f4c;
    r7 = [(*v8)[0] activationState];
    if (!r7) goto label_0x456f58;
    if ((0 + 1) < r3) goto label_0x456f1c;
    goto label_0x457060;
    r8 = [(*v8)[0] windows];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r9) goto label_0x456fdc;

label_0x456f80: ;
    if ((*v8) == (*(*v8))) goto label_0x456f90;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x456f90: ;
    r11 = [v8[0] isHidden];
    if ((r11 & 1)) goto label_0x456fc4;
    r12 = [v8[0] windowLevel];
    if (d0 != d8) goto label_0x456fc4;
    r13 = [v8[0] bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13);
    if (d0 < d9) goto label_0x456fc4;
    r15 = [v8[0] isKeyWindow];
    if ((r15 & 1)) goto label_0x4570b0;
    if ((0 + 1) < r9) goto label_0x456f84;
    r16 = [(id)r8 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r16) goto label_0x456f80;
    r17 = [(*v8)[0] windows];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r18) goto label_0x457054;

label_0x457004: ;
    if ((*v8) == (*v8)) goto label_0x457014;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = [(*v8)[0] isHidden];
    if ((r20 & 1)) goto label_0x45703c;
    r21 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x45703c;
    r22 = [(*v8)[0] bounds];
    r23 = DY_SDK_CALL(CGRectGetWidth, r22);
    if (d0 >= d9) goto label_0x4570b0;
    if ((0 + 1) < r18) goto label_0x457008;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r24) goto label_0x457004;
    goto label_0x456f48;

label_0x457060: ;
    r25 = [(id)r2 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (r25) goto label_0x456f18;
    r26 = [(id)arg0 view];
    r27 = [(id)r26 window];
    if (!r27) goto label_0x4570e0;
    goto label_0x4570bc;
    if ((*stack_chk_guard) != v8) goto label_0x457108;
    return r27;

label_0x4570e0: ;
    r28 = UIApplication.sharedApplication;
    r29 = [(id)r28 keyWindow];
    goto label_0x4570bc;

label_0x457108: ;

label_0x456f1c: ;
label_0x456f28: ;
label_0x456f48: ;
label_0x456f4c: ;
label_0x456f58: ;
label_0x456f84: ;
label_0x456fc4: ;
label_0x456fdc: ;
label_0x457008: ;
label_0x457014: ;
label_0x45703c: ;
label_0x457054: ;
label_0x457078: ;
label_0x4570b0: ;
label_0x4570bc: ;
    return (DYVal)DYVal();
}

// [0x45710c..0x457130]
DYVal hook_or_fn_0x45710c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x457130..0x457224] // Refs: NSString, UITraitCollection
DYVal hook_or_fn_0x457130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!arg0) goto label_0x45720c;
    r1 = [UITraitCollection currentTraitCollection];
    r2 = [(id)arg0 resolvedColorWithTraitCollection:r1];
    r3 = [(id)r2 getRed:(v29 - 0x28) green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if ((r3 & 1)) goto label_0x4571b0;
    r4 = [(id)r2 getWhite:&local_0x18 alpha:&local_0x20];
    if (!r4) goto label_0x4571b0;

label_0x4571b0: ;
    r5 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    goto label_0x457214;

label_0x45720c: ;
    return @"#FFFFFF";

label_0x457214: ;
    return (DYVal)DYVal();
}

// [0x457224..0x4572fc]
DYVal hook_or_fn_0x457224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x4577a4(arg0, arg1, arg2, arg3);
    if (r1 != 2) goto label_0x457250;
    goto label_0x4572ec;

label_0x457250: ;
    if (!arg0) goto label_0x4572e4;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x4572e4;
    r3 = [(id)arg0 window];
    r4 = [(id)r3 windowScene];
    if (!r4) goto label_0x4572e4;
    r5 = [(id)arg0 window];
    r6 = [(id)r5 windowScene];
    r7 = [(id)r6 traitCollection];
    r8 = [(id)r7 userInterfaceStyle];
    if (r8) goto label_0x4572ec;

label_0x4572e4: ;
    r9 = hook_or_fn_0x4578bc();
    return r9;

label_0x4572ec: ;
    return (DYVal)DYVal();
}

// [0x4572fc..0x457338] // Keys: DYInsStyleFeedDateColorMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x4572fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsStyleFeedDateColorMode"];
    return ((r2 < 4) ? r2 : 0);
}

// [0x457338..0x4573bc] // Keys: DYInsStyleFeedDateColor1Hex | Refs: NSUserDefaults, UIColor
DYVal hook_or_fn_0x457338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4, v5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsStyleFeedDateColor1Hex"];
    r3 = [UIColor colorWithRed:@"DYInsStyleFeedDateColor1Hex" green:arg3 blue:v4 alpha:v5];
    r4 = hook_or_fn_0x455b30(r2, r3, @"DYInsStyleFeedDateColor1Hex", arg3);
    return r4;
}

// [0x4573bc..0x457448] // Keys: DYInsStyleFeedDateColor2Hex | Refs: NSUserDefaults, UIColor
DYVal hook_or_fn_0x4573bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4, v5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsStyleFeedDateColor2Hex"];
    r3 = [UIColor colorWithRed:@"DYInsStyleFeedDateColor2Hex" green:arg3 blue:v4 alpha:v5];
    r4 = hook_or_fn_0x455b30(r2, r3, @"DYInsStyleFeedDateColor2Hex", arg3);
    return r4;
}

// [0x457448..0x4574a4] // Keys: DYInsStyleFeedDatePartColors | Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x457448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryForKey:@"DYInsStyleFeedDatePartColors"];
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleFeedDatePartColors", arg3);
    return ((cond != 0) ? r2 : NSDictionary0__struct);
}

// [0x4574a4..0x457528] // Keys: DYInsStyleFeedDateCustomFmt | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x4574a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsStyleFeedDateCustomFmt"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleFeedDateCustomFmt", arg3);
    if (!(r4 & 1)) goto label_0x457514;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r2 stringByTrimmingCharactersInSet:r5];
    goto label_0x457518;
    return @"";

label_0x457514: ;
label_0x457518: ;
    return (DYVal)DYVal();
}

// [0x457528..0x4577a4] // Refs: UIButton, UIColor, UIFont, UILabel
DYVal hook_or_fn_0x457528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v4;
    r1 = [UIButton buttonWithType:0];
    r2 = [(id)r1 setBackgroundColor:arg0[0x20]];
    r3 = [(id)r1 layer];
    r4 = [(id)r3 setCornerRadius:12];
    r5 = [(id)r1 layer];
    r6 = [(id)r5 setCornerCurve:(*kCACornerCurveContinuous)];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setBorderWidth:0.5];
    r9 = [arg0[0x28] CGColor];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setBorderColor:r9];
    r12 = [(id)r1 addTarget:arg0[0x30] action:v4 forControlEvents:64];
    r13 = [[UIView alloc] initWithFrame:CGRectMake(12, 11, 26, 26)];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setCornerRadius:13];
    r16 = [(id)r13 layer];
    r17 = [(id)r16 setBorderWidth:1.5];
    r18 = [UIColor colorWithWhite:arg0[0x30] alpha:v4];
    r19 = [(id)r18 CGColor];
    r20 = [(id)r13 layer];
    r21 = [(id)r20 setBorderColor:r19];
    r22 = [(id)r13 setUserInteractionEnabled:0];
    r23 = [(id)r1 addSubview:r13];
    r24 = [[UILabel alloc] initWithFrame:CGRectMake(1, 7, 26, 16)];
    r25 = [(id)r24 setTag:101];
    r26 = [(id)r24 setText:arg1];
    r27 = [UIFont systemFontOfSize:arg1 weight:v4];
    r28 = [(id)r24 setFont:r27];
    r29 = [(id)r24 setTextColor:arg0[0x38]];
    r30 = [(id)r24 setUserInteractionEnabled:0];
    r31 = [(id)r1 addSubview:r24];
    r32 = [[UILabel alloc] initWithFrame:CGRectMake(12.5, 24, 26, 15)];
    r33 = [UIFont monospacedSystemFontOfSize:r24 weight:v4];
    r34 = [(id)r32 setFont:r33];
    r35 = [(id)r32 setTextColor:arg0[0x40]];
    r36 = [(id)r32 setUserInteractionEnabled:0];
    r37 = [(id)r1 addSubview:r32];
    if (!arg2) goto label_0x457778;
    *arg2 = r13;

label_0x457778: ;
    if (!arg3) goto label_0x45778c;
    *arg3 = r32;
    return r1;

label_0x45778c: ;
    return (DYVal)DYVal();
}

// [0x4577a4..0x4578bc]
DYVal hook_or_fn_0x4577a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8, w0;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"isLightTheme", arg1, arg2, arg3);
    r2 = DY_SDK_CALL(NSSelectorFromString, @"isDarkTheme", arg1, arg2, arg3);
    r3 = [@[@"AWEUIThemeManager", @"DUXThemeManager", @"AWEThemeManager"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x457880;

label_0x4577fc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x45780c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUIThemeManager", @"DUXThemeManager", @"AWEThemeManager"]);
    if (!DY_SDK_CALL(NSClassFromString, (*v8)[0])) goto label_0x45786c;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, (*v8)[0]), r1);
    if (!(r5 & 1)) goto label_0x457844;
    r6 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r1, v2);
    goto label_0x457888;
    if (r1 != 1) goto label_0x4578b8;
    r7 = DY_SDK_CALL(objc_begin_catch, r6, r1);
    r8 = DY_SDK_CALL(objc_end_catch, r7, r1);

label_0x457844: ;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, (*v8)[0]), r2);
    if (!(r9 & 1)) goto label_0x45786c;
    r10 = objc_msgSend(DY_SDK_CALL(NSClassFromString, (*v8)[0]), r2, v2);
    goto label_0x457898;
    if (r2 != 1) goto label_0x4578b8;
    r11 = DY_SDK_CALL(objc_begin_catch, r10, r2);
    r12 = DY_SDK_CALL(objc_end_catch, r11, r2);
    if ((0 + 1) < r3) goto label_0x457800;
    r13 = [@[@"AWEUIThemeManager", @"DUXThemeManager", @"AWEThemeManager"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x4577fc;

label_0x457880: ;
    goto label_0x4578a4;

label_0x457888: ;
    goto label_0x4578a4;

label_0x457898: ;
    if ((*stack_chk_guard) != 1) goto label_0x4578b4;
    return ((w0 == 0) ? 1 : (1 + 1));

label_0x4578b4: ;

label_0x4578b8: ;
    r14 = __Unwind_Resume();

label_0x457800: ;
label_0x45780c: ;
label_0x45786c: ;
label_0x4578a4: ;
    return (DYVal)DYVal();
}

// [0x4578bc..0x4579b8] // Refs: UIApplication, UIScreen, UIWindowScene
DYVal hook_or_fn_0x4578bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x457968;

label_0x45790c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x45791c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x457954;
    r7 = [(*v8)[0] activationState];
    if (r7) goto label_0x457954;
    r8 = [(*v8)[0] traitCollection];
    r9 = [(id)r8 userInterfaceStyle];
    if (r9) goto label_0x457998;
    if ((0 + 1) < r3) goto label_0x457910;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x45790c;
    r11 = UIScreen.mainScreen;
    r12 = [(id)r11 traitCollection];
    r13 = [(id)r12 userInterfaceStyle];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4579b4;
    return (r13 == 2);

label_0x4579b4: ;

label_0x457910: ;
label_0x45791c: ;
label_0x457954: ;
label_0x457968: ;
label_0x457998: ;
    return (DYVal)DYVal();
}

// [0x458300..0x458398] // Refs: NSThread, NSUserDefaults
DYVal hook_or_fn_0x458300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    return (g_data_0x890510)(arg0, arg1, arg2, arg3);
    r1 = NSUserDefaults.standardUserDefaults;
    if (arg0 == r1) goto label_0x458344;
    goto label_0x458388;

label_0x458344: ;
    r2 = hook_or_fn_0x45baec(arg3);
    if (!r2) goto label_0x458388;
    r3 = hook_or_fn_0x45bbe0(arg3, arg2);
    if ((g_data_0x88bf0f & 1)) goto label_0x458388;
    r4 = [NSThread isMainThread];
    if (!r4) goto label_0x458378;
    r5 = DYins_HookGate_FlushDeferredModules(r4, arg2);
    goto label_0x458388;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x45bcb0);
    return arg2;

label_0x458378: ;
label_0x458388: ;
    return (DYVal)DYVal();
}

// [0x458398..0x458418]
DYVal hook_or_fn_0x458398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0xc;
    DYVal v0;

label_0x4583b0: ;
    if (!v0) goto label_0x458410;
    r1 = DY_SDK_CALL(class_copyMethodList, v0, &local_0xc);
    if (0 >= 0) goto label_0x4583d8;
    r2 = DY_SDK_CALL(method_getName, r1[0], &local_0xc);
    if (r2 != arg1) goto label_0x4583c0;
    goto label_0x4583e4;
    r3 = DY_SDK_CALL(free, r1, &local_0xc);
    r4 = DY_SDK_CALL(class_getSuperclass, v0, &local_0xc);
    goto label_0x4583b0;
    if (arg0 == v0) goto label_0x458404;
    r5 = DY_SDK_CALL(method_getImplementation, r1[0], &local_0xc);
    *arg3 = r5;
    r6 = DY_SDK_CALL(method_getTypeEncoding, r1[0], &local_0xc);
    DY_SDK_CALL(class_addMethod, arg0, arg1, arg2, r6);
    goto label_0x45840c;
    DY_SDK_CALL(method_setImplementation, arg0, arg2, arg2, r6);
    *arg3 = arg0;
    r7 = DY_SDK_CALL(free, r1, arg2, arg2, r6);

label_0x458410: ;
    return v0;

label_0x4583c0: ;
label_0x4583d8: ;
label_0x4583e4: ;
label_0x458404: ;
label_0x45840c: ;
    return (DYVal)DYVal();
}

// [0x458418..0x458480] // Refs: NSUserDefaults
DYVal hook_or_fn_0x458418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    return (g_data_0x890518)(arg0, arg1, arg2, arg3);
    r1 = NSUserDefaults.standardUserDefaults;
    if (arg0 == r1) goto label_0x45845c;
    goto label_0x458474;

label_0x45845c: ;
    r2 = hook_or_fn_0x45baec(arg2);
    if (!r2) goto label_0x458474;
    r3 = hook_or_fn_0x45bbe0(arg2, 0);

label_0x458474: ;
    return arg2;
}

// [0x458480..0x4584fc] // Refs: NSNotificationCenter, NSOperationQueue
DYVal hook_or_fn_0x458480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    if (!(g_data_0x88bcc9 & 1)) goto label_0x458490;
    return arg0;

label_0x458490: ;
    *(v8 + 0xcc9) = 1;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [NSOperationQueue mainQueue];
    r3 = [(id)r1 addObserverForName:(*UIApplicationDidBecomeActiveNotification) object:0 queue:r2 usingBlock:__global_block_0x45b944];
    return r1;
}

// [0x4584fc..0x458548]
DYVal hook_or_fn_0x4584fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890560 != -1) goto label_0x458530;

label_0x458518: ;
    return g_data_0x890558;

label_0x458530: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x890560, __global_block_0x45b7c0);
    goto label_0x458518;
    return (DYVal)DYVal();
}

// [0x458548..0x458560] // Keys: DYInsStyleDoubleTapLeft
DYVal hook_or_fn_0x458548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsStyleDoubleTapLeft", @"双击左侧区域", arg0[0x20], arg3);
}

// [0x458560..0x458578] // Keys: DYInsStyleDoubleTapRight
DYVal hook_or_fn_0x458560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsStyleDoubleTapRight", @"双击右侧区域", arg0[0x20], arg3);
}

// [0x458578..0x458590] // Keys: DYInsStyleDoubleTapTop
DYVal hook_or_fn_0x458578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsStyleDoubleTapTop", @"双击上方区域", arg0[0x20], arg3);
}

// [0x458590..0x4585a8] // Keys: DYInsStyleDoubleTapBottom
DYVal hook_or_fn_0x458590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsStyleDoubleTapBottom", @"双击下方区域", arg0[0x20], arg3);
}

// [0x4585a8..0x458634] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4585a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:arg0[0x20]];
    if (r2) goto label_0x4585f4;
    r3 = [(id)r1 setInteger:arg0[0x38] forKey:arg0[0x20]];

label_0x4585f4: ;
    r4 = hook_or_fn_0x4c37e0(arg0[0x30]);
    r5 = DKSettingsAttachOnChangeBlock(r4, __global_block_0x458634, arg0[0x30]);
    return r4;
}

// [0x458634..0x458638] // GlobalBlock struct @ 0x74d1c8
DYVal __global_block_invoke_0x458634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x458638..0x45864c] // GlobalBlock struct @ 0x74dc58 | Keys: DYInsStyleHideRightMore
DYVal __global_block_invoke_0x458638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHideRightMore", @"隐藏更多按钮", arg2, arg3);
}

// [0x45864c..0x458690]
DYVal hook_or_fn_0x45864c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(arg0, arg1, 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458690, 0, arg3);
    return r1;
}

// [0x458690..0x458694] // GlobalBlock struct @ 0x74de78
DYVal __global_block_invoke_0x458690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x458694..0x4586a8] // GlobalBlock struct @ 0x74dc38 | Keys: DYInsStyleHideRightFavorite
DYVal __global_block_invoke_0x458694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHideRightFavorite", @"隐藏收藏按钮", arg2, arg3);
}

// [0x4586a8..0x4586bc] // GlobalBlock struct @ 0x74dc18 | Keys: DYInsStyleHideRightShare
DYVal __global_block_invoke_0x4586a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHideRightShare", @"隐藏分享按钮", arg2, arg3);
}

// [0x4586bc..0x4586d0] // GlobalBlock struct @ 0x74dbf8 | Keys: DYInsStyleHideRightRepost
DYVal __global_block_invoke_0x4586bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHideRightRepost", @"隐藏转发按钮", arg2, arg3);
}

// [0x4586d0..0x4586e4] // GlobalBlock struct @ 0x74dbd8 | Keys: DYInsStyleHideRightComment
DYVal __global_block_invoke_0x4586d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHideRightComment", @"隐藏评论按钮", arg2, arg3);
}

// [0x4586e4..0x4586f8] // GlobalBlock struct @ 0x74dbb8 | Keys: DYInsStyleHideRightLike
DYVal __global_block_invoke_0x4586e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHideRightLike", @"隐藏点赞按钮", arg2, arg3);
}

// [0x4586f8..0x458748] // GlobalBlock struct @ 0x74db78 | Keys: DYInsStyleChatHideInputPlus
DYVal __global_block_invoke_0x4586f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45864c(@"DYInsStyleChatHideInputPlus", @"隐藏输入框加号按钮", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458748, arg2, arg3);
    return r1;
}

// [0x458748..0x45875c] // GlobalBlock struct @ 0x74db98
DYVal __global_block_invoke_0x458748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4e4ed8(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x45686c(r1, arg1, arg2, arg3);
}

// [0x45875c..0x4587ac] // GlobalBlock struct @ 0x74db38 | Keys: DYInsStyleChatHideInputEmoji
DYVal __global_block_invoke_0x45875c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45864c(@"DYInsStyleChatHideInputEmoji", @"隐藏输入框表情按钮", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4587ac, arg2, arg3);
    return r1;
}

// [0x4587ac..0x4587c0] // GlobalBlock struct @ 0x74db58
DYVal __global_block_invoke_0x4587ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4e4ed8(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x45686c(r1, arg1, arg2, arg3);
}

// [0x4587c0..0x458810] // GlobalBlock struct @ 0x74daf8 | Keys: DYInsStyleChatHideInputVoice
DYVal __global_block_invoke_0x4587c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45864c(@"DYInsStyleChatHideInputVoice", @"隐藏输入框语音按钮", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458810, arg2, arg3);
    return r1;
}

// [0x458810..0x458824] // GlobalBlock struct @ 0x74db18
DYVal __global_block_invoke_0x458810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4e4ed8(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x45686c(r1, arg1, arg2, arg3);
}

// [0x458824..0x4588b8] // GlobalBlock struct @ 0x74da28 | Keys: DYInsStyleTopBarReelsTitle | Refs: NSString
DYVal __global_block_invoke_0x458824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4588b8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x458964(r1, arg1, arg2, arg3);
    r3 = [NSString stringWithFormat:@"%@ / %@"];
    r4 = hook_or_fn_0x4c2740(@"DYInsStyleTopBarReelsTitle", @"Ins顶栏重命名", r3, __global_block_0x458a10);
    return r4;
}

// [0x4588b8..0x458964] // Keys: DYInsStyleTopBarReelsTitle | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x4588b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsStyleTopBarReelsTitle"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleTopBarReelsTitle", arg3);
    if (!(r4 & 1)) goto label_0x45893c;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r2 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x458948;
    goto label_0x458950;

label_0x45893c: ;
    goto label_0x458954;

label_0x458948: ;

label_0x458950: ;
    return @"Reels";

label_0x458954: ;
    return (DYVal)DYVal();
}

// [0x458964..0x458a10] // Keys: DYInsStyleTopBarFriendsTitle | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x458964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsStyleTopBarFriendsTitle"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleTopBarFriendsTitle", arg3);
    if (!(r4 & 1)) goto label_0x4589e8;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r2 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x4589f4;
    goto label_0x4589fc;

label_0x4589e8: ;
    goto label_0x458a00;

label_0x4589f4: ;

label_0x4589fc: ;
    return @"好友";

label_0x458a00: ;
    return (DYVal)DYVal();
}

// [0x458a10..0x458b18] // GlobalBlock struct @ 0x74da48 | Refs: UIAlertAction, UIAlertController
DYVal __global_block_invoke_0x458a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = [UIAlertController alertControllerWithTitle:@"Ins顶栏重命名" message:@"分别自定义顶栏「Reels」与「好友」文字，留空恢复默认" preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x458dbc];
    r3 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x458d4c];
    r4 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r5 = [(id)r1 addAction:r4];
    r6 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r7 = [(id)r1 addAction:r6];
    if (!arg2) goto label_0x458afc;
    r8 = [(id)arg2 presentViewController:r1 animated:1 completion:0];
    return arg2;

label_0x458afc: ;
    return (DYVal)DYVal();
}

// [0x458b18..0x458d4c] // Keys: DYInsStyleTopBarFriendsTitle, DYInsStyleTopBarReelsTitle | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x458b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 objectAtIndexedSubscript:0];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [arg0[0x20] textFields];
    r7 = [(id)r6 objectAtIndexedSubscript:1];
    r8 = [(id)r7 text];
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [(id)r8 stringByTrimmingCharactersInSet:r9];
    r11 = [((r5 == 0) ? @"" : r5) length];
    if (r11 < 17) goto label_0x458c4c;
    r12 = [((r5 == 0) ? @"" : r5) substringToIndex:16];
    r13 = [((r10 == 0) ? @"" : r10) length];
    if (r13 < 17) goto label_0x458c74;
    r14 = [((r10 == 0) ? @"" : r10) substringToIndex:16];

label_0x458c74: ;
    r15 = NSUserDefaults.standardUserDefaults;
    r16 = [(id)r15 setObject:r12 forKey:@"DYInsStyleTopBarReelsTitle"];
    r17 = NSUserDefaults.standardUserDefaults;
    r18 = [(id)r17 setObject:r14 forKey:@"DYInsStyleTopBarFriendsTitle"];
    r19 = NSUserDefaults.standardUserDefaults;
    r20 = [(id)r19 synchronize];
    r21 = hook_or_fn_0x4588b8(r19, r14, @"DYInsStyleTopBarFriendsTitle");
    r22 = hook_or_fn_0x458964(r21, r14, @"DYInsStyleTopBarFriendsTitle");
    r23 = [NSString stringWithFormat:@"%@ / %@"];
    r24 = [arg0[0x28] setDetail:r23];
    r25 = hook_or_fn_0x4b5278(r21, r23, @"DYInsStyleTopBarFriendsTitle");
    r26 = hook_or_fn_0x45686c(r25, r23, @"DYInsStyleTopBarFriendsTitle");
    return r12;

label_0x458c4c: ;
    return (DYVal)DYVal();
}

// [0x458d4c..0x458dbc] // GlobalBlock struct @ 0x74daa8 | Keys: DYInsStyleTopBarFriendsTitle | Refs: NSUserDefaults
DYVal __global_block_invoke_0x458d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setPlaceholder:@"好友 自定义文字（默认 好友）"];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:@"DYInsStyleTopBarFriendsTitle"];
    r4 = [(id)arg1 setText:((r3 == 0) ? @"" : r3)];
    r5 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x458dbc..0x458e2c] // GlobalBlock struct @ 0x74da88 | Keys: DYInsStyleTopBarReelsTitle | Refs: NSUserDefaults
DYVal __global_block_invoke_0x458dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setPlaceholder:@"Reels 自定义文字（默认 Reels）"];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:@"DYInsStyleTopBarReelsTitle"];
    r4 = [(id)arg1 setText:((r3 == 0) ? @"" : r3)];
    r5 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x458e2c..0x458e84] // GlobalBlock struct @ 0x74d9e8 | Keys: DYInsTopBarHideIndicator
DYVal __global_block_invoke_0x458e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsTopBarHideIndicator", @"隐藏顶部频道指示线", @"隐藏顶部频道名称下方的白色横线指示条。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458e84, @"隐藏顶部频道名称下方的白色横线指示条。", arg3);
    return r1;
}

// [0x458e84..0x458e88] // GlobalBlock struct @ 0x74da08
DYVal __global_block_invoke_0x458e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
}

// [0x458e88..0x458ee0] // GlobalBlock struct @ 0x74d9a8 | Keys: DYInsTopBarGlassStyle
DYVal __global_block_invoke_0x458e88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsTopBarGlassStyle", @"顶栏液态容器外观", @[@"标准液态", @"清透液态", @"深色液态", @"浅色液态"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458ee0, @[@"标准液态", @"清透液态", @"深色液态", @"浅色液态"], arg3);
    return r1;
}

// [0x458ee0..0x458ee4] // GlobalBlock struct @ 0x74d9c8
DYVal __global_block_invoke_0x458ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
}

// [0x458ee4..0x458f38] // GlobalBlock struct @ 0x74d968 | Keys: DYInsTopBarSideButtonsGlass
DYVal __global_block_invoke_0x458ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsTopBarSideButtonsGlass", @"顶栏侧边栏与搜索液态容器", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458f38, 0, arg3);
    return r1;
}

// [0x458f38..0x458f4c] // GlobalBlock struct @ 0x74d988
DYVal __global_block_invoke_0x458f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x458f4c..0x458fa0] // GlobalBlock struct @ 0x74d928 | Keys: DYInsTopBarChannelGlass
DYVal __global_block_invoke_0x458f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsTopBarChannelGlass", @"顶部频道液态容器", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x458fa0, 0, arg3);
    return r1;
}

// [0x458fa0..0x458fb4] // GlobalBlock struct @ 0x74d948
DYVal __global_block_invoke_0x458fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x458fb4..0x459008] // GlobalBlock struct @ 0x74d8e8 | Keys: DYInsStyleTopBarHidePlus
DYVal __global_block_invoke_0x458fb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleTopBarHidePlus", @"隐藏Ins顶栏「+」按钮", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459008, 0, arg3);
    return r1;
}

// [0x459008..0x45900c] // GlobalBlock struct @ 0x74d908
DYVal __global_block_invoke_0x459008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
}

// [0x45900c..0x459060] // GlobalBlock struct @ 0x74d8a8 | Keys: DYInsStyleTopBarAlwaysVisible
DYVal __global_block_invoke_0x45900c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleTopBarAlwaysVisible", @"Ins播放页顶部常显", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459060, 0, arg3);
    return r1;
}

// [0x459060..0x459084] // GlobalBlock struct @ 0x74d8c8
DYVal __global_block_invoke_0x459060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x459084(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x45907c;
    return hook_or_fn_0x3e642c(0, arg1, arg2, arg3);

label_0x45907c: ;
    return v0;
}

// [0x459084..0x4590c8] // Keys: DYInsStyleTopBarAlwaysVisible | Refs: NSUserDefaults
DYVal hook_or_fn_0x459084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x4590c8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4590c0;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsStyleTopBarAlwaysVisible"];

label_0x4590c0: ;
    return v0;
}

// [0x4590c8..0x4590f0] // Keys: DYInsStyleTopBar
DYVal hook_or_fn_0x4590c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4590e8;
    return hook_or_fn_0x4509e8(@"DYInsStyleTopBar", arg1, arg2, arg3);

label_0x4590e8: ;
    return v0;
}

// [0x4590f0..0x459150] // GlobalBlock struct @ 0x74d868 | Keys: DYInsStyleTopBar
DYVal __global_block_invoke_0x4590f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x459150(@"DYInsStyleTopBar", @"Ins播放顶部风格", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459194, arg2, arg3);
    r3 = hook_or_fn_0x4c31b0(r2, __global_block_0x459194, arg2, arg3);
    return r1;
}

// [0x459150..0x459194]
DYVal hook_or_fn_0x459150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(arg0, arg1, 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459198, 0, arg3);
    return r1;
}

// [0x459194..0x459198] // GlobalBlock struct @ 0x74d888
DYVal __global_block_invoke_0x459194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x459198..0x45919c] // GlobalBlock struct @ 0x74de58
DYVal __global_block_invoke_0x459198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x45919c..0x4591b0] // GlobalBlock struct @ 0x74d848 | Keys: DYInsStyleStoryRing
DYVal __global_block_invoke_0x45919c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleStoryRing", @"Ins头像光圈", arg2, arg3);
}

// [0x4591b0..0x4591fc] // GlobalBlock struct @ 0x74d828 | Keys: DYInsStyleRepostCount
DYVal __global_block_invoke_0x4591b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x459150(@"DYInsStyleRepostCount", @"显示Ins转发数量", arg2, arg3);
    r2 = hook_or_fn_0x4c3048(r1, @"关于「转发数量」说明", @"提示：该数量并非真实转发数据。抖音官方接口不提供作品转发数，当前显示数值为插件本地估算值，仅作仿 Ins 视觉展示参考。\n\n计算方式：\n1. 点赞数 < 30 且分享数 < 5 时显示 0；\n2. 其余作品按作品 ID（FNV-1a 哈希）生成固定系数，保证同一作品每次一致；\n3. 按「点赞数 × 1.2%~3.0%（权重 28%）」与「分享数 × 20%~38%（权重 72%）」加权估算，且上限不超过分享数的 58% 与点赞数的 35%；\n4. 本人点击转发后，数量在该估算值基础上 +1，撤销后恢复。", arg3);
    return r1;
}

// [0x4591fc..0x459254] // GlobalBlock struct @ 0x74d7e8 | Keys: DYInsStyleRepostTapAction
DYVal __global_block_invoke_0x4591fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleRepostTapAction", @"Ins转发触发效果", @[@"仅转发动效", @"触发抖音推荐视频", @"触发抖音原生转发"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459254, @[@"仅转发动效", @"触发抖音推荐视频", @"触发抖音原生转发"], arg3);
    return r1;
}

// [0x459254..0x459258] // GlobalBlock struct @ 0x74d808
DYVal __global_block_invoke_0x459254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x459258..0x45926c] // GlobalBlock struct @ 0x74d7c8 | Keys: DYInsStyleHideNativeLikeFX
DYVal __global_block_invoke_0x459258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleHideNativeLikeFX", @"开启Ins点赞动效", arg2, arg3);
}

// [0x45926c..0x459280] // GlobalBlock struct @ 0x74d7a8 | Keys: DYInsStylePlaybackToggle
DYVal __global_block_invoke_0x45926c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStylePlaybackToggle", @"Ins 液态暂停与声音开关", arg2, arg3);
}

// [0x459280..0x459294] // GlobalBlock struct @ 0x74d788 | Keys: DYInsConfirmFavorite
DYVal __global_block_invoke_0x459280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsConfirmFavorite", @"收藏二次确认", 0, arg3);
}

// [0x459294..0x4592a8] // GlobalBlock struct @ 0x74d768 | Keys: DYInsConfirmLike
DYVal __global_block_invoke_0x459294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsConfirmLike", @"点赞二次确认", 0, arg3);
}

// [0x4592a8..0x4592bc] // GlobalBlock struct @ 0x74d748 | Keys: DYInsConfirmFollow
DYVal __global_block_invoke_0x4592a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsConfirmFollow", @"关注二次确认", 0, arg3);
}

// [0x4592bc..0x459314] // GlobalBlock struct @ 0x74d708 | Keys: DYInsStyleDoubleTapZoneEnabled
DYVal __global_block_invoke_0x4592bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleDoubleTapZoneEnabled", @"屏幕区域双击模式", @[@"关闭", @"左右分屏", @"上下分屏"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459314, @[@"关闭", @"左右分屏", @"上下分屏"], arg3);
    return r1;
}

// [0x459314..0x459318] // GlobalBlock struct @ 0x74d728
DYVal __global_block_invoke_0x459314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x459318..0x459370] // GlobalBlock struct @ 0x74d6c8 | Keys: DYInsStyleInfoLiveAdjust
DYVal __global_block_invoke_0x459318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsStyleInfoLiveAdjust", @"播放页控件实时调节", @"8 项整合调节", __global_block_0x459370);
    r2 = hook_or_fn_0x4c30b8(r1, @"播放页控件实时调节", @"8 项整合调节", __global_block_0x459370);
    return r1;
}

// [0x459370..0x45937c] // GlobalBlock struct @ 0x74d6e8
DYVal __global_block_invoke_0x459370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x456b4c(arg2, 0, arg2, arg3);
}

// [0x45937c..0x4593d4] // GlobalBlock struct @ 0x74d688 | Keys: DYInsStyleRightStackAdjust
DYVal __global_block_invoke_0x45937c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsStyleRightStackAdjust", @"右侧按钮位置、缩放与透明度", @"实时调节", __global_block_0x4593d4);
    r2 = hook_or_fn_0x4c30b8(r1, @"右侧按钮位置、缩放与透明度", @"实时调节", __global_block_0x4593d4);
    return r1;
}

// [0x4593d4..0x4593dc] // GlobalBlock struct @ 0x74d6a8
DYVal __global_block_invoke_0x4593d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4593dc(arg2, arg1, arg2, arg3);
}

// [0x4593dc..0x459450]
DYVal hook_or_fn_0x4593dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = hook_or_fn_0x4412bc(arg0, arg1, arg2, arg3);
    if (!*0x8904e0) goto label_0x459420;
    r2 = [*0x8904e0 removeFromSuperview];
    *0x8904e0 = /* weak */ 0;
    r3 = hook_or_fn_0x456d0c(arg0, &local_0x8, arg2, arg3);
    return arg0;

label_0x459420: ;
    return (DYVal)DYVal();
}

// [0x459450..0x459560] // Refs: DIInsLiveRightStackHUD, NSNotificationCenter, UIView
DYVal hook_or_fn_0x459450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6;
    double d2 = 0.0;
    r1 = hook_or_fn_0x4412bc(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x456ea8(arg0[0x20], v30, arg2, arg3);
    if (!r2) goto label_0x459554;
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, arg2, arg3);
    r5 = [(id)r2 safeAreaInsets];
    r6 = [[DIInsLiveRightStackHUD alloc] initWithFrame:CGRectMake(14, 68, d2, 238)];
    r7 = [(id)r6 setAlpha:0.0];
    r8 = DY_SDK_CALL(CGAffineTransformMakeScale, r7, v30, arg2, arg3);
    r9 = [(id)r6 setTransform:&local_0x30];
    r10 = [(id)r2 addSubview:r6];
    r11 = [(id)r2 bringSubviewToFront:r6];
    *0x8904e0 = /* weak */ r6;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 postNotificationName:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
    r14 = [UIView animateWithDuration:0x20000 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return r2;

label_0x459554: ;
    return (DYVal)DYVal();
}

// [0x459560..0x459584]
DYVal hook_or_fn_0x459560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x459584..0x4595e4] // GlobalBlock struct @ 0x74d608 | Keys: DYInsStyleRightStackSpacing
DYVal __global_block_invoke_0x459584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsStyleRightStackSpacing", @"Ins 右侧控件间距与位置", @"", __global_block_0x459658);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x4595e4, @"", __global_block_0x459658);
    return r1;
}

// [0x4595e4..0x459658] // GlobalBlock struct @ 0x74d668 | Refs: NSString
DYVal __global_block_invoke_0x4595e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v19;
    r1 = hook_or_fn_0x44dc74(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x44d008(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x44d038(r2, arg1, arg2, arg3);
    if (v19 == 4) goto label_0x459644;
    r4 = [NSString stringWithFormat:@"间距%ld X%+ld Y%+ld"];
    goto label_0x45964c;

label_0x459644: ;

label_0x45964c: ;
    return v0;
}

// [0x459658..0x4596cc] // GlobalBlock struct @ 0x74d628
DYVal __global_block_invoke_0x459658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = hook_or_fn_0x4412bc(arg2, arg1, arg2, arg3);
    if (!*0x8904e8) goto label_0x45969c;
    r2 = [*0x8904e8 removeFromSuperview];
    *0x8904e8 = /* weak */ 0;
    r3 = hook_or_fn_0x456d0c(arg2, &local_0x8, arg2, arg3);
    return arg2;

label_0x45969c: ;
    return (DYVal)DYVal();
}

// [0x4596cc..0x4597dc] // Refs: DIInsLiveRightSpacingHUD, NSNotificationCenter, UIView
DYVal hook_or_fn_0x4596cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6;
    double d2 = 0.0;
    r1 = hook_or_fn_0x4412bc(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x456ea8(arg0[0x20], v30, arg2, arg3);
    if (!r2) goto label_0x4597d0;
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, arg2, arg3);
    r5 = [(id)r2 safeAreaInsets];
    r6 = [[DIInsLiveRightSpacingHUD alloc] initWithFrame:CGRectMake(14, 68, d2, 192)];
    r7 = [(id)r6 setAlpha:0.0];
    r8 = DY_SDK_CALL(CGAffineTransformMakeScale, r7, v30, arg2, arg3);
    r9 = [(id)r6 setTransform:&local_0x30];
    r10 = [(id)r2 addSubview:r6];
    r11 = [(id)r2 bringSubviewToFront:r6];
    *0x8904e8 = /* weak */ r6;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 postNotificationName:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
    r14 = [UIView animateWithDuration:0x20000 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return r2;

label_0x4597d0: ;
    return (DYVal)DYVal();
}

// [0x4597dc..0x459800]
DYVal hook_or_fn_0x4597dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x459800..0x459868] // GlobalBlock struct @ 0x74d5c8 | Keys: DYInsStyleRightBottomMusicMode
DYVal __global_block_invoke_0x459800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleRightBottomMusicMode", @"Ins右侧更多图标", @[@"更多", @"方形音频", @"圆形唱片", @"交替显示"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459868, @[@"更多", @"方形音频", @"圆形唱片", @"交替显示"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x459868, @[@"更多", @"方形音频", @"圆形唱片", @"交替显示"], arg3);
    return r1;
}

// [0x459868..0x45986c] // GlobalBlock struct @ 0x74d5e8
DYVal __global_block_invoke_0x459868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x45986c..0x4598c4] // GlobalBlock struct @ 0x74d588 | Keys: DYInsStyleHomeDefaultSound
DYVal __global_block_invoke_0x45986c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleHomeDefaultSound", @"Ins首页视频声音", @[@"静音", @"有声播放"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4598c4, @[@"静音", @"有声播放"], arg3);
    return r1;
}

// [0x4598c4..0x4598c8] // GlobalBlock struct @ 0x74d5a8
DYVal __global_block_invoke_0x4598c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x4598c8..0x4598dc] // GlobalBlock struct @ 0x74d568 | Keys: DYInsStyleFeedHideRecommendTag
DYVal __global_block_invoke_0x4598c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleFeedHideRecommendTag", @"隐藏点赞推荐提示", arg2, arg3);
}

// [0x4598dc..0x4598f0] // GlobalBlock struct @ 0x74d548 | Keys: DYInsStyleFeedShowCity
DYVal __global_block_invoke_0x4598dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleFeedShowCity", @"属地显示具体城市（省 市）", arg2, arg3);
}

// [0x4598f0..0x459944] // GlobalBlock struct @ 0x74d508 | Keys: DYInsStyleFeedShowIP
DYVal __global_block_invoke_0x4598f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleFeedShowIP", @"关注右侧附加显示 IP 属地", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459944, 0, arg3);
    return r1;
}

// [0x459944..0x459958] // GlobalBlock struct @ 0x74d528
DYVal __global_block_invoke_0x459944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x459958..0x4599b0] // GlobalBlock struct @ 0x74d4c8 | Keys: DYInsStyleFeedDatePosition
DYVal __global_block_invoke_0x459958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleFeedDatePosition", @"时间与属地显示位置", @[@"关注按钮右侧", @"文案下方"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4599b0, @[@"关注按钮右侧", @"文案下方"], arg3);
    return r1;
}

// [0x4599b0..0x4599b4] // GlobalBlock struct @ 0x74d4e8
DYVal __global_block_invoke_0x4599b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x4599b4..0x459a10] // GlobalBlock struct @ 0x74d458 | Keys: DYInsStyleFeedDateCustomFmt
DYVal __global_block_invoke_0x4599b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4574a4(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    r3 = hook_or_fn_0x4c2740(@"DYInsStyleFeedDateCustomFmt", @"时间与属地", ((r2 == 0) ? @"yyyy-MM-dd HH:mm" : r1), __global_block_0x459a10);
    return r3;
}

// [0x459a10..0x459a90] // GlobalBlock struct @ 0x74d478 | Refs: DIDateFormatEditorViewController
DYVal __global_block_invoke_0x459a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = [DIDateFormatEditorViewController new];
    r2 = [(id)r1 setModalPresentationStyle:0];
    r3 = [(id)r1 setOnSave:&local_0x8];
    if (!arg2) goto label_0x459a78;
    r4 = [(id)arg2 presentViewController:r1 animated:1 completion:0];
    return arg1;

label_0x459a78: ;
    return (DYVal)DYVal();
}

// [0x459a90..0x459b1c] // Keys: DYInsStyleFeedDateCustomFmt | Refs: NSUserDefaults
DYVal hook_or_fn_0x459a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:((arg1 == 0) ? @"" : arg1) forKey:@"DYInsStyleFeedDateCustomFmt"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 synchronize];
    r5 = [(id)arg1 length];
    r6 = [arg0[0x20] setDetail:((r5 == 0) ? @"yyyy-MM-dd HH:mm" : arg1)];
    r7 = hook_or_fn_0x4b5278(arg1, arg1, ((r5 == 0) ? @"yyyy-MM-dd HH:mm" : arg1), @"DYInsStyleFeedDateCustomFmt");
    return hook_or_fn_0x45686c(r7, arg1, ((r5 == 0) ? @"yyyy-MM-dd HH:mm" : arg1), @"DYInsStyleFeedDateCustomFmt");
}

// [0x459b1c..0x459b74] // GlobalBlock struct @ 0x74d418 | Keys: DYInsStyleFeedDateMode
DYVal __global_block_invoke_0x459b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleFeedDateMode", @"发布时间显示格式", @[@"相对时间", @"年-月-日", @"年-月-日 时:分", @"年-月-日 时:分:秒", @"仅 时:分:秒", @"相对时间 + 时:分", @"仅显示属地"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459b74, @[@"相对时间", @"年-月-日", @"年-月-日 时:分", @"年-月-日 时:分:秒", @"仅 时:分:秒", @"相对时间 + 时:分", @"仅显示属地"], arg3);
    return r1;
}

// [0x459b74..0x459b78] // GlobalBlock struct @ 0x74d438
DYVal __global_block_invoke_0x459b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x459b78..0x459bcc] // GlobalBlock struct @ 0x74d3d8 | Keys: DYInsStyleFeedDateNextToFollow
DYVal __global_block_invoke_0x459b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleFeedDateNextToFollow", @"时间属地及位置", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459bcc, 0, arg3);
    return r1;
}

// [0x459bcc..0x459be0] // GlobalBlock struct @ 0x74d3f8
DYVal __global_block_invoke_0x459bcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x459be0..0x459c44] // GlobalBlock struct @ 0x74d398 | Keys: DYInsStyleFeedNoticeSimplify
DYVal __global_block_invoke_0x459be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleFeedNoticeSimplify", @"简化视频提示声明", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459c44, 0, arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x459c44, 0, arg3);
    return r1;
}

// [0x459c44..0x459c58] // GlobalBlock struct @ 0x74d3b8
DYVal __global_block_invoke_0x459c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x487404(r1, arg1, arg2, arg3);
}

// [0x459c58..0x459ca0] // GlobalBlock struct @ 0x74d378 | Keys: DYInsStyleFeedNoticeUnderAuthor
DYVal __global_block_invoke_0x459c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45864c(@"DYInsStyleFeedNoticeUnderAuthor", @"AI提示与作者声明移至昵称下方", arg2, arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"AI提示与作者声明移至昵称下方", arg2, arg3);
    return r1;
}

// [0x459ca0..0x459cf0] // GlobalBlock struct @ 0x74d338 | Keys: DYInsStyleFeedUI
DYVal __global_block_invoke_0x459ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x459150(@"DYInsStyleFeedUI", @"Ins播放页交互与布局", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459cf0, arg2, arg3);
    return r1;
}

// [0x459cf0..0x459da8] // GlobalBlock struct @ 0x74d358 | Keys: DYInsStyleFeedUI, DYInsXStyleEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x459cf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsStyleFeedUI"];
    if (!r2) goto label_0x459d8c;
    r3 = [(id)r1 boolForKey:@"DYInsXStyleEnabled"];
    if (!r3) goto label_0x459d8c;
    r4 = hook_or_fn_0x4c3bac(@"Ins 播放页交互与布局", @"X 样式播放界面", &local_0x28, &local_0x0);
    goto label_0x459d9c;
    r5 = hook_or_fn_0x45686c(r1, @"X 样式播放界面", &local_0x28, &local_0x0);
    r6 = hook_or_fn_0x4b5278(r5, @"X 样式播放界面", &local_0x28, &local_0x0);
    r7 = hook_or_fn_0x37222c(@"Ins 播放页交互与布局", NSConcreteStackBlock, &local_0x28, &local_0x0);
    return r1;

label_0x459d8c: ;
label_0x459d9c: ;
    return (DYVal)DYVal();
}

// [0x459da8..0x459de4] // Keys: DYInsXStyleEnabled
DYVal hook_or_fn_0x459da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] setBool:0 forKey:@"DYInsXStyleEnabled"];
    r2 = [arg0[0x20] synchronize];
    r3 = hook_or_fn_0x487404(r2, arg1, 0, @"DYInsXStyleEnabled");
    r4 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsXStyleEnabled");
    r5 = hook_or_fn_0x4b5278(r4, arg1, 0, @"DYInsXStyleEnabled");
    return hook_or_fn_0x37222c(@"Ins 播放页交互与布局", 1, 0, @"DYInsXStyleEnabled");
}

// [0x459de4..0x459e10] // Keys: DYInsStyleFeedUI
DYVal hook_or_fn_0x459de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] setBool:0 forKey:@"DYInsStyleFeedUI"];
    r2 = [arg0[0x20] synchronize];
    r3 = hook_or_fn_0x45686c(r2, arg1, 0, @"DYInsStyleFeedUI");
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsStyleFeedUI");
}

// [0x459e10..0x459e70] // GlobalBlock struct @ 0x74d2f8 | Keys: DYInsStyleCommentUI
DYVal __global_block_invoke_0x459e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45864c(@"DYInsStyleCommentUI", @"Ins 风格评论区(仅首页)", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459e70, arg2, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, __global_block_0x459e70, arg2, arg3);
    return r1;
}

// [0x459e70..0x459e74] // GlobalBlock struct @ 0x74d318
DYVal __global_block_invoke_0x459e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x459e74..0x459ecc] // GlobalBlock struct @ 0x74d2b8 | Keys: DYInsStyleHomeLogoText
DYVal __global_block_invoke_0x459e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2fec(@"DYInsStyleHomeLogoText", @"Ins首页顶部艺术字", @"留空默认显示 Instagram", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459ecc, @"留空默认显示 Instagram", arg3);
    return r1;
}

// [0x459ecc..0x459ed0] // GlobalBlock struct @ 0x74d2d8
DYVal __global_block_invoke_0x459ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x459ed0..0x459f38] // GlobalBlock struct @ 0x74d278 | Keys: DYInsStyleStartupTab
DYVal __global_block_invoke_0x459ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleStartupTab", @"启动页", @[@"首页", @"Reels", @"私信", @"搜索", @"我的"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459f38, @[@"首页", @"Reels", @"私信", @"搜索", @"我的"], arg3);
    r3 = hook_or_fn_0x4c31b0(r2, __global_block_0x459f38, @[@"首页", @"Reels", @"私信", @"搜索", @"我的"], arg3);
    return r1;
}

// [0x459f38..0x459f3c] // GlobalBlock struct @ 0x74d298
DYVal __global_block_invoke_0x459f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x459f3c..0x459f50] // GlobalBlock struct @ 0x74d258 | Keys: DYInsStyleHomeLogoChevron
DYVal __global_block_invoke_0x459f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45864c(@"DYInsStyleHomeLogoChevron", @"Ins首页顶部艺术字指标", arg2, arg3);
}

// [0x459f50..0x459fa8] // GlobalBlock struct @ 0x74d218 | Keys: DYInsStyleHomeTheme
DYVal __global_block_invoke_0x459f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleHomeTheme", @"Ins首页外观模式", @[@"跟随系统", @"浅色模式", @"深色模式"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x459fa8, @[@"跟随系统", @"浅色模式", @"深色模式"], arg3);
    return r1;
}

// [0x459fa8..0x459fac] // GlobalBlock struct @ 0x74d238
DYVal __global_block_invoke_0x459fa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x459fac..0x45a004] // GlobalBlock struct @ 0x74d188 | Keys: DYInsStyleProfileStatsCount
DYVal __global_block_invoke_0x459fac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleProfileStatsCount", @"主页统计栏数量", @[@"3 栏", @"4 栏"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45a004, @[@"3 栏", @"4 栏"], arg3);
    return r1;
}

// [0x45a004..0x45a018] // GlobalBlock struct @ 0x74d1a8
DYVal __global_block_invoke_0x45a004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x45a018..0x45a070] // GlobalBlock struct @ 0x74d148 | Keys: DYInsStyleProfileMoreMenuStyle
DYVal __global_block_invoke_0x45a018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleProfileMoreMenuStyle", @"更多菜单样式", @[@"液态", @"磨砂"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45a070, @[@"液态", @"磨砂"], arg3);
    return r1;
}

// [0x45a070..0x45a074] // GlobalBlock struct @ 0x74d168
DYVal __global_block_invoke_0x45a070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x45a074..0x45a0cc] // GlobalBlock struct @ 0x74d108 | Keys: DYInsStyleProfileTabStyle
DYVal __global_block_invoke_0x45a074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsStyleProfileTabStyle", @"主页分栏样式", @[@"图标", @"文字", @"图文"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45a0cc, @[@"图标", @"文字", @"图文"], arg3);
    return r1;
}

// [0x45a0cc..0x45a0d0] // GlobalBlock struct @ 0x74d128
DYVal __global_block_invoke_0x45a0cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x45686c(arg0, arg1, arg2, arg3);
}

// [0x45a0d0..0x45a0e4] // GlobalBlock struct @ 0x74d0e8 | Keys: DYInsStyleProfileIconTabs
DYVal __global_block_invoke_0x45a0d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleProfileIconTabs", @"主页纯图标分页栏", arg2, arg3);
}

// [0x45a0e4..0x45a0f8] // GlobalBlock struct @ 0x74d0c8 | Keys: DYInsStyleProfileNoteBubble
DYVal __global_block_invoke_0x45a0e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x459150(@"DYInsStyleProfileNoteBubble", @"主页头像便签气泡", arg2, arg3);
}

// [0x45a0f8..0x45a14c] // GlobalBlock struct @ 0x74d088 | Keys: DYInsStyleOtherProfileUI
DYVal __global_block_invoke_0x45a0f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsStyleOtherProfileUI", @"他人主页 Ins 风格", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x45a14c, 0, arg3);
    return r1;
}

#pragma mark - @implementation DIDateFormatEditorViewController

@implementation DIDateFormatEditorViewController

// [0x451ab0..0x451afc]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x451afc..0x453158]
- (void)viewDidLoad {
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
    DYVal r289, r290, r291, r292, r293;
    DYVal local_0x140, local_0x180, local_0x1c0, local_0x218, local_0x298, local_0x318, local_0xe8, local_0xf0, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [self view];
    r3 = hook_or_fn_0x457224(r2, @selector(viewDidLoad));
    if (!(r3 & 1)) goto label_0x451c18;
    r4 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r6 = [UIColor colorWithWhite:v2 alpha:v3];
    r7 = [UIColor whiteColor];
    r8 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x451cbc;

label_0x451c18: ;
    r9 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r10 = [UIColor whiteColor];
    r11 = [UIColor colorWithWhite:v2 alpha:v3];
    r12 = [UIColor colorWithWhite:v2 alpha:v3];
    r13 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x451cbc: ;
    r14 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r15 = [self view];
    r16 = [(id)r15 setBackgroundColor:r9];
    r17 = [self view];
    r18 = [(id)r17 bounds];
    r19 = DY_SDK_CALL(CGRectGetWidth, r18, r9);
    r20 = [self view];
    r21 = [(id)r20 bounds];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, r9);
    if (d10 <= 260) goto label_0x451d58;
    r23 = UIScreen.mainScreen;
    r24 = [(id)r23 bounds];
    r25 = DY_SDK_CALL(CGRectGetWidth, r24, r9);

label_0x451d58: ;
    if (d14 <= 400) goto label_0x451d8c;
    r26 = UIScreen.mainScreen;
    r27 = [(id)r26 bounds];
    r28 = DY_SDK_CALL(CGRectGetHeight, r27);

label_0x451d8c: ;
    r29 = UIApplication.sharedApplication;
    r30 = [(id)r29 connectedScenes];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x318 count:16];
    if (!r31) goto label_0x451eb8;

label_0x451de0: ;

label_0x451de4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x451df4;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x451df4: ;
    r33 = [UIWindowScene class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r33);
    if (!(r34 & 1)) goto label_0x451e9c;
    r35 = [v8[0] windows];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x180 objects:&local_0x298 count:16];
    if (!r36) goto label_0x451e88;

label_0x451e44: ;

label_0x451e48: ;
    if ((*v8) == (*&local_0x140)) goto label_0x451e58;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x451e58: ;
    r38 = [v8[0] isKeyWindow];
    if ((r38 & 1)) goto label_0x451e90;
    if ((0 + 1) < r36) goto label_0x451e48;
    r39 = [(id)r35 countByEnumeratingWithState:&local_0x180 objects:&local_0x298 count:16];
    if (r39) goto label_0x451e44;
    goto label_0x451e9c;
    if (v8[0]) goto label_0x451ec4;
    if ((0 + 1) < r31) goto label_0x451de4;
    r40 = [(id)r30 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x318 count:16];
    if (r40) goto label_0x451de0;
    goto label_0x451ee0;
    r41 = [0 safeAreaInsets];
    if (d0 <= 20) goto label_0x451ee0;
    r42 = [0 safeAreaInsets];
    goto label_0x451ee8;

label_0x451ee0: ;

label_0x451ee8: ;
    r43 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    self->_navBarView = r43;
    r44 = [self->_navBarView setBackgroundColor:r9];
    r45 = [self view];
    r46 = [(id)r45 addSubview:self->_navBarView];
    r47 = [UIButton buttonWithType:1];
    r48 = [(id)r47 setFrame:CGRectMake(16, 0.0, 56, d3)];
    r49 = [(id)r47 setTitle:@"取消" forState:0];
    r50 = [(id)r47 setTitleColor:r13 forState:0];
    r51 = [UIFont systemFontOfSize:r13 weight:0];
    r52 = [(id)r47 titleLabel];
    r53 = [(id)r52 setFont:r51];
    r54 = [(id)r47 addTarget:self action:@selector(handleCancel) forControlEvents:64];
    r55 = [self->_navBarView addSubview:r47];
    r56 = [[UILabel alloc] initWithFrame:CGRectMake(76, (*UIFontWeightMedium), (d10 + -152), d3)];
    r57 = [(id)r56 setText:@"时间与属地"];
    r58 = [(id)r56 setTextAlignment:1];
    r59 = [UIFont systemFontOfSize:1 weight:@selector(handleCancel)];
    r60 = [(id)r56 setFont:r59];
    r61 = [(id)r56 setTextColor:r12];
    r62 = [self->_navBarView addSubview:r56];
    r63 = [UIButton buttonWithType:1];
    r64 = [(id)r63 setFrame:CGRectMake((d10 + -76), ((d8 + 8) + 1), 60, 30)];
    r65 = [(id)r63 setTitle:@"完成" forState:0];
    if (!r3) goto label_0x4520a4;
    r66 = [UIColor blackColor];
    goto label_0x4520b0;

label_0x4520a4: ;
    r67 = [(id)v0 whiteColor];
    r68 = [(id)r63 setTitleColor:r67 forState:0];
    r69 = [(id)r63 setBackgroundColor:r12];
    r70 = [(id)r63 layer];
    r71 = [(id)r70 setCornerRadius:15];
    r72 = [UIFont systemFontOfSize:r12 weight:0];
    r73 = [(id)r63 titleLabel];
    r74 = [(id)r73 setFont:r72];
    r75 = [(id)r63 addTarget:self action:@selector(handleSave) forControlEvents:64];
    r76 = [self->_navBarView addSubview:r63];
    r77 = [[UIView alloc] initWithFrame:CGRectMake(0.0, (d12 + -0.5), d2, 0.5)];
    r78 = [(id)r77 setBackgroundColor:r11];
    r79 = [self->_navBarView addSubview:r77];
    r80 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, (d12 + -0.5), d2, (d14 - d12))];
    self->_scrollView = r80;
    r81 = [self->_scrollView setAlwaysBounceVertical:1];
    r82 = [self->_scrollView setKeyboardDismissMode:1];
    r83 = [self->_scrollView setShowsVerticalScrollIndicator:0];
    r84 = [self view];
    r85 = [(id)r84 addSubview:self->_scrollView];
    r86 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDismissKeyboard)];
    r87 = [(id)r86 setCancelsTouchesInView:0];
    r88 = [self->_scrollView addGestureRecognizer:r86];
    r89 = [[UILabel alloc] initWithFrame:CGRectMake(20, 16, d2, 18)];
    r90 = [(id)r89 setText:@"实时预览"];
    r91 = [UIFont systemFontOfSize:@"实时预览" weight:@selector(handleDismissKeyboard)];
    r92 = [(id)r89 setFont:r91];
    r93 = [(id)r89 setTextColor:r13];
    r94 = [self->_scrollView addSubview:r89];
    r95 = [[UIView alloc] initWithFrame:CGRectMake(16, 40, d2, 18)];
    r96 = [(id)r95 setBackgroundColor:r10];
    r97 = [(id)r95 layer];
    r98 = [(id)r97 setCornerRadius:18];
    r99 = [(id)r95 layer];
    r100 = [(id)r99 setCornerCurve:(*kCACornerCurveContinuous)];
    r101 = [(id)r95 layer];
    r102 = [(id)r101 setBorderWidth:0.5];
    r103 = [(id)r11 CGColor];
    r104 = [(id)r95 layer];
    r105 = [(id)r104 setBorderColor:r103];
    r106 = [self->_scrollView addSubview:r95];
    r107 = [[UILabel alloc] initWithFrame:CGRectMake(14, 18, 36, 20)];
    r108 = [(id)r107 setText:@"预览"];
    r109 = [(id)r107 setTextAlignment:1];
    r110 = [UIFont systemFontOfSize:1 weight:@selector(handleDismissKeyboard)];
    r111 = [(id)r107 setFont:r110];
    r112 = [(id)r107 setTextColor:r13];
    r113 = [(id)r107 setBackgroundColor:r14];
    r114 = [(id)r107 layer];
    r115 = [(id)r114 setCornerRadius:10];
    r116 = [(id)r107 setClipsToBounds:1];
    r117 = [(id)r95 addSubview:r107];
    r118 = [[UILabel alloc] initWithFrame:CGRectMake(60, 0.0, (d10 + -108), 20)];
    self->_previewLbl = r118;
    r119 = [UIFont monospacedDigitSystemFontOfSize:r107 weight:@selector(handleDismissKeyboard)];
    r120 = [self->_previewLbl setFont:r119];
    r121 = [self->_previewLbl setTextColor:r12];
    self->_defaultPreviewColor = r12;
    r122 = hook_or_fn_0x4572fc(self->_defaultPreviewColor, r12, @selector(handleDismissKeyboard));
    self->_colorMode = r122;
    r123 = hook_or_fn_0x457338(r122, r12, @selector(handleDismissKeyboard));
    self->_pickedColor1 = r123;
    r124 = hook_or_fn_0x4573bc(self->_pickedColor1, r12, @selector(handleDismissKeyboard));
    self->_pickedColor2 = r124;
    r125 = hook_or_fn_0x457448(self->_pickedColor2, r12, @selector(handleDismissKeyboard));
    r126 = [(id)r125 mutableCopy];
    self->_partColors = r126;
    r127 = [NSMutableDictionary dictionary];
    self->_partSwatches = r127;
    r128 = [NSMutableDictionary dictionary];
    self->_partHexLabels = r128;
    r129 = [self->_previewLbl setAdjustsFontSizeToFitWidth:1];
    r130 = [self->_previewLbl setMinimumScaleFactor:1];
    r131 = [(id)r95 addSubview:self->_previewLbl];
    r132 = [[UILabel alloc] initWithFrame:CGRectMake(20, 110, (d10 + -108), 18)];
    r133 = [(id)r132 setText:@"自定义格式（支持手动输入或点击下方元素组合）"];
    r134 = [UIFont systemFontOfSize:@"自定义格式（支持手动输入或点击下方元素组合）" weight:@selector(handleDismissKeyboard)];
    r135 = [(id)r132 setFont:r134];
    r136 = [(id)r132 setTextColor:r13];
    r137 = [self->_scrollView addSubview:r132];
    r138 = [[UIView alloc] initWithFrame:CGRectMake(16, 134, (d10 + -108), 18)];
    r139 = [(id)r138 setBackgroundColor:r10];
    r140 = [(id)r138 layer];
    r141 = [(id)r140 setCornerRadius:14];
    r142 = [(id)r138 layer];
    r143 = [(id)r142 setCornerCurve:(*kCACornerCurveContinuous)];
    r144 = [(id)r138 layer];
    r145 = [(id)r144 setBorderWidth:0.5];
    r146 = [(id)r11 CGColor];
    r147 = [(id)r138 layer];
    r148 = [(id)r147 setBorderColor:r146];
    r149 = [self->_scrollView addSubview:r138];
    r150 = [[UITextField alloc] initWithFrame:CGRectMake(14, 0.0, (d10 + -60), 18)];
    self->_field = r150;
    r151 = hook_or_fn_0x4574a4(self->_field, r138, @selector(handleDismissKeyboard));
    r152 = [self->_field setText:((r151 == 0) ? @"" : r151)];
    r153 = [self->_field setPlaceholder:@"点击下方元素组合或直接输入"];
    r154 = [UIFont monospacedSystemFontOfSize:@"点击下方元素组合或直接输入" weight:@selector(handleDismissKeyboard)];
    r155 = [self->_field setFont:r154];
    r156 = [self->_field setTextColor:r12];
    r157 = [self->_field setClearButtonMode:1];
    r158 = [self->_field setReturnKeyType:9];
    r159 = [self->_field setDelegate:self];
    r160 = [self->_field addTarget:self action:@selector(updatePreview) forControlEvents:0x20000];
    r161 = [(id)r138 addSubview:self->_field];
    r162 = [[UILabel alloc] initWithFrame:CGRectMake(20, 198, (d10 + -60), 18)];
    r163 = [(id)r162 setText:@"快捷元素"];
    r164 = [UIFont systemFontOfSize:@"快捷元素" weight:@selector(updatePreview)];
    r165 = [(id)r162 setFont:r164];
    r166 = [(id)r162 setTextColor:r13];
    r167 = [self->_scrollView addSubview:r162];
    r168 = [@[@[@"年 yyyy", @"yyyy"], @[@"短年 yy", @"yy"], @[@"月 MM", @"MM"], @[@"日 dd", @"dd"], @[@"时 HH", @"HH"], @[@"分 mm", @"mm"], @[@"秒 ss", @"ss"], @[@"相对时间", @"{rel}"], @[@"IP属地", @"{ip}"], @[@"城市", @"{city}"], @[@"天气", @"{weather}"], @[@"-", @"-"], /* +6 more */] countByEnumeratingWithState:&local_0x140 objects:&local_0x218 count:16];
    if (!r168) goto label_0x4529a4;

label_0x452784: ;

label_0x452790: ;
    if ((*v8) == (*&local_0x140)) goto label_0x4527a8;
    r169 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"年 yyyy", @"yyyy"], @[@"短年 yy", @"yy"], @[@"月 MM", @"MM"], @[@"日 dd", @"dd"], @[@"时 HH", @"HH"], @[@"分 mm", @"mm"], @[@"秒 ss", @"ss"], @[@"相对时间", @"{rel}"], @[@"IP属地", @"{ip}"], @[@"城市", @"{city}"], @[@"天气", @"{weather}"], @[@"-", @"-"], /* +6 more */]);

label_0x4527a8: ;
    r170 = [UIButton buttonWithType:1];
    r171 = [v8[0] objectAtIndexedSubscript:1];
    r172 = [(id)r171 hasPrefix:@"__"];
    r173 = [v8[0] objectAtIndexedSubscript:0];
    r174 = [(id)r170 setTitle:r173 forState:0];
    r175 = [(id)r170 setTitleColor:((r172 != 0) ? v9 : @selector(iconOnlyMode)) forState:0];
    r176 = [UIFont systemFontOfSize:((r172 != 0) ? v9 : @selector(iconOnlyMode)) weight:0];
    r177 = [(id)r170 titleLabel];
    r178 = [(id)r177 setFont:r176];
    r179 = [(id)r170 setBackgroundColor:((r172 != 0) ? r14 : r10)];
    r180 = [(id)r170 layer];
    r181 = [(id)r180 setCornerRadius:17];
    r182 = [(id)r170 layer];
    r183 = [(id)r182 setBorderWidth:17];
    r184 = [(id)r11 CGColor];
    r185 = [(id)r170 layer];
    r186 = [(id)r185 setBorderColor:r184];
    r187 = [v8[0] objectAtIndexedSubscript:1];
    r188 = [(id)r170 setAccessibilityValue:r187];
    r189 = [(id)r170 titleLabel];
    r190 = [(id)r189 sizeThatFits:r187];
    r191 = [(id)r170 setFrame:CGRectMake(16, (d10 + 42), d2, d3)];
    r192 = [(id)r170 addTarget:self action:@selector(handleTokenTap:) forControlEvents:64];
    r193 = [self->_scrollView addSubview:r170];
    if ((0 + 1) < r168) goto label_0x452790;
    r194 = [@[@[@"年 yyyy", @"yyyy"], @[@"短年 yy", @"yy"], @[@"月 MM", @"MM"], @[@"日 dd", @"dd"], @[@"时 HH", @"HH"], @[@"分 mm", @"mm"], @[@"秒 ss", @"ss"], @[@"相对时间", @"{rel}"], @[@"IP属地", @"{ip}"], @[@"城市", @"{city}"], @[@"天气", @"{weather}"], @[@"-", @"-"], /* +6 more */] countByEnumeratingWithState:&local_0x140 objects:&local_0x218 count:16];
    if (r194) goto label_0x452784;
    goto label_0x4529ac;

label_0x4529a4: ;
    r195 = [[UILabel alloc] initWithFrame:CGRectMake(20, d1, d2, 18)];
    r196 = [(id)r195 setText:@"文字颜色"];
    r197 = [UIFont systemFontOfSize:@"文字颜色" weight:v3];
    r198 = [(id)r195 setFont:r197];
    r199 = [(id)r195 setTextColor:r13];
    r200 = [self->_scrollView addSubview:r195];
    r201 = [[UIView alloc] initWithFrame:CGRectMake(16, d1, d2, 18)];
    r202 = [(id)r201 setTag:0x2649];
    r203 = [(id)r201 setBackgroundColor:r10];
    r204 = [(id)r201 layer];
    r205 = [(id)r204 setCornerRadius:16];
    r206 = [(id)r201 layer];
    r207 = [(id)r206 setCornerCurve:(*kCACornerCurveContinuous)];
    r208 = [(id)r201 layer];
    r209 = [(id)r208 setBorderWidth:0.5];
    r210 = [(id)r11 CGColor];
    r211 = [(id)r201 layer];
    r212 = [(id)r211 setBorderColor:r210];
    r213 = [self->_scrollView addSubview:r201];
    r214 = [(id)r201 bounds];
    r215 = DY_SDK_CALL(CGRectGetWidth, r214, r201);
    r216 = [[UISegmentedControl alloc] initWithItems:@[@"默认", @"纯色", @"双色渐变", @"分项配色"]];
    self->_colorModeSeg = r216;
    r217 = [self->_colorModeSeg setFrame:CGRectMake(14, 14, d2, 32)];
    r218 = [self->_colorModeSeg setSelectedSegmentIndex:self->_colorMode];
    r219 = [self->_colorModeSeg addTarget:self action:@selector(handleColorModeChanged) forControlEvents:0x1000];
    r220 = [(id)r201 addSubview:self->_colorModeSeg];
    r221 = [[UIView alloc] initWithFrame:CGRectMake(14, 14, d2, 8)];
    self->_gradPreviewBar = r221;
    r222 = [self->_gradPreviewBar layer];
    r223 = [(id)r222 setCornerRadius:4];
    r224 = [self->_gradPreviewBar setClipsToBounds:1];
    r225 = CAGradientLayer.layer;
    self->_gradPreviewLayer = r225;
    r226 = [self->_gradPreviewBar bounds];
    r227 = [self->_gradPreviewLayer setFrame:CGRectMake(4, 14, d2, 8)];
    r228 = [self->_gradPreviewLayer setStartPoint:1];
    r229 = [self->_gradPreviewLayer setEndPoint:1];
    r230 = [self->_gradPreviewBar layer];
    r231 = [(id)r230 addSublayer:self->_gradPreviewLayer];
    r232 = [(id)r201 addSubview:self->_gradPreviewBar];
    r233 = [[UIView alloc] initWithFrame:CGRectMake(14, 72, d2, 48)];
    self->_colorPickersRow = r233;
    r234 = [(id)r201 addSubview:self->_colorPickersRow];
    r235 = (&local_0xf8[0x10])(&local_0xf8, @"文字颜色", (self + &hook_or_fn_0x457528), (self + 0x74cb18));
    self->_color1Btn = r235;
    r236 = (&local_0xf8[0x10])(&local_0xf8, @"结束色", (self + self->_color1Btn), (self + 0x74cb18));
    self->_color2Btn = r236;
    r237 = [self->_colorPickersRow addSubview:self->_color1Btn];
    r238 = [self->_colorPickersRow addSubview:self->_color2Btn];
    r239 = [[UIView alloc] initWithFrame:CGRectMake(14, 72, d2, 244)];
    self->_partColorsGrid = r239;
    r240 = [(id)r201 addSubview:self->_partColorsGrid];
    r241 = [self->_partColorsGrid bounds];
    r242 = DY_SDK_CALL(CGRectGetWidth, r241, @"结束色", self->_partColorsGrid, (self + 0x74cb18));
    r243 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] count];
    if (0 >= r243) goto label_0x452ec8;
    r244 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] objectAtIndexedSubscript:0];
    r245 = [(id)r244 objectAtIndexedSubscript:0];
    r246 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] objectAtIndexedSubscript:0];
    r247 = [(id)r246 objectAtIndexedSubscript:1];
    r248 = (&local_0xf8[0x10])(&local_0xf8, r247, &local_0xf0, &local_0xe8);
    r249 = [(id)r248 setAccessibilityValue:r245];
    r250 = [(id)r248 setFrame:CGRectMake(((d11 + d12) * -48), (0.5 * 52), 52, 44)];
    r251 = [(id)r250 setFrame:CGRectMake(10, 10, 24, 24)];
    r252 = [(id)r251 layer];
    r253 = [(id)r252 setCornerRadius:12];
    r254 = [(id)r248 viewWithTag:101];
    r255 = [(id)r254 setFrame:CGRectMake(12, 6, 24, 15)];
    r256 = [(id)r255 setFrame:CGRectMake(12, 22, 24, 14)];
    r257 = [self->_partColorsGrid addSubview:r248];
    r258 = [self->_partSwatches setObject:r248 forKeyedSubscript:r245];
    r259 = [self->_partHexLabels setObject:r248 forKeyedSubscript:r245];
    goto label_0x452d6c;

label_0x452ec8: ;
    r260 = [UIButton buttonWithType:1];
    r261 = [(id)r260 setFrame:CGRectMake(0.0, 210, d2, 32)];
    r262 = [(id)r260 setTitle:@"恢复全部分项为默认颜色" forState:0];
    r263 = [(id)r260 setTitleColor:r13 forState:0];
    r264 = [UIFont systemFontOfSize:r13 weight:0];
    r265 = [(id)r260 titleLabel];
    r266 = [(id)r265 setFont:r264];
    r267 = [(id)r260 setBackgroundColor:r14];
    r268 = [(id)r260 layer];
    r269 = [(id)r268 setCornerRadius:10];
    r270 = [(id)r260 addTarget:self action:@selector(handleResetPartColors) forControlEvents:64];
    r271 = [self->_partColorsGrid addSubview:r260];
    r272 = [UIButton buttonWithType:1];
    self->_liveAdjustBtn = r272;
    r273 = [self->_liveAdjustBtn setBackgroundColor:r10];
    r274 = [self->_liveAdjustBtn layer];
    r275 = [(id)r274 setCornerRadius:14];
    r276 = [self->_liveAdjustBtn layer];
    r277 = [(id)r276 setCornerCurve:(*kCACornerCurveContinuous)];
    r278 = [self->_liveAdjustBtn layer];
    r279 = [(id)r278 setBorderWidth:0.5];
    r280 = [(id)r11 CGColor];
    r281 = [self->_liveAdjustBtn layer];
    r282 = [(id)r281 setBorderColor:r280];
    r283 = [self->_liveAdjustBtn setTitle:@"播放页实时调节（位置 / 缩放 / 透明）" forState:0];
    r284 = [self->_liveAdjustBtn setTitleColor:r12 forState:0];
    r285 = [UIFont systemFontOfSize:r12 weight:0];
    r286 = [self->_liveAdjustBtn titleLabel];
    r287 = [(id)r286 setFont:r285];
    r288 = [self->_liveAdjustBtn addTarget:self action:@selector(handleOpenLiveDateAdjuster) forControlEvents:64];
    r289 = [self->_scrollView addSubview:self->_liveAdjustBtn];
    r290 = [self syncColorControlsLayout];
    r291 = [self updatePreview];
    r292 = NSNotificationCenter.defaultCenter;
    r293 = [(id)r292 addObserver:self selector:@selector(handleKeyboardWillChange:) name:(*UIKeyboardWillChangeFrameNotification) object:0];
    if ((*stack_chk_guard) != UIKeyboardWillChangeFrameNotification) goto label_0x453154;
    return;

label_0x453154: ;

label_0x451e88: ;
label_0x451e90: ;
label_0x451e9c: ;
label_0x451eb8: ;
label_0x451ec4: ;
label_0x4520b0: ;
label_0x4529ac: ;
label_0x452d6c: ;
    return;
}

// [0x453158..0x4535b8]
- (void)syncColorControlsLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self->_scrollView viewWithTag:0x2649];
    r2 = [self->_colorPickersRow bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, 0x2649);
    r4 = [self->_color1Swatch setBackgroundColor:self->_pickedColor1];
    r5 = hook_or_fn_0x457130(self->_pickedColor1, v30, self->_pickedColor1);
    r6 = [self->_color1HexLbl setText:r5];
    r7 = [self->_color2Swatch setBackgroundColor:self->_pickedColor2];
    r8 = hook_or_fn_0x457130(self->_pickedColor2, v30, self->_pickedColor2);
    r9 = [self->_color2HexLbl setText:r8];
    r10 = [self->_pickedColor1 CGColor];
    r11 = [self->_pickedColor2 CGColor];
    r12 = [NSArray arrayWithObjects:(v29 - 0x90) count:2];
    r13 = [self->_gradPreviewLayer setColors:r12];
    r14 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r14) goto label_0x453390;

label_0x453284: ;

label_0x453288: ;
    if ((*v8) == (*0)) goto label_0x45329c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]]);

label_0x45329c: ;
    r16 = [v8[0] objectAtIndexedSubscript:0];
    r17 = [self->_partColors objectForKeyedSubscript:r16];
    r18 = [self->_partSwatches objectForKeyedSubscript:r16];
    r19 = [self->_partHexLabels objectForKeyedSubscript:r16];
    r20 = [(id)r17 length];
    if (!r20) goto label_0x453330;
    r21 = hook_or_fn_0x455b30(r17, self->_defaultPreviewColor, r16);
    goto label_0x453350;
    r22 = [UIColor colorWithWhite:r16 alpha:v3];
    r23 = [(id)r18 setBackgroundColor:r22];
    r24 = [(id)r19 setText:@"跟随默认"];
    if ((0 + 1) < r14) goto label_0x453288;
    r25 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r25) goto label_0x453284;

label_0x453390: ;
    r26 = [self->_color1Btn viewWithTag:101];
    if (self->_colorMode == 2) goto label_0x453470;
    if (self->_colorMode == 1) goto label_0x453404;
    if (self->_colorMode) goto label_0x453510;
    r27 = [self->_gradPreviewBar setHidden:1];
    r28 = [self[self->_colorMode] setHidden:1];
    r29 = [self->_partColorsGrid setHidden:1];
    if (!0x87fa04) goto label_0x45359c;
    goto label_0x453468;

label_0x453404: ;
    r30 = [(id)v0 setHidden:v2];
    r31 = [self[r16] setHidden:0];
    r32 = [self->_partColorsGrid setHidden:1];
    r33 = [self[r16] setFrame:CGRectMake(14, 58, d2, d3)];
    r34 = [(id)r26 setText:@"文字颜色"];
    r35 = [self->_color1Btn setHidden:0];
    r36 = [self->_color1Btn setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r37 = [self->_color2Btn setHidden:1];
    if (!0x87fa44) goto label_0x45359c;

label_0x453468: ;
    goto label_0x45353c;
    r38 = [(id)v0 setHidden:0];
    r39 = [self[r16] setHidden:0];
    r40 = [self->_partColorsGrid setHidden:1];
    r41 = [self[r16] setFrame:CGRectMake(14, 72, d2, d3)];
    r42 = [(id)r26 setText:@"起始色"];
    r43 = [self->_color1Btn setHidden:0];
    r44 = [self->_color1Btn setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r45 = [self->_color2Btn setHidden:0];
    r46 = [self->_color2Btn setFrame:CGRectMake((d10 + 10), 0.0, ((v8 - d10) + -10), d3)];
    if (!0x87fa44) goto label_0x45359c;
    goto label_0x45353c;

label_0x453510: ;
    r47 = [(id)v0 setHidden:v2];
    r48 = [self[v8] setHidden:1];
    r49 = [self->_partColorsGrid setHidden:0];
    if (!0x87fa44) goto label_0x45359c;
    r50 = [0x87fa44 frame];
    r51 = [0x87fa44 setFrame:CGRectMake(d0, d1, d2, d3)];
    if (!self->_liveAdjustBtn) goto label_0x45359c;
    r52 = [self->_scrollView bounds];
    r53 = DY_SDK_CALL(CGRectGetWidth, r52, 0);
    r54 = [0x87fa44 frame];
    r55 = DY_SDK_CALL(CGRectGetMaxY, r54, 0);
    r56 = [self->_liveAdjustBtn setFrame:CGRectMake(16, 14, (312 + -32), 46)];
    r57 = [self->_scrollView setContentSize:0];
    if ((*stack_chk_guard) != 0x4055000000000000) goto label_0x4535b4;
    return;

label_0x4535b4: ;

label_0x453330: ;
label_0x453350: ;
label_0x453470: ;
label_0x45353c: ;
label_0x45359c: ;
    return;
}

// [0x4535b8..0x4535fc]
- (void)handleColorModeChanged {
    DYVal r1, r2;
    r1 = [self->_colorModeSeg selectedSegmentIndex];
    self->_colorMode = r1;
    r2 = [self syncColorControlsLayout];
    [self updatePreview];
    return;
}

// [0x4535fc..0x4536d4]
- (void)presentSystemColorPickerForTarget:(NSInteger)presentSystemColorPickerForTarget title:(id)title initial:(id)initial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    self->_pickingTarget = presentSystemColorPickerForTarget;
    r3 = [[UIColorPickerViewController alloc] init];
    r4 = [(id)r3 setDelegate:self];
    r5 = [(id)r3 setSupportsAlpha:0];
    if (!initial) goto label_0x453670;
    goto label_0x4536a0;

label_0x453670: ;
    if (!self->_defaultPreviewColor) goto label_0x453688;
    goto label_0x4536a0;
    r6 = [UIColor whiteColor];
    r7 = [(id)r3 setSelectedColor:r6];
    if (!1) goto label_0x4536b0;
    r8 = [(id)r3 setTitle:title];
    r9 = [self presentViewController:r3 animated:1 completion:0];
    return;

label_0x453688: ;
label_0x4536a0: ;
label_0x4536b0: ;
    return;
}

// [0x4536d4..0x453708]
- (void)handlePickColor1 {
    DYVal v9;
    [self presentSystemColorPickerForTarget:1 title:((self[v9] == 2) ? @"选择渐变起始色" : @"选择文字颜色") initial:self[0x87fa04]];
    return;
}

// [0x453708..0x453724]
- (void)handlePickColor2 {
    [self presentSystemColorPickerForTarget:2 title:@"选择渐变结束色" initial:self->_pickedColor2];
    return;
}

// [0x453724..0x4538a4]
- (void)handlePickPartColor:(id)handlePickPartColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [handlePickPartColor accessibilityValue];
    r2 = [((r1 == 0) ? @"" : r1) length];
    if (!r2) goto label_0x45388c;
    self->_pickingPartKey = ((r1 == 0) ? @"" : r1);
    r3 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r3) goto label_0x453820;

label_0x45379c: ;
    if ((*v8) == 0) goto label_0x4537ac;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]]);
    r5 = [(*v8)[0] objectAtIndexedSubscript:0];
    r6 = [(id)r5 isEqualToString:((r1 == 0) ? @"" : r1)];
    if (r6) goto label_0x4537e4;
    if ((0 + 1) < r3) goto label_0x4537a0;
    r7 = [@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r7) goto label_0x45379c;
    goto label_0x453828;

label_0x4537e4: ;
    r8 = [(*v8)[0] objectAtIndexedSubscript:1];
    r9 = [NSString stringWithFormat:@"选择「%@」颜色"];
    goto label_0x453828;

label_0x453820: ;

label_0x453828: ;
    r10 = [self->_partColors objectForKeyedSubscript:((r1 == 0) ? @"" : r1)];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x453870;
    r12 = hook_or_fn_0x455b30(r10, self->_defaultPreviewColor, ((r1 == 0) ? @"" : r1));
    goto label_0x453874;
    r13 = [self presentSystemColorPickerForTarget:3 title:@"选择分项颜色" initial:r12];
    if ((*stack_chk_guard) != 0) goto label_0x4538a0;
    return;

label_0x4538a0: ;

label_0x4537a0: ;
label_0x4537ac: ;
label_0x453870: ;
label_0x453874: ;
label_0x45388c: ;
    return;
}

// [0x4538a4..0x4538dc]
- (void)handleResetPartColors {
    DYVal r1, r2;
    r1 = [self->_partColors removeAllObjects];
    r2 = [self syncColorControlsLayout];
    [self updatePreview];
    return;
}

// [0x4538dc..0x453994]
- (void)applyPickedSystemColor:(id)applyPickedSystemColor {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    if (!applyPickedSystemColor) goto label_0x453988;
    if (self->_pickingTarget != 3) goto label_0x45394c;
    r1 = [self->_pickingPartKey length];
    if (!r1) goto label_0x453948;
    r2 = hook_or_fn_0x457130(applyPickedSystemColor, applyPickedSystemColor);
    r3 = [self->_partColors setObject:r2 forKeyedSubscript:self->_pickingPartKey];
    goto label_0x453974;

label_0x453948: ;

label_0x45394c: ;
    if (v8 != 2) goto label_0x453960;
    goto label_0x453968;

label_0x453960: ;
    self->_pickedColor1 = applyPickedSystemColor;
    r4 = [self syncColorControlsLayout];
    r5 = [self updatePreview];

label_0x453988: ;
    return;

label_0x453968: ;
label_0x453974: ;
    return;
}

// [0x453994..0x4539c4]
- (void)colorPickerViewControllerDidSelectColor:(id)colorPickerViewControllerDidSelectColor {
    DYVal r1, r2;
    r1 = [colorPickerViewControllerDidSelectColor selectedColor];
    r2 = [self applyPickedSystemColor:r1];
    return;
}

// [0x4539c4..0x4539cc]
- (void)colorPickerViewController:(id)colorPickerViewController didSelectColor:(id)didSelectColor continuously:(BOOL)continuously {
    [self applyPickedSystemColor:didSelectColor];
    return;
}

// [0x4539cc..0x453b04] // Keys: DYInsStyleFeedDateColor1Hex, DYInsStyleFeedDateColor2Hex, DYInsStyleFeedDateColorMode, DYInsStyleFeedDateCustomFmt
- (void)persistCurrentEdits {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [self field];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [((r2 == 0) ? @"" : r2) stringByTrimmingCharactersInSet:r3];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 setObject:((r4 == 0) ? @"" : r4) forKey:@"DYInsStyleFeedDateCustomFmt"];
    r7 = [(id)r5 setInteger:self->_colorMode forKey:@"DYInsStyleFeedDateColorMode"];
    r8 = hook_or_fn_0x457130(self->_pickedColor1, self->_colorMode, @"DYInsStyleFeedDateColorMode");
    r9 = [(id)r5 setObject:r8 forKey:@"DYInsStyleFeedDateColor1Hex"];
    r10 = hook_or_fn_0x457130(self->_pickedColor2, r8, @"DYInsStyleFeedDateColor1Hex");
    r11 = [(id)r5 setObject:r10 forKey:@"DYInsStyleFeedDateColor2Hex"];
    r12 = [self->_partColors copy];
    r13 = [(id)r5 setObject:((r12 == 0) ? NSDictionary0__struct : r12) forKey:@"DYInsStyleFeedDatePartColors"];
    r14 = [(id)r5 synchronize];
    return;
}

// [0x453b04..0x453c08]
- (void)handleOpenLiveDateAdjuster {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self persistCurrentEdits];
    r4 = [self presentingViewController];
    r5 = [self onSave];
    r6 = [self field];
    r7 = [(id)r6 text];
    r8 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r9 = [((r7 == 0) ? @"" : r7) stringByTrimmingCharactersInSet:r8];
    r10 = [self dismissViewControllerAnimated:1 completion:&local_0x8];
    return;
}

// [0x453c08..0x453c30]
- (void)handleDismissKeyboard {
    DYVal r1, r2;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    return;
}

// [0x453c30..0x453d34]
- (void)handleKeyboardWillChange:(id)handleKeyboardWillChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = [handleKeyboardWillChange userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [self view];
    r5 = [(id)r4 convertRect:0 fromView:v3];
    r6 = [self view];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, 0);
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, v30, 0);
    r10 = [self scrollView];
    r11 = [(id)r10 contentInset];
    r12 = [self scrollView];
    r13 = [(id)r12 setContentInset:0];
    r14 = [self scrollView];
    r15 = [(id)r14 setScrollIndicatorInsets:0];
    return;
}

// [0x453d34..0x454268]
- (void)updatePreview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal v9;
    r1 = [self field];
    r2 = [(id)r1 text];
    r3 = [(id)r2 length];
    r4 = [NSCalendar currentCalendar];
    r5 = [NSDate date];
    r6 = [(id)r4 components:252 fromDate:r5];
    r7 = [(id)r6 year];
    r8 = [NSString stringWithFormat:@"%04ld"];
    r9 = hook_or_fn_0x454b60(0xe911, r8, @"%04ld", r5);
    r10 = [((r3 == 0) ? @"yyyy-MM-dd HH:mm" : r2) stringByReplacingOccurrencesOfString:@"yyyy" withString:r9];
    r11 = [(id)r6 year];
    r12 = [NSString stringWithFormat:@"%02ld"];
    r13 = hook_or_fn_0x454b60(0xe911, r12, @"%02ld", r9);
    r14 = [(id)r10 stringByReplacingOccurrencesOfString:@"yy" withString:r13];
    r15 = [(id)r6 month];
    r16 = [NSString stringWithFormat:@"%02ld"];
    r17 = hook_or_fn_0x454b60(0xe912, r16, @"%02ld", r13);
    r18 = [(id)r14 stringByReplacingOccurrencesOfString:@"MM" withString:r17];
    r19 = [(id)r6 day];
    r20 = [NSString stringWithFormat:@"%02ld"];
    r21 = hook_or_fn_0x454b60(0xe913, r20, @"%02ld", r17);
    r22 = [(id)r18 stringByReplacingOccurrencesOfString:@"dd" withString:r21];
    r23 = [(id)r6 hour];
    r24 = [NSString stringWithFormat:@"%02ld"];
    r25 = hook_or_fn_0x454b60(0xe914, r24, @"%02ld", r21);
    r26 = [(id)r22 stringByReplacingOccurrencesOfString:@"HH" withString:r25];
    r27 = [(id)r6 minute];
    r28 = [NSString stringWithFormat:@"%02ld"];
    r29 = hook_or_fn_0x454b60(0xe914, r28, @"%02ld", r25);
    r30 = [(id)r26 stringByReplacingOccurrencesOfString:@"mm" withString:r29];
    r31 = [(id)r6 second];
    r32 = [NSString stringWithFormat:@"%02ld"];
    r33 = hook_or_fn_0x454b60(0xe914, r32, @"%02ld", r29);
    r34 = [(id)r30 stringByReplacingOccurrencesOfString:@"ss" withString:r33];
    r35 = hook_or_fn_0x454b60(0xe915, @"2小时前", @"ss", r33);
    r36 = [(id)r34 stringByReplacingOccurrencesOfString:@"{rel}" withString:r35];
    r37 = hook_or_fn_0x454bc8(r35, @"2小时前", @"{rel}", r35);
    r38 = hook_or_fn_0x454b60(0xe916, ((r37 != 0) ? @"广东 深圳" : @"广东"), @"{rel}", r35);
    r39 = [(id)r36 stringByReplacingOccurrencesOfString:@"{ip}" withString:r38];
    r40 = hook_or_fn_0x454b60(0xe917, @"深圳", @"{ip}", r38);
    r41 = [(id)r39 stringByReplacingOccurrencesOfString:@"{city}" withString:r40];
    r42 = [(id)r41 containsString:@"{weather}"];
    if (!r42) goto label_0x45417c;
    r43 = hook_or_fn_0x454bd4(@"深圳", @"深圳", @"{weather}", r40);
    r44 = [(id)r43 length];
    r45 = [(id)r41 stringByReplacingOccurrencesOfString:@"{weather}" withString:((r44 == 0) ? @"" : r43)];
    r46 = [self defaultPreviewColor];
    if (!r46) goto label_0x4541b0;
    goto label_0x4541d4;

label_0x4541b0: ;
    r47 = [self previewLbl];
    r48 = [(id)r47 textColor];
    r49 = [self previewLbl];
    r50 = [(id)r49 font];
    r51 = hook_or_fn_0x455198(r45, r50, r48, self[v9]);
    r52 = [self previewLbl];
    r53 = [(id)r52 setAttributedText:r51];
    return;

label_0x45417c: ;
label_0x4541d4: ;
    return;
}

// [0x454268..0x454410]
- (void)handleTokenTap:(id)handleTokenTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v2;
    r1 = [handleTokenTap accessibilityValue];
    r2 = [self field];
    r3 = [(id)r2 text];
    r4 = [((r1 == 0) ? @"" : r1) isEqualToString:@"__CLR__"];
    if (!r4) goto label_0x45430c;
    r5 = [self field];
    r6 = [(id)r5 setText:@""];
    goto label_0x4543c4;

label_0x45430c: ;
    r7 = [((r1 == 0) ? @"" : r1) isEqualToString:@"__BS__"];
    if (!r7) goto label_0x454334;
    r8 = [((r3 == 0) ? @"" : r3) hasSuffix:@"{weather}"];
    if (!r8) goto label_0x454348;
    r9 = [((r3 == 0) ? @"" : r3) length];
    goto label_0x45439c;
    r10 = [((r3 == 0) ? @"" : r3) stringByAppendingString:((r1 == 0) ? @"" : r1)];
    goto label_0x4543ac;
    r11 = [((r3 == 0) ? @"" : r3) hasSuffix:@"{rel}"];
    if (!r11) goto label_0x454360;
    r12 = [((r3 == 0) ? @"" : r3) length];
    goto label_0x45439c;
    r13 = [((r3 == 0) ? @"" : r3) hasSuffix:@"{city}"];
    if (!r13) goto label_0x454378;
    r14 = [((r3 == 0) ? @"" : r3) length];
    goto label_0x45439c;
    r15 = [((r3 == 0) ? @"" : r3) hasSuffix:@"{ip}"];
    if (r15) goto label_0x454394;
    r16 = [((r3 == 0) ? @"" : r3) hasSuffix:@"yyyy"];
    if (!r16) goto label_0x4543e0;
    r17 = [((r3 == 0) ? @"" : r3) length];

label_0x45439c: ;
    r18 = [((r3 == 0) ? @"" : r3) substringToIndex:v2];
    r19 = [self field];
    r20 = [(id)r19 setText:r18];

label_0x4543c8: ;
    r21 = [self updatePreview];
    return;

label_0x4543e0: ;
    r22 = [((r3 == 0) ? @"" : r3) hasSuffix:@" · "];
    r23 = [((r3 == 0) ? @"" : r3) length];
    if (!r22) goto label_0x454400;
    goto label_0x45439c;

label_0x454400: ;
    if (!v0) goto label_0x4543c8;
    r24 = [((r3 == 0) ? @"" : r3) length];
    goto label_0x45439c;

label_0x454334: ;
label_0x454348: ;
label_0x454360: ;
label_0x454378: ;
label_0x454394: ;
label_0x4543ac: ;
label_0x4543c4: ;
    return;
}

// [0x454410..0x45446c]
- (void)handlePresetTap:(id)handlePresetTap {
    DYVal r1, r2, r3;
    r1 = [handlePresetTap accessibilityValue];
    r2 = [self field];
    r3 = [(id)r2 setText:((r1 == 0) ? @"" : r1)];
    [self updatePreview];
    return;
}

// [0x45446c..0x454484]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x454484..0x4544b4]
- (void)handleCancel {
    DYVal r1, r2;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x4544b4..0x454598]
- (void)handleSave {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self field];
    r4 = [(id)r3 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [((r4 == 0) ? @"" : r4) stringByTrimmingCharactersInSet:r5];
    r7 = [self persistCurrentEdits];
    r8 = [self onSave];
    r9 = [self dismissViewControllerAnimated:1 completion:&local_0x0];
    return;
}

// [0x454598..0x4545a4]
- (id)scrollView {
    return self->_scrollView;
}

// [0x4545a4..0x4545d0]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x4545d0..0x4545dc]
- (id)navBarView {
    return self->_navBarView;
}

// [0x4545dc..0x454608]
- (void)setNavBarView:(id)navBarView {
    self->_navBarView = navBarView;
    return;
}

// [0x454608..0x454614]
- (id)field {
    return self->_field;
}

// [0x454614..0x454640]
- (void)setField:(id)field {
    self->_field = field;
    return;
}

// [0x454640..0x45464c]
- (id)previewLbl {
    return self->_previewLbl;
}

// [0x45464c..0x454678]
- (void)setPreviewLbl:(id)previewLbl {
    self->_previewLbl = previewLbl;
    return;
}

// [0x454678..0x454684]
- (id)defaultPreviewColor {
    return self->_defaultPreviewColor;
}

// [0x454684..0x4546b0]
- (void)setDefaultPreviewColor:(id)defaultPreviewColor {
    self->_defaultPreviewColor = defaultPreviewColor;
    return;
}

// [0x4546b0..0x4546bc]
- (NSInteger)colorMode {
    return self->_colorMode;
}

// [0x4546bc..0x4546c8]
- (void)setColorMode:(NSInteger)colorMode {
    self->_colorMode = colorMode;
    return;
}

// [0x4546c8..0x4546d4]
- (id)pickedColor1 {
    return self->_pickedColor1;
}

// [0x4546d4..0x454700]
- (void)setPickedColor1:(id)pickedColor1 {
    self->_pickedColor1 = pickedColor1;
    return;
}

// [0x454700..0x45470c]
- (id)pickedColor2 {
    return self->_pickedColor2;
}

// [0x45470c..0x454738]
- (void)setPickedColor2:(id)pickedColor2 {
    self->_pickedColor2 = pickedColor2;
    return;
}

// [0x454738..0x454744]
- (id)partColors {
    return self->_partColors;
}

// [0x454744..0x454770]
- (void)setPartColors:(id)partColors {
    self->_partColors = partColors;
    return;
}

// [0x454770..0x45477c]
- (id)pickingPartKey {
    return self->_pickingPartKey;
}

// [0x45477c..0x454788]
- (void)setPickingPartKey:(id)pickingPartKey {
    self->_pickingPartKey = pickingPartKey;
    return;
}

// [0x454788..0x454794]
- (NSInteger)pickingTarget {
    return self->_pickingTarget;
}

// [0x454794..0x4547a0]
- (void)setPickingTarget:(NSInteger)pickingTarget {
    self->_pickingTarget = pickingTarget;
    return;
}

// [0x4547a0..0x4547ac]
- (id)colorModeSeg {
    return self->_colorModeSeg;
}

// [0x4547ac..0x4547d8]
- (void)setColorModeSeg:(id)colorModeSeg {
    self->_colorModeSeg = colorModeSeg;
    return;
}

// [0x4547d8..0x4547e4]
- (id)colorPickersRow {
    return self->_colorPickersRow;
}

// [0x4547e4..0x454810]
- (void)setColorPickersRow:(id)colorPickersRow {
    self->_colorPickersRow = colorPickersRow;
    return;
}

// [0x454810..0x45481c]
- (id)partColorsGrid {
    return self->_partColorsGrid;
}

// [0x45481c..0x454848]
- (void)setPartColorsGrid:(id)partColorsGrid {
    self->_partColorsGrid = partColorsGrid;
    return;
}

// [0x454848..0x454854]
- (id)partSwatches {
    return self->_partSwatches;
}

// [0x454854..0x454880]
- (void)setPartSwatches:(id)partSwatches {
    self->_partSwatches = partSwatches;
    return;
}

// [0x454880..0x45488c]
- (id)partHexLabels {
    return self->_partHexLabels;
}

// [0x45488c..0x4548b8]
- (void)setPartHexLabels:(id)partHexLabels {
    self->_partHexLabels = partHexLabels;
    return;
}

// [0x4548b8..0x4548c4]
- (id)color1Btn {
    return self->_color1Btn;
}

// [0x4548c4..0x4548f0]
- (void)setColor1Btn:(id)color1Btn {
    self->_color1Btn = color1Btn;
    return;
}

// [0x4548f0..0x4548fc]
- (id)color1Swatch {
    return self->_color1Swatch;
}

// [0x4548fc..0x454928]
- (void)setColor1Swatch:(id)color1Swatch {
    self->_color1Swatch = color1Swatch;
    return;
}

// [0x454928..0x454934]
- (id)color1HexLbl {
    return self->_color1HexLbl;
}

// [0x454934..0x454960]
- (void)setColor1HexLbl:(id)color1HexLbl {
    self->_color1HexLbl = color1HexLbl;
    return;
}

// [0x454960..0x45496c]
- (id)color2Btn {
    return self->_color2Btn;
}

// [0x45496c..0x454998]
- (void)setColor2Btn:(id)color2Btn {
    self->_color2Btn = color2Btn;
    return;
}

// [0x454998..0x4549a4]
- (id)color2Swatch {
    return self->_color2Swatch;
}

// [0x4549a4..0x4549d0]
- (void)setColor2Swatch:(id)color2Swatch {
    self->_color2Swatch = color2Swatch;
    return;
}

// [0x4549d0..0x4549dc]
- (id)color2HexLbl {
    return self->_color2HexLbl;
}

// [0x4549dc..0x454a08]
- (void)setColor2HexLbl:(id)color2HexLbl {
    self->_color2HexLbl = color2HexLbl;
    return;
}

// [0x454a08..0x454a14]
- (id)gradPreviewLayer {
    return self->_gradPreviewLayer;
}

// [0x454a14..0x454a40]
- (void)setGradPreviewLayer:(id)gradPreviewLayer {
    self->_gradPreviewLayer = gradPreviewLayer;
    return;
}

// [0x454a40..0x454a4c]
- (id)gradPreviewBar {
    return self->_gradPreviewBar;
}

// [0x454a4c..0x454a78]
- (void)setGradPreviewBar:(id)gradPreviewBar {
    self->_gradPreviewBar = gradPreviewBar;
    return;
}

// [0x454a78..0x454a84]
- (id)liveAdjustBtn {
    return self->_liveAdjustBtn;
}

// [0x454a84..0x454ab0]
- (void)setLiveAdjustBtn:(id)liveAdjustBtn {
    self->_liveAdjustBtn = liveAdjustBtn;
    return;
}

// [0x454ab0..0x454abc]
- (id /* block */)onSave {
    return self->_onSave;
}

// [0x454abc..0x454ac8]
- (void)setOnSave:(id /* block */)onSave {
    self->_onSave = onSave;
    return;
}

// [0x454ac8..0x454b4c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
