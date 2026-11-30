# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonVisitor;

class org::allbinary::input::motion::button::TouchButtonVisitor is java::lang::Object {

    submethod TWEAK() { $jci_TouchButtonVisitor or org::allbinary::input::motion::button::TouchButtonVisitor.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonVisitor;
        $jci_TouchButtonVisitor = True;
    }

    method initFields_TouchButtonVisitor() {
        self;
    }

    method jinit_TouchButtonVisitor_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonVisitor();
        self;
    }
    method process_2($touchButtonInput is copy, $string is copy) {
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonVisitor', org::allbinary::input::motion::button::TouchButtonVisitor);

