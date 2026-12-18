// ============================================================================
//  DILiquidToolboxSheetVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DILiquidToolboxSheetVC : UIViewController
//  Layout    : Binary Class @ 0x888ef0 | Instance Size: 88 bytes
//  Members   : 7 ivars, 7 properties, 33 methods, 13 helper/hook funcs
//  Pref Keys : DYInsAutoPlayNext, DYInsToolboxAppearanceMode, DYInsToolboxFooterIDs, DYInsToolboxIconHalo, DYInsToolboxLayoutCols, DYInsToolboxMaterialMode, DYInsToolboxSelectedIDs, DYInsWorkDataAPIKey (+1 more)
//  Class Refs: CAGradientLayer, CAShapeLayer, DAIVideoExtractor, DIToolboxNoKeyWindow, NSArray, NSMutableArray, NSMutableDictionary, NSString (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x48e414..0x48e474] // Refs: UIView
DYVal hook_or_fn_0x48e414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return r1;
}

// [0x48e474..0x48e48c]
DYVal hook_or_fn_0x48e474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4928d4, arg2, arg3);
}

// [0x48e48c..0x48e4a4]
DYVal hook_or_fn_0x48e48c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x48e4a4, arg2, arg3);
}

// [0x48e4a4..0x48e5a0] // GlobalBlock struct @ 0x74f150 | Refs: DAIVideoExtractor, DILiquidToolboxSheetVC, DIToolboxNoKeyWindow, UIColor
DYVal __global_block_invoke_0x48e4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!g_data_0x88bcf8) goto label_0x48e4cc;
    return arg0;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(windowScene));
    if (!r2) goto label_0x48e514;
    r3 = DYMsg(DYMsg(objc_getClass("DIToolboxNoKeyWindow"), @selector(alloc)), @selector(initWithWindowScene:), r2);
    goto label_0x48e530;
    r4 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(r3, @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(r6, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(r6, @selector(setWindowLevel:), r7);
    r10 = DYMsg(r6, @selector(setAllowKeyInput:), 0);
    r11 = DYMsg(objc_getClass("DILiquidToolboxSheetVC"), @selector(new));
    r12 = DYMsg(r6, @selector(setRootViewController:), r11);
    g_data_0x88bcf8 = r6;
    r13 = DYMsg(r6, @selector(setHidden:), 0);
    return r1;

label_0x48e4cc: ;
label_0x48e514: ;
label_0x48e530: ;
    return (DYVal)DYVal();
}

// [0x491b5c..0x491bac]
DYVal hook_or_fn_0x491b5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r4 = DYMsg(r3, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r3;
}

// [0x491bac..0x491bf0] // GlobalBlock struct @ 0x74f130
DYVal __global_block_invoke_0x491bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!g_data_0x88bcf8) goto label_0x491be8;
    r1 = DYMsg(g_data_0x88bcf8, @selector(setAllowKeyInput:), 0);
    r2 = DYMsg(g_data_0x88bcf8, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x88bcf8, @selector(setRootViewController:), 0);
    g_data_0x88bcf8 = 0;
    return g_data_0x88bcf8;

label_0x491be8: ;
    return v0;
}

// [0x491bf0..0x491c34]
DYVal hook_or_fn_0x491bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(restingFrame));
    r2 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r3 = DYMsg(r2, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return r2;
}

// [0x491c34..0x491cd8]
DYVal hook_or_fn_0x491c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"open_settings");
    if (!r1) goto label_0x491c60;
    return hook_or_fn_0x48e474(r1, arg1, @"open_settings", arg3);

label_0x491c60: ;
    r2 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"search_video");
    if (!r2) goto label_0x491c80;
    return hook_or_fn_0x3e55fc(r2, @"search_video");

label_0x491c80: ;
    r3 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"clean_cache");
    if (!r3) goto label_0x491ca4;
    return hook_or_fn_0x399e54(1, @"clean_cache");

label_0x491ca4: ;
    r4 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"inspect_data");
    if (!r4) goto label_0x491cc8;
    return hook_or_fn_0x3b3b34(r4, @"inspect_data");

label_0x491cc8: ;
    return hook_or_fn_0x3cc508();
}

// [0x491cd8..0x491cfc]
DYVal hook_or_fn_0x491cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(rebuildAllVisuals));
    return *(arg0 + 0x20);
}

// [0x491cfc..0x491d74] // Keys: DYInsToolboxFooterIDs | Refs: NSArray, NSUserDefaults
DYVal hook_or_fn_0x491cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsToolboxFooterIDs");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsToolboxFooterIDs", arg3);
    if (!(r4 & 1)) goto label_0x491d5c;
    r5 = DYMsg(r2, @selector(count));
    if (r5 != 3) goto label_0x491d5c;
    goto label_0x491d64;

label_0x491d5c: ;
    return @[@"joker_author", @"auto_play", @"open_settings"];

label_0x491d64: ;
    return (DYVal)DYVal();
}

// [0x491d74..0x491de8] // Keys: DYInsToolboxSelectedIDs | Refs: NSArray, NSUserDefaults
DYVal hook_or_fn_0x491d74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsToolboxSelectedIDs");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsToolboxSelectedIDs", arg3);
    if (!(r4 & 1)) goto label_0x491dd0;
    r5 = DYMsg(r2, @selector(count));
    if (!r5) goto label_0x491dd0;
    goto label_0x491dd8;

label_0x491dd0: ;
    return @[@"media_download_main", @"save_cover", @"save_audio", @"inspect_data", @"custom_parse", @"copy_link", @"copy_desc", @"clean_screen"];

label_0x491dd8: ;
    return (DYVal)DYVal();
}

// [0x491de8..0x492060] // Refs: CAGradientLayer, CAShapeLayer, NSArray, UIBezierPath
DYVal hook_or_fn_0x491de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg1) goto label_0x49203c;
    if (!(arg0[0x20] & 1)) goto label_0x49203c;
    r1 = DYMsg(arg1, @selector(bounds));
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x49203c;
    r3 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r4 = DYMsg(arg1, @selector(bounds));
    r5 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r15 = DYMsg(r3, @selector(setColors:), r14);
    r16 = DYMsg(r3, @selector(setStartPoint:), r14);
    r17 = DYMsg(r3, @selector(setEndPoint:), r14);
    r18 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r19 = DYMsg(r18, @selector(setLineWidth:), r14);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(r18, @selector(setFillColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(r18, @selector(setStrokeColor:), r24);
    r26 = DYMsg(arg1, @selector(bounds));
    r27 = DYCallSDK(CGRectInset, r26, arg1, r24, 4);
    r28 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r24, 4);
    r29 = DYMsg(r28, @selector(CGPath));
    r30 = DYMsg(r18, @selector(setPath:), r29);
    r31 = DYMsg(r3, @selector(setMask:), r18);
    r32 = DYMsg(arg1, @selector(layer));
    r33 = DYMsg(r32, @selector(addSublayer:), r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x49205c;
    return v30;

label_0x49205c: ;

label_0x49203c: ;
    return (DYVal)DYVal();
}

// [0x492060..0x4922cc] // Refs: UIButton, UIColor, UIFont, UILabel
DYVal hook_or_fn_0x492060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v2, v4;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, arg0[0x58][0x8][0x18], d2, 18));
    r2 = DYMsg(r1, @selector(setText:), arg1);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg1, arg3);
    r4 = DYMsg(r1, @selector(setFont:), r3);
    r5 = DYMsg(r1, @selector(setTextColor:), arg0[0x20]);
    r6 = DYMsg(arg0[0x28], @selector(addSubview:), r1);
    *(arg0[0x58][0x8] + 0x18) = (arg0[0x58][0x8][0x18] + 22);
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((arg0[0x58][0x8][0x18] + 22), arg0[0x58][0x8][0x18], d2, 38));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), arg0[0x30]);
    r9 = DYMsg(r7, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 12);
    r11 = DYMsg(arg0[0x28], @selector(addSubview:), r7);
    r12 = DYMsg(arg2, @selector(count));
    r13 = DYMsg(arg2, @selector(count));
    if (0 >= r13) goto label_0x492290;
    r14 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(((arg0[0x68] + -6) / arg0[0x68]), 3, d2, 32));
    r16 = DYMsg(r14, @selector(setTag:), 0);
    r17 = DYMsg(r14, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 9.5);
    if (arg3 != 0) goto label_0x4921d8;
    goto label_0x4921f0;
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(r14, @selector(setBackgroundColor:), r19);
    if (arg3 == 0) goto label_0x492210;

label_0x492210: ;
    r21 = DYMsg(arg2, @selector(objectAtIndexedSubscript:), v2);
    r22 = DYMsg(r14, @selector(setTitle:forState:), r21, 0);
    r23 = DYMsg(r14, @selector(setTitleColor:forState:), (*(arg0 + 0x48)), 0);
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), (*(arg0 + 0x48)), 0);
    r25 = DYMsg(r14, @selector(titleLabel));
    r26 = DYMsg(r25, @selector(setFont:), r24);
    r27 = DYMsg(r14, @selector(addTarget:action:forControlEvents:), arg0[0x50], v4, 64);
    r28 = DYMsg(r7, @selector(addSubview:), r14);
    goto label_0x492168;

label_0x492290: ;
    *(arg0[0x58][0x8] + 0x18) = (arg0[0x58][0x8][0x18] + 48);
    return arg1;

label_0x492168: ;
label_0x4921d8: ;
label_0x4921f0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiquidToolboxSheetVC

@implementation DILiquidToolboxSheetVC

// [0x48e5a0..0x48e5dc] // Keys: DYInsToolboxMaterialMode
- (NSInteger)materialMode {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsToolboxMaterialMode");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x48e5dc..0x48e618] // Keys: DYInsToolboxAppearanceMode
- (NSInteger)appearanceMode {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsToolboxAppearanceMode");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x48e618..0x48e660] // Keys: DYInsToolboxLayoutCols
- (NSInteger)layoutCols {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsToolboxLayoutCols");
    return (((r2 - 1) < 3) ? r2 : 2);
}

// [0x48e660..0x48e694]
- (BOOL)resolvedDarkMode {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(self, @selector(appearanceMode));
    if (r1 == 1) goto label_0x48e680;
    if (r1 != 2) goto label_0x48e688;

label_0x48e680: ;
    return v0;

label_0x48e688: ;
    return hook_or_fn_0x457224(0);
}

// [0x48e694..0x48e920]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x8;
    DYVal v2, v3, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiquidToolboxSheetVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = hook_or_fn_0x3cc308(r2, @selector(viewDidLoad), r2);
    if (r5) goto label_0x48e710;
    r6 = DYMsg(self, @selector(setBoundAweme:), (*DYVal(0x890eb8)));
    if (r5) goto label_0x48e720;
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r9;
    r10 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r12 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r14 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissSheet));
    r15 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r14);
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(addSubview:), self->_dimView);
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectGetWidth, r19, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r21 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r21) goto label_0x48e800;
    r22 = DYMsg(r21, @selector(safeAreaInsets));
    goto label_0x48e804;

label_0x48e800: ;

label_0x48e804: ;
    r23 = DYMsg(self, @selector(setSafeBot:), v2);
    r24 = DYMsg(self, @selector(setCardWidth:), v2);
    r25 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    self->_sheetGlass = r25;
    r26 = DYMsg(self->_sheetGlass, @selector(setClipsToBounds:), 1);
    r27 = DYMsg(self->_sheetGlass, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 32);
    r29 = DYMsg(self->_sheetGlass, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), self->_sheetGlass);
    r33 = DYMsg(self, @selector(rebuildAllVisuals));
    r34 = DYCallSDK(CGRectGetHeight, r33, self->_sheetGlass);
    r35 = DYCallSDK(CGRectOffset, r34, self->_sheetGlass);
    r36 = DYMsg(self->_sheetGlass, @selector(setFrame:), CGRectMake(32, 40, d2, d3));
    r37 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x48e710: ;
label_0x48e720: ;
    return;
}

// [0x48e920..0x49132c] // Keys: DYInsAutoPlayNext, DYInsToolboxIconHalo, DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)rebuildAllVisuals {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r186, r187, r188, r189, r190, r191, r192, r193;
    DYVal r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209;
    DYVal r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225;
    DYVal r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241;
    DYVal r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256, r257;
    DYVal r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272, r273;
    DYVal r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288, r289;
    DYVal r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304, r305;
    DYVal r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320, r321;
    DYVal r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336, r337;
    DYVal r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352, r353;
    DYVal r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368, r369;
    DYVal r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384, r385;
    DYVal r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400, r401;
    DYVal r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416, r417;
    DYVal r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432, r433;
    DYVal r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448, r449;
    DYVal r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464, r465;
    DYVal r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, tmp185;
    DYVal local_0x1a0, local_0x1e8, local_0x228, local_0x260, local_0x2a0, local_0x2e0, local_0x320, local_0x360, local_0x3a8, local_0x418, local_0x438, local_0x460;
    DYVal local_0x4a0, local_0x4b8, local_0x538, local_0x5b8, local_0x638, local_0x6b8, local_0x738, local_0x750;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d5 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(sheetGlass));
    r2 = DYMsg(r1, @selector(contentView));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(copy));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x460, &local_0x750, 16);
    if (!r5) goto label_0x48e9e4;

label_0x48e9a8: ;

label_0x48e9ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x48e9bc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x48e9bc: ;
    r7 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r5) goto label_0x48e9ac;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x460, &local_0x750, 16);
    if (r8) goto label_0x48e9a8;
    r9 = DYMsg(self, @selector(materialMode));
    r10 = DYMsg(self, @selector(layoutCols));
    r11 = DYMsg(self, @selector(resolvedDarkMode));
    r12 = DYMsg(self, @selector(cardWidth));
    r13 = DYMsg(self, @selector(view));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, &local_0x460, &local_0x750);
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYCallSDK(CGRectGetHeight, r17, &local_0x460, &local_0x750);
    if (!(r11 & 1)) goto label_0x48eb70;
    r19 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x460, &local_0x750);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x460, &local_0x750);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x460, &local_0x750, 16, v5);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x460, &local_0x750, 16, v5);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x460, &local_0x750);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x460, &local_0x750, 16, v5);
    goto label_0x48ec70;

label_0x48eb70: ;
    r27 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r36 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r37 = DYMsg(r36, @selector(objectForKey:), @"DYInsToolboxIconHalo");
    if (!r37) goto label_0x48ecec;
    r38 = DYMsg(r36, @selector(boolForKey:), @"DYInsToolboxIconHalo");
    goto label_0x48ecf0;

label_0x48ecec: ;
    r39 = DYMsg(self, @selector(inConfigMode));
    if (!r39) goto label_0x48eefc;
    r40 = DYMsg(self, @selector(safeBot));
    r41 = DYMsg(self, @selector(setRestingFrame:), v2);
    r42 = DYMsg(self, @selector(restingFrame));
    r43 = DYMsg(self, @selector(sheetGlass));
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake(1.5915e-314, ((d10 - d8) - 1.5915e-314), 580, 0.5));
    r45 = DYMsg(self, @selector(sheetGlass));
    r46 = hook_or_fn_0x45f328(r45);
    r47 = DYMsg(self, @selector(sheetGlass));
    r48 = DYMsg(r47, @selector(setEffect:), 0);
    r49 = DYMsg(self, @selector(sheetGlass));
    r50 = DYMsg(r49, @selector(setBackgroundColor:), r30);
    r51 = DYMsg(self, @selector(sheetGlass));
    r52 = DYMsg(r51, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderWidth:), 1.5915e-314);
    r54 = DYMsg(r32, @selector(CGColor));
    r55 = DYMsg(self, @selector(sheetGlass));
    r56 = DYMsg(r55, @selector(layer));
    r57 = DYMsg(r56, @selector(setBorderColor:), r54);
    r58 = DYMsg(self, @selector(sheetGlass));
    r59 = DYMsg(r58, @selector(contentView));
    r60 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((((d10 - d8) - 1.5915e-314) + -38) * 0.5), 9, 38, 4));
    r61 = DYMsg(r60, @selector(layer));
    r62 = DYMsg(r61, @selector(setCornerRadius:), 2);
    if (!r11) goto label_0x48f484;
    r63 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r54, v3);
    goto label_0x48f49c;

label_0x48eefc: ;
    r64 = hook_or_fn_0x491d74();
    r65 = hook_or_fn_0x491cfc(r64);
    r66 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r67 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x6b8, 16);
    if (!r67) goto label_0x48efc4;

label_0x48ef70: ;

label_0x48ef74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x48ef84;
    r68 = DYCallSDK(objc_enumerationMutation, @[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */]);

label_0x48ef84: ;
    r69 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r70 = DYMsg(r66, @selector(setObject:forKeyedSubscript:), v8[0], r69);
    if ((0 + 1) < r67) goto label_0x48ef74;
    r71 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0x6b8, 16);
    if (r71) goto label_0x48ef70;

label_0x48efc4: ;
    r72 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r73 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x638, 16);
    if (!r73) goto label_0x48f08c;

label_0x48f004: ;

label_0x48f008: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48f01c;
    r74 = DYCallSDK(objc_enumerationMutation, r64);

label_0x48f01c: ;
    r75 = DYMsg(r66, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r75) goto label_0x48f06c;
    r76 = DYMsg(r65, @selector(containsObject:), v8[0]);
    if ((r76 & 1)) goto label_0x48f06c;
    r77 = DYMsg(r66, @selector(objectForKeyedSubscript:), v8[0]);
    r78 = DYMsg(r72, @selector(addObject:), r77);
    if ((0 + 1) < r73) goto label_0x48f008;
    r79 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0x638, 16);
    if (r79) goto label_0x48f004;
    r80 = DYMsg(r72, @selector(count));
    if (r80) goto label_0x48f144;
    r81 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x5b8, 16);
    if (!r81) goto label_0x48f140;

label_0x48f0c0: ;

label_0x48f0c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48f0d8;
    r82 = DYCallSDK(objc_enumerationMutation, r64);

label_0x48f0d8: ;
    r83 = DYMsg(r66, @selector(objectForKeyedSubscript:), v8[0]);
    if (((r83 == 0) & 1)) goto label_0x48f120;
    r84 = DYMsg(r66, @selector(objectForKeyedSubscript:), v8[0]);
    r85 = DYMsg(r72, @selector(addObject:), r84);
    if ((0 + 1) < r81) goto label_0x48f0c4;
    r86 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x5b8, 16);
    if (r86) goto label_0x48f0c0;

label_0x48f144: ;
    r87 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r88 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x538, 16);
    if (!r88) goto label_0x48f200;

label_0x48f180: ;

label_0x48f184: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48f198;
    r89 = DYCallSDK(objc_enumerationMutation, r65);

label_0x48f198: ;
    r90 = DYMsg(r66, @selector(objectForKeyedSubscript:), v8[0]);
    if (((r90 == 0) & 1)) goto label_0x48f1e0;
    r91 = DYMsg(r66, @selector(objectForKeyedSubscript:), v8[0]);
    r92 = DYMsg(r87, @selector(addObject:), r91);
    if ((0 + 1) < r88) goto label_0x48f184;
    r93 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x538, 16);
    if (r93) goto label_0x48f180;
    r94 = DYMsg(r87, @selector(count));
    if (r94 > 2) goto label_0x48f298;
    r95 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x4b8, 16);
    if (!r95) goto label_0x48f298;

label_0x48f240: ;

label_0x48f244: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x48f254;
    r96 = DYCallSDK(objc_enumerationMutation, @[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */]);

label_0x48f254: ;
    r97 = DYMsg(r87, @selector(containsObject:), v8[0]);
    if ((r97 & 1)) goto label_0x48f27c;
    r98 = DYMsg(r87, @selector(addObject:), v8[0]);
    r99 = DYMsg(r87, @selector(count));
    if (r99 == 3) goto label_0x48f298;
    if ((0 + 1) < r95) goto label_0x48f244;
    r100 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x4b8, 16);
    if (r100) goto label_0x48f240;

label_0x48f298: ;
    r101 = DYMsg(r72, @selector(count));
    r102 = DYMsg(self, @selector(safeBot));
    r103 = DYMsg(self, @selector(setRestingFrame:), v2);
    r104 = DYMsg(self, @selector(restingFrame));
    r105 = DYMsg(self, @selector(sheetGlass));
    r106 = DYMsg(r105, @selector(setFrame:), CGRectMake((d10 * 0.72), ((d10 - 0.5) - (d10 * 0.72)), 66, 0.5));
    r107 = DYMsg(self, @selector(sheetGlass));
    r108 = DYMsg(r107, @selector(contentView));
    if (r9 != 2) goto label_0x490134;
    r109 = DYMsg(self, @selector(sheetGlass));
    r110 = hook_or_fn_0x45f328(r109);
    r111 = DYMsg(self, @selector(sheetGlass));
    r112 = DYMsg(r111, @selector(setEffect:), 0);
    r113 = DYMsg(self, @selector(sheetGlass));
    r114 = DYMsg(r113, @selector(setBackgroundColor:), r30);
    r115 = DYMsg(self, @selector(sheetGlass));
    r116 = DYMsg(r115, @selector(layer));
    r117 = DYMsg(r116, @selector(setBorderWidth:), 0.7);
    r118 = DYMsg(r32, @selector(CGColor));
    r119 = DYMsg(self, @selector(sheetGlass));
    r120 = DYMsg(r119, @selector(layer));
    r121 = DYMsg(r120, @selector(setBorderColor:), r118);
    goto label_0x4901b0;

label_0x48f484: ;
    r122 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x48f49c: ;
    r123 = DYMsg(r65, @selector(setBackgroundColor:), v0);
    r124 = DYMsg(r64, @selector(addSubview:), r65);
    r125 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 25, 3.5, 20));
    r126 = DYMsg(r125, @selector(layer));
    r127 = DYMsg(r126, @selector(setCornerRadius:), 1.75);
    r128 = DYMsg(r125, @selector(setClipsToBounds:), 1);
    r129 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r130 = DYMsg(r125, @selector(bounds));
    r131 = DYMsg(r129, @selector(setFrame:), CGRectMake(1.75, 25, 3.5, 20));
    r132 = DYMsg(r35, @selector(CGColor));
    r133 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r134 = DYMsg(r133, @selector(CGColor));
    r135 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r136 = DYMsg(r135, @selector(CGColor));
    r137 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x738, 3);
    r138 = DYMsg(r129, @selector(setColors:), r137);
    r139 = DYMsg(r129, @selector(setStartPoint:), r137);
    r140 = DYMsg(r129, @selector(setEndPoint:), r137);
    r141 = DYMsg(r125, @selector(layer));
    r142 = DYMsg(r141, @selector(addSublayer:), r129);
    r143 = DYMsg(r64, @selector(addSubview:), r125);
    r144 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(28, 22, (1 + -118), 26));
    r145 = DYMsg(r144, @selector(setText:), @"工具箱外观与自选");
    r146 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"工具箱外观与自选", 3);
    r147 = DYMsg(r144, @selector(setFont:), r146);
    r148 = DYMsg(r144, @selector(setTextColor:), r27);
    r149 = DYMsg(r148, @selector(addSubview:), r27);
    r150 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r151 = DYMsg(r150, @selector(setFrame:), CGRectMake((DYVal(UIFontWeightHeavy) + -76), 20, 58, 30));
    r152 = DYMsg(r150, @selector(layer));
    r153 = DYMsg(r152, @selector(setCornerRadius:), 15);
    r154 = DYMsg(r150, @selector(setBackgroundColor:), r33);
    r155 = DYMsg(r150, @selector(setTitle:forState:), @"完成", 0);
    r156 = DYMsg(r150, @selector(setTitleColor:forState:), r34, 0);
    r157 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r34, 0);
    r158 = DYMsg(r150, @selector(titleLabel));
    r159 = DYMsg(r158, @selector(setFont:), r157);
    r160 = DYMsg(r150, @selector(addTarget:action:forControlEvents:), self, @selector(toggleConfigMode), 64);
    r161 = DYMsg(r64, @selector(addSubview:), r150);
    r162 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 58, 58, (d8 + -58)));
    r163 = DYMsg(r162, @selector(setShowsVerticalScrollIndicator:), 0);
    r164 = DYMsg(r64, @selector(addSubview:), r162);
    (DYVal(&local_0x3a8[0x10]))(&local_0x3a8, @"主区排版列数", @[@"单列列表", @"双列网格", @"三列宫格"], (r10 - 1));
    return;
    r165 = (DYVal(&local_0x3a8[0x10]))(&local_0x3a8, @"面板材质", @[@"清透液态", @"标准液态", @"Ins 纯色"], r9);
    r166 = DYMsg(self, @selector(appearanceMode));
    (DYVal(&local_0x3a8[0x10]))(&local_0x3a8, @"外观深浅", @[@"跟随系统", @"深色模式", @"浅色模式"], r166);
    return;
    (DYVal(&local_0x3a8[0x10]))(&local_0x3a8, @"功能图标光圈", @[@"显示 Ins 光圈", @"纯黑白无环"], r166);
    return;
    r167 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r168 = DYMsg(r167, @selector(setFrame:), CGRectMake(18, &local_0x418[0x18], 58, 44));
    r169 = DYMsg(r167, @selector(setBackgroundColor:), r31);
    r170 = DYMsg(r167, @selector(layer));
    r171 = DYMsg(r170, @selector(setCornerRadius:), 13);
    r172 = DYMsg(r167, @selector(layer));
    r173 = DYMsg(r172, @selector(setBorderWidth:), 0.8);
    r174 = DYMsg(r32, @selector(CGColor));
    r175 = DYMsg(r167, @selector(layer));
    r176 = DYMsg(r175, @selector(setBorderColor:), r174);
    r177 = DYMsg(r167, @selector(setContentHorizontalAlignment:), 1);
    r178 = DYMsg(r167, @selector(setContentEdgeInsets:), 1);
    r179 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r180 = DYMsg(r179, @selector(stringForKey:), @"DYInsWorkDataAPIKey");
    r181 = DYMsg(r180, @selector(length));
    if (r181) goto label_0x48fa14;
    r182 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r183 = DYMsg(r182, @selector(stringForKey:), @"DYInsWorkDataAPIURL");
    r184 = DYMsg(r183, @selector(length));
    tmp185 = ((r184 == 0) ? DYVal(@"  配置作品数据 API Key（user.tikhub.io）" ) : DYVal(@"  作品数据 TikHub / 第三方 Key（已配置）"));
    r186 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, r166);
    r187 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"key.fill", r186);
    r188 = DYMsg(r187, @selector(imageWithRenderingMode:), 2);
    r189 = DYMsg(r167, @selector(setImage:forState:), r188, 0);
    r190 = DYMsg(r167, @selector(setTintColor:), r27);
    r191 = DYMsg(r167, @selector(setTitle:forState:), tmp185, 0);
    r192 = DYMsg(r167, @selector(setTitleColor:forState:), r27, 0);
    r193 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r27, 0);
    r194 = DYMsg(r167, @selector(titleLabel));
    r195 = DYMsg(r194, @selector(setFont:), r193);
    r196 = DYMsg(r167, @selector(addTarget:action:forControlEvents:), self, @selector(presentWorkDataAPIPrompt), 64);
    r197 = DYMsg(r162, @selector(addSubview:), r167);
    *(&local_0x418 + 0x18) = (&local_0x418[0x18] + 54);
    r198 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, &local_0x418[0x18], (0.0 + -80), 18));
    r199 = DYMsg(r198, @selector(setText:), @"主网格自选功能（点击开关）");
    r200 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"主网格自选功能（点击开关）", @selector(presentWorkDataAPIPrompt));
    r201 = DYMsg(r198, @selector(setFont:), r200);
    r202 = DYMsg(r198, @selector(setTextColor:), r28);
    r203 = DYMsg(r162, @selector(addSubview:), r198);
    r204 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r205 = DYMsg(r204, @selector(setFrame:), CGRectMake(((&local_0x418[0x18] + -18) + -64), (&local_0x418[0x18] + -3), 64, 24));
    r206 = DYMsg(r204, @selector(setTitle:forState:), @"恢复默认", 0);
    r207 = DYMsg(r204, @selector(setTitleColor:forState:), r28, 0);
    r208 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r28, 0);
    r209 = DYMsg(r204, @selector(titleLabel));
    r210 = DYMsg(r209, @selector(setFont:), r208);
    r211 = DYMsg(r204, @selector(addTarget:action:forControlEvents:), self, @selector(handleResetSelectedItems), 64);
    r212 = DYMsg(r162, @selector(addSubview:), r204);
    *(&local_0x418 + 0x18) = (&local_0x418[0x18] + 24);
    r213 = hook_or_fn_0x491d74(r212, @"功能图标光圈", r204, @selector(handleResetSelectedItems));
    r214 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(count));
    if (0 >= r214) goto label_0x48fe38;
    r215 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(objectAtIndexedSubscript:), 0);
    r216 = DYMsg(r215, @selector(objectForKeyedSubscript:), @"id");
    r217 = DYMsg(r213, @selector(containsObject:), r216);
    r218 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r219 = DYMsg(r218, @selector(setFrame:), CGRectMake(8, &local_0x418[0x18], 64, 24));
    r220 = DYMsg(r218, @selector(layer));
    r221 = DYMsg(r220, @selector(setCornerRadius:), 11);
    r222 = DYMsg(r218, @selector(setBackgroundColor:), ((r217 != 0) ? DYVal(r33 ) : DYVal(r31)));
    r223 = DYMsg(r218, @selector(layer));
    r224 = DYMsg(r223, @selector(setBorderWidth:), 11);
    r225 = DYMsg(r32, @selector(CGColor));
    r226 = DYMsg(r218, @selector(layer));
    r227 = DYMsg(r226, @selector(setBorderColor:), r225);
    r228 = DYMsg(r215, @selector(objectForKeyedSubscript:), @"t");
    r229 = DYMsg(r218, @selector(setTitle:forState:), r228, 0);
    r230 = DYMsg(r218, @selector(setTitleColor:forState:), ((r217 != 0) ? DYVal(r34 ) : DYVal(r27)), 0);
    r231 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r217 != 0) ? DYVal(r34 ) : DYVal(r27)), 0);
    r232 = DYMsg(r218, @selector(titleLabel));
    r233 = DYMsg(r232, @selector(setFont:), r231);
    r234 = DYMsg(r215, @selector(objectForKeyedSubscript:), @"id");
    r235 = DYCallSDK(objc_setAssociatedObject, r218, "toggleActID", r234, 3);
    r236 = DYMsg(r218, @selector(addTarget:action:forControlEvents:), self, @selector(handleToggleCatalogChip:), 64);
    r237 = DYMsg(r162, @selector(addSubview:), r218);
    goto label_0x48fc90;

label_0x48fe38: ;
    r238 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(count));
    *(&local_0x418 + 0x18) = (14 + &local_0x418[0x18]);
    r239 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, &local_0x418[0x18], d2, 18));
    r240 = DYMsg(r239, @selector(setText:), @"底部三联快捷胶囊自选（固定显示 3 项）");
    r241 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"底部三联快捷胶囊自选（固定显示 3 项）", v3);
    r242 = DYMsg(r239, @selector(setFont:), r241);
    r243 = DYMsg(r239, @selector(setTextColor:), r28);
    r244 = DYMsg(r162, @selector(addSubview:), r239);
    *(&local_0x418 + 0x18) = (&local_0x418[0x18] + 24);
    r245 = hook_or_fn_0x491cfc(r244, r239);
    r246 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(count));
    if (0 >= r246) goto label_0x4900b4;
    r247 = DYMsg(@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */], @selector(objectAtIndexedSubscript:), 0);
    r248 = DYMsg(r247, @selector(objectForKeyedSubscript:), @"id");
    r249 = DYMsg(r245, @selector(containsObject:), r248);
    r250 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r251 = DYMsg(r250, @selector(setFrame:), CGRectMake((&local_0x418[0x18] + 24), &local_0x418[0x18], d2, 18));
    r252 = DYMsg(r250, @selector(layer));
    r253 = DYMsg(r252, @selector(setCornerRadius:), 11);
    r254 = DYMsg(r250, @selector(setBackgroundColor:), ((r249 != 0) ? DYVal(r33 ) : DYVal(r31)));
    r255 = DYMsg(r250, @selector(layer));
    r256 = DYMsg(r255, @selector(setBorderWidth:), 11);
    r257 = DYMsg(r32, @selector(CGColor));
    r258 = DYMsg(r250, @selector(layer));
    r259 = DYMsg(r258, @selector(setBorderColor:), r257);
    r260 = DYMsg(r247, @selector(objectForKeyedSubscript:), @"t");
    r261 = DYMsg(r250, @selector(setTitle:forState:), r260, 0);
    r262 = DYMsg(r250, @selector(setTitleColor:forState:), ((r249 != 0) ? DYVal(r34 ) : DYVal(r27)), 0);
    r263 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r249 != 0) ? DYVal(r34 ) : DYVal(r27)), 0);
    r264 = DYMsg(r250, @selector(titleLabel));
    r265 = DYMsg(r264, @selector(setFont:), r263);
    r266 = DYMsg(r247, @selector(objectForKeyedSubscript:), @"id");
    r267 = DYCallSDK(objc_setAssociatedObject, r250, "toggleFooterID", r266, 3);
    r268 = DYMsg(r250, @selector(addTarget:action:forControlEvents:), self, @selector(handleToggleFooterChip:), 64);
    r269 = DYMsg(r162, @selector(addSubview:), r250);
    goto label_0x48ff0c;

label_0x4900b4: ;
    *(&local_0x418 + 0x18) = (18 + &local_0x418[0x18]);
    r270 = DYMsg(r162, @selector(setContentSize:), v2);
    r271 = __Block_object_dispose(&local_0x418, 8);
    goto label_0x491270;
    r272 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r273 = DYMsg(self, @selector(sheetGlass));
    r274 = DYMsg(r273, @selector(setBackgroundColor:), r272);
    r275 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x228, r272);
    r276 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((((18 + &local_0x418[0x18]) + -38) * 0.5), 9, 38, 4));
    r277 = DYMsg(r276, @selector(layer));
    r278 = DYMsg(r277, @selector(setCornerRadius:), 2);
    if (!r204) goto label_0x490218;
    r279 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r272, v3);
    goto label_0x490230;

label_0x490218: ;
    r280 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x490230: ;
    r281 = DYMsg(r276, @selector(setBackgroundColor:), v0);
    r282 = DYMsg(r150, @selector(addSubview:), r276);
    r283 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleDrag:));
    r284 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 32));
    r285 = DYMsg(r284, @selector(addGestureRecognizer:), self);
    r286 = DYMsg(r150, @selector(addSubview:), r284);
    r287 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 25, 3.5, 20));
    r288 = DYMsg(r287, @selector(layer));
    r289 = DYMsg(r288, @selector(setCornerRadius:), 1.75);
    r290 = DYMsg(r287, @selector(setClipsToBounds:), 1);
    r291 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r292 = DYMsg(r287, @selector(bounds));
    r293 = DYMsg(r291, @selector(setFrame:), CGRectMake(1.75, 25, 3.5, 20));
    r294 = DYMsg(r35, @selector(CGColor));
    r295 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleDrag:), v4, v5);
    r296 = DYMsg(r295, @selector(CGColor));
    r297 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleDrag:), v4, v5);
    r298 = DYMsg(r297, @selector(CGColor));
    r299 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x4a0, 3);
    r300 = DYMsg(r291, @selector(setColors:), r299);
    r301 = DYMsg(r291, @selector(setStartPoint:), r299);
    r302 = DYMsg(r291, @selector(setEndPoint:), r299);
    r303 = DYMsg(r287, @selector(layer));
    r304 = DYMsg(r303, @selector(addSublayer:), r291);
    r305 = DYMsg(r150, @selector(addSubview:), r287);
    r306 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(28, 22, (1 + -124), 26));
    r307 = DYMsg(r306, @selector(setText:), @"DYins 工具箱");
    r308 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"DYins 工具箱", 3);
    r309 = DYMsg(r306, @selector(setFont:), r308);
    r310 = DYMsg(r306, @selector(setTextColor:), r27);
    r311 = DYMsg(r150, @selector(addSubview:), r306);
    r312 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r313 = DYMsg(r312, @selector(setFrame:), CGRectMake((DYVal(UIFontWeightHeavy) + -88), 20, 32, 26));
    r314 = DYMsg(r312, @selector(layer));
    r315 = DYMsg(r314, @selector(setCornerRadius:), 16);
    r316 = DYMsg(r312, @selector(setBackgroundColor:), r29);
    r317 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 3);
    r318 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"slider.horizontal.3", r317);
    r319 = DYMsg(r312, @selector(setImage:forState:), r318, 0);
    r320 = DYMsg(r312, @selector(setTintColor:), r27);
    r321 = (DYVal(&local_0x438[0x10]))(&local_0x438, r312, r27, 0);
    r322 = DYMsg(r312, @selector(addTarget:action:forControlEvents:), self, @selector(toggleConfigMode), 64);
    r323 = DYMsg(r150, @selector(addSubview:), r312);
    r324 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r325 = DYMsg(r324, @selector(setFrame:), CGRectMake((16 + -48), 20, 32, 26));
    r326 = DYMsg(r324, @selector(layer));
    r327 = DYMsg(r326, @selector(setCornerRadius:), 16);
    r328 = DYMsg(r324, @selector(setBackgroundColor:), r29);
    r329 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, @selector(toggleConfigMode));
    r330 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"xmark", r329);
    r331 = DYMsg(r324, @selector(setImage:forState:), r330, 0);
    r332 = DYMsg(r324, @selector(setTintColor:), r27);
    r333 = DYMsg(r324, @selector(addTarget:action:forControlEvents:), self, @selector(dismissSheet), 64);
    r334 = DYMsg(r150, @selector(addSubview:), r324);
    r335 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 60, 32, 26));
    r336 = DYMsg(r335, @selector(setShowsVerticalScrollIndicator:), 0);
    r337 = DYMsg(r335, @selector(setAlwaysBounceVertical:), (d8 > ((20 + -60) + -66)));
    r338 = DYMsg(r335, @selector(setContentSize:), (d8 > ((20 + -60) + -66)));
    r339 = DYMsg(r150, @selector(addSubview:), r335);
    if (!(r204 & 1)) goto label_0x4906a8;
    r340 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r335, @selector(dismissSheet));
    goto label_0x4906c4;

label_0x4906a8: ;
    r341 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x4906c4: ;
    r342 = DYMsg(r129, @selector(count));
    if (0 >= r342) goto label_0x490de8;
    r343 = DYMsg(r129, @selector(objectAtIndexedSubscript:), 0);
    r344 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r345 = DYMsg(r344, @selector(setFrame:), CGRectMake(55, ((d5 + 10) * 16), 16, ((d10 + 12) + 11)));
    r346 = DYMsg(r344, @selector(layer));
    r347 = DYMsg(r346, @selector(setCornerRadius:), 55);
    r348 = DYMsg(r344, @selector(layer));
    r349 = DYMsg(r348, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r350 = DYMsg(r344, @selector(setClipsToBounds:), 1);
    r351 = DYMsg(r335, @selector(addSubview:), r344);
    if (!(r245 == 2)) goto label_0x490918;
    r352 = DYMsg(r344, @selector(setBackgroundColor:), r31);
    r353 = DYMsg(r344, @selector(layer));
    r354 = DYMsg(r353, @selector(setBorderWidth:), 0.65);
    r355 = DYMsg(r32, @selector(CGColor));
    r356 = DYMsg(r344, @selector(layer));
    r357 = DYMsg(r356, @selector(setBorderColor:), r355);
    goto label_0x490968;
    r358 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x1e8, r355);

label_0x490968: ;
    if (!(r167 == 3)) goto label_0x490b18;
    r359 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 11, d2, d3));
    r360 = DYMsg(r359, @selector(layer));
    r361 = DYMsg(r360, @selector(setCornerRadius:), 19);
    r362 = DYMsg(r359, @selector(setBackgroundColor:), r341);
    r363 = DYMsg(r359, @selector(setUserInteractionEnabled:), 0);
    r364 = (DYVal(&local_0x438[0x10]))(&local_0x438, r359, 0);
    r365 = DYMsg(r344, @selector(contentView));
    r366 = DYMsg(r365, @selector(addSubview:), r359);
    r367 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9, 9, 20, 20));
    r368 = DYMsg(r367, @selector(setContentMode:), 1);
    r369 = DYMsg(r343, @selector(objectForKeyedSubscript:), @"i");
    r370 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r371 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r369, r370);
    r372 = DYMsg(r371, @selector(imageWithRenderingMode:), 2);
    r373 = DYMsg(r367, @selector(setImage:), r372);
    r374 = DYMsg(r367, @selector(setTintColor:), r27);
    r375 = DYMsg(r359, @selector(addSubview:), r367);
    r376 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 9, 20, 20));
    r377 = DYMsg(r343, @selector(objectForKeyedSubscript:), @"t");
    r378 = DYMsg(r376, @selector(setText:), r377);
    r379 = DYMsg(r376, @selector(setTextAlignment:), 1);
    r380 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, r370);
    r381 = DYMsg(r376, @selector(setFont:), r380);
    r382 = DYMsg(r376, @selector(setTextColor:), r27);
    r383 = DYMsg(r376, @selector(setUserInteractionEnabled:), 0);
    r384 = DYMsg(r344, @selector(contentView));
    r385 = DYMsg(r384, @selector(addSubview:), r376);
    goto label_0x490d48;

label_0x490b18: ;
    r386 = DYMsg(v0, @selector(initWithFrame:), CGRectMake(12, d1, d2, d3));
    r387 = DYMsg(r386, @selector(layer));
    r388 = DYMsg(r387, @selector(setCornerRadius:), 12);
    r389 = DYMsg(r386, @selector(setBackgroundColor:), r341);
    r390 = DYMsg(r386, @selector(setUserInteractionEnabled:), 0);
    r391 = (DYVal(&local_0x438[0x10]))(&local_0x438, r386, 0);
    r392 = DYMsg(r344, @selector(contentView));
    r393 = DYMsg(r392, @selector(addSubview:), r386);
    r394 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9, 9, d2, d3));
    r395 = DYMsg(r394, @selector(setContentMode:), 1);
    r396 = DYMsg(r343, @selector(objectForKeyedSubscript:), @"i");
    r397 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r398 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r396, r397);
    r399 = DYMsg(r398, @selector(imageWithRenderingMode:), 2);
    r400 = DYMsg(r394, @selector(setImage:), r399);
    r401 = DYMsg(r394, @selector(setTintColor:), r27);
    r402 = DYMsg(r386, @selector(addSubview:), r394);
    r403 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9, 9, d2, 22));
    r404 = DYMsg(r343, @selector(objectForKeyedSubscript:), @"t");
    r405 = DYMsg(r403, @selector(setText:), r404);
    r406 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r404, r397);
    r407 = DYMsg(r403, @selector(setFont:), r406);
    r408 = DYMsg(r403, @selector(setTextColor:), r27);
    r409 = DYMsg(r403, @selector(setUserInteractionEnabled:), 0);
    r410 = DYMsg(r344, @selector(contentView));
    r411 = DYMsg(r410, @selector(addSubview:), r403);
    if (!(r167 == 1)) goto label_0x490d4c;
    r412 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9, 20, 12, 14));
    r413 = DYMsg(r412, @selector(setContentMode:), 1);
    r414 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, r397);
    r415 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.right", r414);
    r416 = DYMsg(r412, @selector(setImage:), r415);
    r417 = DYMsg(r412, @selector(setTintColor:), r28);
    r418 = DYMsg(r412, @selector(setUserInteractionEnabled:), 0);
    r419 = DYMsg(r344, @selector(contentView));
    r420 = DYMsg(r419, @selector(addSubview:), r412);
    r421 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r422 = DYMsg(r344, @selector(bounds));
    r423 = DYMsg(r421, @selector(setFrame:), CGRectMake(12, 20, 12, 14));
    r424 = DYMsg(r343, @selector(objectForKeyedSubscript:), @"id");
    r425 = DYCallSDK(objc_setAssociatedObject, r421, "actID", r424, 3);
    r426 = DYMsg(r421, @selector(addTarget:action:forControlEvents:), self, @selector(handleActionBtn:), 64);
    r427 = DYMsg(r344, @selector(contentView));
    r428 = DYMsg(r427, @selector(addSubview:), r421);
    goto label_0x490804;
    r429 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, ((12 + 20) + 2), (12 + -40), 0.5));
    if (!(r204 & 1)) goto label_0x490e48;
    r430 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r421, @selector(handleActionBtn:));
    goto label_0x490e60;

label_0x490e48: ;
    r431 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x490e60: ;
    r432 = DYMsg(r429, @selector(setBackgroundColor:), v0);
    r433 = DYMsg(r150, @selector(addSubview:), r429);
    r434 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r435 = DYMsg(r434, @selector(boolForKey:), @"DYInsAutoPlayNext");
    r436 = DYMsg(r144, @selector(count));
    if (0 >= ((r436 < 3) ? DYVal(r436 ) : DYVal(3))) goto label_0x491248;
    r437 = DYMsg(r144, @selector(objectAtIndexedSubscript:), 0);
    r438 = DYMsg(r437, @selector(objectForKeyedSubscript:), @"id");
    r439 = DYMsg(r438, @selector(isEqualToString:), @"auto_play");
    if (!(r435 & 1)) goto label_0x490f58;
    goto label_0x490f70;

label_0x490f58: ;
    r440 = DYMsg(r438, @selector(isEqualToString:), @"clean_screen");

label_0x490f70: ;
    r441 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r442 = DYMsg(r441, @selector(setFrame:), CGRectMake(d0, d1, d2, 42));
    r443 = DYMsg(r441, @selector(layer));
    r444 = DYMsg(r443, @selector(setCornerRadius:), 21);
    r445 = DYMsg(r441, @selector(setClipsToBounds:), 1);
    r446 = DYMsg(r150, @selector(addSubview:), r441);
    if (!(r245 == 2)) goto label_0x49103c;
    r447 = DYMsg(r441, @selector(setBackgroundColor:), ((1 != 0) ? DYVal(r33 ) : DYVal(r31)));
    r448 = DYMsg(r441, @selector(layer));
    r449 = DYMsg(r448, @selector(setBorderWidth:), 0.0);
    r450 = DYMsg(r32, @selector(CGColor));
    r451 = DYMsg(r441, @selector(layer));
    r452 = DYMsg(r451, @selector(setBorderColor:), r450);
    goto label_0x4910a8;
    r453 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x1a0, r450);

label_0x4910a8: ;
    r454 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r455 = DYMsg(r441, @selector(bounds));
    r456 = DYMsg(r454, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r457 = DYMsg(r437, @selector(objectForKeyedSubscript:), @"i");
    r458 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r459 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r457, r458);
    r460 = DYMsg(r459, @selector(imageWithRenderingMode:), 2);
    r461 = DYMsg(r454, @selector(setImage:forState:), r460, 0);
    r462 = DYMsg(r437, @selector(objectForKeyedSubscript:), @"t");
    r463 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" %@");
    r464 = DYMsg(r454, @selector(setTitle:forState:), r463, 0);
    r465 = DYMsg(r454, @selector(setTintColor:), r27);
    r466 = DYMsg(r454, @selector(setTitleColor:forState:), r27, 0);
    r467 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r27, 0);
    r468 = DYMsg(r454, @selector(titleLabel));
    r469 = DYMsg(r468, @selector(setFont:), r467);
    r470 = DYMsg(r454, @selector(titleLabel));
    r471 = DYMsg(r470, @selector(setLineBreakMode:), 4);
    r472 = DYCallSDK(objc_setAssociatedObject, r454, "actID", r438, 3);
    r473 = DYMsg(r454, @selector(addTarget:action:forControlEvents:), self, @selector(handleActionBtn:), 64);
    r474 = DYMsg(r441, @selector(contentView));
    r475 = DYMsg(r474, @selector(addSubview:), r454);
    goto label_0x490ef0;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4912cc;
    return;

label_0x4912cc: ;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;
    goto label_0x491314;

label_0x491314: ;
    r476 = __Block_object_dispose(&local_0x418, 8);
    goto label_0x491328;
    r477 = __Unwind_Resume(r476, 8);

label_0x48e9e4: ;
label_0x48ec70: ;
label_0x48ecf0: ;
label_0x48f06c: ;
label_0x48f08c: ;
label_0x48f120: ;
label_0x48f140: ;
label_0x48f1e0: ;
label_0x48f200: ;
label_0x48f27c: ;
label_0x48fa14: ;
label_0x48fc90: ;
label_0x48ff0c: ;
label_0x490134: ;
label_0x4901b0: ;
label_0x490804: ;
label_0x490918: ;
label_0x490d48: ;
label_0x490d4c: ;
label_0x490de8: ;
label_0x490ef0: ;
label_0x49103c: ;
label_0x491248: ;
label_0x491270: ;
label_0x491328: ;
    return;
}

// [0x49132c..0x49136c]
- (void)toggleConfigMode {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(inConfigMode));
    r4 = DYMsg(self, @selector(setInConfigMode:), 0);
    DYMsg(self, @selector(rebuildAllVisuals));
    return;
}

// [0x49136c..0x4913b8] // Keys: DYInsToolboxLayoutCols
- (void)handlePickCols:(id)handlePickCols {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(handlePickCols, @selector(tag));
    r3 = DYMsg(r1, @selector(setInteger:forKey:), (r2 + 1), @"DYInsToolboxLayoutCols");
    DYMsg(self, @selector(rebuildAllVisuals));
    return;
}

// [0x4913b8..0x491404] // Keys: DYInsToolboxMaterialMode
- (void)handlePickMat:(id)handlePickMat {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(handlePickMat, @selector(tag));
    r3 = DYMsg(r1, @selector(setInteger:forKey:), r2, @"DYInsToolboxMaterialMode");
    DYMsg(self, @selector(rebuildAllVisuals));
    return;
}

// [0x491404..0x491450] // Keys: DYInsToolboxAppearanceMode
- (void)handlePickApp:(id)handlePickApp {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(handlePickApp, @selector(tag));
    r3 = DYMsg(r1, @selector(setInteger:forKey:), r2, @"DYInsToolboxAppearanceMode");
    DYMsg(self, @selector(rebuildAllVisuals));
    return;
}

// [0x491450..0x4914a0] // Keys: DYInsToolboxIconHalo
- (void)handlePickIconHalo:(id)handlePickIconHalo {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(handlePickIconHalo, @selector(tag));
    r3 = DYMsg(r1, @selector(setBool:forKey:), (r2 == 0), @"DYInsToolboxIconHalo");
    DYMsg(self, @selector(rebuildAllVisuals));
    return;
}

// [0x4914a0..0x491548] // Keys: DYInsToolboxSelectedIDs
- (void)handleToggleCatalogChip:(id)handleToggleCatalogChip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(objc_getAssociatedObject, handleToggleCatalogChip, "toggleActID", handleToggleCatalogChip);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x49153c;
    r3 = hook_or_fn_0x491d74(r2, "toggleActID", handleToggleCatalogChip);
    r4 = DYMsg(r3, @selector(mutableCopy));
    r5 = DYMsg(r4, @selector(containsObject:), r1);
    if (!r5) goto label_0x491508;
    r6 = DYMsg(r4, @selector(count));
    if (r6 < 2) goto label_0x49150c;
    r7 = DYMsg(r4, @selector(removeObject:), r1);
    goto label_0x49150c;
    r8 = DYMsg(r4, @selector(addObject:), r1);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(setObject:forKey:), r4, @"DYInsToolboxSelectedIDs");
    r11 = DYMsg(self, @selector(rebuildAllVisuals));

label_0x49153c: ;
    return;

label_0x491508: ;
label_0x49150c: ;
    return;
}

// [0x491548..0x4915e8] // Keys: DYInsToolboxFooterIDs
- (void)handleToggleFooterChip:(id)handleToggleFooterChip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(objc_getAssociatedObject, handleToggleFooterChip, "toggleFooterID", handleToggleFooterChip);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4915dc;
    r3 = hook_or_fn_0x491cfc(r2, "toggleFooterID", handleToggleFooterChip);
    r4 = DYMsg(r3, @selector(mutableCopy));
    r5 = DYMsg(r4, @selector(containsObject:), r1);
    if ((r5 & 1)) goto label_0x4915d8;
    r6 = DYMsg(r4, @selector(count));
    if (r6 < 3) goto label_0x4915a8;
    r7 = DYMsg(r4, @selector(removeObjectAtIndex:), 0);
    r8 = DYMsg(r4, @selector(addObject:), r1);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(setObject:forKey:), r4, @"DYInsToolboxFooterIDs");
    r11 = DYMsg(self, @selector(rebuildAllVisuals));

label_0x4915dc: ;
    return;

label_0x4915a8: ;
label_0x4915d8: ;
    return;
}

// [0x4915e8..0x491654] // Keys: DYInsToolboxFooterIDs, DYInsToolboxSelectedIDs
- (void)handleResetSelectedItems {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsToolboxSelectedIDs");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"DYInsToolboxFooterIDs");
    DYMsg(self, @selector(rebuildAllVisuals));
    return;
}

// [0x491654..0x491718]
- (void)presentWorkDataAPIPrompt {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(window));
    r3 = DYMsg(r2, @selector(windowScene));
    if (!r3) goto label_0x4916ac;
    goto label_0x4916d0;
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r5 = DYMsg(r4, @selector(windowScene));
    *&local_0x28 = /* weak */ self;
    r6 = hook_or_fn_0x3aee18(r5, &local_0x0);
    return;

label_0x4916ac: ;
label_0x4916d0: ;
    return;
}

// [0x491718..0x491880]
- (void)handleActionBtn:(id)handleActionBtn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    r1 = DYCallSDK(objc_getAssociatedObject, handleActionBtn, "actID", handleActionBtn);
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(boundAweme));
    if (!r4) goto label_0x491780;
    goto label_0x4917ac;

label_0x491780: ;
    r5 = hook_or_fn_0x3cc308();
    if (!r5) goto label_0x4917a0;
    goto label_0x4917a8;
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(window));
    r8 = DYMsg(r7, @selector(windowScene));
    if (!r8) goto label_0x4917f4;
    goto label_0x491818;
    r9 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r10 = DYMsg(r9, @selector(windowScene));
    r11 = DYMsg(self, @selector(dismissSheet));
    r12 = DYCallSDK(dispatch_time, 0, 0x9896800);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x8);
    return;

label_0x4917a0: ;
label_0x4917a8: ;
label_0x4917ac: ;
label_0x4917f4: ;
label_0x491818: ;
    return;
}

// [0x491880..0x491990]
- (void)handleDrag:(id)handleDrag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v30, v5, v6, v7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(handleDrag, @selector(translationInView:), r1);
    r3 = DYMsg(handleDrag, @selector(state));
    if (r3 != 2) goto label_0x4918f0;
    r4 = DYMsg(self, @selector(restingFrame));
    r5 = DYCallSDK(CGRectOffset, r4, v30, r1);
    r6 = DYMsg(self, @selector(sheetGlass));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    goto label_0x491984;
    r8 = DYMsg(handleDrag, @selector(state));
    if (r8 == 3) goto label_0x491908;
    r9 = DYMsg(handleDrag, @selector(state));
    if (r9 != 4) goto label_0x491984;
    if (d8 > 80) goto label_0x49193c;
    r10 = DYMsg(r6, @selector(view));
    r11 = DYMsg(handleDrag, @selector(velocityInView:), r10);
    if (d8 <= 650) goto label_0x491948;

label_0x49193c: ;
    r12 = DYMsg(r6, @selector(dismissSheet));
    goto label_0x491984;

label_0x491948: ;
    r13 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x4918f0: ;
label_0x491908: ;
label_0x491984: ;
    return;
}

// [0x491990..0x491a28]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(restingFrame));
    r2 = DYMsg(self, @selector(restingFrame));
    r3 = DYCallSDK(CGRectGetHeight, r2);
    r4 = DYCallSDK(CGRectOffset, r3);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x8, __global_block_0x491bac, v5, v6);
    return;
}

// [0x491a28..0x491a34]
- (id)dimView {
    return self->_dimView;
}

// [0x491a34..0x491a60]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x491a60..0x491a6c]
- (id)sheetGlass {
    return self->_sheetGlass;
}

// [0x491a6c..0x491a98]
- (void)setSheetGlass:(id)sheetGlass {
    self->_sheetGlass = sheetGlass;
    return;
}

// [0x491a98..0x491aa4]
- (CGRect)restingFrame {
    return self->_restingFrame;
}

// [0x491aa4..0x491ab0]
- (void)setRestingFrame:(CGRect)restingFrame {
    self->_restingFrame = restingFrame;
    return;
}

// [0x491ab0..0x491abc]
- (id)boundAweme {
    return self->_boundAweme;
}

// [0x491abc..0x491ae8]
- (void)setBoundAweme:(id)boundAweme {
    self->_boundAweme = boundAweme;
    return;
}

// [0x491ae8..0x491af4]
- (double)cardWidth {
    return self->_cardWidth;
}

// [0x491af4..0x491b00]
- (void)setCardWidth:(double)cardWidth {
    self->_cardWidth = cardWidth;
    return;
}

// [0x491b00..0x491b0c]
- (double)safeBot {
    return self->_safeBot;
}

// [0x491b0c..0x491b18]
- (void)setSafeBot:(double)safeBot {
    self->_safeBot = safeBot;
    return;
}

// [0x491b18..0x491b24]
- (BOOL)inConfigMode {
    return self->_inConfigMode;
}

// [0x491b24..0x491b30]
- (void)setInConfigMode:(BOOL)inConfigMode {
    self->_inConfigMode = inConfigMode;
    return;
}


@end
