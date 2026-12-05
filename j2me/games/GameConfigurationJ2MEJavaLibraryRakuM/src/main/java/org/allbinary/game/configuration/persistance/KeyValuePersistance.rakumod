# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::persistance::BasicPersitance;
my $jci_KeyValuePersistance;

class org::allbinary::game::configuration::persistance::KeyValuePersistance is org::allbinary::game::configuration::persistance::BasicPersitance {
    has $.jf_tsUtil is rw = Any;

    submethod TWEAK() { $jci_KeyValuePersistance or org::allbinary::game::configuration::persistance::KeyValuePersistance.jclinit; }

    method jclinit() {
        return if $jci_KeyValuePersistance;
        $jci_KeyValuePersistance = True;
        org::allbinary::game::configuration::persistance::BasicPersitance.jclinit;
    }

    method initFields_KeyValuePersistance() {
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        self;
    }
    method jinit_KeyValuePersistance_1($recordId is copy) {
        self.jinit_BasicPersitance_1($recordId);
        self.initFields_KeyValuePersistance();
        self;
    }
    method loadAll_1($abeClientInformation is copy) {
        self.loadAllSize_2($abeClientInformation, 1);
    }
    method loadAllSize_2($abeClientInformation is copy, $size is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            if ((($recordStore).defined)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.jf_persistanceStrings.jf_CLOSING_RECORDSTORE, self, self.jf_persistanceStrings.jf_LOAD_ALL);
                $recordStore.closeRecordStore_0();
            }; Nil; }
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            my $recordEnum = $recordStore.enumerateRecords_3(JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').jsget_NULL_RECORD_FILTER, JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').jsget_NULL_RECORD_COMPARATOR, True);
            my $hashtable = Any;
            my $name = Any;
            my $value = Any;
            my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $recordAsBytes = Any;
            my $byteArrayInputStream = Any;
            my $inputStream = Any;
            while ($recordEnum.hasNextElement_0()) {
                my $id = $recordEnum.nextRecordId_0();
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                self.jf_logUtil.putF_3($stringBuffer.append_1(self.jf_persistanceStrings.jf_LOADING_ID).appendint_1($id).toString_0(), self, self.jf_persistanceStrings.jf_LOAD_ALL);
                $recordAsBytes = $!jf_tsUtil.getRecord_2($recordStore, $id);
                if ((($recordAsBytes).defined)) {
                    $byteArrayInputStream = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($byteArrayInputStream);
                    $hashtable = JR.c('org::allbinary::util::ABHashtable').new.jinit_ABHashtable_0();
                    {
                        my $index = 0;
                        loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                        $name = $inputStream.readUTF_0();
                        $inputStream.readUTF_0();
                        $value = $inputStream.readUTF_0();
                        $hashtable.put_2($name, $value);
                    }
                    }
                    self.jf_valueList.add_1($hashtable);
                    self.jf_idList.add_1($smallIntegerSingletonFactory.getAt_1($id));
                }
            }
            CATCH { default {
                my $jcaughtN71857 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71857, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71857;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71857);
                }
            } }
        }
    }
    method save_2($abeClientInformation is copy, $hashtable is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            if ((($recordStore).defined)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.jf_persistanceStrings.jf_CLOSING_RECORDSTORE, self, self.jf_commonStrings.jf_SAVE);
                $recordStore.closeRecordStore_0();
            }; Nil; }
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_persistanceStrings.jf_SAVING).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($hashtable)).toString_0(), self, self.jf_commonStrings.jf_SAVE);
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            my $byteArrayOutputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $outputStream = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($byteArrayOutputStream);
            my $value = Any;
            my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
            my $objectArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($hashtable);
            my $anyType = Any;
            my $size = $objectArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $outputStream.writeUTF_1($objectArray[$index]);
                $outputStream.writeUTF_1($commonSeps.jf_EQUALS);
                $anyType = $objectArray[$index];
                $value = $hashtable.get_1($anyType);
                $outputStream.writeUTF_1($value);
            }
            }
            my $tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
            my $savedGameBytes = $tsUtil.getByteArray_1($byteArrayOutputStream.toString_0());
            $recordStore.addRecord_3($savedGameBytes, 0, $savedGameBytes.elems);
            CATCH { default {
                my $jcaughtN73302 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73302, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73302;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73302);
                }
            } }
        }
    }
    method get_1($index is copy) {
        my $hashtable = self.jf_valueList.jf_objectArray[$index];
        return $hashtable;
    }
}


JR.register('org::allbinary::game::configuration::persistance::KeyValuePersistance', org::allbinary::game::configuration::persistance::KeyValuePersistance);

