# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::LocationPaintableInterface;
my $jci_LocationPaintable;
my $jsf_LocationPaintable__instance = Any;

class org::allbinary::graphics::paint::LocationPaintable is java::lang::Object does org::allbinary::graphics::paint::LocationPaintableInterface {

    submethod TWEAK() { $jci_LocationPaintable or org::allbinary::graphics::paint::LocationPaintable.jclinit; }

    method jclinit() {
        return if $jci_LocationPaintable;
        $jci_LocationPaintable = True;
        $jsf_LocationPaintable__instance = JR.c('org::allbinary::graphics::paint::LocationPaintable').new.jinit_LocationPaintable_0();
    }
    method jsget_instance() is rw { $jci_LocationPaintable or org::allbinary::graphics::paint::LocationPaintable.jclinit; $jsf_LocationPaintable__instance }

    method initFields_LocationPaintable() {
        self;
    }

    method jinit_LocationPaintable_0() {
        self.jinit_Object_0();
        self.initFields_LocationPaintable();
        self;
    }
    method getInstance_0() {
        $jci_LocationPaintable or org::allbinary::graphics::paint::LocationPaintable.jclinit;
        return $jsf_LocationPaintable__instance;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
    }
}


JR.register('org::allbinary::graphics::paint::LocationPaintable', org::allbinary::graphics::paint::LocationPaintable);

