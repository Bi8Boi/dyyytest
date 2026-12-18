// ============================================================================
//  DIXStyleLiveAdjustVC.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXStyleLiveAdjustVC : UIViewController <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x889080 | Instance Size: 136 bytes
//  Members   : 16 ivars, 20 properties, 45 methods, 2 helper/hook funcs
//  Pref Keys : DYInsXCtrl_%@_%@, DYInsXCtrl_actionsGlass_gap, DYInsXCtrl_actions_gap, DYInsXCtrl_iconAdjust_size
//  Class Refs: DIXPassthroughWindow, NSDictionary, NSMutableArray, NSString, NSUserDefaults, UIButton, UIColor, UIControl (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a5ea8..0x4a5f3c] // Refs: UIControl, UIScrollView
DYVal hook_or_fn_0x4a5ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(view));
    if (!r1) goto label_0x4a5f24;

label_0x4a5ee0: ;
    r2 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x4a5f20;
    r4 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4);
    if ((r5 & 1)) goto label_0x4a5f20;
    r6 = DYMsg(r1, @selector(superview));
    if (!r6) goto label_0x4a5f24;
    goto label_0x4a5ee0;

label_0x4a5f24: ;
    return (r6 != 0);

label_0x4a5f20: ;
    return (DYVal)DYVal();
}

// [0x4a5f3c..0x4a5f74]
DYVal hook_or_fn_0x4a5f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(panelGlass));
    r2 = hook_or_fn_0x492394(r1, 0, 1, arg3);
    return r1;
}

#pragma mark - @implementation DIXStyleLiveAdjustVC

@implementation DIXStyleLiveAdjustVC

// [0x4a5f74..0x4a67d8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104;
    DYVal local_0x40, local_0x48, local_0x80, local_0x88;
    DYVal stack_chk_guard, v2, v5, v6, v7;
    double d2 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXStyleLiveAdjustVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, @selector(viewDidLoad), r2);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(safeAreaInsets));
    r10 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    self->_panelGlass = r10;
    r11 = DYMsg(self->_panelGlass, @selector(setFrame:), CGRectMake(((d9 - d8) * 0.5), 54, d2, 332));
    r12 = DYMsg(self->_panelGlass, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerRadius:), 26);
    r14 = DYMsg(self->_panelGlass, @selector(setClipsToBounds:), 1);
    r15 = DYMsg(self, @selector(view));
    r16 = DYMsg(r15, @selector(addSubview:), self->_panelGlass);
    r17 = DYMsg(objc_getClass("DIXPassthroughWindow"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, g_data_0x88bd00, r17, self->_panelGlass);
    if (!(r18 & 1)) goto label_0x4a60b4;
    r19 = DYMsg(g_data_0x88bd00, @selector(setInteractiveCardView:), self->_panelGlass);
    r20 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handlePanelPan:));
    r21 = DYMsg(r20, @selector(setDelegate:), self);
    r22 = DYMsg(self->_panelGlass, @selector(addGestureRecognizer:), r20);
    r23 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x48, r20, @selector(handlePanelPan:));
    r24 = DYMsg(self->_panelGlass, @selector(contentView));
    r25 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -36) * 0.5), 7, 36, 4));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r20, @selector(handlePanelPan:));
    r27 = DYMsg(r25, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(r25, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 2);
    r30 = DYMsg(r25, @selector(setUserInteractionEnabled:), 0);
    r31 = DYMsg(r24, @selector(addSubview:), r25);
    r32 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 18, 148, 22));
    r33 = DYMsg(r32, @selector(setText:), @"X 样式控件调节");
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"X 样式控件调节", @selector(handlePanelPan:));
    r35 = DYMsg(r32, @selector(setFont:), r34);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r37 = DYMsg(r32, @selector(setTextColor:), r36);
    r38 = DYMsg(r24, @selector(addSubview:), r32);
    r39 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake((d8 + -170), 16, 56, 26));
    r41 = DYMsg(r39, @selector(setTitle:forState:), @"全重置", 0);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"全重置", 0);
    r43 = DYMsg(r39, @selector(setTitleColor:forState:), r42, 0);
    r44 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r42, 0);
    r45 = DYMsg(r39, @selector(titleLabel));
    r46 = DYMsg(r45, @selector(setFont:), r44);
    r47 = DYMsg(r39, @selector(addTarget:action:forControlEvents:), self, @selector(handleResetAll), 64);
    r48 = DYMsg(r24, @selector(addSubview:), r39);
    r49 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r50 = DYMsg(r49, @selector(setFrame:), CGRectMake((d8 + -112), 16, 46, 26));
    r51 = DYMsg(r49, @selector(setTitle:forState:), @"重置", 0);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"重置", 0);
    r53 = DYMsg(r49, @selector(setTitleColor:forState:), r52, 0);
    r54 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r52, 0);
    r55 = DYMsg(r49, @selector(titleLabel));
    r56 = DYMsg(r55, @selector(setFont:), r54);
    r57 = DYMsg(r49, @selector(addTarget:action:forControlEvents:), self, @selector(handleResetCurrent), 64);
    r58 = DYMsg(r24, @selector(addSubview:), r49);
    r59 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r60 = DYMsg(r59, @selector(setFrame:), CGRectMake((d8 + -62), 16, 48, 26));
    r61 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleResetCurrent));
    r62 = DYMsg(r59, @selector(setBackgroundColor:), r61);
    r63 = DYMsg(r59, @selector(layer));
    r64 = DYMsg(r63, @selector(setCornerRadius:), 13);
    r65 = DYMsg(r59, @selector(setTitle:forState:), @"完成", 0);
    r66 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r67 = DYMsg(r59, @selector(setTitleColor:forState:), r66, 0);
    r68 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r66, 0);
    r69 = DYMsg(r59, @selector(titleLabel));
    r70 = DYMsg(r69, @selector(setFont:), r68);
    r71 = DYMsg(r59, @selector(addTarget:action:forControlEvents:), self, @selector(handleDone), 64);
    r72 = DYMsg(r24, @selector(addSubview:), r59);
    r73 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 50, (d8 + -28), 32));
    self->_tabScroll = r73;
    r74 = DYMsg(self->_tabScroll, @selector(setShowsHorizontalScrollIndicator:), 0);
    r75 = DYMsg(r24, @selector(addSubview:), self->_tabScroll);
    r76 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(count));
    r77 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r76);
    r78 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(count));
    if (0 >= r78) goto label_0x4a65f4;
    r79 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(objectAtIndexedSubscript:), 0);
    r80 = DYMsg(r79, @selector(objectAtIndexedSubscript:), 1);
    r81 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleDone));
    r82 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x80, 1);
    r83 = DYMsg(r80, @selector(sizeWithAttributes:), r82);
    r84 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r85 = DYMsg(r84, @selector(setFrame:), CGRectMake(12.5, 2, (d8 + -28), 28));
    r86 = DYMsg(r84, @selector(setTag:), 0);
    r87 = DYMsg(r84, @selector(layer));
    r88 = DYMsg(r87, @selector(setCornerRadius:), 14);
    r89 = DYMsg(r84, @selector(setTitle:forState:), r80, 0);
    r90 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r80, 0);
    r91 = DYMsg(r84, @selector(titleLabel));
    r92 = DYMsg(r91, @selector(setFont:), r90);
    r93 = DYMsg(r84, @selector(addTarget:action:forControlEvents:), self, @selector(handleTabTap:), 64);
    r94 = DYMsg(self->_tabScroll, @selector(addSubview:), r84);
    r95 = DYMsg(r77, @selector(addObject:), r84);
    goto label_0x4a64b4;

label_0x4a65f4: ;
    r96 = DYMsg(self->_tabScroll, @selector(setContentSize:), v2);
    r97 = DYMsg(r77, @selector(copy));
    self->_tabBtns = r97;
    r98 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outTitleLabel:outValLabel:width:), @"左右偏移 X", &local_0x40, &(self->_xValLbl), v5, v6, v7, 0, 0x43340000);
    self->_xSlider = r98;
    r99 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outTitleLabel:outValLabel:width:), @"上下偏移 Y", &local_0x40, &(self->_yValLbl), v5, v6, v7, 0, 0x43820000);
    self->_ySlider = r99;
    r100 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outTitleLabel:outValLabel:width:), @"缩放比例", (self + self->_ySlider), &(self->_ySlider), v5, v6, v7, self->_ySlider, 0);
    self->_scaleSlider = r100;
    r101 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outTitleLabel:outValLabel:width:), @"透明度", &local_0x40, &(self->_alphaValLbl), v5, v6, v7, 0, 0x5c2000);
    self->_alphaSlider = r101;
    r102 = DYMsg(self, @selector(addSliderRowTitle:y:min:max:val:outTitleLabel:outValLabel:width:), @"按钮间距", (self + self->_alphaSlider), &(self->_alphaSlider), v5, v6, v7, self->_alphaSlider, 0);
    self->_extraSlider = r102;
    r103 = DYMsg(self, @selector(setActiveTab:), 0);
    r104 = DYMsg(self, @selector(reloadTabState));
    if (stack_chk_guard != stack_chk_guard) goto label_0x4a67d4;
    return;

label_0x4a67d4: ;

label_0x4a60b4: ;
label_0x4a64b4: ;
    return;
}

// [0x4a67d8..0x4a67f4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x4a5ea8(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x4a67f4..0x4a6848]
- (void)handlePanelPan:(id)handlePanelPan {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(panelGlass));
    r2 = DYMsg(self, @selector(view));
    r3 = hook_or_fn_0x4a5d6c(r1, r2, handlePanelPan);
    return;
}

// [0x4a6848..0x4a6a38]
- (id)addSliderRowTitle:(id)addSliderRowTitle y:(double)y min:(float)min max:(float)max val:(float)val outTitleLabel:(id *)outTitleLabel outValLabel:(id *)outValLabel width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v3;
    double d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0;
    r1 = DYMsg(self, @selector(panelGlass));
    r2 = DYMsg(r1, @selector(contentView));
    r3 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, y, 120, 18));
    r4 = DYMsg(r3, @selector(setText:), addSliderRowTitle);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), addSliderRowTitle, y);
    r6 = DYMsg(r3, @selector(setFont:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r5, y);
    r8 = DYMsg(r3, @selector(setTextColor:), r7);
    r9 = DYMsg(r2, @selector(addSubview:), r3);
    if (!y) goto label_0x4a6924;
    *y = r3;

label_0x4a6924: ;
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d11 + -86), d1, 70, 18));
    r11 = DYMsg(r10, @selector(setTextAlignment:), 2);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, v3);
    r13 = DYMsg(r10, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(r10, @selector(setTextColor:), r14);
    r16 = DYMsg(r2, @selector(addSubview:), r10);
    *min = r10;
    r17 = DYMsg(DYMsg(objc_getClass("UISlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (d12 + d13), (d11 + -32), 28));
    r18 = DYMsg(r17, @selector(setMinimumValue:), r10);
    r19 = DYMsg(r17, @selector(setMaximumValue:), r10);
    r20 = DYMsg(r17, @selector(setValue:), r10);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = DYMsg(r17, @selector(setMinimumTrackTintColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r21, v3);
    r24 = DYMsg(r17, @selector(setMaximumTrackTintColor:), r23);
    r25 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleSliderChanged), 0x1000);
    r26 = DYMsg(r2, @selector(addSubview:), r17);
    return r17;
}

// [0x4a6a38..0x4a6a9c]
- (id)currentPartKey {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(count));
    r2 = DYMsg(self, @selector(activeTab));
    r3 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(objectAtIndexedSubscript:), v2);
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    return r4;
}

// [0x4a6a9c..0x4a714c]
- (void)reloadTabState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111;
    DYVal v0, v2, v3;
    double d2 = 0.0, d3 = 0.0;

label_0x4a6ac8: ;
    r1 = DYMsg(self, @selector(tabBtns));
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x4a6ba0;
    r3 = DYMsg(self, @selector(tabBtns));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(self, @selector(activeTab));
    if (0 != r5) goto label_0x4a6b38;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x4a6b4c;
    r7 = DYMsg(r6, @selector(colorWithWhite:alpha:), r6, v3);
    r8 = DYMsg(r4, @selector(setBackgroundColor:), r7);
    if (0 != r5) goto label_0x4a6b70;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x4a6b88;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r7, v3);
    r11 = DYMsg(r4, @selector(setTitleColor:forState:), r10, 0);
    goto label_0x4a6ac8;

label_0x4a6ba0: ;
    r12 = DYMsg(v0, @selector(currentPartKey));
    r13 = DYMsg(r12, @selector(isEqualToString:), @"actions");
    if ((r13 & 1)) goto label_0x4a6bd4;
    r14 = DYMsg(r12, @selector(isEqualToString:), @"actionsGlass");
    r15 = DYMsg(r12, @selector(isEqualToString:), @"actionsGlass");
    r16 = DYMsg(r12, @selector(isEqualToString:), @"iconAdjust");
    r17 = DYMsg(r12, @selector(isEqualToString:), @"progress");
    r18 = DYMsg(self, @selector(extraTitleLbl));
    r19 = DYMsg(r18, @selector(setHidden:), @"progress");
    r20 = DYMsg(self, @selector(extraValLbl));
    r21 = DYMsg(r20, @selector(setHidden:), @"progress");
    r22 = DYMsg(self, @selector(extraSlider));
    r23 = DYMsg(r22, @selector(setHidden:), @"progress");
    r24 = DYMsg(self, @selector(panelGlass));
    r25 = DYMsg(r24, @selector(frame));
    if (332 <= 0.5) goto label_0x4a6ccc;
    r26 = DYMsg(self, @selector(panelGlass));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(332, 0.5, d2, d3));
    r28 = DYMsg(self, @selector(panelGlass));
    r29 = hook_or_fn_0x492394(r28, 0, 1);

label_0x4a6ccc: ;
    r30 = DYMsg(self, @selector(xSlider));
    if (!r17) goto label_0x4a6e20;
    r31 = DYMsg(r30, @selector(setMinimumValue:), v2);
    r32 = DYMsg(self, @selector(xSlider));
    r33 = DYMsg(r32, @selector(setMaximumValue:), v2);
    r34 = hook_or_fn_0x4a1940(@"progress");
    r35 = DYMsg(self, @selector(xSlider));
    r36 = DYMsg(r35, @selector(setValue:), v2);
    r37 = DYMsg(self, @selector(ySlider));
    r38 = DYMsg(r37, @selector(setMinimumValue:), v2);
    r39 = DYMsg(self, @selector(ySlider));
    r40 = DYMsg(r39, @selector(setMaximumValue:), v2);
    r41 = hook_or_fn_0x4a19e0(@"progress");
    r42 = DYMsg(self, @selector(ySlider));
    r43 = DYMsg(r42, @selector(setValue:), v2);
    r44 = DYMsg(self, @selector(scaleTitleLbl));
    r45 = DYMsg(r44, @selector(setText:), @"缩放比例");
    r46 = DYMsg(self, @selector(scaleSlider));
    r47 = DYMsg(r46, @selector(setMinimumValue:), @"缩放比例");
    r48 = DYMsg(self, @selector(scaleSlider));
    r49 = DYMsg(r48, @selector(setMaximumValue:), @"缩放比例");
    r50 = hook_or_fn_0x4a1c1c(@"progress", @"缩放比例");
    r51 = DYMsg(self, @selector(scaleSlider));
    r52 = DYMsg(r51, @selector(setValue:), @"缩放比例");
    r53 = hook_or_fn_0x4a1cdc(@"progress", @"缩放比例");
    goto label_0x4a6f50;

label_0x4a6e20: ;
    if (!r16) goto label_0x4a6f7c;
    r54 = DYMsg(r30, @selector(setMinimumValue:), v2);
    r55 = DYMsg(self, @selector(xSlider));
    r56 = DYMsg(r55, @selector(setMaximumValue:), v2);
    r57 = hook_or_fn_0x4a1940(@"iconAdjust");
    r58 = DYMsg(self, @selector(xSlider));
    r59 = DYMsg(r58, @selector(setValue:), v2);
    r60 = DYMsg(self, @selector(ySlider));
    r61 = DYMsg(r60, @selector(setMinimumValue:), v2);
    r62 = DYMsg(self, @selector(ySlider));
    r63 = DYMsg(r62, @selector(setMaximumValue:), v2);
    r64 = hook_or_fn_0x4a19e0(@"iconAdjust");
    r65 = DYMsg(self, @selector(ySlider));
    r66 = DYMsg(r65, @selector(setValue:), v2);
    r67 = DYMsg(self, @selector(scaleTitleLbl));
    r68 = DYMsg(r67, @selector(setText:), @"图标大小");
    r69 = DYMsg(self, @selector(scaleSlider));
    r70 = DYMsg(r69, @selector(setMinimumValue:), @"图标大小");
    r71 = DYMsg(self, @selector(scaleSlider));
    r72 = DYMsg(r71, @selector(setMaximumValue:), @"图标大小");
    r73 = hook_or_fn_0x4a46e0(r71, @"图标大小");
    r74 = DYMsg(self, @selector(scaleSlider));
    r75 = DYMsg(r74, @selector(setValue:), @"图标大小");
    r76 = hook_or_fn_0x4a1cdc(@"iconAdjust", @"图标大小");
    r77 = DYMsg(self, @selector(alphaSlider));
    r78 = DYMsg(r77, @selector(setValue:), @"图标大小");

label_0x4a6f68: ;
    r79 = DYMsg(self, @selector(syncLabels));
    return;
    r80 = DYMsg(r30, @selector(setMinimumValue:), v2);
    r81 = DYMsg(self, @selector(xSlider));
    r82 = DYMsg(r81, @selector(setMaximumValue:), v2);
    r83 = hook_or_fn_0x4a1940(r12);
    r84 = DYMsg(self, @selector(xSlider));
    r85 = DYMsg(r84, @selector(setValue:), v2);
    r86 = DYMsg(self, @selector(ySlider));
    r87 = DYMsg(r86, @selector(setMinimumValue:), v2);
    r88 = DYMsg(self, @selector(ySlider));
    r89 = DYMsg(r88, @selector(setMaximumValue:), v2);
    r90 = hook_or_fn_0x4a19e0(r12);
    r91 = DYMsg(self, @selector(ySlider));
    r92 = DYMsg(r91, @selector(setValue:), v2);
    r93 = DYMsg(self, @selector(scaleTitleLbl));
    r94 = DYMsg(r93, @selector(setText:), @"缩放比例");
    r95 = DYMsg(self, @selector(scaleSlider));
    r96 = DYMsg(r95, @selector(setMinimumValue:), @"缩放比例");
    r97 = DYMsg(self, @selector(scaleSlider));
    r98 = DYMsg(r97, @selector(setMaximumValue:), @"缩放比例");
    r99 = hook_or_fn_0x4a1c1c(r12, @"缩放比例");
    r100 = DYMsg(self, @selector(scaleSlider));
    r101 = DYMsg(r100, @selector(setValue:), @"缩放比例");
    r102 = hook_or_fn_0x4a1cdc(r12, @"缩放比例");
    r103 = DYMsg(self, @selector(alphaSlider));
    r104 = DYMsg(r103, @selector(setValue:), @"缩放比例");
    if (!(r74 & 1)) goto label_0x4a6f68;
    r105 = DYMsg(self, @selector(extraSlider));
    r106 = DYMsg(r105, @selector(setMinimumValue:), @"缩放比例");
    r107 = DYMsg(self, @selector(extraSlider));
    r108 = DYMsg(r107, @selector(setMaximumValue:), @"缩放比例");
    if (!r77) goto label_0x4a7134;
    r109 = hook_or_fn_0x4a1df0(r107, @"缩放比例");
    goto label_0x4a7138;

label_0x4a7134: ;
    r110 = hook_or_fn_0x4a1e54();
    r111 = DYMsg(self, @selector(extraSlider));
    goto label_0x4a6f60;

label_0x4a6b38: ;
label_0x4a6b4c: ;
label_0x4a6b70: ;
label_0x4a6b88: ;
label_0x4a6bd4: ;
label_0x4a6f50: ;
label_0x4a6f60: ;
label_0x4a6f7c: ;
label_0x4a7138: ;
    return;
}

// [0x4a714c..0x4a7320]
- (void)syncLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    r1 = DYMsg(self, @selector(currentPartKey));
    r2 = DYMsg(self, @selector(xSlider));
    r3 = DYMsg(r2, @selector(value));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld pt");
    r5 = DYMsg(self, @selector(xValLbl));
    r6 = DYMsg(r5, @selector(setText:), r4);
    r7 = DYMsg(self, @selector(ySlider));
    r8 = DYMsg(r7, @selector(value));
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld pt");
    r10 = DYMsg(self, @selector(yValLbl));
    r11 = DYMsg(r10, @selector(setText:), r9);
    r12 = DYMsg(r1, @selector(isEqualToString:), @"iconAdjust");
    r13 = DYMsg(self, @selector(scaleSlider));
    r14 = DYMsg(r13, @selector(value));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), ((r12 != 0) ? DYVal(@"%ld pt" ) : DYVal(@"%ld%%")));
    r16 = DYMsg(self, @selector(scaleValLbl));
    r17 = DYMsg(r16, @selector(setText:), r15);
    r18 = DYMsg(self, @selector(alphaSlider));
    r19 = DYMsg(r18, @selector(value));
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%%");
    r21 = DYMsg(self, @selector(alphaValLbl));
    r22 = DYMsg(r21, @selector(setText:), r20);
    r23 = DYMsg(self, @selector(extraSlider));
    r24 = DYMsg(r23, @selector(value));
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld pt");
    r26 = DYMsg(self, @selector(extraValLbl));
    r27 = DYMsg(r26, @selector(setText:), r25);
    return;
}

// [0x4a7320..0x4a7348]
- (void)handleTabTap:(id)handleTabTap {
    DYVal r1, r2;
    r1 = DYMsg(handleTabTap, @selector(tag));
    r2 = DYMsg(self, @selector(setActiveTab:), r1);
    DYMsg(self, @selector(reloadTabState));
    return;
}

// [0x4a7348..0x4a76d8] // Keys: DYInsXCtrl_%@_%@, DYInsXCtrl_iconAdjust_size
- (void)handleSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal v0, v2, v3, v30;
    r1 = DYMsg(self, @selector(currentPartKey));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r1, @selector(isEqualToString:), @"progress");
    if (!r3) goto label_0x4a7488;
    r4 = DYMsg(self, @selector(xSlider));
    r5 = DYMsg(r4, @selector(value));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r7 = DYMsg(r2, @selector(setDouble:forKey:), r6, v3);
    r8 = DYMsg(self, @selector(ySlider));
    r9 = DYMsg(r8, @selector(value));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r11 = DYMsg(r2, @selector(setDouble:forKey:), r10, v3);
    r12 = DYMsg(self, @selector(scaleSlider));
    r13 = DYMsg(r12, @selector(value));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r15 = DYMsg(r2, @selector(setDouble:forKey:), r14, v3);
    r16 = DYMsg(self, @selector(alphaSlider));
    r17 = DYMsg(r16, @selector(value));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r19 = DYMsg(r2, @selector(setDouble:forKey:), r18, v3);
    r20 = DYMsg(self, @selector(syncLabels));
    r21 = hook_or_fn_0x007810(r20, v30, r18);
    goto label_0x4a76bc;

label_0x4a7488: ;
    r22 = DYMsg(r1, @selector(isEqualToString:), @"iconAdjust");
    r23 = DYMsg(self, @selector(xSlider));
    r24 = DYMsg(r23, @selector(value));
    if (!r22) goto label_0x4a756c;
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r26 = DYMsg(r2, @selector(setDouble:forKey:), r25, v3);
    r27 = DYMsg(self, @selector(ySlider));
    r28 = DYMsg(r27, @selector(value));
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r30 = DYMsg(r2, @selector(setDouble:forKey:), r29, v3);
    r31 = DYMsg(self, @selector(scaleSlider));
    r32 = DYMsg(r31, @selector(value));
    r33 = DYMsg(r2, @selector(setDouble:forKey:), @"DYInsXCtrl_iconAdjust_size", v3);
    r34 = DYMsg(self, @selector(alphaSlider));
    r35 = DYMsg(r34, @selector(value));
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r37 = DYMsg(r2, @selector(setDouble:forKey:), r36, v3);
    goto label_0x4a76ac;

label_0x4a756c: ;
    r38 = DYMsg(v0, @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r39 = DYMsg(r2, @selector(setDouble:forKey:), r38, v3);
    r40 = DYMsg(self, @selector(ySlider));
    r41 = DYMsg(r40, @selector(value));
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r43 = DYMsg(r2, @selector(setDouble:forKey:), r42, v3);
    r44 = DYMsg(self, @selector(scaleSlider));
    r45 = DYMsg(r44, @selector(value));
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r47 = DYMsg(r2, @selector(setDouble:forKey:), r46, v3);
    r48 = DYMsg(self, @selector(alphaSlider));
    r49 = DYMsg(r48, @selector(value));
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r51 = DYMsg(r2, @selector(setDouble:forKey:), r50, v3);
    r52 = DYMsg(r1, @selector(isEqualToString:), @"actions");
    if (!r52) goto label_0x4a767c;
    r53 = DYMsg(self, @selector(extraSlider));
    r54 = DYMsg(r53, @selector(value));
    goto label_0x4a76a4;
    r55 = DYMsg(r1, @selector(isEqualToString:), @"actionsGlass");
    if (!r55) goto label_0x4a76b0;
    r56 = DYMsg(self, @selector(extraSlider));
    r57 = DYMsg(r56, @selector(value));

label_0x4a76a4: ;
    r58 = DYMsg(r2, @selector(setDouble:forKey:), v2, v3);

label_0x4a76b0: ;
    r59 = DYMsg(self, @selector(syncLabels));
    r60 = hook_or_fn_0x487404(r59);
    r61 = hook_or_fn_0x45686c(r60);
    return;

label_0x4a767c: ;
label_0x4a76ac: ;
label_0x4a76bc: ;
    return;
}

// [0x4a76d8..0x4a78a8] // Keys: DYInsXCtrl_%@_%@, DYInsXCtrl_actionsGlass_gap, DYInsXCtrl_actions_gap, DYInsXCtrl_iconAdjust_size
- (void)handleResetCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(currentPartKey));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r1, @selector(isEqualToString:), @"progress");
    if (!r3) goto label_0x4a77c4;
    r4 = DYMsg(@[@"X", @"Y", @"S", @"A"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r4) goto label_0x4a77b4;

label_0x4a7764: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4a7774;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"X", @"Y", @"S", @"A"]);

label_0x4a7774: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r7 = DYMsg(r2, @selector(removeObjectForKey:), r6);
    if ((0 + 1) < r4) goto label_0x4a7768;
    r8 = DYMsg(@[@"X", @"Y", @"S", @"A"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r8) goto label_0x4a7764;

label_0x4a77b4: ;
    r9 = DYMsg(self, @selector(reloadTabState));
    r10 = hook_or_fn_0x007810(r9);
    goto label_0x4a7888;
    r11 = DYMsg(@[@"X", @"Y", @"S", @"A"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r11) goto label_0x4a7840;

label_0x4a77f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4a7804;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"X", @"Y", @"S", @"A"]);

label_0x4a7804: ;
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r14 = DYMsg(r2, @selector(removeObjectForKey:), r13);
    if ((0 + 1) < r11) goto label_0x4a77f8;
    r15 = DYMsg(@[@"X", @"Y", @"S", @"A"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r15) goto label_0x4a77f4;
    r16 = DYMsg(r1, @selector(isEqualToString:), @"actions");
    if (!r16) goto label_0x4a7850;
    r17 = DYMsg(r2, @selector(removeObjectForKey:), @"DYInsXCtrl_actions_gap");
    r18 = DYMsg(r1, @selector(isEqualToString:), @"actionsGlass");
    if (!r18) goto label_0x4a7864;
    r19 = DYMsg(r2, @selector(removeObjectForKey:), @"DYInsXCtrl_actionsGlass_gap");

label_0x4a7864: ;
    r20 = DYMsg(r1, @selector(isEqualToString:), @"iconAdjust");
    if (!r20) goto label_0x4a787c;
    r21 = DYMsg(r2, @selector(removeObjectForKey:), @"DYInsXCtrl_iconAdjust_size");

label_0x4a787c: ;
    r22 = DYMsg(@selector(iconOnlyMode), @selector(reloadTabState));
    r23 = hook_or_fn_0x487404(r22);
    r24 = hook_or_fn_0x45686c(r23);
    if (stack_chk_guard != v8) goto label_0x4a78a4;
    return;

label_0x4a78a4: ;

label_0x4a7768: ;
label_0x4a77c4: ;
label_0x4a77f8: ;
label_0x4a7840: ;
label_0x4a7850: ;
label_0x4a7888: ;
    return;
}

// [0x4a78a8..0x4a7a28] // Keys: DYInsXCtrl_%@_%@, DYInsXCtrl_actionsGlass_gap, DYInsXCtrl_actions_gap, DYInsXCtrl_iconAdjust_size
- (void)handleResetAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r2) goto label_0x4a79e4;

label_0x4a7914: ;

label_0x4a7918: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4a7930;
    r3 = DYCallSDK(objc_enumerationMutation, @[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */]);

label_0x4a7930: ;
    r4 = DYMsg(@[@"X", @"Y", @"S", @"A"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r4) goto label_0x4a79c0;

label_0x4a7954: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4a7964;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"X", @"Y", @"S", @"A"]);

label_0x4a7964: ;
    r6 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"DYInsXCtrl_%@_%@");
    r8 = DYMsg(r1, @selector(removeObjectForKey:), r7);
    if ((0 + 1) < r4) goto label_0x4a7958;
    r9 = DYMsg(@[@"X", @"Y", @"S", @"A"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r9) goto label_0x4a7954;

label_0x4a79c0: ;
    if (((0 + 1) + 1) < v8) goto label_0x4a7918;
    r10 = DYMsg(@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r10) goto label_0x4a7914;
    r11 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsXCtrl_actions_gap");
    r12 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsXCtrl_actionsGlass_gap");
    r13 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsXCtrl_iconAdjust_size");
    r14 = DYMsg(self, @selector(reloadTabState));
    r15 = hook_or_fn_0x007810(r14, @"DYInsXCtrl_iconAdjust_size", (v29 - 0xe0));
    r16 = hook_or_fn_0x487404(r15, @"DYInsXCtrl_iconAdjust_size", (v29 - 0xe0));
    r17 = hook_or_fn_0x45686c(r16, @"DYInsXCtrl_iconAdjust_size", (v29 - 0xe0));
    if (stack_chk_guard != v8) goto label_0x4a7a24;
    return;

label_0x4a7a24: ;

label_0x4a7958: ;
label_0x4a79e4: ;
    return;
}

// [0x4a7a28..0x4a7a68]
- (void)handleDone {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4412bc(self);
    if (!g_data_0x88bd00) goto label_0x4a7a60;
    r2 = DYMsg(g_data_0x88bd00, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x88bd00, @selector(setRootViewController:), 0);
    g_data_0x88bd00 = 0;
    return;

label_0x4a7a60: ;
    return;
}

// [0x4a7a68..0x4a7a74]
- (id)panelGlass {
    return self->_panelGlass;
}

// [0x4a7a74..0x4a7aa0]
- (void)setPanelGlass:(id)panelGlass {
    self->_panelGlass = panelGlass;
    return;
}

// [0x4a7aa0..0x4a7aac]
- (id)tabScroll {
    return self->_tabScroll;
}

// [0x4a7aac..0x4a7ad8]
- (void)setTabScroll:(id)tabScroll {
    self->_tabScroll = tabScroll;
    return;
}

// [0x4a7ad8..0x4a7ae4]
- (id)tabBtns {
    return self->_tabBtns;
}

// [0x4a7ae4..0x4a7b10]
- (void)setTabBtns:(id)tabBtns {
    self->_tabBtns = tabBtns;
    return;
}

// [0x4a7b10..0x4a7b1c]
- (NSInteger)activeTab {
    return self->_activeTab;
}

// [0x4a7b1c..0x4a7b28]
- (void)setActiveTab:(NSInteger)activeTab {
    self->_activeTab = activeTab;
    return;
}

// [0x4a7b28..0x4a7b34]
- (id)scaleTitleLbl {
    return self->_scaleTitleLbl;
}

// [0x4a7b34..0x4a7b60]
- (void)setScaleTitleLbl:(id)scaleTitleLbl {
    self->_scaleTitleLbl = scaleTitleLbl;
    return;
}

// [0x4a7b60..0x4a7b6c]
- (id)extraTitleLbl {
    return self->_extraTitleLbl;
}

// [0x4a7b6c..0x4a7b98]
- (void)setExtraTitleLbl:(id)extraTitleLbl {
    self->_extraTitleLbl = extraTitleLbl;
    return;
}

// [0x4a7b98..0x4a7ba4]
- (id)xSlider {
    return self->_xSlider;
}

// [0x4a7ba4..0x4a7bd0]
- (void)setXSlider:(id)xSlider {
    self->_xSlider = xSlider;
    return;
}

// [0x4a7bd0..0x4a7bdc]
- (id)ySlider {
    return self->_ySlider;
}

// [0x4a7bdc..0x4a7c08]
- (void)setYSlider:(id)ySlider {
    self->_ySlider = ySlider;
    return;
}

// [0x4a7c08..0x4a7c14]
- (id)scaleSlider {
    return self->_scaleSlider;
}

// [0x4a7c14..0x4a7c40]
- (void)setScaleSlider:(id)scaleSlider {
    self->_scaleSlider = scaleSlider;
    return;
}

// [0x4a7c40..0x4a7c4c]
- (id)alphaSlider {
    return self->_alphaSlider;
}

// [0x4a7c4c..0x4a7c78]
- (void)setAlphaSlider:(id)alphaSlider {
    self->_alphaSlider = alphaSlider;
    return;
}

// [0x4a7c78..0x4a7c84]
- (id)extraSlider {
    return self->_extraSlider;
}

// [0x4a7c84..0x4a7cb0]
- (void)setExtraSlider:(id)extraSlider {
    self->_extraSlider = extraSlider;
    return;
}

// [0x4a7cb0..0x4a7cbc]
- (id)xValLbl {
    return self->_xValLbl;
}

// [0x4a7cbc..0x4a7ce8]
- (void)setXValLbl:(id)xValLbl {
    self->_xValLbl = xValLbl;
    return;
}

// [0x4a7ce8..0x4a7cf4]
- (id)yValLbl {
    return self->_yValLbl;
}

// [0x4a7cf4..0x4a7d20]
- (void)setYValLbl:(id)yValLbl {
    self->_yValLbl = yValLbl;
    return;
}

// [0x4a7d20..0x4a7d2c]
- (id)scaleValLbl {
    return self->_scaleValLbl;
}

// [0x4a7d2c..0x4a7d58]
- (void)setScaleValLbl:(id)scaleValLbl {
    self->_scaleValLbl = scaleValLbl;
    return;
}

// [0x4a7d58..0x4a7d64]
- (id)alphaValLbl {
    return self->_alphaValLbl;
}

// [0x4a7d64..0x4a7d90]
- (void)setAlphaValLbl:(id)alphaValLbl {
    self->_alphaValLbl = alphaValLbl;
    return;
}

// [0x4a7d90..0x4a7d9c]
- (id)extraValLbl {
    return self->_extraValLbl;
}

// [0x4a7d9c..0x4a7dc8]
- (void)setExtraValLbl:(id)extraValLbl {
    self->_extraValLbl = extraValLbl;
    return;
}


@end
