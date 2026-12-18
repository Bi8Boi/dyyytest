// ============================================================================
//  TKKSChatHook.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatHook : NSObject
//  Layout    : Binary Class @ 0x880b38 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 11 methods, 52 helper/hook funcs
//  Class Refs: AWEIMDNewInputViewController, AWEIMInputActionBarEntryItemCollectionViewCell, AWEIMInputActionBarInteractor, AWEIMInputBarBackgroundComponent, AWEIMInputVCBadgeButton, AWEIMInputVCUnhighlightedBadgeButton, AWEIMMessageBaseTableViewCell, AWEIMMessageBaseViewController (+33 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0754f0..0x075530]
DYVal hook_or_fn_0x0754f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x075528;
    r1 = DYMsg(*(arg0 + 0x28), @selector(polishMessageCell:), *(arg0 + 0x20));
    return *(arg0 + 0x28);

label_0x075528: ;
    return v0;
}

// [0x075530..0x0755b4] // Refs: UIView
DYVal hook_or_fn_0x075530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setTelegramHeightRefreshScheduled:), 0);
    if (!*(arg0 + 0x28)) goto label_0x0755a8;
    r2 = DYMsg(*(arg0 + 0x28), @selector(window));
    if (!r2) goto label_0x0755a8;
    r3 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);

label_0x0755a8: ;
    return *(arg0 + 0x28);
}

// [0x0755b4..0x0755d8]
DYVal hook_or_fn_0x0755b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(beginUpdates));
    return DYMsg(arg0[0x20], @selector(endUpdates));
}

// [0x0755d8..0x075680] // Refs: TKKSConfig
DYVal hook_or_fn_0x0755d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (!arg0) goto label_0x075670;
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x075670;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a2a0, arg2, arg3);
    if (r3) goto label_0x075670;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a2a0, kCFBooleanTrue, 1);
    *(v29 - 0x28) = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, kCFBooleanTrue, 1);
    return arg0;

label_0x075670: ;
    return (DYVal)DYVal();
}

// [0x075680..0x075704]
DYVal hook_or_fn_0x075680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x0756f8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x0756e8;
    r3 = DYMsg(arg0[0x20], @selector(chatGlassEnabled));
    if (!r3) goto label_0x0756ec;
    r4 = hook_or_fn_0x075704(*(arg0 + 0x28), arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(polishInputBar));

label_0x0756ec: ;
    r6 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x28), g_data_0x88a2a0, 0, 1);

label_0x0756f8: ;
    return *(arg0 + 0x28);

label_0x0756e8: ;
    return (DYVal)DYVal();
}

// [0x075704..0x075790]
DYVal hook_or_fn_0x075704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x075790(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x07575c;
    r3 = DYMsg(r1, @selector(setInputVC:), arg0);
    return r1;

label_0x07575c: ;
    r4 = DYMsg(r2, @selector(window));
    if (!r4) goto label_0x075748;
    r5 = hook_or_fn_0x075818(r2);
    if (r5) goto label_0x075740;
    goto label_0x075748;

label_0x075740: ;
label_0x075748: ;
    return (DYVal)DYVal();
}

// [0x075790..0x075818]
DYVal hook_or_fn_0x075790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;

label_0x0757b8: ;
    if (0 > 4) goto label_0x075804;
    if (!arg0) goto label_0x075804;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a290);
    if (r1) goto label_0x075800;
    r2 = DYMsg(arg0, @selector(parentViewController));
    goto label_0x0757b8;

label_0x075800: ;
    return v0;

label_0x075804: ;
    return (DYVal)DYVal();
}

// [0x075818..0x075b5c] // Refs: TKKSRuntime, UIViewController
DYVal hook_or_fn_0x075818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;

label_0x075844: ;
    if (0 > 23) goto label_0x075890;
    if (!arg0) goto label_0x075890;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x075870;
    r3 = hook_or_fn_0x075790(arg0, r1);
    if (r3) goto label_0x075900;

label_0x075870: ;
    r4 = DYMsg(arg0, @selector(nextResponder));
    goto label_0x075844;

label_0x075890: ;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"currentContext"]);
    if (!r5) goto label_0x0759a0;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"hostViewController", @"hostVC", @"viewController"]);
    r7 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, r5, @[@"hostViewController", @"hostVC", @"viewController"]);
    if (!(r8 & 1)) goto label_0x075908;
    r9 = hook_or_fn_0x075790(r6, r7, r5, @[@"hostViewController", @"hostVC", @"viewController"]);
    if (!r9) goto label_0x075908;
    goto label_0x075b24;

label_0x075900: ;
    goto label_0x075b2c;

label_0x075908: ;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"parentContext"]);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r10, @[@"hostViewController", @"hostVC"]);
    r12 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, r10, @[@"hostViewController", @"hostVC"]);
    if (!(r13 & 1)) goto label_0x075984;
    r14 = hook_or_fn_0x075790(r11, r12, r10, @[@"hostViewController", @"hostVC"]);
    if (!r14) goto label_0x07597c;
    goto label_0x075988;

label_0x075984: ;
    if (!1) goto label_0x075b28;

label_0x0759a0: ;
    if (!g_data_0x88b948) goto label_0x075adc;
    r15 = DYMsg(g_data_0x88b948, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r15) goto label_0x075af4;

label_0x0759cc: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x0759dc;
    r16 = DYCallSDK(objc_enumerationMutation, g_data_0x88b948);

label_0x0759dc: ;
    r17 = DYMsg(v8[0], @selector(baseVC));
    if (!r17) goto label_0x075ac0;
    r18 = DYMsg(r17, @selector(isViewLoaded));
    if (!r18) goto label_0x075ac0;
    r19 = DYMsg(arg0, @selector(window));
    if (!r19) goto label_0x075ab4;
    r20 = DYMsg(r17, @selector(view));
    r21 = DYMsg(r20, @selector(window));
    r22 = DYMsg(arg0, @selector(window));
    if (r21 == r22) goto label_0x075a68;
    goto label_0x075ab4;

label_0x075a68: ;
    r23 = DYMsg(r17, @selector(view));
    r24 = DYMsg(arg0, @selector(isDescendantOfView:), r23);
    if ((r24 & 1)) goto label_0x075ae4;
    if ((0 + 1) < r15) goto label_0x0759d0;
    r25 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r25) goto label_0x0759cc;
    goto label_0x075af8;

label_0x075adc: ;
    goto label_0x075b28;
    goto label_0x075b20;

label_0x075af4: ;
    r26 = DYMsg(arg0, @selector(window));
    if (r26) goto label_0x075b48;
    if (!0) goto label_0x075b48;

label_0x075b20: ;
    if (stack_chk_guard != v8) goto label_0x075b58;
    return 0;
    goto label_0x075b28;

label_0x075b58: ;

label_0x07597c: ;
label_0x075988: ;
label_0x0759d0: ;
label_0x075ab4: ;
label_0x075ac0: ;
label_0x075ae4: ;
label_0x075af8: ;
label_0x075b24: ;
label_0x075b28: ;
label_0x075b2c: ;
label_0x075b48: ;
    return (DYVal)DYVal();
}

// [0x075b5c..0x075b84]
DYVal hook_or_fn_0x075b5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(contentOffset));
    return DYMsg(arg0[0x20], @selector(setContentOffset:animated:), 0, arg3);
}

// [0x078d30..0x078e60]
DYVal hook_or_fn_0x078d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x0752b0(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x078e3c;
    r2 = DYMsg(r1, @selector(ink));
    r3 = DYMsg(arg2, @selector(isEqual:), r2);
    if ((r3 & 1)) goto label_0x078d8c;
    r4 = DYMsg(r1, @selector(setNativeText:), arg2);

label_0x078d8c: ;
    r5 = DYMsg(arg1, @selector(markedTextRange));
    if (!r5) goto label_0x078db0;
    r6 = DYMsg(r1, @selector(setNeedsInk:), 1);
    goto label_0x078e4c;
    r7 = DYMsg(arg1, @selector(hasText));
    r8 = DYMsg(arg1, @selector(textColor));
    r9 = DYMsg(r1, @selector(ink));
    r10 = DYMsg(r8, @selector(isEqual:), r9);
    if (!r7) goto label_0x078e20;
    if ((r10 & 1)) goto label_0x078e4c;
    r11 = DYMsg(r1, @selector(setNeedsInk:), 1);
    r12 = DYMsg(r1, @selector(ink));
    r13 = DYMsg(r1, @selector(light));
    r14 = hook_or_fn_0x071e14(arg1, r12, r13);
    goto label_0x078e4c;

label_0x078e20: ;
    if ((r10 & 1)) goto label_0x078e4c;
    r15 = DYMsg(r1, @selector(ink));
    return (r12[0x20][0x8][0x18])(arg1, @selector(setTextColor:), r15);
    return arg1;

label_0x078db0: ;
label_0x078e3c: ;
label_0x078e4c: ;
    return (DYVal)DYVal();
}

// [0x078e60..0x078f10] // Refs: UIColor
DYVal hook_or_fn_0x078e60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = hook_or_fn_0x0752b0(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x078eec;
    r2 = DYMsg(r1, @selector(setNativeBackground:), arg2);
    r3 = DYMsg(arg1, @selector(backgroundColor));
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if ((r5 & 1)) goto label_0x078efc;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setBackgroundColor:), r6, v30);
    return arg1;

label_0x078eec: ;
label_0x078efc: ;
    return (DYVal)DYVal();
}

// [0x078f10..0x078ff4]
DYVal hook_or_fn_0x078f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x0752b0(arg1, arg1, arg2, v30);
    if (!arg2) goto label_0x078fd0;
    if (!r1) goto label_0x078fd0;
    r2 = DYMsg(arg1, @selector(traitCollection));
    r3 = hook_or_fn_0x072550(arg2, r2, arg2, v30);
    if (!r3) goto label_0x078fd0;
    r4 = DYMsg(arg2, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    r5 = DYMsg(r1, @selector(ink));
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if ((r6 & 1)) goto label_0x078fa0;
    r7 = DYMsg(r1, @selector(setNativeTyping:), r4);

label_0x078fa0: ;
    r8 = DYMsg(r1, @selector(ink));
    r9 = hook_or_fn_0x072688(arg2, r8);
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setTypingAttributes:), r9);
    return arg1;

label_0x078fd0: ;
    return (DYVal)DYVal();
}

// [0x078ff4..0x079114]
DYVal hook_or_fn_0x078ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x40;
    DYVal v30;
    r1 = hook_or_fn_0x0752b0(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x0790e8;
    r2 = DYMsg(arg2, @selector(length));
    if (!r2) goto label_0x0790e8;
    r3 = DYMsg(arg1, @selector(markedTextRange));
    if (r3) goto label_0x0790e8;
    r4 = DYMsg(arg2, @selector(length));
    r5 = DYMsg(arg2, @selector(enumerateAttributesInRange:options:usingBlock:), 0, r4, 0);
    if (!g_data_0x07b5c0) goto label_0x0790d4;
    r6 = __Block_object_dispose(&local_0x40, 8, 0, r4);
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setAttributedText:), g_data_0x07b5c0, r4);
    return arg1;
    r7 = __Block_object_dispose(&local_0x40, 8, g_data_0x07b5c0, r4);
    r8 = __Unwind_Resume(arg1, 8, g_data_0x07b5c0, r4);

label_0x0790d4: ;
label_0x0790e8: ;
    return (DYVal)DYVal();
}

// [0x079114..0x079308] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x079114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30, v8;
    r1 = (v8[0x8][0x18])(arg1, arg1, v30, arg3);
    if (g_data_0x88cfb8 != -1) goto label_0x0792d4;

label_0x079150: ;
    r2 = DYMsg(r1, @selector(componentsSeparatedByCharactersInSet:), g_data_0x88cfb0);
    r3 = DYMsg(r2, @selector(componentsJoinedByString:), @"");
    r4 = DYMsg(r3, @selector(isEqualToString:), @"发消息");
    if (!(r4 & 1)) goto label_0x07919c;
    goto label_0x0791b0;

label_0x07919c: ;
    r5 = DYMsg(r3, @selector(isEqualToString:), @"发消息或按住说话");
    if (!(r5 & 1)) goto label_0x079254;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(chatGlassEnabled));
    if (!r7) goto label_0x07924c;
    r8 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1e8, @"发消息或按住说话");
    if (!r8) goto label_0x07920c;

label_0x0791f4: ;
    if (g_data_0x88cf88 != -1) goto label_0x0792ec;
    goto label_0x07925c;

label_0x07920c: ;
    r9 = DYMsg(arg1, @selector(window));
    if (!r9) goto label_0x07924c;
    r10 = hook_or_fn_0x075818(arg1);
    if (!r10) goto label_0x079248;
    r11 = DYMsg(r10, @selector(isMultiselectMode));
    if (!(r11 & 1)) goto label_0x079270;
    return r1;

label_0x079270: ;
    r12 = DYMsg(r10, @selector(resolvedInputVC));
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r12, @[@"textView"]);
    r14 = hook_or_fn_0x07132c(r13, r12, @[@"textView"]);
    if (arg1 == r14) goto label_0x0791f4;
    goto label_0x079254;

label_0x0792d4: ;
    r15 = DYCallSDK(dispatch_once, 0x88cfb8, __global_block_0x07b538);
    goto label_0x079150;

label_0x0792ec: ;
    r16 = DYCallSDK(dispatch_once, 0x88cf88, __global_block_0x07b520);
    goto label_0x07925c;

label_0x0791b0: ;
label_0x079248: ;
label_0x07924c: ;
label_0x079254: ;
label_0x07925c: ;
    return (DYVal)DYVal();
}

// [0x079308..0x079418]
DYVal hook_or_fn_0x079308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v8;
    r1 = (v8[0x8][0x18])(arg1, arg1, arg2, arg3);
    if (!arg2) goto label_0x0793d0;
    r2 = hook_or_fn_0x0752b0(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x0793d4;
    r3 = DYMsg(arg2, @selector(markedTextRange));
    r4 = DYMsg(arg2, @selector(hasText));
    r5 = DYMsg(r2, @selector(hadText));
    r6 = DYMsg(r2, @selector(composing));
    if (r4 != r5) goto label_0x079388;
    if (!v8[0x8][0x18]) goto label_0x0793bc;

label_0x079388: ;
    r7 = DYMsg(r2, @selector(setHadText:), r4);
    r8 = DYMsg(r2, @selector(setComposing:), (r3 != 0));
    r9 = DYMsg(r2, @selector(inputController));
    r10 = hook_or_fn_0x0755d8(r9, (r3 != 0));

label_0x0793bc: ;
    if (!r3) goto label_0x0793e4;
    r11 = DYMsg(r2, @selector(setNeedsInk:), 1);
    goto label_0x0793d4;

label_0x0793d0: ;
    return arg2;

label_0x0793e4: ;
    r12 = DYMsg(v0, @selector(needsInk));
    if (!r12) goto label_0x0793d4;
    r13 = DYMsg(0, @selector(ink));
    r14 = DYMsg(0, @selector(light));
    r15 = hook_or_fn_0x071e14(arg2, r13, r14);
    goto label_0x0793d4;

label_0x0793d4: ;
    return (DYVal)DYVal();
}

// [0x079418..0x0794f0] // Refs: TKKSConfig
DYVal hook_or_fn_0x079418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079440;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x079440: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x0794e0;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(chatGlassEnabled));
    if (!r3) goto label_0x0794e0;
    r4 = hook_or_fn_0x075818(arg1);
    r5 = DYMsg(r4, @selector(resolvedInputVC));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    if (!r6) goto label_0x0794dc;
    r7 = DYMsg(r5, @selector(viewIfLoaded));
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r7);
    if (!r8) goto label_0x0794dc;
    r9 = hook_or_fn_0x0755d8(r5, r7);
    return arg1;

label_0x0794dc: ;
label_0x0794e0: ;
    return (DYVal)DYVal();
}

// [0x0794f0..0x079570] // Refs: TKKSConfig
DYVal hook_or_fn_0x0794f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079518;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x079518: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x07955c;
    r2 = DYMsg(r1, @selector(setInputBgComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r4) goto label_0x07955c;
    r5 = DYMsg(r1, @selector(polishInputBar));
    return arg1;

label_0x07955c: ;
    return (DYVal)DYVal();
}

// [0x079570..0x0795e0] // Refs: TKKSConfig
DYVal hook_or_fn_0x079570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079590;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x079590: ;
    r1 = hook_or_fn_0x07b390(arg1);
    if (!r1) goto label_0x0795d0;
    r2 = DYMsg(r1, @selector(setInputBgComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r4) goto label_0x0795d0;
    r5 = DYMsg(r1, @selector(polishInputBar));
    return arg1;

label_0x0795d0: ;
    return (DYVal)DYVal();
}

// [0x0795e0..0x07972c] // Refs: TKKSConfig, TKKSRuntime, UIView
DYVal hook_or_fn_0x0795e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079604;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079720;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"inputBarElementContainer", @"inputBarContainer"]);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg1, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if (!(r5 & 1)) goto label_0x07971c;
    r6 = DYMsg(r3, @selector(window));
    if (!r6) goto label_0x07971c;
    r7 = hook_or_fn_0x075818(r3, r4, arg1, @[@"inputBarElementContainer", @"inputBarContainer"]);
    r8 = DYMsg(r7, @selector(resolvedInputVC));
    r9 = DYMsg(r8, @selector(viewIfLoaded));
    if (!r9) goto label_0x079714;
    r10 = DYMsg(r8, @selector(viewIfLoaded));
    r11 = DYMsg(r3, @selector(isDescendantOfView:), r10);
    if (!r11) goto label_0x079714;
    r12 = DYCallSDK(objc_getAssociatedObject, r8, g_data_0x88b1b8, r10, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if (!r12) goto label_0x0796fc;
    r13 = DYMsg(r12, @selector(buttonLayout));
    if (r13 == arg1) goto label_0x0796fc;
    r14 = DYMsg(r12, @selector(setButtonLayout:), arg1);

label_0x0796fc: ;
    r15 = DYMsg(r7, @selector(polishingInputBar));
    if ((r15 & 1)) goto label_0x079710;
    r16 = hook_or_fn_0x0755d8(r8);

label_0x079720: ;
    return arg1;

label_0x079604: ;
label_0x079710: ;
label_0x079714: ;
label_0x07971c: ;
    return (DYVal)DYVal();
}

// [0x07972c..0x0797a8] // Refs: TKKSConfig
DYVal hook_or_fn_0x07972c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079778;
    r3 = hook_or_fn_0x075704(arg1, arg1, arg2, arg3);
    goto label_0x07977c;

label_0x079778: ;
    r4 = DYMsg(0, @selector(beginKeyboardHide:), arg2);
    if (!arg0[0x20][0x8][0x18]) goto label_0x079794;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2);
    return arg1;

label_0x07977c: ;
label_0x079794: ;
    return (DYVal)DYVal();
}

// [0x0797a8..0x079810] // Refs: TKKSConfig
DYVal hook_or_fn_0x0797a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x0797f8;
    r3 = hook_or_fn_0x075704(arg1, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(trackOutgoingTail));
    if (!arg0[0x20][0x8][0x18]) goto label_0x079804;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x079804: ;
    return arg1;

label_0x0797f8: ;
    return (DYVal)DYVal();
}

// [0x079810..0x079888] // Refs: TKKSConfig
DYVal hook_or_fn_0x079810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079868;
    r3 = hook_or_fn_0x075704(arg1, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(trackOutgoingTail));
    if (!arg0[0x20][0x8][0x18]) goto label_0x079874;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x079868: ;
label_0x079874: ;
    return (DYVal)DYVal();
}

// [0x079888..0x079d00] // Refs: CATransaction, NSObject, TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x079888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x30, local_0x68, local_0xb0;
    DYVal v0, v2, v29, v3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079b88;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg1, @[@"currentInputType"], -1);
    r2 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88a298, 0, 1);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r4) goto label_0x0799ec;
    r5 = DYMsg(r3, @selector(chatInputBarStyle));
    if (r5 != 1) goto label_0x0799ec;
    r6 = hook_or_fn_0x075704(arg1, g_data_0x88a298, 0, 1);
    r7 = DYMsg(r6, @selector(resolvedTableView));
    r8 = DYMsg(r6, @selector(baseVC));
    r9 = DYMsg(r8, @selector(viewIfLoaded));
    r10 = DYMsg(arg1, @selector(viewIfLoaded));
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"textView"]);
    r12 = DYMsg(r6, @selector(isMultiselectMode));
    if (!(r12 & 1)) goto label_0x0799f4;
    goto label_0x079aa0;

label_0x0799ec: ;
    goto label_0x079ac0;

label_0x0799f4: ;
    r13 = DYMsg(r9, @selector(window));
    if (!r13) goto label_0x079a9c;
    r14 = DYMsg(0, @selector(window));
    r15 = DYMsg(r9, @selector(window));
    if (r14 != r15) goto label_0x079a78;
    r16 = DYMsg(r7, @selector(isTracking));
    if ((r16 & 1)) goto label_0x079a78;
    r17 = DYMsg(r16, @selector(isDescendantOfView:), v2);
    if (!r17) goto label_0x079a78;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"keyboardShowing"], 0);
    if (!(r18 & 1)) goto label_0x079b98;

label_0x079a90: ;

label_0x079a94: ;
    goto label_0x079aac;

label_0x079a9c: ;

label_0x079aa8: ;
    if (!0) goto label_0x079b74;
    r19 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88a298);
    *&local_0xb0 = /* weak */ arg1;
    r20 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r21 = DYMsg(objc_getClass("CATransaction"), @selector(setCompletionBlock:), &local_0x30);
    return (DYVal(&local_0x68[0x10]))(&local_0x68, &local_0xb0, &local_0x30);
    r22 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r23 = DYCallSDK(dispatch_async, dispatch_main_q, 0, &local_0x30);
    goto label_0x079b78;
    return (DYVal(&local_0x68[0x10]))(&local_0x68, 0, &local_0x30);
    return arg1;

label_0x079b98: ;
    r24 = hook_or_fn_0x07132c(0x88a000);
    r25 = DYMsg(r24, @selector(isFirstResponder));
    if (!(r25 & 1)) goto label_0x079bdc;
    goto label_0x079aa8;

label_0x079bdc: ;
    r26 = DYMsg(r10, @selector(bounds));
    r27 = DYMsg(r10, @selector(convertRect:toView:), r9, v3);
    r28 = DYCallSDK(CGRectIsEmpty, r27, r9);
    if (!(r28 & 1)) goto label_0x079c08;
    goto label_0x079aac;

label_0x079c08: ;
    r29 = hook_or_fn_0x072d64(r7, r9);
    if (!r29) goto label_0x079ce0;
    r30 = DYMsg(DYMsg(objc_getClass("NSObject"), @selector(alloc)), @selector(init));
    r31 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88a298, r30, 1);
    *(v29 - 0x90) = /* weak */ arg1;
    *(v29 - 0x98) = /* weak */ r9;
    goto label_0x079a90;

label_0x079ce0: ;
    goto label_0x079a94;
    goto label_0x079cf4;
    goto label_0x079cf8;
    r32 = __Unwind_Resume(v0);

label_0x079a78: ;
label_0x079aa0: ;
label_0x079aac: ;
label_0x079ac0: ;
label_0x079b74: ;
label_0x079b78: ;
label_0x079b88: ;
label_0x079cf4: ;
label_0x079cf8: ;
    return (DYVal)DYVal();
}

// [0x079d00..0x079d64] // Refs: TKKSConfig
DYVal hook_or_fn_0x079d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079d20;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079d54;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = DYMsg(r3, @selector(polishInputBar));
    r5 = hook_or_fn_0x0755d8(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x079d20: ;
label_0x079d54: ;
    return (DYVal)DYVal();
}

// [0x079d64..0x079d9c]
DYVal hook_or_fn_0x079d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079d8c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);
    r1 = hook_or_fn_0x0755d8(arg1, @selector(viewDidAppear:), arg2, arg3);
    return arg1;

label_0x079d8c: ;
    return (DYVal)DYVal();
}

// [0x079d9c..0x079e04] // Refs: TKKSConfig
DYVal hook_or_fn_0x079d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079dc4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079df8;
    r3 = hook_or_fn_0x075704(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r4 = DYMsg(r3, @selector(polishInputBar));

label_0x079df8: ;
    return arg1;

label_0x079dc4: ;
    return (DYVal)DYVal();
}

// [0x079e04..0x079e64] // Refs: TKKSConfig
DYVal hook_or_fn_0x079e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079e24;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079e58;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = DYMsg(r3, @selector(polishInputBar));

label_0x079e58: ;
    return arg1;

label_0x079e24: ;
    return (DYVal)DYVal();
}

// [0x079e64..0x079edc] // Refs: TKKSConfig
DYVal hook_or_fn_0x079e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079e94;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079ecc;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = DYMsg(r3, @selector(polishInputBar));
    return arg1;

label_0x079e94: ;
label_0x079ecc: ;
    return (DYVal)DYVal();
}

// [0x079edc..0x079f3c] // Refs: TKKSConfig
DYVal hook_or_fn_0x079edc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079efc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x079f30;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = DYMsg(r3, @selector(polishInputBar));

label_0x079f30: ;
    return arg1;

label_0x079efc: ;
    return (DYVal)DYVal();
}

// [0x079f3c..0x079f6c]
DYVal hook_or_fn_0x079f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x079f5c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0755d8(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x079f5c: ;
    return (DYVal)DYVal();
}

// [0x079f6c..0x07a028] // Refs: NSNumber, TKKSConfig
DYVal hook_or_fn_0x079f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r2 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b1f0, r1, 1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x079fb4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, 1);

label_0x079fb4: ;
    r3 = DYMsg(arg1, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x07a014;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(chatGlassEnabled));
    if (!r6) goto label_0x07a018;
    r7 = hook_or_fn_0x075704(arg1);
    r8 = DYMsg(r7, @selector(polishInputBar));
    r9 = hook_or_fn_0x0755d8(arg1);
    return arg1;

label_0x07a014: ;
label_0x07a018: ;
    return (DYVal)DYVal();
}

// [0x07a028..0x07a0c4] // Refs: NSHashTable, UIView
DYVal hook_or_fn_0x07a028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a05c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x07a060;

label_0x07a05c: ;
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x07a0b4;
    r4 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1f8);
    if (r4) goto label_0x07a0a8;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r6 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b1f8, r5, 1);
    r7 = DYMsg(r5, @selector(addObject:), 0);
    r8 = hook_or_fn_0x0755d8(arg1, g_data_0x88b1f8, 0, 1);
    return 0;

label_0x07a060: ;
label_0x07a0a8: ;
label_0x07a0b4: ;
    return (DYVal)DYVal();
}

// [0x07a0c4..0x07a124]
DYVal hook_or_fn_0x07a0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a0e4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07a0e4: ;
    if ((arg2 & 1)) goto label_0x07a118;
    r1 = DYMsg(arg1, @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x07a118;
    r3 = hook_or_fn_0x0755d8(arg1);

label_0x07a118: ;
    return arg1;
}

// [0x07a124..0x07a150]
DYVal hook_or_fn_0x07a124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a140;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0755d8(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07a140: ;
    return (DYVal)DYVal();
}

// [0x07a150..0x07a1bc]
DYVal hook_or_fn_0x07a150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = hook_or_fn_0x07ad34(arg1, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x07a1bc..0x07a2cc] // Refs: TKKSConfig, TKKSRuntime
DYVal hook_or_fn_0x07a1bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg1, @[@"currentInputType"], -1);
    if (arg2 == 2) goto label_0x07a274;
    if (!(arg2 == 3)) goto label_0x07a268;
    r2 = hook_or_fn_0x075704(arg1, arg1, arg1, @[@"currentInputType"]);
    r3 = DYMsg(r2, @selector(setDidLogDockPair:), 0);
    r4 = hook_or_fn_0x07ad34(arg1, &local_0x0, 0, @[@"currentInputType"]);
    goto label_0x07a278;
    return (DYVal(&local_0x0[0x10]))(&local_0x0, &local_0x0, 0, @[@"currentInputType"]);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(chatGlassEnabled));
    if (!r6) goto label_0x07a2b8;
    r7 = hook_or_fn_0x075704(arg1, &local_0x0, 0, @[@"currentInputType"]);
    r8 = DYMsg(r7, @selector(polishInputBar));
    r9 = DYMsg(r7, @selector(layoutOverlays));
    return arg1;

label_0x07a268: ;
label_0x07a274: ;
label_0x07a278: ;
label_0x07a2b8: ;
    return (DYVal)DYVal();
}

// [0x07a2cc..0x07a3f8] // Refs: TKKSConfig, TKKSRuntime, UIViewController
DYVal hook_or_fn_0x07a2cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a2f0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07a2f0: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x07a3ec;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(chatGlassEnabled));
    if (!r3) goto label_0x07a3ec;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"inputVC"]);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg1, @[@"inputVC"]);
    if ((r6 & 1)) goto label_0x07a380;
    r7 = hook_or_fn_0x075818(arg1, r5, arg1, @[@"inputVC"]);
    r8 = DYMsg(r7, @selector(resolvedInputVC));

label_0x07a380: ;
    r9 = DYMsg(r8, @selector(viewIfLoaded));
    if (!r9) goto label_0x07a3e8;
    r10 = DYMsg(r8, @selector(viewIfLoaded));
    r11 = DYMsg(arg1, @selector(isDescendantOfView:), r10);
    if (!r11) goto label_0x07a3e0;
    r12 = DYCallSDK(objc_getAssociatedObject, r8, g_data_0x88b1b8, r10);
    if (!r12) goto label_0x07a3e8;
    r13 = hook_or_fn_0x0755d8(r8, g_data_0x88b1b8, r10);
    goto label_0x07a3e8;

label_0x07a3ec: ;
    return arg1;

label_0x07a3e0: ;
label_0x07a3e8: ;
    return (DYVal)DYVal();
}

// [0x07a3f8..0x07a500] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a3f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a424;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didMoveToSuperview), v30, arg3);
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88a268, v30, arg3);
    r2 = DYMsg(r1, @selector(inputController));
    if (!r2) goto label_0x07a4ec;
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x07a4e8;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(chatGlassEnabled));
    if (!r6) goto label_0x07a4ec;
    r7 = DYMsg(arg1, @selector(superview));
    if (!r7) goto label_0x07a4dc;
    r8 = DYMsg(r2, @selector(viewIfLoaded));
    r9 = DYMsg(arg1, @selector(isDescendantOfView:), r8);
    if (!r9) goto label_0x07a4dc;
    r10 = hook_or_fn_0x0590f0(arg1, g_data_0x88a268, r8, arg3);

label_0x07a4dc: ;
    r11 = hook_or_fn_0x0755d8(r2);
    goto label_0x07a4ec;
    return arg1;

label_0x07a424: ;
label_0x07a4e8: ;
label_0x07a4ec: ;
    return (DYVal)DYVal();
}

// [0x07a500..0x07a634]
DYVal hook_or_fn_0x07a500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v3, v30;
    double d0 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a548;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    if (!(r1 & 1)) goto label_0x07a548;
    goto label_0x07a620;

label_0x07a548: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88a270);
    if (!r2) goto label_0x07a618;
    r3 = DYMsg(r2, @selector(isHidden));
    if ((r3 & 1)) goto label_0x07a618;
    r4 = DYMsg(arg1, @selector(isEnabled));
    if (!r4) goto label_0x07a618;
    r5 = DYMsg(arg1, @selector(window));
    if (!r5) goto label_0x07a61c;
    r6 = DYMsg(arg1, @selector(window));
    r7 = DYMsg(r2, @selector(window));
    if (r6 != r7) goto label_0x07a618;
    r8 = DYMsg(arg1, @selector(convertPoint:toView:), r2, v3);
    r9 = DYMsg(r2, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, g_data_0x88a270, r2);
    r11 = DYMsg(r2, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMidX, r11, g_data_0x88a270, r2);
    r13 = DYMsg(r2, @selector(bounds));
    r14 = DYCallSDK(CGRectGetMidY, r13, g_data_0x88a270, r2);
    if ((d0 * 0.5) <= 0.0) goto label_0x07a618;
    goto label_0x07a61c;

label_0x07a618: ;
    return 0;

label_0x07a61c: ;
label_0x07a620: ;
    return (DYVal)DYVal();
}

// [0x07a634..0x07a684]
DYVal hook_or_fn_0x07a634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a658;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x07a658: ;
    r1 = hook_or_fn_0x0590f0(arg1);
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1a0);
    r3 = DYMsg(r2, @selector(realignDockTools));
    return arg1;
}

// [0x07a684..0x07a6d8]
DYVal hook_or_fn_0x07a684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a6b4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, @selector(setCenter:), arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1a0, arg2, arg3);
    r3 = DYMsg(r2, @selector(realignDockTools));
    return arg1;

label_0x07a6b4: ;
    return (DYVal)DYVal();
}

// [0x07a6d8..0x07a870] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a6d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x30;
    DYVal v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1a8, v30, arg3);
    if (!r1) goto label_0x07a730;
    if (!arg1) goto label_0x07a720;
    r2 = DYMsg(arg1, @selector(transform));
    goto label_0x07a724;
    r3 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x30, g_data_0x88b1a8, v30, arg3);
    if (!(r3 & 1)) goto label_0x07a770;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a74c;
    r4 = (arg0[0x20][0x8][0x18])(arg1, @selector(setFrame:), v30, arg3);
    r5 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1a0, v30, arg3);
    r6 = DYMsg(r5, @selector(realignDockTools));
    return arg1;
    r7 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b1a0, v30, arg3);
    r8 = DYMsg(r7, @selector(realigningTools));
    r9 = DYMsg(r7, @selector(setRealigningTools:), 1);
    if (!arg1) goto label_0x07a7a0;
    r10 = DYMsg(arg1, @selector(transform));
    goto label_0x07a7a4;
    r11 = DYMsg(arg1, @selector(setTransform:), &local_0x0);
    r12 = DYMsg(arg1, @selector(frame));
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a7d0;
    r13 = (arg0[0x20][0x8][0x18])(arg1, @selector(setFrame:), &local_0x0, arg3);
    r14 = DYMsg(arg1, @selector(frame));
    r15 = DYCallSDK(CGRectEqualToRect, r14, @selector(setFrame:), &local_0x0, arg3);
    r16 = DYMsg(arg1, @selector(setTransform:), &local_0x0);
    r17 = DYMsg(r7, @selector(setRealigningTools:), r8);
    r18 = DYMsg(r7, @selector(realignDockTools));
    if ((r15 & 1)) goto label_0x07a760;
    r19 = DYMsg(arg1, @selector(window));
    if (!r19) goto label_0x07a760;
    r20 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r21 = DYMsg(r20, @selector(chatInputBarStyle));
    if (r21 != 1) goto label_0x07a760;
    r22 = hook_or_fn_0x075818(arg1, @selector(setFrame:), r8, arg3);
    r23 = DYMsg(r22, @selector(resolvedInputVC));
    r24 = hook_or_fn_0x0755d8(r23, @selector(setFrame:), r8, arg3);
    goto label_0x07a760;

label_0x07a720: ;
label_0x07a724: ;
label_0x07a730: ;
label_0x07a74c: ;
label_0x07a760: ;
label_0x07a770: ;
label_0x07a7a0: ;
label_0x07a7a4: ;
label_0x07a7d0: ;
    return (DYVal)DYVal();
}

// [0x07a870..0x07a8c4] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x07a8a8;
    r3 = DYMsg(r1, @selector(chatHidePushGuide));
    if ((r3 & 1)) goto label_0x07a8b4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a8b4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07a8a8: ;
label_0x07a8b4: ;
    return (DYVal)DYVal();
}

// [0x07a8c4..0x07a91c] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a8c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x07a8fc;
    r3 = DYMsg(r1, @selector(chatHidePushGuide));
    if ((r3 & 1)) goto label_0x07a908;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a908;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07a8fc: ;
label_0x07a908: ;
    return (DYVal)DYVal();
}

// [0x07a91c..0x07a974] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a91c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x07a954;
    r3 = DYMsg(r1, @selector(chatHidePushGuide));
    if ((r3 & 1)) goto label_0x07a960;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a960;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07a954: ;
label_0x07a960: ;
    return (DYVal)DYVal();
}

// [0x07a974..0x07a9d8] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a998;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didMoveToSuperview), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x07a9bc;
    r3 = DYMsg(r1, @selector(chatHidePushGuide));
    goto label_0x07a9c0;

label_0x07a9bc: ;

label_0x07a9c0: ;
    r4 = hook_or_fn_0x0732ec(arg1);
    return arg1;

label_0x07a998: ;
    return (DYVal)DYVal();
}

// [0x07a9d8..0x07aa50] // Refs: TKKSConfig
DYVal hook_or_fn_0x07a9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07aa10;
    r1 = (arg0[0x20][0x8][0x18])(arg1, @selector(setFrame:), arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(chatGlassEnabled));
    if (!r3) goto label_0x07aa34;
    r4 = DYMsg(r2, @selector(chatHidePushGuide));
    goto label_0x07aa38;

label_0x07aa34: ;

label_0x07aa38: ;
    r5 = hook_or_fn_0x0732ec(arg1);
    return arg1;

label_0x07aa10: ;
    return (DYVal)DYVal();
}

// [0x07aa50..0x07aab8] // Refs: TKKSConfig
DYVal hook_or_fn_0x07aa50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x07aa84;
    r3 = DYMsg(r1, @selector(chatHidePushGuide));
    if ((r3 & 1)) goto label_0x07aaa0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07aaa0;
    r4 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x07aaa4;

label_0x07aaa0: ;
    return 0;

label_0x07aa84: ;
label_0x07aaa4: ;
    return (DYVal)DYVal();
}

// [0x07aab8..0x07aaec]
DYVal hook_or_fn_0x07aab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x074bb0(arg1, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x07aae0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07aae0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x07aae0: ;
    return arg1;
}

// [0x07aaec..0x07ab30]
DYVal hook_or_fn_0x07aaec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x074bb0(arg1, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x07ab20;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ab20;
    r2 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x07ab20: ;
    return (DYVal)DYVal();
}

// [0x07ab30..0x07ac5c] // Refs: TKKSConfig
DYVal hook_or_fn_0x07ab30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal w8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ab54;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x074bb0(arg1, arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x0732ec(arg1, r1, arg2, arg3);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(chatGlassEnabled));
    if (!r4) goto label_0x07ab94;
    r5 = DYMsg(r3, @selector(chatQuickActionGlassEnabled));
    goto label_0x07ab98;

label_0x07ab94: ;

label_0x07ab98: ;
    r6 = DYMsg(arg1, @selector(window));
    if (!r6) goto label_0x07abd4;
    r7 = hook_or_fn_0x075818(arg1);
    if (!r7) goto label_0x07abe0;
    r8 = DYMsg(r7, @selector(effectiveLightBackdrop));
    goto label_0x07abe8;

label_0x07abd4: ;
    goto label_0x07abe4;

label_0x07abe0: ;

label_0x07abe4: ;
    r9 = hook_or_fn_0x074bfc(arg1, 0, 1);
    r10 = DYMsg(arg1, @selector(window));
    if (!r10) goto label_0x07ac44;
    r11 = DYMsg(r3, @selector(chatGlassEnabled));
    if (w8 != 1) goto label_0x07ac44;
    r12 = DYMsg(0, @selector(quickActionBar));
    if (r12 == arg1) goto label_0x07ac44;
    r13 = DYMsg(0, @selector(setQuickActionBar:), arg1);
    r14 = DYMsg(0, @selector(scheduleRefresh));
    return arg1;

label_0x07ab54: ;
label_0x07abe8: ;
label_0x07ac44: ;
    return (DYVal)DYVal();
}

// [0x07ac5c..0x07ad14] // Refs: TKKSConfig
DYVal hook_or_fn_0x07ac5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07ac80;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatGlassEnabled));
    if (!r2) goto label_0x07acb0;
    r3 = DYMsg(r1, @selector(chatQuickActionGlassEnabled));
    if (!r3) goto label_0x07acb0;
    r4 = hook_or_fn_0x074bb0(r3, arg0[0x28], arg2, arg3);
    goto label_0x07acb4;

label_0x07acb0: ;

label_0x07acb4: ;
    r5 = DYMsg(arg1, @selector(window));
    if (!r5) goto label_0x07acf0;
    r6 = hook_or_fn_0x075818(arg1);
    if (!r6) goto label_0x07acf0;
    r7 = DYMsg(r6, @selector(effectiveLightBackdrop));
    goto label_0x07acf4;

label_0x07acf0: ;

label_0x07acf4: ;
    r8 = hook_or_fn_0x074d18(arg1, 0, 1);
    return arg1;

label_0x07ac80: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSChatHook

@implementation TKKSChatHook

// [0x075b84..0x075bac]
+ (void)refreshAllActiveChatControllers {
    if (!g_data_0x88b948) goto label_0x075ba8;
    DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x07e21c);
    return;

label_0x075ba8: ;
    return;
}

// [0x075bac..0x075bfc]
+ (void)installHooks {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88b958 != -1) goto label_0x075bec;

label_0x075be4: ;
    return;

label_0x075bec: ;
    r1 = DYCallSDK(dispatch_once, 0x88b958, &local_0x8);
    goto label_0x075be4;
    return;
}

// [0x075bfc..0x075d00]
+ (void)hookGroupChatTabs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r61;
    DYVal local_0x0, local_0x30, local_0x50;
    DYVal v0, v29;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMGroupImpl.GroupZoneEntryBarView", @"_TtC14AWEIMGroupImpl21GroupZoneEntryBarView"]);
    if (!r1) goto label_0x075ce4;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(layoutSubviews), &local_0x50);
    *((v29 - 0x60) + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(collectionView:cellForItemAtIndexPath:), &local_0x0);
    *(&local_0x30 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"DYMsg(ChatGroupTabs, @selector(r61)) native group tab glass installed");
    r5 = __Block_object_dispose(&local_0x30, 8, @"DYMsg(ChatGroupTabs, @selector(r61)) native group tab glass installed", @selector(collectionView:cellForItemAtIndexPath:));
    r6 = __Block_object_dispose((v29 - 0x60), 8, @"DYMsg(ChatGroupTabs, @selector(r61)) native group tab glass installed", @selector(collectionView:cellForItemAtIndexPath:));

label_0x075ce4: ;
    return;
    goto label_0x075cf8;
    r7 = __Block_object_dispose(&local_0x30, 8);
    r8 = __Block_object_dispose((v29 - 0x60), 8);
    r9 = __Unwind_Resume(v0, 8);

label_0x075cf8: ;
    return;
}

// [0x075d00..0x075d9c]
+ (void)hookCallMenuCancellation {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    r1 = DYCallSDK(NSSelectorFromString, @"voipConfirmPopupBeforeStartWithEnterFrom:clickFrom:cancelHandler:");
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListVOIPModule"), @selector(instancesRespondToSelector:), r1);
    if (!r2) goto label_0x075d8c;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListVOIPModule"), r1, &local_0x0);
    *(&local_0x30 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListVOIPModule"), r1);

label_0x075d8c: ;
    return;
    r5 = __Block_object_dispose(&local_0x30, 8);
    r6 = __Unwind_Resume(v0, 8);
    return;
}

// [0x075d9c..0x075eac]
+ (void)hookTopMessageTips {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x30, local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"layoutTip", @"layoutTipsContainer", @"p_layoutTipsContainerByTopFloatingTips", @"showTips"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r1) goto label_0x075e88;

label_0x075e08: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x075e18;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"layoutTip", @"layoutTipsContainer", @"p_layoutTipsContainerByTopFloatingTips", @"showTips"]);

label_0x075e18: ;
    r3 = DYCallSDK(NSSelectorFromString, v8[0]);
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMTopAnchorComponent"), @selector(instancesRespondToSelector:), r3);
    if (!r4) goto label_0x075e70;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMTopAnchorComponent"), r3, &local_0x0);
    g_data_0x07dacc = r5;
    r6 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEIMTopAnchorComponent"), r3);
    if ((0 + 1) < r1) goto label_0x075e0c;
    r7 = DYMsg(@[@"layoutTip", @"layoutTipsContainer", @"p_layoutTipsContainerByTopFloatingTips", @"showTips"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r7) goto label_0x075e08;
    if (stack_chk_guard != &hook_or_fn_0x07dab4) goto label_0x075e98;
    return;

label_0x075e98: ;
    r8 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x075ea8;
    r9 = __Unwind_Resume(r8, 8);

label_0x075e0c: ;
label_0x075e70: ;
label_0x075e88: ;
label_0x075ea8: ;
    return;
}

// [0x075eac..0x076350]
+ (void)hookChatBaseVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x0, local_0x120, local_0x150, local_0x180, local_0x1a0, local_0x1c8, local_0x1f8, local_0x218, local_0x240, local_0x30, local_0x60, local_0x80;
    DYVal local_0xa8, local_0xc8, local_0xf0;
    DYVal v0, v29;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController")) goto label_0x0762ac;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), @selector(viewDidLoad), (v29 - 0xa8));
    *((v29 - 0x80) + 0x18) = r1;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), @selector(viewWillAppear:), (v29 - 0xf0));
    *((v29 - 0xc8) + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), @selector(viewDidAppear:), &local_0x218);
    *(&local_0x240 + 0x18) = r3;
    r4 = DYCallSDK(NSSelectorFromString, @"transition_shouldStartInteractiveTranstionForSlideDirection:gestureRecognizer:", DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewDidAppear:));
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(instancesRespondToSelector:), r4);
    if (!r5) goto label_0x076028;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), r4, &local_0x1c8);
    *(&local_0x1f8 + 0x18) = r6;
    r7 = __Block_object_dispose(&local_0x1f8, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r4);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), @selector(viewWillDisappear:), &local_0x1a0);
    *(&local_0x1f8 + 0x18) = r8;
    r9 = DYCallSDK(NSSelectorFromString, @"transition_didStartTransitionWithContext:", 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewWillDisappear:));
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(instancesRespondToSelector:), r9);
    if (!r10) goto label_0x0760b8;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), r9, &local_0x150);
    *(&local_0x180 + 0x18) = r11;
    r12 = __Block_object_dispose(&local_0x180, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r9);

label_0x0760b8: ;
    r13 = DYCallSDK(NSSelectorFromString, @"transition_didCancelPercentDrivenTransitionWithContext:");
    r14 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(instancesRespondToSelector:), r13);
    if (!r14) goto label_0x076104;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), r13, &local_0x120);
    *(&local_0x180 + 0x18) = r15;
    r16 = __Block_object_dispose(&local_0x180, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r13);

label_0x076104: ;
    r17 = DYCallSDK(NSSelectorFromString, @"transition_didPopDoneTransitionWithContext:");
    r18 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(instancesRespondToSelector:), r17);
    if (!r18) goto label_0x076150;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), r17, &local_0xf0);
    *(&local_0x180 + 0x18) = r19;
    r20 = __Block_object_dispose(&local_0x180, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r17);
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), @selector(viewDidLayoutSubviews), &local_0xc8);
    *(&local_0x180 + 0x18) = r21;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), @selector(preferredStatusBarStyle), &local_0x80);
    *(&local_0xa8 + 0x18) = r22;
    r23 = DYCallSDK(NSSelectorFromString, @"didUpdateInputVCFrame:inputViewType:oldInputViewType:", 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(preferredStatusBarStyle));
    r24 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(instancesRespondToSelector:), r23);
    if (!r24) goto label_0x076230;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), r23, &local_0x30);
    *(&local_0x60 + 0x18) = r25;
    r26 = __Block_object_dispose(&local_0x60, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r23);

label_0x076230: ;
    r27 = DYCallSDK(NSSelectorFromString, @"messageListVCAvailableFrame");
    r28 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(instancesRespondToSelector:), r27);
    if (!r28) goto label_0x07627c;
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseViewController"), r27, &local_0x0);
    *(&local_0x60 + 0x18) = r29;
    r30 = __Block_object_dispose(&local_0x60, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r31 = __Block_object_dispose(&local_0xa8, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r32 = __Block_object_dispose(&local_0x180, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r33 = __Block_object_dispose(&local_0x1f8, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r34 = __Block_object_dispose(&local_0x240, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r35 = __Block_object_dispose((v29 - 0xc8), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r36 = __Block_object_dispose((v29 - 0x80), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    return;

label_0x0762ac: ;
    DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ChatWarn] objc_getClass("AWEIMMessageBaseViewController") not found");
    return;
    goto label_0x0762c8;

label_0x0762c8: ;
    r37 = __Block_object_dispose(&local_0x60, 8);
    goto label_0x076310;
    goto label_0x0762e8;
    goto label_0x0762e8;
    goto label_0x0762e8;
    goto label_0x076324;
    goto label_0x07630c;

label_0x0762e8: ;
    goto label_0x076314;
    goto label_0x076324;
    goto label_0x076348;
    goto label_0x076338;
    goto label_0x076340;
    goto label_0x07630c;

label_0x07630c: ;
    r38 = __Block_object_dispose(&local_0xa8, 8);
    r39 = __Block_object_dispose(&local_0x180, 8);
    goto label_0x076328;
    goto label_0x076324;
    goto label_0x076324;

label_0x076324: ;

label_0x076328: ;
    r40 = __Block_object_dispose(&local_0x1f8, 8);

label_0x076330: ;
    r41 = __Block_object_dispose(&local_0x240, 8);

label_0x076338: ;
    r42 = __Block_object_dispose((v29 - 0xc8), 8);
    r43 = __Block_object_dispose((v29 - 0x80), 8);
    r44 = __Unwind_Resume(v0, 8);

label_0x076348: ;
    goto label_0x076330;

label_0x076028: ;
label_0x076150: ;
label_0x07627c: ;
label_0x076310: ;
label_0x076314: ;
label_0x076340: ;
    return;
}

// [0x076350..0x0769c4]
+ (void)hookMessageListVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x10, local_0x118, local_0x138, local_0x160, local_0x190, local_0x1c0, local_0x1f0, local_0x220, local_0x260, local_0x290, local_0x2c0, local_0x2f0;
    DYVal local_0x320, local_0x40, local_0x70, local_0xa0, local_0xd0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController")) goto label_0x076944;
    r1 = DYCallSDK(NSSelectorFromString, @"handleKeyboardHideNoti:");
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r1);
    if (!r2) goto label_0x0763ec;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r1, &local_0x2f0);
    *(&local_0x320 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r1);

label_0x0763ec: ;
    r5 = DYCallSDK(NSSelectorFromString, @"didChangeFrame:newFrame:");
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r5);
    if (!r6) goto label_0x076458;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r5, &local_0x2c0);
    *(&local_0x320 + 0x18) = r7;
    r8 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r5);

label_0x076458: ;
    r9 = DYCallSDK(NSSelectorFromString, @"sendMessage:");
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r9);
    if (!r10) goto label_0x0764c4;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r9, &local_0x290);
    *(&local_0x320 + 0x18) = r11;
    r12 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r9);

label_0x0764c4: ;
    r13 = DYCallSDK(NSSelectorFromString, @"vm_reloadDataWithChangeInfo:animate:");
    r14 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r13);
    if (!r14) goto label_0x076530;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r13, &local_0x260);
    *(&local_0x320 + 0x18) = r15;
    r16 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r13);
    r17 = DYMsg(@[@"vm_afterReloadData", @"vm_reloadDataTransactionCompleted"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, (v29 - 0xf0), 16);
    if (!r17) goto label_0x076610;

label_0x076580: ;

label_0x076584: ;
    if ((*DYVal(v8)) == (*&local_0x320)) goto label_0x076594;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"vm_afterReloadData", @"vm_reloadDataTransactionCompleted"]);

label_0x076594: ;
    r19 = DYCallSDK(NSSelectorFromString, v8[0]);
    r20 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r19);
    if (!r20) goto label_0x0765f8;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r19, &local_0x1f0);
    *(&local_0x320 + 0x18) = r21;
    r22 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r19);
    if ((0 + 1) < r17) goto label_0x076584;
    r23 = DYMsg(@[@"vm_afterReloadData", @"vm_reloadDataTransactionCompleted"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, (v29 - 0xf0), 16);
    if (r23) goto label_0x076580;

label_0x076610: ;
    r24 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), @selector(scrollViewWillBeginDragging:));
    if (!r24) goto label_0x076674;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), @selector(scrollViewWillBeginDragging:), &local_0x1c0);
    *(&local_0x320 + 0x18) = r25;
    r26 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(scrollViewWillBeginDragging:));

label_0x076674: ;
    r27 = DYCallSDK(NSSelectorFromString, @"p_scrollViewDidEndScroll:");
    r28 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r27);
    if (!r28) goto label_0x0766d0;
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r27, &local_0x190);
    *(&local_0x320 + 0x18) = r29;
    r30 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r27);

label_0x0766d0: ;
    r31 = DYCallSDK(NSSelectorFromString, @"scrollMessageListToBottomWithAnimated:");
    r32 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r31);
    if (!r32) goto label_0x076730;
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r31, &local_0x160);
    *(&local_0x320 + 0x18) = r33;
    r34 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r31);
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), @selector(viewDidLoad), &local_0x138);
    *(&local_0x320 + 0x18) = r35;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), @selector(viewDidLayoutSubviews), &local_0xf0);
    g_data_0x85e018 = r36;
    r37 = DYCallSDK(NSSelectorFromString, @"changeToMultiselect:withMessage:animated:", 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(viewDidLayoutSubviews));
    r38 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), r37);
    if (!r38) goto label_0x076838;
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), r37, &local_0xa0);
    *(&local_0xd0 + 0x18) = r39;
    r40 = __Block_object_dispose(&local_0xd0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), r37);

label_0x076838: ;
    r41 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), @selector(tableView:heightForRowAtIndexPath:));
    if (!r41) goto label_0x076890;
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), @selector(tableView:heightForRowAtIndexPath:), &local_0x70);
    *(&local_0xd0 + 0x18) = r42;
    r43 = __Block_object_dispose(&local_0xd0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:heightForRowAtIndexPath:));

label_0x076890: ;
    r44 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), @selector(tableView:cellForRowAtIndexPath:));
    if (!r44) goto label_0x0768e8;
    r45 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), @selector(tableView:cellForRowAtIndexPath:), &local_0x40);
    *(&local_0xd0 + 0x18) = r45;
    r46 = __Block_object_dispose(&local_0xd0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:cellForRowAtIndexPath:));

label_0x0768e8: ;
    r47 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(instancesRespondToSelector:), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    if (!r47) goto label_0x07693c;
    r48 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:), &local_0x10);
    *(&local_0xd0 + 0x18) = r48;
    r49 = __Block_object_dispose(&local_0xd0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    r50 = __Block_object_dispose(&local_0x118, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    r51 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    if (stack_chk_guard != &local_0xd0) goto label_0x076958;
    return;

label_0x076958: ;
    goto label_0x076968;
    goto label_0x076968;
    goto label_0x076968;

label_0x076968: ;
    r52 = __Block_object_dispose(&local_0xd0, 8);
    goto label_0x0769a8;
    goto label_0x0769b0;
    goto label_0x0769b0;
    goto label_0x0769b0;
    goto label_0x0769b0;
    goto label_0x0769b0;
    goto label_0x0769b0;
    goto label_0x0769b0;
    goto label_0x0769a4;
    goto label_0x0769a4;
    goto label_0x0769a4;
    goto label_0x0769a4;
    goto label_0x0769b0;

label_0x0769a4: ;
    r53 = __Block_object_dispose(&local_0x118, 8);
    goto label_0x0769b4;

label_0x0769b0: ;
    r54 = __Block_object_dispose(&local_0x320, 8);
    goto label_0x0769c0;
    r55 = __Unwind_Resume(r54, 8);

label_0x076530: ;
label_0x0765f8: ;
label_0x076730: ;
label_0x07693c: ;
label_0x076944: ;
label_0x0769a8: ;
label_0x0769b4: ;
label_0x0769c0: ;
    return;
}

// [0x0769c4..0x077150]
+ (void)hookNaviBarComponents {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x128, local_0x158, local_0x188, local_0x1b8, local_0x1e8, local_0x218, local_0x238, local_0x268, local_0x288, local_0x2b8, local_0x2e8, local_0x318;
    DYVal local_0x38, local_0x68, local_0x8, local_0x98, local_0xc8, local_0xf8;
    DYVal v0, v29;
    r1 = DYCallSDK(NSSelectorFromString, @"componentDidMounted:");
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent")) goto label_0x076bc8;
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), @selector(instancesRespondToSelector:), r1);
    if (!r2) goto label_0x076a60;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarComponent"), r1, (v29 - 0xb8));
    *((v29 - 0x88) + 0x18) = r3;
    r4 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r1);

label_0x076a60: ;
    r5 = DYCallSDK(NSSelectorFromString, @"p_setupNaviBar");
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), @selector(instancesRespondToSelector:), r5);
    if (!r6) goto label_0x076ab0;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarComponent"), r5, (v29 - 0xe8));
    *((v29 - 0x88) + 0x18) = r7;
    r8 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r5);

label_0x076ab0: ;
    r9 = DYCallSDK(NSSelectorFromString, @"p_updateNaviBarHiddenState");
    r10 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), @selector(instancesRespondToSelector:), r9);
    if (!r10) goto label_0x076b08;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarComponent"), r9, &local_0x318);
    *((v29 - 0x88) + 0x18) = r11;
    r12 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r9);

label_0x076b08: ;
    r13 = DYCallSDK(NSSelectorFromString, @"setNeedsUpdateNaviBar");
    r14 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), @selector(instancesRespondToSelector:), r13);
    if (!r14) goto label_0x076b64;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarComponent"), r13, &local_0x2e8);
    *((v29 - 0x88) + 0x18) = r15;
    r16 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r13);

label_0x076b64: ;
    r17 = DYCallSDK(NSSelectorFromString, @"conversationContext:didChangeEditMode:");
    r18 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), @selector(instancesRespondToSelector:), r17);
    if (!r18) goto label_0x076bc8;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarComponent"), r17, &local_0x2b8);
    *((v29 - 0x88) + 0x18) = r19;
    r20 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r17);

label_0x076bc8: ;
    if (!DYCallSDK(NSClassFromString, @"AWENavigationBar")) goto label_0x076d38;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWENavigationBar"), @selector(setAlpha:), &local_0x288);
    *((v29 - 0x88) + 0x18) = r21;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWENavigationBar"), @selector(layoutSubviews), &local_0x238);
    *(&local_0x268 + 0x18) = r22;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWENavigationBar"), @selector(didMoveToSuperview), &local_0x1e8);
    *(&local_0x218 + 0x18) = r23;
    r24 = __Block_object_dispose(&local_0x218, 8, DYCallSDK(NSClassFromString, @"AWENavigationBar"), @selector(didMoveToSuperview));
    r25 = __Block_object_dispose(&local_0x268, 8, DYCallSDK(NSClassFromString, @"AWENavigationBar"), @selector(didMoveToSuperview));
    r26 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWENavigationBar"), @selector(didMoveToSuperview));

label_0x076d38: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent")) goto label_0x076e44;
    r27 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), @selector(instancesRespondToSelector:), r1);
    if (!r27) goto label_0x076d9c;
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListConsecutiveChatComponent"), r1, &local_0x1b8);
    *((v29 - 0x88) + 0x18) = r28;
    r29 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), r1);

label_0x076d9c: ;
    r30 = DYCallSDK(NSSelectorFromString, @"setConsecutiveChatModel:");
    r31 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), @selector(instancesRespondToSelector:), r30);
    if (!r31) goto label_0x076df4;
    r32 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListConsecutiveChatComponent"), r30, &local_0x188);
    *((v29 - 0x88) + 0x18) = r32;
    r33 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), r30);

label_0x076df4: ;
    r34 = DYCallSDK(NSSelectorFromString, @"asyncDidUpdateIMStreakView");
    r35 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), @selector(instancesRespondToSelector:), r34);
    if (!r35) goto label_0x076e44;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListConsecutiveChatComponent"), r34, &local_0x158);
    *((v29 - 0x88) + 0x18) = r36;
    r37 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), r34);

label_0x076e44: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarBackAndUnreadCountComponent")) goto label_0x076ea8;
    r38 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarBackAndUnreadCountComponent"), @selector(instancesRespondToSelector:), r1);
    if (!r38) goto label_0x076ea8;
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarBackAndUnreadCountComponent"), r1, &local_0x128);
    *((v29 - 0x88) + 0x18) = r39;
    r40 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarBackAndUnreadCountComponent"), r1);

label_0x076ea8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleNameComponent")) goto label_0x076f0c;
    r41 = DYCallSDK(NSSelectorFromString, @"p_updateText");
    r42 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleNameComponent"), @selector(instancesRespondToSelector:), r41);
    if (!r42) goto label_0x076f0c;
    r43 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarTitleNameComponent"), r41, &local_0xf8);
    *((v29 - 0x88) + 0x18) = r43;
    r44 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleNameComponent"), r41);

label_0x076f0c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent")) goto label_0x076fc0;
    r45 = DYCallSDK(NSSelectorFromString, @"p_updateAvatar");
    r46 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent"), @selector(instancesRespondToSelector:), r45);
    if (!r46) goto label_0x076f70;
    r47 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarTitleAvatarComponent"), r45, &local_0xc8);
    *((v29 - 0x88) + 0x18) = r47;
    r48 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent"), r45);

label_0x076f70: ;
    r49 = DYCallSDK(NSSelectorFromString, @"p_updateDots");
    r50 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent"), @selector(instancesRespondToSelector:), r49);
    if (!r50) goto label_0x076fc0;
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarTitleAvatarComponent"), r49, &local_0x98);
    *((v29 - 0x88) + 0x18) = r51;
    r52 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent"), r49);

label_0x076fc0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent")) goto label_0x077078;
    r53 = DYCallSDK(NSSelectorFromString, @"p_reloadVoIPNaviEntry");
    r54 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent"), @selector(instancesRespondToSelector:), r53);
    if (!r54) goto label_0x077024;
    r55 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviVoIPEntryComponent"), r53, &local_0x68);
    *((v29 - 0x88) + 0x18) = r55;
    r56 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent"), r53);
    r57 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent"), @selector(instancesRespondToSelector:), r1);
    if (!r57) goto label_0x077078;
    r58 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviVoIPEntryComponent"), r1, &local_0x38);
    *((v29 - 0x88) + 0x18) = r58;
    r59 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent"), r1);

label_0x077078: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarChatDetailComponent")) goto label_0x0770dc;
    r60 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarChatDetailComponent"), @selector(instancesRespondToSelector:), r1);
    if (!r60) goto label_0x0770dc;
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListNaviBarChatDetailComponent"), r1, &local_0x8);
    *((v29 - 0x88) + 0x18) = r61;
    r62 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListNaviBarChatDetailComponent"), r1);

label_0x0770dc: ;
    return;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    goto label_0x077144;
    r63 = __Block_object_dispose(&local_0x218, 8);
    goto label_0x077138;

label_0x077138: ;
    r64 = __Block_object_dispose(&local_0x268, 8);
    goto label_0x077148;

label_0x077144: ;
    r65 = __Block_object_dispose((v29 - 0x88), 8);
    r66 = __Unwind_Resume(v0, 8);

label_0x077024: ;
label_0x077148: ;
    return;
}

// [0x077150..0x07725c]
+ (void)hookBackgroundComponent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListBackgroundComponent")) goto label_0x077244;
    r1 = DYCallSDK(NSSelectorFromString, @"componentDidMounted:");
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListBackgroundComponent"), @selector(instancesRespondToSelector:), r1);
    if (!r2) goto label_0x0771e8;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListBackgroundComponent"), r1, &local_0x30);
    *(&local_0x60 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x60, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListBackgroundComponent"), r1);

label_0x0771e8: ;
    r5 = DYCallSDK(NSSelectorFromString, @"setCurrentInfo:");
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListBackgroundComponent"), @selector(instancesRespondToSelector:), r5);
    if (!r6) goto label_0x077244;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListBackgroundComponent"), r5, &local_0x0);
    *(&local_0x60 + 0x18) = r7;
    r8 = __Block_object_dispose(&local_0x60, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListBackgroundComponent"), r5);

label_0x077244: ;
    return;
    goto label_0x077250;

label_0x077250: ;
    r9 = __Block_object_dispose(&local_0x60, 8);
    r10 = __Unwind_Resume(v0, 8);
    return;
}

// [0x07725c..0x077644]
+ (void)hookMessageBaseCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x100, local_0x130, local_0x160, local_0x28, local_0x58, local_0x78, local_0xa0, local_0xd0;
    DYVal v0, v29;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell")) goto label_0x0775cc;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseTableViewCell"), @selector(layoutSubviews), (v29 - 0xb0));
    *((v29 - 0x88) + 0x18) = r1;
    r2 = DYCallSDK(NSSelectorFromString, @"layoutContainerViewAndSelectStateImageViewWithAnimated:", DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), @selector(layoutSubviews));
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), @selector(instancesRespondToSelector:), r2);
    if (!r3) goto label_0x077340;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseTableViewCell"), r2, (v29 - 0x100));
    *((v29 - 0xd0) + 0x18) = r4;
    r5 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), r2);

label_0x077340: ;
    r6 = DYCallSDK(NSSelectorFromString, @"performCellWithViewModel:");
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), @selector(instancesRespondToSelector:), r6);
    if (!r7) goto label_0x077390;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseTableViewCell"), r6, &local_0x160);
    *((v29 - 0xd0) + 0x18) = r8;
    r9 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), r6);

label_0x077390: ;
    r10 = DYCallSDK(NSSelectorFromString, @"postConfigWithMessage:");
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), @selector(instancesRespondToSelector:), r10);
    if (!r11) goto label_0x0773d8;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageBaseTableViewCell"), r10, &local_0x130);
    *((v29 - 0xd0) + 0x18) = r12;
    r13 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), r10);

label_0x0773d8: ;
    r14 = DYCallSDK(NSSelectorFromString, @"updateView:withContext:");
    r15 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMUIButtonPresenter"), @selector(instancesRespondToSelector:), r14);
    if (!r15) goto label_0x07742c;
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMUIButtonPresenter"), r14, &local_0x100);
    *((v29 - 0xd0) + 0x18) = r16;
    r17 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMUIButtonPresenter"), r14);

label_0x07742c: ;
    r18 = DYCallSDK(NSSelectorFromString, @"p_updatePresenterWithReload:");
    r19 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageTailAddEmoticonComponent"), @selector(instancesRespondToSelector:), r18);
    if (!r19) goto label_0x077488;
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageTailAddEmoticonComponent"), r18, &local_0xd0);
    *((v29 - 0xd0) + 0x18) = r20;
    r21 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageTailAddEmoticonComponent"), r18);

label_0x077488: ;
    r22 = DYCallSDK(NSSelectorFromString, @"updateView:withContext:");
    r23 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageTailButtonPresenter"), @selector(instancesRespondToSelector:), r22);
    if (!r23) goto label_0x0774d4;
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageTailButtonPresenter"), r22, &local_0xa0);
    *((v29 - 0xd0) + 0x18) = r24;
    r25 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMMessageTailButtonPresenter"), r22);

label_0x0774d4: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell")) goto label_0x0775c8;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMReusableCommonCell"), @selector(layoutSubviews), &local_0x78);
    *((v29 - 0xd0) + 0x18) = r26;
    r27 = DYCallSDK(NSSelectorFromString, @"renderWithHolder:", DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(layoutSubviews));
    r28 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(instancesRespondToSelector:), r27);
    if (!r28) goto label_0x077578;
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMReusableCommonCell"), r27, &local_0x28);
    *(&local_0x58 + 0x18) = r29;
    r30 = __Block_object_dispose(&local_0x58, 8, DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell"), r27);
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMReusableCommonCell"), @selector(prepareForReuse), &local_0x0);
    *(&local_0x58 + 0x18) = r31;
    r32 = __Block_object_dispose(&local_0x58, 8, DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(prepareForReuse));
    r33 = __Block_object_dispose((v29 - 0xd0), 8, DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(prepareForReuse));
    r34 = __Block_object_dispose((v29 - 0x88), 8, DYCallSDK(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(prepareForReuse));

label_0x0775cc: ;
    return;
    goto label_0x0775f4;
    goto label_0x077618;
    goto label_0x077618;
    goto label_0x077618;
    goto label_0x077618;
    goto label_0x077618;
    goto label_0x077618;

label_0x0775f4: ;
    r35 = __Block_object_dispose(&local_0x58, 8);
    goto label_0x07761c;
    goto label_0x077618;
    goto label_0x077638;
    goto label_0x077638;
    goto label_0x077638;
    goto label_0x077638;
    goto label_0x077638;

label_0x077618: ;
    r36 = __Block_object_dispose((v29 - 0xd0), 8);
    goto label_0x07763c;
    goto label_0x077638;
    goto label_0x077638;
    goto label_0x077638;
    goto label_0x077638;
    goto label_0x077638;

label_0x077638: ;
    r37 = __Block_object_dispose((v29 - 0x88), 8);
    r38 = __Unwind_Resume(v0, 8);

label_0x077578: ;
label_0x0775c8: ;
label_0x07761c: ;
label_0x07763c: ;
    return;
}

// [0x077644..0x078d30]
+ (void)hookInputBarAndPurify {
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
    DYVal r177, r178, r179, r180, r181, r182;
    DYVal local_0x100, local_0x140, local_0x170, local_0x1a0, local_0x1d0, local_0x20, local_0x210, local_0x238, local_0x260, local_0x290, local_0x2c0, local_0x2f0;
    DYVal local_0x318, local_0x340, local_0x368, local_0x398, local_0x3c0, local_0x3f0, local_0x430, local_0x460, local_0x490, local_0x4c0, local_0x50, local_0x500;
    DYVal local_0x530, local_0x560, local_0x590, local_0x5c0, local_0x600, local_0x630, local_0x660, local_0x690, local_0x6b8, local_0x6e0, local_0x710, local_0x740;
    DYVal local_0x770, local_0x7a0, local_0x7d0, local_0x800, local_0x830, local_0x860, local_0x890, local_0x8d0, local_0x90, local_0x900, local_0x930, local_0x958;
    DYVal local_0x980, local_0x9a8, local_0x9d0, local_0x9f0, local_0xa10, local_0xa90, local_0xb10, local_0xb90, local_0xc0, local_0xc10, local_0xc90, local_0xd10;
    DYVal local_0xd90;
    DYVal stack_chk_guard, v10, v29, v8, w8;
    r1 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), @selector(isSubclassOfClass:), r1);
    if (!r2) goto label_0x077814;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMTextViewInternal"), @selector(setTextColor:), &local_0x9a8);
    *(&local_0x9f0 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMTextViewInternal"), @selector(setBackgroundColor:), &local_0x980);
    *(&local_0x9d0 + 0x18) = r4;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMTextViewInternal"), @selector(setTypingAttributes:), &local_0x958);
    g_data_0x871018 = r5;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMTextViewInternal"), @selector(setAttributedText:), &local_0x930);
    g_data_0x86b018 = r6;
    r7 = __Block_object_dispose(&local_0x9d0, 8, DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));
    r8 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));
    r9 = __Block_object_dispose((v29 - 0x90), 8, DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));
    r10 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));

label_0x077814: ;
    r11 = DYCallSDK(NSSelectorFromString, @"placeholder");
    r12 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), @selector(instancesRespondToSelector:), r11);
    if (!r12) goto label_0x07787c;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMTextViewInternal"), r11, &local_0x900);
    *(&local_0x9f0 + 0x18) = r13;
    r14 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"IESIMTextViewInternal"), r11);

label_0x07787c: ;
    r15 = DYCallSDK(NSSelectorFromString, @"textViewDidChange:");
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMGrowingTextView"), @selector(instancesRespondToSelector:), r15);
    if (!r16) goto label_0x0778f8;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMGrowingTextView"), r15, &local_0x8d0);
    *(&local_0x9f0 + 0x18) = r17;
    r18 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"IESIMGrowingTextView"), r15);

label_0x0778f8: ;
    r19 = DYMsg(@[@"textViewDidBeginEditing:", @"textViewDidEndEditing:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x890, &local_0xd90, 16);
    if (!r19) goto label_0x0779e0;

label_0x07794c: ;

label_0x077950: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x077960;
    r20 = DYCallSDK(objc_enumerationMutation, @[@"textViewDidBeginEditing:", @"textViewDidEndEditing:"]);

label_0x077960: ;
    r21 = DYCallSDK(NSSelectorFromString, v8[0]);
    r22 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMGrowingTextView"), @selector(instancesRespondToSelector:), r21);
    if (!r22) goto label_0x0779c4;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMGrowingTextView"), r21, &local_0x860);
    *(&local_0x9f0 + 0x18) = r23;
    r24 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"IESIMGrowingTextView"), r21);
    if ((0 + 1) < r19) goto label_0x077950;
    r25 = DYMsg(@[@"textViewDidBeginEditing:", @"textViewDidEndEditing:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x890, &local_0xd90, 16);
    if (r25) goto label_0x07794c;
    r26 = DYCallSDK(NSSelectorFromString, @"componentDidMounted:", 8, &local_0x890, &local_0xd90);
    if (!DYCallSDK(NSClassFromString, @"AWEIMInputBarBackgroundComponent")) goto label_0x077ac0;
    r27 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMInputBarBackgroundComponent"), @selector(instancesRespondToSelector:), r26);
    if (!r27) goto label_0x077a58;
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputBarBackgroundComponent"), r26, &local_0x830);
    *(&local_0x9f0 + 0x18) = r28;
    r29 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputBarBackgroundComponent"), r26);

label_0x077a58: ;
    r30 = DYCallSDK(NSSelectorFromString, @"p_updatePanelBackgroundView");
    r31 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMInputBarBackgroundComponent"), @selector(instancesRespondToSelector:), r30);
    if (!r31) goto label_0x077ac0;
    r32 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputBarBackgroundComponent"), r30, &local_0x800);
    *(&local_0x9f0 + 0x18) = r32;
    r33 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputBarBackgroundComponent"), r30);

label_0x077ac0: ;
    r34 = DYCallSDK(NSSelectorFromString, @"layoutRightButtons");
    r35 = DYMsg(DYCallSDK(NSClassFromString, @"IESIMInputLayoutComponent"), @selector(instancesRespondToSelector:), r34);
    if (!r35) goto label_0x077b38;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"IESIMInputLayoutComponent"), r34, &local_0x7d0);
    *(&local_0x9f0 + 0x18) = r36;
    r37 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"IESIMInputLayoutComponent"), r34);

label_0x077b38: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController")) goto label_0x0782d0;
    r38 = DYCallSDK(NSSelectorFromString, @"handleKeyboardHideNoti:");
    r39 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r38);
    if (!r39) goto label_0x077bb0;
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r38, &local_0x7a0);
    *(&local_0x9f0 + 0x18) = r40;
    r41 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r38);

label_0x077bb0: ;
    r42 = DYCallSDK(NSSelectorFromString, @"sendTextViewTextMessage:");
    r43 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r42);
    if (!r43) goto label_0x077c68;
    r44 = DYCallSDK(method_getNumberOfArguments, r43, r42);
    if (r44 != 3) goto label_0x077c68;
    r45 = DYCallSDK(method_getReturnType, r43, (v29 - 0x90), 8);
    r46 = DYCallSDK(method_getArgumentType, r43, 2, (v29 - 0xb0), 8);
    if (w8 != 0x76) goto label_0x077c68;
    if (w8 != 0x42) goto label_0x077c68;
    r47 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r42, &local_0x770);
    *(&local_0x9f0 + 0x18) = r47;
    r48 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r42);

label_0x077c68: ;
    r49 = DYCallSDK(NSSelectorFromString, @"emoticonView:didSelectEmoticon:");
    r50 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r49);
    if (!r50) goto label_0x077cd4;
    r51 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r49, &local_0x740);
    *(&local_0x9f0 + 0x18) = r51;
    r52 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r49);

label_0x077cd4: ;
    r53 = DYCallSDK(NSSelectorFromString, @"audioBtnClicked:");
    r54 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r53);
    if (!r54) goto label_0x077d3c;
    r55 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r53, &local_0x710);
    *(&local_0x9f0 + 0x18) = r55;
    r56 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r53);

label_0x077d3c: ;
    r57 = DYCallSDK(NSSelectorFromString, @"updateRightButtonsWithInputType:");
    r58 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r57);
    if (!r58) goto label_0x077da8;
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r57, &local_0x6e0);
    *(&local_0x9f0 + 0x18) = r59;
    r60 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r57);
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), @selector(viewDidAppear:), &local_0x6b8);
    *(&local_0x9f0 + 0x18) = r61;
    r62 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), @selector(viewDidLayoutSubviews), &local_0x690);
    g_data_0x85e018 = r62;
    r63 = DYCallSDK(NSSelectorFromString, @"pp_layoutSubviews", 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(viewDidLayoutSubviews));
    r64 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r63);
    if (!r64) goto label_0x077eb4;
    r65 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r63, &local_0x660);
    *((v29 - 0xb0) + 0x18) = r65;
    r66 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r63);

label_0x077eb4: ;
    r67 = DYCallSDK(NSSelectorFromString, @"pp_layoutSubviewsWithAnimated:context:");
    r68 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r67);
    if (!r68) goto label_0x077f14;
    r69 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r67, &local_0x630);
    *((v29 - 0xb0) + 0x18) = r69;
    r70 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r67);

label_0x077f14: ;
    r71 = DYCallSDK(NSSelectorFromString, @"p_layoutInputViewsAfterAdjustButtons");
    r72 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r71);
    if (!r72) goto label_0x077f6c;
    r73 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r71, &local_0x600);
    *((v29 - 0xb0) + 0x18) = r73;
    r74 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r71);

label_0x077f6c: ;
    r75 = DYMsg(@[@"growingTextViewDidChange:", @"growingTextViewDidChangeSelection:", @"setRightButtons:", @"p_layoutRightButtonsWith:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x5c0, &local_0xd10, 16);
    if (!r75) goto label_0x078044;

label_0x077fb8: ;

label_0x077fbc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x077fcc;
    r76 = DYCallSDK(objc_enumerationMutation, @[@"growingTextViewDidChange:", @"growingTextViewDidChangeSelection:", @"setRightButtons:", @"p_layoutRightButtonsWith:"]);

label_0x077fcc: ;
    r77 = DYCallSDK(NSSelectorFromString, v8[0]);
    r78 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r77);
    if (!(r78 & 1)) goto label_0x078028;
    r79 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r77, &local_0x590);
    g_data_0x73d690 = r79;
    r80 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r77);
    if ((0 + 1) < r75) goto label_0x077fbc;
    r81 = DYMsg(@[@"growingTextViewDidChange:", @"growingTextViewDidChangeSelection:", @"setRightButtons:", @"p_layoutRightButtonsWith:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x5c0, &local_0xd10, 16);
    if (r81) goto label_0x077fb8;

label_0x078044: ;
    r82 = DYCallSDK(NSSelectorFromString, @"p_showSendButton:");
    r83 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r82);
    if (!r83) goto label_0x078098;
    r84 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r82, &local_0x560);
    *((v29 - 0xb0) + 0x18) = r84;
    r85 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r82);

label_0x078098: ;
    r86 = DYCallSDK(NSSelectorFromString, @"p_createSendBtnAttachmentView");
    r87 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r86);
    if (!r87) goto label_0x0780f8;
    r88 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r86, &local_0x530);
    *((v29 - 0xb0) + 0x18) = r88;
    r89 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r86);

label_0x0780f8: ;
    r90 = DYCallSDK(NSSelectorFromString, @"setRecorderAnimationing:");
    r91 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r90);
    if (!r91) goto label_0x07814c;
    r92 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r90, &local_0x500);
    *((v29 - 0xb0) + 0x18) = r92;
    r93 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r90);

label_0x07814c: ;
    r94 = DYMsg(@[@"updateSendBtnIcon", @"updateSendBtnEnableState", @"cancelRecord"], @selector(countByEnumeratingWithState:objects:count:), &local_0x4c0, &local_0xc90, 16);
    if (!r94) goto label_0x07821c;

label_0x078190: ;

label_0x078194: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0781a4;
    r95 = DYCallSDK(objc_enumerationMutation, @[@"updateSendBtnIcon", @"updateSendBtnEnableState", @"cancelRecord"]);

label_0x0781a4: ;
    r96 = DYCallSDK(NSSelectorFromString, v8[0]);
    r97 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r96);
    if (!(r97 & 1)) goto label_0x078200;
    r98 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r96, &local_0x490);
    g_data_0x745468 = r98;
    r99 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r96);
    if ((0 + 1) < r94) goto label_0x078194;
    r100 = DYMsg(@[@"updateSendBtnIcon", @"updateSendBtnEnableState", @"cancelRecord"], @selector(countByEnumeratingWithState:objects:count:), &local_0x4c0, &local_0xc90, 16);
    if (r100) goto label_0x078190;

label_0x07821c: ;
    r101 = DYCallSDK(NSSelectorFromString, @"emoticonBtnClicked:");
    r102 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r101);
    if (!r102) goto label_0x07826c;
    r103 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r101, &local_0x460);
    *((v29 - 0xb0) + 0x18) = r103;
    r104 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r101);

label_0x07826c: ;
    r105 = DYCallSDK(NSSelectorFromString, @"updateCurrentInputType:");
    r106 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(instancesRespondToSelector:), r105);
    if (!r106) goto label_0x0782c4;
    r107 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMDNewInputViewController"), r105, &local_0x430);
    *((v29 - 0xb0) + 0x18) = r107;
    r108 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMDNewInputViewController"), r105);

label_0x0782c4: ;
    r109 = __Block_object_dispose((v29 - 0x90), 8);
    r110 = __Block_object_dispose(&local_0x9f0, 8);

label_0x0782d0: ;
    r111 = DYMsg(@[@"cancelRecord", @"p_endLongGesture", @"dismissRecorderAnimation", @"refreshColor"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3f0, &local_0xc10, 16);
    if (!r111) goto label_0x0783d0;

label_0x078334: ;

label_0x078338: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x078348;
    r112 = DYCallSDK(objc_enumerationMutation, @[@"cancelRecord", @"p_endLongGesture", @"dismissRecorderAnimation", @"refreshColor"]);

label_0x078348: ;
    r113 = DYCallSDK(NSSelectorFromString, v8[0]);
    r114 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMOptimizeAudioInputTouchView"), @selector(instancesRespondToSelector:), r113);
    if (!r114) goto label_0x0783b4;
    r115 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMOptimizeAudioInputTouchView"), r113, &local_0x3c0);
    *(&local_0x9f0 + 0x18) = r115;
    r116 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMOptimizeAudioInputTouchView"), r113);
    if ((0 + 1) < r111) goto label_0x078338;
    r117 = DYMsg(@[@"cancelRecord", @"p_endLongGesture", @"dismissRecorderAnimation", @"refreshColor"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3f0, &local_0xc10, 16);
    if (r117) goto label_0x078334;
    if (!DYCallSDK(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton")) goto label_0x078448;
    r118 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputVCUnhighlightedBadgeButton"), @selector(didMoveToSuperview), &local_0x398);
    *(&local_0x9f0 + 0x18) = r118;
    r119 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"), @selector(didMoveToSuperview));

label_0x078448: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMInputVCBadgeButton")) goto label_0x0785e0;
    r120 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputVCBadgeButton"), @selector(pointInside:withEvent:), &local_0x368);
    *(&local_0x9f0 + 0x18) = r120;
    r121 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputVCBadgeButton"), @selector(layoutSubviews), &local_0x340);
    g_data_0x866018 = r121;
    r122 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputVCBadgeButton"), @selector(setCenter:), &local_0x318);
    g_data_0x86c018 = r122;
    r123 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputVCBadgeButton"), @selector(setFrame:), &local_0x2f0);
    *(&local_0x9d0 + 0x18) = r123;
    r124 = __Block_object_dispose(&local_0x9d0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));
    r125 = __Block_object_dispose((v29 - 0xb0), 8, DYCallSDK(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));
    r126 = __Block_object_dispose((v29 - 0x90), 8, DYCallSDK(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));
    r127 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));

label_0x0785e0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent")) goto label_0x0786c4;
    r128 = DYCallSDK(NSSelectorFromString, @"showPushGuideBannerViewWithCompletion");
    r129 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent"), @selector(instancesRespondToSelector:), r128);
    if (!r129) goto label_0x07865c;
    r130 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListGovernedPushGuideBannerComponent"), r128, &local_0x2c0);
    *(&local_0x9f0 + 0x18) = r130;
    r131 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent"), r128);

label_0x07865c: ;
    r132 = DYCallSDK(NSSelectorFromString, @"p_tryPublishPushGuideFloatingViewModel:");
    r133 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent"), @selector(instancesRespondToSelector:), r132);
    if (!r133) goto label_0x0786c4;
    r134 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListGovernedPushGuideBannerComponent"), r132, &local_0x290);
    *(&local_0x9f0 + 0x18) = r134;
    r135 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent"), r132);

label_0x0786c4: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageListPushGuideBannerComponent")) goto label_0x078740;
    r136 = DYCallSDK(NSSelectorFromString, @"showPushGuideBannerViewWithCompletion:");
    r137 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMMessageListPushGuideBannerComponent"), @selector(instancesRespondToSelector:), r136);
    if (!r137) goto label_0x078740;
    r138 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMMessageListPushGuideBannerComponent"), r136, &local_0x260);
    *(&local_0x9f0 + 0x18) = r138;
    r139 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMMessageListPushGuideBannerComponent"), r136);

label_0x078740: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMPushGuideBannerView")) goto label_0x078800;
    r140 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMPushGuideBannerView"), @selector(didMoveToSuperview), &local_0x238);
    *(&local_0x9f0 + 0x18) = r140;
    r141 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMPushGuideBannerView"), @selector(setFrame:), &local_0x210);
    *((v29 - 0x90) + 0x18) = r141;
    r142 = __Block_object_dispose((v29 - 0x90), 8, DYCallSDK(NSClassFromString, @"AWEIMPushGuideBannerView"), @selector(setFrame:));
    r143 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMPushGuideBannerView"), @selector(setFrame:));
    r144 = DYMsg(@[@"AWEIMCloseFriendChatPushGuideComponent", @"AWEIMConsecutiveChatPushGuideComponent"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0xb90, 16);
    if (!r144) goto label_0x0788f0;

label_0x07884c: ;

label_0x078850: ;
    if ((*DYVal(v8)) == (*(v29 - 0x90))) goto label_0x078860;
    r145 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMCloseFriendChatPushGuideComponent", @"AWEIMConsecutiveChatPushGuideComponent"]);

label_0x078860: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0788d4;
    r146 = DYCallSDK(NSSelectorFromString, @"p_canShowPopupView");
    r147 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), @selector(instancesRespondToSelector:), r146);
    if (!r147) goto label_0x0788d4;
    r148 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), r146, &local_0x1a0);
    *(&local_0x9f0 + 0x18) = r148;
    r149 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, v8[0]), r146);
    if ((0 + 1) < r144) goto label_0x078850;
    r150 = DYMsg(@[@"AWEIMCloseFriendChatPushGuideComponent", @"AWEIMConsecutiveChatPushGuideComponent"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0xb90, 16);
    if (r150) goto label_0x07884c;

label_0x0788f0: ;
    r151 = DYCallSDK(NSSelectorFromString, @"p_layoutActionBarShowAnimated:");
    r152 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMInputActionBarInteractor"), @selector(instancesRespondToSelector:), r151);
    if (!r152) goto label_0x078960;
    r153 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputActionBarInteractor"), r151, &local_0x170);
    *(&local_0x9f0 + 0x18) = r153;
    r154 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputActionBarInteractor"), r151);

label_0x078960: ;
    r155 = DYCallSDK(NSSelectorFromString, @"getCurrentShownActionBarHeight");
    r156 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMInputActionBarInteractor"), @selector(instancesRespondToSelector:), r155);
    if (!r156) goto label_0x0789c4;
    r157 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputActionBarInteractor"), r155, &local_0x140);
    *(&local_0x9f0 + 0x18) = r157;
    r158 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputActionBarInteractor"), r155);
    r159 = DYMsg(@[@"AWEIMInputActionBarEntryView", @"AWEIMInputActionBarFansGroupEntryView", @"AWEIMInputActionBarBigCardEntryView", @"AWEIMInputActionBarStrangerBoxConversationEntryView", @"AWEIMInputActionBarFAQView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0xb10, 16);
    if (!r159) goto label_0x078b34;

label_0x078a14: ;

label_0x078a18: ;
    if ((*DYVal(v8)) == (*DYVal(r159))) goto label_0x078a38;
    r160 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMInputActionBarEntryView", @"AWEIMInputActionBarFansGroupEntryView", @"AWEIMInputActionBarBigCardEntryView", @"AWEIMInputActionBarStrangerBoxConversationEntryView", @"AWEIMInputActionBarFAQView"]);

label_0x078a38: ;
    r161 = DYMsg(objc_getClass("UIView"), @selector(class));
    r162 = DYMsg(DYCallSDK(NSClassFromString, v8[v10]), @selector(isSubclassOfClass:), r161);
    if (!r162) goto label_0x078b08;
    r163 = DYMsg(@[@"didMoveToWindow", @"layoutSubviews", @"reloadActionBar"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0xa90, 16);
    if (!r163) goto label_0x078b08;

label_0x078a7c: ;

label_0x078a80: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x078a90;
    r164 = DYCallSDK(objc_enumerationMutation, @[@"didMoveToWindow", @"layoutSubviews", @"reloadActionBar"]);

label_0x078a90: ;
    r165 = DYCallSDK(NSSelectorFromString, v8[0]);
    r166 = DYMsg(DYCallSDK(NSClassFromString, v8[v10]), @selector(instancesRespondToSelector:), r165);
    if (!r166) goto label_0x078aec;
    r167 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[v10]), r165, &local_0x90);
    *(&local_0x9f0 + 0x18) = r167;
    r168 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, v8[v10]), r165);
    if ((0 + 1) < r163) goto label_0x078a80;
    r169 = DYMsg(@[@"didMoveToWindow", @"layoutSubviews", @"reloadActionBar"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0xa90, 16);
    if (r169) goto label_0x078a7c;

label_0x078b08: ;
    if ((v10 + 1) < v8) goto label_0x078a18;
    r170 = DYMsg(@[@"AWEIMInputActionBarEntryView", @"AWEIMInputActionBarFansGroupEntryView", @"AWEIMInputActionBarBigCardEntryView", @"AWEIMInputActionBarStrangerBoxConversationEntryView", @"AWEIMInputActionBarFAQView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0xb10, 16);
    if (r170) goto label_0x078a14;
    if (!DYCallSDK(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell")) goto label_0x078c08;
    r171 = DYMsg(@[@"layoutSubviews", @"didMoveToWindow"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa10, 16);
    if (!r171) goto label_0x078c08;

label_0x078b88: ;
    if ((*DYVal(v8)) == (*DYVal(r170))) goto label_0x078b98;
    r172 = DYCallSDK(objc_enumerationMutation, @[@"layoutSubviews", @"didMoveToWindow"]);

label_0x078b98: ;
    r173 = DYCallSDK(NSSelectorFromString, v8[0]);
    r174 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell"), @selector(instancesRespondToSelector:), r173);
    if (!(r174 & 1)) goto label_0x078bec;
    r175 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMInputActionBarEntryItemCollectionViewCell"), r173, &local_0x20);
    *(&local_0x9f0 + 0x18) = r175;
    r176 = __Block_object_dispose(&local_0x9f0, 8, DYCallSDK(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell"), r173);
    if ((0 + 1) < r171) goto label_0x078b8c;
    r177 = DYMsg(@[@"layoutSubviews", @"didMoveToWindow"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa10, 16);
    if (r177) goto label_0x078b88;
    if (stack_chk_guard != &local_0x9f0) goto label_0x078c1c;
    return;

label_0x078c1c: ;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078cf4;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d0c;
    goto label_0x078d1c;
    goto label_0x078cc8;
    goto label_0x078cf4;
    goto label_0x078d0c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d1c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d0c;

label_0x078cc8: ;
    r178 = __Block_object_dispose(&local_0x9d0, 8);
    goto label_0x078cf8;
    goto label_0x078d0c;
    goto label_0x078d0c;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d0c;
    goto label_0x078cf4;
    goto label_0x078d0c;

label_0x078cf4: ;
    r179 = __Block_object_dispose((v29 - 0xb0), 8);
    goto label_0x078d10;
    goto label_0x078d1c;
    goto label_0x078d1c;
    goto label_0x078d0c;

label_0x078d0c: ;

label_0x078d10: ;
    r180 = __Block_object_dispose((v29 - 0x90), 8);
    goto label_0x078d20;

label_0x078d1c: ;
    r181 = __Block_object_dispose(&local_0x9f0, 8);
    goto label_0x078d2c;
    r182 = __Unwind_Resume(r181, 8);

label_0x0779c4: ;
label_0x0779e0: ;
label_0x077da8: ;
label_0x078028: ;
label_0x078200: ;
label_0x0783b4: ;
label_0x0783d0: ;
label_0x078800: ;
label_0x0788d4: ;
label_0x0789c4: ;
label_0x078aec: ;
label_0x078b34: ;
label_0x078b8c: ;
label_0x078bec: ;
label_0x078c08: ;
label_0x078cf8: ;
label_0x078d20: ;
label_0x078d2c: ;
    return;
}

@end
