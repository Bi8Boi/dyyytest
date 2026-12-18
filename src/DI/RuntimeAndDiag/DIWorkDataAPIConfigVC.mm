// ============================================================================
//  DIWorkDataAPIConfigVC.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIWorkDataAPIConfigVC : UIViewController <UITextFieldDelegate, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8875a0 | Instance Size: 80 bytes
//  Members   : 9 ivars, 13 properties, 35 methods, 5 helper/hook funcs
//  Pref Keys : DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
//  Class Refs: CAGradientLayer, DKPromptContent, NSArray, NSAttributedString, NSCharacterSet, NSDictionary, NSNotificationCenter, NSString (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3aa940..0x3aa9ac]
DYVal hook_or_fn_0x3aa940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] cardGlass];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = [arg0[0x20] cardGlass];
    r7 = [(id)r6 setTransform:&local_0x0];
    return r6;
}

// [0x3aa9ac..0x3aaa1c]
DYVal hook_or_fn_0x3aa9ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!g_data_0x88bc48) goto label_0x3aa9e8;
    r1 = [(id)g_data_0x88bc48 setAllowKeyInput:0];
    r2 = [(id)g_data_0x88bc48 setHidden:1];
    r3 = [(id)g_data_0x88bc48 setRootViewController:0];
    g_data_0x88bc48 = 0;

label_0x3aa9e8: ;
    if (!arg0[0x20]) goto label_0x3aaa00;
    r4 = [arg0[0x20] isHidden];
    if ((r4 & 1)) goto label_0x3aaa00;
    r5 = [arg0[0x20] makeKeyWindow];

label_0x3aaa00: ;
    if (!arg0[0x28]) goto label_0x3aaa14;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x3aaa14: ;
    return v0;
}

// [0x3aaa1c..0x3aaaf4] // Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x3aaa1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3aaae8;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:arg0];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg0, arg3);
    if (!(r5 & 1)) goto label_0x3aaa90;
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r3 stringByTrimmingCharactersInSet:r6];
    goto label_0x3aaa98;

label_0x3aaa90: ;
    r8 = [@"" length];
    r9 = hook_or_fn_0x3aab5c(arg0, ((r8 == 0) ? 0 : @""));
    r10 = hook_or_fn_0x3aac98(r9, ((r8 == 0) ? 0 : @""));
    r11 = [@"" length];
    if (!r11) goto label_0x3aaacc;
    r12 = [(id)r10 setObject:@"" forKeyedSubscript:arg0];
    goto label_0x3aaad4;
    r13 = [(id)r10 removeObjectForKey:arg0];

label_0x3aaad4: ;
    r14 = hook_or_fn_0x3aad38(r10);

label_0x3aaae8: ;
    return arg0;

label_0x3aaa98: ;
label_0x3aaacc: ;
    return (DYVal)DYVal();
}

// [0x3aaaf4..0x3aab5c] // Refs: DKPromptContent
DYVal hook_or_fn_0x3aaaf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [DKPromptContent new];
    r2 = [(id)r1 setTitle:arg0];
    r3 = [(id)r1 setSubtitle:0];
    r4 = [(id)r1 setTone:arg1];
    r5 = hook_or_fn_0x02e570(r1, arg2, @"di_work_data", arg3);
    return arg2;
}

// [0x3aab5c..0x3aac98] // Refs: NSCharacterSet, NSDictionary, NSString
DYVal hook_or_fn_0x3aab5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3aac7c;
    r2 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r3 = DY_SDK_CALL(SecItemDelete, r2, arg1, &local_0x20, &local_0x8);
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r4, &local_0x20, &local_0x8);
    if (!(r5 & 1)) goto label_0x3aac0c;
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)arg1 stringByTrimmingCharactersInSet:r6];
    goto label_0x3aac14;

label_0x3aac0c: ;
    r8 = [@"" length];
    if (!r8) goto label_0x3aac74;
    r9 = [(id)r2 mutableCopy];
    r10 = [@"" dataUsingEncoding:4];
    r11 = [(id)r9 setObject:r10 forKeyedSubscript:(*kSecValueData)];
    r12 = [(id)r9 setObject:(*kSecAttrAccessibleAfterFirstUnlock) forKeyedSubscript:(*kSecAttrAccessible)];
    r13 = DY_SDK_CALL(SecItemAdd, r9, 0, (*kSecAttrAccessibleAfterFirstUnlock), (*kSecAttrAccessible));
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3aac94;
    return arg0;

label_0x3aac94: ;

label_0x3aac14: ;
label_0x3aac74: ;
label_0x3aac7c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIWorkDataAPIConfigVC

@implementation DIWorkDataAPIConfigVC

// [0x3a8d50..0x3a8ff4]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = [self setDimView:r7];
    r9 = [self dimView];
    r10 = [(id)r9 setAutoresizingMask:18];
    r11 = [UIColor colorWithWhite:18 alpha:v3];
    r12 = [self dimView];
    r13 = [(id)r12 setBackgroundColor:r11];
    r14 = [self dimView];
    r15 = [(id)r14 setAlpha:0.0];
    r16 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDimTap:)];
    r17 = [(id)r16 setDelegate:self];
    r18 = [self dimView];
    r19 = [(id)r18 addGestureRecognizer:r16];
    r20 = [self view];
    r21 = [self dimView];
    r22 = [(id)r20 addSubview:r21];
    r23 = [[UIVisualEffectView alloc] initWithEffect:0];
    r24 = [self setCardGlass:r23];
    r25 = [self cardGlass];
    r26 = [(id)r25 setAlpha:0.0];
    r27 = [self view];
    r28 = [self cardGlass];
    r29 = [(id)r27 addSubview:r28];
    r30 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.46, d2, d3)];
    r31 = [self setCardHost:r30];
    r32 = [UIColor clearColor];
    r33 = [self cardHost];
    r34 = [(id)r33 setBackgroundColor:r32];
    r35 = [self cardGlass];
    r36 = [(id)r35 contentView];
    r37 = [self cardHost];
    r38 = [(id)r36 addSubview:r37];
    r39 = [self buildContent];
    r40 = NSNotificationCenter.defaultCenter;
    r41 = [(id)r40 addObserver:self selector:@selector(onKeyboardChange:) name:(*UIKeyboardWillChangeFrameNotification) object:0];
    r42 = NSNotificationCenter.defaultCenter;
    r43 = [(id)r42 addObserver:self selector:@selector(onKeyboardHide:) name:(*UIKeyboardWillHideNotification) object:0];
    return;
}

// [0x3a8ff4..0x3a9044]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x3a9044..0x3a9088]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2;
    r1 = shouldReceiveTouch.view;
    r2 = [self dimView];
    return (r1 == r2);
}

// [0x3a9088..0x3a910c]
- (void)handleDimTap:(id)handleDimTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self keyField];
    r2 = [(id)r1 isFirstResponder];
    if (!r2) goto label_0x3a90bc;
    goto label_0x3a90e0;

label_0x3a90bc: ;
    r3 = [self urlField];
    r4 = [(id)r3 isFirstResponder];
    if (!r4) goto label_0x3a9100;

label_0x3a90e0: ;
    r5 = [self view];
    r6 = [(id)r5 endEditing:1];
    return;
    [(id)r5 dismissWithSaved:0];
    return;

label_0x3a9100: ;
    return;
}

// [0x3a910c..0x3a91c8]
- (void)onKeyboardChange:(id)onKeyboardChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v3, v30;
    r1 = [onKeyboardChange userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, v30, (*UIKeyboardFrameEndUserInfoKey));
    r7 = DY_SDK_CALL(CGRectGetMinY, r6, v30, (*UIKeyboardFrameEndUserInfoKey));
    r8 = [self setKeyboardLift:(*UIKeyboardFrameEndUserInfoKey)];
    r9 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x3a91c8..0x3a920c]
- (void)onKeyboardHide:(id)onKeyboardHide {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v3;
    r1 = [self setKeyboardLift:onKeyboardHide];
    r2 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x3a920c..0x3a9f40] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)buildContent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157;
    DYVal local_0x80, local_0xb8, local_0xc8, local_0xd8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v4, v5;
    r1 = [self view];
    r2 = hook_or_fn_0x457224(r1, v30);
    if (!(r2 & 1)) goto label_0x3a9344;
    r3 = [UIColor whiteColor];
    r4 = [UIColor colorWithWhite:v2 alpha:v3];
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r6 = [UIColor colorWithWhite:v2 alpha:v3];
    r7 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = [UIColor whiteColor];
    r9 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x3a9438;

label_0x3a9344: ;
    r10 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r11 = [UIColor colorWithWhite:v2 alpha:v3];
    r12 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r13 = [UIColor colorWithWhite:v2 alpha:v3];
    r14 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r15 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r16 = [UIColor whiteColor];

label_0x3a9438: ;
    r17 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r18 = UIScreen.mainScreen;
    r19 = [(id)r18 bounds];
    r20 = DY_SDK_CALL(CGRectGetWidth, r19);
    r21 = [[UIView alloc] initWithFrame:CGRectMake(20, 25, 3.5, 18)];
    r22 = [(id)r21 layer];
    r23 = [(id)r22 setCornerRadius:1.75];
    r24 = [(id)r21 setClipsToBounds:1];
    r25 = CAGradientLayer.layer;
    r26 = [(id)r21 bounds];
    r27 = [(id)r25 setFrame:CGRectMake(1.75, 25, 3.5, 18)];
    r28 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r29 = [(id)r28 CGColor];
    r30 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r31 = [(id)r30 CGColor];
    r32 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r33 = [(id)r32 CGColor];
    r34 = [NSArray arrayWithObjects:(v29 - 0xb8) count:3];
    r35 = [(id)r25 setColors:r34];
    r36 = [(id)r25 setStartPoint:r34];
    r37 = [(id)r25 setEndPoint:r34];
    r38 = [(id)r21 layer];
    r39 = [(id)r38 addSublayer:r25];
    r40 = [self cardHost];
    r41 = [(id)r40 addSubview:r21];
    r42 = [[UILabel alloc] initWithFrame:CGRectMake(30, 22, (((0.94 + -36) + -40) + -10), 24)];
    r43 = [(id)r42 setText:@"精确播放量 · 解析接口配置"];
    r44 = [UIFont systemFontOfSize:@"精确播放量 · 解析接口配置" weight:3];
    r45 = [(id)r42 setFont:r44];
    r46 = [(id)r42 setTextColor:r10];
    r47 = [self cardHost];
    r48 = [(id)r47 addSubview:r42];
    r49 = [[UILabel alloc] initWithFrame:CGRectMake(20, (*UIFontWeightBold), (((0.94 + -36) + -40) + -10), 0.0)];
    r50 = [(id)r49 setText:@"只需填入 1 个 TikHub API Key 即可自动查真实播放量（内置官方 + 国内镜像双线路，接口 URL 留空即可）。\n\n如需使用自建/其他第三方接口，也可在第二栏填写自定义 URL。"];
    r51 = [UIFont systemFontOfSize:@"只需填入 1 个 TikHub API Key 即可自动查真实播放量（内置官方 + 国内镜像双线路，接口 URL 留空即可）。\n\n如需使用自建/其他第三方接口，也可在第二栏填写自定义 URL。" weight:3];
    r52 = [(id)r49 setFont:r51];
    r53 = [(id)r49 setTextColor:r11];
    r54 = [(id)r49 setNumberOfLines:0];
    r55 = [(id)r49 sizeThatFits:0];
    r56 = [(id)r49 setFrame:CGRectMake(20, 200, (((0.94 + -36) + -40) + -10), 0.0)];
    r57 = [self cardHost];
    r58 = [(id)r57 addSubview:r49];
    r59 = [[UIView alloc] initWithFrame:CGRectMake(20, 200, (((0.94 + -36) + -40) + -10), 88)];
    r60 = [(id)r59 setBackgroundColor:r12];
    r61 = [(id)r59 layer];
    r62 = [(id)r61 setCornerRadius:15];
    r63 = [(id)r59 layer];
    r64 = [(id)r63 setCornerCurve:(*kCACornerCurveContinuous)];
    r65 = [(id)r59 layer];
    r66 = [(id)r65 setBorderWidth:0.7];
    r67 = [(id)r13 CGColor];
    r68 = [(id)r59 layer];
    r69 = [(id)r68 setBorderColor:r67];
    r70 = [(id)r59 setClipsToBounds:1];
    r71 = [self cardHost];
    r72 = [(id)r71 addSubview:r59];
    r73 = NSUserDefaults.standardUserDefaults;
    r74 = [[UITextField alloc] initWithFrame:CGRectMake(14, 0.0, (((0.94 + -36) + -40) + -10), 88)];
    r75 = [self setKeyField:r74];
    r76 = [UIFont systemFontOfSize:r74 weight:3];
    r77 = [self keyField];
    r78 = [(id)r77 setFont:r76];
    r79 = [self keyField];
    r80 = [(id)r79 setTextColor:r10];
    r81 = [self keyField];
    r82 = [(id)r81 setTintColor:r10];
    r83 = [self keyField];
    r84 = [(id)r83 setClearButtonMode:1];
    r85 = [self keyField];
    r86 = [(id)r85 setAutocorrectionType:1];
    r87 = [self keyField];
    r88 = [(id)r87 setAutocapitalizationType:0];
    r89 = [self keyField];
    r90 = [(id)r89 setReturnKeyType:4];
    r91 = [self keyField];
    r92 = [(id)r91 setDelegate:self];
    r93 = [(id)r73 stringForKey:@"DYInsWorkDataAPIKey"];
    r94 = [self keyField];
    r95 = [(id)r94 setText:((r93 == 0) ? @"" : r93)];
    r96 = [(id)r11 colorWithAlphaComponent:((r93 == 0) ? @"" : r93)];
    r97 = [UIFont systemFontOfSize:13.5];
    r98 = [NSDictionary dictionaryWithObjects:(v29 - 0xc8) forKeys:&local_0xd8 count:2];
    r99 = [[NSAttributedString alloc] initWithString:@"TikHub API Key（只填此项即可）" attributes:r98];
    r100 = [self keyField];
    r101 = [(id)r100 setAttributedPlaceholder:r99];
    r102 = [self keyField];
    r103 = [(id)r59 addSubview:r102];
    r104 = [[UIView alloc] initWithFrame:CGRectMake(12, 0.0, (((0.94 + -36) + -40) + -24), 0.5)];
    r105 = [(id)r104 setBackgroundColor:r13];
    r106 = [(id)r59 addSubview:r104];
    r107 = [[UITextField alloc] initWithFrame:CGRectMake(14, 44.5, (((0.94 + -36) + -40) + -24), 43.5)];
    r108 = [self setUrlField:r107];
    r109 = [UIFont systemFontOfSize:r107 weight:r98];
    r110 = [self urlField];
    r111 = [(id)r110 setFont:r109];
    r112 = [self urlField];
    r113 = [(id)r112 setTextColor:r10];
    r114 = [self urlField];
    r115 = [(id)r114 setTintColor:r10];
    r116 = [self urlField];
    r117 = [(id)r116 setClearButtonMode:1];
    r118 = [self urlField];
    r119 = [(id)r118 setKeyboardType:3];
    r120 = [self urlField];
    r121 = [(id)r120 setAutocorrectionType:1];
    r122 = [self urlField];
    r123 = [(id)r122 setAutocapitalizationType:0];
    r124 = [self urlField];
    r125 = [(id)r124 setReturnKeyType:9];
    r126 = [self urlField];
    r127 = [(id)r126 setDelegate:self];
    r128 = [(id)r73 stringForKey:@"DYInsWorkDataAPIURL"];
    r129 = [self urlField];
    r130 = [(id)r129 setText:((r128 == 0) ? @"" : r128)];
    r131 = [(id)r11 colorWithAlphaComponent:((r128 == 0) ? @"" : r128)];
    r132 = [UIFont systemFontOfSize:13.5];
    r133 = [NSDictionary dictionaryWithObjects:&local_0xc8 forKeys:&local_0xb8 count:2];
    r134 = [[NSAttributedString alloc] initWithString:@"自定义接口 URL（选填，留空默认 TikHub）" attributes:r133];
    r135 = [self urlField];
    r136 = [(id)r135 setAttributedPlaceholder:r134];
    r137 = [self urlField];
    r138 = [(id)r59 addSubview:r137];
    r139 = (&local_0x80[0x10])(&local_0x80, @"获取 TikHub Key（打开官网）", @"key.fill", r14);
    r140 = [(id)r139 setFrame:CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5)];
    r141 = [self cardHost];
    r142 = [(id)r141 addSubview:r139];
    r143 = (&local_0x80[0x10])(&local_0x80, @"保存并立即查询", 0, r14);
    r144 = [(id)r143 setFrame:CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5)];
    r145 = [self cardHost];
    r146 = [(id)r145 addSubview:r143];
    r147 = (&local_0x80[0x10])(&local_0x80, @"清空配置", 0, r14);
    r148 = [(id)r147 setFrame:CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5)];
    r149 = [self cardHost];
    r150 = [(id)r149 addSubview:r147];
    r151 = (&local_0x80[0x10])(&local_0x80, @"取消", 0, r14);
    r152 = [(id)r151 setFrame:CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5)];
    r153 = [self cardHost];
    r154 = [(id)r153 addSubview:r151];
    r155 = [self cardHost];
    r156 = [(id)r155 setFrame:CGRectMake(0.0, 0.0, (((0.94 + -36) + -40) + -24), 43.5)];
    r157 = [self applyThemeGlassWithSize:r151];
    if ((*stack_chk_guard) != 0x404f000000000000) goto label_0x3a9f3c;
    return;

label_0x3a9f3c: ;
    return;
}

// [0x3a9f40..0x3aa140]
- (void)applyThemeGlassWithSize:(CGSize)size {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = [self view];
    r2 = hook_or_fn_0x457224(r1, v30, size);
    r3 = [self cardGlass];
    r4 = [(id)r3 setBounds:size];
    r5 = [self cardGlass];
    r6 = [(id)r5 setEffect:0];
    if (!r2) goto label_0x3a9fdc;
    goto label_0x3a9fec;

label_0x3a9fdc: ;

label_0x3a9fec: ;
    r7 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = [self cardGlass];
    r9 = [(id)r8 setBackgroundColor:r7];
    r10 = [self cardGlass];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setCornerRadius:26];
    r13 = [self cardGlass];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setCornerCurve:(*kCACornerCurveContinuous)];
    r16 = [self cardGlass];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 setBorderWidth:0.7];
    if (!r2) goto label_0x3aa0c4;
    goto label_0x3aa0cc;

label_0x3aa0c4: ;

label_0x3aa0cc: ;
    r19 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r20 = [(id)r19 CGColor];
    r21 = [self cardGlass];
    r22 = [(id)r21 layer];
    r23 = [(id)r22 setBorderColor:r20];
    r24 = [self cardGlass];
    r25 = [(id)r24 setClipsToBounds:1];
    [self layoutCard];
    return;
}

// [0x3aa140..0x3aa20c]
- (void)layoutCard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = [self cardHost];
    r4 = [(id)r3 bounds];
    r5 = [self keyboardLift];
    r6 = [self cardGlass];
    r7 = [(id)r6 setFrame:CGRectMake(36, d1, d2, d3)];
    r8 = [self cardGlass];
    r9 = [(id)r8 bounds];
    r10 = [self cardHost];
    r11 = [(id)r10 setFrame:CGRectMake(36, d1, d2, d3)];
    return;
}

// [0x3aa20c..0x3aa2ac]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self layoutCard];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, @selector(viewDidAppear:), viewDidAppear);
    r4 = [self cardGlass];
    r5 = [(id)r4 setTransform:&local_0x30];
    r6 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x3aa2ac..0x3aa310]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1, r2, r3, r4;
    r1 = [self keyField];
    if (textFieldShouldReturn == r1) goto label_0x3aa2e8;
    r2 = [textFieldShouldReturn resignFirstResponder];
    goto label_0x3aa300;

label_0x3aa2e8: ;
    r3 = [self urlField];
    r4 = [(id)r3 becomeFirstResponder];
    return 1;

label_0x3aa300: ;
    return (BOOL)DYVal();
}

// [0x3aa310..0x3aa368]
- (void)handleOpenTikHub {
    DYVal r1, r2, r3;
    r1 = [NSURL URLWithString:@"https://user.tikhub.io"];
    if (!r1) goto label_0x3aa35c;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 openURL:r1 options:NSDictionary0__struct completionHandler:0];

label_0x3aa35c: ;
    return;
}

// [0x3aa368..0x3aa544] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)handleSaveAndQuery {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self keyField];
    r4 = [(id)r3 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [self urlField];
    r8 = [(id)r7 text];
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [(id)r8 stringByTrimmingCharactersInSet:r9];
    r11 = NSUserDefaults.standardUserDefaults;
    r12 = [((r6 == 0) ? @"" : r6) length];
    if (!r12) goto label_0x3aa48c;
    r13 = [(id)r11 setObject:((r6 == 0) ? @"" : r6) forKey:@"DYInsWorkDataAPIKey"];
    goto label_0x3aa494;
    r14 = [(id)r11 removeObjectForKey:@"DYInsWorkDataAPIKey"];
    r15 = [((r10 == 0) ? @"" : r10) length];
    if (!r15) goto label_0x3aa4b0;
    r16 = [(id)r11 setObject:((r10 == 0) ? @"" : r10) forKey:@"DYInsWorkDataAPIURL"];
    goto label_0x3aa4b8;
    r17 = [(id)r11 removeObjectForKey:@"DYInsWorkDataAPIURL"];

label_0x3aa4b8: ;
    r18 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIKey");
    r19 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIURL");
    r20 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r21 = [(id)r20 impactOccurred];
    r22 = [((r6 == 0) ? @"" : r6) length];
    if (r22) goto label_0x3aa504;
    r23 = [((r10 == 0) ? @"" : r10) length];

label_0x3aa504: ;
    r24 = [self targetScene];
    r25 = hook_or_fn_0x3aaaf4(((r23 == 0) ? @"已清空配置" : @"接口配置已保存"), 2, r24);
    r26 = [self dismissWithSaved:1];
    return;

label_0x3aa48c: ;
label_0x3aa494: ;
label_0x3aa4b0: ;
    return;
}

// [0x3aa544..0x3aa650] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)handleClearConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 removeObjectForKey:@"DYInsWorkDataAPIKey"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 removeObjectForKey:@"DYInsWorkDataAPIURL"];
    r7 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIKey", @"DYInsWorkDataAPIURL");
    r8 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIURL", @"DYInsWorkDataAPIURL");
    r9 = [self keyField];
    r10 = [(id)r9 setText:@""];
    r11 = [self urlField];
    r12 = [(id)r11 setText:@""];
    r13 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r14 = [(id)r13 impactOccurred];
    r15 = [self targetScene];
    r16 = hook_or_fn_0x3aaaf4(@"已清空作品数据接口配置", 2, r15);
    [self dismissWithSaved:1];
    return;
}

// [0x3aa650..0x3aa684]
- (void)handleCancel {
    DYVal r1, r2;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    [self dismissWithSaved:0];
    return;
}

// [0x3aa684..0x3aa758]
- (void)dismissWithSaved:(BOOL)saved {
    DYVal r1, r2, r3, r4;
    DYVal local_0x38, local_0x8;
    DYVal v4;
    if (!saved) goto label_0x3aa6c4;
    r1 = [self onSaved];
    r2 = [(id)r1 copy];
    goto label_0x3aa6c8;

label_0x3aa6c4: ;

label_0x3aa6c8: ;
    r3 = [self previousKeyWindow];
    r4 = [UIView animateWithDuration:&local_0x38 animations:&local_0x8 completion:v4];
    return;
}

// [0x3aa758..0x3aa774]
- (id)targetScene {
    return self->_targetScene;
}

// [0x3aa774..0x3aa784]
- (void)setTargetScene:(id)targetScene {
    self->_targetScene = targetScene;
    return;
}

// [0x3aa784..0x3aa7a0]
- (id)previousKeyWindow {
    return self->_previousKeyWindow;
}

// [0x3aa7a0..0x3aa7b0]
- (void)setPreviousKeyWindow:(id)previousKeyWindow {
    self->_previousKeyWindow = previousKeyWindow;
    return;
}

// [0x3aa7b0..0x3aa7bc]
- (id /* block */)onSaved {
    return self->_onSaved;
}

// [0x3aa7bc..0x3aa7c8]
- (void)setOnSaved:(id /* block */)onSaved {
    self->_onSaved = onSaved;
    return;
}

// [0x3aa7c8..0x3aa7d4]
- (id)dimView {
    return self->_dimView;
}

// [0x3aa7d4..0x3aa800]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x3aa800..0x3aa80c]
- (id)cardGlass {
    return self->_cardGlass;
}

// [0x3aa80c..0x3aa838]
- (void)setCardGlass:(id)cardGlass {
    self->_cardGlass = cardGlass;
    return;
}

// [0x3aa838..0x3aa844]
- (id)cardHost {
    return self->_cardHost;
}

// [0x3aa844..0x3aa870]
- (void)setCardHost:(id)cardHost {
    self->_cardHost = cardHost;
    return;
}

// [0x3aa870..0x3aa87c]
- (id)keyField {
    return self->_keyField;
}

// [0x3aa87c..0x3aa8a8]
- (void)setKeyField:(id)keyField {
    self->_keyField = keyField;
    return;
}

// [0x3aa8a8..0x3aa8b4]
- (id)urlField {
    return self->_urlField;
}

// [0x3aa8b4..0x3aa8e0]
- (void)setUrlField:(id)urlField {
    self->_urlField = urlField;
    return;
}

// [0x3aa8e0..0x3aa8ec]
- (double)keyboardLift {
    return self->_keyboardLift;
}

// [0x3aa8ec..0x3aa8f8]
- (void)setKeyboardLift:(double)keyboardLift {
    self->_keyboardLift = keyboardLift;
    return;
}

// [0x3aa8f8..0x3aa940]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
