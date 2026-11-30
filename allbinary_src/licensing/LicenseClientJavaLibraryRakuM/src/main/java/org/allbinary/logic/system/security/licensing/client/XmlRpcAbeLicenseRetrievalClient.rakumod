# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.client
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient;
my $jci_XmlRpcAbeLicenseRetrievalClient;

class org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient is org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_XmlRpcAbeLicenseRetrievalClient or org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient.jclinit; }

    method jclinit() {
        return if $jci_XmlRpcAbeLicenseRetrievalClient;
        $jci_XmlRpcAbeLicenseRetrievalClient = True;
        org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient.jclinit;
    }

    method initFields_XmlRpcAbeLicenseRetrievalClient() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_XmlRpcAbeLicenseRetrievalClient_1($clientInfo is copy) {
        self.jinit_XmlRpcAbeClient_2($clientInfo, 'LicServ.getLicense');
        self.initFields_XmlRpcAbeLicenseRetrievalClient();
        self;
    }
    method get_2($anyType is copy, $cryptInterface is copy) {
        {
            my $server = self.getClientInfo_0().getLicenseServer_1(self.getServer_0());
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_TRYING);
            $stringBuffer.appendint_1(self.getServer_0());
            $stringBuffer.append_1(self.jf_SEP);
            $stringBuffer.append_1($server);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL) ~ JR.s($stringBuffer.toString_0())), self, self.jf_commonStrings.jf_GET);
            my $param = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $xmlRpcClient = JR.c('org::apache::xmlrpc::XmlRpcClient').new.jinit_XmlRpcClient_1($server);
            self.setClient_1($xmlRpcClient);
            $xmlRpcClient.setBasicAuthentication_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $hashtable = self.getClientInfo_0().toHashtable_0();
            $!jf_logUtil.putF_3((JR.str(self.jf_CLIENT_INFO) ~ JR.s($hashtable.toString_0())), self, self.jf_commonStrings.jf_GET);
            $param.add_1($hashtable);
            my $result = $xmlRpcClient.executeWithCrypt_3(self.getRemoteMethod_0(), $param, $cryptInterface);
            $!jf_logUtil.putF_3((JR.str(self.jf_RESULT) ~ JR.s($result.toString_0())), self, self.jf_commonStrings.jf_GET);
            my $resultHashtable = $result;
            if ((!JR.c('org::allbinary::logic::system::security::licensing::AbeClientLicense').hasRequiredKeys_1($resultHashtable))) {
                $!jf_logUtil.putF_3(self.jf_INVALID, self, self.jf_commonStrings.jf_GET);
                return self.tryAnother_1($anyType);
            }
            my $abeLicenseInterface = JR.c('org::allbinary::logic::system::security::licensing::AbeClientLicense').new.jinit_AbeClientLicense_1($resultHashtable);
            $!jf_logUtil.putF_3((JR.s(self.jf_commonStrings.jf_END) ~ JR.s($stringBuffer.toString_0())), self, self.jf_commonStrings.jf_GET);
            JR.c('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient').jsget_isOnline = True;
            return $abeLicenseInterface;
            CATCH { default {
                my $jcaughtN70767 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70767, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN70767;
            $!jf_logUtil.put_4(self.jf_EXCEPTION_IN_CLIENT, self, self.jf_commonStrings.jf_GET, $e);
            $!jf_logUtil.putF_3((JR.str(self.jf_TRYING_OTHER_SERVERS) ~ JR.s(JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0().getStackTrace_1($e))), self, self.jf_commonStrings.jf_GET);
            if ((!$e.getMessage_0().startsWith_1(self.jf_HOST_NOT_RESOLVED))) {
                return self.tryAnother_1($anyType);
            } else {
                JR.c('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient').jsget_isOnline = False;
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_HOST_NOT_RESOLVED_MSG));
            }
                } elsif (JR.instanceOf($jcaughtN70767, JR.c('org::apache::xmlrpc::XmlRpcException'))) {
                    my $e = $jcaughtN70767;
            $!jf_logUtil.put_4(self.jf_SERVER_REPORTED_ERROR, self, self.jf_commonStrings.jf_GET, $e);
            return self.tryAnother_1($anyType);
                } elsif (JR.instanceOf($jcaughtN70767, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70767;
            $!jf_logUtil.put_4(self.jf_UNKNOWN_ERROR, self, self.jf_commonStrings.jf_GET, $e);
            return self.tryAnother_1($anyType);
                } else {
                    JR.throw($jcaughtN70767);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient);

