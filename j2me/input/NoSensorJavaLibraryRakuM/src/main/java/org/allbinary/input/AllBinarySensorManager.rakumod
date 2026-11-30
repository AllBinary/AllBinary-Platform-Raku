# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinarySensorManager;
my $jsf_AllBinarySensorManager__instance = Any;

class org::allbinary::input::AllBinarySensorManager is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_ORIENTATION_SENSOR_INPUT is rw = Any;
    has $.jf_ORIENTATION_TYPE is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_AllBinarySensorManager or org::allbinary::input::AllBinarySensorManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinarySensorManager;
        $jci_AllBinarySensorManager = True;
        $jsf_AllBinarySensorManager__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_AllBinarySensorManager or org::allbinary::input::AllBinarySensorManager.jclinit; $jsf_AllBinarySensorManager__instance }

    method initFields_AllBinarySensorManager() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input';
        $!jf_ORIENTATION_TYPE = 'Orientation Type';
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_AllBinarySensorManager or org::allbinary::input::AllBinarySensorManager.jclinit;
        if ((JR.same($jsf_AllBinarySensorManager__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_AllBinarySensorManager__instance = JR.c('org::allbinary::input::AllBinarySensorManager').new.jinit_AllBinarySensorManager_0();
        }
        return $jsf_AllBinarySensorManager__instance;
    }
    method jinit_AllBinarySensorManager_0() {
        self.jinit_Object_0();
        self.initFields_AllBinarySensorManager();
        {
            JR.c('org::allbinary::input::gyro::GyroSensorFactory').init_0();
            JR.c('org::allbinary::input::accelerometer::AccelerometerSensorFactory').init_0();
            CATCH { default {
                my $jcaughtN68871 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68871, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68871;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN68871);
                }
            } }
        }
        self;
    }
    method init_0() {
    }
    method getSensorNamesList_0() {
        return $!jf_list;
    }
    method shutdown_0() {
    }
}


JR.register('org::allbinary::input::AllBinarySensorManager', org::allbinary::input::AllBinarySensorManager);

