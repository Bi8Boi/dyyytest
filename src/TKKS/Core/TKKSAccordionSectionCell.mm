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
    return [arg0[0x20] layoutIfNeeded];
}

// [0x157898..0x1578f8]
DYVal hook_or_fn_0x157898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) onRevealRow];
    if (!r1) goto label_0x1578ec;
    r2 = [(id)*(arg0 + 0x20) onRevealRow];
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x1578ec: ;
    return arg1;
}

// [0x1578f8..0x15796c]
DYVal hook_or_fn_0x1578f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x28) onLongPressItem];
    if (!r1) goto label_0x157960;
    r2 = [(id)*(arg0 + 0x28) onLongPressItem];
    return (r2[0x10])(r2, arg0[0x20], arg1, arg3);

label_0x157960: ;
    return arg1;
}

// [0x15796c..0x1579e0]
DYVal hook_or_fn_0x15796c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x28) swipeActionsForItem];
    if (!r1) goto label_0x1579c8;
    r2 = [(id)*(arg0 + 0x28) swipeActionsForItem];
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
    r1 = [(id)*(arg0 + 0x28) swipeRevealed];
    if (!r1) goto label_0x157a14;
    r2 = [(id)*(arg0 + 0x28) closeSwipeAnimated:1];
    goto label_0x157a54;
    r3 = [(id)*(arg0 + 0x30) onSelectItem];
    if (!r3) goto label_0x157a60;
    r4 = [(id)*(arg0 + 0x30) onSelectItem];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), arg2, arg3);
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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x155d00;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [(id)r1 setSelectionStyle:0];
    r8 = [[TKKSGlassCardView alloc] initWithCornerRadius:0 tintAlpha:reuseIdentifier];
    r1->_cardView = r8;
    r9 = [r1->_cardView setInteractiveGlass:0];
    r10 = [(id)r1 contentView];
    r11 = [(id)r10 addSubview:r1->_cardView];
    r12 = [UIButton buttonWithType:0];
    r1->_headerButton = r12;
    r13 = [r1->_headerButton addTarget:r1 action:@selector(handleHeaderTap) forControlEvents:64];
    r14 = [r1->_cardView contentView];
    r15 = [(id)r14 addSubview:r1->_headerButton];
    r16 = [[UIImageView alloc] init];
    r1->_iconView = r16;
    r17 = [r1->_iconView setContentMode:1];
    r18 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r19 = [r1->_iconView setTintColor:r18];
    r20 = [r1->_iconView setUserInteractionEnabled:0];
    r21 = [r1->_headerButton addSubview:r1->_iconView];
    r22 = [[UILabel alloc] init];
    r1->_titleLabel = r22;
    r23 = [UIFont systemFontOfSize:r1->_iconView weight:@selector(handleHeaderTap)];
    r24 = [r1->_titleLabel setFont:r23];
    r25 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r26 = [r1->_titleLabel setTextColor:r25];
    r27 = [r1->_titleLabel setUserInteractionEnabled:0];
    r28 = [r1->_headerButton addSubview:r1->_titleLabel];
    r29 = [[UILabel alloc] init];
    r1->_headerUnreadBadge = r29;
    r30 = [UIFont monospacedDigitSystemFontOfSize:r1->_titleLabel weight:@selector(handleHeaderTap)];
    r31 = [r1->_headerUnreadBadge setFont:r30];
    r32 = [UIColor whiteColor];
    r33 = [r1->_headerUnreadBadge setTextColor:r32];
    r34 = [r1->_headerUnreadBadge setTextAlignment:1];
    r35 = [UIColor colorWithRed:1 green:@selector(handleHeaderTap) blue:64 alpha:v5];
    r36 = [r1->_headerUnreadBadge setBackgroundColor:r35];
    r37 = [r1->_headerUnreadBadge layer];
    r38 = [(id)r37 setCornerRadius:9.5];
    r39 = [r1->_headerUnreadBadge setClipsToBounds:1];
    r40 = [r1->_headerUnreadBadge setHidden:1];
    r41 = [r1->_headerUnreadBadge setUserInteractionEnabled:0];
    r42 = [r1->_headerButton addSubview:r1->_headerUnreadBadge];
    r43 = [[UIView alloc] init];
    r1->_headerMutedDot = r43;
    r44 = [UIColor colorWithRed:r1->_headerUnreadBadge green:@selector(handleHeaderTap) blue:64 alpha:v5];
    r45 = [r1->_headerMutedDot setBackgroundColor:r44];
    r46 = [r1->_headerMutedDot layer];
    r47 = [(id)r46 setCornerRadius:4];
    r48 = [r1->_headerMutedDot setHidden:1];
    r49 = [r1->_headerMutedDot setUserInteractionEnabled:0];
    r50 = [r1->_headerButton addSubview:r1->_headerMutedDot];
    r51 = [[UIImageView alloc] init];
    r1->_chevronView = r51;
    r52 = [r1->_chevronView setContentMode:1];
    r53 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r54 = [r1->_chevronView setTintColor:r53];
    r55 = [r1->_chevronView setUserInteractionEnabled:0];
    r56 = [r1->_headerButton addSubview:r1->_chevronView];
    r57 = [[UIView alloc] init];
    r1->_rowsContainer = r57;
    r58 = [r1->_rowsContainer setClipsToBounds:1];
    r59 = [r1->_cardView contentView];
    r60 = [(id)r59 addSubview:r1->_rowsContainer];

label_0x155d00: ;
    return r1;
}

// [0x155d0c..0x155d58]
- (void)handleHeaderTap {
    DYVal r1, r2;
    r1 = [self onToggleExpand];
    if (!r1) goto label_0x155d50;
    r2 = [self onToggleExpand];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageGroupingEnabled];
    r3 = [self->_headerButton setHidden:v19];
    r4 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r5 = [bucket symbolName];
    r6 = [UIImage systemImageNamed:r5 withConfiguration:r4];
    r7 = [self->_iconView setImage:r6];
    r8 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r9 = hook_or_fn_0x13eb58(r8, 1, __global_block_0x13e4fc, r4);
    r10 = [self->_iconView setTintColor:r9];
    r11 = [self->_titleLabel setTextColor:r9];
    r12 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r13 = hook_or_fn_0x13eb58(r12, 1, __global_block_0x13e67c, r4);
    r14 = [self->_chevronView setTintColor:r13];
    r15 = [bucket title];
    r16 = [bucket items];
    r17 = [(id)r16 count];
    r18 = [NSString stringWithFormat:@"%@ (%lu)"];
    r19 = [self->_titleLabel setText:r18];
    r20 = [bucket expanded];
    r21 = [UIImage systemImageNamed:((r20 != 0) ? @"chevron.up" : @"chevron.down") withConfiguration:r4];
    r22 = [self->_chevronView setImage:r21];
    if ((v19 & 1)) goto label_0x155fc8;
    r23 = [bucket totalUnreadCount];
    if (r23 < 1) goto label_0x155fa4;
    r24 = [self->_headerUnreadBadge setHidden:0];
    r25 = [bucket totalUnreadCount];
    if (r25 > 0x63) goto label_0x155fe0;
    r26 = [bucket totalUnreadCount];
    r27 = [NSString stringWithFormat:@"%ld"];
    goto label_0x155fe8;

label_0x155fa4: ;
    r28 = [bucket hasMutedUnreadDot];
    if (!r28) goto label_0x155fc8;
    r29 = [self->_headerUnreadBadge setHidden:1];
    goto label_0x156004;

label_0x155fc8: ;
    r30 = [self->_headerUnreadBadge setHidden:1];
    goto label_0x156004;

label_0x155fe0: ;

label_0x155fe8: ;
    r31 = [self->_headerUnreadBadge setText:@"99+"];
    if (1 > 0x63) goto label_0x155ffc;

label_0x155ffc: ;

label_0x156004: ;
    r32 = [self->_headerMutedDot setHidden:1];
    r33 = [bucket type];
    r34 = [bucket expanded];
    r35 = [bucket items];
    r36 = [(id)r35 count];
    r37 = [bucket totalUnreadCount];
    r38 = [bucket hasMutedUnreadDot];
    r39 = [bucket title];
    r40 = [NSMutableString stringWithFormat:@"%d:%ld:%d:%lu:%ld:%d:%@:"];
    r41 = [bucket expanded];
    if (!r41) goto label_0x156200;
    r42 = [bucket items];
    r43 = [(id)r42 count];

label_0x1560f4: ;
    if (((((r39 == 0) ? @"" : r39) < 60) ? ((r39 == 0) ? @"" : r39) : 60) == 0) goto label_0x156200;
    r44 = [bucket items];
    r45 = [(id)r44 objectAtIndexedSubscript:0];
    r46 = [(id)r45 identifier];
    r47 = [(id)r45 title];
    r48 = [(id)r45 subtitle];
    r49 = [(id)r45 unreadCount];
    r50 = [(id)r45 hasUnreadDot];
    r51 = [(id)r45 isPinned];
    r52 = [(id)r45 isMuted];
    r53 = [(id)r45 nativeModel];
    r54 = [(id)r45 streakDisplaySignature];
    r55 = [(id)r40 appendFormat:@"%@|%@|%@|%ld|%d|%d|%d|%d|%@;"];
    goto label_0x1560f4;

label_0x156200: ;
    r56 = [self lastBucketSignature];
    r57 = [(id)r40 isEqualToString:r56];
    if (r57) goto label_0x156368;
    r58 = [self setLastBucketSignature:r40];
    r59 = [self->_rowsContainer subviews];
    r60 = [(id)r59 copy];
    r61 = [(id)r60 countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (!r61) goto label_0x1562a4;

label_0x156270: ;
    if ((*v8) == 0) goto label_0x156280;
    r62 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x156280: ;
    r63 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r61) goto label_0x156274;
    r64 = [(id)r60 countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (r64) goto label_0x156270;
    r65 = [bucket expanded];
    if (!r65) goto label_0x156360;
    r66 = [bucket items];
    r67 = [(id)r66 count];
    if (!r67) goto label_0x156360;
    r68 = [self->_rowsContainer setHidden:0];
    r69 = [bucket items];
    r70 = [(id)r69 count];

label_0x156300: ;
    if (((v8 < 60) ? v8 : 60) == 0) goto label_0x156368;
    r71 = [bucket items];
    r72 = [(id)r71 objectAtIndexedSubscript:0];
    r73 = [self buildChatRowForItem:r72 showTopSeparator:(0 != 0)];
    r74 = [self->_rowsContainer addSubview:r73];
    goto label_0x156300;

label_0x156360: ;
    r75 = [self->_rowsContainer setHidden:1];
    r76 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x156394;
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
    r1 = [buildChatRowForItem nativeModel];
    if (!r1) goto label_0x1563ec;
    r2 = [buildChatRowForItem category];
    if (!r2) goto label_0x1563f4;
    r3 = [buildChatRowForItem category];
    goto label_0x1563f8;

label_0x1563ec: ;
    goto label_0x1563f8;

label_0x1563f4: ;
    r4 = [[TKKSConversationRow alloc] initWithConversationActions:1];
    r5 = [(id)r4 chatContent];
    if (!showTopSeparator) goto label_0x15648c;
    r6 = [[UIView alloc] initWithFrame:CGRectMake(68, 0.0, 1000, 0.5)];
    r7 = [UIColor colorWithWhite:1 alpha:v3];
    r8 = [(id)r6 setBackgroundColor:r7];
    r9 = [(id)r6 setAutoresizingMask:2];
    r10 = [(id)r6 setUserInteractionEnabled:0];
    r11 = [(id)r5 addSubview:r6];
    r12 = [[UIImageView alloc] initWithFrame:CGRectMake(14, 10, 44, 0.5)];
    r13 = [(id)r12 setContentMode:2];
    r14 = [(id)r12 setClipsToBounds:1];
    r15 = [(id)r12 layer];
    r16 = [(id)r15 setCornerRadius:22];
    r17 = [(id)r12 layer];
    r18 = [(id)r17 setBorderWidth:1];
    r19 = [UIColor colorWithWhite:1 alpha:v3];
    r20 = [(id)r19 CGColor];
    r21 = [(id)r12 layer];
    r22 = [(id)r21 setBorderColor:r20];
    r23 = [(id)r12 setUserInteractionEnabled:0];
    r24 = [TKKSImageLoader shared];
    r25 = [buildChatRowForItem avatarURL];
    r26 = [buildChatRowForItem placeholderAvatar];
    r27 = [buildChatRowForItem title];
    r28 = [(id)r24 loadURL:r25 placeholder:r26 title:r27 intoImageView:r12];
    r29 = [(id)r5 addSubview:r12];
    r30 = [[UILabel alloc] init];
    r31 = [(id)r30 setTag:101];
    r32 = [buildChatRowForItem title];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x1565c0;
    r34 = [buildChatRowForItem title];
    goto label_0x1565c8;

label_0x1565c0: ;
    r35 = [(id)r30 setText:@"未知会话"];
    if (!r33) goto label_0x1565d8;
    r36 = [UIFont systemFontOfSize:@"未知会话" weight:v3];
    r37 = [(id)r30 setFont:r36];
    r38 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r39 = [(id)r30 setTextColor:r38];
    r40 = [(id)r30 setUserInteractionEnabled:0];
    r41 = [(id)r5 addSubview:r30];
    r42 = [buildChatRowForItem category];
    if (!r42) goto label_0x156640;
    r43 = [buildChatRowForItem category];
    if (r43 != 1) goto label_0x156a28;

label_0x156640: ;
    r44 = [buildChatRowForItem streakDays];
    if (r44 > 0) goto label_0x15666c;
    r45 = [buildChatRowForItem streakText];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x156a28;

label_0x15666c: ;
    r47 = [buildChatRowForItem streakDays];
    r48 = [buildChatRowForItem streakDimmed];
    if (!r48) goto label_0x156698;
    r49 = [UIColor systemGrayColor];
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
    r50 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r51 = [buildChatRowForItem streakDimmed];
    if (!r51) goto label_0x156754;
    goto label_0x156774;

label_0x156754: ;
    r52 = [buildChatRowForItem streakTextColor];
    r53 = [[UIView alloc] init];
    r54 = [(id)r53 setTag:108];
    r55 = [(id)r53 setUserInteractionEnabled:0];
    r56 = [(id)r53 layer];
    r57 = [(id)r56 setCornerRadius:9];
    r58 = [(id)r53 layer];
    r59 = [(id)r58 setCornerCurve:(*kCACornerCurveContinuous)];
    r60 = [(id)r50 colorWithAlphaComponent:(*kCACornerCurveContinuous)];
    r61 = [(id)r53 setBackgroundColor:r60];
    r62 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r63 = [UIImage systemImageNamed:@"flame.fill" withConfiguration:r62];
    r64 = [(id)r63 imageWithRenderingMode:2];
    r65 = [[UIImageView alloc] initWithFrame:CGRectMake(5, 2, 14, 14)];
    r66 = [(id)r65 setContentMode:1];
    r67 = [(id)r65 setTintColor:r50];
    r68 = [(id)r65 setUserInteractionEnabled:0];
    r69 = [buildChatRowForItem streakDimmed];
    if (!r69) goto label_0x15687c;

label_0x156874: ;
    r70 = [(id)v0 setImage:v2];
    goto label_0x156914;

label_0x15687c: ;
    r71 = [buildChatRowForItem streakIconImage];
    if (!r71) goto label_0x1568c4;
    r72 = [buildChatRowForItem streakIconImage];
    r73 = [(id)r72 imageWithRenderingMode:1];
    r74 = [(id)r65 setImage:r73];
    goto label_0x15690c;

label_0x1568c4: ;
    r75 = [(id)v0 streakIconURL];
    r76 = [(id)r75 length];
    if (!r76) goto label_0x156ff8;
    r77 = [TKKSImageLoader shared];
    r78 = [buildChatRowForItem streakIconURL];
    r79 = [(id)r77 loadURL:r78 placeholder:r64 title:0 intoImageView:r65];

label_0x156914: ;
    r80 = [(id)r53 addSubview:r65];
    r81 = [[UILabel alloc] init];
    r82 = [(id)r81 setTag:109];
    r83 = [buildChatRowForItem streakText];
    r84 = [(id)r83 length];
    if (!r84) goto label_0x156958;
    r85 = [buildChatRowForItem streakText];
    goto label_0x156974;
    r86 = [NSString stringWithFormat:@"%ld"];
    r87 = [(id)r81 setText:r86];
    r88 = [UIFont monospacedDigitSystemFontOfSize:r86 weight:v3];
    r89 = [(id)r81 setFont:r88];
    r90 = [(id)r81 setTextColor:((r52 == 0) ? r50 : r52)];
    r91 = [(id)r81 setUserInteractionEnabled:0];
    r92 = [(id)r81 sizeThatFits:0];
    r93 = [(id)r81 setFrame:CGRectMake(64, 1, d2, 16)];
    r94 = [(id)r53 addSubview:r81];
    r95 = [(id)r53 setBounds:r81];
    r96 = [(id)r5 addSubview:r53];
    r97 = [[UILabel alloc] init];
    r98 = [(id)r97 setTag:102];
    r99 = [buildChatRowForItem subtitle];
    r100 = [(id)r99 length];
    if (!r100) goto label_0x156a6c;
    r101 = [buildChatRowForItem subtitle];
    goto label_0x156a74;

label_0x156a6c: ;

label_0x156a74: ;
    r102 = [(id)r97 setText:@" "];
    if (!r100) goto label_0x156a88;
    r103 = [UIFont systemFontOfSize:@" " weight:v3];
    r104 = [(id)r97 setFont:r103];
    r105 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r106 = [(id)r97 setTextColor:r105];
    r107 = [(id)r97 setUserInteractionEnabled:0];
    r108 = [(id)r5 addSubview:r97];
    r109 = [buildChatRowForItem isPinned];
    if (!r109) goto label_0x156b88;
    r110 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r111 = [UIImage systemImageNamed:@"pin.fill" withConfiguration:r110];
    r112 = [[UIImageView alloc] initWithImage:r111];
    r113 = [(id)r112 setTag:103];
    r114 = [UIColor colorWithRed:103 green:r110 blue:v4 alpha:v5];
    r115 = [(id)r112 setTintColor:r114];
    r116 = [(id)r112 setContentMode:1];
    r117 = [(id)r112 setUserInteractionEnabled:0];
    r118 = [(id)r5 addSubview:r112];

label_0x156b88: ;
    r119 = [buildChatRowForItem timeText];
    r120 = [(id)r119 length];
    if (!r120) goto label_0x156c24;
    r121 = [[UILabel alloc] init];
    r122 = [(id)r121 setTag:105];
    r123 = [buildChatRowForItem timeText];
    r124 = [(id)r121 setText:r123];
    r125 = [UIFont monospacedDigitSystemFontOfSize:r123 weight:v3];
    r126 = [(id)r121 setFont:r125];
    r127 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r128 = [(id)r121 setTextColor:r127];
    r129 = [(id)r121 setTextAlignment:2];
    r130 = [(id)r121 setUserInteractionEnabled:0];
    r131 = [(id)r5 addSubview:r121];
    r132 = [buildChatRowForItem unreadCount];
    if (r132 < 1) goto label_0x156c78;
    r133 = [[UILabel alloc] init];
    r134 = [(id)r133 setTag:104];
    r135 = [buildChatRowForItem unreadCount];
    if (r135 > 0x63) goto label_0x156cec;
    r136 = [buildChatRowForItem unreadCount];
    r137 = [NSString stringWithFormat:@"%ld"];
    goto label_0x156cf4;
    r138 = [buildChatRowForItem hasUnreadDot];
    if (!r138) goto label_0x156de4;
    r139 = [[UIView alloc] init];
    r140 = [(id)r139 setTag:106];
    r141 = [UIColor colorWithRed:106 green:v3 blue:v4 alpha:v5];
    r142 = [(id)r139 setBackgroundColor:r141];
    r143 = [(id)r139 layer];
    r144 = [(id)r143 setCornerRadius:4];
    goto label_0x156dd4;

label_0x156cec: ;
    r145 = [(id)r139 setText:@"99+"];
    if (r143 > 0x63) goto label_0x156d08;
    r146 = [UIFont monospacedDigitSystemFontOfSize:@"99+" weight:v3];
    r147 = [(id)r139 setFont:r146];
    r148 = [UIColor whiteColor];
    r149 = [(id)r139 setTextColor:r148];
    r150 = [(id)r139 setTextAlignment:1];
    r151 = [buildChatRowForItem isMuted];
    if (!r151) goto label_0x156d80;
    goto label_0x156d9c;

label_0x156d80: ;

label_0x156d9c: ;
    r152 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r153 = [(id)r139 setBackgroundColor:r152];
    r154 = [(id)r139 layer];
    r155 = [(id)r154 setCornerRadius:9];
    r156 = [(id)r139 setClipsToBounds:1];
    r157 = [(id)r139 setUserInteractionEnabled:0];
    r158 = [(id)r5 addSubview:r139];
    r159 = [buildChatRowForItem isMuted];
    if (!r159) goto label_0x156e74;
    r160 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r161 = [UIImage systemImageNamed:@"bell.slash.fill" withConfiguration:r160];
    r162 = [[UIImageView alloc] initWithImage:r161];
    r163 = [(id)r162 setTag:107];
    r164 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r165 = [(id)r162 setTintColor:r164];
    r166 = [(id)r162 setContentMode:1];
    r167 = [(id)r162 setUserInteractionEnabled:0];
    r168 = [(id)r5 addSubview:r162];

label_0x156e74: ;
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r4;
    if (!1) goto label_0x156f5c;
    r169 = [(id)r4 setOnReveal:(v29 - 0xa0)];
    r170 = [(id)r4 setOnLongPress:&local_0xb0];
    r171 = [(id)r4 setRequestSwipeActions:&local_0x80];

label_0x156f5c: ;
    r172 = [UIAction actionWithHandler:&local_0x48];
    r173 = [(id)r5 addAction:r172 forControlEvents:64];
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
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = [self contentView];
    r5 = [(id)r4 bounds];
    r6 = [self->_cardView setFrame:CGRectMake(16, 5, d2, d3)];
    r7 = [self->_headerButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r8 = [self->_iconView setFrame:CGRectMake(16, 17, 18, 18)];
    r9 = [self->_chevronView setFrame:CGRectMake(((d2 + -32) + -32), 19, 14, 14)];
    r10 = [self->_chevronView frame];
    r11 = DY_SDK_CALL(CGRectGetMinX, r10, @selector(layoutSubviews));
    r12 = [(*&(self->_headerUnreadBadge)) isHidden];
    if (!(r12 & 1)) goto label_0x157150;
    r13 = [(*&(self->_headerMutedDot)) isHidden];
    if ((r13 & 1)) goto label_0x157194;
    goto label_0x157178;

label_0x157150: ;
    r14 = [(*&(self->_headerMutedDot)) sizeThatFits:v2];

label_0x157178: ;
    r15 = [(*&(self->_headerMutedDot)) setFrame:CGRectMake(d0, d1, d2, d3)];
    r16 = [(*&(self->_headerMutedDot)) frame];
    r17 = DY_SDK_CALL(CGRectGetMinX, r16);

label_0x157194: ;
    r18 = [self->_titleLabel setFrame:CGRectMake(42, 0.0, d2, d3)];
    r19 = [TKKSConfig shared];
    r20 = [(id)r19 messageGroupingEnabled];
    r21 = [self->_rowsContainer setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r22 = [self->_rowsContainer subviews];
    r23 = [(id)r22 count];
    if (0 >= r23) goto label_0x1575e0;
    r24 = [(id)r22 objectAtIndexedSubscript:0];
    r25 = [(id)r24 setFrame:CGRectMake(0.0, (37 * 64), d2, 64)];
    r26 = [(id)r24 chatContent];
    r27 = [(id)r26 viewWithTag:101];
    r28 = [(id)r26 viewWithTag:102];
    r29 = [(id)r26 viewWithTag:105];
    r30 = [(id)r26 viewWithTag:103];
    r31 = [(id)r26 viewWithTag:104];
    r32 = [(id)r26 viewWithTag:106];
    r33 = [(id)r26 viewWithTag:107];
    if (!r29) goto label_0x1573e4;
    r34 = [(id)r29 sizeThatFits:107];
    r35 = [(id)r29 setFrame:CGRectMake(((0.0 + -16) - d2), 13, d2, 16)];
    r36 = [(id)r29 frame];
    r37 = DY_SDK_CALL(CGRectGetMinX, r36, 107);
    if (!r30) goto label_0x1573b0;
    r38 = [(id)r30 setFrame:CGRectMake(((((0.0 + -16) - d2) + -6) + -13), 14.5, 13, 13)];
    r39 = [(id)r30 frame];
    r40 = DY_SDK_CALL(CGRectGetMinX, r39, 107);

label_0x1573b0: ;
    if (!r31) goto label_0x157418;
    r41 = [(id)r31 sizeThatFits:v2];
    r42 = [(id)r31 setFrame:CGRectMake((d8 - d2), 18, d2, 18)];
    goto label_0x157438;

label_0x1573e4: ;
    if (!r31) goto label_0x15746c;
    r43 = [(id)r31 sizeThatFits:v2];
    r44 = [(id)r31 setFrame:CGRectMake((d8 - d2), 23, d2, 18)];
    goto label_0x15748c;

label_0x157418: ;
    if (!r32) goto label_0x157444;
    r45 = [(id)r32 setFrame:CGRectMake(d0, d1, 8, 8)];

label_0x157438: ;
    r46 = [(id)v0 frame];
    r47 = DY_SDK_CALL(CGRectGetMinX, r46);

label_0x157444: ;
    if (!r33) goto label_0x1574e4;
    r48 = [(id)r33 setFrame:CGRectMake((d9 + -14), d1, 14, 14)];
    r49 = [(id)r33 frame];
    r50 = DY_SDK_CALL(CGRectGetMinX, r49);
    goto label_0x1574e4;

label_0x15746c: ;
    if (!r32) goto label_0x157498;
    r51 = [(id)r32 setFrame:CGRectMake(d0, 28, 8, 8)];

label_0x15748c: ;
    r52 = [(id)v0 frame];
    r53 = DY_SDK_CALL(CGRectGetMinX, r52);

label_0x157498: ;
    if (!r33) goto label_0x1574b8;
    r54 = [(id)r33 setFrame:CGRectMake((d9 + -14), 25, 14, 14)];
    r55 = [(id)r33 frame];
    r56 = DY_SDK_CALL(CGRectGetMinX, r55);

label_0x1574b8: ;
    if (!r30) goto label_0x1574e0;
    r57 = [(id)r30 setFrame:CGRectMake((d9 + -13), d1, 13, 13)];
    r58 = [(id)r30 frame];
    r59 = DY_SDK_CALL(CGRectGetMinX, r58);

label_0x1574e0: ;

label_0x1574e4: ;
    r60 = [(id)r26 viewWithTag:108];
    if (!r60) goto label_0x157570;
    r61 = [(id)r60 bounds];
    r62 = [(id)r27 sizeThatFits:108];
    r63 = [(id)r27 setFrame:CGRectMake(68, 12, d2, 20)];
    r64 = [(id)r27 frame];
    r65 = DY_SDK_CALL(CGRectGetMaxX, r64, 108);
    goto label_0x157588;

label_0x157570: ;

label_0x157588: ;
    r66 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r67 = [(id)r28 setFrame:CGRectMake(68, d1, d2, 17)];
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

// [0x15783c..0x157898]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x157a88..0x157b98]
+ (double)heightForBucket:(id)heightForBucket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageGroupingEnabled];
    if (!(r2 & 1)) goto label_0x157b34;
    r3 = [heightForBucket expanded];
    if (!r3) goto label_0x157b80;
    r4 = [heightForBucket items];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x157b80;
    r6 = [heightForBucket items];
    r7 = [(id)r6 count];
    goto label_0x157b88;

label_0x157b34: ;
    r8 = [(id)v0 items];
    r9 = [(id)r8 count];
    goto label_0x157b88;

label_0x157b80: ;
    return d0;

label_0x157b88: ;
    return (double)DYVal();
}

@end
