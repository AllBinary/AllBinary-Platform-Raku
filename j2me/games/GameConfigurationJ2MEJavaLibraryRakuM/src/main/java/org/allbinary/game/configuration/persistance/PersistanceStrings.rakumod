# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
my $jci_PersistanceStrings;
my $jsf_PersistanceStrings__instance = Any;

class org::allbinary::game::configuration::persistance::PersistanceStrings is java::lang::Object {
    has $.jf_SAVING is rw = Any;
    has $.jf_NUMBER_OF_RECORDS is rw = Any;
    has $.jf_LOADING_ID is rw = Any;
    has $.jf_LOAD_ALL is rw = Any;
    has $.jf_DELETING_WITH_ID is rw = Any;
    has $.jf_CLOSING_RECORDSTORE is rw = Any;
    has $.jf_NOT_SAVING is rw = Any;
    has $.jf_ERROR_LOADING is rw = Any;
    has $.jf_ERROR_LOADING_ID is rw = Any;
    has $.jf_ID is rw = Any;
    has $.jf_GAME_ACTION_INPUT is rw = Any;

    submethod TWEAK() { $jci_PersistanceStrings or org::allbinary::game::configuration::persistance::PersistanceStrings.jclinit; }

    method jclinit() {
        return if $jci_PersistanceStrings;
        $jci_PersistanceStrings = True;
        $jsf_PersistanceStrings__instance = JR.c('org::allbinary::game::configuration::persistance::PersistanceStrings').new.jinit_PersistanceStrings_0();
    }
    method jsget_instance() is rw { $jci_PersistanceStrings or org::allbinary::game::configuration::persistance::PersistanceStrings.jclinit; $jsf_PersistanceStrings__instance }

    method initFields_PersistanceStrings() {
        $!jf_SAVING = 'Saving: ';
        $!jf_NUMBER_OF_RECORDS = 'Number of records: ';
        $!jf_LOADING_ID = 'Loading data with id: ';
        $!jf_LOAD_ALL = 'loadAll';
        $!jf_DELETING_WITH_ID = 'Deleting data with id: ';
        $!jf_CLOSING_RECORDSTORE = 'Closing RecordStore';
        $!jf_NOT_SAVING = 'Not Saving: ';
        $!jf_ERROR_LOADING = 'Error Loading gameActionInput: ';
        $!jf_ERROR_LOADING_ID = 'Error Loading id: ';
        $!jf_ID = ' id: ';
        $!jf_GAME_ACTION_INPUT = ' GameActionInput: ';
        self;
    }

    method jinit_PersistanceStrings_0() {
        self.jinit_Object_0();
        self.initFields_PersistanceStrings();
        self;
    }
    method getInstance_0() {
        $jci_PersistanceStrings or org::allbinary::game::configuration::persistance::PersistanceStrings.jclinit;
        return $jsf_PersistanceStrings__instance;
    }
}


JR.register('org::allbinary::game::configuration::persistance::PersistanceStrings', org::allbinary::game::configuration::persistance::PersistanceStrings);

