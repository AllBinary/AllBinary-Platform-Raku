# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
my $jci_NullInitUpdatePaintable;
my $jsf_NullInitUpdatePaintable__SINGLETON = Any;

class org::allbinary::graphics::paint::NullInitUpdatePaintable is org::allbinary::graphics::paint::InitUpdatePaintable {

    submethod TWEAK() { $jci_NullInitUpdatePaintable or org::allbinary::graphics::paint::NullInitUpdatePaintable.jclinit; }

    method jclinit() {
        return if $jci_NullInitUpdatePaintable;
        $jci_NullInitUpdatePaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
        $jsf_NullInitUpdatePaintable__SINGLETON = JR.c('org::allbinary::graphics::paint::NullInitUpdatePaintable').new.jinit_NullInitUpdatePaintable_0();
    }
    method jsget_SINGLETON() is rw { $jci_NullInitUpdatePaintable or org::allbinary::graphics::paint::NullInitUpdatePaintable.jclinit; $jsf_NullInitUpdatePaintable__SINGLETON }

    method initFields_NullInitUpdatePaintable() {
        self;
    }
    method jinit_NullInitUpdatePaintable_0() {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_NullInitUpdatePaintable();
        self;
    }
    method getInstance_0() {
        $jci_NullInitUpdatePaintable or org::allbinary::graphics::paint::NullInitUpdatePaintable.jclinit;
        return $jsf_NullInitUpdatePaintable__SINGLETON;
    }
}


JR.register('org::allbinary::graphics::paint::NullInitUpdatePaintable', org::allbinary::graphics::paint::NullInitUpdatePaintable);

