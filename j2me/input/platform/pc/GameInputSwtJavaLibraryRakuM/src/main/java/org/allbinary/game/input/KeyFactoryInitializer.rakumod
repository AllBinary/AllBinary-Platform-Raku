# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::Init;
my $jci_KeyFactoryInitializer;

class org::allbinary::game::input::KeyFactoryInitializer is org::allbinary::init::Init {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_KeyFactoryInitializer or org::allbinary::game::input::KeyFactoryInitializer.jclinit; }

    method jclinit() {
        return if $jci_KeyFactoryInitializer;
        $jci_KeyFactoryInitializer = True;
        org::allbinary::init::Init.jclinit;
    }

    method initFields_KeyFactoryInitializer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_KeyFactoryInitializer_0() {
        self.jinit_Init_0();
        self.initFields_KeyFactoryInitializer();
        self;
    }
    method init_0() {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_INIT);
        JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().initWithRange_2(JR.i32(0x2D0), 6);
    }
}


JR.register('org::allbinary::game::input::KeyFactoryInitializer', org::allbinary::game::input::KeyFactoryInitializer);

