# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL10;
my $jci_NullGL10;
my $jsf_NullGL10__NULL_GL10 = Any;

class org::allbinary::device::NullGL10 is java::lang::Object does javax::microedition::khronos::opengles::GL10 {

    submethod TWEAK() { $jci_NullGL10 or org::allbinary::device::NullGL10.jclinit; }

    method jclinit() {
        return if $jci_NullGL10;
        $jci_NullGL10 = True;
        $jsf_NullGL10__NULL_GL10 = JR.c('org::allbinary::device::NullGL10').new.jinit_NullGL10_0();
    }
    method jsget_NULL_GL10() is rw { $jci_NullGL10 or org::allbinary::device::NullGL10.jclinit; $jsf_NullGL10__NULL_GL10 }

    method initFields_NullGL10() {
        self;
    }

    method jinit_NullGL10_0() {
        self.jinit_Object_0();
        self.initFields_NullGL10();
        self;
    }
}


JR.register('org::allbinary::device::NullGL10', org::allbinary::device::NullGL10);

