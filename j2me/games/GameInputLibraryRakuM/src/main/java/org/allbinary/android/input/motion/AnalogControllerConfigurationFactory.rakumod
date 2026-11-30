# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogControllerConfigurationFactory;
my $jsf_AnalogControllerConfigurationFactory__instance = Any;

class org::allbinary::android::input::motion::AnalogControllerConfigurationFactory is java::lang::Object {
    has $.jf_SCALE_FACTOR is rw = 0;
    has $.jf_SCALE_VALUE is rw = 0;
    has $.jf_available is rw = False;
    has $.jf_analogControllerConfigurationEvent is rw = Any;

    submethod TWEAK() { $jci_AnalogControllerConfigurationFactory or org::allbinary::android::input::motion::AnalogControllerConfigurationFactory.jclinit; }

    method jclinit() {
        return if $jci_AnalogControllerConfigurationFactory;
        $jci_AnalogControllerConfigurationFactory = True;
        $jsf_AnalogControllerConfigurationFactory__instance = JR.c('org::allbinary::android::input::motion::AnalogControllerConfigurationFactory').new.jinit_AnalogControllerConfigurationFactory_0();
    }
    method jsget_instance() is rw { $jci_AnalogControllerConfigurationFactory or org::allbinary::android::input::motion::AnalogControllerConfigurationFactory.jclinit; $jsf_AnalogControllerConfigurationFactory__instance }

    method initFields_AnalogControllerConfigurationFactory() {
        $!jf_SCALE_FACTOR = JR.c('org::allbinary::logic::math::ScaleFactorFactory').getInstance_0().jf_DEFAULT_SCALE_FACTOR;
        $!jf_SCALE_VALUE = JR.c('org::allbinary::logic::math::ScaleFactorFactory').getInstance_0().jf_DEFAULT_SCALE_VALUE;
        $!jf_analogControllerConfigurationEvent = JR.c('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent').new.jinit_AnalogControllerConfigurationEvent_1(self);
        self;
    }
    method getInstance_0() {
        $jci_AnalogControllerConfigurationFactory or org::allbinary::android::input::motion::AnalogControllerConfigurationFactory.jclinit;
        return $jsf_AnalogControllerConfigurationFactory__instance;
    }
    method jinit_AnalogControllerConfigurationFactory_0() {
        self.jinit_Object_0();
        self.initFields_AnalogControllerConfigurationFactory();
        self;
    }
    method isAvailable_0() {
        return $!jf_available;
    }
    method setAvailable_1($available is copy) {
        $!jf_available = $available;
        JR.c('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler').getInstance_0().fireEvent_1($!jf_analogControllerConfigurationEvent);
    }
}


JR.register('org::allbinary::android::input::motion::AnalogControllerConfigurationFactory', org::allbinary::android::input::motion::AnalogControllerConfigurationFactory);

