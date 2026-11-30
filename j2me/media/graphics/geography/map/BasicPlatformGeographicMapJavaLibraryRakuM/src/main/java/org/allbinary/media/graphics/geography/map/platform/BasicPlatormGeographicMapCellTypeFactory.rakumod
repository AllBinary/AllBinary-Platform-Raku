# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.platform
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory;
my $jci_BasicPlatormGeographicMapCellTypeFactory;

class org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellTypeFactory is org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory {
    has $.jf_enumerationUtil is rw = Any;
    has $.jf_BLOCK_CELL_TYPE is rw = Any;
    has $.jf_JUMP_THRU_CELL_TYPE is rw = Any;
    has $.jf_LADDER_CELL_TYPE is rw = Any;
    has $.jf_maxTileId is rw = 0;

    submethod TWEAK() { $jci_BasicPlatormGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicPlatormGeographicMapCellTypeFactory;
        $jci_BasicPlatormGeographicMapCellTypeFactory = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory.jclinit;
    }

    method initFields_BasicPlatormGeographicMapCellTypeFactory() {
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        self;
    }
    method jinit_BasicPlatormGeographicMapCellTypeFactory_2($tileTypeToTileIdsMap is copy, $maxTileId is copy) {
        self.jinit_GeographicMapCellTypeFactory_0();
        self.initFields_BasicPlatormGeographicMapCellTypeFactory();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self.jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_INIT);
        $!jf_maxTileId = $maxTileId;
        JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').new.jinit_GeographicMapCellType_2(0, 0);
        my $BLOCK_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType').createType_1(1);
        my $JUMP_THRU_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $LADDER_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $PLATFORM = 'Platform';
        my $JUMP_TRHU = 'JumpThru';
        my $LADDER = 'Ladder';
        my $enumeration = $tileTypeToTileIdsMap.keys_0();
        my $idsWithTypeList = Any;
        my $key = Any;
        my $basicPlatormGeographicMapCellType = Any;
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $key = $!jf_enumerationUtil.nextElement_1($enumeration);
            self.jf_logUtil.putF_3($key, self, $commonStrings.jf_INIT);
            $idsWithTypeList = $tileTypeToTileIdsMap.get_1($key);
            $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType').new.jinit_BasicPlatormGeographicMapCellType_1($idsWithTypeList);
            if ($key.equals_1($PLATFORM)) {
                $BLOCK_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
            if ($key.equals_1($JUMP_TRHU)) {
                $JUMP_THRU_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
            if ($key.equals_1($LADDER)) {
                $LADDER_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
        }
        $!jf_BLOCK_CELL_TYPE = $BLOCK_CELL_TYPE;
        $!jf_JUMP_THRU_CELL_TYPE = $JUMP_THRU_CELL_TYPE;
        $!jf_LADDER_CELL_TYPE = $LADDER_CELL_TYPE;
        JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').new.jinit_GeographicMapCellType_2(JR.i32($!jf_maxTileId - 1), 0);
        JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').new.jinit_GeographicMapCellType_2(JR.i32($!jf_maxTileId - 2), 0);
        self;
    }
    method getStartType_0() {
        return JR.i32($!jf_maxTileId - 1);
    }
    method getEndType_0() {
        return JR.i32($!jf_maxTileId - 2);
    }
    method getEmptyType_0() {
        return 0;
    }
    method isPath_1($cellType is copy) {
        if (($cellType.getType_0() == 0)) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellTypeFactory);

