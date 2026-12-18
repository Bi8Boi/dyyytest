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
    r1 = [(id)arg1 object];
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x160c08;
    r4 = [(id)arg1 object];
    goto label_0x160c0c;

label_0x160c08: ;
    r5 = [0 length];
    if (!r5) goto label_0x160c28;
    r6 = [(id)*(arg0 + 0x20) executeCommand:0];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x160324;
    r1->_desiredHeight = 0x405c000000000000;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [[TKKSGlassCardView alloc] initWithCornerRadius:r2 tintAlpha:v3];
    r1->_glassCard = r4;
    r5 = [r1->_glassCard setCardMaterialKey:@"card_music"];
    r6 = [r1->_glassCard setInteractiveGlass:1];
    r7 = [(id)r1 addSubview:r1->_glassCard];
    r8 = [(id)r1 configureAudioSessionForBackgroundPlayback];
    r9 = [(id)r1 setupWebView];
    *&local_0x28 = /* weak */ r1;
    r10 = NSNotificationCenter.defaultCenter;
    r11 = [NSOperationQueue mainQueue];
    r12 = [(id)r10 addObserverForName:@"TKKSMusicPlayerCommandNotification" object:0 queue:r11 usingBlock:&local_0x0];
    r1->_cmdObserver = r12;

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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self->_cmdObserver];

label_0x160388: ;
    r3 = [self->_webView configuration];
    r4 = [(id)r3 userContentController];
    r5 = [(id)r4 removeScriptMessageHandlerForName:@"tkksMusic"];
    r6 = [super dealloc];
    return;
}

// [0x1603e8..0x16043c]
- (void)configureAudioSessionForBackgroundPlayback {
    DYVal r1, r2, r3, r4;
    r1 = [AVAudioSession sharedInstance];
    r2 = [(id)r1 setCategory:(*AVAudioSessionCategoryPlayback) withOptions:1 error:0];
    return;
    if (_cmd != 1) goto label_0x160438;
    r3 = DY_SDK_CALL(objc_begin_catch, r1, (*AVAudioSessionCategoryPlayback), 1);
    DY_SDK_CALL(objc_end_catch, r3, (*AVAudioSessionCategoryPlayback), 1);
    return;

label_0x160438: ;
    r4 = __Unwind_Resume();
    return;
}

// [0x16043c..0x1606b4]
- (void)setupWebView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    r1 = [[WKWebViewConfiguration alloc] init];
    r2 = [(id)r1 setAllowsInlineMediaPlayback:1];
    r3 = [(id)r1 setMediaTypesRequiringUserActionForPlayback:0];
    r4 = [[TKKSMusicScriptProxy alloc] init];
    r5 = [(id)r4 setTarget:self];
    r6 = [(id)r1 userContentController];
    r7 = [(id)r6 addScriptMessageHandler:r4 name:@"tkksMusic"];
    r8 = [[WKWebView alloc] initWithFrame:r1 configuration:@"tkksMusic"];
    self->_webView = r8;
    r9 = [self->_webView setOpaque:0];
    r10 = [UIColor clearColor];
    r11 = [self->_webView setBackgroundColor:r10];
    r12 = [UIColor clearColor];
    r13 = [self->_webView scrollView];
    r14 = [(id)r13 setBackgroundColor:r12];
    r15 = [self->_webView scrollView];
    r16 = [(id)r15 setScrollEnabled:0];
    r17 = [self->_webView scrollView];
    r18 = [(id)r17 setBounces:0];
    r19 = [self->_webView setNavigationDelegate:self];
    r20 = [self->_glassCard contentView];
    r21 = [(id)r20 addSubview:self->_webView];
    r22 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, @"tkksMusic");
    r23 = [(id)r22 firstObject];
    r24 = [(id)r23 stringByAppendingPathComponent:@"TukiKingskinAssets/MusicPlayer"];
    r25 = [NSFileManager defaultManager];
    r26 = [(id)r25 createDirectoryAtPath:r24 withIntermediateDirectories:1 attributes:0 error:0];
    r27 = [(id)r24 stringByAppendingPathComponent:@"player.html"];
    r28 = [NSData dataWithBytes:/* Embedded Asset: Resources/template_svg_00_0x625aab.svg */ &kAsset_0x625aab length:0x8469];
    r29 = [(id)r28 writeToFile:r27 atomically:1];
    r30 = [NSURL fileURLWithPath:r27];
    r31 = [NSURL fileURLWithPath:r24];
    r32 = [self->_webView loadFileURL:r30 allowingReadAccessToURL:r31];
    return;
}

// [0x1606b4..0x160720]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_glassCard setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [self->_glassCard contentView];
    r5 = [(id)r4 bounds];
    r6 = [self->_webView setFrame:CGRectMake(d0, d1, d2, d3)];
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
    r1 = [TKKSConfig shared];
    r2 = [self traitCollection];
    r3 = [(id)r1 isDarkActiveForTraitCollection:r2];
    r4 = [self->_glassCard refreshGlassAppearance];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 textColorForZone:0];
    r7 = [(id)r6 getRed:&local_0x48 green:&local_0x40 blue:&local_0x38 alpha:0];
    r8 = hook_or_fn_0x13f7c0(r6, 0, &local_0x48, &local_0x40);
    r9 = [NSString stringWithFormat:@"window.__tkksSetDark&&window.__tkksSetDark(%d);document.documentElement.classList.toggle('themed',!!%d);document.documentElement.style.setProperty('--tkks-accent','rgb(%ld,%ld,%ld)');document.documentElement.style.setProperty('--tkks-on-accent','%@');"];
    r10 = [self->_webView evaluateJavaScript:r9 completionHandler:0];
    return;
}

// [0x16087c..0x1608a8]
- (void)setCardVisibleOnScreen:(BOOL)cardVisibleOnScreen {
    DYVal tmp1;
    tmp1 = ((cardVisibleOnScreen != 0) ? @"window.__tkksSetVisible&&window.__tkksSetVisible(true);" : @"window.__tkksSetVisible&&window.__tkksSetVisible(false);");
    [self->_webView evaluateJavaScript:tmp1 completionHandler:0];
    return;
}

// [0x1608a8..0x160910]
- (void)executeCommand:(id)executeCommand {
    DYVal r1, r2, r3;
    r1 = executeCommand.length;
    if (!r1) goto label_0x160904;
    r2 = [NSString stringWithFormat:@"window.__tkksCommand&&window.__tkksCommand('%@');"];
    r3 = [self->_webView evaluateJavaScript:r2 completionHandler:0];

label_0x160904: ;
    return;
}

// [0x160910..0x160914]
- (void)webView:(id)webView didFinishNavigation:(id)didFinishNavigation {
    [self applyThemeFromConfig];
    return;
}

// [0x160914..0x160ab4]
- (void)userContentController:(id)userContentController didReceiveScriptMessage:(id)didReceiveScriptMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d8 = 0.0;
    r1 = [didReceiveScriptMessage name];
    r2 = [(id)r1 isEqualToString:@"tkksMusic"];
    if (!r2) goto label_0x160aa8;
    r3 = [didReceiveScriptMessage body];
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"tkksMusic", didReceiveScriptMessage);
    if (!(r5 & 1)) goto label_0x160aa8;
    r6 = [didReceiveScriptMessage body];
    r7 = [(id)r6 objectForKeyedSubscript:@"type"];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"type", didReceiveScriptMessage);
    if (!(r9 & 1)) goto label_0x1609d0;
    r10 = [(id)r6 objectForKeyedSubscript:@"type"];
    goto label_0x1609d8;

label_0x1609d0: ;
    r11 = [@"" isEqualToString:@"state"];
    if (!r11) goto label_0x160a10;
    r12 = [TKKSMusicPlayerBridge shared];
    r13 = [(id)r12 updateStateFromDictionary:r6];
    goto label_0x160aa0;

label_0x160a10: ;
    r14 = [@"" isEqualToString:@"height"];
    if (!r14) goto label_0x160aa0;
    r15 = [(id)r6 objectForKeyedSubscript:@"height"];
    r16 = [(id)r15 doubleValue];
    if (r12->_desiredHeight <= 1) goto label_0x160aa0;
    r12->_desiredHeight = d8;
    r17 = [(id)r12 onPreferredHeightChanged];
    if (!r17) goto label_0x160aa0;
    r18 = [(id)r12 onPreferredHeightChanged];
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

// [0x160b8c..0x160bbc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
