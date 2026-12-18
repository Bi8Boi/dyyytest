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
    r1 = [(id)arg1 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    r2 = [(id)r1 isEqual:arg0[0x20]];
    if (!r2) goto label_0x072510;
    goto label_0x072544;

label_0x072510: ;
    r3 = [arg0[0x28] traitCollection];
    r4 = hook_or_fn_0x072550(arg1, r3);
    if (!r4) goto label_0x072544;
    r5 = [arg0[0x30] addAttribute:(*NSForegroundColorAttributeName) value:arg0[0x20] range:arg2];

label_0x072544: ;
    return arg1;
}

// [0x072550..0x072688] // Refs: UIColor
DYVal hook_or_fn_0x072550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    double d0 = 0.0;
    r1 = [(id)arg0 objectForKeyedSubscript:(*NSAttachmentAttributeName)];
    if (r1) goto label_0x0725a0;
    r2 = [(id)arg0 objectForKeyedSubscript:(*NSLinkAttributeName)];
    if (!r2) goto label_0x0725bc;

label_0x0725a0: ;

label_0x0725a4: ;
    return 0;

label_0x0725bc: ;
    r3 = [(id)arg0 objectForKeyedSubscript:@"YYTextHighlight"];
    if (r3) goto label_0x0725a4;
    r4 = [(id)arg0 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    if (!r4) goto label_0x072674;
    r5 = [UIColor class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, (*NSForegroundColorAttributeName));
    if (!(r6 & 1)) goto label_0x07267c;
    r7 = [(id)r4 resolvedColorWithTraitCollection:arg1];
    r8 = [(id)r7 getRed:&local_0x18 green:&local_0x10 blue:&local_0x8 alpha:&local_0x0];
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
    r1 = [(id)arg0 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    r2 = [(id)r1 isEqual:arg1];
    if (!r2) goto label_0x0726dc;
    goto label_0x072718;

label_0x0726dc: ;
    r3 = [(id)v0 mutableCopy];
    if (!r3) goto label_0x0726f4;
    goto label_0x07270c;

label_0x0726f4: ;
    r4 = [NSMutableDictionary dictionary];
    r5 = [(id)r4 setObject:arg1 forKeyedSubscript:(*NSForegroundColorAttributeName)];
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
    r1 = [(id)arg1 superview];
    r2 = [(id)arg1 frame];
    r3 = [(id)r1 convertRect:arg0[0x20] toView:v30];
    r4 = [(id)arg2 superview];
    r5 = [(id)arg2 frame];
    r6 = [(id)r4 convertRect:arg0[0x20] toView:v30];
    r7 = DY_SDK_CALL(CGRectGetMidX, r4, arg1, arg0[0x20], v30);
    r8 = DY_SDK_CALL(CGRectGetMidX, r7, arg1, arg0[0x20], v30);
    if (d8 <= d0) goto label_0x0727e8;
    goto label_0x072808;

label_0x0727e8: ;
    r9 = DY_SDK_CALL(CGRectGetMidX);
    r10 = DY_SDK_CALL(CGRectGetMidX, r9);

label_0x072808: ;
    return v0;
}

// [0x072828..0x072830]
DYVal hook_or_fn_0x072828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] updateInputBarAppearance];
}

// [0x072830..0x0728d0]
DYVal hook_or_fn_0x072830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x0728b8;

label_0x072858: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x072868;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r3 = [arg0[0x28] nativeTailViewportFrames];
    r4 = [(id)r3 objectForKey:(*v8)[0]];
    if (!r4) goto label_0x0728a0;
    r5 = [(id)r4 CGRectValue];
    r6 = [(*v8)[0] setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((0 + 1) < r1) goto label_0x07285c;
    r7 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x072858;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0728cc;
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
    r1 = [(id)arg0 numberOfSections];

label_0x0728e8: ;
    if (cond < 0) goto label_0x072920;
    r2 = [(id)arg0 numberOfRowsInSection:(r1 - 1)];
    if (cond < 0) goto label_0x0728e8;
    r3 = [NSIndexPath indexPathForRow:(r2 - 1) inSection:(r1 - 1)];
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
    r1 = DY_SDK_CALL(CGRectGetMaxY, arg0, v30, arg2, arg3);
    r2 = [arg0[0x20] countByEnumeratingWithState:&local_0x60 objects:&local_0x128 count:16];
    if (!r2) goto label_0x072a38;

label_0x072990: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0729a0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0729a0: ;
    r4 = [v8[0] frame];
    r5 = [v8[0] superview];
    r6 = [arg0[0x28] convertPoint:r5 toView:v3];
    r7 = DY_SDK_CALL(CGRectGetMinY, r5, r5);
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, r5);
    if ((d12 - 0.0) <= (0.0 + d14)) goto label_0x072a18;
    r9 = [v8[0] setFrame:CGRectMake((0.0 + d14), d1, d2, d3)];
    if ((0 + 1) < r2) goto label_0x072994;
    r10 = [arg0[0x20] countByEnumeratingWithState:&local_0x60 objects:&local_0x128 count:16];
    if (r10) goto label_0x072990;
    r11 = [arg0[0x20] countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (!r11) goto label_0x072ac8;

label_0x072a5c: ;
    if ((*v8) == (*v8)) goto label_0x072a6c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x072a6c: ;
    r13 = [arg0[0x30] appliedTailViewportFrames];
    r14 = [v8[0] frame];
    r15 = [NSValue valueWithCGRect:v2];
    r16 = [(id)r13 setObject:r15 forKey:v8[0]];
    if ((0 + 1) < r11) goto label_0x072a60;
    r17 = [arg0[0x20] countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (r17) goto label_0x072a5c;
    r18 = [arg0[0x38] bounds];
    r19 = [arg0[0x38] convertRect:arg0[0x28] toView:&local_0xa8];
    r20 = [arg0[0x38] adjustedContentInset];
    r21 = [arg0[0x38] contentSize];
    r22 = [arg0[0x38] bounds];
    r23 = DY_SDK_CALL(CGRectGetHeight, r22, arg0[0x28], &local_0xa8);
    r24 = DY_SDK_CALL(CGRectGetMinY, r23, arg0[0x28], &local_0xa8);
    r25 = DY_SDK_CALL(CGRectGetHeight, r24, arg0[0x28], &local_0xa8);
    ftmp26 = ((((d2 + arg0[0x98]) - arg0[0x88]) + (d12 - (d2 + arg0[0x98]))) - ((d12 + arg0[0xa8]) - ((d12 + (d12 - (d2 + arg0[0x98]))) + -3)));
    r27 = [(id)r25 setSpacingTable:arg0[0x28]];
    r28 = [arg0[0x30] setNativeBottomInset:arg0[0x28]];
    r29 = [arg0[0x30] setAppliedBottomInset:arg0[0x28]];
    r30 = [arg0[0x30] setHasAppliedBottomInset:(arg0[0x98] > 0.5)];
    r31 = [arg0[0x30] setNativeTailTopInset:(arg0[0x98] > 0.5)];
    r32 = [arg0[0x30] setAppliedTailTopInset:(arg0[0x98] > 0.5)];
    r33 = [arg0[0x30] setHasAppliedTailTopInset:(d15 > 0.5)];
    if (arg0[0x70] > 0.5) goto label_0x072c0c;
    if (arg0[0x88] <= 0.5) goto label_0x072c18;

label_0x072c0c: ;
    r34 = [arg0[0x38] setContentInset:v2];

label_0x072c18: ;
    r35 = [arg0[0x38] adjustedContentInset];
    r36 = [arg0[0x38] contentSize];
    r37 = [arg0[0x38] bounds];
    r38 = DY_SDK_CALL(CGRectGetHeight, r37);
    r39 = DY_SDK_CALL(CGRectGetMinY, r38);
    r40 = [arg0[0x38] contentOffset];
    if ((d12 + (d13 - d0)) <= 0.5) goto label_0x072ca4;
    if ((arg0[0xb8] & 1)) goto label_0x072c94;
    if (arg0[0xb0] > ((arg0[0xa0] - ((d13 + arg0[0xa8]) - d12)) + 1)) goto label_0x072c94;
    if (arg0[0xb9] != 1) goto label_0x072ca4;

label_0x072c94: ;
    r41 = [arg0[0x38] contentOffset];
    r42 = [arg0[0x38] setContentOffset:0 animated:v3];

label_0x072ca4: ;
    r43 = [arg0[0x30] didLogTailSpacing];
    if ((r43 & 1)) goto label_0x072d48;
    if (arg0[0xb0] <= 22) goto label_0x072d48;
    r44 = [arg0[0x30] setDidLogTailSpacing:1];
    r45 = DY_SDK_CALL(CGRectGetHeight, r44, 1);
    r46 = DY_SDK_CALL(CGRectGetHeight, r45, 1);
    r47 = [arg0[0x40] quickActionBar];
    r48 = [(id)r47 window];
    r49 = [arg0[0x28] window];
    r50 = [TKKSRuntime log:@"[ChatTail] end gap %.0fpt, restored viewport %.0fpt (quick=%d)"];

label_0x072d48: ;
    if ((*stack_chk_guard) != v8) goto label_0x072d60;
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
    r1 = [(id)arg1 window];
    r2 = [(id)arg1 bounds];
    r3 = [(id)arg0 contentSize];
    if (!r1) goto label_0x072dd4;
    r4 = [(id)arg0 window];
    if (r4 != r1) goto label_0x072dd0;
    r5 = [(id)arg0 isDescendantOfView:arg1];
    if (!r5) goto label_0x072dd0;
    r6 = [(id)arg0 isDragging];
    if ((r6 & 1)) goto label_0x072dd0;
    r7 = [(id)arg0 isDecelerating];
    if (!r7) goto label_0x072dfc;

label_0x072dd4: ;
    return 0;
    r8 = [(id)arg0 bounds];
    r9 = DY_SDK_CALL(CGRectIsEmpty, r8, v30);
    if ((r9 & 1)) goto label_0x072dd8;
    if (d9 ls 0.0) goto label_0x072dd8;
    r10 = [(id)arg0 bounds];
    r11 = DY_SDK_CALL(CGRectGetMidX, r10, v30);
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectGetMidY, r12, v30);
    r14 = [(id)arg0 convertPoint:r1 toView:v3];
    r15 = [(id)arg0 indexPathForRowAtPoint:r1];
    if (!r15) goto label_0x072e90;
    r16 = [(id)arg0 rectForRowAtIndexPath:r15];
    r17 = DY_SDK_CALL(CGRectGetMinY, r16, v30, r15);
    r18 = [(id)arg0 cellForRowAtIndexPath:r15];
    *(v29 - 0x88) = /* weak */ r18;
    goto label_0x072f14;

label_0x072e90: ;
    r19 = [(id)arg0 visibleCells];
    r20 = [(id)r19 lastObject];
    if (!r20) goto label_0x072ef4;
    r21 = [(id)arg0 indexPathForCell:r20];
    if (!r21) goto label_0x072ef4;
    r22 = [(id)arg0 rectForRowAtIndexPath:r21];
    r23 = DY_SDK_CALL(CGRectGetMidY, r22, r21);
    r24 = [(id)arg0 convertPoint:r1 toView:v3];
    goto label_0x072e58;

label_0x072ef4: ;
    *(v29 - 0x88) = /* weak */ 0;
    r25 = [(id)arg0 numberOfSections];
    if (!(1 & 1)) goto label_0x072f28;
    goto label_0x072f38;
    r26 = [0 section];
    r27 = [(id)arg0 numberOfRowsInSection:r26];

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
    r1 = [arg0[0x20] setContentInset:arg2];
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
    r1 = [(id)*(arg0 + 0x30) window];
    if (r1 != *(arg0 + 0x28)) goto label_0x07324c;
    r2 = [(id)*(arg0 + 0x38) window];
    if (r2 != *(arg0 + 0x28)) goto label_0x073248;
    r3 = [(id)*(arg0 + 0x30) isDescendantOfView:*(arg0 + 0x38)];
    if (!r3) goto label_0x073248;
    r4 = [(id)*(arg0 + 0x38) bounds];
    if (d0 != d2) goto label_0x073248;
    r5 = [(id)*(arg0 + 0x30) isTracking];
    if ((r5 & 1)) goto label_0x073248;
    r6 = [(id)*(arg0 + 0x30) isDragging];
    if ((r6 & 1)) goto label_0x073248;
    r7 = [(id)*(arg0 + 0x30) isDecelerating];
    if ((r7 & 1)) goto label_0x073248;
    r8 = [(id)*(arg0 + 0x30) numberOfSections];
    if (arg0[0x58] != r8) goto label_0x073248;
    if (!arg0[0x20]) goto label_0x073134;
    r9 = [arg0[0x20] section];
    r10 = [(id)*(arg0 + 0x30) numberOfRowsInSection:r9];
    if (arg0[0x60] == r10) goto label_0x07313c;
    goto label_0x073250;

label_0x07312c: ;
    goto label_0x073250;

label_0x07313c: ;
    r11 = [(id)*(arg0 + 0x28) convertPoint:*(arg0 + 0x30) toView:v3];
    r12 = [(id)*(arg0 + 0x30) contentOffset];
    r13 = [(id)*(arg0 + 0x30) contentSize];
    if (!*(arg0 + 0x40)) goto label_0x0731a8;
    r14 = [(id)*(arg0 + 0x30) indexPathForCell:*(arg0 + 0x40)];
    r15 = [(id)r14 isEqual:arg0[0x20]];
    if (!r15) goto label_0x0731a8;
    r16 = [(id)*(arg0 + 0x30) rectForRowAtIndexPath:arg0[0x20]];
    r17 = DY_SDK_CALL(CGRectGetMinY, r16, arg0[0x20]);
    goto label_0x0731b8;

label_0x0731a8: ;
    if (d0 != d13) goto label_0x07324c;

label_0x0731b8: ;
    r18 = [(id)*(arg0 + 0x30) adjustedContentInset];
    r19 = [(id)*(arg0 + 0x30) bounds];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19);
    if ((d8 + (d12 - d0)) <= 1) goto label_0x07324c;
    r21 = [UIView performWithoutAnimation:&local_0x0];
    return v30;

label_0x073134: ;
label_0x073248: ;
label_0x07324c: ;
label_0x073250: ;
    return (DYVal)DYVal();
}

// [0x073284..0x0732ac]
DYVal hook_or_fn_0x073284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x0732ac..0x0732d4]
DYVal hook_or_fn_0x0732ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x0732d4..0x0732ec]
DYVal hook_or_fn_0x0732d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setContentOffset:0 animated:arg3];
}

// [0x0732ec..0x073440] // Refs: CALayer
DYVal hook_or_fn_0x0732ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x073434;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a280, v30, arg3);
    if (!arg1) goto label_0x0733a8;
    if (r1) goto label_0x073334;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a280, kCFBooleanTrue, 1);

label_0x073334: ;
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 mask];
    if (!r4) goto label_0x0733d8;
    r5 = [(id)arg0 layer];
    r6 = [(id)r5 mask];
    r7 = [(id)r6 frame];
    r8 = DY_SDK_CALL(CGRectEqualToRect, r7);
    if (!(r8 & 1)) goto label_0x0733e0;
    goto label_0x073424;
    r9 = [(id)r1 boolValue];
    if (!r9) goto label_0x073430;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, r3[0x280], 0, 1);
    r11 = [(id)arg0 layer];
    r12 = [(id)r11 setMask:0];
    goto label_0x07341c;

label_0x0733e0: ;
    r13 = CALayer.layer;
    r14 = [(id)r13 setFrame:CGRectMake(d0, d1, d2, d3)];
    r15 = [(id)arg0 layer];
    r16 = [(id)r15 setMask:r13];

label_0x07341c: ;
    r17 = [(id)arg0 setAlpha:d0];
    r18 = [(id)arg0 setUserInteractionEnabled:0];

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
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x073478;
    r2 = [(id)arg0 alpha];
    if (d0 <= 0.02) goto label_0x073494;

label_0x073478: ;
    if ((*stack_chk_guard) != v8) goto label_0x0735d0;
    return 0;
    r3 = [UILabel class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x0734d0;
    r5 = [(id)arg0 text];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x073510;
    r7 = [(id)arg0 text];
    goto label_0x073508;
    r8 = [UIButton class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r8);
    if (!(r9 & 1)) goto label_0x073568;
    r10 = [(id)arg0 currentTitle];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x073524;
    r12 = [(id)arg0 currentTitle];

label_0x073508: ;
    goto label_0x073548;

label_0x073510: ;
    r13 = [(id)arg0 attributedText];
    goto label_0x073534;

label_0x073524: ;
    r14 = [(id)arg0 currentAttributedTitle];

label_0x073534: ;
    r15 = [(id)v0 string];
    r16 = hook_or_fn_0x0735d4(r15);
    if (!(r16 & 1)) goto label_0x073568;
    goto label_0x07347c;

label_0x073568: ;
    if (!1) goto label_0x07347c;
    r17 = [(id)arg0 subviews];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r18) goto label_0x0735bc;

label_0x07358c: ;
    if ((*v8) == (*v8)) goto label_0x07359c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x073440((*v8)[0], (1 - 1));
    if ((r20 & 1)) goto label_0x0735c4;
    if ((0 + 1) < r18) goto label_0x073590;
    r21 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x073624;
    r2 = [(id)arg0 containsString:@"打开朋友通知"];
    if ((r2 & 1)) goto label_0x07361c;
    r3 = [(id)arg0 containsString:@"及时接收通知"];
    if ((r3 & 1)) goto label_0x07361c;
    r4 = [(id)arg0 containsString:@"开启消息通知"];
    if (!(r4 & 1)) goto label_0x073638;

label_0x07361c: ;
    goto label_0x073628;

label_0x073624: ;
    return 0;

label_0x073638: ;
    r5 = [(id)arg0 containsString:@"开启朋友通知"];
    goto label_0x073628;

label_0x073628: ;
    return (DYVal)DYVal();
}

// [0x07364c..0x07369c]
DYVal hook_or_fn_0x07364c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x28) callListGuardToken];
    if (r1 != arg0[0x20]) goto label_0x073690;
    r2 = [(id)*(arg0 + 0x28) restoreCallListAnchor];
    r3 = [(id)*(arg0 + 0x28) setCallListGuardToken:0];
    r4 = [(id)*(arg0 + 0x28) setCallListAnchor:0];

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
    r1 = [TKKSRuntime safePerformVoid:arg0[0x20] selectorName:@"refreshInputVCFrame"];
    r2 = [TKKSRuntime safePerformVoid:arg0[0x20] selectorName:@"syncRefreshSubviewsFrame"];
    r3 = [arg0[0x20] view];
    r4 = [(id)r3 layoutIfNeeded];
    r5 = [arg0[0x20] view];
    if (arg0[0x28] != r5) goto label_0x073870;
    r6 = [(id)r5 foldedBarViewForInput:arg0[0x20]];
    if (v22 != r6) goto label_0x07386c;
    r7 = [(id)r6 canRecoverFoldedInput:arg0[0x20] inChatView:@"syncRefreshSubviewsFrame"];
    if (!(r7 & 1)) goto label_0x07386c;
    r8 = [TKKSRuntime safeIntegerFrom:arg0[0x20] selectors:@[@"currentInputType"] defaultValue:-1];
    if (r8 != arg0[0x50]) goto label_0x073870;
    r9 = [(id)r5 bounds];
    r10 = [(id)r5 convertRect:arg0[0x40] toView:@[@"currentInputType"]];
    r11 = [arg0[0x48] bounds];
    r12 = [arg0[0x48] convertRect:arg0[0x40] toView:@[@"currentInputType"]];
    r13 = DY_SDK_CALL(CGRectGetMaxY, r12, arg1, arg0[0x40], @[@"currentInputType"]);
    r14 = DY_SDK_CALL(CGRectGetMaxY, r13, arg1, arg0[0x40], @[@"currentInputType"]);
    if ((d8 - d0) ls 1) goto label_0x073894;
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, arg1, arg0[0x40], @[@"currentInputType"]);
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, arg1, arg0[0x40], @[@"currentInputType"]);
    if ((d8 - d0) > 1) goto label_0x0738d8;
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, arg1, arg0[0x40], @[@"currentInputType"]);
    r18 = DY_SDK_CALL(CGRectGetHeight, r17, arg1, arg0[0x40], @[@"currentInputType"]);
    if ((d8 - d0) ls 2) goto label_0x07389c;
    goto label_0x0738d0;

label_0x073870: ;
    return r5;

label_0x073894: ;
    goto label_0x0738d8;
    r19 = DY_SDK_CALL(CGRectGetMaxY);
    r20 = DY_SDK_CALL(CGRectGetMaxY, r19);
    if ((d8 - d0) <= 1) goto label_0x0738d0;

label_0x0738d0: ;

label_0x0738d8: ;
    r21 = [(id)v0 movePopView:r5 inChatView:v3 down:v4];
    if (d12 == d8) goto label_0x073968;
    r22 = [TKKSRuntime safeObjectFrom:arg0[0x20] selectors:@[@"inputBarContainer"]];
    r23 = [UIView class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, arg0[0x20], @[@"inputBarContainer"]);
    if (!(r24 & 1)) goto label_0x073940;
    if (r22 == r5) goto label_0x073940;
    r25 = [arg0[0x48] isDescendantOfView:r22];
    if (!r25) goto label_0x073940;
    r26 = [(id)r22 isDescendantOfView:r5];
    if ((r26 & 1)) goto label_0x073950;

label_0x073940: ;

label_0x073950: ;
    r27 = [(id)v0 movePopView:arg0[0x48] inChatView:v3 down:v4];
    r28 = [arg0[0x48] bounds];
    r29 = [arg0[0x48] convertRect:arg0[0x40] toView:v3];
    r30 = DY_SDK_CALL(CGRectGetMaxY, r29, arg0[0x40]);
    r31 = DY_SDK_CALL(CGRectGetMaxY, r30, arg0[0x40]);
    r32 = DY_SDK_CALL(CGRectGetMaxY, r31, arg0[0x40]);
    r33 = [TKKSRuntime log:@"[ChatDock] cancelled swipe bar bottom %.1f -> %.1f (baseline %.1f)"];
    r34 = [arg0[0x38] layoutOverlays];
    r35 = [arg0[0x38] polishInputBar];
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
    r1 = [(id)*(arg0 + 0x38) popGeneration];
    if (r1 != arg0[0x40]) goto label_0x073a54;
    r2 = [(id)*(arg0 + 0x38) isShowingChatAfterPop];
    if (!r2) goto label_0x073a54;
    r3 = [(id)*(arg0 + 0x38) canRecoverFoldedInput:arg2 inChatView:arg3];
    if (!r3) goto label_0x073a54;
    r4 = [TKKSRuntime safeIntegerFrom:arg0[0x20] selectors:@[@"currentInputType"] defaultValue:-1];
    if (r4 != arg0[0x48]) goto label_0x073a54;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg0[0x20], @[@"currentInputType"]);
    if (d1 <= 1) goto label_0x073a54;
    r5 = [TKKSRuntime log:@"[ChatDock] cancelled swipe kept message position (adjustment %.1fpt)"];

label_0x073a54: ;
    return *(arg0 + 0x38);
}

// [0x073a60..0x073a84]
DYVal hook_or_fn_0x073a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 7, arg3);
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
    r1 = [(id)*(arg0 + 0x28) finishPopWithToken:arg0[0x20] cancelled:1];
    return *(arg0 + 0x28);
}

// [0x073b2c..0x073c34] // Refs: UILabel
DYVal hook_or_fn_0x073b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x073c08;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x073c08;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.02) goto label_0x073c08;
    r3 = [UILabel class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x073bac;
    r5 = [(id)arg0 text];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x073ba8;
    r7 = [(id)r5 length];
    if (r7 >= 6) goto label_0x073ba8;
    r8 = [(id)r5 integerValue];
    if (r8 <= 0) goto label_0x073bac;
    goto label_0x073c0c;

label_0x073bac: ;
    if (!arg1) goto label_0x073c08;
    r9 = [(id)arg0 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x073c00;

label_0x073bd0: ;
    if ((*v8) == (*v8)) goto label_0x073be0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x073b2c((*v8)[0], (arg1 - 1));
    if (r12) goto label_0x073c24;
    if ((0 + 1) < r10) goto label_0x073bd4;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x073bd0;

label_0x073c00: ;
    goto label_0x073c28;

label_0x073c08: ;
    if ((*stack_chk_guard) != v8) goto label_0x073c30;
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
    r1 = [TKKSConfig shared];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a288, v30, arg3);
    r3 = [(id)r1 chatGlassEnabled];
    if (!(r3 & 1)) goto label_0x073d70;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xc0 objects:&local_0x200 count:16];
    if (!r5) goto label_0x073f6c;

label_0x073cd4: ;

label_0x073cd8: ;
    if ((*v8) == g_data_0x88a000) goto label_0x073ce8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x073ce8: ;
    r7 = [UICollectionView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x073d18;
    goto label_0x073d54;
    r9 = [v8[0] class];
    r10 = [UIView class];
    if (r9 != r10) goto label_0x073d54;
    r11 = [v8[0] bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, r7);
    if (d0 <= 0.0) goto label_0x073d54;
    r13 = [v8[0] bounds];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13, r7);
    if (d0 ls d8) goto label_0x073d08;
    if ((0 + 1) < r5) goto label_0x073cd8;
    r15 = [(id)r4 countByEnumeratingWithState:&local_0xc0 objects:&local_0x200 count:16];
    if (r15) goto label_0x073cd4;
    goto label_0x073f74;
    if (!@selector(iconOnlyMode)) goto label_0x073f60;
    r16 = [@selector(iconOnlyMode) glass];
    r17 = [(id)r16 removeFromSuperview];
    r18 = [@selector(iconOnlyMode) selectionFill];
    r19 = [(id)r18 removeFromSuperview];
    r20 = [@selector(iconOnlyMode) nativeBackgrounds];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x140 objects:&local_0x300 count:16];
    if (!r21) goto label_0x073e74;

label_0x073ddc: ;

label_0x073de0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x073df0;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x073df0: ;
    r23 = [v8[0] backgroundColor];
    r24 = [(0 + 1)[0xbb0] clearColor];
    r25 = [(id)r23 isEqual:r24];
    if (!r25) goto label_0x073e58;
    r26 = [@selector(iconOnlyMode) nativeBackgrounds];
    r27 = [(id)r26 objectForKey:v8[0]];
    r28 = [v8[0] setBackgroundColor:r27];
    if ((0 + 1) < r21) goto label_0x073de0;
    r29 = [(id)r20 countByEnumeratingWithState:&local_0x140 objects:&local_0x300 count:16];
    if (r29) goto label_0x073ddc;
    r30 = [@selector(iconOnlyMode) nativeTextColors];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x100 objects:&local_0x280 count:16];
    if (!r31) goto label_0x073f48;

label_0x073ea0: ;

label_0x073ea4: ;
    if ((*v8) == (*v8)) goto label_0x073eb4;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x073eb4: ;
    r33 = [v8[0] textColor];
    r34 = [@selector(iconOnlyMode) appliedTextColors];
    r35 = [(id)r34 objectForKey:v8[0]];
    r36 = [(id)r33 isEqual:r35];
    if (!r36) goto label_0x073f30;
    r37 = [@selector(iconOnlyMode) nativeTextColors];
    r38 = [(id)r37 objectForKey:v8[0]];
    r39 = [v8[0] setTextColor:r38];
    if ((0 + 1) < r31) goto label_0x073ea4;
    r40 = [(id)r30 countByEnumeratingWithState:&local_0x100 objects:&local_0x280 count:16];
    if (r40) goto label_0x073ea0;
    r41 = DY_SDK_CALL(objc_setAssociatedObject, r40, g_data_0x88a288, 0, 1);
    goto label_0x0749f8;

label_0x073f6c: ;
    r42 = [(id)r40 bounds];
    r43 = DY_SDK_CALL(CGRectInset, r42);
    if (!v8[0]) goto label_0x0749ec;
    r44 = DY_SDK_CALL(CGRectGetWidth, r43);
    if (d0 ls 0.0) goto label_0x0749f0;
    r45 = DY_SDK_CALL(CGRectGetHeight, r44);
    if (d0 ls 0.0) goto label_0x0749f0;
    if (@selector(iconOnlyMode)) goto label_0x07414c;
    r46 = [[TKKSGroupTabsAppearance alloc] init];
    r47 = [NSMapTable weakToStrongObjectsMapTable];
    r48 = [(id)r46 setNativeBackgrounds:r47];
    r49 = [NSMapTable weakToStrongObjectsMapTable];
    r50 = [(id)r46 setNativeTextColors:r49];
    r51 = [NSMapTable weakToStrongObjectsMapTable];
    r52 = [(id)r46 setAppliedTextColors:r51];
    r53 = DY_SDK_CALL(CGRectGetHeight, [TKKSGlassCardView alloc], r51);
    r54 = [[TKKSGlassCardView alloc] initWithCornerRadius:r51 tintAlpha:v3];
    r55 = [(id)r46 setGlass:r54];
    r56 = [(id)r46 glass];
    r57 = [(id)r56 setCapsuleShape:1];
    r58 = [(id)r46 glass];
    r59 = [(id)r58 setUserInteractionEnabled:0];
    r60 = [(id)r46 glass];
    r61 = [(id)r60 setAccessibilityElementsHidden:1];
    r62 = [[UIView alloc] initWithFrame:CGRectMake((d0 * 0.5), 0.16, d2, d3)];
    r63 = [(id)r46 setSelectionFill:r62];
    r64 = [(id)r46 selectionFill];
    r65 = [(id)r64 setUserInteractionEnabled:0];
    r66 = [(id)r46 selectionFill];
    r67 = [(id)r66 setAccessibilityElementsHidden:1];
    r68 = [(id)r46 selectionFill];
    r69 = [(id)r68 layer];
    r70 = [(id)r69 setBorderWidth:0.75];
    r71 = [(id)r46 selectionFill];
    r72 = [(id)r71 setHidden:1];
    r73 = DY_SDK_CALL(objc_setAssociatedObject, r69, g_data_0x88a288, r46, 1);

label_0x07414c: ;
    r74 = [(id)r46 setLightBackdrop:r38];
    r75 = hook_or_fn_0x074a20(r46, r69, r38);
    r76 = hook_or_fn_0x074a20(r46, v8[0], r38);
    if (!v21) goto label_0x07417c;
    r77 = hook_or_fn_0x074a20(r46, v21, r38);

label_0x07417c: ;
    r78 = [(id)r46 glass];
    r79 = [(id)r78 frame];
    r80 = DY_SDK_CALL(CGRectEqualToRect, r79);
    if ((r80 & 1)) goto label_0x0741a4;
    r81 = [(id)r78 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0741a4: ;
    r82 = [(id)r78 cornerRadius];
    r83 = DY_SDK_CALL(CGRectGetHeight, r82);
    if (d12 == (d0 * 0.5)) goto label_0x0741d4;
    r84 = DY_SDK_CALL(CGRectGetHeight, r83);
    r85 = [(id)r78 setCornerRadius:((d0 * 0.5) * 0.5)];

label_0x0741d4: ;
    r86 = [(id)r78 superview];
    if (r86 == r69) goto label_0x0741fc;
    r87 = [(id)r69 insertSubview:r78 belowSubview:v8[0]];
    r88 = [(id)r78 setReadabilityFillColor:0];
    r89 = [(id)r78 setOverrideUserInterfaceStyle:1];
    r90 = [TKKSConfig shared];
    r91 = [(id)r90 liquidGlassMode];
    r92 = [(id)r78 setPrefersClearGlass:(r91 != 2)];
    r93 = [(id)r78 refreshGlassAppearance];
    r94 = [(id)r46 selectionFill];
    r95 = [UIColor colorWithWhite:(r91 != 2) alpha:v8[0]];
    r96 = [UIColor colorWithWhite:(r91 != 2) alpha:v8[0]];
    r97 = [(id)r94 backgroundColor];
    r98 = [(id)r97 isEqual:r95];
    if ((r98 & 1)) goto label_0x0742c4;
    r99 = [(id)r94 setBackgroundColor:r95];

label_0x0742c4: ;
    r100 = [(id)r94 layer];
    r101 = [(id)r100 borderColor];
    if (!r101) goto label_0x07431c;
    r102 = [(id)r94 layer];
    r103 = [(id)r102 borderColor];
    r104 = [(id)r96 CGColor];
    r105 = DY_SDK_CALL(CGColorEqualToColor, r103, r104);
    if (!(r105 & 1)) goto label_0x074320;
    goto label_0x074348;

label_0x074320: ;
    r106 = [(id)r96 CGColor];
    r107 = [(id)r94 layer];
    r108 = [(id)r107 setBorderColor:r106];

label_0x074348: ;
    r109 = [v8[0] visibleCells];
    r110 = [(id)r109 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r110) goto label_0x0746a0;

label_0x0743ac: ;

label_0x0743b0: ;
    if ((*v8) == v9) goto label_0x0743c0;
    r111 = DY_SDK_CALL(objc_enumerationMutation, r109);

label_0x0743c0: ;
    r112 = [v8[0] contentView];
    r113 = hook_or_fn_0x074a20(r46, r112);
    r114 = [(id)r46 nativeBackgrounds];
    r115 = [(id)r114 objectForKey:r112];
    if (!r115) goto label_0x07445c;
    r116 = [v8[0] traitCollection];
    r117 = [(id)r115 resolvedColorWithTraitCollection:r116];
    r118 = [(id)r117 CGColor];
    r119 = DY_SDK_CALL(CGColorGetAlpha, r118, r112, r116);
    goto label_0x074460;

label_0x07445c: ;
    r120 = [(id)r112 subviews];
    r121 = [(id)r120 countByEnumeratingWithState:&local_0x280 objects:&local_0x300 count:16];
    if (!r121) goto label_0x074654;

label_0x074490: ;

label_0x074494: ;
    if ((*v8) == (*v8)) goto label_0x0744a4;
    r122 = DY_SDK_CALL(objc_enumerationMutation, r120);

label_0x0744a4: ;
    r123 = [UILabel class];
    r124 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r123);
    if ((r124 & 1)) goto label_0x0744dc;
    if ((0 + 1) < r121) goto label_0x074494;
    r125 = [(id)r120 countByEnumeratingWithState:&local_0x280 objects:&local_0x300 count:16];
    if (r125) goto label_0x074490;
    goto label_0x074654;
    r126 = [v8[0] text];
    r127 = [(id)r126 length];
    if (!r127) goto label_0x074650;
    r128 = [(id)r46 lightBackdrop];
    if (!(r128 & 1)) goto label_0x074534;
    r129 = [UIColor colorWithRed:&local_0x280 green:&local_0x300 blue:16 alpha:v5];
    goto label_0x074544;
    r130 = [(id)r129 colorWithWhite:&local_0x280 alpha:&local_0x300];

label_0x074544: ;
    r131 = hook_or_fn_0x13ead4();
    r132 = [v8[0] textColor];
    r133 = [(id)r46 appliedTextColors];
    r134 = [(id)r133 objectForKey:v8[0]];
    r135 = [(id)r132 isEqual:r134];
    if (!(r135 & 1)) goto label_0x0745ac;
    goto label_0x0745fc;

label_0x0745ac: ;
    r136 = [v8[0] textColor];
    if (!r136) goto label_0x074604;
    r137 = [(id)r46 nativeTextColors];
    r138 = [v8[0] textColor];
    r139 = [(id)r137 setObject:r138 forKey:v8[0]];

label_0x074604: ;
    r140 = [v8[0] textColor];
    r141 = [(id)r140 isEqual:r131];
    if ((r141 & 1)) goto label_0x074630;
    r142 = [v8[0] setTextColor:r131];

label_0x074630: ;
    r143 = [(id)r46 appliedTextColors];
    r144 = [(id)r143 setObject:r131 forKey:v8[0]];
    if (!0) goto label_0x07467c;

label_0x07467c: ;
    if ((0 + 1) < r110) goto label_0x0743b0;
    r145 = [(id)r109 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r145) goto label_0x0743ac;
    goto label_0x0746a4;

label_0x0746a0: ;
    r146 = [(id)r46 selectionFill];
    if (!0) goto label_0x0746e4;
    r147 = [0 bounds];
    r148 = [0 convertRect:v8[0] toView:v3];
    goto label_0x0746f0;

label_0x0746f0: ;
    r149 = [(id)r46 glass];
    r150 = [(id)r149 frame];
    r151 = [(id)r46 glass];
    r152 = [(id)r151 superview];
    r153 = [v8[0] convertRect:r152 fromView:v3];
    r154 = DY_SDK_CALL(CGRectGetHeight, r149, r152);
    r155 = DY_SDK_CALL(CGRectGetHeight, r154, r152);
    r156 = DY_SDK_CALL(CGRectGetWidth, r155, r152);
    r157 = [(id)r146 isHidden];
    if (r157 != ((d15 <= 0.0) ? 0 : ((d0 + -6) > 12))) goto label_0x0747d8;
    r158 = [(id)r146 setHidden:r152];

label_0x0747d8: ;
    if (!((d15 <= 0.0) ? 0 : ((d0 + -6) > 12))) goto label_0x0748d4;
    r159 = DY_SDK_CALL(CGRectGetMinX);
    r160 = DY_SDK_CALL(CGRectGetMidY, r159);
    r161 = DY_SDK_CALL(CGRectGetWidth, r160);
    r162 = [(id)r146 superview];
    if (r162 == v8[0]) goto label_0x074828;
    r163 = [v8[0] insertSubview:r146 atIndex:0];

label_0x074828: ;
    r164 = [(id)r146 layer];
    r165 = [(id)r164 cornerRadius];
    if (d12 == (d15 * 0.5)) goto label_0x074874;
    r166 = [(id)r146 layer];
    r167 = [(id)r166 setCornerRadius:0.5];

label_0x074874: ;
    r168 = [(id)r46 selectedCell];
    if (!r168) goto label_0x0748e0;
    r169 = [(id)r46 selectedCell];
    if (r169 == 0) goto label_0x0748e8;
    r170 = [v8[0] window];
    if (!r170) goto label_0x0748cc;
    r171 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r170);
    if (!(r171 & 1)) goto label_0x0748f0;

label_0x0748cc: ;
    goto label_0x074904;

label_0x0748d4: ;
    goto label_0x0749c0;

label_0x0748e0: ;
    goto label_0x074910;

label_0x0748e8: ;
    goto label_0x074908;
    r172 = [(id)r146 frame];
    r173 = DY_SDK_CALL(CGRectGetHeight, r172);
    r174 = [(id)r146 frame];
    r175 = DY_SDK_CALL(CGRectEqualToRect, r174);
    if ((r175 & 1)) goto label_0x0749c0;
    if (!(d0 > 0.5)) goto label_0x074988;
    r176 = [UIView animateWithDuration:6 delay:&local_0x300 options:0 animations:v5 completion:v6];
    goto label_0x0749b8;

label_0x074988: ;
    r177 = [UIView performWithoutAnimation:&local_0x300];

label_0x0749c0: ;
    r178 = [(id)r46 setSelectedCell:v2];

label_0x0749ec: ;

label_0x0749f8: ;
    if ((*stack_chk_guard) != v8) goto label_0x074a1c;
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
    r1 = [(id)arg1 backgroundColor];
    if (!r1) goto label_0x074aa8;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 isEqual:r2];
    if ((r3 & 1)) goto label_0x074aa8;
    r4 = [(id)arg0 nativeBackgrounds];
    r5 = [(id)r4 setObject:r1 forKey:arg1];
    r6 = [UIColor clearColor];
    r7 = [(id)arg1 setBackgroundColor:r6];
    return arg0;

label_0x074aa8: ;
    return (DYVal)DYVal();
}

// [0x074abc..0x074ac0]
DYVal hook_or_fn_0x074abc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    return [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
}

// [0x074ac0..0x074ac4]
DYVal hook_or_fn_0x074ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    return [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
}

// [0x074bb0..0x074bfc] // Refs: TKKSConfig
DYVal hook_or_fn_0x074bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x074be8;
    r3 = [(id)r1 chatHideQuickActionBar];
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell")) goto label_0x074d00;
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x074cf8;
    if (0 hi 0x77) goto label_0x074cf8;
    r3 = [(id)r1 firstObject];
    r4 = [(id)r1 removeObjectAtIndex:0];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell"), 0, v30);
    if (!(r5 & 1)) goto label_0x074c90;
    r6 = hook_or_fn_0x074d18(r3, arg1, arg2, v30);
    goto label_0x074cec;
    r7 = [(id)r3 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r8) goto label_0x074ce8;

label_0x074cb4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x074cc4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x074cc4: ;
    r10 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r8) goto label_0x074cb8;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r11) goto label_0x074cb4;

label_0x074cec: ;
    goto label_0x074c48;
    if ((*stack_chk_guard) != v8) goto label_0x074d14;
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
    r1 = [(id)arg0 contentView];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b960, arg2, v30);
    if (!(arg1 & 1)) goto label_0x074f68;
    r3 = [(id)r1 bounds];
    if (d2 > 20) goto label_0x075018;
    r4 = [UIColor clearColor];
    r5 = [(id)arg0 setBackgroundColor:r4];
    r6 = [UIColor clearColor];
    r7 = [(id)r1 setBackgroundColor:r6];
    r8 = [(id)r1 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r9) goto label_0x074efc;

label_0x074e04: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x074e14;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    if ((*v8)[0] == r2) goto label_0x074ee8;
    r11 = [UIVisualEffectView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r11);
    if (!(r12 & 1)) goto label_0x074e3c;
    r13 = [(*v8)[0] setHidden:1];
    r14 = [(*v8)[0] setAlpha:0.0];
    goto label_0x074ee8;

label_0x074e3c: ;
    r15 = [(*v8)[0] backgroundColor];
    if (!r15) goto label_0x074ee8;
    r16 = [(*v8)[0] backgroundColor];
    r17 = [UIColor clearColor];
    r18 = [(id)r16 isEqual:r17];
    if (!(r18 & 1)) goto label_0x074ea8;
    goto label_0x074ee8;
    r19 = [UILabel class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r19, r17);
    if ((r20 & 1)) goto label_0x074ee8;
    r21 = [UIColor clearColor];
    r22 = [(*v8)[0] setBackgroundColor:r21];
    if ((0 + 1) < r9) goto label_0x074e08;
    r23 = [(id)r8 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r23) goto label_0x074e04;
    if (r8) goto label_0x074f34;
    r24 = [[TKKSGlassCardView alloc] initWithCornerRadius:&local_0x20 tintAlpha:&local_0xa0];
    r25 = [(id)r24 setCapsuleShape:1];
    r26 = [(id)r24 setUserInteractionEnabled:0];
    r27 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b960, r24, 1);

label_0x074f34: ;
    r28 = [(id)r24 superview];
    if (r28 == r1) goto label_0x075038;
    r29 = [(id)r1 insertSubview:r24 atIndex:0];
    goto label_0x07503c;

label_0x074f68: ;
    if (!r24) goto label_0x074f78;
    r30 = [(id)r24 removeFromSuperview];
    r31 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b960, 0, 1);
    r32 = [(id)r1 subviews];
    r33 = [(id)r32 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0x100) count:16];
    if (!r33) goto label_0x075010;

label_0x074fb4: ;
    if ((*v8) == (*v8)) goto label_0x074fc4;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r32);

label_0x074fc4: ;
    r35 = [UIVisualEffectView class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r35);
    if (!(r36 & 1)) goto label_0x074ff4;
    r37 = [v8[0] alpha];
    if (d0 <= d8) goto label_0x074ff4;
    r38 = [v8[0] setAlpha:1];
    r39 = [v8[0] setHidden:0];
    if ((0 + 1) < r33) goto label_0x074fb8;
    r40 = [(id)r32 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0x100) count:16];
    if (r40) goto label_0x074fb4;
    if ((*stack_chk_guard) != v8) goto label_0x07508c;
    return arg0;

label_0x075038: ;
    r41 = [(id)v0 sendSubviewToBack:v2];
    r42 = [(id)r24 setHidden:0];
    r43 = [(id)r24 setAlpha:1];
    r44 = [(id)r24 setFrame:CGRectMake(1, d1, d2, d3)];
    r45 = [(id)r24 setCornerRadius:(d8 * 0.5)];
    r46 = [(id)r24 overrideUserInterfaceStyle];
    if (r46 == ((@selector(iconOnlyMode) != 0) ? 1 : (1 + 1))) goto label_0x075018;
    r47 = [(id)r24 setOverrideUserInterfaceStyle:((@selector(iconOnlyMode) != 0) ? 1 : (1 + 1))];
    r48 = [(id)r24 refreshGlassAppearance];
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
    r1 = [(id)*(arg0 + 0x20) syncBackdropAndContrast];
    r2 = [(id)*(arg0 + 0x20) resolvedInputVC];
    if (!r2) goto label_0x0750ec;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b1b8, arg2, arg3);
    goto label_0x0750f0;

label_0x0750ec: ;

label_0x0750f0: ;
    r4 = [0 inkEditor];
    if (!r4) goto label_0x075194;
    r5 = hook_or_fn_0x0752b0(r4);
    if (!r5) goto label_0x0751c0;
    r6 = [(id)r4 window];
    if (!r6) goto label_0x0751c0;
    r7 = [TKKSConfig shared];
    r8 = [(id)r4 window];
    r9 = [(id)r8 traitCollection];
    r10 = [(id)r7 isDarkActiveForTraitCollection:r9];
    if (!r10) goto label_0x07519c;
    r11 = [UIColor whiteColor];
    goto label_0x0751a8;

label_0x075194: ;
    goto label_0x0751c0;

label_0x07519c: ;
    r12 = [(id)v0 blackColor];
    r13 = [0 light];
    r14 = hook_or_fn_0x071e14(r4, r12, r13);
    return r2;

label_0x0751a8: ;
label_0x0751c0: ;
    return (DYVal)DYVal();
}

// [0x0751d8..0x0751fc]
DYVal hook_or_fn_0x0751d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) triggerNativeBack];
    return *(arg0 + 0x20);
}

// [0x0751fc..0x075220]
DYVal hook_or_fn_0x0751fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) triggerNativeCall];
    return *(arg0 + 0x20);
}

// [0x075220..0x075244]
DYVal hook_or_fn_0x075220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) triggerNativeChatDetail];
    return *(arg0 + 0x20);
}

// [0x075244..0x075268]
DYVal hook_or_fn_0x075244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) triggerNativeBack];
    return *(arg0 + 0x20);
}

// [0x075268..0x07528c]
DYVal hook_or_fn_0x075268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) triggerNativeCall];
    return *(arg0 + 0x20);
}

// [0x07528c..0x0752b0]
DYVal hook_or_fn_0x07528c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) triggerNativeChatDetail];
    return *(arg0 + 0x20);
}

// [0x0752b0..0x075320] // Refs: TKKSConfig
DYVal hook_or_fn_0x0752b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b1e0, arg2, arg3);
    if (!r1) goto label_0x07530c;
    r2 = [(id)r1 applying];
    if ((r2 & 1)) goto label_0x07530c;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 chatGlassEnabled];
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
    r1 = [arg0[0x20] setSyncScheduled:0];
    return [arg0[0x20] attachAndRefresh];
}

// [0x075344..0x0754f0] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x075344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if ((r2 & 1)) goto label_0x075390;
    r3 = [arg0[0x20] stopKeepingKeyboardTail];
    r4 = [arg0[0x20] cancelOutgoingTail];
    r5 = [arg0[0x20] setNativeTailAfterKeyboard:0];

label_0x075390: ;
    r6 = hook_or_fn_0x074bb0();
    r7 = [arg0[0x20] quickActionBarSuppressed];
    if (r6 == r7) goto label_0x0754b4;
    r8 = [arg0[0x20] setQuickActionBarSuppressed:r6];
    r9 = [arg0[0x20] quickActionBar];
    r10 = hook_or_fn_0x0732ec(r9, r6, r6);
    r11 = [arg0[0x20] baseVC];
    r12 = [(id)r11 viewIfLoaded];
    r13 = [(id)r12 window];
    if (!r13) goto label_0x0754a0;
    r14 = [arg0[0x20] baseVC];
    r15 = [TKKSRuntime safeObjectFrom:r14 selectors:@[@"inputActionBarInteractor"]];
    if (!r6) goto label_0x07548c;
    r16 = DY_SDK_CALL(NSSelectorFromString, @"p_layoutActionBarDismissAnimated:", r6, r14, @[@"inputActionBarInteractor"]);
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r15, r16, r14, @[@"inputActionBarInteractor"]);
    if (!(r17 & 1)) goto label_0x07549c;
    r18 = [TKKSRuntime safeBoolFrom:r15 selectors:@[@"actionBarIsDisplaying"] defaultValue:0];
    if (!r18) goto label_0x07549c;
    r19 = objc_msgSend(r15, r16, 0);
    goto label_0x07549c;

label_0x07548c: ;
    r20 = [TKKSRuntime safePerformVoid:r15 selectorName:@"showActionBarIfNotDisplaying"];

label_0x0754a0: ;
    r21 = [arg0[0x20] keyboardHiding];
    if ((r21 & 1)) goto label_0x0754b4;
    r22 = [arg0[0x20] setNativeTailAfterKeyboard:0];

label_0x0754b4: ;
    r23 = [arg0[0x20] attachAndRefresh];
    r24 = [arg0[0x20] resolvedTableView];
    if (!r24) goto label_0x0754e4;
    r25 = [(id)r24 beginUpdates];
    r26 = [(id)r24 endUpdates];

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

// [0x074b84..0x074bb0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
