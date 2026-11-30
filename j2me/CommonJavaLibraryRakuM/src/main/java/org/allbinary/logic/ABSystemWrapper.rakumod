# Generated Code Do Not Modify
# package org.allbinary.logic
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABSystemWrapper;
my $jsf_ABSystemWrapper__instance = Any;

class org::allbinary::logic::ABSystemWrapper is java::lang::Object {

    submethod TWEAK() { $jci_ABSystemWrapper or org::allbinary::logic::ABSystemWrapper.jclinit; }

    method jclinit() {
        return if $jci_ABSystemWrapper;
        $jci_ABSystemWrapper = True;
        $jsf_ABSystemWrapper__instance = JR.c('org::allbinary::logic::ABSystemWrapper').new.jinit_ABSystemWrapper_0();
    }
    method jsget_instance() is rw { $jci_ABSystemWrapper or org::allbinary::logic::ABSystemWrapper.jclinit; $jsf_ABSystemWrapper__instance }

    method initFields_ABSystemWrapper() {
        self;
    }

    method jinit_ABSystemWrapper_0() {
        self.jinit_Object_0();
        self.initFields_ABSystemWrapper();
        self;
    }
    method getInstance_0() {
        $jci_ABSystemWrapper or org::allbinary::logic::ABSystemWrapper.jclinit;
        return $jsf_ABSystemWrapper__instance;
    }
    method arraycopy_5($src is copy, $srcPos is copy, $dest is copy, $destPos is copy, $length is copy) {
        JR.c('java::lang::System').arraycopy_5($src, $srcPos, $dest, $destPos, $length);
    }
    method currentTimeMillis_0() {
        return JR.c('java::lang::System').currentTimeMillis_0();
    }
}


JR.register('org::allbinary::logic::ABSystemWrapper', org::allbinary::logic::ABSystemWrapper);

