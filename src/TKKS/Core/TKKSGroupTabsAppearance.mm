// ============================================================================
//  TKKSGroupTabsAppearance.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSGroupTabsAppearance : NSObject
//  Layout    : Binary Class @ 0x880ae8 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 43 helper/hook funcs
//  Class Refs: AWEIMInputActionBarEntryItemCollectionViewCell, CALayer, NSIndexPath, NSMapTable, NSMutableArray, NSMutableDictionary, NSValue, TKKSConfig (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0724c4..0x072550]
DYVal hook_or_fn_0x0724c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    r2 = DYMsg(r1, @selector(isEqual:), arg0[0x20]);
    if (!r2) goto label_0x072510;
    goto label_0x072544;

label_0x072510: ;
    r3 = DYMsg(arg0[0x28], @selector(traitCollection));
    r4 = hook_or_fn_0x072550(arg1, r3);
    if (!r4) goto label_0x072544;
    r5 = DYMsg(arg0[0x30], @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), arg0[0x20], arg2);

label_0x072544: ;
    return arg1;
}

// [0x072550..0x072688] // Refs: UIColor
DYVal hook_or_fn_0x072550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), DYVal(NSAttachmentAttributeName));
    if (r1) goto label_0x0725a0;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), DYVal(NSLinkAttributeName));
    if (!r2) goto label_0x0725bc;

label_0x0725a0: ;

label_0x0725a4: ;
    return 0;

label_0x0725bc: ;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"YYTextHighlight");
    if (r3) goto label_0x0725a4;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    if (!r4) goto label_0x072674;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, DYVal(NSForegroundColorAttributeName));
    if (!(r6 & 1)) goto label_0x07267c;
    r7 = DYMsg(r4, @selector(resolvedColorWithTraitCollection:), arg1);
    r8 = DYMsg(r7, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
    if (!r8) goto label_0x072680;
    if (d0 <= 0.25) goto label_0x072680;
    goto label_0x072680;

label_0x072674: ;
    goto label_0x072680;

label_0x07267c: ;
    goto label_0x0725a8;

label_0x0725a8: ;
label_0x072680: ;
    return (DYVal)DYVal();
}

// [0x072688..0x07272c] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x072688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    r2 = DYMsg(r1, @selector(isEqual:), arg1);
    if (!r2) goto label_0x0726dc;
    goto label_0x072718;

label_0x0726dc: ;
    r3 = DYMsg(v0, @selector(mutableCopy));
    if (!r3) goto label_0x0726f4;
    goto label_0x07270c;

label_0x0726f4: ;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r5 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), arg1, DYVal(NSForegroundColorAttributeName));
    return r4;

label_0x07270c: ;
label_0x072718: ;
    return (DYVal)DYVal();
}

// [0x07272c..0x072828]
DYVal hook_or_fn_0x07272c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(superview));
    r2 = DYMsg(arg1, @selector(frame));
    r3 = DYMsg(r1, @selector(convertRect:toView:), arg0[0x20], v30);
    r4 = DYMsg(arg2, @selector(superview));
    r5 = DYMsg(arg2, @selector(frame));
    r6 = DYMsg(r4, @selector(convertRect:toView:), arg0[0x20], v30);
    r7 = DYCallSDK(CGRectGetMidX, r4, arg1, arg0[0x20], v30);
    r8 = DYCallSDK(CGRectGetMidX, r7, arg1, arg0[0x20], v30);
    if (d8 <= d0) goto label_0x0727e8;
    goto label_0x072808;

label_0x0727e8: ;
    r9 = DYCallSDK(CGRectGetMidX);
    r10 = DYCallSDK(CGRectGetMidX, r9);

label_0x072808: ;
    return v0;
}

// [0x072828..0x072830]
DYVal hook_or_fn_0x072828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(updateInputBarAppearance));
}

// [0x072830..0x0728d0]
DYVal hook_or_fn_0x072830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x0728b8;

label_0x072858: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x072868;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = DYMsg(arg0[0x28], @selector(nativeTailViewportFrames));
    r4 = DYMsg(r3, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (!r4) goto label_0x0728a0;
    r5 = DYMsg(r4, @selector(CGRectValue));
    r6 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((0 + 1) < r1) goto label_0x07285c;
    r7 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x072858;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0728cc;
    return arg0[0x20];

label_0x0728cc: ;

label_0x07285c: ;
label_0x072868: ;
label_0x0728a0: ;
label_0x0728b8: ;
    return (DYVal)DYVal();
}

// [0x0728d0..0x072934] // Refs: NSIndexPath
DYVal hook_or_fn_0x0728d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = DYMsg(arg0, @selector(numberOfSections));

label_0x0728e8: ;
    if (cond < 0) goto label_0x072920;
    r2 = DYMsg(arg0, @selector(numberOfRowsInSection:), (r1 - 1));
    if (cond < 0) goto label_0x0728e8;
    r3 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), (r2 - 1), (r1 - 1));
    goto label_0x072924;

label_0x072920: ;
    return 0;

label_0x072924: ;
    return (DYVal)DYVal();
}

// [0x072934..0x072d64] // Refs: NSValue, TKKSRuntime
DYVal hook_or_fn_0x072934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50;
    DYVal local_0x128, local_0x20, local_0x60, local_0xa8;
    double ftmp26 = 0.0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYCallSDK(CGRectGetMaxY, arg0, v30, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x128, 16);
    if (!r2) goto label_0x072a38;

label_0x072990: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0729a0;
    r3 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x0729a0: ;
    r4 = DYMsg(v8[0], @selector(frame));
    r5 = DYMsg(v8[0], @selector(superview));
    r6 = DYMsg(arg0[0x28], @selector(convertPoint:toView:), r5, v3);
    r7 = DYCallSDK(CGRectGetMinY, r5, r5);
    r8 = DYCallSDK(CGRectGetHeight, r7, r5);
    if ((d12 - 0.0) <= (0.0 + d14)) goto label_0x072a18;
    r9 = DYMsg(v8[0], @selector(setFrame:), CGRectMake((0.0 + d14), d1, d2, d3));
    if ((0 + 1) < r2) goto label_0x072994;
    r10 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x128, 16);
    if (r10) goto label_0x072990;
    r11 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (!r11) goto label_0x072ac8;

label_0x072a5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x072a6c;
    r12 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x072a6c: ;
    r13 = DYMsg(arg0[0x30], @selector(appliedTailViewportFrames));
    r14 = DYMsg(v8[0], @selector(frame));
    r15 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r16 = DYMsg(r13, @selector(setObject:forKey:), r15, v8[0]);
    if ((0 + 1) < r11) goto label_0x072a60;
    r17 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (r17) goto label_0x072a5c;
    r18 = DYMsg(arg0[0x38], @selector(bounds));
    r19 = DYMsg(arg0[0x38], @selector(convertRect:toView:), arg0[0x28], &local_0xa8);
    r20 = DYMsg(arg0[0x38], @selector(adjustedContentInset));
    r21 = DYMsg(arg0[0x38], @selector(contentSize));
    r22 = DYMsg(arg0[0x38], @selector(bounds));
    r23 = DYCallSDK(CGRectGetHeight, r22, arg0[0x28], &local_0xa8);
    r24 = DYCallSDK(CGRectGetMinY, r23, arg0[0x28], &local_0xa8);
    r25 = DYCallSDK(CGRectGetHeight, r24, arg0[0x28], &local_0xa8);
    ftmp26 = ((((d2 + arg0[0x98]) - arg0[0x88]) + (d12 - (d2 + arg0[0x98]))) - ((d12 + arg0[0xa8]) - ((d12 + (d12 - (d2 + arg0[0x98]))) + -3)));
    r27 = DYMsg(r25, @selector(setSpacingTable:), arg0[0x28]);
    r28 = DYMsg(arg0[0x30], @selector(setNativeBottomInset:), arg0[0x28]);
    r29 = DYMsg(arg0[0x30], @selector(setAppliedBottomInset:), arg0[0x28]);
    r30 = DYMsg(arg0[0x30], @selector(setHasAppliedBottomInset:), (arg0[0x98] > 0.5));
    r31 = DYMsg(arg0[0x30], @selector(setNativeTailTopInset:), (arg0[0x98] > 0.5));
    r32 = DYMsg(arg0[0x30], @selector(setAppliedTailTopInset:), (arg0[0x98] > 0.5));
    r33 = DYMsg(arg0[0x30], @selector(setHasAppliedTailTopInset:), (d15 > 0.5));
    if (arg0[0x70] > 0.5) goto label_0x072c0c;
    if (arg0[0x88] <= 0.5) goto label_0x072c18;

label_0x072c0c: ;
    r34 = DYMsg(arg0[0x38], @selector(setContentInset:), v2);

label_0x072c18: ;
    r35 = DYMsg(arg0[0x38], @selector(adjustedContentInset));
    r36 = DYMsg(arg0[0x38], @selector(contentSize));
    r37 = DYMsg(arg0[0x38], @selector(bounds));
    r38 = DYCallSDK(CGRectGetHeight, r37);
    r39 = DYCallSDK(CGRectGetMinY, r38);
    r40 = DYMsg(arg0[0x38], @selector(contentOffset));
    if ((d12 + (d13 - d0)) <= 0.5) goto label_0x072ca4;
    if ((arg0[0xb8] & 1)) goto label_0x072c94;
    if (arg0[0xb0] > ((arg0[0xa0] - ((d13 + arg0[0xa8]) - d12)) + 1)) goto label_0x072c94;
    if (arg0[0xb9] != 1) goto label_0x072ca4;

label_0x072c94: ;
    r41 = DYMsg(arg0[0x38], @selector(contentOffset));
    r42 = DYMsg(arg0[0x38], @selector(setContentOffset:animated:), 0, v3);

label_0x072ca4: ;
    r43 = DYMsg(arg0[0x30], @selector(didLogTailSpacing));
    if ((r43 & 1)) goto label_0x072d48;
    if (arg0[0xb0] <= 22) goto label_0x072d48;
    r44 = DYMsg(arg0[0x30], @selector(setDidLogTailSpacing:), 1);
    r45 = DYCallSDK(CGRectGetHeight, r44, 1);
    r46 = DYCallSDK(CGRectGetHeight, r45, 1);
    r47 = DYMsg(arg0[0x40], @selector(quickActionBar));
    r48 = DYMsg(r47, @selector(window));
    r49 = DYMsg(arg0[0x28], @selector(window));
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatTail] end gap %.0fpt, restored viewport %.0fpt (quick=%d)");

label_0x072d48: ;
    if (stack_chk_guard != v8) goto label_0x072d60;
    return v0;

label_0x072d60: ;

label_0x072994: ;
label_0x072a18: ;
label_0x072a38: ;
label_0x072a60: ;
label_0x072ac8: ;
    return (DYVal)DYVal();
}

// [0x072d64..0x072ffc]
DYVal hook_or_fn_0x072d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v0, v29, v3, v30;
    double d9 = 0.0;
    r1 = DYMsg(arg1, @selector(window));
    r2 = DYMsg(arg1, @selector(bounds));
    r3 = DYMsg(arg0, @selector(contentSize));
    if (!r1) goto label_0x072dd4;
    r4 = DYMsg(arg0, @selector(window));
    if (r4 != r1) goto label_0x072dd0;
    r5 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!r5) goto label_0x072dd0;
    r6 = DYMsg(arg0, @selector(isDragging));
    if ((r6 & 1)) goto label_0x072dd0;
    r7 = DYMsg(arg0, @selector(isDecelerating));
    if (!r7) goto label_0x072dfc;

label_0x072dd4: ;
    return 0;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectIsEmpty, r8, v30);
    if ((r9 & 1)) goto label_0x072dd8;
    if (d9 <= 0.0) goto label_0x072dd8;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYCallSDK(CGRectGetMidX, r10, v30);
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectGetMidY, r12, v30);
    r14 = DYMsg(arg0, @selector(convertPoint:toView:), r1, v3);
    r15 = DYMsg(arg0, @selector(indexPathForRowAtPoint:), r1);
    if (!r15) goto label_0x072e90;
    r16 = DYMsg(arg0, @selector(rectForRowAtIndexPath:), r15);
    r17 = DYCallSDK(CGRectGetMinY, r16, v30, r15);
    r18 = DYMsg(arg0, @selector(cellForRowAtIndexPath:), r15);
    *(v29 - 0x88) = /* weak */ r18;
    goto label_0x072f14;

label_0x072e90: ;
    r19 = DYMsg(arg0, @selector(visibleCells));
    r20 = DYMsg(r19, @selector(lastObject));
    if (!r20) goto label_0x072ef4;
    r21 = DYMsg(arg0, @selector(indexPathForCell:), r20);
    if (!r21) goto label_0x072ef4;
    r22 = DYMsg(arg0, @selector(rectForRowAtIndexPath:), r21);
    r23 = DYCallSDK(CGRectGetMidY, r22, r21);
    r24 = DYMsg(arg0, @selector(convertPoint:toView:), r1, v3);
    goto label_0x072e58;

label_0x072ef4: ;
    *(v29 - 0x88) = /* weak */ 0;
    r25 = DYMsg(arg0, @selector(numberOfSections));
    if (!(1 & 1)) goto label_0x072f28;
    goto label_0x072f38;
    r26 = DYMsg(0, @selector(section));
    r27 = DYMsg(arg0, @selector(numberOfRowsInSection:), r26);

label_0x072f38: ;
    *(v29 - 0x90) = /* weak */ r1;
    *(v29 - 0x98) = /* weak */ arg0;
    *(v29 - 0xa0) = /* weak */ arg1;
    goto label_0x072dd8;
    goto label_0x072ff0;

label_0x072ff0: ;
    r28 = __Unwind_Resume(v0);

label_0x072dd0: ;
label_0x072dd8: ;
label_0x072dfc: ;
label_0x072e58: ;
label_0x072f14: ;
label_0x072f28: ;
    return (DYVal)DYVal();
}

// [0x072ffc..0x073038]
DYVal hook_or_fn_0x072ffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setContentInset:), arg2);
    if (!arg0[0x28]) goto label_0x073030;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x073030: ;
    return v0;
}

// [0x073038..0x073284] // Refs: UIView
DYVal hook_or_fn_0x073038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0;
    DYVal v3, v30;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d8 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x07312c;
    r1 = DYMsg(*(arg0 + 0x30), @selector(window));
    if (r1 != *(arg0 + 0x28)) goto label_0x07324c;
    r2 = DYMsg(*(arg0 + 0x38), @selector(window));
    if (r2 != *(arg0 + 0x28)) goto label_0x073248;
    r3 = DYMsg(*(arg0 + 0x30), @selector(isDescendantOfView:), *(arg0 + 0x38));
    if (!r3) goto label_0x073248;
    r4 = DYMsg(*(arg0 + 0x38), @selector(bounds));
    if (d0 != d2) goto label_0x073248;
    r5 = DYMsg(*(arg0 + 0x30), @selector(isTracking));
    if ((r5 & 1)) goto label_0x073248;
    r6 = DYMsg(*(arg0 + 0x30), @selector(isDragging));
    if ((r6 & 1)) goto label_0x073248;
    r7 = DYMsg(*(arg0 + 0x30), @selector(isDecelerating));
    if ((r7 & 1)) goto label_0x073248;
    r8 = DYMsg(*(arg0 + 0x30), @selector(numberOfSections));
    if (arg0[0x58] != r8) goto label_0x073248;
    if (!arg0[0x20]) goto label_0x073134;
    r9 = DYMsg(arg0[0x20], @selector(section));
    r10 = DYMsg(*(arg0 + 0x30), @selector(numberOfRowsInSection:), r9);
    if (arg0[0x60] == r10) goto label_0x07313c;
    goto label_0x073250;

label_0x07312c: ;
    goto label_0x073250;

label_0x07313c: ;
    r11 = DYMsg(*(arg0 + 0x28), @selector(convertPoint:toView:), *(arg0 + 0x30), v3);
    r12 = DYMsg(*(arg0 + 0x30), @selector(contentOffset));
    r13 = DYMsg(*(arg0 + 0x30), @selector(contentSize));
    if (!*(arg0 + 0x40)) goto label_0x0731a8;
    r14 = DYMsg(*(arg0 + 0x30), @selector(indexPathForCell:), *(arg0 + 0x40));
    r15 = DYMsg(r14, @selector(isEqual:), arg0[0x20]);
    if (!r15) goto label_0x0731a8;
    r16 = DYMsg(*(arg0 + 0x30), @selector(rectForRowAtIndexPath:), arg0[0x20]);
    r17 = DYCallSDK(CGRectGetMinY, r16, arg0[0x20]);
    goto label_0x0731b8;

label_0x0731a8: ;
    if (d0 != d13) goto label_0x07324c;

label_0x0731b8: ;
    r18 = DYMsg(*(arg0 + 0x30), @selector(adjustedContentInset));
    r19 = DYMsg(*(arg0 + 0x30), @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19);
    if ((d8 + (d12 - d0)) <= 1) goto label_0x07324c;
    r21 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    return v30;

label_0x073134: ;
label_0x073248: ;
label_0x07324c: ;
label_0x073250: ;
    return (DYVal)DYVal();
}

// [0x073284..0x0732ac]
DYVal hook_or_fn_0x073284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x0732ac..0x0732d4]
DYVal hook_or_fn_0x0732ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x0732d4..0x0732ec]
DYVal hook_or_fn_0x0732d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setContentOffset:animated:), 0, arg3);
}

// [0x0732ec..0x073440] // Refs: CALayer
DYVal hook_or_fn_0x0732ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x073434;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a280, v30, arg3);
    if (!arg1) goto label_0x0733a8;
    if (r1) goto label_0x073334;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a280, kCFBooleanTrue, 1);

label_0x073334: ;
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYMsg(r3, @selector(mask));
    if (!r4) goto label_0x0733d8;
    r5 = DYMsg(arg0, @selector(layer));
    r6 = DYMsg(r5, @selector(mask));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYCallSDK(CGRectEqualToRect, r7);
    if (!(r8 & 1)) goto label_0x0733e0;
    goto label_0x073424;
    r9 = DYMsg(r1, @selector(boolValue));
    if (!r9) goto label_0x073430;
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, r3[0x280], 0, 1);
    r11 = DYMsg(arg0, @selector(layer));
    r12 = DYMsg(r11, @selector(setMask:), 0);
    goto label_0x07341c;

label_0x0733e0: ;
    r13 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r15 = DYMsg(arg0, @selector(layer));
    r16 = DYMsg(r15, @selector(setMask:), r13);

label_0x07341c: ;
    r17 = DYMsg(arg0, @selector(setAlpha:), d0);
    r18 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);

label_0x073434: ;
    return arg0;

label_0x0733a8: ;
label_0x0733d8: ;
label_0x073424: ;
label_0x073430: ;
    return (DYVal)DYVal();
}

// [0x073440..0x0735d4] // Refs: UIButton, UILabel
DYVal hook_or_fn_0x073440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x073478;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x073478;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.02) goto label_0x073494;

label_0x073478: ;
    if (stack_chk_guard != v8) goto label_0x0735d0;
    return 0;
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0734d0;
    r5 = DYMsg(arg0, @selector(text));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x073510;
    r7 = DYMsg(arg0, @selector(text));
    goto label_0x073508;
    r8 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8);
    if (!(r9 & 1)) goto label_0x073568;
    r10 = DYMsg(arg0, @selector(currentTitle));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x073524;
    r12 = DYMsg(arg0, @selector(currentTitle));

label_0x073508: ;
    goto label_0x073548;

label_0x073510: ;
    r13 = DYMsg(arg0, @selector(attributedText));
    goto label_0x073534;

label_0x073524: ;
    r14 = DYMsg(arg0, @selector(currentAttributedTitle));

label_0x073534: ;
    r15 = DYMsg(v0, @selector(string));
    r16 = hook_or_fn_0x0735d4(r15);
    if (!(r16 & 1)) goto label_0x073568;
    goto label_0x07347c;

label_0x073568: ;
    if (!1) goto label_0x07347c;
    r17 = DYMsg(arg0, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r18) goto label_0x0735bc;

label_0x07358c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x07359c;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x073440((*DYVal(v8))[0], (1 - 1));
    if ((r20 & 1)) goto label_0x0735c4;
    if ((0 + 1) < r18) goto label_0x073590;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x07358c;

label_0x0735bc: ;
    goto label_0x0735c8;

label_0x0735c4: ;
    goto label_0x07347c;

label_0x0735d0: ;

label_0x07347c: ;
label_0x073494: ;
label_0x0734d0: ;
label_0x073548: ;
label_0x073590: ;
label_0x07359c: ;
label_0x0735c8: ;
    return (DYVal)DYVal();
}

// [0x0735d4..0x07364c]
DYVal hook_or_fn_0x0735d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x073624;
    r2 = DYMsg(arg0, @selector(containsString:), @"打开朋友通知");
    if ((r2 & 1)) goto label_0x07361c;
    r3 = DYMsg(arg0, @selector(containsString:), @"及时接收通知");
    if ((r3 & 1)) goto label_0x07361c;
    r4 = DYMsg(arg0, @selector(containsString:), @"开启消息通知");
    if (!(r4 & 1)) goto label_0x073638;

label_0x07361c: ;
    goto label_0x073628;

label_0x073624: ;
    return 0;

label_0x073638: ;
    r5 = DYMsg(arg0, @selector(containsString:), @"开启朋友通知");
    goto label_0x073628;

label_0x073628: ;
    return (DYVal)DYVal();
}

// [0x07364c..0x07369c]
DYVal hook_or_fn_0x07364c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(callListGuardToken));
    if (r1 != arg0[0x20]) goto label_0x073690;
    r2 = DYMsg(*(arg0 + 0x28), @selector(restoreCallListAnchor));
    r3 = DYMsg(*(arg0 + 0x28), @selector(setCallListGuardToken:), 0);
    r4 = DYMsg(*(arg0 + 0x28), @selector(setCallListAnchor:), 0);

label_0x073690: ;
    return *(arg0 + 0x28);
}

// [0x07369c..0x0739c0] // Refs: TKKSRuntime, UIView
DYVal hook_or_fn_0x07369c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v0, v22, v3, v4;
    double d0 = 0.0, d12 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), arg0[0x20], @"refreshInputVCFrame");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), arg0[0x20], @"syncRefreshSubviewsFrame");
    r3 = DYMsg(arg0[0x20], @selector(view));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    r5 = DYMsg(arg0[0x20], @selector(view));
    if (arg0[0x28] != r5) goto label_0x073870;
    r6 = DYMsg(r5, @selector(foldedBarViewForInput:), arg0[0x20]);
    if (v22 != r6) goto label_0x07386c;
    r7 = DYMsg(r6, @selector(canRecoverFoldedInput:inChatView:), arg0[0x20], @"syncRefreshSubviewsFrame");
    if (!(r7 & 1)) goto label_0x07386c;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0[0x20], @[@"currentInputType"], -1);
    if (r8 != arg0[0x50]) goto label_0x073870;
    r9 = DYMsg(r5, @selector(bounds));
    r10 = DYMsg(r5, @selector(convertRect:toView:), arg0[0x40], @[@"currentInputType"]);
    r11 = DYMsg(arg0[0x48], @selector(bounds));
    r12 = DYMsg(arg0[0x48], @selector(convertRect:toView:), arg0[0x40], @[@"currentInputType"]);
    r13 = DYCallSDK(CGRectGetMaxY, r12, arg1, arg0[0x40], @[@"currentInputType"]);
    r14 = DYCallSDK(CGRectGetMaxY, r13, arg1, arg0[0x40], @[@"currentInputType"]);
    if ((d8 - d0) <= 1) goto label_0x073894;
    r15 = DYCallSDK(CGRectGetWidth, r14, arg1, arg0[0x40], @[@"currentInputType"]);
    r16 = DYCallSDK(CGRectGetWidth, r15, arg1, arg0[0x40], @[@"currentInputType"]);
    if ((d8 - d0) > 1) goto label_0x0738d8;
    r17 = DYCallSDK(CGRectGetHeight, r16, arg1, arg0[0x40], @[@"currentInputType"]);
    r18 = DYCallSDK(CGRectGetHeight, r17, arg1, arg0[0x40], @[@"currentInputType"]);
    if ((d8 - d0) <= 2) goto label_0x07389c;
    goto label_0x0738d0;

label_0x073870: ;
    return r5;

label_0x073894: ;
    goto label_0x0738d8;
    r19 = DYCallSDK(CGRectGetMaxY);
    r20 = DYCallSDK(CGRectGetMaxY, r19);
    if ((d8 - d0) <= 1) goto label_0x0738d0;

label_0x0738d0: ;

label_0x0738d8: ;
    r21 = DYMsg(v0, @selector(movePopView:inChatView:down:), r5, v3, v4);
    if (d12 == d8) goto label_0x073968;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x20], @[@"inputBarContainer"]);
    r23 = DYMsg(objc_getClass("UIView"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, arg0[0x20], @[@"inputBarContainer"]);
    if (!(r24 & 1)) goto label_0x073940;
    if (r22 == r5) goto label_0x073940;
    r25 = DYMsg(arg0[0x48], @selector(isDescendantOfView:), r22);
    if (!r25) goto label_0x073940;
    r26 = DYMsg(r22, @selector(isDescendantOfView:), r5);
    if ((r26 & 1)) goto label_0x073950;

label_0x073940: ;

label_0x073950: ;
    r27 = DYMsg(v0, @selector(movePopView:inChatView:down:), arg0[0x48], v3, v4);
    r28 = DYMsg(arg0[0x48], @selector(bounds));
    r29 = DYMsg(arg0[0x48], @selector(convertRect:toView:), arg0[0x40], v3);
    r30 = DYCallSDK(CGRectGetMaxY, r29, arg0[0x40]);
    r31 = DYCallSDK(CGRectGetMaxY, r30, arg0[0x40]);
    r32 = DYCallSDK(CGRectGetMaxY, r31, arg0[0x40]);
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatDock] cancelled swipe bar bottom %.1.0f -> %.1.0f (baseline %.1.0f)");
    r34 = DYMsg(arg0[0x38], @selector(layoutOverlays));
    r35 = DYMsg(arg0[0x38], @selector(polishInputBar));
    goto label_0x073870;

label_0x07386c: ;
label_0x07389c: ;
label_0x073968: ;
    return (DYVal)DYVal();
}

// [0x0739c0..0x073a60] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0739c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0;
    if (!*(arg0 + 0x38)) goto label_0x073a54;
    r1 = DYMsg(*(arg0 + 0x38), @selector(popGeneration));
    if (r1 != arg0[0x40]) goto label_0x073a54;
    r2 = DYMsg(*(arg0 + 0x38), @selector(isShowingChatAfterPop));
    if (!r2) goto label_0x073a54;
    r3 = DYMsg(*(arg0 + 0x38), @selector(canRecoverFoldedInput:inChatView:), arg2, arg3);
    if (!r3) goto label_0x073a54;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0[0x20], @[@"currentInputType"], -1);
    if (r4 != arg0[0x48]) goto label_0x073a54;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg0[0x20], @[@"currentInputType"]);
    if (d1 <= 1) goto label_0x073a54;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatDock] cancelled swipe kept message position (adjustment %.1fpt)");

label_0x073a54: ;
    return *(arg0 + 0x38);
}

// [0x073a60..0x073a84]
DYVal hook_or_fn_0x073a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 7, arg3);
}

// [0x073a84..0x073aa8]
DYVal hook_or_fn_0x073a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x073aa8..0x073ad4]
DYVal hook_or_fn_0x073aa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x48];
}

// [0x073ad4..0x073b08]
DYVal hook_or_fn_0x073ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x073b08..0x073b2c]
DYVal hook_or_fn_0x073b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(finishPopWithToken:cancelled:), arg0[0x20], 1);
    return *(arg0 + 0x28);
}

// [0x073b2c..0x073c34] // Refs: UILabel
DYVal hook_or_fn_0x073b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x073c08;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x073c08;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.02) goto label_0x073c08;
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x073bac;
    r5 = DYMsg(arg0, @selector(text));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x073ba8;
    r7 = DYMsg(r5, @selector(length));
    if (r7 >= 6) goto label_0x073ba8;
    r8 = DYMsg(r5, @selector(integerValue));
    if (r8 <= 0) goto label_0x073bac;
    goto label_0x073c0c;

label_0x073bac: ;
    if (!arg1) goto label_0x073c08;
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x073c00;

label_0x073bd0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x073be0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x073b2c((*DYVal(v8))[0], (arg1 - 1));
    if (r12) goto label_0x073c24;
    if ((0 + 1) < r10) goto label_0x073bd4;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x073bd0;

label_0x073c00: ;
    goto label_0x073c28;

label_0x073c08: ;
    if (stack_chk_guard != v8) goto label_0x073c30;
    return 0;

label_0x073c24: ;
    goto label_0x073c0c;

label_0x073c30: ;

label_0x073ba8: ;
label_0x073bd4: ;
label_0x073be0: ;
label_0x073c0c: ;
label_0x073c28: ;
    return (DYVal)DYVal();
}

// [0x073c34..0x074a20] // Refs: NSMapTable, TKKSConfig, TKKSGlassCardView, TKKSGroupTabsAppearance
DYVal hook_or_fn_0x073c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178;
    DYVal local_0x100, local_0x140, local_0x180, local_0x200, local_0x280, local_0x300, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v21, v3, v30, v5, v6, v8, v9;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x074a04;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a288, v30, arg3);
    r3 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!(r3 & 1)) goto label_0x073d70;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x200, 16);
    if (!r5) goto label_0x073f6c;

label_0x073cd4: ;

label_0x073cd8: ;
    if ((*DYVal(v8)) == g_data_0x88a000) goto label_0x073ce8;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x073ce8: ;
    r7 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x073d18;
    goto label_0x073d54;
    r9 = DYMsg(v8[0], @selector(class));
    r10 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (r9 != r10) goto label_0x073d54;
    r11 = DYMsg(v8[0], @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, r7);
    if (d0 <= 0.0) goto label_0x073d54;
    r13 = DYMsg(v8[0], @selector(bounds));
    r14 = DYCallSDK(CGRectGetHeight, r13, r7);
    if (d0 <= d8) goto label_0x073d08;
    if ((0 + 1) < r5) goto label_0x073cd8;
    r15 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x200, 16);
    if (r15) goto label_0x073cd4;
    goto label_0x073f74;
    if (!@selector(iconOnlyMode)) goto label_0x073f60;
    r16 = DYMsg(@selector(iconOnlyMode), @selector(glass));
    r17 = DYMsg(r16, @selector(removeFromSuperview));
    r18 = DYMsg(@selector(iconOnlyMode), @selector(selectionFill));
    r19 = DYMsg(r18, @selector(removeFromSuperview));
    r20 = DYMsg(@selector(iconOnlyMode), @selector(nativeBackgrounds));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x300, 16);
    if (!r21) goto label_0x073e74;

label_0x073ddc: ;

label_0x073de0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x073df0;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x073df0: ;
    r23 = DYMsg(v8[0], @selector(backgroundColor));
    r24 = DYMsg((0 + 1)[0xbb0], @selector(clearColor));
    r25 = DYMsg(r23, @selector(isEqual:), r24);
    if (!r25) goto label_0x073e58;
    r26 = DYMsg(@selector(iconOnlyMode), @selector(nativeBackgrounds));
    r27 = DYMsg(r26, @selector(objectForKey:), v8[0]);
    r28 = DYMsg(v8[0], @selector(setBackgroundColor:), r27);
    if ((0 + 1) < r21) goto label_0x073de0;
    r29 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x300, 16);
    if (r29) goto label_0x073ddc;
    r30 = DYMsg(@selector(iconOnlyMode), @selector(nativeTextColors));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (!r31) goto label_0x073f48;

label_0x073ea0: ;

label_0x073ea4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x073eb4;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x073eb4: ;
    r33 = DYMsg(v8[0], @selector(textColor));
    r34 = DYMsg(@selector(iconOnlyMode), @selector(appliedTextColors));
    r35 = DYMsg(r34, @selector(objectForKey:), v8[0]);
    r36 = DYMsg(r33, @selector(isEqual:), r35);
    if (!r36) goto label_0x073f30;
    r37 = DYMsg(@selector(iconOnlyMode), @selector(nativeTextColors));
    r38 = DYMsg(r37, @selector(objectForKey:), v8[0]);
    r39 = DYMsg(v8[0], @selector(setTextColor:), r38);
    if ((0 + 1) < r31) goto label_0x073ea4;
    r40 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (r40) goto label_0x073ea0;
    r41 = DYCallSDK(objc_setAssociatedObject, r40, g_data_0x88a288, 0, 1);
    goto label_0x0749f8;

label_0x073f6c: ;
    r42 = DYMsg(r40, @selector(bounds));
    r43 = DYCallSDK(CGRectInset, r42);
    if (!v8[0]) goto label_0x0749ec;
    r44 = DYCallSDK(CGRectGetWidth, r43);
    if (d0 <= 0.0) goto label_0x0749f0;
    r45 = DYCallSDK(CGRectGetHeight, r44);
    if (d0 <= 0.0) goto label_0x0749f0;
    if (@selector(iconOnlyMode)) goto label_0x07414c;
    r46 = DYMsg(DYMsg(objc_getClass("TKKSGroupTabsAppearance"), @selector(alloc)), @selector(init));
    r47 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r48 = DYMsg(r46, @selector(setNativeBackgrounds:), r47);
    r49 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r50 = DYMsg(r46, @selector(setNativeTextColors:), r49);
    r51 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r52 = DYMsg(r46, @selector(setAppliedTextColors:), r51);
    r53 = DYCallSDK(CGRectGetHeight, DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), r51);
    r54 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r51, v3);
    r55 = DYMsg(r46, @selector(setGlass:), r54);
    r56 = DYMsg(r46, @selector(glass));
    r57 = DYMsg(r56, @selector(setCapsuleShape:), 1);
    r58 = DYMsg(r46, @selector(glass));
    r59 = DYMsg(r58, @selector(setUserInteractionEnabled:), 0);
    r60 = DYMsg(r46, @selector(glass));
    r61 = DYMsg(r60, @selector(setAccessibilityElementsHidden:), 1);
    r62 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d0 * 0.5), 0.16, d2, d3));
    r63 = DYMsg(r46, @selector(setSelectionFill:), r62);
    r64 = DYMsg(r46, @selector(selectionFill));
    r65 = DYMsg(r64, @selector(setUserInteractionEnabled:), 0);
    r66 = DYMsg(r46, @selector(selectionFill));
    r67 = DYMsg(r66, @selector(setAccessibilityElementsHidden:), 1);
    r68 = DYMsg(r46, @selector(selectionFill));
    r69 = DYMsg(r68, @selector(layer));
    r70 = DYMsg(r69, @selector(setBorderWidth:), 0.75);
    r71 = DYMsg(r46, @selector(selectionFill));
    r72 = DYMsg(r71, @selector(setHidden:), 1);
    r73 = DYCallSDK(objc_setAssociatedObject, r69, g_data_0x88a288, r46, 1);

label_0x07414c: ;
    r74 = DYMsg(r46, @selector(setLightBackdrop:), r38);
    r75 = hook_or_fn_0x074a20(r46, r69, r38);
    r76 = hook_or_fn_0x074a20(r46, v8[0], r38);
    if (!v21) goto label_0x07417c;
    r77 = hook_or_fn_0x074a20(r46, v21, r38);

label_0x07417c: ;
    r78 = DYMsg(r46, @selector(glass));
    r79 = DYMsg(r78, @selector(frame));
    r80 = DYCallSDK(CGRectEqualToRect, r79);
    if ((r80 & 1)) goto label_0x0741a4;
    r81 = DYMsg(r78, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0741a4: ;
    r82 = DYMsg(r78, @selector(cornerRadius));
    r83 = DYCallSDK(CGRectGetHeight, r82);
    if (d12 == (d0 * 0.5)) goto label_0x0741d4;
    r84 = DYCallSDK(CGRectGetHeight, r83);
    r85 = DYMsg(r78, @selector(setCornerRadius:), ((d0 * 0.5) * 0.5));

label_0x0741d4: ;
    r86 = DYMsg(r78, @selector(superview));
    if (r86 == r69) goto label_0x0741fc;
    r87 = DYMsg(r69, @selector(insertSubview:belowSubview:), r78, v8[0]);
    r88 = DYMsg(r78, @selector(setReadabilityFillColor:), 0);
    r89 = DYMsg(r78, @selector(setOverrideUserInterfaceStyle:), 1);
    r90 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r91 = DYMsg(r90, @selector(liquidGlassMode));
    r92 = DYMsg(r78, @selector(setPrefersClearGlass:), (r91 != 2));
    r93 = DYMsg(r78, @selector(refreshGlassAppearance));
    r94 = DYMsg(r46, @selector(selectionFill));
    r95 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (r91 != 2), v8[0]);
    r96 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (r91 != 2), v8[0]);
    r97 = DYMsg(r94, @selector(backgroundColor));
    r98 = DYMsg(r97, @selector(isEqual:), r95);
    if ((r98 & 1)) goto label_0x0742c4;
    r99 = DYMsg(r94, @selector(setBackgroundColor:), r95);

label_0x0742c4: ;
    r100 = DYMsg(r94, @selector(layer));
    r101 = DYMsg(r100, @selector(borderColor));
    if (!r101) goto label_0x07431c;
    r102 = DYMsg(r94, @selector(layer));
    r103 = DYMsg(r102, @selector(borderColor));
    r104 = DYMsg(r96, @selector(CGColor));
    r105 = DYCallSDK(CGColorEqualToColor, r103, r104);
    if (!(r105 & 1)) goto label_0x074320;
    goto label_0x074348;

label_0x074320: ;
    r106 = DYMsg(r96, @selector(CGColor));
    r107 = DYMsg(r94, @selector(layer));
    r108 = DYMsg(r107, @selector(setBorderColor:), r106);

label_0x074348: ;
    r109 = DYMsg(v8[0], @selector(visibleCells));
    r110 = DYMsg(r109, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r110) goto label_0x0746a0;

label_0x0743ac: ;

label_0x0743b0: ;
    if ((*DYVal(v8)) == v9) goto label_0x0743c0;
    r111 = DYCallSDK(objc_enumerationMutation, r109);

label_0x0743c0: ;
    r112 = DYMsg(v8[0], @selector(contentView));
    r113 = hook_or_fn_0x074a20(r46, r112);
    r114 = DYMsg(r46, @selector(nativeBackgrounds));
    r115 = DYMsg(r114, @selector(objectForKey:), r112);
    if (!r115) goto label_0x07445c;
    r116 = DYMsg(v8[0], @selector(traitCollection));
    r117 = DYMsg(r115, @selector(resolvedColorWithTraitCollection:), r116);
    r118 = DYMsg(r117, @selector(CGColor));
    r119 = DYCallSDK(CGColorGetAlpha, r118, r112, r116);
    goto label_0x074460;

label_0x07445c: ;
    r120 = DYMsg(r112, @selector(subviews));
    r121 = DYMsg(r120, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x300, 16);
    if (!r121) goto label_0x074654;

label_0x074490: ;

label_0x074494: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0744a4;
    r122 = DYCallSDK(objc_enumerationMutation, r120);

label_0x0744a4: ;
    r123 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r124 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r123);
    if ((r124 & 1)) goto label_0x0744dc;
    if ((0 + 1) < r121) goto label_0x074494;
    r125 = DYMsg(r120, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x300, 16);
    if (r125) goto label_0x074490;
    goto label_0x074654;
    r126 = DYMsg(v8[0], @selector(text));
    r127 = DYMsg(r126, @selector(length));
    if (!r127) goto label_0x074650;
    r128 = DYMsg(r46, @selector(lightBackdrop));
    if (!(r128 & 1)) goto label_0x074534;
    r129 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x280, &local_0x300, 16, v5);
    goto label_0x074544;
    r130 = DYMsg(r129, @selector(colorWithWhite:alpha:), &local_0x280, &local_0x300);

label_0x074544: ;
    r131 = hook_or_fn_0x13ead4();
    r132 = DYMsg(v8[0], @selector(textColor));
    r133 = DYMsg(r46, @selector(appliedTextColors));
    r134 = DYMsg(r133, @selector(objectForKey:), v8[0]);
    r135 = DYMsg(r132, @selector(isEqual:), r134);
    if (!(r135 & 1)) goto label_0x0745ac;
    goto label_0x0745fc;

label_0x0745ac: ;
    r136 = DYMsg(v8[0], @selector(textColor));
    if (!r136) goto label_0x074604;
    r137 = DYMsg(r46, @selector(nativeTextColors));
    r138 = DYMsg(v8[0], @selector(textColor));
    r139 = DYMsg(r137, @selector(setObject:forKey:), r138, v8[0]);

label_0x074604: ;
    r140 = DYMsg(v8[0], @selector(textColor));
    r141 = DYMsg(r140, @selector(isEqual:), r131);
    if ((r141 & 1)) goto label_0x074630;
    r142 = DYMsg(v8[0], @selector(setTextColor:), r131);

label_0x074630: ;
    r143 = DYMsg(r46, @selector(appliedTextColors));
    r144 = DYMsg(r143, @selector(setObject:forKey:), r131, v8[0]);
    if (!0) goto label_0x07467c;

label_0x07467c: ;
    if ((0 + 1) < r110) goto label_0x0743b0;
    r145 = DYMsg(r109, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r145) goto label_0x0743ac;
    goto label_0x0746a4;

label_0x0746a0: ;
    r146 = DYMsg(r46, @selector(selectionFill));
    if (!0) goto label_0x0746e4;
    r147 = DYMsg(0, @selector(bounds));
    r148 = DYMsg(0, @selector(convertRect:toView:), v8[0], v3);
    goto label_0x0746f0;

label_0x0746f0: ;
    r149 = DYMsg(r46, @selector(glass));
    r150 = DYMsg(r149, @selector(frame));
    r151 = DYMsg(r46, @selector(glass));
    r152 = DYMsg(r151, @selector(superview));
    r153 = DYMsg(v8[0], @selector(convertRect:fromView:), r152, v3);
    r154 = DYCallSDK(CGRectGetHeight, r149, r152);
    r155 = DYCallSDK(CGRectGetHeight, r154, r152);
    r156 = DYCallSDK(CGRectGetWidth, r155, r152);
    r157 = DYMsg(r146, @selector(isHidden));
    if (r157 != ((d15 <= 0.0) ? 0 : ((d0 + -6) > 12))) goto label_0x0747d8;
    r158 = DYMsg(r146, @selector(setHidden:), r152);

label_0x0747d8: ;
    if (!((d15 <= 0.0) ? 0 : ((d0 + -6) > 12))) goto label_0x0748d4;
    r159 = DYCallSDK(CGRectGetMinX);
    r160 = DYCallSDK(CGRectGetMidY, r159);
    r161 = DYCallSDK(CGRectGetWidth, r160);
    r162 = DYMsg(r146, @selector(superview));
    if (r162 == v8[0]) goto label_0x074828;
    r163 = DYMsg(v8[0], @selector(insertSubview:atIndex:), r146, 0);

label_0x074828: ;
    r164 = DYMsg(r146, @selector(layer));
    r165 = DYMsg(r164, @selector(cornerRadius));
    if (d12 == (d15 * 0.5)) goto label_0x074874;
    r166 = DYMsg(r146, @selector(layer));
    r167 = DYMsg(r166, @selector(setCornerRadius:), 0.5);

label_0x074874: ;
    r168 = DYMsg(r46, @selector(selectedCell));
    if (!r168) goto label_0x0748e0;
    r169 = DYMsg(r46, @selector(selectedCell));
    if (r169 == 0) goto label_0x0748e8;
    r170 = DYMsg(v8[0], @selector(window));
    if (!r170) goto label_0x0748cc;
    r171 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r170);
    if (!(r171 & 1)) goto label_0x0748f0;

label_0x0748cc: ;
    goto label_0x074904;

label_0x0748d4: ;
    goto label_0x0749c0;

label_0x0748e0: ;
    goto label_0x074910;

label_0x0748e8: ;
    goto label_0x074908;
    r172 = DYMsg(r146, @selector(frame));
    r173 = DYCallSDK(CGRectGetHeight, r172);
    r174 = DYMsg(r146, @selector(frame));
    r175 = DYCallSDK(CGRectEqualToRect, r174);
    if ((r175 & 1)) goto label_0x0749c0;
    if (!(d0 > 0.5)) goto label_0x074988;
    r176 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x300, 0, v5, v6);
    goto label_0x0749b8;

label_0x074988: ;
    r177 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x300);

label_0x0749c0: ;
    r178 = DYMsg(r46, @selector(setSelectedCell:), v2);

label_0x0749ec: ;

label_0x0749f8: ;
    if (stack_chk_guard != v8) goto label_0x074a1c;
    return r169;

label_0x074a1c: ;

label_0x073d08: ;
label_0x073d18: ;
label_0x073d54: ;
label_0x073d70: ;
label_0x073e58: ;
label_0x073e74: ;
label_0x073f30: ;
label_0x073f48: ;
label_0x073f60: ;
label_0x073f74: ;
label_0x0741fc: ;
label_0x07431c: ;
label_0x074460: ;
label_0x0744dc: ;
label_0x074534: ;
label_0x0745fc: ;
label_0x074650: ;
label_0x074654: ;
label_0x0746a4: ;
label_0x0746e4: ;
label_0x0748f0: ;
label_0x074904: ;
label_0x074908: ;
label_0x074910: ;
label_0x0749b8: ;
label_0x0749f0: ;
label_0x074a04: ;
    return (DYVal)DYVal();
}

// [0x074a20..0x074abc] // Refs: UIColor
DYVal hook_or_fn_0x074a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg1, @selector(backgroundColor));
    if (!r1) goto label_0x074aa8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if ((r3 & 1)) goto label_0x074aa8;
    r4 = DYMsg(arg0, @selector(nativeBackgrounds));
    r5 = DYMsg(r4, @selector(setObject:forKey:), r1, arg1);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(arg1, @selector(setBackgroundColor:), r6);
    return arg0;

label_0x074aa8: ;
    return (DYVal)DYVal();
}

// [0x074abc..0x074ac0]
DYVal hook_or_fn_0x074abc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
}

// [0x074ac0..0x074ac4]
DYVal hook_or_fn_0x074ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
}

// [0x074bb0..0x074bfc] // Refs: TKKSConfig
DYVal hook_or_fn_0x074bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x074be8;
    r3 = DYMsg(r1, @selector(chatHideQuickActionBar));
    goto label_0x074bec;

label_0x074be8: ;
    return 0;

label_0x074bec: ;
    return (DYVal)DYVal();
}

// [0x074bfc..0x074d18] // Refs: AWEIMInputActionBarEntryItemCollectionViewCell, NSMutableArray
DYVal hook_or_fn_0x074bfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x074d00;
    if (!DYCallSDK(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell")) goto label_0x074d00;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x074cf8;
    if (0 > 0x77) goto label_0x074cf8;
    r3 = DYMsg(r1, @selector(firstObject));
    r4 = DYMsg(r1, @selector(removeObjectAtIndex:), 0);
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell"), 0, v30);
    if (!(r5 & 1)) goto label_0x074c90;
    r6 = hook_or_fn_0x074d18(r3, arg1, arg2, v30);
    goto label_0x074cec;
    r7 = DYMsg(r3, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r8) goto label_0x074ce8;

label_0x074cb4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x074cc4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x074cc4: ;
    r10 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r8) goto label_0x074cb8;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r11) goto label_0x074cb4;

label_0x074cec: ;
    goto label_0x074c48;
    if (stack_chk_guard != v8) goto label_0x074d14;
    return arg0;

label_0x074d14: ;

label_0x074c48: ;
label_0x074c90: ;
label_0x074cb8: ;
label_0x074ce8: ;
label_0x074cf8: ;
label_0x074d00: ;
    return (DYVal)DYVal();
}

// [0x074d18..0x075090] // Refs: TKKSGlassCardView, UIColor, UILabel, UIVisualEffectView
DYVal hook_or_fn_0x074d18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x075020;
    r1 = DYMsg(arg0, @selector(contentView));
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b960, arg2, v30);
    if (!(arg1 & 1)) goto label_0x074f68;
    r3 = DYMsg(r1, @selector(bounds));
    if (d2 > 20) goto label_0x075018;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(arg0, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(r1, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(r1, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r9) goto label_0x074efc;

label_0x074e04: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x074e14;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    if ((*DYVal(v8))[0] == r2) goto label_0x074ee8;
    r11 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r11);
    if (!(r12 & 1)) goto label_0x074e3c;
    r13 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    r14 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 0.0);
    goto label_0x074ee8;

label_0x074e3c: ;
    r15 = DYMsg((*DYVal(v8))[0], @selector(backgroundColor));
    if (!r15) goto label_0x074ee8;
    r16 = DYMsg((*DYVal(v8))[0], @selector(backgroundColor));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(r16, @selector(isEqual:), r17);
    if (!(r18 & 1)) goto label_0x074ea8;
    goto label_0x074ee8;
    r19 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r19, r17);
    if ((r20 & 1)) goto label_0x074ee8;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r22 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r21);
    if ((0 + 1) < r9) goto label_0x074e08;
    r23 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r23) goto label_0x074e04;
    if (r8) goto label_0x074f34;
    r24 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), &local_0x20, &local_0xa0);
    r25 = DYMsg(r24, @selector(setCapsuleShape:), 1);
    r26 = DYMsg(r24, @selector(setUserInteractionEnabled:), 0);
    r27 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b960, r24, 1);

label_0x074f34: ;
    r28 = DYMsg(r24, @selector(superview));
    if (r28 == r1) goto label_0x075038;
    r29 = DYMsg(r1, @selector(insertSubview:atIndex:), r24, 0);
    goto label_0x07503c;

label_0x074f68: ;
    if (!r24) goto label_0x074f78;
    r30 = DYMsg(r24, @selector(removeFromSuperview));
    r31 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b960, 0, 1);
    r32 = DYMsg(r1, @selector(subviews));
    r33 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0x100), 16);
    if (!r33) goto label_0x075010;

label_0x074fb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x074fc4;
    r34 = DYCallSDK(objc_enumerationMutation, r32);

label_0x074fc4: ;
    r35 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r35);
    if (!(r36 & 1)) goto label_0x074ff4;
    r37 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x074ff4;
    r38 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r39 = DYMsg(v8[0], @selector(setHidden:), 0);
    if ((0 + 1) < r33) goto label_0x074fb8;
    r40 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0x100), 16);
    if (r40) goto label_0x074fb4;
    if (stack_chk_guard != v8) goto label_0x07508c;
    return arg0;

label_0x075038: ;
    r41 = DYMsg(v0, @selector(sendSubviewToBack:), v2);
    r42 = DYMsg(r24, @selector(setHidden:), 0);
    r43 = DYMsg(r24, @selector(setAlpha:), 1);
    r44 = DYMsg(r24, @selector(setFrame:), CGRectMake(1, d1, d2, d3));
    r45 = DYMsg(r24, @selector(setCornerRadius:), (d8 * 0.5));
    r46 = DYMsg(r24, @selector(overrideUserInterfaceStyle));
    if (r46 == ((@selector(iconOnlyMode) != 0) ? 1 : (1 + 1))) goto label_0x075018;
    r47 = DYMsg(r24, @selector(setOverrideUserInterfaceStyle:), ((@selector(iconOnlyMode) != 0) ? 1 : (1 + 1)));
    r48 = DYMsg(r24, @selector(refreshGlassAppearance));
    goto label_0x075018;

label_0x07508c: ;

label_0x074e08: ;
label_0x074e14: ;
label_0x074ea8: ;
label_0x074ee8: ;
label_0x074efc: ;
label_0x074f78: ;
label_0x074fb8: ;
label_0x074ff4: ;
label_0x075010: ;
label_0x075018: ;
label_0x075020: ;
label_0x07503c: ;
    return (DYVal)DYVal();
}

// [0x075090..0x0751d8] // Refs: TKKSConfig, UIColor
DYVal hook_or_fn_0x075090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(syncBackdropAndContrast));
    r2 = DYMsg(*(arg0 + 0x20), @selector(resolvedInputVC));
    if (!r2) goto label_0x0750ec;
    r3 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b1b8, arg2, arg3);
    goto label_0x0750f0;

label_0x0750ec: ;

label_0x0750f0: ;
    r4 = DYMsg(0, @selector(inkEditor));
    if (!r4) goto label_0x075194;
    r5 = hook_or_fn_0x0752b0(r4);
    if (!r5) goto label_0x0751c0;
    r6 = DYMsg(r4, @selector(window));
    if (!r6) goto label_0x0751c0;
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r4, @selector(window));
    r9 = DYMsg(r8, @selector(traitCollection));
    r10 = DYMsg(r7, @selector(isDarkActiveForTraitCollection:), r9);
    if (!r10) goto label_0x07519c;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x0751a8;

label_0x075194: ;
    goto label_0x0751c0;

label_0x07519c: ;
    r12 = DYMsg(v0, @selector(blackColor));
    r13 = DYMsg(0, @selector(light));
    r14 = hook_or_fn_0x071e14(r4, r12, r13);
    return r2;

label_0x0751a8: ;
label_0x0751c0: ;
    return (DYVal)DYVal();
}

// [0x0751d8..0x0751fc]
DYVal hook_or_fn_0x0751d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(triggerNativeBack));
    return *(arg0 + 0x20);
}

// [0x0751fc..0x075220]
DYVal hook_or_fn_0x0751fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(triggerNativeCall));
    return *(arg0 + 0x20);
}

// [0x075220..0x075244]
DYVal hook_or_fn_0x075220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(triggerNativeChatDetail));
    return *(arg0 + 0x20);
}

// [0x075244..0x075268]
DYVal hook_or_fn_0x075244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(triggerNativeBack));
    return *(arg0 + 0x20);
}

// [0x075268..0x07528c]
DYVal hook_or_fn_0x075268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(triggerNativeCall));
    return *(arg0 + 0x20);
}

// [0x07528c..0x0752b0]
DYVal hook_or_fn_0x07528c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(triggerNativeChatDetail));
    return *(arg0 + 0x20);
}

// [0x0752b0..0x075320] // Refs: TKKSConfig
DYVal hook_or_fn_0x0752b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b1e0, arg2, arg3);
    if (!r1) goto label_0x07530c;
    r2 = DYMsg(r1, @selector(applying));
    if ((r2 & 1)) goto label_0x07530c;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r4) goto label_0x07530c;
    goto label_0x075310;

label_0x07530c: ;
    return 0;

label_0x075310: ;
    return (DYVal)DYVal();
}

// [0x075320..0x075344]
DYVal hook_or_fn_0x075320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setSyncScheduled:), 0);
    return DYMsg(arg0[0x20], @selector(attachAndRefresh));
}

// [0x075344..0x0754f0] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x075344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if ((r2 & 1)) goto label_0x075390;
    r3 = DYMsg(arg0[0x20], @selector(stopKeepingKeyboardTail));
    r4 = DYMsg(arg0[0x20], @selector(cancelOutgoingTail));
    r5 = DYMsg(arg0[0x20], @selector(setNativeTailAfterKeyboard:), 0);

label_0x075390: ;
    r6 = hook_or_fn_0x074bb0();
    r7 = DYMsg(arg0[0x20], @selector(quickActionBarSuppressed));
    if (r6 == r7) goto label_0x0754b4;
    r8 = DYMsg(arg0[0x20], @selector(setQuickActionBarSuppressed:), r6);
    r9 = DYMsg(arg0[0x20], @selector(quickActionBar));
    r10 = hook_or_fn_0x0732ec(r9, r6, r6);
    r11 = DYMsg(arg0[0x20], @selector(baseVC));
    r12 = DYMsg(r11, @selector(viewIfLoaded));
    r13 = DYMsg(r12, @selector(window));
    if (!r13) goto label_0x0754a0;
    r14 = DYMsg(arg0[0x20], @selector(baseVC));
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"inputActionBarInteractor"]);
    if (!r6) goto label_0x07548c;
    r16 = DYCallSDK(NSSelectorFromString, @"p_layoutActionBarDismissAnimated:", r6, r14, @[@"inputActionBarInteractor"]);
    r17 = DYCallSDK(objc_opt_respondsToSelector, r15, r16, r14, @[@"inputActionBarInteractor"]);
    if (!(r17 & 1)) goto label_0x07549c;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r15, @[@"actionBarIsDisplaying"], 0);
    if (!r18) goto label_0x07549c;
    r19 = DYMsg(r15, r16, 0);
    goto label_0x07549c;

label_0x07548c: ;
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r15, @"showActionBarIfNotDisplaying");

label_0x0754a0: ;
    r21 = DYMsg(arg0[0x20], @selector(keyboardHiding));
    if ((r21 & 1)) goto label_0x0754b4;
    r22 = DYMsg(arg0[0x20], @selector(setNativeTailAfterKeyboard:), 0);

label_0x0754b4: ;
    r23 = DYMsg(arg0[0x20], @selector(attachAndRefresh));
    r24 = DYMsg(arg0[0x20], @selector(resolvedTableView));
    if (!r24) goto label_0x0754e4;
    r25 = DYMsg(r24, @selector(beginUpdates));
    r26 = DYMsg(r24, @selector(endUpdates));

label_0x0754e4: ;
    return r24;

label_0x07549c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSGroupTabsAppearance

@implementation TKKSGroupTabsAppearance

// [0x074ac4..0x074ac8]
- (id)glass {
    return self->_glass;
}

// [0x074ac8..0x074ae4]
- (void)setGlass:(id)glass {
    self->_glass = glass;
    return;
}

// [0x074ae4..0x074ae8]
- (id)selectionFill {
    return self->_selectionFill;
}

// [0x074ae8..0x074b04]
- (void)setSelectionFill:(id)selectionFill {
    self->_selectionFill = selectionFill;
    return;
}

// [0x074b04..0x074b08]
- (id)nativeBackgrounds {
    return self->_nativeBackgrounds;
}

// [0x074b08..0x074b24]
- (void)setNativeBackgrounds:(id)nativeBackgrounds {
    self->_nativeBackgrounds = nativeBackgrounds;
    return;
}

// [0x074b24..0x074b28]
- (id)nativeTextColors {
    return self->_nativeTextColors;
}

// [0x074b28..0x074b44]
- (void)setNativeTextColors:(id)nativeTextColors {
    self->_nativeTextColors = nativeTextColors;
    return;
}

// [0x074b44..0x074b48]
- (id)appliedTextColors {
    return self->_appliedTextColors;
}

// [0x074b48..0x074b64]
- (void)setAppliedTextColors:(id)appliedTextColors {
    self->_appliedTextColors = appliedTextColors;
    return;
}

// [0x074b64..0x074b78]
- (id)selectedCell {
    return self->_selectedCell;
}

// [0x074b78..0x074b7c]
- (void)setSelectedCell:(id)selectedCell {
    self->_selectedCell = selectedCell;
    return;
}

// [0x074b7c..0x074b80]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x074b80..0x074b84]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    self->_lightBackdrop = lightBackdrop;
    return;
}


@end
