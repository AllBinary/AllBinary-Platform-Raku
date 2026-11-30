# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvancedRTSProperties;

class org::allbinary::game::layer::AdvancedRTSProperties is java::lang::Object {
    has $.jf_shakeListener is rw = Any;
    has $.jf_vibration is rw = Any;
    has $.jf_duration is rw = 0;
    has $.jf_waypointBehaviorBase is rw = Any;

    submethod TWEAK() { $jci_AdvancedRTSProperties or org::allbinary::game::layer::AdvancedRTSProperties.jclinit; }

    method jclinit() {
        return if $jci_AdvancedRTSProperties;
        $jci_AdvancedRTSProperties = True;
    }

    method initFields_AdvancedRTSProperties() {
        self;
    }
    method createPropertiesSimulated_0() {
        $jci_AdvancedRTSProperties or org::allbinary::game::layer::AdvancedRTSProperties.jclinit;
        return JR.c('org::allbinary::game::layer::AdvancedRTSProperties').new.jinit_AdvancedRTSProperties_4(JR.c('org::allbinary::animation::transition::shake::NoShakeAnimationListener').jsget_NO_SHAKE_ANIMATION_LISTENER, JR.c('org::allbinary::media::AllBinaryNoVibration').jsget_NO_VIBRATION, 0, JR.c('org::allbinary::game::layer::WaypointBehaviorBase').new.jinit_WaypointBehaviorBase_0());
    }
    method createProperties_0() {
        $jci_AdvancedRTSProperties or org::allbinary::game::layer::AdvancedRTSProperties.jclinit;
        return JR.c('org::allbinary::game::layer::AdvancedRTSProperties').new.jinit_AdvancedRTSProperties_4(JR.c('org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory').getInstance_0(), JR.c('org::allbinary::media::AllBinaryVibration').getInstance_0(), JR.arith('MULTIPLY', JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_VIBRATION.getValue_0().intValue_0(), 100), JR.c('org::allbinary::game::layer::WaypointBehaviorBase').new.jinit_WaypointBehaviorBase_0());
    }
    method jinit_AdvancedRTSProperties_4($shakeListener is copy, $vibration is copy, $duration is copy, $waypointBehaviorBase is copy) {
        self.jinit_Object_0();
        self.initFields_AdvancedRTSProperties();
        $!jf_shakeListener = $shakeListener;
        $!jf_vibration = $vibration;
        $!jf_duration = $duration;
        $!jf_waypointBehaviorBase = $waypointBehaviorBase;
        self;
    }
}


JR.register('org::allbinary::game::layer::AdvancedRTSProperties', org::allbinary::game::layer::AdvancedRTSProperties);

