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
    return [arg0[0x20] layoutIfNeeded];
}

// [0x17370c..0x173770]
DYVal hook_or_fn_0x17370c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] pinnedScroll];
    r2 = [(id)r1 setTransform:&local_0x0];
    r3 = [arg0[0x20] allFunctions];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r1;
}

// [0x173770..0x17379c]
DYVal hook_or_fn_0x173770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double d0 = 0.0;
    return [(id)arg1 setFrame:CGRectMake(0.0, (arg0[0x20] * d0), 118, 44)];
}

// [0x17379c..0x1738b0]
DYVal hook_or_fn_0x17379c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v20, v23;
    r1 = [(id)v23 objectForKeyedSubscript:arg1];
    r2 = [(id)v20 makeShortcutPill:arg1 symbol:((r1 == 0) ? @"square.grid.2x2" : r1) action:@selector(selectPinnedShortcut:)];
    r3 = [(id)r2 button];
    r4 = [(id)r3 setTag:arg2];
    r5 = [(id)r2 button];
    r6 = [(id)r5 titleLabel];
    r7 = [(id)r6 setAdjustsFontSizeToFitWidth:1];
    r8 = [(id)r2 button];
    r9 = [(id)r8 titleLabel];
    r10 = [(id)r9 setMinimumScaleFactor:1];
    r11 = [arg0[0x20] pinnedScroll];
    r12 = [(id)r11 addSubview:r2];
    r13 = [arg0[0x30] addObject:r2];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x172320;
    r2 = [(id)r1 setAutoresizingMask:18];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 dictionaryForKey:@"tkks.profile.shortcuts.position.v1"];
    r5 = [(id)r4 objectForKeyedSubscript:@"left"];
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"left");
    if (!(r7 & 1)) goto label_0x172150;
    r8 = [(id)r5 boolValue];
    goto label_0x172154;

label_0x172150: ;

label_0x172154: ;
    r1->_onLeftEdge = w0;
    r9 = [(id)r4 objectForKeyedSubscript:@"height"];
    r10 = [NSNumber class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"height");
    if (!(r11 & 1)) goto label_0x172198;
    r12 = [(id)r9 doubleValue];
    r1->_heightFraction = 1;
    r1->_pinnedTitles = NSArray0__struct;
    r1->_pinnedPills = NSArray0__struct;
    r13 = [[UIScrollView alloc] initWithFrame:CGRectMake(1, 0.0, d2, d3)];
    r1->_pinnedScroll = r13;
    r14 = [r1->_pinnedScroll setContentInsetAdjustmentBehavior:2];
    r15 = [r1->_pinnedScroll setHidden:1];
    r16 = [(id)r1 addSubview:r1->_pinnedScroll];
    r17 = [(id)r1 makeShortcutPill:@"全部功能" symbol:@"square.grid.2x2" action:@selector(selectAllFunctions)];
    r1->_allFunctions = r17;
    r18 = [(id)r1 addSubview:r1->_allFunctions];
    r19 = [(id)r1 makeShortcutPill:@"功能" symbol:@"square.grid.2x2" action:@selector(toggleShortcuts)];
    r1->_trigger = r19;
    r20 = [(id)r1 addSubview:r1->_trigger];
    r21 = [r1->_trigger button];
    r22 = [(id)r21 setAccessibilityHint:@"轻点展开，长按可拖动"];
    r23 = [r1->_allFunctions setHidden:1];
    r24 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(moveShortcut:)];
    r25 = [(id)r24 setMinimumPressDuration:r1];
    r26 = [r1->_trigger button];
    r27 = [(id)r26 addGestureRecognizer:r24];
    r28 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(collapseShortcuts)];
    r1->_outsideTap = r28;
    r29 = [r1->_outsideTap setDelegate:r1];
    r30 = [r1->_outsideTap setCancelsTouchesInView:0];
    r31 = [(id)r1 applyShortcutsLightBackdrop:1];
    return r1;

label_0x172198: ;
label_0x172320: ;
    return (id)DYVal();
}

// [0x172330..0x172490]
- (id)makeShortcutPill:(id)makeShortcutPill symbol:(id)symbol action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [UIButton buttonWithType:1];
    r2 = [(id)r1 setTitle:makeShortcutPill forState:0];
    r3 = [self shortcutSymbol:symbol];
    r4 = [(id)r1 setImage:r3 forState:0];
    r5 = [UIFont systemFontOfSize:r3 weight:0];
    r6 = [(id)r1 titleLabel];
    r7 = [(id)r6 setFont:r5];
    r8 = [(id)r1 setContentEdgeInsets:r5];
    r9 = [(id)r1 setImageEdgeInsets:r5];
    r10 = [(id)r1 setTitleEdgeInsets:r5];
    r11 = [(id)r1 setAccessibilityLabel:makeShortcutPill];
    r12 = [(id)r1 addTarget:self action:action forControlEvents:64];
    r13 = [[TKKSProfileShortcutPill alloc] initWithCornerRadius:self tintAlpha:action];
    r14 = [(id)r13 contentView];
    r15 = [(id)r14 bounds];
    r16 = [(id)r1 setFrame:CGRectMake(22, 0.1, 0.0, -4)];
    r17 = [(id)r1 setAutoresizingMask:18];
    r18 = [(id)r13 contentView];
    r19 = [(id)r18 addSubview:r1];
    r20 = [(id)r13 setButton:r1];
    return r13;
}

// [0x172490..0x1724f8]
- (id)shortcutSymbol:(id)shortcutSymbol {
    DYVal r1, r2;
    DYVal v3;
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r2 = [UIImage systemImageNamed:shortcutSymbol withConfiguration:r1];
    return r2;
}

// [0x1724f8..0x172688]
- (void)applyShortcutsLightBackdrop:(BOOL)applyShortcutsLightBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48, local_0x58;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = [self setShortcutsLightBackdrop:applyShortcutsLightBackdrop];
    r2 = [self overrideUserInterfaceStyle];
    if (r2 == ((applyShortcutsLightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x172538;
    r3 = [self setOverrideUserInterfaceStyle:((applyShortcutsLightBackdrop != 0) ? 1 : (1 + 1))];

label_0x172538: ;
    if (!(applyShortcutsLightBackdrop & 1)) goto label_0x172570;
    r4 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x17257c;

label_0x172570: ;
    r5 = [(id)v0 whiteColor];
    r6 = hook_or_fn_0x13eb58(r5, 2);
    r7 = [NSArray arrayWithObjects:&local_0x48 count:2];
    r8 = [self pinnedPills];
    r9 = [(id)r7 arrayByAddingObjectsFromArray:r8];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r10) goto label_0x17266c;

label_0x172600: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x172610;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] button];
    r13 = [(id)r12 tintColor];
    r14 = [(id)r13 isEqual:r6];
    if ((r14 & 1)) goto label_0x172650;
    r15 = [(id)r12 setTintColor:r6];
    r16 = [(id)r12 setTitleColor:r6 forState:0];
    if ((0 + 1) < r10) goto label_0x172604;
    r17 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r17) goto label_0x172600;
    if ((*stack_chk_guard) != (*v8)) goto label_0x172684;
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
    r1 = [self shortcutTitlesProvider];
    if (!r1) goto label_0x1726e4;
    r2 = [self shortcutTitlesProvider];
    r3 = (r2[0x10])(r2, _cmd);
    goto label_0x1726e8;
    r4 = [self pinnedTitles];
    r5 = [NSArray0__struct isEqualToArray:r4];
    if ((r5 & 1)) goto label_0x1727e4;
    r6 = [self pinnedPills];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x88 count:16];
    if (!r7) goto label_0x17275c;

label_0x17272c: ;
    if ((*v8) == (*r2[0x10])) goto label_0x17273c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x17273c: ;
    r9 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r7) goto label_0x172730;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x88 count:16];
    if (r10) goto label_0x17272c;
    r11 = [self setPinnedTitles:NSArray0__struct];
    r12 = NSArray0__struct.count;
    r13 = [NSMutableArray arrayWithCapacity:r12];
    r14 = [NSArray0__struct enumerateObjectsUsingBlock:&local_0x8];
    r15 = [self setPinnedPills:r13];
    r16 = [self shortcutsLightBackdrop];
    r17 = [self applyShortcutsLightBackdrop:r16];
    if ((*stack_chk_guard) != @{@"常访问的人": @"person.crop.circle", @"我的群聊": @"bubble.left.and.bubble.right", @"我的订单": @"cart", @"我的钱包": @"wallet.pass", @"稍后再看": @"play.rectangle", @"观看历史": @"clock"}) goto label_0x172808;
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
    r1 = [self superview];
    r2 = [self outsideTap];
    r3 = [(id)r1 removeGestureRecognizer:r2];
    r4 = [super willMoveToSuperview:willMoveToSuperview];
    return;
}

// [0x172878..0x1728d4]
- (void)didMoveToSuperview {
    DYVal r1, r2, r3, r4;
    r1 = [super didMoveToSuperview];
    r2 = [self superview];
    r3 = [self outsideTap];
    r4 = [(id)r2 addGestureRecognizer:r3];
    return;
}

// [0x1728d4..0x172918]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = [super hitTest:hitTest withEvent:withEvent];
    return ((r1 == self) ? 0 : r1);
}

// [0x172918..0x172978]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4;
    r1 = [self menuExpanded];
    if (!r1) goto label_0x172940;
    r2 = [self isHidden];
    if (!(r2 & 1)) goto label_0x172948;

label_0x172940: ;
    goto label_0x172968;

label_0x172948: ;
    r3 = shouldReceiveTouch.view;
    r4 = [(id)r3 isDescendantOfView:0];
    return 0;

label_0x172968: ;
    return (BOOL)DYVal();
}

// [0x172978..0x172a80]
- (CGRect)shortcutSafeRegion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3, v30;
    double d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self bounds];
    r2 = [self safeAreaInsets];
    r3 = DY_SDK_CALL(CGRectGetMaxY, r2, v30);
    r4 = [self window];
    if (!r4) goto label_0x172a28;
    r5 = [(id)r4 safeAreaLayoutGuide];
    r6 = [(id)r5 layoutFrame];
    r7 = DY_SDK_CALL(CGRectGetMaxY, r5, v30);
    r8 = [self convertPoint:r4 fromView:v3];
    goto label_0x172a34;

label_0x172a28: ;
    r9 = DY_SDK_CALL(CGRectGetMinY);
    r10 = DY_SDK_CALL(CGRectGetMinX, r9);
    r11 = DY_SDK_CALL(CGRectGetWidth, r10);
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
    r1 = [super layoutSubviews];
    r2 = [self shortcutSafeRegion];
    r3 = DY_SDK_CALL(CGRectGetMaxX, r2, @selector(layoutSubviews));
    r4 = DY_SDK_CALL(CGRectGetMaxY, r3, @selector(layoutSubviews));
    r5 = [self onLeftEdge];
    if (!r5) goto label_0x172b0c;
    r6 = DY_SDK_CALL(CGRectGetMinX, r5, @selector(layoutSubviews));

label_0x172b0c: ;
    r7 = DY_SDK_CALL(CGRectGetMinY);
    r8 = [self heightFraction];
    r9 = DY_SDK_CALL(CGRectGetMinY, r8);
    r10 = [self draggingShortcut];
    if (!r10) goto label_0x172ba0;
    r11 = DY_SDK_CALL(CGRectGetMinX, r10);
    r12 = [self dragOrigin];
    r13 = DY_SDK_CALL(CGRectGetMinY, r12);
    r14 = [self dragOrigin];
    goto label_0x172bac;

label_0x172ba0: ;

label_0x172bac: ;
    r15 = [self pinnedPills];
    r16 = [(id)r15 count];
    r17 = [self menuExpanded];
    if (!r17) goto label_0x172c40;
    r18 = DY_SDK_CALL(CGRectGetMinY, r17);
    if ((d13 - d0) < (d11 - d13)) goto label_0x172c4c;
    goto label_0x172c5c;

label_0x172c40: ;
    goto label_0x172c5c;

label_0x172c4c: ;

label_0x172c5c: ;
    r19 = [self trigger];
    r20 = [(id)r19 setFrame:CGRectMake(d0, d1, 84, 44)];
    r21 = [self onLeftEdge];
    if ((r21 & 1)) goto label_0x172cbc;
    r22 = [self trigger];
    r23 = [(id)r22 frame];
    r24 = DY_SDK_CALL(CGRectGetMaxX, r23);

label_0x172cbc: ;
    r25 = [self allFunctions];
    r26 = [(id)r25 setFrame:CGRectMake(-51, d1, d2, 44)];
    r27 = [self menuExpanded];
    if (!r27) goto label_0x172e04;
    if (!r16) goto label_0x172e04;
    if (!0) goto label_0x172d48;
    r28 = DY_SDK_CALL(CGRectGetMinY, r27);
    goto label_0x172d58;

label_0x172d48: ;
    r29 = DY_SDK_CALL(CGRectGetMaxY);

label_0x172d58: ;
    r30 = [self pinnedScroll];
    r31 = [(id)r30 setFrame:CGRectMake((d12 - d8), 0.0, d2, d3)];
    r32 = [self pinnedScroll];
    r33 = [(id)r32 setContentSize:v2];
    r34 = [self pinnedPills];
    r35 = [(id)r34 enumerateObjectsUsingBlock:&local_0x28];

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
    r1 = [self menuExpanded];
    if (!r1) goto label_0x172e48;
    [self collapseShortcuts];
    return;

label_0x172e48: ;
    r2 = [self loadPinnedShortcuts];
    r3 = [self setMenuExpanded:1];
    r4 = [self trigger];
    r5 = [(id)r4 button];
    r6 = [self shortcutSymbol:@"xmark"];
    r7 = [(id)r5 setImage:r6 forState:0];
    r8 = [self trigger];
    r9 = [(id)r8 button];
    r10 = [(id)r9 setAccessibilityHint:@"轻点收起，长按可拖动"];
    r11 = [self allFunctions];
    r12 = [(id)r11 setHidden:0];
    r13 = [self pinnedPills];
    r14 = [(id)r13 count];
    r15 = [self pinnedScroll];
    r16 = [(id)r15 setHidden:(r14 == 0)];
    r17 = [self setNeedsLayout];
    r18 = [self layoutIfNeeded];
    r19 = [self pinnedScroll];
    r20 = [(id)r19 setContentOffset:0 animated:0];
    r21 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r19, 0, 0);
    if ((r21 & 1)) goto label_0x173024;
    r22 = [self trigger];
    r23 = [(id)r22 frame];
    r24 = DY_SDK_CALL(CGRectGetMinY, r23, 0, 0);
    r25 = [self allFunctions];
    r26 = [(id)r25 frame];
    r27 = DY_SDK_CALL(CGRectGetMinY, r26, 0, 0);
    r28 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r22, 0, 0);
    r29 = [self pinnedScroll];
    r30 = [(id)r29 setTransform:&local_0x30];
    r31 = [self allFunctions];
    r32 = [(id)r31 setTransform:&local_0x30];
    r33 = [UIView animateWithDuration:4 delay:&local_0x8 options:0 animations:v5 completion:v6];

label_0x173024: ;
    return;
}

// [0x17302c..0x173160]
- (void)collapseShortcuts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    r1 = [self menuExpanded];
    if (!r1) goto label_0x173158;
    r2 = [self setMenuExpanded:0];
    r3 = [self allFunctions];
    r4 = [(id)r3 setHidden:1];
    r5 = [self pinnedScroll];
    r6 = [(id)r5 setHidden:1];
    r7 = [self pinnedScroll];
    r8 = [(id)r7 setTransform:&local_0x0];
    r9 = [self allFunctions];
    r10 = [(id)r9 setTransform:&local_0x0];
    r11 = [self trigger];
    r12 = [(id)r11 button];
    r13 = [self shortcutSymbol:@"square.grid.2x2"];
    r14 = [(id)r12 setImage:r13 forState:0];
    r15 = [self trigger];
    r16 = [(id)r15 button];
    r17 = [(id)r16 setAccessibilityHint:@"轻点展开，长按可拖动"];
    r18 = [self setNeedsLayout];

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
    r1 = [moveShortcut locationInView:self];
    r2 = [moveShortcut state];
    if (r2 != 1) goto label_0x1731e8;
    r3 = [self collapseShortcuts];
    r4 = [self layoutIfNeeded];
    r5 = [self setDraggingShortcut:1];
    r6 = [self trigger];
    r7 = [(id)r6 frame];
    r8 = [self setDragOrigin:1];
    r9 = [self dragOrigin];
    r10 = [self dragOrigin];
    r11 = [self setGrabOffset:1];
    goto label_0x1731f4;

label_0x1731e8: ;
    r12 = [self draggingShortcut];
    if (!r12) goto label_0x173400;
    r13 = [moveShortcut state];
    if (r13 == 2) goto label_0x17320c;
    r14 = [moveShortcut state];
    if (r14 != 3) goto label_0x173234;

label_0x17320c: ;
    r15 = [self grabOffset];
    r16 = [self grabOffset];
    r17 = [self setDragOrigin:v2];
    r18 = [self setNeedsLayout];
    r19 = [self layoutIfNeeded];
    r20 = [moveShortcut state];
    if (r20 != 3) goto label_0x17337c;
    r21 = [self shortcutSafeRegion];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21);
    r23 = [self trigger];
    r24 = [(id)r23 frame];
    r25 = DY_SDK_CALL(CGRectGetMidX, r24);
    r26 = DY_SDK_CALL(CGRectGetMidX, r25);
    r27 = [self setOnLeftEdge:(d12 > d0)];
    if ((d0 + -44) <= 0.0) goto label_0x1732c8;
    r28 = [self trigger];
    r29 = [(id)r28 frame];
    r30 = DY_SDK_CALL(CGRectGetMinY, r29, (d12 > d0));
    r31 = DY_SDK_CALL(CGRectGetMinY, r30, (d12 > d0));
    r32 = [self setHeightFraction:(d12 > d0)];

label_0x1732c8: ;
    r33 = NSUserDefaults.standardUserDefaults;
    r34 = [self onLeftEdge];
    r35 = [NSNumber numberWithBool:r34];
    r36 = [self heightFraction];
    r37 = [NSNumber numberWithDouble:d0];
    r38 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x28 count:2];
    r39 = [(id)r33 setObject:r38 forKey:@"tkks.profile.shortcuts.position.v1"];
    r40 = [moveShortcut state];
    if (r40 == 3) goto label_0x1733a0;
    r41 = [moveShortcut state];
    if (r41 == 4) goto label_0x1733a0;
    r42 = [moveShortcut state];
    if (r42 != 5) goto label_0x173400;
    r43 = [self setDraggingShortcut:0];
    r44 = [self setNeedsLayout];
    r45 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r44, 0, @"tkks.profile.shortcuts.position.v1");
    r46 = [UIView animateWithDuration:4 delay:&local_0x0 options:0 animations:v5 completion:v6];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x173424;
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
    r1 = [self collapseShortcuts];
    r2 = [self onSelectShortcutAtIndex];
    if (!r2) goto label_0x173478;
    r3 = [self onSelectShortcutAtIndex];
    r4 = (r3[0x10])(r3, 9223372036854775807);
    return;

label_0x173478: ;
    return;
}

// [0x173480..0x1734e0]
- (void)selectPinnedShortcut:(id)selectPinnedShortcut {
    DYVal r1, r2, r3, r4;
    r1 = [self collapseShortcuts];
    r2 = [self onSelectShortcutAtIndex];
    if (!r2) goto label_0x1734d4;
    r3 = [self onSelectShortcutAtIndex];
    r4 = [selectPinnedShortcut tag];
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

// [0x1736c8..0x173708]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
