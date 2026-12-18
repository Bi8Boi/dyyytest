// ============================================================================
//  TKKSConversationRow.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSConversationRow : UIView
//  Layout    : Binary Class @ 0x882168 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 18 methods, 1 helper/hook funcs
//  Class Refs: UIAction, UIButton, UIColor, UIControl, UIFont, UILongPressGestureRecognizer, UIStackView, UISwipeGestureRecognizer (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x155948..0x1559c0]
DYVal hook_or_fn_0x155948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x28), @selector(window));
    if (!r1) goto label_0x1559b4;
    r2 = DYMsg(*(arg0 + 0x28), @selector(swipeRevealed));
    if (!r2) goto label_0x1559b4;
    r3 = DYMsg(*(arg0 + 0x28), @selector(closeSwipeAnimated:), 1);
    r4 = DYMsg(arg0[0x20], @selector(handler));
    r5 = (r4[0x10])(r4, arg0[0x20], *(arg0 + 0x28), __global_block_0x1559c0);

label_0x1559b4: ;
    return *(arg0 + 0x28);
}

#pragma mark - @implementation TKKSConversationRow

@implementation TKKSConversationRow

// [0x155200..0x1552f0]
- (id)initWithConversationActions:(BOOL)conversationActions {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSConversationRow")), @selector(initWithFrame:), CGRectMake(conversationActions, d1, d2, d3));
    if (!r1) goto label_0x1552e0;
    r2 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r3 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    ((TKKSConversationRow *)(id)DYVal(r1))->_chatContent = r3;
    r4 = DYMsg(r1, @selector(addSubview:), ((TKKSConversationRow *)(id)DYVal(r1))->_chatContent);
    if (!conversationActions) goto label_0x1552dc;
    r5 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleConversationSwipe:));
    r6 = DYMsg(r5, @selector(setDirection:), 2);
    r7 = DYMsg(((TKKSConversationRow *)(id)DYVal(r1))->_chatContent, @selector(addGestureRecognizer:), r5);
    r8 = DYMsg(DYMsg(objc_getClass("UISwipeGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleConversationSwipe:));
    r9 = DYMsg(r8, @selector(setDirection:), 1);
    r10 = DYMsg(r1, @selector(addGestureRecognizer:), r8);
    r11 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleConversationLongPress:));
    r12 = DYMsg(((TKKSConversationRow *)(id)DYVal(r1))->_chatContent, @selector(addGestureRecognizer:), r11);
    return r1;

label_0x1552dc: ;
label_0x1552e0: ;
    return (id)DYVal();
}

// [0x1552f0..0x1553dc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSConversationRow")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(swipeButtons));
    r7 = DYMsg(r6, @selector(arrangedSubviews));
    r8 = DYMsg(r7, @selector(count));
    r9 = DYMsg(self, @selector(swipeRevealed));
    r10 = DYMsg(self, @selector(chatContent));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r12 = DYMsg(self, @selector(swipeButtons));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    return;
}

// [0x1553dc..0x155414]
- (void)closeSwipeAnimated:(BOOL)closeSwipeAnimated {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(swipeRevealed));
    if (!r1) goto label_0x15540c;
    r2 = DYMsg(self, @selector(setSwipeRevealed:), 0);
    DYMsg(self, @selector(updateSwipeLayoutAnimated:), closeSwipeAnimated);
    return;

label_0x15540c: ;
    return;
}

// [0x155414..0x155488]
- (void)updateSwipeLayoutAnimated:(BOOL)updateSwipeLayoutAnimated {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(setNeedsLayout));
    if (!updateSwipeLayoutAnimated) goto label_0x155438;
    r2 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r1, updateSwipeLayoutAnimated);
    if (!(r2 & 1)) goto label_0x15544c;

label_0x155438: ;
    DYMsg(self, @selector(layoutIfNeeded));
    return;

label_0x15544c: ;
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;
}

// [0x155488..0x1554f8]
- (void)handleConversationLongPress:(id)handleConversationLongPress {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(handleConversationLongPress, @selector(state));
    if (r1 != 1) goto label_0x1554ec;
    r2 = DYMsg(self, @selector(onLongPress));
    if (!r2) goto label_0x1554ec;
    r3 = DYMsg(self, @selector(closeSwipeAnimated:), 0);
    r4 = DYMsg(self, @selector(onLongPress));
    r5 = DYMsg(handleConversationLongPress, @selector(locationInView:), self);
    r6 = (r4[0x10])(r4, self, self);

label_0x1554ec: ;
    return;
}

// [0x1554f8..0x155870]
- (void)handleConversationSwipe:(id)handleConversationSwipe {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x20, local_0x50, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(handleConversationSwipe, @selector(direction));
    if (r1 != 1) goto label_0x155538;
    r2 = DYMsg(self, @selector(closeSwipeAnimated:), 1);
    goto label_0x15580c;

label_0x155538: ;
    r3 = DYMsg(self, @selector(swipeRevealed));
    if ((r3 & 1)) goto label_0x15580c;
    r4 = DYMsg(self, @selector(requestSwipeActions));
    if (!r4) goto label_0x15580c;
    r5 = DYMsg(self, @selector(requestSwipeActions));
    r6 = (r5[0x10])(r5);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x155808;
    r8 = DYMsg(self, @selector(onReveal));
    if (!r8) goto label_0x1555c0;
    r9 = DYMsg(self, @selector(onReveal));
    (r9[0x10])(r9, self);
    return;

label_0x1555c0: ;
    r10 = DYMsg(self, @selector(swipeButtons));
    r11 = DYMsg(r10, @selector(removeFromSuperview));
    r12 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r13 = DYMsg(r12, @selector(setDistribution:), 1);
    r14 = DYMsg(self, @selector(setSwipeButtons:), r12);
    r15 = DYMsg(self, @selector(addSubview:), r12);
    *&local_0x98 = /* weak */ self;
    r16 = DYMsg(r6, @selector(reverseObjectEnumerator));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (!r17) goto label_0x1557dc;

label_0x155648: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x155658;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x155658: ;
    r19 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r20 = DYMsg(v8[0], @selector(title));
    r21 = DYMsg(r19, @selector(setTitle:forState:), r20, 0);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r23 = DYMsg(r19, @selector(setTitleColor:forState:), r22, 0);
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r22, 0);
    r25 = DYMsg(r19, @selector(titleLabel));
    r26 = DYMsg(r25, @selector(setFont:), r24);
    r27 = DYMsg(r19, @selector(titleLabel));
    r28 = DYMsg(r27, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r29 = DYMsg(r19, @selector(titleLabel));
    r30 = DYMsg(r29, @selector(setMinimumScaleFactor:), 1);
    r31 = DYMsg(v8[0], @selector(backgroundColor));
    if (r31) goto label_0x155750;
    r32 = DYMsg(objc_getClass("UIColor"), @selector(systemGrayColor));
    r33 = DYMsg(r19, @selector(setBackgroundColor:), r32);
    if (r31) goto label_0x15575c;
    r34 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x20);
    r35 = DYMsg(r19, @selector(addAction:forControlEvents:), r34, 64);
    r36 = DYMsg(r12, @selector(addArrangedSubview:), r19);
    if ((0 + 1) < r17) goto label_0x15564c;
    r37 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xa0, 16);
    if (r37) goto label_0x155648;
    r38 = DYMsg(self, @selector(setNeedsLayout));
    r39 = DYMsg(self, @selector(layoutIfNeeded));
    r40 = DYMsg(self, @selector(setSwipeRevealed:), 1);
    r41 = DYMsg(self, @selector(updateSwipeLayoutAnimated:), 1);
    if (stack_chk_guard != 0x73ea60) goto label_0x155830;
    return;

label_0x155830: ;
    goto label_0x15585c;
    goto label_0x15585c;
    goto label_0x15585c;
    goto label_0x15585c;
    goto label_0x155860;
    goto label_0x155860;

label_0x15585c: ;
    goto label_0x15586c;
    r42 = __Unwind_Resume(&local_0x98);

label_0x15564c: ;
label_0x155750: ;
label_0x15575c: ;
label_0x1557dc: ;
label_0x155808: ;
label_0x15580c: ;
label_0x155860: ;
label_0x15586c: ;
    return;
}

// [0x155870..0x15587c]
- (id)chatContent {
    return self->_chatContent;
}

// [0x15587c..0x155888]
- (id)swipeButtons {
    return self->_swipeButtons;
}

// [0x155888..0x1558b4]
- (void)setSwipeButtons:(id)swipeButtons {
    self->_swipeButtons = swipeButtons;
    return;
}

// [0x1558b4..0x1558c0]
- (BOOL)swipeRevealed {
    return self->_swipeRevealed;
}

// [0x1558c0..0x1558cc]
- (void)setSwipeRevealed:(BOOL)swipeRevealed {
    self->_swipeRevealed = swipeRevealed;
    return;
}

// [0x1558cc..0x1558d8]
- (id /* block */)requestSwipeActions {
    return self->_requestSwipeActions;
}

// [0x1558d8..0x1558e4]
- (void)setRequestSwipeActions:(id /* block */)requestSwipeActions {
    self->_requestSwipeActions = requestSwipeActions;
    return;
}

// [0x1558e4..0x1558f0]
- (id /* block */)onReveal {
    return self->_onReveal;
}

// [0x1558f0..0x1558fc]
- (void)setOnReveal:(id /* block */)onReveal {
    self->_onReveal = onReveal;
    return;
}

// [0x1558fc..0x155908]
- (id /* block */)onLongPress {
    return self->_onLongPress;
}

// [0x155908..0x155914]
- (void)setOnLongPress:(id /* block */)onLongPress {
    self->_onLongPress = onLongPress;
    return;
}


@end
