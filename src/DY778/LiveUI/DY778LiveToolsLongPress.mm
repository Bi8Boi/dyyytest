// ============================================================================
//  DY778LiveToolsLongPress.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveToolsLongPress : UILongPressGestureRecognizer
//  Layout    : Binary Class @ 0x8862b8 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 7 methods, 6 helper/hook funcs
//  Class Refs: NSMutableSet, NSNumber, NSString, NSThread, UILongPressGestureRecognizer, UIPanGestureRecognizer, UITapGestureRecognizer
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2fe834..0x2fe958] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2fe834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x2fe92c;

label_0x2fe864: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2fe874;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x2fe8c8;
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r6);
    if (!(r7 & 1)) goto label_0x2fe8c4;
    r8 = [(id)r3 stringValue];
    goto label_0x2fe8cc;

label_0x2fe8c4: ;
    r9 = [0 length];
    if (!arg2) goto label_0x2fe8f4;
    if (!r9) goto label_0x2fe8f4;
    r10 = hook_or_fn_0x2fca6c(0);
    if (r10) goto label_0x2fe8f8;
    goto label_0x2fe90c;

label_0x2fe8f4: ;
    if (!v0) goto label_0x2fe908;
    goto label_0x2fe90c;

label_0x2fe908: ;
    if ((0 & 1)) goto label_0x2fe934;
    if ((0 + 1) < r1) goto label_0x2fe868;
    r11 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x2fe864;

label_0x2fe92c: ;
    if ((*stack_chk_guard) != v8) goto label_0x2fe954;
    return @"";

label_0x2fe954: ;

label_0x2fe868: ;
label_0x2fe874: ;
label_0x2fe8c8: ;
label_0x2fe8cc: ;
label_0x2fe8f8: ;
label_0x2fe90c: ;
label_0x2fe934: ;
    return (DYVal)DYVal();
}

// [0x2fe958..0x2fea00]
DYVal hook_or_fn_0x2fe958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)*(arg0 + 0x20) valid];
    if (!r1) goto label_0x2fe990;
    r2 = [(id)*(arg0 + 0x20) pending];
    if (!r2) goto label_0x2fe99c;

label_0x2fe990: ;
    return *(arg0 + 0x20);

label_0x2fe99c: ;
    r3 = [(id)*(arg0 + 0x20) retryTarget];
    if (!r3) goto label_0x2fe990;
    r4 = [(id)*(arg0 + 0x20) retryTarget];
    r5 = [(id)*(arg0 + 0x20) prepareTarget:r4];
    if (!r5) goto label_0x2fe9e8;
    r6 = [(id)r5 check];
    goto label_0x2fe98c;

label_0x2fe9e8: ;
    r7 = [(id)*(arg0 + 0x20) showStatus:@"暂时无法准备直播间，请重试或返回上一房间" loading:0 canRetry:1];
    goto label_0x2fe98c;

label_0x2fe98c: ;
    return (DYVal)DYVal();
}

// [0x2fea00..0x2fea24]
DYVal hook_or_fn_0x2fea00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) returnPrevious];
    return *(arg0 + 0x20);
}

// [0x2fea24..0x2feafc] // Refs: NSThread
DYVal hook_or_fn_0x2fea24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2fea70;
    r2 = hook_or_fn_0x2fe688(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2feaa4;
    r3 = [(id)r2 closeOwner:arg0];
    if (!(r3 & 1)) goto label_0x2fea78;
    goto label_0x2feaa8;

label_0x2fea70: ;
    goto label_0x2feaac;

label_0x2fea78: ;
    r4 = [(id)r2 navigation];
    r5 = hook_or_fn_0x2fc878(arg0, r4);
    if (!r5) goto label_0x2feabc;

label_0x2feaa4: ;
    return 0;

label_0x2feabc: ;
    r6 = hook_or_fn_0x2feafc(arg0);
    r7 = hook_or_fn_0x2fc630(arg0, @"exitProcess");
    r8 = hook_or_fn_0x2f751c(r7, @"closed");
    r9 = [(id)r8 boolValue];
    goto label_0x2feaa8;

label_0x2feaa8: ;
label_0x2feaac: ;
    return (DYVal)DYVal();
}

// [0x2feafc..0x2fec70] // Refs: NSThread
DYVal hook_or_fn_0x2feafc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2fec64;
    r2 = hook_or_fn_0x2fe688(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2fec60;
    r3 = [(id)r2 changing];
    if ((r3 & 1)) goto label_0x2fec60;
    r4 = [(id)r2 currentOwner];
    if (!r4) goto label_0x2fec60;
    r5 = [(id)r2 currentOwner];
    if (r5 != arg0) goto label_0x2fec60;
    r6 = [(id)r2 navigation];
    r7 = [(id)r6 viewControllers];
    r8 = [(id)r2 currentMember];
    r9 = [(id)r7 containsObject:r8];
    if ((r9 & 1)) goto label_0x2fec60;
    r10 = [(id)r2 showPreparedReturnTransition];
    r11 = [(id)r2 currentMember];
    r12 = hook_or_fn_0x2fbf74(arg0, r11, r8, arg3);
    r13 = [(id)r2 setRetired:r12];
    r14 = [(id)r2 setCurrentOwner:0];
    r15 = [(id)r2 setCurrentMember:0];
    r16 = [(id)r2 navigation];
    r17 = [(id)r16 topViewController];
    if (r17 == r2) goto label_0x2fec38;
    goto label_0x2fec60;

label_0x2fec38: ;
    r18 = [(id)r2 retired];
    if (!r18) goto label_0x2fec60;
    r19 = [(id)r2 returnPrevious];

label_0x2fec64: ;
    return arg0;

label_0x2fec60: ;
    return (DYVal)DYVal();
}

// [0x2fee84..0x2fef00] // Refs: UILongPressGestureRecognizer, UIPanGestureRecognizer, UITapGestureRecognizer
DYVal hook_or_fn_0x2fee84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [UITapGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2feeb4;
    r3 = [UILongPressGestureRecognizer class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2feed4;

label_0x2feeb4: ;
    r5 = [(id)arg0 numberOfTouchesRequired];

label_0x2feebc: ;
    return (v0 hi 2);

label_0x2feed4: ;
    r6 = [UIPanGestureRecognizer class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x2feef4;
    r8 = [(id)arg0 minimumNumberOfTouches];
    goto label_0x2feebc;

label_0x2feef4: ;
    r9 = [(id)arg0 numberOfTouches];
    goto label_0x2feebc;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveToolsLongPress

@implementation DY778LiveToolsLongPress

// [0x2fec70..0x2fecb8]
- (void)reset {
    DYVal r1, r2, r3;
    r1 = [super reset];
    r2 = [self contacts];
    r3 = [(id)r2 removeAllObjects];
    return;
}

// [0x2fecb8..0x2fed8c]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self contacts];
    if (r1) goto label_0x2fed04;
    r2 = [NSMutableSet new];
    r3 = [self setContacts:r2];

label_0x2fed04: ;
    r4 = [self contacts];
    r5 = [(id)r4 unionSet:touchesBegan];
    r6 = [self contacts];
    r7 = [(id)r6 count];
    if (r7 < 3) goto label_0x2fed60;
    r8 = [self state];
    r9 = [self setState:((r8 != 0) ? 4 : (4 + 1))];
    goto label_0x2fed7c;
    r10 = [super touchesBegan:touchesBegan withEvent:withEvent];
    return;

label_0x2fed60: ;
label_0x2fed7c: ;
    return;
}

// [0x2fed8c..0x2fedf0]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3;
    r1 = [self contacts];
    r2 = [(id)r1 minusSet:touchesEnded];
    r3 = [super touchesEnded:touchesEnded withEvent:withEvent];
    return;
}

// [0x2fedf0..0x2fee40]
- (BOOL)canPreventGestureRecognizer:(id)canPreventGestureRecognizer {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2fee84(canPreventGestureRecognizer, canPreventGestureRecognizer);
    if (!(r1 & 1)) goto label_0x2fee18;
    goto label_0x2fee30;
    r2 = [super canPreventGestureRecognizer:canPreventGestureRecognizer];
    return r2;

label_0x2fee18: ;
label_0x2fee30: ;
    return (BOOL)DYVal();
}

// [0x2fee40..0x2fee4c]
- (id)contacts {
    return self->_contacts;
}

// [0x2fee4c..0x2fee78]
- (void)setContacts:(id)contacts {
    self->_contacts = contacts;
    return;
}

// [0x2fee78..0x2fee84]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
