# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator;
my $jci_AnyRandomDropCellPositionGenerator;

class org::allbinary::media::graphics::geography::map::drop::AnyRandomDropCellPositionGenerator is org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator {
    has $.jf_list is rw = Any;
    has $.jf_geographicMapInterface is rw = Any;

    submethod TWEAK() { $jci_AnyRandomDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::drop::AnyRandomDropCellPositionGenerator.jclinit; }

    method jclinit() {
        return if $jci_AnyRandomDropCellPositionGenerator;
        $jci_AnyRandomDropCellPositionGenerator = True;
        org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator.jclinit;
    }

    method initFields_AnyRandomDropCellPositionGenerator() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_geographicMapInterface = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        self;
    }

    method jinit_AnyRandomDropCellPositionGenerator_0() {
        self.jinit_BaseDropCellPositionGenerator_0();
        self.initFields_AnyRandomDropCellPositionGenerator();
        self;
    }
    method update_2($allBinaryGameLayerManager is copy, $geographicMapInterface is copy) {
        $!jf_geographicMapInterface = $geographicMapInterface;
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
        my $randomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        my $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $total = JR.i32($tiledLayer.getColumns_0() * $tiledLayer.getRows_0());
        my $randomColumn = 0;
        my $randomRow = 0;
        my $geographicMapCellPosition = Any;
        {
            my $index = $total;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $randomColumn = $randomFactory.getAbsoluteNextInt_1($tiledLayer.getColumns_0());
            $randomRow = $randomFactory.getAbsoluteNextInt_1($tiledLayer.getRows_0());
            $geographicMapCellPosition = $basicGeographicMapCellPositionFactory.getAt_2($randomColumn, $randomRow);
            if (self.isDropAllowedAt_1($geographicMapCellPosition)) {
                $!jf_list.add_1($geographicMapCellPosition);
            }
        }
        }
    }
    method processTick_1($allBinaryLayerManager is copy) {
    }
}


JR.register('org::allbinary::media::graphics::geography::map::drop::AnyRandomDropCellPositionGenerator', org::allbinary::media::graphics::geography::map::drop::AnyRandomDropCellPositionGenerator);

