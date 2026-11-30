# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_ColorChangeEvent;

class org::allbinary::graphics::color::ColorChangeEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_basicColor is rw = Any;

    submethod TWEAK() { $jci_ColorChangeEvent or org::allbinary::graphics::color::ColorChangeEvent.jclinit; }

    method jclinit() {
        return if $jci_ColorChangeEvent;
        $jci_ColorChangeEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_ColorChangeEvent() {
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        self;
    }
    method jinit_ColorChangeEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_ColorChangeEvent();
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
}


JR.register('org::allbinary::graphics::color::ColorChangeEvent', org::allbinary::graphics::color::ColorChangeEvent);

