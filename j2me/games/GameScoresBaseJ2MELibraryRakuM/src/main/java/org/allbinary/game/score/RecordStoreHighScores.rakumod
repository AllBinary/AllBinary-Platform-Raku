# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScores;
my $jci_RecordStoreHighScores;
my $jsf_RecordStoreHighScores__hashTable = Any;

class org::allbinary::game::score::RecordStoreHighScores is org::allbinary::game::score::HighScores {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_platformRecordIdUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_RECORD_ID is rw = Any;
    has $.jf_MAXHIGHSCORES is rw = 0;
    has $.jf_gameInfo is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_recordComparatorInterface is rw = Any;

    submethod TWEAK() { $jci_RecordStoreHighScores or org::allbinary::game::score::RecordStoreHighScores.jclinit; }

    method jclinit() {
        return if $jci_RecordStoreHighScores;
        $jci_RecordStoreHighScores = True;
        org::allbinary::game::score::HighScores.jclinit;
        $jsf_RecordStoreHighScores__hashTable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
    }
    method jsget_hashTable() is rw { $jci_RecordStoreHighScores or org::allbinary::game::score::RecordStoreHighScores.jclinit; $jsf_RecordStoreHighScores__hashTable }

    method initFields_RecordStoreHighScores() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_platformRecordIdUtil = JR.c('org::allbinary::persistance::PlatformRecordIdUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_RECORD_ID = '_HS';
        $!jf_MAXHIGHSCORES = 100;
        self;
    }
    method jinit_RecordStoreHighScores_6($abeClientInformation is copy, $gameInfo is copy, $name is copy, $heading is copy, $columnTwoHeading is copy, $recordComparatorInterface is copy) {
        self.jinit_HighScores_3($name, $heading, $columnTwoHeading);
        self.initFields_RecordStoreHighScores();
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_gameInfo = $gameInfo;
        $!jf_recordComparatorInterface = $recordComparatorInterface;
        self.load_0();
        self;
    }
    method getInstance_6($abeClientInformation is copy, $gameInfo is copy, $highScoreName is copy, $heading is copy, $columnTwoHeading is copy, $recordComparatorInterface is copy) {
        $jci_RecordStoreHighScores or org::allbinary::game::score::RecordStoreHighScores.jclinit;
        my $highScoresCanBeNull = $jsf_RecordStoreHighScores__hashTable.get_1($highScoreName);
        if ((!($highScoresCanBeNull).defined)) {
            my $highScores = JR.c('org::allbinary::game::score::RecordStoreHighScores').new.jinit_RecordStoreHighScores_6($abeClientInformation, $gameInfo, $highScoreName, $heading, $columnTwoHeading, $recordComparatorInterface);
            $jsf_RecordStoreHighScores__hashTable.put_2($highScores.getName_0(), $highScores);
            return $highScores;
        }
        return $highScoresCanBeNull;
    }
    method getRecordId_1($abeClientInformation is copy) {
        return $!jf_platformRecordIdUtil.getRecordId_2($abeClientInformation, JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_UNDERSCORE).append_1(self.getName_0()).append_1($!jf_RECORD_ID).toString_0());
    }
    method addHighScore_1($newHighScore is copy) {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            {
                if ((($recordStore).defined)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Closing RecordStore', self, $!jf_commonStrings.jf_ADD);
                    $recordStore.closeRecordStore_0();
                }
                CATCH { default {
                    my $jcaughtN74214 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN74214, JR.c('javax::microedition::rms::RecordStoreException'))) {
                        my $e = $jcaughtN74214;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
                    } else {
                        JR.throw($jcaughtN74214);
                    }
                } }
            }; Nil; }
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Adding HighScore: ').appendlong_1($newHighScore.getScore_0()).toString_0(), self, $!jf_commonStrings.jf_ADD);
            if (self.isTooManyHighScores_0()) {
                $!jf_logUtil.putF_3('Removing Lowest Score', self, $!jf_commonStrings.jf_ADD);
                self.removeLowestHighScore_0();
            }
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($!jf_abeClientInformation), True);
            my $highScoreBytes = $newHighScore.getAsBytes_0();
            my $recordId = $recordStore.addRecord_3($highScoreBytes, 0, $highScoreBytes.elems);
            self.load_0();
            CATCH { default {
                my $jcaughtN74206 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74206, JR.c('javax::microedition::rms::RecordStoreException'))) {
                    my $e = $jcaughtN74206;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
                } elsif (JR.instanceOf($jcaughtN74206, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN74206;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
                } elsif (JR.instanceOf($jcaughtN74206, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74206;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
                } else {
                    JR.throw($jcaughtN74206);
                }
            } }
        }
    }
    method removeLowestHighScore_0() {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            {
                if ((($recordStore).defined)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Closing RecordStore', self, 'removeLowestHighScore');
                    $recordStore.closeRecordStore_0();
                }
                CATCH { default {
                    my $jcaughtN75296 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN75296, JR.c('javax::microedition::rms::RecordStoreException'))) {
                        my $e = $jcaughtN75296;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'removeLowestHighScore', $e);
                    } else {
                        JR.throw($jcaughtN75296);
                    }
                } }
            }; Nil; }
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($!jf_abeClientInformation), True);
            my $recordEnum = $recordStore.enumerateRecords_3(JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').jsget_NULL_RECORD_FILTER, JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').jsget_NULL_RECORD_COMPARATOR, True);
            my $scoreComparator = ($!jf_recordComparatorInterface);
            my $bestHighScore = JR.c('org::allbinary::game::score::HighScore').new.jinit_HighScore_4(JR.i32(-1), 'none', JR.c('org::allbinary::game::GameInfo').jsget_NONE, $scoreComparator.getBestScore_0());
            my $recordAsBytes = Any;
            my $byteArrayInputStream = Any;
            my $inputStream = Any;
            while ($recordEnum.hasNextElement_0()) {
                my $id = $recordEnum.nextRecordId_0();
                $recordAsBytes = $!jf_tsUtil.getRecord_2($recordStore, $id);
                if ((($recordAsBytes).defined)) {
                    $byteArrayInputStream = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($byteArrayInputStream);
                    my $name = $inputStream.readUTF_0();
                    my $nextScore = $inputStream.readLong_0();
                    my $nextCurrentHighScore = JR.c('org::allbinary::game::score::HighScore').new.jinit_HighScore_4($id, $name, JR.c('org::allbinary::game::GameInfo').jsget_NONE, $nextScore);
                    if (($!jf_recordComparatorInterface.compare_2($nextCurrentHighScore.getAsBytes_0(), $bestHighScore.getAsBytes_0()) == JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_FOLLOWS)) {
                        $bestHighScore = $nextCurrentHighScore;
                    }
                }
            }
            if (($bestHighScore.getId_0() != JR.i32(-1))) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Removing Lowest HighScore: ').appendlong_1($bestHighScore.getScore_0()).toString_0(), self, $!jf_commonStrings.jf_LOAD);
                $recordStore.deleteRecord_1($bestHighScore.getId_0());
            }
            CATCH { default {
                my $jcaughtN75288 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75288, JR.c('javax::microedition::rms::RecordStoreException'))) {
                    my $e = $jcaughtN75288;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'removeLowestHighScore', $e);
                } elsif (JR.instanceOf($jcaughtN75288, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75288;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'removeLowestHighScore', $e);
                } else {
                    JR.throw($jcaughtN75288);
                }
            } }
        }
    }
    method load_0() {
        my $recordStore = JR.c('org::allbinary::game::configuration::persistance::NullRecordStore').jsget_NULL_RECORD_STORE;
        {
            LEAVE {
            {
                if ((($recordStore).defined)) {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Closing RecordStore', self, $!jf_commonStrings.jf_LOAD);
                    $recordStore.closeRecordStore_0();
                }
                CATCH { default {
                    my $jcaughtN76859 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN76859, JR.c('javax::microedition::rms::RecordStoreException'))) {
                        my $e = $jcaughtN76859;
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_LOAD, $e);
                    } else {
                        JR.throw($jcaughtN76859);
                    }
                } }
            }; Nil; }
            $recordStore = JR.c('javax::microedition::rms::RecordStore').openRecordStore_2(self.getRecordId_1($!jf_abeClientInformation), True);
            self.setList_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            my $recordEnum = $recordStore.enumerateRecords_3(JR.c('org::allbinary::game::configuration::persistance::NullRecordFilter').jsget_NULL_RECORD_FILTER, JR.c('org::allbinary::game::configuration::persistance::NullRecordComparator').jsget_NULL_RECORD_COMPARATOR, True);
            my $recordAsBytes = Any;
            my $byteArrayInputStream = Any;
            my $inputStream = Any;
            while ($recordEnum.hasNextElement_0()) {
                my $id = $recordEnum.nextRecordId_0();
                $recordAsBytes = $!jf_tsUtil.getRecord_2($recordStore, $id);
                if ((($recordAsBytes).defined)) {
                    $byteArrayInputStream = JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($recordAsBytes);
                    $inputStream = JR.c('java::io::DataInputStream').new.jinit_DataInputStream_1($byteArrayInputStream);
                    {
                        my $name = $inputStream.readUTF_0();
                        my $score = $inputStream.readLong_0();
                        my $newHighScore = JR.c('org::allbinary::game::score::HighScore').new.jinit_HighScore_4($id, $name, JR.c('org::allbinary::game::GameInfo').jsget_NONE, $score);
                        my $list = self.getList_0();
                        my $size = $list.size_0();
                        my $lastIndex = $size;
                        {
                            my $index = 0;
                            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                            my $highScore = $list.jf_objectArray[$index];
                            if (($!jf_recordComparatorInterface.compare_2($newHighScore.getAsBytes_0(), $highScore.getAsBytes_0()) == JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_PRECEDES)) {
                                $lastIndex = $index;
                                last;
                            }
                        }
                        }
                        $list.addAt_2($lastIndex, $newHighScore);
                        CATCH { default {
                            my $jcaughtN77570 = JR.caught($_);
                            if (JR.instanceOf($jcaughtN77570, JR.c('java::io::EOFException'))) {
                                my $e = $jcaughtN77570;
                        $!jf_logUtil.put_4('EOF', self, $!jf_commonStrings.jf_LOAD, $e);
                        JR.throw($e);
                            } else {
                                JR.throw($jcaughtN77570);
                            }
                        } }
                    }
                }
            }
            CATCH { default {
                my $jcaughtN76851 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76851, JR.c('javax::microedition::rms::RecordStoreNotFoundException'))) {
                    my $e = $jcaughtN76851;
            $!jf_logUtil.put_4('No High Scores', self, $!jf_commonStrings.jf_LOAD, $e);
                } elsif (JR.instanceOf($jcaughtN76851, JR.c('javax::microedition::rms::RecordStoreException'))) {
                    my $e = $jcaughtN76851;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_UNKNOWN, self, $!jf_commonStrings.jf_LOAD, $e);
                } elsif (JR.instanceOf($jcaughtN76851, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN76851;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_UNKNOWN, self, $!jf_commonStrings.jf_LOAD, $e);
                } elsif (JR.instanceOf($jcaughtN76851, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76851;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_UNKNOWN, self, $!jf_commonStrings.jf_LOAD, $e);
                } else {
                    JR.throw($jcaughtN76851);
                }
            } }
        }
    }
    method isTooManyHighScores_0() {
        if ((((self.getList_0()).defined) && (self.getList_0().size_0() < $!jf_MAXHIGHSCORES))) {
            return False;
        } else {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('HighScores RecordStore Max Reached: ').appendint_1($!jf_MAXHIGHSCORES).toString_0(), self, 'isTooManyHighScores');
            return True;
        }
    }
    method isBestScore_1($newHighScore is copy) {
        {
            if ((!self.isTooManyHighScores_0())) {
                $!jf_logUtil.putF_3('Slot Available for a High Score', self, 'isBestScore');
                return True;
            } else {
                my $list = self.getList_0();
                my $size = $list.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $highScore = $list.jf_objectArray[$index];
                    if (($!jf_recordComparatorInterface.compare_2($newHighScore.getAsBytes_0(), $highScore.getAsBytes_0()) == JR.c('javax::microedition::rms::RecordComparator_jstatics').jsget_FOLLOWS)) {
                        $!jf_logUtil.putF_3('Obtained a High Score', self, 'isBestScore');
                        return True;
                    }
                }
                }
            }
            $!jf_logUtil.putF_3('Not a High Score', self, 'isBestScore');
            return False;
            CATCH { default {
                my $jcaughtN78978 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78978, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78978;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN78978);
                }
            } }
        }
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::game::score::HighScores::toString_0());
        my $list = self.getList_0();
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $highScore = $list.jf_objectArray[$index];
            $stringBuffer.append_1($highScore.getScoreString_0());
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::score::RecordStoreHighScores', org::allbinary::game::score::RecordStoreHighScores);

