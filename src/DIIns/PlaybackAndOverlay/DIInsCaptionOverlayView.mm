// ============================================================================
//  DIInsCaptionOverlayView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsCaptionOverlayView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x887ac8 | Instance Size: 64 bytes
//  Members   : 8 ivars, 12 properties, 24 methods, 16 helper/hook funcs
//  Pref Keys : DYInsLongPressCopyDescription
//  Class Refs: DKPromptContent, NSArray, NSAttributedString, NSCharacterSet, NSDictionary, NSLayoutManager, NSMutableArray, NSMutableAttributedString (+21 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3d40d8..0x3d4104]
DYVal hook_or_fn_0x3d40d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(followPill));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    return r1;
}

// [0x3d4104..0x3d41a8]
DYVal hook_or_fn_0x3d4104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v4;
    r1 = DYMsg(arg0[0x20], @selector(followFeedbackGen));
    if (r1 != arg0[0x28]) goto label_0x3d41a0;
    r2 = DYMsg(arg0[0x20], @selector(showingFollowedFeedback));
    if (!r2) goto label_0x3d41a0;
    r3 = DYMsg(arg0[0x20], @selector(setShowingFollowedFeedback:), 0);
    r4 = DYMsg(arg0[0x20], @selector(followPill));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    r6 = DYMsg(arg0[0x20], @selector(followPill));
    r7 = DYMsg(r6, @selector(setAlpha:), 1);
    r8 = DYMsg(arg0[0x20], @selector(followPill));
    r9 = DYMsg(r8, @selector(setUserInteractionEnabled:), 1);
    r10 = DYMsg(arg0[0x20], @selector(lastMaxWidth));
    return DYMsg(arg0[0x20], @selector(relayoutNameAndFollowWithShowFollow:followWidth:maxWidth:), 0, arg3, v4);

label_0x3d41a0: ;
    return v0;
}

// [0x3d41a8..0x3d41cc]
DYVal hook_or_fn_0x3d41a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(performFollowAction));
    return *(arg0 + 0x20);
}

// [0x3d41cc..0x3d4304] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x3d41cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2, v30;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3d42dc;
    r2 = hook_or_fn_0x3cd778(arg0, @"currentItemId", v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x3d4248;
    r5 = DYMsg(r2, @selector(length));
    if (!r5) goto label_0x3d4248;
    r6 = DYMsg(r2, @selector(copy));
    r7 = hook_or_fn_0x3d4350(r6, r3, v30, arg3);
    r8 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r6, arg1);

label_0x3d4248: ;
    r9 = hook_or_fn_0x3cd778(arg0, @"transitionManager");
    r10 = DYCallSDK(NSSelectorFromString, @"generateTransitionParams", @"transitionManager");
    if (!r9) goto label_0x3d42d4;
    r11 = DYCallSDK(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x3d42d4;
    r12 = DYMsg(r9, r10, v2);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x3d42d0;
    r15 = DYMsg(r12, @selector(count));
    if (!r15) goto label_0x3d42d0;
    r16 = DYMsg(r12, @selector(copy));
    r17 = hook_or_fn_0x3d4304(r16, r13);
    r18 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r16, arg1);
    return arg0;
    if (r13 != 1) goto label_0x3d4300;
    r19 = DYCallSDK(objc_begin_catch, arg0, r13, r16, arg1);
    r20 = DYCallSDK(objc_end_catch, r19, r13, r16, arg1);
    goto label_0x3d42d4;

label_0x3d4300: ;
    r21 = __Unwind_Resume();

label_0x3d42d0: ;
label_0x3d42d4: ;
label_0x3d42dc: ;
    return (DYVal)DYVal();
}

// [0x3d4304..0x3d4350]
DYVal hook_or_fn_0x3d4304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f9b8 != -1) goto label_0x3d4338;

label_0x3d4320: ;
    return g_data_0x88f9b0;

label_0x3d4338: ;
    r1 = DYCallSDK(dispatch_once, 0x88f9b8, __global_block_0x3d43d8);
    goto label_0x3d4320;
    return (DYVal)DYVal();
}

// [0x3d4350..0x3d439c]
DYVal hook_or_fn_0x3d4350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f9a8 != -1) goto label_0x3d4384;

label_0x3d436c: ;
    return g_data_0x88f9a0;

label_0x3d4384: ;
    r1 = DYCallSDK(dispatch_once, 0x88f9a8, __global_block_0x3d43a8);
    goto label_0x3d436c;
    return (DYVal)DYVal();
}

// [0x3d439c..0x3d43a8]
DYVal hook_or_fn_0x3d439c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(applyRingMode:), 2);
}

// [0x3d43a8..0x3d43d8] // GlobalBlock struct @ 0x74a818 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3d43a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88f9a0 = r1;
    return g_data_0x88f9a0;
}

// [0x3d43d8..0x3d4408] // GlobalBlock struct @ 0x74a838 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3d43d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88f9b0 = r1;
    return g_data_0x88f9b0;
}

// [0x3d6428..0x3d6504]
DYVal hook_or_fn_0x3d6428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3d64e0;
    r2 = hook_or_fn_0x45c8b4(1, v30, arg2, arg3);
    if (!r2) goto label_0x3d64dc;
    if (g_data_0x88f9d8 != -1) goto label_0x3d64ec;

label_0x3d6470: ;
    r3 = DYMsg(arg0, @selector(string));
    r4 = DYMsg(r3, @selector(length));
    r5 = DYMsg(g_data_0x88f9d0, @selector(enumerateMatchesInString:options:range:usingBlock:), r3, 0, 0, r4);

label_0x3d64e0: ;
    return arg0;

label_0x3d64ec: ;
    r6 = DYCallSDK(dispatch_once, 0x88f9d8, __global_block_0x3d6558);
    goto label_0x3d6470;

label_0x3d64dc: ;
    return (DYVal)DYVal();
}

// [0x3d6504..0x3d6558]
DYVal hook_or_fn_0x3d6504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v22;
    r1 = DYMsg(arg1, @selector(range));
    if (r1 == 9223372036854775807) goto label_0x3d654c;
    r2 = DYMsg(arg1, @selector(range));
    if (arg1 < 2) goto label_0x3d654c;
    r3 = DYMsg(arg1, @selector(range));
    r4 = DYMsg(v22, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), arg0, r3);

label_0x3d654c: ;
    return arg1;
}

// [0x3d6558..0x3d6598] // GlobalBlock struct @ 0x74a908 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x3d6558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"[#@][^\\s#@，。！？、；：（）()\\[\\]【】]+", 0, 0);
    g_data_0x88f9d0 = r1;
    return g_data_0x88f9d0;
}

// [0x3d6598..0x3d661c] // Refs: NSMutableParagraphStyle, NSParagraphStyle
DYVal hook_or_fn_0x3d6598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSParagraphStyle"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3d65d0;
    r3 = DYMsg(arg1, @selector(mutableCopy));
    goto label_0x3d65dc;

label_0x3d65d0: ;
    r4 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r5 = DYMsg(arg0[0x20], @selector(numberOfLines));
    r6 = DYMsg(r4, @selector(setLineBreakMode:), ((r5 == 1) ? DYVal(2 ) : DYVal(0)));
    r7 = DYMsg(arg0[0x28], @selector(addAttribute:value:range:), DYVal(NSParagraphStyleAttributeName), r4, arg2);
    return arg1;

label_0x3d65dc: ;
    return (DYVal)DYVal();
}

// [0x3d661c..0x3d6690]
DYVal hook_or_fn_0x3d661c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x3d6674;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3d6674;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3d6674;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x3d6678;
    if (r2 != 1) goto label_0x3d668c;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x3d6674: ;
    return 0;

label_0x3d668c: ;
    r7 = __Unwind_Resume();

label_0x3d6678: ;
    return (DYVal)DYVal();
}

// [0x3d6690..0x3d6718]
DYVal hook_or_fn_0x3d6690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DYCallSDK(CGRectInset, arg0, v30, arg2, arg3);
    r2 = DYCallSDK(CGRectContainsPoint, r1, v30, arg2, arg3);
    if (!r2) goto label_0x3d6710;
    r3 = DYCallSDK(CGRectGetMinX, r2, v30, arg2, arg3);
    r4 = DYCallSDK(CGRectGetMaxX, r3, v30, arg2, arg3);
    r5 = DYCallSDK(CGRectGetMinY, r4, v30, arg2, arg3);
    r6 = DYCallSDK(CGRectGetMaxY, r5, v30, arg2, arg3);
    if (((arg0[0x30] - (arg0[0x28] - d0)) * (arg0[0x30] - (arg0[0x28] - d0))) <= arg0[0x20][0x8][0x18]) goto label_0x3d6710;
    *(arg0[0x20][0x8] + 0x18) = ((arg0[0x30] - (arg0[0x28] - d0)) * (arg0[0x30] - (arg0[0x28] - d0)));

label_0x3d6710: ;
    return v0;
}

// [0x3d6718..0x3d6a58] // Refs: NSAttributedString, NSCharacterSet
DYVal hook_or_fn_0x3d6718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x58;
    DYVal v2, v29, v30, v8;
    if (!arg0) goto label_0x3d6928;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3d6928;
    r2 = hook_or_fn_0x02c6b4(arg0, arg1, arg2, v30);
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    if (!r3) goto label_0x3d6930;
    r4 = DYMsg(r2, @selector(viewIfLoaded));
    r5 = hook_or_fn_0x3d0128(r4, @"AWEPlayInteractionDescriptionLabel", 0, v30);
    if (!r5) goto label_0x3d6930;
    r6 = hook_or_fn_0x3d661c(r5, @"attributedText", 0, v30);
    r7 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, 0, v30);
    if (!(r8 & 1)) goto label_0x3d6938;
    r9 = DYMsg(r6, @selector(length));
    if (!r9) goto label_0x3d6938;
    r10 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r11 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r10);
    r12 = DYMsg(((arg2 != 0) ? DYVal(@"@" ) : DYVal(@"#")), @selector(stringByAppendingString:), r11);
    r13 = DYMsg(r6, @selector(length));
    r14 = DYMsg(r6, @selector(enumerateAttribute:inRange:options:usingBlock:), @"YYTextHighlight", 0, r13, 0);
    if (!(v29 - 0x88)[0x28]) goto label_0x3d6940;
    if ((v29 - 0x88)[0x30] != 9223372036854775807) goto label_0x3d6948;
    goto label_0x3d69d8;

label_0x3d6928: ;
    goto label_0x3d6a08;

label_0x3d6930: ;
    goto label_0x3d6a04;

label_0x3d6938: ;
    goto label_0x3d69fc;

label_0x3d6940: ;
    goto label_0x3d69dc;
    r15 = DYCallSDK(NSSelectorFromString, @"tapAction");
    r16 = DYCallSDK(objc_opt_respondsToSelector, 0, r15);
    if (!(r16 & 1)) goto label_0x3d6980;
    r17 = DYCallSDK(NSSelectorFromString, @"tapAction", r15);
    r18 = DYMsg(v8[0x28], r17, v2);
    if (r18) goto label_0x3d69b0;
    r19 = DYCallSDK(NSSelectorFromString, @"highlightTapAction", r17);
    r20 = DYCallSDK(objc_opt_respondsToSelector, r5, r19);
    if (!(r20 & 1)) goto label_0x3d69cc;
    r21 = DYCallSDK(NSSelectorFromString, @"highlightTapAction", r19);
    r22 = DYMsg(r5, r21, v2);
    if (!r22) goto label_0x3d69d0;

label_0x3d69b0: ;
    r23 = (r22[0x10])(r22, r5, r6);
    goto label_0x3d69d4;

label_0x3d69cc: ;

label_0x3d69d0: ;

label_0x3d69d8: ;
    r24 = __Block_object_dispose(&local_0x58, 8);
    r25 = __Block_object_dispose((v29 - 0x88), 8);
    return 0;
    if (8 == 1) goto label_0x3d6a34;
    goto label_0x3d6a4c;
    if (8 != 1) goto label_0x3d6a4c;
    r26 = DYCallSDK(objc_begin_catch, 0, 8);
    r27 = DYCallSDK(objc_end_catch, r26, 8);
    goto label_0x3d69d4;
    r28 = __Block_object_dispose(&local_0x58, 8);
    r29 = __Block_object_dispose((v29 - 0x88), 8);
    r30 = __Unwind_Resume(r27, 8);

label_0x3d6948: ;
label_0x3d6980: ;
label_0x3d69d4: ;
label_0x3d69dc: ;
label_0x3d69fc: ;
label_0x3d6a04: ;
label_0x3d6a08: ;
label_0x3d6a34: ;
label_0x3d6a4c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsCaptionOverlayView

@implementation DIInsCaptionOverlayView

// [0x3d4408..0x3d46ec]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCaptionOverlayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3d46e0;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r7 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel = r7;
    r8 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(setFont:), r5);
    r9 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(setTextColor:), r6);
    r10 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(setNumberOfLines:), 1);
    r11 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(setLineBreakMode:), 2);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowColor:), r13);
    r16 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowOpacity:), r13);
    r18 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowRadius:), r13);
    r20 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOffset:), r13);
    r22 = DYMsg(r1, @selector(addSubview:), ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_singleLineLabel);
    r23 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedScroll = r23;
    r24 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r25 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedScroll, @selector(setBackgroundColor:), r24);
    r26 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedScroll, @selector(setShowsVerticalScrollIndicator:), 0);
    r27 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedScroll, @selector(setHidden:), 1);
    r28 = DYMsg(r1, @selector(addSubview:), ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedScroll);
    r29 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel = r29;
    r30 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(setFont:), r5);
    r31 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(setTextColor:), r6);
    r32 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(setNumberOfLines:), 0);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(layer));
    r36 = DYMsg(r35, @selector(setShadowColor:), r34);
    r37 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(layer));
    r38 = DYMsg(r37, @selector(setShadowOpacity:), r34);
    r39 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(layer));
    r40 = DYMsg(r39, @selector(setShadowRadius:), r34);
    r41 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel, @selector(layer));
    r42 = DYMsg(r41, @selector(setShadowOffset:), r34);
    r43 = DYMsg(((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedScroll, @selector(addSubview:), ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_expandedLabel);
    r44 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleTap:));
    r45 = DYMsg(r1, @selector(addGestureRecognizer:), r44);
    r46 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleLongPressCopy:));
    r47 = DYMsg(r46, @selector(setMinimumPressDuration:), r1);
    r48 = DYMsg(r46, @selector(setDelegate:), r1);
    r49 = DYMsg(r1, @selector(addGestureRecognizer:), r46);
    r50 = DYMsg(r44, @selector(requireGestureRecognizerToFail:), r46);
    ((DIInsCaptionOverlayView *)(id)DYVal(r1))->_desiredHeight = 0x4036000000000000;

label_0x3d46e0: ;
    return r1;
}

// [0x3d46ec..0x3d4734] // Keys: DYInsLongPressCopyDescription
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsLongPressCopyDescription", gestureRecognizer, shouldReceiveTouch);
    if (!r1) goto label_0x3d4724;
    r2 = DYMsg(self, @selector(rawText));
    r3 = DYMsg(r2, @selector(length));
    goto label_0x3d4728;

label_0x3d4724: ;

label_0x3d4728: ;
    return 0;
}

// [0x3d4734..0x3d47dc]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r2 & 1)) goto label_0x3d47b0;
    r3 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    if (!r3) goto label_0x3d47b8;
    r4 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    if (r4 == self) goto label_0x3d47c0;
    r5 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    r6 = DYMsg(self, @selector(isDescendantOfView:), r5);
    goto label_0x3d47c4;

label_0x3d47b0: ;
    goto label_0x3d47cc;

label_0x3d47b8: ;
    goto label_0x3d47c8;

label_0x3d47c0: ;
    return 0;

label_0x3d47c4: ;
label_0x3d47c8: ;
label_0x3d47cc: ;
    return (BOOL)DYVal();
}

// [0x3d47dc..0x3d4934] // Keys: DYInsLongPressCopyDescription
- (void)handleLongPressCopy:(id)handleLongPressCopy {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3;
    r1 = DYMsg(handleLongPressCopy, @selector(state));
    if (r1 != 1) goto label_0x3d492c;
    r2 = DKPrefBool(@"DYInsLongPressCopyDescription", handleLongPressCopy);
    if (!r2) goto label_0x3d492c;
    r3 = DYMsg(self, @selector(rawText));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3d492c;
    r5 = DYMsg(self, @selector(rawText));
    r6 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r7 = DYMsg(r6, @selector(setString:), r5);
    r8 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r9 = DYMsg(r8, @selector(impactOccurred));
    r10 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r11 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r12 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"doc.on.doc", r11);
    r13 = DYMsg(r10, @selector(setIcon:), r12);
    r14 = DYMsg(r10, @selector(setTitle:), @"已复制文案");
    r15 = DYMsg(self, @selector(rawText));
    r16 = DYMsg(r10, @selector(setSubtitle:), r15);
    r17 = DYMsg(r10, @selector(setTone:), 2);
    r18 = hook_or_fn_0x031004(self, 2, r11);
    r19 = hook_or_fn_0x02e578(@"info_long_press_copy", r18, 2, r11);
    r20 = hook_or_fn_0x02e570(r10, r18, @"info_long_press_copy", r11);
    return;

label_0x3d492c: ;
    return;
}

// [0x3d4934..0x3d5a60]
- (void)handleTap:(id)handleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, tmp93;
    DYVal local_0x170, local_0x1b0, local_0x220, local_0x2a0, local_0x320, local_0x348, local_0x370, local_0xf0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v4, v8, v9, w8;
    double d11 = 0.0;
    r1 = DYMsg(self, @selector(expanded));
    if (!(r1 & 1)) goto label_0x3d4978;
    r2 = DYMsg(self, @selector(expandedLabel));
    goto label_0x3d4988;

label_0x3d4978: ;
    r3 = DYMsg(self, @selector(singleLineLabel));
    if (!handleTap) goto label_0x3d59a0;
    if (!r3) goto label_0x3d59a0;
    r4 = DYMsg(r3, @selector(isHidden));
    if ((r4 & 1)) goto label_0x3d59a0;
    r5 = DYMsg(handleTap, @selector(locationInView:), r3);
    r6 = DYMsg(r3, @selector(bounds));
    r7 = DYCallSDK(CGRectInset, r6, r3);
    r8 = DYCallSDK(CGRectContainsPoint, r7, r3);
    if (!r8) goto label_0x3d59a0;
    r9 = DYMsg(r3, @selector(attributedText));
    r10 = DYMsg(r9, @selector(length));
    if (r10) goto label_0x3d4a84;
    r11 = DYMsg(r3, @selector(text));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x3d4a84;
    r13 = DYMsg(r3, @selector(text));
    r14 = DYMsg(r3, @selector(font));
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), (v29 - 0xb0), 1);
    r16 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r13, r15);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x3d4c64;
    r18 = DYMsg(r16, @selector(mutableCopy));
    r19 = DYMsg(r18, @selector(length));
    r20 = DYMsg(r18, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSParagraphStyleAttributeName), 0, r19, 0);
    r21 = DYMsg(DYMsg(objc_getClass("NSTextStorage"), @selector(alloc)), @selector(initWithAttributedString:), r18);
    r22 = DYMsg(objc_getClass("NSLayoutManager"), @selector(new));
    r23 = DYMsg(r3, @selector(bounds));
    r24 = DYCallSDK(CGRectGetWidth, r23, r18, 0);
    r25 = DYMsg(DYMsg(objc_getClass("NSTextContainer"), @selector(alloc)), @selector(initWithSize:), r18);
    r26 = DYMsg(r25, @selector(setLineFragmentPadding:), r18);
    r27 = DYMsg(r3, @selector(numberOfLines));
    r28 = DYMsg(r25, @selector(setMaximumNumberOfLines:), r27);
    r29 = DYMsg(r22, @selector(addTextContainer:), r25);
    r30 = DYMsg(r21, @selector(addLayoutManager:), r22);
    r31 = DYMsg(r22, @selector(ensureLayoutForTextContainer:), r25);
    r32 = DYMsg(r22, @selector(usedRectForTextContainer:), r25);
    r33 = DYMsg(r3, @selector(bounds));
    r34 = DYCallSDK(CGRectGetHeight, r33, r25, 0);
    r35 = DYCallSDK(CGRectGetHeight, r34, r25, 0);
    r36 = DYMsg(r16, @selector(string));
    r37 = hook_or_fn_0x02c6b4(self, r25, 0);
    if (!r37) goto label_0x3d4c6c;
    r38 = hook_or_fn_0x3d661c(r37, @"model", r25, 0);
    if (r38) goto label_0x3d4c70;
    r39 = hook_or_fn_0x3d661c(r37, @"awemeModel", r25, 0);
    if (r39) goto label_0x3d4c70;
    r40 = hook_or_fn_0x3d661c(r37, @"context", r25, 0);
    r41 = hook_or_fn_0x3d661c(r40, @"model", r25, 0);
    if (!r41) goto label_0x3d564c;
    goto label_0x3d566c;

label_0x3d4c64: ;
    goto label_0x3d598c;

label_0x3d4c6c: ;
    r42 = hook_or_fn_0x3d661c(0, @"textExtra");
    r43 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x3d56e4;
    r45 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r46 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x370, 16);
    if (!r46) goto label_0x3d5408;

label_0x3d4cf8: ;

label_0x3d4d08: ;
    if ((*DYVal(v8)) == (*DYVal(r46))) goto label_0x3d4d18;
    r47 = DYCallSDK(objc_enumerationMutation, r42);

label_0x3d4d18: ;
    r48 = hook_or_fn_0x3d661c(v8[0], @"userId");
    if (!r48) goto label_0x3d4d4c;
    goto label_0x3d4da4;

label_0x3d4d4c: ;
    r49 = hook_or_fn_0x3d661c(v8[0], @"userID");
    if (!r49) goto label_0x3d4d78;
    goto label_0x3d4da0;

label_0x3d4d78: ;
    r50 = hook_or_fn_0x3d661c(v8[0], @"uid");
    r51 = DYCallSDK(objc_opt_respondsToSelector, r50, @selector(description));
    if (!(r51 & 1)) goto label_0x3d4e04;
    r52 = DYMsg(r50, @selector(description));
    r53 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r54 = DYMsg(r52, @selector(stringByTrimmingCharactersInSet:), r53);

label_0x3d4e04: ;
    r55 = DYMsg(r54, @selector(isEqualToString:), @"0");
    if (!r55) goto label_0x3d4e24;

label_0x3d4e24: ;
    r56 = hook_or_fn_0x3d661c(v8[0], @"secUid");
    if (!r56) goto label_0x3d4e50;
    goto label_0x3d4ea8;

label_0x3d4e50: ;
    r57 = hook_or_fn_0x3d661c(v8[0], @"secUserID");
    if (!r57) goto label_0x3d4e7c;
    goto label_0x3d4ea4;

label_0x3d4e7c: ;
    r58 = hook_or_fn_0x3d661c(v8[0], @"secUserId");
    r59 = DYMsg(objc_getClass("NSString"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r58, r59);
    r61 = hook_or_fn_0x3d661c(v8[0], @"hashtagName");
    if (!r61) goto label_0x3d4f00;
    goto label_0x3d4f28;

label_0x3d4f00: ;
    r62 = hook_or_fn_0x3d661c(v8[0], @"hashTagName");
    r63 = DYMsg(objc_getClass("NSString"), @selector(class));
    r64 = DYCallSDK(objc_opt_isKindOfClass, r62, r63);
    r65 = hook_or_fn_0x3d661c(v8[0], @"userName");
    if (!r65) goto label_0x3d4f84;
    goto label_0x3d4fa4;

label_0x3d4f84: ;
    r66 = hook_or_fn_0x3d661c(v8[0], @"nickname");
    r67 = DYMsg(objc_getClass("NSString"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, r66, r67);
    r69 = hook_or_fn_0x3d661c(v8[0], @"start");
    r70 = DYMsg(r69, @selector(integerValue));
    r71 = hook_or_fn_0x3d661c(v8[0], @"end");
    r72 = DYMsg(r71, @selector(integerValue));
    if (((r70 >> 63) & 1)) goto label_0x3d5024;
    if ((*DYVal(v8)) <= (*DYVal(r46))) goto label_0x3d5024;
    r73 = DYMsg(r36, @selector(length));
    if (r72 <= r73) goto label_0x3d510c;
    r74 = DYMsg((((*DYVal(v8)) != (*DYVal(r46))) ? r62 : @""), @selector(length));
    if (!r74) goto label_0x3d5048;
    r75 = DYMsg(@"#", @selector(stringByAppendingString:), (((*DYVal(v8)) != (*DYVal(r46))) ? r62 : @""));
    goto label_0x3d5068;
    r76 = DYMsg((((*DYVal(v8)) != (*DYVal(r46))) ? r66 : @""), @selector(length));
    if (!r76) goto label_0x3d5270;
    r77 = DYMsg(@"@", @selector(stringByAppendingString:), (((*DYVal(v8)) != (*DYVal(r46))) ? r66 : @""));
    r78 = DYMsg(r77, @selector(length));
    if (!r78) goto label_0x3d50c4;
    r79 = DYMsg(r36, @selector(length));
    if (0 >= r79) goto label_0x3d50c4;
    r80 = DYMsg(r36, @selector(length));
    r81 = DYMsg(r36, @selector(rangeOfString:options:range:), r77, 0, 0);
    if (r81 != 9223372036854775807) goto label_0x3d50bc;
    r82 = DYMsg(r36, @selector(rangeOfString:), r77);

label_0x3d50bc: ;
    goto label_0x3d50cc;

label_0x3d50c4: ;
    if ((((9223372036854775807 == 9223372036854775807) ? w8 : (0 + 1)) & 1)) goto label_0x3d514c;
    if (r72 <= r70) goto label_0x3d5394;
    r83 = DYMsg(r36, @selector(length));
    if (r70 >= r83) goto label_0x3d5394;
    r84 = DYMsg(r36, @selector(length));
    if (r72 > r84) goto label_0x3d5144;
    goto label_0x3d5394;

label_0x3d510c: ;
    r85 = DYMsg(r36, @selector(substringWithRange:), r70);
    r86 = DYMsg(r85, @selector(hasPrefix:), @"#");
    if ((r86 & 1)) goto label_0x3d5140;
    r87 = DYMsg(r85, @selector(hasPrefix:), @"@");
    if (!(r87 & 1)) goto label_0x3d52e0;

label_0x3d5144: ;

label_0x3d514c: ;
    if (r70 == v9) goto label_0x3d5394;
    if (!(((r72 < r84) ? DYVal(r72 ) : DYVal(r84)) - r70)) goto label_0x3d5394;
    r88 = DYMsg(r36, @selector(length));
    if (((((r72 < r84) ? DYVal(r72 ) : DYVal(r84)) - r70) + r70) > r88) goto label_0x3d5394;
    r89 = DYMsg(r36, @selector(substringWithRange:), r70);
    r90 = DYMsg(@"", @selector(length));
    if (r90) goto label_0x3d51a0;
    r91 = DYMsg((((*DYVal(v8)) != (*DYVal(r46))) ? r58 : @""), @selector(length));
    if (r91) goto label_0x3d51a0;
    r92 = DYMsg(r89, @selector(hasPrefix:), @"@");
    if (!(r92 & 1)) goto label_0x3d53c8;

label_0x3d51a0: ;

label_0x3d51a8: ;
    tmp93 = ((0 hi ((((r72 < r84) ? DYVal(r72 ) : DYVal(r84)) - r70) + r70)) ? 0 : ((((r72 < r84) ? DYVal(r72 ) : DYVal(r84)) - r70) + r70));
    r94 = DYMsg(objc_getClass("NSValue"), @selector(valueWithRange:), r70);
    r95 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    if (!0) goto label_0x3d5278;
    r96 = DYMsg((((*DYVal(v8)) != (*DYVal(r46))) ? r62 : @""), @selector(length));
    if (!r96) goto label_0x3d52e8;
    goto label_0x3d5330;

label_0x3d5270: ;
    goto label_0x3d5070;
    r97 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"@");
    r98 = DYMsg(r97, @selector(stringByTrimmingCharactersInSet:), @"@");
    r99 = DYMsg(r98, @selector(length));
    if (!r99) goto label_0x3d5324;
    r100 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"@");
    r101 = DYMsg(r89, @selector(stringByTrimmingCharactersInSet:), r100);
    goto label_0x3d5318;
    goto label_0x3d5024;
    r102 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"#");
    r103 = DYMsg(r89, @selector(stringByTrimmingCharactersInSet:), r102);

label_0x3d5318: ;
    goto label_0x3d5330;

label_0x3d5324: ;

label_0x3d5330: ;
    r104 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x348, &local_0x320, 5);
    r105 = DYMsg(r45, @selector(addObject:), r104);
    if (!0) goto label_0x3d536c;

label_0x3d536c: ;
    if ((0 & 1)) goto label_0x3d537c;

label_0x3d537c: ;
    if (!0) goto label_0x3d5388;
    if ((0 + 1) < r46) goto label_0x3d4d08;
    goto label_0x3d53f0;
    r106 = DYMsg((((*DYVal(v8)) != (*DYVal(r46))) ? r62 : @""), @selector(length));
    if (r106) goto label_0x3d53e0;
    r107 = DYMsg(r89, @selector(hasPrefix:), @"#");
    if (!r107) goto label_0x3d5390;

label_0x3d53e0: ;
    goto label_0x3d51a8;

label_0x3d53f0: ;
    r108 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x370, 16);
    if (r108) goto label_0x3d4cf8;
    r109 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x2a0, 16);
    if (!r109) goto label_0x3d56dc;

label_0x3d5458: ;

label_0x3d545c: ;
    if ((*DYVal(v8)) == (*DYVal(r108))) goto label_0x3d546c;
    r110 = DYCallSDK(objc_enumerationMutation, r45);

label_0x3d546c: ;
    r111 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"range");
    r112 = DYMsg(r111, @selector(rangeValue));
    r113 = DYMsg(r22, @selector(glyphRangeForCharacterRange:actualCharacterRange:), r112, v1);
    r114 = DYMsg(r22, @selector(enumerateEnclosingRectsForGlyphRange:withinSelectedGlyphRange:inTextContainer:usingBlock:), r113, v1, 9223372036854775807, 0);
    if (&local_0x220[0x18] <= d11) goto label_0x3d5510;

label_0x3d5510: ;
    r115 = __Block_object_dispose(&local_0x220, 8);
    if ((0 + 1) < r109) goto label_0x3d545c;
    r116 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x2a0, 16);
    if (r116) goto label_0x3d5458;
    if (!v8[0]) goto label_0x3d56e0;
    r117 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"isMention");
    r118 = DYMsg(r117, @selector(boolValue));
    r119 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r120 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sec");
    r121 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"text");
    r122 = hook_or_fn_0x3d6718(self, r121, r118, &local_0x2a0);
    if ((r122 & 1)) goto label_0x3d5944;
    if (!r118) goto label_0x3d5638;
    r123 = DYMsg(r119, @selector(length));
    if (r123) goto label_0x3d55d4;
    r124 = DYMsg(r120, @selector(length));
    if (!r124) goto label_0x3d5638;
    r125 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r126 = DYMsg(r119, @selector(length));
    if (!r126) goto label_0x3d5678;
    r127 = DYMsg(r120, @selector(length));
    if (!r127) goto label_0x3d5678;
    r128 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@?sec_uid=%@");
    r129 = DYMsg(r125, @selector(addObject:), r128);
    r130 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@?sec_uid=%@");
    goto label_0x3d587c;
    r131 = DYMsg(r121, @selector(length));
    if (!r131) goto label_0x3d56cc;
    r132 = hook_or_fn_0x3d6b8c(r121, r121, @"aweme://user/profile/%@?sec_uid=%@", &local_0x2a0);
    goto label_0x3d5944;
    r133 = hook_or_fn_0x3d661c(r119, @"awemeModel", @"aweme://user/profile/%@?sec_uid=%@", &local_0x2a0);
    goto label_0x3d4c70;
    r134 = DYMsg(r119, @selector(length));
    if (!r134) goto label_0x3d5840;
    r135 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@");
    r136 = DYMsg(r125, @selector(addObject:), r135);
    r137 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@");
    goto label_0x3d587c;

label_0x3d56dc: ;

label_0x3d56e4: ;
    r138 = DYMsg(r22, @selector(characterIndexForPoint:inTextContainer:fractionOfDistanceBetweenInsertionPoints:), r25, 0, v4);
    r139 = DYMsg(r36, @selector(length));
    if (r138 >= r139) goto label_0x3d5810;
    if (g_data_0x88f9c8 != -1) goto label_0x3d5a2c;

label_0x3d5718: ;
    r140 = DYMsg(r36, @selector(length));
    r141 = DYMsg(g_data_0x88f9c0, @selector(matchesInString:options:range:), r36, 0, 0);
    r142 = DYMsg(r141, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x220, 16);
    if (!r142) goto label_0x3d5800;

label_0x3d576c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3d577c;
    r143 = DYCallSDK(objc_enumerationMutation, r141);

label_0x3d577c: ;
    r144 = DYMsg(v8[0], @selector(range));
    if ((*DYVal(v8)) >= g_data_0x88f000) goto label_0x3d57e8;
    r145 = DYMsg(v8[0], @selector(range));
    if (v1 < 2) goto label_0x3d57e8;
    r146 = DYMsg(v8[0], @selector(range));
    r147 = DYMsg(r36, @selector(substringWithRange:), r146);
    r148 = DYMsg(r147, @selector(hasPrefix:), @"@");
    r149 = DYMsg(r147, @selector(substringFromIndex:), 1);
    r150 = DYMsg(r149, @selector(length));
    if (r150) goto label_0x3d5818;
    if ((0 + 1) < r142) goto label_0x3d5770;
    r151 = DYMsg(r141, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x220, 16);
    if (r151) goto label_0x3d576c;

label_0x3d5800: ;
    goto label_0x3d5958;

label_0x3d5810: ;
    goto label_0x3d5960;

label_0x3d5818: ;
    r152 = hook_or_fn_0x3d6718(self, r149, r148);
    if ((r152 & 1)) goto label_0x3d5834;
    r153 = hook_or_fn_0x3d6b8c(r149, r149, r148);

label_0x3d5834: ;
    goto label_0x3d5948;

label_0x3d5840: ;
    r154 = DYMsg(v0, @selector(stringWithFormat:), @"snssdk1128://user/profile?sec_uid=%@");
    r155 = DYMsg(r151, @selector(addObject:), r154);
    r156 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile?sec_uid=%@");

label_0x3d587c: ;
    r157 = DYMsg(r151, @selector(addObject:), v0);
    r158 = DYMsg(r151, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x220, 16);
    if (!r158) goto label_0x3d58dc;

label_0x3d58a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3d58b4;
    r159 = DYCallSDK(objc_enumerationMutation, r151);

label_0x3d58b4: ;
    r160 = hook_or_fn_0x3d6a58(v8[0]);
    if ((r160 & 1)) goto label_0x3d5938;
    if ((0 + 1) < r158) goto label_0x3d58a8;
    r161 = DYMsg(r151, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x220, 16);
    if (r161) goto label_0x3d58a4;
    r162 = DYMsg(r151, @selector(firstObject));
    r163 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r162);
    if (!r163) goto label_0x3d593c;
    r164 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r165 = DYMsg(r164, @selector(openURL:options:completionHandler:), r163, NSDictionary0__struct, 0);
    goto label_0x3d593c;

label_0x3d5938: ;

label_0x3d5958: ;
    if ((1 & 1)) goto label_0x3d5a10;

label_0x3d59a0: ;
    r166 = DYMsg(self, @selector(needsMore));
    if ((r166 & 1)) goto label_0x3d59c0;
    r167 = DYMsg(self, @selector(expanded));
    if (!r167) goto label_0x3d5a10;

label_0x3d59c0: ;
    r168 = DYMsg(v8, @selector(expanded));
    r169 = DYMsg(self, @selector(setExpanded:), v2);
    r170 = DYMsg(self, @selector(onToggleExpand));
    if (((r170 == 0) & 1)) goto label_0x3d5a10;
    r171 = DYMsg(self, @selector(onToggleExpand));
    r172 = (r171[0x10])(r171);
    if (stack_chk_guard != r171[0x10]) goto label_0x3d5a44;
    return;

label_0x3d5a2c: ;
    r173 = DYCallSDK(dispatch_once, 0x88f9c8, __global_block_0x3d6d44);
    goto label_0x3d5718;

label_0x3d5a44: ;
    r174 = __Block_object_dispose(&local_0x220, 8);
    goto label_0x3d5a5c;
    r175 = __Unwind_Resume(r174, 8);

label_0x3d4988: ;
label_0x3d4a84: ;
label_0x3d4c70: ;
label_0x3d4da0: ;
label_0x3d4da4: ;
label_0x3d4ea4: ;
label_0x3d4ea8: ;
label_0x3d4f28: ;
label_0x3d4fa4: ;
label_0x3d5024: ;
label_0x3d5048: ;
label_0x3d5068: ;
label_0x3d5070: ;
label_0x3d50cc: ;
label_0x3d5140: ;
label_0x3d5278: ;
label_0x3d52e0: ;
label_0x3d52e8: ;
label_0x3d5388: ;
label_0x3d5390: ;
label_0x3d5394: ;
label_0x3d53c8: ;
label_0x3d5408: ;
label_0x3d55d4: ;
label_0x3d5638: ;
label_0x3d564c: ;
label_0x3d566c: ;
label_0x3d5678: ;
label_0x3d56cc: ;
label_0x3d56e0: ;
label_0x3d5770: ;
label_0x3d57e8: ;
label_0x3d58a8: ;
label_0x3d58dc: ;
label_0x3d593c: ;
label_0x3d5944: ;
label_0x3d5948: ;
label_0x3d5960: ;
label_0x3d598c: ;
label_0x3d5a10: ;
label_0x3d5a5c: ;
    return;
}

// [0x3d5a60..0x3d5d18]
- (id)truncatedCaptionForLine:(id)truncatedCaptionForLine maxWidth:(double)maxWidth font:(id)font {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x28, local_0x38, local_0x48, local_0x58, local_0x68, local_0x70;
    DYVal stack_chk_guard, v1, v2, v26, v3, v4, v5;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x394ef8(maxWidth, truncatedCaptionForLine, maxWidth);
    if (!r1) goto label_0x3d5aac;
    goto label_0x3d5b00;

label_0x3d5aac: ;
    r2 = hook_or_fn_0x394ea0();
    if (!r2) goto label_0x3d5acc;
    goto label_0x3d5afc;

label_0x3d5acc: ;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x68, 1);
    r6 = DYMsg(@" ...", @selector(sizeWithAttributes:), r5);
    r7 = DYMsg(truncatedCaptionForLine, @selector(length));

label_0x3d5b80: ;
    if (0 > r7) goto label_0x3d5bf8;
    r8 = DYMsg(truncatedCaptionForLine, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r9 = DYMsg(truncatedCaptionForLine, @selector(substringWithRange:), r8);
    r10 = DYMsg(r9, @selector(sizeWithAttributes:), r5);
    if (d0 <= d8) goto label_0x3d5bdc;
    if ((0 + r7) <= 1) goto label_0x3d5bf4;
    goto label_0x3d5bec;

label_0x3d5bdc: ;
    if (v26 == (v26 - 1)) goto label_0x3d5bf4;
    goto label_0x3d5b80;
    r11 = DYMsg(truncatedCaptionForLine, @selector(length));
    r12 = DYMsg(truncatedCaptionForLine, @selector(substringToIndex:), (((r8 + v1) < r11) ? (r8 + v1) : r11));
    r13 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceCharacterSet));
    r14 = DYMsg(r12, @selector(stringByTrimmingCharactersInSet:), r13);
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x48, 2);
    r16 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r14, r15);
    r17 = hook_or_fn_0x3d6428(r16, r14, r15);
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x28, 2);
    r19 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @" ...", r18);
    r20 = DYMsg(r16, @selector(appendAttributedString:), r19);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3d5d14;
    return r16;

label_0x3d5d14: ;

label_0x3d5afc: ;
label_0x3d5b00: ;
label_0x3d5bec: ;
label_0x3d5bf4: ;
label_0x3d5bf8: ;
    return (id)DYVal();
}

// [0x3d5d18..0x3d62d4]
- (void)updateWithText:(id)text maxWidth:(double)maxWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x0, local_0x10, local_0x20, local_0x30, local_0x40, local_0x50, local_0x60, local_0x68;
    DYVal stack_chk_guard, v2, v3, v4, v5;
    double d10 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(text, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(self, @selector(rawText));
    r4 = DYMsg(r3, @selector(isEqualToString:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    if ((r4 & 1)) goto label_0x3d5db4;
    r5 = DYMsg(self, @selector(setRawText:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    r6 = DYMsg(self, @selector(setExpanded:), 0);
    r7 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (!r7) goto label_0x3d5ef4;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(newlineCharacterSet));
    r9 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(componentsSeparatedByCharactersInSet:), r8);
    r10 = DYMsg(r9, @selector(componentsJoinedByString:), @" ");
    r11 = DYMsg(self, @selector(singleLineLabel));
    r12 = DYMsg(r11, @selector(font));
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x60, 1);
    r14 = DYMsg(r10, @selector(sizeWithAttributes:), r13);
    if (d10 > (d9 + -2)) goto label_0x3d5e88;
    r15 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"\n");

label_0x3d5e88: ;
    r16 = DYMsg(self, @selector(setNeedsMore:), r15);
    r17 = DYMsg(self, @selector(expanded));
    r18 = DYMsg(self, @selector(singleLineLabel));
    if (!(r17 & 1)) goto label_0x3d5f50;
    r19 = DYMsg(r18, @selector(setHidden:), 1);
    r20 = DYMsg(self, @selector(expandedScroll));
    r21 = DYMsg(r20, @selector(setHidden:), 0);
    r22 = hook_or_fn_0x394ef8(r20, 0);
    if (!r22) goto label_0x3d5fd0;
    goto label_0x3d6044;

label_0x3d5ef4: ;
    r23 = DYMsg(self, @selector(singleLineLabel));
    r24 = DYMsg(r23, @selector(setAttributedText:), 0);
    r25 = DYMsg(self, @selector(singleLineLabel));
    r26 = DYMsg(r25, @selector(setText:), @"");
    r27 = DYMsg(self, @selector(expandedScroll));
    r28 = DYMsg(r27, @selector(setHidden:), 1);
    r29 = DYMsg(self, @selector(setDesiredHeight:), 1);
    goto label_0x3d62a8;
    r30 = DYMsg(r29, @selector(setHidden:), 0);
    r31 = DYMsg(self, @selector(expandedScroll));
    r32 = DYMsg(r31, @selector(setHidden:), 1);
    r33 = DYMsg(self, @selector(needsMore));
    if (!r33) goto label_0x3d5fb0;
    r34 = DYMsg(self, @selector(truncatedCaptionForLine:maxWidth:font:), r27, r12, v4);
    r35 = DYMsg(self, @selector(singleLineLabel));
    r36 = DYMsg(r35, @selector(setAttributedText:), r34);
    goto label_0x3d6270;

label_0x3d5fb0: ;
    r37 = hook_or_fn_0x394ef8();
    if (!r37) goto label_0x3d5ff0;
    goto label_0x3d6208;

label_0x3d5fd0: ;
    r38 = hook_or_fn_0x394ea0();
    if (!r38) goto label_0x3d6010;
    goto label_0x3d6040;

label_0x3d5ff0: ;
    r39 = hook_or_fn_0x394ea0();
    if (!r39) goto label_0x3d61d4;
    goto label_0x3d6204;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r41 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x20, 2);
    r42 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), r41);
    r43 = hook_or_fn_0x3d6428(r42, ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), r41);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), r41, 2, v5);
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x0, 2);
    r46 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"  收起", r45);
    r47 = DYMsg(r42, @selector(appendAttributedString:), r46);
    r48 = DYMsg(self, @selector(expandedLabel));
    r49 = DYMsg(r48, @selector(setAttributedText:), r42);
    r50 = DYMsg(self, @selector(expandedLabel));
    r51 = DYMsg(r50, @selector(sizeThatFits:), r42);
    r52 = DYMsg(self, @selector(expandedScroll));
    r53 = DYMsg(r52, @selector(setFrame:), CGRectMake(0.0, 0.0, 0.980392, 1));
    r54 = DYMsg(self, @selector(expandedScroll));
    r55 = DYMsg(r54, @selector(setContentSize:), r42);
    r56 = DYMsg(self, @selector(expandedLabel));
    r57 = DYMsg(r56, @selector(setFrame:), CGRectMake(0.0, 0.0, 0.980392, 1));
    r58 = DYMsg(self, @selector(setDesiredHeight:), r42);
    goto label_0x3d62a0;
    r59 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r42, r45, 2, v5);
    r60 = DYMsg(r45[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x40, 2);
    r61 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r27, r60);
    r62 = hook_or_fn_0x3d6428(r61, r27, r60);
    r63 = DYMsg(self, @selector(singleLineLabel));
    r64 = DYMsg(r63, @selector(setAttributedText:), r61);
    r65 = DYMsg(self, @selector(singleLineLabel));
    r66 = DYMsg(r65, @selector(setFrame:), CGRectMake(0.0, 0.0, 0.980392, 22));
    r67 = DYMsg(self, @selector(setDesiredHeight:), r61);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3d62d0;
    return;

label_0x3d62d0: ;

label_0x3d5db4: ;
label_0x3d5f50: ;
label_0x3d6010: ;
label_0x3d6040: ;
label_0x3d6044: ;
label_0x3d61d4: ;
label_0x3d6204: ;
label_0x3d6208: ;
label_0x3d6270: ;
label_0x3d62a0: ;
label_0x3d62a8: ;
    return;
}

// [0x3d62d4..0x3d62e0]
- (id)singleLineLabel {
    return self->_singleLineLabel;
}

// [0x3d62e0..0x3d630c]
- (void)setSingleLineLabel:(id)singleLineLabel {
    self->_singleLineLabel = singleLineLabel;
    return;
}

// [0x3d630c..0x3d6318]
- (id)expandedScroll {
    return self->_expandedScroll;
}

// [0x3d6318..0x3d6344]
- (void)setExpandedScroll:(id)expandedScroll {
    self->_expandedScroll = expandedScroll;
    return;
}

// [0x3d6344..0x3d6350]
- (id)expandedLabel {
    return self->_expandedLabel;
}

// [0x3d6350..0x3d637c]
- (void)setExpandedLabel:(id)expandedLabel {
    self->_expandedLabel = expandedLabel;
    return;
}

// [0x3d637c..0x3d6388]
- (id)rawText {
    return self->_rawText;
}

// [0x3d6388..0x3d6394]
- (void)setRawText:(id)rawText {
    self->_rawText = rawText;
    return;
}

// [0x3d6394..0x3d63a0]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x3d63a0..0x3d63ac]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x3d63ac..0x3d63b8]
- (BOOL)needsMore {
    return self->_needsMore;
}

// [0x3d63b8..0x3d63c4]
- (void)setNeedsMore:(BOOL)needsMore {
    self->_needsMore = needsMore;
    return;
}

// [0x3d63c4..0x3d63d0]
- (double)desiredHeight {
    return self->_desiredHeight;
}

// [0x3d63d0..0x3d63dc]
- (void)setDesiredHeight:(double)desiredHeight {
    self->_desiredHeight = desiredHeight;
    return;
}

// [0x3d63dc..0x3d63e8]
- (id /* block */)onToggleExpand {
    return self->_onToggleExpand;
}

// [0x3d63e8..0x3d63f4]
- (void)setOnToggleExpand:(id /* block */)onToggleExpand {
    self->_onToggleExpand = onToggleExpand;
    return;
}


@end
