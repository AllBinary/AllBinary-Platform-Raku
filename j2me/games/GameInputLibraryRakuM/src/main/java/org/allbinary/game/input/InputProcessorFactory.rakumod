# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputProcessorFactory;
my $jsf_InputProcessorFactory__instance = Any;

class org::allbinary::game::input::InputProcessorFactory is java::lang::Object {
    has $.jf_inputProcessor is rw = Any;

    submethod TWEAK() { $jci_InputProcessorFactory or org::allbinary::game::input::InputProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_InputProcessorFactory;
        $jci_InputProcessorFactory = True;
        $jsf_InputProcessorFactory__instance = JR.c('org::allbinary::game::input::InputProcessorFactory').new.jinit_InputProcessorFactory_0();
    }
    method jsget_instance() is rw { $jci_InputProcessorFactory or org::allbinary::game::input::InputProcessorFactory.jclinit; $jsf_InputProcessorFactory__instance }

    method initFields_InputProcessorFactory() {
        $!jf_inputProcessor = JR.c('org::allbinary::game::input::InputProcessor').new.jinit_InputProcessor_0();
        self;
    }

    method jinit_InputProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_InputProcessorFactory or org::allbinary::game::input::InputProcessorFactory.jclinit;
        return $jsf_InputProcessorFactory__instance;
    }
    method getInputProcessor_0() {
        return $!jf_inputProcessor;
    }
}


JR.register('org::allbinary::game::input::InputProcessorFactory', org::allbinary::game::input::InputProcessorFactory);

