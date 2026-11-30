# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::LockedUtilInterface;
my $jci_LockedUtil;
my $jsf_LockedUtil__instance = Any;

class org::allbinary::logic::system::security::licensing::LockedUtil is java::lang::Object does org::allbinary::logic::system::security::licensing::LockedUtilInterface {

    submethod TWEAK() { $jci_LockedUtil or org::allbinary::logic::system::security::licensing::LockedUtil.jclinit; }

    method jclinit() {
        return if $jci_LockedUtil;
        $jci_LockedUtil = True;
        $jsf_LockedUtil__instance = JR.c('org::allbinary::logic::system::security::licensing::LockedUtil').new.jinit_LockedUtil_0();
    }
    method jsget_instance() is rw { $jci_LockedUtil or org::allbinary::logic::system::security::licensing::LockedUtil.jclinit; $jsf_LockedUtil__instance }

    method initFields_LockedUtil() {
        self;
    }

    method jinit_LockedUtil_0() {
        self.jinit_Object_0();
        self.initFields_LockedUtil();
        self;
    }
    method getInstance_0() {
        $jci_LockedUtil or org::allbinary::logic::system::security::licensing::LockedUtil.jclinit;
        return $jsf_LockedUtil__instance;
    }
    method isLocked_0() {
        return False;
    }
    method isLockedFeature_1($lockableFeatrue is copy) {
        return False;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LockedUtil', org::allbinary::logic::system::security::licensing::LockedUtil);

