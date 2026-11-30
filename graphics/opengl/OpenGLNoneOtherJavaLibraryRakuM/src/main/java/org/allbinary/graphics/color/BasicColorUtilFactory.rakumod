# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColorUtilFactory;

class org::allbinary::graphics::color::BasicColorUtilFactory is java::lang::Object {

    submethod TWEAK() { $jci_BasicColorUtilFactory or org::allbinary::graphics::color::BasicColorUtilFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicColorUtilFactory;
        $jci_BasicColorUtilFactory = True;
    }

    method initFields_BasicColorUtilFactory() {
        self;
    }

    method jinit_BasicColorUtilFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicColorUtilFactory();
        self;
    }
    method getInstance_0() {
        $jci_BasicColorUtilFactory or org::allbinary::graphics::color::BasicColorUtilFactory.jclinit;
        return JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::color::BasicColorUtilFactory', org::allbinary::graphics::color::BasicColorUtilFactory);

