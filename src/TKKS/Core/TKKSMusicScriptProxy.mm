// ============================================================================
//  TKKSMusicScriptProxy.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSMusicScriptProxy : NSObject <WKScriptMessageHandler>
//  Layout    : Binary Class @ 0x8823c0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 5 properties, 4 methods, 1 helper/hook funcs
//  Class Refs: TKKSMusicPlayerBridge
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x160160..0x16018c] // GlobalBlock struct @ 0x73ece0 | Refs: TKKSMusicPlayerBridge
DYVal __global_block_invoke_0x160160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSMusicPlayerBridge alloc] init];
    g_data_0x88d338 = r1;
    return g_data_0x88d338;
}

#pragma mark - @implementation TKKSMusicScriptProxy

@implementation TKKSMusicScriptProxy

// [0x16018c..0x1601d0]
- (void)userContentController:(id)userContentController didReceiveScriptMessage:(id)didReceiveScriptMessage {
    DYVal r1, r2;
    r1 = [self target];
    r2 = [(id)r1 userContentController:userContentController didReceiveScriptMessage:didReceiveScriptMessage];
    return;
}

// [0x1601d0..0x1601e4]
- (id)target {
    return self->_target;
}

// [0x1601e4..0x1601e8]
- (void)setTarget:(id)target {
    self->_target = target;
    return;
}

// [0x1601e8..0x1601ec]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
