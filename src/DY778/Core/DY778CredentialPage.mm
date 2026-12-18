// ============================================================================
//  DY778CredentialPage.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778CredentialPage : UIViewController <WKNavigationDelegate, WKHTTPCookieStoreObserver>
//  Layout    : Binary Class @ 0x885b38 | Instance Size: 104 bytes
//  Members   : 17 ivars, 21 properties, 53 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, DY778CredentialCard, NSArray, NSLayoutConstraint, NSNotificationCenter, NSURLRequest, UIApplication, UIBarButtonItem (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x21563c..0x21566c]
DYVal hook_or_fn_0x21563c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20]->_card setTransform:&local_0x0];
    return r2;
}

// [0x2168bc..0x216a04]
DYVal hook_or_fn_0x2168bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x2169f0;
    r1 = [(id)*(arg0 + 0x20) epoch];
    if (r1 != arg0[0x28]) goto label_0x2169f0;
    r2 = [(id)*(arg0 + 0x20) saving];
    if (!r2) goto label_0x2169f0;
    r3 = [(id)*(arg0 + 0x20) isCurrent];
    if (!r3) goto label_0x2169f0;
    r4 = [(id)*(arg0 + 0x20) setSaving:0];
    r5 = [(id)*(arg0 + 0x20) candidateID];
    r6 = [(id)arg1 objectForKeyedSubscript:@"identity"];
    r7 = [(id)r5 isEqual:r6];
    if (!(r7 & 1)) goto label_0x21697c;
    r8 = [(id)*(arg0 + 0x20) storeCandidate:arg1];
    if (!(r8 & 1)) goto label_0x2169b4;
    r9 = [(id)*(arg0 + 0x20) savedMessage];
    r10 = hook_or_fn_0x192874(r9, arg1, arg1, arg3);
    r11 = [(id)*(arg0 + 0x20) close];
    goto label_0x2169f0;

label_0x21697c: ;
    r12 = [(id)v0 dropCard];
    r13 = [(id)*(arg0 + 0x20) status];
    r14 = [(id)r13 setText:((arg2 == 0) ? @"会话发生变化，正在重新确认。" : arg2)];
    r15 = [(id)*(arg0 + 0x20) inspect];
    goto label_0x2169f0;

label_0x2169b4: ;
    r16 = [(id)*(arg0 + 0x20) card];
    r17 = [(id)r16 saveButton];
    r18 = [(id)r17 setEnabled:1];
    r19 = hook_or_fn_0x192488(@"保存未完成，请检查当前会话后重试", 1);
    return arg1;

label_0x2169f0: ;
    return (DYVal)DYVal();
}

// [0x216a04..0x216bec] // Refs: DY778CredentialCard
DYVal hook_or_fn_0x216a04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x8;
    if (!*(arg0 + 0x20)) goto label_0x216bcc;
    r1 = [(id)*(arg0 + 0x20) epoch];
    if (r1 != arg0[0x28]) goto label_0x216bcc;
    r2 = [(id)*(arg0 + 0x20) isCurrent];
    if (!r2) goto label_0x216bcc;
    r3 = [(id)*(arg0 + 0x20) setReading:0];
    r4 = [(id)*(arg0 + 0x20) dirty];
    r5 = [(id)*(arg0 + 0x20) setDirty:0];
    r6 = [(id)arg1 objectForKeyedSubscript:@"identity"];
    r7 = [(id)*(arg0 + 0x20) dropCard];
    if (!r6) goto label_0x216b64;
    r8 = [(id)arg1 objectForKeyedSubscript:@"identity"];
    r9 = [(id)*(arg0 + 0x20) setCandidateID:r8];
    r10 = [(id)*(arg0 + 0x20) resultTitle];
    r11 = [(id)*(arg0 + 0x20) resultDetail];
    r12 = [[DY778CredentialCard alloc] initWithTitle:r10 detail:r11];
    r13 = [(id)*(arg0 + 0x20) setCard:r12];
    r14 = [(id)*(arg0 + 0x20) card];
    r15 = [(id)r14 setConfirm:&local_0x8];
    r16 = [(id)*(arg0 + 0x20) card];
    r17 = [(id)*(arg0 + 0x20) view];
    r18 = [(id)r16 showIn:r17];
    goto label_0x216bcc;

label_0x216b64: ;
    if (arg2) goto label_0x216b80;
    r19 = [(id)*(arg0 + 0x20) instructions];

label_0x216b80: ;
    r20 = [(id)*(arg0 + 0x20) status];
    r21 = [(id)r20 setText:r19];
    if (arg2) goto label_0x216ba0;

label_0x216ba0: ;
    r22 = [(id)*(arg0 + 0x20) started];
    if (!(r22 & 1)) goto label_0x216bbc;
    if (!r17) goto label_0x216bcc;
    r23 = [(id)*(arg0 + 0x20) inspect];
    goto label_0x216bcc;
    r24 = [(id)*(arg0 + 0x20) setStarted:1];
    r25 = [(id)*(arg0 + 0x20) startWebsite];
    return arg1;
    goto label_0x216be4;
    r26 = __Unwind_Resume(arg1, 1);

label_0x216bbc: ;
label_0x216bcc: ;
label_0x216be4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778CredentialPage

@implementation DY778CredentialPage

// [0x21566c..0x215d60]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal local_0x118, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [super viewDidLoad];
    if (!self) goto label_0x2156b0;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x2156b0: ;
    r3 = [DAITheme canvasBg];
    r4 = [self view];
    r5 = [(id)r4 setBackgroundColor:r3];
    r6 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:13 target:self action:@selector(refreshWebsite)];
    r7 = [self navigationItem];
    r8 = [(id)r7 setRightBarButtonItem:r6];
    r9 = [self navigationItem];
    r10 = [(id)r9 rightBarButtonItem];
    r11 = [(id)r10 setAccessibilityLabel:@"刷新获取网页"];
    r12 = [UILabel new];
    r13 = [self setStatus:r12];
    r14 = [self instructions];
    r15 = [self status];
    r16 = [(id)r15 setText:r14];
    r17 = [self status];
    r18 = [(id)r17 setNumberOfLines:0];
    r19 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleFootnote)];
    r20 = [self status];
    r21 = [(id)r20 setFont:r19];
    r22 = [UIColor secondaryLabelColor];
    r23 = [self status];
    r24 = [(id)r23 setTextColor:r22];
    r25 = [self status];
    r26 = [(id)r25 setAdjustsFontForContentSizeCategory:1];
    r27 = [WKWebViewConfiguration new];
    r28 = [WKWebsiteDataStore nonPersistentDataStore];
    r29 = [(id)r27 setWebsiteDataStore:r28];
    r30 = [[WKWebView alloc] initWithFrame:r27 configuration:self];
    r31 = [self setWeb:r30];
    r32 = [self web];
    r33 = [(id)r32 setNavigationDelegate:self];
    r34 = [self browserUserAgent];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x2158f4;
    r36 = [self browserUserAgent];
    r37 = [self web];
    r38 = [(id)r37 setCustomUserAgent:r36];
    r39 = [self status];
    r40 = [self web];
    r41 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r42) goto label_0x2159ac;

label_0x21595c: ;

label_0x215960: ;
    if ((*v8) == (*CGRectZero)) goto label_0x215970;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x215970: ;
    r44 = [v8[0] setTranslatesAutoresizingMaskIntoConstraints:0];
    r45 = [self view];
    r46 = [(id)r45 addSubview:v8[0]];
    if ((0 + 1) < r42) goto label_0x215960;
    r47 = [(id)r41 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r47) goto label_0x21595c;
    r48 = [self view];
    r49 = [(id)r48 safeAreaLayoutGuide];
    r50 = [self status];
    r51 = [(id)r50 leadingAnchor];
    r52 = [(id)r49 leadingAnchor];
    r53 = [(id)r51 constraintEqualToAnchor:r52 constant:(v29 - 0xe0)];
    r54 = [self status];
    r55 = [(id)r54 trailingAnchor];
    r56 = [(id)r49 trailingAnchor];
    r57 = [(id)r55 constraintEqualToAnchor:r56 constant:(v29 - 0xe0)];
    r58 = [self status];
    r59 = [(id)r58 topAnchor];
    r60 = [(id)r49 topAnchor];
    r61 = [(id)r59 constraintEqualToAnchor:r60 constant:(v29 - 0xe0)];
    r62 = [self web];
    r63 = [(id)r62 topAnchor];
    r64 = [self status];
    r65 = [(id)r64 bottomAnchor];
    r66 = [(id)r63 constraintEqualToAnchor:r65 constant:(v29 - 0xe0)];
    r67 = [self web];
    r68 = [(id)r67 leadingAnchor];
    r69 = [(id)r49 leadingAnchor];
    r70 = [(id)r68 constraintEqualToAnchor:r69];
    r71 = [self web];
    r72 = [(id)r71 trailingAnchor];
    r73 = [(id)r49 trailingAnchor];
    r74 = [(id)r72 constraintEqualToAnchor:r73];
    r75 = [self web];
    r76 = [(id)r75 bottomAnchor];
    r77 = [(id)r49 bottomAnchor];
    r78 = [(id)r76 constraintEqualToAnchor:r77];
    r79 = [NSArray arrayWithObjects:&local_0x118 count:7];
    r80 = [NSLayoutConstraint activateConstraints:r79];
    r81 = [(id)r27 websiteDataStore];
    r82 = [(id)r81 httpCookieStore];
    r83 = [(id)r82 addObserver:self];
    r84 = NSNotificationCenter.defaultCenter;
    r85 = [(id)r84 addObserver:self selector:@selector(pause) name:(*UIApplicationWillResignActiveNotification) object:0];
    r86 = NSNotificationCenter.defaultCenter;
    r87 = [(id)r86 addObserver:self selector:@selector(inspect) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    if ((*stack_chk_guard) != UIApplicationDidBecomeActiveNotification) goto label_0x215d5c;
    return;

label_0x215d5c: ;

label_0x2158f4: ;
label_0x2159ac: ;
    return;
}

// [0x215d60..0x215e6c]
- (BOOL)isCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self visible];
    if (!r1) goto label_0x215d8c;
    r2 = [self closed];
    if (!(r2 & 1)) goto label_0x215d94;

label_0x215d8c: ;
    goto label_0x215de0;

label_0x215d94: ;
    r3 = [0 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x215dd4;
    r5 = [0 isBeingDismissed];
    if ((r5 & 1)) goto label_0x215dd4;
    r6 = [0 isMovingFromParentViewController];
    if (!(r6 & 1)) goto label_0x215dec;

label_0x215dd4: ;

label_0x215de0: ;
    return 0;

label_0x215dec: ;
    r7 = [0 navigationController];
    r8 = [(id)r7 isBeingDismissed];
    if (!(r8 & 1)) goto label_0x215e0c;
    goto label_0x215e64;

label_0x215e0c: ;
    r9 = [0 navigationController];
    r10 = [(id)r9 topViewController];
    if (r10 == 0) goto label_0x215e3c;
    goto label_0x215e5c;

label_0x215e3c: ;
    r11 = UIApplication.sharedApplication;
    r12 = [(id)r11 applicationState];
    goto label_0x215dd8;

label_0x215dd8: ;
label_0x215e5c: ;
label_0x215e64: ;
    return (BOOL)DYVal();
}

// [0x215e6c..0x215ec4]
- (void)dropCard {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self card];
    r2 = [(id)r1 setConfirm:0];
    r3 = [self card];
    r4 = [(id)r3 removeFromSuperview];
    r5 = [self setCard:0];
    [self setCandidateID:0];
    return;
}

// [0x215ec4..0x215f08]
- (void)pause {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self epoch];
    r2 = [self setEpoch:(r1 + 1)];
    r3 = [self setReading:0];
    r4 = [self setSaving:0];
    r5 = [self setDirty:0];
    [self dropCard];
    return;
}

// [0x215f08..0x215f48]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self setVisible:1];
    r3 = [self inspect];
    return;
}

// [0x215f48..0x215f84]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self setVisible:0];
    r3 = [self pause];
    return;
}

// [0x215f84..0x216028]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self->_web configuration];
    r4 = [(id)r3 websiteDataStore];
    r5 = [(id)r4 httpCookieStore];
    r6 = [(id)r5 removeObserver:self];
    r7 = [self->_web stopLoading];
    r8 = [super dealloc];
    return;
}

// [0x216028..0x216040]
- (void)readCandidate:(id /* block */)readCandidate {
    (readCandidate[0x10])(readCandidate, 0, 0, readCandidate[0x10]);
    return;
}

// [0x216040..0x216044]
- (BOOL)storeCandidate:(id)storeCandidate {
    return 0;
}

// [0x216044..0x2160b4]
- (void)startWebsite {
    DYVal r1, r2, r3, r4;
    r1 = [self web];
    r2 = [self startURL];
    r3 = [NSURLRequest requestWithURL:r2];
    r4 = [(id)r1 loadRequest:r3];
    return;
}

// [0x2160b4..0x216130]
- (void)refreshWebsite {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self isCurrent];
    if (!r1) goto label_0x2160d4;
    r2 = [self saving];
    if (!(r2 & 1)) goto label_0x2160dc;

label_0x2160d4: ;
    return;
    r3 = [self pause];
    r4 = [self instructions];
    r5 = [self status];
    r6 = [(id)r5 setText:r4];
    r7 = [self setStarted:1];
    r8 = [self startWebsite];
    [self inspect];
    return;

label_0x2160dc: ;
    return;
}

// [0x216130..0x2161ec]
- (void)inspect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0, v29;
    r1 = [self isCurrent];
    if (!r1) goto label_0x2161d8;
    r2 = [self saving];
    if ((r2 & 1)) goto label_0x2161d8;
    r3 = [self card];
    if (r3) goto label_0x2161d8;
    r4 = [self reading];
    if (!r4) goto label_0x21618c;
    [self setDirty:1];
    return;
    r5 = [self setReading:1];
    r6 = [self epoch];
    *(v29 - 0x28) = /* weak */ self;
    r7 = [self readCandidate:&local_0x8];

label_0x2161d8: ;
    return;
    r8 = __Unwind_Resume(v0);

label_0x21618c: ;
    return;
}

// [0x2161ec..0x2162d0]
- (void)save {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v0, v29;
    r1 = [self isCurrent];
    if (!r1) goto label_0x2162bc;
    r2 = [self saving];
    if ((r2 & 1)) goto label_0x2162bc;
    r3 = [self candidateID];
    if (!r3) goto label_0x2162bc;
    r4 = [self setSaving:1];
    r5 = [self card];
    r6 = [(id)r5 saveButton];
    r7 = [(id)r6 setEnabled:0];
    r8 = [self setReading:0];
    r9 = [self setDirty:0];
    r10 = [self epoch];
    r11 = [self setEpoch:(r10 + 1)];
    *(v29 - 0x28) = /* weak */ self;
    r12 = [self readCandidate:&local_0x8];

label_0x2162bc: ;
    return;
    r13 = __Unwind_Resume(v0);
    return;
}

// [0x2162d0..0x216410]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self closed];
    if (!(r1 & 1)) goto label_0x2162f8;
    return;
    r2 = [self setClosed:1];
    r3 = [self pause];
    r4 = [self web];
    r5 = [(id)r4 stopLoading];
    r6 = [self navigationController];
    r7 = [(id)r6 topViewController];
    if (r7 == self) goto label_0x216350;
    goto label_0x216388;

label_0x216350: ;
    r8 = [(id)r6 viewControllers];
    r9 = [(id)r8 count];
    if (r9 < 2) goto label_0x216388;
    r10 = [(id)r6 popViewControllerAnimated:1];
    goto label_0x216404;

label_0x216388: ;
    r11 = [(id)r6 viewControllers];
    r12 = [(id)r11 firstObject];
    if (r12 == self) goto label_0x2163dc;

label_0x2163b8: ;
    if (r6) goto label_0x216404;
    r13 = [self presentingViewController];
    if (!r13) goto label_0x216404;
    goto label_0x216400;

label_0x2163dc: ;
    r14 = [(id)r6 presentingViewController];
    if (!r14) goto label_0x2163b8;
    r15 = [(id)r6 dismissViewControllerAnimated:1 completion:0];

label_0x216404: ;
    return;

label_0x2162f8: ;
label_0x216400: ;
    return;
}

// [0x216410..0x216414]
- (void)cookiesDidChange:(id)cookiesDidChange {
    [self inspect];
    return;
}

// [0x216414..0x216418]
- (void)webView:(id)webView didFinishNavigation:(id)didFinishNavigation {
    [self inspect];
    return;
}

// [0x216418..0x216474]
- (void)webView:(id)webView didFailProvisionalNavigation:(id)didFailProvisionalNavigation withError:(id)withError {
    DYVal r1, r2, r3, r4;
    r1 = [self isCurrent];
    if (!r1) goto label_0x216468;
    r2 = [withError code];
    if (r2 == -0x3e7) goto label_0x216468;
    r3 = [self status];
    r4 = [(id)r3 setText:@"网页暂时无法打开，请检查网络后点右上角刷新。"];

label_0x216468: ;
    return;
}

// [0x216474..0x216678]
- (void)webView:(id)webView decidePolicyForNavigationAction:(id)decidePolicyForNavigationAction decisionHandler:(id /* block */)decisionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v8;
    r1 = [decidePolicyForNavigationAction request];
    r2 = [(id)r1 URL];
    r3 = [(id)r2 host];
    r4 = [(id)r3 lowercaseString];
    r5 = [(id)r2 scheme];
    r6 = [(id)r5 lowercaseString];
    r7 = [(id)r6 isEqual:@"https"];
    if (!r7) goto label_0x216534;
    r8 = [(id)r2 user];
    if (!r8) goto label_0x21653c;
    goto label_0x2165e0;

label_0x216534: ;
    goto label_0x2165e4;

label_0x21653c: ;
    r9 = [(id)r2 password];
    if (!r9) goto label_0x21655c;
    goto label_0x2165dc;

label_0x21655c: ;
    r10 = [(id)r2 port];
    if (!r10) goto label_0x2165a0;
    r11 = [(id)r2 port];
    r12 = [(id)r11 integerValue];
    if (r12 == 0x1bb) goto label_0x2165a0;
    goto label_0x2165d4;

label_0x2165a0: ;
    r13 = [(id)r4 isEqual:@"douyin.com"];
    if (!(r13 & 1)) goto label_0x2165b8;
    goto label_0x2165cc;

label_0x2165b8: ;
    r14 = [(id)r4 hasSuffix:@".douyin.com"];

label_0x2165cc: ;
    if (!v8) goto label_0x2165d8;

label_0x2165d4: ;
    if (!r14) goto label_0x21660c;
    r15 = [decidePolicyForNavigationAction targetFrame];
    goto label_0x216610;

label_0x21660c: ;
    r16 = (decisionHandler[0x10])(decisionHandler, 0);
    if (!r14) goto label_0x21665c;
    r17 = [decidePolicyForNavigationAction targetFrame];
    if (r17) goto label_0x21665c;
    r18 = [decidePolicyForNavigationAction request];
    r19 = [webView loadRequest:r18];
    return;

label_0x2165d8: ;
label_0x2165dc: ;
label_0x2165e0: ;
label_0x2165e4: ;
label_0x216610: ;
label_0x21665c: ;
    return;
}

// [0x216678..0x216684]
- (id)web {
    return self->_web;
}

// [0x216684..0x2166b0]
- (void)setWeb:(id)web {
    self->_web = web;
    return;
}

// [0x2166b0..0x2166bc]
- (id)startURL {
    return self->_startURL;
}

// [0x2166bc..0x2166c8]
- (void)setStartURL:(id)startURL {
    self->_startURL = startURL;
    return;
}

// [0x2166c8..0x2166d4]
- (id)instructions {
    return self->_instructions;
}

// [0x2166d4..0x2166e0]
- (void)setInstructions:(id)instructions {
    self->_instructions = instructions;
    return;
}

// [0x2166e0..0x2166ec]
- (id)resultTitle {
    return self->_resultTitle;
}

// [0x2166ec..0x2166f8]
- (void)setResultTitle:(id)resultTitle {
    self->_resultTitle = resultTitle;
    return;
}

// [0x2166f8..0x216704]
- (id)resultDetail {
    return self->_resultDetail;
}

// [0x216704..0x216710]
- (void)setResultDetail:(id)resultDetail {
    self->_resultDetail = resultDetail;
    return;
}

// [0x216710..0x21671c]
- (id)savedMessage {
    return self->_savedMessage;
}

// [0x21671c..0x216728]
- (void)setSavedMessage:(id)savedMessage {
    self->_savedMessage = savedMessage;
    return;
}

// [0x216728..0x216734]
- (id)browserUserAgent {
    return self->_browserUserAgent;
}

// [0x216734..0x216740]
- (void)setBrowserUserAgent:(id)browserUserAgent {
    self->_browserUserAgent = browserUserAgent;
    return;
}

// [0x216740..0x21674c]
- (id)status {
    return self->_status;
}

// [0x21674c..0x216778]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x216778..0x216784]
- (id)card {
    return self->_card;
}

// [0x216784..0x2167b0]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x2167b0..0x2167bc]
- (id)candidateID {
    return self->_candidateID;
}

// [0x2167bc..0x2167c8]
- (void)setCandidateID:(id)candidateID {
    self->_candidateID = candidateID;
    return;
}

// [0x2167c8..0x2167d4]
- (BOOL)visible {
    return self->_visible;
}

// [0x2167d4..0x2167e0]
- (void)setVisible:(BOOL)visible {
    self->_visible = visible;
    return;
}

// [0x2167e0..0x2167ec]
- (BOOL)closed {
    return self->_closed;
}

// [0x2167ec..0x2167f8]
- (void)setClosed:(BOOL)closed {
    self->_closed = closed;
    return;
}

// [0x2167f8..0x216804]
- (BOOL)reading {
    return self->_reading;
}

// [0x216804..0x216810]
- (void)setReading:(BOOL)reading {
    self->_reading = reading;
    return;
}

// [0x216810..0x21681c]
- (BOOL)dirty {
    return self->_dirty;
}

// [0x21681c..0x216828]
- (void)setDirty:(BOOL)dirty {
    self->_dirty = dirty;
    return;
}

// [0x216828..0x216834]
- (BOOL)saving {
    return self->_saving;
}

// [0x216834..0x216840]
- (void)setSaving:(BOOL)saving {
    self->_saving = saving;
    return;
}

// [0x216840..0x21684c]
- (BOOL)started {
    return self->_started;
}

// [0x21684c..0x216858]
- (void)setStarted:(BOOL)started {
    self->_started = started;
    return;
}

// [0x216858..0x216864]
- (NSUInteger)epoch {
    return self->_epoch;
}

// [0x216864..0x216870]
- (void)setEpoch:(NSUInteger)epoch {
    self->_epoch = epoch;
    return;
}

// [0x216870..0x2168bc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
