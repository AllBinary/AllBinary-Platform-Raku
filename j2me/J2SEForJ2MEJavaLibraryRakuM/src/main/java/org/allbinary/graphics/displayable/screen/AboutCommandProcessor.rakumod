# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_AboutCommandProcessor;
my $jsf_AboutCommandProcessor__instance = Any;

class org::allbinary::graphics::displayable::screen::AboutCommandProcessor is java::lang::Object {

    submethod TWEAK() { $jci_AboutCommandProcessor or org::allbinary::graphics::displayable::screen::AboutCommandProcessor.jclinit; }

    method jclinit() {
        return if $jci_AboutCommandProcessor;
        $jci_AboutCommandProcessor = True;
        $jsf_AboutCommandProcessor__instance = JR.c('org::allbinary::graphics::displayable::screen::AboutCommandProcessor').new.jinit_AboutCommandProcessor_0();
    }
    method jsget_instance() is rw { $jci_AboutCommandProcessor or org::allbinary::graphics::displayable::screen::AboutCommandProcessor.jclinit; $jsf_AboutCommandProcessor__instance }

    method initFields_AboutCommandProcessor() {
        self;
    }

    method jinit_AboutCommandProcessor_0() {
        self.jinit_Object_0();
        self.initFields_AboutCommandProcessor();
        self;
    }
    method getInstance_0() {
        $jci_AboutCommandProcessor or org::allbinary::graphics::displayable::screen::AboutCommandProcessor.jclinit;
        return $jsf_AboutCommandProcessor__instance;
    }
    method process_3($midletCommandListener is copy, $command is copy, $canvas is copy) {
        $midletCommandListener.commandAction_2($command, $canvas);
    }
}


JR.register('org::allbinary::graphics::displayable::screen::AboutCommandProcessor', org::allbinary::graphics::displayable::screen::AboutCommandProcessor);

