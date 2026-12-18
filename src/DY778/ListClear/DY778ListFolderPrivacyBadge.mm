// ============================================================================
//  DY778ListFolderPrivacyBadge.mm
//  Subsystem : DY778 / ListClear
//  Hierarchy : DY778ListFolderPrivacyBadge : UILabel
//  Layout    : Binary Class @ 0x884850 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 4 methods, 4 helper/hook funcs
//  Class Refs: NSArray, NSJSONSerialization, NSMutableSet, NSNumber, NSSet, NSString
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x26cb14..0x26ccc8] // Refs: NSArray, NSJSONSerialization, NSMutableSet, NSString
DYVal hook_or_fn_0x26cb14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg1) goto label_0x26cb88;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x26cb88;
    r3 = [(id)arg0 dataUsingEncoding:4];
    if (!r3) goto label_0x26cb90;
    r4 = [NSJSONSerialization JSONObjectWithData:r3 options:0 error:0];
    goto label_0x26cb94;

label_0x26cb88: ;
    goto label_0x26cbe0;

label_0x26cb90: ;

label_0x26cb94: ;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r5);
    if ((r6 & 1)) goto label_0x26cbc8;
    r7 = [(id)arg0 componentsSeparatedByString:@","];
    if ((r6 & 1)) goto label_0x26cbd8;

label_0x26cbe0: ;
    r8 = [NSArray class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x26cc94;
    r10 = [NSMutableSet set];
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r11) goto label_0x26cc84;

label_0x26cc18: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26cc28;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r7);
    if (!arg1) goto label_0x26cc48;
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r13);
    if (!(r14 & 1)) goto label_0x26cc48;
    r15 = [(*v8)[0] length];
    if (!r15) goto label_0x26cc70;

label_0x26cc48: ;
    r16 = hook_or_fn_0x26a14c((*v8)[0]);
    if (!r16) goto label_0x26cc9c;
    r17 = [(id)r10 containsObject:r16];
    if ((r17 & 1)) goto label_0x26cc9c;
    r18 = [(id)r10 addObject:r16];
    if ((0 + 1) < r11) goto label_0x26cc1c;
    r19 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r19) goto label_0x26cc18;
    goto label_0x26cca8;

label_0x26cc94: ;
    goto label_0x26ccac;
    if ((*stack_chk_guard) != v8) goto label_0x26ccc4;
    return 0;

label_0x26ccc4: ;

label_0x26cbc8: ;
label_0x26cbd8: ;
label_0x26cc1c: ;
label_0x26cc28: ;
label_0x26cc70: ;
label_0x26cc84: ;
label_0x26cc9c: ;
label_0x26cca8: ;
label_0x26ccac: ;
    return (DYVal)DYVal();
}

// [0x26ccc8..0x26cd58]
DYVal hook_or_fn_0x26ccc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x10;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, arg2, arg3);
    return arg1;
}

// [0x26cd58..0x26cf88] // Refs: NSNumber, NSSet
DYVal hook_or_fn_0x26cd58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v0, v30, v8, w8;
    r1 = [arg0[0x20] received];
    if ((r1 & 1)) goto label_0x26ce4c;
    r2 = [arg0[0x20] current];
    if (!r2) goto label_0x26ce4c;
    r3 = [arg0[0x20] current];
    return (r3[0x10])(r3, v30, arg2, arg3);
    if (!r3) goto label_0x26ce4c;
    r4 = [arg0[0x20] setReceived:1];
    r5 = [arg0[0x20] setTask:0];
    r6 = [arg0[0x20] kind];
    r7 = hook_or_fn_0x190d78(arg0[0x28], @"statusCode", 0, arg3);
    r8 = hook_or_fn_0x190d78(arg0[0x28], ((r6 == 0) ? @"failItemIds" : @"fatalIds"), 0, arg3);
    if (arg0[0x48] != 1) goto label_0x26ce54;
    if (!arg0[0x28]) goto label_0x26ce54;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], arg0[0x40], 0, arg3);
    if (!(r9 & 1)) goto label_0x26ce54;
    r10 = DY_SDK_CALL(NSSelectorFromString, ((r6 == 0) ? @"failItemIds" : @"fatalIds"), arg0[0x40], 0, arg3);
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0[0x28], r10, 0, arg3);
    goto label_0x26ce58;

label_0x26ce4c: ;
    return v0;

label_0x26ce54: ;

label_0x26ce58: ;
    if (!r8) goto label_0x26ce74;
    r12 = hook_or_fn_0x26cb14(r8, 0);
    goto label_0x26ce84;

label_0x26ce74: ;
    r13 = [v8[0xd58] set];

label_0x26ce84: ;
    r14 = [arg0[0x20] submitted];
    r15 = [NSNumber class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r15);
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, @selector(longLongValue));
    if (!(r17 & 1)) goto label_0x26cec4;
    r18 = [(id)r7 longLongValue];
    goto label_0x26cec8;

label_0x26cec4: ;
    r19 = [arg0[0x20] expectedIDs];
    r20 = [(id)v0 isSubsetOfSet:r19];
    r21 = [arg0[0x20] setVerified:((v0 == 0) ? 0 : ((arg0[0x30] != 0) ? 0 : w8))];
    if (v0) goto label_0x26cf30;
    r22 = [NSSet set];
    r23 = [arg0[0x20] setFailedIDs:r22];
    if (v0) goto label_0x26cf44;

label_0x26cf44: ;
    r24 = (v0[0x10])(arg0[0x28]);
    return ((r6 == 0) ? @"failItemIds" : @"fatalIds");
    if (arg0[0x28] != 1) goto label_0x26cf84;
    r25 = DY_SDK_CALL(objc_begin_catch, ((r6 == 0) ? @"failItemIds" : @"fatalIds"), arg0[0x28]);
    r26 = DY_SDK_CALL(objc_end_catch, r25, arg0[0x28]);
    goto label_0x26cf54;

label_0x26cf84: ;
    r27 = __Unwind_Resume();

label_0x26cec8: ;
label_0x26cf30: ;
label_0x26cf54: ;
    return (DYVal)DYVal();
}

// [0x26cf88..0x26cf8c] // GlobalBlock struct @ 0x744ed0
DYVal __global_block_invoke_0x26cf88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x26c01c(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation DY778ListFolderPrivacyBadge

@implementation DY778ListFolderPrivacyBadge

// [0x26cf8c..0x26cfb8]
- (CGSize)intrinsicContentSize {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0;
    r1 = [super intrinsicContentSize];
    return CGSizeMake((d0 + 20), (d1 + 8));
}

// [0x26cfb8..0x26cfe4]
- (CGSize)sizeThatFits:(CGSize)sizeThatFits {
    DYVal r1;
    double d1 = 0.0;
    r1 = [super sizeThatFits:sizeThatFits];
    return CGSizeMake((sizeThatFits + 20), (d1 + 8));
}

// [0x26cfe4..0x26d02c]
- (void)drawTextInRect:(CGRect)drawTextInRect {
    DYVal r1;
    r1 = [super drawTextInRect:drawTextInRect];
    return;
}

// [0x26d02c..0x26d07c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = [self layer];
    r5 = [(id)r4 setCornerRadius:d0];
    return;
}

@end
