# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemPaintable;
my $jci_LockablePaintable;

class org::allbinary::graphics::form::LockablePaintable is org::allbinary::graphics::form::ItemPaintable {
    has $.jf_animation is rw = Any;
    has $.jf_lockedIndex is rw = 0;

    submethod TWEAK() { $jci_LockablePaintable or org::allbinary::graphics::form::LockablePaintable.jclinit; }

    method jclinit() {
        return if $jci_LockablePaintable;
        $jci_LockablePaintable = True;
        org::allbinary::graphics::form::ItemPaintable.jclinit;
    }

    method initFields_LockablePaintable() {
        $!jf_animation = JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::logic::system::security::licensing::LockedResources').getInstance_0().jf_LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance_1(0);
        self;
    }
    method jinit_LockablePaintable_1($lockedIndex is copy) {
        self.jinit_ItemPaintable_0();
        self.initFields_LockablePaintable();
        $!jf_lockedIndex = $lockedIndex;
        self;
    }
    method paint_4($graphics is copy, $currentIndex is copy, $x is copy, $y is copy) {
        if ((JR.c('org::allbinary::logic::system::security::licensing::LockedUtil').getInstance_0().isLocked_0() && ($currentIndex >= self.getLockedIndex_0()))) {
            self.getAnimation_0().paintXY_3($graphics, $x, $y);
        }
    }
    method getLockedIndex_0() {
        return $!jf_lockedIndex;
    }
    method getAnimation_0() {
        return $!jf_animation;
    }
}


JR.register('org::allbinary::graphics::form::LockablePaintable', org::allbinary::graphics::form::LockablePaintable);

