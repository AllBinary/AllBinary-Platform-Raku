# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AllBinaryGameLayerManager;
need org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface;
my $jci_FakeLayerManager;

class org::allbinary::game::layer::FakeLayerManager is org::allbinary::game::layer::AllBinaryGameLayerManager does org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface {
    has $.jf_geographicMapInterfaceArray is rw = Any;
    has $.jf_cachedGeographicMapCellTypes is rw = Any;

    submethod TWEAK() { $jci_FakeLayerManager or org::allbinary::game::layer::FakeLayerManager.jclinit; }

    method jclinit() {
        return if $jci_FakeLayerManager;
        $jci_FakeLayerManager = True;
        org::allbinary::game::layer::AllBinaryGameLayerManager.jclinit;
    }

    method initFields_FakeLayerManager() {
        $!jf_geographicMapInterfaceArray = JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMap').jsget_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
        $!jf_cachedGeographicMapCellTypes = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').jsget_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
        self;
    }
    method jinit_FakeLayerManager_1($gameInfo is copy) {
        self.jinit_AllBinaryGameLayerManager_3(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE, $gameInfo);
        self.initFields_FakeLayerManager();
        self;
    }
    method getGeographicMapInterface_0() {
        return $!jf_geographicMapInterfaceArray;
    }
    method setGeographicMapInterface_1($geographicMapInterfaceArray is copy) {
        $!jf_geographicMapInterfaceArray = $geographicMapInterfaceArray;
        $!jf_cachedGeographicMapCellTypes = JR.newArray($!jf_geographicMapInterfaceArray.elems, Any);
    }
    method geographicMapCellTypeArray_0() {
        return $!jf_cachedGeographicMapCellTypes;
    }
}


JR.register('org::allbinary::game::layer::FakeLayerManager', org::allbinary::game::layer::FakeLayerManager);

