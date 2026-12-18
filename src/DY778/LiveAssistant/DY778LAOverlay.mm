// ============================================================================
//  DY778LAOverlay.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAOverlay : UIViewController <UINavigationControllerDelegate>
//  Layout    : Binary Class @ 0x8853e0 | Instance Size: 72 bytes
//  Members   : 10 ivars, 14 properties, 38 methods, 0 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LAJumpPrompt, DY778LAPage, DY778LAPanelCanvas, NSDictionary, NSNotificationCenter, NSNumber, NSThread (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAOverlay

@implementation DY778LAOverlay

// [0x2c07a4..0x2c083c]
- (id)initWithPage:(id)page {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [super init];
    if (!r1) goto label_0x2c082c;
    r2 = [[UINavigationController alloc] initWithRootViewController:page];
    r1->_pages = r2;
    r3 = [r1->_pages setNavigationBarHidden:1];
    r4 = [r1->_pages setDelegate:r1];
    r5 = [(id)r1 setModalPresentationStyle:5];
    r6 = [(id)r1 setModalTransitionStyle:2];
    r7 = hook_or_fn_0x192208(r6, @selector(init), 2);
    r8 = [(id)r1 setOverrideUserInterfaceStyle:r7];
    return r1;

label_0x2c082c: ;
    return (id)DYVal();
}

// [0x2c083c..0x2c08b4]
- (void)navigationController:(id)navigationController willShowViewController:(id)willShowViewController animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [DY778LAPage class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, willShowViewController, r1, navigationController, willShowViewController);
    r3 = [navigationController setNavigationBarHidden:navigationController animated:animated];
    r4 = [DAITheme monoAccentBg];
    r5 = [navigationController navigationBar];
    r6 = [(id)r5 setTintColor:r4];
    return;
}

// [0x2c08b4..0x2c0a1c]
- (BOOL)showFromController:(id)showFromController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = showFromController.viewIfLoaded;
    r2 = [(id)r1 window];
    if (!r2) goto label_0x2c0908;
    r3 = [self assistantWindow];
    if (!r3) goto label_0x2c0910;

label_0x2c0908: ;
    goto label_0x2c0a0c;

label_0x2c0910: ;
    r4 = [(id)r2 windowScene];
    if (!r4) goto label_0x2c0954;
    r5 = [(id)r2 windowScene];
    r6 = [[UIWindow alloc] initWithWindowScene:r5];
    goto label_0x2c0960;

label_0x2c0954: ;
    r7 = [(id)v0 bounds];
    r8 = [(id)r6 initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r9 = [(id)r2 bounds];
    r10 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
    r11 = [(id)r2 windowLevel];
    r12 = [(id)r8 setWindowLevel:v2];
    r13 = [UIColor clearColor];
    r14 = [(id)r8 setBackgroundColor:r13];
    r15 = [0 setAssistantWindow:r8];
    r16 = [(id)r8 setRootViewController:0];
    r17 = [(id)r8 setHidden:0];
    r18 = [0 view];
    r19 = [(id)r18 setNeedsLayout];
    r20 = [0 view];
    r21 = [(id)r20 layoutIfNeeded];
    r22 = [0 view];
    r23 = [(id)r22 window];
    return (r23 == r8);

label_0x2c0960: ;
label_0x2c0a0c: ;
    return (BOOL)DYVal();
}

// [0x2c0a1c..0x2c0c44] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x30, local_0x8;
    DYVal v29;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 setAccessibilityViewIsModal:1];
    r7 = [self pages];
    r8 = [self addChildViewController:r7];
    r9 = [self pages];
    r10 = [(id)r9 view];
    r11 = [[DY778LAPanelCanvas alloc] initWithContent:r10];
    r12 = [self setCanvas:r11];
    r13 = [self canvas];
    r14 = [self view];
    r15 = hook_or_fn_0x2c021c(r13, r14, r11);
    r16 = [self pages];
    r17 = [(id)r16 didMoveToParentViewController:self];
    *(v29 - 0x48) = /* weak */ self;
    r18 = [self canvas];
    r19 = [(id)r18 setOutsideAction:&local_0x30];
    r20 = [self canvas];
    r21 = [(id)r20 setPositionChanged:&local_0x8];
    r22 = NSNotificationCenter.defaultCenter;
    r23 = [(id)r22 addObserver:self selector:@selector(panelPreferencesChanged:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r24 = [self panelPreferencesChanged:0];
    return;
    goto label_0x2c0c34;
    goto label_0x2c0c38;
    r25 = __Unwind_Resume((v29 - 0x48), (v29 - 0x48), 0, @selector(panelPreferencesChanged:));

label_0x2c0c34: ;
label_0x2c0c38: ;
    return;
}

// [0x2c0c44..0x2c0c94]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x2c0c94..0x2c0df0]
- (void)panelPreferencesChanged:(id)panelPreferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30;
    r1 = [panelPreferencesChanged userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:@"key"];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2c0cec;
    r4 = [(id)r2 isEqual:@"liveAnalysis.appearance"];
    if (!r4) goto label_0x2c0de0;

label_0x2c0cec: ;
    r5 = [NSThread isMainThread];
    if (!(r5 & 1)) goto label_0x2c0d8c;
    r6 = [self closing];
    if ((r6 & 1)) goto label_0x2c0de0;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 objectForKey:@"liveAnalysis.appearance"];
    r9 = hook_or_fn_0x27c904(&local_0x0, r8, @"liveAnalysis.appearance");
    r10 = [self canvas];
    r11 = [(id)r10 setStyle:&local_0x0];
    r12 = [self setPanelPositionKey:0];
    r13 = [self view];
    r14 = [(id)r13 setNeedsLayout];
    goto label_0x2c0de0;

label_0x2c0d8c: ;
    *&local_0x0 = /* weak */ r13;
    r15 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);
    return;

label_0x2c0de0: ;
    return;
}

// [0x2c0df0..0x2c0f90]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, tmp6;
    DYVal v2;
    double d3 = 0.0, d8 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = [self view];
    r5 = [(id)r4 bounds];
    tmp6 = ((d8 > d3) ? @"liveAnalysis.panelPosition.landscape" : @"liveAnalysis.panelPosition.portrait");
    r7 = [self panelPositionKey];
    r8 = [(id)r7 isEqual:tmp6];
    if ((r8 & 1)) goto label_0x2c0f84;
    r9 = [self setPanelPositionKey:tmp6];
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [(id)r10 objectForKey:tmp6];
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, tmp6);
    if (!(r13 & 1)) goto label_0x2c0f64;
    r14 = [(id)r11 objectForKeyedSubscript:@"x"];
    r15 = [NSNumber class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"x");
    if (!(r16 & 1)) goto label_0x2c0f14;
    r17 = [(id)r11 objectForKeyedSubscript:@"x"];
    r18 = [(id)r17 doubleValue];

label_0x2c0f14: ;
    r19 = [(id)r11 objectForKeyedSubscript:@"y"];
    r20 = [NSNumber class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20, @"y");
    if (!(r21 & 1)) goto label_0x2c0f64;
    r22 = [(id)r11 objectForKeyedSubscript:@"y"];
    r23 = [(id)r22 doubleValue];

label_0x2c0f64: ;
    r24 = [self canvas];
    r25 = [(id)r24 setNormalizedPosition:v2];
    return;

label_0x2c0f84: ;
    return;
}

// [0x2c0f90..0x2c0fb0]
- (void)exitCard {
    DYVal r1;
    DYVal v2;
    r1 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, self);
    [self closeAnimated:v2];
    return;
}

// [0x2c0fb0..0x2c10d0]
- (BOOL)accessibilityPerformEscape {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v2;
    r1 = [self view];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 lastObject];
    r4 = [DY778LAJumpPrompt class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x2c1064;
    r6 = [self view];
    r7 = [(id)r6 subviews];
    r8 = [(id)r7 lastObject];
    r9 = [(id)r8 accessibilityPerformEscape];
    goto label_0x2c10c8;

label_0x2c1064: ;
    r10 = [(id)r6 pages];
    r11 = [(id)r10 viewControllers];
    r12 = [(id)r11 count];
    if (r12 < 2) goto label_0x2c10c0;
    r13 = [(id)r6 pages];
    r14 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r13);
    r15 = [(id)r13 popViewControllerAnimated:v2];
    goto label_0x2c10c4;

label_0x2c10c0: ;
    r16 = [(id)v0 exitCard];

label_0x2c10c4: ;

label_0x2c10c8: ;
    return v0;
}

// [0x2c10d0..0x2c112c]
- (void)endWork {
    DYVal r1, r2, r3, r4;
    r1 = [self closing];
    if ((r1 & 1)) goto label_0x2c1124;
    r2 = [self setClosing:1];
    r3 = [self willClose];
    if (!r3) goto label_0x2c1124;
    r4 = [self willClose];
    (r4[0x10])(r4, _cmd, 1);
    return;
    return;

label_0x2c1124: ;
    return;
}

// [0x2c112c..0x2c1134]
- (void)closeAnimated:(BOOL)closeAnimated {
    [self closeAnimated:closeAnimated completion:0];
    return;
}

// [0x2c1134..0x2c11b0]
- (void)finishClose {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self notified];
    if ((r1 & 1)) goto label_0x2c1184;
    r2 = [self setNotified:1];
    r3 = [self didClose];
    if (!r3) goto label_0x2c1184;
    r4 = [self didClose];
    (r4[0x10])(r4, _cmd, 1);
    return;

label_0x2c1184: ;
    r5 = [self closeCompletion];
    r6 = [self setCloseCompletion:0];
    if (!r5) goto label_0x2c11a4;
    (r5[0x10])(r5, 0);
    return;

label_0x2c11a4: ;
    return;
}

// [0x2c11b0..0x2c12e0]
- (void)performClose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = [self dismissalRequested];
    if (!r1) goto label_0x2c12b4;
    r2 = [self assistantWindow];
    if (!r2) goto label_0x2c1234;
    r3 = [self assistantWindow];
    r4 = [self beginAppearanceTransition:0 animated:0];
    r5 = [(id)r3 setHidden:1];
    r6 = [(id)r3 setRootViewController:0];
    r7 = [self setAssistantWindow:0];
    r8 = [self endAppearanceTransition];
    r9 = [self finishClose];
    return;

label_0x2c1234: ;
    r10 = [(id)v0 isBeingPresented];
    if ((r10 & 1)) goto label_0x2c12b4;
    r11 = [self presentingViewController];
    if (!r11) goto label_0x2c1258;
    goto label_0x2c1284;

label_0x2c1258: ;
    r12 = [self viewIfLoaded];
    r13 = [(id)r12 window];
    if (!r13) goto label_0x2c12bc;
    *&local_0x28 = /* weak */ self;
    r14 = [self dismissViewControllerAnimated:0 completion:&local_0x0];

label_0x2c12b4: ;
    return;

label_0x2c12bc: ;
    [self finishClose];
    return;
    r15 = __Unwind_Resume(self);

label_0x2c1284: ;
    return;
}

// [0x2c12e0..0x2c1368]
- (void)closeAnimated:(BOOL)closeAnimated completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self notified];
    if (!r1) goto label_0x2c130c;
    if (!completion) goto label_0x2c135c;
    (completion[0x10])(completion, _cmd, closeAnimated, completion);
    return;
    goto label_0x2c135c;

label_0x2c130c: ;
    if (!completion) goto label_0x2c1338;
    r2 = [self closeCompletion];
    if (r2) goto label_0x2c1338;
    r3 = completion.copy;
    r4 = [self setCloseCompletion:r3];

label_0x2c1338: ;
    r5 = [self endWork];
    r6 = [self dismissalRequested];
    if ((r6 & 1)) goto label_0x2c135c;
    r7 = [self setDismissalRequested:1];
    r8 = [self performClose];

label_0x2c135c: ;
    return;
}

// [0x2c1368..0x2c13a4]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self dismissalRequested];
    if (!r2) goto label_0x2c139c;
    r3 = [self performClose];

label_0x2c139c: ;
    return;
}

// [0x2c13a4..0x2c13dc]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self isBeingDismissed];
    if (!r2) goto label_0x2c13d4;
    r3 = [self endWork];

label_0x2c13d4: ;
    return;
}

// [0x2c13dc..0x2c142c]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self closing];
    if (!r2) goto label_0x2c1424;
    r3 = [self presentingViewController];
    if (r3) goto label_0x2c1424;
    r4 = [self finishClose];

label_0x2c1424: ;
    return;
}

// [0x2c142c..0x2c1438]
- (id /* block */)willClose {
    return self->_willClose;
}

// [0x2c1438..0x2c1444]
- (void)setWillClose:(id /* block */)willClose {
    self->_willClose = willClose;
    return;
}

// [0x2c1444..0x2c1450]
- (id /* block */)didClose {
    return self->_didClose;
}

// [0x2c1450..0x2c145c]
- (void)setDidClose:(id /* block */)didClose {
    self->_didClose = didClose;
    return;
}

// [0x2c145c..0x2c1468]
- (id)pages {
    return self->_pages;
}

// [0x2c1468..0x2c1494]
- (void)setPages:(id)pages {
    self->_pages = pages;
    return;
}

// [0x2c1494..0x2c14a0]
- (id)assistantWindow {
    return self->_assistantWindow;
}

// [0x2c14a0..0x2c14cc]
- (void)setAssistantWindow:(id)assistantWindow {
    self->_assistantWindow = assistantWindow;
    return;
}

// [0x2c14cc..0x2c14d8]
- (id)canvas {
    return self->_canvas;
}

// [0x2c14d8..0x2c1504]
- (void)setCanvas:(id)canvas {
    self->_canvas = canvas;
    return;
}

// [0x2c1504..0x2c1510]
- (id)panelPositionKey {
    return self->_panelPositionKey;
}

// [0x2c1510..0x2c151c]
- (void)setPanelPositionKey:(id)panelPositionKey {
    self->_panelPositionKey = panelPositionKey;
    return;
}

// [0x2c151c..0x2c1528]
- (BOOL)closing {
    return self->_closing;
}

// [0x2c1528..0x2c1534]
- (void)setClosing:(BOOL)closing {
    self->_closing = closing;
    return;
}

// [0x2c1534..0x2c1540]
- (BOOL)notified {
    return self->_notified;
}

// [0x2c1540..0x2c154c]
- (void)setNotified:(BOOL)notified {
    self->_notified = notified;
    return;
}

// [0x2c154c..0x2c1558]
- (BOOL)dismissalRequested {
    return self->_dismissalRequested;
}

// [0x2c1558..0x2c1564]
- (void)setDismissalRequested:(BOOL)dismissalRequested {
    self->_dismissalRequested = dismissalRequested;
    return;
}

// [0x2c1564..0x2c1570]
- (id /* block */)closeCompletion {
    return self->_closeCompletion;
}

// [0x2c1570..0x2c157c]
- (void)setCloseCompletion:(id /* block */)closeCompletion {
    self->_closeCompletion = closeCompletion;
    return;
}

// [0x2c157c..0x2c15b8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
