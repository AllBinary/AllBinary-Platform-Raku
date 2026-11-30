# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::AllBinarySensorListener;
my $jci_AllBinarySensor;
my $jsf_AllBinarySensor__NULL_ALLBINARY_SENSOR = Any;
my $jsf_AllBinarySensor__max = 100;

class org::allbinary::input::AllBinarySensor is java::lang::Object does org::allbinary::input::AllBinarySensorListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_AllBinarySensor or org::allbinary::input::AllBinarySensor.jclinit; }

    method jclinit() {
        return if $jci_AllBinarySensor;
        $jci_AllBinarySensor = True;
        $jsf_AllBinarySensor__NULL_ALLBINARY_SENSOR = JR.c('org::allbinary::input::AllBinarySensor').new.jinit_AllBinarySensor_0();
    }
    method jsget_NULL_ALLBINARY_SENSOR() is rw { $jci_AllBinarySensor or org::allbinary::input::AllBinarySensor.jclinit; $jsf_AllBinarySensor__NULL_ALLBINARY_SENSOR }
    method jsget_max() is rw { $jci_AllBinarySensor or org::allbinary::input::AllBinarySensor.jclinit; $jsf_AllBinarySensor__max }

    method initFields_AllBinarySensor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AllBinarySensor_0() {
        self.jinit_Object_0();
        self.initFields_AllBinarySensor();
        self;
    }
    method init_0() {
    }
    method update_0() {
    }
    method setMax_1($max is copy) {
        $jci_AllBinarySensor or org::allbinary::input::AllBinarySensor.jclinit;
        $jsf_AllBinarySensor__max = $max;
    }
    method getMax_0() {
        $jci_AllBinarySensor or org::allbinary::input::AllBinarySensor.jclinit;
        return $jsf_AllBinarySensor__max;
    }
    method getId_0() {
        return JR.c('org::allbinary::input::AllBinarySensor').getMax_0();
    }
    method shutdown_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'shutdown');
    }
    method onSensorChange_0() {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($!jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
}


JR.register('org::allbinary::input::AllBinarySensor', org::allbinary::input::AllBinarySensor);

