# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::util::BasicArrayListS;
my $jci_ImmutableBasicArrayList;

class org::allbinary::util::ImmutableBasicArrayList is org::allbinary::util::BasicArrayListS {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_ImmutableBasicArrayList or org::allbinary::util::ImmutableBasicArrayList.jclinit; }

    method jclinit() {
        return if $jci_ImmutableBasicArrayList;
        $jci_ImmutableBasicArrayList = True;
        org::allbinary::util::BasicArrayListS.jclinit;
    }

    method initFields_ImmutableBasicArrayList() {
        self;
    }
    method jinit_ImmutableBasicArrayList_2($name is copy, $size is copy) {
        self.jinit_BasicArrayListS_1($size);
        self.initFields_ImmutableBasicArrayList();
        $!jf_name = $name;
        self;
    }
    method add_1($e is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($!jf_name, self);
        return True;
    }
    method addAt_2($index is copy, $element is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($!jf_name, self);
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::util::ImmutableBasicArrayList', org::allbinary::util::ImmutableBasicArrayList);

