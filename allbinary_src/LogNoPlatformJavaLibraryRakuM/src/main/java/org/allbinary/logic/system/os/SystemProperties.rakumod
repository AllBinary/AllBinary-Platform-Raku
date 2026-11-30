# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_SystemProperties;
my $jsf_SystemProperties__instance = Any;

class org::allbinary::logic::system::os::SystemProperties is java::lang::Object {

    submethod TWEAK() { $jci_SystemProperties or org::allbinary::logic::system::os::SystemProperties.jclinit; }

    method jclinit() {
        return if $jci_SystemProperties;
        $jci_SystemProperties = True;
        $jsf_SystemProperties__instance = JR.c('org::allbinary::logic::system::os::SystemProperties').new.jinit_SystemProperties_0();
    }
    method jsget_instance() is rw { $jci_SystemProperties or org::allbinary::logic::system::os::SystemProperties.jclinit; $jsf_SystemProperties__instance }

    method initFields_SystemProperties() {
        self;
    }
    method getInstance_0() {
        $jci_SystemProperties or org::allbinary::logic::system::os::SystemProperties.jclinit;
        return $jsf_SystemProperties__instance;
    }
    method jinit_SystemProperties_0() {
        self.jinit_Object_0();
        self.initFields_SystemProperties();
        self;
    }
    method getName_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getArch_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getVersion_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getUserHomePath_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::system::os::SystemProperties', org::allbinary::logic::system::os::SystemProperties);

