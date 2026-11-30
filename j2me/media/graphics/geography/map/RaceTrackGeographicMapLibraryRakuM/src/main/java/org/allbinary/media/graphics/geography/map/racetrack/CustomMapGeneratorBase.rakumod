# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomMapGeneratorBase;

class org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase is java::lang::Object {

    submethod TWEAK() { $jci_CustomMapGeneratorBase or org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase.jclinit; }

    method jclinit() {
        return if $jci_CustomMapGeneratorBase;
        $jci_CustomMapGeneratorBase = True;
    }

    method initFields_CustomMapGeneratorBase() {
        self;
    }

    method jinit_CustomMapGeneratorBase_0() {
        self.jinit_Object_0();
        self.initFields_CustomMapGeneratorBase();
        self;
    }
    method copyMapIntoCustomMap_0() {
    }
    method getCustomMapArray_0() {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY;
    }
    method getCustomType_3($column is copy, $row is copy, $currentType is copy) {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase', org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase);

