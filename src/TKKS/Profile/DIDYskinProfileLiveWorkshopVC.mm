// ============================================================================
//  DIDYskinProfileLiveWorkshopVC.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : DIDYskinProfileLiveWorkshopVC : UIViewController
//  Layout    : Binary Class @ 0x881790 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 28 methods, 0 helper/hook funcs
//  Pref Keys : DYInsDYskinProfileBgMode, DYInsDYskinProfileMode, DYInsDYskinProfileStatsGlow
//  Class Refs: DAITheme, NSDictionary, NSMutableArray, NSString, NSUserDefaults, TKKSConfig, UIBlurEffect, UIButton (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIDYskinProfileLiveWorkshopVC

@implementation DIDYskinProfileLiveWorkshopVC

// [0x118240..0x118d14]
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
    DYVal r161, r162;
    DYVal local_0x38, local_0x40;
    DYVal stack_chk_guard, v2, v3, v5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinProfileLiveWorkshopVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(self, @selector(setModeButtons:), r5);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(self, @selector(setToggleButtons:), r7);
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 10);
    r10 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r9);
    r11 = DYMsg(self, @selector(setSheetCard:), r10);
    r12 = DYMsg(self, @selector(sheetCard));
    r13 = DYMsg(r12, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 24);
    r15 = DYMsg(self, @selector(sheetCard));
    r16 = DYMsg(r15, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r18 = DYMsg(self, @selector(sheetCard));
    r19 = DYMsg(r18, @selector(setClipsToBounds:), 1);
    r20 = DYMsg(self, @selector(sheetCard));
    r21 = DYMsg(r20, @selector(layer));
    r22 = DYMsg(r21, @selector(setBorderWidth:), 0.6);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(self, @selector(sheetCard));
    r26 = DYMsg(r25, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderColor:), r24);
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(self, @selector(sheetCard));
    r30 = DYMsg(r28, @selector(addSubview:), r29);
    r31 = DYMsg(self, @selector(sheetCard));
    r32 = DYMsg(r31, @selector(contentView));
    r33 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 12, 180, 22));
    r34 = DYMsg(r33, @selector(setText:), @"我的主页实时装扮");
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"我的主页实时装扮", v3);
    r36 = DYMsg(r33, @selector(setFont:), r35);
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r38 = DYMsg(r33, @selector(setTextColor:), r37);
    r39 = DYMsg(r32, @selector(addSubview:), r33);
    r40 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 33, 210, 15));
    r41 = DYMsg(self, @selector(setSubLabel:), r40);
    r42 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r40, v3);
    r43 = DYMsg(self, @selector(subLabel));
    r44 = DYMsg(r43, @selector(setFont:), r42);
    r45 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r46 = DYMsg(self, @selector(subLabel));
    r47 = DYMsg(r46, @selector(setTextColor:), r45);
    r48 = DYMsg(self, @selector(subLabel));
    r49 = DYMsg(r32, @selector(addSubview:), r48);
    r50 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r51 = DYMsg(r50, @selector(setTag:), 0x2329);
    r52 = DYMsg(r50, @selector(setTitle:forState:), @"收起", 0);
    r53 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r54 = DYMsg(r50, @selector(setTitleColor:forState:), r53, 0);
    r55 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r53, 0);
    r56 = DYMsg(r50, @selector(titleLabel));
    r57 = DYMsg(r56, @selector(setFont:), r55);
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r55, 0);
    r59 = DYMsg(r50, @selector(setBackgroundColor:), r58);
    r60 = DYMsg(r50, @selector(layer));
    r61 = DYMsg(r60, @selector(setCornerRadius:), 13);
    r62 = DYMsg(r50, @selector(addTarget:action:forControlEvents:), self, @selector(handleFold), 64);
    r63 = DYMsg(r32, @selector(addSubview:), r50);
    r64 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r65 = DYMsg(r64, @selector(setTag:), 0x232a);
    r66 = DYMsg(r64, @selector(setTitle:forState:), @"完成", 0);
    r67 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r68 = DYMsg(r64, @selector(setTitleColor:forState:), r67, 0);
    r69 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r67, 0);
    r70 = DYMsg(r64, @selector(titleLabel));
    r71 = DYMsg(r70, @selector(setFont:), r69);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r69, 0, 64, v5);
    r73 = DYMsg(r64, @selector(setBackgroundColor:), r72);
    r74 = DYMsg(r64, @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerRadius:), 13);
    r76 = DYMsg(r64, @selector(addTarget:action:forControlEvents:), self, @selector(handleDone), 64);
    r77 = DYMsg(r32, @selector(addSubview:), r64);
    r78 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(init));
    r79 = DYMsg(self, @selector(setModeScroll:), r78);
    r80 = DYMsg(self, @selector(modeScroll));
    r81 = DYMsg(r80, @selector(setShowsHorizontalScrollIndicator:), 0);
    r82 = DYMsg(self, @selector(modeScroll));
    r83 = DYMsg(r82, @selector(setAlwaysBounceHorizontal:), 1);
    r84 = DYMsg(self, @selector(modeScroll));
    r85 = DYMsg(r32, @selector(addSubview:), r84);

label_0x1187e4: ;
    r86 = DYMsg(self, @selector(modeOptions));
    r87 = DYMsg(r86, @selector(count));
    if (0 >= r87) goto label_0x118964;
    r88 = DYMsg(self, @selector(modeOptions));
    r89 = DYMsg(r88, @selector(objectAtIndexedSubscript:), 0);
    r90 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r91 = DYMsg(r90, @selector(setTag:), 0);
    r92 = DYMsg(r90, @selector(setTitle:forState:), r89, 0);
    r93 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r89, 0);
    r94 = DYMsg(r90, @selector(titleLabel));
    r95 = DYMsg(r94, @selector(setFont:), r93);
    r96 = DYMsg(r90, @selector(layer));
    r97 = DYMsg(r96, @selector(setCornerRadius:), 15);
    r98 = DYMsg(r90, @selector(setContentEdgeInsets:), r93);
    r99 = DYMsg(r90, @selector(titleLabel));
    r100 = DYMsg(r99, @selector(font));
    r101 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x38, 1);
    r102 = DYMsg(r89, @selector(sizeWithAttributes:), r101);
    r103 = DYMsg(r90, @selector(setFrame:), CGRectMake(0.0, 2, 0.0, 32));
    r104 = DYMsg(r90, @selector(addTarget:action:forControlEvents:), self, @selector(handleSelectMode:), 64);
    r105 = DYMsg(self, @selector(modeScroll));
    r106 = DYMsg(r105, @selector(addSubview:), r90);
    r107 = DYMsg(self, @selector(modeButtons));
    r108 = DYMsg(r107, @selector(addObject:), r90);
    goto label_0x1187e4;

label_0x118964: ;
    r109 = DYMsg(self, @selector(modeScroll));
    r110 = DYMsg(r109, @selector(setContentSize:), v2);
    r111 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"自定义共享壁纸", @"封面全屏延展流光"]);
    r112 = DYMsg(self, @selector(setBgSeg:), r111);
    r113 = DYMsg(self, @selector(bgSeg));
    r114 = DYMsg(r113, @selector(addTarget:action:forControlEvents:), self, @selector(handleBgChanged:), 0x1000);
    r115 = DYMsg(self, @selector(bgSeg));
    r116 = DYMsg(r32, @selector(addSubview:), r115);
    r117 = DYMsg(@[@"界面净化", @"数据流光", @"网格玻璃", @"网格流光"], @selector(count));
    r118 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    if (0 >= r117) goto label_0x118acc;
    r119 = DYMsg(r118, @selector(setTag:), (0 + 0x1f4));
    r120 = DYMsg(@[@"界面净化", @"数据流光", @"网格玻璃", @"网格流光"], @selector(objectAtIndexedSubscript:), 0);
    r121 = DYMsg(r118, @selector(setTitle:forState:), r120, 0);
    r122 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r120, 0);
    r123 = DYMsg(r118, @selector(titleLabel));
    r124 = DYMsg(r123, @selector(setFont:), r122);
    r125 = DYMsg(r118, @selector(layer));
    r126 = DYMsg(r125, @selector(setCornerRadius:), 14);
    r127 = DYMsg(r118, @selector(addTarget:action:forControlEvents:), self, @selector(handleToggleChip:), 64);
    r128 = DYMsg(r32, @selector(addSubview:), r118);
    r129 = DYMsg(self, @selector(toggleButtons));
    r130 = DYMsg(r129, @selector(addObject:), r118);
    goto label_0x118a00;
    r131 = DYMsg(self, @selector(setMiniPillBtn:), r118);
    r132 = DYMsg(self, @selector(miniPillBtn));
    r133 = DYMsg(r132, @selector(setTitle:forState:), @"展开主页装扮", 0);
    r134 = DYMsg(self, @selector(miniPillBtn));
    r135 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r136 = DYMsg(r134, @selector(setTitleColor:forState:), r135, 0);
    r137 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r135, 0);
    r138 = DYMsg(self, @selector(miniPillBtn));
    r139 = DYMsg(r138, @selector(titleLabel));
    r140 = DYMsg(r139, @selector(setFont:), r137);
    r141 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r137, 0, 64, v5);
    r142 = DYMsg(self, @selector(miniPillBtn));
    r143 = DYMsg(r142, @selector(setBackgroundColor:), r141);
    r144 = DYMsg(self, @selector(miniPillBtn));
    r145 = DYMsg(r144, @selector(layer));
    r146 = DYMsg(r145, @selector(setCornerRadius:), 18);
    r147 = DYMsg(self, @selector(miniPillBtn));
    r148 = DYMsg(r147, @selector(layer));
    r149 = DYMsg(r148, @selector(setBorderWidth:), 0.8);
    r150 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r141, 0);
    r151 = DYMsg(r150, @selector(CGColor));
    r152 = DYMsg(self, @selector(miniPillBtn));
    r153 = DYMsg(r152, @selector(layer));
    r154 = DYMsg(r153, @selector(setBorderColor:), r151);
    r155 = DYMsg(self, @selector(miniPillBtn));
    r156 = DYMsg(r155, @selector(setHidden:), 1);
    r157 = DYMsg(self, @selector(miniPillBtn));
    r158 = DYMsg(r157, @selector(addTarget:action:forControlEvents:), self, @selector(handleExpand), 64);
    r159 = DYMsg(self, @selector(view));
    r160 = DYMsg(self, @selector(miniPillBtn));
    r161 = DYMsg(r159, @selector(addSubview:), r160);
    r162 = DYMsg(self, @selector(syncControlVisuals));
    if (stack_chk_guard != stack_chk_guard) goto label_0x118d10;
    return;

label_0x118d10: ;

label_0x118a00: ;
label_0x118acc: ;
    return;
}

// [0x118d14..0x118fb4]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinProfileLiveWorkshopVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(safeAreaInsets));
    r8 = DYMsg(self, @selector(sheetCard));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(((d10 - d0) + -196), -8, 0.5, 196));
    r10 = DYMsg(self, @selector(sheetCard));
    r11 = DYMsg(r10, @selector(contentView));
    r12 = DYMsg(r11, @selector(viewWithTag:), 0x232a);
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(-66, 14, 52, 28));
    r14 = DYMsg(r11, @selector(viewWithTag:), 0x2329);
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(-124, 14, 50, 28));
    r16 = DYMsg(self, @selector(modeScroll));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(0.0, 54, 50, 38));
    r18 = DYMsg(self, @selector(bgSeg));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(14, 102, 50, 32));

label_0x118f04: ;
    r20 = DYMsg(self, @selector(toggleButtons));
    r21 = DYMsg(r20, @selector(count));
    if (0 >= r21) goto label_0x118f6c;
    r22 = DYMsg(self, @selector(toggleButtons));
    r23 = DYMsg(r22, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(d0, d1, d2, 34));
    goto label_0x118f04;

label_0x118f6c: ;
    r25 = DYMsg(self, @selector(miniPillBtn));
    r26 = DYMsg(r25, @selector(setFrame:), CGRectMake(-44, d1, 118, 36));
    return;
}

// [0x118fb4..0x119318]
- (void)syncControlVisuals {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x2c, local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileMode));
    if (((r2 >> 63) & 1)) goto label_0x119034;
    r3 = DYMsg(self, @selector(modeOptions));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x119040;
    r5 = DYMsg(self, @selector(modeOptions));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r2);
    goto label_0x119048;

label_0x119034: ;
    goto label_0x11904c;

label_0x119040: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"可上下滑动上方真实主页 · %@");
    r8 = DYMsg(self, @selector(subLabel));
    r9 = DYMsg(r8, @selector(setText:), r7);
    r10 = DYMsg(self, @selector(modeButtons));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r11) goto label_0x119194;

label_0x1190cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1190dc;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r13 != r2) goto label_0x11911c;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x119138;

label_0x11911c: ;
    r15 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r16 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r15);
    if (r13 != r2) goto label_0x11915c;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x119170;
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r19 = DYMsg((*DYVal(v8))[0], @selector(setTitleColor:forState:), r18, 0);
    if ((0 + 1) < r11) goto label_0x1190d0;
    r20 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r20) goto label_0x1190cc;
    r21 = DYMsg(r1, @selector(profileBackgroundMode));
    r22 = DYMsg(self, @selector(bgSeg));
    r23 = DYMsg(r22, @selector(setSelectedSegmentIndex:), (r21 == 1));
    r24 = DYMsg(r1, @selector(profilePurifyEnabled));
    r25 = DYMsg(r1, @selector(profileStatsGlowEnabled));
    r26 = DYMsg(r1, @selector(profileGridGlassEnabled));
    r27 = DYMsg(r1, @selector(profileGridGlowEnabled));

label_0x119218: ;
    r28 = DYMsg(self, @selector(toggleButtons));
    r29 = DYMsg(r28, @selector(count));
    if (0 >= r29) goto label_0x1192fc;
    r30 = DYMsg(self, @selector(toggleButtons));
    r31 = DYMsg(r30, @selector(objectAtIndexedSubscript:), 0);
    if (&local_0x2c[0] != 1) goto label_0x119290;
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    goto label_0x1192ac;

label_0x119290: ;
    r33 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x1192ac: ;
    r34 = DYMsg(r31, @selector(setBackgroundColor:), v2);
    if (!(&local_0x2c[0] & 1)) goto label_0x1192d0;
    r35 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x1192e4;
    r36 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r37 = DYMsg(r31, @selector(setTitleColor:forState:), r36, 0);
    goto label_0x119218;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x119314;
    return;

label_0x119314: ;

label_0x119048: ;
label_0x11904c: ;
label_0x1190d0: ;
label_0x1190dc: ;
label_0x119138: ;
label_0x11915c: ;
label_0x119170: ;
label_0x119194: ;
label_0x1192d0: ;
label_0x1192e4: ;
label_0x1192fc: ;
    return;
}

// [0x119318..0x119380] // Keys: DYInsDYskinProfileMode
- (void)handleSelectMode:(id)handleSelectMode {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(handleSelectMode, @selector(tag));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), r1, @"DYInsDYskinProfileMode");
    r4 = DYMsg(r2, @selector(synchronize));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setProfileMode:), r1);
    r7 = DYMsg(self, @selector(syncControlVisuals));
    return;
}

// [0x119380..0x1193e8] // Keys: DYInsDYskinProfileBgMode
- (void)handleBgChanged:(id)handleBgChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(handleBgChanged, @selector(selectedSegmentIndex));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), r1, @"DYInsDYskinProfileBgMode");
    r4 = DYMsg(r2, @selector(synchronize));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setProfileBackgroundMode:), r1);
    r7 = DYMsg(self, @selector(syncControlVisuals));
    return;
}

// [0x1193e8..0x119514] // Keys: DYInsDYskinProfileStatsGlow
- (void)handleToggleChip:(id)handleToggleChip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(handleToggleChip, @selector(tag));
    if ((r3 - 0x1f4) > 3) goto label_0x1194fc;
    ((0x119464 + (DYVal(0x5c2232)[(r3 - 0x1f4)] << 2)))(handleToggleChip, _cmd, handleToggleChip);
    return;
    r4 = DYMsg(r1, @selector(profilePurifyEnabled));
    r5 = DYMsg(r1, @selector(setProfilePurifyEnabled:), handleToggleChip);
    r6 = DYMsg(r1, @selector(profilePurifyEnabled));
    goto label_0x1194f8;
    r7 = DYMsg(r1, @selector(profileGridGlassEnabled));
    r8 = DYMsg(r1, @selector(setProfileGridGlassEnabled:), r6);
    r9 = DYMsg(r1, @selector(profileGridGlassEnabled));
    goto label_0x1194f8;
    r10 = DYMsg(r1, @selector(profileGridGlowEnabled));
    r11 = DYMsg(r1, @selector(setProfileGridGlowEnabled:), r9);
    r12 = DYMsg(r1, @selector(profileGridGlowEnabled));
    goto label_0x1194f8;
    r13 = DYMsg(r1, @selector(profileStatsGlowEnabled));
    r14 = DYMsg(r1, @selector(setProfileStatsGlowEnabled:), r12);
    r15 = DYMsg(r1, @selector(profileStatsGlowEnabled));
    r16 = DYMsg(r2, @selector(setBool:forKey:), r15, @"DYInsDYskinProfileStatsGlow");
    r17 = DYMsg(r2, @selector(synchronize));
    r18 = DYMsg(self, @selector(syncControlVisuals));
    return;

label_0x1194f8: ;
label_0x1194fc: ;
    return;
}

// [0x119514..0x119560]
- (void)handleFold {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setCollapsed:), 1);
    r2 = DYMsg(self, @selector(sheetCard));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(self, @selector(miniPillBtn));
    r5 = DYMsg(r4, @selector(setHidden:), 0);
    return;
}

// [0x119560..0x1195ac]
- (void)handleExpand {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setCollapsed:), 0);
    r2 = DYMsg(self, @selector(miniPillBtn));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(self, @selector(sheetCard));
    r5 = DYMsg(r4, @selector(setHidden:), 0);
    return;
}

// [0x1195ac..0x1195b0]
- (void)handleDone {
    return;
}

// [0x1195b0..0x1195bc]
- (id)modeOptions {
    return self->_modeOptions;
}

// [0x1195bc..0x1195c8]
- (void)setModeOptions:(id)modeOptions {
    self->_modeOptions = modeOptions;
    return;
}

// [0x1195c8..0x1195d4]
- (id)sheetCard {
    return self->_sheetCard;
}

// [0x1195d4..0x119600]
- (void)setSheetCard:(id)sheetCard {
    self->_sheetCard = sheetCard;
    return;
}

// [0x119600..0x11960c]
- (id)miniPillBtn {
    return self->_miniPillBtn;
}

// [0x11960c..0x119638]
- (void)setMiniPillBtn:(id)miniPillBtn {
    self->_miniPillBtn = miniPillBtn;
    return;
}

// [0x119638..0x119644]
- (id)subLabel {
    return self->_subLabel;
}

// [0x119644..0x119670]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x119670..0x11967c]
- (id)modeScroll {
    return self->_modeScroll;
}

// [0x11967c..0x1196a8]
- (void)setModeScroll:(id)modeScroll {
    self->_modeScroll = modeScroll;
    return;
}

// [0x1196a8..0x1196b4]
- (id)modeButtons {
    return self->_modeButtons;
}

// [0x1196b4..0x1196e0]
- (void)setModeButtons:(id)modeButtons {
    self->_modeButtons = modeButtons;
    return;
}

// [0x1196e0..0x1196ec]
- (id)bgSeg {
    return self->_bgSeg;
}

// [0x1196ec..0x119718]
- (void)setBgSeg:(id)bgSeg {
    self->_bgSeg = bgSeg;
    return;
}

// [0x119718..0x119724]
- (id)toggleButtons {
    return self->_toggleButtons;
}

// [0x119724..0x119750]
- (void)setToggleButtons:(id)toggleButtons {
    self->_toggleButtons = toggleButtons;
    return;
}

// [0x119750..0x11975c]
- (BOOL)collapsed {
    return self->_collapsed;
}

// [0x11975c..0x119768]
- (void)setCollapsed:(BOOL)collapsed {
    self->_collapsed = collapsed;
    return;
}


@end
