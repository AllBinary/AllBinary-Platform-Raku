# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemPaintableFactory;
my $jci_PreGameLockableFormPaintableFactory;

class org::allbinary::game::displayable::canvas::PreGameLockableFormPaintableFactory is org::allbinary::graphics::form::ItemPaintableFactory {
    has $.jf_lockedIndex is rw = 0;

    submethod TWEAK() { $jci_PreGameLockableFormPaintableFactory or org::allbinary::game::displayable::canvas::PreGameLockableFormPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_PreGameLockableFormPaintableFactory;
        $jci_PreGameLockableFormPaintableFactory = True;
        org::allbinary::graphics::form::ItemPaintableFactory.jclinit;
    }

    method initFields_PreGameLockableFormPaintableFactory() {
        self;
    }
    method jinit_PreGameLockableFormPaintableFactory_1($lockedIndex is copy) {
        self.jinit_ItemPaintableFactory_0();
        self.initFields_PreGameLockableFormPaintableFactory();
        $!jf_lockedIndex = $lockedIndex;
        self;
    }
    method getInstanceItemPaintable_1($paintableForm is copy) {
        return JR.c('org::allbinary::game::displayable::canvas::PreGameLockablePaintable').new.jinit_PreGameLockablePaintable_2($paintableForm, $!jf_lockedIndex);
    }
}


JR.register('org::allbinary::game::displayable::canvas::PreGameLockableFormPaintableFactory', org::allbinary::game::displayable::canvas::PreGameLockableFormPaintableFactory);

