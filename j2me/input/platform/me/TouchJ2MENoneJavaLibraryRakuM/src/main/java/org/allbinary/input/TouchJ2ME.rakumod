# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchJ2ME;

class org::allbinary::input::TouchJ2ME is java::lang::Object {

    submethod TWEAK() { $jci_TouchJ2ME or org::allbinary::input::TouchJ2ME.jclinit; }

    method jclinit() {
        return if $jci_TouchJ2ME;
        $jci_TouchJ2ME = True;
    }

    method initFields_TouchJ2ME() {
        self;
    }
    method jinit_TouchJ2ME_0() {
        self.jinit_Object_0();
        self.initFields_TouchJ2ME();
        self;
    }
    method pointerDragged_2($x is copy, $y is copy) {
    }
    method pointerPressed_2($x is copy, $y is copy) {
    }
    method pointerReleased_2($x is copy, $y is copy) {
    }
}


JR.register('org::allbinary::input::TouchJ2ME', org::allbinary::input::TouchJ2ME);

