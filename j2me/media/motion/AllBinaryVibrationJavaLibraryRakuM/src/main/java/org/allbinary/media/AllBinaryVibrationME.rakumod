# Generated Code Do Not Modify
# package org.allbinary.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryVibrationME;

class org::allbinary::media::AllBinaryVibrationME is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryVibrationME or org::allbinary::media::AllBinaryVibrationME.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryVibrationME;
        $jci_AllBinaryVibrationME = True;
    }

    method initFields_AllBinaryVibrationME() {
        self;
    }

    method jinit_AllBinaryVibrationME_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryVibrationME();
        self;
    }
    method vibrate_3($duration is copy, $type is copy, $volume is copy) {
    }
}


JR.register('org::allbinary::media::AllBinaryVibrationME', org::allbinary::media::AllBinaryVibrationME);

