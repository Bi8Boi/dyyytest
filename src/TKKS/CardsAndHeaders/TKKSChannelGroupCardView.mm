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
    r1 = [arg0[0x20] onPreferredHeightChanged];
    if (!r1) goto label_0x1288a8;
    r2 = [arg0[0x20] onPreferredHeightChanged];
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x1288a8: ;
    r3 = [arg0[0x28] setTransform:&local_0x0];
    r4 = [arg0[0x28] setAlpha:0.0];
    r5 = [arg0[0x20] sheetContentView];
    r6 = [(id)r5 setAlpha:0.0];
    r7 = [arg0[0x20] titleLabel];
    r8 = [(id)r7 setAlpha:1];
    r9 = [arg0[0x20] pillScrollView];
    r10 = [(id)r9 setAlpha:1];
    r11 = [arg0[0x20] pillScrollView];
    r12 = [(id)r11 setTransform:&local_0x0];
    r13 = [arg0[0x20] selectedIndex];
    r14 = [arg0[0x20] applyDeckPose:&local_0x0];
    r15 = [arg0[0x20] superview];
    r16 = [(id)r15 layoutIfNeeded];
    return r15;
}

// [0x128954..0x128a08]
DYVal hook_or_fn_0x128954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    r2 = [arg0[0x28] sheetView];
    if (r2 != arg0[0x20]) goto label_0x128998;
    r3 = [arg0[0x28] setSheetView:0];
    r4 = [arg0[0x28] setSheetContentView:0];

label_0x128998: ;
    r5 = [arg0[0x28] sheetRowViews];
    r6 = [(id)r5 removeAllObjects];
    r7 = [arg0[0x28] setMorphing:0];
    r8 = [arg0[0x28] selectedIndex];
    r9 = [arg0[0x28] applyDeckPose:0];
    r10 = [arg0[0x28] onPreferredHeightChanged];
    if (!r10) goto label_0x128a00;
    r11 = [arg0[0x28] onPreferredHeightChanged];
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
    r1 = [arg0[0x20] onPreferredHeightChanged];
    if (!r1) goto label_0x128a5c;
    r2 = [arg0[0x20] onPreferredHeightChanged];
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x128a5c: ;
    r3 = [arg0[0x28] setTransform:&local_0xd0];
    r4 = [arg0[0x28] setAlpha:1];
    r5 = [arg0[0x28] layer];
    r6 = [(id)r5 setCornerRadius:28];
    r7 = [arg0[0x20] sheetContentView];
    r8 = [(id)r7 setAlpha:1];
    r9 = [arg0[0x20] titleLabel];
    r10 = [(id)r9 setAlpha:0.0];
    r11 = [arg0[0x20] pillScrollView];
    r12 = [(id)r11 setAlpha:0.0];
    r13 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r11, &local_0xd0);
    r14 = [arg0[0x20] pillScrollView];
    r15 = [(id)r14 setTransform:&local_0xd0];
    r16 = [arg0[0x20] cardViews];
    r17 = [(id)r16 allValues];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xd8) count:16];
    if (!r18) goto label_0x128bd8;

label_0x128b54: ;
    if ((*v8) == (*&local_0xa0)) goto label_0x128b64;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x128b64: ;
    r20 = [v8[0] setAlpha:0.0];
    if (!v8[0]) goto label_0x128b80;
    r21 = [v8[0] transform];
    goto label_0x128b8c;

label_0x128b80: ;

label_0x128b8c: ;
    r22 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r23 = DY_SDK_CALL(CGAffineTransformConcat, &local_0xd0, &local_0x0);
    r24 = [v8[0] setTransform:&local_0xd0];
    if ((0 + 1) < r18) goto label_0x128b58;
    r25 = [(id)r17 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xd8) count:16];
    if (r25) goto label_0x128b54;
    r26 = [arg0[0x20] superview];
    r27 = [(id)r26 layoutIfNeeded];
    if ((*stack_chk_guard) != &local_0x30) goto label_0x128c18;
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
    r1 = [arg0[0x20] setMorphing:0];
    r2 = [arg0[0x20] onPreferredHeightChanged];
    if (!r2) goto label_0x128c68;
    r3 = [arg0[0x20] onPreferredHeightChanged];
    return (r3[0x10])(r3, arg1, 0, arg3);
    return r3;

label_0x128c68: ;
    return v0;
}

// [0x128c70..0x128c94]
DYVal hook_or_fn_0x128c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x128c94..0x128cb8]
DYVal hook_or_fn_0x128c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] fractionalSelection];
    return [arg0[0x20] applyDeckPose:arg2];
}

// [0x128cb8..0x128d04]
DYVal hook_or_fn_0x128cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (!arg0[0x20]) goto label_0x128ce0;
    r1 = [arg0[0x20] transform];
    goto label_0x128ce8;

label_0x128ce0: ;

label_0x128ce8: ;
    r2 = DY_SDK_CALL(CGAffineTransformScale, &local_0x0);
    r3 = [0 setTransform:&local_0x0];
    return r3;
}

// [0x128d04..0x128d20]
DYVal hook_or_fn_0x128d04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x128d20..0x128d50]
DYVal hook_or_fn_0x128d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x128d50..0x128de4] // Refs: UIColor
DYVal hook_or_fn_0x128d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [UIColor colorWithDynamicProvider:&local_0x0];
    return r1;
}

#pragma mark - @implementation TKKSChannelGroupCardView

@implementation TKKSChannelGroupCardView

// [0x1242dc..0x1243d8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1243cc;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_groups = NSArray0__struct;
    r1->_glassMode = 1;
    r4 = [NSMutableArray array];
    r1->_pillViews = r4;
    r5 = [NSMutableDictionary dictionary];
    r1->_cardViews = r5;
    r6 = [NSMutableArray array];
    r1->_sheetRowViews = r6;
    r7 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(deckPanned:)];
    r1->_deckPan = r7;
    r8 = [r1->_deckPan setDelegate:r1];
    r9 = [r1->_deckPan setCancelsTouchesInView:1];
    r10 = [(id)r1 addGestureRecognizer:r1->_deckPan];
    r1->_deckSnapTarget = -1;
    r1->_lastHapticIndex = -1;

label_0x1243cc: ;
    return r1;
}

// [0x1243d8..0x124418]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_deckDisplayLink invalidate];
    r2 = [super dealloc];
    return;
}

// [0x124418..0x124590]
- (id)buildGroupsFromChats:(id)buildGroupsFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 buildOrderedMessageGroupsFromChats:buildGroupsFromChats includeAllGroup:0 style:2];
    r3 = [(id)r2 count];
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x12456c;

label_0x1244b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1244c4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r7 = [[TKKSChannelGroup alloc] init];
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
    if ((0 + 1) < r5) goto label_0x1244b8;
    r18 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x1244b4;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x12458c;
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
    r1 = [TKKSConfig shared];
    r2 = [self buildGroupsFromChats:((chats == 0) ? NSArray0__struct : chats)];
    r3 = [(id)r1 channelCustomTitle];
    r4 = [(id)r1 channelPillGlassStyle];
    r5 = [(id)r1 channelPillFrostBlur];
    r6 = [(id)r1 channelPillFrostTone];
    r7 = [(id)r1 channelCardGlassStyle];
    r8 = [(id)r1 channelCardFrostBlur];
    r9 = [(id)r1 channelCardFrostTone];
    r10 = [NSMutableString stringWithFormat:@"T:%@|P:%ld:%ld:%ld|C:%ld:%ld:%ld|"];
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xf0) count:16];
    if (!r11) goto label_0x124884;

label_0x1246ac: ;
    if ((*v8) == v9) goto label_0x1246c0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x1246c0: ;
    r13 = [v8[0] groupId];
    r14 = [v8[0] name];
    r15 = [v8[0] items];
    r16 = [(id)r15 count];
    r17 = [v8[0] unread];
    r18 = [(id)r10 appendFormat:@"%@:%@:%lu:%ld|"];
    r19 = [v8[0] items];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0xd0 objects:&local_0x1d0 count:16];
    if (!r20) goto label_0x12485c;

label_0x12476c: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x124784;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x124784: ;
    r22 = [v8[0] identifier];
    r23 = [v8[0] hasUnreadDot];
    r24 = [v8[0] unreadCount];
    r25 = [v8[0] title];
    r26 = [v8[0] subtitle];
    r27 = [v8[0] timeText];
    r28 = [(id)r10 appendFormat:@"%@:%ld:%@:%@:%@;"];
    if ((0 + 1) < r20) goto label_0x124770;
    r29 = [(id)r19 countByEnumeratingWithState:&local_0xd0 objects:&local_0x1d0 count:16];
    if (r29) goto label_0x12476c;
    if ((r22 + 1) < r20) goto label_0x1246b0;
    r30 = [@"" countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xf0) count:16];
    if (r30) goto label_0x1246ac;
    r31 = [self lastSignature];
    r32 = [(id)r10 isEqualToString:((r31 == 0) ? @"" : r31)];
    if ((r32 & 1)) goto label_0x1249c8;
    r33 = [self setLastSignature:r10];
    r34 = [self setGroups:@""];
    r35 = [@"" countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (!r35) goto label_0x12494c;

label_0x1248e4: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x1248f4;
    r36 = DY_SDK_CALL(objc_enumerationMutation, @"");
    r37 = [(*v8)[0] groupId];
    r38 = [self selectedGroupId];
    r39 = [(id)r37 isEqualToString:((r38 == 0) ? @"" : r38)];
    if ((r39 & 1)) goto label_0x12498c;
    if ((0 + 1) < r35) goto label_0x1248e8;
    r40 = [@"" countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (r40) goto label_0x1248e4;
    r41 = [@"" firstObject];
    r42 = [(id)r41 groupId];
    r43 = [self setSelectedGroupId:r42];
    r44 = [self setExpanded:0];
    goto label_0x124990;

label_0x124990: ;
    r45 = [self rebuild];
    r46 = [self onPreferredHeightChanged];
    if (!r46) goto label_0x1249c8;
    r47 = [self onPreferredHeightChanged];
    (r47[0x10])(r47);
    return;
    if ((*stack_chk_guard) != r47[0x10]) goto label_0x1249ec;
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
    r1 = [self groups];
    r2 = [(id)r1 count];
    r3 = [self groups];
    if (0 >= r2) goto label_0x124aa0;
    r4 = [(id)r3 objectAtIndexedSubscript:0];
    r5 = [(id)r4 groupId];
    r6 = [self selectedGroupId];
    r7 = [(id)r5 isEqualToString:((r6 == 0) ? @"" : r6)];
    if ((r7 & 1)) goto label_0x124ab0;
    goto label_0x124a14;

label_0x124aa0: ;
    r8 = [(id)v0 count];

label_0x124ab0: ;
    return ((r8 != 0) ? 0 : 0);
}

// [0x124abc..0x124b14]
- (double)preferredHeight {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x124b08;
    r3 = [self expanded];
    goto label_0x124b0c;

label_0x124b08: ;

label_0x124b0c: ;
    return d0;
}

// [0x124b14..0x124b64]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d2 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 <= 0.0) goto label_0x124b5c;
    r3 = [self lastBuiltWidth];
    if (d0 <= 0.5) goto label_0x124b5c;
    r4 = [self rebuild];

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
    [(id)v0 rebuild];
    return;
}

// [0x124b84..0x124ba8]
- (void)reloadFromConfig {
    DYVal r1;
    r1 = [self setLastSignature:0];
    [self rebuild];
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
    r1 = [self stopDeckPhysics];
    r2 = [self expandedScrollView];
    if (!r2) goto label_0x124c00;
    r3 = [self expandedScrollView];
    r4 = [(id)r3 contentOffset];
    r5 = [self setSavedExpandedOffsetY:v2];
    r6 = [self expanded];
    if ((r6 & 1)) goto label_0x124c10;
    r7 = [self setSavedExpandedOffsetY:v2];
    r8 = [self subviews];
    r9 = [(id)r8 copy];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x124c60;

label_0x124c34: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x124c44;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r10) goto label_0x124c38;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x124c34;
    r14 = [self pillViews];
    r15 = [(id)r14 removeAllObjects];
    r16 = [self cardViews];
    r17 = [(id)r16 removeAllObjects];
    r18 = [self sheetRowViews];
    r19 = [(id)r18 removeAllObjects];
    r20 = [self setSheetView:0];
    r21 = [self setSheetContentView:0];
    r22 = [self setMorphing:0];
    r23 = [self bounds];
    if (d2 <= 0.0) goto label_0x124cdc;
    r24 = [self bounds];
    goto label_0x124ce4;

label_0x124cdc: ;
    r25 = [self setLastBuiltWidth:v2];
    r26 = [self groups];
    r27 = [(id)r26 count];
    if (!r27) goto label_0x124d7c;
    r28 = [self buildCollapsedWidth:v2];
    r29 = [self selectedIndex];
    r30 = [self setFractionalSelection:v2];
    r31 = [self fractionalSelection];
    r32 = [self applyDeckPose:v2];
    r33 = [self expanded];
    if (!r33) goto label_0x124d7c;
    r34 = [self setDeckChromeHidden:1];
    r35 = [self expandedSheetFrame:1];
    r36 = [self buildSheetWidth:1 initialFrame:v3 contentAlpha:v4];
    r37 = [self addSubview:r36];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x124d8c;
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
    r1 = [self preferredHeight];
    return CGRectMake(10, 4, d2, (expandedSheetFrame + -8));
}

// [0x124dc8..0x124f14]
- (void)setDeckChromeHidden:(BOOL)deckChromeHidden {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = [self titleLabel];
    r2 = [(id)r1 setAlpha:1];
    r3 = [self pillScrollView];
    r4 = [(id)r3 setAlpha:1];
    r5 = [self pillViews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r6) goto label_0x124e78;

label_0x124e4c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x124e5c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] setAlpha:d0];
    if ((0 + 1) < r6) goto label_0x124e50;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r9) goto label_0x124e4c;
    r10 = [self cardViews];
    r11 = [(id)r10 allValues];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r12) goto label_0x124edc;

label_0x124eac: ;
    if ((*v8) == (*(*v8))) goto label_0x124ebc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x124ebc: ;
    if (!deckChromeHidden) goto label_0x124ec8;
    r14 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r12) goto label_0x124eb0;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r15) goto label_0x124eac;
    if ((deckChromeHidden & 1)) goto label_0x124eec;
    r16 = [self fractionalSelection];
    r17 = [self applyDeckPose:&local_0x0];
    if ((*stack_chk_guard) != v8) goto label_0x124f10;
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
    r1 = [TKKSConfig shared];
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x129338];
    r3 = [UIColor colorWithDynamicProvider:__global_block_0x1292ec];
    r4 = [(id)r1 channelPillGlassStyle];
    r5 = [(id)r1 channelCardGlassStyle];
    r6 = [(id)r1 channelCustomTitle];
    r7 = [(id)r6 length];
    r8 = hook_or_fn_0x129064(((r7 == 0) ? @"My Channel" : r6), r2, __global_block_0x1292ec);
    r9 = [(id)r8 setFrame:CGRectMake(16, 6, d2, 26)];
    r10 = [self addSubview:r8];
    r11 = [self setTitleLabel:r8];
    r12 = [[UIScrollView alloc] initWithFrame:CGRectMake(12, 44, 56, 282)];
    r13 = [(id)r12 setShowsVerticalScrollIndicator:0];
    r14 = [(id)r12 setShowsHorizontalScrollIndicator:0];
    r15 = [(id)r12 setAlwaysBounceVertical:1];
    r16 = [(id)r12 setClipsToBounds:1];
    r17 = [self addSubview:r12];
    r18 = [self setPillScrollView:r12];

label_0x1250a8: ;
    r19 = [self groups];
    r20 = [(id)r19 count];
    if (0 >= r20) goto label_0x125430;
    r21 = [self groups];
    r22 = [(id)r21 objectAtIndexedSubscript:0];
    r23 = [(id)r22 name];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x12511c;
    r25 = [(id)r22 name];
    goto label_0x125124;

label_0x12511c: ;
    r26 = [NSMutableString string];
    r27 = [@"分组" length];
    r28 = [@"分组" enumerateSubstringsInRange:0 options:r27 usingBlock:2];
    r29 = [[UIView alloc] initWithFrame:CGRectMake(2, 48, 46, d3)];
    r30 = [(id)r29 layer];
    r31 = [(id)r30 setCornerRadius:23];
    r32 = [UIColor clearColor];
    r33 = [(id)r29 setBackgroundColor:r32];
    r34 = [(id)r1 channelPillFrostBlur];
    r35 = [(id)r1 channelPillFrostTone];
    r36 = hook_or_fn_0x128de4((r4 + 1), r35, r32, r27);
    r37 = [(id)r29 bounds];
    r38 = [(id)r36 setFrame:CGRectMake(23, 48, 46, d3)];
    r39 = [(id)r36 setTag:100];
    r40 = [(id)r29 addSubview:r36];
    r41 = hook_or_fn_0x129064(r26, r3, r36, r27);
    r42 = [(id)r41 setTag:101];
    r43 = [(id)r41 setNumberOfLines:0];
    r44 = [(id)r41 setLineBreakMode:2];
    r45 = [(id)r41 setTextAlignment:1];
    r46 = [(id)r41 setFrame:CGRectMake(2, 6, 42, (2.22507e-308 + 4))];
    r47 = [(id)r29 addSubview:r41];
    r48 = [[UIView alloc] initWithFrame:CGRectMake(-11, (d14 + -11), 5, 5)];
    r49 = [(id)r48 setTag:102];
    r50 = [(id)r48 layer];
    r51 = [(id)r50 setCornerRadius:2.5];
    r52 = [(id)r48 setBackgroundColor:r2];
    r53 = [(id)r48 setAlpha:0.0];
    r54 = [(id)r29 addSubview:r48];
    r55 = [(id)r22 unread];
    if (r55 < 1) goto label_0x12536c;
    r56 = [(id)r22 unread];
    r57 = hook_or_fn_0x1291b8(r56, r3, r48, r27);
    r58 = [(id)r57 sizeThatFits:r48];
    r59 = [(id)r57 setFrame:CGRectMake(((46 - 5) + 5), -3, 5, 16)];
    r60 = [(id)r29 addSubview:r57];

label_0x12536c: ;
    r61 = [UIButton buttonWithType:0];
    r62 = [(id)r29 bounds];
    r63 = [(id)r61 setFrame:CGRectMake(d0, d1, d2, d3)];
    r64 = [(id)r61 setTag:0];
    r65 = [(id)r61 addTarget:self action:v3 forControlEvents:1];
    r66 = [(id)r61 addTarget:self action:v3 forControlEvents:448];
    r67 = [(id)r61 addTarget:self action:@selector(pillTapped:) forControlEvents:64];
    r68 = [(id)r29 addSubview:r61];
    r69 = [(id)r12 addSubview:r29];
    r70 = [self pillViews];
    r71 = [(id)r70 addObject:r29];
    r72 = __Block_object_dispose(&local_0xa8, 8, r29, @selector(pillTapped:));
    goto label_0x1250a8;

label_0x125430: ;
    r73 = [(id)r12 setContentSize:v2];
    r74 = [self setFrontCardFrame:v2];

label_0x1254d8: ;
    r75 = [self groups];
    r76 = [(id)r75 count];
    if (0 >= r76) goto label_0x1257c0;
    r77 = [self groups];
    r78 = [(id)r77 objectAtIndexedSubscript:0];
    r79 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r80 = [(id)r79 layer];
    r81 = [(id)r80 setCornerRadius:26];
    r82 = [(id)r79 layer];
    r83 = [(id)r82 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!r5) goto label_0x1255d8;
    r84 = [UIColor clearColor];
    r85 = [(id)r79 setBackgroundColor:r84];
    r86 = [(id)r1 channelCardFrostBlur];
    r87 = [(id)r1 channelCardFrostTone];
    r88 = hook_or_fn_0x128de4(r5, r87, r84);
    r89 = [(id)r79 bounds];
    r90 = [(id)r88 setFrame:CGRectMake(26, d1, d2, d3)];
    r91 = [(id)r79 addSubview:r88];
    goto label_0x1255fc;

label_0x1255d8: ;
    r92 = [self glassMode];
    r93 = hook_or_fn_0x128d50(0, r92);
    r94 = [(id)r79 setBackgroundColor:r93];
    r95 = [UIColor blackColor];
    r96 = [(id)r95 CGColor];
    r97 = [(id)r79 layer];
    r98 = [(id)r97 setShadowColor:r96];
    r99 = [(id)r79 layer];
    r100 = [(id)r99 setShadowOpacity:r96];
    r101 = [(id)r79 layer];
    r102 = [(id)r101 setShadowRadius:r96];
    r103 = [(id)r79 layer];
    r104 = [(id)r103 setShadowOffset:r96];
    r105 = [(id)r79 bounds];
    r106 = [UIBezierPath bezierPathWithRoundedRect:r96 cornerRadius:v3];
    r107 = [(id)r106 CGPath];
    r108 = [(id)r79 layer];
    r109 = [(id)r108 setShadowPath:r107];
    r110 = [self fillCard:r79 group:r78 width:1 front:v5];
    r111 = [UIButton buttonWithType:0];
    r112 = [(id)r79 bounds];
    r113 = [(id)r111 setFrame:CGRectMake(0.0, 5, d2, d3)];
    r114 = [(id)r111 setTag:0];
    r115 = [(id)r111 addTarget:self action:r4 forControlEvents:1];
    r116 = [(id)r111 addTarget:self action:r4 forControlEvents:448];
    r117 = [(id)r111 addTarget:self action:@selector(cardTapped:) forControlEvents:64];
    r118 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(frontCardLongPressed:)];
    r119 = [(id)r118 setMinimumPressDuration:self];
    r120 = [(id)r118 setCancelsTouchesInView:1];
    r121 = [(id)r111 addGestureRecognizer:r118];
    r122 = [(id)r79 addSubview:r111];
    r123 = [self addSubview:r79];
    r124 = [self cardViews];
    r125 = [NSNumber numberWithUnsignedInteger:0];
    r126 = [(id)r124 setObject:r79 forKeyedSubscript:r125];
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
    r1 = [self setFractionalSelection:applyDeckPose];
    r2 = [self groups];
    r3 = [(id)r2 count];
    r4 = [self cardViews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x180 objects:&local_0x1c0 count:16];
    if (!r5) goto label_0x125aa8;

label_0x1258e0: ;

label_0x1258e4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1258f4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x1258f4: ;
    r7 = [v8[0] integerValue];
    r8 = [self cardViews];
    r9 = [(id)r8 objectForKeyedSubscript:v8[0]];
    if (v8 > 1) goto label_0x12599c;

label_0x12599c: ;
    r10 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r11 = DY_SDK_CALL(CGAffineTransformMakeRotation, r10);
    r12 = DY_SDK_CALL(CGAffineTransformConcat, &local_0xc0, &local_0xf0);
    r13 = DY_SDK_CALL(CGAffineTransformMakeScale, r12, &local_0xf0);
    r14 = DY_SDK_CALL(CGAffineTransformConcat, &local_0xc0, &local_0xf0);
    r15 = [(id)r9 setTransform:&local_0x120];
    r16 = [(id)r9 setAlpha:0.0];
    r17 = [(id)r9 layer];
    r18 = [(id)r17 setShadowOpacity:&local_0x120];
    r19 = [(id)r9 layer];
    r20 = [(id)r19 setZPosition:&local_0x120];
    r21 = [(id)r9 setUserInteractionEnabled:(d14 > d15)];
    r22 = [(id)r9 viewWithTag:201];
    r23 = [(id)r22 setAlpha:10];
    if ((0 + 1) < r5) goto label_0x1258e4;
    r24 = [(id)r4 countByEnumeratingWithState:&local_0x180 objects:&local_0x1c0 count:16];
    if (r24) goto label_0x1258e0;
    r25 = [UIColor colorWithDynamicProvider:__global_block_0x129338];
    r26 = [UIColor colorWithDynamicProvider:__global_block_0x1292ec];

label_0x125b44: ;
    r27 = [self pillViews];
    r28 = [(id)r27 count];
    if (0 >= r28) goto label_0x125d1c;
    r29 = [self pillViews];
    r30 = [(id)r29 objectAtIndexedSubscript:0];
    r31 = [(id)r30 setAlpha:1];
    r32 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r31, 0);
    r33 = DY_SDK_CALL(CGAffineTransformMakeScale, r32, 0);
    r34 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x150, &local_0x120, 0);
    r35 = [(id)r30 setTransform:&local_0x150];
    r36 = [(id)r30 viewWithTag:100];
    if (!r36) goto label_0x125c6c;
    r37 = [(id)r36 layer];
    r38 = [(id)r37 setBorderWidth:(d15 * 3)];
    r39 = [(id)r25 colorWithAlphaComponent:100];
    r40 = [(id)r39 CGColor];
    r41 = [(id)r36 layer];
    r42 = [(id)r41 setBorderColor:r40];

label_0x125c6c: ;
    r43 = [(id)r30 viewWithTag:101];
    r44 = [UIFont systemFontOfSize:101 weight:v3];
    r45 = [(id)r43 setFont:r44];
    r46 = [(id)r43 setTextColor:(((*stack_chk_guard) == 0) ? r25 : r26)];
    r47 = [(id)r30 viewWithTag:102];
    r48 = [(id)r47 setAlpha:-2];
    r49 = DY_SDK_CALL(CGAffineTransformMakeScale, r48, 102);
    r50 = [(id)r47 setTransform:&local_0x150];
    goto label_0x125b44;

label_0x125d1c: ;
    r51 = [(id)v0 pillScrollView];
    if (!r51) goto label_0x125e24;
    if ((((*stack_chk_guard) >> 63) & 1)) goto label_0x125e24;
    r52 = [self pillViews];
    r53 = [(id)r52 count];
    if ((*stack_chk_guard) >= r53) goto label_0x125e28;
    r54 = [self pillViews];
    r55 = [(id)r54 objectAtIndexedSubscript:(*stack_chk_guard)];
    r56 = [self pillScrollView];
    r57 = [(id)r56 contentOffset];
    r58 = [self pillScrollView];
    r59 = [(id)r58 bounds];
    r60 = [self pillScrollView];
    r61 = [(id)r60 bounds];
    r62 = [(id)r55 frame];
    r63 = DY_SDK_CALL(CGRectInset, r62, (*stack_chk_guard));
    r64 = DY_SDK_CALL(CGRectContainsRect, r63, (*stack_chk_guard));
    if ((r64 & 1)) goto label_0x125e24;
    r65 = [self pillScrollView];
    r66 = [(id)r55 frame];
    r67 = DY_SDK_CALL(CGRectInset, r66, (*stack_chk_guard));
    r68 = [(id)r65 scrollRectToVisible:1 animated:v3];
    if ((*stack_chk_guard) != v8) goto label_0x125e44;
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
    r1 = [UIColor colorWithDynamicProvider:__global_block_0x129338];
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x1292ec];
    r3 = [group items];
    r4 = [(id)r3 firstObject];
    if (!r4) goto label_0x12608c;
    r5 = hook_or_fn_0x1290d4(r4, __global_block_0x1292ec, group);
    r6 = [(id)r5 setFrame:CGRectMake(16, 14, width, front)];
    r7 = [fillCard addSubview:r5];
    r8 = [(id)r4 title];
    r9 = hook_or_fn_0x129064(((r8 == 0) ? @"" : r8), r1, r5, group);
    r10 = [(id)r9 setFrame:CGRectMake(((d8 + -72) + -54), 16, width, 22)];
    r11 = [fillCard addSubview:r9];
    r12 = [(id)r4 subtitle];
    r13 = hook_or_fn_0x129064(((r12 == 0) ? @"" : r12), r2, r9, group);
    r14 = [(id)r13 setFrame:CGRectMake(13, 40, width, 18)];
    r15 = [fillCard addSubview:r13];
    r16 = [(id)r4 timeText];
    r17 = hook_or_fn_0x129064(((r16 == 0) ? @"" : r16), r2, r13, group);
    r18 = [(id)r17 setTextAlignment:2];
    r19 = [(id)r17 setFrame:CGRectMake(((d8 + -14) + -54), 20, 54, 16)];
    r20 = [fillCard addSubview:r17];
    r21 = [(id)r4 hasUnreadDot];
    r22 = [(id)r4 unreadCount];
    if (!((r16 > 0) ? r22 : r21)) goto label_0x12607c;
    r23 = hook_or_fn_0x1291b8(((r16 > 0) ? r22 : r21), r2, r17, group);
    r24 = [(id)r23 sizeThatFits:r17];
    r25 = [(id)r23 setFrame:CGRectMake(((d8 + -14) - 54), 8, 54, 16)];
    r26 = [fillCard addSubview:r23];

label_0x12608c: ;
    r27 = [group items];
    r28 = [(id)r27 count];

label_0x1260cc: ;
    r29 = [group items];
    if (((r28 < 8) ? r28 : 8) == 0) goto label_0x12618c;
    r30 = [(id)r29 objectAtIndexedSubscript:0];
    r31 = hook_or_fn_0x1290d4(r30, 0);
    r32 = [(id)r31 setFrame:CGRectMake(30, d1, 30, 30)];
    r33 = [(id)r31 layer];
    r34 = [(id)r33 setBorderWidth:1.5];
    r35 = [UIColor colorWithWhite:0 alpha:v3];
    r36 = [(id)r35 CGColor];
    r37 = [(id)r31 layer];
    r38 = [(id)r37 setBorderColor:r36];
    r39 = [fillCard addSubview:r31];
    goto label_0x1260cc;

label_0x12618c: ;
    r40 = [(id)v0 count];
    if (r40 ls ((r28 < 8) ? r28 : 8)) goto label_0x1262b8;
    r41 = [group items];
    r42 = [(id)r41 count];
    r43 = [NSString stringWithFormat:@"+%lu"];
    r44 = [UIColor whiteColor];
    r45 = hook_or_fn_0x129064(r43, r44, @"+%lu");
    r46 = [(id)r45 setTextAlignment:1];
    r47 = [(id)r45 sizeThatFits:1];
    r48 = [(id)r45 setFrame:CGRectMake((16 + 4), 77, d2, 24)];
    r49 = [UIColor colorWithWhite:1 alpha:v3];
    r50 = [(id)r45 setBackgroundColor:r49];
    r51 = [(id)r45 setClipsToBounds:1];
    r52 = [(id)r45 layer];
    r53 = [(id)r52 setCornerRadius:12];
    r54 = [fillCard addSubview:r45];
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
    r1 = [UIColor colorWithDynamicProvider:__global_block_0x129338];
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x1292ec];
    r3 = [self selectedIndex];
    r4 = [self groups];
    r5 = [(id)r4 objectAtIndexedSubscript:r3];
    r6 = [self expandedSheetFrame:r3];
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 channelCardGlassStyle];
    r9 = [[UIView alloc] initWithFrame:CGRectMake(buildSheetWidth, initialFrame, contentAlpha, d3)];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setCornerRadius:26];
    r12 = [(id)r9 layer];
    r13 = [(id)r12 setCornerCurve:(*kCACornerCurveContinuous)];
    r14 = [(id)r9 setClipsToBounds:1];
    if (!r8) goto label_0x126464;
    r15 = [UIColor clearColor];
    r16 = [(id)r9 setBackgroundColor:r15];
    r17 = [TKKSConfig shared];
    r18 = [(id)r17 channelCardFrostBlur];
    r19 = [(id)r17 channelCardFrostTone];
    r20 = hook_or_fn_0x128de4(r8, r19, r15, initialFrame);
    r21 = [(id)r9 bounds];
    r22 = [(id)r20 setFrame:CGRectMake(26, initialFrame, contentAlpha, d3)];
    r23 = [(id)r9 addSubview:r20];
    goto label_0x126484;

label_0x126464: ;
    r24 = [self glassMode];
    r25 = hook_or_fn_0x128d50(r17, r24);
    r26 = [(id)r9 setBackgroundColor:r25];
    r27 = [UIColor blackColor];
    r28 = [(id)r27 CGColor];
    r29 = [(id)r9 layer];
    r30 = [(id)r29 setShadowColor:r28];
    r31 = [(id)r9 layer];
    r32 = [(id)r31 setShadowOpacity:r28];
    r33 = [(id)r9 layer];
    r34 = [(id)r33 setShadowRadius:r28];
    r35 = [(id)r9 layer];
    r36 = [(id)r35 setShadowOffset:r28];
    r37 = [(id)r9 layer];
    r38 = [(id)r37 setZPosition:r28];
    r39 = [self setSheetView:r9];
    r40 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r41 = [(id)r40 setAlpha:0.0];
    r42 = [(id)r40 setAutoresizingMask:18];
    r43 = [(id)r9 addSubview:r40];
    r44 = [self setSheetContentView:r40];
    r45 = [(id)r5 name];
    r46 = [(id)r5 items];
    r47 = [(id)r46 count];
    r48 = [NSString stringWithFormat:@"%@ · %lu 个会话"];
    r49 = hook_or_fn_0x129064(r48, r1, @"%@ · %lu 个会话");
    r50 = [(id)r49 setTextAlignment:1];
    r51 = [(id)r49 setFrame:CGRectMake(44, 14, (d9 + -88), 22)];
    r52 = [(id)r40 addSubview:r49];
    r53 = [UIButton buttonWithType:0];
    r54 = [(id)r53 setFrame:CGRectMake((d9 + -48), 8, 36, 22)];
    r55 = [(id)r53 setTitle:@"✕" forState:0];
    r56 = [(id)r53 setTitleColor:r1 forState:0];
    r57 = [UIFont systemFontOfSize:r1 weight:0];
    r58 = [(id)r53 titleLabel];
    r59 = [(id)r58 setFont:r57];
    r60 = [(id)r53 addTarget:self action:@selector(closeTapped) forControlEvents:64];
    r61 = [(id)r40 addSubview:r53];
    r62 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, 48, 36, (d10 + -48))];
    r63 = [(id)r62 setShowsVerticalScrollIndicator:1];
    r64 = [(id)r62 setAlwaysBounceVertical:1];
    r65 = [(id)r62 setAutoresizingMask:18];
    r66 = [(id)r40 addSubview:r62];
    r67 = [self setExpandedScrollView:r62];
    r68 = [self sheetRowViews];
    r69 = [(id)r68 removeAllObjects];

label_0x126794: ;
    r70 = [(id)r5 items];
    r71 = [(id)r70 count];
    r72 = [(id)r5 items];
    if (0 >= r71) goto label_0x126a90;
    r73 = [(id)r72 objectAtIndexedSubscript:0];
    r74 = [[UIView alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r75 = hook_or_fn_0x1290d4(r73, 0);
    r76 = [(id)r75 setFrame:CGRectMake(16, 8, d2, d3)];
    r77 = [(id)r74 addSubview:r75];
    r78 = [(id)r73 title];
    r79 = hook_or_fn_0x129064(((r78 == 0) ? @"" : r78), r1, r75);
    r80 = [(id)r79 setFrame:CGRectMake(15.5, 10, d2, 21)];
    r81 = [(id)r74 addSubview:r79];
    r82 = [(id)r73 subtitle];
    r83 = hook_or_fn_0x129064(((r82 == 0) ? @"" : r82), r2, r79);
    r84 = [(id)r83 setFrame:CGRectMake(12.5, 10, d2, 17)];
    r85 = [(id)r74 addSubview:r83];
    r86 = [(id)r73 timeText];
    r87 = hook_or_fn_0x129064(((r86 == 0) ? @"" : r86), r2, r83);
    r88 = [(id)r87 setTextAlignment:2];
    r89 = [(id)r87 setFrame:CGRectMake(11, 11, d2, 16)];
    r90 = [(id)r74 addSubview:r87];
    r91 = [(id)r73 hasUnreadDot];
    r92 = [(id)r73 unreadCount];
    if (!((r86 > 0) ? r92 : r91)) goto label_0x12698c;
    r93 = hook_or_fn_0x1291b8(((r86 > 0) ? r92 : r91), r2, r87);
    r94 = [(id)r93 sizeThatFits:r87];
    r95 = [(id)r93 setFrame:CGRectMake(((44 + 8) - d2), 16, d2, 16)];
    r96 = [(id)r74 addSubview:r93];

label_0x12698c: ;
    if (!0) goto label_0x1269e4;
    r97 = [[UIView alloc] initWithFrame:CGRectMake(d0, 0.0, d2, 0.5)];
    r98 = [UIColor labelColor];
    r99 = [(id)r98 colorWithAlphaComponent:v2];
    r100 = [(id)r97 setBackgroundColor:r99];
    r101 = [(id)r74 addSubview:r97];
    r102 = [UIButton buttonWithType:0];
    r103 = [(id)r74 bounds];
    r104 = [(id)r102 setFrame:CGRectMake(d0, 0.0, d2, 0.5)];
    r105 = [(id)r102 setTag:0];
    r106 = [(id)r102 addTarget:self action:v3 forControlEvents:64];
    r107 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:v3];
    r108 = [(id)r107 setMinimumPressDuration:self];
    r109 = [(id)r107 setCancelsTouchesInView:1];
    r110 = [(id)r102 addGestureRecognizer:r107];
    r111 = [(id)r74 addSubview:r102];
    r112 = [(id)r62 addSubview:r74];
    r113 = [self sheetRowViews];
    r114 = [(id)r113 addObject:r74];
    goto label_0x126794;

label_0x126a90: ;
    r115 = [(id)v0 count];
    r116 = [(id)r62 setContentSize:v2];
    r117 = [(id)r62 contentSize];
    r118 = [(id)r62 bounds];
    r119 = [self savedExpandedOffsetY];
    r120 = [(id)r62 setContentOffset:v2];
    return r9;

label_0x126484: ;
label_0x1269e4: ;
    return (id)DYVal();
}

// [0x126b2c..0x126b98]
- (NSInteger)nearestIndexForFraction:(double)nearestIndexForFraction {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x126b8c;
    r3 = [self groups];
    r4 = [(id)r3 count];
    goto label_0x126b90;

label_0x126b8c: ;

label_0x126b90: ;
    return v0;
}

// [0x126b98..0x126ce8]
- (void)syncSelectionForFraction:(double)syncSelectionForFraction haptic:(BOOL)haptic {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = [self nearestIndexForFraction:syncSelectionForFraction];
    if (((r1 >> 63) & 1)) goto label_0x126c78;
    r2 = [self groups];
    r3 = [(id)r2 objectAtIndexedSubscript:r1];
    r4 = [(id)r3 groupId];
    r5 = [self selectedGroupId];
    r6 = [(id)r4 isEqualToString:((r5 == 0) ? @"" : r5)];
    if ((r6 & 1)) goto label_0x126c64;
    r7 = [self groups];
    r8 = [(id)r7 objectAtIndexedSubscript:r1];
    r9 = [(id)r8 groupId];
    r10 = [self setSelectedGroupId:r9];

label_0x126c64: ;
    if (!syncSelectionForFraction) goto label_0x126c78;
    r11 = [self lastHapticIndex];
    if (r1 != r11) goto label_0x126c80;

label_0x126c78: ;
    return;
    r12 = [self setLastHapticIndex:r1];
    r13 = [self selectionGen];
    if (r13) goto label_0x126cc8;
    r14 = [[UISelectionFeedbackGenerator alloc] init];
    r15 = [self setSelectionGen:r14];
    r16 = [self selectionGen];
    r17 = [(id)r16 prepare];

label_0x126cc8: ;
    r18 = [self selectionGen];
    r19 = [(id)r18 selectionChanged];
    return;

label_0x126c80: ;
    return;
}

// [0x126ce8..0x126d34]
- (void)stopDeckPhysics {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self deckDisplayLink];
    r2 = [(id)r1 invalidate];
    r3 = [self setDeckDisplayLink:0];
    r4 = [self setDeckVelocity:0];
    r5 = [self setDeckSnapTarget:-1];
    [self setDeckLastFrameTime:-1];
    return;
}

// [0x126d34..0x126de4]
- (void)startDeckPhysics {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = [self deckDisplayLink];
    if (!r1) goto label_0x126d64;
    return;
    r2 = [self setDeckLastFrameTime:v2];
    r3 = [CADisplayLink displayLinkWithTarget:self selector:@selector(deckPhysicsTick:)];
    r4 = hook_or_fn_0x038560(r3, 15, 0, 0);
    if (!r4) goto label_0x126da8;
    r5 = DY_SDK_CALL(CAFrameRateRangeMake, r4, 15, 0, 0);
    r6 = [(id)r3 setPreferredFrameRateRange:0];

label_0x126da8: ;
    r7 = [NSRunLoop mainRunLoop];
    r8 = [(id)r3 addToRunLoop:r7 forMode:(*NSRunLoopCommonModes)];
    r9 = [self setDeckDisplayLink:r3];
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
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x126e1c;
    r3 = [self expanded];
    if (!(r3 & 1)) goto label_0x126e30;
    r4 = [self stopDeckPhysics];

label_0x126e24: ;
    return;
    r5 = [self morphing];
    if ((r5 & 1)) goto label_0x126e20;
    r6 = [self deckLastFrameTime];
    if (d0 <= 0.0) goto label_0x126e60;
    r7 = [deckPhysicsTick timestamp];
    r8 = [self deckLastFrameTime];
    goto label_0x126e68;

label_0x126e60: ;
    r9 = [deckPhysicsTick timestamp];
    r10 = [self setDeckLastFrameTime:v2];
    r11 = [self fractionalSelection];
    r12 = [self groups];
    r13 = [(id)r12 count];
    r14 = [self deckVelocity];
    r15 = [self deckSnapTarget];
    if (((r15 >> 63) & 1)) goto label_0x126f34;
    r16 = [self deckSnapTarget];
    if ((0.0166667 - d10) <= 0.002) goto label_0x127008;
    if ((0.0166667 - d10) <= 0.05) goto label_0x127008;
    r17 = [self deckSnapTarget];
    r18 = [self stopDeckPhysics];
    r19 = [self applyDeckPose:v2];
    r20 = [self syncSelectionForFraction:0 haptic:v3];
    goto label_0x126fcc;

label_0x126f34: ;
    if (d8 > 0.0) goto label_0x126f54;
    if (d8 <= (d0 + -1)) goto label_0x126fd4;

label_0x126f54: ;
    if ((d0 + 0.8) <= 0.002) goto label_0x127008;
    if ((d0 + 0.8) <= d11) goto label_0x127008;
    r21 = [self stopDeckPhysics];
    r22 = [self applyDeckPose:v2];
    r23 = [self syncSelectionForFraction:0 haptic:v3];

label_0x126fcc: ;
    r24 = [(id)v0 setLastHapticIndex:v2];
    goto label_0x126e24;

label_0x126fd4: ;
    r25 = DY_SDK_CALL(exp);
    if ((d12 * -2.4) <= 1) goto label_0x127008;
    r26 = [self nearestIndexForFraction:v2];
    r27 = [self setDeckSnapTarget:r26];
    r28 = [self setDeckVelocity:r26];
    r29 = [self applyDeckPose:r26];
    r30 = [self syncSelectionForFraction:1 haptic:v3];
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
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (animateSelectionToIndex >= r2) goto label_0x1271dc;
    r3 = [self stopDeckPhysics];
    r4 = [self cardViews];
    r5 = [(id)r4 allValues];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r6) goto label_0x1270e4;

label_0x1270a8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1270b8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] layer];
    r9 = [(id)r8 removeAllAnimations];
    if ((0 + 1) < r6) goto label_0x1270ac;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r10) goto label_0x1270a8;
    r11 = [self pillViews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r12) goto label_0x127144;

label_0x127108: ;
    if ((*v8) == (*(*v8))) goto label_0x127118;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [(*v8)[0] layer];
    r15 = [(id)r14 removeAllAnimations];
    if ((0 + 1) < r12) goto label_0x12710c;
    r16 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r16) goto label_0x127108;
    r17 = [self fractionalSelection];
    if (d1 <= 0.01) goto label_0x127178;
    r18 = [self applyDeckPose:&local_0x0];
    r19 = [self syncSelectionForFraction:0 haptic:&local_0x88];
    goto label_0x1271dc;

label_0x127178: ;
    r20 = [self fractionalSelection];
    r21 = [self nearestIndexForFraction:v2];
    r22 = [self setLastHapticIndex:r21];
    r23 = [self setDeckSnapTarget:animateSelectionToIndex];
    r24 = [self setDeckVelocity:animateSelectionToIndex];
    r25 = [self startDeckPhysics];
    if ((*stack_chk_guard) != v8) goto label_0x127200;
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
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (selectGroupAtIndex >= r2) goto label_0x12724c;
    r3 = [self expanded];
    if ((r3 & 1)) goto label_0x12724c;
    r4 = [self morphing];
    if (!(r4 & 1)) goto label_0x127254;

label_0x12724c: ;
    return;

label_0x127254: ;
    if (!animated) goto label_0x127278;
    [self animateSelectionToIndex:selectGroupAtIndex velocity:v3];
    return;
    r5 = [self stopDeckPhysics];
    r6 = [self groups];
    r7 = [(id)r6 objectAtIndexedSubscript:selectGroupAtIndex];
    r8 = [(id)r7 groupId];
    r9 = [self setSelectedGroupId:r8];
    [self applyDeckPose:r8];
    return;

label_0x127278: ;
    return;
}

// [0x1272dc..0x127360]
- (void)pillPressDown:(id)pillPressDown {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = pillPressDown.superview;
    if (!r1) goto label_0x127354;
    r2 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x127354: ;
    return;
}

// [0x127360..0x1273e4]
- (void)pillPressUp:(id)pillPressUp {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = pillPressUp.superview;
    if (!r1) goto label_0x1273d8;
    r2 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x1273d8: ;
    return;
}

// [0x1273e4..0x127468]
- (void)cardPressDown:(id)cardPressDown {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = cardPressDown.superview;
    if (!r1) goto label_0x12745c;
    r2 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x12745c: ;
    return;
}

// [0x127468..0x1274cc]
- (void)cardPressUp:(id)cardPressUp {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [self expanded];
    if ((r1 & 1)) goto label_0x1274c4;
    r2 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x1274c4: ;
    return;
}

// [0x1274cc..0x1274f0]
- (void)pillTapped:(id)pillTapped {
    DYVal r1;
    r1 = [pillTapped tag];
    [self selectGroupAtIndex:r1 animated:1];
    return;
}

// [0x1274f0..0x127550]
- (void)cardTapped:(id)cardTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self expanded];
    if ((r1 & 1)) goto label_0x127544;
    r2 = [self morphing];
    if ((r2 & 1)) goto label_0x127544;
    r3 = [cardTapped tag];
    r4 = [self selectedIndex];
    if (r3 != r4) goto label_0x127534;
    r5 = [self expandAnimated];
    goto label_0x127544;
    r6 = [cardTapped tag];
    r7 = [self selectGroupAtIndex:r6 animated:1];

label_0x127544: ;
    return;

label_0x127534: ;
    return;
}

// [0x127550..0x12763c]
- (CGAffineTransform)collapsedTransformForSheetFrame:(CGRect)collapsedTransformForSheetFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30;
    r1 = [self frontCardFrame];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, collapsedTransformForSheetFrame);
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, collapsedTransformForSheetFrame);
    r4 = [self frontCardFrame];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, collapsedTransformForSheetFrame);
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, collapsedTransformForSheetFrame);
    r7 = [self frontCardFrame];
    r8 = DY_SDK_CALL(CGRectGetMidX, r7, collapsedTransformForSheetFrame);
    r9 = DY_SDK_CALL(CGRectGetMidX, r8, collapsedTransformForSheetFrame);
    r10 = [self frontCardFrame];
    r11 = DY_SDK_CALL(CGRectGetMidY, r10, collapsedTransformForSheetFrame);
    r12 = DY_SDK_CALL(CGRectGetMidY, r11, collapsedTransformForSheetFrame);
    r13 = DY_SDK_CALL(CGAffineTransformMakeScale, r12, collapsedTransformForSheetFrame);
    r14 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r13, collapsedTransformForSheetFrame);
    r15 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x30, &local_0x0, collapsedTransformForSheetFrame);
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
    r1 = [self expanded];
    if ((r1 & 1)) goto label_0x1278f4;
    r2 = [self morphing];
    if ((r2 & 1)) goto label_0x1278f4;
    r3 = [self groups];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x1278f4;
    r5 = [self stopDeckPhysics];
    r6 = [self fractionalSelection];
    r7 = [self syncSelectionForFraction:0 haptic:v3];
    r8 = [self selectedIndex];
    r9 = [self applyDeckPose:0];
    r10 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r11 = [(id)r10 impactOccurred];
    r12 = [self bounds];
    if (d2 <= 0.0) goto label_0x1276c8;
    r13 = [self bounds];
    goto label_0x1276d0;

label_0x1276c8: ;
    r14 = [self setExpanded:1];
    r15 = [self setMorphing:1];
    r16 = [self setSavedExpandedOffsetY:1];
    r17 = [self expandedSheetFrame:1];
    r18 = [self buildSheetWidth:1 initialFrame:v3 contentAlpha:v4];
    r19 = [self collapsedTransformForSheetFrame:1];
    r20 = [(id)r18 setTransform:&local_0xc0];
    r21 = [(id)r18 setAlpha:0.92];
    r22 = [self addSubview:r18];
    r23 = [self sheetRowViews];
    r24 = [(id)r23 count];

label_0x127774: ;
    if (((r24 < 8) ? r24 : 8) == 0) goto label_0x1277d0;
    r25 = [self sheetRowViews];
    r26 = [(id)r25 objectAtIndexedSubscript:0];
    r27 = [(id)r26 setAlpha:0.0];
    r28 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r27, 0);
    r29 = [(id)r26 setTransform:&local_0xc0];
    goto label_0x127774;

label_0x1277d0: ;
    r30 = [UIView animateWithDuration:6 delay:&local_0x60 usingSpringWithDamping:&local_0x38 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x12787c: ;
    if (((r24 < 8) ? r24 : 8) == 0) goto label_0x1278e8;
    r31 = [self sheetRowViews];
    r32 = [(id)r31 objectAtIndexedSubscript:0];
    r33 = [UIView animateWithDuration:0 delay:&local_0x10 options:0 animations:v5 completion:v6];
    goto label_0x12787c;

label_0x1278f4: ;
    return;

label_0x1276d0: ;
label_0x1278e8: ;
    return;
}

// [0x1278fc..0x127900]
- (void)closeTapped {
    [self collapseAnimated];
    return;
}

// [0x127900..0x1279fc]
- (void)collapseAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6, v7;
    r1 = [self expanded];
    if (!r1) goto label_0x1279e4;
    r2 = [self morphing];
    if ((r2 & 1)) goto label_0x1279e4;
    r3 = [self setExpanded:0];
    r4 = [self setMorphing:1];
    r5 = [self setSavedExpandedOffsetY:1];
    r6 = [self sheetView];
    r7 = [(id)r6 frame];
    r8 = [self collapsedTransformForSheetFrame:1];
    r9 = [UIView animateWithDuration:6 delay:&local_0x30 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x1279e4: ;
    return;
}

// [0x1279fc..0x127a9c]
- (double)rubberBandedFraction:(double)rubberBandedFraction {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (d8 <= 0.0) goto label_0x127a50;
    r3 = DY_SDK_CALL(exp, r1, rubberBandedFraction);
    goto label_0x127a90;

label_0x127a50: ;
    if (d8 <= (d0 + -1)) goto label_0x127a90;
    r4 = DY_SDK_CALL(exp);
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
    r1 = [self expanded];
    if ((r1 & 1)) goto label_0x127dc4;
    r2 = [self morphing];
    if ((r2 & 1)) goto label_0x127dc4;
    r3 = [self groups];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x127dc4;
    r5 = [deckPanned translationInView:self];
    r6 = [deckPanned velocityInView:self];
    r7 = [deckPanned state];
    if (r7 != 1) goto label_0x127c54;
    r8 = [self stopDeckPhysics];
    r9 = [self cardViews];
    r10 = [(id)r9 allValues];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (!r11) goto label_0x127b84;

label_0x127b44: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x127b54;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [(*v8)[0] layer];
    r14 = [(id)r13 removeAllAnimations];
    if ((0 + 1) < r11) goto label_0x127b48;
    r15 = [(id)r10 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (r15) goto label_0x127b44;
    r16 = [self pillViews];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r17) goto label_0x127be4;

label_0x127ba8: ;
    if ((*v8) == (*(*v8))) goto label_0x127bb8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = [(*v8)[0] layer];
    r20 = [(id)r19 removeAllAnimations];
    if ((0 + 1) < r17) goto label_0x127bac;
    r21 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r21) goto label_0x127ba8;
    r22 = [self fractionalSelection];
    r23 = [self setDragStartFraction:&local_0x0];
    r24 = [self setDragAxis:0];
    r25 = [self fractionalSelection];
    r26 = [self nearestIndexForFraction:0];
    r27 = [self setLastHapticIndex:r26];
    r28 = [self selectionGen];
    if (r28) goto label_0x127c38;
    r29 = [[UISelectionFeedbackGenerator alloc] init];
    r30 = [self setSelectionGen:r29];

label_0x127c38: ;
    r31 = [self selectionGen];
    r32 = [(id)r31 prepare];
    goto label_0x127dc4;
    r33 = [deckPanned state];
    if (r33 != 2) goto label_0x127cac;
    r34 = [(id)r31 dragAxis];
    if (r34) goto label_0x127c90;
    if (d2 <= 10) goto label_0x127c90;
    r35 = [(id)r31 setDragAxis:((d1 < d0) ? 2 : (0 + 1))];
    r36 = [(id)r31 dragAxis];
    if (r36 != 2) goto label_0x127cf4;
    goto label_0x127cfc;
    r37 = [deckPanned state];
    if (r37 == 3) goto label_0x127cc4;
    r38 = [deckPanned state];
    if (r38 != 4) goto label_0x127dc4;
    r39 = [(id)r31 dragAxis];
    r40 = [deckPanned state];
    if (r40 != 3) goto label_0x127d3c;
    if (r39 != 2) goto label_0x127d24;
    goto label_0x127d2c;

label_0x127cfc: ;
    r41 = [(id)r31 dragStartFraction];
    r42 = [(id)r31 rubberBandedFraction:v2];
    r43 = [(id)r31 applyDeckPose:v2];
    r44 = [(id)r31 syncSelectionForFraction:1 haptic:v3];
    goto label_0x127dc4;

label_0x127d2c: ;
    r45 = [(id)r31 fractionalSelection];
    r46 = [(id)r31 groups];
    r47 = [(id)r46 count];
    r48 = [(id)r31 stopDeckPhysics];
    r49 = [(id)r31 nearestIndexForFraction:v2];
    r50 = [(id)r31 setLastHapticIndex:r49];
    if (d9 > 0.0) goto label_0x127da0;
    if ((d0 + -1) > 0.35) goto label_0x127da0;
    goto label_0x127dac;
    r51 = [(id)r31 nearestIndexForFraction:-1];

label_0x127dac: ;
    r52 = [(id)r31 setDeckSnapTarget:v2];
    r53 = [(id)r31 setDeckVelocity:v2];
    r54 = [(id)r31 startDeckPhysics];
    if ((*stack_chk_guard) != v8) goto label_0x127ddc;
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
    r1 = [self deckPan];
    if (gestureRecognizer == r1) goto label_0x127e24;
    goto label_0x127e68;
    r2 = [1 expanded];
    if ((r2 & 1)) goto label_0x127e34;
    r3 = [1 morphing];
    if (!(r3 & 1)) goto label_0x127e3c;

label_0x127e34: ;
    goto label_0x127e68;
    r4 = [0 frontCardFrame];
    r5 = DY_SDK_CALL(CGRectInset, r4);
    r6 = [shouldReceiveTouch locationInView:0];
    r7 = DY_SDK_CALL(CGRectContainsPoint, r6, 0);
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
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x127f04;
    r3 = [self superview];
    if (!r3) goto label_0x127fac;

label_0x127ed4: ;
    r4 = [UIScrollView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x127f54;
    r6 = [(id)r3 superview];
    if (!r6) goto label_0x127fac;
    goto label_0x127ed4;

label_0x127f04: ;
    r7 = [(id)v0 deckDisplayLink];
    if (!r7) goto label_0x127fb4;
    r8 = [self stopDeckPhysics];
    r9 = [self fractionalSelection];
    r10 = [self syncSelectionForFraction:0 haptic:v3];
    r11 = [self groups];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x127fb4;
    r13 = [self selectedIndex];
    r14 = [self applyDeckPose:0];
    goto label_0x127fb4;
    r15 = [self ancestorScrollView];
    if (r11 == r15) goto label_0x127fac;
    r16 = [self setAncestorScrollView:r11];
    r17 = [(id)r11 panGestureRecognizer];
    r18 = [self deckPan];
    r19 = [(id)r17 requireGestureRecognizerToFail:r18];

label_0x127fb4: ;
    return;

label_0x127f54: ;
label_0x127fac: ;
    return;
}

// [0x127fbc..0x127fc0]
- (BOOL)isExpanded {
    return [self expanded];
}

// [0x127fc0..0x128068]
- (void)collapseExpanded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [self expanded];
    if (!r1) goto label_0x128060;
    r2 = [self stopDeckPhysics];
    r3 = [self setExpanded:0];
    r4 = [self setMorphing:0];
    r5 = [self setSavedExpandedOffsetY:0];
    r6 = [self sheetView];
    r7 = [(id)r6 removeFromSuperview];
    r8 = [self setSheetView:0];
    r9 = [self setSheetContentView:0];
    r10 = [self sheetRowViews];
    r11 = [(id)r10 removeAllObjects];
    r12 = [self titleLabel];
    r13 = [(id)r12 setAlpha:1];
    r14 = [self selectedIndex];
    [self applyDeckPose:0];
    return;

label_0x128060: ;
    return;
}

// [0x128068..0x128138]
- (void)rowTapped:(id)rowTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self selectedIndex];
    if (((r1 >> 63) & 1)) goto label_0x12812c;
    r2 = [self groups];
    r3 = [(id)r2 objectAtIndexedSubscript:r1];
    r4 = [(id)r3 items];
    r5 = [rowTapped tag];
    if (((r5 >> 63) & 1)) goto label_0x128128;
    r6 = [rowTapped tag];
    r7 = [(id)r4 count];
    if (r6 >= r7) goto label_0x128128;
    r8 = [self onSelectChatItem];
    if (!r8) goto label_0x128128;
    r9 = [self onSelectChatItem];
    r10 = [rowTapped tag];
    r11 = [(id)r4 objectAtIndexedSubscript:r10];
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
    r1 = [frontCardLongPressed state];
    if (r1 != 1) goto label_0x128258;
    r2 = frontCardLongPressed.view;
    r3 = [(id)r2 tag];
    r4 = [self selectedIndex];
    if (r3 != r4) goto label_0x128258;
    r5 = [self selectedIndex];
    if (((r5 >> 63) & 1)) goto label_0x128258;
    r6 = [self groups];
    r7 = [(id)r6 objectAtIndexedSubscript:r5];
    r8 = [(id)r7 items];
    r9 = [(id)r8 firstObject];
    if (!r9) goto label_0x128254;
    r10 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r11 = [(id)r10 impactOccurred];
    r12 = [self onLongPressChatItem];
    if (!r12) goto label_0x128250;
    r13 = [self onLongPressChatItem];
    r14 = frontCardLongPressed.view;
    r15 = frontCardLongPressed.view;
    r16 = [frontCardLongPressed locationInView:r15];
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
    r1 = [rowLongPressed state];
    if (r1 != 1) goto label_0x128384;
    r2 = [self selectedIndex];
    if (((r2 >> 63) & 1)) goto label_0x128384;
    r3 = [self groups];
    r4 = [(id)r3 objectAtIndexedSubscript:r2];
    r5 = [(id)r4 items];
    r6 = rowLongPressed.view;
    r7 = [(id)r6 tag];
    if (((r7 >> 63) & 1)) goto label_0x128380;
    r8 = [(id)r5 count];
    if (r7 >= r8) goto label_0x128380;
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r10 = [(id)r9 impactOccurred];
    r11 = [self onLongPressChatItem];
    if (!r11) goto label_0x12837c;
    r12 = [self onLongPressChatItem];
    r13 = [(id)r5 objectAtIndexedSubscript:r7];
    r14 = rowLongPressed.view;
    r15 = rowLongPressed.view;
    r16 = [rowLongPressed locationInView:r15];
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

// [0x1287f4..0x128868]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
