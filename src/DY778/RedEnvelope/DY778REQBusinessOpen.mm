// ============================================================================
//  DY778REQBusinessOpen.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REQBusinessOpen : NSObject
//  Layout    : Binary Class @ 0x886a60 | Instance Size: 96 bytes
//  Members   : 16 ivars, 16 properties, 33 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REQBusinessOpen

@implementation DY778REQBusinessOpen

// [0x339400..0x339414]
- (id)manager {
    return self->_manager;
}

// [0x339414..0x339418]
- (void)setManager:(id)manager {
    self->_manager = manager;
    return;
}

// [0x339418..0x33942c]
- (id)router {
    return self->_router;
}

// [0x33942c..0x339430]
- (void)setRouter:(id)router {
    self->_router = router;
    return;
}

// [0x339430..0x339434]
- (id)ticket {
    return self->_ticket;
}

// [0x339434..0x339450]
- (void)setTicket:(id)ticket {
    self->_ticket = ticket;
    return;
}

// [0x339450..0x339454]
- (id)manual {
    return self->_manual;
}

// [0x339454..0x339470]
- (void)setManual:(id)manual {
    self->_manual = manual;
    return;
}

// [0x339470..0x339474]
- (id)account {
    return self->_account;
}

// [0x339474..0x339478]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x339478..0x33947c]
- (id /* block */)validation {
    return self->_validation;
}

// [0x33947c..0x339480]
- (void)setValidation:(id /* block */)validation {
    self->_validation = validation;
    return;
}

// [0x339480..0x339484]
- (id)expectedSchema {
    return self->_expectedSchema;
}

// [0x339484..0x339488]
- (void)setExpectedSchema:(id)expectedSchema {
    self->_expectedSchema = expectedSchema;
    return;
}

// [0x339488..0x33948c]
- (id)nativeResult {
    return self->_nativeResult;
}

// [0x33948c..0x3394a8]
- (void)setNativeResult:(id)nativeResult {
    self->_nativeResult = nativeResult;
    return;
}

// [0x3394a8..0x3394bc]
- (id)manualController {
    return self->_manualController;
}

// [0x3394bc..0x3394c0]
- (void)setManualController:(id)manualController {
    self->_manualController = manualController;
    return;
}

// [0x3394c0..0x3394c4]
- (BOOL)waiting {
    return self->_waiting;
}

// [0x3394c4..0x3394c8]
- (void)setWaiting:(BOOL)waiting {
    self->_waiting = waiting;
    return;
}

// [0x3394c8..0x3394cc]
- (BOOL)scheduled {
    return self->_scheduled;
}

// [0x3394cc..0x3394d0]
- (void)setScheduled:(BOOL)scheduled {
    self->_scheduled = scheduled;
    return;
}

// [0x3394d0..0x3394d4]
- (BOOL)failed {
    return self->_failed;
}

// [0x3394d4..0x3394d8]
- (void)setFailed:(BOOL)failed {
    self->_failed = failed;
    return;
}

// [0x3394d8..0x3394dc]
- (BOOL)closed {
    return self->_closed;
}

// [0x3394dc..0x3394e0]
- (void)setClosed:(BOOL)closed {
    self->_closed = closed;
    return;
}

// [0x3394e0..0x3394e4]
- (BOOL)mounted {
    return self->_mounted;
}

// [0x3394e4..0x3394e8]
- (void)setMounted:(BOOL)mounted {
    self->_mounted = mounted;
    return;
}

// [0x3394e8..0x3394ec]
- (BOOL)closing {
    return self->_closing;
}

// [0x3394ec..0x3394f0]
- (void)setClosing:(BOOL)closing {
    self->_closing = closing;
    return;
}

// [0x3394f0..0x3394f4]
- (NSUInteger)invocations {
    return self->_invocations;
}

// [0x3394f4..0x3394f8]
- (void)setInvocations:(NSUInteger)invocations {
    self->_invocations = invocations;
    return;
}

// [0x3394f8..0x339530]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
