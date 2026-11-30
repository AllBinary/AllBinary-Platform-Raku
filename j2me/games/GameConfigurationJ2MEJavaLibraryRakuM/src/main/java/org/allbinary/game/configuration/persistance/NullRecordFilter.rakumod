# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::rms::RecordFilter;
my $jci_NullRecordFilter;
my $jsf_NullRecordFilter__NULL_RECORD_FILTER = Any;

class org::allbinary::game::configuration::persistance::NullRecordFilter is java::lang::Object does javax::microedition::rms::RecordFilter {

    submethod TWEAK() { $jci_NullRecordFilter or org::allbinary::game::configuration::persistance::NullRecordFilter.jclinit; }

    method jclinit() {
        return if $jci_NullRecordFilter;
        $jci_NullRecordFilter = True;
        $jsf_NullRecordFilter__NULL_RECORD_FILTER = JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').new.jinit_NullRecordFilter_0();
    }
    method jsget_NULL_RECORD_FILTER() is rw { $jci_NullRecordFilter or org::allbinary::game::configuration::persistance::NullRecordFilter.jclinit; $jsf_NullRecordFilter__NULL_RECORD_FILTER }

    method initFields_NullRecordFilter() {
        self;
    }

    method jinit_NullRecordFilter_0() {
        self.jinit_Object_0();
        self.initFields_NullRecordFilter();
        self;
    }
    method matches_1($candidate is copy) {
        return True;
    }
}


JR.register('org::allbinary::game::configuration::persistance::NullRecordFilter', org::allbinary::game::configuration::persistance::NullRecordFilter);

