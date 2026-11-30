# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellTypeFactory;
my $jsf_GeographicMapCellTypeFactory__instance = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_geographicMapCellTypeArray is rw = Any;

    submethod TWEAK() { $jci_GeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellTypeFactory;
        $jci_GeographicMapCellTypeFactory = True;
        $jsf_GeographicMapCellTypeFactory__instance = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').new.jinit_GeographicMapCellTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_GeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory.jclinit; $jsf_GeographicMapCellTypeFactory__instance }

    method initFields_GeographicMapCellTypeFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_geographicMapCellTypeArray = JR.newArray(512, Any);
        self;
    }

    method jinit_GeographicMapCellTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_GeographicMapCellTypeFactory or org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory.jclinit;
        return $jsf_GeographicMapCellTypeFactory__instance;
    }
    method get_1($type is copy) {
        return $!jf_geographicMapCellTypeArray[$type];
    }
    method getGeographicMapCellTypeArray_0() {
        return $!jf_geographicMapCellTypeArray;
    }
    method getStartType_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getEndType_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getEmptyType_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isPath_1($cellType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory', org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory);

