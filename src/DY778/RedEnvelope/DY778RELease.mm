// ============================================================================
//  DY778RELease.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778RELease : NSObject
//  Layout    : Binary Class @ 0x8868d0 | Instance Size: 200 bytes
//  Members   : 29 ivars, 29 properties, 59 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778RELease

@implementation DY778RELease

// [0x31ae5c..0x31ae70]
- (id)paidCard {
    return self->_paidCard;
}

// [0x31ae70..0x31ae74]
- (void)setPaidCard:(id)paidCard {
    self->_paidCard = paidCard;
    return;
}

// [0x31ae74..0x31ae78]
- (id)paidWeb {
    return self->_paidWeb;
}

// [0x31ae78..0x31ae94]
- (void)setPaidWeb:(id)paidWeb {
    self->_paidWeb = paidWeb;
    return;
}

// [0x31ae94..0x31ae98]
- (BOOL)confirmedTicket {
    return self->_confirmedTicket;
}

// [0x31ae98..0x31ae9c]
- (void)setConfirmedTicket:(BOOL)confirmedTicket {
    self->_confirmedTicket = confirmedTicket;
    return;
}

// [0x31ae9c..0x31aea0]
- (BOOL)checkingTicket {
    return self->_checkingTicket;
}

// [0x31aea0..0x31aea4]
- (void)setCheckingTicket:(BOOL)checkingTicket {
    self->_checkingTicket = checkingTicket;
    return;
}

// [0x31aea4..0x31aeb4]
- (void *)token {
    return self->_token;
}

// [0x31aeb4..0x31aec8]
- (void)setToken:(void *)token {
    self->_token = token;
    return;
}

// [0x31aec8..0x31aecc]
- (id)account {
    return self->_account;
}

// [0x31aecc..0x31aed0]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x31aed0..0x31aed4]
- (id)room {
    return self->_room;
}

// [0x31aed4..0x31aed8]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x31aed8..0x31aedc]
- (id)box {
    return self->_box;
}

// [0x31aedc..0x31aee0]
- (void)setBox:(id)box {
    self->_box = box;
    return;
}

// [0x31aee0..0x31aef4]
- (id)fragment {
    return self->_fragment;
}

// [0x31aef4..0x31aef8]
- (void)setFragment:(id)fragment {
    self->_fragment = fragment;
    return;
}

// [0x31aef8..0x31af0c]
- (id)manager {
    return self->_manager;
}

// [0x31af0c..0x31af10]
- (void)setManager:(id)manager {
    self->_manager = manager;
    return;
}

// [0x31af10..0x31af24]
- (id)container {
    return self->_container;
}

// [0x31af24..0x31af28]
- (void)setContainer:(id)container {
    self->_container = container;
    return;
}

// [0x31af28..0x31af2c]
- (id)managerSession {
    return self->_managerSession;
}

// [0x31af2c..0x31af48]
- (void)setManagerSession:(id)managerSession {
    self->_managerSession = managerSession;
    return;
}

// [0x31af48..0x31af4c]
- (id)quiet {
    return self->_quiet;
}

// [0x31af4c..0x31af68]
- (void)setQuiet:(id)quiet {
    self->_quiet = quiet;
    return;
}

// [0x31af68..0x31af6c]
- (id)beforeControllers {
    return self->_beforeControllers;
}

// [0x31af6c..0x31af88]
- (void)setBeforeControllers:(id)beforeControllers {
    self->_beforeControllers = beforeControllers;
    return;
}

// [0x31af88..0x31af8c]
- (BOOL)modern {
    return self->_modern;
}

// [0x31af8c..0x31af90]
- (void)setModern:(BOOL)modern {
    self->_modern = modern;
    return;
}

// [0x31af90..0x31af94]
- (BOOL)switchedPage {
    return self->_switchedPage;
}

// [0x31af94..0x31af98]
- (void)setSwitchedPage:(BOOL)switchedPage {
    self->_switchedPage = switchedPage;
    return;
}

// [0x31af98..0x31af9c]
- (BOOL)resultOnly {
    return self->_resultOnly;
}

// [0x31af9c..0x31afa0]
- (void)setResultOnly:(BOOL)resultOnly {
    self->_resultOnly = resultOnly;
    return;
}

// [0x31afa0..0x31afa4]
- (BOOL)webReadPending {
    return self->_webReadPending;
}

// [0x31afa4..0x31afa8]
- (void)setWebReadPending:(BOOL)webReadPending {
    self->_webReadPending = webReadPending;
    return;
}

// [0x31afa8..0x31afac]
- (id)webPage {
    return self->_webPage;
}

// [0x31afac..0x31afc8]
- (void)setWebPage:(id)webPage {
    self->_webPage = webPage;
    return;
}

// [0x31afc8..0x31afcc]
- (double)webReadAt {
    return self->_webReadAt;
}

// [0x31afcc..0x31afd0]
- (void)setWebReadAt:(double)webReadAt {
    self->_webReadAt = webReadAt;
    return;
}

// [0x31afd0..0x31afd4]
- (double)webPageAt {
    return self->_webPageAt;
}

// [0x31afd4..0x31afd8]
- (void)setWebPageAt:(double)webPageAt {
    self->_webPageAt = webPageAt;
    return;
}

// [0x31afd8..0x31afdc]
- (double)submittedAt {
    return self->_submittedAt;
}

// [0x31afdc..0x31afe0]
- (void)setSubmittedAt:(double)submittedAt {
    self->_submittedAt = submittedAt;
    return;
}

// [0x31afe0..0x31afe4]
- (double)candidateAt {
    return self->_candidateAt;
}

// [0x31afe4..0x31afe8]
- (void)setCandidateAt:(double)candidateAt {
    self->_candidateAt = candidateAt;
    return;
}

// [0x31afe8..0x31afec]
- (id)candidateFingerprint {
    return self->_candidateFingerprint;
}

// [0x31afec..0x31aff0]
- (void)setCandidateFingerprint:(id)candidateFingerprint {
    self->_candidateFingerprint = candidateFingerprint;
    return;
}

// [0x31aff0..0x31aff4]
- (id)failureDetail {
    return self->_failureDetail;
}

// [0x31aff4..0x31aff8]
- (void)setFailureDetail:(id)failureDetail {
    self->_failureDetail = failureDetail;
    return;
}

// [0x31aff8..0x31affc]
- (id)touchObserver {
    return self->_touchObserver;
}

// [0x31affc..0x31b018]
- (void)setTouchObserver:(id)touchObserver {
    self->_touchObserver = touchObserver;
    return;
}

// [0x31b018..0x31b01c]
- (BOOL)cancelled {
    return self->_cancelled;
}

// [0x31b01c..0x31b020]
- (void)setCancelled:(BOOL)cancelled {
    self->_cancelled = cancelled;
    return;
}

// [0x31b020..0x31b024]
- (BOOL)delivered {
    return self->_delivered;
}

// [0x31b024..0x31b028]
- (void)setDelivered:(BOOL)delivered {
    self->_delivered = delivered;
    return;
}

// [0x31b028..0x31b030]
- (int)exitReason {
    return self->_exitReason;
}

// [0x31b030..0x31b038]
- (void)setExitReason:(int)exitReason {
    self->_exitReason = exitReason;
    return;
}

// [0x31b038..0x31b090]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
