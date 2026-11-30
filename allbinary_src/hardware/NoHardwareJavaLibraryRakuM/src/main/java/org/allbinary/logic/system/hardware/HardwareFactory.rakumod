# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardwareFactory;
my $jsf_HardwareFactory__instance = Any;

class org::allbinary::logic::system::hardware::HardwareFactory is java::lang::Object {
    has $.jf_SINGLETON is rw = Any;

    submethod TWEAK() { $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit; }

    method jclinit() {
        return if $jci_HardwareFactory;
        $jci_HardwareFactory = True;
        $jsf_HardwareFactory__instance = JR.c('org::allbinary::logic::system::hardware::HardwareFactory').new.jinit_HardwareFactory_0();
    }
    method jsget_instance() is rw { $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit; $jsf_HardwareFactory__instance }

    method initFields_HardwareFactory() {
        $!jf_SINGLETON = JR.c('org::allbinary::logic::system::hardware::NoHardware').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit;
        return $jsf_HardwareFactory__instance;
    }
    method jinit_HardwareFactory_0() {
        self.jinit_Object_0();
        self.initFields_HardwareFactory();
        self;
    }
    method getInstance_1($os is copy) {
        {
            return $!jf_SINGLETON;
            CATCH { default {
                my $jcaughtN66929 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66929, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66929;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN66929);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::hardware::HardwareFactory', org::allbinary::logic::system::hardware::HardwareFactory);

