# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
my $jci_GamePersistanceStrings;
my $jsf_GamePersistanceStrings__instance = Any;

class org::allbinary::game::configuration::persistance::GamePersistanceStrings is java::lang::Object {
    has $.jf_SAVED_GAME_RECORD_ID is rw = Any;
    has $.jf_SAVED_GAME_CONFIGURATION_RECORD_ID is rw = Any;
    has $.jf_DEFAULT_INPUT_MAPPING_RECORD_ID is rw = Any;
    has $.jf_SAVED_INPUT_CONFIGURATION_RECORD_ID is rw = Any;

    submethod TWEAK() { $jci_GamePersistanceStrings or org::allbinary::game::configuration::persistance::GamePersistanceStrings.jclinit; }

    method jclinit() {
        return if $jci_GamePersistanceStrings;
        $jci_GamePersistanceStrings = True;
        $jsf_GamePersistanceStrings__instance = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').new.jinit_GamePersistanceStrings_0();
    }
    method jsget_instance() is rw { $jci_GamePersistanceStrings or org::allbinary::game::configuration::persistance::GamePersistanceStrings.jclinit; $jsf_GamePersistanceStrings__instance }

    method initFields_GamePersistanceStrings() {
        $!jf_SAVED_GAME_RECORD_ID = '_SG';
        $!jf_SAVED_GAME_CONFIGURATION_RECORD_ID = '_SGC';
        $!jf_DEFAULT_INPUT_MAPPING_RECORD_ID = '_DIM';
        $!jf_SAVED_INPUT_CONFIGURATION_RECORD_ID = '_SIC';
        self;
    }

    method jinit_GamePersistanceStrings_0() {
        self.jinit_Object_0();
        self.initFields_GamePersistanceStrings();
        self;
    }
    method getInstance_0() {
        $jci_GamePersistanceStrings or org::allbinary::game::configuration::persistance::GamePersistanceStrings.jclinit;
        return $jsf_GamePersistanceStrings__instance;
    }
}


JR.register('org::allbinary::game::configuration::persistance::GamePersistanceStrings', org::allbinary::game::configuration::persistance::GamePersistanceStrings);

