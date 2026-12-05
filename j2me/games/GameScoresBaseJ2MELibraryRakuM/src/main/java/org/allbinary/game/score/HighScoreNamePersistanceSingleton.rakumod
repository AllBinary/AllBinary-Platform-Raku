# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScoreNamePersistanceSingleton;
my $jsf_HighScoreNamePersistanceSingleton__SINGLETON = Any;

class org::allbinary::game::score::HighScoreNamePersistanceSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_platformRecordIdUtil is rw = Any;
    has $.jf_RECORD_ID is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_nameBasicArrayList is rw = Any;

    submethod TWEAK() { $jci_HighScoreNamePersistanceSingleton or org::allbinary::game::score::HighScoreNamePersistanceSingleton.jclinit; }

    method jclinit() {
        return if $jci_HighScoreNamePersistanceSingleton;
        $jci_HighScoreNamePersistanceSingleton = True;
        $jsf_HighScoreNamePersistanceSingleton__SINGLETON = JR.c('org::allbinary::game::score::HighScoreNamePersistanceSingleton').new.jinit_HighScoreNamePersistanceSingleton_0();
    }
    method jsget_SINGLETON() is rw { $jci_HighScoreNamePersistanceSingleton or org::allbinary::game::score::HighScoreNamePersistanceSingleton.jclinit; $jsf_HighScoreNamePersistanceSingleton__SINGLETON }

    method initFields_HighScoreNamePersistanceSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_platformRecordIdUtil = JR.c('org::allbinary::persistance::PlatformRecordIdUtil').getInstance_0();
        $!jf_RECORD_ID = '_SN';
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_nameBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_HighScoreNamePersistanceSingleton_0() {
        self.jinit_Object_0();
        self.initFields_HighScoreNamePersistanceSingleton();
        self;
    }
    method getInstance_0() {
        $jci_HighScoreNamePersistanceSingleton or org::allbinary::game::score::HighScoreNamePersistanceSingleton.jclinit;
        return $jsf_HighScoreNamePersistanceSingleton__SINGLETON;
    }
    method clear_0() {
        $!jf_name = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method deleteAll_2($abeClientInformation is copy, $gameInfo is copy) {
        my $size = $!jf_nameBasicArrayList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $integer = $!jf_nameBasicArrayList.jf_objectArray[$index];
            self.delete_3($abeClientInformation, $gameInfo, $integer.intValue_0());
        }
        }
        self.clear_0();
    }
    method getRecordId_1($abeClientInformation is copy) {
        return $!jf_platformRecordIdUtil.getRecordId_2($abeClientInformation, $!jf_RECORD_ID);
    }
    method delete_3($abeClientInformation is copy, $gameInfo is copy, $deleteId is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            if ((($recordStore).defined)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Closing RecordStore', self, $!jf_commonStrings.jf_delete);
                $recordStore.closeRecordStore_0();
            }; Nil; }
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Deleting: ').appendint_1($deleteId).toString_0(), self, $!jf_commonStrings.jf_delete);
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            $recordStore.deleteRecord_1($deleteId);
            CATCH { default {
                my $jcaughtN73241 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73241, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73241;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73241);
                }
            } }
        }
    }
    method getIds_0() {
        return $!jf_nameBasicArrayList;
    }
    method load_2($abeClientInformation is copy, $gameInfo is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            {
                if ((($recordStore).defined)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Closing RecordStore', self, $!jf_commonStrings.jf_LOAD);
                    $recordStore.closeRecordStore_0();
                }
                CATCH { default {
                    my $jcaughtN73796 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN73796, JR.c('javax::microedition::rms::RecordStoreException'))) {
                        my $e = $jcaughtN73796;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_LOAD, $e);
                    } else {
                        JR.throw($jcaughtN73796);
                    }
                } }
            }; Nil; }
            if ((JR.same($!jf_name, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING))) {
                my $LOADING_ID = 'Loading id: ';
                $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
                my $recordEnum = $recordStore.enumerateRecords_3(JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').jsget_NULL_RECORD_FILTER, JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').jsget_NULL_RECORD_COMPARATOR, True);
                my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
                my $recordAsBytes = Any;
                my $byteArrayInputStream = Any;
                my $inputStream = Any;
                while ($recordEnum.hasNextElement_0()) {
                    my $id = $recordEnum.nextRecordId_0();
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($LOADING_ID).appendint_1($id).toString_0(), self, $!jf_commonStrings.jf_LOAD);
                    $recordAsBytes = $!jf_tsUtil.getRecord_2($recordStore, $id);
                    $byteArrayInputStream = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($byteArrayInputStream);
                    while (($inputStream.available_0() > 0)) {
                        $!jf_name = $inputStream.readUTF_0();
                    }
                    $!jf_nameBasicArrayList.add_1($smallIntegerSingletonFactory.getAt_1($id));
                }
            }
            CATCH { default {
                my $jcaughtN73788 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73788, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73788;
            self.save_3($abeClientInformation, $gameInfo, $!jf_name);
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_EXCEPTION_LABEL).append_1(JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0().getStackTrace_1($e)).toString_0(), self, $!jf_commonStrings.jf_LOAD);
                } else {
                    JR.throw($jcaughtN73788);
                }
            } }
        }
        return $!jf_name;
    }
    method save_3($abeClientInformation is copy, $gameInfo is copy, $name is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            {
                if ((($recordStore).defined)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Closing RecordStore', self, $!jf_commonStrings.jf_SAVE);
                    $recordStore.closeRecordStore_0();
                }
                CATCH { default {
                    my $jcaughtN75205 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN75205, JR.c('javax::microedition::rms::RecordStoreException'))) {
                        my $e = $jcaughtN75205;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_SAVE, $e);
                    } else {
                        JR.throw($jcaughtN75205);
                    }
                } }
            }; Nil; }
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Saving: ').append_1($name).toString_0(), self, $!jf_commonStrings.jf_SAVE);
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            my $byteArrayOutputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $outputStream = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($byteArrayOutputStream);
            $outputStream.writeUTF_1($name);
            my $savedGameBytes = $byteArrayOutputStream.toByteArray_0();
            $recordStore.addRecord_3($savedGameBytes, 0, $savedGameBytes.elems);
            $!jf_name = $name;
            CATCH { default {
                my $jcaughtN75197 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75197, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75197;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_SAVE, $e);
                } else {
                    JR.throw($jcaughtN75197);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::score::HighScoreNamePersistanceSingleton', org::allbinary::game::score::HighScoreNamePersistanceSingleton);

