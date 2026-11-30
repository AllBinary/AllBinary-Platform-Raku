# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionGestureConfigurationFactory;
my $jsf_MotionGestureConfigurationFactory__config = Any;

class org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory is java::lang::Object {

    submethod TWEAK() { $jci_MotionGestureConfigurationFactory or org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureConfigurationFactory;
        $jci_MotionGestureConfigurationFactory = True;
        $jsf_MotionGestureConfigurationFactory__config = JR.c('org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration').new.jinit_MotionGestureConfiguration_0();
    }
    method jsget_config() is rw { $jci_MotionGestureConfigurationFactory or org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory.jclinit; $jsf_MotionGestureConfigurationFactory__config }

    method initFields_MotionGestureConfigurationFactory() {
        self;
    }
    method jinit_MotionGestureConfigurationFactory_0() {
        self.jinit_Object_0();
        self.initFields_MotionGestureConfigurationFactory();
        self;
    }
    method getInstance_0() {
        $jci_MotionGestureConfigurationFactory or org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory.jclinit;
        return $jsf_MotionGestureConfigurationFactory__config;
    }
}


JR.register('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory', org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory);

