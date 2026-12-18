// ============================================================================
//  DIInsHomePostCell.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomePostCell : UITableViewCell <UIScrollViewDelegate>
//  Layout    : Binary Class @ 0x888068 | Instance Size: 312 bytes
//  Members   : 38 ivars, 42 properties, 104 methods, 36 helper/hook funcs
//  Pref Keys : DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike
//  Class Refs: AVPlayerLayer, AWEConcernRelation, AWELongPressPanelConfiguration, AWELongPressPanelManager, AWEUserRelationContext, CAGradientLayer, CAShapeLayer, CATransaction (+35 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3fb744..0x3fb794]
DYVal hook_or_fn_0x3fb744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x3fb788;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x3fb788;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isHidden));
    if ((r2 & 1)) goto label_0x3fb788;
    r3 = DYMsg(*(arg0 + 0x20), @selector(performCycleStep));

label_0x3fb788: ;
    return *(arg0 + 0x20);
}

// [0x4006b0..0x4008dc] // Refs: NSLayoutManager, NSTextContainer, NSTextStorage, TKKSChatBackingState
DYVal hook_or_fn_0x4006b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v30, v4, v8;
    r1 = DYMsg(arg0, @selector(attributedText));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x400894;
    r3 = DYMsg(arg1, @selector(count));
    if (!r3) goto label_0x400894;
    if (!arg2) goto label_0x4008b0;
    r4 = DYMsg(arg0, @selector(attributedText));
    r5 = DYMsg(DYMsg(objc_getClass("NSTextStorage"), @selector(alloc)), @selector(initWithAttributedString:), r4);
    r6 = DYMsg(objc_getClass("NSLayoutManager"), @selector(new));
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYMsg(DYMsg(objc_getClass("NSTextContainer"), @selector(alloc)), @selector(initWithSize:), r4);
    r9 = DYMsg(r8, @selector(setLineFragmentPadding:), r4);
    r10 = DYMsg(arg0, @selector(numberOfLines));
    r11 = DYMsg(r8, @selector(setMaximumNumberOfLines:), r10);
    r12 = DYMsg(arg0, @selector(lineBreakMode));
    r13 = DYMsg(r8, @selector(setLineBreakMode:), r12);
    r14 = DYMsg(r6, @selector(addTextContainer:), r8);
    r15 = DYMsg(r5, @selector(addLayoutManager:), r6);
    r16 = DYMsg(r6, @selector(ensureLayoutForTextContainer:), r8);
    r17 = DYMsg(r6, @selector(usedRectForTextContainer:), r8);
    r18 = DYMsg(arg0, @selector(bounds));
    r19 = DYCallSDK(CGRectGetHeight, r18, arg1, r8, v30);
    r20 = DYCallSDK(CGRectGetHeight, r19, arg1, r8, v30);
    r21 = DYCallSDK(CGRectInset, r20, arg1, r8, v30);
    r22 = DYCallSDK(CGRectContainsPoint, r21, arg1, r8, v30);
    if (!r22) goto label_0x4008a0;
    r23 = DYMsg(r6, @selector(glyphIndexForPoint:inTextContainer:fractionOfDistanceThroughGlyph:), r8, &local_0x48, v4);
    r24 = DYMsg(r6, @selector(numberOfGlyphs));
    if (r23 >= r24) goto label_0x4008a0;
    r25 = DYMsg(r6, @selector(boundingRectForGlyphRange:inTextContainer:), r23, 1);
    r26 = DYCallSDK(CGRectInset, r25, arg1, r23, 1);
    r27 = DYCallSDK(CGRectContainsPoint, r26, arg1, r23, 1);
    if (!r27) goto label_0x4008a0;
    r28 = DYMsg(r6, @selector(characterIndexForGlyphAtIndex:), r23);
    if (r28 >= arg2) goto label_0x4008a0;
    r29 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (!r29) goto label_0x40088c;

label_0x400850: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x400860;
    r30 = DYCallSDK(objc_enumerationMutation, arg1);
    r31 = DYMsg((*DYVal(v8))[0], @selector(range));
    if ((*DYVal(v8)) < objc_getClass("TKKSChatBackingState")) goto label_0x4008cc;
    if ((0 + 1) < r29) goto label_0x400854;
    r32 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x50, 16);
    if (r32) goto label_0x400850;

label_0x40088c: ;
    goto label_0x4008d0;
    goto label_0x4008b0;

label_0x4008a0: ;
    if (stack_chk_guard != v8) goto label_0x4008d8;
    return 0;
    goto label_0x4008a4;

label_0x4008d8: ;

label_0x400854: ;
label_0x400860: ;
label_0x400894: ;
label_0x4008a4: ;
label_0x4008b0: ;
label_0x4008cc: ;
label_0x4008d0: ;
    return (DYVal)DYVal();
}

// [0x4008dc..0x400a80] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4008dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    r1 = DYMsg(arg0, @selector(text));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x400a74;
    r3 = DYMsg(arg0, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLQueryAllowedCharacterSet));
    r5 = DYMsg(r3, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r4);
    if (!r5) goto label_0x400958;
    goto label_0x40096c;

label_0x400958: ;
    r6 = DYMsg(arg0, @selector(text));
    r7 = DYMsg(arg0, @selector(isMention));
    r8 = DYMsg(arg0, @selector(targetID));
    r9 = DYMsg(r8, @selector(length));
    if (!r7) goto label_0x4009c0;
    if (!r9) goto label_0x400a30;
    r10 = DYMsg(arg0, @selector(targetID));
    r11 = hook_or_fn_0x3fac0c(r10, 0);
    goto label_0x400a6c;

label_0x4009c0: ;
    if (!r9) goto label_0x400a44;
    r12 = DYMsg(arg0, @selector(targetID));
    r13 = DYMsg(r12, @selector(isEqualToString:), @"0");
    if ((r13 & 1)) goto label_0x400a48;
    r14 = DYMsg(arg0, @selector(targetID));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://challenge/detail/%@");
    r16 = hook_or_fn_0x3fadc0(r15, @"aweme://challenge/detail/%@");
    goto label_0x400a6c;
    goto label_0x400a58;

label_0x400a58: ;
    r17 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r18 = hook_or_fn_0x3fadc0(r17);

label_0x400a74: ;
    return arg0;

label_0x40096c: ;
label_0x400a30: ;
label_0x400a44: ;
label_0x400a48: ;
label_0x400a6c: ;
    return (DYVal)DYVal();
}

// [0x400a80..0x400bb0] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x400a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x400ba8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x400ba8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(item));
    r3 = DYMsg(r2, @selector(isCollected));
    r4 = DYMsg(*(arg0 + 0x20), @selector(item));
    r5 = DYMsg(r4, @selector(setIsCollected:), arg2);
    r6 = DYMsg(*(arg0 + 0x20), @selector(item));
    r7 = DYMsg(*(arg0 + 0x20), @selector(item));
    r8 = DYMsg(r7, @selector(isCollected));
    r9 = hook_or_fn_0x400bb0(r6, r8, arg2, arg3);
    r10 = hook_or_fn_0x3f5004(*(arg0 + 0x20), r8, arg2, arg3);
    r11 = DYMsg(*(arg0 + 0x20), @selector(refreshUFIDark:), r10);
    r12 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    r13 = DYMsg(*(arg0 + 0x20), @selector(saveBtn));
    r14 = hook_or_fn_0x400d20(r13, r8, r10, arg3);
    r15 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r16 = DYMsg(r15, @selector(impactOccurred));
    return r15;

label_0x400ba8: ;
    return v0;
}

// [0x400bb0..0x400d20] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x400bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x28, local_0x40;
    DYVal stack_chk_guard, v1, w1;
    if (!arg0) goto label_0x400ce8;
    r1 = DYMsg(arg0, @selector(rawAwemeModel));
    if (!r1) goto label_0x400c30;
    r2 = DYMsg(arg0, @selector(rawAwemeModel));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r4 = DYMsg(r2, @selector(setValue:forKey:), r3, @"userCollected");

label_0x400c30: ;
    r5 = DYMsg(arg0, @selector(itemID));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x400ce8;
    r7 = DYMsg(arg0, @selector(itemID));
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x28, 3);
    r9 = hook_or_fn_0x3ec69c(0, @"/aweme/v1/aweme/collect/", r8, &local_0x0);
    if (stack_chk_guard != &hook_or_fn_0x400dd8) goto label_0x400d00;
    return arg0;

label_0x400d00: ;
    if (!w1) goto label_0x400d1c;
    if (w1 != 1) goto label_0x400d1c;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);
    goto label_0x400c30;

label_0x400d1c: ;
    r12 = __Unwind_Resume();

label_0x400ce8: ;
    return (DYVal)DYVal();
}

// [0x400d20..0x400dbc] // Refs: UIView
DYVal hook_or_fn_0x400d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    if (!arg0) goto label_0x400db0;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(removeAllAnimations));
    r3 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(setTransform:), &local_0x30);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg0;

label_0x400db0: ;
    return (DYVal)DYVal();
}

// [0x400dbc..0x400dd8]
DYVal hook_or_fn_0x400dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x400dd8..0x400e1c]
DYVal hook_or_fn_0x400dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v1;
    r1 = hook_or_fn_0x400e1c(arg1, arg2, arg2, arg3);
    if (!(r1 & 1)) goto label_0x400dfc;
    return r1;

label_0x400dfc: ;
    return hook_or_fn_0x3ec69c(1, @"/aweme/v1/aweme/collect/", arg0[0x20], 0);
}

// [0x400e1c..0x400e98] // Refs: NSDictionary
DYVal hook_or_fn_0x400e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (arg1) goto label_0x400e78;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x400e78;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status_code");
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(integerValue), @"status_code", arg3);
    if (!(r4 & 1)) goto label_0x400e8c;
    r5 = DYMsg(r3, @selector(integerValue));
    goto label_0x400e90;

label_0x400e78: ;
    return 0;

label_0x400e8c: ;
    goto label_0x400e7c;

label_0x400e7c: ;
label_0x400e90: ;
    return (DYVal)DYVal();
}

// [0x400e98..0x400fec]
DYVal hook_or_fn_0x400e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x400fdc;
    if (!(arg0[0x38] & 1)) goto label_0x400ef8;
    r1 = hook_or_fn_0x44914c(arg0[0x20], 0, &local_0x8, arg3);
    goto label_0x400efc;
    r2 = hook_or_fn_0x444b5c(arg0[0x20], 0, &local_0x8, arg3);
    r3 = DYMsg(*(arg0 + 0x28), @selector(syncRepostStateAndBubble));
    if ((arg0[0x30] - 1) > 1) goto label_0x400fdc;
    r4 = DYMsg(*(arg0 + 0x28), @selector(onShareTap));
    if (!r4) goto label_0x400fd8;
    r5 = DYMsg(*(arg0 + 0x28), @selector(item));
    if (!r5) goto label_0x400fdc;
    if (arg0[0x30] != 1) goto label_0x400f70;
    r6 = hook_or_fn_0x3cdab8(*(arg0 + 0x28), 0, &local_0x8, arg3);
    goto label_0x400f74;

label_0x400f70: ;
    r7 = hook_or_fn_0x3cdb14();
    r8 = DYMsg(*(arg0 + 0x28), @selector(onShareTap));
    r9 = DYMsg(*(arg0 + 0x28), @selector(item));
    r10 = DYMsg(*(arg0 + 0x28), @selector(repostBtn));
    r11 = (r8[0x10])(r8, r9, r10);

label_0x400fdc: ;
    return v0;
    r12 = __Unwind_Resume(v0);

label_0x400ef8: ;
label_0x400efc: ;
label_0x400f74: ;
label_0x400fd8: ;
    return (DYVal)DYVal();
}

// [0x400fec..0x4010e0] // Refs: UIView
DYVal hook_or_fn_0x400fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x40;
    DYVal v5, v6;
    if (!arg0) goto label_0x4010cc;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(removeAllAnimations));
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x40, &local_0x0, v5, v6);
    goto label_0x4010d0;
    return (arg2[0x10])(arg2, arg1, 0x10000, &local_0x40);
    return arg0;

label_0x4010cc: ;
label_0x4010d0: ;
    return (DYVal)DYVal();
}

// [0x4010e0..0x401128]
DYVal hook_or_fn_0x4010e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x30, local_0x60;
    r1 = DYCallSDK(CGAffineTransformMakeRotation, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformConcat, &local_0x60, &local_0x30, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x60);
    return r4;
}

// [0x401128..0x401218] // Refs: UIView
DYVal hook_or_fn_0x401128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x60, local_0x8, local_0x90;
    DYVal v5, v6, v7;
    if (!arg0[0x28]) goto label_0x401150;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);

label_0x401150: ;
    r1 = DYCallSDK(CGAffineTransformMakeRotation);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1);
    r3 = DYCallSDK(CGAffineTransformConcat, &local_0x90, &local_0x60);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x90);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg0[0x20];
}

// [0x401218..0x401234]
DYVal hook_or_fn_0x401218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x401234..0x40126c]
DYVal hook_or_fn_0x401234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x401264;
    r1 = DYMsg(*(arg0 + 0x20), @selector(syncRepostStateAndBubble));
    return *(arg0 + 0x20);

label_0x401264: ;
    return v0;
}

// [0x40126c..0x4014f0] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x40126c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x4014e0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x4014e0;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(*(arg0 + 0x20), @selector(item));
    r5 = DYMsg(r4, @selector(isLiked));
    r6 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r5) goto label_0x4013cc;
    r7 = DYMsg(r6, @selector(setIsLiked:), 0);
    r8 = DYMsg(*(arg0 + 0x20), @selector(item));
    r9 = DYMsg(r8, @selector(setLikedPresetIdx:), -1);
    r10 = DYMsg(*(arg0 + 0x20), @selector(item));
    r11 = DYMsg(r10, @selector(diggCount));
    r12 = DYMsg(*(arg0 + 0x20), @selector(item));
    r13 = DYMsg(r12, @selector(setDiggCount:), (((r11 > 1) ? r11 : (0 + 1)) - 1));
    r14 = DYMsg(*(arg0 + 0x20), @selector(item));
    r15 = hook_or_fn_0x4014f0(r14, 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    r16 = hook_or_fn_0x3f5004(*(arg0 + 0x20), 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    r17 = DYMsg(*(arg0 + 0x20), @selector(refreshUFIDark:), r16);
    r18 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    return *(arg0 + 0x20);

label_0x4013cc: ;
    r19 = DYMsg(v0, @selector(setIsLiked:), 1);
    r20 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(item));
    r21 = DYMsg(r20, @selector(diggCount));
    r22 = DYMsg(r20, @selector(setDiggCount:), (r21 + 1));
    r23 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(item));
    r24 = hook_or_fn_0x4014f0(r23, 1, (r21 + 1));
    r25 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(item));
    r26 = DYMsg(r25, @selector(diggCount));
    r27 = hook_or_fn_0x3f5154(r26, 1, (r21 + 1));
    r28 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(likeCntLbl));
    r29 = DYMsg(r28, @selector(setText:), r27);
    r30 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(setNeedsLayout));
    r31 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(likeBtn));
    r32 = DYMsg(r31, @selector(imageView));
    r33 = hook_or_fn_0x42240c(r32, &local_0x8, r27);

label_0x4014e0: ;
    return v0;
    r34 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

// [0x4014f0..0x40178c] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x4014f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal stack_chk_guard, v1, w1;
    if (!arg0) goto label_0x401744;
    r1 = DYMsg(arg0, @selector(rawAwemeModel));
    if (!r1) goto label_0x4015e0;
    r2 = DYCallSDK(NSSelectorFromString, @"setUserDigged:", arg1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(rawAwemeModel));
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, r2, arg2, arg3);
    if (!(r4 & 1)) goto label_0x401578;
    r5 = DYMsg(arg0, @selector(rawAwemeModel));
    r6 = DYMsg(r5, r2, arg1);

label_0x401578: ;
    r7 = DYMsg(arg0, @selector(rawAwemeModel));
    r8 = DYMsg(r7, @selector(valueForKey:), @"statistics");
    if (!r8) goto label_0x4015dc;
    r9 = DYMsg(arg0, @selector(diggCount));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), @"statistics");
    r11 = DYMsg(r8, @selector(setValue:forKey:), r10, @"diggCount");

label_0x4015e0: ;
    r12 = DYMsg(arg0, @selector(itemID));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x401744;
    r14 = DYMsg(arg0, @selector(isAlbum));
    r15 = DYMsg(arg0, @selector(rawAwemeModel));
    if (!r15) goto label_0x40166c;
    r16 = DYMsg(arg0, @selector(rawAwemeModel));
    r17 = DYMsg(r16, @selector(valueForKey:), @"awemeType");
    r18 = DYCallSDK(objc_opt_respondsToSelector, r17, @selector(integerValue), @"awemeType");
    if (!(r18 & 1)) goto label_0x401668;
    r19 = DYMsg(r17, @selector(integerValue));
    r20 = DYMsg(arg0, @selector(itemID));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r19);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x28, 5);
    r23 = hook_or_fn_0x3ec69c(0, @"/aweme/v1/commit/item/digg/", r22, &local_0x0);
    if (stack_chk_guard != &hook_or_fn_0x40182c) goto label_0x401758;
    return arg0;

label_0x401758: ;
    goto label_0x401774;
    if (w1 != 1) goto label_0x401788;
    r24 = DYCallSDK(objc_begin_catch);
    r25 = DYCallSDK(objc_end_catch, r24);
    goto label_0x40166c;

label_0x401774: ;
    if (w1 != 1) goto label_0x401788;
    r26 = DYCallSDK(objc_begin_catch);
    r27 = DYCallSDK(objc_end_catch, r26);
    goto label_0x4015e0;

label_0x401788: ;
    r28 = __Unwind_Resume();

label_0x4015dc: ;
label_0x401668: ;
label_0x40166c: ;
label_0x401744: ;
    return (DYVal)DYVal();
}

// [0x40178c..0x40182c]
DYVal hook_or_fn_0x40178c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x401824;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x401824;
    r2 = DYMsg(*(arg0 + 0x20), @selector(item));
    r3 = DYMsg(r2, @selector(setLikedPresetIdx:), arg1);
    r4 = hook_or_fn_0x3f5004(*(arg0 + 0x20), arg1, arg1, arg3);
    r5 = DYMsg(*(arg0 + 0x20), @selector(refreshUFIDark:), r4);
    r6 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    return *(arg0 + 0x20);

label_0x401824: ;
    return v0;
}

// [0x40182c..0x401870]
DYVal hook_or_fn_0x40182c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v1;
    r1 = hook_or_fn_0x400e1c(arg1, arg2, arg2, arg3);
    if (!(r1 & 1)) goto label_0x401850;
    return r1;

label_0x401850: ;
    return hook_or_fn_0x3ec69c(1, @"/aweme/v1/commit/item/digg/", arg0[0x20], 0);
}

// [0x401870..0x401904]
DYVal hook_or_fn_0x401870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x4018fc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x4018fc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(item));
    r3 = DYMsg(r2, @selector(setLikedPresetIdx:), arg1);
    r4 = hook_or_fn_0x3f5004(*(arg0 + 0x20), arg1, arg1, arg3);
    r5 = DYMsg(*(arg0 + 0x20), @selector(refreshUFIDark:), r4);
    return *(arg0 + 0x20);

label_0x4018fc: ;
    return v0;
}

// [0x401904..0x401960]
DYVal hook_or_fn_0x401904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    if (!arg0) goto label_0x40194c;
    r1 = DYMsg(arg0, @selector(isAlbum));
    if ((r1 & 1)) goto label_0x40194c;
    r2 = DYMsg(arg0, @selector(mediaAspectRatio));
    if (d0 <= 0.01) goto label_0x40194c;
    r3 = DYMsg(arg0, @selector(mediaAspectRatio));
    goto label_0x401950;

label_0x40194c: ;
    return 0;

label_0x401950: ;
    return (DYVal)DYVal();
}

// [0x401960..0x4019e4]
DYVal hook_or_fn_0x401960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (arg0[0x28] != 1) goto label_0x4019ac;
    r1 = DYMsg(arg0[0x20], @selector(headerBox));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(videoTopGrad));
    r4 = DYMsg(r3, @selector(setOpacity:), arg2);

label_0x4019ac: ;
    r5 = DYMsg(arg0[0x20], @selector(mutePillBtn));
    r6 = DYMsg(r5, @selector(setAlpha:), 0.0);
    r7 = DYMsg(arg0[0x20], @selector(pagePillBlur));
    r8 = DYMsg(r7, @selector(setAlpha:), 0.0);
    return r7;
}

// [0x4019e4..0x401a5c]
DYVal hook_or_fn_0x4019e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0[0x20], @selector(headerBox));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(videoTopGrad));
    r4 = DYMsg(r3, @selector(setOpacity:), arg2);
    r5 = DYMsg(arg0[0x20], @selector(mutePillBtn));
    r6 = DYMsg(r5, @selector(setAlpha:), 1);
    r7 = DYMsg(arg0[0x20], @selector(pagePillBlur));
    r8 = DYMsg(r7, @selector(setAlpha:), 1);
    return r7;
}

// [0x401a5c..0x401c3c] // Refs: AWELongPressPanelConfiguration, AWELongPressPanelManager
DYVal hook_or_fn_0x401a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30, w1;
    if (!arg0) goto label_0x401af8;
    r1 = DYMsg(arg0, @selector(rawAwemeModel));
    if (!r1) goto label_0x401af8;
    r2 = hook_or_fn_0x401c3c(r1, v30, arg2, arg3);
    r3 = DYCallSDK(NSSelectorFromString, @"shareInstance", v30, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelManager")) goto label_0x401bfc;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x401bf8;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), r3, arg2);
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelConfiguration")) goto label_0x401b00;
    r6 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelConfiguration"), @selector(alloc)), @selector(init));
    goto label_0x401b04;

label_0x401af8: ;
    goto label_0x401c00;

label_0x401b00: ;

label_0x401b04: ;
    r7 = DYCallSDK(NSSelectorFromString, @"showLongPressPanelWithModel:configuration:hasMask:fromViewController:completion:");
    r8 = DYCallSDK(NSSelectorFromString, @"showNewLongPressPanelForScene:model:referString:logExtra:");
    r9 = DYCallSDK(NSSelectorFromString, @"showLongPressPanelWithModel:configuration:hasMask:completion:");
    if (!r2) goto label_0x401b74;
    r10 = DYCallSDK(objc_opt_respondsToSelector, 0, r7);
    if (!(r10 & 1)) goto label_0x401b74;
    r11 = DYMsg(arg0, @selector(rawAwemeModel));
    r12 = DYMsg(0, r7, r11);
    goto label_0x401bdc;
    r13 = DYCallSDK(objc_opt_respondsToSelector, 0, r8, r11, 0);
    if (!(r13 & 1)) goto label_0x401bb4;
    r14 = DYMsg(arg0, @selector(rawAwemeModel));
    r15 = DYMsg(0, r8, @"homepage_hot");
    goto label_0x401bdc;
    r16 = DYCallSDK(objc_opt_respondsToSelector, 0, r9, @"homepage_hot", r14);
    if (!(r16 & 1)) goto label_0x401bf0;
    r17 = DYMsg(arg0, @selector(rawAwemeModel));
    r18 = DYMsg(0, r9, r17);
    goto label_0x401bfc;

label_0x401bf8: ;
    return 0;
    goto label_0x401c24;
    goto label_0x401c24;
    goto label_0x401c24;
    goto label_0x401c24;
    goto label_0x401c24;

label_0x401c24: ;
    if (w1 != 1) goto label_0x401c38;
    r19 = DYCallSDK(objc_begin_catch);
    r20 = DYCallSDK(objc_end_catch, r19);
    goto label_0x401bf8;

label_0x401c38: ;
    r21 = __Unwind_Resume();

label_0x401b74: ;
label_0x401bb4: ;
label_0x401bdc: ;
label_0x401bf0: ;
label_0x401bfc: ;
label_0x401c00: ;
    return (DYVal)DYVal();
}

// [0x401c3c..0x401cb0]
DYVal hook_or_fn_0x401c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x401cb0(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(rootViewController));

label_0x401c6c: ;
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x401ca0;
    r4 = DYMsg(r2, @selector(presentedViewController));
    goto label_0x401c6c;
    return r4;

label_0x401ca0: ;
    return (DYVal)DYVal();
}

// [0x401cb0..0x401e00] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x401cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r3) goto label_0x401dd4;

label_0x401d14: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x401d24;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x401dbc;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x401db4;

label_0x401d5c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x401d6c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x401d9c;
    r11 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x401d9c;
    r12 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (r12) goto label_0x401ddc;
    if ((0 + 1) < r8) goto label_0x401d60;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r13) goto label_0x401d5c;
    if ((0 + 1) < r3) goto label_0x401d18;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r14) goto label_0x401d14;

label_0x401dd4: ;
    goto label_0x401de4;
    if (stack_chk_guard != v8) goto label_0x401dfc;
    return 0;

label_0x401dfc: ;

label_0x401d18: ;
label_0x401d24: ;
label_0x401d60: ;
label_0x401d6c: ;
label_0x401d9c: ;
label_0x401db4: ;
label_0x401dbc: ;
label_0x401ddc: ;
label_0x401de4: ;
    return (DYVal)DYVal();
}

// [0x401e00..0x401ed4] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x401e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x401ec4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x401ec4;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(*(arg0 + 0x20), @selector(item));
    r5 = DYMsg(*(arg0 + 0x20), @selector(item));
    r6 = DYMsg(r5, @selector(isFollowed));
    r7 = hook_or_fn_0x401f24(r4, (arg0 + 0x20), &local_0x8, arg3);

label_0x401ec4: ;
    return v0;
    r8 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

// [0x401ed4..0x401f24]
DYVal hook_or_fn_0x401ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x401f1c;
    r1 = hook_or_fn_0x3f5004(*(arg0 + 0x20), arg1, arg2, arg3);
    r2 = DYMsg(*(arg0 + 0x20), @selector(refreshFollowButtonDark:), r1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    return *(arg0 + 0x20);

label_0x401f1c: ;
    return v0;
}

// [0x401f24..0x40216c] // Refs: AWEConcernRelation, AWEUserRelationContext
DYVal hook_or_fn_0x401f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v30, v8, w1;
    if (!arg0) goto label_0x40211c;
    r1 = DYMsg(arg0, @selector(authorUID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x40211c;
    r3 = DYCallSDK(NSSelectorFromString, ((arg1 != 0) ? DYVal(@"follow) : DYVal(completion:" : @"unfollow:completion:")), arg1, arg2, v30);
    if (!DYCallSDK(NSClassFromString, @"AWEConcernRelation")) goto label_0x402144;
    if (!DYCallSDK(NSClassFromString, @"AWEUserRelationContext")) goto label_0x402144;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEConcernRelation"), r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x402144;
    r5 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEUserRelationContext"), @selector(alloc)), @selector(init));
    r6 = DYMsg(arg0, @selector(rawAuthorModel));
    if (!r6) goto label_0x402004;
    r7 = DYCallSDK(NSSelectorFromString, @"setUser:", r3, arg2, v30);
    r8 = DYCallSDK(objc_opt_respondsToSelector, r5, r7, arg2, v30);
    if (!(r8 & 1)) goto label_0x402004;
    r9 = DYCallSDK(NSSelectorFromString, @"setUser:", r7, arg2, v30);
    r10 = DYMsg(arg0, @selector(rawAuthorModel));
    r11 = DYMsg(r5, r9, r10);
    r12 = DYCallSDK(NSSelectorFromString, @"setFromPageType:", r9, r10, v30);
    r13 = DYCallSDK(objc_opt_respondsToSelector, r5, r12, r10, v30);
    if (!(r13 & 1)) goto label_0x402024;
    r14 = DYCallSDK(NSSelectorFromString, @"setFromPageType:", r12, r10, v30);
    r15 = DYMsg(r5, r14, 1);

label_0x402024: ;
    r16 = DYMsg(arg0, @selector(itemID));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x402070;
    r18 = DYCallSDK(NSSelectorFromString, @"setItemID:");
    r19 = DYCallSDK(objc_opt_respondsToSelector, r5, r18);
    if (!(r19 & 1)) goto label_0x402074;
    r20 = DYCallSDK(NSSelectorFromString, @"setItemID:", r18);
    r21 = DYMsg(arg0, @selector(itemID));
    r22 = DYMsg(r5, r20, r21);
    r23 = DYCallSDK(NSSelectorFromString, @"setReferString:", r20, r21);
    r24 = DYCallSDK(objc_opt_respondsToSelector, r5, r23, r21);
    if (!(r24 & 1)) goto label_0x40209c;
    r25 = DYCallSDK(NSSelectorFromString, @"setReferString:", r23, r21);
    r26 = DYMsg(r5, r25, @"homepage_hot");
    r27 = DYMsg(arg0, @selector(setIsFollowed:), arg1);
    r28 = (arg2[0x10])(arg2, arg1, arg1);
    r29 = DYMsg(DYCallSDK(NSClassFromString, @"AWEConcernRelation"), r3, r5);
    goto label_0x402158;

label_0x40211c: ;
    r30 = DYMsg(arg0, @selector(isFollowed));
    goto label_0x402154;
    goto label_0x402134;

label_0x402134: ;
    if (w1 != 1) goto label_0x402168;
    r31 = DYCallSDK(objc_begin_catch);
    r32 = DYCallSDK(objc_end_catch, r31);
    r33 = DYMsg(arg0, @selector(setIsFollowed:), arg1);

label_0x402154: ;
    r34 = (v8)();
    return arg0;

label_0x402168: ;
    r35 = __Unwind_Resume();

label_0x402004: ;
label_0x402070: ;
label_0x402074: ;
label_0x40209c: ;
label_0x402144: ;
label_0x402158: ;
    return (DYVal)DYVal();
}

// [0x40216c..0x4021d8]
DYVal hook_or_fn_0x40216c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0;
    if (!arg2) goto label_0x4021d4;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);

label_0x4021d4: ;
    return v0;
}

// [0x4021d8..0x40221c]
DYVal hook_or_fn_0x4021d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setIsFollowed:), arg2);
    if (!arg0[0x28]) goto label_0x402214;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg0[0x28][0x10], arg3);

label_0x402214: ;
    return v0;
}

// [0x40221c..0x40257c] // Refs: NSArray, UIBezierPath, UIColor
DYVal hook_or_fn_0x40221c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, tmp14;
    DYVal local_0x10, local_0x30;
    DYVal stack_chk_guard, v22, v23, v30, v4, v5;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r3 = DYMsg(r2, @selector(moveToPoint:), v30);
    r4 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r5 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r6 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r7 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r8 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r9 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r10 = DYMsg(r2, @selector(closePath));
    r11 = DYMsg(r2, @selector(CGPath));
    r12 = DYCallSDK(CGContextAddPath, r1, r11, v30, arg3);
    r13 = DYCallSDK(CGContextClip, r1, r11, v30, arg3);
    if (arg0[0x30] != 1) goto label_0x402524;
    tmp14 = (((arg0[0x28] - (9 + (9 << 3))) < 0) ? ((arg0[0x28] - (9 + (9 << 3))) + 9) : (arg0[0x28] - (9 + (9 << 3))));
    r15 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r13, r11, v30, arg3);
    r16 = hook_or_fn_0x402710(v22, r11, v30, arg3);
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = hook_or_fn_0x402710(v23, r11, v30, arg3);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = hook_or_fn_0x402710(tmp14[0x8], r11, v30, arg3);
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 3);
    r23 = DYCallSDK(CGGradientCreateWithColors, r15, r22, &local_0x10, 3);
    r24 = DYCallSDK(CGContextDrawLinearGradient, r1, r23, 3, 3);
    r25 = DYCallSDK(CGGradientRelease, r23, r23, 3, 3);
    r26 = DYCallSDK(CGColorSpaceRelease, r15, r23, 3, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x402578;
    return v30;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 3, 3, v4, v5);
    r28 = DYMsg(r27, @selector(setFill));
    if (stack_chk_guard != stack_chk_guard) goto label_0x402578;
    return DYCallSDK(CGContextFillRect, r1, v30, 3, 3);

label_0x402578: ;

label_0x402524: ;
    return (DYVal)DYVal();
}

// [0x40257c..0x40261c]
DYVal hook_or_fn_0x40257c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_08_0x5d5adc.png */ &kAsset_0x5d5adc, 636, arg2, arg3);
    r2 = DYMsg(r1, @selector(imageWithTintColor:renderingMode:), arg0[0x20], 1);
    r3 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_11_0x60bf93.png */ &kAsset_0x60bf93, 753, arg0[0x20], 1);
    r4 = DYMsg(r3, @selector(imageWithTintColor:renderingMode:), arg0[0x20], 1);
    r5 = DYMsg(r2, @selector(drawInRect:), arg0[0x20]);
    r6 = DYMsg(r4, @selector(drawInRect:), arg0[0x20]);
    return r2;
}

// [0x40261c..0x402710] // Refs: UIBezierPath
DYVal hook_or_fn_0x40261c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r6 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r8 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r10 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r11 = DYMsg(r1, @selector(closePath));
    r12 = DYMsg(arg0[0x20], @selector(setFill));
    r13 = DYMsg(r1, @selector(fill));
    return r1;
}

// [0x402710..0x40272c] // Refs: UIColor
DYVal hook_or_fn_0x402710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x40272c..0x402750] // GlobalBlock struct @ 0x74b8c8 | Refs: NSCache
DYVal __global_block_invoke_0x40272c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88fb98 = r1;
    return g_data_0x88fb98;
}

#pragma mark - @implementation DIInsHomePostCell

@implementation DIInsHomePostCell

// [0x3fb794..0x3fc454]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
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
    DYVal r193, r194;
    DYVal local_0x20, local_0x90, local_0xb0;
    DYVal stack_chk_guard, v4, v5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomePostCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x3fc42c;
    r2 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r3 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost = r3;
    r4 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(setClipsToBounds:), 1);
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost);
    r7 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_coverIV = r7;
    r8 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_coverIV, @selector(setContentMode:), 2);
    r9 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_coverIV, @selector(setClipsToBounds:), 1);
    r10 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_coverIV);
    r11 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV = r11;
    r12 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, @selector(setPagingEnabled:), 1);
    r13 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, @selector(setShowsHorizontalScrollIndicator:), 0);
    r14 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, @selector(setDelegate:), r1);
    r15 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, @selector(setHidden:), 1);
    r16 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV);
    r17 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_videoTopGrad = r17;
    r18 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_videoTopGrad, @selector(setStartPoint:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV);
    r19 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_videoTopGrad, @selector(setEndPoint:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, reuseIdentifier);
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, reuseIdentifier);
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, reuseIdentifier);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, reuseIdentifier);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, reuseIdentifier);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_carouselSV, reuseIdentifier);
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 6);
    r33 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_videoTopGrad, @selector(setColors:), r32);
    r34 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_videoTopGrad, @selector(setLocations:), @[@(0.0), @(0.2), @(0.4), @(0.6), @(0.8), @(1.0)]);
    r35 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(layer));
    r36 = DYMsg(r35, @selector(addSublayer:), ((DIInsHomePostCell *)(id)DYVal(r1))->_videoTopGrad);
    r37 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleDoubleTapMedia:));
    r38 = DYMsg(r37, @selector(setNumberOfTapsRequired:), 2);
    r39 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addGestureRecognizer:), r37);
    r40 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleSingleTapMedia));
    r41 = DYMsg(r40, @selector(requireGestureRecognizerToFail:), r37);
    r42 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addGestureRecognizer:), r40);
    r43 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleLongPressMedia:));
    r44 = DYMsg(r43, @selector(setMinimumPressDuration:), r1);
    r45 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addGestureRecognizer:), r43);
    r46 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 20);
    r47 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r46);
    ((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur = r47;
    r48 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), 13);
    r50 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur, @selector(setClipsToBounds:), 1);
    r51 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur, @selector(setHidden:), 1);
    r52 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur);
    r53 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillLbl = r53;
    r54 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur, @selector(handleLongPressMedia:));
    r55 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillLbl, @selector(setFont:), r54);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r57 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillLbl, @selector(setTextColor:), r56);
    r58 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillLbl, @selector(setTextAlignment:), 1);
    r59 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillBlur, @selector(contentView));
    r60 = DYMsg(r59, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_pagePillLbl);
    r61 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomePostCell *)(id)DYVal(r1))->_mutePillBtn = r61;
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, @selector(handleLongPressMedia:), v4, v5);
    r63 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mutePillBtn, @selector(setBackgroundColor:), r62);
    r64 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mutePillBtn, @selector(layer));
    r65 = DYMsg(r64, @selector(setCornerRadius:), 13);
    r66 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mutePillBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleMuteTap), 64);
    r67 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_mediaHost, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_mutePillBtn);
    r68 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox = r68;
    r69 = DYMsg(r1, @selector(contentView));
    r70 = DYMsg(r69, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox);
    r71 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine = r71;
    r72 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine);
    r73 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingGrad = r73;
    r74 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingGrad, @selector(setStartPoint:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine);
    r75 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingGrad, @selector(setEndPoint:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine);
    r76 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine, @selector(handleMuteTap), 64, v5);
    r77 = DYMsg(r76, @selector(CGColor));
    r78 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine, @selector(handleMuteTap), 64, v5);
    r79 = DYMsg(r78, @selector(CGColor));
    r80 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine, @selector(handleMuteTap), 64, v5);
    r81 = DYMsg(r80, @selector(CGColor));
    r82 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerBottomLine, @selector(handleMuteTap), 64, v5);
    r83 = DYMsg(r82, @selector(CGColor));
    r84 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 4);
    r85 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingGrad, @selector(setColors:), r84);
    r86 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingMask = r86;
    r87 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r88 = DYMsg(r87, @selector(CGColor));
    r89 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingMask, @selector(setFillColor:), r88);
    r90 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r91 = DYMsg(r90, @selector(CGColor));
    r92 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingMask, @selector(setStrokeColor:), r91);
    r93 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingMask, @selector(setLineWidth:), r91);
    r94 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingGrad, @selector(setMask:), ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingMask);
    r95 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(layer));
    r96 = DYMsg(r95, @selector(addSublayer:), ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarRingGrad);
    r97 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarLiner = r97;
    r98 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarLiner, @selector(layer));
    r99 = DYMsg(r98, @selector(setCornerRadius:), 17.5);
    r100 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarLiner);
    r101 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV = r101;
    r102 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV, @selector(setContentMode:), 2);
    r103 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV, @selector(setClipsToBounds:), 1);
    r104 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r105 = DYMsg(r104, @selector(setCornerRadius:), 16);
    r106 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV, @selector(setUserInteractionEnabled:), 1);
    r107 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAuthorTap));
    r108 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV, @selector(addGestureRecognizer:), r107);
    r109 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_avatarIV);
    r110 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r111 = DYMsg(r110, @selector(setTag:), 0x1e65);
    r112 = DYMsg(r110, @selector(setText:), @"LIVE");
    r113 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"LIVE", @selector(handleAuthorTap));
    r114 = DYMsg(r110, @selector(setFont:), r113);
    r115 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r116 = DYMsg(r110, @selector(setTextColor:), r115);
    r117 = DYMsg(r110, @selector(setTextAlignment:), 1);
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAuthorTap), 64, v5);
    r119 = DYMsg(r110, @selector(setBackgroundColor:), r118);
    r120 = DYMsg(r110, @selector(layer));
    r121 = DYMsg(r120, @selector(setCornerRadius:), 4.5);
    r122 = DYMsg(r110, @selector(layer));
    r123 = DYMsg(r122, @selector(setBorderWidth:), 1);
    r124 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r125 = DYMsg(r124, @selector(CGColor));
    r126 = DYMsg(r110, @selector(layer));
    r127 = DYMsg(r126, @selector(setBorderColor:), r125);
    r128 = DYMsg(r110, @selector(setClipsToBounds:), 1);
    r129 = DYMsg(r110, @selector(setHidden:), 1);
    r130 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), r110);
    r131 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_nameLbl = r131;
    r132 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r110, @selector(handleAuthorTap));
    r133 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_nameLbl, @selector(setFont:), r132);
    r134 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_nameLbl, @selector(setUserInteractionEnabled:), 1);
    r135 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAuthorTap));
    r136 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_nameLbl, @selector(addGestureRecognizer:), r135);
    r137 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_nameLbl);
    r138 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_05_0x5d5498.png */ &kAsset_0x5d5498, 617, ((DIInsHomePostCell *)(id)DYVal(r1))->_nameLbl, @selector(handleAuthorTap));
    r139 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r138);
    ((DIInsHomePostCell *)(id)DYVal(r1))->_verifiedIV = r139;
    r140 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r138, @selector(handleAuthorTap), 64, v5);
    r141 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_verifiedIV, @selector(setTintColor:), r140);
    r142 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_verifiedIV, @selector(setHidden:), 1);
    r143 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_verifiedIV);
    r144 = DYMsg(objc_getClass("DIInsCyclingSubtitleView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_subtitleCycleView = r144;
    r145 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_subtitleCycleView);
    r146 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomePostCell *)(id)DYVal(r1))->_followBtn = r146;
    r147 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleAuthorTap));
    r148 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_followBtn, @selector(titleLabel));
    r149 = DYMsg(r148, @selector(setFont:), r147);
    r150 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_followBtn, @selector(layer));
    r151 = DYMsg(r150, @selector(setCornerRadius:), 8);
    r152 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_followBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleFollowTap), 64);
    r153 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_followBtn);
    r154 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomePostCell *)(id)DYVal(r1))->_headerMoreBtn = r154;
    r155 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_06_0x5d5701.png */ &kAsset_0x5d5701, 185, 0, @selector(handleFollowTap));
    r156 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerMoreBtn, @selector(setImage:forState:), r155, 0);
    r157 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerMoreBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleMoreTap), 64);
    r158 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_headerBox, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_headerMoreBtn);
    r159 = DYMsg(objc_getClass("UIPageControl"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots = r159;
    r160 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots, @selector(setUserInteractionEnabled:), 0);
    r161 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, @selector(handleMoreTap), 64, v5);
    r162 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots, @selector(setCurrentPageIndicatorTintColor:), r161);
    r163 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r161, @selector(handleMoreTap), 64, v5);
    r164 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots, @selector(setPageIndicatorTintColor:), r163);
    r165 = DYCallSDK(CGAffineTransformMakeScale, r163, 185, r163, @selector(handleMoreTap));
    r166 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots, @selector(setTransform:), &local_0x20);
    r167 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots, @selector(setHidden:), 1);
    r168 = DYMsg(r1, @selector(contentView));
    r169 = DYMsg(r168, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_pageDots);
    r170 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_ufiBox = r170;
    r171 = DYMsg(r1, @selector(contentView));
    r172 = DYMsg(r171, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_ufiBox);
    r173 = DYMsg(r1, @selector(makeUFIButton:), @selector(handleLikeTap));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_likeBtn = r173;
    r174 = DYMsg(r1, @selector(makeUFICountLabel));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_likeCntLbl = r174;
    r175 = DYMsg(r1, @selector(makeUFIButton:), @selector(handleCommentTap));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_commentBtn = r175;
    r176 = DYMsg(r1, @selector(makeUFICountLabel));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_commentCntLbl = r176;
    r177 = DYMsg(r1, @selector(makeUFIButton:), @selector(handleRepostTap));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_repostBtn = r177;
    r178 = DYMsg(r1, @selector(makeUFICountLabel));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_repostCntLbl = r178;
    r179 = DYMsg(r1, @selector(makeUFIButton:), @selector(handleShareTap));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_shareBtn = r179;
    r180 = DYMsg(r1, @selector(makeUFICountLabel));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_shareCntLbl = r180;
    r181 = DYMsg(r1, @selector(makeUFIButton:), @selector(handleSaveTap));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_saveBtn = r181;
    r182 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl = r182;
    r183 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl, @selector(setNumberOfLines:), 1);
    r184 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl, @selector(setLineBreakMode:), 4);
    r185 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl, @selector(setUserInteractionEnabled:), 1);
    r186 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCaptionTap:));
    r187 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl, @selector(addGestureRecognizer:), r186);
    r188 = DYMsg(r1, @selector(contentView));
    r189 = DYMsg(r188, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl);
    r190 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomePostCell *)(id)DYVal(r1))->_timeLbl = r190;
    r191 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomePostCell *)(id)DYVal(r1))->_captionLbl, @selector(handleCaptionTap:));
    r192 = DYMsg(((DIInsHomePostCell *)(id)DYVal(r1))->_timeLbl, @selector(setFont:), r191);
    r193 = DYMsg(r1, @selector(contentView));
    r194 = DYMsg(r193, @selector(addSubview:), ((DIInsHomePostCell *)(id)DYVal(r1))->_timeLbl);
    if (stack_chk_guard != UIFontWeightRegular) goto label_0x3fc450;
    return r1;

label_0x3fc450: ;

label_0x3fc42c: ;
    return (id)DYVal();
}

// [0x3fc454..0x3fc4bc]
- (id)makeUFIButton:(SEL)makeUFIButton {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("DIHomeUFIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(imageView));
    r3 = DYMsg(r2, @selector(setContentMode:), 4);
    r4 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, makeUFIButton, 64);
    r5 = DYMsg(self->_ufiBox, @selector(addSubview:), r1);
    return r1;
}

// [0x3fc4bc..0x3fc6b0]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x30, local_0x88;
    DYVal stack_chk_guard, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomePostCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(headerBox));
    r3 = DYMsg(r2, @selector(layer));
    r4 = hook_or_fn_0x3f9404(r3, 0);
    r5 = DYMsg(self, @selector(subtitleCycleView));
    r6 = DYMsg(r5, @selector(stopCycling));
    r7 = DYMsg(self, @selector(mediaHost));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(sublayers));
    r10 = DYMsg(r9, @selector(copy));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x88, 16);
    if (!r11) goto label_0x3fc5ec;

label_0x3fc5a4: ;
    if ((*DYVal(v8)) == DYVal(CGRectZero)) goto label_0x3fc5b4;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x3fc5b4: ;
    r13 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x3fc5d4;
    r15 = DYMsg(v8[0], @selector(removeFromSuperlayer));
    if ((0 + 1) < r11) goto label_0x3fc5a8;
    r16 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x88, 16);
    if (r16) goto label_0x3fc5a4;
    r17 = DYMsg(self, @selector(coverIV));
    r18 = DYMsg(r17, @selector(setImage:), 0);
    r19 = DYMsg(self, @selector(avatarIV));
    r20 = DYMsg(r19, @selector(setImage:), 0);
    r21 = DYMsg(self, @selector(headerBox));
    r22 = DYMsg(r21, @selector(setAlpha:), 1);
    r23 = DYMsg(self, @selector(videoTopGrad));
    r24 = DYMsg(r23, @selector(setOpacity:), 0);
    r25 = DYMsg(self, @selector(mutePillBtn));
    r26 = DYMsg(r25, @selector(setAlpha:), 1);
    r27 = DYMsg(self, @selector(pagePillBlur));
    r28 = DYMsg(r27, @selector(setAlpha:), 1);
    r29 = DYMsg(self, @selector(setAlpha:), 1);
    r30 = DYMsg(self, @selector(setTransform:), &local_0x0);
    if (stack_chk_guard != CGAffineTransformIdentity) goto label_0x3fc6ac;
    return;

label_0x3fc6ac: ;

label_0x3fc5a8: ;
label_0x3fc5d4: ;
label_0x3fc5ec: ;
    return;
}

// [0x3fc6b0..0x3fc728]
- (id)makeUFICountLabel {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2, v3;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r3 = DYMsg(r1, @selector(setFont:), r2);
    r4 = DYMsg(r1, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r5 = DYMsg(r1, @selector(setMinimumScaleFactor:), 1);
    r6 = DYMsg(r1, @selector(setLineBreakMode:), 2);
    r7 = DYMsg(self->_ufiBox, @selector(addSubview:), r1);
    return r1;
}

// [0x3fc728..0x3fd850]
- (void)configureWithItem:(id)item muted:(BOOL)muted {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254;
    DYVal local_0x178, local_0x1f8, local_0x218, local_0x30, local_0x70, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(item));
    r2 = DYMsg(r1, @selector(itemID));
    r3 = DYMsg(item, @selector(itemID));
    r4 = DYMsg(r2, @selector(isEqualToString:), r3);
    r5 = DYMsg(self, @selector(setItem:), item);
    if ((r4 & 1)) goto label_0x3fc87c;
    r6 = DYMsg(self, @selector(mediaHost));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(sublayers));
    r9 = DYMsg(r8, @selector(copy));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (!r10) goto label_0x3fc840;

label_0x3fc7f4: ;

label_0x3fc7f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3fc808;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x3fc808: ;
    r12 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x3fc828;
    r14 = DYMsg(v8[0], @selector(removeFromSuperlayer));
    if ((0 + 1) < r10) goto label_0x3fc7f8;
    r15 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (r15) goto label_0x3fc7f4;
    r16 = DYMsg(self, @selector(coverIV));
    r17 = DYMsg(r16, @selector(setImage:), 0);
    r18 = DYMsg(self, @selector(avatarIV));
    r19 = DYMsg(r18, @selector(setImage:), 0);
    r20 = hook_or_fn_0x3f5004(self, r12, 0, (v29 - 0x100));
    r21 = hook_or_fn_0x401904(item, r12, 0, (v29 - 0x100));
    r22 = hook_or_fn_0x3f5c30(r20, r12, 0, (v29 - 0x100));
    r23 = hook_or_fn_0x3f50fc(r20, r12, 0, (v29 - 0x100));
    r24 = hook_or_fn_0x3f50a0(r20, r12, 0, (v29 - 0x100));
    if (!(r21 & 1)) goto label_0x3fc8ec;
    r25 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3fc8f4;
    r26 = DYMsg(self, @selector(setBackgroundColor:), r22);
    r27 = DYMsg(self, @selector(contentView));
    r28 = DYMsg(r27, @selector(setBackgroundColor:), r22);
    if (!(r20 & 1)) goto label_0x3fc940;
    goto label_0x3fc958;

label_0x3fc940: ;

label_0x3fc958: ;
    r29 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r30 = DYMsg(self, @selector(mediaHost));
    r31 = DYMsg(r30, @selector(setBackgroundColor:), r29);
    r32 = DYMsg(self, @selector(mediaHost));
    r33 = DYMsg(r32, @selector(setHidden:), 0);
    r34 = DYMsg(self, @selector(headerBox));
    r35 = DYMsg(r34, @selector(superview));
    if (!r21) goto label_0x3fca84;
    r36 = DYMsg(self, @selector(mediaHost));
    if (r35 == r36) goto label_0x3fca10;
    r37 = DYMsg(self, @selector(mediaHost));
    r38 = DYMsg(self, @selector(headerBox));
    r39 = DYMsg(r37, @selector(addSubview:), r38);

label_0x3fca10: ;
    r40 = DYMsg(self, @selector(mediaHost));
    r41 = DYMsg(self, @selector(headerBox));
    r42 = DYMsg(r40, @selector(bringSubviewToFront:), r41);
    r43 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r44 = DYMsg(self, @selector(headerBox));
    r45 = DYMsg(r44, @selector(setBackgroundColor:), r43);
    r46 = DYMsg(self, @selector(headerBottomLine));
    r47 = DYMsg(r46, @selector(setHidden:), 1);
    goto label_0x3fcb2c;

label_0x3fca84: ;
    r48 = DYMsg(v0, @selector(contentView));
    if (r44 == r48) goto label_0x3fcad0;
    r49 = DYMsg(self, @selector(contentView));
    r50 = DYMsg(self, @selector(headerBox));
    r51 = DYMsg(r49, @selector(addSubview:), r50);

label_0x3fcad0: ;
    r52 = DYMsg(self, @selector(headerBox));
    r53 = DYMsg(r52, @selector(setBackgroundColor:), r22);
    r54 = DYMsg(self, @selector(headerBottomLine));
    r55 = DYMsg(r54, @selector(setHidden:), 0);
    r56 = hook_or_fn_0x3f5718(r20, 0);
    r57 = DYMsg(self, @selector(headerBottomLine));
    r58 = DYMsg(r57, @selector(setBackgroundColor:), r56);
    r59 = DYMsg(self, @selector(videoTopGrad));
    r60 = DYMsg(r59, @selector(setHidden:), r56);
    r61 = DYMsg(item, @selector(hasActiveStory));
    if ((r61 & 1)) goto label_0x3fcb64;
    r62 = DYMsg(item, @selector(isLiving));
    if (!r62) goto label_0x3fcb70;

label_0x3fcb64: ;
    r63 = hook_or_fn_0x45ee4c();
    goto label_0x3fcb74;

label_0x3fcb70: ;

label_0x3fcb74: ;
    r64 = DYMsg(self, @selector(avatarRingGrad));
    r65 = DYMsg(r64, @selector(setHidden:), r59);
    r66 = DYMsg(self, @selector(avatarLiner));
    r67 = DYMsg(r66, @selector(setHidden:), r59);
    if ((r59 & 1)) goto label_0x3fcdb8;
    r68 = DYMsg(item, @selector(isLiving));
    if (!r68) goto label_0x3fcc84;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r59, v3, v4, v5);
    r70 = DYMsg(r69, @selector(CGColor));
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r59, v3, v4, v5);
    r72 = DYMsg(r71, @selector(CGColor));
    r73 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r59, v3, v4, v5);
    r74 = DYMsg(r73, @selector(CGColor));
    r75 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x218, 3);
    r76 = DYMsg(self, @selector(avatarRingGrad));
    r77 = DYMsg(r76, @selector(setColors:), r75);
    goto label_0x3fcda0;

label_0x3fcc84: ;
    r78 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r79 = DYMsg(r78, @selector(CGColor));
    r80 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r81 = DYMsg(r80, @selector(CGColor));
    r82 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r83 = DYMsg(r82, @selector(CGColor));
    r84 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r85 = DYMsg(r84, @selector(CGColor));
    r86 = DYMsg(r76[0xc48], @selector(arrayWithObjects:count:), &local_0x1f8, 4);
    r87 = DYMsg(self, @selector(avatarRingGrad));
    r88 = DYMsg(r87, @selector(setColors:), r86);

label_0x3fcdb8: ;
    r89 = DYMsg(self, @selector(headerBox));
    r90 = DYMsg(r89, @selector(viewWithTag:), 0x1e65);
    if (!r90) goto label_0x3fce6c;
    r91 = DYMsg(item, @selector(isLiving));
    if (!r91) goto label_0x3fcdf8;
    r92 = hook_or_fn_0x45ee4c(r91, 0x1e65);
    goto label_0x3fcdfc;

label_0x3fcdf8: ;

label_0x3fcdfc: ;
    r93 = DYMsg(r90, @selector(setHidden:), v2);
    if (!r21) goto label_0x3fce20;
    r94 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r95 = DYMsg(r94, @selector(CGColor));
    r96 = DYMsg(r90, @selector(layer));
    r97 = DYMsg(r96, @selector(setBorderColor:), r95);
    if (!r21) goto label_0x3fce48;
    r98 = DYMsg(r90, @selector(isHidden));
    if ((r98 & 1)) goto label_0x3fce6c;
    r99 = DYMsg(self, @selector(headerBox));
    r100 = DYMsg(r99, @selector(bringSubviewToFront:), r90);

label_0x3fce6c: ;
    r101 = DYMsg(self, @selector(headerBox));
    r102 = DYMsg(r101, @selector(layer));
    r103 = DYMsg(self, @selector(avatarRingGrad));
    r104 = DYMsg(r103, @selector(frame));
    r105 = DYMsg(item, @selector(isLiving));
    if (!r105) goto label_0x3fceb8;
    r106 = hook_or_fn_0x45ee4c(r105);
    goto label_0x3fcebc;

label_0x3fceb8: ;

label_0x3fcebc: ;
    r107 = hook_or_fn_0x3f9404(r102);
    if (!r21) goto label_0x3fcef4;
    r108 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));

label_0x3fcef4: ;
    r109 = DYMsg(self, @selector(avatarLiner));
    r110 = DYMsg(r109, @selector(setBackgroundColor:), r108);
    if (!r21) goto label_0x3fcf6c;
    r111 = DYMsg(self, @selector(avatarIV));
    r112 = DYMsg(r111, @selector(layer));
    r113 = DYMsg(r112, @selector(setBorderWidth:), 0.5);
    r114 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r108, v3);
    goto label_0x3fcfdc;

label_0x3fcf6c: ;
    r115 = DYMsg(self, @selector(avatarIV));
    r116 = DYMsg(r115, @selector(layer));
    r117 = DYMsg(r116, @selector(setBorderWidth:), 0.5);
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3fcfdc: ;
    r119 = DYMsg(v0, @selector(CGColor));
    r120 = DYMsg(self, @selector(avatarIV));
    r121 = DYMsg(r120, @selector(layer));
    r122 = DYMsg(r121, @selector(setBorderColor:), r119);
    r123 = DYMsg(item, @selector(authorName));
    r124 = DYMsg(self, @selector(nameLbl));
    r125 = DYMsg(r124, @selector(setText:), r123);
    r126 = DYMsg(self, @selector(nameLbl));
    r127 = DYMsg(r126, @selector(setTextColor:), r23);
    r128 = DYMsg(item, @selector(isVerified));
    r129 = DYMsg(self, @selector(verifiedIV));
    r130 = DYMsg(r129, @selector(setHidden:), r23);
    if (!r21) goto label_0x3fd0a8;
    r131 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3fd0c8;

label_0x3fd0a8: ;
    r132 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r133 = DYMsg(self, @selector(verifiedIV));
    r134 = DYMsg(r133, @selector(setTintColor:), r132);
    r135 = DYMsg(self, @selector(subtitleCycleView));
    r136 = DYMsg(item, @selector(musicText));
    if (!r21) goto label_0x3fd130;
    r137 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r132, v3);
    r138 = DYMsg(r135, @selector(configureWithMusicText:color:), r136, r137);
    if (!r21) goto label_0x3fd140;
    r139 = DYMsg(self, @selector(headerMoreBtn));
    r140 = DYMsg(r139, @selector(setTintColor:), r23);
    r141 = DYMsg(self, @selector(refreshFollowButtonDark:), r20);
    r142 = hook_or_fn_0x3f5774(r20, r20, r137);
    r143 = DYMsg(self, @selector(avatarIV));
    r144 = DYMsg(r143, @selector(setBackgroundColor:), r142);
    r145 = DYMsg(self, @selector(avatarIV));
    r146 = DYMsg(item, @selector(authorAvatarURLs));
    r147 = hook_or_fn_0x3f9028(r145, r146, r142, r137);
    r148 = DYMsg(item, @selector(isAlbum));
    if (!r148) goto label_0x3fd480;
    r149 = DYMsg(item, @selector(albumImageURLGroups));
    r150 = DYMsg(r149, @selector(count));
    if (r150 < 2) goto label_0x3fd480;
    r151 = DYMsg(self, @selector(carouselSV));
    r152 = DYMsg(r151, @selector(subviews));
    r153 = DYMsg(r152, @selector(copy));
    r154 = DYMsg(r153, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x178, 16);
    if (!r154) goto label_0x3fd278;

label_0x3fd244: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3fd254;
    r155 = DYCallSDK(objc_enumerationMutation, r153);

label_0x3fd254: ;
    r156 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r154) goto label_0x3fd248;
    r157 = DYMsg(r153, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x178, 16);
    if (r157) goto label_0x3fd244;

label_0x3fd278: ;
    r158 = DYMsg(self, @selector(coverIV));
    r159 = DYMsg(r158, @selector(setHidden:), 1);
    r160 = DYMsg(self, @selector(carouselSV));
    r161 = DYMsg(r160, @selector(setHidden:), 0);
    r162 = DYMsg(self, @selector(carouselSV));
    r163 = DYMsg(r162, @selector(setContentOffset:), 0);
    r164 = DYMsg(self, @selector(pagePillBlur));
    r165 = DYMsg(r164, @selector(setHidden:), 0);
    r166 = DYMsg(item, @selector(albumImageURLGroups));
    r167 = DYMsg(r166, @selector(count));
    r168 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"1/%lu");
    r169 = DYMsg(self, @selector(pagePillLbl));
    r170 = DYMsg(r169, @selector(setText:), r168);
    r171 = DYMsg(self, @selector(pageDots));
    r172 = DYMsg(r171, @selector(setHidden:), 0);
    r173 = DYMsg(item, @selector(albumImageURLGroups));
    r174 = DYMsg(r173, @selector(count));
    r175 = DYMsg(self, @selector(pageDots));
    r176 = DYMsg(r175, @selector(setNumberOfPages:), ((r174 < 10) ? DYVal(r174 ) : DYVal(10)));
    r177 = DYMsg(self, @selector(pageDots));
    r178 = DYMsg(r177, @selector(setCurrentPage:), 0);
    r179 = DYMsg(item, @selector(musicPlayURLs));
    r180 = DYMsg(r179, @selector(count));
    r181 = DYMsg(self, @selector(mutePillBtn));
    r182 = DYMsg(r181, @selector(setHidden:), (r180 == 0));

label_0x3fd3e8: ;
    r183 = DYMsg(item, @selector(albumImageURLGroups));
    r184 = DYMsg(r183, @selector(count));
    if (0 >= r184) goto label_0x3fd628;
    r185 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    r186 = DYMsg(r185, @selector(setTag:), (0 + 0x1f4));
    r187 = DYMsg(r185, @selector(setContentMode:), 2);
    r188 = DYMsg(r185, @selector(setClipsToBounds:), 1);
    r189 = DYMsg(item, @selector(albumImageURLGroups));
    r190 = DYMsg(r189, @selector(objectAtIndexedSubscript:), 0);
    r191 = hook_or_fn_0x3f9028(r185, r190, 0);
    r192 = DYMsg(self, @selector(carouselSV));
    r193 = DYMsg(r192, @selector(addSubview:), r185);
    goto label_0x3fd3e8;

label_0x3fd480: ;
    r194 = DYMsg(self, @selector(carouselSV));
    r195 = DYMsg(r194, @selector(subviews));
    r196 = DYMsg(r195, @selector(count));
    if (!r196) goto label_0x3fd530;
    r197 = DYMsg(self, @selector(carouselSV));
    r198 = DYMsg(r197, @selector(subviews));
    r199 = DYMsg(r198, @selector(copy));
    r200 = DYMsg(r199, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf8, 16);
    if (!r200) goto label_0x3fd52c;

label_0x3fd4f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3fd508;
    r201 = DYCallSDK(objc_enumerationMutation, r199);

label_0x3fd508: ;
    r202 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r200) goto label_0x3fd4fc;
    r203 = DYMsg(r199, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf8, 16);
    if (r203) goto label_0x3fd4f8;

label_0x3fd530: ;
    r204 = DYMsg(self, @selector(coverIV));
    r205 = DYMsg(r204, @selector(setHidden:), 0);
    r206 = DYMsg(self, @selector(carouselSV));
    r207 = DYMsg(r206, @selector(setHidden:), 1);
    r208 = DYMsg(self, @selector(pagePillBlur));
    r209 = DYMsg(r208, @selector(setHidden:), 1);
    r210 = DYMsg(self, @selector(pageDots));
    r211 = DYMsg(r210, @selector(setHidden:), 1);
    r212 = DYMsg(item, @selector(videoPlayURLs));
    r213 = DYMsg(r212, @selector(count));
    if (!r213) goto label_0x3fd5b8;
    goto label_0x3fd5d4;

label_0x3fd5b8: ;
    r214 = DYMsg(item, @selector(musicPlayURLs));
    r215 = DYMsg(r214, @selector(count));

label_0x3fd5d4: ;
    r216 = DYMsg(self, @selector(mutePillBtn));
    r217 = DYMsg(r216, @selector(setHidden:), (r215 == 0));
    if (r213) goto label_0x3fd5f4;
    r218 = DYMsg(self, @selector(coverIV));
    r219 = DYMsg(item, @selector(coverURLs));
    r220 = hook_or_fn_0x3f9028(r218, r219, (r215 == 0));
    r221 = DYMsg(item, @selector(userMuteOverride));
    if (r221 != 1) goto label_0x3fd640;
    goto label_0x3fd660;
    r222 = DYMsg(item, @selector(userMuteOverride));
    if (r222 == -1) goto label_0x3fd65c;
    r223 = hook_or_fn_0x45e618(r222, r219, 0);
    goto label_0x3fd660;

label_0x3fd65c: ;

label_0x3fd660: ;
    r224 = DYMsg(self, @selector(updateMuteIcon:), v2);
    r225 = DYMsg(self, @selector(refreshUFIDark:), r20);
    r226 = DYMsg(self, @selector(mediaHost));
    r227 = DYMsg(item, @selector(itemID));
    r228 = hook_or_fn_0x44952c(r226, r227, r20);
    r229 = DYMsg(self, @selector(contentView));
    r230 = DYMsg(r229, @selector(bounds));
    r231 = DYCallSDK(CGRectGetWidth, r230, r227, r20);
    if (d0 > 80) goto label_0x3fd6e8;
    r232 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r233 = DYMsg(r232, @selector(bounds));
    goto label_0x3fd704;

label_0x3fd6e8: ;
    r234 = DYMsg(self, @selector(contentView));
    r235 = DYMsg(r234, @selector(bounds));
    r236 = DYCallSDK(CGRectGetWidth, r235);
    r237 = DYMsg(item, @selector(captionText));
    r238 = DYMsg(r237, @selector(length));
    r239 = DYMsg(self, @selector(captionLbl));
    r240 = DYMsg(r239, @selector(setHidden:), (r238 == 0));
    r241 = DYMsg(item, @selector(captionExpanded));
    r242 = DYMsg(self, @selector(captionLbl));
    r243 = DYMsg(r242, @selector(setNumberOfLines:), r237);
    r244 = DYMsg(self, @selector(captionLbl));
    r245 = DYMsg(r244, @selector(setLineBreakMode:), 0);
    r246 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(attributedCaptionForItem:dark:maxWidth:), item, r20, v4);
    r247 = DYMsg(self, @selector(captionLbl));
    r248 = DYMsg(r247, @selector(setAttributedText:), r246);
    r249 = DYMsg(item, @selector(formattedTime));
    r250 = DYMsg(self, @selector(timeLbl));
    r251 = DYMsg(r250, @selector(setText:), ((r249 == 0) ? DYVal(@"" ) : DYVal(r249)));
    r252 = DYMsg(self, @selector(timeLbl));
    r253 = DYMsg(r252, @selector(setTextColor:), r24);
    r254 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != @"") goto label_0x3fd84c;
    return;

label_0x3fd84c: ;

label_0x3fc828: ;
label_0x3fc840: ;
label_0x3fc87c: ;
label_0x3fc8ec: ;
label_0x3fc8f4: ;
label_0x3fcb2c: ;
label_0x3fcda0: ;
label_0x3fce20: ;
label_0x3fce48: ;
label_0x3fd0c8: ;
label_0x3fd130: ;
label_0x3fd140: ;
label_0x3fd248: ;
label_0x3fd4fc: ;
label_0x3fd52c: ;
label_0x3fd5f4: ;
label_0x3fd628: ;
label_0x3fd640: ;
label_0x3fd704: ;
    return;
}

// [0x3fd850..0x3fdacc]
- (void)refreshFollowButtonDark:(BOOL)refreshFollowButtonDark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = DYMsg(self, @selector(item));
    r2 = hook_or_fn_0x401904(r1, v30, refreshFollowButtonDark);
    r3 = DYMsg(self, @selector(item));
    r4 = DYMsg(r3, @selector(isFollowed));
    r5 = DYMsg(self, @selector(followBtn));
    r6 = DYMsg(r5, @selector(setHidden:), 0);
    r7 = DYMsg(self, @selector(followBtn));
    r8 = DYMsg(r7, @selector(setTitle:forState:), ((r4 != 0) ? DYVal(@"已关注" ) : DYVal(@"关注")), 0);
    if (!r2) goto label_0x3fd90c;
    if (!r4) goto label_0x3fd95c;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((r4 != 0) ? DYVal(@"已关注" ) : DYVal(@"关注")), 0);
    goto label_0x3fd974;

label_0x3fd90c: ;
    r10 = DYMsg(self, @selector(followBtn));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderWidth:), 0.0);
    if (!r9) goto label_0x3fda3c;
    goto label_0x3fda54;

label_0x3fd95c: ;
    r13 = DYMsg(v0, @selector(clearColor));

label_0x3fd974: ;
    r14 = DYMsg(self, @selector(followBtn));
    r15 = DYMsg(r14, @selector(setBackgroundColor:), r13);
    r16 = DYMsg(self, @selector(followBtn));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderWidth:), 1.25);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r13, v3);
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(self, @selector(followBtn));
    r22 = DYMsg(r21, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderColor:), r20);
    r24 = DYMsg(self, @selector(followBtn));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3fdab8;

label_0x3fda3c: ;

label_0x3fda54: ;
    r26 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r27 = DYMsg(r25, @selector(followBtn));
    r28 = DYMsg(r27, @selector(setBackgroundColor:), r26);
    if (!(r20 & 1)) goto label_0x3fda98;
    r29 = hook_or_fn_0x3f50a0(r24, r26);
    goto label_0x3fdaa4;

label_0x3fda98: ;
    r30 = hook_or_fn_0x3f50fc();
    r31 = DYMsg(r25, @selector(followBtn));
    r32 = DYMsg(r31, @selector(setTitleColor:forState:), r30, 0);
    return;

label_0x3fdaa4: ;
label_0x3fdab8: ;
    return;
}

// [0x3fdacc..0x3fe3bc]
- (void)refreshUFIDark:(BOOL)refreshUFIDark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, tmp21;
    DYVal local_0x20, local_0x68, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v8;
    r1 = hook_or_fn_0x3f50fc(refreshUFIDark, v30, refreshUFIDark);
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(itemID));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3fdb54;
    r5 = DYMsg(self, @selector(item));
    r6 = DYMsg(r5, @selector(itemID));
    r7 = hook_or_fn_0x444e6c(r6, v30, refreshUFIDark);
    goto label_0x3fdb58;

label_0x3fdb54: ;
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(r8, @selector(isLiked));
    if (!r9) goto label_0x3fdbb0;
    r10 = hook_or_fn_0x45ed8c(r8);
    if (!r10) goto label_0x3fdc08;
    r11 = DYMsg(self, @selector(item));
    r12 = DYMsg(r11, @selector(likedPresetIdx));
    goto label_0x3fdc0c;

label_0x3fdbb0: ;
    r13 = DYMsg(self, @selector(likeBtn));
    r14 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_01_0x5d3f87.png */ &kAsset_0x5d3f87, 0x417);
    r15 = DYMsg(r13, @selector(setImage:forState:), r14, 0);
    r16 = DYMsg(self, @selector(likeBtn));
    r17 = DYMsg(r16, @selector(setTintColor:), r1);
    goto label_0x3fdd98;

label_0x3fdc08: ;

label_0x3fdc0c: ;
    r18 = DYMsg(self, @selector(likeBtn));
    r19 = DYMsg(self, @selector(item));
    r20 = DYMsg(r19, @selector(likedPresetIdx));
    if (g_data_0x88fba0 != -1) goto label_0x3fdc68;
    if (!0) goto label_0x3fdc80;

label_0x3fdc4c: ;
    tmp21 = (((r20 - (9 + (9 << 3))) < 0) ? ((r20 - (9 + (9 << 3))) + 9) : (r20 - (9 + (9 << 3))));
    goto label_0x3fdc84;

label_0x3fdc68: ;
    r22 = DYCallSDK(dispatch_once, 0x88fba0, __global_block_0x40272c);
    if (0) goto label_0x3fdc4c;

label_0x3fdc80: ;

label_0x3fdc84: ;
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"solid_heart_%ld_%.0.0f");
    r24 = DYMsg(g_data_0x88fb98, @selector(objectForKey:), r23);
    if (!r24) goto label_0x3fdcd8;
    goto label_0x3fdd7c;

label_0x3fdcd8: ;
    r25 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r26 = DYMsg(r25, @selector(setOpaque:), 0);
    r27 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r25, v3);
    r28 = DYMsg(r27, @selector(imageWithActions:), &local_0x68);
    r29 = DYMsg(r28, @selector(imageWithRenderingMode:), 1);
    if (!r29) goto label_0x3fdd74;
    r30 = DYMsg(g_data_0x88fb98, @selector(setObject:forKey:), r29, r23);
    r31 = DYMsg(r18, @selector(setImage:forState:), r29, 0);
    r32 = DYMsg(self, @selector(commentBtn));
    r33 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_07_0x5d57ba.png */ &kAsset_0x5d57ba, 802, r29, 0);
    r34 = DYMsg(r32, @selector(setImage:forState:), r33, 0);
    r35 = DYMsg(self, @selector(commentBtn));
    r36 = DYMsg(r35, @selector(setTintColor:), r1);
    r37 = DYMsg(self, @selector(repostBtn));
    if (!0) goto label_0x3fde54;
    if (!DYVal(0x88ed50)[((refreshUFIDark != 0) ? DYVal(0xe60 ) : DYVal(0xe58))]) goto label_0x3fde98;
    goto label_0x3fdf9c;

label_0x3fde54: ;
    r38 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_08_0x5d5adc.png */ &kAsset_0x5d5adc, 636);
    r39 = DYMsg(r37, @selector(setImage:forState:), r38, 0);
    r40 = DYMsg(self, @selector(repostBtn));
    r41 = DYMsg(r40, @selector(setTintColor:), r1);
    goto label_0x3fdfb0;
    if (!(refreshUFIDark & 1)) goto label_0x3fdec4;
    r42 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3fdef0;

label_0x3fdec4: ;
    r43 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3fdef0: ;
    r44 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r45 = DYMsg(r44, @selector(setOpaque:), 0);
    r46 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r44, v3);
    r47 = DYMsg(r46, @selector(imageWithActions:), &local_0x68);
    r48 = DYMsg(r47, @selector(imageWithRenderingMode:), 1);
    *v8 = r48;
    r49 = DYMsg(r40, @selector(setImage:forState:), r48, 0);
    r50 = DYMsg(self, @selector(shareBtn));
    r51 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_09_0x5d5d58.png */ &kAsset_0x5d5d58, 963, r48, 0);
    r52 = DYMsg(r50, @selector(setImage:forState:), r51, 0);
    r53 = DYMsg(self, @selector(shareBtn));
    r54 = DYMsg(r53, @selector(setTintColor:), r1);
    r55 = DYMsg(self, @selector(item));
    r56 = DYMsg(r55, @selector(isCollected));
    r57 = DYMsg(self, @selector(saveBtn));
    if (!r56) goto label_0x3fe06c;
    if (!DYVal(0x88ed50)[((refreshUFIDark != 0) ? DYVal(0xe70 ) : DYVal(0xe68))]) goto label_0x3fe0b0;
    goto label_0x3fe198;

label_0x3fe06c: ;
    r58 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_10_0x5d611b.png */ &kAsset_0x5d611b, 596);
    r59 = DYMsg(r57, @selector(setImage:forState:), r58, 0);
    r60 = DYMsg(self, @selector(saveBtn));
    r61 = DYMsg(r60, @selector(setTintColor:), r1);
    goto label_0x3fe1a8;
    if (!(refreshUFIDark & 1)) goto label_0x3fe0d8;
    r62 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3fe104;

label_0x3fe0d8: ;
    r63 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r64 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r65 = DYMsg(r64, @selector(setOpaque:), 0);
    r66 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r64, v3);
    r67 = DYMsg(r66, @selector(imageWithActions:), &local_0x68);
    r68 = DYMsg(r67, @selector(imageWithRenderingMode:), 1);
    g_data_0x88fbb8 = r68;
    r69 = DYMsg(r60, @selector(setImage:forState:), r68, 0);
    r70 = hook_or_fn_0x45ee1c(r60, r68, 0);
    if (!r70) goto label_0x3fe1d8;
    r71 = DYMsg(self, @selector(item));
    r72 = DYMsg(r71, @selector(repostCount));
    goto label_0x3fe1dc;

label_0x3fe1d8: ;

label_0x3fe1dc: ;
    r73 = DYMsg(self, @selector(item));
    r74 = DYMsg(r73, @selector(diggCount));
    r75 = hook_or_fn_0x3f5154(r74);
    r76 = DYMsg(self, @selector(likeCntLbl));
    r77 = DYMsg(r76, @selector(setText:), r75);
    r78 = DYMsg(self, @selector(item));
    r79 = DYMsg(r78, @selector(commentCount));
    r80 = hook_or_fn_0x3f5154(r79, r75);
    r81 = DYMsg(self, @selector(commentCntLbl));
    r82 = DYMsg(r81, @selector(setText:), r80);
    r83 = hook_or_fn_0x3f5154(0, r80);
    r84 = DYMsg(self, @selector(repostCntLbl));
    r85 = DYMsg(r84, @selector(setText:), r83);
    r86 = DYMsg(self, @selector(item));
    r87 = DYMsg(r86, @selector(shareCount));
    r88 = hook_or_fn_0x3f5154(r87, r83);
    r89 = DYMsg(self, @selector(shareCntLbl));
    r90 = DYMsg(r89, @selector(setText:), r88);
    r91 = DYMsg(self, @selector(likeCntLbl));
    r92 = DYMsg(self, @selector(commentCntLbl));
    r93 = DYMsg(self, @selector(repostCntLbl));
    r94 = DYMsg(self, @selector(shareCntLbl));
    r95 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 4);
    r96 = DYMsg(r95, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xc0, 16);
    if (!r96) goto label_0x3fe3a0;

label_0x3fe36c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3fe37c;
    r97 = DYCallSDK(objc_enumerationMutation, r95);

label_0x3fe37c: ;
    r98 = DYMsg(v8[0], @selector(setTextColor:), r1);
    if ((0 + 1) < r96) goto label_0x3fe370;
    r99 = DYMsg(r95, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xc0, 16);
    if (r99) goto label_0x3fe36c;
    if (stack_chk_guard != v8) goto label_0x3fe3b8;
    return;

label_0x3fe3b8: ;

label_0x3fdb58: ;
label_0x3fdd74: ;
label_0x3fdd7c: ;
label_0x3fdd98: ;
label_0x3fde98: ;
label_0x3fdf9c: ;
label_0x3fdfb0: ;
label_0x3fe0b0: ;
label_0x3fe104: ;
label_0x3fe198: ;
label_0x3fe1a8: ;
label_0x3fe370: ;
label_0x3fe3a0: ;
    return;
}

// [0x3fe3bc..0x3fe448]
- (void)syncRepostStateAndBubble {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3fe440;
    r2 = DYMsg(self, @selector(mediaHost));
    r3 = DYMsg(self, @selector(item));
    r4 = DYMsg(r3, @selector(itemID));
    r5 = hook_or_fn_0x44952c(r2, r4);
    r6 = hook_or_fn_0x3f5004(self, r4);
    r7 = DYMsg(self, @selector(refreshUFIDark:), r6);
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x3fe440: ;
    return;
}

// [0x3fe448..0x3fe52c]
- (void)updateMuteIcon:(BOOL)updateMuteIcon {
    DYVal r1, r2, r3, r4, r5, r6;
    if (g_data_0x88fa70) goto label_0x3fe4a8;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = hook_or_fn_0x41bddc(1, r1, updateMuteIcon);
    g_data_0x88fa70 = r2;

label_0x3fe4a8: ;
    if (g_data_0x88fa78) goto label_0x3fe4ec;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r4 = hook_or_fn_0x41bddc(0, r3);
    g_data_0x88fa78 = r4;

label_0x3fe4ec: ;
    r5 = DYMsg(self, @selector(mutePillBtn));
    r6 = DYMsg(r5, @selector(setImage:forState:), DYVal(0x88ed50)[((updateMuteIcon != 0) ? DYVal(0xd20 ) : DYVal(0xd28))], 0);
    return;
}

// [0x3fe52c..0x3ff010]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x20, local_0x40;
    DYVal stack_chk_guard, v2, v3;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomePostCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    if (d8 > 80) goto label_0x3fefe8;
    r5 = DYMsg(self, @selector(item));
    if (!r5) goto label_0x3fefe8;
    r6 = DYMsg(self, @selector(item));
    r7 = hook_or_fn_0x401904(r6, @selector(layoutSubviews));
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(mediaHeightForItem:width:), r8, v3);
    r10 = DYMsg(self, @selector(mediaHost));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r12 = DYMsg(self, @selector(mediaHost));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYMsg(self, @selector(coverIV));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r16 = DYMsg(self, @selector(mediaHost));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYMsg(self, @selector(carouselSV));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r20 = DYMsg(self, @selector(carouselSV));
    r21 = DYMsg(r20, @selector(isHidden));
    if (!(r21 & 1)) goto label_0x3fedec;
    r22 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r23 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r24 = DYMsg(self, @selector(videoTopGrad));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r26 = DYMsg(self, @selector(avatarRingGrad));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(7, 7.2, 39.6, d3));
    r28 = DYMsg(self, @selector(avatarRingGrad));
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYMsg(self, @selector(avatarRingMask));
    r31 = DYMsg(r30, @selector(setFrame:), CGRectMake(7, 7.2, 39.6, d3));
    r32 = DYMsg(self, @selector(avatarRingGrad));
    r33 = DYMsg(r32, @selector(isHidden));
    if ((r33 & 1)) goto label_0x3fe7d8;
    r34 = DYMsg(self, @selector(avatarRingMask));
    r35 = DYMsg(r34, @selector(path));
    if (r35) goto label_0x3fe7dc;
    r36 = DYMsg(self, @selector(avatarRingGrad));
    r37 = DYMsg(r36, @selector(bounds));
    r38 = DYCallSDK(CGRectInset, r37, @selector(layoutSubviews), 1);
    r39 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r40 = DYMsg(r39, @selector(CGPath));
    r41 = DYMsg(self, @selector(avatarRingMask));
    r42 = DYMsg(r41, @selector(setPath:), r40);

label_0x3fe7dc: ;
    r43 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r44 = DYMsg(self, @selector(headerBox));
    r45 = DYMsg(r44, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 54));
    r46 = DYMsg(self, @selector(headerBottomLine));
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(0.0, 53.67, d2, 0.33));
    r48 = DYMsg(self, @selector(avatarLiner));
    r49 = DYMsg(r48, @selector(setFrame:), CGRectMake(9.3, 9.5, 35, 0.33));
    r50 = DYMsg(self, @selector(avatarIV));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake(10.67, 11, 32, 0.33));
    r52 = DYMsg(self, @selector(headerBox));
    r53 = DYMsg(r52, @selector(viewWithTag:), 0x1e65);
    if (!r53) goto label_0x3fe8e0;
    r54 = DYMsg(r53, @selector(setFrame:), CGRectMake(14.5, 37.5, 24.5, 11));
    r55 = DYMsg(self, @selector(headerMoreBtn));
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(-44, 0.0, 44, 54));
    r57 = DYMsg(self, @selector(item));
    r58 = DYMsg(r57, @selector(isFollowed));
    r59 = DYMsg(self, @selector(followBtn));
    r60 = DYMsg(r59, @selector(setFrame:), CGRectMake(((d8 + -44) - d11), 11, 44, 32));
    r61 = DYMsg(self, @selector(followBtn));
    r62 = DYMsg(r61, @selector(frame));
    r63 = DYCallSDK(CGRectGetMinX, r62, 0x1e65);
    r64 = DYMsg(self, @selector(nameLbl));
    r65 = DYMsg(r64, @selector(sizeThatFits:), 0x1e65);
    r66 = DYMsg(self, @selector(verifiedIV));
    r67 = DYMsg(r66, @selector(isHidden));
    r68 = DYMsg(self, @selector(nameLbl));
    r69 = DYMsg(r68, @selector(setFrame:), CGRectMake(16, 11, 44, 18));
    r70 = DYMsg(self, @selector(nameLbl));
    r71 = DYMsg(r70, @selector(frame));
    r72 = DYCallSDK(CGRectGetMaxX, r71, 0x1e65);
    r73 = DYMsg(self, @selector(verifiedIV));
    r74 = DYMsg(r73, @selector(setFrame:), CGRectMake(16, 14, 12, 12));
    r75 = DYMsg(self, @selector(subtitleCycleView));
    r76 = DYMsg(r75, @selector(setFrame:), CGRectMake(16, 29, 12, 16));
    r77 = DYMsg(self, @selector(pagePillBlur));
    r78 = DYMsg(r77, @selector(setFrame:), CGRectMake(-48, 14, 34, 26));
    r79 = DYMsg(self, @selector(pagePillBlur));
    r80 = DYMsg(r79, @selector(bounds));
    r81 = DYMsg(self, @selector(pagePillLbl));
    r82 = DYMsg(r81, @selector(setFrame:), CGRectMake(-48, 14, 34, 26));
    r83 = DYMsg(self, @selector(mutePillBtn));
    r84 = DYMsg(r83, @selector(setFrame:), CGRectMake(-40, 14, 26, 26));
    r85 = DYMsg(self, @selector(mediaHost));
    r86 = DYMsg(r85, @selector(frame));
    r87 = DYCallSDK(CGRectGetMaxY, r86, 0x1e65);
    r88 = DYMsg(self, @selector(pageDots));
    r89 = DYMsg(r88, @selector(isHidden));
    if ((r89 & 1)) goto label_0x3feb98;
    r90 = DYMsg(self, @selector(pageDots));
    r91 = DYMsg(r90, @selector(setFrame:), CGRectMake(0.0, 14, 26, 18));

label_0x3feb98: ;
    r92 = DYMsg(self, @selector(ufiBox));
    r93 = DYMsg(r92, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r94 = DYMsg(self, @selector(likeBtn));
    r95 = DYMsg(self, @selector(commentBtn));
    r96 = DYMsg(self, @selector(repostBtn));
    r97 = DYMsg(self, @selector(shareBtn));
    r98 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 4);
    r99 = DYMsg(self, @selector(likeCntLbl));
    r100 = DYMsg(self, @selector(commentCntLbl));
    r101 = DYMsg(self, @selector(repostCntLbl));
    r102 = DYMsg(self, @selector(shareCntLbl));
    r103 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 4);
    r104 = DYMsg(r98, @selector(count));
    if (0 >= r104) goto label_0x3fed94;
    r105 = DYMsg(r98, @selector(objectAtIndexedSubscript:), 0);
    r106 = DYMsg(r103, @selector(objectAtIndexedSubscript:), 0);
    r107 = DYMsg(r105, @selector(setFrame:), CGRectMake(0.0, 0.0, 40, d3));
    r108 = DYMsg(r106, @selector(text));
    r109 = DYMsg(r108, @selector(length));
    if (!r109) goto label_0x3fed78;
    r110 = DYMsg(r106, @selector(sizeThatFits:), 0);
    r111 = DYMsg(r106, @selector(setHidden:), 0);
    r112 = DYMsg(r106, @selector(setFrame:), CGRectMake(96, 15, 40, 18));
    goto label_0x3fed80;
    r113 = DYMsg(r106, @selector(setHidden:), 1);

label_0x3fed80: ;
    goto label_0x3fecd8;

label_0x3fed94: ;
    r114 = DYMsg(self, @selector(saveBtn));
    r115 = DYMsg(r114, @selector(setFrame:), CGRectMake(d0, 0.0, 40, d3));
    r116 = DYMsg(self, @selector(captionLbl));
    r117 = DYMsg(r116, @selector(isHidden));
    if (!r117) goto label_0x3fee98;
    goto label_0x3fef1c;

label_0x3fedec: ;
    r118 = DYMsg(self, @selector(item));
    r119 = DYMsg(r118, @selector(albumImageURLGroups));
    r120 = DYMsg(r119, @selector(count));
    r121 = DYMsg(self, @selector(carouselSV));
    r122 = DYMsg(r121, @selector(setContentSize:), v2);
    if (!r120) goto label_0x3fe6a4;

label_0x3fee48: ;
    r123 = DYMsg(self, @selector(carouselSV));
    r124 = DYMsg(r123, @selector(viewWithTag:), (0 + 0x1f4));
    r125 = DYMsg(r124, @selector(setFrame:), CGRectMake(d0, 0.0, d2, d3));
    if ((r120 - 1)) goto label_0x3fee48;
    goto label_0x3fe6a4;

label_0x3fee98: ;
    r126 = DYMsg(self, @selector(item));
    r127 = DYMsg(r126, @selector(captionText));
    r128 = DYMsg(r127, @selector(length));
    if (!r128) goto label_0x3fef1c;
    r129 = DYMsg(self, @selector(item));
    r130 = DYMsg(r129, @selector(captionExpanded));
    if (!(r130 & 1)) goto label_0x3fef70;
    r131 = DYMsg(self, @selector(captionLbl));
    r132 = DYMsg(r131, @selector(sizeThatFits:), v2);
    goto label_0x3fef78;
    r133 = DYMsg(self, @selector(captionLbl));
    r134 = DYMsg(r133, @selector(setFrame:), CGRectMake(20, 1.79769e+308, d2, d3));
    r135 = DYMsg(self, @selector(timeLbl));
    r136 = DYMsg(r135, @selector(setFrame:), CGRectMake(12, 1.79769e+308, d2, 17));
    goto label_0x3fefd8;
    r137 = DYMsg(self, @selector(captionLbl));
    r138 = DYMsg(r137, @selector(setFrame:), CGRectMake(12, 1.79769e+308, d2, 17));
    r139 = DYMsg(self, @selector(captionLbl));
    r140 = DYMsg(r139, @selector(frame));
    r141 = DYCallSDK(CGRectGetMaxY, r140);
    r142 = DYMsg(self, @selector(timeLbl));
    r143 = DYMsg(r142, @selector(setFrame:), CGRectMake(12, 4, d2, 17));

label_0x3fefe8: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x3ff00c;
    return;

label_0x3ff00c: ;

label_0x3fe6a4: ;
label_0x3fe7d8: ;
label_0x3fe8e0: ;
label_0x3fecd8: ;
label_0x3fed78: ;
label_0x3fef1c: ;
label_0x3fef70: ;
label_0x3fef78: ;
label_0x3fefd8: ;
    return;
}

// [0x3ff010..0x3ff188]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = DYMsg(self, @selector(carouselSV));
    if (scrollViewDidScroll != r1) goto label_0x3ff178;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(albumImageURLGroups));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x3ff17c;
    r5 = DYMsg(self, @selector(item));
    r6 = DYMsg(r5, @selector(albumImageURLGroups));
    r7 = DYMsg(r6, @selector(count));
    r8 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r9 = DYMsg(scrollViewDidScroll, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, v30, scrollViewDidScroll);
    r11 = DYMsg(self, @selector(pageDots));
    r12 = DYMsg(r11, @selector(numberOfPages));
    r13 = DYMsg(self, @selector(pageDots));
    r14 = DYMsg(r13, @selector(setCurrentPage:), (((r7 - 1) < (r12 - 1)) ? (r7 - 1) : (r12 - 1)));
    r15 = DYMsg(self, @selector(item));
    r16 = DYMsg(r15, @selector(albumImageURLGroups));
    r17 = DYMsg(r16, @selector(count));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld/%lu");
    r19 = DYMsg(self, @selector(pagePillLbl));
    r20 = DYMsg(r19, @selector(setText:), r18);

label_0x3ff17c: ;
    return;

label_0x3ff178: ;
    return;
}

// [0x3ff188..0x3ff218]
- (void)handleAuthorTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff210;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(authorUID));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(r4, @selector(authorSecUID));
    r6 = hook_or_fn_0x3fac0c(r3, r5);
    return;

label_0x3ff210: ;
    return;
}

// [0x3ff218..0x3ff2c8] // Keys: DYInsConfirmFollow
- (void)handleFollowTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff2ac;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isFollowed));
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r3 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x0);

label_0x3ff2ac: ;
    return;
    goto label_0x3ff2c0;
    r5 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x3ff2c0: ;
    return;
}

// [0x3ff2c8..0x3ff374]
- (void)handleMoreTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff36c;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(item));
    r5 = hook_or_fn_0x401a5c(r4, 0);
    if ((r5 & 1)) goto label_0x3ff360;
    r6 = DYMsg(self, @selector(onMoreMenu));
    if (!r6) goto label_0x3ff36c;
    r7 = DYMsg(self, @selector(onMoreMenu));
    r8 = DYMsg(self, @selector(item));
    (r7[0x10])(r7, r8, 0);
    return;

label_0x3ff360: ;
    return;

label_0x3ff36c: ;
    return;
}

// [0x3ff374..0x3ff408]
- (void)handleMuteTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff400;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(onMuteToggle));
    if (!r4) goto label_0x3ff400;
    r5 = DYMsg(self, @selector(onMuteToggle));
    r6 = DYMsg(self, @selector(item));
    (r5[0x10])(r5, r6, self);
    return;
    return;

label_0x3ff400: ;
    return;
}

// [0x3ff408..0x3ff5ac]
- (void)handleLongPressMedia:(id)handleLongPressMedia {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff5a0;
    r2 = hook_or_fn_0x45c7b8(r1, handleLongPressMedia);
    if (!r2) goto label_0x3ff5a0;
    r3 = DYMsg(handleLongPressMedia, @selector(state));
    if (r3 != 1) goto label_0x3ff508;
    r4 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r5 = DYMsg(r4, @selector(impactOccurred));
    r6 = DYMsg(self, @selector(onLongPressHold));
    if (!r6) goto label_0x3ff4ac;
    r7 = DYMsg(self, @selector(onLongPressHold));
    r8 = DYMsg(self, @selector(item));
    (r7[0x10])(r7, r8, 1);
    return;

label_0x3ff4ac: ;
    r9 = DYMsg(self, @selector(item));
    r10 = hook_or_fn_0x401904(r9);
    goto label_0x3ff59c;
    r11 = DYMsg(handleLongPressMedia, @selector(state));
    if (r11 == 3) goto label_0x3ff52c;
    r12 = DYMsg(handleLongPressMedia, @selector(state));
    if (r12 == 4) goto label_0x3ff52c;
    r13 = DYMsg(handleLongPressMedia, @selector(state));
    if (r13 != 5) goto label_0x3ff5a0;

label_0x3ff52c: ;
    r14 = DYMsg(self, @selector(onLongPressHold));
    if (!r14) goto label_0x3ff578;
    r15 = DYMsg(self, @selector(onLongPressHold));
    r16 = DYMsg(self, @selector(item));
    (r15[0x10])(r15, r16, 0);
    return;
    r17 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;

label_0x3ff508: ;
label_0x3ff578: ;
label_0x3ff59c: ;
label_0x3ff5a0: ;
    return;
}

// [0x3ff5ac..0x3ff630]
- (void)handleSingleTapMedia {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onOpenVideo));
    if (!r1) goto label_0x3ff628;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x3ff628;
    r3 = DYMsg(self, @selector(onOpenVideo));
    r4 = DYMsg(self, @selector(item));
    (r3[0x10])(r3, r4, self);
    return;
    return;

label_0x3ff628: ;
    return;
}

// [0x3ff630..0x3ff7a4]
- (void)handleDoubleTapMedia:(id)handleDoubleTapMedia {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff784;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(window));
    if (!r4) goto label_0x3ff6a8;
    r5 = DYMsg(self, @selector(window));
    r6 = DYMsg(handleDoubleTapMedia, @selector(locationInView:), r5);
    goto label_0x3ff6ac;
    r7 = DYMsg(self, @selector(item));
    r8 = DYMsg(r7, @selector(isLiked));
    if ((r8 & 1)) goto label_0x3ff720;
    r9 = DYMsg(self, @selector(item));
    r10 = DYMsg(r9, @selector(setIsLiked:), 1);
    r11 = DYMsg(self, @selector(item));
    r12 = DYMsg(r11, @selector(diggCount));
    r13 = DYMsg(r11, @selector(setDiggCount:), (r12 + 1));
    r14 = DYMsg(self, @selector(item));
    r15 = hook_or_fn_0x4014f0(r14, 1, (r12 + 1));
    *&local_0x28 = /* weak */ self;
    r16 = DYMsg(self, @selector(likeBtn));
    r17 = DYMsg(r16, @selector(imageView));
    r18 = hook_or_fn_0x421dc0(r17, &local_0x0, (r12 + 1));
    return;
    goto label_0x3ff79c;
    r19 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x0, (r12 + 1));

label_0x3ff6a8: ;
label_0x3ff6ac: ;
label_0x3ff720: ;
label_0x3ff784: ;
label_0x3ff79c: ;
    return;
}

// [0x3ff7a4..0x3ff854] // Keys: DYInsConfirmLike
- (void)handleLikeTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ff838;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isLiked));
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r3 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x0);

label_0x3ff838: ;
    return;
    goto label_0x3ff84c;
    r5 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x3ff84c: ;
    return;
}

// [0x3ff854..0x3ff8e8]
- (void)handleCommentTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(onCommentTap));
    if (!r1) goto label_0x3ff8e0;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x3ff8e0;
    r3 = DYMsg(self, @selector(onCommentTap));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(self, @selector(commentBtn));
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x3ff8e0: ;
    return;
}

// [0x3ff8e8..0x3ff97c]
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(onShareTap));
    if (!r1) goto label_0x3ff974;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x3ff974;
    r3 = DYMsg(self, @selector(onShareTap));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(self, @selector(shareBtn));
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x3ff974: ;
    return;
}

// [0x3ff97c..0x3ffaa8]
- (void)handleRepostTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v29, v30;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ffa8c;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(itemID));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3ffa8c;
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r6 = DYMsg(r5, @selector(impactOccurred));
    r7 = hook_or_fn_0x45ede0(r5, v30, 0);
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(r8, @selector(itemID));
    r10 = hook_or_fn_0x444e6c(r9, v30, 0);
    *(v29 - 0x38) = /* weak */ self;
    r11 = DYMsg(self, @selector(repostBtn));
    r12 = hook_or_fn_0x400fec(r11, r10, &local_0x8);

label_0x3ffa8c: ;
    return;
    goto label_0x3ffaa0;
    r13 = __Unwind_Resume((&local_0x8 + 0x28));

label_0x3ffaa0: ;
    return;
}

// [0x3ffaa8..0x3ffb54] // Keys: DYInsConfirmFavorite
- (void)handleSaveTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ffb38;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isCollected));
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((r3 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏？")), &local_0x0);

label_0x3ffb38: ;
    return;
    goto label_0x3ffb4c;
    r5 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x3ffb4c: ;
    return;
}

// [0x3ffb54..0x3ffe44]
- (void)handleCaptionTap:(id)handleCaptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal v0, v2, v4;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x3ffe38;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(captionText));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3ffe38;
    r5 = DYMsg(self, @selector(item));
    r6 = DYMsg(r5, @selector(captionExpanded));
    r7 = DYMsg(self, @selector(item));
    if (!(r6 & 1)) goto label_0x3ffbf8;
    r8 = DYMsg(r7, @selector(captionText));
    r9 = DYMsg(r8, @selector(length));
    goto label_0x3ffc00;

label_0x3ffbf8: ;
    r10 = DYMsg(v0, @selector(collapsedVisibleLen));
    r11 = DYMsg(self, @selector(captionLbl));
    r12 = DYMsg(self, @selector(captionLbl));
    r13 = DYMsg(handleCaptionTap, @selector(locationInView:), r12);
    r14 = DYMsg(self, @selector(item));
    r15 = DYMsg(r14, @selector(textLinks));
    r16 = hook_or_fn_0x4006b0(r11, r15, r10);
    if (!r16) goto label_0x3ffc8c;
    r17 = hook_or_fn_0x4008dc(r16, r15, r10);
    goto label_0x3ffe34;

label_0x3ffc8c: ;
    r18 = DYMsg(self, @selector(item));
    r19 = DYMsg(r18, @selector(captionExpanded));
    if (!r19) goto label_0x3ffcac;
    goto label_0x3ffcd0;

label_0x3ffcac: ;
    r20 = DYMsg(self, @selector(item));
    r21 = DYMsg(r20, @selector(captionTruncated));
    if (!r21) goto label_0x3ffe34;

label_0x3ffcd0: ;
    r22 = DYMsg(self, @selector(item));
    r23 = DYMsg(r22, @selector(captionExpanded));
    r24 = DYMsg(self, @selector(item));
    r25 = DYMsg(r24, @selector(setCaptionExpanded:), v2);
    r26 = DYMsg(self, @selector(superview));
    if (!r26) goto label_0x3ffd48;

label_0x3ffd1c: ;
    r27 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27);
    if ((r28 & 1)) goto label_0x3ffd48;
    r29 = DYMsg(r26, @selector(superview));
    if (r29) goto label_0x3ffd1c;

label_0x3ffd48: ;
    r30 = DYMsg(self, @selector(contentView));
    r31 = DYMsg(r30, @selector(bounds));
    r32 = DYCallSDK(CGRectGetWidth, r31);
    r33 = DYMsg(self, @selector(item));
    r34 = DYMsg(r33, @selector(captionExpanded));
    r35 = DYMsg(self, @selector(captionLbl));
    r36 = DYMsg(r35, @selector(setNumberOfLines:), r24);
    r37 = DYMsg(self, @selector(item));
    r38 = hook_or_fn_0x3f5004(self, r24);
    r39 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(attributedCaptionForItem:dark:maxWidth:), r37, r38, v4);
    r40 = DYMsg(self, @selector(captionLbl));
    r41 = DYMsg(r40, @selector(setAttributedText:), r39);
    r42 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r29, r42, r39, r38);
    if (!(r43 & 1)) goto label_0x3ffe30;
    r44 = DYMsg(r29, @selector(beginUpdates));
    r45 = DYMsg(self, @selector(setNeedsLayout));
    r46 = DYMsg(r29, @selector(endUpdates));

label_0x3ffe38: ;
    return;

label_0x3ffc00: ;
label_0x3ffe30: ;
label_0x3ffe34: ;
    return;
}

// [0x3ffe44..0x3ffe50]
- (id)item {
    return self->_item;
}

// [0x3ffe50..0x3ffe7c]
- (void)setItem:(id)item {
    self->_item = item;
    return;
}

// [0x3ffe7c..0x3ffe88]
- (id)headerBox {
    return self->_headerBox;
}

// [0x3ffe88..0x3ffeb4]
- (void)setHeaderBox:(id)headerBox {
    self->_headerBox = headerBox;
    return;
}

// [0x3ffeb4..0x3ffec0]
- (id)headerBottomLine {
    return self->_headerBottomLine;
}

// [0x3ffec0..0x3ffeec]
- (void)setHeaderBottomLine:(id)headerBottomLine {
    self->_headerBottomLine = headerBottomLine;
    return;
}

// [0x3ffeec..0x3ffef8]
- (id)avatarRingGrad {
    return self->_avatarRingGrad;
}

// [0x3ffef8..0x3fff24]
- (void)setAvatarRingGrad:(id)avatarRingGrad {
    self->_avatarRingGrad = avatarRingGrad;
    return;
}

// [0x3fff24..0x3fff30]
- (id)avatarRingMask {
    return self->_avatarRingMask;
}

// [0x3fff30..0x3fff5c]
- (void)setAvatarRingMask:(id)avatarRingMask {
    self->_avatarRingMask = avatarRingMask;
    return;
}

// [0x3fff5c..0x3fff68]
- (id)avatarLiner {
    return self->_avatarLiner;
}

// [0x3fff68..0x3fff94]
- (void)setAvatarLiner:(id)avatarLiner {
    self->_avatarLiner = avatarLiner;
    return;
}

// [0x3fff94..0x3fffa0]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x3fffa0..0x3fffcc]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x3fffcc..0x3fffd8]
- (id)nameLbl {
    return self->_nameLbl;
}

// [0x3fffd8..0x400004]
- (void)setNameLbl:(id)nameLbl {
    self->_nameLbl = nameLbl;
    return;
}

// [0x400004..0x400010]
- (id)verifiedIV {
    return self->_verifiedIV;
}

// [0x400010..0x40003c]
- (void)setVerifiedIV:(id)verifiedIV {
    self->_verifiedIV = verifiedIV;
    return;
}

// [0x40003c..0x400048]
- (id)subtitleCycleView {
    return self->_subtitleCycleView;
}

// [0x400048..0x400074]
- (void)setSubtitleCycleView:(id)subtitleCycleView {
    self->_subtitleCycleView = subtitleCycleView;
    return;
}

// [0x400074..0x400080]
- (id)followBtn {
    return self->_followBtn;
}

// [0x400080..0x4000ac]
- (void)setFollowBtn:(id)followBtn {
    self->_followBtn = followBtn;
    return;
}

// [0x4000ac..0x4000b8]
- (id)headerMoreBtn {
    return self->_headerMoreBtn;
}

// [0x4000b8..0x4000e4]
- (void)setHeaderMoreBtn:(id)headerMoreBtn {
    self->_headerMoreBtn = headerMoreBtn;
    return;
}

// [0x4000e4..0x4000f0]
- (id)mediaHost {
    return self->_mediaHost;
}

// [0x4000f0..0x40011c]
- (void)setMediaHost:(id)mediaHost {
    self->_mediaHost = mediaHost;
    return;
}

// [0x40011c..0x400128]
- (id)coverIV {
    return self->_coverIV;
}

// [0x400128..0x400154]
- (void)setCoverIV:(id)coverIV {
    self->_coverIV = coverIV;
    return;
}

// [0x400154..0x400160]
- (id)carouselSV {
    return self->_carouselSV;
}

// [0x400160..0x40018c]
- (void)setCarouselSV:(id)carouselSV {
    self->_carouselSV = carouselSV;
    return;
}

// [0x40018c..0x400198]
- (id)videoTopGrad {
    return self->_videoTopGrad;
}

// [0x400198..0x4001c4]
- (void)setVideoTopGrad:(id)videoTopGrad {
    self->_videoTopGrad = videoTopGrad;
    return;
}

// [0x4001c4..0x4001d0]
- (id)pagePillBlur {
    return self->_pagePillBlur;
}

// [0x4001d0..0x4001fc]
- (void)setPagePillBlur:(id)pagePillBlur {
    self->_pagePillBlur = pagePillBlur;
    return;
}

// [0x4001fc..0x400208]
- (id)pagePillLbl {
    return self->_pagePillLbl;
}

// [0x400208..0x400234]
- (void)setPagePillLbl:(id)pagePillLbl {
    self->_pagePillLbl = pagePillLbl;
    return;
}

// [0x400234..0x400240]
- (id)mutePillBtn {
    return self->_mutePillBtn;
}

// [0x400240..0x40026c]
- (void)setMutePillBtn:(id)mutePillBtn {
    self->_mutePillBtn = mutePillBtn;
    return;
}

// [0x40026c..0x400278]
- (id)pageDots {
    return self->_pageDots;
}

// [0x400278..0x4002a4]
- (void)setPageDots:(id)pageDots {
    self->_pageDots = pageDots;
    return;
}

// [0x4002a4..0x4002b0]
- (id)ufiBox {
    return self->_ufiBox;
}

// [0x4002b0..0x4002dc]
- (void)setUfiBox:(id)ufiBox {
    self->_ufiBox = ufiBox;
    return;
}

// [0x4002dc..0x4002e8]
- (id)likeBtn {
    return self->_likeBtn;
}

// [0x4002e8..0x400314]
- (void)setLikeBtn:(id)likeBtn {
    self->_likeBtn = likeBtn;
    return;
}

// [0x400314..0x400320]
- (id)likeCntLbl {
    return self->_likeCntLbl;
}

// [0x400320..0x40034c]
- (void)setLikeCntLbl:(id)likeCntLbl {
    self->_likeCntLbl = likeCntLbl;
    return;
}

// [0x40034c..0x400358]
- (id)commentBtn {
    return self->_commentBtn;
}

// [0x400358..0x400384]
- (void)setCommentBtn:(id)commentBtn {
    self->_commentBtn = commentBtn;
    return;
}

// [0x400384..0x400390]
- (id)commentCntLbl {
    return self->_commentCntLbl;
}

// [0x400390..0x4003bc]
- (void)setCommentCntLbl:(id)commentCntLbl {
    self->_commentCntLbl = commentCntLbl;
    return;
}

// [0x4003bc..0x4003c8]
- (id)repostBtn {
    return self->_repostBtn;
}

// [0x4003c8..0x4003f4]
- (void)setRepostBtn:(id)repostBtn {
    self->_repostBtn = repostBtn;
    return;
}

// [0x4003f4..0x400400]
- (id)repostCntLbl {
    return self->_repostCntLbl;
}

// [0x400400..0x40042c]
- (void)setRepostCntLbl:(id)repostCntLbl {
    self->_repostCntLbl = repostCntLbl;
    return;
}

// [0x40042c..0x400438]
- (id)shareBtn {
    return self->_shareBtn;
}

// [0x400438..0x400464]
- (void)setShareBtn:(id)shareBtn {
    self->_shareBtn = shareBtn;
    return;
}

// [0x400464..0x400470]
- (id)shareCntLbl {
    return self->_shareCntLbl;
}

// [0x400470..0x40049c]
- (void)setShareCntLbl:(id)shareCntLbl {
    self->_shareCntLbl = shareCntLbl;
    return;
}

// [0x40049c..0x4004a8]
- (id)saveBtn {
    return self->_saveBtn;
}

// [0x4004a8..0x4004d4]
- (void)setSaveBtn:(id)saveBtn {
    self->_saveBtn = saveBtn;
    return;
}

// [0x4004d4..0x4004e0]
- (id)captionLbl {
    return self->_captionLbl;
}

// [0x4004e0..0x40050c]
- (void)setCaptionLbl:(id)captionLbl {
    self->_captionLbl = captionLbl;
    return;
}

// [0x40050c..0x400518]
- (id)timeLbl {
    return self->_timeLbl;
}

// [0x400518..0x400544]
- (void)setTimeLbl:(id)timeLbl {
    self->_timeLbl = timeLbl;
    return;
}

// [0x400544..0x400550]
- (id /* block */)onMuteToggle {
    return self->_onMuteToggle;
}

// [0x400550..0x40055c]
- (void)setOnMuteToggle:(id /* block */)onMuteToggle {
    self->_onMuteToggle = onMuteToggle;
    return;
}

// [0x40055c..0x400568]
- (id /* block */)onLongPressHold {
    return self->_onLongPressHold;
}

// [0x400568..0x400574]
- (void)setOnLongPressHold:(id /* block */)onLongPressHold {
    self->_onLongPressHold = onLongPressHold;
    return;
}

// [0x400574..0x400580]
- (id /* block */)onOpenVideo {
    return self->_onOpenVideo;
}

// [0x400580..0x40058c]
- (void)setOnOpenVideo:(id /* block */)onOpenVideo {
    self->_onOpenVideo = onOpenVideo;
    return;
}

// [0x40058c..0x400598]
- (id /* block */)onCommentTap {
    return self->_onCommentTap;
}

// [0x400598..0x4005a4]
- (void)setOnCommentTap:(id /* block */)onCommentTap {
    self->_onCommentTap = onCommentTap;
    return;
}

// [0x4005a4..0x4005b0]
- (id /* block */)onShareTap {
    return self->_onShareTap;
}

// [0x4005b0..0x4005bc]
- (void)setOnShareTap:(id /* block */)onShareTap {
    self->_onShareTap = onShareTap;
    return;
}

// [0x4005bc..0x4005c8]
- (id /* block */)onMoreMenu {
    return self->_onMoreMenu;
}

// [0x4005c8..0x4005d4]
- (void)setOnMoreMenu:(id /* block */)onMoreMenu {
    self->_onMoreMenu = onMoreMenu;
    return;
}


// [0x402750..0x4027ec]
+ (double)mediaHeightForItem:(id)mediaHeightForItem width:(double)width {
    DYVal r1, r2, r3;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(mediaHeightForItem, @selector(mediaAspectRatio));
    if (mediaHeightForItem <= 0.1) goto label_0x402788;
    r2 = DYMsg(mediaHeightForItem, @selector(mediaAspectRatio));
    goto label_0x402790;

label_0x402788: ;

label_0x402790: ;
    r3 = hook_or_fn_0x401904(mediaHeightForItem);
    return (d8 / d9);
}

// [0x4027ec..0x403080]
+ (id)attributedCaptionForItem:(id)attributedCaptionForItem dark:(BOOL)dark maxWidth:(double)maxWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104;
    DYVal local_0x110, local_0x190, local_0x1a8, local_0x1c0, local_0x1c8, local_0x1d0, local_0x1d8, local_0x1e0, local_0x1e8, local_0x1f0, local_0x270, local_0x288;
    DYVal local_0x2a0, local_0x2a8, local_0x2b0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v1, v2, v29, v3, v8;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(attributedCaptionForItem, @selector(captionText));
    r2 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(length));
    if (!r2) goto label_0x402af0;
    if (d8 > 60) goto label_0x402878;
    r3 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r4 = DYMsg(r3, @selector(bounds));

label_0x402878: ;
    r5 = DYMsg(attributedCaptionForItem, @selector(cachedCapAtt));
    if (!r5) goto label_0x4028bc;
    r6 = DYMsg(attributedCaptionForItem, @selector(cachedCapDark));
    if (dark != r6) goto label_0x4028bc;
    r7 = DYMsg(attributedCaptionForItem, @selector(cachedCapExpanded));
    r8 = DYMsg(attributedCaptionForItem, @selector(captionExpanded));
    if (r7 == r8) goto label_0x402e64;

label_0x4028c0: ;
    r9 = hook_or_fn_0x3f50fc(dark);
    r10 = hook_or_fn_0x3f50a0(dark);
    r11 = hook_or_fn_0x45c8b4(dark);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r13 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r14 = DYMsg(r13, @selector(setLineSpacing:), v2);
    r15 = DYMsg(r13, @selector(setLineBreakMode:), 0);
    r16 = DYMsg(attributedCaptionForItem, @selector(captionExpanded));
    if (!r16) goto label_0x402b14;
    r17 = DYMsg(attributedCaptionForItem, @selector(captionTruncated));
    r18 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(stringByAppendingString:), ((r17 != 0) ? DYVal(@"  收起" ) : DYVal(@"")));
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xb0), 3);
    r20 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r18, r19);
    r21 = DYMsg(attributedCaptionForItem, @selector(textLinks));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2b0, 16);
    if (!r22) goto label_0x402a80;

label_0x402a24: ;
    if ((*DYVal(v8)) == (*DYVal(NSParagraphStyleAttributeName))) goto label_0x402a34;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x402a34: ;
    r24 = DYMsg(v8[0], @selector(range));
    r25 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(length));
    if ((r24 + v1) > r25) goto label_0x402a64;
    r26 = DYMsg(v8[0], @selector(range));
    r27 = DYMsg(r20, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r11, r26);
    if ((0 + 1) < r22) goto label_0x402a28;
    r28 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2b0, 16);
    if (r28) goto label_0x402a24;
    r29 = DYMsg(((r17 != 0) ? DYVal(@"  收起" ) : DYVal(@"")), @selector(length));
    if (!r29) goto label_0x402ab0;
    r30 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(length));
    r31 = DYMsg(((r17 != 0) ? DYVal(@"  收起" ) : DYVal(@"")), @selector(length));
    r32 = DYMsg(r20, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r10, r30);
    r33 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(length));
    r34 = DYMsg(attributedCaptionForItem, @selector(setCollapsedVisibleLen:), r33);
    r35 = DYMsg(attributedCaptionForItem, @selector(setCachedCapAtt:), r20);
    r36 = DYMsg(attributedCaptionForItem, @selector(setCachedCapDark:), dark);
    r37 = DYMsg(attributedCaptionForItem, @selector(setCachedCapExpanded:), 1);
    r38 = DYMsg(attributedCaptionForItem, @selector(setCachedCapWidth:), 1);
    goto label_0x403044;
    r39 = DYMsg(attributedCaptionForItem, @selector(setCaptionTruncated:), 0);
    r40 = DYMsg(attributedCaptionForItem, @selector(setCollapsedVisibleLen:), 0);
    r41 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:), @"");

label_0x402b0c: ;
    goto label_0x40305c;

label_0x402b14: ;
    r42 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(stringByReplacingOccurrencesOfString:withString:), @"\r\n", @" ");
    r43 = DYMsg(r42, @selector(stringByReplacingOccurrencesOfString:withString:), @"\n", @" ");
    r44 = DYMsg(r21[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x2a8, &local_0x2a0, 1);
    r45 = DYMsg(r43, @selector(sizeWithAttributes:), r44);
    r46 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(rangeOfString:), @"\n");
    if (r46 <= 9223372036854775807) goto label_0x402c90;
    r47 = DYMsg(r21[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x1e8, &local_0x1e0, 1);
    r48 = DYMsg(@"... 展开", @selector(sizeWithAttributes:), r47);
    r49 = DYMsg(r43, @selector(length));

label_0x402c14: ;
    if (0 >= r49) goto label_0x402dcc;
    r50 = DYMsg(r43, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r51 = DYMsg(r43, @selector(substringWithRange:), r50);
    r52 = DYMsg(r21[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x1d8, &local_0x1d0, 1);
    r53 = DYMsg(r51, @selector(sizeWithAttributes:), r52);
    goto label_0x402c14;
    r54 = DYMsg(r51, @selector(setCaptionTruncated:), 0);
    r55 = DYMsg(r43, @selector(length));
    r56 = DYMsg(r51, @selector(setCollapsedVisibleLen:), r55);
    r57 = DYMsg(r21[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x288, &local_0x270, 3);
    r58 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r43, r57);
    r59 = DYMsg(r51, @selector(textLinks));
    r60 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1f0, 16);
    if (!r60) goto label_0x402d98;

label_0x402d3c: ;
    if ((*DYVal(v8)) == (*(r24 + v1))) goto label_0x402d4c;
    r61 = DYCallSDK(objc_enumerationMutation, r59);

label_0x402d4c: ;
    r62 = DYMsg(v8[0], @selector(range));
    r63 = DYMsg(r43, @selector(length));
    if ((r62 + v1) > r63) goto label_0x402d7c;
    r64 = DYMsg(v8[0], @selector(range));
    r65 = DYMsg(r58, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r11, r64);
    if ((0 + 1) < r60) goto label_0x402d40;
    r66 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1f0, 16);
    if (r66) goto label_0x402d3c;
    r67 = DYMsg(r51, @selector(setCachedCapAtt:), r58);
    r68 = DYMsg(r51, @selector(setCachedCapDark:), dark);
    r69 = DYMsg(r51, @selector(setCachedCapExpanded:), 0);
    r70 = DYMsg(r51, @selector(setCachedCapWidth:), 0);
    goto label_0x40303c;

label_0x402dcc: ;
    r71 = DYMsg(r43, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r72 = DYMsg(r43, @selector(length));
    if (v1 <= r72) goto label_0x402e5c;
    r73 = DYMsg(r43, @selector(length));
    goto label_0x402e5c;
    r74 = DYMsg(r43, @selector(substringWithRange:), r71);
    r75 = DYMsg((r62 + v1)[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x1c8, &local_0x1c0, 1);
    r76 = DYMsg(r74, @selector(sizeWithAttributes:), r75);
    if (d10 <= d9) goto label_0x402e90;
    r77 = DYMsg(r43, @selector(rangeOfComposedCharacterSequenceAtIndex:), (r73 - 1));

label_0x402e5c: ;
    if (!r77) goto label_0x402e94;
    goto label_0x402dfc;

label_0x402e64: ;
    r78 = DYMsg(r74, @selector(cachedCapWidth));
    if (d9 <= 1) goto label_0x4028c0;
    r79 = DYMsg(r74, @selector(cachedCapAtt));
    goto label_0x402b0c;
    r80 = DYMsg(r43, @selector(substringWithRange:), r71);
    r81 = DYMsg(r80, @selector(stringByAppendingString:), @"... 展开");
    r82 = DYMsg(attributedCaptionForItem, @selector(setCaptionTruncated:), 1);
    r83 = DYMsg(r80, @selector(length));
    r84 = DYMsg(attributedCaptionForItem, @selector(setCollapsedVisibleLen:), r83);
    r85 = DYMsg((r62 + v1)[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x1a8, &local_0x190, 3);
    r86 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r81, r85);
    r87 = DYMsg(attributedCaptionForItem, @selector(textLinks));
    r88 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r88) goto label_0x402fe0;

label_0x402f60: ;
    if ((*DYVal(v8)) == (*(r24 + v1))) goto label_0x402f70;
    r89 = DYCallSDK(objc_enumerationMutation, r87);
    r90 = DYMsg((*DYVal(v8))[0], @selector(range));
    r91 = DYMsg(r80, @selector(length));
    if (r90 >= r91) goto label_0x402fc8;
    r92 = DYMsg((*DYVal(v8))[0], @selector(range));
    r93 = DYMsg(r80, @selector(length));
    r94 = DYMsg((*DYVal(v8))[0], @selector(range));
    if (!((v1 < (r93 - r94)) ? v1 : (r93 - r94))) goto label_0x402fc8;
    r95 = DYMsg((*DYVal(v8))[0], @selector(range));
    r96 = DYMsg(r86, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r11, r95);
    if ((0 + 1) < r88) goto label_0x402f64;
    r97 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r97) goto label_0x402f60;
    r98 = DYMsg(r80, @selector(length));
    r99 = DYMsg(@"... 展开", @selector(length));
    r100 = DYMsg(r86, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r10, r98);
    r101 = DYMsg(attributedCaptionForItem, @selector(setCachedCapAtt:), r86);
    r102 = DYMsg(attributedCaptionForItem, @selector(setCachedCapDark:), dark);
    r103 = DYMsg(attributedCaptionForItem, @selector(setCachedCapExpanded:), 0);
    r104 = DYMsg(attributedCaptionForItem, @selector(setCachedCapWidth:), 0);

label_0x40303c: ;
    if (stack_chk_guard != v8) goto label_0x40307c;
    return r86;

label_0x40307c: ;

label_0x4028bc: ;
label_0x402a28: ;
label_0x402a64: ;
label_0x402a80: ;
label_0x402ab0: ;
label_0x402af0: ;
label_0x402c90: ;
label_0x402d40: ;
label_0x402d7c: ;
label_0x402d98: ;
label_0x402dfc: ;
label_0x402e90: ;
label_0x402e94: ;
label_0x402f64: ;
label_0x402f70: ;
label_0x402fc8: ;
label_0x402fe0: ;
label_0x403044: ;
label_0x40305c: ;
    return (id)DYVal();
}

// [0x403080..0x403268]
+ (double)heightForItem:(id)heightForItem width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0, v2, v3, v4;
    double d0 = 0.0;
    r1 = DYMsg(heightForItem, @selector(cachedWidth));
    if (heightForItem <= 0.5) goto label_0x4030ec;
    r2 = DYMsg(heightForItem, @selector(captionExpanded));
    if ((r2 & 1)) goto label_0x4030d0;
    r3 = DYMsg(heightForItem, @selector(cachedCollapsedH));
    if (heightForItem > 1) goto label_0x403240;
    r4 = DYMsg(heightForItem, @selector(captionExpanded));
    if (!r4) goto label_0x403104;
    r5 = DYMsg(heightForItem, @selector(cachedExpandedH));
    if (heightForItem <= 1) goto label_0x403104;
    r6 = DYMsg(heightForItem, @selector(cachedExpandedH));
    goto label_0x403248;

label_0x4030ec: ;
    r7 = DYMsg(v0, @selector(setCachedWidth:), v2);
    r8 = DYMsg(heightForItem, @selector(setCachedCollapsedH:), v2);
    r9 = DYMsg(heightForItem, @selector(setCachedExpandedH:), v2);

label_0x403104: ;
    r10 = hook_or_fn_0x401904(heightForItem);
    r11 = DYMsg(self, @selector(mediaHeightForItem:width:), heightForItem, v3);
    r12 = DYMsg(heightForItem, @selector(isAlbum));
    if (!r12) goto label_0x403164;
    r13 = DYMsg(heightForItem, @selector(albumImageURLGroups));
    r14 = DYMsg(r13, @selector(count));

label_0x403164: ;
    r15 = DYMsg(heightForItem, @selector(captionText));
    r16 = DYMsg(r15, @selector(length));
    r17 = DYMsg(heightForItem, @selector(captionExpanded));
    if (!r17) goto label_0x40320c;
    r18 = DYMsg(heightForItem, @selector(captionText));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x40320c;
    r20 = DYMsg(self, @selector(attributedCaptionForItem:dark:maxWidth:), heightForItem, 0, v4);
    r21 = DYMsg(r20, @selector(boundingRectWithSize:options:context:), 3, 0, v4);
    r22 = DYMsg(heightForItem, @selector(setCachedExpandedH:), 3);
    r23 = DYMsg(heightForItem, @selector(cachedExpandedH));
    goto label_0x40324c;

label_0x40320c: ;
    r24 = DYMsg(heightForItem, @selector(setCachedCollapsedH:), v2);

label_0x403240: ;
    r25 = DYMsg(heightForItem, @selector(cachedCollapsedH));

label_0x403248: ;
    return d0;

label_0x4030d0: ;
label_0x40324c: ;
    return (double)DYVal();
}

@end
