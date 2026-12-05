# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicPersitance;

class org::allbinary::game::configuration::persistance::BasicPersitance is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_persistanceStrings is rw = Any;
    has $.jf_platformRecordIdUtil is rw = Any;
    has $.jf_recordId is rw = Any;
    has $.jf_valueList is rw = Any;
    has $.jf_idList is rw = Any;

    submethod TWEAK() { $jci_BasicPersitance or org::allbinary::game::configuration::persistance::BasicPersitance.jclinit; }

    method jclinit() {
        return if $jci_BasicPersitance;
        $jci_BasicPersitance = True;
    }

    method initFields_BasicPersitance() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_persistanceStrings = JR.c('org::allbinary::game::configuration::persistance::PersistanceStrings').getInstance_0();
        $!jf_platformRecordIdUtil = JR.c('org::allbinary::persistance::PlatformRecordIdUtil').getInstance_0();
        $!jf_valueList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_idList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_BasicPersitance_1($recordId is copy) {
        self.jinit_Object_0();
        self.initFields_BasicPersitance();
        $!jf_recordId = $recordId;
        self;
    }
    method deleteRecoreStore_1($abeClientInformation is copy) {
        JR.c('javax::microedition::rms::RecordStore').deleteRecordStore_1(self.getRecordId_1($abeClientInformation));
    }
    method deleteAll_1($abeClientInformation is copy) {
        my $size = $!jf_idList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $integer = $!jf_idList.jf_objectArray[$index];
            self.delete_2($abeClientInformation, $integer.intValue_0());
        }
        }
        self.clear_0();
    }
    method delete_2($abeClientInformation is copy, $deleteId is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            if ((($recordStore).defined)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_persistanceStrings.jf_CLOSING_RECORDSTORE, self, $!jf_commonStrings.jf_delete);
                $recordStore.closeRecordStore_0();
            }; Nil; }
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_persistanceStrings.jf_DELETING_WITH_ID).appendint_1($deleteId).toString_0(), self, $!jf_commonStrings.jf_delete);
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            $recordStore.deleteRecord_1($deleteId);
            CATCH { default {
                my $jcaughtN69820 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69820, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69820;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69820);
                }
            } }
        }
    }
    method getRecordId_1($abeClientInformation is copy) {
        return $!jf_platformRecordIdUtil.getRecordId_2($abeClientInformation, $!jf_recordId);
    }
    method getList_0() {
        return $!jf_valueList;
    }
    method getIds_0() {
        return $!jf_idList;
    }
    method clear_0() {
        $!jf_valueList.clear_0();
        $!jf_idList.clear_0();
    }
}


JR.register('org::allbinary::game::configuration::persistance::BasicPersitance', org::allbinary::game::configuration::persistance::BasicPersitance);

