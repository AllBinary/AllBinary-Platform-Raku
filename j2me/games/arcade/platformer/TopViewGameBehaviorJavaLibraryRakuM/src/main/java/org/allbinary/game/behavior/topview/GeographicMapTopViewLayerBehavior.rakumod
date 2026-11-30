# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::behavior::topview::TopViewGameLayerBehavior;
my $jci_GeographicMapTopViewLayerBehavior;

class org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior is org::allbinary::game::behavior::topview::TopViewGameLayerBehavior {

    submethod TWEAK() { $jci_GeographicMapTopViewLayerBehavior or org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapTopViewLayerBehavior;
        $jci_GeographicMapTopViewLayerBehavior = True;
        org::allbinary::game::behavior::topview::TopViewGameLayerBehavior.jclinit;
    }

    method initFields_GeographicMapTopViewLayerBehavior() {
        self;
    }
    method jinit_GeographicMapTopViewLayerBehavior_1($maxGravityActionIndex is copy) {
        self.jinit_TopViewGameLayerBehavior_1($maxGravityActionIndex);
        self.initFields_GeographicMapTopViewLayerBehavior();
        self;
    }
    method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy, $x is copy, $y is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    method getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy, $velocityProperties is copy, $layer is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    method getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPositionList is copy, $velocityProperties is copy, $layer is copy) {
        return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    method gravity_4($velocityProperties is copy, $geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy) {
    }
    method left_4($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy) {
    }
    method move_6($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy, $x is copy, $y is copy) {
        return False;
    }
    method moveAndLand_7($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy, $velocityProperties is copy, $layer is copy, $x is copy, $y is copy) {
    }
    method right_4($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy) {
    }
    method hasSolidBlock_2($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy) {
        my $size = $geographicMapInterfaceArray.elems;
        my $basicTopViewGeographicMapCellTypeFactory = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray[$index].getGeographicMapCellTypeFactory_0();
            if ($basicTopViewGeographicMapCellTypeFactory.jf_BLOCK_CELL_TYPE.isType_1($geographicMapCellTypeArray[$index])) {
                return True;
            }
        }
        }
        return False;
    }
    method isOffMap_2($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy) {
        my $size = $geographicMapInterfaceArray.elems;
        my $basicTopViewGeographicMapCellTypeFactory = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray[$index].getGeographicMapCellTypeFactory_0();
            if ($basicTopViewGeographicMapCellTypeFactory.jf_OFF_MAP_CELL_TYPE.isType_1($geographicMapCellTypeArray[$index])) {
                return True;
            }
        }
        }
        return False;
    }
}


JR.register('org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior', org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior);

