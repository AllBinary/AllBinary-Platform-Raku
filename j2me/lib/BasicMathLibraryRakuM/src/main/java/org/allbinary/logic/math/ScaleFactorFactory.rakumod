# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScaleFactorFactory;
my $jsf_ScaleFactorFactory__instance = Any;

class org::allbinary::logic::math::ScaleFactorFactory is java::lang::Object {
    has $.jf_DEFAULT_SCALE_FACTOR is rw = 0;
    has $.jf_DEFAULT_SCALE_VALUE is rw = 0;

    submethod TWEAK() { $jci_ScaleFactorFactory or org::allbinary::logic::math::ScaleFactorFactory.jclinit; }

    method jclinit() {
        return if $jci_ScaleFactorFactory;
        $jci_ScaleFactorFactory = True;
        $jsf_ScaleFactorFactory__instance = JR.c('org::allbinary::logic::math::ScaleFactorFactory').new.jinit_ScaleFactorFactory_0();
    }
    method jsget_instance() is rw { $jci_ScaleFactorFactory or org::allbinary::logic::math::ScaleFactorFactory.jclinit; $jsf_ScaleFactorFactory__instance }

    method initFields_ScaleFactorFactory() {
        $!jf_DEFAULT_SCALE_FACTOR = 10;
        $!jf_DEFAULT_SCALE_VALUE = 1024;
        self;
    }

    method jinit_ScaleFactorFactory_0() {
        self.jinit_Object_0();
        self.initFields_ScaleFactorFactory();
        self;
    }
    method getInstance_0() {
        $jci_ScaleFactorFactory or org::allbinary::logic::math::ScaleFactorFactory.jclinit;
        return $jsf_ScaleFactorFactory__instance;
    }
}


JR.register('org::allbinary::logic::math::ScaleFactorFactory', org::allbinary::logic::math::ScaleFactorFactory);

