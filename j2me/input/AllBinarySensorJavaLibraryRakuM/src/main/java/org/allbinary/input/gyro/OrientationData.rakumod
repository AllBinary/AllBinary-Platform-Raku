# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrientationData;
my $jsf_OrientationData__SINGLETON = Any;

class org::allbinary::input::gyro::OrientationData is java::lang::Object {
    has $.jf_ORIENTATION_SENSOR_INPUT is rw = Any;
    has $.jf_ORIENTATION_TYPE is rw = Any;

    submethod TWEAK() { $jci_OrientationData or org::allbinary::input::gyro::OrientationData.jclinit; }

    method jclinit() {
        return if $jci_OrientationData;
        $jci_OrientationData = True;
        $jsf_OrientationData__SINGLETON = JR.c('org::allbinary::input::gyro::OrientationData').new.jinit_OrientationData_0();
    }
    method jsget_SINGLETON() is rw { $jci_OrientationData or org::allbinary::input::gyro::OrientationData.jclinit; $jsf_OrientationData__SINGLETON }

    method initFields_OrientationData() {
        $!jf_ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input';
        $!jf_ORIENTATION_TYPE = 'Orientation Type';
        self;
    }
    method jinit_OrientationData_0() {
        self.jinit_Object_0();
        self.initFields_OrientationData();
        self;
    }
    method getInstance_0() {
        $jci_OrientationData or org::allbinary::input::gyro::OrientationData.jclinit;
        return $jsf_OrientationData__SINGLETON;
    }
}


JR.register('org::allbinary::input::gyro::OrientationData', org::allbinary::input::gyro::OrientationData);

