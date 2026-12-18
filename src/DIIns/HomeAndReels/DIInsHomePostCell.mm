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
    r1 = [(id)*(arg0 + 0x20) window];
    if (!r1) goto label_0x3fb788;
    r2 = [(id)*(arg0 + 0x20) isHidden];
    if ((r2 & 1)) goto label_0x3fb788;
    r3 = [(id)*(arg0 + 0x20) performCycleStep];

label_0x3fb788: ;
    return *(arg0 + 0x20);
}

// [0x4006b0..0x4008dc] // Refs: NSLayoutManager, NSTextContainer, NSTextStorage, TKKSChatBackingState
DYVal hook_or_fn_0x4006b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v30, v4, v8;
    r1 = [(id)arg0 attributedText];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x400894;
    r3 = [(id)arg1 count];
    if (!r3) goto label_0x400894;
    if (!arg2) goto label_0x4008b0;
    r4 = [(id)arg0 attributedText];
    r5 = [[NSTextStorage alloc] initWithAttributedString:r4];
    r6 = [NSLayoutManager new];
    r7 = [(id)arg0 bounds];
    r8 = [[NSTextContainer alloc] initWithSize:r4];
    r9 = [(id)r8 setLineFragmentPadding:r4];
    r10 = [(id)arg0 numberOfLines];
    r11 = [(id)r8 setMaximumNumberOfLines:r10];
    r12 = [(id)arg0 lineBreakMode];
    r13 = [(id)r8 setLineBreakMode:r12];
    r14 = [(id)r6 addTextContainer:r8];
    r15 = [(id)r5 addLayoutManager:r6];
    r16 = [(id)r6 ensureLayoutForTextContainer:r8];
    r17 = [(id)r6 usedRectForTextContainer:r8];
    r18 = [(id)arg0 bounds];
    r19 = DY_SDK_CALL(CGRectGetHeight, r18, arg1, r8, v30);
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, arg1, r8, v30);
    r21 = DY_SDK_CALL(CGRectInset, r20, arg1, r8, v30);
    r22 = DY_SDK_CALL(CGRectContainsPoint, r21, arg1, r8, v30);
    if (!r22) goto label_0x4008a0;
    r23 = [(id)r6 glyphIndexForPoint:r8 inTextContainer:&local_0x48 fractionOfDistanceThroughGlyph:v4];
    r24 = [(id)r6 numberOfGlyphs];
    if (r23 >= r24) goto label_0x4008a0;
    r25 = [(id)r6 boundingRectForGlyphRange:r23 inTextContainer:1];
    r26 = DY_SDK_CALL(CGRectInset, r25, arg1, r23, 1);
    r27 = DY_SDK_CALL(CGRectContainsPoint, r26, arg1, r23, 1);
    if (!r27) goto label_0x4008a0;
    r28 = [(id)r6 characterIndexForGlyphAtIndex:r23];
    if (r28 >= arg2) goto label_0x4008a0;
    r29 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (!r29) goto label_0x40088c;

label_0x400850: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x400860;
    r30 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r31 = [(*v8)[0] range];
    if ((*v8) < TKKSChatBackingState) goto label_0x4008cc;
    if ((0 + 1) < r29) goto label_0x400854;
    r32 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (r32) goto label_0x400850;

label_0x40088c: ;
    goto label_0x4008d0;
    goto label_0x4008b0;

label_0x4008a0: ;
    if ((*stack_chk_guard) != v8) goto label_0x4008d8;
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
    r1 = [(id)arg0 text];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x400a74;
    r3 = [(id)arg0 text];
    r4 = [NSCharacterSet URLQueryAllowedCharacterSet];
    r5 = [(id)r3 stringByAddingPercentEncodingWithAllowedCharacters:r4];
    if (!r5) goto label_0x400958;
    goto label_0x40096c;

label_0x400958: ;
    r6 = [(id)arg0 text];
    r7 = [(id)arg0 isMention];
    r8 = [(id)arg0 targetID];
    r9 = [(id)r8 length];
    if (!r7) goto label_0x4009c0;
    if (!r9) goto label_0x400a30;
    r10 = [(id)arg0 targetID];
    r11 = hook_or_fn_0x3fac0c(r10, 0);
    goto label_0x400a6c;

label_0x4009c0: ;
    if (!r9) goto label_0x400a44;
    r12 = [(id)arg0 targetID];
    r13 = [(id)r12 isEqualToString:@"0"];
    if ((r13 & 1)) goto label_0x400a48;
    r14 = [(id)arg0 targetID];
    r15 = [NSString stringWithFormat:@"aweme://challenge/detail/%@"];
    r16 = hook_or_fn_0x3fadc0(r15, @"aweme://challenge/detail/%@");
    goto label_0x400a6c;
    goto label_0x400a58;

label_0x400a58: ;
    r17 = [(id)v0 stringWithFormat:v2];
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
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x400ba8;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)r2 isCollected];
    r4 = [(id)*(arg0 + 0x20) item];
    r5 = [(id)r4 setIsCollected:arg2];
    r6 = [(id)*(arg0 + 0x20) item];
    r7 = [(id)*(arg0 + 0x20) item];
    r8 = [(id)r7 isCollected];
    r9 = hook_or_fn_0x400bb0(r6, r8, arg2, arg3);
    r10 = hook_or_fn_0x3f5004(*(arg0 + 0x20), r8, arg2, arg3);
    r11 = [(id)*(arg0 + 0x20) refreshUFIDark:r10];
    r12 = [(id)*(arg0 + 0x20) setNeedsLayout];
    r13 = [(id)*(arg0 + 0x20) saveBtn];
    r14 = hook_or_fn_0x400d20(r13, r8, r10, arg3);
    r15 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r16 = [(id)r15 impactOccurred];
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
    r1 = [(id)arg0 rawAwemeModel];
    if (!r1) goto label_0x400c30;
    r2 = [(id)arg0 rawAwemeModel];
    r3 = [NSNumber numberWithBool:arg1];
    r4 = [(id)r2 setValue:r3 forKey:@"userCollected"];

label_0x400c30: ;
    r5 = [(id)arg0 itemID];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x400ce8;
    r7 = [(id)arg0 itemID];
    r8 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x28 count:3];
    r9 = hook_or_fn_0x3ec69c(0, @"/aweme/v1/aweme/collect/", r8, &local_0x0);
    if ((*stack_chk_guard) != &hook_or_fn_0x400dd8) goto label_0x400d00;
    return arg0;

label_0x400d00: ;
    if (!w1) goto label_0x400d1c;
    if (w1 != 1) goto label_0x400d1c;
    r10 = DY_SDK_CALL(objc_begin_catch);
    r11 = DY_SDK_CALL(objc_end_catch, r10);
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
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 removeAllAnimations];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = [(id)arg0 setTransform:&local_0x30];
    r5 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0;

label_0x400db0: ;
    return (DYVal)DYVal();
}

// [0x400dbc..0x400dd8]
DYVal hook_or_fn_0x400dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x400e78;
    r3 = [(id)arg0 objectForKeyedSubscript:@"status_code"];
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(integerValue), @"status_code", arg3);
    if (!(r4 & 1)) goto label_0x400e8c;
    r5 = [(id)r3 integerValue];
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
    r3 = [(id)*(arg0 + 0x28) syncRepostStateAndBubble];
    if ((arg0[0x30] - 1) hi 1) goto label_0x400fdc;
    r4 = [(id)*(arg0 + 0x28) onShareTap];
    if (!r4) goto label_0x400fd8;
    r5 = [(id)*(arg0 + 0x28) item];
    if (!r5) goto label_0x400fdc;
    if (arg0[0x30] != 1) goto label_0x400f70;
    r6 = hook_or_fn_0x3cdab8(*(arg0 + 0x28), 0, &local_0x8, arg3);
    goto label_0x400f74;

label_0x400f70: ;
    r7 = hook_or_fn_0x3cdb14();
    r8 = [(id)*(arg0 + 0x28) onShareTap];
    r9 = [(id)*(arg0 + 0x28) item];
    r10 = [(id)*(arg0 + 0x28) repostBtn];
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
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 removeAllAnimations];
    r3 = [UIView animateWithDuration:0x10000 delay:&local_0x40 options:&local_0x0 animations:v5 completion:v6];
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
    r1 = DY_SDK_CALL(CGAffineTransformMakeRotation, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x60, &local_0x30, arg2, arg3);
    r4 = [arg0[0x20] setTransform:&local_0x60];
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
    r1 = DY_SDK_CALL(CGAffineTransformMakeRotation);
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1);
    r3 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x90, &local_0x60);
    r4 = [arg0[0x20] setTransform:&local_0x90];
    r5 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0[0x20];
}

// [0x401218..0x401234]
DYVal hook_or_fn_0x401218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x401234..0x40126c]
DYVal hook_or_fn_0x401234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x401264;
    r1 = [(id)*(arg0 + 0x20) syncRepostStateAndBubble];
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
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x4014e0;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [(id)*(arg0 + 0x20) item];
    r5 = [(id)r4 isLiked];
    r6 = [(id)*(arg0 + 0x20) item];
    if (!r5) goto label_0x4013cc;
    r7 = [(id)r6 setIsLiked:0];
    r8 = [(id)*(arg0 + 0x20) item];
    r9 = [(id)r8 setLikedPresetIdx:-1];
    r10 = [(id)*(arg0 + 0x20) item];
    r11 = [(id)r10 diggCount];
    r12 = [(id)*(arg0 + 0x20) item];
    r13 = [(id)r12 setDiggCount:(((r11 > 1) ? r11 : (0 + 1)) - 1)];
    r14 = [(id)*(arg0 + 0x20) item];
    r15 = hook_or_fn_0x4014f0(r14, 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    r16 = hook_or_fn_0x3f5004(*(arg0 + 0x20), 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    r17 = [(id)*(arg0 + 0x20) refreshUFIDark:r16];
    r18 = [(id)*(arg0 + 0x20) setNeedsLayout];
    return *(arg0 + 0x20);

label_0x4013cc: ;
    r19 = [(id)v0 setIsLiked:1];
    r20 = [(id)*(*(arg0 + 0x20) + 0x20) item];
    r21 = [(id)r20 diggCount];
    r22 = [(id)r20 setDiggCount:(r21 + 1)];
    r23 = [(id)*(*(arg0 + 0x20) + 0x20) item];
    r24 = hook_or_fn_0x4014f0(r23, 1, (r21 + 1));
    r25 = [(id)*(*(arg0 + 0x20) + 0x20) item];
    r26 = [(id)r25 diggCount];
    r27 = hook_or_fn_0x3f5154(r26, 1, (r21 + 1));
    r28 = [(id)*(*(arg0 + 0x20) + 0x20) likeCntLbl];
    r29 = [(id)r28 setText:r27];
    r30 = [(id)*(*(arg0 + 0x20) + 0x20) setNeedsLayout];
    r31 = [(id)*(*(arg0 + 0x20) + 0x20) likeBtn];
    r32 = [(id)r31 imageView];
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
    r1 = [(id)arg0 rawAwemeModel];
    if (!r1) goto label_0x4015e0;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"setUserDigged:", arg1, arg2, arg3);
    r3 = [(id)arg0 rawAwemeModel];
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r2, arg2, arg3);
    if (!(r4 & 1)) goto label_0x401578;
    r5 = [(id)arg0 rawAwemeModel];
    r6 = objc_msgSend(r5, r2, arg1);

label_0x401578: ;
    r7 = [(id)arg0 rawAwemeModel];
    r8 = [(id)r7 valueForKey:@"statistics"];
    if (!r8) goto label_0x4015dc;
    r9 = [(id)arg0 diggCount];
    r10 = [NSNumber numberWithLongLong:@"statistics"];
    r11 = [(id)r8 setValue:r10 forKey:@"diggCount"];

label_0x4015e0: ;
    r12 = [(id)arg0 itemID];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x401744;
    r14 = [(id)arg0 isAlbum];
    r15 = [(id)arg0 rawAwemeModel];
    if (!r15) goto label_0x40166c;
    r16 = [(id)arg0 rawAwemeModel];
    r17 = [(id)r16 valueForKey:@"awemeType"];
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, @selector(integerValue), @"awemeType");
    if (!(r18 & 1)) goto label_0x401668;
    r19 = [(id)r17 integerValue];
    r20 = [(id)arg0 itemID];
    r21 = [NSNumber numberWithInteger:r19];
    r22 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x28 count:5];
    r23 = hook_or_fn_0x3ec69c(0, @"/aweme/v1/commit/item/digg/", r22, &local_0x0);
    if ((*stack_chk_guard) != &hook_or_fn_0x40182c) goto label_0x401758;
    return arg0;

label_0x401758: ;
    goto label_0x401774;
    if (w1 != 1) goto label_0x401788;
    r24 = DY_SDK_CALL(objc_begin_catch);
    r25 = DY_SDK_CALL(objc_end_catch, r24);
    goto label_0x40166c;

label_0x401774: ;
    if (w1 != 1) goto label_0x401788;
    r26 = DY_SDK_CALL(objc_begin_catch);
    r27 = DY_SDK_CALL(objc_end_catch, r26);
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
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x401824;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)r2 setLikedPresetIdx:arg1];
    r4 = hook_or_fn_0x3f5004(*(arg0 + 0x20), arg1, arg1, arg3);
    r5 = [(id)*(arg0 + 0x20) refreshUFIDark:r4];
    r6 = [(id)*(arg0 + 0x20) setNeedsLayout];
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
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x4018fc;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)r2 setLikedPresetIdx:arg1];
    r4 = hook_or_fn_0x3f5004(*(arg0 + 0x20), arg1, arg1, arg3);
    r5 = [(id)*(arg0 + 0x20) refreshUFIDark:r4];
    return *(arg0 + 0x20);

label_0x4018fc: ;
    return v0;
}

// [0x401904..0x401960]
DYVal hook_or_fn_0x401904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    if (!arg0) goto label_0x40194c;
    r1 = [(id)arg0 isAlbum];
    if ((r1 & 1)) goto label_0x40194c;
    r2 = [(id)arg0 mediaAspectRatio];
    if (d0 <= 0.01) goto label_0x40194c;
    r3 = [(id)arg0 mediaAspectRatio];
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
    r1 = [arg0[0x20] headerBox];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] videoTopGrad];
    r4 = [(id)r3 setOpacity:arg2];

label_0x4019ac: ;
    r5 = [arg0[0x20] mutePillBtn];
    r6 = [(id)r5 setAlpha:0.0];
    r7 = [arg0[0x20] pagePillBlur];
    r8 = [(id)r7 setAlpha:0.0];
    return r7;
}

// [0x4019e4..0x401a5c]
DYVal hook_or_fn_0x4019e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [arg0[0x20] headerBox];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] videoTopGrad];
    r4 = [(id)r3 setOpacity:arg2];
    r5 = [arg0[0x20] mutePillBtn];
    r6 = [(id)r5 setAlpha:1];
    r7 = [arg0[0x20] pagePillBlur];
    r8 = [(id)r7 setAlpha:1];
    return r7;
}

// [0x401a5c..0x401c3c] // Refs: AWELongPressPanelConfiguration, AWELongPressPanelManager
DYVal hook_or_fn_0x401a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30, w1;
    if (!arg0) goto label_0x401af8;
    r1 = [(id)arg0 rawAwemeModel];
    if (!r1) goto label_0x401af8;
    r2 = hook_or_fn_0x401c3c(r1, v30, arg2, arg3);
    r3 = DY_SDK_CALL(NSSelectorFromString, @"shareInstance", v30, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager")) goto label_0x401bfc;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager"), r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x401bf8;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager"), r3, arg2);
    if (!DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelConfiguration")) goto label_0x401b00;
    r6 = [[DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelConfiguration") alloc] init];
    goto label_0x401b04;

label_0x401af8: ;
    goto label_0x401c00;

label_0x401b00: ;

label_0x401b04: ;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"showLongPressPanelWithModel:configuration:hasMask:fromViewController:completion:");
    r8 = DY_SDK_CALL(NSSelectorFromString, @"showNewLongPressPanelForScene:model:referString:logExtra:");
    r9 = DY_SDK_CALL(NSSelectorFromString, @"showLongPressPanelWithModel:configuration:hasMask:completion:");
    if (!r2) goto label_0x401b74;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r7);
    if (!(r10 & 1)) goto label_0x401b74;
    r11 = [(id)arg0 rawAwemeModel];
    r12 = objc_msgSend(0, r7, r11);
    goto label_0x401bdc;
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r8, r11, 0);
    if (!(r13 & 1)) goto label_0x401bb4;
    r14 = [(id)arg0 rawAwemeModel];
    r15 = objc_msgSend(0, r8, @"homepage_hot");
    goto label_0x401bdc;
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r9, @"homepage_hot", r14);
    if (!(r16 & 1)) goto label_0x401bf0;
    r17 = [(id)arg0 rawAwemeModel];
    r18 = objc_msgSend(0, r9, r17);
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
    r19 = DY_SDK_CALL(objc_begin_catch);
    r20 = DY_SDK_CALL(objc_end_catch, r19);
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
    r2 = [(id)r1 rootViewController];

label_0x401c6c: ;
    r3 = [(id)r2 presentedViewController];
    if (!r3) goto label_0x401ca0;
    r4 = [(id)r2 presentedViewController];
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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x401dd4;

label_0x401d14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x401d24;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x401dbc;
    r7 = [(*v8)[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r8) goto label_0x401db4;

label_0x401d5c: ;
    if ((*v8) == (*(*v8))) goto label_0x401d6c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] isHidden];
    if ((r10 & 1)) goto label_0x401d9c;
    r11 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x401d9c;
    r12 = [(*v8)[0] rootViewController];
    if (r12) goto label_0x401ddc;
    if ((0 + 1) < r8) goto label_0x401d60;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r13) goto label_0x401d5c;
    if ((0 + 1) < r3) goto label_0x401d18;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r14) goto label_0x401d14;

label_0x401dd4: ;
    goto label_0x401de4;
    if ((*stack_chk_guard) != v8) goto label_0x401dfc;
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
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x401ec4;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [(id)*(arg0 + 0x20) item];
    r5 = [(id)*(arg0 + 0x20) item];
    r6 = [(id)r5 isFollowed];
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
    r2 = [(id)*(arg0 + 0x20) refreshFollowButtonDark:r1];
    r3 = [(id)*(arg0 + 0x20) setNeedsLayout];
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
    r1 = [(id)arg0 authorUID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x40211c;
    r3 = DY_SDK_CALL(NSSelectorFromString, ((arg1 != 0) ? @"follow:completion:" : @"unfollow:completion:"), arg1, arg2, v30);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEConcernRelation")) goto label_0x402144;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserRelationContext")) goto label_0x402144;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEConcernRelation"), r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x402144;
    r5 = [[DY_SDK_CALL(NSClassFromString, @"AWEUserRelationContext") alloc] init];
    r6 = [(id)arg0 rawAuthorModel];
    if (!r6) goto label_0x402004;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"setUser:", r3, arg2, v30);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r7, arg2, v30);
    if (!(r8 & 1)) goto label_0x402004;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"setUser:", r7, arg2, v30);
    r10 = [(id)arg0 rawAuthorModel];
    r11 = objc_msgSend(r5, r9, r10);
    r12 = DY_SDK_CALL(NSSelectorFromString, @"setFromPageType:", r9, r10, v30);
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r12, r10, v30);
    if (!(r13 & 1)) goto label_0x402024;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"setFromPageType:", r12, r10, v30);
    r15 = objc_msgSend(r5, r14, 1);

label_0x402024: ;
    r16 = [(id)arg0 itemID];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x402070;
    r18 = DY_SDK_CALL(NSSelectorFromString, @"setItemID:");
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r18);
    if (!(r19 & 1)) goto label_0x402074;
    r20 = DY_SDK_CALL(NSSelectorFromString, @"setItemID:", r18);
    r21 = [(id)arg0 itemID];
    r22 = objc_msgSend(r5, r20, r21);
    r23 = DY_SDK_CALL(NSSelectorFromString, @"setReferString:", r20, r21);
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r23, r21);
    if (!(r24 & 1)) goto label_0x40209c;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"setReferString:", r23, r21);
    r26 = objc_msgSend(r5, r25, @"homepage_hot");
    r27 = [(id)arg0 setIsFollowed:arg1];
    r28 = (arg2[0x10])(arg2, arg1, arg1);
    r29 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEConcernRelation"), r3, r5);
    goto label_0x402158;

label_0x40211c: ;
    r30 = [(id)arg0 isFollowed];
    goto label_0x402154;
    goto label_0x402134;

label_0x402134: ;
    if (w1 != 1) goto label_0x402168;
    r31 = DY_SDK_CALL(objc_begin_catch);
    r32 = DY_SDK_CALL(objc_end_catch, r31);
    r33 = [(id)arg0 setIsFollowed:arg1];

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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);

label_0x4021d4: ;
    return v0;
}

// [0x4021d8..0x40221c]
DYVal hook_or_fn_0x4021d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] setIsFollowed:arg2];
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
    r1 = [(id)arg1 CGContext];
    r2 = [UIBezierPath bezierPath];
    r3 = [(id)r2 moveToPoint:v30];
    r4 = [(id)r2 addCurveToPoint:v30 controlPoint1:arg3 controlPoint2:v4];
    r5 = [(id)r2 addCurveToPoint:v30 controlPoint1:arg3 controlPoint2:v4];
    r6 = [(id)r2 addCurveToPoint:v30 controlPoint1:arg3 controlPoint2:v4];
    r7 = [(id)r2 addCurveToPoint:v30 controlPoint1:arg3 controlPoint2:v4];
    r8 = [(id)r2 addCurveToPoint:v30 controlPoint1:arg3 controlPoint2:v4];
    r9 = [(id)r2 addCurveToPoint:v30 controlPoint1:arg3 controlPoint2:v4];
    r10 = [(id)r2 closePath];
    r11 = [(id)r2 CGPath];
    r12 = DY_SDK_CALL(CGContextAddPath, r1, r11, v30, arg3);
    r13 = DY_SDK_CALL(CGContextClip, r1, r11, v30, arg3);
    if (arg0[0x30] != 1) goto label_0x402524;
    tmp14 = (((arg0[0x28] - (9 + (9 << 3))) < 0) ? ((arg0[0x28] - (9 + (9 << 3))) + 9) : (arg0[0x28] - (9 + (9 << 3))));
    r15 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r13, r11, v30, arg3);
    r16 = hook_or_fn_0x402710(v22, r11, v30, arg3);
    r17 = [(id)r16 CGColor];
    r18 = hook_or_fn_0x402710(v23, r11, v30, arg3);
    r19 = [(id)r18 CGColor];
    r20 = hook_or_fn_0x402710(tmp14[0x8], r11, v30, arg3);
    r21 = [(id)r20 CGColor];
    r22 = [NSArray arrayWithObjects:&local_0x30 count:3];
    r23 = DY_SDK_CALL(CGGradientCreateWithColors, r15, r22, &local_0x10, 3);
    r24 = DY_SDK_CALL(CGContextDrawLinearGradient, r1, r23, 3, 3);
    r25 = DY_SDK_CALL(CGGradientRelease, r23, r23, 3, 3);
    r26 = DY_SDK_CALL(CGColorSpaceRelease, r15, r23, 3, 3);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x402578;
    return v30;
    r27 = [UIColor colorWithRed:3 green:3 blue:v4 alpha:v5];
    r28 = [(id)r27 setFill];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x402578;
    return DY_SDK_CALL(CGContextFillRect, r1, v30, 3, 3);

label_0x402578: ;

label_0x402524: ;
    return (DYVal)DYVal();
}

// [0x40257c..0x40261c]
DYVal hook_or_fn_0x40257c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_08_0x5d5adc.png */ &kAsset_0x5d5adc, 636, arg2, arg3);
    r2 = [(id)r1 imageWithTintColor:arg0[0x20] renderingMode:1];
    r3 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_11_0x60bf93.png */ &kAsset_0x60bf93, 753, arg0[0x20], 1);
    r4 = [(id)r3 imageWithTintColor:arg0[0x20] renderingMode:1];
    r5 = [(id)r2 drawInRect:arg0[0x20]];
    r6 = [(id)r4 drawInRect:arg0[0x20]];
    return r2;
}

// [0x40261c..0x402710] // Refs: UIBezierPath
DYVal hook_or_fn_0x40261c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r6 = [(id)r1 addLineToPoint:arg2];
    r7 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r8 = [(id)r1 addLineToPoint:arg2];
    r9 = [(id)r1 addLineToPoint:arg2];
    r10 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r11 = [(id)r1 closePath];
    r12 = [arg0[0x20] setFill];
    r13 = [(id)r1 fill];
    return r1;
}

// [0x402710..0x40272c] // Refs: UIColor
DYVal hook_or_fn_0x402710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
}

// [0x40272c..0x402750] // GlobalBlock struct @ 0x74b8c8 | Refs: NSCache
DYVal __global_block_invoke_0x40272c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSCache new];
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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x3fc42c;
    r2 = [(id)r1 setSelectionStyle:0];
    r3 = [UIView new];
    r1->_mediaHost = r3;
    r4 = [r1->_mediaHost setClipsToBounds:1];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 addSubview:r1->_mediaHost];
    r7 = [UIImageView new];
    r1->_coverIV = r7;
    r8 = [r1->_coverIV setContentMode:2];
    r9 = [r1->_coverIV setClipsToBounds:1];
    r10 = [r1->_mediaHost addSubview:r1->_coverIV];
    r11 = [UIScrollView new];
    r1->_carouselSV = r11;
    r12 = [r1->_carouselSV setPagingEnabled:1];
    r13 = [r1->_carouselSV setShowsHorizontalScrollIndicator:0];
    r14 = [r1->_carouselSV setDelegate:r1];
    r15 = [r1->_carouselSV setHidden:1];
    r16 = [r1->_mediaHost addSubview:r1->_carouselSV];
    r17 = CAGradientLayer.layer;
    r1->_videoTopGrad = r17;
    r18 = [r1->_videoTopGrad setStartPoint:r1->_carouselSV];
    r19 = [r1->_videoTopGrad setEndPoint:r1->_carouselSV];
    r20 = [UIColor colorWithWhite:r1->_carouselSV alpha:reuseIdentifier];
    r21 = [(id)r20 CGColor];
    r22 = [UIColor colorWithWhite:r1->_carouselSV alpha:reuseIdentifier];
    r23 = [(id)r22 CGColor];
    r24 = [UIColor colorWithWhite:r1->_carouselSV alpha:reuseIdentifier];
    r25 = [(id)r24 CGColor];
    r26 = [UIColor colorWithWhite:r1->_carouselSV alpha:reuseIdentifier];
    r27 = [(id)r26 CGColor];
    r28 = [UIColor colorWithWhite:r1->_carouselSV alpha:reuseIdentifier];
    r29 = [(id)r28 CGColor];
    r30 = [UIColor colorWithWhite:r1->_carouselSV alpha:reuseIdentifier];
    r31 = [(id)r30 CGColor];
    r32 = [NSArray arrayWithObjects:&local_0xb0 count:6];
    r33 = [r1->_videoTopGrad setColors:r32];
    r34 = [r1->_videoTopGrad setLocations:@[@(0.0), @(0.2), @(0.4), @(0.6), @(0.8), @(1.0)]];
    r35 = [r1->_mediaHost layer];
    r36 = [(id)r35 addSublayer:r1->_videoTopGrad];
    r37 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleDoubleTapMedia:)];
    r38 = [(id)r37 setNumberOfTapsRequired:2];
    r39 = [r1->_mediaHost addGestureRecognizer:r37];
    r40 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleSingleTapMedia)];
    r41 = [(id)r40 requireGestureRecognizerToFail:r37];
    r42 = [r1->_mediaHost addGestureRecognizer:r40];
    r43 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleLongPressMedia:)];
    r44 = [(id)r43 setMinimumPressDuration:r1];
    r45 = [r1->_mediaHost addGestureRecognizer:r43];
    r46 = [UIBlurEffect effectWithStyle:20];
    r47 = [[UIVisualEffectView alloc] initWithEffect:r46];
    r1->_pagePillBlur = r47;
    r48 = [r1->_pagePillBlur layer];
    r49 = [(id)r48 setCornerRadius:13];
    r50 = [r1->_pagePillBlur setClipsToBounds:1];
    r51 = [r1->_pagePillBlur setHidden:1];
    r52 = [r1->_mediaHost addSubview:r1->_pagePillBlur];
    r53 = [UILabel new];
    r1->_pagePillLbl = r53;
    r54 = [UIFont systemFontOfSize:r1->_pagePillBlur weight:@selector(handleLongPressMedia:)];
    r55 = [r1->_pagePillLbl setFont:r54];
    r56 = [UIColor whiteColor];
    r57 = [r1->_pagePillLbl setTextColor:r56];
    r58 = [r1->_pagePillLbl setTextAlignment:1];
    r59 = [r1->_pagePillBlur contentView];
    r60 = [(id)r59 addSubview:r1->_pagePillLbl];
    r61 = [UIButton buttonWithType:0];
    r1->_mutePillBtn = r61;
    r62 = [UIColor colorWithRed:0 green:@selector(handleLongPressMedia:) blue:v4 alpha:v5];
    r63 = [r1->_mutePillBtn setBackgroundColor:r62];
    r64 = [r1->_mutePillBtn layer];
    r65 = [(id)r64 setCornerRadius:13];
    r66 = [r1->_mutePillBtn addTarget:r1 action:@selector(handleMuteTap) forControlEvents:64];
    r67 = [r1->_mediaHost addSubview:r1->_mutePillBtn];
    r68 = [UIView new];
    r1->_headerBox = r68;
    r69 = [(id)r1 contentView];
    r70 = [(id)r69 addSubview:r1->_headerBox];
    r71 = [UIView new];
    r1->_headerBottomLine = r71;
    r72 = [r1->_headerBox addSubview:r1->_headerBottomLine];
    r73 = CAGradientLayer.layer;
    r1->_avatarRingGrad = r73;
    r74 = [r1->_avatarRingGrad setStartPoint:r1->_headerBottomLine];
    r75 = [r1->_avatarRingGrad setEndPoint:r1->_headerBottomLine];
    r76 = [UIColor colorWithRed:r1->_headerBottomLine green:@selector(handleMuteTap) blue:64 alpha:v5];
    r77 = [(id)r76 CGColor];
    r78 = [UIColor colorWithRed:r1->_headerBottomLine green:@selector(handleMuteTap) blue:64 alpha:v5];
    r79 = [(id)r78 CGColor];
    r80 = [UIColor colorWithRed:r1->_headerBottomLine green:@selector(handleMuteTap) blue:64 alpha:v5];
    r81 = [(id)r80 CGColor];
    r82 = [UIColor colorWithRed:r1->_headerBottomLine green:@selector(handleMuteTap) blue:64 alpha:v5];
    r83 = [(id)r82 CGColor];
    r84 = [NSArray arrayWithObjects:&local_0x90 count:4];
    r85 = [r1->_avatarRingGrad setColors:r84];
    r86 = CAShapeLayer.layer;
    r1->_avatarRingMask = r86;
    r87 = [UIColor clearColor];
    r88 = [(id)r87 CGColor];
    r89 = [r1->_avatarRingMask setFillColor:r88];
    r90 = [UIColor whiteColor];
    r91 = [(id)r90 CGColor];
    r92 = [r1->_avatarRingMask setStrokeColor:r91];
    r93 = [r1->_avatarRingMask setLineWidth:r91];
    r94 = [r1->_avatarRingGrad setMask:r1->_avatarRingMask];
    r95 = [r1->_headerBox layer];
    r96 = [(id)r95 addSublayer:r1->_avatarRingGrad];
    r97 = [UIView new];
    r1->_avatarLiner = r97;
    r98 = [r1->_avatarLiner layer];
    r99 = [(id)r98 setCornerRadius:17.5];
    r100 = [r1->_headerBox addSubview:r1->_avatarLiner];
    r101 = [UIImageView new];
    r1->_avatarIV = r101;
    r102 = [r1->_avatarIV setContentMode:2];
    r103 = [r1->_avatarIV setClipsToBounds:1];
    r104 = [r1->_avatarIV layer];
    r105 = [(id)r104 setCornerRadius:16];
    r106 = [r1->_avatarIV setUserInteractionEnabled:1];
    r107 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleAuthorTap)];
    r108 = [r1->_avatarIV addGestureRecognizer:r107];
    r109 = [r1->_headerBox addSubview:r1->_avatarIV];
    r110 = [UILabel new];
    r111 = [(id)r110 setTag:0x1e65];
    r112 = [(id)r110 setText:@"LIVE"];
    r113 = [UIFont systemFontOfSize:@"LIVE" weight:@selector(handleAuthorTap)];
    r114 = [(id)r110 setFont:r113];
    r115 = [UIColor whiteColor];
    r116 = [(id)r110 setTextColor:r115];
    r117 = [(id)r110 setTextAlignment:1];
    r118 = [UIColor colorWithRed:1 green:@selector(handleAuthorTap) blue:64 alpha:v5];
    r119 = [(id)r110 setBackgroundColor:r118];
    r120 = [(id)r110 layer];
    r121 = [(id)r120 setCornerRadius:4.5];
    r122 = [(id)r110 layer];
    r123 = [(id)r122 setBorderWidth:1];
    r124 = [UIColor blackColor];
    r125 = [(id)r124 CGColor];
    r126 = [(id)r110 layer];
    r127 = [(id)r126 setBorderColor:r125];
    r128 = [(id)r110 setClipsToBounds:1];
    r129 = [(id)r110 setHidden:1];
    r130 = [r1->_headerBox addSubview:r110];
    r131 = [UILabel new];
    r1->_nameLbl = r131;
    r132 = [UIFont systemFontOfSize:r110 weight:@selector(handleAuthorTap)];
    r133 = [r1->_nameLbl setFont:r132];
    r134 = [r1->_nameLbl setUserInteractionEnabled:1];
    r135 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleAuthorTap)];
    r136 = [r1->_nameLbl addGestureRecognizer:r135];
    r137 = [r1->_headerBox addSubview:r1->_nameLbl];
    r138 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_05_0x5d5498.png */ &kAsset_0x5d5498, 617, r1->_nameLbl, @selector(handleAuthorTap));
    r139 = [[UIImageView alloc] initWithImage:r138];
    r1->_verifiedIV = r139;
    r140 = [UIColor colorWithRed:r138 green:@selector(handleAuthorTap) blue:64 alpha:v5];
    r141 = [r1->_verifiedIV setTintColor:r140];
    r142 = [r1->_verifiedIV setHidden:1];
    r143 = [r1->_headerBox addSubview:r1->_verifiedIV];
    r144 = [DIInsCyclingSubtitleView new];
    r1->_subtitleCycleView = r144;
    r145 = [r1->_headerBox addSubview:r1->_subtitleCycleView];
    r146 = [UIButton buttonWithType:0];
    r1->_followBtn = r146;
    r147 = [UIFont systemFontOfSize:0 weight:@selector(handleAuthorTap)];
    r148 = [r1->_followBtn titleLabel];
    r149 = [(id)r148 setFont:r147];
    r150 = [r1->_followBtn layer];
    r151 = [(id)r150 setCornerRadius:8];
    r152 = [r1->_followBtn addTarget:r1 action:@selector(handleFollowTap) forControlEvents:64];
    r153 = [r1->_headerBox addSubview:r1->_followBtn];
    r154 = [UIButton buttonWithType:0];
    r1->_headerMoreBtn = r154;
    r155 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_06_0x5d5701.png */ &kAsset_0x5d5701, 185, 0, @selector(handleFollowTap));
    r156 = [r1->_headerMoreBtn setImage:r155 forState:0];
    r157 = [r1->_headerMoreBtn addTarget:r1 action:@selector(handleMoreTap) forControlEvents:64];
    r158 = [r1->_headerBox addSubview:r1->_headerMoreBtn];
    r159 = [UIPageControl new];
    r1->_pageDots = r159;
    r160 = [r1->_pageDots setUserInteractionEnabled:0];
    r161 = [UIColor colorWithRed:0 green:@selector(handleMoreTap) blue:64 alpha:v5];
    r162 = [r1->_pageDots setCurrentPageIndicatorTintColor:r161];
    r163 = [UIColor colorWithRed:r161 green:@selector(handleMoreTap) blue:64 alpha:v5];
    r164 = [r1->_pageDots setPageIndicatorTintColor:r163];
    r165 = DY_SDK_CALL(CGAffineTransformMakeScale, r163, 185, r163, @selector(handleMoreTap));
    r166 = [r1->_pageDots setTransform:&local_0x20];
    r167 = [r1->_pageDots setHidden:1];
    r168 = [(id)r1 contentView];
    r169 = [(id)r168 addSubview:r1->_pageDots];
    r170 = [UIView new];
    r1->_ufiBox = r170;
    r171 = [(id)r1 contentView];
    r172 = [(id)r171 addSubview:r1->_ufiBox];
    r173 = [(id)r1 makeUFIButton:@selector(handleLikeTap)];
    r1->_likeBtn = r173;
    r174 = [(id)r1 makeUFICountLabel];
    r1->_likeCntLbl = r174;
    r175 = [(id)r1 makeUFIButton:@selector(handleCommentTap)];
    r1->_commentBtn = r175;
    r176 = [(id)r1 makeUFICountLabel];
    r1->_commentCntLbl = r176;
    r177 = [(id)r1 makeUFIButton:@selector(handleRepostTap)];
    r1->_repostBtn = r177;
    r178 = [(id)r1 makeUFICountLabel];
    r1->_repostCntLbl = r178;
    r179 = [(id)r1 makeUFIButton:@selector(handleShareTap)];
    r1->_shareBtn = r179;
    r180 = [(id)r1 makeUFICountLabel];
    r1->_shareCntLbl = r180;
    r181 = [(id)r1 makeUFIButton:@selector(handleSaveTap)];
    r1->_saveBtn = r181;
    r182 = [UILabel new];
    r1->_captionLbl = r182;
    r183 = [r1->_captionLbl setNumberOfLines:1];
    r184 = [r1->_captionLbl setLineBreakMode:4];
    r185 = [r1->_captionLbl setUserInteractionEnabled:1];
    r186 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCaptionTap:)];
    r187 = [r1->_captionLbl addGestureRecognizer:r186];
    r188 = [(id)r1 contentView];
    r189 = [(id)r188 addSubview:r1->_captionLbl];
    r190 = [UILabel new];
    r1->_timeLbl = r190;
    r191 = [UIFont systemFontOfSize:r1->_captionLbl weight:@selector(handleCaptionTap:)];
    r192 = [r1->_timeLbl setFont:r191];
    r193 = [(id)r1 contentView];
    r194 = [(id)r193 addSubview:r1->_timeLbl];
    if ((*stack_chk_guard) != UIFontWeightRegular) goto label_0x3fc450;
    return r1;

label_0x3fc450: ;

label_0x3fc42c: ;
    return (id)DYVal();
}

// [0x3fc454..0x3fc4bc]
- (id)makeUFIButton:(SEL)makeUFIButton {
    DYVal r1, r2, r3, r4, r5;
    r1 = [DIHomeUFIButton buttonWithType:0];
    r2 = [(id)r1 imageView];
    r3 = [(id)r2 setContentMode:4];
    r4 = [(id)r1 addTarget:self action:makeUFIButton forControlEvents:64];
    r5 = [self->_ufiBox addSubview:r1];
    return r1;
}

// [0x3fc4bc..0x3fc6b0]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x30, local_0x88;
    DYVal stack_chk_guard, v8;
    r1 = [super prepareForReuse];
    r2 = [self headerBox];
    r3 = [(id)r2 layer];
    r4 = hook_or_fn_0x3f9404(r3, 0);
    r5 = [self subtitleCycleView];
    r6 = [(id)r5 stopCycling];
    r7 = [self mediaHost];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 sublayers];
    r10 = [(id)r9 copy];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x88 count:16];
    if (!r11) goto label_0x3fc5ec;

label_0x3fc5a4: ;
    if ((*v8) == (*CGRectZero)) goto label_0x3fc5b4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x3fc5b4: ;
    r13 = [AVPlayerLayer class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x3fc5d4;
    r15 = [v8[0] removeFromSuperlayer];
    if ((0 + 1) < r11) goto label_0x3fc5a8;
    r16 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x88 count:16];
    if (r16) goto label_0x3fc5a4;
    r17 = [self coverIV];
    r18 = [(id)r17 setImage:0];
    r19 = [self avatarIV];
    r20 = [(id)r19 setImage:0];
    r21 = [self headerBox];
    r22 = [(id)r21 setAlpha:1];
    r23 = [self videoTopGrad];
    r24 = [(id)r23 setOpacity:0];
    r25 = [self mutePillBtn];
    r26 = [(id)r25 setAlpha:1];
    r27 = [self pagePillBlur];
    r28 = [(id)r27 setAlpha:1];
    r29 = [self setAlpha:1];
    r30 = [self setTransform:&local_0x0];
    if ((*stack_chk_guard) != CGAffineTransformIdentity) goto label_0x3fc6ac;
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
    r1 = [UILabel new];
    r2 = [UIFont systemFontOfSize:v2 weight:v3];
    r3 = [(id)r1 setFont:r2];
    r4 = [(id)r1 setAdjustsFontSizeToFitWidth:1];
    r5 = [(id)r1 setMinimumScaleFactor:1];
    r6 = [(id)r1 setLineBreakMode:2];
    r7 = [self->_ufiBox addSubview:r1];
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
    r1 = [self item];
    r2 = [(id)r1 itemID];
    r3 = [item itemID];
    r4 = [(id)r2 isEqualToString:r3];
    r5 = [self setItem:item];
    if ((r4 & 1)) goto label_0x3fc87c;
    r6 = [self mediaHost];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 sublayers];
    r9 = [(id)r8 copy];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (!r10) goto label_0x3fc840;

label_0x3fc7f4: ;

label_0x3fc7f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3fc808;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x3fc808: ;
    r12 = [AVPlayerLayer class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x3fc828;
    r14 = [v8[0] removeFromSuperlayer];
    if ((0 + 1) < r10) goto label_0x3fc7f8;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (r15) goto label_0x3fc7f4;
    r16 = [self coverIV];
    r17 = [(id)r16 setImage:0];
    r18 = [self avatarIV];
    r19 = [(id)r18 setImage:0];
    r20 = hook_or_fn_0x3f5004(self, r12, 0, (v29 - 0x100));
    r21 = hook_or_fn_0x401904(item, r12, 0, (v29 - 0x100));
    r22 = hook_or_fn_0x3f5c30(r20, r12, 0, (v29 - 0x100));
    r23 = hook_or_fn_0x3f50fc(r20, r12, 0, (v29 - 0x100));
    r24 = hook_or_fn_0x3f50a0(r20, r12, 0, (v29 - 0x100));
    if (!(r21 & 1)) goto label_0x3fc8ec;
    r25 = [UIColor whiteColor];
    goto label_0x3fc8f4;
    r26 = [self setBackgroundColor:r22];
    r27 = [self contentView];
    r28 = [(id)r27 setBackgroundColor:r22];
    if (!(r20 & 1)) goto label_0x3fc940;
    goto label_0x3fc958;

label_0x3fc940: ;

label_0x3fc958: ;
    r29 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r30 = [self mediaHost];
    r31 = [(id)r30 setBackgroundColor:r29];
    r32 = [self mediaHost];
    r33 = [(id)r32 setHidden:0];
    r34 = [self headerBox];
    r35 = [(id)r34 superview];
    if (!r21) goto label_0x3fca84;
    r36 = [self mediaHost];
    if (r35 == r36) goto label_0x3fca10;
    r37 = [self mediaHost];
    r38 = [self headerBox];
    r39 = [(id)r37 addSubview:r38];

label_0x3fca10: ;
    r40 = [self mediaHost];
    r41 = [self headerBox];
    r42 = [(id)r40 bringSubviewToFront:r41];
    r43 = [UIColor clearColor];
    r44 = [self headerBox];
    r45 = [(id)r44 setBackgroundColor:r43];
    r46 = [self headerBottomLine];
    r47 = [(id)r46 setHidden:1];
    goto label_0x3fcb2c;

label_0x3fca84: ;
    r48 = [(id)v0 contentView];
    if (r44 == r48) goto label_0x3fcad0;
    r49 = [self contentView];
    r50 = [self headerBox];
    r51 = [(id)r49 addSubview:r50];

label_0x3fcad0: ;
    r52 = [self headerBox];
    r53 = [(id)r52 setBackgroundColor:r22];
    r54 = [self headerBottomLine];
    r55 = [(id)r54 setHidden:0];
    r56 = hook_or_fn_0x3f5718(r20, 0);
    r57 = [self headerBottomLine];
    r58 = [(id)r57 setBackgroundColor:r56];
    r59 = [self videoTopGrad];
    r60 = [(id)r59 setHidden:r56];
    r61 = [item hasActiveStory];
    if ((r61 & 1)) goto label_0x3fcb64;
    r62 = [item isLiving];
    if (!r62) goto label_0x3fcb70;

label_0x3fcb64: ;
    r63 = hook_or_fn_0x45ee4c();
    goto label_0x3fcb74;

label_0x3fcb70: ;

label_0x3fcb74: ;
    r64 = [self avatarRingGrad];
    r65 = [(id)r64 setHidden:r59];
    r66 = [self avatarLiner];
    r67 = [(id)r66 setHidden:r59];
    if ((r59 & 1)) goto label_0x3fcdb8;
    r68 = [item isLiving];
    if (!r68) goto label_0x3fcc84;
    r69 = [UIColor colorWithRed:r59 green:v3 blue:v4 alpha:v5];
    r70 = [(id)r69 CGColor];
    r71 = [UIColor colorWithRed:r59 green:v3 blue:v4 alpha:v5];
    r72 = [(id)r71 CGColor];
    r73 = [UIColor colorWithRed:r59 green:v3 blue:v4 alpha:v5];
    r74 = [(id)r73 CGColor];
    r75 = [NSArray arrayWithObjects:&local_0x218 count:3];
    r76 = [self avatarRingGrad];
    r77 = [(id)r76 setColors:r75];
    goto label_0x3fcda0;

label_0x3fcc84: ;
    r78 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r79 = [(id)r78 CGColor];
    r80 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r81 = [(id)r80 CGColor];
    r82 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r83 = [(id)r82 CGColor];
    r84 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r85 = [(id)r84 CGColor];
    r86 = [r76[0xc48] arrayWithObjects:&local_0x1f8 count:4];
    r87 = [self avatarRingGrad];
    r88 = [(id)r87 setColors:r86];

label_0x3fcdb8: ;
    r89 = [self headerBox];
    r90 = [(id)r89 viewWithTag:0x1e65];
    if (!r90) goto label_0x3fce6c;
    r91 = [item isLiving];
    if (!r91) goto label_0x3fcdf8;
    r92 = hook_or_fn_0x45ee4c(r91, 0x1e65);
    goto label_0x3fcdfc;

label_0x3fcdf8: ;

label_0x3fcdfc: ;
    r93 = [(id)r90 setHidden:v2];
    if (!r21) goto label_0x3fce20;
    r94 = [UIColor blackColor];
    r95 = [(id)r94 CGColor];
    r96 = [(id)r90 layer];
    r97 = [(id)r96 setBorderColor:r95];
    if (!r21) goto label_0x3fce48;
    r98 = [(id)r90 isHidden];
    if ((r98 & 1)) goto label_0x3fce6c;
    r99 = [self headerBox];
    r100 = [(id)r99 bringSubviewToFront:r90];

label_0x3fce6c: ;
    r101 = [self headerBox];
    r102 = [(id)r101 layer];
    r103 = [self avatarRingGrad];
    r104 = [(id)r103 frame];
    r105 = [item isLiving];
    if (!r105) goto label_0x3fceb8;
    r106 = hook_or_fn_0x45ee4c(r105);
    goto label_0x3fcebc;

label_0x3fceb8: ;

label_0x3fcebc: ;
    r107 = hook_or_fn_0x3f9404(r102);
    if (!r21) goto label_0x3fcef4;
    r108 = [UIColor clearColor];

label_0x3fcef4: ;
    r109 = [self avatarLiner];
    r110 = [(id)r109 setBackgroundColor:r108];
    if (!r21) goto label_0x3fcf6c;
    r111 = [self avatarIV];
    r112 = [(id)r111 layer];
    r113 = [(id)r112 setBorderWidth:0.5];
    r114 = [UIColor colorWithWhite:r108 alpha:v3];
    goto label_0x3fcfdc;

label_0x3fcf6c: ;
    r115 = [self avatarIV];
    r116 = [(id)r115 layer];
    r117 = [(id)r116 setBorderWidth:0.5];
    r118 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3fcfdc: ;
    r119 = [(id)v0 CGColor];
    r120 = [self avatarIV];
    r121 = [(id)r120 layer];
    r122 = [(id)r121 setBorderColor:r119];
    r123 = [item authorName];
    r124 = [self nameLbl];
    r125 = [(id)r124 setText:r123];
    r126 = [self nameLbl];
    r127 = [(id)r126 setTextColor:r23];
    r128 = [item isVerified];
    r129 = [self verifiedIV];
    r130 = [(id)r129 setHidden:r23];
    if (!r21) goto label_0x3fd0a8;
    r131 = [UIColor whiteColor];
    goto label_0x3fd0c8;

label_0x3fd0a8: ;
    r132 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r133 = [self verifiedIV];
    r134 = [(id)r133 setTintColor:r132];
    r135 = [self subtitleCycleView];
    r136 = [item musicText];
    if (!r21) goto label_0x3fd130;
    r137 = [UIColor colorWithWhite:r132 alpha:v3];
    r138 = [(id)r135 configureWithMusicText:r136 color:r137];
    if (!r21) goto label_0x3fd140;
    r139 = [self headerMoreBtn];
    r140 = [(id)r139 setTintColor:r23];
    r141 = [self refreshFollowButtonDark:r20];
    r142 = hook_or_fn_0x3f5774(r20, r20, r137);
    r143 = [self avatarIV];
    r144 = [(id)r143 setBackgroundColor:r142];
    r145 = [self avatarIV];
    r146 = [item authorAvatarURLs];
    r147 = hook_or_fn_0x3f9028(r145, r146, r142, r137);
    r148 = [item isAlbum];
    if (!r148) goto label_0x3fd480;
    r149 = [item albumImageURLGroups];
    r150 = [(id)r149 count];
    if (r150 < 2) goto label_0x3fd480;
    r151 = [self carouselSV];
    r152 = [(id)r151 subviews];
    r153 = [(id)r152 copy];
    r154 = [(id)r153 countByEnumeratingWithState:&local_0x70 objects:&local_0x178 count:16];
    if (!r154) goto label_0x3fd278;

label_0x3fd244: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x3fd254;
    r155 = DY_SDK_CALL(objc_enumerationMutation, r153);

label_0x3fd254: ;
    r156 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r154) goto label_0x3fd248;
    r157 = [(id)r153 countByEnumeratingWithState:&local_0x70 objects:&local_0x178 count:16];
    if (r157) goto label_0x3fd244;

label_0x3fd278: ;
    r158 = [self coverIV];
    r159 = [(id)r158 setHidden:1];
    r160 = [self carouselSV];
    r161 = [(id)r160 setHidden:0];
    r162 = [self carouselSV];
    r163 = [(id)r162 setContentOffset:0];
    r164 = [self pagePillBlur];
    r165 = [(id)r164 setHidden:0];
    r166 = [item albumImageURLGroups];
    r167 = [(id)r166 count];
    r168 = [NSString stringWithFormat:@"1/%lu"];
    r169 = [self pagePillLbl];
    r170 = [(id)r169 setText:r168];
    r171 = [self pageDots];
    r172 = [(id)r171 setHidden:0];
    r173 = [item albumImageURLGroups];
    r174 = [(id)r173 count];
    r175 = [self pageDots];
    r176 = [(id)r175 setNumberOfPages:((r174 < 10) ? r174 : 10)];
    r177 = [self pageDots];
    r178 = [(id)r177 setCurrentPage:0];
    r179 = [item musicPlayURLs];
    r180 = [(id)r179 count];
    r181 = [self mutePillBtn];
    r182 = [(id)r181 setHidden:(r180 == 0)];

label_0x3fd3e8: ;
    r183 = [item albumImageURLGroups];
    r184 = [(id)r183 count];
    if (0 >= r184) goto label_0x3fd628;
    r185 = [UIImageView new];
    r186 = [(id)r185 setTag:(0 + 0x1f4)];
    r187 = [(id)r185 setContentMode:2];
    r188 = [(id)r185 setClipsToBounds:1];
    r189 = [item albumImageURLGroups];
    r190 = [(id)r189 objectAtIndexedSubscript:0];
    r191 = hook_or_fn_0x3f9028(r185, r190, 0);
    r192 = [self carouselSV];
    r193 = [(id)r192 addSubview:r185];
    goto label_0x3fd3e8;

label_0x3fd480: ;
    r194 = [self carouselSV];
    r195 = [(id)r194 subviews];
    r196 = [(id)r195 count];
    if (!r196) goto label_0x3fd530;
    r197 = [self carouselSV];
    r198 = [(id)r197 subviews];
    r199 = [(id)r198 copy];
    r200 = [(id)r199 countByEnumeratingWithState:&local_0x30 objects:&local_0xf8 count:16];
    if (!r200) goto label_0x3fd52c;

label_0x3fd4f8: ;
    if ((*v8) == (*v8)) goto label_0x3fd508;
    r201 = DY_SDK_CALL(objc_enumerationMutation, r199);

label_0x3fd508: ;
    r202 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r200) goto label_0x3fd4fc;
    r203 = [(id)r199 countByEnumeratingWithState:&local_0x30 objects:&local_0xf8 count:16];
    if (r203) goto label_0x3fd4f8;

label_0x3fd530: ;
    r204 = [self coverIV];
    r205 = [(id)r204 setHidden:0];
    r206 = [self carouselSV];
    r207 = [(id)r206 setHidden:1];
    r208 = [self pagePillBlur];
    r209 = [(id)r208 setHidden:1];
    r210 = [self pageDots];
    r211 = [(id)r210 setHidden:1];
    r212 = [item videoPlayURLs];
    r213 = [(id)r212 count];
    if (!r213) goto label_0x3fd5b8;
    goto label_0x3fd5d4;

label_0x3fd5b8: ;
    r214 = [item musicPlayURLs];
    r215 = [(id)r214 count];

label_0x3fd5d4: ;
    r216 = [self mutePillBtn];
    r217 = [(id)r216 setHidden:(r215 == 0)];
    if (r213) goto label_0x3fd5f4;
    r218 = [self coverIV];
    r219 = [item coverURLs];
    r220 = hook_or_fn_0x3f9028(r218, r219, (r215 == 0));
    r221 = [item userMuteOverride];
    if (r221 != 1) goto label_0x3fd640;
    goto label_0x3fd660;
    r222 = [item userMuteOverride];
    if (r222 == -1) goto label_0x3fd65c;
    r223 = hook_or_fn_0x45e618(r222, r219, 0);
    goto label_0x3fd660;

label_0x3fd65c: ;

label_0x3fd660: ;
    r224 = [self updateMuteIcon:v2];
    r225 = [self refreshUFIDark:r20];
    r226 = [self mediaHost];
    r227 = [item itemID];
    r228 = hook_or_fn_0x44952c(r226, r227, r20);
    r229 = [self contentView];
    r230 = [(id)r229 bounds];
    r231 = DY_SDK_CALL(CGRectGetWidth, r230, r227, r20);
    if (d0 > 80) goto label_0x3fd6e8;
    r232 = UIScreen.mainScreen;
    r233 = [(id)r232 bounds];
    goto label_0x3fd704;

label_0x3fd6e8: ;
    r234 = [self contentView];
    r235 = [(id)r234 bounds];
    r236 = DY_SDK_CALL(CGRectGetWidth, r235);
    r237 = [item captionText];
    r238 = [(id)r237 length];
    r239 = [self captionLbl];
    r240 = [(id)r239 setHidden:(r238 == 0)];
    r241 = [item captionExpanded];
    r242 = [self captionLbl];
    r243 = [(id)r242 setNumberOfLines:r237];
    r244 = [self captionLbl];
    r245 = [(id)r244 setLineBreakMode:0];
    r246 = [DIInsHomePostCell attributedCaptionForItem:item dark:r20 maxWidth:v4];
    r247 = [self captionLbl];
    r248 = [(id)r247 setAttributedText:r246];
    r249 = [item formattedTime];
    r250 = [self timeLbl];
    r251 = [(id)r250 setText:((r249 == 0) ? @"" : r249)];
    r252 = [self timeLbl];
    r253 = [(id)r252 setTextColor:r24];
    r254 = [self setNeedsLayout];
    if ((*stack_chk_guard) != @"") goto label_0x3fd84c;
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
    r1 = [self item];
    r2 = hook_or_fn_0x401904(r1, v30, refreshFollowButtonDark);
    r3 = [self item];
    r4 = [(id)r3 isFollowed];
    r5 = [self followBtn];
    r6 = [(id)r5 setHidden:0];
    r7 = [self followBtn];
    r8 = [(id)r7 setTitle:((r4 != 0) ? @"已关注" : @"关注") forState:0];
    if (!r2) goto label_0x3fd90c;
    if (!r4) goto label_0x3fd95c;
    r9 = [UIColor colorWithWhite:((r4 != 0) ? @"已关注" : @"关注") alpha:0];
    goto label_0x3fd974;

label_0x3fd90c: ;
    r10 = [self followBtn];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setBorderWidth:0.0];
    if (!r9) goto label_0x3fda3c;
    goto label_0x3fda54;

label_0x3fd95c: ;
    r13 = [(id)v0 clearColor];

label_0x3fd974: ;
    r14 = [self followBtn];
    r15 = [(id)r14 setBackgroundColor:r13];
    r16 = [self followBtn];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 setBorderWidth:1.25];
    r19 = [UIColor colorWithWhite:r13 alpha:v3];
    r20 = [(id)r19 CGColor];
    r21 = [self followBtn];
    r22 = [(id)r21 layer];
    r23 = [(id)r22 setBorderColor:r20];
    r24 = [self followBtn];
    r25 = [UIColor whiteColor];
    goto label_0x3fdab8;

label_0x3fda3c: ;

label_0x3fda54: ;
    r26 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r27 = [(id)r25 followBtn];
    r28 = [(id)r27 setBackgroundColor:r26];
    if (!(r20 & 1)) goto label_0x3fda98;
    r29 = hook_or_fn_0x3f50a0(r24, r26);
    goto label_0x3fdaa4;

label_0x3fda98: ;
    r30 = hook_or_fn_0x3f50fc();
    r31 = [(id)r25 followBtn];
    r32 = [(id)r31 setTitleColor:r30 forState:0];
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
    r2 = [self item];
    r3 = [(id)r2 itemID];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x3fdb54;
    r5 = [self item];
    r6 = [(id)r5 itemID];
    r7 = hook_or_fn_0x444e6c(r6, v30, refreshUFIDark);
    goto label_0x3fdb58;

label_0x3fdb54: ;
    r8 = [self item];
    r9 = [(id)r8 isLiked];
    if (!r9) goto label_0x3fdbb0;
    r10 = hook_or_fn_0x45ed8c(r8);
    if (!r10) goto label_0x3fdc08;
    r11 = [self item];
    r12 = [(id)r11 likedPresetIdx];
    goto label_0x3fdc0c;

label_0x3fdbb0: ;
    r13 = [self likeBtn];
    r14 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_01_0x5d3f87.png */ &kAsset_0x5d3f87, 0x417);
    r15 = [(id)r13 setImage:r14 forState:0];
    r16 = [self likeBtn];
    r17 = [(id)r16 setTintColor:r1];
    goto label_0x3fdd98;

label_0x3fdc08: ;

label_0x3fdc0c: ;
    r18 = [self likeBtn];
    r19 = [self item];
    r20 = [(id)r19 likedPresetIdx];
    if (g_data_0x88fba0 != -1) goto label_0x3fdc68;
    if (!0) goto label_0x3fdc80;

label_0x3fdc4c: ;
    tmp21 = (((r20 - (9 + (9 << 3))) < 0) ? ((r20 - (9 + (9 << 3))) + 9) : (r20 - (9 + (9 << 3))));
    goto label_0x3fdc84;

label_0x3fdc68: ;
    r22 = DY_SDK_CALL(dispatch_once, 0x88fba0, __global_block_0x40272c);
    if (0) goto label_0x3fdc4c;

label_0x3fdc80: ;

label_0x3fdc84: ;
    r23 = [NSString stringWithFormat:@"solid_heart_%ld_%.0f"];
    r24 = [(id)g_data_0x88fb98 objectForKey:r23];
    if (!r24) goto label_0x3fdcd8;
    goto label_0x3fdd7c;

label_0x3fdcd8: ;
    r25 = [UIGraphicsImageRendererFormat preferredFormat];
    r26 = [(id)r25 setOpaque:0];
    r27 = [[UIGraphicsImageRenderer alloc] initWithSize:r25 format:v3];
    r28 = [(id)r27 imageWithActions:&local_0x68];
    r29 = [(id)r28 imageWithRenderingMode:1];
    if (!r29) goto label_0x3fdd74;
    r30 = [(id)g_data_0x88fb98 setObject:r29 forKey:r23];
    r31 = [(id)r18 setImage:r29 forState:0];
    r32 = [self commentBtn];
    r33 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_07_0x5d57ba.png */ &kAsset_0x5d57ba, 802, r29, 0);
    r34 = [(id)r32 setImage:r33 forState:0];
    r35 = [self commentBtn];
    r36 = [(id)r35 setTintColor:r1];
    r37 = [self repostBtn];
    if (!0) goto label_0x3fde54;
    if (!0x88ed50[((refreshUFIDark != 0) ? 0xe60 : 0xe58)]) goto label_0x3fde98;
    goto label_0x3fdf9c;

label_0x3fde54: ;
    r38 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_08_0x5d5adc.png */ &kAsset_0x5d5adc, 636);
    r39 = [(id)r37 setImage:r38 forState:0];
    r40 = [self repostBtn];
    r41 = [(id)r40 setTintColor:r1];
    goto label_0x3fdfb0;
    if (!(refreshUFIDark & 1)) goto label_0x3fdec4;
    r42 = [UIColor whiteColor];
    goto label_0x3fdef0;

label_0x3fdec4: ;
    r43 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3fdef0: ;
    r44 = [UIGraphicsImageRendererFormat preferredFormat];
    r45 = [(id)r44 setOpaque:0];
    r46 = [[UIGraphicsImageRenderer alloc] initWithSize:r44 format:v3];
    r47 = [(id)r46 imageWithActions:&local_0x68];
    r48 = [(id)r47 imageWithRenderingMode:1];
    *v8 = r48;
    r49 = [(id)r40 setImage:r48 forState:0];
    r50 = [self shareBtn];
    r51 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_09_0x5d5d58.png */ &kAsset_0x5d5d58, 963, r48, 0);
    r52 = [(id)r50 setImage:r51 forState:0];
    r53 = [self shareBtn];
    r54 = [(id)r53 setTintColor:r1];
    r55 = [self item];
    r56 = [(id)r55 isCollected];
    r57 = [self saveBtn];
    if (!r56) goto label_0x3fe06c;
    if (!0x88ed50[((refreshUFIDark != 0) ? 0xe70 : 0xe68)]) goto label_0x3fe0b0;
    goto label_0x3fe198;

label_0x3fe06c: ;
    r58 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_10_0x5d611b.png */ &kAsset_0x5d611b, 596);
    r59 = [(id)r57 setImage:r58 forState:0];
    r60 = [self saveBtn];
    r61 = [(id)r60 setTintColor:r1];
    goto label_0x3fe1a8;
    if (!(refreshUFIDark & 1)) goto label_0x3fe0d8;
    r62 = [UIColor whiteColor];
    goto label_0x3fe104;

label_0x3fe0d8: ;
    r63 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r64 = [UIGraphicsImageRendererFormat preferredFormat];
    r65 = [(id)r64 setOpaque:0];
    r66 = [[UIGraphicsImageRenderer alloc] initWithSize:r64 format:v3];
    r67 = [(id)r66 imageWithActions:&local_0x68];
    r68 = [(id)r67 imageWithRenderingMode:1];
    g_data_0x88fbb8 = r68;
    r69 = [(id)r60 setImage:r68 forState:0];
    r70 = hook_or_fn_0x45ee1c(r60, r68, 0);
    if (!r70) goto label_0x3fe1d8;
    r71 = [self item];
    r72 = [(id)r71 repostCount];
    goto label_0x3fe1dc;

label_0x3fe1d8: ;

label_0x3fe1dc: ;
    r73 = [self item];
    r74 = [(id)r73 diggCount];
    r75 = hook_or_fn_0x3f5154(r74);
    r76 = [self likeCntLbl];
    r77 = [(id)r76 setText:r75];
    r78 = [self item];
    r79 = [(id)r78 commentCount];
    r80 = hook_or_fn_0x3f5154(r79, r75);
    r81 = [self commentCntLbl];
    r82 = [(id)r81 setText:r80];
    r83 = hook_or_fn_0x3f5154(0, r80);
    r84 = [self repostCntLbl];
    r85 = [(id)r84 setText:r83];
    r86 = [self item];
    r87 = [(id)r86 shareCount];
    r88 = hook_or_fn_0x3f5154(r87, r83);
    r89 = [self shareCntLbl];
    r90 = [(id)r89 setText:r88];
    r91 = [self likeCntLbl];
    r92 = [self commentCntLbl];
    r93 = [self repostCntLbl];
    r94 = [self shareCntLbl];
    r95 = [NSArray arrayWithObjects:&local_0xa0 count:4];
    r96 = [(id)r95 countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (!r96) goto label_0x3fe3a0;

label_0x3fe36c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3fe37c;
    r97 = DY_SDK_CALL(objc_enumerationMutation, r95);

label_0x3fe37c: ;
    r98 = [v8[0] setTextColor:r1];
    if ((0 + 1) < r96) goto label_0x3fe370;
    r99 = [(id)r95 countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (r99) goto label_0x3fe36c;
    if ((*stack_chk_guard) != v8) goto label_0x3fe3b8;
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
    r1 = [self item];
    if (!r1) goto label_0x3fe440;
    r2 = [self mediaHost];
    r3 = [self item];
    r4 = [(id)r3 itemID];
    r5 = hook_or_fn_0x44952c(r2, r4);
    r6 = hook_or_fn_0x3f5004(self, r4);
    r7 = [self refreshUFIDark:r6];
    [self setNeedsLayout];
    return;

label_0x3fe440: ;
    return;
}

// [0x3fe448..0x3fe52c]
- (void)updateMuteIcon:(BOOL)updateMuteIcon {
    DYVal r1, r2, r3, r4, r5, r6;
    if (g_data_0x88fa70) goto label_0x3fe4a8;
    r1 = [UIColor whiteColor];
    r2 = hook_or_fn_0x41bddc(1, r1, updateMuteIcon);
    g_data_0x88fa70 = r2;

label_0x3fe4a8: ;
    if (g_data_0x88fa78) goto label_0x3fe4ec;
    r3 = [UIColor whiteColor];
    r4 = hook_or_fn_0x41bddc(0, r3);
    g_data_0x88fa78 = r4;

label_0x3fe4ec: ;
    r5 = [self mutePillBtn];
    r6 = [(id)r5 setImage:0x88ed50[((updateMuteIcon != 0) ? 0xd20 : 0xd28)] forState:0];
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
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    if (d8 > 80) goto label_0x3fefe8;
    r5 = [self item];
    if (!r5) goto label_0x3fefe8;
    r6 = [self item];
    r7 = hook_or_fn_0x401904(r6, @selector(layoutSubviews));
    r8 = [self item];
    r9 = [DIInsHomePostCell mediaHeightForItem:r8 width:v3];
    r10 = [self mediaHost];
    r11 = [(id)r10 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r12 = [self mediaHost];
    r13 = [(id)r12 bounds];
    r14 = [self coverIV];
    r15 = [(id)r14 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r16 = [self mediaHost];
    r17 = [(id)r16 bounds];
    r18 = [self carouselSV];
    r19 = [(id)r18 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r20 = [self carouselSV];
    r21 = [(id)r20 isHidden];
    if (!(r21 & 1)) goto label_0x3fedec;
    r22 = [CATransaction begin];
    r23 = [CATransaction setDisableActions:1];
    r24 = [self videoTopGrad];
    r25 = [(id)r24 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r26 = [self avatarRingGrad];
    r27 = [(id)r26 setFrame:CGRectMake(7, 7.2, 39.6, d3)];
    r28 = [self avatarRingGrad];
    r29 = [(id)r28 bounds];
    r30 = [self avatarRingMask];
    r31 = [(id)r30 setFrame:CGRectMake(7, 7.2, 39.6, d3)];
    r32 = [self avatarRingGrad];
    r33 = [(id)r32 isHidden];
    if ((r33 & 1)) goto label_0x3fe7d8;
    r34 = [self avatarRingMask];
    r35 = [(id)r34 path];
    if (r35) goto label_0x3fe7dc;
    r36 = [self avatarRingGrad];
    r37 = [(id)r36 bounds];
    r38 = DY_SDK_CALL(CGRectInset, r37, @selector(layoutSubviews), 1);
    r39 = [UIBezierPath bezierPathWithOvalInRect:1];
    r40 = [(id)r39 CGPath];
    r41 = [self avatarRingMask];
    r42 = [(id)r41 setPath:r40];

label_0x3fe7dc: ;
    r43 = [CATransaction commit];
    r44 = [self headerBox];
    r45 = [(id)r44 setFrame:CGRectMake(0.0, 0.0, d2, 54)];
    r46 = [self headerBottomLine];
    r47 = [(id)r46 setFrame:CGRectMake(0.0, 53.67, d2, 0.33)];
    r48 = [self avatarLiner];
    r49 = [(id)r48 setFrame:CGRectMake(9.3, 9.5, 35, 0.33)];
    r50 = [self avatarIV];
    r51 = [(id)r50 setFrame:CGRectMake(10.67, 11, 32, 0.33)];
    r52 = [self headerBox];
    r53 = [(id)r52 viewWithTag:0x1e65];
    if (!r53) goto label_0x3fe8e0;
    r54 = [(id)r53 setFrame:CGRectMake(14.5, 37.5, 24.5, 11)];
    r55 = [self headerMoreBtn];
    r56 = [(id)r55 setFrame:CGRectMake(-44, 0.0, 44, 54)];
    r57 = [self item];
    r58 = [(id)r57 isFollowed];
    r59 = [self followBtn];
    r60 = [(id)r59 setFrame:CGRectMake(((d8 + -44) - d11), 11, 44, 32)];
    r61 = [self followBtn];
    r62 = [(id)r61 frame];
    r63 = DY_SDK_CALL(CGRectGetMinX, r62, 0x1e65);
    r64 = [self nameLbl];
    r65 = [(id)r64 sizeThatFits:0x1e65];
    r66 = [self verifiedIV];
    r67 = [(id)r66 isHidden];
    r68 = [self nameLbl];
    r69 = [(id)r68 setFrame:CGRectMake(16, 11, 44, 18)];
    r70 = [self nameLbl];
    r71 = [(id)r70 frame];
    r72 = DY_SDK_CALL(CGRectGetMaxX, r71, 0x1e65);
    r73 = [self verifiedIV];
    r74 = [(id)r73 setFrame:CGRectMake(16, 14, 12, 12)];
    r75 = [self subtitleCycleView];
    r76 = [(id)r75 setFrame:CGRectMake(16, 29, 12, 16)];
    r77 = [self pagePillBlur];
    r78 = [(id)r77 setFrame:CGRectMake(-48, 14, 34, 26)];
    r79 = [self pagePillBlur];
    r80 = [(id)r79 bounds];
    r81 = [self pagePillLbl];
    r82 = [(id)r81 setFrame:CGRectMake(-48, 14, 34, 26)];
    r83 = [self mutePillBtn];
    r84 = [(id)r83 setFrame:CGRectMake(-40, 14, 26, 26)];
    r85 = [self mediaHost];
    r86 = [(id)r85 frame];
    r87 = DY_SDK_CALL(CGRectGetMaxY, r86, 0x1e65);
    r88 = [self pageDots];
    r89 = [(id)r88 isHidden];
    if ((r89 & 1)) goto label_0x3feb98;
    r90 = [self pageDots];
    r91 = [(id)r90 setFrame:CGRectMake(0.0, 14, 26, 18)];

label_0x3feb98: ;
    r92 = [self ufiBox];
    r93 = [(id)r92 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r94 = [self likeBtn];
    r95 = [self commentBtn];
    r96 = [self repostBtn];
    r97 = [self shareBtn];
    r98 = [NSArray arrayWithObjects:&local_0x40 count:4];
    r99 = [self likeCntLbl];
    r100 = [self commentCntLbl];
    r101 = [self repostCntLbl];
    r102 = [self shareCntLbl];
    r103 = [NSArray arrayWithObjects:&local_0x20 count:4];
    r104 = [(id)r98 count];
    if (0 >= r104) goto label_0x3fed94;
    r105 = [(id)r98 objectAtIndexedSubscript:0];
    r106 = [(id)r103 objectAtIndexedSubscript:0];
    r107 = [(id)r105 setFrame:CGRectMake(0.0, 0.0, 40, d3)];
    r108 = [(id)r106 text];
    r109 = [(id)r108 length];
    if (!r109) goto label_0x3fed78;
    r110 = [(id)r106 sizeThatFits:0];
    r111 = [(id)r106 setHidden:0];
    r112 = [(id)r106 setFrame:CGRectMake(96, 15, 40, 18)];
    goto label_0x3fed80;
    r113 = [(id)r106 setHidden:1];

label_0x3fed80: ;
    goto label_0x3fecd8;

label_0x3fed94: ;
    r114 = [self saveBtn];
    r115 = [(id)r114 setFrame:CGRectMake(d0, 0.0, 40, d3)];
    r116 = [self captionLbl];
    r117 = [(id)r116 isHidden];
    if (!r117) goto label_0x3fee98;
    goto label_0x3fef1c;

label_0x3fedec: ;
    r118 = [self item];
    r119 = [(id)r118 albumImageURLGroups];
    r120 = [(id)r119 count];
    r121 = [self carouselSV];
    r122 = [(id)r121 setContentSize:v2];
    if (!r120) goto label_0x3fe6a4;

label_0x3fee48: ;
    r123 = [self carouselSV];
    r124 = [(id)r123 viewWithTag:(0 + 0x1f4)];
    r125 = [(id)r124 setFrame:CGRectMake(d0, 0.0, d2, d3)];
    if ((r120 - 1)) goto label_0x3fee48;
    goto label_0x3fe6a4;

label_0x3fee98: ;
    r126 = [self item];
    r127 = [(id)r126 captionText];
    r128 = [(id)r127 length];
    if (!r128) goto label_0x3fef1c;
    r129 = [self item];
    r130 = [(id)r129 captionExpanded];
    if (!(r130 & 1)) goto label_0x3fef70;
    r131 = [self captionLbl];
    r132 = [(id)r131 sizeThatFits:v2];
    goto label_0x3fef78;
    r133 = [self captionLbl];
    r134 = [(id)r133 setFrame:CGRectMake(20, 1.79769e+308, d2, d3)];
    r135 = [self timeLbl];
    r136 = [(id)r135 setFrame:CGRectMake(12, 1.79769e+308, d2, 17)];
    goto label_0x3fefd8;
    r137 = [self captionLbl];
    r138 = [(id)r137 setFrame:CGRectMake(12, 1.79769e+308, d2, 17)];
    r139 = [self captionLbl];
    r140 = [(id)r139 frame];
    r141 = DY_SDK_CALL(CGRectGetMaxY, r140);
    r142 = [self timeLbl];
    r143 = [(id)r142 setFrame:CGRectMake(12, 4, d2, 17)];

label_0x3fefe8: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3ff00c;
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
    r1 = [self carouselSV];
    if (scrollViewDidScroll != r1) goto label_0x3ff178;
    r2 = [self item];
    r3 = [(id)r2 albumImageURLGroups];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x3ff17c;
    r5 = [self item];
    r6 = [(id)r5 albumImageURLGroups];
    r7 = [(id)r6 count];
    r8 = [scrollViewDidScroll contentOffset];
    r9 = scrollViewDidScroll.bounds;
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, v30, scrollViewDidScroll);
    r11 = [self pageDots];
    r12 = [(id)r11 numberOfPages];
    r13 = [self pageDots];
    r14 = [(id)r13 setCurrentPage:(((r7 - 1) < (r12 - 1)) ? (r7 - 1) : (r12 - 1))];
    r15 = [self item];
    r16 = [(id)r15 albumImageURLGroups];
    r17 = [(id)r16 count];
    r18 = [NSString stringWithFormat:@"%ld/%lu"];
    r19 = [self pagePillLbl];
    r20 = [(id)r19 setText:r18];

label_0x3ff17c: ;
    return;

label_0x3ff178: ;
    return;
}

// [0x3ff188..0x3ff218]
- (void)handleAuthorTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self item];
    if (!r1) goto label_0x3ff210;
    r2 = [self item];
    r3 = [(id)r2 authorUID];
    r4 = [self item];
    r5 = [(id)r4 authorSecUID];
    r6 = hook_or_fn_0x3fac0c(r3, r5);
    return;

label_0x3ff210: ;
    return;
}

// [0x3ff218..0x3ff2c8] // Keys: DYInsConfirmFollow
- (void)handleFollowTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = [self item];
    if (!r1) goto label_0x3ff2ac;
    *&local_0x28 = /* weak */ self;
    r2 = [self item];
    r3 = [(id)r2 isFollowed];
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r3 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x0);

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
    r1 = [self item];
    if (!r1) goto label_0x3ff36c;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self item];
    r5 = hook_or_fn_0x401a5c(r4, 0);
    if ((r5 & 1)) goto label_0x3ff360;
    r6 = [self onMoreMenu];
    if (!r6) goto label_0x3ff36c;
    r7 = [self onMoreMenu];
    r8 = [self item];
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
    r1 = [self item];
    if (!r1) goto label_0x3ff400;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self onMuteToggle];
    if (!r4) goto label_0x3ff400;
    r5 = [self onMuteToggle];
    r6 = [self item];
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
    r1 = [self item];
    if (!r1) goto label_0x3ff5a0;
    r2 = hook_or_fn_0x45c7b8(r1, handleLongPressMedia);
    if (!r2) goto label_0x3ff5a0;
    r3 = [handleLongPressMedia state];
    if (r3 != 1) goto label_0x3ff508;
    r4 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r5 = [(id)r4 impactOccurred];
    r6 = [self onLongPressHold];
    if (!r6) goto label_0x3ff4ac;
    r7 = [self onLongPressHold];
    r8 = [self item];
    (r7[0x10])(r7, r8, 1);
    return;

label_0x3ff4ac: ;
    r9 = [self item];
    r10 = hook_or_fn_0x401904(r9);
    goto label_0x3ff59c;
    r11 = [handleLongPressMedia state];
    if (r11 == 3) goto label_0x3ff52c;
    r12 = [handleLongPressMedia state];
    if (r12 == 4) goto label_0x3ff52c;
    r13 = [handleLongPressMedia state];
    if (r13 != 5) goto label_0x3ff5a0;

label_0x3ff52c: ;
    r14 = [self onLongPressHold];
    if (!r14) goto label_0x3ff578;
    r15 = [self onLongPressHold];
    r16 = [self item];
    (r15[0x10])(r15, r16, 0);
    return;
    r17 = [UIView animateWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];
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
    r1 = [self onOpenVideo];
    if (!r1) goto label_0x3ff628;
    r2 = [self item];
    if (!r2) goto label_0x3ff628;
    r3 = [self onOpenVideo];
    r4 = [self item];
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
    r1 = [self item];
    if (!r1) goto label_0x3ff784;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r3 = [(id)r2 impactOccurred];
    r4 = [self window];
    if (!r4) goto label_0x3ff6a8;
    r5 = [self window];
    r6 = [handleDoubleTapMedia locationInView:r5];
    goto label_0x3ff6ac;
    r7 = [self item];
    r8 = [(id)r7 isLiked];
    if ((r8 & 1)) goto label_0x3ff720;
    r9 = [self item];
    r10 = [(id)r9 setIsLiked:1];
    r11 = [self item];
    r12 = [(id)r11 diggCount];
    r13 = [(id)r11 setDiggCount:(r12 + 1)];
    r14 = [self item];
    r15 = hook_or_fn_0x4014f0(r14, 1, (r12 + 1));
    *&local_0x28 = /* weak */ self;
    r16 = [self likeBtn];
    r17 = [(id)r16 imageView];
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
    r1 = [self item];
    if (!r1) goto label_0x3ff838;
    *&local_0x28 = /* weak */ self;
    r2 = [self item];
    r3 = [(id)r2 isLiked];
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r3 != 0) ? @"确认取消点赞？" : @"确认点赞？"), &local_0x0);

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
    r1 = [self onCommentTap];
    if (!r1) goto label_0x3ff8e0;
    r2 = [self item];
    if (!r2) goto label_0x3ff8e0;
    r3 = [self onCommentTap];
    r4 = [self item];
    r5 = [self commentBtn];
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x3ff8e0: ;
    return;
}

// [0x3ff8e8..0x3ff97c]
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self onShareTap];
    if (!r1) goto label_0x3ff974;
    r2 = [self item];
    if (!r2) goto label_0x3ff974;
    r3 = [self onShareTap];
    r4 = [self item];
    r5 = [self shareBtn];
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
    r1 = [self item];
    if (!r1) goto label_0x3ffa8c;
    r2 = [self item];
    r3 = [(id)r2 itemID];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x3ffa8c;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r6 = [(id)r5 impactOccurred];
    r7 = hook_or_fn_0x45ede0(r5, v30, 0);
    r8 = [self item];
    r9 = [(id)r8 itemID];
    r10 = hook_or_fn_0x444e6c(r9, v30, 0);
    *(v29 - 0x38) = /* weak */ self;
    r11 = [self repostBtn];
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
    r1 = [self item];
    if (!r1) goto label_0x3ffb38;
    *&local_0x28 = /* weak */ self;
    r2 = [self item];
    r3 = [(id)r2 isCollected];
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((r3 != 0) ? @"确认取消收藏？" : @"确认收藏？"), &local_0x0);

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
    r1 = [self item];
    if (!r1) goto label_0x3ffe38;
    r2 = [self item];
    r3 = [(id)r2 captionText];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x3ffe38;
    r5 = [self item];
    r6 = [(id)r5 captionExpanded];
    r7 = [self item];
    if (!(r6 & 1)) goto label_0x3ffbf8;
    r8 = [(id)r7 captionText];
    r9 = [(id)r8 length];
    goto label_0x3ffc00;

label_0x3ffbf8: ;
    r10 = [(id)v0 collapsedVisibleLen];
    r11 = [self captionLbl];
    r12 = [self captionLbl];
    r13 = [handleCaptionTap locationInView:r12];
    r14 = [self item];
    r15 = [(id)r14 textLinks];
    r16 = hook_or_fn_0x4006b0(r11, r15, r10);
    if (!r16) goto label_0x3ffc8c;
    r17 = hook_or_fn_0x4008dc(r16, r15, r10);
    goto label_0x3ffe34;

label_0x3ffc8c: ;
    r18 = [self item];
    r19 = [(id)r18 captionExpanded];
    if (!r19) goto label_0x3ffcac;
    goto label_0x3ffcd0;

label_0x3ffcac: ;
    r20 = [self item];
    r21 = [(id)r20 captionTruncated];
    if (!r21) goto label_0x3ffe34;

label_0x3ffcd0: ;
    r22 = [self item];
    r23 = [(id)r22 captionExpanded];
    r24 = [self item];
    r25 = [(id)r24 setCaptionExpanded:v2];
    r26 = [self superview];
    if (!r26) goto label_0x3ffd48;

label_0x3ffd1c: ;
    r27 = [UITableView class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27);
    if ((r28 & 1)) goto label_0x3ffd48;
    r29 = [(id)r26 superview];
    if (r29) goto label_0x3ffd1c;

label_0x3ffd48: ;
    r30 = [self contentView];
    r31 = [(id)r30 bounds];
    r32 = DY_SDK_CALL(CGRectGetWidth, r31);
    r33 = [self item];
    r34 = [(id)r33 captionExpanded];
    r35 = [self captionLbl];
    r36 = [(id)r35 setNumberOfLines:r24];
    r37 = [self item];
    r38 = hook_or_fn_0x3f5004(self, r24);
    r39 = [DIInsHomePostCell attributedCaptionForItem:r37 dark:r38 maxWidth:v4];
    r40 = [self captionLbl];
    r41 = [(id)r40 setAttributedText:r39];
    r42 = [UITableView class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r42, r39, r38);
    if (!(r43 & 1)) goto label_0x3ffe30;
    r44 = [(id)r29 beginUpdates];
    r45 = [self setNeedsLayout];
    r46 = [(id)r29 endUpdates];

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

// [0x4005d4..0x4006b0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x402750..0x4027ec]
+ (double)mediaHeightForItem:(id)mediaHeightForItem width:(double)width {
    DYVal r1, r2, r3;
    double d8 = 0.0, d9 = 0.0;
    r1 = [mediaHeightForItem mediaAspectRatio];
    if (mediaHeightForItem <= 0.1) goto label_0x402788;
    r2 = [mediaHeightForItem mediaAspectRatio];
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
    r1 = [attributedCaptionForItem captionText];
    r2 = [((r1 == 0) ? @"" : r1) length];
    if (!r2) goto label_0x402af0;
    if (d8 > 60) goto label_0x402878;
    r3 = UIScreen.mainScreen;
    r4 = [(id)r3 bounds];

label_0x402878: ;
    r5 = [attributedCaptionForItem cachedCapAtt];
    if (!r5) goto label_0x4028bc;
    r6 = [attributedCaptionForItem cachedCapDark];
    if (dark != r6) goto label_0x4028bc;
    r7 = [attributedCaptionForItem cachedCapExpanded];
    r8 = [attributedCaptionForItem captionExpanded];
    if (r7 == r8) goto label_0x402e64;

label_0x4028c0: ;
    r9 = hook_or_fn_0x3f50fc(dark);
    r10 = hook_or_fn_0x3f50a0(dark);
    r11 = hook_or_fn_0x45c8b4(dark);
    r12 = [UIFont systemFontOfSize:v2 weight:v3];
    r13 = [NSMutableParagraphStyle new];
    r14 = [(id)r13 setLineSpacing:v2];
    r15 = [(id)r13 setLineBreakMode:0];
    r16 = [attributedCaptionForItem captionExpanded];
    if (!r16) goto label_0x402b14;
    r17 = [attributedCaptionForItem captionTruncated];
    r18 = [((r1 == 0) ? @"" : r1) stringByAppendingString:((r17 != 0) ? @"  收起" : @"")];
    r19 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:(v29 - 0xb0) count:3];
    r20 = [[NSMutableAttributedString alloc] initWithString:r18 attributes:r19];
    r21 = [attributedCaptionForItem textLinks];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2b0 count:16];
    if (!r22) goto label_0x402a80;

label_0x402a24: ;
    if ((*v8) == (*(*NSParagraphStyleAttributeName))) goto label_0x402a34;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x402a34: ;
    r24 = [v8[0] range];
    r25 = [((r1 == 0) ? @"" : r1) length];
    if ((r24 + v1) hi r25) goto label_0x402a64;
    r26 = [v8[0] range];
    r27 = [(id)r20 addAttribute:(*NSForegroundColorAttributeName) value:r11 range:r26];
    if ((0 + 1) < r22) goto label_0x402a28;
    r28 = [(id)r21 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2b0 count:16];
    if (r28) goto label_0x402a24;
    r29 = [((r17 != 0) ? @"  收起" : @"") length];
    if (!r29) goto label_0x402ab0;
    r30 = [((r1 == 0) ? @"" : r1) length];
    r31 = [((r17 != 0) ? @"  收起" : @"") length];
    r32 = [(id)r20 addAttribute:(*NSForegroundColorAttributeName) value:r10 range:r30];
    r33 = [((r1 == 0) ? @"" : r1) length];
    r34 = [attributedCaptionForItem setCollapsedVisibleLen:r33];
    r35 = [attributedCaptionForItem setCachedCapAtt:r20];
    r36 = [attributedCaptionForItem setCachedCapDark:dark];
    r37 = [attributedCaptionForItem setCachedCapExpanded:1];
    r38 = [attributedCaptionForItem setCachedCapWidth:1];
    goto label_0x403044;
    r39 = [attributedCaptionForItem setCaptionTruncated:0];
    r40 = [attributedCaptionForItem setCollapsedVisibleLen:0];
    r41 = [[NSAttributedString alloc] initWithString:@""];

label_0x402b0c: ;
    goto label_0x40305c;

label_0x402b14: ;
    r42 = [((r1 == 0) ? @"" : r1) stringByReplacingOccurrencesOfString:@"\r\n" withString:@" "];
    r43 = [(id)r42 stringByReplacingOccurrencesOfString:@"\n" withString:@" "];
    r44 = [r21[0xc18] dictionaryWithObjects:&local_0x2a8 forKeys:&local_0x2a0 count:1];
    r45 = [(id)r43 sizeWithAttributes:r44];
    r46 = [((r1 == 0) ? @"" : r1) rangeOfString:@"\n"];
    if (r46 ls 9223372036854775807) goto label_0x402c90;
    r47 = [r21[0xc18] dictionaryWithObjects:&local_0x1e8 forKeys:&local_0x1e0 count:1];
    r48 = [@"... 展开" sizeWithAttributes:r47];
    r49 = [(id)r43 length];

label_0x402c14: ;
    if (0 >= r49) goto label_0x402dcc;
    r50 = [(id)r43 rangeOfComposedCharacterSequencesForRange:0];
    r51 = [(id)r43 substringWithRange:r50];
    r52 = [r21[0xc18] dictionaryWithObjects:&local_0x1d8 forKeys:&local_0x1d0 count:1];
    r53 = [(id)r51 sizeWithAttributes:r52];
    goto label_0x402c14;
    r54 = [(id)r51 setCaptionTruncated:0];
    r55 = [(id)r43 length];
    r56 = [(id)r51 setCollapsedVisibleLen:r55];
    r57 = [r21[0xc18] dictionaryWithObjects:&local_0x288 forKeys:&local_0x270 count:3];
    r58 = [[NSMutableAttributedString alloc] initWithString:r43 attributes:r57];
    r59 = [(id)r51 textLinks];
    r60 = [(id)r59 countByEnumeratingWithState:&local_0x90 objects:&local_0x1f0 count:16];
    if (!r60) goto label_0x402d98;

label_0x402d3c: ;
    if ((*v8) == (*(r24 + v1))) goto label_0x402d4c;
    r61 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x402d4c: ;
    r62 = [v8[0] range];
    r63 = [(id)r43 length];
    if ((r62 + v1) hi r63) goto label_0x402d7c;
    r64 = [v8[0] range];
    r65 = [(id)r58 addAttribute:(*NSForegroundColorAttributeName) value:r11 range:r64];
    if ((0 + 1) < r60) goto label_0x402d40;
    r66 = [(id)r59 countByEnumeratingWithState:&local_0x90 objects:&local_0x1f0 count:16];
    if (r66) goto label_0x402d3c;
    r67 = [(id)r51 setCachedCapAtt:r58];
    r68 = [(id)r51 setCachedCapDark:dark];
    r69 = [(id)r51 setCachedCapExpanded:0];
    r70 = [(id)r51 setCachedCapWidth:0];
    goto label_0x40303c;

label_0x402dcc: ;
    r71 = [(id)r43 rangeOfComposedCharacterSequencesForRange:0];
    r72 = [(id)r43 length];
    if (v1 ls r72) goto label_0x402e5c;
    r73 = [(id)r43 length];
    goto label_0x402e5c;
    r74 = [(id)r43 substringWithRange:r71];
    r75 = [(r62 + v1)[0xc18] dictionaryWithObjects:&local_0x1c8 forKeys:&local_0x1c0 count:1];
    r76 = [(id)r74 sizeWithAttributes:r75];
    if (d10 ls d9) goto label_0x402e90;
    r77 = [(id)r43 rangeOfComposedCharacterSequenceAtIndex:(r73 - 1)];

label_0x402e5c: ;
    if (!r77) goto label_0x402e94;
    goto label_0x402dfc;

label_0x402e64: ;
    r78 = [(id)r74 cachedCapWidth];
    if (d9 <= 1) goto label_0x4028c0;
    r79 = [(id)r74 cachedCapAtt];
    goto label_0x402b0c;
    r80 = [(id)r43 substringWithRange:r71];
    r81 = [(id)r80 stringByAppendingString:@"... 展开"];
    r82 = [attributedCaptionForItem setCaptionTruncated:1];
    r83 = [(id)r80 length];
    r84 = [attributedCaptionForItem setCollapsedVisibleLen:r83];
    r85 = [(r62 + v1)[0xc18] dictionaryWithObjects:&local_0x1a8 forKeys:&local_0x190 count:3];
    r86 = [[NSMutableAttributedString alloc] initWithString:r81 attributes:r85];
    r87 = [attributedCaptionForItem textLinks];
    r88 = [(id)r87 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r88) goto label_0x402fe0;

label_0x402f60: ;
    if ((*v8) == (*(r24 + v1))) goto label_0x402f70;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r87);
    r90 = [(*v8)[0] range];
    r91 = [(id)r80 length];
    if (r90 >= r91) goto label_0x402fc8;
    r92 = [(*v8)[0] range];
    r93 = [(id)r80 length];
    r94 = [(*v8)[0] range];
    if (!((v1 < (r93 - r94)) ? v1 : (r93 - r94))) goto label_0x402fc8;
    r95 = [(*v8)[0] range];
    r96 = [(id)r86 addAttribute:(*NSForegroundColorAttributeName) value:r11 range:r95];
    if ((0 + 1) < r88) goto label_0x402f64;
    r97 = [(id)r87 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r97) goto label_0x402f60;
    r98 = [(id)r80 length];
    r99 = [@"... 展开" length];
    r100 = [(id)r86 addAttribute:(*NSForegroundColorAttributeName) value:r10 range:r98];
    r101 = [attributedCaptionForItem setCachedCapAtt:r86];
    r102 = [attributedCaptionForItem setCachedCapDark:dark];
    r103 = [attributedCaptionForItem setCachedCapExpanded:0];
    r104 = [attributedCaptionForItem setCachedCapWidth:0];

label_0x40303c: ;
    if ((*stack_chk_guard) != v8) goto label_0x40307c;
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
    r1 = [heightForItem cachedWidth];
    if (heightForItem <= 0.5) goto label_0x4030ec;
    r2 = [heightForItem captionExpanded];
    if ((r2 & 1)) goto label_0x4030d0;
    r3 = [heightForItem cachedCollapsedH];
    if (heightForItem > 1) goto label_0x403240;
    r4 = [heightForItem captionExpanded];
    if (!r4) goto label_0x403104;
    r5 = [heightForItem cachedExpandedH];
    if (heightForItem <= 1) goto label_0x403104;
    r6 = [heightForItem cachedExpandedH];
    goto label_0x403248;

label_0x4030ec: ;
    r7 = [(id)v0 setCachedWidth:v2];
    r8 = [heightForItem setCachedCollapsedH:v2];
    r9 = [heightForItem setCachedExpandedH:v2];

label_0x403104: ;
    r10 = hook_or_fn_0x401904(heightForItem);
    r11 = [self mediaHeightForItem:heightForItem width:v3];
    r12 = [heightForItem isAlbum];
    if (!r12) goto label_0x403164;
    r13 = [heightForItem albumImageURLGroups];
    r14 = [(id)r13 count];

label_0x403164: ;
    r15 = [heightForItem captionText];
    r16 = [(id)r15 length];
    r17 = [heightForItem captionExpanded];
    if (!r17) goto label_0x40320c;
    r18 = [heightForItem captionText];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x40320c;
    r20 = [self attributedCaptionForItem:heightForItem dark:0 maxWidth:v4];
    r21 = [(id)r20 boundingRectWithSize:3 options:0 context:v4];
    r22 = [heightForItem setCachedExpandedH:3];
    r23 = [heightForItem cachedExpandedH];
    goto label_0x40324c;

label_0x40320c: ;
    r24 = [heightForItem setCachedCollapsedH:v2];

label_0x403240: ;
    r25 = [heightForItem cachedCollapsedH];

label_0x403248: ;
    return d0;

label_0x4030d0: ;
label_0x40324c: ;
    return (double)DYVal();
}

@end
