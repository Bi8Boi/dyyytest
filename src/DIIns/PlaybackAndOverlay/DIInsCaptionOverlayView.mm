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
    r1 = [arg0[0x20] followPill];
    r2 = [(id)r1 setAlpha:0.0];
    return r1;
}

// [0x3d4104..0x3d41a8]
DYVal hook_or_fn_0x3d4104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v4;
    r1 = [arg0[0x20] followFeedbackGen];
    if (r1 != arg0[0x28]) goto label_0x3d41a0;
    r2 = [arg0[0x20] showingFollowedFeedback];
    if (!r2) goto label_0x3d41a0;
    r3 = [arg0[0x20] setShowingFollowedFeedback:0];
    r4 = [arg0[0x20] followPill];
    r5 = [(id)r4 setHidden:1];
    r6 = [arg0[0x20] followPill];
    r7 = [(id)r6 setAlpha:1];
    r8 = [arg0[0x20] followPill];
    r9 = [(id)r8 setUserInteractionEnabled:1];
    r10 = [arg0[0x20] lastMaxWidth];
    return [arg0[0x20] relayoutNameAndFollowWithShowFollow:0 followWidth:arg3 maxWidth:v4];

label_0x3d41a0: ;
    return v0;
}

// [0x3d41a8..0x3d41cc]
DYVal hook_or_fn_0x3d41a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) performFollowAction];
    return *(arg0 + 0x20);
}

// [0x3d41cc..0x3d4304] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x3d41cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2, v30;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3d42dc;
    r2 = hook_or_fn_0x3cd778(arg0, @"currentItemId", v30, arg3);
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x3d4248;
    r5 = [(id)r2 length];
    if (!r5) goto label_0x3d4248;
    r6 = [(id)r2 copy];
    r7 = hook_or_fn_0x3d4350(r6, r3, v30, arg3);
    r8 = [(id)r7 setObject:r6 forKeyedSubscript:arg1];

label_0x3d4248: ;
    r9 = hook_or_fn_0x3cd778(arg0, @"transitionManager");
    r10 = DY_SDK_CALL(NSSelectorFromString, @"generateTransitionParams", @"transitionManager");
    if (!r9) goto label_0x3d42d4;
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x3d42d4;
    r12 = objc_msgSend(r9, r10, v2);
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13);
    if (!(r14 & 1)) goto label_0x3d42d0;
    r15 = [(id)r12 count];
    if (!r15) goto label_0x3d42d0;
    r16 = [(id)r12 copy];
    r17 = hook_or_fn_0x3d4304(r16, r13);
    r18 = [(id)r17 setObject:r16 forKeyedSubscript:arg1];
    return arg0;
    if (r13 != 1) goto label_0x3d4300;
    r19 = DY_SDK_CALL(objc_begin_catch, arg0, r13, r16, arg1);
    r20 = DY_SDK_CALL(objc_end_catch, r19, r13, r16, arg1);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88f9b8, __global_block_0x3d43d8);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88f9a8, __global_block_0x3d43a8);
    goto label_0x3d436c;
    return (DYVal)DYVal();
}

// [0x3d439c..0x3d43a8]
DYVal hook_or_fn_0x3d439c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] applyRingMode:2];
}

// [0x3d43a8..0x3d43d8] // GlobalBlock struct @ 0x74a818 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3d43a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88f9a0 = r1;
    return g_data_0x88f9a0;
}

// [0x3d43d8..0x3d4408] // GlobalBlock struct @ 0x74a838 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3d43d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88f9b0 = r1;
    return g_data_0x88f9b0;
}

// [0x3d6428..0x3d6504]
DYVal hook_or_fn_0x3d6428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3d64e0;
    r2 = hook_or_fn_0x45c8b4(1, v30, arg2, arg3);
    if (!r2) goto label_0x3d64dc;
    if (g_data_0x88f9d8 != -1) goto label_0x3d64ec;

label_0x3d6470: ;
    r3 = [(id)arg0 string];
    r4 = [(id)r3 length];
    r5 = [(id)g_data_0x88f9d0 enumerateMatchesInString:r3 options:0 range:0 usingBlock:r4];

label_0x3d64e0: ;
    return arg0;

label_0x3d64ec: ;
    r6 = DY_SDK_CALL(dispatch_once, 0x88f9d8, __global_block_0x3d6558);
    goto label_0x3d6470;

label_0x3d64dc: ;
    return (DYVal)DYVal();
}

// [0x3d6504..0x3d6558]
DYVal hook_or_fn_0x3d6504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v22;
    r1 = [(id)arg1 range];
    if (r1 == 9223372036854775807) goto label_0x3d654c;
    r2 = [(id)arg1 range];
    if (arg1 < 2) goto label_0x3d654c;
    r3 = [(id)arg1 range];
    r4 = [(id)v22 addAttribute:(*NSForegroundColorAttributeName) value:arg0 range:r3];

label_0x3d654c: ;
    return arg1;
}

// [0x3d6558..0x3d6598] // GlobalBlock struct @ 0x74a908 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x3d6558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"[#@][^\\s#@，。！？、；：（）()\\[\\]【】]+" options:0 error:0];
    g_data_0x88f9d0 = r1;
    return g_data_0x88f9d0;
}

// [0x3d6598..0x3d661c] // Refs: NSMutableParagraphStyle, NSParagraphStyle
DYVal hook_or_fn_0x3d6598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSParagraphStyle class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3d65d0;
    r3 = [(id)arg1 mutableCopy];
    goto label_0x3d65dc;

label_0x3d65d0: ;
    r4 = [NSMutableParagraphStyle new];
    r5 = [arg0[0x20] numberOfLines];
    r6 = [(id)r4 setLineBreakMode:((r5 == 1) ? 2 : 0)];
    r7 = [arg0[0x28] addAttribute:(*NSParagraphStyleAttributeName) value:r4 range:arg2];
    return arg1;

label_0x3d65dc: ;
    return (DYVal)DYVal();
}

// [0x3d661c..0x3d6690]
DYVal hook_or_fn_0x3d661c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x3d6674;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3d6674;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3d6674;
    r4 = [(id)arg0 valueForKey:arg1];
    goto label_0x3d6678;
    if (r2 != 1) goto label_0x3d668c;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);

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
    r1 = DY_SDK_CALL(CGRectInset, arg0, v30, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectContainsPoint, r1, v30, arg2, arg3);
    if (!r2) goto label_0x3d6710;
    r3 = DY_SDK_CALL(CGRectGetMinX, r2, v30, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMaxX, r3, v30, arg2, arg3);
    r5 = DY_SDK_CALL(CGRectGetMinY, r4, v30, arg2, arg3);
    r6 = DY_SDK_CALL(CGRectGetMaxY, r5, v30, arg2, arg3);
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3d6928;
    r2 = hook_or_fn_0x02c6b4(arg0, arg1, arg2, v30);
    r3 = [(id)r2 viewIfLoaded];
    if (!r3) goto label_0x3d6930;
    r4 = [(id)r2 viewIfLoaded];
    r5 = hook_or_fn_0x3d0128(r4, @"AWEPlayInteractionDescriptionLabel", 0, v30);
    if (!r5) goto label_0x3d6930;
    r6 = hook_or_fn_0x3d661c(r5, @"attributedText", 0, v30);
    r7 = [NSAttributedString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, 0, v30);
    if (!(r8 & 1)) goto label_0x3d6938;
    r9 = [(id)r6 length];
    if (!r9) goto label_0x3d6938;
    r10 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r11 = [(id)arg1 stringByTrimmingCharactersInSet:r10];
    r12 = [((arg2 != 0) ? @"@" : @"#") stringByAppendingString:r11];
    r13 = [(id)r6 length];
    r14 = [(id)r6 enumerateAttribute:@"YYTextHighlight" inRange:0 options:r13 usingBlock:0];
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
    r15 = DY_SDK_CALL(NSSelectorFromString, @"tapAction");
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r15);
    if (!(r16 & 1)) goto label_0x3d6980;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"tapAction", r15);
    r18 = objc_msgSend(v8[0x28], r17, v2);
    if (r18) goto label_0x3d69b0;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"highlightTapAction", r17);
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r19);
    if (!(r20 & 1)) goto label_0x3d69cc;
    r21 = DY_SDK_CALL(NSSelectorFromString, @"highlightTapAction", r19);
    r22 = objc_msgSend(r5, r21, v2);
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
    r26 = DY_SDK_CALL(objc_begin_catch, 0, 8);
    r27 = DY_SDK_CALL(objc_end_catch, r26, 8);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3d46e0;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [UIFont systemFontOfSize:0 weight:v3];
    r6 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r7 = [UILabel new];
    r1->_singleLineLabel = r7;
    r8 = [r1->_singleLineLabel setFont:r5];
    r9 = [r1->_singleLineLabel setTextColor:r6];
    r10 = [r1->_singleLineLabel setNumberOfLines:1];
    r11 = [r1->_singleLineLabel setLineBreakMode:2];
    r12 = [UIColor blackColor];
    r13 = [(id)r12 CGColor];
    r14 = [r1->_singleLineLabel layer];
    r15 = [(id)r14 setShadowColor:r13];
    r16 = [r1->_singleLineLabel layer];
    r17 = [(id)r16 setShadowOpacity:r13];
    r18 = [r1->_singleLineLabel layer];
    r19 = [(id)r18 setShadowRadius:r13];
    r20 = [r1->_singleLineLabel layer];
    r21 = [(id)r20 setShadowOffset:r13];
    r22 = [(id)r1 addSubview:r1->_singleLineLabel];
    r23 = [UIScrollView new];
    r1->_expandedScroll = r23;
    r24 = [UIColor clearColor];
    r25 = [r1->_expandedScroll setBackgroundColor:r24];
    r26 = [r1->_expandedScroll setShowsVerticalScrollIndicator:0];
    r27 = [r1->_expandedScroll setHidden:1];
    r28 = [(id)r1 addSubview:r1->_expandedScroll];
    r29 = [UILabel new];
    r1->_expandedLabel = r29;
    r30 = [r1->_expandedLabel setFont:r5];
    r31 = [r1->_expandedLabel setTextColor:r6];
    r32 = [r1->_expandedLabel setNumberOfLines:0];
    r33 = [UIColor blackColor];
    r34 = [(id)r33 CGColor];
    r35 = [r1->_expandedLabel layer];
    r36 = [(id)r35 setShadowColor:r34];
    r37 = [r1->_expandedLabel layer];
    r38 = [(id)r37 setShadowOpacity:r34];
    r39 = [r1->_expandedLabel layer];
    r40 = [(id)r39 setShadowRadius:r34];
    r41 = [r1->_expandedLabel layer];
    r42 = [(id)r41 setShadowOffset:r34];
    r43 = [r1->_expandedScroll addSubview:r1->_expandedLabel];
    r44 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleTap:)];
    r45 = [(id)r1 addGestureRecognizer:r44];
    r46 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleLongPressCopy:)];
    r47 = [(id)r46 setMinimumPressDuration:r1];
    r48 = [(id)r46 setDelegate:r1];
    r49 = [(id)r1 addGestureRecognizer:r46];
    r50 = [(id)r44 requireGestureRecognizerToFail:r46];
    r1->_desiredHeight = 0x4036000000000000;

label_0x3d46e0: ;
    return r1;
}

// [0x3d46ec..0x3d4734] // Keys: DYInsLongPressCopyDescription
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsLongPressCopyDescription", gestureRecognizer, shouldReceiveTouch);
    if (!r1) goto label_0x3d4724;
    r2 = [self rawText];
    r3 = [(id)r2 length];
    goto label_0x3d4728;

label_0x3d4724: ;

label_0x3d4728: ;
    return 0;
}

// [0x3d4734..0x3d47dc]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [UILongPressGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r2 & 1)) goto label_0x3d47b0;
    r3 = shouldBeRequiredToFailByGestureRecognizer.view;
    if (!r3) goto label_0x3d47b8;
    r4 = shouldBeRequiredToFailByGestureRecognizer.view;
    if (r4 == self) goto label_0x3d47c0;
    r5 = shouldBeRequiredToFailByGestureRecognizer.view;
    r6 = [self isDescendantOfView:r5];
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
    r1 = [handleLongPressCopy state];
    if (r1 != 1) goto label_0x3d492c;
    r2 = DKPrefBool(@"DYInsLongPressCopyDescription", handleLongPressCopy);
    if (!r2) goto label_0x3d492c;
    r3 = [self rawText];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x3d492c;
    r5 = [self rawText];
    r6 = [UIPasteboard generalPasteboard];
    r7 = [(id)r6 setString:r5];
    r8 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r9 = [(id)r8 impactOccurred];
    r10 = [DKPromptContent new];
    r11 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r12 = [UIImage systemImageNamed:@"doc.on.doc" withConfiguration:r11];
    r13 = [(id)r10 setIcon:r12];
    r14 = [(id)r10 setTitle:@"已复制文案"];
    r15 = [self rawText];
    r16 = [(id)r10 setSubtitle:r15];
    r17 = [(id)r10 setTone:2];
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
    r1 = [self expanded];
    if (!(r1 & 1)) goto label_0x3d4978;
    r2 = [self expandedLabel];
    goto label_0x3d4988;

label_0x3d4978: ;
    r3 = [self singleLineLabel];
    if (!handleTap) goto label_0x3d59a0;
    if (!r3) goto label_0x3d59a0;
    r4 = [(id)r3 isHidden];
    if ((r4 & 1)) goto label_0x3d59a0;
    r5 = [handleTap locationInView:r3];
    r6 = [(id)r3 bounds];
    r7 = DY_SDK_CALL(CGRectInset, r6, r3);
    r8 = DY_SDK_CALL(CGRectContainsPoint, r7, r3);
    if (!r8) goto label_0x3d59a0;
    r9 = [(id)r3 attributedText];
    r10 = [(id)r9 length];
    if (r10) goto label_0x3d4a84;
    r11 = [(id)r3 text];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x3d4a84;
    r13 = [(id)r3 text];
    r14 = [(id)r3 font];
    r15 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:(v29 - 0xb0) count:1];
    r16 = [[NSAttributedString alloc] initWithString:r13 attributes:r15];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x3d4c64;
    r18 = [(id)r16 mutableCopy];
    r19 = [(id)r18 length];
    r20 = [(id)r18 enumerateAttribute:(*NSParagraphStyleAttributeName) inRange:0 options:r19 usingBlock:0];
    r21 = [[NSTextStorage alloc] initWithAttributedString:r18];
    r22 = [NSLayoutManager new];
    r23 = [(id)r3 bounds];
    r24 = DY_SDK_CALL(CGRectGetWidth, r23, r18, 0);
    r25 = [[NSTextContainer alloc] initWithSize:r18];
    r26 = [(id)r25 setLineFragmentPadding:r18];
    r27 = [(id)r3 numberOfLines];
    r28 = [(id)r25 setMaximumNumberOfLines:r27];
    r29 = [(id)r22 addTextContainer:r25];
    r30 = [(id)r21 addLayoutManager:r22];
    r31 = [(id)r22 ensureLayoutForTextContainer:r25];
    r32 = [(id)r22 usedRectForTextContainer:r25];
    r33 = [(id)r3 bounds];
    r34 = DY_SDK_CALL(CGRectGetHeight, r33, r25, 0);
    r35 = DY_SDK_CALL(CGRectGetHeight, r34, r25, 0);
    r36 = [(id)r16 string];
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
    r43 = [NSArray class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x3d56e4;
    r45 = [NSMutableArray array];
    r46 = [(id)r42 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x370 count:16];
    if (!r46) goto label_0x3d5408;

label_0x3d4cf8: ;

label_0x3d4d08: ;
    if ((*v8) == (*r46)) goto label_0x3d4d18;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r42);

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
    r51 = DY_SDK_CALL(objc_opt_respondsToSelector, r50, @selector(description));
    if (!(r51 & 1)) goto label_0x3d4e04;
    r52 = [(id)r50 description];
    r53 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r54 = [(id)r52 stringByTrimmingCharactersInSet:r53];

label_0x3d4e04: ;
    r55 = [(id)r54 isEqualToString:@"0"];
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
    r59 = [NSString class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, r58, r59);
    r61 = hook_or_fn_0x3d661c(v8[0], @"hashtagName");
    if (!r61) goto label_0x3d4f00;
    goto label_0x3d4f28;

label_0x3d4f00: ;
    r62 = hook_or_fn_0x3d661c(v8[0], @"hashTagName");
    r63 = [NSString class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r62, r63);
    r65 = hook_or_fn_0x3d661c(v8[0], @"userName");
    if (!r65) goto label_0x3d4f84;
    goto label_0x3d4fa4;

label_0x3d4f84: ;
    r66 = hook_or_fn_0x3d661c(v8[0], @"nickname");
    r67 = [NSString class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, r66, r67);
    r69 = hook_or_fn_0x3d661c(v8[0], @"start");
    r70 = [(id)r69 integerValue];
    r71 = hook_or_fn_0x3d661c(v8[0], @"end");
    r72 = [(id)r71 integerValue];
    if (((r70 >> 63) & 1)) goto label_0x3d5024;
    if ((*v8) <= (*r46)) goto label_0x3d5024;
    r73 = [(id)r36 length];
    if (r72 <= r73) goto label_0x3d510c;
    r74 = [(((*v8) != (*r46)) ? r62 : @"") length];
    if (!r74) goto label_0x3d5048;
    r75 = [@"#" stringByAppendingString:(((*v8) != (*r46)) ? r62 : @"")];
    goto label_0x3d5068;
    r76 = [(((*v8) != (*r46)) ? r66 : @"") length];
    if (!r76) goto label_0x3d5270;
    r77 = [@"@" stringByAppendingString:(((*v8) != (*r46)) ? r66 : @"")];
    r78 = [(id)r77 length];
    if (!r78) goto label_0x3d50c4;
    r79 = [(id)r36 length];
    if (0 >= r79) goto label_0x3d50c4;
    r80 = [(id)r36 length];
    r81 = [(id)r36 rangeOfString:r77 options:0 range:0];
    if (r81 != 9223372036854775807) goto label_0x3d50bc;
    r82 = [(id)r36 rangeOfString:r77];

label_0x3d50bc: ;
    goto label_0x3d50cc;

label_0x3d50c4: ;
    if ((((9223372036854775807 == 9223372036854775807) ? w8 : (0 + 1)) & 1)) goto label_0x3d514c;
    if (r72 <= r70) goto label_0x3d5394;
    r83 = [(id)r36 length];
    if (r70 >= r83) goto label_0x3d5394;
    r84 = [(id)r36 length];
    if (r72 hi r84) goto label_0x3d5144;
    goto label_0x3d5394;

label_0x3d510c: ;
    r85 = [(id)r36 substringWithRange:r70];
    r86 = [(id)r85 hasPrefix:@"#"];
    if ((r86 & 1)) goto label_0x3d5140;
    r87 = [(id)r85 hasPrefix:@"@"];
    if (!(r87 & 1)) goto label_0x3d52e0;

label_0x3d5144: ;

label_0x3d514c: ;
    if (r70 == v9) goto label_0x3d5394;
    if (!(((r72 < r84) ? r72 : r84) - r70)) goto label_0x3d5394;
    r88 = [(id)r36 length];
    if (((((r72 < r84) ? r72 : r84) - r70) + r70) hi r88) goto label_0x3d5394;
    r89 = [(id)r36 substringWithRange:r70];
    r90 = [@"" length];
    if (r90) goto label_0x3d51a0;
    r91 = [(((*v8) != (*r46)) ? r58 : @"") length];
    if (r91) goto label_0x3d51a0;
    r92 = [(id)r89 hasPrefix:@"@"];
    if (!(r92 & 1)) goto label_0x3d53c8;

label_0x3d51a0: ;

label_0x3d51a8: ;
    tmp93 = ((0 hi ((((r72 < r84) ? r72 : r84) - r70) + r70)) ? 0 : ((((r72 < r84) ? r72 : r84) - r70) + r70));
    r94 = [NSValue valueWithRange:r70];
    r95 = [NSNumber numberWithBool:1];
    if (!0) goto label_0x3d5278;
    r96 = [(((*v8) != (*r46)) ? r62 : @"") length];
    if (!r96) goto label_0x3d52e8;
    goto label_0x3d5330;

label_0x3d5270: ;
    goto label_0x3d5070;
    r97 = [NSCharacterSet characterSetWithCharactersInString:@"@"];
    r98 = [(id)r97 stringByTrimmingCharactersInSet:@"@"];
    r99 = [(id)r98 length];
    if (!r99) goto label_0x3d5324;
    r100 = [NSCharacterSet characterSetWithCharactersInString:@"@"];
    r101 = [(id)r89 stringByTrimmingCharactersInSet:r100];
    goto label_0x3d5318;
    goto label_0x3d5024;
    r102 = [NSCharacterSet characterSetWithCharactersInString:@"#"];
    r103 = [(id)r89 stringByTrimmingCharactersInSet:r102];

label_0x3d5318: ;
    goto label_0x3d5330;

label_0x3d5324: ;

label_0x3d5330: ;
    r104 = [NSDictionary dictionaryWithObjects:&local_0x348 forKeys:&local_0x320 count:5];
    r105 = [(id)r45 addObject:r104];
    if (!0) goto label_0x3d536c;

label_0x3d536c: ;
    if ((0 & 1)) goto label_0x3d537c;

label_0x3d537c: ;
    if (!0) goto label_0x3d5388;
    if ((0 + 1) < r46) goto label_0x3d4d08;
    goto label_0x3d53f0;
    r106 = [(((*v8) != (*r46)) ? r62 : @"") length];
    if (r106) goto label_0x3d53e0;
    r107 = [(id)r89 hasPrefix:@"#"];
    if (!r107) goto label_0x3d5390;

label_0x3d53e0: ;
    goto label_0x3d51a8;

label_0x3d53f0: ;
    r108 = [(id)r42 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x370 count:16];
    if (r108) goto label_0x3d4cf8;
    r109 = [(id)r45 countByEnumeratingWithState:&local_0x170 objects:&local_0x2a0 count:16];
    if (!r109) goto label_0x3d56dc;

label_0x3d5458: ;

label_0x3d545c: ;
    if ((*v8) == (*r108)) goto label_0x3d546c;
    r110 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x3d546c: ;
    r111 = [v8[0] objectForKeyedSubscript:@"range"];
    r112 = [(id)r111 rangeValue];
    r113 = [(id)r22 glyphRangeForCharacterRange:r112 actualCharacterRange:v1];
    r114 = [(id)r22 enumerateEnclosingRectsForGlyphRange:r113 withinSelectedGlyphRange:v1 inTextContainer:9223372036854775807 usingBlock:0];
    if (&local_0x220[0x18] <= d11) goto label_0x3d5510;

label_0x3d5510: ;
    r115 = __Block_object_dispose(&local_0x220, 8);
    if ((0 + 1) < r109) goto label_0x3d545c;
    r116 = [(id)r45 countByEnumeratingWithState:&local_0x170 objects:&local_0x2a0 count:16];
    if (r116) goto label_0x3d5458;
    if (!v8[0]) goto label_0x3d56e0;
    r117 = [v8[0] objectForKeyedSubscript:@"isMention"];
    r118 = [(id)r117 boolValue];
    r119 = [v8[0] objectForKeyedSubscript:@"uid"];
    r120 = [v8[0] objectForKeyedSubscript:@"sec"];
    r121 = [v8[0] objectForKeyedSubscript:@"text"];
    r122 = hook_or_fn_0x3d6718(self, r121, r118, &local_0x2a0);
    if ((r122 & 1)) goto label_0x3d5944;
    if (!r118) goto label_0x3d5638;
    r123 = [(id)r119 length];
    if (r123) goto label_0x3d55d4;
    r124 = [(id)r120 length];
    if (!r124) goto label_0x3d5638;
    r125 = [NSMutableArray array];
    r126 = [(id)r119 length];
    if (!r126) goto label_0x3d5678;
    r127 = [(id)r120 length];
    if (!r127) goto label_0x3d5678;
    r128 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@?sec_uid=%@"];
    r129 = [(id)r125 addObject:r128];
    r130 = [NSString stringWithFormat:@"aweme://user/profile/%@?sec_uid=%@"];
    goto label_0x3d587c;
    r131 = [(id)r121 length];
    if (!r131) goto label_0x3d56cc;
    r132 = hook_or_fn_0x3d6b8c(r121, r121, @"aweme://user/profile/%@?sec_uid=%@", &local_0x2a0);
    goto label_0x3d5944;
    r133 = hook_or_fn_0x3d661c(r119, @"awemeModel", @"aweme://user/profile/%@?sec_uid=%@", &local_0x2a0);
    goto label_0x3d4c70;
    r134 = [(id)r119 length];
    if (!r134) goto label_0x3d5840;
    r135 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@"];
    r136 = [(id)r125 addObject:r135];
    r137 = [NSString stringWithFormat:@"aweme://user/profile/%@"];
    goto label_0x3d587c;

label_0x3d56dc: ;

label_0x3d56e4: ;
    r138 = [(id)r22 characterIndexForPoint:r25 inTextContainer:0 fractionOfDistanceBetweenInsertionPoints:v4];
    r139 = [(id)r36 length];
    if (r138 >= r139) goto label_0x3d5810;
    if (g_data_0x88f9c8 != -1) goto label_0x3d5a2c;

label_0x3d5718: ;
    r140 = [(id)r36 length];
    r141 = [(id)g_data_0x88f9c0 matchesInString:r36 options:0 range:0];
    r142 = [(id)r141 countByEnumeratingWithState:&local_0xf0 objects:&local_0x220 count:16];
    if (!r142) goto label_0x3d5800;

label_0x3d576c: ;
    if ((*v8) == g_data_0x88f000) goto label_0x3d577c;
    r143 = DY_SDK_CALL(objc_enumerationMutation, r141);

label_0x3d577c: ;
    r144 = [v8[0] range];
    if ((*v8) >= g_data_0x88f000) goto label_0x3d57e8;
    r145 = [v8[0] range];
    if (v1 < 2) goto label_0x3d57e8;
    r146 = [v8[0] range];
    r147 = [(id)r36 substringWithRange:r146];
    r148 = [(id)r147 hasPrefix:@"@"];
    r149 = [(id)r147 substringFromIndex:1];
    r150 = [(id)r149 length];
    if (r150) goto label_0x3d5818;
    if ((0 + 1) < r142) goto label_0x3d5770;
    r151 = [(id)r141 countByEnumeratingWithState:&local_0xf0 objects:&local_0x220 count:16];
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
    r154 = [(id)v0 stringWithFormat:@"snssdk1128://user/profile?sec_uid=%@"];
    r155 = [(id)r151 addObject:r154];
    r156 = [NSString stringWithFormat:@"aweme://user/profile?sec_uid=%@"];

label_0x3d587c: ;
    r157 = [(id)r151 addObject:v0];
    r158 = [(id)r151 countByEnumeratingWithState:&local_0xf0 objects:&local_0x220 count:16];
    if (!r158) goto label_0x3d58dc;

label_0x3d58a4: ;
    if ((*v8) == (*v8)) goto label_0x3d58b4;
    r159 = DY_SDK_CALL(objc_enumerationMutation, r151);

label_0x3d58b4: ;
    r160 = hook_or_fn_0x3d6a58(v8[0]);
    if ((r160 & 1)) goto label_0x3d5938;
    if ((0 + 1) < r158) goto label_0x3d58a8;
    r161 = [(id)r151 countByEnumeratingWithState:&local_0xf0 objects:&local_0x220 count:16];
    if (r161) goto label_0x3d58a4;
    r162 = [(id)r151 firstObject];
    r163 = [NSURL URLWithString:r162];
    if (!r163) goto label_0x3d593c;
    r164 = UIApplication.sharedApplication;
    r165 = [(id)r164 openURL:r163 options:NSDictionary0__struct completionHandler:0];
    goto label_0x3d593c;

label_0x3d5938: ;

label_0x3d5958: ;
    if ((1 & 1)) goto label_0x3d5a10;

label_0x3d59a0: ;
    r166 = [self needsMore];
    if ((r166 & 1)) goto label_0x3d59c0;
    r167 = [self expanded];
    if (!r167) goto label_0x3d5a10;

label_0x3d59c0: ;
    r168 = [(id)v8 expanded];
    r169 = [self setExpanded:v2];
    r170 = [self onToggleExpand];
    if (((r170 == 0) & 1)) goto label_0x3d5a10;
    r171 = [self onToggleExpand];
    r172 = (r171[0x10])(r171);
    if ((*stack_chk_guard) != r171[0x10]) goto label_0x3d5a44;
    return;

label_0x3d5a2c: ;
    r173 = DY_SDK_CALL(dispatch_once, 0x88f9c8, __global_block_0x3d6d44);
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
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r5 = [NSDictionary dictionaryWithObjects:&local_0x70 forKeys:&local_0x68 count:1];
    r6 = [@" ..." sizeWithAttributes:r5];
    r7 = truncatedCaptionForLine.length;

label_0x3d5b80: ;
    if (0 hi r7) goto label_0x3d5bf8;
    r8 = [truncatedCaptionForLine rangeOfComposedCharacterSequencesForRange:0];
    r9 = [truncatedCaptionForLine substringWithRange:r8];
    r10 = [(id)r9 sizeWithAttributes:r5];
    if (d0 ls d8) goto label_0x3d5bdc;
    if ((0 + r7) ls 1) goto label_0x3d5bf4;
    goto label_0x3d5bec;

label_0x3d5bdc: ;
    if (v26 == (v26 - 1)) goto label_0x3d5bf4;
    goto label_0x3d5b80;
    r11 = truncatedCaptionForLine.length;
    r12 = [truncatedCaptionForLine substringToIndex:(((r8 + v1) < r11) ? (r8 + v1) : r11)];
    r13 = [NSCharacterSet whitespaceCharacterSet];
    r14 = [(id)r12 stringByTrimmingCharactersInSet:r13];
    r15 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x48 count:2];
    r16 = [[NSMutableAttributedString alloc] initWithString:r14 attributes:r15];
    r17 = hook_or_fn_0x3d6428(r16, r14, r15);
    r18 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x28 count:2];
    r19 = [[NSAttributedString alloc] initWithString:@" ..." attributes:r18];
    r20 = [(id)r16 appendAttributedString:r19];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3d5d14;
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
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [text stringByTrimmingCharactersInSet:r1];
    r3 = [self rawText];
    r4 = [(id)r3 isEqualToString:((r2 == 0) ? @"" : r2)];
    if ((r4 & 1)) goto label_0x3d5db4;
    r5 = [self setRawText:((r2 == 0) ? @"" : r2)];
    r6 = [self setExpanded:0];
    r7 = [((r2 == 0) ? @"" : r2) length];
    if (!r7) goto label_0x3d5ef4;
    r8 = [NSCharacterSet newlineCharacterSet];
    r9 = [((r2 == 0) ? @"" : r2) componentsSeparatedByCharactersInSet:r8];
    r10 = [(id)r9 componentsJoinedByString:@" "];
    r11 = [self singleLineLabel];
    r12 = [(id)r11 font];
    r13 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x60 count:1];
    r14 = [(id)r10 sizeWithAttributes:r13];
    if (d10 > (d9 + -2)) goto label_0x3d5e88;
    r15 = [((r2 == 0) ? @"" : r2) containsString:@"\n"];

label_0x3d5e88: ;
    r16 = [self setNeedsMore:r15];
    r17 = [self expanded];
    r18 = [self singleLineLabel];
    if (!(r17 & 1)) goto label_0x3d5f50;
    r19 = [(id)r18 setHidden:1];
    r20 = [self expandedScroll];
    r21 = [(id)r20 setHidden:0];
    r22 = hook_or_fn_0x394ef8(r20, 0);
    if (!r22) goto label_0x3d5fd0;
    goto label_0x3d6044;

label_0x3d5ef4: ;
    r23 = [self singleLineLabel];
    r24 = [(id)r23 setAttributedText:0];
    r25 = [self singleLineLabel];
    r26 = [(id)r25 setText:@""];
    r27 = [self expandedScroll];
    r28 = [(id)r27 setHidden:1];
    r29 = [self setDesiredHeight:1];
    goto label_0x3d62a8;
    r30 = [(id)r29 setHidden:0];
    r31 = [self expandedScroll];
    r32 = [(id)r31 setHidden:1];
    r33 = [self needsMore];
    if (!r33) goto label_0x3d5fb0;
    r34 = [self truncatedCaptionForLine:r27 maxWidth:r12 font:v4];
    r35 = [self singleLineLabel];
    r36 = [(id)r35 setAttributedText:r34];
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
    r40 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r41 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x20 count:2];
    r42 = [[NSMutableAttributedString alloc] initWithString:((r2 == 0) ? @"" : r2) attributes:r41];
    r43 = hook_or_fn_0x3d6428(r42, ((r2 == 0) ? @"" : r2), r41);
    r44 = [UIColor colorWithRed:((r2 == 0) ? @"" : r2) green:r41 blue:2 alpha:v5];
    r45 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x0 count:2];
    r46 = [[NSAttributedString alloc] initWithString:@"  收起" attributes:r45];
    r47 = [(id)r42 appendAttributedString:r46];
    r48 = [self expandedLabel];
    r49 = [(id)r48 setAttributedText:r42];
    r50 = [self expandedLabel];
    r51 = [(id)r50 sizeThatFits:r42];
    r52 = [self expandedScroll];
    r53 = [(id)r52 setFrame:CGRectMake(0.0, 0.0, 0.980392, 1)];
    r54 = [self expandedScroll];
    r55 = [(id)r54 setContentSize:r42];
    r56 = [self expandedLabel];
    r57 = [(id)r56 setFrame:CGRectMake(0.0, 0.0, 0.980392, 1)];
    r58 = [self setDesiredHeight:r42];
    goto label_0x3d62a0;
    r59 = [UIColor colorWithRed:r42 green:r45 blue:2 alpha:v5];
    r60 = [r45[0xc18] dictionaryWithObjects:&local_0x50 forKeys:&local_0x40 count:2];
    r61 = [[NSMutableAttributedString alloc] initWithString:r27 attributes:r60];
    r62 = hook_or_fn_0x3d6428(r61, r27, r60);
    r63 = [self singleLineLabel];
    r64 = [(id)r63 setAttributedText:r61];
    r65 = [self singleLineLabel];
    r66 = [(id)r65 setFrame:CGRectMake(0.0, 0.0, 0.980392, 22)];
    r67 = [self setDesiredHeight:r61];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3d62d0;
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

// [0x3d63f4..0x3d6428]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
