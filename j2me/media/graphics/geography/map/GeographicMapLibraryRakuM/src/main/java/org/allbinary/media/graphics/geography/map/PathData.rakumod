# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathData;
my $jsf_PathData__instance = Any;

class org::allbinary::media::graphics::geography::map::PathData is java::lang::Object {
    has $.jf_OFFSET is rw = 0;

    submethod TWEAK() { $jci_PathData or org::allbinary::media::graphics::geography::map::PathData.jclinit; }

    method jclinit() {
        return if $jci_PathData;
        $jci_PathData = True;
        $jsf_PathData__instance = JR.c('org::allbinary::media::graphics::geography::map::PathData').new.jinit_PathData_0();
    }
    method jsget_instance() is rw { $jci_PathData or org::allbinary::media::graphics::geography::map::PathData.jclinit; $jsf_PathData__instance }

    method initFields_PathData() {
        $!jf_OFFSET = 400;
        self;
    }

    method jinit_PathData_0() {
        self.jinit_Object_0();
        self.initFields_PathData();
        self;
    }
    method getInstance_0() {
        $jci_PathData or org::allbinary::media::graphics::geography::map::PathData.jclinit;
        return $jsf_PathData__instance;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::PathData', org::allbinary::media::graphics::geography::map::PathData);

