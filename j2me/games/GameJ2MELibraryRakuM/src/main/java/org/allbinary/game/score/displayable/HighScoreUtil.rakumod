# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresResultsListener;
my $jci_HighScoreUtil;
my $jsf_HighScoreUtil__SUBMIT_TEXTBOX_COMMAND = Any;

class org::allbinary::game::score::displayable::HighScoreUtil is java::lang::Object does org::allbinary::game::score::HighScoresResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_highScoresFactoryInterface is rw = Any;
    has $.jf_highScoresArray is rw = Any;
    has $.jf_highScore is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_gameInfo is rw = Any;
    has $.jf_highScoresHelper is rw = Any;
    has $.jf_firstTime is rw = False;

    submethod TWEAK() { $jci_HighScoreUtil or org::allbinary::game::score::displayable::HighScoreUtil.jclinit; }

    method jclinit() {
        return if $jci_HighScoreUtil;
        $jci_HighScoreUtil = True;
        $jsf_HighScoreUtil__SUBMIT_TEXTBOX_COMMAND = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Submit', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
    }
    method jsget_SUBMIT_TEXTBOX_COMMAND() is rw { $jci_HighScoreUtil or org::allbinary::game::score::displayable::HighScoreUtil.jclinit; $jsf_HighScoreUtil__SUBMIT_TEXTBOX_COMMAND }

    method initFields_HighScoreUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_firstTime = True;
        self;
    }
    method jinit_HighScoreUtil_7($highScoresFactoryInterface is copy, $highScoresHelper is copy, $abeClientInformation is copy, $gameInfo is copy, $cmdListener is copy, $name is copy, $highScore is copy) {
        self.jinit_Object_0();
        self.initFields_HighScoreUtil();
        $!jf_highScoresFactoryInterface = $highScoresFactoryInterface;
        $!jf_highScoresHelper = $highScoresHelper;
        $!jf_highScoresArray = $!jf_highScoresHelper.getHighScoresArray_0();
        $!jf_highScore = $highScore;
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_gameInfo = $gameInfo;
        self;
    }
    method setHighScoresArray_1($highScoresArray is copy) {
        $!jf_highScoresArray = $highScoresArray;
        $!jf_firstTime = False;
        self.saveHighScore_0();
    }
    method update_1($name is copy) {
        JR.c('org::allbinary::game::score::HighScoreNamePersistanceSingleton').getInstance_0().save_3($!jf_abeClientInformation, $!jf_gameInfo, $name);
        $!jf_highScore.setName_1($name);
    }
    method saveHighScore_0() {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_START).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_highScore)).toString_0(), self, 'saveHighScore');
        my $size = $!jf_highScoresArray.elems;
        if (($!jf_firstTime && ($size == 0))) {
            $!jf_logUtil.putF_3('Games canvas did not give us any HighScores', self, 'saveHighScore');
            $!jf_highScoresFactoryInterface.fetchHighScores_2($!jf_gameInfo, self);
            return;
        }
        my $highScores = Any;
        my $highScoresAsString = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $highScores = $!jf_highScoresArray[$index];
            $highScores.addHighScore_1($!jf_highScore);
            $highScoresAsString = $highScores.toString_0();
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Added/Adding Score: ').append_1($highScoresAsString).toString_0(), self, 'saveHighScore');
        }
        }
        $!jf_highScoresHelper.setHighScoresArray_1($!jf_highScoresArray);
    }
    method submit_1($myCanvas is copy) {
        my $commandListener = $myCanvas.getCustomCommandListener_0();
        $commandListener.commandAction_2($jsf_HighScoreUtil__SUBMIT_TEXTBOX_COMMAND, $myCanvas);
    }
}


JR.register('org::allbinary::game::score::displayable::HighScoreUtil', org::allbinary::game::score::displayable::HighScoreUtil);

