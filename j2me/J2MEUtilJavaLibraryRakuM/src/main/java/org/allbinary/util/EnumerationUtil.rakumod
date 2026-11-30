# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_EnumerationUtil;
my $jsf_EnumerationUtil__instance = Any;

class org::allbinary::util::EnumerationUtil is java::lang::Object {

    submethod TWEAK() { $jci_EnumerationUtil or org::allbinary::util::EnumerationUtil.jclinit; }

    method jclinit() {
        return if $jci_EnumerationUtil;
        $jci_EnumerationUtil = True;
        $jsf_EnumerationUtil__instance = JR.c('org::allbinary::util::EnumerationUtil').new.jinit_EnumerationUtil_0();
    }
    method jsget_instance() is rw { $jci_EnumerationUtil or org::allbinary::util::EnumerationUtil.jclinit; $jsf_EnumerationUtil__instance }

    method initFields_EnumerationUtil() {
        self;
    }

    method jinit_EnumerationUtil_0() {
        self.jinit_Object_0();
        self.initFields_EnumerationUtil();
        self;
    }
    method getInstance_0() {
        $jci_EnumerationUtil or org::allbinary::util::EnumerationUtil.jclinit;
        return $jsf_EnumerationUtil__instance;
    }
    method hasMoreElements_1($enumeration is copy) {
        return $enumeration.hasMoreElements_0();
    }
    method nextElement_1($enumeration is copy) {
        return $enumeration.nextElement_0();
    }
    method getAsArray_1($enumeration is copy) {
        my $basicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        while (self.hasMoreElements_1($enumeration)) {
            $basicArrayList.add_1(self.nextElement_1($enumeration));
        }
        return $basicArrayList.toArray_0();
    }
}


JR.register('org::allbinary::util::EnumerationUtil', org::allbinary::util::EnumerationUtil);

