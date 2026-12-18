// ============================================================================
//  DKRichCenterState.mm
//  Subsystem : DK / Features
//  Hierarchy : DKRichCenterState : NSObject
//  Layout    : Binary Class @ 0x880160 | Instance Size: 72 bytes
//  Members   : 3 ivars, 3 properties, 7 methods, 39 helper/hook funcs
//  Class Refs: AFDPureModePageContainerViewController, AFDPureModePageListViewController, AWEDynamicCardContainer, AWEFeedProgressSlider, CALayer, NSArray, NSNull, NSNumber (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x01cba8..0x01cbd0]
DYVal hook_or_fn_0x01cba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c890)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cbf8(arg0, 1, arg2, arg3);
}

// [0x01cbd0..0x01cbf8]
DYVal hook_or_fn_0x01cbd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c8a0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cbf8(arg0, 1, arg2, arg3);
}

// [0x01cbf8..0x01cc50]
DYVal hook_or_fn_0x01cbf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01cc44;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = hook_or_fn_0x01a350(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x01a870(r2, 2, arg2, arg3);
    if (!arg1) goto label_0x01cc40;
    r5 = hook_or_fn_0x01aa90(r2, 2, arg2, arg3);

label_0x01cc44: ;
    return arg0;

label_0x01cc40: ;
    return (DYVal)DYVal();
}

// [0x01cc50..0x01cdd0] // Refs: AWEDynamicCardContainer
DYVal hook_or_fn_0x01cc50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x020708(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x01cdb4;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (!r4) goto label_0x01ccf8;

label_0x01ccbc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01cccc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x01cccc: ;
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEDynamicCardContainer"));
    if ((r6 & 1)) goto label_0x01cd00;
    if ((0 + 1) < r4) goto label_0x01ccc0;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (r7) goto label_0x01ccbc;

label_0x01ccf8: ;
    goto label_0x01cd04;
    if (!0) goto label_0x01cdb0;
    r8 = hook_or_fn_0x01a350(0);
    r9 = hook_or_fn_0x01a488(0, 0);
    r10 = hook_or_fn_0x01a814(0, 0);
    if (!r10) goto label_0x01cdb0;
    r11 = DYMsg(0, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r12) goto label_0x01cdac;

label_0x01cd54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x01cd64;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r15 = DYMsg(0, @selector(bounds));
    if (d0 <= d9) goto label_0x01cd98;
    r16 = DYMsg(0, @selector(bounds));
    r17 = DYMsg(0, @selector(bounds));
    r18 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if ((0 + 1) < r12) goto label_0x01cd58;
    r19 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r19) goto label_0x01cd54;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01cdcc;
    return arg0;

label_0x01cdcc: ;

label_0x01ccc0: ;
label_0x01cd00: ;
label_0x01cd04: ;
label_0x01cd58: ;
label_0x01cd64: ;
label_0x01cd98: ;
label_0x01cdac: ;
label_0x01cdb0: ;
label_0x01cdb4: ;
    return (DYVal)DYVal();
}

// [0x01cdd0..0x01ce7c]
DYVal hook_or_fn_0x01cdd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = hook_or_fn_0x020708(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x01ce70;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(superview));
    if (!r3) goto label_0x01ce68;
    r4 = DYMsg(r2, @selector(bounds));
    r5 = DYMsg(r2, @selector(convertRect:toView:), r3, arg3);
    r6 = hook_or_fn_0x01a814(r2, arg1, r3, arg3);
    if (!r6) goto label_0x01ce54;
    r7 = DYMsg(r3, @selector(bounds));
    r8 = DYCallSDK(CGRectGetMaxY, r7, arg1, r3, arg3);
    r9 = DYCallSDK(CGRectGetMaxY, r8, arg1, r3, arg3);
    r10 = hook_or_fn_0x01a870(r3, 0, r3, arg3);
    if (!arg1) goto label_0x01ce68;
    r11 = hook_or_fn_0x01aa90(r3, 0, r3, arg3);

label_0x01ce70: ;
    return arg0;

label_0x01ce54: ;
label_0x01ce68: ;
    return (DYVal)DYVal();
}

// [0x01d030..0x01d05c]
DYVal hook_or_fn_0x01d030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c8b0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d2dc(arg0, arg1, arg2, arg3);
}

// [0x01d05c..0x01d084]
DYVal hook_or_fn_0x01d05c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x01d2dc(arg0, arg1, arg2, arg3);
    return (g_data_0x88c8b8)(arg0, arg1, g_data_0x88c8b8, arg3);
}

// [0x01d084..0x01d0b0]
DYVal hook_or_fn_0x01d084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c8c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d198(arg0, 0, arg2, arg3);
}

// [0x01d0b0..0x01d0dc]
DYVal hook_or_fn_0x01d0b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c8c8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d198(arg0, 1, arg2, arg3);
}

// [0x01d0dc..0x01d11c]
DYVal hook_or_fn_0x01d0dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88c8d0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = hook_or_fn_0x01a870(r2, 0, arg2, arg3);
    return r2;
}

// [0x01d11c..0x01d198]
DYVal hook_or_fn_0x01d11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(viewController));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = hook_or_fn_0x01a870(r2, 0, arg2, arg3);
    r4 = DYMsg(arg0, @selector(contentView));
    r5 = hook_or_fn_0x01a870(r4, 0, arg2, arg3);
    return (g_data_0x88c8e0)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x01d198..0x01d250]
DYVal hook_or_fn_0x01d198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    r2 = hook_or_fn_0x01d250(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x01d22c;
    r3 = hook_or_fn_0x01a350(r1, arg1, v30, arg3);
    if (d0 <= 0.0) goto label_0x01d22c;
    r4 = DYMsg(r2, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, arg1, v30, arg3);
    if (d0 <= 0.0) goto label_0x01d22c;
    r6 = DYMsg(r2, @selector(bounds));
    r7 = DYMsg(r2, @selector(convertRect:toView:), r1, arg3);
    r8 = DYMsg(r1, @selector(bounds));
    r9 = DYCallSDK(CGRectGetMaxY, r8, arg1, r1, arg3);
    r10 = DYCallSDK(CGRectGetMaxY, r9, arg1, r1, arg3);
    r11 = hook_or_fn_0x01a870(r1, 0, r1, arg3);
    if (!arg1) goto label_0x01d240;
    r12 = hook_or_fn_0x01aa90(r1, 0, r1, arg3);
    return r1;

label_0x01d22c: ;
label_0x01d240: ;
    return (DYVal)DYVal();
}

// [0x01d250..0x01d2dc]
DYVal hook_or_fn_0x01d250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    r2 = DYMsg(arg0, @selector(panelViewController));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    if (!r1) goto label_0x01d2c4;
    r4 = DYMsg(r3, @selector(superview));
    goto label_0x01d2c8;

label_0x01d2c4: ;
    return 0;

label_0x01d2c8: ;
    return (DYVal)DYVal();
}

// [0x01d2dc..0x01d3d0]
DYVal hook_or_fn_0x01d2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0xf;
    DYVal v30;
    double d8 = 0.0;
    r1 = hook_or_fn_0x01d250(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x01d3c0;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = hook_or_fn_0x01a350(r2, v30, arg2, arg3);
    r4 = hook_or_fn_0x01a5e0(r1, &local_0xf, arg2, arg3);
    if (!r4) goto label_0x01d378;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, 0x88bdbb, arg2, arg3);
    if (!r5) goto label_0x01d37c;
    r6 = DYMsg(r5, @selector(doubleValue));
    goto label_0x01d384;

label_0x01d378: ;
    r7 = DYMsg(r4, @selector(constant));

label_0x01d384: ;
    if (d8 <= 0.0) goto label_0x01d3ac;
    r8 = hook_or_fn_0x01a488(r1, 0);
    return arg0;

label_0x01d37c: ;
label_0x01d3ac: ;
label_0x01d3c0: ;
    return (DYVal)DYVal();
}

// [0x01d568..0x01d594]
DYVal hook_or_fn_0x01d568(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c910)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d974(arg0, arg1, arg2, arg3);
}

// [0x01d594..0x01d5bc]
DYVal hook_or_fn_0x01d594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x01d974(arg0, arg1, arg2, arg3);
    return (g_data_0x88c918)(arg0, arg1, g_data_0x88c918, arg3);
}

// [0x01d5bc..0x01d620]
DYVal hook_or_fn_0x01d5bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88c920)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = hook_or_fn_0x01d744(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x01d610;
    r4 = DYMsg(r2, @selector(bounds));
    r5 = DYCallSDK(CGRectIsEmpty, r4, arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x01d610;
    r6 = DYMsg(r2, @selector(bounds));
    return r2;

label_0x01d610: ;
    return (DYVal)DYVal();
}

// [0x01d620..0x01d64c]
DYVal hook_or_fn_0x01d620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c930)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d800(arg0, arg1, arg2, arg3);
}

// [0x01d64c..0x01d678]
DYVal hook_or_fn_0x01d64c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c938)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d800(arg0, arg1, arg2, arg3);
}

// [0x01d678..0x01d6a4]
DYVal hook_or_fn_0x01d678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c948)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d6d0(arg0, arg1, arg2, arg3);
}

// [0x01d6a4..0x01d6d0]
DYVal hook_or_fn_0x01d6a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c950)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01d6d0(arg0, arg1, arg2, arg3);
}

// [0x01d6d0..0x01d744]
DYVal hook_or_fn_0x01d6d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x01d744(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01d710;
    r2 = hook_or_fn_0x01d768(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x01d710;
    r3 = DYMsg(g_data_0x88c8f8, @selector(addObject:), arg0);
    goto label_0x01d714;

label_0x01d710: ;

label_0x01d714: ;
    r4 = hook_or_fn_0x02d2f8(arg0);
    r5 = DYMsg(arg0, @selector(blurView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = hook_or_fn_0x02d0ac(r5);
    return arg0;
}

// [0x01d744..0x01d768]
DYVal hook_or_fn_0x01d744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x01d760;
    return 1;

label_0x01d760: ;
    return hook_or_fn_0x45b3a4();
}

// [0x01d768..0x01d790]
DYVal hook_or_fn_0x01d768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x01d790(arg0, arg1, arg2, arg3);
    return (r1 != 0);
}

// [0x01d790..0x01d800] // Refs: AFDPureModePageContainerViewController
DYVal hook_or_fn_0x01d790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(nextResponder));
    if (!r1) goto label_0x01d7ec;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AFDPureModePageContainerViewController"), arg2, arg3);
    if ((r2 & 1)) goto label_0x01d7e8;
    r3 = DYMsg(r1, @selector(nextResponder));
    if (!r3) goto label_0x01d7ec;
    goto label_0x01d7c0;
    return r3;

label_0x01d7c0: ;
label_0x01d7e8: ;
label_0x01d7ec: ;
    return (DYVal)DYVal();
}

// [0x01d800..0x01d974] // Refs: NSArray, NSNull, UIView
DYVal hook_or_fn_0x01d800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40, local_0x58;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(g_data_0x88c8f0, @selector(addObject:), arg0);
    r2 = hook_or_fn_0x01d744(r1, v30, arg0, arg3);
    r3 = DYMsg(arg0, @selector(bottomBlackView));
    if (r3) goto label_0x01d860;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x01d860: ;
    r5 = DYMsg(arg0, @selector(bottomBackGroundView));
    if (r5) goto label_0x01d890;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x01d890: ;
    r7 = DYMsg(arg0, @selector(foldableBottomTextBackgroundView));
    if (r7) goto label_0x01d8c0;
    r8 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x01d8c0: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 3);
    if (r7) goto label_0x01d8e8;
    if (r5) goto label_0x01d8f4;
    if (r3) goto label_0x01d900;
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r10) goto label_0x01d958;

label_0x01d914: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x01d924;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg(objc_getClass("UIView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r12);
    if (!(r13 & 1)) goto label_0x01d944;
    r14 = hook_or_fn_0x02d2f8((*DYVal(v8))[0], r2);
    if ((0 + 1) < r10) goto label_0x01d918;
    r15 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r15) goto label_0x01d914;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01d970;
    return arg0;

label_0x01d970: ;

label_0x01d8e8: ;
label_0x01d8f4: ;
label_0x01d900: ;
label_0x01d918: ;
label_0x01d924: ;
label_0x01d944: ;
label_0x01d958: ;
    return (DYVal)DYVal();
}

// [0x01d974..0x01dce4] // Refs: AFDPureModePageListViewController, NSNumber
DYVal hook_or_fn_0x01d974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x01dcc4;
    r2 = DYMsg(g_data_0x88c8e8, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x01d744(r2, v30, arg0, arg3);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdbe, 0, 1);
    r5 = hook_or_fn_0x02d2f8(r1, r3, 0, 1);
    r6 = DYMsg(arg0, @selector(childViewControllers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (!r7) goto label_0x01dcbc;

label_0x01da18: ;
    if ((*DYVal(v8)) == g_data_0x88c8e8) goto label_0x01da2c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x01da2c: ;
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AFDPureModePageListViewController"));
    if (!(r9 & 1)) goto label_0x01dca4;
    r10 = DYMsg(v8[0], @selector(viewIfLoaded));
    r11 = DYMsg(r1, @selector(constraints));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r12) goto label_0x01dc8c;

label_0x01da84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x01da94;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x01da94: ;
    r14 = DYMsg(v8[0], @selector(isActive));
    if (!r14) goto label_0x01dc74;
    r15 = DYMsg(v8[0], @selector(relation));
    if (r15) goto label_0x01dc74;
    r16 = DYMsg(v8[0], @selector(multiplier));
    if (d0 != d8) goto label_0x01dc74;
    r17 = DYMsg(v8[0], @selector(firstAttribute));
    if (r17 != 4) goto label_0x01dc74;
    r18 = DYMsg(v8[0], @selector(secondAttribute));
    if (r18 != 4) goto label_0x01dc74;
    r19 = DYMsg(v8[0], @selector(firstItem));
    if (r19 == r10) goto label_0x01db08;
    goto label_0x01db28;

label_0x01db08: ;
    r20 = DYMsg(v8[0], @selector(secondItem));
    r21 = DYMsg(v8[0], @selector(firstItem));
    if (r21 == r1) goto label_0x01db4c;
    goto label_0x01db68;

label_0x01db4c: ;
    r22 = DYMsg(v8[0], @selector(secondItem));
    if (!(v8 & 1)) goto label_0x01dc74;
    r23 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bdbf);
    if (!r3) goto label_0x01dc4c;
    if (!r23) goto label_0x01dba0;
    r24 = DYMsg(v8[0], @selector(constant));
    if (d0 == 0.0) goto label_0x01dbcc;

label_0x01dba0: ;
    r25 = DYMsg(v8[0], @selector(constant));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r27 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bdbf, r26, 1);
    r28 = DYMsg(v8[0], @selector(constant));
    if (d0 == 0.0) goto label_0x01dbe0;
    r29 = DYMsg(v8[0], @selector(setConstant:), r26);

label_0x01dbe0: ;
    r30 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bdbf);
    r31 = DYMsg(r30, @selector(doubleValue));
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r33 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdbe, r32, 1);
    goto label_0x01dc70;

label_0x01dc4c: ;
    if (!r23) goto label_0x01dc70;
    r34 = DYMsg(r32, @selector(constant));
    if (d0 != 0.0) goto label_0x01dc68;
    r35 = DYMsg(r23, @selector(doubleValue));
    r36 = DYMsg(r32, @selector(setConstant:), v2);

label_0x01dc68: ;
    r37 = DYCallSDK(objc_setAssociatedObject, r32, 0x88bdbf, 0, 1);
    if ((0 + 1) < r12) goto label_0x01da88;
    r38 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r38) goto label_0x01da84;
    if ((0 + 1) < r7) goto label_0x01da20;
    r39 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (r39) goto label_0x01da18;
    if (stack_chk_guard != v8) goto label_0x01dce0;
    return arg0;

label_0x01dce0: ;

label_0x01da20: ;
label_0x01da88: ;
label_0x01db28: ;
label_0x01db68: ;
label_0x01dbcc: ;
label_0x01dc70: ;
label_0x01dc74: ;
label_0x01dc8c: ;
label_0x01dca4: ;
label_0x01dcbc: ;
label_0x01dcc4: ;
    return (DYVal)DYVal();
}

// [0x01dce4..0x01de40]
DYVal hook_or_fn_0x01dce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    DYVal v3, v30;
    double d8 = 0.0;
    r1 = hook_or_fn_0x01d744(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x01dd1c;
    r2 = hook_or_fn_0x01d790(arg0, v30, arg2, arg3);
    goto label_0x01dd20;

label_0x01dd1c: ;

label_0x01dd20: ;
    r3 = DYCallSDK(objc_getAssociatedObject, 0, 0x88bdbe);
    r4 = DYMsg(r3, @selector(doubleValue));
    if (d8 <= 0.0) goto label_0x01ddfc;
    r5 = DYMsg(arg0, @selector(superview));
    if (!r5) goto label_0x01ddfc;
    r6 = DYMsg(arg0, @selector(superview));
    r7 = DYMsg(0, @selector(viewIfLoaded));
    r8 = DYMsg(r6, @selector(convertPoint:fromView:), r7, v3);
    r9 = DYMsg(0, @selector(viewIfLoaded));
    r10 = DYMsg(r6, @selector(convertPoint:fromView:), r9, v3);
    r11 = DYCallSDK(CGAffineTransformMakeTranslation, r9, 0x88bdbe, r9);
    r12 = hook_or_fn_0x02cf4c(arg0, &local_0x0, r9);
    r13 = hook_or_fn_0x01de40(arg0, 1, r9);
    r14 = DYMsg(g_data_0x88c900, @selector(addObject:), arg0);
    goto label_0x01de30;

label_0x01ddfc: ;
    r15 = DYMsg(g_data_0x88c900, @selector(containsObject:), arg0);
    if (!r15) goto label_0x01de20;
    r16 = hook_or_fn_0x02cf4c(arg0, &local_0x0, arg0);
    r17 = DYMsg(g_data_0x88c900, @selector(removeObject:), arg0);

label_0x01de20: ;
    r18 = hook_or_fn_0x01de40(arg0, (0 != 0));
    return arg0;

label_0x01de30: ;
    return (DYVal)DYVal();
}

// [0x01de40..0x01e0a0] // Refs: AWEFeedProgressSlider, CALayer, UIColor, UIView
DYVal hook_or_fn_0x01de40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x01e088;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, arg1, v30, arg3);
    if (d8 > 100) goto label_0x01e088;
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x01e080;

label_0x01debc: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4059000000000000)))) goto label_0x01decc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    if (!DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x01dedc;
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r6 & 1)) goto label_0x01e06c;

label_0x01dedc: ;
    r7 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r8 = DYMsg(r7, @selector(count));
    if (r8) goto label_0x01e06c;
    r9 = DYMsg(objc_getClass("UIView"), @selector(class));
    r10 = DYMsg((*DYVal(v8))[0], @selector(isMemberOfClass:), r9);
    if (!r10) goto label_0x01e06c;
    r11 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r12 = DYCallSDK(CGRectGetWidth, r11, r9);
    r13 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r14 = DYCallSDK(CGRectGetHeight, r13, r9);
    if (d8 > d9) goto label_0x01e06c;
    if (!arg1) goto label_0x01dff4;
    r15 = hook_or_fn_0x02d0ac((*DYVal(v8))[0], r9);
    r16 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r17);
    r19 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88b909, r17);
    if (r19) goto label_0x01dfa4;
    r20 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r22 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8))[0], 0x88b909, r20, 1);

label_0x01dfa4: ;
    r23 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r24 = DYMsg(r23, @selector(mask));
    if (r24 == r20) goto label_0x01e068;
    r25 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r26 = DYMsg(r25, @selector(setMask:), r20);
    goto label_0x01e068;
    r27 = DYCallSDK(objc_getAssociatedObject, r25, 0x88b909, r20);
    if (!r27) goto label_0x01e058;
    r28 = DYMsg(r25, @selector(layer));
    r29 = DYMsg(r28, @selector(mask));
    if (r29 != r27) goto label_0x01e058;
    r30 = DYMsg(r25, @selector(layer));
    r31 = DYMsg(r30, @selector(setMask:), 0);
    r32 = DYMsg(r25, @selector(setHidden:), 0);
    r33 = hook_or_fn_0x02d0ac(r25, 0x88b909, 0);
    if ((0 + 1) < r4) goto label_0x01dec0;
    r34 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r34) goto label_0x01debc;
    if (stack_chk_guard != CGSizeZero) goto label_0x01e09c;
    return arg0;

label_0x01e09c: ;

label_0x01dec0: ;
label_0x01decc: ;
label_0x01dff4: ;
label_0x01e058: ;
label_0x01e068: ;
label_0x01e06c: ;
label_0x01e080: ;
label_0x01e088: ;
    return (DYVal)DYVal();
}

// [0x01e0a0..0x01e298] // Refs: NSThread
DYVal hook_or_fn_0x01e0a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x108, local_0x188, local_0x208, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x01e274;
    r2 = DYMsg(g_data_0x88c8e8, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xb8), 16);
    if (!r3) goto label_0x01e14c;

label_0x01e0fc: ;

label_0x01e100: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e110;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x01e110: ;
    r5 = hook_or_fn_0x01d974(v8[0]);
    r6 = DYMsg(v8[0], @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(setNeedsLayout));
    if ((0 + 1) < r3) goto label_0x01e100;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xb8), 16);
    if (r8) goto label_0x01e0fc;
    r9 = DYMsg(g_data_0x88c8f0, @selector(allObjects));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x208, 16);
    if (!r10) goto label_0x01e1a4;

label_0x01e174: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e184;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x01d800((*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x01e178;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x208, 16);
    if (r13) goto label_0x01e174;
    r14 = DYMsg(g_data_0x88c8f8, @selector(allObjects));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (!r15) goto label_0x01e200;

label_0x01e1d0: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e1e0;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = hook_or_fn_0x01d6d0((*DYVal(v8))[0]);
    if ((0 + 1) < r15) goto label_0x01e1d4;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (r18) goto label_0x01e1d0;
    r19 = DYMsg(g_data_0x88c900, @selector(allObjects));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x108, 16);
    if (!r20) goto label_0x01e25c;

label_0x01e22c: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e23c;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = hook_or_fn_0x01dce4((*DYVal(v8))[0]);
    if ((0 + 1) < r20) goto label_0x01e230;
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x108, 16);
    if (r23) goto label_0x01e22c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01e294;
    return r19;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01e294;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x01e298, &local_0x0, &local_0x108);

label_0x01e294: ;

label_0x01e14c: ;
label_0x01e178: ;
label_0x01e184: ;
label_0x01e1a4: ;
label_0x01e1d4: ;
label_0x01e1e0: ;
label_0x01e200: ;
label_0x01e230: ;
label_0x01e23c: ;
label_0x01e25c: ;
label_0x01e274: ;
    return (DYVal)DYVal();
}

// [0x01e298..0x01e29c] // GlobalBlock struct @ 0x7399f8
DYVal __global_block_invoke_0x01e298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x01e0a0(arg0, arg1, arg2, arg3);
}

// [0x01e3b0..0x01e414]
DYVal hook_or_fn_0x01e3b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88c978)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88c960, @selector(addObject:), arg0);
    if (!r1) goto label_0x01e408;
    r3 = DYMsg(g_data_0x88c968, @selector(addObject:), r1);
    r4 = hook_or_fn_0x020708(r3, arg1, r1, arg3);
    r5 = hook_or_fn_0x02d0ac(r1, arg1, r1, arg3);

label_0x01e408: ;
    return r1;
}

// [0x01e414..0x01e470]
DYVal hook_or_fn_0x01e414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(g_data_0x88c958, @selector(addObject:), arg0);
    return (g_data_0x88c988)(arg0, arg1, arg0, arg3);
    r2 = hook_or_fn_0x020708(arg0, arg1, arg0, arg3);
    if (!r2) goto label_0x01e468;
    r3 = DYMsg(arg0, @selector(progressSliderUnderView));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    return r3;

label_0x01e468: ;
    return v0;
}

// [0x01e470..0x01e5e8]
DYVal hook_or_fn_0x01e470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x88c960, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r2) goto label_0x01e4f4;

label_0x01e4bc: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e4cc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(progressSliderUnderView));
    if ((0 + 1) < r2) goto label_0x01e4c0;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r5) goto label_0x01e4bc;
    r6 = DYMsg(g_data_0x88c968, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r7) goto label_0x01e570;

label_0x01e528: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e538;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x01e538: ;
    r9 = hook_or_fn_0x020708();
    r10 = hook_or_fn_0x02d0ac(v8[0]);
    if ((0 + 1) < r7) goto label_0x01e52c;
    r11 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r11) goto label_0x01e528;
    r12 = DYMsg(g_data_0x88c958, @selector(allObjects));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r13) goto label_0x01e5cc;

label_0x01e59c: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e5ac;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = DYMsg((*DYVal(v8))[0], @selector(updateProgressSliderUnderView));
    if ((0 + 1) < r13) goto label_0x01e5a0;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r16) goto label_0x01e59c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01e5e4;
    return r12;

label_0x01e5e4: ;

label_0x01e4c0: ;
label_0x01e4cc: ;
label_0x01e4f4: ;
label_0x01e52c: ;
label_0x01e570: ;
label_0x01e5a0: ;
label_0x01e5ac: ;
label_0x01e5cc: ;
    return (DYVal)DYVal();
}

// [0x01e734..0x01e848]
DYVal hook_or_fn_0x01e734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40, local_0x70, local_0xa8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88c990, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xa8, 16);
    if (!r2) goto label_0x01e830;

label_0x01e780: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01e790;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bdc0);
    if (!r4) goto label_0x01e80c;
    if (!(*DYVal(v8))[0]) goto label_0x01e7c0;
    r5 = DYMsg((*DYVal(v8))[0], @selector(transform));
    goto label_0x01e7cc;

label_0x01e7c0: ;

label_0x01e7cc: ;
    r6 = DYMsg(r4, @selector(applied));
    r7 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x70, &local_0x40);
    r8 = hook_or_fn_0x01eec4((*DYVal(v8))[0], &local_0x40);
    if (!r7) goto label_0x01e80c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x70);
    if ((0 + 1) < r2) goto label_0x01e784;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xa8, 16);
    if (r10) goto label_0x01e780;
    if (stack_chk_guard != &local_0x40) goto label_0x01e844;
    return r1;

label_0x01e844: ;

label_0x01e784: ;
label_0x01e790: ;
label_0x01e80c: ;
label_0x01e830: ;
    return (DYVal)DYVal();
}

// [0x01e848..0x01e89c]
DYVal hook_or_fn_0x01e848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v0, v29;
    r1 = hook_or_fn_0x01e944((v29 - 0x40), arg0, &local_0x30, arg3);
    if (!arg0) goto label_0x01e86c;
    r2 = DYMsg(arg0, @selector(transform));
    goto label_0x01e870;

label_0x01e870: ;
    r3 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
    if ((r3 & 1)) goto label_0x01e894;
    return (g_data_0x88c9a8)(arg0, arg1, &local_0x30);

label_0x01e894: ;
    return v0;

label_0x01e86c: ;
    return (DYVal)DYVal();
}

// [0x01e89c..0x01e8f0]
DYVal hook_or_fn_0x01e89c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v0, v29;
    r1 = hook_or_fn_0x01e944((v29 - 0x40), arg0, &local_0x30, arg3);
    if (!arg0) goto label_0x01e8c0;
    r2 = DYMsg(arg0, @selector(transform));
    goto label_0x01e8c4;

label_0x01e8c4: ;
    r3 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
    if ((r3 & 1)) goto label_0x01e8e8;
    return (g_data_0x88c9b8)(arg0, arg1, &local_0x30);

label_0x01e8e8: ;
    return v0;

label_0x01e8c0: ;
    return (DYVal)DYVal();
}

// [0x01e8f0..0x01e944]
DYVal hook_or_fn_0x01e8f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v0, v29;
    r1 = hook_or_fn_0x01e944((v29 - 0x40), arg0, &local_0x30, arg3);
    if (!arg0) goto label_0x01e914;
    r2 = DYMsg(arg0, @selector(transform));
    goto label_0x01e918;

label_0x01e918: ;
    r3 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
    if ((r3 & 1)) goto label_0x01e93c;
    return (g_data_0x88c9c8)(arg0, arg1, &local_0x30);

label_0x01e93c: ;
    return v0;

label_0x01e914: ;
    return (DYVal)DYVal();
}

// [0x01e944..0x01eec4] // Refs: DKRichCenterState, UICollectionViewCell, UIScrollView
DYVal hook_or_fn_0x01e944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x10, local_0x50, local_0x80;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x020708(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x01eb48;
    r2 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x50, arg1, arg2, v30);
    if (!(r2 & 1)) goto label_0x01eb48;
    r3 = DYMsg(arg1, @selector(superview));
    r4 = hook_or_fn_0x02cc08(r3, arg1, arg2, v30);
    r5 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bdc0, arg2, v30);
    r6 = DYMsg(arg1, @selector(superview));
    r7 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, arg2, v30);
    if (!(r8 & 1)) goto label_0x01eb5c;
    r9 = DYMsg(arg1, @selector(superview));
    r10 = DYMsg(r9, @selector(superview));
    if (g_data_0x88c9e8 != -1) goto label_0x01ecec;

label_0x01ea2c: ;
    r11 = DYCallSDK(objc_opt_isKindOfClass, r10, g_data_0x88c9e0);
    if (!(r11 & 1)) goto label_0x01eb54;
    if (!r4) goto label_0x01eb54;
    r12 = DYMsg(arg1, @selector(window));
    if (!r12) goto label_0x01eb54;
    r13 = DYMsg(arg1, @selector(window));
    r14 = DYMsg(r13, @selector(windowLevel));
    if (d8 != DYVal(UIWindowLevelNormal)) goto label_0x01eb60;
    r15 = DYMsg(r4, @selector(bounds));
    r16 = DYCallSDK(CGRectGetHeight, r15, g_data_0x88c9e0);
    r17 = DYMsg(arg1, @selector(bounds));
    r18 = DYCallSDK(CGRectGetWidth, r17, g_data_0x88c9e0);
    if (d8 <= 0.0) goto label_0x01eb60;
    if (d0 <= 0.0) goto label_0x01eb60;
    r19 = DYMsg(arg1, @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19, g_data_0x88c9e0);
    if (d0 <= 0.0) goto label_0x01eb60;
    r21 = DYMsg(arg1, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (!r22) goto label_0x01eb3c;

label_0x01eafc: ;
    if ((*DYVal(v8)) == DYVal(UIWindowLevelNormal)) goto label_0x01eb0c;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x01eb0c: ;
    r24 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r24);
    if ((r25 & 1)) goto label_0x01eb94;
    if ((0 + 1) < r22) goto label_0x01eb00;
    r26 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (r26) goto label_0x01eafc;
    goto label_0x01ebd8;
    r27 = hook_or_fn_0x01eec4(arg1, r24, &local_0x10, &local_0x80);
    goto label_0x01eb70;
    r28 = hook_or_fn_0x01eec4(arg1, r24, &local_0x10, &local_0x80);
    if (stack_chk_guard != v8) goto label_0x01eea8;
    return v30;
    if (!0) goto label_0x01ebd8;
    r29 = DYMsg(0, @selector(isZooming));
    if ((r29 & 1)) goto label_0x01ebd8;
    r30 = DYMsg(0, @selector(isZoomBouncing));
    if ((r30 & 1)) goto label_0x01ebd8;
    r31 = DYMsg(0, @selector(zoomScale));
    if ((arg0[0x20] + -1) <= 0.0001) goto label_0x01ebe8;
    r32 = hook_or_fn_0x01eec4(arg1, r24, &local_0x10, &local_0x80);
    goto label_0x01eb68;
    r33 = DYMsg(arg1, @selector(bounds));
    r34 = DYCallSDK(CGRectGetMidY, r33, r24, &local_0x10, &local_0x80);
    if (g_data_0x88c9f8 != -1) goto label_0x01eeac;

label_0x01ec04: ;
    r35 = DYCallSDK(objc_opt_isKindOfClass, arg1, g_data_0x88c9f0);
    if (!(r35 & 1)) goto label_0x01ece0;
    r36 = hook_or_fn_0x01ef1c(0, 1);
    r37 = DYMsg(r36, @selector(image));
    r38 = DYMsg(r37, @selector(size));
    r39 = DYMsg(r36, @selector(bounds));
    if (d11 <= 0.0) goto label_0x01ed08;
    if (d12 <= 0.0) goto label_0x01ed08;
    if (d2 <= 0.0) goto label_0x01ed08;
    if (d3 <= 0.0) goto label_0x01ed08;
    if (((d9 * d12) / d11) <= (d8 + 0.5)) goto label_0x01ed04;
    r40 = DYMsg(r36, @selector(bounds));
    r41 = DYCallSDK(CGRectGetMidX, r40, 1);
    r42 = DYMsg(r36, @selector(bounds));
    r43 = DYCallSDK(CGRectGetMidY, r42, 1);
    r44 = DYMsg(r36, @selector(convertPoint:toView:), arg1, v3);
    goto label_0x01ed08;

label_0x01ece0: ;
    goto label_0x01ed0c;

label_0x01ecec: ;
    r45 = DYCallSDK(dispatch_once, 0x88c9e8, __global_block_0x01f08c);
    goto label_0x01ea2c;

label_0x01ed04: ;
    r46 = DYMsg(r4, @selector(bounds));
    r47 = DYCallSDK(CGRectGetMidX, r46);
    r48 = DYMsg(r4, @selector(bounds));
    r49 = DYCallSDK(CGRectGetMidY, r48);
    r50 = DYMsg(arg1, @selector(superview));
    r51 = DYMsg(r4, @selector(convertPoint:toView:), r50, v3);
    r52 = DYMsg(arg1, @selector(center));
    r53 = DYMsg(arg1, @selector(bounds));
    r54 = DYCallSDK(CGRectGetMidY, r53, r50);
    if (0) goto label_0x01ed74;
    if ((d10 - d0) > 0.5) goto label_0x01ed74;
    r55 = hook_or_fn_0x01eec4(arg1, r50);
    goto label_0x01eea0;

label_0x01ed74: ;
    if (r5) goto label_0x01edd0;
    r56 = DYMsg(objc_getClass("DKRichCenterState"), @selector(new));
    r57 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bdc0, r56, 1);
    r58 = DYMsg(g_data_0x88c990, @selector(addObject:), arg1);
    r59 = DYMsg(arg1, @selector(superview));
    r60 = DYMsg(r59, @selector(superview));
    r61 = DYMsg(r60, @selector(setNeedsLayout));

label_0x01edd0: ;
    r62 = DYMsg(r56, @selector(imageView));
    if (r62 == 0) goto label_0x01edf4;
    r63 = hook_or_fn_0x01f000(r56);

label_0x01edf4: ;
    if (!0) goto label_0x01ee50;
    r64 = DYMsg(r56, @selector(imageView));
    if (r64 == 0) goto label_0x01ee18;
    goto label_0x01ee28;
    r65 = DYMsg(0, @selector(contentMode));
    if (r65 == 1) goto label_0x01ee3c;
    r66 = DYMsg(0, @selector(contentMode));
    r67 = DYMsg(r56, @selector(setImageMode:), r66);
    r68 = DYMsg(r56, @selector(setImageView:), 0);
    r69 = DYMsg(0, @selector(contentMode));
    if (r69 == 1) goto label_0x01ee50;
    r70 = DYMsg(0, @selector(setContentMode:), 1);

label_0x01ee50: ;
    r71 = DYMsg(r56, @selector(setApplied:), &local_0x50);
    g_data_0x88c998 = (g_data_0x88c998 + 1);
    if (!r56) goto label_0x01ee94;
    r72 = DYMsg(r56, @selector(applied));
    goto label_0x01eea0;

label_0x01ee94: ;
    goto label_0x01ebe0;

label_0x01eea8: ;

label_0x01eeac: ;
    r73 = DYCallSDK(dispatch_once, 0x88c9f8, __global_block_0x01f070);
    goto label_0x01ec04;

label_0x01eb00: ;
label_0x01eb3c: ;
label_0x01eb48: ;
label_0x01eb54: ;
label_0x01eb5c: ;
label_0x01eb60: ;
label_0x01eb68: ;
label_0x01eb70: ;
label_0x01eb94: ;
label_0x01ebd8: ;
label_0x01ebe0: ;
label_0x01ebe8: ;
label_0x01ed08: ;
label_0x01ed0c: ;
label_0x01ee18: ;
label_0x01ee28: ;
label_0x01ee3c: ;
label_0x01eea0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKRichCenterState

@implementation DKRichCenterState

// [0x01e5e8..0x01e5fc]
- (CGAffineTransform)applied {
    return self->_applied;
}

// [0x01e5fc..0x01e614]
- (void)setApplied:(CGAffineTransform)applied {
    self->_applied = applied;
    return;
}

// [0x01e614..0x01e628]
- (id)imageView {
    return self->_imageView;
}

// [0x01e628..0x01e62c]
- (void)setImageView:(id)imageView {
    self->_imageView = imageView;
    return;
}

// [0x01e62c..0x01e630]
- (NSInteger)imageMode {
    return self->_imageMode;
}

// [0x01e630..0x01e634]
- (void)setImageMode:(NSInteger)imageMode {
    self->_imageMode = imageMode;
    return;
}


@end
