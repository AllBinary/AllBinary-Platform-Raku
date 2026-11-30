# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::CustomDisplayable;
my $jci_CustomScreen;

class org::allbinary::graphics::form::CustomScreen is org::allbinary::graphics::form::CustomDisplayable {

    submethod TWEAK() { $jci_CustomScreen or org::allbinary::graphics::form::CustomScreen.jclinit; }

    method jclinit() {
        return if $jci_CustomScreen;
        $jci_CustomScreen = True;
        org::allbinary::graphics::form::CustomDisplayable.jclinit;
    }

    method initFields_CustomScreen() {
        self;
    }

    method jinit_CustomScreen_0() {
        self.jinit_CustomDisplayable_0();
        self.initFields_CustomScreen();
        self;
    }
}


JR.register('org::allbinary::graphics::form::CustomScreen', org::allbinary::graphics::form::CustomScreen);

