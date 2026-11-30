# Generated Code Do Not Modify
# package org.allbinary.input.magnetic.field
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor;
need org::allbinary::input::AllBinarySensorListener;
my $jci_NoMagneticFieldSensor;

class org::allbinary::input::magnetic::field::NoMagneticFieldSensor is org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor does org::allbinary::input::AllBinarySensorListener {

    submethod TWEAK() { $jci_NoMagneticFieldSensor or org::allbinary::input::magnetic::field::NoMagneticFieldSensor.jclinit; }

    method jclinit() {
        return if $jci_NoMagneticFieldSensor;
        $jci_NoMagneticFieldSensor = True;
        org::allbinary::input::magnetic::field::AllBinaryMagneticFieldSensor.jclinit;
    }

    method initFields_NoMagneticFieldSensor() {
        self;
    }

    method jinit_NoMagneticFieldSensor_0() {
        self.jinit_AllBinaryMagneticFieldSensor_0();
        self.initFields_NoMagneticFieldSensor();
        self;
    }
    method getOrientation_0() {
        return JR.c('org::allbinary::logic::math::Orientation').jsget_NONE;
    }
    method onSensorChange_0() {
    }
}


JR.register('org::allbinary::input::magnetic::field::NoMagneticFieldSensor', org::allbinary::input::magnetic::field::NoMagneticFieldSensor);

