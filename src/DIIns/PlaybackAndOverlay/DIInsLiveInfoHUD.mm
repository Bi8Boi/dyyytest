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
    r1 = [arg0[0x20] removeFromSuperview];
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 postNotificationName:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x890550, __global_block_0x450654);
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
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x450698..0x4506cc] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x450698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] removeFromSuperview];
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 postNotificationName:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
    return r2;
}

// [0x4506cc..0x45073c] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4506cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:arg0];
    if (!r2) goto label_0x45072c;
    r3 = [(id)r2 floatValue];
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
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [NSString stringWithFormat:@"DYInsElemAdj.%@."];
    r5 = [(id)r4 stringByAppendingString:@"x"];
    r6 = [(id)r3 objectForKey:r5];
    r7 = [(id)r4 stringByAppendingString:@"y"];
    r8 = [(id)r3 objectForKey:r7];
    r9 = [(id)r4 stringByAppendingString:@"s"];
    r10 = [(id)r3 objectForKey:r9];
    r11 = [(id)r4 stringByAppendingString:@"a"];
    r12 = [(id)r3 objectForKey:r11];
    if (!r10) goto label_0x450900;
    r13 = [(id)r10 doubleValue];
    if (d0 <= 5) goto label_0x450900;
    r14 = [(id)r4 stringByAppendingString:@"s"];
    r15 = [(id)r3 removeObjectForKey:r14];
    if (!r12) goto label_0x4508fc;
    r16 = [(id)r12 doubleValue];
    if (d0 hi 0.5) goto label_0x4508f4;
    r17 = [(id)r4 stringByAppendingString:@"a"];
    r18 = [(id)r3 removeObjectForKey:r17];

label_0x4508f4: ;
    goto label_0x450904;

label_0x4508fc: ;

label_0x450900: ;

label_0x450904: ;
    if (!arg1) goto label_0x45091c;
    if (!r6) goto label_0x450914;
    r19 = [(id)r6 doubleValue];
    goto label_0x450918;

label_0x450914: ;

label_0x450918: ;
    *arg1 = d0;

label_0x45091c: ;
    if (!arg2) goto label_0x450938;
    if (!r8) goto label_0x450930;
    r20 = [(id)r8 doubleValue];
    goto label_0x450934;

label_0x450930: ;

label_0x450934: ;
    *arg2 = d0;

label_0x450938: ;
    if (!arg3) goto label_0x45096c;
    if (!0) goto label_0x450964;
    r21 = [0 doubleValue];
    goto label_0x450968;

label_0x450964: ;

label_0x450968: ;
    *arg3 = d0;

label_0x45096c: ;
    if (!v4) goto label_0x450990;
    if (!0) goto label_0x450988;
    r22 = [0 doubleValue];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x44e314;
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setCornerRadius:22];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = [(id)r1 setClipsToBounds:1];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setBorderWidth:0.6];
    r9 = [UIColor colorWithWhite:1 alpha:v3];
    r10 = [(id)r9 CGColor];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 setBorderColor:r10];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setZPosition:r10];
    r15 = [UIBlurEffect effectWithStyle:20];
    r16 = [[UIVisualEffectView alloc] initWithEffect:r15];
    r17 = [(id)r1 bounds];
    r18 = [(id)r16 setFrame:CGRectMake(9999, 0.22, d2, d3)];
    r19 = [(id)r16 setAutoresizingMask:18];
    r20 = [(id)r1 addSubview:r16];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, @selector(initWithFrame:), r16);
    r22 = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, (d12 + -126), 22)];
    r23 = [(id)r22 setText:@"播放页实时调节（仅原生）"];
    r24 = [UIFont systemFontOfSize:@"播放页实时调节（仅原生）" weight:v3];
    r25 = [(id)r22 setFont:r24];
    r26 = [UIColor whiteColor];
    r27 = [(id)r22 setTextColor:r26];
    r28 = [(id)r1 addSubview:r22];
    r29 = [UIButton buttonWithType:1];
    r30 = [(id)r29 setFrame:CGRectMake((d12 + -108), 10, 46, 26)];
    r31 = [(id)r29 setTitle:@"重置" forState:0];
    r32 = [UIColor colorWithWhite:@"重置" alpha:0];
    r33 = [(id)r29 setTitleColor:r32 forState:0];
    r34 = [UIFont systemFontOfSize:r32 weight:0];
    r35 = [(id)r29 titleLabel];
    r36 = [(id)r35 setFont:r34];
    r37 = [UIColor colorWithWhite:r34 alpha:0];
    r38 = [(id)r29 setBackgroundColor:r37];
    r39 = [(id)r29 layer];
    r40 = [(id)r39 setCornerRadius:13];
    r41 = [(id)r29 addTarget:r1 action:@selector(handleReset) forControlEvents:64];
    r42 = [(id)r1 addSubview:r29];
    r43 = [UIButton buttonWithType:1];
    r44 = [(id)r43 setFrame:CGRectMake((d12 + -56), 10, 44, 26)];
    r45 = [(id)r43 setTitle:@"完成" forState:0];
    r46 = [UIColor blackColor];
    r47 = [(id)r43 setTitleColor:r46 forState:0];
    r48 = [UIFont systemFontOfSize:r46 weight:0];
    r49 = [(id)r43 titleLabel];
    r50 = [(id)r49 setFont:r48];
    r51 = [UIColor whiteColor];
    r52 = [(id)r43 setBackgroundColor:r51];
    r53 = [(id)r43 layer];
    r54 = [(id)r53 setCornerRadius:13];
    r55 = [(id)r43 addTarget:r1 action:@selector(handleDone) forControlEvents:64];
    r56 = [(id)r1 addSubview:r43];
    r57 = [[UIScrollView alloc] initWithFrame:CGRectMake(12, 42, 44, 30)];
    r1->_tabScroll = r57;
    r58 = [r1->_tabScroll setShowsHorizontalScrollIndicator:0];
    r59 = [r1->_tabScroll setAlwaysBounceHorizontal:1];
    r60 = [(id)r1 addSubview:r1->_tabScroll];
    r61 = hook_or_fn_0x450608(r60, @selector(initWithFrame:), r1->_tabScroll, @selector(handleDone));
    r62 = [(id)r61 count];
    r63 = [NSMutableArray arrayWithCapacity:r62];
    r64 = [(id)r61 count];
    if (0 >= r64) goto label_0x44e22c;
    r65 = [(id)r61 objectAtIndexedSubscript:0];
    r66 = [(id)r65 objectForKeyedSubscript:@"title"];
    r67 = [UIButton buttonWithType:1];
    r68 = [(id)r67 setTag:0];
    r69 = [(id)r67 setTitle:r66 forState:0];
    r70 = [UIFont systemFontOfSize:r66 weight:0];
    r71 = [(id)r67 titleLabel];
    r72 = [(id)r71 setFont:r70];
    r73 = [(id)r67 titleLabel];
    r74 = [(id)r73 font];
    r75 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x60 count:1];
    r76 = [(id)r66 sizeWithAttributes:r75];
    r77 = [(id)r67 setFrame:CGRectMake(12.5, 2, 44, 26)];
    r78 = [(id)r67 layer];
    r79 = [(id)r78 setCornerRadius:13];
    r80 = [(id)r67 addTarget:r1 action:@selector(handleTabTapped:) forControlEvents:64];
    r81 = [r1->_tabScroll addSubview:r67];
    r82 = [(id)r63 addObject:r67];
    goto label_0x44e0d4;

label_0x44e22c: ;
    r83 = [r1->_tabScroll setContentSize:v2];
    r1->_tabButtons = r63;
    r84 = DY_SDK_CALL(CGRectGetHeight, [UIView alloc]);
    r85 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 78, d2, (d0 + -82))];
    r1->_rowsContainer = r85;
    r86 = [(id)r1 addSubview:r1->_rowsContainer];
    r1->_activeTabIndex = 0;
    r87 = [(id)r1 updateTabStyles];
    r88 = [(id)r1 rebuildSlidersForActiveTab];
    r89 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handlePan:)];
    r90 = [(id)r89 setDelegate:r1];
    r91 = [(id)r89 setCancelsTouchesInView:0];
    r92 = [(id)r1 addGestureRecognizer:r89];

label_0x44e314: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x44e348;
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
    r1 = [self tabButtons];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x44e468;

label_0x44e3b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x44e3c0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] tag];
    r5 = [self activeTabIndex];
    if (r4 != r5) goto label_0x44e3f4;
    r6 = [UIColor whiteColor];
    goto label_0x44e40c;
    r7 = [(id)r6 colorWithWhite:r6 alpha:v3];
    r8 = [(*v8)[0] setBackgroundColor:r7];
    if (r4 != r5) goto label_0x44e430;
    r9 = [UIColor blackColor];
    goto label_0x44e448;
    r10 = [UIColor colorWithWhite:r7 alpha:v3];
    r11 = [(*v8)[0] setTitleColor:r10 forState:0];
    if ((0 + 1) < r2) goto label_0x44e3b4;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x44e3b0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x44e47c;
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
    r1 = [handleTabTapped tag];
    r2 = [self activeTabIndex];
    if (r1 == r2) goto label_0x44e4d8;
    r3 = [handleTabTapped tag];
    r4 = [self setActiveTabIndex:r3];
    r5 = [[UISelectionFeedbackGenerator alloc] init];
    r6 = [(id)r5 selectionChanged];
    r7 = [self updateTabStyles];
    r8 = [self rebuildSlidersForActiveTab];

label_0x44e4d8: ;
    return;
}

// [0x44e4e4..0x44e69c]
- (id)makeRowIn:(id)makeRowIn name:(id)name y:(double)y slider:(id *)slider min:(float)min max:(float)max val:(float)val action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v30;
    double d11 = 0.0, d12 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, makeRowIn, name);
    r3 = [[UILabel alloc] initWithFrame:CGRectMake(16, name, 78, 15)];
    r4 = [(id)r3 setText:name];
    r5 = [UIFont systemFontOfSize:name weight:name];
    r6 = [(id)r3 setFont:r5];
    r7 = [UIColor colorWithWhite:r5 alpha:name];
    r8 = [(id)r3 setTextColor:r7];
    r9 = [makeRowIn addSubview:r3];
    r10 = [[UILabel alloc] initWithFrame:CGRectMake((d12 + -78), 1, 62, 15)];
    r11 = [(id)r10 setTextAlignment:2];
    r12 = [UIFont monospacedDigitSystemFontOfSize:2 weight:name];
    r13 = [(id)r10 setFont:r12];
    r14 = [UIColor whiteColor];
    r15 = [(id)r10 setTextColor:r14];
    r16 = [makeRowIn addSubview:r10];
    r17 = [[UISlider alloc] initWithFrame:CGRectMake(16, (d11 + 15), (d12 + -32), 26)];
    r18 = [(id)r17 setMinimumValue:r10];
    r19 = [(id)r17 setMaximumValue:r10];
    r20 = [(id)r17 setValue:r10];
    r21 = [UIColor whiteColor];
    r22 = [(id)r17 setMinimumTrackTintColor:r21];
    r23 = [UIColor colorWithWhite:r21 alpha:name];
    r24 = [(id)r17 setMaximumTrackTintColor:r23];
    r25 = [(id)r17 addTarget:self action:slider forControlEvents:0x1000];
    r26 = [makeRowIn addSubview:r17];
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
    r1 = [self rowsContainer];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf8) count:16];
    if (!r3) goto label_0x44e72c;

label_0x44e6f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x44e708;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x44e708: ;
    r5 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r3) goto label_0x44e6fc;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf8) count:16];
    if (r6) goto label_0x44e6f8;
    r7 = hook_or_fn_0x450608(r2, &local_0x60, (v29 - 0xf8));
    r8 = [self activeTabIndex];
    r9 = [(id)r7 objectAtIndexedSubscript:r8];
    r10 = [(id)r9 objectForKeyedSubscript:@"id"];
    r11 = [(id)r10 isEqualToString:@"global"];
    if (!r11) goto label_0x44e99c;
    r12 = [self rowsContainer];
    r13 = hook_or_fn_0x4506cc(@"DYInsNicknameScale", @"global", (v29 - 0xf8));
    r14 = [self makeRowIn:r12 name:@"昵称缩放" y:&(self->_slNickS) slider:@selector(handleGlobalSliderChanged) min:v6 max:v7 val:0x43200000 action:v9];
    r15 = [self setLblNickS:r14];
    r16 = [self rowsContainer];
    r17 = hook_or_fn_0x4506cc(@"DYInsNicknameAlpha", r14, @"昵称缩放");
    r18 = [self makeRowIn:r16 name:@"昵称透明" y:&(self->_slNickA) slider:@selector(handleGlobalSliderChanged) min:v6 max:v7 val:0x4045000000000000 action:v9];
    r19 = [self setLblNickA:r18];
    r20 = [self rowsContainer];
    r21 = hook_or_fn_0x4506cc(@"DYInsDescriptionScale", r18, @"昵称透明");
    r22 = [self makeRowIn:r20 name:@"文案缩放" y:&(self->_slDescS) slider:@selector(handleGlobalSliderChanged) min:v6 max:v7 val:0x4055000000000000 action:v9];
    r23 = [self setLblDescS:r22];
    r24 = [self rowsContainer];
    r25 = hook_or_fn_0x4506cc(@"DYInsDescriptionAlpha", r22, @"文案缩放");
    r26 = [self makeRowIn:r24 name:@"文案透明" y:&(self->_slDescA) slider:@selector(handleGlobalSliderChanged) min:v6 max:v7 val:0x5c0000 action:v9];
    r27 = [self setLblDescA:r26];
    r28 = [self rowsContainer];
    r29 = hook_or_fn_0x4506cc(@"DYInsInfoOffset", r26, @"文案透明");
    r30 = [self makeRowIn:r28 name:@"整体上移" y:&(self->_slOffY) slider:@selector(handleGlobalSliderChanged) min:v6 max:v7 val:0x42f00000 action:v9];
    r31 = [self setLblOffY:r30];
    r32 = [self refreshGlobalLabels];
    goto label_0x44ef88;

label_0x44e99c: ;
    r33 = [(id)r10 isEqualToString:@"rightStack"];
    if (!r33) goto label_0x44ec1c;
    r34 = [self rowsContainer];
    r35 = hook_or_fn_0x44d008(r34, @"rightStack");
    r36 = [self makeRowIn:r34 name:@"左右偏移" y:&(self->_slElemX) slider:@selector(handleRightStackSliderChanged) min:v6 max:v7 val:0xc2c80000 action:v9];
    r37 = [self setLblElemX:r36];
    r38 = [self rowsContainer];
    r39 = hook_or_fn_0x44d038(r38, r36, @"左右偏移");
    r40 = [self makeRowIn:r38 name:@"上下偏移" y:&(self->_slElemY) slider:@selector(handleRightStackSliderChanged) min:v6 max:v7 val:0x43160000 action:v9];
    r41 = [self setLblElemY:r40];
    r42 = [self rowsContainer];
    r43 = hook_or_fn_0x44d068(r42, r40, @"上下偏移");
    r44 = [self makeRowIn:r42 name:@"整体缩放" y:&(self->_slElemS) slider:@selector(handleRightStackSliderChanged) min:v6 max:v7 val:0x430c0000 action:v9];
    r45 = [self setLblElemS:r44];
    r46 = [self rowsContainer];
    r47 = hook_or_fn_0x44d098(r46, r44, @"整体缩放");
    r48 = [self makeRowIn:r46 name:@"透明度" y:&(self->_slElemA) slider:@selector(handleRightStackSliderChanged) min:v6 max:v7 val:0x42c80000 action:v9];
    r49 = [self setLblElemA:r48];
    r50 = [self slElemX];
    r51 = [self slElemY];
    r52 = [self slElemS];
    r53 = [self slElemA];
    r54 = [NSArray arrayWithObjects:&local_0xa8 count:4];
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x20 objects:&local_0xc8 count:16];
    if (!r55) goto label_0x44ec14;

label_0x44ebd0: ;

label_0x44ebd8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x44ebe8;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x44ebe8: ;
    r57 = [v8[0] addTarget:self action:@selector(handleRightStackSliderCommit) forControlEvents:448];
    if ((0 + 1) < r55) goto label_0x44ebd8;
    r58 = [(id)r54 countByEnumeratingWithState:&local_0x20 objects:&local_0xc8 count:16];
    if (r58) goto label_0x44ebd0;

label_0x44ec14: ;
    goto label_0x44ef7c;

label_0x44ec1c: ;
    r59 = [(id)r10 isEqualToString:@"bars"];
    if (!r59) goto label_0x44edac;
    r60 = [self rowsContainer];
    r61 = hook_or_fn_0x4506cc(@"DYInsProgressOffset", @"bars");
    r62 = [self makeRowIn:r60 name:@"进度条上移" y:&(self->_slProgOff) slider:@selector(handleBarsSliderChanged) min:v6 max:v7 val:0x42f00000 action:v9];
    r63 = [self setLblProgOff:r62];
    r64 = [self rowsContainer];
    r65 = hook_or_fn_0x4506cc(@"DYInsStoryIndicatorOffset", r62, @"进度条上移");
    r66 = [self makeRowIn:r64 name:@"图片指示器上移" y:&(self->_slStoryOff) slider:@selector(handleBarsSliderChanged) min:v6 max:v7 val:0x4047000000000000 action:v9];
    r67 = [self setLblStoryOff:r66];
    r68 = [self rowsContainer];
    r69 = hook_or_fn_0x4506cc(@"DYInsRelatedBarOffset", r66, @"图片指示器上移");
    r70 = [self makeRowIn:r68 name:@"底部相关上移" y:&(self->_slRelOff) slider:@selector(handleBarsSliderChanged) min:v6 max:v7 val:0x4057000000000000 action:v9];
    r71 = [self setLblRelOff:r70];
    r72 = [self rowsContainer];
    r73 = hook_or_fn_0x4506cc(@"DYInsTopBarAlpha", r70, @"底部相关上移");
    r74 = [self makeRowIn:r72 name:@"顶栏透明度" y:&(self->_slTopAlpha) slider:@selector(handleBarsSliderChanged) min:v6 max:v7 val:0x5c1000 action:v9];
    r75 = [self setLblTopAlpha:r74];
    r76 = [self refreshBarsLabels];
    goto label_0x44ef88;

label_0x44edac: ;
    r77 = hook_or_fn_0x45073c(r10, &local_0x18, &local_0x10, &local_0x8);
    r78 = [self rowsContainer];
    r79 = [self makeRowIn:r78 name:@"左右偏移 X" y:&(self->_slElemX) slider:@selector(handleElemSliderChanged) min:v6 max:v7 val:0 action:0x42f00000];
    r80 = [self setLblElemX:r79];
    r81 = [self rowsContainer];
    r82 = [self makeRowIn:r81 name:@"上下偏移 Y" y:&(self->_slElemY) slider:@selector(handleElemSliderChanged) min:v6 max:v7 val:0 action:0x4047000000000000];
    r83 = [self setLblElemY:r82];
    r84 = [self rowsContainer];
    r85 = [self makeRowIn:r84 name:@"缩放比例" y:&(self->_slElemS) slider:@selector(handleElemSliderChanged) min:v6 max:v7 val:0 action:0x43200000];
    r86 = [self setLblElemS:r85];
    r87 = [self rowsContainer];
    r88 = [self makeRowIn:r87 name:@"透明度" y:&(self->_slElemA) slider:@selector(handleElemSliderChanged) min:v6 max:v7 val:0 action:0x42c80000];
    r89 = [self setLblElemA:r88];

label_0x44ef7c: ;
    r90 = [self refreshElemLabels];
    if ((*stack_chk_guard) != v8) goto label_0x44efa0;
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
    r1 = [self slNickS];
    r2 = [(id)r1 value];
    r3 = [NSString stringWithFormat:@"%.0f%%"];
    r4 = [self lblNickS];
    r5 = [(id)r4 setText:r3];
    r6 = [self slNickA];
    r7 = [(id)r6 value];
    r8 = [NSString stringWithFormat:@"%.0f%%"];
    r9 = [self lblNickA];
    r10 = [(id)r9 setText:r8];
    r11 = [self slDescS];
    r12 = [(id)r11 value];
    r13 = [NSString stringWithFormat:@"%.0f%%"];
    r14 = [self lblDescS];
    r15 = [(id)r14 setText:r13];
    r16 = [self slDescA];
    r17 = [(id)r16 value];
    r18 = [NSString stringWithFormat:@"%.0f%%"];
    r19 = [self lblDescA];
    r20 = [(id)r19 setText:r18];
    r21 = [self slOffY];
    r22 = [(id)r21 value];
    r23 = [NSString stringWithFormat:@"+%.0fpt"];
    r24 = [self lblOffY];
    r25 = [(id)r24 setText:r23];
    return;
}

// [0x44f130..0x44f278]
- (void)refreshBarsLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [self slProgOff];
    r2 = [(id)r1 value];
    r3 = [NSString stringWithFormat:@"+%.0fpt"];
    r4 = [self lblProgOff];
    r5 = [(id)r4 setText:r3];
    r6 = [self slStoryOff];
    r7 = [(id)r6 value];
    r8 = [NSString stringWithFormat:@"+%.0fpt"];
    r9 = [self lblStoryOff];
    r10 = [(id)r9 setText:r8];
    r11 = [self slRelOff];
    r12 = [(id)r11 value];
    r13 = [NSString stringWithFormat:@"+%.0fpt"];
    r14 = [self lblRelOff];
    r15 = [(id)r14 setText:r13];
    r16 = [self slTopAlpha];
    r17 = [(id)r16 value];
    r18 = [NSString stringWithFormat:@"%.0f%%"];
    r19 = [self lblTopAlpha];
    r20 = [(id)r19 setText:r18];
    return;
}

// [0x44f278..0x44f3c0]
- (void)refreshElemLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [self slElemX];
    r2 = [(id)r1 value];
    r3 = [NSString stringWithFormat:@"%+.0fpt"];
    r4 = [self lblElemX];
    r5 = [(id)r4 setText:r3];
    r6 = [self slElemY];
    r7 = [(id)r6 value];
    r8 = [NSString stringWithFormat:@"%+.0fpt"];
    r9 = [self lblElemY];
    r10 = [(id)r9 setText:r8];
    r11 = [self slElemS];
    r12 = [(id)r11 value];
    r13 = [NSString stringWithFormat:@"%.0f%%"];
    r14 = [self lblElemS];
    r15 = [(id)r14 setText:r13];
    r16 = [self slElemA];
    r17 = [(id)r16 value];
    r18 = [NSString stringWithFormat:@"%.0f%%"];
    r19 = [self lblElemA];
    r20 = [(id)r19 setText:r18];
    return;
}

// [0x44f3c0..0x44f4cc] // Keys: DYInsDescriptionAlpha, DYInsDescriptionScale, DYInsInfoOffset, DYInsNicknameAlpha
- (void)handleGlobalSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2;
    r1 = [self refreshGlobalLabels];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [self slNickS];
    r4 = [(id)r3 value];
    r5 = [(id)r2 setInteger:v2 forKey:@"DYInsNicknameScale"];
    r6 = [self slNickA];
    r7 = [(id)r6 value];
    r8 = [(id)r2 setInteger:v2 forKey:@"DYInsNicknameAlpha"];
    r9 = [self slDescS];
    r10 = [(id)r9 value];
    r11 = [(id)r2 setInteger:v2 forKey:@"DYInsDescriptionScale"];
    r12 = [self slDescA];
    r13 = [(id)r12 value];
    r14 = [(id)r2 setInteger:v2 forKey:@"DYInsDescriptionAlpha"];
    r15 = [self slOffY];
    r16 = [(id)r15 value];
    r17 = [(id)r2 setInteger:v2 forKey:@"DYInsInfoOffset"];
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
    r1 = [self refreshBarsLabels];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [self slProgOff];
    r4 = [(id)r3 value];
    r5 = [(id)r2 setInteger:v2 forKey:@"DYInsProgressOffset"];
    r6 = [self slStoryOff];
    r7 = [(id)r6 value];
    r8 = [(id)r2 setInteger:v2 forKey:@"DYInsStoryIndicatorOffset"];
    r9 = [self slRelOff];
    r10 = [(id)r9 value];
    r11 = [(id)r2 setInteger:v2 forKey:@"DYInsRelatedBarOffset"];
    r12 = [self slTopAlpha];
    r13 = [(id)r12 value];
    r14 = [(id)r2 setInteger:v2 forKey:@"DYInsTopBarAlpha"];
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
    r1 = [self refreshElemLabels];
    r2 = hook_or_fn_0x450608(r1, v30);
    r3 = [self activeTabIndex];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [(id)r4 objectForKeyedSubscript:@"id"];
    r6 = [self slElemX];
    r7 = [(id)r6 value];
    r8 = [self slElemY];
    r9 = [(id)r8 value];
    r10 = [self slElemS];
    r11 = [(id)r10 value];
    r12 = [self slElemA];
    r13 = [(id)r12 value];
    r14 = NSUserDefaults.standardUserDefaults;
    r15 = [NSString stringWithFormat:@"DYInsElemAdj.%@."];
    r16 = [(id)r15 stringByAppendingString:@"x"];
    r17 = [(id)r14 setDouble:r16 forKey:v3];
    r18 = [(id)r15 stringByAppendingString:@"y"];
    r19 = [(id)r14 setDouble:r18 forKey:v3];
    r20 = [(id)r15 stringByAppendingString:@"s"];
    r21 = [(id)r14 setDouble:r20 forKey:v3];
    r22 = [(id)r15 stringByAppendingString:@"a"];
    r23 = [(id)r14 setDouble:r22 forKey:v3];
    r24 = [(id)r5 isEqualToString:@"progress"];
    if (!r24) goto label_0x44f7ac;
    r25 = hook_or_fn_0x007810(r24, v30, @"progress");
    goto label_0x44f7c4;

label_0x44f7ac: ;
    r26 = [(id)r5 isEqualToString:@"publishDate"];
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
    r1 = [self refreshElemLabels];
    g_data_0x88bf0a = 1;
    r2 = [self slElemX];
    r3 = [(id)r2 value];
    g_data_0x8904d0 = d0;
    r4 = [self slElemY];
    r5 = [(id)r4 value];
    g_data_0x8904d8 = d0;
    r6 = [self slElemS];
    r7 = [(id)r6 value];
    g_data_0x88b3f0 = 0.6;
    r8 = [self slElemA];
    r9 = [(id)r8 value];
    g_data_0x88b3e8 = 0.15;
    r10 = NSNotificationCenter.defaultCenter;
    r11 = [(id)r10 postNotificationName:@"DIInsRightStackLiveDidChangeNotification" object:0];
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
    r2 = [self activeTabIndex];
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [(id)r3 objectForKeyedSubscript:@"id"];
    r5 = [(id)r4 isEqualToString:@"global"];
    if (!r5) goto label_0x44f9cc;
    r6 = [self slNickS];
    r7 = [(id)r6 setValue:@"global"];
    r8 = [self slNickA];
    r9 = [(id)r8 setValue:@"global"];
    r10 = [self slDescS];
    r11 = [(id)r10 setValue:@"global"];
    r12 = [self slDescA];
    r13 = [(id)r12 setValue:@"global"];
    r14 = [self slOffY];
    r15 = [(id)r14 setValue:@"global"];
    r16 = [self handleGlobalSliderChanged];
    goto label_0x44fc18;

label_0x44f9cc: ;
    r17 = [(id)r4 isEqualToString:@"rightStack"];
    if (!r17) goto label_0x44fa50;
    r18 = [self slElemX];
    r19 = [(id)r18 setValue:@"rightStack"];
    r20 = [self slElemY];
    r21 = [(id)r20 setValue:@"rightStack"];
    r22 = [self slElemS];
    r23 = [(id)r22 setValue:@"rightStack"];
    r24 = [self slElemA];
    r25 = [(id)r24 setValue:@"rightStack"];
    r26 = hook_or_fn_0x44ce84(r24, @"rightStack");
    r27 = [self refreshElemLabels];
    goto label_0x44fc18;

label_0x44fa50: ;
    r28 = [(id)r4 isEqualToString:@"bars"];
    if (!r28) goto label_0x44fad0;
    r29 = [self slProgOff];
    r30 = [(id)r29 setValue:@"bars"];
    r31 = [self slStoryOff];
    r32 = [(id)r31 setValue:@"bars"];
    r33 = [self slRelOff];
    r34 = [(id)r33 setValue:@"bars"];
    r35 = [self slTopAlpha];
    r36 = [(id)r35 setValue:@"bars"];
    r37 = [self handleBarsSliderChanged];
    goto label_0x44fc18;

label_0x44fad0: ;
    r38 = NSUserDefaults.standardUserDefaults;
    r39 = [NSString stringWithFormat:@"DYInsElemAdj.%@."];
    r40 = [(id)r39 stringByAppendingString:@"x"];
    r41 = [(id)r38 removeObjectForKey:r40];
    r42 = [(id)r39 stringByAppendingString:@"y"];
    r43 = [(id)r38 removeObjectForKey:r42];
    r44 = [(id)r39 stringByAppendingString:@"s"];
    r45 = [(id)r38 removeObjectForKey:r44];
    r46 = [(id)r39 stringByAppendingString:@"a"];
    r47 = [(id)r38 removeObjectForKey:r46];
    r48 = [self slElemX];
    r49 = [(id)r48 setValue:r46];
    r50 = [self slElemY];
    r51 = [(id)r50 setValue:r46];
    r52 = [self slElemS];
    r53 = [(id)r52 setValue:r46];
    r54 = [self slElemA];
    r55 = [(id)r54 setValue:r46];
    r56 = [self handleElemSliderChanged];

label_0x44fc18: ;
    return;
}

// [0x44fc24..0x44fc7c]
- (void)handleDone {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x44cbd8(self);
    r2 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x44fc7c..0x44fd7c]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v3, v30;
    r1 = [self superview];
    r2 = [handlePan translationInView:r1];
    r3 = [self center];
    r4 = [self superview];
    if (!r4) goto label_0x44fd44;
    r5 = [self bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, r1);
    r7 = [self bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, r1);
    r9 = [self superview];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, v30, r1);
    r12 = [self superview];
    r13 = [(id)r12 bounds];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13, v30, r1);

label_0x44fd44: ;
    r15 = [self setCenter:v2];
    r16 = [self superview];
    r17 = [handlePan setTranslation:r16 inView:v3];
    return;
}

// [0x44fd7c..0x44ff00]
- (void)selectTabByID:(id)selectTabByID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3, v30;
    r1 = selectTabByID.length;
    if (!r1) goto label_0x44fef4;
    r2 = hook_or_fn_0x450608(r1, v30, selectTabByID);
    r3 = [(id)r2 count];
    if (0 >= r3) goto label_0x44fef0;
    r4 = [(id)r2 objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"id"];
    r6 = [(id)r5 isEqualToString:selectTabByID];
    if (r6) goto label_0x44fdf8;
    goto label_0x44fdb4;
    r7 = [self setActiveTabIndex:(0 + 1)];
    r8 = [self updateTabStyles];
    r9 = [self rebuildSlidersForActiveTab];
    r10 = [self tabButtons];
    r11 = [(id)r10 count];
    if ((0 + 1) >= r11) goto label_0x44fef0;
    r12 = [self tabButtons];
    r13 = [(id)r12 objectAtIndexedSubscript:(0 + 1)];
    r14 = [self tabScroll];
    r15 = [(id)r14 contentSize];
    r16 = [self tabScroll];
    r17 = [(id)r16 bounds];
    r18 = DY_SDK_CALL(CGRectGetWidth, r17, v30, (0 + 1));
    r19 = [(id)r13 frame];
    r20 = DY_SDK_CALL(CGRectGetMidX, r19, v30, (0 + 1));
    r21 = [self tabScroll];
    r22 = [(id)r21 bounds];
    r23 = DY_SDK_CALL(CGRectGetWidth, r22, v30, (0 + 1));
    r24 = [self tabScroll];
    r25 = [(id)r24 setContentOffset:0 animated:v3];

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

// [0x450570..0x450608]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
