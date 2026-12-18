// ============================================================================
//  DKDanmakuImageState.mm
//  Subsystem : DK / Features
//  Hierarchy : DKDanmakuImageState : NSObject
//  Layout    : Binary Class @ 0x884fa8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 7 methods, 8 helper/hook funcs
//  Pref Keys : DYInsEnableDanmakuColor
//  Class Refs: AWEDanmakuDiggNumView, AWEDanmakuItemCommonView, DKDanmakuLabelState, NSAttributedString, NSDictionary, NSString, NSThread, UIColor (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2aa680..0x2aa710] // Refs: AWEDanmakuItemCommonView
DYVal hook_or_fn_0x2aa680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 superview];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDanmakuItemCommonView")) goto label_0x2aa6ec;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWEDanmakuItemCommonView"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x2aa6ec;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(diggNumView), arg2, arg3);
    if (!(r3 & 1)) goto label_0x2aa6f4;
    r4 = [(id)r1 diggNumView];
    goto label_0x2aa6f8;

label_0x2aa6ec: ;
    goto label_0x2aa6fc;

label_0x2aa6f4: ;
    return 0;

label_0x2aa6f8: ;
label_0x2aa6fc: ;
    return (DYVal)DYVal();
}

// [0x2aa710..0x2ab244] // Keys: DYInsEnableDanmakuColor | Refs: DKDanmakuImageState, DKDanmakuLabelState, NSAttributedString, NSDictionary
DYVal hook_or_fn_0x2aa710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125;
    DYVal local_0x80, local_0xc0, local_0xc8, local_0xd0;
    DYVal stack_chk_guard, v2, v3, v30, v4, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    r1 = [NSThread isMainThread];
    if (!arg0) goto label_0x2ab18c;
    if (!r1) goto label_0x2ab18c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be67, v30, arg3);
    r3 = [(id)r2 unsignedIntegerValue];
    if (r3) goto label_0x2ab18c;
    r4 = [(id)arg0 contentLabel];
    if (!r4) goto label_0x2ab188;
    r5 = hook_or_fn_0x2ab244(r4, 0x88be67, v30, arg3);
    if (r5 != arg0) goto label_0x2ab188;
    r6 = hook_or_fn_0x2ab300(r4, 0x88be67, v30, arg3);
    r7 = hook_or_fn_0x2ab30c(arg0, 0x88be67, v30, arg3);
    r8 = DKPrefBool(@"DYInsEnableDanmakuColor", 0x88be67, v30, arg3);
    if (!(r8 & 1)) goto label_0x2aa978;
    if (r6) goto label_0x2aa7ec;
    if (!arg1) goto label_0x2ab184;
    r9 = [DKDanmakuLabelState new];
    r10 = hook_or_fn_0x2ab4e0(r4, r9, v30, arg3);
    r11 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88be68, r9, 1);

label_0x2aa7ec: ;
    r12 = [(id)r9 nativeAttributed];
    if (r12) goto label_0x2aa8b0;
    r13 = [(id)r9 nativeText];
    r14 = [(id)r4 font];
    if (r14) goto label_0x2aa868;
    r15 = [UIFont systemFontOfSize:14];

label_0x2aa868: ;
    r16 = [NSDictionary dictionaryWithObjects:&local_0xc8 forKeys:&local_0xc0 count:1];
    r17 = [[NSAttributedString alloc] initWithString:((r13 == 0) ? @"" : r13) attributes:r16];
    if (r14) goto label_0x2aa8a4;
    r18 = [(id)r17 length];
    if (!r18) goto label_0x2ab178;
    r19 = hook_or_fn_0x02a9ec(r18, ((r13 == 0) ? @"" : r13), r16);
    r20 = hook_or_fn_0x2ab58c(r19, ((r13 == 0) ? @"" : r13), r16);
    r21 = [(id)r9 configuration];
    r22 = [(id)r21 isEqual:r20];
    if ((r22 & 1)) goto label_0x2aac1c;
    r23 = hook_or_fn_0x2ab624(r21, r20, r16);
    r24 = hook_or_fn_0x2ab680(r23, r20, r16);
    g_data_0x88e648 = (g_data_0x88e648 + 1);
    if (r19 hi 5) goto label_0x2aabc0;
    return ((0x2aa960 + (0x5c22dd[r19] << 2)))(r24, r20, r16);
    r25 = hook_or_fn_0x02ab94(r23, r20, r16);
    goto label_0x2aabd4;

label_0x2aa978: ;
    r26 = hook_or_fn_0x2ab380(arg0);
    r27 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88be68, 0, 1);
    r28 = [(id)r7 diggNumLabel];
    r29 = DY_SDK_CALL(objc_setAssociatedObject, r28, 0x88be68, 0, 1);
    r30 = [(id)r7 diggImageView];
    r31 = DY_SDK_CALL(objc_setAssociatedObject, r30, 0x88be69, 0, 1);
    goto label_0x2ab17c;
    r32 = hook_or_fn_0x02a81c(r24, 1, 0, 1);
    r33 = [r23[0xbe0] array];
    r34 = [((r32 == 0) ? @"#FF2C55,#25F4EE,#FE2C55" : r32) componentsSeparatedByString:@","];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x80 objects:&local_0xd0 count:16];
    if (!r35) goto label_0x2aaa94;

label_0x2aaa48: ;
    if ((*v8) == g_data_0x754aa8) goto label_0x2aaa58;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);

label_0x2aaa58: ;
    r37 = hook_or_fn_0x02ab94(v8[0]);
    r38 = [(id)r33 addObject:r37];
    if ((0 + 1) < r35) goto label_0x2aaa4c;
    r39 = [(id)r34 countByEnumeratingWithState:&local_0x80 objects:&local_0xd0 count:16];
    if (r39) goto label_0x2aaa48;
    goto label_0x2aabe8;
    r40 = hook_or_fn_0x02ac7c(r34, &local_0x80, &local_0xd0);
    r41 = hook_or_fn_0x02ac7c(r40, &local_0x80, &local_0xd0);
    r42 = hook_or_fn_0x02ac7c(r41, &local_0x80, &local_0xd0);
    r43 = [r37[0xc48] arrayWithObjects:&local_0xd0 count:3];
    goto label_0x2aab20;
    r44 = hook_or_fn_0x02ac7c(r41, &local_0xd0, 3);
    r45 = [r37[0xc48] arrayWithObjects:&local_0xd0 count:1];

label_0x2aab20: ;
    goto label_0x2aabe8;
    r46 = [@[@"#FF0000", @"#FF8000", @"#FFFF00", @"#00FF00", @"#00FFFF", @"#0000FF", @"#800080"] count];
    r47 = [@[@"#FF0000", @"#FF8000", @"#FFFF00", @"#00FF00", @"#00FFFF", @"#0000FF", @"#800080"] count];
    r48 = [r23[0xbe0] arrayWithCapacity:r47];
    r49 = [@[@"#FF0000", @"#FF8000", @"#FFFF00", @"#00FF00", @"#00FFFF", @"#0000FF", @"#800080"] count];
    if (0 >= r49) goto label_0x2aabb4;
    r50 = [@[@"#FF0000", @"#FF8000", @"#FFFF00", @"#00FF00", @"#00FFFF", @"#0000FF", @"#800080"] count];
    r51 = [@[@"#FF0000", @"#FF8000", @"#FFFF00", @"#00FF00", @"#00FFFF", @"#0000FF", @"#800080"] objectAtIndexedSubscript:r47];
    r52 = hook_or_fn_0x02aaf4(r51, r47);
    r53 = [(id)r48 addObject:r52];
    goto label_0x2aab60;

label_0x2aabb4: ;
    goto label_0x2aabf0;

label_0x2aabc0: ;
    r54 = [UIColor whiteColor];
    r55 = [r52[0xc48] arrayWithObjects:&local_0xd0 count:1];

label_0x2aabf0: ;
    r56 = [(id)r9 setPalette:r55];
    r57 = [(id)r9 setConfiguration:r20];

label_0x2aac1c: ;
    r58 = [(id)r17 boundingRectWithSize:3 options:0 context:v4];
    r59 = [(id)r4 bounds];
    r60 = [(id)r4 convertRect:arg0 toView:0];
    r61 = DY_SDK_CALL(CGRectGetMinX, r60, arg0, 0);
    if (!r7) goto label_0x2aac7c;
    r62 = [(id)r7 isHidden];
    if ((r62 & 1)) goto label_0x2aac7c;
    r63 = [(id)r7 alpha];
    if (1.79769e+308 <= 0.0) goto label_0x2aac7c;
    r64 = [(id)r7 bounds];
    r65 = DY_SDK_CALL(CGRectIsEmpty, r64, arg0, 0);
    if (!(r65 & 1)) goto label_0x2ab1a4;

label_0x2aac7c: ;

label_0x2aac84: ;

label_0x2aac98: ;
    if (!0) goto label_0x2aacb8;
    r66 = [0 bounds];
    r67 = [0 convertRect:arg0 toView:v3];
    goto label_0x2aacc4;

label_0x2aacb8: ;

label_0x2aacc4: ;
    if (!0) goto label_0x2aad14;
    r68 = DY_SDK_CALL(CGRectGetWidth);
    if ((1 & 1)) goto label_0x2aacf8;
    r69 = DY_SDK_CALL(CGRectGetMaxX, r68);

label_0x2aacf8: ;
    if (!0) goto label_0x2aad14;
    r70 = DY_SDK_CALL(CGRectGetMaxX);

label_0x2aad14: ;
    r71 = [(id)r4 traitCollection];
    r72 = [(id)r71 displayScale];
    if (d0 > 0.0) goto label_0x2aad58;
    r73 = UIScreen.mainScreen;
    r74 = [(id)r73 scale];
    goto label_0x2aad70;

label_0x2aad58: ;
    r75 = [(id)r4 traitCollection];
    r76 = [(id)r75 displayScale];

label_0x2aad70: ;
    r77 = [(id)r9 palette];
    r78 = DY_SDK_CALL(CGRectGetWidth, r77);
    r79 = hook_or_fn_0x2ab6e4(r4, r9, r77, r20);
    if ((1 & 1)) goto label_0x2aae88;
    r80 = hook_or_fn_0x2ab300(0, r9, r77, r20);
    if (r80) goto label_0x2aae18;
    r81 = [DKDanmakuLabelState new];
    r82 = hook_or_fn_0x2ab4e0(0, r81, r77, r20);
    r83 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88be68, r81, 1);

label_0x2aae18: ;
    r84 = [(id)r9 palette];
    r85 = DY_SDK_CALL(CGRectGetMinX, r84);
    r86 = DY_SDK_CALL(CGRectGetWidth, r85);
    r87 = hook_or_fn_0x2ab6e4(0, r81, r84, r20);

label_0x2aae88: ;
    if (!0) goto label_0x2ab16c;
    r88 = [(id)r9 palette];
    r89 = DY_SDK_CALL(CGRectGetMinX, r88);
    r90 = DY_SDK_CALL(CGRectGetWidth, r89);
    r91 = [0 image];
    if (d8 ls 0.0) goto label_0x2ab158;
    if (!r91) goto label_0x2ab158;
    r92 = DY_SDK_CALL(objc_getAssociatedObject, 0, 0x88be69);
    if (r92) goto label_0x2aaf40;
    r93 = [DKDanmakuImageState new];
    r94 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88be69, r93, 1);

label_0x2aaf40: ;
    r95 = [NSString stringWithFormat:@"%@/%.4f/%.4f/%.4f/%.2f"];
    r96 = [0 image];
    r97 = [(id)r93 appliedImage];
    if (r96 == r97) goto label_0x2aafa4;
    goto label_0x2aafd8;

label_0x2aafa4: ;
    r98 = [(id)r93 renderKey];
    r99 = [(id)r98 isEqual:r88];
    if ((r99 & 1)) goto label_0x2ab148;

label_0x2aafd8: ;
    r100 = [0 image];
    r101 = [(id)r93 appliedImage];
    if (r100 == r101) goto label_0x2ab024;
    r102 = [0 image];
    r103 = [(id)r93 setNativeImage:r102];

label_0x2ab024: ;
    r104 = [(id)r93 nativeImage];
    r105 = [(id)r104 size];
    if (d0 ls 0.0) goto label_0x2ab144;
    r106 = [(id)r104 size];
    if (d1 ls 0.0) goto label_0x2ab144;
    r107 = [UIGraphicsImageRendererFormat defaultFormat];
    r108 = [(id)r104 scale];
    r109 = [(id)r107 setScale:v2];
    r110 = [(id)r104 size];
    r111 = [[UIGraphicsImageRenderer alloc] initWithSize:r107 format:v3];
    r112 = [(id)r111 imageWithActions:&local_0xd0];
    r113 = [(id)r112 imageWithRenderingMode:1];
    r114 = [(id)r93 setAppliedImage:r113];
    r115 = [(id)r93 setRenderKey:r95];
    r116 = [(id)r93 appliedImage];
    r117 = [0 setImage:r116];

label_0x2ab178: ;

label_0x2ab17c: ;
    if ((*stack_chk_guard) != v8) goto label_0x2ab240;
    return arg0;

label_0x2ab1a4: ;
    r118 = [(id)r7 diggNumLabel];
    r119 = [(id)r118 isHidden];
    if (!(r119 & 1)) goto label_0x2ab1c4;
    goto label_0x2ab1d8;

label_0x2ab1c4: ;
    r120 = [(id)r7 diggNumLabel];
    r121 = [(id)r7 diggImageView];
    r122 = [(id)r121 isHidden];
    if (!(r122 & 1)) goto label_0x2ab1fc;
    goto label_0x2ab210;

label_0x2ab1fc: ;
    r123 = [(id)r7 diggImageView];
    if (!r120) goto label_0x2ab238;
    r124 = [(id)r120 bounds];
    r125 = [(id)r120 convertRect:arg0 toView:v3];
    goto label_0x2aac98;

label_0x2ab238: ;
    goto label_0x2aac84;

label_0x2ab240: ;

label_0x2aa8a4: ;
label_0x2aa8b0: ;
label_0x2aaa4c: ;
label_0x2aaa94: ;
label_0x2aab60: ;
label_0x2aabd4: ;
label_0x2aabe8: ;
label_0x2ab144: ;
label_0x2ab148: ;
label_0x2ab158: ;
label_0x2ab16c: ;
label_0x2ab184: ;
label_0x2ab188: ;
label_0x2ab18c: ;
label_0x2ab1d8: ;
label_0x2ab210: ;
    return (DYVal)DYVal();
}

// [0x2ab244..0x2ab300] // Refs: AWEDanmakuDiggNumView, AWEDanmakuItemCommonView
DYVal hook_or_fn_0x2ab244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 superview];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDanmakuItemCommonView")) goto label_0x2ab29c;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWEDanmakuItemCommonView"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x2ab29c;
    r3 = [(id)r1 contentLabel];
    goto label_0x2ab2d4;

label_0x2ab29c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDanmakuDiggNumView")) goto label_0x2ab2d0;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWEDanmakuDiggNumView"));
    if (!(r4 & 1)) goto label_0x2ab2d0;
    r5 = [(id)r1 diggNumLabel];
    if (r5 == arg0) goto label_0x2ab2e8;

label_0x2ab2d0: ;
    return 0;

label_0x2ab2e8: ;
    r6 = hook_or_fn_0x2aa680(r1);
    goto label_0x2ab2d4;

label_0x2ab2d4: ;
    return (DYVal)DYVal();
}

// [0x2ab300..0x2ab30c]
DYVal hook_or_fn_0x2ab300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be68, arg2, arg3);
}

// [0x2ab30c..0x2ab380]
DYVal hook_or_fn_0x2ab30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(diggNumView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x2ab36c;
    r2 = [(id)arg0 diggNumView];
    if (!r2) goto label_0x2ab36c;
    r3 = hook_or_fn_0x2aa680(r2, @selector(diggNumView), arg2, arg3);
    goto label_0x2ab370;

label_0x2ab36c: ;
    return 0;

label_0x2ab370: ;
    return (DYVal)DYVal();
}

// [0x2ab380..0x2ab4e0]
DYVal hook_or_fn_0x2ab380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [(id)arg0 contentLabel];
    r2 = [(id)arg0 contentLabel];
    r3 = hook_or_fn_0x2ab300(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x2abc64(r1, r3, arg2, arg3);
    r5 = hook_or_fn_0x2ab30c(arg0, r3, arg2, arg3);
    r6 = [(id)r5 diggNumLabel];
    r7 = [(id)r5 diggNumLabel];
    r8 = hook_or_fn_0x2ab300(r7, r3, arg2, arg3);
    r9 = hook_or_fn_0x2abc64(r6, r8, arg2, arg3);
    r10 = [(id)r5 diggImageView];
    r11 = DY_SDK_CALL(objc_getAssociatedObject, r10, 0x88be69, arg2, arg3);
    r12 = [(id)r11 appliedImage];
    if (!r12) goto label_0x2ab4bc;
    r13 = [(id)r10 image];
    r14 = [(id)r11 appliedImage];
    if (r13 != r14) goto label_0x2ab4bc;
    r15 = [(id)r11 nativeImage];
    r16 = [(id)r10 setImage:r15];
    r17 = [(id)r11 setAppliedImage:0];
    r18 = [(id)r11 setRenderKey:0];
    return r5;

label_0x2ab4bc: ;
    return (DYVal)DYVal();
}

// [0x2ab4e0..0x2ab58c]
DYVal hook_or_fn_0x2ab4e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg0 attributedText];
    r2 = [(id)arg1 setNativeAttributed:r1];
    r3 = [(id)arg0 text];
    r4 = [(id)arg1 setNativeText:r3];
    r5 = [(id)arg0 textColor];
    r6 = [(id)arg1 setNativeColor:r5];
    r7 = [(id)arg0 strokeColor];
    r8 = [(id)arg1 setNativeStrokeColor:r7];
    r9 = [(id)arg0 strokeWidth];
    r10 = [(id)arg1 setNativeStrokeWidth:r7];
    return arg1;
}

// [0x2ab58c..0x2ab624] // Refs: NSString
DYVal hook_or_fn_0x2ab58c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    r1 = hook_or_fn_0x2ab624(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x2ab680(r1, v30, arg2, arg3);
    r3 = [NSString stringWithFormat:@"%ld/%@"];
    return r3;
}

#pragma mark - @implementation DKDanmakuImageState

@implementation DKDanmakuImageState

// [0x2aa618..0x2aa61c]
- (id)nativeImage {
    return self->_nativeImage;
}

// [0x2aa61c..0x2aa638]
- (void)setNativeImage:(id)nativeImage {
    self->_nativeImage = nativeImage;
    return;
}

// [0x2aa638..0x2aa63c]
- (id)appliedImage {
    return self->_appliedImage;
}

// [0x2aa63c..0x2aa658]
- (void)setAppliedImage:(id)appliedImage {
    self->_appliedImage = appliedImage;
    return;
}

// [0x2aa658..0x2aa65c]
- (id)renderKey {
    return self->_renderKey;
}

// [0x2aa65c..0x2aa660]
- (void)setRenderKey:(id)renderKey {
    self->_renderKey = renderKey;
    return;
}

// [0x2aa660..0x2aa680]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
