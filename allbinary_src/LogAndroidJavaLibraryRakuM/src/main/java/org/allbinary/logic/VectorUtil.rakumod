# Generated Code Do Not Modify
# package org.allbinary.logic
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorUtil;
my $jsf_VectorUtil__instance = Any;

class org::allbinary::logic::VectorUtil is java::lang::Object {

    submethod TWEAK() { $jci_VectorUtil or org::allbinary::logic::VectorUtil.jclinit; }

    method jclinit() {
        return if $jci_VectorUtil;
        $jci_VectorUtil = True;
        $jsf_VectorUtil__instance = JR.c('org::allbinary::logic::VectorUtil').new.jinit_VectorUtil_0();
    }
    method jsget_instance() is rw { $jci_VectorUtil or org::allbinary::logic::VectorUtil.jclinit; $jsf_VectorUtil__instance }

    method initFields_VectorUtil() {
        self;
    }

    method jinit_VectorUtil_0() {
        self.jinit_Object_0();
        self.initFields_VectorUtil();
        self;
    }
    method getInstance_0() {
        $jci_VectorUtil or org::allbinary::logic::VectorUtil.jclinit;
        return $jsf_VectorUtil__instance;
    }
    method getSize_1($anyType is copy) {
        my $vector = $anyType;
        return $vector.size_0();
    }
    method elementAt_2($anyType is copy, $index is copy) {
        my $vector = $anyType;
        return $vector.elementAt_1($index);
    }
}


JR.register('org::allbinary::logic::VectorUtil', org::allbinary::logic::VectorUtil);

