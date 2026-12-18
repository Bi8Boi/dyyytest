// ============================================================================
//  DIDonateSheetViewController.mm
//  Subsystem : DI / Settings
//  Hierarchy : DIDonateSheetViewController : UIViewController <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x886e70 | Instance Size: 80 bytes
//  Members   : 9 ivars, 13 properties, 28 methods, 10 helper/hook funcs
//  Pref Keys : DYInsFeedbackDeviceID, DYInsMutePluginUpdate
//  Class Refs: DAITheme, NSBundle, NSCharacterSet, NSData, NSDictionary, NSError, NSJSONSerialization, NSMutableData (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x362e68..0x362f00]
DYVal hook_or_fn_0x362e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x20), @selector(account));
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(isEqual:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    if (!(r3 & 1)) goto label_0x362ec8;
    return *(arg0 + 0x20);
    r4 = DYMsg(*(arg0 + 0x20), @selector(presentedViewController));
    r5 = DYMsg(r4, @selector(dismissViewControllerAnimated:completion:), 0, 0);
    r6 = DYMsg(*(arg0 + 0x20), @selector(reload));
    return *(arg0 + 0x20);

label_0x362ec8: ;
    return (DYVal)DYVal();
}

// [0x364250..0x3642bc]
DYVal hook_or_fn_0x364250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(cardView));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(cardView));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    return r6;
}

// [0x3642bc..0x3642c0]
DYVal hook_or_fn_0x3642bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(dismissViewControllerAnimated:completion:), 0, 0);
}

// [0x3642c0..0x364390] // Refs: NSMutableData
DYVal hook_or_fn_0x3642c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x36437c;
    r3 = DYMsg(r1, @selector(length));
    r4 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithLength:), r3);
    r5 = DYMsg(r1, @selector(bytes));
    r6 = DYMsg(r4, @selector(mutableBytes));
    r7 = DYMsg(r1, @selector(length));
    if (0 >= r7) goto label_0x36435c;
    r6[0] = r5[0];
    goto label_0x364338;
    r8 = DYMsg(r4, @selector(base64EncodedStringWithOptions:), 0);
    return ((r8 == 0) ? DYVal(@"" ) : DYVal(r8));

label_0x364338: ;
label_0x36435c: ;
label_0x36437c: ;
    return (DYVal)DYVal();
}

// [0x364390..0x364448] // Refs: NSString
DYVal hook_or_fn_0x364390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x7;
    DYVal stack_chk_guard, v0, v8, v9;
    if (!arg0) goto label_0x364428;

label_0x3643c4: ;
    if (arg1 == v8) goto label_0x3643ec;
    v9[v8] = v0[v8];
    goto label_0x3643c4;

label_0x3643ec: ;
    (&local_0x7)[arg1] = 0;
    r1 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithBytes:length:encoding:), &local_0x7, arg1, 4);
    r2 = DYCallSDK(bzero, &local_0x7, 129, &local_0x7, arg1);

label_0x364428: ;
    if (stack_chk_guard != v8) goto label_0x364444;
    return ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));

label_0x364444: ;
    return (DYVal)DYVal();
}

// [0x364448..0x364560]
DYVal hook_or_fn_0x364448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(arg0[0x20], @selector(submitBtn));
    r2 = DYMsg(r1, @selector(setEnabled:), 1);
    r3 = DYMsg(arg0[0x20], @selector(submitBtn));
    r4 = DYMsg(r3, @selector(setTitle:forState:), @"提交支付宝口令", 0);
    if (arg2) goto label_0x364548;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"ok");
    r6 = DYCallSDK(objc_opt_respondsToSelector, r5, @selector(boolValue), @"ok", 0);
    if (!(r6 & 1)) goto label_0x364544;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"ok");
    r8 = DYMsg(r7, @selector(boolValue));
    if (!r8) goto label_0x364548;
    r9 = DYMsg(arg0[0x20], @selector(codeField));
    r10 = DYMsg(r9, @selector(setText:), @"");
    r11 = DYMsg(arg0[0x20], @selector(noteField));
    r12 = DYMsg(r11, @selector(setText:), @"");
    r13 = DYMsg(arg0[0x20], @selector(dismissSheet));
    goto label_0x364550;

label_0x364548: ;

label_0x364550: ;
    r14 = hook_or_fn_0x364ce0();
    return arg1;

label_0x364544: ;
    return (DYVal)DYVal();
}

// [0x364560..0x364958] // Keys: DYInsFeedbackDeviceID | Refs: NSBundle, NSDictionary, NSError, NSJSONSerialization
DYVal hook_or_fn_0x364560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x20, local_0x58, local_0x90;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x364958(arg0, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(stringByAppendingString:), arg0);
    r3 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r2);
    r4 = DYMsg(r3, @selector(scheme));
    r5 = DYMsg(r4, @selector(lowercaseString));
    r6 = DYMsg(r5, @selector(isEqualToString:), @"https");
    if (!(r6 & 1)) goto label_0x36477c;
    r7 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r8 = DYMsg(r7, @selector(objectForInfoDictionaryKey:), @"CFBundleShortVersionString");
    r9 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r10 = DYMsg(r9, @selector(systemVersion));
    r11 = DYCallSDK(uname, &local_0x90, arg1, @"CFBundleShortVersionString", v30);
    if (r11) goto label_0x364718;
    if (!@"device_model") goto label_0x364718;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), (&local_0x90 + 0x400));

label_0x364718: ;
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(stringForKey:), @"DYInsFeedbackDeviceID");
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"DYInsFeedbackDeviceID");
    if (!(r16 & 1)) goto label_0x3647b4;
    r17 = DYMsg(r14, @selector(length));
    if (r17 < 12) goto label_0x3647b4;
    goto label_0x364884;

label_0x36477c: ;
    r18 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), DYVal(NSURLErrorDomain), -1000, 0);
    return (arg2[0x10])(arg2, 0, r18, -1000);
    goto label_0x364934;

label_0x3647b4: ;
    r19 = DYMsg(r18[0xbe8], @selector(currentDevice));
    r20 = DYMsg(r19, @selector(identifierForVendor));
    r21 = DYMsg(r20, @selector(UUIDString));
    r22 = DYMsg(r21, @selector(length));
    if (r22 > 11) goto label_0x36484c;
    r23 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r24 = DYMsg(r23, @selector(UUIDString));
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"fb_%@");
    goto label_0x36486c;

label_0x36484c: ;
    r26 = DYMsg(r25, @selector(stringWithFormat:), @"fb_%@");

label_0x36486c: ;
    r27 = DYMsg(r13, @selector(setObject:forKey:), r26, @"DYInsFeedbackDeviceID");
    r28 = hook_or_fn_0x36496c(r13, r26, @"DYInsFeedbackDeviceID");
    r29 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), r28);
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x20, 7);
    r31 = DYMsg(r30, @selector(mutableCopy));
    if (!arg1) goto label_0x3648fc;
    r32 = DYMsg(r31, @selector(addEntriesFromDictionary:), arg1);
    r33 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r31, 0, 0);
    r34 = hook_or_fn_0x3649a8(r3, r33, 1, arg2);

label_0x364934: ;
    if (stack_chk_guard != v8) goto label_0x364954;
    return arg1;

label_0x364954: ;

label_0x364884: ;
label_0x3648fc: ;
    return (DYVal)DYVal();
}

// [0x364958..0x36496c]
DYVal hook_or_fn_0x364958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x364390(0x5d3940, 21, 76, arg3);
}

// [0x36496c..0x3649a8] // Keys: DYInsMutePluginUpdate | Refs: NSUserDefaults
DYVal hook_or_fn_0x36496c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsMutePluginUpdate");
    return r2;
}

// [0x3649a8..0x364ac0] // Refs: NSMutableURLRequest
DYVal hook_or_fn_0x3649a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), arg0, 1, v30);
    r2 = DYMsg(r1, @selector(setHTTPMethod:), @"POST");
    r3 = DYMsg(r1, @selector(setHTTPShouldHandleCookies:), 0);
    r4 = DYMsg(r1, @selector(setHTTPBody:), arg1);
    r5 = DYMsg(r1, @selector(setValue:forHTTPHeaderField:), @"application/json; charset=utf-8", @"Content-Type");
    if (g_data_0x88ee90 != -1) goto label_0x364aa8;

label_0x364a2c: ;
    r6 = DYMsg(g_data_0x88ee88, @selector(dataTaskWithRequest:completionHandler:), r1, &local_0x0);
    r7 = DYMsg(r6, @selector(resume));
    return r1;

label_0x364aa8: ;
    r8 = DYCallSDK(dispatch_once, 0x88ee90, __global_block_0x364c70);
    goto label_0x364a2c;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIDonateSheetViewController

@implementation DIDonateSheetViewController

// [0x362f00..0x363b00]
- (void)viewDidLoad {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172;
    DYVal local_0x30;
    DYVal v0, v2, v3, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDonateSheetViewController")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = hook_or_fn_0x457224(r5, @selector(viewDidLoad), r2);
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
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYCallSDK(CGRectGetWidth, r22, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYCallSDK(CGRectGetHeight, r25, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r27 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((340 - d9) + -442), (((340 - d9) + -442) * 0.5), d2, 442));
    self->_cardView = r27;
    if (!r6) goto label_0x363114;
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_dimView, @selector(dismissSheet), v4, v5);
    goto label_0x363120;

label_0x363114: ;
    r29 = DYMsg(v0, @selector(whiteColor));
    r30 = DYMsg(self->_cardView, @selector(setBackgroundColor:), r29);
    r31 = DYMsg(self->_cardView, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), 22);
    r33 = DYMsg(self->_cardView, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r35 = DYMsg(self->_cardView, @selector(layer));
    r36 = DYMsg(r35, @selector(setBorderWidth:), 0.5);
    if (!r6) goto label_0x363190;
    goto label_0x363198;

label_0x363190: ;

label_0x363198: ;
    r37 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(self->_cardView, @selector(layer));
    r40 = DYMsg(r39, @selector(setBorderColor:), r38);
    r41 = DYCallSDK(CGAffineTransformMakeScale, r37, r38);
    r42 = DYMsg(self->_cardView, @selector(setTransform:), &local_0x30);
    r43 = DYMsg(self->_cardView, @selector(setAlpha:), 0.0);
    r44 = DYMsg(self, @selector(view));
    r45 = DYMsg(r44, @selector(addSubview:), self->_cardView);
    r46 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 18, (d9 + -72), 24));
    r47 = DYMsg(r46, @selector(setText:), @"自愿赞助");
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"自愿赞助", v3);
    r49 = DYMsg(r46, @selector(setFont:), r48);
    if (!r6) goto label_0x363298;
    r50 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3632c0;

label_0x363298: ;
    r51 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3632c0: ;
    r52 = DYMsg(r46, @selector(setTextColor:), r51);
    r53 = DYMsg(self->_cardView, @selector(addSubview:), r46);
    r54 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r55 = DYMsg(r54, @selector(setFrame:), CGRectMake((d9 + -46), 14, 32, d3));
    r56 = DYMsg(r54, @selector(setTitle:forState:), @"✕", 0);
    r57 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"✕", 0);
    r58 = DYMsg(r54, @selector(setTitleColor:forState:), r57, 0);
    r59 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r57, 0);
    r60 = DYMsg(r54, @selector(titleLabel));
    r61 = DYMsg(r60, @selector(setFont:), r59);
    r62 = DYMsg(r54, @selector(addTarget:action:forControlEvents:), self, @selector(dismissSheet), 64);
    r63 = DYMsg(self->_cardView, @selector(addSubview:), r54);
    r64 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 1, 32, 18));
    r65 = DYMsg(r64, @selector(setText:), @"插件免费使用，仅接受自愿赞助");
    r66 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12.5);
    r67 = DYMsg(r64, @selector(setFont:), r66);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r66, @selector(dismissSheet));
    r69 = DYMsg(r64, @selector(setTextColor:), r68);
    r70 = DYMsg(self->_cardView, @selector(addSubview:), r64);
    r71 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"微信", @"支付宝"]);
    self->_segCtrl = r71;
    r72 = DYMsg(self->_segCtrl, @selector(setFrame:), CGRectMake(20, 74, 32, 34));
    r73 = DYMsg(self->_segCtrl, @selector(setSelectedSegmentIndex:), 0);
    r74 = DYMsg(self->_segCtrl, @selector(addTarget:action:forControlEvents:), self, @selector(segChanged:), 0x1000);
    r75 = DYMsg(self->_cardView, @selector(addSubview:), self->_segCtrl);
    r76 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 74, 32, 34));
    self->_wxContainer = r76;
    r77 = DYMsg(self->_cardView, @selector(addSubview:), self->_wxContainer);
    r78 = DYMsg(self->_wxContainer, @selector(bounds));
    r79 = DYCallSDK(CGRectGetWidth, r78, self->_wxContainer, @selector(segChanged:));
    r80 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d9 + -226) * 0.5), 4, 226, 34));
    r81 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r82 = DYMsg(r80, @selector(setBackgroundColor:), r81);
    r83 = DYMsg(r80, @selector(layer));
    r84 = DYMsg(r83, @selector(setCornerRadius:), 16);
    r85 = DYMsg(r80, @selector(layer));
    r86 = DYMsg(r85, @selector(setBorderWidth:), 0.5);
    r87 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r81, @selector(segChanged:));
    r88 = DYMsg(r87, @selector(CGColor));
    r89 = DYMsg(r80, @selector(layer));
    r90 = DYMsg(r89, @selector(setBorderColor:), r88);
    r91 = DYMsg(r80, @selector(setClipsToBounds:), 1);
    r92 = DYMsg(self->_wxContainer, @selector(addSubview:), r80);
    r93 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytesNoCopy:Asset:length:freeWhenDone:), /* Embedded, Resources/asset_jpg_00_0x5cbcc0.jpg */ &kAsset_0x5cbcc0, 0x7bd9, 0);
    r94 = DYMsg(r80, @selector(bounds));
    r95 = DYCallSDK(CGRectInset, r94, /* Embedded Asset: Resources/asset_jpg_00_0x5cbcc0.jpg */ &kAsset_0x5cbcc0, 0x7bd9);
    r96 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 4, 226, 34));
    self->_qrImageView = r96;
    r97 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), r93);
    r98 = DYMsg(self->_qrImageView, @selector(setImage:), r97);
    r99 = DYMsg(self->_qrImageView, @selector(setContentMode:), 1);
    r100 = DYMsg(self->_qrImageView, @selector(setUserInteractionEnabled:), 1);
    r101 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleSaveQR:));
    r102 = DYMsg(self->_qrImageView, @selector(addGestureRecognizer:), r101);
    r103 = DYMsg(r80, @selector(addSubview:), self->_qrImageView);
    r104 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r105 = DYMsg(r104, @selector(setFrame:), CGRectMake(0.0, 246, 226, 34));
    if (!r6) goto label_0x36365c;
    r106 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x36367c;

label_0x36365c: ;
    r107 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r108 = DYMsg(r104, @selector(setBackgroundColor:), r107);
    if (!(r6 & 1)) goto label_0x3636b0;
    r109 = DYMsg(r104, @selector(setTitle:forState:), @"保存微信赞赏码", 0);
    r110 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x3636d0;

label_0x3636b0: ;
    r111 = DYMsg(r104, @selector(setTitle:forState:), @"保存微信赞赏码", 0);
    r112 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r113 = DYMsg(r104, @selector(setTitleColor:forState:), r112, 0);
    r114 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r112, 0);
    r115 = DYMsg(r104, @selector(titleLabel));
    r116 = DYMsg(r115, @selector(setFont:), r114);
    r117 = DYMsg(r104, @selector(layer));
    r118 = DYMsg(r117, @selector(setCornerRadius:), 12);
    r119 = DYMsg(r104, @selector(addTarget:action:forControlEvents:), self, @selector(saveQRToAlbum), 64);
    r120 = DYMsg(self->_wxContainer, @selector(addSubview:), r104);
    r121 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, d1, d2, d3));
    self->_aliContainer = r121;
    r122 = DYMsg(self->_aliContainer, @selector(setHidden:), 1);
    r123 = DYMsg(self->_cardView, @selector(addSubview:), self->_aliContainer);
    r124 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 18, d2, 46));
    self->_codeField = r124;
    r125 = DYMsg(self->_codeField, @selector(setPlaceholder:), @"输入支付宝红包口令");
    r126 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14.5);
    r127 = DYMsg(self->_codeField, @selector(setFont:), r126);
    if (!r6) goto label_0x3637dc;
    r128 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3637e8;

label_0x3637dc: ;
    r129 = DYMsg(v0, @selector(blackColor));
    r130 = DYMsg(self->_codeField, @selector(setTextColor:), r129);
    if (!(r6 & 1)) goto label_0x363810;
    goto label_0x363824;

label_0x363810: ;

label_0x363824: ;
    r131 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r132 = DYMsg(self->_codeField, @selector(setBackgroundColor:), r131);
    r133 = DYMsg(self->_codeField, @selector(layer));
    r134 = DYMsg(r133, @selector(setCornerRadius:), 11);
    r135 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 12, 1));
    r136 = DYMsg(self->_codeField, @selector(setLeftView:), r135);
    r137 = DYMsg(self->_codeField, @selector(setLeftViewMode:), 3);
    r138 = DYMsg(self->_codeField, @selector(setClearButtonMode:), 1);
    r139 = DYMsg(self->_codeField, @selector(setDelegate:), self);
    r140 = DYMsg(self->_aliContainer, @selector(addSubview:), self->_codeField);
    r141 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 78, 12, 46));
    self->_noteField = r141;
    r142 = DYMsg(self->_noteField, @selector(setPlaceholder:), @"备注（可选）");
    r143 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r144 = DYMsg(self->_noteField, @selector(setFont:), r143);
    if (!r6) goto label_0x363904;
    r145 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x363910;

label_0x363904: ;
    r146 = DYMsg(v0, @selector(blackColor));
    r147 = DYMsg(self->_noteField, @selector(setTextColor:), r146);
    if (!(r6 & 1)) goto label_0x363930;
    goto label_0x363940;

label_0x363930: ;

label_0x363940: ;
    r148 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r149 = DYMsg(self->_noteField, @selector(setBackgroundColor:), r148);
    r150 = DYMsg(self->_noteField, @selector(layer));
    r151 = DYMsg(r150, @selector(setCornerRadius:), 11);
    r152 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 12, 1));
    r153 = DYMsg(self->_noteField, @selector(setLeftView:), r152);
    r154 = DYMsg(self->_noteField, @selector(setLeftViewMode:), 3);
    r155 = DYMsg(self->_noteField, @selector(setDelegate:), self);
    r156 = DYMsg(self->_aliContainer, @selector(addSubview:), self->_noteField);
    r157 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_submitBtn = r157;
    r158 = DYMsg(self->_submitBtn, @selector(setFrame:), CGRectMake(0.0, 148, 12, 46));
    if (!r6) goto label_0x3639f4;
    r159 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x363a14;

label_0x3639f4: ;
    r160 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x363a14: ;
    r161 = DYMsg(self->_submitBtn, @selector(setBackgroundColor:), v0);
    r162 = DYMsg(self->_submitBtn, @selector(setTitle:forState:), @"提交支付宝口令", 0);
    if (!r6) goto label_0x363a50;
    r163 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x363a5c;

label_0x363a50: ;
    r164 = DYMsg(v0, @selector(whiteColor));
    r165 = DYMsg(self->_submitBtn, @selector(setTitleColor:forState:), r164, 0);
    r166 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r164, 0);
    r167 = DYMsg(self->_submitBtn, @selector(titleLabel));
    r168 = DYMsg(r167, @selector(setFont:), r166);
    r169 = DYMsg(self->_submitBtn, @selector(layer));
    r170 = DYMsg(r169, @selector(setCornerRadius:), 12);
    r171 = DYMsg(self->_submitBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleSubmitAlipay), 64);
    r172 = DYMsg(self->_aliContainer, @selector(addSubview:), self->_submitBtn);
    return;

label_0x363120: ;
label_0x36367c: ;
label_0x3636d0: ;
label_0x3637e8: ;
label_0x363910: ;
label_0x363a5c: ;
    return;
}

// [0x363b00..0x363b6c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDonateSheetViewController")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x363b6c..0x363be8]
- (void)segChanged:(id)segChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(segChanged, @selector(selectedSegmentIndex));
    r4 = DYMsg(self, @selector(wxContainer));
    r5 = DYMsg(r4, @selector(setHidden:), (r3 != 0));
    r6 = DYMsg(self, @selector(aliContainer));
    r7 = DYMsg(r6, @selector(setHidden:), (r3 == 0));
    return;
}

// [0x363be8..0x363c00]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x363c00..0x363c30]
- (void)handleSaveQR:(id)handleSaveQR {
    DYVal r1;
    r1 = DYMsg(handleSaveQR, @selector(state));
    if (r1 != 1) goto label_0x363c28;
    DYMsg(self, @selector(saveQRToAlbum));
    return;

label_0x363c28: ;
    return;
}

// [0x363c30..0x363c84]
- (void)saveQRToAlbum {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(qrImageView));
    r2 = DYMsg(r1, @selector(image));
    if (!r2) goto label_0x363c78;
    r3 = DYCallSDK(UIImageWriteToSavedPhotosAlbum, r2, 0, 0, 0);
    r4 = hook_or_fn_0x364ce0(@"已保存到相册", 0, 0, 0);

label_0x363c78: ;
    return;
}

// [0x363c84..0x363e20]
- (void)handleSubmitAlipay {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v29, v30;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(codeField));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(self, @selector(noteField));
    r8 = DYMsg(r7, @selector(text));
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg(r8, @selector(stringByTrimmingCharactersInSet:), r9);
    r11 = DYMsg(r6, @selector(length));
    if (r11 > 3) goto label_0x363d70;
    r12 = hook_or_fn_0x364ce0(@"请输入有效的支付宝口令", v30, r9);
    goto label_0x363e04;

label_0x363d70: ;
    *(v29 - 0x38) = /* weak */ self;
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), self, @"heart", @"确认赞助？", @"将向赞助服务发送你填写的红包口令及备注。请勿填写登录或支付密码。", @"确认发送", @"取消", &hook_or_fn_0x365104, 0x750998);
    return;
    r14 = __Unwind_Resume(r6, (v29 - 0x38), self, @"heart");

label_0x363e04: ;
    return;
}

// [0x363e20..0x363fa4]
- (void)submitDonationCode:(id)submitDonationCode note:(id)note {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x28, local_0x40;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(self, @selector(submitBtn));
    r2 = DYMsg(r1, @selector(setEnabled:), 0);
    r3 = DYMsg(self, @selector(submitBtn));
    r4 = DYMsg(r3, @selector(setTitle:forState:), @"提交中…", 0);
    r5 = DYCallSDK(arc4random_uniform, 251, v30, @"提交中…", 0);
    r6 = hook_or_fn_0x3642c0(submitDonationCode, v30, @"提交中…", 0);
    r7 = DYMsg(note, @selector(length));
    if (!r7) goto label_0x363ecc;
    r8 = hook_or_fn_0x3642c0(note, v30, @"提交中…", 0);
    goto label_0x363ed0;

label_0x363ed0: ;
    r9 = hook_or_fn_0x364390(0x5d3955, 18, 126);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedChar:), 126);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x28, 3);
    r12 = hook_or_fn_0x364560(r9, r11, &local_0x0, &local_0x28);
    if (stack_chk_guard != &hook_or_fn_0x364448) goto label_0x363fa0;
    return;

label_0x363fa0: ;

label_0x363ecc: ;
    return;
}

// [0x363fa4..0x364010]
- (void)dismissSheet {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x364010..0x36401c]
- (id)dimView {
    return self->_dimView;
}

// [0x36401c..0x364048]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x364048..0x364054]
- (id)cardView {
    return self->_cardView;
}

// [0x364054..0x364080]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x364080..0x36408c]
- (id)segCtrl {
    return self->_segCtrl;
}

// [0x36408c..0x3640b8]
- (void)setSegCtrl:(id)segCtrl {
    self->_segCtrl = segCtrl;
    return;
}

// [0x3640b8..0x3640c4]
- (id)wxContainer {
    return self->_wxContainer;
}

// [0x3640c4..0x3640f0]
- (void)setWxContainer:(id)wxContainer {
    self->_wxContainer = wxContainer;
    return;
}

// [0x3640f0..0x3640fc]
- (id)qrImageView {
    return self->_qrImageView;
}

// [0x3640fc..0x364128]
- (void)setQrImageView:(id)qrImageView {
    self->_qrImageView = qrImageView;
    return;
}

// [0x364128..0x364134]
- (id)aliContainer {
    return self->_aliContainer;
}

// [0x364134..0x364160]
- (void)setAliContainer:(id)aliContainer {
    self->_aliContainer = aliContainer;
    return;
}

// [0x364160..0x36416c]
- (id)codeField {
    return self->_codeField;
}

// [0x36416c..0x364198]
- (void)setCodeField:(id)codeField {
    self->_codeField = codeField;
    return;
}

// [0x364198..0x3641a4]
- (id)noteField {
    return self->_noteField;
}

// [0x3641a4..0x3641d0]
- (void)setNoteField:(id)noteField {
    self->_noteField = noteField;
    return;
}

// [0x3641d0..0x3641dc]
- (id)submitBtn {
    return self->_submitBtn;
}

// [0x3641dc..0x364208]
- (void)setSubmitBtn:(id)submitBtn {
    self->_submitBtn = submitBtn;
    return;
}


@end
