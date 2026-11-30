# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::TestInputInterface;
my $jci_TestInputExample;

class org::allbinary::game::input::TestInputExample is java::lang::Object does org::allbinary::game::input::TestInputInterface {
    has $.jf_testValue is rw = 0;

    submethod TWEAK() { $jci_TestInputExample or org::allbinary::game::input::TestInputExample.jclinit; }

    method jclinit() {
        return if $jci_TestInputExample;
        $jci_TestInputExample = True;
    }

    method initFields_TestInputExample() {
        self;
    }

    method jinit_TestInputExample_0() {
        self.jinit_Object_0();
        self.initFields_TestInputExample();
        self;
    }
    method up_0() {
    }
    method down_0() {
    }
    method left_0() {
        JR.inc('INT', $!jf_testValue, 1);
    }
    method right_0() {
        JR.inc('INT', $!jf_testValue, -1);
    }
    method strafeLeft_0() {
    }
    method strafeRight_0() {
    }
    method paint_1($graphics is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::input::TestInputExample', org::allbinary::game::input::TestInputExample);

