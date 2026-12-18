// ============================================================================
//  TKKSFilterPillBar.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSFilterPillBar : UIView
//  Layout    : Binary Class @ 0x882280 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 14 methods, 0 helper/hook funcs
//  Class Refs: NSArray, NSLayoutConstraint, NSMutableArray, TKKSConfig, TKKSGlassCardView, UIButton, UIColor, UIFont
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSFilterPillBar

@implementation TKKSFilterPillBar

// [0x1360fc..0x136140]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFilterPillBar")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x136134;
    r2 = DYMsg(r1, @selector(setupPills));

label_0x136134: ;
    return r1;
}

// [0x136140..0x1364f4]
- (void)setupPills {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x80;
    DYVal stack_chk_guard, v3;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(count));
    if (0 >= r5) goto label_0x136494;
    r6 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r1, v3);
    r7 = DYMsg(r6, @selector(setInteractiveGlass:), 1);
    r8 = DYMsg(self, @selector(addSubview:), r6);
    r9 = DYMsg(r3, @selector(addObject:), r6);
    r10 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r11 = DYMsg(r10, @selector(setTag:), 0);
    r12 = DYMsg(r10, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r13 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r10, @selector(setTitle:forState:), r13, 0);
    r15 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r13, 0);
    r16 = DYMsg(r10, @selector(titleLabel));
    r17 = DYMsg(r16, @selector(setFont:), r15);
    r18 = DYMsg(r10, @selector(setContentHorizontalAlignment:), 0);
    r19 = DYMsg(r10, @selector(setContentVerticalAlignment:), 0);
    r20 = DYMsg(r10, @selector(addTarget:action:forControlEvents:), self, @selector(handleButtonTap:), 64);
    r21 = DYMsg(r6, @selector(contentView));
    r22 = DYMsg(r21, @selector(addSubview:), r10);
    r23 = DYMsg(r10, @selector(leadingAnchor));
    r24 = DYMsg(r6, @selector(contentView));
    r25 = DYMsg(r24, @selector(leadingAnchor));
    r26 = DYMsg(r23, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(r10, @selector(trailingAnchor));
    r28 = DYMsg(r6, @selector(contentView));
    r29 = DYMsg(r28, @selector(trailingAnchor));
    r30 = DYMsg(r27, @selector(constraintEqualToAnchor:), r29);
    r31 = DYMsg(r10, @selector(topAnchor));
    r32 = DYMsg(r6, @selector(contentView));
    r33 = DYMsg(r32, @selector(topAnchor));
    r34 = DYMsg(r31, @selector(constraintEqualToAnchor:), r33);
    r35 = DYMsg(r10, @selector(bottomAnchor));
    r36 = DYMsg(r6, @selector(contentView));
    r37 = DYMsg(r36, @selector(bottomAnchor));
    r38 = DYMsg(r35, @selector(constraintEqualToAnchor:), r37);
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 4);
    r40 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r39);
    r41 = DYMsg(r4, @selector(addObject:), r10);
    goto label_0x1361cc;

label_0x136494: ;
    r42 = DYMsg(r3, @selector(copy));
    self->_pillCards = r42;
    r43 = DYMsg(r4, @selector(copy));
    self->_buttons = r43;
    self->_selectedTab = 0;
    r44 = DYMsg(self, @selector(refreshSelectionVisuals));
    if (stack_chk_guard != 0) goto label_0x1364f0;
    return;

label_0x1364f0: ;

label_0x1361cc: ;
    return;
}

// [0x1364f4..0x136504]
- (void)setSelectedTab:(NSInteger)selectedTab {
    self->_selectedTab = selectedTab;
    return;
}

// [0x136504..0x136578]
- (void)handleButtonTap:(id)handleButtonTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(handleButtonTap, @selector(tag));
    r2 = DYMsg(self, @selector(selectedTab));
    if (r1 == r2) goto label_0x136570;
    r3 = DYMsg(self, @selector(setSelectedTab:), r1);
    r4 = DYMsg(self, @selector(onSelectTab));
    if (!r4) goto label_0x136570;
    r5 = DYMsg(self, @selector(onSelectTab));
    (r5[0x10])(r5, r1, r1);
    return;
    return;

label_0x136570: ;
    return;
}

// [0x136578..0x136898]
- (void)refreshSelectionVisuals {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20;
    DYVal v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(textColorForZone:), 0);
    if (!r2) goto label_0x1365cc;
    goto label_0x1365f8;

label_0x1365cc: ;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x1365f8: ;
    r4 = DYMsg(r2, @selector(colorWithAlphaComponent:), v2);
    if (!r4) goto label_0x136628;
    goto label_0x136640;

label_0x136628: ;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r6 = DYMsg(r2, @selector(colorWithAlphaComponent:), __global_block_0x13e4fc);
    if (!r6) goto label_0x136674;
    goto label_0x1366bc;

label_0x136674: ;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x20);
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(messageFilterOrder));

label_0x1366f8: ;
    r10 = DYMsg(self, @selector(buttons));
    r11 = DYMsg(r10, @selector(count));
    if (0 >= r11) goto label_0x136870;
    r12 = DYMsg(r9, @selector(count));
    if (0 >= r12) goto label_0x136740;
    r13 = DYMsg(r9, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r13, @selector(integerValue));

label_0x136740: ;
    r15 = DYMsg(self, @selector(selectedTab));
    r16 = DYMsg(self, @selector(pillCards));
    r17 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(self, @selector(buttons));
    r19 = DYMsg(r18, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(r19, @selector(setTag:), r14);
    r21 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r22 = DYMsg(r21, @selector(messageFilterTitleForTab:), r14);
    r23 = DYMsg(r19, @selector(currentTitle));
    r24 = DYMsg(r23, @selector(isEqualToString:), r22);
    if ((r24 & 1)) goto label_0x1367e4;
    r25 = DYMsg(r19, @selector(setTitle:forState:), r22, 0);

label_0x1367e4: ;
    r26 = DYMsg(r17, @selector(setTintAlpha:), v2);
    r27 = DYMsg(r17, @selector(setGlassTintColor:), ((r14 == r15) ? ((r14 == r15) ? DYVal(8 ) : DYVal(0)) : 0));
    r28 = hook_or_fn_0x13ebe0(0, ((r14 == r15) ? ((r14 == r15) ? DYVal(8 ) : DYVal(0)) : 0));
    r29 = DYMsg(r19, @selector(titleLabel));
    r30 = DYMsg(r29, @selector(setFont:), r28);
    r31 = DYMsg(r19, @selector(setTitleColor:forState:), ((r14 == r15) ? DYVal(r3 ) : DYVal(0x610db0)), 0);
    goto label_0x1366f8;
    return;

label_0x136640: ;
label_0x1366bc: ;
label_0x136870: ;
    return;
}

// [0x136898..0x136974]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFilterPillBar")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));

label_0x136908: ;
    r4 = DYMsg(self, @selector(pillCards));
    r5 = DYMsg(r4, @selector(count));
    if (0 >= r5) goto label_0x13696c;
    r6 = DYMsg(self, @selector(pillCards));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, 38));
    goto label_0x136908;

label_0x13696c: ;
    return;
}

// [0x136974..0x136980]
- (NSInteger)selectedTab {
    return self->_selectedTab;
}

// [0x136980..0x13698c]
- (id /* block */)onSelectTab {
    return self->_onSelectTab;
}

// [0x13698c..0x136998]
- (void)setOnSelectTab:(id /* block */)onSelectTab {
    self->_onSelectTab = onSelectTab;
    return;
}

// [0x136998..0x1369a4]
- (id)pillCards {
    return self->_pillCards;
}

// [0x1369a4..0x1369d0]
- (void)setPillCards:(id)pillCards {
    self->_pillCards = pillCards;
    return;
}

// [0x1369d0..0x1369dc]
- (id)buttons {
    return self->_buttons;
}

// [0x1369dc..0x136a08]
- (void)setButtons:(id)buttons {
    self->_buttons = buttons;
    return;
}


@end
