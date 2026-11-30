# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
my $jci_SystemHardwareFactory;
my $jsf_SystemHardwareFactory__instance = Any;

class org::allbinary::logic::system::hardware::SystemHardwareFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_hardwareInterface is rw = Any;

    submethod TWEAK() { $jci_SystemHardwareFactory or org::allbinary::logic::system::hardware::SystemHardwareFactory.jclinit; }

    method jclinit() {
        return if $jci_SystemHardwareFactory;
        $jci_SystemHardwareFactory = True;
        $jsf_SystemHardwareFactory__instance = JR.c('org::allbinary::logic::system::hardware::SystemHardwareFactory').new.jinit_SystemHardwareFactory_0();
    }
    method jsget_instance() is rw { $jci_SystemHardwareFactory or org::allbinary::logic::system::hardware::SystemHardwareFactory.jclinit; $jsf_SystemHardwareFactory__instance }

    method initFields_SystemHardwareFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_hardwareInterface = JR.c('org::allbinary::logic::system::hardware::NoHardware').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_SystemHardwareFactory or org::allbinary::logic::system::hardware::SystemHardwareFactory.jclinit;
        return $jsf_SystemHardwareFactory__instance;
    }
    method jinit_SystemHardwareFactory_0() {
        self.jinit_Object_0();
        self.initFields_SystemHardwareFactory();
        self;
    }
    method getInstance_1($operatingSystemInterface is copy) {
        {
            if ((JR.same($!jf_hardwareInterface, JR.c('org::allbinary::logic::system::hardware::NoHardware').getInstance_0()))) {
                $!jf_hardwareInterface = JR.c('org::allbinary::logic::system::hardware::HardwareFactory').getInstance_0().getInstance_1($operatingSystemInterface);
            }
            $!jf_logUtil.putF_3('Found Hardware', self, $!jf_commonStrings.jf_CONSTRUCTOR);
            CATCH { default {
                my $jcaughtN68500 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68500, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68500;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN68500);
                }
            } }
        }
        return $!jf_hardwareInterface;
    }
    method static_toString_0() {
        $jci_SystemHardwareFactory or org::allbinary::logic::system::hardware::SystemHardwareFactory.jclinit;
        my $systemHardwareFactory = JR.c('org::allbinary::logic::system::hardware::SystemHardwareFactory').getInstance_0();
        my $osBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $osBuffer.append_1("Hardware Info: \n");
        if ((($systemHardwareFactory.jf_hardwareInterface).defined)) {
            $osBuffer.append_1($systemHardwareFactory.jf_hardwareInterface.toString_0());
        } else {
            $osBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        }
        return $osBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::system::hardware::SystemHardwareFactory', org::allbinary::logic::system::hardware::SystemHardwareFactory);

