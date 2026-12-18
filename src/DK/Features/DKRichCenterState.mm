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
    r2 = [(id)arg0 viewIfLoaded];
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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (!r4) goto label_0x01ccf8;

label_0x01ccbc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x01cccc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x01cccc: ;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEDynamicCardContainer"));
    if ((r6 & 1)) goto label_0x01cd00;
    if ((0 + 1) < r4) goto label_0x01ccc0;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (r7) goto label_0x01ccbc;

label_0x01ccf8: ;
    goto label_0x01cd04;
    if (!0) goto label_0x01cdb0;
    r8 = hook_or_fn_0x01a350(0);
    r9 = hook_or_fn_0x01a488(0, 0);
    r10 = hook_or_fn_0x01a814(0, 0);
    if (!r10) goto label_0x01cdb0;
    r11 = [0 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r12) goto label_0x01cdac;

label_0x01cd54: ;
    if ((*v8) == (*v8)) goto label_0x01cd64;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [(*v8)[0] bounds];
    r15 = [0 bounds];
    if (d0 <= d9) goto label_0x01cd98;
    r16 = [0 bounds];
    r17 = [0 bounds];
    r18 = [(*v8)[0] setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if ((0 + 1) < r12) goto label_0x01cd58;
    r19 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r19) goto label_0x01cd54;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01cdcc;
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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 superview];
    if (!r3) goto label_0x01ce68;
    r4 = [(id)r2 bounds];
    r5 = [(id)r2 convertRect:r3 toView:arg3];
    r6 = hook_or_fn_0x01a814(r2, arg1, r3, arg3);
    if (!r6) goto label_0x01ce54;
    r7 = [(id)r3 bounds];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, arg1, r3, arg3);
    r9 = DY_SDK_CALL(CGRectGetMaxY, r8, arg1, r3, arg3);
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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = hook_or_fn_0x01a870(r2, 0, arg2, arg3);
    return r2;
}

// [0x01d11c..0x01d198]
DYVal hook_or_fn_0x01d11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 viewController];
    r2 = [(id)r1 viewIfLoaded];
    r3 = hook_or_fn_0x01a870(r2, 0, arg2, arg3);
    r4 = [(id)arg0 contentView];
    r5 = hook_or_fn_0x01a870(r4, 0, arg2, arg3);
    return (g_data_0x88c8e0)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x01d198..0x01d250]
DYVal hook_or_fn_0x01d198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d0 = 0.0;
    r1 = [(id)arg0 viewIfLoaded];
    r2 = hook_or_fn_0x01d250(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x01d22c;
    r3 = hook_or_fn_0x01a350(r1, arg1, v30, arg3);
    if (d0 <= 0.0) goto label_0x01d22c;
    r4 = [(id)r2 bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, arg1, v30, arg3);
    if (d0 <= 0.0) goto label_0x01d22c;
    r6 = [(id)r2 bounds];
    r7 = [(id)r2 convertRect:r1 toView:arg3];
    r8 = [(id)r1 bounds];
    r9 = DY_SDK_CALL(CGRectGetMaxY, r8, arg1, r1, arg3);
    r10 = DY_SDK_CALL(CGRectGetMaxY, r9, arg1, r1, arg3);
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
    r1 = [(id)arg0 viewIfLoaded];
    r2 = [(id)arg0 panelViewController];
    r3 = [(id)r2 viewIfLoaded];
    if (!r1) goto label_0x01d2c4;
    r4 = [(id)r3 superview];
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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = hook_or_fn_0x01a350(r2, v30, arg2, arg3);
    r4 = hook_or_fn_0x01a5e0(r1, &local_0xf, arg2, arg3);
    if (!r4) goto label_0x01d378;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, 0x88bdbb, arg2, arg3);
    if (!r5) goto label_0x01d37c;
    r6 = [(id)r5 doubleValue];
    goto label_0x01d384;

label_0x01d378: ;
    r7 = [(id)r4 constant];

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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = hook_or_fn_0x01d744(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x01d610;
    r4 = [(id)r2 bounds];
    r5 = DY_SDK_CALL(CGRectIsEmpty, r4, arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x01d610;
    r6 = [(id)r2 bounds];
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
    r3 = [(id)g_data_0x88c8f8 addObject:arg0];
    goto label_0x01d714;

label_0x01d710: ;

label_0x01d714: ;
    r4 = hook_or_fn_0x02d2f8(arg0);
    r5 = [(id)arg0 blurView];
    r6 = [(id)r5 bounds];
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
    r1 = [(id)arg0 nextResponder];
    if (!r1) goto label_0x01d7ec;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AFDPureModePageContainerViewController"), arg2, arg3);
    if ((r2 & 1)) goto label_0x01d7e8;
    r3 = [(id)r1 nextResponder];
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
    r1 = [(id)g_data_0x88c8f0 addObject:arg0];
    r2 = hook_or_fn_0x01d744(r1, v30, arg0, arg3);
    r3 = [(id)arg0 bottomBlackView];
    if (r3) goto label_0x01d860;
    r4 = [NSNull null];

label_0x01d860: ;
    r5 = [(id)arg0 bottomBackGroundView];
    if (r5) goto label_0x01d890;
    r6 = [NSNull null];

label_0x01d890: ;
    r7 = [(id)arg0 foldableBottomTextBackgroundView];
    if (r7) goto label_0x01d8c0;
    r8 = [NSNull null];

label_0x01d8c0: ;
    r9 = [NSArray arrayWithObjects:&local_0x40 count:3];
    if (r7) goto label_0x01d8e8;
    if (r5) goto label_0x01d8f4;
    if (r3) goto label_0x01d900;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r10) goto label_0x01d958;

label_0x01d914: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x01d924;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [UIView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r12);
    if (!(r13 & 1)) goto label_0x01d944;
    r14 = hook_or_fn_0x02d2f8((*v8)[0], r2);
    if ((0 + 1) < r10) goto label_0x01d918;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r15) goto label_0x01d914;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01d970;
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
    r1 = [(id)arg0 viewIfLoaded];
    if (!r1) goto label_0x01dcc4;
    r2 = [(id)g_data_0x88c8e8 addObject:arg0];
    r3 = hook_or_fn_0x01d744(r2, v30, arg0, arg3);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdbe, 0, 1);
    r5 = hook_or_fn_0x02d2f8(r1, r3, 0, 1);
    r6 = [(id)arg0 childViewControllers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (!r7) goto label_0x01dcbc;

label_0x01da18: ;
    if ((*v8) == g_data_0x88c8e8) goto label_0x01da2c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x01da2c: ;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AFDPureModePageListViewController"));
    if (!(r9 & 1)) goto label_0x01dca4;
    r10 = [v8[0] viewIfLoaded];
    r11 = [(id)r1 constraints];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r12) goto label_0x01dc8c;

label_0x01da84: ;
    if ((*v8) == (*v8)) goto label_0x01da94;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x01da94: ;
    r14 = [v8[0] isActive];
    if (!r14) goto label_0x01dc74;
    r15 = [v8[0] relation];
    if (r15) goto label_0x01dc74;
    r16 = [v8[0] multiplier];
    if (d0 != d8) goto label_0x01dc74;
    r17 = [v8[0] firstAttribute];
    if (r17 != 4) goto label_0x01dc74;
    r18 = [v8[0] secondAttribute];
    if (r18 != 4) goto label_0x01dc74;
    r19 = [v8[0] firstItem];
    if (r19 == r10) goto label_0x01db08;
    goto label_0x01db28;

label_0x01db08: ;
    r20 = [v8[0] secondItem];
    r21 = [v8[0] firstItem];
    if (r21 == r1) goto label_0x01db4c;
    goto label_0x01db68;

label_0x01db4c: ;
    r22 = [v8[0] secondItem];
    if (!(v8 & 1)) goto label_0x01dc74;
    r23 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bdbf);
    if (!r3) goto label_0x01dc4c;
    if (!r23) goto label_0x01dba0;
    r24 = [v8[0] constant];
    if (d0 == 0.0) goto label_0x01dbcc;

label_0x01dba0: ;
    r25 = [v8[0] constant];
    r26 = [NSNumber numberWithDouble:d0];
    r27 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bdbf, r26, 1);
    r28 = [v8[0] constant];
    if (d0 == 0.0) goto label_0x01dbe0;
    r29 = [v8[0] setConstant:r26];

label_0x01dbe0: ;
    r30 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bdbf);
    r31 = [(id)r30 doubleValue];
    r32 = [NSNumber numberWithDouble:d0];
    r33 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdbe, r32, 1);
    goto label_0x01dc70;

label_0x01dc4c: ;
    if (!r23) goto label_0x01dc70;
    r34 = [(id)r32 constant];
    if (d0 != 0.0) goto label_0x01dc68;
    r35 = [(id)r23 doubleValue];
    r36 = [(id)r32 setConstant:v2];

label_0x01dc68: ;
    r37 = DY_SDK_CALL(objc_setAssociatedObject, r32, 0x88bdbf, 0, 1);
    if ((0 + 1) < r12) goto label_0x01da88;
    r38 = [(id)r11 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r38) goto label_0x01da84;
    if ((0 + 1) < r7) goto label_0x01da20;
    r39 = [(id)r6 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (r39) goto label_0x01da18;
    if ((*stack_chk_guard) != v8) goto label_0x01dce0;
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
    r3 = DY_SDK_CALL(objc_getAssociatedObject, 0, 0x88bdbe);
    r4 = [(id)r3 doubleValue];
    if (d8 ls 0.0) goto label_0x01ddfc;
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x01ddfc;
    r6 = [(id)arg0 superview];
    r7 = [0 viewIfLoaded];
    r8 = [(id)r6 convertPoint:r7 fromView:v3];
    r9 = [0 viewIfLoaded];
    r10 = [(id)r6 convertPoint:r9 fromView:v3];
    r11 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r9, 0x88bdbe, r9);
    r12 = hook_or_fn_0x02cf4c(arg0, &local_0x0, r9);
    r13 = hook_or_fn_0x01de40(arg0, 1, r9);
    r14 = [(id)g_data_0x88c900 addObject:arg0];
    goto label_0x01de30;

label_0x01ddfc: ;
    r15 = [(id)g_data_0x88c900 containsObject:arg0];
    if (!r15) goto label_0x01de20;
    r16 = hook_or_fn_0x02cf4c(arg0, &local_0x0, arg0);
    r17 = [(id)g_data_0x88c900 removeObject:arg0];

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
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, arg1, v30, arg3);
    if (d8 > 100) goto label_0x01e088;
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x01e080;

label_0x01debc: ;
    if ((*v8) == (*0x4059000000000000)) goto label_0x01decc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x01dedc;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r6 & 1)) goto label_0x01e06c;

label_0x01dedc: ;
    r7 = [(*v8)[0] subviews];
    r8 = [(id)r7 count];
    if (r8) goto label_0x01e06c;
    r9 = [UIView class];
    r10 = [(*v8)[0] isMemberOfClass:r9];
    if (!r10) goto label_0x01e06c;
    r11 = [(*v8)[0] frame];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, r9);
    r13 = [(*v8)[0] frame];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13, r9);
    if (d8 hi d9) goto label_0x01e06c;
    if (!arg1) goto label_0x01dff4;
    r15 = hook_or_fn_0x02d0ac((*v8)[0], r9);
    r16 = [(*v8)[0] setHidden:1];
    r17 = [UIColor clearColor];
    r18 = [(*v8)[0] setBackgroundColor:r17];
    r19 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88b909, r17);
    if (r19) goto label_0x01dfa4;
    r20 = CALayer.layer;
    r21 = [(id)r20 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r22 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88b909, r20, 1);

label_0x01dfa4: ;
    r23 = [(*v8)[0] layer];
    r24 = [(id)r23 mask];
    if (r24 == r20) goto label_0x01e068;
    r25 = [(*v8)[0] layer];
    r26 = [(id)r25 setMask:r20];
    goto label_0x01e068;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, r25, 0x88b909, r20);
    if (!r27) goto label_0x01e058;
    r28 = [(id)r25 layer];
    r29 = [(id)r28 mask];
    if (r29 != r27) goto label_0x01e058;
    r30 = [(id)r25 layer];
    r31 = [(id)r30 setMask:0];
    r32 = [(id)r25 setHidden:0];
    r33 = hook_or_fn_0x02d0ac(r25, 0x88b909, 0);
    if ((0 + 1) < r4) goto label_0x01dec0;
    r34 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r34) goto label_0x01debc;
    if ((*stack_chk_guard) != CGSizeZero) goto label_0x01e09c;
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x01e274;
    r2 = [(id)g_data_0x88c8e8 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xb8) count:16];
    if (!r3) goto label_0x01e14c;

label_0x01e0fc: ;

label_0x01e100: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e110;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x01e110: ;
    r5 = hook_or_fn_0x01d974(v8[0]);
    r6 = [v8[0] viewIfLoaded];
    r7 = [(id)r6 setNeedsLayout];
    if ((0 + 1) < r3) goto label_0x01e100;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xb8) count:16];
    if (r8) goto label_0x01e0fc;
    r9 = [(id)g_data_0x88c8f0 allObjects];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x80 objects:&local_0x208 count:16];
    if (!r10) goto label_0x01e1a4;

label_0x01e174: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e184;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x01d800((*v8)[0]);
    if ((0 + 1) < r10) goto label_0x01e178;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x80 objects:&local_0x208 count:16];
    if (r13) goto label_0x01e174;
    r14 = [(id)g_data_0x88c8f8 allObjects];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x40 objects:&local_0x188 count:16];
    if (!r15) goto label_0x01e200;

label_0x01e1d0: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e1e0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = hook_or_fn_0x01d6d0((*v8)[0]);
    if ((0 + 1) < r15) goto label_0x01e1d4;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x40 objects:&local_0x188 count:16];
    if (r18) goto label_0x01e1d0;
    r19 = [(id)g_data_0x88c900 allObjects];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x108 count:16];
    if (!r20) goto label_0x01e25c;

label_0x01e22c: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e23c;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = hook_or_fn_0x01dce4((*v8)[0]);
    if ((0 + 1) < r20) goto label_0x01e230;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x108 count:16];
    if (r23) goto label_0x01e22c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01e294;
    return r19;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01e294;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x01e298, &local_0x0, &local_0x108);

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
    r2 = [(id)g_data_0x88c960 addObject:arg0];
    if (!r1) goto label_0x01e408;
    r3 = [(id)g_data_0x88c968 addObject:r1];
    r4 = hook_or_fn_0x020708(r3, arg1, r1, arg3);
    r5 = hook_or_fn_0x02d0ac(r1, arg1, r1, arg3);

label_0x01e408: ;
    return r1;
}

// [0x01e414..0x01e470]
DYVal hook_or_fn_0x01e414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)g_data_0x88c958 addObject:arg0];
    return (g_data_0x88c988)(arg0, arg1, arg0, arg3);
    r2 = hook_or_fn_0x020708(arg0, arg1, arg0, arg3);
    if (!r2) goto label_0x01e468;
    r3 = [(id)arg0 progressSliderUnderView];
    r4 = [(id)r3 setHidden:1];
    return r3;

label_0x01e468: ;
    return v0;
}

// [0x01e470..0x01e5e8]
DYVal hook_or_fn_0x01e470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)g_data_0x88c960 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (!r2) goto label_0x01e4f4;

label_0x01e4bc: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e4cc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] progressSliderUnderView];
    if ((0 + 1) < r2) goto label_0x01e4c0;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xc8) count:16];
    if (r5) goto label_0x01e4bc;
    r6 = [(id)g_data_0x88c968 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (!r7) goto label_0x01e570;

label_0x01e528: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e538;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x01e538: ;
    r9 = hook_or_fn_0x020708();
    r10 = hook_or_fn_0x02d0ac(v8[0]);
    if ((0 + 1) < r7) goto label_0x01e52c;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (r11) goto label_0x01e528;
    r12 = [(id)g_data_0x88c958 allObjects];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (!r13) goto label_0x01e5cc;

label_0x01e59c: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e5ac;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r15 = [(*v8)[0] updateProgressSliderUnderView];
    if ((0 + 1) < r13) goto label_0x01e5a0;
    r16 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (r16) goto label_0x01e59c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01e5e4;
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
    r1 = [(id)g_data_0x88c990 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0xa8 count:16];
    if (!r2) goto label_0x01e830;

label_0x01e780: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01e790;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bdc0);
    if (!r4) goto label_0x01e80c;
    if (!(*v8)[0]) goto label_0x01e7c0;
    r5 = [(*v8)[0] transform];
    goto label_0x01e7cc;

label_0x01e7c0: ;

label_0x01e7cc: ;
    r6 = [(id)r4 applied];
    r7 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x70, &local_0x40);
    r8 = hook_or_fn_0x01eec4((*v8)[0], &local_0x40);
    if (!r7) goto label_0x01e80c;
    r9 = [(*v8)[0] setTransform:&local_0x70];
    if ((0 + 1) < r2) goto label_0x01e784;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0xa8 count:16];
    if (r10) goto label_0x01e780;
    if ((*stack_chk_guard) != &local_0x40) goto label_0x01e844;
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
    r2 = [(id)arg0 transform];
    goto label_0x01e870;

label_0x01e870: ;
    r3 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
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
    r2 = [(id)arg0 transform];
    goto label_0x01e8c4;

label_0x01e8c4: ;
    r3 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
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
    r2 = [(id)arg0 transform];
    goto label_0x01e918;

label_0x01e918: ;
    r3 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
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
    r2 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x50, arg1, arg2, v30);
    if (!(r2 & 1)) goto label_0x01eb48;
    r3 = [(id)arg1 superview];
    r4 = hook_or_fn_0x02cc08(r3, arg1, arg2, v30);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bdc0, arg2, v30);
    r6 = [(id)arg1 superview];
    r7 = [UICollectionViewCell class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, arg2, v30);
    if (!(r8 & 1)) goto label_0x01eb5c;
    r9 = [(id)arg1 superview];
    r10 = [(id)r9 superview];
    if (g_data_0x88c9e8 != -1) goto label_0x01ecec;

label_0x01ea2c: ;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, g_data_0x88c9e0);
    if (!(r11 & 1)) goto label_0x01eb54;
    if (!r4) goto label_0x01eb54;
    r12 = [(id)arg1 window];
    if (!r12) goto label_0x01eb54;
    r13 = [(id)arg1 window];
    r14 = [(id)r13 windowLevel];
    if (d8 != (*UIWindowLevelNormal)) goto label_0x01eb60;
    r15 = [(id)r4 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15, g_data_0x88c9e0);
    r17 = [(id)arg1 bounds];
    r18 = DY_SDK_CALL(CGRectGetWidth, r17, g_data_0x88c9e0);
    if (d8 ls 0.0) goto label_0x01eb60;
    if (d0 ls 0.0) goto label_0x01eb60;
    r19 = [(id)arg1 bounds];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, g_data_0x88c9e0);
    if (d0 ls 0.0) goto label_0x01eb60;
    r21 = [(id)arg1 subviews];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (!r22) goto label_0x01eb3c;

label_0x01eafc: ;
    if ((*v8) == (*UIWindowLevelNormal)) goto label_0x01eb0c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x01eb0c: ;
    r24 = [UIScrollView class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r24);
    if ((r25 & 1)) goto label_0x01eb94;
    if ((0 + 1) < r22) goto label_0x01eb00;
    r26 = [(id)r21 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (r26) goto label_0x01eafc;
    goto label_0x01ebd8;
    r27 = hook_or_fn_0x01eec4(arg1, r24, &local_0x10, &local_0x80);
    goto label_0x01eb70;
    r28 = hook_or_fn_0x01eec4(arg1, r24, &local_0x10, &local_0x80);
    if ((*stack_chk_guard) != v8) goto label_0x01eea8;
    return v30;
    if (!0) goto label_0x01ebd8;
    r29 = [0 isZooming];
    if ((r29 & 1)) goto label_0x01ebd8;
    r30 = [0 isZoomBouncing];
    if ((r30 & 1)) goto label_0x01ebd8;
    r31 = [0 zoomScale];
    if ((arg0[0x20] + -1) <= 0.0001) goto label_0x01ebe8;
    r32 = hook_or_fn_0x01eec4(arg1, r24, &local_0x10, &local_0x80);
    goto label_0x01eb68;
    r33 = [(id)arg1 bounds];
    r34 = DY_SDK_CALL(CGRectGetMidY, r33, r24, &local_0x10, &local_0x80);
    if (g_data_0x88c9f8 != -1) goto label_0x01eeac;

label_0x01ec04: ;
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, g_data_0x88c9f0);
    if (!(r35 & 1)) goto label_0x01ece0;
    r36 = hook_or_fn_0x01ef1c(0, 1);
    r37 = [(id)r36 image];
    r38 = [(id)r37 size];
    r39 = [(id)r36 bounds];
    if (d11 <= 0.0) goto label_0x01ed08;
    if (d12 <= 0.0) goto label_0x01ed08;
    if (d2 <= 0.0) goto label_0x01ed08;
    if (d3 <= 0.0) goto label_0x01ed08;
    if (((d9 * d12) / d11) <= (d8 + 0.5)) goto label_0x01ed04;
    r40 = [(id)r36 bounds];
    r41 = DY_SDK_CALL(CGRectGetMidX, r40, 1);
    r42 = [(id)r36 bounds];
    r43 = DY_SDK_CALL(CGRectGetMidY, r42, 1);
    r44 = [(id)r36 convertPoint:arg1 toView:v3];
    goto label_0x01ed08;

label_0x01ece0: ;
    goto label_0x01ed0c;

label_0x01ecec: ;
    r45 = DY_SDK_CALL(dispatch_once, 0x88c9e8, __global_block_0x01f08c);
    goto label_0x01ea2c;

label_0x01ed04: ;
    r46 = [(id)r4 bounds];
    r47 = DY_SDK_CALL(CGRectGetMidX, r46);
    r48 = [(id)r4 bounds];
    r49 = DY_SDK_CALL(CGRectGetMidY, r48);
    r50 = [(id)arg1 superview];
    r51 = [(id)r4 convertPoint:r50 toView:v3];
    r52 = [(id)arg1 center];
    r53 = [(id)arg1 bounds];
    r54 = DY_SDK_CALL(CGRectGetMidY, r53, r50);
    if (0) goto label_0x01ed74;
    if ((d10 - d0) hi 0.5) goto label_0x01ed74;
    r55 = hook_or_fn_0x01eec4(arg1, r50);
    goto label_0x01eea0;

label_0x01ed74: ;
    if (r5) goto label_0x01edd0;
    r56 = [DKRichCenterState new];
    r57 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bdc0, r56, 1);
    r58 = [(id)g_data_0x88c990 addObject:arg1];
    r59 = [(id)arg1 superview];
    r60 = [(id)r59 superview];
    r61 = [(id)r60 setNeedsLayout];

label_0x01edd0: ;
    r62 = [(id)r56 imageView];
    if (r62 == 0) goto label_0x01edf4;
    r63 = hook_or_fn_0x01f000(r56);

label_0x01edf4: ;
    if (!0) goto label_0x01ee50;
    r64 = [(id)r56 imageView];
    if (r64 == 0) goto label_0x01ee18;
    goto label_0x01ee28;
    r65 = [0 contentMode];
    if (r65 == 1) goto label_0x01ee3c;
    r66 = [0 contentMode];
    r67 = [(id)r56 setImageMode:r66];
    r68 = [(id)r56 setImageView:0];
    r69 = [0 contentMode];
    if (r69 == 1) goto label_0x01ee50;
    r70 = [0 setContentMode:1];

label_0x01ee50: ;
    r71 = [(id)r56 setApplied:&local_0x50];
    g_data_0x88c998 = (g_data_0x88c998 + 1);
    if (!r56) goto label_0x01ee94;
    r72 = [(id)r56 applied];
    goto label_0x01eea0;

label_0x01ee94: ;
    goto label_0x01ebe0;

label_0x01eea8: ;

label_0x01eeac: ;
    r73 = DY_SDK_CALL(dispatch_once, 0x88c9f8, __global_block_0x01f070);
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

// [0x01e634..0x01e638]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
