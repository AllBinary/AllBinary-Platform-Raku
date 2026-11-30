# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_ProgressPaintable;

class org::allbinary::graphics::canvas::transition::progress::ProgressPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_progressCanvas is rw = Any;

    submethod TWEAK() { $jci_ProgressPaintable or org::allbinary::graphics::canvas::transition::progress::ProgressPaintable.jclinit; }

    method jclinit() {
        return if $jci_ProgressPaintable;
        $jci_ProgressPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_ProgressPaintable() {
        self;
    }
    method jinit_ProgressPaintable_1($progressCanvas is copy) {
        self.jinit_Paintable_0();
        self.initFields_ProgressPaintable();
        $!jf_progressCanvas = $progressCanvas;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_progressCanvas.paint2_1($graphics);
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::ProgressPaintable', org::allbinary::graphics::canvas::transition::progress::ProgressPaintable);

