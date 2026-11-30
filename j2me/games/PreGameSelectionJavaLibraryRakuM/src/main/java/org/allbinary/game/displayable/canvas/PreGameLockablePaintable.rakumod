# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::LockablePaintable;
my $jci_PreGameLockablePaintable;

class org::allbinary::game::displayable::canvas::PreGameLockablePaintable is org::allbinary::graphics::form::LockablePaintable {
    has $.jf_halfWidth is rw = 0;
    has $.jf_paintableForm is rw = Any;

    submethod TWEAK() { $jci_PreGameLockablePaintable or org::allbinary::game::displayable::canvas::PreGameLockablePaintable.jclinit; }

    method jclinit() {
        return if $jci_PreGameLockablePaintable;
        $jci_PreGameLockablePaintable = True;
        org::allbinary::graphics::form::LockablePaintable.jclinit;
    }

    method initFields_PreGameLockablePaintable() {
        self;
    }
    method jinit_PreGameLockablePaintable_2($paintableForm is copy, $lockedIndex is copy) {
        self.jinit_LockablePaintable_1($lockedIndex);
        self.initFields_PreGameLockablePaintable();
        $!jf_paintableForm = $paintableForm;
        $!jf_halfWidth = JR.idiv(JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().getWithKey_1(JR.c('org::allbinary::logic::system::security::licensing::LockedResources').getInstance_0().jf_LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth_0(), 2);
        self;
    }
    method paint_4($graphics is copy, $currentIndex is copy, $x is copy, $y is copy) {
        if ((JR.c('org::allbinary::logic::system::security::licensing::LockedUtil').getInstance_0().isLocked_0() && (self.getPaintableForm_0().getSelectedIndex_0() >= self.getLockedIndex_0()))) {
            self.getAnimation_0().paintXY_3($graphics, JR.i32(self.getPaintableForm_0().getDx_0() - $!jf_halfWidth), JR.i32(self.getPaintableForm_0().getDy_0() + 34));
        }
    }
    method getPaintableForm_0() {
        return $!jf_paintableForm;
    }
}


JR.register('org::allbinary::game::displayable::canvas::PreGameLockablePaintable', org::allbinary::game::displayable::canvas::PreGameLockablePaintable);

