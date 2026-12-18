// ============================================================================
//  TKKSAccordionSectionCell.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSAccordionSectionCell : UITableViewCell
//  Layout    : Binary Class @ 0x8821b8 | Instance Size: 120 bytes
//  Members   : 14 ivars, 14 properties, 35 methods, 7 helper/hook funcs
//  Class Refs: NSMutableString, NSString, TKKSConfig, TKKSConversationRow, TKKSGlassCardView, TKKSImageLoader, UIAction, UIButton (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1559c0..0x1559c4] // GlobalBlock struct @ 0x73ea40
DYVal __global_block_invoke_0x1559c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x1559c4..0x1559c8]
DYVal hook_or_fn_0x1559c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x157898..0x1578f8]
DYVal hook_or_fn_0x157898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onRevealRow));
    if (!r1) goto label_0x1578ec;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onRevealRow));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x1578ec: ;
    return arg1;
}

// [0x1578f8..0x15796c]
DYVal hook_or_fn_0x1578f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onLongPressItem));
    if (!r1) goto label_0x157960;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onLongPressItem));
    return (r2[0x10])(r2, arg0[0x20], arg1, arg3);

label_0x157960: ;
    return arg1;
}

// [0x15796c..0x1579e0]
DYVal hook_or_fn_0x15796c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x28), @selector(swipeActionsForItem));
    if (!r1) goto label_0x1579c8;
    r2 = DYMsg(*(arg0 + 0x28), @selector(swipeActionsForItem));
    r3 = (r2[0x10])(r2, arg0[0x20], arg2, arg3);
    goto label_0x1579cc;
    return NSArray0__struct;

label_0x1579c8: ;
label_0x1579cc: ;
    return (DYVal)DYVal();
}

// [0x1579e0..0x157a68]
DYVal hook_or_fn_0x1579e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(swipeRevealed));
    if (!r1) goto label_0x157a14;
    r2 = DYMsg(*(arg0 + 0x28), @selector(closeSwipeAnimated:), 1);
    goto label_0x157a54;
    r3 = DYMsg(*(arg0 + 0x30), @selector(onSelectItem));
    if (!r3) goto label_0x157a60;
    r4 = DYMsg(*(arg0 + 0x30), @selector(onSelectItem));
    return (r4[0x10])(r4, arg0[0x20], 1, arg3);

label_0x157a54: ;
    return *(arg0 + 0x30);

label_0x157a60: ;
    return v0;

label_0x157a14: ;
    return (DYVal)DYVal();
}

// [0x157a68..0x157a88]
DYVal hook_or_fn_0x157a68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), arg2, arg3);
}

#pragma mark - @implementation TKKSAccordionSectionCell

@implementation TKKSAccordionSectionCell

// [0x1559c8..0x155d0c]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal v5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSAccordionSectionCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x155d00;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r8 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 0, reuseIdentifier);
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_cardView = r8;
    r9 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_cardView, @selector(setInteractiveGlass:), 0);
    r10 = DYMsg(r1, @selector(contentView));
    r11 = DYMsg(r10, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_cardView);
    r12 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton = r12;
    r13 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton, @selector(addTarget:action:forControlEvents:), r1, @selector(handleHeaderTap), 64);
    r14 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_cardView, @selector(contentView));
    r15 = DYMsg(r14, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton);
    r16 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_iconView = r16;
    r17 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_iconView, @selector(setContentMode:), 1);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r19 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_iconView, @selector(setTintColor:), r18);
    r20 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_iconView, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_iconView);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_titleLabel = r22;
    r23 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_iconView, @selector(handleHeaderTap));
    r24 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_titleLabel, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r26 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_titleLabel, @selector(setTextColor:), r25);
    r27 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_titleLabel, @selector(setUserInteractionEnabled:), 0);
    r28 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_titleLabel);
    r29 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge = r29;
    r30 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_titleLabel, @selector(handleHeaderTap));
    r31 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setFont:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r33 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setTextColor:), r32);
    r34 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setTextAlignment:), 1);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleHeaderTap), 64, v5);
    r36 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setBackgroundColor:), r35);
    r37 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerRadius:), 9.5);
    r39 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setClipsToBounds:), 1);
    r40 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setHidden:), 1);
    r41 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(setUserInteractionEnabled:), 0);
    r42 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge);
    r43 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerMutedDot = r43;
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerUnreadBadge, @selector(handleHeaderTap), 64, v5);
    r45 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerMutedDot, @selector(setBackgroundColor:), r44);
    r46 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerMutedDot, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), 4);
    r48 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerMutedDot, @selector(setHidden:), 1);
    r49 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerMutedDot, @selector(setUserInteractionEnabled:), 0);
    r50 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerMutedDot);
    r51 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_chevronView = r51;
    r52 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_chevronView, @selector(setContentMode:), 1);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r54 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_chevronView, @selector(setTintColor:), r53);
    r55 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_chevronView, @selector(setUserInteractionEnabled:), 0);
    r56 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_headerButton, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_chevronView);
    r57 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_rowsContainer = r57;
    r58 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_rowsContainer, @selector(setClipsToBounds:), 1);
    r59 = DYMsg(((TKKSAccordionSectionCell *)(id)DYVal(r1))->_cardView, @selector(contentView));
    r60 = DYMsg(r59, @selector(addSubview:), ((TKKSAccordionSectionCell *)(id)DYVal(r1))->_rowsContainer);

label_0x155d00: ;
    return r1;
}

// [0x155d0c..0x155d58]
- (void)handleHeaderTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onToggleExpand));
    if (!r1) goto label_0x155d50;
    r2 = DYMsg(self, @selector(onToggleExpand));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x155d50: ;
    return;
}

// [0x155d58..0x156398]
- (void)configureWithBucket:(id)bucket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x90, local_0xd0;
    DYVal stack_chk_guard, v19, v3, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageGroupingEnabled));
    r3 = DYMsg(self->_headerButton, @selector(setHidden:), v19);
    r4 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r5 = DYMsg(bucket, @selector(symbolName));
    r6 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r5, r4);
    r7 = DYMsg(self->_iconView, @selector(setImage:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r9 = hook_or_fn_0x13eb58(r8, 1, __global_block_0x13e4fc, r4);
    r10 = DYMsg(self->_iconView, @selector(setTintColor:), r9);
    r11 = DYMsg(self->_titleLabel, @selector(setTextColor:), r9);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r13 = hook_or_fn_0x13eb58(r12, 1, __global_block_0x13e67c, r4);
    r14 = DYMsg(self->_chevronView, @selector(setTintColor:), r13);
    r15 = DYMsg(bucket, @selector(title));
    r16 = DYMsg(bucket, @selector(items));
    r17 = DYMsg(r16, @selector(count));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (%lu)");
    r19 = DYMsg(self->_titleLabel, @selector(setText:), r18);
    r20 = DYMsg(bucket, @selector(expanded));
    r21 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r20 != 0) ? DYVal(@"chevron.up" ) : DYVal(@"chevron.down")), r4);
    r22 = DYMsg(self->_chevronView, @selector(setImage:), r21);
    if ((v19 & 1)) goto label_0x155fc8;
    r23 = DYMsg(bucket, @selector(totalUnreadCount));
    if (r23 < 1) goto label_0x155fa4;
    r24 = DYMsg(self->_headerUnreadBadge, @selector(setHidden:), 0);
    r25 = DYMsg(bucket, @selector(totalUnreadCount));
    if (r25 > 0x63) goto label_0x155fe0;
    r26 = DYMsg(bucket, @selector(totalUnreadCount));
    r27 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x155fe8;

label_0x155fa4: ;
    r28 = DYMsg(bucket, @selector(hasMutedUnreadDot));
    if (!r28) goto label_0x155fc8;
    r29 = DYMsg(self->_headerUnreadBadge, @selector(setHidden:), 1);
    goto label_0x156004;

label_0x155fc8: ;
    r30 = DYMsg(self->_headerUnreadBadge, @selector(setHidden:), 1);
    goto label_0x156004;

label_0x155fe0: ;

label_0x155fe8: ;
    r31 = DYMsg(self->_headerUnreadBadge, @selector(setText:), @"99+");
    if (1 > 0x63) goto label_0x155ffc;

label_0x155ffc: ;

label_0x156004: ;
    r32 = DYMsg(self->_headerMutedDot, @selector(setHidden:), 1);
    r33 = DYMsg(bucket, @selector(type));
    r34 = DYMsg(bucket, @selector(expanded));
    r35 = DYMsg(bucket, @selector(items));
    r36 = DYMsg(r35, @selector(count));
    r37 = DYMsg(bucket, @selector(totalUnreadCount));
    r38 = DYMsg(bucket, @selector(hasMutedUnreadDot));
    r39 = DYMsg(bucket, @selector(title));
    r40 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%d:%ld:%d:%lu:%ld:%d:%@:");
    r41 = DYMsg(bucket, @selector(expanded));
    if (!r41) goto label_0x156200;
    r42 = DYMsg(bucket, @selector(items));
    r43 = DYMsg(r42, @selector(count));

label_0x1560f4: ;
    if (((((r39 == 0) ? DYVal(@"" ) : DYVal(r39)) < 60) ? ((r39 == 0) ? DYVal(@"" ) : DYVal(r39)) : 60) == 0) goto label_0x156200;
    r44 = DYMsg(bucket, @selector(items));
    r45 = DYMsg(r44, @selector(objectAtIndexedSubscript:), 0);
    r46 = DYMsg(r45, @selector(identifier));
    r47 = DYMsg(r45, @selector(title));
    r48 = DYMsg(r45, @selector(subtitle));
    r49 = DYMsg(r45, @selector(unreadCount));
    r50 = DYMsg(r45, @selector(hasUnreadDot));
    r51 = DYMsg(r45, @selector(isPinned));
    r52 = DYMsg(r45, @selector(isMuted));
    r53 = DYMsg(r45, @selector(nativeModel));
    r54 = DYMsg(r45, @selector(streakDisplaySignature));
    r55 = DYMsg(r40, @selector(appendFormat:), @"%@|%@|%@|%ld|%d|%d|%d|%d|%@;");
    goto label_0x1560f4;

label_0x156200: ;
    r56 = DYMsg(self, @selector(lastBucketSignature));
    r57 = DYMsg(r40, @selector(isEqualToString:), r56);
    if (r57) goto label_0x156368;
    r58 = DYMsg(self, @selector(setLastBucketSignature:), r40);
    r59 = DYMsg(self->_rowsContainer, @selector(subviews));
    r60 = DYMsg(r59, @selector(copy));
    r61 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (!r61) goto label_0x1562a4;

label_0x156270: ;
    if ((*DYVal(v8)) == 0) goto label_0x156280;
    r62 = DYCallSDK(objc_enumerationMutation, r60);

label_0x156280: ;
    r63 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r61) goto label_0x156274;
    r64 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (r64) goto label_0x156270;
    r65 = DYMsg(bucket, @selector(expanded));
    if (!r65) goto label_0x156360;
    r66 = DYMsg(bucket, @selector(items));
    r67 = DYMsg(r66, @selector(count));
    if (!r67) goto label_0x156360;
    r68 = DYMsg(self->_rowsContainer, @selector(setHidden:), 0);
    r69 = DYMsg(bucket, @selector(items));
    r70 = DYMsg(r69, @selector(count));

label_0x156300: ;
    if (((v8 < 60) ? DYVal(v8 ) : DYVal(60)) == 0) goto label_0x156368;
    r71 = DYMsg(bucket, @selector(items));
    r72 = DYMsg(r71, @selector(objectAtIndexedSubscript:), 0);
    r73 = DYMsg(self, @selector(buildChatRowForItem:showTopSeparator:), r72, (0 != 0));
    r74 = DYMsg(self->_rowsContainer, @selector(addSubview:), r73);
    goto label_0x156300;

label_0x156360: ;
    r75 = DYMsg(self->_rowsContainer, @selector(setHidden:), 1);
    r76 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x156394;
    return;

label_0x156394: ;

label_0x156274: ;
label_0x1562a4: ;
label_0x156368: ;
    return;
}

// [0x156398..0x15703c]
- (id)buildChatRowForItem:(id)buildChatRowForItem showTopSeparator:(BOOL)showTopSeparator {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174;
    DYVal local_0x48, local_0x80, local_0xb0;
    DYVal v0, v2, v29, v3, v4, v5;
    double d2 = 0.0;
    r1 = DYMsg(buildChatRowForItem, @selector(nativeModel));
    if (!r1) goto label_0x1563ec;
    r2 = DYMsg(buildChatRowForItem, @selector(category));
    if (!r2) goto label_0x1563f4;
    r3 = DYMsg(buildChatRowForItem, @selector(category));
    goto label_0x1563f8;

label_0x1563ec: ;
    goto label_0x1563f8;

label_0x1563f4: ;
    r4 = DYMsg(DYMsg(objc_getClass("TKKSConversationRow"), @selector(alloc)), @selector(initWithConversationActions:), 1);
    r5 = DYMsg(r4, @selector(chatContent));
    if (!showTopSeparator) goto label_0x15648c;
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, 0.0, 1000, 0.5));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r8 = DYMsg(r6, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(r6, @selector(setAutoresizingMask:), 2);
    r10 = DYMsg(r6, @selector(setUserInteractionEnabled:), 0);
    r11 = DYMsg(r5, @selector(addSubview:), r6);
    r12 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 10, 44, 0.5));
    r13 = DYMsg(r12, @selector(setContentMode:), 2);
    r14 = DYMsg(r12, @selector(setClipsToBounds:), 1);
    r15 = DYMsg(r12, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerRadius:), 22);
    r17 = DYMsg(r12, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderWidth:), 1);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(r12, @selector(layer));
    r22 = DYMsg(r21, @selector(setBorderColor:), r20);
    r23 = DYMsg(r12, @selector(setUserInteractionEnabled:), 0);
    r24 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r25 = DYMsg(buildChatRowForItem, @selector(avatarURL));
    r26 = DYMsg(buildChatRowForItem, @selector(placeholderAvatar));
    r27 = DYMsg(buildChatRowForItem, @selector(title));
    r28 = DYMsg(r24, @selector(loadURL:placeholder:title:intoImageView:), r25, r26, r27, r12);
    r29 = DYMsg(r5, @selector(addSubview:), r12);
    r30 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r31 = DYMsg(r30, @selector(setTag:), 101);
    r32 = DYMsg(buildChatRowForItem, @selector(title));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x1565c0;
    r34 = DYMsg(buildChatRowForItem, @selector(title));
    goto label_0x1565c8;

label_0x1565c0: ;
    r35 = DYMsg(r30, @selector(setText:), @"未知会话");
    if (!r33) goto label_0x1565d8;
    r36 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"未知会话", v3);
    r37 = DYMsg(r30, @selector(setFont:), r36);
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r39 = DYMsg(r30, @selector(setTextColor:), r38);
    r40 = DYMsg(r30, @selector(setUserInteractionEnabled:), 0);
    r41 = DYMsg(r5, @selector(addSubview:), r30);
    r42 = DYMsg(buildChatRowForItem, @selector(category));
    if (!r42) goto label_0x156640;
    r43 = DYMsg(buildChatRowForItem, @selector(category));
    if (r43 != 1) goto label_0x156a28;

label_0x156640: ;
    r44 = DYMsg(buildChatRowForItem, @selector(streakDays));
    if (r44 > 0) goto label_0x15666c;
    r45 = DYMsg(buildChatRowForItem, @selector(streakText));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x156a28;

label_0x15666c: ;
    r47 = DYMsg(buildChatRowForItem, @selector(streakDays));
    r48 = DYMsg(buildChatRowForItem, @selector(streakDimmed));
    if (!r48) goto label_0x156698;
    r49 = DYMsg(objc_getClass("UIColor"), @selector(systemGrayColor));
    goto label_0x156734;

label_0x156698: ;
    if (r47 < 0x16d) goto label_0x1566c0;
    goto label_0x156724;

label_0x1566c0: ;
    if (r47 < 0x64) goto label_0x1566e8;
    goto label_0x156724;

label_0x1566e8: ;
    if (r47 < 30) goto label_0x15670c;
    goto label_0x156724;

label_0x15670c: ;

label_0x156724: ;
    r50 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r51 = DYMsg(buildChatRowForItem, @selector(streakDimmed));
    if (!r51) goto label_0x156754;
    goto label_0x156774;

label_0x156754: ;
    r52 = DYMsg(buildChatRowForItem, @selector(streakTextColor));
    r53 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r54 = DYMsg(r53, @selector(setTag:), 108);
    r55 = DYMsg(r53, @selector(setUserInteractionEnabled:), 0);
    r56 = DYMsg(r53, @selector(layer));
    r57 = DYMsg(r56, @selector(setCornerRadius:), 9);
    r58 = DYMsg(r53, @selector(layer));
    r59 = DYMsg(r58, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r60 = DYMsg(r50, @selector(colorWithAlphaComponent:), DYVal(kCACornerCurveContinuous));
    r61 = DYMsg(r53, @selector(setBackgroundColor:), r60);
    r62 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, v3);
    r63 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"flame.fill", r62);
    r64 = DYMsg(r63, @selector(imageWithRenderingMode:), 2);
    r65 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(5, 2, 14, 14));
    r66 = DYMsg(r65, @selector(setContentMode:), 1);
    r67 = DYMsg(r65, @selector(setTintColor:), r50);
    r68 = DYMsg(r65, @selector(setUserInteractionEnabled:), 0);
    r69 = DYMsg(buildChatRowForItem, @selector(streakDimmed));
    if (!r69) goto label_0x15687c;

label_0x156874: ;
    r70 = DYMsg(v0, @selector(setImage:), v2);
    goto label_0x156914;

label_0x15687c: ;
    r71 = DYMsg(buildChatRowForItem, @selector(streakIconImage));
    if (!r71) goto label_0x1568c4;
    r72 = DYMsg(buildChatRowForItem, @selector(streakIconImage));
    r73 = DYMsg(r72, @selector(imageWithRenderingMode:), 1);
    r74 = DYMsg(r65, @selector(setImage:), r73);
    goto label_0x15690c;

label_0x1568c4: ;
    r75 = DYMsg(v0, @selector(streakIconURL));
    r76 = DYMsg(r75, @selector(length));
    if (!r76) goto label_0x156ff8;
    r77 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r78 = DYMsg(buildChatRowForItem, @selector(streakIconURL));
    r79 = DYMsg(r77, @selector(loadURL:placeholder:title:intoImageView:), r78, r64, 0, r65);

label_0x156914: ;
    r80 = DYMsg(r53, @selector(addSubview:), r65);
    r81 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r82 = DYMsg(r81, @selector(setTag:), 109);
    r83 = DYMsg(buildChatRowForItem, @selector(streakText));
    r84 = DYMsg(r83, @selector(length));
    if (!r84) goto label_0x156958;
    r85 = DYMsg(buildChatRowForItem, @selector(streakText));
    goto label_0x156974;
    r86 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r87 = DYMsg(r81, @selector(setText:), r86);
    r88 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r86, v3);
    r89 = DYMsg(r81, @selector(setFont:), r88);
    r90 = DYMsg(r81, @selector(setTextColor:), ((r52 == 0) ? DYVal(r50 ) : DYVal(r52)));
    r91 = DYMsg(r81, @selector(setUserInteractionEnabled:), 0);
    r92 = DYMsg(r81, @selector(sizeThatFits:), 0);
    r93 = DYMsg(r81, @selector(setFrame:), CGRectMake(64, 1, d2, 16));
    r94 = DYMsg(r53, @selector(addSubview:), r81);
    r95 = DYMsg(r53, @selector(setBounds:), r81);
    r96 = DYMsg(r5, @selector(addSubview:), r53);
    r97 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r98 = DYMsg(r97, @selector(setTag:), 102);
    r99 = DYMsg(buildChatRowForItem, @selector(subtitle));
    r100 = DYMsg(r99, @selector(length));
    if (!r100) goto label_0x156a6c;
    r101 = DYMsg(buildChatRowForItem, @selector(subtitle));
    goto label_0x156a74;

label_0x156a6c: ;

label_0x156a74: ;
    r102 = DYMsg(r97, @selector(setText:), @" ");
    if (!r100) goto label_0x156a88;
    r103 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @" ", v3);
    r104 = DYMsg(r97, @selector(setFont:), r103);
    r105 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r106 = DYMsg(r97, @selector(setTextColor:), r105);
    r107 = DYMsg(r97, @selector(setUserInteractionEnabled:), 0);
    r108 = DYMsg(r5, @selector(addSubview:), r97);
    r109 = DYMsg(buildChatRowForItem, @selector(isPinned));
    if (!r109) goto label_0x156b88;
    r110 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r111 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"pin.fill", r110);
    r112 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r111);
    r113 = DYMsg(r112, @selector(setTag:), 103);
    r114 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 103, r110, v4, v5);
    r115 = DYMsg(r112, @selector(setTintColor:), r114);
    r116 = DYMsg(r112, @selector(setContentMode:), 1);
    r117 = DYMsg(r112, @selector(setUserInteractionEnabled:), 0);
    r118 = DYMsg(r5, @selector(addSubview:), r112);

label_0x156b88: ;
    r119 = DYMsg(buildChatRowForItem, @selector(timeText));
    r120 = DYMsg(r119, @selector(length));
    if (!r120) goto label_0x156c24;
    r121 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r122 = DYMsg(r121, @selector(setTag:), 105);
    r123 = DYMsg(buildChatRowForItem, @selector(timeText));
    r124 = DYMsg(r121, @selector(setText:), r123);
    r125 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r123, v3);
    r126 = DYMsg(r121, @selector(setFont:), r125);
    r127 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r128 = DYMsg(r121, @selector(setTextColor:), r127);
    r129 = DYMsg(r121, @selector(setTextAlignment:), 2);
    r130 = DYMsg(r121, @selector(setUserInteractionEnabled:), 0);
    r131 = DYMsg(r5, @selector(addSubview:), r121);
    r132 = DYMsg(buildChatRowForItem, @selector(unreadCount));
    if (r132 < 1) goto label_0x156c78;
    r133 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r134 = DYMsg(r133, @selector(setTag:), 104);
    r135 = DYMsg(buildChatRowForItem, @selector(unreadCount));
    if (r135 > 0x63) goto label_0x156cec;
    r136 = DYMsg(buildChatRowForItem, @selector(unreadCount));
    r137 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x156cf4;
    r138 = DYMsg(buildChatRowForItem, @selector(hasUnreadDot));
    if (!r138) goto label_0x156de4;
    r139 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r140 = DYMsg(r139, @selector(setTag:), 106);
    r141 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 106, v3, v4, v5);
    r142 = DYMsg(r139, @selector(setBackgroundColor:), r141);
    r143 = DYMsg(r139, @selector(layer));
    r144 = DYMsg(r143, @selector(setCornerRadius:), 4);
    goto label_0x156dd4;

label_0x156cec: ;
    r145 = DYMsg(r139, @selector(setText:), @"99+");
    if (r143 > 0x63) goto label_0x156d08;
    r146 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @"99+", v3);
    r147 = DYMsg(r139, @selector(setFont:), r146);
    r148 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r149 = DYMsg(r139, @selector(setTextColor:), r148);
    r150 = DYMsg(r139, @selector(setTextAlignment:), 1);
    r151 = DYMsg(buildChatRowForItem, @selector(isMuted));
    if (!r151) goto label_0x156d80;
    goto label_0x156d9c;

label_0x156d80: ;

label_0x156d9c: ;
    r152 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r153 = DYMsg(r139, @selector(setBackgroundColor:), r152);
    r154 = DYMsg(r139, @selector(layer));
    r155 = DYMsg(r154, @selector(setCornerRadius:), 9);
    r156 = DYMsg(r139, @selector(setClipsToBounds:), 1);
    r157 = DYMsg(r139, @selector(setUserInteractionEnabled:), 0);
    r158 = DYMsg(r5, @selector(addSubview:), r139);
    r159 = DYMsg(buildChatRowForItem, @selector(isMuted));
    if (!r159) goto label_0x156e74;
    r160 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r161 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"bell.slash.fill", r160);
    r162 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r161);
    r163 = DYMsg(r162, @selector(setTag:), 107);
    r164 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r165 = DYMsg(r162, @selector(setTintColor:), r164);
    r166 = DYMsg(r162, @selector(setContentMode:), 1);
    r167 = DYMsg(r162, @selector(setUserInteractionEnabled:), 0);
    r168 = DYMsg(r5, @selector(addSubview:), r162);

label_0x156e74: ;
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r4;
    if (!1) goto label_0x156f5c;
    r169 = DYMsg(r4, @selector(setOnReveal:), (v29 - 0xa0));
    r170 = DYMsg(r4, @selector(setOnLongPress:), &local_0xb0);
    r171 = DYMsg(r4, @selector(setRequestSwipeActions:), &local_0x80);

label_0x156f5c: ;
    r172 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x48);
    r173 = DYMsg(r5, @selector(addAction:forControlEvents:), r172, 64);
    return r4;
    goto label_0x156874;
    goto label_0x157010;

label_0x157010: ;
    goto label_0x157028;
    goto label_0x15702c;

label_0x157028: ;
    r174 = __Unwind_Resume((r172 + 0x28));

label_0x1563f8: ;
label_0x15648c: ;
label_0x1565c8: ;
label_0x1565d8: ;
label_0x156734: ;
label_0x156774: ;
label_0x15690c: ;
label_0x156958: ;
label_0x156974: ;
label_0x156a28: ;
label_0x156a88: ;
label_0x156c24: ;
label_0x156c78: ;
label_0x156cf4: ;
label_0x156d08: ;
label_0x156dd4: ;
label_0x156de4: ;
label_0x156ff8: ;
label_0x15702c: ;
    return (id)DYVal();
}

// [0x15703c..0x1575ec]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSAccordionSectionCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(contentView));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(self->_cardView, @selector(setFrame:), CGRectMake(16, 5, d2, d3));
    r7 = DYMsg(self->_headerButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r8 = DYMsg(self->_iconView, @selector(setFrame:), CGRectMake(16, 17, 18, 18));
    r9 = DYMsg(self->_chevronView, @selector(setFrame:), CGRectMake(((d2 + -32) + -32), 19, 14, 14));
    r10 = DYMsg(self->_chevronView, @selector(frame));
    r11 = DYCallSDK(CGRectGetMinX, r10, @selector(layoutSubviews));
    r12 = DYMsg((*&(self->_headerUnreadBadge)), @selector(isHidden));
    if (!(r12 & 1)) goto label_0x157150;
    r13 = DYMsg((*&(self->_headerMutedDot)), @selector(isHidden));
    if ((r13 & 1)) goto label_0x157194;
    goto label_0x157178;

label_0x157150: ;
    r14 = DYMsg((*&(self->_headerMutedDot)), @selector(sizeThatFits:), v2);

label_0x157178: ;
    r15 = DYMsg((*&(self->_headerMutedDot)), @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg((*&(self->_headerMutedDot)), @selector(frame));
    r17 = DYCallSDK(CGRectGetMinX, r16);

label_0x157194: ;
    r18 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake(42, 0.0, d2, d3));
    r19 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r20 = DYMsg(r19, @selector(messageGroupingEnabled));
    r21 = DYMsg(self->_rowsContainer, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r22 = DYMsg(self->_rowsContainer, @selector(subviews));
    r23 = DYMsg(r22, @selector(count));
    if (0 >= r23) goto label_0x1575e0;
    r24 = DYMsg(r22, @selector(objectAtIndexedSubscript:), 0);
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(0.0, (37 * 64), d2, 64));
    r26 = DYMsg(r24, @selector(chatContent));
    r27 = DYMsg(r26, @selector(viewWithTag:), 101);
    r28 = DYMsg(r26, @selector(viewWithTag:), 102);
    r29 = DYMsg(r26, @selector(viewWithTag:), 105);
    r30 = DYMsg(r26, @selector(viewWithTag:), 103);
    r31 = DYMsg(r26, @selector(viewWithTag:), 104);
    r32 = DYMsg(r26, @selector(viewWithTag:), 106);
    r33 = DYMsg(r26, @selector(viewWithTag:), 107);
    if (!r29) goto label_0x1573e4;
    r34 = DYMsg(r29, @selector(sizeThatFits:), 107);
    r35 = DYMsg(r29, @selector(setFrame:), CGRectMake(((0.0 + -16) - d2), 13, d2, 16));
    r36 = DYMsg(r29, @selector(frame));
    r37 = DYCallSDK(CGRectGetMinX, r36, 107);
    if (!r30) goto label_0x1573b0;
    r38 = DYMsg(r30, @selector(setFrame:), CGRectMake(((((0.0 + -16) - d2) + -6) + -13), 14.5, 13, 13));
    r39 = DYMsg(r30, @selector(frame));
    r40 = DYCallSDK(CGRectGetMinX, r39, 107);

label_0x1573b0: ;
    if (!r31) goto label_0x157418;
    r41 = DYMsg(r31, @selector(sizeThatFits:), v2);
    r42 = DYMsg(r31, @selector(setFrame:), CGRectMake((d8 - d2), 18, d2, 18));
    goto label_0x157438;

label_0x1573e4: ;
    if (!r31) goto label_0x15746c;
    r43 = DYMsg(r31, @selector(sizeThatFits:), v2);
    r44 = DYMsg(r31, @selector(setFrame:), CGRectMake((d8 - d2), 23, d2, 18));
    goto label_0x15748c;

label_0x157418: ;
    if (!r32) goto label_0x157444;
    r45 = DYMsg(r32, @selector(setFrame:), CGRectMake(d0, d1, 8, 8));

label_0x157438: ;
    r46 = DYMsg(v0, @selector(frame));
    r47 = DYCallSDK(CGRectGetMinX, r46);

label_0x157444: ;
    if (!r33) goto label_0x1574e4;
    r48 = DYMsg(r33, @selector(setFrame:), CGRectMake((d9 + -14), d1, 14, 14));
    r49 = DYMsg(r33, @selector(frame));
    r50 = DYCallSDK(CGRectGetMinX, r49);
    goto label_0x1574e4;

label_0x15746c: ;
    if (!r32) goto label_0x157498;
    r51 = DYMsg(r32, @selector(setFrame:), CGRectMake(d0, 28, 8, 8));

label_0x15748c: ;
    r52 = DYMsg(v0, @selector(frame));
    r53 = DYCallSDK(CGRectGetMinX, r52);

label_0x157498: ;
    if (!r33) goto label_0x1574b8;
    r54 = DYMsg(r33, @selector(setFrame:), CGRectMake((d9 + -14), 25, 14, 14));
    r55 = DYMsg(r33, @selector(frame));
    r56 = DYCallSDK(CGRectGetMinX, r55);

label_0x1574b8: ;
    if (!r30) goto label_0x1574e0;
    r57 = DYMsg(r30, @selector(setFrame:), CGRectMake((d9 + -13), d1, 13, 13));
    r58 = DYMsg(r30, @selector(frame));
    r59 = DYCallSDK(CGRectGetMinX, r58);

label_0x1574e0: ;

label_0x1574e4: ;
    r60 = DYMsg(r26, @selector(viewWithTag:), 108);
    if (!r60) goto label_0x157570;
    r61 = DYMsg(r60, @selector(bounds));
    r62 = DYMsg(r27, @selector(sizeThatFits:), 108);
    r63 = DYMsg(r27, @selector(setFrame:), CGRectMake(68, 12, d2, 20));
    r64 = DYMsg(r27, @selector(frame));
    r65 = DYCallSDK(CGRectGetMaxX, r64, 108);
    goto label_0x157588;

label_0x157570: ;

label_0x157588: ;
    r66 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r67 = DYMsg(r28, @selector(setFrame:), CGRectMake(68, d1, d2, 17));
    goto label_0x157270;
    return;

label_0x157270: ;
label_0x1575e0: ;
    return;
}

// [0x1575ec..0x1575f8]
- (id)cardView {
    return self->_cardView;
}

// [0x1575f8..0x157624]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x157624..0x157630]
- (id)headerButton {
    return self->_headerButton;
}

// [0x157630..0x15765c]
- (void)setHeaderButton:(id)headerButton {
    self->_headerButton = headerButton;
    return;
}

// [0x15765c..0x157668]
- (id)iconView {
    return self->_iconView;
}

// [0x157668..0x157694]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x157694..0x1576a0]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x1576a0..0x1576cc]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x1576cc..0x1576d8]
- (id)headerUnreadBadge {
    return self->_headerUnreadBadge;
}

// [0x1576d8..0x157704]
- (void)setHeaderUnreadBadge:(id)headerUnreadBadge {
    self->_headerUnreadBadge = headerUnreadBadge;
    return;
}

// [0x157704..0x157710]
- (id)headerMutedDot {
    return self->_headerMutedDot;
}

// [0x157710..0x15773c]
- (void)setHeaderMutedDot:(id)headerMutedDot {
    self->_headerMutedDot = headerMutedDot;
    return;
}

// [0x15773c..0x157748]
- (id)chevronView {
    return self->_chevronView;
}

// [0x157748..0x157774]
- (void)setChevronView:(id)chevronView {
    self->_chevronView = chevronView;
    return;
}

// [0x157774..0x157780]
- (id)rowsContainer {
    return self->_rowsContainer;
}

// [0x157780..0x1577ac]
- (void)setRowsContainer:(id)rowsContainer {
    self->_rowsContainer = rowsContainer;
    return;
}

// [0x1577ac..0x1577b8]
- (id)lastBucketSignature {
    return self->_lastBucketSignature;
}

// [0x1577b8..0x1577c4]
- (void)setLastBucketSignature:(id)lastBucketSignature {
    self->_lastBucketSignature = lastBucketSignature;
    return;
}

// [0x1577c4..0x1577d0]
- (id /* block */)onToggleExpand {
    return self->_onToggleExpand;
}

// [0x1577d0..0x1577dc]
- (void)setOnToggleExpand:(id /* block */)onToggleExpand {
    self->_onToggleExpand = onToggleExpand;
    return;
}

// [0x1577dc..0x1577e8]
- (id /* block */)onSelectItem {
    return self->_onSelectItem;
}

// [0x1577e8..0x1577f4]
- (void)setOnSelectItem:(id /* block */)onSelectItem {
    self->_onSelectItem = onSelectItem;
    return;
}

// [0x1577f4..0x157800]
- (id /* block */)onLongPressItem {
    return self->_onLongPressItem;
}

// [0x157800..0x15780c]
- (void)setOnLongPressItem:(id /* block */)onLongPressItem {
    self->_onLongPressItem = onLongPressItem;
    return;
}

// [0x15780c..0x157818]
- (id /* block */)swipeActionsForItem {
    return self->_swipeActionsForItem;
}

// [0x157818..0x157824]
- (void)setSwipeActionsForItem:(id /* block */)swipeActionsForItem {
    self->_swipeActionsForItem = swipeActionsForItem;
    return;
}

// [0x157824..0x157830]
- (id /* block */)onRevealRow {
    return self->_onRevealRow;
}

// [0x157830..0x15783c]
- (void)setOnRevealRow:(id /* block */)onRevealRow {
    self->_onRevealRow = onRevealRow;
    return;
}


// [0x157a88..0x157b98]
+ (double)heightForBucket:(id)heightForBucket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageGroupingEnabled));
    if (!(r2 & 1)) goto label_0x157b34;
    r3 = DYMsg(heightForBucket, @selector(expanded));
    if (!r3) goto label_0x157b80;
    r4 = DYMsg(heightForBucket, @selector(items));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x157b80;
    r6 = DYMsg(heightForBucket, @selector(items));
    r7 = DYMsg(r6, @selector(count));
    goto label_0x157b88;

label_0x157b34: ;
    r8 = DYMsg(v0, @selector(items));
    r9 = DYMsg(r8, @selector(count));
    goto label_0x157b88;

label_0x157b80: ;
    return d0;

label_0x157b88: ;
    return (double)DYVal();
}

@end
