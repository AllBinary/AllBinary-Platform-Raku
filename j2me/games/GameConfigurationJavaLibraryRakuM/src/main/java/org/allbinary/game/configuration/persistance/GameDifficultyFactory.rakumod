# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameDifficultyFactory;
my $jsf_GameDifficultyFactory__instance = Any;

class org::allbinary::game::configuration::persistance::GameDifficultyFactory is java::lang::Object {
    has $.jf_level is rw = 0;

    submethod TWEAK() { $jci_GameDifficultyFactory or org::allbinary::game::configuration::persistance::GameDifficultyFactory.jclinit; }

    method jclinit() {
        return if $jci_GameDifficultyFactory;
        $jci_GameDifficultyFactory = True;
        $jsf_GameDifficultyFactory__instance = JR.c('org::allbinary::game::configuration::persistance::GameDifficultyFactory').new.jinit_GameDifficultyFactory_0();
    }
    method jsget_instance() is rw { $jci_GameDifficultyFactory or org::allbinary::game::configuration::persistance::GameDifficultyFactory.jclinit; $jsf_GameDifficultyFactory__instance }

    method initFields_GameDifficultyFactory() {
        $!jf_level = 0;
        self;
    }

    method jinit_GameDifficultyFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameDifficultyFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameDifficultyFactory or org::allbinary::game::configuration::persistance::GameDifficultyFactory.jclinit;
        return $jsf_GameDifficultyFactory__instance;
    }
    method setLevel_1($level is copy) {
        $!jf_level = $level;
    }
    method getLevel_0() {
        return $!jf_level;
    }
}


JR.register('org::allbinary::game::configuration::persistance::GameDifficultyFactory', org::allbinary::game::configuration::persistance::GameDifficultyFactory);

