# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseRegistrationUtil;

class org::allbinary::logic::system::security::licensing::registration::LicenseRegistrationUtil is java::lang::Object {

    submethod TWEAK() { $jci_LicenseRegistrationUtil or org::allbinary::logic::system::security::licensing::registration::LicenseRegistrationUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseRegistrationUtil;
        $jci_LicenseRegistrationUtil = True;
    }

    method initFields_LicenseRegistrationUtil() {
        self;
    }
    method jinit_LicenseRegistrationUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseRegistrationUtil();
        self;
    }
    method process_2($abeClientInformation is copy, $registrationId is copy) {
        $jci_LicenseRegistrationUtil or org::allbinary::logic::system::security::licensing::registration::LicenseRegistrationUtil.jclinit;
        {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL) ~ JR.s('License Registration')), 'LicenseRegistrationUtil', $commonStrings.jf_PROCESS);
            my $registrationConfiguration = JR.c('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration').getInstance_0();
            $registrationConfiguration.setRegistrationCode_1($registrationId);
            $registrationConfiguration.write_0();
            my $hashtable = $abeClientInformation.toHashtable_0();
            $hashtable.put_2(JR.c('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration').getInstance_0().jf_NAME, $registrationId);
            $hashtable.put_2('message', JR.c('org::allbinary::canvas::SpecialMessageUtil').getInstance_0().get_0());
            JR.c('org::allbinary::logic::system::security::licensing::registration::XmlRpcRemoteLicenseRegistrationClient').new.jinit_XmlRpcRemoteLicenseRegistrationClient_1($abeClientInformation).get_1($hashtable);
            CATCH { default {
                my $jcaughtN68330 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68330, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68330;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('License Registration Exception', 'LicenseRegistrationUtil', 'License Registration', $e);
                } else {
                    JR.throw($jcaughtN68330);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::registration::LicenseRegistrationUtil', org::allbinary::logic::system::security::licensing::registration::LicenseRegistrationUtil);

