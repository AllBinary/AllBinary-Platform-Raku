# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
my $jci_TextChangeListener;
my $jsf_TextChangeListener__instance = Any;

class org::allbinary::animation::text::TextChangeListener is java::lang::Object {

    submethod TWEAK() { $jci_TextChangeListener or org::allbinary::animation::text::TextChangeListener.jclinit; }

    method jclinit() {
        return if $jci_TextChangeListener;
        $jci_TextChangeListener = True;
        $jsf_TextChangeListener__instance = JR.c('org::allbinary::animation::text::TextChangeListener').new.jinit_TextChangeListener_0();
    }
    method jsget_instance() is rw { $jci_TextChangeListener or org::allbinary::animation::text::TextChangeListener.jclinit; $jsf_TextChangeListener__instance }

    method initFields_TextChangeListener() {
        self;
    }

    method jinit_TextChangeListener_0() {
        self.jinit_Object_0();
        self.initFields_TextChangeListener();
        self;
    }
    method getInstance_0() {
        $jci_TextChangeListener or org::allbinary::animation::text::TextChangeListener.jclinit;
        return $jsf_TextChangeListener__instance;
    }
    method onMeasure_0() {
    }
}


JR.register('org::allbinary::animation::text::TextChangeListener', org::allbinary::animation::text::TextChangeListener);

