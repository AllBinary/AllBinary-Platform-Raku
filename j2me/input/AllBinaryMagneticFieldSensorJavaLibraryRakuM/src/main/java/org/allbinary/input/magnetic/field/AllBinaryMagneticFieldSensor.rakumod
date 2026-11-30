# Generated Code Do Not Modify
# package org.allbinary.input.magnetic.field
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::AllBinarySensor;
my $jci_AllBinaryMagneticFieldSensor;

class org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor is org::allbinary::input::AllBinarySensor {

    submethod TWEAK() { $jci_AllBinaryMagneticFieldSensor or org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryMagneticFieldSensor;
        $jci_AllBinaryMagneticFieldSensor = True;
        org::allbinary::input::AllBinarySensor.jclinit;
    }

    method initFields_AllBinaryMagneticFieldSensor() {
        self;
    }
    method jinit_AllBinaryMagneticFieldSensor_0() {
        self.jinit_AllBinarySensor_0();
        self.initFields_AllBinaryMagneticFieldSensor();
        self;
    }
}


JR.register('org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor', org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor);

