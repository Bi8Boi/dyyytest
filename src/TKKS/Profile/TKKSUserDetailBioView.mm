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
    r1 = [arg0[0x20] glyphRangeForCharacterRange:arg2 actualCharacterRange:arg3];
    if (!arg1) goto label_0x182c08;
    r2 = [arg0[0x28] bioGlyphIsVisible:r1];
    if (!r2) goto label_0x182c08;
    r3 = [arg0[0x30] string];
    r4 = [(id)r3 substringWithRange:arg2];
    r5 = [[UIAccessibilityCustomAction alloc] initWithName:r4 actionHandler:&local_0x0];
    r6 = [arg0[0x38] addObject:r5];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1824f4;
    r2 = hook_or_fn_0x038560(r1, 16, 0, 0);
    if (!r2) goto label_0x1823fc;
    r3 = [UITextView textViewUsingTextLayoutManager:0];
    goto label_0x18240c;

label_0x1823fc: ;
    r4 = [[(id)v0 alloc] initWithFrame:0 textContainer:v3];

label_0x18240c: ;
    r1->_bioTextView = v0;
    r5 = [(id)r1 bounds];
    r6 = [r1->_bioTextView setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [r1->_bioTextView setAutoresizingMask:18];
    r8 = [UIColor clearColor];
    r9 = [r1->_bioTextView setBackgroundColor:r8];
    r10 = [r1->_bioTextView setEditable:0];
    r11 = [r1->_bioTextView setSelectable:0];
    r12 = [r1->_bioTextView setScrollEnabled:0];
    r13 = [r1->_bioTextView setUserInteractionEnabled:0];
    r14 = [r1->_bioTextView setLinkTextAttributes:NSDictionary0__struct];
    r15 = [r1->_bioTextView setAccessibilityElementsHidden:1];
    r16 = [r1->_bioTextView setContentInsetAdjustmentBehavior:2];
    r17 = [r1->_bioTextView setTextContainerInset:2];
    r18 = [r1->_bioTextView textContainer];
    r19 = [(id)r18 setLineFragmentPadding:2];
    r20 = [r1->_bioTextView textContainer];
    r21 = [(id)r20 setMaximumNumberOfLines:0];
    r22 = [r1->_bioTextView textContainer];
    r23 = [(id)r22 setLineBreakMode:0];
    r24 = [(id)r1 addSubview:r1->_bioTextView];
    r25 = [(id)r1 setIsAccessibilityElement:1];
    r26 = [(id)r1 setAccessibilityTraits:(*UIAccessibilityTraitStaticText)];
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
    r1 = [self->_bioTextView attributedText];
    r2 = [(id)r1 isEqualToAttributedString:attributedText];
    if ((r2 & 1)) goto label_0x182588;
    r3 = [self->_bioTextView setAttributedText:attributedText];
    self->_measuredWidth = 0;
    r4 = [attributedText string];
    r5 = [self setAccessibilityLabel:r4];

label_0x182588: ;
    return;
}

// [0x182594..0x182628]
- (double)wrappedHeightForWidth:(double)wrappedHeightForWidth {
    DYVal r1, r2, r3;
    double d0 = 0.0, d8 = 0.0;
    if (wrappedHeightForWidth ls 0.0) goto label_0x18261c;
    r1 = [self->_bioTextView textStorage];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x18261c;
    if (self->_measuredWidth == d8) goto label_0x182610;
    r3 = [self->_bioTextView sizeThatFits:wrappedHeightForWidth];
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
    r1 = [self->_bioTextView layoutManager];
    r2 = [self->_bioTextView textContainer];
    r3 = [(id)r1 glyphRangeForTextContainer:r2];
    return (cond < 0);
}

// [0x182694..0x1827d0]
- (id)mentionURLAtPoint:(CGPoint)mentionURLAtPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3, v30;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectContainsPoint, r1, v30, mentionURLAtPoint);
    if (!r2) goto label_0x1827a4;
    r3 = [self->_bioTextView textStorage];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x1827a4;
    r5 = [self->_bioTextView convertPoint:self fromView:v3];
    r6 = [self->_bioTextView layoutManager];
    r7 = [self->_bioTextView textContainer];
    r8 = [(id)r6 glyphIndexForPoint:r7 inTextContainer:v3];
    r9 = [self bioGlyphIsVisible:r8];
    if (!r9) goto label_0x1827ac;
    r10 = [(id)r6 characterIndexForGlyphAtIndex:r8];
    r11 = [self->_bioTextView textStorage];
    r12 = [(id)r11 length];
    if (r10 >= r12) goto label_0x1827ac;
    r13 = [self->_bioTextView textStorage];
    r14 = [(id)r13 attribute:(*NSLinkAttributeName) atIndex:r10 effectiveRange:0];
    if (!r14) goto label_0x1827b4;
    r15 = [(id)r6 boundingRectForGlyphRange:r8 inTextContainer:1];
    r16 = DY_SDK_CALL(CGRectContainsPoint, r15, v30, r8, 1);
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
    r1 = [super pointInside:pointInside withEvent:withEvent];
    if (!r1) goto label_0x18281c;
    r2 = [self mentionURLAtPoint:pointInside];
    goto label_0x182820;

label_0x18281c: ;

label_0x182820: ;
    return 0;
}

// [0x18282c..0x18287c]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [touch locationInView:self];
    r2 = [self mentionURLAtPoint:self];
    self->_trackingMentionURL = r2;
    return (self->_trackingMentionURL != 0);
}

// [0x18287c..0x1828b4]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    double d2 = 0.0;
    r1 = [touch locationInView:self];
    r2 = DY_SDK_CALL(hypot, r1, self, withEvent);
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
    r1 = [self openMention];
    if (!r1) goto label_0x18295c;
    r2 = [touch locationInView:self];
    r3 = DY_SDK_CALL(hypot, r2, v30, self, withEvent);
    if ((d8 - touch) hi 10) goto label_0x18295c;
    r4 = [self mentionURLAtPoint:self];
    r5 = [self->_trackingMentionURL isEqual:r4];
    if (!r5) goto label_0x18295c;
    r6 = [self openMention];
    r7 = [touch timestamp];
    r8 = (r6[0x10])(r6, self->_trackingMentionURL, r4, withEvent);
    return;

label_0x18295c: ;
    return;
}

// [0x18296c..0x1829c0]
- (void)cancelTrackingWithEvent:(id)event {
    DYVal r1;
    self->_trackingMentionURL = 0;
    r1 = [super cancelTrackingWithEvent:event];
    return;
}

// [0x1829c0..0x182afc]
- (id)accessibilityCustomActions {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    r1 = [self attributedText];
    r2 = [self openMention];
    if (!r2) goto label_0x182acc;
    r3 = [(id)r1 length];
    if (!r3) goto label_0x182acc;
    r4 = [self->_bioTextView layoutManager];
    r5 = [NSMutableArray array];
    *&local_0x48 = /* weak */ self;
    r6 = [(id)r1 length];
    r7 = [(id)r1 enumerateAttribute:(*NSLinkAttributeName) inRange:0 options:r6 usingBlock:0];
    r8 = [(id)r5 count];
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

// [0x182b14..0x182b40]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
