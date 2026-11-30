# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::CenterStaticViewPositionFactory;
my $jci_CenterViewPositionFactory;

class org::allbinary::view::CenterViewPositionFactory is org::allbinary::view::CenterStaticViewPositionFactory {

    submethod TWEAK() { $jci_CenterViewPositionFactory or org::allbinary::view::CenterViewPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_CenterViewPositionFactory;
        $jci_CenterViewPositionFactory = True;
        org::allbinary::view::CenterStaticViewPositionFactory.jclinit;
    }

    method initFields_CenterViewPositionFactory() {
        self;
    }

    method jinit_CenterViewPositionFactory_0() {
        self.jinit_CenterStaticViewPositionFactory_0();
        self.initFields_CenterViewPositionFactory();
        self;
    }
}


JR.register('org::allbinary::view::CenterViewPositionFactory', org::allbinary::view::CenterViewPositionFactory);

