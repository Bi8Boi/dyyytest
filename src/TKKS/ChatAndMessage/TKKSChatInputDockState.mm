// ============================================================================
//  TKKSChatInputDockState.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatInputDockState : NSObject
//  Layout    : Binary Class @ 0x880a20 | Instance Size: 328 bytes
//  Members   : 43 ivars, 43 properties, 101 methods, 4 helper/hook funcs
//  Class Refs: CALayer, NSArray, NSHashTable, NSMapTable, NSNull, NSSet, TKKSChatBackingState, TKKSChatSlotVisualState (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0588d8..0x058ae8] // Refs: UIColor
DYVal hook_or_fn_0x0588d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b1e0, arg2, arg3);
    if (!r1) goto label_0x058ad8;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88b1e0, 0, 1);
    r3 = DYMsg(arg0, @selector(tintColor));
    r4 = DYMsg(r1, @selector(ink));
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if (!r5) goto label_0x058964;
    r6 = DYMsg(r1, @selector(nativeTint));
    r7 = DYMsg(arg0, @selector(setTintColor:), r6);

label_0x058964: ;
    r8 = DYMsg(arg0, @selector(backgroundColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r8, @selector(isEqual:), r9);
    if (!r10) goto label_0x0589b0;
    r11 = DYMsg(r1, @selector(nativeBackground));
    r12 = DYMsg(arg0, @selector(setBackgroundColor:), r11);

label_0x0589b0: ;
    r13 = DYMsg(arg0, @selector(markedTextRange));
    if (r13) goto label_0x058ad8;
    r14 = DYMsg(arg0, @selector(hasText));
    if (!(r14 & 1)) goto label_0x058a48;
    r15 = DYMsg(arg0, @selector(textStorage));
    r16 = DYMsg(r15, @selector(beginEditing));
    r17 = DYMsg(r15, @selector(length));
    r18 = DYMsg(r15, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSForegroundColorAttributeName), 0, r17, 0);
    r19 = DYMsg(r15, @selector(endEditing));
    goto label_0x058a90;

label_0x058a48: ;
    r20 = DYMsg(arg0, @selector(textColor));
    r21 = DYMsg(r1, @selector(ink));
    r22 = DYMsg(r20, @selector(isEqual:), r21);
    if (!r22) goto label_0x058a94;
    r23 = DYMsg(r1, @selector(nativeText));
    r24 = DYMsg(arg0, @selector(setTextColor:), r23);

label_0x058a94: ;
    r25 = DYMsg(arg0, @selector(typingAttributes));
    r26 = DYMsg(r25, @selector(mutableCopy));
    r27 = DYMsg(r1, @selector(nativeTyping));
    r28 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r27, DYVal(NSForegroundColorAttributeName));
    r29 = DYMsg(arg0, @selector(setTypingAttributes:), r26);
    return arg0;

label_0x058a90: ;
label_0x058ad8: ;
    return (DYVal)DYVal();
}

// [0x058ae8..0x058ba8]
DYVal hook_or_fn_0x058ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(ink));
    r2 = DYMsg(arg1, @selector(isEqual:), r1);
    if (!r2) goto label_0x058b84;
    r3 = DYMsg(arg0[0x20], @selector(nativeText));
    if (!r3) goto label_0x058b8c;
    r4 = DYMsg(arg0[0x20], @selector(nativeText));
    r5 = DYMsg(arg0[0x28], @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), r4, arg2);
    return r4;

label_0x058b84: ;
    return v0;
    return DYMsg(arg0[0x28], @selector(removeAttribute:range:), DYVal(NSForegroundColorAttributeName), arg2);

label_0x058b8c: ;
    return (DYVal)DYVal();
}

// [0x058ba8..0x058bd0]
DYVal hook_or_fn_0x058ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0 == arg1) goto label_0x058bc8;
    if (!arg0) goto label_0x058bcc;
    if (!arg1) goto label_0x058bcc;
    return DYCallSDK(CGColorEqualToColor, arg0, arg1, arg2, arg3);

label_0x058bc8: ;

label_0x058bcc: ;
    return v0;
}

// [0x058bd0..0x058d18] // Refs: TKKSRuntime, UIButton, UIImageView
DYVal hook_or_fn_0x058bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"imageContentView"]);
    r2 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg0, @[@"imageContentView"]);
    if (!(r3 & 1)) goto label_0x058c88;
    r4 = DYMsg(r1, @selector(image));
    if (!r4) goto label_0x058c84;
    r5 = DYMsg(r1, @selector(isHidden));
    if ((r5 & 1)) goto label_0x058c84;
    r6 = DYMsg(r1, @selector(alpha));
    if (d0 <= 0.05) goto label_0x058c84;
    r7 = DYMsg(r1, @selector(isDescendantOfView:), arg0);
    if (!r7) goto label_0x058c84;
    r8 = DYMsg(r1, @selector(bounds));
    r9 = DYCallSDK(CGRectGetWidth, r8, r2, arg0, @[@"imageContentView"]);
    if (d0 <= 6) goto label_0x058c84;
    r10 = DYMsg(r1, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, r2, arg0, @[@"imageContentView"]);
    if (d8 <= 6) goto label_0x058c88;
    goto label_0x058d04;
    r12 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12, arg0, @[@"imageContentView"]);
    if (!(r13 & 1)) goto label_0x058cf4;
    r14 = DYMsg(arg0, @selector(imageView));
    r15 = DYMsg(r14, @selector(image));
    if (!r15) goto label_0x058cfc;
    r16 = DYMsg(r14, @selector(isHidden));
    if ((r16 & 1)) goto label_0x058cfc;
    r17 = DYMsg(r14, @selector(alpha));
    if (d0 <= 0.05) goto label_0x058cfc;
    r18 = DYMsg(r14, @selector(bounds));
    r19 = DYCallSDK(CGRectIsEmpty, r18, r12, arg0, @[@"imageContentView"]);
    if ((r19 & 1)) goto label_0x058d00;
    goto label_0x058d04;

label_0x058cf4: ;
    goto label_0x058d00;

label_0x058d00: ;
    return 0;

label_0x058c84: ;
label_0x058c88: ;
label_0x058cfc: ;
label_0x058d04: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSChatInputDockState

@implementation TKKSChatInputDockState

// [0x0567e0..0x0569cc]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2, v3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatInputDockState")), @selector(init));
    if (!r1) goto label_0x0569b4;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0xd0) = r2;
    r3 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x30) = r3;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x38) = r4;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x40) = r5;
    r6 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x90) = r6;
    r7 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    *(r1 + 0x18) = r7;
    r8 = DYMsg(r1[0x18], @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(r1[0x18], @selector(setInteractiveGlass:), 1);
    r10 = DYMsg(r1[0x18], @selector(setCapsuleShape:), 1);
    r11 = DYMsg(r1[0x18], @selector(setTag:), 0xf0489);
    r12 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 0xf0489, v3);
    *(r1 + 0x20) = r12;
    r13 = DYMsg(r1[0x20], @selector(setUserInteractionEnabled:), 0);
    r14 = DYMsg(r1[0x20], @selector(setInteractiveGlass:), 1);
    r15 = DYMsg(r1[0x20], @selector(setCapsuleShape:), 1);
    r16 = DYMsg(r1[0x20], @selector(setTag:), 0xf0489);
    r17 = DYMsg(r1[0x20], @selector(setHidden:), 1);
    r18 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 1, v3);
    *(r1 + 0x28) = r18;
    r19 = DYMsg(r1[0x28], @selector(setUserInteractionEnabled:), 0);
    r20 = DYMsg(r1[0x28], @selector(setInteractiveGlass:), 1);
    r21 = DYMsg(r1[0x28], @selector(setCapsuleShape:), 1);
    r22 = DYMsg(r1[0x28], @selector(setTag:), 0xf0489);
    r23 = DYMsg(r1[0x28], @selector(setHidden:), 1);
    r24 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    *(r1 + 0xc8) = r24;
    r25 = DYMsg(r1[0xc8], @selector(setContentMode:), 2);
    r26 = DYMsg(r1[0xc8], @selector(setClipsToBounds:), 1);
    r27 = DYMsg(r1[0xc8], @selector(layer));
    r28 = DYMsg(r27, @selector(setBorderWidth:), 1);
    r29 = DYMsg(r1[0xc8], @selector(setUserInteractionEnabled:), 0);
    r30 = DYMsg(r1[0xc8], @selector(setTag:), 0xf0489);
    r31 = DYMsg(r1[0xc8], @selector(setHidden:), 1);
    r32 = DYMsg(r1[0x18], @selector(contentView));
    r33 = DYMsg(r32, @selector(addSubview:), r1[0xc8]);

label_0x0569b4: ;
    return r1;
}

// [0x0569cc..0x05700c]
- (void)applySlotVisuals:(id)applySlotVisuals inactiveControls:(id)inactiveControls {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal local_0x10, local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(slotVisualStates));
    r2 = DYMsg(r1, @selector(keyEnumerator));
    r3 = DYMsg(r2, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (!r4) goto label_0x056bf0;

label_0x056a58: ;

label_0x056a5c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x056a6c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x056a6c: ;
    r6 = DYMsg(applySlotVisuals, @selector(containsObject:), v8[0]);
    if ((r6 & 1)) goto label_0x056ba0;
    r7 = DYMsg(self, @selector(slotVisualStates));
    r8 = DYMsg(r7, @selector(objectForKey:), v8[0]);
    r9 = DYMsg(r8, @selector(mask));
    if (!r9) goto label_0x056b0c;
    r10 = DYMsg(v8[0], @selector(maskView));
    r11 = DYMsg(r8, @selector(mask));
    if (r10 != r11) goto label_0x056b80;
    r12 = DYMsg(r8, @selector(nativeMaskView));
    r13 = DYMsg(v8[0], @selector(setMaskView:), r12);
    goto label_0x056b80;
    r14 = DYCallSDK(objc_getAssociatedObject, v8[0], g_data_0x88a268, r12);
    if (r14 != r8) goto label_0x056b80;
    r15 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88a268, 0, 1);
    r16 = DYMsg(v8[0], @selector(layer));
    r17 = DYMsg(r16, @selector(mask));
    r18 = DYMsg(r8, @selector(appliedLayerMask));
    if (r17 == r18) goto label_0x056bac;

label_0x056b80: ;
    r19 = DYMsg(self, @selector(slotVisualStates));
    r20 = DYMsg(r19, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r4) goto label_0x056a5c;
    goto label_0x056bdc;

label_0x056bac: ;
    r21 = DYMsg(r8, @selector(nativeLayerMask));
    r22 = DYMsg(v8[0], @selector(layer));
    r23 = DYMsg(r22, @selector(setMask:), r21);
    goto label_0x056b04;

label_0x056bdc: ;
    r24 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (r24) goto label_0x056a58;
    r25 = DYMsg(applySlotVisuals, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r25) goto label_0x056df0;

label_0x056c14: ;

label_0x056c18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x056c28;
    r26 = DYCallSDK(objc_enumerationMutation, applySlotVisuals);

label_0x056c28: ;
    r27 = DYMsg(self, @selector(slotVisualStates));
    r28 = DYMsg(r27, @selector(objectForKey:), v8[0]);
    if (r28) goto label_0x056d48;
    r29 = DYMsg(objc_getClass("TKKSChatSlotVisualState"), @selector(new));
    r30 = DYMsg(self, @selector(slotVisualStates));
    r31 = DYMsg(r30, @selector(setObject:forKey:), r29, v8[0]);
    r32 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r32, r29, v8[0]);
    if (!(r33 & 1)) goto label_0x056cdc;
    r34 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 1, 1));
    r35 = DYMsg(r29, @selector(setMask:), r34);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r37 = DYMsg(r29, @selector(mask));
    r38 = DYMsg(r37, @selector(setBackgroundColor:), r36);
    goto label_0x056d48;

label_0x056cdc: ;
    r39 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r40 = DYMsg(r29, @selector(setAppliedLayerMask:), r39);
    r41 = DYMsg(r29, @selector(appliedLayerMask));
    r42 = DYMsg(r41, @selector(setFrame:), CGRectMake(0.0, 0.0, 1, 1));
    r43 = DYMsg(r29, @selector(appliedLayerMask));
    r44 = DYMsg(r43, @selector(setOpacity:), r39);
    r45 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88a268, r29, 1);

label_0x056d48: ;
    r46 = DYMsg(r29, @selector(mask));
    if (!r46) goto label_0x056dcc;
    r47 = DYMsg(v8[0], @selector(maskView));
    r48 = DYMsg(r29, @selector(mask));
    if (r47 == r48) goto label_0x056dd4;
    r49 = DYMsg(v8[0], @selector(maskView));
    r50 = DYMsg(r29, @selector(setNativeMaskView:), r49);
    r51 = DYMsg(r29, @selector(mask));
    r52 = DYMsg(v8[0], @selector(setMaskView:), r51);
    goto label_0x056dd4;

label_0x056dcc: ;
    r53 = hook_or_fn_0x0590f0(v8[0]);
    if ((0 + 1) < r25) goto label_0x056c18;
    r54 = DYMsg(applySlotVisuals, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r54) goto label_0x056c14;

label_0x056df0: ;
    r55 = DYMsg(self, @selector(slotTouchOverrides));
    r56 = DYMsg(r55, @selector(allObjects));
    r57 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r57) goto label_0x056e9c;

label_0x056e34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x056e44;
    r58 = DYCallSDK(objc_enumerationMutation, r56);

label_0x056e44: ;
    r59 = DYMsg(inactiveControls, @selector(containsObject:), v8[0]);
    if ((r59 & 1)) goto label_0x056e84;
    r60 = DYMsg(v8[0], @selector(isUserInteractionEnabled));
    if ((r60 & 1)) goto label_0x056e68;
    r61 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 1);

label_0x056e68: ;
    r62 = DYMsg(self, @selector(slotTouchOverrides));
    r63 = DYMsg(r62, @selector(removeObject:), v8[0]);
    if ((0 + 1) < r57) goto label_0x056e38;
    r64 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r64) goto label_0x056e34;
    r65 = DYMsg(self, @selector(slotAccessibilityOverrides));
    r66 = DYMsg(r65, @selector(allObjects));
    r67 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (!r67) goto label_0x056f48;

label_0x056edc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x056eec;
    r68 = DYCallSDK(objc_enumerationMutation, r66);

label_0x056eec: ;
    r69 = DYMsg(inactiveControls, @selector(containsObject:), v8[0]);
    if ((r69 & 1)) goto label_0x056f30;
    r70 = DYMsg(v8[0], @selector(accessibilityElementsHidden));
    if (!r70) goto label_0x056f14;
    r71 = DYMsg(v8[0], @selector(setAccessibilityElementsHidden:), 0);

label_0x056f14: ;
    r72 = DYMsg(self, @selector(slotAccessibilityOverrides));
    r73 = DYMsg(r72, @selector(removeObject:), v8[0]);
    if ((0 + 1) < r67) goto label_0x056ee0;
    r74 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (r74) goto label_0x056edc;
    r75 = DYMsg(inactiveControls, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (!r75) goto label_0x056fe8;

label_0x056f68: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x056f78;
    r76 = DYCallSDK(objc_enumerationMutation, inactiveControls);

label_0x056f78: ;
    r77 = DYMsg(v8[0], @selector(isUserInteractionEnabled));
    if (!r77) goto label_0x056fa4;
    r78 = DYMsg(self, @selector(slotTouchOverrides));
    r79 = DYMsg(r78, @selector(addObject:), v8[0]);
    r80 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 0);

label_0x056fa4: ;
    r81 = DYMsg(v8[0], @selector(accessibilityElementsHidden));
    if ((r81 & 1)) goto label_0x056fd0;
    r82 = DYMsg(self, @selector(slotAccessibilityOverrides));
    r83 = DYMsg(r82, @selector(addObject:), v8[0]);
    r84 = DYMsg(v8[0], @selector(setAccessibilityElementsHidden:), 1);
    if ((0 + 1) < r75) goto label_0x056f6c;
    r85 = DYMsg(inactiveControls, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (r85) goto label_0x056f68;
    if (stack_chk_guard != v8) goto label_0x057008;
    return;

label_0x057008: ;

label_0x056b04: ;
label_0x056b0c: ;
label_0x056ba0: ;
label_0x056bf0: ;
label_0x056dd4: ;
label_0x056e38: ;
label_0x056e84: ;
label_0x056e9c: ;
label_0x056ee0: ;
label_0x056f30: ;
label_0x056f48: ;
label_0x056f6c: ;
label_0x056fd0: ;
label_0x056fe8: ;
    return;
}

// [0x05700c..0x05766c]
- (void)styleSendButton:(id)styleSendButton inView:(id)inView frame:(CGRect)frame light:(BOOL)light color:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(sendHitButton));
    if (r1 == styleSendButton) goto label_0x05709c;
    r2 = DYMsg(self, @selector(sendHitButton));
    if (!r2) goto label_0x057094;
    r3 = DYMsg(self, @selector(sendHitButton));
    r4 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88a270, 0, 1);
    r5 = DYMsg(self, @selector(setSendHitButton:), styleSendButton);

label_0x05709c: ;
    if (!inView) goto label_0x0570ac;
    r6 = DYCallSDK(CGRectIsEmpty);
    if (!r6) goto label_0x0570d8;

label_0x0570ac: ;
    r7 = DYMsg(self, @selector(sendGlass));
    r8 = DYMsg(r7, @selector(removeFromSuperview));
    return;

label_0x0570d8: ;
    r9 = DYMsg(r7, @selector(sendGlass));
    if (r9) goto label_0x057308;
    r10 = hook_or_fn_0x038560(r9, 26, 0, 0);
    if (!r10) goto label_0x057120;
    r11 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), 1);
    r12 = DYMsg(r11, @selector(setInteractive:), 1);
    goto label_0x057138;

label_0x057120: ;
    r13 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 8);
    r14 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r13);
    r15 = DYMsg(r7, @selector(setSendGlass:), r14);
    r16 = DYMsg(r7, @selector(sendGlass));
    r17 = DYMsg(r16, @selector(setUserInteractionEnabled:), 0);
    r18 = DYMsg(r7, @selector(sendGlass));
    r19 = DYMsg(r18, @selector(setAccessibilityElementsHidden:), 1);
    r20 = DYMsg(r7, @selector(sendGlass));
    r21 = DYMsg(r20, @selector(setTag:), 0xf0489);
    r22 = hook_or_fn_0x038560(r20, 26, 0, 0);
    if (!r22) goto label_0x0571e0;
    r23 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r24 = DYMsg(r7, @selector(sendGlass));
    r25 = DYMsg(r24, @selector(setCornerConfiguration:), r23);
    goto label_0x05720c;

label_0x0571e0: ;
    r26 = DYMsg(r7, @selector(sendGlass));
    r27 = DYMsg(r26, @selector(layer));
    r28 = DYMsg(r27, @selector(setMasksToBounds:), 1);
    r29 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r30 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"paperplane.fill", r29);
    r31 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r30);
    r32 = DYMsg(r7, @selector(setSendGlyph:), r31);
    r33 = DYMsg(r7, @selector(sendGlyph));
    r34 = DYMsg(r33, @selector(setContentMode:), 4);
    r35 = DYMsg(r7, @selector(sendGlyph));
    r36 = DYMsg(r35, @selector(setUserInteractionEnabled:), 0);
    r37 = DYMsg(r7, @selector(sendGlass));
    r38 = DYMsg(r37, @selector(contentView));
    r39 = DYMsg(r7, @selector(sendGlyph));
    r40 = DYMsg(r38, @selector(addSubview:), r39);

label_0x057308: ;
    r41 = DYMsg(r7, @selector(sendGlass));
    r42 = DYMsg(r41, @selector(superview));
    if (r42 == inView) goto label_0x057354;
    r43 = DYMsg(r7, @selector(sendGlass));
    r44 = DYMsg(inView, @selector(addSubview:), r43);

label_0x057354: ;
    r45 = DYMsg(inView, @selector(subviews));
    r46 = DYMsg(r45, @selector(lastObject));
    r47 = DYMsg(r7, @selector(sendGlass));
    if (r46 == r47) goto label_0x0573b4;
    r48 = DYMsg(r7, @selector(sendGlass));
    r49 = DYMsg(inView, @selector(bringSubviewToFront:), r48);

label_0x0573b4: ;
    r50 = DYMsg(r7, @selector(sendGlass));
    r51 = DYMsg(r50, @selector(frame));
    r52 = DYCallSDK(CGRectEqualToRect, r51);
    if ((r52 & 1)) goto label_0x0573f0;
    r53 = DYMsg(r7, @selector(sendGlass));
    r54 = DYMsg(r53, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0573f0: ;
    r55 = DYMsg(r7, @selector(sendGlyph));
    r56 = DYMsg(r55, @selector(frame));
    r57 = DYMsg(r7, @selector(sendGlass));
    r58 = DYMsg(r57, @selector(bounds));
    r59 = DYCallSDK(CGRectEqualToRect, r58);
    if ((r59 & 1)) goto label_0x05746c;
    r60 = DYMsg(r7, @selector(sendGlass));
    r61 = DYMsg(r60, @selector(bounds));
    r62 = DYMsg(r7, @selector(sendGlyph));
    r63 = DYMsg(r62, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x05746c: ;
    r64 = DYMsg(r7, @selector(sendGlass));
    r65 = DYMsg(r64, @selector(effect));
    r66 = DYMsg(objc_getClass("UIBlurEffect"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r65, r66);
    if (!(r67 & 1)) goto label_0x05751c;
    r68 = DYCallSDK(CGRectGetHeight, r64, r66);
    r69 = DYMsg(r7, @selector(sendGlass));
    r70 = DYMsg(r69, @selector(layer));
    r71 = DYMsg(r70, @selector(cornerRadius));
    if (d9 == (d0 * 0.5)) goto label_0x05751c;
    r72 = DYMsg(r7, @selector(sendGlass));
    r73 = DYMsg(r72, @selector(layer));
    r74 = DYMsg(r73, @selector(setCornerRadius:), d0);

label_0x05751c: ;
    if (!styleSendButton) goto label_0x057578;
    r75 = DYCallSDK(objc_getAssociatedObject, styleSendButton, g_data_0x88a270);
    r76 = DYMsg(r7, @selector(sendGlass));
    if (r75 == r76) goto label_0x057578;
    r77 = DYMsg(r7, @selector(sendGlass));
    r78 = DYCallSDK(objc_setAssociatedObject, styleSendButton, g_data_0x88a270, r77, 1);

label_0x057578: ;
    r79 = DYMsg(r7, @selector(sendGlass));
    r80 = DYMsg(r79, @selector(overrideUserInterfaceStyle));
    if (r80 == ((frame != 0) ? 1 : (1 + 1))) goto label_0x0575c4;
    r81 = DYMsg(r7, @selector(sendGlass));
    r82 = DYMsg(r81, @selector(setOverrideUserInterfaceStyle:), ((frame != 0) ? 1 : (1 + 1)));

label_0x0575c4: ;
    r83 = DYMsg(r7, @selector(sendGlyph));
    r84 = DYMsg(r83, @selector(tintColor));
    r85 = DYMsg(r84, @selector(isEqual:), light);
    if ((r85 & 1)) goto label_0x057610;
    r86 = DYMsg(r7, @selector(sendGlyph));
    r87 = DYMsg(r86, @selector(setTintColor:), light);
    r88 = DYMsg(styleSendButton, @selector(isEnabled));
    r89 = DYMsg(r7, @selector(sendGlyph));
    r90 = DYMsg(r89, @selector(alpha));
    if (d9 <= 0.01) goto label_0x0570c4;
    r91 = DYMsg(r7, @selector(sendGlyph));
    r92 = DYMsg(r91, @selector(setAlpha:), 0.01);
    goto label_0x0570c0;

label_0x057094: ;
label_0x0570c0: ;
label_0x0570c4: ;
label_0x057138: ;
label_0x05720c: ;
label_0x057610: ;
    return;
}

// [0x05766c..0x057a08]
- (void)anchorEmoji:(id)anchorEmoji voice:(id)voice trailing:(id)trailing spacing:(double)spacing inView:(id)inView capsule:(CGRect)capsule {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x138, local_0x150, local_0x20, local_0x60, local_0xa0, local_0xb8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(anchoredEmoji));
    if (r1) goto label_0x0576fc;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0576fc: ;
    r3 = DYMsg(self, @selector(anchoredVoice));
    if (r3) goto label_0x057728;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x057728: ;
    r5 = DYMsg(self, @selector(anchoredTrailingTool));
    if (r5) goto label_0x057764;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x057764: ;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x138, 3);
    if (r5) goto label_0x05778c;

label_0x05778c: ;
    if (r3) goto label_0x05779c;
    if (r1) goto label_0x0577a8;
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x150, 16);
    if (!r8) goto label_0x057840;

label_0x0577c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0577d8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x0577d8: ;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] != voice) goto label_0x05780c;
    goto label_0x057824;

label_0x05780c: ;
    if (v8[0] == trailing) goto label_0x057824;
    r11 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b1a0, 0, 1);
    if ((0 + 1) < r8) goto label_0x0577cc;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x150, 16);
    if (r12) goto label_0x0577c8;
    if (anchorEmoji) goto label_0x057864;
    r13 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x057864: ;
    if (v8) goto label_0x057888;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x057888: ;
    if ((*DYVal(v8))) goto label_0x0578a8;
    r15 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x0578a8: ;
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 3);
    if ((*DYVal(v8))) goto label_0x0578d0;

label_0x0578d0: ;
    if (!voice) goto label_0x0579f4;
    if (!anchorEmoji) goto label_0x0579fc;

label_0x0578dc: ;
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb8, 16);
    if (!r17) goto label_0x057978;

label_0x0578f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x057904;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x057904: ;
    r19 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r19) goto label_0x057958;
    r20 = DYCallSDK(objc_getAssociatedObject, v8[0], g_data_0x88b1a0);
    if (r20 == self) goto label_0x05795c;
    r21 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b1a0, self, 1);
    goto label_0x05795c;
    if ((0 + 1) < r17) goto label_0x0578f8;
    r22 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb8, 16);
    if (r22) goto label_0x0578f4;
    r23 = DYMsg(self, @selector(setAnchoredEmoji:), anchorEmoji);
    r24 = DYMsg(self, @selector(setAnchoredVoice:), voice);
    r25 = DYMsg(self, @selector(setAnchoredTrailingTool:), trailing);
    r26 = DYMsg(self, @selector(setToolHost:), spacing);
    r27 = DYMsg(self, @selector(setToolCapsule:), spacing);
    r28 = DYMsg(self, @selector(setToolSpacing:), spacing);
    r29 = DYMsg(self, @selector(realignDockTools));
    if (stack_chk_guard != 0x88b000) goto label_0x057a04;
    return;
    if (anchorEmoji) goto label_0x0578dc;
    goto label_0x0578dc;

label_0x057a04: ;

label_0x05779c: ;
label_0x0577a8: ;
label_0x0577cc: ;
label_0x057824: ;
label_0x057840: ;
label_0x0578f8: ;
label_0x057958: ;
label_0x05795c: ;
label_0x057978: ;
label_0x0579f4: ;
label_0x0579fc: ;
    return;
}

// [0x057a08..0x057b0c]
- (void)realignDockTools {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(toolHost));
    r2 = DYMsg(self, @selector(realigningTools));
    if ((r2 & 1)) goto label_0x057b00;
    if (!r1) goto label_0x057b00;
    r3 = DYMsg(self, @selector(toolCapsule));
    r4 = DYCallSDK(CGRectIsEmpty, r3, v30);
    if ((r4 & 1)) goto label_0x057b00;
    r5 = DYMsg(self, @selector(anchoredEmoji));
    r6 = hook_or_fn_0x058bd0(r5, v30);
    if (!((r6 == 0) ? DYVal(r5 ) : DYVal(r6))) goto label_0x057a94;
    r7 = DYMsg(((r6 == 0) ? DYVal(r5 ) : DYVal(r6)), @selector(bounds));
    r8 = DYMsg(((r6 == 0) ? DYVal(r5 ) : DYVal(r6)), @selector(convertRect:toView:), r1, v3);
    r9 = DYCallSDK(CGRectGetWidth, r8, v30, r1);
    goto label_0x057a98;

label_0x057a94: ;
    r10 = DYMsg(self, @selector(setRealigningTools:), 1);
    r11 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    r12 = DYMsg(self, @selector(setRealigningTools:), 0);

label_0x057b00: ;
    return;

label_0x057a98: ;
    return;
}

// [0x057b0c..0x057b1c]
- (void)nudgeButton:(id)nudgeButton dx:(double)dx dy:(double)dy {
    DYVal v5;
    DYMsg(self, @selector(nudgeButton:dx:dy:maxHorizontalShift:), nudgeButton, dx, dy, v5);
    return;
}

// [0x057b1c..0x057c64]
- (void)nudgeButton:(id)nudgeButton dx:(double)dx dy:(double)dy maxHorizontalShift:(double)maxHorizontalShift {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30;
    if (!nudgeButton) goto label_0x057c48;
    r1 = DYMsg(self, @selector(anchoredEmoji));
    if (nudgeButton == r1) goto label_0x057bb4;
    r2 = DYMsg(self, @selector(anchoredVoice));
    if (nudgeButton == r2) goto label_0x057bbc;
    r3 = DYMsg(self, @selector(anchoredTrailingTool));
    goto label_0x057bc0;
    goto label_0x057bc4;
    if (10 <= 0.3) goto label_0x057c08;
    if (10 <= 0.3) goto label_0x057c08;
    r4 = DYMsg(self[0xd0], @selector(containsObject:), nudgeButton);
    if (!r4) goto label_0x057c48;

label_0x057c08: ;
    r5 = DYMsg(self[0xd0], @selector(containsObject:), nudgeButton);
    if ((r5 & 1)) goto label_0x057c1c;
    r6 = DYMsg(self[0xd0], @selector(addObject:), nudgeButton);

label_0x057c1c: ;
    r7 = DYCallSDK(objc_setAssociatedObject, nudgeButton, g_data_0x88b1a8, kCFBooleanTrue, 1);
    r8 = DYCallSDK(CGAffineTransformMakeTranslation, r7, g_data_0x88b1a8, kCFBooleanTrue, 1);
    r9 = DYMsg(nudgeButton, @selector(transform));
    r10 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0, kCFBooleanTrue, 1);
    if ((r10 & 1)) goto label_0x057c48;
    r11 = DYMsg(nudgeButton, @selector(setTransform:), &local_0x30);
    return;

label_0x057bb4: ;
label_0x057bbc: ;
label_0x057bc0: ;
label_0x057bc4: ;
label_0x057c48: ;
    return;
}

// [0x057c64..0x057d38]
- (void)restoreNudgedButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x30, local_0x78;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self[0xd0], @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r2) goto label_0x057d18;

label_0x057cac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x057cbc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x057cbc: ;
    r4 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b1a8, 0, 1);
    if (!v8[0]) goto label_0x057ce0;
    r5 = DYMsg(v8[0], @selector(transform));
    goto label_0x057ce4;
    r6 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x0, g_data_0x88b1a8, 0, 1);
    if ((r6 & 1)) goto label_0x057d00;
    r7 = DYMsg(v8[0], @selector(setTransform:), &local_0x0);
    if ((0 + 1) < r2) goto label_0x057cb0;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r8) goto label_0x057cac;
    r9 = DYMsg(self[0xd0], @selector(removeAllObjects));
    if (stack_chk_guard != &local_0x0) goto label_0x057d34;
    return;

label_0x057d34: ;

label_0x057cb0: ;
label_0x057ce0: ;
label_0x057ce4: ;
label_0x057d00: ;
label_0x057d18: ;
    return;
}

// [0x057d38..0x057f9c]
- (void)setBackingForView:(id)backingForView color:(id)color hide:(BOOL)hide clearBorder:(BOOL)clearBorder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    double d8 = 0.0;
    if (!backingForView) goto label_0x057f8c;
    r1 = DYMsg(self, @selector(nativeBackings));
    r2 = DYMsg(r1, @selector(objectForKey:), backingForView);
    if (r2) goto label_0x057db0;
    r3 = DYMsg(DYMsg(objc_getClass("TKKSChatBackingState"), @selector(alloc)), @selector(init));
    r4 = DYMsg(self, @selector(nativeBackings));
    r5 = DYMsg(r4, @selector(setObject:forKey:), r3, backingForView);

label_0x057db0: ;
    r6 = DYMsg(backingForView, @selector(layer));
    r7 = DYMsg(r6, @selector(backgroundColor));
    r8 = DYMsg(r3, @selector(appliedColor));
    if (!r8) goto label_0x057e18;
    r9 = DYMsg(backingForView, @selector(backgroundColor));
    r10 = DYMsg(r3, @selector(appliedColor));
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if ((r11 & 1)) goto label_0x057e34;

label_0x057e18: ;
    r12 = DYMsg(backingForView, @selector(backgroundColor));
    r13 = DYMsg(r3, @selector(setNativeColor:), r12);

label_0x057e34: ;
    r14 = DYMsg(r3, @selector(appliedColor));
    if (!r14) goto label_0x057e6c;
    r15 = DYMsg(r3, @selector(appliedLayerColor));
    r16 = hook_or_fn_0x058ba8(r7, r15);
    if ((r16 & 1)) goto label_0x057e74;
    r17 = DYMsg(r3, @selector(setNativeLayerColor:), r7);

label_0x057e74: ;
    r18 = DYMsg(backingForView, @selector(backgroundColor));
    r19 = DYMsg(r18, @selector(isEqual:), color);
    if ((r19 & 1)) goto label_0x057e94;
    r20 = DYMsg(backingForView, @selector(setBackgroundColor:), color);

label_0x057e94: ;
    r21 = DYMsg(backingForView, @selector(layer));
    r22 = DYMsg(r21, @selector(backgroundColor));
    r23 = DYMsg(color, @selector(CGColor));
    r24 = hook_or_fn_0x058ba8(r22, r23);
    if ((r24 & 1)) goto label_0x057ee4;
    r25 = DYMsg(color, @selector(CGColor));
    r26 = DYMsg(backingForView, @selector(layer));
    r27 = DYMsg(r26, @selector(setBackgroundColor:), r25);
    r28 = DYMsg(r3, @selector(setAppliedColor:), color);
    r29 = DYMsg(backingForView, @selector(layer));
    r30 = DYMsg(r29, @selector(backgroundColor));
    r31 = DYMsg(r3, @selector(setAppliedLayerColor:), r30);
    if (!clearBorder) goto label_0x057f70;
    r32 = DYMsg(backingForView, @selector(layer));
    r33 = DYMsg(r32, @selector(borderWidth));
    if (d8 == 0.0) goto label_0x057f70;
    r34 = DYMsg(backingForView, @selector(layer));
    r35 = DYMsg(r34, @selector(borderWidth));
    r36 = DYMsg(r3, @selector(setNativeBorderWidth:), r30);
    r37 = DYMsg(r3, @selector(setOwnsBorder:), 1);
    r38 = DYMsg(backingForView, @selector(layer));
    r39 = DYMsg(r38, @selector(setBorderWidth:), 0.0);

label_0x057f70: ;
    if (!hide) goto label_0x057f88;
    r40 = DYMsg(backingForView, @selector(isHidden));
    if ((r40 & 1)) goto label_0x057f88;
    r41 = DYMsg(r3, @selector(setOwnsVisibility:), 1);
    r42 = DYMsg(backingForView, @selector(setHidden:), 1);
    return;

label_0x057e6c: ;
label_0x057ee4: ;
label_0x057f88: ;
label_0x057f8c: ;
    return;
}

// [0x057f9c..0x058168]
- (void)restoreNativeBackingForView:(id)restoreNativeBackingForView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d0 = 0.0, d8 = 0.0;
    if (!restoreNativeBackingForView) goto label_0x05815c;
    r1 = DYMsg(self, @selector(nativeBackings));
    r2 = DYMsg(r1, @selector(objectForKey:), restoreNativeBackingForView);
    if (!r2) goto label_0x058158;
    r3 = DYMsg(restoreNativeBackingForView, @selector(layer));
    r4 = DYMsg(r3, @selector(backgroundColor));
    r5 = DYMsg(r2, @selector(appliedLayerColor));
    r6 = hook_or_fn_0x058ba8(r4, r5, restoreNativeBackingForView);
    r7 = DYMsg(restoreNativeBackingForView, @selector(backgroundColor));
    r8 = DYMsg(r2, @selector(appliedColor));
    r9 = DYMsg(r7, @selector(isEqual:), r8);
    if (!r9) goto label_0x05806c;
    r10 = DYMsg(r2, @selector(nativeColor));
    r11 = DYMsg(restoreNativeBackingForView, @selector(setBackgroundColor:), r10);

label_0x05806c: ;
    if (!(r6 & 1)) goto label_0x058088;
    r12 = DYMsg(r2, @selector(nativeLayerColor));
    goto label_0x058090;

label_0x058090: ;
    r13 = DYMsg(restoreNativeBackingForView, @selector(layer));
    r14 = DYMsg(r13, @selector(backgroundColor));
    r15 = hook_or_fn_0x058ba8(r14, r4);
    if ((r15 & 1)) goto label_0x0580cc;
    r16 = DYMsg(restoreNativeBackingForView, @selector(layer));
    r17 = DYMsg(r16, @selector(setBackgroundColor:), r4);

label_0x0580cc: ;
    r18 = DYMsg(r2, @selector(ownsBorder));
    if (!r18) goto label_0x058120;
    r19 = DYMsg(restoreNativeBackingForView, @selector(layer));
    r20 = DYMsg(r19, @selector(borderWidth));
    if (d8 != 0.0) goto label_0x058120;
    r21 = DYMsg(r2, @selector(nativeBorderWidth));
    r22 = DYMsg(restoreNativeBackingForView, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), d0);

label_0x058120: ;
    r24 = DYMsg(r2, @selector(ownsVisibility));
    if (!r24) goto label_0x058138;
    r25 = DYMsg(restoreNativeBackingForView, @selector(isHidden));
    if (!r25) goto label_0x058138;
    r26 = DYMsg(restoreNativeBackingForView, @selector(setHidden:), 0);

label_0x058138: ;
    r27 = DYMsg(self, @selector(nativeBackings));
    r28 = DYMsg(r27, @selector(removeObjectForKey:), restoreNativeBackingForView);

label_0x05815c: ;
    return;

label_0x058088: ;
label_0x058158: ;
    return;
}

// [0x058168..0x0582f0]
- (void)updateVoiceBackings:(id)updateVoiceBackings {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(voiceBackings));
    r2 = DYMsg(r1, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r3) goto label_0x058214;

label_0x0581b8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0581c8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x0581c8: ;
    r5 = DYMsg(updateVoiceBackings, @selector(containsObject:), v8[0]);
    if ((r5 & 1)) goto label_0x058200;
    r6 = DYMsg(self, @selector(restoreNativeBackingForView:), v8[0]);
    r7 = DYMsg(self, @selector(voiceBackings));
    r8 = DYMsg(r7, @selector(removeObject:), v8[0]);
    if ((0 + 1) < r3) goto label_0x0581bc;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r9) goto label_0x0581b8;
    r10 = DYMsg(updateVoiceBackings, @selector(count));
    if (!r10) goto label_0x058254;
    r11 = DYMsg(self, @selector(voiceBackings));
    if (r11) goto label_0x058254;
    r12 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r13 = DYMsg(self, @selector(setVoiceBackings:), r12);
    r14 = DYMsg(updateVoiceBackings, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r14) goto label_0x0582d4;

label_0x05826c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05827c;
    r15 = DYCallSDK(objc_enumerationMutation, updateVoiceBackings);
    r16 = DYMsg(self, @selector(voiceBackings));
    r17 = DYMsg(r16, @selector(addObject:), (*DYVal(v8))[0]);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r19 = DYMsg(self, @selector(setBackingForView:color:hide:clearBorder:), (*DYVal(v8))[0], r18, 0, 1);
    if ((0 + 1) < r14) goto label_0x058270;
    r20 = DYMsg(updateVoiceBackings, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r20) goto label_0x05826c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0582ec;
    return;

label_0x0582ec: ;

label_0x0581bc: ;
label_0x058200: ;
label_0x058214: ;
label_0x058254: ;
label_0x058270: ;
label_0x05827c: ;
label_0x0582d4: ;
    return;
}

// [0x0582f0..0x0583a4]
- (void)restoreNativeBackings {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(voiceBackings));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    r3 = DYMsg(self, @selector(nativeBackings));
    r4 = DYMsg(r3, @selector(keyEnumerator));
    r5 = DYMsg(r4, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x05838c;

label_0x058360: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x058370;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(self, @selector(restoreNativeBackingForView:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x058364;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x058360;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0583a0;
    return;

label_0x0583a0: ;

label_0x058364: ;
label_0x058370: ;
label_0x05838c: ;
    return;
}

// [0x0583a4..0x0583e0]
- (void)pauseDockButtonOffsets {
    DYVal r1;
    DYVal v6, v7;
    r1 = DYMsg(self, @selector(anchorEmoji:voice:trailing:spacing:inView:capsule:), 0, 0, 0, 0, v6, v7);
    DYMsg(self, @selector(restoreNudgedButtons));
    return;
}

// [0x0583e0..0x0584a8]
- (void)hideAllDecorations {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v6;
    r1 = DYMsg(self, @selector(inkEditor));
    r2 = hook_or_fn_0x0588d8(r1);
    r3 = DYMsg(self, @selector(setInkEditor:), 0);
    r4 = DYMsg(objc_getClass("NSSet"), @selector(set));
    r5 = DYMsg(objc_getClass("NSSet"), @selector(set));
    r6 = DYMsg(self, @selector(applySlotVisuals:inactiveControls:), r4, r5);
    r7 = DYMsg(self, @selector(styleSendButton:inView:frame:light:color:), 0, 0, 0, 0, v6);
    r8 = DYMsg(self, @selector(pauseDockButtonOffsets));
    r9 = DYMsg(self, @selector(restoreNativeBackings));
    r10 = DYMsg(self[0x18], @selector(setHidden:), 1);
    r11 = DYMsg(self[0x20], @selector(setHidden:), 1);
    r12 = DYMsg(self[0x28], @selector(setHidden:), 1);
    DYMsg(self[0xc8], @selector(setHidden:), 1);
    return;
}

// [0x0584a8..0x0584bc]
- (id)inkEditor {
    return self->_inkEditor;
}

// [0x0584bc..0x0584c0]
- (void)setInkEditor:(id)inkEditor {
    self->_inkEditor = inkEditor;
    return;
}

// [0x0584c0..0x0584c4]
- (id)mainGlass {
    return self->_mainGlass;
}

// [0x0584c4..0x0584e0]
- (void)setMainGlass:(id)mainGlass {
    self->_mainGlass = mainGlass;
    return;
}

// [0x0584e0..0x0584e4]
- (id)leftOrbGlass {
    return self->_leftOrbGlass;
}

// [0x0584e4..0x058500]
- (void)setLeftOrbGlass:(id)leftOrbGlass {
    self->_leftOrbGlass = leftOrbGlass;
    return;
}

// [0x058500..0x058504]
- (id)rightOrbGlass {
    return self->_rightOrbGlass;
}

// [0x058504..0x058520]
- (void)setRightOrbGlass:(id)rightOrbGlass {
    self->_rightOrbGlass = rightOrbGlass;
    return;
}

// [0x058520..0x058524]
- (id)slotVisualStates {
    return self->_slotVisualStates;
}

// [0x058524..0x058540]
- (void)setSlotVisualStates:(id)slotVisualStates {
    self->_slotVisualStates = slotVisualStates;
    return;
}

// [0x058540..0x058544]
- (id)slotTouchOverrides {
    return self->_slotTouchOverrides;
}

// [0x058544..0x058560]
- (void)setSlotTouchOverrides:(id)slotTouchOverrides {
    self->_slotTouchOverrides = slotTouchOverrides;
    return;
}

// [0x058560..0x058564]
- (id)slotAccessibilityOverrides {
    return self->_slotAccessibilityOverrides;
}

// [0x058564..0x058580]
- (void)setSlotAccessibilityOverrides:(id)slotAccessibilityOverrides {
    self->_slotAccessibilityOverrides = slotAccessibilityOverrides;
    return;
}

// [0x058580..0x058584]
- (id)sendGlass {
    return self->_sendGlass;
}

// [0x058584..0x0585a0]
- (void)setSendGlass:(id)sendGlass {
    self->_sendGlass = sendGlass;
    return;
}

// [0x0585a0..0x0585a4]
- (id)sendGlyph {
    return self->_sendGlyph;
}

// [0x0585a4..0x0585c0]
- (void)setSendGlyph:(id)sendGlyph {
    self->_sendGlyph = sendGlyph;
    return;
}

// [0x0585c0..0x0585d4]
- (id)sendHitButton {
    return self->_sendHitButton;
}

// [0x0585d4..0x0585d8]
- (void)setSendHitButton:(id)sendHitButton {
    self->_sendHitButton = sendHitButton;
    return;
}

// [0x0585d8..0x0585ec]
- (id)observedIdlePlus {
    return self->_observedIdlePlus;
}

// [0x0585ec..0x0585f0]
- (void)setObservedIdlePlus:(id)observedIdlePlus {
    self->_observedIdlePlus = observedIdlePlus;
    return;
}

// [0x0585f0..0x058604]
- (id)actionPlus {
    return self->_actionPlus;
}

// [0x058604..0x058608]
- (void)setActionPlus:(id)actionPlus {
    self->_actionPlus = actionPlus;
    return;
}

// [0x058608..0x05861c]
- (id)actionSend {
    return self->_actionSend;
}

// [0x05861c..0x058620]
- (void)setActionSend:(id)actionSend {
    self->_actionSend = actionSend;
    return;
}

// [0x058620..0x058634]
- (id)buttonLayout {
    return self->_buttonLayout;
}

// [0x058634..0x058638]
- (void)setButtonLayout:(id)buttonLayout {
    self->_buttonLayout = buttonLayout;
    return;
}

// [0x058638..0x05863c]
- (id)lastComposerLog {
    return self->_lastComposerLog;
}

// [0x05863c..0x058640]
- (void)setLastComposerLog:(id)lastComposerLog {
    self->_lastComposerLog = lastComposerLog;
    return;
}

// [0x058640..0x058644]
- (NSUInteger)composerLogCount {
    return self->_composerLogCount;
}

// [0x058644..0x058648]
- (void)setComposerLogCount:(NSUInteger)composerLogCount {
    self->_composerLogCount = composerLogCount;
    return;
}

// [0x058648..0x05864c]
- (id)nativeBackings {
    return self->_nativeBackings;
}

// [0x05864c..0x058668]
- (void)setNativeBackings:(id)nativeBackings {
    self->_nativeBackings = nativeBackings;
    return;
}

// [0x058668..0x05866c]
- (BOOL)emojiPanelOpen {
    return self->_emojiPanelOpen;
}

// [0x05866c..0x058670]
- (void)setEmojiPanelOpen:(BOOL)emojiPanelOpen {
    self->_emojiPanelOpen = emojiPanelOpen;
    return;
}

// [0x058670..0x058674]
- (id)voiceBackings {
    return self->_voiceBackings;
}

// [0x058674..0x058690]
- (void)setVoiceBackings:(id)voiceBackings {
    self->_voiceBackings = voiceBackings;
    return;
}

// [0x058690..0x0586a4]
- (id)anchoredEmoji {
    return self->_anchoredEmoji;
}

// [0x0586a4..0x0586a8]
- (void)setAnchoredEmoji:(id)anchoredEmoji {
    self->_anchoredEmoji = anchoredEmoji;
    return;
}

// [0x0586a8..0x0586bc]
- (id)anchoredVoice {
    return self->_anchoredVoice;
}

// [0x0586bc..0x0586c0]
- (void)setAnchoredVoice:(id)anchoredVoice {
    self->_anchoredVoice = anchoredVoice;
    return;
}

// [0x0586c0..0x0586d4]
- (id)anchoredTrailingTool {
    return self->_anchoredTrailingTool;
}

// [0x0586d4..0x0586d8]
- (void)setAnchoredTrailingTool:(id)anchoredTrailingTool {
    self->_anchoredTrailingTool = anchoredTrailingTool;
    return;
}

// [0x0586d8..0x0586dc]
- (double)toolSpacing {
    return self->_toolSpacing;
}

// [0x0586dc..0x0586e0]
- (void)setToolSpacing:(double)toolSpacing {
    self->_toolSpacing = toolSpacing;
    return;
}

// [0x0586e0..0x0586f8]
- (id)toolHost {
    return self->_toolHost;
}

// [0x0586f8..0x058704]
- (void)setToolHost:(id)toolHost {
    self->_toolHost = toolHost;
    return;
}

// [0x058704..0x058710]
- (CGRect)toolCapsule {
    return self->_toolCapsule;
}

// [0x058710..0x05871c]
- (void)setToolCapsule:(CGRect)toolCapsule {
    self->_toolCapsule = toolCapsule;
    return;
}

// [0x05871c..0x058720]
- (BOOL)realigningTools {
    return self->_realigningTools;
}

// [0x058720..0x058724]
- (void)setRealigningTools:(BOOL)realigningTools {
    self->_realigningTools = realigningTools;
    return;
}

// [0x058724..0x058728]
- (id)avatarBadgeView {
    return self->_avatarBadgeView;
}

// [0x058728..0x058744]
- (void)setAvatarBadgeView:(id)avatarBadgeView {
    self->_avatarBadgeView = avatarBadgeView;
    return;
}

// [0x058744..0x058748]
- (id)nudgedButtons {
    return self->_nudgedButtons;
}

// [0x058748..0x058764]
- (void)setNudgedButtons:(id)nudgedButtons {
    self->_nudgedButtons = nudgedButtons;
    return;
}

// [0x058764..0x058768]
- (id)loadedSelfAvatarURL {
    return self->_loadedSelfAvatarURL;
}

// [0x058768..0x05876c]
- (void)setLoadedSelfAvatarURL:(id)loadedSelfAvatarURL {
    self->_loadedSelfAvatarURL = loadedSelfAvatarURL;
    return;
}

// [0x05876c..0x058780]
- (id)spacingTable {
    return self->_spacingTable;
}

// [0x058780..0x058784]
- (void)setSpacingTable:(id)spacingTable {
    self->_spacingTable = spacingTable;
    return;
}

// [0x058784..0x058788]
- (double)nativeTailTopInset {
    return self->_nativeTailTopInset;
}

// [0x058788..0x05878c]
- (void)setNativeTailTopInset:(double)nativeTailTopInset {
    self->_nativeTailTopInset = nativeTailTopInset;
    return;
}

// [0x05878c..0x058790]
- (double)appliedTailTopInset {
    return self->_appliedTailTopInset;
}

// [0x058790..0x058794]
- (void)setAppliedTailTopInset:(double)appliedTailTopInset {
    self->_appliedTailTopInset = appliedTailTopInset;
    return;
}

// [0x058794..0x058798]
- (BOOL)hasAppliedTailTopInset {
    return self->_hasAppliedTailTopInset;
}

// [0x058798..0x05879c]
- (void)setHasAppliedTailTopInset:(BOOL)hasAppliedTailTopInset {
    self->_hasAppliedTailTopInset = hasAppliedTailTopInset;
    return;
}

// [0x05879c..0x0587a0]
- (double)nativeBottomInset {
    return self->_nativeBottomInset;
}

// [0x0587a0..0x0587a4]
- (void)setNativeBottomInset:(double)nativeBottomInset {
    self->_nativeBottomInset = nativeBottomInset;
    return;
}

// [0x0587a4..0x0587a8]
- (double)appliedBottomInset {
    return self->_appliedBottomInset;
}

// [0x0587a8..0x0587ac]
- (void)setAppliedBottomInset:(double)appliedBottomInset {
    self->_appliedBottomInset = appliedBottomInset;
    return;
}

// [0x0587ac..0x0587b0]
- (BOOL)hasAppliedBottomInset {
    return self->_hasAppliedBottomInset;
}

// [0x0587b0..0x0587b4]
- (void)setHasAppliedBottomInset:(BOOL)hasAppliedBottomInset {
    self->_hasAppliedBottomInset = hasAppliedBottomInset;
    return;
}

// [0x0587b4..0x0587b8]
- (BOOL)hasFoldedTail {
    return self->_hasFoldedTail;
}

// [0x0587b8..0x0587bc]
- (void)setHasFoldedTail:(BOOL)hasFoldedTail {
    self->_hasFoldedTail = hasFoldedTail;
    return;
}

// [0x0587bc..0x0587c0]
- (BOOL)applyingTailLayout {
    return self->_applyingTailLayout;
}

// [0x0587c0..0x0587c4]
- (void)setApplyingTailLayout:(BOOL)applyingTailLayout {
    self->_applyingTailLayout = applyingTailLayout;
    return;
}

// [0x0587c4..0x0587cc]
- (double)lastTailRepairTime {
    return self->_lastTailRepairTime;
}

// [0x0587cc..0x0587d4]
- (void)setLastTailRepairTime:(double)lastTailRepairTime {
    self->_lastTailRepairTime = lastTailRepairTime;
    return;
}

// [0x0587d4..0x0587d8]
- (id)tailViewportViews {
    return self->_tailViewportViews;
}

// [0x0587d8..0x0587f8]
- (void)setTailViewportViews:(id)tailViewportViews {
    *(self + 0x110) = tailViewportViews;
    return;
}

// [0x0587f8..0x0587fc]
- (id)nativeTailViewportFrames {
    return self->_nativeTailViewportFrames;
}

// [0x0587fc..0x058818]
- (void)setNativeTailViewportFrames:(id)nativeTailViewportFrames {
    self->_nativeTailViewportFrames = nativeTailViewportFrames;
    return;
}

// [0x058818..0x05881c]
- (id)appliedTailViewportFrames {
    return self->_appliedTailViewportFrames;
}

// [0x05881c..0x05883c]
- (void)setAppliedTailViewportFrames:(id)appliedTailViewportFrames {
    *(self + 0x120) = appliedTailViewportFrames;
    return;
}

// [0x05883c..0x058840]
- (BOOL)didLogTailSpacing {
    return self->_didLogTailSpacing;
}

// [0x058840..0x058844]
- (void)setDidLogTailSpacing:(BOOL)didLogTailSpacing {
    self->_didLogTailSpacing = didLogTailSpacing;
    return;
}


@end
