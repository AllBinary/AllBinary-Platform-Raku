# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_OperatingSystemFactory;
my $jsf_OperatingSystemFactory__instance = Any;

class org::allbinary::logic::system::os::OperatingSystemFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_genericOperatingSystem is rw = Any;

    submethod TWEAK() { $jci_OperatingSystemFactory or org::allbinary::logic::system::os::OperatingSystemFactory.jclinit; }

    method jclinit() {
        return if $jci_OperatingSystemFactory;
        $jci_OperatingSystemFactory = True;
        $jsf_OperatingSystemFactory__instance = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').new.jinit_OperatingSystemFactory_0();
    }
    method jsget_instance() is rw { $jci_OperatingSystemFactory or org::allbinary::logic::system::os::OperatingSystemFactory.jclinit; $jsf_OperatingSystemFactory__instance }

    method initFields_OperatingSystemFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_genericOperatingSystem = JR.c('org::allbinary::logic::system::os::NoOperatingSystem').jsget_NO_OPERATING_SYSTEM;
        self;
    }
    method getInstance_0() {
        $jci_OperatingSystemFactory or org::allbinary::logic::system::os::OperatingSystemFactory.jclinit;
        return $jsf_OperatingSystemFactory__instance;
    }
    method jinit_OperatingSystemFactory_0() {
        self.jinit_Object_0();
        self.initFields_OperatingSystemFactory();
        self;
    }
    method getOperatingSystemInstance_0() {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $osString = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('OperatingSystem Info: ').append_1($!jf_genericOperatingSystem.toString_0()).toString_0();
            JR.c('java::lang::System').jsget_out.println_1($osString);
            $!jf_logUtil.putF_3($osString, self, $commonStrings.jf_GET_INSTANCE);
            CATCH { default {
                my $jcaughtN68083 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68083, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68083;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
                } else {
                    JR.throw($jcaughtN68083);
                }
            } }
        }
        return $!jf_genericOperatingSystem;
    }
}


JR.register('org::allbinary::logic::system::os::OperatingSystemFactory', org::allbinary::logic::system::os::OperatingSystemFactory);

