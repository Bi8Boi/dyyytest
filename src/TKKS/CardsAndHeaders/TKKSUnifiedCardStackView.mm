// ============================================================================
//  TKKSUnifiedCardStackView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSUnifiedCardStackView : UIView
//  Layout    : Binary Class @ 0x8828c0 | Instance Size: 168 bytes
//  Members   : 20 ivars, 20 properties, 55 methods, 38 helper/hook funcs
//  Class Refs: NSMutableDictionary, NSMutableSet, NSNotificationCenter, NSOperationQueue, NSString, TKKSBentoPolaroidHeaderView, TKKSBubbleWallView, TKKSCalendarDiaryHeaderView (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x17940c..0x1794dc]
DYVal hook_or_fn_0x17940c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!*(arg0 + 0x20)) goto label_0x1794d0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(visibleOnScreen));
    if (!r1) goto label_0x1794d0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(currentRailPrefsSignature));
    r3 = DYMsg(*(arg0 + 0x20), @selector(lastPrefsSignature));
    r4 = DYMsg(r2, @selector(isEqualToString:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    if ((r4 & 1)) goto label_0x1794cc;
    r5 = DYMsg(*(arg0 + 0x20), @selector(setLastPrefsSignature:), r2);
    r6 = DYMsg(*(arg0 + 0x20), @selector(applyConfiguredPositionAnimated:), 1);
    r7 = DYMsg(*(arg0 + 0x20), @selector(rebuild));
    r8 = DYMsg(*(arg0 + 0x20), @selector(floatingView));
    r9 = DYMsg(r8, @selector(reloadRail));
    r10 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    if (!r10) goto label_0x1794cc;
    r11 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    return (r11[0x10])(r11, arg1, 1, arg3);

label_0x1794d0: ;
    return *(arg0 + 0x20);

label_0x1794cc: ;
    return (DYVal)DYVal();
}

// [0x1794dc..0x1794e0]
DYVal hook_or_fn_0x1794dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x17baf8..0x17bb58]
DYVal hook_or_fn_0x17baf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectDailySkylightItem));
    if (!r1) goto label_0x17bb4c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectDailySkylightItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17bb4c: ;
    return arg1;
}

// [0x17bb58..0x17bbb8]
DYVal hook_or_fn_0x17bb58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onRequestRefresh));
    if (!r1) goto label_0x17bbb0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onRequestRefresh));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17bbb0: ;
    return v0;
}

// [0x17bbb8..0x17bc24]
DYVal hook_or_fn_0x17bbb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    r2 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    if (!r2) goto label_0x17bc1c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17bc1c: ;
    return v0;
}

// [0x17bc24..0x17bc98]
DYVal hook_or_fn_0x17bc24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x17bc7c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapEditTitleSubtitle));
    if (!r1) goto label_0x17bc90;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onTapEditTitleSubtitle));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    goto label_0x17bc84;
    r3 = DYMsg(*(arg0 + 0x28), @selector(presentInstancePiecesEditor:), r2[0x20]);

label_0x17bc84: ;
    return *(arg0 + 0x28);

label_0x17bc90: ;
    return v0;

label_0x17bc7c: ;
    return (DYVal)DYVal();
}

// [0x17bc98..0x17bd0c]
DYVal hook_or_fn_0x17bc98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x17bcf0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapEditQuote));
    if (!r1) goto label_0x17bd04;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onTapEditQuote));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    goto label_0x17bcf8;
    r3 = DYMsg(*(arg0 + 0x28), @selector(presentInstancePiecesEditor:), r2[0x20]);

label_0x17bcf8: ;
    return *(arg0 + 0x28);

label_0x17bd04: ;
    return v0;

label_0x17bcf0: ;
    return (DYVal)DYVal();
}

// [0x17bd0c..0x17bddc] // Refs: NSString
DYVal hook_or_fn_0x17bd0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    if (arg0[0x30] != 1) goto label_0x17bd78;
    if (!r1) goto label_0x17bdd4;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    r3 = (r2[0x10])(r2, @"pieces_add", arg2, arg3);
    goto label_0x17bdc4;

label_0x17bd78: ;
    if (!*(arg0 + 0x28)) goto label_0x17bdd4;
    r4 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_pieces_0");
    r6 = (r4[0x10])(r4, r5, @"%@_pieces_0");
    return *(arg0 + 0x28);

label_0x17bdd4: ;
    return v0;

label_0x17bdc4: ;
    return (DYVal)DYVal();
}

// [0x17bddc..0x17becc] // Refs: NSString
DYVal hook_or_fn_0x17bddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v30;
    if (!arg1) goto label_0x17be3c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onSelectSkylightAvatar));
    if (!r1) goto label_0x17be3c;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onSelectSkylightAvatar));
    return (r2[0x10])(r2, arg1, arg2, v30);
    goto label_0x17beb8;
    r3 = DYMsg(*(r2 + 0x28), @selector(onTapPickNamedImage));
    if (!r3) goto label_0x17bec0;
    if (!(r2[0x30] & 1)) goto label_0x17be7c;
    goto label_0x17be8c;

label_0x17be7c: ;

label_0x17be8c: ;
    r4 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r5 = DYMsg(*(r2 + 0x28), @selector(onTapPickNamedImage));
    return (r5[0x10])(r5, r4);

label_0x17bec0: ;
    return arg1;

label_0x17be3c: ;
label_0x17beb8: ;
    return (DYVal)DYVal();
}

// [0x17becc..0x17bf78] // Refs: NSString
DYVal hook_or_fn_0x17becc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    if (!r1) goto label_0x17bf24;
    if (!(arg0[0x30] & 1)) goto label_0x17bf2c;
    goto label_0x17bf3c;

label_0x17bf24: ;
    return v0;

label_0x17bf2c: ;

label_0x17bf3c: ;
    r2 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r3 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    return (r3[0x10])(r3, r2);
    return r2;
}

// [0x17bf78..0x17c050] // Refs: NSString
DYVal hook_or_fn_0x17bf78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    if (!r1) goto label_0x17bfd8;
    if (arg0[0x30] != 1) goto label_0x17bfe0;
    goto label_0x17c020;

label_0x17bfd8: ;
    return v0;

label_0x17bfe0: ;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_couple_%@");
    r3 = DYMsg(*(arg0 + 0x28), @selector(onTapPickNamedImage));
    return (r3[0x10])(r3, r2, @"%@_couple_%@");
    return r2;

label_0x17c020: ;
    return (DYVal)DYVal();
}

// [0x17c050..0x17c0dc]
DYVal hook_or_fn_0x17c050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x17c0c0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapEditCoupleName));
    if (!r1) goto label_0x17c0d4;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onTapEditCoupleName));
    r3 = (r2[0x10])(r2, arg1, arg2, arg3);
    goto label_0x17c0c8;
    r4 = DYMsg(*(arg0 + 0x28), @selector(presentInstanceCoupleEditor:), r2[0x20]);

label_0x17c0c8: ;
    return *(arg0 + 0x28);

label_0x17c0d4: ;
    return v0;

label_0x17c0c0: ;
    return (DYVal)DYVal();
}

// [0x17c0dc..0x17c150]
DYVal hook_or_fn_0x17c0dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x17c134;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapEditCoupleInfo));
    if (!r1) goto label_0x17c148;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onTapEditCoupleInfo));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    goto label_0x17c13c;
    r3 = DYMsg(*(arg0 + 0x28), @selector(presentInstanceCoupleEditor:), r2[0x20]);

label_0x17c13c: ;
    return *(arg0 + 0x28);

label_0x17c148: ;
    return v0;

label_0x17c134: ;
    return (DYVal)DYVal();
}

// [0x17c150..0x17c1d4]
DYVal hook_or_fn_0x17c150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x17c1b8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onRequestBoardCardEditor));
    if (!r1) goto label_0x17c1cc;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onRequestBoardCardEditor));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    goto label_0x17c1c0;
    r3 = DYMsg(*(arg0 + 0x28), @selector(presentInstanceCoupleEditor:), r2[0x20]);

label_0x17c1c0: ;
    return *(arg0 + 0x28);

label_0x17c1cc: ;
    return v0;

label_0x17c1b8: ;
    return (DYVal)DYVal();
}

// [0x17c1d4..0x17c248]
DYVal hook_or_fn_0x17c1d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x17c22c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onTapEditCountdown));
    if (!r1) goto label_0x17c240;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onTapEditCountdown));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    goto label_0x17c234;
    r3 = DYMsg(*(arg0 + 0x28), @selector(presentInstanceCountdownEditor:), r2[0x20]);

label_0x17c234: ;
    return *(arg0 + 0x28);

label_0x17c240: ;
    return v0;

label_0x17c22c: ;
    return (DYVal)DYVal();
}

// [0x17c248..0x17c2b4]
DYVal hook_or_fn_0x17c248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    r2 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    if (!r2) goto label_0x17c2ac;
    r3 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c2ac: ;
    return v0;
}

// [0x17c2b4..0x17c314]
DYVal hook_or_fn_0x17c2b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectSkylightAvatar));
    if (!r1) goto label_0x17c308;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectSkylightAvatar));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17c308: ;
    return arg1;
}

// [0x17c314..0x17c374]
DYVal hook_or_fn_0x17c314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17c368;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17c368: ;
    return arg1;
}

// [0x17c374..0x17c3d4]
DYVal hook_or_fn_0x17c374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapEditCoupleInfo));
    if (!r1) goto label_0x17c3cc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapEditCoupleInfo));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c3cc: ;
    return v0;
}

// [0x17c3d4..0x17c440]
DYVal hook_or_fn_0x17c3d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapPickNamedImage));
    if (!r1) goto label_0x17c438;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapPickNamedImage));
    r3 = (r2[0x10])(r2, @"pieces_add:bento", arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c438: ;
    return v0;
}

// [0x17c440..0x17c4a0]
DYVal hook_or_fn_0x17c440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    if (!r1) goto label_0x17c498;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c498: ;
    return v0;
}

// [0x17c4a0..0x17c500]
DYVal hook_or_fn_0x17c4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17c4f4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17c4f4: ;
    return arg1;
}

// [0x17c500..0x17c560]
DYVal hook_or_fn_0x17c500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapEditCoupleInfo));
    if (!r1) goto label_0x17c558;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapEditCoupleInfo));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c558: ;
    return v0;
}

// [0x17c560..0x17c5c0]
DYVal hook_or_fn_0x17c560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    if (!r1) goto label_0x17c5b8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c5b8: ;
    return v0;
}

// [0x17c5c0..0x17c620]
DYVal hook_or_fn_0x17c5c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17c614;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17c614: ;
    return arg1;
}

// [0x17c620..0x17c68c]
DYVal hook_or_fn_0x17c620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapPickNamedImage));
    if (!r1) goto label_0x17c684;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapPickNamedImage));
    r3 = (r2[0x10])(r2, @"pieces_add:postcard", arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c684: ;
    return v0;
}

// [0x17c68c..0x17c6ec]
DYVal hook_or_fn_0x17c68c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    if (!r1) goto label_0x17c6e4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c6e4: ;
    return v0;
}

// [0x17c6ec..0x17c74c]
DYVal hook_or_fn_0x17c6ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17c740;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17c740: ;
    return arg1;
}

// [0x17c74c..0x17c7ac]
DYVal hook_or_fn_0x17c74c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapEditCountdown));
    if (!r1) goto label_0x17c7a4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapEditCountdown));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c7a4: ;
    return v0;
}

// [0x17c7ac..0x17c818]
DYVal hook_or_fn_0x17c7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapPickNamedImage));
    if (!r1) goto label_0x17c810;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapPickNamedImage));
    r3 = (r2[0x10])(r2, @"pieces_add:calendar", arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c810: ;
    return v0;
}

// [0x17c818..0x17c878]
DYVal hook_or_fn_0x17c818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    if (!r1) goto label_0x17c870;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onOpenSettings));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17c870: ;
    return v0;
}

// [0x17c878..0x17c8d8]
DYVal hook_or_fn_0x17c878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17c8cc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17c8cc: ;
    return arg1;
}

// [0x17c8d8..0x17c948]
DYVal hook_or_fn_0x17c8d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    if (!r1) goto label_0x17c938;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    return (r2[0x10])(r2, arg1, arg2, v30);
    return arg1;

label_0x17c938: ;
    return (DYVal)DYVal();
}

// [0x17c948..0x17c9e0]
DYVal hook_or_fn_0x17c948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(hasExpandedGroup));
    if (!r1) goto label_0x17c984;
    r2 = DYMsg(*(arg0 + 0x28), @selector(collapseOtherGroupCardsExcept:), *(arg0 + 0x20));
    r3 = DYMsg(*(arg0 + 0x28), @selector(setNeedsLayout));
    r4 = DYMsg(*(arg0 + 0x28), @selector(onPreferredHeightChanged));
    if (!r4) goto label_0x17c9d8;
    r5 = DYMsg(*(arg0 + 0x28), @selector(onPreferredHeightChanged));
    return (r5[0x10])(r5, arg1, *(arg0 + 0x20), arg3);
    return *(arg0 + 0x28);

label_0x17c9d8: ;
    return v0;

label_0x17c984: ;
    return (DYVal)DYVal();
}

// [0x17c9e0..0x17ca40]
DYVal hook_or_fn_0x17c9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17ca34;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17ca34: ;
    return arg1;
}

// [0x17ca40..0x17cab0]
DYVal hook_or_fn_0x17ca40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    if (!r1) goto label_0x17caa0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    return (r2[0x10])(r2, arg1, arg2, v30);
    return arg1;

label_0x17caa0: ;
    return (DYVal)DYVal();
}

// [0x17cab0..0x17cb48]
DYVal hook_or_fn_0x17cab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isExpanded));
    if (!r1) goto label_0x17caec;
    r2 = DYMsg(*(arg0 + 0x28), @selector(collapseOtherGroupCardsExcept:), *(arg0 + 0x20));
    r3 = DYMsg(*(arg0 + 0x28), @selector(setNeedsLayout));
    r4 = DYMsg(*(arg0 + 0x28), @selector(onPreferredHeightChanged));
    if (!r4) goto label_0x17cb40;
    r5 = DYMsg(*(arg0 + 0x28), @selector(onPreferredHeightChanged));
    return (r5[0x10])(r5, arg1, *(arg0 + 0x20), arg3);
    return *(arg0 + 0x28);

label_0x17cb40: ;
    return v0;

label_0x17caec: ;
    return (DYVal)DYVal();
}

// [0x17cb48..0x17cba8]
DYVal hook_or_fn_0x17cb48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17cb9c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17cb9c: ;
    return arg1;
}

#pragma mark - @implementation TKKSUnifiedCardStackView

@implementation TKKSUnifiedCardStackView

// [0x1794e0..0x17960c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUnifiedCardStackView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1795e8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    ((TKKSUnifiedCardStackView *)(id)DYVal(r1))->_slotsByInstanceId = r4;
    ((TKKSUnifiedCardStackView *)(id)DYVal(r1))->_orderedInstances = NSArray0__struct;
    *&local_0x28 = /* weak */ r1;
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r7 = DYMsg(r5, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSUnifiedCardsDidChangeNotification", 0, r6, &local_0x0);
    ((TKKSUnifiedCardStackView *)(id)DYVal(r1))->_storeObserver = r7;
    r8 = DYMsg(r1, @selector(rebuildInstances));

label_0x1795e8: ;
    return r1;
    goto label_0x1795f8;
    goto label_0x179604;
    r9 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x1795f8: ;
label_0x179604: ;
    return (id)DYVal();
}

// [0x17960c..0x179674]
- (void)dealloc {
    DYVal r1, r2, r3;
    if (!self->_storeObserver) goto label_0x179654;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self->_storeObserver);

label_0x179654: ;
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUnifiedCardStackView")), @selector(dealloc));
    return;
}

// [0x179674..0x1797d0]
- (void)presentInstanceCountdownEditor:(id)presentInstanceCountdownEditor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x58;
    r1 = hook_or_fn_0x17ce10(presentInstanceCountdownEditor, presentInstanceCountdownEditor);
    if (!r1) goto label_0x1797c0;
    r2 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(nativeConfigForInstanceId:), presentInstanceCountdownEditor);
    r4 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"编辑此倒计时卡", @"仅修改当前这张独立倒计时实例", 1);
    r5 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x58);
    r6 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x30);
    r7 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r8 = DYMsg(r4, @selector(addAction:), r7);
    r9 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r10 = DYMsg(r4, @selector(addAction:), r9);
    r11 = DYMsg(r1, @selector(presentViewController:animated:completion:), r4, 1, 0);
    return;

label_0x1797c0: ;
    return;
}

// [0x1797d0..0x179978]
- (void)presentInstanceCoupleEditor:(id)presentInstanceCoupleEditor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x58, local_0x80;
    DYVal v29;
    r1 = hook_or_fn_0x17ce10(presentInstanceCoupleEditor, presentInstanceCoupleEditor);
    if (!r1) goto label_0x179968;
    r2 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(nativeConfigForInstanceId:), presentInstanceCoupleEditor);
    r4 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"编辑此纪念日卡", @"仅修改当前这张独立实例（样式编号 0~5）", 1);
    r5 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), (v29 - 0x78));
    r6 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x80);
    r7 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x58);
    r8 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x30);
    r9 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r10 = DYMsg(r4, @selector(addAction:), r9);
    r11 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r12 = DYMsg(r4, @selector(addAction:), r11);
    r13 = DYMsg(r1, @selector(presentViewController:animated:completion:), r4, 1, 0);
    return;

label_0x179968: ;
    return;
}

// [0x179978..0x179b20]
- (void)presentInstancePiecesEditor:(id)presentInstancePiecesEditor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x58, local_0x80;
    DYVal v29;
    r1 = hook_or_fn_0x17ce10(presentInstancePiecesEditor, presentInstancePiecesEditor);
    if (!r1) goto label_0x179b10;
    r2 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(nativeConfigForInstanceId:), presentInstancePiecesEditor);
    r4 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"编辑此 Pieces 画报卡", @"仅修改当前这张独立实例", 1);
    r5 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), (v29 - 0x78));
    r6 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x80);
    r7 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x58);
    r8 = DYMsg(r4, @selector(addTextFieldWithConfigurationHandler:), &local_0x30);
    r9 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r10 = DYMsg(r4, @selector(addAction:), r9);
    r11 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r12 = DYMsg(r4, @selector(addAction:), r11);
    r13 = DYMsg(r1, @selector(presentViewController:animated:completion:), r4, 1, 0);
    return;

label_0x179b10: ;
    return;
}

// [0x179b20..0x17a908]
- (id)createSlotViewForInstance:(id)createSlotViewForInstance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95;
    DYVal local_0x0, local_0x118, local_0x148, local_0x170, local_0x198, local_0x1c8, local_0x1d0, local_0x1f8, local_0x220, local_0x248, local_0x270, local_0x28;
    DYVal local_0x298, local_0x2c0, local_0x2e8, local_0x310, local_0x338, local_0x360, local_0x388, local_0x3b0, local_0x3d8, local_0x400, local_0x428, local_0x450;
    DYVal local_0x478, local_0x4a0, local_0x4d8, local_0x50, local_0x510, local_0x548, local_0x580, local_0x5b8, local_0x5f0, local_0x628, local_0x660, local_0x698;
    DYVal local_0x78, local_0xa0, local_0xc8, local_0xf0;
    DYVal v0, v29, v6;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    *(v29 - 0x68) = /* weak */ self;
    r1 = DYMsg(createSlotViewForInstance, @selector(cardId));
    r2 = DYMsg(createSlotViewForInstance, @selector(instanceId));
    r3 = DYMsg(createSlotViewForInstance, @selector(usesLegacyConfig));
    r4 = DYMsg(r1, @selector(isEqualToString:), @"builtin_daily_native");
    if (!r4) goto label_0x179c2c;
    r5 = DYMsg(DYMsg(objc_getClass("TKKSDailySkylightCardView"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(setOnTapDailyItem:), (v29 - 0x90));
    r7 = DYMsg(r5, @selector(setOnRefreshRequested:), (v29 - 0xb8));
    r8 = DYMsg(r5, @selector(setOnLayoutHeightChanged:), (v29 - 0xe0));

label_0x179c1c: ;

label_0x179c20: ;
    goto label_0x179e58;

label_0x179c2c: ;
    r9 = DYMsg(r1, @selector(isEqualToString:), @"builtin_pieces");
    if (!r9) goto label_0x179c5c;
    r10 = DYMsg(DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(alloc)), @selector(init));
    r11 = DYMsg(r10, @selector(setCardInstanceId:), (((v29 - 0xb8) != 0) ? 0 : r2));
    if (!((v29 - 0xb8) & 1)) goto label_0x179d50;
    goto label_0x179d64;

label_0x179c5c: ;
    r12 = DYMsg(r1, @selector(isEqualToString:), @"builtin_bubble_wall");
    if (!r12) goto label_0x179d24;
    r13 = DYMsg(DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(alloc)), @selector(init));
    r14 = DYMsg(r13, @selector(setCardInstanceId:), (((v29 - 0xb8) != 0) ? 0 : r2));
    r15 = DYMsg(r13, @selector(setOnTapBubbleItem:), &local_0x5f0);
    r16 = DYMsg(r13, @selector(setOnLongPressBubbleIndex:), &local_0x5b8);
    goto label_0x179e54;
    r17 = DYMsg(r1, @selector(isEqualToString:), @"builtin_couple_board");
    if (!r17) goto label_0x179e7c;
    r18 = DYMsg(DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(alloc)), @selector(init));
    r19 = DYMsg(r18, @selector(setCardInstanceId:), (((v29 - 0xb8) != 0) ? 0 : r2));
    if (!((v29 - 0xb8) & 1)) goto label_0x179f0c;
    goto label_0x179f20;

label_0x179d50: ;
    r20 = DYMsg(createSlotViewForInstance, @selector(nativeConfig));
    r21 = DYMsg(r18, @selector(setInstanceConfig:), r20);
    if (((v29 - 0xb8) & 1)) goto label_0x179d74;
    r22 = DYMsg(r18, @selector(setOnTapEditTitleSubtitle:), &local_0x698);
    r23 = DYMsg(r18, @selector(setOnTapEditQuote:), &local_0x660);
    r24 = DYMsg(r18, @selector(setOnTapPhotos:), &local_0x628);

label_0x179e54: ;
    return r18;

label_0x179e7c: ;
    r25 = DYMsg(r1, @selector(isEqualToString:), @"builtin_countdown");
    if (!r25) goto label_0x179eac;
    r26 = DYMsg(DYMsg(objc_getClass("TKKSCountdownBarView"), @selector(alloc)), @selector(init));
    r27 = DYMsg(r26, @selector(setCardInstanceId:), ((&local_0x628 != 0) ? DYVal(0 ) : DYVal(r2)));
    if (!(&local_0x628 & 1)) goto label_0x17a0c8;
    goto label_0x17a0dc;

label_0x179eac: ;
    r28 = DYMsg(r1, @selector(isEqualToString:), @"builtin_music_player");
    if (!r28) goto label_0x17a068;
    r29 = DYMsg(DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r30 = DYMsg(r29, @selector(setOnPreferredHeightChanged:), &local_0x478);
    goto label_0x179e58;

label_0x179f0c: ;
    r31 = DYMsg(createSlotViewForInstance, @selector(nativeConfig));
    r32 = DYMsg(r29, @selector(setInstanceConfig:), r31);
    if ((&local_0x628 & 1)) goto label_0x179f30;
    r33 = DYMsg(r29, @selector(setOnTapCoupleAvatar:), &local_0x580);
    r34 = DYMsg(r29, @selector(setOnTapCoupleName:), &local_0x548);
    r35 = DYMsg(r29, @selector(setOnTapCoupleInfo:), &local_0x510);
    r36 = DYMsg(r29, @selector(setOnRequestEditor:), &local_0x4d8);
    goto label_0x179e54;

label_0x17a068: ;
    r37 = DYMsg(r1, @selector(isEqualToString:), @"builtin_wave_avatars");
    if (!r37) goto label_0x17a140;
    r38 = DYMsg(DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(alloc)), @selector(init));
    r39 = DYMsg(r38, @selector(setOnTapAvatar:), &local_0x450);
    goto label_0x179e58;

label_0x17a0c8: ;
    r40 = DYMsg(createSlotViewForInstance, @selector(nativeConfig));
    r41 = DYMsg(r38, @selector(setInstanceConfig:), r40);
    if ((&local_0x4d8 & 1)) goto label_0x17a0ec;
    r42 = DYMsg(r38, @selector(setOnTapCountdown:), &local_0x4a0);
    goto label_0x179e54;

label_0x17a140: ;
    r43 = DYMsg(r1, @selector(isEqualToString:), @"builtin_bento_polaroid");
    if (!r43) goto label_0x17a220;
    r44 = DYMsg(DYMsg(objc_getClass("TKKSBentoPolaroidHeaderView"), @selector(alloc)), @selector(init));
    r45 = DYMsg(r44, @selector(setOnSelectChatItem:), &local_0x428);
    r46 = DYMsg(r44, @selector(setOnTapEditCouple:), &local_0x400);
    r47 = DYMsg(r44, @selector(setOnTapPickPhoto:), &local_0x3d8);
    r48 = DYMsg(r44, @selector(setOnTapOpenSettings:), &local_0x3b0);
    goto label_0x179c20;

label_0x17a220: ;
    r49 = DYMsg(r1, @selector(isEqualToString:), @"builtin_cover_flow");
    if (!r49) goto label_0x17a2d0;
    r50 = DYMsg(DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(alloc)), @selector(init));
    r51 = DYMsg(r50, @selector(setOnSelectChatItem:), &local_0x388);
    r52 = DYMsg(r50, @selector(setOnTapEditCouple:), &local_0x360);
    r53 = DYMsg(r50, @selector(setOnTapOpenSettings:), &local_0x338);
    goto label_0x179c1c;

label_0x17a2d0: ;
    r54 = DYMsg(r1, @selector(isEqualToString:), @"builtin_postcard_desk");
    if (!r54) goto label_0x17a37c;
    r55 = DYMsg(DYMsg(objc_getClass("TKKSPostcardDeskHeaderView"), @selector(alloc)), @selector(init));
    r56 = DYMsg(r55, @selector(setOnSelectChatItem:), &local_0x310);
    r57 = DYMsg(r55, @selector(setOnTapPickPhoto:), &local_0x2e8);
    r58 = DYMsg(r55, @selector(setOnTapOpenSettings:), &local_0x2c0);
    goto label_0x179c1c;

label_0x17a37c: ;
    r59 = DYMsg(r1, @selector(isEqualToString:), @"builtin_calendar_diary");
    if (!r59) goto label_0x17a454;
    r60 = DYMsg(DYMsg(objc_getClass("TKKSCalendarDiaryHeaderView"), @selector(alloc)), @selector(init));
    r61 = DYMsg(r60, @selector(setOnSelectChatItem:), &local_0x298);
    r62 = DYMsg(r60, @selector(setOnTapEditCountdown:), &local_0x270);
    r63 = DYMsg(r60, @selector(setOnTapPickPhoto:), &local_0x248);
    r64 = DYMsg(r60, @selector(setOnTapOpenSettings:), &local_0x220);
    goto label_0x17a214;

label_0x17a454: ;
    r65 = DYMsg(r1, @selector(isEqualToString:), @"builtin_letter_groups");
    if (!r65) goto label_0x17a520;
    r66 = DYMsg(DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(alloc)), @selector(init));
    r67 = DYMsg(createSlotViewForInstance, @selector(glassMode));
    r68 = DYMsg(r66, @selector(setGlassMode:), r67);
    r69 = DYMsg(r66, @selector(setOnSelectChatItem:), &local_0x1f8);
    r70 = DYMsg(r66, @selector(setOnLongPressChatItem:), &local_0x1d0);
    *&local_0x1c8 = /* weak */ r66;
    r71 = DYMsg(r66, @selector(setOnPreferredHeightChanged:), &local_0x198);
    goto label_0x17a5e4;

label_0x17a520: ;
    r72 = DYMsg(r1, @selector(isEqualToString:), @"builtin_channel_groups");
    if (!r72) goto label_0x17a5f4;
    r73 = DYMsg(DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(alloc)), @selector(init));
    r74 = DYMsg(createSlotViewForInstance, @selector(glassMode));
    r75 = DYMsg(r73, @selector(setGlassMode:), r74);
    r76 = DYMsg(r73, @selector(setOnSelectChatItem:), &local_0x170);
    r77 = DYMsg(r73, @selector(setOnLongPressChatItem:), &local_0x148);
    *&local_0x1c8 = /* weak */ r73;
    r78 = DYMsg(r73, @selector(setOnPreferredHeightChanged:), &local_0x118);
    goto label_0x179c20;

label_0x17a5f4: ;
    r79 = DYMsg(r1, @selector(isEqualToString:), @"builtin_rail_groups");
    if (!r79) goto label_0x17a6ac;
    r80 = DYMsg(DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(alloc)), @selector(init));
    r81 = DYMsg(createSlotViewForInstance, @selector(glassMode));
    r82 = DYMsg(r80, @selector(setGlassMode:), r81);
    r83 = DYMsg(r80, @selector(setOnSelectChatItem:), &local_0xf0);
    r84 = DYMsg(r80, @selector(setOnLongPressChatItem:), &local_0xc8);
    r85 = DYMsg(r80, @selector(setOnPreferredHeightChanged:), &local_0xa0);
    goto label_0x179c1c;
    r86 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r87 = DYMsg(r86, @selector(isPrimaryInstanceId:forCardId:), r2, r1);
    r88 = DYMsg(createSlotViewForInstance, @selector(customHeight));
    r89 = DYMsg(createSlotViewForInstance, @selector(glassMode));
    r90 = DYMsg(DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(alloc)), @selector(initWithInstanceId:cardId:isPrimaryInstance:initialHeight:glassMode:), r2, r1, r87, r89, v6);
    r91 = DYMsg(r90, @selector(setOnPreferredHeightChanged:), &local_0x78);
    r92 = DYMsg(r90, @selector(setOnOpenChatItem:), &local_0x50);
    r93 = DYMsg(r90, @selector(setOnOpenDailyItem:), &local_0x28);
    r94 = DYMsg(r90, @selector(setOnRequestRefresh:), &local_0x0);
    goto label_0x17a214;
    goto label_0x17a83c;
    goto label_0x17a844;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8c0;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a7e8;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a8fc;
    goto label_0x17a8fc;
    goto label_0x17a8c8;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a83c;
    goto label_0x17a844;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a8fc;
    goto label_0x17a8c0;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a8c0;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a848;

label_0x17a844: ;

label_0x17a848: ;
    goto label_0x17a8c8;
    goto label_0x17a8d0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a8e0;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a87c;

label_0x17a87c: ;
    goto label_0x17a8a4;
    goto label_0x17a8ac;
    goto label_0x17a8e0;
    goto label_0x17a8fc;
    goto label_0x17a8ac;
    goto label_0x17a8e0;
    goto label_0x17a8fc;

label_0x17a8a4: ;
    goto label_0x17a8b0;

label_0x17a8ac: ;

label_0x17a8b0: ;
    goto label_0x17a8d8;
    goto label_0x17a8e0;
    goto label_0x17a8fc;

label_0x17a8c0: ;

label_0x17a8c8: ;
    goto label_0x17a8d4;

label_0x17a8d0: ;

label_0x17a8d4: ;

label_0x17a8d8: ;
    goto label_0x17a8e4;

label_0x17a8e0: ;
    goto label_0x17a900;
    goto label_0x17a8fc;
    goto label_0x17a8fc;
    goto label_0x17a8fc;
    goto label_0x17a8fc;

label_0x17a8fc: ;
    r95 = __Unwind_Resume(v0);

label_0x179d24: ;
label_0x179d64: ;
label_0x179d74: ;
label_0x179e58: ;
label_0x179f20: ;
label_0x179f30: ;
label_0x17a0dc: ;
label_0x17a0ec: ;
label_0x17a214: ;
label_0x17a5e4: ;
label_0x17a6ac: ;
label_0x17a7e8: ;
label_0x17a83c: ;
label_0x17a8e4: ;
label_0x17a900: ;
    return (id)DYVal();
}

// [0x17a908..0x17adfc]
- (void)rebuildInstances {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(activeInstances));
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r4 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x17a9c8;

label_0x17a980: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x17a990;
    r5 = DYCallSDK(objc_enumerationMutation, r2);

label_0x17a990: ;
    r6 = DYMsg(v8[0], @selector(instanceId));
    r7 = DYMsg(r3, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x17a984;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r8) goto label_0x17a980;
    r9 = DYMsg(self->_slotsByInstanceId, @selector(allKeys));
    r10 = DYMsg(r9, @selector(copy));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r11) goto label_0x17aabc;

label_0x17aa08: ;
    if ((*DYVal(v8)) == 0) goto label_0x17aa18;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x17aa18: ;
    r13 = DYMsg(r3, @selector(containsObject:), v8[0]);
    if ((r13 & 1)) goto label_0x17aaa4;
    r14 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), v8[0]);
    r15 = DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, v8[0]);
    if (!(r16 & 1)) goto label_0x17aa54;
    r17 = DYMsg(r14, @selector(stopAnimating));
    r18 = DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r14, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x17aa68;
    r20 = DYMsg(r14, @selector(setMotionActive:), 0);
    r21 = DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r14, r21, 0);
    if (!(r22 & 1)) goto label_0x17aa7c;
    r23 = DYMsg(r14, @selector(teardown));

label_0x17aa7c: ;
    r24 = DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r14, r24);
    if (!(r25 & 1)) goto label_0x17aa94;
    r26 = DYMsg(r14, @selector(setCardVisibleOnScreen:), 0);
    r27 = DYMsg(r14, @selector(removeFromSuperview));
    r28 = DYMsg(self->_slotsByInstanceId, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r11) goto label_0x17aa0c;
    r29 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r29) goto label_0x17aa08;
    r30 = DYMsg(self, @selector(setOrderedInstances:), r2);
    r31 = DYMsg(self, @selector(setHostedDailyCardView:), 0);
    r32 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r32) goto label_0x17ad98;

label_0x17aaf0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x17ab00;
    r33 = DYCallSDK(objc_enumerationMutation, r2);

label_0x17ab00: ;
    r34 = DYMsg(v8[0], @selector(instanceId));
    r35 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), r34);
    if (r35) goto label_0x17ab6c;
    r36 = DYMsg(self, @selector(createSlotViewForInstance:), v8[0]);
    r37 = DYMsg(v8[0], @selector(instanceId));
    r38 = DYMsg(self->_slotsByInstanceId, @selector(setObject:forKeyedSubscript:), r36, r37);

label_0x17ab6c: ;
    r39 = DYMsg(r36, @selector(superview));
    if (r39 == self) goto label_0x17ab90;
    r40 = DYMsg(self, @selector(addSubview:), r36);
    r41 = DYMsg(objc_getClass("TKKSDailySkylightCardView"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r36, r41, r36);
    if (!(r42 & 1)) goto label_0x17aba8;
    r43 = DYMsg(self, @selector(setHostedDailyCardView:), r36);
    goto label_0x17ad50;
    r44 = DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r36, r44, r36);
    if (!(r45 & 1)) goto label_0x17abcc;
    r46 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r46 & 1)) goto label_0x17abf0;
    goto label_0x17ac04;
    r47 = DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r36, r47, 0);
    if (!(r48 & 1)) goto label_0x17ac24;
    r49 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r49 & 1)) goto label_0x17ac70;
    goto label_0x17ac84;

label_0x17abf0: ;
    r50 = DYMsg(v8[0], @selector(instanceId));
    r51 = DYMsg(r36, @selector(setCardInstanceId:), r50);
    if ((r49 & 1)) goto label_0x17ac10;
    r52 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r52 & 1)) goto label_0x17ac48;
    goto label_0x17ac60;
    r53 = DYMsg(objc_getClass("TKKSCountdownBarView"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r36, r53, 0);
    if (!(r54 & 1)) goto label_0x17aca4;
    r55 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r55 & 1)) goto label_0x17acec;
    goto label_0x17ad00;

label_0x17ac48: ;
    r56 = DYMsg(v8[0], @selector(nativeConfig));
    r57 = DYMsg(r36, @selector(setInstanceConfig:), r56);
    if ((r55 & 1)) goto label_0x17ad48;
    goto label_0x17ad44;

label_0x17ac70: ;
    r58 = DYMsg(v8[0], @selector(instanceId));
    r59 = DYMsg(r36, @selector(setCardInstanceId:), r58);
    if ((r55 & 1)) goto label_0x17ac90;
    r60 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r60 & 1)) goto label_0x17acc4;
    goto label_0x17acdc;
    r61 = DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, r36, r61, 0);
    if (!(r62 & 1)) goto label_0x17ad50;
    r63 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r63 & 1)) goto label_0x17ad60;
    goto label_0x17ad78;

label_0x17acc4: ;
    r64 = DYMsg(v8[0], @selector(nativeConfig));
    r65 = DYMsg(r36, @selector(setInstanceConfig:), r64);
    if ((r63 & 1)) goto label_0x17ad48;
    goto label_0x17ad44;

label_0x17acec: ;
    r66 = DYMsg(v8[0], @selector(instanceId));
    r67 = DYMsg(r36, @selector(setCardInstanceId:), r66);
    if ((r63 & 1)) goto label_0x17ad0c;
    r68 = DYMsg(v8[0], @selector(usesLegacyConfig));
    if (!(r68 & 1)) goto label_0x17ad20;
    goto label_0x17ad38;

label_0x17ad20: ;
    r69 = DYMsg(v8[0], @selector(nativeConfig));
    r70 = DYMsg(r36, @selector(setInstanceConfig:), r69);
    if ((r68 & 1)) goto label_0x17ad48;

label_0x17ad44: ;

label_0x17ad48: ;

label_0x17ad4c: ;
    if ((0 + 1) < r32) goto label_0x17aaf4;
    goto label_0x17ad88;

label_0x17ad60: ;
    r71 = DYMsg(v8[0], @selector(instanceId));
    r72 = DYMsg(r36, @selector(setCardInstanceId:), r71);
    if ((r68 & 1)) goto label_0x17ad50;
    goto label_0x17ad4c;
    r73 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r73) goto label_0x17aaf0;
    r74 = DYMsg(self, @selector(reloadFromConfig));
    if (!self->_lastStore) goto label_0x17adc4;
    r75 = DYMsg(self, @selector(updateWithStore:), self->_lastStore);

label_0x17adc4: ;
    r76 = DYMsg(self, @selector(setStackVisibleOnScreen:), self->_stackVisible);
    r77 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != 0) goto label_0x17adf8;
    return;

label_0x17adf8: ;

label_0x17a984: ;
label_0x17a9c8: ;
label_0x17aa0c: ;
label_0x17aa54: ;
label_0x17aa68: ;
label_0x17aa94: ;
label_0x17aaa4: ;
label_0x17aabc: ;
label_0x17aaf4: ;
label_0x17ab90: ;
label_0x17aba8: ;
label_0x17abcc: ;
label_0x17ac04: ;
label_0x17ac10: ;
label_0x17ac24: ;
label_0x17ac60: ;
label_0x17ac84: ;
label_0x17ac90: ;
label_0x17aca4: ;
label_0x17acdc: ;
label_0x17ad00: ;
label_0x17ad0c: ;
label_0x17ad38: ;
label_0x17ad50: ;
label_0x17ad78: ;
label_0x17ad88: ;
label_0x17ad98: ;
    return;
}

// [0x17adfc..0x17aec4]
- (void)collapseOtherGroupCardsExcept:(id)collapseOtherGroupCardsExcept {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self->_slotsByInstanceId, @selector(allValues));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x17aea8;

label_0x17ae44: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x17ae54;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    if ((*DYVal(v8))[0] == collapseOtherGroupCardsExcept) goto label_0x17ae94;
    r4 = DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r4);
    if (!(r5 & 1)) goto label_0x17ae7c;
    r6 = DYMsg((*DYVal(v8))[0], @selector(collapseExpandedGroup));
    goto label_0x17ae94;

label_0x17ae7c: ;
    r7 = DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7);
    if (!(r8 & 1)) goto label_0x17ae94;
    r9 = DYMsg((*DYVal(v8))[0], @selector(collapseExpanded));
    if ((0 + 1) < r2) goto label_0x17ae48;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x17ae44;
    if (stack_chk_guard != v8) goto label_0x17aec0;
    return;

label_0x17aec0: ;

label_0x17ae48: ;
label_0x17ae54: ;
label_0x17ae94: ;
label_0x17aea8: ;
    return;
}

// [0x17aec4..0x17b050]
- (double)heightForView:(id)heightForView instance:(id)instance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r1, heightForView, instance);
    if ((r2 & 1)) goto label_0x17af0c;
    r3 = DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r3, heightForView, instance);
    if ((r4 & 1)) goto label_0x17af0c;
    r5 = DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r5, heightForView, instance);
    if (!(r6 & 1)) goto label_0x17af28;
    r7 = DYMsg(heightForView, @selector(preferredHeight));
    return heightForView;

label_0x17af28: ;
    r8 = DYMsg(instance, @selector(customHeight));
    if (d0 >= 40) goto label_0x17af5c;
    r9 = DYMsg(objc_getClass("TKKSDailySkylightCardView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r9);
    if ((r10 & 1)) goto label_0x17af0c;
    r11 = DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r11);
    if (!(r12 & 1)) goto label_0x17af74;
    goto label_0x17af14;

label_0x17af5c: ;
    r13 = DYMsg(instance, @selector(customHeight));
    goto label_0x17af14;
    r14 = DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r14);
    if ((r15 & 1)) goto label_0x17af14;
    r16 = DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r16);
    if (!(r17 & 1)) goto label_0x17afa8;
    r18 = DYMsg(heightForView, @selector(preferredHeight));
    goto label_0x17af14;
    r19 = DYMsg(objc_getClass("TKKSCountdownBarView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r19);
    if ((r20 & 1)) goto label_0x17af0c;
    r21 = DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r21);
    if ((r22 & 1)) goto label_0x17af0c;
    r23 = DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r23);
    if (!(r24 & 1)) goto label_0x17afd8;

label_0x17afd0: ;
    goto label_0x17af14;
    r25 = DYMsg(objc_getClass("TKKSBentoPolaroidHeaderView"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r25);
    if (!(r26 & 1)) goto label_0x17aff0;
    goto label_0x17af14;
    r27 = DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r27);
    if (!(r28 & 1)) goto label_0x17b004;
    goto label_0x17afd0;
    r29 = DYMsg(objc_getClass("TKKSPostcardDeskHeaderView"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r29);
    if (!(r30 & 1)) goto label_0x17b01c;
    goto label_0x17af14;
    r31 = DYMsg(objc_getClass("TKKSCalendarDiaryHeaderView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r31);
    if (!(r32 & 1)) goto label_0x17b030;
    goto label_0x17afd0;

label_0x17b030: ;
    r33 = DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r33);
    if ((r34 & 1)) goto label_0x17af0c;
    r35 = DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, heightForView, r35);
    if ((r36 & 1)) goto label_0x17af0c;
    goto label_0x17af14;

label_0x17af0c: ;
label_0x17af14: ;
label_0x17af74: ;
label_0x17afa8: ;
label_0x17afd8: ;
label_0x17aff0: ;
label_0x17b004: ;
label_0x17b01c: ;
    return (double)DYVal();
}

// [0x17b050..0x17b158]
- (double)preferredHeightForWidth:(double)preferredHeightForWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(self->_orderedInstances, @selector(count));
    if (!r1) goto label_0x17b124;
    r2 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x17b12c;

label_0x17b0a8: ;
    if ((*DYVal(v8)) == 0) goto label_0x17b0b8;
    r3 = DYCallSDK(objc_enumerationMutation, self->_orderedInstances);
    r4 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r5 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), r4);
    if (!r5) goto label_0x17b108;
    r6 = DYMsg(self, @selector(heightForView:instance:), r5, (*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x17b0ac;
    r7 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x17b0a8;
    goto label_0x17b130;

label_0x17b124: ;
    goto label_0x17b134;

label_0x17b12c: ;
    if (stack_chk_guard != v8) goto label_0x17b154;
    return d0;

label_0x17b154: ;

label_0x17b0ac: ;
label_0x17b0b8: ;
label_0x17b108: ;
label_0x17b130: ;
label_0x17b134: ;
    return (double)DYVal();
}

// [0x17b158..0x17b318]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x60;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUnifiedCardStackView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x17b304;
    r3 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r3) goto label_0x17b300;

label_0x17b1f0: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x17b200;
    r4 = DYCallSDK(objc_enumerationMutation, self->_orderedInstances);
    r5 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r6 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), r5);
    if (!r6) goto label_0x17b2e4;
    r7 = DYMsg(self, @selector(heightForView:instance:), r6, (*DYVal(v8))[0]);
    if (d0 <= d15) goto label_0x17b28c;
    r8 = DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r6, r8, r6, (*DYVal(v8))[0]);
    if ((r9 & 1)) goto label_0x17b270;
    r10 = DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r6, r10, r6, (*DYVal(v8))[0]);
    if (!(r11 & 1)) goto label_0x17b2c8;

label_0x17b270: ;
    r12 = DYMsg((*DYVal(v8))[0], @selector(widthPercent));
    if (d0 <= 0.0) goto label_0x17b298;
    r13 = DYMsg((*DYVal(v8))[0], @selector(widthPercent));
    goto label_0x17b29c;

label_0x17b28c: ;
    r14 = DYMsg(r6, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x17b2e4;

label_0x17b29c: ;

label_0x17b2c8: ;
    r15 = DYMsg(r6, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(r6, @selector(frame));
    r17 = DYCallSDK(CGRectGetMaxY, r16);
    if ((0 + 1) < r3) goto label_0x17b1f4;
    r18 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r18) goto label_0x17b1f0;
    if (stack_chk_guard != v8) goto label_0x17b314;
    return;

label_0x17b314: ;

label_0x17b1f4: ;
label_0x17b200: ;
label_0x17b298: ;
label_0x17b2e4: ;
label_0x17b300: ;
label_0x17b304: ;
    return;
}

// [0x17b318..0x17b540]
- (void)updateWithStore:(id)store {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v8;
    self->_lastStore = /* weak */ store;
    if (!store) goto label_0x17b528;
    r1 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r2 = DYMsg(r1, @selector(ingestMessageStore:), store);
    r3 = DYMsg(store, @selector(dailySkylightItems));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x17b390;
    r5 = DYMsg(store, @selector(dailySkylightItems));
    goto label_0x17b3a0;

label_0x17b390: ;
    r6 = DYMsg(store, @selector(skylightItems));

label_0x17b3a0: ;
    r7 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r7) goto label_0x17b520;

label_0x17b3d4: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x17b3e4;
    r8 = DYCallSDK(objc_enumerationMutation, self->_orderedInstances);
    r9 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r10 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), r9);
    r11 = DYMsg(objc_getClass("TKKSDailySkylightCardView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, r9);
    if (!(r12 & 1)) goto label_0x17b43c;
    r13 = DYMsg(store, @selector(dailySkylightItems));
    r14 = DYMsg(r10, @selector(updateWithItems:), r13);
    goto label_0x17b46c;
    r15 = DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r10, r15, r13);
    if ((r16 & 1)) goto label_0x17b454;
    r17 = DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r10, r17, r13);
    if (!(r18 & 1)) goto label_0x17b480;

label_0x17b454: ;
    r19 = DYMsg(store, @selector(skylightItems));
    r20 = DYMsg(r10, @selector(updateWithAvatars:), r19);
    if ((0 + 1) < r7) goto label_0x17b3d8;
    goto label_0x17b514;
    r21 = DYMsg(objc_getClass("TKKSBentoPolaroidHeaderView"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r10, r21, r19);
    if (!(r22 & 1)) goto label_0x17b4ac;

label_0x17b48c: ;
    r23 = DYMsg(store, @selector(allItems));
    r24 = DYMsg(r10, @selector(updateWithChats:dailyAvatars:), r23, v0);
    goto label_0x17b46c;
    r25 = DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r10, r25, r23, v0);
    if ((r26 & 1)) goto label_0x17b4c4;
    r27 = DYMsg(objc_getClass("TKKSPostcardDeskHeaderView"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r10, r27, r23, v0);
    if (!(r28 & 1)) goto label_0x17b4e0;

label_0x17b4c4: ;
    r29 = DYMsg(store, @selector(allItems));
    r30 = DYMsg(r10, @selector(updateWithChats:), r29);
    goto label_0x17b46c;
    r31 = DYMsg(objc_getClass("TKKSCalendarDiaryHeaderView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r10, r31, r29);
    if ((r32 & 1)) goto label_0x17b48c;
    r33 = DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r10, r33, r29);
    if ((r34 & 1)) goto label_0x17b4c4;
    r35 = DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r10, r35, r29);
    if ((r36 & 1)) goto label_0x17b4c4;
    r37 = DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r10, r37, r29);
    if (!(r38 & 1)) goto label_0x17b470;
    goto label_0x17b4c4;
    r39 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r39) goto label_0x17b3d4;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x17b53c;
    return;

label_0x17b53c: ;

label_0x17b3d8: ;
label_0x17b3e4: ;
label_0x17b43c: ;
label_0x17b46c: ;
label_0x17b470: ;
label_0x17b480: ;
label_0x17b4ac: ;
label_0x17b4e0: ;
label_0x17b514: ;
label_0x17b520: ;
label_0x17b528: ;
    return;
}

// [0x17b540..0x17b6f4]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x17b6d8;

label_0x17b584: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x17b594;
    r2 = DYCallSDK(objc_enumerationMutation, self->_orderedInstances);
    r3 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r4 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), r3);
    r5 = DYMsg(objc_getClass("TKKSDailySkylightCardView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3);
    if ((r6 & 1)) goto label_0x17b5e0;
    r7 = DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, r7, r3);
    if (!(r8 & 1)) goto label_0x17b5f4;
    r9 = DYMsg(r4, @selector(reloadFromConfig));
    if ((0 + 1) < r1) goto label_0x17b588;
    goto label_0x17b6cc;
    r10 = DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r4, r10, r3);
    if (!(r11 & 1)) goto label_0x17b60c;
    r12 = DYMsg(r4, @selector(reloadPhysicsConfig));
    goto label_0x17b5e4;
    r13 = DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r4, r13, r3);
    if ((r14 & 1)) goto label_0x17b5e0;
    r15 = DYMsg(objc_getClass("TKKSCountdownBarView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r4, r15, r3);
    if ((r16 & 1)) goto label_0x17b5e0;
    r17 = DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r4, r17, r3);
    if (!(r18 & 1)) goto label_0x17b63c;
    r19 = DYMsg(r4, @selector(applyThemeFromConfig));
    goto label_0x17b5e4;
    r20 = DYMsg(objc_getClass("TKKSBentoPolaroidHeaderView"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r4, r20, r3);
    if (!(r21 & 1)) goto label_0x17b658;
    r22 = DYMsg(r4, @selector(reloadFromConfig));
    r23 = DYMsg(r4, @selector(applyUnreadAccentColor));
    goto label_0x17b5e4;
    r24 = DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r4, r24, r3);
    if ((r25 & 1)) goto label_0x17b5e0;
    r26 = DYMsg(objc_getClass("TKKSPostcardDeskHeaderView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r4, r26, r3);
    if ((r27 & 1)) goto label_0x17b5e0;
    r28 = DYMsg(objc_getClass("TKKSCalendarDiaryHeaderView"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r4, r28, r3);
    if ((r29 & 1)) goto label_0x17b5e0;
    r30 = DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r4, r30, r3);
    if ((r31 & 1)) goto label_0x17b6a0;
    r32 = DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, r4, r32, r3);
    if ((r33 & 1)) goto label_0x17b6a0;
    r34 = DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r4, r34, r3);
    if (!(r35 & 1)) goto label_0x17b6b0;
    r36 = DYMsg((*DYVal(v8))[0], @selector(glassMode));
    r37 = DYMsg(r4, @selector(setGlassMode:), r36);
    goto label_0x17b5e0;
    r38 = DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r4, r38, r36);
    if (!(r39 & 1)) goto label_0x17b5e4;
    r40 = DYMsg((*DYVal(v8))[0], @selector(glassMode));
    r41 = DYMsg(r4, @selector(applyGlassMode:), r40);
    goto label_0x17b5e4;
    r42 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r42) goto label_0x17b584;
    r43 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x17b6f0;
    return;

label_0x17b6f0: ;

label_0x17b588: ;
label_0x17b594: ;
label_0x17b5e0: ;
label_0x17b5e4: ;
label_0x17b5f4: ;
label_0x17b60c: ;
label_0x17b63c: ;
label_0x17b658: ;
label_0x17b6a0: ;
label_0x17b6b0: ;
label_0x17b6cc: ;
label_0x17b6d8: ;
    return;
}

// [0x17b6f4..0x17b840]
- (void)setStackVisibleOnScreen:(BOOL)stackVisibleOnScreen {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    self->_stackVisible = stackVisibleOnScreen;
    r1 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x17b828;

label_0x17b74c: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x17b75c;
    r2 = DYCallSDK(objc_enumerationMutation, self->_orderedInstances);
    r3 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r4 = DYMsg(self->_slotsByInstanceId, @selector(objectForKeyedSubscript:), r3);
    r5 = DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3);
    if (!(r6 & 1)) goto label_0x17b7a4;
    r7 = DYMsg(r4, @selector(setMotionActive:), stackVisibleOnScreen);
    goto label_0x17b7c4;
    r8 = DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r4, r8, stackVisibleOnScreen);
    if ((r9 & 1)) goto label_0x17b7bc;
    r10 = DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r4, r10, stackVisibleOnScreen);
    if (!(r11 & 1)) goto label_0x17b7d4;
    r12 = DYMsg(r4, @selector(setCardVisibleOnScreen:), stackVisibleOnScreen);
    if ((0 + 1) < r1) goto label_0x17b750;
    goto label_0x17b81c;
    r13 = DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r4, r13, stackVisibleOnScreen);
    if (!(r14 & 1)) goto label_0x17b7ec;
    r15 = DYMsg(r4, @selector(setSlotVisibleOnScreen:), stackVisibleOnScreen);
    goto label_0x17b7c4;
    r16 = DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r4, r16, stackVisibleOnScreen);
    if ((r17 & 1)) goto label_0x17b7bc;
    r18 = DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r4, r18, stackVisibleOnScreen);
    if (!(r19 & 1)) goto label_0x17b7c4;
    if (!stackVisibleOnScreen) goto label_0x17b814;
    r20 = DYMsg(r4, @selector(startAnimating));
    goto label_0x17b7c4;

label_0x17b814: ;
    r21 = DYMsg(v0, @selector(stopAnimating));
    goto label_0x17b7c4;
    r22 = DYMsg(self->_orderedInstances, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r22) goto label_0x17b74c;
    if (stack_chk_guard != v8) goto label_0x17b83c;
    return;

label_0x17b83c: ;

label_0x17b750: ;
label_0x17b75c: ;
label_0x17b7a4: ;
label_0x17b7bc: ;
label_0x17b7c4: ;
label_0x17b7d4: ;
label_0x17b7ec: ;
label_0x17b81c: ;
label_0x17b828: ;
    return;
}

// [0x17b840..0x17b85c]
- (id)hostedDailyCardView {
    return self->_hostedDailyCardView;
}

// [0x17b85c..0x17b86c]
- (void)setHostedDailyCardView:(id)hostedDailyCardView {
    self->_hostedDailyCardView = hostedDailyCardView;
    return;
}

// [0x17b86c..0x17b878]
- (id /* block */)onPreferredHeightChanged {
    return self->_onPreferredHeightChanged;
}

// [0x17b878..0x17b884]
- (void)setOnPreferredHeightChanged:(id /* block */)onPreferredHeightChanged {
    self->_onPreferredHeightChanged = onPreferredHeightChanged;
    return;
}

// [0x17b884..0x17b890]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x17b890..0x17b89c]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x17b89c..0x17b8a8]
- (id /* block */)onLongPressChatItem {
    return self->_onLongPressChatItem;
}

// [0x17b8a8..0x17b8b4]
- (void)setOnLongPressChatItem:(id /* block */)onLongPressChatItem {
    self->_onLongPressChatItem = onLongPressChatItem;
    return;
}

// [0x17b8b4..0x17b8c0]
- (id /* block */)onSelectSkylightAvatar {
    return self->_onSelectSkylightAvatar;
}

// [0x17b8c0..0x17b8cc]
- (void)setOnSelectSkylightAvatar:(id /* block */)onSelectSkylightAvatar {
    self->_onSelectSkylightAvatar = onSelectSkylightAvatar;
    return;
}

// [0x17b8cc..0x17b8d8]
- (id /* block */)onSelectDailySkylightItem {
    return self->_onSelectDailySkylightItem;
}

// [0x17b8d8..0x17b8e4]
- (void)setOnSelectDailySkylightItem:(id /* block */)onSelectDailySkylightItem {
    self->_onSelectDailySkylightItem = onSelectDailySkylightItem;
    return;
}

// [0x17b8e4..0x17b8f0]
- (id /* block */)onRequestRefresh {
    return self->_onRequestRefresh;
}

// [0x17b8f0..0x17b8fc]
- (void)setOnRequestRefresh:(id /* block */)onRequestRefresh {
    self->_onRequestRefresh = onRequestRefresh;
    return;
}

// [0x17b8fc..0x17b908]
- (id /* block */)onOpenSettings {
    return self->_onOpenSettings;
}

// [0x17b908..0x17b914]
- (void)setOnOpenSettings:(id /* block */)onOpenSettings {
    self->_onOpenSettings = onOpenSettings;
    return;
}

// [0x17b914..0x17b920]
- (id /* block */)onTapPickNamedImage {
    return self->_onTapPickNamedImage;
}

// [0x17b920..0x17b92c]
- (void)setOnTapPickNamedImage:(id /* block */)onTapPickNamedImage {
    self->_onTapPickNamedImage = onTapPickNamedImage;
    return;
}

// [0x17b92c..0x17b938]
- (id /* block */)onTapEditTitleSubtitle {
    return self->_onTapEditTitleSubtitle;
}

// [0x17b938..0x17b944]
- (void)setOnTapEditTitleSubtitle:(id /* block */)onTapEditTitleSubtitle {
    self->_onTapEditTitleSubtitle = onTapEditTitleSubtitle;
    return;
}

// [0x17b944..0x17b950]
- (id /* block */)onTapEditQuote {
    return self->_onTapEditQuote;
}

// [0x17b950..0x17b95c]
- (void)setOnTapEditQuote:(id /* block */)onTapEditQuote {
    self->_onTapEditQuote = onTapEditQuote;
    return;
}

// [0x17b95c..0x17b968]
- (id /* block */)onTapEditCoupleName {
    return self->_onTapEditCoupleName;
}

// [0x17b968..0x17b974]
- (void)setOnTapEditCoupleName:(id /* block */)onTapEditCoupleName {
    self->_onTapEditCoupleName = onTapEditCoupleName;
    return;
}

// [0x17b974..0x17b980]
- (id /* block */)onTapEditCoupleInfo {
    return self->_onTapEditCoupleInfo;
}

// [0x17b980..0x17b98c]
- (void)setOnTapEditCoupleInfo:(id /* block */)onTapEditCoupleInfo {
    self->_onTapEditCoupleInfo = onTapEditCoupleInfo;
    return;
}

// [0x17b98c..0x17b998]
- (id /* block */)onTapEditCountdown {
    return self->_onTapEditCountdown;
}

// [0x17b998..0x17b9a4]
- (void)setOnTapEditCountdown:(id /* block */)onTapEditCountdown {
    self->_onTapEditCountdown = onTapEditCountdown;
    return;
}

// [0x17b9a4..0x17b9b0]
- (id /* block */)onRequestBoardCardEditor {
    return self->_onRequestBoardCardEditor;
}

// [0x17b9b0..0x17b9bc]
- (void)setOnRequestBoardCardEditor:(id /* block */)onRequestBoardCardEditor {
    self->_onRequestBoardCardEditor = onRequestBoardCardEditor;
    return;
}

// [0x17b9bc..0x17b9d8]
- (id)lastStore {
    return self->_lastStore;
}

// [0x17b9d8..0x17b9e8]
- (void)setLastStore:(id)lastStore {
    self->_lastStore = lastStore;
    return;
}

// [0x17b9e8..0x17b9f4]
- (id)slotsByInstanceId {
    return self->_slotsByInstanceId;
}

// [0x17b9f4..0x17ba20]
- (void)setSlotsByInstanceId:(id)slotsByInstanceId {
    self->_slotsByInstanceId = slotsByInstanceId;
    return;
}

// [0x17ba20..0x17ba2c]
- (id)orderedInstances {
    return self->_orderedInstances;
}

// [0x17ba2c..0x17ba38]
- (void)setOrderedInstances:(id)orderedInstances {
    self->_orderedInstances = orderedInstances;
    return;
}

// [0x17ba38..0x17ba44]
- (id)storeObserver {
    return self->_storeObserver;
}

// [0x17ba44..0x17ba70]
- (void)setStoreObserver:(id)storeObserver {
    self->_storeObserver = storeObserver;
    return;
}

// [0x17ba70..0x17ba7c]
- (BOOL)stackVisible {
    return self->_stackVisible;
}

// [0x17ba7c..0x17ba88]
- (void)setStackVisible:(BOOL)stackVisible {
    self->_stackVisible = stackVisible;
    return;
}


@end
