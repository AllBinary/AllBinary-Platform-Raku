# Generated Code Do Not Modify
# package org.allbinary.emulator.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_TrueTypeFontUtilBase;

class org::allbinary::emulator::device::TrueTypeFontUtilBase is java::lang::Object {

    submethod TWEAK() { $jci_TrueTypeFontUtilBase or org::allbinary::emulator::device::TrueTypeFontUtilBase.jclinit; }

    method jclinit() {
        return if $jci_TrueTypeFontUtilBase;
        $jci_TrueTypeFontUtilBase = True;
    }

    method initFields_TrueTypeFontUtilBase() {
        self;
    }
    method jinit_TrueTypeFontUtilBase_1($scale is copy) {
        self.jinit_Object_0();
        self.initFields_TrueTypeFontUtilBase();
        self;
    }
    method getAsTextureSize_1($textureSize is copy) {
        return JR.i32(-1);
    }
    method getCellSize_1($cellSize is copy) {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::emulator::device::TrueTypeFontUtilBase', org::allbinary::emulator::device::TrueTypeFontUtilBase);

