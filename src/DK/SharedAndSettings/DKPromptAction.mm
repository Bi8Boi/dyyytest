// ============================================================================
//  DKPromptAction.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptAction : NSObject <NSCopying>
//  Layout    : Binary Class @ 0x880688 | Instance Size: 40 bytes
//  Members   : 5 ivars, 5 properties, 14 methods, 13 helper/hook funcs
//  Class Refs: CALayer, CATransaction, NSNull, NSNumber, NSValue, UIColor, UITableViewCellContentView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02cba4..0x02cbb4]
DYVal hook_or_fn_0x02cba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02cadc(arg0, 0, __global_block_0x02cbb4, arg3);
}

// [0x02cbb4..0x02cc08] // GlobalBlock struct @ 0x739e08
DYVal __global_block_invoke_0x02cbb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bdd4, arg2, arg3);
    if (!r1) goto label_0x02cbf8;
    r2 = DYMsg(arg1, @selector(setTextColor:), r1);
    r3 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bdd4, 0, 1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bdd5, 0, 1);
    return arg1;

label_0x02cbf8: ;
    return (DYVal)DYVal();
}

// [0x02cc08..0x02ccac]
DYVal hook_or_fn_0x02cc08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88cef0 != -1) goto label_0x02cc94;

label_0x02cc2c: ;
    if (!g_data_0x88cee8) goto label_0x02cc74;
    if (!arg0) goto label_0x02cc74;

label_0x02cc40: ;
    if (0 > 11) goto label_0x02cc74;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, g_data_0x88cee8);
    if ((r1 & 1)) goto label_0x02cc7c;
    r2 = DYMsg(arg0, @selector(superview));
    if (r2) goto label_0x02cc40;

label_0x02cc74: ;
    goto label_0x02cc84;
    return r2;

label_0x02cc94: ;
    r3 = DYCallSDK(dispatch_once, 0x88cef0, __global_block_0x02ccac);
    goto label_0x02cc2c;

label_0x02cc7c: ;
label_0x02cc84: ;
    return (DYVal)DYVal();
}

// [0x02ccac..0x02ccd0] // GlobalBlock struct @ 0x739e28 | Refs: UITableViewCellContentView
DYVal __global_block_invoke_0x02ccac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cee8 = DYCallSDK(NSClassFromString, @"UITableViewCellContentView");
    return DYCallSDK(NSClassFromString, @"UITableViewCellContentView");
}

// [0x02ccd0..0x02cd28]
DYVal hook_or_fn_0x02ccd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(superview));
    r2 = hook_or_fn_0x02cc08(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x02cd14;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, arg1, arg2, arg3);
    goto label_0x02cd18;

label_0x02cd14: ;
    return r2;

label_0x02cd18: ;
    return (DYVal)DYVal();
}

// [0x02cd28..0x02cdb8]
DYVal hook_or_fn_0x02cd28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((*DYVal(arg1)) <= 0.0005) goto label_0x02cdb4;
    if (arg0[0x8] <= 0.0005) goto label_0x02cdb4;
    if (arg0[0x10] <= 0.0005) goto label_0x02cdb4;
    if (arg0[0x18] <= 0.0005) goto label_0x02cdb4;
    if (arg1[0x20] <= 0.05) goto label_0x02cdb4;
    return (arg0[0x28] > 0.05);
    return 0;

label_0x02cdb4: ;
    return (DYVal)DYVal();
}

// [0x02cdb8..0x02cef0] // Refs: NSNumber
DYVal hook_or_fn_0x02cdb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d10 = 0.0;
    if (!arg0) goto label_0x02cee4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdd6, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdd7, arg2, arg3);
    r3 = DYMsg(arg0, @selector(alpha));
    if (!r1) goto label_0x02ce58;
    if (!r2) goto label_0x02ce58;
    r4 = DYMsg(r1, @selector(doubleValue));
    if (0.0 <= 0.005) goto label_0x02ce40;
    r5 = DYMsg(r2, @selector(doubleValue));

label_0x02ce40: ;
    if (d10 < 0.9999) goto label_0x02ce68;
    r6 = DYMsg(arg0, @selector(setAlpha:), 0.9999);
    goto label_0x02cecc;

label_0x02ce58: ;
    if (d10 >= 0.9999) goto label_0x02cecc;

label_0x02ce68: ;
    if (d0 < 0.005) goto label_0x02ce84;
    r7 = DYMsg(arg0, @selector(setAlpha:), d0);

label_0x02ce84: ;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd7, r8, 1);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd6, r10, 1);
    goto label_0x02cedc;

label_0x02cecc: ;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd7, 0, 1);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd6, 0, 1);

label_0x02cee4: ;
    return arg0;

label_0x02cedc: ;
    return (DYVal)DYVal();
}

// [0x02cef0..0x02cf4c]
DYVal hook_or_fn_0x02cef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(r1, @selector(position));
    r4 = DYMsg(r1, @selector(anchorPoint));
    r5 = DYMsg(r1, @selector(position));
    r6 = DYMsg(r1, @selector(anchorPoint));
    return r1;
}

// [0x02cf4c..0x02d0ac] // Refs: NSValue
DYVal hook_or_fn_0x02cf4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v29;
    if (!arg0) goto label_0x02d090;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdd8, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdd9, arg2, arg3);
    r3 = DYMsg(arg0, @selector(transform));
    if (r1 == 0) goto label_0x02cfe4;
    r4 = DYMsg(r1, @selector(CGAffineTransformValue));
    r5 = hook_or_fn_0x02cd28((v29 - 0x70), &local_0x60, arg2, arg3);
    if (!r5) goto label_0x02cfe4;
    r6 = DYMsg(r2, @selector(CGAffineTransformValue));

label_0x02cfe4: ;
    r7 = hook_or_fn_0x02cd28(arg1, CGAffineTransformIdentity);
    if (!r7) goto label_0x02d020;
    if (!(r1 != 0)) goto label_0x02d00c;
    r8 = DYMsg(arg0, @selector(setTransform:), &local_0x60);

label_0x02d00c: ;
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd9, 0, 1);
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd8, 0, 1);
    goto label_0x02d088;
    r11 = DYCallSDK(CGAffineTransformConcat, &local_0x30, &local_0x0, 0, 1);
    r12 = hook_or_fn_0x02cd28((v29 - 0x70), &local_0x60, 0, 1);
    if ((r12 & 1)) goto label_0x02d040;
    r13 = DYMsg(arg0, @selector(setTransform:), &local_0x30);

label_0x02d040: ;
    r14 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGAffineTransform:), &local_0x30);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd9, r14, 1);
    r16 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGAffineTransform:), &local_0x30);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd8, r16, 1);
    return arg0;

label_0x02d020: ;
label_0x02d088: ;
label_0x02d090: ;
    return (DYVal)DYVal();
}

// [0x02d0ac..0x02d268] // Refs: CALayer, CATransaction, UIColor
DYVal hook_or_fn_0x02d0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x02d25c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b923, arg2, arg3);
    if (!r1) goto label_0x02d160;
    r2 = DYMsg(arg0, @selector(layer));
    r3 = DYMsg(r2, @selector(mask));
    if (d8 < 0.9999) goto label_0x02d174;
    if (r3 != r1) goto label_0x02d24c;
    r4 = DYMsg(arg0, @selector(layer));
    r5 = DYMsg(r4, @selector(setMask:), 0);
    goto label_0x02d24c;

label_0x02d160: ;
    if (d8 >= 0.9999) goto label_0x02d24c;

label_0x02d174: ;
    r6 = DYMsg(arg0, @selector(layer));
    r7 = DYMsg(r6, @selector(mask));
    if (!r7) goto label_0x02d1a4;
    if (!0) goto label_0x02d258;

label_0x02d1a4: ;
    if (r1) goto label_0x02d1cc;
    r8 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b923, r8, 1);

label_0x02d1cc: ;
    r10 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r11 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectInset, r12, 1);
    r14 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(r8, @selector(setBackgroundColor:), r16);
    if ((0 & 1)) goto label_0x02d240;
    r18 = DYMsg(arg0, @selector(layer));
    r19 = DYMsg(r18, @selector(setMask:), r8);

label_0x02d240: ;
    r20 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    goto label_0x02d258;

label_0x02d24c: ;
    r21 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b923, 0, 1);

label_0x02d25c: ;
    return arg0;

label_0x02d258: ;
    return (DYVal)DYVal();
}

// [0x02d268..0x02d2f8]
DYVal hook_or_fn_0x02d268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b923, arg2, arg3);
    if (!r1) goto label_0x02d2e4;
    r2 = DYMsg(arg0, @selector(layer));
    r3 = DYMsg(r2, @selector(mask));
    if (r3 != r1) goto label_0x02d2e4;
    r4 = DYMsg(r1, @selector(backgroundColor));
    r5 = DYCallSDK(CGColorGetAlpha, r4, 0x88b923, arg2, arg3);
    return arg0;

label_0x02d2e4: ;
    return (DYVal)DYVal();
}

// [0x02d2f8..0x02d414] // Refs: NSNull, UIColor
DYVal hook_or_fn_0x02d2f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    if (!arg0) goto label_0x02d408;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b924, v30, arg3);
    r2 = DYMsg(arg0, @selector(backgroundColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if (!arg1) goto label_0x02d3d4;
    if (((r1 != 0) & 1)) goto label_0x02d3b4;
    r5 = DYMsg(arg0, @selector(backgroundColor));
    if (r5) goto label_0x02d3a0;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b924, r6, 1);
    if (r5) goto label_0x02d3b0;

label_0x02d3b4: ;
    if ((r4 & 1)) goto label_0x02d404;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(arg0, @selector(setBackgroundColor:), r8);
    goto label_0x02d404;

label_0x02d3d4: ;
    if (!r1) goto label_0x02d404;
    if (!r8) goto label_0x02d3fc;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r11 = DYMsg(arg0, @selector(setBackgroundColor:), ((r1 == r10) ? DYVal(0 ) : DYVal(r1)));
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b924, 0, 1);

label_0x02d408: ;
    return arg0;

label_0x02d3a0: ;
label_0x02d3b0: ;
label_0x02d3fc: ;
label_0x02d404: ;
    return (DYVal)DYVal();
}

// [0x02d414..0x02d440]
DYVal hook_or_fn_0x02d414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b924, arg2, arg3);
    return (r1 != 0);
}

#pragma mark - @implementation DKPromptAction

@implementation DKPromptAction

// [0x02d440..0x02d4a0]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptAction")), @selector(init));
    if (!r1) goto label_0x02d494;
    *(r1 + 0x10) = @"";
    *(r1 + 0x18) = @"";
    *(r1 + 0x9) = 1;

label_0x02d494: ;
    return r1;
}

// [0x02d4a0..0x02d544]
- (id)copyWithZone:(struct _NSZone *)zone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(class));
    r2 = DYMsg(r1, @selector(allocWithZone:), zone);
    r3 = DYMsg(r2, @selector(init));
    r4 = DYMsg(self, @selector(identifier));
    r5 = DYMsg(r3, @selector(setIdentifier:), r4);
    r6 = DYMsg(self, @selector(title));
    r7 = DYMsg(r3, @selector(setTitle:), r6);
    r8 = DYMsg(self, @selector(destructive));
    r9 = DYMsg(r3, @selector(setDestructive:), r8);
    r10 = DYMsg(self, @selector(dismissOnInvoke));
    r11 = DYMsg(r3, @selector(setDismissOnInvoke:), r10);
    r12 = DYMsg(self, @selector(handler));
    r13 = DYMsg(r3, @selector(setHandler:), r12);
    return r3;
}

// [0x02d544..0x02d548]
- (id)identifier {
    return self->_identifier;
}

// [0x02d548..0x02d54c]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x02d54c..0x02d550]
- (id)title {
    return self->_title;
}

// [0x02d550..0x02d554]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x02d554..0x02d558]
- (BOOL)destructive {
    return self->_destructive;
}

// [0x02d558..0x02d55c]
- (void)setDestructive:(BOOL)destructive {
    self->_destructive = destructive;
    return;
}

// [0x02d55c..0x02d560]
- (BOOL)dismissOnInvoke {
    return self->_dismissOnInvoke;
}

// [0x02d560..0x02d564]
- (void)setDismissOnInvoke:(BOOL)dismissOnInvoke {
    self->_dismissOnInvoke = dismissOnInvoke;
    return;
}

// [0x02d564..0x02d568]
- (id /* block */)handler {
    return self->_handler;
}

// [0x02d568..0x02d56c]
- (void)setHandler:(id /* block */)handler {
    self->_handler = handler;
    return;
}


// [0x02d58c..0x02d5e4]
+ (id)actionWithIdentifier:(id)identifier title:(id)title handler:(id /* block */)handler {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(new));
    r2 = DYMsg(r1, @selector(setIdentifier:), identifier);
    r3 = DYMsg(r1, @selector(setTitle:), title);
    r4 = DYMsg(r1, @selector(setHandler:), handler);
    return r1;
}

@end
