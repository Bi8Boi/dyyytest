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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1ee4a0;
    r2 = [[NSString alloc] initWithData:arg1 encoding:4];
    if (!r2) goto label_0x1ee4a8;
    goto label_0x1ee4c0;

label_0x1ee4a0: ;
    goto label_0x1ee4c4;

label_0x1ee4a8: ;
    r3 = [[NSString alloc] initWithData:arg1 encoding:5];

label_0x1ee4c4: ;
    r4 = [NSMutableArray array];
    r5 = [NSMutableSet set];
    r6 = [((r3 == 0) ? @"" : r3) length];
    if (!r6) goto label_0x1ee7b0;
    r7 = [((r3 == 0) ? @"" : r3) rangeOfString:@"\"stream_data\""];
    if (r7 != 9223372036854775807) goto label_0x1ee548;
    r8 = [((r3 == 0) ? @"" : r3) rangeOfString:@"stream_data"];
    if (r8 == 9223372036854775807) goto label_0x1ee674;

label_0x1ee548: ;
    r9 = [((r3 == 0) ? @"" : r3) length];
    r10 = [((r3 == 0) ? @"" : r3) rangeOfString:@"{" options:0 range:(v0 + v1)];
    if (r10 == 9223372036854775807) goto label_0x1ee674;
    r11 = [((r3 == 0) ? @"" : r3) length];
    if (r10 >= r11) goto label_0x1ee624;
    r12 = [((r3 == 0) ? @"" : r3) characterAtIndex:r10];
    if (r12 != 0x7b) goto label_0x1ee624;

label_0x1ee5b0: ;
    if (r10 >= r11) goto label_0x1ee630;
    r13 = [((r3 == 0) ? @"" : r3) characterAtIndex:r10];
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
    r14 = [((r3 == 0) ? @"" : r3) substringWithRange:9223372036854775807];
    r15 = hook_or_fn_0x1edd60(r14, r4, 9223372036854775807, 0);
    r16 = [(id)r4 count];
    if (r16) goto label_0x1ee70c;
    r17 = [NSRegularExpression regularExpressionWithPattern:@"<webcast-reflow-player[^>]+url=\"([^\"]+)\"[^>]+backupUrl=\"([^\"]+)\"[^>]*>" options:0 error:0];
    r18 = [((r3 == 0) ? @"" : r3) length];
    r19 = [(id)r17 enumerateMatchesInString:((r3 == 0) ? @"" : r3) options:0 range:0 usingBlock:r18];
    r20 = [(id)r4 count];
    if (r20) goto label_0x1ee794;
    r21 = [NSRegularExpression regularExpressionWithPattern:@"https?:\\\\?/\\\\?/[^\"'\\\\s]+\\.(?:flv|m3u8)[^\"'\\\\s]*" options:0 error:0];
    r22 = [((r3 == 0) ? @"" : r3) length];
    r23 = [(id)r21 enumerateMatchesInString:((r3 == 0) ? @"" : r3) options:0 range:0 usingBlock:r22];

label_0x1ee794: ;
    r24 = [(id)r4 sortUsingComparator:__global_block_0x1ee954];
    r25 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, __global_block_0x1ee954);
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
    r1 = [(id)arg1 numberOfRanges];
    if (r1 < 3) goto label_0x1ee8b4;
    r2 = [(id)arg1 rangeAtIndex:1];
    r3 = [arg0[0x30] substringWithRange:r2];
    r4 = hook_or_fn_0x1ee110(v21, v22, r3, 0);
    r5 = [(id)arg1 rangeAtIndex:2];
    r6 = [arg0[0x30] substringWithRange:r5];
    r7 = hook_or_fn_0x1ee110(v21, v22, r6, 0);

label_0x1ee8b4: ;
    return arg1;
}

// [0x1ee8c0..0x1ee908]
DYVal hook_or_fn_0x1ee8c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v19, v20;
    r1 = [(id)arg1 range];
    r2 = [arg0[0x30] substringWithRange:r1];
    r3 = hook_or_fn_0x1ee110(v19, v20, r2, 0);
    return r2;
}

// [0x1ee908..0x1ee954]
DYVal hook_or_fn_0x1ee908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0[0x20]) goto label_0x1ee940;
    r1 = [arg0[0x28] count];
    if (!r1) goto label_0x1ee940;
    r2 = [(id)*(arg0 + 0x30) handleResolvedStreams:arg0[0x28]];
    return *(arg0 + 0x30);

label_0x1ee940: ;
    return hook_or_fn_0x1f7510(@"未解析到可录制直播流（可能未开播或受加密限制）");
}

// [0x1ee954..0x1ee9b0] // GlobalBlock struct @ 0x7420a8
DYVal __global_block_invoke_0x1ee954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"score"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"score"];
    r3 = [(id)r1 compare:r2];
    return r3;
}

// [0x1ee9b0..0x1eea0c] // GlobalBlock struct @ 0x742058
DYVal __global_block_invoke_0x1ee9b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"score"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"score"];
    r3 = [(id)r1 compare:r2];
    return r3;
}

// [0x1eea0c..0x1eeae0]
DYVal hook_or_fn_0x1eea0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg0 lowercaseString];
    r2 = [(id)r1 containsString:@"origin"];
    if ((r2 & 1)) goto label_0x1eea58;
    r3 = [(id)r1 containsString:@"or4"];
    if ((r3 & 1)) goto label_0x1eea58;
    r4 = [(id)r1 containsString:@"full_hd"];
    if (!(r4 & 1)) goto label_0x1eea6c;

label_0x1eea58: ;
    return 1;

label_0x1eea6c: ;
    r5 = [(id)r1 containsString:@"uhd"];
    if ((r5 & 1)) goto label_0x1eea8c;
    r6 = [(id)r1 containsString:@"bluray"];
    if (!(r6 & 1)) goto label_0x1eea94;

label_0x1eea8c: ;
    goto label_0x1eea5c;

label_0x1eea94: ;
    r7 = [(id)r1 containsString:@"hd"];
    if (!(r7 & 1)) goto label_0x1eeaac;
    goto label_0x1eea5c;

label_0x1eeaac: ;
    r8 = [(id)r1 containsString:@"sd"];
    if (!(r8 & 1)) goto label_0x1eeac4;
    goto label_0x1eea5c;

label_0x1eeac4: ;
    r9 = [(id)r1 containsString:@"ld"];
    goto label_0x1eea5c;

label_0x1eea5c: ;
    return (DYVal)DYVal();
}

// [0x1eeae0..0x1eec50] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x1eeae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1eec40;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x1eec40;
    r5 = [(id)arg2 objectForKeyedSubscript:@"main"];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"main", v30);
    if (!(r7 & 1)) goto label_0x1eeb6c;
    r8 = [(id)arg2 objectForKeyedSubscript:@"main"];
    goto label_0x1eeb74;
    r9 = hook_or_fn_0x1eea0c(arg1, r6, @"main", v30);
    r10 = [(id)arg2 objectForKeyedSubscript:@"flv"];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"flv", v30);
    if (!(r12 & 1)) goto label_0x1eebe0;
    r13 = [(id)arg2 objectForKeyedSubscript:@"flv"];
    r14 = hook_or_fn_0x1ee110(r10, r12, r13, r9);

label_0x1eebe0: ;
    r15 = [(id)arg2 objectForKeyedSubscript:@"hls"];
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"hls");
    if (!(r17 & 1)) goto label_0x1eec3c;
    r18 = [(id)arg2 objectForKeyedSubscript:@"hls"];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1eec94;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1eece8;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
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
    r1 = [arg0[0x20] statusPill];
    r2 = [(id)r1 removeFromSuperview];
    r3 = [arg0[0x20] setStatusPill:0];
    return [arg0[0x20] setStatusLabel:0];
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
    r2 = [arg0[0x20] statusPill];
    if (r2) goto label_0x1eef4c;
    r3 = [(id)r1 safeAreaInsets];
    r4 = [(id)r1 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, v30, arg2, arg3);
    r6 = [[UIView alloc] initWithFrame:CGRectMake((((d0 + 8) + -126) * 0.5), 0.5, 126, 28)];
    r7 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r8 = [(id)r6 setBackgroundColor:r7];
    r9 = [(id)r6 layer];
    r10 = [(id)r9 setCornerRadius:14];
    r11 = [(id)r6 layer];
    r12 = [(id)r11 setBorderWidth:0.7];
    r13 = [UIColor colorWithWhite:r7 alpha:arg3];
    r14 = [(id)r13 CGColor];
    r15 = [(id)r6 layer];
    r16 = [(id)r15 setBorderColor:r14];
    r17 = [(id)r6 layer];
    r18 = [(id)r17 setZPosition:r14];
    r19 = [(id)r6 bounds];
    r20 = [[UILabel alloc] initWithFrame:CGRectMake(9950, 0.28, 0.18, 0.92)];
    r21 = [(id)r20 setAutoresizingMask:18];
    r22 = [(id)r20 setTextAlignment:1];
    r23 = [UIFont monospacedDigitSystemFontOfSize:1 weight:arg3];
    r24 = [(id)r20 setFont:r23];
    r25 = [UIColor whiteColor];
    r26 = [(id)r20 setTextColor:r25];
    r27 = [(id)r20 setText:@"● 录制 00:00"];
    r28 = [(id)r6 addSubview:r20];
    r29 = [[UITapGestureRecognizer alloc] initWithTarget:arg0[0x20] action:@selector(stopRecording)];
    r30 = [(id)r6 addGestureRecognizer:r29];
    r31 = [arg0[0x20] setStatusPill:r6];
    r32 = [arg0[0x20] setStatusLabel:r20];

label_0x1eef4c: ;
    r33 = [arg0[0x20] statusPill];
    r34 = [(id)r33 superview];
    if (r34 == r1) goto label_0x1eef98;
    r35 = [arg0[0x20] statusPill];
    r36 = [(id)r1 addSubview:r35];

label_0x1eef98: ;
    r37 = [arg0[0x20] statusPill];
    r38 = [(id)r1 bringSubviewToFront:r37];
    r39 = [arg0[0x20] statusPill];
    r40 = [(id)r39 setHidden:0];

label_0x1eefcc: ;
    return r1;
}

// [0x1eefd8..0x1ef044] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1eefd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ef000;
    goto label_0x1ef034;

label_0x1ef000: ;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1ef02c;
    r5 = [(id)arg0 stringValue];
    goto label_0x1ef034;

label_0x1ef02c: ;
    return @"";

label_0x1ef034: ;
    return (DYVal)DYVal();
}

// [0x1ef0a8..0x1ef0cc]
DYVal hook_or_fn_0x1ef0a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88dd68 = r1;
    return g_data_0x88dd68;
}

// [0x1eff6c..0x1eff8c]
DYVal hook_or_fn_0x1eff6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x1eff8c..0x1f0000]
DYVal hook_or_fn_0x1eff8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg1) goto label_0x1effdc;
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1f0000(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1effc0;
    goto label_0x1effdc;
    r3 = [(id)arg0 methodSignatureForSelector:1];
    r4 = hook_or_fn_0x1f0078(r3, arg2, 1, arg3);
    return r4;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, arg2, 1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, arg2, 1, arg3);
    goto label_0x1effdc;

label_0x1effc0: ;
label_0x1effdc: ;
    return (DYVal)DYVal();
}

// [0x1f0000..0x1f0078] // Refs: NSMethodSignature
DYVal hook_or_fn_0x1f0000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x1f0060;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f0060;
    r2 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1f0060;
    r3 = [NSMethodSignature signatureWithObjCTypes:r2];
    r4 = hook_or_fn_0x1f0078(r3, arg2, r2, arg3);
    goto label_0x1f0064;
    if (arg2 != 1) goto label_0x1f0074;
    r5 = DY_SDK_CALL(objc_begin_catch, r3, arg2, r2, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, arg2, r2, arg3);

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
    r1 = [(id)arg0 methodReturnType];
    r2 = hook_or_fn_0x1f021c(r1, arg1, v30, arg3);
    if ((*r2) != 0x76) goto label_0x1f01fc;
    if (r2[0x1]) goto label_0x1f01fc;
    r3 = [(id)arg0 numberOfArguments];
    r4 = [(id)arg1 count];
    if (r3 != (r4 + 2)) goto label_0x1f01fc;
    r5 = [(id)arg1 count];
    if (0 >= r5) goto label_0x1f0214;
    r6 = [(id)arg0 getArgumentTypeAtIndex:(0 + 2)];
    r7 = hook_or_fn_0x1f021c(r6, arg1, (0 + 2), arg3);
    r8 = [(id)arg1 objectAtIndexedSubscript:0];
    r9 = [(id)r8 UTF8String];
    if ((*r9) == 64) goto label_0x1f0154;
    if ((*r9) != 0x42) goto label_0x1f015c;
    if (r9[0x1]) goto label_0x1f015c;
    if ((*r7) == 0x63) goto label_0x1f01ec;
    if ((*r7) != 0x42) goto label_0x1f01fc;
    goto label_0x1f01ec;

label_0x1f0154: ;
    if (!r9[0x1]) goto label_0x1f01a8;
    r10 = DY_SDK_CALL(strcmp, r9, "CGPoint");
    if (!r10) goto label_0x1f0188;
    r11 = DY_SDK_CALL(strcmp, r9, "PTR");
    if (!r11) goto label_0x1f0198;
    r12 = DY_SDK_CALL(strcmp, r9, "INT");
    if (!r12) goto label_0x1f01b8;
    goto label_0x1f018c;

label_0x1f018c: ;
    r13 = DY_SDK_CALL(strcmp);
    if (r13) goto label_0x1f01fc;
    goto label_0x1f01f4;

label_0x1f0198: ;
    if ((*r7) != 0x5e) goto label_0x1f01fc;
    goto label_0x1f01f4;

label_0x1f01a8: ;
    if ((*r7) != 64) goto label_0x1f01fc;
    goto label_0x1f01f4;

label_0x1f01b8: ;
    if ((*r7) == 0x49) goto label_0x1f01ec;
    if ((*r7) == 0x4c) goto label_0x1f01ec;
    if ((*r7) == 0x51) goto label_0x1f01ec;
    if ((*r7) == 0x69) goto label_0x1f01ec;
    if ((*r7) == 0x6c) goto label_0x1f01ec;
    if ((*r7) != 0x71) goto label_0x1f01fc;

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
    r1 = DY_SDK_CALL(dispatch_once, 0x88dd70, &local_0x8);
    goto label_0x1ef080;
    return (id)DYVal();
}

// [0x1ef0cc..0x1ef224]
- (id)makePromptContentProcessing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x38;
    DYVal v2, v3;
    r1 = [DKPromptContent new];
    r2 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r3 = [UIImage systemImageNamed:@"heart.fill" withConfiguration:r2];
    r4 = [(id)r1 setIcon:r3];
    r5 = [self sentCount];
    r6 = [self targetCount];
    r7 = [NSString stringWithFormat:@"自动点赞中 %ld/%ld"];
    r8 = [(id)r1 setTitle:r7];
    r9 = [(id)r1 setSubtitle:0];
    r10 = [(id)r1 setTone:0];
    r11 = [(id)r1 setProgressMode:1];
    r12 = [self targetCount];
    if (r12 < 1) goto label_0x1ef1b8;
    r13 = [self sentCount];
    r14 = [self targetCount];
    goto label_0x1ef1bc;

label_0x1ef1b8: ;

label_0x1ef1bc: ;
    r15 = [(id)r1 setProgress:v2];
    *&local_0x38 = /* weak */ self;
    r16 = [(id)r1 setCardAction:&local_0x10];
    r17 = [(id)r1 setCardActionDismisses:0];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x1ef250..0x1ef364]
- (void)stopSilent:(BOOL)stopSilent reason:(id)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x30, local_0x8;
    r1 = [self timer];
    r2 = [self sentCount];
    r3 = [self timer];
    r4 = [(id)r3 invalidate];
    r5 = [self setTimer:0];
    r6 = [self setActiveStore:0];
    r7 = [self setCurrentDiggObj:0];
    r8 = [self setKind:0];
    r9 = [self promptSession];
    r10 = [self setPromptSession:0];
    if ((stopSilent & 1)) goto label_0x1ef324;
    if (!r1) goto label_0x1ef324;
    r11 = reason.length;
    if (!r11) goto label_0x1ef324;
    r12 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, 0, reason);
    goto label_0x1ef350;

label_0x1ef324: ;
    if (!r9) goto label_0x1ef354;
    r13 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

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
    if ((preferred - 1) hi 12) goto label_0x1ef52c;
    return ((0x1ef39c + (0x5c229a[(preferred - 1)] << 2)))(resolveCallableKindForStore, _cmd, resolveCallableKindForStore, preferred);
    r1 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", resolveCallableKindForStore, preferred);
    r2 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r1, @[@"B", @"CGPoint", @"d", @"B", @"@"], preferred);
    if (!(r2 & 1)) goto label_0x1ef52c;
    goto label_0x1ef544;

label_0x1ef3b8: ;
    goto label_0x1ef5c8;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:");
    r4 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r3, @[@"CGPoint", @"INT", @"B"]);
    if (!(r4 & 1)) goto label_0x1ef52c;

label_0x1ef3d8: ;
    goto label_0x1ef5c8;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:");
    r6 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r5, @[@"B", @"CGPoint", @"d", @"B"]);
    if (!(r6 & 1)) goto label_0x1ef52c;
    goto label_0x1ef5c4;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked", r5, @[@"B", @"CGPoint", @"d", @"B"]);
    r8 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r7, NSArray0__struct);
    if (!(r8 & 1)) goto label_0x1ef52c;
    goto label_0x1ef5c8;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r7, NSArray0__struct);
    r10 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r9, @[@"B", @"CGPoint", @"d", @"B", @"INT"]);
    if (!(r10 & 1)) goto label_0x1ef52c;

label_0x1ef430: ;
    goto label_0x1ef5c8;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:");
    r12 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r11, @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"]);
    if (!(r12 & 1)) goto label_0x1ef52c;
    goto label_0x1ef584;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:", r11, @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"]);
    r14 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r13, @[@"B", @"CGPoint", @"d", @"CGPoint"]);
    if (!(r14 & 1)) goto label_0x1ef52c;
    goto label_0x1ef5a4;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r13, @[@"B", @"CGPoint", @"d", @"CGPoint"]);
    r16 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r15, @[@"CGPoint", @"PTR", @"B"]);
    if (!(r16 & 1)) goto label_0x1ef52c;

label_0x1ef488: ;
    goto label_0x1ef5c8;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:");
    r18 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r17, @[@"B", @"CGPoint", @"d", @"@"]);
    if (!(r18 & 1)) goto label_0x1ef52c;
    goto label_0x1ef564;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:", r17, @[@"B", @"CGPoint", @"d", @"@"]);
    r20 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r19, @[@"B", @"CGPoint", @"d"]);
    if (!(r20 & 1)) goto label_0x1ef52c;

label_0x1ef4c4: ;
    goto label_0x1ef5c8;
    r21 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:");
    r22 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r21, @[@"B", @"CGPoint", @"d", @"B", @"PTR"]);
    if (!(r22 & 1)) goto label_0x1ef52c;

label_0x1ef4e4: ;
    goto label_0x1ef5c8;
    r23 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:");
    r24 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r23, @[@"CGPoint", @"@", @"B"]);
    if (!(r24 & 1)) goto label_0x1ef52c;

label_0x1ef504: ;
    goto label_0x1ef5c8;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:");
    r26 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r25, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    if (!(r26 & 1)) goto label_0x1ef52c;

label_0x1ef524: ;
    goto label_0x1ef5c8;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:");
    r28 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r27, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    if (!(r28 & 1)) goto label_0x1ef54c;

label_0x1ef544: ;
    goto label_0x1ef5c8;
    r29 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:");
    r30 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r29, @[@"B", @"CGPoint", @"d", @"@"]);
    if (!(r30 & 1)) goto label_0x1ef56c;

label_0x1ef564: ;
    goto label_0x1ef5c8;
    r31 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:");
    r32 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r31, @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"]);
    if (!(r32 & 1)) goto label_0x1ef58c;

label_0x1ef584: ;
    goto label_0x1ef5c8;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:");
    r34 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r33, @[@"B", @"CGPoint", @"d", @"CGPoint"]);
    if (!(r34 & 1)) goto label_0x1ef5ac;

label_0x1ef5a4: ;
    goto label_0x1ef5c8;
    r35 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:");
    r36 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r35, @[@"B", @"CGPoint", @"d", @"B"]);
    if (!(r36 & 1)) goto label_0x1ef5d8;

label_0x1ef5c4: ;
    return 5;
    r37 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:");
    r38 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r37, @[@"B", @"CGPoint", @"d"]);
    if ((r38 & 1)) goto label_0x1ef4c4;
    r39 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r37, @[@"B", @"CGPoint", @"d"]);
    r40 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r39, @[@"B", @"CGPoint", @"d", @"B", @"PTR"]);
    if ((r40 & 1)) goto label_0x1ef4e4;
    r41 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r39, @[@"B", @"CGPoint", @"d", @"B", @"PTR"]);
    r42 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r41, @[@"CGPoint", @"PTR", @"B"]);
    if ((r42 & 1)) goto label_0x1ef488;
    r43 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r41, @[@"CGPoint", @"PTR", @"B"]);
    r44 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r43, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    if ((r44 & 1)) goto label_0x1ef524;
    r45 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r43, @[@"B", @"CGPoint", @"d", @"B", @"@"]);
    r46 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r45, @[@"B", @"CGPoint", @"d", @"B", @"INT"]);
    if ((r46 & 1)) goto label_0x1ef430;
    r47 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r45, @[@"B", @"CGPoint", @"d", @"B", @"INT"]);
    r48 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r47, @[@"CGPoint", @"@", @"B"]);
    if ((r48 & 1)) goto label_0x1ef504;
    r49 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r47, @[@"CGPoint", @"@", @"B"]);
    r50 = hook_or_fn_0x1eff8c(resolveCallableKindForStore, r49, @[@"CGPoint", @"INT", @"B"]);
    if ((r50 & 1)) goto label_0x1ef3d8;
    r51 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked", r49, @[@"CGPoint", @"INT", @"B"]);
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
    r1 = [self timer];
    if (!r1) goto label_0x1ef704;
    r2 = [self stopSilent:0 reason:0];
    return;

label_0x1ef704: ;
    if (!store) goto label_0x1ef6f4;
    r3 = [self resolveCallableKindForStore:store preferred:(*info)];
    if (!r3) goto label_0x1ef998;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 integerForKey:@"DYInsPro_LiveAutoLikeTarget"];
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 integerForKey:@"DYInsPro_LiveAutoLikeInterval"];
    r8 = UIScreen.mainScreen;
    r9 = [(id)r8 bounds];
    if (info[0x18] > 0.0) goto label_0x1ef810;
    if (info[0x20] <= 0.0) goto label_0x1ef844;

label_0x1ef810: ;
    r10 = [self setActiveStore:store];
    r11 = [self setKind:r3];
    r12 = [self setTapPoint:r3];
    r13 = [self setNormPoint:r3];
    r14 = [self setCurrentDiggObj:diggObj];
    r15 = [self setCurrentDiggInt:info[0x30]];
    *(self + 0x8) = info[0x30];
    r16 = [self setSentCount:0];
    r17 = [self setTargetCount:(((r5 - 0x7d1) < -0x79f) ? 300 : r5)];
    r18 = [self setIntervalSec:(((r5 - 0x7d1) < -0x79f) ? 300 : r5)];
    r19 = DY_SDK_CALL(CACurrentMediaTime, r18, (((r5 - 0x7d1) < -0x79f) ? 300 : r5));
    r20 = [self setNextFireTS:(((r5 - 0x7d1) < -0x79f) ? 300 : r5)];
    *&local_0x28 = /* weak */ self;
    r21 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r22 = [self setTimer:r21];
    r23 = [NSRunLoop mainRunLoop];
    r24 = [self timer];
    r25 = [(id)r23 addTimer:r24 forMode:(*NSRunLoopCommonModes)];
    r26 = [self updateStatusPill];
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
    r1 = [self timer];
    if (!r1) goto label_0x1efbbc;
    r2 = [self activeStore];
    if (!r2) goto label_0x1efbc8;
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 applicationState];
    if (r4) goto label_0x1efbc4;
    r5 = hook_or_fn_0x3812a4(r4, v30);
    if (!(r5 & 1)) goto label_0x1efbc4;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 boolForKey:@"DYInsPro_LiveAutoLikeEnabled"];
    if (!(r7 & 1)) goto label_0x1efbc8;
    r8 = DY_SDK_CALL(CACurrentMediaTime, r3, v30, @"DYInsPro_LiveAutoLikeEnabled");
    r9 = [self nextFireTS];
    if (d8 > d0) goto label_0x1efbd4;
    r10 = DY_SDK_CALL(arc4random_uniform, 17, v30, @"DYInsPro_LiveAutoLikeEnabled");
    r11 = DY_SDK_CALL(arc4random_uniform, 17, v30, @"DYInsPro_LiveAutoLikeEnabled");
    r12 = [self tapPoint];
    r13 = [self tapPoint];
    r14 = UIScreen.mainScreen;
    r15 = [(id)r14 bounds];
    r16 = [self normPoint];
    r17 = [self normPoint];
    r18 = [self intervalSec];
    g_data_0x88be24 = 1;
    r19 = [self kind];
    if ((r19 - 1) hi 12) goto label_0x1efe68;
    ((0x1efb6c + (0x5c22a7[(r19 - 1)] << 2)))(r19, v30, @"DYInsPro_LiveAutoLikeEnabled");
    return;
    r20 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", v30, @"DYInsPro_LiveAutoLikeEnabled");
    r21 = [self currentDiggObj];
    if (r21) goto label_0x1efba4;
    r22 = [NSValue valueWithCGPoint:@"DYInsPro_LiveAutoLikeEnabled"];
    r23 = objc_msgSend(r2, r20, 1);
    goto label_0x1efd0c;

label_0x1efbbc: ;
    return;

label_0x1efbd0: ;
    r24 = [(id)v0 stopSilent:v2 reason:v3];

label_0x1efbd4: ;
    return;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", v30);
    r26 = [self currentDiggInt];
    r27 = objc_msgSend(r2, r25, r26);
    goto label_0x1efdb4;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:", r25, r26, 1);
    r29 = objc_msgSend(r2, r28, 1);
    goto label_0x1efdb4;
    r30 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked", r28, 1, 1);
    r31 = objc_msgSend(r2, r30, 1);
    goto label_0x1efdb4;
    r32 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r30, 1, 1);
    r33 = [self currentDiggInt];
    r34 = objc_msgSend(r2, r32, 1);
    goto label_0x1efdb4;
    r35 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", r32, 1, 1);
    r36 = objc_msgSend(r2, r35, 1);
    goto label_0x1efdb4;
    r37 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:", r35, 1, 1);
    r38 = objc_msgSend(r2, r37, 1);
    goto label_0x1efdb4;
    r39 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r37, 1, 1);
    r40 = objc_msgSend(r2, r39, (self + 8));
    goto label_0x1efdb4;
    r41 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:normalizedPosition:", r39, (self + 8), 1);
    r42 = [self currentDiggObj];
    if (r42) goto label_0x1efcfc;
    r43 = [NSValue valueWithCGPoint:(self + 8)];
    r44 = objc_msgSend(r2, r41, 1);

label_0x1efd0c: ;
    if (r42) goto label_0x1efdb0;
    goto label_0x1efdb0;
    r45 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:");
    r46 = objc_msgSend(r2, r45, 1);
    goto label_0x1efdb4;
    r47 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r45, 1);
    r48 = objc_msgSend(r2, r47, 1);
    goto label_0x1efdb4;
    r49 = DY_SDK_CALL(NSSelectorFromString, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", r47, 1, 1);
    r50 = [self currentDiggObj];
    r51 = objc_msgSend(r2, r49, r50);
    goto label_0x1efdb0;
    r52 = DY_SDK_CALL(NSSelectorFromString, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", r49, r50, 1);
    r53 = [self currentDiggObj];
    r54 = objc_msgSend(r2, r52, 1);

label_0x1efdb4: ;
    g_data_0x88be24 = 0;
    r55 = [self sentCount];
    r56 = [self setSentCount:(r55 + 1)];
    r57 = [self updateStatusPill];
    r58 = [self sentCount];
    r59 = [self targetCount];
    if (r58 >= r59) goto label_0x1efe18;
    r60 = [self intervalSec];
    r61 = [self sentCount];
    r62 = [self setNextFireTS:(r55 + 1)];
    goto label_0x1efbd4;

label_0x1efe18: ;
    r63 = [self sentCount];
    r64 = [NSString stringWithFormat:@"本轮自动点赞完成（%ld 次）"];
    r65 = [self stopSilent:0 reason:r64];
    goto label_0x1efbd4;
    if (w1 != 1) goto label_0x1efe7c;
    r66 = DY_SDK_CALL(objc_begin_catch, r64, 0, r64);
    r67 = DY_SDK_CALL(objc_end_catch, r66, 0, r64);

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

// [0x1eff48..0x1eff6c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
