// ============================================================================
//  TKKSProgressUnderlay.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSProgressUnderlay : NSObject
//  Layout    : Binary Class @ 0x880ea8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 8 methods, 1 helper/hook funcs
//  Class Refs: CALayer, TKKSConfig
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x08fd84..0x08fde0]
DYVal hook_or_fn_0x08fd84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setScheduled:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(container));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x08fdd4;
    r4 = DYMsg(*(arg0 + 0x20), @selector(sync));

label_0x08fdd4: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSProgressUnderlay

@implementation TKKSProgressUnderlay

// [0x08fde0..0x090054]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v30;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(window));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (!r2) goto label_0x08ffa4;
    r4 = DYMsg(r2, @selector(bounds));
    r5 = DYMsg(r2, @selector(bounds));
    if (d8 <= d2) goto label_0x08ffa4;
    r6 = DYMsg(r3, @selector(homeVideoFullScreen));
    if ((r6 & 1)) goto label_0x08fe84;
    r7 = DYMsg(r3, @selector(homeDockEnabled));
    if (!r7) goto label_0x08fe60;
    r8 = hook_or_fn_0x020708(r7, v30);
    if ((r8 & 1)) goto label_0x08fe84;

label_0x08fe60: ;
    r9 = DYMsg(r3, @selector(homeVideoProgressOffset));
    if (r9) goto label_0x08fe84;
    r10 = DYMsg(r3, @selector(progressPersistent));
    if ((r10 & 1)) goto label_0x08fe84;
    r11 = DYMsg(r3, @selector(progressTimePlacement));
    if (!r11) goto label_0x08ffa4;

label_0x08fe84: ;
    r12 = hook_or_fn_0x08edb0(r1);
    if (!r12) goto label_0x08fea0;
    goto label_0x08fec4;

label_0x08fea0: ;
    r13 = hook_or_fn_0x08fcb0(r1);
    r14 = hook_or_fn_0x08b5d0(r13, 0);
    if (r14 != 1) goto label_0x08ffa4;

label_0x08fec4: ;
    r15 = DYMsg(self, @selector(mask));
    if (r15) goto label_0x08fefc;
    r16 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r17 = DYMsg(self, @selector(setMask:), r16);

label_0x08fefc: ;
    r18 = DYMsg(r1, @selector(layer));
    r19 = DYMsg(r18, @selector(mask));
    r20 = DYMsg(self, @selector(mask));
    if (r19 == r20) goto label_0x090040;
    r21 = DYMsg(r1, @selector(layer));
    r22 = DYMsg(r21, @selector(mask));
    r23 = DYMsg(self, @selector(setOriginal:), r22);
    r24 = DYMsg(self, @selector(mask));
    r25 = DYMsg(r1, @selector(layer));
    r26 = DYMsg(r25, @selector(setMask:), r24);
    goto label_0x090040;

label_0x08ffa4: ;
    r27 = DYMsg(r24, @selector(mask));
    if (!r27) goto label_0x090040;
    r28 = DYMsg(r1, @selector(layer));
    r29 = DYMsg(r28, @selector(mask));
    r30 = DYMsg(r24, @selector(mask));
    if (r29 != r30) goto label_0x090030;
    r31 = DYMsg(r24, @selector(original));
    r32 = DYMsg(r1, @selector(layer));
    r33 = DYMsg(r32, @selector(setMask:), r31);
    r34 = DYMsg(r24, @selector(setMask:), 0);
    r35 = DYMsg(r24, @selector(setOriginal:), 0);
    return;

label_0x090030: ;
label_0x090040: ;
    return;
}

// [0x090054..0x090068]
- (id)view {
    return self->_view;
}

// [0x090068..0x09006c]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x09006c..0x090070]
- (id)mask {
    return self->_mask;
}

// [0x090070..0x09008c]
- (void)setMask:(id)mask {
    self->_mask = mask;
    return;
}

// [0x09008c..0x090090]
- (id)original {
    return self->_original;
}

// [0x090090..0x0900ac]
- (void)setOriginal:(id)original {
    self->_original = original;
    return;
}


@end
