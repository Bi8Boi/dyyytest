// ============================================================================
//  DIDuoDockLiveAdjustVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DIDuoDockLiveAdjustVC : UIViewController <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x889030 | Instance Size: 72 bytes
//  Members   : 8 ivars, 12 properties, 25 methods, 1 helper/hook funcs
//  Pref Keys : DYInsDuoDockOffsetX, DYInsDuoDockOffsetY, DYInsDuoDockScale, DYInsDuoDockSide
//  Class Refs: DIXPassthroughWindow, NSString, NSUserDefaults, UIButton, UIColor, UIFont, UILabel, UIPanGestureRecognizer (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a5d6c..0x4a5ea8]
DYVal hook_or_fn_0x4a5d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v30;
    if (!arg0) goto label_0x4a5ea0;
    if (!arg1) goto label_0x4a5ea0;
    r1 = [(id)arg2 translationInView:arg1];
    r2 = [(id)arg0 center];
    r3 = [(id)arg0 center];
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg1, v30);
    r6 = [(id)arg0 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, arg1, arg1, v30);
    r8 = [(id)arg1 safeAreaInsets];
    r9 = [(id)arg1 bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, arg1, arg1, v30);
    r11 = [(id)arg1 bounds];
    r12 = DY_SDK_CALL(CGRectGetHeight, r11, arg1, arg1, v30);
    r13 = [(id)arg0 setCenter:arg1];
    r14 = [(id)arg2 setTranslation:arg1 inView:v30];
    return arg1;

label_0x4a5ea0: ;
    return v0;
}

#pragma mark - @implementation DIDuoDockLiveAdjustVC

@implementation DIDuoDockLiveAdjustVC

// [0x4a50e0..0x4a5650]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    g_data_0x88bf39 = 1;
    r5 = hook_or_fn_0x4886a4(r2, @selector(viewDidLoad), r2);
    r6 = [self view];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, @selector(viewDidLoad), r2);
    r9 = [self view];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, @selector(viewDidLoad), r2);
    r12 = [[UIVisualEffectView alloc] initWithEffect:0];
    self->_panelGlass = r12;
    r13 = [self->_panelGlass setFrame:CGRectMake(((d9 - d8) * 0.5), ((d10 + -282) + -36), -36, 282)];
    r14 = [self->_panelGlass layer];
    r15 = [(id)r14 setCornerRadius:26];
    r16 = [self->_panelGlass setClipsToBounds:1];
    r17 = [self view];
    r18 = [(id)r17 addSubview:self->_panelGlass];
    r19 = [DIXPassthroughWindow class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, g_data_0x890ed8, r19, self->_panelGlass);
    if (!(r20 & 1)) goto label_0x4a5234;
    r21 = [(id)g_data_0x890ed8 setInteractiveCardView:self->_panelGlass];
    r22 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePanelPan:)];
    r23 = [(id)r22 setDelegate:self];
    r24 = [self->_panelGlass addGestureRecognizer:r22];
    r25 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r22, @selector(handlePanelPan:));
    r26 = [self->_panelGlass contentView];
    r27 = [[UIView alloc] initWithFrame:CGRectMake(((d8 + -36) * 0.5), 7, 36, 4)];
    r28 = [UIColor colorWithWhite:r22 alpha:@selector(handlePanelPan:)];
    r29 = [(id)r27 setBackgroundColor:r28];
    r30 = [(id)r27 layer];
    r31 = [(id)r30 setCornerRadius:2];
    r32 = [(id)r27 setUserInteractionEnabled:0];
    r33 = [(id)r26 addSubview:r27];
    r34 = [[UILabel alloc] initWithFrame:CGRectMake(18, 18, 190, 22)];
    r35 = [(id)r34 setText:@"Duo 侧边栏实时调节"];
    r36 = [UIFont systemFontOfSize:@"Duo 侧边栏实时调节" weight:@selector(handlePanelPan:)];
    r37 = [(id)r34 setFont:r36];
    r38 = [UIColor whiteColor];
    r39 = [(id)r34 setTextColor:r38];
    r40 = [(id)r26 addSubview:r34];
    r41 = [UIButton buttonWithType:1];
    r42 = [(id)r41 setFrame:CGRectMake((d8 + -114), 16, 190, 26)];
    r43 = [(id)r41 setTitle:@"重置" forState:0];
    r44 = [UIColor colorWithWhite:@"重置" alpha:0];
    r45 = [(id)r41 setTitleColor:r44 forState:0];
    r46 = [UIFont systemFontOfSize:r44 weight:0];
    r47 = [(id)r41 titleLabel];
    r48 = [(id)r47 setFont:r46];
    r49 = [(id)r41 addTarget:self action:@selector(handleReset) forControlEvents:64];
    r50 = [(id)r26 addSubview:r41];
    r51 = [UIButton buttonWithType:1];
    r52 = [(id)r51 setFrame:CGRectMake((d8 + -62), 16, 190, 26)];
    r53 = [UIColor colorWithWhite:1 alpha:@selector(handleReset)];
    r54 = [(id)r51 setBackgroundColor:r53];
    r55 = [(id)r51 layer];
    r56 = [(id)r55 setCornerRadius:13];
    r57 = [(id)r51 setTitle:@"完成" forState:0];
    r58 = [UIColor whiteColor];
    r59 = [(id)r51 setTitleColor:r58 forState:0];
    r60 = [UIFont systemFontOfSize:r58 weight:0];
    r61 = [(id)r51 titleLabel];
    r62 = [(id)r61 setFont:r60];
    r63 = [(id)r51 addTarget:self action:@selector(handleDone) forControlEvents:64];
    r64 = [(id)r26 addSubview:r51];
    r65 = [[UISegmentedControl alloc] initWithItems:@[@"右侧", @"左侧", @"陀螺仪正", @"陀螺仪反"]];
    self->_sideSeg = r65;
    r66 = [self->_sideSeg setFrame:CGRectMake(18, 52, 190, 30)];
    r67 = hook_or_fn_0x45bdcc(r66, &local_0x8, @[@"右侧", @"左侧", @"陀螺仪正", @"陀螺仪反"], @selector(handleDone));
    r68 = [self->_sideSeg setSelectedSegmentIndex:r67];
    r69 = [self->_sideSeg addTarget:self action:@selector(handleChanged) forControlEvents:0x1000];
    r70 = [(id)r26 addSubview:self->_sideSeg];
    r71 = hook_or_fn_0x45be44(r70, &local_0x8, self->_sideSeg, @selector(handleChanged));
    r72 = [self addSliderRowTitle:@"整体缩放" y:&(self->_scaleValLbl) min:0x1000 max:v5 val:v6 outValLabel:v7 width:0];
    self->_scaleSlider = r72;
    r73 = hook_or_fn_0x45bec4(self->_scaleSlider, &local_0x8, @"整体缩放", &(self->_scaleValLbl));
    r74 = [self addSliderRowTitle:@"左右偏移 X" y:&(self->_xValLbl) min:0x1000 max:v5 val:v6 outValLabel:v7 width:0];
    self->_xSlider = r74;
    r75 = hook_or_fn_0x45bf40(self->_xSlider, &local_0x8, @"左右偏移 X", &(self->_xValLbl));
    r76 = [self addSliderRowTitle:@"上下偏移 Y" y:&(self->_yValLbl) min:0x1000 max:v5 val:v6 outValLabel:v7 width:0];
    self->_ySlider = r76;
    r77 = [self syncLabels];
    return;

label_0x4a5234: ;
    return;
}

// [0x4a5650..0x4a566c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x4a5ea8(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x4a566c..0x4a56c0]
- (void)handlePanelPan:(id)handlePanelPan {
    DYVal r1, r2, r3;
    r1 = [self panelGlass];
    r2 = [self view];
    r3 = hook_or_fn_0x4a5d6c(r1, r2, handlePanelPan);
    return;
}

// [0x4a56c0..0x4a58a0]
- (id)addSliderRowTitle:(id)addSliderRowTitle y:(double)y min:(float)min max:(float)max val:(float)val outValLabel:(id *)outValLabel width:(double)width {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    double d11 = 0.0, d12 = 0.0;
    r1 = [self panelGlass];
    r2 = [(id)r1 contentView];
    r3 = [[UILabel alloc] initWithFrame:CGRectMake(18, y, 120, 18)];
    r4 = [(id)r3 setText:addSliderRowTitle];
    r5 = [UIFont systemFontOfSize:addSliderRowTitle weight:y];
    r6 = [(id)r3 setFont:r5];
    r7 = [UIColor colorWithWhite:r5 alpha:y];
    r8 = [(id)r3 setTextColor:r7];
    r9 = [(id)r2 addSubview:r3];
    r10 = [[UILabel alloc] initWithFrame:CGRectMake((d11 + -86), 0.86, 68, 18)];
    r11 = [(id)r10 setTextAlignment:2];
    r12 = [UIFont monospacedDigitSystemFontOfSize:2 weight:y];
    r13 = [(id)r10 setFont:r12];
    r14 = [UIColor whiteColor];
    r15 = [(id)r10 setTextColor:r14];
    r16 = [(id)r2 addSubview:r10];
    *y = r10;
    r17 = [[UISlider alloc] initWithFrame:CGRectMake(18, (d12 + 18), (d11 + -36), 28)];
    r18 = [(id)r17 setMinimumValue:r10];
    r19 = [(id)r17 setMaximumValue:r10];
    r20 = [(id)r17 setValue:r10];
    r21 = [UIColor whiteColor];
    r22 = [(id)r17 setMinimumTrackTintColor:r21];
    r23 = [UIColor colorWithWhite:r21 alpha:y];
    r24 = [(id)r17 setMaximumTrackTintColor:r23];
    r25 = [(id)r17 addTarget:self action:@selector(handleChanged) forControlEvents:0x1000];
    r26 = [(id)r2 addSubview:r17];
    return r17;
}

// [0x4a58a0..0x4a59b4]
- (void)syncLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self scaleSlider];
    r2 = [(id)r1 value];
    r3 = [NSString stringWithFormat:@"%ld%%"];
    r4 = [self scaleValLbl];
    r5 = [(id)r4 setText:r3];
    r6 = [self xSlider];
    r7 = [(id)r6 value];
    r8 = [NSString stringWithFormat:@"%ld pt"];
    r9 = [self xValLbl];
    r10 = [(id)r9 setText:r8];
    r11 = [self ySlider];
    r12 = [(id)r11 value];
    r13 = [NSString stringWithFormat:@"%ld pt"];
    r14 = [self yValLbl];
    r15 = [(id)r14 setText:r13];
    return;
}

// [0x4a59b4..0x4a5aa0] // Keys: DYInsDuoDockOffsetX, DYInsDuoDockOffsetY, DYInsDuoDockScale, DYInsDuoDockSide
- (void)handleChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [self sideSeg];
    r3 = [(id)r2 selectedSegmentIndex];
    r4 = [(id)r1 setInteger:r3 forKey:@"DYInsDuoDockSide"];
    r5 = [self scaleSlider];
    r6 = [(id)r5 value];
    r7 = [(id)r1 setDouble:@"DYInsDuoDockScale" forKey:@"DYInsDuoDockSide"];
    r8 = [self xSlider];
    r9 = [(id)r8 value];
    r10 = [(id)r1 setDouble:@"DYInsDuoDockOffsetX" forKey:@"DYInsDuoDockSide"];
    r11 = [self ySlider];
    r12 = [(id)r11 value];
    r13 = [(id)r1 setDouble:@"DYInsDuoDockOffsetY" forKey:@"DYInsDuoDockSide"];
    r14 = [self syncLabels];
    g_data_0x88b408 = (g_data_0x88b408 + 1);
    r15 = hook_or_fn_0x4886a4(r14, @"DYInsDuoDockOffsetY", @"DYInsDuoDockSide");
    return;
}

// [0x4a5aa0..0x4a5b24]
- (void)handleReset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self sideSeg];
    r2 = [(id)r1 setSelectedSegmentIndex:0];
    r3 = [self scaleSlider];
    r4 = [(id)r3 setValue:0];
    r5 = [self xSlider];
    r6 = [(id)r5 setValue:0];
    r7 = [self ySlider];
    r8 = [(id)r7 setValue:0];
    [self handleChanged];
    return;
}

// [0x4a5b24..0x4a5b6c]
- (void)handleDone {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4412bc(self);
    g_data_0x88bf39 = 0;
    if (!g_data_0x890ed8) goto label_0x4a5b60;
    r2 = [(id)g_data_0x890ed8 setHidden:1];
    r3 = [(id)g_data_0x890ed8 setRootViewController:0];
    g_data_0x890ed8 = 0;

label_0x4a5b60: ;
    hook_or_fn_0x4886a4();
    return;
}

// [0x4a5b6c..0x4a5b78]
- (id)panelGlass {
    return self->_panelGlass;
}

// [0x4a5b78..0x4a5ba4]
- (void)setPanelGlass:(id)panelGlass {
    self->_panelGlass = panelGlass;
    return;
}

// [0x4a5ba4..0x4a5bb0]
- (id)sideSeg {
    return self->_sideSeg;
}

// [0x4a5bb0..0x4a5bdc]
- (void)setSideSeg:(id)sideSeg {
    self->_sideSeg = sideSeg;
    return;
}

// [0x4a5bdc..0x4a5be8]
- (id)scaleSlider {
    return self->_scaleSlider;
}

// [0x4a5be8..0x4a5c14]
- (void)setScaleSlider:(id)scaleSlider {
    self->_scaleSlider = scaleSlider;
    return;
}

// [0x4a5c14..0x4a5c20]
- (id)xSlider {
    return self->_xSlider;
}

// [0x4a5c20..0x4a5c4c]
- (void)setXSlider:(id)xSlider {
    self->_xSlider = xSlider;
    return;
}

// [0x4a5c4c..0x4a5c58]
- (id)ySlider {
    return self->_ySlider;
}

// [0x4a5c58..0x4a5c84]
- (void)setYSlider:(id)ySlider {
    self->_ySlider = ySlider;
    return;
}

// [0x4a5c84..0x4a5c90]
- (id)scaleValLbl {
    return self->_scaleValLbl;
}

// [0x4a5c90..0x4a5cbc]
- (void)setScaleValLbl:(id)scaleValLbl {
    self->_scaleValLbl = scaleValLbl;
    return;
}

// [0x4a5cbc..0x4a5cc8]
- (id)xValLbl {
    return self->_xValLbl;
}

// [0x4a5cc8..0x4a5cf4]
- (void)setXValLbl:(id)xValLbl {
    self->_xValLbl = xValLbl;
    return;
}

// [0x4a5cf4..0x4a5d00]
- (id)yValLbl {
    return self->_yValLbl;
}

// [0x4a5d00..0x4a5d2c]
- (void)setYValLbl:(id)yValLbl {
    self->_yValLbl = yValLbl;
    return;
}

// [0x4a5d2c..0x4a5d6c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
