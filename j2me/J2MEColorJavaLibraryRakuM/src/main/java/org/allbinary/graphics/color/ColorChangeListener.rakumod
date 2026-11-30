# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_ColorChangeListener;

role org::allbinary::graphics::color::ColorChangeListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::graphics::color::ColorChangeListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ColorChangeListener;
        $jci_ColorChangeListener = True;
    }
}


JR.register('org::allbinary::graphics::color::ColorChangeListener', org::allbinary::graphics::color::ColorChangeListener);
JR.register('org::allbinary::graphics::color::ColorChangeListener_jstatics', org::allbinary::graphics::color::ColorChangeListener_jstatics);

