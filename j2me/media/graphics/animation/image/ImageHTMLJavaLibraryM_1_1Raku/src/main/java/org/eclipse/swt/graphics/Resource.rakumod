# Generated Code Do Not Modify
# package org.eclipse.swt.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_Resource;

class org::eclipse::swt::graphics::Resource is java::lang::Object {

    submethod TWEAK() { $jci_Resource or org::eclipse::swt::graphics::Resource.jclinit; }

    method jclinit() {
        return if $jci_Resource;
        $jci_Resource = True;
    }

    method initFields_Resource() {
        self;
    }

    method jinit_Resource_0() {
        self.jinit_Object_0();
        self.initFields_Resource();
        self;
    }
    method dispose_0() {
    }
    method isDisposed_0() {
        return False;
    }
}


JR.register('org::eclipse::swt::graphics::Resource', org::eclipse::swt::graphics::Resource);

