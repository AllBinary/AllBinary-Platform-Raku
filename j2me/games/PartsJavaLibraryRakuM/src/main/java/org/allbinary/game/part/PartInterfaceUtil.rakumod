# Generated Code Do Not Modify
# package org.allbinary.game.part
use v6.d;
need JR;
need java::lang::Object;
my $jci_PartInterfaceUtil;
my $jsf_PartInterfaceUtil__SINGLETON = Any;

class org::allbinary::game::part::PartInterfaceUtil is java::lang::Object {

    submethod TWEAK() { $jci_PartInterfaceUtil or org::allbinary::game::part::PartInterfaceUtil.jclinit; }

    method jclinit() {
        return if $jci_PartInterfaceUtil;
        $jci_PartInterfaceUtil = True;
        $jsf_PartInterfaceUtil__SINGLETON = JR.newArray(0, Any);
    }
    method jsget_SINGLETON() is rw { $jci_PartInterfaceUtil or org::allbinary::game::part::PartInterfaceUtil.jclinit; $jsf_PartInterfaceUtil__SINGLETON }

    method initFields_PartInterfaceUtil() {
        self;
    }

    method jinit_PartInterfaceUtil_0() {
        self.jinit_Object_0();
        self.initFields_PartInterfaceUtil();
        self;
    }
    method getZeroArray_0() {
        $jci_PartInterfaceUtil or org::allbinary::game::part::PartInterfaceUtil.jclinit;
        return $jsf_PartInterfaceUtil__SINGLETON;
    }
}


JR.register('org::allbinary::game::part::PartInterfaceUtil', org::allbinary::game::part::PartInterfaceUtil);

