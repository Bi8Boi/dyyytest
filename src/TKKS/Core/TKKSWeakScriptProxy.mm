// ============================================================================
//  TKKSWeakScriptProxy.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSWeakScriptProxy : NSObject <WKScriptMessageHandler>
//  Layout    : Binary Class @ 0x8815b0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 5 properties, 4 methods, 1 helper/hook funcs
//  Class Refs: TKKSCardRepository
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0fc86c..0x0fc898] // GlobalBlock struct @ 0x73dd88 | Refs: TKKSCardRepository
DYVal __global_block_invoke_0x0fc86c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSCardRepository alloc] init];
    g_data_0x88d1b8 = r1;
    return g_data_0x88d1b8;
}

#pragma mark - @implementation TKKSWeakScriptProxy

@implementation TKKSWeakScriptProxy

// [0x0fc898..0x0fc8dc]
- (void)userContentController:(id)userContentController didReceiveScriptMessage:(id)didReceiveScriptMessage {
    DYVal r1, r2;
    r1 = [self target];
    r2 = [(id)r1 userContentController:userContentController didReceiveScriptMessage:didReceiveScriptMessage];
    return;
}

// [0x0fc8dc..0x0fc8f0]
- (id)target {
    return self->_target;
}

// [0x0fc8f0..0x0fc8f4]
- (void)setTarget:(id)target {
    self->_target = target;
    return;
}

// [0x0fc8f4..0x0fc8f8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
