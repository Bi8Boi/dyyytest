// ============================================================================
//  DKNoteNativeParts.mm
//  Subsystem : DK / Features
//  Hierarchy : DKNoteNativeParts : NSObject
//  Layout    : Binary Class @ 0x889e40 | Instance Size: 96 bytes
//  Members   : 11 ivars, 11 properties, 24 methods, 1 helper/hook funcs
//  Class Refs: DKNoteScrollerClipping
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4effa4..0x4f00a8] // Refs: DKNoteScrollerClipping
DYVal hook_or_fn_0x4effa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!arg1) goto label_0x4effd8;
    r1 = hook_or_fn_0x4efe54(arg0, arg1, arg2, arg3);
    goto label_0x4effdc;

label_0x4effd8: ;

label_0x4effdc: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd4a);
    if (!r2) goto label_0x4f004c;
    if (!0) goto label_0x4f001c;
    r3 = DYMsg(r2, @selector(scroller));
    if (r3 == 0) goto label_0x4f007c;
    r4 = DYMsg(r2, @selector(clipsToBounds));
    r5 = DYMsg(r2, @selector(scroller));
    r6 = DYMsg(r5, @selector(setClipsToBounds:), r4);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd4a, 0, 1);

label_0x4f004c: ;
    if (!0) goto label_0x4f0090;
    r8 = DYMsg(objc_getClass("DKNoteScrollerClipping"), @selector(new));
    r9 = DYMsg(r8, @selector(setScroller:), 0);
    r10 = DYMsg(0, @selector(clipsToBounds));
    r11 = DYMsg(r8, @selector(setClipsToBounds:), r10);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd4a, r8, 1);
    r13 = DYMsg(0, @selector(clipsToBounds));
    if (!r13) goto label_0x4f0094;
    r14 = DYMsg(0, @selector(setClipsToBounds:), 0);
    goto label_0x4f0094;

label_0x4f0090: ;
    return arg0;

label_0x4f001c: ;
label_0x4f007c: ;
label_0x4f0094: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKNoteNativeParts

@implementation DKNoteNativeParts

// [0x4f00a8..0x4f01b8]
- (id)visibleMiddle {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(author));
    r2 = DYMsg(self, @selector(recommend));
    r3 = DYMsg(self, @selector(segmented));

label_0x4f0114: ;
    if (0 == 24) goto label_0x4f0158;
    r4 = DYMsg(&local_0x0[0], @selector(isHidden));
    if ((r4 & 1)) goto label_0x4f014c;
    r5 = DYMsg(&local_0x0[0], @selector(alpha));
    if (d0 <= d8) goto label_0x4f014c;
    r6 = DYMsg(&local_0x0[0], @selector(alpha));
    goto label_0x4f0114;

label_0x4f0158: ;

label_0x4f0160: ;
    if ((16 - 8) != -8) goto label_0x4f0160;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4f0194;
    return &local_0x0[0];

label_0x4f0194: ;

label_0x4f019c: ;
    if (&local_0x0 != (16 - 8)) goto label_0x4f019c;
    goto label_0x4f01b4;
    r7 = __Unwind_Resume(v0);

label_0x4f014c: ;
label_0x4f01b4: ;
    return (id)DYVal();
}

// [0x4f01b8..0x4f01cc]
- (id)back {
    return self->_back;
}

// [0x4f01cc..0x4f01d0]
- (void)setBack:(id)back {
    self->_back = back;
    return;
}

// [0x4f01d0..0x4f01e4]
- (id)search {
    return self->_search;
}

// [0x4f01e4..0x4f01e8]
- (void)setSearch:(id)search {
    self->_search = search;
    return;
}

// [0x4f01e8..0x4f01fc]
- (id)author {
    return self->_author;
}

// [0x4f01fc..0x4f0200]
- (void)setAuthor:(id)author {
    self->_author = author;
    return;
}

// [0x4f0200..0x4f0214]
- (id)avatar {
    return self->_avatar;
}

// [0x4f0214..0x4f0218]
- (void)setAvatar:(id)avatar {
    self->_avatar = avatar;
    return;
}

// [0x4f0218..0x4f022c]
- (id)name {
    return self->_name;
}

// [0x4f022c..0x4f0230]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x4f0230..0x4f0244]
- (id)follow {
    return self->_follow;
}

// [0x4f0244..0x4f0248]
- (void)setFollow:(id)follow {
    self->_follow = follow;
    return;
}

// [0x4f0248..0x4f025c]
- (id)recommend {
    return self->_recommend;
}

// [0x4f025c..0x4f0260]
- (void)setRecommend:(id)recommend {
    self->_recommend = recommend;
    return;
}

// [0x4f0260..0x4f0274]
- (id)title {
    return self->_title;
}

// [0x4f0274..0x4f0278]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x4f0278..0x4f028c]
- (id)segmented {
    return self->_segmented;
}

// [0x4f028c..0x4f0290]
- (void)setSegmented:(id)segmented {
    self->_segmented = segmented;
    return;
}

// [0x4f0290..0x4f02a4]
- (id)indicator {
    return self->_indicator;
}

// [0x4f02a4..0x4f02a8]
- (void)setIndicator:(id)indicator {
    self->_indicator = indicator;
    return;
}

// [0x4f02a8..0x4f02bc]
- (id)separator {
    return self->_separator;
}

// [0x4f02bc..0x4f02c0]
- (void)setSeparator:(id)separator {
    self->_separator = separator;
    return;
}


@end
