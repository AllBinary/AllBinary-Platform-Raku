# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_MultiGeographicMapBehavior;

class org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior is java::lang::Object {

    submethod TWEAK() { $jci_MultiGeographicMapBehavior or org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior.jclinit; }

    method jclinit() {
        return if $jci_MultiGeographicMapBehavior;
        $jci_MultiGeographicMapBehavior = True;
    }

    method initFields_MultiGeographicMapBehavior() {
        self;
    }

    method jinit_MultiGeographicMapBehavior_0() {
        self.jinit_Object_0();
        self.initFields_MultiGeographicMapBehavior();
        self;
    }
    method getCellTypeAt_3($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy) {
        my $size = $geographicMapInterfaceArray.elems;
        my $cellType = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').jsget_NULL_GEOGRAPHIC_MAP_CELL_TYPE;
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $cellType = $geographicMapInterfaceArray[$index].getCellTypeAt_1($geographicMapCellPosition);
            $geographicMapCellTypeArray[$index] = $cellType;
        }
        }
        return $geographicMapCellTypeArray;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior', org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior);

