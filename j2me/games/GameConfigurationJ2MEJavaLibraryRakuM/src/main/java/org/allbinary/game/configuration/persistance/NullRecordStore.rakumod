# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::rms::RecordStore;
my $jci_NullRecordStore;
my $jsf_NullRecordStore__NULL_RECORD_STORE = Any;

class org::allbinary::game::configuration::persistance::NullRecordStore is javax::microedition::rms::RecordStore {

    submethod TWEAK() { $jci_NullRecordStore or org::allbinary::game::configuration::persistance::NullRecordStore.jclinit; }

    method jclinit() {
        return if $jci_NullRecordStore;
        $jci_NullRecordStore = True;
        javax::microedition::rms::RecordStore.jclinit;
        $jsf_NullRecordStore__NULL_RECORD_STORE = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').new.jinit_NullRecordStore_0();
    }
    method jsget_NULL_RECORD_STORE() is rw { $jci_NullRecordStore or org::allbinary::game::configuration::persistance::NullRecordStore.jclinit; $jsf_NullRecordStore__NULL_RECORD_STORE }

    method initFields_NullRecordStore() {
        self;
    }

    method jinit_NullRecordStore_0() {
        self.jinit_RecordStore_0();
        self.initFields_NullRecordStore();
        self;
    }
}


JR.register('org::allbinary::game::configuration::persistance::NullRecordStore', org::allbinary::game::configuration::persistance::NullRecordStore);

