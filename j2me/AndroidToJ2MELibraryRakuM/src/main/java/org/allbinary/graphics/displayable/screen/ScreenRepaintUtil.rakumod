# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenRepaintUtil;

class org::allbinary::graphics::displayable::screen::ScreenRepaintUtil is java::lang::Object {

    submethod TWEAK() { $jci_ScreenRepaintUtil or org::allbinary::graphics::displayable::screen::ScreenRepaintUtil.jclinit; }

    method jclinit() {
        return if $jci_ScreenRepaintUtil;
        $jci_ScreenRepaintUtil = True;
    }

    method initFields_ScreenRepaintUtil() {
        self;
    }

    method jinit_ScreenRepaintUtil_0() {
        self.jinit_Object_0();
        self.initFields_ScreenRepaintUtil();
        self;
    }
    method repaint_1($displayable is copy) {
        $jci_ScreenRepaintUtil or org::allbinary::graphics::displayable::screen::ScreenRepaintUtil.jclinit;
        my $canvas = $displayable;
        $canvas.repaint_0();
    }
}


JR.register('org::allbinary::graphics::displayable::screen::ScreenRepaintUtil', org::allbinary::graphics::displayable::screen::ScreenRepaintUtil);

