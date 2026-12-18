// ============================================================================
//  TKKSProfileShortcutsView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileShortcutsView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x882758 | Instance Size: 120 bytes
//  Members   : 15 ivars, 19 properties, 47 methods, 4 helper/hook funcs
//  Pref Keys : tkks.profile.shortcuts.position.v1
//  Class Refs: NSArray, NSDictionary, NSMutableArray, NSNumber, NSUserDefaults, TKKSProfileShortcutPill, UIButton, UIColor (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x173708..0x17370c]
DYVal hook_or_fn_0x173708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x17370c..0x173770]
DYVal hook_or_fn_0x17370c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(pinnedScroll));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(allFunctions));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x173770..0x17379c]
DYVal hook_or_fn_0x173770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0;
    return DYMsg(arg1, @selector(setFrame:), CGRectMake(0.0, (arg0[0x20] * d0), 118, 44));
}

// [0x17379c..0x1738b0]
DYVal hook_or_fn_0x17379c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v20, v23;
    r1 = DYMsg(v23, @selector(objectForKeyedSubscript:), arg1);
    r2 = DYMsg(v20, @selector(makeShortcutPill:symbol:action:), arg1, ((r1 == 0) ? DYVal(@"square.grid.2x2" ) : DYVal(r1)), @selector(selectPinnedShortcut:));
    r3 = DYMsg(r2, @selector(button));
    r4 = DYMsg(r3, @selector(setTag:), arg2);
    r5 = DYMsg(r2, @selector(button));
    r6 = DYMsg(r5, @selector(titleLabel));
    r7 = DYMsg(r6, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r8 = DYMsg(r2, @selector(button));
    r9 = DYMsg(r8, @selector(titleLabel));
    r10 = DYMsg(r9, @selector(setMinimumScaleFactor:), 1);
    r11 = DYMsg(arg0[0x20], @selector(pinnedScroll));
    r12 = DYMsg(r11, @selector(addSubview:), r2);
    r13 = DYMsg(arg0[0x30], @selector(addObject:), r2);
    return r2;
}

#pragma mark - @implementation TKKSProfileShortcutsView

@implementation TKKSProfileShortcutsView

// [0x1720bc..0x172330] // Keys: tkks.profile.shortcuts.position.v1
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v1, w0;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileShortcutsView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x172320;
    r2 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(dictionaryForKey:), @"tkks.profile.shortcuts.position.v1");
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"left");
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"left");
    if (!(r7 & 1)) goto label_0x172150;
    r8 = DYMsg(r5, @selector(boolValue));
    goto label_0x172154;

label_0x172150: ;

label_0x172154: ;
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_onLeftEdge = w0;
    r9 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"height");
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"height");
    if (!(r11 & 1)) goto label_0x172198;
    r12 = DYMsg(r9, @selector(doubleValue));
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_heightFraction = 1;
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_pinnedTitles = NSArray0__struct;
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_pinnedPills = NSArray0__struct;
    r13 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.0, d2, d3));
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_pinnedScroll = r13;
    r14 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_pinnedScroll, @selector(setContentInsetAdjustmentBehavior:), 2);
    r15 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_pinnedScroll, @selector(setHidden:), 1);
    r16 = DYMsg(r1, @selector(addSubview:), ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_pinnedScroll);
    r17 = DYMsg(r1, @selector(makeShortcutPill:symbol:action:), @"全部功能", @"square.grid.2x2", @selector(selectAllFunctions));
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_allFunctions = r17;
    r18 = DYMsg(r1, @selector(addSubview:), ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_allFunctions);
    r19 = DYMsg(r1, @selector(makeShortcutPill:symbol:action:), @"功能", @"square.grid.2x2", @selector(toggleShortcuts));
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_trigger = r19;
    r20 = DYMsg(r1, @selector(addSubview:), ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_trigger);
    r21 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_trigger, @selector(button));
    r22 = DYMsg(r21, @selector(setAccessibilityHint:), @"轻点展开，长按可拖动");
    r23 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_allFunctions, @selector(setHidden:), 1);
    r24 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(moveShortcut:));
    r25 = DYMsg(r24, @selector(setMinimumPressDuration:), r1);
    r26 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_trigger, @selector(button));
    r27 = DYMsg(r26, @selector(addGestureRecognizer:), r24);
    r28 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(collapseShortcuts));
    ((TKKSProfileShortcutsView *)(id)DYVal(r1))->_outsideTap = r28;
    r29 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_outsideTap, @selector(setDelegate:), r1);
    r30 = DYMsg(((TKKSProfileShortcutsView *)(id)DYVal(r1))->_outsideTap, @selector(setCancelsTouchesInView:), 0);
    r31 = DYMsg(r1, @selector(applyShortcutsLightBackdrop:), 1);
    return r1;

label_0x172198: ;
label_0x172320: ;
    return (id)DYVal();
}

// [0x172330..0x172490]
- (id)makeShortcutPill:(id)makeShortcutPill symbol:(id)symbol action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(r1, @selector(setTitle:forState:), makeShortcutPill, 0);
    r3 = DYMsg(self, @selector(shortcutSymbol:), symbol);
    r4 = DYMsg(r1, @selector(setImage:forState:), r3, 0);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r3, 0);
    r6 = DYMsg(r1, @selector(titleLabel));
    r7 = DYMsg(r6, @selector(setFont:), r5);
    r8 = DYMsg(r1, @selector(setContentEdgeInsets:), r5);
    r9 = DYMsg(r1, @selector(setImageEdgeInsets:), r5);
    r10 = DYMsg(r1, @selector(setTitleEdgeInsets:), r5);
    r11 = DYMsg(r1, @selector(setAccessibilityLabel:), makeShortcutPill);
    r12 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, action, 64);
    r13 = DYMsg(DYMsg(objc_getClass("TKKSProfileShortcutPill"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self, action);
    r14 = DYMsg(r13, @selector(contentView));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(r1, @selector(setFrame:), CGRectMake(22, 0.1, 0.0, -4));
    r17 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r18 = DYMsg(r13, @selector(contentView));
    r19 = DYMsg(r18, @selector(addSubview:), r1);
    r20 = DYMsg(r13, @selector(setButton:), r1);
    return r13;
}

// [0x172490..0x1724f8]
- (id)shortcutSymbol:(id)shortcutSymbol {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), shortcutSymbol, r1);
    return r2;
}

// [0x1724f8..0x172688]
- (void)applyShortcutsLightBackdrop:(BOOL)applyShortcutsLightBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48, local_0x58;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = DYMsg(self, @selector(setShortcutsLightBackdrop:), applyShortcutsLightBackdrop);
    r2 = DYMsg(self, @selector(overrideUserInterfaceStyle));
    if (r2 == ((applyShortcutsLightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x172538;
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((applyShortcutsLightBackdrop != 0) ? 1 : (1 + 1)));

label_0x172538: ;
    if (!(applyShortcutsLightBackdrop & 1)) goto label_0x172570;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x17257c;

label_0x172570: ;
    r5 = DYMsg(v0, @selector(whiteColor));
    r6 = hook_or_fn_0x13eb58(r5, 2);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 2);
    r8 = DYMsg(self, @selector(pinnedPills));
    r9 = DYMsg(r7, @selector(arrayByAddingObjectsFromArray:), r8);
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r10) goto label_0x17266c;

label_0x172600: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x172610;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(button));
    r13 = DYMsg(r12, @selector(tintColor));
    r14 = DYMsg(r13, @selector(isEqual:), r6);
    if ((r14 & 1)) goto label_0x172650;
    r15 = DYMsg(r12, @selector(setTintColor:), r6);
    r16 = DYMsg(r12, @selector(setTitleColor:forState:), r6, 0);
    if ((0 + 1) < r10) goto label_0x172604;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r17) goto label_0x172600;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x172684;
    return;

label_0x172684: ;

label_0x17257c: ;
label_0x172604: ;
label_0x172610: ;
label_0x172650: ;
label_0x17266c: ;
    return;
}

// [0x172688..0x17280c]
- (void)loadPinnedShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x40, local_0x8, local_0x88;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(shortcutTitlesProvider));
    if (!r1) goto label_0x1726e4;
    r2 = DYMsg(self, @selector(shortcutTitlesProvider));
    r3 = (r2[0x10])(r2, _cmd);
    goto label_0x1726e8;
    r4 = DYMsg(self, @selector(pinnedTitles));
    r5 = DYMsg(NSArray0__struct, @selector(isEqualToArray:), r4);
    if ((r5 & 1)) goto label_0x1727e4;
    r6 = DYMsg(self, @selector(pinnedPills));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (!r7) goto label_0x17275c;

label_0x17272c: ;
    if ((*DYVal(v8)) == (*r2[0x10])) goto label_0x17273c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x17273c: ;
    r9 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r7) goto label_0x172730;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x88, 16);
    if (r10) goto label_0x17272c;
    r11 = DYMsg(self, @selector(setPinnedTitles:), NSArray0__struct);
    r12 = NSArray0__struct.count;
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r12);
    r14 = DYMsg(NSArray0__struct, @selector(enumerateObjectsUsingBlock:), &local_0x8);
    r15 = DYMsg(self, @selector(setPinnedPills:), r13);
    r16 = DYMsg(self, @selector(shortcutsLightBackdrop));
    r17 = DYMsg(self, @selector(applyShortcutsLightBackdrop:), r16);
    if (stack_chk_guard != @{@"常访问的人": @"person.crop.circle", @"我的群聊": @"bubble.left.and.bubble.right", @"我的订单": @"cart", @"我的钱包": @"wallet.pass", @"稍后再看": @"play.rectangle", @"观看历史": @"clock"}) goto label_0x172808;
    return;

label_0x172808: ;

label_0x1726e4: ;
label_0x1726e8: ;
label_0x172730: ;
label_0x17275c: ;
label_0x1727e4: ;
    return;
}

// [0x17280c..0x172878]
- (void)willMoveToSuperview:(id)willMoveToSuperview {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(superview));
    r2 = DYMsg(self, @selector(outsideTap));
    r3 = DYMsg(r1, @selector(removeGestureRecognizer:), r2);
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileShortcutsView")), @selector(willMoveToSuperview:), willMoveToSuperview);
    return;
}

// [0x172878..0x1728d4]
- (void)didMoveToSuperview {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileShortcutsView")), @selector(didMoveToSuperview));
    r2 = DYMsg(self, @selector(superview));
    r3 = DYMsg(self, @selector(outsideTap));
    r4 = DYMsg(r2, @selector(addGestureRecognizer:), r3);
    return;
}

// [0x1728d4..0x172918]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileShortcutsView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    return ((r1 == self) ? DYVal(0 ) : DYVal(r1));
}

// [0x172918..0x172978]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(menuExpanded));
    if (!r1) goto label_0x172940;
    r2 = DYMsg(self, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x172948;

label_0x172940: ;
    goto label_0x172968;

label_0x172948: ;
    r3 = DYMsg(shouldReceiveTouch, @selector(view));
    r4 = DYMsg(r3, @selector(isDescendantOfView:), 0);
    return 0;

label_0x172968: ;
    return (BOOL)DYVal();
}

// [0x172978..0x172a80]
- (CGRect)shortcutSafeRegion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3, v30;
    double d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(safeAreaInsets));
    r3 = DYCallSDK(CGRectGetMaxY, r2, v30);
    r4 = DYMsg(self, @selector(window));
    if (!r4) goto label_0x172a28;
    r5 = DYMsg(r4, @selector(safeAreaLayoutGuide));
    r6 = DYMsg(r5, @selector(layoutFrame));
    r7 = DYCallSDK(CGRectGetMaxY, r5, v30);
    r8 = DYMsg(self, @selector(convertPoint:fromView:), r4, v3);
    goto label_0x172a34;

label_0x172a28: ;
    r9 = DYCallSDK(CGRectGetMinY);
    r10 = DYCallSDK(CGRectGetMinX, r9);
    r11 = DYCallSDK(CGRectGetWidth, r10);
    return CGRectMake(((d12 + -54) - (-54 + 54)), 44, d2, d3);

label_0x172a34: ;
    return (CGRect)DYVal();
}

// [0x172a80..0x172e0c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x28;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileShortcutsView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(shortcutSafeRegion));
    r3 = DYCallSDK(CGRectGetMaxX, r2, @selector(layoutSubviews));
    r4 = DYCallSDK(CGRectGetMaxY, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(onLeftEdge));
    if (!r5) goto label_0x172b0c;
    r6 = DYCallSDK(CGRectGetMinX, r5, @selector(layoutSubviews));

label_0x172b0c: ;
    r7 = DYCallSDK(CGRectGetMinY);
    r8 = DYMsg(self, @selector(heightFraction));
    r9 = DYCallSDK(CGRectGetMinY, r8);
    r10 = DYMsg(self, @selector(draggingShortcut));
    if (!r10) goto label_0x172ba0;
    r11 = DYCallSDK(CGRectGetMinX, r10);
    r12 = DYMsg(self, @selector(dragOrigin));
    r13 = DYCallSDK(CGRectGetMinY, r12);
    r14 = DYMsg(self, @selector(dragOrigin));
    goto label_0x172bac;

label_0x172ba0: ;

label_0x172bac: ;
    r15 = DYMsg(self, @selector(pinnedPills));
    r16 = DYMsg(r15, @selector(count));
    r17 = DYMsg(self, @selector(menuExpanded));
    if (!r17) goto label_0x172c40;
    r18 = DYCallSDK(CGRectGetMinY, r17);
    if ((d13 - d0) < (d11 - d13)) goto label_0x172c4c;
    goto label_0x172c5c;

label_0x172c40: ;
    goto label_0x172c5c;

label_0x172c4c: ;

label_0x172c5c: ;
    r19 = DYMsg(self, @selector(trigger));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(d0, d1, 84, 44));
    r21 = DYMsg(self, @selector(onLeftEdge));
    if ((r21 & 1)) goto label_0x172cbc;
    r22 = DYMsg(self, @selector(trigger));
    r23 = DYMsg(r22, @selector(frame));
    r24 = DYCallSDK(CGRectGetMaxX, r23);

label_0x172cbc: ;
    r25 = DYMsg(self, @selector(allFunctions));
    r26 = DYMsg(r25, @selector(setFrame:), CGRectMake(-51, d1, d2, 44));
    r27 = DYMsg(self, @selector(menuExpanded));
    if (!r27) goto label_0x172e04;
    if (!r16) goto label_0x172e04;
    if (!0) goto label_0x172d48;
    r28 = DYCallSDK(CGRectGetMinY, r27);
    goto label_0x172d58;

label_0x172d48: ;
    r29 = DYCallSDK(CGRectGetMaxY);

label_0x172d58: ;
    r30 = DYMsg(self, @selector(pinnedScroll));
    r31 = DYMsg(r30, @selector(setFrame:), CGRectMake((d12 - d8), 0.0, d2, d3));
    r32 = DYMsg(self, @selector(pinnedScroll));
    r33 = DYMsg(r32, @selector(setContentSize:), v2);
    r34 = DYMsg(self, @selector(pinnedPills));
    r35 = DYMsg(r34, @selector(enumerateObjectsUsingBlock:), &local_0x28);

label_0x172e04: ;
    return;
}

// [0x172e0c..0x17302c]
- (void)toggleShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(menuExpanded));
    if (!r1) goto label_0x172e48;
    DYMsg(self, @selector(collapseShortcuts));
    return;

label_0x172e48: ;
    r2 = DYMsg(self, @selector(loadPinnedShortcuts));
    r3 = DYMsg(self, @selector(setMenuExpanded:), 1);
    r4 = DYMsg(self, @selector(trigger));
    r5 = DYMsg(r4, @selector(button));
    r6 = DYMsg(self, @selector(shortcutSymbol:), @"xmark");
    r7 = DYMsg(r5, @selector(setImage:forState:), r6, 0);
    r8 = DYMsg(self, @selector(trigger));
    r9 = DYMsg(r8, @selector(button));
    r10 = DYMsg(r9, @selector(setAccessibilityHint:), @"轻点收起，长按可拖动");
    r11 = DYMsg(self, @selector(allFunctions));
    r12 = DYMsg(r11, @selector(setHidden:), 0);
    r13 = DYMsg(self, @selector(pinnedPills));
    r14 = DYMsg(r13, @selector(count));
    r15 = DYMsg(self, @selector(pinnedScroll));
    r16 = DYMsg(r15, @selector(setHidden:), (r14 == 0));
    r17 = DYMsg(self, @selector(setNeedsLayout));
    r18 = DYMsg(self, @selector(layoutIfNeeded));
    r19 = DYMsg(self, @selector(pinnedScroll));
    r20 = DYMsg(r19, @selector(setContentOffset:animated:), 0, 0);
    r21 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r19, 0, 0);
    if ((r21 & 1)) goto label_0x173024;
    r22 = DYMsg(self, @selector(trigger));
    r23 = DYMsg(r22, @selector(frame));
    r24 = DYCallSDK(CGRectGetMinY, r23, 0, 0);
    r25 = DYMsg(self, @selector(allFunctions));
    r26 = DYMsg(r25, @selector(frame));
    r27 = DYCallSDK(CGRectGetMinY, r26, 0, 0);
    r28 = DYCallSDK(CGAffineTransformMakeTranslation, r22, 0, 0);
    r29 = DYMsg(self, @selector(pinnedScroll));
    r30 = DYMsg(r29, @selector(setTransform:), &local_0x30);
    r31 = DYMsg(self, @selector(allFunctions));
    r32 = DYMsg(r31, @selector(setTransform:), &local_0x30);
    r33 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 4, &local_0x8, 0, v5, v6);

label_0x173024: ;
    return;
}

// [0x17302c..0x173160]
- (void)collapseShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(menuExpanded));
    if (!r1) goto label_0x173158;
    r2 = DYMsg(self, @selector(setMenuExpanded:), 0);
    r3 = DYMsg(self, @selector(allFunctions));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    r5 = DYMsg(self, @selector(pinnedScroll));
    r6 = DYMsg(r5, @selector(setHidden:), 1);
    r7 = DYMsg(self, @selector(pinnedScroll));
    r8 = DYMsg(r7, @selector(setTransform:), &local_0x0);
    r9 = DYMsg(self, @selector(allFunctions));
    r10 = DYMsg(r9, @selector(setTransform:), &local_0x0);
    r11 = DYMsg(self, @selector(trigger));
    r12 = DYMsg(r11, @selector(button));
    r13 = DYMsg(self, @selector(shortcutSymbol:), @"square.grid.2x2");
    r14 = DYMsg(r12, @selector(setImage:forState:), r13, 0);
    r15 = DYMsg(self, @selector(trigger));
    r16 = DYMsg(r15, @selector(button));
    r17 = DYMsg(r16, @selector(setAccessibilityHint:), @"轻点展开，长按可拖动");
    r18 = DYMsg(self, @selector(setNeedsLayout));

label_0x173158: ;
    return;
}

// [0x173160..0x173428] // Keys: tkks.profile.shortcuts.position.v1
- (void)moveShortcut:(id)moveShortcut {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x0, local_0x28, local_0x38;
    DYVal stack_chk_guard, v1, v2, v5, v6;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(moveShortcut, @selector(locationInView:), self);
    r2 = DYMsg(moveShortcut, @selector(state));
    if (r2 != 1) goto label_0x1731e8;
    r3 = DYMsg(self, @selector(collapseShortcuts));
    r4 = DYMsg(self, @selector(layoutIfNeeded));
    r5 = DYMsg(self, @selector(setDraggingShortcut:), 1);
    r6 = DYMsg(self, @selector(trigger));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYMsg(self, @selector(setDragOrigin:), 1);
    r9 = DYMsg(self, @selector(dragOrigin));
    r10 = DYMsg(self, @selector(dragOrigin));
    r11 = DYMsg(self, @selector(setGrabOffset:), 1);
    goto label_0x1731f4;

label_0x1731e8: ;
    r12 = DYMsg(self, @selector(draggingShortcut));
    if (!r12) goto label_0x173400;
    r13 = DYMsg(moveShortcut, @selector(state));
    if (r13 == 2) goto label_0x17320c;
    r14 = DYMsg(moveShortcut, @selector(state));
    if (r14 != 3) goto label_0x173234;

label_0x17320c: ;
    r15 = DYMsg(self, @selector(grabOffset));
    r16 = DYMsg(self, @selector(grabOffset));
    r17 = DYMsg(self, @selector(setDragOrigin:), v2);
    r18 = DYMsg(self, @selector(setNeedsLayout));
    r19 = DYMsg(self, @selector(layoutIfNeeded));
    r20 = DYMsg(moveShortcut, @selector(state));
    if (r20 != 3) goto label_0x17337c;
    r21 = DYMsg(self, @selector(shortcutSafeRegion));
    r22 = DYCallSDK(CGRectGetHeight, r21);
    r23 = DYMsg(self, @selector(trigger));
    r24 = DYMsg(r23, @selector(frame));
    r25 = DYCallSDK(CGRectGetMidX, r24);
    r26 = DYCallSDK(CGRectGetMidX, r25);
    r27 = DYMsg(self, @selector(setOnLeftEdge:), (d12 > d0));
    if ((d0 + -44) <= 0.0) goto label_0x1732c8;
    r28 = DYMsg(self, @selector(trigger));
    r29 = DYMsg(r28, @selector(frame));
    r30 = DYCallSDK(CGRectGetMinY, r29, (d12 > d0));
    r31 = DYCallSDK(CGRectGetMinY, r30, (d12 > d0));
    r32 = DYMsg(self, @selector(setHeightFraction:), (d12 > d0));

label_0x1732c8: ;
    r33 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r34 = DYMsg(self, @selector(onLeftEdge));
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r34);
    r36 = DYMsg(self, @selector(heightFraction));
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r38 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x28, 2);
    r39 = DYMsg(r33, @selector(setObject:forKey:), r38, @"tkks.profile.shortcuts.position.v1");
    r40 = DYMsg(moveShortcut, @selector(state));
    if (r40 == 3) goto label_0x1733a0;
    r41 = DYMsg(moveShortcut, @selector(state));
    if (r41 == 4) goto label_0x1733a0;
    r42 = DYMsg(moveShortcut, @selector(state));
    if (r42 != 5) goto label_0x173400;
    r43 = DYMsg(self, @selector(setDraggingShortcut:), 0);
    r44 = DYMsg(self, @selector(setNeedsLayout));
    r45 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r44, 0, @"tkks.profile.shortcuts.position.v1");
    r46 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 4, &local_0x0, 0, v5, v6);
    if (stack_chk_guard != stack_chk_guard) goto label_0x173424;
    return;

label_0x173424: ;

label_0x1731f4: ;
label_0x173234: ;
label_0x17337c: ;
label_0x1733a0: ;
label_0x173400: ;
    return;
}

// [0x173428..0x173480]
- (void)selectAllFunctions {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(collapseShortcuts));
    r2 = DYMsg(self, @selector(onSelectShortcutAtIndex));
    if (!r2) goto label_0x173478;
    r3 = DYMsg(self, @selector(onSelectShortcutAtIndex));
    r4 = (r3[0x10])(r3, 9223372036854775807);
    return;

label_0x173478: ;
    return;
}

// [0x173480..0x1734e0]
- (void)selectPinnedShortcut:(id)selectPinnedShortcut {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(collapseShortcuts));
    r2 = DYMsg(self, @selector(onSelectShortcutAtIndex));
    if (!r2) goto label_0x1734d4;
    r3 = DYMsg(self, @selector(onSelectShortcutAtIndex));
    r4 = DYMsg(selectPinnedShortcut, @selector(tag));
    (r3[0x10])(r3, r4, selectPinnedShortcut);
    return;

label_0x1734d4: ;
    return;
}

// [0x1734e0..0x1734ec]
- (id /* block */)shortcutTitlesProvider {
    return self->_shortcutTitlesProvider;
}

// [0x1734ec..0x1734f8]
- (void)setShortcutTitlesProvider:(id /* block */)shortcutTitlesProvider {
    self->_shortcutTitlesProvider = shortcutTitlesProvider;
    return;
}

// [0x1734f8..0x173504]
- (id /* block */)onSelectShortcutAtIndex {
    return self->_onSelectShortcutAtIndex;
}

// [0x173504..0x173510]
- (void)setOnSelectShortcutAtIndex:(id /* block */)onSelectShortcutAtIndex {
    self->_onSelectShortcutAtIndex = onSelectShortcutAtIndex;
    return;
}

// [0x173510..0x17351c]
- (id)trigger {
    return self->_trigger;
}

// [0x17351c..0x173548]
- (void)setTrigger:(id)trigger {
    self->_trigger = trigger;
    return;
}

// [0x173548..0x173554]
- (id)allFunctions {
    return self->_allFunctions;
}

// [0x173554..0x173580]
- (void)setAllFunctions:(id)allFunctions {
    self->_allFunctions = allFunctions;
    return;
}

// [0x173580..0x17358c]
- (id)pinnedScroll {
    return self->_pinnedScroll;
}

// [0x17358c..0x1735b8]
- (void)setPinnedScroll:(id)pinnedScroll {
    self->_pinnedScroll = pinnedScroll;
    return;
}

// [0x1735b8..0x1735c4]
- (id)pinnedPills {
    return self->_pinnedPills;
}

// [0x1735c4..0x1735d0]
- (void)setPinnedPills:(id)pinnedPills {
    self->_pinnedPills = pinnedPills;
    return;
}

// [0x1735d0..0x1735dc]
- (id)pinnedTitles {
    return self->_pinnedTitles;
}

// [0x1735dc..0x1735e8]
- (void)setPinnedTitles:(id)pinnedTitles {
    self->_pinnedTitles = pinnedTitles;
    return;
}

// [0x1735e8..0x1735f4]
- (BOOL)shortcutsLightBackdrop {
    return self->_shortcutsLightBackdrop;
}

// [0x1735f4..0x173600]
- (void)setShortcutsLightBackdrop:(BOOL)shortcutsLightBackdrop {
    self->_shortcutsLightBackdrop = shortcutsLightBackdrop;
    return;
}

// [0x173600..0x17360c]
- (id)outsideTap {
    return self->_outsideTap;
}

// [0x17360c..0x173638]
- (void)setOutsideTap:(id)outsideTap {
    self->_outsideTap = outsideTap;
    return;
}

// [0x173638..0x173644]
- (BOOL)menuExpanded {
    return self->_menuExpanded;
}

// [0x173644..0x173650]
- (void)setMenuExpanded:(BOOL)menuExpanded {
    self->_menuExpanded = menuExpanded;
    return;
}

// [0x173650..0x17365c]
- (BOOL)onLeftEdge {
    return self->_onLeftEdge;
}

// [0x17365c..0x173668]
- (void)setOnLeftEdge:(BOOL)onLeftEdge {
    self->_onLeftEdge = onLeftEdge;
    return;
}

// [0x173668..0x173674]
- (BOOL)draggingShortcut {
    return self->_draggingShortcut;
}

// [0x173674..0x173680]
- (void)setDraggingShortcut:(BOOL)draggingShortcut {
    self->_draggingShortcut = draggingShortcut;
    return;
}

// [0x173680..0x17368c]
- (double)heightFraction {
    return self->_heightFraction;
}

// [0x17368c..0x173698]
- (void)setHeightFraction:(double)heightFraction {
    self->_heightFraction = heightFraction;
    return;
}

// [0x173698..0x1736a4]
- (CGPoint)dragOrigin {
    return self->_dragOrigin;
}

// [0x1736a4..0x1736b0]
- (void)setDragOrigin:(CGPoint)dragOrigin {
    self->_dragOrigin = dragOrigin;
    return;
}

// [0x1736b0..0x1736bc]
- (CGPoint)grabOffset {
    return self->_grabOffset;
}

// [0x1736bc..0x1736c8]
- (void)setGrabOffset:(CGPoint)grabOffset {
    self->_grabOffset = grabOffset;
    return;
}


@end
