# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer;
need org::allbinary::game::tick::TickableInterface;
my $jci_WeaponLayer;

class org::allbinary::game::layer::weapon::WeaponLayer is org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer does org::allbinary::game::tick::TickableInterface {
    has $.jf_animationInterface is rw = Any;
    has $.jf_initAnimationInterface is rw = Any;
    has $.jf_destroyedAnimationInterface is rw = Any;
    has $.jf_sourceLayerInterface is rw = Any;
    has $.jf_totalDamage is rw = 0;
    has $.jf_initDamage is rw = 0;
    has $.jf_destroyed is rw = False;
    has $.jf_scoreableInterface is rw = Any;
    has $.jf_movement is rw = Any;
    has $.jf_weaponProperties is rw = Any;
    has $.jf_multiPlayerType is rw = 0;
    has $.jf_collidableWeaponBehavior is rw = Any;

    submethod TWEAK() { $jci_WeaponLayer or org::allbinary::game::layer::weapon::WeaponLayer.jclinit; }

    method jclinit() {
        return if $jci_WeaponLayer;
        $jci_WeaponLayer = True;
        org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer.jclinit;
    }

    method initFields_WeaponLayer() {
        $!jf_animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_sourceLayerInterface = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        $!jf_destroyed = True;
        $!jf_scoreableInterface = JR.c('org::allbinary::game::score::NoScoreable').getInstance_0();
        $!jf_weaponProperties = JR.c('org::allbinary::game::combat::weapon::WeaponProperties').jsget_NULL_WEAPON_PROPERTIES;
        $!jf_collidableWeaponBehavior = JR.c('org::allbinary::game::layer::weapon::CollidableWeaponBehavior').getNullInstance_0();
        self;
    }
    method jinit_WeaponLayer_8($name is copy, $remoteInfo is copy, $multiPlayerType is copy, $movement is copy, $animationInterface is copy, $destroyedAnimationInterface is copy, $rectangle is copy, $viewPosition is copy) {
        self.jinit_MultiPlayerGameLayer_5($remoteInfo, JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY, $name, $rectangle, $viewPosition);
        self.initFields_WeaponLayer();
        $!jf_initAnimationInterface = $animationInterface;
        self.setAnimationInterface_1($animationInterface);
        $!jf_destroyedAnimationInterface = $destroyedAnimationInterface;
        $!jf_movement = $movement;
        $!jf_multiPlayerType = $multiPlayerType;
        self;
    }
    method setCollidableInferface_1($collidableInferface is copy) {
        self.org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer::setCollidableInferface_1($collidableInferface);
        $!jf_collidableWeaponBehavior = self.getCollidableInferface_0();
    }
    method initXYZ_3($x is copy, $y is copy, $z is copy) {
        self.jf_x = $x;
        self.jf_y = $y;
        self.jf_z = $z;
    }
    method init_5($sourceLayerInterface is copy, $angle is copy, $otherAngle is copy, $weaponProperties is copy, $scoreable is copy) {
        self.setWeaponPropertiesP_1($weaponProperties);
        self.setReadyForExplosion_1(False);
        self.setAnimationInterface_1(self.getInitAnimationInterfaceP_0());
        self.setOwnerLayerInterface_1($sourceLayerInterface);
        $!jf_collidableWeaponBehavior.init_1($sourceLayerInterface);
        self.setGroupInterfaces_0();
        if ((($scoreable).defined)) {
            $!jf_scoreableInterface = $scoreable;
        }
        $!jf_totalDamage = 0;
        $!jf_initDamage = $weaponProperties.getDamage_0();
        self.setDestroyed_1(False);
        $!jf_movement.init_3($weaponProperties.getSpeed_0(), $angle, $otherAngle);
    }
    method setGroupInterfaces_0() {
        my $basicGroupFactory = JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0();
        if ((JR.same($!jf_sourceLayerInterface.getGroupInterface_0()[0], $basicGroupFactory.jf_ENEMY))) {
            self.setGroupInterface_1($basicGroupFactory.jf_ENEMY_ARRAY);
        } else {
            self.setGroupInterface_1($!jf_sourceLayerInterface.getGroupInterface_0());
        }
    }
    method processTick_1($allBinaryLayerManager is copy) {
        if ((self.isExhausted_0() && (!self.isDestroyed_0()))) {
            if (self.isReadyForExplosion_0()) {
                my $indexedAnimationInterface = self.getAnimationInterface_0();
                my $currentFrame = $indexedAnimationInterface.getFrame_0();
                if (($currentFrame < JR.i32($indexedAnimationInterface.getAnimationSize_0() - 1))) {
                    $indexedAnimationInterface.nextFrame_0();
                } else {
                    self.setDestroyed_1(True);
                }
            } else {
                my $collidableWeaponBehavior = self.getCollidableInferface_0();
                if ($collidableWeaponBehavior.isCollided_0()) {
                    self.setAnimationInterface_1($!jf_destroyedAnimationInterface);
                    self.getMovement_0().stop_0();
                    self.setReadyForExplosion_1(True);
                } else {
                    self.setDestroyed_1(True);
                }
            }
        }
        $!jf_movement.process_1(self);
        $!jf_totalDamage = JR.i32($!jf_totalDamage + $!jf_weaponProperties.getDissipation_0());
    }
    method isDestroyed_0() {
        return $!jf_destroyed;
    }
    method damage_2($damage is copy, $damageType is copy) {
        $!jf_totalDamage = JR.i32($!jf_totalDamage + JR.i32($damage * $damage));
    }
    method givePoints_1($total is copy) {
        $!jf_scoreableInterface.addPoints_1(JR.i32(JR.c('org::allbinary::game::configuration::GameConfigurationUtil').getInstance_0().getCompetitionValue_0() * $total));
    }
    method isExhausted_0() {
        if ((($!jf_totalDamage > self.getInitDamage_0()) || ($!jf_totalDamage < 0))) {
            return True;
        } else {
            return False;
        }
    }
    method getDamage_1($damageType is copy) {
        if ((!self.isExhausted_0())) {
            my $total = JR.i32(self.getInitDamage_0() - $!jf_totalDamage);
            self.givePoints_1($total);
            return $total;
        }
        return 0;
    }
    method setDestroyed_1($destroyed is copy) {
        $!jf_destroyed = $destroyed;
        if (self.isDestroyed_0()) {
            $!jf_scoreableInterface = JR.c('org::allbinary::game::score::NoScoreable').getInstance_0();
            JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').getInstance_0().add_1(self);
        }
    }
    method getInitDamage_0() {
        return $!jf_initDamage;
    }
    method setAnimationInterface_1($animationInterface is copy) {
        $!jf_animationInterface = $animationInterface;
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
    method getInitAnimationInterfaceP_0() {
        return $!jf_initAnimationInterface;
    }
    method setInitAnimationInterfaceP_1($initAnimationInterface is copy) {
        $!jf_initAnimationInterface = $initAnimationInterface;
    }
    method getDestroyedAnimationInterface_0() {
        return $!jf_destroyedAnimationInterface;
    }
    method getOwnerLayerInterface_0() {
        return $!jf_sourceLayerInterface;
    }
    method setOwnerLayerInterface_1($sourceLayerInterface is copy) {
        $!jf_sourceLayerInterface = $sourceLayerInterface;
    }
    method paint_1($graphics is copy) {
        my $viewPosition = self.getViewPosition_0();
        $!jf_animationInterface.paintXY_3($graphics, JR.i32($viewPosition.getX_0() - self.getHalfWidth_0()), JR.i32($viewPosition.getY_0() - self.getHalfHeight_0()));
    }
    method paintThreed_1($graphics is copy) {
        my $viewPosition = self.getViewPosition_0();
        $!jf_animationInterface.paintThreedXYZ_4($graphics, JR.i32($viewPosition.getX_0() - self.getHalfWidth_0()), JR.i32($viewPosition.getY_0() - self.getHalfHeight_0()), JR.i32($viewPosition.getZ_0() - self.getHalfDepth_0()));
    }
    method getMovement_0() {
        return $!jf_movement;
    }
    method setMovement_1($movement is copy) {
        $!jf_movement = $movement;
    }
    method getType_0() {
        return JR.c('org::allbinary::game::layer::weapon::WeaponLayer').getStaticType_0();
    }
    method getStaticType_0() {
        $jci_WeaponLayer or org::allbinary::game::layer::weapon::WeaponLayer.jclinit;
        return 0;
    }
    method getMultiPlayerType_0() {
        return $!jf_multiPlayerType;
    }
    method setWeaponPropertiesP_1($weaponProperties is copy) {
        $!jf_weaponProperties = $weaponProperties;
    }
    method getWeaponPropertiesP_0() {
        return $!jf_weaponProperties;
    }
    method implmentsTickableInterface_0() {
        return True;
    }
    multi method set_1($gl is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::khronos::opengles::GL')) }) {
        $!jf_initAnimationInterface.set_1($gl);
    }
}


JR.register('org::allbinary::game::layer::weapon::WeaponLayer', org::allbinary::game::layer::weapon::WeaponLayer);

