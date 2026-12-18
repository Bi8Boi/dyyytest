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
    r1 = DYMsg(DYMsg(objc_getClass("TKKSCardRuntimePool"), @selector(alloc)), @selector(init));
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
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if ((r2 & 1)) goto label_0x0ff3e0;
    r3 = DYMsg(arg0, @selector(nextResponder));
    if (r3) goto label_0x0ff1f4;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(connectedScenes));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r6) goto label_0x0ff3dc;

label_0x0ff264: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ff274;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x0ff298;
    r10 = DYMsg((*DYVal(v8))[0], @selector(activationState));
    if (!r10) goto label_0x0ff2b4;
    if ((0 + 1) < r6) goto label_0x0ff268;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r11) goto label_0x0ff264;
    goto label_0x0ff3dc;

label_0x0ff2b4: ;
    r12 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r13 = DYMsg(r12, @selector(firstObject));
    r14 = DYMsg(r13, @selector(rootViewController));
    r15 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r16) goto label_0x0ff374;

label_0x0ff30c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ff31c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if (!r18) goto label_0x0ff340;
    r19 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (r19) goto label_0x0ff35c;
    if ((0 + 1) < r16) goto label_0x0ff310;
    r20 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r20) goto label_0x0ff30c;
    goto label_0x0ff374;

label_0x0ff35c: ;
    r21 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));

label_0x0ff37c: ;
    r22 = DYMsg(r21, @selector(presentedViewController));
    if (!r22) goto label_0x0ff3d8;
    r23 = DYMsg(r21, @selector(presentedViewController));
    r24 = DYMsg(r23, @selector(isBeingDismissed));
    if ((r24 & 1)) goto label_0x0ff3d8;
    if (0 > 9) goto label_0x0ff3d8;
    r25 = DYMsg(r21, @selector(presentedViewController));
    goto label_0x0ff37c;
    if (stack_chk_guard != v8) goto label_0x0ff3f8;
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
    r1 = DYMsg(arg1, @selector(count));
    if (!r1) goto label_0x0ff4d0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(webView));
    if (!r2) goto label_0x0ff4d0;
    r3 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), arg1, 0, 0);
    if (!r3) goto label_0x0ff474;
    r4 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r3, 4);
    goto label_0x0ff47c;

label_0x0ff474: ;

label_0x0ff47c: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"if(window.__tkksDeliverPickedMedia){window.__tkksDeliverPickedMedia(%@);}");
    r6 = DYMsg(*(arg0 + 0x20), @selector(webView));
    r7 = DYMsg(r6, @selector(evaluateJavaScript:completionHandler:), r5, 0);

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardWebSlotView")), @selector(initWithFrame:), CGRectMake(instanceId, cardId, isPrimaryInstance, initialHeight));
    if (!r1) goto label_0x0fd174;
    r2 = DYMsg(instanceId, @selector(copy));
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_instanceId = r2;
    r3 = DYMsg(cardId, @selector(copy));
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_cardId = r3;
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_isPrimaryInstance = isPrimaryInstance;
    r4 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r5 = DYMsg(r4, @selector(metaForCardId:), cardId);
    if (d8 >= 40) goto label_0x0fcf48;
    if (!r5) goto label_0x0fcf40;
    r6 = DYMsg(r5, @selector(defaultHeight));
    goto label_0x0fcf48;

label_0x0fcf40: ;

label_0x0fcf48: ;
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_preferredHeight = d8;
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_glassMode = initialHeight;
    if (!r5) goto label_0x0fcfbc;
    r7 = DYMsg(r5, @selector(gyro));
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_needsGyro = r7;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r1, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r5, @selector(cornerRadius));
    if (d0 < 6) goto label_0x0fcfec;
    r11 = DYMsg(r5, @selector(cornerRadius));
    goto label_0x0fcfec;

label_0x0fcfbc: ;
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_needsGyro = 0;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r1, @selector(setBackgroundColor:), r12);

label_0x0fcfec: ;
    r14 = DYMsg(r1, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), d0);
    r16 = DYMsg(r1, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r18 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r19 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), 1, v3);
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_glassBackdrop = r19;
    r20 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_glassBackdrop, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_glassBackdrop, @selector(setHidden:), 0);
    r22 = DYMsg(r1, @selector(addSubview:), ((TKKSCardWebSlotView *)(id)DYVal(r1))->_glassBackdrop);
    r23 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView = r23;
    r24 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView, @selector(setContentMode:), 0);
    r25 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), d0);
    r27 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r29 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView, @selector(setClipsToBounds:), 1);
    r30 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView, @selector(setHidden:), 1);
    r31 = DYMsg(r1, @selector(addSubview:), ((TKKSCardWebSlotView *)(id)DYVal(r1))->_snapshotView);
    *&local_0x28 = /* weak */ r1;
    r32 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r33 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r34 = DYMsg(r32, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSCardDataBusDidUpdateNotification", 0, r33, &local_0x0);
    ((TKKSCardWebSlotView *)(id)DYVal(r1))->_busObserver = r34;
    r35 = DYMsg(r1, @selector(mountWebViewIfNeeded));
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
    r1 = DYMsg(self, @selector(teardown));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardWebSlotView")), @selector(dealloc));
    return;
}

// [0x0fd1ec..0x0fd318]
- (void)teardown {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!self->_busObserver) goto label_0x0fd230;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self->_busObserver);
    self->_busObserver = 0;
    r3 = DYMsg(objc_getClass("TKKSCardRuntimePool"), @selector(shared));
    r4 = DYMsg(r3, @selector(unregisterSlot:), self);
    if (!self->_webView) goto label_0x0fd2d8;
    r5 = DYMsg(self->_webView, @selector(configuration));
    r6 = DYMsg(r5, @selector(userContentController));
    r7 = DYMsg(r6, @selector(removeScriptMessageHandlerForName:), @"tukiAction");
    r8 = DYMsg(self->_webView, @selector(configuration));
    r9 = DYMsg(r8, @selector(userContentController));
    r10 = DYMsg(r9, @selector(removeScriptMessageHandlerForName:), @"tkksMusic");
    r11 = DYMsg(self->_webView, @selector(setNavigationDelegate:), 0);
    r12 = DYMsg(self->_webView, @selector(removeFromSuperview));
    self->_webView = 0;

label_0x0fd2d8: ;
    self->_webReady = 0;
    r13 = DYMsg(self, @selector(dailyDelivery));
    r14 = DYMsg(self, @selector(setDailyDelivery:), (r13 + 1));
    r15 = DYMsg(self, @selector(setDisplayedDailyTargets:), 0);
    r16 = DYMsg(self, @selector(setPendingDailyTargets:), 0);
    DYMsg(self, @selector(setHasWaitingPayload:), 0);
    return;

label_0x0fd230: ;
    return;
}

// [0x0fd318..0x0fd4f0]
- (id)bootstrapJavaScript {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r2 = DYMsg(r1, @selector(dailyById));
    r3 = DYMsg(self, @selector(setDisplayedDailyTargets:), r2);
    r4 = DYMsg(self, @selector(setPendingDailyTargets:), 0);
    r5 = DYMsg(self, @selector(setHasWaitingPayload:), 0);
    r6 = DYMsg(self, @selector(dailyDelivery));
    r7 = DYMsg(self, @selector(setDailyDelivery:), (r6 + 1));
    r8 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r9 = DYMsg(r8, @selector(cardStateForInstanceId:), self->_instanceId);
    r10 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r11 = DYMsg(r10, @selector(payloadDictionaryForInstanceId:cardState:glassMode:), self->_instanceId, r9, self->_glassMode);
    r12 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r11, 0, 0);
    if (!r12) goto label_0x0fd418;
    r13 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r12, 4);
    goto label_0x0fd420;

label_0x0fd418: ;

label_0x0fd420: ;
    r14 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    if ((self->_isPrimaryInstance & 1)) goto label_0x0fd45c;
    r15 = DYMsg(r14, @selector(appendFormat:), @"(function(){var p='tkks_%@__';try{var g=Storage.prototype.getItem,s=Storage.prototype.setItem,r=Storage.prototype.removeItem;Storage.prototype.getItem=function(k){return g.call(this,p+k);};Storage.prototype.setItem=function(k,v){return s.call(this,p+k,v);};Storage.prototype.removeItem=function(k){return r.call(this,p+k);};}catch(e){}})();\n");

label_0x0fd45c: ;
    r16 = DYMsg(r14, @selector(appendFormat:), @"window.TUKI_DATA = %@;\n");
    r17 = DYMsg(@{@"tuki_daily_live_ticker": @".lt-av", @"tuki_daily_polaroid_line": @".pd", @"tuki_daily_pulse_radar": @".r-node", @"tuki_daily_story_cards": @".sc", @"tuki_daily_vinyl_stories": @".v-item"}, @selector(objectForKeyedSubscript:), self->_cardId);
    if (!r17) goto label_0x0fd4a4;
    r18 = DYMsg(r14, @selector(appendFormat:), @"(function(selector){const bindings=new WeakMap();function DYCallSDK(bind){const items=window.TUKI_DATA?.daily?.items;if(!Array.isArray(items))return;const byImage=new Map();for(const item of items){if(!item.avatarUrl||item.isSelf||!item.actionId)continue;byImage.set(item.avatarUrl,byImage.has(item.avatarUrl)?null:item.actionId);}for(const node of document.querySelectorAll(selector)){const src=node.querySelector('img')?.getAttribute('src');if(!src||bindings.get(node)?.src===src)continue;const id=byImage.get(src);if(id)bindings.set(node,{src,id});}}document.addEventListener('DOMContentLoaded',function(){DYCallSDK(bind);new MutationObserver(bind).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:['src']});});document.addEventListener('click',function(e){const node=e.target.closest?.(selector);if(!node)return;const hit=bindings.get(node);if(!hit||hit.src!==node.querySelector('img')?.getAttribute('src'))return;e.stopImmediatePropagation();window.webkit.messageHandlers.tukiAction.postMessage({action:'openDaily',id:hit.id});},true);})('%@');");

label_0x0fd4a4: ;
    r19 = DYMsg(self->_cardId, @selector(isEqualToString:), @"tuki_daily_lens_dock");
    if (!r19) goto label_0x0fd4c4;
    r20 = DYMsg(r14, @selector(appendString:), @"(function(){const bound=new WeakMap();function bindRow(){const row=document.getElementById('ldRow'),items=window.TUKI_DATA?.daily?.items;if(!row||!Array.isArray(items)||items.length!==row.children.length)return;Array.from(row.children).forEach(function(el,i){if(bound.has(el))return;const src=el.querySelector('img')?.getAttribute('src');const entry=items[i];if(!entry?.id)return;if(src&&src!==entry.avatarUrl)return;bound.set(el,{id:entry.actionId||entry.id,isSelf:entry.isSelf});});}document.addEventListener('DOMContentLoaded',function(){const row=document.getElementById('ldRow');if(!row)return;bindRow();new MutationObserver(bindRow).observe(row,{childList:true});});document.addEventListener('click',function(e){const el=e.target.closest('#ldRow > .ld-item');if(!el)return;const item=bound.get(el);if(!item)return;e.stopImmediatePropagation();window.webkit.messageHandlers.tukiAction.postMessage(item.isSelf?{action:'postDaily'}:{action:'openDaily',id:item.id});},true);})();");

label_0x0fd4c4: ;
    r21 = DYMsg(r14, @selector(appendString:), @"(function(){\n  window.__tkksPendingFileInput = null;\n  document.addEventListener('click', function(ev){\n    var el = ev.target;\n    if (!el) return;\n    var inp = (el.tagName === 'INPUT' && el.type === 'file') ? el : null;\n    if (!inp && el.closest) {\n      var lb = el.closest('label');\n      if (lb) {\n        inp = lb.htmlFor ? document.getElementById(lb.htmlFor) : lb.querySelector('input[type=file]');\n        if (inp && inp.type !== 'file') inp = null;\n      }\n    }\n    if (!inp) return;\n    ev.preventDefault(); ev.stopPropagation();\n    window.__tkksPendingFileInput = inp;\n    try {\n      window.webkit.messageHandlers.tukiAction.postMessage({action:'__tkksPickFile', multiple: !!inp.multiple});\n    } catch(e){}\n  }, true);\n  window.__tkksDeliverPickedMedia = async function(items){\n    var inp = window.__tkksPendingFileInput;\n    window.__tkksPendingFileInput = null;\n    if (!inp || !items || !items.length) return;\n    try {\n      var dt = new DataTransfer();\n      for (var i = 0; i < items.length; i++) {\n        var it = items[i];\n        var resp = await fetch(it.url);\n        var blob = await resp.blob();\n        var f = new File([blob], it.name || ('photo_'+i+'.jpg'), {type: it.mime || 'image/jpeg'});\n        dt.items.add(f);\n      }\n      inp.files = dt.files;\n      inp.dispatchEvent(new Event('input', {bubbles:true}));\n      inp.dispatchEvent(new Event('change', {bubbles:true}));\n    } catch(e){}\n  };\n  // 自动内容高度监测（防止未报 setHeight 或好友加载后卡片底部被裁切）\n  var __tkksHLast = 0, __tkksHTimer = null;\n  function __tkksReportAutoH(){\n    try {\n      var b = document.body, d = document.documentElement;\n      if (!b || !d) return;\n      var h = Math.max(b.scrollHeight||0, d.scrollHeight||0);\n      if (h >= 60 && Math.abs(h - __tkksHLast) > 4) {\n        __tkksHLast = h;\n        window.webkit.messageHandlers.tukiAction.postMessage({action:'__tkksAutoHeight', height: h});\n      }\n    } catch(e){}\n  }\n  window.addEventListener('load', function(){ setTimeout(__tkksReportAutoH, 120); setTimeout(__tkksReportAutoH, 450); });\n  try {\n    var __ro = new ResizeObserver(function(){ clearTimeout(__tkksHTimer); __tkksHTimer = setTimeout(__tkksReportAutoH, 140); });\n    document.addEventListener('DOMContentLoaded', function(){ if (document.body) __ro.observe(document.body); });\n  } catch(e){}\n})();\n");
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
    r1 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r2 = DYMsg(r1, @selector(entryHTMLURLForCardId:), ((TKKSCardWebSlotView *)(id)DYVal(v0))->_cardId);
    if (!r2) goto label_0x0fd9c0;
    r3 = DYMsg(DYMsg(objc_getClass("WKWebViewConfiguration"), @selector(alloc)), @selector(init));
    r4 = DYMsg(objc_getClass("TKKSCardRuntimePool"), @selector(shared));
    r5 = DYMsg(r4, @selector(processPool));
    r6 = DYMsg(r3, @selector(setProcessPool:), r5);
    r7 = DYMsg(r3, @selector(setAllowsInlineMediaPlayback:), 1);
    r8 = DYMsg(r3, @selector(setMediaTypesRequiringUserActionForPlayback:), 0);
    r9 = DYMsg(objc_getClass("TKKSCardMediaServer"), @selector(shared));
    r10 = DYMsg(r3, @selector(setURLSchemeHandler:forURLScheme:), r9, @"tuki-media");
    r11 = DYMsg(objc_getClass("TKKSCardMediaServer"), @selector(shared));
    r12 = DYMsg(r3, @selector(setURLSchemeHandler:forURLScheme:), r11, @"tuki-avatar");
    r13 = DYMsg(DYMsg(objc_getClass("WKUserContentController"), @selector(alloc)), @selector(init));
    r14 = DYMsg(v0, @selector(bootstrapJavaScript));
    r15 = DYMsg(DYMsg(objc_getClass("WKUserScript"), @selector(alloc)), @selector(initWithSource:injectionTime:forMainFrameOnly:), r14, 0, 1);
    r16 = DYMsg(r13, @selector(addUserScript:), r15);
    r17 = DYMsg(DYMsg(objc_getClass("TKKSWeakScriptProxy"), @selector(alloc)), @selector(init));
    r18 = DYMsg(r17, @selector(setTarget:), v0);
    r19 = DYMsg(r13, @selector(addScriptMessageHandler:name:), r17, @"tukiAction");
    r20 = DYMsg(r13, @selector(addScriptMessageHandler:name:), r17, @"tkksMusic");
    r21 = DYMsg(r3, @selector(setUserContentController:), r13);
    r22 = DYMsg(v0, @selector(bounds));
    r23 = DYMsg(DYMsg(objc_getClass("WKWebView"), @selector(alloc)), @selector(initWithFrame:configuration:), r3, @"tkksMusic");
    r24 = DYMsg(r23, @selector(setNavigationDelegate:), v0);
    r25 = DYMsg(r23, @selector(setOpaque:), 0);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r27 = DYMsg(r23, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r29 = DYMsg(r23, @selector(scrollView));
    r30 = DYMsg(r29, @selector(setBackgroundColor:), r28);
    r31 = DYMsg(r23, @selector(scrollView));
    r32 = DYMsg(r31, @selector(setScrollEnabled:), 0);
    r33 = DYMsg(r23, @selector(scrollView));
    r34 = DYMsg(r33, @selector(setBounces:), 0);
    r35 = DYMsg(r23, @selector(scrollView));
    r36 = DYMsg(r35, @selector(setContentInsetAdjustmentBehavior:), 2);
    r37 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r38 = DYMsg(r37, @selector(metaForCardId:), ((TKKSCardWebSlotView *)(id)DYVal(v0))->_cardId);
    if (!r38) goto label_0x0fd7b8;
    r39 = DYMsg(r38, @selector(cornerRadius));
    if (d0 < 6) goto label_0x0fd7bc;
    r40 = DYMsg(r38, @selector(cornerRadius));
    goto label_0x0fd7bc;

label_0x0fd7b8: ;

label_0x0fd7bc: ;
    r41 = DYMsg(r23, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerRadius:), d0);
    r43 = DYMsg(r23, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r45 = DYMsg(r23, @selector(setClipsToBounds:), 1);
    r46 = DYMsg(r23, @selector(scrollView));
    r47 = DYMsg(r46, @selector(layer));
    r48 = DYMsg(r47, @selector(setCornerRadius:), d0);
    r49 = DYMsg(r23, @selector(scrollView));
    r50 = DYMsg(r49, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r52 = DYMsg(r23, @selector(scrollView));
    r53 = DYMsg(r52, @selector(setClipsToBounds:), 1);
    ((TKKSCardWebSlotView *)(id)DYVal(v0))->_webView = r23;
    ((TKKSCardWebSlotView *)(id)DYVal(v0))->_hibernated = 0;
    r54 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(v0))->_snapshotView, @selector(setHidden:), 1);
    r55 = DYMsg(v0, @selector(addSubview:), r23);
    r56 = DYMsg(r2, @selector(URLByDeletingLastPathComponent));
    r57 = DYMsg(((TKKSCardWebSlotView *)(id)DYVal(v0))->_cardId, @selector(hasPrefix:), @"tuki_daily_");
    if (!r57) goto label_0x0fd974;
    r58 = DYMsg(objc_getClass("NSString"), @selector(stringWithContentsOfURL:encoding:error:), r2, 4, 0);
    r59 = DYMsg(r58, @selector(containsString:), @"const looksSelf = !!it.isSelf || (!it.isLive && typeof it.name === \"string\" && (it.name.includes(\"限时日常\") || it.name.includes(\"发日常\")));");
    if (!(r59 & 1)) goto label_0x0fd970;
    r60 = DYMsg(r58, @selector(stringByReplacingOccurrencesOfString:withString:), @"const looksSelf = !!it.isSelf || (!it.isLive && typeof it.name === \"string\" && (it.name.includes(\"限时日常\") || it.name.includes(\"发日常\")));", @"const looksSelf = !!it.isSelf;");
    r61 = DYMsg(r60, @selector(stringByReplacingOccurrencesOfString:withString:), @"postAction(\"openDaily\", { id: item.id || \"\" });", @"postAction(\"openDaily\", { id: item.actionId || item.id || \"\" });");
    if (!r61) goto label_0x0fd974;
    r62 = DYMsg(r23, @selector(loadHTMLString:baseURL:), r61, r56);
    goto label_0x0fd988;
    r63 = DYMsg(r23, @selector(loadFileURL:allowingReadAccessToURL:), r2, r56);
    r64 = DYMsg(objc_getClass("TKKSCardRuntimePool"), @selector(shared));
    r65 = DYMsg(r64, @selector(registerActiveSlot:), v0);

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
    r1 = DYMsg(self, @selector(setPendingDailyTargets:), 0);
    r2 = DYMsg(self, @selector(setHasWaitingPayload:), 0);
    r3 = DYMsg(self, @selector(dailyDelivery));
    r4 = DYMsg(self, @selector(setDailyDelivery:), (r3 + 1));
    *(v29 - 0x18) = /* weak */ self;
    r5 = DYMsg(self->_webView, @selector(takeSnapshotWithConfiguration:completionHandler:), 0, &local_0x8);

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
    r1 = DYMsg(objc_getClass("TKKSCardRuntimePool"), @selector(shared));
    r2 = DYMsg(r1, @selector(registerGyroSlot:active:), self, slotVisibleOnScreen);

label_0x0fdb0c: ;
    if (!slotVisibleOnScreen) goto label_0x0fdb34;
    if (self->_hibernated != 1) goto label_0x0fdb34;
    r3 = DYMsg(self, @selector(mountWebViewIfNeeded));
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x0fdb34: ;
    if (!(0 & 1)) goto label_0x0fdb44;
    DYMsg(self, @selector(pushLatestDataFromBus));
    return;

label_0x0fdb44: ;
    return;
}

// [0x0fdb4c..0x0fdb90]
- (void)applyGlassMode:(BOOL)applyGlassMode {
    DYVal r1, r2;
    self->_glassMode = applyGlassMode;
    r1 = DYMsg(self->_glassBackdrop, @selector(setHidden:), applyGlassMode);
    r2 = DYMsg(self->_glassBackdrop, @selector(refreshGlassAppearance));
    DYMsg(self, @selector(pushLatestDataFromBus));
    return;
}

// [0x0fdb90..0x0fdbf0]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardWebSlotView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self->_glassBackdrop, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self->_snapshotView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYMsg(self->_webView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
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
    r1 = DYMsg(self, @selector(pendingDailyTargets));
    if (!r1) goto label_0x0fdc50;
    DYMsg(self, @selector(setHasWaitingPayload:), 1);
    return;
    r2 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(cardStateForInstanceId:), self->_instanceId);
    r4 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r5 = DYMsg(r4, @selector(payloadDictionaryForInstanceId:cardState:glassMode:), self->_instanceId, r3, self->_glassMode);
    r6 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r5, 0, 0);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x0fddb8;
    r8 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r6, 4);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x0fddb4;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"window.TUKI_DATA=%@;(function(hex){const id='tkks-card-accent';let style=document.getElementById(id);if(!/^#[0-9a-f]{6}$/i.test(hex)){if(style)style.remove();return;}if(!style){style=document.createElement('style');style.id=id;document.head.appendChild(style);}if(style.dataset.hex===hex)return;const rgb=hex.slice(1).match(/../g).map(v=>parseInt(v,16));style.dataset.hex=hex;style.textContent=':root:where(:not([data-theme],[data-shell])){--accent:'+hex+';--accent-rgb:'+rgb.join(',')+';}';})(window.TUKI_DATA.themeHex);window.dispatchEvent(new CustomEvent('tuki:update',{detail:window.TUKI_DATA}));if(typeof window.onTukiUpdate==='function'){try{window.onTukiUpdate(window.TUKI_DATA);}catch(e){}}");
    r11 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r12 = DYMsg(r11, @selector(dailyById));
    r13 = DYMsg(self, @selector(setPendingDailyTargets:), r12);
    r14 = DYMsg(self, @selector(dailyDelivery));
    r15 = DYMsg(self, @selector(setDailyDelivery:), (r14 + 1));
    r16 = DYMsg(r10, @selector(stringByAppendingFormat:), @";window.webkit.messageHandlers.tukiAction.postMessage({action:'__tkksDelivered',seq:%lu});");
    *&local_0x38 = /* weak */ self;
    r17 = DYMsg(self->_webView, @selector(evaluateJavaScript:completionHandler:), r16, &local_0x8);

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
    r1 = DYMsg(self, @selector(pendingDailyTargets));
    r2 = DYMsg(self, @selector(setDisplayedDailyTargets:), r1);
    r3 = DYMsg(self, @selector(setPendingDailyTargets:), 0);
    r4 = DYMsg(self, @selector(hasWaitingPayload));
    if (!r4) goto label_0x0fde34;
    r5 = DYMsg(self, @selector(setHasWaitingPayload:), 0);
    DYMsg(self, @selector(pushLatestDataFromBus));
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"if(typeof window.onTukiGyro==='function'){try{window.onTukiGyro(%.2.0f,%.2.0f);}catch(e){}}");
    r2 = DYMsg(self->_webView, @selector(evaluateJavaScript:completionHandler:), r1, 0);
    return;

label_0x0fdeb4: ;
    return;
}

// [0x0fdebc..0x0fdf28]
- (void)webView:(id)webView didFinishNavigation:(id)didFinishNavigation {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(webView));
    if (webView == r1) goto label_0x0fdef8;
    return;

label_0x0fdef8: ;
    r2 = DYMsg(self, @selector(hibernated));
    if (!(r2 & 1)) goto label_0x0fdf10;
    return;

label_0x0fdf10: ;
    self->_webReady = 1;
    DYMsg(self, @selector(pushLatestDataFromBus));
    return;
}

// [0x0fdf28..0x0fdfa0]
- (void)webViewWebContentProcessDidTerminate:(id)webViewWebContentProcessDidTerminate {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(webView));
    if (webViewWebContentProcessDidTerminate == r1) goto label_0x0fdf5c;
    goto label_0x0fdf94;

label_0x0fdf5c: ;
    r2 = DYMsg(self, @selector(hibernated));
    if ((r2 & 1)) goto label_0x0fdf94;
    self->_webReady = 0;
    r3 = DYMsg(webViewWebContentProcessDidTerminate, @selector(setNavigationDelegate:), 0);
    r4 = DYMsg(webViewWebContentProcessDidTerminate, @selector(removeFromSuperview));
    r5 = DYMsg(self, @selector(setWebView:), 0);
    r6 = DYMsg(self, @selector(mountWebViewIfNeeded));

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
    r1 = DYMsg(didReceiveScriptMessage, @selector(webView));
    r2 = DYMsg(self, @selector(webView));
    if (r1 == r2) goto label_0x0fdff8;
    goto label_0x0fe4d0;

label_0x0fdff8: ;
    r3 = DYMsg(self, @selector(hibernated));
    if ((r3 & 1)) goto label_0x0fe4d0;
    r4 = DYMsg(didReceiveScriptMessage, @selector(body));
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x0fe048;
    r7 = DYMsg(didReceiveScriptMessage, @selector(body));
    goto label_0x0fe04c;
    r8 = DYMsg(didReceiveScriptMessage, @selector(name));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"tkksMusic");
    if (!r9) goto label_0x0fe098;
    r10 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));
    r11 = DYMsg(r10, @selector(updateStateFromDictionary:), NSDictionary0__struct);
    goto label_0x0fe4cc;

label_0x0fe098: ;
    r12 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"action");
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"action");
    if (!(r14 & 1)) goto label_0x0fe0e4;
    r15 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"action");
    goto label_0x0fe138;

label_0x0fe0e4: ;
    r16 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"type");
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"type");
    if (!(r18 & 1)) goto label_0x0fe12c;
    r19 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"type");
    goto label_0x0fe134;

label_0x0fe12c: ;
    r20 = DYMsg(didReceiveScriptMessage, @selector(body));
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x0fe1e4;
    r23 = DYMsg(didReceiveScriptMessage, @selector(body));
    r24 = DYMsg(r23, @selector(isEqual:), @"refreshDaily");
    if (!(r24 & 1)) goto label_0x0fe18c;
    goto label_0x0fe1cc;

label_0x0fe18c: ;
    r25 = DYMsg(didReceiveScriptMessage, @selector(body));
    r26 = DYMsg(r25, @selector(isEqual:), @"postDaily");
    if (!(r26 & 1)) goto label_0x0fe1e8;

label_0x0fe1cc: ;
    r27 = DYMsg(didReceiveScriptMessage, @selector(body));
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x0fe4c8;
    r29 = DYMsg(r27, @selector(isEqualToString:), @"__tkksDelivered");
    if (!r29) goto label_0x0fe2bc;
    r30 = DYMsg(didReceiveScriptMessage, @selector(frameInfo));
    r31 = DYMsg(r30, @selector(isMainFrame));
    if (!(r31 & 1)) goto label_0x0fe4c0;
    r32 = DYMsg(self, @selector(pendingDailyTargets));
    if (!r32) goto label_0x0fe4c0;
    r33 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"seq");
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34, @"seq");
    if (!(r35 & 1)) goto label_0x0fe4e8;
    r36 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"seq");
    r37 = DYMsg(r36, @selector(unsignedIntegerValue));
    r38 = DYMsg(self, @selector(dailyDelivery));
    if (r37 != r38) goto label_0x0fe4c8;
    r39 = DYMsg(self, @selector(finishDailyDelivery:), 1);
    goto label_0x0fe4c8;

label_0x0fe2bc: ;
    r40 = DYMsg(r27, @selector(isEqualToString:), @"__tkksPickFile");
    if (!r40) goto label_0x0fe38c;
    r41 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"multiple");
    r42 = DYMsg(r41, @selector(boolValue));
    r43 = hook_or_fn_0x0ff1cc(self, @"multiple");
    *&local_0xa8 = /* weak */ self;
    r44 = DYMsg(objc_getClass("TKKSCardMediaServer"), @selector(shared));
    r45 = DYMsg(r44, @selector(pickMediaForInstanceId:multiple:fromViewController:completion:), self->_instanceId, r42, r43, &local_0x80);

label_0x0fe384: ;
    goto label_0x0fe4c8;

label_0x0fe38c: ;
    r46 = DYMsg(r27, @selector(isEqualToString:), @"setHeight");
    if ((r46 & 1)) goto label_0x0fe3ac;
    r47 = DYMsg(r27, @selector(isEqualToString:), @"__tkksAutoHeight");
    if (!r47) goto label_0x0fe4fc;

label_0x0fe3ac: ;
    r48 = DYMsg(r27, @selector(isEqualToString:), @"setHeight");
    if (!r48) goto label_0x0fe3d0;
    self->_instanceId->_hasExplicitCardHeight = 1;
    goto label_0x0fe3d8;

label_0x0fe3d0: ;
    if ((self->_instanceId[v8] & 1)) goto label_0x0fe4c8;

label_0x0fe3d8: ;
    r49 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"height");
    r50 = DYCallSDK(objc_opt_respondsToSelector, r49, @selector(doubleValue), @"height");
    if (!(r50 & 1)) goto label_0x0fe4c0;
    r51 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"height");
    r52 = DYMsg(r51, @selector(doubleValue));
    if (d8 < 48) goto label_0x0fe4c8;
    r53 = DYMsg(self->_instanceId->_webView, @selector(scrollView));
    r54 = DYMsg(r53, @selector(setScrollEnabled:), (d8 > 1200));
    if (self->_instanceId->_preferredHeight <= 2) goto label_0x0fe4c8;
    self->_instanceId->_preferredHeight = d8;
    r55 = DYMsg(self->_instanceId, @selector(onPreferredHeightChanged));
    if (!r55) goto label_0x0fe4c8;
    r56 = DYMsg(self->_instanceId, @selector(onPreferredHeightChanged));
    (r56[0x10])(r56, @selector(doubleValue), (d8 > 1200));
    return;

label_0x0fe4b8: ;
    goto label_0x0fe4c4;

label_0x0fe4c0: ;

label_0x0fe4c4: ;
    if (stack_chk_guard != v8) goto label_0x0fece0;
    return;
    goto label_0x0fe4c8;

label_0x0fe4fc: ;
    r57 = DYMsg(0x87db4c, @selector(isEqualToString:), @"cardGlassMode");
    if (!r57) goto label_0x0fe558;
    r58 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"enabled");
    if (!r58) goto label_0x0fe630;
    r59 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"enabled");
    r60 = DYMsg(r59, @selector(boolValue));
    goto label_0x0fe634;

label_0x0fe558: ;
    r61 = DYMsg(0x87db4c, @selector(isEqualToString:), @"cardSaveState");
    if (!r61) goto label_0x0fe5b4;
    r62 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"state");
    r63 = DYMsg(r38[0xc18], @selector(class));
    r64 = DYCallSDK(objc_opt_isKindOfClass, r62, r63, @"state");
    if (!(r64 & 1)) goto label_0x0fe674;
    r65 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"state");
    goto label_0x0fe8e4;

label_0x0fe5b4: ;
    r66 = DYMsg(0x87db4c, @selector(isEqualToString:), @"openChat");
    if ((r66 & 1)) goto label_0x0fe5e4;
    r67 = DYMsg(0x87db4c, @selector(isEqualToString:), @"openFriend");
    if ((r67 & 1)) goto label_0x0fe5e4;
    r68 = DYMsg(0x87db4c, @selector(isEqualToString:), @"orbitOpen");
    if (!r68) goto label_0x0fe7a4;

label_0x0fe5e4: ;
    r69 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"sid");
    r70 = DYMsg(0, @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r69, r70, @"sid");
    if (!(r71 & 1)) goto label_0x0fe6f4;
    r72 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"sid");
    goto label_0x0fe738;

label_0x0fe630: ;
    r73 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r74 = DYMsg(r73, @selector(setGlassMode:forInstanceId:), 1, ((TKKSCardWebSlotView *)(id)DYVal(r56))->_instanceId);
    r75 = DYMsg(r56, @selector(applyGlassMode:), 1);
    goto label_0x0fe4c8;

label_0x0fe674: ;
    r76 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"text");
    r77 = DYMsg(0, @selector(class));
    r78 = DYCallSDK(objc_opt_isKindOfClass, r76, r77, @"text");
    if (!(r78 & 1)) goto label_0x0fe4c8;
    r79 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"text");
    r80 = DYMsg(r79, @selector(dataUsingEncoding:), 4);
    if (!r80) goto label_0x0fe8b8;
    r81 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r80, 0, 0);
    goto label_0x0fe8bc;
    r82 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"id");
    r83 = DYMsg(0, @selector(class));
    r84 = DYCallSDK(objc_opt_isKindOfClass, r82, r83, @"id", 0);
    if (!(r84 & 1)) goto label_0x0fe72c;
    r85 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"id");
    goto label_0x0fe734;

label_0x0fe72c: ;
    r86 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r87 = DYMsg(r86, @selector(chatItemForSid:), @"");
    if (!r87) goto label_0x0fe798;
    r88 = DYMsg(r56, @selector(onOpenChatItem));
    if (!r88) goto label_0x0fe798;
    r89 = DYMsg(r56, @selector(onOpenChatItem));
    (r89[0x10])(r89, r87, @"");
    return;
    goto label_0x0fe384;

label_0x0fe7a4: ;
    r90 = DYMsg(r88, @selector(isEqualToString:), @"openDaily");
    if (!r90) goto label_0x0fe91c;
    r91 = DYMsg(@[@"id", @"uid", @"sid", @"text", @"payload"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xb0, 16);
    if (!r91) goto label_0x0fe884;

label_0x0fe7e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0fe7f8;
    r92 = DYCallSDK(objc_enumerationMutation, @[@"id", @"uid", @"sid", @"text", @"payload"]);

label_0x0fe7f8: ;
    r93 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), v8[0]);
    r94 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r95 = DYCallSDK(objc_opt_isKindOfClass, r93, r94, v8[0]);
    if (!(r95 & 1)) goto label_0x0fe844;
    r96 = DYMsg(r93, @selector(stringValue));

label_0x0fe844: ;
    r97 = DYMsg(0, @selector(class));
    r98 = DYCallSDK(objc_opt_isKindOfClass, r96, r97);
    if (!(r98 & 1)) goto label_0x0fe860;
    r99 = DYMsg(r96, @selector(length));
    if (r99) goto label_0x0fe888;
    if ((0 + 1) < r91) goto label_0x0fe7e4;
    r100 = DYMsg(@[@"id", @"uid", @"sid", @"text", @"payload"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xb0, 16);
    if (r100) goto label_0x0fe7e0;

label_0x0fe884: ;
    r101 = DYMsg(0, @selector(length));
    if (!r101) goto label_0x0fe9d4;
    r102 = DYMsg(r89, @selector(displayedDailyTargets));
    r103 = DYMsg(r102, @selector(objectForKeyedSubscript:), 0);
    goto label_0x0fe9d8;

label_0x0fe8b8: ;
    r104 = DYMsg((*DYVal(v8))[0xc18], @selector(class));
    r105 = DYCallSDK(objc_opt_isKindOfClass, 0, r104);
    if (!(r105 & 1)) goto label_0x0fe8d4;
    goto label_0x0fe8d8;

label_0x0fe8d4: ;

label_0x0fe8e4: ;
    if (!0) goto label_0x0fe4c8;
    r106 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r107 = DYMsg(r106, @selector(saveCardState:forInstanceId:), 0, ((TKKSCardWebSlotView *)(id)DYVal(r89))->_instanceId);
    goto label_0x0fe4c4;

label_0x0fe91c: ;
    r108 = DYMsg(r88, @selector(isEqualToString:), @"postDaily");
    if (!r108) goto label_0x0fe968;
    r109 = DYMsg(r89, @selector(displayedDailyTargets));
    r110 = DYMsg(r109, @selector(objectForKeyedSubscript:), @"daily:create");
    if (!r110) goto label_0x0feb04;
    goto label_0x0feb28;

label_0x0fe968: ;
    r111 = DYMsg(r88, @selector(isEqualToString:), @"loadAllFriends");
    if (!r111) goto label_0x0feacc;
    r112 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r113 = DYMsg(r112, @selector(postNotificationName:object:), @"TKKSCardRequestLoadAllFriendsNotification", 0);
    r114 = DYMsg(r89, @selector(onRequestRefresh));
    if (!r114) goto label_0x0fe4c8;
    r115 = DYMsg(r89, @selector(onRequestRefresh));
    (r115[0x10])(r115, @"TKKSCardRequestLoadAllFriendsNotification", 0);
    return;
    goto label_0x0fe4b8;

label_0x0fe9d4: ;

label_0x0fe9d8: ;
    r116 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"uid");
    r117 = DYMsg(0, @selector(class));
    r118 = DYCallSDK(objc_opt_isKindOfClass, r116, r117, @"uid");
    if (!(r118 & 1)) goto label_0x0fea28;
    r119 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x0fea2c;

label_0x0fea28: ;
    r120 = DYMsg(0, @selector(length));
    if (!r120) goto label_0x0fea88;
    r121 = DYMsg(r114, @selector(hasPrefix:), @"sky:");
    if (!r121) goto label_0x0fea88;
    r122 = DYMsg(0, @selector(uid));
    r123 = DYMsg(r122, @selector(isEqualToString:), 0);
    if ((r123 & 1)) goto label_0x0fea84;
    r124 = DYMsg(0, @selector(identifier));
    r125 = DYMsg(r124, @selector(isEqualToString:), 0);
    if (!(r125 & 1)) goto label_0x0febbc;

label_0x0fea88: ;
    if (!0) goto label_0x0fec00;
    r126 = DYMsg(r115, @selector(onOpenDailyItem));
    if (((r126 == 0) & 1)) goto label_0x0fec00;
    r127 = DYMsg(r115, @selector(onOpenDailyItem));
    (r127[0x10])(r127, 0);
    return;
    goto label_0x0fec24;

label_0x0feacc: ;
    r128 = DYMsg(r88, @selector(isEqualToString:), @"refreshDaily");
    if (!r128) goto label_0x0feb74;
    r129 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r130 = DYMsg(r129, @selector(postNotificationName:object:), @"TKKSCardRequestDailyRefreshNotification", r127);
    r131 = DYMsg(r127, @selector(pushLatestDataFromBus));
    goto label_0x0fec34;
    r132 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r133 = DYMsg(r132, @selector(dailyCreationItem));
    r134 = DYMsg(r127, @selector(onOpenDailyItem));
    if (!r134) goto label_0x0feb68;
    r135 = DYMsg(r127, @selector(onOpenDailyItem));
    r136 = (r135[0x10])(r135, r133, @"TKKSCardRequestDailyRefreshNotification", r127);

label_0x0feb68: ;

label_0x0feb6c: ;
    goto label_0x0fec34;

label_0x0feb74: ;
    r137 = DYMsg(r88, @selector(isEqualToString:), @"selectGroup");
    if (!r137) goto label_0x0fec3c;
    r138 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"id");
    r139 = DYMsg((r126 == 0)[0xb88], @selector(class));
    r140 = DYCallSDK(objc_opt_isKindOfClass, r138, r139, @"id");
    if (!(r140 & 1)) goto label_0x0fec78;
    r141 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"id");
    goto label_0x0fec80;

label_0x0febbc: ;
    r142 = DYMsg(r138, @selector(displayedDailyTargets));
    r143 = DYMsg(r142, @selector(objectForKeyedSubscript:), 0);
    if (((r134 == r143) & 1)) goto label_0x0fea88;
    r144 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r145 = DYMsg(r144, @selector(postNotificationName:object:), @"TKKSCardRequestDailyRefreshNotification", r138);
    r146 = DYMsg(r138, @selector(pushLatestDataFromBus));

label_0x0fec34: ;
    goto label_0x0fe4c8;

label_0x0fec3c: ;
    r147 = DYMsg(r88, @selector(isEqualToString:), @"addGroup");
    if (!r147) goto label_0x0feca0;
    r148 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r149 = hook_or_fn_0x0ff1cc(r138, @"addGroup");
    r150 = DYMsg(r148, @selector(presentAddGroupAlertFromViewController:), r149);
    goto label_0x0feb64;

label_0x0fec78: ;
    r151 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r152 = DYMsg(r151, @selector(selectGroupId:), @"all");
    goto label_0x0feb64;

label_0x0feca0: ;
    r153 = DYMsg(r88, @selector(isEqualToString:), @"toggleNativeGroups");
    if (!r153) goto label_0x0fece4;
    r154 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r155 = DYMsg(r154, @selector(hideBuiltinMessageGroups));
    r156 = DYMsg(r154, @selector(setHideBuiltinMessageGroups:), @"toggleNativeGroups");

label_0x0fecd8: ;
    goto label_0x0feb6c;

label_0x0fece0: ;

label_0x0fece4: ;
    r157 = DYMsg(r88, @selector(isEqualToString:), @"orbitPick");
    if (!r157) goto label_0x0fed20;
    r158 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r159 = hook_or_fn_0x0ff1cc(r154, @"orbitPick");
    r160 = DYMsg(r158, @selector(presentOrbitPickerFromViewController:), r159);
    goto label_0x0feb64;

label_0x0fed20: ;
    r161 = DYMsg(r88, @selector(isEqualToString:), @"pickRightFriend");
    if (!r161) goto label_0x0fedb4;
    *&local_0xa8 = /* weak */ r159;
    r162 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r163 = hook_or_fn_0x0ff1cc(r159, r159, @"pickRightFriend");
    r164 = DYMsg(r162, @selector(presentFriendPickerFromViewController:title:completion:), r163, @"选择关联好友", &local_0x18);
    goto label_0x0fec34;

label_0x0fedb4: ;
    r165 = DYMsg(r88, @selector(isEqualToString:), @"musicToggle");
    if (!r165) goto label_0x0fede4;
    r166 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));
    goto label_0x0fee70;

label_0x0fede4: ;
    r167 = DYMsg(r88, @selector(isEqualToString:), @"musicNext");
    if (!r167) goto label_0x0fee14;
    r168 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));
    goto label_0x0fee70;

label_0x0fee14: ;
    r169 = DYMsg(r88, @selector(isEqualToString:), @"musicPrev");
    if (!r169) goto label_0x0fee44;
    r170 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));
    goto label_0x0fee70;

label_0x0fee44: ;
    r171 = DYMsg(r88, @selector(isEqualToString:), @"musicOpenList");
    if (!r171) goto label_0x0fee78;
    r172 = DYMsg(objc_getClass("TKKSMusicPlayerBridge"), @selector(shared));

label_0x0fee70: ;
    r173 = DYMsg(v0, @selector(dispatchCommand:), v2);
    goto label_0x0fecd8;

label_0x0fee78: ;
    r174 = DYMsg(r88, @selector(isEqualToString:), @"playWoodenFish");
    if (!r174) goto label_0x0fe4c8;
    r175 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r176 = DYMsg(r175, @selector(impactOccurred));
    r177 = DYCallSDK(AudioServicesPlaySystemSound, 0x450, 1);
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


@end
