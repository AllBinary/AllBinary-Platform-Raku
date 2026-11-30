# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::persistance::KeyValuePersistance;
my $jci_GamePersistanceSingleton;
my $jsf_GamePersistanceSingleton__GAME_PERSISTANCE = Any;

class org::allbinary::game::configuration::persistance::GamePersistanceSingleton is org::allbinary::game::configuration::persistance::KeyValuePersistance {

    submethod TWEAK() { $jci_GamePersistanceSingleton or org::allbinary::game::configuration::persistance::GamePersistanceSingleton.jclinit; }

    method jclinit() {
        return if $jci_GamePersistanceSingleton;
        $jci_GamePersistanceSingleton = True;
        org::allbinary::game::configuration::persistance::KeyValuePersistance.jclinit;
        $jsf_GamePersistanceSingleton__GAME_PERSISTANCE = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').new.jinit_GamePersistanceSingleton_0();
    }
    method jsget_GAME_PERSISTANCE() is rw { $jci_GamePersistanceSingleton or org::allbinary::game::configuration::persistance::GamePersistanceSingleton.jclinit; $jsf_GamePersistanceSingleton__GAME_PERSISTANCE }

    method initFields_GamePersistanceSingleton() {
        self;
    }
    method getInstance_0() {
        $jci_GamePersistanceSingleton or org::allbinary::game::configuration::persistance::GamePersistanceSingleton.jclinit;
        return $jsf_GamePersistanceSingleton__GAME_PERSISTANCE;
    }
    method jinit_GamePersistanceSingleton_0() {
        self.jinit_KeyValuePersistance_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_SAVED_GAME_RECORD_ID);
        self.initFields_GamePersistanceSingleton();
        self;
    }
}


JR.register('org::allbinary::game::configuration::persistance::GamePersistanceSingleton', org::allbinary::game::configuration::persistance::GamePersistanceSingleton);

