# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_ColorChangeEventHandler;
my $jsf_ColorChangeEventHandler__eventHandler = Any;

class org::allbinary::graphics::color::ColorChangeEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_ColorChangeEventHandler or org::allbinary::graphics::color::ColorChangeEventHandler.jclinit; }

    method jclinit() {
        return if $jci_ColorChangeEventHandler;
        $jci_ColorChangeEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_ColorChangeEventHandler__eventHandler = JR.c('org::allbinary::graphics::color::ColorChangeEventHandler').new.jinit_ColorChangeEventHandler_0();
    }
    method jsget_eventHandler() is rw { $jci_ColorChangeEventHandler or org::allbinary::graphics::color::ColorChangeEventHandler.jclinit; $jsf_ColorChangeEventHandler__eventHandler }

    method initFields_ColorChangeEventHandler() {
        self;
    }
    method jinit_ColorChangeEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_ColorChangeEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_ColorChangeEventHandler or org::allbinary::graphics::color::ColorChangeEventHandler.jclinit;
        return $jsf_ColorChangeEventHandler__eventHandler;
    }
}


JR.register('org::allbinary::graphics::color::ColorChangeEventHandler', org::allbinary::graphics::color::ColorChangeEventHandler);

