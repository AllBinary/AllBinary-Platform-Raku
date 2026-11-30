# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenRepaintProcessorFactory;
my $jsf_ScreenRepaintProcessorFactory__instance = Any;

class org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory is java::lang::Object {

    submethod TWEAK() { $jci_ScreenRepaintProcessorFactory or org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_ScreenRepaintProcessorFactory;
        $jci_ScreenRepaintProcessorFactory = True;
        $jsf_ScreenRepaintProcessorFactory__instance = JR.c('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory').new.jinit_ScreenRepaintProcessorFactory_0();
    }
    method jsget_instance() is rw { $jci_ScreenRepaintProcessorFactory or org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory.jclinit; $jsf_ScreenRepaintProcessorFactory__instance }

    method initFields_ScreenRepaintProcessorFactory() {
        self;
    }
    method getInstance_0() {
        $jci_ScreenRepaintProcessorFactory or org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory.jclinit;
        return $jsf_ScreenRepaintProcessorFactory__instance;
    }
    method jinit_ScreenRepaintProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_ScreenRepaintProcessorFactory();
        self;
    }
    method create_1($displayable is copy) {
        if ((!JR.c('org::allbinary::J2MEUtil').isJ2ME_0())) {
            return JR.c('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor').new.jinit_ScreenRepaintProcessor_1($displayable);
        } else {
            return JR.c('org::allbinary::canvas::Processor').getInstance_0();
        }
    }
}


JR.register('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory', org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory);

