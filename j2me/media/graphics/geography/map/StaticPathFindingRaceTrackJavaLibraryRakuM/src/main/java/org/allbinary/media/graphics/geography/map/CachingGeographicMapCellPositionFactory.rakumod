# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory;
my $jci_CachingGeographicMapCellPositionFactory;

class org::allbinary::media::graphics::geography::map::CachingGeographicMapCellPositionFactory is org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory {

    submethod TWEAK() { $jci_CachingGeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::CachingGeographicMapCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_CachingGeographicMapCellPositionFactory;
        $jci_CachingGeographicMapCellPositionFactory = True;
        org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory.jclinit;
    }

    method initFields_CachingGeographicMapCellPositionFactory() {
        self;
    }
    method jinit_CachingGeographicMapCellPositionFactory_1($geographicMapInterface is copy) {
        self.jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface);
        self.initFields_CachingGeographicMapCellPositionFactory();
        self;
    }
    method createInstance_4($i_column is copy, $i_row is copy, $width is copy, $height is copy) {
        my $hashtable = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory').getHashtable_0();
        my $cellPositionKey = JR.c('org::allbinary::graphics::CellPosition').toStringColRow_2($i_column, $i_row);
        my $cellPositionCanBeNull = $hashtable.get_1($cellPositionKey);
        if ((!($cellPositionCanBeNull).defined)) {
            $cellPositionCanBeNull = self.jf_geographicMapCellPositionFactoryInterface.getInstance_7(self.jf_geographicMapInterface, $i_column, $i_row, self.getColumns_0(), self.getRows_0(), $width, $height);
            self.jf_geographicMapCellPositionArray[$i_row][$i_column] = $cellPositionCanBeNull;
            $hashtable.put_2($cellPositionKey, $cellPositionCanBeNull);
        }
        return $cellPositionCanBeNull;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::CachingGeographicMapCellPositionFactory', org::allbinary::media::graphics::geography::map::CachingGeographicMapCellPositionFactory);

