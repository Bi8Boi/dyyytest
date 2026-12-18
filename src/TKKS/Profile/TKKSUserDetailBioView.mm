// ============================================================================
//  TKKSUserDetailBioView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailBioView : UIControl
//  Layout    : Binary Class @ 0x882e10 | Instance Size: 64 bytes
//  Members   : 6 ivars, 2 properties, 15 methods, 1 helper/hook funcs
//  Class Refs: NSMutableArray, UIAccessibilityCustomAction, UIColor, UITextView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x182b40..0x182c20] // Refs: UIAccessibilityCustomAction
DYVal hook_or_fn_0x182b40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    if (!arg1) goto label_0x182c08;
    r1 = DYMsg(arg0[0x20], @selector(glyphRangeForCharacterRange:actualCharacterRange:), arg2, arg3);
    if (!arg1) goto label_0x182c08;
    r2 = DYMsg(arg0[0x28], @selector(bioGlyphIsVisible:), r1);
    if (!r2) goto label_0x182c08;
    r3 = DYMsg(arg0[0x30], @selector(string));
    r4 = DYMsg(r3, @selector(substringWithRange:), arg2);
    r5 = DYMsg(DYMsg(objc_getClass("UIAccessibilityCustomAction"), @selector(alloc)), @selector(initWithName:actionHandler:), r4, &local_0x0);
    r6 = DYMsg(arg0[0x38], @selector(addObject:), r5);
    return arg1;
    goto label_0x182c18;
    r7 = __Unwind_Resume(arg1, (arg0 + 0x40), r5, &local_0x0);

label_0x182c08: ;
label_0x182c18: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSUserDetailBioView

@implementation TKKSUserDetailBioView

// [0x1823a8..0x182504]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailBioView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1824f4;
    r2 = hook_or_fn_0x038560(r1, 16, 0, 0);
    if (!r2) goto label_0x1823fc;
    r3 = DYMsg(objc_getClass("UITextView"), @selector(textViewUsingTextLayoutManager:), 0);
    goto label_0x18240c;

label_0x1823fc: ;
    r4 = DYMsg(DYMsg(v0, @selector(alloc)), @selector(initWithFrame:textContainer:), 0, v3);

label_0x18240c: ;
    ((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView = v0;
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setAutoresizingMask:), 18);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setEditable:), 0);
    r11 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setSelectable:), 0);
    r12 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setScrollEnabled:), 0);
    r13 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setUserInteractionEnabled:), 0);
    r14 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setLinkTextAttributes:), NSDictionary0__struct);
    r15 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setAccessibilityElementsHidden:), 1);
    r16 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setContentInsetAdjustmentBehavior:), 2);
    r17 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(setTextContainerInset:), 2);
    r18 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(textContainer));
    r19 = DYMsg(r18, @selector(setLineFragmentPadding:), 2);
    r20 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(textContainer));
    r21 = DYMsg(r20, @selector(setMaximumNumberOfLines:), 0);
    r22 = DYMsg(((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView, @selector(textContainer));
    r23 = DYMsg(r22, @selector(setLineBreakMode:), 0);
    r24 = DYMsg(r1, @selector(addSubview:), ((TKKSUserDetailBioView *)(id)DYVal(r1))->_bioTextView);
    r25 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r26 = DYMsg(r1, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitStaticText));
    return r1;

label_0x1824f4: ;
    return (id)DYVal();
}

// [0x182504..0x182514]
- (id)attributedText {
    return self->_attributedText;
}

// [0x182514..0x182594]
- (void)setAttributedText:(id)attributedText {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self->_bioTextView, @selector(attributedText));
    r2 = DYMsg(r1, @selector(isEqualToAttributedString:), attributedText);
    if ((r2 & 1)) goto label_0x182588;
    r3 = DYMsg(self->_bioTextView, @selector(setAttributedText:), attributedText);
    self->_measuredWidth = 0;
    r4 = DYMsg(attributedText, @selector(string));
    r5 = DYMsg(self, @selector(setAccessibilityLabel:), r4);

label_0x182588: ;
    return;
}

// [0x182594..0x182628]
- (double)wrappedHeightForWidth:(double)wrappedHeightForWidth {
    DYVal r1, r2, r3;
    double d0 = 0.0, d8 = 0.0;
    if (wrappedHeightForWidth <= 0.0) goto label_0x18261c;
    r1 = DYMsg(self->_bioTextView, @selector(textStorage));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x18261c;
    if (self->_measuredWidth == d8) goto label_0x182610;
    r3 = DYMsg(self->_bioTextView, @selector(sizeThatFits:), wrappedHeightForWidth);
    self->_measuredHeight = self->_measuredWidth;
    self->_measuredWidth = d8;
    goto label_0x182618;

label_0x182610: ;

label_0x182618: ;

label_0x18261c: ;
    return d0;
}

// [0x182628..0x182694]
- (BOOL)bioGlyphIsVisible:(NSUInteger)bioGlyphIsVisible {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = DYMsg(self->_bioTextView, @selector(layoutManager));
    r2 = DYMsg(self->_bioTextView, @selector(textContainer));
    r3 = DYMsg(r1, @selector(glyphRangeForTextContainer:), r2);
    return (cond < 0);
}

// [0x182694..0x1827d0]
- (id)mentionURLAtPoint:(CGPoint)mentionURLAtPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectContainsPoint, r1, v30, mentionURLAtPoint);
    if (!r2) goto label_0x1827a4;
    r3 = DYMsg(self->_bioTextView, @selector(textStorage));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x1827a4;
    r5 = DYMsg(self->_bioTextView, @selector(convertPoint:fromView:), self, v3);
    r6 = DYMsg(self->_bioTextView, @selector(layoutManager));
    r7 = DYMsg(self->_bioTextView, @selector(textContainer));
    r8 = DYMsg(r6, @selector(glyphIndexForPoint:inTextContainer:), r7, v3);
    r9 = DYMsg(self, @selector(bioGlyphIsVisible:), r8);
    if (!r9) goto label_0x1827ac;
    r10 = DYMsg(r6, @selector(characterIndexForGlyphAtIndex:), r8);
    r11 = DYMsg(self->_bioTextView, @selector(textStorage));
    r12 = DYMsg(r11, @selector(length));
    if (r10 >= r12) goto label_0x1827ac;
    r13 = DYMsg(self->_bioTextView, @selector(textStorage));
    r14 = DYMsg(r13, @selector(attribute:atIndex:effectiveRange:), DYVal(NSLinkAttributeName), r10, 0);
    if (!r14) goto label_0x1827b4;
    r15 = DYMsg(r6, @selector(boundingRectForGlyphRange:inTextContainer:), r8, 1);
    r16 = DYCallSDK(CGRectContainsPoint, r15, v30, r8, 1);
    goto label_0x1827b8;

label_0x1827a4: ;
    goto label_0x1827c4;

label_0x1827ac: ;
    goto label_0x1827bc;

label_0x1827b4: ;

label_0x1827c4: ;
    return 0;

label_0x1827b8: ;
label_0x1827bc: ;
    return (id)DYVal();
}

// [0x1827d0..0x18282c]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailBioView")), @selector(pointInside:withEvent:), pointInside, withEvent);
    if (!r1) goto label_0x18281c;
    r2 = DYMsg(self, @selector(mentionURLAtPoint:), pointInside);
    goto label_0x182820;

label_0x18281c: ;

label_0x182820: ;
    return 0;
}

// [0x18282c..0x18287c]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYMsg(self, @selector(mentionURLAtPoint:), self);
    self->_trackingMentionURL = r2;
    return (self->_trackingMentionURL != 0);
}

// [0x18287c..0x1828b4]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    double d2 = 0.0;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYCallSDK(hypot, r1, self, withEvent);
    if ((touch - d2) <= 10) goto label_0x1828a8;
    self->_trackingMentionURL = 0;
    return (self->_trackingMentionURL != 0);

label_0x1828a8: ;
    return (BOOL)DYVal();
}

// [0x1828b4..0x18296c]
- (void)endTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    double d8 = 0.0;
    self->_trackingMentionURL = 0;
    if (!touch) goto label_0x18295c;
    if (!self->_trackingMentionURL) goto label_0x18295c;
    r1 = DYMsg(self, @selector(openMention));
    if (!r1) goto label_0x18295c;
    r2 = DYMsg(touch, @selector(locationInView:), self);
    r3 = DYCallSDK(hypot, r2, v30, self, withEvent);
    if ((d8 - touch) > 10) goto label_0x18295c;
    r4 = DYMsg(self, @selector(mentionURLAtPoint:), self);
    r5 = DYMsg(self->_trackingMentionURL, @selector(isEqual:), r4);
    if (!r5) goto label_0x18295c;
    r6 = DYMsg(self, @selector(openMention));
    r7 = DYMsg(touch, @selector(timestamp));
    r8 = (r6[0x10])(r6, self->_trackingMentionURL, r4, withEvent);
    return;

label_0x18295c: ;
    return;
}

// [0x18296c..0x1829c0]
- (void)cancelTrackingWithEvent:(id)event {
    DYVal r1;
    self->_trackingMentionURL = 0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailBioView")), @selector(cancelTrackingWithEvent:), event);
    return;
}

// [0x1829c0..0x182afc]
- (id)accessibilityCustomActions {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    r1 = DYMsg(self, @selector(attributedText));
    r2 = DYMsg(self, @selector(openMention));
    if (!r2) goto label_0x182acc;
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x182acc;
    r4 = DYMsg(self->_bioTextView, @selector(layoutManager));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x48 = /* weak */ self;
    r6 = DYMsg(r1, @selector(length));
    r7 = DYMsg(r1, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSLinkAttributeName), 0, r6, 0);
    r8 = DYMsg(r5, @selector(count));
    goto label_0x182ad0;

label_0x182acc: ;
    return 0;
    goto label_0x182ae4;

label_0x182ae4: ;
    goto label_0x182af4;
    r9 = __Unwind_Resume((&local_0x0 + 0x40));

label_0x182ad0: ;
label_0x182af4: ;
    return (id)DYVal();
}

// [0x182afc..0x182b08]
- (id /* block */)openMention {
    return self->_openMention;
}

// [0x182b08..0x182b14]
- (void)setOpenMention:(id /* block */)openMention {
    self->_openMention = openMention;
    return;
}


@end
