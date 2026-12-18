// ============================================================================
//  DY778SparkPanelBinding.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778SparkPanelBinding : NSObject
//  Layout    : Binary Class @ 0x8830b8 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 19 methods, 24 helper/hook funcs
//  Class Refs: DAITheme, DKPromptContent, NSMutableDictionary, NSString, UIImage
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1926ac..0x1926d4]
DYVal hook_or_fn_0x1926ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
}

// [0x1926d4..0x192808] // Refs: UIImage
DYVal hook_or_fn_0x1926d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!(arg1 & 1)) goto label_0x1926f4;
    goto label_0x192754;

label_0x1926f4: ;
    r1 = DYMsg(arg0, @selector(isEqualToString:), @"spark");
    if (!(r1 & 1)) goto label_0x192710;
    goto label_0x192754;

label_0x192710: ;
    r2 = DYMsg(arg0, @selector(isEqualToString:), @"redEnvelope");
    if (!(r2 & 1)) goto label_0x19272c;
    goto label_0x192754;

label_0x19272c: ;
    r3 = DYMsg(arg0, @selector(isEqualToString:), @"superLucky");
    if ((r3 & 1)) goto label_0x19274c;
    r4 = DYMsg(arg0, @selector(isEqualToString:), @"lucky");
    if (!(r4 & 1)) goto label_0x19277c;

label_0x19274c: ;

label_0x192754: ;
    r5 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"gift.fill");
    return r5;

label_0x19277c: ;
    r6 = DYMsg(arg0, @selector(isEqualToString:), @"lamp");
    if (!(r6 & 1)) goto label_0x192798;
    goto label_0x192754;

label_0x192798: ;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"fansCheckin");
    if (!(r7 & 1)) goto label_0x1927b4;
    goto label_0x192754;

label_0x1927b4: ;
    r8 = DYMsg(arg0, @selector(isEqualToString:), @"livePoints");
    if (!(r8 & 1)) goto label_0x1927d0;
    goto label_0x192754;

label_0x1927d0: ;
    r9 = DYMsg(arg0, @selector(isEqualToString:), @"listClear");
    if ((r9 & 1)) goto label_0x192754;
    r10 = DYMsg(arg0, @selector(isEqualToString:), @"followClear");
    goto label_0x192754;
    return (DYVal)DYVal();
}

// [0x192808..0x192874]
DYVal hook_or_fn_0x192808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x19283c;
    r2 = DYMsg(arg0, @selector(hasPrefix:), @"dyins.");
    if (!r2) goto label_0x192848;
    goto label_0x192864;

label_0x19283c: ;
    goto label_0x192864;

label_0x192848: ;
    r3 = DYMsg(@"dyins.", @selector(stringByAppendingString:), arg0);
    return r3;

label_0x192864: ;
    return (DYVal)DYVal();
}

// [0x192874..0x192894]
DYVal hook_or_fn_0x192874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1924b0(@"general", arg0, 0, 1);
}

// [0x192894..0x1928a4]
DYVal hook_or_fn_0x192894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1924b0(arg0, arg1, arg2, arg3);
}

// [0x1928a4..0x1928c0]
DYVal hook_or_fn_0x1928a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1924b0(arg0, arg1, 0, 0);
}

// [0x1928c0..0x1928e4]
DYVal hook_or_fn_0x1928c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1924b0(((arg0 == 0) ? DYVal(@"live" ) : DYVal(arg0)), arg1, 0, arg2);
}

// [0x1928e4..0x192924]
DYVal hook_or_fn_0x1928e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;
}

// [0x192924..0x192958]
DYVal hook_or_fn_0x192924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x192808(arg0[0x20], arg1, arg2, arg3);
    r2 = hook_or_fn_0x02e578(r1, 0, arg2, arg3);
    return r1;
}

// [0x192958..0x192a04]
DYVal hook_or_fn_0x192958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return 0;
}

// [0x192a04..0x192b50] // Refs: DKPromptContent
DYVal hook_or_fn_0x192a04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v30;
    if (!arg0[0x40]) goto label_0x192a2c;
    return (arg0[0x40][0x10])(arg0[0x40], v30, arg2, arg3);
    if (!arg0[0x40]) goto label_0x192a78;

label_0x192a2c: ;
    r1 = hook_or_fn_0x192b84();
    r2 = hook_or_fn_0x192bcc(r1);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), r1);
    if (!r3) goto label_0x192a68;
    r4 = DYMsg(r3, @selector(dismiss));

label_0x192a68: ;
    if (!arg0[0x30]) goto label_0x192a80;
    goto label_0x192a90;

label_0x192a78: ;
    return v0;

label_0x192a80: ;
    r5 = hook_or_fn_0x1916ec();
    r6 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r7 = DYMsg(r6, @selector(setTone:), 0);
    r8 = DYMsg(r6, @selector(setProgressMode:), 2);
    r9 = hook_or_fn_0x1926d4(arg0[0x20], 0, 2);
    r10 = DYMsg(r6, @selector(setIcon:), r9);
    r11 = DYMsg(r6, @selector(setTitle:), ((arg0[0x38] == 0) ? DYVal(@"处理中…" ) : DYVal(arg0[0x38])));
    r12 = DYMsg(r5, @selector(windowScene));
    r13 = hook_or_fn_0x192808(arg0[0x20], 0, ((arg0[0x38] == 0) ? DYVal(@"处理中…" ) : DYVal(arg0[0x38])));
    r14 = hook_or_fn_0x02dd28(r6, r12, r13);
    if (!r14) goto label_0x192b34;
    r15 = hook_or_fn_0x192bcc(r12, r12, r13);
    r16 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r14, r1);
    return r1;

label_0x192a90: ;
label_0x192b34: ;
    return (DYVal)DYVal();
}

// [0x192b50..0x192b84]
DYVal hook_or_fn_0x192b50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
}

// [0x192b84..0x192bcc] // Refs: NSString
DYVal hook_or_fn_0x192b84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@::%@");
    return r1;
}

// [0x192bcc..0x192c18]
DYVal hook_or_fn_0x192bcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88d460 != -1) goto label_0x192c00;

label_0x192be8: ;
    return g_data_0x88d440;

label_0x192c00: ;
    r1 = DYCallSDK(dispatch_once, 0x88d460, __global_block_0x192c18);
    goto label_0x192be8;
    return (DYVal)DYVal();
}

// [0x192c18..0x192c4c] // GlobalBlock struct @ 0x73f5b0 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x192c18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d440 = r1;
    return g_data_0x88d440;
}

// [0x192c4c..0x192d68] // Refs: DKPromptContent
DYVal hook_or_fn_0x192c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = hook_or_fn_0x192b84(arg0[0x20], arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x192bcc(r1, arg0[0x28], arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), r1);
    r4 = hook_or_fn_0x192bcc(r2, arg0[0x28], r1, arg3);
    r5 = DYMsg(r4, @selector(removeObjectForKey:), r1);
    if (!arg0[0x40]) goto label_0x192cc0;
    return (arg0[0x40][0x10])(arg0[0x40], arg0[0x28], r1, arg3);
    if (!(arg0[0x40] & 1)) goto label_0x192d54;

label_0x192cc0: ;
    if (!r3) goto label_0x192d28;
    r6 = DYMsg(arg0[0x30], @selector(length));
    if (!r6) goto label_0x192d28;
    r7 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r8 = DYMsg(r7, @selector(setTone:), ((arg0[0x48] == 0) ? 1 : (1 + 1)));
    r9 = DYMsg(r7, @selector(setProgressMode:), 0);
    r10 = hook_or_fn_0x1926d4(arg0[0x20], arg0[0x48], 0);
    r11 = DYMsg(r7, @selector(setIcon:), r10);
    r12 = DYMsg(r7, @selector(setTitle:), arg0[0x30]);
    r13 = DYMsg(r3, @selector(finish:), r7);
    goto label_0x192d58;
    r14 = DYMsg(r3, @selector(dismiss));
    r15 = DYMsg(arg0[0x30], @selector(length));
    if (!r15) goto label_0x192d58;
    r16 = hook_or_fn_0x1924b0(arg0[0x20], arg0[0x48], 0, arg0[0x48]);
    goto label_0x192d58;
    r17 = DYMsg(r3, @selector(dismiss));
    return r1;

label_0x192d28: ;
label_0x192d54: ;
label_0x192d58: ;
    return (DYVal)DYVal();
}

// [0x192d68..0x192d90]
DYVal hook_or_fn_0x192d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
}

// [0x192d90..0x192e34]
DYVal hook_or_fn_0x192d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x192e34..0x192e8c]
DYVal hook_or_fn_0x192e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x192e8c..0x192f04]
DYVal hook_or_fn_0x192e8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    r1 = hook_or_fn_0x192b84(v8, arg1, arg2, arg3);
    r2 = hook_or_fn_0x192bcc(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), r1);
    r4 = hook_or_fn_0x192bcc(r2, arg1, r1, arg3);
    r5 = DYMsg(r4, @selector(removeObjectForKey:), r1);
    r6 = DYMsg(r3, @selector(dismiss));
    return r1;
}

// [0x192f04..0x192f74]
DYVal hook_or_fn_0x192f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;
}

// [0x192f74..0x192fe4] // Refs: DAITheme
DYVal hook_or_fn_0x192f74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v10, v9;
    if (!arg0[0x20]) goto label_0x192f94;
    goto label_0x192fa8;

label_0x192f94: ;
    r1 = hook_or_fn_0x19161c();
    if (!r1) goto label_0x192fdc;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), r1, @"info.circle", ((v9 == 0) ? DYVal(@"提示" ) : DYVal(v9)), ((v10 == 0) ? DYVal(@"" ) : DYVal(v10)), @"知道了", 0, @"", v9);
    return r1;

label_0x192fdc: ;
    return v0;

label_0x192fa8: ;
    return (DYVal)DYVal();
}

// [0x192fe4..0x193090]
DYVal hook_or_fn_0x192fe4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x193090..0x19312c] // Refs: DAITheme
DYVal hook_or_fn_0x193090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1930b0;
    goto label_0x1930c4;

label_0x1930b0: ;
    r1 = hook_or_fn_0x19161c();
    if (!r1) goto label_0x193124;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), r1, ((arg0[0x48] != 0) ? DYVal(@"exclamationmark.triangle.fill" ) : DYVal(@"checkmark.circle")), ((@"checkmark.circle" == 0) ? DYVal(@"确认操作" ) : DYVal(@"checkmark.circle")), ((@"exclamationmark.triangle.fill" == 0) ? DYVal(@"" ) : DYVal(@"exclamationmark.triangle.fill")), ((@"checkmark.circle" == 0) ? DYVal(@"确定" ) : DYVal(@"checkmark.circle")), @"取消", @"确定", @"checkmark.circle");
    return r1;

label_0x193124: ;
    return v0;

label_0x1930c4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SparkPanelBinding

@implementation DY778SparkPanelBinding

// [0x19312c..0x193130]
- (id)account {
    return self->_account;
}

// [0x193130..0x193134]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x193134..0x193138]
- (id)conversation {
    return self->_conversation;
}

// [0x193138..0x19313c]
- (void)setConversation:(id)conversation {
    self->_conversation = conversation;
    return;
}

// [0x19313c..0x193150]
- (id)nativeConversation {
    return self->_nativeConversation;
}

// [0x193150..0x193154]
- (void)setNativeConversation:(id)nativeConversation {
    self->_nativeConversation = nativeConversation;
    return;
}

// [0x193154..0x193168]
- (id)model {
    return self->_model;
}

// [0x193168..0x19316c]
- (void)setModel:(id)model {
    self->_model = model;
    return;
}

// [0x19316c..0x193180]
- (id)viewModel {
    return self->_viewModel;
}

// [0x193180..0x193184]
- (void)setViewModel:(id)viewModel {
    self->_viewModel = viewModel;
    return;
}

// [0x193184..0x193198]
- (id)context {
    return self->_context;
}

// [0x193198..0x19319c]
- (void)setContext:(id)context {
    self->_context = context;
    return;
}

// [0x19319c..0x1931a0]
- (id)schema {
    return self->_schema;
}

// [0x1931a0..0x1931a4]
- (void)setSchema:(id)schema {
    self->_schema = schema;
    return;
}

// [0x1931a4..0x1931a8]
- (id)channel {
    return self->_channel;
}

// [0x1931a8..0x1931ac]
- (void)setChannel:(id)channel {
    self->_channel = channel;
    return;
}

// [0x1931ac..0x1931b0]
- (id)bundle {
    return self->_bundle;
}

// [0x1931b0..0x1931b4]
- (void)setBundle:(id)bundle {
    self->_bundle = bundle;
    return;
}


@end
