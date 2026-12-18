// ============================================================================
//  TKKSLetterGroupCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSLetterGroupCardView : UIView
//  Layout    : Binary Class @ 0x882aa0 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 27 methods, 5 helper/hook funcs
//  Pref Keys : tkks.pathMorph
//  Class Refs: CABasicAnimation, NSMutableArray, NSMutableDictionary, NSMutableString, TKKSChatBackingState, TKKSConfig, TKKSLetterGroup, TKKSLetterPaperView (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x142078..0x142178] // Keys: tkks.pathMorph | Refs: CABasicAnimation
DYVal hook_or_fn_0x142078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x142164;
    r1 = DYMsg(arg1, @selector(path));
    if (!r1) goto label_0x142164;
    r2 = DYMsg(arg1, @selector(presentationLayer));
    if (!r2) goto label_0x1420d0;
    r3 = DYMsg(r2, @selector(path));
    if (r3) goto label_0x1420d4;

label_0x1420d0: ;

label_0x1420d4: ;
    r4 = DYMsg(v0, @selector(path));
    r5 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"path");
    r6 = DYMsg(r5, @selector(setFromValue:), r4);
    r7 = DYMsg(r5, @selector(setToValue:), arg2);
    r8 = DYMsg(arg0[0x20], @selector(duration));
    r9 = DYMsg(r5, @selector(setDuration:), arg2);
    r10 = DYMsg(arg0[0x20], @selector(timingFunction));
    r11 = DYMsg(r5, @selector(setTimingFunction:), r10);
    r12 = DYMsg(arg0[0x20], @selector(fillMode));
    r13 = DYMsg(r5, @selector(setFillMode:), r12);
    r14 = DYMsg(arg1, @selector(addAnimation:forKey:), r5, @"tkks.pathMorph");
    r15 = DYMsg(arg1, @selector(setPath:), arg2);
    return arg1;

label_0x142164: ;
    return (DYVal)DYVal();
}

// [0x142178..0x14220c] // Refs: UIColor
DYVal hook_or_fn_0x142178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x1421dc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x142204;

label_0x1421dc: ;
    r3 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x142204: ;
    return v0;
}

// [0x14220c..0x142250] // GlobalBlock struct @ 0x73e530 | Refs: UIColor
DYVal __global_block_invoke_0x14220c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    return r2;
}

// [0x143314..0x143390]
DYVal hook_or_fn_0x143314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    if (!arg0[0x20]) goto label_0x143338;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);

label_0x143338: ;
    r3 = DYMsg(arg0[0x28], @selector(onPreferredHeightChanged));
    if (!r3) goto label_0x143368;
    r4 = DYMsg(arg0[0x28], @selector(onPreferredHeightChanged));
    return (r4[0x10])(r4);

label_0x143368: ;
    r5 = DYMsg(arg0[0x28], @selector(layoutIfNeeded));
    r6 = DYMsg(arg0[0x28], @selector(superview));
    r7 = DYMsg(r6, @selector(layoutIfNeeded));
    return r6;
}

// [0x143390..0x1433b4]
DYVal hook_or_fn_0x143390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(toggleGroupId:), arg0[0x20]);
    return *(arg0 + 0x28);
}

#pragma mark - @implementation TKKSLetterGroupCardView

@implementation TKKSLetterGroupCardView

// [0x142250..0x1422d8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSLetterGroupCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1422cc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSLetterGroupCardView *)(id)DYVal(r1))->_groups = NSArray0__struct;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSLetterGroupCardView *)(id)DYVal(r1))->_papers = r4;
    ((TKKSLetterGroupCardView *)(id)DYVal(r1))->_glassMode = 1;

label_0x1422cc: ;
    return r1;
}

// [0x1422d8..0x142450]
- (id)buildGroupsFromChats:(id)buildGroupsFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(buildOrderedMessageGroupsFromChats:includeAllGroup:style:), buildGroupsFromChats, 0, 1);
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x14242c;

label_0x142374: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x142384;
    r6 = DYCallSDK(objc_enumerationMutation, r2);
    r7 = DYMsg(DYMsg(objc_getClass("TKKSLetterGroup"), @selector(alloc)), @selector(init));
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
    if ((0 + 1) < r5) goto label_0x142378;
    r18 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x142374;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x14244c;
    return r4;

label_0x14244c: ;

label_0x142378: ;
label_0x142384: ;
label_0x14242c: ;
    return (id)DYVal();
}

// [0x142450..0x1427d8]
- (void)updateWithChats:(id)chats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x130, local_0x1b0, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(self, @selector(buildGroupsFromChats:), ((chats == 0) ? DYVal(NSArray0__struct ) : DYVal(chats)));
    r2 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r3 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r3) goto label_0x142690;

label_0x1424c8: ;

label_0x1424cc: ;
    if ((*DYVal(v8)) == v9) goto label_0x1424dc;
    r4 = DYCallSDK(objc_enumerationMutation, r1);

label_0x1424dc: ;
    r5 = DYMsg(v8[0], @selector(groupId));
    r6 = DYMsg(v8[0], @selector(name));
    r7 = DYMsg(v8[0], @selector(items));
    r8 = DYMsg(r7, @selector(count));
    r9 = DYMsg(v8[0], @selector(unread));
    r10 = DYMsg(r2, @selector(appendFormat:), @"%@:%@:%lu:%ld|");
    r11 = DYMsg(v8[0], @selector(items));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b0, 16);
    if (!r12) goto label_0x14266c;

label_0x142584: ;

label_0x142588: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x142598;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x142598: ;
    r14 = DYMsg(v8[0], @selector(identifier));
    r15 = DYMsg(v8[0], @selector(hasUnreadDot));
    r16 = DYMsg(v8[0], @selector(unreadCount));
    r17 = DYMsg(v8[0], @selector(title));
    r18 = DYMsg(v8[0], @selector(subtitle));
    r19 = DYMsg(v8[0], @selector(timeText));
    r20 = DYMsg(r2, @selector(appendFormat:), @"%@:%ld:%@:%@:%@;");
    if ((0 + 1) < r12) goto label_0x142588;
    r21 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b0, 16);
    if (r21) goto label_0x142584;
    if ((r18 + 1) < r12) goto label_0x1424cc;
    r22 = DYMsg(((r14 == 0) ? DYVal(@"" ) : DYVal(r14)), @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r22) goto label_0x1424c8;
    r23 = DYMsg(self, @selector(lastSignature));
    r24 = DYMsg(r2, @selector(isEqualToString:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    if ((r24 & 1)) goto label_0x1427b8;
    r25 = DYMsg(self, @selector(setLastSignature:), r2);
    r26 = DYMsg(self, @selector(setGroups:), ((r14 == 0) ? DYVal(@"" ) : DYVal(r14)));
    r27 = DYMsg(self, @selector(expandedGroupId));
    if (!r27) goto label_0x142780;
    r28 = DYMsg(((r14 == 0) ? DYVal(@"" ) : DYVal(r14)), @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (!r28) goto label_0x142768;

label_0x14270c: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x14271c;
    r29 = DYCallSDK(objc_enumerationMutation, ((r14 == 0) ? DYVal(@"" ) : DYVal(r14)));
    r30 = DYMsg((*DYVal(v8))[0], @selector(groupId));
    r31 = DYMsg(self, @selector(expandedGroupId));
    r32 = DYMsg(r30, @selector(isEqualToString:), r31);
    if ((r32 & 1)) goto label_0x142778;
    if ((0 + 1) < r28) goto label_0x142710;
    r33 = DYMsg(((r14 == 0) ? DYVal(@"" ) : DYVal(r14)), @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x130, 16);
    if (r33) goto label_0x14270c;
    r34 = DYMsg(self, @selector(setExpandedGroupId:), 0);
    goto label_0x14277c;

label_0x14277c: ;

label_0x142780: ;
    r35 = DYMsg(self, @selector(rebuildPapers));
    r36 = DYMsg(self, @selector(onPreferredHeightChanged));
    if (!r36) goto label_0x1427b8;
    r37 = DYMsg(self, @selector(onPreferredHeightChanged));
    (r37[0x10])(r37);
    return;
    if (stack_chk_guard != r37[0x10]) goto label_0x1427d4;
    return;

label_0x1427d4: ;

label_0x14266c: ;
label_0x142690: ;
label_0x142710: ;
label_0x14271c: ;
label_0x142768: ;
label_0x142778: ;
label_0x1427b8: ;
    return;
}

// [0x1427d8..0x142c1c]
- (void)rebuildPapers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x10, local_0x118, local_0x120, local_0x160, local_0x1e0, local_0x260, local_0x50, local_0x78, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v2, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(self, @selector(papers));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x260, 16);
    if (!r3) goto label_0x1428a8;

label_0x142840: ;

label_0x142844: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x142854;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x142854: ;
    r5 = DYMsg(v8[0], @selector(group));
    r6 = DYMsg(r5, @selector(groupId));
    r7 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v8[0], r6);
    if ((0 + 1) < r3) goto label_0x142844;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x260, 16);
    if (r8) goto label_0x142840;
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x118 = /* weak */ self;
    r10 = DYMsg(self, @selector(groups));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1e0, 16);
    if (!r11) goto label_0x142b1c;

label_0x142914: ;

label_0x142918: ;
    if ((*DYVal(v8)) == (*DYVal(v9))) goto label_0x142928;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x142928: ;
    r13 = DYMsg(v8[0], @selector(groupId));
    r14 = DYMsg(r1, @selector(objectForKeyedSubscript:), r13);
    if (r14) goto label_0x142970;
    r15 = DYMsg(DYMsg(objc_getClass("TKKSLetterPaperView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(self, @selector(addSubview:), r15);

label_0x142970: ;
    r17 = DYMsg(v8[0], @selector(groupId));
    r18 = DYMsg(r1, @selector(removeObjectForKey:), r17);
    r19 = DYMsg(r15, @selector(setGroup:), v8[0]);
    r20 = DYMsg(self, @selector(glassMode));
    r21 = DYMsg(r15, @selector(setGlassMode:), r20);
    r22 = DYMsg(v8[0], @selector(groupId));
    r23 = DYMsg(self, @selector(expandedGroupId));
    r24 = DYMsg(r22, @selector(isEqualToString:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    r25 = DYMsg(r15, @selector(setExpanded:), r24);
    r26 = DYMsg(self, @selector(expandedGroupId));
    if (!r26) goto label_0x142a08;
    r27 = DYMsg(r15, @selector(expanded));
    goto label_0x142a0c;

label_0x142a08: ;

label_0x142a0c: ;
    r28 = DYMsg(r15, @selector(setShrunk:), v2);
    r29 = DYMsg(v8[0], @selector(groupId));
    r30 = DYMsg(r15, @selector(setOnTapHeader:), &local_0xa0);
    r31 = DYMsg(r15, @selector(setOnTapItem:), &local_0x78);
    r32 = DYMsg(r15, @selector(setOnLongPressItem:), &local_0x50);
    r33 = DYMsg(r15, @selector(rebuild));
    r34 = DYMsg(r9, @selector(addObject:), r15);
    if ((0 + 1) < r11) goto label_0x142918;
    r35 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1e0, 16);
    if (r35) goto label_0x142914;
    r36 = DYMsg(r1, @selector(allValues));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x160, 16);
    if (!r37) goto label_0x142b7c;

label_0x142b48: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x142b58;
    r38 = DYCallSDK(objc_enumerationMutation, r36);
    r39 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r37) goto label_0x142b4c;
    r40 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x160, 16);
    if (r40) goto label_0x142b48;
    r41 = DYMsg(self, @selector(setPapers:), r9);
    r42 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x142bac;
    return;

label_0x142bac: ;
    goto label_0x142c08;
    goto label_0x142c08;
    goto label_0x142c08;
    goto label_0x142c08;
    goto label_0x142c08;
    goto label_0x142c08;
    goto label_0x142c0c;
    goto label_0x142c08;
    goto label_0x142bf8;
    goto label_0x142bec;
    goto label_0x142c08;

label_0x142bec: ;
    goto label_0x142c0c;

label_0x142c08: ;
    goto label_0x142c18;
    r43 = __Unwind_Resume(&local_0x118);

label_0x1428a8: ;
label_0x142b1c: ;
label_0x142b4c: ;
label_0x142b58: ;
label_0x142b7c: ;
label_0x142bf8: ;
label_0x142c0c: ;
label_0x142c18: ;
    return;
}

// [0x142c1c..0x142e70]
- (void)toggleGroupId:(id)toggleGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x20, local_0x50, local_0x80, local_0xe0;
    DYVal stack_chk_guard, v2, v29, v5, v6, v7, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(selectionChanged));
    r3 = DYMsg(self, @selector(expandedGroupId));
    r4 = DYMsg(r3, @selector(isEqualToString:), toggleGroupId);
    r5 = DYMsg(self, @selector(setExpandedGroupId:), ((r4 != 0) ? DYVal(0 ) : DYVal(toggleGroupId)));
    r6 = DYMsg(self, @selector(papers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x142d8c;

label_0x142cac: ;

label_0x142cb0: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x142cc0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x142cc0: ;
    r9 = DYMsg(v8[0], @selector(group));
    r10 = DYMsg(r9, @selector(groupId));
    r11 = DYMsg(self, @selector(expandedGroupId));
    r12 = DYMsg(r10, @selector(isEqualToString:), ((r11 == 0) ? DYVal(@"" ) : DYVal(r11)));
    r13 = DYMsg(v8[0], @selector(setExpanded:), r12);
    r14 = DYMsg(self, @selector(expandedGroupId));
    if (!r14) goto label_0x142d40;
    r15 = DYMsg(v8[0], @selector(expanded));
    goto label_0x142d44;

label_0x142d40: ;

label_0x142d44: ;
    r16 = DYMsg(v8[0], @selector(setShrunk:), v2);
    r17 = DYMsg(v8[0], @selector(rebuild));
    r18 = DYMsg(v8[0], @selector(expanded));
    if (!r18) goto label_0x142d70;
    if ((0 + 1) < r7) goto label_0x142cb0;
    r19 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r19) goto label_0x142cac;
    goto label_0x142d90;

label_0x142d8c: ;
    r20 = DYMsg(0, @selector(rowsView));
    if (!r20) goto label_0x142de8;
    r21 = DYMsg(r20, @selector(setAlpha:), 0.0);
    r22 = DYCallSDK(CGAffineTransformMakeTranslation, r21);
    r23 = DYCallSDK(CGAffineTransformMakeScale, r22);
    r24 = DYCallSDK(CGAffineTransformConcat, &local_0x80, &local_0x50);
    r25 = DYMsg(r20, @selector(setTransform:), &local_0x80);
    r26 = DYMsg(self, @selector(setNeedsLayout));
    r27 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x20, 0, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x142e6c;
    return;

label_0x142e6c: ;

label_0x142d70: ;
label_0x142d90: ;
label_0x142de8: ;
    return;
}

// [0x142e70..0x142f38]
- (double)preferredHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(papers));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x142f04;
    r3 = DYMsg(self, @selector(papers));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x142f0c;

label_0x142ecc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x142edc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(paperHeight));
    if ((0 + 1) < r4) goto label_0x142ed0;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x142ecc;
    goto label_0x142f10;

label_0x142f04: ;
    goto label_0x142f14;

label_0x142f0c: ;
    if (stack_chk_guard != v8) goto label_0x142f34;
    return d0;

label_0x142f34: ;

label_0x142ed0: ;
label_0x142edc: ;
label_0x142f10: ;
label_0x142f14: ;
    return (double)DYVal();
}

// [0x142f38..0x14304c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v8;
    double d1 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSLetterGroupCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x143020;
    r3 = DYMsg(self, @selector(papers));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r4) goto label_0x14301c;

label_0x142fbc: ;
    if ((*DYVal(v8)) == @selector(instances)) goto label_0x142fcc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(paperHeight));
    r7 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r8 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    if (d13 <= d11) goto label_0x142ff8;
    r9 = DYMsg((*DYVal(v8))[0], @selector(rebuild));

label_0x142ff8: ;
    if ((0 + 1) < r4) goto label_0x142fc0;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r10) goto label_0x142fbc;
    if (stack_chk_guard != v8) goto label_0x143048;
    return;

label_0x143048: ;

label_0x142fc0: ;
label_0x142fcc: ;
label_0x14301c: ;
label_0x143020: ;
    return;
}

// [0x14304c..0x1430e8]
- (void)setGlassMode:(BOOL)glassMode {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (self->_glassMode == glassMode) goto label_0x1430d4;
    self->_glassMode = glassMode;
    r1 = DYMsg(self, @selector(papers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x1430d0;

label_0x14309c: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1430ac;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(setGlassMode:), glassMode);
    r5 = DYMsg((*DYVal(v8))[0], @selector(setNeedsLayout));
    if ((0 + 1) < r2) goto label_0x1430a0;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x14309c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1430e4;
    return;

label_0x1430e4: ;

label_0x1430a0: ;
label_0x1430ac: ;
label_0x1430d0: ;
label_0x1430d4: ;
    return;
}

// [0x1430e8..0x14310c]
- (void)reloadFromConfig {
    DYVal r1;
    r1 = DYMsg(self, @selector(setLastSignature:), 0);
    DYMsg(self, @selector(rebuildPapers));
    return;
}

// [0x14310c..0x143134]
- (BOOL)hasExpandedGroup {
    DYVal r1;
    r1 = DYMsg(self, @selector(expandedGroupId));
    return (r1 != 0);
}

// [0x143134..0x1431e0]
- (void)collapseExpandedGroup {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(expandedGroupId));
    if (!r1) goto label_0x1431cc;
    r2 = DYMsg(self, @selector(setExpandedGroupId:), 0);
    r3 = DYMsg(self, @selector(papers));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x1431c4;

label_0x143184: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x143194;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(setExpanded:), 0);
    r7 = DYMsg((*DYVal(v8))[0], @selector(setShrunk:), 0);
    r8 = DYMsg((*DYVal(v8))[0], @selector(rebuild));
    if ((0 + 1) < r4) goto label_0x143188;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x143184;
    r10 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1431dc;
    return;

label_0x1431dc: ;

label_0x143188: ;
label_0x143194: ;
label_0x1431c4: ;
label_0x1431cc: ;
    return;
}

// [0x1431e0..0x1431ec]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x1431ec..0x1431f8]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x1431f8..0x143204]
- (id /* block */)onLongPressChatItem {
    return self->_onLongPressChatItem;
}

// [0x143204..0x143210]
- (void)setOnLongPressChatItem:(id /* block */)onLongPressChatItem {
    self->_onLongPressChatItem = onLongPressChatItem;
    return;
}

// [0x143210..0x14321c]
- (id /* block */)onPreferredHeightChanged {
    return self->_onPreferredHeightChanged;
}

// [0x14321c..0x143228]
- (void)setOnPreferredHeightChanged:(id /* block */)onPreferredHeightChanged {
    self->_onPreferredHeightChanged = onPreferredHeightChanged;
    return;
}

// [0x143228..0x143234]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x143234..0x143240]
- (id)groups {
    return self->_groups;
}

// [0x143240..0x14326c]
- (void)setGroups:(id)groups {
    self->_groups = groups;
    return;
}

// [0x14326c..0x143278]
- (id)papers {
    return self->_papers;
}

// [0x143278..0x1432a4]
- (void)setPapers:(id)papers {
    self->_papers = papers;
    return;
}

// [0x1432a4..0x1432b0]
- (id)expandedGroupId {
    return self->_expandedGroupId;
}

// [0x1432b0..0x1432bc]
- (void)setExpandedGroupId:(id)expandedGroupId {
    self->_expandedGroupId = expandedGroupId;
    return;
}

// [0x1432bc..0x1432c8]
- (id)lastSignature {
    return self->_lastSignature;
}

// [0x1432c8..0x1432d4]
- (void)setLastSignature:(id)lastSignature {
    self->_lastSignature = lastSignature;
    return;
}


@end
