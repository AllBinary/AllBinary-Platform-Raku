# Generated Code Do Not Modify
# package org.allbinary.media
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::AllBinaryVibrationME;
my $jci_AllBinaryVibration;
my $jsf_AllBinaryVibration__VIBRATION = Any;

class org::allbinary::media::AllBinaryVibration is org::allbinary::media::AllBinaryVibrationME {
    has $.jf_vibrator is rw = Any;

    submethod TWEAK() { $jci_AllBinaryVibration or org::allbinary::media::AllBinaryVibration.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryVibration;
        $jci_AllBinaryVibration = True;
        org::allbinary::media::AllBinaryVibrationME.jclinit;
        $jsf_AllBinaryVibration__VIBRATION = JR.c('org::allbinary::media::AllBinaryNoVibration').jsget_NO_VIBRATION;
    }
    method jsget_VIBRATION() is rw { $jci_AllBinaryVibration or org::allbinary::media::AllBinaryVibration.jclinit; $jsf_AllBinaryVibration__VIBRATION }

    method initFields_AllBinaryVibration() {
        $!jf_vibrator = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0().getSystemService_1(JR.c('android::content::Context').jsget_VIBRATOR_SERVICE);
        self;
    }
    method jinit_AllBinaryVibration_0() {
        self.jinit_AllBinaryVibrationME_0();
        self.initFields_AllBinaryVibration();
        self;
    }
    method getInstance_0() {
        $jci_AllBinaryVibration or org::allbinary::media::AllBinaryVibration.jclinit;
        return $jsf_AllBinaryVibration__VIBRATION;
    }
    method init_0() {
        $jci_AllBinaryVibration or org::allbinary::media::AllBinaryVibration.jclinit;
        if ((JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_VIBRATION.getValue_0().intValue_0() == 0)) {
            $jsf_AllBinaryVibration__VIBRATION = JR.c('org::allbinary::media::AllBinaryNoVibration').jsget_NO_VIBRATION;
        } else {
            $jsf_AllBinaryVibration__VIBRATION = JR.c('org::allbinary::media::AllBinaryVibration').new.jinit_AllBinaryVibration_0();
        }
    }
    method vibrate_3($duration is copy, $type is copy, $volume is copy) {
        $!jf_vibrator.vibrate_1($duration);
    }
}


JR.register('org::allbinary::media::AllBinaryVibration', org::allbinary::media::AllBinaryVibration);

