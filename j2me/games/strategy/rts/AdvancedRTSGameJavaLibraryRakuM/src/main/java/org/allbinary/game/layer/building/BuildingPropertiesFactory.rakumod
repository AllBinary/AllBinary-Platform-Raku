# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
use v6.d;
need JR;
need java::lang::Object;
my $jci_BuildingPropertiesFactory;
my $jsf_BuildingPropertiesFactory__instance = Any;

class org::allbinary::game::layer::building::BuildingPropertiesFactory is java::lang::Object {
    has $.jf_damageFloatersPaintableInterface is rw = Any;

    submethod TWEAK() { $jci_BuildingPropertiesFactory or org::allbinary::game::layer::building::BuildingPropertiesFactory.jclinit; }

    method jclinit() {
        return if $jci_BuildingPropertiesFactory;
        $jci_BuildingPropertiesFactory = True;
        $jsf_BuildingPropertiesFactory__instance = JR.c('org::allbinary::game::layer::building::BuildingPropertiesFactory').new.jinit_BuildingPropertiesFactory_0();
    }
    method jsget_instance() is rw { $jci_BuildingPropertiesFactory or org::allbinary::game::layer::building::BuildingPropertiesFactory.jclinit; $jsf_BuildingPropertiesFactory__instance }

    method initFields_BuildingPropertiesFactory() {
        $!jf_damageFloatersPaintableInterface = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        self;
    }

    method jinit_BuildingPropertiesFactory_0() {
        self.jinit_Object_0();
        self.initFields_BuildingPropertiesFactory();
        self;
    }
    method getInstance_0() {
        $jci_BuildingPropertiesFactory or org::allbinary::game::layer::building::BuildingPropertiesFactory.jclinit;
        return $jsf_BuildingPropertiesFactory__instance;
    }
    method getEfficiencyPerLevel_1($buildingLayer is copy) {
        return JR.i32(JR.idiv(10000, $buildingLayer.getMaxLevel_0()) + JR.irem(10000, $buildingLayer.getMaxLevel_0()));
    }
    method getDamageFloaters_1($buildingLayer is copy) {
        my $damageFloaters = JR.c('org::allbinary::game::combat::damage::DamageFloaters').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_DAMAGE_FLOATERS)) {
            $damageFloaters = JR.c('org::allbinary::game::combat::damage::PtsDamageFloaters').new.jinit_PtsDamageFloaters_1($buildingLayer);
            $!jf_damageFloatersPaintableInterface = $damageFloaters;
        } else {
            $damageFloaters = JR.c('org::allbinary::game::combat::damage::DamageFloaters').new.jinit_DamageFloaters_0();
        }
        return $damageFloaters;
    }
    method getHealthBar_1($buildingLayer is copy) {
        my $healthBar = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_HEALTH_BARS)) {
            $healthBar = JR.c('org::allbinary::game::health::HealthBar').new.jinit_HealthBar_4($buildingLayer, $buildingLayer.getHealthInterface_0(), JR.c('org::allbinary::game::health::HealthBarTwodAnimation').new.jinit_HealthBarTwodAnimation_2($buildingLayer, JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_BOTTOMLEFT), JR.i32(-1));
        }
        return $healthBar;
    }
    method getHashtable_0() {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
    }
    method getTrackingEvent_1($buildingLayer is copy) {
        return JR.c('org::allbinary::game::tracking::TrackingEvent').new.jinit_TrackingEvent_1($buildingLayer);
    }
}


JR.register('org::allbinary::game::layer::building::BuildingPropertiesFactory', org::allbinary::game::layer::building::BuildingPropertiesFactory);

