# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_CreateGameRunnable;

class org::allbinary::game::midlet::CreateGameRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_demoGameMidlet is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_startGameMidletEvent is rw = Any;

    submethod TWEAK() { $jci_CreateGameRunnable or org::allbinary::game::midlet::CreateGameRunnable.jclinit; }

    method jclinit() {
        return if $jci_CreateGameRunnable;
        $jci_CreateGameRunnable = True;
    }

    method initFields_CreateGameRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CreateGameRunnable_2($demoGameMidlet is copy, $hashtable is copy) {
        self.jinit_Object_0();
        self.initFields_CreateGameRunnable();
        $!jf_demoGameMidlet = $demoGameMidlet;
        $!jf_hashtable = $hashtable;
        $!jf_startGameMidletEvent = JR.c('org::allbinary::game::midlet::DemoGameMidletEvent').new.jinit_DemoGameMidletEvent_2(self, JR.c('org::allbinary::game::midlet::DemoGameMidletStateFactory').getInstance_0().jf_START_GAME);
        self;
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            $!jf_demoGameMidlet.commandAction_2(JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_SET_DISPLAYABLE, $progressCanvas);
            $!jf_demoGameMidlet.stopGameCanvasRunnableInterface_0();
            $!jf_demoGameMidlet.setGameCanvasRunnableInterface_1($!jf_demoGameMidlet.createGameCanvasRunnableInterface_0());
            $!jf_demoGameMidlet.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1($!jf_hashtable);
            $!jf_demoGameMidlet.startGameCanvasRunnableInterface_0();
            JR.c('org::allbinary::game::midlet::DemoGameMidletEventHandler').getInstance_0().fireEvent_1($!jf_startGameMidletEvent);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN84067 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84067, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84067;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN84067);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::midlet::CreateGameRunnable', org::allbinary::game::midlet::CreateGameRunnable);

