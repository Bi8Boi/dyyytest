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
    r1 = [arg0[0x20] gap];
    r2 = [(id)r1 setHidden:0];
    r3 = [arg0[0x20] gap];
    r4 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [arg0[0x20] gap];
    r6 = [(id)r5 layer];
    r7 = [(id)r6 cornerRadius];
    if (d8 == (arg0[0x48] * 0.5)) goto label_0x2e4b18;
    r8 = [arg0[0x20] gap];
    r9 = [(id)r8 layer];
    r10 = [(id)r9 setCornerRadius:arg0[0x48]];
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
    r1 = [(id)arg0 superlayer];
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
    r1 = DY_SDK_CALL(CGRectGetMidY, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGRectGetMinX, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMidY, r3, arg1, arg2, arg3);
    if (d0 > 2) goto label_0x2e4c84;
    r5 = DY_SDK_CALL(CGRectGetMidY, r4, arg1, arg2, arg3);
    if (d0 > 2) goto label_0x2e4c84;
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, arg1, arg2, arg3);
    if (d0 > 2) goto label_0x2e4c84;
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, arg1, arg2, arg3);
    if (d0 <= 2) goto label_0x2e4ca4;

label_0x2e4c88: ;
    return v0;

label_0x2e4ca4: ;
    r8 = DY_SDK_CALL(CGRectGetWidth);
    r9 = DY_SDK_CALL(CGRectGetMinX, r8);
    r10 = DY_SDK_CALL(CGRectGetMaxX, r9);
    r11 = DY_SDK_CALL(CGRectGetMinX, r10);
    r12 = DY_SDK_CALL(CGRectGetMaxX, r11);
    if (d7 hi 0.0) goto label_0x2e4d38;
    if ((d0 - d6) ls (d11 - d6)) goto label_0x2e4d44;

label_0x2e4d3c: ;
    goto label_0x2e4c88;
    if (d1 <= d7) goto label_0x2e4d3c;
    if (d2 hi 0.0) goto label_0x2e4d3c;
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
    r1 = [NSHashTable hashTableWithOptions:512];

label_0x2e6720: ;
    if (!arg0) goto label_0x2e6784;
    if (!96) goto label_0x2e6784;
    r2 = [(id)r1 containsObject:arg0];
    if ((r2 & 1)) goto label_0x2e6778;
    r3 = hook_or_fn_0x2e7b10(arg0, arg1, 0, r1);
    if (r3) goto label_0x2e6780;
    r4 = [(id)arg0 parentViewController];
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
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, @selector(unsignedIntegerValue));
    if (!(r14 & 1)) goto label_0x2e6888;
    r15 = [(id)r13 unsignedIntegerValue];
    goto label_0x2e688c;

label_0x2e6888: ;
    r16 = [(id)r8 boolValue];
    if (!(r16 & 1)) goto label_0x2e68a8;
    goto label_0x2e68b8;
    r17 = [(id)r6 boolValue];
    if (!(r17 & 1)) goto label_0x2e6a4c;
    r18 = [NSNumber numberWithInt:(v0 != 0)];
    if (r6) goto label_0x2e6924;
    r19 = [NSNull null];

label_0x2e6924: ;
    if (r8) goto label_0x2e6950;
    r20 = [NSNull null];

label_0x2e6950: ;
    r21 = [(id)r10 boolValue];
    if (!(r21 & 1)) goto label_0x2e6974;
    goto label_0x2e6990;

label_0x2e6974: ;
    r22 = [(id)r12 boolValue];

label_0x2e6990: ;
    r23 = [NSNumber numberWithInt:v2];
    r24 = [NSNumber numberWithUnsignedInteger:((0 < 64) ? 0 : 64)];
    r25 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x30 count:6];
    if (r8) goto label_0x2e6a04;

label_0x2e6a04: ;
    if (r6) goto label_0x2e6a10;
    if ((*stack_chk_guard) != v8) goto label_0x2e6a7c;
    return r25;

label_0x2e6a4c: ;
    if (!r20) goto label_0x2e68b8;
    if (!r8) goto label_0x2e68b8;
    r26 = [(id)r20 boolValue];
    if ((r26 & 1)) goto label_0x2e68b8;
    r27 = [(id)r8 boolValue];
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
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x2e6c14;
    if (!DY_SDK_CALL(NSClassFromString, @"UILynxView")) goto label_0x2e6c14;
    r2 = [NSMutableArray arrayWithObject:arg0];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x2e6c20;
    if (!0xa28) goto label_0x2e6c20;
    r4 = [(id)r2 lastObject];
    r5 = [(id)r2 removeLastObject];
    r6 = [(id)r4 isHidden];
    if ((r6 & 1)) goto label_0x2e6c0c;
    r7 = [(id)r4 alpha];
    if (d0 > 0.02) goto label_0x2e6c0c;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"LynxView"), arg0, arg3);
    if ((r8 & 1)) goto label_0x2e6b78;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AnnieLiveBizAnnieXCardView"), arg0, arg3);
    if ((r9 & 1)) goto label_0x2e6b78;
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"UILynxView"), arg0, arg3);
    if (!(r10 & 1)) goto label_0x2e6bf0;
    r11 = hook_or_fn_0x2e7100(r4, arg0, arg0, arg3);
    if (!r11) goto label_0x2e6c0c;
    r12 = [(id)arg1 objectForKeyedSubscript:@"lynxRootsVisited"];
    r13 = [(id)r12 unsignedIntegerValue];
    r14 = [NSNumber numberWithUnsignedInteger:(r13 + 1)];
    r15 = [(id)arg1 setObject:r14 forKeyedSubscript:@"lynxRootsVisited"];
    r16 = hook_or_fn_0x2e7234(r4, arg0, DY_SDK_CALL(NSClassFromString, @"UILynxView"), &local_0x8);
    if (r16) goto label_0x2e6c1c;
    goto label_0x2e6c08;

label_0x2e6bf0: ;
    r17 = [(id)r4 subviews];
    r18 = [(id)r2 addObjectsFromArray:r17];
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
    if (arg3 hi 5) goto label_0x2e6c8c;
    r1 = [(id)arg1 subviews];
    r2 = [(id)r1 count];
    if (r2 ls 32) goto label_0x2e6c94;

label_0x2e6c8c: ;
    goto label_0x2e7084;

label_0x2e6c94: ;
    r3 = [(id)arg0 bar];
    r4 = [(id)r3 bounds];
    r5 = [(id)arg1 bounds];
    r6 = [(id)arg1 convertRect:r3 toView:v3];
    if (d1 > 2) goto label_0x2e6cdc;
    if (d1 <= 2) goto label_0x2e6ce4;

label_0x2e6cdc: ;
    goto label_0x2e7080;

label_0x2e6ce4: ;
    r7 = [(id)arg1 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (!r8) goto label_0x2e6ef4;

label_0x2e6d34: ;

label_0x2e6d38: ;
    if ((*v8) == (*v8)) goto label_0x2e6d48;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x2e6d48: ;
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], arg2);
    if (!(r10 & 1)) goto label_0x2e6ed8;
    r11 = [v8[0] isHidden];
    if ((r11 & 1)) goto label_0x2e6ed8;
    r12 = [v8[0] alpha];
    if (d0 > d9) goto label_0x2e6ed8;
    r13 = [v8[0] bounds];
    r14 = DY_SDK_CALL(CGRectIsEmpty, r13, arg2);
    if ((r14 & 1)) goto label_0x2e6ed8;
    r15 = [(id)arg0 mine];
    r16 = [(id)r15 isDescendantOfView:v8[0]];
    if (!(r16 & 1)) goto label_0x2e6da4;
    goto label_0x2e6ed8;

label_0x2e6da4: ;
    r17 = [(id)arg0 other];
    r18 = [(id)r17 isDescendantOfView:v8[0]];
    if ((r18 & 1)) goto label_0x2e6ed8;
    r19 = [v8[0] bounds];
    r20 = [v8[0] convertRect:r3 toView:v3];
    if (d0 > d8) goto label_0x2e6ed8;
    r21 = DY_SDK_CALL(CGRectGetMidY, r20, r3);
    r22 = DY_SDK_CALL(CGRectGetMidY, r21, r3);
    if (d0 <= 2) goto label_0x2e6e24;
    goto label_0x2e6ed8;
    r23 = DY_SDK_CALL(CGRectGetMinX, r22, r3);
    r24 = DY_SDK_CALL(CGRectGetMinX, r23, r3);
    r25 = DY_SDK_CALL(CGRectGetMaxX, r24, r3);
    r26 = DY_SDK_CALL(CGRectGetMaxX, r25, r3);
    if ((d10 ls 2) == (d0 ls 2)) goto label_0x2e6ed4;
    if (v9 ls 0) goto label_0x2e7048;
    if (((d0 != 2) & 1)) goto label_0x2e7048;
    goto label_0x2e6d9c;

label_0x2e6ed4: ;
    if ((0 + 1) < r8) goto label_0x2e6d38;
    r27 = [(id)r7 countByEnumeratingWithState:&local_0xb0 objects:&local_0x170 count:16];
    if (r27) goto label_0x2e6d34;
    goto label_0x2e6ef8;

label_0x2e6ef4: ;
    if (!v8) goto label_0x2e6f68;
    if (!v8) goto label_0x2e6f68;
    r28 = [(0 + 1) bounds];
    r29 = [(0 + 1) convertRect:r3 toView:v3];
    r30 = [(d10 ls 2) bounds];
    r31 = [(d10 ls 2) convertRect:r3 toView:v3];
    r32 = hook_or_fn_0x2e4b8c(r31, r3);
    if (v8 <= 9218868437227405311) goto label_0x2e705c;
    r33 = [(id)arg1 subviews];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (!r34) goto label_0x2e7048;

label_0x2e6f98: ;
    if ((*v8) == (*v8)) goto label_0x2e6fa8;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

label_0x2e6fa8: ;
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], arg2);
    if (!(r36 & 1)) goto label_0x2e7008;
    r37 = [(id)arg0 mine];
    if (v8[0] == r37) goto label_0x2e7004;
    r38 = [(id)arg0 other];
    if (v8[0] == r38) goto label_0x2e7000;
    r39 = [v8[0] isHidden];
    if ((r39 & 1)) goto label_0x2e7000;
    r40 = [v8[0] alpha];
    if (d0 >= d8) goto label_0x2e7014;
    if ((0 + 1) < r34) goto label_0x2e6f9c;
    goto label_0x2e7038;

label_0x2e7014: ;
    r41 = hook_or_fn_0x2e6c38(arg0, v8[0], arg2, (0 + 1));
    if ((r41 & 1)) goto label_0x2e7054;
    goto label_0x2e7008;
    r42 = [(id)r33 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (r42) goto label_0x2e6f98;
    goto label_0x2e7074;
    goto label_0x2e7070;

label_0x2e705c: ;
    r43 = [(id)arg0 setLeft:v2];
    r44 = [(id)arg0 setRight:v2];

label_0x2e7070: ;

label_0x2e7074: ;
    if ((*stack_chk_guard) != v8) goto label_0x2e70a4;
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
    r1 = [(id)*(arg0 + 0x20) nodes];
    if (!r1) goto label_0x2e70f0;
    r2 = [(id)*(arg0 + 0x20) bound];
    if ((r2 & 1)) goto label_0x2e70f0;
    r3 = [(id)*(arg0 + 0x20) clearDisplay];
    r4 = [(id)*(arg0 + 0x20) setNodes:0];
    r5 = [(id)*(arg0 + 0x20) render];
    return *(arg0 + 0x20);

label_0x2e70f0: ;
    return (DYVal)DYVal();
}

// [0x2e7100..0x2e7234]
DYVal hook_or_fn_0x2e7100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 window];
    if (!arg0) goto label_0x2e7204;
    if (!r1) goto label_0x2e7204;
    r2 = [(id)arg0 isDescendantOfView:arg1];
    if (!r2) goto label_0x2e7208;
    if (!arg0) goto label_0x2e7198;

label_0x2e7160: ;
    if (arg0 == arg1) goto label_0x2e7198;
    r3 = [(id)arg0 isHidden];
    if ((r3 & 1)) goto label_0x2e7200;
    r4 = [(id)arg0 alpha];
    if (d0 > d8) goto label_0x2e7200;
    r5 = [(id)arg0 superview];
    if (r5) goto label_0x2e7160;
    r6 = [(id)arg0 bounds];
    r7 = [(id)arg0 convertRect:arg1 toView:v3];
    r8 = [(id)arg1 bounds];
    r9 = DY_SDK_CALL(CGRectIntersectsRect, r8, arg1);
    if (!r9) goto label_0x2e722c;
    r10 = [(id)arg1 window];
    r11 = [(id)r10 bounds];
    r12 = [(id)arg0 bounds];
    r13 = [(id)arg1 window];
    r14 = [(id)arg0 convertRect:r13 toView:v3];
    r15 = DY_SDK_CALL(CGRectIntersectsRect, r14, r13);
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
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [NSMutableArray new];
    r3 = [NSMutableArray new];
    r4 = [(id)r1 count];
    if (!r4) goto label_0x2e73b0;
    if (!(*arg3)) goto label_0x2e73b0;
    if (!-400) goto label_0x2e73b0;
    r5 = [(id)r1 lastObject];
    r6 = [(id)r1 removeLastObject];
    *arg3 = ((*arg3) - 1);
    r7 = [(id)r5 isHidden];
    if ((r7 & 1)) goto label_0x2e73a4;
    r8 = [(id)r5 alpha];
    if (d0 > 0.02) goto label_0x2e73a4;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, arg2, arg0, arg3);
    if (!(r9 & 1)) goto label_0x2e7388;
    r10 = [(id)r5 accessibilityLabel];
    r11 = hook_or_fn_0x2e79d8(r10, 0, arg0, arg3);
    if (!r11) goto label_0x2e734c;
    r12 = [(id)r2 count];
    if (r12 < 4) goto label_0x2e7378;

label_0x2e734c: ;
    r13 = hook_or_fn_0x2e79d8(r10, 1);
    if (!r13) goto label_0x2e7384;
    r14 = [(id)r3 count];
    if (r14 hi 3) goto label_0x2e7384;
    r15 = [(id)r3 addObject:r5];
    r16 = [(id)v4 setObject:kCFBooleanTrue forKeyedSubscript:@"otherLabelFound"];

label_0x2e7388: ;
    r17 = [(id)r5 subviews];
    r18 = [(id)r1 addObjectsFromArray:r17];
    goto label_0x2e72c0;

label_0x2e73b0: ;
    r19 = [(id)r2 count];
    if (!r19) goto label_0x2e73d4;
    r20 = [(id)r3 count];
    if (!r20) goto label_0x2e73d4;
    r21 = [(id)v4 setObject:kCFBooleanTrue forKeyedSubscript:@"labelPairFound"];
    r22 = [(id)r2 countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (!r22) goto label_0x2e7628;

label_0x2e7400: ;
    if ((*v8) == (*v8)) goto label_0x2e7410;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2e7410: ;
    r24 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r24) goto label_0x2e7600;

label_0x2e7438: ;
    if ((*v8) == (*v8)) goto label_0x2e7448;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r26 = [(id)arg0 superview];
    r27 = [v8[0] superview];

label_0x2e7480: ;
    if (!r27) goto label_0x2e7504;
    if (r27 == r26) goto label_0x2e7504;
    r28 = [(*v8)[0] isDescendantOfView:r27];
    if ((r28 & 1)) goto label_0x2e74b8;
    r29 = [(id)r27 superview];
    goto label_0x2e7480;

label_0x2e74b8: ;
    if (r29 == (*v8)[0]) goto label_0x2e7500;
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, arg2);
    if (!(r30 & 1)) goto label_0x2e7500;
    r31 = [(id)r29 bounds];
    if (d3 > d9) goto label_0x2e7500;
    r32 = [(id)r29 bounds];
    if (d3 > 44) goto label_0x2e7500;
    r33 = [(id)r29 bounds];
    r34 = [(id)r29 bounds];
    if (d8 <= (d3 * d10)) goto label_0x2e7550;

label_0x2e7500: ;
    if (!0) goto label_0x2e7540;
    r35 = [0 bar];
    r36 = hook_or_fn_0x2e7100(r35, arg1);
    if ((r36 & 1)) goto label_0x2e769c;
    if ((0 + 1) < r24) goto label_0x2e743c;
    goto label_0x2e75f0;
    r37 = [v8[0] bounds];
    r38 = [v8[0] convertRect:r29 toView:v3];
    r39 = [(id)r36 bounds];
    r40 = [(id)r36 convertRect:r29 toView:v3];
    r41 = DY_SDK_CALL(CGRectGetMinX, r40, arg1, r29);
    r42 = [(id)r29 bounds];
    r43 = DY_SDK_CALL(CGRectGetMidX, r42, arg1, r29);
    if (d12 >= d0) goto label_0x2e75e0;
    r44 = DY_SDK_CALL(CGRectGetMaxX, r43, arg1, r29);
    r45 = [(id)r29 bounds];
    r46 = DY_SDK_CALL(CGRectGetMidX, r45, arg1, r29);
    if (d8 ls d0) goto label_0x2e75e0;
    r47 = [DY778PKNodes new];
    r48 = [(id)r47 setMine:v8[0]];
    r49 = [(id)r47 setOther:r36];
    r50 = [(id)r47 setBar:r29];
    r51 = hook_or_fn_0x2e6c38(r47, r29, arg2, 0);
    goto label_0x2e75e4;

label_0x2e75e0: ;

label_0x2e75e4: ;
    goto label_0x2e7504;
    r52 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r52) goto label_0x2e7438;
    if ((r47 + 1) < v8) goto label_0x2e7404;
    r53 = [(*v8) countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (r53) goto label_0x2e7400;
    r54 = [(*v8) count];
    r55 = [(id)r3 count];
    if ((r55 + r54) != 1) goto label_0x2e7770;
    r56 = [(*v8) firstObject];
    if (r56) goto label_0x2e7670;
    r57 = [(id)r3 firstObject];

label_0x2e7670: ;
    r58 = [(id)r57 accessibilityLabel];
    r59 = [(id)r58 containsString:@"落后"];
    if (!(r59 & 1)) goto label_0x2e76cc;
    goto label_0x2e7734;
    r60 = [(id)v4 setObject:kCFBooleanTrue forKeyedSubscript:@"colourTrackFound"];
    goto label_0x2e7774;

label_0x2e76cc: ;
    r61 = [(id)r2 firstObject];
    if (r61) goto label_0x2e7700;
    r62 = [(id)r3 firstObject];

label_0x2e7700: ;
    r63 = [(id)r62 accessibilityLabel];
    r64 = [(id)r63 containsString:@"领先"];
    if (r61) goto label_0x2e772c;
    if (r56) goto label_0x2e7740;
    if (!r64) goto label_0x2e7770;
    r65 = [(id)r2 firstObject];
    if (!r65) goto label_0x2e77a4;
    goto label_0x2e77b8;

label_0x2e7770: ;
    if ((*stack_chk_guard) != v8) goto label_0x2e79d4;
    return 0;

label_0x2e77a4: ;
    r66 = [(id)r3 firstObject];
    r67 = [(id)r66 superview];
    if (!r67) goto label_0x2e79cc;

label_0x2e7800: ;
    r68 = [(id)arg0 superview];
    if (r67 == r68) goto label_0x2e79cc;
    if (!0) goto label_0x2e7878;
    r69 = [(id)r67 bounds];
    r70 = [0 bar];
    r71 = [(id)r70 bounds];
    if (d0 > d14) goto label_0x2e79c8;
    r72 = [(id)r67 bounds];
    r73 = [0 bar];
    r74 = [(id)r73 bounds];
    if (d8 > d14) goto label_0x2e79cc;

label_0x2e7878: ;
    r75 = DY_SDK_CALL(objc_opt_isKindOfClass, r67, arg2);
    if (!(r75 & 1)) goto label_0x2e79a8;
    r76 = [(id)r67 bounds];
    if (d3 > d13) goto label_0x2e79a8;
    r77 = [(id)r67 bounds];
    if (d3 > 44) goto label_0x2e79a8;
    r78 = [(id)r67 bounds];
    r79 = [(id)r67 bounds];
    if (d8 > (d3 * d12)) goto label_0x2e79a8;
    r80 = [(id)r66 bounds];
    r81 = [(id)r66 convertRect:r67 toView:v3];
    r82 = [(id)r2 count];
    if (!r82) goto label_0x2e78f0;
    r83 = DY_SDK_CALL(CGRectGetMinX, r82, arg2, r67);
    r84 = [(id)r67 bounds];
    r85 = DY_SDK_CALL(CGRectGetMinX, r84, arg2, r67);
    goto label_0x2e790c;
    r86 = [(id)r67 bounds];
    r87 = DY_SDK_CALL(CGRectGetMaxX, r86, arg2, r67);
    r88 = DY_SDK_CALL(CGRectGetMaxX, r87, arg2, r67);

label_0x2e790c: ;
    if (d8 > -2) goto label_0x2e79a8;
    r89 = [(id)r67 bounds];
    if (d8 > (d2 * d15)) goto label_0x2e79a8;
    r90 = hook_or_fn_0x2e7100(r67, arg1);
    if (!r90) goto label_0x2e79a8;
    r91 = [DY778PKNodes new];
    r92 = [(id)r2 firstObject];
    r93 = [(id)r91 setMine:r92];
    r94 = [(id)r3 firstObject];
    r95 = [(id)r91 setOther:r94];
    r96 = [(id)r91 setBar:r67];
    r97 = hook_or_fn_0x2e6c38(r91, r67, arg2, 0);
    if (!r97) goto label_0x2e79a4;
    r98 = [(id)v4 setObject:kCFBooleanTrue forKeyedSubscript:@"colourTrackFound"];

label_0x2e79a8: ;
    r99 = [(id)r67 superview];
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
    r1 = [super init];
    if (!r1) goto label_0x2e4e34;
    r2 = [(id)r1 setHost:host];
    r3 = [(id)r1 setRoom:room];
    r4 = [(id)r1 setAnchor:anchor];
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 addObserver:r1 selector:@selector(inactive:) name:(*UIApplicationWillResignActiveNotification) object:0];
    r7 = [(id)r5 addObserver:r1 selector:@selector(preferences:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    return r1;

label_0x2e4e34: ;
    return (id)DYVal();
}

// [0x2e4e4c..0x2e4e50]
- (void)inactive:(id)inactive {
    [self stop];
    return;
}

// [0x2e4e50..0x2e4ec0]
- (void)updateAnchor:(id)updateAnchor {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2a1c1c(updateAnchor, updateAnchor);
    r2 = [self anchor];
    r3 = [(id)r2 isEqual:((r1 == 0) ? @"" : r1)];
    if ((r3 & 1)) goto label_0x2e4eb4;
    r4 = [self setAnchor:((r1 == 0) ? @"" : r1)];
    r5 = [self clearDisplay];
    r6 = [self render];

label_0x2e4eb4: ;
    return;
}

// [0x2e4ec0..0x2e4f98]
- (void)preferences:(id)preferences {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    r1 = [preferences userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:@"key"];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2e4f1c;
    r4 = [(id)r2 hasPrefix:@"livePK."];
    if (!r4) goto label_0x2e4f88;
    r5 = [NSThread isMainThread];
    if (!(r5 & 1)) goto label_0x2e4f60;
    r6 = [self overlay];
    r7 = [(id)r6 style];
    r8 = [self overlay];
    if (!r8) goto label_0x2e4f88;
    r9 = [self refresh];
    goto label_0x2e4f88;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, @"livePK.");
    return;

label_0x2e4f1c: ;
label_0x2e4f60: ;
label_0x2e4f88: ;
    return;
}

// [0x2e4f98..0x2e5004]
- (void)clearDisplay {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self link];
    r2 = [(id)r1 invalidate];
    r3 = [self setLink:0];
    r4 = [self overlay];
    r5 = [(id)r4 detach];
    r6 = [self setOverlay:0];
    r7 = [self setScores:0];
    r8 = [self setLastSeats:0];
    [self setLastTeams:0];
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
    r1 = [self push];
    r2 = [self nativeSignals];
    r3 = [NSMutableDictionary dictionaryWithDictionary:((r2 == 0) ? @{@"nativePKState": @"unknown", @"roomModelFound": 0x0001ef} : r2)];
    r4 = [self search];
    r5 = [(id)r3 addEntriesFromDictionary:((r4 == 0) ? NSDictionary0__struct : r4)];
    r6 = [(id)r1 pkActive];
    if (!r6) goto label_0x2e50bc;
    r7 = [(id)r6 boolValue];
    goto label_0x2e514c;

label_0x2e50bc: ;
    r8 = [(id)r1 battle];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2e510c;
    r10 = [(id)r1 updated];
    if (!r10) goto label_0x2e510c;
    r11 = [(id)r1 battleFinished];
    if ((r11 & 1)) goto label_0x2e510c;
    r12 = [(id)r1 battleSettled];
    if ((r12 & 1)) goto label_0x2e510c;
    goto label_0x2e5140;

label_0x2e510c: ;
    r13 = [(id)r3 objectForKeyedSubscript:@"nativePKState"];
    if (!r9) goto label_0x2e5144;

label_0x2e514c: ;
    r14 = [(id)r1 seats];
    r15 = [(id)r1 teamScores];
    r16 = [self scores];
    if (!r16) goto label_0x2e51b8;
    goto label_0x2e51fc;

label_0x2e51b8: ;
    r17 = [(id)r1 battle];
    r18 = [self anchor];
    r19 = hook_or_fn_0x2b4a14(r17, r18, ((r14 == 0) ? NSArray0__struct : r14), ((r15 == 0) ? NSArray0__struct : r15));
    if (!r1) goto label_0x2e5228;
    r20 = [(id)r1 receiving];
    if (!(r20 & 1)) goto label_0x2e5234;
    r21 = [(id)r1 battleFinished];
    if ((r21 & 1)) goto label_0x2e521c;
    r22 = [(id)r1 battleSettled];
    if (!(r22 & 1)) goto label_0x2e5728;

label_0x2e521c: ;
    goto label_0x2e5254;

label_0x2e5228: ;
    goto label_0x2e5254;

label_0x2e5234: ;
    r23 = [(id)r1 connecting];

label_0x2e5258: ;
    r24 = [self phase];
    r25 = [(id)r3 setObject:((r24 == 0) ? @"refresh" : r24) forKeyedSubscript:@"phase"];
    r26 = [(id)r3 setObject:((r13 == 0) ? @"unknown" : r13) forKeyedSubscript:@"pkState"];
    r27 = [(id)r1 receiving];
    r28 = [NSNumber numberWithBool:r27];
    r29 = [(id)r3 setObject:r28 forKeyedSubscript:@"transportConnected"];
    r30 = [(id)r1 connecting];
    r31 = [NSNumber numberWithBool:r30];
    r32 = [(id)r3 setObject:r31 forKeyedSubscript:@"transportConnecting"];
    r33 = [(id)r1 battle];
    r34 = [(id)r33 length];
    r35 = [NSNumber numberWithInt:(r34 != 0)];
    r36 = [(id)r3 setObject:r35 forKeyedSubscript:@"battleKnown"];
    r37 = [(id)r1 battleFinished];
    if (!(r37 & 1)) goto label_0x2e5354;
    goto label_0x2e535c;
    r38 = [(id)r1 battleSettled];

label_0x2e535c: ;
    r39 = [NSNumber numberWithInt:v2];
    r40 = [(id)r3 setObject:r39 forKeyedSubscript:@"battleFinished"];
    r41 = [((r14 == 0) ? NSArray0__struct : r14) count];
    r42 = [NSNumber numberWithUnsignedInteger:r41];
    r43 = [(id)r3 setObject:r42 forKeyedSubscript:@"seatCount"];
    r44 = [((r15 == 0) ? NSArray0__struct : r15) count];
    r45 = [NSNumber numberWithUnsignedInteger:r44];
    r46 = [(id)r3 setObject:r45 forKeyedSubscript:@"teamScoreCount"];
    r47 = [(id)r3 setObject:((r23 != 0) ? @"connecting" : @"not_receiving") forKeyedSubscript:@"scoreState"];
    r48 = [((r23 != 0) ? @"connecting" : @"not_receiving") isEqual:@"exact_scores_ready"];
    r49 = [NSNumber numberWithBool:r48];
    r50 = [(id)r3 setObject:r49 forKeyedSubscript:@"exactScoresReady"];
    r51 = [(id)r1 updated];
    if (!r51) goto label_0x2e5478;
    r52 = [(id)r1 updated];
    r53 = [(id)r52 timeIntervalSinceNow];
    r54 = [NSNumber numberWithInteger:r49];
    goto label_0x2e5480;

label_0x2e5478: ;

label_0x2e5480: ;
    r55 = [(id)r3 setObject:@(9007199261256542) forKeyedSubscript:@"scoreAgeSeconds"];
    if (!r51) goto label_0x2e5494;
    r56 = [self nodes];
    r57 = [NSNumber numberWithInt:(r56 != 0)];
    r58 = [(id)r3 setObject:r57 forKeyedSubscript:@"officialBarFound"];
    r59 = [self overlay];
    r60 = [(id)r59 superview];
    r61 = [NSNumber numberWithInt:(r60 != 0)];
    r62 = [(id)r3 setObject:r61 forKeyedSubscript:@"overlayMounted"];
    r63 = [self overlay];
    r64 = [self host];
    r65 = [(id)r64 viewIfLoaded];
    r66 = hook_or_fn_0x2e7100(r63, r65, r61, @"overlayMounted");
    r67 = [NSNumber numberWithBool:r66];
    r68 = [(id)r3 setObject:r67 forKeyedSubscript:@"overlayVisible"];
    r69 = [self overlay];
    r70 = [(id)r69 gap];
    r71 = [self host];
    r72 = [(id)r71 viewIfLoaded];
    r73 = hook_or_fn_0x2e7100(r70, r72, r67, @"overlayVisible");
    r74 = [NSNumber numberWithBool:r73];
    r75 = [(id)r3 setObject:r74 forKeyedSubscript:@"gapVisible"];
    r76 = [(id)r3 objectForKeyedSubscript:@"exactScoresReady"];
    r77 = [(id)r76 boolValue];
    if (!r77) goto label_0x2e56bc;
    r78 = [(id)r19 objectForKeyedSubscript:@"left"];
    r79 = [(id)r3 setObject:r78 forKeyedSubscript:@"leftScore"];
    r80 = [(id)r19 objectForKeyedSubscript:@"right"];
    r81 = [(id)r3 setObject:r80 forKeyedSubscript:@"rightScore"];
    r82 = [(id)r19 objectForKeyedSubscript:@"gap"];
    r83 = [(id)r3 setObject:r82 forKeyedSubscript:@"gap"];

label_0x2e56bc: ;
    r84 = [NSDate date];
    r85 = [(id)r84 timeIntervalSince1970];
    r86 = [NSNumber numberWithDouble:d0];
    r87 = [(id)r3 setObject:r86 forKeyedSubscript:@"diagnosticTime"];
    return r3;

label_0x2e5728: ;
    r88 = [(id)r1 updated];
    if (!r88) goto label_0x2e576c;
    r89 = [(id)r1 updated];
    r90 = [(id)r89 timeIntervalSinceNow];
    if (d0 <= -30) goto label_0x2e5778;
    goto label_0x2e57bc;

label_0x2e576c: ;
    goto label_0x2e57c0;

label_0x2e5778: ;
    r91 = [(id)r19 anchor];
    r92 = [(id)r91 length];
    tmp93 = ((r92 == 0) ? @"anchor_identity_missing" : ((r19 == 0) ? @"side_or_score_unresolved" : @"exact_scores_ready"));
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
    r1 = [self clearDisplay];
    r2 = [self setNodes:0];
    r3 = [self push];
    r4 = [(id)r3 setChanged:0];
    r5 = [self push];
    r6 = [(id)r5 close];
    r7 = [self setPush:0];
    r8 = [self setNextSearch:0];
    r9 = [self setNextConnect:0];
    r10 = [self setNextNativeScan:0];
    r11 = [self setNativeSignals:0];
    r12 = [self setSearch:0];
    r13 = [self setPhase:0];
    r14 = [self host];
    if (!r14) goto label_0x2e5898;
    r15 = [(id)g_data_0x88e868 objectForKey:r14];
    if (r15 != self) goto label_0x2e5898;
    r16 = [(id)g_data_0x88e868 removeObjectForKey:r14];

label_0x2e5898: ;
    return;
}

// [0x2e58a4..0x2e590c]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self[0x38] invalidate];
    r4 = [self[0x30] detach];
    r5 = [self[0x20] close];
    r6 = [super dealloc];
    return;
}

// [0x2e590c..0x2e5ab0]
- (BOOL)bound {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    r1 = [self nodes];
    r2 = [(id)r1 bar];
    r3 = [self host];
    r4 = [(id)r3 viewIfLoaded];
    r5 = hook_or_fn_0x2e7100(r2, r4);
    if (!r5) goto label_0x2e59f8;
    r6 = [self nodes];
    r7 = [(id)r6 mine];
    r8 = hook_or_fn_0x2e7df8(r7, 0, r2);
    if (!r8) goto label_0x2e5a00;
    r9 = [self nodes];
    r10 = [(id)r9 other];
    r11 = hook_or_fn_0x2e7df8(r10, 1, r2);
    if (!(r11 & 1)) goto label_0x2e5a08;
    goto label_0x2e5aa0;

label_0x2e59f8: ;
    goto label_0x2e5aa0;

label_0x2e5a08: ;
    r12 = [self host];
    r13 = [(id)r12 viewIfLoaded];
    r14 = hook_or_fn_0x2e7234(r2, r13, DY_SDK_CALL(NSClassFromString, @"UILynxView"), &local_0x8);
    r15 = [(id)r14 bar];
    if (r15 != r2) goto label_0x2e5a9c;
    r16 = [self setNodes:r14];
    r17 = [self overlay];
    r18 = [(id)r17 setNodes:r14];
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
    r1 = [self push];
    if (!r1) goto label_0x2e5b58;
    r2 = [(id)r1 receiving];
    if (!r2) goto label_0x2e5b30;
    r3 = [(id)r1 battleFinished];
    if ((r3 & 1)) goto label_0x2e5b30;
    r4 = [(id)r1 battleSettled];
    if ((r4 & 1)) goto label_0x2e5b30;
    r5 = [(id)r1 updated];
    if (!r5) goto label_0x2e5b30;
    r6 = [(id)r1 updated];
    r7 = [(id)r6 timeIntervalSinceNow];
    if (d8 >= -30) goto label_0x2e5b70;

label_0x2e5b30: ;
    r8 = [self overlay];
    if (!r8) goto label_0x2e5b4c;
    r9 = [self clearDisplay];

label_0x2e5b4c: ;
    goto label_0x2e5b60;

label_0x2e5b58: ;
    r10 = [self setPhase:@"transport_not_started"];

label_0x2e5b64: ;
    return;

label_0x2e5b70: ;
    r11 = [(id)r1 pkActive];
    if (!r11) goto label_0x2e5c00;
    r12 = [(id)r1 pkActive];
    r13 = [(id)r12 boolValue];
    if ((r13 & 1)) goto label_0x2e5bf8;
    r14 = [(id)r1 pkUpdated];
    if (!r14) goto label_0x2e5bf8;
    r15 = [(id)r1 pkUpdated];
    r16 = [(id)r1 updated];
    r17 = [(id)r15 compare:r16];
    if (r17 != -1) goto label_0x2e5b30;
    goto label_0x2e5c00;

label_0x2e5c00: ;
    r18 = [self nodes];
    if (!r18) goto label_0x2e5dac;
    r19 = [(id)r1 seats];
    r20 = [(id)r1 teamScores];
    r21 = [self scores];
    if (!r21) goto label_0x2e5c90;
    r22 = [self lastSeats];
    if (r22 != r19) goto label_0x2e5c88;
    r23 = [self lastTeams];
    if (r23 == r20) goto label_0x2e5fec;

label_0x2e5c90: ;
    r24 = [(id)r1 battle];
    r25 = [self anchor];
    r26 = hook_or_fn_0x2b4a14(r24, r25, r19, r20);

label_0x2e5cd0: ;
    r27 = [self overlay];
    if (!r26) goto label_0x2e5db8;
    if (!r27) goto label_0x2e5e74;
    r28 = [(id)r26 objectForKeyedSubscript:@"binding"];
    r29 = [self scores];
    r30 = [(id)r29 objectForKeyedSubscript:@"binding"];
    r31 = [(id)r28 isEqual:r30];
    if (!r31) goto label_0x2e5dd0;
    r32 = [self overlay];
    r33 = [(id)r32 superview];
    r34 = [self nodes];
    r35 = [(id)r34 bar];
    if (r33 != r35) goto label_0x2e5de4;
    goto label_0x2e5e74;

label_0x2e5dac: ;
    goto label_0x2e5b60;
    if (!r27) goto label_0x2e5dc4;
    r36 = [self clearDisplay];

label_0x2e5dc4: ;
    goto label_0x2e5fd8;
    r37 = [self clearDisplay];
    r38 = [self nodes];
    r39 = [(id)r38 setLeft:0];
    r40 = [self nodes];
    r41 = [(id)r40 setRight:0];
    r42 = [self nodes];
    r43 = [self nodes];
    r44 = [(id)r43 bar];
    r45 = hook_or_fn_0x2e6c38(r42, r44, DY_SDK_CALL(NSClassFromString, @"UILynxView"), 0);
    if (!(r45 & 1)) goto label_0x2e5fcc;
    r46 = [self setScores:r26];
    r47 = [self setLastSeats:r19];
    r48 = [self setLastTeams:r20];
    r49 = [self overlay];
    if (r49) goto label_0x2e5fa4;
    r50 = [self nodes];
    r51 = [(id)r50 bar];
    r52 = [(id)r51 bounds];
    r53 = [[DY778PKOverlay alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r54 = [self nodes];
    r55 = [(id)r53 setNodes:r54];
    r56 = [self nodes];
    r57 = [(id)r56 bar];
    r58 = [(id)r57 addSubview:r53];
    r59 = [self setOverlay:r53];
    r60 = [CADisplayLink displayLinkWithTarget:r53 selector:@selector(tick:)];
    r61 = [self setLink:r60];
    r62 = [self link];
    r63 = [NSRunLoop mainRunLoop];
    r64 = [(id)r62 addToRunLoop:r63 forMode:(*NSRunLoopCommonModes)];

label_0x2e5fa4: ;
    r65 = [self overlay];
    r66 = [(id)r65 update:r26];
    goto label_0x2e5fd8;
    r67 = [self clearDisplay];
    r68 = [self setPhase:@"colour_track_lost"];
    goto label_0x2e5b64;

label_0x2e5fec: ;
    r69 = [(id)r1 battle];
    r70 = [self scores];
    r71 = [(id)r70 objectForKeyedSubscript:@"binding"];
    r72 = [(id)r71 firstObject];
    r73 = [(id)r69 isEqual:r72];
    if (!(r73 & 1)) goto label_0x2e5c90;
    r74 = [self scores];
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
    r1 = [self host];
    r2 = [self room];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2e6280;
    if (!r1) goto label_0x2e6280;
    if (g_data_0x88e868) goto label_0x2e60f8;
    r4 = [NSMapTable weakToWeakObjectsMapTable];
    g_data_0x88e868 = r4;

label_0x2e60f8: ;
    r5 = [(id)v0 objectForKey:r1];
    if (r5 == self) goto label_0x2e611c;
    r6 = [(id)g_data_0x88e868 setObject:self forKey:r1];

label_0x2e611c: ;
    r7 = DY_SDK_CALL(CACurrentMediaTime);
    r8 = [self nextNativeScan];
    if (d8 < d0) goto label_0x2e6180;
    r9 = [self setNextNativeScan:v2];
    r10 = [self host];
    r11 = [self room];
    r12 = hook_or_fn_0x2e66c4(r10, r11);
    r13 = [self setNativeSignals:r12];

label_0x2e6180: ;
    r14 = [self nodes];
    if (!r14) goto label_0x2e61b0;
    r15 = [self bound];
    if ((r15 & 1)) goto label_0x2e61b0;
    r16 = [self clearDisplay];
    r17 = [self setNodes:0];

label_0x2e61b0: ;
    r18 = [self nodes];
    if (!r18) goto label_0x2e6288;
    r19 = [self nodes];
    r20 = hook_or_fn_0x2e4858(r19);
    if (r15 < 0x7ff0000000000000) goto label_0x2e62fc;
    r21 = [self nodes];
    r22 = [(id)r21 setLeft:0];
    r23 = [self nodes];
    r24 = [(id)r23 setRight:0];
    r25 = [self nodes];
    r26 = [self nodes];
    r27 = [(id)r26 bar];
    r28 = hook_or_fn_0x2e6c38(r25, r27, DY_SDK_CALL(NSClassFromString, @"UILynxView"), 0);
    goto label_0x2e62f8;
    r29 = [self stop];
    goto label_0x2e653c;

label_0x2e6288: ;
    r30 = [(id)v0 nextSearch];
    if (d8 < d0) goto label_0x2e62fc;
    r31 = [self setNextSearch:v2];
    r32 = [@{@"colourTrackFound": 0x0001ef, @"labelPairFound": 0x0001ef, @"lynxRootsVisited": 0x801cc0, @"mineLabelFound": 0x0001ef, @"otherLabelFound": 0x0001ef} mutableCopy];
    r33 = [self host];
    r34 = [(id)r33 viewIfLoaded];
    r35 = hook_or_fn_0x2e6a80(r34, r32);
    r36 = [self setNodes:r35];
    r37 = [self setSearch:r32];

label_0x2e62fc: ;
    r38 = [self nativeSignals];
    r39 = [(id)r38 objectForKeyedSubscript:@"nativePKState"];
    r40 = [(id)r39 isEqual:@"pk"];
    if (!(r40 & 1)) goto label_0x2e6340;
    goto label_0x2e6350;

label_0x2e6340: ;
    r41 = [(id)r39 isEqual:@"multi_pk"];

label_0x2e6350: ;
    r42 = [self nodes];
    if (r42) goto label_0x2e63e8;
    r43 = [(id)r39 isEqual:@"inactive"];
    if (!(r43 & 1)) goto label_0x2e63e8;
    r44 = [self push];
    if (!r44) goto label_0x2e63ec;
    r45 = [self push];
    r46 = [(id)r45 setChanged:0];
    r47 = [self push];
    r48 = [(id)r47 close];
    r49 = [self setPush:0];
    r50 = [self setNextConnect:0];
    r51 = [self clearDisplay];
    goto label_0x2e6534;

label_0x2e63ec: ;
    r52 = [self nodes];
    if (!((r52 != 0) & 1)) goto label_0x2e6410;
    goto label_0x2e6428;

label_0x2e6410: ;
    r53 = [self push];
    if (!r53) goto label_0x2e652c;

label_0x2e6428: ;
    r54 = [self push];
    if (r54) goto label_0x2e649c;
    r55 = [DY778LAPush new];
    r56 = [self setPush:r55];
    *&local_0x28 = /* weak */ self;
    r57 = [self push];
    r58 = [(id)r57 setChanged:&local_0x0];

label_0x2e649c: ;
    r59 = [self push];
    r60 = [(id)r59 receiving];
    if ((r60 & 1)) goto label_0x2e6520;
    r61 = [self push];
    r62 = [(id)r61 connecting];
    if ((r62 & 1)) goto label_0x2e651c;
    r63 = [self nextConnect];
    if (d8 < d9) goto label_0x2e6524;
    r64 = [self setNextConnect:v2];
    r65 = [self push];
    r66 = [self room];
    r67 = [(id)r65 connectRoom:r66];
    r68 = [self render];
    goto label_0x2e6538;

label_0x2e652c: ;
    r69 = [self setPhase:@"no_native_pk_or_score_bar"];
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

// [0x2e6674..0x2e66c4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
