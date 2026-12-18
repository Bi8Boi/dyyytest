// ============================================================================
//  TKPureCardViewState.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKPureCardViewState : NSObject
//  Layout    : Binary Class @ 0x882ff0 | Instance Size: 144 bytes
//  Members   : 16 ivars, 16 properties, 39 methods, 1 helper/hook funcs
//  Class Refs: CATransaction, NSThread
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x18f3b4..0x18f400]
DYVal hook_or_fn_0x18f3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88d430 != -1) goto label_0x18f3e8;

label_0x18f3d0: ;
    return g_data_0x88d428;

label_0x18f3e8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d430, __global_block_0x18f400);
    goto label_0x18f3d0;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKPureCardViewState

@implementation TKPureCardViewState

// [0x18ed04..0x18ee68]
- (void)applyCorners {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self layer];
    if (!r1) goto label_0x18ee5c;
    r2 = [self view];
    if (!r2) goto label_0x18ee5c;
    r3 = [self applying];
    if ((r3 & 1)) goto label_0x18ee5c;
    r4 = [(id)r1 masksToBounds];
    if (!r4) goto label_0x18edb4;
    r5 = [(id)r1 maskedCorners];
    if (r5 != 15) goto label_0x18edb4;
    r6 = [(id)r1 cornerRadius];
    r7 = [self radius];
    if (d8 != d0) goto label_0x18edb4;
    r8 = [(id)r1 cornerCurve];
    r9 = [(id)r8 isEqualToString:(*kCACornerCurveContinuous)];
    if ((r9 & 1)) goto label_0x18ee5c;
    r10 = [self setApplying:1];
    r11 = [CATransaction begin];
    r12 = [CATransaction setDisableActions:1];
    r13 = [(id)r1 cornerRadius];
    r14 = [self radius];
    if (d8 == d0) goto label_0x18edf4;
    r15 = [self radius];
    r16 = [(id)r1 setCornerRadius:d0];

label_0x18edf4: ;
    r17 = [(id)r1 maskedCorners];
    if (r17 == 15) goto label_0x18ee0c;
    r18 = [(id)r1 setMaskedCorners:15];

label_0x18ee0c: ;
    r19 = [(id)r1 cornerCurve];
    r20 = [(id)r19 isEqualToString:(*kCACornerCurveContinuous)];
    if ((r20 & 1)) goto label_0x18ee38;
    r21 = [(id)r1 setCornerCurve:(*kCACornerCurveContinuous)];

label_0x18ee38: ;
    r22 = [(id)r1 masksToBounds];
    if ((r22 & 1)) goto label_0x18ee4c;
    r23 = [(id)r1 setMasksToBounds:1];

label_0x18ee4c: ;
    r24 = [CATransaction commit];
    r25 = [self setApplying:0];

label_0x18ee5c: ;
    return;

label_0x18edb4: ;
    return;
}

// [0x18ee68..0x18ef34]
- (void)observeValueForKeyPath:(id)observeValueForKeyPath ofObject:(id)ofObject change:(id)change context:(void *)context {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    if (context == g_data_0x88a680) goto label_0x18eec8;
    r1 = [super observeValueForKeyPath:observeValueForKeyPath ofObject:ofObject change:change context:context];
    goto label_0x18ef28;

label_0x18eec8: ;
    r2 = [self applying];
    if ((r2 & 1)) goto label_0x18ef28;
    r3 = [self layer];
    if (ofObject != r3) goto label_0x18ef28;
    r4 = [NSThread isMainThread];
    if (!r4) goto label_0x18ef0c;
    r5 = [self applyCorners];
    goto label_0x18ef28;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;

label_0x18ef0c: ;
label_0x18ef28: ;
    return;
}

// [0x18ef34..0x18f070]
- (void)roundWithRadius:(double)radius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [self setRounding:1];
    r2 = [self layer];
    if (r2) goto label_0x18f04c;
    r3 = [self view];
    r4 = [(id)r3 layer];
    r5 = [(id)r4 cornerRadius];
    r6 = [self setOriginalRadius:1];
    r7 = [(id)r4 cornerCurve];
    r8 = [self setOriginalCurve:r7];
    r9 = [(id)r4 maskedCorners];
    r10 = [self setOriginalCorners:r9];
    r11 = [(id)r4 masksToBounds];
    r12 = [self setOriginalClips:r11];
    r13 = [self setLayer:r4];
    r14 = hook_or_fn_0x18f3b4(r13, v30, r4);
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x18f044;

label_0x18f008: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x18f018;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x18f018: ;
    r17 = [(id)r4 addObserver:self forKeyPath:v8[0] options:0 context:g_data_0x88a680];
    if ((0 + 1) < r15) goto label_0x18f00c;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r18) goto label_0x18f008;
    r19 = [self setRadius:&local_0x0];
    r20 = [self applyCorners];
    if ((*stack_chk_guard) != v8) goto label_0x18f06c;
    return;

label_0x18f06c: ;

label_0x18f00c: ;
label_0x18f044: ;
label_0x18f04c: ;
    return;
}

// [0x18f070..0x18f10c]
- (void)stopObserving {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!self[0x18]) goto label_0x18f0f8;
    r1 = hook_or_fn_0x18f3b4(self, v30);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x18f0f0;

label_0x18f0b4: ;
    if ((*v8) == (*self[0x18])) goto label_0x18f0c4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x18f0c4: ;
    r4 = [self[0x18] removeObserver:self forKeyPath:v8[0] context:g_data_0x88a680];
    if ((0 + 1) < r2) goto label_0x18f0b8;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x18f0b4;
    *(self + 0x18) = 0;
    if ((*stack_chk_guard) != v8) goto label_0x18f108;
    return;

label_0x18f108: ;

label_0x18f0b8: ;
label_0x18f0f0: ;
label_0x18f0f8: ;
    return;
}

// [0x18f10c..0x18f26c]
- (void)restoreUnusedProperties {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self layer];
    if (!r1) goto label_0x18f194;
    r2 = [self rounding];
    if ((r2 & 1)) goto label_0x18f194;
    r3 = [self stopObserving];
    r4 = [self originalRadius];
    r5 = [(id)r1 setCornerRadius:d0];
    r6 = [self originalCurve];
    r7 = [(id)r1 setCornerCurve:r6];
    r8 = [self originalCorners];
    r9 = [(id)r1 setMaskedCorners:r8];
    r10 = [self originalClips];
    r11 = [(id)r1 setMasksToBounds:r10];

label_0x18f194: ;
    r12 = [self view];
    r13 = [self moved];
    if (!r13) goto label_0x18f1e8;
    r14 = [self positioning];
    if ((r14 & 1)) goto label_0x18f1e8;
    if (!r12) goto label_0x18f1e0;
    r15 = [(id)r12 frame];
    r16 = [self appliedFrame];
    r17 = DY_SDK_CALL(CGRectEqualToRect, r16);
    if (!r17) goto label_0x18f1e0;
    r18 = [self originalFrame];
    r19 = [(id)r12 setFrame:CGRectMake(d0, d1, d2, d3)];
    r20 = [self setMoved:0];

label_0x18f1e8: ;
    r21 = [self appliedColor];
    if (!r21) goto label_0x18f25c;
    r22 = [self coloring];
    if ((r22 & 1)) goto label_0x18f25c;
    r23 = [(id)r12 backgroundColor];
    r24 = [self appliedColor];
    r25 = [(id)r23 isEqual:r24];
    if (!r25) goto label_0x18f254;
    r26 = [self originalColor];
    r27 = [(id)r12 setBackgroundColor:r26];
    r28 = [self setAppliedColor:0];
    return;

label_0x18f1e0: ;
label_0x18f254: ;
label_0x18f25c: ;
    return;
}

// [0x18f26c..0x18f2a4]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self stopObserving];
    r2 = [super dealloc];
    return;
}

// [0x18f2a4..0x18f2b8]
- (id)view {
    return self->_view;
}

// [0x18f2b8..0x18f2bc]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x18f2bc..0x18f2c0]
- (id)layer {
    return self->_layer;
}

// [0x18f2c0..0x18f2dc]
- (void)setLayer:(id)layer {
    self->_layer = layer;
    return;
}

// [0x18f2dc..0x18f2e0]
- (double)radius {
    return self->_radius;
}

// [0x18f2e0..0x18f2e4]
- (void)setRadius:(double)radius {
    self->_radius = radius;
    return;
}

// [0x18f2e4..0x18f2e8]
- (double)originalRadius {
    return self->_originalRadius;
}

// [0x18f2e8..0x18f2ec]
- (void)setOriginalRadius:(double)originalRadius {
    self->_originalRadius = originalRadius;
    return;
}

// [0x18f2ec..0x18f2f0]
- (BOOL)originalClips {
    return self->_originalClips;
}

// [0x18f2f0..0x18f2f4]
- (void)setOriginalClips:(BOOL)originalClips {
    self->_originalClips = originalClips;
    return;
}

// [0x18f2f4..0x18f2f8]
- (NSUInteger)originalCorners {
    return self->_originalCorners;
}

// [0x18f2f8..0x18f2fc]
- (void)setOriginalCorners:(NSUInteger)originalCorners {
    self->_originalCorners = originalCorners;
    return;
}

// [0x18f2fc..0x18f300]
- (id)originalCurve {
    return self->_originalCurve;
}

// [0x18f300..0x18f304]
- (void)setOriginalCurve:(id)originalCurve {
    self->_originalCurve = originalCurve;
    return;
}

// [0x18f304..0x18f308]
- (BOOL)applying {
    return self->_applying;
}

// [0x18f308..0x18f30c]
- (void)setApplying:(BOOL)applying {
    self->_applying = applying;
    return;
}

// [0x18f30c..0x18f310]
- (id)originalColor {
    return self->_originalColor;
}

// [0x18f310..0x18f32c]
- (void)setOriginalColor:(id)originalColor {
    self->_originalColor = originalColor;
    return;
}

// [0x18f32c..0x18f330]
- (id)appliedColor {
    return self->_appliedColor;
}

// [0x18f330..0x18f34c]
- (void)setAppliedColor:(id)appliedColor {
    self->_appliedColor = appliedColor;
    return;
}

// [0x18f34c..0x18f350]
- (CGRect)originalFrame {
    return self->_originalFrame;
}

// [0x18f350..0x18f354]
- (void)setOriginalFrame:(CGRect)originalFrame {
    self->_originalFrame = originalFrame;
    return;
}

// [0x18f354..0x18f360]
- (CGRect)appliedFrame {
    return self->_appliedFrame;
}

// [0x18f360..0x18f36c]
- (void)setAppliedFrame:(CGRect)appliedFrame {
    self->_appliedFrame = appliedFrame;
    return;
}

// [0x18f36c..0x18f370]
- (BOOL)moved {
    return self->_moved;
}

// [0x18f370..0x18f374]
- (void)setMoved:(BOOL)moved {
    self->_moved = moved;
    return;
}

// [0x18f374..0x18f378]
- (BOOL)rounding {
    return self->_rounding;
}

// [0x18f378..0x18f37c]
- (void)setRounding:(BOOL)rounding {
    self->_rounding = rounding;
    return;
}

// [0x18f37c..0x18f380]
- (BOOL)coloring {
    return self->_coloring;
}

// [0x18f380..0x18f384]
- (void)setColoring:(BOOL)coloring {
    self->_coloring = coloring;
    return;
}

// [0x18f384..0x18f388]
- (BOOL)positioning {
    return self->_positioning;
}

// [0x18f388..0x18f38c]
- (void)setPositioning:(BOOL)positioning {
    self->_positioning = positioning;
    return;
}

// [0x18f38c..0x18f3b4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
