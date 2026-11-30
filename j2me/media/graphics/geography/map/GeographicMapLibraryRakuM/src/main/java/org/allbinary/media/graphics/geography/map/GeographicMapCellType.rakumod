# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellType;
my $jsf_GeographicMapCellType__NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = Any;
my $jsf_GeographicMapCellType__NULL_GEOGRAPHIC_MAP_CELL_TYPE = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapCellType is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_type is rw = 0;

    submethod TWEAK() { $jci_GeographicMapCellType or org::allbinary::media::graphics::geography::map::GeographicMapCellType.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellType;
        $jci_GeographicMapCellType = True;
        $jsf_GeographicMapCellType__NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = JR.newArray(0, Any);
        $jsf_GeographicMapCellType__NULL_GEOGRAPHIC_MAP_CELL_TYPE = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').new.jinit_GeographicMapCellType_2(JR.c('java::lang::Integer').jsget_MIN_VALUE, 0);
    }
    method jsget_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY() is rw { $jci_GeographicMapCellType or org::allbinary::media::graphics::geography::map::GeographicMapCellType.jclinit; $jsf_GeographicMapCellType__NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY }
    method jsget_NULL_GEOGRAPHIC_MAP_CELL_TYPE() is rw { $jci_GeographicMapCellType or org::allbinary::media::graphics::geography::map::GeographicMapCellType.jclinit; $jsf_GeographicMapCellType__NULL_GEOGRAPHIC_MAP_CELL_TYPE }

    method initFields_GeographicMapCellType() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GeographicMapCellType_2($type is copy, $reset is copy) {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellType();
        $!jf_type = $type;
        if (($type != JR.c('java::lang::Integer').jsget_MIN_VALUE)) {
            my $geographicMapCellTypeFactory = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0();
            my $geographicMapCellTypeArray = $geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0();
            if (((!($geographicMapCellTypeArray[$type]).defined) || ($reset == 1))) {
                $geographicMapCellTypeArray[$type] = self;
            } else {
                if (($reset != JR.i32(-1))) {
                    JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                }
            }
        }
        self;
    }
    method getType_0() {
        return $!jf_type;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1($!jf_type).toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellType', org::allbinary::media::graphics::geography::map::GeographicMapCellType);

