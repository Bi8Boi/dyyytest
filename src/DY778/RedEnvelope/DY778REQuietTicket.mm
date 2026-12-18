// ============================================================================
//  DY778REQuietTicket.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REQuietTicket : NSObject
//  Layout    : Binary Class @ 0x886a10 | Instance Size: 48 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REQuietTicket

@implementation DY778REQuietTicket

// [0x339384..0x339398]
- (id)session {
    return self->_session;
}

// [0x339398..0x33939c]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x33939c..0x3393a0]
- (id)room {
    return self->_room;
}

// [0x3393a0..0x3393a4]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x3393a4..0x3393a8]
- (BOOL)retired {
    return self->_retired;
}

// [0x3393a8..0x3393ac]
- (void)setRetired:(BOOL)retired {
    self->_retired = retired;
    return;
}

// [0x3393ac..0x3393b0]
- (BOOL)manual {
    return self->_manual;
}

// [0x3393b0..0x3393b4]
- (void)setManual:(BOOL)manual {
    self->_manual = manual;
    return;
}

// [0x3393b4..0x3393b8]
- (BOOL)nativeStarted {
    return self->_nativeStarted;
}

// [0x3393b8..0x3393bc]
- (void)setNativeStarted:(BOOL)nativeStarted {
    self->_nativeStarted = nativeStarted;
    return;
}

// [0x3393bc..0x3393c0]
- (id /* block */)manualValidation {
    return self->_manualValidation;
}

// [0x3393c0..0x3393c4]
- (void)setManualValidation:(id /* block */)manualValidation {
    self->_manualValidation = manualValidation;
    return;
}

// [0x3393c4..0x3393d8]
- (id)businessOpen {
    return self->_businessOpen;
}

// [0x3393d8..0x3393dc]
- (void)setBusinessOpen:(id)businessOpen {
    self->_businessOpen = businessOpen;
    return;
}

// [0x3393dc..0x339400]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
