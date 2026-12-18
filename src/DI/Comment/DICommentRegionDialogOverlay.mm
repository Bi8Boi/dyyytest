// ============================================================================
//  DICommentRegionDialogOverlay.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentRegionDialogOverlay : UIView <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x881fd8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 10 properties, 19 methods, 2 helper/hook funcs
//  Class Refs: NSAttributedString, NSCharacterSet, NSDictionary, UIButton, UIColor, UIControl, UIFont, UILabel (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14c9ec..0x14ca2c]
DYVal hook_or_fn_0x14c9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] cardShadow];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x14ca2c..0x14ca30]
DYVal hook_or_fn_0x14ca2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

#pragma mark - @implementation DICommentRegionDialogOverlay

@implementation DICommentRegionDialogOverlay

// [0x14c704..0x14c764]
- (void)handleChipTap:(id)handleChipTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [handleChipTap accessibilityIdentifier];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x14c758;
    r3 = [self onSubmit];
    r4 = [self dismiss];
    if (!r3) goto label_0x14c754;
    r5 = (r3[0x10])(r3, r1, handleChipTap);

label_0x14c758: ;
    return;

label_0x14c754: ;
    return;
}

// [0x14c764..0x14c824]
- (void)handleConfirm {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self inputField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [self onSubmit];
    r6 = [self onClear];
    r7 = [self dismiss];
    r8 = [(id)r4 length];
    if (!r8) goto label_0x14c808;
    if (!r5) goto label_0x14c810;
    (r5[0x10])(r5, r4, r3);
    return;
    goto label_0x14c810;

label_0x14c808: ;
    if (!r6) goto label_0x14c810;
    (r6[0x10])(r6);
    return;
    return;

label_0x14c810: ;
    return;
}

// [0x14c824..0x14c85c]
- (void)handleClear {
    DYVal r1, r2;
    r1 = [self onClear];
    r2 = [self dismiss];
    if (!r1) goto label_0x14c850;
    (r1[0x10])(r1, _cmd);
    return;

label_0x14c850: ;
    return;
}

// [0x14c85c..0x14c874]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [self handleConfirm];
    return 1;
}

// [0x14c874..0x14c8c8]
- (void)dismiss {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [self endEditing:1];
    r2 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x14c8c8..0x14c8d4]
- (id)cardShadow {
    return self->_cardShadow;
}

// [0x14c8d4..0x14c900]
- (void)setCardShadow:(id)cardShadow {
    self->_cardShadow = cardShadow;
    return;
}

// [0x14c900..0x14c90c]
- (id)cardContainer {
    return self->_cardContainer;
}

// [0x14c90c..0x14c938]
- (void)setCardContainer:(id)cardContainer {
    self->_cardContainer = cardContainer;
    return;
}

// [0x14c938..0x14c944]
- (id)inputField {
    return self->_inputField;
}

// [0x14c944..0x14c970]
- (void)setInputField:(id)inputField {
    self->_inputField = inputField;
    return;
}

// [0x14c970..0x14c97c]
- (id /* block */)onSubmit {
    return self->_onSubmit;
}

// [0x14c97c..0x14c988]
- (void)setOnSubmit:(id /* block */)onSubmit {
    self->_onSubmit = onSubmit;
    return;
}

// [0x14c988..0x14c994]
- (id /* block */)onClear {
    return self->_onClear;
}

// [0x14c994..0x14c9a0]
- (void)setOnClear:(id /* block */)onClear {
    self->_onClear = onClear;
    return;
}

// [0x14c9a0..0x14c9ac]
- (BOOL)darkStyle {
    return self->_darkStyle;
}

// [0x14c9ac..0x14c9b8]
- (void)setDarkStyle:(BOOL)darkStyle {
    self->_darkStyle = darkStyle;
    return;
}

// [0x14c9b8..0x14c9ec]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x14ca30..0x14d7d8]
+ (void)showInWindow:(id)showInWindow dark:(BOOL)dark currentRegion:(id)currentRegion hotRegions:(id)hotRegions onSubmit:(id /* block */)onSubmit onClear:(id /* block */)onClear {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169;
    DYVal local_0x120, local_0x150, local_0x180, local_0x1c8, local_0x1d0, local_0x1d8, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v6, v7, v8;
    double d1 = 0.0, d11 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!showInWindow) goto label_0x14d7ac;
    r1 = showInWindow.bounds;
    r2 = [[DICommentRegionDialogOverlay alloc] initWithFrame:CGRectMake(showInWindow, dark, currentRegion, hotRegions)];
    r3 = [(id)r2 setAutoresizingMask:18];
    r4 = [(id)r2 setDarkStyle:dark];
    r5 = [(id)r2 setOnSubmit:onSubmit];
    r6 = [(id)r2 setOnClear:onClear];
    r7 = [UIColor colorWithWhite:onClear alpha:dark];
    r8 = [(id)r2 setBackgroundColor:r7];
    r9 = [(id)r2 setAlpha:0.0];
    r10 = [(id)r2 bounds];
    r11 = [[UIControl alloc] initWithFrame:CGRectMake(0.0, dark, currentRegion, hotRegions)];
    r12 = [(id)r11 setAutoresizingMask:18];
    r13 = [(id)r11 addTarget:r2 action:@selector(dismiss) forControlEvents:64];
    r14 = [(id)r2 addSubview:r11];
    r15 = hook_or_fn_0x14d7d8(r14, r11, @selector(dismiss));
    if (!(((r15 != 2) ? dark : (0 + 1)) & 1)) goto label_0x14cc00;
    r16 = [UIColor colorWithWhite:r11 alpha:@selector(dismiss)];
    r17 = [UIColor colorWithWhite:r11 alpha:@selector(dismiss)];
    r18 = [UIColor colorWithWhite:r11 alpha:@selector(dismiss)];
    r19 = [UIColor colorWithWhite:r11 alpha:@selector(dismiss)];
    r20 = [UIColor colorWithWhite:r11 alpha:@selector(dismiss)];
    goto label_0x14cca0;

label_0x14cc00: ;
    r21 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r22 = [UIColor colorWithWhite:v2 alpha:v3];
    r23 = [UIColor colorWithWhite:v2 alpha:v3];
    r24 = [UIColor whiteColor];
    r25 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x14cca0: ;
    r26 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r27 = showInWindow.bounds;
    r28 = DY_SDK_CALL(CGRectGetWidth, r27);
    r29 = [UIView new];
    r30 = [[UILabel alloc] initWithFrame:CGRectMake(18, 18, d2, 22)];
    r31 = [(id)r30 setText:@"按地区筛选评论"];
    r32 = [UIFont systemFontOfSize:@"按地区筛选评论" weight:v3];
    r33 = [(id)r30 setFont:r32];
    r34 = [(id)r30 setTextColor:r21];
    r35 = [(id)r30 setTextAlignment:1];
    r36 = [(id)r29 addSubview:r30];
    r37 = [[UITextField alloc] initWithFrame:CGRectMake(18, 46, d2, 22)];
    r38 = [(id)r37 setBackgroundColor:r25];
    r39 = [(id)r37 layer];
    r40 = [(id)r39 setCornerRadius:11];
    r41 = [(id)r37 setTextColor:r21];
    r42 = [(id)r37 setTintColor:r23];
    r43 = [UIFont systemFontOfSize:r23 weight:v3];
    r44 = [(id)r37 setFont:r43];
    r45 = [NSDictionary dictionaryWithObjects:(v29 - 0xb0) forKeys:(v29 - 0xb8) count:1];
    r46 = [[NSAttributedString alloc] initWithString:@"输入地区名，如 山东、广东、北京" attributes:r45];
    r47 = [(id)r37 setAttributedPlaceholder:r46];
    r48 = [(id)r37 setText:((currentRegion == 0) ? @"" : currentRegion)];
    r49 = [(id)r37 setClearButtonMode:1];
    r50 = [(id)r37 setReturnKeyType:6];
    r51 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 12, 22)];
    r52 = [(id)r37 setLeftView:r51];
    r53 = [(id)r37 setLeftViewMode:3];
    r54 = [(id)r37 setDelegate:r2];
    r55 = [(id)r29 addSubview:r37];
    r56 = [(id)r2 setInputField:r37];
    r57 = hotRegions.count;
    if (!r57) goto label_0x14d178;
    r58 = [[UILabel alloc] initWithFrame:CGRectMake(18, 94, 12, 16)];
    r59 = [(id)r58 setText:@"当前评论区热门地区"];
    r60 = [UIFont systemFontOfSize:@"当前评论区热门地区" weight:r45];
    r61 = [(id)r58 setFont:r60];
    r62 = [(id)r58 setTextColor:r22];
    r63 = [(id)r29 addSubview:r58];
    r64 = [hotRegions countByEnumeratingWithState:&local_0x180 objects:&local_0x1d8 count:16];
    if (!r64) goto label_0x14d190;

label_0x14cf94: ;

label_0x14cfa0: ;
    if ((*v8) == (*&local_0x150)) goto label_0x14cfb0;
    r65 = DY_SDK_CALL(objc_enumerationMutation, hotRegions);

label_0x14cfb0: ;
    r66 = [UIFont systemFontOfSize:v2 weight:v3];
    r67 = [NSDictionary dictionaryWithObjects:&local_0x1d0 forKeys:&local_0x1c8 count:1];
    r68 = [v8[0] sizeWithAttributes:r67];
    r69 = [UIButton buttonWithType:0];
    r70 = [(id)r69 setFrame:CGRectMake((d13 + d9), 18, d2, 26)];
    r71 = [(id)r69 layer];
    r72 = [(id)r71 setCornerRadius:13];
    r73 = currentRegion.length;
    if (!r73) goto label_0x14d0b4;
    r74 = [currentRegion isEqualToString:v8[0]];
    r75 = [(id)r69 setBackgroundColor:(((12.5 + 20) != d15) ? (d11 > 18) : r26)];
    r76 = [(id)r69 setTitle:v8[0] forState:0];
    r77 = [(id)r69 setTitleColor:(((12.5 + 20) != d15) ? @selector(iconOnlyMode) : r21) forState:0];
    r78 = [UIFont systemFontOfSize:(((12.5 + 20) != d15) ? @selector(iconOnlyMode) : r21) weight:0];
    r79 = [(id)r69 titleLabel];
    r80 = [(id)r79 setFont:r78];
    r81 = [(id)r69 setAccessibilityIdentifier:v8[0]];
    r82 = [(id)r69 addTarget:r2 action:@selector(handleChipTap:) forControlEvents:64];
    r83 = [(id)r29 addSubview:r69];
    r84 = [(id)r69 frame];
    r85 = DY_SDK_CALL(CGRectGetWidth, r84, r69, @selector(handleChipTap:));
    if ((0 + 1) < r64) goto label_0x14cfa0;
    r86 = [hotRegions countByEnumeratingWithState:&local_0x180 objects:&local_0x1d8 count:16];
    if (r86) goto label_0x14cf94;
    goto label_0x14d19c;

label_0x14d178: ;
    goto label_0x14d1ac;

label_0x14d190: ;

label_0x14d1ac: ;
    r87 = [UIButton buttonWithType:0];
    r88 = [(id)r87 setFrame:CGRectMake(18, d1, d2, 42)];
    r89 = [(id)r87 layer];
    r90 = [(id)r89 setCornerRadius:12];
    if (!((r15 != 2) ? dark : (0 + 1))) goto label_0x14d220;
    r91 = [UIColor colorWithWhite:0 alpha:v3];
    goto label_0x14d238;

label_0x14d220: ;
    r92 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r93 = [(id)r87 setBackgroundColor:r92];
    if (!(((r15 != 2) ? dark : (0 + 1)) & 1)) goto label_0x14d288;
    r94 = [(id)r87 setTitle:@"筛选" forState:0];
    r95 = [UIColor colorWithRed:@"筛选" green:0 blue:v4 alpha:v5];
    goto label_0x14d2b4;

label_0x14d288: ;
    r96 = [(id)r87 setTitle:@"筛选" forState:0];
    r97 = [UIColor whiteColor];

label_0x14d2b4: ;
    r98 = [(id)r87 setTitleColor:r97 forState:0];
    r99 = [UIFont systemFontOfSize:r97 weight:0];
    r100 = [(id)r87 titleLabel];
    r101 = [(id)r100 setFont:r99];
    r102 = [(id)r87 addTarget:r2 action:@selector(handleConfirm) forControlEvents:64];
    r103 = [(id)r29 addSubview:r87];
    r104 = [UIButton buttonWithType:0];
    r105 = [(id)r104 setFrame:CGRectMake(18, d1, d2, d3)];
    r106 = [(id)r104 layer];
    r107 = [(id)r106 setCornerRadius:11];
    r108 = [(id)r104 setBackgroundColor:r26];
    r109 = [(id)r104 setTitle:@"清除筛选" forState:0];
    r110 = [UIColor colorWithRed:@"清除筛选" green:0 blue:64 alpha:v5];
    r111 = [(id)r104 setTitleColor:r110 forState:0];
    r112 = [UIFont systemFontOfSize:r110 weight:0];
    r113 = [(id)r104 titleLabel];
    r114 = [(id)r113 setFont:r112];
    r115 = [(id)r104 addTarget:r2 action:@selector(handleClear) forControlEvents:64];
    r116 = [(id)r29 addSubview:r104];
    r117 = [UIButton buttonWithType:0];
    r118 = [(id)r117 setFrame:CGRectMake(((((d15 + -10) * 0.5) + 18) + 10), 10, d2, 1)];
    r119 = [(id)r117 layer];
    r120 = [(id)r119 setCornerRadius:11];
    r121 = [(id)r117 setBackgroundColor:r26];
    r122 = [(id)r117 setTitle:@"取消" forState:0];
    r123 = [(id)r117 setTitleColor:r21 forState:0];
    r124 = [UIFont systemFontOfSize:r21 weight:0];
    r125 = [(id)r117 titleLabel];
    r126 = [(id)r125 setFont:r124];
    r127 = [(id)r117 addTarget:r2 action:@selector(dismiss) forControlEvents:64];
    r128 = [(id)r29 addSubview:r117];
    r129 = showInWindow.bounds;
    r130 = DY_SDK_CALL(CGRectGetWidth, r129, r117, @selector(dismiss));
    r131 = showInWindow.bounds;
    r132 = DY_SDK_CALL(CGRectGetHeight, r131, r117, @selector(dismiss));
    r133 = [[UIView alloc] initWithFrame:CGRectMake(((((56 - 18) * 0.5) - ((d13 + 50) + 56)) * 0.36), 0.36, d2, 1)];
    r134 = [UIColor blackColor];
    r135 = [(id)r134 CGColor];
    r136 = [(id)r133 layer];
    r137 = [(id)r136 setShadowColor:r135];
    r138 = [(id)r133 layer];
    r139 = [(id)r138 setShadowOpacity:r135];
    r140 = [(id)r133 layer];
    r141 = [(id)r140 setShadowRadius:r135];
    r142 = [(id)r133 layer];
    r143 = [(id)r142 setShadowOffset:r135];
    r144 = [(id)r2 addSubview:r133];
    r145 = [(id)r2 setCardShadow:r133];
    r146 = hook_or_fn_0x14d800(r15, dark, r133, @selector(dismiss));
    r147 = [(id)r133 bounds];
    r148 = [(id)r146 setFrame:CGRectMake(0.0, 10, d2, 1)];
    r149 = [(id)r146 setClipsToBounds:1];
    r150 = [(id)r146 layer];
    r151 = [(id)r150 setCornerRadius:20];
    r152 = [(id)r146 layer];
    r153 = [(id)r152 setCornerCurve:(*kCACornerCurveContinuous)];
    r154 = [(id)r146 layer];
    r155 = [(id)r154 setBorderWidth:0.5];
    r156 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:@selector(dismiss)];
    r157 = [(id)r156 CGColor];
    r158 = [(id)r146 layer];
    r159 = [(id)r158 setBorderColor:r157];
    r160 = [(id)r146 bounds];
    r161 = [(id)r29 setFrame:CGRectMake(0.5, 0.16, d2, 1)];
    r162 = [(id)r146 contentView];
    r163 = [(id)r162 addSubview:r29];
    r164 = [(id)r133 addSubview:r146];
    r165 = [(id)r2 setCardContainer:r146];
    r166 = [showInWindow addSubview:r2];
    r167 = DY_SDK_CALL(CGAffineTransformMakeScale, r166, dark, r2, @selector(dismiss));
    r168 = [(id)r133 setTransform:&local_0x120];
    r169 = [UIView animateWithDuration:0x20000 delay:&local_0xf0 usingSpringWithDamping:&local_0xc8 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x14d7d4;
    return;

label_0x14d7d4: ;

label_0x14d0b4: ;
label_0x14d19c: ;
label_0x14d238: ;
label_0x14d7ac: ;
    return;
}

@end
