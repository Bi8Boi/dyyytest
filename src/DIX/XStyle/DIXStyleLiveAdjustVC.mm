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
    r1 = [(id)arg0 view];
    if (!r1) goto label_0x4a5f24;

label_0x4a5ee0: ;
    r2 = [UIControl class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x4a5f20;
    r4 = [UIScrollView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r4);
    if ((r5 & 1)) goto label_0x4a5f20;
    r6 = [(id)r1 superview];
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
    r1 = [arg0[0x20] panelGlass];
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
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, @selector(viewDidLoad), r2);
    r8 = [self view];
    r9 = [(id)r8 safeAreaInsets];
    r10 = [[UIVisualEffectView alloc] initWithEffect:0];
    self->_panelGlass = r10;
    r11 = [self->_panelGlass setFrame:CGRectMake(((d9 - d8) * 0.5), 54, d2, 332)];
    r12 = [self->_panelGlass layer];
    r13 = [(id)r12 setCornerRadius:26];
    r14 = [self->_panelGlass setClipsToBounds:1];
    r15 = [self view];
    r16 = [(id)r15 addSubview:self->_panelGlass];
    r17 = [DIXPassthroughWindow class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, g_data_0x88bd00, r17, self->_panelGlass);
    if (!(r18 & 1)) goto label_0x4a60b4;
    r19 = [(id)g_data_0x88bd00 setInteractiveCardView:self->_panelGlass];
    r20 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePanelPan:)];
    r21 = [(id)r20 setDelegate:self];
    r22 = [self->_panelGlass addGestureRecognizer:r20];
    r23 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x48, r20, @selector(handlePanelPan:));
    r24 = [self->_panelGlass contentView];
    r25 = [[UIView alloc] initWithFrame:CGRectMake(((d8 + -36) * 0.5), 7, 36, 4)];
    r26 = [UIColor colorWithWhite:r20 alpha:@selector(handlePanelPan:)];
    r27 = [(id)r25 setBackgroundColor:r26];
    r28 = [(id)r25 layer];
    r29 = [(id)r28 setCornerRadius:2];
    r30 = [(id)r25 setUserInteractionEnabled:0];
    r31 = [(id)r24 addSubview:r25];
    r32 = [[UILabel alloc] initWithFrame:CGRectMake(16, 18, 148, 22)];
    r33 = [(id)r32 setText:@"X 样式控件调节"];
    r34 = [UIFont systemFontOfSize:@"X 样式控件调节" weight:@selector(handlePanelPan:)];
    r35 = [(id)r32 setFont:r34];
    r36 = [UIColor whiteColor];
    r37 = [(id)r32 setTextColor:r36];
    r38 = [(id)r24 addSubview:r32];
    r39 = [UIButton buttonWithType:1];
    r40 = [(id)r39 setFrame:CGRectMake((d8 + -170), 16, 56, 26)];
    r41 = [(id)r39 setTitle:@"全重置" forState:0];
    r42 = [UIColor colorWithWhite:@"全重置" alpha:0];
    r43 = [(id)r39 setTitleColor:r42 forState:0];
    r44 = [UIFont systemFontOfSize:r42 weight:0];
    r45 = [(id)r39 titleLabel];
    r46 = [(id)r45 setFont:r44];
    r47 = [(id)r39 addTarget:self action:@selector(handleResetAll) forControlEvents:64];
    r48 = [(id)r24 addSubview:r39];
    r49 = [UIButton buttonWithType:1];
    r50 = [(id)r49 setFrame:CGRectMake((d8 + -112), 16, 46, 26)];
    r51 = [(id)r49 setTitle:@"重置" forState:0];
    r52 = [UIColor colorWithWhite:@"重置" alpha:0];
    r53 = [(id)r49 setTitleColor:r52 forState:0];
    r54 = [UIFont systemFontOfSize:r52 weight:0];
    r55 = [(id)r49 titleLabel];
    r56 = [(id)r55 setFont:r54];
    r57 = [(id)r49 addTarget:self action:@selector(handleResetCurrent) forControlEvents:64];
    r58 = [(id)r24 addSubview:r49];
    r59 = [UIButton buttonWithType:1];
    r60 = [(id)r59 setFrame:CGRectMake((d8 + -62), 16, 48, 26)];
    r61 = [UIColor colorWithWhite:1 alpha:@selector(handleResetCurrent)];
    r62 = [(id)r59 setBackgroundColor:r61];
    r63 = [(id)r59 layer];
    r64 = [(id)r63 setCornerRadius:13];
    r65 = [(id)r59 setTitle:@"完成" forState:0];
    r66 = [UIColor whiteColor];
    r67 = [(id)r59 setTitleColor:r66 forState:0];
    r68 = [UIFont systemFontOfSize:r66 weight:0];
    r69 = [(id)r59 titleLabel];
    r70 = [(id)r69 setFont:r68];
    r71 = [(id)r59 addTarget:self action:@selector(handleDone) forControlEvents:64];
    r72 = [(id)r24 addSubview:r59];
    r73 = [[UIScrollView alloc] initWithFrame:CGRectMake(14, 50, (d8 + -28), 32)];
    self->_tabScroll = r73;
    r74 = [self->_tabScroll setShowsHorizontalScrollIndicator:0];
    r75 = [(id)r24 addSubview:self->_tabScroll];
    r76 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] count];
    r77 = [NSMutableArray arrayWithCapacity:r76];
    r78 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] count];
    if (0 >= r78) goto label_0x4a65f4;
    r79 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] objectAtIndexedSubscript:0];
    r80 = [(id)r79 objectAtIndexedSubscript:1];
    r81 = [UIFont systemFontOfSize:1 weight:@selector(handleDone)];
    r82 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x80 count:1];
    r83 = [(id)r80 sizeWithAttributes:r82];
    r84 = [UIButton buttonWithType:0];
    r85 = [(id)r84 setFrame:CGRectMake(12.5, 2, (d8 + -28), 28)];
    r86 = [(id)r84 setTag:0];
    r87 = [(id)r84 layer];
    r88 = [(id)r87 setCornerRadius:14];
    r89 = [(id)r84 setTitle:r80 forState:0];
    r90 = [UIFont systemFontOfSize:r80 weight:0];
    r91 = [(id)r84 titleLabel];
    r92 = [(id)r91 setFont:r90];
    r93 = [(id)r84 addTarget:self action:@selector(handleTabTap:) forControlEvents:64];
    r94 = [self->_tabScroll addSubview:r84];
    r95 = [(id)r77 addObject:r84];
    goto label_0x4a64b4;

label_0x4a65f4: ;
    r96 = [self->_tabScroll setContentSize:v2];
    r97 = [(id)r77 copy];
    self->_tabBtns = r97;
    r98 = [self addSliderRowTitle:@"左右偏移 X" y:&local_0x40 min:&(self->_xValLbl) max:v5 val:v6 outTitleLabel:v7 outValLabel:0 width:0x43340000];
    self->_xSlider = r98;
    r99 = [self addSliderRowTitle:@"上下偏移 Y" y:&local_0x40 min:&(self->_yValLbl) max:v5 val:v6 outTitleLabel:v7 outValLabel:0 width:0x43820000];
    self->_ySlider = r99;
    r100 = [self addSliderRowTitle:@"缩放比例" y:(self + self->_ySlider) min:&(self->_ySlider) max:v5 val:v6 outTitleLabel:v7 outValLabel:self->_ySlider width:0];
    self->_scaleSlider = r100;
    r101 = [self addSliderRowTitle:@"透明度" y:&local_0x40 min:&(self->_alphaValLbl) max:v5 val:v6 outTitleLabel:v7 outValLabel:0 width:0x5c2000];
    self->_alphaSlider = r101;
    r102 = [self addSliderRowTitle:@"按钮间距" y:(self + self->_alphaSlider) min:&(self->_alphaSlider) max:v5 val:v6 outTitleLabel:v7 outValLabel:self->_alphaSlider width:0];
    self->_extraSlider = r102;
    r103 = [self setActiveTab:0];
    r104 = [self reloadTabState];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4a67d4;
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
    r1 = [self panelGlass];
    r2 = [self view];
    r3 = hook_or_fn_0x4a5d6c(r1, r2, handlePanelPan);
    return;
}

// [0x4a6848..0x4a6a38]
- (id)addSliderRowTitle:(id)addSliderRowTitle y:(double)y min:(float)min max:(float)max val:(float)val outTitleLabel:(id *)outTitleLabel outValLabel:(id *)outValLabel width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v3;
    double d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0;
    r1 = [self panelGlass];
    r2 = [(id)r1 contentView];
    r3 = [[UILabel alloc] initWithFrame:CGRectMake(16, y, 120, 18)];
    r4 = [(id)r3 setText:addSliderRowTitle];
    r5 = [UIFont systemFontOfSize:addSliderRowTitle weight:y];
    r6 = [(id)r3 setFont:r5];
    r7 = [UIColor colorWithWhite:r5 alpha:y];
    r8 = [(id)r3 setTextColor:r7];
    r9 = [(id)r2 addSubview:r3];
    if (!y) goto label_0x4a6924;
    *y = r3;

label_0x4a6924: ;
    r10 = [[UILabel alloc] initWithFrame:CGRectMake((d11 + -86), d1, 70, 18)];
    r11 = [(id)r10 setTextAlignment:2];
    r12 = [UIFont monospacedDigitSystemFontOfSize:2 weight:v3];
    r13 = [(id)r10 setFont:r12];
    r14 = [UIColor whiteColor];
    r15 = [(id)r10 setTextColor:r14];
    r16 = [(id)r2 addSubview:r10];
    *min = r10;
    r17 = [[UISlider alloc] initWithFrame:CGRectMake(16, (d12 + d13), (d11 + -32), 28)];
    r18 = [(id)r17 setMinimumValue:r10];
    r19 = [(id)r17 setMaximumValue:r10];
    r20 = [(id)r17 setValue:r10];
    r21 = [UIColor whiteColor];
    r22 = [(id)r17 setMinimumTrackTintColor:r21];
    r23 = [UIColor colorWithWhite:r21 alpha:v3];
    r24 = [(id)r17 setMaximumTrackTintColor:r23];
    r25 = [(id)r17 addTarget:self action:@selector(handleSliderChanged) forControlEvents:0x1000];
    r26 = [(id)r2 addSubview:r17];
    return r17;
}

// [0x4a6a38..0x4a6a9c]
- (id)currentPartKey {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] count];
    r2 = [self activeTab];
    r3 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] objectAtIndexedSubscript:v2];
    r4 = [(id)r3 objectAtIndexedSubscript:0];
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
    r1 = [self tabBtns];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x4a6ba0;
    r3 = [self tabBtns];
    r4 = [(id)r3 objectAtIndexedSubscript:0];
    r5 = [self activeTab];
    if (0 != r5) goto label_0x4a6b38;
    r6 = [UIColor whiteColor];
    goto label_0x4a6b4c;
    r7 = [(id)r6 colorWithWhite:r6 alpha:v3];
    r8 = [(id)r4 setBackgroundColor:r7];
    if (0 != r5) goto label_0x4a6b70;
    r9 = [UIColor blackColor];
    goto label_0x4a6b88;
    r10 = [UIColor colorWithWhite:r7 alpha:v3];
    r11 = [(id)r4 setTitleColor:r10 forState:0];
    goto label_0x4a6ac8;

label_0x4a6ba0: ;
    r12 = [(id)v0 currentPartKey];
    r13 = [(id)r12 isEqualToString:@"actions"];
    if ((r13 & 1)) goto label_0x4a6bd4;
    r14 = [(id)r12 isEqualToString:@"actionsGlass"];
    r15 = [(id)r12 isEqualToString:@"actionsGlass"];
    r16 = [(id)r12 isEqualToString:@"iconAdjust"];
    r17 = [(id)r12 isEqualToString:@"progress"];
    r18 = [self extraTitleLbl];
    r19 = [(id)r18 setHidden:@"progress"];
    r20 = [self extraValLbl];
    r21 = [(id)r20 setHidden:@"progress"];
    r22 = [self extraSlider];
    r23 = [(id)r22 setHidden:@"progress"];
    r24 = [self panelGlass];
    r25 = [(id)r24 frame];
    if (332 <= 0.5) goto label_0x4a6ccc;
    r26 = [self panelGlass];
    r27 = [(id)r26 setFrame:CGRectMake(332, 0.5, d2, d3)];
    r28 = [self panelGlass];
    r29 = hook_or_fn_0x492394(r28, 0, 1);

label_0x4a6ccc: ;
    r30 = [self xSlider];
    if (!r17) goto label_0x4a6e20;
    r31 = [(id)r30 setMinimumValue:v2];
    r32 = [self xSlider];
    r33 = [(id)r32 setMaximumValue:v2];
    r34 = hook_or_fn_0x4a1940(@"progress");
    r35 = [self xSlider];
    r36 = [(id)r35 setValue:v2];
    r37 = [self ySlider];
    r38 = [(id)r37 setMinimumValue:v2];
    r39 = [self ySlider];
    r40 = [(id)r39 setMaximumValue:v2];
    r41 = hook_or_fn_0x4a19e0(@"progress");
    r42 = [self ySlider];
    r43 = [(id)r42 setValue:v2];
    r44 = [self scaleTitleLbl];
    r45 = [(id)r44 setText:@"缩放比例"];
    r46 = [self scaleSlider];
    r47 = [(id)r46 setMinimumValue:@"缩放比例"];
    r48 = [self scaleSlider];
    r49 = [(id)r48 setMaximumValue:@"缩放比例"];
    r50 = hook_or_fn_0x4a1c1c(@"progress", @"缩放比例");
    r51 = [self scaleSlider];
    r52 = [(id)r51 setValue:@"缩放比例"];
    r53 = hook_or_fn_0x4a1cdc(@"progress", @"缩放比例");
    goto label_0x4a6f50;

label_0x4a6e20: ;
    if (!r16) goto label_0x4a6f7c;
    r54 = [(id)r30 setMinimumValue:v2];
    r55 = [self xSlider];
    r56 = [(id)r55 setMaximumValue:v2];
    r57 = hook_or_fn_0x4a1940(@"iconAdjust");
    r58 = [self xSlider];
    r59 = [(id)r58 setValue:v2];
    r60 = [self ySlider];
    r61 = [(id)r60 setMinimumValue:v2];
    r62 = [self ySlider];
    r63 = [(id)r62 setMaximumValue:v2];
    r64 = hook_or_fn_0x4a19e0(@"iconAdjust");
    r65 = [self ySlider];
    r66 = [(id)r65 setValue:v2];
    r67 = [self scaleTitleLbl];
    r68 = [(id)r67 setText:@"图标大小"];
    r69 = [self scaleSlider];
    r70 = [(id)r69 setMinimumValue:@"图标大小"];
    r71 = [self scaleSlider];
    r72 = [(id)r71 setMaximumValue:@"图标大小"];
    r73 = hook_or_fn_0x4a46e0(r71, @"图标大小");
    r74 = [self scaleSlider];
    r75 = [(id)r74 setValue:@"图标大小"];
    r76 = hook_or_fn_0x4a1cdc(@"iconAdjust", @"图标大小");
    r77 = [self alphaSlider];
    r78 = [(id)r77 setValue:@"图标大小"];

label_0x4a6f68: ;
    r79 = [self syncLabels];
    return;
    r80 = [(id)r30 setMinimumValue:v2];
    r81 = [self xSlider];
    r82 = [(id)r81 setMaximumValue:v2];
    r83 = hook_or_fn_0x4a1940(r12);
    r84 = [self xSlider];
    r85 = [(id)r84 setValue:v2];
    r86 = [self ySlider];
    r87 = [(id)r86 setMinimumValue:v2];
    r88 = [self ySlider];
    r89 = [(id)r88 setMaximumValue:v2];
    r90 = hook_or_fn_0x4a19e0(r12);
    r91 = [self ySlider];
    r92 = [(id)r91 setValue:v2];
    r93 = [self scaleTitleLbl];
    r94 = [(id)r93 setText:@"缩放比例"];
    r95 = [self scaleSlider];
    r96 = [(id)r95 setMinimumValue:@"缩放比例"];
    r97 = [self scaleSlider];
    r98 = [(id)r97 setMaximumValue:@"缩放比例"];
    r99 = hook_or_fn_0x4a1c1c(r12, @"缩放比例");
    r100 = [self scaleSlider];
    r101 = [(id)r100 setValue:@"缩放比例"];
    r102 = hook_or_fn_0x4a1cdc(r12, @"缩放比例");
    r103 = [self alphaSlider];
    r104 = [(id)r103 setValue:@"缩放比例"];
    if (!(r74 & 1)) goto label_0x4a6f68;
    r105 = [self extraSlider];
    r106 = [(id)r105 setMinimumValue:@"缩放比例"];
    r107 = [self extraSlider];
    r108 = [(id)r107 setMaximumValue:@"缩放比例"];
    if (!r77) goto label_0x4a7134;
    r109 = hook_or_fn_0x4a1df0(r107, @"缩放比例");
    goto label_0x4a7138;

label_0x4a7134: ;
    r110 = hook_or_fn_0x4a1e54();
    r111 = [self extraSlider];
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
    r1 = [self currentPartKey];
    r2 = [self xSlider];
    r3 = [(id)r2 value];
    r4 = [NSString stringWithFormat:@"%ld pt"];
    r5 = [self xValLbl];
    r6 = [(id)r5 setText:r4];
    r7 = [self ySlider];
    r8 = [(id)r7 value];
    r9 = [NSString stringWithFormat:@"%ld pt"];
    r10 = [self yValLbl];
    r11 = [(id)r10 setText:r9];
    r12 = [(id)r1 isEqualToString:@"iconAdjust"];
    r13 = [self scaleSlider];
    r14 = [(id)r13 value];
    r15 = [NSString stringWithFormat:((r12 != 0) ? @"%ld pt" : @"%ld%%")];
    r16 = [self scaleValLbl];
    r17 = [(id)r16 setText:r15];
    r18 = [self alphaSlider];
    r19 = [(id)r18 value];
    r20 = [NSString stringWithFormat:@"%ld%%"];
    r21 = [self alphaValLbl];
    r22 = [(id)r21 setText:r20];
    r23 = [self extraSlider];
    r24 = [(id)r23 value];
    r25 = [NSString stringWithFormat:@"%ld pt"];
    r26 = [self extraValLbl];
    r27 = [(id)r26 setText:r25];
    return;
}

// [0x4a7320..0x4a7348]
- (void)handleTabTap:(id)handleTabTap {
    DYVal r1, r2;
    r1 = [handleTabTap tag];
    r2 = [self setActiveTab:r1];
    [self reloadTabState];
    return;
}

// [0x4a7348..0x4a76d8] // Keys: DYInsXCtrl_%@_%@, DYInsXCtrl_iconAdjust_size
- (void)handleSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal v0, v2, v3, v30;
    r1 = [self currentPartKey];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r1 isEqualToString:@"progress"];
    if (!r3) goto label_0x4a7488;
    r4 = [self xSlider];
    r5 = [(id)r4 value];
    r6 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r7 = [(id)r2 setDouble:r6 forKey:v3];
    r8 = [self ySlider];
    r9 = [(id)r8 value];
    r10 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r11 = [(id)r2 setDouble:r10 forKey:v3];
    r12 = [self scaleSlider];
    r13 = [(id)r12 value];
    r14 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r15 = [(id)r2 setDouble:r14 forKey:v3];
    r16 = [self alphaSlider];
    r17 = [(id)r16 value];
    r18 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r19 = [(id)r2 setDouble:r18 forKey:v3];
    r20 = [self syncLabels];
    r21 = hook_or_fn_0x007810(r20, v30, r18);
    goto label_0x4a76bc;

label_0x4a7488: ;
    r22 = [(id)r1 isEqualToString:@"iconAdjust"];
    r23 = [self xSlider];
    r24 = [(id)r23 value];
    if (!r22) goto label_0x4a756c;
    r25 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r26 = [(id)r2 setDouble:r25 forKey:v3];
    r27 = [self ySlider];
    r28 = [(id)r27 value];
    r29 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r30 = [(id)r2 setDouble:r29 forKey:v3];
    r31 = [self scaleSlider];
    r32 = [(id)r31 value];
    r33 = [(id)r2 setDouble:@"DYInsXCtrl_iconAdjust_size" forKey:v3];
    r34 = [self alphaSlider];
    r35 = [(id)r34 value];
    r36 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r37 = [(id)r2 setDouble:r36 forKey:v3];
    goto label_0x4a76ac;

label_0x4a756c: ;
    r38 = [(id)v0 stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r39 = [(id)r2 setDouble:r38 forKey:v3];
    r40 = [self ySlider];
    r41 = [(id)r40 value];
    r42 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r43 = [(id)r2 setDouble:r42 forKey:v3];
    r44 = [self scaleSlider];
    r45 = [(id)r44 value];
    r46 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r47 = [(id)r2 setDouble:r46 forKey:v3];
    r48 = [self alphaSlider];
    r49 = [(id)r48 value];
    r50 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r51 = [(id)r2 setDouble:r50 forKey:v3];
    r52 = [(id)r1 isEqualToString:@"actions"];
    if (!r52) goto label_0x4a767c;
    r53 = [self extraSlider];
    r54 = [(id)r53 value];
    goto label_0x4a76a4;
    r55 = [(id)r1 isEqualToString:@"actionsGlass"];
    if (!r55) goto label_0x4a76b0;
    r56 = [self extraSlider];
    r57 = [(id)r56 value];

label_0x4a76a4: ;
    r58 = [(id)r2 setDouble:v2 forKey:v3];

label_0x4a76b0: ;
    r59 = [self syncLabels];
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
    r1 = [self currentPartKey];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r1 isEqualToString:@"progress"];
    if (!r3) goto label_0x4a77c4;
    r4 = [@[@"X", @"Y", @"S", @"A"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x4a77b4;

label_0x4a7764: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4a7774;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"X", @"Y", @"S", @"A"]);

label_0x4a7774: ;
    r6 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r7 = [(id)r2 removeObjectForKey:r6];
    if ((0 + 1) < r4) goto label_0x4a7768;
    r8 = [@[@"X", @"Y", @"S", @"A"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r8) goto label_0x4a7764;

label_0x4a77b4: ;
    r9 = [self reloadTabState];
    r10 = hook_or_fn_0x007810(r9);
    goto label_0x4a7888;
    r11 = [@[@"X", @"Y", @"S", @"A"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r11) goto label_0x4a7840;

label_0x4a77f4: ;
    if ((*v8) == (*v8)) goto label_0x4a7804;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"X", @"Y", @"S", @"A"]);

label_0x4a7804: ;
    r13 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r14 = [(id)r2 removeObjectForKey:r13];
    if ((0 + 1) < r11) goto label_0x4a77f8;
    r15 = [@[@"X", @"Y", @"S", @"A"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r15) goto label_0x4a77f4;
    r16 = [(id)r1 isEqualToString:@"actions"];
    if (!r16) goto label_0x4a7850;
    r17 = [(id)r2 removeObjectForKey:@"DYInsXCtrl_actions_gap"];
    r18 = [(id)r1 isEqualToString:@"actionsGlass"];
    if (!r18) goto label_0x4a7864;
    r19 = [(id)r2 removeObjectForKey:@"DYInsXCtrl_actionsGlass_gap"];

label_0x4a7864: ;
    r20 = [(id)r1 isEqualToString:@"iconAdjust"];
    if (!r20) goto label_0x4a787c;
    r21 = [(id)r2 removeObjectForKey:@"DYInsXCtrl_iconAdjust_size"];

label_0x4a787c: ;
    r22 = [@selector(iconOnlyMode) reloadTabState];
    r23 = hook_or_fn_0x487404(r22);
    r24 = hook_or_fn_0x45686c(r23);
    if ((*stack_chk_guard) != v8) goto label_0x4a78a4;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x4a79e4;

label_0x4a7914: ;

label_0x4a7918: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4a7930;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */]);

label_0x4a7930: ;
    r4 = [@[@"X", @"Y", @"S", @"A"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r4) goto label_0x4a79c0;

label_0x4a7954: ;
    if ((*v8) == (*v8)) goto label_0x4a7964;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"X", @"Y", @"S", @"A"]);

label_0x4a7964: ;
    r6 = [v8[0] objectAtIndexedSubscript:0];
    r7 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r8 = [(id)r1 removeObjectForKey:r7];
    if ((0 + 1) < r4) goto label_0x4a7958;
    r9 = [@[@"X", @"Y", @"S", @"A"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r9) goto label_0x4a7954;

label_0x4a79c0: ;
    if (((0 + 1) + 1) < v8) goto label_0x4a7918;
    r10 = [@[@[@"avatar", @"头像"], @[@"nickname", @"昵称"], @[@"badge", @"认证蓝标"], @[@"handle", @"抖音号"], @[@"dateMeta", @"时间属地"], @[@"follow", @"关注"], @[@"caption", @"简介"], @[@"actions", @"互动(无液态)"], @[@"actionsGlass", @"互动(液态)"], @[@"musicDisc", @"旋转音频"], @[@"iconAdjust", @"互动图标"], @[@"progress", @"进度条"], /* +1 more */] countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x4a7914;
    r11 = [(id)r1 removeObjectForKey:@"DYInsXCtrl_actions_gap"];
    r12 = [(id)r1 removeObjectForKey:@"DYInsXCtrl_actionsGlass_gap"];
    r13 = [(id)r1 removeObjectForKey:@"DYInsXCtrl_iconAdjust_size"];
    r14 = [self reloadTabState];
    r15 = hook_or_fn_0x007810(r14, @"DYInsXCtrl_iconAdjust_size", (v29 - 0xe0));
    r16 = hook_or_fn_0x487404(r15, @"DYInsXCtrl_iconAdjust_size", (v29 - 0xe0));
    r17 = hook_or_fn_0x45686c(r16, @"DYInsXCtrl_iconAdjust_size", (v29 - 0xe0));
    if ((*stack_chk_guard) != v8) goto label_0x4a7a24;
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
    r2 = [(id)g_data_0x88bd00 setHidden:1];
    r3 = [(id)g_data_0x88bd00 setRootViewController:0];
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

// [0x4a7dc8..0x4a7e28]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
