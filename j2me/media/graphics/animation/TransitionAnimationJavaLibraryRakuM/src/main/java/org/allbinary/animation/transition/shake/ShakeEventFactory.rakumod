# Generated Code Do Not Modify
# package org.allbinary.animation.transition.shake
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShakeEventFactory;
my $jsf_ShakeEventFactory__instance = Any;

class org::allbinary::animation::transition::shake::ShakeEventFactory is java::lang::Object {
    has $.jf_MICRO is rw = Any;
    has $.jf_SMALL is rw = Any;
    has $.jf_MEDIUM is rw = Any;
    has $.jf_LARGE is rw = Any;

    submethod TWEAK() { $jci_ShakeEventFactory or org::allbinary::animation::transition::shake::ShakeEventFactory.jclinit; }

    method jclinit() {
        return if $jci_ShakeEventFactory;
        $jci_ShakeEventFactory = True;
        $jsf_ShakeEventFactory__instance = JR.c('org::allbinary::animation::transition::shake::ShakeEventFactory').new.jinit_ShakeEventFactory_0();
    }
    method jsget_instance() is rw { $jci_ShakeEventFactory or org::allbinary::animation::transition::shake::ShakeEventFactory.jclinit; $jsf_ShakeEventFactory__instance }

    method initFields_ShakeEventFactory() {
        $!jf_MICRO = JR.c('org::allbinary::animation::transition::shake::ShakeEvent').new.jinit_ShakeEvent_0();
        $!jf_SMALL = JR.c('org::allbinary::animation::transition::shake::ShakeEvent').new.jinit_ShakeEvent_0();
        $!jf_MEDIUM = JR.c('org::allbinary::animation::transition::shake::ShakeEvent').new.jinit_ShakeEvent_0();
        $!jf_LARGE = JR.c('org::allbinary::animation::transition::shake::ShakeEvent').new.jinit_ShakeEvent_0();
        self;
    }

    method jinit_ShakeEventFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShakeEventFactory();
        self;
    }
    method getInstance_0() {
        $jci_ShakeEventFactory or org::allbinary::animation::transition::shake::ShakeEventFactory.jclinit;
        return $jsf_ShakeEventFactory__instance;
    }
    method init_0() {
    }
}


JR.register('org::allbinary::animation::transition::shake::ShakeEventFactory', org::allbinary::animation::transition::shake::ShakeEventFactory);

