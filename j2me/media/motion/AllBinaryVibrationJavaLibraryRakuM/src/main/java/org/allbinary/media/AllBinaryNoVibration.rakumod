# Generated Code Do Not Modify
# package org.allbinary.media
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::AllBinaryVibrationME;
my $jci_AllBinaryNoVibration;
my $jsf_AllBinaryNoVibration__NO_VIBRATION = Any;

class org::allbinary::media::AllBinaryNoVibration is org::allbinary::media::AllBinaryVibrationME {

    submethod TWEAK() { $jci_AllBinaryNoVibration or org::allbinary::media::AllBinaryNoVibration.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryNoVibration;
        $jci_AllBinaryNoVibration = True;
        org::allbinary::media::AllBinaryVibrationME.jclinit;
        $jsf_AllBinaryNoVibration__NO_VIBRATION = JR.c('org::allbinary::media::AllBinaryNoVibration').new.jinit_AllBinaryNoVibration_0();
    }
    method jsget_NO_VIBRATION() is rw { $jci_AllBinaryNoVibration or org::allbinary::media::AllBinaryNoVibration.jclinit; $jsf_AllBinaryNoVibration__NO_VIBRATION }

    method initFields_AllBinaryNoVibration() {
        self;
    }

    method jinit_AllBinaryNoVibration_0() {
        self.jinit_AllBinaryVibrationME_0();
        self.initFields_AllBinaryNoVibration();
        self;
    }
    method vibrate_3($duration is copy, $type is copy, $volume is copy) {
    }
}


JR.register('org::allbinary::media::AllBinaryNoVibration', org::allbinary::media::AllBinaryNoVibration);

