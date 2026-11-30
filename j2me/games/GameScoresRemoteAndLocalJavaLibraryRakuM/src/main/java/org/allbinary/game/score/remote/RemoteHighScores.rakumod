# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScores;
my $jci_RemoteHighScores;
my $jsf_RemoteHighScores__hashTable = Any;

class org::allbinary::game::score::remote::RemoteHighScores is org::allbinary::game::score::HighScores {
    has $.jf_logUtil is rw = Any;
    has $.jf_enumerationUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_softwareInformation is rw = Any;
    has $.jf_ascending is rw = Any;
    has $.jf_ASCENDING is rw = Any;

    submethod TWEAK() { $jci_RemoteHighScores or org::allbinary::game::score::remote::RemoteHighScores.jclinit; }

    method jclinit() {
        return if $jci_RemoteHighScores;
        $jci_RemoteHighScores = True;
        org::allbinary::game::score::HighScores.jclinit;
        $jsf_RemoteHighScores__hashTable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
    }
    method jsget_hashTable() is rw { $jci_RemoteHighScores or org::allbinary::game::score::remote::RemoteHighScores.jclinit; $jsf_RemoteHighScores__hashTable }

    method initFields_RemoteHighScores() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        $!jf_ASCENDING = 'ASCENDING';
        self;
    }
    method jinit_RemoteHighScores_7($abeClientInformation is copy, $softwareInformation is copy, $gameInfo is copy, $heading is copy, $columnTwoHeading is copy, $ascending is copy, $preload is copy) {
        self.jinit_HighScores_3($gameInfo.toString_0(), $heading, $columnTwoHeading);
        self.initFields_RemoteHighScores();
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_softwareInformation = $softwareInformation;
        self.setAscending_1($ascending);
        if ($preload) {
            JR.c('org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory').getInstance_0().process_3(self, $!jf_abeClientInformation, $gameInfo);
        }
        self;
    }
    method getInstance_6($abeClientInformation is copy, $softwareInformation is copy, $gameInfo is copy, $heading is copy, $columnTwoHeading is copy, $isAscending is copy) {
        $jci_RemoteHighScores or org::allbinary::game::score::remote::RemoteHighScores.jclinit;
        return JR.c('org::allbinary::game::score::remote::RemoteHighScores').getInstancePreload_7($abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $isAscending, True);
    }
    method getInstancePreload_7($abeClientInformation is copy, $softwareInformation is copy, $gameInfo is copy, $heading is copy, $columnTwoHeading is copy, $isAscending is copy, $preload is copy) {
        $jci_RemoteHighScores or org::allbinary::game::score::remote::RemoteHighScores.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $highScores = $jsf_RemoteHighScores__hashTable.get_1($gameInfo);
            if ((!($highScores).defined)) {
                $highScores = JR.c('org::allbinary::game::score::remote::RemoteHighScores').new.jinit_RemoteHighScores_7($abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $isAscending, $preload);
                $jsf_RemoteHighScores__hashTable.put_2($gameInfo, $highScores);
            }
            return $highScores;
            CATCH { default {
                my $jcaughtN71478 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71478, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71478;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, JR.c('org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory').getInstance_0(), $commonStrings.jf_GET_INSTANCE, $e);
            return JR.c('org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory').getInstance_0();
                } else {
                    JR.throw($jcaughtN71478);
                }
            } }
        }
    }
    method addHighScore_1($newHighScore is copy) {
        JR.c('org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory').getInstance_0().process_3(self, $!jf_abeClientInformation, $newHighScore);
    }
    method update_1($hashtable is copy) {
        self.getList_0().clear_0();
        my $vector = $hashtable.get_1(JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').getInstance_0().jf_HIGH_SCORES);
        if ((($vector).defined)) {
            my $size = $vector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $highScoreVector = $vector.get_1($index);
                my $displayName = $highScoreVector.get_1(0);
                my $score = $highScoreVector.get_1(1);
                my $longScore = JR.c('java::lang::Long').parseLong_1($score);
                my $highScore = JR.c('org::allbinary::game::score::HighScore').new.jinit_HighScore_4(JR.i32(-1), $displayName, Any, $longScore);
                self.getList_0().add_1($highScore);
            }
            }
        } else {
            my $NEXT_ELEMENT = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT).append_1('Element: ').toString_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            my $enumeration = $hashtable.elements_0();
            my $nextElement = Any;
            while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
                $nextElement = $!jf_enumerationUtil.nextElement_1($enumeration);
                $!jf_logUtil.putF_3((JR.s($NEXT_ELEMENT) ~ JR.str($nextElement)), self, $commonStrings.jf_PROCESS);
            }
        }
    }
    method setAscending_1($ascending is copy) {
        $!jf_ascending = $ascending;
    }
    method getAscending_0() {
        return $!jf_ascending;
    }
    method getSoftwareInformation_0() {
        return $!jf_softwareInformation;
    }
}


JR.register('org::allbinary::game::score::remote::RemoteHighScores', org::allbinary::game::score::remote::RemoteHighScores);

