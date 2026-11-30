# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameSpeed;
my $jsf_GameSpeed__instance = Any;

class org::allbinary::game::configuration::GameSpeed is java::lang::Object {

    submethod TWEAK() { $jci_GameSpeed or org::allbinary::game::configuration::GameSpeed.jclinit; }

    method jclinit() {
        return if $jci_GameSpeed;
        $jci_GameSpeed = True;
        $jsf_GameSpeed__instance = JR.c('org::allbinary::game::configuration::GameSpeed').new.jinit_GameSpeed_0();
    }
    method jsget_instance() is rw { $jci_GameSpeed or org::allbinary::game::configuration::GameSpeed.jclinit; $jsf_GameSpeed__instance }

    method initFields_GameSpeed() {
        self;
    }

    method jinit_GameSpeed_0() {
        self.jinit_Object_0();
        self.initFields_GameSpeed();
        self;
    }
    method getSpeed_0() {
        my $speedGameConfiguration = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_SPEED;
        return (JR.i32(JR.i32($speedGameConfiguration.getMaxValue_0().intValue_0() - $speedGameConfiguration.getValue_0().intValue_0()) + 1));
    }
    method getDelay_0() {
        my $speedGameConfiguration = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_SPEED;
        return JR.i32(19 * (JR.i32($speedGameConfiguration.getMaxValue_0().intValue_0() - $speedGameConfiguration.getValue_0().intValue_0())));
    }
    method getInstance_0() {
        $jci_GameSpeed or org::allbinary::game::configuration::GameSpeed.jclinit;
        return $jsf_GameSpeed__instance;
    }
}


JR.register('org::allbinary::game::configuration::GameSpeed', org::allbinary::game::configuration::GameSpeed);

