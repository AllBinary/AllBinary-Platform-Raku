# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::building::BuildingPropertiesFactory;
my $jci_SimulatedBuildingPropertiesFactory;
my $jsf_SimulatedBuildingPropertiesFactory__instanceC = Any;

class org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory is org::allbinary::game::layer::building::BuildingPropertiesFactory {

    submethod TWEAK() { $jci_SimulatedBuildingPropertiesFactory or org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory.jclinit; }

    method jclinit() {
        return if $jci_SimulatedBuildingPropertiesFactory;
        $jci_SimulatedBuildingPropertiesFactory = True;
        org::allbinary::game::layer::building::BuildingPropertiesFactory.jclinit;
        $jsf_SimulatedBuildingPropertiesFactory__instanceC = JR.c('org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory').new.jinit_SimulatedBuildingPropertiesFactory_0();
    }
    method jsget_instanceC() is rw { $jci_SimulatedBuildingPropertiesFactory or org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory.jclinit; $jsf_SimulatedBuildingPropertiesFactory__instanceC }

    method initFields_SimulatedBuildingPropertiesFactory() {
        self;
    }

    method jinit_SimulatedBuildingPropertiesFactory_0() {
        self.jinit_BuildingPropertiesFactory_0();
        self.initFields_SimulatedBuildingPropertiesFactory();
        self;
    }
    method getInstance_0() {
        $jci_SimulatedBuildingPropertiesFactory or org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory.jclinit;
        return $jsf_SimulatedBuildingPropertiesFactory__instanceC;
    }
    method getEfficiencyPerLevel_1($buildingLayer is copy) {
        return 0;
    }
    method getDamageFloaters_1($buildingLayer is copy) {
        my $damageFloaters = JR.c('org::allbinary::game::combat::damage::DamageFloaters').getInstance_0();
        self.jf_damageFloatersPaintableInterface = $damageFloaters;
        return $damageFloaters;
    }
    method getHealthBar_1($buildingLayer is copy) {
        return JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
    }
    method getHashtable_0() {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method getTrackingEvent_1($buildingLayer is copy) {
        return JR.c('org::allbinary::game::tracking::TrackingEvent').new.jinit_TrackingEvent_1(JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0());
    }
}


JR.register('org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory', org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory);

