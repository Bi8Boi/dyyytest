// ============================================================================
//  TKKSChatTelegramOverlayView.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatTelegramOverlayView : UIView
//  Layout    : Binary Class @ 0x881a60 | Instance Size: 152 bytes
//  Members   : 18 ivars, 18 properties, 48 methods, 4 helper/hook funcs
//  Class Refs: NSArray, NSMutableArray, TKKSConfig, TKKSImageLoader, UIButton, UIColor, UIFont, UIImage (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x12cb98..0x12cbc4] // Refs: UIColor
DYVal hook_or_fn_0x12cb98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x12cbc4..0x12cbc8]
DYVal hook_or_fn_0x12cbc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x12cbc8..0x12cbec]
DYVal hook_or_fn_0x12cbc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x12cbec..0x12cc5c] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x12cbec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), v21, arg3);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg0, r1);
    return r2;
}

#pragma mark - @implementation TKKSChatTelegramOverlayView

@implementation TKKSChatTelegramOverlayView

// [0x12b270..0x12b3e0]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatTelegramOverlayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x12b3d4;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_railButtons = r4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_railGlassViews = r5;
    r6 = hook_or_fn_0x12cc90(((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_railGlassViews, @selector(initWithFrame:), r2);
    ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_namePill = r6;
    r7 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_nameLabel = r7;
    r8 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r2, v3);
    r9 = DYMsg(((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_nameLabel, @selector(setFont:), r8);
    r10 = DYMsg(((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_nameLabel, @selector(setLineBreakMode:), 4);
    r11 = DYMsg(((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_namePill, @selector(contentView));
    r12 = DYMsg(r11, @selector(addSubview:), ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_nameLabel);
    r13 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(namePillTapped));
    r14 = DYMsg(((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_namePill, @selector(addGestureRecognizer:), r13);
    r15 = DYMsg(r1, @selector(addSubview:), ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_namePill);
    r16 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_rail = r16;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_rail, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(r1, @selector(addSubview:), ((TKKSChatTelegramOverlayView *)(id)DYVal(r1))->_rail);

label_0x12b3d4: ;
    return r1;
}

// [0x12b3e0..0x12b42c]
- (void)namePillTapped {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapDetail));
    if (!r1) goto label_0x12b424;
    r2 = DYMsg(self, @selector(onTapDetail));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x12b424: ;
    return;
}

// [0x12b42c..0x12b4c0]
- (id)currentItems {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(expanded));
    if (!r2) goto label_0x12b480;
    r3 = DYMsg(r1, @selector(addObject:), @"close");
    r4 = DYMsg(self, @selector(showCall));
    if (!r4) goto label_0x12b480;
    r5 = DYMsg(r1, @selector(addObject:), @"call");

label_0x12b480: ;
    r6 = DYMsg(r1, @selector(addObject:), @"back");
    r7 = DYMsg(r1, @selector(addObject:), @"avatar");
    r8 = DYMsg(self, @selector(expanded));
    r9 = DYMsg(r1, @selector(addObject:), ((r8 != 0) ? DYVal(@"detail" ) : DYVal(@"more")));
    return r1;
}

// [0x12b4c0..0x12b91c]
- (void)rebuildRailButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x20, local_0x48, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(railGlassViews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0x100), 16);
    if (!r2) goto label_0x12b538;

label_0x12b504: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x12b514;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x12b514: ;
    r4 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r2) goto label_0x12b508;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0x100), 16);
    if (r5) goto label_0x12b504;
    r6 = DYMsg(self, @selector(railButtons));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(self, @selector(railGlassViews));
    r9 = DYMsg(r8, @selector(removeAllObjects));
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(self, @selector(currentItems));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r12) goto label_0x12b8d8;

label_0x12b5c0: ;

label_0x12b5cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x12b5dc;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r15 = DYMsg(r14, @selector(setAccessibilityIdentifier:), (*DYVal(v8))[0]);
    r16 = hook_or_fn_0x12cb98(r15, (*DYVal(v8))[0]);
    r17 = DYMsg(r14, @selector(setTintColor:), r16);
    r18 = DYMsg((*DYVal(v8))[0], @selector(isEqualToString:), @"avatar");
    if (!r18) goto label_0x12b678;
    r19 = DYMsg(r14, @selector(imageView));
    r20 = DYMsg(r19, @selector(setContentMode:), 2);
    r21 = DYMsg(r14, @selector(setClipsToBounds:), 1);
    r22 = DYMsg(self, @selector(avatarImage));
    if (!r22) goto label_0x12b784;
    r23 = DYMsg(self, @selector(avatarImage));
    r24 = DYMsg(r14, @selector(setImage:forState:), r23, 0);
    goto label_0x12b6b0;

label_0x12b678: ;
    r25 = DYMsg(@{@"back": @"chevron.left", @"call": @"phone", @"close": @"xmark", @"detail": @"info.circle", @"more": @"ellipsis"}, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r26 = hook_or_fn_0x12cbec(r25, (*DYVal(v8))[0]);
    r27 = DYMsg(r14, @selector(setImage:forState:), r26, 0);
    r28 = DYMsg(r14, @selector(addTarget:action:forControlEvents:), self, @selector(railButtonTapped:), 64);
    r29 = DYMsg((*DYVal(v8))[0], @selector(isEqualToString:), @"avatar");
    if ((r29 & 1)) goto label_0x12b6e0;
    r30 = DYMsg((*DYVal(v8))[0], @selector(isEqualToString:), @"more");
    if ((r30 & 1)) goto label_0x12b6e0;
    r31 = DYMsg((*DYVal(v8))[0], @selector(isEqualToString:), @"detail");
    if (!r31) goto label_0x12b854;

label_0x12b6e0: ;
    if (0) goto label_0x12b73c;
    r32 = DYMsg(r10, @selector(telegramRailButtonSize));
    r33 = DYMsg(r10, @selector(telegramRailAlpha));
    r34 = hook_or_fn_0x12cc90(r33);
    r35 = DYMsg(self, @selector(rail));
    r36 = DYMsg(r35, @selector(addSubview:), r34);
    r37 = DYMsg(self, @selector(railGlassViews));
    r38 = DYMsg(r37, @selector(addObject:), r34);

label_0x12b73c: ;
    r39 = DYMsg(r34, @selector(contentView));
    r40 = DYMsg(r39, @selector(addSubview:), r14);
    r41 = DYMsg(self, @selector(railButtons));
    r42 = DYMsg(r41, @selector(addObject:), r14);
    if ((0 + 1) < r12) goto label_0x12b5cc;
    goto label_0x12b8c8;

label_0x12b784: ;
    r43 = hook_or_fn_0x12cbec(@"person.crop.circle");
    r44 = DYMsg(r14, @selector(setImage:forState:), r43, 0);
    r45 = DYMsg(self, @selector(avatarURL));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x12b6b0;
    *&local_0x48 = /* weak */ r14;
    r47 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r48 = DYMsg(self, @selector(avatarURL));
    r49 = DYMsg(r14, @selector(imageView));
    r50 = DYMsg(r47, @selector(loadURL:placeholder:title:intoImageView:completion:), r48, 0, 0, r49, &local_0x20);
    goto label_0x12b6b0;

label_0x12b854: ;
    r51 = DYMsg(r10, @selector(telegramRailButtonSize));
    r52 = DYMsg(r10, @selector(telegramRailAlpha));
    r53 = hook_or_fn_0x12cc90(r52);
    r54 = DYMsg(r53, @selector(contentView));
    r55 = DYMsg(r54, @selector(addSubview:), r14);
    r56 = DYMsg(self, @selector(rail));
    r57 = DYMsg(r56, @selector(addSubview:), r53);
    r58 = DYMsg(self, @selector(railGlassViews));
    r59 = DYMsg(r58, @selector(addObject:), r53);
    goto label_0x12b754;
    r60 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r60) goto label_0x12b5c0;
    if (stack_chk_guard != v8) goto label_0x12b8f8;
    return;

label_0x12b8f8: ;
    goto label_0x12b90c;
    goto label_0x12b918;
    r61 = __Unwind_Resume(&local_0x48);

label_0x12b508: ;
label_0x12b538: ;
label_0x12b5dc: ;
label_0x12b6b0: ;
label_0x12b754: ;
label_0x12b8c8: ;
label_0x12b8d8: ;
label_0x12b90c: ;
label_0x12b918: ;
    return;
}

// [0x12b91c..0x12bb90]
- (void)railButtonTapped:(id)railButtonTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x28, local_0x50, local_0x80, local_0xb8;
    DYVal v2, v5, v6, v7;
    r1 = DYMsg(railButtonTapped, @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(isEqualToString:), @"more");
    if ((r2 & 1)) goto label_0x12b964;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"close");
    if (!r3) goto label_0x12bac4;

label_0x12b964: ;
    r4 = DYMsg(self, @selector(expanded));
    r5 = DYMsg(self, @selector(setExpanded:), v2);
    r6 = DYMsg(self, @selector(rebuildRailButtons));
    r7 = DYMsg(self, @selector(setNeedsLayout));
    r8 = DYMsg(self, @selector(layoutIfNeeded));

label_0x12b9cc: ;
    r9 = DYMsg(self, @selector(railGlassViews));
    r10 = DYMsg(r9, @selector(count));
    if (0 >= r10) goto label_0x12ba78;
    r11 = DYMsg(self, @selector(railGlassViews));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(r12, @selector(setAlpha:), 0.0);
    r14 = DYCallSDK(CGAffineTransformMakeScale, r13, 0);
    r15 = DYCallSDK(CGAffineTransformMakeTranslation, r14, 0);
    r16 = DYCallSDK(CGAffineTransformConcat, &local_0x80, &local_0x50, 0);
    r17 = DYMsg(r12, @selector(setTransform:), &local_0x80);
    r18 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x28, 0, v5, v6, v7, &local_0xb8);
    goto label_0x12b9cc;

label_0x12ba78: ;
    r19 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x12bac4: ;
    r20 = DYMsg(r1, @selector(isEqualToString:), @"call");
    if (!r20) goto label_0x12bb00;
    r21 = DYMsg(self, @selector(onTapCall));
    if (!r21) goto label_0x12bab4;
    r22 = DYMsg(self, @selector(onTapCall));
    goto label_0x12bb84;

label_0x12bb00: ;
    r23 = DYMsg(r1, @selector(isEqualToString:), @"back");
    if (!r23) goto label_0x12bb3c;
    r24 = DYMsg(self, @selector(onTapBack));
    if (!r24) goto label_0x12bab4;
    r25 = DYMsg(self, @selector(onTapBack));
    goto label_0x12bb84;

label_0x12bb3c: ;
    r26 = DYMsg(r1, @selector(isEqualToString:), @"avatar");
    if ((r26 & 1)) goto label_0x12bb5c;
    r27 = DYMsg(r1, @selector(isEqualToString:), @"detail");
    if (!r27) goto label_0x12bab4;

label_0x12bb5c: ;
    r28 = DYMsg(self, @selector(onTapDetail));
    if (!r28) goto label_0x12bab4;
    r29 = DYMsg(self, @selector(onTapDetail));
    (r29[0x10])(r29);
    return;
    goto label_0x12bab4;

label_0x12bab4: ;
label_0x12bb84: ;
    return;
}

// [0x12bb90..0x12bc88]
- (void)restoreStreakView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(streakView));
    if (!r1) goto label_0x12bc7c;
    r2 = DYMsg(r1, @selector(superview));
    r3 = DYMsg(self, @selector(namePill));
    r4 = DYMsg(r3, @selector(contentView));
    if (r2 != r4) goto label_0x12bc7c;
    r5 = DYMsg(self, @selector(streakOriginalInteraction));
    r6 = DYMsg(r1, @selector(setUserInteractionEnabled:), r5);
    r7 = DYMsg(self, @selector(streakOriginalTranslates));
    r8 = DYMsg(r1, @selector(setTranslatesAutoresizingMaskIntoConstraints:), r7);
    r9 = DYMsg(self, @selector(streakOriginalSuperview));
    if (!r9) goto label_0x12bc74;
    r10 = DYMsg(self, @selector(streakOriginalIndex));
    r11 = DYMsg(r9, @selector(subviews));
    r12 = DYMsg(r11, @selector(count));
    r13 = DYMsg(r9, @selector(insertSubview:atIndex:), r1, ((r10 < r12) ? DYVal(r10 ) : DYVal(r12)));
    r14 = DYMsg(self, @selector(streakOriginalFrame));
    r15 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x12bc78;
    r16 = DYMsg(r1, @selector(removeFromSuperview));

label_0x12bc7c: ;
    return;

label_0x12bc74: ;
label_0x12bc78: ;
    return;
}

// [0x12bc88..0x12be5c]
- (void)adoptStreakView:(id)adoptStreakView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0;
    DYVal v2, v30;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramSparkEnabled));
    if (!adoptStreakView) goto label_0x12bdb0;
    if (!r2) goto label_0x12bdb0;
    r3 = DYMsg(adoptStreakView, @selector(isHidden));
    if ((r3 & 1)) goto label_0x12bdb0;
    r4 = DYMsg(adoptStreakView, @selector(alpha));
    if (adoptStreakView <= 0.05) goto label_0x12bdb0;
    r5 = DYMsg(adoptStreakView, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, adoptStreakView);
    if (adoptStreakView <= 4) goto label_0x12bdb0;
    r7 = DYMsg(adoptStreakView, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, adoptStreakView);
    if (adoptStreakView <= 4) goto label_0x12bdb0;
    r9 = DYMsg(adoptStreakView, @selector(superview));
    r10 = DYMsg(self, @selector(namePill));
    r11 = DYMsg(r10, @selector(contentView));
    r12 = DYMsg(self, @selector(setStreakView:), adoptStreakView);
    if (r9 == r11) goto label_0x12bdb8;
    r13 = DYMsg(adoptStreakView, @selector(superview));
    r14 = DYMsg(self, @selector(setStreakOriginalSuperview:), r13);
    r15 = DYMsg(adoptStreakView, @selector(superview));
    if (!r15) goto label_0x12bdc8;
    r16 = DYMsg(adoptStreakView, @selector(superview));
    r17 = DYMsg(r16, @selector(subviews));
    r18 = DYMsg(r17, @selector(indexOfObject:), adoptStreakView);
    goto label_0x12bdcc;

label_0x12bdb0: ;
    r19 = DYMsg(self, @selector(restoreStreakView));
    return;

label_0x12bdc8: ;

label_0x12bdcc: ;
    r20 = DYMsg(self, @selector(setStreakOriginalIndex:), v2);
    if (!r15) goto label_0x12bde0;
    r21 = DYMsg(adoptStreakView, @selector(frame));
    r22 = DYMsg(self, @selector(setStreakOriginalFrame:), v2);
    r23 = DYMsg(adoptStreakView, @selector(isUserInteractionEnabled));
    r24 = DYMsg(self, @selector(setStreakOriginalInteraction:), r23);
    r25 = DYMsg(adoptStreakView, @selector(translatesAutoresizingMaskIntoConstraints));
    r26 = DYMsg(self, @selector(setStreakOriginalTranslates:), r25);
    r27 = DYMsg(adoptStreakView, @selector(setUserInteractionEnabled:), 0);
    r28 = DYMsg(adoptStreakView, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 1);
    r29 = DYMsg(adoptStreakView, @selector(setAutoresizingMask:), 0);
    r30 = DYMsg(adoptStreakView, @selector(setTransform:), &local_0x0);
    r31 = DYMsg(self, @selector(namePill));
    r32 = DYMsg(r31, @selector(contentView));
    r33 = DYMsg(r32, @selector(addSubview:), adoptStreakView);
    goto label_0x12bdb8;

label_0x12bdb8: ;
label_0x12bde0: ;
    return;
}

// [0x12be5c..0x12bfa0]
- (void)updateWithTitle:(id)title avatarImage:(id)avatarImage avatarURL:(id)avatarURL showCallButton:(BOOL)showCallButton streakView:(id)streakView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(title, @selector(length));
    r2 = DYMsg(self, @selector(nameLabel));
    r3 = DYMsg(r2, @selector(setText:), ((r1 == 0) ? DYVal(@"聊天" ) : DYVal(title)));
    r4 = DYMsg(self, @selector(showCall));
    if (showCallButton == r4) goto label_0x12bed8;
    goto label_0x12bf28;

label_0x12bed8: ;
    r5 = DYMsg(self, @selector(avatarImage));
    if (avatarImage == r5) goto label_0x12bef8;
    goto label_0x12bf24;

label_0x12bef8: ;
    r6 = DYMsg(self, @selector(avatarURL));
    r7 = DYMsg(avatarURL, @selector(isEqualToString:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));

label_0x12bf28: ;
    r8 = DYMsg(self, @selector(setShowCall:), showCallButton);
    if (!avatarImage) goto label_0x12bf40;
    r9 = DYMsg(self, @selector(setAvatarImage:), avatarImage);
    r10 = DYMsg(avatarURL, @selector(length));
    if (!r10) goto label_0x12bf50;
    r11 = DYMsg(self, @selector(setAvatarURL:), avatarURL);

label_0x12bf50: ;
    if ((1 & 1)) goto label_0x12bf70;
    r12 = DYMsg(self, @selector(railButtons));
    r13 = DYMsg(r12, @selector(count));
    if (r13) goto label_0x12bf78;

label_0x12bf70: ;
    r14 = DYMsg(self, @selector(rebuildRailButtons));
    r15 = DYMsg(self, @selector(adoptStreakView:), streakView);
    r16 = DYMsg(self, @selector(refreshAppearance));
    r17 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x12bf24: ;
label_0x12bf40: ;
label_0x12bf78: ;
    return;
}

// [0x12bfa0..0x12c194]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v3, v30, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramNamePillEnabled));
    r3 = DYMsg(self, @selector(namePill));
    r4 = DYMsg(r3, @selector(setHidden:), v2);
    r5 = DYMsg(r1, @selector(telegramRailEnabled));
    r6 = DYMsg(self, @selector(rail));
    r7 = DYMsg(r6, @selector(setHidden:), v2);
    r8 = DYMsg(r1, @selector(telegramNamePillAlpha));
    r9 = DYMsg(self, @selector(namePill));
    r10 = DYMsg(r9, @selector(setTintAlpha:), v2);
    r11 = DYMsg(r1, @selector(telegramNamePillAlpha));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r13 = DYMsg(self, @selector(namePill));
    r14 = DYMsg(r13, @selector(setReadabilityFillColor:), r12);
    r15 = hook_or_fn_0x12cb98(r12, v30, r12);
    r16 = DYMsg(self, @selector(nameLabel));
    r17 = DYMsg(r16, @selector(setTextColor:), r15);
    r18 = DYMsg(self, @selector(railGlassViews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r19) goto label_0x12c174;

label_0x12c100: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x12c110;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg(r1, @selector(telegramRailAlpha));
    r22 = DYMsg((*DYVal(v8))[0], @selector(setTintAlpha:), v2);
    r23 = DYMsg(r1, @selector(telegramRailAlpha));
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r25 = DYMsg((*DYVal(v8))[0], @selector(setReadabilityFillColor:), r24);
    if ((0 + 1) < r19) goto label_0x12c104;
    r26 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r26) goto label_0x12c100;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x12c190;
    return;

label_0x12c190: ;

label_0x12c104: ;
label_0x12c110: ;
label_0x12c174: ;
    return;
}

// [0x12c194..0x12c784]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x110, local_0x190, local_0x210, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v8;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatTelegramOverlayView")), @selector(layoutSubviews));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(safeAreaInsets));
    if (d0 <= 10) goto label_0x12c20c;
    r6 = DYMsg(self, @selector(safeAreaInsets));
    goto label_0x12c214;

label_0x12c20c: ;

label_0x12c214: ;
    r7 = DYMsg(self, @selector(streakView));
    r8 = DYMsg(r7, @selector(superview));
    r9 = DYMsg(self, @selector(namePill));
    r10 = DYMsg(r9, @selector(contentView));
    if (r8 == r10) goto label_0x12c264;
    goto label_0x12c278;

label_0x12c264: ;
    r11 = DYMsg(self, @selector(streakView));
    if (!r11) goto label_0x12c2b0;
    r12 = DYMsg(r11, @selector(bounds));
    if (d2 <= 8) goto label_0x12c2b8;
    r13 = DYMsg(r11, @selector(intrinsicContentSize));
    goto label_0x12c2b8;

label_0x12c2b8: ;
    r14 = DYMsg(self, @selector(nameLabel));
    r15 = DYMsg(r14, @selector(sizeThatFits:), v2);
    r16 = DYMsg(self, @selector(namePill));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(14, (96 + 40), 40, d3));
    r18 = DYMsg(self, @selector(namePill));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 23);
    r20 = DYMsg(self, @selector(nameLabel));
    if (!(r11 != 0)) goto label_0x12c400;
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(20, 6, 40, 26));
    r22 = DYMsg(r11, @selector(setBounds:), v2);
    r23 = DYMsg(r11, @selector(setFrame:), CGRectMake(20, (((22 - d9) * 0.5) + 34), 40, 26));
    goto label_0x12c418;

label_0x12c400: ;
    r24 = DYMsg(r20, @selector(setFrame:), CGRectMake(20, 0.0, d2, 46));

label_0x12c418: ;
    r25 = DYMsg(r2, @selector(telegramRailButtonSize));
    r26 = DYMsg(self, @selector(expanded));
    r27 = DYMsg(self, @selector(railGlassViews));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x210, 16);
    if (!r28) goto label_0x12c50c;

label_0x12c494: ;

label_0x12c498: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x12c4a8;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x12c4a8: ;
    r30 = DYMsg(v8[0], @selector(contentView));
    r31 = DYMsg(r30, @selector(subviews));
    r32 = DYMsg(r31, @selector(count));
    if ((0 + 1) < r28) goto label_0x12c498;
    r33 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x210, 16);
    if (r33) goto label_0x12c494;
    goto label_0x12c510;

label_0x12c50c: ;
    r34 = DYMsg(r2, @selector(telegramRailSide));
    r35 = DYMsg(self, @selector(rail));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(((d14 - d8) + -10), -10, d2, d3));
    r37 = DYMsg(self, @selector(railGlassViews));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x190, 16);
    if (!r38) goto label_0x12c760;

label_0x12c5bc: ;

label_0x12c5c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x12c5d0;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x12c5d0: ;
    r40 = DYMsg(v8[0], @selector(contentView));
    r41 = DYMsg(r40, @selector(subviews));
    r42 = DYMsg(r41, @selector(count));
    r43 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r44 = DYMsg(v8[0], @selector(setCornerRadius:), 0.0);
    r45 = DYMsg(v8[0], @selector(contentView));
    r46 = DYMsg(r45, @selector(subviews));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x110, 16);
    if (!r47) goto label_0x12c734;

label_0x12c668: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x12c678;
    r48 = DYCallSDK(objc_enumerationMutation, r46);

label_0x12c678: ;
    r49 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r49);
    if (!(r50 & 1)) goto label_0x12c718;
    r51 = DYMsg(v8[0], @selector(accessibilityIdentifier));
    r52 = DYMsg(r51, @selector(isEqualToString:), @"avatar");
    if (!r52) goto label_0x12c6e4;
    r53 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(3, 3, d2, d3));
    r54 = DYMsg(v8[0], @selector(layer));
    r55 = DYMsg(r54, @selector(setCornerRadius:), 3);
    goto label_0x12c714;

label_0x12c6e4: ;
    if (r42 < 2) goto label_0x12c704;
    goto label_0x12c710;

label_0x12c704: ;

label_0x12c710: ;
    r56 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((0 + 1) < r47) goto label_0x12c66c;
    r57 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x110, 16);
    if (r57) goto label_0x12c668;

label_0x12c734: ;
    if ((r54 + 1) < v8) goto label_0x12c5c0;
    r58 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x190, 16);
    if (r58) goto label_0x12c5bc;
    if (stack_chk_guard != v8) goto label_0x12c780;
    return;

label_0x12c780: ;

label_0x12c278: ;
label_0x12c2b0: ;
label_0x12c510: ;
label_0x12c66c: ;
label_0x12c714: ;
label_0x12c718: ;
label_0x12c760: ;
    return;
}

// [0x12c784..0x12c8a4]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48, local_0x58;
    DYVal stack_chk_guard, v0, v3, v8;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x12c7c4;
    r2 = DYMsg(self, @selector(alpha));
    if (hitTest <= 0.02) goto label_0x12c7cc;

label_0x12c7c4: ;
    goto label_0x12c87c;
    r3 = DYMsg(self, @selector(rail));
    r4 = DYMsg(self, @selector(namePill));
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 2);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r6) goto label_0x12c86c;

label_0x12c820: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x12c830;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r8 & 1)) goto label_0x12c858;
    r9 = DYMsg(self, @selector(convertPoint:toView:), (*DYVal(v8))[0], v3);
    r10 = DYMsg((*DYVal(v8))[0], @selector(hitTest:withEvent:), hitTest, v3);
    if (r10) goto label_0x12c874;
    if ((0 + 1) < r6) goto label_0x12c824;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r11) goto label_0x12c820;

label_0x12c86c: ;
    goto label_0x12c878;

label_0x12c874: ;
    if (stack_chk_guard != v8) goto label_0x12c8a0;
    return v0;

label_0x12c8a0: ;

label_0x12c7cc: ;
label_0x12c824: ;
label_0x12c830: ;
label_0x12c858: ;
label_0x12c878: ;
label_0x12c87c: ;
    return (id)DYVal();
}

// [0x12c8a4..0x12c8b0]
- (id /* block */)onTapBack {
    return self->_onTapBack;
}

// [0x12c8b0..0x12c8bc]
- (void)setOnTapBack:(id /* block */)onTapBack {
    self->_onTapBack = onTapBack;
    return;
}

// [0x12c8bc..0x12c8c8]
- (id /* block */)onTapCall {
    return self->_onTapCall;
}

// [0x12c8c8..0x12c8d4]
- (void)setOnTapCall:(id /* block */)onTapCall {
    self->_onTapCall = onTapCall;
    return;
}

// [0x12c8d4..0x12c8e0]
- (id /* block */)onTapDetail {
    return self->_onTapDetail;
}

// [0x12c8e0..0x12c8ec]
- (void)setOnTapDetail:(id /* block */)onTapDetail {
    self->_onTapDetail = onTapDetail;
    return;
}

// [0x12c8ec..0x12c8f8]
- (id)namePill {
    return self->_namePill;
}

// [0x12c8f8..0x12c924]
- (void)setNamePill:(id)namePill {
    self->_namePill = namePill;
    return;
}

// [0x12c924..0x12c930]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x12c930..0x12c95c]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x12c95c..0x12c968]
- (id)rail {
    return self->_rail;
}

// [0x12c968..0x12c994]
- (void)setRail:(id)rail {
    self->_rail = rail;
    return;
}

// [0x12c994..0x12c9a0]
- (id)railButtons {
    return self->_railButtons;
}

// [0x12c9a0..0x12c9cc]
- (void)setRailButtons:(id)railButtons {
    self->_railButtons = railButtons;
    return;
}

// [0x12c9cc..0x12c9d8]
- (id)railGlassViews {
    return self->_railGlassViews;
}

// [0x12c9d8..0x12ca04]
- (void)setRailGlassViews:(id)railGlassViews {
    self->_railGlassViews = railGlassViews;
    return;
}

// [0x12ca04..0x12ca10]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x12ca10..0x12ca1c]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x12ca1c..0x12ca28]
- (BOOL)showCall {
    return self->_showCall;
}

// [0x12ca28..0x12ca34]
- (void)setShowCall:(BOOL)showCall {
    self->_showCall = showCall;
    return;
}

// [0x12ca34..0x12ca50]
- (id)streakView {
    return self->_streakView;
}

// [0x12ca50..0x12ca60]
- (void)setStreakView:(id)streakView {
    self->_streakView = streakView;
    return;
}

// [0x12ca60..0x12ca7c]
- (id)streakOriginalSuperview {
    return self->_streakOriginalSuperview;
}

// [0x12ca7c..0x12ca8c]
- (void)setStreakOriginalSuperview:(id)streakOriginalSuperview {
    self->_streakOriginalSuperview = streakOriginalSuperview;
    return;
}

// [0x12ca8c..0x12ca98]
- (NSUInteger)streakOriginalIndex {
    return self->_streakOriginalIndex;
}

// [0x12ca98..0x12caa4]
- (void)setStreakOriginalIndex:(NSUInteger)streakOriginalIndex {
    self->_streakOriginalIndex = streakOriginalIndex;
    return;
}

// [0x12caa4..0x12cab0]
- (CGRect)streakOriginalFrame {
    return self->_streakOriginalFrame;
}

// [0x12cab0..0x12cabc]
- (void)setStreakOriginalFrame:(CGRect)streakOriginalFrame {
    self->_streakOriginalFrame = streakOriginalFrame;
    return;
}

// [0x12cabc..0x12cac8]
- (BOOL)streakOriginalInteraction {
    return self->_streakOriginalInteraction;
}

// [0x12cac8..0x12cad4]
- (void)setStreakOriginalInteraction:(BOOL)streakOriginalInteraction {
    self->_streakOriginalInteraction = streakOriginalInteraction;
    return;
}

// [0x12cad4..0x12cae0]
- (BOOL)streakOriginalTranslates {
    return self->_streakOriginalTranslates;
}

// [0x12cae0..0x12caec]
- (void)setStreakOriginalTranslates:(BOOL)streakOriginalTranslates {
    self->_streakOriginalTranslates = streakOriginalTranslates;
    return;
}

// [0x12caec..0x12caf8]
- (id)avatarImage {
    return self->_avatarImage;
}

// [0x12caf8..0x12cb24]
- (void)setAvatarImage:(id)avatarImage {
    self->_avatarImage = avatarImage;
    return;
}

// [0x12cb24..0x12cb30]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x12cb30..0x12cb3c]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}


@end
