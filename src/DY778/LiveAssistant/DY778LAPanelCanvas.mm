// ============================================================================
//  DY778LAPanelCanvas.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPanelCanvas : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x885430 | Instance Size: 200 bytes
//  Members   : 13 ivars, 17 properties, 34 methods, 13 helper/hook funcs
//  Class Refs: AWEMaskWindow, DAITheme, DY778LAEntry, NSDictionary, NSMutableArray, NSNotificationCenter, NSNumber, NSOperationQueue (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2796fc..0x279770] // Refs: NSThread
DYVal hook_or_fn_0x2796fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!arg0) goto label_0x27976c;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x279754;
    r2 = [(id)g_data_0x88e870 host];
    if (r2 != arg0) goto label_0x279754;
    r3 = [(id)g_data_0x88e870 pauseIfCovered];
    if ((r3 & 1)) goto label_0x279754;
    r4 = hook_or_fn_0x2eb0d4(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x279770(arg0, arg1, arg2, arg3);
    return arg0;

label_0x27976c: ;
    return v0;

label_0x279754: ;
    return (DYVal)DYVal();
}

// [0x279770..0x279814]
DYVal hook_or_fn_0x279770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x279814(arg0, v30, arg2, arg3);
    r2 = [(id)r1 count];
    if (!r2) goto label_0x2797f8;
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be64, 0, 1);
    r4 = [(id)r1 allValues];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x2797f4;

label_0x2797c8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2797d8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x2798e0((*v8)[0]);
    if ((0 + 1) < r5) goto label_0x2797cc;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x2797c8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x279810;
    return arg0;

label_0x279810: ;

label_0x2797cc: ;
label_0x2797d8: ;
label_0x2797f4: ;
label_0x2797f8: ;
    return (DYVal)DYVal();
}

// [0x279814..0x2798e0] // Refs: DY778LAEntry, NSDictionary
DYVal hook_or_fn_0x279814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be64, arg2, arg3);
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x279864;
    goto label_0x2798c4;

label_0x279864: ;
    r4 = [DY778LAEntry class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r4);
    if (!(r5 & 1)) goto label_0x2798c0;
    r6 = [(id)r1 kind];
    r7 = [r1[0xc18] dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    goto label_0x2798c4;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2798dc;
    return NSDictionary0__struct;

label_0x2798dc: ;

label_0x2798c0: ;
label_0x2798c4: ;
    return (DYVal)DYVal();
}

// [0x2798e0..0x279980]
DYVal hook_or_fn_0x2798e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    if (!arg0) goto label_0x27997c;
    r1 = [(id)arg0 recordGifts:0];
    r2 = [(id)arg0 pkBar];
    r3 = [(id)r2 stop];
    r4 = [(id)arg0 setPkBar:0];
    r5 = [(id)g_data_0x88e5f8 removeObject:arg0];
    r6 = [(id)arg0 button];
    r7 = [(id)r6 removeFromSuperview];
    r8 = [(id)arg0 panel];
    r9 = [(id)r8 stop];
    r10 = [(id)arg0 overlay];
    r11 = [(id)r10 closeAnimated:0];
    return r10;

label_0x27997c: ;
    return v0;
}

// [0x279980..0x2799e4] // GlobalBlock struct @ 0x745168 | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x279980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [NSOperationQueue mainQueue];
    r3 = [(id)r1 addObserverForName:@"DY778LAWillInvalidateCredentialsNotification" object:0 queue:r2 usingBlock:__global_block_0x2799e4];
    return r1;
}

// [0x2799e4..0x279a70] // GlobalBlock struct @ 0x745188
DYVal __global_block_invoke_0x2799e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88e5f8 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x279a58;

label_0x279a18: ;
    if ((*v8) == g_data_0x88e000) goto label_0x279a28;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] host];
    r5 = hook_or_fn_0x2796fc(r4);
    if ((0 + 1) < r2) goto label_0x279a1c;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x279a18;
    if ((*stack_chk_guard) != (*v8)) goto label_0x279a6c;
    return r1;

label_0x279a6c: ;

label_0x279a1c: ;
label_0x279a28: ;
label_0x279a58: ;
    return (DYVal)DYVal();
}

// [0x279a70..0x279b04]
DYVal hook_or_fn_0x279a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!g_data_0x88e5f0) goto label_0x279aac;
    r1 = [(id)g_data_0x88e5f0 source];
    if (r1 == arg0) goto label_0x279ab4;

label_0x279aac: ;
    goto label_0x279af0;

label_0x279ab4: ;
    r2 = hook_or_fn_0x2f7764(arg1);
    if (!r2) goto label_0x279ad8;
    goto label_0x279aec;

label_0x279ad8: ;
    r3 = hook_or_fn_0x2f7764(arg0);
    return r3;

label_0x279aec: ;
label_0x279af0: ;
    return (DYVal)DYVal();
}

// [0x279b04..0x279dec] // Refs: NSDictionary, UIWindow
DYVal hook_or_fn_0x279b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x50, local_0x68, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = [UIWindow class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x279c64;
    r3 = [(id)g_data_0x88e5f8 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (!r4) goto label_0x279c78;

label_0x279b60: ;
    if ((*v8) == g_data_0x88e000) goto label_0x279b70;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] host];
    r7 = [(id)r6 viewIfLoaded];
    r8 = [(id)r7 window];
    r9 = hook_or_fn_0x279dec(r8, arg0);
    if (!r9) goto label_0x279c44;
    r10 = [(id)arg1 length];
    if (!r10) goto label_0x279bdc;
    r11 = [(*v8)[0] room];
    r12 = [(id)arg1 isEqual:r11];
    if (!(r12 & 1)) goto label_0x279bf8;

label_0x279bdc: ;
    r13 = [(*v8)[0] contextValid];
    if (!r10) goto label_0x279c00;
    if ((r13 & 1)) goto label_0x279c04;
    goto label_0x279c44;
    goto label_0x279c44;

label_0x279c00: ;
    if (!r13) goto label_0x279c44;

label_0x279c04: ;
    if (!0) goto label_0x279c3c;
    r14 = [0 host];
    r15 = [(*v8)[0] host];
    if (r14 != r15) goto label_0x279c6c;
    goto label_0x279c44;
    if ((0 + 1) < r4) goto label_0x279b64;
    r16 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (r16) goto label_0x279b60;
    goto label_0x279c7c;

label_0x279c64: ;
    goto label_0x279dcc;
    goto label_0x279c80;

label_0x279c78: ;

label_0x279c7c: ;
    if ((0 & 1)) goto label_0x279dc4;
    if (!0) goto label_0x279dc8;
    r17 = [0 host];
    r18 = [0 room];
    r19 = hook_or_fn_0x2771d4(r17, r18);
    r20 = [0 audienceUID];
    r21 = [(id)r20 length];
    if (r21) goto label_0x279d1c;
    r22 = [(id)r19 objectForKeyedSubscript:@"uid"];
    r23 = hook_or_fn_0x2a1c1c(r22, r18, @"uid");
    r24 = [0 setAudienceUID:r23];

label_0x279d1c: ;
    r25 = [0 room];
    r26 = [0 audienceUID];
    r27 = [(id)r19 objectForKeyedSubscript:@"sec"];
    r28 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    goto label_0x279dc8;

label_0x279dc4: ;

label_0x279dc8: ;
    if ((*stack_chk_guard) != v8) goto label_0x279de8;
    return r28;

label_0x279de8: ;

label_0x279b64: ;
label_0x279b70: ;
label_0x279bf8: ;
label_0x279c3c: ;
label_0x279c44: ;
label_0x279c6c: ;
label_0x279c80: ;
label_0x279dcc: ;
    return (DYVal)DYVal();
}

// [0x279dec..0x279ef8] // Refs: AWEMaskWindow
DYVal hook_or_fn_0x279dec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    if (!arg0) goto label_0x279edc;
    if (!arg1) goto label_0x279edc;
    if (arg0 == arg1) goto label_0x279e54;
    r1 = [(id)arg0 screen];
    r2 = [(id)arg1 screen];
    if (r1 == r2) goto label_0x279e5c;
    goto label_0x279edc;

label_0x279e54: ;
    goto label_0x279edc;

label_0x279e5c: ;
    r3 = [(id)arg0 windowScene];
    r4 = [(id)arg1 windowScene];
    if (!r3) goto label_0x279e94;
    if (!r4) goto label_0x279e94;

label_0x279e8c: ;
    goto label_0x279ed4;

label_0x279e94: ;
    if (!v8) goto label_0x279ed0;
    if (!r3) goto label_0x279ed4;
    if (r4) goto label_0x279ed4;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEMaskWindow")) goto label_0x279ed4;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, DY_SDK_CALL(NSClassFromString, @"AWEMaskWindow"));
    if (!(r5 & 1)) goto label_0x279ef0;
    r6 = [(id)r3 activationState];
    goto label_0x279e8c;

label_0x279ed0: ;
    return 1;

label_0x279ef0: ;
    goto label_0x279ed4;

label_0x279ed4: ;
label_0x279edc: ;
    return (DYVal)DYVal();
}

// [0x279ef8..0x279f40]
DYVal hook_or_fn_0x279ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 window];
    r2 = hook_or_fn_0x279b04(r1, arg1, arg2, arg3);
    return r2;
}

// [0x279f40..0x27a134]
DYVal hook_or_fn_0x279f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x27a0e0;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x27a0e0;
    r3 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", arg1, v30, arg3);
    if (!r3) goto label_0x27a0e0;
    r4 = [(id)g_data_0x88e5f8 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r5) goto label_0x27a10c;

label_0x279fc0: ;
    if ((*v8) == g_data_0x88e000) goto label_0x279fd4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x279fd4: ;
    r7 = [v8[0] room];
    r8 = [(id)r7 isEqual:arg1];
    if (!r8) goto label_0x27a088;
    r9 = [v8[0] host];
    r10 = [(id)r9 viewIfLoaded];
    r11 = [(id)r10 window];
    r12 = [(id)arg0 window];
    r13 = hook_or_fn_0x279dec(r11, r12, arg1);
    if (!r13) goto label_0x27a090;
    r14 = [v8[0] contextValid];
    if (!r14) goto label_0x27a0c0;
    if (!0) goto label_0x27a078;
    if (0 != v8[0]) goto label_0x27a100;
    goto label_0x27a0a8;

label_0x27a088: ;
    goto label_0x27a0ac;

label_0x27a0a8: ;
    if ((0 + 1) < arg1) goto label_0x279fc8;
    goto label_0x27a0d0;

label_0x27a0c0: ;
    goto label_0x27a0b4;
    r15 = [(id)r4 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r15) goto label_0x279fc0;
    goto label_0x27a110;

label_0x27a0e0: ;
    if ((*stack_chk_guard) != v8) goto label_0x27a130;
    return 0;
    goto label_0x27a128;

label_0x27a10c: ;
    r16 = [0 roomGifts];
    goto label_0x27a0e4;

label_0x27a130: ;

label_0x279fc8: ;
label_0x27a078: ;
label_0x27a090: ;
label_0x27a0ac: ;
label_0x27a0b4: ;
label_0x27a0d0: ;
label_0x27a0e4: ;
label_0x27a100: ;
label_0x27a110: ;
label_0x27a128: ;
    return (DYVal)DYVal();
}

// [0x27af48..0x27afa4]
DYVal hook_or_fn_0x27af48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    double d1 = 0.0, d2 = 0.0;
    if (((d1 + -16) - d2) <= 0.0) goto label_0x27afa0;
    return v30;

label_0x27afa0: ;
    return (DYVal)DYVal();
}

// [0x27afa4..0x27b054]
DYVal hook_or_fn_0x27afa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg1 + 0x20) = 0.6;
    return arg0;
}

#pragma mark - @implementation DY778LAPanelCanvas

@implementation DY778LAPanelCanvas

// [0x27a134..0x27a368]
- (id)initWithContent:(id)content {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(content, d1, d2, d3)];
    if (!r1) goto label_0x27a358;
    *(&(r1->_style) + 0x20) = 0x3fd1eb851eb851ec;
    *(&(r1->_style) + 0x28) = 1;
    *(&(r1->_style) + 0x2c) = 0;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIButton buttonWithType:0];
    r1->_outside = r4;
    r5 = [r1->_outside setIsAccessibilityElement:0];
    r6 = [r1->_outside addTarget:r1 action:@selector(outsideTapped) forControlEvents:64];
    r7 = [(id)r1 addSubview:r1->_outside];
    r8 = [UIView new];
    r1->_card = r8;
    r9 = [DAITheme cardBg];
    r10 = [r1->_card setBackgroundColor:r9];
    r11 = [r1->_card setClipsToBounds:1];
    r12 = [r1->_card layer];
    r13 = [(id)r12 setCornerCurve:(*kCACornerCurveContinuous)];
    r14 = [(id)r1 addSubview:r1->_card];
    r1->_content = content;
    r15 = [r1->_card addSubview:content];
    r16 = [UIView new];
    r1->_handle = r16;
    r17 = [UIColor secondaryLabelColor];
    r18 = [(id)r17 colorWithAlphaComponent:content];
    r19 = [r1->_handle setBackgroundColor:r18];
    r20 = [r1->_handle layer];
    r21 = [(id)r20 setCornerRadius:2];
    r22 = [r1->_handle setUserInteractionEnabled:0];
    r23 = [r1->_card addSubview:r1->_handle];
    r24 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(dragPanel:)];
    r1->_drag = r24;
    r25 = [r1->_drag setMaximumNumberOfTouches:1];
    r26 = [r1->_drag setDelegate:r1];
    r27 = [r1->_card addGestureRecognizer:r1->_drag];
    return r1;

label_0x27a358: ;
    return (id)DYVal();
}

// [0x27a368..0x27a3d0]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [DAITheme cardBg];
    r3 = [self card];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self setNeedsLayout];
    return;
}

// [0x27a3d0..0x27a44c]
- (void)setStyle:(void *)style {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    r1 = hook_or_fn_0x27afa4(&local_0x30, &local_0x0, style);
    r2 = [self drag];
    r3 = [(id)r2 setEnabled:&(self->_style)[0x28]];
    [self setNeedsLayout];
    return;
}

// [0x27a44c..0x27a490]
- (void)setNormalizedPosition:(CGPoint)normalizedPosition {
    [self setNeedsLayout];
    return;
}

// [0x27a490..0x27a4d4]
- (CGRect)safeBounds {
    DYVal r1, r2;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self bounds];
    r2 = [self safeAreaInsets];
    return CGRectMake((d0 + d2), (d1 + d3), d2, (d11 - (d0 + d2)));
}

// [0x27a4d4..0x27aa04]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x80;
    DYVal v2, v29, v3, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self outside];
    r4 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [self style];
    r6 = [UIColor colorWithWhite:v2 alpha:v3];
    r7 = [self outside];
    r8 = [(id)r7 setBackgroundColor:r6];
    r9 = [self safeBounds];
    r10 = [self style];
    r11 = [self normalizedPosition];
    r12 = [self normalizedPosition];
    r13 = [self traitCollection];
    r14 = [(id)r13 preferredContentSizeCategory];
    r15 = DY_SDK_CALL(UIContentSizeCategoryIsAccessibilityCategory, r14, @selector(layoutSubviews), r6);
    if (v9 <= 9218868437227405311) goto label_0x27a5f0;
    goto label_0x27a700;

label_0x27a5f0: ;
    if (d1 > 80) goto label_0x27a700;
    if (((v9 > v8) & 1)) goto label_0x27a708;
    r16 = hook_or_fn_0x27afa4(&local_0x80, (v29 - 0x90));
    goto label_0x27a708;

label_0x27a700: ;

label_0x27a708: ;
    r17 = [self card];
    r18 = [(id)r17 setHidden:r13];
    if ((r13 & 1)) goto label_0x27a9e4;
    r19 = [self card];
    r20 = [(id)r19 setFrame:CGRectMake(d0, d1, d2, d3)];
    r21 = [self style];
    r22 = [self card];
    r23 = [(id)r22 layer];
    r24 = [(id)r23 setCornerRadius:d0];
    r25 = [self style];
    r26 = [self card];
    r27 = [(id)r26 setAlpha:d0];
    r28 = [self style];
    r29 = [self style];
    r30 = [self handle];
    r31 = [(id)r30 setHidden:r13];
    r32 = [self handle];
    r33 = [(id)r32 setFrame:CGRectMake((14 + -32), 5, 32, 3)];
    r34 = [self lastScale];
    if ((14 + -32) <= 0.0001) goto label_0x27a93c;
    r35 = [self content];
    r36 = [NSNumber numberWithDouble:(14 + -32)];
    r37 = DY_SDK_CALL(objc_setAssociatedObject, r35, 0x88bb50, r36, 1);
    r38 = [self setLastScale:r36];
    r39 = [self content];
    r40 = [NSMutableArray arrayWithObject:r39];
    r41 = [(id)r40 count];
    if (!r41) goto label_0x27a938;
    r42 = [(id)r40 lastObject];
    r43 = [(id)r40 removeLastObject];
    r44 = [UIControl class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r44, r39, 1);
    if (!(r45 & 1)) goto label_0x27a918;
    r46 = [(id)r42 setNeedsLayout];

label_0x27a918: ;
    r47 = [(id)r42 subviews];
    r48 = [(id)r40 addObjectsFromArray:r47];
    goto label_0x27a8e0;

label_0x27a93c: ;
    r49 = [self content];
    r50 = [(id)r49 setBounds:v2];
    r51 = [self content];
    r52 = [(id)r51 setCenter:v2];
    r53 = DY_SDK_CALL(CGAffineTransformMakeScale, r51);
    r54 = [self content];
    r55 = [(id)r54 setTransform:(v29 - 0x90)];
    r56 = [self content];
    r57 = [(id)r56 setNeedsLayout];

label_0x27a9e4: ;
    return;

label_0x27a8e0: ;
label_0x27a938: ;
    return;
}

// [0x27aa04..0x27aa50]
- (void)outsideTapped {
    DYVal r1, r2;
    r1 = [self outsideAction];
    if (!r1) goto label_0x27aa48;
    r2 = [self outsideAction];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x27aa48: ;
    return;
}

// [0x27aa50..0x27ab84]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    double d8 = 0.0;
    r1 = [self style];
    if (&local_0x0 != 1) goto label_0x27ab54;
    r2 = [self card];
    r3 = [shouldReceiveTouch locationInView:r2];
    if (d8 > 96) goto label_0x27ab64;
    if (d8 > 0.0) goto label_0x27ab64;
    r4 = shouldReceiveTouch.view;
    if (!r4) goto label_0x27ab34;

label_0x27aadc: ;
    r5 = [self card];
    if (r4 == r5) goto label_0x27ab34;
    r6 = [UIControl class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r6);
    if ((r7 & 1)) goto label_0x27ab5c;
    r8 = [UIScrollView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r8);
    if ((r9 & 1)) goto label_0x27ab5c;
    r10 = [(id)r4 superview];
    if (r10) goto label_0x27aadc;
    r11 = [self drag];
    goto label_0x27ab60;

label_0x27ab54: ;
    goto label_0x27ab64;

label_0x27ab5c: ;
    return 0;

label_0x27ab34: ;
label_0x27ab60: ;
label_0x27ab64: ;
    return (BOOL)DYVal();
}

// [0x27ab84..0x27ad3c]
- (void)dragPanel:(id)dragPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2;
    r1 = [dragPanel state];
    if (r1 != 1) goto label_0x27abe8;
    r2 = [self card];
    r3 = [(id)r2 frame];
    r4 = [self setDragOrigin:dragPanel];
    r5 = [self normalizedPosition];
    r6 = [self setDragPosition:dragPanel];
    r7 = [self safeBounds];
    r8 = [self setDragSafe:dragPanel];

label_0x27abe8: ;
    r9 = [self dragSafe];
    r10 = [self safeBounds];
    r11 = DY_SDK_CALL(CGRectEqualToRect, r10);
    if (!(r11 & 1)) goto label_0x27ace8;
    r12 = [dragPanel state];
    if (r12 == 2) goto label_0x27ac18;
    r13 = [dragPanel state];
    if (r13 != 3) goto label_0x27ad10;
    r14 = [dragPanel translationInView:self];
    r15 = [self safeBounds];
    r16 = [self dragOrigin];
    r17 = [self card];
    r18 = [(id)r17 bounds];
    r19 = hook_or_fn_0x27af48(r18, self);
    r20 = [self dragOrigin];
    r21 = [self card];
    r22 = [(id)r21 bounds];
    r23 = hook_or_fn_0x27af48(r22, self);
    r24 = [self setNormalizedPosition:self];
    r25 = [self layoutIfNeeded];
    r26 = [dragPanel state];
    if (r26 != 3) goto label_0x27ad04;
    r27 = [self positionChanged];
    if (!r27) goto label_0x27ad04;
    r28 = [self positionChanged];
    r29 = [self normalizedPosition];
    r30 = (r28[0x10])(r28, self);
    goto label_0x27ad04;
    r31 = [dragPanel setEnabled:0];
    r32 = [self style];
    r33 = [dragPanel setEnabled:0];
    return;
    r34 = [dragPanel state];
    if (r34 == 4) goto label_0x27ad28;
    r35 = [dragPanel state];
    if (r35 != 5) goto label_0x27ad04;

label_0x27ad28: ;
    r36 = [self dragPosition];
    r37 = [self setNormalizedPosition:v2];
    goto label_0x27ad04;

label_0x27ac18: ;
label_0x27ace8: ;
label_0x27ad04: ;
label_0x27ad10: ;
    return;
}

// [0x27ad3c..0x27ad58]
- (void *)style {
    return self->_style;
}

// [0x27ad58..0x27ad64]
- (CGPoint)normalizedPosition {
    return self->_normalizedPosition;
}

// [0x27ad64..0x27ad70]
- (id /* block */)outsideAction {
    return self->_outsideAction;
}

// [0x27ad70..0x27ad7c]
- (void)setOutsideAction:(id /* block */)outsideAction {
    self->_outsideAction = outsideAction;
    return;
}

// [0x27ad7c..0x27ad88]
- (id /* block */)positionChanged {
    return self->_positionChanged;
}

// [0x27ad88..0x27ad94]
- (void)setPositionChanged:(id /* block */)positionChanged {
    self->_positionChanged = positionChanged;
    return;
}

// [0x27ad94..0x27ada0]
- (id)card {
    return self->_card;
}

// [0x27ada0..0x27adcc]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x27adcc..0x27add8]
- (id)content {
    return self->_content;
}

// [0x27add8..0x27ae04]
- (void)setContent:(id)content {
    self->_content = content;
    return;
}

// [0x27ae04..0x27ae10]
- (id)handle {
    return self->_handle;
}

// [0x27ae10..0x27ae3c]
- (void)setHandle:(id)handle {
    self->_handle = handle;
    return;
}

// [0x27ae3c..0x27ae48]
- (id)outside {
    return self->_outside;
}

// [0x27ae48..0x27ae74]
- (void)setOutside:(id)outside {
    self->_outside = outside;
    return;
}

// [0x27ae74..0x27ae80]
- (id)drag {
    return self->_drag;
}

// [0x27ae80..0x27aeac]
- (void)setDrag:(id)drag {
    self->_drag = drag;
    return;
}

// [0x27aeac..0x27aeb8]
- (CGPoint)dragOrigin {
    return self->_dragOrigin;
}

// [0x27aeb8..0x27aec4]
- (void)setDragOrigin:(CGPoint)dragOrigin {
    self->_dragOrigin = dragOrigin;
    return;
}

// [0x27aec4..0x27aed0]
- (CGPoint)dragPosition {
    return self->_dragPosition;
}

// [0x27aed0..0x27aedc]
- (void)setDragPosition:(CGPoint)dragPosition {
    self->_dragPosition = dragPosition;
    return;
}

// [0x27aedc..0x27aee8]
- (CGRect)dragSafe {
    return self->_dragSafe;
}

// [0x27aee8..0x27aef4]
- (void)setDragSafe:(CGRect)dragSafe {
    self->_dragSafe = dragSafe;
    return;
}

// [0x27aef4..0x27af00]
- (double)lastScale {
    return self->_lastScale;
}

// [0x27af00..0x27af0c]
- (void)setLastScale:(double)lastScale {
    self->_lastScale = lastScale;
    return;
}

// [0x27af0c..0x27af48]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
