# Generated Code Do Not Modify
# package org.eclipse.swt.widgets
use v6.d;
need JR;
need java::lang::Object;
my $jci_Display;

class org::eclipse::swt::widgets::Display is java::lang::Object {

    submethod TWEAK() { $jci_Display or org::eclipse::swt::widgets::Display.jclinit; }

    method jclinit() {
        return if $jci_Display;
        $jci_Display = True;
    }

    method initFields_Display() {
        self;
    }

    method jinit_Display_0() {
        self.jinit_Object_0();
        self.initFields_Display();
        self;
    }
    method sleep_0() {
    }
}


JR.register('org::eclipse::swt::widgets::Display', org::eclipse::swt::widgets::Display);

