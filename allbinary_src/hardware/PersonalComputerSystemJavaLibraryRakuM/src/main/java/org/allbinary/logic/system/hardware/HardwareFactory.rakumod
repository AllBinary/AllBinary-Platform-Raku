# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardwareFactory;
my $jsf_HardwareFactory__instance = Any;

class org::allbinary::logic::system::hardware::HardwareFactory is java::lang::Object {

    submethod TWEAK() { $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit; }

    method jclinit() {
        return if $jci_HardwareFactory;
        $jci_HardwareFactory = True;
        $jsf_HardwareFactory__instance = JR.c('org::allbinary::logic::system::hardware::HardwareFactory').new.jinit_HardwareFactory_0();
    }
    method jsget_instance() is rw { $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit; $jsf_HardwareFactory__instance }

    method initFields_HardwareFactory() {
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
        $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit;
        {
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            if ((JR.same($os.getName_0().compareTo_1($operatingSystems.jf_LINUX), 0))) {
                return JR.c('org::allbinary::logic::system::hardware::linux::LinuxHardware').new.jinit_LinuxHardware_0();
            } elsif (($os.getName_0().indexOf_1($operatingSystems.jf_WINDOWS) >= 0)) {
                return JR.c('org::allbinary::logic::system::hardware::windows::WindowsHardware').new.jinit_WindowsHardware_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Hardware Imp for: ') ~ JR.s($os.getName_0()))));
            CATCH { default {
                my $jcaughtN68198 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68198, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68198;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68198);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::hardware::HardwareFactory', org::allbinary::logic::system::hardware::HardwareFactory);

