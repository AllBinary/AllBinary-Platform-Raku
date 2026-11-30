# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_GeographicMapCellHistoryProgressBase;
my $jsf_GeographicMapCellHistoryProgressBase__instance = Any;

class org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase is java::lang::Object {

    submethod TWEAK() { $jci_GeographicMapCellHistoryProgressBase or org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapCellHistoryProgressBase;
        $jci_GeographicMapCellHistoryProgressBase = True;
        $jsf_GeographicMapCellHistoryProgressBase__instance = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase').new.jinit_GeographicMapCellHistoryProgressBase_0();
    }
    method jsget_instance() is rw { $jci_GeographicMapCellHistoryProgressBase or org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase.jclinit; $jsf_GeographicMapCellHistoryProgressBase__instance }

    method initFields_GeographicMapCellHistoryProgressBase() {
        self;
    }
    method getInstance_0() {
        $jci_GeographicMapCellHistoryProgressBase or org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase.jclinit;
        return $jsf_GeographicMapCellHistoryProgressBase__instance;
    }
    method jinit_GeographicMapCellHistoryProgressBase_0() {
        self.jinit_Object_0();
        self.initFields_GeographicMapCellHistoryProgressBase();
        self;
    }
    method init_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method isAnyProgress_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase', org::allbinary::media::graphics::geography::map::GeographicMapCellHistoryProgressBase);

