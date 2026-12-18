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
    r1 = [(id)*(arg0 + 0x28) polishMessageCell:*(arg0 + 0x20)];
    return *(arg0 + 0x28);

label_0x075528: ;
    return v0;
}

// [0x075530..0x0755b4] // Refs: UIView
DYVal hook_or_fn_0x075530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x20) setTelegramHeightRefreshScheduled:0];
    if (!*(arg0 + 0x28)) goto label_0x0755a8;
    r2 = [(id)*(arg0 + 0x28) window];
    if (!r2) goto label_0x0755a8;
    r3 = [UIView performWithoutAnimation:&local_0x8];

label_0x0755a8: ;
    return *(arg0 + 0x28);
}

// [0x0755b4..0x0755d8]
DYVal hook_or_fn_0x0755b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] beginUpdates];
    return [arg0[0x20] endUpdates];
}

// [0x0755d8..0x075680] // Refs: TKKSConfig
DYVal hook_or_fn_0x0755d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v29;
    r1 = [TKKSConfig shared];
    if (!arg0) goto label_0x075670;
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x075670;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a2a0, arg2, arg3);
    if (r3) goto label_0x075670;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a2a0, kCFBooleanTrue, 1);
    *(v29 - 0x28) = /* weak */ arg0;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, kCFBooleanTrue, 1);
    return arg0;

label_0x075670: ;
    return (DYVal)DYVal();
}

// [0x075680..0x075704]
DYVal hook_or_fn_0x075680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x0756f8;
    r1 = [(id)*(arg0 + 0x28) viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x0756e8;
    r3 = [arg0[0x20] chatGlassEnabled];
    if (!r3) goto label_0x0756ec;
    r4 = hook_or_fn_0x075704(*(arg0 + 0x28), arg1, arg2, arg3);
    r5 = [(id)r4 polishInputBar];

label_0x0756ec: ;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x28), g_data_0x88a2a0, 0, 1);

label_0x0756f8: ;
    return *(arg0 + 0x28);

label_0x0756e8: ;
    return (DYVal)DYVal();
}

// [0x075704..0x075790]
DYVal hook_or_fn_0x075704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x075790(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 viewIfLoaded];
    if (!r1) goto label_0x07575c;
    r3 = [(id)r1 setInputVC:arg0];
    return r1;

label_0x07575c: ;
    r4 = [(id)r2 window];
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
    if (0 hi 4) goto label_0x075804;
    if (!arg0) goto label_0x075804;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a290);
    if (r1) goto label_0x075800;
    r2 = [(id)arg0 parentViewController];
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
    if (0 hi 23) goto label_0x075890;
    if (!arg0) goto label_0x075890;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x075870;
    r3 = hook_or_fn_0x075790(arg0, r1);
    if (r3) goto label_0x075900;

label_0x075870: ;
    r4 = [(id)arg0 nextResponder];
    goto label_0x075844;

label_0x075890: ;
    r5 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"currentContext"]];
    if (!r5) goto label_0x0759a0;
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"hostViewController", @"hostVC", @"viewController"]];
    r7 = [UIViewController class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, r5, @[@"hostViewController", @"hostVC", @"viewController"]);
    if (!(r8 & 1)) goto label_0x075908;
    r9 = hook_or_fn_0x075790(r6, r7, r5, @[@"hostViewController", @"hostVC", @"viewController"]);
    if (!r9) goto label_0x075908;
    goto label_0x075b24;

label_0x075900: ;
    goto label_0x075b2c;

label_0x075908: ;
    r10 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"parentContext"]];
    r11 = [TKKSRuntime safeObjectFrom:r10 selectors:@[@"hostViewController", @"hostVC"]];
    r12 = [UIViewController class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, r10, @[@"hostViewController", @"hostVC"]);
    if (!(r13 & 1)) goto label_0x075984;
    r14 = hook_or_fn_0x075790(r11, r12, r10, @[@"hostViewController", @"hostVC"]);
    if (!r14) goto label_0x07597c;
    goto label_0x075988;

label_0x075984: ;
    if (!1) goto label_0x075b28;

label_0x0759a0: ;
    if (!g_data_0x88b948) goto label_0x075adc;
    r15 = [(id)g_data_0x88b948 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r15) goto label_0x075af4;

label_0x0759cc: ;
    if ((*v8) == g_data_0x88b000) goto label_0x0759dc;
    r16 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88b948);

label_0x0759dc: ;
    r17 = [v8[0] baseVC];
    if (!r17) goto label_0x075ac0;
    r18 = [(id)r17 isViewLoaded];
    if (!r18) goto label_0x075ac0;
    r19 = [(id)arg0 window];
    if (!r19) goto label_0x075ab4;
    r20 = [(id)r17 view];
    r21 = [(id)r20 window];
    r22 = [(id)arg0 window];
    if (r21 == r22) goto label_0x075a68;
    goto label_0x075ab4;

label_0x075a68: ;
    r23 = [(id)r17 view];
    r24 = [(id)arg0 isDescendantOfView:r23];
    if ((r24 & 1)) goto label_0x075ae4;
    if ((0 + 1) < r15) goto label_0x0759d0;
    r25 = [(id)r22 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r25) goto label_0x0759cc;
    goto label_0x075af8;

label_0x075adc: ;
    goto label_0x075b28;
    goto label_0x075b20;

label_0x075af4: ;
    r26 = [(id)arg0 window];
    if (r26) goto label_0x075b48;
    if (!0) goto label_0x075b48;

label_0x075b20: ;
    if ((*stack_chk_guard) != v8) goto label_0x075b58;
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
    r1 = [arg0[0x20] contentOffset];
    return [arg0[0x20] setContentOffset:0 animated:arg3];
}

// [0x078d30..0x078e60]
DYVal hook_or_fn_0x078d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = hook_or_fn_0x0752b0(arg1, arg1, arg2, v30);
    if (!r1) goto label_0x078e3c;
    r2 = [(id)r1 ink];
    r3 = [(id)arg2 isEqual:r2];
    if ((r3 & 1)) goto label_0x078d8c;
    r4 = [(id)r1 setNativeText:arg2];

label_0x078d8c: ;
    r5 = [(id)arg1 markedTextRange];
    if (!r5) goto label_0x078db0;
    r6 = [(id)r1 setNeedsInk:1];
    goto label_0x078e4c;
    r7 = [(id)arg1 hasText];
    r8 = [(id)arg1 textColor];
    r9 = [(id)r1 ink];
    r10 = [(id)r8 isEqual:r9];
    if (!r7) goto label_0x078e20;
    if ((r10 & 1)) goto label_0x078e4c;
    r11 = [(id)r1 setNeedsInk:1];
    r12 = [(id)r1 ink];
    r13 = [(id)r1 light];
    r14 = hook_or_fn_0x071e14(arg1, r12, r13);
    goto label_0x078e4c;

label_0x078e20: ;
    if ((r10 & 1)) goto label_0x078e4c;
    r15 = [(id)r1 ink];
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
    r2 = [(id)r1 setNativeBackground:arg2];
    r3 = [(id)arg1 backgroundColor];
    r4 = [UIColor clearColor];
    r5 = [(id)r3 isEqual:r4];
    if ((r5 & 1)) goto label_0x078efc;
    r6 = [UIColor clearColor];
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
    r2 = [(id)arg1 traitCollection];
    r3 = hook_or_fn_0x072550(arg2, r2, arg2, v30);
    if (!r3) goto label_0x078fd0;
    r4 = [(id)arg2 objectForKeyedSubscript:(*NSForegroundColorAttributeName)];
    r5 = [(id)r1 ink];
    r6 = [(id)r4 isEqual:r5];
    if ((r6 & 1)) goto label_0x078fa0;
    r7 = [(id)r1 setNativeTyping:r4];

label_0x078fa0: ;
    r8 = [(id)r1 ink];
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
    r2 = [(id)arg2 length];
    if (!r2) goto label_0x0790e8;
    r3 = [(id)arg1 markedTextRange];
    if (r3) goto label_0x0790e8;
    r4 = [(id)arg2 length];
    r5 = [(id)arg2 enumerateAttributesInRange:0 options:r4 usingBlock:0];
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
    r2 = [(id)r1 componentsSeparatedByCharactersInSet:g_data_0x88cfb0];
    r3 = [(id)r2 componentsJoinedByString:@""];
    r4 = [(id)r3 isEqualToString:@"发消息"];
    if (!(r4 & 1)) goto label_0x07919c;
    goto label_0x0791b0;

label_0x07919c: ;
    r5 = [(id)r3 isEqualToString:@"发消息或按住说话"];
    if (!(r5 & 1)) goto label_0x079254;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 chatGlassEnabled];
    if (!r7) goto label_0x07924c;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1e8, @"发消息或按住说话");
    if (!r8) goto label_0x07920c;

label_0x0791f4: ;
    if (g_data_0x88cf88 != -1) goto label_0x0792ec;
    goto label_0x07925c;

label_0x07920c: ;
    r9 = [(id)arg1 window];
    if (!r9) goto label_0x07924c;
    r10 = hook_or_fn_0x075818(arg1);
    if (!r10) goto label_0x079248;
    r11 = [(id)r10 isMultiselectMode];
    if (!(r11 & 1)) goto label_0x079270;
    return r1;

label_0x079270: ;
    r12 = [(id)r10 resolvedInputVC];
    r13 = [TKKSRuntime safeObjectFrom:r12 selectors:@[@"textView"]];
    r14 = hook_or_fn_0x07132c(r13, r12, @[@"textView"]);
    if (arg1 == r14) goto label_0x0791f4;
    goto label_0x079254;

label_0x0792d4: ;
    r15 = DY_SDK_CALL(dispatch_once, 0x88cfb8, __global_block_0x07b538);
    goto label_0x079150;

label_0x0792ec: ;
    r16 = DY_SDK_CALL(dispatch_once, 0x88cf88, __global_block_0x07b520);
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
    r3 = [(id)arg2 markedTextRange];
    r4 = [(id)arg2 hasText];
    r5 = [(id)r2 hadText];
    r6 = [(id)r2 composing];
    if (r4 != r5) goto label_0x079388;
    if (!v8[0x8][0x18]) goto label_0x0793bc;

label_0x079388: ;
    r7 = [(id)r2 setHadText:r4];
    r8 = [(id)r2 setComposing:(r3 != 0)];
    r9 = [(id)r2 inputController];
    r10 = hook_or_fn_0x0755d8(r9, (r3 != 0));

label_0x0793bc: ;
    if (!r3) goto label_0x0793e4;
    r11 = [(id)r2 setNeedsInk:1];
    goto label_0x0793d4;

label_0x0793d0: ;
    return arg2;

label_0x0793e4: ;
    r12 = [(id)v0 needsInk];
    if (!r12) goto label_0x0793d4;
    r13 = [0 ink];
    r14 = [0 light];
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
    r1 = [(id)arg1 window];
    if (!r1) goto label_0x0794e0;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if (!r3) goto label_0x0794e0;
    r4 = hook_or_fn_0x075818(arg1);
    r5 = [(id)r4 resolvedInputVC];
    r6 = [(id)r5 viewIfLoaded];
    if (!r6) goto label_0x0794dc;
    r7 = [(id)r5 viewIfLoaded];
    r8 = [(id)arg1 isDescendantOfView:r7];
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
    r2 = [(id)r1 setInputBgComponent:arg1];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 chatGlassEnabled];
    if (!r4) goto label_0x07955c;
    r5 = [(id)r1 polishInputBar];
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
    r2 = [(id)r1 setInputBgComponent:arg1];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 chatGlassEnabled];
    if (!r4) goto label_0x0795d0;
    r5 = [(id)r1 polishInputBar];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079720;
    r3 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"inputBarElementContainer", @"inputBarContainer"]];
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg1, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if (!(r5 & 1)) goto label_0x07971c;
    r6 = [(id)r3 window];
    if (!r6) goto label_0x07971c;
    r7 = hook_or_fn_0x075818(r3, r4, arg1, @[@"inputBarElementContainer", @"inputBarContainer"]);
    r8 = [(id)r7 resolvedInputVC];
    r9 = [(id)r8 viewIfLoaded];
    if (!r9) goto label_0x079714;
    r10 = [(id)r8 viewIfLoaded];
    r11 = [(id)r3 isDescendantOfView:r10];
    if (!r11) goto label_0x079714;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, r8, g_data_0x88b1b8, r10, @[@"inputBarElementContainer", @"inputBarContainer"]);
    if (!r12) goto label_0x0796fc;
    r13 = [(id)r12 buttonLayout];
    if (r13 == arg1) goto label_0x0796fc;
    r14 = [(id)r12 setButtonLayout:arg1];

label_0x0796fc: ;
    r15 = [(id)r7 polishingInputBar];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079778;
    r3 = hook_or_fn_0x075704(arg1, arg1, arg2, arg3);
    goto label_0x07977c;

label_0x079778: ;
    r4 = [0 beginKeyboardHide:arg2];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x0797f8;
    r3 = hook_or_fn_0x075704(arg1, arg1, arg2, arg3);
    r4 = [(id)r3 trackOutgoingTail];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079868;
    r3 = hook_or_fn_0x075704(arg1, arg1, arg2, arg3);
    r4 = [(id)r3 trackOutgoingTail];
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
    r1 = [TKKSRuntime safeIntegerFrom:arg1 selectors:@[@"currentInputType"] defaultValue:-1];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88a298, 0, 1);
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 chatGlassEnabled];
    if (!r4) goto label_0x0799ec;
    r5 = [(id)r3 chatInputBarStyle];
    if (r5 != 1) goto label_0x0799ec;
    r6 = hook_or_fn_0x075704(arg1, g_data_0x88a298, 0, 1);
    r7 = [(id)r6 resolvedTableView];
    r8 = [(id)r6 baseVC];
    r9 = [(id)r8 viewIfLoaded];
    r10 = [(id)arg1 viewIfLoaded];
    r11 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"textView"]];
    r12 = [(id)r6 isMultiselectMode];
    if (!(r12 & 1)) goto label_0x0799f4;
    goto label_0x079aa0;

label_0x0799ec: ;
    goto label_0x079ac0;

label_0x0799f4: ;
    r13 = [(id)r9 window];
    if (!r13) goto label_0x079a9c;
    r14 = [0 window];
    r15 = [(id)r9 window];
    if (r14 != r15) goto label_0x079a78;
    r16 = [(id)r7 isTracking];
    if ((r16 & 1)) goto label_0x079a78;
    r17 = [(id)r16 isDescendantOfView:v2];
    if (!r17) goto label_0x079a78;
    r18 = [TKKSRuntime safeBoolFrom:arg1 selectors:@[@"keyboardShowing"] defaultValue:0];
    if (!(r18 & 1)) goto label_0x079b98;

label_0x079a90: ;

label_0x079a94: ;
    goto label_0x079aac;

label_0x079a9c: ;

label_0x079aa8: ;
    if (!0) goto label_0x079b74;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a298);
    *&local_0xb0 = /* weak */ arg1;
    r20 = [CATransaction begin];
    r21 = [CATransaction setCompletionBlock:&local_0x30];
    return (&local_0x68[0x10])(&local_0x68, &local_0xb0, &local_0x30);
    r22 = [CATransaction commit];
    r23 = DY_SDK_CALL(dispatch_async, dispatch_main_q, 0, &local_0x30);
    goto label_0x079b78;
    return (&local_0x68[0x10])(&local_0x68, 0, &local_0x30);
    return arg1;

label_0x079b98: ;
    r24 = hook_or_fn_0x07132c(0x88a000);
    r25 = [(id)r24 isFirstResponder];
    if (!(r25 & 1)) goto label_0x079bdc;
    goto label_0x079aa8;

label_0x079bdc: ;
    r26 = [(id)r10 bounds];
    r27 = [(id)r10 convertRect:r9 toView:v3];
    r28 = DY_SDK_CALL(CGRectIsEmpty, r27, r9);
    if (!(r28 & 1)) goto label_0x079c08;
    goto label_0x079aac;

label_0x079c08: ;
    r29 = hook_or_fn_0x072d64(r7, r9);
    if (!r29) goto label_0x079ce0;
    r30 = [[NSObject alloc] init];
    r31 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88a298, r30, 1);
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079d54;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = [(id)r3 polishInputBar];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079df8;
    r3 = hook_or_fn_0x075704(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r4 = [(id)r3 polishInputBar];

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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079e58;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = [(id)r3 polishInputBar];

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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079ecc;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = [(id)r3 polishInputBar];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x079f30;
    r3 = hook_or_fn_0x075704(arg1, arg0[0x28], arg2, arg3);
    r4 = [(id)r3 polishInputBar];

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
    r1 = [NSNumber numberWithBool:arg2];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88b1f0, r1, 1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x079fb4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, 1);

label_0x079fb4: ;
    r3 = [(id)arg1 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x07a014;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 chatGlassEnabled];
    if (!r6) goto label_0x07a018;
    r7 = hook_or_fn_0x075704(arg1);
    r8 = [(id)r7 polishInputBar];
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
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x07a0b4;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1f8);
    if (r4) goto label_0x07a0a8;
    r5 = [NSHashTable weakObjectsHashTable];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88b1f8, r5, 1);
    r7 = [(id)r5 addObject:0];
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
    r1 = [(id)arg1 viewIfLoaded];
    r2 = [(id)r1 window];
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
    r1 = [TKKSRuntime safeIntegerFrom:arg1 selectors:@[@"currentInputType"] defaultValue:-1];
    if (arg2 == 2) goto label_0x07a274;
    if (!(arg2 == 3)) goto label_0x07a268;
    r2 = hook_or_fn_0x075704(arg1, arg1, arg1, @[@"currentInputType"]);
    r3 = [(id)r2 setDidLogDockPair:0];
    r4 = hook_or_fn_0x07ad34(arg1, &local_0x0, 0, @[@"currentInputType"]);
    goto label_0x07a278;
    return (&local_0x0[0x10])(&local_0x0, &local_0x0, 0, @[@"currentInputType"]);
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 chatGlassEnabled];
    if (!r6) goto label_0x07a2b8;
    r7 = hook_or_fn_0x075704(arg1, &local_0x0, 0, @[@"currentInputType"]);
    r8 = [(id)r7 polishInputBar];
    r9 = [(id)r7 layoutOverlays];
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
    r1 = [(id)arg1 window];
    if (!r1) goto label_0x07a3ec;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if (!r3) goto label_0x07a3ec;
    r4 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"inputVC"]];
    r5 = [UIViewController class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg1, @[@"inputVC"]);
    if ((r6 & 1)) goto label_0x07a380;
    r7 = hook_or_fn_0x075818(arg1, r5, arg1, @[@"inputVC"]);
    r8 = [(id)r7 resolvedInputVC];

label_0x07a380: ;
    r9 = [(id)r8 viewIfLoaded];
    if (!r9) goto label_0x07a3e8;
    r10 = [(id)r8 viewIfLoaded];
    r11 = [(id)arg1 isDescendantOfView:r10];
    if (!r11) goto label_0x07a3e0;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, r8, g_data_0x88b1b8, r10);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a268, v30, arg3);
    r2 = [(id)r1 inputController];
    if (!r2) goto label_0x07a4ec;
    r3 = [(id)r2 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x07a4e8;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 chatGlassEnabled];
    if (!r6) goto label_0x07a4ec;
    r7 = [(id)arg1 superview];
    if (!r7) goto label_0x07a4dc;
    r8 = [(id)r2 viewIfLoaded];
    r9 = [(id)arg1 isDescendantOfView:r8];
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88a270);
    if (!r2) goto label_0x07a618;
    r3 = [(id)r2 isHidden];
    if ((r3 & 1)) goto label_0x07a618;
    r4 = [(id)arg1 isEnabled];
    if (!r4) goto label_0x07a618;
    r5 = [(id)arg1 window];
    if (!r5) goto label_0x07a61c;
    r6 = [(id)arg1 window];
    r7 = [(id)r2 window];
    if (r6 != r7) goto label_0x07a618;
    r8 = [(id)arg1 convertPoint:r2 toView:v3];
    r9 = [(id)r2 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, g_data_0x88a270, r2);
    r11 = [(id)r2 bounds];
    r12 = DY_SDK_CALL(CGRectGetMidX, r11, g_data_0x88a270, r2);
    r13 = [(id)r2 bounds];
    r14 = DY_SDK_CALL(CGRectGetMidY, r13, g_data_0x88a270, r2);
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1a0);
    r3 = [(id)r2 realignDockTools];
    return arg1;
}

// [0x07a684..0x07a6d8]
DYVal hook_or_fn_0x07a684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a6b4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, @selector(setCenter:), arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1a0, arg2, arg3);
    r3 = [(id)r2 realignDockTools];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1a8, v30, arg3);
    if (!r1) goto label_0x07a730;
    if (!arg1) goto label_0x07a720;
    r2 = [(id)arg1 transform];
    goto label_0x07a724;
    r3 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x30, g_data_0x88b1a8, v30, arg3);
    if (!(r3 & 1)) goto label_0x07a770;
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a74c;
    r4 = (arg0[0x20][0x8][0x18])(arg1, @selector(setFrame:), v30, arg3);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1a0, v30, arg3);
    r6 = [(id)r5 realignDockTools];
    return arg1;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b1a0, v30, arg3);
    r8 = [(id)r7 realigningTools];
    r9 = [(id)r7 setRealigningTools:1];
    if (!arg1) goto label_0x07a7a0;
    r10 = [(id)arg1 transform];
    goto label_0x07a7a4;
    r11 = [(id)arg1 setTransform:&local_0x0];
    r12 = [(id)arg1 frame];
    if (!arg0[0x20][0x8][0x18]) goto label_0x07a7d0;
    r13 = (arg0[0x20][0x8][0x18])(arg1, @selector(setFrame:), &local_0x0, arg3);
    r14 = [(id)arg1 frame];
    r15 = DY_SDK_CALL(CGRectEqualToRect, r14, @selector(setFrame:), &local_0x0, arg3);
    r16 = [(id)arg1 setTransform:&local_0x0];
    r17 = [(id)r7 setRealigningTools:r8];
    r18 = [(id)r7 realignDockTools];
    if ((r15 & 1)) goto label_0x07a760;
    r19 = [(id)arg1 window];
    if (!r19) goto label_0x07a760;
    r20 = [TKKSConfig shared];
    r21 = [(id)r20 chatInputBarStyle];
    if (r21 != 1) goto label_0x07a760;
    r22 = hook_or_fn_0x075818(arg1, @selector(setFrame:), r8, arg3);
    r23 = [(id)r22 resolvedInputVC];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07a8a8;
    r3 = [(id)r1 chatHidePushGuide];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07a8fc;
    r3 = [(id)r1 chatHidePushGuide];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07a954;
    r3 = [(id)r1 chatHidePushGuide];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07a9bc;
    r3 = [(id)r1 chatHidePushGuide];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 chatGlassEnabled];
    if (!r3) goto label_0x07aa34;
    r4 = [(id)r2 chatHidePushGuide];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07aa84;
    r3 = [(id)r1 chatHidePushGuide];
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
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 chatGlassEnabled];
    if (!r4) goto label_0x07ab94;
    r5 = [(id)r3 chatQuickActionGlassEnabled];
    goto label_0x07ab98;

label_0x07ab94: ;

label_0x07ab98: ;
    r6 = [(id)arg1 window];
    if (!r6) goto label_0x07abd4;
    r7 = hook_or_fn_0x075818(arg1);
    if (!r7) goto label_0x07abe0;
    r8 = [(id)r7 effectiveLightBackdrop];
    goto label_0x07abe8;

label_0x07abd4: ;
    goto label_0x07abe4;

label_0x07abe0: ;

label_0x07abe4: ;
    r9 = hook_or_fn_0x074bfc(arg1, 0, 1);
    r10 = [(id)arg1 window];
    if (!r10) goto label_0x07ac44;
    r11 = [(id)r3 chatGlassEnabled];
    if (w8 != 1) goto label_0x07ac44;
    r12 = [0 quickActionBar];
    if (r12 == arg1) goto label_0x07ac44;
    r13 = [0 setQuickActionBar:arg1];
    r14 = [0 scheduleRefresh];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 chatGlassEnabled];
    if (!r2) goto label_0x07acb0;
    r3 = [(id)r1 chatQuickActionGlassEnabled];
    if (!r3) goto label_0x07acb0;
    r4 = hook_or_fn_0x074bb0(r3, arg0[0x28], arg2, arg3);
    goto label_0x07acb4;

label_0x07acb0: ;

label_0x07acb4: ;
    r5 = [(id)arg1 window];
    if (!r5) goto label_0x07acf0;
    r6 = hook_or_fn_0x075818(arg1);
    if (!r6) goto label_0x07acf0;
    r7 = [(id)r6 effectiveLightBackdrop];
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
    DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x07e21c);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88b958, &local_0x8);
    goto label_0x075be4;
    return;
}

// [0x075bfc..0x075d00]
+ (void)hookGroupChatTabs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r61;
    DYVal local_0x0, local_0x30, local_0x50;
    DYVal v0, v29;
    r1 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMGroupImpl.GroupZoneEntryBarView", @"_TtC14AWEIMGroupImpl21GroupZoneEntryBarView"]];
    if (!r1) goto label_0x075ce4;
    r2 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(layoutSubviews) withBlock:&local_0x50];
    *((v29 - 0x60) + 0x18) = r2;
    r3 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(collectionView:cellForItemAtIndexPath:) withBlock:&local_0x0];
    *(&local_0x30 + 0x18) = r3;
    r4 = [TKKSRuntime log:@"[ChatGroupTabs r61] native group tab glass installed"];
    r5 = __Block_object_dispose(&local_0x30, 8, @"[ChatGroupTabs r61] native group tab glass installed", @selector(collectionView:cellForItemAtIndexPath:));
    r6 = __Block_object_dispose((v29 - 0x60), 8, @"[ChatGroupTabs r61] native group tab glass installed", @selector(collectionView:cellForItemAtIndexPath:));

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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"voipConfirmPopupBeforeStartWithEnterFrom:clickFrom:cancelHandler:");
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListVOIPModule") instancesRespondToSelector:r1];
    if (!r2) goto label_0x075d8c;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListVOIPModule") selector:r1 withBlock:&local_0x0];
    *(&local_0x30 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x30, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListVOIPModule"), r1);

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
    r1 = [@[@"layoutTip", @"layoutTipsContainer", @"p_layoutTipsContainerByTopFloatingTips", @"showTips"] countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r1) goto label_0x075e88;

label_0x075e08: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x075e18;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"layoutTip", @"layoutTipsContainer", @"p_layoutTipsContainerByTopFloatingTips", @"showTips"]);

label_0x075e18: ;
    r3 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r4 = [DY_SDK_CALL(NSClassFromString, @"AWEIMTopAnchorComponent") instancesRespondToSelector:r3];
    if (!r4) goto label_0x075e70;
    r5 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMTopAnchorComponent") selector:r3 withBlock:&local_0x0];
    g_data_0x07dacc = r5;
    r6 = __Block_object_dispose(&local_0x30, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMTopAnchorComponent"), r3);
    if ((0 + 1) < r1) goto label_0x075e0c;
    r7 = [@[@"layoutTip", @"layoutTipsContainer", @"p_layoutTipsContainerByTopFloatingTips", @"showTips"] countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r7) goto label_0x075e08;
    if ((*stack_chk_guard) != &hook_or_fn_0x07dab4) goto label_0x075e98;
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController")) goto label_0x0762ac;
    r1 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(viewDidLoad) withBlock:(v29 - 0xa8)];
    *((v29 - 0x80) + 0x18) = r1;
    r2 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(viewWillAppear:) withBlock:(v29 - 0xf0)];
    *((v29 - 0xc8) + 0x18) = r2;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(viewDidAppear:) withBlock:&local_0x218];
    *(&local_0x240 + 0x18) = r3;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"transition_shouldStartInteractiveTranstionForSlideDirection:gestureRecognizer:", DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewDidAppear:));
    r5 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController") instancesRespondToSelector:r4];
    if (!r5) goto label_0x076028;
    r6 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r4 withBlock:&local_0x1c8];
    *(&local_0x1f8 + 0x18) = r6;
    r7 = __Block_object_dispose(&local_0x1f8, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r4);
    r8 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(viewWillDisappear:) withBlock:&local_0x1a0];
    *(&local_0x1f8 + 0x18) = r8;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"transition_didStartTransitionWithContext:", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewWillDisappear:));
    r10 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController") instancesRespondToSelector:r9];
    if (!r10) goto label_0x0760b8;
    r11 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r9 withBlock:&local_0x150];
    *(&local_0x180 + 0x18) = r11;
    r12 = __Block_object_dispose(&local_0x180, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r9);

label_0x0760b8: ;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"transition_didCancelPercentDrivenTransitionWithContext:");
    r14 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController") instancesRespondToSelector:r13];
    if (!r14) goto label_0x076104;
    r15 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r13 withBlock:&local_0x120];
    *(&local_0x180 + 0x18) = r15;
    r16 = __Block_object_dispose(&local_0x180, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r13);

label_0x076104: ;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"transition_didPopDoneTransitionWithContext:");
    r18 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController") instancesRespondToSelector:r17];
    if (!r18) goto label_0x076150;
    r19 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r17 withBlock:&local_0xf0];
    *(&local_0x180 + 0x18) = r19;
    r20 = __Block_object_dispose(&local_0x180, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r17);
    r21 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0xc8];
    *(&local_0x180 + 0x18) = r21;
    r22 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(preferredStatusBarStyle) withBlock:&local_0x80];
    *(&local_0xa8 + 0x18) = r22;
    r23 = DY_SDK_CALL(NSSelectorFromString, @"didUpdateInputVCFrame:inputViewType:oldInputViewType:", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(preferredStatusBarStyle));
    r24 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController") instancesRespondToSelector:r23];
    if (!r24) goto label_0x076230;
    r25 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r23 withBlock:&local_0x30];
    *(&local_0x60 + 0x18) = r25;
    r26 = __Block_object_dispose(&local_0x60, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r23);

label_0x076230: ;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"messageListVCAvailableFrame");
    r28 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController") instancesRespondToSelector:r27];
    if (!r28) goto label_0x07627c;
    r29 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r27 withBlock:&local_0x0];
    *(&local_0x60 + 0x18) = r29;
    r30 = __Block_object_dispose(&local_0x60, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r31 = __Block_object_dispose(&local_0xa8, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r32 = __Block_object_dispose(&local_0x180, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r33 = __Block_object_dispose(&local_0x1f8, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r34 = __Block_object_dispose(&local_0x240, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r35 = __Block_object_dispose((v29 - 0xc8), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    r36 = __Block_object_dispose((v29 - 0x80), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r27);
    return;

label_0x0762ac: ;
    [TKKSRuntime log:@"[ChatWarn] AWEIMMessageBaseViewController not found"];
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController")) goto label_0x076944;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"handleKeyboardHideNoti:");
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r1];
    if (!r2) goto label_0x0763ec;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r1 withBlock:&local_0x2f0];
    *(&local_0x320 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r1);

label_0x0763ec: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"didChangeFrame:newFrame:");
    r6 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r5];
    if (!r6) goto label_0x076458;
    r7 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r5 withBlock:&local_0x2c0];
    *(&local_0x320 + 0x18) = r7;
    r8 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r5);

label_0x076458: ;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"sendMessage:");
    r10 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r9];
    if (!r10) goto label_0x0764c4;
    r11 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r9 withBlock:&local_0x290];
    *(&local_0x320 + 0x18) = r11;
    r12 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r9);

label_0x0764c4: ;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"vm_reloadDataWithChangeInfo:animate:");
    r14 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r13];
    if (!r14) goto label_0x076530;
    r15 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r13 withBlock:&local_0x260];
    *(&local_0x320 + 0x18) = r15;
    r16 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r13);
    r17 = [@[@"vm_afterReloadData", @"vm_reloadDataTransactionCompleted"] countByEnumeratingWithState:&local_0x220 objects:(v29 - 0xf0) count:16];
    if (!r17) goto label_0x076610;

label_0x076580: ;

label_0x076584: ;
    if ((*v8) == (*&local_0x320)) goto label_0x076594;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"vm_afterReloadData", @"vm_reloadDataTransactionCompleted"]);

label_0x076594: ;
    r19 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r20 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r19];
    if (!r20) goto label_0x0765f8;
    r21 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r19 withBlock:&local_0x1f0];
    *(&local_0x320 + 0x18) = r21;
    r22 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r19);
    if ((0 + 1) < r17) goto label_0x076584;
    r23 = [@[@"vm_afterReloadData", @"vm_reloadDataTransactionCompleted"] countByEnumeratingWithState:&local_0x220 objects:(v29 - 0xf0) count:16];
    if (r23) goto label_0x076580;

label_0x076610: ;
    r24 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:@selector(scrollViewWillBeginDragging:)];
    if (!r24) goto label_0x076674;
    r25 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:@selector(scrollViewWillBeginDragging:) withBlock:&local_0x1c0];
    *(&local_0x320 + 0x18) = r25;
    r26 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(scrollViewWillBeginDragging:));

label_0x076674: ;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"p_scrollViewDidEndScroll:");
    r28 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r27];
    if (!r28) goto label_0x0766d0;
    r29 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r27 withBlock:&local_0x190];
    *(&local_0x320 + 0x18) = r29;
    r30 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r27);

label_0x0766d0: ;
    r31 = DY_SDK_CALL(NSSelectorFromString, @"scrollMessageListToBottomWithAnimated:");
    r32 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r31];
    if (!r32) goto label_0x076730;
    r33 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r31 withBlock:&local_0x160];
    *(&local_0x320 + 0x18) = r33;
    r34 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r31);
    r35 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:@selector(viewDidLoad) withBlock:&local_0x138];
    *(&local_0x320 + 0x18) = r35;
    r36 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0xf0];
    g_data_0x85e018 = r36;
    r37 = DY_SDK_CALL(NSSelectorFromString, @"changeToMultiselect:withMessage:animated:", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(viewDidLayoutSubviews));
    r38 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:r37];
    if (!r38) goto label_0x076838;
    r39 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:r37 withBlock:&local_0xa0];
    *(&local_0xd0 + 0x18) = r39;
    r40 = __Block_object_dispose(&local_0xd0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), r37);

label_0x076838: ;
    r41 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:@selector(tableView:heightForRowAtIndexPath:)];
    if (!r41) goto label_0x076890;
    r42 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:@selector(tableView:heightForRowAtIndexPath:) withBlock:&local_0x70];
    *(&local_0xd0 + 0x18) = r42;
    r43 = __Block_object_dispose(&local_0xd0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:heightForRowAtIndexPath:));

label_0x076890: ;
    r44 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:@selector(tableView:cellForRowAtIndexPath:)];
    if (!r44) goto label_0x0768e8;
    r45 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:@selector(tableView:cellForRowAtIndexPath:) withBlock:&local_0x40];
    *(&local_0xd0 + 0x18) = r45;
    r46 = __Block_object_dispose(&local_0xd0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:cellForRowAtIndexPath:));

label_0x0768e8: ;
    r47 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController") instancesRespondToSelector:@selector(tableView:willDisplayCell:forRowAtIndexPath:)];
    if (!r47) goto label_0x07693c;
    r48 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListViewController") selector:@selector(tableView:willDisplayCell:forRowAtIndexPath:) withBlock:&local_0x10];
    *(&local_0xd0 + 0x18) = r48;
    r49 = __Block_object_dispose(&local_0xd0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    r50 = __Block_object_dispose(&local_0x118, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    r51 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListViewController"), @selector(tableView:willDisplayCell:forRowAtIndexPath:));
    if ((*stack_chk_guard) != &local_0xd0) goto label_0x076958;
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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"componentDidMounted:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent")) goto label_0x076bc8;
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent") instancesRespondToSelector:r1];
    if (!r2) goto label_0x076a60;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarComponent") selector:r1 withBlock:(v29 - 0xb8)];
    *((v29 - 0x88) + 0x18) = r3;
    r4 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r1);

label_0x076a60: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"p_setupNaviBar");
    r6 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent") instancesRespondToSelector:r5];
    if (!r6) goto label_0x076ab0;
    r7 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarComponent") selector:r5 withBlock:(v29 - 0xe8)];
    *((v29 - 0x88) + 0x18) = r7;
    r8 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r5);

label_0x076ab0: ;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"p_updateNaviBarHiddenState");
    r10 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent") instancesRespondToSelector:r9];
    if (!r10) goto label_0x076b08;
    r11 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarComponent") selector:r9 withBlock:&local_0x318];
    *((v29 - 0x88) + 0x18) = r11;
    r12 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r9);

label_0x076b08: ;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"setNeedsUpdateNaviBar");
    r14 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent") instancesRespondToSelector:r13];
    if (!r14) goto label_0x076b64;
    r15 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarComponent") selector:r13 withBlock:&local_0x2e8];
    *((v29 - 0x88) + 0x18) = r15;
    r16 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r13);

label_0x076b64: ;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"conversationContext:didChangeEditMode:");
    r18 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent") instancesRespondToSelector:r17];
    if (!r18) goto label_0x076bc8;
    r19 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarComponent") selector:r17 withBlock:&local_0x2b8];
    *((v29 - 0x88) + 0x18) = r19;
    r20 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarComponent"), r17);

label_0x076bc8: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENavigationBar")) goto label_0x076d38;
    r21 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENavigationBar") selector:@selector(setAlpha:) withBlock:&local_0x288];
    *((v29 - 0x88) + 0x18) = r21;
    r22 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENavigationBar") selector:@selector(layoutSubviews) withBlock:&local_0x238];
    *(&local_0x268 + 0x18) = r22;
    r23 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENavigationBar") selector:@selector(didMoveToSuperview) withBlock:&local_0x1e8];
    *(&local_0x218 + 0x18) = r23;
    r24 = __Block_object_dispose(&local_0x218, 8, DY_SDK_CALL(NSClassFromString, @"AWENavigationBar"), @selector(didMoveToSuperview));
    r25 = __Block_object_dispose(&local_0x268, 8, DY_SDK_CALL(NSClassFromString, @"AWENavigationBar"), @selector(didMoveToSuperview));
    r26 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWENavigationBar"), @selector(didMoveToSuperview));

label_0x076d38: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent")) goto label_0x076e44;
    r27 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent") instancesRespondToSelector:r1];
    if (!r27) goto label_0x076d9c;
    r28 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListConsecutiveChatComponent") selector:r1 withBlock:&local_0x1b8];
    *((v29 - 0x88) + 0x18) = r28;
    r29 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), r1);

label_0x076d9c: ;
    r30 = DY_SDK_CALL(NSSelectorFromString, @"setConsecutiveChatModel:");
    r31 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent") instancesRespondToSelector:r30];
    if (!r31) goto label_0x076df4;
    r32 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListConsecutiveChatComponent") selector:r30 withBlock:&local_0x188];
    *((v29 - 0x88) + 0x18) = r32;
    r33 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), r30);

label_0x076df4: ;
    r34 = DY_SDK_CALL(NSSelectorFromString, @"asyncDidUpdateIMStreakView");
    r35 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent") instancesRespondToSelector:r34];
    if (!r35) goto label_0x076e44;
    r36 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListConsecutiveChatComponent") selector:r34 withBlock:&local_0x158];
    *((v29 - 0x88) + 0x18) = r36;
    r37 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListConsecutiveChatComponent"), r34);

label_0x076e44: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarBackAndUnreadCountComponent")) goto label_0x076ea8;
    r38 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarBackAndUnreadCountComponent") instancesRespondToSelector:r1];
    if (!r38) goto label_0x076ea8;
    r39 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarBackAndUnreadCountComponent") selector:r1 withBlock:&local_0x128];
    *((v29 - 0x88) + 0x18) = r39;
    r40 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarBackAndUnreadCountComponent"), r1);

label_0x076ea8: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleNameComponent")) goto label_0x076f0c;
    r41 = DY_SDK_CALL(NSSelectorFromString, @"p_updateText");
    r42 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleNameComponent") instancesRespondToSelector:r41];
    if (!r42) goto label_0x076f0c;
    r43 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarTitleNameComponent") selector:r41 withBlock:&local_0xf8];
    *((v29 - 0x88) + 0x18) = r43;
    r44 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleNameComponent"), r41);

label_0x076f0c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent")) goto label_0x076fc0;
    r45 = DY_SDK_CALL(NSSelectorFromString, @"p_updateAvatar");
    r46 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent") instancesRespondToSelector:r45];
    if (!r46) goto label_0x076f70;
    r47 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarTitleAvatarComponent") selector:r45 withBlock:&local_0xc8];
    *((v29 - 0x88) + 0x18) = r47;
    r48 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent"), r45);

label_0x076f70: ;
    r49 = DY_SDK_CALL(NSSelectorFromString, @"p_updateDots");
    r50 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent") instancesRespondToSelector:r49];
    if (!r50) goto label_0x076fc0;
    r51 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarTitleAvatarComponent") selector:r49 withBlock:&local_0x98];
    *((v29 - 0x88) + 0x18) = r51;
    r52 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarTitleAvatarComponent"), r49);

label_0x076fc0: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent")) goto label_0x077078;
    r53 = DY_SDK_CALL(NSSelectorFromString, @"p_reloadVoIPNaviEntry");
    r54 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent") instancesRespondToSelector:r53];
    if (!r54) goto label_0x077024;
    r55 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviVoIPEntryComponent") selector:r53 withBlock:&local_0x68];
    *((v29 - 0x88) + 0x18) = r55;
    r56 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent"), r53);
    r57 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent") instancesRespondToSelector:r1];
    if (!r57) goto label_0x077078;
    r58 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviVoIPEntryComponent") selector:r1 withBlock:&local_0x38];
    *((v29 - 0x88) + 0x18) = r58;
    r59 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviVoIPEntryComponent"), r1);

label_0x077078: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarChatDetailComponent")) goto label_0x0770dc;
    r60 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarChatDetailComponent") instancesRespondToSelector:r1];
    if (!r60) goto label_0x0770dc;
    r61 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListNaviBarChatDetailComponent") selector:r1 withBlock:&local_0x8];
    *((v29 - 0x88) + 0x18) = r61;
    r62 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListNaviBarChatDetailComponent"), r1);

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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListBackgroundComponent")) goto label_0x077244;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"componentDidMounted:");
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListBackgroundComponent") instancesRespondToSelector:r1];
    if (!r2) goto label_0x0771e8;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListBackgroundComponent") selector:r1 withBlock:&local_0x30];
    *(&local_0x60 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x60, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListBackgroundComponent"), r1);

label_0x0771e8: ;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"setCurrentInfo:");
    r6 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListBackgroundComponent") instancesRespondToSelector:r5];
    if (!r6) goto label_0x077244;
    r7 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListBackgroundComponent") selector:r5 withBlock:&local_0x0];
    *(&local_0x60 + 0x18) = r7;
    r8 = __Block_object_dispose(&local_0x60, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListBackgroundComponent"), r5);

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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell")) goto label_0x0775cc;
    r1 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseTableViewCell") selector:@selector(layoutSubviews) withBlock:(v29 - 0xb0)];
    *((v29 - 0x88) + 0x18) = r1;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"layoutContainerViewAndSelectStateImageViewWithAnimated:", DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), @selector(layoutSubviews));
    r3 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell") instancesRespondToSelector:r2];
    if (!r3) goto label_0x077340;
    r4 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseTableViewCell") selector:r2 withBlock:(v29 - 0x100)];
    *((v29 - 0xd0) + 0x18) = r4;
    r5 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), r2);

label_0x077340: ;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"performCellWithViewModel:");
    r7 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell") instancesRespondToSelector:r6];
    if (!r7) goto label_0x077390;
    r8 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseTableViewCell") selector:r6 withBlock:&local_0x160];
    *((v29 - 0xd0) + 0x18) = r8;
    r9 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), r6);

label_0x077390: ;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"postConfigWithMessage:");
    r11 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell") instancesRespondToSelector:r10];
    if (!r11) goto label_0x0773d8;
    r12 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseTableViewCell") selector:r10 withBlock:&local_0x130];
    *((v29 - 0xd0) + 0x18) = r12;
    r13 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseTableViewCell"), r10);

label_0x0773d8: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"updateView:withContext:");
    r15 = [DY_SDK_CALL(NSClassFromString, @"AWEIMUIButtonPresenter") instancesRespondToSelector:r14];
    if (!r15) goto label_0x07742c;
    r16 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMUIButtonPresenter") selector:r14 withBlock:&local_0x100];
    *((v29 - 0xd0) + 0x18) = r16;
    r17 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMUIButtonPresenter"), r14);

label_0x07742c: ;
    r18 = DY_SDK_CALL(NSSelectorFromString, @"p_updatePresenterWithReload:");
    r19 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTailAddEmoticonComponent") instancesRespondToSelector:r18];
    if (!r19) goto label_0x077488;
    r20 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageTailAddEmoticonComponent") selector:r18 withBlock:&local_0xd0];
    *((v29 - 0xd0) + 0x18) = r20;
    r21 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTailAddEmoticonComponent"), r18);

label_0x077488: ;
    r22 = DY_SDK_CALL(NSSelectorFromString, @"updateView:withContext:");
    r23 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTailButtonPresenter") instancesRespondToSelector:r22];
    if (!r23) goto label_0x0774d4;
    r24 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageTailButtonPresenter") selector:r22 withBlock:&local_0xa0];
    *((v29 - 0xd0) + 0x18) = r24;
    r25 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTailButtonPresenter"), r22);

label_0x0774d4: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell")) goto label_0x0775c8;
    r26 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMReusableCommonCell") selector:@selector(layoutSubviews) withBlock:&local_0x78];
    *((v29 - 0xd0) + 0x18) = r26;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"renderWithHolder:", DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(layoutSubviews));
    r28 = [DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell") instancesRespondToSelector:r27];
    if (!r28) goto label_0x077578;
    r29 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMReusableCommonCell") selector:r27 withBlock:&local_0x28];
    *(&local_0x58 + 0x18) = r29;
    r30 = __Block_object_dispose(&local_0x58, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell"), r27);
    r31 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMReusableCommonCell") selector:@selector(prepareForReuse) withBlock:&local_0x0];
    *(&local_0x58 + 0x18) = r31;
    r32 = __Block_object_dispose(&local_0x58, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(prepareForReuse));
    r33 = __Block_object_dispose((v29 - 0xd0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(prepareForReuse));
    r34 = __Block_object_dispose((v29 - 0x88), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMReusableCommonCell"), @selector(prepareForReuse));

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
    r1 = [UITextView class];
    r2 = [DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal") isSubclassOfClass:r1];
    if (!r2) goto label_0x077814;
    r3 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMTextViewInternal") selector:@selector(setTextColor:) withBlock:&local_0x9a8];
    *(&local_0x9f0 + 0x18) = r3;
    r4 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMTextViewInternal") selector:@selector(setBackgroundColor:) withBlock:&local_0x980];
    *(&local_0x9d0 + 0x18) = r4;
    r5 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMTextViewInternal") selector:@selector(setTypingAttributes:) withBlock:&local_0x958];
    g_data_0x871018 = r5;
    r6 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMTextViewInternal") selector:@selector(setAttributedText:) withBlock:&local_0x930];
    g_data_0x86b018 = r6;
    r7 = __Block_object_dispose(&local_0x9d0, 8, DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));
    r8 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));
    r9 = __Block_object_dispose((v29 - 0x90), 8, DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));
    r10 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal"), @selector(setAttributedText:));

label_0x077814: ;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"placeholder");
    r12 = [DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal") instancesRespondToSelector:r11];
    if (!r12) goto label_0x07787c;
    r13 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMTextViewInternal") selector:r11 withBlock:&local_0x900];
    *(&local_0x9f0 + 0x18) = r13;
    r14 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"IESIMTextViewInternal"), r11);

label_0x07787c: ;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"textViewDidChange:");
    r16 = [DY_SDK_CALL(NSClassFromString, @"IESIMGrowingTextView") instancesRespondToSelector:r15];
    if (!r16) goto label_0x0778f8;
    r17 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMGrowingTextView") selector:r15 withBlock:&local_0x8d0];
    *(&local_0x9f0 + 0x18) = r17;
    r18 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"IESIMGrowingTextView"), r15);

label_0x0778f8: ;
    r19 = [@[@"textViewDidBeginEditing:", @"textViewDidEndEditing:"] countByEnumeratingWithState:&local_0x890 objects:&local_0xd90 count:16];
    if (!r19) goto label_0x0779e0;

label_0x07794c: ;

label_0x077950: ;
    if ((*v8) == (*v8)) goto label_0x077960;
    r20 = DY_SDK_CALL(objc_enumerationMutation, @[@"textViewDidBeginEditing:", @"textViewDidEndEditing:"]);

label_0x077960: ;
    r21 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r22 = [DY_SDK_CALL(NSClassFromString, @"IESIMGrowingTextView") instancesRespondToSelector:r21];
    if (!r22) goto label_0x0779c4;
    r23 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMGrowingTextView") selector:r21 withBlock:&local_0x860];
    *(&local_0x9f0 + 0x18) = r23;
    r24 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"IESIMGrowingTextView"), r21);
    if ((0 + 1) < r19) goto label_0x077950;
    r25 = [@[@"textViewDidBeginEditing:", @"textViewDidEndEditing:"] countByEnumeratingWithState:&local_0x890 objects:&local_0xd90 count:16];
    if (r25) goto label_0x07794c;
    r26 = DY_SDK_CALL(NSSelectorFromString, @"componentDidMounted:", 8, &local_0x890, &local_0xd90);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMInputBarBackgroundComponent")) goto label_0x077ac0;
    r27 = [DY_SDK_CALL(NSClassFromString, @"AWEIMInputBarBackgroundComponent") instancesRespondToSelector:r26];
    if (!r27) goto label_0x077a58;
    r28 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputBarBackgroundComponent") selector:r26 withBlock:&local_0x830];
    *(&local_0x9f0 + 0x18) = r28;
    r29 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputBarBackgroundComponent"), r26);

label_0x077a58: ;
    r30 = DY_SDK_CALL(NSSelectorFromString, @"p_updatePanelBackgroundView");
    r31 = [DY_SDK_CALL(NSClassFromString, @"AWEIMInputBarBackgroundComponent") instancesRespondToSelector:r30];
    if (!r31) goto label_0x077ac0;
    r32 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputBarBackgroundComponent") selector:r30 withBlock:&local_0x800];
    *(&local_0x9f0 + 0x18) = r32;
    r33 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputBarBackgroundComponent"), r30);

label_0x077ac0: ;
    r34 = DY_SDK_CALL(NSSelectorFromString, @"layoutRightButtons");
    r35 = [DY_SDK_CALL(NSClassFromString, @"IESIMInputLayoutComponent") instancesRespondToSelector:r34];
    if (!r35) goto label_0x077b38;
    r36 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"IESIMInputLayoutComponent") selector:r34 withBlock:&local_0x7d0];
    *(&local_0x9f0 + 0x18) = r36;
    r37 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"IESIMInputLayoutComponent"), r34);

label_0x077b38: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController")) goto label_0x0782d0;
    r38 = DY_SDK_CALL(NSSelectorFromString, @"handleKeyboardHideNoti:");
    r39 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r38];
    if (!r39) goto label_0x077bb0;
    r40 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r38 withBlock:&local_0x7a0];
    *(&local_0x9f0 + 0x18) = r40;
    r41 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r38);

label_0x077bb0: ;
    r42 = DY_SDK_CALL(NSSelectorFromString, @"sendTextViewTextMessage:");
    r43 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r42);
    if (!r43) goto label_0x077c68;
    r44 = DY_SDK_CALL(method_getNumberOfArguments, r43, r42);
    if (r44 != 3) goto label_0x077c68;
    r45 = DY_SDK_CALL(method_getReturnType, r43, (v29 - 0x90), 8);
    r46 = DY_SDK_CALL(method_getArgumentType, r43, 2, (v29 - 0xb0), 8);
    if (w8 != 0x76) goto label_0x077c68;
    if (w8 != 0x42) goto label_0x077c68;
    r47 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r42 withBlock:&local_0x770];
    *(&local_0x9f0 + 0x18) = r47;
    r48 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r42);

label_0x077c68: ;
    r49 = DY_SDK_CALL(NSSelectorFromString, @"emoticonView:didSelectEmoticon:");
    r50 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r49];
    if (!r50) goto label_0x077cd4;
    r51 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r49 withBlock:&local_0x740];
    *(&local_0x9f0 + 0x18) = r51;
    r52 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r49);

label_0x077cd4: ;
    r53 = DY_SDK_CALL(NSSelectorFromString, @"audioBtnClicked:");
    r54 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r53];
    if (!r54) goto label_0x077d3c;
    r55 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r53 withBlock:&local_0x710];
    *(&local_0x9f0 + 0x18) = r55;
    r56 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r53);

label_0x077d3c: ;
    r57 = DY_SDK_CALL(NSSelectorFromString, @"updateRightButtonsWithInputType:");
    r58 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r57];
    if (!r58) goto label_0x077da8;
    r59 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r57 withBlock:&local_0x6e0];
    *(&local_0x9f0 + 0x18) = r59;
    r60 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r57);
    r61 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:@selector(viewDidAppear:) withBlock:&local_0x6b8];
    *(&local_0x9f0 + 0x18) = r61;
    r62 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0x690];
    g_data_0x85e018 = r62;
    r63 = DY_SDK_CALL(NSSelectorFromString, @"pp_layoutSubviews", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), @selector(viewDidLayoutSubviews));
    r64 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r63];
    if (!r64) goto label_0x077eb4;
    r65 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r63 withBlock:&local_0x660];
    *((v29 - 0xb0) + 0x18) = r65;
    r66 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r63);

label_0x077eb4: ;
    r67 = DY_SDK_CALL(NSSelectorFromString, @"pp_layoutSubviewsWithAnimated:context:");
    r68 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r67];
    if (!r68) goto label_0x077f14;
    r69 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r67 withBlock:&local_0x630];
    *((v29 - 0xb0) + 0x18) = r69;
    r70 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r67);

label_0x077f14: ;
    r71 = DY_SDK_CALL(NSSelectorFromString, @"p_layoutInputViewsAfterAdjustButtons");
    r72 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r71];
    if (!r72) goto label_0x077f6c;
    r73 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r71 withBlock:&local_0x600];
    *((v29 - 0xb0) + 0x18) = r73;
    r74 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r71);

label_0x077f6c: ;
    r75 = [@[@"growingTextViewDidChange:", @"growingTextViewDidChangeSelection:", @"setRightButtons:", @"p_layoutRightButtonsWith:"] countByEnumeratingWithState:&local_0x5c0 objects:&local_0xd10 count:16];
    if (!r75) goto label_0x078044;

label_0x077fb8: ;

label_0x077fbc: ;
    if ((*v8) == (*v8)) goto label_0x077fcc;
    r76 = DY_SDK_CALL(objc_enumerationMutation, @[@"growingTextViewDidChange:", @"growingTextViewDidChangeSelection:", @"setRightButtons:", @"p_layoutRightButtonsWith:"]);

label_0x077fcc: ;
    r77 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r78 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r77];
    if (!(r78 & 1)) goto label_0x078028;
    r79 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r77 withBlock:&local_0x590];
    g_data_0x73d690 = r79;
    r80 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r77);
    if ((0 + 1) < r75) goto label_0x077fbc;
    r81 = [@[@"growingTextViewDidChange:", @"growingTextViewDidChangeSelection:", @"setRightButtons:", @"p_layoutRightButtonsWith:"] countByEnumeratingWithState:&local_0x5c0 objects:&local_0xd10 count:16];
    if (r81) goto label_0x077fb8;

label_0x078044: ;
    r82 = DY_SDK_CALL(NSSelectorFromString, @"p_showSendButton:");
    r83 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r82];
    if (!r83) goto label_0x078098;
    r84 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r82 withBlock:&local_0x560];
    *((v29 - 0xb0) + 0x18) = r84;
    r85 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r82);

label_0x078098: ;
    r86 = DY_SDK_CALL(NSSelectorFromString, @"p_createSendBtnAttachmentView");
    r87 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r86];
    if (!r87) goto label_0x0780f8;
    r88 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r86 withBlock:&local_0x530];
    *((v29 - 0xb0) + 0x18) = r88;
    r89 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r86);

label_0x0780f8: ;
    r90 = DY_SDK_CALL(NSSelectorFromString, @"setRecorderAnimationing:");
    r91 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r90];
    if (!r91) goto label_0x07814c;
    r92 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r90 withBlock:&local_0x500];
    *((v29 - 0xb0) + 0x18) = r92;
    r93 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r90);

label_0x07814c: ;
    r94 = [@[@"updateSendBtnIcon", @"updateSendBtnEnableState", @"cancelRecord"] countByEnumeratingWithState:&local_0x4c0 objects:&local_0xc90 count:16];
    if (!r94) goto label_0x07821c;

label_0x078190: ;

label_0x078194: ;
    if ((*v8) == (*v8)) goto label_0x0781a4;
    r95 = DY_SDK_CALL(objc_enumerationMutation, @[@"updateSendBtnIcon", @"updateSendBtnEnableState", @"cancelRecord"]);

label_0x0781a4: ;
    r96 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r97 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r96];
    if (!(r97 & 1)) goto label_0x078200;
    r98 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r96 withBlock:&local_0x490];
    g_data_0x745468 = r98;
    r99 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r96);
    if ((0 + 1) < r94) goto label_0x078194;
    r100 = [@[@"updateSendBtnIcon", @"updateSendBtnEnableState", @"cancelRecord"] countByEnumeratingWithState:&local_0x4c0 objects:&local_0xc90 count:16];
    if (r100) goto label_0x078190;

label_0x07821c: ;
    r101 = DY_SDK_CALL(NSSelectorFromString, @"emoticonBtnClicked:");
    r102 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r101];
    if (!r102) goto label_0x07826c;
    r103 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r101 withBlock:&local_0x460];
    *((v29 - 0xb0) + 0x18) = r103;
    r104 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r101);

label_0x07826c: ;
    r105 = DY_SDK_CALL(NSSelectorFromString, @"updateCurrentInputType:");
    r106 = [DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController") instancesRespondToSelector:r105];
    if (!r106) goto label_0x0782c4;
    r107 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMDNewInputViewController") selector:r105 withBlock:&local_0x430];
    *((v29 - 0xb0) + 0x18) = r107;
    r108 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMDNewInputViewController"), r105);

label_0x0782c4: ;
    r109 = __Block_object_dispose((v29 - 0x90), 8);
    r110 = __Block_object_dispose(&local_0x9f0, 8);

label_0x0782d0: ;
    r111 = [@[@"cancelRecord", @"p_endLongGesture", @"dismissRecorderAnimation", @"refreshColor"] countByEnumeratingWithState:&local_0x3f0 objects:&local_0xc10 count:16];
    if (!r111) goto label_0x0783d0;

label_0x078334: ;

label_0x078338: ;
    if ((*v8) == (*v8)) goto label_0x078348;
    r112 = DY_SDK_CALL(objc_enumerationMutation, @[@"cancelRecord", @"p_endLongGesture", @"dismissRecorderAnimation", @"refreshColor"]);

label_0x078348: ;
    r113 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r114 = [DY_SDK_CALL(NSClassFromString, @"AWEIMOptimizeAudioInputTouchView") instancesRespondToSelector:r113];
    if (!r114) goto label_0x0783b4;
    r115 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMOptimizeAudioInputTouchView") selector:r113 withBlock:&local_0x3c0];
    *(&local_0x9f0 + 0x18) = r115;
    r116 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOptimizeAudioInputTouchView"), r113);
    if ((0 + 1) < r111) goto label_0x078338;
    r117 = [@[@"cancelRecord", @"p_endLongGesture", @"dismissRecorderAnimation", @"refreshColor"] countByEnumeratingWithState:&local_0x3f0 objects:&local_0xc10 count:16];
    if (r117) goto label_0x078334;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton")) goto label_0x078448;
    r118 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputVCUnhighlightedBadgeButton") selector:@selector(didMoveToSuperview) withBlock:&local_0x398];
    *(&local_0x9f0 + 0x18) = r118;
    r119 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCUnhighlightedBadgeButton"), @selector(didMoveToSuperview));

label_0x078448: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCBadgeButton")) goto label_0x0785e0;
    r120 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputVCBadgeButton") selector:@selector(pointInside:withEvent:) withBlock:&local_0x368];
    *(&local_0x9f0 + 0x18) = r120;
    r121 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputVCBadgeButton") selector:@selector(layoutSubviews) withBlock:&local_0x340];
    g_data_0x866018 = r121;
    r122 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputVCBadgeButton") selector:@selector(setCenter:) withBlock:&local_0x318];
    g_data_0x86c018 = r122;
    r123 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputVCBadgeButton") selector:@selector(setFrame:) withBlock:&local_0x2f0];
    *(&local_0x9d0 + 0x18) = r123;
    r124 = __Block_object_dispose(&local_0x9d0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));
    r125 = __Block_object_dispose((v29 - 0xb0), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));
    r126 = __Block_object_dispose((v29 - 0x90), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));
    r127 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputVCBadgeButton"), @selector(setFrame:));

label_0x0785e0: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent")) goto label_0x0786c4;
    r128 = DY_SDK_CALL(NSSelectorFromString, @"showPushGuideBannerViewWithCompletion");
    r129 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent") instancesRespondToSelector:r128];
    if (!r129) goto label_0x07865c;
    r130 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListGovernedPushGuideBannerComponent") selector:r128 withBlock:&local_0x2c0];
    *(&local_0x9f0 + 0x18) = r130;
    r131 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent"), r128);

label_0x07865c: ;
    r132 = DY_SDK_CALL(NSSelectorFromString, @"p_tryPublishPushGuideFloatingViewModel:");
    r133 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent") instancesRespondToSelector:r132];
    if (!r133) goto label_0x0786c4;
    r134 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListGovernedPushGuideBannerComponent") selector:r132 withBlock:&local_0x290];
    *(&local_0x9f0 + 0x18) = r134;
    r135 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListGovernedPushGuideBannerComponent"), r132);

label_0x0786c4: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListPushGuideBannerComponent")) goto label_0x078740;
    r136 = DY_SDK_CALL(NSSelectorFromString, @"showPushGuideBannerViewWithCompletion:");
    r137 = [DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListPushGuideBannerComponent") instancesRespondToSelector:r136];
    if (!r137) goto label_0x078740;
    r138 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageListPushGuideBannerComponent") selector:r136 withBlock:&local_0x260];
    *(&local_0x9f0 + 0x18) = r138;
    r139 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageListPushGuideBannerComponent"), r136);

label_0x078740: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMPushGuideBannerView")) goto label_0x078800;
    r140 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMPushGuideBannerView") selector:@selector(didMoveToSuperview) withBlock:&local_0x238];
    *(&local_0x9f0 + 0x18) = r140;
    r141 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMPushGuideBannerView") selector:@selector(setFrame:) withBlock:&local_0x210];
    *((v29 - 0x90) + 0x18) = r141;
    r142 = __Block_object_dispose((v29 - 0x90), 8, DY_SDK_CALL(NSClassFromString, @"AWEIMPushGuideBannerView"), @selector(setFrame:));
    r143 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMPushGuideBannerView"), @selector(setFrame:));
    r144 = [@[@"AWEIMCloseFriendChatPushGuideComponent", @"AWEIMConsecutiveChatPushGuideComponent"] countByEnumeratingWithState:&local_0x1d0 objects:&local_0xb90 count:16];
    if (!r144) goto label_0x0788f0;

label_0x07884c: ;

label_0x078850: ;
    if ((*v8) == (*(v29 - 0x90))) goto label_0x078860;
    r145 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEIMCloseFriendChatPushGuideComponent", @"AWEIMConsecutiveChatPushGuideComponent"]);

label_0x078860: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x0788d4;
    r146 = DY_SDK_CALL(NSSelectorFromString, @"p_canShowPopupView");
    r147 = [DY_SDK_CALL(NSClassFromString, v8[0]) instancesRespondToSelector:r146];
    if (!r147) goto label_0x0788d4;
    r148 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:r146 withBlock:&local_0x1a0];
    *(&local_0x9f0 + 0x18) = r148;
    r149 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r146);
    if ((0 + 1) < r144) goto label_0x078850;
    r150 = [@[@"AWEIMCloseFriendChatPushGuideComponent", @"AWEIMConsecutiveChatPushGuideComponent"] countByEnumeratingWithState:&local_0x1d0 objects:&local_0xb90 count:16];
    if (r150) goto label_0x07884c;

label_0x0788f0: ;
    r151 = DY_SDK_CALL(NSSelectorFromString, @"p_layoutActionBarShowAnimated:");
    r152 = [DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarInteractor") instancesRespondToSelector:r151];
    if (!r152) goto label_0x078960;
    r153 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputActionBarInteractor") selector:r151 withBlock:&local_0x170];
    *(&local_0x9f0 + 0x18) = r153;
    r154 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarInteractor"), r151);

label_0x078960: ;
    r155 = DY_SDK_CALL(NSSelectorFromString, @"getCurrentShownActionBarHeight");
    r156 = [DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarInteractor") instancesRespondToSelector:r155];
    if (!r156) goto label_0x0789c4;
    r157 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputActionBarInteractor") selector:r155 withBlock:&local_0x140];
    *(&local_0x9f0 + 0x18) = r157;
    r158 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarInteractor"), r155);
    r159 = [@[@"AWEIMInputActionBarEntryView", @"AWEIMInputActionBarFansGroupEntryView", @"AWEIMInputActionBarBigCardEntryView", @"AWEIMInputActionBarStrangerBoxConversationEntryView", @"AWEIMInputActionBarFAQView"] countByEnumeratingWithState:&local_0x100 objects:&local_0xb10 count:16];
    if (!r159) goto label_0x078b34;

label_0x078a14: ;

label_0x078a18: ;
    if ((*v8) == (*r159)) goto label_0x078a38;
    r160 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEIMInputActionBarEntryView", @"AWEIMInputActionBarFansGroupEntryView", @"AWEIMInputActionBarBigCardEntryView", @"AWEIMInputActionBarStrangerBoxConversationEntryView", @"AWEIMInputActionBarFAQView"]);

label_0x078a38: ;
    r161 = [UIView class];
    r162 = [DY_SDK_CALL(NSClassFromString, v8[v10]) isSubclassOfClass:r161];
    if (!r162) goto label_0x078b08;
    r163 = [@[@"didMoveToWindow", @"layoutSubviews", @"reloadActionBar"] countByEnumeratingWithState:&local_0xc0 objects:&local_0xa90 count:16];
    if (!r163) goto label_0x078b08;

label_0x078a7c: ;

label_0x078a80: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x078a90;
    r164 = DY_SDK_CALL(objc_enumerationMutation, @[@"didMoveToWindow", @"layoutSubviews", @"reloadActionBar"]);

label_0x078a90: ;
    r165 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r166 = [DY_SDK_CALL(NSClassFromString, v8[v10]) instancesRespondToSelector:r165];
    if (!r166) goto label_0x078aec;
    r167 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[v10]) selector:r165 withBlock:&local_0x90];
    *(&local_0x9f0 + 0x18) = r167;
    r168 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, v8[v10]), r165);
    if ((0 + 1) < r163) goto label_0x078a80;
    r169 = [@[@"didMoveToWindow", @"layoutSubviews", @"reloadActionBar"] countByEnumeratingWithState:&local_0xc0 objects:&local_0xa90 count:16];
    if (r169) goto label_0x078a7c;

label_0x078b08: ;
    if ((v10 + 1) < v8) goto label_0x078a18;
    r170 = [@[@"AWEIMInputActionBarEntryView", @"AWEIMInputActionBarFansGroupEntryView", @"AWEIMInputActionBarBigCardEntryView", @"AWEIMInputActionBarStrangerBoxConversationEntryView", @"AWEIMInputActionBarFAQView"] countByEnumeratingWithState:&local_0x100 objects:&local_0xb10 count:16];
    if (r170) goto label_0x078a14;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell")) goto label_0x078c08;
    r171 = [@[@"layoutSubviews", @"didMoveToWindow"] countByEnumeratingWithState:&local_0x50 objects:&local_0xa10 count:16];
    if (!r171) goto label_0x078c08;

label_0x078b88: ;
    if ((*v8) == (*r170)) goto label_0x078b98;
    r172 = DY_SDK_CALL(objc_enumerationMutation, @[@"layoutSubviews", @"didMoveToWindow"]);

label_0x078b98: ;
    r173 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r174 = [DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell") instancesRespondToSelector:r173];
    if (!(r174 & 1)) goto label_0x078bec;
    r175 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMInputActionBarEntryItemCollectionViewCell") selector:r173 withBlock:&local_0x20];
    *(&local_0x9f0 + 0x18) = r175;
    r176 = __Block_object_dispose(&local_0x9f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMInputActionBarEntryItemCollectionViewCell"), r173);
    if ((0 + 1) < r171) goto label_0x078b8c;
    r177 = [@[@"layoutSubviews", @"didMoveToWindow"] countByEnumeratingWithState:&local_0x50 objects:&local_0xa10 count:16];
    if (r177) goto label_0x078b88;
    if ((*stack_chk_guard) != &local_0x9f0) goto label_0x078c1c;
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
