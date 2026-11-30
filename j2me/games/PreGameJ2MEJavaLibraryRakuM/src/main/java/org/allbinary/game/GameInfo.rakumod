# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInfo;
my $jsf_GameInfo__NONE = Any;
my $jsf_GameInfo__LEVEL_NAME = 'LEVEL';

class org::allbinary::game::GameInfo is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameInfoData is rw = Any;
    has $.jf_gameType is rw = Any;
    has $.jf_gameMode is rw = Any;
    has $.jf_playerType is rw = Any;
    has $.jf_highestLevel is rw = 0;
    has $.jf_currentLevel is rw = 0;
    has $.jf_NEW_LEVEL is rw = Any;
    has $.jf_SET_CURRENT_LEVEL is rw = Any;
    has $.jf_NEXT_GAME_LEVEL is rw = Any;

    submethod TWEAK() { $jci_GameInfo or org::allbinary::game::GameInfo.jclinit; }

    method jclinit() {
        return if $jci_GameInfo;
        $jci_GameInfo = True;
        $jsf_GameInfo__NONE = JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5(JR.c('org::allbinary::game::GameTypeFactory').getInstance_0().jf_NONE, JR.c('org::allbinary::game::GameMode').jsget_NONE, JR.c('org::allbinary::game::PlayerTypesFactory').getInstance_0().jf_PLAYER_TYPE_ONE, JR.i32(-1), JR.i32(-1));
    }
    method jsget_NONE() is rw { $jci_GameInfo or org::allbinary::game::GameInfo.jclinit; $jsf_GameInfo__NONE }
    method jsget_LEVEL_NAME() is rw { $jci_GameInfo or org::allbinary::game::GameInfo.jclinit; $jsf_GameInfo__LEVEL_NAME }

    method initFields_GameInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameInfoData = JR.c('org::allbinary::game::GameInfoData').getInstance_0();
        $!jf_NEW_LEVEL = 'New Level: ';
        $!jf_SET_CURRENT_LEVEL = 'setCurrentLevel';
        $!jf_NEXT_GAME_LEVEL = 'nextGameLevel';
        self;
    }
    method jinit_GameInfo_5($gameType is copy, $gameMode is copy, $playerType is copy, $highestLevel is copy, $currentLevel is copy) {
        self.jinit_Object_0();
        self.initFields_GameInfo();
        $!jf_gameType = $gameType;
        $!jf_gameMode = $gameMode;
        self.setHighestLevel_1($highestLevel);
        $!jf_currentLevel = $currentLevel;
        $!jf_playerType = $playerType;
        self;
    }
    method getGameType_0() {
        return $!jf_gameType;
    }
    method getGameMode_0() {
        return $!jf_gameMode;
    }
    method getPlayerType_0() {
        return $!jf_playerType;
    }
    method getHighestLevel_0() {
        return $!jf_highestLevel;
    }
    method setHighestLevel_1($highestLevel is copy) {
        $!jf_highestLevel = $highestLevel;
    }
    method getCurrentLevel_0() {
        return $!jf_currentLevel;
    }
    method setCurrentLevel_1($currentLevel is copy) {
        $!jf_currentLevel = $currentLevel;
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_NEW_LEVEL).appendint_1(self.getCurrentLevel_0()).toString_0(), self, $!jf_SET_CURRENT_LEVEL);
    }
    method nextGameLevel_0() {
        if ((self.getCurrentLevel_0() < self.getHighestLevel_0())) {
            JR.inc('INT', $!jf_currentLevel, 1);
        }
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_NEW_LEVEL).appendint_1(self.getCurrentLevel_0()).toString_0(), self, $!jf_NEXT_GAME_LEVEL);
    }
    method previousGameLevel_0() {
        if ((self.getCurrentLevel_0() > 1)) {
            JR.inc('INT', $!jf_currentLevel, -1);
        }
    }
    method isLastLevel_0() {
        if ((self.getCurrentLevel_0() >= self.getHighestLevel_0())) {
            return True;
        } else {
            return False;
        }
    }
    method toHashtable_0() {
        my $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $hashtable.put_2($!jf_gameInfoData.jf_GAME_TYPE, self.getGameType_0().toString_0());
        $hashtable.put_2($!jf_gameInfoData.jf_GAME_MODE, $!jf_gameMode.toString_0());
        $hashtable.put_2($!jf_gameInfoData.jf_PLAYER_TYPE, $!jf_playerType.toString_0());
        $hashtable.put_2($!jf_gameInfoData.jf_HIGHEST_LEVEL, JR.c('java::lang::Integer').toString_1(self.getHighestLevel_0()));
        $hashtable.put_2($!jf_gameInfoData.jf_CURRENT_LEVEL, JR.c('java::lang::Integer').toString_1($!jf_currentLevel));
        return $hashtable;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $stringBuffer.append_1($!jf_gameInfoData.jf_GAME_TYPE);
        $stringBuffer.append_1($commonSeps.jf_EQUALS);
        $stringBuffer.append_1(self.getGameType_0().toString_0());
        $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_gameInfoData.jf_GAME_MODE);
        $stringBuffer.append_1($commonSeps.jf_EQUALS);
        $stringBuffer.append_1($!jf_gameMode.toString_0());
        $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_gameInfoData.jf_PLAYER_TYPE);
        $stringBuffer.append_1($commonSeps.jf_EQUALS);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_playerType));
        $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_gameInfoData.jf_HIGHEST_LEVEL);
        $stringBuffer.append_1($commonSeps.jf_EQUALS);
        $stringBuffer.appendint_1(self.getHighestLevel_0());
        $stringBuffer.append_1($commonSeps.jf_COMMA_SEP);
        $stringBuffer.append_1($!jf_gameInfoData.jf_CURRENT_LEVEL);
        $stringBuffer.append_1($commonSeps.jf_EQUALS);
        $stringBuffer.appendint_1($!jf_currentLevel);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::GameInfo', org::allbinary::game::GameInfo);

