# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::weapon::SimpleWeaponLayer;
my $jci_TempExplosionWeaponLayer;

class org::allbinary::game::layer::weapon::TempExplosionWeaponLayer is org::allbinary::game::layer::weapon::SimpleWeaponLayer {
    has $.jf_weaponProperties is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_TempExplosionWeaponLayer or org::allbinary::game::layer::weapon::TempExplosionWeaponLayer.jclinit; }

    method jclinit() {
        return if $jci_TempExplosionWeaponLayer;
        $jci_TempExplosionWeaponLayer = True;
        org::allbinary::game::layer::weapon::SimpleWeaponLayer.jclinit;
    }

    method initFields_TempExplosionWeaponLayer() {
        $!jf_weaponProperties = JR.c('org::allbinary::game::combat::weapon::WeaponProperties').new.jinit_WeaponProperties_5(JR.i64(-1), JR.i64(-1), 0, 1000, JR.i16(0));
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        self;
    }
    method jinit_TempExplosionWeaponLayer_6($name is copy, $movement is copy, $animationInterface is copy, $rectangle is copy, $viewPosition is copy, $timeDelay is copy) {
        self.jinit_SimpleWeaponLayer_8($name, JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO, JR.i32(-1), $movement, $animationInterface, JR.c('org::allbinary::game::layer::weapon::SimpleWeaponLayer').createDestroyed_0(), $rectangle, $viewPosition);
        self.initFields_TempExplosionWeaponLayer();
        $!jf_timeDelayHelper.jf_delay = $timeDelay;
        self;
    }
    method processTick_1($allBinaryLayerManager is copy) {
        if ($!jf_timeDelayHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            self.getCollidableInferface_0().collide_2(self, self);
            self.jf_totalDamage = JR.i32(self.getInitDamage_0() + 1);
        }
        self.org::allbinary::game::layer::weapon::SimpleWeaponLayer::processTick_1($allBinaryLayerManager);
    }
}


JR.register('org::allbinary::game::layer::weapon::TempExplosionWeaponLayer', org::allbinary::game::layer::weapon::TempExplosionWeaponLayer);

