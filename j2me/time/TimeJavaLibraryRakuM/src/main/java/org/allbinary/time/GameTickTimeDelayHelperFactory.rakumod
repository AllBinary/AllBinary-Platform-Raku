# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameTickTimeDelayHelperFactory;
my $jsf_GameTickTimeDelayHelperFactory__instance = Any;

class org::allbinary::time::GameTickTimeDelayHelperFactory is java::lang::Object {

    submethod TWEAK() { $jci_GameTickTimeDelayHelperFactory or org::allbinary::time::GameTickTimeDelayHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_GameTickTimeDelayHelperFactory;
        $jci_GameTickTimeDelayHelperFactory = True;
        $jsf_GameTickTimeDelayHelperFactory__instance = JR.c('org::allbinary::time::GameTickTimeDelayHelper').new.jinit_GameTickTimeDelayHelper_1(JR.i32(-1));
    }
    method jsget_instance() is rw { $jci_GameTickTimeDelayHelperFactory or org::allbinary::time::GameTickTimeDelayHelperFactory.jclinit; $jsf_GameTickTimeDelayHelperFactory__instance }

    method initFields_GameTickTimeDelayHelperFactory() {
        self;
    }
    method getInstance_0() {
        $jci_GameTickTimeDelayHelperFactory or org::allbinary::time::GameTickTimeDelayHelperFactory.jclinit;
        return $jsf_GameTickTimeDelayHelperFactory__instance;
    }
    method jinit_GameTickTimeDelayHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameTickTimeDelayHelperFactory();
        self;
    }
}


JR.register('org::allbinary::time::GameTickTimeDelayHelperFactory', org::allbinary::time::GameTickTimeDelayHelperFactory);

