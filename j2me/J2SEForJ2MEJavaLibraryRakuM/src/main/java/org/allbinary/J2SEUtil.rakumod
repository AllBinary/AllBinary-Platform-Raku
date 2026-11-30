# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_J2SEUtil;
my $jsf_J2SEUtil__instance = Any;

class org::allbinary::J2SEUtil is java::lang::Object {

    submethod TWEAK() { $jci_J2SEUtil or org::allbinary::J2SEUtil.jclinit; }

    method jclinit() {
        return if $jci_J2SEUtil;
        $jci_J2SEUtil = True;
        $jsf_J2SEUtil__instance = JR.c('org::allbinary::J2SEUtil').new.jinit_J2SEUtil_0();
    }
    method jsget_instance() is rw { $jci_J2SEUtil or org::allbinary::J2SEUtil.jclinit; $jsf_J2SEUtil__instance }

    method initFields_J2SEUtil() {
        self;
    }

    method jinit_J2SEUtil_0() {
        self.jinit_Object_0();
        self.initFields_J2SEUtil();
        self;
    }
    method getInstance_0() {
        $jci_J2SEUtil or org::allbinary::J2SEUtil.jclinit;
        return $jsf_J2SEUtil__instance;
    }
    method getHashMapAsArray_1($hashMap is copy) {
        my $objectArray = $hashMap.keySet_0().toArray_0();
        return $objectArray;
    }
    method getMapAsArray_1($map is copy) {
        my $objectArray = $map.keySet_0().toArray_0();
        return $objectArray;
    }
    method getSetAsArray_1($set is copy) {
        my $objectArray = $set.toArray_0();
        return $objectArray;
    }
}


JR.register('org::allbinary::J2SEUtil', org::allbinary::J2SEUtil);

