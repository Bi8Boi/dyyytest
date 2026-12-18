// ============================================================================
//  TKKSFeedOffsets.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSFeedOffsets : NSObject
//  Layout    : Binary Class @ 0x880ed0 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 17 methods, 21 helper/hook funcs
//  Class Refs: AFDFamiliarViewController, AWEAwemeDetailTableViewController, AWEDPlayerProgressContainerView, AWEElementStackView, AWEFamiliarTabSlidingViewController, AWEFeedContainerViewController, AWEFeedGeneralArticleCellViewController, AWEFeedProgressSlider (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x08bea4..0x08beac]
DYVal hook_or_fn_0x08bea4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshRailIcons));
}

// [0x08beac..0x08bf08]
DYVal hook_or_fn_0x08beac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSSelectorFromString, @"elementByClassName:", arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x08bef0;
    r3 = DYMsg(arg0, r1, arg1);
    goto label_0x08bef4;

label_0x08bef0: ;
    return 0;

label_0x08bef4: ;
    return (DYVal)DYVal();
}

// [0x08bf08..0x08c0e4] // Refs: TKKSRuntime
DYVal hook_or_fn_0x08bf08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = hook_or_fn_0x08380c(arg0, @"button", arg2, arg3);
    if (!r1) goto label_0x08bf50;
    goto label_0x08bfcc;

label_0x08bf50: ;
    r2 = hook_or_fn_0x08380c(arg0, @"commentButton");
    if (!r2) goto label_0x08bf7c;
    goto label_0x08bfc8;

label_0x08bf7c: ;
    r3 = hook_or_fn_0x08380c(arg0, @"favoriteButton");
    if (!r3) goto label_0x08bfa8;
    goto label_0x08bfc4;

label_0x08bfa8: ;
    r4 = hook_or_fn_0x08380c(arg0, @"shareButton");
    r5 = hook_or_fn_0x083ee8(r4, arg1);
    if ((r5 & 1)) goto label_0x08c01c;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"viewElement"]);
    r7 = hook_or_fn_0x08380c(r6, @"likeButton", arg0, @[@"viewElement"]);

label_0x08c01c: ;
    if (!r7) goto label_0x08c02c;
    r8 = DYMsg(r7, @selector(isDescendantOfView:), arg1);
    if ((r8 & 1)) goto label_0x08c050;

label_0x08c02c: ;
    r9 = hook_or_fn_0x08380c(arg0, @"elementView");
    if (!r9) goto label_0x08c05c;
    r10 = DYMsg(r9, @selector(isDescendantOfView:), arg1);
    if ((r10 & 1)) goto label_0x08c080;

label_0x08c05c: ;
    r11 = hook_or_fn_0x08380c(arg0, @"musicView");
    if (!r11) goto label_0x08c08c;
    r12 = DYMsg(r11, @selector(isDescendantOfView:), arg1);
    if ((r12 & 1)) goto label_0x08c0ac;

label_0x08c08c: ;
    r13 = hook_or_fn_0x08380c(arg0, @"view");

label_0x08c0ac: ;
    if (r13 == arg1) goto label_0x08c0c4;
    r14 = hook_or_fn_0x083ee8(r13, arg1);
    goto label_0x08c0c8;

label_0x08c0c4: ;
    return 0;

label_0x08bfc4: ;
label_0x08bfc8: ;
label_0x08bfcc: ;
label_0x08c050: ;
label_0x08c080: ;
label_0x08c0c8: ;
    return (DYVal)DYVal();
}

// [0x08c0e4..0x08c240] // Refs: TKKSHomeRailGlyphView, UIImageView
DYVal hook_or_fn_0x08c0e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x08c140;
    if (((arg1 >> 63) & 1)) goto label_0x08c140;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x08c13c;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x08c13c;
    r3 = DYMsg(objc_getClass("TKKSHomeRailGlyphView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x08c158;

label_0x08c13c: ;
    if (stack_chk_guard != v8) goto label_0x08c23c;
    return 0;
    r5 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x08c188;
    r7 = DYMsg(arg0, @selector(image));
    if (!r7) goto label_0x08c188;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectIsEmpty, r8, r5);
    if (!(r9 & 1)) goto label_0x08c230;
    r10 = DYMsg(arg0, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x08c224;

label_0x08c1b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x08c1c0;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x08c0e4((*DYVal(v8))[0], (arg1 - 1));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, (arg1 - 1));
    r16 = DYMsg(r13, @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, (arg1 - 1));
    if (r13 <= 0) goto label_0x08c208;
    if ((0 + 1) < r11) goto label_0x08c1b4;
    r18 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r18) goto label_0x08c1b0;
    goto label_0x08c228;

label_0x08c224: ;
    goto label_0x08c140;
    goto label_0x08c140;

label_0x08c23c: ;

label_0x08c140: ;
label_0x08c158: ;
label_0x08c188: ;
label_0x08c1b4: ;
label_0x08c1c0: ;
label_0x08c208: ;
label_0x08c228: ;
label_0x08c230: ;
    return (DYVal)DYVal();
}

// [0x08c240..0x08c298] // Refs: NSNull
DYVal hook_or_fn_0x08c240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x08c28c;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg1 == r1) goto label_0x08c28c;
    r2 = DYMsg(arg0[0x20], @selector(containsObject:), arg1);
    if ((r2 & 1)) goto label_0x08c28c;
    r3 = DYMsg(arg0[0x20], @selector(addObject:), arg1);

label_0x08c28c: ;
    return arg1;
}

// [0x08c298..0x08c350] // Refs: UIControl
DYVal hook_or_fn_0x08c298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x08c324;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x08c2d0;
    r3 = DYMsg(arg0, @selector(isSelected));
    if (!(r3 & 1)) goto label_0x08c2d0;
    goto label_0x08c334;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x08c330;

label_0x08c2f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x08c300;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x08c298((*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x08c32c;
    if ((0 + 1) < r5) goto label_0x08c2f4;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x08c2f0;
    goto label_0x08c330;

label_0x08c324: ;
    goto label_0x08c334;

label_0x08c32c: ;
    if (stack_chk_guard != v8) goto label_0x08c34c;
    return 1;

label_0x08c34c: ;

label_0x08c2d0: ;
label_0x08c2f4: ;
label_0x08c300: ;
label_0x08c330: ;
label_0x08c334: ;
    return (DYVal)DYVal();
}

// [0x08c350..0x08c3c8]
DYVal hook_or_fn_0x08c350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = hook_or_fn_0x08beac(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x08bf08(r1, arg2, arg2, v30);
    if (!r2) goto label_0x08c3b0;
    r3 = DYMsg(arg2, @selector(superview));
    r4 = hook_or_fn_0x08c728(r2, r3, arg2, v30);
    goto label_0x08c3b4;
    return arg2;

label_0x08c3b0: ;
label_0x08c3b4: ;
    return (DYVal)DYVal();
}

// [0x08c3c8..0x08c480]
DYVal hook_or_fn_0x08c3c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    r1 = hook_or_fn_0x08beac(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x08bf08(r1, arg2, arg2, v30);
    if (!r2) goto label_0x08c438;
    r3 = hook_or_fn_0x08c0e4(r2, 4, arg2, v30);
    if (!r3) goto label_0x08c430;
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectIsEmpty, r4, 4, arg2, v30);
    if (!r5) goto label_0x08c440;
    goto label_0x08c468;
    goto label_0x08c46c;
    r6 = DYMsg(r3, @selector(bounds));
    r7 = DYMsg(arg2, @selector(superview));
    r8 = DYMsg(r3, @selector(convertRect:toView:), r7, v30);
    return arg2;

label_0x08c430: ;
label_0x08c438: ;
label_0x08c440: ;
label_0x08c468: ;
label_0x08c46c: ;
    return (DYVal)DYVal();
}

// [0x08c480..0x08c568]
DYVal hook_or_fn_0x08c480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!arg0) goto label_0x08c548;
    if (((arg2 >> 63) & 1)) goto label_0x08c548;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x08c53c;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, arg1, arg2, v30);
    r4 = DYMsg(r3, @selector(isEqualToString:), arg1);
    if (!r4) goto label_0x08c4dc;
    goto label_0x08c548;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x08c538;

label_0x08c4fc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x08c50c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x08c480((*DYVal(v8))[0], arg1, (arg2 - 1));
    if (r8) goto label_0x08c544;
    if ((0 + 1) < r6) goto label_0x08c500;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x08c4fc;

label_0x08c53c: ;
    goto label_0x08c548;
    if (stack_chk_guard != v8) goto label_0x08c564;
    return v0;

label_0x08c564: ;

label_0x08c4dc: ;
label_0x08c500: ;
label_0x08c50c: ;
label_0x08c538: ;
label_0x08c544: ;
label_0x08c548: ;
    return (DYVal)DYVal();
}

// [0x08c568..0x08c67c]
DYVal hook_or_fn_0x08c568(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (((arg3 >> 63) & 1)) goto label_0x08c5ac;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x08c5ac;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x08c5dc;
    if (stack_chk_guard != CGRectNull) goto label_0x08c678;
    return v30;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x08c5f0;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectIsEmpty, r4, arg2, arg2, arg3);
    if (!(r5 & 1)) goto label_0x08c668;
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x08c660;

label_0x08c614: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x08c624;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x08c568((*DYVal(v8))[0], arg1, arg2, (arg3 - 1));
    r10 = DYCallSDK(CGRectIsNull, r9, arg1, arg2, (arg3 - 1));
    if ((r10 & 1)) goto label_0x08c64c;
    r11 = DYCallSDK(CGRectUnion, r10, arg1, arg2, (arg3 - 1));
    if ((0 + 1) < r7) goto label_0x08c618;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x08c614;
    goto label_0x08c5b0;
    r13 = hook_or_fn_0x08c728(arg0, arg1, &local_0x0, &local_0x48);
    goto label_0x08c5b0;

label_0x08c678: ;

label_0x08c5ac: ;
label_0x08c5b0: ;
label_0x08c5dc: ;
label_0x08c5f0: ;
label_0x08c618: ;
label_0x08c624: ;
label_0x08c64c: ;
label_0x08c660: ;
label_0x08c668: ;
    return (DYVal)DYVal();
}

// [0x08c67c..0x08c728]
DYVal hook_or_fn_0x08c67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x08c6f4;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(presentationLayer));
    if (!r2) goto label_0x08c6fc;
    r3 = DYMsg(r2, @selector(opacity));
    r4 = DYMsg(arg0, @selector(isHidden));
    goto label_0x08c714;

label_0x08c6f4: ;
    goto label_0x08c718;
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r5 & 1)) goto label_0x08c714;
    r6 = DYMsg(arg0, @selector(alpha));
    return arg0;

label_0x08c6fc: ;
label_0x08c714: ;
label_0x08c718: ;
    return (DYVal)DYVal();
}

// [0x08c728..0x08c908]
DYVal hook_or_fn_0x08c728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3, v30;
    r1 = hook_or_fn_0x08380c(arg0, @"buttonImageView", v30, arg3);
    if (!r1) goto label_0x08c770;
    goto label_0x08c78c;

label_0x08c770: ;
    r2 = hook_or_fn_0x08380c(arg0, @"aweImageView");
    r3 = hook_or_fn_0x08380c(arg0, @"buttonLabel");
    r4 = hook_or_fn_0x083fb0(r2, arg1, 2);
    r5 = hook_or_fn_0x083fb0(r3, arg1, 0);
    r6 = DYCallSDK(CGRectIsNull, r5, arg1, 0);
    if (!r6) goto label_0x08c88c;
    r7 = hook_or_fn_0x08c480(arg0, @"AWEFeedVideoButtonContainerView", 2);
    if (!r7) goto label_0x08c80c;
    r8 = DYMsg(r7, @selector(isHidden));
    if ((r8 & 1)) goto label_0x08c80c;
    r9 = DYMsg(r7, @selector(bounds));
    r10 = DYCallSDK(CGRectIsEmpty, r9, @"AWEFeedVideoButtonContainerView", 2);
    if (!(r10 & 1)) goto label_0x08c870;
    r11 = DYMsg(arg0, @selector(isHidden));
    if ((r11 & 1)) goto label_0x08c888;
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectIsEmpty, r12, @"AWEFeedVideoButtonContainerView", 2);
    if ((r13 & 1)) goto label_0x08c888;
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r16 = DYCallSDK(CGRectGetHeight, r15, @"AWEFeedVideoButtonContainerView", arg1);
    r17 = DYCallSDK(CGRectGetMidX, r16, @"AWEFeedVideoButtonContainerView", arg1);
    r18 = DYCallSDK(CGRectGetMinY, r17, @"AWEFeedVideoButtonContainerView", arg1);
    goto label_0x08c888;
    r19 = DYMsg(r7, @selector(bounds));
    r20 = DYMsg(r7, @selector(convertRect:toView:), arg1, v3);
    r21 = DYCallSDK(CGRectIsNull, r7, @"AWEFeedVideoButtonContainerView", arg1);
    if ((r21 & 1)) goto label_0x08c8a4;
    r22 = DYCallSDK(CGRectIsNull, r21, @"AWEFeedVideoButtonContainerView", arg1);
    if (!(r22 & 1)) goto label_0x08c8c0;
    r23 = DYCallSDK(CGRectIsNull, r22, @"AWEFeedVideoButtonContainerView", arg1);
    if (!r23) goto label_0x08c8e8;
    r24 = hook_or_fn_0x083fb0(arg0, arg1, 5);
    goto label_0x08c8dc;
    r25 = DYCallSDK(CGRectUnion, r24, arg1, 5);
    return arg0;

label_0x08c78c: ;
label_0x08c80c: ;
label_0x08c870: ;
label_0x08c888: ;
label_0x08c88c: ;
label_0x08c8a4: ;
label_0x08c8c0: ;
label_0x08c8dc: ;
label_0x08c8e8: ;
    return (DYVal)DYVal();
}

// [0x08c908..0x08cac4] // Refs: TKKSRuntime
DYVal hook_or_fn_0x08c908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x08ca3c;
    if (((arg2 >> 63) & 1)) goto label_0x08ca3c;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"imageNameString"]);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x08c9cc;
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x08c9a8;
    r4 = DYMsg(r1, @selector(lowercaseString));
    r5 = DYMsg(r4, @selector(containsString:), @"like_after");
    if ((r5 & 1)) goto label_0x08c998;
    r6 = DYMsg(r4, @selector(containsString:), @"like_before");
    if (!(r6 & 1)) goto label_0x08ca58;

label_0x08c998: ;
    goto label_0x08c9ac;

label_0x08c9a8: ;
    if (!0) goto label_0x08c9cc;
    r7 = DYMsg(0, @selector(isEqualToString:), arg1);
    if (!r7) goto label_0x08c9cc;
    goto label_0x08ca38;
    r8 = DYMsg(arg0, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x08ca28;

label_0x08c9ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08c9fc;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x08c908((*DYVal(v8))[0], arg1, (arg2 - 1));
    if (r11) goto label_0x08ca34;
    if ((0 + 1) < r9) goto label_0x08c9f0;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x08c9ec;
    goto label_0x08ca38;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x08cac0;
    return r8;

label_0x08ca58: ;
    r13 = DYMsg(r8, @selector(containsString:), @"unfavorite");
    if ((r13 & 1)) goto label_0x08ca78;
    r14 = DYMsg(r8, @selector(containsString:), @"favorite");
    if (!(r14 & 1)) goto label_0x08ca84;

label_0x08ca78: ;
    goto label_0x08c9a0;

label_0x08ca84: ;
    r15 = DYMsg(r8, @selector(containsString:), @"comment");
    if (!(r15 & 1)) goto label_0x08caa0;
    goto label_0x08c9a0;

label_0x08caa0: ;
    r16 = DYMsg(r8, @selector(containsString:), @"share");
    goto label_0x08c9a0;

label_0x08cac0: ;

label_0x08c9a0: ;
label_0x08c9ac: ;
label_0x08c9cc: ;
label_0x08c9f0: ;
label_0x08c9fc: ;
label_0x08ca28: ;
label_0x08ca34: ;
label_0x08ca38: ;
label_0x08ca3c: ;
    return (DYVal)DYVal();
}

// [0x08cac4..0x08cb88] // Refs: TKKSRuntime
DYVal hook_or_fn_0x08cac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x08cb7c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setPerItemRelayoutPending:), 0);
    if (!*(arg0 + 0x28)) goto label_0x08cb74;
    if (!*(arg0 + 0x30)) goto label_0x08cb74;
    r2 = DYMsg(*(arg0 + 0x20), @selector(visibilityView));
    if (r2 != *(arg0 + 0x28)) goto label_0x08cb74;
    r3 = DYMsg(*(arg0 + 0x20), @selector(controller));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"rightContainer"]);
    r5 = DYMsg(*(arg0 + 0x20), @selector(layoutPerItemPlatesBehind:host:container:), *(arg0 + 0x28), *(arg0 + 0x30), r4);
    r6 = DYMsg(*(arg0 + 0x20), @selector(startVisibilityTracking:), *(arg0 + 0x28));

label_0x08cb7c: ;
    return *(arg0 + 0x20);

label_0x08cb74: ;
    return (DYVal)DYVal();
}

// [0x08cb88..0x08cbac]
DYVal hook_or_fn_0x08cb88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), arg2, arg3);
}

// [0x08cbac..0x08cbcc]
DYVal hook_or_fn_0x08cbac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_destroyWeak, (arg0 + 0x20), arg1, arg2, arg3);
}

// [0x08cbcc..0x08cd5c] // Refs: TKKSConfig, TKKSFeedOffsets
DYVal hook_or_fn_0x08cbcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a2b8, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bddc, arg2, arg3);
    r3 = DYMsg(r2, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x08cc8c;

label_0x08cc34: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x08cc44;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(container));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x08cc78;
    r8 = DYMsg((*DYVal(v8))[0], @selector(sync));
    if ((0 + 1) < r4) goto label_0x08cc38;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x08cc34;
    if (r1) goto label_0x08cd34;
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(homeVideoProgressOffset));
    if (r11) goto label_0x08cd14;
    r12 = DYMsg(r10, @selector(homeImageIndicatorOffset));
    if (r12) goto label_0x08cd14;
    r13 = DYMsg(r10, @selector(homeRelatedBarOffset));
    if (r13) goto label_0x08cd14;
    r14 = DYMsg(r10, @selector(homeVideoFullScreen));
    if ((r14 & 1)) goto label_0x08cd14;
    r15 = DYMsg(r10, @selector(homeDockEnabled));
    if (!r15) goto label_0x08cce4;
    r16 = hook_or_fn_0x020708(r15, &local_0x0, &local_0x40);
    if ((r16 & 1)) goto label_0x08cd14;

label_0x08cce4: ;
    r17 = DYMsg(r10, @selector(progressTimePlacement));
    if (r17) goto label_0x08cd14;
    r18 = DYMsg(r10, @selector(homeRailVerticalOffset));
    if (r18) goto label_0x08cd14;
    r19 = DYMsg(r10, @selector(homeRailGlassEnabled));
    if ((r19 & 1)) goto label_0x08cd14;
    r20 = hook_or_fn_0x45e698(r19);
    if ((r20 & 1)) goto label_0x08cd14;
    r21 = DYMsg(0, @selector(count));
    if (!r21) goto label_0x08cd40;

label_0x08cd14: ;
    r22 = DYMsg(objc_getClass("TKKSFeedOffsets"), @selector(new));
    r23 = DYMsg(r22, @selector(setController:), arg0);
    r24 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a2b8, r22, 1);

label_0x08cd34: ;
    r25 = DYMsg(r22, @selector(apply));
    if (stack_chk_guard != v8) goto label_0x08cd58;
    return arg0;

label_0x08cd58: ;

label_0x08cc38: ;
label_0x08cc44: ;
label_0x08cc78: ;
label_0x08cc8c: ;
label_0x08cd40: ;
    return (DYVal)DYVal();
}

// [0x08cd5c..0x08ce4c] // Refs: TKKSConfig
DYVal hook_or_fn_0x08cd5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x20)) goto label_0x08ce10;
    r1 = DYMsg(*(arg0 + 0x20), @selector(controller));
    if (!r1) goto label_0x08ce0c;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x08ce0c;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x08ce0c;
    r5 = hook_or_fn_0x08380c(r1, @"rightContainerView", arg2, arg3);
    if (!r5) goto label_0x08ce08;
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x08ce04;
    r7 = DYMsg(r5, @selector(isHidden));
    if (!r7) goto label_0x08ce1c;

label_0x08ce10: ;
    return *(arg0 + 0x20);
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(homeRailGlassEnabled));
    if (!r9) goto label_0x08ce08;
    r10 = DYMsg(*(arg0 + 0x20), @selector(layoutRailPlatesBehind:), r5);
    goto label_0x08ce08;

label_0x08ce04: ;
label_0x08ce08: ;
label_0x08ce0c: ;
label_0x08ce1c: ;
    return (DYVal)DYVal();
}

// [0x08edb0..0x08eea4] // Refs: AFDFamiliarViewController, AWEAwemeDetailTableViewController, AWEFamiliarTabSlidingViewController, AWEFeedContainerViewController
DYVal hook_or_fn_0x08edb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x08ee80;

label_0x08ee08: ;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x08ee64;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEAwemeDetailTableViewController"));
    if ((r3 & 1)) goto label_0x08ee80;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWESearchVideoFeedTableViewController"));
    if ((r4 & 1)) goto label_0x08ee80;
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEProfilePostDetailContainerViewController"));
    if ((r5 & 1)) goto label_0x08ee80;
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEFeedContainerViewController"));
    if ((r6 & 1)) goto label_0x08ee88;
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AFDFamiliarViewController"));
    if ((r7 & 1)) goto label_0x08ee88;
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEFamiliarTabSlidingViewController"));
    if ((r8 & 1)) goto label_0x08ee88;

label_0x08ee64: ;
    r9 = DYMsg(arg0, @selector(nextResponder));
    if (r9) goto label_0x08ee08;

label_0x08ee80: ;
    goto label_0x08ee90;
    return r9;

label_0x08ee88: ;
label_0x08ee90: ;
    return (DYVal)DYVal();
}

// [0x08eea4..0x08efd4] // Refs: UIControl, UIImageView, UILabel
DYVal hook_or_fn_0x08eea4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v4, v8;
    if (!arg2) goto label_0x08efbc;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r2) goto label_0x08efb8;

label_0x08ef08: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x08ef18;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x08ef18: ;
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if ((r5 & 1)) goto label_0x08efa4;
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if ((r7 & 1)) goto label_0x08efa4;
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], arg3);
    if ((r8 & 1)) goto label_0x08ef58;
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], v4);
    if (!(r9 & 1)) goto label_0x08ef60;

label_0x08ef58: ;
    r10 = DYMsg(arg1, @selector(addObject:), v8[0]);

label_0x08ef60: ;
    r11 = DYMsg(v8[0], @selector(subviews));
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x08efa0;
    r13 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if ((r14 & 1)) goto label_0x08efa4;
    r15 = hook_or_fn_0x08eea4(v8[0], r13, (arg2 - 1), arg3);
    goto label_0x08efa4;
    if ((0 + 1) < r2) goto label_0x08ef0c;
    r16 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r16) goto label_0x08ef08;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x08efd0;
    return arg1;

label_0x08efd0: ;

label_0x08ef0c: ;
label_0x08efa0: ;
label_0x08efa4: ;
label_0x08efb8: ;
label_0x08efbc: ;
    return (DYVal)DYVal();
}

// [0x08efd4..0x08f1ec] // Refs: AWEDPlayerProgressContainerView, AWEPlayInteractionProgressContainerView, TKKSHomeNativePresentation, TKKSRuntime
DYVal hook_or_fn_0x08efd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = DYMsg(arg0, @selector(superview));
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);
    if ((r2 & 1)) goto label_0x08f018;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEPlayInteractionProgressContainerView"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x08f1d4;

label_0x08f018: ;
    r4 = DYCallSDK(objc_getAssociatedObject, r1, 0x88b971);
    if (r4) goto label_0x08f090;
    r5 = DYMsg(objc_getClass("TKKSTrackBinding"), @selector(new));
    r6 = DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(new));
    r7 = DYMsg(r5, @selector(setPlacement:), r6);
    r8 = DYMsg(r5, @selector(placement));
    r9 = DYMsg(r8, @selector(setView:), r1);
    r10 = DYMsg(r5, @selector(setContainer:), r1);
    r11 = DYCallSDK(objc_setAssociatedObject, r1, 0x88b971, r5, 1);
    r12 = DYMsg(0, @selector(addObject:), r5);

label_0x08f090: ;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"progressSliderDelegate"]);
    r14 = DYMsg(r5, @selector(slider));
    if (r14 == arg0) goto label_0x08f154;
    r15 = hook_or_fn_0x08380c(r13, @"progressSlider", arg0, @[@"progressSliderDelegate"]);
    if (!r15) goto label_0x08f150;
    if (r15 == arg0) goto label_0x08f150;
    r16 = DYMsg(r15, @selector(superview));
    if (r16 != r1) goto label_0x08f150;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r15, @[@"progressSliderDelegate"]);

label_0x08f154: ;
    r18 = DYMsg(r5, @selector(slider));
    if (r18 == r15) goto label_0x08f174;
    goto label_0x08f194;

label_0x08f174: ;
    r19 = DYMsg(r5, @selector(core));
    if (r19 == ((r17 == 0) ? DYVal(r13 ) : DYVal(r17))) goto label_0x08f1cc;
    r20 = DYMsg(r5, @selector(setSlider:), r15);
    r21 = DYMsg(r5, @selector(setCore:), ((r17 == 0) ? DYVal(r13 ) : DYVal(r17)));
    r22 = DYMsg(r5, @selector(setClockItemID:), 0);
    r23 = DYMsg(r5, @selector(setClockModel:), 0);
    r24 = DYMsg(r5, @selector(setReceivedTick:), 0);
    r25 = DYMsg(r5, @selector(setDuration:), 0);
    r26 = DYMsg(r5, @selector(setElapsed:), 0);
    goto label_0x08f1d8;

label_0x08f1d4: ;
    return 0;

label_0x08f150: ;
label_0x08f194: ;
label_0x08f1cc: ;
label_0x08f1d8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSFeedOffsets

@implementation TKKSFeedOffsets

// [0x08ce4c..0x08cef4]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFeedOffsets")), @selector(init));
    if (!r1) goto label_0x08cee4;
    r2 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x18) = r2;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserver:selector:name:object:), r1, @selector(apply), @"TKKSConfigDidChangeNotification", 0);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(applyLiveRightStack), @"DIInsRightStackLiveDidChangeNotification", 0);
    return r1;

label_0x08cee4: ;
    return (id)DYVal();
}

// [0x08cef4..0x08cf34]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFeedOffsets")), @selector(dealloc));
    return;
}

// [0x08cf34..0x08d0f8]
- (void)applyLiveRightStack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v30, v4, v5;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(controller));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    if (!r2) goto label_0x08d0e8;
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x08d0e8;
    r4 = hook_or_fn_0x4509b4(r3, v30);
    if ((r4 & 1)) goto label_0x08d0e8;
    r5 = hook_or_fn_0x44d0c8(r4, v30);
    if ((r5 & 1)) goto label_0x08d0e8;
    r6 = hook_or_fn_0x08380c(r1, @"rightContainerView");
    if (!r6) goto label_0x08d0e4;
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x08d0e4;
    r8 = DYMsg(r6, @selector(isHidden));
    if ((r8 & 1)) goto label_0x08d0e4;
    r9 = DYMsg(self, @selector(placements));
    r10 = DYMsg(r9, @selector(objectForKey:), r6);
    if (r10) goto label_0x08d028;
    r11 = DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(new));
    r12 = DYMsg(r11, @selector(setView:), r6);
    r13 = DYMsg(self, @selector(placements));
    r14 = DYMsg(r13, @selector(setObject:forKey:), r11, r6);
    r15 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r16 = DYMsg(r15, @selector(homeRailGlassEnabled));
    if (!r16) goto label_0x08d0dc;
    r17 = DYMsg(self, @selector(lastRightBaseShift));
    r18 = DYMsg(r15, @selector(homeRailVerticalOffset));
    r19 = hook_or_fn_0x44d008(r18, @"rightContainerView", r11, r6);
    r20 = hook_or_fn_0x44d038(r19, @"rightContainerView", r11, r6);
    r21 = hook_or_fn_0x44d068(r20, @"rightContainerView", r11, r6);
    r22 = hook_or_fn_0x44d098(r21, @"rightContainerView", r11, r6);
    r23 = DYMsg(r11, @selector(setRightTransformWithBaseLiftY:userX:userY:userScale:), r11, r6, v4, v5);
    r24 = DYMsg(r6, @selector(alpha));
    if ((d8 - d0) > 0.05) goto label_0x08d0a4;
    if (d8 <= 0.05) goto label_0x08d0ac;

label_0x08d0a4: ;
    r25 = DYMsg(r6, @selector(setAlpha:), d0);
    r26 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b290);
    if (!r26) goto label_0x08d0d8;
    r27 = DYMsg(r15, @selector(homeRailGlassEnabled));
    if (!r27) goto label_0x08d0d8;
    r28 = DYMsg(r26, @selector(layoutRailPlatesBehind:), r6);
    return;

label_0x08d028: ;
label_0x08d0ac: ;
label_0x08d0d8: ;
label_0x08d0dc: ;
label_0x08d0e4: ;
label_0x08d0e8: ;
    return;
}

// [0x08d0f8..0x08d208]
- (double)nativeBottom:(id)nativeBottom inRoot:(id)inRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x30;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(nativeBottom, @selector(bounds));
    r2 = DYMsg(nativeBottom, @selector(convertRect:toView:), inRoot, inRoot);
    r3 = DYCallSDK(CGRectGetMaxY, r2, v30, inRoot, inRoot);
    if (!nativeBottom) goto label_0x08d1e4;

label_0x08d130: ;
    if (nativeBottom == inRoot) goto label_0x08d1e4;
    r4 = DYMsg(self, @selector(placements));
    r5 = DYMsg(r4, @selector(objectForKey:), nativeBottom);
    r6 = DYMsg(r5, @selector(moved));
    if (!r6) goto label_0x08d1c4;
    r7 = DYMsg(nativeBottom, @selector(transform));
    if (!r5) goto label_0x08d184;
    r8 = DYMsg(r5, @selector(appliedTransform));
    goto label_0x08d188;
    r9 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0, nativeBottom);
    if (!r9) goto label_0x08d1c4;
    if (!r5) goto label_0x08d1bc;
    r10 = DYMsg(r5, @selector(appliedTransform));
    r11 = DYMsg(r5, @selector(nativeTransform));
    goto label_0x08d1c0;

label_0x08d1bc: ;

label_0x08d1c0: ;
    r12 = DYMsg(nativeBottom, @selector(superview));
    if (r12) goto label_0x08d130;
    return d0;

label_0x08d184: ;
label_0x08d188: ;
label_0x08d1c4: ;
label_0x08d1e4: ;
    return (double)DYVal();
}

// [0x08d208..0x08d248]
- (void)apply {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(applying));
    if (!(r1 & 1)) goto label_0x08d228;
    return;
    r2 = DYMsg(self, @selector(setApplying:), 1);
    r3 = DYMsg(self, @selector(updateRows));
    DYMsg(self, @selector(setApplying:), 0);
    return;

label_0x08d228: ;
    return;
}

// [0x08d248..0x08ed44]
- (void)updateRows {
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
    DYVal r225, r226, r227, r228, r229, r230, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241;
    DYVal r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256, r257;
    DYVal r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272, r273;
    DYVal r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288, r289;
    DYVal r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, tmp231, tmp302;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e0, local_0x310, local_0x370, local_0x3b8, local_0x438;
    DYVal local_0x4b8, local_0x538, local_0x5b8, local_0x638, local_0x6b8, local_0x738, local_0x740, local_0x7c0, local_0x840, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v3, v30, v4, v5, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x4509b4(self, v30);
    if ((r1 & 1)) goto label_0x08d274;
    r2 = hook_or_fn_0x44d0c8(r1, v30);
    if (!r2) goto label_0x08d35c;

label_0x08d274: ;
    r3 = DYMsg(self, @selector(placements));
    r4 = DYMsg(r3, @selector(keyEnumerator));
    r5 = DYMsg(r4, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, &local_0x840, 16);
    if (!r6) goto label_0x08d33c;

label_0x08d2d4: ;

label_0x08d2d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08d2e8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x08d2e8: ;
    r8 = DYMsg(self, @selector(placements));
    r9 = DYMsg(r8, @selector(objectForKey:), v8[0]);
    r10 = DYMsg(r9, @selector(restorePosition));
    if ((0 + 1) < r6) goto label_0x08d2d8;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, &local_0x840, 16);
    if (r11) goto label_0x08d2d4;
    r12 = DYMsg(self, @selector(placements));
    r13 = DYMsg(r12, @selector(removeAllObjects));
    goto label_0x08ea78;

label_0x08d35c: ;
    r14 = DYMsg(self, @selector(controller));
    r15 = DYMsg(r14, @selector(viewIfLoaded));
    r16 = DYMsg(r15, @selector(window));
    r17 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r14, DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    r19 = DYMsg(r17, @selector(homeVideoFullScreen));
    if ((r19 & 1)) goto label_0x08d3f8;
    if ((r18 & 1)) goto label_0x08d3f8;
    r20 = DYMsg(r17, @selector(homeDockEnabled));
    if (!r20) goto label_0x08d3ec;
    r21 = hook_or_fn_0x020708(r20, DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if ((r21 & 1)) goto label_0x08d3fc;

label_0x08d3ec: ;
    if (!(v10 & 1)) goto label_0x08d408;
    goto label_0x08d470;

label_0x08d3f8: ;
    if (!(v0 & 1)) goto label_0x08d3ec;
    if (r16) goto label_0x08d430;
    goto label_0x08d470;
    r22 = DYMsg(r17, @selector(homeRailVerticalOffset));
    if (r22) goto label_0x08d424;
    r23 = DYMsg(r17, @selector(homeRailGlassEnabled));
    if ((r23 & 1)) goto label_0x08d424;
    r24 = hook_or_fn_0x45e698(r23);
    if (!(r24 & 1)) goto label_0x08d680;

label_0x08d424: ;
    if (!r16) goto label_0x08d470;
    r25 = DYMsg(r16, @selector(bounds));
    r26 = DYCallSDK(CGRectGetHeight, r25);
    r27 = DYMsg(r16, @selector(bounds));
    r28 = DYCallSDK(CGRectGetWidth, r27);
    if (d8 <= d0) goto label_0x08d464;
    r29 = DYMsg(r15, @selector(bounds));
    r30 = DYCallSDK(CGRectGetWidth, r29);
    r31 = DYMsg(r16, @selector(bounds));
    r32 = DYCallSDK(CGRectGetWidth, r31);
    if (d0 <= 3) goto label_0x08d634;

label_0x08d464: ;

label_0x08d468: ;
    goto label_0x08d474;

label_0x08d470: ;

label_0x08d474: ;
    if (!r14) goto label_0x08d498;
    if (!(v8 & 1)) goto label_0x08d498;
    r33 = DYCallSDK(objc_setAssociatedObject, r14, g_data_0x88b298, 0, 1);

label_0x08d498: ;
    if (!0) goto label_0x08d4bc;
    r34 = hook_or_fn_0x08edb0(r15);
    goto label_0x08d4c0;

label_0x08d4bc: ;

label_0x08d4c0: ;
    if ((0 == 0) != 1) goto label_0x08d504;
    r35 = hook_or_fn_0x08b5d0(r14, 0);
    if (r35 != 1) goto label_0x08d508;
    goto label_0x08d508;

label_0x08d504: ;

label_0x08d508: ;
    if (((v9 != 0) & 1)) goto label_0x08d62c;
    if (!r16) goto label_0x08d62c;
    r36 = DYMsg(r17, @selector(homeRailGlassEnabled));
    if ((r36 & 1)) goto label_0x08d534;
    r37 = DYMsg(r17, @selector(homeRailVerticalOffset));
    if (!r37) goto label_0x08d710;
    r38 = hook_or_fn_0x08380c(r14, @"rightContainerView");
    if (!r38) goto label_0x08d70c;
    if (r38 == r15) goto label_0x08d70c;
    r39 = DYMsg(r38, @selector(isDescendantOfView:), r15);
    if (!r39) goto label_0x08d70c;
    r40 = DYMsg(r38, @selector(isHidden));
    if ((r40 & 1)) goto label_0x08d70c;
    r41 = DYMsg(self, @selector(setLastRightBaseShift:), r15);
    r42 = DYMsg(r17, @selector(homeRailVerticalOffset));
    r43 = DYMsg(r17, @selector(homeRailGlassEnabled));
    if (!r43) goto label_0x08d5b4;
    r44 = hook_or_fn_0x44d008(r43, @"rightContainerView", r15);
    r45 = hook_or_fn_0x44d038(r44, @"rightContainerView", r15);
    r46 = hook_or_fn_0x44d068(r45, @"rightContainerView", r15);
    r47 = hook_or_fn_0x44d098(r46, @"rightContainerView", r15);

label_0x08d5b4: ;
    r48 = DYMsg(self, @selector(placements));
    r49 = DYMsg(r48, @selector(objectForKey:), r38);
    if (r49) goto label_0x08d6a0;
    if (d0 >= 0.01) goto label_0x08d600;
    if (!r43) goto label_0x08d69c;
    r50 = hook_or_fn_0x45e698(r48, r38);
    if (!r50) goto label_0x08d69c;
    r51 = DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(new));
    r52 = DYMsg(r51, @selector(setView:), r38);
    r53 = DYMsg(self, @selector(placements));
    r54 = DYMsg(r53, @selector(setObject:forKey:), r51, r38);
    goto label_0x08d6a0;

label_0x08d62c: ;
    if (!v9) goto label_0x08d710;
    goto label_0x08d768;
    r55 = DYMsg(r15, @selector(bounds));
    r56 = DYCallSDK(CGRectGetHeight, r55);
    r57 = DYMsg(r16, @selector(bounds));
    r58 = DYCallSDK(CGRectGetHeight, r57);
    if (w8 != 1) goto label_0x08d474;
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r14, @[@"roomEntered"], 0);
    goto label_0x08d474;
    r60 = DYMsg(0, @selector(count));
    if (!r60) goto label_0x08d468;
    if (r16) goto label_0x08d430;
    goto label_0x08d474;

label_0x08d69c: ;

label_0x08d6a0: ;
    r61 = DYMsg(r38, @selector(transform));
    r62 = DYMsg(0, @selector(setRightTransformWithBaseLiftY:userX:userY:userScale:), v2, v3, v4, v5);
    if (!0) goto label_0x08d6d8;
    r63 = DYMsg(r38, @selector(alpha));
    if (d0 <= 0.05) goto label_0x08d6d8;
    r64 = DYMsg(r38, @selector(setAlpha:), d0);

label_0x08d6d8: ;
    r65 = DYMsg(r38, @selector(transform));
    r66 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x2e0, &local_0x310);
    if ((r66 & 1)) goto label_0x08d708;
    r67 = DYCallSDK(objc_getAssociatedObject, r14, g_data_0x88b290);
    r68 = DYMsg(r67, @selector(syncRailForReveal:), 0);

label_0x08d710: ;
    r69 = DYMsg(self, @selector(placements));
    r70 = DYMsg(r69, @selector(count));
    if (!((r70 != 0) & 1)) goto label_0x08d740;
    if (r70) goto label_0x08d768;
    goto label_0x08ea68;

label_0x08d740: ;
    r71 = DYMsg(r17, @selector(homeRelatedBarOffset));
    if (r71) goto label_0x08d764;
    r72 = DYMsg(r17, @selector(homeImageIndicatorOffset));
    if (r72) goto label_0x08d764;
    r73 = DYMsg(r17, @selector(homeVideoProgressOffset));
    if (!r73) goto label_0x08ea90;

label_0x08d768: ;
    if (!(r18 & 1)) goto label_0x08d778;
    goto label_0x08d798;

label_0x08d778: ;
    r74 = hook_or_fn_0x08380c(r14, @"bottomContainerView");
    r75 = DYMsg(r74, @selector(isDescendantOfView:), r15);
    if (r74 == r15) goto label_0x08d7a8;
    if ((r75 & 1)) goto label_0x08d7b0;

label_0x08d7b0: ;
    if (!(r18 & 1)) goto label_0x08d7c8;
    goto label_0x08d7ec;

label_0x08d7c8: ;
    r76 = DYMsg(v8[0xf60], @selector(safeObjectFrom:selectors:), r14, @[@"pagiantedController"]);

label_0x08d7ec: ;
    r77 = hook_or_fn_0x08380c(r76, @"paginatedProgressView");
    r78 = DYMsg(r77, @selector(isDescendantOfView:), r15);
    if (r77 == r15) goto label_0x08d828;
    if (!r78) goto label_0x08d828;
    r79 = DYMsg(r77, @selector(isHidden));
    if (!r79) goto label_0x08d8a4;

label_0x08d828: ;
    r80 = hook_or_fn_0x08380c(r76, @"richContainerProgressView");
    if (!r80) goto label_0x08d850;
    r81 = DYMsg(r80, @selector(isHidden));
    if (!r81) goto label_0x08d870;

label_0x08d850: ;
    r82 = hook_or_fn_0x08380c(r76, @"progressView");

label_0x08d870: ;
    if (r82 == r15) goto label_0x08d89c;
    r83 = DYMsg(r82, @selector(isDescendantOfView:), r15);
    if (!r83) goto label_0x08d89c;
    r84 = DYMsg(r82, @selector(bounds));
    r85 = DYMsg(r15, @selector(bounds));
    if (d8 <= (d3 * 0.5)) goto label_0x08e480;

label_0x08d8a4: ;
    r86 = DYCallSDK(objc_getAssociatedObject, r14, 0x88bdde);
    r87 = DYMsg(r86, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x7c0, 16);
    if (!r87) goto label_0x08d98c;

label_0x08d8f0: ;

label_0x08d8f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08d904;
    r88 = DYCallSDK(objc_enumerationMutation, r86);

label_0x08d904: ;
    if (!0) goto label_0x08d938;
    r89 = DYMsg(0, @selector(window));
    if (!r89) goto label_0x08d938;
    r90 = DYMsg(0, @selector(bounds));
    r91 = DYCallSDK(CGRectIsEmpty, r90);
    if (!r91) goto label_0x08d98c;

label_0x08d938: ;
    r92 = DYMsg(v8[0], @selector(window));
    if (!r92) goto label_0x08d958;
    r93 = DYMsg(v8[0], @selector(isHidden));
    if (!(r93 & 1)) goto label_0x08d960;
    goto label_0x08d970;
    r94 = DYMsg(v8[0], @selector(isDescendantOfView:), r15);
    if (r94) goto label_0x08d994;
    if ((0 + 1) < r87) goto label_0x08d8f4;
    r95 = DYMsg(r86, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x7c0, 16);
    if (r95) goto label_0x08d8f0;

label_0x08d98c: ;
    goto label_0x08d99c;
    r96 = DYMsg(r17, @selector(homeRelatedBarOffset));
    r97 = DYMsg(r17, @selector(homeImageIndicatorOffset));
    if (0 == 0) goto label_0x08d9f4;
    if (!0) goto label_0x08d9fc;
    r98 = DYMsg(0, @selector(isDescendantOfView:), 0);
    if (!r98) goto label_0x08e46c;
    goto label_0x08da24;

label_0x08d9fc: ;
    if (!0) goto label_0x08da24;
    r99 = DYMsg(0, @selector(isDescendantOfView:), 0);

label_0x08da24: ;
    r100 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    if ((1 & 1)) goto label_0x08da48;
    r101 = DYMsg(r100, @selector(addObject:), 0);

label_0x08da48: ;
    if (!0) goto label_0x08da50;
    r102 = DYMsg(r100, @selector(addObject:), 0);

label_0x08da50: ;
    if (!v9) goto label_0x08dd1c;
    if (!(r18 & 1)) goto label_0x08dd24;
    r103 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"containerPlugin", @"containerService"]);
    r104 = DYMsg(@[@"interactBottomContainer", @"rightContainerView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x740, 16);
    if (!r104) goto label_0x08dbc8;

label_0x08dac0: ;

label_0x08dac4: ;
    if ((*DYVal(v8)) == (*DYVal(r18))) goto label_0x08dadc;
    r105 = DYCallSDK(objc_enumerationMutation, @[@"interactBottomContainer", @"rightContainerView"]);

label_0x08dadc: ;
    r106 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x738, 1);
    r107 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r103, r106);
    r108 = DYMsg(objc_getClass("UIView"), @selector(class));
    r109 = DYCallSDK(objc_opt_isKindOfClass, r107, r108, r103, r106);
    if (!(r109 & 1)) goto label_0x08db40;
    goto label_0x08db60;

label_0x08db40: ;
    r110 = hook_or_fn_0x08380c(r107, @"containerView");

label_0x08db60: ;
    if (r110 == 0) goto label_0x08db9c;
    r111 = DYMsg(r110, @selector(isDescendantOfView:), r15);
    if (!r111) goto label_0x08db9c;
    r112 = DYMsg(r110, @selector(bounds));
    r113 = DYCallSDK(CGRectGetHeight, r112, r15);
    r114 = DYMsg(r15, @selector(bounds));
    r115 = DYCallSDK(CGRectGetHeight, r114, r15);
    if (d8 <= (d0 * d9)) goto label_0x08db9c;
    r116 = DYMsg(r100, @selector(addObject:), r110);
    if ((0 + 1) < r104) goto label_0x08dac4;
    r117 = DYMsg(@[@"interactBottomContainer", @"rightContainerView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x740, 16);
    if (r117) goto label_0x08dac0;
    r118 = DYMsg(r15, @selector(bounds));
    r119 = DYCallSDK(CGRectGetHeight, r118, &local_0x260, &local_0x740);
    r120 = DYCallSDK(objc_getAssociatedObject, r14, g_data_0x88b298, &local_0x260, &local_0x740);
    if (r120) goto label_0x08dc68;
    r121 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r122 = DYCallSDK(objc_setAssociatedObject, r14, g_data_0x88b298, r121, 1);
    r123 = DYMsg(r14, @selector(viewIfLoaded));
    r124 = hook_or_fn_0x08eea4(r123, r121, 8, DYCallSDK(NSClassFromString, @"IESLiveStackView"));
    r125 = DYMsg(r121, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x6b8, 16);
    if (!r125) goto label_0x08dd14;

label_0x08dca0: ;

label_0x08dca4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x08dcb4;
    r126 = DYCallSDK(objc_enumerationMutation, r121);

label_0x08dcb4: ;
    r127 = DYMsg(v8[0], @selector(isHidden));
    if ((r127 & 1)) goto label_0x08dcf8;
    r128 = DYMsg(v8[0], @selector(isDescendantOfView:), r15);
    if (!r128) goto label_0x08dcf8;
    r129 = DYMsg(v8[0], @selector(bounds));
    r130 = DYCallSDK(CGRectGetHeight, r129, r15);
    if (d0 >= d9) goto label_0x08dcf8;
    r131 = DYMsg(self, @selector(nativeBottom:inRoot:), v8[0], r15);
    if (d0 < d8) goto label_0x08dcf8;
    r132 = DYMsg(r100, @selector(addObject:), v8[0]);
    if ((0 + 1) < r125) goto label_0x08dca4;
    r133 = DYMsg(r121, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x6b8, 16);
    if (r133) goto label_0x08dca0;
    goto label_0x08df38;

label_0x08dd1c: ;
    goto label_0x08df40;

label_0x08dd24: ;
    r134 = DYMsg(v0, @selector(safeObjectFrom:selectors:), @selector(iconOnlyMode), @[@"progressController"]);
    r135 = DYMsg(@[@"leftContainerView", @"rightContainerView", @"progressSlider", @"fakeProgressSlider"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x638, 16);
    if (!r135) goto label_0x08df38;

label_0x08dd78: ;

label_0x08dd80: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08dd98;
    r136 = DYCallSDK(objc_enumerationMutation, @[@"leftContainerView", @"rightContainerView", @"progressSlider", @"fakeProgressSlider"]);

label_0x08dd98: ;
    r137 = DYMsg(v8[0], @selector(hasSuffix:), @"Slider");
    r138 = hook_or_fn_0x08380c(((r137 != 0) ? r134 : @selector(iconOnlyMode)), v8[0], @"Slider");
    if (r138 == 0) goto label_0x08df0c;
    r139 = DYMsg(r138, @selector(isDescendantOfView:), r15);
    if (!(r139 & 1)) goto label_0x08de48;
    r140 = DYMsg(v8[0], @selector(isEqualToString:), @"leftContainerView");
    if (!r140) goto label_0x08ddfc;

label_0x08ddfc: ;
    r141 = DYMsg(v8[0], @selector(isEqualToString:), @"rightContainerView");
    if (!r141) goto label_0x08de1c;

label_0x08de1c: ;
    r142 = DYMsg(r138, @selector(superview));
    r143 = DYCallSDK(objc_opt_isKindOfClass, r142, DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if (!(r143 & 1)) goto label_0x08de90;
    goto label_0x08dec4;
    r144 = DYMsg(v8[0], @selector(isEqualToString:), @"progressSlider");
    if (!r144) goto label_0x08df0c;
    r145 = DYMsg(r138, @selector(window));
    if (r145 != r16) goto label_0x08df0c;
    r146 = hook_or_fn_0x08efd4(r138, DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"), @"progressSlider");
    r147 = DYMsg(r146, @selector(sync));
    goto label_0x08df0c;

label_0x08de90: ;
    r148 = DYMsg(r138, @selector(superview));
    r149 = DYCallSDK(objc_opt_isKindOfClass, r148, DYCallSDK(NSClassFromString, @"AWEPlayInteractionProgressContainerView"));
    if (!(r149 & 1)) goto label_0x08def8;
    r150 = DYMsg(r146, @selector(isEqualToString:), @"progressSlider");
    if (!r150) goto label_0x08deec;
    r151 = hook_or_fn_0x08efd4(r138, DYCallSDK(NSClassFromString, @"AWEPlayInteractionProgressContainerView"), @"progressSlider");
    r152 = DYMsg(r151, @selector(sync));

label_0x08deec: ;
    goto label_0x08df0c;

label_0x08def8: ;
    r153 = DYMsg(r100, @selector(addObject:), r138);
    if ((0 + 1) < r135) goto label_0x08dd80;
    r154 = DYMsg(@[@"leftContainerView", @"rightContainerView", @"progressSlider", @"fakeProgressSlider"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x638, 16);
    if (r154) goto label_0x08dd78;
    goto label_0x08df3c;

label_0x08df38: ;
    r155 = DYMsg(self, @selector(placements));
    r156 = DYMsg(r155, @selector(keyEnumerator));
    r157 = DYMsg(r156, @selector(allObjects));
    r158 = DYMsg(r157, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x5b8, 16);
    if (!r158) goto label_0x08e028;

label_0x08df98: ;

label_0x08df9c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08dfac;
    r159 = DYCallSDK(objc_enumerationMutation, r157);

label_0x08dfac: ;
    r160 = DYMsg(r100, @selector(containsObject:), v8[0]);
    if ((r160 & 1)) goto label_0x08e00c;
    r161 = DYMsg(self, @selector(placements));
    r162 = DYMsg(r161, @selector(objectForKey:), v8[0]);
    r163 = DYMsg(r162, @selector(restorePosition));
    r164 = DYMsg(self, @selector(placements));
    r165 = DYMsg(r164, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r158) goto label_0x08df9c;
    r166 = DYMsg(r157, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x5b8, 16);
    if (r166) goto label_0x08df98;
    r167 = DYMsg(r100, @selector(count));
    if (!r167) goto label_0x08e958;
    r168 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x538, 16);
    if (!r168) goto label_0x08e1a0;

label_0x08e080: ;

label_0x08e084: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08e094;
    r169 = DYCallSDK(objc_enumerationMutation, r100);

label_0x08e094: ;
    r170 = DYMsg(v8[0], @selector(isHidden));
    if ((r170 & 1)) goto label_0x08e184;
    r171 = DYMsg(v8[0], @selector(bounds));
    r172 = DYCallSDK(CGRectIsEmpty, r171);
    if ((r172 & 1)) goto label_0x08e184;
    r173 = DYMsg(self, @selector(nativeBottom:inRoot:), v8[0], r15);
    if (v8[0] != v8) goto label_0x08e140;
    r174 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEStoryProgressContainerView"), v8[0], r15);
    if (!(r174 & 1)) goto label_0x08e13c;
    r175 = DYCallSDK(NSSelectorFromString, @"currentProgressViewFrame", DYCallSDK(NSClassFromString, @"AWEStoryProgressContainerView"), v8[0], r15);
    r176 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r175, v8[0], r15);
    if (!(r176 & 1)) goto label_0x08e13c;
    r177 = DYMsg(v8[0], r175, v8[0]);
    r178 = DYCallSDK(CGRectIsEmpty, r177, r175, v8[0], r15);
    if ((r178 & 1)) goto label_0x08e13c;
    r179 = DYMsg(v8[0], @selector(bounds));
    r180 = DYCallSDK(CGRectContainsRect, r179, r175, v8[0], r15);
    if (!r180) goto label_0x08e140;
    r181 = DYMsg(v8[0], @selector(bounds));
    r182 = DYCallSDK(CGRectGetMaxY, r181, r175, v8[0], r15);
    r183 = DYCallSDK(CGRectGetMaxY, r182, r175, v8[0], r15);

label_0x08e13c: ;
    r184 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    if (!(r184 & 1)) goto label_0x08e164;
    r185 = DYMsg(r17, @selector(homeVideoProgressOffset));
    goto label_0x08e168;

label_0x08e164: ;
    r186 = DYMsg(r15, @selector(bounds));
    r187 = DYCallSDK(CGRectGetHeight, r186);
    if ((0 + 1) < r168) goto label_0x08e084;
    r188 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x538, 16);
    if (r188) goto label_0x08e080;
    if (!(r18 & 1)) goto label_0x08e1c0;
    r189 = DYMsg(r15, @selector(bounds));
    r190 = DYMsg(r15, @selector(convertPoint:toView:), r16, &local_0x538);

label_0x08e1c0: ;
    r191 = DYMsg(r16, @selector(bounds));
    if (!v9) goto label_0x08e220;
    r192 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(homeBottomClearance:), v9);
    if (!0) goto label_0x08e224;
    r193 = DYMsg(r16, @selector(bounds));
    r194 = DYCallSDK(CGRectGetHeight, r193, v9);
    r195 = hook_or_fn_0x08f1ec(r194, v9);
    goto label_0x08e224;

label_0x08e220: ;

label_0x08e224: ;
    if (!r138) goto label_0x08e460;
    r196 = DYMsg(0, @selector(count));
    if (!r196) goto label_0x08e478;
    if ((1 & 1)) goto label_0x08e260;
    r197 = DYMsg(r138, @selector(isDescendantOfView:), 0);
    if ((r197 & 1)) goto label_0x08e4a4;

label_0x08e260: ;
    r198 = DYCallSDK(objc_getAssociatedObject, r14, 0x88bddf);
    r199 = DYMsg(r198, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x4b8, 16);
    if (!r199) goto label_0x08e488;

label_0x08e2ac: ;

label_0x08e2b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08e2c0;
    r200 = DYCallSDK(objc_enumerationMutation, r198);

label_0x08e2c0: ;
    r201 = DYMsg(v8[0], @selector(isDescendantOfView:), r138);
    if (!(1 & 1)) goto label_0x08e2e4;
    goto label_0x08e2f4;

label_0x08e2e4: ;
    r202 = DYMsg(v8[0], @selector(isDescendantOfView:), 0);

label_0x08e2f4: ;
    if (!(v8 & 1)) goto label_0x08e388;
    r203 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bde0);
    r204 = DYMsg(r203, @selector(count));
    r205 = DYMsg(r203, @selector(objectForKey:), v8[0]);
    if (!r205) goto label_0x08e338;
    goto label_0x08e374;

label_0x08e338: ;
    r206 = hook_or_fn_0x083ee8(v8[0], r15);
    if (!(r206 & 1)) goto label_0x08e374;
    r207 = DYMsg(self, @selector(nativeBottom:inRoot:), v8[0], r15);
    if (!r202) goto label_0x08e36c;
    r208 = DYMsg(v8[0], @selector(bounds));
    r209 = DYCallSDK(CGRectGetHeight, r208, r15, v8[0], r15);
    goto label_0x08e374;

label_0x08e36c: ;

label_0x08e374: ;
    if ((0 + 1) < r199) goto label_0x08e2b0;
    r210 = DYMsg(r198, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x4b8, 16);
    if (r210) goto label_0x08e2ac;
    if (!(0 & 1)) goto label_0x08e494;
    r211 = DYMsg(r15, @selector(bounds));
    r212 = DYCallSDK(CGRectGetHeight, r211, &local_0x120, &local_0x4b8);
    if (d11 <= (d0 * 0.45)) goto label_0x08e49c;
    r213 = DYMsg(r15, @selector(bounds));
    r214 = DYCallSDK(CGRectGetHeight, r213, &local_0x120, &local_0x4b8);
    r215 = DYMsg(r16, @selector(bounds));
    r216 = DYCallSDK(CGRectGetHeight, r215, &local_0x120, &local_0x4b8);
    if (d8 <= 1.79769e+308) goto label_0x08e42c;
    r217 = DYMsg(r17, @selector(homeRelatedBarOffset));

label_0x08e42c: ;
    if (d0 <= 0.0) goto label_0x08ea9c;
    r218 = DYMsg(r17, @selector(homeImageIndicatorOffset));
    goto label_0x08eaa0;

label_0x08e460: ;
    goto label_0x08e664;

label_0x08e46c: ;
    if (r198) goto label_0x08da08;
    goto label_0x08da24;

label_0x08e478: ;
    goto label_0x08e4a4;

label_0x08e480: ;
    goto label_0x08d8a4;
    goto label_0x08e49c;

label_0x08e494: ;

label_0x08e4a4: ;
    if (((d10 <= 0.0) ? 0 : (0 + 1)) != 1) goto label_0x08e59c;
    r219 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"model"]);
    if (r219) goto label_0x08e524;
    r220 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"context"]);
    r221 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r220, @[@"model"]);

label_0x08e524: ;
    r222 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r221, @[@"articleInfo"]);
    if (r222) goto label_0x08e5a8;
    r223 = DYMsg(r14, @selector(parentViewController));
    if (!r223) goto label_0x08e594;
    r224 = DYCallSDK(objc_opt_isKindOfClass, r223, DYCallSDK(NSClassFromString, @"AWEFeedGeneralArticleCellViewController"), r221, @[@"articleInfo"]);
    if ((r224 & 1)) goto label_0x08e5a4;
    r225 = DYMsg(r223, @selector(parentViewController));
    if (r225) goto label_0x08e56c;

label_0x08e59c: ;
    goto label_0x08e664;
    if (d10 > 0.0) goto label_0x08e5c8;
    r226 = DYMsg(self, @selector(nativeBottom:inRoot:), r138, r15);
    r227 = DYMsg(r15, @selector(bounds));
    r228 = DYCallSDK(CGRectGetHeight, r227, r138, r15);
    r229 = DYMsg(r16, @selector(bounds));
    r230 = DYCallSDK(CGRectGetHeight, r229, r138, r15);
    if (v8 <= 9218868437227405311) goto label_0x08e5fc;
    goto label_0x08e664;

label_0x08e5fc: ;
    tmp231 = ((v9 != 0x7ff0000000000000) ? ((v9 != 0) ? ((v9 >= 0) ? 0 : ((v8 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if (d10 <= 0.0) goto label_0x08e664;
    if ((((v9 >= 0) ? 0 : ((v8 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x08e664;
    r232 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x3b8, 16);
    if (!r232) goto label_0x08e954;

label_0x08e6a4: ;

label_0x08e6a8: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x08e6b8;
    r233 = DYCallSDK(objc_enumerationMutation, r100);

label_0x08e6b8: ;
    r234 = DYMsg(v8[0], @selector(superview));
    if (!r234) goto label_0x08e730;

label_0x08e6e4: ;
    if (r234 == r15) goto label_0x08e730;
    r235 = DYMsg(r100, @selector(containsObject:), r234);
    if (r235) goto label_0x08e718;
    r236 = DYMsg(r234, @selector(superview));
    if (!r236) goto label_0x08e730;
    goto label_0x08e6e4;

label_0x08e718: ;
    if (v8[0] == r138) goto label_0x08e7c4;
    r237 = DYMsg(self, @selector(placements));
    r238 = DYMsg(r237, @selector(objectForKey:), v8[0]);
    if (r238) goto label_0x08e7b4;
    if ((d0 + d13) == 0.0) goto label_0x08e7b4;
    r239 = DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(new));
    r240 = DYMsg(r239, @selector(setView:), v8[0]);
    r241 = DYMsg(self, @selector(placements));
    r242 = DYMsg(r241, @selector(setObject:forKey:), r239, v8[0]);

label_0x08e7b4: ;
    r243 = DYMsg(r239, @selector(setVerticalOffset:), v2);
    goto label_0x08e934;
    r244 = DYMsg(self, @selector(setLastRightBaseShift:), v2);
    r245 = DYMsg(r17, @selector(homeRailVerticalOffset));
    r246 = DYMsg(r17, @selector(homeRailGlassEnabled));
    if (!r246) goto label_0x08e80c;
    r247 = hook_or_fn_0x44d008(r246);
    r248 = hook_or_fn_0x44d038(r247);
    r249 = hook_or_fn_0x44d068(r248);
    r250 = hook_or_fn_0x44d098(r249);
    goto label_0x08e81c;

label_0x08e80c: ;

label_0x08e81c: ;
    r251 = DYMsg(self, @selector(placements));
    r252 = DYMsg(r251, @selector(objectForKey:), v8[0]);
    if (r252) goto label_0x08e898;
    if (d0 >= d1) goto label_0x08e868;
    if (!r246) goto label_0x08e894;
    r253 = hook_or_fn_0x45e698(r251, v8[0]);
    if (!r253) goto label_0x08e894;
    r254 = DYMsg(objc_getClass("TKKSHomeNativePresentation"), @selector(new));
    r255 = DYMsg(r254, @selector(setView:), v8[0]);
    r256 = DYMsg(self, @selector(placements));
    r257 = DYMsg(r256, @selector(setObject:forKey:), r254, v8[0]);
    goto label_0x08e898;

label_0x08e894: ;

label_0x08e898: ;
    if (!r138) goto label_0x08e8ac;
    r258 = DYMsg(v8[0], @selector(transform));
    goto label_0x08e8b8;

label_0x08e8ac: ;

label_0x08e8b8: ;
    r259 = DYMsg(0, @selector(setRightTransformWithBaseLiftY:userX:userY:userScale:), v2, v3, v4, v5);
    if (!r246) goto label_0x08e8e8;
    r260 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d1) goto label_0x08e8e8;
    r261 = DYMsg(v8[0], @selector(setAlpha:), d0);

label_0x08e8e8: ;
    if (!r138) goto label_0x08e900;
    r262 = DYMsg(v8[0], @selector(transform));
    goto label_0x08e90c;

label_0x08e900: ;
    r263 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x2e0, &local_0x310);
    if ((r263 & 1)) goto label_0x08e934;
    r264 = DYCallSDK(objc_getAssociatedObject, r14, g_data_0x88b290);
    r265 = DYMsg(r264, @selector(syncRailForReveal:), 0);
    if ((0 + 1) < r232) goto label_0x08e6a8;
    r266 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x3b8, 16);
    if (r266) goto label_0x08e6a4;

label_0x08e958: ;
    if ((r18 & 1)) goto label_0x08ea48;
    r267 = DYMsg(r17, @selector(homeVideoProgressOffset));
    r268 = DYMsg(self, @selector(videoOffset));
    if (r267 == r268) goto label_0x08ea48;
    r269 = DYMsg(r15, @selector(window));
    if (!r269) goto label_0x08ea48;
    r270 = DYMsg(self, @selector(setVideoOffset:), r267);
    r271 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"progressController"]);
    r272 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r271, @[@"progressSlider"]);
    r273 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r272, @[@"progressSliderDelegate"]);
    r274 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r273, @[@"stateChangeContainer"]);
    r275 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r274, @"reapplyCurrentStateAppearance");
    if (stack_chk_guard != r18) goto label_0x08ed40;
    return;

label_0x08ea90: ;
    r276 = DYMsg(r271, @selector(videoOffset));
    goto label_0x08d734;

label_0x08ea9c: ;

label_0x08eaa0: ;
    r277 = DYCallSDK(objc_getAssociatedObject, r17, 0x88bddc);
    r278 = DYMsg(r277, @selector(allObjects));
    r279 = DYMsg(r278, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x438, 16);
    if (!r279) goto label_0x08ec9c;

label_0x08eb04: ;

label_0x08eb08: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x08eb18;
    r280 = DYCallSDK(objc_enumerationMutation, r278);

label_0x08eb18: ;
    r281 = DYMsg(v8[0], @selector(slider));
    r282 = DYMsg(r281, @selector(window));
    if (r282 != r16) goto label_0x08eb60;
    r283 = DYMsg(r281, @selector(isHidden));
    if ((r283 & 1)) goto label_0x08eb60;
    r284 = DYMsg(r281, @selector(bounds));
    r285 = DYCallSDK(CGRectIsEmpty, r284);
    if (!r285) goto label_0x08eb74;
    if ((0 + 1) < r279) goto label_0x08eb08;
    goto label_0x08ec88;

label_0x08eb74: ;
    r286 = DYMsg(v8[0], @selector(page));
    if (r286 != r14) goto label_0x08ec80;
    r287 = DYMsg(r281, @selector(bounds));
    r288 = DYMsg(r281, @selector(convertRect:toView:), r15, v3);
    r289 = DYCallSDK(CGRectGetMaxY, r288, r15);
    r290 = DYMsg(v8[0], @selector(right));
    r291 = DYMsg(r290, @selector(window));
    if (r291 == r16) goto label_0x08ebec;
    goto label_0x08ec60;

label_0x08ebec: ;
    r292 = DYMsg(v8[0], @selector(right));
    r293 = DYMsg(r292, @selector(isHidden));
    if ((r293 & 1)) goto label_0x08ec60;
    r294 = DYMsg(v8[0], @selector(right));
    r295 = DYMsg(v8[0], @selector(right));
    r296 = DYMsg(r295, @selector(bounds));
    r297 = DYMsg(r294, @selector(convertRect:toView:), r15, v3);
    r298 = DYCallSDK(CGRectGetMinY, r297, r15);
    r299 = DYMsg(r15, @selector(bounds));
    r300 = DYCallSDK(CGRectGetHeight, r299, r15);

label_0x08ec80: ;
    goto label_0x08eb64;

label_0x08ec88: ;
    r301 = DYMsg(r278, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x438, 16);
    if (r301) goto label_0x08eb04;
    if (v8 <= 9218868437227405311) goto label_0x08ecbc;
    goto label_0x08e49c;

label_0x08ecbc: ;
    tmp302 = ((v9 != 0x7ff0000000000000) ? ((v9 != 0) ? ((v9 >= 0) ? 0 : ((v8 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if (d11 <= 0.0) goto label_0x08ed34;
    if ((((v9 >= 0) ? 0 : ((v8 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x08ed34;
    goto label_0x08e49c;

label_0x08ed34: ;
    goto label_0x08e49c;

label_0x08ed40: ;

label_0x08d33c: ;
label_0x08d3fc: ;
label_0x08d408: ;
label_0x08d430: ;
label_0x08d534: ;
label_0x08d600: ;
label_0x08d634: ;
label_0x08d680: ;
label_0x08d708: ;
label_0x08d70c: ;
label_0x08d734: ;
label_0x08d764: ;
label_0x08d798: ;
label_0x08d7a8: ;
label_0x08d89c: ;
label_0x08d958: ;
label_0x08d960: ;
label_0x08d970: ;
label_0x08d994: ;
label_0x08d99c: ;
label_0x08d9f4: ;
label_0x08da08: ;
label_0x08db9c: ;
label_0x08dbc8: ;
label_0x08dc68: ;
label_0x08dcf8: ;
label_0x08dd14: ;
label_0x08de48: ;
label_0x08dec4: ;
label_0x08df0c: ;
label_0x08df3c: ;
label_0x08df40: ;
label_0x08e00c: ;
label_0x08e028: ;
label_0x08e140: ;
label_0x08e168: ;
label_0x08e184: ;
label_0x08e1a0: ;
label_0x08e388: ;
label_0x08e488: ;
label_0x08e49c: ;
label_0x08e56c: ;
label_0x08e594: ;
label_0x08e5a4: ;
label_0x08e5a8: ;
label_0x08e5c8: ;
label_0x08e664: ;
label_0x08e730: ;
label_0x08e7c4: ;
label_0x08e868: ;
label_0x08e90c: ;
label_0x08e934: ;
label_0x08e954: ;
label_0x08ea48: ;
label_0x08ea68: ;
label_0x08ea78: ;
label_0x08eb60: ;
label_0x08eb64: ;
label_0x08ec60: ;
label_0x08ec9c: ;
    return;
}

// [0x08ed44..0x08ed58]
- (id)controller {
    return self->_controller;
}

// [0x08ed58..0x08ed5c]
- (void)setController:(id)controller {
    self->_controller = controller;
    return;
}

// [0x08ed5c..0x08ed60]
- (id)placements {
    return self->_placements;
}

// [0x08ed60..0x08ed7c]
- (void)setPlacements:(id)placements {
    self->_placements = placements;
    return;
}

// [0x08ed7c..0x08ed80]
- (NSInteger)videoOffset {
    return self->_videoOffset;
}

// [0x08ed80..0x08ed84]
- (void)setVideoOffset:(NSInteger)videoOffset {
    self->_videoOffset = videoOffset;
    return;
}

// [0x08ed84..0x08ed88]
- (double)lastRightBaseShift {
    return self->_lastRightBaseShift;
}

// [0x08ed88..0x08ed8c]
- (void)setLastRightBaseShift:(double)lastRightBaseShift {
    self->_lastRightBaseShift = lastRightBaseShift;
    return;
}

// [0x08ed8c..0x08ed90]
- (BOOL)applying {
    return self->_applying;
}

// [0x08ed90..0x08ed94]
- (void)setApplying:(BOOL)applying {
    self->_applying = applying;
    return;
}


@end
