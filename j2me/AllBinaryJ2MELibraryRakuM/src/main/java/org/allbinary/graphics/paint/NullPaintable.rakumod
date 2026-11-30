# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_NullPaintable;
my $jsf_NullPaintable__SINGLETON = Any;

class org::allbinary::graphics::paint::NullPaintable is org::allbinary::graphics::paint::Paintable {

    submethod TWEAK() { $jci_NullPaintable or org::allbinary::graphics::paint::NullPaintable.jclinit; }

    method jclinit() {
        return if $jci_NullPaintable;
        $jci_NullPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
        $jsf_NullPaintable__SINGLETON = JR.c('org::allbinary::graphics::paint::NullPaintable').new.jinit_NullPaintable_0();
    }
    method jsget_SINGLETON() is rw { $jci_NullPaintable or org::allbinary::graphics::paint::NullPaintable.jclinit; $jsf_NullPaintable__SINGLETON }

    method initFields_NullPaintable() {
        self;
    }
    method jinit_NullPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_NullPaintable();
        self;
    }
    method getInstance_0() {
        $jci_NullPaintable or org::allbinary::graphics::paint::NullPaintable.jclinit;
        return $jsf_NullPaintable__SINGLETON;
    }
}


JR.register('org::allbinary::graphics::paint::NullPaintable', org::allbinary::graphics::paint::NullPaintable);

