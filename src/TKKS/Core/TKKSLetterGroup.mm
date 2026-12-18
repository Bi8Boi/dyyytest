// ============================================================================
//  TKKSLetterGroup.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSLetterGroup : NSObject
//  Layout    : Binary Class @ 0x881d30 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 10 helper/hook funcs
//  Class Refs: NSCache, NSData, NSMutableDictionary, UIBezierPath, UIColor, UIImage
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x13f5e0..0x13f624] // Refs: UIColor
DYVal hook_or_fn_0x13f5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    return r2;
}

// [0x13f624..0x13f7c0]
DYVal hook_or_fn_0x13f624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x13f7a0;
    r1 = DYMsg(arg0, @selector(CGImage));
    if (!r1) goto label_0x13f7a0;
    r2 = DYMsg(arg0, @selector(CGImage));
    if (!arg1) goto label_0x13f6c0;
    r3 = DYCallSDK(CGImageGetWidth, r2, arg1, v30, arg3);
    r4 = DYCallSDK(CGImageGetHeight, r2, arg1, v30, arg3);
    if (!r3) goto label_0x13f6c4;
    if (r4 < 5) goto label_0x13f6c4;
    r5 = DYCallSDK(CGImageCreateWithImageInRect, r2, arg1, v30, arg3);
    goto label_0x13f6c4;

label_0x13f6c0: ;
    r6 = DYCallSDK(bzero, &local_0x8, 1024);
    r7 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r6, 1024);
    r8 = DYCallSDK(CGBitmapContextCreate, &local_0x8, 16, 16, 8);
    if (!r8) goto label_0x13f700;
    r9 = DYCallSDK(CGContextSetInterpolationQuality, r8, 2, 16, 8);
    r10 = DYCallSDK(CGContextDrawImage, r8, ((r5 == 0) ? DYVal(r2 ) : DYVal(r5)), 16, 8);
    r11 = DYCallSDK(CGContextRelease, r8, ((r5 == 0) ? DYVal(r2 ) : DYVal(r5)), 16, 8);

label_0x13f700: ;
    r12 = DYCallSDK(CGColorSpaceRelease, r7);
    if (!0) goto label_0x13f710;
    r13 = DYCallSDK(CGImageRelease, 0);

label_0x13f710: ;

label_0x13f740: ;
    if (v8 == 0x400) goto label_0x13f790;
    goto label_0x13f740;

label_0x13f790: ;
    if (stack_chk_guard != v8) goto label_0x13f7bc;
    return arg0;

label_0x13f7bc: ;

label_0x13f6c4: ;
label_0x13f7a0: ;
    return (DYVal)DYVal();
}

// [0x13f7c0..0x13f874]
DYVal hook_or_fn_0x13f7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    double d0 = 0.0;
    if (!arg0) goto label_0x13f820;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
    if (!r1) goto label_0x13f830;
    if (!arg1) goto label_0x13f7f4;
    *arg1 = d0;

label_0x13f7f4: ;
    goto label_0x13f85c;

label_0x13f820: ;
    if (!arg1) goto label_0x13f85c;
    *arg1 = 0;
    goto label_0x13f85c;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), &local_0x8, &local_0x10);
    if (!r2) goto label_0x13f84c;
    if (!arg1) goto label_0x13f844;
    *arg1 = d0;

label_0x13f844: ;
    goto label_0x13f85c;

label_0x13f84c: ;
    if (!arg1) goto label_0x13f85c;
    *arg1 = 0x3ff0000000000000;
    return arg0;

label_0x13f830: ;
label_0x13f85c: ;
    return (DYVal)DYVal();
}

// [0x13f874..0x13f8d8]
DYVal hook_or_fn_0x13f874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88d2c0 != -1) goto label_0x13f8c0;

label_0x13f898: ;
    r1 = DYMsg(g_data_0x88d2b8, @selector(objectForKeyedSubscript:), arg0);
    return r1;

label_0x13f8c0: ;
    r2 = DYCallSDK(dispatch_once, 0x88d2c0, __global_block_0x13f8d8);
    goto label_0x13f898;
    return (DYVal)DYVal();
}

// [0x13f8d8..0x13f958] // GlobalBlock struct @ 0x73e430 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x13f8d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(@{@"home_rail_comment": @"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", @"home_rail_favorite": @"iVBORw0KGgoAAAANSUhEUgAAAFgAAABYCAQAAADbnPi/AAAFZUlEQVR42u2bb0xVZRzHv2Rzs3rhm7bqBXeRkERBojFgMFkwKtcYTl8wWfDGRq22pk1e4dziBWXOQW1eZ5uLJpNR2YyBuSJMUxIHodzAyTT5YzAnkA5J5Ma3F9G5z3M4f+99Dvfm7u+8ee55zvn9PpzzPL/z+/2ehwTi/yUPIQ4cB44Dx4EfKOCHPdCZgi1YjzmcxyceaKfq4ziDDMle1fpV4/ZQL2djGbh1Ce4sye9jFbiSCzSSICvVWUlQGPwMYq1JzxU8G3turVrAnYYPCZgU/EZtrHmJZF4XBsGbBMGtwpkhpsTWGN4vwH2jnW0TzvpjCfg13tXAbnGrdv51TgnIz8cOsDgcvpJ6moWegVgB3iVAzTND6kvhPaH3/VgA9kmvvXZJf63QO8W06AMfsn3pg8IVjdEGLhWmG/mK4TWZwhV3WRhd4GMCTIPpVS3CVd9FE7hMCCXv6aabeKzlNQG5NHrA/ZbTzWzqDUYLuF6AuGhzbSK7has/D9+q+xQpHeuQiTQkIlk467e5awSN2ICExV+VyME4BvALfsKwO/POw8tsFKAI2XgU97EyrPDxKpJ0Z/4GMYNO9KAT51QBv4xXsWWJKVlScdmBLR+uLPlTRenABZzGifDCy2zu4rccor1Ms8LxCNwuJahmMs4jfIsbmeh00pWxi07lDItcTZoStjvUvMBTfNcJsJ9zDtRNsZ3VYX61irmHrbzhCLreDnibjYphNvENZSllGY9y2tJekNXWSWgAaQYDfRaDOIGT+Nmj+lMBNqEAyVht0BfAC+ZeYhvq8fhi+z7GMIkAetGN7mUqnOUiDRvxDFYhVfMncyjH12Zeokp4GbuNZ+myHOl8zyzsl790TwjtMxiJWonyEh4Tfq00r0vcFNp7olpV3Se0p82B+zEmTISWqOG2IEdrT6LP6kvXLDkVf1RG8EGJ4ai1H/bpHPqny45bL9m/af+ly9A57p3LirtTsj7HTCexRIYuRCleNtxCXW05z2nGUSghG/ydnhwvcVayWuAmRaqSQiDDv1XxUcQZaSi+4zanq1mMl/6VUeZ6ivsix6Th8FE4SahfUnEu8jKTRRmgU7J1KNysWfaI7Z4Bn5TsfBZJmt8mqWrzBFe28UWkdQk5XTqgHPewpL8r8kJKulTfId9WirtD0h1gjorKTxZvC0qvKwUOan5ogbftcZ2WqnzScyhXuBQpfqAc3eNsnW4YG4RfWcrCyGys0NolahcWe/CX1l6tDDiUSwTRqnoldJUQUquSeff7NpwCJ5mlLBHJNe/WmtcI7XFlwDeEdp5aYJ9QIp1QBjwlVUCVAj8ltP9QBjyKoNZ+2qsnHESvMuAAFgwfidIxPKs0oQ9pS1YL/KRHwCGP85xXT/g3pcB3tNYjXm2huaUU+LJxBU3lzsARB28jHz7M43dcQiBibWEB5zn+Om1CCYoXXVQQo+jDx+iyDKvE9aofVW1SKheCQPN1jc0cMFglCrKHVRaLNCGpUBderrF9idsxgWNIFcLF/2QFMnEQw6gyvO+iSbwS4RM+YhFmZ3C3rqZgJldZZ7Di7zBbdpdx/GACXMom3jGEm5fqOOIqVLMuYwlJhzrgXzWlM9q5D9hjAjXFemYxl3WcMOyfZTdrND2hZa9+dcB9grkkgg2cNll+nOEO6c59Jm+AnOF+3RPuUwd8wNEYPW3iDco57Oj+w+qA821MTfBLbrbZO3jcZs2TXK9yR4rf1MwY91rs9hGPAjZYLLs3qd5Cc97ASIfrGoWPFTxroMnxLm43xhp1JvLDLqDk6AqALvYAud2hXYNMBNGLD5Vskc7GnxhCnTd7fmJE4v/aEweOA8eBHzDgfwCnPVmahLzrVwAAAABJRU5ErkJggg==", @"home_rail_like": @"iVBORw0KGgoAAAANSUhEUgAAAFgAAABYCAQAAADbnPi/AAAFZUlEQVR42u2bcUxVVRzHvy9YtlJbloFNAuOlZJOw3HKzBq03YTlouHI6cbnVXJtbbY21XGv90V/5l1nxT2O50XDoImIydJGxwbTEKDXoWcIjYMF7JAj6ZiD27Q/d5Zzz3n3v3Pvue3e1e+4/v717fuf34d7fOef3+52Lj/hvtTvgAXvAHrAH7AF7wBZatsX+BViJXOShEMuRDR9mEMEoQhjFT0k0N2AZirACK3EffIhiDOPox18Yxki6gLeiDCUowZI490bxI87jB7TFuRdAOYrxGPLi3BtDH/rRia+0Kah37WYvrzBZG2E3d0h6u9jOSFK9CfZynx6JTqdqBkn+Q712g81cTxD0s5kz1G+XWO0E8AHeoNU2zyq+xnlabx8m4/ElDC/X4SDK4vx+FZcRxRxuYhHuRw6yNP1vEtHbellYgnuxLE6f7/E6zpkPkQi4EvtRpPzWjzO4iAGMYApzCMGPHBTgUZTgaeQmQI2gB2cRRBhhRPEH/MjFQ8jBsyjFg0rfPryJb61Pugr2xfjYXm4y7R9gLa/Ffc3XeZABU70ivsVzisYQy636cGnMIO9qzeL6GNxm5mvofaRM6l9YZg34uKR+mUXUXQBfFlaGGe7R1itnULLZYQV4n45qAmfqIkmeYaklvQKelux+oAu8kdOCWheftAgMFvNT1nOtZb31PClYjnKdHrD4dwbjKaXxKuZ5wXq3DvBm6bVsySguCNZI0297cuBBaYbDhatRIDieDHij0HnSFVywUHjGUT4j31UD+O24ach1LsXoAzhgyHejMnHGsUaICz53La34WJCfSgS8BqsMuQcDrgGH0GXI+XI8IwP7scKQ21xN3ToNaTEeMQd+GHcZ8llXgS8Y0gNyECoDL8adt6V5RF0FvmpM/mwsNwdeSC8n4G7h+BpmDDnBE/YJ2XS2q8BzmDfkLHPghU5LMecqMA3nFKligBdewyLtPC09bSnuEfzZFHhcmGp+V4H9hkvOYdwcOIIJQy52FbjQkKYRNgcexLQhl7sKvM2QpvCbOXAIU4a8Gqtdw92AfEMewlCi4KcDs4a83zXgvYJ8LHFdopCzQkQccCUeXisUx+bpT5ZxHEqcU2XgahcIWnWSULG9nXHcWsn+4zrATYJCmJUZxa2QqsnNuoWUsKD0O5/PGO5z/Fmw/CvzdIHfkGq7wQxNvnL2SmWUHVZqa59InnSFVWnH3SLVm8h6qxV4uc4V5QtpxQ0oJygddo4M/pSGmGZFGnHls5Bhu2cc30nDDOocmti4qhhSasMpHMq0K5Vx5x2jmhetFHeTD3hCGi7MFx3FreSINH4LC1I/p2tRqvHVDuL+LY3dzlVOHCyC3dKwEYccI8AxaVytyEV38DZp6JADG3a5tJ+S3zh3dHvrapUKzZdS3P0qOCzhNulqWjFyVNn9KlNYyOQD8watozHLwODXyvTbahNX3tVOWtG2aqxTMjVm4ylXKL572pq+9edzTDIXtLgub1Z8t92qfTuvtEHZ96tsL2SN1q3bmzRHlXW5VHObCKeKaxdY3bDJmqQaryrxbps9y/ZX0lPKIrctYe+djKYy1ZwABlslhEnuNO25TXm6nfatpra9HlZ8+ZW4vfZwSNkm4BYw+KXiGLvi4MrbxGH9XS0dwKpjzCpPuYbXpfsnUrXnRJh4Ssn9dgtfp8jxblfq1pwJxA8pidStjwZeUraJI07Ycip3+Ez5NLGW73BC+vSuzhlLzmVndTFfB9qKdzMHDH5h+oFio3NWnE3Zj8TFbXHShtNVhoYY3CZnLThfx3lfSH8ifM/p8X1pOAMvwxPYhCxcQBt6nB7c5/23lwfsAXvAHrAH/L8G/hejCytBUkd2HgAAAABJRU5ErkJggg==", @"home_rail_share": @"iVBORw0KGgoAAAANSUhEUgAAAFgAAABYCAQAAADbnPi/AAAFkUlEQVR42u2b/0teVRzHP46ion8gAslybCGoKCrGkBVS2mCOyYytFGMLxhZtaSRJygaOhEljGxETk0TF2NYeTBpzOFitkcuVbWOh0nA22URN0wdN1549737QXc/53HMfz3289/EW95xfPPd5zue8nnM/53y+nGMc6L9V1pAP7AP7wD6wD+wD2yiPuSY5h7bTMxSiLvrCUblwoybjB4jlgHOy3cDdhHHIJYyvvAucjF+gKmeQ4E3g92BVruIlLwJfgHWZxSbvAY8aeH1IRAlDHscWrwFPGnALC60AYxLyDD70FvC0gda4+CQP37F5Puol4FkDq8V4th7tEnAIzd4BfsBU4lHtZLPcg7XRyHfTl3ggtfKpU2pn0jeU4gXnJ2T8FWafvE4f0EOhnUT1lL3avsTzglluUnxeiruSYgSxe7V1eMpChx/VbRiUkOdQvrrA8xFneKHeYwvwwOotungtX/tZui21D1Lzaiy6NCqhMnrCaD8e4bsv0Hn6R2iXUAclxmrRJSAftehiy2nJ0lnV45iTvn8B2e7rcCrKcRkTSt+sddne1QhJPW5hu7vAJwRXx1zqNSRsY32Cy3lz0aImogaRShizSNeMUEalnvdR4DzwHty2AB3GHXShGXtteAo5bGcGDjsJ/ArOKlGn8S1qUITUKCYgHQEm7Us85wxwNUYUsDdRjswVLt+TTGYnklYO3In7Jl09p7MZadXjTPaA6m3Z2cD6TTN7DbmOmvVqNiHzWBctcC5+Z7A3cNCFJMxOZn4mkRUNcD6GWLjepNYwB2oxQw7YB97CRIxhj0uwCzULP0qjbbQHzJVhBOtdxTVHgGV2gLPQK+FejwEsgbBBcIyO2PGHP6Y0ofU9pcYob11ETxp/39N3L49Js3s+Jsqw4FSJvsXLuipRKOF2IzkmsCksT3RdTtNG6ioa4QnExwQ325Rd3qu7rTVJ3Upjgptjsqa7dC1drhTZHooJbiHLc45ip74v0SB0vGw72R+PF23j7kNYwu1Fkb63li3o7xg22xh2K6rQgT4MIGDl0SrrEaYKvUiz4w+L3Zs057QMvUKq1V565JTpNGStvYhjUtCj5VL8CdiHm8oY5JQmbgfrd9FuTFcqdD4bcajNaEXQMhBt0YDNwE8s1f2Z/ah5QBBgfepTigBTAZjisuVwd7BgNohq+3mJdYKAu5YO5zkh6RftDL9lOq55O5rMT60gosoi9pq2QOzHGWFzirxcy1k4FDKHQ3rAoversvR9StQh1Cwa7zmtRVdn6p8YXX44SXjVg6avV5oUIYwBnJD8qaVDmQbLfaWFSenS9wP5g13CKz3MDgMaTYvsN9QhQ+PYSzZKgSi3PyXwUUHQRgn3kkkNPlU6nMGI6dZMto0BdSs74+gyBE1JzwdNp2wpFiKXEqhtihUwzOTY9gK5ge0TrPnS7N5iw7RFEDlnmR8uYFJmsHWlJ6GpgtFoM2alRxpmAhURRc5Z/KwKhquRvF4eOE/IpVcoHfl+tdOnBBZ1+BDLtV/Da06cNZcIm1Lx4kBhSXMzbBx7nbT0xi5GH3DJzXcE4AIQdrCFlqEhMmSydFcZ7mnn7ktUCMF1OlIlEzyOPC2RI4I5IJBpXzjm5I2USmEFF0sZLmC/pshLUojOnc+PnL3zUyfMsHwwUKUt8hOFpzG/+I7edfpWldXJkB3jmY07Fp5cvhOx9RqWt1KVX+kNG1mxK9SoePozvckueDhy97JWMTMhFNqeh93M1213Ls0ln7gHFb/ocwrYnoV6ukFFtIGeplmaogb62q3ruDOmz/+g1qjkdlM3ESXQQxp28/6weYbbqWcF0ofcvqE9QCNswPe9faX8Cp2mv43WX/Sq966Ux5l2sv1URE/Rn9RLlV68Ax/n/7eXD+wD+8A+sA/8vwb+F3yWhf1162LqAAAAAElFTkSuQmCC"}, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0x8);
    r3 = DYMsg(r1, @selector(copy));
    g_data_0x88d2b8 = r3;
    return r1;
}

// [0x13f958..0x13f9e4] // Refs: NSData, UIImage
DYVal hook_or_fn_0x13f958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("NSData"), @selector(alloc)), @selector(initWithBase64EncodedString:options:), arg2, 0);
    if (!r1) goto label_0x13f9d4;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r1, 0);
    if (!r2) goto label_0x13f9d4;
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 2);
    r4 = DYMsg(arg0[0x20], @selector(setObject:forKeyedSubscript:), r3, arg1);
    return arg1;

label_0x13f9d4: ;
    return (DYVal)DYVal();
}

// [0x13f9e4..0x13fa18] // GlobalBlock struct @ 0x73e480 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x13f9e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d2c8 = r1;
    return g_data_0x88d2c8;
}

// [0x13fa18..0x1403ec] // Refs: UIBezierPath, UIColor
DYVal hook_or_fn_0x13fa18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal local_0x30;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v8, v9;
    r1 = DYMsg(arg1, @selector(CGContext));
    if (arg0[0x28] != 1) goto label_0x13fd04;
    r2 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r3 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r4 = DYMsg(r2, @selector(moveToPoint:), v30);
    r5 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r6 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r7 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r8 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r9 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r10 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r11 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r12 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r13 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r14 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r15 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    return (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r16 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r17 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r18 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r19 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r20 = (DYVal(&local_0x30[0x10]))(&local_0x30, arg1, v30, arg3);
    r21 = DYMsg(r2, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r22 = DYMsg(r2, @selector(closePath));
    goto label_0x1400e0;
    if (arg0[0x29] != 1) goto label_0x13fe30;
    r23 = DYMsg(g_data_0x5c0ea0, @selector(bezierPath));
    r24 = DYMsg(r23, @selector(moveToPoint:), v30);
    r25 = DYMsg(r23, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r26 = DYMsg(r23, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r27 = DYMsg(r23, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r28 = DYMsg(r23, @selector(addLineToPoint:), v30);
    r29 = DYMsg(r23, @selector(addQuadCurveToPoint:controlPoint:), v30, arg3);
    r30 = DYMsg(r23, @selector(addLineToPoint:), v30);
    r31 = DYMsg(r23, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    r32 = DYMsg(r23, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v30, arg3, v4);
    goto label_0x140014;

label_0x13fe30: ;
    if (arg0[0x2a] != 1) goto label_0x13fed8;
    r33 = DYMsg(v9[0xea0], @selector(bezierPath));

label_0x13fe9c: ;
    if (0 == 10) goto label_0x14001c;
    r34 = ___sincos_stret();
    goto label_0x13fe9c;

label_0x13fed8: ;
    r35 = DYMsg(v9[0xea0], @selector(bezierPath));
    r36 = DYMsg(r35, @selector(moveToPoint:), v2);
    r37 = DYMsg(r35, @selector(addLineToPoint:), v2);
    r38 = DYMsg(r35, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r39 = DYMsg(r35, @selector(addLineToPoint:), v2);
    r40 = DYMsg(r35, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r41 = DYMsg(r35, @selector(addLineToPoint:), v2);
    r42 = DYMsg(r35, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v2, v3, v4);
    r43 = DYMsg(r35, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r44 = DYMsg(r35, @selector(addCurveToPoint:controlPoint1:controlPoint2:), v2, v3, v4);
    r45 = DYMsg(r35, @selector(addLineToPoint:), v2);
    r46 = DYMsg(r35, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r47 = DYMsg(r35, @selector(closePath));
    goto label_0x1400e0;

label_0x14001c: ;

label_0x140048: ;
    if (0 == 10) goto label_0x1400cc;
    if (!0) goto label_0x140098;
    r48 = DYMsg(r35, @selector(addLineToPoint:), v2);
    goto label_0x14009c;

label_0x140098: ;
    r49 = DYMsg(v0, @selector(moveToPoint:), v2);

label_0x14009c: ;
    r50 = DYMsg(r35, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    goto label_0x140048;
    r51 = DYMsg(r35, @selector(closePath));
    r52 = DYMsg(r35, @selector(setLineCapStyle:), 1);
    r53 = DYMsg(r35, @selector(setLineJoinStyle:), 1);
    if (arg0[0x20] == 4) goto label_0x14024c;
    if (arg0[0x20] == 3) goto label_0x140180;
    if (arg0[0x20] != 2) goto label_0x1403d0;
    r54 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r55 = DYMsg(r54, @selector(setFill));
    r56 = DYMsg(r35, @selector(fill));
    if (arg0[0x29] != 1) goto label_0x1403d0;
    r57 = DYCallSDK(CGContextSetBlendMode, r1, 16, 1);

label_0x140160: ;
    if (0 == 24) goto label_0x140334;
    r58 = DYCallSDK(CGContextFillEllipseInRect, r1);
    goto label_0x140160;

label_0x140180: ;
    r59 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r60 = DYMsg(r59, @selector(setFill));
    r61 = DYMsg(r35, @selector(fill));
    r62 = DYMsg(r35, @selector(setLineWidth:), v2);
    r63 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r64 = DYMsg(r63, @selector(setStroke));
    r65 = DYMsg(r35, @selector(stroke));
    if ((0 + 8)[0x29] != 1) goto label_0x1403d0;
    r66 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r67 = DYMsg(r66, @selector(setFill));

label_0x140224: ;
    if (0 == 24) goto label_0x1403d0;
    r68 = DYCallSDK(CGContextFillEllipseInRect, r1);
    goto label_0x140224;

label_0x14024c: ;
    if ((0 + 8)[0x2b] != 1) goto label_0x14027c;
    r69 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r70 = DYMsg(r69, @selector(setFill));
    r71 = DYMsg(r35, @selector(fill));
    goto label_0x1403d0;

label_0x14027c: ;
    r72 = DYMsg(r35, @selector(setLineWidth:), v2);
    r73 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r74 = DYMsg(r73, @selector(setStroke));
    r75 = DYMsg(r35, @selector(stroke));
    if ((0 + 8)[0x28] != 1) goto label_0x140340;
    r76 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r77 = DYMsg(r76, @selector(moveToPoint:), v2);
    r78 = DYMsg(r76, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r79 = DYMsg(r76, @selector(setLineWidth:), v2);
    r80 = DYMsg(r76, @selector(setLineCapStyle:), 1);
    r81 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    goto label_0x1403bc;
    r82 = DYCallSDK(CGContextSetBlendMode, r76, 0, 1);
    goto label_0x1403d0;
    if ((0 + 8)[0x29] != 1) goto label_0x1403d0;
    r83 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r84 = DYMsg(r83, @selector(moveToPoint:), 1);
    r85 = DYMsg(r83, @selector(addLineToPoint:), 1);
    r86 = DYMsg(r83, @selector(moveToPoint:), 1);
    r87 = DYMsg(r83, @selector(addLineToPoint:), 1);
    r88 = DYMsg(r83, @selector(setLineWidth:), 1);
    r89 = DYMsg(r83, @selector(setLineCapStyle:), 1);
    r90 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x1403bc: ;
    r91 = DYMsg(v0, @selector(setStroke));
    r92 = DYMsg(r83, @selector(stroke));
    if (stack_chk_guard != v8) goto label_0x1403e8;
    return arg1;

label_0x1403e8: ;

label_0x13fd04: ;
label_0x140014: ;
label_0x1400cc: ;
label_0x1400e0: ;
label_0x140334: ;
label_0x140340: ;
label_0x1403d0: ;
    return (DYVal)DYVal();
}

// [0x1403ec..0x140410]
DYVal hook_or_fn_0x1403ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x140410..0x14043c] // GlobalBlock struct @ 0x73e4a0 | Refs: NSCache
DYVal __global_block_invoke_0x140410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88d2d8 = r1;
    return g_data_0x88d2d8;
}

#pragma mark - @implementation TKKSLetterGroup

@implementation TKKSLetterGroup

// [0x14043c..0x140440]
- (id)groupId {
    return self->_groupId;
}

// [0x140440..0x140444]
- (void)setGroupId:(id)groupId {
    self->_groupId = groupId;
    return;
}

// [0x140444..0x140448]
- (id)name {
    return self->_name;
}

// [0x140448..0x14044c]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x14044c..0x140450]
- (id)items {
    return self->_items;
}

// [0x140450..0x14046c]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x14046c..0x140470]
- (NSInteger)unread {
    return self->_unread;
}

// [0x140470..0x140474]
- (void)setUnread:(NSInteger)unread {
    self->_unread = unread;
    return;
}


@end
