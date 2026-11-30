# Generated Code Do Not Modify
# package org.allbinary.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::view::ViewPositionFactoryInterface;
my $jci_ViewPositionFactory;

class org::allbinary::view::ViewPositionFactory is java::lang::Object does org::allbinary::view::ViewPositionFactoryInterface {

    submethod TWEAK() { $jci_ViewPositionFactory or org::allbinary::view::ViewPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_ViewPositionFactory;
        $jci_ViewPositionFactory = True;
    }

    method initFields_ViewPositionFactory() {
        self;
    }

    method jinit_ViewPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_ViewPositionFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::view::ViewPosition').getInstanceD_0();
    }
}


JR.register('org::allbinary::view::ViewPositionFactory', org::allbinary::view::ViewPositionFactory);

