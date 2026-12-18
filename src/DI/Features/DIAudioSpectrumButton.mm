// ============================================================================
//  DIAudioSpectrumButton.mm
//  Subsystem : DI / Features
//  Hierarchy : DIAudioSpectrumButton : UIControl
//  Layout    : Binary Class @ 0x886f10 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 9 methods, 6 helper/hook funcs
//  Class Refs: CABasicAnimation, CALayer, CAMediaTimingFunction, CATransaction, DKPromptContent, NSMutableArray, NSNumber, NSString (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3678dc..0x367990] // Refs: NSString
DYVal hook_or_fn_0x3678dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x367930;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x367930;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"/");
    if ((r4 & 1)) goto label_0x367930;
    r5 = DYMsg(arg0, @selector(containsString:), @"..");
    if ((r5 & 1)) goto label_0x367930;
    r6 = DYMsg(arg0, @selector(containsString:), @"\\");
    if (!(r6 & 1)) goto label_0x367944;

label_0x367930: ;
    return 0;

label_0x367944: ;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"DYinsEnhancedMoreIcon.dat");
    if ((r7 & 1)) goto label_0x367974;
    r8 = DYMsg(arg0, @selector(hasPrefix:), @"DYins_XIcons/");
    if ((r8 & 1)) goto label_0x367974;
    r9 = DYMsg(arg0, @selector(hasPrefix:), @"DYinsRailIcons/");
    if (!(r9 & 1)) goto label_0x36797c;

label_0x367974: ;
    goto label_0x367934;

label_0x36797c: ;
    r10 = DYMsg(arg0, @selector(hasPrefix:), @"TukiKingskinAssets/NaiwaCards/");
    goto label_0x367934;

label_0x367934: ;
    return (DYVal)DYVal();
}

// [0x367990..0x3679d0]
DYVal hook_or_fn_0x367990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;
}

// [0x3679d0..0x367a24] // Refs: NSUserDefaults
DYVal hook_or_fn_0x3679d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(synchronize));
    r3 = DYCallSDK(CFPreferencesAppSynchronize, DYVal(kCFPreferencesCurrentApplication), arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(length));
    if (!r4) goto label_0x367a0c;
    r5 = hook_or_fn_0x367a24(arg0[0x20], arg1, arg2, arg3);
    r6 = DYCallSDK(dispatch_time, 0, 0x32a9f880, arg2, arg3);
    return DYCallSDK(dispatch_after, r6, dispatch_main_q, __global_block_0x367a64, arg3);

label_0x367a0c: ;
    return (DYVal)DYVal();
}

// [0x367a24..0x367a64]
DYVal hook_or_fn_0x367a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;
}

// [0x367a64..0x367a9c] // GlobalBlock struct @ 0x748130 | Refs: NSUserDefaults
DYVal __global_block_invoke_0x367a64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(synchronize));
    r3 = DYCallSDK(CFPreferencesAppSynchronize, DYVal(kCFPreferencesCurrentApplication), v30, arg2, arg3);
    r4 = DYCallSDK(exit, 0, v30, arg2, arg3);
    return (DYVal)DYVal();
}

// [0x367a9c..0x367b54] // Refs: DKPromptContent, UIImage
DYVal hook_or_fn_0x367a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x364de4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r4 = DYMsg(r3, @selector(setTone:), 1);
    r5 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"arrow.clockwise.circle");
    r6 = DYMsg(r3, @selector(setIcon:), r5);
    r7 = DYMsg(arg0[0x20], @selector(length));
    if (!r7) goto label_0x367b14;
    goto label_0x367b1c;

label_0x367b14: ;
    r8 = DYMsg(r3, @selector(setTitle:), @"功能已修改，请重启生效");
    r9 = hook_or_fn_0x02e578(@"dyins.restart", r2, @"功能已修改，请重启生效");
    r10 = hook_or_fn_0x02e570(r3, r2, @"dyins.restart");
    return r1;

label_0x367b1c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIAudioSpectrumButton

@implementation DIAudioSpectrumButton

// [0x367b54..0x367c30]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAudioSpectrumButton")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x367c24;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 4);
    ((DIAudioSpectrumButton *)(id)DYVal(r1))->_bars = r4;
    if (!4) goto label_0x367c24;

label_0x367bd4: ;
    r5 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), d0);
    r7 = DYMsg(r5, @selector(setAnchorPoint:), v2);
    r8 = DYMsg(r1, @selector(layer));
    r9 = DYMsg(r8, @selector(addSublayer:), r5);
    r10 = DYMsg(((DIAudioSpectrumButton *)(id)DYVal(r1))->_bars, @selector(addObject:), r5);
    if ((4 - 1)) goto label_0x367bd4;

label_0x367c24: ;
    return r1;
}

// [0x367c30..0x367d44]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAudioSpectrumButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);

label_0x367cc4: ;
    if (0 == 4) goto label_0x367d34;
    r8 = DYMsg(self, @selector(bars));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(self, @selector(animating));
    if (!r10) goto label_0x367d04;
    r11 = DYMsg(r9, @selector(setBounds:), 0);
    r12 = DYMsg(r9, @selector(setPosition:), 0);
    goto label_0x367cc4;

label_0x367d34: ;
    r13 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;

label_0x367d04: ;
    return;
}

// [0x367d44..0x367dcc]
- (void)setBarColor:(id)barColor {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(bars));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x367db0;

label_0x367d78: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x367d88;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(barColor, @selector(CGColor));
    r5 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r4);
    if ((0 + 1) < r2) goto label_0x367d7c;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x367d78;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x367dc8;
    return;

label_0x367dc8: ;

label_0x367d7c: ;
label_0x367d88: ;
label_0x367db0: ;
    return;
}

// [0x367dcc..0x367f48]
- (void)setPlaying:(BOOL)playing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(setAnimating:), playing);

label_0x367e08: ;
    if (0 == 4) goto label_0x367f30;
    r2 = DYMsg(self, @selector(bars));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(r3, @selector(removeAnimationForKey:), @"di_eq");
    if (!playing) goto label_0x367f24;
    r5 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"bounds.size.height");
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), DYVal(0x5d38c0)[0]);
    r7 = DYMsg(r5, @selector(setFromValue:), r6);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), DYVal(0x5d38e0)[0]);
    r9 = DYMsg(r5, @selector(setToValue:), r8);
    r10 = DYMsg(r5, @selector(setDuration:), r8);
    r11 = DYMsg(r5, @selector(setTimeOffset:), r8);
    r12 = DYMsg(r5, @selector(setAutoreverses:), 1);
    r13 = DYMsg(r5, @selector(setRepeatCount:), 1);
    r14 = DYMsg(r5, @selector(setRemovedOnCompletion:), 0);
    r15 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r16 = DYMsg(r5, @selector(setTimingFunction:), r15);
    r17 = DYMsg(r3, @selector(addAnimation:forKey:), r5, @"di_eq");
    goto label_0x367e08;

label_0x367f30: ;
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x367f24: ;
    return;
}

// [0x367f48..0x367f54]
- (id)bars {
    return self->_bars;
}

// [0x367f54..0x367f80]
- (void)setBars:(id)bars {
    self->_bars = bars;
    return;
}

// [0x367f80..0x367f8c]
- (BOOL)animating {
    return self->_animating;
}

// [0x367f8c..0x367f98]
- (void)setAnimating:(BOOL)animating {
    self->_animating = animating;
    return;
}


@end
