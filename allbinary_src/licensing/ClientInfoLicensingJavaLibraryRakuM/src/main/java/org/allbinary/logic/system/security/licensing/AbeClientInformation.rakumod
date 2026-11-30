# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::ClientInformation;
my $jci_AbeClientInformation;

class org::allbinary::logic::system::security::licensing::AbeClientInformation is org::allbinary::logic::system::security::licensing::ClientInformation {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AbeClientInformation or org::allbinary::logic::system::security::licensing::AbeClientInformation.jclinit; }

    method jclinit() {
        return if $jci_AbeClientInformation;
        $jci_AbeClientInformation = True;
        org::allbinary::logic::system::security::licensing::ClientInformation.jclinit;
    }

    method initFields_AbeClientInformation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AbeClientInformation_4($name is copy, $version is copy, $specialName is copy, $shortName is copy) {
        self.jinit_ClientInformation_4($name, $version, $specialName, $shortName);
        self.initFields_AbeClientInformation();
        self;
    }
    method init_0() {
        {
            self.setOperatingSystemInterface_1(JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0());
            my $licenseInitInfo = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().read_0();
            self.setLicenseId_1($licenseInitInfo.getLicenseId_0());
            self.setLicenseServers_1($licenseInitInfo.getServerList_0());
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if ($stringValidationUtil.isEmpty_1(self.getLicenseId_0())) {
                my $NONE = 'No License Id';
                self.setLicenseId_1($NONE);
            }
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Special Name: ').append_1(self.getSpecialName_0()).toString_0(), self, $commonStrings.jf_CONSTRUCTOR);
            CATCH { default {
                my $jcaughtN69035 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69035, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69035;
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN69035);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::AbeClientInformation', org::allbinary::logic::system::security::licensing::AbeClientInformation);

