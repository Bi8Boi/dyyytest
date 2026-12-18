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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b1e0, arg2, arg3);
    if (!r1) goto label_0x058ad8;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b1e0, 0, 1);
    r3 = [(id)arg0 tintColor];
    r4 = [(id)r1 ink];
    r5 = [(id)r3 isEqual:r4];
    if (!r5) goto label_0x058964;
    r6 = [(id)r1 nativeTint];
    r7 = [(id)arg0 setTintColor:r6];

label_0x058964: ;
    r8 = [(id)arg0 backgroundColor];
    r9 = [UIColor clearColor];
    r10 = [(id)r8 isEqual:r9];
    if (!r10) goto label_0x0589b0;
    r11 = [(id)r1 nativeBackground];
    r12 = [(id)arg0 setBackgroundColor:r11];

label_0x0589b0: ;
    r13 = [(id)arg0 markedTextRange];
    if (r13) goto label_0x058ad8;
    r14 = [(id)arg0 hasText];
    if (!(r14 & 1)) goto label_0x058a48;
    r15 = [(id)arg0 textStorage];
    r16 = [(id)r15 beginEditing];
    r17 = [(id)r15 length];
    r18 = [(id)r15 enumerateAttribute:(*NSForegroundColorAttributeName) inRange:0 options:r17 usingBlock:0];
    r19 = [(id)r15 endEditing];
    goto label_0x058a90;

label_0x058a48: ;
    r20 = [(id)arg0 textColor];
    r21 = [(id)r1 ink];
    r22 = [(id)r20 isEqual:r21];
    if (!r22) goto label_0x058a94;
    r23 = [(id)r1 nativeText];
    r24 = [(id)arg0 setTextColor:r23];

label_0x058a94: ;
    r25 = [(id)arg0 typingAttributes];
    r26 = [(id)r25 mutableCopy];
    r27 = [(id)r1 nativeTyping];
    r28 = [(id)r26 setObject:r27 forKeyedSubscript:(*NSForegroundColorAttributeName)];
    r29 = [(id)arg0 setTypingAttributes:r26];
    return arg0;

label_0x058a90: ;
label_0x058ad8: ;
    return (DYVal)DYVal();
}

// [0x058ae8..0x058ba8]
DYVal hook_or_fn_0x058ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [arg0[0x20] ink];
    r2 = [(id)arg1 isEqual:r1];
    if (!r2) goto label_0x058b84;
    r3 = [arg0[0x20] nativeText];
    if (!r3) goto label_0x058b8c;
    r4 = [arg0[0x20] nativeText];
    r5 = [arg0[0x28] addAttribute:(*NSForegroundColorAttributeName) value:r4 range:arg2];
    return r4;

label_0x058b84: ;
    return v0;
    return [arg0[0x28] removeAttribute:(*NSForegroundColorAttributeName) range:arg2];

label_0x058b8c: ;
    return (DYVal)DYVal();
}

// [0x058ba8..0x058bd0]
DYVal hook_or_fn_0x058ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0 == arg1) goto label_0x058bc8;
    if (!arg0) goto label_0x058bcc;
    if (!arg1) goto label_0x058bcc;
    return DY_SDK_CALL(CGColorEqualToColor, arg0, arg1, arg2, arg3);

label_0x058bc8: ;

label_0x058bcc: ;
    return v0;
}

// [0x058bd0..0x058d18] // Refs: TKKSRuntime, UIButton, UIImageView
DYVal hook_or_fn_0x058bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d0 = 0.0, d8 = 0.0;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"imageContentView"]];
    r2 = [UIImageView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg0, @[@"imageContentView"]);
    if (!(r3 & 1)) goto label_0x058c88;
    r4 = [(id)r1 image];
    if (!r4) goto label_0x058c84;
    r5 = [(id)r1 isHidden];
    if ((r5 & 1)) goto label_0x058c84;
    r6 = [(id)r1 alpha];
    if (d0 <= 0.05) goto label_0x058c84;
    r7 = [(id)r1 isDescendantOfView:arg0];
    if (!r7) goto label_0x058c84;
    r8 = [(id)r1 bounds];
    r9 = DY_SDK_CALL(CGRectGetWidth, r8, r2, arg0, @[@"imageContentView"]);
    if (d0 <= 6) goto label_0x058c84;
    r10 = [(id)r1 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, r2, arg0, @[@"imageContentView"]);
    if (d8 <= 6) goto label_0x058c88;
    goto label_0x058d04;
    r12 = [UIButton class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r12, arg0, @[@"imageContentView"]);
    if (!(r13 & 1)) goto label_0x058cf4;
    r14 = [(id)arg0 imageView];
    r15 = [(id)r14 image];
    if (!r15) goto label_0x058cfc;
    r16 = [(id)r14 isHidden];
    if ((r16 & 1)) goto label_0x058cfc;
    r17 = [(id)r14 alpha];
    if (d0 <= 0.05) goto label_0x058cfc;
    r18 = [(id)r14 bounds];
    r19 = DY_SDK_CALL(CGRectIsEmpty, r18, r12, arg0, @[@"imageContentView"]);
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
    r1 = [super init];
    if (!r1) goto label_0x0569b4;
    r2 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0xd0) = r2;
    r3 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x30) = r3;
    r4 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x38) = r4;
    r5 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x40) = r5;
    r6 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x90) = r6;
    r7 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    *(r1 + 0x18) = r7;
    r8 = [r1[0x18] setUserInteractionEnabled:0];
    r9 = [r1[0x18] setInteractiveGlass:1];
    r10 = [r1[0x18] setCapsuleShape:1];
    r11 = [r1[0x18] setTag:0xf0489];
    r12 = [[TKKSGlassCardView alloc] initWithCornerRadius:0xf0489 tintAlpha:v3];
    *(r1 + 0x20) = r12;
    r13 = [r1[0x20] setUserInteractionEnabled:0];
    r14 = [r1[0x20] setInteractiveGlass:1];
    r15 = [r1[0x20] setCapsuleShape:1];
    r16 = [r1[0x20] setTag:0xf0489];
    r17 = [r1[0x20] setHidden:1];
    r18 = [[TKKSGlassCardView alloc] initWithCornerRadius:1 tintAlpha:v3];
    *(r1 + 0x28) = r18;
    r19 = [r1[0x28] setUserInteractionEnabled:0];
    r20 = [r1[0x28] setInteractiveGlass:1];
    r21 = [r1[0x28] setCapsuleShape:1];
    r22 = [r1[0x28] setTag:0xf0489];
    r23 = [r1[0x28] setHidden:1];
    r24 = [[UIImageView alloc] init];
    *(r1 + 0xc8) = r24;
    r25 = [r1[0xc8] setContentMode:2];
    r26 = [r1[0xc8] setClipsToBounds:1];
    r27 = [r1[0xc8] layer];
    r28 = [(id)r27 setBorderWidth:1];
    r29 = [r1[0xc8] setUserInteractionEnabled:0];
    r30 = [r1[0xc8] setTag:0xf0489];
    r31 = [r1[0xc8] setHidden:1];
    r32 = [r1[0x18] contentView];
    r33 = [(id)r32 addSubview:r1[0xc8]];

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
    r1 = [self slotVisualStates];
    r2 = [(id)r1 keyEnumerator];
    r3 = [(id)r2 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x056bf0;

label_0x056a58: ;

label_0x056a5c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x056a6c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x056a6c: ;
    r6 = [applySlotVisuals containsObject:v8[0]];
    if ((r6 & 1)) goto label_0x056ba0;
    r7 = [self slotVisualStates];
    r8 = [(id)r7 objectForKey:v8[0]];
    r9 = [(id)r8 mask];
    if (!r9) goto label_0x056b0c;
    r10 = [v8[0] maskView];
    r11 = [(id)r8 mask];
    if (r10 != r11) goto label_0x056b80;
    r12 = [(id)r8 nativeMaskView];
    r13 = [v8[0] setMaskView:r12];
    goto label_0x056b80;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], g_data_0x88a268, r12);
    if (r14 != r8) goto label_0x056b80;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88a268, 0, 1);
    r16 = [v8[0] layer];
    r17 = [(id)r16 mask];
    r18 = [(id)r8 appliedLayerMask];
    if (r17 == r18) goto label_0x056bac;

label_0x056b80: ;
    r19 = [self slotVisualStates];
    r20 = [(id)r19 removeObjectForKey:v8[0]];
    if ((0 + 1) < r4) goto label_0x056a5c;
    goto label_0x056bdc;

label_0x056bac: ;
    r21 = [(id)r8 nativeLayerMask];
    r22 = [v8[0] layer];
    r23 = [(id)r22 setMask:r21];
    goto label_0x056b04;

label_0x056bdc: ;
    r24 = [(id)r3 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x056a58;
    r25 = [applySlotVisuals countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (!r25) goto label_0x056df0;

label_0x056c14: ;

label_0x056c18: ;
    if ((*v8) == (*v8)) goto label_0x056c28;
    r26 = DY_SDK_CALL(objc_enumerationMutation, applySlotVisuals);

label_0x056c28: ;
    r27 = [self slotVisualStates];
    r28 = [(id)r27 objectForKey:v8[0]];
    if (r28) goto label_0x056d48;
    r29 = [TKKSChatSlotVisualState new];
    r30 = [self slotVisualStates];
    r31 = [(id)r30 setObject:r29 forKey:v8[0]];
    r32 = [UIVisualEffectView class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r32, r29, v8[0]);
    if (!(r33 & 1)) goto label_0x056cdc;
    r34 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 1, 1)];
    r35 = [(id)r29 setMask:r34];
    r36 = [UIColor clearColor];
    r37 = [(id)r29 mask];
    r38 = [(id)r37 setBackgroundColor:r36];
    goto label_0x056d48;

label_0x056cdc: ;
    r39 = CALayer.layer;
    r40 = [(id)r29 setAppliedLayerMask:r39];
    r41 = [(id)r29 appliedLayerMask];
    r42 = [(id)r41 setFrame:CGRectMake(0.0, 0.0, 1, 1)];
    r43 = [(id)r29 appliedLayerMask];
    r44 = [(id)r43 setOpacity:r39];
    r45 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88a268, r29, 1);

label_0x056d48: ;
    r46 = [(id)r29 mask];
    if (!r46) goto label_0x056dcc;
    r47 = [v8[0] maskView];
    r48 = [(id)r29 mask];
    if (r47 == r48) goto label_0x056dd4;
    r49 = [v8[0] maskView];
    r50 = [(id)r29 setNativeMaskView:r49];
    r51 = [(id)r29 mask];
    r52 = [v8[0] setMaskView:r51];
    goto label_0x056dd4;

label_0x056dcc: ;
    r53 = hook_or_fn_0x0590f0(v8[0]);
    if ((0 + 1) < r25) goto label_0x056c18;
    r54 = [applySlotVisuals countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (r54) goto label_0x056c14;

label_0x056df0: ;
    r55 = [self slotTouchOverrides];
    r56 = [(id)r55 allObjects];
    r57 = [(id)r56 countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (!r57) goto label_0x056e9c;

label_0x056e34: ;
    if ((*v8) == (*v8)) goto label_0x056e44;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r56);

label_0x056e44: ;
    r59 = [inactiveControls containsObject:v8[0]];
    if ((r59 & 1)) goto label_0x056e84;
    r60 = [v8[0] isUserInteractionEnabled];
    if ((r60 & 1)) goto label_0x056e68;
    r61 = [v8[0] setUserInteractionEnabled:1];

label_0x056e68: ;
    r62 = [self slotTouchOverrides];
    r63 = [(id)r62 removeObject:v8[0]];
    if ((0 + 1) < r57) goto label_0x056e38;
    r64 = [(id)r56 countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (r64) goto label_0x056e34;
    r65 = [self slotAccessibilityOverrides];
    r66 = [(id)r65 allObjects];
    r67 = [(id)r66 countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (!r67) goto label_0x056f48;

label_0x056edc: ;
    if ((*v8) == (*v8)) goto label_0x056eec;
    r68 = DY_SDK_CALL(objc_enumerationMutation, r66);

label_0x056eec: ;
    r69 = [inactiveControls containsObject:v8[0]];
    if ((r69 & 1)) goto label_0x056f30;
    r70 = [v8[0] accessibilityElementsHidden];
    if (!r70) goto label_0x056f14;
    r71 = [v8[0] setAccessibilityElementsHidden:0];

label_0x056f14: ;
    r72 = [self slotAccessibilityOverrides];
    r73 = [(id)r72 removeObject:v8[0]];
    if ((0 + 1) < r67) goto label_0x056ee0;
    r74 = [(id)r66 countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (r74) goto label_0x056edc;
    r75 = [inactiveControls countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (!r75) goto label_0x056fe8;

label_0x056f68: ;
    if ((*v8) == (*v8)) goto label_0x056f78;
    r76 = DY_SDK_CALL(objc_enumerationMutation, inactiveControls);

label_0x056f78: ;
    r77 = [v8[0] isUserInteractionEnabled];
    if (!r77) goto label_0x056fa4;
    r78 = [self slotTouchOverrides];
    r79 = [(id)r78 addObject:v8[0]];
    r80 = [v8[0] setUserInteractionEnabled:0];

label_0x056fa4: ;
    r81 = [v8[0] accessibilityElementsHidden];
    if ((r81 & 1)) goto label_0x056fd0;
    r82 = [self slotAccessibilityOverrides];
    r83 = [(id)r82 addObject:v8[0]];
    r84 = [v8[0] setAccessibilityElementsHidden:1];
    if ((0 + 1) < r75) goto label_0x056f6c;
    r85 = [inactiveControls countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (r85) goto label_0x056f68;
    if ((*stack_chk_guard) != v8) goto label_0x057008;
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
    r1 = [self sendHitButton];
    if (r1 == styleSendButton) goto label_0x05709c;
    r2 = [self sendHitButton];
    if (!r2) goto label_0x057094;
    r3 = [self sendHitButton];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88a270, 0, 1);
    r5 = [self setSendHitButton:styleSendButton];

label_0x05709c: ;
    if (!inView) goto label_0x0570ac;
    r6 = DY_SDK_CALL(CGRectIsEmpty);
    if (!r6) goto label_0x0570d8;

label_0x0570ac: ;
    r7 = [self sendGlass];
    r8 = [(id)r7 removeFromSuperview];
    return;

label_0x0570d8: ;
    r9 = [(id)r7 sendGlass];
    if (r9) goto label_0x057308;
    r10 = hook_or_fn_0x038560(r9, 26, 0, 0);
    if (!r10) goto label_0x057120;
    r11 = [UIGlassEffect effectWithStyle:1];
    r12 = [(id)r11 setInteractive:1];
    goto label_0x057138;

label_0x057120: ;
    r13 = [UIBlurEffect effectWithStyle:8];
    r14 = [[UIVisualEffectView alloc] initWithEffect:r13];
    r15 = [(id)r7 setSendGlass:r14];
    r16 = [(id)r7 sendGlass];
    r17 = [(id)r16 setUserInteractionEnabled:0];
    r18 = [(id)r7 sendGlass];
    r19 = [(id)r18 setAccessibilityElementsHidden:1];
    r20 = [(id)r7 sendGlass];
    r21 = [(id)r20 setTag:0xf0489];
    r22 = hook_or_fn_0x038560(r20, 26, 0, 0);
    if (!r22) goto label_0x0571e0;
    r23 = [UICornerConfiguration capsuleConfiguration];
    r24 = [(id)r7 sendGlass];
    r25 = [(id)r24 setCornerConfiguration:r23];
    goto label_0x05720c;

label_0x0571e0: ;
    r26 = [(id)r7 sendGlass];
    r27 = [(id)r26 layer];
    r28 = [(id)r27 setMasksToBounds:1];
    r29 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r30 = [UIImage systemImageNamed:@"paperplane.fill" withConfiguration:r29];
    r31 = [[UIImageView alloc] initWithImage:r30];
    r32 = [(id)r7 setSendGlyph:r31];
    r33 = [(id)r7 sendGlyph];
    r34 = [(id)r33 setContentMode:4];
    r35 = [(id)r7 sendGlyph];
    r36 = [(id)r35 setUserInteractionEnabled:0];
    r37 = [(id)r7 sendGlass];
    r38 = [(id)r37 contentView];
    r39 = [(id)r7 sendGlyph];
    r40 = [(id)r38 addSubview:r39];

label_0x057308: ;
    r41 = [(id)r7 sendGlass];
    r42 = [(id)r41 superview];
    if (r42 == inView) goto label_0x057354;
    r43 = [(id)r7 sendGlass];
    r44 = [inView addSubview:r43];

label_0x057354: ;
    r45 = inView.subviews;
    r46 = [(id)r45 lastObject];
    r47 = [(id)r7 sendGlass];
    if (r46 == r47) goto label_0x0573b4;
    r48 = [(id)r7 sendGlass];
    r49 = [inView bringSubviewToFront:r48];

label_0x0573b4: ;
    r50 = [(id)r7 sendGlass];
    r51 = [(id)r50 frame];
    r52 = DY_SDK_CALL(CGRectEqualToRect, r51);
    if ((r52 & 1)) goto label_0x0573f0;
    r53 = [(id)r7 sendGlass];
    r54 = [(id)r53 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0573f0: ;
    r55 = [(id)r7 sendGlyph];
    r56 = [(id)r55 frame];
    r57 = [(id)r7 sendGlass];
    r58 = [(id)r57 bounds];
    r59 = DY_SDK_CALL(CGRectEqualToRect, r58);
    if ((r59 & 1)) goto label_0x05746c;
    r60 = [(id)r7 sendGlass];
    r61 = [(id)r60 bounds];
    r62 = [(id)r7 sendGlyph];
    r63 = [(id)r62 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x05746c: ;
    r64 = [(id)r7 sendGlass];
    r65 = [(id)r64 effect];
    r66 = [UIBlurEffect class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r66);
    if (!(r67 & 1)) goto label_0x05751c;
    r68 = DY_SDK_CALL(CGRectGetHeight, r64, r66);
    r69 = [(id)r7 sendGlass];
    r70 = [(id)r69 layer];
    r71 = [(id)r70 cornerRadius];
    if (d9 == (d0 * 0.5)) goto label_0x05751c;
    r72 = [(id)r7 sendGlass];
    r73 = [(id)r72 layer];
    r74 = [(id)r73 setCornerRadius:d0];

label_0x05751c: ;
    if (!styleSendButton) goto label_0x057578;
    r75 = DY_SDK_CALL(objc_getAssociatedObject, styleSendButton, g_data_0x88a270);
    r76 = [(id)r7 sendGlass];
    if (r75 == r76) goto label_0x057578;
    r77 = [(id)r7 sendGlass];
    r78 = DY_SDK_CALL(objc_setAssociatedObject, styleSendButton, g_data_0x88a270, r77, 1);

label_0x057578: ;
    r79 = [(id)r7 sendGlass];
    r80 = [(id)r79 overrideUserInterfaceStyle];
    if (r80 == ((frame != 0) ? 1 : (1 + 1))) goto label_0x0575c4;
    r81 = [(id)r7 sendGlass];
    r82 = [(id)r81 setOverrideUserInterfaceStyle:((frame != 0) ? 1 : (1 + 1))];

label_0x0575c4: ;
    r83 = [(id)r7 sendGlyph];
    r84 = [(id)r83 tintColor];
    r85 = [(id)r84 isEqual:light];
    if ((r85 & 1)) goto label_0x057610;
    r86 = [(id)r7 sendGlyph];
    r87 = [(id)r86 setTintColor:light];
    r88 = [styleSendButton isEnabled];
    r89 = [(id)r7 sendGlyph];
    r90 = [(id)r89 alpha];
    if (d9 <= 0.01) goto label_0x0570c4;
    r91 = [(id)r7 sendGlyph];
    r92 = [(id)r91 setAlpha:0.01];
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
    r1 = [self anchoredEmoji];
    if (r1) goto label_0x0576fc;
    r2 = [NSNull null];

label_0x0576fc: ;
    r3 = [self anchoredVoice];
    if (r3) goto label_0x057728;
    r4 = [NSNull null];

label_0x057728: ;
    r5 = [self anchoredTrailingTool];
    if (r5) goto label_0x057764;
    r6 = [NSNull null];

label_0x057764: ;
    r7 = [NSArray arrayWithObjects:&local_0x138 count:3];
    if (r5) goto label_0x05778c;

label_0x05778c: ;
    if (r3) goto label_0x05779c;
    if (r1) goto label_0x0577a8;
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x60 objects:&local_0x150 count:16];
    if (!r8) goto label_0x057840;

label_0x0577c8: ;
    if ((*v8) == (*v8)) goto label_0x0577d8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x0577d8: ;
    r10 = [NSNull null];
    if (v8[0] != voice) goto label_0x05780c;
    goto label_0x057824;

label_0x05780c: ;
    if (v8[0] == trailing) goto label_0x057824;
    r11 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b1a0, 0, 1);
    if ((0 + 1) < r8) goto label_0x0577cc;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x60 objects:&local_0x150 count:16];
    if (r12) goto label_0x0577c8;
    if (anchorEmoji) goto label_0x057864;
    r13 = [NSNull null];

label_0x057864: ;
    if (v8) goto label_0x057888;
    r14 = [NSNull null];

label_0x057888: ;
    if ((*v8)) goto label_0x0578a8;
    r15 = [NSNull null];

label_0x0578a8: ;
    r16 = [NSArray arrayWithObjects:&local_0xa0 count:3];
    if ((*v8)) goto label_0x0578d0;

label_0x0578d0: ;
    if (!voice) goto label_0x0579f4;
    if (!anchorEmoji) goto label_0x0579fc;

label_0x0578dc: ;
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xb8 count:16];
    if (!r17) goto label_0x057978;

label_0x0578f4: ;
    if ((*v8) == (*v8)) goto label_0x057904;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x057904: ;
    r19 = [NSNull null];
    if (v8[0] == r19) goto label_0x057958;
    r20 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], g_data_0x88b1a0);
    if (r20 == self) goto label_0x05795c;
    r21 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b1a0, self, 1);
    goto label_0x05795c;
    if ((0 + 1) < r17) goto label_0x0578f8;
    r22 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xb8 count:16];
    if (r22) goto label_0x0578f4;
    r23 = [self setAnchoredEmoji:anchorEmoji];
    r24 = [self setAnchoredVoice:voice];
    r25 = [self setAnchoredTrailingTool:trailing];
    r26 = [self setToolHost:spacing];
    r27 = [self setToolCapsule:spacing];
    r28 = [self setToolSpacing:spacing];
    r29 = [self realignDockTools];
    if ((*stack_chk_guard) != 0x88b000) goto label_0x057a04;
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
    r1 = [self toolHost];
    r2 = [self realigningTools];
    if ((r2 & 1)) goto label_0x057b00;
    if (!r1) goto label_0x057b00;
    r3 = [self toolCapsule];
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, v30);
    if ((r4 & 1)) goto label_0x057b00;
    r5 = [self anchoredEmoji];
    r6 = hook_or_fn_0x058bd0(r5, v30);
    if (!((r6 == 0) ? r5 : r6)) goto label_0x057a94;
    r7 = [((r6 == 0) ? r5 : r6) bounds];
    r8 = [((r6 == 0) ? r5 : r6) convertRect:r1 toView:v3];
    r9 = DY_SDK_CALL(CGRectGetWidth, r8, v30, r1);
    goto label_0x057a98;

label_0x057a94: ;
    r10 = [self setRealigningTools:1];
    r11 = [UIView performWithoutAnimation:&local_0x0];
    r12 = [self setRealigningTools:0];

label_0x057b00: ;
    return;

label_0x057a98: ;
    return;
}

// [0x057b0c..0x057b1c]
- (void)nudgeButton:(id)nudgeButton dx:(double)dx dy:(double)dy {
    DYVal v5;
    [self nudgeButton:nudgeButton dx:dx dy:dy maxHorizontalShift:v5];
    return;
}

// [0x057b1c..0x057c64]
- (void)nudgeButton:(id)nudgeButton dx:(double)dx dy:(double)dy maxHorizontalShift:(double)maxHorizontalShift {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30;
    if (!nudgeButton) goto label_0x057c48;
    r1 = [self anchoredEmoji];
    if (nudgeButton == r1) goto label_0x057bb4;
    r2 = [self anchoredVoice];
    if (nudgeButton == r2) goto label_0x057bbc;
    r3 = [self anchoredTrailingTool];
    goto label_0x057bc0;
    goto label_0x057bc4;
    if (10 <= 0.3) goto label_0x057c08;
    if (10 <= 0.3) goto label_0x057c08;
    r4 = [self[0xd0] containsObject:nudgeButton];
    if (!r4) goto label_0x057c48;

label_0x057c08: ;
    r5 = [self[0xd0] containsObject:nudgeButton];
    if ((r5 & 1)) goto label_0x057c1c;
    r6 = [self[0xd0] addObject:nudgeButton];

label_0x057c1c: ;
    r7 = DY_SDK_CALL(objc_setAssociatedObject, nudgeButton, g_data_0x88b1a8, kCFBooleanTrue, 1);
    r8 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r7, g_data_0x88b1a8, kCFBooleanTrue, 1);
    r9 = [nudgeButton transform];
    r10 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0, kCFBooleanTrue, 1);
    if ((r10 & 1)) goto label_0x057c48;
    r11 = [nudgeButton setTransform:&local_0x30];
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
    r1 = [self[0xd0] allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r2) goto label_0x057d18;

label_0x057cac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x057cbc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x057cbc: ;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b1a8, 0, 1);
    if (!v8[0]) goto label_0x057ce0;
    r5 = [v8[0] transform];
    goto label_0x057ce4;
    r6 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x0, g_data_0x88b1a8, 0, 1);
    if ((r6 & 1)) goto label_0x057d00;
    r7 = [v8[0] setTransform:&local_0x0];
    if ((0 + 1) < r2) goto label_0x057cb0;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r8) goto label_0x057cac;
    r9 = [self[0xd0] removeAllObjects];
    if ((*stack_chk_guard) != &local_0x0) goto label_0x057d34;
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
    r1 = [self nativeBackings];
    r2 = [(id)r1 objectForKey:backingForView];
    if (r2) goto label_0x057db0;
    r3 = [[TKKSChatBackingState alloc] init];
    r4 = [self nativeBackings];
    r5 = [(id)r4 setObject:r3 forKey:backingForView];

label_0x057db0: ;
    r6 = backingForView.layer;
    r7 = [(id)r6 backgroundColor];
    r8 = [(id)r3 appliedColor];
    if (!r8) goto label_0x057e18;
    r9 = [backingForView backgroundColor];
    r10 = [(id)r3 appliedColor];
    r11 = [(id)r9 isEqual:r10];
    if ((r11 & 1)) goto label_0x057e34;

label_0x057e18: ;
    r12 = [backingForView backgroundColor];
    r13 = [(id)r3 setNativeColor:r12];

label_0x057e34: ;
    r14 = [(id)r3 appliedColor];
    if (!r14) goto label_0x057e6c;
    r15 = [(id)r3 appliedLayerColor];
    r16 = hook_or_fn_0x058ba8(r7, r15);
    if ((r16 & 1)) goto label_0x057e74;
    r17 = [(id)r3 setNativeLayerColor:r7];

label_0x057e74: ;
    r18 = [backingForView backgroundColor];
    r19 = [(id)r18 isEqual:color];
    if ((r19 & 1)) goto label_0x057e94;
    r20 = [backingForView setBackgroundColor:color];

label_0x057e94: ;
    r21 = backingForView.layer;
    r22 = [(id)r21 backgroundColor];
    r23 = [color CGColor];
    r24 = hook_or_fn_0x058ba8(r22, r23);
    if ((r24 & 1)) goto label_0x057ee4;
    r25 = [color CGColor];
    r26 = backingForView.layer;
    r27 = [(id)r26 setBackgroundColor:r25];
    r28 = [(id)r3 setAppliedColor:color];
    r29 = backingForView.layer;
    r30 = [(id)r29 backgroundColor];
    r31 = [(id)r3 setAppliedLayerColor:r30];
    if (!clearBorder) goto label_0x057f70;
    r32 = backingForView.layer;
    r33 = [(id)r32 borderWidth];
    if (d8 == 0.0) goto label_0x057f70;
    r34 = backingForView.layer;
    r35 = [(id)r34 borderWidth];
    r36 = [(id)r3 setNativeBorderWidth:r30];
    r37 = [(id)r3 setOwnsBorder:1];
    r38 = backingForView.layer;
    r39 = [(id)r38 setBorderWidth:0.0];

label_0x057f70: ;
    if (!hide) goto label_0x057f88;
    r40 = backingForView.isHidden;
    if ((r40 & 1)) goto label_0x057f88;
    r41 = [(id)r3 setOwnsVisibility:1];
    r42 = [backingForView setHidden:1];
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
    r1 = [self nativeBackings];
    r2 = [(id)r1 objectForKey:restoreNativeBackingForView];
    if (!r2) goto label_0x058158;
    r3 = restoreNativeBackingForView.layer;
    r4 = [(id)r3 backgroundColor];
    r5 = [(id)r2 appliedLayerColor];
    r6 = hook_or_fn_0x058ba8(r4, r5, restoreNativeBackingForView);
    r7 = [restoreNativeBackingForView backgroundColor];
    r8 = [(id)r2 appliedColor];
    r9 = [(id)r7 isEqual:r8];
    if (!r9) goto label_0x05806c;
    r10 = [(id)r2 nativeColor];
    r11 = [restoreNativeBackingForView setBackgroundColor:r10];

label_0x05806c: ;
    if (!(r6 & 1)) goto label_0x058088;
    r12 = [(id)r2 nativeLayerColor];
    goto label_0x058090;

label_0x058090: ;
    r13 = restoreNativeBackingForView.layer;
    r14 = [(id)r13 backgroundColor];
    r15 = hook_or_fn_0x058ba8(r14, r4);
    if ((r15 & 1)) goto label_0x0580cc;
    r16 = restoreNativeBackingForView.layer;
    r17 = [(id)r16 setBackgroundColor:r4];

label_0x0580cc: ;
    r18 = [(id)r2 ownsBorder];
    if (!r18) goto label_0x058120;
    r19 = restoreNativeBackingForView.layer;
    r20 = [(id)r19 borderWidth];
    if (d8 != 0.0) goto label_0x058120;
    r21 = [(id)r2 nativeBorderWidth];
    r22 = restoreNativeBackingForView.layer;
    r23 = [(id)r22 setBorderWidth:d0];

label_0x058120: ;
    r24 = [(id)r2 ownsVisibility];
    if (!r24) goto label_0x058138;
    r25 = restoreNativeBackingForView.isHidden;
    if (!r25) goto label_0x058138;
    r26 = [restoreNativeBackingForView setHidden:0];

label_0x058138: ;
    r27 = [self nativeBackings];
    r28 = [(id)r27 removeObjectForKey:restoreNativeBackingForView];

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
    r1 = [self voiceBackings];
    r2 = [(id)r1 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r3) goto label_0x058214;

label_0x0581b8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0581c8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x0581c8: ;
    r5 = [updateVoiceBackings containsObject:v8[0]];
    if ((r5 & 1)) goto label_0x058200;
    r6 = [self restoreNativeBackingForView:v8[0]];
    r7 = [self voiceBackings];
    r8 = [(id)r7 removeObject:v8[0]];
    if ((0 + 1) < r3) goto label_0x0581bc;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r9) goto label_0x0581b8;
    r10 = updateVoiceBackings.count;
    if (!r10) goto label_0x058254;
    r11 = [self voiceBackings];
    if (r11) goto label_0x058254;
    r12 = [NSHashTable weakObjectsHashTable];
    r13 = [self setVoiceBackings:r12];
    r14 = [updateVoiceBackings countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r14) goto label_0x0582d4;

label_0x05826c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05827c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, updateVoiceBackings);
    r16 = [self voiceBackings];
    r17 = [(id)r16 addObject:(*v8)[0]];
    r18 = [UIColor clearColor];
    r19 = [self setBackingForView:(*v8)[0] color:r18 hide:0 clearBorder:1];
    if ((0 + 1) < r14) goto label_0x058270;
    r20 = [updateVoiceBackings countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r20) goto label_0x05826c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0582ec;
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
    r1 = [self voiceBackings];
    r2 = [(id)r1 removeAllObjects];
    r3 = [self nativeBackings];
    r4 = [(id)r3 keyEnumerator];
    r5 = [(id)r4 allObjects];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x05838c;

label_0x058360: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x058370;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [self restoreNativeBackingForView:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x058364;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x058360;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0583a0;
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
    r1 = [self anchorEmoji:0 voice:0 trailing:0 spacing:0 inView:v6 capsule:v7];
    [self restoreNudgedButtons];
    return;
}

// [0x0583e0..0x0584a8]
- (void)hideAllDecorations {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v6;
    r1 = [self inkEditor];
    r2 = hook_or_fn_0x0588d8(r1);
    r3 = [self setInkEditor:0];
    r4 = [NSSet set];
    r5 = [NSSet set];
    r6 = [self applySlotVisuals:r4 inactiveControls:r5];
    r7 = [self styleSendButton:0 inView:0 frame:0 light:0 color:v6];
    r8 = [self pauseDockButtonOffsets];
    r9 = [self restoreNativeBackings];
    r10 = [self[0x18] setHidden:1];
    r11 = [self[0x20] setHidden:1];
    r12 = [self[0x28] setHidden:1];
    [self[0xc8] setHidden:1];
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

// [0x058844..0x0588d8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
