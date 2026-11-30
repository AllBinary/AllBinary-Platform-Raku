# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_ScreenRepaintProcessor;

class org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor is org::allbinary::canvas::Processor {
    has $.jf_displayable is rw = Any;

    submethod TWEAK() { $jci_ScreenRepaintProcessor or org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScreenRepaintProcessor;
        $jci_ScreenRepaintProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_ScreenRepaintProcessor() {
        self;
    }
    method jinit_ScreenRepaintProcessor_1($displayable is copy) {
        self.jinit_Processor_0();
        self.initFields_ScreenRepaintProcessor();
        $!jf_displayable = $displayable;
        self;
    }
    method process_0() {
        JR.c('org::allbinary::graphics::displayable::screen::ScreenRepaintUtil').repaint_1($!jf_displayable);
    }
}


JR.register('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor', org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor);

