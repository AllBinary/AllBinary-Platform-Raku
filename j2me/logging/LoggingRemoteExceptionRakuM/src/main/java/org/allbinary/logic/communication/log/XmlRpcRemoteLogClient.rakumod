# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient;
my $jci_XmlRpcRemoteLogClient;

class org::allbinary::logic::communication::log::XmlRpcRemoteLogClient is org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient {
    has $.jf_noCrypt is rw = Any;

    submethod TWEAK() { $jci_XmlRpcRemoteLogClient or org::allbinary::logic::communication::log::XmlRpcRemoteLogClient.jclinit; }

    method jclinit() {
        return if $jci_XmlRpcRemoteLogClient;
        $jci_XmlRpcRemoteLogClient = True;
        org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient.jclinit;
    }

    method initFields_XmlRpcRemoteLogClient() {
        $!jf_noCrypt = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt').new.jinit_NoCrypt_0();
        self;
    }
    method jinit_XmlRpcRemoteLogClient_1($clientInfo is copy) {
        self.jinit_XmlRpcAbeClient_2($clientInfo, 'SSLLogServ.logUtil');
        self.initFields_XmlRpcRemoteLogClient();
        self;
    }
    method get_1($anyType is copy) {
        {
            my $param = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $serverUrl = self.getClientInfo_0().getLicenseServer_1(self.getServer_0());
            my $index = $serverUrl.lastIndexOf_1('/');
            $serverUrl = (JR.s($serverUrl.substring_2(0, JR.i32($index + 1))) ~ JR.s('logservssl.php'));
            my $xmlRpcClient = JR.c('org::apache::xmlrpc::XmlRpcClient').new.jinit_XmlRpcClient_1($serverUrl);
            self.setClient_1($xmlRpcClient);
            $xmlRpcClient.setBasicAuthentication_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $hashtable = $anyType;
            $param.add_1($hashtable);
            my $result = $xmlRpcClient.executeWithCrypt_3(self.getRemoteMethod_0(), $param, $!jf_noCrypt);
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_RESULT_) ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE))) ~ JR.s($result.toString_0())));
            return $result;
            CATCH { default {
                my $jcaughtN70149 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70149, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN70149;
            JR.c('java::lang::System').jsget_out.println_1('IOException Trying Other Servers');
            if ((!$e.getMessage_0().startsWith_1(self.jf_HOST_NOT_RESOLVED))) {
                return self.tryAnother_1($anyType);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_HOST_NOT_RESOLVED_MSG));
            }
                } elsif (JR.instanceOf($jcaughtN70149, JR.c('org::apache::xmlrpc::XmlRpcException'))) {
                    my $e = $jcaughtN70149;
            return self.tryAnother_1($anyType);
                } elsif (JR.instanceOf($jcaughtN70149, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70149;
            return self.tryAnother_1($anyType);
                } else {
                    JR.throw($jcaughtN70149);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::log::XmlRpcRemoteLogClient', org::allbinary::logic::communication::log::XmlRpcRemoteLogClient);

