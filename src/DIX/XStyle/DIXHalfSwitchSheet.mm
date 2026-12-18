// ============================================================================
//  DIXHalfSwitchSheet.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXHalfSwitchSheet : UIViewController
//  Layout    : Binary Class @ 0x8891c0 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 18 methods, 6 helper/hook funcs
//  Class Refs: NSUserDefaults, UIApplication, UIButton, UIColor, UIFont, UILabel, UISwipeGestureRecognizer, UISwitch (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a7e28..0x4a7e60]
DYVal hook_or_fn_0x4a7e28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] panelGlass];
    r2 = hook_or_fn_0x492394(r1, 0, 1, arg3);
    return r1;
}

// [0x4a8980..0x4a89d8]
DYVal hook_or_fn_0x4a8980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] panelHeight];
    r4 = [arg0[0x20] panelView];
    r5 = [(id)r4 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r4;
}

// [0x4a89d8..0x4a89dc]
DYVal hook_or_fn_0x4a89d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] dismissViewControllerAnimated:0 completion:0];
}

// [0x4a89dc..0x4a8a34]
DYVal hook_or_fn_0x4a89dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] panelHeight];
    r4 = [arg0[0x20] panelHeight];
    r5 = [arg0[0x20] panelView];
    r6 = [(id)r5 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r5;
}

// [0x4a8a34..0x4a8a78] // Refs: UIColor
DYVal hook_or_fn_0x4a8a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIColor colorWithDynamicProvider:&local_0x8];
    return r1;
}

// [0x4a8a78..0x4a8b6c] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x4a8a78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d2 = 0.0;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4a8b44;

label_0x4a8ac8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4a8ad8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x4a8b20;
    r7 = [(*v8)[0] windows];
    r8 = [(id)r7 firstObject];
    r9 = [(id)r8 safeAreaInsets];
    if (d2 > 0.0) goto label_0x4a8b38;
    if ((0 + 1) < r3) goto label_0x4a8acc;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x4a8ac8;
    goto label_0x4a8b44;
    r11 = [(id)r8 safeAreaInsets];
    if ((*stack_chk_guard) != (*v8)) goto label_0x4a8b68;
    return v30;

label_0x4a8b68: ;

label_0x4a8acc: ;
label_0x4a8ad8: ;
label_0x4a8b20: ;
label_0x4a8b38: ;
label_0x4a8b44: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXHalfSwitchSheet

@implementation DIXHalfSwitchSheet

// [0x4a7e60..0x4a7ef0]
- (id)initWithTitle:(id)title items:(id)items onChanged:(id /* block */)onChanged {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super initWithNibName:0 bundle:0];
    if (!r1) goto label_0x4a7ed8;
    r2 = title.copy;
    r1->_sheetTitle = r2;
    r3 = items.copy;
    r1->_items = r3;
    r4 = onChanged.copy;
    r1->_onChanged = r4;
    r5 = [(id)r1 setModalPresentationStyle:5];
    r6 = [(id)r1 setModalTransitionStyle:2];
    return r1;

label_0x4a7ed8: ;
    return (id)DYVal();
}

// [0x4a7ef0..0x4a862c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_dimView = r7;
    r8 = [self->_dimView setAutoresizingMask:18];
    r9 = [UIColor colorWithWhite:18 alpha:v3];
    r10 = [self->_dimView setBackgroundColor:r9];
    r11 = [self->_dimView setAlpha:0.0];
    r12 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissSheet)];
    r13 = [self->_dimView addGestureRecognizer:r12];
    r14 = [self view];
    r15 = [(id)r14 addSubview:self->_dimView];
    r16 = [UIView new];
    self->_panelView = r16;
    r17 = hook_or_fn_0x4a8a34(16777215, 0x161618, self->_dimView, @selector(dismissSheet));
    r18 = [self->_panelView setBackgroundColor:r17];
    r19 = [self->_panelView layer];
    r20 = [(id)r19 setCornerRadius:26];
    r21 = [self->_panelView layer];
    r22 = [(id)r21 setCornerCurve:(*kCACornerCurveContinuous)];
    r23 = [self->_panelView layer];
    r24 = [(id)r23 setMaskedCorners:3];
    r25 = [self->_panelView layer];
    r26 = [(id)r25 setBorderWidth:0.5];
    r27 = hook_or_fn_0x4a8a34(0, 16777215, 3, @selector(dismissSheet));
    r28 = [(id)r27 CGColor];
    r29 = [self->_panelView layer];
    r30 = [(id)r29 setBorderColor:r28];
    r31 = [self view];
    r32 = [(id)r31 addSubview:self->_panelView];
    r33 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(dismissSheet)];
    r34 = [(id)r33 setDirection:8];
    r35 = [self->_panelView addGestureRecognizer:r33];
    r36 = [self view];
    r37 = [(id)r36 bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, 16777215, r33, @selector(dismissSheet));
    r39 = hook_or_fn_0x4a8a78(r36, 16777215, r33, @selector(dismissSheet));
    r40 = [[UIView alloc] initWithFrame:CGRectMake(((d8 + -36) * 0.5), 10, 36, 4)];
    r41 = hook_or_fn_0x4a8a34(0x8e8e93, 0x8e8e93, r33, @selector(dismissSheet));
    r42 = [(id)r40 setBackgroundColor:r41];
    r43 = [(id)r40 layer];
    r44 = [(id)r43 setCornerRadius:2];
    r45 = [self->_panelView addSubview:r40];
    r46 = [[UILabel alloc] initWithFrame:CGRectMake(24, 26, (d8 + -48), 24)];
    r47 = [self sheetTitle];
    r48 = [(id)r46 setText:r47];
    r49 = [(id)r46 setTextAlignment:1];
    r50 = [UIFont systemFontOfSize:1 weight:@selector(dismissSheet)];
    r51 = [(id)r46 setFont:r50];
    r52 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, r50, @selector(dismissSheet));
    r53 = [(id)r46 setTextColor:r52];
    r54 = [self->_panelView addSubview:r46];
    r55 = hook_or_fn_0x4a8a34(0xf3f4f6, 0x222226, r46, @selector(dismissSheet));
    r56 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, r46, @selector(dismissSheet));

label_0x4a829c: ;
    r57 = [self items];
    r58 = [(id)r57 count];
    if (0 >= r58) goto label_0x4a84bc;
    r59 = [self items];
    r60 = [(id)r59 objectAtIndexedSubscript:0];
    r61 = [(id)r60 objectForKeyedSubscript:@"key"];
    r62 = [(id)r60 objectForKeyedSubscript:@"title"];
    r63 = [[UIView alloc] initWithFrame:CGRectMake(16, d1, d2, d3)];
    r64 = [(id)r63 setBackgroundColor:r55];
    r65 = [(id)r63 layer];
    r66 = [(id)r65 setCornerRadius:14];
    r67 = [(id)r63 layer];
    r68 = [(id)r67 setCornerCurve:(*kCACornerCurveContinuous)];
    r69 = [[UILabel alloc] initWithFrame:CGRectMake(16, 0.0, d2, d3)];
    r70 = [(id)r69 setText:r62];
    r71 = [UIFont systemFontOfSize:r62 weight:v3];
    r72 = [(id)r69 setFont:r71];
    r73 = [(id)r69 setTextColor:r56];
    r74 = [(id)r63 addSubview:r69];
    r75 = [UISwitch new];
    r76 = NSUserDefaults.standardUserDefaults;
    r77 = [(id)r76 boolForKey:r61];
    r78 = [(id)r75 setOn:r77];
    r79 = hook_or_fn_0x4a8a34(0x111111, 16777215, r77);
    r80 = [(id)r75 setOnTintColor:r79];
    r81 = hook_or_fn_0x4a8a34(16777215, 0x111111, r79);
    r82 = [(id)r75 setThumbTintColor:r81];
    r83 = [(id)r75 setTag:0];
    r84 = [(id)r75 addTarget:self action:@selector(handleSwitch:) forControlEvents:0x1000];
    r85 = [(id)r75 sizeToFit];
    r86 = [(id)r75 bounds];
    r87 = DY_SDK_CALL(CGRectGetWidth, r86, 0x111111, self, @selector(handleSwitch:));
    r88 = [(id)r75 bounds];
    r89 = DY_SDK_CALL(CGRectGetHeight, r88, 0x111111, self, @selector(handleSwitch:));
    r90 = [(id)r75 bounds];
    r91 = DY_SDK_CALL(CGRectGetWidth, r90, 0x111111, self, @selector(handleSwitch:));
    r92 = [(id)r75 bounds];
    r93 = DY_SDK_CALL(CGRectGetHeight, r92, 0x111111, self, @selector(handleSwitch:));
    r94 = [(id)r75 setFrame:CGRectMake((d13 - (d11 - 1)), 0.5, d2, d3)];
    r95 = [(id)r63 addSubview:r75];
    r96 = [self->_panelView addSubview:r63];
    goto label_0x4a829c;

label_0x4a84bc: ;
    r97 = [UIButton buttonWithType:1];
    r98 = [(id)r97 setFrame:CGRectMake(16, d1, d2, d3)];
    r99 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, 1);
    r100 = [(id)r97 setBackgroundColor:r99];
    r101 = [(id)r97 layer];
    r102 = [(id)r101 setCornerRadius:14];
    r103 = [(id)r97 layer];
    r104 = [(id)r103 setCornerCurve:(*kCACornerCurveContinuous)];
    r105 = [UIFont systemFontOfSize:(*kCACornerCurveContinuous) weight:v3];
    r106 = [(id)r97 titleLabel];
    r107 = [(id)r106 setFont:r105];
    r108 = [(id)r97 setTitle:@"完成" forState:0];
    r109 = hook_or_fn_0x4a8a34(16777215, 0x111111, @"完成", 0);
    r110 = [(id)r97 setTitleColor:r109 forState:0];
    r111 = [(id)r97 addTarget:self action:@selector(dismissSheet) forControlEvents:64];
    r112 = [self->_panelView addSubview:r97];
    self->_panelHeight = ((18 + ((d15 + 6) + 46)) + 6);
    r113 = [self view];
    r114 = [(id)r113 bounds];
    r115 = DY_SDK_CALL(CGRectGetHeight, r114, 0x111111, r97, @selector(dismissSheet));
    r116 = [self->_panelView setFrame:CGRectMake(0.0, 18, d2, self->_panelHeight)];
    return;
}

// [0x4a862c..0x4a86c8]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidAppear:), viewDidAppear);
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidAppear:), viewDidAppear);
    r8 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x4a86c8..0x4a87e4]
- (void)handleSwitch:(id)handleSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [handleSwitch tag];
    if (((r1 >> 63) & 1)) goto label_0x4a87d8;
    r2 = [handleSwitch tag];
    r3 = [self items];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x4a87d8;
    r5 = [self items];
    r6 = [handleSwitch tag];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r7 objectForKeyedSubscript:@"key"];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x4a87d4;
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [handleSwitch isOn];
    r12 = [(id)r10 setBool:r11 forKey:r8];
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = [(id)r13 synchronize];
    r15 = hook_or_fn_0x487404(r13, r11, r8);
    r16 = hook_or_fn_0x45686c(r15, r11, r8);
    r17 = [self onChanged];
    if (!r17) goto label_0x4a87d4;
    r18 = [self onChanged];
    (r18[0x10])(r18, _cmd, r11, r8);
    return;

label_0x4a87d8: ;
    return;

label_0x4a87d4: ;
    return;
}

// [0x4a87e4..0x4a887c]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2);
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5);
    r7 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x4a887c..0x4a8888]
- (id)sheetTitle {
    return self->_sheetTitle;
}

// [0x4a8888..0x4a8894]
- (void)setSheetTitle:(id)sheetTitle {
    self->_sheetTitle = sheetTitle;
    return;
}

// [0x4a8894..0x4a88a0]
- (id)items {
    return self->_items;
}

// [0x4a88a0..0x4a88ac]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x4a88ac..0x4a88b8]
- (id /* block */)onChanged {
    return self->_onChanged;
}

// [0x4a88b8..0x4a88c4]
- (void)setOnChanged:(id /* block */)onChanged {
    self->_onChanged = onChanged;
    return;
}

// [0x4a88c4..0x4a88d0]
- (id)dimView {
    return self->_dimView;
}

// [0x4a88d0..0x4a88fc]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x4a88fc..0x4a8908]
- (id)panelView {
    return self->_panelView;
}

// [0x4a8908..0x4a8934]
- (void)setPanelView:(id)panelView {
    self->_panelView = panelView;
    return;
}

// [0x4a8934..0x4a8940]
- (double)panelHeight {
    return self->_panelHeight;
}

// [0x4a8940..0x4a894c]
- (void)setPanelHeight:(double)panelHeight {
    self->_panelHeight = panelHeight;
    return;
}

// [0x4a894c..0x4a8980]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
