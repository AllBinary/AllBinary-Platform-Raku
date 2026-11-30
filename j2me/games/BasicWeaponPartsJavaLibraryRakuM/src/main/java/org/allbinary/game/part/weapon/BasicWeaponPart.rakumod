# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::part::PartInterface;
need org::allbinary::game::part::weapon::SalvoInterface;
my $jci_BasicWeaponPart;
my $jsf_BasicWeaponPart__NULL_BASIC_WEAPON_PART = Any;

class org::allbinary::game::part::weapon::BasicWeaponPart is java::lang::Object does org::allbinary::game::part::PartInterface does org::allbinary::game::part::weapon::SalvoInterface {
    has $.jf_animationInterface is rw = Any;
    has $.jf_ownerLayerInterface is rw = Any;
    has $.jf_weaponProperties is rw = Any;
    has $.jf_scoreableInterface is rw = Any;
    has $.jf_relativeRelationship is rw = Any;

    submethod TWEAK() { $jci_BasicWeaponPart or org::allbinary::game::part::weapon::BasicWeaponPart.jclinit; }

    method jclinit() {
        return if $jci_BasicWeaponPart;
        $jci_BasicWeaponPart = True;
        $jsf_BasicWeaponPart__NULL_BASIC_WEAPON_PART = JR.c('org::allbinary::game::part::weapon::BasicWeaponPart').createBasicWeaponPart_1(JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0));
    }
    method jsget_NULL_BASIC_WEAPON_PART() is rw { $jci_BasicWeaponPart or org::allbinary::game::part::weapon::BasicWeaponPart.jclinit; $jsf_BasicWeaponPart__NULL_BASIC_WEAPON_PART }

    method initFields_BasicWeaponPart() {
        $!jf_animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_ownerLayerInterface = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        $!jf_weaponProperties = JR.c('org::allbinary::game::combat::weapon::WeaponProperties').jsget_NULL_WEAPON_PROPERTIES;
        $!jf_scoreableInterface = JR.c('org::allbinary::game::score::NoScoreable').getInstance_0();
        $!jf_relativeRelationship = JR.c('org::allbinary::graphics::RelativeRelationship').jsget_NULL_RELATIVE_RELATIONSHIP;
        self;
    }
    method createBasicWeaponPart_1($animationInterface is copy) {
        $jci_BasicWeaponPart or org::allbinary::game::part::weapon::BasicWeaponPart.jclinit;
        return JR.c('org::allbinary::game::part::weapon::BasicWeaponPart').new.jinit_BasicWeaponPart_5($animationInterface, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER, JR.c('org::allbinary::game::combat::weapon::WeaponProperties').jsget_NULL_WEAPON_PROPERTIES, JR.c('org::allbinary::game::score::NoScoreable').getInstance_0(), JR.c('org::allbinary::graphics::RelativeRelationship').jsget_NULL_RELATIVE_RELATIONSHIP);
    }
    method jinit_BasicWeaponPart_5($animationInterface is copy, $sourceLayerInterface is copy, $weaponProperties is copy, $scoreableInterface is copy, $relativeRelationship is copy) {
        self.jinit_Object_0();
        self.initFields_BasicWeaponPart();
        self.init_4($sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        self.setAnimationInterface_1($animationInterface);
        self;
    }
    method init_4($sourceLayerInterface is copy, $weaponProperties is copy, $scoreableInterface is copy, $relativeRelationship is copy) {
        self.setOwnerLayerInterface_1($sourceLayerInterface);
        self.setWeaponProperties_1($weaponProperties);
        $!jf_scoreableInterface = $scoreableInterface;
        $!jf_relativeRelationship = $relativeRelationship;
    }
    method process_3($allbinaryLayerManager is copy, $angle is copy, $otherAngle is copy) {
        self.processScore_5($allbinaryLayerManager, $angle, $otherAngle, self.getWeaponProperties_0(), $!jf_scoreableInterface);
    }
    method processScore_5($allbinaryLayerManager is copy, $angle is copy, $otherAngle is copy, $weaponProperties is copy, $scoreableInterface is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
    }
    method getOwnerLayerInterface_0() {
        return $!jf_ownerLayerInterface;
    }
    method setOwnerLayerInterface_1($ownerLayerInterface is copy) {
        $!jf_ownerLayerInterface = $ownerLayerInterface;
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
    method setAnimationInterface_1($animationInterface is copy) {
        $!jf_animationInterface = $animationInterface;
    }
    method paint_1($graphics is copy) {
        my $viewPosition = self.getOwnerLayerInterface_0().getViewPosition_0();
        my $viewX = $viewPosition.getX_0();
        my $viewY = $viewPosition.getY_0();
        $!jf_animationInterface.paintXY_3($graphics, $viewX, $viewY);
    }
    method paintThreed_1($graphics is copy) {
    }
    method getWeaponProperties_0() {
        return $!jf_weaponProperties;
    }
    method setWeaponProperties_1($weaponProperties is copy) {
        $!jf_weaponProperties = $weaponProperties;
    }
}


JR.register('org::allbinary::game::part::weapon::BasicWeaponPart', org::allbinary::game::part::weapon::BasicWeaponPart);

