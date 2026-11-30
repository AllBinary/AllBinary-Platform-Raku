# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient;
my $jci_XmlRpcRemoteHighScoresClient;

class org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient is org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient {
    has $.jf_logUtil is rw = Any;
    has $.jf_page is rw = Any;

    submethod TWEAK() { $jci_XmlRpcRemoteHighScoresClient or org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient.jclinit; }

    method jclinit() {
        return if $jci_XmlRpcRemoteHighScoresClient;
        $jci_XmlRpcRemoteHighScoresClient = True;
        org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient.jclinit;
    }

    method initFields_XmlRpcRemoteHighScoresClient() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_XmlRpcRemoteHighScoresClient_3($clientInfo is copy, $page is copy, $remoteMethod is copy) {
        self.jinit_XmlRpcAbeClient_2($clientInfo, $remoteMethod);
        self.initFields_XmlRpcRemoteHighScoresClient();
        $!jf_page = $page;
        self.setServer_1(0);
        self;
    }
    method get_2($anyType is copy, $cryptInterface is copy) {
        {
            my $param = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $serverUrl = self.getClientInfo_0().getLicenseServer_1(self.getServer_0());
            my $index = $serverUrl.lastIndexOf_1(47);
            $serverUrl = (JR.s($serverUrl.substring_2(0, JR.i32($index + 1))) ~ JR.s($!jf_page));
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_TRYING);
            $stringBuffer.appendint_1(self.getServer_0());
            $stringBuffer.append_1(self.jf_SEP);
            $stringBuffer.append_1($serverUrl);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_GET);
            my $xmlRpcClient = JR.c('org::apache::xmlrpc::XmlRpcClient').new.jinit_XmlRpcClient_1($serverUrl);
            self.setClient_1($xmlRpcClient);
            $xmlRpcClient.setBasicAuthentication_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $hashtable = $anyType;
            $!jf_logUtil.putF_3((JR.str(self.jf_CLIENT_INFO) ~ JR.s($hashtable.toString_0())), self, self.jf_commonStrings.jf_GET);
            $param.add_1($hashtable);
            my $result = $xmlRpcClient.executeWithCrypt_3(self.getRemoteMethod_0(), $param, $cryptInterface);
            $!jf_logUtil.putF_3((JR.str(self.jf_RESULT) ~ JR.s($result.toString_0())), self, self.jf_commonStrings.jf_GET);
            JR.c('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient').jsget_isOnline = True;
            return $result;
            CATCH { default {
                my $jcaughtN70505 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70505, JR.c('java::io::IOException'))) {
                    my $e = $jcaughtN70505;
            $!jf_logUtil.put_4((JR.str(self.jf_TRYING_OTHER_SERVERS) ~ JR.s(JR.c('org::allbinary::logic::java::exception::ExceptionUtil').getInstance_0().getStackTrace_1($e))), self, self.jf_commonStrings.jf_GET, $e);
            if ((!$e.getMessage_0().startsWith_1(self.jf_HOST_NOT_RESOLVED))) {
                return self.tryAnother_1($anyType);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_HOST_NOT_RESOLVED_MSG));
            }
                } elsif (JR.instanceOf($jcaughtN70505, JR.c('org::apache::xmlrpc::XmlRpcException'))) {
                    my $e = $jcaughtN70505;
            $!jf_logUtil.put_4(self.jf_SERVER_REPORTED_ERROR, self, self.jf_commonStrings.jf_GET, $e);
            return self.tryAnother_1($anyType);
                } elsif (JR.instanceOf($jcaughtN70505, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70505;
            $!jf_logUtil.put_4(self.jf_UNKNOWN_ERROR, self, self.jf_commonStrings.jf_GET, $e);
            return self.tryAnother_1($anyType);
                } else {
                    JR.throw($jcaughtN70505);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient', org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient);

