# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ARunnable;
my $jci_ProgressRunnable;

class org::allbinary::graphics::canvas::transition::progress::ProgressRunnable is org::allbinary::thread::ARunnable {
    has $.jf_midletActivity is rw = Any;
    has $.jf_progressCanvas is rw = Any;

    submethod TWEAK() { $jci_ProgressRunnable or org::allbinary::graphics::canvas::transition::progress::ProgressRunnable.jclinit; }

    method jclinit() {
        return if $jci_ProgressRunnable;
        $jci_ProgressRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_ProgressRunnable() {
        self;
    }
    method jinit_ProgressRunnable_2($midletActivity is copy, $progressCanvas is copy) {
        self.jinit_ARunnable_0();
        self.initFields_ProgressRunnable();
        my $midletActivity2 = $midletActivity;
        $!jf_midletActivity = $midletActivity2;
        $!jf_progressCanvas = $progressCanvas;
        self;
    }
    method run_0() {
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::ProgressRunnable', org::allbinary::graphics::canvas::transition::progress::ProgressRunnable);

