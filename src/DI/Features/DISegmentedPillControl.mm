// ============================================================================
//  DISegmentedPillControl.mm
//  Subsystem : DI / Features
//  Hierarchy : DISegmentedPillControl : UIView
//  Layout    : Binary Class @ 0x889300 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 19 methods, 5 helper/hook funcs
//  Class Refs: NSDictionary, NSMutableArray, UIButton, UIColor, UIFont, UISelectionFeedbackGenerator, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b0764..0x4b0784] // Refs: UISelectionFeedbackGenerator
DYVal hook_or_fn_0x4b0764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [UISelectionFeedbackGenerator new];
    r2 = [(id)r1 selectionChanged];
    return r1;
}

// [0x4b0784..0x4b078c]
DYVal hook_or_fn_0x4b0784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutSubviews];
}

// [0x4b078c..0x4b079c]
DYVal hook_or_fn_0x4b078c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    return hook_or_fn_0x4b07bc(0x111113, 0xf5f5f7, v30, arg3);
}

// [0x4b079c..0x4b07bc]
DYVal hook_or_fn_0x4b079c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b07bc(0x6e6e73, 0x8e8e93, arg2, arg3);
}

// [0x4b07bc..0x4b0800] // Refs: UIColor
DYVal hook_or_fn_0x4b07bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIColor colorWithDynamicProvider:&local_0x8];
    return r1;
}

#pragma mark - @implementation DISegmentedPillControl

@implementation DISegmentedPillControl

// [0x4afeac..0x4b0068]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4b005c;
    r2 = hook_or_fn_0x4b07bc(0xeeeef0, 0x222226, frame);
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:9];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerCurve:(*kCACornerCurveContinuous)];
    r8 = [(id)r1 setClipsToBounds:0];
    r9 = [NSMutableArray array];
    r1->_buttons = r9;
    r1->_enabled = 1;
    r10 = [UIView new];
    r1->_thumbView = r10;
    r11 = hook_or_fn_0x4b07bc(16777215, 0x3a3a40, 0);
    r12 = [r1->_thumbView setBackgroundColor:r11];
    r13 = [r1->_thumbView layer];
    r14 = [(id)r13 setCornerRadius:7];
    r15 = [r1->_thumbView layer];
    r16 = [(id)r15 setCornerCurve:(*kCACornerCurveContinuous)];
    r17 = [UIColor blackColor];
    r18 = [(id)r17 CGColor];
    r19 = [r1->_thumbView layer];
    r20 = [(id)r19 setShadowColor:r18];
    r21 = [r1->_thumbView layer];
    r22 = [(id)r21 setShadowOpacity:r18];
    r23 = [r1->_thumbView layer];
    r24 = [(id)r23 setShadowRadius:r18];
    r25 = [r1->_thumbView layer];
    r26 = [(id)r25 setShadowOffset:r18];
    r27 = [r1->_thumbView setUserInteractionEnabled:0];
    r28 = [(id)r1 addSubview:r1->_thumbView];

label_0x4b005c: ;
    return r1;
}

// [0x4b0068..0x4b0224]
- (void)configureWithOptions:(id)options selectedIndex:(NSInteger)selectedIndex enabled:(BOOL)enabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    self->_enabled = enabled;
    r1 = [self setUserInteractionEnabled:enabled];
    r2 = [self setAlpha:0.42];
    r3 = [self options];
    r4 = [(id)r3 isEqualToArray:options];
    if (!(r4 & 1)) goto label_0x4b00f4;
    r5 = options.count;
    if (!r5) goto label_0x4b01f0;
    r6 = options.count;
    goto label_0x4b01f4;
    r7 = options.copy;
    r8 = [self setOptions:r7];
    r9 = [self buttons];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x4b014c;

label_0x4b0120: ;
    if ((*v8) == (*(((r6 - 1) < selectedIndex) ? (r6 - 1) : selectedIndex))) goto label_0x4b0130;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r10) goto label_0x4b0124;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x4b0120;
    r14 = [self buttons];
    r15 = [(id)r14 removeAllObjects];
    r16 = options.count;
    if (0 >= r16) goto label_0x4b00d4;
    r17 = [UIButton buttonWithType:0];
    r18 = [(id)r17 setTag:0];
    r19 = [options objectAtIndexedSubscript:0];
    r20 = [(id)r17 setTitle:r19 forState:0];
    r21 = [(id)r17 addTarget:self action:@selector(handleSegmentTap:) forControlEvents:64];
    r22 = [self addSubview:r17];
    r23 = [self buttons];
    r24 = [(id)r23 addObject:r17];
    goto label_0x4b0178;

label_0x4b01f0: ;

label_0x4b01f4: ;
    self->_selectedIndex = v8;
    r25 = [self updateTitleStyles];
    r26 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x4b0220;
    return;

label_0x4b0220: ;

label_0x4b00d4: ;
label_0x4b00f4: ;
label_0x4b0124: ;
label_0x4b0130: ;
label_0x4b014c: ;
label_0x4b0178: ;
    return;
}

// [0x4b0224..0x4b030c]
- (void)updateTitleStyles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;

label_0x4b024c: ;
    r1 = [self buttons];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x4b0304;
    r3 = [self selectedIndex];
    r4 = [self buttons];
    r5 = [(id)r4 objectAtIndexedSubscript:0];
    r6 = [UIFont systemFontOfSize:0 weight:v3];
    r7 = [(id)r5 titleLabel];
    r8 = [(id)r7 setFont:r6];
    if (0 != r3) goto label_0x4b02e4;
    r9 = hook_or_fn_0x4b078c(r6, r6);
    goto label_0x4b02f0;

label_0x4b02e4: ;
    r10 = hook_or_fn_0x4b079c();
    r11 = [(id)r5 setTitleColor:r10 forState:0];
    goto label_0x4b024c;

label_0x4b0304: ;
    return;

label_0x4b02f0: ;
    return;
}

// [0x4b030c..0x4b0494]
- (double)preferredWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x50, local_0x58, local_0x60;
    DYVal stack_chk_guard, v2, v3, v8;
    r1 = [self options];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x4b0470;
    r3 = [self options];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (!r4) goto label_0x4b043c;

label_0x4b03b0: ;
    if ((*v8) == (*0x4041000000000000)) goto label_0x4b03c0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x4b03c0: ;
    r6 = [UIFont systemFontOfSize:v2 weight:v3];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x50 count:1];
    r8 = [v8[0] sizeWithAttributes:r7];
    if ((0 + 1) < r4) goto label_0x4b03b4;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (r9) goto label_0x4b03b0;
    goto label_0x4b0474;

label_0x4b0470: ;
    if ((*stack_chk_guard) != v8) goto label_0x4b0490;
    return 0.0;

label_0x4b0490: ;

label_0x4b03b4: ;
label_0x4b043c: ;
label_0x4b0474: ;
    return (double)DYVal();
}

// [0x4b0494..0x4b0590]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self buttons];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4b0588;
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, @selector(layoutSubviews));
    r6 = [self bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(layoutSubviews));

label_0x4b0504: ;
    if (r3 == 0) goto label_0x4b0554;
    r8 = [self buttons];
    r9 = [(id)r8 objectAtIndexedSubscript:0];
    r10 = [(id)r9 setFrame:CGRectMake(d0, 2, d2, d3)];
    goto label_0x4b0504;
    r11 = [self selectedIndex];
    r12 = [self thumbView];
    r13 = [(id)r12 setFrame:CGRectMake(d0, 2, d2, d3)];

label_0x4b0588: ;
    return;

label_0x4b0554: ;
    return;
}

// [0x4b0590..0x4b0664]
- (void)handleSegmentTap:(id)handleSegmentTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [self enabled];
    if (!r1) goto label_0x4b0658;
    r2 = [handleSegmentTap tag];
    r3 = [self selectedIndex];
    if (r2 == r3) goto label_0x4b0658;
    self->_selectedIndex = r2;
    r4 = hook_or_fn_0x4b0764(r3, handleSegmentTap);
    r5 = [self updateTitleStyles];
    r6 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r7 = [self onSelect];
    if (!r7) goto label_0x4b0658;
    r8 = [self onSelect];
    (r8[0x10])(r8, r2, 6, &local_0x8);
    return;
    return;

label_0x4b0658: ;
    return;
}

// [0x4b0664..0x4b0670]
- (id)thumbView {
    return self->_thumbView;
}

// [0x4b0670..0x4b069c]
- (void)setThumbView:(id)thumbView {
    self->_thumbView = thumbView;
    return;
}

// [0x4b069c..0x4b06a8]
- (id)buttons {
    return self->_buttons;
}

// [0x4b06a8..0x4b06d4]
- (void)setButtons:(id)buttons {
    self->_buttons = buttons;
    return;
}

// [0x4b06d4..0x4b06e0]
- (id)options {
    return self->_options;
}

// [0x4b06e0..0x4b06ec]
- (void)setOptions:(id)options {
    self->_options = options;
    return;
}

// [0x4b06ec..0x4b06f8]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x4b06f8..0x4b0704]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x4b0704..0x4b0710]
- (BOOL)enabled {
    return self->_enabled;
}

// [0x4b0710..0x4b071c]
- (void)setEnabled:(BOOL)enabled {
    self->_enabled = enabled;
    return;
}

// [0x4b071c..0x4b0728]
- (id /* block */)onSelect {
    return self->_onSelect;
}

// [0x4b0728..0x4b0734]
- (void)setOnSelect:(id /* block */)onSelect {
    self->_onSelect = onSelect;
    return;
}

// [0x4b0734..0x4b0764]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
