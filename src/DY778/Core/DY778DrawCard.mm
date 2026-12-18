// ============================================================================
//  DY778DrawCard.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778DrawCard : UIViewController
//  Layout    : Binary Class @ 0x883f40 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 12 methods, 7 helper/hook funcs
//  Class Refs: DAITheme, LynxView, NSArray, NSCharacterSet, NSLayoutConstraint, NSMutableArray, NSMutableString, NSString (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x21f5e0..0x21f6a4]
DYVal hook_or_fn_0x21f5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = [(id)r2 lowercaseString];
    r4 = [(id)r3 hasPrefix:@"dy778"];
    if ((r4 & 1)) goto label_0x21f67c;
    r5 = [@[@"lottery", @"redenvelope", @"redpacket", @"luckybag", @"popup", @"alertview", @"hybridpanel", @"lynxview", @"dialog", @"anniex", @"resultpanel", @"modalsheet"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x21f67c;

label_0x21f64c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x21f65c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"lottery", @"redenvelope", @"redpacket", @"luckybag", @"popup", @"alertview", @"hybridpanel", @"lynxview", @"dialog", @"anniex", @"resultpanel", @"modalsheet"]);
    r7 = [(id)r3 containsString:(*v8)[0]];
    if ((r7 & 1)) goto label_0x21f684;
    if ((0 + 1) < r5) goto label_0x21f650;
    r8 = [@[@"lottery", @"redenvelope", @"redpacket", @"luckybag", @"popup", @"alertview", @"hybridpanel", @"lynxview", @"dialog", @"anniex", @"resultpanel", @"modalsheet"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x21f64c;

label_0x21f67c: ;
    goto label_0x21f688;

label_0x21f684: ;
    if ((*stack_chk_guard) != v8) goto label_0x21f6a0;
    return 1;

label_0x21f6a0: ;

label_0x21f650: ;
label_0x21f65c: ;
label_0x21f688: ;
    return (DYVal)DYVal();
}

// [0x21f6a4..0x21f768]
DYVal hook_or_fn_0x21f6a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v3;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x21f6e0;
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectIsEmpty, r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x21f6e8;

label_0x21f6e0: ;
    goto label_0x21f758;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetMidX, r4);
    r6 = [(id)arg0 bounds];
    r7 = DY_SDK_CALL(CGRectGetMidY, r6);
    r8 = [(id)arg0 window];
    r9 = [(id)arg0 window];
    r10 = [(id)arg0 convertPoint:r9 toView:v3];
    r11 = [(id)r8 hitTest:0 withEvent:v3];
    if (r11 == arg0) goto label_0x21f750;
    r12 = [(id)r11 isDescendantOfView:arg0];
    goto label_0x21f754;

label_0x21f750: ;
    return 1;

label_0x21f6e8: ;
label_0x21f754: ;
label_0x21f758: ;
    return (DYVal)DYVal();
}

// [0x21f768..0x21fc4c] // Refs: LynxView, NSMutableArray, NSMutableString, UIButton
DYVal hook_or_fn_0x21f768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v0;
    double d3 = 0.0;
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [NSMutableString new];
    r3 = [(id)arg0 superview];

label_0x21f7c8: ;
    if (!r3) goto label_0x21f824;
    r4 = [(id)r3 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r5 lowercaseString];
    r7 = hook_or_fn_0x21fe2c(r6);
    if ((r7 & 1)) goto label_0x21f824;
    r8 = [(id)r3 superview];
    goto label_0x21f7c8;
    r9 = [(id)r1 count];
    if (!r9) goto label_0x21fba8;
    if (0 hi 0x13f) goto label_0x21fba8;
    r10 = [(id)r1 lastObject];
    r11 = [(id)r1 removeLastObject];
    r12 = hook_or_fn_0x21e2cc(r10);
    if (!r12) goto label_0x21fb80;
    r13 = [WKWebView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r13);
    if ((r14 & 1)) goto label_0x21fbfc;
    if (!DY_SDK_CALL(NSClassFromString, @"LynxView")) goto label_0x21f898;
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, DY_SDK_CALL(NSClassFromString, @"LynxView"));
    if ((r15 & 1)) goto label_0x21fbfc;
    r16 = [(id)r10 class];
    r17 = DY_SDK_CALL(NSStringFromClass, r16, DY_SDK_CALL(NSClassFromString, @"LynxView"));
    r18 = [(id)r17 lowercaseString];
    r19 = [(id)r18 hasPrefix:@"dy778"];
    if ((r19 & 1)) goto label_0x21fb7c;
    r20 = [UITableView class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r20, @"dy778");
    if ((r21 & 1)) goto label_0x21fb7c;
    r22 = [UICollectionView class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r22, @"dy778");
    if ((r23 & 1)) goto label_0x21fb7c;
    r24 = hook_or_fn_0x21fe2c(r18, r22, @"dy778");
    r25 = [(id)r10 subviews];
    r26 = [(id)r1 addObjectsFromArray:r25];
    r27 = [UILabel class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r27, r25);
    if (!(r28 & 1)) goto label_0x21f92c;
    r29 = [(id)r10 text];
    goto label_0x21f93c;

label_0x21f92c: ;
    r30 = [(id)r10 accessibilityLabel];

label_0x21f93c: ;
    r31 = [UIButton class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r31);
    if (!(r32 & 1)) goto label_0x21f9bc;
    r33 = [(id)r10 currentTitle];
    if (r33) goto label_0x21f99c;
    r34 = [(id)r10 currentAttributedTitle];
    r35 = [(id)r34 string];
    if (r33) goto label_0x21f9b0;
    r36 = [((r35 == 0) ? v0 : r35) length];
    if (!r36) goto label_0x21fa14;
    r37 = [(id)r2 appendString:((r35 == 0) ? v0 : r35)];
    r38 = hook_or_fn_0x21fdbc(((r35 == 0) ? v0 : r35), r31, ((r35 == 0) ? v0 : r35));
    r39 = [(id)r38 isEqual:@"知道了"];
    if ((r39 & 1)) goto label_0x21fa0c;
    r40 = [(id)r38 isEqual:@"我知道了"];
    if (!(r40 & 1)) goto label_0x21fa1c;

label_0x21fa0c: ;
    goto label_0x21fa3c;
    goto label_0x21fb6c;

label_0x21fa1c: ;
    r41 = [@[@"关闭", @"关闭弹窗", @"关闭福袋弹窗", @"×", @"✕", @"✖"] containsObject:((@"dy778" == 0) ? @"" : @"dy778")];
    if (!r41) goto label_0x21fac8;
    if (r41 < 0) goto label_0x21facc;
    if (!r10) goto label_0x21fac0;

label_0x21fa78: ;
    if (r10 hi arg0) goto label_0x21fac0;
    r42 = [UIControl class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r42);
    if ((r43 & 1)) goto label_0x21fad8;
    r44 = [(id)r10 superview];
    if (r44) goto label_0x21fa78;

label_0x21fac0: ;
    goto label_0x21fb64;

label_0x21facc: ;
    goto label_0x21fb70;
    r45 = [(id)r2 allControlEvents];
    r46 = [(id)r2 isEnabled];
    if (!r46) goto label_0x21fb58;
    r47 = [(id)r2 isUserInteractionEnabled];
    if (!r47) goto label_0x21fb5c;
    if (!((r10 == arg0) ? r24 : 64)) goto label_0x21fb5c;
    r48 = [(id)r2 bounds];
    if (d3 > 160) goto label_0x21fb5c;
    r49 = hook_or_fn_0x21f6a4(r2);
    if (!r49) goto label_0x21fb5c;
    if (r41 != 0) goto label_0x21fb8c;
    goto label_0x21fb5c;

label_0x21fb58: ;

label_0x21fb6c: ;

label_0x21fb70: ;
    goto label_0x21f844;

label_0x21fb8c: ;
    goto label_0x21fb5c;
    r50 = [(id)r1 count];
    if (((r50 == 0) & 1)) goto label_0x21fbf4;
    r51 = hook_or_fn_0x21fc4c(r2);
    if (r50 == 0) goto label_0x21fbf4;
    r52 = hook_or_fn_0x21e224(r2, 0x88bb1a);
    if (!(r52 & 1)) goto label_0x21fc30;

label_0x21fbf4: ;
    goto label_0x21fc08;
    return 0;
    r53 = hook_or_fn_0x21e27c(r2, 0x88bb1a);
    r54 = [(id)r2 sendActionsForControlEvents:@"dy778"];
    goto label_0x21fc08;

label_0x21f824: ;
label_0x21f844: ;
label_0x21f898: ;
label_0x21f99c: ;
label_0x21f9b0: ;
label_0x21f9bc: ;
label_0x21fa14: ;
label_0x21fa3c: ;
label_0x21fac8: ;
label_0x21fad8: ;
label_0x21fb5c: ;
label_0x21fb64: ;
label_0x21fb7c: ;
label_0x21fb80: ;
label_0x21fba8: ;
label_0x21fbfc: ;
label_0x21fc08: ;
label_0x21fc30: ;
    return (DYVal)DYVal();
}

// [0x21fc4c..0x21fdbc]
DYVal hook_or_fn_0x21fc4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x21fdbc(arg0, arg1, v30, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x21fc88;
    r3 = [(id)r1 length];
    if (r3 ls 0x708) goto label_0x21fcb8;

label_0x21fc88: ;
    if ((*stack_chk_guard) != v8) goto label_0x21fdb8;
    return 0;

label_0x21fcb8: ;
    if ((0 & 1)) goto label_0x21fccc;
    r4 = [(id)r1 containsString:@"超级福袋"];
    if (!(r4 & 1)) goto label_0x21fcd4;

label_0x21fccc: ;
    goto label_0x21fcec;

label_0x21fcd4: ;
    r5 = [(id)r1 containsString:@"福袋"];

label_0x21fcec: ;
    r6 = [(id)r1 containsString:@"红包"];
    if (!((r6 != 0) ? (((r5 != 0) ? 2 : 0) == 0) : ((r5 != 0) ? 2 : 0))) goto label_0x21fc8c;
    r7 = [@[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r7) goto label_0x21fd64;

label_0x21fd2c: ;
    if ((*v8) == (*(((r5 != 0) ? 2 : 0) == 0))) goto label_0x21fd3c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */]);

label_0x21fd3c: ;
    r9 = [(id)r1 containsString:v8[0]];
    if ((r9 & 1)) goto label_0x21fc88;
    if ((0 + 1) < r7) goto label_0x21fd30;
    r10 = [@[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r10) goto label_0x21fd2c;
    r11 = [@[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r11) goto label_0x21fc88;

label_0x21fd84: ;
    if ((*v8) == (*v8)) goto label_0x21fd94;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */]);
    r13 = [(id)r1 containsString:(*v8)[0]];
    if ((r13 & 1)) goto label_0x21fc8c;
    if ((0 + 1) < r11) goto label_0x21fd88;
    r14 = [@[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r14) goto label_0x21fd84;
    goto label_0x21fc88;

label_0x21fdb8: ;

label_0x21fc8c: ;
label_0x21fd30: ;
label_0x21fd64: ;
label_0x21fd88: ;
label_0x21fd94: ;
    return (DYVal)DYVal();
}

// [0x21fdbc..0x21fe2c] // Refs: NSCharacterSet
DYVal hook_or_fn_0x21fdbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg0 componentsSeparatedByCharactersInSet:r1];
    r3 = [(id)r2 componentsJoinedByString:@""];
    return r3;
}

// [0x21fe2c..0x21fe84]
DYVal hook_or_fn_0x21fe2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 containsString:@"superluckybag"];
    if ((r1 & 1)) goto label_0x21fe5c;
    r2 = [(id)arg0 containsString:@"superlottery"];
    if (!(r2 & 1)) goto label_0x21fe64;

label_0x21fe5c: ;
    goto label_0x21fe74;

label_0x21fe64: ;
    r3 = [(id)arg0 containsString:@"ecommercelottery"];
    return r3;

label_0x21fe74: ;
    return (DYVal)DYVal();
}

// [0x221198..0x221200] // GlobalBlock struct @ 0x7439d0 | Refs: UIColor
DYVal __global_block_invoke_0x221198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x2211d4;
    goto label_0x2211e8;

label_0x2211d4: ;

label_0x2211e8: ;
    r2 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r2;
}

#pragma mark - @implementation DY778DrawCard

@implementation DY778DrawCard

// [0x21fe84..0x220f50]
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205;
    DYVal local_0x1f8;
    DYVal stack_chk_guard, v2, v29;
    r1 = [super viewDidLoad];
    if (!self) goto label_0x21fed4;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x21fed4: ;
    r3 = [UIColor blackColor];
    r4 = [(id)r3 colorWithAlphaComponent:v2];
    r5 = [self view];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [UIView new];
    r8 = [DAITheme cardBg];
    r9 = [(id)r7 setBackgroundColor:r8];
    r10 = [(id)r7 layer];
    r11 = [(id)r10 setCornerRadius:22];
    r12 = [(id)r7 setClipsToBounds:1];
    r13 = [(id)r7 setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [self view];
    r15 = [(id)r14 addSubview:r7];
    r16 = [UIScrollView new];
    r17 = [(id)r16 setTranslatesAutoresizingMaskIntoConstraints:0];
    r18 = [(id)r7 addSubview:r16];
    r19 = [UIStackView new];
    r20 = [(id)r19 setAxis:1];
    r21 = [(id)r19 setSpacing:1];
    r22 = [(id)r19 setTranslatesAutoresizingMaskIntoConstraints:0];
    r23 = [(id)r16 addSubview:r19];
    r24 = [self record];
    r25 = [(id)r24 objectForKeyedSubscript:@"kind"];
    r26 = [(id)r25 isEqual:@"lucky"];
    r27 = [self label:((r26 != 0) ? @"福袋即将开奖" : @"超级福袋即将开奖") style:(*UIFontTextStyleHeadline)];
    r28 = [(id)r19 addArrangedSubview:r27];
    r29 = [UIImageView new];
    r30 = [(id)r29 setClipsToBounds:1];
    r31 = [(id)r29 layer];
    r32 = [(id)r31 setCornerRadius:25];
    r33 = [(id)r29 setContentMode:2];
    r34 = [(id)r29 widthAnchor];
    r35 = [(id)r34 constraintEqualToConstant:2];
    r36 = [(id)r29 heightAnchor];
    r37 = [(id)r36 constraintEqualToConstant:2];
    r38 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r39 = [NSLayoutConstraint activateConstraints:r38];
    r40 = [self record];
    r41 = [(id)r40 objectForKeyedSubscript:@"avatar"];
    r42 = [self record];
    r43 = [(id)r42 objectForKeyedSubscript:@"room"];
    r44 = hook_or_fn_0x2147c0(r29, r41, r43, 2);
    r45 = [self record];
    r46 = [(id)r45 objectForKeyedSubscript:@"name"];
    r47 = [(id)r46 length];
    if (!r47) goto label_0x2201e8;
    r48 = [self record];
    r49 = [(id)r48 objectForKeyedSubscript:@"name"];
    goto label_0x2201f0;

label_0x2201e8: ;
    r50 = [self label:@"已参与的直播间" style:(*UIFontTextStyleBody)];
    if (!r47) goto label_0x22021c;
    r51 = [self record];
    r52 = [(id)r51 objectForKeyedSubscript:@"handle"];
    r53 = [(id)r52 length];
    if (!r53) goto label_0x2202b0;
    r54 = [self record];
    r55 = [(id)r54 objectForKeyedSubscript:@"handle"];
    r56 = [@"抖音号：" stringByAppendingString:r55];
    goto label_0x2202b8;

label_0x2202b0: ;
    r57 = [self label:@"抖音号暂未返回" style:(*UIFontTextStyleCaption1)];
    r58 = [UIColor secondaryLabelColor];
    r59 = [(id)r57 setTextColor:r58];
    r60 = [NSArray arrayWithObjects:(v29 - 0x90) count:2];
    r61 = [[UIStackView alloc] initWithArrangedSubviews:r60];
    r62 = [(id)r61 setAxis:1];
    r63 = [(id)r61 setSpacing:1];
    r64 = [NSArray arrayWithObjects:(v29 - 0xa0) count:2];
    r65 = [[UIStackView alloc] initWithArrangedSubviews:r64];
    r66 = [(id)r65 setSpacing:r64];
    r67 = [(id)r65 setAlignment:3];
    r68 = [(id)r19 addArrangedSubview:r65];
    r69 = [UIView new];
    r70 = [UIColor colorWithDynamicProvider:__global_block_0x221198];
    r71 = [(id)r69 setBackgroundColor:r70];
    r72 = [(id)r69 layer];
    r73 = [(id)r72 setCornerRadius:14];
    r74 = [(id)r19 addArrangedSubview:r69];
    r75 = [self label:@"本轮奖品" style:(*UIFontTextStyleCaption1)];
    r76 = [(id)r75 setTextAlignment:1];
    r77 = [UIColor secondaryLabelColor];
    r78 = [(id)r75 setTextColor:r77];
    r79 = [self record];
    r80 = [(id)r79 objectForKeyedSubscript:@"prize"];
    r81 = [(id)r80 length];
    if (!r81) goto label_0x220498;
    r82 = [self record];
    r83 = [(id)r82 objectForKeyedSubscript:@"prize"];
    goto label_0x2204a4;

label_0x220498: ;

label_0x2204a4: ;
    r84 = [(id)r82 label:@"本场福袋" style:(*UIFontTextStyleHeadline)];
    if (!r81) goto label_0x2204d0;
    r85 = [(id)r84 setTextAlignment:1];
    r86 = [NSArray arrayWithObjects:(v29 - 0xb0) count:2];
    r87 = [[UIStackView alloc] initWithArrangedSubviews:r86];
    r88 = [(id)r87 setAxis:1];
    r89 = [(id)r87 setSpacing:1];
    r90 = [(id)r87 setTranslatesAutoresizingMaskIntoConstraints:0];
    r91 = [(id)r69 addSubview:r87];
    r92 = [(id)r87 leadingAnchor];
    r93 = [(id)r69 leadingAnchor];
    r94 = [(id)r92 constraintEqualToAnchor:r93 constant:2];
    r95 = [(id)r87 trailingAnchor];
    r96 = [(id)r69 trailingAnchor];
    r97 = [(id)r95 constraintEqualToAnchor:r96 constant:2];
    r98 = [(id)r87 topAnchor];
    r99 = [(id)r69 topAnchor];
    r100 = [(id)r98 constraintEqualToAnchor:r99 constant:2];
    r101 = [(id)r87 bottomAnchor];
    r102 = [(id)r69 bottomAnchor];
    r103 = [(id)r101 constraintEqualToAnchor:r102 constant:2];
    r104 = [NSArray arrayWithObjects:(v29 - 0xd0) count:4];
    r105 = [NSLayoutConstraint activateConstraints:r104];
    r106 = [self label:@"即将开奖" style:(*UIFontTextStyleSubheadline)];
    r107 = [self setCountdown:r106];
    r108 = [DAITheme monoAccentBg];
    r109 = [self countdown];
    r110 = [(id)r109 setTextColor:r108];
    r111 = [self countdown];
    r112 = [(id)r19 addArrangedSubview:r111];
    r113 = [UIButton buttonWithType:1];
    r114 = [(id)r113 setTitle:@"一键跳转直播间" forState:0];
    r115 = [DAITheme monoAccentBg];
    r116 = [(id)r113 setBackgroundColor:r115];
    r117 = [DAITheme monoAccentFg];
    r118 = [(id)r113 setTitleColor:r117 forState:0];
    r119 = [(id)r113 layer];
    r120 = [(id)r119 setCornerRadius:13];
    r121 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleHeadline)];
    r122 = [(id)r113 titleLabel];
    r123 = [(id)r122 setFont:r121];
    r124 = [(id)r113 titleLabel];
    r125 = [(id)r124 setAdjustsFontForContentSizeCategory:1];
    r126 = [(id)r113 setContentEdgeInsets:1];
    r127 = [(id)r113 heightAnchor];
    r128 = [(id)r127 constraintGreaterThanOrEqualToConstant:1];
    r129 = [(id)r128 setActive:1];
    r130 = [(id)r113 addTarget:self action:@selector(jump) forControlEvents:64];
    r131 = [(id)r19 addArrangedSubview:r113];
    r132 = [UIButton buttonWithType:1];
    r133 = [(id)r132 setTitle:@"忽略" forState:0];
    r134 = [UIColor systemRedColor];
    r135 = [(id)r132 setTitleColor:r134 forState:0];
    r136 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r137 = [(id)r132 titleLabel];
    r138 = [(id)r137 setFont:r136];
    r139 = [(id)r132 titleLabel];
    r140 = [(id)r139 setAdjustsFontForContentSizeCategory:1];
    r141 = [(id)r132 heightAnchor];
    r142 = [(id)r141 constraintGreaterThanOrEqualToConstant:1];
    r143 = [(id)r142 setActive:1];
    r144 = [(id)r132 addTarget:self action:@selector(ignore) forControlEvents:64];
    r145 = [(id)r19 addArrangedSubview:r132];
    r146 = [(id)r7 widthAnchor];
    r147 = [(id)r146 constraintEqualToConstant:r132];
    r148 = [(id)r147 setPriority:r132];
    r149 = [(id)r16 heightAnchor];
    r150 = [(id)r19 heightAnchor];
    r151 = [(id)r149 constraintEqualToAnchor:r150 constant:@selector(ignore)];
    r152 = [(id)r151 setPriority:r150];
    r153 = [(id)r7 widthAnchor];
    r154 = [self view];
    r155 = [(id)r154 safeAreaLayoutGuide];
    r156 = [(id)r155 widthAnchor];
    r157 = [(id)r153 constraintLessThanOrEqualToAnchor:r156 constant:@selector(ignore)];
    r158 = [(id)r7 centerXAnchor];
    r159 = [self view];
    r160 = [(id)r159 centerXAnchor];
    r161 = [(id)r158 constraintEqualToAnchor:r160];
    r162 = [(id)r7 centerYAnchor];
    r163 = [self view];
    r164 = [(id)r163 safeAreaLayoutGuide];
    r165 = [(id)r164 centerYAnchor];
    r166 = [(id)r162 constraintEqualToAnchor:r165];
    r167 = [(id)r7 heightAnchor];
    r168 = [self view];
    r169 = [(id)r168 safeAreaLayoutGuide];
    r170 = [(id)r169 heightAnchor];
    r171 = [(id)r167 constraintLessThanOrEqualToAnchor:r170 constant:@selector(ignore)];
    r172 = [(id)r16 leadingAnchor];
    r173 = [(id)r7 leadingAnchor];
    r174 = [(id)r172 constraintEqualToAnchor:r173];
    r175 = [(id)r16 trailingAnchor];
    r176 = [(id)r7 trailingAnchor];
    r177 = [(id)r175 constraintEqualToAnchor:r176];
    r178 = [(id)r16 topAnchor];
    r179 = [(id)r7 topAnchor];
    r180 = [(id)r178 constraintEqualToAnchor:r179];
    r181 = [(id)r16 bottomAnchor];
    r182 = [(id)r7 bottomAnchor];
    r183 = [(id)r181 constraintEqualToAnchor:r182];
    r184 = [(id)r19 leadingAnchor];
    r185 = [(id)r16 contentLayoutGuide];
    r186 = [(id)r185 leadingAnchor];
    r187 = [(id)r184 constraintEqualToAnchor:r186 constant:@selector(ignore)];
    r188 = [(id)r19 trailingAnchor];
    r189 = [(id)r16 contentLayoutGuide];
    r190 = [(id)r189 trailingAnchor];
    r191 = [(id)r188 constraintEqualToAnchor:r190 constant:@selector(ignore)];
    r192 = [(id)r19 topAnchor];
    r193 = [(id)r16 contentLayoutGuide];
    r194 = [(id)r193 topAnchor];
    r195 = [(id)r192 constraintEqualToAnchor:r194 constant:@selector(ignore)];
    r196 = [(id)r19 bottomAnchor];
    r197 = [(id)r16 contentLayoutGuide];
    r198 = [(id)r197 bottomAnchor];
    r199 = [(id)r196 constraintEqualToAnchor:r198 constant:@selector(ignore)];
    r200 = [(id)r19 widthAnchor];
    r201 = [(id)r16 frameLayoutGuide];
    r202 = [(id)r201 widthAnchor];
    r203 = [(id)r200 constraintEqualToAnchor:r202 constant:@selector(ignore)];
    r204 = [NSArray arrayWithObjects:&local_0x1f8 count:15];
    r205 = [NSLayoutConstraint activateConstraints:r204];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x220f4c;
    return;

label_0x220f4c: ;

label_0x2201f0: ;
label_0x22021c: ;
label_0x2202b8: ;
label_0x2204d0: ;
    return;
}

// [0x220f50..0x220fe4]
- (id)label:(id)label style:(id)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [UILabel new];
    r2 = [(id)r1 setText:label];
    r3 = [(id)r1 setNumberOfLines:0];
    r4 = [UIFont preferredFontForTextStyle:style];
    r5 = [(id)r1 setFont:r4];
    r6 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r7 = [UIColor labelColor];
    r8 = [(id)r1 setTextColor:r7];
    return r1;
}

// [0x220fe4..0x221044]
- (void)updateRemaining:(double)updateRemaining {
    DYVal r1, r2, r3;
    r1 = [NSString stringWithFormat:@"还剩 %ld 秒开奖"];
    r2 = [self countdown];
    r3 = [(id)r2 setText:r1];
    return;
}

// [0x221044..0x221094]
- (void)jump {
    DYVal r1, r2;
    r1 = [self choice];
    if (!r1) goto label_0x22108c;
    r2 = [self choice];
    (r2[0x10])(r2, 1);
    return;
    return;

label_0x22108c: ;
    return;
}

// [0x221094..0x2210e4]
- (void)ignore {
    DYVal r1, r2;
    r1 = [self choice];
    if (!r1) goto label_0x2210dc;
    r2 = [self choice];
    (r2[0x10])(r2, 0);
    return;
    return;

label_0x2210dc: ;
    return;
}

// [0x2210e4..0x2210f0]
- (id)record {
    return self->_record;
}

// [0x2210f0..0x22111c]
- (void)setRecord:(id)record {
    self->_record = record;
    return;
}

// [0x22111c..0x221128]
- (id)countdown {
    return self->_countdown;
}

// [0x221128..0x221154]
- (void)setCountdown:(id)countdown {
    self->_countdown = countdown;
    return;
}

// [0x221154..0x221160]
- (id /* block */)choice {
    return self->_choice;
}

// [0x221160..0x22116c]
- (void)setChoice:(id /* block */)choice {
    self->_choice = choice;
    return;
}

// [0x22116c..0x221198]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
