# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_DemoSetup;

class org::allbinary::game::midlet::DemoSetup is java::lang::Object {

    submethod TWEAK() { $jci_DemoSetup or org::allbinary::game::midlet::DemoSetup.jclinit; }

    method jclinit() {
        return if $jci_DemoSetup;
        $jci_DemoSetup = True;
    }

    method initFields_DemoSetup() {
        self;
    }

    method jinit_DemoSetup_0() {
        self.jinit_Object_0();
        self.initFields_DemoSetup();
        self;
    }
    method init_1($gameMidlet is copy) {
    }
}


JR.register('org::allbinary::game::midlet::DemoSetup', org::allbinary::game::midlet::DemoSetup);

