// ============================================================================
//  TKKSCardStudioFullPreviewVC.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardStudioFullPreviewVC : UIViewController
//  Layout    : Binary Class @ 0x8818a8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 11 methods, 1 helper/hook funcs
//  Class Refs: DAITheme, TKKSMessageOverlayView, UIButton, UIColor, UIFont
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x11f7ec..0x11f88c]
DYVal hook_or_fn_0x11f7ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x11f880;
    r1 = [(id)arg0 setDelegate:0];
    r2 = [(id)arg0 store];
    r3 = [(id)r2 loadCachedSnapshotIfEmpty];
    r4 = [(id)arg0 store];
    r5 = [(id)r4 allItems];
    r6 = [(id)r5 count];
    if (r6) goto label_0x11f874;
    r7 = [(id)arg0 store];
    r8 = [(id)r7 loadDemoPreviewDataIfEmpty];

label_0x11f874: ;
    r9 = [(id)arg0 applyConfigChanges];
    r10 = [(id)arg0 reloadAllData];

label_0x11f880: ;
    return arg0;
}

#pragma mark - @implementation TKKSCardStudioFullPreviewVC

@implementation TKKSCardStudioFullPreviewVC

// [0x11f37c..0x11f5b0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [[TKKSMessageOverlayView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_overlayView = r7;
    r8 = [self->_overlayView setAutoresizingMask:18];
    r9 = [self view];
    r10 = [(id)r9 addSubview:self->_overlayView];
    r11 = hook_or_fn_0x11f7ec(self->_overlayView, @selector(viewDidLoad), self->_overlayView);
    r12 = [UIButton buttonWithType:0];
    self->_closePill = r12;
    r13 = [self->_closePill setTitle:@"返回卡片工坊" forState:0];
    r14 = [DAITheme monoAccentFg];
    r15 = [self->_closePill setTitleColor:r14 forState:0];
    r16 = [DAITheme monoAccentBg];
    r17 = [self->_closePill setBackgroundColor:r16];
    r18 = [UIFont systemFontOfSize:r16 weight:0];
    r19 = [self->_closePill titleLabel];
    r20 = [(id)r19 setFont:r18];
    r21 = [self->_closePill layer];
    r22 = [(id)r21 setCornerRadius:21];
    r23 = [self->_closePill layer];
    r24 = [(id)r23 setCornerCurve:(*kCACornerCurveContinuous)];
    r25 = [UIColor blackColor];
    r26 = [(id)r25 CGColor];
    r27 = [self->_closePill layer];
    r28 = [(id)r27 setShadowColor:r26];
    r29 = [self->_closePill layer];
    r30 = [(id)r29 setShadowOpacity:r26];
    r31 = [self->_closePill layer];
    r32 = [(id)r31 setShadowRadius:r26];
    r33 = [self->_closePill layer];
    r34 = [(id)r33 setShadowOffset:r26];
    r35 = [self->_closePill addTarget:self action:@selector(handleClose) forControlEvents:64];
    r36 = [self view];
    r37 = [(id)r36 addSubview:self->_closePill];
    return;
}

// [0x11f5b0..0x11f5ec]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self->_overlayView setOverlayVisibleOnScreen:1];
    return;
}

// [0x11f5ec..0x11f628]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self->_overlayView setOverlayVisibleOnScreen:0];
    return;
}

// [0x11f628..0x11f670]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_overlayView setOverlayVisibleOnScreen:0];
    r2 = [super dealloc];
    return;
}

// [0x11f670..0x11f750]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = [self->_overlayView setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, @selector(viewDidLayoutSubviews));
    r8 = [self view];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, @selector(viewDidLayoutSubviews));
    r11 = [self view];
    r12 = [(id)r11 safeAreaInsets];
    r13 = [self->_closePill setFrame:CGRectMake(((d8 + -148) * 0.5), (((d9 - d10) + -42) + -18), 148, 42)];
    return;
}

// [0x11f750..0x11f754]
- (void)handleClose {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x11f754..0x11f760]
- (id)overlayView {
    return self->_overlayView;
}

// [0x11f760..0x11f78c]
- (void)setOverlayView:(id)overlayView {
    self->_overlayView = overlayView;
    return;
}

// [0x11f78c..0x11f798]
- (id)closePill {
    return self->_closePill;
}

// [0x11f798..0x11f7c4]
- (void)setClosePill:(id)closePill {
    self->_closePill = closePill;
    return;
}

// [0x11f7c4..0x11f7ec]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
