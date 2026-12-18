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
    r1 = [(id)arg0 length];
    if (r1) goto label_0x3fac3c;
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x3fad94;
    r3 = [(id)arg0 length];
    r4 = [(id)arg1 length];
    if (!r4) goto label_0x3facb8;
    r5 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@?sec_uid=%@"];
    r6 = [NSString stringWithFormat:@"aweme://user/profile/%@?sec_uid=%@"];
    goto label_0x3fad00;

label_0x3facb8: ;
    r7 = [(id)v0 stringWithFormat:@"snssdk1128://user/profile/%@"];
    r8 = [NSString stringWithFormat:@"aweme://user/profile/%@"];

label_0x3fad00: ;
    r9 = [(id)v0 arrayWithObjects:v2 count:2];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r10) goto label_0x3fad64;

label_0x3fad30: ;
    if ((*v8) == (*v8)) goto label_0x3fad40;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x3faa10((*v8)[0]);
    if ((r12 & 1)) goto label_0x3fad84;
    if ((0 + 1) < r10) goto label_0x3fad34;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r13) goto label_0x3fad30;
    r14 = [(id)r9 firstObject];
    r15 = hook_or_fn_0x3fadc0(r14, &local_0x10, &local_0x58);
    goto label_0x3fad88;

label_0x3fad84: ;
    if ((*stack_chk_guard) != v8) goto label_0x3fadbc;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3fae30;
    r2 = hook_or_fn_0x3faa10(arg0, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3fae30;
    r3 = [NSURL URLWithString:arg0];
    if (!r3) goto label_0x3fae2c;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 openURL:r3 options:NSDictionary0__struct completionHandler:0];

label_0x3fae30: ;
    return arg0;

label_0x3fae2c: ;
    return (DYVal)DYVal();
}

// [0x3fae3c..0x3fae78]
DYVal hook_or_fn_0x3fae3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) openStoryAuthor:arg0[0x20] fromCell:*(arg0 + 0x30)];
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
    r1 = DY_SDK_CALL(CGRectOffset, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [arg0[0x20] setAlpha:0.0];
    r4 = [arg0[0x28] setFrame:CGRectMake(0.0, d1, d2, d3)];
    return [arg0[0x28] setAlpha:1];
}

// [0x3fb6fc..0x3fb744]
DYVal hook_or_fn_0x3fb6fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg1) goto label_0x3fb73c;
    r1 = [arg0[0x20] alpha];
    if (d0 <= 0.05) goto label_0x3fb73c;
    r2 = [arg0[0x20] setHidden:1];
    return [arg0[0x20] setFrame:CGRectMake(d0, 0.05, d2, d3)];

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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3faf88;
    r2 = [(id)r1 setClipsToBounds:0];
    r3 = [(id)r1 setUserInteractionEnabled:0];
    r4 = [UILabel new];
    r1->_recommendLbl = r4;
    r5 = [UIFont systemFontOfSize:0 weight:v3];
    r6 = [r1->_recommendLbl setFont:r5];
    r7 = [r1->_recommendLbl setText:@"为你推荐"];
    r8 = [(id)r1 addSubview:r1->_recommendLbl];
    r9 = [UIView new];
    r1->_audioRow = r9;
    r10 = [r1->_audioRow setAlpha:0.0];
    r11 = [r1->_audioRow setHidden:1];
    r12 = [(id)r1 addSubview:r1->_audioRow];
    r13 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_04_0x5d5314.png */ &kAsset_0x5d5314, 388, r1->_audioRow);
    r14 = [[UIImageView alloc] initWithImage:r13];
    r1->_audioIconIV = r14;
    r15 = [r1->_audioIconIV setContentMode:1];
    r16 = [r1->_audioRow addSubview:r1->_audioIconIV];
    r17 = [UILabel new];
    r1->_audioLbl = r17;
    r18 = [UIFont systemFontOfSize:r1->_audioIconIV weight:v3];
    r19 = [r1->_audioLbl setFont:r18];
    r20 = [r1->_audioLbl setLineBreakMode:4];
    r21 = [r1->_audioRow addSubview:r1->_audioLbl];

label_0x3faf88: ;
    return r1;
}

// [0x3faf94..0x3fafbc]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self stopCycling];
    r2 = [super dealloc];
    return;
}

// [0x3fafbc..0x3fb024]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x3fb014;
    r3 = [self canCycle];
    if (!r3) goto label_0x3fb01c;
    r4 = [self startCyclingIfNeeded];
    goto label_0x3fb01c;

label_0x3fb014: ;
    r5 = [self stopCycling];

label_0x3fb01c: ;
    return;
}

// [0x3fb024..0x3fb1a8]
- (void)configureWithMusicText:(id)musicText color:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = [self stopCycling];
    r2 = [self setActiveIndex:0];
    r3 = musicText.length;
    r4 = [self setCanCycle:(r3 != 0)];
    r5 = [self recommendLbl];
    r6 = [(id)r5 setText:@"为你推荐"];
    r7 = [self recommendLbl];
    r8 = [(id)r7 setTextColor:color];
    r9 = [self recommendLbl];
    r10 = [(id)r9 setAlpha:1];
    r11 = [self recommendLbl];
    r12 = [(id)r11 setHidden:0];
    r13 = [self audioIconIV];
    r14 = [(id)r13 setTintColor:color];
    r15 = [self audioLbl];
    r16 = [(id)r15 setText:((musicText == 0) ? @"" : musicText)];
    r17 = [self audioLbl];
    r18 = [(id)r17 setTextColor:color];
    r19 = [self audioRow];
    r20 = [(id)r19 setAlpha:0.0];
    r21 = [self audioRow];
    r22 = [(id)r21 setHidden:1];
    r23 = [self setNeedsLayout];
    r24 = [self window];
    if (!r24) goto label_0x3fb1a0;
    r25 = [self canCycle];
    if (!r25) goto label_0x3fb1a0;
    [self startCyclingIfNeeded];
    return;

label_0x3fb1a0: ;
    return;
}

// [0x3fb1a8..0x3fb270]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self recommendLbl];
    r7 = [(id)r6 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r8 = [self audioRow];
    r9 = [(id)r8 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r10 = [self audioIconIV];
    r11 = [(id)r10 setFrame:CGRectMake(0.0, 0.5, 12, 12)];
    r12 = [self audioLbl];
    r13 = [(id)r12 setFrame:CGRectMake(17, 0.0, 12, 12)];
    return;
}

// [0x3fb270..0x3fb330]
- (void)startCyclingIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = [self canCycle];
    if (!r1) goto label_0x3fb328;
    if (self->_timer) goto label_0x3fb328;
    *&local_0x28 = /* weak */ self;
    r2 = DY_SDK_CALL(dispatch_source_create, dispatch_source_type_timer, 0, 0, dispatch_main_q);
    self->_timer = r2;
    r3 = DY_SDK_CALL(dispatch_time, 0, 0x83215600, 0, dispatch_main_q);
    r4 = DY_SDK_CALL(dispatch_source_set_timer, self->_timer, r3, 0xee6b2800, 0x8f0d180);
    r5 = DY_SDK_CALL(dispatch_source_set_event_handler, self->_timer, &local_0x0, 0xee6b2800, 0x8f0d180);
    r6 = DY_SDK_CALL(dispatch_resume, self->_timer, &local_0x0, 0xee6b2800, 0x8f0d180);

label_0x3fb328: ;
    return;
}

// [0x3fb330..0x3fb3bc]
- (void)stopCycling {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!self->_timer) goto label_0x3fb35c;
    r1 = DY_SDK_CALL(dispatch_source_cancel, self->_timer);
    self->_timer = 0;

label_0x3fb35c: ;
    r2 = [self recommendLbl];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 removeAllAnimations];
    r5 = [self audioRow];
    r6 = [(id)r5 layer];
    r7 = [(id)r6 removeAllAnimations];
    return;
}

// [0x3fb3bc..0x3fb570]
- (void)performCycleStep {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal v5, v6;
    double d2 = 0.0, d3 = 0.0;
    r1 = [self canCycle];
    if (!r1) goto label_0x3fb558;
    r2 = [self activeIndex];
    if (!r2) goto label_0x3fb404;
    r3 = [self audioRow];
    goto label_0x3fb414;

label_0x3fb404: ;
    r4 = [self recommendLbl];
    r5 = [self activeIndex];
    if (!r5) goto label_0x3fb434;
    r6 = [self recommendLbl];
    goto label_0x3fb444;

label_0x3fb434: ;
    r7 = [self audioRow];
    r8 = [self activeIndex];
    r9 = [self bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9);
    r11 = [self bounds];
    r12 = DY_SDK_CALL(CGRectGetHeight, r11);
    r13 = [(id)r4 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r14 = [(id)r4 setAlpha:1];
    r15 = [(id)r4 setHidden:0];
    r16 = DY_SDK_CALL(CGRectOffset, r15, 0);
    r17 = [(id)r7 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r18 = [(id)r7 setAlpha:0.0];
    r19 = [(id)r7 setHidden:0];
    r20 = [self setActiveIndex:(r8 == 0)];
    r21 = [UIView animateWithDuration:2 delay:&local_0x48 options:&local_0x0 animations:v5 completion:v6];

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

// [0x3fb680..0x3fb6b4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
