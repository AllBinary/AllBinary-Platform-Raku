# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::util::BasicArrayList;
my $jci_BasicArrayListS;

class org::allbinary::util::BasicArrayListS is org::allbinary::util::BasicArrayList {

    submethod TWEAK() { $jci_BasicArrayListS or org::allbinary::util::BasicArrayListS.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListS;
        $jci_BasicArrayListS = True;
        org::allbinary::util::BasicArrayList.jclinit;
    }

    method initFields_BasicArrayListS() {
        self;
    }
    method jinit_BasicArrayListS_1($size is copy) {
        self.jinit_BasicArrayList_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT_ARRAY);
        self.initFields_BasicArrayListS();
        if (($size < 0)) {
            JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Init Size Exception: ').appendint_1($size).toString_0()));
        }
        self.jf_objectArray = JR.newArray($size, Any);
        self;
    }
}


JR.register('org::allbinary::util::BasicArrayListS', org::allbinary::util::BasicArrayListS);

