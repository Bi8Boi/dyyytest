// ============================================================================
//  DY778LivePKBar.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LivePKBar : NSObject
//  Layout    : Binary Class @ 0x885e80 | Instance Size: 136 bytes
//  Members   : 16 ivars, 16 properties, 44 methods, 9 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AnnieLiveBizAnnieXCardView, CADisplayLink, DY778LAPush, DY778PKNodes, DY778PKOverlay, LynxView, NSDate, NSDictionary (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e4a54..0x2e4b20]
DYVal hook_or_fn_0x2e4a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(gap));
    r2 = DYMsg(r1, @selector(setHidden:), 0);
    r3 = DYMsg(arg0[0x20], @selector(gap));
    r4 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(arg0[0x20], @selector(gap));
    r6 = DYMsg(r5, @selector(layer));
    r7 = DYMsg(r6, @selector(cornerRadius));
    if (d8 == (arg0[0x48] * 0.5)) goto label_0x2e4b18;
    r8 = DYMsg(arg0[0x20], @selector(gap));
    r9 = DYMsg(r8, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), arg0[0x48]);
    return r8;

label_0x2e4b18: ;
    return v0;
}

// [0x2e4b20..0x2e4b8c]
DYVal hook_or_fn_0x2e4b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x2e4b70;

label_0x2e4b44: ;
    if (arg0 == arg1) goto label_0x2e4b6c;
    r1 = DYMsg(arg0, @selector(superlayer));
    if (!r1) goto label_0x2e4b70;
    goto label_0x2e4b44;

label_0x2e4b6c: ;

label_0x2e4b70: ;
    return (r1 != 0);
}

// [0x2e4b8c..0x2e4d94]
DYVal hook_or_fn_0x2e4b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d2 = 0.0, d6 = 0.0, d7 = 0.0;
    r1 = DYCallSDK(CGRectGetMidY, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectGetHeight, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGRectGetMinX, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGRectGetMidY, r3, arg1, arg2, arg3);
    if (d0 > 2) goto label_0x2e4c84;
    r5 = DYCallSDK(CGRectGetMidY, r4, arg1, arg2, arg3);
    if (d0 > 2) goto label_0x2e4c84;
    r6 = DYCallSDK(CGRectGetHeight, r5, arg1, arg2, arg3);
    if (d0 > 2) goto label_0x2e4c84;
    r7 = DYCallSDK(CGRectGetHeight, r6, arg1, arg2, arg3);
    if (d0 <= 2) goto label_0x2e4ca4;

label_0x2e4c88: ;
    return v0;

label_0x2e4ca4: ;
    r8 = DYCallSDK(CGRectGetWidth);
    r9 = DYCallSDK(CGRectGetMinX, r8);
    r10 = DYCallSDK(CGRectGetMaxX, r9);
    r11 = DYCallSDK(CGRectGetMinX, r10);
    r12 = DYCallSDK(CGRectGetMaxX, r11);
    if (d7 > 0.0) goto label_0x2e4d38;
    if ((d0 - d6) ls (d11 - d6)) goto label_0x2e4d44;

label_0x2e4d3c: ;
    goto label_0x2e4c88;
    if (d1 <= d7) goto label_0x2e4d3c;
    if (d2 > 0.0) goto label_0x2e4d3c;
    if ((d1 - d2) hi (d7 * 0.18)) goto label_0x2e4d38;
    goto label_0x2e4d3c;

label_0x2e4c84: ;
label_0x2e4d38: ;
label_0x2e4d44: ;
    return (DYVal)DYVal();
}

// [0x2e66c4..0x2e6a80] // Refs: NSDictionary, NSHashTable, NSNull, NSNumber
DYVal hook_or_fn_0x2e66c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x30, local_0x60;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);

label_0x2e6720: ;
    if (!arg0) goto label_0x2e6784;
    if (!96) goto label_0x2e6784;
    r2 = DYMsg(r1, @selector(containsObject:), arg0);
    if ((r2 & 1)) goto label_0x2e6778;
    r3 = hook_or_fn_0x2e7b10(arg0, arg1, 0, r1);
    if (r3) goto label_0x2e6780;
    r4 = DYMsg(arg0, @selector(parentViewController));
    goto label_0x2e6720;

label_0x2e6778: ;
    goto label_0x2e6784;

label_0x2e6780: ;
    r5 = hook_or_fn_0x2f751c(v0, @"isPKOnGoing");
    r6 = hook_or_fn_0x2e7d04(r5, @"isPKOnGoing");
    r7 = hook_or_fn_0x2f751c(v0, @"isMultiPKOnGoing");
    r8 = hook_or_fn_0x2e7d04(r7, @"isMultiPKOnGoing");
    r9 = hook_or_fn_0x2f751c(v0, @"withLinkmic");
    r10 = hook_or_fn_0x2e7d04(r9, @"withLinkmic");
    r11 = hook_or_fn_0x2f751c(v0, @"liveTypeLinkmic");
    r12 = hook_or_fn_0x2e7d04(r11, @"liveTypeLinkmic");
    r13 = hook_or_fn_0x2f751c(v0, @"linkerMap_Count");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r13, @selector(unsignedIntegerValue));
    if (!(r14 & 1)) goto label_0x2e6888;
    r15 = DYMsg(r13, @selector(unsignedIntegerValue));
    goto label_0x2e688c;

label_0x2e6888: ;
    r16 = DYMsg(r8, @selector(boolValue));
    if (!(r16 & 1)) goto label_0x2e68a8;
    goto label_0x2e68b8;
    r17 = DYMsg(r6, @selector(boolValue));
    if (!(r17 & 1)) goto label_0x2e6a4c;
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (v0 != 0));
    if (r6) goto label_0x2e6924;
    r19 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2e6924: ;
    if (r8) goto label_0x2e6950;
    r20 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2e6950: ;
    r21 = DYMsg(r10, @selector(boolValue));
    if (!(r21 & 1)) goto label_0x2e6974;
    goto label_0x2e6990;

label_0x2e6974: ;
    r22 = DYMsg(r12, @selector(boolValue));

label_0x2e6990: ;
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), ((0 < 64) ? DYVal(0 ) : DYVal(64)));
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x30, 6);
    if (r8) goto label_0x2e6a04;

label_0x2e6a04: ;
    if (r6) goto label_0x2e6a10;
    if (stack_chk_guard != v8) goto label_0x2e6a7c;
    return r25;

label_0x2e6a4c: ;
    if (!r20) goto label_0x2e68b8;
    if (!r8) goto label_0x2e68b8;
    r26 = DYMsg(r20, @selector(boolValue));
    if ((r26 & 1)) goto label_0x2e68b8;
    r27 = DYMsg(r8, @selector(boolValue));
    goto label_0x2e68b8;

label_0x2e6a7c: ;

label_0x2e6784: ;
label_0x2e688c: ;
label_0x2e68a8: ;
label_0x2e68b8: ;
label_0x2e6a10: ;
    return (DYVal)DYVal();
}

// [0x2e6a80..0x2e6c38] // Refs: AnnieLiveBizAnnieXCardView, LynxView, NSMutableArray, NSNumber
DYVal hook_or_fn_0x2e6a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x2e6c14;
    if (!DYCallSDK(NSClassFromString, @"UILynxView")) goto label_0x2e6c14;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x2e6c20;
    if (!0xa28) goto label_0x2e6c20;
    r4 = DYMsg(r2, @selector(lastObject));
    r5 = DYMsg(r2, @selector(removeLastObject));
    r6 = DYMsg(r4, @selector(isHidden));
    if ((r6 & 1)) goto label_0x2e6c0c;
    r7 = DYMsg(r4, @selector(alpha));
    if (d0 > 0.02) goto label_0x2e6c0c;
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"LynxView"), arg0, arg3);
    if ((r8 & 1)) goto label_0x2e6b78;
    r9 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"AnnieLiveBizAnnieXCardView"), arg0, arg3);
    if ((r9 & 1)) goto label_0x2e6b78;
    r10 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"UILynxView"), arg0, arg3);
    if (!(r10 & 1)) goto label_0x2e6bf0;
    r11 = hook_or_fn_0x2e7100(r4, arg0, arg0, arg3);
    if (!r11) goto label_0x2e6c0c;
    r12 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"lynxRootsVisited");
    r13 = DYMsg(r12, @selector(unsignedIntegerValue));
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r13 + 1));
    r15 = DYMsg(arg1, @selector(setObject:forKeyedSubscript:), r14, @"lynxRootsVisited");
    r16 = hook_or_fn_0x2e7234(r4, arg0, DYCallSDK(NSClassFromString, @"UILynxView"), &local_0x8);
    if (r16) goto label_0x2e6c1c;
    goto label_0x2e6c08;

label_0x2e6bf0: ;
    r17 = DYMsg(r4, @selector(subviews));
    r18 = DYMsg(r2, @selector(addObjectsFromArray:), r17);
    goto label_0x2e6b10;

label_0x2e6c14: ;
    goto label_0x2e6c24;
    return 0;

label_0x2e6b10: ;
label_0x2e6b78: ;
label_0x2e6c08: ;
label_0x2e6c0c: ;
label_0x2e6c1c: ;
label_0x2e6c20: ;
label_0x2e6c24: ;
    return (DYVal)DYVal();
}

// [0x2e6c38..0x2e70a8]
DYVal hook_or_fn_0x2e6c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x170, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v2, v3, v8, v9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (arg3 > 5) goto label_0x2e6c8c;
    r1 = DYMsg(arg1, @selector(subviews));
    r2 = DYMsg(r1, @selector(count));
    if (r2 <= 32) goto label_0x2e6c94;

label_0x2e6c8c: ;
    goto label_0x2e7084;

label_0x2e6c94: ;
    r3 = DYMsg(arg0, @selector(bar));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYMsg(arg1, @selector(bounds));
    r6 = DYMsg(arg1, @selector(convertRect:toView:), r3, v3);
    if (d1 > 2) goto label_0x2e6cdc;
    if (d1 <= 2) goto label_0x2e6ce4;

label_0x2e6cdc: ;
    goto label_0x2e7080;

label_0x2e6ce4: ;
    r7 = DYMsg(arg1, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (!r8) goto label_0x2e6ef4;

label_0x2e6d34: ;

label_0x2e6d38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e6d48;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x2e6d48: ;
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], arg2);
    if (!(r10 & 1)) goto label_0x2e6ed8;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x2e6ed8;
    r12 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d9) goto label_0x2e6ed8;
    r13 = DYMsg(v8[0], @selector(bounds));
    r14 = DYCallSDK(CGRectIsEmpty, r13, arg2);
    if ((r14 & 1)) goto label_0x2e6ed8;
    r15 = DYMsg(arg0, @selector(mine));
    r16 = DYMsg(r15, @selector(isDescendantOfView:), v8[0]);
    if (!(r16 & 1)) goto label_0x2e6da4;
    goto label_0x2e6ed8;

label_0x2e6da4: ;
    r17 = DYMsg(arg0, @selector(other));
    r18 = DYMsg(r17, @selector(isDescendantOfView:), v8[0]);
    if ((r18 & 1)) goto label_0x2e6ed8;
    r19 = DYMsg(v8[0], @selector(bounds));
    r20 = DYMsg(v8[0], @selector(convertRect:toView:), r3, v3);
    if (d0 > d8) goto label_0x2e6ed8;
    r21 = DYCallSDK(CGRectGetMidY, r20, r3);
    r22 = DYCallSDK(CGRectGetMidY, r21, r3);
    if (d0 <= 2) goto label_0x2e6e24;
    goto label_0x2e6ed8;
    r23 = DYCallSDK(CGRectGetMinX, r22, r3);
    r24 = DYCallSDK(CGRectGetMinX, r23, r3);
    r25 = DYCallSDK(CGRectGetMaxX, r24, r3);
    r26 = DYCallSDK(CGRectGetMaxX, r25, r3);
    if ((d10 <= 2) == (d0 <= 2)) goto label_0x2e6ed4;
    if (v9 <= 0) goto label_0x2e7048;
    if (((d0 != 2) & 1)) goto label_0x2e7048;
    goto label_0x2e6d9c;

label_0x2e6ed4: ;
    if ((0 + 1) < r8) goto label_0x2e6d38;
    r27 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x170, 16);
    if (r27) goto label_0x2e6d34;
    goto label_0x2e6ef8;

label_0x2e6ef4: ;
    if (!v8) goto label_0x2e6f68;
    if (!v8) goto label_0x2e6f68;
    r28 = DYMsg((0 + 1), @selector(bounds));
    r29 = DYMsg((0 + 1), @selector(convertRect:toView:), r3, v3);
    r30 = DYMsg((d10 <= 2), @selector(bounds));
    r31 = DYMsg((d10 <= 2), @selector(convertRect:toView:), r3, v3);
    r32 = hook_or_fn_0x2e4b8c(r31, r3);
    if (v8 <= 9218868437227405311) goto label_0x2e705c;
    r33 = DYMsg(arg1, @selector(subviews));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (!r34) goto label_0x2e7048;

label_0x2e6f98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e6fa8;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x2e6fa8: ;
    r36 = DYCallSDK(objc_opt_isKindOfClass, v8[0], arg2);
    if (!(r36 & 1)) goto label_0x2e7008;
    r37 = DYMsg(arg0, @selector(mine));
    if (v8[0] == r37) goto label_0x2e7004;
    r38 = DYMsg(arg0, @selector(other));
    if (v8[0] == r38) goto label_0x2e7000;
    r39 = DYMsg(v8[0], @selector(isHidden));
    if ((r39 & 1)) goto label_0x2e7000;
    r40 = DYMsg(v8[0], @selector(alpha));
    if (d0 >= d8) goto label_0x2e7014;
    if ((0 + 1) < r34) goto label_0x2e6f9c;
    goto label_0x2e7038;

label_0x2e7014: ;
    r41 = hook_or_fn_0x2e6c38(arg0, v8[0], arg2, (0 + 1));
    if ((r41 & 1)) goto label_0x2e7054;
    goto label_0x2e7008;
    r42 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (r42) goto label_0x2e6f98;
    goto label_0x2e7074;
    goto label_0x2e7070;

label_0x2e705c: ;
    r43 = DYMsg(arg0, @selector(setLeft:), v2);
    r44 = DYMsg(arg0, @selector(setRight:), v2);

label_0x2e7070: ;

label_0x2e7074: ;
    if (stack_chk_guard != v8) goto label_0x2e70a4;
    return 1;

label_0x2e70a4: ;

label_0x2e6d9c: ;
label_0x2e6e24: ;
label_0x2e6ed8: ;
label_0x2e6ef8: ;
label_0x2e6f68: ;
label_0x2e6f9c: ;
label_0x2e7000: ;
label_0x2e7004: ;
label_0x2e7008: ;
label_0x2e7038: ;
label_0x2e7048: ;
label_0x2e7054: ;
label_0x2e7080: ;
label_0x2e7084: ;
    return (DYVal)DYVal();
}

// [0x2e70a8..0x2e7100]
DYVal hook_or_fn_0x2e70a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x20), @selector(nodes));
    if (!r1) goto label_0x2e70f0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(bound));
    if ((r2 & 1)) goto label_0x2e70f0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(clearDisplay));
    r4 = DYMsg(*(arg0 + 0x20), @selector(setNodes:), 0);
    r5 = DYMsg(*(arg0 + 0x20), @selector(render));
    return *(arg0 + 0x20);

label_0x2e70f0: ;
    return (DYVal)DYVal();
}

// [0x2e7100..0x2e7234]
DYVal hook_or_fn_0x2e7100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(window));
    if (!arg0) goto label_0x2e7204;
    if (!r1) goto label_0x2e7204;
    r2 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!r2) goto label_0x2e7208;
    if (!arg0) goto label_0x2e7198;

label_0x2e7160: ;
    if (arg0 == arg1) goto label_0x2e7198;
    r3 = DYMsg(arg0, @selector(isHidden));
    if ((r3 & 1)) goto label_0x2e7200;
    r4 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x2e7200;
    r5 = DYMsg(arg0, @selector(superview));
    if (r5) goto label_0x2e7160;
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r8 = DYMsg(arg1, @selector(bounds));
    r9 = DYCallSDK(CGRectIntersectsRect, r8, arg1);
    if (!r9) goto label_0x2e722c;
    r10 = DYMsg(arg1, @selector(window));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYMsg(arg1, @selector(window));
    r14 = DYMsg(arg0, @selector(convertRect:toView:), r13, v3);
    r15 = DYCallSDK(CGRectIntersectsRect, r14, r13);
    goto label_0x2e7204;

label_0x2e7200: ;
    return 0;

label_0x2e722c: ;
    goto label_0x2e7208;

label_0x2e7198: ;
label_0x2e7204: ;
label_0x2e7208: ;
    return (DYVal)DYVal();
}

// [0x2e7234..0x2e79d8] // Refs: DY778PKNodes, NSMutableArray
DYVal hook_or_fn_0x2e7234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99;
    DYVal local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v3, v4, v8;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = DYMsg(r1, @selector(count));
    if (!r4) goto label_0x2e73b0;
    if (!(*DYVal(arg3))) goto label_0x2e73b0;
    if (!-400) goto label_0x2e73b0;
    r5 = DYMsg(r1, @selector(lastObject));
    r6 = DYMsg(r1, @selector(removeLastObject));
    *arg3 = ((*DYVal(arg3)) - 1);
    r7 = DYMsg(r5, @selector(isHidden));
    if ((r7 & 1)) goto label_0x2e73a4;
    r8 = DYMsg(r5, @selector(alpha));
    if (d0 > 0.02) goto label_0x2e73a4;
    r9 = DYCallSDK(objc_opt_isKindOfClass, r5, arg2, arg0, arg3);
    if (!(r9 & 1)) goto label_0x2e7388;
    r10 = DYMsg(r5, @selector(accessibilityLabel));
    r11 = hook_or_fn_0x2e79d8(r10, 0, arg0, arg3);
    if (!r11) goto label_0x2e734c;
    r12 = DYMsg(r2, @selector(count));
    if (r12 < 4) goto label_0x2e7378;

label_0x2e734c: ;
    r13 = hook_or_fn_0x2e79d8(r10, 1);
    if (!r13) goto label_0x2e7384;
    r14 = DYMsg(r3, @selector(count));
    if (r14 > 3) goto label_0x2e7384;
    r15 = DYMsg(r3, @selector(addObject:), r5);
    r16 = DYMsg(v4, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"otherLabelFound");

label_0x2e7388: ;
    r17 = DYMsg(r5, @selector(subviews));
    r18 = DYMsg(r1, @selector(addObjectsFromArray:), r17);
    goto label_0x2e72c0;

label_0x2e73b0: ;
    r19 = DYMsg(r2, @selector(count));
    if (!r19) goto label_0x2e73d4;
    r20 = DYMsg(r3, @selector(count));
    if (!r20) goto label_0x2e73d4;
    r21 = DYMsg(v4, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"labelPairFound");
    r22 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (!r22) goto label_0x2e7628;

label_0x2e7400: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e7410;
    r23 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2e7410: ;
    r24 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r24) goto label_0x2e7600;

label_0x2e7438: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e7448;
    r25 = DYCallSDK(objc_enumerationMutation, r3);
    r26 = DYMsg(arg0, @selector(superview));
    r27 = DYMsg(v8[0], @selector(superview));

label_0x2e7480: ;
    if (!r27) goto label_0x2e7504;
    if (r27 == r26) goto label_0x2e7504;
    r28 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), r27);
    if ((r28 & 1)) goto label_0x2e74b8;
    r29 = DYMsg(r27, @selector(superview));
    goto label_0x2e7480;

label_0x2e74b8: ;
    if (r29 == (*DYVal(v8))[0]) goto label_0x2e7500;
    r30 = DYCallSDK(objc_opt_isKindOfClass, r29, arg2);
    if (!(r30 & 1)) goto label_0x2e7500;
    r31 = DYMsg(r29, @selector(bounds));
    if (d3 > d9) goto label_0x2e7500;
    r32 = DYMsg(r29, @selector(bounds));
    if (d3 > 44) goto label_0x2e7500;
    r33 = DYMsg(r29, @selector(bounds));
    r34 = DYMsg(r29, @selector(bounds));
    if (d8 <= (d3 * d10)) goto label_0x2e7550;

label_0x2e7500: ;
    if (!0) goto label_0x2e7540;
    r35 = DYMsg(0, @selector(bar));
    r36 = hook_or_fn_0x2e7100(r35, arg1);
    if ((r36 & 1)) goto label_0x2e769c;
    if ((0 + 1) < r24) goto label_0x2e743c;
    goto label_0x2e75f0;
    r37 = DYMsg(v8[0], @selector(bounds));
    r38 = DYMsg(v8[0], @selector(convertRect:toView:), r29, v3);
    r39 = DYMsg(r36, @selector(bounds));
    r40 = DYMsg(r36, @selector(convertRect:toView:), r29, v3);
    r41 = DYCallSDK(CGRectGetMinX, r40, arg1, r29);
    r42 = DYMsg(r29, @selector(bounds));
    r43 = DYCallSDK(CGRectGetMidX, r42, arg1, r29);
    if (d12 >= d0) goto label_0x2e75e0;
    r44 = DYCallSDK(CGRectGetMaxX, r43, arg1, r29);
    r45 = DYMsg(r29, @selector(bounds));
    r46 = DYCallSDK(CGRectGetMidX, r45, arg1, r29);
    if (d8 <= d0) goto label_0x2e75e0;
    r47 = DYMsg(objc_getClass("DY778PKNodes"), @selector(new));
    r48 = DYMsg(r47, @selector(setMine:), v8[0]);
    r49 = DYMsg(r47, @selector(setOther:), r36);
    r50 = DYMsg(r47, @selector(setBar:), r29);
    r51 = hook_or_fn_0x2e6c38(r47, r29, arg2, 0);
    goto label_0x2e75e4;

label_0x2e75e0: ;

label_0x2e75e4: ;
    goto label_0x2e7504;
    r52 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r52) goto label_0x2e7438;
    if ((r47 + 1) < v8) goto label_0x2e7404;
    r53 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (r53) goto label_0x2e7400;
    r54 = DYMsg((*DYVal(v8)), @selector(count));
    r55 = DYMsg(r3, @selector(count));
    if ((r55 + r54) != 1) goto label_0x2e7770;
    r56 = DYMsg((*DYVal(v8)), @selector(firstObject));
    if (r56) goto label_0x2e7670;
    r57 = DYMsg(r3, @selector(firstObject));

label_0x2e7670: ;
    r58 = DYMsg(r57, @selector(accessibilityLabel));
    r59 = DYMsg(r58, @selector(containsString:), @"落后");
    if (!(r59 & 1)) goto label_0x2e76cc;
    goto label_0x2e7734;
    r60 = DYMsg(v4, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"colourTrackFound");
    goto label_0x2e7774;

label_0x2e76cc: ;
    r61 = DYMsg(r2, @selector(firstObject));
    if (r61) goto label_0x2e7700;
    r62 = DYMsg(r3, @selector(firstObject));

label_0x2e7700: ;
    r63 = DYMsg(r62, @selector(accessibilityLabel));
    r64 = DYMsg(r63, @selector(containsString:), @"领先");
    if (r61) goto label_0x2e772c;
    if (r56) goto label_0x2e7740;
    if (!r64) goto label_0x2e7770;
    r65 = DYMsg(r2, @selector(firstObject));
    if (!r65) goto label_0x2e77a4;
    goto label_0x2e77b8;

label_0x2e7770: ;
    if (stack_chk_guard != v8) goto label_0x2e79d4;
    return 0;

label_0x2e77a4: ;
    r66 = DYMsg(r3, @selector(firstObject));
    r67 = DYMsg(r66, @selector(superview));
    if (!r67) goto label_0x2e79cc;

label_0x2e7800: ;
    r68 = DYMsg(arg0, @selector(superview));
    if (r67 == r68) goto label_0x2e79cc;
    if (!0) goto label_0x2e7878;
    r69 = DYMsg(r67, @selector(bounds));
    r70 = DYMsg(0, @selector(bar));
    r71 = DYMsg(r70, @selector(bounds));
    if (d0 > d14) goto label_0x2e79c8;
    r72 = DYMsg(r67, @selector(bounds));
    r73 = DYMsg(0, @selector(bar));
    r74 = DYMsg(r73, @selector(bounds));
    if (d8 > d14) goto label_0x2e79cc;

label_0x2e7878: ;
    r75 = DYCallSDK(objc_opt_isKindOfClass, r67, arg2);
    if (!(r75 & 1)) goto label_0x2e79a8;
    r76 = DYMsg(r67, @selector(bounds));
    if (d3 > d13) goto label_0x2e79a8;
    r77 = DYMsg(r67, @selector(bounds));
    if (d3 > 44) goto label_0x2e79a8;
    r78 = DYMsg(r67, @selector(bounds));
    r79 = DYMsg(r67, @selector(bounds));
    if (d8 > (d3 * d12)) goto label_0x2e79a8;
    r80 = DYMsg(r66, @selector(bounds));
    r81 = DYMsg(r66, @selector(convertRect:toView:), r67, v3);
    r82 = DYMsg(r2, @selector(count));
    if (!r82) goto label_0x2e78f0;
    r83 = DYCallSDK(CGRectGetMinX, r82, arg2, r67);
    r84 = DYMsg(r67, @selector(bounds));
    r85 = DYCallSDK(CGRectGetMinX, r84, arg2, r67);
    goto label_0x2e790c;
    r86 = DYMsg(r67, @selector(bounds));
    r87 = DYCallSDK(CGRectGetMaxX, r86, arg2, r67);
    r88 = DYCallSDK(CGRectGetMaxX, r87, arg2, r67);

label_0x2e790c: ;
    if (d8 > -2) goto label_0x2e79a8;
    r89 = DYMsg(r67, @selector(bounds));
    if (d8 > (d2 * d15)) goto label_0x2e79a8;
    r90 = hook_or_fn_0x2e7100(r67, arg1);
    if (!r90) goto label_0x2e79a8;
    r91 = DYMsg(objc_getClass("DY778PKNodes"), @selector(new));
    r92 = DYMsg(r2, @selector(firstObject));
    r93 = DYMsg(r91, @selector(setMine:), r92);
    r94 = DYMsg(r3, @selector(firstObject));
    r95 = DYMsg(r91, @selector(setOther:), r94);
    r96 = DYMsg(r91, @selector(setBar:), r67);
    r97 = hook_or_fn_0x2e6c38(r91, r67, arg2, 0);
    if (!r97) goto label_0x2e79a4;
    r98 = DYMsg(v4, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"colourTrackFound");

label_0x2e79a8: ;
    r99 = DYMsg(r67, @selector(superview));
    if (r99) goto label_0x2e7800;
    goto label_0x2e79cc;

label_0x2e79cc: ;
    goto label_0x2e76bc;

label_0x2e79d4: ;

label_0x2e72c0: ;
label_0x2e7378: ;
label_0x2e7384: ;
label_0x2e73a4: ;
label_0x2e73d4: ;
label_0x2e7404: ;
label_0x2e743c: ;
label_0x2e7448: ;
label_0x2e7504: ;
label_0x2e7540: ;
label_0x2e7550: ;
label_0x2e75f0: ;
label_0x2e7600: ;
label_0x2e7628: ;
label_0x2e769c: ;
label_0x2e76bc: ;
label_0x2e772c: ;
label_0x2e7734: ;
label_0x2e7740: ;
label_0x2e7774: ;
label_0x2e77b8: ;
label_0x2e78f0: ;
label_0x2e79a4: ;
label_0x2e79c8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LivePKBar

@implementation DY778LivePKBar

// [0x2e4d94..0x2e4e4c] // Keys: DYInsSparkPreferencesChangedNotification
- (id)initWithHost:(id)host room:(id)room anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LivePKBar")), @selector(init));
    if (!r1) goto label_0x2e4e34;
    r2 = DYMsg(r1, @selector(setHost:), host);
    r3 = DYMsg(r1, @selector(setRoom:), room);
    r4 = DYMsg(r1, @selector(setAnchor:), anchor);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(inactive:), DYVal(UIApplicationWillResignActiveNotification), 0);
    r7 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(preferences:), @"DYInsSparkPreferencesChangedNotification", 0);
    return r1;

label_0x2e4e34: ;
    return (id)DYVal();
}

// [0x2e4e4c..0x2e4e50]
- (void)inactive:(id)inactive {
    DYMsg(self, @selector(stop));
    return;
}

// [0x2e4e50..0x2e4ec0]
- (void)updateAnchor:(id)updateAnchor {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2a1c1c(updateAnchor, updateAnchor);
    r2 = DYMsg(self, @selector(anchor));
    r3 = DYMsg(r2, @selector(isEqual:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if ((r3 & 1)) goto label_0x2e4eb4;
    r4 = DYMsg(self, @selector(setAnchor:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    r5 = DYMsg(self, @selector(clearDisplay));
    r6 = DYMsg(self, @selector(render));

label_0x2e4eb4: ;
    return;
}

// [0x2e4ec0..0x2e4f98]
- (void)preferences:(id)preferences {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    r1 = DYMsg(preferences, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"key");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2e4f1c;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"livePK.");
    if (!r4) goto label_0x2e4f88;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r5 & 1)) goto label_0x2e4f60;
    r6 = DYMsg(self, @selector(overlay));
    r7 = DYMsg(r6, @selector(style));
    r8 = DYMsg(self, @selector(overlay));
    if (!r8) goto label_0x2e4f88;
    r9 = DYMsg(self, @selector(refresh));
    goto label_0x2e4f88;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, @"livePK.");
    return;

label_0x2e4f1c: ;
label_0x2e4f60: ;
label_0x2e4f88: ;
    return;
}

// [0x2e4f98..0x2e5004]
- (void)clearDisplay {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(link));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setLink:), 0);
    r4 = DYMsg(self, @selector(overlay));
    r5 = DYMsg(r4, @selector(detach));
    r6 = DYMsg(self, @selector(setOverlay:), 0);
    r7 = DYMsg(self, @selector(setScores:), 0);
    r8 = DYMsg(self, @selector(setLastSeats:), 0);
    DYMsg(self, @selector(setLastTeams:), 0);
    return;
}

// [0x2e5004..0x2e57c8]
- (id)diagnosticSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, tmp93;
    DYVal v2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(push));
    r2 = DYMsg(self, @selector(nativeSignals));
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), ((r2 == 0) ? @{@"nativePKState": @"unknown", @"roomModelFound": @(0x0001ef)} : r2));
    r4 = DYMsg(self, @selector(search));
    r5 = DYMsg(r3, @selector(addEntriesFromDictionary:), ((r4 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r4)));
    r6 = DYMsg(r1, @selector(pkActive));
    if (!r6) goto label_0x2e50bc;
    r7 = DYMsg(r6, @selector(boolValue));
    goto label_0x2e514c;

label_0x2e50bc: ;
    r8 = DYMsg(r1, @selector(battle));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2e510c;
    r10 = DYMsg(r1, @selector(updated));
    if (!r10) goto label_0x2e510c;
    r11 = DYMsg(r1, @selector(battleFinished));
    if ((r11 & 1)) goto label_0x2e510c;
    r12 = DYMsg(r1, @selector(battleSettled));
    if ((r12 & 1)) goto label_0x2e510c;
    goto label_0x2e5140;

label_0x2e510c: ;
    r13 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"nativePKState");
    if (!r9) goto label_0x2e5144;

label_0x2e514c: ;
    r14 = DYMsg(r1, @selector(seats));
    r15 = DYMsg(r1, @selector(teamScores));
    r16 = DYMsg(self, @selector(scores));
    if (!r16) goto label_0x2e51b8;
    goto label_0x2e51fc;

label_0x2e51b8: ;
    r17 = DYMsg(r1, @selector(battle));
    r18 = DYMsg(self, @selector(anchor));
    r19 = hook_or_fn_0x2b4a14(r17, r18, ((r14 == 0) ? DYVal(NSArray0__struct ) : DYVal(r14)), ((r15 == 0) ? DYVal(NSArray0__struct ) : DYVal(r15)));
    if (!r1) goto label_0x2e5228;
    r20 = DYMsg(r1, @selector(receiving));
    if (!(r20 & 1)) goto label_0x2e5234;
    r21 = DYMsg(r1, @selector(battleFinished));
    if ((r21 & 1)) goto label_0x2e521c;
    r22 = DYMsg(r1, @selector(battleSettled));
    if (!(r22 & 1)) goto label_0x2e5728;

label_0x2e521c: ;
    goto label_0x2e5254;

label_0x2e5228: ;
    goto label_0x2e5254;

label_0x2e5234: ;
    r23 = DYMsg(r1, @selector(connecting));

label_0x2e5258: ;
    r24 = DYMsg(self, @selector(phase));
    r25 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), ((r24 == 0) ? DYVal(@"refresh" ) : DYVal(r24)), @"phase");
    r26 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), ((r13 == 0) ? DYVal(@"unknown" ) : DYVal(r13)), @"pkState");
    r27 = DYMsg(r1, @selector(receiving));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r27);
    r29 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r28, @"transportConnected");
    r30 = DYMsg(r1, @selector(connecting));
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r30);
    r32 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r31, @"transportConnecting");
    r33 = DYMsg(r1, @selector(battle));
    r34 = DYMsg(r33, @selector(length));
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r34 != 0));
    r36 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r35, @"battleKnown");
    r37 = DYMsg(r1, @selector(battleFinished));
    if (!(r37 & 1)) goto label_0x2e5354;
    goto label_0x2e535c;
    r38 = DYMsg(r1, @selector(battleSettled));

label_0x2e535c: ;
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r40 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r39, @"battleFinished");
    r41 = DYMsg(((r14 == 0) ? DYVal(NSArray0__struct ) : DYVal(r14)), @selector(count));
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r41);
    r43 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r42, @"seatCount");
    r44 = DYMsg(((r15 == 0) ? DYVal(NSArray0__struct ) : DYVal(r15)), @selector(count));
    r45 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r44);
    r46 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r45, @"teamScoreCount");
    r47 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), ((r23 != 0) ? DYVal(@"connecting" ) : DYVal(@"not_receiving")), @"scoreState");
    r48 = DYMsg(((r23 != 0) ? DYVal(@"connecting" ) : DYVal(@"not_receiving")), @selector(isEqual:), @"exact_scores_ready");
    r49 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r48);
    r50 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r49, @"exactScoresReady");
    r51 = DYMsg(r1, @selector(updated));
    if (!r51) goto label_0x2e5478;
    r52 = DYMsg(r1, @selector(updated));
    r53 = DYMsg(r52, @selector(timeIntervalSinceNow));
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r49);
    goto label_0x2e5480;

label_0x2e5478: ;

label_0x2e5480: ;
    r55 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"scoreAgeSeconds");
    if (!r51) goto label_0x2e5494;
    r56 = DYMsg(self, @selector(nodes));
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r56 != 0));
    r58 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r57, @"officialBarFound");
    r59 = DYMsg(self, @selector(overlay));
    r60 = DYMsg(r59, @selector(superview));
    r61 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r60 != 0));
    r62 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r61, @"overlayMounted");
    r63 = DYMsg(self, @selector(overlay));
    r64 = DYMsg(self, @selector(host));
    r65 = DYMsg(r64, @selector(viewIfLoaded));
    r66 = hook_or_fn_0x2e7100(r63, r65, r61, @"overlayMounted");
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r66);
    r68 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r67, @"overlayVisible");
    r69 = DYMsg(self, @selector(overlay));
    r70 = DYMsg(r69, @selector(gap));
    r71 = DYMsg(self, @selector(host));
    r72 = DYMsg(r71, @selector(viewIfLoaded));
    r73 = hook_or_fn_0x2e7100(r70, r72, r67, @"overlayVisible");
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r73);
    r75 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r74, @"gapVisible");
    r76 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"exactScoresReady");
    r77 = DYMsg(r76, @selector(boolValue));
    if (!r77) goto label_0x2e56bc;
    r78 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"left");
    r79 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r78, @"leftScore");
    r80 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"right");
    r81 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r80, @"rightScore");
    r82 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"gap");
    r83 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r82, @"gap");

label_0x2e56bc: ;
    r84 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r85 = DYMsg(r84, @selector(timeIntervalSince1970));
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r87 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r86, @"diagnosticTime");
    return r3;

label_0x2e5728: ;
    r88 = DYMsg(r1, @selector(updated));
    if (!r88) goto label_0x2e576c;
    r89 = DYMsg(r1, @selector(updated));
    r90 = DYMsg(r89, @selector(timeIntervalSinceNow));
    if (d0 <= -30) goto label_0x2e5778;
    goto label_0x2e57bc;

label_0x2e576c: ;
    goto label_0x2e57c0;

label_0x2e5778: ;
    r91 = DYMsg(r19, @selector(anchor));
    r92 = DYMsg(r91, @selector(length));
    tmp93 = ((r92 == 0) ? @"anchor_identity_missing" : ((r19 == 0) ? DYVal(@"side_or_score_unresolved" ) : DYVal(@"exact_scores_ready")));
    goto label_0x2e5258;

label_0x2e5140: ;
label_0x2e5144: ;
label_0x2e51fc: ;
label_0x2e5254: ;
label_0x2e5354: ;
label_0x2e5494: ;
label_0x2e57bc: ;
label_0x2e57c0: ;
    return (id)DYVal();
}

// [0x2e57c8..0x2e58a4]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(clearDisplay));
    r2 = DYMsg(self, @selector(setNodes:), 0);
    r3 = DYMsg(self, @selector(push));
    r4 = DYMsg(r3, @selector(setChanged:), 0);
    r5 = DYMsg(self, @selector(push));
    r6 = DYMsg(r5, @selector(close));
    r7 = DYMsg(self, @selector(setPush:), 0);
    r8 = DYMsg(self, @selector(setNextSearch:), 0);
    r9 = DYMsg(self, @selector(setNextConnect:), 0);
    r10 = DYMsg(self, @selector(setNextNativeScan:), 0);
    r11 = DYMsg(self, @selector(setNativeSignals:), 0);
    r12 = DYMsg(self, @selector(setSearch:), 0);
    r13 = DYMsg(self, @selector(setPhase:), 0);
    r14 = DYMsg(self, @selector(host));
    if (!r14) goto label_0x2e5898;
    r15 = DYMsg(g_data_0x88e868, @selector(objectForKey:), r14);
    if (r15 != self) goto label_0x2e5898;
    r16 = DYMsg(g_data_0x88e868, @selector(removeObjectForKey:), r14);

label_0x2e5898: ;
    return;
}

// [0x2e58a4..0x2e590c]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self[0x38], @selector(invalidate));
    r4 = DYMsg(self[0x30], @selector(detach));
    r5 = DYMsg(self[0x20], @selector(close));
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LivePKBar")), @selector(dealloc));
    return;
}

// [0x2e590c..0x2e5ab0]
- (BOOL)bound {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(nodes));
    r2 = DYMsg(r1, @selector(bar));
    r3 = DYMsg(self, @selector(host));
    r4 = DYMsg(r3, @selector(viewIfLoaded));
    r5 = hook_or_fn_0x2e7100(r2, r4);
    if (!r5) goto label_0x2e59f8;
    r6 = DYMsg(self, @selector(nodes));
    r7 = DYMsg(r6, @selector(mine));
    r8 = hook_or_fn_0x2e7df8(r7, 0, r2);
    if (!r8) goto label_0x2e5a00;
    r9 = DYMsg(self, @selector(nodes));
    r10 = DYMsg(r9, @selector(other));
    r11 = hook_or_fn_0x2e7df8(r10, 1, r2);
    if (!(r11 & 1)) goto label_0x2e5a08;
    goto label_0x2e5aa0;

label_0x2e59f8: ;
    goto label_0x2e5aa0;

label_0x2e5a08: ;
    r12 = DYMsg(self, @selector(host));
    r13 = DYMsg(r12, @selector(viewIfLoaded));
    r14 = hook_or_fn_0x2e7234(r2, r13, DYCallSDK(NSClassFromString, @"UILynxView"), &local_0x8);
    r15 = DYMsg(r14, @selector(bar));
    if (r15 != r2) goto label_0x2e5a9c;
    r16 = DYMsg(self, @selector(setNodes:), r14);
    r17 = DYMsg(self, @selector(overlay));
    r18 = DYMsg(r17, @selector(setNodes:), r14);
    return (r15 == r2);

label_0x2e5a00: ;
label_0x2e5a9c: ;
label_0x2e5aa0: ;
    return (BOOL)DYVal();
}

// [0x2e5ab0..0x2e6084]
- (void)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(push));
    if (!r1) goto label_0x2e5b58;
    r2 = DYMsg(r1, @selector(receiving));
    if (!r2) goto label_0x2e5b30;
    r3 = DYMsg(r1, @selector(battleFinished));
    if ((r3 & 1)) goto label_0x2e5b30;
    r4 = DYMsg(r1, @selector(battleSettled));
    if ((r4 & 1)) goto label_0x2e5b30;
    r5 = DYMsg(r1, @selector(updated));
    if (!r5) goto label_0x2e5b30;
    r6 = DYMsg(r1, @selector(updated));
    r7 = DYMsg(r6, @selector(timeIntervalSinceNow));
    if (d8 >= -30) goto label_0x2e5b70;

label_0x2e5b30: ;
    r8 = DYMsg(self, @selector(overlay));
    if (!r8) goto label_0x2e5b4c;
    r9 = DYMsg(self, @selector(clearDisplay));

label_0x2e5b4c: ;
    goto label_0x2e5b60;

label_0x2e5b58: ;
    r10 = DYMsg(self, @selector(setPhase:), @"transport_not_started");

label_0x2e5b64: ;
    return;

label_0x2e5b70: ;
    r11 = DYMsg(r1, @selector(pkActive));
    if (!r11) goto label_0x2e5c00;
    r12 = DYMsg(r1, @selector(pkActive));
    r13 = DYMsg(r12, @selector(boolValue));
    if ((r13 & 1)) goto label_0x2e5bf8;
    r14 = DYMsg(r1, @selector(pkUpdated));
    if (!r14) goto label_0x2e5bf8;
    r15 = DYMsg(r1, @selector(pkUpdated));
    r16 = DYMsg(r1, @selector(updated));
    r17 = DYMsg(r15, @selector(compare:), r16);
    if (r17 != -1) goto label_0x2e5b30;
    goto label_0x2e5c00;

label_0x2e5c00: ;
    r18 = DYMsg(self, @selector(nodes));
    if (!r18) goto label_0x2e5dac;
    r19 = DYMsg(r1, @selector(seats));
    r20 = DYMsg(r1, @selector(teamScores));
    r21 = DYMsg(self, @selector(scores));
    if (!r21) goto label_0x2e5c90;
    r22 = DYMsg(self, @selector(lastSeats));
    if (r22 != r19) goto label_0x2e5c88;
    r23 = DYMsg(self, @selector(lastTeams));
    if (r23 == r20) goto label_0x2e5fec;

label_0x2e5c90: ;
    r24 = DYMsg(r1, @selector(battle));
    r25 = DYMsg(self, @selector(anchor));
    r26 = hook_or_fn_0x2b4a14(r24, r25, r19, r20);

label_0x2e5cd0: ;
    r27 = DYMsg(self, @selector(overlay));
    if (!r26) goto label_0x2e5db8;
    if (!r27) goto label_0x2e5e74;
    r28 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"binding");
    r29 = DYMsg(self, @selector(scores));
    r30 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"binding");
    r31 = DYMsg(r28, @selector(isEqual:), r30);
    if (!r31) goto label_0x2e5dd0;
    r32 = DYMsg(self, @selector(overlay));
    r33 = DYMsg(r32, @selector(superview));
    r34 = DYMsg(self, @selector(nodes));
    r35 = DYMsg(r34, @selector(bar));
    if (r33 != r35) goto label_0x2e5de4;
    goto label_0x2e5e74;

label_0x2e5dac: ;
    goto label_0x2e5b60;
    if (!r27) goto label_0x2e5dc4;
    r36 = DYMsg(self, @selector(clearDisplay));

label_0x2e5dc4: ;
    goto label_0x2e5fd8;
    r37 = DYMsg(self, @selector(clearDisplay));
    r38 = DYMsg(self, @selector(nodes));
    r39 = DYMsg(r38, @selector(setLeft:), 0);
    r40 = DYMsg(self, @selector(nodes));
    r41 = DYMsg(r40, @selector(setRight:), 0);
    r42 = DYMsg(self, @selector(nodes));
    r43 = DYMsg(self, @selector(nodes));
    r44 = DYMsg(r43, @selector(bar));
    r45 = hook_or_fn_0x2e6c38(r42, r44, DYCallSDK(NSClassFromString, @"UILynxView"), 0);
    if (!(r45 & 1)) goto label_0x2e5fcc;
    r46 = DYMsg(self, @selector(setScores:), r26);
    r47 = DYMsg(self, @selector(setLastSeats:), r19);
    r48 = DYMsg(self, @selector(setLastTeams:), r20);
    r49 = DYMsg(self, @selector(overlay));
    if (r49) goto label_0x2e5fa4;
    r50 = DYMsg(self, @selector(nodes));
    r51 = DYMsg(r50, @selector(bar));
    r52 = DYMsg(r51, @selector(bounds));
    r53 = DYMsg(DYMsg(objc_getClass("DY778PKOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r54 = DYMsg(self, @selector(nodes));
    r55 = DYMsg(r53, @selector(setNodes:), r54);
    r56 = DYMsg(self, @selector(nodes));
    r57 = DYMsg(r56, @selector(bar));
    r58 = DYMsg(r57, @selector(addSubview:), r53);
    r59 = DYMsg(self, @selector(setOverlay:), r53);
    r60 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), r53, @selector(tick:));
    r61 = DYMsg(self, @selector(setLink:), r60);
    r62 = DYMsg(self, @selector(link));
    r63 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r64 = DYMsg(r62, @selector(addToRunLoop:forMode:), r63, DYVal(NSRunLoopCommonModes));

label_0x2e5fa4: ;
    r65 = DYMsg(self, @selector(overlay));
    r66 = DYMsg(r65, @selector(update:), r26);
    goto label_0x2e5fd8;
    r67 = DYMsg(self, @selector(clearDisplay));
    r68 = DYMsg(self, @selector(setPhase:), @"colour_track_lost");
    goto label_0x2e5b64;

label_0x2e5fec: ;
    r69 = DYMsg(r1, @selector(battle));
    r70 = DYMsg(self, @selector(scores));
    r71 = DYMsg(r70, @selector(objectForKeyedSubscript:), @"binding");
    r72 = DYMsg(r71, @selector(firstObject));
    r73 = DYMsg(r69, @selector(isEqual:), r72);
    if (!(r73 & 1)) goto label_0x2e5c90;
    r74 = DYMsg(self, @selector(scores));
    goto label_0x2e5cd0;

label_0x2e5b60: ;
label_0x2e5bf8: ;
label_0x2e5c88: ;
label_0x2e5db8: ;
label_0x2e5dd0: ;
label_0x2e5de4: ;
label_0x2e5e74: ;
label_0x2e5fcc: ;
label_0x2e5fd8: ;
    return;
}

// [0x2e6084..0x2e6554]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x0, local_0x28;
    DYVal v0, v2;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(host));
    r2 = DYMsg(self, @selector(room));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2e6280;
    if (!r1) goto label_0x2e6280;
    if (g_data_0x88e868) goto label_0x2e60f8;
    r4 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToWeakObjectsMapTable));
    g_data_0x88e868 = r4;

label_0x2e60f8: ;
    r5 = DYMsg(v0, @selector(objectForKey:), r1);
    if (r5 == self) goto label_0x2e611c;
    r6 = DYMsg(g_data_0x88e868, @selector(setObject:forKey:), self, r1);

label_0x2e611c: ;
    r7 = DYCallSDK(CACurrentMediaTime);
    r8 = DYMsg(self, @selector(nextNativeScan));
    if (d8 < d0) goto label_0x2e6180;
    r9 = DYMsg(self, @selector(setNextNativeScan:), v2);
    r10 = DYMsg(self, @selector(host));
    r11 = DYMsg(self, @selector(room));
    r12 = hook_or_fn_0x2e66c4(r10, r11);
    r13 = DYMsg(self, @selector(setNativeSignals:), r12);

label_0x2e6180: ;
    r14 = DYMsg(self, @selector(nodes));
    if (!r14) goto label_0x2e61b0;
    r15 = DYMsg(self, @selector(bound));
    if ((r15 & 1)) goto label_0x2e61b0;
    r16 = DYMsg(self, @selector(clearDisplay));
    r17 = DYMsg(self, @selector(setNodes:), 0);

label_0x2e61b0: ;
    r18 = DYMsg(self, @selector(nodes));
    if (!r18) goto label_0x2e6288;
    r19 = DYMsg(self, @selector(nodes));
    r20 = hook_or_fn_0x2e4858(r19);
    if (r15 < 0x7ff0000000000000) goto label_0x2e62fc;
    r21 = DYMsg(self, @selector(nodes));
    r22 = DYMsg(r21, @selector(setLeft:), 0);
    r23 = DYMsg(self, @selector(nodes));
    r24 = DYMsg(r23, @selector(setRight:), 0);
    r25 = DYMsg(self, @selector(nodes));
    r26 = DYMsg(self, @selector(nodes));
    r27 = DYMsg(r26, @selector(bar));
    r28 = hook_or_fn_0x2e6c38(r25, r27, DYCallSDK(NSClassFromString, @"UILynxView"), 0);
    goto label_0x2e62f8;
    r29 = DYMsg(self, @selector(stop));
    goto label_0x2e653c;

label_0x2e6288: ;
    r30 = DYMsg(v0, @selector(nextSearch));
    if (d8 < d0) goto label_0x2e62fc;
    r31 = DYMsg(self, @selector(setNextSearch:), v2);
    r32 = DYMsg(@{@"colourTrackFound": @(0x0001ef), @"labelPairFound": @(0x0001ef), @"lynxRootsVisited": @(0x801cc0), @"mineLabelFound": @(0x0001ef), @"otherLabelFound": @(0x0001ef)}, @selector(mutableCopy));
    r33 = DYMsg(self, @selector(host));
    r34 = DYMsg(r33, @selector(viewIfLoaded));
    r35 = hook_or_fn_0x2e6a80(r34, r32);
    r36 = DYMsg(self, @selector(setNodes:), r35);
    r37 = DYMsg(self, @selector(setSearch:), r32);

label_0x2e62fc: ;
    r38 = DYMsg(self, @selector(nativeSignals));
    r39 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"nativePKState");
    r40 = DYMsg(r39, @selector(isEqual:), @"pk");
    if (!(r40 & 1)) goto label_0x2e6340;
    goto label_0x2e6350;

label_0x2e6340: ;
    r41 = DYMsg(r39, @selector(isEqual:), @"multi_pk");

label_0x2e6350: ;
    r42 = DYMsg(self, @selector(nodes));
    if (r42) goto label_0x2e63e8;
    r43 = DYMsg(r39, @selector(isEqual:), @"inactive");
    if (!(r43 & 1)) goto label_0x2e63e8;
    r44 = DYMsg(self, @selector(push));
    if (!r44) goto label_0x2e63ec;
    r45 = DYMsg(self, @selector(push));
    r46 = DYMsg(r45, @selector(setChanged:), 0);
    r47 = DYMsg(self, @selector(push));
    r48 = DYMsg(r47, @selector(close));
    r49 = DYMsg(self, @selector(setPush:), 0);
    r50 = DYMsg(self, @selector(setNextConnect:), 0);
    r51 = DYMsg(self, @selector(clearDisplay));
    goto label_0x2e6534;

label_0x2e63ec: ;
    r52 = DYMsg(self, @selector(nodes));
    if (!((r52 != 0) & 1)) goto label_0x2e6410;
    goto label_0x2e6428;

label_0x2e6410: ;
    r53 = DYMsg(self, @selector(push));
    if (!r53) goto label_0x2e652c;

label_0x2e6428: ;
    r54 = DYMsg(self, @selector(push));
    if (r54) goto label_0x2e649c;
    r55 = DYMsg(objc_getClass("DY778LAPush"), @selector(new));
    r56 = DYMsg(self, @selector(setPush:), r55);
    *&local_0x28 = /* weak */ self;
    r57 = DYMsg(self, @selector(push));
    r58 = DYMsg(r57, @selector(setChanged:), &local_0x0);

label_0x2e649c: ;
    r59 = DYMsg(self, @selector(push));
    r60 = DYMsg(r59, @selector(receiving));
    if ((r60 & 1)) goto label_0x2e6520;
    r61 = DYMsg(self, @selector(push));
    r62 = DYMsg(r61, @selector(connecting));
    if ((r62 & 1)) goto label_0x2e651c;
    r63 = DYMsg(self, @selector(nextConnect));
    if (d8 < d9) goto label_0x2e6524;
    r64 = DYMsg(self, @selector(setNextConnect:), v2);
    r65 = DYMsg(self, @selector(push));
    r66 = DYMsg(self, @selector(room));
    r67 = DYMsg(r65, @selector(connectRoom:), r66);
    r68 = DYMsg(self, @selector(render));
    goto label_0x2e6538;

label_0x2e652c: ;
    r69 = DYMsg(self, @selector(setPhase:), @"no_native_pk_or_score_bar");
    return;
    r70 = __Unwind_Resume(r1, @"no_native_pk_or_score_bar");

label_0x2e6280: ;
label_0x2e62f8: ;
label_0x2e63e8: ;
label_0x2e651c: ;
label_0x2e6520: ;
label_0x2e6524: ;
label_0x2e6534: ;
label_0x2e6538: ;
label_0x2e653c: ;
    return;
}

// [0x2e6554..0x2e6568]
- (id)host {
    return self->_host;
}

// [0x2e6568..0x2e656c]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2e656c..0x2e6570]
- (id)room {
    return self->_room;
}

// [0x2e6570..0x2e6574]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x2e6574..0x2e6578]
- (id)anchor {
    return self->_anchor;
}

// [0x2e6578..0x2e657c]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x2e657c..0x2e6580]
- (id)push {
    return self->_push;
}

// [0x2e6580..0x2e659c]
- (void)setPush:(id)push {
    self->_push = push;
    return;
}

// [0x2e659c..0x2e65a0]
- (id)nodes {
    return self->_nodes;
}

// [0x2e65a0..0x2e65bc]
- (void)setNodes:(id)nodes {
    self->_nodes = nodes;
    return;
}

// [0x2e65bc..0x2e65c0]
- (id)overlay {
    return self->_overlay;
}

// [0x2e65c0..0x2e65dc]
- (void)setOverlay:(id)overlay {
    self->_overlay = overlay;
    return;
}

// [0x2e65dc..0x2e65e0]
- (id)link {
    return self->_link;
}

// [0x2e65e0..0x2e65fc]
- (void)setLink:(id)link {
    self->_link = link;
    return;
}

// [0x2e65fc..0x2e6600]
- (id)scores {
    return self->_scores;
}

// [0x2e6600..0x2e6604]
- (void)setScores:(id)scores {
    self->_scores = scores;
    return;
}

// [0x2e6604..0x2e6608]
- (id)search {
    return self->_search;
}

// [0x2e6608..0x2e660c]
- (void)setSearch:(id)search {
    self->_search = search;
    return;
}

// [0x2e660c..0x2e6610]
- (id)nativeSignals {
    return self->_nativeSignals;
}

// [0x2e6610..0x2e6614]
- (void)setNativeSignals:(id)nativeSignals {
    self->_nativeSignals = nativeSignals;
    return;
}

// [0x2e6614..0x2e6618]
- (id)phase {
    return self->_phase;
}

// [0x2e6618..0x2e661c]
- (void)setPhase:(id)phase {
    self->_phase = phase;
    return;
}

// [0x2e661c..0x2e6620]
- (id)lastSeats {
    return self->_lastSeats;
}

// [0x2e6620..0x2e663c]
- (void)setLastSeats:(id)lastSeats {
    self->_lastSeats = lastSeats;
    return;
}

// [0x2e663c..0x2e6640]
- (id)lastTeams {
    return self->_lastTeams;
}

// [0x2e6640..0x2e665c]
- (void)setLastTeams:(id)lastTeams {
    self->_lastTeams = lastTeams;
    return;
}

// [0x2e665c..0x2e6660]
- (double)nextSearch {
    return self->_nextSearch;
}

// [0x2e6660..0x2e6664]
- (void)setNextSearch:(double)nextSearch {
    self->_nextSearch = nextSearch;
    return;
}

// [0x2e6664..0x2e6668]
- (double)nextConnect {
    return self->_nextConnect;
}

// [0x2e6668..0x2e666c]
- (void)setNextConnect:(double)nextConnect {
    self->_nextConnect = nextConnect;
    return;
}

// [0x2e666c..0x2e6670]
- (double)nextNativeScan {
    return self->_nextNativeScan;
}

// [0x2e6670..0x2e6674]
- (void)setNextNativeScan:(double)nextNativeScan {
    self->_nextNativeScan = nextNativeScan;
    return;
}


@end
