# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
my $jci_StatePaintableFactory;
my $jsf_StatePaintableFactory__instance = Any;

class org::allbinary::graphics::paint::StatePaintableFactory is java::lang::Object {

    submethod TWEAK() { $jci_StatePaintableFactory or org::allbinary::graphics::paint::StatePaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_StatePaintableFactory;
        $jci_StatePaintableFactory = True;
        $jsf_StatePaintableFactory__instance = JR.c('org::allbinary::graphics::paint::StatePaintable').new.jinit_StatePaintable_0();
    }
    method jsget_instance() is rw { $jci_StatePaintableFactory or org::allbinary::graphics::paint::StatePaintableFactory.jclinit; $jsf_StatePaintableFactory__instance }

    method initFields_StatePaintableFactory() {
        self;
    }

    method jinit_StatePaintableFactory_0() {
        self.jinit_Object_0();
        self.initFields_StatePaintableFactory();
        self;
    }
    method getInstance_0() {
        $jci_StatePaintableFactory or org::allbinary::graphics::paint::StatePaintableFactory.jclinit;
        return $jsf_StatePaintableFactory__instance;
    }
}


JR.register('org::allbinary::graphics::paint::StatePaintableFactory', org::allbinary::graphics::paint::StatePaintableFactory);

