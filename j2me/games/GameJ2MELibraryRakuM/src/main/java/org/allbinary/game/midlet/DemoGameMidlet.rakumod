# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::midlet::GameMidlet;
my $jci_DemoGameMidlet;

class org::allbinary::game::midlet::DemoGameMidlet is org::allbinary::game::midlet::GameMidlet {

    submethod TWEAK() { $jci_DemoGameMidlet or org::allbinary::game::midlet::DemoGameMidlet.jclinit; }

    method jclinit() {
        return if $jci_DemoGameMidlet;
        $jci_DemoGameMidlet = True;
        org::allbinary::game::midlet::GameMidlet.jclinit;
    }

    method initFields_DemoGameMidlet() {
        self;
    }
    method jinit_DemoGameMidlet_1($clientInformationFactory is copy) {
        self.jinit_GameMidlet_1($clientInformationFactory);
        self.initFields_DemoGameMidlet();
        self;
    }
    method isContinue_0() {
        my $hashtable = self.getStartStateHashtable_0();
        if (((($hashtable).defined) && ($hashtable.size_0() > 0))) {
            return True;
        } else {
            return False;
        }
    }
    method getHighestLevel_0() {
        return 1;
    }
    method createDemoGameCanvasRunnableInterface_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self, self.jf_commonStrings.jf_CREATE);
        return JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE;
    }
    method createGameCanvasRunnable_1($allBinaryGameLayerManager is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method createGameCanvasRunnableInterface_0() {
        return self.createGameCanvasRunnable_1(self.createGameLayerManager_0());
    }
    method demoSetup_0() {
    }
    method postDemoSetup_0() {
    }
    method setDemo_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'setDemo');
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.start_0();
        JR.c('org::allbinary::thread::PrimaryThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::game::midlet::DemoRunnable').new.jinit_DemoRunnable_1(self));
    }
    method createGame_0() {
        my $CREATE_GAME = 'createGame';
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $CREATE_GAME);
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.start_0();
        my $hashtable = self.getStartStateHashtable_0();
        self.setStartStateHashtable_1(JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE);
        JR.c('org::allbinary::thread::PrimaryThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::game::midlet::CreateGameRunnable').new.jinit_CreateGameRunnable_2(self, $hashtable));
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_END, self, $CREATE_GAME);
    }
    method isReady_0() {
        return True;
    }
}


JR.register('org::allbinary::game::midlet::DemoGameMidlet', org::allbinary::game::midlet::DemoGameMidlet);

