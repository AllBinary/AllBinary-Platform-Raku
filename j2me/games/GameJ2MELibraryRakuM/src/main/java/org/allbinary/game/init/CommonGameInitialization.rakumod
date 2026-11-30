# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::init::BaseGameInitialization;
my $jci_CommonGameInitialization;

class org::allbinary::game::init::CommonGameInitialization is org::allbinary::game::init::BaseGameInitialization {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_CommonGameInitialization or org::allbinary::game::init::CommonGameInitialization.jclinit; }

    method jclinit() {
        return if $jci_CommonGameInitialization;
        $jci_CommonGameInitialization = True;
        org::allbinary::game::init::BaseGameInitialization.jclinit;
    }

    method initFields_CommonGameInitialization() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CommonGameInitialization_2($resourceInitializationArray is copy, $portion is copy) {
        self.jinit_BaseGameInitialization_2($resourceInitializationArray, $portion);
        self.initFields_CommonGameInitialization();
        self;
    }
    method init_3($abeClientInformation is copy, $commandListener is copy, $level is copy) {
        self.org::allbinary::game::init::BaseGameInitialization::init_3($abeClientInformation, $commandListener, $level);
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        if (((!self.isGameInitialized_0()) && ($level == $resourceLoadingLevelFactory.jf_LOAD_ALL.getLevel_0()))) {
            self.setGameInitialized_1(True);
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().init_0();
            $progressCanvas.addNormalPortion_2(50, 'Integers');
            JR.c('org::allbinary::graphics::PointFactory').getInstance_0().init_0();
            $progressCanvas.addNormalPortion_2(50, 'Points');
            JR.c('org::allbinary::math::AngleFactory').getInstance_0();
            $progressCanvas.addNormalPortion_2(50, 'Angles');
            self.initGame_0();
            self.jf_resourceInitializationArray[self.jf_GAME_RESOURCES].init_0();
        }
        self.org::allbinary::game::init::BaseGameInitialization::resourceInitialization_1($level);
    }
    method initGame_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
}


JR.register('org::allbinary::game::init::CommonGameInitialization', org::allbinary::game::init::CommonGameInitialization);

