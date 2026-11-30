# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::AllBinarySensor;
my $jci_AllBinaryOrientationSensor;
my $jsf_AllBinaryOrientationSensor__NULL_ALLBINARY_ORIENTATION_SENSOR = Any;

class org::allbinary::input::gyro::AllBinaryOrientationSensor is org::allbinary::input::AllBinarySensor {
    has $.jf_sensorDataFloatArray is rw = Any;
    has $.jf_listener is rw = Any;

    submethod TWEAK() { $jci_AllBinaryOrientationSensor or org::allbinary::input::gyro::AllBinaryOrientationSensor.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryOrientationSensor;
        $jci_AllBinaryOrientationSensor = True;
        org::allbinary::input::AllBinarySensor.jclinit;
        $jsf_AllBinaryOrientationSensor__NULL_ALLBINARY_ORIENTATION_SENSOR = JR.c('org::allbinary::input::gyro::AllBinaryOrientationSensor').new.jinit_AllBinaryOrientationSensor_0();
    }
    method jsget_NULL_ALLBINARY_ORIENTATION_SENSOR() is rw { $jci_AllBinaryOrientationSensor or org::allbinary::input::gyro::AllBinaryOrientationSensor.jclinit; $jsf_AllBinaryOrientationSensor__NULL_ALLBINARY_ORIENTATION_SENSOR }

    method initFields_AllBinaryOrientationSensor() {
        $!jf_sensorDataFloatArray = JR.c('org::allbinary::logic::math::PrimitiveFloatUtil').getArrayInstance_0();
        $!jf_listener = JR.c('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener').getInstance_0();
        self;
    }
    method setCompleteMotionGestureInputEventListener_1($completeMotionGestureInputEventListenerInterface is copy) {
        $!jf_listener = $completeMotionGestureInputEventListenerInterface;
    }
    method jinit_AllBinaryOrientationSensor_0() {
        self.jinit_AllBinarySensor_0();
        self.initFields_AllBinaryOrientationSensor();
        self;
    }
    method getOrientation_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
}


JR.register('org::allbinary::input::gyro::AllBinaryOrientationSensor', org::allbinary::input::gyro::AllBinaryOrientationSensor);

