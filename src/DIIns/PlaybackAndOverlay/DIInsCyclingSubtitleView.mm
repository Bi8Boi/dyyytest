// ============================================================================
//  DIInsCyclingSubtitleView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsCyclingSubtitleView : UIView
//  Layout    : Binary Class @ 0x888018 | Instance Size: 64 bytes
//  Members   : 7 ivars, 6 properties, 21 methods, 6 helper/hook funcs
//  Class Refs: NSArray, NSString, NSURL, UIApplication, UIFont, UIImageView, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3fac0c..0x3fadc0] // Refs: NSArray, NSString
DYVal hook_or_fn_0x3fac0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (r1) goto label_0x3fac3c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x3fad94;
    r3 = DYMsg(arg0, @selector(length));
    r4 = DYMsg(arg1, @selector(length));
    if (!r4) goto label_0x3facb8;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@?sec_uid=%@");
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@?sec_uid=%@");
    goto label_0x3fad00;

label_0x3facb8: ;
    r7 = DYMsg(v0, @selector(stringWithFormat:), @"snssdk1128://user/profile/%@");
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@");

label_0x3fad00: ;
    r9 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, 2);
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r10) goto label_0x3fad64;

label_0x3fad30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3fad40;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x3faa10((*DYVal(v8))[0]);
    if ((r12 & 1)) goto label_0x3fad84;
    if ((0 + 1) < r10) goto label_0x3fad34;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r13) goto label_0x3fad30;
    r14 = DYMsg(r9, @selector(firstObject));
    r15 = hook_or_fn_0x3fadc0(r14, &local_0x10, &local_0x58);
    goto label_0x3fad88;

label_0x3fad84: ;
    if (stack_chk_guard != v8) goto label_0x3fadbc;
    return arg0;

label_0x3fadbc: ;

label_0x3fac3c: ;
label_0x3fad34: ;
label_0x3fad40: ;
label_0x3fad64: ;
label_0x3fad88: ;
label_0x3fad94: ;
    return (DYVal)DYVal();
}

// [0x3fadc0..0x3fae3c] // Refs: NSURL, UIApplication
DYVal hook_or_fn_0x3fadc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3fae30;
    r2 = hook_or_fn_0x3faa10(arg0, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3fae30;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0);
    if (!r3) goto label_0x3fae2c;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(openURL:options:completionHandler:), r3, NSDictionary0__struct, 0);

label_0x3fae30: ;
    return arg0;

label_0x3fae2c: ;
    return (DYVal)DYVal();
}

// [0x3fae3c..0x3fae78]
DYVal hook_or_fn_0x3fae3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(openStoryAuthor:fromCell:), arg0[0x20], *(arg0 + 0x30));
    return *(arg0 + 0x28);
}

// [0x3fae78..0x3fae7c] // GlobalBlock struct @ 0x74af48
DYVal __global_block_invoke_0x3fae78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3fa8b0(arg0, arg1, arg2, arg3);
}

// [0x3fb6b4..0x3fb6fc]
DYVal hook_or_fn_0x3fb6b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYCallSDK(CGRectOffset, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r4 = DYMsg(arg0[0x28], @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return DYMsg(arg0[0x28], @selector(setAlpha:), 1);
}

// [0x3fb6fc..0x3fb744]
DYVal hook_or_fn_0x3fb6fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg1) goto label_0x3fb73c;
    r1 = DYMsg(arg0[0x20], @selector(alpha));
    if (d0 <= 0.05) goto label_0x3fb73c;
    r2 = DYMsg(arg0[0x20], @selector(setHidden:), 1);
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, 0.05, d2, d3));

label_0x3fb73c: ;
    return v0;
}

#pragma mark - @implementation DIInsCyclingSubtitleView

@implementation DIInsCyclingSubtitleView

// [0x3fae7c..0x3faf94]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCyclingSubtitleView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3faf88;
    r2 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r3 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_recommendLbl = r4;
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r6 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_recommendLbl, @selector(setFont:), r5);
    r7 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_recommendLbl, @selector(setText:), @"为你推荐");
    r8 = DYMsg(r1, @selector(addSubview:), ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_recommendLbl);
    r9 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow = r9;
    r10 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow, @selector(setAlpha:), 0.0);
    r11 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow, @selector(setHidden:), 1);
    r12 = DYMsg(r1, @selector(addSubview:), ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow);
    r13 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_04_0x5d5314.png */ &kAsset_0x5d5314, 388, ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow);
    r14 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r13);
    ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioIconIV = r14;
    r15 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioIconIV, @selector(setContentMode:), 1);
    r16 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow, @selector(addSubview:), ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioIconIV);
    r17 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioLbl = r17;
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioIconIV, v3);
    r19 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioLbl, @selector(setFont:), r18);
    r20 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioLbl, @selector(setLineBreakMode:), 4);
    r21 = DYMsg(((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioRow, @selector(addSubview:), ((DIInsCyclingSubtitleView *)(id)DYVal(r1))->_audioLbl);

label_0x3faf88: ;
    return r1;
}

// [0x3faf94..0x3fafbc]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stopCycling));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCyclingSubtitleView")), @selector(dealloc));
    return;
}

// [0x3fafbc..0x3fb024]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCyclingSubtitleView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x3fb014;
    r3 = DYMsg(self, @selector(canCycle));
    if (!r3) goto label_0x3fb01c;
    r4 = DYMsg(self, @selector(startCyclingIfNeeded));
    goto label_0x3fb01c;

label_0x3fb014: ;
    r5 = DYMsg(self, @selector(stopCycling));

label_0x3fb01c: ;
    return;
}

// [0x3fb024..0x3fb1a8]
- (void)configureWithMusicText:(id)musicText color:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(self, @selector(stopCycling));
    r2 = DYMsg(self, @selector(setActiveIndex:), 0);
    r3 = DYMsg(musicText, @selector(length));
    r4 = DYMsg(self, @selector(setCanCycle:), (r3 != 0));
    r5 = DYMsg(self, @selector(recommendLbl));
    r6 = DYMsg(r5, @selector(setText:), @"为你推荐");
    r7 = DYMsg(self, @selector(recommendLbl));
    r8 = DYMsg(r7, @selector(setTextColor:), color);
    r9 = DYMsg(self, @selector(recommendLbl));
    r10 = DYMsg(r9, @selector(setAlpha:), 1);
    r11 = DYMsg(self, @selector(recommendLbl));
    r12 = DYMsg(r11, @selector(setHidden:), 0);
    r13 = DYMsg(self, @selector(audioIconIV));
    r14 = DYMsg(r13, @selector(setTintColor:), color);
    r15 = DYMsg(self, @selector(audioLbl));
    r16 = DYMsg(r15, @selector(setText:), ((musicText == 0) ? DYVal(@"" ) : DYVal(musicText)));
    r17 = DYMsg(self, @selector(audioLbl));
    r18 = DYMsg(r17, @selector(setTextColor:), color);
    r19 = DYMsg(self, @selector(audioRow));
    r20 = DYMsg(r19, @selector(setAlpha:), 0.0);
    r21 = DYMsg(self, @selector(audioRow));
    r22 = DYMsg(r21, @selector(setHidden:), 1);
    r23 = DYMsg(self, @selector(setNeedsLayout));
    r24 = DYMsg(self, @selector(window));
    if (!r24) goto label_0x3fb1a0;
    r25 = DYMsg(self, @selector(canCycle));
    if (!r25) goto label_0x3fb1a0;
    DYMsg(self, @selector(startCyclingIfNeeded));
    return;

label_0x3fb1a0: ;
    return;
}

// [0x3fb1a8..0x3fb270]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCyclingSubtitleView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(recommendLbl));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r8 = DYMsg(self, @selector(audioRow));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r10 = DYMsg(self, @selector(audioIconIV));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(0.0, 0.5, 12, 12));
    r12 = DYMsg(self, @selector(audioLbl));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(17, 0.0, 12, 12));
    return;
}

// [0x3fb270..0x3fb330]
- (void)startCyclingIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(canCycle));
    if (!r1) goto label_0x3fb328;
    if (self->_timer) goto label_0x3fb328;
    *&local_0x28 = /* weak */ self;
    r2 = DYCallSDK(dispatch_source_create, dispatch_source_type_timer, 0, 0, dispatch_main_q);
    self->_timer = r2;
    r3 = DYCallSDK(dispatch_time, 0, 0x83215600, 0, dispatch_main_q);
    r4 = DYCallSDK(dispatch_source_set_timer, self->_timer, r3, 0xee6b2800, 0x8f0d180);
    r5 = DYCallSDK(dispatch_source_set_event_handler, self->_timer, &local_0x0, 0xee6b2800, 0x8f0d180);
    r6 = DYCallSDK(dispatch_resume, self->_timer, &local_0x0, 0xee6b2800, 0x8f0d180);

label_0x3fb328: ;
    return;
}

// [0x3fb330..0x3fb3bc]
- (void)stopCycling {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!self->_timer) goto label_0x3fb35c;
    r1 = DYCallSDK(dispatch_source_cancel, self->_timer);
    self->_timer = 0;

label_0x3fb35c: ;
    r2 = DYMsg(self, @selector(recommendLbl));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(removeAllAnimations));
    r5 = DYMsg(self, @selector(audioRow));
    r6 = DYMsg(r5, @selector(layer));
    r7 = DYMsg(r6, @selector(removeAllAnimations));
    return;
}

// [0x3fb3bc..0x3fb570]
- (void)performCycleStep {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal v5, v6;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(canCycle));
    if (!r1) goto label_0x3fb558;
    r2 = DYMsg(self, @selector(activeIndex));
    if (!r2) goto label_0x3fb404;
    r3 = DYMsg(self, @selector(audioRow));
    goto label_0x3fb414;

label_0x3fb404: ;
    r4 = DYMsg(self, @selector(recommendLbl));
    r5 = DYMsg(self, @selector(activeIndex));
    if (!r5) goto label_0x3fb434;
    r6 = DYMsg(self, @selector(recommendLbl));
    goto label_0x3fb444;

label_0x3fb434: ;
    r7 = DYMsg(self, @selector(audioRow));
    r8 = DYMsg(self, @selector(activeIndex));
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9);
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11);
    r13 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r14 = DYMsg(r4, @selector(setAlpha:), 1);
    r15 = DYMsg(r4, @selector(setHidden:), 0);
    r16 = DYCallSDK(CGRectOffset, r15, 0);
    r17 = DYMsg(r7, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r18 = DYMsg(r7, @selector(setAlpha:), 0.0);
    r19 = DYMsg(r7, @selector(setHidden:), 0);
    r20 = DYMsg(self, @selector(setActiveIndex:), (r8 == 0));
    r21 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 2, &local_0x48, &local_0x0, v5, v6);

label_0x3fb558: ;
    return;

label_0x3fb414: ;
label_0x3fb444: ;
    return;
}

// [0x3fb570..0x3fb57c]
- (id)recommendLbl {
    return self->_recommendLbl;
}

// [0x3fb57c..0x3fb5a8]
- (void)setRecommendLbl:(id)recommendLbl {
    self->_recommendLbl = recommendLbl;
    return;
}

// [0x3fb5a8..0x3fb5b4]
- (id)audioRow {
    return self->_audioRow;
}

// [0x3fb5b4..0x3fb5e0]
- (void)setAudioRow:(id)audioRow {
    self->_audioRow = audioRow;
    return;
}

// [0x3fb5e0..0x3fb5ec]
- (id)audioIconIV {
    return self->_audioIconIV;
}

// [0x3fb5ec..0x3fb618]
- (void)setAudioIconIV:(id)audioIconIV {
    self->_audioIconIV = audioIconIV;
    return;
}

// [0x3fb618..0x3fb624]
- (id)audioLbl {
    return self->_audioLbl;
}

// [0x3fb624..0x3fb650]
- (void)setAudioLbl:(id)audioLbl {
    self->_audioLbl = audioLbl;
    return;
}

// [0x3fb650..0x3fb65c]
- (NSInteger)activeIndex {
    return self->_activeIndex;
}

// [0x3fb65c..0x3fb668]
- (void)setActiveIndex:(NSInteger)activeIndex {
    self->_activeIndex = activeIndex;
    return;
}

// [0x3fb668..0x3fb674]
- (BOOL)canCycle {
    return self->_canCycle;
}

// [0x3fb674..0x3fb680]
- (void)setCanCycle:(BOOL)canCycle {
    self->_canCycle = canCycle;
    return;
}


@end
