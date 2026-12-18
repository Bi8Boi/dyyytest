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
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20]->_card, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x2168bc..0x216a04]
DYVal hook_or_fn_0x2168bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x2169f0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(epoch));
    if (r1 != arg0[0x28]) goto label_0x2169f0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(saving));
    if (!r2) goto label_0x2169f0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(isCurrent));
    if (!r3) goto label_0x2169f0;
    r4 = DYMsg(*(arg0 + 0x20), @selector(setSaving:), 0);
    r5 = DYMsg(*(arg0 + 0x20), @selector(candidateID));
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"identity");
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!(r7 & 1)) goto label_0x21697c;
    r8 = DYMsg(*(arg0 + 0x20), @selector(storeCandidate:), arg1);
    if (!(r8 & 1)) goto label_0x2169b4;
    r9 = DYMsg(*(arg0 + 0x20), @selector(savedMessage));
    r10 = hook_or_fn_0x192874(r9, arg1, arg1, arg3);
    r11 = DYMsg(*(arg0 + 0x20), @selector(close));
    goto label_0x2169f0;

label_0x21697c: ;
    r12 = DYMsg(v0, @selector(dropCard));
    r13 = DYMsg(*(arg0 + 0x20), @selector(status));
    r14 = DYMsg(r13, @selector(setText:), ((arg2 == 0) ? DYVal(@"会话发生变化，正在重新确认。" ) : DYVal(arg2)));
    r15 = DYMsg(*(arg0 + 0x20), @selector(inspect));
    goto label_0x2169f0;

label_0x2169b4: ;
    r16 = DYMsg(*(arg0 + 0x20), @selector(card));
    r17 = DYMsg(r16, @selector(saveButton));
    r18 = DYMsg(r17, @selector(setEnabled:), 1);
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(epoch));
    if (r1 != arg0[0x28]) goto label_0x216bcc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isCurrent));
    if (!r2) goto label_0x216bcc;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setReading:), 0);
    r4 = DYMsg(*(arg0 + 0x20), @selector(dirty));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setDirty:), 0);
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"identity");
    r7 = DYMsg(*(arg0 + 0x20), @selector(dropCard));
    if (!r6) goto label_0x216b64;
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"identity");
    r9 = DYMsg(*(arg0 + 0x20), @selector(setCandidateID:), r8);
    r10 = DYMsg(*(arg0 + 0x20), @selector(resultTitle));
    r11 = DYMsg(*(arg0 + 0x20), @selector(resultDetail));
    r12 = DYMsg(DYMsg(objc_getClass("DY778CredentialCard"), @selector(alloc)), @selector(initWithTitle:detail:), r10, r11);
    r13 = DYMsg(*(arg0 + 0x20), @selector(setCard:), r12);
    r14 = DYMsg(*(arg0 + 0x20), @selector(card));
    r15 = DYMsg(r14, @selector(setConfirm:), &local_0x8);
    r16 = DYMsg(*(arg0 + 0x20), @selector(card));
    r17 = DYMsg(*(arg0 + 0x20), @selector(view));
    r18 = DYMsg(r16, @selector(showIn:), r17);
    goto label_0x216bcc;

label_0x216b64: ;
    if (arg2) goto label_0x216b80;
    r19 = DYMsg(*(arg0 + 0x20), @selector(instructions));

label_0x216b80: ;
    r20 = DYMsg(*(arg0 + 0x20), @selector(status));
    r21 = DYMsg(r20, @selector(setText:), r19);
    if (arg2) goto label_0x216ba0;

label_0x216ba0: ;
    r22 = DYMsg(*(arg0 + 0x20), @selector(started));
    if (!(r22 & 1)) goto label_0x216bbc;
    if (!r17) goto label_0x216bcc;
    r23 = DYMsg(*(arg0 + 0x20), @selector(inspect));
    goto label_0x216bcc;
    r24 = DYMsg(*(arg0 + 0x20), @selector(setStarted:), 1);
    r25 = DYMsg(*(arg0 + 0x20), @selector(startWebsite));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778CredentialPage")), @selector(viewDidLoad));
    if (!self) goto label_0x2156b0;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x2156b0: ;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    r6 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithBarButtonSystemItem:target:action:), 13, self, @selector(refreshWebsite));
    r7 = DYMsg(self, @selector(navigationItem));
    r8 = DYMsg(r7, @selector(setRightBarButtonItem:), r6);
    r9 = DYMsg(self, @selector(navigationItem));
    r10 = DYMsg(r9, @selector(rightBarButtonItem));
    r11 = DYMsg(r10, @selector(setAccessibilityLabel:), @"刷新获取网页");
    r12 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r13 = DYMsg(self, @selector(setStatus:), r12);
    r14 = DYMsg(self, @selector(instructions));
    r15 = DYMsg(self, @selector(status));
    r16 = DYMsg(r15, @selector(setText:), r14);
    r17 = DYMsg(self, @selector(status));
    r18 = DYMsg(r17, @selector(setNumberOfLines:), 0);
    r19 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleFootnote));
    r20 = DYMsg(self, @selector(status));
    r21 = DYMsg(r20, @selector(setFont:), r19);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r23 = DYMsg(self, @selector(status));
    r24 = DYMsg(r23, @selector(setTextColor:), r22);
    r25 = DYMsg(self, @selector(status));
    r26 = DYMsg(r25, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r27 = DYMsg(objc_getClass("WKWebViewConfiguration"), @selector(new));
    r28 = DYMsg(objc_getClass("WKWebsiteDataStore"), @selector(nonPersistentDataStore));
    r29 = DYMsg(r27, @selector(setWebsiteDataStore:), r28);
    r30 = DYMsg(DYMsg(objc_getClass("WKWebView"), @selector(alloc)), @selector(initWithFrame:configuration:), r27, self);
    r31 = DYMsg(self, @selector(setWeb:), r30);
    r32 = DYMsg(self, @selector(web));
    r33 = DYMsg(r32, @selector(setNavigationDelegate:), self);
    r34 = DYMsg(self, @selector(browserUserAgent));
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x2158f4;
    r36 = DYMsg(self, @selector(browserUserAgent));
    r37 = DYMsg(self, @selector(web));
    r38 = DYMsg(r37, @selector(setCustomUserAgent:), r36);
    r39 = DYMsg(self, @selector(status));
    r40 = DYMsg(self, @selector(web));
    r41 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    r42 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r42) goto label_0x2159ac;

label_0x21595c: ;

label_0x215960: ;
    if ((*DYVal(v8)) == DYVal(CGRectZero)) goto label_0x215970;
    r43 = DYCallSDK(objc_enumerationMutation, r41);

label_0x215970: ;
    r44 = DYMsg(v8[0], @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r45 = DYMsg(self, @selector(view));
    r46 = DYMsg(r45, @selector(addSubview:), v8[0]);
    if ((0 + 1) < r42) goto label_0x215960;
    r47 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r47) goto label_0x21595c;
    r48 = DYMsg(self, @selector(view));
    r49 = DYMsg(r48, @selector(safeAreaLayoutGuide));
    r50 = DYMsg(self, @selector(status));
    r51 = DYMsg(r50, @selector(leadingAnchor));
    r52 = DYMsg(r49, @selector(leadingAnchor));
    r53 = DYMsg(r51, @selector(constraintEqualToAnchor:constant:), r52, (v29 - 0xe0));
    r54 = DYMsg(self, @selector(status));
    r55 = DYMsg(r54, @selector(trailingAnchor));
    r56 = DYMsg(r49, @selector(trailingAnchor));
    r57 = DYMsg(r55, @selector(constraintEqualToAnchor:constant:), r56, (v29 - 0xe0));
    r58 = DYMsg(self, @selector(status));
    r59 = DYMsg(r58, @selector(topAnchor));
    r60 = DYMsg(r49, @selector(topAnchor));
    r61 = DYMsg(r59, @selector(constraintEqualToAnchor:constant:), r60, (v29 - 0xe0));
    r62 = DYMsg(self, @selector(web));
    r63 = DYMsg(r62, @selector(topAnchor));
    r64 = DYMsg(self, @selector(status));
    r65 = DYMsg(r64, @selector(bottomAnchor));
    r66 = DYMsg(r63, @selector(constraintEqualToAnchor:constant:), r65, (v29 - 0xe0));
    r67 = DYMsg(self, @selector(web));
    r68 = DYMsg(r67, @selector(leadingAnchor));
    r69 = DYMsg(r49, @selector(leadingAnchor));
    r70 = DYMsg(r68, @selector(constraintEqualToAnchor:), r69);
    r71 = DYMsg(self, @selector(web));
    r72 = DYMsg(r71, @selector(trailingAnchor));
    r73 = DYMsg(r49, @selector(trailingAnchor));
    r74 = DYMsg(r72, @selector(constraintEqualToAnchor:), r73);
    r75 = DYMsg(self, @selector(web));
    r76 = DYMsg(r75, @selector(bottomAnchor));
    r77 = DYMsg(r49, @selector(bottomAnchor));
    r78 = DYMsg(r76, @selector(constraintEqualToAnchor:), r77);
    r79 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x118, 7);
    r80 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r79);
    r81 = DYMsg(r27, @selector(websiteDataStore));
    r82 = DYMsg(r81, @selector(httpCookieStore));
    r83 = DYMsg(r82, @selector(addObserver:), self);
    r84 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r85 = DYMsg(r84, @selector(addObserver:selector:name:object:), self, @selector(pause), DYVal(UIApplicationWillResignActiveNotification), 0);
    r86 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r87 = DYMsg(r86, @selector(addObserver:selector:name:object:), self, @selector(inspect), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    if (stack_chk_guard != UIApplicationDidBecomeActiveNotification) goto label_0x215d5c;
    return;

label_0x215d5c: ;

label_0x2158f4: ;
label_0x2159ac: ;
    return;
}

// [0x215d60..0x215e6c]
- (BOOL)isCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(visible));
    if (!r1) goto label_0x215d8c;
    r2 = DYMsg(self, @selector(closed));
    if (!(r2 & 1)) goto label_0x215d94;

label_0x215d8c: ;
    goto label_0x215de0;

label_0x215d94: ;
    r3 = DYMsg(0, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x215dd4;
    r5 = DYMsg(0, @selector(isBeingDismissed));
    if ((r5 & 1)) goto label_0x215dd4;
    r6 = DYMsg(0, @selector(isMovingFromParentViewController));
    if (!(r6 & 1)) goto label_0x215dec;

label_0x215dd4: ;

label_0x215de0: ;
    return 0;

label_0x215dec: ;
    r7 = DYMsg(0, @selector(navigationController));
    r8 = DYMsg(r7, @selector(isBeingDismissed));
    if (!(r8 & 1)) goto label_0x215e0c;
    goto label_0x215e64;

label_0x215e0c: ;
    r9 = DYMsg(0, @selector(navigationController));
    r10 = DYMsg(r9, @selector(topViewController));
    if (r10 == 0) goto label_0x215e3c;
    goto label_0x215e5c;

label_0x215e3c: ;
    r11 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r12 = DYMsg(r11, @selector(applicationState));
    goto label_0x215dd8;

label_0x215dd8: ;
label_0x215e5c: ;
label_0x215e64: ;
    return (BOOL)DYVal();
}

// [0x215e6c..0x215ec4]
- (void)dropCard {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(card));
    r2 = DYMsg(r1, @selector(setConfirm:), 0);
    r3 = DYMsg(self, @selector(card));
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsg(self, @selector(setCard:), 0);
    DYMsg(self, @selector(setCandidateID:), 0);
    return;
}

// [0x215ec4..0x215f08]
- (void)pause {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(epoch));
    r2 = DYMsg(self, @selector(setEpoch:), (r1 + 1));
    r3 = DYMsg(self, @selector(setReading:), 0);
    r4 = DYMsg(self, @selector(setSaving:), 0);
    r5 = DYMsg(self, @selector(setDirty:), 0);
    DYMsg(self, @selector(dropCard));
    return;
}

// [0x215f08..0x215f48]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778CredentialPage")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(setVisible:), 1);
    r3 = DYMsg(self, @selector(inspect));
    return;
}

// [0x215f48..0x215f84]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778CredentialPage")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(setVisible:), 0);
    r3 = DYMsg(self, @selector(pause));
    return;
}

// [0x215f84..0x216028]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self->_web, @selector(configuration));
    r4 = DYMsg(r3, @selector(websiteDataStore));
    r5 = DYMsg(r4, @selector(httpCookieStore));
    r6 = DYMsg(r5, @selector(removeObserver:), self);
    r7 = DYMsg(self->_web, @selector(stopLoading));
    r8 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778CredentialPage")), @selector(dealloc));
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
    r1 = DYMsg(self, @selector(web));
    r2 = DYMsg(self, @selector(startURL));
    r3 = DYMsg(objc_getClass("NSURLRequest"), @selector(requestWithURL:), r2);
    r4 = DYMsg(r1, @selector(loadRequest:), r3);
    return;
}

// [0x2160b4..0x216130]
- (void)refreshWebsite {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(isCurrent));
    if (!r1) goto label_0x2160d4;
    r2 = DYMsg(self, @selector(saving));
    if (!(r2 & 1)) goto label_0x2160dc;

label_0x2160d4: ;
    return;
    r3 = DYMsg(self, @selector(pause));
    r4 = DYMsg(self, @selector(instructions));
    r5 = DYMsg(self, @selector(status));
    r6 = DYMsg(r5, @selector(setText:), r4);
    r7 = DYMsg(self, @selector(setStarted:), 1);
    r8 = DYMsg(self, @selector(startWebsite));
    DYMsg(self, @selector(inspect));
    return;

label_0x2160dc: ;
    return;
}

// [0x216130..0x2161ec]
- (void)inspect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0, v29;
    r1 = DYMsg(self, @selector(isCurrent));
    if (!r1) goto label_0x2161d8;
    r2 = DYMsg(self, @selector(saving));
    if ((r2 & 1)) goto label_0x2161d8;
    r3 = DYMsg(self, @selector(card));
    if (r3) goto label_0x2161d8;
    r4 = DYMsg(self, @selector(reading));
    if (!r4) goto label_0x21618c;
    DYMsg(self, @selector(setDirty:), 1);
    return;
    r5 = DYMsg(self, @selector(setReading:), 1);
    r6 = DYMsg(self, @selector(epoch));
    *(v29 - 0x28) = /* weak */ self;
    r7 = DYMsg(self, @selector(readCandidate:), &local_0x8);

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
    r1 = DYMsg(self, @selector(isCurrent));
    if (!r1) goto label_0x2162bc;
    r2 = DYMsg(self, @selector(saving));
    if ((r2 & 1)) goto label_0x2162bc;
    r3 = DYMsg(self, @selector(candidateID));
    if (!r3) goto label_0x2162bc;
    r4 = DYMsg(self, @selector(setSaving:), 1);
    r5 = DYMsg(self, @selector(card));
    r6 = DYMsg(r5, @selector(saveButton));
    r7 = DYMsg(r6, @selector(setEnabled:), 0);
    r8 = DYMsg(self, @selector(setReading:), 0);
    r9 = DYMsg(self, @selector(setDirty:), 0);
    r10 = DYMsg(self, @selector(epoch));
    r11 = DYMsg(self, @selector(setEpoch:), (r10 + 1));
    *(v29 - 0x28) = /* weak */ self;
    r12 = DYMsg(self, @selector(readCandidate:), &local_0x8);

label_0x2162bc: ;
    return;
    r13 = __Unwind_Resume(v0);
    return;
}

// [0x2162d0..0x216410]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(closed));
    if (!(r1 & 1)) goto label_0x2162f8;
    return;
    r2 = DYMsg(self, @selector(setClosed:), 1);
    r3 = DYMsg(self, @selector(pause));
    r4 = DYMsg(self, @selector(web));
    r5 = DYMsg(r4, @selector(stopLoading));
    r6 = DYMsg(self, @selector(navigationController));
    r7 = DYMsg(r6, @selector(topViewController));
    if (r7 == self) goto label_0x216350;
    goto label_0x216388;

label_0x216350: ;
    r8 = DYMsg(r6, @selector(viewControllers));
    r9 = DYMsg(r8, @selector(count));
    if (r9 < 2) goto label_0x216388;
    r10 = DYMsg(r6, @selector(popViewControllerAnimated:), 1);
    goto label_0x216404;

label_0x216388: ;
    r11 = DYMsg(r6, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(firstObject));
    if (r12 == self) goto label_0x2163dc;

label_0x2163b8: ;
    if (r6) goto label_0x216404;
    r13 = DYMsg(self, @selector(presentingViewController));
    if (!r13) goto label_0x216404;
    goto label_0x216400;

label_0x2163dc: ;
    r14 = DYMsg(r6, @selector(presentingViewController));
    if (!r14) goto label_0x2163b8;
    r15 = DYMsg(r6, @selector(dismissViewControllerAnimated:completion:), 1, 0);

label_0x216404: ;
    return;

label_0x2162f8: ;
label_0x216400: ;
    return;
}

// [0x216410..0x216414]
- (void)cookiesDidChange:(id)cookiesDidChange {
    DYMsg(self, @selector(inspect));
    return;
}

// [0x216414..0x216418]
- (void)webView:(id)webView didFinishNavigation:(id)didFinishNavigation {
    DYMsg(self, @selector(inspect));
    return;
}

// [0x216418..0x216474]
- (void)webView:(id)webView didFailProvisionalNavigation:(id)didFailProvisionalNavigation withError:(id)withError {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(isCurrent));
    if (!r1) goto label_0x216468;
    r2 = DYMsg(withError, @selector(code));
    if (r2 == -0x3e7) goto label_0x216468;
    r3 = DYMsg(self, @selector(status));
    r4 = DYMsg(r3, @selector(setText:), @"网页暂时无法打开，请检查网络后点右上角刷新。");

label_0x216468: ;
    return;
}

// [0x216474..0x216678]
- (void)webView:(id)webView decidePolicyForNavigationAction:(id)decidePolicyForNavigationAction decisionHandler:(id /* block */)decisionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v8;
    r1 = DYMsg(decidePolicyForNavigationAction, @selector(request));
    r2 = DYMsg(r1, @selector(URL));
    r3 = DYMsg(r2, @selector(host));
    r4 = DYMsg(r3, @selector(lowercaseString));
    r5 = DYMsg(r2, @selector(scheme));
    r6 = DYMsg(r5, @selector(lowercaseString));
    r7 = DYMsg(r6, @selector(isEqual:), @"https");
    if (!r7) goto label_0x216534;
    r8 = DYMsg(r2, @selector(user));
    if (!r8) goto label_0x21653c;
    goto label_0x2165e0;

label_0x216534: ;
    goto label_0x2165e4;

label_0x21653c: ;
    r9 = DYMsg(r2, @selector(password));
    if (!r9) goto label_0x21655c;
    goto label_0x2165dc;

label_0x21655c: ;
    r10 = DYMsg(r2, @selector(port));
    if (!r10) goto label_0x2165a0;
    r11 = DYMsg(r2, @selector(port));
    r12 = DYMsg(r11, @selector(integerValue));
    if (r12 == 0x1bb) goto label_0x2165a0;
    goto label_0x2165d4;

label_0x2165a0: ;
    r13 = DYMsg(r4, @selector(isEqual:), @"douyin.com");
    if (!(r13 & 1)) goto label_0x2165b8;
    goto label_0x2165cc;

label_0x2165b8: ;
    r14 = DYMsg(r4, @selector(hasSuffix:), @".douyin.com");

label_0x2165cc: ;
    if (!v8) goto label_0x2165d8;

label_0x2165d4: ;
    if (!r14) goto label_0x21660c;
    r15 = DYMsg(decidePolicyForNavigationAction, @selector(targetFrame));
    goto label_0x216610;

label_0x21660c: ;
    r16 = (decisionHandler[0x10])(decisionHandler, 0);
    if (!r14) goto label_0x21665c;
    r17 = DYMsg(decidePolicyForNavigationAction, @selector(targetFrame));
    if (r17) goto label_0x21665c;
    r18 = DYMsg(decidePolicyForNavigationAction, @selector(request));
    r19 = DYMsg(webView, @selector(loadRequest:), r18);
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


@end
