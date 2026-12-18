// ============================================================================
//  DY778RoomRetirement.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778RoomRetirement : NSObject
//  Layout    : Binary Class @ 0x8861a0 | Instance Size: 32 bytes
//  Members   : 3 ivars, 4 properties, 8 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778RoomRetirement

@implementation DY778RoomRetirement

// [0x2fb030..0x2fb0d8]
- (BOOL)complete {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self process];
    r2 = [self player];
    r3 = [self requested];
    if (!r3) goto label_0x2fb098;
    if (!r1) goto label_0x2fb0a0;
    r4 = hook_or_fn_0x2f751c(r1, @"closed");
    r5 = [(id)r4 boolValue];
    if (!(r5 & 1)) goto label_0x2fb0b4;
    if (r2) goto label_0x2fb0a4;
    goto label_0x2fb0b8;

label_0x2fb098: ;
    goto label_0x2fb0bc;

label_0x2fb0a0: ;
    if (!r2) goto label_0x2fb0d0;
    r6 = [(id)r2 stopped];
    if (r1) goto label_0x2fb0b8;
    goto label_0x2fb0bc;

label_0x2fb0b4: ;
    return 0;

label_0x2fb0d0: ;
    goto label_0x2fb0bc;

label_0x2fb0a4: ;
label_0x2fb0b8: ;
label_0x2fb0bc: ;
    return (BOOL)DYVal();
}

// [0x2fb0d8..0x2fb0ec]
- (id)process {
    return self->_process;
}

// [0x2fb0ec..0x2fb0f0]
- (void)setProcess:(id)process {
    self->_process = process;
    return;
}

// [0x2fb0f0..0x2fb0f4]
- (id)player {
    return self->_player;
}

// [0x2fb0f4..0x2fb110]
- (void)setPlayer:(id)player {
    self->_player = player;
    return;
}

// [0x2fb110..0x2fb114]
- (BOOL)requested {
    return self->_requested;
}

// [0x2fb114..0x2fb118]
- (void)setRequested:(BOOL)requested {
    self->_requested = requested;
    return;
}

// [0x2fb118..0x2fb134]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
