# Generated Code Do Not Modify
# package org.apache.xmlrpc
use v6.d;
need JR;
need java::lang::Object;
need org::apache::xmlrpc::XmlRpcHandler;
my $jci_XmlRpcClient;

class org::apache::xmlrpc::XmlRpcClient is java::lang::Object does org::apache::xmlrpc::XmlRpcHandler {
    has $.jf_url is rw = Any;

    submethod TWEAK() { $jci_XmlRpcClient or org::apache::xmlrpc::XmlRpcClient.jclinit; }

    method jclinit() {
        return if $jci_XmlRpcClient;
        $jci_XmlRpcClient = True;
    }

    method initFields_XmlRpcClient() {
        self;
    }
    method jinit_XmlRpcClient_1($url is copy) {
        self.jinit_Object_0();
        self.initFields_XmlRpcClient();
        $!jf_url = JR.c('java::net::URL').new.jinit_URL_1($url);
        self;
    }
    method getURL_0() {
        return $!jf_url;
    }
    method setBasicAuthentication_2($user is copy, $password is copy) {
    }
    method execute_2($method is copy, $params is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method executeWithCrypt_3($method is copy, $params is copy, $cryptInterface is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
}


JR.register('org::apache::xmlrpc::XmlRpcClient', org::apache::xmlrpc::XmlRpcClient);

