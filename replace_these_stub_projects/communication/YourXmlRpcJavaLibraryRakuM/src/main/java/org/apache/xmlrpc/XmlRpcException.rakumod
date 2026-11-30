# Generated Code Do Not Modify
# package org.apache.xmlrpc
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_XmlRpcException;

class org::apache::xmlrpc::XmlRpcException is java::lang::Exception {

    submethod TWEAK() { $jci_XmlRpcException or org::apache::xmlrpc::XmlRpcException.jclinit; }

    method jclinit() {
        return if $jci_XmlRpcException;
        $jci_XmlRpcException = True;
        java::lang::Exception.jclinit;
    }

    method initFields_XmlRpcException() {
        self;
    }
    method jinit_XmlRpcException_2($code is copy, $message is copy) {
        self.jinit_Exception_1($message);
        self.initFields_XmlRpcException();
        self;
    }
}


JR.register('org::apache::xmlrpc::XmlRpcException', org::apache::xmlrpc::XmlRpcException);

