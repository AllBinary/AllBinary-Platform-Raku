# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::GeographicMapCellPositionAreaInterface;
my $jci_GeographicMapCellPositionAreaBase;
my $jsf_GeographicMapCellPositionAreaBase__NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = Any;

class org::allbinary::game::layer::GeographicMapCellPositionAreaBase is java::lang::Object does org::allbinary::game::layer::GeographicMapCellPositionAreaInterface {

    submethod TWEAK() { $jci_GeographicMapCellPositionAreaBase or org::allbinary::game::layer::GeographicMapCellPositionAreaBase.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionAreaBase;
        $jci_GeographicMapCellPositionAreaBase = True;
        $jsf_GeographicMapCellPositionAreaBase__NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = JR.c('org::allbinary::game::layer::GeographicMapCellPositionAreaBase').new.jinit_GeographicMapCellPositionAreaBase_0();
    }
    method jsget_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE() is rw { $jci_GeographicMapCellPositionAreaBase or org::allbinary::game::layer::GeographicMapCellPositionAreaBase.jclinit; $jsf_GeographicMapCellPositionAreaBase__NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE }

    method initFields_GeographicMapCellPositionAreaBase() {
        self;
    }

    method jinit_GeographicMapCellPositionAreaBase_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellPositionAreaBase();
        self;
    }
    method getNextSurroundingGeographicMapCellPosition_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getOccupyingGeographicMapCellPositionList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getSurroundingGeographicMapCellPositionList_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method update_1($geographicMapInterface is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::layer::GeographicMapCellPositionAreaBase', org::allbinary::game::layer::GeographicMapCellPositionAreaBase);

