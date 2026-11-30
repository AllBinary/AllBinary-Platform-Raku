# Generated Code Do Not Modify
# package org.apache.xmlrpc
use v6.d;
need JR;
need java::lang::Object;
my $jci_XmlRpcHandler;

role org::apache::xmlrpc::XmlRpcHandler {
}

class org::apache::xmlrpc::XmlRpcHandler_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_XmlRpcHandler;
        $jci_XmlRpcHandler = True;
    }
    
}


JR.register('org::apache::xmlrpc::XmlRpcHandler', org::apache::xmlrpc::XmlRpcHandler);
JR.register('org::apache::xmlrpc::XmlRpcHandler_jstatics', org::apache::xmlrpc::XmlRpcHandler_jstatics);
#jdeclare: execute_2

