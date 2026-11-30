# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::persistance::KeyValuePersistance;
my $jci_GameConfigurationPersistanceSingleton;
my $jsf_GameConfigurationPersistanceSingleton__GAME_PERSISTANCE = Any;

class org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton is org::allbinary::game::configuration::persistance::KeyValuePersistance {

    submethod TWEAK() { $jci_GameConfigurationPersistanceSingleton or org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton.jclinit; }

    method jclinit() {
        return if $jci_GameConfigurationPersistanceSingleton;
        $jci_GameConfigurationPersistanceSingleton = True;
        org::allbinary::game::configuration::persistance::KeyValuePersistance.jclinit;
        $jsf_GameConfigurationPersistanceSingleton__GAME_PERSISTANCE = JR.c('org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton').new.jinit_GameConfigurationPersistanceSingleton_0();
    }
    method jsget_GAME_PERSISTANCE() is rw { $jci_GameConfigurationPersistanceSingleton or org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton.jclinit; $jsf_GameConfigurationPersistanceSingleton__GAME_PERSISTANCE }

    method initFields_GameConfigurationPersistanceSingleton() {
        self;
    }
    method getInstance_0() {
        $jci_GameConfigurationPersistanceSingleton or org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton.jclinit;
        return $jsf_GameConfigurationPersistanceSingleton__GAME_PERSISTANCE;
    }
    method jinit_GameConfigurationPersistanceSingleton_0() {
        self.jinit_KeyValuePersistance_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_SAVED_GAME_CONFIGURATION_RECORD_ID);
        self.initFields_GameConfigurationPersistanceSingleton();
        self;
    }
}


JR.register('org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton', org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton);

