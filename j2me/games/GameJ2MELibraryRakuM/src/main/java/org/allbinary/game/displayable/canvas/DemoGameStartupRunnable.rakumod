# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ABRunnable;
my $jci_DemoGameStartupRunnable;
my $jsf_DemoGameStartupRunnable__TYPE = 4;

class org::allbinary::game::displayable::canvas::DemoGameStartupRunnable is org::allbinary::thread::ABRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_demoCanvas is rw = Any;

    submethod TWEAK() { $jci_DemoGameStartupRunnable or org::allbinary::game::displayable::canvas::DemoGameStartupRunnable.jclinit; }

    method jclinit() {
        return if $jci_DemoGameStartupRunnable;
        $jci_DemoGameStartupRunnable = True;
        org::allbinary::thread::ABRunnable.jclinit;
    }
    method jsget_TYPE() is rw { $jci_DemoGameStartupRunnable or org::allbinary::game::displayable::canvas::DemoGameStartupRunnable.jclinit; $jsf_DemoGameStartupRunnable__TYPE }

    method initFields_DemoGameStartupRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DemoGameStartupRunnable_1($demoCanvas is copy) {
        self.jinit_ABRunnable_0();
        self.initFields_DemoGameStartupRunnable();
        $!jf_demoCanvas = $demoCanvas;
        self;
    }
    method run_0() {
        {
            self.setRunning_1(True);
            $!jf_demoCanvas.stopGameDemo_0();
            $!jf_demoCanvas.create_0();
            $!jf_demoCanvas.start_0();
            self.setRunning_1(False);
            CATCH { default {
                my $jcaughtN81941 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81941, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81941;
            self.setRunning_1(False);
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN81941);
                }
            } }
        }
    }
    method getType_0() {
        return $jsf_DemoGameStartupRunnable__TYPE;
    }
}


JR.register('org::allbinary::game::displayable::canvas::DemoGameStartupRunnable', org::allbinary::game::displayable::canvas::DemoGameStartupRunnable);

