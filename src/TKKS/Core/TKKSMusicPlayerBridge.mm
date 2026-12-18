// ============================================================================
//  TKKSMusicPlayerBridge.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSMusicPlayerBridge : NSObject
//  Layout    : Binary Class @ 0x882348 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 18 methods, 47 helper/hook funcs
//  Class Refs: NSDictionary, NSNotificationCenter, NSNumber, NSString
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x15e948..0x15e9b4]
DYVal hook_or_fn_0x15e948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectDailySkylightItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15e9a8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectDailySkylightItem:), arg1);

label_0x15e9a8: ;
    return arg1;
}

// [0x15e9b4..0x15ea1c]
DYVal hook_or_fn_0x15e9b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidRequestRefresh), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15ea14;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidRequestRefresh));
    return *(arg0 + 0x20);

label_0x15ea14: ;
    return v0;
}

// [0x15ea1c..0x15ea40]
DYVal hook_or_fn_0x15ea1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(updateHeaderLayoutAnimated:), 1);
    return *(arg0 + 0x20);
}

// [0x15ea40..0x15eaa8]
DYVal hook_or_fn_0x15ea40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditTitleSubtitle), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15ea98;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditTitleSubtitle));
    goto label_0x15ea9c;

label_0x15ea98: ;
    r5 = DYMsg(v0, @selector(tapOpenSettings));

label_0x15ea9c: ;
    return *(arg0 + 0x20);
}

// [0x15eaa8..0x15eb10]
DYVal hook_or_fn_0x15eaa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditQuote), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15eb00;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditQuote));
    goto label_0x15eb04;

label_0x15eb00: ;
    r5 = DYMsg(v0, @selector(tapOpenSettings));

label_0x15eb04: ;
    return *(arg0 + 0x20);
}

// [0x15eb10..0x15eb84]
DYVal hook_or_fn_0x15eb10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15eb7c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), @"pieces_add");
    return *(arg0 + 0x20);

label_0x15eb7c: ;
    return v0;
}

// [0x15eb84..0x15ebf4]
DYVal hook_or_fn_0x15eb84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectSkylightAvatar:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15ebe8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectSkylightAvatar:), arg1);

label_0x15ebe8: ;
    return arg1;
}

// [0x15ebf4..0x15ecd4] // Refs: NSString
DYVal hook_or_fn_0x15ebf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!arg1) goto label_0x15ec58;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectSkylightAvatar:), arg2, v30);
    if (!(r2 & 1)) goto label_0x15ec58;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectSkylightAvatar:), arg1);
    goto label_0x15ecc0;
    r5 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(delegate));
    r6 = DYCallSDK(objc_opt_respondsToSelector, r5, @selector(overlayDidTapPickNamedImage:), arg1, v30);
    if (!(r6 & 1)) goto label_0x15ecc8;
    r7 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(delegate));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"bubble_%ld");
    r9 = DYMsg(r7, @selector(overlayDidTapPickNamedImage:), r8);

label_0x15ecc8: ;
    return arg1;

label_0x15ec58: ;
label_0x15ecc0: ;
    return (DYVal)DYVal();
}

// [0x15ecd4..0x15ed6c] // Refs: NSString
DYVal hook_or_fn_0x15ecd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), v30, arg3);
    if (!(r2 & 1)) goto label_0x15ed64;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"bubble_%ld");
    r5 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), r4);
    return *(arg0 + 0x20);

label_0x15ed64: ;
    return v0;
}

// [0x15ed6c..0x15edf8]
DYVal hook_or_fn_0x15ed6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15edf0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), ((arg1 != 0) ? DYVal(@"couple_left" ) : DYVal(@"couple_right")));
    return *(arg0 + 0x20);

label_0x15edf0: ;
    return v0;
}

// [0x15edf8..0x15eea4]
DYVal hook_or_fn_0x15edf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCoupleName:), arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    if (!(r2 & 1)) goto label_0x15ee58;
    r4 = DYMsg(r3, @selector(overlayDidTapEditCoupleName:), arg1);
    goto label_0x15ee8c;

label_0x15ee58: ;
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(overlayDidTapEditCoupleInfo));
    if (!(r5 & 1)) goto label_0x15ee9c;
    r6 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r7 = DYMsg(r6, @selector(overlayDidTapEditCoupleInfo));
    return *(arg0 + 0x20);

label_0x15ee9c: ;
    return v0;

label_0x15ee8c: ;
    return (DYVal)DYVal();
}

// [0x15eea4..0x15ef08]
DYVal hook_or_fn_0x15eea4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCoupleInfo), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15ef00;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCoupleInfo));
    return *(arg0 + 0x20);

label_0x15ef00: ;
    return v0;
}

// [0x15ef08..0x15ef78]
DYVal hook_or_fn_0x15ef08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidRequestBoardCardEditor:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15ef70;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidRequestBoardCardEditor:), arg1);
    return *(arg0 + 0x20);

label_0x15ef70: ;
    return v0;
}

// [0x15ef78..0x15efdc]
DYVal hook_or_fn_0x15ef78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCountdown), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15efd4;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCountdown));
    return *(arg0 + 0x20);

label_0x15efd4: ;
    return v0;
}

// [0x15efdc..0x15f044]
DYVal hook_or_fn_0x15efdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f038;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectChatItem:), arg1);

label_0x15f038: ;
    return arg1;
}

// [0x15f044..0x15f0a8]
DYVal hook_or_fn_0x15f044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCoupleInfo), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f0a0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCoupleInfo));
    return *(arg0 + 0x20);

label_0x15f0a0: ;
    return v0;
}

// [0x15f0a8..0x15f11c]
DYVal hook_or_fn_0x15f0a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f114;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), @"pieces_add:bento");
    return *(arg0 + 0x20);

label_0x15f114: ;
    return v0;
}

// [0x15f11c..0x15f13c]
DYVal hook_or_fn_0x15f11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tapOpenSettings));
    return *(arg0 + 0x20);
}

// [0x15f13c..0x15f1a4]
DYVal hook_or_fn_0x15f13c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f198;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectChatItem:), arg1);

label_0x15f198: ;
    return arg1;
}

// [0x15f1a4..0x15f208]
DYVal hook_or_fn_0x15f1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCoupleInfo), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f200;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCoupleInfo));
    return *(arg0 + 0x20);

label_0x15f200: ;
    return v0;
}

// [0x15f208..0x15f228]
DYVal hook_or_fn_0x15f208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tapOpenSettings));
    return *(arg0 + 0x20);
}

// [0x15f228..0x15f290]
DYVal hook_or_fn_0x15f228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f284;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectChatItem:), arg1);

label_0x15f284: ;
    return arg1;
}

// [0x15f290..0x15f304]
DYVal hook_or_fn_0x15f290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f2fc;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), @"pieces_add:postcard");
    return *(arg0 + 0x20);

label_0x15f2fc: ;
    return v0;
}

// [0x15f304..0x15f324]
DYVal hook_or_fn_0x15f304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tapOpenSettings));
    return *(arg0 + 0x20);
}

// [0x15f324..0x15f38c]
DYVal hook_or_fn_0x15f324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f380;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectChatItem:), arg1);

label_0x15f380: ;
    return arg1;
}

// [0x15f38c..0x15f3f0]
DYVal hook_or_fn_0x15f38c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCountdown), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f3e8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCountdown));
    return *(arg0 + 0x20);

label_0x15f3e8: ;
    return v0;
}

// [0x15f3f0..0x15f464]
DYVal hook_or_fn_0x15f3f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f45c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), @"pieces_add:calendar");
    return *(arg0 + 0x20);

label_0x15f45c: ;
    return v0;
}

// [0x15f464..0x15f484]
DYVal hook_or_fn_0x15f464(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tapOpenSettings));
    return *(arg0 + 0x20);
}

// [0x15f484..0x15f4d8]
DYVal hook_or_fn_0x15f484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(musicPlayerCardView));
    r2 = DYMsg(r1, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x15f4c0;
    return *(arg0 + 0x20);
    r3 = DYMsg(*(arg0 + 0x20), @selector(updateHeaderLayoutAnimated:), 1);
    return *(arg0 + 0x20);

label_0x15f4c0: ;
    return (DYVal)DYVal();
}

// [0x15f4d8..0x15f578]
DYVal hook_or_fn_0x15f4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(unifiedCardStackView));
    r2 = DYMsg(r1, @selector(isHidden));
    if ((r2 & 1)) goto label_0x15f570;
    r3 = DYMsg(*(arg0 + 0x20), @selector(updateHeaderLayoutAnimated:), 1);
    r4 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r5 = DYCallSDK(objc_opt_respondsToSelector, r4, @selector(overlayDidUpdateDailyCardVisibility), 1, arg3);
    if (!(r5 & 1)) goto label_0x15f570;
    r6 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r7 = DYMsg(r6, @selector(overlayDidUpdateDailyCardVisibility));
    return *(arg0 + 0x20);

label_0x15f570: ;
    return v0;
}

// [0x15f578..0x15f5e0]
DYVal hook_or_fn_0x15f578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f5d4;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectChatItem:), arg1);

label_0x15f5d4: ;
    return arg1;
}

// [0x15f5e0..0x15f678]
DYVal hook_or_fn_0x15f5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30, v4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(overlayDidLongPressChatItem:anchor:point:), 0, v30);
    if (!(r4 & 1)) goto label_0x15f668;
    r5 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r6 = DYMsg(r5, @selector(overlayDidLongPressChatItem:anchor:point:), arg1, arg2, v4);
    return arg1;

label_0x15f668: ;
    return (DYVal)DYVal();
}

// [0x15f678..0x15f6e8]
DYVal hook_or_fn_0x15f678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectSkylightAvatar:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f6dc;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectSkylightAvatar:), arg1);

label_0x15f6dc: ;
    return arg1;
}

// [0x15f6e8..0x15f754]
DYVal hook_or_fn_0x15f6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectDailySkylightItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f748;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectDailySkylightItem:), arg1);

label_0x15f748: ;
    return arg1;
}

// [0x15f754..0x15f7bc]
DYVal hook_or_fn_0x15f754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidRequestRefresh), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f7b4;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidRequestRefresh));
    return *(arg0 + 0x20);

label_0x15f7b4: ;
    return v0;
}

// [0x15f7bc..0x15f7dc]
DYVal hook_or_fn_0x15f7bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tapOpenSettings));
    return *(arg0 + 0x20);
}

// [0x15f7dc..0x15f84c]
DYVal hook_or_fn_0x15f7dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPickNamedImage:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f840;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPickNamedImage:), arg1);

label_0x15f840: ;
    return arg1;
}

// [0x15f84c..0x15f8b4]
DYVal hook_or_fn_0x15f84c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditTitleSubtitle), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f8ac;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditTitleSubtitle));
    return *(arg0 + 0x20);

label_0x15f8ac: ;
    return v0;
}

// [0x15f8b4..0x15f91c]
DYVal hook_or_fn_0x15f8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditQuote), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f914;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditQuote));
    return *(arg0 + 0x20);

label_0x15f914: ;
    return v0;
}

// [0x15f91c..0x15f990]
DYVal hook_or_fn_0x15f91c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCoupleName:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f988;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCoupleName:), arg1);
    return *(arg0 + 0x20);

label_0x15f988: ;
    return v0;
}

// [0x15f990..0x15f9f4]
DYVal hook_or_fn_0x15f990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCoupleInfo), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15f9ec;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCoupleInfo));
    return *(arg0 + 0x20);

label_0x15f9ec: ;
    return v0;
}

// [0x15f9f4..0x15fa58]
DYVal hook_or_fn_0x15f9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapEditCountdown), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15fa50;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapEditCountdown));
    return *(arg0 + 0x20);

label_0x15fa50: ;
    return v0;
}

// [0x15fa58..0x15fac8]
DYVal hook_or_fn_0x15fa58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidRequestBoardCardEditor:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15fac0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidRequestBoardCardEditor:), arg1);
    return *(arg0 + 0x20);

label_0x15fac0: ;
    return v0;
}

// [0x15fac8..0x15fb30]
DYVal hook_or_fn_0x15fac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidSelectChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15fb24;
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidSelectChatItem:), arg1);

label_0x15fb24: ;
    return arg1;
}

// [0x15fb30..0x15fbc8]
DYVal hook_or_fn_0x15fb30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30, v4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(overlayDidLongPressChatItem:anchor:point:), 0, v30);
    if (!(r4 & 1)) goto label_0x15fbb8;
    r5 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r6 = DYMsg(r5, @selector(overlayDidLongPressChatItem:anchor:point:), arg1, arg2, v4);
    return arg1;

label_0x15fbb8: ;
    return (DYVal)DYVal();
}

// [0x15fbc8..0x15fbec]
DYVal hook_or_fn_0x15fbc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(updateHeaderLayoutAnimated:), 1);
    return *(arg0 + 0x20);
}

// [0x15fbec..0x15fc4c]
DYVal hook_or_fn_0x15fbec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(store));
    r2 = DYMsg(r1, @selector(setActiveFilter:), arg1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSMusicPlayerBridge

@implementation TKKSMusicPlayerBridge

// [0x15fc4c..0x15fcb4]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMusicPlayerBridge")), @selector(init));
    if (!r1) goto label_0x15fca8;
    *(r1 + 0x10) = @"还没有歌曲";
    *(r1 + 0x18) = @"";
    *(r1 + 0x20) = @"";
    *(r1 + 0x28) = @"";

label_0x15fca8: ;
    return r1;
}

// [0x15fcb4..0x15fe90]
- (void)updateStateFromDictionary:(id)updateStateFromDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, updateStateFromDictionary, r1, updateStateFromDictionary);
    if (!(r2 & 1)) goto label_0x15fe84;
    r3 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"playing");
    r4 = DYMsg(r3, @selector(boolValue));
    r5 = DYMsg(self, @selector(setPlaying:), r4);
    r6 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"title");
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"title");
    if (!(r8 & 1)) goto label_0x15fd58;
    r9 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"title");
    r10 = DYMsg(self, @selector(setTrackTitle:), r9);

label_0x15fd58: ;
    r11 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"artist");
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"artist");
    if (!(r13 & 1)) goto label_0x15fda4;
    r14 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"artist");
    r15 = DYMsg(self, @selector(setTrackArtist:), r14);

label_0x15fda4: ;
    r16 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"cover");
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"cover");
    if (!(r18 & 1)) goto label_0x15fdf0;
    r19 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"cover");
    r20 = DYMsg(self, @selector(setCoverURL:), r19);

label_0x15fdf0: ;
    r21 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"lyric");
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, @"lyric");
    if (!(r23 & 1)) goto label_0x15fe3c;
    r24 = DYMsg(updateStateFromDictionary, @selector(objectForKeyedSubscript:), @"lyric");
    r25 = DYMsg(self, @selector(setCurrentLyric:), r24);

label_0x15fe3c: ;
    r26 = DYMsg(self, @selector(playing));
    r27 = DYMsg(self, @selector(setLevel:), v2);
    r28 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r29 = DYMsg(r28, @selector(postNotificationName:object:), @"TKKSMusicPlayerStateDidChangeNotification", self);

label_0x15fe84: ;
    return;
}

// [0x15fe90..0x160078]
- (id)cardStateDictionary {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x50, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(playing));
    r2 = DYMsg(self, @selector(playing));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r4 = DYMsg(self, @selector(trackTitle));
    r5 = DYMsg(self, @selector(trackArtist));
    r6 = DYMsg(self, @selector(coverURL));
    r7 = DYMsg(self, @selector(currentLyric));
    r8 = DYMsg(self, @selector(playing));
    if (!r8) goto label_0x160000;
    r9 = DYCallSDK(arc4random_uniform, 55, v30, r2);

label_0x160000: ;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x8, 9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x160074;
    return r11;

label_0x160074: ;
    return (id)DYVal();
}

// [0x160078..0x1600c0]
- (void)dispatchCommand:(id)dispatchCommand {
    DYVal r1, r2, r3;
    r1 = DYMsg(dispatchCommand, @selector(length));
    if (!r1) goto label_0x1600b4;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:), @"TKKSMusicPlayerCommandNotification", dispatchCommand);

label_0x1600b4: ;
    return;
}

// [0x1600c0..0x1600c4]
- (BOOL)playing {
    return self->_playing;
}

// [0x1600c4..0x1600c8]
- (void)setPlaying:(BOOL)playing {
    self->_playing = playing;
    return;
}

// [0x1600c8..0x1600cc]
- (id)trackTitle {
    return self->_trackTitle;
}

// [0x1600cc..0x1600d0]
- (void)setTrackTitle:(id)trackTitle {
    self->_trackTitle = trackTitle;
    return;
}

// [0x1600d0..0x1600d4]
- (id)trackArtist {
    return self->_trackArtist;
}

// [0x1600d4..0x1600d8]
- (void)setTrackArtist:(id)trackArtist {
    self->_trackArtist = trackArtist;
    return;
}

// [0x1600d8..0x1600dc]
- (id)coverURL {
    return self->_coverURL;
}

// [0x1600dc..0x1600e0]
- (void)setCoverURL:(id)coverURL {
    self->_coverURL = coverURL;
    return;
}

// [0x1600e0..0x1600e4]
- (id)currentLyric {
    return self->_currentLyric;
}

// [0x1600e4..0x1600e8]
- (void)setCurrentLyric:(id)currentLyric {
    self->_currentLyric = currentLyric;
    return;
}

// [0x1600e8..0x1600ec]
- (double)level {
    return self->_level;
}

// [0x1600ec..0x1600f0]
- (void)setLevel:(double)level {
    self->_level = level;
    return;
}


// [0x160114..0x160160]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d340 != -1) goto label_0x160148;

label_0x160130: ;
    return g_data_0x88d338;

label_0x160148: ;
    r1 = DYCallSDK(dispatch_once, 0x88d340, __global_block_0x160160);
    goto label_0x160130;
    return (id)DYVal();
}

@end
