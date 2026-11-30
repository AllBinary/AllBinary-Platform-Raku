# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemPaintable;
my $jci_ItemPaintableFactory;
my $jsf_ItemPaintableFactory__instance = Any;

class org::allbinary::graphics::form::ItemPaintableFactory is org::allbinary::graphics::form::ItemPaintable {

    submethod TWEAK() { $jci_ItemPaintableFactory or org::allbinary::graphics::form::ItemPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_ItemPaintableFactory;
        $jci_ItemPaintableFactory = True;
        org::allbinary::graphics::form::ItemPaintable.jclinit;
        $jsf_ItemPaintableFactory__instance = JR.c('org::allbinary::graphics::form::ItemPaintableFactory').new.jinit_ItemPaintableFactory_0();
    }
    method jsget_instance() is rw { $jci_ItemPaintableFactory or org::allbinary::graphics::form::ItemPaintableFactory.jclinit; $jsf_ItemPaintableFactory__instance }

    method initFields_ItemPaintableFactory() {
        self;
    }

    method jinit_ItemPaintableFactory_0() {
        self.jinit_ItemPaintable_0();
        self.initFields_ItemPaintableFactory();
        self;
    }
    method getInstance_0() {
        $jci_ItemPaintableFactory or org::allbinary::graphics::form::ItemPaintableFactory.jclinit;
        return $jsf_ItemPaintableFactory__instance;
    }
    method getInstanceItemPaintable_1($paintableForm is copy) {
        return $jsf_ItemPaintableFactory__instance;
    }
}


JR.register('org::allbinary::graphics::form::ItemPaintableFactory', org::allbinary::graphics::form::ItemPaintableFactory);

