# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrientationToGameKeyEvent;

class org::allbinary::input::gyro::OrientationToGameKeyEvent is java::lang::Object {
    has $.jf_allBinaryGyroSensor is rw = Any;
    has $.jf_MIN is rw = 0;

    submethod TWEAK() { $jci_OrientationToGameKeyEvent or org::allbinary::input::gyro::OrientationToGameKeyEvent.jclinit; }

    method jclinit() {
        return if $jci_OrientationToGameKeyEvent;
        $jci_OrientationToGameKeyEvent = True;
    }

    method initFields_OrientationToGameKeyEvent() {
        $!jf_MIN = 15;
        self;
    }
    method jinit_OrientationToGameKeyEvent_0() {
        self.jinit_Object_0();
        self.initFields_OrientationToGameKeyEvent();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0().jf_NO_ORIENTATION)) {
            $!jf_allBinaryGyroSensor = JR.c('org::allbinary::input::gyro::NoGyroSensor').new.jinit_NoGyroSensor_0();
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Such Feature'));
        }
        self;
    }
    method setAllBinaryGyroSensor_1($allBinaryGyroSensor is copy) {
        $!jf_allBinaryGyroSensor = $allBinaryGyroSensor;
    }
    method getAllBinaryGyroSensor_0() {
        return $!jf_allBinaryGyroSensor;
    }
    method process_0() {
    }
    method updateGameKeyEvents_4($orientation is copy, $yaw is copy, $pitch is copy, $roll is copy) {
    }
}


JR.register('org::allbinary::input::gyro::OrientationToGameKeyEvent', org::allbinary::input::gyro::OrientationToGameKeyEvent);

