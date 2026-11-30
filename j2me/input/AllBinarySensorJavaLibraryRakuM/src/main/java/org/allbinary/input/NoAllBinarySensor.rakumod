# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::AllBinarySensor;
my $jci_NoAllBinarySensor;
my $jsf_NoAllBinarySensor__instance = Any;

class org::allbinary::input::NoAllBinarySensor is org::allbinary::input::AllBinarySensor {

    submethod TWEAK() { $jci_NoAllBinarySensor or org::allbinary::input::NoAllBinarySensor.jclinit; }

    method jclinit() {
        return if $jci_NoAllBinarySensor;
        $jci_NoAllBinarySensor = True;
        org::allbinary::input::AllBinarySensor.jclinit;
        $jsf_NoAllBinarySensor__instance = JR.c('org::allbinary::input::NoAllBinarySensor').new.jinit_NoAllBinarySensor_0();
    }
    method jsget_instance() is rw { $jci_NoAllBinarySensor or org::allbinary::input::NoAllBinarySensor.jclinit; $jsf_NoAllBinarySensor__instance }

    method initFields_NoAllBinarySensor() {
        self;
    }
    method getInstance_0() {
        $jci_NoAllBinarySensor or org::allbinary::input::NoAllBinarySensor.jclinit;
        return $jsf_NoAllBinarySensor__instance;
    }
    method jinit_NoAllBinarySensor_0() {
        self.jinit_AllBinarySensor_0();
        self.initFields_NoAllBinarySensor();
        self;
    }
}


JR.register('org::allbinary::input::NoAllBinarySensor', org::allbinary::input::NoAllBinarySensor);

