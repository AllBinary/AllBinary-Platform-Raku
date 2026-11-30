# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProcessPaintableSingletonFactory;
my $jsf_ProcessPaintableSingletonFactory__SINGLETON = Any;

class org::allbinary::graphics::paint::ProcessPaintableSingletonFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProcessPaintableSingletonFactory or org::allbinary::graphics::paint::ProcessPaintableSingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_ProcessPaintableSingletonFactory;
        $jci_ProcessPaintableSingletonFactory = True;
        $jsf_ProcessPaintableSingletonFactory__SINGLETON = JR.c('org::allbinary::graphics::paint::ProcessPaintable').new.jinit_ProcessPaintable_0();
    }
    method jsget_SINGLETON() is rw { $jci_ProcessPaintableSingletonFactory or org::allbinary::graphics::paint::ProcessPaintableSingletonFactory.jclinit; $jsf_ProcessPaintableSingletonFactory__SINGLETON }

    method initFields_ProcessPaintableSingletonFactory() {
        self;
    }
    method jinit_ProcessPaintableSingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProcessPaintableSingletonFactory();
        self;
    }
    method getInstance_0() {
        $jci_ProcessPaintableSingletonFactory or org::allbinary::graphics::paint::ProcessPaintableSingletonFactory.jclinit;
        return $jsf_ProcessPaintableSingletonFactory__SINGLETON;
    }
}


JR.register('org::allbinary::graphics::paint::ProcessPaintableSingletonFactory', org::allbinary::graphics::paint::ProcessPaintableSingletonFactory);

