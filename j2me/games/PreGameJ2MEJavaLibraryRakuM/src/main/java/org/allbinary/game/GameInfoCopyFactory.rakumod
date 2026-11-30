# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInfoCopyFactory;

class org::allbinary::game::GameInfoCopyFactory is java::lang::Object {

    submethod TWEAK() { $jci_GameInfoCopyFactory or org::allbinary::game::GameInfoCopyFactory.jclinit; }

    method jclinit() {
        return if $jci_GameInfoCopyFactory;
        $jci_GameInfoCopyFactory = True;
    }

    method initFields_GameInfoCopyFactory() {
        self;
    }

    method jinit_GameInfoCopyFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameInfoCopyFactory();
        self;
    }
    method getInstanceMaxLevel_2($gameInfo is copy, $maxLevel is copy) {
        $jci_GameInfoCopyFactory or org::allbinary::game::GameInfoCopyFactory.jclinit;
        return JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5($gameInfo.getGameType_0(), $gameInfo.getGameMode_0(), $gameInfo.getPlayerType_0(), $maxLevel, $gameInfo.getCurrentLevel_0());
    }
    method getInstance_1($gameInfo is copy) {
        $jci_GameInfoCopyFactory or org::allbinary::game::GameInfoCopyFactory.jclinit;
        return JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5($gameInfo.getGameType_0(), $gameInfo.getGameMode_0(), $gameInfo.getPlayerType_0(), $gameInfo.getHighestLevel_0(), $gameInfo.getCurrentLevel_0());
    }
}


JR.register('org::allbinary::game::GameInfoCopyFactory', org::allbinary::game::GameInfoCopyFactory);

