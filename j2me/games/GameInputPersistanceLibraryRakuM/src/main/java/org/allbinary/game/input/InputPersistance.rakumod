# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::persistance::BasicPersitance;
my $jci_InputPersistance;

class org::allbinary::game::input::InputPersistance is org::allbinary::game::configuration::persistance::BasicPersitance {
    has $.jf_tsUtil is rw = Any;
    has $.jf_hashtableUtil is rw = Any;

    submethod TWEAK() { $jci_InputPersistance or org::allbinary::game::input::InputPersistance.jclinit; }

    method jclinit() {
        return if $jci_InputPersistance;
        $jci_InputPersistance = True;
        org::allbinary::game::configuration::persistance::BasicPersitance.jclinit;
    }

    method initFields_InputPersistance() {
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_hashtableUtil = JR.c('org::allbinary::util::HashtableUtil').getInstance_0();
        self;
    }
    method jinit_InputPersistance_1($name is copy) {
        self.jinit_BasicPersitance_1($name);
        self.initFields_InputPersistance();
        self;
    }
    method loadAll_1($abeClientInformation is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            if ((($recordStore).defined)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.jf_persistanceStrings.jf_CLOSING_RECORDSTORE, self, self.jf_persistanceStrings.jf_LOAD_ALL);
                $recordStore.closeRecordStore_0();
            }; Nil; }
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            my $recordEnum = $recordStore.enumerateRecords_3(JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').jsget_NULL_RECORD_FILTER, JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').jsget_NULL_RECORD_COMPARATOR, True);
            my $gameActionInputId = 0;
            my $inputId = 0;
            my $gameActionInput = Any;
            my $input = Any;
            my $hashtable = Any;
            my $gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyMappingFactory').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
            my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
            my $stdUtil = JR.c('org::allbinary::logic::StdUtil').getInstance_0();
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
                    $hashtable = $stdUtil.createHashtable_0();
                    my $value = 0;
                    while (($inputStream.available_0() > 0)) {
                        my $gameActionInputIdAsString = $inputStream.readUTF_0();
                        $value = JR.c('java::lang::Integer').parseInt_1($gameActionInputIdAsString);
                        $gameActionInputId = $value;
                        $inputStream.readUTF_0();
                        $value = JR.c('java::lang::Integer').parseInt_1($inputStream.readUTF_0());
                        $inputId = $value;
                        $gameActionInput = $gameKeyFactory.getGameKey_1(JR.i32($gameActionInputId));
                        $input = $inputFactory.getInstanceById_1(JR.i32($inputId));
                        if (((JR.same($input, $inputFactory.jf_NO_INPUT)) || (!($gameActionInput).defined))) {
                            $stringBuffer.delete_2(0, $stringBuffer.length_0());
                            if ((JR.same($input, $inputFactory.jf_NO_INPUT))) {
                                $stringBuffer.append_1(self.jf_persistanceStrings.jf_ERROR_LOADING_ID);
                                $stringBuffer.appendlong_1($inputId);
                                $stringBuffer.append_1(self.jf_persistanceStrings.jf_GAME_ACTION_INPUT);
                                $stringBuffer.appendlong_1($gameActionInputId);
                                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, self.jf_persistanceStrings.jf_LOAD_ALL);
                            }
                            if ((!($gameActionInput).defined)) {
                                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                                $stringBuffer.append_1(self.jf_persistanceStrings.jf_ERROR_LOADING);
                                $stringBuffer.appendlong_1($gameActionInputId);
                                $stringBuffer.append_1(self.jf_persistanceStrings.jf_ID);
                                $stringBuffer.appendlong_1($inputId);
                                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, self.jf_persistanceStrings.jf_LOAD_ALL);
                            }
                        } else {
                        }
                        $hashtable.put_2($input, $gameActionInput);
                    }
                    self.jf_valueList.add_1($hashtable);
                    self.jf_idList.add_1($smallIntegerSingletonFactory.getAt_1($id));
                } else {
                }
            }
            CATCH { default {
                my $jcaughtN72849 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72849, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72849;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72849);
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
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.append_1(self.jf_persistanceStrings.jf_SAVING).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($hashtable)).toString_0(), self, self.jf_commonStrings.jf_SAVE);
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($abeClientInformation), True);
            my $byteArrayOutputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $outputStream = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($byteArrayOutputStream);
            my $gameActionInput = Any;
            my $list = Any;
            my $input = Any;
            my $savedGameBytes = Any;
            my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
            my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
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
                    my $gameActionInputIdAsString = $smallIntegerSingletonFactory.getAt_1($gameActionInput.getId_0()).toString_0();
                    $outputStream.writeUTF_1($gameActionInputIdAsString);
                    $outputStream.writeUTF_1($commonSeps.jf_EQUALS);
                    $input = $list.jf_objectArray[$index2];
                    my $inputIdAsString = $smallIntegerSingletonFactory.getAt_1($input.getId_0()).toString_0();
                    $outputStream.writeUTF_1($inputIdAsString);
                }
                }
            }
            }
            $savedGameBytes = $byteArrayOutputStream.toByteArray_0();
            $recordStore.addRecord_3($savedGameBytes, 0, $savedGameBytes.elems);
            CATCH { default {
                my $jcaughtN75367 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75367, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75367;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75367);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::input::InputPersistance', org::allbinary::game::input::InputPersistance);

