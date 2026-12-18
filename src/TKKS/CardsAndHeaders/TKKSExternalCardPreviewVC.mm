// ============================================================================
//  TKKSExternalCardPreviewVC.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSExternalCardPreviewVC : UIViewController
//  Layout    : Binary Class @ 0x8818f8 | Instance Size: 104 bytes
//  Members   : 13 ivars, 13 properties, 35 methods, 1 helper/hook funcs
//  Class Refs: DAITheme, NSString, TKKSBackgroundView, TKKSCardWebSlotView, UIButton, UIFont, UIImage, UIImageSymbolConfiguration (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1204d0..0x12052c]
DYVal hook_or_fn_0x1204d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    double d8 = 0.0;
    if (d8 <= 40) goto label_0x120524;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setSlotHeight:), arg2);
    r2 = DYMsg(*(arg0 + 0x20), @selector(view));
    r3 = DYMsg(r2, @selector(setNeedsLayout));
    return *(arg0 + 0x20);

label_0x120524: ;
    return v0;
}

#pragma mark - @implementation TKKSExternalCardPreviewVC

@implementation TKKSExternalCardPreviewVC

// [0x11f88c..0x11ff08]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal local_0x20, local_0x48;
    DYVal v0, v3, v6;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSExternalCardPreviewVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self->_cardTemplate, @selector(defaultHeight));
    if (d0 <= 0.0) goto label_0x11f908;
    r6 = DYMsg(self->_cardTemplate, @selector(defaultHeight));
    goto label_0x11f910;

label_0x11f908: ;

label_0x11f910: ;
    self->_slotHeight = d0;
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 140, d2, d3));
    self->_bgView = r9;
    r10 = DYMsg(self->_bgView, @selector(setWallpaperScope:), 1);
    r11 = DYMsg(self->_bgView, @selector(setAutoresizingMask:), 18);
    r12 = DYMsg(self, @selector(view));
    r13 = DYMsg(r12, @selector(addSubview:), self->_bgView);
    r14 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 140, d2, d3));
    self->_scrollView = r14;
    r15 = DYMsg(self->_scrollView, @selector(setAlwaysBounceVertical:), 1);
    r16 = DYMsg(self->_scrollView, @selector(setShowsVerticalScrollIndicator:), 0);
    r17 = DYMsg(self, @selector(view));
    r18 = DYMsg(r17, @selector(addSubview:), self->_scrollView);
    r19 = DYMsg(self->_cardTemplate, @selector(cardId));
    r20 = DYCallSDK(arc4random_uniform, 0x1869f, self->_scrollView);
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"__ext_preview_%@_%u__");
    r22 = DYMsg(self->_cardTemplate, @selector(cardId));
    r23 = DYMsg(DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(alloc)), @selector(initWithInstanceId:cardId:isPrimaryInstance:initialHeight:glassMode:), r21, r22, 0, self->_glassMode, v6);
    self->_slotView = r23;
    *&local_0x48 = /* weak */ self;
    r24 = DYMsg(self->_slotView, @selector(setOnPreferredHeightChanged:), &local_0x20);
    r25 = DYMsg(self->_scrollView, @selector(addSubview:), self->_slotView);
    r26 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1.60807e-314, 140, d2, d3));
    self->_topBar = r26;
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r28 = DYMsg(r27, @selector(colorWithAlphaComponent:), self->_slotView);
    r29 = DYMsg(self->_topBar, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(self, @selector(view));
    r31 = DYMsg(r30, @selector(addSubview:), self->_topBar);
    r32 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_closeBtn = r32;
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r34 = DYMsg(self->_closeBtn, @selector(setBackgroundColor:), r33);
    r35 = DYMsg(self->_closeBtn, @selector(layer));
    r36 = DYMsg(r35, @selector(setCornerRadius:), 18);
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r38 = DYMsg(self->_closeBtn, @selector(setTintColor:), r37);
    r39 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, r22);
    r40 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"xmark", r39);
    r41 = DYMsg(self->_closeBtn, @selector(setImage:forState:), r40, 0);
    r42 = DYMsg(self->_closeBtn, @selector(addTarget:action:forControlEvents:), self, @selector(closeTapped), 64);
    r43 = DYMsg(self->_topBar, @selector(addSubview:), self->_closeBtn);
    r44 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 140, d2, d3));
    self->_titleLbl = r44;
    r45 = DYMsg(self->_cardTemplate, @selector(name));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x11fc68;
    r47 = DYMsg(self->_cardTemplate, @selector(name));
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"预览 · %@");
    goto label_0x11fc70;

label_0x11fc68: ;

label_0x11fc70: ;
    r49 = DYMsg(self->_titleLbl, @selector(setText:), @"外置卡片预览");
    if (!r46) goto label_0x11fc84;
    r50 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"外置卡片预览", v3);
    r51 = DYMsg(self->_titleLbl, @selector(setFont:), r50);
    r52 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r53 = DYMsg(self->_titleLbl, @selector(setTextColor:), r52);
    r54 = DYMsg(self->_titleLbl, @selector(setTextAlignment:), 1);
    r55 = DYMsg(self->_topBar, @selector(addSubview:), self->_titleLbl);
    r56 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_glassToggleBtn = r56;
    r57 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r58 = DYMsg(self->_glassToggleBtn, @selector(setBackgroundColor:), r57);
    r59 = DYMsg(self->_glassToggleBtn, @selector(layer));
    r60 = DYMsg(r59, @selector(setCornerRadius:), 15);
    r61 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r57, v3);
    r62 = DYMsg(self->_glassToggleBtn, @selector(titleLabel));
    r63 = DYMsg(r62, @selector(setFont:), r61);
    r64 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r65 = DYMsg(self->_glassToggleBtn, @selector(setTitleColor:forState:), r64, 0);
    r66 = DYMsg(self->_glassToggleBtn, @selector(setTitle:forState:), ((self->_glassMode != 0) ? DYVal(@"液态底" ) : DYVal(@"纯色底")), 0);
    r67 = DYMsg(self->_glassToggleBtn, @selector(addTarget:action:forControlEvents:), self, @selector(toggleGlassTapped), 64);
    r68 = DYMsg(self->_topBar, @selector(addSubview:), self->_glassToggleBtn);
    if (self->_showAddButton != 1) goto label_0x11fecc;
    r69 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_addBtn = r69;
    r70 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r71 = DYMsg(self->_addBtn, @selector(setBackgroundColor:), r70);
    r72 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r73 = DYMsg(self->_addBtn, @selector(setTitleColor:forState:), r72, 0);
    r74 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r72, 0);
    r75 = DYMsg(self->_addBtn, @selector(titleLabel));
    r76 = DYMsg(r75, @selector(setFont:), r74);
    r77 = DYMsg(self->_addBtn, @selector(setTitle:forState:), @"＋ 添加这张卡片到消息页", 0);
    r78 = DYMsg(self->_addBtn, @selector(layer));
    r79 = DYMsg(r78, @selector(setCornerRadius:), 22);
    r80 = DYMsg(self->_addBtn, @selector(layer));
    r81 = DYMsg(r80, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r82 = DYMsg(self->_addBtn, @selector(addTarget:action:forControlEvents:), self, @selector(addTapped), 64);
    r83 = DYMsg(self, @selector(view));
    r84 = DYMsg(r83, @selector(addSubview:), self->_addBtn);
    return;
    goto label_0x11fef8;
    goto label_0x11fef8;

label_0x11fef8: ;
    r85 = __Unwind_Resume(v0);

label_0x11fc84: ;
label_0x11fecc: ;
    return;
}

// [0x11ff08..0x11ff4c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSExternalCardPreviewVC")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self->_slotView, @selector(setSlotVisibleOnScreen:), 1);
    r3 = DYMsg(self->_slotView, @selector(pushLatestDataFromBus));
    return;
}

// [0x11ff4c..0x11ff8c]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSExternalCardPreviewVC")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self->_slotView, @selector(setSlotVisibleOnScreen:), 0);
    return;
}

// [0x11ff8c..0x11ffd0]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_slotView, @selector(teardown));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSExternalCardPreviewVC")), @selector(dealloc));
    return;
}

// [0x11ffd0..0x12017c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    double d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSExternalCardPreviewVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(safeAreaInsets));
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(safeAreaInsets));
    r12 = DYMsg(self->_topBar, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r13 = DYMsg(self->_closeBtn, @selector(setFrame:), CGRectMake(16, (d12 + 8), 36, d3));
    r14 = DYMsg(self->_glassToggleBtn, @selector(setFrame:), CGRectMake(((d8 + -16) + -64), (d12 + 11), 64, 30));
    r15 = DYMsg(self->_titleLbl, @selector(setFrame:), CGRectMake(60, (d12 + 10), (d8 + -148), 32));
    r16 = DYMsg(self->_scrollView, @selector(setFrame:), CGRectMake(0.0, 100, (d8 + -148), 32));
    r17 = DYMsg(self->_slotView, @selector(setFrame:), CGRectMake(14, 18, (d8 + -28), self->_slotHeight));
    r18 = DYMsg(self->_scrollView, @selector(setContentSize:), v2);
    if (!self->_addBtn) goto label_0x120174;
    r19 = DYMsg(self->_addBtn, @selector(setFrame:), CGRectMake(20, ((d9 - d10) + -56), (d8 + -40), 44));

label_0x120174: ;
    return;
}

// [0x12017c..0x1201e0]
- (void)toggleGlassTapped {
    DYVal r1;
    DYVal w9;
    self->_glassMode = w9;
    r1 = DYMsg(self->_glassToggleBtn, @selector(setTitle:forState:), ((self->_glassMode != 0) ? DYVal(@"纯色底" ) : DYVal(@"液态底")), 0);
    DYMsg(self->_slotView, @selector(applyGlassMode:), self->_glassMode);
    return;
}

// [0x1201e0..0x120228]
- (void)addTapped {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onAddToFeed));
    if (!r1) goto label_0x12021c;
    r2 = DYMsg(self, @selector(onAddToFeed));
    (r2[0x10])(r2, _cmd);
    return;
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x12021c: ;
    return;
}

// [0x120228..0x12022c]
- (void)closeTapped {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x12022c..0x120238]
- (id)cardTemplate {
    return self->_cardTemplate;
}

// [0x120238..0x120264]
- (void)setCardTemplate:(id)cardTemplate {
    self->_cardTemplate = cardTemplate;
    return;
}

// [0x120264..0x120270]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x120270..0x12027c]
- (void)setGlassMode:(BOOL)glassMode {
    self->_glassMode = glassMode;
    return;
}

// [0x12027c..0x120288]
- (BOOL)showAddButton {
    return self->_showAddButton;
}

// [0x120288..0x120294]
- (void)setShowAddButton:(BOOL)showAddButton {
    self->_showAddButton = showAddButton;
    return;
}

// [0x120294..0x1202a0]
- (id /* block */)onAddToFeed {
    return self->_onAddToFeed;
}

// [0x1202a0..0x1202ac]
- (void)setOnAddToFeed:(id /* block */)onAddToFeed {
    self->_onAddToFeed = onAddToFeed;
    return;
}

// [0x1202ac..0x1202b8]
- (id)topBar {
    return self->_topBar;
}

// [0x1202b8..0x1202e4]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x1202e4..0x1202f0]
- (id)closeBtn {
    return self->_closeBtn;
}

// [0x1202f0..0x12031c]
- (void)setCloseBtn:(id)closeBtn {
    self->_closeBtn = closeBtn;
    return;
}

// [0x12031c..0x120328]
- (id)glassToggleBtn {
    return self->_glassToggleBtn;
}

// [0x120328..0x120354]
- (void)setGlassToggleBtn:(id)glassToggleBtn {
    self->_glassToggleBtn = glassToggleBtn;
    return;
}

// [0x120354..0x120360]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x120360..0x12038c]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x12038c..0x120398]
- (id)bgView {
    return self->_bgView;
}

// [0x120398..0x1203c4]
- (void)setBgView:(id)bgView {
    self->_bgView = bgView;
    return;
}

// [0x1203c4..0x1203d0]
- (id)scrollView {
    return self->_scrollView;
}

// [0x1203d0..0x1203fc]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x1203fc..0x120408]
- (id)slotView {
    return self->_slotView;
}

// [0x120408..0x120434]
- (void)setSlotView:(id)slotView {
    self->_slotView = slotView;
    return;
}

// [0x120434..0x120440]
- (id)addBtn {
    return self->_addBtn;
}

// [0x120440..0x12046c]
- (void)setAddBtn:(id)addBtn {
    self->_addBtn = addBtn;
    return;
}

// [0x12046c..0x120478]
- (double)slotHeight {
    return self->_slotHeight;
}

// [0x120478..0x120484]
- (void)setSlotHeight:(double)slotHeight {
    self->_slotHeight = slotHeight;
    return;
}


@end
