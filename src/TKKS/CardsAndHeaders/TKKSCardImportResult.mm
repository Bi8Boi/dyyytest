// ============================================================================
//  TKKSCardImportResult.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardImportResult : NSObject
//  Layout    : Binary Class @ 0x881538 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSCardImportResult

@implementation TKKSCardImportResult

// [0x0f92e8..0x0f92ec]
- (NSUInteger)importedCount {
    return self->_importedCount;
}

// [0x0f92ec..0x0f92f0]
- (void)setImportedCount:(NSUInteger)importedCount {
    self->_importedCount = importedCount;
    return;
}

// [0x0f92f0..0x0f92f4]
- (NSUInteger)failedCount {
    return self->_failedCount;
}

// [0x0f92f4..0x0f92f8]
- (void)setFailedCount:(NSUInteger)failedCount {
    self->_failedCount = failedCount;
    return;
}

// [0x0f92f8..0x0f92fc]
- (NSUInteger)autoAddedCount {
    return self->_autoAddedCount;
}

// [0x0f92fc..0x0f9300]
- (void)setAutoAddedCount:(NSUInteger)autoAddedCount {
    self->_autoAddedCount = autoAddedCount;
    return;
}

// [0x0f9300..0x0f9304]
- (id)importedCardIds {
    return self->_importedCardIds;
}

// [0x0f9304..0x0f9308]
- (void)setImportedCardIds:(id)importedCardIds {
    self->_importedCardIds = importedCardIds;
    return;
}

// [0x0f9308..0x0f930c]
- (id)summaryText {
    return self->_summaryText;
}

// [0x0f930c..0x0f9310]
- (void)setSummaryText:(id)summaryText {
    self->_summaryText = summaryText;
    return;
}

// [0x0f9310..0x0f932c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
