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
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(cardGlass));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(cardGlass));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    return r6;
}

// [0x3aa9ac..0x3aaa1c]
DYVal hook_or_fn_0x3aa9ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!g_data_0x88bc48) goto label_0x3aa9e8;
    r1 = DYMsg(g_data_0x88bc48, @selector(setAllowKeyInput:), 0);
    r2 = DYMsg(g_data_0x88bc48, @selector(setHidden:), 1);
    r3 = DYMsg(g_data_0x88bc48, @selector(setRootViewController:), 0);
    g_data_0x88bc48 = 0;

label_0x3aa9e8: ;
    if (!arg0[0x20]) goto label_0x3aaa00;
    r4 = DYMsg(arg0[0x20], @selector(isHidden));
    if ((r4 & 1)) goto label_0x3aaa00;
    r5 = DYMsg(arg0[0x20], @selector(makeKeyWindow));

label_0x3aaa00: ;
    if (!arg0[0x28]) goto label_0x3aaa14;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x3aaa14: ;
    return v0;
}

// [0x3aaa1c..0x3aaaf4] // Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x3aaa1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3aaae8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), arg0);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg0, arg3);
    if (!(r5 & 1)) goto label_0x3aaa90;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r6);
    goto label_0x3aaa98;

label_0x3aaa90: ;
    r8 = DYMsg(@"", @selector(length));
    r9 = hook_or_fn_0x3aab5c(arg0, ((r8 == 0) ? DYVal(0 ) : DYVal(@"")));
    r10 = hook_or_fn_0x3aac98(r9, ((r8 == 0) ? DYVal(0 ) : DYVal(@"")));
    r11 = DYMsg(@"", @selector(length));
    if (!r11) goto label_0x3aaacc;
    r12 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), @"", arg0);
    goto label_0x3aaad4;
    r13 = DYMsg(r10, @selector(removeObjectForKey:), arg0);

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
    r1 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), arg0);
    r3 = DYMsg(r1, @selector(setSubtitle:), 0);
    r4 = DYMsg(r1, @selector(setTone:), arg1);
    r5 = hook_or_fn_0x02e570(r1, arg2, @"di_work_data", arg3);
    return arg2;
}

// [0x3aab5c..0x3aac98] // Refs: NSCharacterSet, NSDictionary, NSString
DYVal hook_or_fn_0x3aab5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3aac7c;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r3 = DYCallSDK(SecItemDelete, r2, arg1, &local_0x20, &local_0x8);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg1, r4, &local_0x20, &local_0x8);
    if (!(r5 & 1)) goto label_0x3aac0c;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r6);
    goto label_0x3aac14;

label_0x3aac0c: ;
    r8 = DYMsg(@"", @selector(length));
    if (!r8) goto label_0x3aac74;
    r9 = DYMsg(r2, @selector(mutableCopy));
    r10 = DYMsg(@"", @selector(dataUsingEncoding:), 4);
    r11 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r10, DYVal(kSecValueData));
    r12 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), DYVal(kSecAttrAccessibleAfterFirstUnlock), DYVal(kSecAttrAccessible));
    r13 = DYCallSDK(SecItemAdd, r9, 0, DYVal(kSecAttrAccessibleAfterFirstUnlock), DYVal(kSecAttrAccessible));
    if (stack_chk_guard != stack_chk_guard) goto label_0x3aac94;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIWorkDataAPIConfigVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYMsg(self, @selector(setDimView:), r7);
    r9 = DYMsg(self, @selector(dimView));
    r10 = DYMsg(r9, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r12 = DYMsg(self, @selector(dimView));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r11);
    r14 = DYMsg(self, @selector(dimView));
    r15 = DYMsg(r14, @selector(setAlpha:), 0.0);
    r16 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleDimTap:));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(self, @selector(dimView));
    r19 = DYMsg(r18, @selector(addGestureRecognizer:), r16);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(self, @selector(dimView));
    r22 = DYMsg(r20, @selector(addSubview:), r21);
    r23 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r24 = DYMsg(self, @selector(setCardGlass:), r23);
    r25 = DYMsg(self, @selector(cardGlass));
    r26 = DYMsg(r25, @selector(setAlpha:), 0.0);
    r27 = DYMsg(self, @selector(view));
    r28 = DYMsg(self, @selector(cardGlass));
    r29 = DYMsg(r27, @selector(addSubview:), r28);
    r30 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.46, d2, d3));
    r31 = DYMsg(self, @selector(setCardHost:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r33 = DYMsg(self, @selector(cardHost));
    r34 = DYMsg(r33, @selector(setBackgroundColor:), r32);
    r35 = DYMsg(self, @selector(cardGlass));
    r36 = DYMsg(r35, @selector(contentView));
    r37 = DYMsg(self, @selector(cardHost));
    r38 = DYMsg(r36, @selector(addSubview:), r37);
    r39 = DYMsg(self, @selector(buildContent));
    r40 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r41 = DYMsg(r40, @selector(addObserver:selector:name:object:), self, @selector(onKeyboardChange:), DYVal(UIKeyboardWillChangeFrameNotification), 0);
    r42 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r43 = DYMsg(r42, @selector(addObserver:selector:name:object:), self, @selector(onKeyboardHide:), DYVal(UIKeyboardWillHideNotification), 0);
    return;
}

// [0x3a8ff4..0x3a9044]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIWorkDataAPIConfigVC")), @selector(dealloc));
    return;
}

// [0x3a9044..0x3a9088]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2;
    r1 = DYMsg(shouldReceiveTouch, @selector(view));
    r2 = DYMsg(self, @selector(dimView));
    return (r1 == r2);
}

// [0x3a9088..0x3a910c]
- (void)handleDimTap:(id)handleDimTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(keyField));
    r2 = DYMsg(r1, @selector(isFirstResponder));
    if (!r2) goto label_0x3a90bc;
    goto label_0x3a90e0;

label_0x3a90bc: ;
    r3 = DYMsg(self, @selector(urlField));
    r4 = DYMsg(r3, @selector(isFirstResponder));
    if (!r4) goto label_0x3a9100;

label_0x3a90e0: ;
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(endEditing:), 1);
    return;
    DYMsg(r5, @selector(dismissWithSaved:), 0);
    return;

label_0x3a9100: ;
    return;
}

// [0x3a910c..0x3a91c8]
- (void)onKeyboardChange:(id)onKeyboardChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v3, v30;
    r1 = DYMsg(onKeyboardChange, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, v30, DYVal(UIKeyboardFrameEndUserInfoKey));
    r7 = DYCallSDK(CGRectGetMinY, r6, v30, DYVal(UIKeyboardFrameEndUserInfoKey));
    r8 = DYMsg(self, @selector(setKeyboardLift:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r9 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x3a91c8..0x3a920c]
- (void)onKeyboardHide:(id)onKeyboardHide {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(self, @selector(setKeyboardLift:), onKeyboardHide);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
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
    r1 = DYMsg(self, @selector(view));
    r2 = hook_or_fn_0x457224(r1, v30);
    if (!(r2 & 1)) goto label_0x3a9344;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x3a9438;

label_0x3a9344: ;
    r10 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x3a9438: ;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r18 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectGetWidth, r19);
    r21 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 25, 3.5, 18));
    r22 = DYMsg(r21, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 1.75);
    r24 = DYMsg(r21, @selector(setClipsToBounds:), 1);
    r25 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r26 = DYMsg(r21, @selector(bounds));
    r27 = DYMsg(r25, @selector(setFrame:), CGRectMake(1.75, 25, 3.5, 18));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 3);
    r35 = DYMsg(r25, @selector(setColors:), r34);
    r36 = DYMsg(r25, @selector(setStartPoint:), r34);
    r37 = DYMsg(r25, @selector(setEndPoint:), r34);
    r38 = DYMsg(r21, @selector(layer));
    r39 = DYMsg(r38, @selector(addSublayer:), r25);
    r40 = DYMsg(self, @selector(cardHost));
    r41 = DYMsg(r40, @selector(addSubview:), r21);
    r42 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(30, 22, (((0.94 + -36) + -40) + -10), 24));
    r43 = DYMsg(r42, @selector(setText:), @"精确播放量 · 解析接口配置");
    r44 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"精确播放量 · 解析接口配置", 3);
    r45 = DYMsg(r42, @selector(setFont:), r44);
    r46 = DYMsg(r42, @selector(setTextColor:), r10);
    r47 = DYMsg(self, @selector(cardHost));
    r48 = DYMsg(r47, @selector(addSubview:), r42);
    r49 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, DYVal(UIFontWeightBold), (((0.94 + -36) + -40) + -10), 0.0));
    r50 = DYMsg(r49, @selector(setText:), @"只需填入 1 个 TikHub API Key 即可自动查真实播放量（内置官方 + 国内镜像双线路，接口 URL 留空即可）。\n\n如需使用自建/其他第三方接口，也可在第二栏填写自定义 URL。");
    r51 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"只需填入 1 个 TikHub API Key 即可自动查真实播放量（内置官方 + 国内镜像双线路，接口 URL 留空即可）。\n\n如需使用自建/其他第三方接口，也可在第二栏填写自定义 URL。", 3);
    r52 = DYMsg(r49, @selector(setFont:), r51);
    r53 = DYMsg(r49, @selector(setTextColor:), r11);
    r54 = DYMsg(r49, @selector(setNumberOfLines:), 0);
    r55 = DYMsg(r49, @selector(sizeThatFits:), 0);
    r56 = DYMsg(r49, @selector(setFrame:), CGRectMake(20, 200, (((0.94 + -36) + -40) + -10), 0.0));
    r57 = DYMsg(self, @selector(cardHost));
    r58 = DYMsg(r57, @selector(addSubview:), r49);
    r59 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 200, (((0.94 + -36) + -40) + -10), 88));
    r60 = DYMsg(r59, @selector(setBackgroundColor:), r12);
    r61 = DYMsg(r59, @selector(layer));
    r62 = DYMsg(r61, @selector(setCornerRadius:), 15);
    r63 = DYMsg(r59, @selector(layer));
    r64 = DYMsg(r63, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r65 = DYMsg(r59, @selector(layer));
    r66 = DYMsg(r65, @selector(setBorderWidth:), 0.7);
    r67 = DYMsg(r13, @selector(CGColor));
    r68 = DYMsg(r59, @selector(layer));
    r69 = DYMsg(r68, @selector(setBorderColor:), r67);
    r70 = DYMsg(r59, @selector(setClipsToBounds:), 1);
    r71 = DYMsg(self, @selector(cardHost));
    r72 = DYMsg(r71, @selector(addSubview:), r59);
    r73 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r74 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 0.0, (((0.94 + -36) + -40) + -10), 88));
    r75 = DYMsg(self, @selector(setKeyField:), r74);
    r76 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r74, 3);
    r77 = DYMsg(self, @selector(keyField));
    r78 = DYMsg(r77, @selector(setFont:), r76);
    r79 = DYMsg(self, @selector(keyField));
    r80 = DYMsg(r79, @selector(setTextColor:), r10);
    r81 = DYMsg(self, @selector(keyField));
    r82 = DYMsg(r81, @selector(setTintColor:), r10);
    r83 = DYMsg(self, @selector(keyField));
    r84 = DYMsg(r83, @selector(setClearButtonMode:), 1);
    r85 = DYMsg(self, @selector(keyField));
    r86 = DYMsg(r85, @selector(setAutocorrectionType:), 1);
    r87 = DYMsg(self, @selector(keyField));
    r88 = DYMsg(r87, @selector(setAutocapitalizationType:), 0);
    r89 = DYMsg(self, @selector(keyField));
    r90 = DYMsg(r89, @selector(setReturnKeyType:), 4);
    r91 = DYMsg(self, @selector(keyField));
    r92 = DYMsg(r91, @selector(setDelegate:), self);
    r93 = DYMsg(r73, @selector(stringForKey:), @"DYInsWorkDataAPIKey");
    r94 = DYMsg(self, @selector(keyField));
    r95 = DYMsg(r94, @selector(setText:), ((r93 == 0) ? DYVal(@"" ) : DYVal(r93)));
    r96 = DYMsg(r11, @selector(colorWithAlphaComponent:), ((r93 == 0) ? DYVal(@"" ) : DYVal(r93)));
    r97 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13.5);
    r98 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xc8), &local_0xd8, 2);
    r99 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"TikHub API Key（只填此项即可）", r98);
    r100 = DYMsg(self, @selector(keyField));
    r101 = DYMsg(r100, @selector(setAttributedPlaceholder:), r99);
    r102 = DYMsg(self, @selector(keyField));
    r103 = DYMsg(r59, @selector(addSubview:), r102);
    r104 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 0.0, (((0.94 + -36) + -40) + -24), 0.5));
    r105 = DYMsg(r104, @selector(setBackgroundColor:), r13);
    r106 = DYMsg(r59, @selector(addSubview:), r104);
    r107 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 44.5, (((0.94 + -36) + -40) + -24), 43.5));
    r108 = DYMsg(self, @selector(setUrlField:), r107);
    r109 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r107, r98);
    r110 = DYMsg(self, @selector(urlField));
    r111 = DYMsg(r110, @selector(setFont:), r109);
    r112 = DYMsg(self, @selector(urlField));
    r113 = DYMsg(r112, @selector(setTextColor:), r10);
    r114 = DYMsg(self, @selector(urlField));
    r115 = DYMsg(r114, @selector(setTintColor:), r10);
    r116 = DYMsg(self, @selector(urlField));
    r117 = DYMsg(r116, @selector(setClearButtonMode:), 1);
    r118 = DYMsg(self, @selector(urlField));
    r119 = DYMsg(r118, @selector(setKeyboardType:), 3);
    r120 = DYMsg(self, @selector(urlField));
    r121 = DYMsg(r120, @selector(setAutocorrectionType:), 1);
    r122 = DYMsg(self, @selector(urlField));
    r123 = DYMsg(r122, @selector(setAutocapitalizationType:), 0);
    r124 = DYMsg(self, @selector(urlField));
    r125 = DYMsg(r124, @selector(setReturnKeyType:), 9);
    r126 = DYMsg(self, @selector(urlField));
    r127 = DYMsg(r126, @selector(setDelegate:), self);
    r128 = DYMsg(r73, @selector(stringForKey:), @"DYInsWorkDataAPIURL");
    r129 = DYMsg(self, @selector(urlField));
    r130 = DYMsg(r129, @selector(setText:), ((r128 == 0) ? DYVal(@"" ) : DYVal(r128)));
    r131 = DYMsg(r11, @selector(colorWithAlphaComponent:), ((r128 == 0) ? DYVal(@"" ) : DYVal(r128)));
    r132 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13.5);
    r133 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xc8, &local_0xb8, 2);
    r134 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"自定义接口 URL（选填，留空默认 TikHub）", r133);
    r135 = DYMsg(self, @selector(urlField));
    r136 = DYMsg(r135, @selector(setAttributedPlaceholder:), r134);
    r137 = DYMsg(self, @selector(urlField));
    r138 = DYMsg(r59, @selector(addSubview:), r137);
    r139 = (DYVal(&local_0x80[0x10]))(&local_0x80, @"获取 TikHub Key（打开官网）", @"key.fill", r14);
    r140 = DYMsg(r139, @selector(setFrame:), CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5));
    r141 = DYMsg(self, @selector(cardHost));
    r142 = DYMsg(r141, @selector(addSubview:), r139);
    r143 = (DYVal(&local_0x80[0x10]))(&local_0x80, @"保存并立即查询", 0, r14);
    r144 = DYMsg(r143, @selector(setFrame:), CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5));
    r145 = DYMsg(self, @selector(cardHost));
    r146 = DYMsg(r145, @selector(addSubview:), r143);
    r147 = (DYVal(&local_0x80[0x10]))(&local_0x80, @"清空配置", 0, r14);
    r148 = DYMsg(r147, @selector(setFrame:), CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5));
    r149 = DYMsg(self, @selector(cardHost));
    r150 = DYMsg(r149, @selector(addSubview:), r147);
    r151 = (DYVal(&local_0x80[0x10]))(&local_0x80, @"取消", 0, r14);
    r152 = DYMsg(r151, @selector(setFrame:), CGRectMake(20, 44.5, (((0.94 + -36) + -40) + -24), 43.5));
    r153 = DYMsg(self, @selector(cardHost));
    r154 = DYMsg(r153, @selector(addSubview:), r151);
    r155 = DYMsg(self, @selector(cardHost));
    r156 = DYMsg(r155, @selector(setFrame:), CGRectMake(0.0, 0.0, (((0.94 + -36) + -40) + -24), 43.5));
    r157 = DYMsg(self, @selector(applyThemeGlassWithSize:), r151);
    if (stack_chk_guard != 0x404f000000000000) goto label_0x3a9f3c;
    return;

label_0x3a9f3c: ;
    return;
}

// [0x3a9f40..0x3aa140]
- (void)applyThemeGlassWithSize:(CGSize)size {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = DYMsg(self, @selector(view));
    r2 = hook_or_fn_0x457224(r1, v30, size);
    r3 = DYMsg(self, @selector(cardGlass));
    r4 = DYMsg(r3, @selector(setBounds:), size);
    r5 = DYMsg(self, @selector(cardGlass));
    r6 = DYMsg(r5, @selector(setEffect:), 0);
    if (!r2) goto label_0x3a9fdc;
    goto label_0x3a9fec;

label_0x3a9fdc: ;

label_0x3a9fec: ;
    r7 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(self, @selector(cardGlass));
    r9 = DYMsg(r8, @selector(setBackgroundColor:), r7);
    r10 = DYMsg(self, @selector(cardGlass));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 26);
    r13 = DYMsg(self, @selector(cardGlass));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r16 = DYMsg(self, @selector(cardGlass));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderWidth:), 0.7);
    if (!r2) goto label_0x3aa0c4;
    goto label_0x3aa0cc;

label_0x3aa0c4: ;

label_0x3aa0cc: ;
    r19 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(self, @selector(cardGlass));
    r22 = DYMsg(r21, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderColor:), r20);
    r24 = DYMsg(self, @selector(cardGlass));
    r25 = DYMsg(r24, @selector(setClipsToBounds:), 1);
    DYMsg(self, @selector(layoutCard));
    return;
}

// [0x3aa140..0x3aa20c]
- (void)layoutCard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(self, @selector(cardHost));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYMsg(self, @selector(keyboardLift));
    r6 = DYMsg(self, @selector(cardGlass));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(36, d1, d2, d3));
    r8 = DYMsg(self, @selector(cardGlass));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYMsg(self, @selector(cardHost));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(36, d1, d2, d3));
    return;
}

// [0x3aa20c..0x3aa2ac]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIWorkDataAPIConfigVC")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(layoutCard));
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, @selector(viewDidAppear:), viewDidAppear);
    r4 = DYMsg(self, @selector(cardGlass));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x30);
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x3aa2ac..0x3aa310]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(keyField));
    if (textFieldShouldReturn == r1) goto label_0x3aa2e8;
    r2 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    goto label_0x3aa300;

label_0x3aa2e8: ;
    r3 = DYMsg(self, @selector(urlField));
    r4 = DYMsg(r3, @selector(becomeFirstResponder));
    return 1;

label_0x3aa300: ;
    return (BOOL)DYVal();
}

// [0x3aa310..0x3aa368]
- (void)handleOpenTikHub {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://user.tikhub.io");
    if (!r1) goto label_0x3aa35c;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(openURL:options:completionHandler:), r1, NSDictionary0__struct, 0);

label_0x3aa35c: ;
    return;
}

// [0x3aa368..0x3aa544] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)handleSaveAndQuery {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(keyField));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(self, @selector(urlField));
    r8 = DYMsg(r7, @selector(text));
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg(r8, @selector(stringByTrimmingCharactersInSet:), r9);
    r11 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r12 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(length));
    if (!r12) goto label_0x3aa48c;
    r13 = DYMsg(r11, @selector(setObject:forKey:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @"DYInsWorkDataAPIKey");
    goto label_0x3aa494;
    r14 = DYMsg(r11, @selector(removeObjectForKey:), @"DYInsWorkDataAPIKey");
    r15 = DYMsg(((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), @selector(length));
    if (!r15) goto label_0x3aa4b0;
    r16 = DYMsg(r11, @selector(setObject:forKey:), ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), @"DYInsWorkDataAPIURL");
    goto label_0x3aa4b8;
    r17 = DYMsg(r11, @selector(removeObjectForKey:), @"DYInsWorkDataAPIURL");

label_0x3aa4b8: ;
    r18 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIKey");
    r19 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIURL");
    r20 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r21 = DYMsg(r20, @selector(impactOccurred));
    r22 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(length));
    if (r22) goto label_0x3aa504;
    r23 = DYMsg(((r10 == 0) ? DYVal(@"" ) : DYVal(r10)), @selector(length));

label_0x3aa504: ;
    r24 = DYMsg(self, @selector(targetScene));
    r25 = hook_or_fn_0x3aaaf4(((r23 == 0) ? DYVal(@"已清空配置" ) : DYVal(@"接口配置已保存")), 2, r24);
    r26 = DYMsg(self, @selector(dismissWithSaved:), 1);
    return;

label_0x3aa48c: ;
label_0x3aa494: ;
label_0x3aa4b0: ;
    return;
}

// [0x3aa544..0x3aa650] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)handleClearConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"DYInsWorkDataAPIKey");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(removeObjectForKey:), @"DYInsWorkDataAPIURL");
    r7 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIKey", @"DYInsWorkDataAPIURL");
    r8 = hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIURL", @"DYInsWorkDataAPIURL");
    r9 = DYMsg(self, @selector(keyField));
    r10 = DYMsg(r9, @selector(setText:), @"");
    r11 = DYMsg(self, @selector(urlField));
    r12 = DYMsg(r11, @selector(setText:), @"");
    r13 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r14 = DYMsg(r13, @selector(impactOccurred));
    r15 = DYMsg(self, @selector(targetScene));
    r16 = hook_or_fn_0x3aaaf4(@"已清空作品数据接口配置", 2, r15);
    DYMsg(self, @selector(dismissWithSaved:), 1);
    return;
}

// [0x3aa650..0x3aa684]
- (void)handleCancel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    DYMsg(self, @selector(dismissWithSaved:), 0);
    return;
}

// [0x3aa684..0x3aa758]
- (void)dismissWithSaved:(BOOL)saved {
    DYVal r1, r2, r3, r4;
    DYVal local_0x38, local_0x8;
    DYVal v4;
    if (!saved) goto label_0x3aa6c4;
    r1 = DYMsg(self, @selector(onSaved));
    r2 = DYMsg(r1, @selector(copy));
    goto label_0x3aa6c8;

label_0x3aa6c4: ;

label_0x3aa6c8: ;
    r3 = DYMsg(self, @selector(previousKeyWindow));
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x38, &local_0x8, v4);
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


@end
