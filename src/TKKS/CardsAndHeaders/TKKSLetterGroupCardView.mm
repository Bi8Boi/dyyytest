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
    r1 = [(id)arg1 path];
    if (!r1) goto label_0x142164;
    r2 = [(id)arg1 presentationLayer];
    if (!r2) goto label_0x1420d0;
    r3 = [(id)r2 path];
    if (r3) goto label_0x1420d4;

label_0x1420d0: ;

label_0x1420d4: ;
    r4 = [(id)v0 path];
    r5 = [CABasicAnimation animationWithKeyPath:@"path"];
    r6 = [(id)r5 setFromValue:r4];
    r7 = [(id)r5 setToValue:arg2];
    r8 = [arg0[0x20] duration];
    r9 = [(id)r5 setDuration:arg2];
    r10 = [arg0[0x20] timingFunction];
    r11 = [(id)r5 setTimingFunction:r10];
    r12 = [arg0[0x20] fillMode];
    r13 = [(id)r5 setFillMode:r12];
    r14 = [(id)arg1 addAnimation:r5 forKey:@"tkks.pathMorph"];
    r15 = [(id)arg1 setPath:arg2];
    return arg1;

label_0x142164: ;
    return (DYVal)DYVal();
}

// [0x142178..0x14220c] // Refs: UIColor
DYVal hook_or_fn_0x142178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x1421dc;
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x142204;

label_0x1421dc: ;
    r3 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x142204: ;
    return v0;
}

// [0x14220c..0x142250] // GlobalBlock struct @ 0x73e530 | Refs: UIColor
DYVal __global_block_invoke_0x14220c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 userInterfaceStyle];
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    return r2;
}

// [0x143314..0x143390]
DYVal hook_or_fn_0x143314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    if (!arg0[0x20]) goto label_0x143338;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];

label_0x143338: ;
    r3 = [arg0[0x28] onPreferredHeightChanged];
    if (!r3) goto label_0x143368;
    r4 = [arg0[0x28] onPreferredHeightChanged];
    return (r4[0x10])(r4);

label_0x143368: ;
    r5 = [arg0[0x28] layoutIfNeeded];
    r6 = [arg0[0x28] superview];
    r7 = [(id)r6 layoutIfNeeded];
    return r6;
}

// [0x143390..0x1433b4]
DYVal hook_or_fn_0x143390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) toggleGroupId:arg0[0x20]];
    return *(arg0 + 0x28);
}

#pragma mark - @implementation TKKSLetterGroupCardView

@implementation TKKSLetterGroupCardView

// [0x142250..0x1422d8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1422cc;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_groups = NSArray0__struct;
    r4 = [NSMutableArray array];
    r1->_papers = r4;
    r1->_glassMode = 1;

label_0x1422cc: ;
    return r1;
}

// [0x1422d8..0x142450]
- (id)buildGroupsFromChats:(id)buildGroupsFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 buildOrderedMessageGroupsFromChats:buildGroupsFromChats includeAllGroup:0 style:1];
    r3 = [(id)r2 count];
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x14242c;

label_0x142374: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x142384;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r7 = [[TKKSLetterGroup alloc] init];
    r8 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r9 = [(id)r7 setGroupId:r8];
    r10 = [(*v8)[0] objectForKeyedSubscript:@"name"];
    r11 = [(id)r7 setName:r10];
    r12 = [(*v8)[0] objectForKeyedSubscript:@"items"];
    r13 = [(id)r7 setItems:r12];
    r14 = [(*v8)[0] objectForKeyedSubscript:@"unread"];
    r15 = [(id)r14 integerValue];
    r16 = [(id)r7 setUnread:r15];
    r17 = [(id)r4 addObject:r7];
    if ((0 + 1) < r5) goto label_0x142378;
    r18 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x142374;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x14244c;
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
    r1 = [self buildGroupsFromChats:((chats == 0) ? NSArray0__struct : chats)];
    r2 = [NSMutableString string];
    r3 = [(id)r1 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x142690;

label_0x1424c8: ;

label_0x1424cc: ;
    if ((*v8) == v9) goto label_0x1424dc;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x1424dc: ;
    r5 = [v8[0] groupId];
    r6 = [v8[0] name];
    r7 = [v8[0] items];
    r8 = [(id)r7 count];
    r9 = [v8[0] unread];
    r10 = [(id)r2 appendFormat:@"%@:%@:%lu:%ld|"];
    r11 = [v8[0] items];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b0 count:16];
    if (!r12) goto label_0x14266c;

label_0x142584: ;

label_0x142588: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x142598;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x142598: ;
    r14 = [v8[0] identifier];
    r15 = [v8[0] hasUnreadDot];
    r16 = [v8[0] unreadCount];
    r17 = [v8[0] title];
    r18 = [v8[0] subtitle];
    r19 = [v8[0] timeText];
    r20 = [(id)r2 appendFormat:@"%@:%ld:%@:%@:%@;"];
    if ((0 + 1) < r12) goto label_0x142588;
    r21 = [(id)r11 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b0 count:16];
    if (r21) goto label_0x142584;
    if ((r18 + 1) < r12) goto label_0x1424cc;
    r22 = [((r14 == 0) ? @"" : r14) countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r22) goto label_0x1424c8;
    r23 = [self lastSignature];
    r24 = [(id)r2 isEqualToString:((r23 == 0) ? @"" : r23)];
    if ((r24 & 1)) goto label_0x1427b8;
    r25 = [self setLastSignature:r2];
    r26 = [self setGroups:((r14 == 0) ? @"" : r14)];
    r27 = [self expandedGroupId];
    if (!r27) goto label_0x142780;
    r28 = [((r14 == 0) ? @"" : r14) countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (!r28) goto label_0x142768;

label_0x14270c: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x14271c;
    r29 = DY_SDK_CALL(objc_enumerationMutation, ((r14 == 0) ? @"" : r14));
    r30 = [(*v8)[0] groupId];
    r31 = [self expandedGroupId];
    r32 = [(id)r30 isEqualToString:r31];
    if ((r32 & 1)) goto label_0x142778;
    if ((0 + 1) < r28) goto label_0x142710;
    r33 = [((r14 == 0) ? @"" : r14) countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (r33) goto label_0x14270c;
    r34 = [self setExpandedGroupId:0];
    goto label_0x14277c;

label_0x14277c: ;

label_0x142780: ;
    r35 = [self rebuildPapers];
    r36 = [self onPreferredHeightChanged];
    if (!r36) goto label_0x1427b8;
    r37 = [self onPreferredHeightChanged];
    (r37[0x10])(r37);
    return;
    if ((*stack_chk_guard) != r37[0x10]) goto label_0x1427d4;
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
    r1 = [NSMutableDictionary dictionary];
    r2 = [self papers];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x120 objects:&local_0x260 count:16];
    if (!r3) goto label_0x1428a8;

label_0x142840: ;

label_0x142844: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x142854;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x142854: ;
    r5 = [v8[0] group];
    r6 = [(id)r5 groupId];
    r7 = [(id)r1 setObject:v8[0] forKeyedSubscript:r6];
    if ((0 + 1) < r3) goto label_0x142844;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x120 objects:&local_0x260 count:16];
    if (r8) goto label_0x142840;
    r9 = [NSMutableArray array];
    *&local_0x118 = /* weak */ self;
    r10 = [self groups];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0xd0 objects:&local_0x1e0 count:16];
    if (!r11) goto label_0x142b1c;

label_0x142914: ;

label_0x142918: ;
    if ((*v8) == (*v9)) goto label_0x142928;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x142928: ;
    r13 = [v8[0] groupId];
    r14 = [(id)r1 objectForKeyedSubscript:r13];
    if (r14) goto label_0x142970;
    r15 = [[TKKSLetterPaperView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r16 = [self addSubview:r15];

label_0x142970: ;
    r17 = [v8[0] groupId];
    r18 = [(id)r1 removeObjectForKey:r17];
    r19 = [(id)r15 setGroup:v8[0]];
    r20 = [self glassMode];
    r21 = [(id)r15 setGlassMode:r20];
    r22 = [v8[0] groupId];
    r23 = [self expandedGroupId];
    r24 = [(id)r22 isEqualToString:((r23 == 0) ? @"" : r23)];
    r25 = [(id)r15 setExpanded:r24];
    r26 = [self expandedGroupId];
    if (!r26) goto label_0x142a08;
    r27 = [(id)r15 expanded];
    goto label_0x142a0c;

label_0x142a08: ;

label_0x142a0c: ;
    r28 = [(id)r15 setShrunk:v2];
    r29 = [v8[0] groupId];
    r30 = [(id)r15 setOnTapHeader:&local_0xa0];
    r31 = [(id)r15 setOnTapItem:&local_0x78];
    r32 = [(id)r15 setOnLongPressItem:&local_0x50];
    r33 = [(id)r15 rebuild];
    r34 = [(id)r9 addObject:r15];
    if ((0 + 1) < r11) goto label_0x142918;
    r35 = [(id)r10 countByEnumeratingWithState:&local_0xd0 objects:&local_0x1e0 count:16];
    if (r35) goto label_0x142914;
    r36 = [(id)r1 allValues];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x10 objects:&local_0x160 count:16];
    if (!r37) goto label_0x142b7c;

label_0x142b48: ;
    if ((*v8) == (*&local_0xa0)) goto label_0x142b58;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);
    r39 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r37) goto label_0x142b4c;
    r40 = [(id)r36 countByEnumeratingWithState:&local_0x10 objects:&local_0x160 count:16];
    if (r40) goto label_0x142b48;
    r41 = [self setPapers:r9];
    r42 = [self setNeedsLayout];
    if ((*stack_chk_guard) != (*v8)) goto label_0x142bac;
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
    r1 = [[UISelectionFeedbackGenerator alloc] init];
    r2 = [(id)r1 selectionChanged];
    r3 = [self expandedGroupId];
    r4 = [(id)r3 isEqualToString:toggleGroupId];
    r5 = [self setExpandedGroupId:((r4 != 0) ? 0 : toggleGroupId)];
    r6 = [self papers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x142d8c;

label_0x142cac: ;

label_0x142cb0: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x142cc0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x142cc0: ;
    r9 = [v8[0] group];
    r10 = [(id)r9 groupId];
    r11 = [self expandedGroupId];
    r12 = [(id)r10 isEqualToString:((r11 == 0) ? @"" : r11)];
    r13 = [v8[0] setExpanded:r12];
    r14 = [self expandedGroupId];
    if (!r14) goto label_0x142d40;
    r15 = [v8[0] expanded];
    goto label_0x142d44;

label_0x142d40: ;

label_0x142d44: ;
    r16 = [v8[0] setShrunk:v2];
    r17 = [v8[0] rebuild];
    r18 = [v8[0] expanded];
    if (!r18) goto label_0x142d70;
    if ((0 + 1) < r7) goto label_0x142cb0;
    r19 = [(id)r6 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x142cac;
    goto label_0x142d90;

label_0x142d8c: ;
    r20 = [0 rowsView];
    if (!r20) goto label_0x142de8;
    r21 = [(id)r20 setAlpha:0.0];
    r22 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r21);
    r23 = DY_SDK_CALL(CGAffineTransformMakeScale, r22);
    r24 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x80, &local_0x50);
    r25 = [(id)r20 setTransform:&local_0x80];
    r26 = [self setNeedsLayout];
    r27 = [UIView animateWithDuration:6 delay:&local_0x20 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x142e6c;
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
    r1 = [self papers];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x142f04;
    r3 = [self papers];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x142f0c;

label_0x142ecc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x142edc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] paperHeight];
    if ((0 + 1) < r4) goto label_0x142ed0;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x142ecc;
    goto label_0x142f10;

label_0x142f04: ;
    goto label_0x142f14;

label_0x142f0c: ;
    if ((*stack_chk_guard) != v8) goto label_0x142f34;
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 ls 0.0) goto label_0x143020;
    r3 = [self papers];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r4) goto label_0x14301c;

label_0x142fbc: ;
    if ((*v8) == @selector(instances)) goto label_0x142fcc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] paperHeight];
    r7 = [(*v8)[0] bounds];
    r8 = [(*v8)[0] setFrame:CGRectMake(14, d1, d2, d3)];
    if (d13 <= d11) goto label_0x142ff8;
    r9 = [(*v8)[0] rebuild];

label_0x142ff8: ;
    if ((0 + 1) < r4) goto label_0x142fc0;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r10) goto label_0x142fbc;
    if ((*stack_chk_guard) != v8) goto label_0x143048;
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
    r1 = [self papers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x1430d0;

label_0x14309c: ;
    if ((*v8) == (*0)) goto label_0x1430ac;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] setGlassMode:glassMode];
    r5 = [(*v8)[0] setNeedsLayout];
    if ((0 + 1) < r2) goto label_0x1430a0;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x14309c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1430e4;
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
    r1 = [self setLastSignature:0];
    [self rebuildPapers];
    return;
}

// [0x14310c..0x143134]
- (BOOL)hasExpandedGroup {
    DYVal r1;
    r1 = [self expandedGroupId];
    return (r1 != 0);
}

// [0x143134..0x1431e0]
- (void)collapseExpandedGroup {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self expandedGroupId];
    if (!r1) goto label_0x1431cc;
    r2 = [self setExpandedGroupId:0];
    r3 = [self papers];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x1431c4;

label_0x143184: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x143194;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] setExpanded:0];
    r7 = [(*v8)[0] setShrunk:0];
    r8 = [(*v8)[0] rebuild];
    if ((0 + 1) < r4) goto label_0x143188;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x143184;
    r10 = [self setNeedsLayout];
    if ((*stack_chk_guard) != (*v8)) goto label_0x1431dc;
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

// [0x1432d4..0x143314]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
