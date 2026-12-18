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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bdd4, arg2, arg3);
    if (!r1) goto label_0x02cbf8;
    r2 = [(id)arg1 setTextColor:r1];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bdd4, 0, 1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bdd5, 0, 1);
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
    if (0 hi 11) goto label_0x02cc74;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x88cee8);
    if ((r1 & 1)) goto label_0x02cc7c;
    r2 = [(id)arg0 superview];
    if (r2) goto label_0x02cc40;

label_0x02cc74: ;
    goto label_0x02cc84;
    return r2;

label_0x02cc94: ;
    r3 = DY_SDK_CALL(dispatch_once, 0x88cef0, __global_block_0x02ccac);
    goto label_0x02cc2c;

label_0x02cc7c: ;
label_0x02cc84: ;
    return (DYVal)DYVal();
}

// [0x02ccac..0x02ccd0] // GlobalBlock struct @ 0x739e28 | Refs: UITableViewCellContentView
DYVal __global_block_invoke_0x02ccac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88cee8 = DY_SDK_CALL(NSClassFromString, @"UITableViewCellContentView");
    return DY_SDK_CALL(NSClassFromString, @"UITableViewCellContentView");
}

// [0x02ccd0..0x02cd28]
DYVal hook_or_fn_0x02ccd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 superview];
    r2 = hook_or_fn_0x02cc08(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x02cd14;
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, arg1, arg2, arg3);
    goto label_0x02cd18;

label_0x02cd14: ;
    return r2;

label_0x02cd18: ;
    return (DYVal)DYVal();
}

// [0x02cd28..0x02cdb8]
DYVal hook_or_fn_0x02cd28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((*arg1) <= 0.0005) goto label_0x02cdb4;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdd6, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdd7, arg2, arg3);
    r3 = [(id)arg0 alpha];
    if (!r1) goto label_0x02ce58;
    if (!r2) goto label_0x02ce58;
    r4 = [(id)r1 doubleValue];
    if (0.0 <= 0.005) goto label_0x02ce40;
    r5 = [(id)r2 doubleValue];

label_0x02ce40: ;
    if (d10 < 0.9999) goto label_0x02ce68;
    r6 = [(id)arg0 setAlpha:0.9999];
    goto label_0x02cecc;

label_0x02ce58: ;
    if (d10 >= 0.9999) goto label_0x02cecc;

label_0x02ce68: ;
    if (d0 < 0.005) goto label_0x02ce84;
    r7 = [(id)arg0 setAlpha:d0];

label_0x02ce84: ;
    r8 = [NSNumber numberWithDouble:d0];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd7, r8, 1);
    r10 = [NSNumber numberWithDouble:d0];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd6, r10, 1);
    goto label_0x02cedc;

label_0x02cecc: ;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd7, 0, 1);
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd6, 0, 1);

label_0x02cee4: ;
    return arg0;

label_0x02cedc: ;
    return (DYVal)DYVal();
}

// [0x02cef0..0x02cf4c]
DYVal hook_or_fn_0x02cef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 bounds];
    r3 = [(id)r1 position];
    r4 = [(id)r1 anchorPoint];
    r5 = [(id)r1 position];
    r6 = [(id)r1 anchorPoint];
    return r1;
}

// [0x02cf4c..0x02d0ac] // Refs: NSValue
DYVal hook_or_fn_0x02cf4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v29;
    if (!arg0) goto label_0x02d090;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdd8, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdd9, arg2, arg3);
    r3 = [(id)arg0 transform];
    if (r1 == 0) goto label_0x02cfe4;
    r4 = [(id)r1 CGAffineTransformValue];
    r5 = hook_or_fn_0x02cd28((v29 - 0x70), &local_0x60, arg2, arg3);
    if (!r5) goto label_0x02cfe4;
    r6 = [(id)r2 CGAffineTransformValue];

label_0x02cfe4: ;
    r7 = hook_or_fn_0x02cd28(arg1, CGAffineTransformIdentity);
    if (!r7) goto label_0x02d020;
    if (!(r1 != 0)) goto label_0x02d00c;
    r8 = [(id)arg0 setTransform:&local_0x60];

label_0x02d00c: ;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd9, 0, 1);
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd8, 0, 1);
    goto label_0x02d088;
    r11 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x30, &local_0x0, 0, 1);
    r12 = hook_or_fn_0x02cd28((v29 - 0x70), &local_0x60, 0, 1);
    if ((r12 & 1)) goto label_0x02d040;
    r13 = [(id)arg0 setTransform:&local_0x30];

label_0x02d040: ;
    r14 = [NSValue valueWithCGAffineTransform:&local_0x30];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd9, r14, 1);
    r16 = [NSValue valueWithCGAffineTransform:&local_0x30];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd8, r16, 1);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b923, arg2, arg3);
    if (!r1) goto label_0x02d160;
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 mask];
    if (d8 < 0.9999) goto label_0x02d174;
    if (r3 != r1) goto label_0x02d24c;
    r4 = [(id)arg0 layer];
    r5 = [(id)r4 setMask:0];
    goto label_0x02d24c;

label_0x02d160: ;
    if (d8 >= 0.9999) goto label_0x02d24c;

label_0x02d174: ;
    r6 = [(id)arg0 layer];
    r7 = [(id)r6 mask];
    if (!r7) goto label_0x02d1a4;
    if (!0) goto label_0x02d258;

label_0x02d1a4: ;
    if (r1) goto label_0x02d1cc;
    r8 = CALayer.layer;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b923, r8, 1);

label_0x02d1cc: ;
    r10 = [CATransaction begin];
    r11 = [CATransaction setDisableActions:1];
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectInset, r12, 1);
    r14 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
    r15 = [UIColor colorWithWhite:1 alpha:v3];
    r16 = [(id)r15 CGColor];
    r17 = [(id)r8 setBackgroundColor:r16];
    if ((0 & 1)) goto label_0x02d240;
    r18 = [(id)arg0 layer];
    r19 = [(id)r18 setMask:r8];

label_0x02d240: ;
    r20 = [CATransaction commit];
    goto label_0x02d258;

label_0x02d24c: ;
    r21 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b923, 0, 1);

label_0x02d25c: ;
    return arg0;

label_0x02d258: ;
    return (DYVal)DYVal();
}

// [0x02d268..0x02d2f8]
DYVal hook_or_fn_0x02d268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b923, arg2, arg3);
    if (!r1) goto label_0x02d2e4;
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 mask];
    if (r3 != r1) goto label_0x02d2e4;
    r4 = [(id)r1 backgroundColor];
    r5 = DY_SDK_CALL(CGColorGetAlpha, r4, 0x88b923, arg2, arg3);
    return arg0;

label_0x02d2e4: ;
    return (DYVal)DYVal();
}

// [0x02d2f8..0x02d414] // Refs: NSNull, UIColor
DYVal hook_or_fn_0x02d2f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    if (!arg0) goto label_0x02d408;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b924, v30, arg3);
    r2 = [(id)arg0 backgroundColor];
    r3 = [UIColor clearColor];
    r4 = [(id)r2 isEqual:r3];
    if (!arg1) goto label_0x02d3d4;
    if (((r1 != 0) & 1)) goto label_0x02d3b4;
    r5 = [(id)arg0 backgroundColor];
    if (r5) goto label_0x02d3a0;
    r6 = [NSNull null];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b924, r6, 1);
    if (r5) goto label_0x02d3b0;

label_0x02d3b4: ;
    if ((r4 & 1)) goto label_0x02d404;
    r8 = [UIColor clearColor];
    r9 = [(id)arg0 setBackgroundColor:r8];
    goto label_0x02d404;

label_0x02d3d4: ;
    if (!r1) goto label_0x02d404;
    if (!r8) goto label_0x02d3fc;
    r10 = [NSNull null];
    r11 = [(id)arg0 setBackgroundColor:((r1 == r10) ? 0 : r1)];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b924, 0, 1);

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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b924, arg2, arg3);
    return (r1 != 0);
}

#pragma mark - @implementation DKPromptAction

@implementation DKPromptAction

// [0x02d440..0x02d4a0]
- (id)init {
    DYVal r1;
    r1 = [super init];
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
    r1 = [self class];
    r2 = [(id)r1 allocWithZone:zone];
    r3 = [(id)r2 init];
    r4 = [self identifier];
    r5 = [(id)r3 setIdentifier:r4];
    r6 = [self title];
    r7 = [(id)r3 setTitle:r6];
    r8 = [self destructive];
    r9 = [(id)r3 setDestructive:r8];
    r10 = [self dismissOnInvoke];
    r11 = [(id)r3 setDismissOnInvoke:r10];
    r12 = [self handler];
    r13 = [(id)r3 setHandler:r12];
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

// [0x02d56c..0x02d58c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x02d58c..0x02d5e4]
+ (id)actionWithIdentifier:(id)identifier title:(id)title handler:(id /* block */)handler {
    DYVal r1, r2, r3, r4;
    r1 = [self new];
    r2 = [(id)r1 setIdentifier:identifier];
    r3 = [(id)r1 setTitle:title];
    r4 = [(id)r1 setHandler:handler];
    return r1;
}

@end
