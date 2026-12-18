// ============================================================================
//  TKKSMusicPlayerCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSMusicPlayerCardView : UIView <WKScriptMessageHandler, WKNavigationDelegate>
//  Layout    : Binary Class @ 0x8829d8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 22 methods, 1 helper/hook funcs
//  Class Refs: AVAudioSession, NSData, NSDictionary, NSFileManager, NSNotificationCenter, NSOperationQueue, NSString, NSURL (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x160bbc..0x160c38] // Refs: NSString
DYVal hook_or_fn_0x160bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(object));
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x160c08;
    r4 = DYMsg(arg1, @selector(object));
    goto label_0x160c0c;

label_0x160c08: ;
    r5 = DYMsg(0, @selector(length));
    if (!r5) goto label_0x160c28;
    r6 = DYMsg(*(arg0 + 0x20), @selector(executeCommand:), 0);
    return arg1;

label_0x160c0c: ;
label_0x160c28: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSMusicPlayerCardView

@implementation TKKSMusicPlayerCardView

// [0x1601ec..0x160344]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMusicPlayerCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x160324;
    ((TKKSMusicPlayerCardView *)(id)DYVal(r1))->_desiredHeight = 0x405c000000000000;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r2, v3);
    ((TKKSMusicPlayerCardView *)(id)DYVal(r1))->_glassCard = r4;
    r5 = DYMsg(((TKKSMusicPlayerCardView *)(id)DYVal(r1))->_glassCard, @selector(setCardMaterialKey:), @"card_music");
    r6 = DYMsg(((TKKSMusicPlayerCardView *)(id)DYVal(r1))->_glassCard, @selector(setInteractiveGlass:), 1);
    r7 = DYMsg(r1, @selector(addSubview:), ((TKKSMusicPlayerCardView *)(id)DYVal(r1))->_glassCard);
    r8 = DYMsg(r1, @selector(configureAudioSessionForBackgroundPlayback));
    r9 = DYMsg(r1, @selector(setupWebView));
    *&local_0x28 = /* weak */ r1;
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r12 = DYMsg(r10, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSMusicPlayerCommandNotification", 0, r11, &local_0x0);
    ((TKKSMusicPlayerCardView *)(id)DYVal(r1))->_cmdObserver = r12;

label_0x160324: ;
    return r1;
    goto label_0x16033c;
    r13 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x16033c: ;
    return (id)DYVal();
}

// [0x160344..0x1603e8]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!self->_cmdObserver) goto label_0x160388;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self->_cmdObserver);

label_0x160388: ;
    r3 = DYMsg(self->_webView, @selector(configuration));
    r4 = DYMsg(r3, @selector(userContentController));
    r5 = DYMsg(r4, @selector(removeScriptMessageHandlerForName:), @"tkksMusic");
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMusicPlayerCardView")), @selector(dealloc));
    return;
}

// [0x1603e8..0x16043c]
- (void)configureAudioSessionForBackgroundPlayback {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r2 = DYMsg(r1, @selector(setCategory:withOptions:error:), DYVal(AVAudioSessionCategoryPlayback), 1, 0);
    return;
    if (_cmd != 1) goto label_0x160438;
    r3 = DYCallSDK(objc_begin_catch, r1, DYVal(AVAudioSessionCategoryPlayback), 1);
    DYCallSDK(objc_end_catch, r3, DYVal(AVAudioSessionCategoryPlayback), 1);
    return;

label_0x160438: ;
    r4 = __Unwind_Resume();
    return;
}

// [0x16043c..0x1606b4]
- (void)setupWebView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    r1 = DYMsg(DYMsg(objc_getClass("WKWebViewConfiguration"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setAllowsInlineMediaPlayback:), 1);
    r3 = DYMsg(r1, @selector(setMediaTypesRequiringUserActionForPlayback:), 0);
    r4 = DYMsg(DYMsg(objc_getClass("TKKSMusicScriptProxy"), @selector(alloc)), @selector(init));
    r5 = DYMsg(r4, @selector(setTarget:), self);
    r6 = DYMsg(r1, @selector(userContentController));
    r7 = DYMsg(r6, @selector(addScriptMessageHandler:name:), r4, @"tkksMusic");
    r8 = DYMsg(DYMsg(objc_getClass("WKWebView"), @selector(alloc)), @selector(initWithFrame:configuration:), r1, @"tkksMusic");
    self->_webView = r8;
    r9 = DYMsg(self->_webView, @selector(setOpaque:), 0);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(self->_webView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(self->_webView, @selector(scrollView));
    r14 = DYMsg(r13, @selector(setBackgroundColor:), r12);
    r15 = DYMsg(self->_webView, @selector(scrollView));
    r16 = DYMsg(r15, @selector(setScrollEnabled:), 0);
    r17 = DYMsg(self->_webView, @selector(scrollView));
    r18 = DYMsg(r17, @selector(setBounces:), 0);
    r19 = DYMsg(self->_webView, @selector(setNavigationDelegate:), self);
    r20 = DYMsg(self->_glassCard, @selector(contentView));
    r21 = DYMsg(r20, @selector(addSubview:), self->_webView);
    r22 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, @"tkksMusic");
    r23 = DYMsg(r22, @selector(firstObject));
    r24 = DYMsg(r23, @selector(stringByAppendingPathComponent:), @"TukiKingskinAssets/MusicPlayer");
    r25 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r26 = DYMsg(r25, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r24, 1, 0, 0);
    r27 = DYMsg(r24, @selector(stringByAppendingPathComponent:), @"player.html");
    r28 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytes:Asset:length:), /* Embedded, Resources/template_svg_00_0x625aab.svg */ &kAsset_0x625aab, 0x8469);
    r29 = DYMsg(r28, @selector(writeToFile:atomically:), r27, 1);
    r30 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r27);
    r31 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r24);
    r32 = DYMsg(self->_webView, @selector(loadFileURL:allowingReadAccessToURL:), r30, r31);
    return;
}

// [0x1606b4..0x160720]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMusicPlayerCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self->_glassCard, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(self->_glassCard, @selector(contentView));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(self->_webView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return;
}

// [0x160720..0x16072c]
- (double)preferredHeight {
    return self->_desiredHeight;
}

// [0x16072c..0x16087c]
- (void)applyThemeFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x38, local_0x40, local_0x48;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(traitCollection));
    r3 = DYMsg(r1, @selector(isDarkActiveForTraitCollection:), r2);
    r4 = DYMsg(self->_glassCard, @selector(refreshGlassAppearance));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(textColorForZone:), 0);
    r7 = DYMsg(r6, @selector(getRed:green:blue:alpha:), &local_0x48, &local_0x40, &local_0x38, 0);
    r8 = hook_or_fn_0x13f7c0(r6, 0, &local_0x48, &local_0x40);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"window.__tkksSetDark&&window.__tkksSetDark(%d);document.documentElement.classList.toggle('themed',!!%d);document.documentElement.style.setProperty('--tkks-accent','rgb(%ld,%ld,%ld)');document.documentElement.style.setProperty('--tkks-on-accent','%@');");
    r10 = DYMsg(self->_webView, @selector(evaluateJavaScript:completionHandler:), r9, 0);
    return;
}

// [0x16087c..0x1608a8]
- (void)setCardVisibleOnScreen:(BOOL)cardVisibleOnScreen {
    DYVal tmp1;
    tmp1 = ((cardVisibleOnScreen != 0) ? @"window.__tkksSetVisible&&window.__tkksSetVisible(true);" : @"window.__tkksSetVisible&&window.__tkksSetVisible(false);");
    DYMsg(self->_webView, @selector(evaluateJavaScript:completionHandler:), tmp1, 0);
    return;
}

// [0x1608a8..0x160910]
- (void)executeCommand:(id)executeCommand {
    DYVal r1, r2, r3;
    r1 = DYMsg(executeCommand, @selector(length));
    if (!r1) goto label_0x160904;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"window.__tkksCommand&&window.__tkksCommand('%@');");
    r3 = DYMsg(self->_webView, @selector(evaluateJavaScript:completionHandler:), r2, 0);

label_0x160904: ;
    return;
}

// [0x160910..0x160914]
- (void)webView:(id)webView didFinishNavigation:(id)didFinishNavigation {
    DYMsg(self, @selector(applyThemeFromConfig));
    return;
}

// [0x160914..0x160ab4]
- (void)userContentController:(id)userContentController didReceiveScriptMessage:(id)didReceiveScriptMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d8 = 0.0;
    r1 = DYMsg(didReceiveScriptMessage, @selector(name));
    r2 = DYMsg(r1, @selector(isEqualToString:), @"tkksMusic");
    if (!r2) goto label_0x160aa8;
    r3 = DYMsg(didReceiveScriptMessage, @selector(body));
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"tkksMusic", didReceiveScriptMessage);
    if (!(r5 & 1)) goto label_0x160aa8;
    r6 = DYMsg(didReceiveScriptMessage, @selector(body));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"type");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"type", didReceiveScriptMessage);
    if (!(r9 & 1)) goto label_0x1609d0;
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"type");
    goto label_0x1609d8;

label_0x1609d0: ;
    r11 = DYMsg(@"", @selector(isEqualToString:), @"state");
    if (!r11) goto label_0x160a10;
    r12 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));
    r13 = DYMsg(r12, @selector(updateStateFromDictionary:), r6);
    goto label_0x160aa0;

label_0x160a10: ;
    r14 = DYMsg(@"", @selector(isEqualToString:), @"height");
    if (!r14) goto label_0x160aa0;
    r15 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"height");
    r16 = DYMsg(r15, @selector(doubleValue));
    if (((TKKSMusicPlayerCardView *)(id)DYVal(r12))->_desiredHeight <= 1) goto label_0x160aa0;
    ((TKKSMusicPlayerCardView *)(id)DYVal(r12))->_desiredHeight = d8;
    r17 = DYMsg(r12, @selector(onPreferredHeightChanged));
    if (!r17) goto label_0x160aa0;
    r18 = DYMsg(r12, @selector(onPreferredHeightChanged));
    (r18[0x10])(r18, @"height");
    return;
    goto label_0x160a08;

label_0x160aa8: ;
    return;

label_0x1609d8: ;
label_0x160a08: ;
label_0x160aa0: ;
    return;
}

// [0x160ab4..0x160ac0]
- (id /* block */)onPreferredHeightChanged {
    return self->_onPreferredHeightChanged;
}

// [0x160ac0..0x160acc]
- (void)setOnPreferredHeightChanged:(id /* block */)onPreferredHeightChanged {
    self->_onPreferredHeightChanged = onPreferredHeightChanged;
    return;
}

// [0x160acc..0x160ad8]
- (id)glassCard {
    return self->_glassCard;
}

// [0x160ad8..0x160b04]
- (void)setGlassCard:(id)glassCard {
    self->_glassCard = glassCard;
    return;
}

// [0x160b04..0x160b10]
- (id)webView {
    return self->_webView;
}

// [0x160b10..0x160b3c]
- (void)setWebView:(id)webView {
    self->_webView = webView;
    return;
}

// [0x160b3c..0x160b48]
- (double)desiredHeight {
    return self->_desiredHeight;
}

// [0x160b48..0x160b54]
- (void)setDesiredHeight:(double)desiredHeight {
    self->_desiredHeight = desiredHeight;
    return;
}

// [0x160b54..0x160b60]
- (id)cmdObserver {
    return self->_cmdObserver;
}

// [0x160b60..0x160b8c]
- (void)setCmdObserver:(id)cmdObserver {
    self->_cmdObserver = cmdObserver;
    return;
}


@end
