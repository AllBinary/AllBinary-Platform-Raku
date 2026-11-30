# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardwareFactory;
my $jsf_HardwareFactory__instance = Any;

class org::allbinary::logic::system::hardware::HardwareFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;

    submethod TWEAK() { $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit; }

    method jclinit() {
        return if $jci_HardwareFactory;
        $jci_HardwareFactory = True;
        $jsf_HardwareFactory__instance = JR.c('org::allbinary::logic::system::hardware::HardwareFactory').new.jinit_HardwareFactory_0();
    }
    method jsget_instance() is rw { $jci_HardwareFactory or org::allbinary::logic::system::hardware::HardwareFactory.jclinit; $jsf_HardwareFactory__instance }

    method initFields_HardwareFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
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
            my $operatingSystems = JR.c('org::allbinary::logic::system::os::OperatingSystems').getInstance_0();
            if (($!jf_tsUtil.compareTo_2($os.getName_0(), $operatingSystems.jf_ANDROID) == 0)) {
                return JR.c('org::allbinary::logic::system::hardware::android::AndroidHardware').new.jinit_AndroidHardware_0();
            } elsif (($!jf_tsUtil.compareTo_2($os.getName_0(), $operatingSystems.jf_HARMONY) == 0)) {
                return JR.c('org::allbinary::logic::system::hardware::android::AndroidHardware').new.jinit_AndroidHardware_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Hardware Imp for: ') ~ JR.s($os.getName_0()))));
            CATCH { default {
                my $jcaughtN68698 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68698, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68698;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4('Ignoring Exception Returning NoHardware', self, $commonStrings.jf_GET_INSTANCE, $e);
            return JR.c('org::allbinary::logic::system::hardware::NoHardware').new.jinit_NoHardware_0();
                } else {
                    JR.throw($jcaughtN68698);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::hardware::HardwareFactory', org::allbinary::logic::system::hardware::HardwareFactory);

