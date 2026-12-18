// ============================================================================
//  DKAdjustSpec.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKAdjustSpec : NSObject
//  Layout    : Binary Class @ 0x8802c8 | Instance Size: 40 bytes
//  Members   : 3 ivars, 3 properties, 4 methods, 32 helper/hook funcs
//  Pref Keys : DYInsAdjustRangeExtended, DYInsChatRemoveBack, DYInsChatRemoveUnread, DYInsChatTopCenter, DYInsDYskinChatEnabled
//  Class Refs: CAPropertyAnimation, DKChatTopSlot, NSArray, NSMutableArray, NSNumber, NSThread, NSUserDefaults, TKKSConfig (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x026d58..0x026d80]
DYVal hook_or_fn_0x026d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
}

// [0x026d80..0x026dac]
DYVal hook_or_fn_0x026d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x026dac..0x0270bc] // Refs: NSArray, NSMutableArray, UIStackView
DYVal hook_or_fn_0x026dac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x118, local_0x198, local_0x1a8, local_0x28, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(arg0, @selector(leftBtnsContainerView));
    r3 = DYMsg(arg0, @selector(rightBtnsContainerView));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x198, 2);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1a8, 16);
    if (!r5) goto label_0x02704c;

label_0x026e88: ;

label_0x026e8c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x026e9c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x026e9c: ;
    r7 = DYMsg(v8[0], @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe8), 16);
    if (!r8) goto label_0x026f3c;

label_0x026eec: ;

label_0x026ef0: ;
    if ((*DYVal(v8)) == (*&local_0x90)) goto label_0x026f00;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x026f00: ;
    r10 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r11 = DYMsg(v8[0], @selector(isMemberOfClass:), r10);
    if ((r11 & 1)) goto label_0x026f58;
    if ((0 + 1) < r8) goto label_0x026ef0;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe8), 16);
    if (r12) goto label_0x026eec;
    r13 = DYMsg(v8[0], @selector(subviews));
    goto label_0x026f6c;

label_0x026f58: ;
    r14 = DYMsg(v8[0], @selector(subviews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x118, 16);
    if (!r15) goto label_0x027028;

label_0x026f84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x026f94;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x026f94: ;
    r17 = hook_or_fn_0x024e64(v8[0]);
    if (!r17) goto label_0x027010;
    r18 = hook_or_fn_0x4e4978(v8[0], @"AWEIMNavigationUnreadView");
    if ((r18 & 1)) goto label_0x02700c;
    r19 = hook_or_fn_0x4e4978(v8[0], @"AWEIMMessageListNaviBarTitleView");
    if ((r19 & 1)) goto label_0x02700c;
    r20 = hook_or_fn_0x4e4978(v8[0], @"AWEIMMessageVoipEntranceView");
    if ((r20 & 1)) goto label_0x02700c;
    r21 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bdce);
    if (!r21) goto label_0x026fec;
    goto label_0x02700c;

label_0x026fec: ;
    r22 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bdcf);
    if (!r22) goto label_0x027010;
    r23 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r15) goto label_0x026f88;
    r24 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x118, 16);
    if (r24) goto label_0x026f84;
    if ((r24 + 1) < v8) goto label_0x026e8c;
    r25 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1a8, 16);
    if (r25) goto label_0x026e88;
    r26 = DYMsg(r1, @selector(sortedArrayUsingComparator:), &local_0x28);
    if (stack_chk_guard != &hook_or_fn_0x0275d0) goto label_0x0270b8;
    return r26;

label_0x0270b8: ;

label_0x026f3c: ;
label_0x026f6c: ;
label_0x026f88: ;
label_0x02700c: ;
label_0x027010: ;
label_0x027028: ;
label_0x02704c: ;
    return (DYVal)DYVal();
}

// [0x0270bc..0x027114]
DYVal hook_or_fn_0x0270bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4e4978(arg0, @"AWEIMMessageVoipEntranceView", arg2, arg3);
    if (!(r1 & 1)) goto label_0x0270e4;
    goto label_0x027104;

label_0x0270e4: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdce);
    return (r2 != 0);

label_0x027104: ;
    return (DYVal)DYVal();
}

// [0x027114..0x0272b8] // Keys: DYInsChatRemoveBack, DYInsChatRemoveUnread
DYVal hook_or_fn_0x027114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v3, v30;
    r1 = hook_or_fn_0x4e4978(arg0, @"AWEIMNavigationUnreadView", v30, arg3);
    if (!r1) goto label_0x0271b0;
    r2 = DYMsg(arg1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, @"AWEIMNavigationUnreadView", v30, arg3);
    r4 = DKPrefBool(@"DYInsChatRemoveBack", @"AWEIMNavigationUnreadView", v30, arg3);
    if ((r4 & 1)) goto label_0x0271ec;
    r5 = DYMsg(arg0, @selector(backButton));
    r6 = DYMsg(r5, @selector(imageView));
    r7 = hook_or_fn_0x02b334(r6, @"AWEIMNavigationUnreadView", v30, arg3);
    r8 = DYCallSDK(CGRectIsNull, r7, @"AWEIMNavigationUnreadView", v30, arg3);
    if (!r8) goto label_0x0271c0;
    r9 = DYMsg(r5, @selector(bounds));
    goto label_0x0271c8;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYMsg(arg0, @selector(convertRect:toView:), arg1, arg3);
    goto label_0x0272a4;

label_0x0271c0: ;
    r12 = DYMsg(r6, @selector(convertRect:toView:), arg1, v3);
    r13 = hook_or_fn_0x027574(arg1, arg1);

label_0x0271ec: ;
    r14 = DKPrefBool(@"DYInsChatRemoveUnread");
    if ((r14 & 1)) goto label_0x0272a0;
    r15 = DYMsg(arg0, @selector(unreadCountView));
    r16 = hook_or_fn_0x024e64(r15);
    if (!r16) goto label_0x0272a0;
    r17 = DYMsg(arg0, @selector(unreadCountView));
    r18 = DYMsg(arg0, @selector(unreadCountView));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYMsg(r17, @selector(convertRect:toView:), arg1, v3);
    r21 = hook_or_fn_0x027574(r17, arg1);
    r22 = DYCallSDK(CGRectIsNull, r21, arg1);
    if (!(r22 & 1)) goto label_0x02728c;
    goto label_0x0272a0;
    r23 = DYCallSDK(CGRectUnion, r22, arg1);
    return arg0;

label_0x0271b0: ;
label_0x0271c8: ;
label_0x02728c: ;
label_0x0272a0: ;
label_0x0272a4: ;
    return (DYVal)DYVal();
}

// [0x0272b8..0x02731c]
DYVal hook_or_fn_0x0272b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4e4978(arg0, @"AWEIMNavigationUnreadView", arg2, arg3);
    if (!r1) goto label_0x027304;
    return DYCallSDK(CGRectGetWidth, r1, @"AWEIMNavigationUnreadView", arg2, arg3);

label_0x027304: ;
    return v0;
}

// [0x02731c..0x027354]
DYVal hook_or_fn_0x02731c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(CGRectGetMidX, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectGetMidY, r1, arg1, arg2, arg3);
    return r2;
}

// [0x027354..0x0273bc] // Refs: DKChatTopSlot
DYVal hook_or_fn_0x027354(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("DKChatTopSlot"), @selector(new));
    r2 = DYMsg(r1, @selector(setSource:), arg0);
    r3 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(r1, @selector(setRadius:), arg0);
    r5 = DYMsg(r1, @selector(setGlass:), arg1);
    return r1;
}

// [0x0273bc..0x0274a4]
DYVal hook_or_fn_0x0273bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    r1 = hook_or_fn_0x024e64(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x027470;
    r2 = DYMsg(arg0, @selector(arrangedSubviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x02746c;

label_0x027414: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x027424;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    if ((*DYVal(v8))[0] == arg1) goto label_0x027458;
    r5 = hook_or_fn_0x024e64((*DYVal(v8))[0]);
    if (!r5) goto label_0x027458;
    r6 = DYMsg(arg3, @selector(addObject:), (*DYVal(v8))[0]);
    r7 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r8 = DYMsg((*DYVal(v8))[0], @selector(convertRect:toView:), arg2, v3);
    r9 = DYCallSDK(CGRectUnion, r8, arg2);
    if ((0 + 1) < r3) goto label_0x027418;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x027414;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0274a0;
    return v30;

label_0x0274a0: ;

label_0x027418: ;
label_0x027424: ;
label_0x027458: ;
label_0x02746c: ;
label_0x027470: ;
    return (DYVal)DYVal();
}

// [0x0274a4..0x027558]
DYVal hook_or_fn_0x0274a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x4e4978(arg0, @"AWEIMActiveUserIndicativeView", arg2, arg3);
    if (!r1) goto label_0x0274d8;
    goto label_0x02753c;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x02752c;

label_0x0274f4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x027504;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x0274a4((*DYVal(v8))[0]);
    if (r5) goto label_0x027538;
    if ((0 + 1) < r3) goto label_0x0274f8;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x0274f4;
    goto label_0x02753c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x027554;
    return r2;

label_0x027554: ;

label_0x0274d8: ;
label_0x0274f8: ;
label_0x027504: ;
label_0x02752c: ;
label_0x027538: ;
label_0x02753c: ;
    return (DYVal)DYVal();
}

// [0x027558..0x027574]
DYVal hook_or_fn_0x027558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c590(arg0, arg1, arg2, arg3);
    return (((r1 - 1) < 2) ? r1 : 0);
}

// [0x027574..0x0275d0]
DYVal hook_or_fn_0x027574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(CGRectGetWidth, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectGetHeight, r1, arg1, arg2, arg3);
    return DYCallSDK(CGRectInset, r2, arg1, arg2, arg3);
}

// [0x0275d0..0x02766c] // Refs: NSNumber
DYVal hook_or_fn_0x0275d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(arg1, @selector(convertPoint:toView:), arg0[0x20], v30);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r3 = DYMsg(arg2, @selector(convertPoint:toView:), arg0[0x20], v30);
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r5 = DYMsg(r2, @selector(compare:), r4);
    return r5;
}

// [0x02766c..0x0276ac]
DYVal hook_or_fn_0x02766c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x0276a8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b920, arg2, arg3);
    r2 = DYMsg(r1, @selector(doubleValue));
    return r1;
    return r1;

label_0x0276a8: ;
    return (DYVal)DYVal();
}

// [0x0276ac..0x0277c0] // Refs: NSMutableArray
DYVal hook_or_fn_0x0276ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x0277a0;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = hook_or_fn_0x0277c0(arg0, @"IESIMConversationTopFloatingTipsModule", @"AWEIMMessageListTopFloatingComponent", arg3);
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x027794;

label_0x027740: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x027750;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4e4978((*DYVal(v8))[0], @"AWEIMGroupImpl.GroupZoneEntryBarView");
    if ((r8 & 1)) goto label_0x02777c;
    r9 = DYMsg(r3, @selector(topFloatingContainer));
    if ((*DYVal(v8))[0] != r9) goto label_0x027780;
    r10 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x027744;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x027740;
    goto label_0x0277a4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0277bc;
    return NSArray0__struct;

label_0x0277bc: ;

label_0x027744: ;
label_0x027750: ;
label_0x02777c: ;
label_0x027780: ;
label_0x027794: ;
label_0x0277a0: ;
label_0x0277a4: ;
    return (DYVal)DYVal();
}

// [0x0277c0..0x027950]
DYVal hook_or_fn_0x0277c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x4e49b0(arg0, "_componentManager", arg2, v30);
    r2 = DYMsg(r1, @selector(components));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r3) goto label_0x027920;

label_0x027828: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x02783c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x02783c: ;
    r5 = hook_or_fn_0x4e4978(v8[0], arg1);
    if (!r5) goto label_0x027908;
    r6 = hook_or_fn_0x4e49b0(v8[0], "componentManager");
    r7 = DYMsg(r6, @selector(components));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r8) goto label_0x0278f8;

label_0x027898: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0278a8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x0278a8: ;
    r10 = hook_or_fn_0x4e4978(v8[0], arg2);
    if (r10) goto label_0x0278dc;
    if ((0 + 1) < r8) goto label_0x02789c;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r11) goto label_0x027898;
    goto label_0x0278e8;

label_0x0278e8: ;
    goto label_0x0278fc;

label_0x0278f8: ;
    if (!1) goto label_0x027924;
    if ((0 + 1) < r3) goto label_0x027830;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r12) goto label_0x027828;

label_0x027920: ;
    if (stack_chk_guard != v8) goto label_0x02794c;
    return 0;

label_0x02794c: ;

label_0x027830: ;
label_0x02789c: ;
label_0x0278dc: ;
label_0x0278fc: ;
label_0x027908: ;
label_0x027924: ;
    return (DYVal)DYVal();
}

// [0x027950..0x02797c]
DYVal hook_or_fn_0x027950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x027970;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdce, kCFBooleanTrue, 1);

label_0x027970: ;
    return arg0;
}

// [0x02797c..0x027a88]
DYVal hook_or_fn_0x02797c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4e4b60(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x4e4be0(r1, v30, arg2, arg3);
    if (!r2) goto label_0x027a58;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdcc, arg2, arg3);
    r4 = DYMsg(arg0, @selector(contentView));
    r5 = DYMsg(arg0, @selector(convertPoint:toView:), r4, arg3);
    r6 = DYMsg(r3, @selector(slots));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x027a50;

label_0x027a04: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x027a14;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(source));
    if (!r9) goto label_0x027a3c;
    r10 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r11 = DYCallSDK(CGRectContainsPoint, r10);
    if ((r11 & 1)) goto label_0x027a60;
    if ((0 + 1) < r7) goto label_0x027a08;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x027a04;

label_0x027a50: ;
    goto label_0x027a64;

label_0x027a58: ;
    goto label_0x027a6c;
    if (stack_chk_guard != v8) goto label_0x027a84;
    return 0;

label_0x027a84: ;

label_0x027a08: ;
label_0x027a14: ;
label_0x027a3c: ;
label_0x027a60: ;
label_0x027a64: ;
label_0x027a6c: ;
    return (DYVal)DYVal();
}

// [0x027a88..0x027b50]
DYVal hook_or_fn_0x027a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88cca8, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x027b34;

label_0x027ac4: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x027ad4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(context));
    r5 = DYMsg(r4, @selector(hostViewController));
    if (r5 != arg0) goto label_0x027b20;
    r6 = DYMsg((*DYVal(v8))[0], @selector(naviBar));
    r7 = hook_or_fn_0x0253c8(r6);
    if ((0 + 1) < r2) goto label_0x027ac8;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x027ac4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x027b4c;
    return arg0;

label_0x027b4c: ;

label_0x027ac8: ;
label_0x027ad4: ;
label_0x027b20: ;
label_0x027b34: ;
    return (DYVal)DYVal();
}

// [0x027b50..0x027b74]
DYVal hook_or_fn_0x027b50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x027b74(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x027a88(arg0[0x20], arg1, arg2, arg3);
}

// [0x027b74..0x027f1c] // Refs: NSThread
DYVal hook_or_fn_0x027b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x10, local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x027ef8;
    r2 = DYMsg(g_data_0x88d050, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (!r3) goto label_0x027c3c;

label_0x027bd8: ;

label_0x027bdc: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x027bec;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x027bec: ;
    r5 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bde8);
    if (!r5) goto label_0x027c18;
    r6 = DYMsg(r5, @selector(longLongValue));
    r7 = DYMsg(v8[0], @selector(updateWithCount:), r6);

label_0x027c18: ;
    r8 = hook_or_fn_0x0cc96c(v8[0]);
    if ((0 + 1) < r3) goto label_0x027bdc;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (r9) goto label_0x027bd8;
    r10 = DYMsg(g_data_0x88d058, @selector(allObjects));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r11) goto label_0x027ca0;

label_0x027c70: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x027c80;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x0cc770((*DYVal(v8))[0]);
    if ((0 + 1) < r11) goto label_0x027c74;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r14) goto label_0x027c70;
    r15 = DYMsg(g_data_0x88d060, @selector(allObjects));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r16) goto label_0x027d04;

label_0x027cd0: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x027ce0;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x027ce0: ;
    r18 = hook_or_fn_0x0cc6d4(v8[0]);
    if ((0 + 1) < r16) goto label_0x027cd4;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r19) goto label_0x027cd0;
    r20 = DYMsg(g_data_0x88cca8, @selector(allObjects));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (!r21) goto label_0x027ee0;

label_0x027d44: ;

label_0x027d48: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x027d58;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x027d58: ;
    r23 = hook_or_fn_0x4e4a18(v8[0]);
    if (!r23) goto label_0x027ec8;
    r24 = DYMsg(v8[0], @selector(context));
    r25 = DYMsg(r24, @selector(hostViewController));
    r26 = DYMsg(v8[0], @selector(setNeedsUpdateNaviBar));
    r27 = DYMsg(v8[0], @selector(naviBarTitleService));
    r28 = DYMsg(r27, @selector(setNeedsUpdateNaviBarTitle));
    r29 = hook_or_fn_0x0277c0(r25, @"IESIMConversationLayoutModule", @"AWEIMMessageListLayoutComponent");
    r30 = DYMsg(r29, @selector(p_layoutWithAnimation:coordinate:), 0, 0);
    r31 = DYMsg(v8[0], @selector(naviBar));
    r32 = DYMsg(r31, @selector(setNeedsLayout));
    r33 = DYMsg(v8[0], @selector(naviBar));
    r34 = DYMsg(r33, @selector(layoutIfNeeded));
    r35 = DYMsg(v8[0], @selector(naviBar));
    r36 = hook_or_fn_0x0253c8(r35, @"IESIMConversationLayoutModule", 0, 0);
    r37 = DYMsg(r25, @selector(view));
    r38 = DYMsg(r37, @selector(subviews));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (!r39) goto label_0x027ebc;

label_0x027e78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x027e88;
    r40 = DYCallSDK(objc_enumerationMutation, r38);

label_0x027e88: ;
    r41 = hook_or_fn_0x4e4978(v8[0], @"AWEIMGroupImpl.GroupZoneEntryBarView");
    if (!r41) goto label_0x027ea4;
    r42 = hook_or_fn_0x024d48(v8[0], 0);
    if ((0 + 1) < r39) goto label_0x027e7c;
    r43 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (r43) goto label_0x027e78;
    if ((0 + 1) < r21) goto label_0x027d48;
    r44 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (r44) goto label_0x027d44;
    if (stack_chk_guard != v8) goto label_0x027f18;
    return r20;
    if (stack_chk_guard != v8) goto label_0x027f18;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x027f1c, &local_0x50, &local_0x1d0);

label_0x027f18: ;

label_0x027c3c: ;
label_0x027c74: ;
label_0x027c80: ;
label_0x027ca0: ;
label_0x027cd4: ;
label_0x027d04: ;
label_0x027e7c: ;
label_0x027ea4: ;
label_0x027ebc: ;
label_0x027ec8: ;
label_0x027ee0: ;
label_0x027ef8: ;
    return (DYVal)DYVal();
}

// [0x027f1c..0x027f20] // GlobalBlock struct @ 0x739bd8
DYVal __global_block_invoke_0x027f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x027b74(arg0, arg1, arg2, arg3);
}

// [0x027f20..0x027f24] // GlobalBlock struct @ 0x739c38
DYVal __global_block_invoke_0x027f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x027b74(arg0, arg1, arg2, arg3);
}

// [0x027f24..0x027f88] // GlobalBlock struct @ 0x739bf8 | Keys: DYInsChatTopCenter
DYVal __global_block_invoke_0x027f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsChatTopCenter", @"居中显示聊天头像", @[@"默认", @"居中"], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"居中显示聊天头像", @[@"默认", @"居中"], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x027f88, @[@"默认", @"居中"], arg3);
    return r3;
}

// [0x027f88..0x028034] // GlobalBlock struct @ 0x739c18 | Keys: DYInsChatTopCenter, DYInsDYskinChatEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x027f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = hook_or_fn_0x02c590(@"DYInsChatTopCenter", arg1, arg2, arg3);
    if (r2 != 1) goto label_0x028020;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinChatEnabled");
    if (!r3) goto label_0x028020;
    r4 = hook_or_fn_0x4c3bac(@"居中显示聊天头像", @"DySkin 聊天页液态装扮", &local_0x28, &local_0x0);
    goto label_0x028028;

label_0x028020: ;
    r5 = hook_or_fn_0x027b74();
    r6 = hook_or_fn_0x4b5278(r5);
    return r1;

label_0x028028: ;
    return (DYVal)DYVal();
}

// [0x028034..0x028080] // Keys: DYInsDYskinChatEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x028034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinChatEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setChatGlassEnabled:), 0);
    r5 = hook_or_fn_0x027b74(r3, arg1, 0, @"DYInsDYskinChatEnabled");
    return hook_or_fn_0x4b5278(r5, arg1, 0, @"DYInsDYskinChatEnabled");
}

// [0x028080..0x0280ac] // Keys: DYInsChatTopCenter
DYVal hook_or_fn_0x028080(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setInteger:forKey:), 0, @"DYInsChatTopCenter");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x027b74(r2, arg1, 0, @"DYInsChatTopCenter");
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsChatTopCenter");
}

// [0x0280ac..0x028254] // Refs: CAPropertyAnimation
DYVal hook_or_fn_0x0280ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v3, v8;
    r1 = DYMsg(arg0[0x20], @selector(superview));
    if (r1 == arg0[0x28]) goto label_0x028100;
    if (stack_chk_guard != arg0[0x28]) goto label_0x028250;
    return r1;

label_0x028100: ;
    r2 = DYMsg(arg0[0x20], @selector(bounds));
    r3 = DYMsg(arg0[0x20], @selector(convertRect:toView:), arg0[0x28], v3);
    r4 = DYCallSDK(CGRectEqualToRect, r3, arg0[0x28]);
    if (!(r4 & 1)) goto label_0x028240;
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(animationKeys));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r7) goto label_0x02823c;

label_0x028160: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x028170;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x028170: ;
    r9 = DYMsg(arg0[0x20], @selector(layer));
    r10 = DYMsg(r9, @selector(animationForKey:), v8[0]);
    r11 = DYMsg(arg0[0x30], @selector(containsObject:), v8[0]);
    if ((r11 & 1)) goto label_0x028224;
    r12 = DYMsg(objc_getClass("CAPropertyAnimation"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r10, r12, v8[0]);
    if (!(r13 & 1)) goto label_0x028224;
    r14 = DYMsg(r10, @selector(keyPath));
    r15 = DYMsg(r14, @selector(isEqualToString:), @"position");
    if ((r15 & 1)) goto label_0x028204;
    r16 = DYMsg(r14, @selector(hasPrefix:), @"bounds");
    if ((r16 & 1)) goto label_0x028204;
    r17 = DYMsg(r14, @selector(hasPrefix:), @"transform");
    if (!r17) goto label_0x028220;

label_0x028204: ;
    r18 = DYMsg(arg0[0x20], @selector(layer));
    r19 = DYMsg(r18, @selector(removeAnimationForKey:), v8[0]);
    if ((0 + 1) < r7) goto label_0x028164;
    r20 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r20) goto label_0x028160;
    if (stack_chk_guard != v8) goto label_0x028250;
    return r6;

label_0x028250: ;

label_0x028164: ;
label_0x028220: ;
label_0x028224: ;
label_0x02823c: ;
label_0x028240: ;
    return (DYVal)DYVal();
}

// [0x028254..0x028378]
DYVal hook_or_fn_0x028254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x30, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xc8), 16);
    if (!r1) goto label_0x0282e4;

label_0x028298: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0282a8;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bdcc);
    r4 = DYMsg(r3, @selector(reset));
    if ((0 + 1) < r1) goto label_0x02829c;
    r5 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xc8), 16);
    if (r5) goto label_0x028298;
    r6 = hook_or_fn_0x0276ac(arg0[0x28], 0x88bdcc, &local_0x70, (v29 - 0xc8));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r7) goto label_0x02835c;

label_0x02831c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x02832c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x02cf4c((*DYVal(v8))[0], &local_0x0);
    if ((0 + 1) < r7) goto label_0x028320;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r10) goto label_0x02831c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x028374;
    return r6;

label_0x028374: ;

label_0x02829c: ;
label_0x0282a8: ;
label_0x0282e4: ;
label_0x028320: ;
label_0x02832c: ;
label_0x02835c: ;
    return (DYVal)DYVal();
}

// [0x0283d4..0x028480] // Refs: NSUserDefaults
DYVal hook_or_fn_0x0283d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v1;
    r1 = hook_or_fn_0x028480(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x028440;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(objectForKey:), arg0);
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(integerValue), arg0, arg3);
    if (!(r4 & 1)) goto label_0x028448;
    r5 = DYMsg(r3, @selector(integerValue));
    goto label_0x028450;

label_0x028440: ;
    goto label_0x02846c;

label_0x028448: ;
    r6 = DYMsg(r1, @selector(defaultValue));
    r7 = hook_or_fn_0x028500(arg0);
    return ((v1 < ((r7 > r6) ? DYVal(r7 ) : DYVal(r6))) ? v1 : ((r7 > r6) ? DYVal(r7 ) : DYVal(r6)));

label_0x028450: ;
label_0x02846c: ;
    return (DYVal)DYVal();
}

// [0x028480..0x028500]
DYVal hook_or_fn_0x028480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88cdf8 != -1) goto label_0x0284e8;

label_0x0284a4: ;
    if (!arg0) goto label_0x0284d0;
    r1 = DYMsg(g_data_0x88cdf0, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x0284d4;

label_0x0284d0: ;
    return 0;

label_0x0284e8: ;
    r2 = DYCallSDK(dispatch_once, 0x88cdf8, __global_block_0x0285a8);
    goto label_0x0284a4;

label_0x0284d4: ;
    return (DYVal)DYVal();
}

// [0x028500..0x0285a8] // Keys: DYInsAdjustRangeExtended | Refs: NSUserDefaults
DYVal hook_or_fn_0x028500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsAdjustRangeExtended");
    r3 = hook_or_fn_0x028480(arg0, arg1, @"DYInsAdjustRangeExtended", arg3);
    if (!r2) goto label_0x028578;
    if (!r3) goto label_0x028590;
    r4 = DYMsg(r3, @selector(kind));
    if (!r4) goto label_0x028570;
    if (r4 != 1) goto label_0x02857c;

label_0x028570: ;
    goto label_0x028594;

label_0x028578: ;
    if (!r3) goto label_0x028590;

label_0x02857c: ;
    r5 = DYMsg(r3, @selector(normal));
    goto label_0x028594;
    return 0;

label_0x028590: ;
label_0x028594: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKAdjustSpec

@implementation DKAdjustSpec

// [0x028378..0x0283c4]
- (id)initWithKind:(NSInteger)kind minimum:(NSInteger)minimum maximum:(NSInteger)maximum defaultValue:(NSInteger)defaultValue {
    DYVal r1;
    DYVal v0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKAdjustSpec")), @selector(init));
    if (!r1) goto label_0x0283bc;

label_0x0283bc: ;
    return v0;
}

// [0x0283c4..0x0283c8]
- (NSInteger)kind {
    return self->_kind;
}

// [0x0283c8..0x0283d0]
- (void *)normal {
    return self->_normal;
}

// [0x0283d0..0x0283d4]
- (NSInteger)defaultValue {
    return self->_defaultValue;
}

@end
