# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapInterface;

role org::allbinary::media::graphics::geography::map::GeographicMapInterface {
}

class org::allbinary::media::graphics::geography::map::GeographicMapInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GeographicMapInterface;
        $jci_GeographicMapInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapInterface', org::allbinary::media::graphics::geography::map::GeographicMapInterface);
JR.register('org::allbinary::media::graphics::geography::map::GeographicMapInterface_jstatics', org::allbinary::media::graphics::geography::map::GeographicMapInterface_jstatics);
#jdeclare: getId_0 getName_0 reset_0 getAllBinaryTiledLayer_0 getCellPositionsAt_3 getCellPositionAtXY_2 getCellPositionAtXYNoThrow_2 getCellTypeFromMapCellTypeInt_1 getCellTypeAtXY_2 getCellTypeAt_1 getGeographicMapCellPositionFactory_0 getGeographicMapCellPositionFactoryInterface_0 getForegroundBasicColor_0 getBackgroundBasicColor_0

