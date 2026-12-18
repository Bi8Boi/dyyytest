// ============================================================================
//  DIProLiveLikeEngine.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProLiveLikeEngine : NSObject
//  Layout    : Binary Class @ 0x883888 | Instance Size: 128 bytes
//  Members   : 13 ivars, 12 properties, 32 methods, 18 helper/hook funcs
//  Pref Keys : DYInsPro_LiveAutoLikeEnabled, DYInsPro_LiveAutoLikeInterval, DYInsPro_LiveAutoLikeTarget
//  Class Refs: DKPromptContent, NSDictionary, NSMethodSignature, NSMutableArray, NSMutableSet, NSNumber, NSRegularExpression, NSRunLoop (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1ee43c..0x1ee828] // Refs: NSMutableArray, NSMutableSet, NSRegularExpression, NSString
DYVal hook_or_fn_0x1ee43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x30;
    DYVal v0, v1, w0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1ee4a0;
    r2 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), arg1, 4);
    if (!r2) goto label_0x1ee4a8;
    goto label_0x1ee4c0;

label_0x1ee4a0: ;
    goto label_0x1ee4c4;

label_0x1ee4a8: ;
    r3 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), arg1, 5);

label_0x1ee4c4: ;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r6 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (!r6) goto label_0x1ee7b0;
    r7 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:), @"\"stream_data\"");
    if (r7 != 9223372036854775807) goto label_0x1ee548;
    r8 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:), @"stream_data");
    if (r8 == 9223372036854775807) goto label_0x1ee674;

label_0x1ee548: ;
    r9 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    r10 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:options:range:), @"{", 0, (v0 + v1));
    if (r10 == 9223372036854775807) goto label_0x1ee674;
    r11 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    if (r10 >= r11) goto label_0x1ee624;
    r12 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(characterAtIndex:), r10);
    if (r12 != 0x7b) goto label_0x1ee624;

label_0x1ee5b0: ;
    if (r10 >= r11) goto label_0x1ee630;
    r13 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(characterAtIndex:), r10);
    if (!(0 & 1)) goto label_0x1ee5ec;
    goto label_0x1ee61c;

label_0x1ee5ec: ;
    if (r13 == 0x5c) goto label_0x1ee618;
    if (w0 == 0x7d) goto label_0x1ee608;
    goto label_0x1ee61c;

label_0x1ee608: ;
    if (w0 == 0x7b) goto label_0x1ee81c;
    goto label_0x1ee61c;

label_0x1ee618: ;

label_0x1ee61c: ;
    goto label_0x1ee5b0;

label_0x1ee624: ;
    goto label_0x1ee640;

label_0x1ee630: ;

label_0x1ee638: ;
    if (9223372036854775807 == 9223372036854775807) goto label_0x1ee674;
    r14 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(substringWithRange:), 9223372036854775807);
    r15 = hook_or_fn_0x1edd60(r14, r4, 9223372036854775807, 0);
    r16 = DYMsg(r4, @selector(count));
    if (r16) goto label_0x1ee70c;
    r17 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"<webcast-reflow-player[^>]+url=\"([^\"]+)\"[^>]+backupUrl=\"([^\"]+)\"[^>]*>", 0, 0);
    r18 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    r19 = DYMsg(r17, @selector(enumerateMatchesInString:options:range:usingBlock:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), 0, 0, r18);
    r20 = DYMsg(r4, @selector(count));
    if (r20) goto label_0x1ee794;
    r21 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"https?:\\\\?/\\\\?/[^\"'\\\\s]+\\.(?:flv|m3u8)[^\"'\\\\s]*", 0, 0);
    r22 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(length));
    r23 = DYMsg(r21, @selector(enumerateMatchesInString:options:range:usingBlock:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), 0, 0, r22);

label_0x1ee794: ;
    r24 = DYMsg(r4, @selector(sortUsingComparator:), __global_block_0x1ee954);
    r25 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, __global_block_0x1ee954);
    return 1;

label_0x1ee81c: ;
    goto label_0x1ee638;

label_0x1ee4c0: ;
label_0x1ee640: ;
label_0x1ee674: ;
label_0x1ee70c: ;
label_0x1ee7b0: ;
    return (DYVal)DYVal();
}

// [0x1ee828..0x1ee8c0]
DYVal hook_or_fn_0x1ee828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v21, v22;
    r1 = DYMsg(arg1, @selector(numberOfRanges));
    if (r1 < 3) goto label_0x1ee8b4;
    r2 = DYMsg(arg1, @selector(rangeAtIndex:), 1);
    r3 = DYMsg(arg0[0x30], @selector(substringWithRange:), r2);
    r4 = hook_or_fn_0x1ee110(v21, v22, r3, 0);
    r5 = DYMsg(arg1, @selector(rangeAtIndex:), 2);
    r6 = DYMsg(arg0[0x30], @selector(substringWithRange:), r5);
    r7 = hook_or_fn_0x1ee110(v21, v22, r6, 0);

label_0x1ee8b4: ;
    return arg1;
}

// [0x1ee8c0..0x1ee908]
DYVal hook_or_fn_0x1ee8c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v19, v20;
    r1 = DYMsg(arg1, @selector(range));
    r2 = DYMsg(arg0[0x30], @selector(substringWithRange:), r1);
    r3 = hook_or_fn_0x1ee110(v19, v20, r2, 0);
    return r2;
}

// [0x1ee908..0x1ee954]
DYVal hook_or_fn_0x1ee908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0[0x20]) goto label_0x1ee940;
    r1 = DYMsg(arg0[0x28], @selector(count));
    if (!r1) goto label_0x1ee940;
    r2 = DYMsg(*(arg0 + 0x30), @selector(handleResolvedStreams:), arg0[0x28]);
    return *(arg0 + 0x30);

label_0x1ee940: ;
    return hook_or_fn_0x1f7510(@"未解析到可录制直播流（可能未开播或受加密限制）");
}

// [0x1ee954..0x1ee9b0] // GlobalBlock struct @ 0x7420a8
DYVal __global_block_invoke_0x1ee954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"score");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"score");
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x1ee9b0..0x1eea0c] // GlobalBlock struct @ 0x742058
DYVal __global_block_invoke_0x1ee9b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"score");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"score");
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x1eea0c..0x1eeae0]
DYVal hook_or_fn_0x1eea0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0, @selector(lowercaseString));
    r2 = DYMsg(r1, @selector(containsString:), @"origin");
    if ((r2 & 1)) goto label_0x1eea58;
    r3 = DYMsg(r1, @selector(containsString:), @"or4");
    if ((r3 & 1)) goto label_0x1eea58;
    r4 = DYMsg(r1, @selector(containsString:), @"full_hd");
    if (!(r4 & 1)) goto label_0x1eea6c;

label_0x1eea58: ;
    return 1;

label_0x1eea6c: ;
    r5 = DYMsg(r1, @selector(containsString:), @"uhd");
    if ((r5 & 1)) goto label_0x1eea8c;
    r6 = DYMsg(r1, @selector(containsString:), @"bluray");
    if (!(r6 & 1)) goto label_0x1eea94;

label_0x1eea8c: ;
    goto label_0x1eea5c;

label_0x1eea94: ;
    r7 = DYMsg(r1, @selector(containsString:), @"hd");
    if (!(r7 & 1)) goto label_0x1eeaac;
    goto label_0x1eea5c;

label_0x1eeaac: ;
    r8 = DYMsg(r1, @selector(containsString:), @"sd");
    if (!(r8 & 1)) goto label_0x1eeac4;
    goto label_0x1eea5c;

label_0x1eeac4: ;
    r9 = DYMsg(r1, @selector(containsString:), @"ld");
    goto label_0x1eea5c;

label_0x1eea5c: ;
    return (DYVal)DYVal();
}

// [0x1eeae0..0x1eec50] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x1eeae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1eec40;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x1eec40;
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"main");
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"main", v30);
    if (!(r7 & 1)) goto label_0x1eeb6c;
    r8 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"main");
    goto label_0x1eeb74;
    r9 = hook_or_fn_0x1eea0c(arg1, r6, @"main", v30);
    r10 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"flv");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"flv", v30);
    if (!(r12 & 1)) goto label_0x1eebe0;
    r13 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"flv");
    r14 = hook_or_fn_0x1ee110(r10, r12, r13, r9);

label_0x1eebe0: ;
    r15 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"hls");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"hls");
    if (!(r17 & 1)) goto label_0x1eec3c;
    r18 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"hls");
    r19 = hook_or_fn_0x1ee110(r15, arg0, r18, r9);
    return arg1;

label_0x1eeb6c: ;
label_0x1eeb74: ;
label_0x1eec3c: ;
label_0x1eec40: ;
    return (DYVal)DYVal();
}

// [0x1eec50..0x1eeca4] // Refs: NSString
DYVal hook_or_fn_0x1eec50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1eec94;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1eec94;
    r5 = hook_or_fn_0x1eea0c(arg1, r3, arg2, arg3);
    r6 = hook_or_fn_0x1ee110(@selector(iconOnlyMode), arg0, arg2, r5);
    return arg1;

label_0x1eec94: ;
    return (DYVal)DYVal();
}

// [0x1eeca4..0x1eecf8] // Refs: NSString
DYVal hook_or_fn_0x1eeca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1eece8;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1eece8;
    r5 = hook_or_fn_0x1eea0c(arg1, r3, arg2, arg3);
    r6 = hook_or_fn_0x1ee110(@selector(iconOnlyMode), arg0, arg2, r5);
    return arg1;

label_0x1eece8: ;
    return (DYVal)DYVal();
}

// [0x1eecf8..0x1eed34]
DYVal hook_or_fn_0x1eecf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(statusPill));
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYMsg(arg0[0x20], @selector(setStatusPill:), 0);
    return DYMsg(arg0[0x20], @selector(setStatusLabel:), 0);
}

// [0x1eed34..0x1eefd8] // Refs: UIColor, UIFont, UILabel, UITapGestureRecognizer
DYVal hook_or_fn_0x1eed34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v30, v4, v5;
    double d0 = 0.0;
    r1 = hook_or_fn_0x1f7600(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x1eefcc;
    r2 = DYMsg(arg0[0x20], @selector(statusPill));
    if (r2) goto label_0x1eef4c;
    r3 = DYMsg(r1, @selector(safeAreaInsets));
    r4 = DYMsg(r1, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, v30, arg2, arg3);
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((((d0 + 8) + -126) * 0.5), 0.5, 126, 28));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r8 = DYMsg(r6, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(r6, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 14);
    r11 = DYMsg(r6, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderWidth:), 0.7);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, arg3);
    r14 = DYMsg(r13, @selector(CGColor));
    r15 = DYMsg(r6, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderColor:), r14);
    r17 = DYMsg(r6, @selector(layer));
    r18 = DYMsg(r17, @selector(setZPosition:), r14);
    r19 = DYMsg(r6, @selector(bounds));
    r20 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9950, 0.28, 0.18, 0.92));
    r21 = DYMsg(r20, @selector(setAutoresizingMask:), 18);
    r22 = DYMsg(r20, @selector(setTextAlignment:), 1);
    r23 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 1, arg3);
    r24 = DYMsg(r20, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r26 = DYMsg(r20, @selector(setTextColor:), r25);
    r27 = DYMsg(r20, @selector(setText:), @"● 录制 00:00");
    r28 = DYMsg(r6, @selector(addSubview:), r20);
    r29 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), arg0[0x20], @selector(stopRecording));
    r30 = DYMsg(r6, @selector(addGestureRecognizer:), r29);
    r31 = DYMsg(arg0[0x20], @selector(setStatusPill:), r6);
    r32 = DYMsg(arg0[0x20], @selector(setStatusLabel:), r20);

label_0x1eef4c: ;
    r33 = DYMsg(arg0[0x20], @selector(statusPill));
    r34 = DYMsg(r33, @selector(superview));
    if (r34 == r1) goto label_0x1eef98;
    r35 = DYMsg(arg0[0x20], @selector(statusPill));
    r36 = DYMsg(r1, @selector(addSubview:), r35);

label_0x1eef98: ;
    r37 = DYMsg(arg0[0x20], @selector(statusPill));
    r38 = DYMsg(r1, @selector(bringSubviewToFront:), r37);
    r39 = DYMsg(arg0[0x20], @selector(statusPill));
    r40 = DYMsg(r39, @selector(setHidden:), 0);

label_0x1eefcc: ;
    return r1;
}

// [0x1eefd8..0x1ef044] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1eefd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ef000;
    goto label_0x1ef034;

label_0x1ef000: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1ef02c;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x1ef034;

label_0x1ef02c: ;
    return @"";

label_0x1ef034: ;
    return (DYVal)DYVal();
}

// [0x1ef0a8..0x1ef0cc]
DYVal hook_or_fn_0x1ef0a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88dd68 = r1;
    return g_data_0x88dd68;
}

// [0x1eff6c..0x1eff8c]
DYVal hook_or_fn_0x1eff6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x1eff8c..0x1f0000]
DYVal hook_or_fn_0x1eff8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg1) goto label_0x1effdc;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1f0000(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1effc0;
    goto label_0x1effdc;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), 1);
    r4 = hook_or_fn_0x1f0078(r3, arg2, 1, arg3);
    return r4;
    r5 = DYCallSDK(objc_begin_catch, r4, arg2, 1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, arg2, 1, arg3);
    goto label_0x1effdc;

label_0x1effc0: ;
label_0x1effdc: ;
    return (DYVal)DYVal();
}

// [0x1f0000..0x1f0078] // Refs: NSMethodSignature
DYVal hook_or_fn_0x1f0000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x1f0060;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f0060;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1f0060;
    r3 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r2);
    r4 = hook_or_fn_0x1f0078(r3, arg2, r2, arg3);
    goto label_0x1f0064;
    if (arg2 != 1) goto label_0x1f0074;
    r5 = DYCallSDK(objc_begin_catch, r3, arg2, r2, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, arg2, r2, arg3);

label_0x1f0060: ;
    return 0;

label_0x1f0074: ;
    r7 = __Unwind_Resume();

label_0x1f0064: ;
    return (DYVal)DYVal();
}

// [0x1f0078..0x1f021c]
DYVal hook_or_fn_0x1f0078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    if (!arg0) goto label_0x1f01fc;
    r1 = DYMsg(arg0, @selector(methodReturnType));
    r2 = hook_or_fn_0x1f021c(r1, arg1, v30, arg3);
    if ((*DYVal(r2)) != 0x76) goto label_0x1f01fc;
    if (r2[0x1]) goto label_0x1f01fc;
    r3 = DYMsg(arg0, @selector(numberOfArguments));
    r4 = DYMsg(arg1, @selector(count));
    if (r3 != (r4 + 2)) goto label_0x1f01fc;
    r5 = DYMsg(arg1, @selector(count));
    if (0 >= r5) goto label_0x1f0214;
    r6 = DYMsg(arg0, @selector(getArgumentTypeAtIndex:), (0 + 2));
    r7 = hook_or_fn_0x1f021c(r6, arg1, (0 + 2), arg3);
    r8 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(UTF8String));
    if ((*DYVal(r9)) == 64) goto label_0x1f0154;
    if ((*DYVal(r9)) != 0x42) goto label_0x1f015c;
    if (r9[0x1]) goto label_0x1f015c;
    if ((*DYVal(r7)) == 0x63) goto label_0x1f01ec;
    if ((*DYVal(r7)) != 0x42) goto label_0x1f01fc;
    goto label_0x1f01ec;

label_0x1f0154: ;
    if (!r9[0x1]) goto label_0x1f01a8;
    r10 = DYCallSDK(strcmp, r9, "CGPoint");
    if (!r10) goto label_0x1f0188;
    r11 = DYCallSDK(strcmp, r9, "PTR");
    if (!r11) goto label_0x1f0198;
    r12 = DYCallSDK(strcmp, r9, "INT");
    if (!r12) goto label_0x1f01b8;
    goto label_0x1f018c;

label_0x1f018c: ;
    r13 = DYCallSDK(strcmp);
    if (r13) goto label_0x1f01fc;
    goto label_0x1f01f4;

label_0x1f0198: ;
    if ((*DYVal(r7)) != 0x5e) goto label_0x1f01fc;
    goto label_0x1f01f4;

label_0x1f01a8: ;
    if ((*DYVal(r7)) != 64) goto label_0x1f01fc;
    goto label_0x1f01f4;

label_0x1f01b8: ;
    if ((*DYVal(r7)) == 0x49) goto label_0x1f01ec;
    if ((*DYVal(r7)) == 0x4c) goto label_0x1f01ec;
    if ((*DYVal(r7)) == 0x51) goto label_0x1f01ec;
    if ((*DYVal(r7)) == 0x69) goto label_0x1f01ec;
    if ((*DYVal(r7)) == 0x6c) goto label_0x1f01ec;
    if ((*DYVal(r7)) != 0x71) goto label_0x1f01fc;

label_0x1f01ec: ;
    if (r7[0x1]) goto label_0x1f01fc;

label_0x1f01f4: ;
    goto label_0x1f00e8;

label_0x1f01fc: ;
    return 0;

label_0x1f0214: ;
    goto label_0x1f0200;

label_0x1f00e8: ;
label_0x1f015c: ;
label_0x1f0188: ;
label_0x1f0200: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProLiveLikeEngine

@implementation DIProLiveLikeEngine

// [0x1ef044..0x1ef0a8]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88dd70 != -1) goto label_0x1ef098;

label_0x1ef080: ;
    return g_data_0x88dd68;

label_0x1ef098: ;
    r1 = DYCallSDK(dispatch_once, 0x88dd70, &local_0x8);
    goto label_0x1ef080;
    return (id)DYVal();
}

// [0x1ef0cc..0x1ef224]
- (id)makePromptContentProcessing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x38;
    DYVal v2, v3;
    r1 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r2 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r3 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"heart.fill", r2);
    r4 = DYMsg(r1, @selector(setIcon:), r3);
    r5 = DYMsg(self, @selector(sentCount));
    r6 = DYMsg(self, @selector(targetCount));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自动点赞中 %ld/%ld");
    r8 = DYMsg(r1, @selector(setTitle:), r7);
    r9 = DYMsg(r1, @selector(setSubtitle:), 0);
    r10 = DYMsg(r1, @selector(setTone:), 0);
    r11 = DYMsg(r1, @selector(setProgressMode:), 1);
    r12 = DYMsg(self, @selector(targetCount));
    if (r12 < 1) goto label_0x1ef1b8;
    r13 = DYMsg(self, @selector(sentCount));
    r14 = DYMsg(self, @selector(targetCount));
    goto label_0x1ef1bc;

label_0x1ef1b8: ;

label_0x1ef1bc: ;
    r15 = DYMsg(r1, @selector(setProgress:), v2);
    *&local_0x38 = /* weak */ self;
    r16 = DYMsg(r1, @selector(setCardAction:), &local_0x10);
    r17 = DYMsg(r1, @selector(setCardActionDismisses:), 0);
    return r1;
    goto label_0x1ef218;
    r18 = __Unwind_Resume(r1, &local_0x38, 0);

label_0x1ef218: ;
    return (id)DYVal();
}

// [0x1ef224..0x1ef250]
- (void)updateStatusPill {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x1ef250..0x1ef364]
- (void)stopSilent:(BOOL)stopSilent reason:(id)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x30, local_0x8;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(self, @selector(sentCount));
    r3 = DYMsg(self, @selector(timer));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(self, @selector(setTimer:), 0);
    r6 = DYMsg(self, @selector(setActiveStore:), 0);
    r7 = DYMsg(self, @selector(setCurrentDiggObj:), 0);
    r8 = DYMsg(self, @selector(setKind:), 0);
    r9 = DYMsg(self, @selector(promptSession));
    r10 = DYMsg(self, @selector(setPromptSession:), 0);
    if ((stopSilent & 1)) goto label_0x1ef324;
    if (!r1) goto label_0x1ef324;
    r11 = DYMsg(reason, @selector(length));
    if (!r11) goto label_0x1ef324;
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, 0, reason);
    goto label_0x1ef350;

label_0x1ef324: ;
    if (!r9) goto label_0x1ef354;
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);

label_0x1ef350: ;
    return;

label_0x1ef354: ;
    return;
}

// [0x1ef364..0x1ef6a0]
- (NSInteger)resolveCallableKindForStore:(id)resolveCallableKindForStore preferred:(NSInteger)preferred {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    if (!resolveCallableKindForStore) goto label_0x1ef3b8;
    if ((preferred - 1) > 12) goto label_0x1ef52c;
    return ((0x1ef39c + (DYVal(0x5c229a)[(preferred - 1)] << 2)))(resolveCallableKindForStore, _cmd, resolveCallableKindForStore, preferred);
    r1 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", resolveCallableKindForStore, preferred);
    r2 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r1, @[@"B", @"CGPoint", @"d", @"B", @"@"], preferred);
    if (!(r2 & 1)) goto label_0x1ef52c;
    goto label_0x1ef544;

label_0x1ef3b8: ;
    goto label_0x1ef5c8;
    r3 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:");
    r4 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r3, @[@"CGPoint", @"INT", @"B"]);
    if (!(r4 & 1)) goto label_0x1ef52c;

label_0x1ef3d8: ;
    goto label_0x1ef5c8;
    r5 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:");
    r6 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r5, @[@"B", @"CGPoint", @"d", @"B"]);
    if (!(r6 & 1)) goto label_0x1ef52c;
    goto label_0x1ef5c4;
    r7 = DYCallSDK(NSSelectorFromString, @"diggClicked", r5, @[@"B", @"CGPoint", @"d", @"B"]);
    r8 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r7, NSArray0__struct);
    if (!(r8 & 1)) goto label_0x1ef52c;
    goto label_0x1ef5c8;
    r9 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r7, NSArray0__struct);
    r10 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r9, @[@"B", @"CGPoint", @"d", @"B", @"INT"]);
    if (!(r10 & 1)) goto label_0x1ef52c;

label_0x1ef430: ;
    goto label_0x1ef5c8;
    r11 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:");
    r12 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r11, @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"]);
    if (!(r12 & 1)) goto label_0x1ef52c;
    goto label_0x1ef584;
    r13 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:", r11, @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"]);
    r14 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r13, @[@"B", @"CGPoint", @"d", @"CGPoint"]);
    if (!(r14 & 1)) goto label_0x1ef52c;
    goto label_0x1ef5a4;
    r15 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r13, @[@"B", @"CGPoint", @"d", @"CGPoint"]);
    r16 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r15, @[@"CGPoint", @"PTR", @"B"]);
    if (!(r16 & 1)) goto label_0x1ef52c;

label_0x1ef488: ;
    goto label_0x1ef5c8;
    r17 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:");
    r18 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r17, @[@"B", @"CGPoint", @"d", @"@"]);
    if (!(r18 & 1)) goto label_0x1ef52c;
    goto label_0x1ef564;
    r19 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:", r17, @[@"B", @"CGPoint", @"d", @"@"]);
    r20 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r19, @[@"B", @"CGPoint", @"d"]);
    if (!(r20 & 1)) goto label_0x1ef52c;

label_0x1ef4c4: ;
    goto label_0x1ef5c8;
    r21 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:");
    r22 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r21, @[@"B", @"CGPoint", @"d", @"B", @"PTR"]);
    if (!(r22 & 1)) goto label_0x1ef52c;

label_0x1ef4e4: ;
    goto label_0x1ef5c8;
    r23 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:");
    r24 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r23, @[@"CGPoint", @"@", @"B"]);
    if (!(r24 & 1)) goto label_0x1ef52c;

label_0x1ef504: ;
    goto label_0x1ef5c8;
    r25 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:");
    r26 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r25, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    if (!(r26 & 1)) goto label_0x1ef52c;

label_0x1ef524: ;
    goto label_0x1ef5c8;
    r27 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:");
    r28 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r27, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    if (!(r28 & 1)) goto label_0x1ef54c;

label_0x1ef544: ;
    goto label_0x1ef5c8;
    r29 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:");
    r30 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r29, @[@"B", @"CGPoint", @"d", @"@"]);
    if (!(r30 & 1)) goto label_0x1ef56c;

label_0x1ef564: ;
    goto label_0x1ef5c8;
    r31 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:");
    r32 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r31, @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"]);
    if (!(r32 & 1)) goto label_0x1ef58c;

label_0x1ef584: ;
    goto label_0x1ef5c8;
    r33 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:");
    r34 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r33, @[@"B", @"CGPoint", @"d", @"CGPoint"]);
    if (!(r34 & 1)) goto label_0x1ef5ac;

label_0x1ef5a4: ;
    goto label_0x1ef5c8;
    r35 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:");
    r36 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r35, @[@"B", @"CGPoint", @"d", @"B"]);
    if (!(r36 & 1)) goto label_0x1ef5d8;

label_0x1ef5c4: ;
    return 5;
    r37 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:");
    r38 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r37, @[@"B", @"CGPoint", @"d"]);
    if ((r38 & 1)) goto label_0x1ef4c4;
    r39 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r37, @[@"B", @"CGPoint", @"d"]);
    r40 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r39, @[@"B", @"CGPoint", @"d", @"B", @"PTR"]);
    if ((r40 & 1)) goto label_0x1ef4e4;
    r41 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r39, @[@"B", @"CGPoint", @"d", @"B", @"PTR"]);
    r42 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r41, @[@"CGPoint", @"PTR", @"B"]);
    if ((r42 & 1)) goto label_0x1ef488;
    r43 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r41, @[@"CGPoint", @"PTR", @"B"]);
    r44 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r43, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    if ((r44 & 1)) goto label_0x1ef524;
    r45 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r43, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    r46 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r45, @[@"B", @"CGPoint", @"d", @"B", @"INT"]);
    if ((r46 & 1)) goto label_0x1ef430;
    r47 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r45, @[@"B", @"CGPoint", @"d", @"B", @"INT"]);
    r48 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r47, @[@"CGPoint", @"@", @"B"]);
    if ((r48 & 1)) goto label_0x1ef504;
    r49 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r47, @[@"CGPoint", @"@", @"B"]);
    r50 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r49, @[@"CGPoint", @"INT", @"B"]);
    if ((r50 & 1)) goto label_0x1ef3d8;
    r51 = DYCallSDK(NSSelectorFromString, @"diggClicked", r49, @[@"CGPoint", @"INT", @"B"]);
    r52 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r51, NSArray0__struct);
    goto label_0x1ef5c8;

label_0x1ef52c: ;
label_0x1ef54c: ;
label_0x1ef56c: ;
label_0x1ef58c: ;
label_0x1ef5ac: ;
label_0x1ef5c8: ;
label_0x1ef5d8: ;
    return (NSInteger)DYVal();
}

// [0x1ef6a0..0x1ef9b8] // Keys: DYInsPro_LiveAutoLikeInterval, DYInsPro_LiveAutoLikeTarget
- (void)startWithStore:(id)store info:(void *)info diggObj:(id)diggObj {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(timer));
    if (!r1) goto label_0x1ef704;
    r2 = DYMsg(self, @selector(stopSilent:reason:), 0, 0);
    return;

label_0x1ef704: ;
    if (!store) goto label_0x1ef6f4;
    r3 = DYMsg(self, @selector(resolveCallableKindForStore:preferred:), store, DYVal(info));
    if (!r3) goto label_0x1ef998;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(integerForKey:), @"DYInsPro_LiveAutoLikeTarget");
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(integerForKey:), @"DYInsPro_LiveAutoLikeInterval");
    r8 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r9 = DYMsg(r8, @selector(bounds));
    if (info[0x18] > 0.0) goto label_0x1ef810;
    if (info[0x20] <= 0.0) goto label_0x1ef844;

label_0x1ef810: ;
    r10 = DYMsg(self, @selector(setActiveStore:), store);
    r11 = DYMsg(self, @selector(setKind:), r3);
    r12 = DYMsg(self, @selector(setTapPoint:), r3);
    r13 = DYMsg(self, @selector(setNormPoint:), r3);
    r14 = DYMsg(self, @selector(setCurrentDiggObj:), diggObj);
    r15 = DYMsg(self, @selector(setCurrentDiggInt:), info[0x30]);
    *(self + 0x8) = info[0x30];
    r16 = DYMsg(self, @selector(setSentCount:), 0);
    r17 = DYMsg(self, @selector(setTargetCount:), (((r5 - 0x7d1) < -0x79f) ? 300 : r5));
    r18 = DYMsg(self, @selector(setIntervalSec:), (((r5 - 0x7d1) < -0x79f) ? 300 : r5));
    r19 = DYCallSDK(CACurrentMediaTime, r18, (((r5 - 0x7d1) < -0x79f) ? 300 : r5));
    r20 = DYMsg(self, @selector(setNextFireTS:), (((r5 - 0x7d1) < -0x79f) ? 300 : r5));
    *&local_0x28 = /* weak */ self;
    r21 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r22 = DYMsg(self, @selector(setTimer:), r21);
    r23 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r24 = DYMsg(self, @selector(timer));
    r25 = DYMsg(r23, @selector(addTimer:forMode:), r24, DYVal(NSRunLoopCommonModes));
    r26 = DYMsg(self, @selector(updateStatusPill));
    goto label_0x1ef6f4;

label_0x1ef998: ;
    r27 = hook_or_fn_0x1f7510(@"当前版本点赞接口暂不兼容");
    goto label_0x1ef6f4;
    goto label_0x1ef9ac;
    r28 = __Unwind_Resume(r27);

label_0x1ef6f4: ;
label_0x1ef844: ;
label_0x1ef9ac: ;
    return;
}

// [0x1ef9b8..0x1efe80] // Keys: DYInsPro_LiveAutoLikeEnabled
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal v0, v2, v3, v30, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(timer));
    if (!r1) goto label_0x1efbbc;
    r2 = DYMsg(self, @selector(activeStore));
    if (!r2) goto label_0x1efbc8;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(applicationState));
    if (r4) goto label_0x1efbc4;
    r5 = hook_or_fn_0x3812a4(r4, v30);
    if (!(r5 & 1)) goto label_0x1efbc4;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(boolForKey:), @"DYInsPro_LiveAutoLikeEnabled");
    if (!(r7 & 1)) goto label_0x1efbc8;
    r8 = DYCallSDK(CACurrentMediaTime, r3, v30, @"DYInsPro_LiveAutoLikeEnabled");
    r9 = DYMsg(self, @selector(nextFireTS));
    if (d8 > d0) goto label_0x1efbd4;
    r10 = DYCallSDK(arc4random_uniform, 17, v30, @"DYInsPro_LiveAutoLikeEnabled");
    r11 = DYCallSDK(arc4random_uniform, 17, v30, @"DYInsPro_LiveAutoLikeEnabled");
    r12 = DYMsg(self, @selector(tapPoint));
    r13 = DYMsg(self, @selector(tapPoint));
    r14 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(self, @selector(normPoint));
    r17 = DYMsg(self, @selector(normPoint));
    r18 = DYMsg(self, @selector(intervalSec));
    g_data_0x88be24 = 1;
    r19 = DYMsg(self, @selector(kind));
    if ((r19 - 1) > 12) goto label_0x1efe68;
    ((0x1efb6c + (DYVal(0x5c22a7)[(r19 - 1)] << 2)))(r19, v30, @"DYInsPro_LiveAutoLikeEnabled");
    return;
    r20 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", v30, @"DYInsPro_LiveAutoLikeEnabled");
    r21 = DYMsg(self, @selector(currentDiggObj));
    if (r21) goto label_0x1efba4;
    r22 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), @"DYInsPro_LiveAutoLikeEnabled");
    r23 = DYMsg(r2, r20, 1);
    goto label_0x1efd0c;

label_0x1efbbc: ;
    return;

label_0x1efbd0: ;
    r24 = DYMsg(v0, @selector(stopSilent:reason:), v2, v3);

label_0x1efbd4: ;
    return;
    r25 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", v30);
    r26 = DYMsg(self, @selector(currentDiggInt));
    r27 = DYMsg(r2, r25, r26);
    goto label_0x1efdb4;
    r28 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:", r25, r26, 1);
    r29 = DYMsg(r2, r28, 1);
    goto label_0x1efdb4;
    r30 = DYCallSDK(NSSelectorFromString, @"diggClicked", r28, 1, 1);
    r31 = DYMsg(r2, r30, 1);
    goto label_0x1efdb4;
    r32 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r30, 1, 1);
    r33 = DYMsg(self, @selector(currentDiggInt));
    r34 = DYMsg(r2, r32, 1);
    goto label_0x1efdb4;
    r35 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", r32, 1, 1);
    r36 = DYMsg(r2, r35, 1);
    goto label_0x1efdb4;
    r37 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:", r35, 1, 1);
    r38 = DYMsg(r2, r37, 1);
    goto label_0x1efdb4;
    r39 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r37, 1, 1);
    r40 = DYMsg(r2, r39, (self + 8));
    goto label_0x1efdb4;
    r41 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:", r39, (self + 8), 1);
    r42 = DYMsg(self, @selector(currentDiggObj));
    if (r42) goto label_0x1efcfc;
    r43 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), (self + 8));
    r44 = DYMsg(r2, r41, 1);

label_0x1efd0c: ;
    if (r42) goto label_0x1efdb0;
    goto label_0x1efdb0;
    r45 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:");
    r46 = DYMsg(r2, r45, 1);
    goto label_0x1efdb4;
    r47 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r45, 1);
    r48 = DYMsg(r2, r47, 1);
    goto label_0x1efdb4;
    r49 = DYCallSDK(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r47, 1, 1);
    r50 = DYMsg(self, @selector(currentDiggObj));
    r51 = DYMsg(r2, r49, r50);
    goto label_0x1efdb0;
    r52 = DYCallSDK(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r49, r50, 1);
    r53 = DYMsg(self, @selector(currentDiggObj));
    r54 = DYMsg(r2, r52, 1);

label_0x1efdb4: ;
    g_data_0x88be24 = 0;
    r55 = DYMsg(self, @selector(sentCount));
    r56 = DYMsg(self, @selector(setSentCount:), (r55 + 1));
    r57 = DYMsg(self, @selector(updateStatusPill));
    r58 = DYMsg(self, @selector(sentCount));
    r59 = DYMsg(self, @selector(targetCount));
    if (r58 >= r59) goto label_0x1efe18;
    r60 = DYMsg(self, @selector(intervalSec));
    r61 = DYMsg(self, @selector(sentCount));
    r62 = DYMsg(self, @selector(setNextFireTS:), (r55 + 1));
    goto label_0x1efbd4;

label_0x1efe18: ;
    r63 = DYMsg(self, @selector(sentCount));
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本轮自动点赞完成（%ld 次）");
    r65 = DYMsg(self, @selector(stopSilent:reason:), 0, r64);
    goto label_0x1efbd4;
    if (w1 != 1) goto label_0x1efe7c;
    r66 = DYCallSDK(objc_begin_catch, r64, 0, r64);
    r67 = DYCallSDK(objc_end_catch, r66, 0, r64);

label_0x1efe68: ;
    g_data_0x88be24 = 0;
    goto label_0x1efbd0;

label_0x1efe7c: ;
    r68 = __Unwind_Resume();

label_0x1efba4: ;
label_0x1efbc4: ;
label_0x1efbc8: ;
label_0x1efcfc: ;
label_0x1efdb0: ;
    return;
}

// [0x1efe80..0x1efe94]
- (id)activeStore {
    return self->_activeStore;
}

// [0x1efe94..0x1efe98]
- (void)setActiveStore:(id)activeStore {
    self->_activeStore = activeStore;
    return;
}

// [0x1efe98..0x1efe9c]
- (NSInteger)kind {
    return self->_kind;
}

// [0x1efe9c..0x1efea0]
- (void)setKind:(NSInteger)kind {
    self->_kind = kind;
    return;
}

// [0x1efea0..0x1efea8]
- (CGPoint)tapPoint {
    return self->_tapPoint;
}

// [0x1efea8..0x1efeb0]
- (void)setTapPoint:(CGPoint)tapPoint {
    self->_tapPoint = tapPoint;
    return;
}

// [0x1efeb0..0x1efeb8]
- (CGPoint)normPoint {
    return self->_normPoint;
}

// [0x1efeb8..0x1efec0]
- (void)setNormPoint:(CGPoint)normPoint {
    self->_normPoint = normPoint;
    return;
}

// [0x1efec0..0x1efec4]
- (id)currentDiggObj {
    return self->_currentDiggObj;
}

// [0x1efec4..0x1efee0]
- (void)setCurrentDiggObj:(id)currentDiggObj {
    self->_currentDiggObj = currentDiggObj;
    return;
}

// [0x1efee0..0x1efee4]
- (NSInteger)currentDiggInt {
    return self->_currentDiggInt;
}

// [0x1efee4..0x1efee8]
- (void)setCurrentDiggInt:(NSInteger)currentDiggInt {
    self->_currentDiggInt = currentDiggInt;
    return;
}

// [0x1efee8..0x1efeec]
- (NSInteger)sentCount {
    return self->_sentCount;
}

// [0x1efeec..0x1efef0]
- (void)setSentCount:(NSInteger)sentCount {
    self->_sentCount = sentCount;
    return;
}

// [0x1efef0..0x1efef4]
- (NSInteger)targetCount {
    return self->_targetCount;
}

// [0x1efef4..0x1efef8]
- (void)setTargetCount:(NSInteger)targetCount {
    self->_targetCount = targetCount;
    return;
}

// [0x1efef8..0x1efefc]
- (double)intervalSec {
    return self->_intervalSec;
}

// [0x1efefc..0x1eff00]
- (void)setIntervalSec:(double)intervalSec {
    self->_intervalSec = intervalSec;
    return;
}

// [0x1eff00..0x1eff04]
- (double)nextFireTS {
    return self->_nextFireTS;
}

// [0x1eff04..0x1eff08]
- (void)setNextFireTS:(double)nextFireTS {
    self->_nextFireTS = nextFireTS;
    return;
}

// [0x1eff08..0x1eff0c]
- (id)timer {
    return self->_timer;
}

// [0x1eff0c..0x1eff28]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x1eff28..0x1eff2c]
- (id)promptSession {
    return self->_promptSession;
}

// [0x1eff2c..0x1eff48]
- (void)setPromptSession:(id)promptSession {
    self->_promptSession = promptSession;
    return;
}


@end
