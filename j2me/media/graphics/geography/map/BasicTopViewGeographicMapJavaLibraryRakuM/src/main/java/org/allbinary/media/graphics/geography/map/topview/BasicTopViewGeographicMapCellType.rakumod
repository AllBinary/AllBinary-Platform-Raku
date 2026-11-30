# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTopViewGeographicMapCellType;

class org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_cost is rw = 0;
    has $.jf_types is rw = Any;

    submethod TWEAK() { $jci_BasicTopViewGeographicMapCellType or org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType.jclinit; }

    method jclinit() {
        return if $jci_BasicTopViewGeographicMapCellType;
        $jci_BasicTopViewGeographicMapCellType = True;
    }

    method initFields_BasicTopViewGeographicMapCellType() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method createType_3($name is copy, $type is copy, $cost is copy) {
        $jci_BasicTopViewGeographicMapCellType or org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType.jclinit;
        my $types = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1);
        $types.add_1($type);
        return JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType').new.jinit_BasicTopViewGeographicMapCellType_3($name, $types, $cost);
    }
    method jinit_BasicTopViewGeographicMapCellType_3($name is copy, $types is copy, $cost is copy) {
        self.jinit_Object_0();
        self.initFields_BasicTopViewGeographicMapCellType();
        my $size = $types.size_0();
        my $typeArray = JR.newArray($size, 0);
        my $typeAsInteger = Any;
        my $type = 0;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $typeAsInteger = ($types.get_1($index));
            $type = $typeAsInteger.intValue_0();
            if ((!(JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0().getGeographicMapCellTypeArray_0()[$type]).defined)) {
                JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType').new.jinit_RaceTrackGeographicMapCellType_4($name, $type, $cost, 0);
            } else {
            }
            $typeArray[$index] = $type;
        }
        }
        $!jf_name = $name;
        $!jf_cost = $cost;
        $!jf_types = $typeArray;
        self;
    }
    method isType_1($type is copy) {
        return self.hasType_1($type.getType_0());
    }
    method hasType_1($type is copy) {
        my $size = $!jf_types.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (($!jf_types[$index] == $type)) {
                return True;
            }
        }
        }
        return False;
    }
    method getTypes_0() {
        return $!jf_types;
    }
    method toString_0() {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $!jf_types.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $stringMaker.appendint_1($!jf_types[$index]).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA);
        }
        }
        return $stringMaker.toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType', org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType);

