# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_DemoRunnable;

class org::allbinary::game::midlet::DemoRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_demoGameMidlet is rw = Any;
    has $.jf_startDemoGameMidletEvent is rw = Any;

    submethod TWEAK() { $jci_DemoRunnable or org::allbinary::game::midlet::DemoRunnable.jclinit; }

    method jclinit() {
        return if $jci_DemoRunnable;
        $jci_DemoRunnable = True;
    }

    method initFields_DemoRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_DemoRunnable_1($demoGameMidlet is copy) {
        self.jinit_Object_0();
        self.initFields_DemoRunnable();
        $!jf_demoGameMidlet = $demoGameMidlet;
        $!jf_startDemoGameMidletEvent = JR.c('org::allbinary::game::midlet::DemoGameMidletEvent').new.jinit_DemoGameMidletEvent_2($!jf_demoGameMidlet, JR.c('org::allbinary::game::midlet::DemoGameMidletStateFactory').getInstance_0().jf_START_DEMO);
        self;
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1('GameCanvasRunnableInterface').toString_0(), self, $!jf_commonStrings.jf_RUN);
            $!jf_demoGameMidlet.commandAction_2(JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0().jf_SET_DISPLAYABLE, JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0());
            $!jf_demoGameMidlet.setGameCanvasRunnableInterface_1($!jf_demoGameMidlet.createDemoGameCanvasRunnableInterface_0());
            $!jf_demoGameMidlet.demoSetup_0();
            JR.c('org::allbinary::game::midlet::DemoGameMidletEventHandler').getInstance_0().fireEvent_1($!jf_startDemoGameMidletEvent);
            $!jf_demoGameMidlet.startGameCanvasRunnableInterface_0();
            $!jf_demoGameMidlet.postDemoSetup_0();
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END_RUNNABLE, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN77246 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77246, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77246;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN77246);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::midlet::DemoRunnable', org::allbinary::game::midlet::DemoRunnable);

