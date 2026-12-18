// ============================================================================
//  DY778RadarLookupRequest.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarLookupRequest : NSObject
//  Layout    : Binary Class @ 0x886448 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 25 methods, 5 helper/hook funcs
//  Class Refs: AWEUserLikesDataManager, DY778RadarNetwork, NSArray, NSNumber, NSURL, NSURLComponents, NetworkProviderDomain, UIApplication
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x30abc0..0x30ace8] // Refs: NetworkProviderDomain
DYVal hook_or_fn_0x30abc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x31301c(DYCallSDK(NSClassFromString, @"NetworkProviderDomain"), @"apiDomain", NSArray0__struct, arg3);
    r2 = hook_or_fn_0x30af44(r1, @"apiDomain", NSArray0__struct, arg3);
    if (!r2) goto label_0x30ac24;
    goto label_0x30ac54;

label_0x30ac24: ;
    r3 = hook_or_fn_0x31301c(r2, @"apiHost", NSArray0__struct);
    r4 = hook_or_fn_0x30af44(r3, @"apiHost", NSArray0__struct);
    if (r4) goto label_0x30acb4;
    r5 = hook_or_fn_0x21179c(r1, @"apiHost", NSArray0__struct);
    r6 = hook_or_fn_0x30b0c8(r5, @"apiHost", NSArray0__struct);
    r7 = hook_or_fn_0x31301c(r6, @"likeRequestURL", NSArray0__struct);
    r8 = hook_or_fn_0x30af44(r7, @"likeRequestURL", NSArray0__struct);

label_0x30acb4: ;
    r9 = DYMsg(((r8 == 0) ? DYVal(@"https) : DYVal(//aweme.snssdk.com" : r8)), @selector(stringByAppendingString:), arg0);
    return r9;

label_0x30ac54: ;
    return (DYVal)DYVal();
}

// [0x30ace8..0x30af44]
DYVal hook_or_fn_0x30ace8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r28, r29, tmp27;
    DYVal local_0x8;
    DYVal v30;
    if (arg2) goto label_0x30ad5c;
    r1 = DYMsg(arg0[0x20], @selector(current));
    if (!(r1 & 1)) goto label_0x30ad5c;
    r2 = DYMsg(arg0[0x20], @selector(handle));
    r3 = hook_or_fn_0x30eb58(arg1, r2, &local_0x8, v30);
    if (!0) goto label_0x30ad74;
    r4 = DYMsg(arg0[0x20], @selector(finish:error:), 0, 0);
    goto label_0x30af3c;

label_0x30ad5c: ;
    r5 = DYMsg(arg0[0x20], @selector(finish:error:), 0, 0);
    return arg1;

label_0x30ad74: ;
    r6 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"count");
    r7 = DYMsg(r6, @selector(unsignedIntegerValue));
    r8 = DYMsg(arg0[0x20], @selector(recognized));
    r9 = DYMsg(arg0[0x20], @selector(setRecognized:), (r8 + r7));
    r10 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"profile");
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"uid");
    r12 = hook_or_fn_0x312eb0(r11, @"uid");
    if (!r12) goto label_0x30adf8;
    r13 = DYMsg(arg0[0x20], @selector(profile:), r10);
    goto label_0x30af38;

label_0x30adf8: ;
    r14 = hook_or_fn_0x30dfd4(arg1);
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"cursor");
    r16 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"searchID");
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x30ae74;
    r18 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"searchID");
    r19 = DYMsg(arg0[0x20], @selector(setSearchID:), r18);

label_0x30ae74: ;
    if (arg0[0x30] > 1) goto label_0x30aed8;
    r20 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"more");
    r21 = DYMsg(r20, @selector(boolValue));
    if (!(r21 & 1)) goto label_0x30aed4;
    r22 = DYMsg(r15, @selector(longLongValue));
    r23 = DYMsg(arg0[0x28], @selector(longLongValue));
    if (r22 <= r23) goto label_0x30aed8;
    r24 = DYMsg(arg0[0x20], @selector(rawPage:cursor:), (arg0[0x30] + 1), r15);
    goto label_0x30af30;

label_0x30aed8: ;
    r25 = DYMsg(arg0[0x20], @selector(recognized));
    r26 = DYMsg(arg0[0x20], @selector(recognized));
    tmp27 = ((r26 == 0) ? DYVal(@"抖音搜索暂未返回可核对的用户资料，可改用用户 UID 或主页分享链接。" ) : DYVal(@"搜索结果中未匹配到完整抖音号，可改用用户 UID 或主页分享链接。"));
    r28 = hook_or_fn_0x313cb0(((r25 == 0) ? DYVal(502 ) : DYVal(404)), tmp27);
    r29 = DYMsg(arg0[0x20], @selector(finish:error:), 0, r28);
    goto label_0x30ad64;

label_0x30ad64: ;
label_0x30aed4: ;
label_0x30af30: ;
label_0x30af38: ;
label_0x30af3c: ;
    return (DYVal)DYVal();
}

// [0x30af44..0x30b0c8] // Refs: NSURL, NSURLComponents
DYVal hook_or_fn_0x30af44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30af88;
    r3 = DYMsg(arg0, @selector(absoluteString));
    goto label_0x30af98;

label_0x30af88: ;
    r4 = hook_or_fn_0x312d38(arg0);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x30afb4;
    r6 = DYMsg(r4, @selector(hasPrefix:), @"/");
    if (!(r6 & 1)) goto label_0x30afbc;

label_0x30afb4: ;
    goto label_0x30b060;

label_0x30afbc: ;
    r7 = DYMsg(r4, @selector(containsString:), @"://");
    if ((r7 & 1)) goto label_0x30afec;
    r8 = DYMsg(@"https://", @selector(stringByAppendingString:), r4);

label_0x30afec: ;
    r9 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r8);
    r10 = DYMsg(r9, @selector(scheme));
    r11 = DYMsg(r10, @selector(isEqualToString:), @"https");
    if (!(r11 & 1)) goto label_0x30b054;
    r12 = DYMsg(r9, @selector(host));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x30b050;
    r14 = DYMsg(r9, @selector(user));
    if (!r14) goto label_0x30b070;

label_0x30b058: ;
    return 0;

label_0x30b070: ;
    r15 = DYMsg(r9, @selector(password));
    if (r15) goto label_0x30b058;
    r16 = DYMsg(r9, @selector(setPath:), @"");
    r17 = DYMsg(r9, @selector(setQuery:), 0);
    r18 = DYMsg(r9, @selector(setFragment:), 0);
    r19 = DYMsg(r9, @selector(string));
    goto label_0x30b05c;

label_0x30af98: ;
label_0x30b050: ;
label_0x30b054: ;
label_0x30b05c: ;
label_0x30b060: ;
    return (DYVal)DYVal();
}

// [0x30b0c8..0x30b148] // Refs: AWEUserLikesDataManager
DYVal hook_or_fn_0x30b0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x312f84(DYMsg(DYCallSDK(NSClassFromString, @"AWEUserLikesDataManager"), @selector(alloc)), @"initWithUserID:", "@", "@");
    if (!r1) goto label_0x30b12c;
    r2 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEUserLikesDataManager"), @selector(alloc)), @selector(initWithUserID:), arg0);
    goto label_0x30b130;
    if (@"initWithUserID:" != 1) goto label_0x30b144;
    r3 = DYCallSDK(objc_begin_catch, r2, @"initWithUserID:", arg0, "@");
    r4 = DYCallSDK(objc_end_catch, r3, @"initWithUserID:", arg0, "@");

label_0x30b12c: ;
    return 0;

label_0x30b144: ;
    r5 = __Unwind_Resume();

label_0x30b130: ;
    return (DYVal)DYVal();
}

// [0x30b148..0x30b350] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x30b148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28, local_0x68, local_0x70;
    DYVal stack_chk_guard, v1, v30;
    if (arg0[0x40]) goto label_0x30b1d0;
    r1 = hook_or_fn_0x312f34(arg0[0x20], @"count", 0x801de0, v30);
    r2 = hook_or_fn_0x312f34(arg0[0x20], @"cursor", @(9007199261256542), v30);
    r3 = hook_or_fn_0x312f34(arg0[0x20], @"searchSource", @"normal_search", v30);
    r4 = hook_or_fn_0x312f34(arg0[0x20], @"initialSearchSource", @"normal_search", v30);

label_0x30b1d0: ;
    *&local_0x68 = /* weak */ v1;
    r5 = DYMsg((*DYVal(arg0)), @selector(handle));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (0x746f78 == 0));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x70, 4);
    r8 = hook_or_fn_0x31301c((*DYVal(arg0)), arg0[0x30], r7, 4);
    if (stack_chk_guard != &local_0x28) goto label_0x30b330;
    return &local_0x0;

label_0x30b330: ;
    goto label_0x30b34c;
    r9 = __Unwind_Resume(&local_0x68);

label_0x30b34c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RadarLookupRequest

@implementation DY778RadarLookupRequest

// [0x30a624..0x30a69c]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(finished));
    if (!(r1 & 1)) goto label_0x30a648;
    goto label_0x30a690;

label_0x30a648: ;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (!r3) goto label_0x30a66c;
    goto label_0x30a68c;

label_0x30a66c: ;
    r4 = DYMsg(0, @selector(account));
    r5 = DYMsg(0, @selector(accountGeneration));
    r6 = hook_or_fn_0x211eb8(r4, r5);

label_0x30a690: ;
    return r6;

label_0x30a68c: ;
    return (BOOL)DYVal();
}

// [0x30a69c..0x30a740]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(finished));
    if ((r1 & 1)) goto label_0x30a730;
    r2 = DYMsg(self, @selector(current));
    if ((r2 & 1)) goto label_0x30a6ec;
    r3 = hook_or_fn_0x313cb0(-999, @"账号或前台状态已变化，请重新查找。", finish, error);
    r4 = DYMsg(self, @selector(setFinished:), 1);
    r5 = DYMsg(self, @selector(setManager:), 0);
    r6 = DYMsg(self, @selector(completion));
    r7 = DYMsg(self, @selector(setCompletion:), 0);
    if (!r6) goto label_0x30a72c;
    r8 = (r6[0x10])(r6, ((r3 == 0) ? DYVal(0 ) : DYVal(0)), r3, error);
    return;

label_0x30a6ec: ;
label_0x30a72c: ;
label_0x30a730: ;
    return;
}

// [0x30a740..0x30a7c4]
- (void)profile:(id)profile {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x30a7b0;
    r2 = DYMsg(self, @selector(handle));
    r3 = DYMsg(self, @selector(owner));
    r4 = hook_or_fn_0x30b8e0(profile, r2, r3, &local_0x8);
    goto label_0x30a7b8;
    r5 = DYMsg(self, @selector(finish:error:), 0, 0);
    return;

label_0x30a7b0: ;
label_0x30a7b8: ;
    return;
}

// [0x30a7c4..0x30a888]
- (void)link:(id)link {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x30a874;
    r2 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r3 = DYMsg(self, @selector(owner));
    r4 = DYMsg(r2, @selector(perform:owner:start:completion:), @"DY778Radar.homepageRedirect", r3, &local_0x28, &local_0x0);
    goto label_0x30a87c;
    r5 = DYMsg(self, @selector(finish:error:), 0, 0);
    return;

label_0x30a874: ;
label_0x30a87c: ;
    return;
}

// [0x30a888..0x30aa30]
- (void)nativePage:(NSUInteger)nativePage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x38;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x30a9f4;
    r2 = DYMsg(self, @selector(manager));
    r3 = hook_or_fn_0x312f84(r2, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@B@");
    if ((r3 & 1)) goto label_0x30a8f8;
    r4 = hook_or_fn_0x312f84(r2, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@c@");
    if (!(r4 & 1)) goto label_0x30aa14;

label_0x30a8f8: ;
    r5 = hook_or_fn_0x312bd4(r2, @"cursor");
    r6 = hook_or_fn_0x312dd4(r5, @"cursor");
    r7 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r8 = DYMsg(self, @selector(owner));
    r9 = DYMsg(r7, @selector(perform:owner:start:completion:), @"AWESearchUserManager.fetchUsersWithKeyword", r8, &local_0x38, &local_0x0);
    goto label_0x30aa24;
    DYMsg(self, @selector(finish:error:), 0, 0);
    return;

label_0x30aa14: ;
    r10 = DYMsg(self, @selector(rawPage:cursor:), 0, @(9007199261256542));
    return;

label_0x30a9f4: ;
label_0x30aa24: ;
    return;
}

// [0x30aa30..0x30ab34]
- (void)rawPage:(NSUInteger)rawPage cursor:(id)cursor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v2;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x30ab20;
    r2 = DYMsg(self, @selector(handle));
    r3 = DYMsg(self, @selector(searchID));
    r4 = hook_or_fn_0x30ddac(r2, cursor, r3, cursor);
    r5 = hook_or_fn_0x30abc0(@"/aweme/v2/search/discover/", cursor, r3, cursor);
    r6 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r7 = DYMsg(self, @selector(owner));
    r8 = DYMsg(r6, @selector(get:parameters:owner:completion:), r5, r4, r7, &local_0x8);
    goto label_0x30ab28;
    r9 = DYMsg(self, @selector(finish:error:), 0, 0);
    return;

label_0x30ab20: ;
label_0x30ab28: ;
    return;
}

// [0x30ab34..0x30ab38]
- (id)account {
    return self->_account;
}

// [0x30ab38..0x30ab3c]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x30ab3c..0x30ab40]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x30ab40..0x30ab44]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x30ab44..0x30ab48]
- (id)owner {
    return self->_owner;
}

// [0x30ab48..0x30ab4c]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x30ab4c..0x30ab50]
- (id)handle {
    return self->_handle;
}

// [0x30ab50..0x30ab54]
- (void)setHandle:(id)handle {
    self->_handle = handle;
    return;
}

// [0x30ab54..0x30ab58]
- (id)searchID {
    return self->_searchID;
}

// [0x30ab58..0x30ab5c]
- (void)setSearchID:(id)searchID {
    self->_searchID = searchID;
    return;
}

// [0x30ab5c..0x30ab60]
- (id /* block */)completion {
    return self->_completion;
}

// [0x30ab60..0x30ab64]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x30ab64..0x30ab68]
- (id)manager {
    return self->_manager;
}

// [0x30ab68..0x30ab84]
- (void)setManager:(id)manager {
    self->_manager = manager;
    return;
}

// [0x30ab84..0x30ab88]
- (NSUInteger)recognized {
    return self->_recognized;
}

// [0x30ab88..0x30ab8c]
- (void)setRecognized:(NSUInteger)recognized {
    self->_recognized = recognized;
    return;
}

// [0x30ab8c..0x30ab90]
- (BOOL)finished {
    return self->_finished;
}

// [0x30ab90..0x30ab94]
- (void)setFinished:(BOOL)finished {
    self->_finished = finished;
    return;
}


@end
