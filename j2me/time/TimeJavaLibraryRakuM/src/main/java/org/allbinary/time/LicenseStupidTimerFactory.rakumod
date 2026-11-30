# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseStupidTimerFactory;
my $jsf_LicenseStupidTimerFactory__instance = Any;

class org::allbinary::time::LicenseStupidTimerFactory is java::lang::Object {

    submethod TWEAK() { $jci_LicenseStupidTimerFactory or org::allbinary::time::LicenseStupidTimerFactory.jclinit; }

    method jclinit() {
        return if $jci_LicenseStupidTimerFactory;
        $jci_LicenseStupidTimerFactory = True;
        $jsf_LicenseStupidTimerFactory__instance = JR.c('org::allbinary::time::StupidTimer').new.jinit_StupidTimer_0();
    }
    method jsget_instance() is rw { $jci_LicenseStupidTimerFactory or org::allbinary::time::LicenseStupidTimerFactory.jclinit; $jsf_LicenseStupidTimerFactory__instance }

    method initFields_LicenseStupidTimerFactory() {
        self;
    }

    method jinit_LicenseStupidTimerFactory_0() {
        self.jinit_Object_0();
        self.initFields_LicenseStupidTimerFactory();
        self;
    }
    method getInstance_0() {
        $jci_LicenseStupidTimerFactory or org::allbinary::time::LicenseStupidTimerFactory.jclinit;
        return $jsf_LicenseStupidTimerFactory__instance;
    }
}


JR.register('org::allbinary::time::LicenseStupidTimerFactory', org::allbinary::time::LicenseStupidTimerFactory);

