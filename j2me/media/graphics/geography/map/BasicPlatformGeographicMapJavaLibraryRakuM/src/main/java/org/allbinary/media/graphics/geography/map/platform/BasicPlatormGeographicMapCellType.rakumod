# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.platform
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicPlatormGeographicMapCellType;

class org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType is java::lang::Object {
    has $.jf_types is rw = Any;

    submethod TWEAK() { $jci_BasicPlatormGeographicMapCellType or org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType.jclinit; }

    method jclinit() {
        return if $jci_BasicPlatormGeographicMapCellType;
        $jci_BasicPlatormGeographicMapCellType = True;
    }

    method initFields_BasicPlatormGeographicMapCellType() {
        self;
    }
    method createType_1($type is copy) {
        $jci_BasicPlatormGeographicMapCellType or org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType.jclinit;
        my $types = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(1);
        $types.add_1(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1($type));
        my $basicPlatormGeographicMapCellType = JR.c('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType').new.jinit_BasicPlatormGeographicMapCellType_1($types);
        return $basicPlatormGeographicMapCellType;
    }
    method jinit_BasicPlatormGeographicMapCellType_1($types is copy) {
        self.jinit_Object_0();
        self.initFields_BasicPlatormGeographicMapCellType();
        my $size = $types.size_0();
        my $typeArray = JR.newArray($size, 0);
        my $typeAsInteger = Any;
        my $type = 0;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $typeAsInteger = ($types.get_1($index));
            $type = $typeAsInteger.intValue_0();
            JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellType').new.jinit_GeographicMapCellType_2($type, 0);
            $typeArray[$index] = $type;
        }
        }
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
}


JR.register('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType', org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType);

