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
    r1 = [(id)*(arg0 + 0x20) account];
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = [(id)r1 isEqual:((r2 == 0) ? @"" : r2)];
    if (!(r3 & 1)) goto label_0x362ec8;
    return *(arg0 + 0x20);
    r4 = [(id)*(arg0 + 0x20) presentedViewController];
    r5 = [(id)r4 dismissViewControllerAnimated:0 completion:0];
    r6 = [(id)*(arg0 + 0x20) reload];
    return *(arg0 + 0x20);

label_0x362ec8: ;
    return (DYVal)DYVal();
}

// [0x364250..0x3642bc]
DYVal hook_or_fn_0x364250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] cardView];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = [arg0[0x20] cardView];
    r7 = [(id)r6 setTransform:&local_0x0];
    return r6;
}

// [0x3642bc..0x3642c0]
DYVal hook_or_fn_0x3642bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] dismissViewControllerAnimated:0 completion:0];
}

// [0x3642c0..0x364390] // Refs: NSMutableData
DYVal hook_or_fn_0x3642c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg0 dataUsingEncoding:4];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x36437c;
    r3 = [(id)r1 length];
    r4 = [NSMutableData dataWithLength:r3];
    r5 = [(id)r1 bytes];
    r6 = [(id)r4 mutableBytes];
    r7 = [(id)r1 length];
    if (0 >= r7) goto label_0x36435c;
    r6[0] = r5[0];
    goto label_0x364338;
    r8 = [(id)r4 base64EncodedStringWithOptions:0];
    return ((r8 == 0) ? @"" : r8);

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
    r1 = [[NSString alloc] initWithBytes:&local_0x7 length:arg1 encoding:4];
    r2 = DY_SDK_CALL(bzero, &local_0x7, 129, &local_0x7, arg1);

label_0x364428: ;
    if ((*stack_chk_guard) != v8) goto label_0x364444;
    return ((r1 == 0) ? @"" : r1);

label_0x364444: ;
    return (DYVal)DYVal();
}

// [0x364448..0x364560]
DYVal hook_or_fn_0x364448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [arg0[0x20] submitBtn];
    r2 = [(id)r1 setEnabled:1];
    r3 = [arg0[0x20] submitBtn];
    r4 = [(id)r3 setTitle:@"提交支付宝口令" forState:0];
    if (arg2) goto label_0x364548;
    r5 = [(id)arg1 objectForKeyedSubscript:@"ok"];
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, @selector(boolValue), @"ok", 0);
    if (!(r6 & 1)) goto label_0x364544;
    r7 = [(id)arg1 objectForKeyedSubscript:@"ok"];
    r8 = [(id)r7 boolValue];
    if (!r8) goto label_0x364548;
    r9 = [arg0[0x20] codeField];
    r10 = [(id)r9 setText:@""];
    r11 = [arg0[0x20] noteField];
    r12 = [(id)r11 setText:@""];
    r13 = [arg0[0x20] dismissSheet];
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
    r2 = [(id)r1 stringByAppendingString:arg0];
    r3 = [NSURL URLWithString:r2];
    r4 = [(id)r3 scheme];
    r5 = [(id)r4 lowercaseString];
    r6 = [(id)r5 isEqualToString:@"https"];
    if (!(r6 & 1)) goto label_0x36477c;
    r7 = [NSBundle mainBundle];
    r8 = [(id)r7 objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
    r9 = UIDevice.currentDevice;
    r10 = [(id)r9 systemVersion];
    r11 = DY_SDK_CALL(uname, &local_0x90, arg1, @"CFBundleShortVersionString", v30);
    if (r11) goto label_0x364718;
    if (!@"device_model") goto label_0x364718;
    r12 = [NSString stringWithUTF8String:(&local_0x90 + 0x400)];

label_0x364718: ;
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = [(id)r13 stringForKey:@"DYInsFeedbackDeviceID"];
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"DYInsFeedbackDeviceID");
    if (!(r16 & 1)) goto label_0x3647b4;
    r17 = [(id)r14 length];
    if (r17 < 12) goto label_0x3647b4;
    goto label_0x364884;

label_0x36477c: ;
    r18 = [NSError errorWithDomain:(*NSURLErrorDomain) code:-1000 userInfo:0];
    return (arg2[0x10])(arg2, 0, r18, -1000);
    goto label_0x364934;

label_0x3647b4: ;
    r19 = [r18[0xbe8] currentDevice];
    r20 = [(id)r19 identifierForVendor];
    r21 = [(id)r20 UUIDString];
    r22 = [(id)r21 length];
    if (r22 hi 11) goto label_0x36484c;
    r23 = [NSUUID UUID];
    r24 = [(id)r23 UUIDString];
    r25 = [NSString stringWithFormat:@"fb_%@"];
    goto label_0x36486c;

label_0x36484c: ;
    r26 = [(id)r25 stringWithFormat:@"fb_%@"];

label_0x36486c: ;
    r27 = [(id)r13 setObject:r26 forKey:@"DYInsFeedbackDeviceID"];
    r28 = hook_or_fn_0x36496c(r13, r26, @"DYInsFeedbackDeviceID");
    r29 = [NSNumber numberWithInt:r28];
    r30 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x20 count:7];
    r31 = [(id)r30 mutableCopy];
    if (!arg1) goto label_0x3648fc;
    r32 = [(id)r31 addEntriesFromDictionary:arg1];
    r33 = [NSJSONSerialization dataWithJSONObject:r31 options:0 error:0];
    r34 = hook_or_fn_0x3649a8(r3, r33, 1, arg2);

label_0x364934: ;
    if ((*stack_chk_guard) != v8) goto label_0x364954;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsMutePluginUpdate"];
    return r2;
}

// [0x3649a8..0x364ac0] // Refs: NSMutableURLRequest
DYVal hook_or_fn_0x3649a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v30;
    r1 = [NSMutableURLRequest requestWithURL:arg0 cachePolicy:1 timeoutInterval:v30];
    r2 = [(id)r1 setHTTPMethod:@"POST"];
    r3 = [(id)r1 setHTTPShouldHandleCookies:0];
    r4 = [(id)r1 setHTTPBody:arg1];
    r5 = [(id)r1 setValue:@"application/json; charset=utf-8" forHTTPHeaderField:@"Content-Type"];
    if (g_data_0x88ee90 != -1) goto label_0x364aa8;

label_0x364a2c: ;
    r6 = [(id)g_data_0x88ee88 dataTaskWithRequest:r1 completionHandler:&local_0x0];
    r7 = [(id)r6 resume];
    return r1;

label_0x364aa8: ;
    r8 = DY_SDK_CALL(dispatch_once, 0x88ee90, __global_block_0x364c70);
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
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = hook_or_fn_0x457224(r5, @selector(viewDidLoad), r2);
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
    r21 = [self view];
    r22 = [(id)r21 bounds];
    r23 = DY_SDK_CALL(CGRectGetWidth, r22, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r24 = [self view];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectGetHeight, r25, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r27 = [[UIView alloc] initWithFrame:CGRectMake(((340 - d9) + -442), (((340 - d9) + -442) * 0.5), d2, 442)];
    self->_cardView = r27;
    if (!r6) goto label_0x363114;
    r28 = [UIColor colorWithRed:self->_dimView green:@selector(dismissSheet) blue:v4 alpha:v5];
    goto label_0x363120;

label_0x363114: ;
    r29 = [(id)v0 whiteColor];
    r30 = [self->_cardView setBackgroundColor:r29];
    r31 = [self->_cardView layer];
    r32 = [(id)r31 setCornerRadius:22];
    r33 = [self->_cardView layer];
    r34 = [(id)r33 setCornerCurve:(*kCACornerCurveContinuous)];
    r35 = [self->_cardView layer];
    r36 = [(id)r35 setBorderWidth:0.5];
    if (!r6) goto label_0x363190;
    goto label_0x363198;

label_0x363190: ;

label_0x363198: ;
    r37 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r38 = [(id)r37 CGColor];
    r39 = [self->_cardView layer];
    r40 = [(id)r39 setBorderColor:r38];
    r41 = DY_SDK_CALL(CGAffineTransformMakeScale, r37, r38);
    r42 = [self->_cardView setTransform:&local_0x30];
    r43 = [self->_cardView setAlpha:0.0];
    r44 = [self view];
    r45 = [(id)r44 addSubview:self->_cardView];
    r46 = [[UILabel alloc] initWithFrame:CGRectMake(20, 18, (d9 + -72), 24)];
    r47 = [(id)r46 setText:@"自愿赞助"];
    r48 = [UIFont systemFontOfSize:@"自愿赞助" weight:v3];
    r49 = [(id)r46 setFont:r48];
    if (!r6) goto label_0x363298;
    r50 = [UIColor whiteColor];
    goto label_0x3632c0;

label_0x363298: ;
    r51 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3632c0: ;
    r52 = [(id)r46 setTextColor:r51];
    r53 = [self->_cardView addSubview:r46];
    r54 = [UIButton buttonWithType:1];
    r55 = [(id)r54 setFrame:CGRectMake((d9 + -46), 14, 32, d3)];
    r56 = [(id)r54 setTitle:@"✕" forState:0];
    r57 = [UIColor colorWithWhite:@"✕" alpha:0];
    r58 = [(id)r54 setTitleColor:r57 forState:0];
    r59 = [UIFont systemFontOfSize:r57 weight:0];
    r60 = [(id)r54 titleLabel];
    r61 = [(id)r60 setFont:r59];
    r62 = [(id)r54 addTarget:self action:@selector(dismissSheet) forControlEvents:64];
    r63 = [self->_cardView addSubview:r54];
    r64 = [[UILabel alloc] initWithFrame:CGRectMake(20, 1, 32, 18)];
    r65 = [(id)r64 setText:@"插件免费使用，仅接受自愿赞助"];
    r66 = [UIFont systemFontOfSize:12.5];
    r67 = [(id)r64 setFont:r66];
    r68 = [UIColor colorWithWhite:r66 alpha:@selector(dismissSheet)];
    r69 = [(id)r64 setTextColor:r68];
    r70 = [self->_cardView addSubview:r64];
    r71 = [[UISegmentedControl alloc] initWithItems:@[@"微信", @"支付宝"]];
    self->_segCtrl = r71;
    r72 = [self->_segCtrl setFrame:CGRectMake(20, 74, 32, 34)];
    r73 = [self->_segCtrl setSelectedSegmentIndex:0];
    r74 = [self->_segCtrl addTarget:self action:@selector(segChanged:) forControlEvents:0x1000];
    r75 = [self->_cardView addSubview:self->_segCtrl];
    r76 = [[UIView alloc] initWithFrame:CGRectMake(20, 74, 32, 34)];
    self->_wxContainer = r76;
    r77 = [self->_cardView addSubview:self->_wxContainer];
    r78 = [self->_wxContainer bounds];
    r79 = DY_SDK_CALL(CGRectGetWidth, r78, self->_wxContainer, @selector(segChanged:));
    r80 = [[UIView alloc] initWithFrame:CGRectMake(((d9 + -226) * 0.5), 4, 226, 34)];
    r81 = [UIColor whiteColor];
    r82 = [(id)r80 setBackgroundColor:r81];
    r83 = [(id)r80 layer];
    r84 = [(id)r83 setCornerRadius:16];
    r85 = [(id)r80 layer];
    r86 = [(id)r85 setBorderWidth:0.5];
    r87 = [UIColor colorWithWhite:r81 alpha:@selector(segChanged:)];
    r88 = [(id)r87 CGColor];
    r89 = [(id)r80 layer];
    r90 = [(id)r89 setBorderColor:r88];
    r91 = [(id)r80 setClipsToBounds:1];
    r92 = [self->_wxContainer addSubview:r80];
    r93 = [NSData dataWithBytesNoCopy:/* Embedded Asset: Resources/asset_jpg_00_0x5cbcc0.jpg */ &kAsset_0x5cbcc0 length:0x7bd9 freeWhenDone:0];
    r94 = [(id)r80 bounds];
    r95 = DY_SDK_CALL(CGRectInset, r94, /* Embedded Asset: Resources/asset_jpg_00_0x5cbcc0.jpg */ &kAsset_0x5cbcc0, 0x7bd9);
    r96 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 4, 226, 34)];
    self->_qrImageView = r96;
    r97 = [UIImage imageWithData:r93];
    r98 = [self->_qrImageView setImage:r97];
    r99 = [self->_qrImageView setContentMode:1];
    r100 = [self->_qrImageView setUserInteractionEnabled:1];
    r101 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleSaveQR:)];
    r102 = [self->_qrImageView addGestureRecognizer:r101];
    r103 = [(id)r80 addSubview:self->_qrImageView];
    r104 = [UIButton buttonWithType:1];
    r105 = [(id)r104 setFrame:CGRectMake(0.0, 246, 226, 34)];
    if (!r6) goto label_0x36365c;
    r106 = [UIColor whiteColor];
    goto label_0x36367c;

label_0x36365c: ;
    r107 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r108 = [(id)r104 setBackgroundColor:r107];
    if (!(r6 & 1)) goto label_0x3636b0;
    r109 = [(id)r104 setTitle:@"保存微信赞赏码" forState:0];
    r110 = [UIColor blackColor];
    goto label_0x3636d0;

label_0x3636b0: ;
    r111 = [(id)r104 setTitle:@"保存微信赞赏码" forState:0];
    r112 = [UIColor whiteColor];
    r113 = [(id)r104 setTitleColor:r112 forState:0];
    r114 = [UIFont systemFontOfSize:r112 weight:0];
    r115 = [(id)r104 titleLabel];
    r116 = [(id)r115 setFont:r114];
    r117 = [(id)r104 layer];
    r118 = [(id)r117 setCornerRadius:12];
    r119 = [(id)r104 addTarget:self action:@selector(saveQRToAlbum) forControlEvents:64];
    r120 = [self->_wxContainer addSubview:r104];
    r121 = [[UIView alloc] initWithFrame:CGRectMake(20, d1, d2, d3)];
    self->_aliContainer = r121;
    r122 = [self->_aliContainer setHidden:1];
    r123 = [self->_cardView addSubview:self->_aliContainer];
    r124 = [[UITextField alloc] initWithFrame:CGRectMake(0.0, 18, d2, 46)];
    self->_codeField = r124;
    r125 = [self->_codeField setPlaceholder:@"输入支付宝红包口令"];
    r126 = [UIFont systemFontOfSize:14.5];
    r127 = [self->_codeField setFont:r126];
    if (!r6) goto label_0x3637dc;
    r128 = [UIColor whiteColor];
    goto label_0x3637e8;

label_0x3637dc: ;
    r129 = [(id)v0 blackColor];
    r130 = [self->_codeField setTextColor:r129];
    if (!(r6 & 1)) goto label_0x363810;
    goto label_0x363824;

label_0x363810: ;

label_0x363824: ;
    r131 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r132 = [self->_codeField setBackgroundColor:r131];
    r133 = [self->_codeField layer];
    r134 = [(id)r133 setCornerRadius:11];
    r135 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 12, 1)];
    r136 = [self->_codeField setLeftView:r135];
    r137 = [self->_codeField setLeftViewMode:3];
    r138 = [self->_codeField setClearButtonMode:1];
    r139 = [self->_codeField setDelegate:self];
    r140 = [self->_aliContainer addSubview:self->_codeField];
    r141 = [[UITextField alloc] initWithFrame:CGRectMake(0.0, 78, 12, 46)];
    self->_noteField = r141;
    r142 = [self->_noteField setPlaceholder:@"备注（可选）"];
    r143 = [UIFont systemFontOfSize:14];
    r144 = [self->_noteField setFont:r143];
    if (!r6) goto label_0x363904;
    r145 = [UIColor whiteColor];
    goto label_0x363910;

label_0x363904: ;
    r146 = [(id)v0 blackColor];
    r147 = [self->_noteField setTextColor:r146];
    if (!(r6 & 1)) goto label_0x363930;
    goto label_0x363940;

label_0x363930: ;

label_0x363940: ;
    r148 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r149 = [self->_noteField setBackgroundColor:r148];
    r150 = [self->_noteField layer];
    r151 = [(id)r150 setCornerRadius:11];
    r152 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 12, 1)];
    r153 = [self->_noteField setLeftView:r152];
    r154 = [self->_noteField setLeftViewMode:3];
    r155 = [self->_noteField setDelegate:self];
    r156 = [self->_aliContainer addSubview:self->_noteField];
    r157 = [UIButton buttonWithType:1];
    self->_submitBtn = r157;
    r158 = [self->_submitBtn setFrame:CGRectMake(0.0, 148, 12, 46)];
    if (!r6) goto label_0x3639f4;
    r159 = [UIColor whiteColor];
    goto label_0x363a14;

label_0x3639f4: ;
    r160 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x363a14: ;
    r161 = [self->_submitBtn setBackgroundColor:v0];
    r162 = [self->_submitBtn setTitle:@"提交支付宝口令" forState:0];
    if (!r6) goto label_0x363a50;
    r163 = [UIColor blackColor];
    goto label_0x363a5c;

label_0x363a50: ;
    r164 = [(id)v0 whiteColor];
    r165 = [self->_submitBtn setTitleColor:r164 forState:0];
    r166 = [UIFont systemFontOfSize:r164 weight:0];
    r167 = [self->_submitBtn titleLabel];
    r168 = [(id)r167 setFont:r166];
    r169 = [self->_submitBtn layer];
    r170 = [(id)r169 setCornerRadius:12];
    r171 = [self->_submitBtn addTarget:self action:@selector(handleSubmitAlipay) forControlEvents:64];
    r172 = [self->_aliContainer addSubview:self->_submitBtn];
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
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x363b6c..0x363be8]
- (void)segChanged:(id)segChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [segChanged selectedSegmentIndex];
    r4 = [self wxContainer];
    r5 = [(id)r4 setHidden:(r3 != 0)];
    r6 = [self aliContainer];
    r7 = [(id)r6 setHidden:(r3 == 0)];
    return;
}

// [0x363be8..0x363c00]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x363c00..0x363c30]
- (void)handleSaveQR:(id)handleSaveQR {
    DYVal r1;
    r1 = [handleSaveQR state];
    if (r1 != 1) goto label_0x363c28;
    [self saveQRToAlbum];
    return;

label_0x363c28: ;
    return;
}

// [0x363c30..0x363c84]
- (void)saveQRToAlbum {
    DYVal r1, r2, r3, r4;
    r1 = [self qrImageView];
    r2 = [(id)r1 image];
    if (!r2) goto label_0x363c78;
    r3 = DY_SDK_CALL(UIImageWriteToSavedPhotosAlbum, r2, 0, 0, 0);
    r4 = hook_or_fn_0x364ce0(@"已保存到相册", 0, 0, 0);

label_0x363c78: ;
    return;
}

// [0x363c84..0x363e20]
- (void)handleSubmitAlipay {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v29, v30;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self codeField];
    r4 = [(id)r3 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [self noteField];
    r8 = [(id)r7 text];
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [(id)r8 stringByTrimmingCharactersInSet:r9];
    r11 = [(id)r6 length];
    if (r11 hi 3) goto label_0x363d70;
    r12 = hook_or_fn_0x364ce0(@"请输入有效的支付宝口令", v30, r9);
    goto label_0x363e04;

label_0x363d70: ;
    *(v29 - 0x38) = /* weak */ self;
    r13 = [DAITheme presentInsDialogFromViewController:self symbolName:@"heart" title:@"确认赞助？" message:@"将向赞助服务发送你填写的红包口令及备注。请勿填写登录或支付密码。" primaryButtonTitle:@"确认发送" secondaryButtonTitle:@"取消" onPrimary:&hook_or_fn_0x365104 onSecondary:0x750998];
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
    r1 = [self submitBtn];
    r2 = [(id)r1 setEnabled:0];
    r3 = [self submitBtn];
    r4 = [(id)r3 setTitle:@"提交中…" forState:0];
    r5 = DY_SDK_CALL(arc4random_uniform, 251, v30, @"提交中…", 0);
    r6 = hook_or_fn_0x3642c0(submitDonationCode, v30, @"提交中…", 0);
    r7 = note.length;
    if (!r7) goto label_0x363ecc;
    r8 = hook_or_fn_0x3642c0(note, v30, @"提交中…", 0);
    goto label_0x363ed0;

label_0x363ed0: ;
    r9 = hook_or_fn_0x364390(0x5d3955, 18, 126);
    r10 = [NSNumber numberWithUnsignedChar:126];
    r11 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x28 count:3];
    r12 = hook_or_fn_0x364560(r9, r11, &local_0x0, &local_0x28);
    if ((*stack_chk_guard) != &hook_or_fn_0x364448) goto label_0x363fa0;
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
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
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

// [0x364208..0x364250]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
