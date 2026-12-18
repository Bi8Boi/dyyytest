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
    r1 = [(id)*(arg0 + 0x28) window];
    if (!r1) goto label_0x1559b4;
    r2 = [(id)*(arg0 + 0x28) swipeRevealed];
    if (!r2) goto label_0x1559b4;
    r3 = [(id)*(arg0 + 0x28) closeSwipeAnimated:1];
    r4 = [arg0[0x20] handler];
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
    r1 = [super initWithFrame:CGRectMake(conversationActions, d1, d2, d3)];
    if (!r1) goto label_0x1552e0;
    r2 = [(id)r1 setClipsToBounds:1];
    r3 = [[UIControl alloc] init];
    r1->_chatContent = r3;
    r4 = [(id)r1 addSubview:r1->_chatContent];
    if (!conversationActions) goto label_0x1552dc;
    r5 = [[UISwipeGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleConversationSwipe:)];
    r6 = [(id)r5 setDirection:2];
    r7 = [r1->_chatContent addGestureRecognizer:r5];
    r8 = [[UISwipeGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleConversationSwipe:)];
    r9 = [(id)r8 setDirection:1];
    r10 = [(id)r1 addGestureRecognizer:r8];
    r11 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleConversationLongPress:)];
    r12 = [r1->_chatContent addGestureRecognizer:r11];
    return r1;

label_0x1552dc: ;
label_0x1552e0: ;
    return (id)DYVal();
}

// [0x1552f0..0x1553dc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self swipeButtons];
    r7 = [(id)r6 arrangedSubviews];
    r8 = [(id)r7 count];
    r9 = [self swipeRevealed];
    r10 = [self chatContent];
    r11 = [(id)r10 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r12 = [self swipeButtons];
    r13 = [(id)r12 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    return;
}

// [0x1553dc..0x155414]
- (void)closeSwipeAnimated:(BOOL)closeSwipeAnimated {
    DYVal r1, r2;
    r1 = [self swipeRevealed];
    if (!r1) goto label_0x15540c;
    r2 = [self setSwipeRevealed:0];
    [self updateSwipeLayoutAnimated:closeSwipeAnimated];
    return;

label_0x15540c: ;
    return;
}

// [0x155414..0x155488]
- (void)updateSwipeLayoutAnimated:(BOOL)updateSwipeLayoutAnimated {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = [self setNeedsLayout];
    if (!updateSwipeLayoutAnimated) goto label_0x155438;
    r2 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r1, updateSwipeLayoutAnimated);
    if (!(r2 & 1)) goto label_0x15544c;

label_0x155438: ;
    [self layoutIfNeeded];
    return;

label_0x15544c: ;
    r3 = [UIView animateWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return;
}

// [0x155488..0x1554f8]
- (void)handleConversationLongPress:(id)handleConversationLongPress {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [handleConversationLongPress state];
    if (r1 != 1) goto label_0x1554ec;
    r2 = [self onLongPress];
    if (!r2) goto label_0x1554ec;
    r3 = [self closeSwipeAnimated:0];
    r4 = [self onLongPress];
    r5 = [handleConversationLongPress locationInView:self];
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
    r1 = [handleConversationSwipe direction];
    if (r1 != 1) goto label_0x155538;
    r2 = [self closeSwipeAnimated:1];
    goto label_0x15580c;

label_0x155538: ;
    r3 = [self swipeRevealed];
    if ((r3 & 1)) goto label_0x15580c;
    r4 = [self requestSwipeActions];
    if (!r4) goto label_0x15580c;
    r5 = [self requestSwipeActions];
    r6 = (r5[0x10])(r5);
    r7 = [(id)r6 count];
    if (!r7) goto label_0x155808;
    r8 = [self onReveal];
    if (!r8) goto label_0x1555c0;
    r9 = [self onReveal];
    (r9[0x10])(r9, self);
    return;

label_0x1555c0: ;
    r10 = [self swipeButtons];
    r11 = [(id)r10 removeFromSuperview];
    r12 = [[UIStackView alloc] init];
    r13 = [(id)r12 setDistribution:1];
    r14 = [self setSwipeButtons:r12];
    r15 = [self addSubview:r12];
    *&local_0x98 = /* weak */ self;
    r16 = [(id)r6 reverseObjectEnumerator];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (!r17) goto label_0x1557dc;

label_0x155648: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x155658;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x155658: ;
    r19 = [UIButton buttonWithType:1];
    r20 = [v8[0] title];
    r21 = [(id)r19 setTitle:r20 forState:0];
    r22 = [UIColor whiteColor];
    r23 = [(id)r19 setTitleColor:r22 forState:0];
    r24 = [UIFont systemFontOfSize:r22 weight:0];
    r25 = [(id)r19 titleLabel];
    r26 = [(id)r25 setFont:r24];
    r27 = [(id)r19 titleLabel];
    r28 = [(id)r27 setAdjustsFontSizeToFitWidth:1];
    r29 = [(id)r19 titleLabel];
    r30 = [(id)r29 setMinimumScaleFactor:1];
    r31 = [v8[0] backgroundColor];
    if (r31) goto label_0x155750;
    r32 = [UIColor systemGrayColor];
    r33 = [(id)r19 setBackgroundColor:r32];
    if (r31) goto label_0x15575c;
    r34 = [UIAction actionWithHandler:&local_0x20];
    r35 = [(id)r19 addAction:r34 forControlEvents:64];
    r36 = [(id)r12 addArrangedSubview:r19];
    if ((0 + 1) < r17) goto label_0x15564c;
    r37 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:&local_0xa0 count:16];
    if (r37) goto label_0x155648;
    r38 = [self setNeedsLayout];
    r39 = [self layoutIfNeeded];
    r40 = [self setSwipeRevealed:1];
    r41 = [self updateSwipeLayoutAnimated:1];
    if ((*stack_chk_guard) != 0x73ea60) goto label_0x155830;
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

// [0x155914..0x155948]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
