# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.client
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeLicenseClient;

class org::allbinary::logic::system::security::licensing::client::AbeLicenseClient is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_MINSERVERS is rw = 0;

    submethod TWEAK() { $jci_AbeLicenseClient or org::allbinary::logic::system::security::licensing::client::AbeLicenseClient.jclinit; }

    method jclinit() {
        return if $jci_AbeLicenseClient;
        $jci_AbeLicenseClient = True;
    }

    method initFields_AbeLicenseClient() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_MINSERVERS = 3;
        self;
    }
    method jinit_AbeLicenseClient_0() {
        self.jinit_Object_0();
        self.initFields_AbeLicenseClient();
        self;
    }
    method get_1($abeClientInformation is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_GET);
            my $xmlRpcAbeLicenseClient = JR.c('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient').new.jinit_XmlRpcAbeLicenseRetrievalClient_1($abeClientInformation);
            my $abeLicenseInterface = $xmlRpcAbeLicenseClient.get_1(Any);
            my $licenseId = $abeLicenseInterface.getLicenseId_0();
            my $servers = $abeLicenseInterface.getServers_0();
            my $isNewLicenseId = False;
            my $isBetterServerList = False;
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if (($stringValidationUtil.isEmpty_1($abeClientInformation.getLicenseId_0()) && (!$abeClientInformation.isSameId_1($licenseId)))) {
                $isNewLicenseId = True;
            }
            if ((($servers.size_0() >= $!jf_MINSERVERS) && $abeClientInformation.isLargerOrDifferentServerList_1($servers))) {
                $isBetterServerList = True;
            }
            if (($isBetterServerList || $isNewLicenseId)) {
                my $initInfo = JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().read_0();
                $initInfo.setLicenseId_1($licenseId);
                $initInfo.setServerList_1($servers);
                JR.c('org::allbinary::business::init::LicenseInitInfoUtil').getInstance_0().write_1($initInfo);
                $abeClientInformation.init_0();
            }
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_GET);
            return $abeLicenseInterface;
            CATCH { default {
                my $jcaughtN69351 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69351, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69351;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69351);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::client::AbeLicenseClient', org::allbinary::logic::system::security::licensing::client::AbeLicenseClient);

