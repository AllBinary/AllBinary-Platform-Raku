# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::rms::RecordComparator;
my $jci_NullRecordComparator;
my $jsf_NullRecordComparator__NULL_RECORD_COMPARATOR = Any;

class org::allbinary::game::configuration::persistance::NullRecordComparator is java::lang::Object does javax::microedition::rms::RecordComparator {

    submethod TWEAK() { $jci_NullRecordComparator or org::allbinary::game::configuration::persistance::NullRecordComparator.jclinit; }

    method jclinit() {
        return if $jci_NullRecordComparator;
        $jci_NullRecordComparator = True;
        $jsf_NullRecordComparator__NULL_RECORD_COMPARATOR = JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').new.jinit_NullRecordComparator_0();
    }
    method jsget_NULL_RECORD_COMPARATOR() is rw { $jci_NullRecordComparator or org::allbinary::game::configuration::persistance::NullRecordComparator.jclinit; $jsf_NullRecordComparator__NULL_RECORD_COMPARATOR }

    method initFields_NullRecordComparator() {
        self;
    }

    method jinit_NullRecordComparator_0() {
        self.jinit_Object_0();
        self.initFields_NullRecordComparator();
        self;
    }
    method compare_2($rec1 is copy, $rec2 is copy) {
        return 0;
    }
}


JR.register('org::allbinary::game::configuration::persistance::NullRecordComparator', org::allbinary::game::configuration::persistance::NullRecordComparator);

