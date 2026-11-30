# Generated Code Do Not Modify
# package org.apache.xmlrpc
use v6.d;
need JR;
need java::lang::Object;
need org::apache::xmlrpc::XmlRpcHandler;
my $jci_NullXmlRpcHandler;
my $jsf_NullXmlRpcHandler__NULL_XML_RPC_HANDLER = Any;

class org::apache::xmlrpc::NullXmlRpcHandler is java::lang::Object does org::apache::xmlrpc::XmlRpcHandler {

    submethod TWEAK() { $jci_NullXmlRpcHandler or org::apache::xmlrpc::NullXmlRpcHandler.jclinit; }

    method jclinit() {
        return if $jci_NullXmlRpcHandler;
        $jci_NullXmlRpcHandler = True;
        $jsf_NullXmlRpcHandler__NULL_XML_RPC_HANDLER = JR.c('org::apache::xmlrpc::NullXmlRpcHandler').new.jinit_NullXmlRpcHandler_0();
    }
    method jsget_NULL_XML_RPC_HANDLER() is rw { $jci_NullXmlRpcHandler or org::apache::xmlrpc::NullXmlRpcHandler.jclinit; $jsf_NullXmlRpcHandler__NULL_XML_RPC_HANDLER }

    method initFields_NullXmlRpcHandler() {
        self;
    }

    method jinit_NullXmlRpcHandler_0() {
        self.jinit_Object_0();
        self.initFields_NullXmlRpcHandler();
        self;
    }
    method execute_2($method is copy, $params is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
}


JR.register('org::apache::xmlrpc::NullXmlRpcHandler', org::apache::xmlrpc::NullXmlRpcHandler);

