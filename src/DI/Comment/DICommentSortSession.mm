// ============================================================================
//  DICommentSortSession.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentSortSession : NSObject
//  Layout    : Binary Class @ 0x881ee8 | Instance Size: 80 bytes
//  Members   : 12 ivars, 12 properties, 27 methods, 0 helper/hook funcs
//  Class Refs: DICommentSortOrder, NSMutableArray, NSMutableDictionary
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DICommentSortSession

@implementation DICommentSortSession

// [0x14bf9c..0x14c020]
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DICommentSortSession")), @selector(init));
    if (!r1) goto label_0x14c014;
    r2 = DYMsg(objc_getClass("DICommentSortOrder"), @selector(new));
    *(r1 + 0x28) = r2;
    r3 = DYMsg(objc_getClass("DICommentSortOrder"), @selector(new));
    *(r1 + 0x30) = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x38) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x40) = r5;

label_0x14c014: ;
    return r1;
}

// [0x14c020..0x14c09c]
- (void)resetAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(sectionOrder));
    r2 = DYMsg(r1, @selector(reset));
    r3 = DYMsg(self, @selector(rowOrder));
    r4 = DYMsg(r3, @selector(reset));
    r5 = DYMsg(self, @selector(masterSections));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(self, @selector(masterByKey));
    r8 = DYMsg(r7, @selector(removeAllObjects));
    return;
}

// [0x14c09c..0x14c0b0]
- (id)viewModel {
    return self->_viewModel;
}

// [0x14c0b0..0x14c0b4]
- (void)setViewModel:(id)viewModel {
    self->_viewModel = viewModel;
    return;
}

// [0x14c0b4..0x14c0c8]
- (id)listController {
    return self->_listController;
}

// [0x14c0c8..0x14c0cc]
- (void)setListController:(id)listController {
    self->_listController = listController;
    return;
}

// [0x14c0cc..0x14c0d0]
- (id)workID {
    return self->_workID;
}

// [0x14c0d0..0x14c0d4]
- (void)setWorkID:(id)workID {
    self->_workID = workID;
    return;
}

// [0x14c0d4..0x14c0d8]
- (id)sectionOrder {
    return self->_sectionOrder;
}

// [0x14c0d8..0x14c0f4]
- (void)setSectionOrder:(id)sectionOrder {
    self->_sectionOrder = sectionOrder;
    return;
}

// [0x14c0f4..0x14c0f8]
- (id)rowOrder {
    return self->_rowOrder;
}

// [0x14c0f8..0x14c114]
- (void)setRowOrder:(id)rowOrder {
    self->_rowOrder = rowOrder;
    return;
}

// [0x14c114..0x14c118]
- (id)masterSections {
    return self->_masterSections;
}

// [0x14c118..0x14c134]
- (void)setMasterSections:(id)masterSections {
    self->_masterSections = masterSections;
    return;
}

// [0x14c134..0x14c138]
- (id)masterByKey {
    return self->_masterByKey;
}

// [0x14c138..0x14c154]
- (void)setMasterByKey:(id)masterByKey {
    self->_masterByKey = masterByKey;
    return;
}

// [0x14c154..0x14c158]
- (BOOL)applying {
    return self->_applying;
}

// [0x14c158..0x14c15c]
- (void)setApplying:(BOOL)applying {
    self->_applying = applying;
    return;
}

// [0x14c15c..0x14c160]
- (BOOL)busy {
    return self->_busy;
}

// [0x14c160..0x14c164]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}

// [0x14c164..0x14c168]
- (BOOL)pending {
    return self->_pending;
}

// [0x14c168..0x14c16c]
- (void)setPending:(BOOL)pending {
    self->_pending = pending;
    return;
}

// [0x14c16c..0x14c170]
- (BOOL)resetPending {
    return self->_resetPending;
}

// [0x14c170..0x14c174]
- (void)setResetPending:(BOOL)resetPending {
    self->_resetPending = resetPending;
    return;
}

// [0x14c174..0x14c178]
- (NSUInteger)lastEligibleCount {
    return self->_lastEligibleCount;
}

// [0x14c178..0x14c17c]
- (void)setLastEligibleCount:(NSUInteger)lastEligibleCount {
    self->_lastEligibleCount = lastEligibleCount;
    return;
}


@end
