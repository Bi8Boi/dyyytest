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
    r1 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return r1;
}

// [0x48e474..0x48e48c]
DYVal hook_or_fn_0x48e474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4928d4, arg2, arg3);
}

// [0x48e48c..0x48e4a4]
DYVal hook_or_fn_0x48e48c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x48e4a4, arg2, arg3);
}

// [0x48e4a4..0x48e5a0] // GlobalBlock struct @ 0x74f150 | Refs: DAIVideoExtractor, DILiquidToolboxSheetVC, DIToolboxNoKeyWindow, UIColor
DYVal __global_block_invoke_0x48e4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!g_data_0x88bcf8) goto label_0x48e4cc;
    return arg0;
    r1 = [DAIVideoExtractor activeKeyWindow];
    r2 = [(id)r1 windowScene];
    if (!r2) goto label_0x48e514;
    r3 = [[DIToolboxNoKeyWindow alloc] initWithWindowScene:r2];
    goto label_0x48e530;
    r4 = UIScreen.mainScreen;
    r5 = [(id)r4 bounds];
    r6 = [(id)r3 initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [UIColor clearColor];
    r8 = [(id)r6 setBackgroundColor:r7];
    r9 = [(id)r6 setWindowLevel:r7];
    r10 = [(id)r6 setAllowKeyInput:0];
    r11 = [DILiquidToolboxSheetVC new];
    r12 = [(id)r6 setRootViewController:r11];
    g_data_0x88bcf8 = r6;
    r13 = [(id)r6 setHidden:0];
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
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] sheetGlass];
    r4 = [(id)r3 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r3;
}

// [0x491bac..0x491bf0] // GlobalBlock struct @ 0x74f130
DYVal __global_block_invoke_0x491bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!g_data_0x88bcf8) goto label_0x491be8;
    r1 = [(id)g_data_0x88bcf8 setAllowKeyInput:0];
    r2 = [(id)g_data_0x88bcf8 setHidden:1];
    r3 = [(id)g_data_0x88bcf8 setRootViewController:0];
    g_data_0x88bcf8 = 0;
    return g_data_0x88bcf8;

label_0x491be8: ;
    return v0;
}

// [0x491bf0..0x491c34]
DYVal hook_or_fn_0x491bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] restingFrame];
    r2 = [arg0[0x20] sheetGlass];
    r3 = [(id)r2 setFrame:CGRectMake(d0, d1, d2, d3)];
    return r2;
}

// [0x491c34..0x491cd8]
DYVal hook_or_fn_0x491c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] isEqualToString:@"open_settings"];
    if (!r1) goto label_0x491c60;
    return hook_or_fn_0x48e474(r1, arg1, @"open_settings", arg3);

label_0x491c60: ;
    r2 = [arg0[0x20] isEqualToString:@"search_video"];
    if (!r2) goto label_0x491c80;
    return hook_or_fn_0x3e55fc(r2, @"search_video");

label_0x491c80: ;
    r3 = [arg0[0x20] isEqualToString:@"clean_cache"];
    if (!r3) goto label_0x491ca4;
    return hook_or_fn_0x399e54(1, @"clean_cache");

label_0x491ca4: ;
    r4 = [arg0[0x20] isEqualToString:@"inspect_data"];
    if (!r4) goto label_0x491cc8;
    return hook_or_fn_0x3b3b34(r4, @"inspect_data");

label_0x491cc8: ;
    return hook_or_fn_0x3cc508();
}

// [0x491cd8..0x491cfc]
DYVal hook_or_fn_0x491cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) rebuildAllVisuals];
    return *(arg0 + 0x20);
}

// [0x491cfc..0x491d74] // Keys: DYInsToolboxFooterIDs | Refs: NSArray, NSUserDefaults
DYVal hook_or_fn_0x491cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsToolboxFooterIDs"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsToolboxFooterIDs", arg3);
    if (!(r4 & 1)) goto label_0x491d5c;
    r5 = [(id)r2 count];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsToolboxSelectedIDs"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsToolboxSelectedIDs", arg3);
    if (!(r4 & 1)) goto label_0x491dd0;
    r5 = [(id)r2 count];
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
    r1 = [(id)arg1 bounds];
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x49203c;
    r3 = CAGradientLayer.layer;
    r4 = [(id)arg1 bounds];
    r5 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r7 = [(id)r6 CGColor];
    r8 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r9 = [(id)r8 CGColor];
    r10 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r11 = [(id)r10 CGColor];
    r12 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r13 = [(id)r12 CGColor];
    r14 = [NSArray arrayWithObjects:&local_0x8 count:4];
    r15 = [(id)r3 setColors:r14];
    r16 = [(id)r3 setStartPoint:r14];
    r17 = [(id)r3 setEndPoint:r14];
    r18 = CAShapeLayer.layer;
    r19 = [(id)r18 setLineWidth:r14];
    r20 = [UIColor clearColor];
    r21 = [(id)r20 CGColor];
    r22 = [(id)r18 setFillColor:r21];
    r23 = [UIColor blackColor];
    r24 = [(id)r23 CGColor];
    r25 = [(id)r18 setStrokeColor:r24];
    r26 = [(id)arg1 bounds];
    r27 = DY_SDK_CALL(CGRectInset, r26, arg1, r24, 4);
    r28 = [UIBezierPath bezierPathWithRoundedRect:r24 cornerRadius:4];
    r29 = [(id)r28 CGPath];
    r30 = [(id)r18 setPath:r29];
    r31 = [(id)r3 setMask:r18];
    r32 = [(id)arg1 layer];
    r33 = [(id)r32 addSublayer:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x49205c;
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
    r1 = [[UILabel alloc] initWithFrame:CGRectMake(d0, arg0[0x58][0x8][0x18], d2, 18)];
    r2 = [(id)r1 setText:arg1];
    r3 = [UIFont systemFontOfSize:arg1 weight:arg3];
    r4 = [(id)r1 setFont:r3];
    r5 = [(id)r1 setTextColor:arg0[0x20]];
    r6 = [arg0[0x28] addSubview:r1];
    *(arg0[0x58][0x8] + 0x18) = (arg0[0x58][0x8][0x18] + 22);
    r7 = [[UIView alloc] initWithFrame:CGRectMake((arg0[0x58][0x8][0x18] + 22), arg0[0x58][0x8][0x18], d2, 38)];
    r8 = [(id)r7 setBackgroundColor:arg0[0x30]];
    r9 = [(id)r7 layer];
    r10 = [(id)r9 setCornerRadius:12];
    r11 = [arg0[0x28] addSubview:r7];
    r12 = [(id)arg2 count];
    r13 = [(id)arg2 count];
    if (0 >= r13) goto label_0x492290;
    r14 = [UIButton buttonWithType:0];
    r15 = [(id)r14 setFrame:CGRectMake(((arg0[0x68] + -6) / arg0[0x68]), 3, d2, 32)];
    r16 = [(id)r14 setTag:0];
    r17 = [(id)r14 layer];
    r18 = [(id)r17 setCornerRadius:9.5];
    if (arg3 != 0) goto label_0x4921d8;
    goto label_0x4921f0;
    r19 = [UIColor clearColor];
    r20 = [(id)r14 setBackgroundColor:r19];
    if (arg3 == 0) goto label_0x492210;

label_0x492210: ;
    r21 = [(id)arg2 objectAtIndexedSubscript:v2];
    r22 = [(id)r14 setTitle:r21 forState:0];
    r23 = [(id)r14 setTitleColor:(*(arg0 + 0x48)) forState:0];
    r24 = [UIFont systemFontOfSize:(*(arg0 + 0x48)) weight:0];
    r25 = [(id)r14 titleLabel];
    r26 = [(id)r25 setFont:r24];
    r27 = [(id)r14 addTarget:arg0[0x50] action:v4 forControlEvents:64];
    r28 = [(id)r7 addSubview:r14];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsToolboxMaterialMode"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x48e5dc..0x48e618] // Keys: DYInsToolboxAppearanceMode
- (NSInteger)appearanceMode {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsToolboxAppearanceMode"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x48e618..0x48e660] // Keys: DYInsToolboxLayoutCols
- (NSInteger)layoutCols {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsToolboxLayoutCols"];
    return (((r2 - 1) < 3) ? r2 : 2);
}

// [0x48e660..0x48e694]
- (BOOL)resolvedDarkMode {
    DYVal r1;
    DYVal v0;
    r1 = [self appearanceMode];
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
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = hook_or_fn_0x3cc308(r2, @selector(viewDidLoad), r2);
    if (r5) goto label_0x48e710;
    r6 = [self setBoundAweme:*0x890eb8];
    if (r5) goto label_0x48e720;
    r7 = [self view];
    r8 = [(id)r7 bounds];
    r9 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_dimView = r9;
    r10 = [self->_dimView setAutoresizingMask:18];
    r11 = [UIColor colorWithWhite:18 alpha:v3];
    r12 = [self->_dimView setBackgroundColor:r11];
    r13 = [self->_dimView setAlpha:0.0];
    r14 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissSheet)];
    r15 = [self->_dimView addGestureRecognizer:r14];
    r16 = [self view];
    r17 = [(id)r16 addSubview:self->_dimView];
    r18 = [self view];
    r19 = [(id)r18 bounds];
    r20 = DY_SDK_CALL(CGRectGetWidth, r19, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r21 = [DAIVideoExtractor activeKeyWindow];
    if (!r21) goto label_0x48e800;
    r22 = [(id)r21 safeAreaInsets];
    goto label_0x48e804;

label_0x48e800: ;

label_0x48e804: ;
    r23 = [self setSafeBot:v2];
    r24 = [self setCardWidth:v2];
    r25 = [[UIVisualEffectView alloc] initWithEffect:0];
    self->_sheetGlass = r25;
    r26 = [self->_sheetGlass setClipsToBounds:1];
    r27 = [self->_sheetGlass layer];
    r28 = [(id)r27 setCornerRadius:32];
    r29 = [self->_sheetGlass layer];
    r30 = [(id)r29 setCornerCurve:(*kCACornerCurveContinuous)];
    r31 = [self view];
    r32 = [(id)r31 addSubview:self->_sheetGlass];
    r33 = [self rebuildAllVisuals];
    r34 = DY_SDK_CALL(CGRectGetHeight, r33, self->_sheetGlass);
    r35 = DY_SDK_CALL(CGRectOffset, r34, self->_sheetGlass);
    r36 = [self->_sheetGlass setFrame:CGRectMake(32, 40, d2, d3)];
    r37 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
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
    r1 = [self sheetGlass];
    r2 = [(id)r1 contentView];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 copy];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x460 objects:&local_0x750 count:16];
    if (!r5) goto label_0x48e9e4;

label_0x48e9a8: ;

label_0x48e9ac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x48e9bc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x48e9bc: ;
    r7 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r5) goto label_0x48e9ac;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x460 objects:&local_0x750 count:16];
    if (r8) goto label_0x48e9a8;
    r9 = [self materialMode];
    r10 = [self layoutCols];
    r11 = [self resolvedDarkMode];
    r12 = [self cardWidth];
    r13 = [self view];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, &local_0x460, &local_0x750);
    r16 = [self view];
    r17 = [(id)r16 bounds];
    r18 = DY_SDK_CALL(CGRectGetHeight, r17, &local_0x460, &local_0x750);
    if (!(r11 & 1)) goto label_0x48eb70;
    r19 = [UIColor whiteColor];
    r20 = [UIColor colorWithWhite:&local_0x460 alpha:&local_0x750];
    r21 = [UIColor colorWithWhite:&local_0x460 alpha:&local_0x750];
    r22 = [UIColor colorWithRed:&local_0x460 green:&local_0x750 blue:16 alpha:v5];
    r23 = [UIColor colorWithRed:&local_0x460 green:&local_0x750 blue:16 alpha:v5];
    r24 = [UIColor colorWithWhite:&local_0x460 alpha:&local_0x750];
    r25 = [UIColor whiteColor];
    r26 = [UIColor colorWithRed:&local_0x460 green:&local_0x750 blue:16 alpha:v5];
    goto label_0x48ec70;

label_0x48eb70: ;
    r27 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r28 = [UIColor colorWithWhite:v2 alpha:v3];
    r29 = [UIColor colorWithWhite:v2 alpha:v3];
    r30 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r31 = [UIColor colorWithWhite:v2 alpha:v3];
    r32 = [UIColor colorWithWhite:v2 alpha:v3];
    r33 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r34 = [UIColor whiteColor];
    r35 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r36 = NSUserDefaults.standardUserDefaults;
    r37 = [(id)r36 objectForKey:@"DYInsToolboxIconHalo"];
    if (!r37) goto label_0x48ecec;
    r38 = [(id)r36 boolForKey:@"DYInsToolboxIconHalo"];
    goto label_0x48ecf0;

label_0x48ecec: ;
    r39 = [self inConfigMode];
    if (!r39) goto label_0x48eefc;
    r40 = [self safeBot];
    r41 = [self setRestingFrame:v2];
    r42 = [self restingFrame];
    r43 = [self sheetGlass];
    r44 = [(id)r43 setFrame:CGRectMake(1.5915e-314, ((d10 - d8) - 1.5915e-314), 580, 0.5)];
    r45 = [self sheetGlass];
    r46 = hook_or_fn_0x45f328(r45);
    r47 = [self sheetGlass];
    r48 = [(id)r47 setEffect:0];
    r49 = [self sheetGlass];
    r50 = [(id)r49 setBackgroundColor:r30];
    r51 = [self sheetGlass];
    r52 = [(id)r51 layer];
    r53 = [(id)r52 setBorderWidth:1.5915e-314];
    r54 = [(id)r32 CGColor];
    r55 = [self sheetGlass];
    r56 = [(id)r55 layer];
    r57 = [(id)r56 setBorderColor:r54];
    r58 = [self sheetGlass];
    r59 = [(id)r58 contentView];
    r60 = [[UIView alloc] initWithFrame:CGRectMake(((((d10 - d8) - 1.5915e-314) + -38) * 0.5), 9, 38, 4)];
    r61 = [(id)r60 layer];
    r62 = [(id)r61 setCornerRadius:2];
    if (!r11) goto label_0x48f484;
    r63 = [UIColor colorWithWhite:r54 alpha:v3];
    goto label_0x48f49c;

label_0x48eefc: ;
    r64 = hook_or_fn_0x491d74();
    r65 = hook_or_fn_0x491cfc(r64);
    r66 = [NSMutableDictionary dictionary];
    r67 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] countByEnumeratingWithState:&local_0x360 objects:&local_0x6b8 count:16];
    if (!r67) goto label_0x48efc4;

label_0x48ef70: ;

label_0x48ef74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x48ef84;
    r68 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */]);

label_0x48ef84: ;
    r69 = [v8[0] objectForKeyedSubscript:@"id"];
    r70 = [(id)r66 setObject:v8[0] forKeyedSubscript:r69];
    if ((0 + 1) < r67) goto label_0x48ef74;
    r71 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] countByEnumeratingWithState:&local_0x360 objects:&local_0x6b8 count:16];
    if (r71) goto label_0x48ef70;

label_0x48efc4: ;
    r72 = [NSMutableArray array];
    r73 = [(id)r64 countByEnumeratingWithState:&local_0x320 objects:&local_0x638 count:16];
    if (!r73) goto label_0x48f08c;

label_0x48f004: ;

label_0x48f008: ;
    if ((*v8) == (*v8)) goto label_0x48f01c;
    r74 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x48f01c: ;
    r75 = [(id)r66 objectForKeyedSubscript:v8[0]];
    if (!r75) goto label_0x48f06c;
    r76 = [(id)r65 containsObject:v8[0]];
    if ((r76 & 1)) goto label_0x48f06c;
    r77 = [(id)r66 objectForKeyedSubscript:v8[0]];
    r78 = [(id)r72 addObject:r77];
    if ((0 + 1) < r73) goto label_0x48f008;
    r79 = [(id)r64 countByEnumeratingWithState:&local_0x320 objects:&local_0x638 count:16];
    if (r79) goto label_0x48f004;
    r80 = [(id)r72 count];
    if (r80) goto label_0x48f144;
    r81 = [(id)r64 countByEnumeratingWithState:&local_0x2e0 objects:&local_0x5b8 count:16];
    if (!r81) goto label_0x48f140;

label_0x48f0c0: ;

label_0x48f0c4: ;
    if ((*v8) == (*v8)) goto label_0x48f0d8;
    r82 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x48f0d8: ;
    r83 = [(id)r66 objectForKeyedSubscript:v8[0]];
    if (((r83 == 0) & 1)) goto label_0x48f120;
    r84 = [(id)r66 objectForKeyedSubscript:v8[0]];
    r85 = [(id)r72 addObject:r84];
    if ((0 + 1) < r81) goto label_0x48f0c4;
    r86 = [(id)r64 countByEnumeratingWithState:&local_0x2e0 objects:&local_0x5b8 count:16];
    if (r86) goto label_0x48f0c0;

label_0x48f144: ;
    r87 = [NSMutableArray array];
    r88 = [(id)r65 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x538 count:16];
    if (!r88) goto label_0x48f200;

label_0x48f180: ;

label_0x48f184: ;
    if ((*v8) == (*v8)) goto label_0x48f198;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r65);

label_0x48f198: ;
    r90 = [(id)r66 objectForKeyedSubscript:v8[0]];
    if (((r90 == 0) & 1)) goto label_0x48f1e0;
    r91 = [(id)r66 objectForKeyedSubscript:v8[0]];
    r92 = [(id)r87 addObject:r91];
    if ((0 + 1) < r88) goto label_0x48f184;
    r93 = [(id)r65 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x538 count:16];
    if (r93) goto label_0x48f180;
    r94 = [(id)r87 count];
    if (r94 hi 2) goto label_0x48f298;
    r95 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] countByEnumeratingWithState:&local_0x260 objects:&local_0x4b8 count:16];
    if (!r95) goto label_0x48f298;

label_0x48f240: ;

label_0x48f244: ;
    if ((*v8) == (*v8)) goto label_0x48f254;
    r96 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */]);

label_0x48f254: ;
    r97 = [(id)r87 containsObject:v8[0]];
    if ((r97 & 1)) goto label_0x48f27c;
    r98 = [(id)r87 addObject:v8[0]];
    r99 = [(id)r87 count];
    if (r99 == 3) goto label_0x48f298;
    if ((0 + 1) < r95) goto label_0x48f244;
    r100 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] countByEnumeratingWithState:&local_0x260 objects:&local_0x4b8 count:16];
    if (r100) goto label_0x48f240;

label_0x48f298: ;
    r101 = [(id)r72 count];
    r102 = [self safeBot];
    r103 = [self setRestingFrame:v2];
    r104 = [self restingFrame];
    r105 = [self sheetGlass];
    r106 = [(id)r105 setFrame:CGRectMake((d10 * 0.72), ((d10 - 0.5) - (d10 * 0.72)), 66, 0.5)];
    r107 = [self sheetGlass];
    r108 = [(id)r107 contentView];
    if (r9 != 2) goto label_0x490134;
    r109 = [self sheetGlass];
    r110 = hook_or_fn_0x45f328(r109);
    r111 = [self sheetGlass];
    r112 = [(id)r111 setEffect:0];
    r113 = [self sheetGlass];
    r114 = [(id)r113 setBackgroundColor:r30];
    r115 = [self sheetGlass];
    r116 = [(id)r115 layer];
    r117 = [(id)r116 setBorderWidth:0.7];
    r118 = [(id)r32 CGColor];
    r119 = [self sheetGlass];
    r120 = [(id)r119 layer];
    r121 = [(id)r120 setBorderColor:r118];
    goto label_0x4901b0;

label_0x48f484: ;
    r122 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x48f49c: ;
    r123 = [(id)r65 setBackgroundColor:v0];
    r124 = [(id)r64 addSubview:r65];
    r125 = [[UIView alloc] initWithFrame:CGRectMake(18, 25, 3.5, 20)];
    r126 = [(id)r125 layer];
    r127 = [(id)r126 setCornerRadius:1.75];
    r128 = [(id)r125 setClipsToBounds:1];
    r129 = CAGradientLayer.layer;
    r130 = [(id)r125 bounds];
    r131 = [(id)r129 setFrame:CGRectMake(1.75, 25, 3.5, 20)];
    r132 = [(id)r35 CGColor];
    r133 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r134 = [(id)r133 CGColor];
    r135 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r136 = [(id)r135 CGColor];
    r137 = [NSArray arrayWithObjects:&local_0x738 count:3];
    r138 = [(id)r129 setColors:r137];
    r139 = [(id)r129 setStartPoint:r137];
    r140 = [(id)r129 setEndPoint:r137];
    r141 = [(id)r125 layer];
    r142 = [(id)r141 addSublayer:r129];
    r143 = [(id)r64 addSubview:r125];
    r144 = [[UILabel alloc] initWithFrame:CGRectMake(28, 22, (1 + -118), 26)];
    r145 = [(id)r144 setText:@"工具箱外观与自选"];
    r146 = [UIFont systemFontOfSize:@"工具箱外观与自选" weight:3];
    r147 = [(id)r144 setFont:r146];
    r148 = [(id)r144 setTextColor:r27];
    r149 = [(id)r148 addSubview:r27];
    r150 = [UIButton buttonWithType:0];
    r151 = [(id)r150 setFrame:CGRectMake(((*UIFontWeightHeavy) + -76), 20, 58, 30)];
    r152 = [(id)r150 layer];
    r153 = [(id)r152 setCornerRadius:15];
    r154 = [(id)r150 setBackgroundColor:r33];
    r155 = [(id)r150 setTitle:@"完成" forState:0];
    r156 = [(id)r150 setTitleColor:r34 forState:0];
    r157 = [UIFont systemFontOfSize:r34 weight:0];
    r158 = [(id)r150 titleLabel];
    r159 = [(id)r158 setFont:r157];
    r160 = [(id)r150 addTarget:self action:@selector(toggleConfigMode) forControlEvents:64];
    r161 = [(id)r64 addSubview:r150];
    r162 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, 58, 58, (d8 + -58))];
    r163 = [(id)r162 setShowsVerticalScrollIndicator:0];
    r164 = [(id)r64 addSubview:r162];
    (&local_0x3a8[0x10])(&local_0x3a8, @"主区排版列数", @[@"单列列表", @"双列网格", @"三列宫格"], (r10 - 1));
    return;
    r165 = (&local_0x3a8[0x10])(&local_0x3a8, @"面板材质", @[@"清透液态", @"标准液态", @"Ins 纯色"], r9);
    r166 = [self appearanceMode];
    (&local_0x3a8[0x10])(&local_0x3a8, @"外观深浅", @[@"跟随系统", @"深色模式", @"浅色模式"], r166);
    return;
    (&local_0x3a8[0x10])(&local_0x3a8, @"功能图标光圈", @[@"显示 Ins 光圈", @"纯黑白无环"], r166);
    return;
    r167 = [UIButton buttonWithType:0];
    r168 = [(id)r167 setFrame:CGRectMake(18, &local_0x418[0x18], 58, 44)];
    r169 = [(id)r167 setBackgroundColor:r31];
    r170 = [(id)r167 layer];
    r171 = [(id)r170 setCornerRadius:13];
    r172 = [(id)r167 layer];
    r173 = [(id)r172 setBorderWidth:0.8];
    r174 = [(id)r32 CGColor];
    r175 = [(id)r167 layer];
    r176 = [(id)r175 setBorderColor:r174];
    r177 = [(id)r167 setContentHorizontalAlignment:1];
    r178 = [(id)r167 setContentEdgeInsets:1];
    r179 = NSUserDefaults.standardUserDefaults;
    r180 = [(id)r179 stringForKey:@"DYInsWorkDataAPIKey"];
    r181 = [(id)r180 length];
    if (r181) goto label_0x48fa14;
    r182 = NSUserDefaults.standardUserDefaults;
    r183 = [(id)r182 stringForKey:@"DYInsWorkDataAPIURL"];
    r184 = [(id)r183 length];
    tmp185 = ((r184 == 0) ? @"  配置作品数据 API Key（user.tikhub.io）" : @"  作品数据 TikHub / 第三方 Key（已配置）");
    r186 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:r166];
    r187 = [UIImage systemImageNamed:@"key.fill" withConfiguration:r186];
    r188 = [(id)r187 imageWithRenderingMode:2];
    r189 = [(id)r167 setImage:r188 forState:0];
    r190 = [(id)r167 setTintColor:r27];
    r191 = [(id)r167 setTitle:tmp185 forState:0];
    r192 = [(id)r167 setTitleColor:r27 forState:0];
    r193 = [UIFont systemFontOfSize:r27 weight:0];
    r194 = [(id)r167 titleLabel];
    r195 = [(id)r194 setFont:r193];
    r196 = [(id)r167 addTarget:self action:@selector(presentWorkDataAPIPrompt) forControlEvents:64];
    r197 = [(id)r162 addSubview:r167];
    *(&local_0x418 + 0x18) = (&local_0x418[0x18] + 54);
    r198 = [[UILabel alloc] initWithFrame:CGRectMake(18, &local_0x418[0x18], (0.0 + -80), 18)];
    r199 = [(id)r198 setText:@"主网格自选功能（点击开关）"];
    r200 = [UIFont systemFontOfSize:@"主网格自选功能（点击开关）" weight:@selector(presentWorkDataAPIPrompt)];
    r201 = [(id)r198 setFont:r200];
    r202 = [(id)r198 setTextColor:r28];
    r203 = [(id)r162 addSubview:r198];
    r204 = [UIButton buttonWithType:1];
    r205 = [(id)r204 setFrame:CGRectMake(((&local_0x418[0x18] + -18) + -64), (&local_0x418[0x18] + -3), 64, 24)];
    r206 = [(id)r204 setTitle:@"恢复默认" forState:0];
    r207 = [(id)r204 setTitleColor:r28 forState:0];
    r208 = [UIFont systemFontOfSize:r28 weight:0];
    r209 = [(id)r204 titleLabel];
    r210 = [(id)r209 setFont:r208];
    r211 = [(id)r204 addTarget:self action:@selector(handleResetSelectedItems) forControlEvents:64];
    r212 = [(id)r162 addSubview:r204];
    *(&local_0x418 + 0x18) = (&local_0x418[0x18] + 24);
    r213 = hook_or_fn_0x491d74(r212, @"功能图标光圈", r204, @selector(handleResetSelectedItems));
    r214 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] count];
    if (0 >= r214) goto label_0x48fe38;
    r215 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] objectAtIndexedSubscript:0];
    r216 = [(id)r215 objectForKeyedSubscript:@"id"];
    r217 = [(id)r213 containsObject:r216];
    r218 = [UIButton buttonWithType:0];
    r219 = [(id)r218 setFrame:CGRectMake(8, &local_0x418[0x18], 64, 24)];
    r220 = [(id)r218 layer];
    r221 = [(id)r220 setCornerRadius:11];
    r222 = [(id)r218 setBackgroundColor:((r217 != 0) ? r33 : r31)];
    r223 = [(id)r218 layer];
    r224 = [(id)r223 setBorderWidth:11];
    r225 = [(id)r32 CGColor];
    r226 = [(id)r218 layer];
    r227 = [(id)r226 setBorderColor:r225];
    r228 = [(id)r215 objectForKeyedSubscript:@"t"];
    r229 = [(id)r218 setTitle:r228 forState:0];
    r230 = [(id)r218 setTitleColor:((r217 != 0) ? r34 : r27) forState:0];
    r231 = [UIFont systemFontOfSize:((r217 != 0) ? r34 : r27) weight:0];
    r232 = [(id)r218 titleLabel];
    r233 = [(id)r232 setFont:r231];
    r234 = [(id)r215 objectForKeyedSubscript:@"id"];
    r235 = DY_SDK_CALL(objc_setAssociatedObject, r218, "toggleActID", r234, 3);
    r236 = [(id)r218 addTarget:self action:@selector(handleToggleCatalogChip:) forControlEvents:64];
    r237 = [(id)r162 addSubview:r218];
    goto label_0x48fc90;

label_0x48fe38: ;
    r238 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] count];
    *(&local_0x418 + 0x18) = (14 + &local_0x418[0x18]);
    r239 = [[UILabel alloc] initWithFrame:CGRectMake(18, &local_0x418[0x18], d2, 18)];
    r240 = [(id)r239 setText:@"底部三联快捷胶囊自选（固定显示 3 项）"];
    r241 = [UIFont systemFontOfSize:@"底部三联快捷胶囊自选（固定显示 3 项）" weight:v3];
    r242 = [(id)r239 setFont:r241];
    r243 = [(id)r239 setTextColor:r28];
    r244 = [(id)r162 addSubview:r239];
    *(&local_0x418 + 0x18) = (&local_0x418[0x18] + 24);
    r245 = hook_or_fn_0x491cfc(r244, r239);
    r246 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] count];
    if (0 >= r246) goto label_0x4900b4;
    r247 = [@[@{@"c": @"blue", @"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"c": @"purple", @"i": @"photo.on.rectangle", @"id": @"save_cover", @"t": @"保存封面"}, @{@"c": @"pink", @"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"c": @"teal", @"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"c": @"indigo", @"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"c": @"blue", @"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"c": @"orange", @"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"c": @"purple", @"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"清屏模式"}, @{@"c": @"amber", @"i": @"trash", @"id": @"clean_cache", @"t": @"清理缓存"}, @{@"c": @"pink", @"i": @"theatermasks", @"id": @"joker_author", @"t": @"伪装主页"}, @{@"c": @"teal", @"i": @"infinity", @"id": @"auto_play", @"t": @"自动连播"}, @{@"c": @"indigo", @"i": @"gearshape", @"id": @"open_settings", @"t": @"插件设置"}, /* +2 more */] objectAtIndexedSubscript:0];
    r248 = [(id)r247 objectForKeyedSubscript:@"id"];
    r249 = [(id)r245 containsObject:r248];
    r250 = [UIButton buttonWithType:0];
    r251 = [(id)r250 setFrame:CGRectMake((&local_0x418[0x18] + 24), &local_0x418[0x18], d2, 18)];
    r252 = [(id)r250 layer];
    r253 = [(id)r252 setCornerRadius:11];
    r254 = [(id)r250 setBackgroundColor:((r249 != 0) ? r33 : r31)];
    r255 = [(id)r250 layer];
    r256 = [(id)r255 setBorderWidth:11];
    r257 = [(id)r32 CGColor];
    r258 = [(id)r250 layer];
    r259 = [(id)r258 setBorderColor:r257];
    r260 = [(id)r247 objectForKeyedSubscript:@"t"];
    r261 = [(id)r250 setTitle:r260 forState:0];
    r262 = [(id)r250 setTitleColor:((r249 != 0) ? r34 : r27) forState:0];
    r263 = [UIFont systemFontOfSize:((r249 != 0) ? r34 : r27) weight:0];
    r264 = [(id)r250 titleLabel];
    r265 = [(id)r264 setFont:r263];
    r266 = [(id)r247 objectForKeyedSubscript:@"id"];
    r267 = DY_SDK_CALL(objc_setAssociatedObject, r250, "toggleFooterID", r266, 3);
    r268 = [(id)r250 addTarget:self action:@selector(handleToggleFooterChip:) forControlEvents:64];
    r269 = [(id)r162 addSubview:r250];
    goto label_0x48ff0c;

label_0x4900b4: ;
    *(&local_0x418 + 0x18) = (18 + &local_0x418[0x18]);
    r270 = [(id)r162 setContentSize:v2];
    r271 = __Block_object_dispose(&local_0x418, 8);
    goto label_0x491270;
    r272 = [UIColor clearColor];
    r273 = [self sheetGlass];
    r274 = [(id)r273 setBackgroundColor:r272];
    r275 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x228, r272);
    r276 = [[UIView alloc] initWithFrame:CGRectMake((((18 + &local_0x418[0x18]) + -38) * 0.5), 9, 38, 4)];
    r277 = [(id)r276 layer];
    r278 = [(id)r277 setCornerRadius:2];
    if (!r204) goto label_0x490218;
    r279 = [UIColor colorWithWhite:r272 alpha:v3];
    goto label_0x490230;

label_0x490218: ;
    r280 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x490230: ;
    r281 = [(id)r276 setBackgroundColor:v0];
    r282 = [(id)r150 addSubview:r276];
    r283 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handleDrag:)];
    r284 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 32)];
    r285 = [(id)r284 addGestureRecognizer:self];
    r286 = [(id)r150 addSubview:r284];
    r287 = [[UIView alloc] initWithFrame:CGRectMake(18, 25, 3.5, 20)];
    r288 = [(id)r287 layer];
    r289 = [(id)r288 setCornerRadius:1.75];
    r290 = [(id)r287 setClipsToBounds:1];
    r291 = CAGradientLayer.layer;
    r292 = [(id)r287 bounds];
    r293 = [(id)r291 setFrame:CGRectMake(1.75, 25, 3.5, 20)];
    r294 = [(id)r35 CGColor];
    r295 = [UIColor colorWithRed:1 green:@selector(handleDrag:) blue:v4 alpha:v5];
    r296 = [(id)r295 CGColor];
    r297 = [UIColor colorWithRed:1 green:@selector(handleDrag:) blue:v4 alpha:v5];
    r298 = [(id)r297 CGColor];
    r299 = [NSArray arrayWithObjects:&local_0x4a0 count:3];
    r300 = [(id)r291 setColors:r299];
    r301 = [(id)r291 setStartPoint:r299];
    r302 = [(id)r291 setEndPoint:r299];
    r303 = [(id)r287 layer];
    r304 = [(id)r303 addSublayer:r291];
    r305 = [(id)r150 addSubview:r287];
    r306 = [[UILabel alloc] initWithFrame:CGRectMake(28, 22, (1 + -124), 26)];
    r307 = [(id)r306 setText:@"DYins 工具箱"];
    r308 = [UIFont systemFontOfSize:@"DYins 工具箱" weight:3];
    r309 = [(id)r306 setFont:r308];
    r310 = [(id)r306 setTextColor:r27];
    r311 = [(id)r150 addSubview:r306];
    r312 = [UIButton buttonWithType:0];
    r313 = [(id)r312 setFrame:CGRectMake(((*UIFontWeightHeavy) + -88), 20, 32, 26)];
    r314 = [(id)r312 layer];
    r315 = [(id)r314 setCornerRadius:16];
    r316 = [(id)r312 setBackgroundColor:r29];
    r317 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:3];
    r318 = [UIImage systemImageNamed:@"slider.horizontal.3" withConfiguration:r317];
    r319 = [(id)r312 setImage:r318 forState:0];
    r320 = [(id)r312 setTintColor:r27];
    r321 = (&local_0x438[0x10])(&local_0x438, r312, r27, 0);
    r322 = [(id)r312 addTarget:self action:@selector(toggleConfigMode) forControlEvents:64];
    r323 = [(id)r150 addSubview:r312];
    r324 = [UIButton buttonWithType:0];
    r325 = [(id)r324 setFrame:CGRectMake((16 + -48), 20, 32, 26)];
    r326 = [(id)r324 layer];
    r327 = [(id)r326 setCornerRadius:16];
    r328 = [(id)r324 setBackgroundColor:r29];
    r329 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:@selector(toggleConfigMode)];
    r330 = [UIImage systemImageNamed:@"xmark" withConfiguration:r329];
    r331 = [(id)r324 setImage:r330 forState:0];
    r332 = [(id)r324 setTintColor:r27];
    r333 = [(id)r324 addTarget:self action:@selector(dismissSheet) forControlEvents:64];
    r334 = [(id)r150 addSubview:r324];
    r335 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, 60, 32, 26)];
    r336 = [(id)r335 setShowsVerticalScrollIndicator:0];
    r337 = [(id)r335 setAlwaysBounceVertical:(d8 > ((20 + -60) + -66))];
    r338 = [(id)r335 setContentSize:(d8 > ((20 + -60) + -66))];
    r339 = [(id)r150 addSubview:r335];
    if (!(r204 & 1)) goto label_0x4906a8;
    r340 = [UIColor colorWithWhite:r335 alpha:@selector(dismissSheet)];
    goto label_0x4906c4;

label_0x4906a8: ;
    r341 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x4906c4: ;
    r342 = [(id)r129 count];
    if (0 >= r342) goto label_0x490de8;
    r343 = [(id)r129 objectAtIndexedSubscript:0];
    r344 = [[UIVisualEffectView alloc] initWithEffect:0];
    r345 = [(id)r344 setFrame:CGRectMake(55, ((d5 + 10) * 16), 16, ((d10 + 12) + 11))];
    r346 = [(id)r344 layer];
    r347 = [(id)r346 setCornerRadius:55];
    r348 = [(id)r344 layer];
    r349 = [(id)r348 setCornerCurve:(*kCACornerCurveContinuous)];
    r350 = [(id)r344 setClipsToBounds:1];
    r351 = [(id)r335 addSubview:r344];
    if (!(r245 == 2)) goto label_0x490918;
    r352 = [(id)r344 setBackgroundColor:r31];
    r353 = [(id)r344 layer];
    r354 = [(id)r353 setBorderWidth:0.65];
    r355 = [(id)r32 CGColor];
    r356 = [(id)r344 layer];
    r357 = [(id)r356 setBorderColor:r355];
    goto label_0x490968;
    r358 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x1e8, r355);

label_0x490968: ;
    if (!(r167 == 3)) goto label_0x490b18;
    r359 = [[UIView alloc] initWithFrame:CGRectMake(d0, 11, d2, d3)];
    r360 = [(id)r359 layer];
    r361 = [(id)r360 setCornerRadius:19];
    r362 = [(id)r359 setBackgroundColor:r341];
    r363 = [(id)r359 setUserInteractionEnabled:0];
    r364 = (&local_0x438[0x10])(&local_0x438, r359, 0);
    r365 = [(id)r344 contentView];
    r366 = [(id)r365 addSubview:r359];
    r367 = [[UIImageView alloc] initWithFrame:CGRectMake(9, 9, 20, 20)];
    r368 = [(id)r367 setContentMode:1];
    r369 = [(id)r343 objectForKeyedSubscript:@"i"];
    r370 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r371 = [UIImage systemImageNamed:r369 withConfiguration:r370];
    r372 = [(id)r371 imageWithRenderingMode:2];
    r373 = [(id)r367 setImage:r372];
    r374 = [(id)r367 setTintColor:r27];
    r375 = [(id)r359 addSubview:r367];
    r376 = [[UILabel alloc] initWithFrame:CGRectMake(6, 9, 20, 20)];
    r377 = [(id)r343 objectForKeyedSubscript:@"t"];
    r378 = [(id)r376 setText:r377];
    r379 = [(id)r376 setTextAlignment:1];
    r380 = [UIFont systemFontOfSize:1 weight:r370];
    r381 = [(id)r376 setFont:r380];
    r382 = [(id)r376 setTextColor:r27];
    r383 = [(id)r376 setUserInteractionEnabled:0];
    r384 = [(id)r344 contentView];
    r385 = [(id)r384 addSubview:r376];
    goto label_0x490d48;

label_0x490b18: ;
    r386 = [(id)v0 initWithFrame:CGRectMake(12, d1, d2, d3)];
    r387 = [(id)r386 layer];
    r388 = [(id)r387 setCornerRadius:12];
    r389 = [(id)r386 setBackgroundColor:r341];
    r390 = [(id)r386 setUserInteractionEnabled:0];
    r391 = (&local_0x438[0x10])(&local_0x438, r386, 0);
    r392 = [(id)r344 contentView];
    r393 = [(id)r392 addSubview:r386];
    r394 = [[UIImageView alloc] initWithFrame:CGRectMake(9, 9, d2, d3)];
    r395 = [(id)r394 setContentMode:1];
    r396 = [(id)r343 objectForKeyedSubscript:@"i"];
    r397 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r398 = [UIImage systemImageNamed:r396 withConfiguration:r397];
    r399 = [(id)r398 imageWithRenderingMode:2];
    r400 = [(id)r394 setImage:r399];
    r401 = [(id)r394 setTintColor:r27];
    r402 = [(id)r386 addSubview:r394];
    r403 = [[UILabel alloc] initWithFrame:CGRectMake(9, 9, d2, 22)];
    r404 = [(id)r343 objectForKeyedSubscript:@"t"];
    r405 = [(id)r403 setText:r404];
    r406 = [UIFont systemFontOfSize:r404 weight:r397];
    r407 = [(id)r403 setFont:r406];
    r408 = [(id)r403 setTextColor:r27];
    r409 = [(id)r403 setUserInteractionEnabled:0];
    r410 = [(id)r344 contentView];
    r411 = [(id)r410 addSubview:r403];
    if (!(r167 == 1)) goto label_0x490d4c;
    r412 = [[UIImageView alloc] initWithFrame:CGRectMake(9, 20, 12, 14)];
    r413 = [(id)r412 setContentMode:1];
    r414 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:r397];
    r415 = [UIImage systemImageNamed:@"chevron.right" withConfiguration:r414];
    r416 = [(id)r412 setImage:r415];
    r417 = [(id)r412 setTintColor:r28];
    r418 = [(id)r412 setUserInteractionEnabled:0];
    r419 = [(id)r344 contentView];
    r420 = [(id)r419 addSubview:r412];
    r421 = [UIButton buttonWithType:0];
    r422 = [(id)r344 bounds];
    r423 = [(id)r421 setFrame:CGRectMake(12, 20, 12, 14)];
    r424 = [(id)r343 objectForKeyedSubscript:@"id"];
    r425 = DY_SDK_CALL(objc_setAssociatedObject, r421, "actID", r424, 3);
    r426 = [(id)r421 addTarget:self action:@selector(handleActionBtn:) forControlEvents:64];
    r427 = [(id)r344 contentView];
    r428 = [(id)r427 addSubview:r421];
    goto label_0x490804;
    r429 = [[UIView alloc] initWithFrame:CGRectMake(20, ((12 + 20) + 2), (12 + -40), 0.5)];
    if (!(r204 & 1)) goto label_0x490e48;
    r430 = [UIColor colorWithWhite:r421 alpha:@selector(handleActionBtn:)];
    goto label_0x490e60;

label_0x490e48: ;
    r431 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x490e60: ;
    r432 = [(id)r429 setBackgroundColor:v0];
    r433 = [(id)r150 addSubview:r429];
    r434 = NSUserDefaults.standardUserDefaults;
    r435 = [(id)r434 boolForKey:@"DYInsAutoPlayNext"];
    r436 = [(id)r144 count];
    if (0 >= ((r436 < 3) ? r436 : 3)) goto label_0x491248;
    r437 = [(id)r144 objectAtIndexedSubscript:0];
    r438 = [(id)r437 objectForKeyedSubscript:@"id"];
    r439 = [(id)r438 isEqualToString:@"auto_play"];
    if (!(r435 & 1)) goto label_0x490f58;
    goto label_0x490f70;

label_0x490f58: ;
    r440 = [(id)r438 isEqualToString:@"clean_screen"];

label_0x490f70: ;
    r441 = [[UIVisualEffectView alloc] initWithEffect:0];
    r442 = [(id)r441 setFrame:CGRectMake(d0, d1, d2, 42)];
    r443 = [(id)r441 layer];
    r444 = [(id)r443 setCornerRadius:21];
    r445 = [(id)r441 setClipsToBounds:1];
    r446 = [(id)r150 addSubview:r441];
    if (!(r245 == 2)) goto label_0x49103c;
    r447 = [(id)r441 setBackgroundColor:((1 != 0) ? r33 : r31)];
    r448 = [(id)r441 layer];
    r449 = [(id)r448 setBorderWidth:0.0];
    r450 = [(id)r32 CGColor];
    r451 = [(id)r441 layer];
    r452 = [(id)r451 setBorderColor:r450];
    goto label_0x4910a8;
    r453 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x1a0, r450);

label_0x4910a8: ;
    r454 = [UIButton buttonWithType:0];
    r455 = [(id)r441 bounds];
    r456 = [(id)r454 setFrame:CGRectMake(d0, d1, d2, d3)];
    r457 = [(id)r437 objectForKeyedSubscript:@"i"];
    r458 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r459 = [UIImage systemImageNamed:r457 withConfiguration:r458];
    r460 = [(id)r459 imageWithRenderingMode:2];
    r461 = [(id)r454 setImage:r460 forState:0];
    r462 = [(id)r437 objectForKeyedSubscript:@"t"];
    r463 = [NSString stringWithFormat:@" %@"];
    r464 = [(id)r454 setTitle:r463 forState:0];
    r465 = [(id)r454 setTintColor:r27];
    r466 = [(id)r454 setTitleColor:r27 forState:0];
    r467 = [UIFont systemFontOfSize:r27 weight:0];
    r468 = [(id)r454 titleLabel];
    r469 = [(id)r468 setFont:r467];
    r470 = [(id)r454 titleLabel];
    r471 = [(id)r470 setLineBreakMode:4];
    r472 = DY_SDK_CALL(objc_setAssociatedObject, r454, "actID", r438, 3);
    r473 = [(id)r454 addTarget:self action:@selector(handleActionBtn:) forControlEvents:64];
    r474 = [(id)r441 contentView];
    r475 = [(id)r474 addSubview:r454];
    goto label_0x490ef0;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4912cc;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self inConfigMode];
    r4 = [self setInConfigMode:0];
    [self rebuildAllVisuals];
    return;
}

// [0x49136c..0x4913b8] // Keys: DYInsToolboxLayoutCols
- (void)handlePickCols:(id)handlePickCols {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [handlePickCols tag];
    r3 = [(id)r1 setInteger:(r2 + 1) forKey:@"DYInsToolboxLayoutCols"];
    [self rebuildAllVisuals];
    return;
}

// [0x4913b8..0x491404] // Keys: DYInsToolboxMaterialMode
- (void)handlePickMat:(id)handlePickMat {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [handlePickMat tag];
    r3 = [(id)r1 setInteger:r2 forKey:@"DYInsToolboxMaterialMode"];
    [self rebuildAllVisuals];
    return;
}

// [0x491404..0x491450] // Keys: DYInsToolboxAppearanceMode
- (void)handlePickApp:(id)handlePickApp {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [handlePickApp tag];
    r3 = [(id)r1 setInteger:r2 forKey:@"DYInsToolboxAppearanceMode"];
    [self rebuildAllVisuals];
    return;
}

// [0x491450..0x4914a0] // Keys: DYInsToolboxIconHalo
- (void)handlePickIconHalo:(id)handlePickIconHalo {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [handlePickIconHalo tag];
    r3 = [(id)r1 setBool:(r2 == 0) forKey:@"DYInsToolboxIconHalo"];
    [self rebuildAllVisuals];
    return;
}

// [0x4914a0..0x491548] // Keys: DYInsToolboxSelectedIDs
- (void)handleToggleCatalogChip:(id)handleToggleCatalogChip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handleToggleCatalogChip, "toggleActID", handleToggleCatalogChip);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x49153c;
    r3 = hook_or_fn_0x491d74(r2, "toggleActID", handleToggleCatalogChip);
    r4 = [(id)r3 mutableCopy];
    r5 = [(id)r4 containsObject:r1];
    if (!r5) goto label_0x491508;
    r6 = [(id)r4 count];
    if (r6 < 2) goto label_0x49150c;
    r7 = [(id)r4 removeObject:r1];
    goto label_0x49150c;
    r8 = [(id)r4 addObject:r1];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 setObject:r4 forKey:@"DYInsToolboxSelectedIDs"];
    r11 = [self rebuildAllVisuals];

label_0x49153c: ;
    return;

label_0x491508: ;
label_0x49150c: ;
    return;
}

// [0x491548..0x4915e8] // Keys: DYInsToolboxFooterIDs
- (void)handleToggleFooterChip:(id)handleToggleFooterChip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handleToggleFooterChip, "toggleFooterID", handleToggleFooterChip);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4915dc;
    r3 = hook_or_fn_0x491cfc(r2, "toggleFooterID", handleToggleFooterChip);
    r4 = [(id)r3 mutableCopy];
    r5 = [(id)r4 containsObject:r1];
    if ((r5 & 1)) goto label_0x4915d8;
    r6 = [(id)r4 count];
    if (r6 < 3) goto label_0x4915a8;
    r7 = [(id)r4 removeObjectAtIndex:0];
    r8 = [(id)r4 addObject:r1];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 setObject:r4 forKey:@"DYInsToolboxFooterIDs"];
    r11 = [self rebuildAllVisuals];

label_0x4915dc: ;
    return;

label_0x4915a8: ;
label_0x4915d8: ;
    return;
}

// [0x4915e8..0x491654] // Keys: DYInsToolboxFooterIDs, DYInsToolboxSelectedIDs
- (void)handleResetSelectedItems {
    DYVal r1, r2, r3, r4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 removeObjectForKey:@"DYInsToolboxSelectedIDs"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 removeObjectForKey:@"DYInsToolboxFooterIDs"];
    [self rebuildAllVisuals];
    return;
}

// [0x491654..0x491718]
- (void)presentWorkDataAPIPrompt {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = [self view];
    r2 = [(id)r1 window];
    r3 = [(id)r2 windowScene];
    if (!r3) goto label_0x4916ac;
    goto label_0x4916d0;
    r4 = [DAIVideoExtractor activeKeyWindow];
    r5 = [(id)r4 windowScene];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handleActionBtn, "actID", handleActionBtn);
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self boundAweme];
    if (!r4) goto label_0x491780;
    goto label_0x4917ac;

label_0x491780: ;
    r5 = hook_or_fn_0x3cc308();
    if (!r5) goto label_0x4917a0;
    goto label_0x4917a8;
    r6 = [self view];
    r7 = [(id)r6 window];
    r8 = [(id)r7 windowScene];
    if (!r8) goto label_0x4917f4;
    goto label_0x491818;
    r9 = [DAIVideoExtractor activeKeyWindow];
    r10 = [(id)r9 windowScene];
    r11 = [self dismissSheet];
    r12 = DY_SDK_CALL(dispatch_time, 0, 0x9896800);
    r13 = DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, &local_0x8);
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
    r1 = [self view];
    r2 = [handleDrag translationInView:r1];
    r3 = [handleDrag state];
    if (r3 != 2) goto label_0x4918f0;
    r4 = [self restingFrame];
    r5 = DY_SDK_CALL(CGRectOffset, r4, v30, r1);
    r6 = [self sheetGlass];
    r7 = [(id)r6 setFrame:CGRectMake(0.0, d1, d2, d3)];
    goto label_0x491984;
    r8 = [handleDrag state];
    if (r8 == 3) goto label_0x491908;
    r9 = [handleDrag state];
    if (r9 != 4) goto label_0x491984;
    if (d8 > 80) goto label_0x49193c;
    r10 = [(id)r6 view];
    r11 = [handleDrag velocityInView:r10];
    if (d8 <= 650) goto label_0x491948;

label_0x49193c: ;
    r12 = [(id)r6 dismissSheet];
    goto label_0x491984;

label_0x491948: ;
    r13 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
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
    r1 = [self restingFrame];
    r2 = [self restingFrame];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2);
    r4 = DY_SDK_CALL(CGRectOffset, r3);
    r5 = [UIView animateWithDuration:0x10000 delay:&local_0x8 options:__global_block_0x491bac animations:v5 completion:v6];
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

// [0x491b30..0x491b5c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
