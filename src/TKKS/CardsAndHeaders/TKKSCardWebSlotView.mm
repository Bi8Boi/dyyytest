// ============================================================================
//  TKKSCardWebSlotView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardWebSlotView : UIView <WKScriptMessageHandler, WKNavigationDelegate>
//  Layout    : Binary Class @ 0x8828e8 | Instance Size: 128 bytes
//  Members   : 22 ivars, 26 properties, 60 methods, 3 helper/hook funcs
//  Class Refs: NSDictionary, NSJSONSerialization, NSMutableString, NSNotificationCenter, NSNumber, NSOperationQueue, NSString, TKKSCardDataBus (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0fce5c..0x0fce84] // GlobalBlock struct @ 0x73de08 | Refs: TKKSCardRuntimePool
DYVal __global_block_invoke_0x0fce5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSCardRuntimePool alloc] init];
    g_data_0x88d1c8 = r1;
    return g_data_0x88d1c8;
}

// [0x0ff1cc..0x0ff3fc] // Refs: UIApplication, UIViewController, UIWindowScene
DYVal hook_or_fn_0x0ff1cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x0ff220;

label_0x0ff1f4: ;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1);
    if ((r2 & 1)) goto label_0x0ff3e0;
    r3 = [(id)arg0 nextResponder];
    if (r3) goto label_0x0ff1f4;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 connectedScenes];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x0ff3dc;

label_0x0ff264: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ff274;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [UIWindowScene class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x0ff298;
    r10 = [(*v8)[0] activationState];
    if (!r10) goto label_0x0ff2b4;
    if ((0 + 1) < r6) goto label_0x0ff268;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x0ff264;
    goto label_0x0ff3dc;

label_0x0ff2b4: ;
    r12 = [(*v8)[0] windows];
    r13 = [(id)r12 firstObject];
    r14 = [(id)r13 rootViewController];
    r15 = [(*v8)[0] windows];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r16) goto label_0x0ff374;

label_0x0ff30c: ;
    if ((*v8) == (*v8)) goto label_0x0ff31c;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [(*v8)[0] isKeyWindow];
    if (!r18) goto label_0x0ff340;
    r19 = [(*v8)[0] rootViewController];
    if (r19) goto label_0x0ff35c;
    if ((0 + 1) < r16) goto label_0x0ff310;
    r20 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r20) goto label_0x0ff30c;
    goto label_0x0ff374;

label_0x0ff35c: ;
    r21 = [(*v8)[0] rootViewController];

label_0x0ff37c: ;
    r22 = [(id)r21 presentedViewController];
    if (!r22) goto label_0x0ff3d8;
    r23 = [(id)r21 presentedViewController];
    r24 = [(id)r23 isBeingDismissed];
    if ((r24 & 1)) goto label_0x0ff3d8;
    if (0 hi 9) goto label_0x0ff3d8;
    r25 = [(id)r21 presentedViewController];
    goto label_0x0ff37c;
    if ((*stack_chk_guard) != v8) goto label_0x0ff3f8;
    return r25;

label_0x0ff3f8: ;

label_0x0ff220: ;
label_0x0ff268: ;
label_0x0ff274: ;
label_0x0ff298: ;
label_0x0ff310: ;
label_0x0ff31c: ;
label_0x0ff340: ;
label_0x0ff374: ;
label_0x0ff3d8: ;
label_0x0ff3dc: ;
label_0x0ff3e0: ;
    return (DYVal)DYVal();
}

// [0x0ff3fc..0x0ff4dc] // Refs: NSJSONSerialization, NSString
DYVal hook_or_fn_0x0ff3fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg1 count];
    if (!r1) goto label_0x0ff4d0;
    r2 = [(id)*(arg0 + 0x20) webView];
    if (!r2) goto label_0x0ff4d0;
    r3 = [NSJSONSerialization dataWithJSONObject:arg1 options:0 error:0];
    if (!r3) goto label_0x0ff474;
    r4 = [[NSString alloc] initWithData:r3 encoding:4];
    goto label_0x0ff47c;

label_0x0ff474: ;

label_0x0ff47c: ;
    r5 = [NSString stringWithFormat:@"if(window.__tkksDeliverPickedMedia){window.__tkksDeliverPickedMedia(%@);}"];
    r6 = [(id)*(arg0 + 0x20) webView];
    r7 = [(id)r6 evaluateJavaScript:r5 completionHandler:0];

label_0x0ff4d0: ;
    return arg1;
}

#pragma mark - @implementation TKKSCardWebSlotView

@implementation TKKSCardWebSlotView

// [0x0fce84..0x0fd1b4]
- (id)initWithInstanceId:(id)instanceId cardId:(id)cardId isPrimaryInstance:(BOOL)isPrimaryInstance initialHeight:(double)initialHeight glassMode:(BOOL)glassMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x0, local_0x28;
    DYVal v3;
    double d0 = 0.0, d8 = 0.0;
    r1 = [super initWithFrame:CGRectMake(instanceId, cardId, isPrimaryInstance, initialHeight)];
    if (!r1) goto label_0x0fd174;
    r2 = instanceId.copy;
    r1->_instanceId = r2;
    r3 = cardId.copy;
    r1->_cardId = r3;
    r1->_isPrimaryInstance = isPrimaryInstance;
    r4 = [TKKSCardRepository shared];
    r5 = [(id)r4 metaForCardId:cardId];
    if (d8 >= 40) goto label_0x0fcf48;
    if (!r5) goto label_0x0fcf40;
    r6 = [(id)r5 defaultHeight];
    goto label_0x0fcf48;

label_0x0fcf40: ;

label_0x0fcf48: ;
    r1->_preferredHeight = d8;
    r1->_glassMode = initialHeight;
    if (!r5) goto label_0x0fcfbc;
    r7 = [(id)r5 gyro];
    r1->_needsGyro = r7;
    r8 = [UIColor clearColor];
    r9 = [(id)r1 setBackgroundColor:r8];
    r10 = [(id)r5 cornerRadius];
    if (d0 < 6) goto label_0x0fcfec;
    r11 = [(id)r5 cornerRadius];
    goto label_0x0fcfec;

label_0x0fcfbc: ;
    r1->_needsGyro = 0;
    r12 = [UIColor clearColor];
    r13 = [(id)r1 setBackgroundColor:r12];

label_0x0fcfec: ;
    r14 = [(id)r1 layer];
    r15 = [(id)r14 setCornerRadius:d0];
    r16 = [(id)r1 layer];
    r17 = [(id)r16 setCornerCurve:(*kCACornerCurveContinuous)];
    r18 = [(id)r1 setClipsToBounds:1];
    r19 = [[TKKSGlassCardView alloc] initWithCornerRadius:1 tintAlpha:v3];
    r1->_glassBackdrop = r19;
    r20 = [r1->_glassBackdrop setUserInteractionEnabled:0];
    r21 = [r1->_glassBackdrop setHidden:0];
    r22 = [(id)r1 addSubview:r1->_glassBackdrop];
    r23 = [[UIImageView alloc] init];
    r1->_snapshotView = r23;
    r24 = [r1->_snapshotView setContentMode:0];
    r25 = [r1->_snapshotView layer];
    r26 = [(id)r25 setCornerRadius:d0];
    r27 = [r1->_snapshotView layer];
    r28 = [(id)r27 setCornerCurve:(*kCACornerCurveContinuous)];
    r29 = [r1->_snapshotView setClipsToBounds:1];
    r30 = [r1->_snapshotView setHidden:1];
    r31 = [(id)r1 addSubview:r1->_snapshotView];
    *&local_0x28 = /* weak */ r1;
    r32 = NSNotificationCenter.defaultCenter;
    r33 = [NSOperationQueue mainQueue];
    r34 = [(id)r32 addObserverForName:@"TKKSCardDataBusDidUpdateNotification" object:0 queue:r33 usingBlock:&local_0x0];
    r1->_busObserver = r34;
    r35 = [(id)r1 mountWebViewIfNeeded];
    return r1;
    goto label_0x0fd1a0;
    goto label_0x0fd1ac;
    r36 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, @"TKKSCardDataBusDidUpdateNotification", 0);

label_0x0fd174: ;
label_0x0fd1a0: ;
label_0x0fd1ac: ;
    return (id)DYVal();
}

// [0x0fd1b4..0x0fd1ec]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self teardown];
    r2 = [super dealloc];
    return;
}

// [0x0fd1ec..0x0fd318]
- (void)teardown {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!self->_busObserver) goto label_0x0fd230;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self->_busObserver];
    self->_busObserver = 0;
    r3 = [TKKSCardRuntimePool shared];
    r4 = [(id)r3 unregisterSlot:self];
    if (!self->_webView) goto label_0x0fd2d8;
    r5 = [self->_webView configuration];
    r6 = [(id)r5 userContentController];
    r7 = [(id)r6 removeScriptMessageHandlerForName:@"tukiAction"];
    r8 = [self->_webView configuration];
    r9 = [(id)r8 userContentController];
    r10 = [(id)r9 removeScriptMessageHandlerForName:@"tkksMusic"];
    r11 = [self->_webView setNavigationDelegate:0];
    r12 = [self->_webView removeFromSuperview];
    self->_webView = 0;

label_0x0fd2d8: ;
    self->_webReady = 0;
    r13 = [self dailyDelivery];
    r14 = [self setDailyDelivery:(r13 + 1)];
    r15 = [self setDisplayedDailyTargets:0];
    r16 = [self setPendingDailyTargets:0];
    [self setHasWaitingPayload:0];
    return;

label_0x0fd230: ;
    return;
}

// [0x0fd318..0x0fd4f0]
- (id)bootstrapJavaScript {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [TKKSCardDataBus shared];
    r2 = [(id)r1 dailyById];
    r3 = [self setDisplayedDailyTargets:r2];
    r4 = [self setPendingDailyTargets:0];
    r5 = [self setHasWaitingPayload:0];
    r6 = [self dailyDelivery];
    r7 = [self setDailyDelivery:(r6 + 1)];
    r8 = [TKKSUnifiedCardStore shared];
    r9 = [(id)r8 cardStateForInstanceId:self->_instanceId];
    r10 = [TKKSCardDataBus shared];
    r11 = [(id)r10 payloadDictionaryForInstanceId:self->_instanceId cardState:r9 glassMode:self->_glassMode];
    r12 = [NSJSONSerialization dataWithJSONObject:r11 options:0 error:0];
    if (!r12) goto label_0x0fd418;
    r13 = [[NSString alloc] initWithData:r12 encoding:4];
    goto label_0x0fd420;

label_0x0fd418: ;

label_0x0fd420: ;
    r14 = [NSMutableString string];
    if ((self->_isPrimaryInstance & 1)) goto label_0x0fd45c;
    r15 = [(id)r14 appendFormat:@"(function(){var p='tkks_%@__';try{var g=Storage.prototype.getItem,s=Storage.prototype.setItem,r=Storage.prototype.removeItem;Storage.prototype.getItem=function(k){return g.call(this,p+k);};Storage.prototype.setItem=function(k,v){return s.call(this,p+k,v);};Storage.prototype.removeItem=function(k){return r.call(this,p+k);};}catch(e){}})();\n"];

label_0x0fd45c: ;
    r16 = [(id)r14 appendFormat:@"window.TUKI_DATA = %@;\n"];
    r17 = [@{@"tuki_daily_live_ticker": @".lt-av", @"tuki_daily_polaroid_line": @".pd", @"tuki_daily_pulse_radar": @".r-node", @"tuki_daily_story_cards": @".sc", @"tuki_daily_vinyl_stories": @".v-item"} objectForKeyedSubscript:self->_cardId];
    if (!r17) goto label_0x0fd4a4;
    r18 = [(id)r14 appendFormat:@"(function(selector){const bindings=new WeakMap();function DY_SDK_CALL(bind){const items=window.TUKI_DATA?.daily?.items;if(!Array.isArray(items))return;const byImage=new Map();for(const item of items){if(!item.avatarUrl||item.isSelf||!item.actionId)continue;byImage.set(item.avatarUrl,byImage.has(item.avatarUrl)?null:item.actionId);}for(const node of document.querySelectorAll(selector)){const src=node.querySelector('img')?.getAttribute('src');if(!src||bindings.get(node)?.src===src)continue;const id=byImage.get(src);if(id)bindings.set(node,{src,id});}}document.addEventListener('DOMContentLoaded',function(){DY_SDK_CALL(bind);new MutationObserver(bind).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:['src']});});document.addEventListener('click',function(e){const node=e.target.closest?.(selector);if(!node)return;const hit=bindings.get(node);if(!hit||hit.src!==node.querySelector('img')?.getAttribute('src'))return;e.stopImmediatePropagation();window.webkit.messageHandlers.tukiAction.postMessage({action:'openDaily',id:hit.id});},true);})('%@');"];

label_0x0fd4a4: ;
    r19 = [self->_cardId isEqualToString:@"tuki_daily_lens_dock"];
    if (!r19) goto label_0x0fd4c4;
    r20 = [(id)r14 appendString:@"(function(){const bound=new WeakMap();function bindRow(){const row=document.getElementById('ldRow'),items=window.TUKI_DATA?.daily?.items;if(!row||!Array.isArray(items)||items.length!==row.children.length)return;Array.from(row.children).forEach(function(el,i){if(bound.has(el))return;const src=el.querySelector('img')?.getAttribute('src');const entry=items[i];if(!entry?.id)return;if(src&&src!==entry.avatarUrl)return;bound.set(el,{id:entry.actionId||entry.id,isSelf:entry.isSelf});});}document.addEventListener('DOMContentLoaded',function(){const row=document.getElementById('ldRow');if(!row)return;bindRow();new MutationObserver(bindRow).observe(row,{childList:true});});document.addEventListener('click',function(e){const el=e.target.closest('#ldRow > .ld-item');if(!el)return;const item=bound.get(el);if(!item)return;e.stopImmediatePropagation();window.webkit.messageHandlers.tukiAction.postMessage(item.isSelf?{action:'postDaily'}:{action:'openDaily',id:item.id});},true);})();"];

label_0x0fd4c4: ;
    r21 = [(id)r14 appendString:@"(function(){\n  window.__tkksPendingFileInput = null;\n  document.addEventListener('click', function(ev){\n    var el = ev.target;\n    if (!el) return;\n    var inp = (el.tagName === 'INPUT' && el.type === 'file') ? el : null;\n    if (!inp && el.closest) {\n      var lb = el.closest('label');\n      if (lb) {\n        inp = lb.htmlFor ? document.getElementById(lb.htmlFor) : lb.querySelector('input[type=file]');\n        if (inp && inp.type !== 'file') inp = null;\n      }\n    }\n    if (!inp) return;\n    ev.preventDefault(); ev.stopPropagation();\n    window.__tkksPendingFileInput = inp;\n    try {\n      window.webkit.messageHandlers.tukiAction.postMessage({action:'__tkksPickFile', multiple: !!inp.multiple});\n    } catch(e){}\n  }, true);\n  window.__tkksDeliverPickedMedia = async function(items){\n    var inp = window.__tkksPendingFileInput;\n    window.__tkksPendingFileInput = null;\n    if (!inp || !items || !items.length) return;\n    try {\n      var dt = new DataTransfer();\n      for (var i = 0; i < items.length; i++) {\n        var it = items[i];\n        var resp = await fetch(it.url);\n        var blob = await resp.blob();\n        var f = new File([blob], it.name || ('photo_'+i+'.jpg'), {type: it.mime || 'image/jpeg'});\n        dt.items.add(f);\n      }\n      inp.files = dt.files;\n      inp.dispatchEvent(new Event('input', {bubbles:true}));\n      inp.dispatchEvent(new Event('change', {bubbles:true}));\n    } catch(e){}\n  };\n  // 自动内容高度监测（防止未报 setHeight 或好友加载后卡片底部被裁切）\n  var __tkksHLast = 0, __tkksHTimer = null;\n  function __tkksReportAutoH(){\n    try {\n      var b = document.body, d = document.documentElement;\n      if (!b || !d) return;\n      var h = Math.max(b.scrollHeight||0, d.scrollHeight||0);\n      if (h >= 60 && Math.abs(h - __tkksHLast) > 4) {\n        __tkksHLast = h;\n        window.webkit.messageHandlers.tukiAction.postMessage({action:'__tkksAutoHeight', height: h});\n      }\n    } catch(e){}\n  }\n  window.addEventListener('load', function(){ setTimeout(__tkksReportAutoH, 120); setTimeout(__tkksReportAutoH, 450); });\n  try {\n    var __ro = new ResizeObserver(function(){ clearTimeout(__tkksHTimer); __tkksHTimer = setTimeout(__tkksReportAutoH, 140); });\n    document.addEventListener('DOMContentLoaded', function(){ if (document.body) __ro.observe(document.body); });\n  } catch(e){}\n})();\n"];
    return r14;
}

// [0x0fd4f0..0x0fd9cc]
- (void)mountWebViewIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v0;
    double d0 = 0.0;
    if (!self->_webView) goto label_0x0fd51c;
    return;

label_0x0fd51c: ;
    r1 = [TKKSCardRepository shared];
    r2 = [(id)r1 entryHTMLURLForCardId:v0->_cardId];
    if (!r2) goto label_0x0fd9c0;
    r3 = [[WKWebViewConfiguration alloc] init];
    r4 = [TKKSCardRuntimePool shared];
    r5 = [(id)r4 processPool];
    r6 = [(id)r3 setProcessPool:r5];
    r7 = [(id)r3 setAllowsInlineMediaPlayback:1];
    r8 = [(id)r3 setMediaTypesRequiringUserActionForPlayback:0];
    r9 = [TKKSCardMediaServer shared];
    r10 = [(id)r3 setURLSchemeHandler:r9 forURLScheme:@"tuki-media"];
    r11 = [TKKSCardMediaServer shared];
    r12 = [(id)r3 setURLSchemeHandler:r11 forURLScheme:@"tuki-avatar"];
    r13 = [[WKUserContentController alloc] init];
    r14 = [(id)v0 bootstrapJavaScript];
    r15 = [[WKUserScript alloc] initWithSource:r14 injectionTime:0 forMainFrameOnly:1];
    r16 = [(id)r13 addUserScript:r15];
    r17 = [[TKKSWeakScriptProxy alloc] init];
    r18 = [(id)r17 setTarget:v0];
    r19 = [(id)r13 addScriptMessageHandler:r17 name:@"tukiAction"];
    r20 = [(id)r13 addScriptMessageHandler:r17 name:@"tkksMusic"];
    r21 = [(id)r3 setUserContentController:r13];
    r22 = [(id)v0 bounds];
    r23 = [[WKWebView alloc] initWithFrame:r3 configuration:@"tkksMusic"];
    r24 = [(id)r23 setNavigationDelegate:v0];
    r25 = [(id)r23 setOpaque:0];
    r26 = [UIColor clearColor];
    r27 = [(id)r23 setBackgroundColor:r26];
    r28 = [UIColor clearColor];
    r29 = [(id)r23 scrollView];
    r30 = [(id)r29 setBackgroundColor:r28];
    r31 = [(id)r23 scrollView];
    r32 = [(id)r31 setScrollEnabled:0];
    r33 = [(id)r23 scrollView];
    r34 = [(id)r33 setBounces:0];
    r35 = [(id)r23 scrollView];
    r36 = [(id)r35 setContentInsetAdjustmentBehavior:2];
    r37 = [TKKSCardRepository shared];
    r38 = [(id)r37 metaForCardId:v0->_cardId];
    if (!r38) goto label_0x0fd7b8;
    r39 = [(id)r38 cornerRadius];
    if (d0 < 6) goto label_0x0fd7bc;
    r40 = [(id)r38 cornerRadius];
    goto label_0x0fd7bc;

label_0x0fd7b8: ;

label_0x0fd7bc: ;
    r41 = [(id)r23 layer];
    r42 = [(id)r41 setCornerRadius:d0];
    r43 = [(id)r23 layer];
    r44 = [(id)r43 setCornerCurve:(*kCACornerCurveContinuous)];
    r45 = [(id)r23 setClipsToBounds:1];
    r46 = [(id)r23 scrollView];
    r47 = [(id)r46 layer];
    r48 = [(id)r47 setCornerRadius:d0];
    r49 = [(id)r23 scrollView];
    r50 = [(id)r49 layer];
    r51 = [(id)r50 setCornerCurve:(*kCACornerCurveContinuous)];
    r52 = [(id)r23 scrollView];
    r53 = [(id)r52 setClipsToBounds:1];
    v0->_webView = r23;
    v0->_hibernated = 0;
    r54 = [v0->_snapshotView setHidden:1];
    r55 = [(id)v0 addSubview:r23];
    r56 = [(id)r2 URLByDeletingLastPathComponent];
    r57 = [v0->_cardId hasPrefix:@"tuki_daily_"];
    if (!r57) goto label_0x0fd974;
    r58 = [NSString stringWithContentsOfURL:r2 encoding:4 error:0];
    r59 = [(id)r58 containsString:@"const looksSelf = !!it.isSelf || (!it.isLive && typeof it.name === \"string\" && (it.name.includes(\"限时日常\") || it.name.includes(\"发日常\")));"];
    if (!(r59 & 1)) goto label_0x0fd970;
    r60 = [(id)r58 stringByReplacingOccurrencesOfString:@"const looksSelf = !!it.isSelf || (!it.isLive && typeof it.name === \"string\" && (it.name.includes(\"限时日常\") || it.name.includes(\"发日常\")));" withString:@"const looksSelf = !!it.isSelf;"];
    r61 = [(id)r60 stringByReplacingOccurrencesOfString:@"postAction(\"openDaily\", { id: item.id || \"\" });" withString:@"postAction(\"openDaily\", { id: item.actionId || item.id || \"\" });"];
    if (!r61) goto label_0x0fd974;
    r62 = [(id)r23 loadHTMLString:r61 baseURL:r56];
    goto label_0x0fd988;
    r63 = [(id)r23 loadFileURL:r2 allowingReadAccessToURL:r56];
    r64 = [TKKSCardRuntimePool shared];
    r65 = [(id)r64 registerActiveSlot:v0];

label_0x0fd9c0: ;
    return;

label_0x0fd970: ;
label_0x0fd974: ;
label_0x0fd988: ;
    return;
}

// [0x0fd9cc..0x0fdaa8]
- (void)hibernateToSnapshot {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v0, v29;
    if (!self->_webView) goto label_0x0fda94;
    if ((self->_hibernated & 1)) goto label_0x0fda94;
    self->_hibernated = 1;
    self->_webReady = 0;
    r1 = [self setPendingDailyTargets:0];
    r2 = [self setHasWaitingPayload:0];
    r3 = [self dailyDelivery];
    r4 = [self setDailyDelivery:(r3 + 1)];
    *(v29 - 0x18) = /* weak */ self;
    r5 = [self->_webView takeSnapshotWithConfiguration:0 completionHandler:&local_0x8];

label_0x0fda94: ;
    return;
    r6 = __Unwind_Resume(v0);
    return;
}

// [0x0fdaa8..0x0fdb4c]
- (void)setSlotVisibleOnScreen:(BOOL)slotVisibleOnScreen {
    DYVal r1, r2, r3;
    DYVal v8;
    if (!slotVisibleOnScreen) goto label_0x0fdad4;
    goto label_0x0fdad8;

label_0x0fdad4: ;

label_0x0fdad8: ;
    self[v8] = slotVisibleOnScreen;
    if (self->_needsGyro != 1) goto label_0x0fdb0c;
    r1 = [TKKSCardRuntimePool shared];
    r2 = [(id)r1 registerGyroSlot:self active:slotVisibleOnScreen];

label_0x0fdb0c: ;
    if (!slotVisibleOnScreen) goto label_0x0fdb34;
    if (self->_hibernated != 1) goto label_0x0fdb34;
    r3 = [self mountWebViewIfNeeded];
    [self setNeedsLayout];
    return;

label_0x0fdb34: ;
    if (!(0 & 1)) goto label_0x0fdb44;
    [self pushLatestDataFromBus];
    return;

label_0x0fdb44: ;
    return;
}

// [0x0fdb4c..0x0fdb90]
- (void)applyGlassMode:(BOOL)applyGlassMode {
    DYVal r1, r2;
    self->_glassMode = applyGlassMode;
    r1 = [self->_glassBackdrop setHidden:applyGlassMode];
    r2 = [self->_glassBackdrop refreshGlassAppearance];
    [self pushLatestDataFromBus];
    return;
}

// [0x0fdb90..0x0fdbf0]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_glassBackdrop setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [self bounds];
    r5 = [self->_snapshotView setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [self bounds];
    r7 = [self->_webView setFrame:CGRectMake(d0, d1, d2, d3)];
    return;
}

// [0x0fdbf0..0x0fddd8]
- (void)pushLatestDataFromBus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x38, local_0x8;
    DYVal v0;
    if (!self->_webView) goto label_0x0fddc4;
    if (self->_webReady != 1) goto label_0x0fddc4;
    r1 = [self pendingDailyTargets];
    if (!r1) goto label_0x0fdc50;
    [self setHasWaitingPayload:1];
    return;
    r2 = [TKKSUnifiedCardStore shared];
    r3 = [(id)r2 cardStateForInstanceId:self->_instanceId];
    r4 = [TKKSCardDataBus shared];
    r5 = [(id)r4 payloadDictionaryForInstanceId:self->_instanceId cardState:r3 glassMode:self->_glassMode];
    r6 = [NSJSONSerialization dataWithJSONObject:r5 options:0 error:0];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x0fddb8;
    r8 = [[NSString alloc] initWithData:r6 encoding:4];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x0fddb4;
    r10 = [NSString stringWithFormat:@"window.TUKI_DATA=%@;(function(hex){const id='tkks-card-accent';let style=document.getElementById(id);if(!/^#[0-9a-f]{6}$/i.test(hex)){if(style)style.remove();return;}if(!style){style=document.createElement('style');style.id=id;document.head.appendChild(style);}if(style.dataset.hex===hex)return;const rgb=hex.slice(1).match(/../g).map(v=>parseInt(v,16));style.dataset.hex=hex;style.textContent=':root:where(:not([data-theme],[data-shell])){--accent:'+hex+';--accent-rgb:'+rgb.join(',')+';}';})(window.TUKI_DATA.themeHex);window.dispatchEvent(new CustomEvent('tuki:update',{detail:window.TUKI_DATA}));if(typeof window.onTukiUpdate==='function'){try{window.onTukiUpdate(window.TUKI_DATA);}catch(e){}}"];
    r11 = [TKKSCardDataBus shared];
    r12 = [(id)r11 dailyById];
    r13 = [self setPendingDailyTargets:r12];
    r14 = [self dailyDelivery];
    r15 = [self setDailyDelivery:(r14 + 1)];
    r16 = [(id)r10 stringByAppendingFormat:@";window.webkit.messageHandlers.tukiAction.postMessage({action:'__tkksDelivered',seq:%lu});"];
    *&local_0x38 = /* weak */ self;
    r17 = [self->_webView evaluateJavaScript:r16 completionHandler:&local_0x8];

label_0x0fddc4: ;
    return;
    r18 = __Unwind_Resume(v0);

label_0x0fdc50: ;
label_0x0fddb4: ;
label_0x0fddb8: ;
    return;
}

// [0x0fddd8..0x0fde3c]
- (void)finishDailyDelivery:(BOOL)finishDailyDelivery {
    DYVal r1, r2, r3, r4, r5;
    if (!finishDailyDelivery) goto label_0x0fde08;
    r1 = [self pendingDailyTargets];
    r2 = [self setDisplayedDailyTargets:r1];
    r3 = [self setPendingDailyTargets:0];
    r4 = [self hasWaitingPayload];
    if (!r4) goto label_0x0fde34;
    r5 = [self setHasWaitingPayload:0];
    [self pushLatestDataFromBus];
    return;

label_0x0fde34: ;
    return;

label_0x0fde08: ;
    return;
}

// [0x0fde3c..0x0fdebc]
- (void)deliverGyroGamma:(double)deliverGyroGamma beta:(double)beta {
    DYVal r1, r2;
    if (!self->_webView) goto label_0x0fdeb4;
    if (self->_webReady != 1) goto label_0x0fdeb4;
    if (self->_visibleOnScreen != 1) goto label_0x0fdeb4;
    r1 = [NSString stringWithFormat:@"if(typeof window.onTukiGyro==='function'){try{window.onTukiGyro(%.2f,%.2f);}catch(e){}}"];
    r2 = [self->_webView evaluateJavaScript:r1 completionHandler:0];
    return;

label_0x0fdeb4: ;
    return;
}

// [0x0fdebc..0x0fdf28]
- (void)webView:(id)webView didFinishNavigation:(id)didFinishNavigation {
    DYVal r1, r2;
    r1 = [self webView];
    if (webView == r1) goto label_0x0fdef8;
    return;

label_0x0fdef8: ;
    r2 = [self hibernated];
    if (!(r2 & 1)) goto label_0x0fdf10;
    return;

label_0x0fdf10: ;
    self->_webReady = 1;
    [self pushLatestDataFromBus];
    return;
}

// [0x0fdf28..0x0fdfa0]
- (void)webViewWebContentProcessDidTerminate:(id)webViewWebContentProcessDidTerminate {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self webView];
    if (webViewWebContentProcessDidTerminate == r1) goto label_0x0fdf5c;
    goto label_0x0fdf94;

label_0x0fdf5c: ;
    r2 = [self hibernated];
    if ((r2 & 1)) goto label_0x0fdf94;
    self->_webReady = 0;
    r3 = [webViewWebContentProcessDidTerminate setNavigationDelegate:0];
    r4 = [webViewWebContentProcessDidTerminate removeFromSuperview];
    r5 = [self setWebView:0];
    r6 = [self mountWebViewIfNeeded];

label_0x0fdf94: ;
    return;
}

// [0x0fdfa0..0x0feee8]
- (void)userContentController:(id)userContentController didReceiveScriptMessage:(id)didReceiveScriptMessage {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178;
    DYVal local_0x18, local_0x40, local_0x80, local_0xa8, local_0xb0;
    DYVal stack_chk_guard, v0, v2, v8;
    double d8 = 0.0;
    r1 = [didReceiveScriptMessage webView];
    r2 = [self webView];
    if (r1 == r2) goto label_0x0fdff8;
    goto label_0x0fe4d0;

label_0x0fdff8: ;
    r3 = [self hibernated];
    if ((r3 & 1)) goto label_0x0fe4d0;
    r4 = [didReceiveScriptMessage body];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x0fe048;
    r7 = [didReceiveScriptMessage body];
    goto label_0x0fe04c;
    r8 = [didReceiveScriptMessage name];
    r9 = [(id)r8 isEqualToString:@"tkksMusic"];
    if (!r9) goto label_0x0fe098;
    r10 = [TKKSMusicPlayerBridge shared];
    r11 = [(id)r10 updateStateFromDictionary:NSDictionary0__struct];
    goto label_0x0fe4cc;

label_0x0fe098: ;
    r12 = [NSDictionary0__struct objectForKeyedSubscript:@"action"];
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"action");
    if (!(r14 & 1)) goto label_0x0fe0e4;
    r15 = [NSDictionary0__struct objectForKeyedSubscript:@"action"];
    goto label_0x0fe138;

label_0x0fe0e4: ;
    r16 = [NSDictionary0__struct objectForKeyedSubscript:@"type"];
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, @"type");
    if (!(r18 & 1)) goto label_0x0fe12c;
    r19 = [NSDictionary0__struct objectForKeyedSubscript:@"type"];
    goto label_0x0fe134;

label_0x0fe12c: ;
    r20 = [didReceiveScriptMessage body];
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x0fe1e4;
    r23 = [didReceiveScriptMessage body];
    r24 = [(id)r23 isEqual:@"refreshDaily"];
    if (!(r24 & 1)) goto label_0x0fe18c;
    goto label_0x0fe1cc;

label_0x0fe18c: ;
    r25 = [didReceiveScriptMessage body];
    r26 = [(id)r25 isEqual:@"postDaily"];
    if (!(r26 & 1)) goto label_0x0fe1e8;

label_0x0fe1cc: ;
    r27 = [didReceiveScriptMessage body];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x0fe4c8;
    r29 = [(id)r27 isEqualToString:@"__tkksDelivered"];
    if (!r29) goto label_0x0fe2bc;
    r30 = [didReceiveScriptMessage frameInfo];
    r31 = [(id)r30 isMainFrame];
    if (!(r31 & 1)) goto label_0x0fe4c0;
    r32 = [self pendingDailyTargets];
    if (!r32) goto label_0x0fe4c0;
    r33 = [NSDictionary0__struct objectForKeyedSubscript:@"seq"];
    r34 = [NSNumber class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r34, @"seq");
    if (!(r35 & 1)) goto label_0x0fe4e8;
    r36 = [NSDictionary0__struct objectForKeyedSubscript:@"seq"];
    r37 = [(id)r36 unsignedIntegerValue];
    r38 = [self dailyDelivery];
    if (r37 != r38) goto label_0x0fe4c8;
    r39 = [self finishDailyDelivery:1];
    goto label_0x0fe4c8;

label_0x0fe2bc: ;
    r40 = [(id)r27 isEqualToString:@"__tkksPickFile"];
    if (!r40) goto label_0x0fe38c;
    r41 = [NSDictionary0__struct objectForKeyedSubscript:@"multiple"];
    r42 = [(id)r41 boolValue];
    r43 = hook_or_fn_0x0ff1cc(self, @"multiple");
    *&local_0xa8 = /* weak */ self;
    r44 = [TKKSCardMediaServer shared];
    r45 = [(id)r44 pickMediaForInstanceId:self->_instanceId multiple:r42 fromViewController:r43 completion:&local_0x80];

label_0x0fe384: ;
    goto label_0x0fe4c8;

label_0x0fe38c: ;
    r46 = [(id)r27 isEqualToString:@"setHeight"];
    if ((r46 & 1)) goto label_0x0fe3ac;
    r47 = [(id)r27 isEqualToString:@"__tkksAutoHeight"];
    if (!r47) goto label_0x0fe4fc;

label_0x0fe3ac: ;
    r48 = [(id)r27 isEqualToString:@"setHeight"];
    if (!r48) goto label_0x0fe3d0;
    self->_instanceId->_hasExplicitCardHeight = 1;
    goto label_0x0fe3d8;

label_0x0fe3d0: ;
    if ((self->_instanceId[v8] & 1)) goto label_0x0fe4c8;

label_0x0fe3d8: ;
    r49 = [NSDictionary0__struct objectForKeyedSubscript:@"height"];
    r50 = DY_SDK_CALL(objc_opt_respondsToSelector, r49, @selector(doubleValue), @"height");
    if (!(r50 & 1)) goto label_0x0fe4c0;
    r51 = [NSDictionary0__struct objectForKeyedSubscript:@"height"];
    r52 = [(id)r51 doubleValue];
    if (d8 < 48) goto label_0x0fe4c8;
    r53 = [self->_instanceId->_webView scrollView];
    r54 = [(id)r53 setScrollEnabled:(d8 > 1200)];
    if (self->_instanceId->_preferredHeight <= 2) goto label_0x0fe4c8;
    self->_instanceId->_preferredHeight = d8;
    r55 = [self->_instanceId onPreferredHeightChanged];
    if (!r55) goto label_0x0fe4c8;
    r56 = [self->_instanceId onPreferredHeightChanged];
    (r56[0x10])(r56, @selector(doubleValue), (d8 > 1200));
    return;

label_0x0fe4b8: ;
    goto label_0x0fe4c4;

label_0x0fe4c0: ;

label_0x0fe4c4: ;
    if ((*stack_chk_guard) != v8) goto label_0x0fece0;
    return;
    goto label_0x0fe4c8;

label_0x0fe4fc: ;
    r57 = [0x87db4c isEqualToString:@"cardGlassMode"];
    if (!r57) goto label_0x0fe558;
    r58 = [NSDictionary0__struct objectForKeyedSubscript:@"enabled"];
    if (!r58) goto label_0x0fe630;
    r59 = [NSDictionary0__struct objectForKeyedSubscript:@"enabled"];
    r60 = [(id)r59 boolValue];
    goto label_0x0fe634;

label_0x0fe558: ;
    r61 = [0x87db4c isEqualToString:@"cardSaveState"];
    if (!r61) goto label_0x0fe5b4;
    r62 = [NSDictionary0__struct objectForKeyedSubscript:@"state"];
    r63 = [r38[0xc18] class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r62, r63, @"state");
    if (!(r64 & 1)) goto label_0x0fe674;
    r65 = [NSDictionary0__struct objectForKeyedSubscript:@"state"];
    goto label_0x0fe8e4;

label_0x0fe5b4: ;
    r66 = [0x87db4c isEqualToString:@"openChat"];
    if ((r66 & 1)) goto label_0x0fe5e4;
    r67 = [0x87db4c isEqualToString:@"openFriend"];
    if ((r67 & 1)) goto label_0x0fe5e4;
    r68 = [0x87db4c isEqualToString:@"orbitOpen"];
    if (!r68) goto label_0x0fe7a4;

label_0x0fe5e4: ;
    r69 = [NSDictionary0__struct objectForKeyedSubscript:@"sid"];
    r70 = [0 class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, r69, r70, @"sid");
    if (!(r71 & 1)) goto label_0x0fe6f4;
    r72 = [NSDictionary0__struct objectForKeyedSubscript:@"sid"];
    goto label_0x0fe738;

label_0x0fe630: ;
    r73 = [TKKSUnifiedCardStore shared];
    r74 = [(id)r73 setGlassMode:1 forInstanceId:r56->_instanceId];
    r75 = [(id)r56 applyGlassMode:1];
    goto label_0x0fe4c8;

label_0x0fe674: ;
    r76 = [NSDictionary0__struct objectForKeyedSubscript:@"text"];
    r77 = [0 class];
    r78 = DY_SDK_CALL(objc_opt_isKindOfClass, r76, r77, @"text");
    if (!(r78 & 1)) goto label_0x0fe4c8;
    r79 = [NSDictionary0__struct objectForKeyedSubscript:@"text"];
    r80 = [(id)r79 dataUsingEncoding:4];
    if (!r80) goto label_0x0fe8b8;
    r81 = [NSJSONSerialization JSONObjectWithData:r80 options:0 error:0];
    goto label_0x0fe8bc;
    r82 = [NSDictionary0__struct objectForKeyedSubscript:@"id"];
    r83 = [0 class];
    r84 = DY_SDK_CALL(objc_opt_isKindOfClass, r82, r83, @"id", 0);
    if (!(r84 & 1)) goto label_0x0fe72c;
    r85 = [NSDictionary0__struct objectForKeyedSubscript:@"id"];
    goto label_0x0fe734;

label_0x0fe72c: ;
    r86 = [TKKSCardDataBus shared];
    r87 = [(id)r86 chatItemForSid:@""];
    if (!r87) goto label_0x0fe798;
    r88 = [(id)r56 onOpenChatItem];
    if (!r88) goto label_0x0fe798;
    r89 = [(id)r56 onOpenChatItem];
    (r89[0x10])(r89, r87, @"");
    return;
    goto label_0x0fe384;

label_0x0fe7a4: ;
    r90 = [(id)r88 isEqualToString:@"openDaily"];
    if (!r90) goto label_0x0fe91c;
    r91 = [@[@"id", @"uid", @"sid", @"text", @"payload"] countByEnumeratingWithState:&local_0x40 objects:&local_0xb0 count:16];
    if (!r91) goto label_0x0fe884;

label_0x0fe7e0: ;
    if ((*v8) == (*v8)) goto label_0x0fe7f8;
    r92 = DY_SDK_CALL(objc_enumerationMutation, @[@"id", @"uid", @"sid", @"text", @"payload"]);

label_0x0fe7f8: ;
    r93 = [NSDictionary0__struct objectForKeyedSubscript:v8[0]];
    r94 = [NSNumber class];
    r95 = DY_SDK_CALL(objc_opt_isKindOfClass, r93, r94, v8[0]);
    if (!(r95 & 1)) goto label_0x0fe844;
    r96 = [(id)r93 stringValue];

label_0x0fe844: ;
    r97 = [0 class];
    r98 = DY_SDK_CALL(objc_opt_isKindOfClass, r96, r97);
    if (!(r98 & 1)) goto label_0x0fe860;
    r99 = [(id)r96 length];
    if (r99) goto label_0x0fe888;
    if ((0 + 1) < r91) goto label_0x0fe7e4;
    r100 = [@[@"id", @"uid", @"sid", @"text", @"payload"] countByEnumeratingWithState:&local_0x40 objects:&local_0xb0 count:16];
    if (r100) goto label_0x0fe7e0;

label_0x0fe884: ;
    r101 = [0 length];
    if (!r101) goto label_0x0fe9d4;
    r102 = [(id)r89 displayedDailyTargets];
    r103 = [(id)r102 objectForKeyedSubscript:0];
    goto label_0x0fe9d8;

label_0x0fe8b8: ;
    r104 = [(*v8)[0xc18] class];
    r105 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r104);
    if (!(r105 & 1)) goto label_0x0fe8d4;
    goto label_0x0fe8d8;

label_0x0fe8d4: ;

label_0x0fe8e4: ;
    if (!0) goto label_0x0fe4c8;
    r106 = [TKKSUnifiedCardStore shared];
    r107 = [(id)r106 saveCardState:0 forInstanceId:r89->_instanceId];
    goto label_0x0fe4c4;

label_0x0fe91c: ;
    r108 = [(id)r88 isEqualToString:@"postDaily"];
    if (!r108) goto label_0x0fe968;
    r109 = [(id)r89 displayedDailyTargets];
    r110 = [(id)r109 objectForKeyedSubscript:@"daily:create"];
    if (!r110) goto label_0x0feb04;
    goto label_0x0feb28;

label_0x0fe968: ;
    r111 = [(id)r88 isEqualToString:@"loadAllFriends"];
    if (!r111) goto label_0x0feacc;
    r112 = NSNotificationCenter.defaultCenter;
    r113 = [(id)r112 postNotificationName:@"TKKSCardRequestLoadAllFriendsNotification" object:0];
    r114 = [(id)r89 onRequestRefresh];
    if (!r114) goto label_0x0fe4c8;
    r115 = [(id)r89 onRequestRefresh];
    (r115[0x10])(r115, @"TKKSCardRequestLoadAllFriendsNotification", 0);
    return;
    goto label_0x0fe4b8;

label_0x0fe9d4: ;

label_0x0fe9d8: ;
    r116 = [NSDictionary0__struct objectForKeyedSubscript:@"uid"];
    r117 = [0 class];
    r118 = DY_SDK_CALL(objc_opt_isKindOfClass, r116, r117, @"uid");
    if (!(r118 & 1)) goto label_0x0fea28;
    r119 = [NSDictionary0__struct objectForKeyedSubscript:@"uid"];
    goto label_0x0fea2c;

label_0x0fea28: ;
    r120 = [0 length];
    if (!r120) goto label_0x0fea88;
    r121 = [(id)r114 hasPrefix:@"sky:"];
    if (!r121) goto label_0x0fea88;
    r122 = [0 uid];
    r123 = [(id)r122 isEqualToString:0];
    if ((r123 & 1)) goto label_0x0fea84;
    r124 = [0 identifier];
    r125 = [(id)r124 isEqualToString:0];
    if (!(r125 & 1)) goto label_0x0febbc;

label_0x0fea88: ;
    if (!0) goto label_0x0fec00;
    r126 = [(id)r115 onOpenDailyItem];
    if (((r126 == 0) & 1)) goto label_0x0fec00;
    r127 = [(id)r115 onOpenDailyItem];
    (r127[0x10])(r127, 0);
    return;
    goto label_0x0fec24;

label_0x0feacc: ;
    r128 = [(id)r88 isEqualToString:@"refreshDaily"];
    if (!r128) goto label_0x0feb74;
    r129 = NSNotificationCenter.defaultCenter;
    r130 = [(id)r129 postNotificationName:@"TKKSCardRequestDailyRefreshNotification" object:r127];
    r131 = [(id)r127 pushLatestDataFromBus];
    goto label_0x0fec34;
    r132 = [TKKSCardDataBus shared];
    r133 = [(id)r132 dailyCreationItem];
    r134 = [(id)r127 onOpenDailyItem];
    if (!r134) goto label_0x0feb68;
    r135 = [(id)r127 onOpenDailyItem];
    r136 = (r135[0x10])(r135, r133, @"TKKSCardRequestDailyRefreshNotification", r127);

label_0x0feb68: ;

label_0x0feb6c: ;
    goto label_0x0fec34;

label_0x0feb74: ;
    r137 = [(id)r88 isEqualToString:@"selectGroup"];
    if (!r137) goto label_0x0fec3c;
    r138 = [NSDictionary0__struct objectForKeyedSubscript:@"id"];
    r139 = [(r126 == 0)[0xb88] class];
    r140 = DY_SDK_CALL(objc_opt_isKindOfClass, r138, r139, @"id");
    if (!(r140 & 1)) goto label_0x0fec78;
    r141 = [NSDictionary0__struct objectForKeyedSubscript:@"id"];
    goto label_0x0fec80;

label_0x0febbc: ;
    r142 = [(id)r138 displayedDailyTargets];
    r143 = [(id)r142 objectForKeyedSubscript:0];
    if (((r134 == r143) & 1)) goto label_0x0fea88;
    r144 = NSNotificationCenter.defaultCenter;
    r145 = [(id)r144 postNotificationName:@"TKKSCardRequestDailyRefreshNotification" object:r138];
    r146 = [(id)r138 pushLatestDataFromBus];

label_0x0fec34: ;
    goto label_0x0fe4c8;

label_0x0fec3c: ;
    r147 = [(id)r88 isEqualToString:@"addGroup"];
    if (!r147) goto label_0x0feca0;
    r148 = [TKKSCardDataBus shared];
    r149 = hook_or_fn_0x0ff1cc(r138, @"addGroup");
    r150 = [(id)r148 presentAddGroupAlertFromViewController:r149];
    goto label_0x0feb64;

label_0x0fec78: ;
    r151 = [TKKSCardDataBus shared];
    r152 = [(id)r151 selectGroupId:@"all"];
    goto label_0x0feb64;

label_0x0feca0: ;
    r153 = [(id)r88 isEqualToString:@"toggleNativeGroups"];
    if (!r153) goto label_0x0fece4;
    r154 = [TKKSConfig shared];
    r155 = [(id)r154 hideBuiltinMessageGroups];
    r156 = [(id)r154 setHideBuiltinMessageGroups:@"toggleNativeGroups"];

label_0x0fecd8: ;
    goto label_0x0feb6c;

label_0x0fece0: ;

label_0x0fece4: ;
    r157 = [(id)r88 isEqualToString:@"orbitPick"];
    if (!r157) goto label_0x0fed20;
    r158 = [TKKSCardDataBus shared];
    r159 = hook_or_fn_0x0ff1cc(r154, @"orbitPick");
    r160 = [(id)r158 presentOrbitPickerFromViewController:r159];
    goto label_0x0feb64;

label_0x0fed20: ;
    r161 = [(id)r88 isEqualToString:@"pickRightFriend"];
    if (!r161) goto label_0x0fedb4;
    *&local_0xa8 = /* weak */ r159;
    r162 = [TKKSCardDataBus shared];
    r163 = hook_or_fn_0x0ff1cc(r159, r159, @"pickRightFriend");
    r164 = [(id)r162 presentFriendPickerFromViewController:r163 title:@"选择关联好友" completion:&local_0x18];
    goto label_0x0fec34;

label_0x0fedb4: ;
    r165 = [(id)r88 isEqualToString:@"musicToggle"];
    if (!r165) goto label_0x0fede4;
    r166 = [TKKSMusicPlayerBridge shared];
    goto label_0x0fee70;

label_0x0fede4: ;
    r167 = [(id)r88 isEqualToString:@"musicNext"];
    if (!r167) goto label_0x0fee14;
    r168 = [TKKSMusicPlayerBridge shared];
    goto label_0x0fee70;

label_0x0fee14: ;
    r169 = [(id)r88 isEqualToString:@"musicPrev"];
    if (!r169) goto label_0x0fee44;
    r170 = [TKKSMusicPlayerBridge shared];
    goto label_0x0fee70;

label_0x0fee44: ;
    r171 = [(id)r88 isEqualToString:@"musicOpenList"];
    if (!r171) goto label_0x0fee78;
    r172 = [TKKSMusicPlayerBridge shared];

label_0x0fee70: ;
    r173 = [(id)v0 dispatchCommand:v2];
    goto label_0x0fecd8;

label_0x0fee78: ;
    r174 = [(id)r88 isEqualToString:@"playWoodenFish"];
    if (!r174) goto label_0x0fe4c8;
    r175 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r176 = [(id)r175 impactOccurred];
    r177 = DY_SDK_CALL(AudioServicesPlaySystemSound, 0x450, 1);
    goto label_0x0fe4c8;
    goto label_0x0feec0;
    goto label_0x0feee4;
    goto label_0x0feed8;
    goto label_0x0feee4;
    r178 = __Unwind_Resume(&local_0xa8, 1);

label_0x0fe048: ;
label_0x0fe04c: ;
label_0x0fe134: ;
label_0x0fe138: ;
label_0x0fe1e4: ;
label_0x0fe1e8: ;
label_0x0fe4c8: ;
label_0x0fe4cc: ;
label_0x0fe4d0: ;
label_0x0fe4e8: ;
label_0x0fe634: ;
label_0x0fe6f4: ;
label_0x0fe734: ;
label_0x0fe738: ;
label_0x0fe798: ;
label_0x0fe7e4: ;
label_0x0fe860: ;
label_0x0fe888: ;
label_0x0fe8bc: ;
label_0x0fe8d8: ;
label_0x0fea2c: ;
label_0x0fea84: ;
label_0x0feb04: ;
label_0x0feb28: ;
label_0x0feb64: ;
label_0x0fec00: ;
label_0x0fec24: ;
label_0x0fec80: ;
label_0x0feec0: ;
label_0x0feed8: ;
label_0x0feee4: ;
    return;
}

// [0x0feee8..0x0feef4]
- (id)instanceId {
    return self->_instanceId;
}

// [0x0feef4..0x0fef00]
- (void)setInstanceId:(id)instanceId {
    self->_instanceId = instanceId;
    return;
}

// [0x0fef00..0x0fef0c]
- (id)cardId {
    return self->_cardId;
}

// [0x0fef0c..0x0fef18]
- (void)setCardId:(id)cardId {
    self->_cardId = cardId;
    return;
}

// [0x0fef18..0x0fef24]
- (double)preferredHeight {
    return self->_preferredHeight;
}

// [0x0fef24..0x0fef30]
- (void)setPreferredHeight:(double)preferredHeight {
    self->_preferredHeight = preferredHeight;
    return;
}

// [0x0fef30..0x0fef3c]
- (id /* block */)onPreferredHeightChanged {
    return self->_onPreferredHeightChanged;
}

// [0x0fef3c..0x0fef48]
- (void)setOnPreferredHeightChanged:(id /* block */)onPreferredHeightChanged {
    self->_onPreferredHeightChanged = onPreferredHeightChanged;
    return;
}

// [0x0fef48..0x0fef54]
- (id /* block */)onOpenChatItem {
    return self->_onOpenChatItem;
}

// [0x0fef54..0x0fef60]
- (void)setOnOpenChatItem:(id /* block */)onOpenChatItem {
    self->_onOpenChatItem = onOpenChatItem;
    return;
}

// [0x0fef60..0x0fef6c]
- (id /* block */)onOpenDailyItem {
    return self->_onOpenDailyItem;
}

// [0x0fef6c..0x0fef78]
- (void)setOnOpenDailyItem:(id /* block */)onOpenDailyItem {
    self->_onOpenDailyItem = onOpenDailyItem;
    return;
}

// [0x0fef78..0x0fef84]
- (id /* block */)onRequestRefresh {
    return self->_onRequestRefresh;
}

// [0x0fef84..0x0fef90]
- (void)setOnRequestRefresh:(id /* block */)onRequestRefresh {
    self->_onRequestRefresh = onRequestRefresh;
    return;
}

// [0x0fef90..0x0fef9c]
- (BOOL)isPrimaryInstance {
    return self->_isPrimaryInstance;
}

// [0x0fef9c..0x0fefa8]
- (void)setIsPrimaryInstance:(BOOL)isPrimaryInstance {
    self->_isPrimaryInstance = isPrimaryInstance;
    return;
}

// [0x0fefa8..0x0fefb4]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x0fefb4..0x0fefc0]
- (void)setGlassMode:(BOOL)glassMode {
    self->_glassMode = glassMode;
    return;
}

// [0x0fefc0..0x0fefcc]
- (BOOL)needsGyro {
    return self->_needsGyro;
}

// [0x0fefcc..0x0fefd8]
- (void)setNeedsGyro:(BOOL)needsGyro {
    self->_needsGyro = needsGyro;
    return;
}

// [0x0fefd8..0x0fefe4]
- (BOOL)visibleOnScreen {
    return self->_visibleOnScreen;
}

// [0x0fefe4..0x0feff0]
- (void)setVisibleOnScreen:(BOOL)visibleOnScreen {
    self->_visibleOnScreen = visibleOnScreen;
    return;
}

// [0x0feff0..0x0feffc]
- (BOOL)webReady {
    return self->_webReady;
}

// [0x0feffc..0x0ff008]
- (void)setWebReady:(BOOL)webReady {
    self->_webReady = webReady;
    return;
}

// [0x0ff008..0x0ff014]
- (BOOL)hibernated {
    return self->_hibernated;
}

// [0x0ff014..0x0ff020]
- (void)setHibernated:(BOOL)hibernated {
    self->_hibernated = hibernated;
    return;
}

// [0x0ff020..0x0ff02c]
- (BOOL)hasExplicitCardHeight {
    return self->_hasExplicitCardHeight;
}

// [0x0ff02c..0x0ff038]
- (void)setHasExplicitCardHeight:(BOOL)hasExplicitCardHeight {
    self->_hasExplicitCardHeight = hasExplicitCardHeight;
    return;
}

// [0x0ff038..0x0ff044]
- (id)glassBackdrop {
    return self->_glassBackdrop;
}

// [0x0ff044..0x0ff070]
- (void)setGlassBackdrop:(id)glassBackdrop {
    self->_glassBackdrop = glassBackdrop;
    return;
}

// [0x0ff070..0x0ff07c]
- (id)webView {
    return self->_webView;
}

// [0x0ff07c..0x0ff0a8]
- (void)setWebView:(id)webView {
    self->_webView = webView;
    return;
}

// [0x0ff0a8..0x0ff0b4]
- (id)snapshotView {
    return self->_snapshotView;
}

// [0x0ff0b4..0x0ff0e0]
- (void)setSnapshotView:(id)snapshotView {
    self->_snapshotView = snapshotView;
    return;
}

// [0x0ff0e0..0x0ff0ec]
- (id)busObserver {
    return self->_busObserver;
}

// [0x0ff0ec..0x0ff118]
- (void)setBusObserver:(id)busObserver {
    self->_busObserver = busObserver;
    return;
}

// [0x0ff118..0x0ff124]
- (id)displayedDailyTargets {
    return self->_displayedDailyTargets;
}

// [0x0ff124..0x0ff130]
- (void)setDisplayedDailyTargets:(id)displayedDailyTargets {
    self->_displayedDailyTargets = displayedDailyTargets;
    return;
}

// [0x0ff130..0x0ff13c]
- (id)pendingDailyTargets {
    return self->_pendingDailyTargets;
}

// [0x0ff13c..0x0ff148]
- (void)setPendingDailyTargets:(id)pendingDailyTargets {
    self->_pendingDailyTargets = pendingDailyTargets;
    return;
}

// [0x0ff148..0x0ff154]
- (NSUInteger)dailyDelivery {
    return self->_dailyDelivery;
}

// [0x0ff154..0x0ff160]
- (void)setDailyDelivery:(NSUInteger)dailyDelivery {
    self->_dailyDelivery = dailyDelivery;
    return;
}

// [0x0ff160..0x0ff16c]
- (BOOL)hasWaitingPayload {
    return self->_hasWaitingPayload;
}

// [0x0ff16c..0x0ff178]
- (void)setHasWaitingPayload:(BOOL)hasWaitingPayload {
    self->_hasWaitingPayload = hasWaitingPayload;
    return;
}

// [0x0ff178..0x0ff1cc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
