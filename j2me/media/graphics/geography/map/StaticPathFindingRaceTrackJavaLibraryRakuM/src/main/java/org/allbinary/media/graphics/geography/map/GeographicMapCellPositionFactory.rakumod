# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory;
my $jci_GeographicMapCellPositionFactory;
my $jsf_GeographicMapCellPositionFactory__hashtable = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory is org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellPositionFactory;
        $jci_GeographicMapCellPositionFactory = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory.jclinit;
        $jsf_GeographicMapCellPositionFactory__hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
    }
    method jsget_hashtable() is rw { $jci_GeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory.jclinit; $jsf_GeographicMapCellPositionFactory__hashtable }

    method initFields_GeographicMapCellPositionFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_GeographicMapCellPositionFactory_0() {
        self.jinit_GeographicMapCellPositionBaseFactory_0();
        self.initFields_GeographicMapCellPositionFactory();
        self;
    }
    method getInstance_1($geographicMapInterface is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0();
        my $geographicMapCellPositionFactoryCanBeNull = $jsf_GeographicMapCellPositionFactory__hashtable.get_1($allBinaryTiledLayer.getDataId_0());
        if ((!($geographicMapCellPositionFactoryCanBeNull).defined)) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Creating GeographicMapCellPositionFactory for TileLayer: ').appendint_1($allBinaryTiledLayer.getDataId_0().intValue_0()).toString_0(), self, $commonStrings.jf_GET_INSTANCE);
            $geographicMapCellPositionFactoryCanBeNull = JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory').new.jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface);
            $jsf_GeographicMapCellPositionFactory__hashtable.put_2($allBinaryTiledLayer.getDataId_0(), $geographicMapCellPositionFactoryCanBeNull);
            return $geographicMapCellPositionFactoryCanBeNull;
        } else {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Reusing GeographicMapCellPositionFactory for TileLayer: ').appendint_1($allBinaryTiledLayer.getDataId_0().intValue_0()).toString_0(), self, $commonStrings.jf_GET_INSTANCE);
            return $geographicMapCellPositionFactoryCanBeNull;
        }
    }
    method getHashtable_0() {
        $jci_GeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory.jclinit;
        return $jsf_GeographicMapCellPositionFactory__hashtable;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory', org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactory);

