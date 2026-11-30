# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_EndGameInfo;

class org::allbinary::game::displayable::canvas::EndGameInfo is java::lang::Object {
    has $.jf_NORMAL_GAME_OVER_WIN is rw = Any;
    has $.jf_TEASER_DEMO_GAME_END_LAST_LEVEL is rw = Any;
    has $.jf_TEASER_DEMO_GAME_END is rw = Any;
    has $.jf_gameOverStr is rw = Any;
    has $.jf_winStr is rw = Any;

    submethod TWEAK() { $jci_EndGameInfo or org::allbinary::game::displayable::canvas::EndGameInfo.jclinit; }

    method jclinit() {
        return if $jci_EndGameInfo;
        $jci_EndGameInfo = True;
    }

    method initFields_EndGameInfo() {
        $!jf_NORMAL_GAME_OVER_WIN = 'You Won';
        $!jf_TEASER_DEMO_GAME_END_LAST_LEVEL = 'End of Demo.';
        $!jf_TEASER_DEMO_GAME_END = 'Demo Game Over.';
        $!jf_gameOverStr = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_winStr = $!jf_gameOverStr;
        self;
    }

    method jinit_EndGameInfo_0() {
        self.jinit_Object_0();
        self.initFields_EndGameInfo();
        self;
    }
    method update_2($gameInfo is copy, $myCanvas is copy) {
        if ($gameInfo.isLastLevel_0()) {
            self.setWinStr_1($!jf_TEASER_DEMO_GAME_END_LAST_LEVEL);
            self.setGameOverStr_1($!jf_TEASER_DEMO_GAME_END_LAST_LEVEL);
        } else {
            self.setWinStr_1($!jf_NORMAL_GAME_OVER_WIN);
            self.setGameOverStr_1($!jf_TEASER_DEMO_GAME_END);
        }
    }
    method getGameOverStr_0() {
        return $!jf_gameOverStr;
    }
    method setGameOverStr_1($gameOverStr is copy) {
        $!jf_gameOverStr = $gameOverStr;
    }
    method getWinStr_0() {
        return $!jf_winStr;
    }
    method setWinStr_1($winStr is copy) {
        $!jf_winStr = $winStr;
    }
}


JR.register('org::allbinary::game::displayable::canvas::EndGameInfo', org::allbinary::game::displayable::canvas::EndGameInfo);

