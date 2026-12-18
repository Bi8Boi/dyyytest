//
//  DYinsVersionSection.c
//  Reconstructs the __DATA,__dyins_ver section used by the multi-instance version arbitrator (0x394f64)
//

__attribute__((used, section("__DATA,__dyins_ver")))
static const char kDYinsVersionSectionTag[48] = "DYINS_VER_TAG=1.1.8";
