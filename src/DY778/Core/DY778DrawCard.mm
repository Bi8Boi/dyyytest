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
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(hasPrefix:), @"dy778");
    if ((r4 & 1)) goto label_0x21f67c;
    r5 = DYMsg(@[@"lottery", @"redenvelope", @"redpacket", @"luckybag", @"popup", @"alertview", @"hybridpanel", @"lynxview", @"dialog", @"anniex", @"resultpanel", @"modalsheet"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x21f67c;

label_0x21f64c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x21f65c;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"lottery", @"redenvelope", @"redpacket", @"luckybag", @"popup", @"alertview", @"hybridpanel", @"lynxview", @"dialog", @"anniex", @"resultpanel", @"modalsheet"]);
    r7 = DYMsg(r3, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x21f684;
    if ((0 + 1) < r5) goto label_0x21f650;
    r8 = DYMsg(@[@"lottery", @"redenvelope", @"redpacket", @"luckybag", @"popup", @"alertview", @"hybridpanel", @"lynxview", @"dialog", @"anniex", @"resultpanel", @"modalsheet"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x21f64c;

label_0x21f67c: ;
    goto label_0x21f688;

label_0x21f684: ;
    if (stack_chk_guard != v8) goto label_0x21f6a0;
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
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x21f6e0;
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = DYCallSDK(CGRectIsEmpty, r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x21f6e8;

label_0x21f6e0: ;
    goto label_0x21f758;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetMidX, r4);
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYCallSDK(CGRectGetMidY, r6);
    r8 = DYMsg(arg0, @selector(window));
    r9 = DYMsg(arg0, @selector(window));
    r10 = DYMsg(arg0, @selector(convertPoint:toView:), r9, v3);
    r11 = DYMsg(r8, @selector(hitTest:withEvent:), 0, v3);
    if (r11 == arg0) goto label_0x21f750;
    r12 = DYMsg(r11, @selector(isDescendantOfView:), arg0);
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(objc_getClass("NSMutableString"), @selector(new));
    r3 = DYMsg(arg0, @selector(superview));

label_0x21f7c8: ;
    if (!r3) goto label_0x21f824;
    r4 = DYMsg(r3, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(lowercaseString));
    r7 = hook_or_fn_0x21fe2c(r6);
    if ((r7 & 1)) goto label_0x21f824;
    r8 = DYMsg(r3, @selector(superview));
    goto label_0x21f7c8;
    r9 = DYMsg(r1, @selector(count));
    if (!r9) goto label_0x21fba8;
    if (0 > 0x13f) goto label_0x21fba8;
    r10 = DYMsg(r1, @selector(lastObject));
    r11 = DYMsg(r1, @selector(removeLastObject));
    r12 = hook_or_fn_0x21e2cc(r10);
    if (!r12) goto label_0x21fb80;
    r13 = DYMsg(objc_getClass("WKWebView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r10, r13);
    if ((r14 & 1)) goto label_0x21fbfc;
    if (!DYCallSDK(NSClassFromString, @"LynxView")) goto label_0x21f898;
    r15 = DYCallSDK(objc_opt_isKindOfClass, r10, DYCallSDK(NSClassFromString, @"LynxView"));
    if ((r15 & 1)) goto label_0x21fbfc;
    r16 = DYMsg(r10, @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16, DYCallSDK(NSClassFromString, @"LynxView"));
    r18 = DYMsg(r17, @selector(lowercaseString));
    r19 = DYMsg(r18, @selector(hasPrefix:), @"dy778");
    if ((r19 & 1)) goto label_0x21fb7c;
    r20 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r10, r20, @"dy778");
    if ((r21 & 1)) goto label_0x21fb7c;
    r22 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r10, r22, @"dy778");
    if ((r23 & 1)) goto label_0x21fb7c;
    r24 = hook_or_fn_0x21fe2c(r18, r22, @"dy778");
    r25 = DYMsg(r10, @selector(subviews));
    r26 = DYMsg(r1, @selector(addObjectsFromArray:), r25);
    r27 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r10, r27, r25);
    if (!(r28 & 1)) goto label_0x21f92c;
    r29 = DYMsg(r10, @selector(text));
    goto label_0x21f93c;

label_0x21f92c: ;
    r30 = DYMsg(r10, @selector(accessibilityLabel));

label_0x21f93c: ;
    r31 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r10, r31);
    if (!(r32 & 1)) goto label_0x21f9bc;
    r33 = DYMsg(r10, @selector(currentTitle));
    if (r33) goto label_0x21f99c;
    r34 = DYMsg(r10, @selector(currentAttributedTitle));
    r35 = DYMsg(r34, @selector(string));
    if (r33) goto label_0x21f9b0;
    r36 = DYMsg(((r35 == 0) ? DYVal(v0 ) : DYVal(r35)), @selector(length));
    if (!r36) goto label_0x21fa14;
    r37 = DYMsg(r2, @selector(appendString:), ((r35 == 0) ? DYVal(v0 ) : DYVal(r35)));
    r38 = hook_or_fn_0x21fdbc(((r35 == 0) ? DYVal(v0 ) : DYVal(r35)), r31, ((r35 == 0) ? DYVal(v0 ) : DYVal(r35)));
    r39 = DYMsg(r38, @selector(isEqual:), @"知道了");
    if ((r39 & 1)) goto label_0x21fa0c;
    r40 = DYMsg(r38, @selector(isEqual:), @"我知道了");
    if (!(r40 & 1)) goto label_0x21fa1c;

label_0x21fa0c: ;
    goto label_0x21fa3c;
    goto label_0x21fb6c;

label_0x21fa1c: ;
    r41 = DYMsg(@[@"关闭", @"关闭弹窗", @"关闭福袋弹窗", @"×", @"✕", @"✖"], @selector(containsObject:), ((@"dy778" == 0) ? DYVal(@"" ) : DYVal(@"dy778")));
    if (!r41) goto label_0x21fac8;
    if (r41 < 0) goto label_0x21facc;
    if (!r10) goto label_0x21fac0;

label_0x21fa78: ;
    if (r10 > arg0) goto label_0x21fac0;
    r42 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r10, r42);
    if ((r43 & 1)) goto label_0x21fad8;
    r44 = DYMsg(r10, @selector(superview));
    if (r44) goto label_0x21fa78;

label_0x21fac0: ;
    goto label_0x21fb64;

label_0x21facc: ;
    goto label_0x21fb70;
    r45 = DYMsg(r2, @selector(allControlEvents));
    r46 = DYMsg(r2, @selector(isEnabled));
    if (!r46) goto label_0x21fb58;
    r47 = DYMsg(r2, @selector(isUserInteractionEnabled));
    if (!r47) goto label_0x21fb5c;
    if (!((r10 == arg0) ? DYVal(r24 ) : DYVal(64))) goto label_0x21fb5c;
    r48 = DYMsg(r2, @selector(bounds));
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
    r50 = DYMsg(r1, @selector(count));
    if (((r50 == 0) & 1)) goto label_0x21fbf4;
    r51 = hook_or_fn_0x21fc4c(r2);
    if (r50 == 0) goto label_0x21fbf4;
    r52 = hook_or_fn_0x21e224(r2, 0x88bb1a);
    if (!(r52 & 1)) goto label_0x21fc30;

label_0x21fbf4: ;
    goto label_0x21fc08;
    return 0;
    r53 = hook_or_fn_0x21e27c(r2, 0x88bb1a);
    r54 = DYMsg(r2, @selector(sendActionsForControlEvents:), @"dy778");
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
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x21fc88;
    r3 = DYMsg(r1, @selector(length));
    if (r3 <= 0x708) goto label_0x21fcb8;

label_0x21fc88: ;
    if (stack_chk_guard != v8) goto label_0x21fdb8;
    return 0;

label_0x21fcb8: ;
    if ((0 & 1)) goto label_0x21fccc;
    r4 = DYMsg(r1, @selector(containsString:), @"超级福袋");
    if (!(r4 & 1)) goto label_0x21fcd4;

label_0x21fccc: ;
    goto label_0x21fcec;

label_0x21fcd4: ;
    r5 = DYMsg(r1, @selector(containsString:), @"福袋");

label_0x21fcec: ;
    r6 = DYMsg(r1, @selector(containsString:), @"红包");
    if (!((r6 != 0) ? (((r5 != 0) ? DYVal(2 ) : DYVal(0)) == 0) : ((r5 != 0) ? DYVal(2 ) : DYVal(0)))) goto label_0x21fc8c;
    r7 = DYMsg(@[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r7) goto label_0x21fd64;

label_0x21fd2c: ;
    if ((*DYVal(v8)) == (*(((r5 != 0) ? DYVal(2 ) : DYVal(0)) == 0))) goto label_0x21fd3c;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */]);

label_0x21fd3c: ;
    r9 = DYMsg(r1, @selector(containsString:), v8[0]);
    if ((r9 & 1)) goto label_0x21fc88;
    if ((0 + 1) < r7) goto label_0x21fd30;
    r10 = DYMsg(@[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r10) goto label_0x21fd2c;
    r11 = DYMsg(@[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r11) goto label_0x21fc88;

label_0x21fd84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x21fd94;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */]);
    r13 = DYMsg(r1, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r13 & 1)) goto label_0x21fc8c;
    if ((0 + 1) < r11) goto label_0x21fd88;
    r14 = DYMsg(@[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg0, @selector(componentsSeparatedByCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(componentsJoinedByString:), @"");
    return r3;
}

// [0x21fe2c..0x21fe84]
DYVal hook_or_fn_0x21fe2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(containsString:), @"superluckybag");
    if ((r1 & 1)) goto label_0x21fe5c;
    r2 = DYMsg(arg0, @selector(containsString:), @"superlottery");
    if (!(r2 & 1)) goto label_0x21fe64;

label_0x21fe5c: ;
    goto label_0x21fe74;

label_0x21fe64: ;
    r3 = DYMsg(arg0, @selector(containsString:), @"ecommercelottery");
    return r3;

label_0x21fe74: ;
    return (DYVal)DYVal();
}

// [0x221198..0x221200] // GlobalBlock struct @ 0x7439d0 | Refs: UIColor
DYVal __global_block_invoke_0x221198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x2211d4;
    goto label_0x2211e8;

label_0x2211d4: ;

label_0x2211e8: ;
    r2 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778DrawCard")), @selector(viewDidLoad));
    if (!self) goto label_0x21fed4;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x21fed4: ;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r4 = DYMsg(r3, @selector(colorWithAlphaComponent:), v2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(objc_getClass("UIView"), @selector(new));
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r9 = DYMsg(r7, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r7, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 22);
    r12 = DYMsg(r7, @selector(setClipsToBounds:), 1);
    r13 = DYMsg(r7, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(addSubview:), r7);
    r16 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    r17 = DYMsg(r16, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r18 = DYMsg(r7, @selector(addSubview:), r16);
    r19 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r20 = DYMsg(r19, @selector(setAxis:), 1);
    r21 = DYMsg(r19, @selector(setSpacing:), 1);
    r22 = DYMsg(r19, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r23 = DYMsg(r16, @selector(addSubview:), r19);
    r24 = DYMsg(self, @selector(record));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"kind");
    r26 = DYMsg(r25, @selector(isEqual:), @"lucky");
    r27 = DYMsg(self, @selector(label:style:), ((r26 != 0) ? DYVal(@"福袋即将开奖" ) : DYVal(@"超级福袋即将开奖")), DYVal(UIFontTextStyleHeadline));
    r28 = DYMsg(r19, @selector(addArrangedSubview:), r27);
    r29 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    r30 = DYMsg(r29, @selector(setClipsToBounds:), 1);
    r31 = DYMsg(r29, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), 25);
    r33 = DYMsg(r29, @selector(setContentMode:), 2);
    r34 = DYMsg(r29, @selector(widthAnchor));
    r35 = DYMsg(r34, @selector(constraintEqualToConstant:), 2);
    r36 = DYMsg(r29, @selector(heightAnchor));
    r37 = DYMsg(r36, @selector(constraintEqualToConstant:), 2);
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r39 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r38);
    r40 = DYMsg(self, @selector(record));
    r41 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"avatar");
    r42 = DYMsg(self, @selector(record));
    r43 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"room");
    r44 = hook_or_fn_0x2147c0(r29, r41, r43, 2);
    r45 = DYMsg(self, @selector(record));
    r46 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"name");
    r47 = DYMsg(r46, @selector(length));
    if (!r47) goto label_0x2201e8;
    r48 = DYMsg(self, @selector(record));
    r49 = DYMsg(r48, @selector(objectForKeyedSubscript:), @"name");
    goto label_0x2201f0;

label_0x2201e8: ;
    r50 = DYMsg(self, @selector(label:style:), @"已参与的直播间", DYVal(UIFontTextStyleBody));
    if (!r47) goto label_0x22021c;
    r51 = DYMsg(self, @selector(record));
    r52 = DYMsg(r51, @selector(objectForKeyedSubscript:), @"handle");
    r53 = DYMsg(r52, @selector(length));
    if (!r53) goto label_0x2202b0;
    r54 = DYMsg(self, @selector(record));
    r55 = DYMsg(r54, @selector(objectForKeyedSubscript:), @"handle");
    r56 = DYMsg(@"抖音号：", @selector(stringByAppendingString:), r55);
    goto label_0x2202b8;

label_0x2202b0: ;
    r57 = DYMsg(self, @selector(label:style:), @"抖音号暂未返回", DYVal(UIFontTextStyleCaption1));
    r58 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r59 = DYMsg(r57, @selector(setTextColor:), r58);
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 2);
    r61 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r60);
    r62 = DYMsg(r61, @selector(setAxis:), 1);
    r63 = DYMsg(r61, @selector(setSpacing:), 1);
    r64 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 2);
    r65 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r64);
    r66 = DYMsg(r65, @selector(setSpacing:), r64);
    r67 = DYMsg(r65, @selector(setAlignment:), 3);
    r68 = DYMsg(r19, @selector(addArrangedSubview:), r65);
    r69 = DYMsg(objc_getClass("UIView"), @selector(new));
    r70 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x221198);
    r71 = DYMsg(r69, @selector(setBackgroundColor:), r70);
    r72 = DYMsg(r69, @selector(layer));
    r73 = DYMsg(r72, @selector(setCornerRadius:), 14);
    r74 = DYMsg(r19, @selector(addArrangedSubview:), r69);
    r75 = DYMsg(self, @selector(label:style:), @"本轮奖品", DYVal(UIFontTextStyleCaption1));
    r76 = DYMsg(r75, @selector(setTextAlignment:), 1);
    r77 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r78 = DYMsg(r75, @selector(setTextColor:), r77);
    r79 = DYMsg(self, @selector(record));
    r80 = DYMsg(r79, @selector(objectForKeyedSubscript:), @"prize");
    r81 = DYMsg(r80, @selector(length));
    if (!r81) goto label_0x220498;
    r82 = DYMsg(self, @selector(record));
    r83 = DYMsg(r82, @selector(objectForKeyedSubscript:), @"prize");
    goto label_0x2204a4;

label_0x220498: ;

label_0x2204a4: ;
    r84 = DYMsg(r82, @selector(label:style:), @"本场福袋", DYVal(UIFontTextStyleHeadline));
    if (!r81) goto label_0x2204d0;
    r85 = DYMsg(r84, @selector(setTextAlignment:), 1);
    r86 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 2);
    r87 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r86);
    r88 = DYMsg(r87, @selector(setAxis:), 1);
    r89 = DYMsg(r87, @selector(setSpacing:), 1);
    r90 = DYMsg(r87, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r91 = DYMsg(r69, @selector(addSubview:), r87);
    r92 = DYMsg(r87, @selector(leadingAnchor));
    r93 = DYMsg(r69, @selector(leadingAnchor));
    r94 = DYMsg(r92, @selector(constraintEqualToAnchor:constant:), r93, 2);
    r95 = DYMsg(r87, @selector(trailingAnchor));
    r96 = DYMsg(r69, @selector(trailingAnchor));
    r97 = DYMsg(r95, @selector(constraintEqualToAnchor:constant:), r96, 2);
    r98 = DYMsg(r87, @selector(topAnchor));
    r99 = DYMsg(r69, @selector(topAnchor));
    r100 = DYMsg(r98, @selector(constraintEqualToAnchor:constant:), r99, 2);
    r101 = DYMsg(r87, @selector(bottomAnchor));
    r102 = DYMsg(r69, @selector(bottomAnchor));
    r103 = DYMsg(r101, @selector(constraintEqualToAnchor:constant:), r102, 2);
    r104 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 4);
    r105 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r104);
    r106 = DYMsg(self, @selector(label:style:), @"即将开奖", DYVal(UIFontTextStyleSubheadline));
    r107 = DYMsg(self, @selector(setCountdown:), r106);
    r108 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r109 = DYMsg(self, @selector(countdown));
    r110 = DYMsg(r109, @selector(setTextColor:), r108);
    r111 = DYMsg(self, @selector(countdown));
    r112 = DYMsg(r19, @selector(addArrangedSubview:), r111);
    r113 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r114 = DYMsg(r113, @selector(setTitle:forState:), @"一键跳转直播间", 0);
    r115 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r116 = DYMsg(r113, @selector(setBackgroundColor:), r115);
    r117 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r118 = DYMsg(r113, @selector(setTitleColor:forState:), r117, 0);
    r119 = DYMsg(r113, @selector(layer));
    r120 = DYMsg(r119, @selector(setCornerRadius:), 13);
    r121 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r122 = DYMsg(r113, @selector(titleLabel));
    r123 = DYMsg(r122, @selector(setFont:), r121);
    r124 = DYMsg(r113, @selector(titleLabel));
    r125 = DYMsg(r124, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r126 = DYMsg(r113, @selector(setContentEdgeInsets:), 1);
    r127 = DYMsg(r113, @selector(heightAnchor));
    r128 = DYMsg(r127, @selector(constraintGreaterThanOrEqualToConstant:), 1);
    r129 = DYMsg(r128, @selector(setActive:), 1);
    r130 = DYMsg(r113, @selector(addTarget:action:forControlEvents:), self, @selector(jump), 64);
    r131 = DYMsg(r19, @selector(addArrangedSubview:), r113);
    r132 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r133 = DYMsg(r132, @selector(setTitle:forState:), @"忽略", 0);
    r134 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r135 = DYMsg(r132, @selector(setTitleColor:forState:), r134, 0);
    r136 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r137 = DYMsg(r132, @selector(titleLabel));
    r138 = DYMsg(r137, @selector(setFont:), r136);
    r139 = DYMsg(r132, @selector(titleLabel));
    r140 = DYMsg(r139, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r141 = DYMsg(r132, @selector(heightAnchor));
    r142 = DYMsg(r141, @selector(constraintGreaterThanOrEqualToConstant:), 1);
    r143 = DYMsg(r142, @selector(setActive:), 1);
    r144 = DYMsg(r132, @selector(addTarget:action:forControlEvents:), self, @selector(ignore), 64);
    r145 = DYMsg(r19, @selector(addArrangedSubview:), r132);
    r146 = DYMsg(r7, @selector(widthAnchor));
    r147 = DYMsg(r146, @selector(constraintEqualToConstant:), r132);
    r148 = DYMsg(r147, @selector(setPriority:), r132);
    r149 = DYMsg(r16, @selector(heightAnchor));
    r150 = DYMsg(r19, @selector(heightAnchor));
    r151 = DYMsg(r149, @selector(constraintEqualToAnchor:constant:), r150, @selector(ignore));
    r152 = DYMsg(r151, @selector(setPriority:), r150);
    r153 = DYMsg(r7, @selector(widthAnchor));
    r154 = DYMsg(self, @selector(view));
    r155 = DYMsg(r154, @selector(safeAreaLayoutGuide));
    r156 = DYMsg(r155, @selector(widthAnchor));
    r157 = DYMsg(r153, @selector(constraintLessThanOrEqualToAnchor:constant:), r156, @selector(ignore));
    r158 = DYMsg(r7, @selector(centerXAnchor));
    r159 = DYMsg(self, @selector(view));
    r160 = DYMsg(r159, @selector(centerXAnchor));
    r161 = DYMsg(r158, @selector(constraintEqualToAnchor:), r160);
    r162 = DYMsg(r7, @selector(centerYAnchor));
    r163 = DYMsg(self, @selector(view));
    r164 = DYMsg(r163, @selector(safeAreaLayoutGuide));
    r165 = DYMsg(r164, @selector(centerYAnchor));
    r166 = DYMsg(r162, @selector(constraintEqualToAnchor:), r165);
    r167 = DYMsg(r7, @selector(heightAnchor));
    r168 = DYMsg(self, @selector(view));
    r169 = DYMsg(r168, @selector(safeAreaLayoutGuide));
    r170 = DYMsg(r169, @selector(heightAnchor));
    r171 = DYMsg(r167, @selector(constraintLessThanOrEqualToAnchor:constant:), r170, @selector(ignore));
    r172 = DYMsg(r16, @selector(leadingAnchor));
    r173 = DYMsg(r7, @selector(leadingAnchor));
    r174 = DYMsg(r172, @selector(constraintEqualToAnchor:), r173);
    r175 = DYMsg(r16, @selector(trailingAnchor));
    r176 = DYMsg(r7, @selector(trailingAnchor));
    r177 = DYMsg(r175, @selector(constraintEqualToAnchor:), r176);
    r178 = DYMsg(r16, @selector(topAnchor));
    r179 = DYMsg(r7, @selector(topAnchor));
    r180 = DYMsg(r178, @selector(constraintEqualToAnchor:), r179);
    r181 = DYMsg(r16, @selector(bottomAnchor));
    r182 = DYMsg(r7, @selector(bottomAnchor));
    r183 = DYMsg(r181, @selector(constraintEqualToAnchor:), r182);
    r184 = DYMsg(r19, @selector(leadingAnchor));
    r185 = DYMsg(r16, @selector(contentLayoutGuide));
    r186 = DYMsg(r185, @selector(leadingAnchor));
    r187 = DYMsg(r184, @selector(constraintEqualToAnchor:constant:), r186, @selector(ignore));
    r188 = DYMsg(r19, @selector(trailingAnchor));
    r189 = DYMsg(r16, @selector(contentLayoutGuide));
    r190 = DYMsg(r189, @selector(trailingAnchor));
    r191 = DYMsg(r188, @selector(constraintEqualToAnchor:constant:), r190, @selector(ignore));
    r192 = DYMsg(r19, @selector(topAnchor));
    r193 = DYMsg(r16, @selector(contentLayoutGuide));
    r194 = DYMsg(r193, @selector(topAnchor));
    r195 = DYMsg(r192, @selector(constraintEqualToAnchor:constant:), r194, @selector(ignore));
    r196 = DYMsg(r19, @selector(bottomAnchor));
    r197 = DYMsg(r16, @selector(contentLayoutGuide));
    r198 = DYMsg(r197, @selector(bottomAnchor));
    r199 = DYMsg(r196, @selector(constraintEqualToAnchor:constant:), r198, @selector(ignore));
    r200 = DYMsg(r19, @selector(widthAnchor));
    r201 = DYMsg(r16, @selector(frameLayoutGuide));
    r202 = DYMsg(r201, @selector(widthAnchor));
    r203 = DYMsg(r200, @selector(constraintEqualToAnchor:constant:), r202, @selector(ignore));
    r204 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1f8, 15);
    r205 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r204);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x220f4c;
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
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(r1, @selector(setText:), label);
    r3 = DYMsg(r1, @selector(setNumberOfLines:), 0);
    r4 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), style);
    r5 = DYMsg(r1, @selector(setFont:), r4);
    r6 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r8 = DYMsg(r1, @selector(setTextColor:), r7);
    return r1;
}

// [0x220fe4..0x221044]
- (void)updateRemaining:(double)updateRemaining {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"还剩 %ld 秒开奖");
    r2 = DYMsg(self, @selector(countdown));
    r3 = DYMsg(r2, @selector(setText:), r1);
    return;
}

// [0x221044..0x221094]
- (void)jump {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(choice));
    if (!r1) goto label_0x22108c;
    r2 = DYMsg(self, @selector(choice));
    (r2[0x10])(r2, 1);
    return;
    return;

label_0x22108c: ;
    return;
}

// [0x221094..0x2210e4]
- (void)ignore {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(choice));
    if (!r1) goto label_0x2210dc;
    r2 = DYMsg(self, @selector(choice));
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


@end
