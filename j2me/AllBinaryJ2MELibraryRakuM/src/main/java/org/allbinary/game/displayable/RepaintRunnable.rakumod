# Generated Code Do Not Modify
# package org.allbinary.game.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ARunnable;
my $jci_RepaintRunnable;

class org::allbinary::game::displayable::RepaintRunnable is org::allbinary::thread::ARunnable {
    has $.jf_canvas is rw = Any;

    submethod TWEAK() { $jci_RepaintRunnable or org::allbinary::game::displayable::RepaintRunnable.jclinit; }

    method jclinit() {
        return if $jci_RepaintRunnable;
        $jci_RepaintRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_RepaintRunnable() {
        self;
    }
    method jinit_RepaintRunnable_1($canvas is copy) {
        self.jinit_ARunnable_0();
        self.initFields_RepaintRunnable();
        $!jf_canvas = $canvas;
        self;
    }
    method run_0() {
        {
            $!jf_canvas.repaint_0();
            JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().process_0();
            CATCH { default {
                my $jcaughtN74550 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74550, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74550;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN74550);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::RepaintRunnable', org::allbinary::game::displayable::RepaintRunnable);

