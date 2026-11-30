# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeLicenseInterfaceFactory;
my $jsf_AbeLicenseInterfaceFactory__SINGLETON = Any;

class org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_time is rw = 0;
    has $.jf_check is rw = False;
    has $.jf_checkPeriod is rw = 0;
    has $.jf_abeLicenseInterface is rw = Any;

    submethod TWEAK() { $jci_AbeLicenseInterfaceFactory or org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_AbeLicenseInterfaceFactory;
        $jci_AbeLicenseInterfaceFactory = True;
        $jsf_AbeLicenseInterfaceFactory__SINGLETON = JR.c('org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory').new.jinit_AbeLicenseInterfaceFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_AbeLicenseInterfaceFactory or org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory.jclinit; $jsf_AbeLicenseInterfaceFactory__SINGLETON }

    method initFields_AbeLicenseInterfaceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_time = 0;
        $!jf_check = False;
        $!jf_checkPeriod = 36000000;
        $!jf_abeLicenseInterface = Any;
        self;
    }
    method getInstance_0() {
        $jci_AbeLicenseInterfaceFactory or org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory.jclinit;
        return $jsf_AbeLicenseInterfaceFactory__SINGLETON;
    }
    method jinit_AbeLicenseInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_AbeLicenseInterfaceFactory();
        self;
    }
    method getLicenseInstance_1($abeClientInformation is copy) {
        if (self.isTimeToGetKey_0()) {
            return self.get_1($abeClientInformation);
        } else {
            return $!jf_abeLicenseInterface;
        }
    }
    method get_1($abeClientInformation is copy) {
        {
            $!jf_logUtil.putF_3('Getting Keys', self, $!jf_commonStrings.jf_GET);
            $!jf_abeLicenseInterface = JR.c('org::allbinary::logic::system::security::licensing::AbeNoLicense').getInstance_0();
            my $licenseClient = JR.c('org::allbinary::logic::system::security::licensing::client::AbeLicenseClient').new.jinit_AbeLicenseClient_0();
            $!jf_abeLicenseInterface = $licenseClient.get_1($abeClientInformation);
            if ((($!jf_abeLicenseInterface).defined)) {
                $!jf_logUtil.putF_3((JR.s('Default Key: ') ~ JR.s($!jf_abeLicenseInterface.getKey_1(JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationData').getInstance_0().jf_KEY))), self, $!jf_commonStrings.jf_GET);
            }
            return $!jf_abeLicenseInterface;
            CATCH { default {
                my $jcaughtN69318 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69318, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN69318;
            $!jf_logUtil.put_4('Licensing IO Error', self, $!jf_commonStrings.jf_GET, $e);
            JR.throw(JR.c('org::allbinary::logic::system::security::licensing::LicensingException').new.jinit_LicensingException_1('License Server Connection Error'));
                } elsif (JR.instanceOf($jcaughtN69318, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69318;
            $!jf_logUtil.put_4('Licensing Failure', self, $!jf_commonStrings.jf_GET, $e);
            JR.throw(JR.c('org::allbinary::logic::system::security::licensing::LicensingException').new.jinit_LicensingException_1((JR.s('Unknown License Failure: ') ~ JR.s(JR.getClass(self).getName_0()))));
                } else {
                    JR.throw($jcaughtN69318);
                }
            } }
        }
    }
    method isTimeToGetKey_0() {
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $currentTime = $calendar.getTimeInMillis_0();
        if ((((((!($!jf_abeLicenseInterface).defined) || (JR.same($!jf_abeLicenseInterface, JR.c('org::allbinary::logic::system::security::licensing::AbeNoLicense').getInstance_0()))) || (!$!jf_abeLicenseInterface.hasKey_0())) || self.isCheck_0()) || (JR.i64($currentTime - $!jf_checkPeriod) > $!jf_time))) {
            $!jf_abeLicenseInterface = Any;
            $!jf_time = $currentTime;
            return True;
        } else {
            return False;
        }
    }
    method setCheck_1($check is copy) {
        $!jf_check = $check;
    }
    method isCheck_0() {
        return $!jf_check;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory', org::allbinary::logic::system::security::licensing::AbeLicenseInterfaceFactory);

