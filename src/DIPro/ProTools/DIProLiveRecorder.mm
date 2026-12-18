// ============================================================================
//  DIProLiveRecorder.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProLiveRecorder : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x883838 | Instance Size: 272 bytes
//  Members   : 32 ivars, 17 properties, 47 methods, 38 helper/hook funcs
//  Pref Keys : DYInsPro_FontManager, DYInsPro_LiveRecordQuality
//  Class Refs: AVAssetWriter, AVAssetWriterInput, DIProFontManagerVC, NSArray, NSCharacterSet, NSDate, NSDateFormatter, NSDictionary (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1e9f08..0x1e9fb8]
DYVal hook_or_fn_0x1e9f08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d8 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e9f44;
    goto label_0x1e9f6c;
    if (g_data_0x88be23 == 1) goto label_0x1e9f7c;

label_0x1e9f4c: ;
    r2 = (g_data_0x88dc80)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d8 <= 0.5) goto label_0x1e9f4c;
    if ((g_data_0x88b660 & 1)) goto label_0x1e9f4c;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dc80)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1e9f6c;

label_0x1e9f44: ;
label_0x1e9f6c: ;
label_0x1e9f7c: ;
    return (DYVal)DYVal();
}

// [0x1e9fb8..0x1ea068]
DYVal hook_or_fn_0x1e9fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d9 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1e9ff0;
    goto label_0x1ea014;
    if (g_data_0x88be23 == 1) goto label_0x1ea024;

label_0x1e9ff8: ;
    r2 = (g_data_0x88dc88)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d9 <= 0.5) goto label_0x1e9ff8;
    if ((g_data_0x88b660 & 1)) goto label_0x1e9ff8;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dc88)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1ea014;

label_0x1e9ff0: ;
label_0x1ea014: ;
label_0x1ea024: ;
    return (DYVal)DYVal();
}

// [0x1ea068..0x1ea124]
DYVal hook_or_fn_0x1ea068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    double d10 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x1ea0a4;
    goto label_0x1ea0cc;
    if (g_data_0x88be23 == 1) goto label_0x1ea0dc;

label_0x1ea0ac: ;
    r2 = (g_data_0x88dc90)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d10 <= 0.5) goto label_0x1ea0ac;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea0ac;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dc90)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1ea0cc;

label_0x1ea0a4: ;
label_0x1ea0cc: ;
label_0x1ea0dc: ;
    return (DYVal)DYVal();
}

// [0x1ea124..0x1ea1d4]
DYVal hook_or_fn_0x1ea124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d9 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea15c;
    goto label_0x1ea180;
    if (g_data_0x88be23 == 1) goto label_0x1ea190;

label_0x1ea164: ;
    r2 = (g_data_0x88dc98)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d9 <= 0.5) goto label_0x1ea164;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea164;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dc98)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1ea180;

label_0x1ea15c: ;
label_0x1ea180: ;
label_0x1ea190: ;
    return (DYVal)DYVal();
}

// [0x1ea1d4..0x1ea284]
DYVal hook_or_fn_0x1ea1d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d9 = 0.0;
    r1 = hook_or_fn_0x1e9930(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea20c;
    goto label_0x1ea230;
    if (g_data_0x88be23 == 1) goto label_0x1ea240;

label_0x1ea214: ;
    r2 = (g_data_0x88dca0)(arg0, r1);
    return r2;
    return (g_data_0x88b660)(0x88b660, r1);
    if (d9 <= 0.5) goto label_0x1ea214;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea214;
    g_data_0x88b660 = 1;
    r3 = (g_data_0x88dca0)(arg0, r2);
    g_data_0x88b660 = 0;
    goto label_0x1ea230;

label_0x1ea20c: ;
label_0x1ea230: ;
label_0x1ea240: ;
    return (DYVal)DYVal();
}

// [0x1ea284..0x1ea328]
DYVal hook_or_fn_0x1ea284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = (g_data_0x88dca8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea2c4;
    r2 = DYMsg(r1, @selector(pointSize));
    r3 = hook_or_fn_0x1e9930(r2, arg1, arg2, arg3);
    if (r3) goto label_0x1ea2d4;
    if (g_data_0x88be23 == 1) goto label_0x1ea2e4;
    return r1;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea2cc;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea2cc;
    r4 = DYMsg(r1, @selector(pointSize));
    if (d0 <= 0.5) goto label_0x1ea2cc;
    g_data_0x88b660 = 1;
    r5 = DYMsg(r1, @selector(pointSize));
    r6 = DYMsg(r1, @selector(fontWithSize:), arg2);
    g_data_0x88b660 = 0;
    goto label_0x1ea2d4;

label_0x1ea2c4: ;
label_0x1ea2cc: ;
label_0x1ea2d4: ;
label_0x1ea2e4: ;
    return (DYVal)DYVal();
}

// [0x1ea328..0x1ea3cc]
DYVal hook_or_fn_0x1ea328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = (g_data_0x88dcb0)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea368;
    r2 = DYMsg(r1, @selector(pointSize));
    r3 = hook_or_fn_0x1e9930(r2, arg1, arg2, arg3);
    if (r3) goto label_0x1ea378;
    if (g_data_0x88be23 == 1) goto label_0x1ea388;
    return r1;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea370;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea370;
    r4 = DYMsg(r1, @selector(pointSize));
    if (d0 <= 0.5) goto label_0x1ea370;
    g_data_0x88b660 = 1;
    r5 = DYMsg(r1, @selector(pointSize));
    r6 = DYMsg(r1, @selector(fontWithSize:), arg2);
    g_data_0x88b660 = 0;
    goto label_0x1ea378;

label_0x1ea368: ;
label_0x1ea370: ;
label_0x1ea378: ;
label_0x1ea388: ;
    return (DYVal)DYVal();
}

// [0x1ea3cc..0x1ea49c]
DYVal hook_or_fn_0x1ea3cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d8 = 0.0;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (d8 <= 0.5) goto label_0x1ea438;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea438;
    if (!(g_data_0x88be22 & 1)) goto label_0x1ea430;
    r1 = hook_or_fn_0x1e98e0(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea430;
    r2 = hook_or_fn_0x1e9930(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1ea438;
    goto label_0x1ea458;
    if (g_data_0x88be23 == 1) goto label_0x1ea468;

label_0x1ea438: ;
    r3 = (g_data_0x88dcb8)(arg0, arg1, arg2);

label_0x1ea454: ;
    return v0;

label_0x1ea468: ;
    r4 = hook_or_fn_0x1e99a4(arg2);
    if ((r4 & 1)) goto label_0x1ea438;
    *v0 = 1;
    r5 = (g_data_0x88dcb8)(arg0, arg1, arg2);
    *v0 = 0;
    goto label_0x1ea454;

label_0x1ea430: ;
label_0x1ea458: ;
    return (DYVal)DYVal();
}

// [0x1ea49c..0x1ea5f4]
DYVal hook_or_fn_0x1ea49c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea4f0;

label_0x1ea4c0: ;
    r1 = (g_data_0x88dcc0)(arg0, arg1, arg2);
    return r1;
    return (g_data_0x88b660)(0x88b660, arg1, arg2);
    if (!arg2) goto label_0x1ea4c0;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea4c0;
    r2 = DYMsg(arg2, @selector(postscriptName));
    if (!r2) goto label_0x1ea524;
    goto label_0x1ea59c;

label_0x1ea524: ;
    r3 = DYMsg(arg2, @selector(fontAttributes));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), DYVal(UIFontDescriptorNameAttribute));
    if (!r4) goto label_0x1ea564;
    goto label_0x1ea594;

label_0x1ea564: ;
    r5 = DYMsg(arg2, @selector(fontAttributes));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), DYVal(UIFontDescriptorFamilyAttribute));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1ea5b4;
    r8 = hook_or_fn_0x1e98e0(r6, DYVal(UIFontDescriptorFamilyAttribute));
    if (!r8) goto label_0x1ea5ec;

label_0x1ea5b4: ;
    if (d8 > 0.5) goto label_0x1ea5cc;
    r9 = DYMsg(arg2, @selector(pointSize));

label_0x1ea5cc: ;
    if (d0 <= d1) goto label_0x1ea5ec;
    r10 = hook_or_fn_0x1e9930();
    if (!r10) goto label_0x1ea5ec;
    goto label_0x1ea4e0;
    goto label_0x1ea4c0;

label_0x1ea4e0: ;
label_0x1ea4f0: ;
label_0x1ea594: ;
label_0x1ea59c: ;
label_0x1ea5ec: ;
    return (DYVal)DYVal();
}

// [0x1ea5f4..0x1ea678]
DYVal hook_or_fn_0x1ea5f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea634;

label_0x1ea614: ;
    r1 = (g_data_0x88dcc8)(arg0, arg1);

label_0x1ea62c: ;
    return v0;
    return (g_data_0x88b660)(0x88b660);
    if ((g_data_0x88b660 & 1)) goto label_0x1ea614;
    r2 = DYMsg(arg0, @selector(fontName));
    r3 = hook_or_fn_0x1e98e0(r2);
    if (!r3) goto label_0x1ea614;
    r4 = hook_or_fn_0x1e9930(r2);
    if (!r4) goto label_0x1ea614;
    goto label_0x1ea62c;

label_0x1ea634: ;
    return (DYVal)DYVal();
}

// [0x1ea678..0x1ea6e8]
DYVal hook_or_fn_0x1ea678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea6ac;

label_0x1ea694: ;
    return (g_data_0x88dcd8)(arg0, arg1, arg2);

label_0x1ea6a0: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if (!arg2) goto label_0x1ea694;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea694;
    r1 = hook_or_fn_0x1e9814(arg2);
    if (!r1) goto label_0x1ea694;
    return (g_data_0x88dcd8)(arg0, arg1, r1);
    goto label_0x1ea6a0;

label_0x1ea6ac: ;
    return (DYVal)DYVal();
}

// [0x1ea6e8..0x1ea75c]
DYVal hook_or_fn_0x1ea6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea71c;

label_0x1ea704: ;
    return (g_data_0x88dce0)(arg0, arg1, arg2);

label_0x1ea710: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if ((g_data_0x88b660 & 1)) goto label_0x1ea704;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1ea704;
    r2 = hook_or_fn_0x1e9650(arg2);
    if (!r2) goto label_0x1ea704;
    return (g_data_0x88dce0)(arg0, arg1, r2);
    goto label_0x1ea710;

label_0x1ea71c: ;
    return (DYVal)DYVal();
}

// [0x1ea75c..0x1ea7cc]
DYVal hook_or_fn_0x1ea75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea790;

label_0x1ea778: ;
    return (g_data_0x88dcf0)(arg0, arg1, arg2);

label_0x1ea784: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if (!arg2) goto label_0x1ea778;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea778;
    r1 = hook_or_fn_0x1e9814(arg2);
    if (!r1) goto label_0x1ea778;
    return (g_data_0x88dcf0)(arg0, arg1, r1);
    goto label_0x1ea784;

label_0x1ea790: ;
    return (DYVal)DYVal();
}

// [0x1ea7cc..0x1ea83c]
DYVal hook_or_fn_0x1ea7cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea800;

label_0x1ea7e8: ;
    return (g_data_0x88dd00)(arg0, arg1, arg2);

label_0x1ea7f4: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if (!arg2) goto label_0x1ea7e8;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea7e8;
    r1 = hook_or_fn_0x1e9814(arg2);
    if (!r1) goto label_0x1ea7e8;
    return (g_data_0x88dd00)(arg0, arg1, r1);
    goto label_0x1ea7f4;

label_0x1ea800: ;
    return (DYVal)DYVal();
}

// [0x1ea83c..0x1ea8b0]
DYVal hook_or_fn_0x1ea83c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea870;

label_0x1ea858: ;
    return (g_data_0x88dd08)(arg0, arg1, arg2);

label_0x1ea864: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if ((g_data_0x88b660 & 1)) goto label_0x1ea858;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1ea858;
    r2 = hook_or_fn_0x1e9650(arg2);
    if (!r2) goto label_0x1ea858;
    return (g_data_0x88dd08)(arg0, arg1, r2);
    goto label_0x1ea864;

label_0x1ea870: ;
    return (DYVal)DYVal();
}

// [0x1ea8b0..0x1ea920]
DYVal hook_or_fn_0x1ea8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea8e4;

label_0x1ea8cc: ;
    return (g_data_0x88dd18)(arg0, arg1, arg2);

label_0x1ea8d8: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if (!arg2) goto label_0x1ea8cc;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea8cc;
    r1 = hook_or_fn_0x1e9814(arg2);
    if (!r1) goto label_0x1ea8cc;
    return (g_data_0x88dd18)(arg0, arg1, r1);
    goto label_0x1ea8d8;

label_0x1ea8e4: ;
    return (DYVal)DYVal();
}

// [0x1ea920..0x1ea994]
DYVal hook_or_fn_0x1ea920(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea954;

label_0x1ea93c: ;
    return (g_data_0x88dd20)(arg0, arg1, arg2);

label_0x1ea948: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if ((g_data_0x88b660 & 1)) goto label_0x1ea93c;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1ea93c;
    r2 = hook_or_fn_0x1e9650(arg2);
    if (!r2) goto label_0x1ea93c;
    return (g_data_0x88dd20)(arg0, arg1, r2);
    goto label_0x1ea948;

label_0x1ea954: ;
    return (DYVal)DYVal();
}

// [0x1ea994..0x1eaab8]
DYVal hook_or_fn_0x1ea994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if ((g_data_0x88be22 & 1)) goto label_0x1ea9cc;

label_0x1ea9b4: ;
    return (g_data_0x88dd28)(arg0, arg1, arg2);

label_0x1ea9c0: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if (!arg2) goto label_0x1ea9b4;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea9b4;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(text));
    if (!(r1 & 1)) goto label_0x1ea9b4;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(container));
    if (!(r2 & 1)) goto label_0x1ea9b4;
    r3 = DYMsg(arg2, @selector(text));
    r4 = hook_or_fn_0x1e9650(r3, @selector(container));
    if (!r4) goto label_0x1eaab0;
    r5 = DYMsg(arg2, @selector(container));
    if (!r5) goto label_0x1eaab0;
    r6 = DYMsg(arg2, @selector(class));
    r7 = DYCallSDK(objc_opt_respondsToSelector, r6, @selector(layoutWithContainer:text:));
    if (!(r7 & 1)) goto label_0x1eaab0;
    g_data_0x88b660 = 1;
    r8 = DYMsg(arg2, @selector(class));
    r9 = DYMsg(arg2, @selector(container));
    r10 = DYMsg(r8, @selector(layoutWithContainer:text:), r9, r4);
    g_data_0x88b660 = 0;
    if (!r10) goto label_0x1eaab0;
    r11 = (g_data_0x88dd28)(arg0, arg1, r10, r4);
    goto label_0x1ea9c0;
    goto label_0x1ea9b4;

label_0x1ea9cc: ;
label_0x1eaab0: ;
    return (DYVal)DYVal();
}

// [0x1eaab8..0x1eab2c]
DYVal hook_or_fn_0x1eaab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if ((g_data_0x88be22 & 1)) goto label_0x1eaaec;

label_0x1eaad4: ;
    return (g_data_0x88dd38)(arg0, arg1, arg2);

label_0x1eaae0: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if ((g_data_0x88b660 & 1)) goto label_0x1eaad4;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1eaad4;
    r2 = hook_or_fn_0x1e9650(arg2);
    if (!r2) goto label_0x1eaad4;
    return (g_data_0x88dd38)(arg0, arg1, r2);
    goto label_0x1eaae0;

label_0x1eaaec: ;
    return (DYVal)DYVal();
}

// [0x1eab2c..0x1eac90]
DYVal hook_or_fn_0x1eab2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal w1;
    if ((g_data_0x88be22 & 1)) goto label_0x1eab64;

label_0x1eab50: ;
    return (g_data_0x88dd40)(arg0, arg1, arg2);

label_0x1eab58: ;
    return arg2;
    return (g_data_0x88b660)(0x88b660);
    if (!arg2) goto label_0x1eab50;
    if ((g_data_0x88b660 & 1)) goto label_0x1eab50;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(text));
    if (!(r1 & 1)) goto label_0x1eab50;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(container));
    if (!(r2 & 1)) goto label_0x1eab50;
    r3 = DYMsg(arg2, @selector(valueForKey:), @"text");
    r4 = DYMsg(arg2, @selector(valueForKey:), @"container");
    r5 = hook_or_fn_0x1e9650(r3, @selector(container), @"container");
    r6 = DYCallSDK(NSSelectorFromString, @"layoutWithContainer:text:", @selector(container), @"container");
    if (!r5) goto label_0x1eac50;
    if (!r4) goto label_0x1eac50;
    r7 = DYMsg(arg2, @selector(class));
    r8 = DYCallSDK(objc_opt_respondsToSelector, r7, r6, @"container");
    if (!(r8 & 1)) goto label_0x1eac50;
    g_data_0x88b660 = 1;
    r9 = DYMsg(arg2, @selector(class));
    r10 = DYMsg(r9, r6, r4);
    g_data_0x88b660 = 0;
    if (!r10) goto label_0x1eac50;
    return (g_data_0x88dd40)(arg0, arg1, r10, r5);
    goto label_0x1eab58;

label_0x1eac5c: ;
    goto label_0x1eab50;
    goto label_0x1eac74;
    goto label_0x1eac74;
    goto label_0x1eac74;
    goto label_0x1eac74;

label_0x1eac74: ;
    if (w1 != 1) goto label_0x1eac8c;
    r11 = DYCallSDK(objc_begin_catch);
    g_data_0x88b660 = 0;
    r12 = DYCallSDK(objc_end_catch, r11);
    goto label_0x1eac5c;

label_0x1eac8c: ;
    r13 = __Unwind_Resume();

label_0x1eab64: ;
label_0x1eac50: ;
    return (DYVal)DYVal();
}

// [0x1eac90..0x1ead18] // GlobalBlock struct @ 0x741da8 | Keys: DYInsPro_FontManager | Refs: TKKSConfig
DYVal __global_block_invoke_0x1eac90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomFont));
    if (!r2) goto label_0x1eacd4;
    r3 = DYMsg(r1, @selector(customFontDisplayName));
    goto label_0x1eacdc;

label_0x1eacd4: ;

label_0x1eacdc: ;
    r4 = hook_or_fn_0x4c2740(@"DYInsPro_FontManager", @"字体管理", @"系统默认", __global_block_0x1ead18);
    return r4;
}

// [0x1ead18..0x1ead94] // GlobalBlock struct @ 0x741dc8 | Refs: DIProFontManagerVC, UINavigationController
DYVal __global_block_invoke_0x1ead18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DIProFontManagerVC"), @selector(new));
    r2 = DYMsg(arg2, @selector(navigationController));
    if (!r2) goto label_0x1ead68;
    r3 = DYMsg(arg2, @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x1ead80;

label_0x1ead68: ;
    r5 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r6 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r5, 1, 0);
    return arg2;

label_0x1ead80: ;
    return (DYVal)DYVal();
}

// [0x1ead94..0x1ead98] // GlobalBlock struct @ 0x741d88
DYVal __global_block_invoke_0x1ead94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1e9044(arg0, arg1, arg2, arg3);
}

// [0x1eadfc..0x1eae20]
DYVal hook_or_fn_0x1eadfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88dd48 = r1;
    return g_data_0x88dd48;
}

// [0x1ed3ac..0x1ed3b4]
DYVal hook_or_fn_0x1ed3ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(stopRecording));
}

// [0x1ed3b4..0x1ed7cc] // Refs: NSFileManager, NSURL
DYVal hook_or_fn_0x1ed3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x28, local_0x60;
    DYVal v8;
    r1 = DYMsg(arg0[0x20], @selector(rawHandle));
    r2 = DYMsg(r1, @selector(synchronizeFile));
    r3 = DYMsg(arg0[0x20], @selector(rawHandle));
    r4 = DYMsg(r3, @selector(closeFile));

label_0x1ed404: ;
    r5 = DYMsg(arg0[0x20], @selector(setRawHandle:), 0);
    r6 = DYMsg(arg0[0x20], @selector(mp4Path));
    r7 = DYMsg(arg0[0x20], @selector(flvPath));
    if (arg0[0x20][0x30] != 1) goto label_0x1ed474;
    goto label_0x1ed478;

label_0x1ed474: ;

label_0x1ed478: ;
    *(v8 + 0x18) = 0;
    *(arg0[0x20] + 0x20) = 0;
    *(arg0[0x20] + 0x28) = 0;
    *(arg0[0x20] + 0x30) = 0;
    if (!(0 & 1)) goto label_0x1ed5d0;
    if (!arg0[0x20][0x18]) goto label_0x1ed5d0;
    r8 = DYMsg(arg0[0x20][0x20], @selector(markAsFinished));
    if (!arg0[0x20][0x28]) goto label_0x1ed4d0;
    r9 = DYMsg(arg0[0x20][0x28], @selector(markAsFinished));

label_0x1ed4d0: ;
    r10 = DYCallSDK(dispatch_semaphore_create, 0);
    r11 = DYMsg(arg0[0x20][0x18], @selector(finishWritingWithCompletionHandler:), &local_0x28);
    r12 = DYCallSDK(dispatch_time, 0, 0x2540be400, &local_0x28);
    r13 = DYCallSDK(dispatch_semaphore_wait, r10, r12, &local_0x28);
    if (&local_0x60[0x18] != 1) goto label_0x1ed5c0;
    r14 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r15 = DYMsg(r14, @selector(attributesOfItemAtPath:error:), r6, 0);
    r16 = DYMsg(r15, @selector(fileSize));
    if (r16 < 0x401) goto label_0x1ed5c0;
    r17 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r18 = DYMsg(r17, @selector(removeItemAtPath:error:), r7, 0);
    r19 = __Block_object_dispose(&local_0x60, 8, r7, 0);

label_0x1ed5d0: ;
    r20 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r21 = DYMsg(r20, @selector(attributesOfItemAtPath:error:), r6, 0);
    r22 = DYMsg(r21, @selector(fileSize));
    if (r22 > 0x3ff) goto label_0x1ed69c;
    r23 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r24 = DYMsg(r23, @selector(removeItemAtPath:error:), r6, 0);
    r25 = DYMsg(r6, @selector(length));
    if (!r25) goto label_0x1ed65c;
    r26 = DYMsg(r6, @selector(isEqualToString:), r6);
    if ((r26 & 1)) goto label_0x1ed65c;
    r27 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r28 = DYMsg(r27, @selector(removeItemAtPath:error:), r6, 0);
    r29 = DYMsg(r7, @selector(length));
    if (!r29) goto label_0x1ed68c;
    r30 = DYMsg(r7, @selector(isEqualToString:), r6);
    if ((r30 & 1)) goto label_0x1ed68c;
    r31 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r32 = DYMsg(r31, @selector(removeItemAtPath:error:), r7, 0);

label_0x1ed68c: ;
    r33 = hook_or_fn_0x1f7510(@"录制数据为空，未能生成视频（请换清晰度重试）");
    goto label_0x1ed78c;
    r34 = DYMsg(r6, @selector(length));
    if (!r34) goto label_0x1ed6d0;
    r35 = DYMsg(r6, @selector(isEqualToString:), r6);
    if ((r35 & 1)) goto label_0x1ed6d0;
    r36 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r37 = DYMsg(r36, @selector(removeItemAtPath:error:), r6, 0);
    r38 = DYMsg(r7, @selector(length));
    if (!r38) goto label_0x1ed700;
    r39 = DYMsg(r7, @selector(isEqualToString:), r6);
    if ((r39 & 1)) goto label_0x1ed700;
    r40 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r41 = DYMsg(r40, @selector(removeItemAtPath:error:), r7, 0);

label_0x1ed700: ;
    r42 = DYMsg(r6, @selector(pathExtension));
    r43 = DYMsg(r42, @selector(lowercaseString));
    r44 = DYMsg(r43, @selector(isEqualToString:), @"mp4");
    if ((r44 & 1)) goto label_0x1ed748;
    r45 = hook_or_fn_0x1f7510(@"该流未能封装为 MP4（已导出原始 FLV，相册不支持直接保存 FLV）", @"mp4");

label_0x1ed748: ;
    r46 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r6);
    r47 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, r6);
    return r6;
    r48 = __Block_object_dispose(&local_0x60, 8, r6);
    r49 = __Unwind_Resume(r6, 8, r6);
    if (8 != 1) goto label_0x1ed7b4;
    r50 = DYCallSDK(objc_begin_catch, r49, 8, r6);
    r51 = DYCallSDK(objc_end_catch, r50, 8, r6);
    goto label_0x1ed404;

label_0x1ed5c0: ;
label_0x1ed65c: ;
label_0x1ed69c: ;
label_0x1ed6d0: ;
label_0x1ed78c: ;
label_0x1ed7b4: ;
    return (DYVal)DYVal();
}

// [0x1ed7cc..0x1ed800]
DYVal hook_or_fn_0x1ed7cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(status));
    *(arg0[0x30][0x8] + 0x18) = (r1 == 2);
    return DYCallSDK(dispatch_semaphore_signal, arg0[0x28], arg1, arg2, arg3);
}

// [0x1ed800..0x1ed948] // Refs: NSArray, UIActivityViewController
DYVal hook_or_fn_0x1ed800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x1f79ac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x1ed930;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r3 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r2, 0);
    r4 = DYMsg(r3, @selector(popoverPresentationController));
    if (!r4) goto label_0x1ed928;
    r5 = DYMsg(r1, @selector(view));
    r6 = DYMsg(r3, @selector(popoverPresentationController));
    r7 = DYMsg(r6, @selector(setSourceView:), r5);
    r8 = DYMsg(r1, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetMidX, r9, v30, r5, 0);
    r11 = DYMsg(r1, @selector(view));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYCallSDK(CGRectGetMidY, r12, v30, r5, 0);
    r14 = DYMsg(r3, @selector(popoverPresentationController));
    r15 = DYMsg(r14, @selector(setSourceRect:), r5);
    r16 = DYMsg(r3, @selector(popoverPresentationController));
    r17 = DYMsg(r16, @selector(setPermittedArrowDirections:), 0);
    r18 = DYMsg(r1, @selector(presentViewController:animated:completion:), r3, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1ed944;
    return r1;

label_0x1ed944: ;

label_0x1ed928: ;
label_0x1ed930: ;
    return (DYVal)DYVal();
}

// [0x1ed948..0x1ed9a4] // Refs: NSFileManager
DYVal hook_or_fn_0x1ed948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(NSTemporaryDirectory, arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"DYinsLiveRecTmp");
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r2, 1, 0, 0);
    return r2;
}

// [0x1ed9a4..0x1eda7c] // Refs: NSString
DYVal hook_or_fn_0x1ed9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(recording));
    if (!r1) goto label_0x1eda68;
    r2 = DYCallSDK(CACurrentMediaTime, *(arg0 + 0x20), v30, arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(startAt));
    r4 = DYMsg(*(arg0 + 0x20), @selector(bytes));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"● %02ld:%02ld %.1fM");
    r6 = DYMsg(*(arg0 + 0x20), @selector(statusLabel));
    r7 = DYMsg(r6, @selector(setText:), r5);
    return r5;

label_0x1eda68: ;
    return v0;
}

// [0x1eda7c..0x1edaec]
DYVal hook_or_fn_0x1eda7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg2, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x28), 1, &local_0x0);
    return (DYVal)DYVal();
}

// [0x1edaec..0x1edb08]
DYVal hook_or_fn_0x1edaec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4c51d4(v8, @"选择直播录制清晰度", @"优先 FLV 自动封装 MP4", arg3);
}

// [0x1edb08..0x1edb64]
DYVal hook_or_fn_0x1edb08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"url");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"label");
    r3 = DYMsg(*(arg0 + 0x28), @selector(startWithURL:label:), r1, r2);
    return *(arg0 + 0x28);
}

// [0x1edb64..0x1edce8]
DYVal hook_or_fn_0x1edb64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x1edccc;
    if (arg1 > 4) goto label_0x1edccc;
    r1 = DYMsg(@[@"roomModel", @"room", @"roomConfig", @"roomAisle", @"store", @"context"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x1edc64;

label_0x1edbc0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1edbd0;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"roomModel", @"room", @"roomConfig", @"roomAisle", @"store", @"context"]);
    r3 = hook_or_fn_0x1edce8(arg0, (*DYVal(v8))[0]);
    if (r3 == 0) goto label_0x1edc4c;
    r4 = hook_or_fn_0x1edce8(r3, @"streamURL");
    if (r4) goto label_0x1edc6c;
    r5 = hook_or_fn_0x1edce8(r3, @"roomID");
    if (r5) goto label_0x1edc6c;
    r6 = hook_or_fn_0x1edce8(r3, @"id_p");
    if (r6) goto label_0x1edc70;
    r7 = hook_or_fn_0x1edb64(r3, (arg1 + 1));
    if (r7) goto label_0x1edcc4;
    if ((0 + 1) < r1) goto label_0x1edbc4;
    r8 = DYMsg(@[@"roomModel", @"room", @"roomConfig", @"roomAisle", @"store", @"context"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r8) goto label_0x1edbc0;

label_0x1edc64: ;
    goto label_0x1edccc;

label_0x1edc6c: ;

label_0x1edc70: ;
    r9 = hook_or_fn_0x1edce8(r3, @"streamURL");
    if (!r9) goto label_0x1edc9c;
    goto label_0x1edcc8;

label_0x1edc9c: ;
    r10 = hook_or_fn_0x1edb64(r3, (arg1 + 1));
    goto label_0x1edcc8;

label_0x1edcc4: ;
    if (stack_chk_guard != v8) goto label_0x1edce4;
    return v0;

label_0x1edce4: ;

label_0x1edbc4: ;
label_0x1edbd0: ;
label_0x1edc4c: ;
label_0x1edcc8: ;
label_0x1edccc: ;
    return (DYVal)DYVal();
}

// [0x1edce8..0x1edd60]
DYVal hook_or_fn_0x1edce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x1edd44;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1edd44;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1edd44;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1edd48;
    if (r2 != 1) goto label_0x1edd5c;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1edd44: ;
    return 0;

label_0x1edd5c: ;
    r7 = __Unwind_Resume();

label_0x1edd48: ;
    return (DYVal)DYVal();
}

// [0x1edd60..0x1ee0bc] // Refs: NSArray, NSDictionary, NSJSONSerialization, NSString
DYVal hook_or_fn_0x1edd60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x30, local_0x60, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1ee098;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 < 16) goto label_0x1ee098;
    r4 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    if (!r4) goto label_0x1ee094;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r4, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x1ee090;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"data");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"data", 0);
    if (!(r10 & 1)) goto label_0x1ede54;
    r11 = DYMsg(r8, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0xd0);

label_0x1ede54: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r8, r12);
    if (!(r13 & 1)) goto label_0x1ee08c;
    r14 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r14) goto label_0x1ee07c;

label_0x1edea0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1edeb4;
    r15 = DYCallSDK(objc_enumerationMutation, r8);

label_0x1edeb4: ;
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r16);
    if (!(r17 & 1)) goto label_0x1ee064;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"stream_info");
    if (!r18) goto label_0x1edeec;
    goto label_0x1edf40;

label_0x1edeec: ;
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"stream_url");
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, ((r19 == 0) ? DYVal(v8[0] ) : DYVal(r19)), r20, @"stream_url");
    if (!(r21 & 1)) goto label_0x1ee05c;
    r22 = DYMsg(((r19 == 0) ? DYVal(v8[0] ) : DYVal(r19)), @selector(objectForKeyedSubscript:), @"flv_pull_url");
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"flv_pull_url");
    if (!(r24 & 1)) goto label_0x1edf94;
    r25 = DYMsg(((r19 == 0) ? DYVal(v8[0] ) : DYVal(r19)), @selector(objectForKeyedSubscript:), @"flv_pull_url");
    goto label_0x1edf98;

label_0x1edf94: ;
    r26 = DYMsg(0, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0x60);
    r27 = DYMsg(((r19 == 0) ? DYVal(v8[0] ) : DYVal(r19)), @selector(objectForKeyedSubscript:), @"hls_pull_url");
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"hls_pull_url");
    if (!(r29 & 1)) goto label_0x1ee004;
    r30 = hook_or_fn_0x1ee110(arg1, arg2, r27, 0);
    goto label_0x1ee04c;
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r27, r31, r27, 0);
    if (!(r32 & 1)) goto label_0x1ee04c;
    r33 = DYMsg(r27, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0x30);
    if ((0 + 1) < r14) goto label_0x1edea8;
    r34 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r34) goto label_0x1edea0;
    if (stack_chk_guard != 0x742028) goto label_0x1ee0b8;
    return r34;

label_0x1ee0b8: ;

label_0x1edea8: ;
label_0x1edf40: ;
label_0x1edf98: ;
label_0x1ee004: ;
label_0x1ee04c: ;
label_0x1ee05c: ;
label_0x1ee064: ;
label_0x1ee07c: ;
label_0x1ee08c: ;
label_0x1ee090: ;
label_0x1ee094: ;
label_0x1ee098: ;
    return (DYVal)DYVal();
}

// [0x1ee0bc..0x1ee110] // Refs: NSString
DYVal hook_or_fn_0x1ee0bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ee100;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1ee100;
    r5 = hook_or_fn_0x1eea0c(arg1, r3, arg2, arg3);
    r6 = hook_or_fn_0x1ee110(@selector(iconOnlyMode), arg0, arg2, r5);
    return arg1;

label_0x1ee100: ;
    return (DYVal)DYVal();
}

// [0x1ee110..0x1ee43c] // Refs: NSCharacterSet, NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x1ee110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x18, local_0x40;
    DYVal stack_chk_guard, v0;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ee41c;
    r3 = DYMsg(arg2, @selector(length));
    if (r3 < 12) goto label_0x1ee41c;
    r4 = DYMsg(arg2, @selector(stringByReplacingOccurrencesOfString:withString:), @"&amp;", @"&");
    r5 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), @"\\/", @"/");
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = DYMsg(r7, @selector(hasPrefix:), @"http");
    if (!r8) goto label_0x1ee418;
    r9 = DYMsg(arg1, @selector(containsObject:), r7);
    if ((r9 & 1)) goto label_0x1ee418;
    r10 = DYMsg(arg1, @selector(addObject:), r7);
    r11 = DYMsg(r7, @selector(lowercaseString));
    r12 = DYMsg(r11, @selector(containsString:), @".flv");
    r13 = DYMsg(r7, @selector(lowercaseString));
    r14 = DYMsg(r13, @selector(containsString:), @".m3u8");
    if (arg3) goto label_0x1ee2c0;
    r15 = DYMsg(r7, @selector(lowercaseString));
    r16 = DYMsg(r15, @selector(containsString:), @"_or4.");
    if (!(r16 & 1)) goto label_0x1ee258;
    goto label_0x1ee2bc;

label_0x1ee258: ;
    r17 = DYMsg(r15, @selector(containsString:), @"_uhd.");
    if (!(r17 & 1)) goto label_0x1ee270;
    goto label_0x1ee2bc;

label_0x1ee270: ;
    r18 = DYMsg(r15, @selector(containsString:), @"_hd.");
    if (!(r18 & 1)) goto label_0x1ee288;
    goto label_0x1ee2bc;

label_0x1ee288: ;
    r19 = DYMsg(r15, @selector(containsString:), @"_sd.");
    if (!(r19 & 1)) goto label_0x1ee2a0;
    goto label_0x1ee2bc;

label_0x1ee2a0: ;
    r20 = DYMsg(r15, @selector(containsString:), @"_ld.");

label_0x1ee2c0: ;
    if ((((r20 != 0) ? DYVal(5 ) : DYVal(3)) - 1) > 4) goto label_0x1ee308;
    goto label_0x1ee310;

label_0x1ee308: ;

label_0x1ee310: ;
    r21 = DYMsg(v0, @selector(stringWithFormat:), @"%@ · %@");
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((r20 != 0) ? DYVal(5 ) : DYVal(3)));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r14);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x18, 5);
    r26 = DYMsg(arg0, @selector(addObject:), r25);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1ee438;
    return arg0;

label_0x1ee438: ;

label_0x1ee2bc: ;
label_0x1ee418: ;
label_0x1ee41c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProLiveRecorder

@implementation DIProLiveRecorder

// [0x1ead98..0x1eadfc]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88dd50 != -1) goto label_0x1eadec;

label_0x1eadd4: ;
    return g_data_0x88dd48;

label_0x1eadec: ;
    r1 = DYCallSDK(dispatch_once, 0x88dd50, &local_0x8);
    goto label_0x1eadd4;
    return (id)DYVal();
}

// [0x1eae20..0x1eaec4]
- (void)resetMuxerState {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), 0x40000);
    *(self + 0x8) = r1;
    *(self + 0x10) = 0;
    *(self + 0x12) = 0;
    *(self + 0x18) = 0;
    *(self + 0x20) = 0;
    *(self + 0x28) = 0;
    *(self + 0x30) = 0;
    if (!self[0x38]) goto label_0x1eae74;
    r2 = DYCallSDK(CFRelease, self[0x38], 0x40000);
    *(self + 0x38) = 0;

label_0x1eae74: ;
    if (!self[0x40]) goto label_0x1eae84;
    r3 = DYCallSDK(CFRelease, self[0x40]);
    *(self + 0x40) = 0;

label_0x1eae84: ;
    *(self + 0x48) = 0x40e7700000000000;
    *(self + 0x60) = kCMTimeInvalid[0x10];
    *(self + 0x88) = 0;
    *(self + 0x90) = 0;
    *(self + 0x98) = 0;
    return;
}

// [0x1eaec4..0x1eb06c]
- (void)bindLiveVC:(id)bindLiveVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    if (!bindLiveVC) goto label_0x1eb054;
    r1 = DYMsg(self, @selector(setCurrentLiveVC:), bindLiveVC);
    r2 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r2) goto label_0x1eaf80;

label_0x1eaf14: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1eaf24;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"]);

label_0x1eaf24: ;
    r4 = hook_or_fn_0x1edce8(bindLiveVC, v8[0]);
    r5 = hook_or_fn_0x1eefd8(r4, v8[0]);
    r6 = DYMsg(r5, @selector(length));
    if (r6 < 6) goto label_0x1eaf64;
    r7 = DYMsg(r5, @selector(isEqualToString:), @"0");
    if (!r7) goto label_0x1eb03c;
    if ((0 + 1) < r2) goto label_0x1eaf18;
    r8 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r8) goto label_0x1eaf14;
    r9 = hook_or_fn_0x1edb64(bindLiveVC, 0, &local_0x40, (v29 - 0xe0));
    if (!r9) goto label_0x1eb038;
    if (r9 == bindLiveVC) goto label_0x1eb038;
    r10 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r10) goto label_0x1eb034;

label_0x1eafc8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1eafd8;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"]);

label_0x1eafd8: ;
    r12 = hook_or_fn_0x1edce8(r9, v8[0]);
    r13 = hook_or_fn_0x1eefd8(r12, v8[0]);
    r14 = DYMsg(r13, @selector(length));
    if (r14 < 6) goto label_0x1eb018;
    r15 = DYMsg(r13, @selector(isEqualToString:), @"0");
    if (!r15) goto label_0x1eb038;
    if ((0 + 1) < r10) goto label_0x1eafcc;
    r16 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r16) goto label_0x1eafc8;

label_0x1eb034: ;
    r17 = DYMsg(0, @selector(length));
    if (!r17) goto label_0x1eb050;
    r18 = DYMsg(self, @selector(setRoomID:), 0);
    if (stack_chk_guard != v8) goto label_0x1eb068;
    return;

label_0x1eb068: ;

label_0x1eaf18: ;
label_0x1eaf64: ;
label_0x1eaf80: ;
label_0x1eafcc: ;
label_0x1eb018: ;
label_0x1eb038: ;
label_0x1eb03c: ;
label_0x1eb050: ;
label_0x1eb054: ;
    return;
}

// [0x1eb06c..0x1eb0d0]
- (void)unbindLiveVC:(id)unbindLiveVC {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(currentLiveVC));
    if (r1 == unbindLiveVC) goto label_0x1eb0a8;
    return;

label_0x1eb0a8: ;
    r2 = DYMsg(self, @selector(recording));
    if (!r2) goto label_0x1eb0bc;
    r3 = DYMsg(self, @selector(stopRecording));
    DYMsg(self, @selector(setCurrentLiveVC:), 0);
    return;

label_0x1eb0bc: ;
    return;
}

// [0x1eb0d0..0x1eb0fc]
- (void)showStatusPill {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x1eb0fc..0x1eb128]
- (void)hideStatusPill {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x1eb128..0x1eb630]
- (void)toggleFromVC:(id)toggleFromVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x128, local_0x48, local_0x70, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v4, v8;
    if (!toggleFromVC) goto label_0x1eb154;
    r1 = DYMsg(self, @selector(bindLiveVC:), toggleFromVC);

label_0x1eb154: ;
    r2 = DYMsg(self, @selector(recording));
    if (!r2) goto label_0x1eb170;
    r3 = DYMsg(self, @selector(stopRecording));
    goto label_0x1eb5f4;

label_0x1eb170: ;
    if (!toggleFromVC) goto label_0x1eb184;
    goto label_0x1eb198;

label_0x1eb184: ;
    r4 = DYMsg(self, @selector(currentLiveVC));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r7 = hook_or_fn_0x1edb64(r4, 0);
    if (!r7) goto label_0x1eb498;
    r8 = hook_or_fn_0x1edce8(r7, @"streamURL");
    if (r8) goto label_0x1eb21c;
    r9 = hook_or_fn_0x1edce8(r7, @"streamUrl");
    if (!r9) goto label_0x1eb498;

label_0x1eb21c: ;
    r10 = hook_or_fn_0x1edce8(@"liveCoreSDKData");
    if (!r10) goto label_0x1eb24c;
    goto label_0x1eb268;

label_0x1eb24c: ;
    r11 = hook_or_fn_0x1edce8(v0, @"liveCoreSdkData");
    r12 = hook_or_fn_0x1edce8(r11, @"pullData");
    r13 = hook_or_fn_0x1edce8(r12, @"streamData");
    if (!r13) goto label_0x1eb2b0;
    goto label_0x1eb2cc;

label_0x1eb2b0: ;
    r14 = hook_or_fn_0x1edce8(v0, @"streamData");

label_0x1eb2cc: ;
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x1eb2f4;
    r17 = hook_or_fn_0x1edd60(r14, r5, r6);

label_0x1eb2f4: ;
    r18 = DYMsg(@[@"flvPullURL", @"flvPullUrl", @"hlsPullURLMap", @"resolutionName"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf8), 16);
    if (!r18) goto label_0x1eb3e0;

label_0x1eb338: ;

label_0x1eb33c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1eb34c;
    r19 = DYCallSDK(objc_enumerationMutation, @[@"flvPullURL", @"flvPullUrl", @"hlsPullURLMap", @"resolutionName"]);

label_0x1eb34c: ;
    r20 = hook_or_fn_0x1edce8(v0, v8[0]);
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x1eb3c0;
    r23 = DYMsg(r20, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0xb0);
    if ((0 + 1) < r18) goto label_0x1eb33c;
    r24 = DYMsg(@[@"flvPullURL", @"flvPullUrl", @"hlsPullURLMap", @"resolutionName"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf8), 16);
    if (r24) goto label_0x1eb338;
    r25 = DYMsg(@[@"rtmpPullURL", @"rtmpPullUrl", @"hlsPullURL", @"hlsPullUrl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x128, 16);
    if (!r25) goto label_0x1eb478;

label_0x1eb40c: ;
    if ((*DYVal(v8)) == g_data_0x742028) goto label_0x1eb41c;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"rtmpPullURL", @"rtmpPullUrl", @"hlsPullURL", @"hlsPullUrl"]);

label_0x1eb41c: ;
    r27 = hook_or_fn_0x1edce8(v0, v8[0]);
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x1eb458;
    r30 = hook_or_fn_0x1ee110(r5, r6, r27, 0);
    if ((0 + 1) < r25) goto label_0x1eb410;
    r31 = DYMsg(@[@"rtmpPullURL", @"rtmpPullUrl", @"hlsPullURL", @"hlsPullUrl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x128, 16);
    if (r31) goto label_0x1eb40c;

label_0x1eb478: ;
    r32 = DYMsg(r5, @selector(sortUsingComparator:), __global_block_0x1ee9b0);
    r33 = DYMsg(r5, @selector(count));
    if (!r33) goto label_0x1eb4bc;
    r34 = DYMsg(self, @selector(handleResolvedStreams:), r5);
    goto label_0x1eb5ec;

label_0x1eb4bc: ;
    r35 = DYMsg(self, @selector(roomID));
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x1eb5dc;
    r37 = hook_or_fn_0x1f7510(@"正在解析直播多清晰度流...");
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://webcast.amemv.com/douyin/webcast/reflow/%@");
    r39 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r38);
    r40 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r39, 1, v4);
    r41 = DYMsg(r40, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1", @"User-Agent");
    r42 = DYMsg(r40, @selector(setValue:forHTTPHeaderField:), @"https://www.douyin.com/", @"Referer");
    *(v29 - 0xf8) = /* weak */ self;
    r43 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r44 = DYMsg(r43, @selector(dataTaskWithRequest:completionHandler:), r40, &local_0x48);
    r45 = DYMsg(r44, @selector(resume));
    goto label_0x1eb5e8;

label_0x1eb5dc: ;
    r46 = hook_or_fn_0x1f7510(@"未获取到当前直播间信息，请重新进入直播间后重试");
    if (stack_chk_guard != v8) goto label_0x1eb60c;
    return;

label_0x1eb60c: ;
    goto label_0x1eb620;
    goto label_0x1eb62c;
    r47 = __Unwind_Resume((v29 - 0xf8));

label_0x1eb198: ;
label_0x1eb268: ;
label_0x1eb3c0: ;
label_0x1eb3e0: ;
label_0x1eb410: ;
label_0x1eb458: ;
label_0x1eb498: ;
label_0x1eb5e8: ;
label_0x1eb5ec: ;
label_0x1eb5f4: ;
label_0x1eb620: ;
label_0x1eb62c: ;
    return;
}

// [0x1eb630..0x1ebab8] // Keys: DYInsPro_LiveRecordQuality
- (void)handleResolvedStreams:(id)handleResolvedStreams {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x108, local_0x18, local_0x48, local_0x78, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(handleResolvedStreams, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf8), 16);
    if (!r2) goto label_0x1eb6e4;

label_0x1eb694: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1eb6a4;
    r3 = DYCallSDK(objc_enumerationMutation, handleResolvedStreams);

label_0x1eb6a4: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"isFLV");
    r5 = DYMsg(r4, @selector(boolValue));
    if (!r5) goto label_0x1eb6cc;
    r6 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r2) goto label_0x1eb698;
    r7 = DYMsg(handleResolvedStreams, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf8), 16);
    if (r7) goto label_0x1eb694;
    r8 = DYMsg(r1, @selector(count));
    if (!r8) goto label_0x1eb6fc;
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(integerForKey:), @"DYInsPro_LiveRecordQuality");
    if (r10 < 1) goto label_0x1eb864;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x108, 16);
    if (!r11) goto label_0x1eb7a8;

label_0x1eb754: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1eb764;
    r12 = DYCallSDK(objc_enumerationMutation, r1);

label_0x1eb764: ;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"rank");
    r14 = DYMsg(r13, @selector(integerValue));
    if ((r14 == r10)) goto label_0x1eb818;
    if ((0 + 1) < r11) goto label_0x1eb758;
    r15 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x108, 16);
    if (r15) goto label_0x1eb754;
    r16 = DYMsg(r1, @selector(firstObject));
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"url");
    r18 = DYMsg(r1, @selector(firstObject));
    r19 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"label");
    r20 = DYMsg(self, @selector(startWithURL:label:), r17, r19);
    goto label_0x1eba64;
    r21 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"url");
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"label");
    r23 = DYMsg(self, @selector(startWithURL:label:), r21, r22);
    goto label_0x1eba64;

label_0x1eb864: ;
    r24 = hook_or_fn_0x1f79ac();
    if (!r24) goto label_0x1eb9fc;
    *&local_0x78 = /* weak */ self;
    r25 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r26 = DYMsg(r1, @selector(count));
    if (0 >= r26) goto label_0x1eb970;
    r27 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"di_live_st_%lu");
    r29 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"label");
    r30 = hook_or_fn_0x4c2740(r28, r29, @"开始录制", &local_0x48);
    r31 = DYMsg(r25, @selector(addObject:), r30);
    goto label_0x1eb8ac;

label_0x1eb970: ;
    r32 = DYMsg(objc_getClass("UIViewController"), @selector(new));
    r33 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r32);
    r34 = DYMsg(r33, @selector(setModalPresentationStyle:), 1);
    r35 = DYMsg(r24, @selector(presentViewController:animated:completion:), r33, 1, &local_0x18);
    goto label_0x1eba64;

label_0x1eb9fc: ;
    r36 = DYMsg(r1, @selector(firstObject));
    r37 = DYMsg(r36, @selector(objectForKeyedSubscript:), @"url");
    r38 = DYMsg(r1, @selector(firstObject));
    r39 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"label");
    r40 = DYMsg(self, @selector(startWithURL:label:), r37, r39);

label_0x1eba64: ;
    if (stack_chk_guard != v8) goto label_0x1eba84;
    return;

label_0x1eba84: ;
    goto label_0x1ebaa4;
    goto label_0x1ebaa4;
    goto label_0x1ebaa4;
    goto label_0x1ebaa4;
    goto label_0x1ebaa8;

label_0x1ebaa4: ;
    goto label_0x1ebab4;
    r41 = __Unwind_Resume(&local_0x78);

label_0x1eb698: ;
label_0x1eb6cc: ;
label_0x1eb6e4: ;
label_0x1eb6fc: ;
label_0x1eb758: ;
label_0x1eb7a8: ;
label_0x1eb818: ;
label_0x1eb8ac: ;
label_0x1ebaa8: ;
label_0x1ebab4: ;
    return;
}

// [0x1ebab8..0x1ec058]
- (void)startWithURL:(id)uRL label:(id)label {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x38, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v3, v30, v4, v8;
    r1 = DYMsg(self, @selector(recording));
    if ((r1 & 1)) goto label_0x1ec020;
    r2 = DYMsg(uRL, @selector(length));
    if (!r2) goto label_0x1ec020;
    r3 = hook_or_fn_0x1ed948(r2, v30, uRL, label);
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(contentsOfDirectoryAtPath:error:), r3, 0);
    r6 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSinceNow:), r3);
    r7 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r7) goto label_0x1ebc38;

label_0x1ebb7c: ;
    if ((*DYVal(v8)) == g_data_0x5c1000) goto label_0x1ebb8c;
    r8 = DYCallSDK(objc_enumerationMutation, r5);

label_0x1ebb8c: ;
    r9 = DYMsg(r3, @selector(stringByAppendingPathComponent:), v8[0]);
    r10 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r11 = DYMsg(r10, @selector(attributesOfItemAtPath:error:), r9, 0);
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), DYVal(NSFileModificationDate));
    if (!r12) goto label_0x1ebbf8;
    r13 = DYMsg(r12, @selector(compare:), r6);
    if (r13 != -1) goto label_0x1ebc14;
    r14 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r15 = DYMsg(r14, @selector(removeItemAtPath:error:), r9, 0);
    if ((0 + 1) < r7) goto label_0x1ebb80;
    r16 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r16) goto label_0x1ebb7c;
    r17 = DYMsg(self, @selector(resetMuxerState));
    r18 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r19 = DYMsg(r18, @selector(setDateFormat:), @"yyyyMMdd_HHmmss");
    r20 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r21 = DYMsg(r18, @selector(stringFromDate:), r20);
    r22 = DYMsg(self, @selector(roomID));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x1ebcd0;
    r24 = DYMsg(self, @selector(roomID));
    goto label_0x1ebcd8;

label_0x1ebcd0: ;

label_0x1ebcd8: ;
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"live_%@_%@");
    if (((r23 == 0) & 1)) goto label_0x1ebd08;
    r26 = hook_or_fn_0x1ed948(r22, @"live_%@_%@");
    r27 = DYMsg(r26, @selector(stringByAppendingPathComponent:), r25);
    r28 = DYMsg(r27, @selector(stringByAppendingPathExtension:), @"mp4");
    r29 = DYMsg(self, @selector(setMp4Path:), r28);
    r30 = hook_or_fn_0x1ed948(r26, r28);
    r31 = DYMsg(r30, @selector(stringByAppendingPathComponent:), r25);
    r32 = DYMsg(r31, @selector(stringByAppendingPathExtension:), @"flv");
    r33 = DYMsg(self, @selector(setFlvPath:), r32);
    r34 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r35 = DYMsg(self, @selector(flvPath));
    r36 = DYMsg(r34, @selector(createFileAtPath:contents:attributes:), r35, 0, 0);
    r37 = DYMsg(self, @selector(flvPath));
    r38 = DYMsg(objc_getClass("NSFileHandle"), @selector(fileHandleForWritingAtPath:), r37);
    r39 = DYMsg(self, @selector(setRawHandle:), r38);
    r40 = DYMsg(self, @selector(setBytes:), 0);
    r41 = DYCallSDK(CACurrentMediaTime, r40, 0, 0);
    r42 = DYMsg(self, @selector(setStartAt:), 0);
    r43 = DYMsg(self, @selector(setRecording:), 1);
    r44 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), uRL);
    r45 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r44);
    r46 = DYMsg(r45, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)", @"User-Agent");
    r47 = DYMsg(r45, @selector(setValue:forHTTPHeaderField:), @"https://www.douyin.com/", @"Referer");
    r48 = DYMsg(r45, @selector(setTimeoutInterval:), @"https://www.douyin.com/");
    r49 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(defaultSessionConfiguration));
    r50 = DYMsg(r49, @selector(setTimeoutIntervalForRequest:), @"https://www.douyin.com/");
    r51 = DYMsg(r49, @selector(setTimeoutIntervalForResource:), @"https://www.douyin.com/");
    if (self[0xa0]) goto label_0x1ebeec;
    r52 = DYMsg(objc_getClass("NSOperationQueue"), @selector(new));
    *self = r52;
    r53 = DYMsg(DYVal(self), @selector(setMaxConcurrentOperationCount:), 1);

label_0x1ebeec: ;
    r54 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), r49, v3, v4);
    r55 = DYMsg(self, @selector(setSession:), r54);
    r56 = DYMsg(self, @selector(session));
    r57 = DYMsg(r56, @selector(dataTaskWithRequest:), r45);
    r58 = DYMsg(self, @selector(setTask:), r57);
    r59 = DYMsg(self, @selector(task));
    r60 = DYMsg(r59, @selector(resume));
    r61 = DYMsg(self, @selector(showStatusPill));
    *&local_0xa0 = /* weak */ self;
    r62 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x38, v4);
    r63 = DYMsg(self, @selector(setUiTimer:), r62);
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"开始录制（%@），点顶部红条停止");
    r65 = hook_or_fn_0x1f7510(r64, &local_0xa0, @"开始录制（%@），点顶部红条停止", &local_0x38);
    if (stack_chk_guard != ((label == 0) ? DYVal(@"直播流" ) : DYVal(label))) goto label_0x1ec038;
    return;

label_0x1ec038: ;
    goto label_0x1ec040;

label_0x1ec040: ;
    goto label_0x1ec054;
    r66 = __Unwind_Resume(&local_0xa0);

label_0x1ebb80: ;
label_0x1ebbf8: ;
label_0x1ebc14: ;
label_0x1ebc38: ;
label_0x1ebd08: ;
label_0x1ec020: ;
label_0x1ec054: ;
    return;
}

// [0x1ec058..0x1ec0f8]
- (void)stopRecording {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(recording));
    if (!r1) goto label_0x1ec0f0;
    *(self + 0x98) = 1;
    r2 = DYMsg(self, @selector(setRecording:), 0);
    r3 = DYMsg(self, @selector(uiTimer));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(self, @selector(setUiTimer:), 0);
    r6 = DYMsg(self, @selector(hideStatusPill));
    r7 = DYMsg(self, @selector(task));
    r8 = DYMsg(r7, @selector(cancel));
    r9 = DYMsg(self, @selector(setTask:), 0);
    r10 = DYMsg(self, @selector(session));
    r11 = DYMsg(r10, @selector(invalidateAndCancel));
    r12 = DYMsg(self, @selector(setSession:), 0);
    DYMsg(self, @selector(finalizeOutput));
    return;

label_0x1ec0f0: ;
    return;
}

// [0x1ec0f8..0x1ec174]
- (void)finalizeOutput {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!self[0xa0]) goto label_0x1ec148;
    r1 = DYMsg(self[0xa0], @selector(addOperationWithBlock:), &local_0x8);
    goto label_0x1ec164;
    r2 = DYCallSDK(dispatch_get_global_queue, 25, 0, &local_0x8);
    r3 = DYCallSDK(dispatch_async, r2, &local_0x8, &local_0x8);
    return;

label_0x1ec148: ;
label_0x1ec164: ;
    return;
}

// [0x1ec174..0x1ec210]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(recording));
    if (!r1) goto label_0x1ec1f0;
    r2 = DYMsg(didReceiveData, @selector(length));
    if (!r2) goto label_0x1ec1f0;
    r3 = DYMsg(didReceiveData, @selector(length));
    r4 = DYMsg(self, @selector(bytes));
    r5 = DYMsg(self, @selector(setBytes:), (r4 + r3));
    r6 = DYMsg(self, @selector(rawHandle));
    r7 = DYMsg(r6, @selector(writeData:), didReceiveData);

label_0x1ec1e0: ;
    if ((self[0x11] & 1)) goto label_0x1ec1f0;
    r8 = DYMsg(self, @selector(feedFLVBytes:), didReceiveData);
    return;
    r9 = DYCallSDK(objc_begin_catch, URLSession, didReceiveData);
    r10 = DYCallSDK(objc_end_catch, r9, didReceiveData);
    goto label_0x1ec1e0;

label_0x1ec1f0: ;
    return;
}

// [0x1ec210..0x1ec27c]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2;
    DYVal local_0x8;
    if ((self[0x98] & 1)) goto label_0x1ec268;
    r1 = DYMsg(self, @selector(recording));
    if (!r1) goto label_0x1ec268;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, URLSession, task);
    return;

label_0x1ec268: ;
    return;
}

// [0x1ec27c..0x1ec41c]
- (void)feedFLVBytes:(id)feedFLVBytes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, w21, w8;
    r1 = DYMsg(self[0x8], @selector(appendData:), feedFLVBytes);
    if (!(self[0x10] & 1)) goto label_0x1ec398;

label_0x1ec2a8: ;
    if ((self[0x12] & 1)) goto label_0x1ec2d8;
    r2 = DYMsg(self[0x8], @selector(length));
    if (r2 < 4) goto label_0x1ec3f4;
    r3 = DYMsg(self[0x8], @selector(replaceBytesInRange:withBytes:length:), 0, 4, 0);
    *(self + 0x12) = 1;
    r4 = DYMsg(self[0x8], @selector(length));
    if (r4 < 11) goto label_0x1ec3f4;
    r5 = DYMsg(self[0x8], @selector(bytes));
    r6 = DYMsg(self[0x8], @selector(length));
    if (r6 < (w21 + 15)) goto label_0x1ec3f4;
    r7 = DYMsg(self[0x8], @selector(subdataWithRange:), 11);
    r8 = DYMsg(self[0x8], @selector(replaceBytesInRange:withBytes:length:), 0, (w21 + 15), 0);
    if ((*DYVal(r5)) == 8) goto label_0x1ec384;
    if ((*DYVal(r5)) != 9) goto label_0x1ec390;
    r9 = DYMsg(self, @selector(handleVideoPayload:ts:), r7, (w21 + 15));
    goto label_0x1ec390;

label_0x1ec384: ;
    r10 = DYMsg(self, @selector(handleAudioPayload:ts:), r7, v3);
    goto label_0x1ec2d8;
    r11 = DYMsg(self[0x8], @selector(length));
    if (r11 < 9) goto label_0x1ec3f4;
    r12 = DYMsg(self[0x8], @selector(bytes));
    r13 = DYCallSDK(memcmp, r12, "FLV", 3);
    if (!r13) goto label_0x1ec3d0;
    *(self + 0x11) = 1;
    goto label_0x1ec3f4;

label_0x1ec3d0: ;
    r14 = DYMsg(self[0x8], @selector(length));
    if (r14 >= (((w8 - 0x401) < -0x3f8) ? 9 : w8)) goto label_0x1ec400;

label_0x1ec3f4: ;
    return;

label_0x1ec400: ;
    r15 = DYMsg(self[0x8], @selector(replaceBytesInRange:withBytes:length:), 0, (((w8 - 0x401) < -0x3f8) ? 9 : w8), 0);
    *(self + 0x10) = 1;
    goto label_0x1ec2a8;

label_0x1ec2d8: ;
label_0x1ec390: ;
label_0x1ec398: ;
    return;
}

// [0x1ec41c..0x1ec598]
- (void)setupWriterIfPossible {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    if ((self[0x30] & 1)) goto label_0x1ec440;
    if (!self[0x18]) goto label_0x1ec448;

label_0x1ec440: ;
    return;

label_0x1ec448: ;
    if (!self[0x38]) goto label_0x1ec440;
    if (self[0x40]) goto label_0x1ec464;
    if (self[0x90] < 8) goto label_0x1ec440;

label_0x1ec464: ;
    r1 = DYMsg(self, @selector(mp4Path));
    r2 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r1);
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(removeItemAtURL:error:), r2, 0);
    r5 = DYMsg(objc_getClass("AVAssetWriter"), @selector(assetWriterWithURL:fileType:error:), r2, DYVal(AVFileTypeMPEG4), 0);
    *(self + 0x18) = r5;
    if (!self[0x18]) goto label_0x1ec58c;
    r6 = DYMsg(self[0x18], @selector(setShouldOptimizeForNetworkUse:), 1);
    r7 = DYMsg(objc_getClass("AVAssetWriterInput"), @selector(assetWriterInputWithMediaType:outputSettings:sourceFormatHint:), DYVal(AVMediaTypeVideo), 0, self[0x38]);
    *(self + 0x20) = r7;
    r8 = DYMsg(self[0x20], @selector(setExpectsMediaDataInRealTime:), 1);
    r9 = DYMsg(r8, @selector(canAddInput:), 1);
    if (!r9) goto label_0x1ec528;
    r10 = DYMsg(r9, @selector(addInput:), 1);

label_0x1ec528: ;
    if (!self[0x40]) goto label_0x1ec578;
    r11 = DYMsg(objc_getClass("AVAssetWriterInput"), @selector(assetWriterInputWithMediaType:outputSettings:sourceFormatHint:), DYVal(AVMediaTypeAudio), 0, self[0x40]);
    *(self + 0x28) = r11;
    r12 = DYMsg(self[0x28], @selector(setExpectsMediaDataInRealTime:), 1);
    r13 = DYMsg(self[0x18], @selector(canAddInput:), self[0x28]);
    if (!r13) goto label_0x1ec578;
    r14 = DYMsg(self[0x18], @selector(addInput:), self[0x28]);

label_0x1ec578: ;
    r15 = DYMsg(self[0x18], @selector(startWriting));
    if (!r15) goto label_0x1ec58c;
    *(self + 0x30) = 1;

label_0x1ec58c: ;
    return;
}

// [0x1ec598..0x1ec734]
- (struct opaqueCMSampleBuffer *)makeSampleBuffer:(id)makeSampleBuffer duration:(void *)duration pts:(void *)pts dts:(void *)dts fmt:(struct opaqueCMFormatDescription *)fmt sync:(BOOL)sync {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v27, v29;
    if (!fmt) goto label_0x1ec64c;
    r1 = DYMsg(makeSampleBuffer, @selector(length));
    if (!r1) goto label_0x1ec64c;
    r2 = DYMsg(makeSampleBuffer, @selector(length));
    r3 = DYMsg(makeSampleBuffer, @selector(length));
    r4 = DYCallSDK(CMBlockBufferCreateWithMemoryBlock, DYVal(kCFAllocatorDefault), 0, r2, DYVal(kCFAllocatorDefault));
    if (r4) goto label_0x1ec650;
    if (!(v29 - 0x58)) goto label_0x1ec650;
    r5 = DYMsg(makeSampleBuffer, @selector(bytes));
    r6 = DYMsg(makeSampleBuffer, @selector(length));
    r7 = DYCallSDK(CMBlockBufferReplaceDataBytes, r5, v27, 0, r6);
    if (!r7) goto label_0x1ec66c;
    r8 = DYCallSDK(CFRelease, r7, v27, 0, r6);

label_0x1ec64c: ;
    return 0;

label_0x1ec66c: ;
    r9 = DYMsg(makeSampleBuffer, @selector(length));
    r10 = DYCallSDK(CMSampleBufferCreateReady, DYVal(kCFAllocatorDefault), fmt, 1);
    r11 = DYCallSDK(CFRelease, r10, fmt, 1);
    if (r10) goto label_0x1ec650;
    if (!r11) goto label_0x1ec650;
    if ((sync & 1)) goto label_0x1ec72c;
    r12 = DYCallSDK(CMSampleBufferGetSampleAttachmentsArray, r11, 1, fmt, 1);
    if (!r12) goto label_0x1ec72c;
    r13 = DYCallSDK(CFArrayGetCount, r12, 1, fmt, 1);
    if (r13 < 1) goto label_0x1ec72c;
    r14 = DYCallSDK(CFArrayGetValueAtIndex, r12, 0, fmt, 1);
    r15 = DYCallSDK(CFDictionarySetValue, r14, DYVal(kCMSampleAttachmentKey_NotSync), DYVal(kCFBooleanTrue), 1);

label_0x1ec72c: ;
    goto label_0x1ec650;

label_0x1ec650: ;
    return (struct opaqueCMSampleBuffer *)DYVal();
}

// [0x1ec734..0x1ec914]
- (void)configureAVCWithData:(id)data {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x48, local_0x8;
    DYVal stack_chk_guard, v3, w26;
    if (self[0x38]) goto label_0x1ec8fc;
    r1 = DYMsg(data, @selector(length));
    if (r1 < 7) goto label_0x1ec8fc;
    r2 = DYMsg(data, @selector(bytes));
    r3 = DYMsg(data, @selector(length));
    if ((*DYVal(r2)) != 1) goto label_0x1ec8fc;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x1ec7ac: ;
    if (0 > w26) goto label_0x1ec7f4;
    if ((v3 + (6 + 2)) > r3) goto label_0x1ec8f8;
    r5 = DYMsg(data, @selector(subdataWithRange:), (6 + 2));
    r6 = DYMsg(r4, @selector(addObject:), r5);
    goto label_0x1ec7ac;

label_0x1ec7f4: ;
    if ((v3 + (6 + 2)) >= r3) goto label_0x1ec8f8;

label_0x1ec808: ;
    if (0 > r2[(v3 + (6 + 2))]) goto label_0x1ec850;
    if ((v3 + (((v3 + (6 + 2)) + 1) + 2)) > r3) goto label_0x1ec8f8;
    r7 = DYMsg(data, @selector(subdataWithRange:), (((v3 + (6 + 2)) + 1) + 2));
    r8 = DYMsg(r4, @selector(addObject:), r7);
    goto label_0x1ec808;
    r9 = DYMsg(r4, @selector(count));
    if (r9 < 2) goto label_0x1ec8f8;
    r10 = DYMsg(r4, @selector(count));

label_0x1ec878: ;
    if (((r10 < 8) ? DYVal(r10 ) : DYVal(8)) == 0) goto label_0x1ec8c4;
    r11 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r12 = DYMsg(r11, @selector(bytes));
    (&local_0x48)[0] = r12;
    r13 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r13, @selector(length));
    (&local_0x8)[0] = r14;
    goto label_0x1ec878;

label_0x1ec8c4: ;
    r15 = DYCallSDK(CMVideoFormatDescriptionCreateFromH264ParameterSets, DYVal(kCFAllocatorDefault), ((r10 < 8) ? DYVal(r10 ) : DYVal(8)), &local_0x48, &local_0x8);
    if (r15) goto label_0x1ec8f8;
    if (!0) goto label_0x1ec8f8;
    *(self + 0x38) = 0;
    r16 = DYMsg(self, @selector(setupWriterIfPossible));
    if (stack_chk_guard != 0) goto label_0x1ec910;
    return;

label_0x1ec910: ;

label_0x1ec850: ;
label_0x1ec8f8: ;
label_0x1ec8fc: ;
    return;
}

// [0x1ec914..0x1ecafc]
- (void)configureHEVCWithData:(id)data {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x20, local_0x80;
    DYVal stack_chk_guard, v3, w9;
    if (self[0x38]) goto label_0x1ecae4;
    r1 = DYMsg(data, @selector(length));
    if (r1 < 23) goto label_0x1ecae4;
    r2 = DYMsg(data, @selector(bytes));
    r3 = DYMsg(data, @selector(length));
    if ((*DYVal(r2)) != 1) goto label_0x1ecae4;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x1ec998: ;
    if (w9 > r2[0x16]) goto label_0x1eca34;

label_0x1ec9d8: ;
    if ((r2 + 23) > 32) goto label_0x1eca24;
    if ((v3 + ((23 + 3) + 2)) > r3) goto label_0x1ecae0;
    if (!((r2 + 23) == 32)) goto label_0x1eca1c;
    r5 = DYMsg(data, @selector(subdataWithRange:), ((23 + 3) + 2));
    r6 = DYMsg(r4, @selector(addObject:), r5);

label_0x1eca1c: ;
    goto label_0x1ec9d8;

label_0x1eca24: ;
    goto label_0x1ec998;
    r7 = DYMsg(r4, @selector(count));
    if (r7 < 2) goto label_0x1ecae0;
    r8 = DYMsg(r4, @selector(count));

label_0x1eca5c: ;
    if (((r8 < 12) ? DYVal(r8 ) : DYVal(12)) == 0) goto label_0x1ecaa8;
    r9 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(bytes));
    (&local_0x80)[0] = r10;
    r11 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r12 = DYMsg(r11, @selector(length));
    (&local_0x20)[0] = r12;
    goto label_0x1eca5c;

label_0x1ecaa8: ;
    r13 = DYCallSDK(CMVideoFormatDescriptionCreateFromHEVCParameterSets, DYVal(kCFAllocatorDefault), ((r8 < 12) ? DYVal(r8 ) : DYVal(12)), &local_0x80, &local_0x20);
    if (r13) goto label_0x1ecae0;
    if (!0) goto label_0x1ecae0;
    *(self + 0x38) = 0;
    r14 = DYMsg(self, @selector(setupWriterIfPossible));
    if (stack_chk_guard != 0) goto label_0x1ecaf8;
    return;

label_0x1ecaf8: ;

label_0x1eca34: ;
label_0x1ecae0: ;
label_0x1ecae4: ;
    return;
}

// [0x1ecafc..0x1ecea0]
- (void)handleVideoPayload:(id)handleVideoPayload ts:(unsigned int)ts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x20, local_0x40;
    DYVal v0, v2, v29, v8, v9, w10, w25, w8;
    r1 = DYMsg(handleVideoPayload, @selector(bytes));
    r2 = DYMsg(handleVideoPayload, @selector(length));
    if (r2 < 5) goto label_0x1eccec;
    if ((((*DYVal(r1)) >> 31) & 1)) goto label_0x1ecb74;
    if (w25 == 5) goto label_0x1eccec;
    if (w8 != 12) goto label_0x1eccec;
    if (r1[0x1] == 1) goto label_0x1ecc10;
    if (r1[0x1]) goto label_0x1eccec;
    goto label_0x1ecbe8;

label_0x1ecb74: ;
    if (w25 == 5) goto label_0x1eccec;
    if (w10 == 0x31637668) goto label_0x1ecbac;
    if ((w10 != 0x31637661)) goto label_0x1eccec;

label_0x1ecbac: ;
    if (!w8) goto label_0x1ecbe8;
    if (w8 == 3) goto label_0x1ecc2c;
    if (w8 < 1) goto label_0x1eccec;
    goto label_0x1ecc34;

label_0x1ecbe8: ;
    if (w8 == 1) goto label_0x1eccec;
    r3 = DYMsg(handleVideoPayload, @selector(subdataWithRange:), 5);
    if (!(w10 == 0x31637668)) goto label_0x1ecce0;
    r4 = DYMsg(self, @selector(configureHEVCWithData:), r3);
    goto label_0x1ecce4;

label_0x1ecc10: ;
    goto label_0x1ecc30;

label_0x1ecc2c: ;

label_0x1ecc30: ;

label_0x1ecc34: ;
    if (w8 <= 1) goto label_0x1eccec;
    if ((self[0x30] & 1)) goto label_0x1ecc64;
    if (!self[0x38]) goto label_0x1eccec;
    *(self + 0x90) = (self[0x90] + 1);
    r5 = DYMsg(self, @selector(setupWriterIfPossible));
    if (self[0x30] != 1) goto label_0x1eccec;

label_0x1ecc64: ;
    if (!self[0x20]) goto label_0x1eccec;
    if (w25 == 1) goto label_0x1ecc7c;
    if (!(self[0x31] & 1)) goto label_0x1eccec;
    r6 = DYMsg(handleVideoPayload, @selector(subdataWithRange:), 5);
    r7 = DYMsg(r6, @selector(bytes));
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x1eccf8;

label_0x1eccb0: ;
    if ((v8 + 4) > r8) goto label_0x1ecd00;
    if (r7[v8] <= 0) goto label_0x1eccb0;
    goto label_0x1ecd0c;

label_0x1ecce0: ;
    r9 = DYMsg(v0, @selector(configureAVCWithData:), v2);

label_0x1ecce4: ;

label_0x1ecce8: ;
    return;

label_0x1eccf8: ;
    goto label_0x1ecd4c;

label_0x1ecd00: ;
    if (r8 == 4) goto label_0x1ecd44;

label_0x1ecd0c: ;
    r10 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), (r8 + 4));
    r11 = DYMsg(r10, @selector(appendBytes:length:), (v29 - 0x58), 4);
    r12 = DYMsg(r10, @selector(appendData:), r6);
    goto label_0x1ecd4c;
    r13 = DYMsg(r6, @selector(length));
    if (!r13) goto label_0x1ece98;
    if (self[0x88] != 1) goto label_0x1ecd74;
    goto label_0x1ecd88;

label_0x1ecd74: ;
    *(self + 0x80) = r3;
    *(self + 0x88) = 1;

label_0x1ecd88: ;
    if (self[0x88] > 1) goto label_0x1ece98;
    r14 = DYCallSDK(CMTimeMake, (v8 - v9), 1000);
    r15 = DYCallSDK(CMTimeMake, r14, 1000);
    if (!(self[0x5c] & 1)) goto label_0x1ecdf0;
    r16 = DYCallSDK(CMTimeCompare, &local_0x40, &local_0x20);
    if (r16 < 1) goto label_0x1ece98;

label_0x1ecdf0: ;
    r17 = DYMsg(self, @selector(makeSampleBuffer:duration:pts:dts:fmt:sync:), r6, &local_0x40, &local_0x20, &local_0x0, self[0x38], (w25 == 1));
    if (!r17) goto label_0x1ece98;
    if ((self[0x31] & 1)) goto label_0x1ece6c;
    *(self + 0x31) = 1;
    r18 = DYMsg(self[0x18], @selector(startSessionAtSourceTime:), &local_0x40);

label_0x1ece6c: ;
    r19 = DYMsg(self[0x20], @selector(isReadyForMoreMediaData));
    if (!r19) goto label_0x1ece94;
    r20 = DYMsg(self[0x20], @selector(appendSampleBuffer:), r17);
    if (!r20) goto label_0x1ece94;
    r21 = DYCallSDK(CFRelease, r17, r17);

label_0x1ece98: ;
    goto label_0x1ecce8;

label_0x1ecc7c: ;
label_0x1eccec: ;
label_0x1ecd44: ;
label_0x1ecd4c: ;
label_0x1ece94: ;
    return;
}

// [0x1ecea0..0x1ed23c]
- (void)handleAudioPayload:(id)handleAudioPayload ts:(unsigned int)ts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x20, local_0x40, local_0x58;
    DYVal cond, stack_chk_guard, v29, w8, w9;
    double d0 = 0.0;
    r1 = DYMsg(handleAudioPayload, @selector(bytes));
    r2 = DYMsg(handleAudioPayload, @selector(length));
    if (cond < 0) goto label_0x1ed214;
    if ((*DYVal(r1)) != 0xa0) goto label_0x1ed214;
    if (r1[0x1] == 1) goto label_0x1ecfb8;
    if (r1[0x1]) goto label_0x1ed214;
    if (r2 < 4) goto label_0x1ed214;
    if (self[0x40]) goto label_0x1ed214;
    r3 = DYMsg(handleAudioPayload, @selector(subdataWithRange:), 2);
    r4 = DYMsg(r3, @selector(bytes));
    if (r4[0x1] > 0x67f) goto label_0x1ecf68;
    if ((w9 - 13) < 3) goto label_0x1ecf68;

label_0x1ecf68: ;
    *(self + 0x48) = d0;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x1ecfb0;
    r6 = DYMsg(r3, @selector(length));
    if (r6 <= 64) goto label_0x1ed100;

label_0x1ecfb0: ;
    goto label_0x1ed1ac;
    if (self[0x30] != 1) goto label_0x1ed214;
    if (self[0x31] != 1) goto label_0x1ed214;
    if (self[0x88] != 1) goto label_0x1ed214;
    if (!self[0x28]) goto label_0x1ed214;
    if (!self[0x40]) goto label_0x1ed214;
    if (self[0x88] > 1) goto label_0x1ed214;
    r7 = DYCallSDK(CMTimeMake, (0 - self[0x80]), 1000);
    if (!(self[0x74] & 1)) goto label_0x1ed03c;
    r8 = DYCallSDK(CMTimeCompare, (v29 - 0x60), &local_0x40);
    if (r8 < 1) goto label_0x1ed214;

label_0x1ed03c: ;
    r9 = DYCallSDK(CMTimeMake, 1024, ((self[0x48] > 0.0) ? DYVal(w8 ) : DYVal(0xbb80)));
    r10 = DYMsg(handleAudioPayload, @selector(subdataWithRange:), 2);
    r11 = DYMsg(self, @selector(makeSampleBuffer:duration:pts:dts:fmt:sync:), r10, &local_0x40, &local_0x20, &local_0x0, self[0x40], 1);
    if (!r11) goto label_0x1ed214;
    r12 = DYMsg(self[0x28], @selector(isReadyForMoreMediaData));
    if (!r12) goto label_0x1ed0f8;
    r13 = DYMsg(self[0x28], @selector(appendSampleBuffer:), r11);
    if (!r13) goto label_0x1ed0f8;
    r14 = DYCallSDK(CFRelease, r11, ((self[0x48] > 0.0) ? DYVal(w8 ) : DYVal(0xbb80)), r11, &local_0x40);
    goto label_0x1ed214;
    r15 = DYMsg(r11, @selector(length));
    r16 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), 0x878002);
    r17 = DYMsg(r16, @selector(appendBytes:length:), &local_0x40, 5);
    r18 = DYMsg(r16, @selector(appendBytes:length:), (v29 - 0x60), 17);
    r19 = DYMsg(r16, @selector(appendData:), r11);
    r20 = DYMsg(r16, @selector(appendBytes:length:), &local_0x20, 3);
    r21 = DYMsg(r16, @selector(length));
    if (!r21) goto label_0x1ed20c;
    r22 = DYMsg(r16, @selector(length));
    r23 = DYMsg(r16, @selector(bytes));
    r24 = DYCallSDK(CMAudioFormatDescriptionCreate, DYVal(kCFAllocatorDefault), &local_0x58, 0, 0);
    if (r24) goto label_0x1ed20c;
    if (!kCFAllocatorDefault) goto label_0x1ed20c;
    *(self + 0x40) = kCFAllocatorDefault;
    r25 = DYMsg(self, @selector(setupWriterIfPossible));
    if (stack_chk_guard != kCFAllocatorDefault) goto label_0x1ed238;
    return;

label_0x1ed238: ;

label_0x1ecfb8: ;
label_0x1ed0f8: ;
label_0x1ed100: ;
label_0x1ed1ac: ;
label_0x1ed20c: ;
label_0x1ed214: ;
    return;
}

// [0x1ed23c..0x1ed244]
- (BOOL)recording {
    return self->_recording;
}

// [0x1ed244..0x1ed24c]
- (void)setRecording:(BOOL)recording {
    self->_recording = recording;
    return;
}

// [0x1ed24c..0x1ed260]
- (id)currentLiveVC {
    return self->_currentLiveVC;
}

// [0x1ed260..0x1ed264]
- (void)setCurrentLiveVC:(id)currentLiveVC {
    self->_currentLiveVC = currentLiveVC;
    return;
}

// [0x1ed264..0x1ed268]
- (id)roomID {
    return self->_roomID;
}

// [0x1ed268..0x1ed26c]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x1ed26c..0x1ed270]
- (id)mp4Path {
    return self->_mp4Path;
}

// [0x1ed270..0x1ed274]
- (void)setMp4Path:(id)mp4Path {
    self->_mp4Path = mp4Path;
    return;
}

// [0x1ed274..0x1ed278]
- (id)flvPath {
    return self->_flvPath;
}

// [0x1ed278..0x1ed27c]
- (void)setFlvPath:(id)flvPath {
    self->_flvPath = flvPath;
    return;
}

// [0x1ed27c..0x1ed280]
- (id)rawHandle {
    return self->_rawHandle;
}

// [0x1ed280..0x1ed29c]
- (void)setRawHandle:(id)rawHandle {
    self->_rawHandle = rawHandle;
    return;
}

// [0x1ed29c..0x1ed2a0]
- (id)session {
    return self->_session;
}

// [0x1ed2a0..0x1ed2bc]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x1ed2bc..0x1ed2c0]
- (id)task {
    return self->_task;
}

// [0x1ed2c0..0x1ed2dc]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x1ed2dc..0x1ed2e0]
- (NSUInteger)bytes {
    return self->_bytes;
}

// [0x1ed2e0..0x1ed2e4]
- (void)setBytes:(NSUInteger)bytes {
    self->_bytes = bytes;
    return;
}

// [0x1ed2e4..0x1ed2e8]
- (double)startAt {
    return self->_startAt;
}

// [0x1ed2e8..0x1ed2ec]
- (void)setStartAt:(double)startAt {
    self->_startAt = startAt;
    return;
}

// [0x1ed2ec..0x1ed2f0]
- (id)statusPill {
    return self->_statusPill;
}

// [0x1ed2f0..0x1ed30c]
- (void)setStatusPill:(id)statusPill {
    self->_statusPill = statusPill;
    return;
}

// [0x1ed30c..0x1ed310]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x1ed310..0x1ed32c]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}

// [0x1ed32c..0x1ed330]
- (id)uiTimer {
    return self->_uiTimer;
}

// [0x1ed330..0x1ed350]
- (void)setUiTimer:(id)uiTimer {
    *(self + 0x108) = uiTimer;
    return;
}


@end
