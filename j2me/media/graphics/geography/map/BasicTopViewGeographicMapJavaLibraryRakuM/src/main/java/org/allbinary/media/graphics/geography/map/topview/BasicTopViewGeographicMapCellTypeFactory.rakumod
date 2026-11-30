# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory;
my $jci_BasicTopViewGeographicMapCellTypeFactory;

class org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellTypeFactory is org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory {
    has $.jf_BLOCK_CELL_TYPE is rw = Any;
    has $.jf_OFF_MAP_CELL_TYPE is rw = Any;
    has $.jf_FLOOR_CELL_TYPE is rw = Any;
    has $.jf_DOOR_CELL_TYPE is rw = Any;
    has $.jf_STAIRS_UP_CELL_TYPE is rw = Any;
    has $.jf_STAIRS_DOWN_CELL_TYPE is rw = Any;
    has $.jf_OTHER_CELL_TYPE is rw = Any;
    has $.jf_maxTileId is rw = 0;

    submethod TWEAK() { $jci_BasicTopViewGeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicTopViewGeographicMapCellTypeFactory;
        $jci_BasicTopViewGeographicMapCellTypeFactory = True;
        org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory.jclinit;
    }

    method initFields_BasicTopViewGeographicMapCellTypeFactory() {
        self;
    }
    method jinit_BasicTopViewGeographicMapCellTypeFactory_2($tileTypeToTileIdsMap is copy, $maxTileId is copy) {
        self.jinit_GeographicMapCellTypeFactory_0();
        self.initFields_BasicTopViewGeographicMapCellTypeFactory();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self.jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        $!jf_maxTileId = $maxTileId;
        my $basicTopViewGeographicMapStrings = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings').getInstance_0();
        my $geographicMapCellTypeFactory = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0();
        my $geographicMapCellTypeArray = $geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0();
        my $type = 0;
        if ((!($geographicMapCellTypeArray[$type]).defined)) {
            JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_UNKNOWN, $type, 999, 0);
        } else {
        }
        my $BLOCK_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').createType_3($basicTopViewGeographicMapStrings.jf_DEFAULT, 1, 1);
        my $OFF_MAP_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $FLOOR_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $DOOR_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $STAIRS_UP_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $STAIRS_DOWN_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $OTHER_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $keyArray = JR.c('org::allbinary::util::HashtableUtil').getInstance_0().getKeysAsArray_1($tileTypeToTileIdsMap);
        my $size = $keyArray.elems;
        my $idsWithTypeList = Any;
        my $key = Any;
        my $basicPlatormGeographicMapCellType = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $key = $keyArray[$index];
            $idsWithTypeList = $tileTypeToTileIdsMap.get_1($key);
            if ($key.equals_1($basicTopViewGeographicMapStrings.jf_WALL)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_WALL, $idsWithTypeList, 1000);
                $BLOCK_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif ($key.equals_1($basicTopViewGeographicMapStrings.jf_OFF_MAP)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_OFF_MAP, $idsWithTypeList, 1001);
                $OFF_MAP_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif ($key.equals_1($basicTopViewGeographicMapStrings.jf_FLOOR)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_FLOOR, $idsWithTypeList, 1);
                $FLOOR_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif ($key.equals_1($basicTopViewGeographicMapStrings.jf_DOOR)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_DOOR, $idsWithTypeList, 1);
                $DOOR_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif ($key.equals_1($basicTopViewGeographicMapStrings.jf_STAIRS_UP)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_STAIRS_UP, $idsWithTypeList, 1);
                $STAIRS_UP_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif ($key.equals_1($basicTopViewGeographicMapStrings.jf_STAIRS_DOWN)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_STAIRS_DOWN, $idsWithTypeList, 1);
                $STAIRS_DOWN_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif ($key.equals_1($basicTopViewGeographicMapStrings.jf_OTHER)) {
                $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($basicTopViewGeographicMapStrings.jf_OTHER, $idsWithTypeList, 1);
                $OTHER_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
        }
        }
        $!jf_BLOCK_CELL_TYPE = $BLOCK_CELL_TYPE;
        $!jf_OFF_MAP_CELL_TYPE = $OFF_MAP_CELL_TYPE;
        $!jf_FLOOR_CELL_TYPE = $FLOOR_CELL_TYPE;
        $!jf_DOOR_CELL_TYPE = $DOOR_CELL_TYPE;
        $!jf_STAIRS_UP_CELL_TYPE = $STAIRS_UP_CELL_TYPE;
        $!jf_STAIRS_DOWN_CELL_TYPE = $STAIRS_DOWN_CELL_TYPE;
        $!jf_OTHER_CELL_TYPE = $OTHER_CELL_TYPE;
        $type = JR.i32($!jf_maxTileId - 1);
        if ((!($geographicMapCellTypeArray[$type]).defined)) {
            JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4($commonStrings.jf_START, $type, 1, 0);
        } else {
        }
        $type = JR.i32($!jf_maxTileId - 2);
        if ((!($geographicMapCellTypeArray[$type]).defined)) {
            JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4($commonStrings.jf_START, $type, 1, 0);
        } else {
        }
        self;
    }
    method getStartType_0() {
        return JR.i32($!jf_maxTileId - 1);
    }
    method getEndType_0() {
        return JR.i32($!jf_maxTileId - 2);
    }
    method getEmptyType_0() {
        return $!jf_FLOOR_CELL_TYPE.getTypes_0()[0];
    }
    method isPath_1($cellType is copy) {
        if ($!jf_FLOOR_CELL_TYPE.isType_1($cellType)) {
            return True;
        }
        return False;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('key: WALL/BLOCK_CELL_TYPE: ').append_1($!jf_BLOCK_CELL_TYPE.toString_0()).append_1('key: FLOOR_CELL_TYPE: ').append_1($!jf_FLOOR_CELL_TYPE.toString_0()).append_1('key: OTHER_CELL_TYPE: ').append_1($!jf_OTHER_CELL_TYPE.toString_0()).append_1('key: OFF_MAP_CELL_TYPE: ').append_1($!jf_OFF_MAP_CELL_TYPE.toString_0()).append_1('key: DOOR_CELL_TYPE: ').append_1($!jf_DOOR_CELL_TYPE.toString_0()).append_1('key: STAIRS_DOWN_CELL_TYPE: ').append_1($!jf_STAIRS_DOWN_CELL_TYPE.toString_0()).append_1('key: STAIRS_UP_CELL_TYPE: ').append_1($!jf_STAIRS_UP_CELL_TYPE.toString_0()).toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellTypeFactory);

