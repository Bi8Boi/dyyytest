// ============================================================================
//  TKKSChannelGroupCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSChannelGroupCardView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x882ac8 | Instance Size: 264 bytes
//  Members   : 31 ivars, 35 properties, 104 methods, 10 helper/hook funcs
//  Class Refs: CADisplayLink, NSMutableArray, NSMutableDictionary, NSMutableString, NSNumber, NSRunLoop, NSString, TKKSChannelGroup (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x128868..0x128954]
DYVal hook_or_fn_0x128868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(onPreferredHeightChanged));
    if (!r1) goto label_0x1288a8;
    r2 = DYMsg(arg0[0x20], @selector(onPreferredHeightChanged));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x1288a8: ;
    r3 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    r4 = DYMsg(arg0[0x28], @selector(setAlpha:), 0.0);
    r5 = DYMsg(arg0[0x20], @selector(sheetContentView));
    r6 = DYMsg(r5, @selector(setAlpha:), 0.0);
    r7 = DYMsg(arg0[0x20], @selector(titleLabel));
    r8 = DYMsg(r7, @selector(setAlpha:), 1);
    r9 = DYMsg(arg0[0x20], @selector(pillScrollView));
    r10 = DYMsg(r9, @selector(setAlpha:), 1);
    r11 = DYMsg(arg0[0x20], @selector(pillScrollView));
    r12 = DYMsg(r11, @selector(setTransform:), &local_0x0);
    r13 = DYMsg(arg0[0x20], @selector(selectedIndex));
    r14 = DYMsg(arg0[0x20], @selector(applyDeckPose:), &local_0x0);
    r15 = DYMsg(arg0[0x20], @selector(superview));
    r16 = DYMsg(r15, @selector(layoutIfNeeded));
    return r15;
}

// [0x128954..0x128a08]
DYVal hook_or_fn_0x128954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    r2 = DYMsg(arg0[0x28], @selector(sheetView));
    if (r2 != arg0[0x20]) goto label_0x128998;
    r3 = DYMsg(arg0[0x28], @selector(setSheetView:), 0);
    r4 = DYMsg(arg0[0x28], @selector(setSheetContentView:), 0);

label_0x128998: ;
    r5 = DYMsg(arg0[0x28], @selector(sheetRowViews));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(arg0[0x28], @selector(setMorphing:), 0);
    r8 = DYMsg(arg0[0x28], @selector(selectedIndex));
    r9 = DYMsg(arg0[0x28], @selector(applyDeckPose:), 0);
    r10 = DYMsg(arg0[0x28], @selector(onPreferredHeightChanged));
    if (!r10) goto label_0x128a00;
    r11 = DYMsg(arg0[0x28], @selector(onPreferredHeightChanged));
    return (r11[0x10])(r11, 0);
    return r11;

label_0x128a00: ;
    return v0;
}

// [0x128a08..0x128c1c]
DYVal hook_or_fn_0x128a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x30, local_0x60, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0[0x20], @selector(onPreferredHeightChanged));
    if (!r1) goto label_0x128a5c;
    r2 = DYMsg(arg0[0x20], @selector(onPreferredHeightChanged));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x128a5c: ;
    r3 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0xd0);
    r4 = DYMsg(arg0[0x28], @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x28], @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), 28);
    r7 = DYMsg(arg0[0x20], @selector(sheetContentView));
    r8 = DYMsg(r7, @selector(setAlpha:), 1);
    r9 = DYMsg(arg0[0x20], @selector(titleLabel));
    r10 = DYMsg(r9, @selector(setAlpha:), 0.0);
    r11 = DYMsg(arg0[0x20], @selector(pillScrollView));
    r12 = DYMsg(r11, @selector(setAlpha:), 0.0);
    r13 = DYCallSDK(CGAffineTransformMakeTranslation, r11, &local_0xd0);
    r14 = DYMsg(arg0[0x20], @selector(pillScrollView));
    r15 = DYMsg(r14, @selector(setTransform:), &local_0xd0);
    r16 = DYMsg(arg0[0x20], @selector(cardViews));
    r17 = DYMsg(r16, @selector(allValues));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xd8), 16);
    if (!r18) goto label_0x128bd8;

label_0x128b54: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x128b64;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x128b64: ;
    r20 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if (!v8[0]) goto label_0x128b80;
    r21 = DYMsg(v8[0], @selector(transform));
    goto label_0x128b8c;

label_0x128b80: ;

label_0x128b8c: ;
    r22 = DYCallSDK(CGAffineTransformMakeScale);
    r23 = DYCallSDK(CGAffineTransformConcat, &local_0xd0, &local_0x0);
    r24 = DYMsg(v8[0], @selector(setTransform:), &local_0xd0);
    if ((0 + 1) < r18) goto label_0x128b58;
    r25 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xd8), 16);
    if (r25) goto label_0x128b54;
    r26 = DYMsg(arg0[0x20], @selector(superview));
    r27 = DYMsg(r26, @selector(layoutIfNeeded));
    if (stack_chk_guard != &local_0x30) goto label_0x128c18;
    return r26;

label_0x128c18: ;

label_0x128b58: ;
label_0x128bd8: ;
    return (DYVal)DYVal();
}

// [0x128c1c..0x128c70]
DYVal hook_or_fn_0x128c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setMorphing:), 0);
    r2 = DYMsg(arg0[0x20], @selector(onPreferredHeightChanged));
    if (!r2) goto label_0x128c68;
    r3 = DYMsg(arg0[0x20], @selector(onPreferredHeightChanged));
    return (r3[0x10])(r3, arg1, 0, arg3);
    return r3;

label_0x128c68: ;
    return v0;
}

// [0x128c70..0x128c94]
DYVal hook_or_fn_0x128c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x128c94..0x128cb8]
DYVal hook_or_fn_0x128c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(fractionalSelection));
    return DYMsg(arg0[0x20], @selector(applyDeckPose:), arg2);
}

// [0x128cb8..0x128d04]
DYVal hook_or_fn_0x128cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (!arg0[0x20]) goto label_0x128ce0;
    r1 = DYMsg(arg0[0x20], @selector(transform));
    goto label_0x128ce8;

label_0x128ce0: ;

label_0x128ce8: ;
    r2 = DYCallSDK(CGAffineTransformScale, &local_0x0);
    r3 = DYMsg(0, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x128d04..0x128d20]
DYVal hook_or_fn_0x128d04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x128d20..0x128d50]
DYVal hook_or_fn_0x128d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x128d50..0x128de4] // Refs: UIColor
DYVal hook_or_fn_0x128d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x0);
    return r1;
}

#pragma mark - @implementation TKKSChannelGroupCardView

@implementation TKKSChannelGroupCardView

// [0x1242dc..0x1243d8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChannelGroupCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1243cc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_groups = NSArray0__struct;
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_glassMode = 1;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_pillViews = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_cardViews = r5;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_sheetRowViews = r6;
    r7 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(deckPanned:));
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_deckPan = r7;
    r8 = DYMsg(((TKKSChannelGroupCardView *)(id)DYVal(r1))->_deckPan, @selector(setDelegate:), r1);
    r9 = DYMsg(((TKKSChannelGroupCardView *)(id)DYVal(r1))->_deckPan, @selector(setCancelsTouchesInView:), 1);
    r10 = DYMsg(r1, @selector(addGestureRecognizer:), ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_deckPan);
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_deckSnapTarget = -1;
    ((TKKSChannelGroupCardView *)(id)DYVal(r1))->_lastHapticIndex = -1;

label_0x1243cc: ;
    return r1;
}

// [0x1243d8..0x124418]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_deckDisplayLink, @selector(invalidate));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChannelGroupCardView")), @selector(dealloc));
    return;
}

// [0x124418..0x124590]
- (id)buildGroupsFromChats:(id)buildGroupsFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(buildOrderedMessageGroupsFromChats:includeAllGroup:style:), buildGroupsFromChats, 0, 2);
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x12456c;

label_0x1244b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1244c4;
    r6 = DYCallSDK(objc_enumerationMutation, r2);
    r7 = DYMsg(DYMsg(objc_getClass("TKKSChannelGroup"), @selector(alloc)), @selector(init));
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r9 = DYMsg(r7, @selector(setGroupId:), r8);
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"name");
    r11 = DYMsg(r7, @selector(setName:), r10);
    r12 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"items");
    r13 = DYMsg(r7, @selector(setItems:), r12);
    r14 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"unread");
    r15 = DYMsg(r14, @selector(integerValue));
    r16 = DYMsg(r7, @selector(setUnread:), r15);
    r17 = DYMsg(r4, @selector(addObject:), r7);
    if ((0 + 1) < r5) goto label_0x1244b8;
    r18 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x1244b4;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x12458c;
    return r4;

label_0x12458c: ;

label_0x1244b8: ;
label_0x1244c4: ;
label_0x12456c: ;
    return (id)DYVal();
}

// [0x124590..0x1249f0]
- (void)updateWithChats:(id)chats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(buildGroupsFromChats:), ((chats == 0) ? DYVal(NSArray0__struct ) : DYVal(chats)));
    r3 = DYMsg(r1, @selector(channelCustomTitle));
    r4 = DYMsg(r1, @selector(channelPillGlassStyle));
    r5 = DYMsg(r1, @selector(channelPillFrostBlur));
    r6 = DYMsg(r1, @selector(channelPillFrostTone));
    r7 = DYMsg(r1, @selector(channelCardGlassStyle));
    r8 = DYMsg(r1, @selector(channelCardFrostBlur));
    r9 = DYMsg(r1, @selector(channelCardFrostTone));
    r10 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"T:%@|P:%ld:%ld:%ld|C:%ld:%ld:%ld|");
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xf0), 16);
    if (!r11) goto label_0x124884;

label_0x1246ac: ;
    if ((*DYVal(v8)) == v9) goto label_0x1246c0;
    r12 = DYCallSDK(objc_enumerationMutation, r2);

label_0x1246c0: ;
    r13 = DYMsg(v8[0], @selector(groupId));
    r14 = DYMsg(v8[0], @selector(name));
    r15 = DYMsg(v8[0], @selector(items));
    r16 = DYMsg(r15, @selector(count));
    r17 = DYMsg(v8[0], @selector(unread));
    r18 = DYMsg(r10, @selector(appendFormat:), @"%@:%@:%lu:%ld|");
    r19 = DYMsg(v8[0], @selector(items));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1d0, 16);
    if (!r20) goto label_0x12485c;

label_0x12476c: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x124784;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x124784: ;
    r22 = DYMsg(v8[0], @selector(identifier));
    r23 = DYMsg(v8[0], @selector(hasUnreadDot));
    r24 = DYMsg(v8[0], @selector(unreadCount));
    r25 = DYMsg(v8[0], @selector(title));
    r26 = DYMsg(v8[0], @selector(subtitle));
    r27 = DYMsg(v8[0], @selector(timeText));
    r28 = DYMsg(r10, @selector(appendFormat:), @"%@:%ld:%@:%@:%@;");
    if ((0 + 1) < r20) goto label_0x124770;
    r29 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1d0, 16);
    if (r29) goto label_0x12476c;
    if ((r22 + 1) < r20) goto label_0x1246b0;
    r30 = DYMsg(@"", @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xf0), 16);
    if (r30) goto label_0x1246ac;
    r31 = DYMsg(self, @selector(lastSignature));
    r32 = DYMsg(r10, @selector(isEqualToString:), ((r31 == 0) ? DYVal(@"" ) : DYVal(r31)));
    if ((r32 & 1)) goto label_0x1249c8;
    r33 = DYMsg(self, @selector(setLastSignature:), r10);
    r34 = DYMsg(self, @selector(setGroups:), @"");
    r35 = DYMsg(@"", @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (!r35) goto label_0x12494c;

label_0x1248e4: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x1248f4;
    r36 = DYCallSDK(objc_enumerationMutation, @"");
    r37 = DYMsg((*DYVal(v8))[0], @selector(groupId));
    r38 = DYMsg(self, @selector(selectedGroupId));
    r39 = DYMsg(r37, @selector(isEqualToString:), ((r38 == 0) ? DYVal(@"" ) : DYVal(r38)));
    if ((r39 & 1)) goto label_0x12498c;
    if ((0 + 1) < r35) goto label_0x1248e8;
    r40 = DYMsg(@"", @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (r40) goto label_0x1248e4;
    r41 = DYMsg(@"", @selector(firstObject));
    r42 = DYMsg(r41, @selector(groupId));
    r43 = DYMsg(self, @selector(setSelectedGroupId:), r42);
    r44 = DYMsg(self, @selector(setExpanded:), 0);
    goto label_0x124990;

label_0x124990: ;
    r45 = DYMsg(self, @selector(rebuild));
    r46 = DYMsg(self, @selector(onPreferredHeightChanged));
    if (!r46) goto label_0x1249c8;
    r47 = DYMsg(self, @selector(onPreferredHeightChanged));
    (r47[0x10])(r47);
    return;
    if (stack_chk_guard != r47[0x10]) goto label_0x1249ec;
    return;

label_0x1249ec: ;

label_0x1246b0: ;
label_0x124770: ;
label_0x12485c: ;
label_0x124884: ;
label_0x1248e8: ;
label_0x1248f4: ;
label_0x12494c: ;
label_0x12498c: ;
label_0x1249c8: ;
    return;
}

// [0x1249f0..0x124abc]
- (NSInteger)selectedIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;

label_0x124a14: ;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(self, @selector(groups));
    if (0 >= r2) goto label_0x124aa0;
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(groupId));
    r6 = DYMsg(self, @selector(selectedGroupId));
    r7 = DYMsg(r5, @selector(isEqualToString:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if ((r7 & 1)) goto label_0x124ab0;
    goto label_0x124a14;

label_0x124aa0: ;
    r8 = DYMsg(v0, @selector(count));

label_0x124ab0: ;
    return ((r8 != 0) ? DYVal(0 ) : DYVal(0));
}

// [0x124abc..0x124b14]
- (double)preferredHeight {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x124b08;
    r3 = DYMsg(self, @selector(expanded));
    goto label_0x124b0c;

label_0x124b08: ;

label_0x124b0c: ;
    return d0;
}

// [0x124b14..0x124b64]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChannelGroupCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x124b5c;
    r3 = DYMsg(self, @selector(lastBuiltWidth));
    if (d0 <= 0.5) goto label_0x124b5c;
    r4 = DYMsg(self, @selector(rebuild));

label_0x124b5c: ;
    return;
}

// [0x124b64..0x124b84]
- (void)setGlassMode:(BOOL)glassMode {
    DYVal v0, v8, w2;
    if (self->_glassMode != glassMode) goto label_0x124b7c;
    return;

label_0x124b7c: ;
    v0[v8] = w2;
    DYMsg(v0, @selector(rebuild));
    return;
}

// [0x124b84..0x124ba8]
- (void)reloadFromConfig {
    DYVal r1;
    r1 = DYMsg(self, @selector(setLastSignature:), 0);
    DYMsg(self, @selector(rebuild));
    return;
}

// [0x124ba8..0x124d90]
- (void)rebuild {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v3, v4, v8;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(stopDeckPhysics));
    r2 = DYMsg(self, @selector(expandedScrollView));
    if (!r2) goto label_0x124c00;
    r3 = DYMsg(self, @selector(expandedScrollView));
    r4 = DYMsg(r3, @selector(contentOffset));
    r5 = DYMsg(self, @selector(setSavedExpandedOffsetY:), v2);
    r6 = DYMsg(self, @selector(expanded));
    if ((r6 & 1)) goto label_0x124c10;
    r7 = DYMsg(self, @selector(setSavedExpandedOffsetY:), v2);
    r8 = DYMsg(self, @selector(subviews));
    r9 = DYMsg(r8, @selector(copy));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x124c60;

label_0x124c34: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x124c44;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r10) goto label_0x124c38;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x124c34;
    r14 = DYMsg(self, @selector(pillViews));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    r16 = DYMsg(self, @selector(cardViews));
    r17 = DYMsg(r16, @selector(removeAllObjects));
    r18 = DYMsg(self, @selector(sheetRowViews));
    r19 = DYMsg(r18, @selector(removeAllObjects));
    r20 = DYMsg(self, @selector(setSheetView:), 0);
    r21 = DYMsg(self, @selector(setSheetContentView:), 0);
    r22 = DYMsg(self, @selector(setMorphing:), 0);
    r23 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x124cdc;
    r24 = DYMsg(self, @selector(bounds));
    goto label_0x124ce4;

label_0x124cdc: ;
    r25 = DYMsg(self, @selector(setLastBuiltWidth:), v2);
    r26 = DYMsg(self, @selector(groups));
    r27 = DYMsg(r26, @selector(count));
    if (!r27) goto label_0x124d7c;
    r28 = DYMsg(self, @selector(buildCollapsedWidth:), v2);
    r29 = DYMsg(self, @selector(selectedIndex));
    r30 = DYMsg(self, @selector(setFractionalSelection:), v2);
    r31 = DYMsg(self, @selector(fractionalSelection));
    r32 = DYMsg(self, @selector(applyDeckPose:), v2);
    r33 = DYMsg(self, @selector(expanded));
    if (!r33) goto label_0x124d7c;
    r34 = DYMsg(self, @selector(setDeckChromeHidden:), 1);
    r35 = DYMsg(self, @selector(expandedSheetFrame:), 1);
    r36 = DYMsg(self, @selector(buildSheetWidth:initialFrame:contentAlpha:), 1, v3, v4);
    r37 = DYMsg(self, @selector(addSubview:), r36);
    if (stack_chk_guard != 0x5c0000) goto label_0x124d8c;
    return;

label_0x124d8c: ;

label_0x124c00: ;
label_0x124c10: ;
label_0x124c38: ;
label_0x124c44: ;
label_0x124c60: ;
label_0x124ce4: ;
label_0x124d7c: ;
    return;
}

// [0x124d90..0x124dc8]
- (CGRect)expandedSheetFrame:(double)expandedSheetFrame {
    DYVal r1;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(preferredHeight));
    return CGRectMake(10, 4, d2, (expandedSheetFrame + -8));
}

// [0x124dc8..0x124f14]
- (void)setDeckChromeHidden:(BOOL)deckChromeHidden {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(titleLabel));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(self, @selector(pillScrollView));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(self, @selector(pillViews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r6) goto label_0x124e78;

label_0x124e4c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x124e5c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r6) goto label_0x124e50;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r9) goto label_0x124e4c;
    r10 = DYMsg(self, @selector(cardViews));
    r11 = DYMsg(r10, @selector(allValues));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r12) goto label_0x124edc;

label_0x124eac: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x124ebc;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x124ebc: ;
    if (!deckChromeHidden) goto label_0x124ec8;
    r14 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r12) goto label_0x124eb0;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r15) goto label_0x124eac;
    if ((deckChromeHidden & 1)) goto label_0x124eec;
    r16 = DYMsg(self, @selector(fractionalSelection));
    r17 = DYMsg(self, @selector(applyDeckPose:), &local_0x0);
    if (stack_chk_guard != v8) goto label_0x124f10;
    return;

label_0x124f10: ;

label_0x124e50: ;
label_0x124e5c: ;
label_0x124e78: ;
label_0x124eb0: ;
label_0x124ec8: ;
label_0x124edc: ;
label_0x124eec: ;
    return;
}

// [0x124f14..0x12580c]
- (void)buildCollapsedWidth:(double)buildCollapsedWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal local_0xa8;
    DYVal v0, v2, v3, v5;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x129338);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x1292ec);
    r4 = DYMsg(r1, @selector(channelPillGlassStyle));
    r5 = DYMsg(r1, @selector(channelCardGlassStyle));
    r6 = DYMsg(r1, @selector(channelCustomTitle));
    r7 = DYMsg(r6, @selector(length));
    r8 = hook_or_fn_0x129064(((r7 == 0) ? DYVal(@"My Channel" ) : DYVal(r6)), r2, __global_block_0x1292ec);
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(16, 6, d2, 26));
    r10 = DYMsg(self, @selector(addSubview:), r8);
    r11 = DYMsg(self, @selector(setTitleLabel:), r8);
    r12 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 44, 56, 282));
    r13 = DYMsg(r12, @selector(setShowsVerticalScrollIndicator:), 0);
    r14 = DYMsg(r12, @selector(setShowsHorizontalScrollIndicator:), 0);
    r15 = DYMsg(r12, @selector(setAlwaysBounceVertical:), 1);
    r16 = DYMsg(r12, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(self, @selector(addSubview:), r12);
    r18 = DYMsg(self, @selector(setPillScrollView:), r12);

label_0x1250a8: ;
    r19 = DYMsg(self, @selector(groups));
    r20 = DYMsg(r19, @selector(count));
    if (0 >= r20) goto label_0x125430;
    r21 = DYMsg(self, @selector(groups));
    r22 = DYMsg(r21, @selector(objectAtIndexedSubscript:), 0);
    r23 = DYMsg(r22, @selector(name));
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x12511c;
    r25 = DYMsg(r22, @selector(name));
    goto label_0x125124;

label_0x12511c: ;
    r26 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r27 = DYMsg(@"分组", @selector(length));
    r28 = DYMsg(@"分组", @selector(enumerateSubstringsInRange:options:usingBlock:), 0, r27, 2);
    r29 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(2, 48, 46, d3));
    r30 = DYMsg(r29, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 23);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r33 = DYMsg(r29, @selector(setBackgroundColor:), r32);
    r34 = DYMsg(r1, @selector(channelPillFrostBlur));
    r35 = DYMsg(r1, @selector(channelPillFrostTone));
    r36 = hook_or_fn_0x128de4((r4 + 1), r35, r32, r27);
    r37 = DYMsg(r29, @selector(bounds));
    r38 = DYMsg(r36, @selector(setFrame:), CGRectMake(23, 48, 46, d3));
    r39 = DYMsg(r36, @selector(setTag:), 100);
    r40 = DYMsg(r29, @selector(addSubview:), r36);
    r41 = hook_or_fn_0x129064(r26, r3, r36, r27);
    r42 = DYMsg(r41, @selector(setTag:), 101);
    r43 = DYMsg(r41, @selector(setNumberOfLines:), 0);
    r44 = DYMsg(r41, @selector(setLineBreakMode:), 2);
    r45 = DYMsg(r41, @selector(setTextAlignment:), 1);
    r46 = DYMsg(r41, @selector(setFrame:), CGRectMake(2, 6, 42, (2.22507e-308 + 4)));
    r47 = DYMsg(r29, @selector(addSubview:), r41);
    r48 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(-11, (d14 + -11), 5, 5));
    r49 = DYMsg(r48, @selector(setTag:), 102);
    r50 = DYMsg(r48, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerRadius:), 2.5);
    r52 = DYMsg(r48, @selector(setBackgroundColor:), r2);
    r53 = DYMsg(r48, @selector(setAlpha:), 0.0);
    r54 = DYMsg(r29, @selector(addSubview:), r48);
    r55 = DYMsg(r22, @selector(unread));
    if (r55 < 1) goto label_0x12536c;
    r56 = DYMsg(r22, @selector(unread));
    r57 = hook_or_fn_0x1291b8(r56, r3, r48, r27);
    r58 = DYMsg(r57, @selector(sizeThatFits:), r48);
    r59 = DYMsg(r57, @selector(setFrame:), CGRectMake(((46 - 5) + 5), -3, 5, 16));
    r60 = DYMsg(r29, @selector(addSubview:), r57);

label_0x12536c: ;
    r61 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r62 = DYMsg(r29, @selector(bounds));
    r63 = DYMsg(r61, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r64 = DYMsg(r61, @selector(setTag:), 0);
    r65 = DYMsg(r61, @selector(addTarget:action:forControlEvents:), self, v3, 1);
    r66 = DYMsg(r61, @selector(addTarget:action:forControlEvents:), self, v3, 448);
    r67 = DYMsg(r61, @selector(addTarget:action:forControlEvents:), self, @selector(pillTapped:), 64);
    r68 = DYMsg(r29, @selector(addSubview:), r61);
    r69 = DYMsg(r12, @selector(addSubview:), r29);
    r70 = DYMsg(self, @selector(pillViews));
    r71 = DYMsg(r70, @selector(addObject:), r29);
    r72 = __Block_object_dispose(&local_0xa8, 8, r29, @selector(pillTapped:));
    goto label_0x1250a8;

label_0x125430: ;
    r73 = DYMsg(r12, @selector(setContentSize:), v2);
    r74 = DYMsg(self, @selector(setFrontCardFrame:), v2);

label_0x1254d8: ;
    r75 = DYMsg(self, @selector(groups));
    r76 = DYMsg(r75, @selector(count));
    if (0 >= r76) goto label_0x1257c0;
    r77 = DYMsg(self, @selector(groups));
    r78 = DYMsg(r77, @selector(objectAtIndexedSubscript:), 0);
    r79 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r80 = DYMsg(r79, @selector(layer));
    r81 = DYMsg(r80, @selector(setCornerRadius:), 26);
    r82 = DYMsg(r79, @selector(layer));
    r83 = DYMsg(r82, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!r5) goto label_0x1255d8;
    r84 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r85 = DYMsg(r79, @selector(setBackgroundColor:), r84);
    r86 = DYMsg(r1, @selector(channelCardFrostBlur));
    r87 = DYMsg(r1, @selector(channelCardFrostTone));
    r88 = hook_or_fn_0x128de4(r5, r87, r84);
    r89 = DYMsg(r79, @selector(bounds));
    r90 = DYMsg(r88, @selector(setFrame:), CGRectMake(26, d1, d2, d3));
    r91 = DYMsg(r79, @selector(addSubview:), r88);
    goto label_0x1255fc;

label_0x1255d8: ;
    r92 = DYMsg(self, @selector(glassMode));
    r93 = hook_or_fn_0x128d50(0, r92);
    r94 = DYMsg(r79, @selector(setBackgroundColor:), r93);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r96 = DYMsg(r95, @selector(CGColor));
    r97 = DYMsg(r79, @selector(layer));
    r98 = DYMsg(r97, @selector(setShadowColor:), r96);
    r99 = DYMsg(r79, @selector(layer));
    r100 = DYMsg(r99, @selector(setShadowOpacity:), r96);
    r101 = DYMsg(r79, @selector(layer));
    r102 = DYMsg(r101, @selector(setShadowRadius:), r96);
    r103 = DYMsg(r79, @selector(layer));
    r104 = DYMsg(r103, @selector(setShadowOffset:), r96);
    r105 = DYMsg(r79, @selector(bounds));
    r106 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r96, v3);
    r107 = DYMsg(r106, @selector(CGPath));
    r108 = DYMsg(r79, @selector(layer));
    r109 = DYMsg(r108, @selector(setShadowPath:), r107);
    r110 = DYMsg(self, @selector(fillCard:group:width:front:), r79, r78, 1, v5);
    r111 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r112 = DYMsg(r79, @selector(bounds));
    r113 = DYMsg(r111, @selector(setFrame:), CGRectMake(0.0, 5, d2, d3));
    r114 = DYMsg(r111, @selector(setTag:), 0);
    r115 = DYMsg(r111, @selector(addTarget:action:forControlEvents:), self, r4, 1);
    r116 = DYMsg(r111, @selector(addTarget:action:forControlEvents:), self, r4, 448);
    r117 = DYMsg(r111, @selector(addTarget:action:forControlEvents:), self, @selector(cardTapped:), 64);
    r118 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(frontCardLongPressed:));
    r119 = DYMsg(r118, @selector(setMinimumPressDuration:), self);
    r120 = DYMsg(r118, @selector(setCancelsTouchesInView:), 1);
    r121 = DYMsg(r111, @selector(addGestureRecognizer:), r118);
    r122 = DYMsg(r79, @selector(addSubview:), r111);
    r123 = DYMsg(self, @selector(addSubview:), r79);
    r124 = DYMsg(self, @selector(cardViews));
    r125 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), 0);
    r126 = DYMsg(r124, @selector(setObject:forKeyedSubscript:), r79, r125);
    goto label_0x1254d8;
    return;
    goto label_0x125800;
    goto label_0x125800;
    goto label_0x125800;
    goto label_0x125800;
    goto label_0x125800;
    goto label_0x125800;
    goto label_0x125800;
    goto label_0x125800;

label_0x125800: ;
    r127 = __Block_object_dispose(&local_0xa8, 8);
    r128 = __Unwind_Resume(v0, 8);

label_0x125124: ;
label_0x1255fc: ;
label_0x1257c0: ;
    return;
}

// [0x12580c..0x125e48]
- (void)applyDeckPose:(double)applyDeckPose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x120, local_0x150, local_0x180, local_0x1c0, local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v0, v3, v8;
    double d14 = 0.0, d15 = 0.0;
    r1 = DYMsg(self, @selector(setFractionalSelection:), applyDeckPose);
    r2 = DYMsg(self, @selector(groups));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(self, @selector(cardViews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x1c0, 16);
    if (!r5) goto label_0x125aa8;

label_0x1258e0: ;

label_0x1258e4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1258f4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x1258f4: ;
    r7 = DYMsg(v8[0], @selector(integerValue));
    r8 = DYMsg(self, @selector(cardViews));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), v8[0]);
    if (v8 > 1) goto label_0x12599c;

label_0x12599c: ;
    r10 = DYCallSDK(CGAffineTransformMakeTranslation);
    r11 = DYCallSDK(CGAffineTransformMakeRotation, r10);
    r12 = DYCallSDK(CGAffineTransformConcat, &local_0xc0, &local_0xf0);
    r13 = DYCallSDK(CGAffineTransformMakeScale, r12, &local_0xf0);
    r14 = DYCallSDK(CGAffineTransformConcat, &local_0xc0, &local_0xf0);
    r15 = DYMsg(r9, @selector(setTransform:), &local_0x120);
    r16 = DYMsg(r9, @selector(setAlpha:), 0.0);
    r17 = DYMsg(r9, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowOpacity:), &local_0x120);
    r19 = DYMsg(r9, @selector(layer));
    r20 = DYMsg(r19, @selector(setZPosition:), &local_0x120);
    r21 = DYMsg(r9, @selector(setUserInteractionEnabled:), (d14 > d15));
    r22 = DYMsg(r9, @selector(viewWithTag:), 201);
    r23 = DYMsg(r22, @selector(setAlpha:), 10);
    if ((0 + 1) < r5) goto label_0x1258e4;
    r24 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x1c0, 16);
    if (r24) goto label_0x1258e0;
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x129338);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x1292ec);

label_0x125b44: ;
    r27 = DYMsg(self, @selector(pillViews));
    r28 = DYMsg(r27, @selector(count));
    if (0 >= r28) goto label_0x125d1c;
    r29 = DYMsg(self, @selector(pillViews));
    r30 = DYMsg(r29, @selector(objectAtIndexedSubscript:), 0);
    r31 = DYMsg(r30, @selector(setAlpha:), 1);
    r32 = DYCallSDK(CGAffineTransformMakeTranslation, r31, 0);
    r33 = DYCallSDK(CGAffineTransformMakeScale, r32, 0);
    r34 = DYCallSDK(CGAffineTransformConcat, &local_0x150, &local_0x120, 0);
    r35 = DYMsg(r30, @selector(setTransform:), &local_0x150);
    r36 = DYMsg(r30, @selector(viewWithTag:), 100);
    if (!r36) goto label_0x125c6c;
    r37 = DYMsg(r36, @selector(layer));
    r38 = DYMsg(r37, @selector(setBorderWidth:), (d15 * 3));
    r39 = DYMsg(r25, @selector(colorWithAlphaComponent:), 100);
    r40 = DYMsg(r39, @selector(CGColor));
    r41 = DYMsg(r36, @selector(layer));
    r42 = DYMsg(r41, @selector(setBorderColor:), r40);

label_0x125c6c: ;
    r43 = DYMsg(r30, @selector(viewWithTag:), 101);
    r44 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 101, v3);
    r45 = DYMsg(r43, @selector(setFont:), r44);
    r46 = DYMsg(r43, @selector(setTextColor:), ((stack_chk_guard == 0) ? DYVal(r25 ) : DYVal(r26)));
    r47 = DYMsg(r30, @selector(viewWithTag:), 102);
    r48 = DYMsg(r47, @selector(setAlpha:), -2);
    r49 = DYCallSDK(CGAffineTransformMakeScale, r48, 102);
    r50 = DYMsg(r47, @selector(setTransform:), &local_0x150);
    goto label_0x125b44;

label_0x125d1c: ;
    r51 = DYMsg(v0, @selector(pillScrollView));
    if (!r51) goto label_0x125e24;
    if (((stack_chk_guard >> 63) & 1)) goto label_0x125e24;
    r52 = DYMsg(self, @selector(pillViews));
    r53 = DYMsg(r52, @selector(count));
    if (stack_chk_guard >= r53) goto label_0x125e28;
    r54 = DYMsg(self, @selector(pillViews));
    r55 = DYMsg(r54, @selector(objectAtIndexedSubscript:), stack_chk_guard);
    r56 = DYMsg(self, @selector(pillScrollView));
    r57 = DYMsg(r56, @selector(contentOffset));
    r58 = DYMsg(self, @selector(pillScrollView));
    r59 = DYMsg(r58, @selector(bounds));
    r60 = DYMsg(self, @selector(pillScrollView));
    r61 = DYMsg(r60, @selector(bounds));
    r62 = DYMsg(r55, @selector(frame));
    r63 = DYCallSDK(CGRectInset, r62, stack_chk_guard);
    r64 = DYCallSDK(CGRectContainsRect, r63, stack_chk_guard);
    if ((r64 & 1)) goto label_0x125e24;
    r65 = DYMsg(self, @selector(pillScrollView));
    r66 = DYMsg(r55, @selector(frame));
    r67 = DYCallSDK(CGRectInset, r66, stack_chk_guard);
    r68 = DYMsg(r65, @selector(scrollRectToVisible:animated:), 1, v3);
    if (stack_chk_guard != v8) goto label_0x125e44;
    return;

label_0x125e44: ;

label_0x125aa8: ;
label_0x125e24: ;
label_0x125e28: ;
    return;
}

// [0x125e48..0x1262d4]
- (void)fillCard:(id)fillCard group:(id)group width:(double)width front:(BOOL)front {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v0, v3;
    double d1 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x129338);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x1292ec);
    r3 = DYMsg(group, @selector(items));
    r4 = DYMsg(r3, @selector(firstObject));
    if (!r4) goto label_0x12608c;
    r5 = hook_or_fn_0x1290d4(r4, __global_block_0x1292ec, group);
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(16, 14, width, front));
    r7 = DYMsg(fillCard, @selector(addSubview:), r5);
    r8 = DYMsg(r4, @selector(title));
    r9 = hook_or_fn_0x129064(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), r1, r5, group);
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(((d8 + -72) + -54), 16, width, 22));
    r11 = DYMsg(fillCard, @selector(addSubview:), r9);
    r12 = DYMsg(r4, @selector(subtitle));
    r13 = hook_or_fn_0x129064(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), r2, r9, group);
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(13, 40, width, 18));
    r15 = DYMsg(fillCard, @selector(addSubview:), r13);
    r16 = DYMsg(r4, @selector(timeText));
    r17 = hook_or_fn_0x129064(((r16 == 0) ? DYVal(@"" ) : DYVal(r16)), r2, r13, group);
    r18 = DYMsg(r17, @selector(setTextAlignment:), 2);
    r19 = DYMsg(r17, @selector(setFrame:), CGRectMake(((d8 + -14) + -54), 20, 54, 16));
    r20 = DYMsg(fillCard, @selector(addSubview:), r17);
    r21 = DYMsg(r4, @selector(hasUnreadDot));
    r22 = DYMsg(r4, @selector(unreadCount));
    if (!((r16 > 0) ? DYVal(r22 ) : DYVal(r21))) goto label_0x12607c;
    r23 = hook_or_fn_0x1291b8(((r16 > 0) ? DYVal(r22 ) : DYVal(r21)), r2, r17, group);
    r24 = DYMsg(r23, @selector(sizeThatFits:), r17);
    r25 = DYMsg(r23, @selector(setFrame:), CGRectMake(((d8 + -14) - 54), 8, 54, 16));
    r26 = DYMsg(fillCard, @selector(addSubview:), r23);

label_0x12608c: ;
    r27 = DYMsg(group, @selector(items));
    r28 = DYMsg(r27, @selector(count));

label_0x1260cc: ;
    r29 = DYMsg(group, @selector(items));
    if (((r28 < 8) ? DYVal(r28 ) : DYVal(8)) == 0) goto label_0x12618c;
    r30 = DYMsg(r29, @selector(objectAtIndexedSubscript:), 0);
    r31 = hook_or_fn_0x1290d4(r30, 0);
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake(30, d1, 30, 30));
    r33 = DYMsg(r31, @selector(layer));
    r34 = DYMsg(r33, @selector(setBorderWidth:), 1.5);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r36 = DYMsg(r35, @selector(CGColor));
    r37 = DYMsg(r31, @selector(layer));
    r38 = DYMsg(r37, @selector(setBorderColor:), r36);
    r39 = DYMsg(fillCard, @selector(addSubview:), r31);
    goto label_0x1260cc;

label_0x12618c: ;
    r40 = DYMsg(v0, @selector(count));
    if (r40 ls ((r28 < 8) ? DYVal(r28 ) : DYVal(8))) goto label_0x1262b8;
    r41 = DYMsg(group, @selector(items));
    r42 = DYMsg(r41, @selector(count));
    r43 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%lu");
    r44 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r45 = hook_or_fn_0x129064(r43, r44, @"+%lu");
    r46 = DYMsg(r45, @selector(setTextAlignment:), 1);
    r47 = DYMsg(r45, @selector(sizeThatFits:), 1);
    r48 = DYMsg(r45, @selector(setFrame:), CGRectMake((16 + 4), 77, d2, 24));
    r49 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r50 = DYMsg(r45, @selector(setBackgroundColor:), r49);
    r51 = DYMsg(r45, @selector(setClipsToBounds:), 1);
    r52 = DYMsg(r45, @selector(layer));
    r53 = DYMsg(r52, @selector(setCornerRadius:), 12);
    r54 = DYMsg(fillCard, @selector(addSubview:), r45);
    return;

label_0x12607c: ;
label_0x1262b8: ;
    return;
}

// [0x1262d4..0x126b2c]
- (id)buildSheetWidth:(double)buildSheetWidth initialFrame:(CGRect)initialFrame contentAlpha:(double)contentAlpha {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120;
    DYVal v0, v2, v3;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x129338);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x1292ec);
    r3 = DYMsg(self, @selector(selectedIndex));
    r4 = DYMsg(self, @selector(groups));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r3);
    r6 = DYMsg(self, @selector(expandedSheetFrame:), r3);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(channelCardGlassStyle));
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(buildSheetWidth, initialFrame, contentAlpha, d3));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 26);
    r12 = DYMsg(r9, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r14 = DYMsg(r9, @selector(setClipsToBounds:), 1);
    if (!r8) goto label_0x126464;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r9, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r18 = DYMsg(r17, @selector(channelCardFrostBlur));
    r19 = DYMsg(r17, @selector(channelCardFrostTone));
    r20 = hook_or_fn_0x128de4(r8, r19, r15, initialFrame);
    r21 = DYMsg(r9, @selector(bounds));
    r22 = DYMsg(r20, @selector(setFrame:), CGRectMake(26, initialFrame, contentAlpha, d3));
    r23 = DYMsg(r9, @selector(addSubview:), r20);
    goto label_0x126484;

label_0x126464: ;
    r24 = DYMsg(self, @selector(glassMode));
    r25 = hook_or_fn_0x128d50(r17, r24);
    r26 = DYMsg(r9, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(r9, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowColor:), r28);
    r31 = DYMsg(r9, @selector(layer));
    r32 = DYMsg(r31, @selector(setShadowOpacity:), r28);
    r33 = DYMsg(r9, @selector(layer));
    r34 = DYMsg(r33, @selector(setShadowRadius:), r28);
    r35 = DYMsg(r9, @selector(layer));
    r36 = DYMsg(r35, @selector(setShadowOffset:), r28);
    r37 = DYMsg(r9, @selector(layer));
    r38 = DYMsg(r37, @selector(setZPosition:), r28);
    r39 = DYMsg(self, @selector(setSheetView:), r9);
    r40 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r41 = DYMsg(r40, @selector(setAlpha:), 0.0);
    r42 = DYMsg(r40, @selector(setAutoresizingMask:), 18);
    r43 = DYMsg(r9, @selector(addSubview:), r40);
    r44 = DYMsg(self, @selector(setSheetContentView:), r40);
    r45 = DYMsg(r5, @selector(name));
    r46 = DYMsg(r5, @selector(items));
    r47 = DYMsg(r46, @selector(count));
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %lu 个会话");
    r49 = hook_or_fn_0x129064(r48, r1, @"%@ · %lu 个会话");
    r50 = DYMsg(r49, @selector(setTextAlignment:), 1);
    r51 = DYMsg(r49, @selector(setFrame:), CGRectMake(44, 14, (d9 + -88), 22));
    r52 = DYMsg(r40, @selector(addSubview:), r49);
    r53 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r54 = DYMsg(r53, @selector(setFrame:), CGRectMake((d9 + -48), 8, 36, 22));
    r55 = DYMsg(r53, @selector(setTitle:forState:), @"✕", 0);
    r56 = DYMsg(r53, @selector(setTitleColor:forState:), r1, 0);
    r57 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r1, 0);
    r58 = DYMsg(r53, @selector(titleLabel));
    r59 = DYMsg(r58, @selector(setFont:), r57);
    r60 = DYMsg(r53, @selector(addTarget:action:forControlEvents:), self, @selector(closeTapped), 64);
    r61 = DYMsg(r40, @selector(addSubview:), r53);
    r62 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 48, 36, (d10 + -48)));
    r63 = DYMsg(r62, @selector(setShowsVerticalScrollIndicator:), 1);
    r64 = DYMsg(r62, @selector(setAlwaysBounceVertical:), 1);
    r65 = DYMsg(r62, @selector(setAutoresizingMask:), 18);
    r66 = DYMsg(r40, @selector(addSubview:), r62);
    r67 = DYMsg(self, @selector(setExpandedScrollView:), r62);
    r68 = DYMsg(self, @selector(sheetRowViews));
    r69 = DYMsg(r68, @selector(removeAllObjects));

label_0x126794: ;
    r70 = DYMsg(r5, @selector(items));
    r71 = DYMsg(r70, @selector(count));
    r72 = DYMsg(r5, @selector(items));
    if (0 >= r71) goto label_0x126a90;
    r73 = DYMsg(r72, @selector(objectAtIndexedSubscript:), 0);
    r74 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r75 = hook_or_fn_0x1290d4(r73, 0);
    r76 = DYMsg(r75, @selector(setFrame:), CGRectMake(16, 8, d2, d3));
    r77 = DYMsg(r74, @selector(addSubview:), r75);
    r78 = DYMsg(r73, @selector(title));
    r79 = hook_or_fn_0x129064(((r78 == 0) ? DYVal(@"" ) : DYVal(r78)), r1, r75);
    r80 = DYMsg(r79, @selector(setFrame:), CGRectMake(15.5, 10, d2, 21));
    r81 = DYMsg(r74, @selector(addSubview:), r79);
    r82 = DYMsg(r73, @selector(subtitle));
    r83 = hook_or_fn_0x129064(((r82 == 0) ? DYVal(@"" ) : DYVal(r82)), r2, r79);
    r84 = DYMsg(r83, @selector(setFrame:), CGRectMake(12.5, 10, d2, 17));
    r85 = DYMsg(r74, @selector(addSubview:), r83);
    r86 = DYMsg(r73, @selector(timeText));
    r87 = hook_or_fn_0x129064(((r86 == 0) ? DYVal(@"" ) : DYVal(r86)), r2, r83);
    r88 = DYMsg(r87, @selector(setTextAlignment:), 2);
    r89 = DYMsg(r87, @selector(setFrame:), CGRectMake(11, 11, d2, 16));
    r90 = DYMsg(r74, @selector(addSubview:), r87);
    r91 = DYMsg(r73, @selector(hasUnreadDot));
    r92 = DYMsg(r73, @selector(unreadCount));
    if (!((r86 > 0) ? DYVal(r92 ) : DYVal(r91))) goto label_0x12698c;
    r93 = hook_or_fn_0x1291b8(((r86 > 0) ? DYVal(r92 ) : DYVal(r91)), r2, r87);
    r94 = DYMsg(r93, @selector(sizeThatFits:), r87);
    r95 = DYMsg(r93, @selector(setFrame:), CGRectMake(((44 + 8) - d2), 16, d2, 16));
    r96 = DYMsg(r74, @selector(addSubview:), r93);

label_0x12698c: ;
    if (!0) goto label_0x1269e4;
    r97 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 0.0, d2, 0.5));
    r98 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r99 = DYMsg(r98, @selector(colorWithAlphaComponent:), v2);
    r100 = DYMsg(r97, @selector(setBackgroundColor:), r99);
    r101 = DYMsg(r74, @selector(addSubview:), r97);
    r102 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r103 = DYMsg(r74, @selector(bounds));
    r104 = DYMsg(r102, @selector(setFrame:), CGRectMake(d0, 0.0, d2, 0.5));
    r105 = DYMsg(r102, @selector(setTag:), 0);
    r106 = DYMsg(r102, @selector(addTarget:action:forControlEvents:), self, v3, 64);
    r107 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, v3);
    r108 = DYMsg(r107, @selector(setMinimumPressDuration:), self);
    r109 = DYMsg(r107, @selector(setCancelsTouchesInView:), 1);
    r110 = DYMsg(r102, @selector(addGestureRecognizer:), r107);
    r111 = DYMsg(r74, @selector(addSubview:), r102);
    r112 = DYMsg(r62, @selector(addSubview:), r74);
    r113 = DYMsg(self, @selector(sheetRowViews));
    r114 = DYMsg(r113, @selector(addObject:), r74);
    goto label_0x126794;

label_0x126a90: ;
    r115 = DYMsg(v0, @selector(count));
    r116 = DYMsg(r62, @selector(setContentSize:), v2);
    r117 = DYMsg(r62, @selector(contentSize));
    r118 = DYMsg(r62, @selector(bounds));
    r119 = DYMsg(self, @selector(savedExpandedOffsetY));
    r120 = DYMsg(r62, @selector(setContentOffset:), v2);
    return r9;

label_0x126484: ;
label_0x1269e4: ;
    return (id)DYVal();
}

// [0x126b2c..0x126b98]
- (NSInteger)nearestIndexForFraction:(double)nearestIndexForFraction {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x126b8c;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(count));
    goto label_0x126b90;

label_0x126b8c: ;

label_0x126b90: ;
    return v0;
}

// [0x126b98..0x126ce8]
- (void)syncSelectionForFraction:(double)syncSelectionForFraction haptic:(BOOL)haptic {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(self, @selector(nearestIndexForFraction:), syncSelectionForFraction);
    if (((r1 >> 63) & 1)) goto label_0x126c78;
    r2 = DYMsg(self, @selector(groups));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r1);
    r4 = DYMsg(r3, @selector(groupId));
    r5 = DYMsg(self, @selector(selectedGroupId));
    r6 = DYMsg(r4, @selector(isEqualToString:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if ((r6 & 1)) goto label_0x126c64;
    r7 = DYMsg(self, @selector(groups));
    r8 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r1);
    r9 = DYMsg(r8, @selector(groupId));
    r10 = DYMsg(self, @selector(setSelectedGroupId:), r9);

label_0x126c64: ;
    if (!syncSelectionForFraction) goto label_0x126c78;
    r11 = DYMsg(self, @selector(lastHapticIndex));
    if (r1 != r11) goto label_0x126c80;

label_0x126c78: ;
    return;
    r12 = DYMsg(self, @selector(setLastHapticIndex:), r1);
    r13 = DYMsg(self, @selector(selectionGen));
    if (r13) goto label_0x126cc8;
    r14 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r15 = DYMsg(self, @selector(setSelectionGen:), r14);
    r16 = DYMsg(self, @selector(selectionGen));
    r17 = DYMsg(r16, @selector(prepare));

label_0x126cc8: ;
    r18 = DYMsg(self, @selector(selectionGen));
    r19 = DYMsg(r18, @selector(selectionChanged));
    return;

label_0x126c80: ;
    return;
}

// [0x126ce8..0x126d34]
- (void)stopDeckPhysics {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(deckDisplayLink));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setDeckDisplayLink:), 0);
    r4 = DYMsg(self, @selector(setDeckVelocity:), 0);
    r5 = DYMsg(self, @selector(setDeckSnapTarget:), -1);
    DYMsg(self, @selector(setDeckLastFrameTime:), -1);
    return;
}

// [0x126d34..0x126de4]
- (void)startDeckPhysics {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = DYMsg(self, @selector(deckDisplayLink));
    if (!r1) goto label_0x126d64;
    return;
    r2 = DYMsg(self, @selector(setDeckLastFrameTime:), v2);
    r3 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(deckPhysicsTick:));
    r4 = hook_or_fn_0x038560(r3, 15, 0, 0);
    if (!r4) goto label_0x126da8;
    r5 = DYCallSDK(CAFrameRateRangeMake, r4, 15, 0, 0);
    r6 = DYMsg(r3, @selector(setPreferredFrameRateRange:), 0);

label_0x126da8: ;
    r7 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r8 = DYMsg(r3, @selector(addToRunLoop:forMode:), r7, DYVal(NSRunLoopCommonModes));
    r9 = DYMsg(self, @selector(setDeckDisplayLink:), r3);
    return;

label_0x126d64: ;
    return;
}

// [0x126de4..0x127028]
- (void)deckPhysicsTick:(id)deckPhysicsTick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v0, v2, v3;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x126e1c;
    r3 = DYMsg(self, @selector(expanded));
    if (!(r3 & 1)) goto label_0x126e30;
    r4 = DYMsg(self, @selector(stopDeckPhysics));

label_0x126e24: ;
    return;
    r5 = DYMsg(self, @selector(morphing));
    if ((r5 & 1)) goto label_0x126e20;
    r6 = DYMsg(self, @selector(deckLastFrameTime));
    if (d0 <= 0.0) goto label_0x126e60;
    r7 = DYMsg(deckPhysicsTick, @selector(timestamp));
    r8 = DYMsg(self, @selector(deckLastFrameTime));
    goto label_0x126e68;

label_0x126e60: ;
    r9 = DYMsg(deckPhysicsTick, @selector(timestamp));
    r10 = DYMsg(self, @selector(setDeckLastFrameTime:), v2);
    r11 = DYMsg(self, @selector(fractionalSelection));
    r12 = DYMsg(self, @selector(groups));
    r13 = DYMsg(r12, @selector(count));
    r14 = DYMsg(self, @selector(deckVelocity));
    r15 = DYMsg(self, @selector(deckSnapTarget));
    if (((r15 >> 63) & 1)) goto label_0x126f34;
    r16 = DYMsg(self, @selector(deckSnapTarget));
    if ((0.0166667 - d10) <= 0.002) goto label_0x127008;
    if ((0.0166667 - d10) <= 0.05) goto label_0x127008;
    r17 = DYMsg(self, @selector(deckSnapTarget));
    r18 = DYMsg(self, @selector(stopDeckPhysics));
    r19 = DYMsg(self, @selector(applyDeckPose:), v2);
    r20 = DYMsg(self, @selector(syncSelectionForFraction:haptic:), 0, v3);
    goto label_0x126fcc;

label_0x126f34: ;
    if (d8 > 0.0) goto label_0x126f54;
    if (d8 <= (d0 + -1)) goto label_0x126fd4;

label_0x126f54: ;
    if ((d0 + 0.8) <= 0.002) goto label_0x127008;
    if ((d0 + 0.8) <= d11) goto label_0x127008;
    r21 = DYMsg(self, @selector(stopDeckPhysics));
    r22 = DYMsg(self, @selector(applyDeckPose:), v2);
    r23 = DYMsg(self, @selector(syncSelectionForFraction:haptic:), 0, v3);

label_0x126fcc: ;
    r24 = DYMsg(v0, @selector(setLastHapticIndex:), v2);
    goto label_0x126e24;

label_0x126fd4: ;
    r25 = DYCallSDK(exp);
    if ((d12 * -2.4) <= 1) goto label_0x127008;
    r26 = DYMsg(self, @selector(nearestIndexForFraction:), v2);
    r27 = DYMsg(self, @selector(setDeckSnapTarget:), r26);
    r28 = DYMsg(self, @selector(setDeckVelocity:), r26);
    r29 = DYMsg(self, @selector(applyDeckPose:), r26);
    r30 = DYMsg(self, @selector(syncSelectionForFraction:haptic:), 1, v3);
    goto label_0x126e24;

label_0x126e1c: ;
label_0x126e20: ;
label_0x126e30: ;
label_0x126e68: ;
label_0x127008: ;
    return;
}

// [0x127028..0x127204]
- (void)animateSelectionToIndex:(NSInteger)animateSelectionToIndex velocity:(double)velocity {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v2, v29, v8;
    double d1 = 0.0;
    if (((animateSelectionToIndex >> 63) & 1)) goto label_0x1271dc;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (animateSelectionToIndex >= r2) goto label_0x1271dc;
    r3 = DYMsg(self, @selector(stopDeckPhysics));
    r4 = DYMsg(self, @selector(cardViews));
    r5 = DYMsg(r4, @selector(allValues));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r6) goto label_0x1270e4;

label_0x1270a8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1270b8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r9 = DYMsg(r8, @selector(removeAllAnimations));
    if ((0 + 1) < r6) goto label_0x1270ac;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r10) goto label_0x1270a8;
    r11 = DYMsg(self, @selector(pillViews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r12) goto label_0x127144;

label_0x127108: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x127118;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r15 = DYMsg(r14, @selector(removeAllAnimations));
    if ((0 + 1) < r12) goto label_0x12710c;
    r16 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r16) goto label_0x127108;
    r17 = DYMsg(self, @selector(fractionalSelection));
    if (d1 <= 0.01) goto label_0x127178;
    r18 = DYMsg(self, @selector(applyDeckPose:), &local_0x0);
    r19 = DYMsg(self, @selector(syncSelectionForFraction:haptic:), 0, &local_0x88);
    goto label_0x1271dc;

label_0x127178: ;
    r20 = DYMsg(self, @selector(fractionalSelection));
    r21 = DYMsg(self, @selector(nearestIndexForFraction:), v2);
    r22 = DYMsg(self, @selector(setLastHapticIndex:), r21);
    r23 = DYMsg(self, @selector(setDeckSnapTarget:), animateSelectionToIndex);
    r24 = DYMsg(self, @selector(setDeckVelocity:), animateSelectionToIndex);
    r25 = DYMsg(self, @selector(startDeckPhysics));
    if (stack_chk_guard != v8) goto label_0x127200;
    return;

label_0x127200: ;

label_0x1270ac: ;
label_0x1270b8: ;
label_0x1270e4: ;
label_0x12710c: ;
label_0x127118: ;
label_0x127144: ;
label_0x1271dc: ;
    return;
}

// [0x127204..0x1272dc]
- (void)selectGroupAtIndex:(NSInteger)selectGroupAtIndex animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3;
    if (((selectGroupAtIndex >> 63) & 1)) goto label_0x12724c;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (selectGroupAtIndex >= r2) goto label_0x12724c;
    r3 = DYMsg(self, @selector(expanded));
    if ((r3 & 1)) goto label_0x12724c;
    r4 = DYMsg(self, @selector(morphing));
    if (!(r4 & 1)) goto label_0x127254;

label_0x12724c: ;
    return;

label_0x127254: ;
    if (!animated) goto label_0x127278;
    DYMsg(self, @selector(animateSelectionToIndex:velocity:), selectGroupAtIndex, v3);
    return;
    r5 = DYMsg(self, @selector(stopDeckPhysics));
    r6 = DYMsg(self, @selector(groups));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), selectGroupAtIndex);
    r8 = DYMsg(r7, @selector(groupId));
    r9 = DYMsg(self, @selector(setSelectedGroupId:), r8);
    DYMsg(self, @selector(applyDeckPose:), r8);
    return;

label_0x127278: ;
    return;
}

// [0x1272dc..0x127360]
- (void)pillPressDown:(id)pillPressDown {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(pillPressDown, @selector(superview));
    if (!r1) goto label_0x127354;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x127354: ;
    return;
}

// [0x127360..0x1273e4]
- (void)pillPressUp:(id)pillPressUp {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(pillPressUp, @selector(superview));
    if (!r1) goto label_0x1273d8;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x1273d8: ;
    return;
}

// [0x1273e4..0x127468]
- (void)cardPressDown:(id)cardPressDown {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(cardPressDown, @selector(superview));
    if (!r1) goto label_0x12745c;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x12745c: ;
    return;
}

// [0x127468..0x1274cc]
- (void)cardPressUp:(id)cardPressUp {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(self, @selector(expanded));
    if ((r1 & 1)) goto label_0x1274c4;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x1274c4: ;
    return;
}

// [0x1274cc..0x1274f0]
- (void)pillTapped:(id)pillTapped {
    DYVal r1;
    r1 = DYMsg(pillTapped, @selector(tag));
    DYMsg(self, @selector(selectGroupAtIndex:animated:), r1, 1);
    return;
}

// [0x1274f0..0x127550]
- (void)cardTapped:(id)cardTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(expanded));
    if ((r1 & 1)) goto label_0x127544;
    r2 = DYMsg(self, @selector(morphing));
    if ((r2 & 1)) goto label_0x127544;
    r3 = DYMsg(cardTapped, @selector(tag));
    r4 = DYMsg(self, @selector(selectedIndex));
    if (r3 != r4) goto label_0x127534;
    r5 = DYMsg(self, @selector(expandAnimated));
    goto label_0x127544;
    r6 = DYMsg(cardTapped, @selector(tag));
    r7 = DYMsg(self, @selector(selectGroupAtIndex:animated:), r6, 1);

label_0x127544: ;
    return;

label_0x127534: ;
    return;
}

// [0x127550..0x12763c]
- (CGAffineTransform)collapsedTransformForSheetFrame:(CGRect)collapsedTransformForSheetFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30;
    r1 = DYMsg(self, @selector(frontCardFrame));
    r2 = DYCallSDK(CGRectGetWidth, r1, collapsedTransformForSheetFrame);
    r3 = DYCallSDK(CGRectGetWidth, r2, collapsedTransformForSheetFrame);
    r4 = DYMsg(self, @selector(frontCardFrame));
    r5 = DYCallSDK(CGRectGetHeight, r4, collapsedTransformForSheetFrame);
    r6 = DYCallSDK(CGRectGetHeight, r5, collapsedTransformForSheetFrame);
    r7 = DYMsg(self, @selector(frontCardFrame));
    r8 = DYCallSDK(CGRectGetMidX, r7, collapsedTransformForSheetFrame);
    r9 = DYCallSDK(CGRectGetMidX, r8, collapsedTransformForSheetFrame);
    r10 = DYMsg(self, @selector(frontCardFrame));
    r11 = DYCallSDK(CGRectGetMidY, r10, collapsedTransformForSheetFrame);
    r12 = DYCallSDK(CGRectGetMidY, r11, collapsedTransformForSheetFrame);
    r13 = DYCallSDK(CGAffineTransformMakeScale, r12, collapsedTransformForSheetFrame);
    r14 = DYCallSDK(CGAffineTransformMakeTranslation, r13, collapsedTransformForSheetFrame);
    r15 = DYCallSDK(CGAffineTransformConcat, &local_0x30, &local_0x0, collapsedTransformForSheetFrame);
    return r15;
}

// [0x12763c..0x1278fc]
- (void)expandAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x38, local_0x60, local_0xc0;
    DYVal v3, v4, v5, v6, v7;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(expanded));
    if ((r1 & 1)) goto label_0x1278f4;
    r2 = DYMsg(self, @selector(morphing));
    if ((r2 & 1)) goto label_0x1278f4;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1278f4;
    r5 = DYMsg(self, @selector(stopDeckPhysics));
    r6 = DYMsg(self, @selector(fractionalSelection));
    r7 = DYMsg(self, @selector(syncSelectionForFraction:haptic:), 0, v3);
    r8 = DYMsg(self, @selector(selectedIndex));
    r9 = DYMsg(self, @selector(applyDeckPose:), 0);
    r10 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r11 = DYMsg(r10, @selector(impactOccurred));
    r12 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x1276c8;
    r13 = DYMsg(self, @selector(bounds));
    goto label_0x1276d0;

label_0x1276c8: ;
    r14 = DYMsg(self, @selector(setExpanded:), 1);
    r15 = DYMsg(self, @selector(setMorphing:), 1);
    r16 = DYMsg(self, @selector(setSavedExpandedOffsetY:), 1);
    r17 = DYMsg(self, @selector(expandedSheetFrame:), 1);
    r18 = DYMsg(self, @selector(buildSheetWidth:initialFrame:contentAlpha:), 1, v3, v4);
    r19 = DYMsg(self, @selector(collapsedTransformForSheetFrame:), 1);
    r20 = DYMsg(r18, @selector(setTransform:), &local_0xc0);
    r21 = DYMsg(r18, @selector(setAlpha:), 0.92);
    r22 = DYMsg(self, @selector(addSubview:), r18);
    r23 = DYMsg(self, @selector(sheetRowViews));
    r24 = DYMsg(r23, @selector(count));

label_0x127774: ;
    if (((r24 < 8) ? DYVal(r24 ) : DYVal(8)) == 0) goto label_0x1277d0;
    r25 = DYMsg(self, @selector(sheetRowViews));
    r26 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 0);
    r27 = DYMsg(r26, @selector(setAlpha:), 0.0);
    r28 = DYCallSDK(CGAffineTransformMakeTranslation, r27, 0);
    r29 = DYMsg(r26, @selector(setTransform:), &local_0xc0);
    goto label_0x127774;

label_0x1277d0: ;
    r30 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x60, &local_0x38, v5, v6, v7, 0x5c0000);

label_0x12787c: ;
    if (((r24 < 8) ? DYVal(r24 ) : DYVal(8)) == 0) goto label_0x1278e8;
    r31 = DYMsg(self, @selector(sheetRowViews));
    r32 = DYMsg(r31, @selector(objectAtIndexedSubscript:), 0);
    r33 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x10, 0, v5, v6);
    goto label_0x12787c;

label_0x1278f4: ;
    return;

label_0x1276d0: ;
label_0x1278e8: ;
    return;
}

// [0x1278fc..0x127900]
- (void)closeTapped {
    DYMsg(self, @selector(collapseAnimated));
    return;
}

// [0x127900..0x1279fc]
- (void)collapseAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6, v7;
    r1 = DYMsg(self, @selector(expanded));
    if (!r1) goto label_0x1279e4;
    r2 = DYMsg(self, @selector(morphing));
    if ((r2 & 1)) goto label_0x1279e4;
    r3 = DYMsg(self, @selector(setExpanded:), 0);
    r4 = DYMsg(self, @selector(setMorphing:), 1);
    r5 = DYMsg(self, @selector(setSavedExpandedOffsetY:), 1);
    r6 = DYMsg(self, @selector(sheetView));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYMsg(self, @selector(collapsedTransformForSheetFrame:), 1);
    r9 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x30, &local_0x0, v5, v6, v7, 0x5c0000);

label_0x1279e4: ;
    return;
}

// [0x1279fc..0x127a9c]
- (double)rubberBandedFraction:(double)rubberBandedFraction {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (d8 <= 0.0) goto label_0x127a50;
    r3 = DYCallSDK(exp, r1, rubberBandedFraction);
    goto label_0x127a90;

label_0x127a50: ;
    if (d8 <= (d0 + -1)) goto label_0x127a90;
    r4 = DYCallSDK(exp);
    goto label_0x127a94;

label_0x127a90: ;

label_0x127a94: ;
    return d0;
}

// [0x127a9c..0x127de0]
- (void)deckPanned:(id)deckPanned {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v2, v29, v3, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(expanded));
    if ((r1 & 1)) goto label_0x127dc4;
    r2 = DYMsg(self, @selector(morphing));
    if ((r2 & 1)) goto label_0x127dc4;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x127dc4;
    r5 = DYMsg(deckPanned, @selector(translationInView:), self);
    r6 = DYMsg(deckPanned, @selector(velocityInView:), self);
    r7 = DYMsg(deckPanned, @selector(state));
    if (r7 != 1) goto label_0x127c54;
    r8 = DYMsg(self, @selector(stopDeckPhysics));
    r9 = DYMsg(self, @selector(cardViews));
    r10 = DYMsg(r9, @selector(allValues));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (!r11) goto label_0x127b84;

label_0x127b44: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x127b54;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r14 = DYMsg(r13, @selector(removeAllAnimations));
    if ((0 + 1) < r11) goto label_0x127b48;
    r15 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (r15) goto label_0x127b44;
    r16 = DYMsg(self, @selector(pillViews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r17) goto label_0x127be4;

label_0x127ba8: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x127bb8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r20 = DYMsg(r19, @selector(removeAllAnimations));
    if ((0 + 1) < r17) goto label_0x127bac;
    r21 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r21) goto label_0x127ba8;
    r22 = DYMsg(self, @selector(fractionalSelection));
    r23 = DYMsg(self, @selector(setDragStartFraction:), &local_0x0);
    r24 = DYMsg(self, @selector(setDragAxis:), 0);
    r25 = DYMsg(self, @selector(fractionalSelection));
    r26 = DYMsg(self, @selector(nearestIndexForFraction:), 0);
    r27 = DYMsg(self, @selector(setLastHapticIndex:), r26);
    r28 = DYMsg(self, @selector(selectionGen));
    if (r28) goto label_0x127c38;
    r29 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r30 = DYMsg(self, @selector(setSelectionGen:), r29);

label_0x127c38: ;
    r31 = DYMsg(self, @selector(selectionGen));
    r32 = DYMsg(r31, @selector(prepare));
    goto label_0x127dc4;
    r33 = DYMsg(deckPanned, @selector(state));
    if (r33 != 2) goto label_0x127cac;
    r34 = DYMsg(r31, @selector(dragAxis));
    if (r34) goto label_0x127c90;
    if (d2 <= 10) goto label_0x127c90;
    r35 = DYMsg(r31, @selector(setDragAxis:), ((d1 < d0) ? 2 : (0 + 1)));
    r36 = DYMsg(r31, @selector(dragAxis));
    if (r36 != 2) goto label_0x127cf4;
    goto label_0x127cfc;
    r37 = DYMsg(deckPanned, @selector(state));
    if (r37 == 3) goto label_0x127cc4;
    r38 = DYMsg(deckPanned, @selector(state));
    if (r38 != 4) goto label_0x127dc4;
    r39 = DYMsg(r31, @selector(dragAxis));
    r40 = DYMsg(deckPanned, @selector(state));
    if (r40 != 3) goto label_0x127d3c;
    if (r39 != 2) goto label_0x127d24;
    goto label_0x127d2c;

label_0x127cfc: ;
    r41 = DYMsg(r31, @selector(dragStartFraction));
    r42 = DYMsg(r31, @selector(rubberBandedFraction:), v2);
    r43 = DYMsg(r31, @selector(applyDeckPose:), v2);
    r44 = DYMsg(r31, @selector(syncSelectionForFraction:haptic:), 1, v3);
    goto label_0x127dc4;

label_0x127d2c: ;
    r45 = DYMsg(r31, @selector(fractionalSelection));
    r46 = DYMsg(r31, @selector(groups));
    r47 = DYMsg(r46, @selector(count));
    r48 = DYMsg(r31, @selector(stopDeckPhysics));
    r49 = DYMsg(r31, @selector(nearestIndexForFraction:), v2);
    r50 = DYMsg(r31, @selector(setLastHapticIndex:), r49);
    if (d9 > 0.0) goto label_0x127da0;
    if ((d0 + -1) > 0.35) goto label_0x127da0;
    goto label_0x127dac;
    r51 = DYMsg(r31, @selector(nearestIndexForFraction:), -1);

label_0x127dac: ;
    r52 = DYMsg(r31, @selector(setDeckSnapTarget:), v2);
    r53 = DYMsg(r31, @selector(setDeckVelocity:), v2);
    r54 = DYMsg(r31, @selector(startDeckPhysics));
    if (stack_chk_guard != v8) goto label_0x127ddc;
    return;

label_0x127ddc: ;

label_0x127b48: ;
label_0x127b54: ;
label_0x127b84: ;
label_0x127bac: ;
label_0x127bb8: ;
label_0x127be4: ;
label_0x127c54: ;
label_0x127c90: ;
label_0x127cac: ;
label_0x127cc4: ;
label_0x127cf4: ;
label_0x127d24: ;
label_0x127d3c: ;
label_0x127da0: ;
label_0x127dc4: ;
    return;
}

// [0x127de0..0x127e78]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(deckPan));
    if (gestureRecognizer == r1) goto label_0x127e24;
    goto label_0x127e68;
    r2 = DYMsg(1, @selector(expanded));
    if ((r2 & 1)) goto label_0x127e34;
    r3 = DYMsg(1, @selector(morphing));
    if (!(r3 & 1)) goto label_0x127e3c;

label_0x127e34: ;
    goto label_0x127e68;
    r4 = DYMsg(0, @selector(frontCardFrame));
    r5 = DYCallSDK(CGRectInset, r4);
    r6 = DYMsg(shouldReceiveTouch, @selector(locationInView:), 0);
    r7 = DYCallSDK(CGRectContainsPoint, r6, 0);
    return r7;

label_0x127e24: ;
label_0x127e3c: ;
label_0x127e68: ;
    return (BOOL)DYVal();
}

// [0x127e78..0x127fbc]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, v3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChannelGroupCardView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x127f04;
    r3 = DYMsg(self, @selector(superview));
    if (!r3) goto label_0x127fac;

label_0x127ed4: ;
    r4 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x127f54;
    r6 = DYMsg(r3, @selector(superview));
    if (!r6) goto label_0x127fac;
    goto label_0x127ed4;

label_0x127f04: ;
    r7 = DYMsg(v0, @selector(deckDisplayLink));
    if (!r7) goto label_0x127fb4;
    r8 = DYMsg(self, @selector(stopDeckPhysics));
    r9 = DYMsg(self, @selector(fractionalSelection));
    r10 = DYMsg(self, @selector(syncSelectionForFraction:haptic:), 0, v3);
    r11 = DYMsg(self, @selector(groups));
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x127fb4;
    r13 = DYMsg(self, @selector(selectedIndex));
    r14 = DYMsg(self, @selector(applyDeckPose:), 0);
    goto label_0x127fb4;
    r15 = DYMsg(self, @selector(ancestorScrollView));
    if (r11 == r15) goto label_0x127fac;
    r16 = DYMsg(self, @selector(setAncestorScrollView:), r11);
    r17 = DYMsg(r11, @selector(panGestureRecognizer));
    r18 = DYMsg(self, @selector(deckPan));
    r19 = DYMsg(r17, @selector(requireGestureRecognizerToFail:), r18);

label_0x127fb4: ;
    return;

label_0x127f54: ;
label_0x127fac: ;
    return;
}

// [0x127fbc..0x127fc0]
- (BOOL)isExpanded {
    return DYMsg(self, @selector(expanded));
}

// [0x127fc0..0x128068]
- (void)collapseExpanded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(expanded));
    if (!r1) goto label_0x128060;
    r2 = DYMsg(self, @selector(stopDeckPhysics));
    r3 = DYMsg(self, @selector(setExpanded:), 0);
    r4 = DYMsg(self, @selector(setMorphing:), 0);
    r5 = DYMsg(self, @selector(setSavedExpandedOffsetY:), 0);
    r6 = DYMsg(self, @selector(sheetView));
    r7 = DYMsg(r6, @selector(removeFromSuperview));
    r8 = DYMsg(self, @selector(setSheetView:), 0);
    r9 = DYMsg(self, @selector(setSheetContentView:), 0);
    r10 = DYMsg(self, @selector(sheetRowViews));
    r11 = DYMsg(r10, @selector(removeAllObjects));
    r12 = DYMsg(self, @selector(titleLabel));
    r13 = DYMsg(r12, @selector(setAlpha:), 1);
    r14 = DYMsg(self, @selector(selectedIndex));
    DYMsg(self, @selector(applyDeckPose:), 0);
    return;

label_0x128060: ;
    return;
}

// [0x128068..0x128138]
- (void)rowTapped:(id)rowTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(selectedIndex));
    if (((r1 >> 63) & 1)) goto label_0x12812c;
    r2 = DYMsg(self, @selector(groups));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r1);
    r4 = DYMsg(r3, @selector(items));
    r5 = DYMsg(rowTapped, @selector(tag));
    if (((r5 >> 63) & 1)) goto label_0x128128;
    r6 = DYMsg(rowTapped, @selector(tag));
    r7 = DYMsg(r4, @selector(count));
    if (r6 >= r7) goto label_0x128128;
    r8 = DYMsg(self, @selector(onSelectChatItem));
    if (!r8) goto label_0x128128;
    r9 = DYMsg(self, @selector(onSelectChatItem));
    r10 = DYMsg(rowTapped, @selector(tag));
    r11 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r10);
    r12 = (r9[0x10])(r9, r11, r10);

label_0x12812c: ;
    return;

label_0x128128: ;
    return;
}

// [0x128138..0x128264]
- (void)frontCardLongPressed:(id)frontCardLongPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(frontCardLongPressed, @selector(state));
    if (r1 != 1) goto label_0x128258;
    r2 = DYMsg(frontCardLongPressed, @selector(view));
    r3 = DYMsg(r2, @selector(tag));
    r4 = DYMsg(self, @selector(selectedIndex));
    if (r3 != r4) goto label_0x128258;
    r5 = DYMsg(self, @selector(selectedIndex));
    if (((r5 >> 63) & 1)) goto label_0x128258;
    r6 = DYMsg(self, @selector(groups));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r5);
    r8 = DYMsg(r7, @selector(items));
    r9 = DYMsg(r8, @selector(firstObject));
    if (!r9) goto label_0x128254;
    r10 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r11 = DYMsg(r10, @selector(impactOccurred));
    r12 = DYMsg(self, @selector(onLongPressChatItem));
    if (!r12) goto label_0x128250;
    r13 = DYMsg(self, @selector(onLongPressChatItem));
    r14 = DYMsg(frontCardLongPressed, @selector(view));
    r15 = DYMsg(frontCardLongPressed, @selector(view));
    r16 = DYMsg(frontCardLongPressed, @selector(locationInView:), r15);
    r17 = (r13[0x10])(r13, r9, r14);

label_0x128258: ;
    return;

label_0x128250: ;
label_0x128254: ;
    return;
}

// [0x128264..0x128390]
- (void)rowLongPressed:(id)rowLongPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(rowLongPressed, @selector(state));
    if (r1 != 1) goto label_0x128384;
    r2 = DYMsg(self, @selector(selectedIndex));
    if (((r2 >> 63) & 1)) goto label_0x128384;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r2);
    r5 = DYMsg(r4, @selector(items));
    r6 = DYMsg(rowLongPressed, @selector(view));
    r7 = DYMsg(r6, @selector(tag));
    if (((r7 >> 63) & 1)) goto label_0x128380;
    r8 = DYMsg(r5, @selector(count));
    if (r7 >= r8) goto label_0x128380;
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r10 = DYMsg(r9, @selector(impactOccurred));
    r11 = DYMsg(self, @selector(onLongPressChatItem));
    if (!r11) goto label_0x12837c;
    r12 = DYMsg(self, @selector(onLongPressChatItem));
    r13 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r7);
    r14 = DYMsg(rowLongPressed, @selector(view));
    r15 = DYMsg(rowLongPressed, @selector(view));
    r16 = DYMsg(rowLongPressed, @selector(locationInView:), r15);
    r17 = (r12[0x10])(r12, r13, r14);

label_0x128384: ;
    return;

label_0x12837c: ;
label_0x128380: ;
    return;
}

// [0x128390..0x12839c]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x12839c..0x1283a8]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x1283a8..0x1283b4]
- (id /* block */)onLongPressChatItem {
    return self->_onLongPressChatItem;
}

// [0x1283b4..0x1283c0]
- (void)setOnLongPressChatItem:(id /* block */)onLongPressChatItem {
    self->_onLongPressChatItem = onLongPressChatItem;
    return;
}

// [0x1283c0..0x1283cc]
- (id /* block */)onPreferredHeightChanged {
    return self->_onPreferredHeightChanged;
}

// [0x1283cc..0x1283d8]
- (void)setOnPreferredHeightChanged:(id /* block */)onPreferredHeightChanged {
    self->_onPreferredHeightChanged = onPreferredHeightChanged;
    return;
}

// [0x1283d8..0x1283e4]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x1283e4..0x1283f0]
- (id)groups {
    return self->_groups;
}

// [0x1283f0..0x12841c]
- (void)setGroups:(id)groups {
    self->_groups = groups;
    return;
}

// [0x12841c..0x128428]
- (CGRect)frontCardFrame {
    return self->_frontCardFrame;
}

// [0x128428..0x128434]
- (void)setFrontCardFrame:(CGRect)frontCardFrame {
    self->_frontCardFrame = frontCardFrame;
    return;
}

// [0x128434..0x128440]
- (id)deckPan {
    return self->_deckPan;
}

// [0x128440..0x12846c]
- (void)setDeckPan:(id)deckPan {
    self->_deckPan = deckPan;
    return;
}

// [0x12846c..0x128478]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x128478..0x1284a4]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x1284a4..0x1284b0]
- (id)pillScrollView {
    return self->_pillScrollView;
}

// [0x1284b0..0x1284dc]
- (void)setPillScrollView:(id)pillScrollView {
    self->_pillScrollView = pillScrollView;
    return;
}

// [0x1284dc..0x1284e8]
- (id)pillViews {
    return self->_pillViews;
}

// [0x1284e8..0x128514]
- (void)setPillViews:(id)pillViews {
    self->_pillViews = pillViews;
    return;
}

// [0x128514..0x128520]
- (id)cardViews {
    return self->_cardViews;
}

// [0x128520..0x12854c]
- (void)setCardViews:(id)cardViews {
    self->_cardViews = cardViews;
    return;
}

// [0x12854c..0x128558]
- (id)sheetView {
    return self->_sheetView;
}

// [0x128558..0x128584]
- (void)setSheetView:(id)sheetView {
    self->_sheetView = sheetView;
    return;
}

// [0x128584..0x128590]
- (id)sheetContentView {
    return self->_sheetContentView;
}

// [0x128590..0x1285bc]
- (void)setSheetContentView:(id)sheetContentView {
    self->_sheetContentView = sheetContentView;
    return;
}

// [0x1285bc..0x1285c8]
- (id)sheetRowViews {
    return self->_sheetRowViews;
}

// [0x1285c8..0x1285f4]
- (void)setSheetRowViews:(id)sheetRowViews {
    self->_sheetRowViews = sheetRowViews;
    return;
}

// [0x1285f4..0x128600]
- (double)fractionalSelection {
    return self->_fractionalSelection;
}

// [0x128600..0x12860c]
- (void)setFractionalSelection:(double)fractionalSelection {
    self->_fractionalSelection = fractionalSelection;
    return;
}

// [0x12860c..0x128618]
- (id)deckDisplayLink {
    return self->_deckDisplayLink;
}

// [0x128618..0x128644]
- (void)setDeckDisplayLink:(id)deckDisplayLink {
    self->_deckDisplayLink = deckDisplayLink;
    return;
}

// [0x128644..0x128650]
- (double)deckVelocity {
    return self->_deckVelocity;
}

// [0x128650..0x12865c]
- (void)setDeckVelocity:(double)deckVelocity {
    self->_deckVelocity = deckVelocity;
    return;
}

// [0x12865c..0x128668]
- (NSInteger)deckSnapTarget {
    return self->_deckSnapTarget;
}

// [0x128668..0x128674]
- (void)setDeckSnapTarget:(NSInteger)deckSnapTarget {
    self->_deckSnapTarget = deckSnapTarget;
    return;
}

// [0x128674..0x128680]
- (double)deckLastFrameTime {
    return self->_deckLastFrameTime;
}

// [0x128680..0x12868c]
- (void)setDeckLastFrameTime:(double)deckLastFrameTime {
    self->_deckLastFrameTime = deckLastFrameTime;
    return;
}

// [0x12868c..0x128698]
- (double)dragStartFraction {
    return self->_dragStartFraction;
}

// [0x128698..0x1286a4]
- (void)setDragStartFraction:(double)dragStartFraction {
    self->_dragStartFraction = dragStartFraction;
    return;
}

// [0x1286a4..0x1286b0]
- (NSInteger)dragAxis {
    return self->_dragAxis;
}

// [0x1286b0..0x1286bc]
- (void)setDragAxis:(NSInteger)dragAxis {
    self->_dragAxis = dragAxis;
    return;
}

// [0x1286bc..0x1286c8]
- (NSInteger)lastHapticIndex {
    return self->_lastHapticIndex;
}

// [0x1286c8..0x1286d4]
- (void)setLastHapticIndex:(NSInteger)lastHapticIndex {
    self->_lastHapticIndex = lastHapticIndex;
    return;
}

// [0x1286d4..0x1286e0]
- (id)selectionGen {
    return self->_selectionGen;
}

// [0x1286e0..0x12870c]
- (void)setSelectionGen:(id)selectionGen {
    self->_selectionGen = selectionGen;
    return;
}

// [0x12870c..0x128718]
- (BOOL)morphing {
    return self->_morphing;
}

// [0x128718..0x128724]
- (void)setMorphing:(BOOL)morphing {
    self->_morphing = morphing;
    return;
}

// [0x128724..0x128740]
- (id)ancestorScrollView {
    return self->_ancestorScrollView;
}

// [0x128740..0x128750]
- (void)setAncestorScrollView:(id)ancestorScrollView {
    self->_ancestorScrollView = ancestorScrollView;
    return;
}

// [0x128750..0x12876c]
- (id)expandedScrollView {
    return self->_expandedScrollView;
}

// [0x12876c..0x12877c]
- (void)setExpandedScrollView:(id)expandedScrollView {
    self->_expandedScrollView = expandedScrollView;
    return;
}

// [0x12877c..0x128788]
- (double)savedExpandedOffsetY {
    return self->_savedExpandedOffsetY;
}

// [0x128788..0x128794]
- (void)setSavedExpandedOffsetY:(double)savedExpandedOffsetY {
    self->_savedExpandedOffsetY = savedExpandedOffsetY;
    return;
}

// [0x128794..0x1287a0]
- (id)selectedGroupId {
    return self->_selectedGroupId;
}

// [0x1287a0..0x1287ac]
- (void)setSelectedGroupId:(id)selectedGroupId {
    self->_selectedGroupId = selectedGroupId;
    return;
}

// [0x1287ac..0x1287b8]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x1287b8..0x1287c4]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x1287c4..0x1287d0]
- (id)lastSignature {
    return self->_lastSignature;
}

// [0x1287d0..0x1287dc]
- (void)setLastSignature:(id)lastSignature {
    self->_lastSignature = lastSignature;
    return;
}

// [0x1287dc..0x1287e8]
- (double)lastBuiltWidth {
    return self->_lastBuiltWidth;
}

// [0x1287e8..0x1287f4]
- (void)setLastBuiltWidth:(double)lastBuiltWidth {
    self->_lastBuiltWidth = lastBuiltWidth;
    return;
}


@end
