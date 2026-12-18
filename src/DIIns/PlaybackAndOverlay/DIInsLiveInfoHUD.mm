// ============================================================================
//  DIInsLiveInfoHUD.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsLiveInfoHUD : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8889c8 | Instance Size: 248 bytes
//  Members   : 30 ivars, 34 properties, 79 methods, 8 helper/hook funcs
//  Pref Keys : DYInsDescriptionAlpha, DYInsDescriptionScale, DYInsElemAdj.%@., DYInsInfoOffset, DYInsNicknameAlpha, DYInsNicknameScale, DYInsProgressOffset, DYInsRelatedBarOffset (+2 more)
//  Class Refs: NSArray, NSDictionary, NSMutableArray, NSNotificationCenter, NSString, NSUserDefaults, UIBlurEffect, UIButton (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x44dc40..0x44dc74] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x44dc40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    return r2;
}

// [0x44dc74..0x44dc90]
DYVal hook_or_fn_0x44dc74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x44cce8(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x450608..0x450654]
DYVal hook_or_fn_0x450608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890550 != -1) goto label_0x45063c;

label_0x450624: ;
    return g_data_0x890548;

label_0x45063c: ;
    r1 = DYCallSDK(dispatch_once, 0x890550, __global_block_0x450654);
    goto label_0x450624;
    return (DYVal)DYVal();
}

// [0x450654..0x45066c] // GlobalBlock struct @ 0x74dd68
DYVal __global_block_invoke_0x450654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x890548 = @[@{@"id": @"global", @"title": @"整体"}, @{@"id": @"rightStack", @"title": @"右侧按钮"}, @{@"id": @"publishDate", @"title": @"时间属地"}, @{@"id": @"bars", @"title": @"底部与顶栏"}, @{@"id": @"avatar", @"title": @"头像"}, @{@"id": @"nickname", @"title": @"昵称"}, @{@"id": @"follow", @"title": @"关注"}, @{@"id": @"notice", @"title": @"视频提示"}, @{@"id": @"caption", @"title": @"文案"}, @{@"id": @"progress", @"title": @"进度条"}];
    return g_data_0x890548;
}

// [0x45066c..0x450698]
DYVal hook_or_fn_0x45066c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x450698..0x4506cc] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x450698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    return r2;
}

// [0x4506cc..0x45073c] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4506cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x45072c;
    r3 = DYMsg(r2, @selector(floatValue));
    return r2;

label_0x45072c: ;
    return (DYVal)DYVal();
}

// [0x45073c..0x4509b4] // Keys: DYInsElemAdj.%@. | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x45073c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v4;
    double d0 = 0.0;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x450770;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x45079c;

label_0x450770: ;
    if (!arg1) goto label_0x450778;
    *arg1 = 0;

label_0x450778: ;
    if (!arg2) goto label_0x450780;
    *arg2 = 0;

label_0x450780: ;
    if (!arg3) goto label_0x45078c;
    *arg3 = 0x3ff0000000000000;

label_0x45078c: ;
    if (!v4) goto label_0x4509a8;
    *v4 = 0x3ff0000000000000;
    goto label_0x4509a8;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsElemAdj.%@.");
    r5 = DYMsg(r4, @selector(stringByAppendingString:), @"x");
    r6 = DYMsg(r3, @selector(objectForKey:), r5);
    r7 = DYMsg(r4, @selector(stringByAppendingString:), @"y");
    r8 = DYMsg(r3, @selector(objectForKey:), r7);
    r9 = DYMsg(r4, @selector(stringByAppendingString:), @"s");
    r10 = DYMsg(r3, @selector(objectForKey:), r9);
    r11 = DYMsg(r4, @selector(stringByAppendingString:), @"a");
    r12 = DYMsg(r3, @selector(objectForKey:), r11);
    if (!r10) goto label_0x450900;
    r13 = DYMsg(r10, @selector(doubleValue));
    if (d0 <= 5) goto label_0x450900;
    r14 = DYMsg(r4, @selector(stringByAppendingString:), @"s");
    r15 = DYMsg(r3, @selector(removeObjectForKey:), r14);
    if (!r12) goto label_0x4508fc;
    r16 = DYMsg(r12, @selector(doubleValue));
    if (d0 > 0.5) goto label_0x4508f4;
    r17 = DYMsg(r4, @selector(stringByAppendingString:), @"a");
    r18 = DYMsg(r3, @selector(removeObjectForKey:), r17);

label_0x4508f4: ;
    goto label_0x450904;

label_0x4508fc: ;

label_0x450900: ;

label_0x450904: ;
    if (!arg1) goto label_0x45091c;
    if (!r6) goto label_0x450914;
    r19 = DYMsg(r6, @selector(doubleValue));
    goto label_0x450918;

label_0x450914: ;

label_0x450918: ;
    *arg1 = d0;

label_0x45091c: ;
    if (!arg2) goto label_0x450938;
    if (!r8) goto label_0x450930;
    r20 = DYMsg(r8, @selector(doubleValue));
    goto label_0x450934;

label_0x450930: ;

label_0x450934: ;
    *arg2 = d0;

label_0x450938: ;
    if (!arg3) goto label_0x45096c;
    if (!0) goto label_0x450964;
    r21 = DYMsg(0, @selector(doubleValue));
    goto label_0x450968;

label_0x450964: ;

label_0x450968: ;
    *arg3 = d0;

label_0x45096c: ;
    if (!v4) goto label_0x450990;
    if (!0) goto label_0x450988;
    r22 = DYMsg(0, @selector(doubleValue));
    goto label_0x45098c;

label_0x450988: ;

label_0x45098c: ;
    *v4 = d0;

label_0x4509a8: ;
    return arg0;

label_0x45079c: ;
label_0x450990: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsLiveInfoHUD

@implementation DIInsLiveInfoHUD

// [0x44dc90..0x44e34c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal local_0x60, local_0x68;
    DYVal stack_chk_guard, v2, v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiveInfoHUD")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x44e314;
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setCornerRadius:), 22);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderWidth:), 0.6);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderColor:), r10);
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setZPosition:), r10);
    r15 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 20);
    r16 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r15);
    r17 = DYMsg(r1, @selector(bounds));
    r18 = DYMsg(r16, @selector(setFrame:), CGRectMake(9999, 0.22, d2, d3));
    r19 = DYMsg(r16, @selector(setAutoresizingMask:), 18);
    r20 = DYMsg(r1, @selector(addSubview:), r16);
    r21 = DYCallSDK(CGRectGetWidth, r20, @selector(initWithFrame:), r16);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 12, (d12 + -126), 22));
    r23 = DYMsg(r22, @selector(setText:), @"播放页实时调节（仅原生）");
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"播放页实时调节（仅原生）", v3);
    r25 = DYMsg(r22, @selector(setFont:), r24);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r27 = DYMsg(r22, @selector(setTextColor:), r26);
    r28 = DYMsg(r1, @selector(addSubview:), r22);
    r29 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake((d12 + -108), 10, 46, 26));
    r31 = DYMsg(r29, @selector(setTitle:forState:), @"重置", 0);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"重置", 0);
    r33 = DYMsg(r29, @selector(setTitleColor:forState:), r32, 0);
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r32, 0);
    r35 = DYMsg(r29, @selector(titleLabel));
    r36 = DYMsg(r35, @selector(setFont:), r34);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r34, 0);
    r38 = DYMsg(r29, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(r29, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 13);
    r41 = DYMsg(r29, @selector(addTarget:action:forControlEvents:), r1, @selector(handleReset), 64);
    r42 = DYMsg(r1, @selector(addSubview:), r29);
    r43 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake((d12 + -56), 10, 44, 26));
    r45 = DYMsg(r43, @selector(setTitle:forState:), @"完成", 0);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r47 = DYMsg(r43, @selector(setTitleColor:forState:), r46, 0);
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r46, 0);
    r49 = DYMsg(r43, @selector(titleLabel));
    r50 = DYMsg(r49, @selector(setFont:), r48);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r52 = DYMsg(r43, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(r43, @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), 13);
    r55 = DYMsg(r43, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDone), 64);
    r56 = DYMsg(r1, @selector(addSubview:), r43);
    r57 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 42, 44, 30));
    ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll = r57;
    r58 = DYMsg(((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll, @selector(setShowsHorizontalScrollIndicator:), 0);
    r59 = DYMsg(((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll, @selector(setAlwaysBounceHorizontal:), 1);
    r60 = DYMsg(r1, @selector(addSubview:), ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll);
    r61 = hook_or_fn_0x450608(r60, @selector(initWithFrame:), ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll, @selector(handleDone));
    r62 = DYMsg(r61, @selector(count));
    r63 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r62);
    r64 = DYMsg(r61, @selector(count));
    if (0 >= r64) goto label_0x44e22c;
    r65 = DYMsg(r61, @selector(objectAtIndexedSubscript:), 0);
    r66 = DYMsg(r65, @selector(objectForKeyedSubscript:), @"title");
    r67 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r68 = DYMsg(r67, @selector(setTag:), 0);
    r69 = DYMsg(r67, @selector(setTitle:forState:), r66, 0);
    r70 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r66, 0);
    r71 = DYMsg(r67, @selector(titleLabel));
    r72 = DYMsg(r71, @selector(setFont:), r70);
    r73 = DYMsg(r67, @selector(titleLabel));
    r74 = DYMsg(r73, @selector(font));
    r75 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x60, 1);
    r76 = DYMsg(r66, @selector(sizeWithAttributes:), r75);
    r77 = DYMsg(r67, @selector(setFrame:), CGRectMake(12.5, 2, 44, 26));
    r78 = DYMsg(r67, @selector(layer));
    r79 = DYMsg(r78, @selector(setCornerRadius:), 13);
    r80 = DYMsg(r67, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTabTapped:), 64);
    r81 = DYMsg(((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll, @selector(addSubview:), r67);
    r82 = DYMsg(r63, @selector(addObject:), r67);
    goto label_0x44e0d4;

label_0x44e22c: ;
    r83 = DYMsg(((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabScroll, @selector(setContentSize:), v2);
    ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_tabButtons = r63;
    r84 = DYCallSDK(CGRectGetHeight, DYMsg(objc_getClass("UIView"), @selector(alloc)));
    r85 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 78, d2, (d0 + -82)));
    ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_rowsContainer = r85;
    r86 = DYMsg(r1, @selector(addSubview:), ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_rowsContainer);
    ((DIInsLiveInfoHUD *)(id)DYVal(r1))->_activeTabIndex = 0;
    r87 = DYMsg(r1, @selector(updateTabStyles));
    r88 = DYMsg(r1, @selector(rebuildSlidersForActiveTab));
    r89 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handlePan:));
    r90 = DYMsg(r89, @selector(setDelegate:), r1);
    r91 = DYMsg(r89, @selector(setCancelsTouchesInView:), 0);
    r92 = DYMsg(r1, @selector(addGestureRecognizer:), r89);

label_0x44e314: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x44e348;
    return r1;

label_0x44e348: ;

label_0x44e0d4: ;
    return (id)DYVal();
}

// [0x44e34c..0x44e364]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x44cf74(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x44e364..0x44e480]
- (void)updateTabStyles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v3, v8;
    r1 = DYMsg(self, @selector(tabButtons));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x44e468;

label_0x44e3b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x44e3c0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(tag));
    r5 = DYMsg(self, @selector(activeTabIndex));
    if (r4 != r5) goto label_0x44e3f4;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x44e40c;
    r7 = DYMsg(r6, @selector(colorWithWhite:alpha:), r6, v3);
    r8 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r7);
    if (r4 != r5) goto label_0x44e430;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x44e448;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, v3);
    r11 = DYMsg((*DYVal(v8))[0], @selector(setTitleColor:forState:), r10, 0);
    if ((0 + 1) < r2) goto label_0x44e3b4;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x44e3b0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x44e47c;
    return;

label_0x44e47c: ;

label_0x44e3b4: ;
label_0x44e3c0: ;
label_0x44e3f4: ;
label_0x44e40c: ;
label_0x44e430: ;
label_0x44e448: ;
label_0x44e468: ;
    return;
}

// [0x44e480..0x44e4e4]
- (void)handleTabTapped:(id)handleTabTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(handleTabTapped, @selector(tag));
    r2 = DYMsg(self, @selector(activeTabIndex));
    if (r1 == r2) goto label_0x44e4d8;
    r3 = DYMsg(handleTabTapped, @selector(tag));
    r4 = DYMsg(self, @selector(setActiveTabIndex:), r3);
    r5 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(selectionChanged));
    r7 = DYMsg(self, @selector(updateTabStyles));
    r8 = DYMsg(self, @selector(rebuildSlidersForActiveTab));

label_0x44e4d8: ;
    return;
}

// [0x44e4e4..0x44e69c]
- (id)makeRowIn:(id)makeRowIn name:(id)name y:(double)y slider:(id *)slider min:(float)min max:(float)max val:(float)val action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v30;
    double d11 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, makeRowIn, name);
    r3 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, name, 78, 15));
    r4 = DYMsg(r3, @selector(setText:), name);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), name, name);
    r6 = DYMsg(r3, @selector(setFont:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r5, name);
    r8 = DYMsg(r3, @selector(setTextColor:), r7);
    r9 = DYMsg(makeRowIn, @selector(addSubview:), r3);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d12 + -78), 1, 62, 15));
    r11 = DYMsg(r10, @selector(setTextAlignment:), 2);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, name);
    r13 = DYMsg(r10, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(r10, @selector(setTextColor:), r14);
    r16 = DYMsg(makeRowIn, @selector(addSubview:), r10);
    r17 = DYMsg(DYMsg(objc_getClass("UISlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (d11 + 15), (d12 + -32), 26));
    r18 = DYMsg(r17, @selector(setMinimumValue:), r10);
    r19 = DYMsg(r17, @selector(setMaximumValue:), r10);
    r20 = DYMsg(r17, @selector(setValue:), r10);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = DYMsg(r17, @selector(setMinimumTrackTintColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r21, name);
    r24 = DYMsg(r17, @selector(setMaximumTrackTintColor:), r23);
    r25 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, slider, 0x1000);
    r26 = DYMsg(makeRowIn, @selector(addSubview:), r17);
    if (!y) goto label_0x44e688;
    *y = r17;
    return r10;

label_0x44e688: ;
    return (id)DYVal();
}

// [0x44e69c..0x44efa4] // Keys: DYInsDescriptionAlpha, DYInsDescriptionScale, DYInsInfoOffset, DYInsNicknameAlpha
- (void)rebuildSlidersForActiveTab {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x10, local_0x18, local_0x20, local_0x60, local_0x8, local_0xa8, local_0xc8;
    DYVal stack_chk_guard, v29, v6, v7, v8, v9;
    r1 = DYMsg(self, @selector(rowsContainer));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf8), 16);
    if (!r3) goto label_0x44e72c;

label_0x44e6f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x44e708;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x44e708: ;
    r5 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r3) goto label_0x44e6fc;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf8), 16);
    if (r6) goto label_0x44e6f8;
    r7 = hook_or_fn_0x450608(r2, &local_0x60, (v29 - 0xf8));
    r8 = DYMsg(self, @selector(activeTabIndex));
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r8);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"id");
    r11 = DYMsg(r10, @selector(isEqualToString:), @"global");
    if (!r11) goto label_0x44e99c;
    r12 = DYMsg(self, @selector(rowsContainer));
    r13 = hook_or_fn_0x4506cc(@"DYInsNicknameScale", @"global", (v29 - 0xf8));
    r14 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r12, @"昵称缩放", &(self->_slNickS), @selector(handleGlobalSliderChanged), v6, v7, 0x43200000, v9);
    r15 = DYMsg(self, @selector(setLblNickS:), r14);
    r16 = DYMsg(self, @selector(rowsContainer));
    r17 = hook_or_fn_0x4506cc(@"DYInsNicknameAlpha", r14, @"昵称缩放");
    r18 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r16, @"昵称透明", &(self->_slNickA), @selector(handleGlobalSliderChanged), v6, v7, 0x4045000000000000, v9);
    r19 = DYMsg(self, @selector(setLblNickA:), r18);
    r20 = DYMsg(self, @selector(rowsContainer));
    r21 = hook_or_fn_0x4506cc(@"DYInsDescriptionScale", r18, @"昵称透明");
    r22 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r20, @"文案缩放", &(self->_slDescS), @selector(handleGlobalSliderChanged), v6, v7, 0x4055000000000000, v9);
    r23 = DYMsg(self, @selector(setLblDescS:), r22);
    r24 = DYMsg(self, @selector(rowsContainer));
    r25 = hook_or_fn_0x4506cc(@"DYInsDescriptionAlpha", r22, @"文案缩放");
    r26 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r24, @"文案透明", &(self->_slDescA), @selector(handleGlobalSliderChanged), v6, v7, 0x5c0000, v9);
    r27 = DYMsg(self, @selector(setLblDescA:), r26);
    r28 = DYMsg(self, @selector(rowsContainer));
    r29 = hook_or_fn_0x4506cc(@"DYInsInfoOffset", r26, @"文案透明");
    r30 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r28, @"整体上移", &(self->_slOffY), @selector(handleGlobalSliderChanged), v6, v7, 0x42f00000, v9);
    r31 = DYMsg(self, @selector(setLblOffY:), r30);
    r32 = DYMsg(self, @selector(refreshGlobalLabels));
    goto label_0x44ef88;

label_0x44e99c: ;
    r33 = DYMsg(r10, @selector(isEqualToString:), @"rightStack");
    if (!r33) goto label_0x44ec1c;
    r34 = DYMsg(self, @selector(rowsContainer));
    r35 = hook_or_fn_0x44d008(r34, @"rightStack");
    r36 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r34, @"左右偏移", &(self->_slElemX), @selector(handleRightStackSliderChanged), v6, v7, 0xc2c80000, v9);
    r37 = DYMsg(self, @selector(setLblElemX:), r36);
    r38 = DYMsg(self, @selector(rowsContainer));
    r39 = hook_or_fn_0x44d038(r38, r36, @"左右偏移");
    r40 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r38, @"上下偏移", &(self->_slElemY), @selector(handleRightStackSliderChanged), v6, v7, 0x43160000, v9);
    r41 = DYMsg(self, @selector(setLblElemY:), r40);
    r42 = DYMsg(self, @selector(rowsContainer));
    r43 = hook_or_fn_0x44d068(r42, r40, @"上下偏移");
    r44 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r42, @"整体缩放", &(self->_slElemS), @selector(handleRightStackSliderChanged), v6, v7, 0x430c0000, v9);
    r45 = DYMsg(self, @selector(setLblElemS:), r44);
    r46 = DYMsg(self, @selector(rowsContainer));
    r47 = hook_or_fn_0x44d098(r46, r44, @"整体缩放");
    r48 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r46, @"透明度", &(self->_slElemA), @selector(handleRightStackSliderChanged), v6, v7, 0x42c80000, v9);
    r49 = DYMsg(self, @selector(setLblElemA:), r48);
    r50 = DYMsg(self, @selector(slElemX));
    r51 = DYMsg(self, @selector(slElemY));
    r52 = DYMsg(self, @selector(slElemS));
    r53 = DYMsg(self, @selector(slElemA));
    r54 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 4);
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xc8, 16);
    if (!r55) goto label_0x44ec14;

label_0x44ebd0: ;

label_0x44ebd8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x44ebe8;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x44ebe8: ;
    r57 = DYMsg(v8[0], @selector(addTarget:action:forControlEvents:), self, @selector(handleRightStackSliderCommit), 448);
    if ((0 + 1) < r55) goto label_0x44ebd8;
    r58 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xc8, 16);
    if (r58) goto label_0x44ebd0;

label_0x44ec14: ;
    goto label_0x44ef7c;

label_0x44ec1c: ;
    r59 = DYMsg(r10, @selector(isEqualToString:), @"bars");
    if (!r59) goto label_0x44edac;
    r60 = DYMsg(self, @selector(rowsContainer));
    r61 = hook_or_fn_0x4506cc(@"DYInsProgressOffset", @"bars");
    r62 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r60, @"进度条上移", &(self->_slProgOff), @selector(handleBarsSliderChanged), v6, v7, 0x42f00000, v9);
    r63 = DYMsg(self, @selector(setLblProgOff:), r62);
    r64 = DYMsg(self, @selector(rowsContainer));
    r65 = hook_or_fn_0x4506cc(@"DYInsStoryIndicatorOffset", r62, @"进度条上移");
    r66 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r64, @"图片指示器上移", &(self->_slStoryOff), @selector(handleBarsSliderChanged), v6, v7, 0x4047000000000000, v9);
    r67 = DYMsg(self, @selector(setLblStoryOff:), r66);
    r68 = DYMsg(self, @selector(rowsContainer));
    r69 = hook_or_fn_0x4506cc(@"DYInsRelatedBarOffset", r66, @"图片指示器上移");
    r70 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r68, @"底部相关上移", &(self->_slRelOff), @selector(handleBarsSliderChanged), v6, v7, 0x4057000000000000, v9);
    r71 = DYMsg(self, @selector(setLblRelOff:), r70);
    r72 = DYMsg(self, @selector(rowsContainer));
    r73 = hook_or_fn_0x4506cc(@"DYInsTopBarAlpha", r70, @"底部相关上移");
    r74 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r72, @"顶栏透明度", &(self->_slTopAlpha), @selector(handleBarsSliderChanged), v6, v7, 0x5c1000, v9);
    r75 = DYMsg(self, @selector(setLblTopAlpha:), r74);
    r76 = DYMsg(self, @selector(refreshBarsLabels));
    goto label_0x44ef88;

label_0x44edac: ;
    r77 = hook_or_fn_0x45073c(r10, &local_0x18, &local_0x10, &local_0x8);
    r78 = DYMsg(self, @selector(rowsContainer));
    r79 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r78, @"左右偏移 X", &(self->_slElemX), @selector(handleElemSliderChanged), v6, v7, 0, 0x42f00000);
    r80 = DYMsg(self, @selector(setLblElemX:), r79);
    r81 = DYMsg(self, @selector(rowsContainer));
    r82 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r81, @"上下偏移 Y", &(self->_slElemY), @selector(handleElemSliderChanged), v6, v7, 0, 0x4047000000000000);
    r83 = DYMsg(self, @selector(setLblElemY:), r82);
    r84 = DYMsg(self, @selector(rowsContainer));
    r85 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r84, @"缩放比例", &(self->_slElemS), @selector(handleElemSliderChanged), v6, v7, 0, 0x43200000);
    r86 = DYMsg(self, @selector(setLblElemS:), r85);
    r87 = DYMsg(self, @selector(rowsContainer));
    r88 = DYMsg(self, @selector(makeRowIn:name:y:slider:min:max:val:action:), r87, @"透明度", &(self->_slElemA), @selector(handleElemSliderChanged), v6, v7, 0, 0x42c80000);
    r89 = DYMsg(self, @selector(setLblElemA:), r88);

label_0x44ef7c: ;
    r90 = DYMsg(self, @selector(refreshElemLabels));
    if (stack_chk_guard != v8) goto label_0x44efa0;
    return;

label_0x44efa0: ;

label_0x44e6fc: ;
label_0x44e72c: ;
label_0x44ef88: ;
    return;
}

// [0x44efa4..0x44f130]
- (void)refreshGlobalLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(self, @selector(slNickS));
    r2 = DYMsg(r1, @selector(value));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r4 = DYMsg(self, @selector(lblNickS));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(slNickA));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r9 = DYMsg(self, @selector(lblNickA));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(self, @selector(slDescS));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r14 = DYMsg(self, @selector(lblDescS));
    r15 = DYMsg(r14, @selector(setText:), r13);
    r16 = DYMsg(self, @selector(slDescA));
    r17 = DYMsg(r16, @selector(value));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r19 = DYMsg(self, @selector(lblDescA));
    r20 = DYMsg(r19, @selector(setText:), r18);
    r21 = DYMsg(self, @selector(slOffY));
    r22 = DYMsg(r21, @selector(value));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%.0fpt");
    r24 = DYMsg(self, @selector(lblOffY));
    r25 = DYMsg(r24, @selector(setText:), r23);
    return;
}

// [0x44f130..0x44f278]
- (void)refreshBarsLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(self, @selector(slProgOff));
    r2 = DYMsg(r1, @selector(value));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%.0fpt");
    r4 = DYMsg(self, @selector(lblProgOff));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(slStoryOff));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%.0fpt");
    r9 = DYMsg(self, @selector(lblStoryOff));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(self, @selector(slRelOff));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%.0fpt");
    r14 = DYMsg(self, @selector(lblRelOff));
    r15 = DYMsg(r14, @selector(setText:), r13);
    r16 = DYMsg(self, @selector(slTopAlpha));
    r17 = DYMsg(r16, @selector(value));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r19 = DYMsg(self, @selector(lblTopAlpha));
    r20 = DYMsg(r19, @selector(setText:), r18);
    return;
}

// [0x44f278..0x44f3c0]
- (void)refreshElemLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(self, @selector(slElemX));
    r2 = DYMsg(r1, @selector(value));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%+.0fpt");
    r4 = DYMsg(self, @selector(lblElemX));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(slElemY));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%+.0fpt");
    r9 = DYMsg(self, @selector(lblElemY));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(self, @selector(slElemS));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r14 = DYMsg(self, @selector(lblElemS));
    r15 = DYMsg(r14, @selector(setText:), r13);
    r16 = DYMsg(self, @selector(slElemA));
    r17 = DYMsg(r16, @selector(value));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r19 = DYMsg(self, @selector(lblElemA));
    r20 = DYMsg(r19, @selector(setText:), r18);
    return;
}

// [0x44f3c0..0x44f4cc] // Keys: DYInsDescriptionAlpha, DYInsDescriptionScale, DYInsInfoOffset, DYInsNicknameAlpha
- (void)handleGlobalSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2;
    r1 = DYMsg(self, @selector(refreshGlobalLabels));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(self, @selector(slNickS));
    r4 = DYMsg(r3, @selector(value));
    r5 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsNicknameScale");
    r6 = DYMsg(self, @selector(slNickA));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsNicknameAlpha");
    r9 = DYMsg(self, @selector(slDescS));
    r10 = DYMsg(r9, @selector(value));
    r11 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsDescriptionScale");
    r12 = DYMsg(self, @selector(slDescA));
    r13 = DYMsg(r12, @selector(value));
    r14 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsDescriptionAlpha");
    r15 = DYMsg(self, @selector(slOffY));
    r16 = DYMsg(r15, @selector(value));
    r17 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsInfoOffset");
    r18 = hook_or_fn_0x4d1078(r15, @"DYInsInfoOffset");
    r19 = hook_or_fn_0x44d0c8(r18, @"DYInsInfoOffset");
    if (!r19) goto label_0x44f4c0;
    r20 = hook_or_fn_0x487404(r19, @"DYInsInfoOffset");

label_0x44f4c0: ;
    return;
}

// [0x44f4cc..0x44f5b8] // Keys: DYInsProgressOffset, DYInsRelatedBarOffset, DYInsStoryIndicatorOffset, DYInsTopBarAlpha
- (void)handleBarsSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    r1 = DYMsg(self, @selector(refreshBarsLabels));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(self, @selector(slProgOff));
    r4 = DYMsg(r3, @selector(value));
    r5 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsProgressOffset");
    r6 = DYMsg(self, @selector(slStoryOff));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsStoryIndicatorOffset");
    r9 = DYMsg(self, @selector(slRelOff));
    r10 = DYMsg(r9, @selector(value));
    r11 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsRelatedBarOffset");
    r12 = DYMsg(self, @selector(slTopAlpha));
    r13 = DYMsg(r12, @selector(value));
    r14 = DYMsg(r2, @selector(setInteger:forKey:), v2, @"DYInsTopBarAlpha");
    r15 = hook_or_fn_0x007810(r12, @"DYInsTopBarAlpha");
    r16 = hook_or_fn_0x4d1078(r15, @"DYInsTopBarAlpha");
    r17 = hook_or_fn_0x0172f0(r16, @"DYInsTopBarAlpha");
    r18 = hook_or_fn_0x44d0c8(r17, @"DYInsTopBarAlpha");
    if (!r18) goto label_0x44f5ac;
    r19 = hook_or_fn_0x487404(r18, @"DYInsTopBarAlpha");

label_0x44f5ac: ;
    return;
}

// [0x44f5b8..0x44f7e8] // Keys: DYInsElemAdj.%@.
- (void)handleElemSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(refreshElemLabels));
    r2 = hook_or_fn_0x450608(r1, v30);
    r3 = DYMsg(self, @selector(activeTabIndex));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(self, @selector(slElemX));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(self, @selector(slElemY));
    r9 = DYMsg(r8, @selector(value));
    r10 = DYMsg(self, @selector(slElemS));
    r11 = DYMsg(r10, @selector(value));
    r12 = DYMsg(self, @selector(slElemA));
    r13 = DYMsg(r12, @selector(value));
    r14 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsElemAdj.%@.");
    r16 = DYMsg(r15, @selector(stringByAppendingString:), @"x");
    r17 = DYMsg(r14, @selector(setDouble:forKey:), r16, v3);
    r18 = DYMsg(r15, @selector(stringByAppendingString:), @"y");
    r19 = DYMsg(r14, @selector(setDouble:forKey:), r18, v3);
    r20 = DYMsg(r15, @selector(stringByAppendingString:), @"s");
    r21 = DYMsg(r14, @selector(setDouble:forKey:), r20, v3);
    r22 = DYMsg(r15, @selector(stringByAppendingString:), @"a");
    r23 = DYMsg(r14, @selector(setDouble:forKey:), r22, v3);
    r24 = DYMsg(r5, @selector(isEqualToString:), @"progress");
    if (!r24) goto label_0x44f7ac;
    r25 = hook_or_fn_0x007810(r24, v30, @"progress");
    goto label_0x44f7c4;

label_0x44f7ac: ;
    r26 = DYMsg(r5, @selector(isEqualToString:), @"publishDate");
    if (!r26) goto label_0x44f7c0;
    r27 = hook_or_fn_0x3db7e4(r26, @"publishDate");

label_0x44f7c0: ;
    r28 = hook_or_fn_0x4d1078();

label_0x44f7c4: ;
    r29 = hook_or_fn_0x44d0c8();
    if (!r29) goto label_0x44f7d0;
    r30 = hook_or_fn_0x487404(r29);

label_0x44f7d0: ;
    return;
}

// [0x44f7e8..0x44f8d4]
- (void)handleRightStackSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(refreshElemLabels));
    g_data_0x88bf0a = 1;
    r2 = DYMsg(self, @selector(slElemX));
    r3 = DYMsg(r2, @selector(value));
    g_data_0x8904d0 = d0;
    r4 = DYMsg(self, @selector(slElemY));
    r5 = DYMsg(r4, @selector(value));
    g_data_0x8904d8 = d0;
    r6 = DYMsg(self, @selector(slElemS));
    r7 = DYMsg(r6, @selector(value));
    g_data_0x88b3f0 = 0.6;
    r8 = DYMsg(self, @selector(slElemA));
    r9 = DYMsg(r8, @selector(value));
    g_data_0x88b3e8 = 0.15;
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(r10, @selector(postNotificationName:object:), @"DIInsRightStackLiveDidChangeNotification", 0);
    return;
}

// [0x44f8d4..0x44f8d8]
- (void)handleRightStackSliderCommit {
    hook_or_fn_0x44cbd8(self);
    return;
}

// [0x44f8d8..0x44fc24] // Keys: DYInsElemAdj.%@.
- (void)handleReset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal v30;
    r1 = hook_or_fn_0x450608(self, v30);
    r2 = DYMsg(self, @selector(activeTabIndex));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"id");
    r5 = DYMsg(r4, @selector(isEqualToString:), @"global");
    if (!r5) goto label_0x44f9cc;
    r6 = DYMsg(self, @selector(slNickS));
    r7 = DYMsg(r6, @selector(setValue:), @"global");
    r8 = DYMsg(self, @selector(slNickA));
    r9 = DYMsg(r8, @selector(setValue:), @"global");
    r10 = DYMsg(self, @selector(slDescS));
    r11 = DYMsg(r10, @selector(setValue:), @"global");
    r12 = DYMsg(self, @selector(slDescA));
    r13 = DYMsg(r12, @selector(setValue:), @"global");
    r14 = DYMsg(self, @selector(slOffY));
    r15 = DYMsg(r14, @selector(setValue:), @"global");
    r16 = DYMsg(self, @selector(handleGlobalSliderChanged));
    goto label_0x44fc18;

label_0x44f9cc: ;
    r17 = DYMsg(r4, @selector(isEqualToString:), @"rightStack");
    if (!r17) goto label_0x44fa50;
    r18 = DYMsg(self, @selector(slElemX));
    r19 = DYMsg(r18, @selector(setValue:), @"rightStack");
    r20 = DYMsg(self, @selector(slElemY));
    r21 = DYMsg(r20, @selector(setValue:), @"rightStack");
    r22 = DYMsg(self, @selector(slElemS));
    r23 = DYMsg(r22, @selector(setValue:), @"rightStack");
    r24 = DYMsg(self, @selector(slElemA));
    r25 = DYMsg(r24, @selector(setValue:), @"rightStack");
    r26 = hook_or_fn_0x44ce84(r24, @"rightStack");
    r27 = DYMsg(self, @selector(refreshElemLabels));
    goto label_0x44fc18;

label_0x44fa50: ;
    r28 = DYMsg(r4, @selector(isEqualToString:), @"bars");
    if (!r28) goto label_0x44fad0;
    r29 = DYMsg(self, @selector(slProgOff));
    r30 = DYMsg(r29, @selector(setValue:), @"bars");
    r31 = DYMsg(self, @selector(slStoryOff));
    r32 = DYMsg(r31, @selector(setValue:), @"bars");
    r33 = DYMsg(self, @selector(slRelOff));
    r34 = DYMsg(r33, @selector(setValue:), @"bars");
    r35 = DYMsg(self, @selector(slTopAlpha));
    r36 = DYMsg(r35, @selector(setValue:), @"bars");
    r37 = DYMsg(self, @selector(handleBarsSliderChanged));
    goto label_0x44fc18;

label_0x44fad0: ;
    r38 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsElemAdj.%@.");
    r40 = DYMsg(r39, @selector(stringByAppendingString:), @"x");
    r41 = DYMsg(r38, @selector(removeObjectForKey:), r40);
    r42 = DYMsg(r39, @selector(stringByAppendingString:), @"y");
    r43 = DYMsg(r38, @selector(removeObjectForKey:), r42);
    r44 = DYMsg(r39, @selector(stringByAppendingString:), @"s");
    r45 = DYMsg(r38, @selector(removeObjectForKey:), r44);
    r46 = DYMsg(r39, @selector(stringByAppendingString:), @"a");
    r47 = DYMsg(r38, @selector(removeObjectForKey:), r46);
    r48 = DYMsg(self, @selector(slElemX));
    r49 = DYMsg(r48, @selector(setValue:), r46);
    r50 = DYMsg(self, @selector(slElemY));
    r51 = DYMsg(r50, @selector(setValue:), r46);
    r52 = DYMsg(self, @selector(slElemS));
    r53 = DYMsg(r52, @selector(setValue:), r46);
    r54 = DYMsg(self, @selector(slElemA));
    r55 = DYMsg(r54, @selector(setValue:), r46);
    r56 = DYMsg(self, @selector(handleElemSliderChanged));

label_0x44fc18: ;
    return;
}

// [0x44fc24..0x44fc7c]
- (void)handleDone {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x44cbd8(self);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x44fc7c..0x44fd7c]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v3, v30;
    r1 = DYMsg(self, @selector(superview));
    r2 = DYMsg(handlePan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(center));
    r4 = DYMsg(self, @selector(superview));
    if (!r4) goto label_0x44fd44;
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, r1);
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, r1);
    r9 = DYMsg(self, @selector(superview));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, v30, r1);
    r12 = DYMsg(self, @selector(superview));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYCallSDK(CGRectGetHeight, r13, v30, r1);

label_0x44fd44: ;
    r15 = DYMsg(self, @selector(setCenter:), v2);
    r16 = DYMsg(self, @selector(superview));
    r17 = DYMsg(handlePan, @selector(setTranslation:inView:), r16, v3);
    return;
}

// [0x44fd7c..0x44ff00]
- (void)selectTabByID:(id)selectTabByID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3, v30;
    r1 = DYMsg(selectTabByID, @selector(length));
    if (!r1) goto label_0x44fef4;
    r2 = hook_or_fn_0x450608(r1, v30, selectTabByID);
    r3 = DYMsg(r2, @selector(count));
    if (0 >= r3) goto label_0x44fef0;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(r5, @selector(isEqualToString:), selectTabByID);
    if (r6) goto label_0x44fdf8;
    goto label_0x44fdb4;
    r7 = DYMsg(self, @selector(setActiveTabIndex:), (0 + 1));
    r8 = DYMsg(self, @selector(updateTabStyles));
    r9 = DYMsg(self, @selector(rebuildSlidersForActiveTab));
    r10 = DYMsg(self, @selector(tabButtons));
    r11 = DYMsg(r10, @selector(count));
    if ((0 + 1) >= r11) goto label_0x44fef0;
    r12 = DYMsg(self, @selector(tabButtons));
    r13 = DYMsg(r12, @selector(objectAtIndexedSubscript:), (0 + 1));
    r14 = DYMsg(self, @selector(tabScroll));
    r15 = DYMsg(r14, @selector(contentSize));
    r16 = DYMsg(self, @selector(tabScroll));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYCallSDK(CGRectGetWidth, r17, v30, (0 + 1));
    r19 = DYMsg(r13, @selector(frame));
    r20 = DYCallSDK(CGRectGetMidX, r19, v30, (0 + 1));
    r21 = DYMsg(self, @selector(tabScroll));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYCallSDK(CGRectGetWidth, r22, v30, (0 + 1));
    r24 = DYMsg(self, @selector(tabScroll));
    r25 = DYMsg(r24, @selector(setContentOffset:animated:), 0, v3);

label_0x44fef4: ;
    return;

label_0x44fdb4: ;
label_0x44fdf8: ;
label_0x44fef0: ;
    return;
}

// [0x44ff00..0x44ff0c]
- (NSInteger)activeTabIndex {
    return self->_activeTabIndex;
}

// [0x44ff0c..0x44ff18]
- (void)setActiveTabIndex:(NSInteger)activeTabIndex {
    self->_activeTabIndex = activeTabIndex;
    return;
}

// [0x44ff18..0x44ff24]
- (id)tabScroll {
    return self->_tabScroll;
}

// [0x44ff24..0x44ff50]
- (void)setTabScroll:(id)tabScroll {
    self->_tabScroll = tabScroll;
    return;
}

// [0x44ff50..0x44ff5c]
- (id)tabButtons {
    return self->_tabButtons;
}

// [0x44ff5c..0x44ff88]
- (void)setTabButtons:(id)tabButtons {
    self->_tabButtons = tabButtons;
    return;
}

// [0x44ff88..0x44ff94]
- (id)rowsContainer {
    return self->_rowsContainer;
}

// [0x44ff94..0x44ffc0]
- (void)setRowsContainer:(id)rowsContainer {
    self->_rowsContainer = rowsContainer;
    return;
}

// [0x44ffc0..0x44ffcc]
- (id)slNickS {
    return self->_slNickS;
}

// [0x44ffcc..0x44fff8]
- (void)setSlNickS:(id)slNickS {
    self->_slNickS = slNickS;
    return;
}

// [0x44fff8..0x450004]
- (id)slNickA {
    return self->_slNickA;
}

// [0x450004..0x450030]
- (void)setSlNickA:(id)slNickA {
    self->_slNickA = slNickA;
    return;
}

// [0x450030..0x45003c]
- (id)slDescS {
    return self->_slDescS;
}

// [0x45003c..0x450068]
- (void)setSlDescS:(id)slDescS {
    self->_slDescS = slDescS;
    return;
}

// [0x450068..0x450074]
- (id)slDescA {
    return self->_slDescA;
}

// [0x450074..0x4500a0]
- (void)setSlDescA:(id)slDescA {
    self->_slDescA = slDescA;
    return;
}

// [0x4500a0..0x4500ac]
- (id)slOffY {
    return self->_slOffY;
}

// [0x4500ac..0x4500d8]
- (void)setSlOffY:(id)slOffY {
    self->_slOffY = slOffY;
    return;
}

// [0x4500d8..0x4500e4]
- (id)lblNickS {
    return self->_lblNickS;
}

// [0x4500e4..0x450110]
- (void)setLblNickS:(id)lblNickS {
    self->_lblNickS = lblNickS;
    return;
}

// [0x450110..0x45011c]
- (id)lblNickA {
    return self->_lblNickA;
}

// [0x45011c..0x450148]
- (void)setLblNickA:(id)lblNickA {
    self->_lblNickA = lblNickA;
    return;
}

// [0x450148..0x450154]
- (id)lblDescS {
    return self->_lblDescS;
}

// [0x450154..0x450180]
- (void)setLblDescS:(id)lblDescS {
    self->_lblDescS = lblDescS;
    return;
}

// [0x450180..0x45018c]
- (id)lblDescA {
    return self->_lblDescA;
}

// [0x45018c..0x4501b8]
- (void)setLblDescA:(id)lblDescA {
    self->_lblDescA = lblDescA;
    return;
}

// [0x4501b8..0x4501c4]
- (id)lblOffY {
    return self->_lblOffY;
}

// [0x4501c4..0x4501f0]
- (void)setLblOffY:(id)lblOffY {
    self->_lblOffY = lblOffY;
    return;
}

// [0x4501f0..0x4501fc]
- (id)slProgOff {
    return self->_slProgOff;
}

// [0x4501fc..0x450228]
- (void)setSlProgOff:(id)slProgOff {
    self->_slProgOff = slProgOff;
    return;
}

// [0x450228..0x450234]
- (id)slStoryOff {
    return self->_slStoryOff;
}

// [0x450234..0x450260]
- (void)setSlStoryOff:(id)slStoryOff {
    self->_slStoryOff = slStoryOff;
    return;
}

// [0x450260..0x45026c]
- (id)slRelOff {
    return self->_slRelOff;
}

// [0x45026c..0x450298]
- (void)setSlRelOff:(id)slRelOff {
    self->_slRelOff = slRelOff;
    return;
}

// [0x450298..0x4502a4]
- (id)slTopAlpha {
    return self->_slTopAlpha;
}

// [0x4502a4..0x4502d0]
- (void)setSlTopAlpha:(id)slTopAlpha {
    self->_slTopAlpha = slTopAlpha;
    return;
}

// [0x4502d0..0x4502dc]
- (id)lblProgOff {
    return self->_lblProgOff;
}

// [0x4502dc..0x450308]
- (void)setLblProgOff:(id)lblProgOff {
    self->_lblProgOff = lblProgOff;
    return;
}

// [0x450308..0x450314]
- (id)lblStoryOff {
    return self->_lblStoryOff;
}

// [0x450314..0x450340]
- (void)setLblStoryOff:(id)lblStoryOff {
    self->_lblStoryOff = lblStoryOff;
    return;
}

// [0x450340..0x45034c]
- (id)lblRelOff {
    return self->_lblRelOff;
}

// [0x45034c..0x450378]
- (void)setLblRelOff:(id)lblRelOff {
    self->_lblRelOff = lblRelOff;
    return;
}

// [0x450378..0x450384]
- (id)lblTopAlpha {
    return self->_lblTopAlpha;
}

// [0x450384..0x4503b0]
- (void)setLblTopAlpha:(id)lblTopAlpha {
    self->_lblTopAlpha = lblTopAlpha;
    return;
}

// [0x4503b0..0x4503bc]
- (id)slElemX {
    return self->_slElemX;
}

// [0x4503bc..0x4503e8]
- (void)setSlElemX:(id)slElemX {
    self->_slElemX = slElemX;
    return;
}

// [0x4503e8..0x4503f4]
- (id)slElemY {
    return self->_slElemY;
}

// [0x4503f4..0x450420]
- (void)setSlElemY:(id)slElemY {
    self->_slElemY = slElemY;
    return;
}

// [0x450420..0x45042c]
- (id)slElemS {
    return self->_slElemS;
}

// [0x45042c..0x450458]
- (void)setSlElemS:(id)slElemS {
    self->_slElemS = slElemS;
    return;
}

// [0x450458..0x450464]
- (id)slElemA {
    return self->_slElemA;
}

// [0x450464..0x450490]
- (void)setSlElemA:(id)slElemA {
    self->_slElemA = slElemA;
    return;
}

// [0x450490..0x45049c]
- (id)lblElemX {
    return self->_lblElemX;
}

// [0x45049c..0x4504c8]
- (void)setLblElemX:(id)lblElemX {
    self->_lblElemX = lblElemX;
    return;
}

// [0x4504c8..0x4504d4]
- (id)lblElemY {
    return self->_lblElemY;
}

// [0x4504d4..0x450500]
- (void)setLblElemY:(id)lblElemY {
    self->_lblElemY = lblElemY;
    return;
}

// [0x450500..0x45050c]
- (id)lblElemS {
    return self->_lblElemS;
}

// [0x45050c..0x450538]
- (void)setLblElemS:(id)lblElemS {
    self->_lblElemS = lblElemS;
    return;
}

// [0x450538..0x450544]
- (id)lblElemA {
    return self->_lblElemA;
}

// [0x450544..0x450570]
- (void)setLblElemA:(id)lblElemA {
    self->_lblElemA = lblElemA;
    return;
}


@end
