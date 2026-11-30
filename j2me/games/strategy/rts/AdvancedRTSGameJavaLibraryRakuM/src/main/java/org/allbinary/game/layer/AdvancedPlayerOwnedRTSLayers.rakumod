# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::PlayerOwnedRTSLayers;
my $jci_AdvancedPlayerOwnedRTSLayers;

class org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers is org::allbinary::game::layer::PlayerOwnedRTSLayers {
    has $.jf_unitsList is rw = Any;
    has $.jf_waypointsList is rw = Any;
    has $.jf_buildingList is rw = Any;
    has $.jf_baseList is rw = Any;
    has $.jf_garrisonList is rw = Any;
    has $.jf_houseList is rw = Any;
    has $.jf_labList is rw = Any;
    has $.jf_factoryList is rw = Any;

    submethod TWEAK() { $jci_AdvancedPlayerOwnedRTSLayers or org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers.jclinit; }

    method jclinit() {
        return if $jci_AdvancedPlayerOwnedRTSLayers;
        $jci_AdvancedPlayerOwnedRTSLayers = True;
        org::allbinary::game::layer::PlayerOwnedRTSLayers.jclinit;
    }

    method initFields_AdvancedPlayerOwnedRTSLayers() {
        $!jf_unitsList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_waypointsList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_buildingList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_baseList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_garrisonList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_houseList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_labList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_factoryList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_AdvancedPlayerOwnedRTSLayers_0() {
        self.jinit_PlayerOwnedRTSLayers_0();
        self.initFields_AdvancedPlayerOwnedRTSLayers();
        self;
    }
    method addUnit_1($rtsLayer is copy) {
        $!jf_unitsList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method addWaypoint_1($rtsLayer is copy) {
        $!jf_waypointsList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method addBase_1($rtsLayer is copy) {
        $!jf_baseList.add_1($rtsLayer);
        $!jf_buildingList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method addGarrison_1($rtsLayer is copy) {
        $!jf_garrisonList.add_1($rtsLayer);
        $!jf_buildingList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method addHouse_1($rtsLayer is copy) {
        $!jf_houseList.add_1($rtsLayer);
        $!jf_buildingList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method addLab_1($rtsLayer is copy) {
        $!jf_labList.add_1($rtsLayer);
        $!jf_buildingList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method addFactory_1($rtsLayer is copy) {
        $!jf_factoryList.add_1($rtsLayer);
        $!jf_buildingList.add_1($rtsLayer);
        self.jf_rtsLayerList.add_1($rtsLayer);
    }
    method removeUnit_1($gameLayer is copy) {
        $!jf_unitsList.remove_1($gameLayer);
        self.jf_rtsLayerList.remove_1($gameLayer);
    }
    method removeWaypoint_1($gameLayer is copy) {
        $!jf_waypointsList.remove_1($gameLayer);
        self.jf_rtsLayerList.remove_1($gameLayer);
    }
    method getUnitsList_0() {
        return $!jf_unitsList;
    }
    method getWaypointsList_0() {
        return $!jf_waypointsList;
    }
    method getBaseList_0() {
        return $!jf_baseList;
    }
    method getGarrisonList_0() {
        return $!jf_garrisonList;
    }
    method getHouseList_0() {
        return $!jf_houseList;
    }
    method getLabList_0() {
        return $!jf_labList;
    }
    method getFactoryList_0() {
        return $!jf_factoryList;
    }
    method getTotalBuildings_0() {
        return JR.i32(JR.i32(JR.i32(JR.i32($!jf_baseList.size_0() + $!jf_garrisonList.size_0()) + $!jf_houseList.size_0()) + $!jf_labList.size_0()) + $!jf_factoryList.size_0());
    }
    method removeBuilding_1($layerInterface is copy) {
        $!jf_buildingList.add_1($layerInterface);
        if (self.getBaseList_0().remove_1($layerInterface)) {
            self.jf_rtsLayerList.remove_1($layerInterface);
        } elsif (self.getFactoryList_0().remove_1($layerInterface)) {
            self.jf_rtsLayerList.remove_1($layerInterface);
        } elsif (self.getGarrisonList_0().remove_1($layerInterface)) {
            self.jf_rtsLayerList.remove_1($layerInterface);
        } elsif (self.getLabList_0().remove_1($layerInterface)) {
            self.jf_rtsLayerList.remove_1($layerInterface);
        } elsif (self.getHouseList_0().remove_1($layerInterface)) {
            self.jf_rtsLayerList.remove_1($layerInterface);
        }
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::game::layer::PlayerOwnedRTSLayers::toString_0());
        $stringBuffer.append_1(' Bases: ');
        $stringBuffer.appendint_1(self.getBaseList_0().size_0());
        $stringBuffer.append_1(' Factory: ');
        $stringBuffer.appendint_1(self.getFactoryList_0().size_0());
        $stringBuffer.append_1(' Garrison: ');
        $stringBuffer.appendint_1(self.getGarrisonList_0().size_0());
        $stringBuffer.append_1(' Labs: ');
        $stringBuffer.appendint_1(self.getLabList_0().size_0());
        $stringBuffer.append_1(' Houses: ');
        $stringBuffer.appendint_1(self.getHouseList_0().size_0());
        $stringBuffer.append_1(' Waypoints: ');
        $stringBuffer.appendint_1(self.getWaypointsList_0().size_0());
        $stringBuffer.append_1(' Units: ');
        $stringBuffer.appendint_1(self.getUnitsList_0().size_0());
        return $stringBuffer.toString_0();
    }
    method getBuildingList_0() {
        return $!jf_buildingList;
    }
}


JR.register('org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers', org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers);

