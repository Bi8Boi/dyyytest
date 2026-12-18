// ============================================================================
//  DIHomePlayerItemObserver.mm
//  Subsystem : DI / Features
//  Hierarchy : DIHomePlayerItemObserver : NSObject
//  Layout    : Binary Class @ 0x887c08 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 9 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIHomePlayerItemObserver

@implementation DIHomePlayerItemObserver

// [0x3e6568..0x3e65d4]
- (void)attachToItem:(id)attachToItem onFailed:(id /* block */)onFailed {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self detach];
    if (!attachToItem) goto label_0x3e65b8;
    r2 = [self setObservedItem:attachToItem];
    r3 = [self setOnFailed:onFailed];
    r4 = [attachToItem addObserver:self forKeyPath:@"status" options:1 context:g_data_0x88aba0];
    return;
    r5 = DY_SDK_CALL(objc_begin_catch, attachToItem, self, @"status");
    r6 = DY_SDK_CALL(objc_end_catch, r5, self, @"status");
    goto label_0x3e65b8;

label_0x3e65b8: ;
    return;
}

// [0x3e65d4..0x3e6644]
- (void)detach {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal w1;
    r1 = [self observedItem];
    r2 = [self setObservedItem:0];
    r3 = [self setOnFailed:0];
    if (!r1) goto label_0x3e6620;
    r4 = [(id)r1 removeObserver:self forKeyPath:@"status" context:g_data_0x88aba0];

label_0x3e6620: ;
    return;
    if (w1 != 1) goto label_0x3e6640;
    r5 = DY_SDK_CALL(objc_begin_catch, r1);
    r6 = DY_SDK_CALL(objc_end_catch, r5);
    goto label_0x3e6620;

label_0x3e6640: ;
    r7 = __Unwind_Resume();
    return;
}

// [0x3e6644..0x3e6720]
- (void)observeValueForKeyPath:(id)observeValueForKeyPath ofObject:(id)ofObject change:(id)change context:(void *)context {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    if (context != g_data_0x88aba0) goto label_0x3e6714;
    r1 = [self observedItem];
    if (ofObject == r1) goto label_0x3e6694;
    goto label_0x3e670c;

label_0x3e6694: ;
    r2 = [ofObject status];
    if (r2 != 2) goto label_0x3e6710;
    r3 = [ofObject error];
    r4 = [self onFailed];
    r5 = [self detach];
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);

label_0x3e670c: ;
    return;

label_0x3e6710: ;
label_0x3e6714: ;
    return;
}

// [0x3e6720..0x3e674c]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self detach];
    r2 = [super dealloc];
    return;
}

// [0x3e674c..0x3e6760]
- (id)observedItem {
    return self->_observedItem;
}

// [0x3e6760..0x3e6764]
- (void)setObservedItem:(id)observedItem {
    self->_observedItem = observedItem;
    return;
}

// [0x3e6764..0x3e6768]
- (id /* block */)onFailed {
    return self->_onFailed;
}

// [0x3e6768..0x3e676c]
- (void)setOnFailed:(id /* block */)onFailed {
    self->_onFailed = onFailed;
    return;
}

// [0x3e676c..0x3e6788]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
