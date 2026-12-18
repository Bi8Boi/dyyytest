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
    r1 = DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(new));
    r2 = DYMsg(r1, @selector(selectionChanged));
    return r1;
}

// [0x4b0784..0x4b078c]
DYVal hook_or_fn_0x4b0784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutSubviews));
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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x8);
    return r1;
}

#pragma mark - @implementation DISegmentedPillControl

@implementation DISegmentedPillControl

// [0x4afeac..0x4b0068]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISegmentedPillControl")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4b005c;
    r2 = hook_or_fn_0x4b07bc(0xeeeef0, 0x222226, frame);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 9);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DISegmentedPillControl *)(id)DYVal(r1))->_buttons = r9;
    ((DISegmentedPillControl *)(id)DYVal(r1))->_enabled = 1;
    r10 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView = r10;
    r11 = hook_or_fn_0x4b07bc(16777215, 0x3a3a40, 0);
    r12 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 7);
    r15 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowColor:), r18);
    r21 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowOpacity:), r18);
    r23 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowRadius:), r18);
    r25 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOffset:), r18);
    r27 = DYMsg(((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView, @selector(setUserInteractionEnabled:), 0);
    r28 = DYMsg(r1, @selector(addSubview:), ((DISegmentedPillControl *)(id)DYVal(r1))->_thumbView);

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
    r1 = DYMsg(self, @selector(setUserInteractionEnabled:), enabled);
    r2 = DYMsg(self, @selector(setAlpha:), 0.42);
    r3 = DYMsg(self, @selector(options));
    r4 = DYMsg(r3, @selector(isEqualToArray:), options);
    if (!(r4 & 1)) goto label_0x4b00f4;
    r5 = DYMsg(options, @selector(count));
    if (!r5) goto label_0x4b01f0;
    r6 = DYMsg(options, @selector(count));
    goto label_0x4b01f4;
    r7 = DYMsg(options, @selector(copy));
    r8 = DYMsg(self, @selector(setOptions:), r7);
    r9 = DYMsg(self, @selector(buttons));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x4b014c;

label_0x4b0120: ;
    if ((*DYVal(v8)) == (*(((r6 - 1) < selectedIndex) ? (r6 - 1) : selectedIndex))) goto label_0x4b0130;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r10) goto label_0x4b0124;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x4b0120;
    r14 = DYMsg(self, @selector(buttons));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    r16 = DYMsg(options, @selector(count));
    if (0 >= r16) goto label_0x4b00d4;
    r17 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r18 = DYMsg(r17, @selector(setTag:), 0);
    r19 = DYMsg(options, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(r17, @selector(setTitle:forState:), r19, 0);
    r21 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleSegmentTap:), 64);
    r22 = DYMsg(self, @selector(addSubview:), r17);
    r23 = DYMsg(self, @selector(buttons));
    r24 = DYMsg(r23, @selector(addObject:), r17);
    goto label_0x4b0178;

label_0x4b01f0: ;

label_0x4b01f4: ;
    self->_selectedIndex = v8;
    r25 = DYMsg(self, @selector(updateTitleStyles));
    r26 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x4b0220;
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
    r1 = DYMsg(self, @selector(buttons));
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x4b0304;
    r3 = DYMsg(self, @selector(selectedIndex));
    r4 = DYMsg(self, @selector(buttons));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r7 = DYMsg(r5, @selector(titleLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    if (0 != r3) goto label_0x4b02e4;
    r9 = hook_or_fn_0x4b078c(r6, r6);
    goto label_0x4b02f0;

label_0x4b02e4: ;
    r10 = hook_or_fn_0x4b079c();
    r11 = DYMsg(r5, @selector(setTitleColor:forState:), r10, 0);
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
    r1 = DYMsg(self, @selector(options));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x4b0470;
    r3 = DYMsg(self, @selector(options));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r4) goto label_0x4b043c;

label_0x4b03b0: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4041000000000000)))) goto label_0x4b03c0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x4b03c0: ;
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x50, 1);
    r8 = DYMsg(v8[0], @selector(sizeWithAttributes:), r7);
    if ((0 + 1) < r4) goto label_0x4b03b4;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r9) goto label_0x4b03b0;
    goto label_0x4b0474;

label_0x4b0470: ;
    if (stack_chk_guard != v8) goto label_0x4b0490;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISegmentedPillControl")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(buttons));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x4b0588;
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(layoutSubviews));

label_0x4b0504: ;
    if (r3 == 0) goto label_0x4b0554;
    r8 = DYMsg(self, @selector(buttons));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(d0, 2, d2, d3));
    goto label_0x4b0504;
    r11 = DYMsg(self, @selector(selectedIndex));
    r12 = DYMsg(self, @selector(thumbView));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, 2, d2, d3));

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
    r1 = DYMsg(self, @selector(enabled));
    if (!r1) goto label_0x4b0658;
    r2 = DYMsg(handleSegmentTap, @selector(tag));
    r3 = DYMsg(self, @selector(selectedIndex));
    if (r2 == r3) goto label_0x4b0658;
    self->_selectedIndex = r2;
    r4 = hook_or_fn_0x4b0764(r3, handleSegmentTap);
    r5 = DYMsg(self, @selector(updateTitleStyles));
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    r7 = DYMsg(self, @selector(onSelect));
    if (!r7) goto label_0x4b0658;
    r8 = DYMsg(self, @selector(onSelect));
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


@end
