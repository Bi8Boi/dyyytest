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
    r1 = [(id)*(arg0 + 0x20) setSlotHeight:arg2];
    r2 = [(id)*(arg0 + 0x20) view];
    r3 = [(id)r2 setNeedsLayout];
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self->_cardTemplate defaultHeight];
    if (d0 <= 0.0) goto label_0x11f908;
    r6 = [self->_cardTemplate defaultHeight];
    goto label_0x11f910;

label_0x11f908: ;

label_0x11f910: ;
    self->_slotHeight = d0;
    r7 = [self view];
    r8 = [(id)r7 bounds];
    r9 = [[TKKSBackgroundView alloc] initWithFrame:CGRectMake(d0, 140, d2, d3)];
    self->_bgView = r9;
    r10 = [self->_bgView setWallpaperScope:1];
    r11 = [self->_bgView setAutoresizingMask:18];
    r12 = [self view];
    r13 = [(id)r12 addSubview:self->_bgView];
    r14 = [[UIScrollView alloc] initWithFrame:CGRectMake(d0, 140, d2, d3)];
    self->_scrollView = r14;
    r15 = [self->_scrollView setAlwaysBounceVertical:1];
    r16 = [self->_scrollView setShowsVerticalScrollIndicator:0];
    r17 = [self view];
    r18 = [(id)r17 addSubview:self->_scrollView];
    r19 = [self->_cardTemplate cardId];
    r20 = DY_SDK_CALL(arc4random_uniform, 0x1869f, self->_scrollView);
    r21 = [NSString stringWithFormat:@"__ext_preview_%@_%u__"];
    r22 = [self->_cardTemplate cardId];
    r23 = [[TKKSCardWebSlotView alloc] initWithInstanceId:r21 cardId:r22 isPrimaryInstance:0 initialHeight:self->_glassMode glassMode:v6];
    self->_slotView = r23;
    *&local_0x48 = /* weak */ self;
    r24 = [self->_slotView setOnPreferredHeightChanged:&local_0x20];
    r25 = [self->_scrollView addSubview:self->_slotView];
    r26 = [[UIView alloc] initWithFrame:CGRectMake(1.60807e-314, 140, d2, d3)];
    self->_topBar = r26;
    r27 = [DAITheme canvasBg];
    r28 = [(id)r27 colorWithAlphaComponent:self->_slotView];
    r29 = [self->_topBar setBackgroundColor:r28];
    r30 = [self view];
    r31 = [(id)r30 addSubview:self->_topBar];
    r32 = [UIButton buttonWithType:1];
    self->_closeBtn = r32;
    r33 = [DAITheme cardBg];
    r34 = [self->_closeBtn setBackgroundColor:r33];
    r35 = [self->_closeBtn layer];
    r36 = [(id)r35 setCornerRadius:18];
    r37 = [DAITheme primaryText];
    r38 = [self->_closeBtn setTintColor:r37];
    r39 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:r22];
    r40 = [UIImage systemImageNamed:@"xmark" withConfiguration:r39];
    r41 = [self->_closeBtn setImage:r40 forState:0];
    r42 = [self->_closeBtn addTarget:self action:@selector(closeTapped) forControlEvents:64];
    r43 = [self->_topBar addSubview:self->_closeBtn];
    r44 = [[UILabel alloc] initWithFrame:CGRectMake(14, 140, d2, d3)];
    self->_titleLbl = r44;
    r45 = [self->_cardTemplate name];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x11fc68;
    r47 = [self->_cardTemplate name];
    r48 = [NSString stringWithFormat:@"预览 · %@"];
    goto label_0x11fc70;

label_0x11fc68: ;

label_0x11fc70: ;
    r49 = [self->_titleLbl setText:@"外置卡片预览"];
    if (!r46) goto label_0x11fc84;
    r50 = [UIFont systemFontOfSize:@"外置卡片预览" weight:v3];
    r51 = [self->_titleLbl setFont:r50];
    r52 = [DAITheme primaryText];
    r53 = [self->_titleLbl setTextColor:r52];
    r54 = [self->_titleLbl setTextAlignment:1];
    r55 = [self->_topBar addSubview:self->_titleLbl];
    r56 = [UIButton buttonWithType:1];
    self->_glassToggleBtn = r56;
    r57 = [DAITheme monoSoftBg];
    r58 = [self->_glassToggleBtn setBackgroundColor:r57];
    r59 = [self->_glassToggleBtn layer];
    r60 = [(id)r59 setCornerRadius:15];
    r61 = [UIFont systemFontOfSize:r57 weight:v3];
    r62 = [self->_glassToggleBtn titleLabel];
    r63 = [(id)r62 setFont:r61];
    r64 = [DAITheme primaryText];
    r65 = [self->_glassToggleBtn setTitleColor:r64 forState:0];
    r66 = [self->_glassToggleBtn setTitle:((self->_glassMode != 0) ? @"液态底" : @"纯色底") forState:0];
    r67 = [self->_glassToggleBtn addTarget:self action:@selector(toggleGlassTapped) forControlEvents:64];
    r68 = [self->_topBar addSubview:self->_glassToggleBtn];
    if (self->_showAddButton != 1) goto label_0x11fecc;
    r69 = [UIButton buttonWithType:0];
    self->_addBtn = r69;
    r70 = [DAITheme monoAccentBg];
    r71 = [self->_addBtn setBackgroundColor:r70];
    r72 = [DAITheme monoAccentFg];
    r73 = [self->_addBtn setTitleColor:r72 forState:0];
    r74 = [UIFont systemFontOfSize:r72 weight:0];
    r75 = [self->_addBtn titleLabel];
    r76 = [(id)r75 setFont:r74];
    r77 = [self->_addBtn setTitle:@"＋ 添加这张卡片到消息页" forState:0];
    r78 = [self->_addBtn layer];
    r79 = [(id)r78 setCornerRadius:22];
    r80 = [self->_addBtn layer];
    r81 = [(id)r80 setCornerCurve:(*kCACornerCurveContinuous)];
    r82 = [self->_addBtn addTarget:self action:@selector(addTapped) forControlEvents:64];
    r83 = [self view];
    r84 = [(id)r83 addSubview:self->_addBtn];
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
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self->_slotView setSlotVisibleOnScreen:1];
    r3 = [self->_slotView pushLatestDataFromBus];
    return;
}

// [0x11ff4c..0x11ff8c]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self->_slotView setSlotVisibleOnScreen:0];
    return;
}

// [0x11ff8c..0x11ffd0]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_slotView teardown];
    r2 = [super dealloc];
    return;
}

// [0x11ffd0..0x12017c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    double d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = [self view];
    r9 = [(id)r8 safeAreaInsets];
    r10 = [self view];
    r11 = [(id)r10 safeAreaInsets];
    r12 = [self->_topBar setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r13 = [self->_closeBtn setFrame:CGRectMake(16, (d12 + 8), 36, d3)];
    r14 = [self->_glassToggleBtn setFrame:CGRectMake(((d8 + -16) + -64), (d12 + 11), 64, 30)];
    r15 = [self->_titleLbl setFrame:CGRectMake(60, (d12 + 10), (d8 + -148), 32)];
    r16 = [self->_scrollView setFrame:CGRectMake(0.0, 100, (d8 + -148), 32)];
    r17 = [self->_slotView setFrame:CGRectMake(14, 18, (d8 + -28), self->_slotHeight)];
    r18 = [self->_scrollView setContentSize:v2];
    if (!self->_addBtn) goto label_0x120174;
    r19 = [self->_addBtn setFrame:CGRectMake(20, ((d9 - d10) + -56), (d8 + -40), 44)];

label_0x120174: ;
    return;
}

// [0x12017c..0x1201e0]
- (void)toggleGlassTapped {
    DYVal r1;
    DYVal w9;
    self->_glassMode = w9;
    r1 = [self->_glassToggleBtn setTitle:((self->_glassMode != 0) ? @"纯色底" : @"液态底") forState:0];
    [self->_slotView applyGlassMode:self->_glassMode];
    return;
}

// [0x1201e0..0x120228]
- (void)addTapped {
    DYVal r1, r2;
    r1 = [self onAddToFeed];
    if (!r1) goto label_0x12021c;
    r2 = [self onAddToFeed];
    (r2[0x10])(r2, _cmd);
    return;
    [self dismissViewControllerAnimated:1 completion:0];
    return;

label_0x12021c: ;
    return;
}

// [0x120228..0x12022c]
- (void)closeTapped {
    [self dismissViewControllerAnimated:1 completion:0];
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

// [0x120484..0x1204d0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
