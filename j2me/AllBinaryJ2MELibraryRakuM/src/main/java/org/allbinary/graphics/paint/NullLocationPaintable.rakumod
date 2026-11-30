# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::LocationPaintable;
my $jci_NullLocationPaintable;
my $jsf_NullLocationPaintable__instanceC = Any;

class org::allbinary::graphics::paint::NullLocationPaintable is org::allbinary::graphics::paint::LocationPaintable {

    submethod TWEAK() { $jci_NullLocationPaintable or org::allbinary::graphics::paint::NullLocationPaintable.jclinit; }

    method jclinit() {
        return if $jci_NullLocationPaintable;
        $jci_NullLocationPaintable = True;
        org::allbinary::graphics::paint::LocationPaintable.jclinit;
        $jsf_NullLocationPaintable__instanceC = JR.c('org::allbinary::graphics::paint::NullLocationPaintable').new.jinit_NullLocationPaintable_0();
    }
    method jsget_instanceC() is rw { $jci_NullLocationPaintable or org::allbinary::graphics::paint::NullLocationPaintable.jclinit; $jsf_NullLocationPaintable__instanceC }

    method initFields_NullLocationPaintable() {
        self;
    }

    method jinit_NullLocationPaintable_0() {
        self.jinit_LocationPaintable_0();
        self.initFields_NullLocationPaintable();
        self;
    }
    method getInstance_0() {
        $jci_NullLocationPaintable or org::allbinary::graphics::paint::NullLocationPaintable.jclinit;
        return $jsf_NullLocationPaintable__instanceC;
    }
}


JR.register('org::allbinary::graphics::paint::NullLocationPaintable', org::allbinary::graphics::paint::NullLocationPaintable);

