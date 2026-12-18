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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x454bb0;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%C%@%C");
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x454d1c;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @" ·");
    r5 = DYMsg(r2, @selector(componentsSeparatedByCharactersInSet:), r4);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x454ce8;

label_0x454c88: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x454c98;
    r8 = DYCallSDK(objc_enumerationMutation, r5);

label_0x454c98: ;
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg(v8[0], @selector(stringByTrimmingCharactersInSet:), r9);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x454cd0;
    r12 = DYMsg(r6, @selector(addObject:), r10);
    if ((0 + 1) < r7) goto label_0x454c8c;
    r13 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r13) goto label_0x454c88;
    r14 = DYMsg(r6, @selector(count));
    if (!r14) goto label_0x454d0c;
    r15 = DYMsg(r6, @selector(lastObject));
    goto label_0x454d14;
    r16 = DYMsg(r2, @selector(length));
    r17 = DYMsg(@"DYInsWeatherCache_", @selector(stringByAppendingString:), ((r16 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    r18 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r19 = DYMsg(r18, @selector(dictionaryForKey:), r17);
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"icon");
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, @"icon", &local_0x60);
    if (!(r22 & 1)) goto label_0x454dc8;
    r23 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"icon");
    goto label_0x454dcc;

label_0x454dc8: ;
    r24 = DYMsg(0, @selector(length));
    if (!r24) goto label_0x454dfc;
    r25 = DYMsg(0, @selector(characterAtIndex:), 0);
    if ((r25 + 0x16ff) < 8) goto label_0x454dfc;

label_0x454dfc: ;
    r26 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"ts");
    r27 = DYMsg(r26, @selector(doubleValue));
    r28 = DYCallSDK(CFAbsoluteTimeGetCurrent, r26, @"ts");
    r29 = DYMsg(0, @selector(length));
    if (!r29) goto label_0x454e40;
    if ((d9 - d8) <= 1800) goto label_0x455054;
    if (g_data_0x890540 != -1) goto label_0x455160;
    r30 = DYMsg(r2, @selector(length));
    r31 = DYCallSDK(objc_sync_enter, g_data_0x890530, @"ts");
    r32 = DYMsg(g_data_0x890530, @selector(containsObject:), ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    if ((r32 & 1)) goto label_0x454eb8;
    r33 = DYMsg(g_data_0x890538, @selector(objectForKeyedSubscript:), ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    if (!r33) goto label_0x454ec4;
    r34 = DYCallSDK(CFAbsoluteTimeGetCurrent, r33, ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    r35 = DYMsg(r33, @selector(doubleValue));
    if (d8 <= (d9 - d8)) goto label_0x454ec4;
    r36 = DYCallSDK(objc_sync_exit, g_data_0x890530, ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    goto label_0x455048;

label_0x454ec4: ;
    r37 = DYMsg(g_data_0x890530, @selector(addObject:), ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    r38 = DYCallSDK(objc_sync_exit, g_data_0x890530, ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    r39 = DYMsg(r2, @selector(length));
    if (!r39) goto label_0x454f1c;
    r40 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLPathAllowedCharacterSet));
    r41 = DYMsg(r2, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r40);
    r42 = DYMsg(((r41 == 0) ? DYVal(@"" ) : DYVal(r41)), @selector(length));
    if (!r42) goto label_0x454f48;
    r43 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://wttr.in/%@?format=%%C&lang=zh");
    goto label_0x454f50;

label_0x454f48: ;

label_0x454f50: ;
    r44 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), v2);
    if (!r44) goto label_0x45501c;
    r45 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r44, 1, v4);
    r46 = DYMsg(r45, @selector(setValue:forHTTPHeaderField:), @"curl/8.0", @"User-Agent");
    r47 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r48 = DYMsg(r47, @selector(dataTaskWithRequest:completionHandler:), r45, &local_0x60);
    r49 = DYMsg(r48, @selector(resume));
    goto label_0x45503c;

label_0x45501c: ;
    r50 = DYCallSDK(objc_sync_enter, g_data_0x890530);
    r51 = DYMsg(g_data_0x890530, @selector(removeObject:), ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    r52 = DYCallSDK(objc_sync_exit, g_data_0x890530, ((r30 == 0) ? DYVal(@"__local__" ) : DYVal(r2)));
    r53 = DYMsg(0, @selector(length));
    if (!r53) goto label_0x455068;
    goto label_0x455134;
    r54 = DYMsg(r2, @selector(length));
    if (!r54) goto label_0x45512c;
    r55 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r56 = DYMsg(r55, @selector(dictionaryForKey:), @"DYInsWeatherCache___local__");
    r57 = DYMsg(r56, @selector(objectForKeyedSubscript:), @"icon");
    r58 = DYMsg(objc_getClass("NSString"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r57, r58, @"icon");
    if (!(r59 & 1)) goto label_0x4550e4;
    r60 = DYMsg(r56, @selector(objectForKeyedSubscript:), @"icon");
    goto label_0x4550e8;

label_0x4550e4: ;
    r61 = DYMsg(0, @selector(length));
    if (!r61) goto label_0x45511c;
    r62 = DYMsg(0, @selector(characterAtIndex:), 0);
    if ((r62 + 0x16ff) > 7) goto label_0x45511c;
    goto label_0x455120;

label_0x45511c: ;
    if (!1) goto label_0x455134;

label_0x45512c: ;
    if (stack_chk_guard != v8) goto label_0x455178;
    return @"";

label_0x455160: ;
    r63 = DYCallSDK(dispatch_once, 0x890540, __global_block_0x456acc);
    goto label_0x454e54;

label_0x455178: ;
    goto label_0x455184;
    goto label_0x455184;
    r64 = DYCallSDK(objc_sync_exit, g_data_0x890530);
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
    r1 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg2, arg3);

label_0x455220: ;
    if (!arg2) goto label_0x455240;
    goto label_0x455250;

label_0x455240: ;
    r2 = DYMsg(v9[0xbb0], @selector(whiteColor));

label_0x455250: ;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), (v29 - 0xb0), 2);
    r4 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(length));
    if (!r4) goto label_0x455310;
    r5 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(length));
    if (0 >= r5) goto label_0x45532c;
    r6 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(characterAtIndex:), 0);
    if ((r6 + 0x16ff) < 8) goto label_0x455330;
    if (0x1d22 != (r6 << 3)) goto label_0x4552dc;
    goto label_0x455330;
    r7 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"", (0 + 1));
    goto label_0x455974;

label_0x45532c: ;
    if (!((0 + 1) & 1)) goto label_0x45571c;

label_0x455330: ;
    r8 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(init));
    r9 = DYMsg(r1, @selector(pointSize));
    r10 = DYMsg(r1, @selector(capHeight));
    if (!(0 + 1)) goto label_0x4553dc;
    r11 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(length));
    r12 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithCapacity:), r11);
    r13 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(length));
    if (0 >= r13) goto label_0x45544c;
    r14 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(characterAtIndex:), 0);
    if (@selector(iconOnlyMode) == 0xe910) goto label_0x4553d4;
    r15 = DYMsg(r12, @selector(appendFormat:), @"%C");

label_0x4553d4: ;
    goto label_0x4553a8;

label_0x4553dc: ;
    if (arg3 != 3) goto label_0x455710;
    r16 = DYMsg(v6, @selector(objectForKeyedSubscript:), @"weather");
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x45573c;
    r18 = DYMsg(v6, @selector(objectForKeyedSubscript:), @"weather");
    r19 = hook_or_fn_0x455b30(r18, ((v4 != 0) ? DYVal(v4 ) : DYVal(v0)), @"weather");
    goto label_0x455744;

label_0x45544c: ;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r21 = DYMsg(((v4 != 0) ? DYVal(v4 ) : DYVal(v0)), @selector(length));
    r22 = DYMsg(((v4 != 0) ? DYVal(v4 ) : DYVal(v0)), @selector(enumerateSubstringsInRange:options:usingBlock:), 0, r21, 2);
    r23 = DYMsg(r20, @selector(count));

label_0x4554cc: ;
    if (r23 == 0) goto label_0x455700;
    r24 = DYMsg(r20, @selector(objectAtIndexedSubscript:), 0);
    r25 = DYMsg(r24, @selector(rangeValue));
    if (r23 < 2) goto label_0x455510;
    r26 = DYMsg(v4, @selector(getRed:green:blue:alpha:), &local_0xe8, &local_0xe0, &local_0xd8, &local_0xd0);
    if ((r26 & 1)) goto label_0x455564;
    r27 = DYMsg(v4, @selector(getWhite:alpha:), &local_0xa8, &local_0xd0);
    if (!r27) goto label_0x455564;

label_0x455564: ;
    r28 = DYMsg(v5, @selector(getRed:green:blue:alpha:), &local_0xc8, &local_0xc0, &local_0xb8, &local_0xb0);
    if ((r28 & 1)) goto label_0x4555a0;
    r29 = DYMsg(v5, @selector(getWhite:alpha:), &local_0xa8, &local_0xb0);
    if (!r29) goto label_0x4555a0;

label_0x4555a0: ;
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r31 = DYMsg(((v4 != 0) ? DYVal(v4 ) : DYVal(v0)), @selector(characterAtIndex:), r25);
    if (v1 <= 1) goto label_0x45568c;
    r32 = DYMsg(((v4 != 0) ? DYVal(v4 ) : DYVal(v0)), @selector(substringWithRange:), r25);
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xc0), (v29 - 0xd0), 2);
    r34 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r32, r33);
    r35 = DYMsg(r8, @selector(appendAttributedString:), r34);
    goto label_0x4556e8;

label_0x45568c: ;
    r36 = DYMsg(DYMsg(objc_getClass("NSTextAttachment"), @selector(alloc)), @selector(init));
    r37 = hook_or_fn_0x455a0c(v0, r30);
    r38 = DYMsg(r36, @selector(setImage:), r37);
    r39 = DYMsg(r36, @selector(setBounds:), r37);
    r40 = DYMsg(objc_getClass("NSAttributedString"), @selector(attributedStringWithAttachment:), r36);
    r41 = DYMsg(r8, @selector(appendAttributedString:), r40);
    goto label_0x4554cc;
    goto label_0x455960;
    goto label_0x455748;
    r42 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), r23);
    goto label_0x455974;

label_0x455748: ;

label_0x45574c: ;
    r43 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(length));
    if (0 > r43) goto label_0x45595c;
    r44 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(length));
    if (0 == r44) goto label_0x4557a4;
    r45 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(characterAtIndex:), 0);
    if (w8 < 0x1d22) goto label_0x4557b4;
    goto label_0x455750;

label_0x4557a4: ;
    goto label_0x4557b8;

label_0x4557b4: ;

label_0x4557b8: ;
    if (w8 <= 0x1d22) goto label_0x455834;
    r46 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(substringWithRange:), 0);
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), &local_0xf0, 2);
    r48 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r46, r47);
    r49 = DYMsg(r8, @selector(appendAttributedString:), r48);

label_0x455834: ;
    if (!0) goto label_0x455854;
    if (v0 != 0xe910) goto label_0x4558c4;
    goto label_0x45594c;

label_0x455854: ;
    if (!0) goto label_0x455954;
    r50 = DYMsg(DYMsg(objc_getClass("NSTextAttachment"), @selector(alloc)), @selector(init));
    r51 = hook_or_fn_0x455a0c(((v4 != 0) ? DYVal(v4 ) : DYVal(v0)), ((v4 != 0) ? DYVal(v4 ) : DYVal(v0)));
    r52 = DYMsg(r50, @selector(setImage:), r51);
    r53 = DYMsg(r50, @selector(setBounds:), r51);
    r54 = DYMsg(objc_getClass("NSAttributedString"), @selector(attributedStringWithAttachment:), r50);
    r55 = DYMsg(r8, @selector(appendAttributedString:), r54);
    goto label_0x45594c;

label_0x4558c4: ;
    if (arg3 != 3) goto label_0x455954;
    if (w9 >= 7) goto label_0x45590c;
    r56 = DYMsg(v6, @selector(objectForKeyedSubscript:), DYVal(0x751f18)[(((v4 != 0) ? DYVal(v4 ) : DYVal(v0)) + 0x16ef)]);
    goto label_0x455910;

label_0x45590c: ;
    r57 = DYMsg(0, @selector(length));
    if (!r57) goto label_0x455938;
    r58 = hook_or_fn_0x455b30(0, ((v4 != 0) ? DYVal(v4 ) : DYVal(v0)));
    if (!r57) goto label_0x455948;

label_0x455948: ;

label_0x455954: ;
    goto label_0x45574c;

label_0x455974: ;
    if (stack_chk_guard != v8) goto label_0x4559d0;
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
    r1 = DYMsg(objc_getClass("NSValue"), @selector(valueWithRange:), arg2);
    r2 = DYMsg(arg0[0x20], @selector(addObject:), r1);
    return r1;
}

// [0x455a0c..0x455b30] // Refs: UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIScreen
DYVal hook_or_fn_0x455a0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v3;
    if (!arg1) goto label_0x455a40;
    goto label_0x455a54;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x455a54: ;
    r2 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r3 = DYMsg(r2, @selector(setOpaque:), 0);
    r4 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r5 = DYMsg(r4, @selector(scale));
    r6 = DYMsg(r2, @selector(setScale:), 0);
    r7 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r2, v3);
    r8 = DYMsg(r7, @selector(imageWithActions:), &local_0x8);
    r9 = DYMsg(r8, @selector(imageWithRenderingMode:), 1);
    return r9;

label_0x455a40: ;
    return (DYVal)DYVal();
}

// [0x455b30..0x455c48] // Refs: NSCharacterSet, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x455b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0xc;
    DYVal v30, v4, v5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x455c1c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(uppercaseString));
    r6 = DYMsg(r5, @selector(hasPrefix:), @"#");
    if (!r6) goto label_0x455bb8;
    r7 = DYMsg(r5, @selector(substringFromIndex:), 1);
    r8 = DYMsg(r7, @selector(length));
    if (r8 != 6) goto label_0x455c28;
    r9 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r7);
    r10 = DYMsg(r9, @selector(scanHexInt:), &local_0xc);
    if (!(r10 & 1)) goto label_0x455c28;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, arg3, v4, v5);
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
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(arg0[0x20], @selector(CGColor));
    r3 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r2, v30, arg3);
    r4 = DYMsg(arg0[0x20], @selector(CGColor));
    r5 = DYCallSDK(CGContextSetFillColorWithColor, r1, r4, v30, arg3);
    r6 = DYCallSDK(CGContextSetLineCap, r1, 1, v30, arg3);
    r7 = DYCallSDK(CGContextSetLineJoin, r1, 1, v30, arg3);
    r8 = DYCallSDK(CGContextSetLineWidth, r1, 1, v30, arg3);
    if ((arg0[0x30] + -59649) > 6) goto label_0x455f18;
    return ((0x455d18 + (DYVal(0x5c23c0)[(arg0[0x30] + -59649)] << 2)))(&local_0x8, 1, v30, arg3);
    r9 = DYCallSDK(CGContextStrokeEllipseInRect, r1, 1, v30, arg3);
    if (!8) goto label_0x456268;

label_0x455d68: ;
    r10 = ___sincos_stret();
    r11 = DYCallSDK(CGContextMoveToPoint, r1);
    r12 = DYCallSDK(CGContextAddLineToPoint, r1);
    if ((8 - 1)) goto label_0x455d68;
    goto label_0x456268;
    r13 = (DYVal(&local_0x8[0x10]))(&local_0x8);
    r14 = DYCallSDK(CGContextMoveToPoint, r1);
    r15 = DYCallSDK(CGContextAddLineToPoint, r1);
    r16 = DYCallSDK(CGContextAddLineToPoint, r1);
    goto label_0x456264;
    goto label_0x456138;
    r17 = (DYVal(&local_0x8[0x10]))(&local_0x8);

label_0x455ee4: ;
    if (0 == 24) goto label_0x456268;
    r18 = DYCallSDK(CGContextMoveToPoint, r1);
    r19 = DYCallSDK(CGContextAddLineToPoint, r1);
    goto label_0x455ee4;

label_0x455f18: ;
    r20 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r21 = DYMsg(r20, @selector(moveToPoint:), v2);
    r22 = DYMsg(r20, @selector(addLineToPoint:), v2);
    r23 = DYMsg(r20, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 0, v3, v4, v5, v6);
    r24 = DYMsg(r20, @selector(setLineWidth:), 0);
    r25 = DYMsg(r20, @selector(setLineCapStyle:), 1);
    r26 = DYMsg(r20, @selector(stroke));
    r27 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r28 = DYMsg(r27, @selector(moveToPoint:), 1);
    r29 = DYMsg(r27, @selector(addLineToPoint:), 1);
    r30 = DYMsg(r27, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r31 = DYMsg(r27, @selector(setLineWidth:), 1);
    r32 = DYMsg(r27, @selector(setLineCapStyle:), 1);
    r33 = DYMsg(r27, @selector(stroke));
    goto label_0x45626c;
    r34 = DYCallSDK(CGContextAddArc, r20, 0, 1);
    r35 = DYCallSDK(CGContextStrokePath, r20, 0, 1);

label_0x4560c8: ;
    if (0 == 24) goto label_0x45610c;
    r36 = ___sincos_stret();
    r37 = DYCallSDK(CGContextMoveToPoint, r20);
    r38 = DYCallSDK(CGContextAddLineToPoint, r20);
    goto label_0x4560c8;
    r39 = DYCallSDK(CGContextStrokePath, r20);

label_0x456138: ;
    r40 = (DYVal(&local_0x8[0x10]))(&local_0x8);
    goto label_0x45626c;
    if (!3) goto label_0x4561b0;

label_0x45617c: ;
    r41 = ___sincos_stret();
    r42 = DYCallSDK(CGContextMoveToPoint, r20);
    r43 = DYCallSDK(CGContextAddLineToPoint, r20);
    if ((3 - 1)) goto label_0x45617c;
    r44 = DYCallSDK(CGContextStrokePath, r20);
    r45 = DYCallSDK(CGContextFillEllipseInRect, r20);
    goto label_0x45626c;
    r46 = DYCallSDK(CGContextMoveToPoint, r20);
    r47 = DYCallSDK(CGContextAddLineToPoint, r20);
    r48 = DYCallSDK(CGContextMoveToPoint, r20);
    r49 = DYCallSDK(CGContextAddLineToPoint, r20);
    r50 = DYCallSDK(CGContextMoveToPoint, r20);
    r51 = DYCallSDK(CGContextAddLineToPoint, r20);
    r52 = DYCallSDK(CGContextStrokePath, r20);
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
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r5 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r6 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r7 = DYMsg(r1, @selector(closePath));
    r8 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r9 = DYMsg(r1, @selector(setLineCapStyle:), 1);
    r10 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r11 = DYMsg(r1, @selector(stroke));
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
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x456470;
    r3 = DYMsg(arg2, @selector(statusCode));
    if (arg3) goto label_0x456474;
    if ((r3 - 0xc8) > 0x63) goto label_0x456474;
    r4 = DYMsg(arg1, @selector(length));
    if (!r4) goto label_0x456470;
    r5 = DYMsg(arg1, @selector(length));
    if (r5 > 0x9f) goto label_0x456470;
    r6 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), arg1, 4);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x456464;
    r8 = DYMsg(r6, @selector(containsString:), @"<html");
    if ((r8 & 1)) goto label_0x456464;
    r9 = DYMsg(r6, @selector(containsString:), @"Unknown");
    if (!(r9 & 1)) goto label_0x4565a8;

label_0x456464: ;
    goto label_0x456474;

label_0x456470: ;

label_0x456474: ;
    r10 = DYCallSDK(objc_sync_enter, g_data_0x890530);
    r11 = DYMsg(g_data_0x890530, @selector(removeObject:), arg0[0x20]);
    r12 = DYMsg(0, @selector(length));
    if (r12) goto label_0x4564dc;
    r13 = DYCallSDK(CFAbsoluteTimeGetCurrent, r12, arg0[0x20]);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 180));
    r15 = DYMsg(g_data_0x890538, @selector(setObject:forKeyedSubscript:), r14, arg0[0x20]);
    r16 = DYCallSDK(objc_sync_exit, g_data_0x890530, r14, arg0[0x20]);
    r17 = DYMsg(0, @selector(length));
    if (!r17) goto label_0x456588;
    r18 = DYMsg(@"DYInsWeatherCache_", @selector(stringByAppendingString:), arg0[0x20]);
    r19 = DYCallSDK(CFAbsoluteTimeGetCurrent, r18, arg0[0x20], arg0[0x20]);
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 180));
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r22 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r23 = DYMsg(r22, @selector(setObject:forKey:), r21, r18);
    r24 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x456868, r21, r18);
    if (stack_chk_guard != stack_chk_guard) goto label_0x456744;
    return arg1;
    r25 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r26 = DYMsg(((r21 == 0) ? DYVal(@"" ) : DYVal(r21)), @selector(stringByTrimmingCharactersInSet:), r25);
    r27 = DYMsg(r26, @selector(lowercaseString));
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x456640;
    r29 = DYMsg(r27, @selector(containsString:), @"雷");
    if ((r29 & 1)) goto label_0x456634;
    r30 = DYMsg(r27, @selector(containsString:), @"thunder");
    if ((r30 & 1)) goto label_0x456634;
    r31 = DYMsg(r27, @selector(containsString:), @"storm");
    if (!(r31 & 1)) goto label_0x456650;

label_0x456634: ;
    goto label_0x456644;

label_0x456640: ;
    goto label_0x456468;

label_0x456650: ;
    r32 = DYMsg(r27, @selector(containsString:), @"雪");
    if ((r32 & 1)) goto label_0x456690;
    r33 = DYMsg(r27, @selector(containsString:), @"snow");
    if ((r33 & 1)) goto label_0x456690;
    r34 = DYMsg(r27, @selector(containsString:), @"sleet");
    if ((r34 & 1)) goto label_0x456690;
    r35 = DYMsg(r27, @selector(containsString:), @"blizzard");
    if (!(r35 & 1)) goto label_0x45669c;

label_0x456690: ;
    goto label_0x456644;

label_0x45669c: ;
    r36 = DYMsg(r27, @selector(containsString:), @"雨");
    if ((r36 & 1)) goto label_0x4566dc;
    r37 = DYMsg(r27, @selector(containsString:), @"rain");
    if ((r37 & 1)) goto label_0x4566dc;
    r38 = DYMsg(r27, @selector(containsString:), @"drizzle");
    if ((r38 & 1)) goto label_0x4566dc;
    r39 = DYMsg(r27, @selector(containsString:), @"shower");
    if (!(r39 & 1)) goto label_0x4566e8;

label_0x4566dc: ;
    goto label_0x456644;

label_0x4566e8: ;
    r40 = DYMsg(r27, @selector(containsString:), @"雾");
    if ((r40 & 1)) goto label_0x456738;
    r41 = DYMsg(r27, @selector(containsString:), @"霾");
    if ((r41 & 1)) goto label_0x456738;
    r42 = DYMsg(r27, @selector(containsString:), @"fog");
    if ((r42 & 1)) goto label_0x456738;
    r43 = DYMsg(r27, @selector(containsString:), @"mist");
    if ((r43 & 1)) goto label_0x456738;
    r44 = DYMsg(r27, @selector(containsString:), @"haze");
    if (!(r44 & 1)) goto label_0x456748;

label_0x456738: ;
    goto label_0x456644;

label_0x456744: ;

label_0x456748: ;
    r45 = DYMsg(r27, @selector(containsString:), @"风");
    if ((r45 & 1)) goto label_0x456778;
    r46 = DYMsg(r27, @selector(containsString:), @"wind");
    if ((r46 & 1)) goto label_0x456778;
    r47 = DYMsg(r27, @selector(containsString:), @"gale");
    if (!(r47 & 1)) goto label_0x456784;

label_0x456778: ;
    goto label_0x456644;

label_0x456784: ;
    r48 = DYMsg(r27, @selector(containsString:), @"多云");
    if ((r48 & 1)) goto label_0x4567a4;
    r49 = DYMsg(r27, @selector(containsString:), @"partly");
    if (!(r49 & 1)) goto label_0x4567b0;

label_0x4567a4: ;
    goto label_0x456644;

label_0x4567b0: ;
    r50 = DYMsg(r27, @selector(containsString:), @"few cloud");
    if ((r50 & 1)) goto label_0x456644;
    r51 = DYMsg(r27, @selector(containsString:), @"阴");
    if ((r51 & 1)) goto label_0x4567fc;
    r52 = DYMsg(r27, @selector(containsString:), @"cloud");
    if ((r52 & 1)) goto label_0x4567fc;
    r53 = DYMsg(r27, @selector(containsString:), @"overcast");
    if (!(r53 & 1)) goto label_0x456808;

label_0x4567fc: ;
    goto label_0x456644;

label_0x456808: ;
    r54 = DYMsg(r27, @selector(containsString:), @"晴");
    if (!(r54 & 1)) goto label_0x456824;
    goto label_0x456644;

label_0x456824: ;
    r55 = DYMsg(r27, @selector(containsString:), @"clear");
    if ((r55 & 1)) goto label_0x456644;
    r56 = DYMsg(r27, @selector(containsString:), @"sun");
    goto label_0x456644;
    r57 = DYCallSDK(objc_sync_exit, r21, @"sun");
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
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x456884, arg2, arg3);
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
    r17 = DYMsg(g_data_0x88fdc0, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r18) goto label_0x456940;

label_0x45690c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x45691c;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x42656c((*DYVal(v8))[0], 0);
    if ((0 + 1) < r18) goto label_0x456910;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r21) goto label_0x45690c;
    r22 = hook_or_fn_0x45edbc(r17, 0, &local_0x80, (v29 - 0xc8));
    if ((r22 & 1)) goto label_0x4569d4;
    r23 = DYMsg(g_data_0x890360, @selector(allObjects));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r24) goto label_0x4569d0;

label_0x45697c: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x45698c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x45698c: ;
    r26 = DYMsg(objc_getClass("DIInsFloatingRepostBubbleView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r26);
    if (!(r27 & 1)) goto label_0x4569b8;
    r28 = DYMsg(v8[0], @selector(stopFloatingAnimation));
    r29 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r24) goto label_0x456980;
    r30 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r30) goto label_0x45697c;
    r31 = DYMsg(g_data_0x8903d8, @selector(allObjects));
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r32) goto label_0x456a28;

label_0x4569fc: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x456a0c;
    r33 = DYCallSDK(objc_enumerationMutation, r31);
    r34 = hook_or_fn_0x44add8((*DYVal(v8))[0]);
    if ((0 + 1) < r32) goto label_0x456a00;
    r35 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r35) goto label_0x4569fc;
    r36 = DYMsg(g_data_0x8903e0, @selector(allObjects));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r37) goto label_0x456a84;

label_0x456a54: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x456a64;
    r38 = DYCallSDK(objc_enumerationMutation, r36);
    r39 = hook_or_fn_0x449cf8((*DYVal(v8))[0]);
    if ((0 + 1) < r37) goto label_0x456a58;
    r40 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r40) goto label_0x456a54;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x456ac8;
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
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x890530 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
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
    if (!(*DYVal(0x8904f0))) goto label_0x456b94;
    r2 = DYMsg((*DYVal(0x8904f0)), @selector(removeFromSuperview));
    (*DYVal(0x8904f0)) = /* weak */ 0;
    r3 = DYMsg(arg1, @selector(copy));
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
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, arg2, arg3);
    r5 = DYMsg(r2, @selector(safeAreaInsets));
    r6 = DYMsg(DYMsg(objc_getClass("DIInsLiveInfoHUD"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 62, d2, 296));
    r7 = DYMsg(arg0[0x28], @selector(length));
    if (!r7) goto label_0x456c80;
    r8 = DYMsg(r6, @selector(selectTabByID:), arg0[0x28]);
    r9 = DYMsg(r6, @selector(setAlpha:), 0.0);
    r10 = DYCallSDK(CGAffineTransformMakeScale, r9, v30, arg0[0x28], arg3);
    r11 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r12 = DYMsg(r2, @selector(addSubview:), r6);
    r13 = DYMsg(r2, @selector(bringSubviewToFront:), r6);
    (*DYVal(0x8904f0)) = /* weak */ r6;
    r14 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r15 = DYMsg(r14, @selector(postNotificationName:object:), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    r16 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6);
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
    r2 = DYMsg(arg0, @selector(navigationController));
    r3 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(parentViewController));
    if (!r3) goto label_0x456da8;
    r4 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(parentViewController));
    r5 = DYMsg(r4, @selector(presentingViewController));
    if (!r5) goto label_0x456da8;
    r6 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(parentViewController));

label_0x456da8: ;
    r7 = DYMsg(r6, @selector(presentingViewController));
    if (!r7) goto label_0x456e00;
    r8 = DYMsg(r6, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x28);
    goto label_0x456e70;
    return (arg1[0x10])(arg1, 1, &local_0x28);
    goto label_0x456e78;

label_0x456e00: ;
    r9 = DYMsg(arg0, @selector(navigationController));
    if (!r9) goto label_0x456e3c;
    r10 = DYMsg(arg0, @selector(navigationController));
    r11 = DYMsg(r10, @selector(popToRootViewControllerAnimated:), 1);
    r12 = DYCallSDK(dispatch_time, 0, 0xaba9500, 1);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x0);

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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r3) goto label_0x457078;

label_0x456f18: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x456f28;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x456f4c;
    r7 = DYMsg((*DYVal(v8))[0], @selector(activationState));
    if (!r7) goto label_0x456f58;
    if ((0 + 1) < r3) goto label_0x456f1c;
    goto label_0x457060;
    r8 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r9) goto label_0x456fdc;

label_0x456f80: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x456f90;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x456f90: ;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x456fc4;
    r12 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x456fc4;
    r13 = DYMsg(v8[0], @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13);
    if (d0 < d9) goto label_0x456fc4;
    r15 = DYMsg(v8[0], @selector(isKeyWindow));
    if ((r15 & 1)) goto label_0x4570b0;
    if ((0 + 1) < r9) goto label_0x456f84;
    r16 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r16) goto label_0x456f80;
    r17 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r18) goto label_0x457054;

label_0x457004: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x457014;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r20 & 1)) goto label_0x45703c;
    r21 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x45703c;
    r22 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r23 = DYCallSDK(CGRectGetWidth, r22);
    if (d0 >= d9) goto label_0x4570b0;
    if ((0 + 1) < r18) goto label_0x457008;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r24) goto label_0x457004;
    goto label_0x456f48;

label_0x457060: ;
    r25 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r25) goto label_0x456f18;
    r26 = DYMsg(arg0, @selector(view));
    r27 = DYMsg(r26, @selector(window));
    if (!r27) goto label_0x4570e0;
    goto label_0x4570bc;
    if (stack_chk_guard != v8) goto label_0x457108;
    return r27;

label_0x4570e0: ;
    r28 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r29 = DYMsg(r28, @selector(keyWindow));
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
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x457130..0x457224] // Refs: NSString, UITraitCollection
DYVal hook_or_fn_0x457130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!arg0) goto label_0x45720c;
    r1 = DYMsg(objc_getClass("UITraitCollection"), @selector(currentTraitCollection));
    r2 = DYMsg(arg0, @selector(resolvedColorWithTraitCollection:), r1);
    r3 = DYMsg(r2, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    if ((r3 & 1)) goto label_0x4571b0;
    r4 = DYMsg(r2, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r4) goto label_0x4571b0;

label_0x4571b0: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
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
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x4572e4;
    r3 = DYMsg(arg0, @selector(window));
    r4 = DYMsg(r3, @selector(windowScene));
    if (!r4) goto label_0x4572e4;
    r5 = DYMsg(arg0, @selector(window));
    r6 = DYMsg(r5, @selector(windowScene));
    r7 = DYMsg(r6, @selector(traitCollection));
    r8 = DYMsg(r7, @selector(userInterfaceStyle));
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsStyleFeedDateColorMode");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x457338..0x4573bc] // Keys: DYInsStyleFeedDateColor1Hex | Refs: NSUserDefaults, UIColor
DYVal hook_or_fn_0x457338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsStyleFeedDateColor1Hex");
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"DYInsStyleFeedDateColor1Hex", arg3, v4, v5);
    r4 = hook_or_fn_0x455b30(r2, r3, @"DYInsStyleFeedDateColor1Hex", arg3);
    return r4;
}

// [0x4573bc..0x457448] // Keys: DYInsStyleFeedDateColor2Hex | Refs: NSUserDefaults, UIColor
DYVal hook_or_fn_0x4573bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsStyleFeedDateColor2Hex");
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"DYInsStyleFeedDateColor2Hex", arg3, v4, v5);
    r4 = hook_or_fn_0x455b30(r2, r3, @"DYInsStyleFeedDateColor2Hex", arg3);
    return r4;
}

// [0x457448..0x4574a4] // Keys: DYInsStyleFeedDatePartColors | Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x457448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"DYInsStyleFeedDatePartColors");
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleFeedDatePartColors", arg3);
    return ((cond != 0) ? DYVal(r2 ) : DYVal(NSDictionary0__struct));
}

// [0x4574a4..0x457528] // Keys: DYInsStyleFeedDateCustomFmt | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x4574a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsStyleFeedDateCustomFmt");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleFeedDateCustomFmt", arg3);
    if (!(r4 & 1)) goto label_0x457514;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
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
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(setBackgroundColor:), arg0[0x20]);
    r3 = DYMsg(r1, @selector(layer));
    r4 = DYMsg(r3, @selector(setCornerRadius:), 12);
    r5 = DYMsg(r1, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderWidth:), 0.5);
    r9 = DYMsg(arg0[0x28], @selector(CGColor));
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderColor:), r9);
    r12 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), arg0[0x30], v4, 64);
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 11, 26, 26));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 13);
    r16 = DYMsg(r13, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderWidth:), 1.5);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg0[0x30], v4);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(r13, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderColor:), r19);
    r22 = DYMsg(r13, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(r1, @selector(addSubview:), r13);
    r24 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 7, 26, 16));
    r25 = DYMsg(r24, @selector(setTag:), 101);
    r26 = DYMsg(r24, @selector(setText:), arg1);
    r27 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg1, v4);
    r28 = DYMsg(r24, @selector(setFont:), r27);
    r29 = DYMsg(r24, @selector(setTextColor:), arg0[0x38]);
    r30 = DYMsg(r24, @selector(setUserInteractionEnabled:), 0);
    r31 = DYMsg(r1, @selector(addSubview:), r24);
    r32 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12.5, 24, 26, 15));
    r33 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), r24, v4);
    r34 = DYMsg(r32, @selector(setFont:), r33);
    r35 = DYMsg(r32, @selector(setTextColor:), arg0[0x40]);
    r36 = DYMsg(r32, @selector(setUserInteractionEnabled:), 0);
    r37 = DYMsg(r1, @selector(addSubview:), r32);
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
    r1 = DYCallSDK(NSSelectorFromString, @"isLightTheme", arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"isDarkTheme", arg1, arg2, arg3);
    r3 = DYMsg(@[@"AWEUIThemeManager", @"DUXThemeManager", @"AWEThemeManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x457880;

label_0x4577fc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x45780c;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"AWEUIThemeManager", @"DUXThemeManager", @"AWEThemeManager"]);
    if (!DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x45786c;
    r5 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r1);
    if (!(r5 & 1)) goto label_0x457844;
    r6 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r1, v2);
    goto label_0x457888;
    if (r1 != 1) goto label_0x4578b8;
    r7 = DYCallSDK(objc_begin_catch, r6, r1);
    r8 = DYCallSDK(objc_end_catch, r7, r1);

label_0x457844: ;
    r9 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r2);
    if (!(r9 & 1)) goto label_0x45786c;
    r10 = DYMsg(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r2, v2);
    goto label_0x457898;
    if (r2 != 1) goto label_0x4578b8;
    r11 = DYCallSDK(objc_begin_catch, r10, r2);
    r12 = DYCallSDK(objc_end_catch, r11, r2);
    if ((0 + 1) < r3) goto label_0x457800;
    r13 = DYMsg(@[@"AWEUIThemeManager", @"DUXThemeManager", @"AWEThemeManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x4577fc;

label_0x457880: ;
    goto label_0x4578a4;

label_0x457888: ;
    goto label_0x4578a4;

label_0x457898: ;
    if (stack_chk_guard != 1) goto label_0x4578b4;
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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x457968;

label_0x45790c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x45791c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x457954;
    r7 = DYMsg((*DYVal(v8))[0], @selector(activationState));
    if (r7) goto label_0x457954;
    r8 = DYMsg((*DYVal(v8))[0], @selector(traitCollection));
    r9 = DYMsg(r8, @selector(userInterfaceStyle));
    if (r9) goto label_0x457998;
    if ((0 + 1) < r3) goto label_0x457910;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x45790c;
    r11 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r12 = DYMsg(r11, @selector(traitCollection));
    r13 = DYMsg(r12, @selector(userInterfaceStyle));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4579b4;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (arg0 == r1) goto label_0x458344;
    goto label_0x458388;

label_0x458344: ;
    r2 = hook_or_fn_0x45baec(arg3);
    if (!r2) goto label_0x458388;
    r3 = hook_or_fn_0x45bbe0(arg3, arg2);
    if ((g_data_0x88bf0f & 1)) goto label_0x458388;
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r4) goto label_0x458378;
    r5 = DYins_HookGate_FlushDeferredModules(r4, arg2);
    goto label_0x458388;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x45bcb0);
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
    r1 = DYCallSDK(class_copyMethodList, v0, &local_0xc);
    if (0 >= 0) goto label_0x4583d8;
    r2 = DYCallSDK(method_getName, r1[0], &local_0xc);
    if (r2 != arg1) goto label_0x4583c0;
    goto label_0x4583e4;
    r3 = DYCallSDK(free, r1, &local_0xc);
    r4 = DYCallSDK(class_getSuperclass, v0, &local_0xc);
    goto label_0x4583b0;
    if (arg0 == v0) goto label_0x458404;
    r5 = DYCallSDK(method_getImplementation, r1[0], &local_0xc);
    *arg3 = r5;
    r6 = DYCallSDK(method_getTypeEncoding, r1[0], &local_0xc);
    DYCallSDK(class_addMethod, arg0, arg1, arg2, r6);
    goto label_0x45840c;
    DYCallSDK(method_setImplementation, arg0, arg2, arg2, r6);
    *arg3 = arg0;
    r7 = DYCallSDK(free, r1, arg2, arg2, r6);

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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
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
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r2, __global_block_0x45b944);
    return r1;
}

// [0x4584fc..0x458548]
DYVal hook_or_fn_0x4584fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890560 != -1) goto label_0x458530;

label_0x458518: ;
    return g_data_0x890558;

label_0x458530: ;
    r1 = DYCallSDK(dispatch_once, 0x890560, __global_block_0x45b7c0);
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0[0x20]);
    if (r2) goto label_0x4585f4;
    r3 = DYMsg(r1, @selector(setInteger:forKey:), arg0[0x38], arg0[0x20]);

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
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ / %@");
    r4 = hook_or_fn_0x4c2740(@"DYInsStyleTopBarReelsTitle", @"Ins顶栏重命名", r3, __global_block_0x458a10);
    return r4;
}

// [0x4588b8..0x458964] // Keys: DYInsStyleTopBarReelsTitle | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x4588b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsStyleTopBarReelsTitle");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleTopBarReelsTitle", arg3);
    if (!(r4 & 1)) goto label_0x45893c;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsStyleTopBarFriendsTitle");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsStyleTopBarFriendsTitle", arg3);
    if (!(r4 & 1)) goto label_0x4589e8;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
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
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"Ins顶栏重命名", @"分别自定义顶栏「Reels」与「好友」文字，留空恢复默认", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x458dbc);
    r3 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x458d4c);
    r4 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r5 = DYMsg(r1, @selector(addAction:), r4);
    r6 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r7 = DYMsg(r1, @selector(addAction:), r6);
    if (!arg2) goto label_0x458afc;
    r8 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return arg2;

label_0x458afc: ;
    return (DYVal)DYVal();
}

// [0x458b18..0x458d4c] // Keys: DYInsStyleTopBarFriendsTitle, DYInsStyleTopBarReelsTitle | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x458b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(arg0[0x20], @selector(textFields));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 1);
    r8 = DYMsg(r7, @selector(text));
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg(r8, @selector(stringByTrimmingCharactersInSet:), r9);
    r11 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (r11 < 17) goto label_0x458c4c;
    r12 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(substringToIndex:), 16);
    r13 = DYMsg(((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), @selector(length));
    if (r13 < 17) goto label_0x458c74;
    r14 = DYMsg(((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), @selector(substringToIndex:), 16);

label_0x458c74: ;
    r15 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r16 = DYMsg(r15, @selector(setObject:forKey:), r12, @"DYInsStyleTopBarReelsTitle");
    r17 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r18 = DYMsg(r17, @selector(setObject:forKey:), r14, @"DYInsStyleTopBarFriendsTitle");
    r19 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r20 = DYMsg(r19, @selector(synchronize));
    r21 = hook_or_fn_0x4588b8(r19, r14, @"DYInsStyleTopBarFriendsTitle");
    r22 = hook_or_fn_0x458964(r21, r14, @"DYInsStyleTopBarFriendsTitle");
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ / %@");
    r24 = DYMsg(arg0[0x28], @selector(setDetail:), r23);
    r25 = hook_or_fn_0x4b5278(r21, r23, @"DYInsStyleTopBarFriendsTitle");
    r26 = hook_or_fn_0x45686c(r25, r23, @"DYInsStyleTopBarFriendsTitle");
    return r12;

label_0x458c4c: ;
    return (DYVal)DYVal();
}

// [0x458d4c..0x458dbc] // GlobalBlock struct @ 0x74daa8 | Keys: DYInsStyleTopBarFriendsTitle | Refs: NSUserDefaults
DYVal __global_block_invoke_0x458d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"好友 自定义文字（默认 好友）");
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"DYInsStyleTopBarFriendsTitle");
    r4 = DYMsg(arg1, @selector(setText:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    r5 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x458dbc..0x458e2c] // GlobalBlock struct @ 0x74da88 | Keys: DYInsStyleTopBarReelsTitle | Refs: NSUserDefaults
DYVal __global_block_invoke_0x458dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"Reels 自定义文字（默认 Reels）");
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"DYInsStyleTopBarReelsTitle");
    r4 = DYMsg(arg1, @selector(setText:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    r5 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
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
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsStyleTopBarAlwaysVisible");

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
    if (!(*DYVal(0x8904e0))) goto label_0x459420;
    r2 = DYMsg((*DYVal(0x8904e0)), @selector(removeFromSuperview));
    (*DYVal(0x8904e0)) = /* weak */ 0;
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
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, arg2, arg3);
    r5 = DYMsg(r2, @selector(safeAreaInsets));
    r6 = DYMsg(DYMsg(objc_getClass("DIInsLiveRightStackHUD"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 68, d2, 238));
    r7 = DYMsg(r6, @selector(setAlpha:), 0.0);
    r8 = DYCallSDK(CGAffineTransformMakeScale, r7, v30, arg2, arg3);
    r9 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r10 = DYMsg(r2, @selector(addSubview:), r6);
    r11 = DYMsg(r2, @selector(bringSubviewToFront:), r6);
    (*DYVal(0x8904e0)) = /* weak */ r6;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(postNotificationName:object:), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    r14 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6);
    return r2;

label_0x459554: ;
    return (DYVal)DYVal();
}

// [0x459560..0x459584]
DYVal hook_or_fn_0x459560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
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
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"间距%ld X%+ld Y%+ld");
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
    if (!(*DYVal(0x8904e8))) goto label_0x45969c;
    r2 = DYMsg((*DYVal(0x8904e8)), @selector(removeFromSuperview));
    (*DYVal(0x8904e8)) = /* weak */ 0;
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
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30, arg2, arg3);
    r5 = DYMsg(r2, @selector(safeAreaInsets));
    r6 = DYMsg(DYMsg(objc_getClass("DIInsLiveRightSpacingHUD"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 68, d2, 192));
    r7 = DYMsg(r6, @selector(setAlpha:), 0.0);
    r8 = DYCallSDK(CGAffineTransformMakeScale, r7, v30, arg2, arg3);
    r9 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r10 = DYMsg(r2, @selector(addSubview:), r6);
    r11 = DYMsg(r2, @selector(bringSubviewToFront:), r6);
    (*DYVal(0x8904e8)) = /* weak */ r6;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(postNotificationName:object:), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    r14 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6);
    return r2;

label_0x4597d0: ;
    return (DYVal)DYVal();
}

// [0x4597dc..0x459800]
DYVal hook_or_fn_0x4597dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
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
    r2 = DYMsg(r1, @selector(length));
    r3 = hook_or_fn_0x4c2740(@"DYInsStyleFeedDateCustomFmt", @"时间与属地", ((r2 == 0) ? DYVal(@"yyyy-MM-dd HH) : DYVal(mm" : r1)), __global_block_0x459a10);
    return r3;
}

// [0x459a10..0x459a90] // GlobalBlock struct @ 0x74d478 | Refs: DIDateFormatEditorViewController
DYVal __global_block_invoke_0x459a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DIDateFormatEditorViewController"), @selector(new));
    r2 = DYMsg(r1, @selector(setModalPresentationStyle:), 0);
    r3 = DYMsg(r1, @selector(setOnSave:), &local_0x8);
    if (!arg2) goto label_0x459a78;
    r4 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return arg1;

label_0x459a78: ;
    return (DYVal)DYVal();
}

// [0x459a90..0x459b1c] // Keys: DYInsStyleFeedDateCustomFmt | Refs: NSUserDefaults
DYVal hook_or_fn_0x459a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), @"DYInsStyleFeedDateCustomFmt");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(arg1, @selector(length));
    r6 = DYMsg(arg0[0x20], @selector(setDetail:), ((r5 == 0) ? DYVal(@"yyyy-MM-dd HH) : DYVal(mm" : arg1)));
    r7 = hook_or_fn_0x4b5278(arg1, arg1, ((r5 == 0) ? DYVal(@"yyyy-MM-dd HH) : DYVal(mm" : arg1)), @"DYInsStyleFeedDateCustomFmt");
    return hook_or_fn_0x45686c(r7, arg1, ((r5 == 0) ? DYVal(@"yyyy-MM-dd HH) : DYVal(mm" : arg1)), @"DYInsStyleFeedDateCustomFmt");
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsStyleFeedUI");
    if (!r2) goto label_0x459d8c;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsXStyleEnabled");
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
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsXStyleEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x487404(r2, arg1, 0, @"DYInsXStyleEnabled");
    r4 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsXStyleEnabled");
    r5 = hook_or_fn_0x4b5278(r4, arg1, 0, @"DYInsXStyleEnabled");
    return hook_or_fn_0x37222c(@"Ins 播放页交互与布局", 1, 0, @"DYInsXStyleEnabled");
}

// [0x459de4..0x459e10] // Keys: DYInsStyleFeedUI
DYVal hook_or_fn_0x459de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleFeedUI");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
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
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDateFormatEditorViewController")), @selector(dealloc));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDateFormatEditorViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(view));
    r3 = hook_or_fn_0x457224(r2, @selector(viewDidLoad));
    if (!(r3 & 1)) goto label_0x451c18;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x451cbc;

label_0x451c18: ;
    r9 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x451cbc: ;
    r14 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r15 = DYMsg(self, @selector(view));
    r16 = DYMsg(r15, @selector(setBackgroundColor:), r9);
    r17 = DYMsg(self, @selector(view));
    r18 = DYMsg(r17, @selector(bounds));
    r19 = DYCallSDK(CGRectGetWidth, r18, r9);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYCallSDK(CGRectGetHeight, r21, r9);
    if (d10 <= 260) goto label_0x451d58;
    r23 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r24 = DYMsg(r23, @selector(bounds));
    r25 = DYCallSDK(CGRectGetWidth, r24, r9);

label_0x451d58: ;
    if (d14 <= 400) goto label_0x451d8c;
    r26 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r27 = DYMsg(r26, @selector(bounds));
    r28 = DYCallSDK(CGRectGetHeight, r27);

label_0x451d8c: ;
    r29 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r30 = DYMsg(r29, @selector(connectedScenes));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x318, 16);
    if (!r31) goto label_0x451eb8;

label_0x451de0: ;

label_0x451de4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x451df4;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x451df4: ;
    r33 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r33);
    if (!(r34 & 1)) goto label_0x451e9c;
    r35 = DYMsg(v8[0], @selector(windows));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x298, 16);
    if (!r36) goto label_0x451e88;

label_0x451e44: ;

label_0x451e48: ;
    if ((*DYVal(v8)) == (*&local_0x140)) goto label_0x451e58;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x451e58: ;
    r38 = DYMsg(v8[0], @selector(isKeyWindow));
    if ((r38 & 1)) goto label_0x451e90;
    if ((0 + 1) < r36) goto label_0x451e48;
    r39 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x298, 16);
    if (r39) goto label_0x451e44;
    goto label_0x451e9c;
    if (v8[0]) goto label_0x451ec4;
    if ((0 + 1) < r31) goto label_0x451de4;
    r40 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x318, 16);
    if (r40) goto label_0x451de0;
    goto label_0x451ee0;
    r41 = DYMsg(0, @selector(safeAreaInsets));
    if (d0 <= 20) goto label_0x451ee0;
    r42 = DYMsg(0, @selector(safeAreaInsets));
    goto label_0x451ee8;

label_0x451ee0: ;

label_0x451ee8: ;
    r43 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    self->_navBarView = r43;
    r44 = DYMsg(self->_navBarView, @selector(setBackgroundColor:), r9);
    r45 = DYMsg(self, @selector(view));
    r46 = DYMsg(r45, @selector(addSubview:), self->_navBarView);
    r47 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake(16, 0.0, 56, d3));
    r49 = DYMsg(r47, @selector(setTitle:forState:), @"取消", 0);
    r50 = DYMsg(r47, @selector(setTitleColor:forState:), r13, 0);
    r51 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r13, 0);
    r52 = DYMsg(r47, @selector(titleLabel));
    r53 = DYMsg(r52, @selector(setFont:), r51);
    r54 = DYMsg(r47, @selector(addTarget:action:forControlEvents:), self, @selector(handleCancel), 64);
    r55 = DYMsg(self->_navBarView, @selector(addSubview:), r47);
    r56 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(76, DYVal(UIFontWeightMedium), (d10 + -152), d3));
    r57 = DYMsg(r56, @selector(setText:), @"时间与属地");
    r58 = DYMsg(r56, @selector(setTextAlignment:), 1);
    r59 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleCancel));
    r60 = DYMsg(r56, @selector(setFont:), r59);
    r61 = DYMsg(r56, @selector(setTextColor:), r12);
    r62 = DYMsg(self->_navBarView, @selector(addSubview:), r56);
    r63 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r64 = DYMsg(r63, @selector(setFrame:), CGRectMake((d10 + -76), ((d8 + 8) + 1), 60, 30));
    r65 = DYMsg(r63, @selector(setTitle:forState:), @"完成", 0);
    if (!r3) goto label_0x4520a4;
    r66 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x4520b0;

label_0x4520a4: ;
    r67 = DYMsg(v0, @selector(whiteColor));
    r68 = DYMsg(r63, @selector(setTitleColor:forState:), r67, 0);
    r69 = DYMsg(r63, @selector(setBackgroundColor:), r12);
    r70 = DYMsg(r63, @selector(layer));
    r71 = DYMsg(r70, @selector(setCornerRadius:), 15);
    r72 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r12, 0);
    r73 = DYMsg(r63, @selector(titleLabel));
    r74 = DYMsg(r73, @selector(setFont:), r72);
    r75 = DYMsg(r63, @selector(addTarget:action:forControlEvents:), self, @selector(handleSave), 64);
    r76 = DYMsg(self->_navBarView, @selector(addSubview:), r63);
    r77 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, (d12 + -0.5), d2, 0.5));
    r78 = DYMsg(r77, @selector(setBackgroundColor:), r11);
    r79 = DYMsg(self->_navBarView, @selector(addSubview:), r77);
    r80 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, (d12 + -0.5), d2, (d14 - d12)));
    self->_scrollView = r80;
    r81 = DYMsg(self->_scrollView, @selector(setAlwaysBounceVertical:), 1);
    r82 = DYMsg(self->_scrollView, @selector(setKeyboardDismissMode:), 1);
    r83 = DYMsg(self->_scrollView, @selector(setShowsVerticalScrollIndicator:), 0);
    r84 = DYMsg(self, @selector(view));
    r85 = DYMsg(r84, @selector(addSubview:), self->_scrollView);
    r86 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleDismissKeyboard));
    r87 = DYMsg(r86, @selector(setCancelsTouchesInView:), 0);
    r88 = DYMsg(self->_scrollView, @selector(addGestureRecognizer:), r86);
    r89 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 16, d2, 18));
    r90 = DYMsg(r89, @selector(setText:), @"实时预览");
    r91 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"实时预览", @selector(handleDismissKeyboard));
    r92 = DYMsg(r89, @selector(setFont:), r91);
    r93 = DYMsg(r89, @selector(setTextColor:), r13);
    r94 = DYMsg(self->_scrollView, @selector(addSubview:), r89);
    r95 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 40, d2, 18));
    r96 = DYMsg(r95, @selector(setBackgroundColor:), r10);
    r97 = DYMsg(r95, @selector(layer));
    r98 = DYMsg(r97, @selector(setCornerRadius:), 18);
    r99 = DYMsg(r95, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r101 = DYMsg(r95, @selector(layer));
    r102 = DYMsg(r101, @selector(setBorderWidth:), 0.5);
    r103 = DYMsg(r11, @selector(CGColor));
    r104 = DYMsg(r95, @selector(layer));
    r105 = DYMsg(r104, @selector(setBorderColor:), r103);
    r106 = DYMsg(self->_scrollView, @selector(addSubview:), r95);
    r107 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 18, 36, 20));
    r108 = DYMsg(r107, @selector(setText:), @"预览");
    r109 = DYMsg(r107, @selector(setTextAlignment:), 1);
    r110 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleDismissKeyboard));
    r111 = DYMsg(r107, @selector(setFont:), r110);
    r112 = DYMsg(r107, @selector(setTextColor:), r13);
    r113 = DYMsg(r107, @selector(setBackgroundColor:), r14);
    r114 = DYMsg(r107, @selector(layer));
    r115 = DYMsg(r114, @selector(setCornerRadius:), 10);
    r116 = DYMsg(r107, @selector(setClipsToBounds:), 1);
    r117 = DYMsg(r95, @selector(addSubview:), r107);
    r118 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(60, 0.0, (d10 + -108), 20));
    self->_previewLbl = r118;
    r119 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r107, @selector(handleDismissKeyboard));
    r120 = DYMsg(self->_previewLbl, @selector(setFont:), r119);
    r121 = DYMsg(self->_previewLbl, @selector(setTextColor:), r12);
    self->_defaultPreviewColor = r12;
    r122 = hook_or_fn_0x4572fc(self->_defaultPreviewColor, r12, @selector(handleDismissKeyboard));
    self->_colorMode = r122;
    r123 = hook_or_fn_0x457338(r122, r12, @selector(handleDismissKeyboard));
    self->_pickedColor1 = r123;
    r124 = hook_or_fn_0x4573bc(self->_pickedColor1, r12, @selector(handleDismissKeyboard));
    self->_pickedColor2 = r124;
    r125 = hook_or_fn_0x457448(self->_pickedColor2, r12, @selector(handleDismissKeyboard));
    r126 = DYMsg(r125, @selector(mutableCopy));
    self->_partColors = r126;
    r127 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    self->_partSwatches = r127;
    r128 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    self->_partHexLabels = r128;
    r129 = DYMsg(self->_previewLbl, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r130 = DYMsg(self->_previewLbl, @selector(setMinimumScaleFactor:), 1);
    r131 = DYMsg(r95, @selector(addSubview:), self->_previewLbl);
    r132 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 110, (d10 + -108), 18));
    r133 = DYMsg(r132, @selector(setText:), @"自定义格式（支持手动输入或点击下方元素组合）");
    r134 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"自定义格式（支持手动输入或点击下方元素组合）", @selector(handleDismissKeyboard));
    r135 = DYMsg(r132, @selector(setFont:), r134);
    r136 = DYMsg(r132, @selector(setTextColor:), r13);
    r137 = DYMsg(self->_scrollView, @selector(addSubview:), r132);
    r138 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 134, (d10 + -108), 18));
    r139 = DYMsg(r138, @selector(setBackgroundColor:), r10);
    r140 = DYMsg(r138, @selector(layer));
    r141 = DYMsg(r140, @selector(setCornerRadius:), 14);
    r142 = DYMsg(r138, @selector(layer));
    r143 = DYMsg(r142, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r144 = DYMsg(r138, @selector(layer));
    r145 = DYMsg(r144, @selector(setBorderWidth:), 0.5);
    r146 = DYMsg(r11, @selector(CGColor));
    r147 = DYMsg(r138, @selector(layer));
    r148 = DYMsg(r147, @selector(setBorderColor:), r146);
    r149 = DYMsg(self->_scrollView, @selector(addSubview:), r138);
    r150 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 0.0, (d10 + -60), 18));
    self->_field = r150;
    r151 = hook_or_fn_0x4574a4(self->_field, r138, @selector(handleDismissKeyboard));
    r152 = DYMsg(self->_field, @selector(setText:), ((r151 == 0) ? DYVal(@"" ) : DYVal(r151)));
    r153 = DYMsg(self->_field, @selector(setPlaceholder:), @"点击下方元素组合或直接输入");
    r154 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), @"点击下方元素组合或直接输入", @selector(handleDismissKeyboard));
    r155 = DYMsg(self->_field, @selector(setFont:), r154);
    r156 = DYMsg(self->_field, @selector(setTextColor:), r12);
    r157 = DYMsg(self->_field, @selector(setClearButtonMode:), 1);
    r158 = DYMsg(self->_field, @selector(setReturnKeyType:), 9);
    r159 = DYMsg(self->_field, @selector(setDelegate:), self);
    r160 = DYMsg(self->_field, @selector(addTarget:action:forControlEvents:), self, @selector(updatePreview), 0x20000);
    r161 = DYMsg(r138, @selector(addSubview:), self->_field);
    r162 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 198, (d10 + -60), 18));
    r163 = DYMsg(r162, @selector(setText:), @"快捷元素");
    r164 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"快捷元素", @selector(updatePreview));
    r165 = DYMsg(r162, @selector(setFont:), r164);
    r166 = DYMsg(r162, @selector(setTextColor:), r13);
    r167 = DYMsg(self->_scrollView, @selector(addSubview:), r162);
    r168 = DYMsg(@[@[@"年 yyyy", @"yyyy"], @[@"短年 yy", @"yy"], @[@"月 MM", @"MM"], @[@"日 dd", @"dd"], @[@"时 HH", @"HH"], @[@"分 mm", @"mm"], @[@"秒 ss", @"ss"], @[@"相对时间", @"{rel}"], @[@"IP属地", @"{ip}"], @[@"城市", @"{city}"], @[@"天气", @"{weather}"], @[@"-", @"-"], /* +6 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x218, 16);
    if (!r168) goto label_0x4529a4;

label_0x452784: ;

label_0x452790: ;
    if ((*DYVal(v8)) == (*&local_0x140)) goto label_0x4527a8;
    r169 = DYCallSDK(objc_enumerationMutation, @[@[@"年 yyyy", @"yyyy"], @[@"短年 yy", @"yy"], @[@"月 MM", @"MM"], @[@"日 dd", @"dd"], @[@"时 HH", @"HH"], @[@"分 mm", @"mm"], @[@"秒 ss", @"ss"], @[@"相对时间", @"{rel}"], @[@"IP属地", @"{ip}"], @[@"城市", @"{city}"], @[@"天气", @"{weather}"], @[@"-", @"-"], /* +6 more */]);

label_0x4527a8: ;
    r170 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r171 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r172 = DYMsg(r171, @selector(hasPrefix:), @"__");
    r173 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r174 = DYMsg(r170, @selector(setTitle:forState:), r173, 0);
    r175 = DYMsg(r170, @selector(setTitleColor:forState:), ((r172 != 0) ? v9 : @selector(iconOnlyMode)), 0);
    r176 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r172 != 0) ? v9 : @selector(iconOnlyMode)), 0);
    r177 = DYMsg(r170, @selector(titleLabel));
    r178 = DYMsg(r177, @selector(setFont:), r176);
    r179 = DYMsg(r170, @selector(setBackgroundColor:), ((r172 != 0) ? DYVal(r14 ) : DYVal(r10)));
    r180 = DYMsg(r170, @selector(layer));
    r181 = DYMsg(r180, @selector(setCornerRadius:), 17);
    r182 = DYMsg(r170, @selector(layer));
    r183 = DYMsg(r182, @selector(setBorderWidth:), 17);
    r184 = DYMsg(r11, @selector(CGColor));
    r185 = DYMsg(r170, @selector(layer));
    r186 = DYMsg(r185, @selector(setBorderColor:), r184);
    r187 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r188 = DYMsg(r170, @selector(setAccessibilityValue:), r187);
    r189 = DYMsg(r170, @selector(titleLabel));
    r190 = DYMsg(r189, @selector(sizeThatFits:), r187);
    r191 = DYMsg(r170, @selector(setFrame:), CGRectMake(16, (d10 + 42), d2, d3));
    r192 = DYMsg(r170, @selector(addTarget:action:forControlEvents:), self, @selector(handleTokenTap:), 64);
    r193 = DYMsg(self->_scrollView, @selector(addSubview:), r170);
    if ((0 + 1) < r168) goto label_0x452790;
    r194 = DYMsg(@[@[@"年 yyyy", @"yyyy"], @[@"短年 yy", @"yy"], @[@"月 MM", @"MM"], @[@"日 dd", @"dd"], @[@"时 HH", @"HH"], @[@"分 mm", @"mm"], @[@"秒 ss", @"ss"], @[@"相对时间", @"{rel}"], @[@"IP属地", @"{ip}"], @[@"城市", @"{city}"], @[@"天气", @"{weather}"], @[@"-", @"-"], /* +6 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x218, 16);
    if (r194) goto label_0x452784;
    goto label_0x4529ac;

label_0x4529a4: ;
    r195 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, d1, d2, 18));
    r196 = DYMsg(r195, @selector(setText:), @"文字颜色");
    r197 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"文字颜色", v3);
    r198 = DYMsg(r195, @selector(setFont:), r197);
    r199 = DYMsg(r195, @selector(setTextColor:), r13);
    r200 = DYMsg(self->_scrollView, @selector(addSubview:), r195);
    r201 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, 18));
    r202 = DYMsg(r201, @selector(setTag:), 0x2649);
    r203 = DYMsg(r201, @selector(setBackgroundColor:), r10);
    r204 = DYMsg(r201, @selector(layer));
    r205 = DYMsg(r204, @selector(setCornerRadius:), 16);
    r206 = DYMsg(r201, @selector(layer));
    r207 = DYMsg(r206, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r208 = DYMsg(r201, @selector(layer));
    r209 = DYMsg(r208, @selector(setBorderWidth:), 0.5);
    r210 = DYMsg(r11, @selector(CGColor));
    r211 = DYMsg(r201, @selector(layer));
    r212 = DYMsg(r211, @selector(setBorderColor:), r210);
    r213 = DYMsg(self->_scrollView, @selector(addSubview:), r201);
    r214 = DYMsg(r201, @selector(bounds));
    r215 = DYCallSDK(CGRectGetWidth, r214, r201);
    r216 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"默认", @"纯色", @"双色渐变", @"分项配色"]);
    self->_colorModeSeg = r216;
    r217 = DYMsg(self->_colorModeSeg, @selector(setFrame:), CGRectMake(14, 14, d2, 32));
    r218 = DYMsg(self->_colorModeSeg, @selector(setSelectedSegmentIndex:), self->_colorMode);
    r219 = DYMsg(self->_colorModeSeg, @selector(addTarget:action:forControlEvents:), self, @selector(handleColorModeChanged), 0x1000);
    r220 = DYMsg(r201, @selector(addSubview:), self->_colorModeSeg);
    r221 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 14, d2, 8));
    self->_gradPreviewBar = r221;
    r222 = DYMsg(self->_gradPreviewBar, @selector(layer));
    r223 = DYMsg(r222, @selector(setCornerRadius:), 4);
    r224 = DYMsg(self->_gradPreviewBar, @selector(setClipsToBounds:), 1);
    r225 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_gradPreviewLayer = r225;
    r226 = DYMsg(self->_gradPreviewBar, @selector(bounds));
    r227 = DYMsg(self->_gradPreviewLayer, @selector(setFrame:), CGRectMake(4, 14, d2, 8));
    r228 = DYMsg(self->_gradPreviewLayer, @selector(setStartPoint:), 1);
    r229 = DYMsg(self->_gradPreviewLayer, @selector(setEndPoint:), 1);
    r230 = DYMsg(self->_gradPreviewBar, @selector(layer));
    r231 = DYMsg(r230, @selector(addSublayer:), self->_gradPreviewLayer);
    r232 = DYMsg(r201, @selector(addSubview:), self->_gradPreviewBar);
    r233 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 72, d2, 48));
    self->_colorPickersRow = r233;
    r234 = DYMsg(r201, @selector(addSubview:), self->_colorPickersRow);
    r235 = (DYVal(&local_0xf8[0x10]))(&local_0xf8, @"文字颜色", (self + &hook_or_fn_0x457528), (self + 0x74cb18));
    self->_color1Btn = r235;
    r236 = (DYVal(&local_0xf8[0x10]))(&local_0xf8, @"结束色", (self + self->_color1Btn), (self + 0x74cb18));
    self->_color2Btn = r236;
    r237 = DYMsg(self->_colorPickersRow, @selector(addSubview:), self->_color1Btn);
    r238 = DYMsg(self->_colorPickersRow, @selector(addSubview:), self->_color2Btn);
    r239 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 72, d2, 244));
    self->_partColorsGrid = r239;
    r240 = DYMsg(r201, @selector(addSubview:), self->_partColorsGrid);
    r241 = DYMsg(self->_partColorsGrid, @selector(bounds));
    r242 = DYCallSDK(CGRectGetWidth, r241, @"结束色", self->_partColorsGrid, (self + 0x74cb18));
    r243 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(count));
    if (0 >= r243) goto label_0x452ec8;
    r244 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(objectAtIndexedSubscript:), 0);
    r245 = DYMsg(r244, @selector(objectAtIndexedSubscript:), 0);
    r246 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(objectAtIndexedSubscript:), 0);
    r247 = DYMsg(r246, @selector(objectAtIndexedSubscript:), 1);
    r248 = (DYVal(&local_0xf8[0x10]))(&local_0xf8, r247, &local_0xf0, &local_0xe8);
    r249 = DYMsg(r248, @selector(setAccessibilityValue:), r245);
    r250 = DYMsg(r248, @selector(setFrame:), CGRectMake(((d11 + d12) * -48), (0.5 * 52), 52, 44));
    r251 = DYMsg(r250, @selector(setFrame:), CGRectMake(10, 10, 24, 24));
    r252 = DYMsg(r251, @selector(layer));
    r253 = DYMsg(r252, @selector(setCornerRadius:), 12);
    r254 = DYMsg(r248, @selector(viewWithTag:), 101);
    r255 = DYMsg(r254, @selector(setFrame:), CGRectMake(12, 6, 24, 15));
    r256 = DYMsg(r255, @selector(setFrame:), CGRectMake(12, 22, 24, 14));
    r257 = DYMsg(self->_partColorsGrid, @selector(addSubview:), r248);
    r258 = DYMsg(self->_partSwatches, @selector(setObject:forKeyedSubscript:), r248, r245);
    r259 = DYMsg(self->_partHexLabels, @selector(setObject:forKeyedSubscript:), r248, r245);
    goto label_0x452d6c;

label_0x452ec8: ;
    r260 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r261 = DYMsg(r260, @selector(setFrame:), CGRectMake(0.0, 210, d2, 32));
    r262 = DYMsg(r260, @selector(setTitle:forState:), @"恢复全部分项为默认颜色", 0);
    r263 = DYMsg(r260, @selector(setTitleColor:forState:), r13, 0);
    r264 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r13, 0);
    r265 = DYMsg(r260, @selector(titleLabel));
    r266 = DYMsg(r265, @selector(setFont:), r264);
    r267 = DYMsg(r260, @selector(setBackgroundColor:), r14);
    r268 = DYMsg(r260, @selector(layer));
    r269 = DYMsg(r268, @selector(setCornerRadius:), 10);
    r270 = DYMsg(r260, @selector(addTarget:action:forControlEvents:), self, @selector(handleResetPartColors), 64);
    r271 = DYMsg(self->_partColorsGrid, @selector(addSubview:), r260);
    r272 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_liveAdjustBtn = r272;
    r273 = DYMsg(self->_liveAdjustBtn, @selector(setBackgroundColor:), r10);
    r274 = DYMsg(self->_liveAdjustBtn, @selector(layer));
    r275 = DYMsg(r274, @selector(setCornerRadius:), 14);
    r276 = DYMsg(self->_liveAdjustBtn, @selector(layer));
    r277 = DYMsg(r276, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r278 = DYMsg(self->_liveAdjustBtn, @selector(layer));
    r279 = DYMsg(r278, @selector(setBorderWidth:), 0.5);
    r280 = DYMsg(r11, @selector(CGColor));
    r281 = DYMsg(self->_liveAdjustBtn, @selector(layer));
    r282 = DYMsg(r281, @selector(setBorderColor:), r280);
    r283 = DYMsg(self->_liveAdjustBtn, @selector(setTitle:forState:), @"播放页实时调节（位置 / 缩放 / 透明）", 0);
    r284 = DYMsg(self->_liveAdjustBtn, @selector(setTitleColor:forState:), r12, 0);
    r285 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r12, 0);
    r286 = DYMsg(self->_liveAdjustBtn, @selector(titleLabel));
    r287 = DYMsg(r286, @selector(setFont:), r285);
    r288 = DYMsg(self->_liveAdjustBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleOpenLiveDateAdjuster), 64);
    r289 = DYMsg(self->_scrollView, @selector(addSubview:), self->_liveAdjustBtn);
    r290 = DYMsg(self, @selector(syncColorControlsLayout));
    r291 = DYMsg(self, @selector(updatePreview));
    r292 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r293 = DYMsg(r292, @selector(addObserver:selector:name:object:), self, @selector(handleKeyboardWillChange:), DYVal(UIKeyboardWillChangeFrameNotification), 0);
    if (stack_chk_guard != UIKeyboardWillChangeFrameNotification) goto label_0x453154;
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
    r1 = DYMsg(self->_scrollView, @selector(viewWithTag:), 0x2649);
    r2 = DYMsg(self->_colorPickersRow, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30, 0x2649);
    r4 = DYMsg(self->_color1Swatch, @selector(setBackgroundColor:), self->_pickedColor1);
    r5 = hook_or_fn_0x457130(self->_pickedColor1, v30, self->_pickedColor1);
    r6 = DYMsg(self->_color1HexLbl, @selector(setText:), r5);
    r7 = DYMsg(self->_color2Swatch, @selector(setBackgroundColor:), self->_pickedColor2);
    r8 = hook_or_fn_0x457130(self->_pickedColor2, v30, self->_pickedColor2);
    r9 = DYMsg(self->_color2HexLbl, @selector(setText:), r8);
    r10 = DYMsg(self->_pickedColor1, @selector(CGColor));
    r11 = DYMsg(self->_pickedColor2, @selector(CGColor));
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 2);
    r13 = DYMsg(self->_gradPreviewLayer, @selector(setColors:), r12);
    r14 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r14) goto label_0x453390;

label_0x453284: ;

label_0x453288: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x45329c;
    r15 = DYCallSDK(objc_enumerationMutation, @[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]]);

label_0x45329c: ;
    r16 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(self->_partColors, @selector(objectForKeyedSubscript:), r16);
    r18 = DYMsg(self->_partSwatches, @selector(objectForKeyedSubscript:), r16);
    r19 = DYMsg(self->_partHexLabels, @selector(objectForKeyedSubscript:), r16);
    r20 = DYMsg(r17, @selector(length));
    if (!r20) goto label_0x453330;
    r21 = hook_or_fn_0x455b30(r17, self->_defaultPreviewColor, r16);
    goto label_0x453350;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r16, v3);
    r23 = DYMsg(r18, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(r19, @selector(setText:), @"跟随默认");
    if ((0 + 1) < r14) goto label_0x453288;
    r25 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r25) goto label_0x453284;

label_0x453390: ;
    r26 = DYMsg(self->_color1Btn, @selector(viewWithTag:), 101);
    if (self->_colorMode == 2) goto label_0x453470;
    if (self->_colorMode == 1) goto label_0x453404;
    if (self->_colorMode) goto label_0x453510;
    r27 = DYMsg(self->_gradPreviewBar, @selector(setHidden:), 1);
    r28 = DYMsg(self[self->_colorMode], @selector(setHidden:), 1);
    r29 = DYMsg(self->_partColorsGrid, @selector(setHidden:), 1);
    if (!0x87fa04) goto label_0x45359c;
    goto label_0x453468;

label_0x453404: ;
    r30 = DYMsg(v0, @selector(setHidden:), v2);
    r31 = DYMsg(self[r16], @selector(setHidden:), 0);
    r32 = DYMsg(self->_partColorsGrid, @selector(setHidden:), 1);
    r33 = DYMsg(self[r16], @selector(setFrame:), CGRectMake(14, 58, d2, d3));
    r34 = DYMsg(r26, @selector(setText:), @"文字颜色");
    r35 = DYMsg(self->_color1Btn, @selector(setHidden:), 0);
    r36 = DYMsg(self->_color1Btn, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r37 = DYMsg(self->_color2Btn, @selector(setHidden:), 1);
    if (!0x87fa44) goto label_0x45359c;

label_0x453468: ;
    goto label_0x45353c;
    r38 = DYMsg(v0, @selector(setHidden:), 0);
    r39 = DYMsg(self[r16], @selector(setHidden:), 0);
    r40 = DYMsg(self->_partColorsGrid, @selector(setHidden:), 1);
    r41 = DYMsg(self[r16], @selector(setFrame:), CGRectMake(14, 72, d2, d3));
    r42 = DYMsg(r26, @selector(setText:), @"起始色");
    r43 = DYMsg(self->_color1Btn, @selector(setHidden:), 0);
    r44 = DYMsg(self->_color1Btn, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r45 = DYMsg(self->_color2Btn, @selector(setHidden:), 0);
    r46 = DYMsg(self->_color2Btn, @selector(setFrame:), CGRectMake((d10 + 10), 0.0, ((v8 - d10) + -10), d3));
    if (!0x87fa44) goto label_0x45359c;
    goto label_0x45353c;

label_0x453510: ;
    r47 = DYMsg(v0, @selector(setHidden:), v2);
    r48 = DYMsg(self[v8], @selector(setHidden:), 1);
    r49 = DYMsg(self->_partColorsGrid, @selector(setHidden:), 0);
    if (!0x87fa44) goto label_0x45359c;
    r50 = DYMsg(0x87fa44, @selector(frame));
    r51 = DYMsg(0x87fa44, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (!self->_liveAdjustBtn) goto label_0x45359c;
    r52 = DYMsg(self->_scrollView, @selector(bounds));
    r53 = DYCallSDK(CGRectGetWidth, r52, 0);
    r54 = DYMsg(0x87fa44, @selector(frame));
    r55 = DYCallSDK(CGRectGetMaxY, r54, 0);
    r56 = DYMsg(self->_liveAdjustBtn, @selector(setFrame:), CGRectMake(16, 14, (312 + -32), 46));
    r57 = DYMsg(self->_scrollView, @selector(setContentSize:), 0);
    if (stack_chk_guard != 0x4055000000000000) goto label_0x4535b4;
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
    r1 = DYMsg(self->_colorModeSeg, @selector(selectedSegmentIndex));
    self->_colorMode = r1;
    r2 = DYMsg(self, @selector(syncColorControlsLayout));
    DYMsg(self, @selector(updatePreview));
    return;
}

// [0x4535fc..0x4536d4]
- (void)presentSystemColorPickerForTarget:(NSInteger)presentSystemColorPickerForTarget title:(id)title initial:(id)initial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    self->_pickingTarget = presentSystemColorPickerForTarget;
    r3 = DYMsg(DYMsg(objc_getClass("UIColorPickerViewController"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(setDelegate:), self);
    r5 = DYMsg(r3, @selector(setSupportsAlpha:), 0);
    if (!initial) goto label_0x453670;
    goto label_0x4536a0;

label_0x453670: ;
    if (!self->_defaultPreviewColor) goto label_0x453688;
    goto label_0x4536a0;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(r3, @selector(setSelectedColor:), r6);
    if (!1) goto label_0x4536b0;
    r8 = DYMsg(r3, @selector(setTitle:), title);
    r9 = DYMsg(self, @selector(presentViewController:animated:completion:), r3, 1, 0);
    return;

label_0x453688: ;
label_0x4536a0: ;
label_0x4536b0: ;
    return;
}

// [0x4536d4..0x453708]
- (void)handlePickColor1 {
    DYVal v9;
    DYMsg(self, @selector(presentSystemColorPickerForTarget:title:initial:), 1, ((self[v9] == 2) ? DYVal(@"选择渐变起始色" ) : DYVal(@"选择文字颜色")), self[0x87fa04]);
    return;
}

// [0x453708..0x453724]
- (void)handlePickColor2 {
    DYMsg(self, @selector(presentSystemColorPickerForTarget:title:initial:), 2, @"选择渐变结束色", self->_pickedColor2);
    return;
}

// [0x453724..0x4538a4]
- (void)handlePickPartColor:(id)handlePickPartColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(handlePickPartColor, @selector(accessibilityValue));
    r2 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(length));
    if (!r2) goto label_0x45388c;
    self->_pickingPartKey = ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
    r3 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x453820;

label_0x45379c: ;
    if ((*DYVal(v8)) == 0) goto label_0x4537ac;
    r4 = DYCallSDK(objc_enumerationMutation, @[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]]);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(isEqualToString:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (r6) goto label_0x4537e4;
    if ((0 + 1) < r3) goto label_0x4537a0;
    r7 = DYMsg(@[@[@"year", @"年"], @[@"month", @"月"], @[@"day", @"日"], @[@"time", @"时分秒"], @[@"rel", @"相对时间"], @[@"ip", @"IP属地"], @[@"city", @"城市"], @[@"weather", @"天气"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r7) goto label_0x45379c;
    goto label_0x453828;

label_0x4537e4: ;
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"选择「%@」颜色");
    goto label_0x453828;

label_0x453820: ;

label_0x453828: ;
    r10 = DYMsg(self->_partColors, @selector(objectForKeyedSubscript:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x453870;
    r12 = hook_or_fn_0x455b30(r10, self->_defaultPreviewColor, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    goto label_0x453874;
    r13 = DYMsg(self, @selector(presentSystemColorPickerForTarget:title:initial:), 3, @"选择分项颜色", r12);
    if (stack_chk_guard != 0) goto label_0x4538a0;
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
    r1 = DYMsg(self->_partColors, @selector(removeAllObjects));
    r2 = DYMsg(self, @selector(syncColorControlsLayout));
    DYMsg(self, @selector(updatePreview));
    return;
}

// [0x4538dc..0x453994]
- (void)applyPickedSystemColor:(id)applyPickedSystemColor {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    if (!applyPickedSystemColor) goto label_0x453988;
    if (self->_pickingTarget != 3) goto label_0x45394c;
    r1 = DYMsg(self->_pickingPartKey, @selector(length));
    if (!r1) goto label_0x453948;
    r2 = hook_or_fn_0x457130(applyPickedSystemColor, applyPickedSystemColor);
    r3 = DYMsg(self->_partColors, @selector(setObject:forKeyedSubscript:), r2, self->_pickingPartKey);
    goto label_0x453974;

label_0x453948: ;

label_0x45394c: ;
    if (v8 != 2) goto label_0x453960;
    goto label_0x453968;

label_0x453960: ;
    self->_pickedColor1 = applyPickedSystemColor;
    r4 = DYMsg(self, @selector(syncColorControlsLayout));
    r5 = DYMsg(self, @selector(updatePreview));

label_0x453988: ;
    return;

label_0x453968: ;
label_0x453974: ;
    return;
}

// [0x453994..0x4539c4]
- (void)colorPickerViewControllerDidSelectColor:(id)colorPickerViewControllerDidSelectColor {
    DYVal r1, r2;
    r1 = DYMsg(colorPickerViewControllerDidSelectColor, @selector(selectedColor));
    r2 = DYMsg(self, @selector(applyPickedSystemColor:), r1);
    return;
}

// [0x4539c4..0x4539cc]
- (void)colorPickerViewController:(id)colorPickerViewController didSelectColor:(id)didSelectColor continuously:(BOOL)continuously {
    DYMsg(self, @selector(applyPickedSystemColor:), didSelectColor);
    return;
}

// [0x4539cc..0x453b04] // Keys: DYInsStyleFeedDateColor1Hex, DYInsStyleFeedDateColor2Hex, DYInsStyleFeedDateColorMode, DYInsStyleFeedDateCustomFmt
- (void)persistCurrentEdits {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(field));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(setObject:forKey:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @"DYInsStyleFeedDateCustomFmt");
    r7 = DYMsg(r5, @selector(setInteger:forKey:), self->_colorMode, @"DYInsStyleFeedDateColorMode");
    r8 = hook_or_fn_0x457130(self->_pickedColor1, self->_colorMode, @"DYInsStyleFeedDateColorMode");
    r9 = DYMsg(r5, @selector(setObject:forKey:), r8, @"DYInsStyleFeedDateColor1Hex");
    r10 = hook_or_fn_0x457130(self->_pickedColor2, r8, @"DYInsStyleFeedDateColor1Hex");
    r11 = DYMsg(r5, @selector(setObject:forKey:), r10, @"DYInsStyleFeedDateColor2Hex");
    r12 = DYMsg(self->_partColors, @selector(copy));
    r13 = DYMsg(r5, @selector(setObject:forKey:), ((r12 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r12)), @"DYInsStyleFeedDatePartColors");
    r14 = DYMsg(r5, @selector(synchronize));
    return;
}

// [0x453b04..0x453c08]
- (void)handleOpenLiveDateAdjuster {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(persistCurrentEdits));
    r4 = DYMsg(self, @selector(presentingViewController));
    r5 = DYMsg(self, @selector(onSave));
    r6 = DYMsg(self, @selector(field));
    r7 = DYMsg(r6, @selector(text));
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r9 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(stringByTrimmingCharactersInSet:), r8);
    r10 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);
    return;
}

// [0x453c08..0x453c30]
- (void)handleDismissKeyboard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    return;
}

// [0x453c30..0x453d34]
- (void)handleKeyboardWillChange:(id)handleKeyboardWillChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = DYMsg(handleKeyboardWillChange, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(convertRect:fromView:), 0, v3);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, 0);
    r9 = DYCallSDK(CGRectGetMinY, r8, v30, 0);
    r10 = DYMsg(self, @selector(scrollView));
    r11 = DYMsg(r10, @selector(contentInset));
    r12 = DYMsg(self, @selector(scrollView));
    r13 = DYMsg(r12, @selector(setContentInset:), 0);
    r14 = DYMsg(self, @selector(scrollView));
    r15 = DYMsg(r14, @selector(setScrollIndicatorInsets:), 0);
    return;
}

// [0x453d34..0x454268]
- (void)updatePreview {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal v9;
    r1 = DYMsg(self, @selector(field));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r4, @selector(components:fromDate:), 252, r5);
    r7 = DYMsg(r6, @selector(year));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%04ld");
    r9 = hook_or_fn_0x454b60(0xe911, r8, @"%04ld", r5);
    r10 = DYMsg(((r3 == 0) ? DYVal(@"yyyy-MM-dd HH) : DYVal(mm" : r2)), @selector(stringByReplacingOccurrencesOfString:withString:), @"yyyy", r9);
    r11 = DYMsg(r6, @selector(year));
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r13 = hook_or_fn_0x454b60(0xe911, r12, @"%02ld", r9);
    r14 = DYMsg(r10, @selector(stringByReplacingOccurrencesOfString:withString:), @"yy", r13);
    r15 = DYMsg(r6, @selector(month));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r17 = hook_or_fn_0x454b60(0xe912, r16, @"%02ld", r13);
    r18 = DYMsg(r14, @selector(stringByReplacingOccurrencesOfString:withString:), @"MM", r17);
    r19 = DYMsg(r6, @selector(day));
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r21 = hook_or_fn_0x454b60(0xe913, r20, @"%02ld", r17);
    r22 = DYMsg(r18, @selector(stringByReplacingOccurrencesOfString:withString:), @"dd", r21);
    r23 = DYMsg(r6, @selector(hour));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r25 = hook_or_fn_0x454b60(0xe914, r24, @"%02ld", r21);
    r26 = DYMsg(r22, @selector(stringByReplacingOccurrencesOfString:withString:), @"HH", r25);
    r27 = DYMsg(r6, @selector(minute));
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r29 = hook_or_fn_0x454b60(0xe914, r28, @"%02ld", r25);
    r30 = DYMsg(r26, @selector(stringByReplacingOccurrencesOfString:withString:), @"mm", r29);
    r31 = DYMsg(r6, @selector(second));
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld");
    r33 = hook_or_fn_0x454b60(0xe914, r32, @"%02ld", r29);
    r34 = DYMsg(r30, @selector(stringByReplacingOccurrencesOfString:withString:), @"ss", r33);
    r35 = hook_or_fn_0x454b60(0xe915, @"2小时前", @"ss", r33);
    r36 = DYMsg(r34, @selector(stringByReplacingOccurrencesOfString:withString:), @"{rel}", r35);
    r37 = hook_or_fn_0x454bc8(r35, @"2小时前", @"{rel}", r35);
    r38 = hook_or_fn_0x454b60(0xe916, ((r37 != 0) ? DYVal(@"广东 深圳" ) : DYVal(@"广东")), @"{rel}", r35);
    r39 = DYMsg(r36, @selector(stringByReplacingOccurrencesOfString:withString:), @"{ip}", r38);
    r40 = hook_or_fn_0x454b60(0xe917, @"深圳", @"{ip}", r38);
    r41 = DYMsg(r39, @selector(stringByReplacingOccurrencesOfString:withString:), @"{city}", r40);
    r42 = DYMsg(r41, @selector(containsString:), @"{weather}");
    if (!r42) goto label_0x45417c;
    r43 = hook_or_fn_0x454bd4(@"深圳", @"深圳", @"{weather}", r40);
    r44 = DYMsg(r43, @selector(length));
    r45 = DYMsg(r41, @selector(stringByReplacingOccurrencesOfString:withString:), @"{weather}", ((r44 == 0) ? DYVal(@"" ) : DYVal(r43)));
    r46 = DYMsg(self, @selector(defaultPreviewColor));
    if (!r46) goto label_0x4541b0;
    goto label_0x4541d4;

label_0x4541b0: ;
    r47 = DYMsg(self, @selector(previewLbl));
    r48 = DYMsg(r47, @selector(textColor));
    r49 = DYMsg(self, @selector(previewLbl));
    r50 = DYMsg(r49, @selector(font));
    r51 = hook_or_fn_0x455198(r45, r50, r48, self[v9]);
    r52 = DYMsg(self, @selector(previewLbl));
    r53 = DYMsg(r52, @selector(setAttributedText:), r51);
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
    r1 = DYMsg(handleTokenTap, @selector(accessibilityValue));
    r2 = DYMsg(self, @selector(field));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(isEqualToString:), @"__CLR__");
    if (!r4) goto label_0x45430c;
    r5 = DYMsg(self, @selector(field));
    r6 = DYMsg(r5, @selector(setText:), @"");
    goto label_0x4543c4;

label_0x45430c: ;
    r7 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(isEqualToString:), @"__BS__");
    if (!r7) goto label_0x454334;
    r8 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasSuffix:), @"{weather}");
    if (!r8) goto label_0x454348;
    r9 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    goto label_0x45439c;
    r10 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(stringByAppendingString:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    goto label_0x4543ac;
    r11 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasSuffix:), @"{rel}");
    if (!r11) goto label_0x454360;
    r12 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    goto label_0x45439c;
    r13 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasSuffix:), @"{city}");
    if (!r13) goto label_0x454378;
    r14 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    goto label_0x45439c;
    r15 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasSuffix:), @"{ip}");
    if (r15) goto label_0x454394;
    r16 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasSuffix:), @"yyyy");
    if (!r16) goto label_0x4543e0;
    r17 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));

label_0x45439c: ;
    r18 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(substringToIndex:), v2);
    r19 = DYMsg(self, @selector(field));
    r20 = DYMsg(r19, @selector(setText:), r18);

label_0x4543c8: ;
    r21 = DYMsg(self, @selector(updatePreview));
    return;

label_0x4543e0: ;
    r22 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(hasSuffix:), @" · ");
    r23 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r22) goto label_0x454400;
    goto label_0x45439c;

label_0x454400: ;
    if (!v0) goto label_0x4543c8;
    r24 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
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
    r1 = DYMsg(handlePresetTap, @selector(accessibilityValue));
    r2 = DYMsg(self, @selector(field));
    r3 = DYMsg(r2, @selector(setText:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    DYMsg(self, @selector(updatePreview));
    return;
}

// [0x45446c..0x454484]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x454484..0x4544b4]
- (void)handleCancel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x4544b4..0x454598]
- (void)handleSave {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(field));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(self, @selector(persistCurrentEdits));
    r8 = DYMsg(self, @selector(onSave));
    r9 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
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


@end
