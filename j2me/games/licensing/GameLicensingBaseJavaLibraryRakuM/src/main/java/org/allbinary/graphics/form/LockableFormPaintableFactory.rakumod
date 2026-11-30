# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemPaintableFactory;
my $jci_LockableFormPaintableFactory;

class org::allbinary::graphics::form::LockableFormPaintableFactory is org::allbinary::graphics::form::ItemPaintableFactory {
    has $.jf_lockedIndex is rw = 0;

    submethod TWEAK() { $jci_LockableFormPaintableFactory or org::allbinary::graphics::form::LockableFormPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_LockableFormPaintableFactory;
        $jci_LockableFormPaintableFactory = True;
        org::allbinary::graphics::form::ItemPaintableFactory.jclinit;
    }

    method initFields_LockableFormPaintableFactory() {
        self;
    }
    method jinit_LockableFormPaintableFactory_1($lockedIndex is copy) {
        self.jinit_ItemPaintableFactory_0();
        self.initFields_LockableFormPaintableFactory();
        $!jf_lockedIndex = $lockedIndex;
        self;
    }
    method getInstanceItemPaintable_1($paintableForm is copy) {
        return JR.c('org::allbinary::graphics::form::LockablePaintable').new.jinit_LockablePaintable_1($!jf_lockedIndex);
    }
}


JR.register('org::allbinary::graphics::form::LockableFormPaintableFactory', org::allbinary::graphics::form::LockableFormPaintableFactory);

