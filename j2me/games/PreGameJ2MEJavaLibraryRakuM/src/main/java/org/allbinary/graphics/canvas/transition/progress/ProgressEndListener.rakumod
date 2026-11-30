# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProgressEndListener;
my $jsf_ProgressEndListener__instance = Any;

class org::allbinary::graphics::canvas::transition::progress::ProgressEndListener is java::lang::Object {

    submethod TWEAK() { $jci_ProgressEndListener or org::allbinary::graphics::canvas::transition::progress::ProgressEndListener.jclinit; }

    method jclinit() {
        return if $jci_ProgressEndListener;
        $jci_ProgressEndListener = True;
        $jsf_ProgressEndListener__instance = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressEndListener').new.jinit_ProgressEndListener_0();
    }
    method jsget_instance() is rw { $jci_ProgressEndListener or org::allbinary::graphics::canvas::transition::progress::ProgressEndListener.jclinit; $jsf_ProgressEndListener__instance }

    method initFields_ProgressEndListener() {
        self;
    }

    method jinit_ProgressEndListener_0() {
        self.jinit_Object_0();
        self.initFields_ProgressEndListener();
        self;
    }
    method onEndEvent_0() {
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::ProgressEndListener', org::allbinary::graphics::canvas::transition::progress::ProgressEndListener);

