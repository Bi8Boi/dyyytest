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
    r2 = [(id)r1 pointSize];
    r3 = hook_or_fn_0x1e9930(r2, arg1, arg2, arg3);
    if (r3) goto label_0x1ea2d4;
    if (g_data_0x88be23 == 1) goto label_0x1ea2e4;
    return r1;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea2cc;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea2cc;
    r4 = [(id)r1 pointSize];
    if (d0 <= 0.5) goto label_0x1ea2cc;
    g_data_0x88b660 = 1;
    r5 = [(id)r1 pointSize];
    r6 = [(id)r1 fontWithSize:arg2];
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
    r2 = [(id)r1 pointSize];
    r3 = hook_or_fn_0x1e9930(r2, arg1, arg2, arg3);
    if (r3) goto label_0x1ea378;
    if (g_data_0x88be23 == 1) goto label_0x1ea388;
    return r1;
    return (g_data_0x88b660)(0x88b660, arg1, arg2, arg3);
    if (!r1) goto label_0x1ea370;
    if ((g_data_0x88b660 & 1)) goto label_0x1ea370;
    r4 = [(id)r1 pointSize];
    if (d0 <= 0.5) goto label_0x1ea370;
    g_data_0x88b660 = 1;
    r5 = [(id)r1 pointSize];
    r6 = [(id)r1 fontWithSize:arg2];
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
    r2 = [(id)arg2 postscriptName];
    if (!r2) goto label_0x1ea524;
    goto label_0x1ea59c;

label_0x1ea524: ;
    r3 = [(id)arg2 fontAttributes];
    r4 = [(id)r3 objectForKeyedSubscript:(*UIFontDescriptorNameAttribute)];
    if (!r4) goto label_0x1ea564;
    goto label_0x1ea594;

label_0x1ea564: ;
    r5 = [(id)arg2 fontAttributes];
    r6 = [(id)r5 objectForKeyedSubscript:(*UIFontDescriptorFamilyAttribute)];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x1ea5b4;
    r8 = hook_or_fn_0x1e98e0(r6, (*UIFontDescriptorFamilyAttribute));
    if (!r8) goto label_0x1ea5ec;

label_0x1ea5b4: ;
    if (d8 > 0.5) goto label_0x1ea5cc;
    r9 = [(id)arg2 pointSize];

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
    r2 = [(id)arg0 fontName];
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
    r1 = [(id)arg2 length];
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
    r1 = [(id)arg2 length];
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
    r1 = [(id)arg2 length];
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
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(text));
    if (!(r1 & 1)) goto label_0x1ea9b4;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(container));
    if (!(r2 & 1)) goto label_0x1ea9b4;
    r3 = [(id)arg2 text];
    r4 = hook_or_fn_0x1e9650(r3, @selector(container));
    if (!r4) goto label_0x1eaab0;
    r5 = [(id)arg2 container];
    if (!r5) goto label_0x1eaab0;
    r6 = [(id)arg2 class];
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, @selector(layoutWithContainer:text:));
    if (!(r7 & 1)) goto label_0x1eaab0;
    g_data_0x88b660 = 1;
    r8 = [(id)arg2 class];
    r9 = [(id)arg2 container];
    r10 = [(id)r8 layoutWithContainer:r9 text:r4];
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
    r1 = [(id)arg2 length];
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
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(text));
    if (!(r1 & 1)) goto label_0x1eab50;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(container));
    if (!(r2 & 1)) goto label_0x1eab50;
    r3 = [(id)arg2 valueForKey:@"text"];
    r4 = [(id)arg2 valueForKey:@"container"];
    r5 = hook_or_fn_0x1e9650(r3, @selector(container), @"container");
    r6 = DY_SDK_CALL(NSSelectorFromString, @"layoutWithContainer:text:", @selector(container), @"container");
    if (!r5) goto label_0x1eac50;
    if (!r4) goto label_0x1eac50;
    r7 = [(id)arg2 class];
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r6, @"container");
    if (!(r8 & 1)) goto label_0x1eac50;
    g_data_0x88b660 = 1;
    r9 = [(id)arg2 class];
    r10 = objc_msgSend(r9, r6, r4);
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
    r11 = DY_SDK_CALL(objc_begin_catch);
    g_data_0x88b660 = 0;
    r12 = DY_SDK_CALL(objc_end_catch, r11);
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 hasCustomFont];
    if (!r2) goto label_0x1eacd4;
    r3 = [(id)r1 customFontDisplayName];
    goto label_0x1eacdc;

label_0x1eacd4: ;

label_0x1eacdc: ;
    r4 = hook_or_fn_0x4c2740(@"DYInsPro_FontManager", @"字体管理", @"系统默认", __global_block_0x1ead18);
    return r4;
}

// [0x1ead18..0x1ead94] // GlobalBlock struct @ 0x741dc8 | Refs: DIProFontManagerVC, UINavigationController
DYVal __global_block_invoke_0x1ead18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [DIProFontManagerVC new];
    r2 = [(id)arg2 navigationController];
    if (!r2) goto label_0x1ead68;
    r3 = [(id)arg2 navigationController];
    r4 = [(id)r3 pushViewController:r1 animated:1];
    goto label_0x1ead80;

label_0x1ead68: ;
    r5 = [[UINavigationController alloc] initWithRootViewController:r1];
    r6 = [(id)arg2 presentViewController:r5 animated:1 completion:0];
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
    r1 = [arg0[0x20] new];
    g_data_0x88dd48 = r1;
    return g_data_0x88dd48;
}

// [0x1ed3ac..0x1ed3b4]
DYVal hook_or_fn_0x1ed3ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] stopRecording];
}

// [0x1ed3b4..0x1ed7cc] // Refs: NSFileManager, NSURL
DYVal hook_or_fn_0x1ed3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x28, local_0x60;
    DYVal v8;
    r1 = [arg0[0x20] rawHandle];
    r2 = [(id)r1 synchronizeFile];
    r3 = [arg0[0x20] rawHandle];
    r4 = [(id)r3 closeFile];

label_0x1ed404: ;
    r5 = [arg0[0x20] setRawHandle:0];
    r6 = [arg0[0x20] mp4Path];
    r7 = [arg0[0x20] flvPath];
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
    r8 = [arg0[0x20][0x20] markAsFinished];
    if (!arg0[0x20][0x28]) goto label_0x1ed4d0;
    r9 = [arg0[0x20][0x28] markAsFinished];

label_0x1ed4d0: ;
    r10 = DY_SDK_CALL(dispatch_semaphore_create, 0);
    r11 = [arg0[0x20][0x18] finishWritingWithCompletionHandler:&local_0x28];
    r12 = DY_SDK_CALL(dispatch_time, 0, 0x2540be400, &local_0x28);
    r13 = DY_SDK_CALL(dispatch_semaphore_wait, r10, r12, &local_0x28);
    if (&local_0x60[0x18] != 1) goto label_0x1ed5c0;
    r14 = [NSFileManager defaultManager];
    r15 = [(id)r14 attributesOfItemAtPath:r6 error:0];
    r16 = [(id)r15 fileSize];
    if (r16 < 0x401) goto label_0x1ed5c0;
    r17 = [NSFileManager defaultManager];
    r18 = [(id)r17 removeItemAtPath:r7 error:0];
    r19 = __Block_object_dispose(&local_0x60, 8, r7, 0);

label_0x1ed5d0: ;
    r20 = [NSFileManager defaultManager];
    r21 = [(id)r20 attributesOfItemAtPath:r6 error:0];
    r22 = [(id)r21 fileSize];
    if (r22 hi 0x3ff) goto label_0x1ed69c;
    r23 = [NSFileManager defaultManager];
    r24 = [(id)r23 removeItemAtPath:r6 error:0];
    r25 = [(id)r6 length];
    if (!r25) goto label_0x1ed65c;
    r26 = [(id)r6 isEqualToString:r6];
    if ((r26 & 1)) goto label_0x1ed65c;
    r27 = [NSFileManager defaultManager];
    r28 = [(id)r27 removeItemAtPath:r6 error:0];
    r29 = [(id)r7 length];
    if (!r29) goto label_0x1ed68c;
    r30 = [(id)r7 isEqualToString:r6];
    if ((r30 & 1)) goto label_0x1ed68c;
    r31 = [NSFileManager defaultManager];
    r32 = [(id)r31 removeItemAtPath:r7 error:0];

label_0x1ed68c: ;
    r33 = hook_or_fn_0x1f7510(@"录制数据为空，未能生成视频（请换清晰度重试）");
    goto label_0x1ed78c;
    r34 = [(id)r6 length];
    if (!r34) goto label_0x1ed6d0;
    r35 = [(id)r6 isEqualToString:r6];
    if ((r35 & 1)) goto label_0x1ed6d0;
    r36 = [NSFileManager defaultManager];
    r37 = [(id)r36 removeItemAtPath:r6 error:0];
    r38 = [(id)r7 length];
    if (!r38) goto label_0x1ed700;
    r39 = [(id)r7 isEqualToString:r6];
    if ((r39 & 1)) goto label_0x1ed700;
    r40 = [NSFileManager defaultManager];
    r41 = [(id)r40 removeItemAtPath:r7 error:0];

label_0x1ed700: ;
    r42 = [(id)r6 pathExtension];
    r43 = [(id)r42 lowercaseString];
    r44 = [(id)r43 isEqualToString:@"mp4"];
    if ((r44 & 1)) goto label_0x1ed748;
    r45 = hook_or_fn_0x1f7510(@"该流未能封装为 MP4（已导出原始 FLV，相册不支持直接保存 FLV）", @"mp4");

label_0x1ed748: ;
    r46 = [NSURL fileURLWithPath:r6];
    r47 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, r6);
    return r6;
    r48 = __Block_object_dispose(&local_0x60, 8, r6);
    r49 = __Unwind_Resume(r6, 8, r6);
    if (8 != 1) goto label_0x1ed7b4;
    r50 = DY_SDK_CALL(objc_begin_catch, r49, 8, r6);
    r51 = DY_SDK_CALL(objc_end_catch, r50, 8, r6);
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
    r1 = [arg0[0x20] status];
    *(arg0[0x30][0x8] + 0x18) = (r1 == 2);
    return DY_SDK_CALL(dispatch_semaphore_signal, arg0[0x28], arg1, arg2, arg3);
}

// [0x1ed800..0x1ed948] // Refs: NSArray, UIActivityViewController
DYVal hook_or_fn_0x1ed800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x1f79ac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x1ed930;
    r2 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r3 = [[UIActivityViewController alloc] initWithActivityItems:r2 applicationActivities:0];
    r4 = [(id)r3 popoverPresentationController];
    if (!r4) goto label_0x1ed928;
    r5 = [(id)r1 view];
    r6 = [(id)r3 popoverPresentationController];
    r7 = [(id)r6 setSourceView:r5];
    r8 = [(id)r1 view];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetMidX, r9, v30, r5, 0);
    r11 = [(id)r1 view];
    r12 = [(id)r11 bounds];
    r13 = DY_SDK_CALL(CGRectGetMidY, r12, v30, r5, 0);
    r14 = [(id)r3 popoverPresentationController];
    r15 = [(id)r14 setSourceRect:r5];
    r16 = [(id)r3 popoverPresentationController];
    r17 = [(id)r16 setPermittedArrowDirections:0];
    r18 = [(id)r1 presentViewController:r3 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1ed944;
    return r1;

label_0x1ed944: ;

label_0x1ed928: ;
label_0x1ed930: ;
    return (DYVal)DYVal();
}

// [0x1ed948..0x1ed9a4] // Refs: NSFileManager
DYVal hook_or_fn_0x1ed948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(NSTemporaryDirectory, arg0, arg1, arg2, arg3);
    r2 = [(id)r1 stringByAppendingPathComponent:@"DYinsLiveRecTmp"];
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 createDirectoryAtPath:r2 withIntermediateDirectories:1 attributes:0 error:0];
    return r2;
}

// [0x1ed9a4..0x1eda7c] // Refs: NSString
DYVal hook_or_fn_0x1ed9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v30;
    r1 = [(id)*(arg0 + 0x20) recording];
    if (!r1) goto label_0x1eda68;
    r2 = DY_SDK_CALL(CACurrentMediaTime, *(arg0 + 0x20), v30, arg2, arg3);
    r3 = [(id)*(arg0 + 0x20) startAt];
    r4 = [(id)*(arg0 + 0x20) bytes];
    r5 = [NSString stringWithFormat:@"● %02ld:%02ld %.1fM"];
    r6 = [(id)*(arg0 + 0x20) statusLabel];
    r7 = [(id)r6 setText:r5];
    return r5;

label_0x1eda68: ;
    return v0;
}

// [0x1eda7c..0x1edaec]
DYVal hook_or_fn_0x1eda7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [(id)arg2 dismissViewControllerAnimated:1 completion:&local_0x0];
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
    r1 = [arg0[0x20] objectForKeyedSubscript:@"url"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"label"];
    r3 = [(id)*(arg0 + 0x28) startWithURL:r1 label:r2];
    return *(arg0 + 0x28);
}

// [0x1edb64..0x1edce8]
DYVal hook_or_fn_0x1edb64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x1edccc;
    if (arg1 hi 4) goto label_0x1edccc;
    r1 = [@[@"roomModel", @"room", @"roomConfig", @"roomAisle", @"store", @"context"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x1edc64;

label_0x1edbc0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1edbd0;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomModel", @"room", @"roomConfig", @"roomAisle", @"store", @"context"]);
    r3 = hook_or_fn_0x1edce8(arg0, (*v8)[0]);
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
    r8 = [@[@"roomModel", @"room", @"roomConfig", @"roomAisle", @"store", @"context"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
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
    if ((*stack_chk_guard) != v8) goto label_0x1edce4;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1edd44;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1edd44;
    r4 = [(id)arg0 valueForKey:arg1];
    goto label_0x1edd48;
    if (r2 != 1) goto label_0x1edd5c;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);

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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1ee098;
    r3 = [(id)arg0 length];
    if (r3 < 16) goto label_0x1ee098;
    r4 = [(id)arg0 dataUsingEncoding:4];
    if (!r4) goto label_0x1ee094;
    r5 = [NSJSONSerialization JSONObjectWithData:r4 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x1ee090;
    r8 = [(id)r5 objectForKeyedSubscript:@"data"];
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"data", 0);
    if (!(r10 & 1)) goto label_0x1ede54;
    r11 = [(id)r8 enumerateKeysAndObjectsUsingBlock:&local_0xd0];

label_0x1ede54: ;
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r12);
    if (!(r13 & 1)) goto label_0x1ee08c;
    r14 = [(id)r8 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (!r14) goto label_0x1ee07c;

label_0x1edea0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1edeb4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x1edeb4: ;
    r16 = [NSDictionary class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r16);
    if (!(r17 & 1)) goto label_0x1ee064;
    r18 = [v8[0] objectForKeyedSubscript:@"stream_info"];
    if (!r18) goto label_0x1edeec;
    goto label_0x1edf40;

label_0x1edeec: ;
    r19 = [v8[0] objectForKeyedSubscript:@"stream_url"];
    r20 = [NSDictionary class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r19 == 0) ? v8[0] : r19), r20, @"stream_url");
    if (!(r21 & 1)) goto label_0x1ee05c;
    r22 = [((r19 == 0) ? v8[0] : r19) objectForKeyedSubscript:@"flv_pull_url"];
    r23 = [NSDictionary class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"flv_pull_url");
    if (!(r24 & 1)) goto label_0x1edf94;
    r25 = [((r19 == 0) ? v8[0] : r19) objectForKeyedSubscript:@"flv_pull_url"];
    goto label_0x1edf98;

label_0x1edf94: ;
    r26 = [0 enumerateKeysAndObjectsUsingBlock:&local_0x60];
    r27 = [((r19 == 0) ? v8[0] : r19) objectForKeyedSubscript:@"hls_pull_url"];
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, @"hls_pull_url");
    if (!(r29 & 1)) goto label_0x1ee004;
    r30 = hook_or_fn_0x1ee110(arg1, arg2, r27, 0);
    goto label_0x1ee04c;
    r31 = [NSDictionary class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r31, r27, 0);
    if (!(r32 & 1)) goto label_0x1ee04c;
    r33 = [(id)r27 enumerateKeysAndObjectsUsingBlock:&local_0x30];
    if ((0 + 1) < r14) goto label_0x1edea8;
    r34 = [(id)r8 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (r34) goto label_0x1edea0;
    if ((*stack_chk_guard) != 0x742028) goto label_0x1ee0b8;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ee100;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1ee41c;
    r3 = [(id)arg2 length];
    if (r3 < 12) goto label_0x1ee41c;
    r4 = [(id)arg2 stringByReplacingOccurrencesOfString:@"&amp;" withString:@"&"];
    r5 = [(id)r4 stringByReplacingOccurrencesOfString:@"\\/" withString:@"/"];
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r5 stringByTrimmingCharactersInSet:r6];
    r8 = [(id)r7 hasPrefix:@"http"];
    if (!r8) goto label_0x1ee418;
    r9 = [(id)arg1 containsObject:r7];
    if ((r9 & 1)) goto label_0x1ee418;
    r10 = [(id)arg1 addObject:r7];
    r11 = [(id)r7 lowercaseString];
    r12 = [(id)r11 containsString:@".flv"];
    r13 = [(id)r7 lowercaseString];
    r14 = [(id)r13 containsString:@".m3u8"];
    if (arg3) goto label_0x1ee2c0;
    r15 = [(id)r7 lowercaseString];
    r16 = [(id)r15 containsString:@"_or4."];
    if (!(r16 & 1)) goto label_0x1ee258;
    goto label_0x1ee2bc;

label_0x1ee258: ;
    r17 = [(id)r15 containsString:@"_uhd."];
    if (!(r17 & 1)) goto label_0x1ee270;
    goto label_0x1ee2bc;

label_0x1ee270: ;
    r18 = [(id)r15 containsString:@"_hd."];
    if (!(r18 & 1)) goto label_0x1ee288;
    goto label_0x1ee2bc;

label_0x1ee288: ;
    r19 = [(id)r15 containsString:@"_sd."];
    if (!(r19 & 1)) goto label_0x1ee2a0;
    goto label_0x1ee2bc;

label_0x1ee2a0: ;
    r20 = [(id)r15 containsString:@"_ld."];

label_0x1ee2c0: ;
    if ((((r20 != 0) ? 5 : 3) - 1) hi 4) goto label_0x1ee308;
    goto label_0x1ee310;

label_0x1ee308: ;

label_0x1ee310: ;
    r21 = [(id)v0 stringWithFormat:@"%@ · %@"];
    r22 = [NSNumber numberWithInteger:((r20 != 0) ? 5 : 3)];
    r23 = [NSNumber numberWithBool:r12];
    r24 = [NSNumber numberWithInteger:r14];
    r25 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x18 count:5];
    r26 = [(id)arg0 addObject:r25];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1ee438;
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88dd50, &local_0x8);
    goto label_0x1eadd4;
    return (id)DYVal();
}

// [0x1eae20..0x1eaec4]
- (void)resetMuxerState {
    DYVal r1, r2, r3;
    r1 = [NSMutableData dataWithCapacity:0x40000];
    *(self + 0x8) = r1;
    *(self + 0x10) = 0;
    *(self + 0x12) = 0;
    *(self + 0x18) = 0;
    *(self + 0x20) = 0;
    *(self + 0x28) = 0;
    *(self + 0x30) = 0;
    if (!self[0x38]) goto label_0x1eae74;
    r2 = DY_SDK_CALL(CFRelease, self[0x38], 0x40000);
    *(self + 0x38) = 0;

label_0x1eae74: ;
    if (!self[0x40]) goto label_0x1eae84;
    r3 = DY_SDK_CALL(CFRelease, self[0x40]);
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
    r1 = [self setCurrentLiveVC:bindLiveVC];
    r2 = [@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x1eaf80;

label_0x1eaf14: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1eaf24;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"]);

label_0x1eaf24: ;
    r4 = hook_or_fn_0x1edce8(bindLiveVC, v8[0]);
    r5 = hook_or_fn_0x1eefd8(r4, v8[0]);
    r6 = [(id)r5 length];
    if (r6 < 6) goto label_0x1eaf64;
    r7 = [(id)r5 isEqualToString:@"0"];
    if (!r7) goto label_0x1eb03c;
    if ((0 + 1) < r2) goto label_0x1eaf18;
    r8 = [@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r8) goto label_0x1eaf14;
    r9 = hook_or_fn_0x1edb64(bindLiveVC, 0, &local_0x40, (v29 - 0xe0));
    if (!r9) goto label_0x1eb038;
    if (r9 == bindLiveVC) goto label_0x1eb038;
    r10 = [@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r10) goto label_0x1eb034;

label_0x1eafc8: ;
    if ((*v8) == (*v8)) goto label_0x1eafd8;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"]);

label_0x1eafd8: ;
    r12 = hook_or_fn_0x1edce8(r9, v8[0]);
    r13 = hook_or_fn_0x1eefd8(r12, v8[0]);
    r14 = [(id)r13 length];
    if (r14 < 6) goto label_0x1eb018;
    r15 = [(id)r13 isEqualToString:@"0"];
    if (!r15) goto label_0x1eb038;
    if ((0 + 1) < r10) goto label_0x1eafcc;
    r16 = [@[@"roomID", @"roomIdStr", @"roomId", @"id_p", @"idStr"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r16) goto label_0x1eafc8;

label_0x1eb034: ;
    r17 = [0 length];
    if (!r17) goto label_0x1eb050;
    r18 = [self setRoomID:0];
    if ((*stack_chk_guard) != v8) goto label_0x1eb068;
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
    r1 = [self currentLiveVC];
    if (r1 == unbindLiveVC) goto label_0x1eb0a8;
    return;

label_0x1eb0a8: ;
    r2 = [self recording];
    if (!r2) goto label_0x1eb0bc;
    r3 = [self stopRecording];
    [self setCurrentLiveVC:0];
    return;

label_0x1eb0bc: ;
    return;
}

// [0x1eb0d0..0x1eb0fc]
- (void)showStatusPill {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x1eb0fc..0x1eb128]
- (void)hideStatusPill {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = [self bindLiveVC:toggleFromVC];

label_0x1eb154: ;
    r2 = [self recording];
    if (!r2) goto label_0x1eb170;
    r3 = [self stopRecording];
    goto label_0x1eb5f4;

label_0x1eb170: ;
    if (!toggleFromVC) goto label_0x1eb184;
    goto label_0x1eb198;

label_0x1eb184: ;
    r4 = [self currentLiveVC];
    r5 = [NSMutableArray array];
    r6 = [NSMutableSet set];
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
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x1eb2f4;
    r17 = hook_or_fn_0x1edd60(r14, r5, r6);

label_0x1eb2f4: ;
    r18 = [@[@"flvPullURL", @"flvPullUrl", @"hlsPullURLMap", @"resolutionName"] countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xf8) count:16];
    if (!r18) goto label_0x1eb3e0;

label_0x1eb338: ;

label_0x1eb33c: ;
    if ((*v8) == (*v8)) goto label_0x1eb34c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, @[@"flvPullURL", @"flvPullUrl", @"hlsPullURLMap", @"resolutionName"]);

label_0x1eb34c: ;
    r20 = hook_or_fn_0x1edce8(v0, v8[0]);
    r21 = [NSDictionary class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x1eb3c0;
    r23 = [(id)r20 enumerateKeysAndObjectsUsingBlock:&local_0xb0];
    if ((0 + 1) < r18) goto label_0x1eb33c;
    r24 = [@[@"flvPullURL", @"flvPullUrl", @"hlsPullURLMap", @"resolutionName"] countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xf8) count:16];
    if (r24) goto label_0x1eb338;
    r25 = [@[@"rtmpPullURL", @"rtmpPullUrl", @"hlsPullURL", @"hlsPullUrl"] countByEnumeratingWithState:&local_0x70 objects:&local_0x128 count:16];
    if (!r25) goto label_0x1eb478;

label_0x1eb40c: ;
    if ((*v8) == g_data_0x742028) goto label_0x1eb41c;
    r26 = DY_SDK_CALL(objc_enumerationMutation, @[@"rtmpPullURL", @"rtmpPullUrl", @"hlsPullURL", @"hlsPullUrl"]);

label_0x1eb41c: ;
    r27 = hook_or_fn_0x1edce8(v0, v8[0]);
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x1eb458;
    r30 = hook_or_fn_0x1ee110(r5, r6, r27, 0);
    if ((0 + 1) < r25) goto label_0x1eb410;
    r31 = [@[@"rtmpPullURL", @"rtmpPullUrl", @"hlsPullURL", @"hlsPullUrl"] countByEnumeratingWithState:&local_0x70 objects:&local_0x128 count:16];
    if (r31) goto label_0x1eb40c;

label_0x1eb478: ;
    r32 = [(id)r5 sortUsingComparator:__global_block_0x1ee9b0];
    r33 = [(id)r5 count];
    if (!r33) goto label_0x1eb4bc;
    r34 = [self handleResolvedStreams:r5];
    goto label_0x1eb5ec;

label_0x1eb4bc: ;
    r35 = [self roomID];
    r36 = [(id)r35 length];
    if (!r36) goto label_0x1eb5dc;
    r37 = hook_or_fn_0x1f7510(@"正在解析直播多清晰度流...");
    r38 = [NSString stringWithFormat:@"https://webcast.amemv.com/douyin/webcast/reflow/%@"];
    r39 = [NSURL URLWithString:r38];
    r40 = [NSMutableURLRequest requestWithURL:r39 cachePolicy:1 timeoutInterval:v4];
    r41 = [(id)r40 setValue:@"Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1" forHTTPHeaderField:@"User-Agent"];
    r42 = [(id)r40 setValue:@"https://www.douyin.com/" forHTTPHeaderField:@"Referer"];
    *(v29 - 0xf8) = /* weak */ self;
    r43 = [NSURLSession sharedSession];
    r44 = [(id)r43 dataTaskWithRequest:r40 completionHandler:&local_0x48];
    r45 = [(id)r44 resume];
    goto label_0x1eb5e8;

label_0x1eb5dc: ;
    r46 = hook_or_fn_0x1f7510(@"未获取到当前直播间信息，请重新进入直播间后重试");
    if ((*stack_chk_guard) != v8) goto label_0x1eb60c;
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
    r1 = [NSMutableArray array];
    r2 = [handleResolvedStreams countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf8) count:16];
    if (!r2) goto label_0x1eb6e4;

label_0x1eb694: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1eb6a4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, handleResolvedStreams);

label_0x1eb6a4: ;
    r4 = [v8[0] objectForKeyedSubscript:@"isFLV"];
    r5 = [(id)r4 boolValue];
    if (!r5) goto label_0x1eb6cc;
    r6 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r2) goto label_0x1eb698;
    r7 = [handleResolvedStreams countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf8) count:16];
    if (r7) goto label_0x1eb694;
    r8 = [(id)r1 count];
    if (!r8) goto label_0x1eb6fc;
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 integerForKey:@"DYInsPro_LiveRecordQuality"];
    if (r10 < 1) goto label_0x1eb864;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x80 objects:&local_0x108 count:16];
    if (!r11) goto label_0x1eb7a8;

label_0x1eb754: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1eb764;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x1eb764: ;
    r13 = [v8[0] objectForKeyedSubscript:@"rank"];
    r14 = [(id)r13 integerValue];
    if ((r14 == r10)) goto label_0x1eb818;
    if ((0 + 1) < r11) goto label_0x1eb758;
    r15 = [(id)r1 countByEnumeratingWithState:&local_0x80 objects:&local_0x108 count:16];
    if (r15) goto label_0x1eb754;
    r16 = [(id)r1 firstObject];
    r17 = [(id)r16 objectForKeyedSubscript:@"url"];
    r18 = [(id)r1 firstObject];
    r19 = [(id)r18 objectForKeyedSubscript:@"label"];
    r20 = [self startWithURL:r17 label:r19];
    goto label_0x1eba64;
    r21 = [v8[0] objectForKeyedSubscript:@"url"];
    r22 = [v8[0] objectForKeyedSubscript:@"label"];
    r23 = [self startWithURL:r21 label:r22];
    goto label_0x1eba64;

label_0x1eb864: ;
    r24 = hook_or_fn_0x1f79ac();
    if (!r24) goto label_0x1eb9fc;
    *&local_0x78 = /* weak */ self;
    r25 = [NSMutableArray array];
    r26 = [(id)r1 count];
    if (0 >= r26) goto label_0x1eb970;
    r27 = [(id)r1 objectAtIndexedSubscript:0];
    r28 = [NSString stringWithFormat:@"di_live_st_%lu"];
    r29 = [(id)r27 objectForKeyedSubscript:@"label"];
    r30 = hook_or_fn_0x4c2740(r28, r29, @"开始录制", &local_0x48);
    r31 = [(id)r25 addObject:r30];
    goto label_0x1eb8ac;

label_0x1eb970: ;
    r32 = [UIViewController new];
    r33 = [[UINavigationController alloc] initWithRootViewController:r32];
    r34 = [(id)r33 setModalPresentationStyle:1];
    r35 = [(id)r24 presentViewController:r33 animated:1 completion:&local_0x18];
    goto label_0x1eba64;

label_0x1eb9fc: ;
    r36 = [(id)r1 firstObject];
    r37 = [(id)r36 objectForKeyedSubscript:@"url"];
    r38 = [(id)r1 firstObject];
    r39 = [(id)r38 objectForKeyedSubscript:@"label"];
    r40 = [self startWithURL:r37 label:r39];

label_0x1eba64: ;
    if ((*stack_chk_guard) != v8) goto label_0x1eba84;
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
    r1 = [self recording];
    if ((r1 & 1)) goto label_0x1ec020;
    r2 = uRL.length;
    if (!r2) goto label_0x1ec020;
    r3 = hook_or_fn_0x1ed948(r2, v30, uRL, label);
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 contentsOfDirectoryAtPath:r3 error:0];
    r6 = [NSDate dateWithTimeIntervalSinceNow:r3];
    r7 = [(id)r5 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r7) goto label_0x1ebc38;

label_0x1ebb7c: ;
    if ((*v8) == g_data_0x5c1000) goto label_0x1ebb8c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x1ebb8c: ;
    r9 = [(id)r3 stringByAppendingPathComponent:v8[0]];
    r10 = [NSFileManager defaultManager];
    r11 = [(id)r10 attributesOfItemAtPath:r9 error:0];
    r12 = [(id)r11 objectForKeyedSubscript:(*NSFileModificationDate)];
    if (!r12) goto label_0x1ebbf8;
    r13 = [(id)r12 compare:r6];
    if (r13 != -1) goto label_0x1ebc14;
    r14 = [NSFileManager defaultManager];
    r15 = [(id)r14 removeItemAtPath:r9 error:0];
    if ((0 + 1) < r7) goto label_0x1ebb80;
    r16 = [(id)r5 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r16) goto label_0x1ebb7c;
    r17 = [self resetMuxerState];
    r18 = [NSDateFormatter new];
    r19 = [(id)r18 setDateFormat:@"yyyyMMdd_HHmmss"];
    r20 = [NSDate date];
    r21 = [(id)r18 stringFromDate:r20];
    r22 = [self roomID];
    r23 = [(id)r22 length];
    if (!r23) goto label_0x1ebcd0;
    r24 = [self roomID];
    goto label_0x1ebcd8;

label_0x1ebcd0: ;

label_0x1ebcd8: ;
    r25 = [NSString stringWithFormat:@"live_%@_%@"];
    if (((r23 == 0) & 1)) goto label_0x1ebd08;
    r26 = hook_or_fn_0x1ed948(r22, @"live_%@_%@");
    r27 = [(id)r26 stringByAppendingPathComponent:r25];
    r28 = [(id)r27 stringByAppendingPathExtension:@"mp4"];
    r29 = [self setMp4Path:r28];
    r30 = hook_or_fn_0x1ed948(r26, r28);
    r31 = [(id)r30 stringByAppendingPathComponent:r25];
    r32 = [(id)r31 stringByAppendingPathExtension:@"flv"];
    r33 = [self setFlvPath:r32];
    r34 = [NSFileManager defaultManager];
    r35 = [self flvPath];
    r36 = [(id)r34 createFileAtPath:r35 contents:0 attributes:0];
    r37 = [self flvPath];
    r38 = [NSFileHandle fileHandleForWritingAtPath:r37];
    r39 = [self setRawHandle:r38];
    r40 = [self setBytes:0];
    r41 = DY_SDK_CALL(CACurrentMediaTime, r40, 0, 0);
    r42 = [self setStartAt:0];
    r43 = [self setRecording:1];
    r44 = [NSURL URLWithString:uRL];
    r45 = [NSMutableURLRequest requestWithURL:r44];
    r46 = [(id)r45 setValue:@"Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X)" forHTTPHeaderField:@"User-Agent"];
    r47 = [(id)r45 setValue:@"https://www.douyin.com/" forHTTPHeaderField:@"Referer"];
    r48 = [(id)r45 setTimeoutInterval:@"https://www.douyin.com/"];
    r49 = [NSURLSessionConfiguration defaultSessionConfiguration];
    r50 = [(id)r49 setTimeoutIntervalForRequest:@"https://www.douyin.com/"];
    r51 = [(id)r49 setTimeoutIntervalForResource:@"https://www.douyin.com/"];
    if (self[0xa0]) goto label_0x1ebeec;
    r52 = [NSOperationQueue new];
    *self = r52;
    r53 = [(*self) setMaxConcurrentOperationCount:1];

label_0x1ebeec: ;
    r54 = [NSURLSession sessionWithConfiguration:r49 delegate:v3 delegateQueue:v4];
    r55 = [self setSession:r54];
    r56 = [self session];
    r57 = [(id)r56 dataTaskWithRequest:r45];
    r58 = [self setTask:r57];
    r59 = [self task];
    r60 = [(id)r59 resume];
    r61 = [self showStatusPill];
    *&local_0xa0 = /* weak */ self;
    r62 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x38 block:v4];
    r63 = [self setUiTimer:r62];
    r64 = [NSString stringWithFormat:@"开始录制（%@），点顶部红条停止"];
    r65 = hook_or_fn_0x1f7510(r64, &local_0xa0, @"开始录制（%@），点顶部红条停止", &local_0x38);
    if ((*stack_chk_guard) != ((label == 0) ? @"直播流" : label)) goto label_0x1ec038;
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
    r1 = [self recording];
    if (!r1) goto label_0x1ec0f0;
    *(self + 0x98) = 1;
    r2 = [self setRecording:0];
    r3 = [self uiTimer];
    r4 = [(id)r3 invalidate];
    r5 = [self setUiTimer:0];
    r6 = [self hideStatusPill];
    r7 = [self task];
    r8 = [(id)r7 cancel];
    r9 = [self setTask:0];
    r10 = [self session];
    r11 = [(id)r10 invalidateAndCancel];
    r12 = [self setSession:0];
    [self finalizeOutput];
    return;

label_0x1ec0f0: ;
    return;
}

// [0x1ec0f8..0x1ec174]
- (void)finalizeOutput {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!self[0xa0]) goto label_0x1ec148;
    r1 = [self[0xa0] addOperationWithBlock:&local_0x8];
    goto label_0x1ec164;
    r2 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, &local_0x8);
    r3 = DY_SDK_CALL(dispatch_async, r2, &local_0x8, &local_0x8);
    return;

label_0x1ec148: ;
label_0x1ec164: ;
    return;
}

// [0x1ec174..0x1ec210]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self recording];
    if (!r1) goto label_0x1ec1f0;
    r2 = didReceiveData.length;
    if (!r2) goto label_0x1ec1f0;
    r3 = didReceiveData.length;
    r4 = [self bytes];
    r5 = [self setBytes:(r4 + r3)];
    r6 = [self rawHandle];
    r7 = [(id)r6 writeData:didReceiveData];

label_0x1ec1e0: ;
    if ((self[0x11] & 1)) goto label_0x1ec1f0;
    r8 = [self feedFLVBytes:didReceiveData];
    return;
    r9 = DY_SDK_CALL(objc_begin_catch, URLSession, didReceiveData);
    r10 = DY_SDK_CALL(objc_end_catch, r9, didReceiveData);
    goto label_0x1ec1e0;

label_0x1ec1f0: ;
    return;
}

// [0x1ec210..0x1ec27c]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2;
    DYVal local_0x8;
    if ((self[0x98] & 1)) goto label_0x1ec268;
    r1 = [self recording];
    if (!r1) goto label_0x1ec268;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, URLSession, task);
    return;

label_0x1ec268: ;
    return;
}

// [0x1ec27c..0x1ec41c]
- (void)feedFLVBytes:(id)feedFLVBytes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, w21, w8;
    r1 = [self[0x8] appendData:feedFLVBytes];
    if (!(self[0x10] & 1)) goto label_0x1ec398;

label_0x1ec2a8: ;
    if ((self[0x12] & 1)) goto label_0x1ec2d8;
    r2 = [self[0x8] length];
    if (r2 < 4) goto label_0x1ec3f4;
    r3 = [self[0x8] replaceBytesInRange:0 withBytes:4 length:0];
    *(self + 0x12) = 1;
    r4 = [self[0x8] length];
    if (r4 < 11) goto label_0x1ec3f4;
    r5 = [self[0x8] bytes];
    r6 = [self[0x8] length];
    if (r6 < (w21 + 15)) goto label_0x1ec3f4;
    r7 = [self[0x8] subdataWithRange:11];
    r8 = [self[0x8] replaceBytesInRange:0 withBytes:(w21 + 15) length:0];
    if ((*r5) == 8) goto label_0x1ec384;
    if ((*r5) != 9) goto label_0x1ec390;
    r9 = [self handleVideoPayload:r7 ts:(w21 + 15)];
    goto label_0x1ec390;

label_0x1ec384: ;
    r10 = [self handleAudioPayload:r7 ts:v3];
    goto label_0x1ec2d8;
    r11 = [self[0x8] length];
    if (r11 < 9) goto label_0x1ec3f4;
    r12 = [self[0x8] bytes];
    r13 = DY_SDK_CALL(memcmp, r12, "FLV", 3);
    if (!r13) goto label_0x1ec3d0;
    *(self + 0x11) = 1;
    goto label_0x1ec3f4;

label_0x1ec3d0: ;
    r14 = [self[0x8] length];
    if (r14 >= (((w8 - 0x401) < -0x3f8) ? 9 : w8)) goto label_0x1ec400;

label_0x1ec3f4: ;
    return;

label_0x1ec400: ;
    r15 = [self[0x8] replaceBytesInRange:0 withBytes:(((w8 - 0x401) < -0x3f8) ? 9 : w8) length:0];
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
    r1 = [self mp4Path];
    r2 = [NSURL fileURLWithPath:r1];
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 removeItemAtURL:r2 error:0];
    r5 = [AVAssetWriter assetWriterWithURL:r2 fileType:(*AVFileTypeMPEG4) error:0];
    *(self + 0x18) = r5;
    if (!self[0x18]) goto label_0x1ec58c;
    r6 = [self[0x18] setShouldOptimizeForNetworkUse:1];
    r7 = [AVAssetWriterInput assetWriterInputWithMediaType:(*AVMediaTypeVideo) outputSettings:0 sourceFormatHint:self[0x38]];
    *(self + 0x20) = r7;
    r8 = [self[0x20] setExpectsMediaDataInRealTime:1];
    r9 = [(id)r8 canAddInput:1];
    if (!r9) goto label_0x1ec528;
    r10 = [(id)r9 addInput:1];

label_0x1ec528: ;
    if (!self[0x40]) goto label_0x1ec578;
    r11 = [AVAssetWriterInput assetWriterInputWithMediaType:(*AVMediaTypeAudio) outputSettings:0 sourceFormatHint:self[0x40]];
    *(self + 0x28) = r11;
    r12 = [self[0x28] setExpectsMediaDataInRealTime:1];
    r13 = [self[0x18] canAddInput:self[0x28]];
    if (!r13) goto label_0x1ec578;
    r14 = [self[0x18] addInput:self[0x28]];

label_0x1ec578: ;
    r15 = [self[0x18] startWriting];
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
    r1 = makeSampleBuffer.length;
    if (!r1) goto label_0x1ec64c;
    r2 = makeSampleBuffer.length;
    r3 = makeSampleBuffer.length;
    r4 = DY_SDK_CALL(CMBlockBufferCreateWithMemoryBlock, (*kCFAllocatorDefault), 0, r2, (*kCFAllocatorDefault));
    if (r4) goto label_0x1ec650;
    if (!(v29 - 0x58)) goto label_0x1ec650;
    r5 = [makeSampleBuffer bytes];
    r6 = makeSampleBuffer.length;
    r7 = DY_SDK_CALL(CMBlockBufferReplaceDataBytes, r5, v27, 0, r6);
    if (!r7) goto label_0x1ec66c;
    r8 = DY_SDK_CALL(CFRelease, r7, v27, 0, r6);

label_0x1ec64c: ;
    return 0;

label_0x1ec66c: ;
    r9 = makeSampleBuffer.length;
    r10 = DY_SDK_CALL(CMSampleBufferCreateReady, (*kCFAllocatorDefault), fmt, 1);
    r11 = DY_SDK_CALL(CFRelease, r10, fmt, 1);
    if (r10) goto label_0x1ec650;
    if (!r11) goto label_0x1ec650;
    if ((sync & 1)) goto label_0x1ec72c;
    r12 = DY_SDK_CALL(CMSampleBufferGetSampleAttachmentsArray, r11, 1, fmt, 1);
    if (!r12) goto label_0x1ec72c;
    r13 = DY_SDK_CALL(CFArrayGetCount, r12, 1, fmt, 1);
    if (r13 < 1) goto label_0x1ec72c;
    r14 = DY_SDK_CALL(CFArrayGetValueAtIndex, r12, 0, fmt, 1);
    r15 = DY_SDK_CALL(CFDictionarySetValue, r14, (*kCMSampleAttachmentKey_NotSync), (*kCFBooleanTrue), 1);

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
    r1 = data.length;
    if (r1 < 7) goto label_0x1ec8fc;
    r2 = [data bytes];
    r3 = data.length;
    if ((*r2) != 1) goto label_0x1ec8fc;
    r4 = [NSMutableArray array];

label_0x1ec7ac: ;
    if (0 hi w26) goto label_0x1ec7f4;
    if ((v3 + (6 + 2)) hi r3) goto label_0x1ec8f8;
    r5 = [data subdataWithRange:(6 + 2)];
    r6 = [(id)r4 addObject:r5];
    goto label_0x1ec7ac;

label_0x1ec7f4: ;
    if ((v3 + (6 + 2)) >= r3) goto label_0x1ec8f8;

label_0x1ec808: ;
    if (0 hi r2[(v3 + (6 + 2))]) goto label_0x1ec850;
    if ((v3 + (((v3 + (6 + 2)) + 1) + 2)) hi r3) goto label_0x1ec8f8;
    r7 = [data subdataWithRange:(((v3 + (6 + 2)) + 1) + 2)];
    r8 = [(id)r4 addObject:r7];
    goto label_0x1ec808;
    r9 = [(id)r4 count];
    if (r9 < 2) goto label_0x1ec8f8;
    r10 = [(id)r4 count];

label_0x1ec878: ;
    if (((r10 < 8) ? r10 : 8) == 0) goto label_0x1ec8c4;
    r11 = [(id)r4 objectAtIndexedSubscript:0];
    r12 = [(id)r11 bytes];
    (&local_0x48)[0] = r12;
    r13 = [(id)r4 objectAtIndexedSubscript:0];
    r14 = [(id)r13 length];
    (&local_0x8)[0] = r14;
    goto label_0x1ec878;

label_0x1ec8c4: ;
    r15 = DY_SDK_CALL(CMVideoFormatDescriptionCreateFromH264ParameterSets, (*kCFAllocatorDefault), ((r10 < 8) ? r10 : 8), &local_0x48, &local_0x8);
    if (r15) goto label_0x1ec8f8;
    if (!0) goto label_0x1ec8f8;
    *(self + 0x38) = 0;
    r16 = [self setupWriterIfPossible];
    if ((*stack_chk_guard) != 0) goto label_0x1ec910;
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
    r1 = data.length;
    if (r1 < 23) goto label_0x1ecae4;
    r2 = [data bytes];
    r3 = data.length;
    if ((*r2) != 1) goto label_0x1ecae4;
    r4 = [NSMutableArray array];

label_0x1ec998: ;
    if (w9 hi r2[0x16]) goto label_0x1eca34;

label_0x1ec9d8: ;
    if ((r2 + 23) hi 32) goto label_0x1eca24;
    if ((v3 + ((23 + 3) + 2)) hi r3) goto label_0x1ecae0;
    if (!((r2 + 23) == 32)) goto label_0x1eca1c;
    r5 = [data subdataWithRange:((23 + 3) + 2)];
    r6 = [(id)r4 addObject:r5];

label_0x1eca1c: ;
    goto label_0x1ec9d8;

label_0x1eca24: ;
    goto label_0x1ec998;
    r7 = [(id)r4 count];
    if (r7 < 2) goto label_0x1ecae0;
    r8 = [(id)r4 count];

label_0x1eca5c: ;
    if (((r8 < 12) ? r8 : 12) == 0) goto label_0x1ecaa8;
    r9 = [(id)r4 objectAtIndexedSubscript:0];
    r10 = [(id)r9 bytes];
    (&local_0x80)[0] = r10;
    r11 = [(id)r4 objectAtIndexedSubscript:0];
    r12 = [(id)r11 length];
    (&local_0x20)[0] = r12;
    goto label_0x1eca5c;

label_0x1ecaa8: ;
    r13 = DY_SDK_CALL(CMVideoFormatDescriptionCreateFromHEVCParameterSets, (*kCFAllocatorDefault), ((r8 < 12) ? r8 : 12), &local_0x80, &local_0x20);
    if (r13) goto label_0x1ecae0;
    if (!0) goto label_0x1ecae0;
    *(self + 0x38) = 0;
    r14 = [self setupWriterIfPossible];
    if ((*stack_chk_guard) != 0) goto label_0x1ecaf8;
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
    r1 = [handleVideoPayload bytes];
    r2 = handleVideoPayload.length;
    if (r2 < 5) goto label_0x1eccec;
    if ((((*r1) >> 31) & 1)) goto label_0x1ecb74;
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
    r3 = [handleVideoPayload subdataWithRange:5];
    if (!(w10 == 0x31637668)) goto label_0x1ecce0;
    r4 = [self configureHEVCWithData:r3];
    goto label_0x1ecce4;

label_0x1ecc10: ;
    goto label_0x1ecc30;

label_0x1ecc2c: ;

label_0x1ecc30: ;

label_0x1ecc34: ;
    if (w8 ls 1) goto label_0x1eccec;
    if ((self[0x30] & 1)) goto label_0x1ecc64;
    if (!self[0x38]) goto label_0x1eccec;
    *(self + 0x90) = (self[0x90] + 1);
    r5 = [self setupWriterIfPossible];
    if (self[0x30] != 1) goto label_0x1eccec;

label_0x1ecc64: ;
    if (!self[0x20]) goto label_0x1eccec;
    if (w25 == 1) goto label_0x1ecc7c;
    if (!(self[0x31] & 1)) goto label_0x1eccec;
    r6 = [handleVideoPayload subdataWithRange:5];
    r7 = [(id)r6 bytes];
    r8 = [(id)r6 length];
    if (!r8) goto label_0x1eccf8;

label_0x1eccb0: ;
    if ((v8 + 4) hi r8) goto label_0x1ecd00;
    if (r7[v8] ls 0) goto label_0x1eccb0;
    goto label_0x1ecd0c;

label_0x1ecce0: ;
    r9 = [(id)v0 configureAVCWithData:v2];

label_0x1ecce4: ;

label_0x1ecce8: ;
    return;

label_0x1eccf8: ;
    goto label_0x1ecd4c;

label_0x1ecd00: ;
    if (r8 == 4) goto label_0x1ecd44;

label_0x1ecd0c: ;
    r10 = [NSMutableData dataWithCapacity:(r8 + 4)];
    r11 = [(id)r10 appendBytes:(v29 - 0x58) length:4];
    r12 = [(id)r10 appendData:r6];
    goto label_0x1ecd4c;
    r13 = [(id)r6 length];
    if (!r13) goto label_0x1ece98;
    if (self[0x88] != 1) goto label_0x1ecd74;
    goto label_0x1ecd88;

label_0x1ecd74: ;
    *(self + 0x80) = r3;
    *(self + 0x88) = 1;

label_0x1ecd88: ;
    if (self[0x88] > 1) goto label_0x1ece98;
    r14 = DY_SDK_CALL(CMTimeMake, (v8 - v9), 1000);
    r15 = DY_SDK_CALL(CMTimeMake, r14, 1000);
    if (!(self[0x5c] & 1)) goto label_0x1ecdf0;
    r16 = DY_SDK_CALL(CMTimeCompare, &local_0x40, &local_0x20);
    if (r16 < 1) goto label_0x1ece98;

label_0x1ecdf0: ;
    r17 = [self makeSampleBuffer:r6 duration:&local_0x40 pts:&local_0x20 dts:&local_0x0 fmt:self[0x38] sync:(w25 == 1)];
    if (!r17) goto label_0x1ece98;
    if ((self[0x31] & 1)) goto label_0x1ece6c;
    *(self + 0x31) = 1;
    r18 = [self[0x18] startSessionAtSourceTime:&local_0x40];

label_0x1ece6c: ;
    r19 = [self[0x20] isReadyForMoreMediaData];
    if (!r19) goto label_0x1ece94;
    r20 = [self[0x20] appendSampleBuffer:r17];
    if (!r20) goto label_0x1ece94;
    r21 = DY_SDK_CALL(CFRelease, r17, r17);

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
    r1 = [handleAudioPayload bytes];
    r2 = handleAudioPayload.length;
    if (cond < 0) goto label_0x1ed214;
    if ((*r1) != 0xa0) goto label_0x1ed214;
    if (r1[0x1] == 1) goto label_0x1ecfb8;
    if (r1[0x1]) goto label_0x1ed214;
    if (r2 < 4) goto label_0x1ed214;
    if (self[0x40]) goto label_0x1ed214;
    r3 = [handleAudioPayload subdataWithRange:2];
    r4 = [(id)r3 bytes];
    if (r4[0x1] hi 0x67f) goto label_0x1ecf68;
    if ((w9 - 13) < 3) goto label_0x1ecf68;

label_0x1ecf68: ;
    *(self + 0x48) = d0;
    r5 = [(id)r3 length];
    if (!r5) goto label_0x1ecfb0;
    r6 = [(id)r3 length];
    if (r6 ls 64) goto label_0x1ed100;

label_0x1ecfb0: ;
    goto label_0x1ed1ac;
    if (self[0x30] != 1) goto label_0x1ed214;
    if (self[0x31] != 1) goto label_0x1ed214;
    if (self[0x88] != 1) goto label_0x1ed214;
    if (!self[0x28]) goto label_0x1ed214;
    if (!self[0x40]) goto label_0x1ed214;
    if (self[0x88] > 1) goto label_0x1ed214;
    r7 = DY_SDK_CALL(CMTimeMake, (0 - self[0x80]), 1000);
    if (!(self[0x74] & 1)) goto label_0x1ed03c;
    r8 = DY_SDK_CALL(CMTimeCompare, (v29 - 0x60), &local_0x40);
    if (r8 < 1) goto label_0x1ed214;

label_0x1ed03c: ;
    r9 = DY_SDK_CALL(CMTimeMake, 1024, ((self[0x48] > 0.0) ? w8 : 0xbb80));
    r10 = [handleAudioPayload subdataWithRange:2];
    r11 = [self makeSampleBuffer:r10 duration:&local_0x40 pts:&local_0x20 dts:&local_0x0 fmt:self[0x40] sync:1];
    if (!r11) goto label_0x1ed214;
    r12 = [self[0x28] isReadyForMoreMediaData];
    if (!r12) goto label_0x1ed0f8;
    r13 = [self[0x28] appendSampleBuffer:r11];
    if (!r13) goto label_0x1ed0f8;
    r14 = DY_SDK_CALL(CFRelease, r11, ((self[0x48] > 0.0) ? w8 : 0xbb80), r11, &local_0x40);
    goto label_0x1ed214;
    r15 = [(id)r11 length];
    r16 = [NSMutableData dataWithCapacity:0x878002];
    r17 = [(id)r16 appendBytes:&local_0x40 length:5];
    r18 = [(id)r16 appendBytes:(v29 - 0x60) length:17];
    r19 = [(id)r16 appendData:r11];
    r20 = [(id)r16 appendBytes:&local_0x20 length:3];
    r21 = [(id)r16 length];
    if (!r21) goto label_0x1ed20c;
    r22 = [(id)r16 length];
    r23 = [(id)r16 bytes];
    r24 = DY_SDK_CALL(CMAudioFormatDescriptionCreate, (*kCFAllocatorDefault), &local_0x58, 0, 0);
    if (r24) goto label_0x1ed20c;
    if (!kCFAllocatorDefault) goto label_0x1ed20c;
    *(self + 0x40) = kCFAllocatorDefault;
    r25 = [self setupWriterIfPossible];
    if ((*stack_chk_guard) != kCFAllocatorDefault) goto label_0x1ed238;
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

// [0x1ed350..0x1ed3ac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
