# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::persistance::BasicPersitance;
my $jci_InputPersistance;

class org::allbinary::game::input::InputPersistance is org::allbinary::game::configuration::persistance::BasicPersitance {
    has $.jf_hashtableUtil is rw = Any;

    submethod TWEAK() { $jci_InputPersistance or org::allbinary::game::input::InputPersistance.jclinit; }

    method jclinit() {
        return if $jci_InputPersistance;
        $jci_InputPersistance = True;
        org::allbinary::game::configuration::persistance::BasicPersitance.jclinit;
    }

    method initFields_InputPersistance() {
        $!jf_hashtableUtil = JR.c('org::allbinary::util::HashtableUtil').getInstance_0();
        self;
    }
    method jinit_InputPersistance_1($name is copy) {
        self.jinit_BasicPersitance_1($name);
        self.initFields_InputPersistance();
        self;
    }
    method loadAll_1($abeClientInformation is copy) {
        my $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
        my $recordEnum = $recordStore.enumerateRecords_3(JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').jsget_NULL_RECORD_FILTER, JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').jsget_NULL_RECORD_COMPARATOR, True);
        my $hashtable = Any;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $id = 0;
        while ($recordEnum.hasNextElement_0()) {
            $id = $recordEnum.nextRecordId_0();
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            self.jf_logUtil.putF_3($stringBuffer.append_1(self.jf_persistanceStrings.jf_LOADING_ID).appendint_1($id).toString_0(), self, self.jf_persistanceStrings.jf_LOAD_ALL);
            $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
            self.jf_valueList.add_1($hashtable);
            self.jf_idList.add_1($smallIntegerSingletonFactory.getAt_1($id));
        }
        $recordStore.closeRecordStore_0();
    }
    method save_2($abeClientInformation is copy, $hashtable is copy) {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_persistanceStrings.jf_NOT_SAVING).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($hashtable)).toString_0(), self, self.jf_commonStrings.jf_SAVE);
        my $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
        my $gameActionInput = Any;
        my $list = Any;
        my $input = Any;
        my $inputObjectArray = $!jf_hashtableUtil.getKeysAsArray_1($hashtable);
        my $size = $inputObjectArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $gameActionInput = $inputObjectArray[$index];
            $list = $hashtable.get_1($inputObjectArray[$index]);
            {
                my $index2 = 0;
                loop (; ($index2 < $list.size_0()); JR.inc('INT', $index2, 1)) {
                $input = $list.get_1($index2);
            }
            }
        }
        }
        $recordStore.closeRecordStore_0();
    }
}


JR.register('org::allbinary::game::input::InputPersistance', org::allbinary::game::input::InputPersistance);

